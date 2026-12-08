#pragma once
#include <cuda_runtime.h>
#include <cstdint>

// Double-Float (DF64 / float-float, ~48-bit significand, 8-bit exponent).
// Includes baseline algorithms (Joldes-Muller-Popescu 2017, Zhang-Aiken 2025,
// Kouya 2026 arXiv:2607.11391) alongside FMA-fused, deferred-renormalisation,
// and SFU-seeded division/rsqrt/sqrt variants.

namespace fp64_emu {

struct df64 {
    float hi;
    float lo;
};

__device__ __forceinline__ df64 df64_from_double(double x) {
    float hi = __double2float_rn(x);
    float lo = __double2float_rn(x - static_cast<double>(hi));
    return {hi, lo};
}

__device__ __forceinline__ double df64_to_double(df64 a) {
    return static_cast<double>(a.hi) + static_cast<double>(a.lo);
}

// Error-free transformations using explicit round-to-nearest intrinsics to
// prevent FMA contraction from breaking exact error cancellation.
__device__ __forceinline__ df64 two_sum(float a, float b) {
    float s = __fadd_rn(a, b);
    float v = __fsub_rn(s, a);
    float e = __fadd_rn(__fsub_rn(a, __fsub_rn(s, v)), __fsub_rn(b, v));
    return {s, e};
}

__device__ __forceinline__ df64 fast_two_sum(float a, float b) {
    float s = __fadd_rn(a, b);
    float e = __fsub_rn(b, __fsub_rn(s, a));
    return {s, e};
}

__device__ __forceinline__ df64 two_prod(float a, float b) {
    float p = __fmul_rn(a, b);
    float e = __fmaf_rn(a, b, -p);
    return {p, e};
}

// Accurate DW addition (Joldes et al. Alg. 6 / Zhang-Aiken madd, 20 ops).
__device__ __forceinline__ df64 df64_add_sota(df64 x, df64 y) {
    df64 s = two_sum(x.hi, y.hi);
    df64 t = two_sum(x.lo, y.lo);
    float c = __fadd_rn(s.lo, t.hi);
    df64 v = fast_two_sum(s.hi, c);
    float w = __fadd_rn(t.lo, v.lo);
    return fast_two_sum(v.hi, w);
}

// Sloppy DW addition (Joldes et al. Alg. 4, 11 ops).
__device__ __forceinline__ df64 df64_add_sloppy(df64 x, df64 y) {
    df64 s = two_sum(x.hi, y.hi);
    float v = __fadd_rn(x.lo, y.lo);
    float w = __fadd_rn(s.lo, v);
    return fast_two_sum(s.hi, w);
}

// FMA-based DW multiplication (Joldes et al. Alg. 12, 7 ops).
__device__ __forceinline__ df64 df64_mul_sota(df64 x, df64 y) {
    df64 p = two_prod(x.hi, y.hi);
    float c = __fmaf_rn(x.hi, y.lo, __fmaf_rn(x.lo, y.hi, p.lo));
    return fast_two_sum(p.hi, c);
}

// Kouya (2026) Algorithm 1 branch-free DW-FMA (17 ops).
__device__ __forceinline__ df64 df64_fma_kouya2026(df64 x, df64 y, df64 c) {
    df64 p = two_prod(x.hi, y.hi);
    float p01 = __fmul_rn(x.hi, y.lo);
    float p10 = __fmul_rn(x.lo, y.hi);
    float l = __fadd_rn(p01, p10);
    float v = __fadd_rn(p.lo, c.lo);
    float w = __fadd_rn(v, l);
    df64 st = two_sum(p.hi, c.hi);
    float tp = __fadd_rn(st.lo, w);
    return fast_two_sum(st.hi, tp);
}

// FMA-fused branch-free DW-FMA (15 ops).
__device__ __forceinline__ df64 df64_fma_opt(df64 x, df64 y, df64 c) {
    df64 p = two_prod(x.hi, y.hi);
    float w = __fmaf_rn(x.hi, y.lo, __fmaf_rn(x.lo, y.hi, __fadd_rn(p.lo, c.lo)));
    df64 st = two_sum(p.hi, c.hi);
    float tp = __fadd_rn(st.lo, w);
    return fast_two_sum(st.hi, tp);
}

// Deferred-renormalisation accumulating DW-FMA (12 ops); caller renormalises
// periodically with df64_renorm.
__device__ __forceinline__ df64 df64_fma_lazy(df64 x, df64 y, df64 c) {
    df64 p = two_prod(x.hi, y.hi);
    float w = __fmaf_rn(x.hi, y.lo, __fmaf_rn(x.lo, y.hi, __fadd_rn(p.lo, c.lo)));
    df64 st = two_sum(p.hi, c.hi);
    return {st.hi, __fadd_rn(st.lo, w)};
}

__device__ __forceinline__ df64 df64_renorm(df64 a) {
    return fast_two_sum(a.hi, a.lo);
}

// DF64 division via SFU reciprocal + one residual refinement step (11 ops).
__device__ __forceinline__ df64 df64_div_opt(df64 a, df64 b) {
    float q0 = __fdividef(a.hi, b.hi);
    df64 qb = two_prod(q0, b.hi);
    float r = __fadd_rn(__fsub_rn(__fsub_rn(a.hi, qb.hi), qb.lo), __fmaf_rn(-q0, b.lo, a.lo));
    float q1 = __fdividef(r, b.hi);
    return fast_two_sum(q0, q1);
}

// DF64 rsqrt via SFU rsqrtf + one Newton-Raphson step.
__device__ __forceinline__ df64 df64_rsqrt_opt(df64 a) {
    float y0 = rsqrtf(a.hi);
    df64 y0_sq = two_prod(y0, y0);
    df64 ay = df64_mul_sota(a, y0_sq);
    float err = __fsub_rn(__fsub_rn(1.0f, ay.hi), ay.lo);
    float y1 = __fmul_rn(0.5f * y0, err);
    return fast_two_sum(y0, y1);
}

__device__ __forceinline__ df64 df64_sqrt_opt(df64 a) {
    float y0 = rsqrtf(a.hi);
    float s0 = __fmul_rn(a.hi, y0);
    df64 sq = two_prod(s0, s0);
    float rem = __fadd_rn(__fsub_rn(__fsub_rn(a.hi, sq.hi), sq.lo), a.lo);
    float s1 = __fmul_rn(0.5f * y0, rem);
    return fast_two_sum(s0, s1);
}

}  // namespace fp64_emu
