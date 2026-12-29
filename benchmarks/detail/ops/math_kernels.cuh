#pragma once

#include <cstdint>

// --- MATH (Transcendentals) ---
enum class MathOp : int {
    Log = 0,
    Log2,
    Log10,
    Log1p,
    Exp,
    Exp2,
    Expm1,
    Sin,
    Cos,
    Tan,
    Atan,
    Atan2,
    Pow,
    Cbrt,
    Hypot,
    Sinh,
    Cosh,
    Tanh,
    Erfc,
};

// Pure-integer uniform [0.25, 0.75) binary64 generator (0 FP64 SASS instructions):
// 50% in [0.25, 0.5) (exp=1021, 52 frac bits), 50% in [0.5, 0.75) (exp=1022, 51 frac bits).
__device__ __forceinline__ uint64_t math_bench_next_bits_narrow(uint64_t& state) noexcept {
    state = state * 6364136223846793005ULL + 1442695040888963407ULL;
    const uint64_t r52 = state >> 12;
    const uint64_t hi_half = (state >> 11) & 1ULL;
    const uint64_t exp_bits = (1021ULL + hi_half) << 52;
    const uint64_t mask = hi_half ? ((1ULL << 51) - 1ULL) : ((1ULL << 52) - 1ULL);
    return exp_bits | (r52 & mask);
}

template <MathOp Op>
__device__ __forceinline__ void
math_bench_wide_init(uint32_t gid, double& d0, double& d1, double& d2, double& d3) noexcept {
    const int lane = static_cast<int>(gid) & 3;
    const double t = static_cast<double>(gid & 65535u) * 1e-5;
    if constexpr (
        Op == MathOp::Log || Op == MathOp::Log2 || Op == MathOp::Log10 || Op == MathOp::Pow
    ) {
        const double bases[4] = {1e-180, 0.37, 1.0001, 1e180};
        d0 = __dmul_rn(bases[lane], __dadd_rn(1.0, t));
        d1 = __dmul_rn(bases[(lane + 1) & 3], __dadd_rn(1.0, t));
        d2 = __dmul_rn(bases[(lane + 2) & 3], __dadd_rn(1.0, t));
        d3 = __dmul_rn(bases[(lane + 3) & 3], __dadd_rn(1.0, t));
    } else if constexpr (Op == MathOp::Log1p) {
        // Keep lane 0 strictly above -1 across all 32 iterative 1.00002x scalings.
        const double bases[4] = {-0.999, -1e-6, 0.55, 1e100};
        d0 = __dmul_rn(bases[lane], __dadd_rn(1.0, __dmul_rn(t, 1e-4)));
        d1 = __dmul_rn(bases[(lane + 1) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-4)));
        d2 = __dmul_rn(bases[(lane + 2) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-4)));
        d3 = __dmul_rn(bases[(lane + 3) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-4)));
    } else if constexpr (Op == MathOp::Sin || Op == MathOp::Cos || Op == MathOp::Tan) {
        const double bases[4] = {-1.23e6, -0.73, 0.55, 4.56e7};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else if constexpr (
        Op == MathOp::Exp || Op == MathOp::Exp2 || Op == MathOp::Expm1 || Op == MathOp::Sinh ||
        Op == MathOp::Cosh
    ) {
        const double bases[4] = {-400.0, -1e-4, 0.55, 400.0};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else if constexpr (Op == MathOp::Erfc) {
        const double bases[4] = {-4.5, -0.25, 0.55, 15.0};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else {
        const double bases[4] = {-15.0, -0.25, 0.55, 15.0};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    }
}

template <MathOp Op>
__device__ __noinline__ double eval_math_native(double a) noexcept {
    if constexpr (Op == MathOp::Log)
        return ::log(a);
    else if constexpr (Op == MathOp::Log2)
        return ::log2(a);
    else if constexpr (Op == MathOp::Log10)
        return ::log10(a);
    else if constexpr (Op == MathOp::Log1p)
        return ::log1p(a);
    else if constexpr (Op == MathOp::Exp)
        return ::exp(a);
    else if constexpr (Op == MathOp::Exp2)
        return ::exp2(a);
    else if constexpr (Op == MathOp::Expm1)
        return ::expm1(a);
    else if constexpr (Op == MathOp::Sin)
        return ::sin(a);
    else if constexpr (Op == MathOp::Cos)
        return ::cos(a);
    else if constexpr (Op == MathOp::Tan)
        return ::tan(a);
    else if constexpr (Op == MathOp::Atan)
        return ::atan(a);
    else if constexpr (Op == MathOp::Atan2)
        return ::atan2(a, 1.3);
    else if constexpr (Op == MathOp::Pow)
        return ::pow(a, 1.37);
    else if constexpr (Op == MathOp::Cbrt)
        return ::cbrt(a);
    else if constexpr (Op == MathOp::Hypot)
        return ::hypot(a, 0.7);
    else if constexpr (Op == MathOp::Sinh)
        return ::sinh(a);
    else if constexpr (Op == MathOp::Cosh)
        return ::cosh(a);
    else if constexpr (Op == MathOp::Tanh)
        return ::tanh(a);
    else
        return ::erfc(a);
}

template <typename U, MathOp Op>
__device__ __noinline__ U eval_math_ufp64(U a) noexcept {
    if constexpr (Op == MathOp::Log)
        return fp64_emu::log(a);
    else if constexpr (Op == MathOp::Log2)
        return fp64_emu::log2(a);
    else if constexpr (Op == MathOp::Log10)
        return fp64_emu::log10(a);
    else if constexpr (Op == MathOp::Log1p)
        return fp64_emu::log1p(a);
    else if constexpr (Op == MathOp::Exp)
        return fp64_emu::exp(a);
    else if constexpr (Op == MathOp::Exp2)
        return fp64_emu::exp2(a);
    else if constexpr (Op == MathOp::Expm1)
        return fp64_emu::expm1(a);
    else if constexpr (Op == MathOp::Sin)
        return fp64_emu::sin(a);
    else if constexpr (Op == MathOp::Cos)
        return fp64_emu::cos(a);
    else if constexpr (Op == MathOp::Tan)
        return fp64_emu::tan(a);
    else if constexpr (Op == MathOp::Atan)
        return fp64_emu::atan(a);
    else if constexpr (Op == MathOp::Atan2)
        return fp64_emu::atan2(a, U{1.3});
    else if constexpr (Op == MathOp::Pow)
        return fp64_emu::pow(a, U{1.37});
    else if constexpr (Op == MathOp::Cbrt)
        return fp64_emu::cbrt(a);
    else if constexpr (Op == MathOp::Hypot)
        return fp64_emu::hypot(a, U{0.7});
    else if constexpr (Op == MathOp::Sinh)
        return fp64_emu::sinh(a);
    else if constexpr (Op == MathOp::Cosh)
        return fp64_emu::cosh(a);
    else if constexpr (Op == MathOp::Tanh)
        return fp64_emu::tanh(a);
    else
        return fp64_emu::erfc(a);
}

template <MathOp Op, int ITERS, bool WideDomain>
__global__ void k_math_native(double* out) {
    const uint32_t gid = blockIdx.x * blockDim.x + threadIdx.x;
    uint64_t rng =
        (static_cast<uint64_t>(gid) + 1ULL) * 0x9E3779B97F4A7C15ULL ^ 0xD1B54A32D192ED03ULL;
    double a0 = 0.0, a1 = 0.0, a2 = 0.0, a3 = 0.0;
    if constexpr (WideDomain) {
        math_bench_wide_init<Op>(gid, a0, a1, a2, a3);
    }
    double acc = 0.0;
    _Pragma("unroll 1")
    for (int i = 0; i < ITERS; ++i) {
        if constexpr (!WideDomain) {
            const double x0 =
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow(rng)));
            const double x1 =
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow(rng)));
            const double x2 =
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow(rng)));
            const double x3 =
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow(rng)));
            const double y0 = eval_math_native<Op>(x0);
            const double y1 = eval_math_native<Op>(x1);
            const double y2 = eval_math_native<Op>(x2);
            const double y3 = eval_math_native<Op>(x3);
            acc = __dadd_rn(acc, __dadd_rn(__dadd_rn(y0, y1), __dadd_rn(y2, y3)));
        } else {
            const double y0 = eval_math_native<Op>(a0);
            const double y1 = eval_math_native<Op>(a1);
            const double y2 = eval_math_native<Op>(a2);
            const double y3 = eval_math_native<Op>(a3);
            acc = __dadd_rn(acc, __dadd_rn(__dadd_rn(y0, y1), __dadd_rn(y2, y3)));
            a0 = __dmul_rn(a0, 1.00001);
            a1 = __dmul_rn(a1, 0.99999);
            a2 = __dmul_rn(a2, 1.00002);
            a3 = __dmul_rn(a3, 0.99998);
        }
    }
    out[gid] = acc;
}

