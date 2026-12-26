#ifndef FP64_EMU_DGEMM_CUH
#define FP64_EMU_DGEMM_CUH

// Bit-exact K-order IEEE-754 row-major DGEMM: C[M x N] = A[M x K] * B[K x N].
//
// Both native and emulated pipelines accumulate in strict ascending k = 0 .. K-1 order using
// rounded FMA (never executing dummy FMA past K), guaranteeing 0-ULP bit-identity across solo
// native, solo ufp64, solo ufp64_pure (zero FP64 SASS), and work-stealing dual-pipe runs.

#include "detail/dgemm/kernels.cuh"

#include <cuda/buffer>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <stdexcept>

namespace fp64_emu::dgemm {

enum class mode {
    dual_pipe,
    ufp64_exact,
    ufp64_pure_exact,
    native,
};

#if defined(__CUDACC__) || defined(__CUDA__)

inline void gemm_bit_exact(
    dual_pipe::runner& runner,
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_c,
    int M,
    int N,
    int K,
    mode exec_mode = mode::dual_pipe
) {
    const int num_tiles = ((M + kTileM - 1) / kTileM) * ((N + kTileN - 1) / kTileN);
    if (num_tiles <= 0) return;

    const int num_sms = runner.multiprocessor_count();
    const int native_max_blocks_per_sm =
        runner.max_blocks_per_sm(detail::dgemm_native_worksteal_kernel, kNativeThreads);

    if (exec_mode == mode::native ||
        (exec_mode == mode::dual_pipe && !runner.should_use_dual_pipe(num_tiles, 2))) {
        runner.ensure_counters(stream, 1);
        runner.reset_counters(stream, 1);
        const int blocks = std::min(num_tiles, num_sms * native_max_blocks_per_sm);
        auto cfg = cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kNativeThreads>());
        cuda::launch(
            stream,
            cfg,
            detail::dgemm_native_worksteal_kernel,
            d_a,
            d_b,
            d_c,
            M,
            N,
            K,
            runner.counter_ptr(0)
        );
        return;
    }

    auto pool = cuda::device_default_memory_pool(runner.device());
    const int64_t count_a = static_cast<int64_t>(M) * static_cast<int64_t>(K);
    const int64_t count_b = static_cast<int64_t>(K) * static_cast<int64_t>(N);
    const std::size_t total_unp = static_cast<std::size_t>(count_a + count_b);

