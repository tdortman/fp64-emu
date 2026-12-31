#include "math_slowpath_probe.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>

#include <cstdint>

namespace {

__device__ unsigned long long* g_fp64_emu_slowpath_ptr = nullptr;

__global__ void k_bind_slowpath_ptr(unsigned long long* ptr) {
    g_fp64_emu_slowpath_ptr = ptr;
}

__device__ __forceinline__ void fp64_emu_bench_slowpath_hit() noexcept {
    if (g_fp64_emu_slowpath_ptr != nullptr) {
        atomicAdd(g_fp64_emu_slowpath_ptr, 1ULL);
    }
}

}  // namespace

#ifdef __CUDA_ARCH__
    #define FP64_EMU_MATH_SLOWPATH_HOOK() fp64_emu_bench_slowpath_hit()
#else
    #define FP64_EMU_MATH_SLOWPATH_HOOK() ((void)0)
#endif

#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>
#include "experimental/ufp64_native.cuh"
#include "math_kernels.cuh"

using namespace fp64_emu;

namespace {

template <typename U, MathOp Op, bool Wide>
void launch_probe(cuda::stream_ref stream, int num_blocks, int block_size, double* d_out) {
    constexpr int ITERS = 32;
    auto cfg = cuda::make_config(cuda::grid_dims(num_blocks), cuda::block_dims(block_size));
    cuda::launch(stream, cfg, k_math_ufp64<U, Op, ITERS, Wide>, d_out);
}

template <typename U, MathOp Op>
void dispatch_wide(
    cuda::stream_ref stream,
    bool wide,
    int num_blocks,
    int block_size,
    double* d_out
) {
    if (wide)
        launch_probe<U, Op, true>(stream, num_blocks, block_size, d_out);
    else
        launch_probe<U, Op, false>(stream, num_blocks, block_size, d_out);
}

template <typename U>
void dispatch_op(
    cuda::stream_ref stream,
    int op_idx,
    bool wide,
    int num_blocks,
    int block_size,
    double* d_out
) {
    switch (static_cast<MathOp>(op_idx)) {
        case MathOp::Log:
            dispatch_wide<U, MathOp::Log>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Log2:
            dispatch_wide<U, MathOp::Log2>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Log10:
            dispatch_wide<U, MathOp::Log10>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Log1p:
            dispatch_wide<U, MathOp::Log1p>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Exp:
            dispatch_wide<U, MathOp::Exp>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Exp2:
            dispatch_wide<U, MathOp::Exp2>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Expm1:
            dispatch_wide<U, MathOp::Expm1>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Sin:
            dispatch_wide<U, MathOp::Sin>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Cos:
            dispatch_wide<U, MathOp::Cos>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Tan:
            dispatch_wide<U, MathOp::Tan>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Atan:
            dispatch_wide<U, MathOp::Atan>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Atan2:
            dispatch_wide<U, MathOp::Atan2>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Pow:
            dispatch_wide<U, MathOp::Pow>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Cbrt:
            dispatch_wide<U, MathOp::Cbrt>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Hypot:
            dispatch_wide<U, MathOp::Hypot>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Sinh:
            dispatch_wide<U, MathOp::Sinh>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Cosh:
            dispatch_wide<U, MathOp::Cosh>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Tanh:
            dispatch_wide<U, MathOp::Tanh>(stream, wide, num_blocks, block_size, d_out);
            break;
        case MathOp::Erfc:
            dispatch_wide<U, MathOp::Erfc>(stream, wide, num_blocks, block_size, d_out);
            break;
    }
}

}  // namespace

uint64_t probe_math_slowpath_hits(
    cuda::device_ref dev,
    cuda::stream_ref stream,
    int op_idx,
    bool wide,
    bool native_fallback,
    int num_blocks,
    int block_size,
    double* d_out
) {
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_hits = cuda::make_buffer<unsigned long long>(stream, pool, 1, cuda::no_init);
    cuda::fill_bytes(
        stream, cuda::std::span<unsigned long long>{d_hits.data(), 1}, std::uint8_t{0}
    );
    auto bind_cfg = cuda::make_config(cuda::grid_dims(1), cuda::block_dims<1>());
    cuda::launch(stream, bind_cfg, k_bind_slowpath_ptr, d_hits.data());

    if (native_fallback) {
        dispatch_op<ufp64_native>(stream, op_idx, wide, num_blocks, block_size, d_out);
    } else {
        dispatch_op<ufp64>(stream, op_idx, wide, num_blocks, block_size, d_out);
    }

    unsigned long long h_hits = 0ULL;
    cuda::copy_bytes(
        stream,
        cuda::std::span<const unsigned long long>{d_hits.data(), 1},
        cuda::std::span<unsigned long long>{&h_hits, 1}
    );
    stream.sync();
    return static_cast<uint64_t>(h_hits);
}
