#ifndef FP64_EMU_MATH_CUH
#define FP64_EMU_MATH_CUH

// Correctly rounded IEEE-754 binary64 RNE elementary and special math functions for ufp64
// (0 FP64 SASS, bit-identical across host and device):
//   - Elementary: log, log2, log10, log1p, exp, exp2, expm1, pow, sin, cos, sincos, tan,
//                 atan, atan2, hypot, cbrt, sinh, cosh, tanh, erfc
//   - Extended:   sinpi, cospi, sincospi, asin, acos, asinh, acosh, atanh, erf, normcdf,
//                 erfinv, erfcinv, lgamma, tgamma
//   - Aliases:    cr_exp, cr_exp2, cr_log, cr_log2, cr_log10, cr_sin, cr_cos
//
// Fast paths run in Q62/Q61 signed 64-bit fixed-point and 61-bit branch-free ufp64_fast
// arithmetic and check a Ziv midpoint margin; near-midpoint, subnormal, and cancellation cases
// escalate out-of-line to certified multi-limb integer arithmetic (mpf<2/4/8/16>) or exact
// algebraic midpoint tests (hypot, cbrt, integer tgamma, dyadic pow). Emits zero FP64 SASS.

#include <fp64_emu/detail/math/exp_log.cuh>
#include <fp64_emu/detail/math/hyperbolic.cuh>
#include <fp64_emu/detail/math/kernels.cuh>
#include <fp64_emu/detail/math/tables.cuh>
#include <fp64_emu/detail/math/trig.cuh>
#ifndef FP64_EMU_DETAIL_MATH_CR_CUH
    #include <fp64_emu/detail/math/cr.cuh>
#endif
#ifndef FP64_EMU_DETAIL_MATH_CUDA_EXTRA_CUH
    #include <fp64_emu/detail/math/cuda_extra.cuh>
#endif
#ifndef FP64_EMU_DETAIL_MATH_BESSEL_CUH
    #include <fp64_emu/detail/math/bessel.cuh>
#endif
#ifndef FP64_EMU_DETAIL_MATH_EXTRA_CUH
    #include <fp64_emu/detail/math/extra.cuh>
#endif

#endif  // FP64_EMU_MATH_CUH
