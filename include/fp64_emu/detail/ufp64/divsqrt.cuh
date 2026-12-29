#ifndef FP64_EMU_DETAIL_UFP64_DIVSQRT_CUH
#define FP64_EMU_DETAIL_UFP64_DIVSQRT_CUH

#include <cmath>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/mul.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

namespace fp64_emu::detail::unpacked {

// Multiply 61-bit `a` by 1-limb Q2.30 signed seed `r_q30` (|r_q30| in [2^29, 2^30])
// using 2 IMAD.WIDE.S32 instructions: returns (a * r_q30) / 2^30.
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t smul62_by_q30(int64_t a, int32_t r_q30) noexcept {
    auto a0 = static_cast<int32_t>(a);
    int32_t a1 = ptx::balanced_hi(a);
    int64_t mid;
    int64_t prod_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a0), "r"(r_q30));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(prod_hi) : "r"(a1), "r"(r_q30));
    return (prod_hi << 2) + (mid >> 30);
}

// Compute a 23-bit signed Q2.30 reciprocal seed for the normalised mantissa
// |m| in [2^60, 2^61] via FP32 MUFU.RCP, rounding the mantissa to nearest FP32
// and keeping sign directly in the FP32 bits.
FP64_EMU_NODISCARD FP64_EMU_DEVICE int32_t rcp_seed_q30(int64_t m) noexcept {
    auto m_hi = static_cast<int32_t>(m >> 32);
    auto mag_hi = static_cast<uint32_t>(::abs(m_hi));
    uint32_t fbits = ((mag_hi + 16u) >> 5) + 0x3F000000u;
    float r0f;
    asm("rcp.approx.ftz.f32 %0, %1;" : "=f"(r0f) : "f"(__uint_as_float(fbits)));
    r0f = ::fminf(::fmaxf(r0f, 0.5f), 1.0f);
    uint32_t r0_q30 = (__float_as_uint(__fadd_rn(r0f, 1.0f)) - 0x3F800000u) << 7;
    int32_t s = m_hi >> 31;
    return (static_cast<int32_t>(r0_q30) ^ s) - s;
}

// Round a quotient estimate m ~ a.m / b.m * 2^(60 + k) that is off by less than half an ULP: the
// sign of the exact remainder at the midpoint of m's 53-bit interval picks the end. A quotient in
// the normal range never lies on a midpoint. The remainder fits 64 bits, so it is computed mod
// 2^64.
template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U
round_quotient(int64_t m, uint32_t k, float e, U a, U b) noexcept {
    int64_t mid = (m & ~0xFFLL) | 0x80LL;
    uint64_t num = static_cast<uint64_t>(static_cast<uint32_t>(a.m) << (13u + k)) << 32;
    auto rem = static_cast<int64_t>(num - static_cast<uint64_t>((mid >> 7) * (b.m >> 8)));
    bool above = (rem ^ b.m) >= 0LL;
    U r = U::from_raw((above ? mid + 0x80LL : mid) & ~0xFFLL, e);
    if (FP64_EMU_UNLIKELY(!(fabsf(e) < 1022.0f))) r = Fallback::div(a, b);
    return r;
}

// Reciprocal 2^120 / b of a mantissa, in [2^59, 2^60] up to sign, via 23-bit FP32 MUFU.RCP seed
// + one cubic step r0 * (1 + e + e^2). Off by a few units.
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t rcp_q60(int64_t b) noexcept {
    int32_t r0_q30 = rcp_seed_q30(b);
    int64_t e_q60 = (1LL << 60) - smul62_by_q30(b, r0_q30);
    auto e_top = static_cast<int32_t>(e_q60 >> 14);
    int64_t d_q60 = e_q60 + __mulhi(e_top, e_top);
    auto d0 = static_cast<int32_t>(d_q60);
    int32_t d1 = ptx::balanced_hi(d_q60);
    int64_t lo;
    int64_t y;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(lo) : "r"(r0_q30), "r"(d0));
    y = lo >> 30;
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(y) : "r"(r0_q30), "r"((1 << 30) + d1 * 4));
    return y;
}

template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U rcp(U b) noexcept {
    int64_t y = rcp_q60(b.m);
    uint32_t k = (ptx::high_u32(y) + 0x10000000u) < 0x20000000u ? 1u : 0u;
    float e = __fsub_rn((k != 0u) ? -1.0f : 0.0f, b.exp);
    return round_quotient<U, Fallback>(y << k, k, e, U::from_raw(kOne, 0.0f), b);
}

