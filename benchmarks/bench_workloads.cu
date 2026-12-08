#include "workload_kernels.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <cmath>
#include <cstdint>
#include <random>
#include <vector>

using namespace fp64_emu::workloads;

static void bench_poly15(nvbench::state& state) {
    const auto method = state.get_string("Method");
    constexpr int N = 1 << 20;
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    init_poly_constants(stream);

    std::mt19937_64 rng(123);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(-0.5, 0.5);
    std::vector<double> h_in(N);
    for (int i = 0; i < N; ++i) h_in[i] = dist(rng);

    auto d_in = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), N},
        cuda::std::span<double>{d_in.data(), N}
    );
    stream.sync();

    state.add_element_count(static_cast<std::size_t>(N) * kPolyRepeats * 15, "FP64_FMAs");

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(s, cuda::distribute<256>(N), k_poly_native, d_in.data(), d_out.data(), N);
        } else if (method == "TF72_Kouya26_72b") {
            cuda::launch(s, cuda::distribute<256>(N), k_poly_tf72, d_in.data(), d_out.data(), N);
        } else if (method == "DF64_Opt_48b") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_poly_df64_opt, d_in.data(), d_out.data(), N
            );
        } else if (method == "BFP64_PS_58b") {
            cuda::launch(
                s, cuda::distribute<256>((N + 1) / 2), k_poly_bfp64_ps, d_in.data(), d_out.data(), N
            );
        } else if (method == "BFP64_DualPipe") {
            auto cfg = cuda::make_config(
                cuda::grid_dims((N + kPolyDualBlockItems - 1) / kPolyDualBlockItems),
                cuda::block_dims<416>()
            );
            cuda::launch(s, cfg, k_poly_bfp64_dualpipe, d_in.data(), d_out.data(), N);
        } else if (method == "TC_FP64_32lane") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_poly_tc_fp64_32lane, d_in.data(), d_out.data(), N
            );
        } else if (method == "CCCL_fp32mp2_mid") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_poly_cccl_fp32mp2, d_in.data(), d_out.data(), N
            );
        } else if (method == "CCCL_fp64emu_unp_mid") {
            cuda::launch(
                s,
                cuda::distribute<256>(N),
                k_poly_cccl_fpemu<cuda::experimental::fp64emu_unpacked_mid, true>,
                d_in.data(),
                d_out.data(),
                N
            );
        } else if (method == "CCCL_fp64emu_unp_high") {
            cuda::launch(
                s,
                cuda::distribute<256>(N),
                k_poly_cccl_fpemu<cuda::experimental::fp64emu_unpacked_high, false>,
                d_in.data(),
                d_out.data(),
                N
            );
        }
    });
}
NVBENCH_BENCH(bench_poly15)
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "TF72_Kouya26_72b",
            "DF64_Opt_48b",
            "CCCL_fp32mp2_mid",
            "CCCL_fp64emu_unp_mid",
            "CCCL_fp64emu_unp_high",
            "BFP64_PS_58b",
            "BFP64_DualPipe",
            "TC_FP64_32lane",
        }
    );

