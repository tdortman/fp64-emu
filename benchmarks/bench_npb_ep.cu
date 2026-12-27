#include <fp64_emu/dual_pipe.cuh>
#include "arithmetic_policies.cuh"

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
using namespace fp64_emu::policies;

namespace {

constexpr uint64_t kLcgMult = 1220703125ULL;  // 5^13
constexpr uint64_t kLcgSeed = 271828183ULL;
constexpr uint64_t kLcgMask = (1ULL << 46) - 1;
constexpr int kLogPairsPerThread = 11;
constexpr double kEpsilon = 1e-8;

struct EpClass {
    int m;  // log2 of the number of pairs
    double sx;
    double sy;
};

EpClass ep_class(const std::string& name) {
    if (name == "S") return {24, -3.247834652034740e+3, -6.958407078382297e+3};
    if (name == "W") return {25, -2.863319731645753e+3, -6.320053679109499e+3};
    if (name == "A") return {28, -4.295875165629892e+3, -1.580732573678431e+4};
    if (name == "B") return {30, 4.033815542441498e+4, -2.660669192809235e+4};
    if (name == "C") return {32, 4.764367927995374e+4, -8.084072988043731e+4};
    throw std::runtime_error("unknown NPB class " + name);
}

struct EpTally {
    double sx;
    double sy;
    uint64_t q[3];  // annulus counts, four 16-bit fields per word
};

template <typename P>
__device__ __forceinline__ void ep_thread(EpTally* out, uint64_t thread) {
    using T = typename P::value;

    // Jump to this thread's first deviate: seed * mult^(2 * pairs * thread) mod 2^46.
    uint64_t s = kLcgSeed;
    uint64_t power = kLcgMult;
    for (uint64_t n = thread << (kLogPairsPerThread + 1); n != 0; n >>= 1) {
        if (n & 1) s *= power;
        power *= power;
    }
    s &= kLcgMask;

    T sx = P::lit(0.0);
    T sy = sx;
    uint64_t q0 = 0, q1 = 0, q2 = 0;
    for (int i = 0; i < (1 << kLogPairsPerThread); ++i) {
        s = (s * kLcgMult) & kLcgMask;
        T x1 = P::from_uniform(s);
        s = (s * kLcgMult) & kLcgMask;
        T x2 = P::from_uniform(s);
        T t1 = P::fma(x1, x1, P::sqr(x2));
        if (P::at_most_one(t1)) {
            T t2 = P::sqrt(P::div(P::neg_twice(P::log(t1)), t1));
            T t3 = P::mul(x1, t2);
            T t4 = P::mul(x2, t2);
            int l = max(P::trunc_abs(t3), P::trunc_abs(t4));
            uint64_t one = 1ULL << (16 * (l & 3));
            q0 += (l >> 2) == 0 ? one : 0;
            q1 += (l >> 2) == 1 ? one : 0;
            q2 += (l >> 2) == 2 ? one : 0;
            sx = P::add(sx, t3);
            sy = P::add(sy, t4);
        }
    }
    out[thread] = {P::to_double(sx), P::to_double(sy), {q0, q1, q2}};
}

template <typename P>
__global__ void k_ep(EpTally* out) {
    ep_thread<P>(out, static_cast<uint64_t>(blockIdx.x) * blockDim.x + threadIdx.x);
}

template <typename P, int BlockSize>
__global__ void k_ep_ws(EpTally* out, int total_threads, int* next_idx) {
    dual_pipe::for_each_tile(next_idx, total_threads, BlockSize, [&](int base) {
        const int tid = base + static_cast<int>(threadIdx.x);
        if (tid < total_threads) {
            ep_thread<P>(out, static_cast<uint64_t>(tid));
        }
    });
}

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

struct EpReduced {
    double sx = 0.0;
    double sy = 0.0;
    uint64_t gaussians = 0;
    uint64_t q[12] = {};
};

EpReduced reduce_ep(const std::vector<EpTally>& h_out) {
    EpReduced r;
    for (const EpTally& t : h_out) {
        r.sx += t.sx;
        r.sy += t.sy;
        for (int w = 0; w < 3; ++w) {
            const uint64_t word = t.q[w];
            for (int k = 0; k < 4; ++k) {
                const uint64_t c = (word >> (16 * k)) & 0xFFFFULL;
                r.q[w * 4 + k] += c;
                r.gaussians += c;
            }
        }
    }
    return r;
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
