#pragma once
#include "df64.cuh"

// Triple-Float (TF72 / triple-word float3, ~72-bit significand, 8-bit exponent).
// Branch-free >=53-bit FP32-expansion baseline implementing Kouya (2026)
// Algorithm 2 TW-FMA (arXiv:2607.11391, 72 flops) and corresponding TW-Mul/TW-Add.

namespace fp64_emu {

struct tf72 {
    float x0;
    float x1;
    float x2;
};

__device__ __forceinline__ tf72 tf72_from_double(double v) {
    float a0 = __double2float_rn(v);
    double r1 = v - static_cast<double>(a0);
    float a1 = __double2float_rn(r1);
    double r2 = r1 - static_cast<double>(a1);
    float a2 = __double2float_rn(r2);
    return {a0, a1, a2};
}

__device__ __forceinline__ double tf72_to_double(tf72 a) {
    return static_cast<double>(a.x0) + (static_cast<double>(a.x1) + static_cast<double>(a.x2));
}

// Three-pass branch-free renormalisation (Kouya 2026 Alg. 2).
__device__ __forceinline__ tf72 tf72_renorm3(float b, float m1, float m2) {
    df64 p1a = fast_two_sum(b, m1);
    df64 p1b = two_sum(p1a.lo, m2);
    df64 p2a = two_sum(p1a.hi, p1b.hi);
    df64 p2b = fast_two_sum(p2a.lo, p1b.lo);
    df64 p3a = fast_two_sum(p2a.hi, p2b.hi);
    df64 p3b = fast_two_sum(p3a.lo, p2b.lo);
    return {p3a.hi, p3b.hi, p3b.lo};
}

// Kouya (2026) Algorithm 2 branch-free TW-FMA (72 flops).
__device__ __forceinline__ tf72 tf72_fma_kouya2026(tf72 x, tf72 y, tf72 c) {
    df64 p00 = two_prod(x.x0, y.x0);
    df64 p01 = two_prod(x.x0, y.x1);
    df64 p10 = two_prod(x.x1, y.x0);

    float p02 = __fmul_rn(x.x0, y.x2);
    float p11 = __fmul_rn(x.x1, y.x1);
    float p20 = __fmul_rn(x.x2, y.x0);

    float sigma = __fadd_rn(__fadd_rn(p02, p20), p11);
    float g = __fadd_rn(__fadd_rn(__fadd_rn(p01.lo, p10.lo), sigma), c.x2);

    df64 a1 = two_sum(p01.hi, p10.hi);
    df64 a2 = two_sum(a1.hi, p00.lo);
    df64 a3 = two_sum(a2.hi, c.x1);

    g = __fadd_rn(g, __fadd_rn(__fadd_rn(a1.lo, a2.lo), a3.lo));

    df64 br = two_sum(p00.hi, c.x0);
    df64 m12 = two_sum(br.lo, a3.hi);
    float m2 = __fadd_rn(m12.lo, g);

    return tf72_renorm3(br.hi, m12.hi, m2);
}

// 21-FLOP Anchored-FMA triple-float multiply (~64-bit precision, <= 1 ULP IEEE FP64).
// Uses an exponent-anchored accumulator M = p0 * 2^-19 so all three ~2^-24 cross/error
// terms (e0, x0*y1, x1*y0) absorb via Sterbenz-exact anchored FMAs without TwoSum (6 flops
// each) or 3-pass renormalization (21 flops), cutting FLOP count from 46 to 21 (~2.1x faster).
__device__ __forceinline__ tf72 tf72_mul_anchored(tf72 x, tf72 y) {
    float p0 = __fmul_rn(x.x0, y.x0);
    float e0 = __fmaf_rn(x.x0, y.x0, -p0);
    float anchor = __fmul_rn(p0, 1.9073486328125e-6f);  // 2^-19 exact

    float s1 = __fadd_rn(anchor, e0);
    float d1 = __fadd_rn(s1, -anchor);
    float r1 = __fadd_rn(e0, -d1);

    float s2 = __fmaf_rn(x.x0, y.x1, s1);
    float d2 = __fadd_rn(s2, -s1);
    float r2 = __fmaf_rn(x.x0, y.x1, -d2);

    float s3 = __fmaf_rn(x.x1, y.x0, s2);
    float d3 = __fadd_rn(s3, -s2);
    float r3 = __fmaf_rn(x.x1, y.x0, -d3);

    float m1 = __fadd_rn(s3, -anchor);
    float t = __fadd_rn(__fadd_rn(r1, r2), r3);
    t = __fmaf_rn(x.x1, y.x1, t);
    t = __fmaf_rn(x.x2, y.x0, t);
    float m2 = __fmaf_rn(x.x0, y.x2, t);

    float z0 = __fadd_rn(p0, m1);
    float z1 = __fadd_rn(m1, -__fadd_rn(z0, -p0));
    return {z0, z1, m2};
}

// Branch-free TW-Mul (46 flops, Fabiano-Muller-Picot / Kouya).
__device__ __forceinline__ tf72 tf72_mul_sota(tf72 x, tf72 y) {
    df64 p00 = two_prod(x.x0, y.x0);
    df64 p01 = two_prod(x.x0, y.x1);
    df64 p10 = two_prod(x.x1, y.x0);

    float sigma = __fmaf_rn(x.x0, y.x2, __fmaf_rn(x.x2, y.x0, __fmul_rn(x.x1, y.x1)));
    float g = __fadd_rn(__fadd_rn(p01.lo, p10.lo), sigma);

    df64 a1 = two_sum(p01.hi, p10.hi);
    df64 a2 = two_sum(a1.hi, p00.lo);
    g = __fadd_rn(g, __fadd_rn(a1.lo, a2.lo));

    return tf72_renorm3(p00.hi, a2.hi, g);
}

// Branch-free TW-Add (~54 flops).
__device__ __forceinline__ tf72 tf72_add_sota(tf72 x, tf72 y) {
    df64 s0 = two_sum(x.x0, y.x0);
    df64 s1 = two_sum(x.x1, y.x1);
    float s2 = __fadd_rn(x.x2, y.x2);

    df64 t1 = two_sum(s0.lo, s1.hi);
    float g = __fadd_rn(__fadd_rn(t1.lo, s1.lo), s2);
    return tf72_renorm3(s0.hi, t1.hi, g);
}

}  // namespace fp64_emu
