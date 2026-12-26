#pragma once

// --- MATH (Transcendentals) ---
enum class MathOp {
    Log,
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
    double a0, a1, a2, a3;
    if constexpr (!WideDomain) {
        a0 = 0.55 + static_cast<double>(threadIdx.x) * 1e-4;
        a1 = a0 + 0.05;
        a2 = a0 + 0.10;
        a3 = a0 + 0.15;
    } else {
        const int lane = static_cast<int>(threadIdx.x) & 3;
        const double t = static_cast<double>(threadIdx.x) * 1e-3;
        if constexpr (
            Op == MathOp::Log || Op == MathOp::Log2 || Op == MathOp::Log10 || Op == MathOp::Pow
        ) {
            const double bases[4] = {1e-180, 0.37, 1.0001, 1e180};
            a0 = bases[lane] * (1.0 + t);
            a1 = bases[(lane + 1) & 3] * (1.0 + t);
            a2 = bases[(lane + 2) & 3] * (1.0 + t);
            a3 = bases[(lane + 3) & 3] * (1.0 + t);
        } else if constexpr (Op == MathOp::Sin || Op == MathOp::Cos || Op == MathOp::Tan) {
            const double bases[4] = {-1.23e6, -0.73, 0.55, 4.56e7};
            a0 = bases[lane] + t;
            a1 = bases[(lane + 1) & 3] + t;
            a2 = bases[(lane + 2) & 3] + t;
            a3 = bases[(lane + 3) & 3] + t;
        } else if constexpr (
            Op == MathOp::Exp || Op == MathOp::Exp2 || Op == MathOp::Expm1 || Op == MathOp::Sinh ||
            Op == MathOp::Cosh
        ) {
            const double bases[4] = {-400.0, -1e-4, 0.55, 400.0};
            a0 = bases[lane] + t;
            a1 = bases[(lane + 1) & 3] + t;
            a2 = bases[(lane + 2) & 3] + t;
            a3 = bases[(lane + 3) & 3] + t;
        } else {
            const double bases[4] = {-15.0, -0.25, 0.55, 15.0};
            a0 = bases[lane] + t;
            a1 = bases[(lane + 1) & 3] + t;
            a2 = bases[(lane + 2) & 3] + t;
            a3 = bases[(lane + 3) & 3] + t;
        }
    }
    double acc = 0.0;
    _Pragma("unroll 1")
    for (int i = 0; i < ITERS; ++i) {
        if constexpr (!WideDomain) {
            a0 = __fma_rn(eval_math_native<Op>(a0), 0.125, 0.5);
            a1 = __fma_rn(eval_math_native<Op>(a1), 0.125, 0.5);
            a2 = __fma_rn(eval_math_native<Op>(a2), 0.125, 0.5);
            a3 = __fma_rn(eval_math_native<Op>(a3), 0.125, 0.5);
        } else {
            const double y0 = eval_math_native<Op>(a0);
            const double y1 = eval_math_native<Op>(a1);
            const double y2 = eval_math_native<Op>(a2);
            const double y3 = eval_math_native<Op>(a3);
            acc += (y0 + y1) + (y2 + y3);
            a0 *= 1.00001;
            a1 *= 0.99999;
            a2 *= 1.00002;
            a3 *= 0.99998;
        }
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = WideDomain ? acc : (a0 + a1 + a2 + a3);
}

template <typename U, MathOp Op, int ITERS, bool WideDomain>
__global__ void k_math_ufp64(double* out) {
    U a0, a1, a2, a3;
    if constexpr (!WideDomain) {
        U base = fma(U(static_cast<int>(threadIdx.x)), U(1e-4), U(0.55));
        a0 = base;
        a1 = add(base, U(0.05));
        a2 = add(base, U(0.10));
        a3 = add(base, U(0.15));
    } else {
        const int lane = static_cast<int>(threadIdx.x) & 3;
        const double t = static_cast<double>(threadIdx.x) * 1e-3;
        double d0, d1, d2, d3;
        if constexpr (
            Op == MathOp::Log || Op == MathOp::Log2 || Op == MathOp::Log10 || Op == MathOp::Pow
        ) {
            const double bases[4] = {1e-180, 0.37, 1.0001, 1e180};
            d0 = bases[lane] * (1.0 + t);
            d1 = bases[(lane + 1) & 3] * (1.0 + t);
            d2 = bases[(lane + 2) & 3] * (1.0 + t);
            d3 = bases[(lane + 3) & 3] * (1.0 + t);
        } else if constexpr (Op == MathOp::Sin || Op == MathOp::Cos || Op == MathOp::Tan) {
            const double bases[4] = {-1.23e6, -0.73, 0.55, 4.56e7};
            d0 = bases[lane] + t;
            d1 = bases[(lane + 1) & 3] + t;
            d2 = bases[(lane + 2) & 3] + t;
            d3 = bases[(lane + 3) & 3] + t;
        } else if constexpr (
            Op == MathOp::Exp || Op == MathOp::Exp2 || Op == MathOp::Expm1 || Op == MathOp::Sinh ||
            Op == MathOp::Cosh
        ) {
            const double bases[4] = {-400.0, -1e-4, 0.55, 400.0};
            d0 = bases[lane] + t;
            d1 = bases[(lane + 1) & 3] + t;
            d2 = bases[(lane + 2) & 3] + t;
            d3 = bases[(lane + 3) & 3] + t;
        } else {
            const double bases[4] = {-15.0, -0.25, 0.55, 15.0};
            d0 = bases[lane] + t;
            d1 = bases[(lane + 1) & 3] + t;
            d2 = bases[(lane + 2) & 3] + t;
            d3 = bases[(lane + 3) & 3] + t;
        }
        a0 = U(d0);
        a1 = U(d1);
        a2 = U(d2);
        a3 = U(d3);
    }
    const U c_scale = U(0.125);
    const U c_bias = U(0.5);
    const U m0 = U(1.00001), m1 = U(0.99999), m2 = U(1.00002), m3 = U(0.99998);
    U acc = U(0.0);
    _Pragma("unroll 1")
    for (int i = 0; i < ITERS; ++i) {
        if constexpr (!WideDomain) {
            a0 = fma(eval_math_ufp64<U, Op>(a0), c_scale, c_bias);
            a1 = fma(eval_math_ufp64<U, Op>(a1), c_scale, c_bias);
            a2 = fma(eval_math_ufp64<U, Op>(a2), c_scale, c_bias);
            a3 = fma(eval_math_ufp64<U, Op>(a3), c_scale, c_bias);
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
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        static_cast<double>(WideDomain ? acc : add(add(a0, a1), add(a2, a3)));
}
