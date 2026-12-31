#include "workload_kernels.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <algorithm>
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <map>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

using namespace fp64_emu::workloads;

namespace {

std::string fmt_sci(double v) {
    char buf[32];
    std::snprintf(buf, sizeof(buf), "%.2e", v);
    return buf;
}

// Hybrid abs/rel error: |got - ref| / max(|ref|, 1.0) (behaves as absolute error for |ref| < 1).
double compute_max_hybrid_err(const std::vector<double>& got, const std::vector<double>& ref) {
    double max_err = 0.0;
    for (std::size_t i = 0; i < ref.size(); ++i) {
        if (!std::isfinite(got[i])) return INFINITY;
        double denom = std::max(std::fabs(ref[i]), 1.0);
        max_err = std::max(max_err, std::fabs(got[i] - ref[i]) / denom);
    }
    return max_err;
}

double compute_max_pure_rel_err(const std::vector<double>& got, const std::vector<double>& ref) {
    double max_rel = 0.0;
    for (std::size_t i = 0; i < ref.size(); ++i) {
        if (!std::isfinite(got[i])) return INFINITY;
        const double ar = std::fabs(ref[i]);
        if (ar > 1e-12) {
            max_rel = std::max(max_rel, std::fabs(got[i] - ref[i]) / ar);
        }
    }
    return max_rel;
}

void add_err_summary(
    nvbench::state& state,
    double max_hybrid,
    bool pass,
    const char* label = "Max Hybrid Err",
    double max_pure_rel = -1.0
) {
    auto& err = state.add_summary("workload/err");
    err.set_string("name", label);
    err.set_string("value", fmt_sci(max_hybrid));
    if (max_pure_rel >= 0.0) {
        auto& rerr = state.add_summary("workload/pure_rel");
        rerr.set_string("name", "Max Rel Err");
        rerr.set_string("value", fmt_sci(max_pure_rel));
    }
    auto& verdict = state.add_summary("workload/verdict");
    verdict.set_string("name", "Verdict");
    verdict.set_string("value", pass ? "PASS" : "FAIL");
}

// Random outlier placement (never aligned to tile/halo geometry) across densities.
double parse_outlier_rate(const std::string& input) {
    if (input == "Uniform" || input == "Smooth") return 0.0;
    if (input == "RandomOutliers_0.1%") return 0.001;
    if (input == "RandomOutliers_1%") return 0.01;
    if (input == "RandomOutliers_5%") return 0.05;
    throw std::runtime_error("unknown workload Input " + input);
}

std::vector<double> make_poly_input(const std::string& input, int n) {
    std::mt19937_64 rng(123);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(-0.5, 0.5);
    std::vector<double> h_in(n);
    for (int i = 0; i < n; ++i) h_in[i] = dist(rng);
    const double rate = parse_outlier_rate(input);
    if (rate > 0.0) {
        std::uniform_real_distribution<double> u01(0.0, 1.0);
        for (int i = 0; i < n; ++i) {
            if (u01(rng) < rate) h_in[i] = 1.5;
        }
    }
    return h_in;
}

std::vector<double> make_stencil_input(const std::string& input, int nx, int ny, int nz) {
    const std::size_t total = static_cast<std::size_t>(nx) * ny * nz;
    std::vector<double> h_in(total);
    for (std::size_t i = 0; i < total; ++i) {
        h_in[i] = std::sin(static_cast<double>(i % 1024) * 0.01) + 1.5;
    }
    const double rate = parse_outlier_rate(input);
    if (rate > 0.0) {
        std::mt19937_64 rng(456);  // NOLINT(cert-msc51-cpp)
        std::uniform_real_distribution<double> u01(0.0, 1.0);
        for (int z = 1; z < nz - 1; ++z) {
            for (int y = 1; y < ny - 1; ++y) {
                for (int x = 1; x < nx - 1; ++x) {
                    if (u01(rng) < rate) {
                        h_in[(static_cast<std::size_t>(z) * ny + y) * nx + x] = 1e6;
                    }
                }
            }
        }
    }
    return h_in;
}

std::vector<BodyD> make_nbody_input(const std::string& input, int n) {
    std::mt19937_64 rng(77);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> pos(-5.0, 5.0);
    std::uniform_real_distribution<double> mass(0.5, 2.0);
    std::vector<BodyD> h_bodies(n);
    for (int i = 0; i < n; ++i) h_bodies[i] = {pos(rng), pos(rng), pos(rng), mass(rng)};
    const double rate = parse_outlier_rate(input);
    if (rate > 0.0) {
        std::uniform_real_distribution<double> u01(0.0, 1.0);
        for (int i = 0; i < n; ++i) {
            if (u01(rng) < rate) {
                h_bodies[i].x = 100.0;
                h_bodies[i].m = 5.0;
            }
        }
    }
    return h_bodies;
}

std::vector<double> make_fir_input(const std::string& input, int n) {
    std::vector<double> h_in(n + 64);
    for (int i = 0; i < n + 64; ++i) {
        h_in[i] = std::sin(static_cast<double>(i) * 0.013) * 0.8 + 0.1;
    }
    const double rate = parse_outlier_rate(input);
    if (rate > 0.0) {
        std::mt19937_64 rng(789);  // NOLINT(cert-msc51-cpp)
        std::uniform_real_distribution<double> u01(0.0, 1.0);
        for (int i = 0; i < n; ++i) {
            if (u01(rng) < rate) h_in[i] = 1e6;
        }
    }
    return h_in;
}

}  // namespace

