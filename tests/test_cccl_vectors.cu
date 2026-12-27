// Test vectors and structure adapted from NVIDIA CCCL (libcudacxx/test/libcudacxx/cuda/numerics/
// fpemu/*.pass.cpp), Copyright (c) NVIDIA Corporation & Affiliates, licensed under Apache License
// v2.0 with LLVM Exceptions (https://llvm.org/LICENSE.txt).
//
#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/ufp64.cuh>
#include "experimental/bfp64.cuh"
#include "experimental/ozaki2_fp64.cuh"
#include "experimental/tc_fp64.cuh"
#include "experimental/ufp64_fast.cuh"
#include "experimental/ufp64_native.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/fpemu>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <gtest/gtest.h>

#include <algorithm>
#include <cfloat>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <limits>
#include <random>
#include <string>
#include <type_traits>
#include <vector>

using namespace fp64_emu;

// Mirror NVIDIA CCCL fpemu/volatile.pass.cpp & bit_cast.pass.cpp type-trait guards.
static_assert(std::is_trivially_copyable_v<ufp64>);
static_assert(std::is_trivially_copyable_v<ufp64_native>);
static_assert(std::is_trivially_copyable_v<bfp64::split_acc>);
static_assert(std::is_trivially_copyable_v<tc::acc>);
static_assert(std::is_trivially_copyable_v<tc::b_frag>);
static_assert(std::is_trivially_copyable_v<ozaki2::crt_acc>);

namespace {

double double_from_bits(uint64_t bits) {
    double d = 0.0;
    std::memcpy(&d, &bits, sizeof(d));
    return d;
}

uint64_t double_to_bits(double d) {
    uint64_t bits = 0;
    std::memcpy(&bits, &d, sizeof(bits));
    return bits;
}

uint64_t double_ulp_diff(double a, double b) {
    if (std::isnan(a) && std::isnan(b)) return 0;
    if (std::isnan(a) || std::isnan(b)) return UINT64_MAX;
    if (a == b) return 0;
    int64_t ia = 0, ib = 0;
    std::memcpy(&ia, &a, sizeof(ia));
    std::memcpy(&ib, &b, sizeof(ib));
    if (ia < 0) ia = static_cast<int64_t>(0x8000000000000000ULL) - ia;
    if (ib < 0) ib = static_cast<int64_t>(0x8000000000000000ULL) - ib;
    int64_t d = ia - ib;
    return static_cast<uint64_t>(d < 0 ? -d : d);
}

// Strict IEEE-754 comparison for both special values and finite outputs.
// Signed zeros must match; NaN payloads are canonicalised to a quiet NaN.
void expect_ieee_close(
    double got,
    double ref,
    uint64_t max_ulp,
    const char* op,
    double a,
    double b = 0.0
) {
    if (std::isnan(ref)) {
        EXPECT_TRUE(std::isnan(got))
            << op << "(0x" << std::hex << double_to_bits(a) << ", 0x" << double_to_bits(b)
            << std::dec << "): expected NaN, got " << got << " (0x" << std::hex
            << double_to_bits(got) << std::dec << ")";
        return;
    }
    if (std::isinf(ref)) {
        EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
            << op << "(0x" << std::hex << double_to_bits(a) << ", 0x" << double_to_bits(b)
            << std::dec << "): expected " << ref << ", got " << got;
        return;
    }
    EXPECT_FALSE(std::isnan(got)) << op << "(0x" << std::hex << double_to_bits(a) << ", 0x"
                                  << double_to_bits(b) << std::dec
                                  << "): unexpected NaN (ref=" << ref << ")";
    if (std::isinf(got)) {
        // Only permit overflow to matching-sign Inf if ref is within max_ulp of DBL_MAX.
        double max_finite = std::signbit(ref) ? -DBL_MAX : DBL_MAX;
        EXPECT_TRUE(
            std::signbit(got) == std::signbit(ref) && double_ulp_diff(ref, max_finite) <= max_ulp
        ) << op
          << "(0x" << std::hex << double_to_bits(a) << ", 0x" << double_to_bits(b) << std::dec
          << "): unexpected Inf (ref=" << ref << ")";
        return;
    }
    EXPECT_EQ(std::signbit(got), std::signbit(ref))
        << op << "(0x" << std::hex << double_to_bits(a) << ", 0x" << double_to_bits(b) << std::dec
        << "): wrong sign, got=" << got << ", ref=" << ref;
    EXPECT_LE(double_ulp_diff(got, ref), max_ulp)
        << op << "(0x" << std::hex << double_to_bits(a) << ", 0x" << double_to_bits(b) << std::dec
        << "): got=" << got << " (0x" << std::hex << double_to_bits(got) << "), ref=" << ref
        << " (0x" << double_to_bits(ref) << ")" << std::dec;
}

// NVIDIA CCCL fpemu/div.pass.cpp + cmp.pass.cpp special-value set (33 values).
std::vector<double> cccl_special_values() {
    return {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        -2.0,
        3.0,
        -3.0,
        0.5,
        -0.5,
        100.0,
        -100.0,
        3.14159265358979,
        -3.14159265358979,
        1.0e-300,
        -1.0e-300,
        1.0e300,
        -1.0e300,
        1.0e-308,
        -1.0e-308,
        1.0e308,
        -1.0e308,
        double_from_bits(0x0000000000000001ULL),  // +min subnormal
        double_from_bits(0x8000000000000001ULL),  // -min subnormal
        double_from_bits(0x000FFFFFFFFFFFFFULL),  // +max subnormal
        double_from_bits(0x800FFFFFFFFFFFFFULL),  // -max subnormal
        double_from_bits(0x0010000000000000ULL),  // +min normal
        double_from_bits(0x8010000000000000ULL),  // -min normal
        double_from_bits(0x7FEFFFFFFFFFFFFFULL),  // +max finite
        double_from_bits(0xFFEFFFFFFFFFFFFFULL),  // -max finite
        double_from_bits(0x7FF0000000000000ULL),  // +Inf
        double_from_bits(0xFFF0000000000000ULL),  // -Inf
        double_from_bits(0x7FF8000000000000ULL),  // +qNaN
        double_from_bits(0xFFF8000000000000ULL),  // -qNaN
        double_from_bits(0x7FF0000000000001ULL),  // +sNaN
        double_from_bits(0xFFF0000000000001ULL),  // -sNaN
        double_from_bits(0x7FF80000DEADBEEFULL),  // payload qNaN
    };
}

// NVIDIA CCCL fpemu/div.pass.cpp random operand generator (lines 133-152).
double cccl_random_double(std::minstd_rand& rng, const std::vector<double>& specials) {
    std::uniform_int_distribution<int> pick(0, 3);
    switch (pick(rng)) {
        case 0: {
            std::uniform_int_distribution<size_t> idx(0, specials.size() - 1);
            return specials[idx(rng)];
        }
        case 1: {
            std::uniform_real_distribution<double> small(-4.0, 4.0);
            return small(rng);
        }
        case 2: {
            std::uniform_real_distribution<double> wide(-1.0e150, 1.0e150);
            return wide(rng);
        }
        default: {
            // Raw uniform 64-bit IEEE-754 bit pattern.
            uint64_t hi = static_cast<uint64_t>(rng()) & 0xFFFFFFFFULL;
            uint64_t lo = static_cast<uint64_t>(rng()) & 0xFFFFFFFFULL;
            // minstd_rand produces 31-bit values; mix a third draw to fill all 64 bits.
            auto top = static_cast<uint64_t>(rng());
            uint64_t bits = (hi << 33) ^ (lo << 2) ^ (top & 0x3ULL) ^ ((top & 0x100ULL) << 55);
            return double_from_bits(bits);
        }
    }
}

struct UfpAllOut {
    double rt;
    double add;
    double sub;
    double mul;
    double fma;
    double div;
    double rcp;
    double sq;
    double rsq;
    double sqr;
};

__global__ void k_ufp64_all_ops(
    const double* __restrict__ a,
    const double* __restrict__ b,
    const double* __restrict__ c,
    UfpAllOut* __restrict__ out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    ufp64 ua = ufp64(a[i]);
    ufp64 ub = ufp64(b[i]);
    ufp64 uc = ufp64(c[i]);
    UfpAllOut r;
    r.rt = static_cast<double>(ua);
    r.add = static_cast<double>(add(ua, ub));
    r.sub = static_cast<double>(sub(ua, ub));
    r.mul = static_cast<double>(mul(ua, ub));
    r.fma = static_cast<double>(fma(ua, ub, uc));
    r.div = static_cast<double>(div(ua, ub));
    r.rcp = static_cast<double>(rcp(ub));
    r.sq = static_cast<double>(sqrt(ua));
    r.rsq = static_cast<double>(rsqrt(ua));
    r.sqr = static_cast<double>(sqr(ua));
    out[i] = r;
}

__global__ void
k_ufp64_from_double_ftz_test(const double* __restrict__ in, double* __restrict__ out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    out[i] = static_cast<double>(ufp64::from_double_ftz(in[i]));
}

__global__ void k_bfp64_warp_check_batch(
    const double* __restrict__ x,
    int max_spread,
    int* __restrict__ ok_out,
    int n_warps
) {
    int tid = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    int warp_id = tid >> 5;
    int lane = tid & 31;
    if (warp_id >= n_warps) return;
    auto [es, ok] = bfp64::warp_check(x[tid], max_spread);
    if (lane == 0) ok_out[warp_id] = ok ? 1 : 0;
}

__global__ void k_bfp64_shift_boundary(
    const double* __restrict__ x,
    const int32_t* __restrict__ e_shared,
    int64_t* __restrict__ out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    out[i] = bfp64::from_double<58>(x[i], e_shared[i]);
}

// Port of NVIDIA CCCL fpemu/pi.pass.cpp (4-iteration Gauss-Legendre Pi).
struct GaussLegendreOut {
    double pi_val;
    double gaps[5];  // gap[0] before iter 0, gap[1..4] after iters 0..3
};

__global__ void k_gauss_legendre_pi(
    const double* __restrict__ one_in,
    GaussLegendreOut* __restrict__ out_nat,
    GaussLegendreOut* __restrict__ out_ufp,
    GaussLegendreOut* __restrict__ out_cccl
) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;

