// SPDX-License-Identifier: LGPL-3.0-or-later
//
// Modified CUDA C++20 port derived from Mantevo miniMD (ref/setup.cpp, ref/force_lj.cpp,
// ref/force_eam.cpp, ref/thermo.cpp). Modified by Tim Dortmann (2025-2026) for fp64-emu.
//
// Original upstream notice:
//   miniMD is a simple, parallel molecular dynamics (MD) code. miniMD is
//   an MD microapplication in the Mantevo project at Sandia National
//   Laboratories (http://www.mantevo.org). The primary authors of miniMD are
//   Steve Plimpton (sjplimp@sandia.gov), Paul Crozier (pscrozi@sandia.gov),
//   and Christian Trott (crtrott@sandia.gov).
//
//   Copyright (2008) Sandia Corporation. Under the terms of Contract
//   DE-AC04-94AL85000 with Sandia Corporation, the U.S. Government retains
//   certain rights in this software. This library is free software; you can
//   redistribute it and/or modify it under the terms of the GNU Lesser General
//   Public License as published by the Free Software Foundation; either
//   version 3 of the License, or (at your option) any later version.
//
//   See LICENSES/LGPL-3.0-or-later.txt and LICENSES/GPL-3.0-or-later.txt.

#pragma once

#include <fp64_emu/dual_pipe.cuh>
#include "arithmetic_policies.cuh"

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
