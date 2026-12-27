#include <fp64_emu/dual_pipe.cuh>
#include "orient2d_kernels.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <map>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

// Shewchuk's exact 2D orientation predicate (Discrete Comput. Geom. 18, 1997): on which side of
// line ab does c lie? Compares binary64-rounded Shewchuk expansions across emulators against two
// alternative exact approaches (plain 128-bit integers for bounded fixed-grid coordinates, and
// Shewchuk expansions built directly from FP32), plus Stage A FP64-filtered end-to-end execution
// across filter failure rates.

using namespace fp64_emu;
using namespace fp64_emu::orient2d;
using namespace fp64_emu::policies;

namespace {

constexpr int kTriangles = 1 << 20;

struct OrientDataset {
    std::vector<Triangle> tris;
    std::vector<int8_t> signs;
    int64_t filter_fails = 0;
};

int64_t sample_signed_mag(std::mt19937_64& rng, int64_t lo, int64_t hi) {
    std::uniform_int_distribution<int64_t> mag(lo, hi);
    std::uniform_int_distribution<int> sgn(0, 1);
    int64_t v = mag(rng);
    return sgn(rng) ? v : -v;
}

double grid_to_double(int64_t v) {
    return static_cast<double>(v) * 0x1p-53;
}

int sgn_i128(__int128 v) {
    return (v > 0) - (v < 0);
}

const OrientDataset& get_dataset(const std::string& input) {
    static std::map<std::string, OrientDataset> cache;
    auto it = cache.find(input);
    if (it != cache.end()) return it->second;

    OrientDataset ds;
    ds.tris.resize(kTriangles);
    ds.signs.resize(kTriangles);

    std::mt19937_64 rng(20270401);  // NOLINT(cert-msc51-cpp)
    std::uniform_int_distribution<int64_t> coord(0, (1LL << 53) - 1);
    std::uniform_int_distribution<int64_t> base(1LL << 51, 3LL << 51);
    std::uniform_int_distribution<int64_t> step(-(1LL << 25), 1LL << 25);
    std::uniform_int_distribution<int64_t> nudge(-1, 1);

    if (input == "Random" || input == "NearCollinear") {
        for (int i = 0; i < kTriangles; ++i) {
            IntTriangle t{};
            if (input == "Random") {
                t = {coord(rng), coord(rng), coord(rng), coord(rng), coord(rng), coord(rng)};
            } else {
                int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
                t.cx = base(rng);
                t.cy = base(rng);
                t.ax = t.cx + s * ux + nudge(rng);
                t.ay = t.cy + s * uy + nudge(rng);
                t.bx = t.cx + r * ux;
                t.by = t.cy + r * uy;
            }
            ds.tris[i] = {
                grid_to_double(t.ax),
                grid_to_double(t.ay),
                grid_to_double(t.bx),
                grid_to_double(t.by),
                grid_to_double(t.cx),
                grid_to_double(t.cy),
            };
            ds.signs[i] = static_cast<int8_t>(exact_sign(t));
            ds.filter_fails += orient2d_filter_fp64_host(ds.tris[i]) == 0 ? 1 : 0;
        }
    } else if (input == "WideNearCollinear") {
        // 200-binade exponent span inside every triangle; all 6 coordinates and all 6 products
        // are exact normal binary64 values, breaking Int128_Bounded and FP32_Expansion.
        for (int i = 0; i < kTriangles; ++i) {
            int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
            int64_t nx = nudge(rng), ny = nudge(rng);
            ds.tris[i] = {
                std::ldexp(static_cast<double>(s * ux), 100),
                std::ldexp(static_cast<double>(s * uy), 100),
                std::ldexp(static_cast<double>(r * ux), 100),
                std::ldexp(static_cast<double>(r * uy), 100),
                std::ldexp(static_cast<double>(nx), -100),
                std::ldexp(static_cast<double>(ny), -100),
            };
            __int128 det = static_cast<__int128>(r - s) *
                           (static_cast<__int128>(ux) * ny - static_cast<__int128>(uy) * nx);
            ds.signs[i] = static_cast<int8_t>(sgn_i128(det));
            ds.filter_fails += orient2d_filter_fp64_host(ds.tris[i]) == 0 ? 1 : 0;
        }
    } else {
        throw std::runtime_error("unknown input " + input);
    }

    return cache.emplace(input, std::move(ds)).first->second;
}

int parse_fail_pct(const std::string& label) {
    if (label == "0%") return 0;
    if (label == "1%") return 1;
    if (label == "5%") return 5;
    if (label == "10%") return 10;
    if (label == "25%") return 25;
    if (label == "50%") return 50;
    if (label == "100%") return 100;
    throw std::runtime_error("unknown FailRate " + label);
}

const OrientDataset& get_filtered_dataset(int fail_pct) {
    static std::map<int, OrientDataset> cache;
    auto it = cache.find(fail_pct);
    if (it != cache.end()) return it->second;

    const int64_t n_fail = (static_cast<int64_t>(kTriangles) * fail_pct) / 100;
    const int64_t n_easy = kTriangles - n_fail;

    std::vector<int> order(kTriangles);
    for (int i = 0; i < kTriangles; ++i) order[i] = i;
    std::mt19937_64 rng(20270401ULL + static_cast<uint64_t>(fail_pct));  // NOLINT(cert-msc51-cpp)
    std::shuffle(order.begin(), order.end(), rng);

    std::uniform_int_distribution<int64_t> coord(0, (1LL << 53) - 1);
    std::uniform_int_distribution<int64_t> base(1LL << 51, 3LL << 51);
    std::uniform_int_distribution<int64_t> nudge(-1, 1);

    OrientDataset ds;
    ds.tris.resize(kTriangles);
    ds.signs.resize(kTriangles);

    for (int64_t k = 0; k < n_easy; ++k) {
        IntTriangle itri{};
        Triangle tri{};
        do {
            itri = {coord(rng), coord(rng), coord(rng), coord(rng), coord(rng), coord(rng)};
            tri = {
                grid_to_double(itri.ax),
                grid_to_double(itri.ay),
                grid_to_double(itri.bx),
                grid_to_double(itri.by),
                grid_to_double(itri.cx),
                grid_to_double(itri.cy),
            };
        } while (orient2d_filter_fp64_host(tri) == 0);
        int slot = order[k];
        ds.tris[slot] = tri;
        ds.signs[slot] = static_cast<int8_t>(exact_sign(itri));
    }

    for (int64_t k = 0; k < n_fail; ++k) {
        IntTriangle itri{};
        Triangle tri{};
        do {
            int64_t ux = sample_signed_mag(rng, 1LL << 24, 1LL << 25);
            int64_t uy = sample_signed_mag(rng, 1LL << 24, 1LL << 25);
            int64_t s = sample_signed_mag(rng, 1LL << 24, 1LL << 25);
            int64_t r = sample_signed_mag(rng, 1LL << 24, 1LL << 25);
            itri.cx = base(rng);
            itri.cy = base(rng);
            itri.ax = itri.cx + s * ux + nudge(rng);
            itri.ay = itri.cy + s * uy + nudge(rng);
            itri.bx = itri.cx + r * ux;
            itri.by = itri.cy + r * uy;
            tri = {
                grid_to_double(itri.ax),
                grid_to_double(itri.ay),
                grid_to_double(itri.bx),
                grid_to_double(itri.by),
                grid_to_double(itri.cx),
                grid_to_double(itri.cy),
            };
        } while (orient2d_filter_fp64_host(tri) != 0);
        int slot = order[n_easy + k];
        ds.tris[slot] = tri;
        ds.signs[slot] = static_cast<int8_t>(exact_sign(itri));
        ++ds.filter_fails;
    }

    return cache.emplace(fail_pct, std::move(ds)).first->second;
}

using Kernel = void (*)(const Triangle*, int8_t*, int);
using IndexedKernel = void (*)(const Triangle*, const uint32_t*, const uint32_t*, int8_t*);

template <typename P>
Kernel select(bool inlined) {
    return inlined ? k_orient2d<P, true> : k_orient2d<P, false>;
}

std::string format_pct(int64_t num, int64_t den) {
    char buf[32];
    std::snprintf(buf, sizeof(buf), "%.2f%%", 100.0 * static_cast<double>(num) / den);
    return buf;
}

void bench_orient2d(nvbench::state& state) {
    const auto input = state.get_string("Input");
    const auto form = state.get_string("TwoSum");
    const auto method = state.get_string("Method");
    if (form != "inline" && form != "call") throw std::runtime_error("unknown form " + form);
    const bool inlined = form == "inline";

    const bool is_dual = (method == "uFP64_DualPipe");
    if ((method == "FP32_Expansion" || method == "Int128_Bounded") && !inlined) {
        state.skip("algorithm has no call variant");
        return;
    }

    using cuda::fp64emu_high;
    using cuda::fp64emu_mid;
    using cuda::fp64emu_unpacked_high;
    using cuda::fp64emu_unpacked_mid;
    Kernel kernel = nullptr;
    if (method == "Native_FP64") kernel = select<Native>(inlined);
    if (method == "uFP64") kernel = select<UnpackedCancelling>(inlined);
    if (method == "uFP64_native") kernel = select<UnpackedCancellingNative>(inlined);
    if (method == "SoftFloat") kernel = select<SoftFloat>(inlined);
    if (method == "SoftFloat_Inline") kernel = select<SoftFloatInline>(inlined);
    if (method == "uFP64_fast") kernel = select<Unpacked<ufp64_fast>>(inlined);
    if (method == "DF64_48b") kernel = select<FloatFloat>(inlined);
    if (method == "TF72_72b") kernel = select<TripleFloat>(inlined);
    if (method == "CCCL_fp32mp2_mid") kernel = select<CcclFloatFloat>(inlined);
    if (method == "CCCL_fp32mp2_high") kernel = select<CcclFloatFloatHigh>(inlined);
    if (method == "CCCL_fp64emu_mid") kernel = select<CcclEmu<fp64emu_mid, false>>(inlined);
    if (method == "CCCL_fp64emu_high") kernel = select<CcclEmu<fp64emu_high, false>>(inlined);
    if (method == "CCCL_fp64emu_unp_mid") {
        kernel = select<CcclEmu<fp64emu_unpacked_mid, false>>(inlined);
    }
    if (method == "CCCL_fp64emu_unp_high") {
        kernel = select<CcclEmu<fp64emu_unpacked_high, false>>(inlined);
    }
    if (method == "FP32_Expansion") kernel = k_orient2d_fp32_expansion;
    if (method == "Int128_Bounded") kernel = k_orient2d_int128_bounded;
    if (!is_dual && kernel == nullptr) throw std::runtime_error("unknown method " + method);

    const OrientDataset& ds = get_dataset(input);

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<Triangle>(stream, pool, ds.tris.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<int8_t>(stream, pool, ds.tris.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Triangle>{ds.tris.data(), ds.tris.size()},
        cuda::std::span<Triangle>{d_in.data(), ds.tris.size()}
    );
    stream.sync();

    dual_pipe::runner runner(dev);

    state.add_element_count(ds.tris.size(), "Triangles");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (is_dual) {
            // Single warp-specialized kernel (2 native + 2 ufp64 warps per 128-thread CTA):
            // zero cross-stream events, zero atomics, zero memset, guaranteed per-SM overlap.
            auto k_dual = inlined ? k_orient2d_dual<true> : k_orient2d_dual<false>;
            cuda::launch(
                s, cuda::distribute<128>(kTriangles), k_dual, d_in.data(), d_out.data(), kTriangles
            );
        } else {
            cuda::launch(
                s, cuda::distribute<256>(kTriangles), kernel, d_in.data(), d_out.data(), kTriangles
            );
        }
    });