static void bench_stencil27(nvbench::state& state) {
    const auto method = state.get_string("Method");
    constexpr int NX = 258, NY = 258, NZ = 258;
    constexpr std::size_t total = static_cast<std::size_t>(NX) * NY * NZ;

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    init_stencil_constants(stream);

    std::vector<double> h_in(total);
    for (std::size_t i = 0; i < total; ++i) {
        h_in[i] = std::sin(static_cast<double>(i % 1024) * 0.01) + 1.5;
    }
    auto d_in = cuda::make_buffer<double>(stream, pool, total, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, total, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), total},
        cuda::std::span<double>{d_in.data(), total}
    );
    stream.sync();

    const std::size_t interior = static_cast<std::size_t>(NX - 2) * (NY - 2) * (NZ - 2);
    state.add_element_count(interior * 27, "FP64_FMAs");
    state.add_global_memory_reads<double>(total);
    state.add_global_memory_writes<double>(interior);

    const int gz_blocks = (NZ - 2 + kZChunk - 1) / kZChunk;
    const int gz_blocks_bfp = (NZ - 2 + kZChunkBfp - 1) / kZChunkBfp;
    constexpr int32_t kEx = 2;  // inputs in [0.5, 2.5] < 2^2

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64_ZStream") {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 15) / 16, (NY - 2 + 7) / 8, gz_blocks)),
                cuda::block_dims(dim3(16, 8, 1))
            );
            cuda::launch(s, cfg, k_stencil27_native_zstream, d_in.data(), d_out.data(), NX, NY, NZ);
        } else if (method == "BFP64_ZStream_58b") {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 7) / 8, gz_blocks_bfp)),
                cuda::block_dims<256>()
            );
            cuda::launch(
                s, cfg, k_stencil27_bfp64_zstream, d_in.data(), d_out.data(), NX, NY, NZ, kEx
            );
        } else if (method == "BFP64_DualPipe") {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 9) / 10, gz_blocks)),
                cuda::block_dims<320>()
            );
            cuda::launch(s, cfg, k_stencil27_dualpipe, d_in.data(), d_out.data(), NX, NY, NZ, kEx);
        } else if (method == "TC_FP64_ZStream") {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 31) / 32, (NY - 2 + 3) / 4, gz_blocks)),
                cuda::block_dims<128>()
            );
            cuda::launch(
                s, cfg, k_stencil27_tc_zstream, d_in.data(), d_out.data(), NX, NY, NZ, kEx
            );
        } else if (method == "CCCL_fp64emu_unp_mid") {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 15) / 16, (NY - 2 + 7) / 8, gz_blocks)),
                cuda::block_dims(dim3(16, 8, 1))
            );
            cuda::launch(s, cfg, k_stencil27_cccl_fpemu_unp, d_in.data(), d_out.data(), NX, NY, NZ);
        }
    });
}
NVBENCH_BENCH(bench_stencil27)
    .add_string_axis(
        "Method",
        {
            "Native_FP64_ZStream",
            "CCCL_fp64emu_unp_mid",
            "BFP64_ZStream_58b",
            "BFP64_DualPipe",
            "TC_FP64_ZStream",
        }
    );

static void bench_nbody(nvbench::state& state) {
    const auto method = state.get_string("Method");
    constexpr int N = 16384;
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    std::mt19937_64 rng(77);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> pos(-5.0, 5.0);
    std::uniform_real_distribution<double> mass(0.5, 2.0);
    std::vector<BodyD> h_bodies(N);
    for (int i = 0; i < N; ++i) h_bodies[i] = {pos(rng), pos(rng), pos(rng), mass(rng)};

    auto d_bodies = cuda::make_buffer<BodyD>(stream, pool, N, cuda::no_init);
    auto d_acc = cuda::make_buffer<double>(stream, pool, N * 3, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const BodyD>{h_bodies.data(), N},
        cuda::std::span<BodyD>{d_bodies.data(), N}
    );
    stream.sync();

    state.add_element_count(static_cast<std::size_t>(N) * N, "Interactions");

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64_Tiled") {
            cuda::launch(
                s, cuda::distribute<128>(N), k_nbody_native_tiled, d_bodies.data(), d_acc.data(), N
            );
        } else if (method == "DF64_Opt_48b_Tiled") {
            cuda::launch(
                s, cuda::distribute<128>(N), k_nbody_df64_tiled, d_bodies.data(), d_acc.data(), N
            );
        } else if (method == "BFP64_Cubic_58b") {
            cudaMemsetAsync(d_acc.data(), 0, sizeof(double) * N * 3, s.get());
            auto cfg = cuda::make_config(
                cuda::grid_dims(
                    dim3((N + kNBodyBfpThreads - 1) / kNBodyBfpThreads, kNBodyBfpSplitK, 1)
                ),
                cuda::block_dims<kNBodyBfpThreads>()
            );
            cuda::launch(s, cfg, k_nbody_bfp64_cubic, d_bodies.data(), d_acc.data(), N);
        } else if (method == "BFP64_DualPipe") {
            cudaMemsetAsync(d_acc.data(), 0, sizeof(double) * N * 3, s.get());
            auto cfg = cuda::make_config(
                cuda::grid_dims(
                    dim3((N + kNBodyDualThreads - 1) / kNBodyDualThreads, kNBodyDualSplitK, 1)
                ),
                cuda::block_dims<kNBodyDualThreads>()
            );
            cuda::launch(s, cfg, k_nbody_dualpipe, d_bodies.data(), d_acc.data(), N);
        } else if (method == "CCCL_fp32mp2_mid") {
            cuda::launch(
                s, cuda::distribute<128>(N), k_nbody_cccl_fp32mp2, d_bodies.data(), d_acc.data(), N
            );
        } else if (method == "CCCL_fp64emu_unp_mid") {
            cuda::launch(
                s,
                cuda::distribute<128>(N),
                k_nbody_cccl_fpemu_unp,
                d_bodies.data(),
                d_acc.data(),
                N
            );
        }
    });
}
NVBENCH_BENCH(bench_nbody)
    .add_string_axis(
        "Method",
        {
            "Native_FP64_Tiled",
            "DF64_Opt_48b_Tiled",
            "CCCL_fp32mp2_mid",
            "CCCL_fp64emu_unp_mid",
            "BFP64_Cubic_58b",
            "BFP64_DualPipe",
        }
    );

