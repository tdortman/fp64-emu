#include "npb_ep_kernels.cuh"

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
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

// NAS Parallel Benchmarks EP ("embarrassingly parallel"): Marsaglia polar Gaussian deviates from
// the NPB linear congruential generator, summed and counted by square annulus.
//
// Problem sizes, generator, and verification follow NPB. Every method runs the same kernel, with
// the generator in 64-bit integers, so only the FP64 arithmetic differs. The published sums must
// be met to NPB's relative tolerance of 1e-8, or the benchmark fails.

using namespace fp64_emu;
using namespace fp64_emu::npb_ep;
using namespace fp64_emu::policies;

namespace {

std::string format(const char* spec, double x) {
    char buf[64];
    std::snprintf(buf, sizeof(buf), spec, x);
    return buf;
}

void add_text(nvbench::state& state, const char* tag, const char* name, const std::string& value) {
    auto& summary = state.add_summary(tag);
    summary.set_string("name", name);
    summary.set_string("value", value);
}

struct EpRef {
    uint64_t sx_bits = 0;
    uint64_t sy_bits = 0;
    uint64_t q[12] = {};
};

EpRef native_reference_bits(
    const std::string& cls_name,
    std::size_t threads,
    cuda::stream& stream,
    EpTally* d_out,
    std::vector<EpTally>& h_out
) {
    static std::map<std::string, EpRef> cache;
    auto it = cache.find(cls_name);
    if (it != cache.end()) return it->second;

    cuda::launch(stream, cuda::distribute<256>(threads), k_ep<Native>, d_out);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const EpTally>{d_out, threads},
        cuda::std::span<EpTally>{h_out.data(), threads}
    );
    stream.sync();
    const EpReduced red = reduce_ep(h_out);
    EpRef ref;
    ref.sx_bits = std::bit_cast<uint64_t>(red.sx);
    ref.sy_bits = std::bit_cast<uint64_t>(red.sy);
    for (int i = 0; i < 12; ++i) ref.q[i] = red.q[i];
    cache.emplace(cls_name, ref);
    return ref;
}