    if (exec_mode == mode::ufp64_exact) {
        auto unpacked_buf = cuda::make_buffer<int4>(stream, pool, total_unp, cuda::no_init);
        int4* unpacked_a = unpacked_buf.data();
        int4* unpacked_b = unpacked_a + count_a;
        cuda::launch(
            stream,
            cuda::distribute<256>(count_a),
            detail::unpack_presplit_kernel<ufp64, true>,
            d_a,
            unpacked_a,
            count_a
        );
        cuda::launch(
            stream,
            cuda::distribute<256>(count_b),
            detail::unpack_presplit_kernel<ufp64, false>,
            d_b,
            unpacked_b,
            count_b
        );
        const int emulated_max_blocks_per_sm = runner.max_blocks_per_sm(
            detail::dgemm_emulated_worksteal_kernel<ufp64>, kEmulatedThreads
        );
        runner.ensure_counters(stream, 1);
        runner.reset_counters(stream, 1);
        const int blocks = std::min(num_tiles, num_sms * emulated_max_blocks_per_sm);
        auto cfg = cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kEmulatedThreads>());
        cuda::launch(
            stream,
            cfg,
            detail::dgemm_emulated_worksteal_kernel<ufp64>,
            unpacked_a,
            unpacked_b,
            d_c,
            M,
            N,
            K,
            runner.counter_ptr(0)
        );
        return;
    }

    if (exec_mode == mode::ufp64_pure_exact) {
        auto unpacked_buf = cuda::make_buffer<int4>(stream, pool, total_unp, cuda::no_init);
        int4* unpacked_a = unpacked_buf.data();
        int4* unpacked_b = unpacked_a + count_a;
        cuda::launch(
            stream,
            cuda::distribute<256>(count_a),
            detail::unpack_presplit_kernel<ufp64_pure, true>,
            d_a,
            unpacked_a,
            count_a
        );
        cuda::launch(
            stream,
            cuda::distribute<256>(count_b),
            detail::unpack_presplit_kernel<ufp64_pure, false>,
            d_b,
            unpacked_b,
            count_b
        );
        const int emulated_max_blocks_per_sm = runner.max_blocks_per_sm(
            detail::dgemm_emulated_worksteal_kernel<ufp64_pure>, kEmulatedThreads
        );
        runner.ensure_counters(stream, 1);
        runner.reset_counters(stream, 1);
        const int blocks = std::min(num_tiles, num_sms * emulated_max_blocks_per_sm);
        auto cfg = cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kEmulatedThreads>());
        cuda::launch(
            stream,
            cfg,
            detail::dgemm_emulated_worksteal_kernel<ufp64_pure>,
            unpacked_a,
            unpacked_b,
            d_c,
            M,
            N,
            K,
            runner.counter_ptr(0)
        );
        return;
    }

    // Dual-pipe mode: native runs on main_s while aux_s pre-unpacks and runs
    // detail::dgemm_emulated_worksteal_kernel.
    auto unpacked_buf = cuda::make_buffer<int4>(stream, pool, total_unp, cuda::no_init);
    int4* unpacked_a = unpacked_buf.data();
    int4* unpacked_b = unpacked_a + count_a;
    const int native_blocks_per_sm = std::min(native_max_blocks_per_sm, 2);
    const int emulated_blocks_per_sm = std::min(
        3,
        runner.co_resident_blocks(
            detail::dgemm_native_worksteal_kernel,
            kNativeThreads,
            native_blocks_per_sm,
            detail::dgemm_emulated_worksteal_kernel<ufp64>,
            kEmulatedThreads
        )
    );
    const int nat_blocks = std::min(num_tiles, num_sms * native_blocks_per_sm);
    const int emu_blocks =
        std::min(std::max(1, (num_tiles * 50) / 100), num_sms * emulated_blocks_per_sm);
    runner.launch_dynamic(
        stream,
        [&](cuda::stream_ref main_s, int* ctr) {
            auto cfg =
                cuda::make_config(cuda::grid_dims(nat_blocks), cuda::block_dims<kNativeThreads>());
            cuda::launch(
                main_s, cfg, detail::dgemm_native_worksteal_kernel, d_a, d_b, d_c, M, N, K, ctr
            );
        },
        [&](cuda::stream_ref aux_s, int* ctr) {
            cuda::launch(
                aux_s,
                cuda::distribute<256>(count_a),
                detail::unpack_presplit_kernel<ufp64, true>,
                d_a,
                unpacked_a,
                count_a
            );
            cuda::launch(
                aux_s,
                cuda::distribute<256>(count_b),
                detail::unpack_presplit_kernel<ufp64, false>,
                d_b,
                unpacked_b,
                count_b
            );
            auto cfg = cuda::make_config(
                cuda::grid_dims(emu_blocks), cuda::block_dims<kEmulatedThreads>()
            );
            cuda::launch(
                aux_s,
                cfg,
                detail::dgemm_emulated_worksteal_kernel<ufp64>,
                unpacked_a,
                unpacked_b,
                d_c,
                M,
                N,
                K,
                ctr
            );
        }
    );
}

inline void gemm_bit_exact(
    dual_pipe::runner& runner,
    cuda::stream_ref stream,
    cuda::std::span<const double> a,
    cuda::std::span<const double> b,
    cuda::std::span<double> c,
    int M,
    int N,
    int K,
    mode exec_mode = mode::dual_pipe
) {
    if (M <= 0 || N <= 0) return;
    const auto need_a = K > 0 ? static_cast<std::size_t>(M) * static_cast<std::size_t>(K) : 0u;
    const auto need_b = K > 0 ? static_cast<std::size_t>(K) * static_cast<std::size_t>(N) : 0u;
    const auto need_c = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
    if (a.size() < need_a || b.size() < need_b || c.size() < need_c) {
        throw std::invalid_argument("fp64_emu::dgemm span smaller than matrix dimensions");
    }
    gemm_bit_exact(runner, stream, a.data(), b.data(), c.data(), M, N, K, exec_mode);
}

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace fp64_emu::dgemm

#endif  // FP64_EMU_DGEMM_CUH