static void bench_poly15(nvbench::state& state) {
    const auto input = state.get_string("Input");
    const auto method = state.get_string("Method");
    if (input != "Uniform" && method == "TC_FP64_32lane") {
        state.skip("TC-FP64 uses fixed exponent range (no runtime check)");
        return;
    }

    constexpr int N = 1 << 20;
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    init_poly_constants(stream);

    const std::vector<double> h_in = make_poly_input(input, N);
    auto d_in = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), N},
        cuda::std::span<double>{d_in.data(), N}
    );
    stream.sync();

    static std::map<std::string, std::vector<double>> ref_cache;
    auto ref_it = ref_cache.find(input);
    if (ref_it == ref_cache.end()) {
        std::vector<double> ref(N);
        cuda::launch(stream, cuda::distribute<256>(N), k_poly_native, d_in.data(), d_out.data(), N);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_out.data(), N},
            cuda::std::span<double>{ref.data(), N}
        );
        stream.sync();
        ref_it = ref_cache.emplace(input, std::move(ref)).first;
    }
    const auto& h_ref = ref_it->second;

    state.add_element_count(static_cast<std::size_t>(N) * kPolyRepeats * 15, "FP64_FMAs");

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64_Horner") {
            cuda::launch(s, cuda::distribute<256>(N), k_poly_native, d_in.data(), d_out.data(), N);
        } else if (method == "Native_FP64_PS") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_poly_native_ps, d_in.data(), d_out.data(), N
            );
        } else if (method == "uFP64_Horner") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_poly_ufp64_horner, d_in.data(), d_out.data(), N
            );
        } else if (method == "uFP64_Horner_DualPipe") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_poly_ufp64_dual, d_in.data(), d_out.data(), N
            );
        } else if (method == "TF72_Kouya26_72b") {
            cuda::launch(s, cuda::distribute<256>(N), k_poly_tf72, d_in.data(), d_out.data(), N);
        } else if (method == "DF64_Opt_48b") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_poly_df64_opt, d_in.data(), d_out.data(), N
            );
        } else if (method == "BFP64_Horner_58b") {
            cuda::launch(
                s,
                cuda::distribute<256>((N + 1) / 2),
                k_poly_bfp64_horner,
                d_in.data(),
                d_out.data(),
                N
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
                k_poly_cccl_fpemu<cuda::fp64emu_unpacked_mid, true>,
                d_in.data(),
                d_out.data(),
                N
            );
        } else if (method == "CCCL_fp64emu_unp_high") {
            cuda::launch(
                s,
                cuda::distribute<256>(N),
                k_poly_cccl_fpemu<cuda::fp64emu_unpacked_high, false>,
                d_in.data(),
                d_out.data(),
                N
            );
        } else {
            throw std::runtime_error("unknown poly15 Method " + method);
        }
    });

    std::vector<double> h_out(N);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), N},
        cuda::std::span<double>{h_out.data(), N}
    );
    stream.sync();

    double max_rel = compute_max_hybrid_err(h_out, h_ref);
    double max_pure_rel = compute_max_pure_rel_err(h_out, h_ref);
    bool is_48b = (method == "DF64_Opt_48b" || method == "CCCL_fp32mp2_mid");
    if (method == "uFP64_Horner" || method == "uFP64_Horner_DualPipe") {
        for (int i = 0; i < N; ++i) {
            if (std::bit_cast<uint64_t>(h_out[i]) != std::bit_cast<uint64_t>(h_ref[i])) {
                throw std::runtime_error(method + " bit mismatch at index " + std::to_string(i));
            }
        }
    }
    bool pass = max_rel <= 1e-13;
    if (!is_48b && !pass) {
        throw std::runtime_error(
            "poly15 " + method + " (" + input + ") failed with max_hybrid=" + fmt_sci(max_rel)
        );
    }
    add_err_summary(state, max_rel, pass, "Max Hybrid Err", max_pure_rel);
}
NVBENCH_BENCH(bench_poly15)
    .add_string_axis(
        "Input",
        {"Uniform", "RandomOutliers_0.1%", "RandomOutliers_1%", "RandomOutliers_5%"}
    )
    .add_string_axis(
        "Method",
        {
            "Native_FP64_Horner",
            "Native_FP64_PS",
            "uFP64_Horner",
            "uFP64_Horner_DualPipe",
            "TF72_Kouya26_72b",
            "DF64_Opt_48b",
            "CCCL_fp32mp2_mid",
            "CCCL_fp64emu_unp_mid",
            "CCCL_fp64emu_unp_high",
            "BFP64_Horner_58b",
            "BFP64_PS_58b",
            "BFP64_DualPipe",
            "TC_FP64_32lane",
        }
    );

