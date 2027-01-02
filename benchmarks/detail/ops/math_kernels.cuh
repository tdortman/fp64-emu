#pragma once

#include <cstdint>

#define FP64_EMU_MATH_OPS(X)        \
    X(Log, "log")                   \
    X(Log2, "log2")                 \
    X(Log10, "log10")               \
    X(Log1p, "log1p")               \
    X(Exp, "exp")                   \
    X(Exp2, "exp2")                 \
    X(Exp10, "exp10")               \
    X(Expm1, "expm1")               \
    X(Sin, "sin")                   \
    X(Cos, "cos")                   \
    X(Tan, "tan")                   \
    X(Sincos, "sincos")             \
    X(Sinpi, "sinpi")               \
    X(Cospi, "cospi")               \
    X(Sincospi, "sincospi")         \
    X(Atan, "atan")                 \
    X(Atan2, "atan2")               \
    X(Asin, "asin")                 \
    X(Acos, "acos")                 \
    X(Pow, "pow")                   \
    X(Powi, "powi")                 \
    X(Cbrt, "cbrt")                 \
    X(Rcbrt, "rcbrt")               \
    X(Hypot, "hypot")               \
    X(Rhypot, "rhypot")             \
    X(Norm3d, "norm3d")             \
    X(Norm4d, "norm4d")             \
    X(Rnorm3d, "rnorm3d")           \
    X(Rnorm4d, "rnorm4d")           \
    X(Norm, "norm")                 \
    X(Rnorm, "rnorm")               \
    X(Sinh, "sinh")                 \
    X(Cosh, "cosh")                 \
    X(Tanh, "tanh")                 \
    X(Asinh, "asinh")               \
    X(Acosh, "acosh")               \
    X(Atanh, "atanh")               \
    X(Erf, "erf")                   \
    X(Erfc, "erfc")                 \
    X(Erfcx, "erfcx")               \
    X(Erfinv, "erfinv")             \
    X(Erfcinv, "erfcinv")           \
    X(Normcdf, "normcdf")           \
    X(Normcdfinv, "normcdfinv")     \
    X(Lgamma, "lgamma")             \
    X(Tgamma, "tgamma")             \
    X(CylBesselI0, "cyl_bessel_i0") \
    X(CylBesselI1, "cyl_bessel_i1") \
    X(J0, "j0")                     \
    X(J1, "j1")                     \
    X(Y0, "y0")                     \
    X(Y1, "y1")                     \
    X(Jn, "jn")                     \
    X(Yn, "yn")

// --- MATH (Transcendentals) ---
enum class MathOp : int {
#define FP64_EMU_ENUM_ITEM(E, Name) E,
    FP64_EMU_MATH_OPS(FP64_EMU_ENUM_ITEM)
#undef FP64_EMU_ENUM_ITEM
};

