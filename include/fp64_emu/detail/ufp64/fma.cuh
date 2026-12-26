#ifndef FP64_EMU_DETAIL_UFP64_FMA_CUH
#define FP64_EMU_DETAIL_UFP64_FMA_CUH

#include <cmath>
#include <cstdint>

#include "../config.cuh"
#include "../ptx.cuh"
#include "add.cuh"
#include "types.cuh"

namespace fp64_emu::detail::unpacked {

// Fused multiply-add a * b + c. Same structure as add with 32 more fraction bits; a 21-bit guard
// band keeps rounding fallbacks rare, leaving only deep cancellations, near-ties, and out-of-range
// results to the FP64 instruction.
template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U fma(U a, U b, U c) noexcept {
    // Product {p, x.mid} = (a.m * b.m) / 2^64, |p| in [2^56, 2^58], at exponent a.exp + b.exp + 4.
    ptx::product96 x = ptx::mul_hi96(a.m, b.m);
    int64_t p = x.top;
    float p_exp = __fadd_rn(__fadd_rn(a.exp, b.exp), 4.0f);

    float diff = __fsub_rn(p_exp, c.exp);
    bool swap = (diff < 0.0f);
    uint32_t n = ptx::shift_count(diff);
    int64_t small = swap ? p : c.m;
    int64_t sum = swap ? c.m : p;

    // 96-bit aligned sum {sum, frac}, short of the exact sum by less than 2 units of 2^-32 for
    // every n >= 0.
    uint32_t frac =
        (n > 63u) ? static_cast<uint32_t>(ptx::sar32(static_cast<int32_t>(ptx::hi(small)), n - 64u))
                  : ptx::hi(static_cast<int64_t>(ptx::shl(static_cast<uint64_t>(small), 64u - n)));
    asm("{\n\t"
        ".reg .u32 al, ah, sl, sh, f;\n\t"
        "mov.b64      {al, ah}, %2;\n\t"
        "mov.b64      {sl, sh}, %0;\n\t"
        "shr.u32      f, %3, %4;\n\t"
        "add.cc.u32   %1, %1, f;\n\t"
        "addc.cc.u32  sl, sl, al;\n\t"
        "addc.u32     sh, sh, ah;\n\t"
        "mov.b64      %0, {sl, sh};\n\t"
        "}"
        : "+l"(sum), "+r"(frac)
        : "l"(ptx::sar(small, n)), "r"(x.mid), "r"(swap ? n : 0u));

    float e = ptx::max_exp(p_exp, c.exp);
    auto hi = static_cast<int32_t>(ptx::hi(sum));
    auto lo = static_cast<uint32_t>(sum);
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(hi));
    // |sum| < 2^62 guarantees amt >= 2. Leading bit at 61, rounding midpoint at bit 8 (0x100).
    uint32_t s = amt - 2u;
    uint32_t m_lo = ptx::funnel_shl(frac, lo, s);
    uint32_t m_hi = ptx::funnel_shl(lo, static_cast<uint32_t>(hi), s);
    // 21 bits below ULP; for amt <= 20 (s <= 18), shortfall < 1/2 unit of guard.
    uint32_t guard = ptx::funnel_shl(frac, lo, amt + 10u);
    uint32_t r_lo;
    uint32_t r_hi;
    asm("{\n\t"
        ".reg .u32 ml, mh;\n\t"
        "add.cc.u32      ml, %2, 0x100;\n\t"
        "addc.u32        mh, %3, 0;\n\t"
        "shf.r.clamp.b32 %0, ml, mh, 1;\n\t"
        "and.b32         %0, %0, 0xFFFFFF00;\n\t"
        "shr.s32         %1, mh, 1;\n\t"
        "}"
        : "=r"(r_lo), "=r"(r_hi)
        : "r"(m_lo), "r"(m_hi));
    U r = U::from_raw(
        ptx::make_i64(r_lo, r_hi), __fadd_rn(e, ptx::small_to_float(1 - static_cast<int32_t>(s)))
    );

