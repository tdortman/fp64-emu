#ifndef FP64_EMU_DETAIL_UFP64_FMA_CUH
#define FP64_EMU_DETAIL_UFP64_FMA_CUH

#include <cmath>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/add.cuh>
#include <fp64_emu/detail/ufp64/mul.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

namespace fp64_emu::detail::unpacked {

// Fused multiply-add a * b + c. Same structure as add with 32 more fraction bits; a 21-bit guard
// band keeps rounding fallbacks rare, leaving only deep cancellations, near-ties, and out-of-range
// results to the out-of-line fallback.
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
        (n > 63u)
            ? static_cast<uint32_t>(
                  ptx::shift_right_arith32(static_cast<int32_t>(ptx::high_u32(small)), n - 64u)
              )
            : ptx::high_u32(
                  static_cast<int64_t>(ptx::shift_left64(static_cast<uint64_t>(small), 64u - n))
              );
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
        : "l"(ptx::shift_right_arith64(small, n)), "r"(x.mid), "r"(swap ? n : 0u));

    float e = ptx::max_exp(p_exp, c.exp);
    float biased_exp = __fsub_rn(e, ptx::kFloatToIntMagic);
    auto hi = static_cast<int32_t>(ptx::high_u32(sum));
    auto lo = static_cast<uint32_t>(sum);
    uint32_t shift_amount;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(shift_amount) : "r"(hi));
    // |sum| < 2^62 guarantees shift_amount >= 2. Leading bit at 61, rounding midpoint at bit 8
    // (0x100).
    uint32_t s = shift_amount - 2u;
    uint32_t m_lo = ptx::funnel_shl(frac, lo, s);
    uint32_t m_hi = ptx::funnel_shl(lo, static_cast<uint32_t>(hi), s);
    // 21 bits below ULP; for shift_amount <= 20 (s <= 18), shortfall < 1/2 unit of guard.
    uint32_t guard = ptx::funnel_shl(frac, lo, shift_amount + 10u);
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
        ptx::pack_i64_lo_hi(r_lo, r_hi),
        __fadd_rn(biased_exp, __int_as_float(0x4B400003 - static_cast<int32_t>(shift_amount)))
    );

    bool ambiguous = (((guard + 1u) ^ 0x00100000u) & 0x001FFFFEu) == 0u;
    bool cold = ambiguous || (shift_amount >= 21u) || !(fabsf(r.exp) < 1022.0f);
    if (FP64_EMU_UNLIKELY(cold)) {
        // Resolve exact halfway ties inline when the 96-bit sum has zero truncation error
        // (common with small-integer / binary-rational factors like 2, 3, 4, 5, 0.5).
        if (shift_amount < 21u && fabsf(r.exp) < 1022.0f &&
            (static_cast<uint32_t>(a.m) == 0u || static_cast<uint32_t>(b.m) == 0u) && n <= 32u &&
            (!swap || x.mid == 0u)) {
            if ((guard & 0x001FFFFFu) == 0x00100000u && (frac << (shift_amount + 10u)) == 0u) {
                r.m &= ~0x100LL;
            }
        } else {
            r = Fallback::fma(a, b, c);
        }
    }
    return r;
}

template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE U fma_presplit_fallback(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    U c
) noexcept {
    // Handle exact zeros out-of-line so hot loops keep their instruction footprint while skipping
    // SoftFloat 3e on sparse zeros and k == 0 zero-initialised reductions.
    const float p_exp = __fadd_rn(a_exp4, b_exp);
    if (p_exp == -kInf && c.exp == c.exp) {
        return (c.exp == -kInf)
                   ? U::from_raw(
                         (((a1 ^ b1) ^ static_cast<int32_t>(ptx::high_u32(c.m))) < 0) ? kOne : c.m,
                         -kInf
                     )
                   : c;
    }
    if (c.exp == -kInf && fabsf(p_exp) < 1016.0f) {
        return round_product_normal<U>(
            ptx::mul_exact_presplit(a0, a1, b0, b1), __fsub_rn(p_exp, 4.0f)
        );
    }
    U a = U::from_raw(
        (static_cast<int64_t>(a1) << 32) + static_cast<int64_t>(a0), __fsub_rn(a_exp4, 4.0f)
    );
    U b = U::from_raw((static_cast<int64_t>(b1) << 32) + static_cast<int64_t>(b0), b_exp);
    return Fallback::fma(a, b, c);
}