    // 1. Native double reference
    {
        double one = one_in[0];
        double two = one + one;
        double four = two + two;
        double a = one;
        double b = one / sqrt(two);
        double t = one / four;
        double p = one;
        out_nat->gaps[0] = fabs(a - b);
        for (int k = 0; k < 4; ++k) {
            double a_next = (a + b) / two;
            double b_next = sqrt(a * b);
            double diff = a - a_next;
            t = t - p * diff * diff;
            p = p * two;
            a = a_next;
            b = b_next;
            out_nat->gaps[k + 1] = fabs(a - b);
        }
        double sum = a + b;
        out_nat->pi_val = (sum * sum) / (four * t);
    }

    // 2. uFP64
    {
        ufp64 one = ufp64(one_in[0]);
        ufp64 two = add(one, one);
        ufp64 four = add(two, two);
        ufp64 a = one;
        ufp64 b = div(one, sqrt(two));
        ufp64 t = div(one, four);
        ufp64 p = one;
        out_ufp->gaps[0] = fabs(static_cast<double>(sub(a, b)));
        for (int k = 0; k < 4; ++k) {
            ufp64 a_next = div(add(a, b), two);
            ufp64 b_next = sqrt(mul(a, b));
            ufp64 diff = sub(a, a_next);
            ufp64 neg_p = -p;
            t = fma(neg_p, sqr(diff), t);
            p = mul(p, two);
            a = a_next;
            b = b_next;
            out_ufp->gaps[k + 1] = fabs(static_cast<double>(sub(a, b)));
        }
        ufp64 sum = add(a, b);
        out_ufp->pi_val = static_cast<double>(div(sqr(sum), mul(four, t)));
    }

    // 3. NVIDIA CCCL fp64emu_unpacked_mid
    {
        using E = cuda::fp64emu_unpacked_mid;
        E one(one_in[0]);
        E two = one + one;
        E four = two + two;
        E a = one;
        E b = one / sqrt(two);
        E t = one / four;
        E p = one;
        out_cccl->gaps[0] = fabs(static_cast<double>(a - b));
        for (int k = 0; k < 4; ++k) {
            E a_next = (a + b) / two;
            E b_next = sqrt(a * b);
            E diff = a - a_next;
            t = t - p * diff * diff;
            p = p * two;
            a = a_next;
            b = b_next;
            out_cccl->gaps[k + 1] = fabs(static_cast<double>(a - b));
        }
        E sum = a + b;
        out_cccl->pi_val = static_cast<double>((sum * sum) / (four * t));
    }
}

// Port of NVIDIA CCCL fpemu/core_unpacked.pass.cpp degree-7 exp(x) Horner & 4-way ops.
struct CoreUnpackedOut {
    double poly7_ufp;
    double poly7_nat;
};

__global__ void
k_cccl_horner_exp7(const double* __restrict__ xs, CoreUnpackedOut* __restrict__ out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    constexpr double c[8] = {
        1.0,
        1.0,
        0.5,
        1.0 / 6.0,
        1.0 / 24.0,
        1.0 / 120.0,
        1.0 / 720.0,
        1.0 / 5040.0,
    };
    double x = xs[i];
    double acc_nat = c[7];
    for (int k = 6; k >= 0; --k) acc_nat = fma(acc_nat, x, c[k]);

    ufp64 ux = ufp64(x);
    ufp64 acc_ufp = ufp64(c[7]);
    for (int k = 6; k >= 0; --k) acc_ufp = fma(acc_ufp, ux, ufp64(c[k]));

    out[i] = {static_cast<double>(acc_ufp), acc_nat};
}

// End-to-end 16-element dot product through BFP64, TC-FP64, and Ozaki2 CRT.
__global__ void k_dot16_bfp64(
    const double* __restrict__ X,
    const double* __restrict__ W,
    double* __restrict__ out,
    int n_dots
) {
    int tid = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (tid >= n_dots) return;
    int32_t ex = -1000000000, ew = -1000000000;
    const double* x = X + tid * 16;
    const double* w = W + tid * 16;
    for (int k = 0; k < 16; ++k) {
        if (x[k] != 0.0) ex = max(ex, bfp64::ieee_double_exp(x[k]));
        if (w[k] != 0.0) ew = max(ew, bfp64::ieee_double_exp(w[k]));
    }
    if (ex < -2000 || ew < -2000) {
        out[tid] = 0.0;
        return;
    }
    // Use bfp64::split_acc at default Q5.58 (5 guard bits beyond FP64).
    bfp64::split_acc acc;
    acc.clear();
    for (int k = 0; k < 16; ++k) {
        int64_t bx = bfp64::from_double<bfp64::kFracBits>(x[k], ex);
        int64_t bw = bfp64::from_double<bfp64::kFracBits>(w[k], ew);
        acc.mac(bx, bw);
    }
    out[tid] = bfp64::to_double<bfp64::kFracBits>(acc.finalize<bfp64::kFracBits>(), ex + ew);
}