static void bench_fir64(nvbench::state& state) {
    const auto method = state.get_string("Method");
    constexpr int N = 1 << 24;

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    init_fir_constants(stream);

    std::vector<double> h_in(N + 64);
    for (int i = 0; i < N + 64; ++i) h_in[i] = std::sin(static_cast<double>(i) * 0.013) * 0.8 + 0.1;

    auto d_in = cuda::make_buffer<double>(stream, pool, N + 64, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), N + 64},
        cuda::std::span<double>{d_in.data(), N + 64}
    );
    stream.sync();

    state.add_element_count(static_cast<std::size_t>(N) * 64, "FP64_FMAs");
    state.add_global_memory_reads<double>(N + 64);
    state.add_global_memory_writes<double>(N);

    constexpr int32_t kEx = 0;  // inputs in [-0.7, 0.9] < 2^0

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(s, cuda::distribute<256>(N), k_fir64_native, d_in.data(), d_out.data(), N);
        } else if (method == "TF72_Kouya26_72b") {
            cuda::launch(s, cuda::distribute<256>(N), k_fir64_tf72, d_in.data(), d_out.data(), N);
        } else if (method == "BFP64_58b") {
            auto cfg =
                cuda::make_config(cuda::grid_dims((N + 1023) / 1024), cuda::block_dims<256>());
            cuda::launch(s, cfg, k_fir64_bfp64, d_in.data(), d_out.data(), N, kEx);
        } else if (method == "TC_FP64_MMA_S8") {
            auto cfg = cuda::make_config(
                cuda::grid_dims((N + kFirTcBlockOut - 1) / kFirTcBlockOut),
                cuda::block_dims<kFirTcThreads>()
            );
            cuda::launch(s, cfg, k_fir64_tc_fp64, d_in.data(), d_out.data(), N, kEx);
        } else if (method == "Ozaki2_CRT_S8") {
            auto cfg = cuda::make_config(
                cuda::grid_dims((N + kFirOz2BlockOut - 1) / kFirOz2BlockOut),
                cuda::block_dims<kFirOz2Threads>()
            );
            cuda::launch(s, cfg, k_fir64_ozaki2_crt, d_in.data(), d_out.data(), N, kEx);
        } else if (method == "DualPipe_TC_Nat") {
            auto cfg = cuda::make_config(
                cuda::grid_dims((N + kFirDualBlockOut - 1) / kFirDualBlockOut),
                cuda::block_dims<512>()
            );
            cuda::launch(s, cfg, k_fir64_dualpipe, d_in.data(), d_out.data(), N, kEx);
        } else if (method == "CCCL_fp64emu_unp_mid") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_fir64_cccl_fpemu_unp, d_in.data(), d_out.data(), N
            );
        }
    });
}
NVBENCH_BENCH(bench_fir64)
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "TF72_Kouya26_72b",
            "CCCL_fp64emu_unp_mid",
            "BFP64_58b",
            "TC_FP64_MMA_S8",
            "Ozaki2_CRT_S8",
            "DualPipe_TC_Nat",
        }
    );