    bool ambiguous = (((guard + 1u) ^ 0x00100000u) & 0x001FFFFEu) == 0u;
    bool cold = ambiguous || (amt >= 21u) || !(fabsf(r.exp) < 1022.0f);
    if (FP64_EMU_UNLIKELY(cold)) {
        // Resolve exact halfway ties inline when the 96-bit sum has zero truncation error
        // (common with small-integer / binary-rational factors like 2, 3, 4, 5, 0.5).
        if (amt < 21u && fabsf(r.exp) < 1022.0f &&
            (static_cast<uint32_t>(a.m) == 0u || static_cast<uint32_t>(b.m) == 0u) && n <= 32u &&
            (!swap || x.mid == 0u)) {
            if ((guard & 0x001FFFFFu) == 0x00100000u && (frac << (amt + 10u)) == 0u) {
                r.m &= ~0x100LL;
            }
        } else {
            r = Fallback::fma(a, b, c);
        }
    }
    return r;
}

// Bit-exact FMA using pre-split balanced radix-2^32 limbs (a = a1*2^32 + a0, b = b1*2^32 + b0)
// and pre-biased a_exp4 = a.exp + 4.0f, eliminating limb-split and +4.0f overhead in outer
// products (such as bit-exact DGEMM).
template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U fma_presplit(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    U c
) noexcept {
    ptx::product96 x = ptx::mul_hi96_presplit(a0, a1, b0, b1);
    int64_t p = x.top;
    float p_exp = __fadd_rn(a_exp4, b_exp);

    float diff = __fsub_rn(p_exp, c.exp);
    bool swap = (diff < 0.0f);
    uint32_t n = ptx::shift_count(diff);
    int64_t small = swap ? p : c.m;
    int64_t sum = swap ? c.m : p;

    uint32_t frac =
        (n > 63u) ? static_cast<uint32_t>(ptx::sar32(static_cast<int32_t>(ptx::hi(small)), n - 64u))
                  : ptx::hi(static_cast<int64_t>(ptx::shl(static_cast<uint64_t>(small), 64u - n)));
    asm("{\n\t"
        ".reg .u32 al, ah, sl, sh, f;\n\t"
        "mov.b64      {al, ah}, %2;\n\t"
        "mov.b64      {sl, sh}, %0;\n\t"
        "shr.u32      f, %3, %4;\n\t"
        "add.cc.u32   %1, %1, f;\n\t"
        "addc.cc.u32  sl, sl, al;\n\t"
        "addc.u32     sh, sh, ah;\n\t"
        "mov.b64      %0, {sl, sh};\n\t"
        "}"
        : "+l"(sum), "+r"(frac)
        : "l"(ptx::sar(small, n)), "r"(x.mid), "r"(swap ? n : 0u));

    float e = ptx::max_exp(p_exp, c.exp);
    auto hi = static_cast<int32_t>(ptx::hi(sum));
    auto lo = static_cast<uint32_t>(sum);
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(hi));
    uint32_t s = amt - 2u;
    uint32_t m_lo = ptx::funnel_shl(frac, lo, s);
    uint32_t m_hi = ptx::funnel_shl(lo, static_cast<uint32_t>(hi), s);
    uint32_t guard = ptx::funnel_shl(frac, lo, amt + 10u);
    uint32_t r_lo;
    uint32_t r_hi;
    asm("{\n\t"
        ".reg .u32 ml, mh;\n\t"
        "add.cc.u32      ml, %2, 0x100;\n\t"
        "addc.u32        mh, %3, 0;\n\t"
        "shf.r.clamp.b32 %0, ml, mh, 1;\n\t"
        "and.b32         %0, %0, 0xFFFFFF00;\n\t"
        "shr.s32         %1, mh, 1;\n\t"
        "}"
        : "=r"(r_lo), "=r"(r_hi)
        : "r"(m_lo), "r"(m_hi));
    U r = U::from_raw(
        ptx::make_i64(r_lo, r_hi), __fadd_rn(e, ptx::small_to_float(1 - static_cast<int32_t>(s)))
    );

    bool ambiguous = (((guard + 1u) ^ 0x00100000u) & 0x001FFFFEu) == 0u;
    bool cold = ambiguous || (amt >= 21u) || !(fabsf(r.exp) < 1022.0f);
    if (FP64_EMU_UNLIKELY(cold)) {
        if (amt < 21u && fabsf(r.exp) < 1022.0f && (a0 == 0 || b0 == 0) && n <= 32u &&
            (!swap || x.mid == 0u)) {
            if ((guard & 0x001FFFFFu) == 0x00100000u && (frac << (amt + 10u)) == 0u) {
                r.m &= ~0x100LL;
            }
        } else {
            U a = U::from_raw(
                (static_cast<int64_t>(a1) << 32) + static_cast<int64_t>(a0), __fsub_rn(a_exp4, 4.0f)
            );
            U b = U::from_raw((static_cast<int64_t>(b1) << 32) + static_cast<int64_t>(b0), b_exp);
            r = Fallback::fma(a, b, c);
        }
    }
    return r;
}