__global__ void k_dot16_tc_fp64(
    const double* __restrict__ X,
    const double* __restrict__ W,
    double* __restrict__ out,
    int n_warps
) {
    int warp_id = static_cast<int>((blockIdx.x * blockDim.x + threadIdx.x) >> 5);
    int lane = static_cast<int>(threadIdx.x & 31);
    if (warp_id >= n_warps) return;
    int g = lane >> 2;
    int ltid = lane & 3;
    int base = warp_id * 16;

    // 16 dot products per warp (rows 0..15), length 16 each.
    int32_t ex_lo = -1000000000, ex_hi = -1000000000;
    int32_t ew_lo = -1000000000, ew_hi = -1000000000;
    for (int k = 0; k < 16; ++k) {
        double xv_lo = X[(base + g) * 16 + k];
        double xv_hi = X[(base + g + 8) * 16 + k];
        double wv_lo = W[(base + g) * 16 + k];
        double wv_hi = W[(base + g + 8) * 16 + k];
        if (xv_lo != 0.0) ex_lo = max(ex_lo, bfp64::ieee_double_exp(xv_lo));
        if (xv_hi != 0.0) ex_hi = max(ex_hi, bfp64::ieee_double_exp(xv_hi));
        if (wv_lo != 0.0) ew_lo = max(ew_lo, bfp64::ieee_double_exp(wv_lo));
        if (wv_hi != 0.0) ew_hi = max(ew_hi, bfp64::ieee_double_exp(wv_hi));
    }
    int32_t ex = max(ex_lo, ex_hi);
    int32_t ew = max(ew_lo, ew_hi);
    // Warp-uniform max exponents so all 16 dot products share a consistent exponent frame.
    for (int off = 16; off > 0; off >>= 1) {
        ex = max(ex, __shfl_xor_sync(0xFFFFFFFFu, ex, off));
        ew = max(ew, __shfl_xor_sync(0xFFFFFFFFu, ew, off));
    }
    if (ex < -2000 || ew < -2000) {
        if (ltid == 0) {
            out[base + g] = 0.0;
            out[base + g + 8] = 0.0;
        }
        return;
    }

    // Add +1 headroom so |x / 2^ex| < 1.0 -> |bfp64::from_double<54>| < 2^54 (strictly inside
    // tc::to_bal7).
    ex += 1;
    ew += 1;

    // 4 blocks of 4 terms = 16-element dot product per row using m16n8k32.s8 Toeplitz MMA.
    // Each lane (g = lane >> 2, ltid = lane & 3) loads:
    //   term_lo = blk*4 + (ltid >> 1), term_hi = blk*4 + 2 + (ltid >> 1),
    //   word_sel = ltid & 1 (0 -> limbs 0..3, 1 -> limbs 4..6).
    tc::acc acc;
    acc.clear();
    int word_shift = (ltid & 1) * 32;
    for (int blk = 0; blk < 4; ++blk) {
        int k_lo = blk * 4 + (ltid >> 1);
        int k_hi = blk * 4 + 2 + (ltid >> 1);
        uint64_t bal_r0_lo =
            tc::to_bal7(bfp64::from_double<tc::kFracBits>(X[(base + g) * 16 + k_lo], ex));
        uint64_t bal_r0_hi =
            tc::to_bal7(bfp64::from_double<tc::kFracBits>(X[(base + g) * 16 + k_hi], ex));
        uint64_t bal_r8_lo =
            tc::to_bal7(bfp64::from_double<tc::kFracBits>(X[(base + g + 8) * 16 + k_lo], ex));
        uint64_t bal_r8_hi =
            tc::to_bal7(bfp64::from_double<tc::kFracBits>(X[(base + g + 8) * 16 + k_hi], ex));
        auto a0 = static_cast<uint32_t>(bal_r0_lo >> word_shift);
        auto a1 = static_cast<uint32_t>(bal_r8_lo >> word_shift);
        auto a2 = static_cast<uint32_t>(bal_r0_hi >> word_shift);
        auto a3 = static_cast<uint32_t>(bal_r8_hi >> word_shift);

        int64_t w0 = bfp64::from_double<tc::kFracBits>(W[base * 16 + blk * 4 + 0], ew);
        int64_t w1 = bfp64::from_double<tc::kFracBits>(W[base * 16 + blk * 4 + 1], ew);
        int64_t w2 = bfp64::from_double<tc::kFracBits>(W[base * 16 + blk * 4 + 2], ew);
        int64_t w3 = bfp64::from_double<tc::kFracBits>(W[base * 16 + blk * 4 + 3], ew);
        tc::b_frag bf = tc::make_b_frag(w0, w1, w2, w3, lane);
        acc.mma(a0, a1, a2, a3, bf);
    }
    auto [r_lo, r_hi] = acc.finalize_pair(lane);
    if (ltid == 0) {
        out[base + g] = bfp64::to_double<tc::kFracBits>(r_lo, ex + ew);
        out[base + g + 8] = bfp64::to_double<tc::kFracBits>(r_hi, ex + ew);
    }
}

template <int P, bool PreMul>
__device__ __forceinline__ int8_t oz2_mod_of_double(double v, int32_t e_sh) {
    uint64_t bal = tc::to_bal7(bfp64::from_double<ozaki2::kFracBits>(v, e_sh));
    return ozaki2::mod_s8<P, PreMul>(static_cast<uint32_t>(bal), static_cast<uint32_t>(bal >> 32));
}

template <int P>
__device__ __forceinline__ void oz2_accum_mod64(
    const double* __restrict__ X,
    const double* __restrict__ W,
    int base,
    int warp_id,
    int g,
    int ltid,
    int32_t ex,
    int32_t ew,
    ozaki2::crt_acc& crt_lo,
    ozaki2::crt_acc& crt_hi
) {
    int32_t d0 = 0, d1 = 0, d2 = 0, d3 = 0;
    for (int blk = 0; blk < 2; ++blk) {
        uint32_t a0 = 0, a1 = 0, a2 = 0, a3 = 0;
        uint32_t b0 = 0, b1 = 0;
        for (int j = 0; j < 4; ++j) {
            int k0 = blk * 32 + ltid * 4 + j;
            int k1 = blk * 32 + 16 + ltid * 4 + j;
            int8_t rx_lo0 = oz2_mod_of_double<P, false>(X[(base + g) * 64 + k0], ex);
            int8_t rx_lo1 = oz2_mod_of_double<P, false>(X[(base + g) * 64 + k1], ex);
            int8_t rx_hi0 = oz2_mod_of_double<P, false>(X[(base + g + 8) * 64 + k0], ex);
            int8_t rx_hi1 = oz2_mod_of_double<P, false>(X[(base + g + 8) * 64 + k1], ex);
            int8_t rw0 = oz2_mod_of_double<P, true>(W[warp_id * 64 + k0], ew);
            int8_t rw1 = oz2_mod_of_double<P, true>(W[warp_id * 64 + k1], ew);
            a0 |= static_cast<uint32_t>(static_cast<uint8_t>(rx_lo0)) << (j * 8);
            a2 |= static_cast<uint32_t>(static_cast<uint8_t>(rx_lo1)) << (j * 8);
            a1 |= static_cast<uint32_t>(static_cast<uint8_t>(rx_hi0)) << (j * 8);
            a3 |= static_cast<uint32_t>(static_cast<uint8_t>(rx_hi1)) << (j * 8);
            b0 |= static_cast<uint32_t>(static_cast<uint8_t>(rw0)) << (j * 8);
            b1 |= static_cast<uint32_t>(static_cast<uint8_t>(rw1)) << (j * 8);
        }
        asm volatile(
            "mma.sync.aligned.m16n8k32.row.col.s32.s8.s8.s32 "
            "{%0, %1, %2, %3}, {%4, %5, %6, %7}, {%8, %9}, {%0, %1, %2, %3};"
            : "+r"(d0), "+r"(d1), "+r"(d2), "+r"(d3)
            : "r"(a0), "r"(a1), "r"(a2), "r"(a3), "r"(b0), "r"(b1)
        );
    }
    crt_lo.fold_premul<P>(d0);
    crt_hi.fold_premul<P>(d2);
}

__global__ void k_dot64_ozaki2(
    const double* __restrict__ X,
    const double* __restrict__ W,
    double* __restrict__ out,
    int n_warps
) {
    int warp_id = static_cast<int>((blockIdx.x * blockDim.x + threadIdx.x) >> 5);
    int lane = static_cast<int>(threadIdx.x & 31);
    if (warp_id >= n_warps) return;
    int g = lane >> 2;
    int ltid = lane & 3;
    int base = warp_id * 16;

    int32_t ex = -1000000000, ew = -1000000000;
    for (int k = 0; k < 64; ++k) {
        double xv0 = X[(base + g) * 64 + k];
        double xv1 = X[(base + g + 8) * 64 + k];
        double wv = W[warp_id * 64 + k];
        if (xv0 != 0.0) ex = max(ex, bfp64::ieee_double_exp(xv0));
        if (xv1 != 0.0) ex = max(ex, bfp64::ieee_double_exp(xv1));
        if (wv != 0.0) ew = max(ew, bfp64::ieee_double_exp(wv));
    }
    for (int off = 16; off > 0; off >>= 1) {
        ex = max(ex, __shfl_xor_sync(0xFFFFFFFFu, ex, off));
        ew = max(ew, __shfl_xor_sync(0xFFFFFFFFu, ew, off));
    }
    if (ex < -2000 || ew < -2000) {
        if (ltid == 0) {
            out[base + g] = 0.0;
            out[base + g + 8] = 0.0;
        }
        return;
    }
    ex += 1;
    ew += 1;

    // 15 Ozaki-II moduli with Q1.54 fixed-point inputs (64 terms fit strictly within [-M/2, M/2)).
    ozaki2::crt_acc crt_lo, crt_hi;
    crt_lo.clear();
    crt_hi.clear();

    oz2_accum_mod64<0>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<1>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<2>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<3>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<4>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<5>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<6>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<7>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<8>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<9>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<10>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<11>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<12>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<13>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);
    oz2_accum_mod64<14>(X, W, base, warp_id, g, ltid, ex, ew, crt_lo, crt_hi);

    if (ltid == 0) {
        out[base + g] = crt_lo.finalize(ex + ew - 2 * ozaki2::kFracBits);
        out[base + g + 8] = crt_hi.finalize(ex + ew - 2 * ozaki2::kFracBits);
    }
}

