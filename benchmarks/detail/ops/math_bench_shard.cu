#include "math_launch.cuh"

#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>
#include "experimental/ufp64_fast.cuh"
#include "experimental/ufp64_native.cuh"
#include "math_kernels.cuh"

#include <cuda/launch>

#include <stdexcept>

#ifndef FP64_EMU_MATH_SHARD
    #define FP64_EMU_MATH_SHARD 0
#endif

using namespace fp64_emu;

namespace {

template <MathOp Op, bool Wide>
void launch_one(
    cuda::stream_ref stream,
    MathBenchMethod method,
    int num_blocks,
    int block_size,
    double* d_out
) {
    constexpr int ITERS = 32;
    auto cfg = cuda::make_config(cuda::grid_dims(num_blocks), cuda::block_dims(block_size));
    switch (method) {
        case MathBenchMethod::Native:
            cuda::launch(stream, cfg, k_math_native<Op, ITERS, Wide>, d_out);
            break;
        case MathBenchMethod::Exact:
            cuda::launch(stream, cfg, k_math_ufp64<ufp64, Op, ITERS, Wide>, d_out);
            break;
        case MathBenchMethod::ExactNative:
            cuda::launch(stream, cfg, k_math_ufp64<ufp64_native, Op, ITERS, Wide>, d_out);
            break;
        case MathBenchMethod::Fast:
            cuda::launch(stream, cfg, k_math_ufp64<ufp64_fast, Op, ITERS, Wide>, d_out);
            break;
    }
}

template <MathOp Op>
void launch_wide_dispatch(
    cuda::stream_ref stream,
    bool wide,
    MathBenchMethod method,
    int num_blocks,
    int block_size,
    double* d_out
) {
    if (wide) {
        launch_one<Op, true>(stream, method, num_blocks, block_size, d_out);
    } else {
        launch_one<Op, false>(stream, method, num_blocks, block_size, d_out);
    }
}

}  // namespace

template <>
void launch_math_bench_shard<FP64_EMU_MATH_SHARD>(
    cuda::stream_ref stream,
    int op_idx,
    bool wide,
    MathBenchMethod method,
    int num_blocks,
    int block_size,
    double* d_out
) {
    switch (static_cast<MathOp>(op_idx)) {
#define FP64_EMU_SHARD_CASE(E, Name)                                                              \
    case MathOp::E:                                                                               \
        if constexpr (static_cast<int>(MathOp::E) / kMathBenchShardSize == FP64_EMU_MATH_SHARD) { \
            launch_wide_dispatch<MathOp::E>(stream, wide, method, num_blocks, block_size, d_out); \
        }                                                                                         \
        break;
        FP64_EMU_MATH_OPS(FP64_EMU_SHARD_CASE)
#undef FP64_EMU_SHARD_CASE
    }
}

#if FP64_EMU_MATH_SHARD == 0
void launch_math_bench(
    cuda::stream_ref stream,
    int op_idx,
    bool wide,
    MathBenchMethod method,
    int num_blocks,
    int block_size,
    double* d_out
) {
    switch (op_idx / kMathBenchShardSize) {
        case 0:
            launch_math_bench_shard<0>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        case 1:
            launch_math_bench_shard<1>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        case 2:
            launch_math_bench_shard<2>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        case 3:
            launch_math_bench_shard<3>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        case 4:
            launch_math_bench_shard<4>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        case 5:
            launch_math_bench_shard<5>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        case 6:
            launch_math_bench_shard<6>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        case 7:
            launch_math_bench_shard<7>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        case 8:
            launch_math_bench_shard<8>(stream, op_idx, wide, method, num_blocks, block_size, d_out);
            return;
        default:
            throw std::runtime_error("invalid math op shard");
    }
}
#endif
