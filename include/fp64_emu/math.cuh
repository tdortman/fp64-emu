#ifndef FP64_EMU_MATH_CUH
#define FP64_EMU_MATH_CUH

// Elementary, extended, and DD-refined math functions for ufp64, ufp64_pure, and ufp64_fast:
//   - Elementary: log, log2, log10, log1p, exp, exp2, expm1, pow, sin, cos, sincos, tan,
//                 atan, atan2, hypot, cbrt, sinh, cosh, tanh, erfc
//   - Extended:   asin, acos, asinh, acosh, atanh, erf, lgamma, tgamma, j0, j1, y0, y1, ...
//   - DD-refined: cr_exp, cr_log, cr_sin, cr_cos, cr_pow
//
// Internal range reductions, polynomials, and refinements run in Q62/Q61 signed 64-bit
// fixed-point and 61-bit branch-free ufp64_fast arithmetic, rounding once at return via
// finish<T>. Emits zero FP64 SASS when instantiated with ufp64_pure or ufp64_fast (plain
// ufp64 retains native FP64 cold-path fallbacks in arithmetic helpers).

#include "detail/math/exp_log.cuh"
#include "detail/math/hyperbolic.cuh"
#include "detail/math/kernels.cuh"
#include "detail/math/tables.cuh"
#include "detail/math/trig.cuh"
#ifndef FP64_EMU_DETAIL_MATH_CR_CUH
    #include "detail/math/cr.cuh"
#endif
#ifndef FP64_EMU_DETAIL_MATH_EXTRA_CUH
    #include "detail/math/extra.cuh"
#endif

#endif  // FP64_EMU_MATH_CUH