// ============================================================================
// Suite 1: Ported NVIDIA CCCL Special-Value Matrix & Raw Bit-Pattern Fuzzing
// ============================================================================

TEST(CcclVectors, SpecialValueMatrixAllOpsAndBfpGuard) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::vector<double> vals = cccl_special_values();
    std::vector<double> ha, hb, hc;
    ha.reserve(vals.size() * vals.size());
    hb.reserve(vals.size() * vals.size());
    hc.reserve(vals.size() * vals.size());
    for (size_t i = 0; i < vals.size(); ++i) {
        for (size_t j = 0; j < vals.size(); ++j) {
            ha.push_back(vals[i]);
            hb.push_back(vals[j]);
            hc.push_back(vals[(i + j) % vals.size()]);
        }
    }
    const size_t n = ha.size();

    auto da = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<UfpAllOut>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), n}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(static_cast<int>(n)),
        k_ufp64_all_ops,
        da.data(),
        db.data(),
        dc.data(),
        d_out.data(),
        static_cast<int>(n)
    );
    std::vector<UfpAllOut> h_out(n);
    cuda::copy_bytes(
        stream, cuda::std::span<const UfpAllOut>{d_out.data(), n}, cuda::std::span<UfpAllOut>{h_out}
    );
    stream.sync();

    for (size_t i = 0; i < n; ++i) {
        double a = ha[i], b = hb[i], c = hc[i];
        expect_ieee_close(h_out[i].rt, a, 0, "roundtrip", a);
        expect_ieee_close(h_out[i].add, a + b, 0, "add", a, b);
        expect_ieee_close(h_out[i].sub, a - b, 0, "sub", a, b);
        expect_ieee_close(h_out[i].mul, a * b, 0, "mul", a, b);
        expect_ieee_close(h_out[i].div, a / b, 0, "div", a, b);
        expect_ieee_close(h_out[i].rcp, 1.0 / b, 0, "rcp", b);
        expect_ieee_close(h_out[i].sq, std::sqrt(a), 0, "sqrt", a);
        expect_ieee_close(h_out[i].rsq, 1.0 / std::sqrt(a), 2, "rsqrt", a);
        expect_ieee_close(h_out[i].sqr, a * a, 0, "sqr", a);
        expect_ieee_close(h_out[i].fma, std::fma(a, b, c), 0, "fma", a, b);
    }

    // Verify bfp64::warp_check rejects sNaN, payload qNaN, subnormals, and Inf in any lane.
    const std::vector<double> bad_vals = {
        double_from_bits(0x7FF0000000000001ULL),  // +sNaN
        double_from_bits(0xFFF0000000000001ULL),  // -sNaN
        double_from_bits(0x7FF80000DEADBEEFULL),  // payload qNaN
        double_from_bits(0x0000000000000001ULL),  // +min subnormal
        double_from_bits(0x8000000000000001ULL),  // -min subnormal
        double_from_bits(0x000FFFFFFFFFFFFFULL),  // +max subnormal
        double_from_bits(0x800FFFFFFFFFFFFFULL),  // -max subnormal
        double_from_bits(0x7FF0000000000000ULL),  // +Inf
        double_from_bits(0xFFF0000000000000ULL),  // -Inf
    };
    const size_t n_warps = bad_vals.size();
    std::vector<double> h_wx(n_warps * 32, 1.0);
    for (size_t w = 0; w < n_warps; ++w) {
        h_wx[w * 32 + (w * 7 + 3) % 32] = bad_vals[w];
    }
    auto d_wx = cuda::make_buffer<double>(stream, pool, h_wx.size(), cuda::no_init);
    auto d_ok = cuda::make_buffer<int>(stream, pool, n_warps, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_wx},
        cuda::std::span<double>{d_wx.data(), h_wx.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(static_cast<int>(n_warps * 32)),
        k_bfp64_warp_check_batch,
        d_wx.data(),
        4,
        d_ok.data(),
        static_cast<int>(n_warps)
    );
    std::vector<int> h_ok(n_warps);
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{d_ok.data(), n_warps}, cuda::std::span<int>{h_ok}
    );
    stream.sync();
    for (size_t w = 0; w < n_warps; ++w) {
        EXPECT_EQ(h_ok[w], 0) << "bfp64::warp_check failed to reject bad_vals[" << w << "] (0x"
                              << std::hex << double_to_bits(bad_vals[w]) << ")" << std::dec;
    }
}

TEST(CcclVectors, RawBitPatternFuzzingAllOps) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::vector<double> specials = cccl_special_values();
    std::minstd_rand rng(0xD1D1DEu);  // NOLINT(cert-msc51-cpp) -- CCCL fpemu/div.pass.cpp seed
    constexpr size_t n = 8192;
    std::vector<double> ha(n), hb(n), hc(n);
    for (size_t i = 0; i < n; ++i) {
        ha[i] = cccl_random_double(rng, specials);
        hb[i] = cccl_random_double(rng, specials);
        hc[i] = cccl_random_double(rng, specials);
    }

    auto da = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<UfpAllOut>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), n}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(static_cast<int>(n)),
        k_ufp64_all_ops,
        da.data(),
        db.data(),
        dc.data(),
        d_out.data(),
        static_cast<int>(n)
    );
    std::vector<UfpAllOut> h_out(n);
    cuda::copy_bytes(
        stream, cuda::std::span<const UfpAllOut>{d_out.data(), n}, cuda::std::span<UfpAllOut>{h_out}
    );
    stream.sync();

    for (size_t i = 0; i < n; ++i) {
        double a = ha[i], b = hb[i], c = hc[i];
        expect_ieee_close(h_out[i].rt, a, 0, "fuzz_rt", a);
        expect_ieee_close(h_out[i].add, a + b, 0, "fuzz_add", a, b);
        expect_ieee_close(h_out[i].sub, a - b, 0, "fuzz_sub", a, b);
        expect_ieee_close(h_out[i].mul, a * b, 0, "fuzz_mul", a, b);
        expect_ieee_close(h_out[i].div, a / b, 0, "fuzz_div", a, b);
        expect_ieee_close(h_out[i].rcp, 1.0 / b, 0, "fuzz_rcp", b);
        expect_ieee_close(h_out[i].sq, std::sqrt(a), 0, "fuzz_sqrt", a);
        expect_ieee_close(h_out[i].rsq, 1.0 / std::sqrt(a), 2, "fuzz_rsqrt", a);
        expect_ieee_close(h_out[i].sqr, a * a, 0, "fuzz_sqr", a);
        expect_ieee_close(h_out[i].fma, std::fma(a, b, c), 0, "fuzz_fma", a, b);
    }
}

// ============================================================================
// Suite 2: Wide-Exponent Absorption, Shift Boundaries & Fast-Unpack Contract
// ============================================================================

