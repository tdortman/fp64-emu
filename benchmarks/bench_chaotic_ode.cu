#include <fp64_emu/dual_pipe.cuh>
#include "chaotic_ode_kernels.cuh"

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
#include <stdexcept>
#include <string>
#include <vector>

using namespace fp64_emu;
using namespace fp64_emu::policies;
using namespace fp64_emu::chaotic_ode;

namespace {

constexpr int kGrid = 128;
constexpr int kTraj = kGrid * kGrid;
constexpr int kSteps = 35000;
constexpr int kBlockSize = 128;

const std::vector<ThreeBodyInit>& get_inits() {
    static std::vector<ThreeBodyInit> inits;
    if (!inits.empty()) return inits;
    inits.resize(kTraj);
    for (int iy = 0; iy < kGrid; ++iy) {
        double dy = -0.15 + 0.30 * (static_cast<double>(iy) / static_cast<double>(kGrid - 1));
        for (int ix = 0; ix < kGrid; ++ix) {
            double dx = -0.15 + 0.30 * (static_cast<double>(ix) / static_cast<double>(kGrid - 1));
            inits[static_cast<std::size_t>(iy) * kGrid + ix] = {dx, dy};
        }
    }
    return inits;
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

bool traj_bit_exact(const ThreeBodyResult& a, const ThreeBodyResult& b) {
    if (a.escapee != b.escapee) return false;
    if (std::bit_cast<uint64_t>(a.energy0) != std::bit_cast<uint64_t>(b.energy0)) return false;
    if (std::bit_cast<uint64_t>(a.energy_end) != std::bit_cast<uint64_t>(b.energy_end)) {
        return false;
    }
    for (int i = 0; i < 6; ++i) {
        if (std::bit_cast<uint64_t>(a.q[i]) != std::bit_cast<uint64_t>(b.q[i])) return false;
        if (std::bit_cast<uint64_t>(a.v[i]) != std::bit_cast<uint64_t>(b.v[i])) return false;
    }
    return true;
}

using Kernel = void (*)(const ThreeBodyInit*, ThreeBodyResult*, int, int);

Kernel select_kernel(const std::string& method) {
    using cuda::fp64emu_high;
    using cuda::fp64emu_unpacked_high;
    using cuda::fp64emu_unpacked_mid;
    if (method == "Native_FP64") return k_threebody_yoshida4<Native>;
    if (method == "uFP64") return k_threebody_yoshida4<Unpacked<ufp64>>;
    if (method == "uFP64_native") return k_threebody_yoshida4<Unpacked<ufp64_native>>;
    if (method == "SoftFloat") return k_threebody_yoshida4<SoftFloat>;
    if (method == "SoftFloat_Inline") return k_threebody_yoshida4<SoftFloatInline>;
    if (method == "uFP64_fast") return k_threebody_yoshida4<Unpacked<ufp64_fast>>;
    if (method == "DF64_48b") return k_threebody_yoshida4<FloatFloat>;
    if (method == "CCCL_fp32mp2_mid") return k_threebody_yoshida4<CcclFloatFloat>;
    if (method == "CCCL_fp64emu_high") return k_threebody_yoshida4<CcclEmu<fp64emu_high, false>>;
    if (method == "CCCL_fp64emu_unp_mid") {
        return k_threebody_yoshida4<CcclEmu<fp64emu_unpacked_mid, false>>;
    }
    if (method == "CCCL_fp64emu_unp_high") {
        return k_threebody_yoshida4<CcclEmu<fp64emu_unpacked_high, false>>;
    }
    throw std::runtime_error("unknown method " + method);
}

void bench_chaotic_ode(nvbench::state& state) {
    const auto method = state.get_string("Method");
    const bool is_dual = (method == "uFP64_DualPipe");
    Kernel kernel = is_dual ? nullptr : select_kernel(method);

    const auto& h_inits = get_inits();
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_inits = cuda::make_buffer<ThreeBodyInit>(stream, pool, kTraj, cuda::no_init);
    auto d_out = cuda::make_buffer<ThreeBodyResult>(stream, pool, kTraj, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ThreeBodyInit>{h_inits},
        cuda::std::span<ThreeBodyInit>{d_inits.data(), kTraj}
    );
    stream.sync();

    static std::vector<ThreeBodyResult> h_ref;
    if (h_ref.empty()) {
        h_ref.resize(kTraj);
        const int ref_blocks = yoshida4_grid_blocks(kTraj, kBlockSize);
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims(ref_blocks), cuda::block_dims<kBlockSize>()),
            k_threebody_yoshida4<Native>,
            d_inits.data(),
            d_out.data(),
            kTraj,
            kSteps
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const ThreeBodyResult>{d_out.data(), kTraj},
            cuda::std::span<ThreeBodyResult>{h_ref.data(), kTraj}
        );
        stream.sync();
    }

    dual_pipe::runner runner(dev);

