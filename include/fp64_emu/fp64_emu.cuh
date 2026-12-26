#ifndef FP64_EMU_FP64_EMU_CUH
#define FP64_EMU_FP64_EMU_CUH

// Umbrella header for the zero-dependency arithmetic, math, atomic, complex, and Tensor Core
// headers. Optional CCCL Runtime host headers (<fp64_emu/dual_pipe.cuh>, <fp64_emu/dgemm.cuh>)
// are included separately.

#include "atomic.cuh"
#include "bfp64.cuh"
#include "complex.cuh"
#include "df64.cuh"
#include "math.cuh"
#include "ozaki2_fp64.cuh"
#include "tc_fp64.cuh"
#include "tf72.cuh"
#include "ufp64.cuh"
#include "ufp64_fast.cuh"
#include "ufp64_pure.cuh"

#endif  // FP64_EMU_FP64_EMU_CUH