TEST(CcclVectors, WideExponentAbsorptionAndShiftBoundaries) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    std::vector<double> ha, hb, hc;
    // CCCL fpemu/unary.pass.cpp:208-218 (>64-bit exponent separation absorption)
    ha.push_back(1.0);
    hb.push_back(1.0e-300);
    hc.push_back(0.0);
    ha.push_back(1.0);
    hb.push_back(-1.0e-300);
    hc.push_back(0.0);
    ha.push_back(-1.0);
    hb.push_back(1.0e-300);
    hc.push_back(0.0);

    // CCCL fpmp/accuracy.pass.cpp:31-32 (near-cancelling high-exponent pair)
    ha.push_back(-2.7059461654979244e+33);
    hb.push_back(+2.7059454398538426e+33);
    hc.push_back(0.0);

    // Exact shift-width boundaries (catches shift & 63 wraparound in add/sub).
    const int shifts[] = {0, 1, 2, 51, 52, 53, 54, 60, 61, 62, 63, 64, 65, 96, 128, 1000};
    for (int s : shifts) {
        double eps = std::ldexp(1.0, -s);
        for (double sa : {1.0, -1.0}) {
            for (double sb : {1.0, -1.0}) {
                ha.push_back(sa * 1.0);
                hb.push_back(sb * eps);
                hc.push_back(0.0);
                // Reversed operand order (smaller first)
                ha.push_back(sb * eps);
                hb.push_back(sa * 1.0);
                hc.push_back(0.0);
            }
        }
    }

    // Exact self-cancellation x + (-x) == 0 and x - x == 0 across scales.
    for (double v :
         {DBL_TRUE_MIN, std::nextafter(DBL_MIN, 0.0), DBL_MIN, 1.0, 3.141592653589793, DBL_MAX}) {
        ha.push_back(v);
        hb.push_back(-v);
        hc.push_back(0.0);
        ha.push_back(-v);
        hb.push_back(v);
        hc.push_back(0.0);
    }

    const size_t n = ha.size();
    auto da = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<UfpAllOut>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), n}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(static_cast<int>(n)),
        k_ufp64_all_ops,
        da.data(),
        db.data(),
        dc.data(),
        d_out.data(),
        static_cast<int>(n)
    );
    std::vector<UfpAllOut> h_out(n);
    cuda::copy_bytes(
        stream, cuda::std::span<const UfpAllOut>{d_out.data(), n}, cuda::std::span<UfpAllOut>{h_out}
    );
    stream.sync();

    // Check CCCL exact absorption assertions: 1.0 ± 1e-300 == 1.0
    EXPECT_EQ(h_out[0].add, 1.0);
    EXPECT_EQ(h_out[0].sub, 1.0);
    EXPECT_EQ(h_out[1].add, 1.0);
    EXPECT_EQ(h_out[1].sub, 1.0);
    EXPECT_EQ(h_out[2].add, -1.0);
    EXPECT_EQ(h_out[2].sub, -1.0);

    // Check CCCL fpmp/accuracy.pass.cpp near-cancelling high-exponent pair
    EXPECT_EQ(h_out[3].add, ha[3] + hb[3]);

    for (size_t i = 0; i < n; ++i) {
        expect_ieee_close(h_out[i].add, ha[i] + hb[i], 0, "shift_add", ha[i], hb[i]);
        expect_ieee_close(h_out[i].sub, ha[i] - hb[i], 0, "shift_sub", ha[i], hb[i]);
    }

    // Check bfp64::from_double<58> shift boundaries (rshift = 0..1000).
    std::vector<double> bx;
    std::vector<int32_t> be;
    for (int s : {0, 1, 5, 57, 58, 59, 62, 63, 64, 65, 100, 1000}) {
        bx.push_back(1.0);
        be.push_back(s);
        bx.push_back(-1.0);
        be.push_back(s);
    }
    const size_t bn = bx.size();
    auto dbx = cuda::make_buffer<double>(stream, pool, bn, cuda::no_init);
    auto dbe = cuda::make_buffer<int32_t>(stream, pool, bn, cuda::no_init);
    auto dbo = cuda::make_buffer<int64_t>(stream, pool, bn, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{bx}, cuda::std::span<double>{dbx.data(), bn}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const int32_t>{be}, cuda::std::span<int32_t>{dbe.data(), bn}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(static_cast<int>(bn)),
        k_bfp64_shift_boundary,
        dbx.data(),
        dbe.data(),
        dbo.data(),
        static_cast<int>(bn)
    );
    std::vector<int64_t> hbo(bn);
    cuda::copy_bytes(
        stream, cuda::std::span<const int64_t>{dbo.data(), bn}, cuda::std::span<int64_t>{hbo}
    );
    stream.sync();

    for (size_t i = 0; i < bn; ++i) {
        int32_t s = be[i];
        int64_t expected = (s <= 58) ? (1LL << (58 - s)) : 0LL;
        if (bx[i] < 0.0) expected = -expected;
        EXPECT_EQ(hbo[i], expected) << "bfp64::from_double<58>(" << bx[i] << ", " << s << ")";
    }

    // Verify ufp64::from_double_ftz: bit-exact on normals/zero, documented FTZ on subnormals.
    const std::vector<double> fast_in = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        3.141592653589793,
        -DBL_MIN,
        DBL_MIN,
        DBL_MAX,
        -DBL_MAX,
        DBL_TRUE_MIN,
        -DBL_TRUE_MIN,
        std::nextafter(DBL_MIN, 0.0),
        -std::nextafter(DBL_MIN, 0.0),
    };
    const size_t fn = fast_in.size();
    auto dfi = cuda::make_buffer<double>(stream, pool, fn, cuda::no_init);
    auto dfo = cuda::make_buffer<double>(stream, pool, fn, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{fast_in}, cuda::std::span<double>{dfi.data(), fn}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(static_cast<int>(fn)),
        k_ufp64_from_double_ftz_test,
        dfi.data(),
        dfo.data(),
        static_cast<int>(fn)
    );
    std::vector<double> hfo(fn);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{dfo.data(), fn}, cuda::std::span<double>{hfo}
    );
    stream.sync();

    for (size_t i = 0; i < fn; ++i) {
        double expected = (std::fpclassify(fast_in[i]) == FP_SUBNORMAL) ? 0.0 : fast_in[i];
        EXPECT_EQ(double_ulp_diff(hfo[i], expected), 0ULL)
            << "ufp64::from_double_ftz(" << fast_in[i] << ") got=" << hfo[i];
    }
}

// ============================================================================
// Suite 3: Ported NVIDIA CCCL Gauss-Legendre Pi & Horner exp(x)
// ============================================================================

TEST(CcclVectors, GaussLegendrePiAndHornerExp) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // 1. 4-iteration Gauss-Legendre Pi (NVIDIA CCCL fpemu/pi.pass.cpp)
    std::vector<double> h_one = {1.0};
    auto d_one = cuda::make_buffer<double>(stream, pool, 1, cuda::no_init);
    auto d_nat = cuda::make_buffer<GaussLegendreOut>(stream, pool, 1, cuda::no_init);
    auto d_ufp = cuda::make_buffer<GaussLegendreOut>(stream, pool, 1, cuda::no_init);
    auto d_cccl = cuda::make_buffer<GaussLegendreOut>(stream, pool, 1, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_one}, cuda::std::span<double>{d_one.data(), 1}
    );

    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims(1), cuda::block_dims(1)),
        k_gauss_legendre_pi,
        d_one.data(),
        d_nat.data(),
        d_ufp.data(),
        d_cccl.data()
    );
    GaussLegendreOut h_nat{}, h_ufp{}, h_cccl{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const GaussLegendreOut>{d_nat.data(), 1},
        cuda::std::span<GaussLegendreOut>{&h_nat, 1}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const GaussLegendreOut>{d_ufp.data(), 1},
        cuda::std::span<GaussLegendreOut>{&h_ufp, 1}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const GaussLegendreOut>{d_cccl.data(), 1},
        cuda::std::span<GaussLegendreOut>{&h_cccl, 1}
    );
    stream.sync();

    constexpr double kPi = 3.14159265358979323846;
    auto check_pi = [&](const char* name, const GaussLegendreOut& r) {
        for (int k = 0; k < 4; ++k) {
            EXPECT_FALSE(r.gaps[k + 1] > r.gaps[k]) << name << " non-monotonic gap at iter " << k
                                                    << ": " << r.gaps[k] << " -> " << r.gaps[k + 1];
        }
        double rel_err = std::fabs(r.pi_val - kPi) / kPi;
        EXPECT_LE(rel_err, 1.0e-15) << name << " pi=" << r.pi_val << " rel_err=" << rel_err;
    };
    check_pi("native_double", h_nat);
    check_pi("uFP64", h_ufp);
    check_pi("CCCL_fp64emu_unpacked_mid", h_cccl);

    // 2. Degree-7 exp(x) Taylor Horner (NVIDIA CCCL fpemu/core_unpacked.pass.cpp)
    constexpr size_t nh = 257;
    std::vector<double> hx(nh);
    hx[0] = 0.23451432345642;  // Exact CCCL core_unpacked.pass.cpp value
    for (size_t i = 1; i < nh; ++i) {
        hx[i] = -2.0 + 4.0 * static_cast<double>(i - 1) / static_cast<double>(nh - 2);
    }
    auto dx = cuda::make_buffer<double>(stream, pool, nh, cuda::no_init);
    auto d_ho = cuda::make_buffer<CoreUnpackedOut>(stream, pool, nh, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{dx.data(), nh}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(static_cast<int>(nh)),
        k_cccl_horner_exp7,
        dx.data(),
        d_ho.data(),
        static_cast<int>(nh)
    );
    std::vector<CoreUnpackedOut> h_ho(nh);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CoreUnpackedOut>{d_ho.data(), nh},
        cuda::std::span<CoreUnpackedOut>{h_ho}
    );
    stream.sync();

    for (size_t i = 0; i < nh; ++i) {
        EXPECT_EQ(h_ho[i].poly7_ufp, h_ho[i].poly7_nat)
            << "horner exp7 at x=" << hx[i] << ": ufp=" << h_ho[i].poly7_ufp
            << " nat=" << h_ho[i].poly7_nat;
    }
}