static void bench_stencil27(nvbench::state& state) {
    const auto input = state.get_string("Input");
    const auto method = state.get_string("Method");
    if (input != "Smooth" && method == "TC_FP64_ZStream") {
        state.skip("TC-FP64 uses fixed exponent range");
        return;
    }

    constexpr int NX = 258, NY = 258, NZ = 258;
    constexpr std::size_t total = static_cast<std::size_t>(NX) * NY * NZ;

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    init_stencil_constants(stream);

    const std::vector<double> h_in = make_stencil_input(input, NX, NY, NZ);
    auto d_in = cuda::make_buffer<double>(stream, pool, total, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, total, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), total},
        cuda::std::span<double>{d_in.data(), total}
    );
    cuda::fill_bytes(stream, cuda::std::span<double>{d_out.data(), total}, std::uint8_t{0});
    stream.sync();

    const std::size_t interior = static_cast<std::size_t>(NX - 2) * (NY - 2) * (NZ - 2);
    state.add_element_count(interior * 27, "FP64_FMAs");
    state.add_global_memory_reads<double>(total);
    state.add_global_memory_writes<double>(interior);

    const int gz_blocks = (NZ - 2 + kZChunk - 1) / kZChunk;
    const int gz_blocks_bfp = (NZ - 2 + kZChunkBfp - 1) / kZChunkBfp;
    constexpr int32_t kEx = 2;  // used only by fixed-range TC_FP64_ZStream on Smooth

    auto cfg_nat = cuda::make_config(
        cuda::grid_dims(dim3((NX - 2 + 15) / 16, (NY - 2 + 7) / 8, gz_blocks)),
        cuda::block_dims(dim3(16, 8, 1))
    );

    static std::map<std::string, std::vector<double>> ref_cache;
    auto ref_it = ref_cache.find(input);
    if (ref_it == ref_cache.end()) {
        std::vector<double> ref(total);
        cuda::launch(
            stream, cfg_nat, k_stencil27_native_zstream, d_in.data(), d_out.data(), NX, NY, NZ
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_out.data(), total},
            cuda::std::span<double>{ref.data(), total}
        );
        stream.sync();
        ref_it = ref_cache.emplace(input, std::move(ref)).first;
    }
    const auto& h_ref = ref_it->second;

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64_ZStream") {
            cuda::launch(
                s, cfg_nat, k_stencil27_native_zstream, d_in.data(), d_out.data(), NX, NY, NZ
            );
        } else if (method == "uFP64_ZStream") {
            cuda::launch(
                s, cfg_nat, k_stencil27_ufp64_zstream, d_in.data(), d_out.data(), NX, NY, NZ
            );
        } else if (method == "uFP64_ZStream_DualPipe") {
            auto cfg_dual = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 31) / 32, (NY - 2 + 7) / 8, gz_blocks)),
                cuda::block_dims(dim3(32, 8, 1))
            );
            cuda::launch(
                s, cfg_dual, k_stencil27_ufp64_dual, d_in.data(), d_out.data(), NX, NY, NZ
            );
        } else if (method == "BFP64_ZStream_58b") {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 7) / 8, gz_blocks_bfp)),
                cuda::block_dims<256>()
            );
            cuda::launch(s, cfg, k_stencil27_bfp64_zstream, d_in.data(), d_out.data(), NX, NY, NZ);
        } else if (method == "BFP64_DualPipe") {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 9) / 10, gz_blocks)),
                cuda::block_dims<320>()
            );
            cuda::launch(s, cfg, k_stencil27_dualpipe, d_in.data(), d_out.data(), NX, NY, NZ);
        } else if (method == "TC_FP64_ZStream") {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3((NX - 2 + 31) / 32, (NY - 2 + 3) / 4, gz_blocks)),
                cuda::block_dims<128>()
            );
            cuda::launch(
                s, cfg, k_stencil27_tc_zstream, d_in.data(), d_out.data(), NX, NY, NZ, kEx
            );
        } else if (method == "CCCL_fp64emu_unp_mid") {
            cuda::launch(
                s, cfg_nat, k_stencil27_cccl_fpemu_unp, d_in.data(), d_out.data(), NX, NY, NZ
            );
        } else {
            throw std::runtime_error("unknown stencil27 Method " + method);
        }
    });

    std::vector<double> h_out(total);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), total},
        cuda::std::span<double>{h_out.data(), total}
    );
    stream.sync();

    bool check_exact = (method == "uFP64_ZStream" || method == "uFP64_ZStream_DualPipe");
    double max_rel = 0.0;
    for (int z = 1; z < NZ - 1; ++z) {
        for (int y = 1; y < NY - 1; ++y) {
            std::size_t row = (static_cast<std::size_t>(z) * NY + y) * NX;
            for (int x = 1; x < NX - 1; ++x) {
                double g = h_out[row + x];
                double r = h_ref[row + x];
                if (check_exact && std::bit_cast<uint64_t>(g) != std::bit_cast<uint64_t>(r)) {
                    throw std::runtime_error(
                        "stencil27 " + method + " bit mismatch at (" + std::to_string(x) + "," +
                        std::to_string(y) + "," + std::to_string(z) + ")"
                    );
                }
                if (!std::isfinite(g)) {
                    max_rel = INFINITY;
                    break;
                }
                max_rel = std::max(max_rel, std::fabs(g - r) / std::max(std::fabs(r), 1.0));
            }
        }
    }
    bool pass = max_rel <= 1e-13;
    if (!pass) {
        throw std::runtime_error(
            "stencil27 " + method + " (" + input + ") failed with max_rel=" + fmt_sci(max_rel)
        );
    }
    add_err_summary(state, max_rel, pass);
}
NVBENCH_BENCH(bench_stencil27)
    .add_string_axis(
        "Input",
        {"Smooth", "RandomOutliers_0.1%", "RandomOutliers_1%", "RandomOutliers_5%"}
    )
    .add_string_axis(
        "Method",
        {
            "Native_FP64_ZStream",
            "uFP64_ZStream",
            "uFP64_ZStream_DualPipe",
            "CCCL_fp64emu_unp_mid",
            "BFP64_ZStream_58b",
            "BFP64_DualPipe",
            "TC_FP64_ZStream",
        }
    );

