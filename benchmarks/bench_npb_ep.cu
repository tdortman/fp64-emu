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
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <stdexcept>
#include <string>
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
__global__ void k_ep(EpTally* out) {
    using T = typename P::value;
    const uint64_t thread = static_cast<uint64_t>(blockIdx.x) * blockDim.x + threadIdx.x;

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

void bench_npb_ep(nvbench::state& state) {
    const auto method = state.get_string("Method");
    const EpClass cls = ep_class(state.get_string("Class"));
    const std::size_t threads = std::size_t{1} << (cls.m - kLogPairsPerThread);

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<EpTally>(stream, pool, threads, cuda::no_init);
    stream.sync();

    using cuda::experimental::fp64emu_high;
    using cuda::experimental::fp64emu_unpacked_high;
    using cuda::experimental::fp64emu_unpacked_mid;
    void (*kernel)(EpTally*) = nullptr;
    if (method == "Native_FP64_libm") kernel = k_ep<NativeLibm>;
    if (method == "Native_FP64") kernel = k_ep<Native>;
    if (method == "uFP64") kernel = k_ep<Unpacked<ufp64>>;
    if (method == "uFP64_fast") kernel = k_ep<Unpacked<ufp64_fast>>;
    if (method == "DF64_48b") kernel = k_ep<FloatFloat>;
    if (method == "CCCL_fp32mp2_mid") kernel = k_ep<CcclFloatFloat>;
    if (method == "CCCL_fp64emu_high") kernel = k_ep<CcclEmu<fp64emu_high, false>>;
    if (method == "CCCL_fp64emu_unp_mid") kernel = k_ep<CcclEmu<fp64emu_unpacked_mid, true>>;
    if (method == "CCCL_fp64emu_unp_high") {
        kernel = k_ep<CcclEmu<fp64emu_unpacked_high, false>>;
    }
    if (kernel == nullptr) throw std::runtime_error("unknown method " + method);

    // NPB rates EP by random numbers generated, two per pair.
    state.add_element_count(std::size_t{1} << (cls.m + 1), "Randoms");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(s, cuda::distribute<256>(threads), kernel, d_out.data());
    });

    std::vector<EpTally> h_out(threads);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const EpTally>{d_out.data(), threads},
        cuda::std::span<EpTally>{h_out.data(), threads}
    );
    stream.sync();

    double sx = 0.0, sy = 0.0;
    uint64_t gaussians = 0;
    for (const EpTally& t : h_out) {
        sx += t.sx;
        sy += t.sy;
        for (uint64_t word : t.q) {
            for (int shift = 0; shift < 64; shift += 16) gaussians += (word >> shift) & 0xFFFF;
        }
    }
    const double err = std::max(std::abs(sx / cls.sx - 1.0), std::abs(sy / cls.sy - 1.0));
    if (!(err <= kEpsilon)) {
        throw std::runtime_error("NPB verification failed, relative error " + format("%.3e", err));
    }
    add_text(state, "ep/sx", "Sx", format("%.17g", sx));
    add_text(state, "ep/sy", "Sy", format("%.17g", sy));
    add_text(state, "ep/err", "Sum Err", format("%.1e", err));
    add_text(state, "ep/gaussians", "Gaussians", std::to_string(gaussians));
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
            "uFP64_fast",
            "DF64_48b",
            "CCCL_fp32mp2_mid",
            "CCCL_fp64emu_high",
            "CCCL_fp64emu_unp_mid",
            "CCCL_fp64emu_unp_high",
        }
    );
