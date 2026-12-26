#pragma once

#include "fp64_emu/bfp64.cuh"
#include "fp64_emu/df64.cuh"
#include "fp64_emu/ozaki2_fp64.cuh"
#include "fp64_emu/tc_fp64.cuh"
#include "fp64_emu/tf72.cuh"
#include "fp64_emu/ufp64.cuh"

#include <cuda/fpemu>
#include <cuda/fpmp>
#include <cuda/std/bit>
#include <cuda/stream>

#include <cmath>
#include <cstdint>

// clang-format off
#include "detail/workloads/poly15.cuh"
#include "detail/workloads/stencil27.cuh"
#include "detail/workloads/nbody.cuh"
#include "detail/workloads/fir64.cuh"
#include "detail/workloads/constants.cuh"
// clang-format on