// ============================================================================
// Suite 4: End-to-End Near-Cancelling Dot Products & Algebraic Invariants
// ============================================================================

TEST(CcclVectors, EndToEndCancellingDotsAndAlgebraicInvariants) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // 1. 16-element near-cancelling dot products through BFP64 and TC-FP64 (plus antisymmetry).
    // 4 warps = 64 dot products:
    //   warp 0: O(1) terms cancelling to O(1e-12)
    //   warp 1: negated X of warp 0 (tests exact sign antisymmetry: dot(x,w) + dot(-x,w) == 0)
    //   warp 2: O(1e33) high-exponent near-cancelling (inspired by CCCL fpmp/accuracy.pass.cpp)
    //   warp 3: negated X of warp 2
    constexpr int kWarps16 = 4;
    constexpr int kDots16 = kWarps16 * 16;
    std::vector<double> hX16(kDots16 * 16), hW16(kDots16 * 16);
    std::mt19937_64 rng(20261209ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> udist(-1.5, 1.5);

    for (int w_idx = 0; w_idx < 2; ++w_idx) {
        int warp = w_idx * 2;
        double scale = (w_idx == 0) ? 1.0 : 1.0e33;
        // One shared weight vector per warp (needed for TC-FP64 warp layout).
        std::vector<double> wvec(16);
        for (int k = 0; k < 16; ++k) {
            double v = udist(rng);
            if (std::fabs(v) < 0.25) v = (v >= 0.0) ? 0.5 : -0.5;
            wvec[k] = v;
        }
        for (int r = 0; r < 16; ++r) {
            int row = warp * 16 + r;
            int neg_row = (warp + 1) * 16 + r;
            // Construct cancelling pair structure: x[2j+1]*w[2j+1] ≈ -x[2j]*w[2j] + 1e-12 * scale
            for (int j = 0; j < 8; ++j) {
                double x0 = (0.5 + 0.5 * std::fabs(udist(rng))) * scale;
                double delta = 1.0e-12 * udist(rng) * scale;
                double x1 = (-x0 * wvec[2 * j] + delta) / wvec[2 * j + 1];
                hX16[row * 16 + 2 * j] = x0;
                hX16[row * 16 + 2 * j + 1] = x1;
                hX16[neg_row * 16 + 2 * j] = -x0;
                hX16[neg_row * 16 + 2 * j + 1] = -x1;
            }
            for (int k = 0; k < 16; ++k) {
                hW16[row * 16 + k] = wvec[k];
                hW16[neg_row * 16 + k] = wvec[k];
            }
        }
    }

    auto dX16 = cuda::make_buffer<double>(stream, pool, hX16.size(), cuda::no_init);
    auto dW16 = cuda::make_buffer<double>(stream, pool, hW16.size(), cuda::no_init);
    auto dBfp = cuda::make_buffer<double>(stream, pool, kDots16, cuda::no_init);
    auto dTc = cuda::make_buffer<double>(stream, pool, kDots16, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{hX16},
        cuda::std::span<double>{dX16.data(), hX16.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{hW16},
        cuda::std::span<double>{dW16.data(), hW16.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(kDots16),
        k_dot16_bfp64,
        dX16.data(),
        dW16.data(),
        dBfp.data(),
        kDots16
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(kWarps16 * 32),
        k_dot16_tc_fp64,
        dX16.data(),
        dW16.data(),
        dTc.data(),
        kWarps16
    );
    std::vector<double> hBfp(kDots16), hTc(kDots16);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{dBfp.data(), kDots16}, cuda::std::span<double>{hBfp}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{dTc.data(), kDots16}, cuda::std::span<double>{hTc}
    );
    stream.sync();

    const double eps64 = std::ldexp(1.0, -53);
    for (int r = 0; r < kDots16; ++r) {
        long double exact = 0.0L;
        long double cond = 0.0L;
        for (int k = 0; k < 16; ++k) {
            long double term = static_cast<long double>(hX16[r * 16 + k]) *
                               static_cast<long double>(hW16[r * 16 + k]);
            exact += term;
            cond += std::fabsl(term);
        }
        auto ref = static_cast<double>(exact);
        double bw_bfp =
            static_cast<double>(std::fabsl(static_cast<long double>(hBfp[r]) - exact) / cond) /
            eps64;
        double bw_tc =
            static_cast<double>(std::fabsl(static_cast<long double>(hTc[r]) - exact) / cond) /
            eps64;
        EXPECT_LE(bw_bfp, 8.0) << "BFP64 cancelling dot16 row=" << r << " got=" << hBfp[r]
                               << " ref=" << ref;
        EXPECT_LE(bw_tc, 8.0) << "TC-FP64 cancelling dot16 row=" << r << " got=" << hTc[r]
                              << " ref=" << ref;
    }
    // Check sign antisymmetry: dot(x, w) + dot(-x, w) ~ 0
    for (int w_idx = 0; w_idx < 2; ++w_idx) {
        int base_pos = w_idx * 2 * 16;
        int base_neg = (w_idx * 2 + 1) * 16;
        for (int r = 0; r < 16; ++r) {
            double cond = 0.0;
            for (int k = 0; k < 16; ++k) {
                cond += std::fabs(hX16[(base_pos + r) * 16 + k] * hW16[(base_pos + r) * 16 + k]);
            }
            EXPECT_LE(std::fabs(hBfp[base_pos + r] + hBfp[base_neg + r]) / (cond * eps64), 2.0)
                << "BFP64 antisymmetry failure at row=" << r;
            EXPECT_LE(std::fabs(hTc[base_pos + r] + hTc[base_neg + r]) / (cond * eps64), 2.0)
                << "TC-FP64 antisymmetry failure at row=" << r;
        }
    }

    // 2. 64-element near-cancelling dot products + linearity & antisymmetry through Ozaki-II CRT.
    // 6 warps = 96 dot products:
    //   warp 0: O(1) near-cancelling dot(x, w1)
    //   warp 1: negated dot(-x, w1)  (antisymmetry)
    //   warp 2: O(1) dot(x, w2)
    //   warp 3: O(1) dot(x, w1 + w2) (linearity)
    //   warp 4: O(1e33) high-exponent near-cancelling dot(x_hi, w1)
    //   warp 5: negated dot(-x_hi, w1)
    constexpr int kWarps64 = 6;
    constexpr int kDots64 = kWarps64 * 16;
    std::vector<double> hX64(kDots64 * 64), hW64(kWarps64 * 64);

    std::vector<double> w1(64), w2(64), w12(64);
    for (int k = 0; k < 64; ++k) {
        double a = udist(rng);
        double b = udist(rng);
        if (std::fabs(a) < 0.25) a = (a >= 0.0) ? 0.5 : -0.5;
        w1[k] = a;
        w2[k] = 0.5 * b;
        w12[k] = w1[k] + w2[k];
    }
    for (int k = 0; k < 64; ++k) {
        hW64[0 * 64 + k] = w1[k];
        hW64[1 * 64 + k] = w1[k];
        hW64[2 * 64 + k] = w2[k];
        hW64[3 * 64 + k] = w12[k];
        hW64[4 * 64 + k] = w1[k];
        hW64[5 * 64 + k] = w1[k];
    }
    for (int r = 0; r < 16; ++r) {
        for (int j = 0; j < 32; ++j) {
            double x0 = 0.5 + 0.5 * std::fabs(udist(rng));
            double delta = 1.0e-12 * udist(rng);
            double x1 = (-x0 * w1[2 * j] + delta) / w1[2 * j + 1];
            for (int warp : {0, 2, 3}) {
                hX64[(warp * 16 + r) * 64 + 2 * j] = x0;
                hX64[(warp * 16 + r) * 64 + 2 * j + 1] = x1;
            }
            hX64[(1 * 16 + r) * 64 + 2 * j] = -x0;
            hX64[(1 * 16 + r) * 64 + 2 * j + 1] = -x1;
            hX64[(4 * 16 + r) * 64 + 2 * j] = x0 * 1.0e33;
            hX64[(4 * 16 + r) * 64 + 2 * j + 1] = x1 * 1.0e33;
            hX64[(5 * 16 + r) * 64 + 2 * j] = -x0 * 1.0e33;
            hX64[(5 * 16 + r) * 64 + 2 * j + 1] = -x1 * 1.0e33;
        }
    }

    auto dX64 = cuda::make_buffer<double>(stream, pool, hX64.size(), cuda::no_init);
    auto dW64 = cuda::make_buffer<double>(stream, pool, hW64.size(), cuda::no_init);
    auto dOz = cuda::make_buffer<double>(stream, pool, kDots64, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{hX64},
        cuda::std::span<double>{dX64.data(), hX64.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{hW64},
        cuda::std::span<double>{dW64.data(), hW64.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(kWarps64 * 32),
        k_dot64_ozaki2,
        dX64.data(),
        dW64.data(),
        dOz.data(),
        kWarps64
    );
    std::vector<double> hOz(kDots64);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{dOz.data(), kDots64}, cuda::std::span<double>{hOz}
    );
    stream.sync();

    for (int warp = 0; warp < kWarps64; ++warp) {
        for (int r = 0; r < 16; ++r) {
            int row = warp * 16 + r;
            long double exact = 0.0L;
            long double cond = 0.0L;
            for (int k = 0; k < 64; ++k) {
                long double term = static_cast<long double>(hX64[row * 64 + k]) *
                                   static_cast<long double>(hW64[warp * 64 + k]);
                exact += term;
                cond += std::fabsl(term);
            }
            double bw =
                static_cast<double>(std::fabsl(static_cast<long double>(hOz[row]) - exact) / cond) /
                eps64;
            EXPECT_LE(bw, 2.0) << "Ozaki2 cancelling dot64 warp=" << warp << " row=" << r
                               << " got=" << hOz[row] << " ref=" << static_cast<double>(exact);
        }
    }
    // Check Ozaki2 exact antisymmetry and linearity invariants!
    for (int r = 0; r < 16; ++r) {
        double cond0 = 0.0, cond_lin = 0.0, cond4 = 0.0;
        for (int k = 0; k < 64; ++k) {
            double x = hX64[r * 64 + k];
            cond0 += std::fabs(x * w1[k]);
            cond_lin += std::fabs(x) * (std::fabs(w1[k]) + std::fabs(w2[k]));
            cond4 += std::fabs(hX64[(4 * 16 + r) * 64 + k] * w1[k]);
        }
        EXPECT_LE(std::fabs(hOz[0 * 16 + r] + hOz[1 * 16 + r]) / (cond0 * eps64), 1.0)
            << "Ozaki2 O(1) antisymmetry failure at row=" << r;
        EXPECT_LE(std::fabs(hOz[4 * 16 + r] + hOz[5 * 16 + r]) / (cond4 * eps64), 1.0)
            << "Ozaki2 O(1e33) antisymmetry failure at row=" << r;
        EXPECT_LE(
            std::fabs(hOz[3 * 16 + r] - (hOz[0 * 16 + r] + hOz[2 * 16 + r])) / (cond_lin * eps64),
            4.0
        ) << "Ozaki2 linearity failure at row="
          << r;
    }
}

__global__ void k_cccl_matrix_exact_baselines(
    const double* __restrict__ vals,
    int nv,
    double* __restrict__ out_pure,
    double* __restrict__ out_sf,
    double* __restrict__ out_ref
) {
    int idx = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    int total = nv * nv;
    if (idx >= total) return;
    double a = vals[idx / nv];
    double b = vals[idx % nv];
    ufp64_native pa = ufp64_native(a), pb = ufp64_native(b);
    uint64_t sa = softfloat::from_double(a), sb = softfloat::from_double(b);
    int base = idx * 4;
    out_pure[base + 0] = static_cast<double>(add(pa, pb));
    out_pure[base + 1] = static_cast<double>(mul(pa, pb));
    out_pure[base + 2] = static_cast<double>(div(pa, pb));
    out_pure[base + 3] = static_cast<double>(sqrt(pa));
    out_sf[base + 0] = softfloat::to_double(softfloat::add_inline(sa, sb));
    out_sf[base + 1] = softfloat::to_double(softfloat::mul_inline(sa, sb));
    out_sf[base + 2] = softfloat::to_double(softfloat::div_inline(sa, sb));
    out_sf[base + 3] = softfloat::to_double(softfloat::sqrt_inline(sa));
    out_ref[base + 0] = __dadd_rn(a, b);
    out_ref[base + 1] = __dmul_rn(a, b);
    out_ref[base + 2] = __ddiv_rn(a, b);
    out_ref[base + 3] = __dsqrt_rn(a);
}

TEST(CcclVectors, Ufp64PureAndSoftFloatSpecialMatrix) {
    const auto vals = cccl_special_values();
    const int nv = static_cast<int>(vals.size());
    const auto n_pairs = static_cast<std::size_t>(nv) * static_cast<std::size_t>(nv);
    const std::size_t n_out = n_pairs * 4;

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_vals = cuda::make_buffer<double>(stream, pool, vals.size(), cuda::no_init);
    auto d_pure = cuda::make_buffer<double>(stream, pool, n_out, cuda::no_init);
    auto d_sf = cuda::make_buffer<double>(stream, pool, n_out, cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, n_out, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{vals},
        cuda::std::span<double>{d_vals.data(), vals.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<128>(nv * nv),
        k_cccl_matrix_exact_baselines,
        d_vals.data(),
        nv,
        d_pure.data(),
        d_sf.data(),
        d_ref.data()
    );
    std::vector<double> hp(n_out), hs(n_out), hr(n_out);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_pure.data(), n_out}, cuda::std::span<double>{hp}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_sf.data(), n_out}, cuda::std::span<double>{hs}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), n_out}, cuda::std::span<double>{hr}
    );
    stream.sync();

    static constexpr const char* kOpNames[4] = {"add", "mul", "div", "sqrt"};
    for (int i = 0; i < nv; ++i) {
        for (int j = 0; j < nv; ++j) {
            std::size_t base = static_cast<std::size_t>(i * nv + j) * 4;
            for (int op = 0; op < 4; ++op) {
                expect_ieee_close(
                    hp[base + op], hr[base + op], 0ULL, kOpNames[op], vals[i], vals[j]
                );
                expect_ieee_close(
                    hs[base + op], hr[base + op], 0ULL, kOpNames[op], vals[i], vals[j]
                );
            }
        }
    }
}

