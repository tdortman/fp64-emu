#include "arithmetic_policies.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <cstdint>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

// Shewchuk's exact 2D orientation predicate (Discrete Comput. Geom. 18, 1997): on which side of
// line ab does c lie? The determinant is expanded into 6 exact products and summed exactly with
// Grow-Expansion. The error-free transformations are exact only if every operation rounds as
// binary64 does, so extra precision does not make up for inexact rounding.
//
// Signs are checked against 128-bit integer arithmetic. The time covers the exact stage alone,
// without the floating-point filter that lets applications skip it for easy inputs.

using namespace fp64_emu;
using namespace fp64_emu::policies;

namespace {

constexpr int kTriangles = 1 << 20;

struct Triangle {
    double ax, ay, bx, by, cx, cy;
};

// Coordinates in units of 2^-53, all in [0, 2^53), so that doubles hold them exactly.
struct IntTriangle {
    int64_t ax, ay, bx, by, cx, cy;
};

int exact_sign(const IntTriangle& t) {
    __int128 det = static_cast<__int128>(t.ax - t.cx) * (t.by - t.cy) -
                   static_cast<__int128>(t.ay - t.cy) * (t.bx - t.cx);
    return (det > 0) - (det < 0);
}

// Random: independent uniform points. NearCollinear: points on a common line, with each
// coordinate of a then moved by -1, 0, or 1 unit in the last place of 1/2.
std::vector<IntTriangle> make_triangles(const std::string& input) {
    std::mt19937_64 rng(20270401);  // NOLINT(cert-msc51-cpp)
    std::uniform_int_distribution<int64_t> coord(0, (1LL << 53) - 1);
    std::uniform_int_distribution<int64_t> base(1LL << 51, 3LL << 51);
    std::uniform_int_distribution<int64_t> step(-(1LL << 25), 1LL << 25);
    std::uniform_int_distribution<int64_t> nudge(-1, 1);
    std::vector<IntTriangle> out(kTriangles);
    for (IntTriangle& t : out) {
        if (input == "Random") {
            t = {coord(rng), coord(rng), coord(rng), coord(rng), coord(rng), coord(rng)};
        } else if (input == "NearCollinear") {
            int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
            t.cx = base(rng);
            t.cy = base(rng);
            t.ax = t.cx + s * ux + nudge(rng);
            t.ay = t.cy + s * uy + nudge(rng);
            t.bx = t.cx + r * ux;
            t.by = t.cy + r * uy;
        } else {
            throw std::runtime_error("unknown input " + input);
        }
    }
    return out;
}

template <typename P>
__device__ __forceinline__ void
two_sum(typename P::value a, typename P::value b, typename P::value& sum, typename P::value& err) {
    typename P::value s = P::add(a, b);
    typename P::value bv = P::sub(s, a);
    typename P::value av = P::sub(s, bv);
    err = P::add(P::sub(a, av), P::sub(b, bv));
    sum = s;
}

template <typename P>
__device__ __noinline__ void two_sum_call(
    typename P::value a,
    typename P::value b,
    typename P::value& sum,
    typename P::value& err
) {
    two_sum<P>(a, b, sum, err);
}

// Inlining all 66 two_sums overflows the instruction cache for the larger emulators, while a call
// costs the smaller ones more than it saves, so both forms are measured.
template <typename P, bool Inline>
__global__ void k_orient2d(const Triangle* in, int8_t* out, int n) {
    using T = typename P::value;
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    Triangle t = in[i];
    T ax = P::lit(t.ax), ay = P::lit(t.ay), bx = P::lit(t.bx), by = P::lit(t.by);
    T cx = P::lit(t.cx), cy = P::lit(t.cy);

    // ax*by - ay*bx + bx*cy - by*cx + cx*ay - cy*ax, one operand negated per subtracted term.
    T zero = P::lit(0.0);
    const T lhs[6] = {ax, P::sub(zero, ay), bx, P::sub(zero, by), cx, P::sub(zero, cy)};
    const T rhs[6] = {by, bx, cy, cx, ay, ax};

    T e[12];
    _Pragma("unroll")
    for (int k = 0; k < 6; ++k) {
        T p = P::mul(lhs[k], rhs[k]);
        T terms[2] = {P::fma(lhs[k], rhs[k], P::sub(zero, p)), p};
        _Pragma("unroll")
        for (int j = 0; j < 2; ++j) {
            T q = terms[j];
            _Pragma("unroll")
            for (int l = 0; l < 2 * k + j; ++l) {
                if constexpr (Inline) {
                    two_sum<P>(q, e[l], q, e[l]);
                } else {
                    two_sum_call<P>(q, e[l], q, e[l]);
                }
            }
            e[2 * k + j] = q;
        }
    }

    // Components do not overlap, so the largest nonzero one has the sign of the sum.
    int sign = 0;
    _Pragma("unroll")
    for (int l = 0; l < 12; ++l) {
        int s = P::sign(e[l]);
        sign = (s != 0) ? s : sign;
    }
    out[i] = static_cast<int8_t>(sign);
}

using Kernel = void (*)(const Triangle*, int8_t*, int);

template <typename P>
Kernel select(bool inlined) {
    return inlined ? k_orient2d<P, true> : k_orient2d<P, false>;
}

void bench_orient2d(nvbench::state& state) {
    const auto method = state.get_string("Method");
    const auto exact = make_triangles(state.get_string("Input"));

    using namespace cuda::experimental;
    const std::string form = state.get_string("TwoSum");
    if (form != "inline" && form != "call") throw std::runtime_error("unknown form " + form);
    const bool inlined = form == "inline";
    Kernel kernel = nullptr;
    if (method == "Native_FP64") kernel = select<Native>(inlined);
    if (method == "uFP64") kernel = select<UnpackedCancelling>(inlined);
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
    if (kernel == nullptr) throw std::runtime_error("unknown method " + method);

    std::vector<Triangle> h_in(kTriangles);
    for (int i = 0; i < kTriangles; ++i) {
        const IntTriangle& t = exact[i];
        auto real = [](int64_t v) {
            return static_cast<double>(v) * 0x1p-53;
        };
        h_in[i] = {real(t.ax), real(t.ay), real(t.bx), real(t.by), real(t.cx), real(t.cy)};
    }

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<Triangle>(stream, pool, h_in.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<int8_t>(stream, pool, h_in.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Triangle>{h_in.data(), h_in.size()},
        cuda::std::span<Triangle>{d_in.data(), h_in.size()}
    );
    stream.sync();

    state.add_element_count(h_in.size(), "Triangles");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(
            s, cuda::distribute<256>(kTriangles), kernel, d_in.data(), d_out.data(), kTriangles
        );
    });