void bench_npb_ep(nvbench::state& state) {
    const auto method = state.get_string("Method");
    const auto cls_name = state.get_string("Class");
    const EpClass cls = ep_class(cls_name);
    const std::size_t threads = std::size_t{1} << (cls.m - kLogPairsPerThread);

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<EpTally>(stream, pool, threads, cuda::no_init);
    std::vector<EpTally> h_out(threads);
    stream.sync();

    const auto ref_bits = native_reference_bits(cls_name, threads, stream, d_out.data(), h_out);

    using cuda::fp64emu_high;
    using cuda::fp64emu_unpacked_high;
    using cuda::fp64emu_unpacked_mid;
    const bool is_dual = (method == "uFP64_DualPipe");
    void (*kernel)(EpTally*) = nullptr;
    if (method == "Native_FP64_libm") kernel = k_ep<NativeLibm>;
    if (method == "Native_FP64") kernel = k_ep<Native>;
    if (method == "uFP64") kernel = k_ep<Unpacked<ufp64>>;
    if (method == "uFP64_native") kernel = k_ep<Unpacked<ufp64_native>>;
    if (method == "SoftFloat") kernel = k_ep<SoftFloat>;
    if (method == "SoftFloat_Inline") kernel = k_ep<SoftFloatInline>;
    if (method == "uFP64_fast") kernel = k_ep<Unpacked<ufp64_fast>>;
    if (method == "DF64_48b") kernel = k_ep<FloatFloat>;
    if (method == "DF64_48b_fdlibm") kernel = k_ep<FloatFloatFdlibm>;
    if (method == "CCCL_fp32mp2_mid") kernel = k_ep<CcclFloatFloat>;
    if (method == "CCCL_fp32mp2_mid_fdlibm") kernel = k_ep<CcclFloatFloatFdlibm>;
    if (method == "CCCL_fp64emu_high") kernel = k_ep<CcclEmu<fp64emu_high, false>>;
    if (method == "CCCL_fp64emu_unp_mid") kernel = k_ep<CcclEmu<fp64emu_unpacked_mid, true>>;
    if (method == "CCCL_fp64emu_unp_high") {
        kernel = k_ep<CcclEmu<fp64emu_unpacked_high, false>>;
    }
    if (!is_dual && kernel == nullptr) throw std::runtime_error("unknown method " + method);

    dual_pipe::runner runner(dev);

    // NPB rates EP by random numbers generated, two per pair.
    state.add_element_count(std::size_t{1} << (cls.m + 1), "Randoms");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (is_dual) {
            constexpr int kWsBlock = 64;
            const int total_threads = static_cast<int>(threads);
            const int nat_max = runner.max_blocks_per_sm(k_ep_ws<Native, kWsBlock>, kWsBlock);
            const int emu_max =
                runner.max_blocks_per_sm(k_ep_ws<Unpacked<ufp64>, kWsBlock>, kWsBlock);
            const int nat_bps = 1;
            const int emu_bps = dual_pipe::co_resident_emu_blocks(nat_max, emu_max, nat_bps);
            const int sms = runner.multiprocessor_count();
            const int total_tiles = (total_threads + kWsBlock - 1) / kWsBlock;
            const int nat_blocks = std::min(std::max(1, total_tiles / 2), sms * nat_bps);
            const int emu_blocks = std::min(std::max(1, total_tiles / 2), sms * emu_bps);
            runner.launch_dynamic(
                s,
                [&](cuda::stream_ref aux, int* ctr) {
                    cuda::launch(
                        aux,
                        cuda::make_config(
                            cuda::grid_dims(nat_blocks), cuda::block_dims<kWsBlock>()
                        ),
                        k_ep_ws<Native, kWsBlock>,
                        d_out.data(),
                        total_threads,
                        ctr
                    );
                },
                [&](cuda::stream_ref main_s, int* ctr) {
                    cuda::launch(
                        main_s,
                        cuda::make_config(
                            cuda::grid_dims(emu_blocks), cuda::block_dims<kWsBlock>()
                        ),
                        k_ep_ws<Unpacked<ufp64>, kWsBlock>,
                        d_out.data(),
                        total_threads,
                        ctr
                    );
                }
            );
        } else {
            cuda::launch(s, cuda::distribute<256>(threads), kernel, d_out.data());
        }
    });

    cuda::copy_bytes(
        stream,
        cuda::std::span<const EpTally>{d_out.data(), threads},
        cuda::std::span<EpTally>{h_out.data(), threads}
    );
    stream.sync();

    const EpReduced red = reduce_ep(h_out);
    const double sx = red.sx;
    const double sy = red.sy;
    const uint64_t gaussians = red.gaussians;
    const double err = std::max(std::abs(sx / cls.sx - 1.0), std::abs(sy / cls.sy - 1.0));
    if (!(err <= kEpsilon)) {
        throw std::runtime_error("NPB verification failed, relative error " + format("%.3e", err));
    }
    bool annuli_exact = true;
    for (int i = 0; i < 12; ++i) {
        if (red.q[i] != ref_bits.q[i]) annuli_exact = false;
    }
    const bool bit_exact = (std::bit_cast<uint64_t>(sx) == ref_bits.sx_bits) &&
                           (std::bit_cast<uint64_t>(sy) == ref_bits.sy_bits) && annuli_exact;
    if ((method == "uFP64" || method == "uFP64_native" || method == "uFP64_DualPipe" ||
         method == "SoftFloat" || method == "SoftFloat_Inline" || method == "CCCL_fp64emu_high" ||
         method == "Native_FP64") &&
        !bit_exact) {
        throw std::runtime_error(method + " did not match Native_FP64 bit-for-bit on EP");
    }
    add_text(state, "ep/sx", "Sx", format("%.17g", sx));
    add_text(state, "ep/sy", "Sy", format("%.17g", sy));
    add_text(state, "ep/err", "Sum Err", format("%.1e", err));
    add_text(state, "ep/gaussians", "Gaussians", std::to_string(gaussians));
    add_text(state, "ep/bit_exact", "Bit-Exact", bit_exact ? "yes" : "no");
}

}  // namespace

NVBENCH_BENCH(bench_npb_ep)
    .add_string_axis("Class", {"B"})
    .add_string_axis(
        "Method",
        {
            "Native_FP64_libm",
            "Native_FP64",
            "uFP64",
            "uFP64_native",
            "uFP64_DualPipe",
            "SoftFloat",
            "SoftFloat_Inline",
            "uFP64_fast",
            "DF64_48b",
            "DF64_48b_fdlibm",
            "CCCL_fp32mp2_mid",
            "CCCL_fp32mp2_mid_fdlibm",
            "CCCL_fp64emu_high",
            "CCCL_fp64emu_unp_mid",
            "CCCL_fp64emu_unp_high",
        }
    );