    std::vector<int8_t> h_out(ds.tris.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int8_t>{d_out.data(), h_out.size()},
        cuda::std::span<int8_t>{h_out.data(), h_out.size()}
    );
    stream.sync();

    int64_t wrong = 0;
    for (int i = 0; i < kTriangles; ++i) wrong += h_out[i] != ds.signs[i];
    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_native" ||
         method == "uFP64_DualPipe" || method == "SoftFloat" || method == "SoftFloat_Inline") &&
        wrong != 0) {
        throw std::runtime_error(
            method + " returned " + std::to_string(wrong) + " wrong signs on " + input
        );
    }
    if ((method == "FP32_Expansion" || method == "Int128_Bounded") &&
        (input == "Random" || input == "NearCollinear") && wrong != 0) {
        throw std::runtime_error(
            method + " returned " + std::to_string(wrong) + " wrong signs on " + input
        );
    }
    auto& count = state.add_summary("orient2d/wrong");
    count.set_string("name", "Wrong Signs");
    count.set_int64("value", wrong);
    auto& verdict = state.add_summary("orient2d/verdict");
    verdict.set_string("name", "Verdict");
    verdict.set_string("value", wrong == 0 ? "PASS" : "FAIL");
}

void bench_orient2d_filtered(nvbench::state& state) {
    const auto mode = state.get_string("FilterMode");
    const auto fail_label = state.get_string("FailRate");
    const auto method = state.get_string("Method");
    const int fail_pct = parse_fail_pct(fail_label);
    const OrientDataset& ds = get_filtered_dataset(fail_pct);

    using cuda::fp64emu_high;
    Kernel fused_kernel = nullptr;
    IndexedKernel indexed_kernel = nullptr;
    if (method == "Native_FP64") {
        fused_kernel = k_orient2d_filtered_fused<ExactPolicyTag<Native, false>>;
        indexed_kernel = k_orient2d_exact_indexed<ExactPolicyTag<Native, false>>;
    } else if (method == "uFP64") {
        fused_kernel = k_orient2d_filtered_fused<ExactPolicyTag<UnpackedCancelling, false>>;
        indexed_kernel = k_orient2d_exact_indexed<ExactPolicyTag<UnpackedCancelling, false>>;
    } else if (method == "uFP64_native") {
        fused_kernel = k_orient2d_filtered_fused<ExactPolicyTag<UnpackedCancellingNative, false>>;
        indexed_kernel = k_orient2d_exact_indexed<ExactPolicyTag<UnpackedCancellingNative, false>>;
    } else if (method == "SoftFloat") {
        fused_kernel = k_orient2d_filtered_fused<ExactPolicyTag<SoftFloat, false>>;
        indexed_kernel = k_orient2d_exact_indexed<ExactPolicyTag<SoftFloat, false>>;
    } else if (method == "SoftFloat_Inline") {
        fused_kernel = k_orient2d_filtered_fused<ExactPolicyTag<SoftFloatInline, false>>;
        indexed_kernel = k_orient2d_exact_indexed<ExactPolicyTag<SoftFloatInline, false>>;
    } else if (method == "CCCL_fp64emu_high") {
        fused_kernel =
            k_orient2d_filtered_fused<ExactPolicyTag<CcclEmu<fp64emu_high, false>, false>>;
        indexed_kernel =
            k_orient2d_exact_indexed<ExactPolicyTag<CcclEmu<fp64emu_high, false>, false>>;
    } else if (method == "FP32_Expansion") {
        fused_kernel = k_orient2d_filtered_fused<ExactFp32ExpansionTag>;
        indexed_kernel = k_orient2d_exact_indexed<ExactFp32ExpansionTag>;
    } else if (method == "Int128_Bounded") {
        fused_kernel = k_orient2d_filtered_fused<ExactInt128BoundedTag>;
        indexed_kernel = k_orient2d_exact_indexed<ExactInt128BoundedTag>;
    } else {
        throw std::runtime_error("unknown method " + method);
    }

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int sm_count = dev.attribute(cuda::device_attributes::multiprocessor_count);
    const int compact_blocks = sm_count * 8;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto d_in = cuda::make_buffer<Triangle>(stream, pool, ds.tris.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<int8_t>(stream, pool, ds.tris.size(), cuda::no_init);
    auto d_fail_idx = cuda::make_buffer<uint32_t>(stream, pool, ds.tris.size(), cuda::no_init);
    auto d_fail_count = cuda::make_buffer<uint32_t>(stream, pool, 1, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Triangle>{ds.tris.data(), ds.tris.size()},
        cuda::std::span<Triangle>{d_in.data(), ds.tris.size()}
    );
    stream.sync();

    state.add_element_count(ds.tris.size(), "Triangles");
    if (mode == "fused") {
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            cuda::launch(
                s,
                cuda::distribute<256>(kTriangles),
                fused_kernel,
                d_in.data(),
                d_out.data(),
                kTriangles
            );
        });
    } else if (mode == "compact") {
        auto compact_cfg =
            cuda::make_config(cuda::grid_dims(compact_blocks), cuda::block_dims<256>());
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            cuda::fill_bytes(s, cuda::std::span<uint32_t>{d_fail_count.data(), 1}, std::uint8_t{0});
            cuda::launch(
                s,
                cuda::distribute<256>(kTriangles),
                k_orient2d_filter_compact,
                d_in.data(),
                d_out.data(),
                d_fail_idx.data(),
                d_fail_count.data(),
                kTriangles
            );
            cuda::launch(
                s,
                compact_cfg,
                indexed_kernel,
                d_in.data(),
                d_fail_idx.data(),
                d_fail_count.data(),
                d_out.data()
            );
        });
    } else {
        throw std::runtime_error("unknown FilterMode " + mode);
    }

    std::vector<int8_t> h_out(ds.tris.size());
    auto h_fail_count = static_cast<uint32_t>(ds.filter_fails);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int8_t>{d_out.data(), h_out.size()},
        cuda::std::span<int8_t>{h_out.data(), h_out.size()}
    );
    if (mode == "compact") {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const uint32_t>{d_fail_count.data(), 1},
            cuda::std::span<uint32_t>{&h_fail_count, 1}
        );
    }
    stream.sync();

    if (mode == "compact" && static_cast<int64_t>(h_fail_count) != ds.filter_fails) {
        throw std::runtime_error(
            "device/host Stage A filter count mismatch: device=" + std::to_string(h_fail_count) +
            " host=" + std::to_string(ds.filter_fails)
        );
    }

    int64_t wrong = 0;
    for (int i = 0; i < kTriangles; ++i) wrong += h_out[i] != ds.signs[i];
    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_native" ||
         method == "SoftFloat" || method == "SoftFloat_Inline" || method == "FP32_Expansion" ||
         method == "Int128_Bounded") &&
        wrong != 0) {
        throw std::runtime_error(
            method + " filtered (" + mode + ", " + fail_label + ") returned " +
            std::to_string(wrong) + " wrong signs"
        );
    }

    auto& fail_summary = state.add_summary("orient2d/actual_fail_pct");
    fail_summary.set_string("name", "Actual Fail %");
    fail_summary.set_string("value", format_pct(ds.filter_fails, kTriangles));
    auto& count = state.add_summary("orient2d/wrong");
    count.set_string("name", "Wrong Signs");
    count.set_int64("value", wrong);
    auto& verdict = state.add_summary("orient2d/verdict");
    verdict.set_string("name", "Verdict");
    verdict.set_string("value", wrong == 0 ? "PASS" : "FAIL");
}

}  // namespace

NVBENCH_BENCH(bench_orient2d)
    .add_string_axis("Input", {"Random", "NearCollinear", "WideNearCollinear"})
    .add_string_axis("TwoSum", {"inline", "call"})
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
            "TF72_72b",
            "CCCL_fp32mp2_mid",
            "CCCL_fp32mp2_high",
            "CCCL_fp64emu_mid",
            "CCCL_fp64emu_high",
            "CCCL_fp64emu_unp_mid",
            "CCCL_fp64emu_unp_high",
            "FP32_Expansion",
            "Int128_Bounded",
        }
    );

NVBENCH_BENCH(bench_orient2d_filtered)
    .add_string_axis("FilterMode", {"compact", "fused"})
    .add_string_axis("FailRate", {"0%", "1%", "5%", "10%", "25%", "50%", "100%"})
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "uFP64",
            "uFP64_native",
            "SoftFloat",
            "SoftFloat_Inline",
            "CCCL_fp64emu_high",
            "FP32_Expansion",
            "Int128_Bounded",
        }
    );