    std::vector<int8_t> h_out(h_in.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int8_t>{d_out.data(), h_out.size()},
        cuda::std::span<int8_t>{h_out.data(), h_out.size()}
    );
    stream.sync();

    int64_t wrong = 0;
    for (int i = 0; i < kTriangles; ++i) wrong += h_out[i] != exact_sign(exact[i]);
    if (method == "Native_FP64" && wrong != 0) {
        throw std::runtime_error("native FP64 returned " + std::to_string(wrong) + " wrong signs");
    }
    auto& count = state.add_summary("orient2d/wrong");
    count.set_string("name", "Wrong Signs");
    count.set_int64("value", wrong);
    auto& verdict = state.add_summary("orient2d/verdict");
    verdict.set_string("name", "Verdict");
    verdict.set_string("value", wrong == 0 ? "PASS" : "FAIL");
}

}  // namespace

NVBENCH_BENCH(bench_orient2d)
    .add_string_axis("Input", {"Random", "NearCollinear"})
    .add_string_axis("TwoSum", {"inline", "call"})
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "uFP64",
            "uFP64_fast",
            "DF64_48b",
            "TF72_72b",
            "CCCL_fp32mp2_mid",
            "CCCL_fp32mp2_high",
            "CCCL_fp64emu_mid",
            "CCCL_fp64emu_high",
            "CCCL_fp64emu_unp_mid",
            "CCCL_fp64emu_unp_high",
        }
    );
