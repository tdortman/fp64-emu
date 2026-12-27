#include <fp64_emu/dual_pipe.cuh>
#include "stiff_ode_kernels.cuh"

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

using namespace fp64_emu;
using namespace fp64_emu::policies;
using namespace fp64_emu::stiff_ode;

namespace {

constexpr int kBlockSize = 32;

const std::vector<StiffCellParams>& get_params(int n_cells) {
    static std::map<int, std::vector<StiffCellParams>> cache;
    auto it = cache.find(n_cells);
    if (it != cache.end()) return it->second;
    std::vector<StiffCellParams> params(n_cells);
    params[0] = {1.0, 1.0, 1.0};
    std::mt19937_64 rng(20270402);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(0.85, 1.15);
    for (int i = 1; i < n_cells; ++i) {
        params[i] = {dist(rng), dist(rng), dist(rng)};
    }
    return cache.emplace(n_cells, std::move(params)).first->second;
}

void add_text(nvbench::state& state, const char* tag, const char* name, const std::string& val) {
    auto& summary = state.add_summary(tag);
    summary.set_string("name", name);
    summary.set_string("value", val);
}

std::string fmt(const char* spec, double v) {
    char buf[64];
    std::snprintf(buf, sizeof(buf), spec, v);
    return buf;
}

using Kernel = void (*)(const StiffCellParams*, StiffCellResult*, int);

template <typename Problem>
Kernel select_kernel(const std::string& method) {
    using cuda::fp64emu_high;
    using cuda::fp64emu_unpacked_high;
    using cuda::fp64emu_unpacked_mid;
    if (method == "Native_FP64") return k_stiff_ode<Native, Problem, kBlockSize>;
    if (method == "uFP64") return k_stiff_ode<Unpacked<ufp64>, Problem, kBlockSize>;
    if (method == "uFP64_native") return k_stiff_ode<Unpacked<ufp64_native>, Problem, kBlockSize>;
    if (method == "SoftFloat") return k_stiff_ode<SoftFloat, Problem, kBlockSize>;
    if (method == "SoftFloat_Inline") return k_stiff_ode<SoftFloatInline, Problem, kBlockSize>;
    if (method == "uFP64_fast") return k_stiff_ode<Unpacked<ufp64_fast>, Problem, kBlockSize>;
    if (method == "DF64_48b") return k_stiff_ode<FloatFloat, Problem, kBlockSize>;
    if (method == "CCCL_fp32mp2_mid") return k_stiff_ode<CcclFloatFloat, Problem, kBlockSize>;
    if (method == "CCCL_fp64emu_high") {
        return k_stiff_ode<CcclEmu<fp64emu_high, false>, Problem, kBlockSize>;
    }
    if (method == "CCCL_fp64emu_unp_mid") {
        return k_stiff_ode<CcclEmu<fp64emu_unpacked_mid, false>, Problem, kBlockSize>;
    }
    if (method == "CCCL_fp64emu_unp_high") {
        return k_stiff_ode<CcclEmu<fp64emu_unpacked_high, false>, Problem, kBlockSize>;
    }
    throw std::runtime_error("unknown method " + method);
}

bool cell_bit_exact(const StiffCellResult& a, const StiffCellResult& b, int dim) {
    if (a.acc != b.acc || a.rej != b.rej || a.status != b.status) return false;
    for (int i = 0; i < dim; ++i) {
        if (std::bit_cast<uint64_t>(a.y[i]) != std::bit_cast<uint64_t>(b.y[i])) return false;
    }
    return true;
}

void bench_stiff_ode(nvbench::state& state) {
    const auto problem = state.get_string("Problem");
    const auto method = state.get_string("Method");
    const auto n_cells = static_cast<int>(state.get_int64("Cells"));
    const bool is_e5 = (problem == "E5");
    if (!is_e5 && problem != "Robertson") {
        throw std::runtime_error("unknown Problem " + problem);
    }
    const int dim = is_e5 ? E5Problem::kDim : RobertsonProblem::kDim;

    const bool is_dual = (method == "uFP64_DualPipe");
    Kernel kernel = is_dual ? nullptr
                            : (is_e5 ? select_kernel<E5Problem>(method)
                                     : select_kernel<RobertsonProblem>(method));
    Kernel ref_kernel = is_e5 ? k_stiff_ode<Native, E5Problem, kBlockSize>
                              : k_stiff_ode<Native, RobertsonProblem, kBlockSize>;
    set_max_smem_carveout(ref_kernel);
    if (is_dual) {
        if (is_e5) {
            set_max_smem_carveout(k_stiff_ode_range<Native, E5Problem, kBlockSize, true>);
            set_max_smem_carveout(k_stiff_ode_range<Unpacked<ufp64>, E5Problem, kBlockSize, false>);
            set_max_smem_carveout(k_stiff_ode_range<Unpacked<ufp64>, E5Problem, kBlockSize, true>);
        } else {
            set_max_smem_carveout(k_stiff_ode_ws<Native, RobertsonProblem, kBlockSize>);
            set_max_smem_carveout(k_stiff_ode_ws<Unpacked<ufp64>, RobertsonProblem, kBlockSize>);
        }
    } else {
        set_max_smem_carveout(kernel);
    }

    const auto& h_params = get_params(n_cells);
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_params = cuda::make_buffer<StiffCellParams>(stream, pool, n_cells, cuda::no_init);
    auto d_out = cuda::make_buffer<StiffCellResult>(stream, pool, n_cells, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const StiffCellParams>{h_params},
        cuda::std::span<StiffCellParams>{d_params.data(), static_cast<std::size_t>(n_cells)}
    );
    stream.sync();

    static std::map<std::pair<std::string, int>, std::vector<StiffCellResult>> ref_cache;
    const auto ref_key = std::make_pair(problem, n_cells);
    auto ref_it = ref_cache.find(ref_key);
    if (ref_it == ref_cache.end()) {
        std::vector<StiffCellResult> ref(n_cells);
        const int ref_blocks = is_e5 ? stiff_ode_grid_blocks<E5Problem, kBlockSize>(n_cells)
                                     : stiff_ode_grid_blocks<RobertsonProblem, kBlockSize>(n_cells);
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims(ref_blocks), cuda::block_dims<kBlockSize>()),
            ref_kernel,
            d_params.data(),
            d_out.data(),
            n_cells
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const StiffCellResult>{d_out.data(), static_cast<std::size_t>(n_cells)},
            cuda::std::span<StiffCellResult>{ref.data(), static_cast<std::size_t>(n_cells)}
        );
        stream.sync();
        if (is_e5) {
            if (ref[0].status != 0) {
                throw std::runtime_error("Native_FP64 E5 cell 0 did not converge");
            }
        } else {
            double rel_y1 = std::fabs(ref[0].y[0] - 2.0833195e-8) / 2.0833195e-8;
            double mass_err = std::fabs((ref[0].y[0] + ref[0].y[1] + ref[0].y[2]) - 1.0);
            if (ref[0].status != 0 || !(rel_y1 < 1e-4) || !(mass_err < 1e-12)) {
                throw std::runtime_error(
                    "Native_FP64 Robertson cell 0 failed verification: y1=" +
                    fmt("%.8e", ref[0].y[0]) + ", mass_err=" + fmt("%.2e", mass_err)
                );
            }
        }
        ref_it = ref_cache.emplace(ref_key, std::move(ref)).first;
    }
    const auto& h_ref = ref_it->second;

    dual_pipe::runner runner(dev);
    if (is_dual) {
        if (is_e5) {
            set_max_smem_carveout(k_stiff_ode_range<Native, E5Problem, kBlockSize, true>);
            set_max_smem_carveout(k_stiff_ode_range<Unpacked<ufp64>, E5Problem, kBlockSize, false>);
            set_max_smem_carveout(k_stiff_ode_range<Unpacked<ufp64>, E5Problem, kBlockSize, true>);
        } else {
            set_max_smem_carveout(k_stiff_ode_dual_ws<RobertsonProblem, 1, 2>);
        }
    }

    cuda::fill_bytes(
        stream, cuda::std::span<StiffCellResult>{d_out.data(), static_cast<std::size_t>(n_cells)}, 0
    );
    stream.sync();

    state.add_element_count(n_cells, "Cells");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (is_dual) {
            auto run_fused = [&](auto k_dual) {
                constexpr int kNatWarps = 1;
                constexpr int kEmuWarps = 2;
                constexpr int kDualBlock = (kNatWarps + kEmuWarps) * 32;
                const int sms = runner.multiprocessor_count();
                const int max_bps = runner.max_blocks_per_sm(k_dual, kDualBlock);
                const int total_warps = (n_cells + 31) / 32;
                const int max_grid = std::max(1, total_warps / (kNatWarps + kEmuWarps));
                const int blocks = std::min(max_grid, sms * std::max(1, max_bps));
                runner.launch_fused(s, [&](cuda::stream_ref main_s, int* ctr) {
                    cuda::launch(
                        main_s,
                        cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kDualBlock>()),
                        k_dual,
                        d_params.data(),
                        d_out.data(),
                        n_cells,
                        ctr
                    );
                });
            };
            const int total_warps = (n_cells + 31) / 32;
            const int sms = runner.multiprocessor_count();
            if (!runner.should_use_dual_pipe(total_warps, 4)) {
                // Latency-bound grid (<= 4 warps/SM, e.g. 16,384 cells on 170 SMs): a single
                // uFP64 warp exceeds the entire native wave, so native FP64 is strictly optimal.
                const int grid_blocks =
                    is_e5 ? stiff_ode_grid_blocks<E5Problem, kBlockSize>(n_cells)
                          : stiff_ode_grid_blocks<RobertsonProblem, kBlockSize>(n_cells);
                cuda::launch(
                    s,
                    cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>()),
                    ref_kernel,
                    d_params.data(),
                    d_out.data(),
                    n_cells
                );
            } else if (is_e5) {
                // High-warp E5 grid: wave-aligned static split gives uFP64 an exact multiple of
                // 4 warps/SM (1 warp/SMSP, e.g. 680 warps = 1 wave at REG:210 on 170-SM RTX 5090)
                // and native FP64 6 blocks/SM (2 rounds, 82 KB SMEM), avoiding second-wave tails.
                auto k_nat = k_stiff_ode_range<Native, E5Problem, kBlockSize, true>;
                auto k_emu_single =
                    k_stiff_ode_range<Unpacked<ufp64>, E5Problem, kBlockSize, false>;
                auto k_emu_stride = k_stiff_ode_range<Unpacked<ufp64>, E5Problem, kBlockSize, true>;
                const int nat_bps = 6;
                const int wave_warps = sms * 4;
                const int target_emu_warps = (total_warps * 42) / 100;
                const int emu_warps =
                    std::max(wave_warps, (target_emu_warps / wave_warps) * wave_warps);
                const int emu_cells = std::min(n_cells, emu_warps * kBlockSize);
                const int nat_cells = n_cells - emu_cells;
                const int nat_warps = (nat_cells + kBlockSize - 1) / kBlockSize;
                const int nat_blocks = std::min(std::max(1, nat_warps), sms * nat_bps);
                const bool emu_single_wave = (emu_warps <= wave_warps);
                const int emu_bps = emu_single_wave
                                        ? 4
                                        : runner.co_resident_blocks(
                                              k_nat, kBlockSize, nat_bps, k_emu_stride, kBlockSize
                                          );
                const int emu_blocks =
                    emu_single_wave ? emu_warps : std::min(emu_warps, sms * emu_bps);
                runner.launch_split(
                    s,
                    [&](cuda::stream_ref main_s) {
                        cuda::launch(
                            main_s,
                            cuda::make_config(
                                cuda::grid_dims(nat_blocks), cuda::block_dims<kBlockSize>()
                            ),
                            k_nat,
                            d_params.data(),
                            d_out.data(),
                            0,
                            nat_cells
                        );
                    },
                    [&](cuda::stream_ref aux) {
                        if (emu_single_wave) {
                            cuda::launch(
                                aux,
                                cuda::make_config(
                                    cuda::grid_dims(emu_blocks), cuda::block_dims<kBlockSize>()
                                ),
                                k_emu_single,
                                d_params.data(),
                                d_out.data(),
                                nat_cells,
                                n_cells
                            );
                        } else {
                            cuda::launch(
                                aux,
                                cuda::make_config(
                                    cuda::grid_dims(emu_blocks), cuda::block_dims<kBlockSize>()
                                ),
                                k_emu_stride,
                                d_params.data(),
                                d_out.data(),
                                nat_cells,
                                n_cells
                            );
                        }
                    }
                );
            } else {
                run_fused(k_stiff_ode_dual_ws<RobertsonProblem, 1, 2>);
            }
        } else {
            const int grid_blocks =
                is_e5 ? stiff_ode_grid_blocks<E5Problem, kBlockSize>(n_cells)
                      : stiff_ode_grid_blocks<RobertsonProblem, kBlockSize>(n_cells);
            cuda::launch(
                s,
                cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>()),
                kernel,
                d_params.data(),
                d_out.data(),
                n_cells
            );
        }
    });

    std::vector<StiffCellResult> h_out(n_cells);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const StiffCellResult>{d_out.data(), static_cast<std::size_t>(n_cells)},
        cuda::std::span<StiffCellResult>{h_out.data(), static_cast<std::size_t>(n_cells)}
    );
    stream.sync();

    const bool dual_falls_back_to_native =
        is_dual && !runner.should_use_dual_pipe((n_cells + 31) / 32, 4);
    std::string native_share = "0%";
    if (method == "Native_FP64") {
        native_share = "100%";
    } else if (method == "uFP64_native") {
        native_share = "fallback";
    } else if (is_dual) {
        if (dual_falls_back_to_native) {
            native_share = "100% (native-only)";
        } else if (is_e5) {
            const int total_warps = (n_cells + 31) / 32;
            const int wave_warps = runner.multiprocessor_count() * 4;
            const int target_emu_warps = (total_warps * 42) / 100;
            const int emu_warps =
                std::max(wave_warps, (target_emu_warps / wave_warps) * wave_warps);
            const int emu_cells = std::min(n_cells, emu_warps * kBlockSize);
            const int nat_cells = n_cells - emu_cells;
            native_share = fmt("%.1f%%", 100.0 * static_cast<double>(nat_cells) / n_cells);
        } else {
            native_share = "33.3% (1:2 warp split)";
        }
    }

    int ok_count = 0;
    int exact_count = 0;
    double sum_steps = 0.0;
    double max_rel = 0.0;
    double max_tol_err = 0.0;
    const double prob_rtol = is_e5 ? E5Problem::kRtol : RobertsonProblem::kRtol;
    for (int i = 0; i < n_cells; ++i) {
        sum_steps += static_cast<double>(h_out[i].acc + h_out[i].rej);
        if (cell_bit_exact(h_out[i], h_ref[i], dim)) ++exact_count;
        if (h_out[i].status == 0) {
            ++ok_count;
            for (int d = 0; d < dim; ++d) {
                const double abs_err = std::fabs(h_out[i].y[d] - h_ref[i].y[d]);
                const double prob_atol = is_e5 ? E5Problem::atol(d) : RobertsonProblem::atol(d);
                double denom = std::max(std::fabs(h_ref[i].y[d]), 1e-30);
                double rel = abs_err / denom;
                double tol_err = abs_err / (prob_atol + prob_rtol * std::fabs(h_ref[i].y[d]));
                if (!std::isfinite(h_out[i].y[d])) {
                    rel = INFINITY;
                    tol_err = INFINITY;
                }
                max_rel = std::max(max_rel, rel);
                max_tol_err = std::max(max_tol_err, tol_err);
            }
        }
    }
    const bool bit_exact = (exact_count == n_cells);
    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_native" ||
         method == "uFP64_DualPipe" || method == "SoftFloat" || method == "SoftFloat_Inline") &&
        (ok_count != n_cells || !bit_exact)) {
        throw std::runtime_error(
            problem + " " + method + " failed strict check: ok=" + std::to_string(ok_count) + "/" +
            std::to_string(n_cells) + ", exact=" + std::to_string(exact_count)
        );
    }

    add_text(
        state,
        "stiff/converged",
        "Converged",
        std::to_string(ok_count) + "/" + std::to_string(n_cells)
    );
    add_text(
        state,
        "stiff/mean_steps",
        "Mean Steps",
        fmt("%.1f", sum_steps / static_cast<double>(n_cells))
    );
    add_text(state, "stiff/max_rel", "Max Rel Err", ok_count > 0 ? fmt("%.2e", max_rel) : "N/A");
    add_text(
        state, "stiff/tol_err", "Max Tol Err", ok_count > 0 ? fmt("%.2e", max_tol_err) : "N/A"
    );
    add_text(state, "stiff/bit_exact", "Bit-Exact", bit_exact ? "yes" : "no");
    add_text(state, "stiff/native_share", "Native Share", native_share);
}

}  // namespace

NVBENCH_BENCH(bench_stiff_ode)
    .add_string_axis("Problem", {"E5", "Robertson"})
    .add_int64_axis("Cells", {16384, 65536})
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "uFP64",
            "uFP64_native",
            "uFP64_DualPipe",
            "SoftFloat",
            "SoftFloat_Inline",
            "uFP64_fast",
            "DF64_48b",
            "CCCL_fp32mp2_mid",
            "CCCL_fp64emu_high",
            "CCCL_fp64emu_unp_mid",
            "CCCL_fp64emu_unp_high",
        }
    );
