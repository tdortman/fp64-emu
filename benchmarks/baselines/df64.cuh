#ifndef FP64_EMU_DF64_CUH
#define FP64_EMU_DF64_CUH

#include <bit>
#include <cmath>
#include <cstdint>
#include <type_traits>

#include <fp64_emu/detail/config.cuh>

// Double-Float (DF64 / float-float, ~48-bit significand, 8-bit exponent).
// Includes baseline algorithms (Joldes-Muller-Popescu 2017, Zhang-Aiken 2025,
// Kouya 2026 arXiv:2607.11391) alongside FMA-fused, deferred-renormalisation,
// and SFU-seeded division/rsqrt/sqrt variants.

namespace fp64_emu {

namespace detail::fp32 {

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float add_rn(float a, float b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __fadd_rn(a, b);
#else
    return a + b;
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float sub_rn(float a, float b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __fsub_rn(a, b);
#else
    return a - b;
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float mul_rn(float a, float b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __fmul_rn(a, b);
#else
    return a * b;
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float fma_rn(float a, float b, float c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __fmaf_rn(a, b, c);
#else
    return std::fma(a, b, c);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float div_fast(float a, float b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __fdividef(a, b);
#else
    return a / b;
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float rsqrt_f32(float a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return rsqrtf(a);
#else
    return 1.0f / std::sqrt(a);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float double_to_float_rn(double x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __double2float_rn(x);
#else
    return static_cast<float>(x);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint32_t f32_to_bits(float x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __float_as_uint(x);
#else
    return std::bit_cast<uint32_t>(x);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float bits_to_f32(uint32_t u) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __uint_as_float(u);
#else
    return std::bit_cast<float>(u);
#endif
}

}  // namespace detail::fp32

struct df64 {
    float hi;
    float lo;

    df64() = default;
    df64(const df64&) = default;
    df64(df64&&) = default;
    df64& operator=(const df64&) = default;
    df64& operator=(df64&&) = default;
    ~df64() = default;

    FP64_EMU_HOST_DEVICE constexpr df64(float h, float l) noexcept : hi(h), lo(l) {}

    FP64_EMU_HOST_DEVICE explicit df64(double x) noexcept {
        hi = detail::fp32::double_to_float_rn(x);
        lo = detail::fp32::double_to_float_rn(x - static_cast<double>(hi));
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr df64 from_const(double x) noexcept {
        auto h = static_cast<float>(x);
        auto l = static_cast<float>(x - static_cast<double>(h));
        return {h, l};
    }

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE explicit operator double() const noexcept {
        return static_cast<double>(hi) + static_cast<double>(lo);
    }
};

static_assert(sizeof(df64) == 8);
static_assert(std::is_trivially_copyable_v<df64>);
static_assert(std::is_trivially_default_constructible_v<df64>);
static_assert(std::is_standard_layout_v<df64>);

// Error-free transformations using explicit round-to-nearest intrinsics to
// prevent FMA contraction from breaking exact error cancellation.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 two_sum(float a, float b) noexcept {
    float s = detail::fp32::add_rn(a, b);
    float v = detail::fp32::sub_rn(s, a);
    float e = detail::fp32::add_rn(
        detail::fp32::sub_rn(a, detail::fp32::sub_rn(s, v)), detail::fp32::sub_rn(b, v)
    );
    return {s, e};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 fast_two_sum(float a, float b) noexcept {
    float s = detail::fp32::add_rn(a, b);
    float e = detail::fp32::sub_rn(b, detail::fp32::sub_rn(s, a));
    return {s, e};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 two_prod(float a, float b) noexcept {
    float p = detail::fp32::mul_rn(a, b);
    float e = detail::fp32::fma_rn(a, b, -p);
    return {p, e};
}

// Accurate DW addition (Joldes et al. Alg. 6 / Zhang-Aiken madd, 20 ops).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 add(df64 x, df64 y) noexcept {
    df64 s = two_sum(x.hi, y.hi);
    df64 t = two_sum(x.lo, y.lo);
    float c = detail::fp32::add_rn(s.lo, t.hi);
    df64 v = fast_two_sum(s.hi, c);
    float w = detail::fp32::add_rn(t.lo, v.lo);
    return fast_two_sum(v.hi, w);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 sub(df64 x, df64 y) noexcept {
    return add(x, {-y.hi, -y.lo});
}

// Sloppy DW addition (Joldes et al. Alg. 4, 11 ops).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 add_sloppy(df64 x, df64 y) noexcept {
    df64 s = two_sum(x.hi, y.hi);
    float v = detail::fp32::add_rn(x.lo, y.lo);
    float w = detail::fp32::add_rn(s.lo, v);
    return fast_two_sum(s.hi, w);
}

// FMA-based DW multiplication (Joldes et al. Alg. 12, 7 ops).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 mul(df64 x, df64 y) noexcept {
    df64 p = two_prod(x.hi, y.hi);
    float c = detail::fp32::fma_rn(x.hi, y.lo, detail::fp32::fma_rn(x.lo, y.hi, p.lo));
    return fast_two_sum(p.hi, c);
}

// Kouya (2026) Algorithm 1 branch-free DW-FMA (17 ops).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 fma_kouya2026(df64 x, df64 y, df64 c) noexcept {
    df64 p = two_prod(x.hi, y.hi);
    float p01 = detail::fp32::mul_rn(x.hi, y.lo);
    float p10 = detail::fp32::mul_rn(x.lo, y.hi);
    float l = detail::fp32::add_rn(p01, p10);
    float v = detail::fp32::add_rn(p.lo, c.lo);
    float w = detail::fp32::add_rn(v, l);
    df64 st = two_sum(p.hi, c.hi);
    float tp = detail::fp32::add_rn(st.lo, w);
    return fast_two_sum(st.hi, tp);
}

// FMA-fused branch-free DW-FMA (15 ops).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 fma(df64 x, df64 y, df64 c) noexcept {
    df64 p = two_prod(x.hi, y.hi);
    float w = detail::fp32::fma_rn(
        x.hi, y.lo, detail::fp32::fma_rn(x.lo, y.hi, detail::fp32::add_rn(p.lo, c.lo))
    );
    df64 st = two_sum(p.hi, c.hi);
    float tp = detail::fp32::add_rn(st.lo, w);
    return fast_two_sum(st.hi, tp);
}

// Deferred-renormalisation accumulating DW-FMA (12 ops); caller renormalises periodically with
// renorm.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 fma_lazy(df64 x, df64 y, df64 c) noexcept {
    df64 p = two_prod(x.hi, y.hi);
    float w = detail::fp32::fma_rn(
        x.hi, y.lo, detail::fp32::fma_rn(x.lo, y.hi, detail::fp32::add_rn(p.lo, c.lo))
    );
    df64 st = two_sum(p.hi, c.hi);
    return {st.hi, detail::fp32::add_rn(st.lo, w)};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 renorm(df64 a) noexcept {
    return fast_two_sum(a.hi, a.lo);
}

// DF64 division via SFU reciprocal + one residual refinement step (11 ops).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 div(df64 a, df64 b) noexcept {
    float q0 = detail::fp32::div_fast(a.hi, b.hi);
    df64 qb = two_prod(q0, b.hi);
    float r = detail::fp32::add_rn(
        detail::fp32::sub_rn(detail::fp32::sub_rn(a.hi, qb.hi), qb.lo),
        detail::fp32::fma_rn(-q0, b.lo, a.lo)
    );
    float q1 = detail::fp32::div_fast(r, b.hi);
    return fast_two_sum(q0, q1);
}

// DF64 rsqrt via SFU rsqrtf + one Newton-Raphson step.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 rsqrt(df64 a) noexcept {
    float y0 = detail::fp32::rsqrt_f32(a.hi);
    df64 y0_sq = two_prod(y0, y0);
    df64 ay = mul(a, y0_sq);
    float err = detail::fp32::sub_rn(detail::fp32::sub_rn(1.0f, ay.hi), ay.lo);
    float y1 = detail::fp32::mul_rn(0.5f * y0, err);
    return fast_two_sum(y0, y1);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 sqrt(df64 a) noexcept {
    float y0 = detail::fp32::rsqrt_f32(a.hi);
    float s0 = detail::fp32::mul_rn(a.hi, y0);
    df64 sq = two_prod(s0, s0);
    float rem =
        detail::fp32::add_rn(detail::fp32::sub_rn(detail::fp32::sub_rn(a.hi, sq.hi), sq.lo), a.lo);
    float s1 = detail::fp32::mul_rn(0.5f * y0, rem);
    return fast_two_sum(s0, s1);
}

// Natural log for positive normal df64 (no FP64 instructions).
// Range reduces a = m * 2^k with m in [sqrt(1/2), sqrt(2)], then evaluates
// 2 * atanh((m - 1) / (m + 1)) with a mixed FP32/DF64 polynomial.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 log_fast(df64 a) noexcept {
    uint32_t hi_bits = detail::fp32::f32_to_bits(a.hi);
    int k = static_cast<int>(hi_bits >> 23) - 127;
    k += (hi_bits & 0x007FFFFFu) >= 0x003504F3u ? 1 : 0;
    int k1 = k >> 1;
    int k2 = k - k1;
    float s1 = detail::fp32::bits_to_f32(static_cast<uint32_t>(127 - k1) << 23);
    float s2 = detail::fp32::bits_to_f32(static_cast<uint32_t>(127 - k2) << 23);
    df64 m = fast_two_sum(
        detail::fp32::mul_rn(detail::fp32::mul_rn(a.hi, s1), s2),
        detail::fp32::mul_rn(detail::fp32::mul_rn(a.lo, s1), s2)
    );

    df64 f = add(m, {-1.0f, 0.0f});
    df64 g = add_sloppy(m, {1.0f, 0.0f});
    df64 s = div(f, g);
    df64 z = mul(s, s);
    df64 u = {detail::fp32::mul_rn(2.0f, s.hi), detail::fp32::mul_rn(2.0f, s.lo)};

    float zf = z.hi;
    float rf = 1.0f / 19.0f;
    rf = detail::fp32::fma_rn(rf, zf, 1.0f / 17.0f);
    rf = detail::fp32::fma_rn(rf, zf, 1.0f / 15.0f);
    rf = detail::fp32::fma_rn(rf, zf, 1.0f / 13.0f);
    rf = detail::fp32::fma_rn(rf, zf, 1.0f / 11.0f);
    rf = detail::fp32::fma_rn(rf, zf, 1.0f / 9.0f);

    constexpr df64 kC3 = df64::from_const(1.0 / 3.0);
    constexpr df64 kC5 = df64::from_const(1.0 / 5.0);
    constexpr df64 kC7 = df64::from_const(1.0 / 7.0);
    constexpr df64 kLn2 = df64::from_const(0.693147180559945309417232121458176568);

    df64 r = fma(z, {rf, 0.0f}, kC7);
    r = fma(r, z, kC5);
    r = fma(r, z, kC3);
    df64 q = mul(r, z);
    df64 log_m = fma(u, q, u);

    auto kf = static_cast<float>(k);
    df64 kln2 = two_prod(kf, kLn2.hi);
    kln2 = fast_two_sum(kln2.hi, detail::fp32::fma_rn(kf, kLn2.lo, kln2.lo));
    return add(log_m, kln2);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr df64 operator+(df64 a) noexcept {
    return a;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr df64 operator-(df64 a) noexcept {
    return {-a.hi, -a.lo};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 operator+(df64 a, df64 b) noexcept {
    return add(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 operator-(df64 a, df64 b) noexcept {
    return sub(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 operator*(df64 a, df64 b) noexcept {
    return mul(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE df64 operator/(df64 a, df64 b) noexcept {
    return div(a, b);
}

FP64_EMU_HOST_DEVICE df64& operator+=(df64& a, df64 b) noexcept {
    a = add(a, b);
    return a;
}

FP64_EMU_HOST_DEVICE df64& operator-=(df64& a, df64 b) noexcept {
    a = sub(a, b);
    return a;
}

FP64_EMU_HOST_DEVICE df64& operator*=(df64& a, df64 b) noexcept {
    a = mul(a, b);
    return a;
}

FP64_EMU_HOST_DEVICE df64& operator/=(df64& a, df64 b) noexcept {
    a = div(a, b);
    return a;
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DF64_CUH