// Branch-free fast path of fma_presplit for |p_exp - c.exp| < 32: uses three 32-bit funnel shifts
// instead of the general 64-bit n >= 64 / n < 64 alignment path, and sets cold=true whenever
// n >= 32, shift_amount >= 21, near-tie, or out-of-range so the caller dispatches to
// fma_presplit_fallback.
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U fma_presplit_fast(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    U c,
    bool& cold
) noexcept {
    ptx::product96 x = ptx::mul_hi96_presplit(a0, a1, b0, b1);
    int64_t p = x.top;
    float p_exp = __fadd_rn(a_exp4, b_exp);

    float diff = __fsub_rn(p_exp, c.exp);
    bool swap = (diff < 0.0f);
    uint32_t n = ptx::shift_count(diff);
    int64_t small = swap ? p : c.m;
    int64_t sum = swap ? c.m : p;

    uint32_t frac;
    asm("{\n\t"
        ".reg .u32 sml, smh, al, sl, sh, f;\n\t"
        ".reg .s32 ah;\n\t"
        ".reg .pred psw;\n\t"
        "mov.b64         {sml, smh}, %2;\n\t"
        "mov.b64         {sl, sh}, %0;\n\t"
        "setp.lt.f32     psw, %5, 0f00000000;\n\t"
        "mov.u32         f, %3;\n\t"
        "@psw shr.u32    f, %3, %4;\n\t"
        "shf.r.clamp.b32 %1, 0, sml, %4;\n\t"
        "shf.r.clamp.b32 al, sml, smh, %4;\n\t"
        "shr.s32         ah, smh, %4;\n\t"
        "add.cc.u32      %1, %1, f;\n\t"
        "addc.cc.u32     sl, sl, al;\n\t"
        "addc.u32        sh, sh, ah;\n\t"
        "mov.b64         %0, {sl, sh};\n\t"
        "}"
        : "+l"(sum), "=r"(frac)
        : "l"(small), "r"(x.mid), "r"(n), "f"(diff));

    float e = ptx::max_exp(p_exp, c.exp);
    auto hi = static_cast<int32_t>(ptx::high_u32(sum));
    auto lo = static_cast<uint32_t>(sum);
    uint32_t shift_amount;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(shift_amount) : "r"(hi));
    uint32_t s = shift_amount - 2u;
    uint32_t m_lo = ptx::funnel_shl(frac, lo, s);
    uint32_t m_hi = ptx::funnel_shl(lo, static_cast<uint32_t>(hi), s);
    uint32_t guard = ptx::funnel_shl(frac, lo, shift_amount + 10u);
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
        ptx::pack_i64_lo_hi(r_lo, r_hi),
        __fadd_rn(
            __fsub_rn(e, ptx::kFloatToIntMagic),
            __int_as_float(0x4B400003 - static_cast<int32_t>(shift_amount))
        )
    );

    bool ambiguous = (((guard + 1u) ^ 0x00100000u) & 0x001FFFFEu) == 0u;
    cold = ambiguous || (shift_amount >= 21u) || (n >= 32u) || !(fabsf(r.exp) < 1022.0f);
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
    bool cold = false;
    U r = fma_presplit_fast(a0, a1, a_exp4, b0, b1, b_exp, c, cold);
    if (FP64_EMU_UNLIKELY(cold)) {
        r = fma_presplit_fallback<U, Fallback>(a0, a1, a_exp4, b0, b1, b_exp, c);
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
    int64_t larger_mantissa = swap ? c.m : p.m;
    int64_t sum =
        larger_mantissa + ptx::shift_right_arith64(swap ? p.m : c.m, ptx::shift_count(diff));

    auto sum_hi = static_cast<uint32_t>(static_cast<uint64_t>(sum) >> 32);
    bool overflowed_61 = ptx::mantissa_ge_2p61(sum);
    bool gt62 = (sum_hi + 0x40000000u) >= 0x80000000u;
    int32_t down = gt62 ? 2 : (overflowed_61 ? 1 : 0);
    ufp64_fast r = ufp64_fast::from_raw(sum >> down, ptx::max_exp(p.exp, c.exp));
    r.exp = overflowed_61 ? __fadd_rn(r.exp, 1.0f) : r.exp;
    r.exp = gt62 ? __fadd_rn(r.exp, 1.0f) : r.exp;

    bool need_cold = ptx::mantissa_lt_2p60(sum) || far;
    if (ptx::any(need_cold)) {
        int64_t raw = far ? larger_mantissa : sum;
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
            uint32_t s = ptx::leading_sign_shift_amount(hi) - 3u;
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
