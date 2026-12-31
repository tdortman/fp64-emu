#pragma once

#include <fp64_emu/dual_pipe.cuh>
#include "arithmetic_policies.cuh"

#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

// NAS Parallel Benchmarks EP ("embarrassingly parallel"): Marsaglia polar Gaussian deviates from
// the NPB linear congruential generator, summed and counted by square annulus.

namespace fp64_emu::npb_ep {

inline constexpr uint64_t kLcgMult = 1220703125ULL;  // 5^13
inline constexpr uint64_t kLcgSeed = 271828183ULL;
inline constexpr uint64_t kLcgMask = (1ULL << 46) - 1;
inline constexpr int kLogPairsPerThread = 11;
inline constexpr double kEpsilon = 1e-8;

struct EpClass {
    int m;  // log2 of the number of pairs
    double sx;
    double sy;
};

inline EpClass ep_class(const std::string& name) {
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

struct EpReduced {
    double sx = 0.0;
    double sy = 0.0;
    uint64_t gaussians = 0;
    uint64_t q[12] = {};
};

inline EpReduced reduce_ep(const std::vector<EpTally>& h_out) {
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

}  // namespace fp64_emu::npb_ep
