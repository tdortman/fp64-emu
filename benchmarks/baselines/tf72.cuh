#ifndef FP64_EMU_TF72_CUH
#define FP64_EMU_TF72_CUH

#include <type_traits>

#include <fp64_emu/detail/config.cuh>
#include "df64.cuh"

// Triple-Float (TF72 / triple-word float3, ~72-bit significand, 8-bit exponent).
// Branch-free >=53-bit FP32-expansion baseline implementing Kouya (2026)
// Algorithm 2 TW-FMA (arXiv:2607.11391, 72 flops) and corresponding TW-Mul/TW-Add.

namespace fp64_emu {

struct tf72 {
    float x0;
    float x1;
    float x2;

    tf72() = default;
    tf72(const tf72&) = default;
    tf72(tf72&&) = default;
    tf72& operator=(const tf72&) = default;
    tf72& operator=(tf72&&) = default;
    ~tf72() = default;

    FP64_EMU_HOST_DEVICE constexpr tf72(float a0, float a1, float a2) noexcept
        : x0(a0), x1(a1), x2(a2) {}

    FP64_EMU_HOST_DEVICE explicit tf72(double v) noexcept {
        x0 = detail::fp32::double_to_float_rn(v);
        double r1 = v - static_cast<double>(x0);
        x1 = detail::fp32::double_to_float_rn(r1);
        double r2 = r1 - static_cast<double>(x1);
        x2 = detail::fp32::double_to_float_rn(r2);
    }

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE explicit operator double() const noexcept {
        return static_cast<double>(x0) + (static_cast<double>(x1) + static_cast<double>(x2));
    }
};

static_assert(sizeof(tf72) == 12);
static_assert(std::is_trivially_copyable_v<tf72>);
static_assert(std::is_trivially_default_constructible_v<tf72>);
static_assert(std::is_standard_layout_v<tf72>);

namespace detail {

// Three-pass branch-free renormalisation (Kouya 2026 Alg. 2).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 renorm3(float b, float m1, float m2) noexcept {
    df64 p1a = fast_two_sum(b, m1);
    df64 p1b = two_sum(p1a.lo, m2);
    df64 p2a = two_sum(p1a.hi, p1b.hi);
    df64 p2b = fast_two_sum(p2a.lo, p1b.lo);
    df64 p3a = fast_two_sum(p2a.hi, p2b.hi);
    df64 p3b = fast_two_sum(p3a.lo, p2b.lo);
    return {p3a.hi, p3b.hi, p3b.lo};
}

}  // namespace detail

// Kouya (2026) Algorithm 2 branch-free TW-FMA (72 flops).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 fma(tf72 x, tf72 y, tf72 c) noexcept {
    df64 p00 = two_prod(x.x0, y.x0);
    df64 p01 = two_prod(x.x0, y.x1);
    df64 p10 = two_prod(x.x1, y.x0);

    float p02 = detail::fp32::mul_rn(x.x0, y.x2);
    float p11 = detail::fp32::mul_rn(x.x1, y.x1);
    float p20 = detail::fp32::mul_rn(x.x2, y.x0);

    float sigma = detail::fp32::add_rn(detail::fp32::add_rn(p02, p20), p11);
    float g = detail::fp32::add_rn(
        detail::fp32::add_rn(detail::fp32::add_rn(p01.lo, p10.lo), sigma), c.x2
    );

    df64 a1 = two_sum(p01.hi, p10.hi);
    df64 a2 = two_sum(a1.hi, p00.lo);
    df64 a3 = two_sum(a2.hi, c.x1);

    g = detail::fp32::add_rn(g, detail::fp32::add_rn(detail::fp32::add_rn(a1.lo, a2.lo), a3.lo));

    df64 br = two_sum(p00.hi, c.x0);
    df64 m12 = two_sum(br.lo, a3.hi);
    float m2 = detail::fp32::add_rn(m12.lo, g);

    return detail::renorm3(br.hi, m12.hi, m2);
}

