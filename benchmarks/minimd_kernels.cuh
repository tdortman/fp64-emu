#pragma once

#include "arithmetic_policies.cuh"
#include "fp64_emu/dual_pipe.cuh"

#include <cub/device/device_radix_sort.cuh>
#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <algorithm>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

// Single-GPU CUDA C++20 port of Mantevo/Sandia miniMD (Lennard-Jones and EAM Copper Cu_u6.eam).
//
// Host setup replicates ref/setup.cpp, ref/force_eam.cpp, and ref/thermo.cpp so step-0
// thermodynamic state matches Mantevo's published 32k.lj and 32k.eam reference outputs.
// Neighbor binning uses deterministic cub::DeviceRadixSort::SortPairs (16-bit bin keys) and
// SoA neighbor lists neighbors[jj * N + i] for coalesced reads across warps.

// clang-format off
#include "detail/minimd/state.cuh"
#include "detail/minimd/force_lj.cuh"
#include "detail/minimd/force_eam.cuh"
// clang-format on