template <typename U, MathOp Op, int ITERS, bool WideDomain>
__global__ void k_math_ufp64(double* out) {
    const uint32_t gid = blockIdx.x * blockDim.x + threadIdx.x;
    uint64_t rng =
        (static_cast<uint64_t>(gid) + 1ULL) * 0x9E3779B97F4A7C15ULL ^ 0xD1B54A32D192ED03ULL;
    U a0{}, a1{}, a2{}, a3{};
    if constexpr (WideDomain) {
        double d0, d1, d2, d3;
        math_bench_wide_init<Op>(gid, d0, d1, d2, d3);
        a0 = U(d0);
        a1 = U(d1);
        a2 = U(d2);
        a3 = U(d3);
    }
    const U m0 = U(1.00001), m1 = U(0.99999), m2 = U(1.00002), m3 = U(0.99998);
    U acc = U(0.0);
    _Pragma("unroll 1")
    for (int i = 0; i < ITERS; ++i) {
        if constexpr (!WideDomain) {
            const U x0 =
                U(__longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow(rng))));
            const U x1 =
                U(__longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow(rng))));
            const U x2 =
                U(__longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow(rng))));
            const U x3 =
                U(__longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow(rng))));
            const U y0 = eval_math_ufp64<U, Op>(x0);
            const U y1 = eval_math_ufp64<U, Op>(x1);
            const U y2 = eval_math_ufp64<U, Op>(x2);
            const U y3 = eval_math_ufp64<U, Op>(x3);
            acc = add(acc, add(add(y0, y1), add(y2, y3)));
        } else {
            const U y0 = eval_math_ufp64<U, Op>(a0);
            const U y1 = eval_math_ufp64<U, Op>(a1);
            const U y2 = eval_math_ufp64<U, Op>(a2);
            const U y3 = eval_math_ufp64<U, Op>(a3);
            acc = add(acc, add(add(y0, y1), add(y2, y3)));
            a0 = mul(a0, m0);
            a1 = mul(a1, m1);
            a2 = mul(a2, m2);
            a3 = mul(a3, m3);
        }
    }
    out[gid] = static_cast<double>(acc);
}