static_assert(std::is_same_v<ufp64, basic_ufp64<ufp64_mode::pure>>);
static_assert(std::is_same_v<ufp64_native, basic_ufp64<ufp64_mode::native_fallback>>);
static_assert(std::is_same_v<ufp64_fast, basic_ufp64<ufp64_mode::fast>>);
static_assert(sizeof(ufp64) == 16 && alignof(ufp64) == 8);
static_assert(std::is_trivially_copyable_v<ufp64>);
static_assert(std::is_trivially_default_constructible_v<ufp64>);
static_assert(std::is_standard_layout_v<ufp64>);
static_assert(sizeof(ufp64_native) == 16 && alignof(ufp64_native) == 8);
static_assert(std::is_trivially_copyable_v<ufp64_native>);
static_assert(std::is_trivially_default_constructible_v<ufp64_native>);
static_assert(std::is_standard_layout_v<ufp64_native>);
static_assert(sizeof(ufp64_fast) == 16 && alignof(ufp64_fast) == 8);
static_assert(std::is_trivially_copyable_v<ufp64_fast>);
static_assert(std::is_trivially_default_constructible_v<ufp64_fast>);
static_assert(std::is_standard_layout_v<ufp64_fast>);

static_assert(std::numeric_limits<ufp64>::is_specialized);
static_assert(std::numeric_limits<ufp64>::is_iec559);
static_assert(std::numeric_limits<ufp64_native>::is_iec559);
static_assert(!std::numeric_limits<ufp64_fast>::is_iec559);
static_assert(std::numeric_limits<ufp64>::digits == std::numeric_limits<double>::digits);
static_assert(std::numeric_limits<ufp64_native>::digits == std::numeric_limits<double>::digits);
static_assert(std::numeric_limits<ufp64_fast>::digits == std::numeric_limits<double>::digits);
static_assert(
    std::numeric_limits<ufp64>::min_exponent == std::numeric_limits<double>::min_exponent
);
static_assert(
    std::numeric_limits<ufp64>::max_exponent == std::numeric_limits<double>::max_exponent
);
static_assert(std::numeric_limits<ufp64>::has_infinity);
static_assert(std::numeric_limits<ufp64>::has_quiet_NaN);
static_assert(!std::numeric_limits<ufp64>::has_signaling_NaN);