// Fused multiply-add a * b + c keeping the unnormalised product top << 4 (|p.m| in [2^60, 2^62])
// so exponent alignment overlaps smul61_top64 and carry normalisation folds into one branch-free
// 0/1/2-bit right shift. Same structure as add; <= 2 ULP IEEE FP64 under any cancellation.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
fma_fast(ufp64_fast a, ufp64_fast b, ufp64_fast c) noexcept {
    ufp64_fast p = ufp64_fast::from_raw(ptx::smul61_top64(a.m, b.m) << 4, __fadd_rn(a.exp, b.exp));
    float diff = __fsub_rn(p.exp, c.exp);
    bool swap = (diff < 0.0f);
    bool far = !(fabsf(diff) < 64.0f);
    int64_t m_big = swap ? c.m : p.m;
    int64_t sum = m_big + ptx::sar(swap ? p.m : c.m, ptx::shift_count(diff));

    auto sum_hi = static_cast<uint32_t>(static_cast<uint64_t>(sum) >> 32);
    bool gt61 = ptx::mag_gt_61(sum);
    bool gt62 = (sum_hi + 0x40000000u) >= 0x80000000u;
    int32_t down = gt62 ? 2 : (gt61 ? 1 : 0);
    ufp64_fast r = ufp64_fast::from_raw(sum >> down, ptx::max_exp(p.exp, c.exp));
    r.exp = gt61 ? __fadd_rn(r.exp, 1.0f) : r.exp;
    r.exp = gt62 ? __fadd_rn(r.exp, 1.0f) : r.exp;

    bool need_cold = ptx::mag_lt_60(sum) || far;
    if (ptx::any(need_cold)) {
        int64_t raw = far ? m_big : sum;
        if (diff != diff && (p.m ^ c.m) < 0LL) raw = 0LL;
        int32_t up = 3 - down;
        if ((sum_hi + 0x02000000u) < 0x04000000u && !far) {
            // |sum| < 2^57 exposes the product bits smul61_top64 dropped: redo it in 128 bits.
            // Such cancellation needs -2 <= d <= 1.
            auto d = static_cast<int32_t>(diff);
            __int128 prod = static_cast<__int128>(a.m) * b.m;
            uint64_t c_lo = static_cast<uint64_t>(c.m) << (60 - d);
            uint64_t lo = static_cast<uint64_t>(prod) + c_lo;
            int64_t hi = static_cast<int64_t>(prod >> 64) + (c.m >> (4 + d)) + (lo < c_lo ? 1 : 0);
            uint32_t s = ptx::shiftamt(hi) - 3u;
            raw = (hi << s) | static_cast<int64_t>((lo >> 1) >> (63u - s)) |
                  static_cast<int64_t>((lo << s) != 0ULL);
            up = 7 - static_cast<int32_t>(s) + ::min(d, 0);
        }
        r = renorm(raw, r.exp, up);
    }
    return r;
}

}  // namespace fp64_emu::detail::unpacked

#endif  // FP64_EMU_DETAIL_UFP64_FMA_CUH