template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U div(U a, U b) noexcept {
    int64_t top = ptx::smul61_top64(a.m, rcp_q60(b.m));
    uint32_t k = (ptx::high_u32(top) + 0x01000000u) < 0x02000000u ? 1u : 0u;
    float e = __fsub_rn(a.exp, b.exp);
    e = (k != 0u) ? __fadd_rn(e, -1.0f) : e;
    return round_quotient<U, Fallback>(top << (4u + k), k, e, a, b);
}

// Split a >= 0 for (r)sqrt: returns FP32 x = m * 2^odd in [1, 4], with exp = 2 * half + odd.
// +-Inf exponents give half = +-Inf and odd = 0.
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE float sqrt_split(U a, uint32_t& odd, float& half) noexcept {
    half = __fsub_rn(
        __fmaf_rn(__fadd_rn(a.exp, -0.5f), 0.5f, ptx::kFloatToIntMagic), ptx::kFloatToIntMagic
    );
    odd = __float_as_uint(__fadd_rn(a.exp, ptx::kFloatToIntMagic)) & 1u;
    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    return __uint_as_float(((mag_hi + 16u) >> 5) + (0x3F000000u | (odd << 23)));
}

// Inverse square root 1/sqrt(a) via FP32 MUFU.RSQ seed + one cubic step y0 * (1 + e/2 + 3e^2/8),
// with the first-order correction applied in full. The mantissa keeps all 61 bits.
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U rsqrt_estimate(U a) noexcept {
    uint32_t odd;
    float half;
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(sqrt_split(a, odd, half)));
    // Clamp to [0.5, 1.0] so any PTX-legal rsqrt.approx.f32 seed (rel err <= 2^-22.9)
    // stays inside the linear Q23 decode interval across all SM architectures.
    y0f = ::fminf(::fmaxf(y0f, 0.5f), 1.0f);
    uint32_t y0_q23 = __float_as_uint(__fadd_rn(y0f, 1.0f)) - 0x3F800000u;

    uint64_t y2_q46;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(y2_q46) : "r"(y0_q23), "r"(y0_q23));
    uint64_t y2_q63 = y2_q46 << (17u + odd);

    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    auto a0 = static_cast<uint32_t>(a.m);
    auto y2_lo = static_cast<uint32_t>(y2_q63);
    auto y2_hi = static_cast<uint32_t>(y2_q63 >> 32);
    uint64_t mid;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(mid) : "r"(mag_hi), "r"(y2_lo));
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(y2_hi));
    uint64_t xy2_q59 = mid >> 32;
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(xy2_q59) : "r"(mag_hi), "r"(y2_hi));
    auto e_q59 = static_cast<int64_t>((1ULL << 59) - xy2_q59);

    // d = e/2 + 3e^2/8 in Q61; the FP32 second-order term is good to the last bit.
    float ef = ptx::small_to_float(static_cast<int32_t>(e_q59 >> 17));
    float d2 = __fmaf_rn(__fmul_rn(ef, 0.75f * 0x1p-24f), ef, ptx::kFloatToIntMagic);
    int64_t d_q61 = e_q59 + e_q59 + (__float_as_int(d2) - 0x4B400000);

    // y0 * (1 + d) in Q61.
    uint32_t y0_q31 = y0_q23 << 8;
    uint32_t lo = __umulhi(y0_q31, static_cast<uint32_t>(d_q61));
    uint64_t p = lo + lo;
    asm("mad.wide.u32 %0, %1, %2, %0;"
        : "+l"(p)
        : "r"(y0_q31), "r"((1u << 30) + (static_cast<uint32_t>(d_q61 >> 32) << 1)));
    auto final_mantissa = static_cast<int64_t>(p);
    float final_exp = __fsub_rn(-1.0f, half);

    // +-0 gives +-Inf; anything else negative gives NaN.
    if (static_cast<int32_t>(mag_hi) < 0) {
        final_mantissa = a.m;
        if (a.exp > -kInf) final_exp = kNaN;
    }
    return U::from_raw(final_mantissa, final_exp);
}

// Within 1 ULP, not always correctly rounded.
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U rsqrt(U a) noexcept {
    U r = rsqrt_estimate(a);
    return U::from_raw((r.m + 0x80LL) & ~0xFFLL, r.exp);
}