// 21-FLOP Anchored-FMA triple-float multiply (~64-bit precision, <= 1 ULP IEEE FP64).
// Uses an exponent-anchored accumulator M = p0 * 2^-19 so all three ~2^-24 cross/error
// terms (e0, x0*y1, x1*y0) absorb via Sterbenz-exact anchored FMAs without TwoSum (6 flops
// each) or 3-pass renormalization (21 flops), cutting FLOP count from 46 to 21 (~2.1x faster).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 mul_anchored(tf72 x, tf72 y) noexcept {
    float p0 = detail::fp32::mul_rn(x.x0, y.x0);
    float e0 = detail::fp32::fma_rn(x.x0, y.x0, -p0);
    float anchor = detail::fp32::mul_rn(p0, 1.9073486328125e-6f);  // 2^-19 exact

    float s1 = detail::fp32::add_rn(anchor, e0);
    float d1 = detail::fp32::add_rn(s1, -anchor);
    float r1 = detail::fp32::add_rn(e0, -d1);

    float s2 = detail::fp32::fma_rn(x.x0, y.x1, s1);
    float d2 = detail::fp32::add_rn(s2, -s1);
    float r2 = detail::fp32::fma_rn(x.x0, y.x1, -d2);

    float s3 = detail::fp32::fma_rn(x.x1, y.x0, s2);
    float d3 = detail::fp32::add_rn(s3, -s2);
    float r3 = detail::fp32::fma_rn(x.x1, y.x0, -d3);

    float m1 = detail::fp32::add_rn(s3, -anchor);
    float t = detail::fp32::add_rn(detail::fp32::add_rn(r1, r2), r3);
    t = detail::fp32::fma_rn(x.x1, y.x1, t);
    t = detail::fp32::fma_rn(x.x2, y.x0, t);
    float m2 = detail::fp32::fma_rn(x.x0, y.x2, t);

    float z0 = detail::fp32::add_rn(p0, m1);
    float z1 = detail::fp32::add_rn(m1, -detail::fp32::add_rn(z0, -p0));
    return {z0, z1, m2};
}

// Branch-free TW-Mul (46 flops, Fabiano-Muller-Picot / Kouya).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 mul(tf72 x, tf72 y) noexcept {
    df64 p00 = two_prod(x.x0, y.x0);
    df64 p01 = two_prod(x.x0, y.x1);
    df64 p10 = two_prod(x.x1, y.x0);

    float sigma = detail::fp32::fma_rn(
        x.x0, y.x2, detail::fp32::fma_rn(x.x2, y.x0, detail::fp32::mul_rn(x.x1, y.x1))
    );
    float g = detail::fp32::add_rn(detail::fp32::add_rn(p01.lo, p10.lo), sigma);

    df64 a1 = two_sum(p01.hi, p10.hi);
    df64 a2 = two_sum(a1.hi, p00.lo);
    g = detail::fp32::add_rn(g, detail::fp32::add_rn(a1.lo, a2.lo));

    return detail::renorm3(p00.hi, a2.hi, g);
}

// Branch-free TW-Add (~54 flops).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 add(tf72 x, tf72 y) noexcept {
    df64 s0 = two_sum(x.x0, y.x0);
    df64 s1 = two_sum(x.x1, y.x1);
    float s2 = detail::fp32::add_rn(x.x2, y.x2);

    df64 t1 = two_sum(s0.lo, s1.hi);
    float g = detail::fp32::add_rn(detail::fp32::add_rn(t1.lo, s1.lo), s2);
    return detail::renorm3(s0.hi, t1.hi, g);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 sub(tf72 x, tf72 y) noexcept {
    return add(x, {-y.x0, -y.x1, -y.x2});
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr tf72 operator+(tf72 a) noexcept {
    return a;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr tf72 operator-(tf72 a) noexcept {
    return {-a.x0, -a.x1, -a.x2};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 operator+(tf72 a, tf72 b) noexcept {
    return add(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 operator-(tf72 a, tf72 b) noexcept {
    return sub(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE tf72 operator*(tf72 a, tf72 b) noexcept {
    return mul(a, b);
}

FP64_EMU_HOST_DEVICE tf72& operator+=(tf72& a, tf72 b) noexcept {
    a = add(a, b);
    return a;
}

FP64_EMU_HOST_DEVICE tf72& operator-=(tf72& a, tf72 b) noexcept {
    a = sub(a, b);
    return a;
}

FP64_EMU_HOST_DEVICE tf72& operator*=(tf72& a, tf72 b) noexcept {
    a = mul(a, b);
    return a;
}

}  // namespace fp64_emu

#endif  // FP64_EMU_TF72_CUH
