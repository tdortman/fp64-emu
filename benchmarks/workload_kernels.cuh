#pragma once

#include <fp64_emu/ufp64.cuh>
#include "baselines/df64.cuh"
#include "baselines/tf72.cuh"
#include "experimental/bfp64.cuh"
#include "experimental/ozaki2_fp64.cuh"
#include "experimental/tc_fp64.cuh"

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
