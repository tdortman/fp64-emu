#pragma once

#include <cuda/devices>
#include <cuda/stream>

#include <cstdint>

enum class MathBenchMethod : int {
    Native = 0,
    Exact = 1,
    ExactNative = 2,
    Fast = 3,
};

inline constexpr int kMathBenchShardCount = 9;
inline constexpr int kMathBenchShardSize = 6;

template <int Shard>
void launch_math_bench_shard(
    cuda::stream_ref stream,
    int op_idx,
    bool wide,
    MathBenchMethod method,
    int num_blocks,
    int block_size,
    double* d_out
);

template <int Shard>
uint64_t probe_math_slowpath_shard(
    cuda::device_ref dev,
    cuda::stream_ref stream,
    int op_idx,
    bool wide,
    bool native_fallback,
    int num_blocks,
    int block_size,
    double* d_out
);

void launch_math_bench(
    cuda::stream_ref stream,
    int op_idx,
    bool wide,
    MathBenchMethod method,
    int num_blocks,
    int block_size,
    double* d_out
);