struct BasicUfp64ApiOut {
    double lim_min;
    double lim_max;
    double lim_lowest;
    double lim_eps;
    double lim_round_err;
    double lim_inf;
    double lim_qnan;
    double lim_denorm_min;
    int32_t i32_zero;
    int32_t i32_neg_zero;
    int32_t i32_min;
    int32_t i32_max;
    uint32_t u32_max;
    int64_t i64_min;
    int64_t i64_max;
    uint64_t u64_max;
    int bool_pos_zero;
    int bool_neg_zero;
    int bool_one;
    int bool_nan;
    double rt_i32_min;
    double rt_u32_max;
    double rt_i64_min;
    double rt_i64_max;
    double rt_u64_max;
    double rt_f32;
    double cross_mode_exact;
    double cross_mode_pure;
    double cross_mode_fast;
    double nan_to_i32;
    double inf_to_u32;
    double neg_to_u64;
};

template <typename T>
__host__ __device__ void fill_basic_ufp64_api_out(BasicUfp64ApiOut& o) {
    using Lim = std::numeric_limits<T>;
    o.lim_min = static_cast<double>(Lim::min());
    o.lim_max = static_cast<double>(Lim::max());
    o.lim_lowest = static_cast<double>(Lim::lowest());
    o.lim_eps = static_cast<double>(Lim::epsilon());
    o.lim_round_err = static_cast<double>(Lim::round_error());
    o.lim_inf = static_cast<double>(Lim::infinity());
    o.lim_qnan = static_cast<double>(Lim::quiet_NaN());
    o.lim_denorm_min = static_cast<double>(Lim::denorm_min());

    o.i32_zero = static_cast<int32_t>(T{0.0});
    o.i32_neg_zero = static_cast<int32_t>(T{-0.0});
    o.i32_min = static_cast<int32_t>(T{INT32_MIN});
    o.i32_max = static_cast<int32_t>(T{INT32_MAX});
    o.u32_max = static_cast<uint32_t>(T{UINT32_MAX});
    o.i64_min = static_cast<int64_t>(T{INT64_MIN});
    o.i64_max = static_cast<int64_t>(T{static_cast<double>(1ULL << 62)});
    o.u64_max = static_cast<uint64_t>(T{Lim::max()});

    o.bool_pos_zero = static_cast<bool>(T{0.0}) ? 1 : 0;
    o.bool_neg_zero = static_cast<bool>(T{-0.0}) ? 1 : 0;
    o.bool_one = static_cast<bool>(T{1.5}) ? 1 : 0;
    o.bool_nan = static_cast<bool>(Lim::quiet_NaN()) ? 1 : 0;

    o.rt_i32_min = static_cast<double>(T{INT32_MIN});
    o.rt_u32_max = static_cast<double>(T{UINT32_MAX});
    o.rt_i64_min = static_cast<double>(T{INT64_MIN});
    o.rt_i64_max = static_cast<double>(T{INT64_MAX});
    o.rt_u64_max = static_cast<double>(T{UINT64_MAX});
    o.rt_f32 = static_cast<double>(T{-3.25f});

    ufp64 x_exact{T{-42.5}};
    ufp64_native x_pure{x_exact};
    ufp64_fast x_fast{x_pure};
    o.cross_mode_exact = static_cast<double>(ufp64{x_fast});
    o.cross_mode_pure = static_cast<double>(ufp64_native{x_fast});
    o.cross_mode_fast = static_cast<double>(x_fast);

    o.nan_to_i32 = static_cast<double>(static_cast<int32_t>(Lim::quiet_NaN()));
    o.inf_to_u32 = static_cast<double>(static_cast<uint32_t>(Lim::infinity()));
    o.neg_to_u64 = static_cast<double>(static_cast<uint64_t>(T{-5.0}));
}

template <typename T>
__global__ void k_basic_ufp64_api(BasicUfp64ApiOut* out) {
    if (blockIdx.x == 0 && threadIdx.x == 0) {
        fill_basic_ufp64_api_out<T>(*out);
    }
}

void verify_basic_ufp64_api_out(const BasicUfp64ApiOut& o, bool is_fast, const char* label) {
    using D = std::numeric_limits<double>;
    EXPECT_EQ(double_to_bits(o.lim_min), double_to_bits(D::min())) << label;
    EXPECT_EQ(double_to_bits(o.lim_max), double_to_bits(D::max())) << label;
    EXPECT_EQ(double_to_bits(o.lim_lowest), double_to_bits(D::lowest())) << label;
    EXPECT_EQ(double_to_bits(o.lim_eps), double_to_bits(D::epsilon())) << label;
    EXPECT_EQ(double_to_bits(o.lim_round_err), double_to_bits(is_fast ? 1.0 : D::round_error()))
        << label;
    EXPECT_EQ(double_to_bits(o.lim_inf), double_to_bits(D::infinity())) << label;
    EXPECT_TRUE(std::isnan(o.lim_qnan)) << label;
    EXPECT_EQ(double_to_bits(o.lim_denorm_min), double_to_bits(D::denorm_min())) << label;

    EXPECT_EQ(o.i32_zero, 0) << label;
    EXPECT_EQ(o.i32_neg_zero, 0) << label;
    EXPECT_EQ(o.i32_min, INT32_MIN) << label;
    EXPECT_EQ(o.i32_max, INT32_MAX) << label;
    EXPECT_EQ(o.u32_max, UINT32_MAX) << label;
    EXPECT_EQ(o.i64_min, INT64_MIN) << label;
    EXPECT_EQ(o.i64_max, static_cast<int64_t>(1ULL << 62)) << label;
    EXPECT_EQ(o.u64_max, UINT64_MAX) << label;

    EXPECT_EQ(o.bool_pos_zero, 0) << label;
    EXPECT_EQ(o.bool_neg_zero, 0) << label;
    EXPECT_EQ(o.bool_one, 1) << label;
    EXPECT_EQ(o.bool_nan, 1) << label;

    EXPECT_EQ(double_to_bits(o.rt_i32_min), double_to_bits(static_cast<double>(INT32_MIN)))
        << label;
    EXPECT_EQ(double_to_bits(o.rt_u32_max), double_to_bits(static_cast<double>(UINT32_MAX)))
        << label;
    EXPECT_EQ(double_to_bits(o.rt_i64_min), double_to_bits(static_cast<double>(INT64_MIN)))
        << label;
    EXPECT_EQ(double_to_bits(o.rt_i64_max), double_to_bits(static_cast<double>(INT64_MAX)))
        << label;
    EXPECT_EQ(double_to_bits(o.rt_u64_max), double_to_bits(static_cast<double>(UINT64_MAX)))
        << label;
    EXPECT_EQ(double_to_bits(o.rt_f32), double_to_bits(-3.25)) << label;

    EXPECT_EQ(double_to_bits(o.cross_mode_exact), double_to_bits(-42.5)) << label;
    EXPECT_EQ(double_to_bits(o.cross_mode_pure), double_to_bits(-42.5)) << label;
    EXPECT_EQ(double_to_bits(o.cross_mode_fast), double_to_bits(-42.5)) << label;

    EXPECT_EQ(o.nan_to_i32, 0.0) << label;
    EXPECT_EQ(o.inf_to_u32, static_cast<double>(UINT32_MAX)) << label;
    EXPECT_EQ(o.neg_to_u64, 0.0) << label;
}

template <typename T>
void run_basic_ufp64_api_device(bool is_fast, const char* label) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<BasicUfp64ApiOut>(stream, pool, 1, cuda::no_init);
    cuda::launch(stream, cuda::distribute<32>(1), k_basic_ufp64_api<T>, d_out.data());
    BasicUfp64ApiOut h_out{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const BasicUfp64ApiOut>{d_out.data(), 1},
        cuda::std::span<BasicUfp64ApiOut>{&h_out, 1}
    );
    stream.sync();
    verify_basic_ufp64_api_out(h_out, is_fast, label);
}

}  // namespace

TEST(CcclVectors, BasicUfp64ClassLimitsAndConversions) {
    BasicUfp64ApiOut h_exact{};
    fill_basic_ufp64_api_out<ufp64>(h_exact);
    verify_basic_ufp64_api_out(h_exact, false, "host:ufp64");

    BasicUfp64ApiOut h_pure{};
    fill_basic_ufp64_api_out<ufp64_native>(h_pure);
    verify_basic_ufp64_api_out(h_pure, false, "host:ufp64_native");

    BasicUfp64ApiOut h_fast{};
    fill_basic_ufp64_api_out<ufp64_fast>(h_fast);
    verify_basic_ufp64_api_out(h_fast, true, "host:ufp64_fast");

    run_basic_ufp64_api_device<ufp64>(false, "dev:ufp64");
    run_basic_ufp64_api_device<ufp64_native>(false, "dev:ufp64_native");
    run_basic_ufp64_api_device<ufp64_fast>(true, "dev:ufp64_fast");
}