    state.add_element_count(static_cast<std::size_t>(kTraj) * kSteps, "BodySteps");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (is_dual) {
            constexpr int kDualBlock = 32;
            const int sms = runner.multiprocessor_count();
            const int target_nat_tiles = ((kTraj * 40) / 100 + kTrajPerWarp - 1) / kTrajPerWarp;
            // Align native warp-tiles to an exact multiple of SM count to eliminate tail waves
            // (680 = 4*170 = 41.5% on RTX 5090; 630 = 9*70 = 38.5% on RTX 5070 Ti).
            const int nat_tiles = (target_nat_tiles >= sms)
                                      ? std::max(sms, ((target_nat_tiles + sms / 2) / sms) * sms)
                                      : target_nat_tiles;
            const int nat_count = std::min(kTraj, nat_tiles * kTrajPerWarp);
            const int emu_count = kTraj - nat_count;
            const int emu_tiles = (emu_count + kTrajPerWarp - 1) / kTrajPerWarp;
            const int nat_blocks = std::min(nat_tiles, sms * 6);
            const int emu_blocks = emu_tiles;
            runner.launch_split(
                s,
                [&](cuda::stream_ref nat_s) {
                    cuda::launch(
                        nat_s,
                        cuda::make_config(
                            cuda::grid_dims(nat_blocks), cuda::block_dims<kDualBlock>()
                        ),
                        k_threebody_yoshida4_range<Native, true>,
                        d_inits.data(),
                        d_out.data(),
                        0,
                        nat_count,
                        kSteps
                    );
                },
                [&](cuda::stream_ref emu_s) {
                    cuda::launch(
                        emu_s,
                        cuda::make_config(
                            cuda::grid_dims(emu_blocks), cuda::block_dims<kDualBlock>()
                        ),
                        k_threebody_yoshida4_range<Unpacked<ufp64>, false>,
                        d_inits.data(),
                        d_out.data(),
                        nat_count,
                        emu_count,
                        kSteps
                    );
                }
            );
        } else {
            const int grid_blocks = yoshida4_grid_blocks(kTraj, kBlockSize);
            cuda::launch(
                s,
                cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>()),
                kernel,
                d_inits.data(),
                d_out.data(),
                kTraj,
                kSteps
            );
        }
    });

    std::vector<ThreeBodyResult> h_out(kTraj);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ThreeBodyResult>{d_out.data(), kTraj},
        cuda::std::span<ThreeBodyResult>{h_out.data(), kTraj}
    );
    stream.sync();

    int flipped = 0;
    int diverged = 0;
    int exact = 0;
    double max_pos_err = 0.0;
    double max_de = 0.0;
    for (int i = 0; i < kTraj; ++i) {
        if (h_out[i].escapee != h_ref[i].escapee) ++flipped;
        if (traj_bit_exact(h_out[i], h_ref[i])) ++exact;
        double pos_err = 0.0;
        for (int j = 0; j < 6; ++j) {
            double d = std::fabs(h_out[i].q[j] - h_ref[i].q[j]);
            if (!std::isfinite(h_out[i].q[j])) d = INFINITY;
            pos_err = std::max(pos_err, d);
        }
        max_pos_err = std::max(max_pos_err, pos_err);
        if (pos_err > 0.1) ++diverged;
        double de = std::fabs(h_out[i].energy_end - h_out[i].energy0) / std::fabs(h_out[i].energy0);
        if (!std::isfinite(de)) de = INFINITY;
        max_de = std::max(max_de, de);
    }
    const bool bit_exact = (exact == kTraj);
    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_native" ||
         method == "uFP64_DualPipe" || method == "SoftFloat" || method == "SoftFloat_Inline") &&
        (flipped != 0 || !bit_exact || !(max_de < 1e-3))) {
        throw std::runtime_error(
            "chaotic_ode " + method + " failed strict check: flipped=" + std::to_string(flipped) +
            ", exact=" + std::to_string(exact) + ", max_de=" + fmt("%.3e", max_de)
        );
    }

    char flip_buf[64];
    std::snprintf(
        flip_buf,
        sizeof(flip_buf),
        "%d/%d (%.2f%%)",
        flipped,
        kTraj,
        100.0 * static_cast<double>(flipped) / static_cast<double>(kTraj)
    );
    add_text(state, "chaos/flipped", "Flipped", flip_buf);
    add_text(
        state,
        "chaos/diverged",
        "Diverged (>0.1)",
        std::to_string(diverged) + "/" + std::to_string(kTraj)
    );
    add_text(state, "chaos/max_pos", "Max Pos Err", fmt("%.2e", max_pos_err));
    add_text(state, "chaos/max_de", "Max |dE/E0|", fmt("%.2e", max_de));
    add_text(state, "chaos/bit_exact", "Bit-Exact", bit_exact ? "yes" : "no");
}

}  // namespace

NVBENCH_BENCH(bench_chaotic_ode)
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
