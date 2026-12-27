#pragma once

#include <cuda/devices>
#include <cuda/stream>

#include <cstdint>

// Runs one un-timed pass of k_math_ufp64 with Tier-2 slow-path counting enabled in an isolated TU.
uint64_t probe_math_slowpath_hits(
    cuda::device_ref dev,
    cuda::stream_ref stream,
    int op_idx,
    bool wide,
    bool native_fallback,
    int num_blocks,
    int block_size,
    double* d_out
);