// Pure-integer uniform [0.25, 0.75) (or [1.25, 1.75) for Acosh) binary64 generator (0 FP64 SASS).
template <MathOp Op = MathOp::Log>
__device__ __forceinline__ uint64_t math_bench_next_bits_narrow(uint64_t& state) noexcept {
    state = state * 6364136223846793005ULL + 1442695040888963407ULL;
    const uint64_t r52 = state >> 12;
    const uint64_t hi_half = (state >> 11) & 1ULL;
    if constexpr (Op == MathOp::Acosh) {
        const uint64_t exp_bits = 1023ULL << 52;
        const uint64_t top2 = (1ULL + hi_half) << 50;
        return exp_bits | top2 | (r52 & ((1ULL << 50) - 1ULL));
    } else {
        const uint64_t exp_bits = (1021ULL + hi_half) << 52;
        const uint64_t mask = hi_half ? ((1ULL << 51) - 1ULL) : ((1ULL << 52) - 1ULL);
        return exp_bits | (r52 & mask);
    }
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
    } else if constexpr (
        Op == MathOp::Sin || Op == MathOp::Cos || Op == MathOp::Tan || Op == MathOp::Sincos ||
        Op == MathOp::Sinpi || Op == MathOp::Cospi || Op == MathOp::Sincospi
    ) {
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
    } else if constexpr (Op == MathOp::Exp10) {
        const double bases[4] = {-200.0, -1e-4, 0.55, 200.0};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else if constexpr (
        Op == MathOp::Asin || Op == MathOp::Acos || Op == MathOp::Atanh || Op == MathOp::Erfinv
    ) {
        const double bases[4] = {-0.995, -0.35, 0.42, 0.995};
        const double ts = __dmul_rn(t, 1e-3);
        d0 = __dadd_rn(bases[lane], ts);
        d1 = __dadd_rn(bases[(lane + 1) & 3], ts);
        d2 = __dadd_rn(bases[(lane + 2) & 3], ts);
        d3 = __dadd_rn(bases[(lane + 3) & 3], ts);
    } else if constexpr (Op == MathOp::Erfcinv) {
        const double bases[4] = {0.001, 0.35, 1.25, 1.995};
        const double ts = __dmul_rn(t, 1e-3);
        d0 = __dadd_rn(bases[lane], ts);
        d1 = __dadd_rn(bases[(lane + 1) & 3], ts);
        d2 = __dadd_rn(bases[(lane + 2) & 3], ts);
        d3 = __dadd_rn(bases[(lane + 3) & 3], ts);
    } else if constexpr (Op == MathOp::Normcdfinv) {
        const double bases[4] = {0.0005, 0.25, 0.75, 0.998};
        const double ts = __dmul_rn(t, 1e-4);
        d0 = __dadd_rn(bases[lane], ts);
        d1 = __dadd_rn(bases[(lane + 1) & 3], ts);
        d2 = __dadd_rn(bases[(lane + 2) & 3], ts);
        d3 = __dadd_rn(bases[(lane + 3) & 3], ts);
    } else if constexpr (Op == MathOp::Acosh) {
        const double bases[4] = {1.01, 1.75, 12.5, 1e6};
        d0 = __dmul_rn(bases[lane], __dadd_rn(1.0, __dmul_rn(t, 1e-2)));
        d1 = __dmul_rn(bases[(lane + 1) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-2)));
        d2 = __dmul_rn(bases[(lane + 2) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-2)));
        d3 = __dmul_rn(bases[(lane + 3) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-2)));
    } else if constexpr (Op == MathOp::Asinh) {
        const double bases[4] = {-1e6, -0.35, 0.42, 1e6};
        d0 = __dmul_rn(bases[lane], __dadd_rn(1.0, __dmul_rn(t, 1e-2)));
        d1 = __dmul_rn(bases[(lane + 1) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-2)));
        d2 = __dmul_rn(bases[(lane + 2) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-2)));
        d3 = __dmul_rn(bases[(lane + 3) & 3], __dadd_rn(1.0, __dmul_rn(t, 1e-2)));
    } else if constexpr (Op == MathOp::Erf) {
        const double bases[4] = {-4.5, -0.35, 0.55, 4.5};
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
    } else if constexpr (Op == MathOp::Erfcx) {
        const double bases[4] = {-15.0, -0.5, 0.75, 1e4};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else if constexpr (Op == MathOp::Normcdf) {
        const double bases[4] = {-25.0, -0.5, 0.55, 6.5};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else if constexpr (Op == MathOp::Lgamma) {
        const double bases[4] = {-15.3, -0.35, 1.75, 85.0};
        d0 = __dadd_rn(bases[lane], __dmul_rn(t, 0.1));
        d1 = __dadd_rn(bases[(lane + 1) & 3], __dmul_rn(t, 0.1));
        d2 = __dadd_rn(bases[(lane + 2) & 3], __dmul_rn(t, 0.1));
        d3 = __dadd_rn(bases[(lane + 3) & 3], __dmul_rn(t, 0.1));
    } else if constexpr (Op == MathOp::Tgamma) {
        const double bases[4] = {-12.3, 0.35, 5.5, 85.0};
        d0 = __dadd_rn(bases[lane], __dmul_rn(t, 0.1));
        d1 = __dadd_rn(bases[(lane + 1) & 3], __dmul_rn(t, 0.1));
        d2 = __dadd_rn(bases[(lane + 2) & 3], __dmul_rn(t, 0.1));
        d3 = __dadd_rn(bases[(lane + 3) & 3], __dmul_rn(t, 0.1));
    } else if constexpr (Op == MathOp::CylBesselI0 || Op == MathOp::CylBesselI1) {
        const double bases[4] = {0.35, 4.5, 18.0, 200.0};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else if constexpr (
        Op == MathOp::J0 || Op == MathOp::J1 || Op == MathOp::Y0 || Op == MathOp::Y1 ||
        Op == MathOp::Jn || Op == MathOp::Yn
    ) {
        const double bases[4] = {0.35, 6.5, 25.0, 1e4};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else if constexpr (Op == MathOp::Powi) {
        const double bases[4] = {-10.0, -0.35, 0.55, 10.0};
        d0 = __dadd_rn(bases[lane], t);
        d1 = __dadd_rn(bases[(lane + 1) & 3], t);
        d2 = __dadd_rn(bases[(lane + 2) & 3], t);
        d3 = __dadd_rn(bases[(lane + 3) & 3], t);
    } else if constexpr (
        Op == MathOp::Rcbrt || Op == MathOp::Rhypot || Op == MathOp::Norm3d ||
        Op == MathOp::Norm4d || Op == MathOp::Rnorm3d || Op == MathOp::Rnorm4d ||
        Op == MathOp::Norm || Op == MathOp::Rnorm
    ) {
        const double bases[4] = {-1e100, -0.25, 0.55, 1e100};
        d0 = __dmul_rn(bases[lane], __dadd_rn(1.0, t));
        d1 = __dmul_rn(bases[(lane + 1) & 3], __dadd_rn(1.0, t));
        d2 = __dmul_rn(bases[(lane + 2) & 3], __dadd_rn(1.0, t));
        d3 = __dmul_rn(bases[(lane + 3) & 3], __dadd_rn(1.0, t));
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
    else if constexpr (Op == MathOp::Exp10)
        return ::exp10(a);
    else if constexpr (Op == MathOp::Expm1)
        return ::expm1(a);
    else if constexpr (Op == MathOp::Sin)
        return ::sin(a);
    else if constexpr (Op == MathOp::Cos)
        return ::cos(a);
    else if constexpr (Op == MathOp::Tan)
        return ::tan(a);
    else if constexpr (Op == MathOp::Sincos) {
        double s = 0.0, c = 0.0;
        ::sincos(a, &s, &c);
        return __dadd_rn(s, c);
    } else if constexpr (Op == MathOp::Sinpi)
        return ::sinpi(a);
    else if constexpr (Op == MathOp::Cospi)
        return ::cospi(a);
    else if constexpr (Op == MathOp::Sincospi) {
        double s = 0.0, c = 0.0;
        ::sincospi(a, &s, &c);
        return __dadd_rn(s, c);
    } else if constexpr (Op == MathOp::Atan)
        return ::atan(a);
    else if constexpr (Op == MathOp::Atan2)
        return ::atan2(a, 1.3);
    else if constexpr (Op == MathOp::Asin)
        return ::asin(a);
    else if constexpr (Op == MathOp::Acos)
        return ::acos(a);
    else if constexpr (Op == MathOp::Pow)
        return ::pow(a, 1.37);
    else if constexpr (Op == MathOp::Powi)
        return ::pow(a, 13);
    else if constexpr (Op == MathOp::Cbrt)
        return ::cbrt(a);
    else if constexpr (Op == MathOp::Rcbrt)
        return ::rcbrt(a);
    else if constexpr (Op == MathOp::Hypot)
        return ::hypot(a, 0.7);
    else if constexpr (Op == MathOp::Rhypot)
        return ::rhypot(a, 0.7);
    else if constexpr (Op == MathOp::Norm3d)
        return ::norm3d(a, 0.7, 1.3);
    else if constexpr (Op == MathOp::Norm4d)
        return ::norm4d(a, 0.7, 1.3, 0.9);
    else if constexpr (Op == MathOp::Rnorm3d)
        return ::rnorm3d(a, 0.7, 1.3);
    else if constexpr (Op == MathOp::Rnorm4d)
        return ::rnorm4d(a, 0.7, 1.3, 0.9);
    else if constexpr (Op == MathOp::Norm) {
        const double v[6] = {a, 0.7, 1.3, 0.9, 0.4, 1.1};
        return ::norm(6, v);
    } else if constexpr (Op == MathOp::Rnorm) {
        const double v[6] = {a, 0.7, 1.3, 0.9, 0.4, 1.1};
        return ::rnorm(6, v);
    } else if constexpr (Op == MathOp::Sinh)
        return ::sinh(a);
    else if constexpr (Op == MathOp::Cosh)
        return ::cosh(a);
    else if constexpr (Op == MathOp::Tanh)
        return ::tanh(a);
    else if constexpr (Op == MathOp::Asinh)
        return ::asinh(a);
    else if constexpr (Op == MathOp::Acosh)
        return ::acosh(a);
    else if constexpr (Op == MathOp::Atanh)
        return ::atanh(a);
    else if constexpr (Op == MathOp::Erf)
        return ::erf(a);
    else if constexpr (Op == MathOp::Erfc)
        return ::erfc(a);
    else if constexpr (Op == MathOp::Erfcx)
        return ::erfcx(a);
    else if constexpr (Op == MathOp::Erfinv)
        return ::erfinv(a);
    else if constexpr (Op == MathOp::Erfcinv)
        return ::erfcinv(a);
    else if constexpr (Op == MathOp::Normcdf)
        return ::normcdf(a);
    else if constexpr (Op == MathOp::Normcdfinv)
        return ::normcdfinv(a);
    else if constexpr (Op == MathOp::Lgamma)
        return ::lgamma(a);
    else if constexpr (Op == MathOp::Tgamma)
        return ::tgamma(a);
    else if constexpr (Op == MathOp::CylBesselI0)
        return ::cyl_bessel_i0(a);
    else if constexpr (Op == MathOp::CylBesselI1)
        return ::cyl_bessel_i1(a);
    else if constexpr (Op == MathOp::J0)
        return ::j0(a);
    else if constexpr (Op == MathOp::J1)
        return ::j1(a);
    else if constexpr (Op == MathOp::Y0)
        return ::y0(a);
    else if constexpr (Op == MathOp::Y1)
        return ::y1(a);
    else if constexpr (Op == MathOp::Jn)
        return ::jn(7, a);
    else
        return ::yn(7, a);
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
    else if constexpr (Op == MathOp::Exp10)
        return fp64_emu::exp10(a);
    else if constexpr (Op == MathOp::Expm1)
        return fp64_emu::expm1(a);
    else if constexpr (Op == MathOp::Sin)
        return fp64_emu::sin(a);
    else if constexpr (Op == MathOp::Cos)
        return fp64_emu::cos(a);
    else if constexpr (Op == MathOp::Tan)
        return fp64_emu::tan(a);
    else if constexpr (Op == MathOp::Sincos) {
        U s{}, c{};
        fp64_emu::sincos(a, s, c);
        return fp64_emu::add(s, c);
    } else if constexpr (Op == MathOp::Sinpi)
        return fp64_emu::sinpi(a);
    else if constexpr (Op == MathOp::Cospi)
        return fp64_emu::cospi(a);
    else if constexpr (Op == MathOp::Sincospi) {
        U s{}, c{};
        fp64_emu::sincospi(a, s, c);
        return fp64_emu::add(s, c);
    } else if constexpr (Op == MathOp::Atan)
        return fp64_emu::atan(a);
    else if constexpr (Op == MathOp::Atan2)
        return fp64_emu::atan2(a, U{1.3});
    else if constexpr (Op == MathOp::Asin)
        return fp64_emu::asin(a);
    else if constexpr (Op == MathOp::Acos)
        return fp64_emu::acos(a);
    else if constexpr (Op == MathOp::Pow)
        return fp64_emu::pow(a, U{1.37});
    else if constexpr (Op == MathOp::Powi)
        return fp64_emu::powi(a, 13);
    else if constexpr (Op == MathOp::Cbrt)
        return fp64_emu::cbrt(a);
    else if constexpr (Op == MathOp::Rcbrt)
        return fp64_emu::rcbrt(a);
    else if constexpr (Op == MathOp::Hypot)
        return fp64_emu::hypot(a, U{0.7});
    else if constexpr (Op == MathOp::Rhypot)
        return fp64_emu::rhypot(a, U{0.7});
    else if constexpr (Op == MathOp::Norm3d)
        return fp64_emu::norm3d(a, U{0.7}, U{1.3});
    else if constexpr (Op == MathOp::Norm4d)
        return fp64_emu::norm4d(a, U{0.7}, U{1.3}, U{0.9});
    else if constexpr (Op == MathOp::Rnorm3d)
        return fp64_emu::rnorm3d(a, U{0.7}, U{1.3});
    else if constexpr (Op == MathOp::Rnorm4d)
        return fp64_emu::rnorm4d(a, U{0.7}, U{1.3}, U{0.9});
    else if constexpr (Op == MathOp::Norm) {
        const U v[6] = {a, U{0.7}, U{1.3}, U{0.9}, U{0.4}, U{1.1}};
        return fp64_emu::norm(6, v);
    } else if constexpr (Op == MathOp::Rnorm) {
        const U v[6] = {a, U{0.7}, U{1.3}, U{0.9}, U{0.4}, U{1.1}};
        return fp64_emu::rnorm(6, v);
    } else if constexpr (Op == MathOp::Sinh)
        return fp64_emu::sinh(a);
    else if constexpr (Op == MathOp::Cosh)
        return fp64_emu::cosh(a);
    else if constexpr (Op == MathOp::Tanh)
        return fp64_emu::tanh(a);
    else if constexpr (Op == MathOp::Asinh)
        return fp64_emu::asinh(a);
    else if constexpr (Op == MathOp::Acosh)
        return fp64_emu::acosh(a);
    else if constexpr (Op == MathOp::Atanh)
        return fp64_emu::atanh(a);
    else if constexpr (Op == MathOp::Erf)
        return fp64_emu::erf(a);
    else if constexpr (Op == MathOp::Erfc)
        return fp64_emu::erfc(a);
    else if constexpr (Op == MathOp::Erfcx)
        return fp64_emu::erfcx(a);
    else if constexpr (Op == MathOp::Erfinv)
        return fp64_emu::erfinv(a);
    else if constexpr (Op == MathOp::Erfcinv)
        return fp64_emu::erfcinv(a);
    else if constexpr (Op == MathOp::Normcdf)
        return fp64_emu::normcdf(a);
    else if constexpr (Op == MathOp::Normcdfinv)
        return fp64_emu::normcdfinv(a);
    else if constexpr (Op == MathOp::Lgamma)
        return fp64_emu::lgamma(a);
    else if constexpr (Op == MathOp::Tgamma)
        return fp64_emu::tgamma(a);
    else if constexpr (Op == MathOp::CylBesselI0)
        return fp64_emu::cyl_bessel_i0(a);
    else if constexpr (Op == MathOp::CylBesselI1)
        return fp64_emu::cyl_bessel_i1(a);
    else if constexpr (Op == MathOp::J0)
        return fp64_emu::j0(a);
    else if constexpr (Op == MathOp::J1)
        return fp64_emu::j1(a);
    else if constexpr (Op == MathOp::Y0)
        return fp64_emu::y0(a);
    else if constexpr (Op == MathOp::Y1)
        return fp64_emu::y1(a);
    else if constexpr (Op == MathOp::Jn)
        return fp64_emu::jn(7, a);
    else
        return fp64_emu::yn(7, a);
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
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow<Op>(rng)));
            const double x1 =
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow<Op>(rng)));
            const double x2 =
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow<Op>(rng)));
            const double x3 =
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow<Op>(rng)));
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
            const U x0 = U(
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow<Op>(rng)))
            );
            const U x1 = U(
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow<Op>(rng)))
            );
            const U x2 = U(
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow<Op>(rng)))
            );
            const U x3 = U(
                __longlong_as_double(static_cast<long long>(math_bench_next_bits_narrow<Op>(rng)))
            );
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