static void bench_nbody(nvbench::state& state) {
    const auto input = state.get_string("Input");
    const auto method = state.get_string("Method");
    constexpr int N = 16384;
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::vector<BodyD> h_bodies = make_nbody_input(input, N);
    auto d_bodies = cuda::make_buffer<BodyD>(stream, pool, N, cuda::no_init);
    auto d_acc = cuda::make_buffer<double>(stream, pool, N * 3, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const BodyD>{h_bodies.data(), N},
        cuda::std::span<BodyD>{d_bodies.data(), N}
    );
    stream.sync();

    struct NBodyRef {
        std::vector<double> native;
        std::vector<double> ld_sample;
        std::vector<double> abs_sample;
    };
    static std::map<std::string, NBodyRef> ref_cache;
    auto ref_it = ref_cache.find(input);
    if (ref_it == ref_cache.end()) {
        NBodyRef ref;
        ref.native.resize(N * 3);
        cuda::launch(
            stream, cuda::distribute<128>(N), k_nbody_native_tiled, d_bodies.data(), d_acc.data(), N
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_acc.data(), N * 3},
            cuda::std::span<double>{ref.native.data(), N * 3}
        );
        stream.sync();

        // Check every 32nd body in long double (512 bodies, including outlier indices 640, 1920,
        // ...).
        constexpr int kStride = 32;
        ref.ld_sample.resize((N / kStride) * 3);
        ref.abs_sample.resize((N / kStride) * 3);
        for (int s = 0; s < N / kStride; ++s) {
            int i = s * kStride;
            long double ax = 0.0L, ay = 0.0L, az = 0.0L;
            long double sax = 0.0L, say = 0.0L, saz = 0.0L;
            for (int k = 0; k < N; ++k) {
                long double dx = static_cast<long double>(h_bodies[k].x) -
                                 static_cast<long double>(h_bodies[i].x);
                long double dy = static_cast<long double>(h_bodies[k].y) -
                                 static_cast<long double>(h_bodies[i].y);
                long double dz = static_cast<long double>(h_bodies[k].z) -
                                 static_cast<long double>(h_bodies[i].z);
                long double r2 = dx * dx + dy * dy + dz * dz + 0.01L;
                long double inv_r = 1.0L / std::sqrt(r2);
                long double sc = inv_r * inv_r * inv_r * static_cast<long double>(h_bodies[k].m);
                ax += dx * sc;
                ay += dy * sc;
                az += dz * sc;
                sax += std::fabs(dx * sc);
                say += std::fabs(dy * sc);
                saz += std::fabs(dz * sc);
            }
            ref.ld_sample[s * 3 + 0] = static_cast<double>(ax);
            ref.ld_sample[s * 3 + 1] = static_cast<double>(ay);
            ref.ld_sample[s * 3 + 2] = static_cast<double>(az);
            ref.abs_sample[s * 3 + 0] = static_cast<double>(sax);
            ref.abs_sample[s * 3 + 1] = static_cast<double>(say);
            ref.abs_sample[s * 3 + 2] = static_cast<double>(saz);
        }
        ref_it = ref_cache.emplace(input, std::move(ref)).first;
    }
    const auto& ref = ref_it->second;

    state.add_element_count(static_cast<std::size_t>(N) * N, "Interactions");

    auto d_acc_span = cuda::std::span<double>{d_acc.data(), static_cast<std::size_t>(N) * 3};
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64_Tiled") {
            cuda::launch(
                s, cuda::distribute<128>(N), k_nbody_native_tiled, d_bodies.data(), d_acc.data(), N
            );
        } else if (method == "Native_FP64_Cubic") {
            cuda::fill_bytes(s, d_acc_span, std::uint8_t{0});
            auto cfg = cuda::make_config(
                cuda::grid_dims(
                    dim3((N + kNBodyBfpThreads - 1) / kNBodyBfpThreads, kNBodyBfpSplitK, 1)
                ),
                cuda::block_dims<kNBodyBfpThreads>()
            );
            cuda::launch(s, cfg, k_nbody_native_cubic, d_bodies.data(), d_acc.data(), N);
        } else if (method == "uFP64_SplitK") {
            cuda::fill_bytes(s, d_acc_span, std::uint8_t{0});
            auto cfg = cuda::make_config(
                cuda::grid_dims(
                    dim3((N + kNBodyBfpThreads - 1) / kNBodyBfpThreads, kNBodyBfpSplitK, 1)
                ),
                cuda::block_dims<kNBodyBfpThreads>()
            );
            cuda::launch(s, cfg, k_nbody_ufp64_tiled, d_bodies.data(), d_acc.data(), N);
        } else if (method == "DF64_Opt_48b_Tiled") {
            cuda::launch(
                s, cuda::distribute<128>(N), k_nbody_df64_tiled, d_bodies.data(), d_acc.data(), N
            );
        } else if (method == "BFP64_Cubic_58b") {
            cuda::fill_bytes(s, d_acc_span, std::uint8_t{0});
            auto cfg = cuda::make_config(
                cuda::grid_dims(
                    dim3((N + kNBodyBfpThreads - 1) / kNBodyBfpThreads, kNBodyBfpSplitK, 1)
                ),
                cuda::block_dims<kNBodyBfpThreads>()
            );
            cuda::launch(s, cfg, k_nbody_bfp64_cubic, d_bodies.data(), d_acc.data(), N);
        } else if (method == "BFP64_DualPipe") {
            cuda::fill_bytes(s, d_acc_span, std::uint8_t{0});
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
        } else {
            throw std::runtime_error("unknown nbody Method " + method);
        }
    });

    std::vector<double> h_acc(N * 3);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_acc.data(), N * 3},
        cuda::std::span<double>{h_acc.data(), N * 3}
    );
    stream.sync();

    const double eps64 = std::ldexp(1.0, -53);
    double max_bw = 0.0;
    constexpr int kStride = 32;
    for (int s = 0; s < N / kStride; ++s) {
        int i = s * kStride;
        for (int c = 0; c < 3; ++c) {
            double g = h_acc[i * 3 + c];
            double r = ref.ld_sample[s * 3 + c];
            double sc = ref.abs_sample[s * 3 + c];
            if (!std::isfinite(g)) {
                max_bw = INFINITY;
                break;
            }
            if (sc > 0.0) max_bw = std::max(max_bw, (std::fabs(g - r) / sc) / eps64);
        }
    }
    bool is_48b = (method == "DF64_Opt_48b_Tiled" || method == "CCCL_fp32mp2_mid");
    double max_full_rel = compute_max_hybrid_err(h_acc, ref.native);
    double max_pure_rel = compute_max_pure_rel_err(h_acc, ref.native);
    // At N = 16384, sequential summation with libdevice rsqrt can reach ~sqrt(N) = 128 eps64
    // (Native_FP64_Tiled measures 95.1 eps64).
    bool pass = (max_bw <= 128.0) && (is_48b || max_full_rel <= 1e-11);
    if (!is_48b && !pass) {
        throw std::runtime_error(
            "nbody " + method + " (" + input + ") failed with max_bw=" + fmt_sci(max_bw) +
            " eps64, max_hybrid=" + fmt_sci(max_full_rel)
        );
    }
    add_err_summary(state, max_bw, pass, "Max Bw (eps64)", max_pure_rel);
}
NVBENCH_BENCH(bench_nbody)
    .add_string_axis(
        "Input",
        {"Uniform", "RandomOutliers_0.1%", "RandomOutliers_1%", "RandomOutliers_5%"}
    )
    .add_string_axis(
        "Method",
        {
            "Native_FP64_Tiled",
            "Native_FP64_Cubic",
            "uFP64_SplitK",
            "DF64_Opt_48b_Tiled",
            "CCCL_fp32mp2_mid",
            "CCCL_fp64emu_unp_mid",
            "BFP64_Cubic_58b",
            "BFP64_DualPipe",
        }
    );