// Square root via FP32 MUFU.RSQ seed y0, s0 = x * y0, and the exact residual r = x - s0^2:
// s0 + (r * y0 / 2) * (1 - (s0 * y0 - 1) - r * y0^2 / 4). The mantissa keeps all 61 bits and is
// meaningful only for a >= 0; the exponent covers every input.
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U sqrt_estimate(U a, uint32_t& odd) noexcept {
    float half;
    float xf = sqrt_split(a, odd, half);
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(xf));
    // Clamp y0f to [0.5, 1.0] and s0f to [1.0, 2.0] so any PTX-legal rsqrt.approx.f32 seed
    // (rel err <= 2^-22.9) stays inside the linear Q23/Q30 decode intervals across all SMs.
    y0f = ::fminf(::fmaxf(y0f, 0.5f), 1.0f);
    float y0p1 = __fadd_rn(y0f, 1.0f);
    y0f = __fsub_rn(y0p1, 1.0f);
    float s0f = ::fminf(::fmaxf(__fmul_rn(xf, y0f), 1.0f), 2.0f);
    uint32_t y0_q30 = (__float_as_uint(y0p1) - 0x3F800000u) << 7;
    uint32_t s0_q30 = (__float_as_uint(s0f) - 0x3F000000u) << 7;

    uint64_t s2_q60;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(s2_q60) : "r"(s0_q30), "r"(s0_q30));
    auto r_q60 = static_cast<int64_t>((static_cast<uint64_t>(a.m) << odd) - s2_q60);

    // The FP32 second-order term is good to the last bit.
    float tf = __fmul_rn(ptx::small_to_float(static_cast<int32_t>(r_q60 >> 20)), y0f);
    float eps = __fmaf_rn(s0f, y0f, -1.0f);
    float corr = __fmaf_rn(__fmul_rn(tf, 0x1p-42f), y0f, eps);
    float second = __fmaf_rn(__fmul_rn(tf, -0x1p19f), corr, ptx::kFloatToIntMagic);

    // s0 + r * y0 / 2 in Q60.
    uint32_t lo = __umulhi(static_cast<uint32_t>(r_q60), y0_q30 + y0_q30);
    int64_t p = static_cast<int64_t>(lo) + (__float_as_int(second) - 0x4B400000);
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(p) : "r"(s0_q30), "r"(1u << 30));
    asm("mad.wide.s32 %0, %1, %2, %0;"
        : "+l"(p)
        : "r"(static_cast<int32_t>(r_q60 >> 32) * 2), "r"(y0_q30));
    // -0 stays -0; anything else negative gives NaN.
    bool invalid = a.m < 0LL && a.exp > -kInf;
    return U::from_raw(p, invalid ? kNaN : half);
}

// Rounds the estimate by the sign of the exact residual x - mid^2 at the midpoint of its 53-bit
// interval, mod 2^64. A square root never lies on a midpoint.
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U sqrt(U a) noexcept {
    uint32_t odd;
    U r = sqrt_estimate(a, odd);
    int64_t mid = (r.m & ~0xFFLL) | 0x80LL;
    uint64_t root = static_cast<uint64_t>(mid) >> 7;
    auto rem = static_cast<int64_t>(
        (static_cast<uint64_t>(static_cast<uint32_t>(a.m) << (14u + odd)) << 32) - root * root
    );
    r.m = (rem >= 0LL ? mid + 0x80LL : mid) & ~0xFFLL;
    // +-0 and +Inf keep their mantissa; that of a NaN is ignored.
    if (a.m < 0LL || !(fabsf(a.exp) < kInf)) r.m = a.m;
    return r;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast rcp_fast(ufp64_fast b) noexcept {
    int64_t y = rcp_q60(b.m);
    bool small = ptx::mantissa_lt_2p60(y);
    return ufp64_fast::from_raw(y << (small ? 1 : 0), __fsub_rn(small ? -1.0f : 0.0f, b.exp));
}

// x/0, x/Inf, 0/0, and Inf/Inf follow from the FP32 exponents.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast div_fast(ufp64_fast a, ufp64_fast b) noexcept {
    return mul_fast(a, rcp_fast(b));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast rsqrt_fast(ufp64_fast a) noexcept {
    return rsqrt_estimate(a);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast sqrt_fast(ufp64_fast a) noexcept {
    uint32_t odd;
    ufp64_fast r = sqrt_estimate(a, odd);
    return ufp64_fast::from_raw((a.m < 0LL) ? a.m : r.m, r.exp);
}

}  // namespace fp64_emu::detail::unpacked

#endif  // FP64_EMU_DETAIL_UFP64_DIVSQRT_CUH
