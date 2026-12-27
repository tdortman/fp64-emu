#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>
#include "baselines/df64.cuh"
#include "baselines/mesa_float64.cuh"
#include "baselines/tf72.cuh"
#include "experimental/bfp64.cuh"
#include "experimental/ozaki2_fp64.cuh"
#include "experimental/tc_fp64.cuh"
#include "experimental/ufp64_fast.cuh"
#include "experimental/ufp64_native.cuh"

#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/fpemu>
#include <cuda/fpmp>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/bit>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <cstdint>

using namespace fp64_emu;

// Compute-bound micro-op throughput benchmarks.
// All accumulators and inputs are data-dependent to prevent compiler CSE or hoisting.

static constexpr int kBlockSize = 256;
// Scale grid to a multiple of num_sms (24 blocks/SM, divisible by 1,2,3,4,6,8) to avoid tail waves.
static constexpr int kGridBlocksPerSm = 24;
static constexpr int kWsBlocksPerSm = 12;

#include "detail/ops/arith_kernels.cuh"
#include "detail/ops/divsqrt_kernels.cuh"
#include "detail/ops/math_kernels.cuh"

// --- NVBench Registrations ---

static void bench_add(nvbench::state& state) {
    const auto method = state.get_string("Method");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int grid_blocks = cuda::device_attributes::multiprocessor_count(dev) * kGridBlocksPerSm;
    const std::size_t num_threads = static_cast<std::size_t>(grid_blocks) * kBlockSize;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(stream, pool, num_threads, cuda::no_init);
    stream.sync();

    constexpr int ITERS = 256;
    const std::size_t ops_per_iter = (method == "uFP64_Exact_DualPipe") ? 3 : 4;
    state.add_element_count(num_threads * ITERS * ops_per_iter, "Ops");
    auto cfg = cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>());

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(s, cfg, k_add_native<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "DF64_48b") {
            cuda::launch(s, cfg, k_add_df64<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "TF72_72b") {
            cuda::launch(s, cfg, k_add_tf72<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "uFP64_61b") {
            cuda::launch(s, cfg, k_add_ufp64<ufp64_fast, ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "uFP64_DualPipe") {
            cuda::launch(
                s, cfg, k_add_ufp64_dualpipe<ufp64_fast, 3, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "uFP64_Exact") {
            cuda::launch(s, cfg, k_add_ufp64<ufp64, ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "uFP64_Exact_Native") {
            cuda::launch(
                s, cfg, k_add_ufp64<ufp64_native, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "SoftFloat") {
            cuda::launch(s, cfg, k_add_softfloat<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "Mesa_float64") {
            cuda::launch(s, cfg, k_add_mesa<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "uFP64_Exact_DualPipe") {
            cuda::launch(
                s, cfg, k_add_ufp64_dualpipe<ufp64, 2, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "BFP64_58b") {
            cuda::launch(s, cfg, k_add_bfp64<ITERS>, d_out.data(), 0x123456789LL, 0x987654321LL);
        } else if (method == "CCCL_fp32mp2_mid") {
            cuda::launch(
                s, cfg, k_add_cccl<cuda::fp32mp2_mid, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_mid") {
            cuda::launch(
                s, cfg, k_add_cccl<cuda::fp64emu_mid, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_high") {
            cuda::launch(
                s, cfg, k_add_cccl<cuda::fp64emu_high, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_mid") {
            cuda::launch(
                s,
                cfg,
                k_add_cccl<cuda::fp64emu_unpacked_mid, ITERS>,
                d_out.data(),
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_high") {
            cuda::launch(
                s,
                cfg,
                k_add_cccl<cuda::fp64emu_unpacked_high, ITERS>,
                d_out.data(),
                0.1234567890123456
            );
        }
    });
}
NVBENCH_BENCH(bench_add).add_string_axis(
    "Method",
    {
        "Native_FP64",
        "DF64_48b",
        "CCCL_fp32mp2_mid",
        "TF72_72b",
        "uFP64_61b",
        "uFP64_DualPipe",
        "uFP64_Exact",
        "uFP64_Exact_Native",
        "SoftFloat",
        "Mesa_float64",
        "uFP64_Exact_DualPipe",
        "BFP64_58b",
        "CCCL_fp64emu_mid",
        "CCCL_fp64emu_high",
        "CCCL_fp64emu_unp_mid",
        "CCCL_fp64emu_unp_high",
    }
);

static void bench_mul(nvbench::state& state) {
    const auto method = state.get_string("Method");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int num_sms = cuda::device_attributes::multiprocessor_count(dev);
    const int grid_blocks = num_sms * kGridBlocksPerSm;
    const std::size_t num_threads = static_cast<std::size_t>(grid_blocks) * kBlockSize;
    const int ws_blocks = num_sms * kWsBlocksPerSm;
    constexpr int kWsBlockSize = 384;
    const std::size_t ws_threads = static_cast<std::size_t>(ws_blocks) * kWsBlockSize;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(
        stream, pool, (method == "TF64_DualPipe") ? ws_threads : num_threads, cuda::no_init
    );
    stream.sync();

    constexpr int ITERS = 256;
    constexpr int kTfNatIters = 160;
    if (method == "TF64_DualPipe") {
        state.add_element_count(
            static_cast<std::size_t>(ws_blocks) * (256ULL * ITERS * 4 + 128ULL * kTfNatIters * 4),
            "Ops"
        );
    } else {
        std::size_t ops_per_iter = 4;
        if (method == "BFP64_DualPipe")
            ops_per_iter = 6;
        else if (method == "uFP64_Exact_DualPipe")
            ops_per_iter = 3;
        state.add_element_count(num_threads * ITERS * ops_per_iter, "Ops");
    }
    auto cfg = cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>());
    auto cfg_ws = cuda::make_config(cuda::grid_dims(ws_blocks), cuda::block_dims<kWsBlockSize>());

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(s, cfg, k_mul_native<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "DF64_48b") {
            cuda::launch(s, cfg, k_mul_df64<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "TF72_72b") {
            cuda::launch(s, cfg, k_mul_tf72<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "TF64_Anchored") {
            cuda::launch(s, cfg, k_mul_tf64_anchored<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "TF64_DualPipe") {
            cuda::launch(
                s, cfg_ws, k_mul_tf64_dualpipe<ITERS, kTfNatIters>, d_out.data(), 0.999999123456789
            );
        } else if (method == "uFP64_61b") {
            cuda::launch(s, cfg, k_mul_ufp64<ufp64_fast, ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "uFP64_DualPipe") {
            cuda::launch(
                s, cfg, k_mul_ufp64_dualpipe<ufp64_fast, 3, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "uFP64_Exact") {
            cuda::launch(s, cfg, k_mul_ufp64<ufp64, ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "uFP64_Exact_Native") {
            cuda::launch(s, cfg, k_mul_ufp64<ufp64_native, ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "SoftFloat") {
            cuda::launch(s, cfg, k_mul_softfloat<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "Mesa_float64") {
            cuda::launch(s, cfg, k_mul_mesa<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "uFP64_Exact_DualPipe") {
            cuda::launch(
                s, cfg, k_mul_ufp64_dualpipe<ufp64, 2, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "BFP64_58b") {
            cuda::launch(s, cfg, k_mul_bfp64<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "BFP64_DualPipe") {
            cuda::launch(s, cfg, k_mul_bfp64_dualpipe<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "CCCL_fp32mp2_mid") {
            cuda::launch(
                s, cfg, k_mul_cccl<cuda::fp32mp2_mid, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "CCCL_fp64emu_mid") {
            cuda::launch(
                s, cfg, k_mul_cccl<cuda::fp64emu_mid, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "CCCL_fp64emu_high") {
            cuda::launch(
                s, cfg, k_mul_cccl<cuda::fp64emu_high, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "CCCL_fp64emu_unp_mid") {
            cuda::launch(
                s,
                cfg,
                k_mul_cccl<cuda::fp64emu_unpacked_mid, ITERS>,
                d_out.data(),
                0.999999123456789
            );
        } else if (method == "CCCL_fp64emu_unp_high") {
            cuda::launch(
                s,
                cfg,
                k_mul_cccl<cuda::fp64emu_unpacked_high, ITERS>,
                d_out.data(),
                0.999999123456789
            );
        }
    });
}
NVBENCH_BENCH(bench_mul).add_string_axis(
    "Method",
    {
        "Native_FP64",
        "DF64_48b",
        "CCCL_fp32mp2_mid",
        "TF72_72b",
        "TF64_Anchored",
        "TF64_DualPipe",
        "uFP64_61b",
        "uFP64_DualPipe",
        "uFP64_Exact",
        "uFP64_Exact_Native",
        "SoftFloat",
        "Mesa_float64",
        "uFP64_Exact_DualPipe",
        "BFP64_58b",
        "BFP64_DualPipe",
        "CCCL_fp64emu_mid",
        "CCCL_fp64emu_high",
        "CCCL_fp64emu_unp_mid",
        "CCCL_fp64emu_unp_high",
    }
);

static void bench_fma(nvbench::state& state) {
    const auto method = state.get_string("Method");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int num_sms = cuda::device_attributes::multiprocessor_count(dev);
    const int grid_blocks = num_sms * kGridBlocksPerSm;
    const std::size_t num_threads = static_cast<std::size_t>(grid_blocks) * kBlockSize;
    const int ws_blocks = num_sms * kWsBlocksPerSm;
    constexpr int kWsBlockSize = 384;
    const std::size_t ws_threads = static_cast<std::size_t>(ws_blocks) * kWsBlockSize;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(
        stream, pool, (method == "Ozaki2_DualPipe") ? ws_threads : num_threads, cuda::no_init
    );
    stream.sync();

    constexpr int ITERS = 256;
    constexpr int kOzDualIters = 16;
    constexpr int kOzDualNatIters = 56;
    if (method == "Ozaki2_DualPipe") {
        state.add_element_count(
            static_cast<std::size_t>(ws_blocks) *
                (256ULL * 256ULL * kOzDualIters + 128ULL * kOzDualNatIters * 4),
            "FMAs"
        );
    } else {
        std::size_t ops_per_iter = 4;
        if (method == "uFP64_DualPipe")
            ops_per_iter = 5;
        else if (method == "BFP64_DualPipe")
            ops_per_iter = 9;
        else if (method == "TriPipe_TC_BFP_Native")
            ops_per_iter = 10;
        else if (method == "Ozaki2_CRT_S8")
            ops_per_iter = 16;
        state.add_element_count(num_threads * ITERS * ops_per_iter, "FMAs");
    }
    auto cfg = cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>());
    auto cfg_ws = cuda::make_config(cuda::grid_dims(ws_blocks), cuda::block_dims<kWsBlockSize>());

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(
                s, cfg, k_fma_native<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "DF64_Kouya26_48b") {
            cuda::launch(
                s, cfg, k_fma_df64_kouya<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "DF64_Opt_48b") {
            cuda::launch(
                s, cfg, k_fma_df64_opt<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "DF64_Lazy_48b") {
            cuda::launch(
                s, cfg, k_fma_df64_lazy<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "TF72_Kouya26_72b") {
            cuda::launch(
                s, cfg, k_fma_tf72_kouya<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "uFP64_61b") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64<ufp64_fast, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "uFP64_DualPipe") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64_dualpipe<ufp64_fast, 3, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "uFP64_Exact") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64<ufp64, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "uFP64_Exact_Native") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64<ufp64_native, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "SoftFloat") {
            cuda::launch(
                s, cfg, k_fma_softfloat<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "uFP64_Exact_DualPipe") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64_dualpipe<ufp64, 2, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "BFP64_SplitAcc_58b") {
            cuda::launch(s, cfg, k_fma_bfp64_split<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "BFP64_DualPipe") {
            cuda::launch(
                s,
                cfg,
                k_fma_bfp64_dualpipe<ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "TC_FP64_MMA_S8") {
            cuda::launch(s, cfg, k_fma_tc_fp64<ITERS>, d_out.data(), 0x01020304u, 0x05060708u);
        } else if (method == "Ozaki2_CRT_S8") {
            cuda::launch(s, cfg, k_fma_ozaki2_crt<16>, d_out.data(), 0x01020304u, 0x05060708u);
        } else if (method == "Ozaki2_DualPipe") {
            cuda::launch(
                s,
                cfg_ws,
                k_fma_ozaki2_dualpipe<kOzDualIters, kOzDualNatIters>,
                d_out.data(),
                0x01020304u,
                0x05060708u,
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "TriPipe_TC_BFP_Native") {
            cuda::launch(
                s,
                cfg,
                k_fma_tripipe<ITERS>,
                d_out.data(),
                0x01020304u,
                0x05060708u,
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp32mp2_mid") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp32mp2_mid, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp32mp2_low") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp32mp2_low, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_mid_mad") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_mid, true, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_high_fma") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_high, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_mid_mad") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_unpacked_mid, true, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_mid_fma") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_unpacked_mid, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_high_fma") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_unpacked_high, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        }
    });
}
NVBENCH_BENCH(bench_fma).add_string_axis(
    "Method",
    {
        "Native_FP64",
        "DF64_Kouya26_48b",
        "DF64_Opt_48b",
        "DF64_Lazy_48b",
        "CCCL_fp32mp2_mid",
        "CCCL_fp32mp2_low",
        "TF72_Kouya26_72b",
        "uFP64_61b",
        "uFP64_DualPipe",
        "uFP64_Exact",
        "uFP64_Exact_Native",
        "SoftFloat",
        "uFP64_Exact_DualPipe",
        "BFP64_SplitAcc_58b",
        "BFP64_DualPipe",
        "TC_FP64_MMA_S8",
        "Ozaki2_CRT_S8",
        "Ozaki2_DualPipe",
        "TriPipe_TC_BFP_Native",
        "CCCL_fp64emu_mid_mad",
        "CCCL_fp64emu_high_fma",
        "CCCL_fp64emu_unp_mid_mad",
        "CCCL_fp64emu_unp_mid_fma",
        "CCCL_fp64emu_unp_high_fma",
    }
);

static void bench_div_sqrt(nvbench::state& state) {
    const auto op = state.get_string("Op");
    const auto method = state.get_string("Method");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int num_sms = cuda::device_attributes::multiprocessor_count(dev);
    const int grid_blocks = num_sms * kGridBlocksPerSm;
    const std::size_t num_threads = static_cast<std::size_t>(grid_blocks) * kBlockSize;
    const int ws_blocks = num_sms * kWsBlocksPerSm;
    constexpr int kWsBlockSize = 384;
    const std::size_t ws_threads = static_cast<std::size_t>(ws_blocks) * kWsBlockSize;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    const bool dual_pipe = (method == "uFP64_DualPipe") || (method == "uFP64_Exact_DualPipe");
    auto d_out = cuda::make_buffer<double>(
        stream, pool, dual_pipe ? ws_threads : num_threads, cuda::no_init
    );
    stream.sync();

    constexpr int ITERS = 64;
    constexpr int kFastNatIters = 16;
    constexpr int kExactNatIters = 24;
    if (dual_pipe) {
        const std::size_t nat_iters = (method == "uFP64_DualPipe") ? kFastNatIters : kExactNatIters;
        state.add_element_count(
            static_cast<std::size_t>(ws_blocks) * (256ULL * ITERS * 4 + 128ULL * nat_iters * 4),
            "Ops"
        );
    } else {
        state.add_element_count(num_threads * ITERS * 4, "Ops");
    }
    auto cfg = cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>());
    auto cfg_ws = cuda::make_config(cuda::grid_dims(ws_blocks), cuda::block_dims<kWsBlockSize>());

    if (op == "div") {
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            if (method == "Native_FP64") {
                cuda::launch(s, cfg, k_div_native<ITERS>, d_out.data(), 3.141592653589793);
            } else if (method == "DF64_Opt_48b") {
                cuda::launch(s, cfg, k_div_df64<ITERS>, d_out.data(), 3.141592653589793);
            } else if (method == "CCCL_fp32mp2_mid") {
                cuda::launch(
                    s, cfg, k_div_cccl<cuda::fp32mp2_mid, ITERS>, d_out.data(), 3.141592653589793
                );
            } else if (method == "uFP64_Cubic_60b") {
                cuda::launch(
                    s, cfg, k_div_ufp64<ufp64_fast, ITERS>, d_out.data(), 3.141592653589793
                );
            } else if (method == "uFP64_DualPipe") {
                cuda::launch(
                    s,
                    cfg_ws,
                    k_div_ufp64_dualpipe<ufp64_fast, ITERS, kFastNatIters>,
                    d_out.data(),
                    3.141592653589793
                );
            } else if (method == "uFP64_Exact") {
                cuda::launch(s, cfg, k_div_ufp64<ufp64, ITERS>, d_out.data(), 3.141592653589793);
            } else if (method == "uFP64_Exact_Native") {
                cuda::launch(
                    s, cfg, k_div_ufp64<ufp64_native, ITERS>, d_out.data(), 3.141592653589793
                );
            } else if (method == "SoftFloat") {
                cuda::launch(s, cfg, k_div_softfloat<ITERS>, d_out.data(), 3.141592653589793);
            } else if (method == "Mesa_float64") {
                state.skip("N/A");
                return;
            } else if (method == "uFP64_Exact_DualPipe") {
                cuda::launch(
                    s,
                    cfg_ws,
                    k_div_ufp64_dualpipe<ufp64, ITERS, kExactNatIters>,
                    d_out.data(),
                    3.141592653589793
                );
            } else if (method == "CCCL_fp64emu_high") {
                cuda::launch(
                    s, cfg, k_div_cccl<cuda::fp64emu_high, ITERS>, d_out.data(), 3.141592653589793
                );
            } else if (method == "CCCL_fp64emu_unp_mid") {
                cuda::launch(
                    s,
                    cfg,
                    k_div_cccl<cuda::fp64emu_unpacked_mid, ITERS>,
                    d_out.data(),
                    3.141592653589793
                );
            }
        });
    } else if (op == "sqrt") {
        if (method == "DF64_Opt_48b" || dual_pipe) {
            state.skip("N/A");
            return;
        }
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            if (method == "Native_FP64") {
                cuda::launch(s, cfg, k_sqrt_native<ITERS>, d_out.data());
            } else if (method == "CCCL_fp32mp2_mid") {
                cuda::launch(s, cfg, k_sqrt_cccl<cuda::fp32mp2_mid, ITERS>, d_out.data());
            } else if (method == "uFP64_Cubic_60b") {
                cuda::launch(s, cfg, k_sqrt_ufp64<ufp64_fast, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact") {
                cuda::launch(s, cfg, k_sqrt_ufp64<ufp64, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact_Native") {
                cuda::launch(s, cfg, k_sqrt_ufp64<ufp64_native, ITERS>, d_out.data());
            } else if (method == "SoftFloat") {
                cuda::launch(s, cfg, k_sqrt_softfloat<ITERS>, d_out.data());
            } else if (method == "Mesa_float64") {
                cuda::launch(s, cfg, k_sqrt_mesa<ITERS>, d_out.data());
            } else if (method == "CCCL_fp64emu_high") {
                cuda::launch(s, cfg, k_sqrt_cccl<cuda::fp64emu_high, ITERS>, d_out.data());
            } else if (method == "CCCL_fp64emu_unp_mid") {
                cuda::launch(s, cfg, k_sqrt_cccl<cuda::fp64emu_unpacked_mid, ITERS>, d_out.data());
            }
        });
    } else if (op == "rsqrt") {
        if (method == "DF64_Opt_48b" || method == "SoftFloat" || method == "Mesa_float64" ||
            dual_pipe) {
            state.skip("N/A");
            return;
        }
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            if (method == "Native_FP64") {
                cuda::launch(s, cfg, k_rsqrt_native<ITERS>, d_out.data());
            } else if (method == "CCCL_fp32mp2_mid") {
                cuda::launch(s, cfg, k_rsqrt_cccl_mp2<cuda::fp32mp2_mid, ITERS>, d_out.data());
            } else if (method == "uFP64_Cubic_60b") {
                cuda::launch(s, cfg, k_rsqrt_ufp64<ufp64_fast, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact") {
                cuda::launch(s, cfg, k_rsqrt_ufp64<ufp64, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact_Native") {
                cuda::launch(s, cfg, k_rsqrt_ufp64<ufp64_native, ITERS>, d_out.data());
            } else if (method == "CCCL_fp64emu_high") {
                cuda::launch(s, cfg, k_rsqrt_cccl_fpemu<cuda::fp64emu_high, ITERS>, d_out.data());
            } else if (method == "CCCL_fp64emu_unp_mid") {
                cuda::launch(
                    s, cfg, k_rsqrt_cccl_fpemu<cuda::fp64emu_unpacked_mid, ITERS>, d_out.data()
                );
            }
        });
    }
}
NVBENCH_BENCH(bench_div_sqrt)
    .add_string_axis("Op", {"div", "sqrt", "rsqrt"})
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "DF64_Opt_48b",
            "CCCL_fp32mp2_mid",
            "uFP64_Cubic_60b",
            "uFP64_DualPipe",
            "uFP64_Exact",
            "uFP64_Exact_Native",
            "SoftFloat",
            "Mesa_float64",
            "uFP64_Exact_DualPipe",
            "CCCL_fp64emu_high",
            "CCCL_fp64emu_unp_mid",
        }
    );

void bench_math(nvbench::state& state) {
    const std::string op = state.get_string("Op");
    const std::string domain = state.get_string("Domain");
    const std::string method = state.get_string("Method");
    const bool wide = (domain == "Wide");
    constexpr int ITERS = 32;

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    const int num_blocks = kGridBlocksPerSm * cuda::device_attributes::multiprocessor_count(dev);
    const auto num_threads =
        static_cast<std::size_t>(num_blocks) * static_cast<std::size_t>(kBlockSize);
    auto d_out = cuda::make_buffer<double>(stream, pool, num_threads, cuda::no_init);
    auto cfg = cuda::make_config(cuda::grid_dims(num_blocks), cuda::block_dims<kBlockSize>());

    state.add_element_count(num_threads * static_cast<std::size_t>(ITERS) * 4ULL, "Ops");

    auto run_for = [&]<MathOp Op>() {
        auto launch_domain = [&]<bool Wide>() {
            state.exec([&](nvbench::launch& launch) {
                cuda::stream_ref s{launch.get_stream()};
                if (method == "Native_FP64") {
                    cuda::launch(s, cfg, k_math_native<Op, ITERS, Wide>, d_out.data());
                } else if (method == "uFP64_Exact") {
                    cuda::launch(s, cfg, k_math_ufp64<ufp64, Op, ITERS, Wide>, d_out.data());
                } else if (method == "uFP64_Exact_Native") {
                    cuda::launch(s, cfg, k_math_ufp64<ufp64_native, Op, ITERS, Wide>, d_out.data());
                } else if (method == "uFP64_Fast") {
                    cuda::launch(s, cfg, k_math_ufp64<ufp64_fast, Op, ITERS, Wide>, d_out.data());
                }
            });
        };
        if (wide)
            launch_domain.template operator()<true>();
        else
            launch_domain.template operator()<false>();
    };

    if (op == "log")
        run_for.template operator()<MathOp::Log>();
    else if (op == "log2")
        run_for.template operator()<MathOp::Log2>();
    else if (op == "log10")
        run_for.template operator()<MathOp::Log10>();
    else if (op == "log1p")
        run_for.template operator()<MathOp::Log1p>();
    else if (op == "exp")
        run_for.template operator()<MathOp::Exp>();
    else if (op == "exp2")
        run_for.template operator()<MathOp::Exp2>();
    else if (op == "expm1")
        run_for.template operator()<MathOp::Expm1>();
    else if (op == "sin")
        run_for.template operator()<MathOp::Sin>();
    else if (op == "cos")
        run_for.template operator()<MathOp::Cos>();
    else if (op == "tan")
        run_for.template operator()<MathOp::Tan>();
    else if (op == "atan")
        run_for.template operator()<MathOp::Atan>();
    else if (op == "atan2")
        run_for.template operator()<MathOp::Atan2>();
    else if (op == "pow")
        run_for.template operator()<MathOp::Pow>();
    else if (op == "cbrt")
        run_for.template operator()<MathOp::Cbrt>();
    else if (op == "hypot")
        run_for.template operator()<MathOp::Hypot>();
    else if (op == "sinh")
        run_for.template operator()<MathOp::Sinh>();
    else if (op == "cosh")
        run_for.template operator()<MathOp::Cosh>();
    else if (op == "tanh")
        run_for.template operator()<MathOp::Tanh>();
    else if (op == "erfc")
        run_for.template operator()<MathOp::Erfc>();
}
NVBENCH_BENCH(bench_math)
    .add_string_axis(
        "Op",
        {
            "log",  "log2",  "log10", "log1p", "exp",   "exp2", "expm1", "sin",  "cos",  "tan",
            "atan", "atan2", "pow",   "cbrt",  "hypot", "sinh", "cosh",  "tanh", "erfc",
        }
    )
    .add_string_axis("Domain", {"Narrow", "Wide"})
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "uFP64_Exact",
            "uFP64_Exact_Native",
            "uFP64_Fast",
        }
    );