static void bench_fir64(nvbench::state& state) {
    const auto input = state.get_string("Input");
    const auto method = state.get_string("Method");
    if (input != "Smooth" &&
        (method == "TC_FP64_MMA_S8" || method == "Ozaki2_CRT_S8" || method == "DualPipe_TC_Nat")) {
        state.skip("fixed exponent range");
        return;
    }

    constexpr int N = 1 << 24;
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    init_fir_constants(stream);

    const std::vector<double> h_in = make_fir_input(input, N);
    auto d_in = cuda::make_buffer<double>(stream, pool, N + 64, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), N + 64},
        cuda::std::span<double>{d_in.data(), N + 64}
    );
    stream.sync();

    static std::map<std::string, std::vector<double>> ref_cache;
    auto ref_it = ref_cache.find(input);
    if (ref_it == ref_cache.end()) {
        std::vector<double> ref(N);
        cuda::launch(
            stream, cuda::distribute<256>(N), k_fir64_native, d_in.data(), d_out.data(), N
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_out.data(), N},
            cuda::std::span<double>{ref.data(), N}
        );
        stream.sync();
        ref_it = ref_cache.emplace(input, std::move(ref)).first;
    }
    const auto& h_ref = ref_it->second;

    state.add_element_count(static_cast<std::size_t>(N) * 64, "FP64_FMAs");
    state.add_global_memory_reads<double>(N + 64);
    state.add_global_memory_writes<double>(N);

    constexpr int32_t kEx = 0;  // used only by fixed-range TC/Ozaki2 on Smooth

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(s, cuda::distribute<256>(N), k_fir64_native, d_in.data(), d_out.data(), N);
        } else if (method == "uFP64") {
            cuda::launch(s, cuda::distribute<256>(N), k_fir64_ufp64, d_in.data(), d_out.data(), N);
        } else if (method == "uFP64_DualPipe") {
            cuda::launch(
                s, cuda::distribute<256>(N), k_fir64_ufp64_dual, d_in.data(), d_out.data(), N
            );
        } else if (method == "TF72_Kouya26_72b") {
            cuda::launch(s, cuda::distribute<256>(N), k_fir64_tf72, d_in.data(), d_out.data(), N);
        } else if (method == "BFP64_58b") {
            auto cfg =
                cuda::make_config(cuda::grid_dims((N + 1023) / 1024), cuda::block_dims<256>());
            cuda::launch(s, cfg, k_fir64_bfp64, d_in.data(), d_out.data(), N);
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
        } else {
            throw std::runtime_error("unknown fir64 Method " + method);
        }
    });

    std::vector<double> h_out(N);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), N},
        cuda::std::span<double>{h_out.data(), N}
    );
    stream.sync();

    double max_rel = compute_max_hybrid_err(h_out, h_ref);
    double max_pure_rel = compute_max_pure_rel_err(h_out, h_ref);
    if (method == "uFP64" || method == "uFP64_DualPipe") {
        for (int i = 0; i < N; ++i) {
            if (std::bit_cast<uint64_t>(h_out[i]) != std::bit_cast<uint64_t>(h_ref[i])) {
                throw std::runtime_error(
                    "fir64 " + method + " bit mismatch at index " + std::to_string(i)
                );
            }
        }
    }
    bool pass = max_rel <= 1e-13;
    if (!pass) {
        throw std::runtime_error(
            "fir64 " + method + " (" + input + ") failed with max_hybrid=" + fmt_sci(max_rel)
        );
    }
    add_err_summary(state, max_rel, pass, "Max Hybrid Err", max_pure_rel);
}
NVBENCH_BENCH(bench_fir64)
    .add_string_axis(
        "Input",
        {"Smooth", "RandomOutliers_0.1%", "RandomOutliers_1%", "RandomOutliers_5%"}
    )
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "uFP64",
            "uFP64_DualPipe",
            "TF72_Kouya26_72b",
            "CCCL_fp64emu_unp_mid",
            "BFP64_58b",
            "TC_FP64_MMA_S8",
            "Ozaki2_CRT_S8",
            "DualPipe_TC_Nat",
        }
    );
