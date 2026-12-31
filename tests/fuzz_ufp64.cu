// Structure-aware GPU differential fuzzer for ufp64, ufp64_fast, and (optionally) CCCL fp64emu.
//
// Complements the Lean 4 bit-exactness proofs by hammering the actual ptxas-compiled sm_120 SASS,
// hardware MUFU tables, and warp-collective __any_sync branches with:
//   - exact rounding-tie and tie +/- 1 ULP synthesis for mul/sqr/add/sub/fma/div/rcp/sqrt,
//   - FMA cancellation sweeps across cancellation depths 0..108 and exponent deltas -110..110,
//   - subnormal/overflow/zero/Inf/NaN boundary mutation,
//   - heterogeneous warp-divergence patterns (1..3 cold lanes mixed with hot lanes),
//   - direct unpacked representation invariant checks (ufp64_valid) on every intermediate result,
//   - 64-step unpacked register-program chains checked step-by-step against native FP64.
//
// Usage:
//   fuzz-ufp64 [--seconds N] [--rounds N] [--seed S] [--target ufp64|ufp64_fast|cccl|all]
//              [--blocks B] [--threads T]

#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/ufp64.cuh>
#include "benchmarks/baselines/mesa_float64.cuh"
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

#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <string>
#include <vector>

using namespace fp64_emu;

namespace {

enum OpKind : int {
    kOpAdd = 0,
    kOpSub = 1,
    kOpAddCancelling = 2,
    kOpMul = 3,
    kOpSqr = 4,
    kOpFma = 5,
    kOpDiv = 6,
    kOpRcp = 7,
    kOpSqrt = 8,
    kOpRsqrt = 9,
    kNumOps = 10,
    kNumExactOps = 9,  // all except rsqrt
};

const char* op_name(int op) {
    switch (op) {
        case kOpAdd:
            return "add";
        case kOpSub:
            return "sub";
        case kOpAddCancelling:
            return "add_cancelling";
        case kOpMul:
            return "mul";
        case kOpSqr:
            return "sqr";
        case kOpFma:
            return "fma";
        case kOpDiv:
            return "div";
        case kOpRcp:
            return "rcp";
        case kOpSqrt:
            return "sqrt";
        case kOpRsqrt:
            return "rsqrt";
        case 100:
            return "chain_step";
        case 101:
            return "invariant";
        case 200:
            return "fma_presplit";
        case 201:
            return "directed_rn_rz_rd_ru";
        case 202:
            return "conversions";
        case 203:
            return "comparisons";
        case 204:
            return "rounding_rem";
        default:
            return "unknown";
    }
}

enum CoverageBits : uint32_t {
    kCovNormal = 1u << 0,
    kCovSubnormalIn = 1u << 1,
    kCovSubnormalOut = 1u << 2,
    kCovZeroOut = 1u << 3,
    kCovNegZeroOut = 1u << 4,
    kCovInfOut = 1u << 5,
    kCovNaNOut = 1u << 6,
    kCovExactTie = 1u << 7,
    kCovDeepCancel = 1u << 8,
    kCovBoundary2p61 = 1u << 9,
    kCovHeteroWarp = 1u << 10,
    kCovOverflow = 1u << 11,
};

struct FuzzFailure {
    uint32_t found;
    uint32_t kind;       // 0 = value mismatch, 1 = ufp64 representation invariant violation
    uint32_t target_id;  // 0 = ufp64, 1 = ufp64_fast, 2 = cccl
    int32_t op;
    int32_t strategy;
    uint32_t tid;
    uint32_t lane;
    int32_t step;
    uint64_t a_bits;
    uint64_t b_bits;
    uint64_t c_bits;
    uint64_t got_bits;
    uint64_t ref_bits;
    int64_t raw_m;
    uint32_t raw_exp_bits;
    uint32_t inv_reason;
};

const char* target_id_name(uint32_t id) {
    switch (id) {
        case 0u:
            return "ufp64";
        case 1u:
            return "ufp64_fast";
        case 2u:
            return "cccl";
        case 3u:
            return "ufp64_native";
        case 4u:
            return "softfloat";
        case 5u:
            return "mesa";
        default:
            return "unknown";
    }
}

__device__ __forceinline__ uint64_t splitmix64(uint64_t& s) {
    s += 0x9E3779B97F4A7C15ULL;
    uint64_t z = s;
    z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL;
    z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL;
    return z ^ (z >> 31);
}

__device__ __forceinline__ double bits_to_f64(uint64_t u) {
    return __longlong_as_double(static_cast<long long>(u));
}

__device__ __forceinline__ uint64_t f64_to_bits(double d) {
    return static_cast<uint64_t>(__double_as_longlong(d));
}

// Verify the proved Lean unpacked representation invariant on raw (m, exp).
// Returns 0 if valid, or a non-zero reason code on violation.
__device__ uint32_t check_ufp64_invariant(ufp64 v) {
    // NaN: exponent is NaN, mantissa is ignored.
    if (v.exp != v.exp) return 0u;

    int64_t s64 = v.m >> 63;
    auto mag = static_cast<uint64_t>((v.m ^ s64) - s64);
    if ((mag & 0xFFULL) != 0ULL) return 1u;
    if (mag < (1ULL << 60) || mag > (1ULL << 61)) return 2u;

    if (v.exp == -detail::unpacked::kInf || v.exp == detail::unpacked::kInf) return 0u;

    // Finite exponent must be an exact integer in [-1075, 1023] (e = -1075 with |m| = 2^61
    // represents +/-DBL_TRUE_MIN, matching Ufp64.Valid in Spec.lean).
    float tr = truncf(v.exp);
    if (tr != v.exp) return 3u;
    int e = static_cast<int>(v.exp);
    if (e < -1075 || e > 1023) return 4u;

    // If |m| == 2^61, effective exponent is e + 1, which must not exceed 1023.
    if (mag == (1ULL << 61) && e >= 1023) return 5u;

    // Normalized subnormal: exact binary64 value means low (-1022 - e) + 8 bits of mag are zero.
    if (e < -1022) {
        int shift = (-1022 - e) + 8;
        if (shift >= 64) return 6u;
        uint64_t mask = (1ULL << shift) - 1ULL;
        if ((mag & mask) != 0ULL) return 7u;
    }
    return 0u;
}

__device__ __forceinline__ bool bits_match_exact(double got, double ref) {
    if (isnan(got) || isnan(ref)) return isnan(got) && isnan(ref);
    return f64_to_bits(got) == f64_to_bits(ref);
}

// Monotonic IEEE-754 ULP distance: NaN matches NaN; otherwise same sign and encodings at most
// max_ulp apart (so 1-ULP approximate emulators may cross DBL_MAX <-> Inf or 0 <-> min_subnormal
// by 1 ULP, matching within_ulp in test_edge_cases.cu).
__device__ __forceinline__ bool bits_within_ulp(double got, double ref, uint64_t max_ulp) {
    if (isnan(got) || isnan(ref)) return isnan(got) && isnan(ref);
    uint64_t g = f64_to_bits(got);
    uint64_t r = f64_to_bits(ref);
    if (((g ^ r) >> 63) != 0ULL) return false;
    uint64_t diff = (g > r) ? (g - r) : (r - g);
    return diff <= max_ulp;
}

// Exact 106-bit check of |got - a^(-1/2)| <= max_ulp * ULP(exact) (avoids the up-to-1.5-ULP
// double-rounding error of computing 1.0 / sqrt(a) in binary64).
__device__ bool rsqrt_within_ulp(double a, double got, uint64_t max_ulp) {
    if (isnan(a)) return isnan(got);
    if (a == 0.0) {
        // rsqrt(+0) = +Inf, rsqrt(-0) = -Inf
        uint64_t expected = (f64_to_bits(a) & 0x8000000000000000ULL) | 0x7FF0000000000000ULL;
        return f64_to_bits(got) == expected;
    }
    if (a < 0.0) return isnan(got);
    if (isinf(a)) return f64_to_bits(got) == 0ULL;  // rsqrt(+Inf) = +0.0
    if (isnan(got) || isinf(got) || got <= 0.0) return false;

    // Normalize a to a' = a * 2^(-2k) in [1, 4), so exact a'^(-1/2) lies in (0.5, 1].
    int ea = 0;
    (void)frexp(a, &ea);  // a = m * 2^ea, m in [0.5, 1)
    int e_unbiased = ea - 1;
    int k = (e_unbiased >= 0) ? (e_unbiased / 2) : ((e_unbiased - 1) / 2);
    double ap = ldexp(a, -2 * k);

    uint64_t g_bits = f64_to_bits(got);
    uint64_t lo_bits = (g_bits > max_ulp) ? (g_bits - max_ulp) : 0ULL;
    uint64_t hi_bits = g_bits + max_ulp;
    double y_lo = ldexp(bits_to_f64(lo_bits), k);
    double y_hi = ldexp(bits_to_f64(hi_bits), k);

    auto prod_minus_one = [](double ap_val, double y) -> double {
        // Compute ap_val * y^2 - 1 with 106-bit accuracy via TwoProd.
        double p_hi = __dmul_rn(y, y);
        double p_lo = __fma_rn(y, y, -p_hi);
        double q_hi = __dmul_rn(ap_val, p_hi);
        double q_lo = __fma_rn(ap_val, p_hi, -q_hi);
        double r_hi = __dadd_rn(q_hi, -1.0);
        return __dadd_rn(r_hi, __fma_rn(ap_val, p_lo, q_lo));
    };
    return prod_minus_one(ap, y_lo) <= 0.0 && prod_minus_one(ap, y_hi) >= 0.0;
}

__device__ double eval_native_op(int op, double a, double b, double c) {
    switch (op) {
        case kOpAdd:
        case kOpAddCancelling:
            return __dadd_rn(a, b);
        case kOpSub:
            return __dadd_rn(a, -b);
        case kOpMul:
            return __dmul_rn(a, b);
        case kOpSqr:
            return __dmul_rn(a, a);
        case kOpFma:
            return __fma_rn(a, b, c);
        case kOpDiv:
            return __ddiv_rn(a, b);
        case kOpRcp:
            return __ddiv_rn(1.0, a);
        case kOpSqrt:
            return __dsqrt_rn(a);
        case kOpRsqrt:
            return __ddiv_rn(1.0, __dsqrt_rn(a));
        default:
            return 0.0;
    }
}

__device__ ufp64 eval_ufp64_op(int op, ufp64 a, ufp64 b, ufp64 c) {
    switch (op) {
        case kOpAdd:
            return add(a, b);
        case kOpSub:
            return sub(a, b);
        case kOpAddCancelling:
            return add_cancelling(a, b);
        case kOpMul:
            return mul(a, b);
        case kOpSqr:
            return sqr(a);
        case kOpFma:
            return fma(a, b, c);
        case kOpDiv:
            return div(a, b);
        case kOpRcp:
            return rcp(a);
        case kOpSqrt:
            return sqrt(a);
        case kOpRsqrt:
            return rsqrt(a);
        default:
            return a;
    }
}

__device__ ufp64_native
eval_ufp64_native_op(int op, ufp64_native a, ufp64_native b, ufp64_native c) {
    switch (op) {
        case kOpAdd:
            return add(a, b);
        case kOpSub:
            return sub(a, b);
        case kOpAddCancelling:
            return add_cancelling(a, b);
        case kOpMul:
            return mul(a, b);
        case kOpSqr:
            return sqr(a);
        case kOpFma:
            return fma(a, b, c);
        case kOpDiv:
            return div(a, b);
        case kOpRcp:
            return rcp(a);
        case kOpSqrt:
            return sqrt(a);
        case kOpRsqrt:
            return rsqrt(a);
        default:
            return a;
    }
}

__device__ uint64_t eval_softfloat_op(int op, uint64_t a, uint64_t b, uint64_t c) {
    switch (op) {
        case kOpAdd:
            return softfloat::add_inline(a, b);
        case kOpSub:
            return softfloat::sub_inline(a, b);
        case kOpMul:
            return softfloat::mul_inline(a, b);
        case kOpSqr:
            return softfloat::mul_inline(a, a);
        case kOpFma:
            return softfloat::fma_inline(a, b, c);
        case kOpDiv:
            return softfloat::div_inline(a, b);
        case kOpRcp:
            return softfloat::div_inline(0x3FF0000000000000ULL, a);
        case kOpSqrt:
            return softfloat::sqrt_inline(a);
        default:
            return a;
    }
}

__device__ uint64_t eval_mesa_op(int op, uint64_t a, uint64_t b) {
    switch (op) {
        case kOpAdd:
            return mesa_f64::fadd64(a, b);
        case kOpSub:
            return mesa_f64::fsub64(a, b);
        case kOpMul:
            return mesa_f64::fmul64(a, b);
        case kOpSqr:
            return mesa_f64::fmul64(a, a);
        case kOpSqrt:
            return mesa_f64::fsqrt64(a);
        default:
            return a;
    }
}

__device__ ufp64_fast eval_ufp64_fast_op(int op, ufp64_fast a, ufp64_fast b, ufp64_fast c) {
    switch (op) {
        case kOpAdd:
        case kOpAddCancelling:
            return add(a, b);
        case kOpSub:
            return sub(a, b);
        case kOpMul:
            return mul(a, b);
        case kOpSqr:
            return sqr(a);
        case kOpFma:
            return fma(a, b, c);
        case kOpDiv:
            return div(a, b);
        case kOpRcp:
            return rcp(a);
        case kOpSqrt:
            return sqrt(a);
        case kOpRsqrt:
            return rsqrt(a);
        default:
            return a;
    }
}

__device__ constexpr uint64_t kBoundarySeeds[] = {
    0x0000000000000000ULL,  // +0.0
    0x8000000000000000ULL,  // -0.0
    0x0000000000000001ULL,  // +min subnormal (2^-1074)
    0x8000000000000001ULL,  // -min subnormal
    0x000FFFFFFFFFFFFFULL,  // +max subnormal
    0x800FFFFFFFFFFFFFULL,  // -max subnormal
    0x0010000000000000ULL,  // +min normal (2^-1022)
    0x8010000000000000ULL,  // -min normal
    0x0010000000000001ULL,  // +min normal + 1 ULP
    0x3CA0000000000000ULL,  // 2^-53
    0x3CB0000000000000ULL,  // 2^-52
    0x3FEFFFFFFFFFFFFFULL,  // 1.0 - 1 ULP
    0x3FF0000000000000ULL,  // +1.0
    0xBFF0000000000000ULL,  // -1.0
    0x3FF0000000000001ULL,  // 1.0 + 1 ULP
    0x3FFFFFFFFFFFFFFFULL,  // 2.0 - 1 ULP
    0xBFFFFFFFFFFFFFFFULL,  // -2.0 + 1 ULP
    0x4000000000000000ULL,  // +2.0
    0xC000000000000000ULL,  // -2.0
    0x4330000000000000ULL,  // 2^52
    0x4340000000000000ULL,  // 2^53
    0x5FF0000000000000ULL,  // 2^512
    0x1FF0000000000000ULL,  // 2^-512
    0x7FEFFFFFFFFFFFFFULL,  // +DBL_MAX
    0xFFEFFFFFFFFFFFFFULL,  // -DBL_MAX
    0x7FF0000000000000ULL,  // +Inf
    0xFFF0000000000000ULL,  // -Inf
    0x7FF8000000000000ULL,  // +qNaN
    0xFFF8000000000001ULL,  // -qNaN with payload
    0x7FF0000000000001ULL,  // sNaN
};
constexpr int kNumBoundarySeeds =
    static_cast<int>(sizeof(kBoundarySeeds) / sizeof(kBoundarySeeds[0]));

// Mutate a boundary seed or synthesize structured adversarial mantissa/exponent.
__device__ double fuzz_boundary_double(uint64_t& rng) {
    uint64_t r = splitmix64(rng);
    uint64_t bits = kBoundarySeeds[r % kNumBoundarySeeds];
    auto mut = static_cast<uint32_t>((r >> 16) % 8);
    if (mut == 0) {
        return bits_to_f64(bits);
    } else if (mut == 1) {
        // Flip 1 random bit.
        bits ^= 1ULL << (splitmix64(rng) & 63u);
    } else if (mut == 2) {
        // Flip 2 random bits.
        uint64_t q = splitmix64(rng);
        bits ^= (1ULL << (q & 63u)) ^ (1ULL << ((q >> 8) & 63u));
    } else if (mut == 3) {
        // Small ULP nudge (+/- 1..8) preserving finite/subnormal class.
        int64_t delta = static_cast<int64_t>(splitmix64(rng) % 17) - 8;
        bits = static_cast<uint64_t>(static_cast<int64_t>(bits) + delta);
    } else if (mut == 4) {
        // Long runs of 0s/1s in mantissa with extreme exponent.
        uint64_t q = splitmix64(rng);
        uint64_t sign = (q & 1ULL) << 63;
        uint64_t exp = (q >> 1) % 2048;
        uint64_t k = (q >> 16) % 52;
        uint64_t frac = ((q >> 24) & 1ULL) ? ((1ULL << k) - 1ULL) : (~((1ULL << k) - 1ULL));
        bits = sign | (exp << 52) | (frac & 0x000FFFFFFFFFFFFFULL);
    } else if (mut == 5) {
        // Subnormal with arbitrary leading-zero count.
        uint64_t q = splitmix64(rng);
        uint64_t sign = (q & 1ULL) << 63;
        uint64_t lz = (q >> 1) % 52;
        uint64_t frac = (1ULL << lz) | (splitmix64(rng) & ((1ULL << lz) - 1ULL));
        bits = sign | (frac & 0x000FFFFFFFFFFFFFULL);
    } else if (mut == 6) {
        // Near-overflow or near-underflow normal.
        uint64_t q = splitmix64(rng);
        uint64_t sign = (q & 1ULL) << 63;
        uint64_t exp = ((q >> 1) & 1ULL) ? (2046ULL - ((q >> 2) % 12)) : (1ULL + ((q >> 2) % 12));
        uint64_t frac = splitmix64(rng) & 0x000FFFFFFFFFFFFFULL;
        bits = sign | (exp << 52) | frac;
    } else {
        // Completely uniform 64-bit pattern.
        bits = splitmix64(rng);
    }
    return bits_to_f64(bits);
}

// Synthesize normal double in a controlled exponent window with structured or random mantissa.
__device__ double fuzz_normal_in_exp(uint64_t& rng, int exp_unbiased) {
    uint64_t r = splitmix64(rng);
    uint64_t sign = (r & 1ULL) << 63;
    int biased = exp_unbiased + 1023;
    if (biased < 1) biased = 1;
    if (biased > 2046) biased = 2046;
    uint64_t frac;
    switch ((r >> 1) % 5) {
        case 0:
            frac = 0ULL;
            break;
        case 1:
            frac = 0x000FFFFFFFFFFFFFULL;
            break;
        case 2:
            frac = 1ULL << ((r >> 8) % 52);
            break;
        case 3:
            frac = (~(1ULL << ((r >> 8) % 52))) & 0x000FFFFFFFFFFFFFULL;
            break;
        default:
            frac = splitmix64(rng) & 0x000FFFFFFFFFFFFFULL;
            break;
    }
    return bits_to_f64(sign | (static_cast<uint64_t>(biased) << 52) | frac);
}

// Synthesize targeted inputs designed to hit exact rounding ties, deep cancellations,
// near-midpoints, and boundary normalizations for a given operation.
__device__ void synth_triple_for_strategy(
    int strategy,
    int op,
    uint64_t& rng,
    int lane,
    double& a,
    double& b,
    double& c,
    uint32_t& cov
) {
    uint64_t r = splitmix64(rng);
    if (strategy == 0) {
        // Exact tie and near-midpoint synthesis tailored to each op (kCovExactTie is set from the
        // actual TwoSum/TwoProd remainder in k_fuzz_ufp64_ops, not here).
        int e0 = static_cast<int>(r % 1900) - 950;
        if ((r >> 16) % 5 == 0)
            e0 = -1022 + static_cast<int>((r >> 20) % 10) - 5;                // subnormal edge
        if ((r >> 16) % 5 == 1) e0 = 1018 + static_cast<int>((r >> 20) % 6);  // overflow edge

        if (op == kOpAdd || op == kOpSub || op == kOpAddCancelling) {
            a = fuzz_normal_in_exp(rng, e0);
            int mode = static_cast<int>((r >> 24) % 4);
            if (mode == 0) {
                // Exact midpoint or +/- 1 ULP at shift diff n in [1, 56].
                int n = 1 + static_cast<int>((r >> 28) % 56);
                uint64_t ab = f64_to_bits(a);
                int aexp = static_cast<int>((ab >> 52) & 0x7FFu) - 1023;
                int bexp = aexp - n;
                if (bexp >= -1022 && bexp <= 1023) {
                    // Exact half-ULP of a is 1.0 * 2^(aexp - 53) = 1.0 * 2^(bexp + n - 53).
                    // Place leading 1 at bexp so b = (1 + eps) * 2^bexp lands right on a's
                    // half-ULP!
                    uint64_t sign_b = ((r >> 36) & 1ULL) << 63;
                    int64_t nudge = static_cast<int64_t>((r >> 37) % 5) - 2;
                    uint64_t bbits = sign_b | (static_cast<uint64_t>(bexp + 1023) << 52);
                    bbits = static_cast<uint64_t>(static_cast<int64_t>(bbits) + nudge);
                    b = bits_to_f64(bbits);
                } else {
                    b = fuzz_boundary_double(rng);
                }
            } else if (mode == 1) {
                // Exact or near cancellation: b = -a + nudge ULP (or +a for sub).
                cov |= kCovDeepCancel;
                double base = (op == kOpSub) ? a : -a;
                int64_t nudge = static_cast<int64_t>((r >> 28) % 9) - 4;
                b = bits_to_f64(
                    static_cast<uint64_t>(static_cast<int64_t>(f64_to_bits(base)) + nudge)
                );
            } else if (mode == 2) {
                // Cancellation that lands in subnormal range.
                cov |= kCovDeepCancel | kCovSubnormalOut;
                a = fuzz_normal_in_exp(rng, -1022 + static_cast<int>((r >> 28) % 4));
                double base = (op == kOpSub) ? a : -a;
                uint64_t delta = (splitmix64(rng) & 0xFFFULL);
                b = bits_to_f64(f64_to_bits(base) ^ delta);
            } else {
                // Opposite-sign operands with exponent diff 1 and mantissa near power-of-two
                // boundary.
                a = bits_to_f64(
                    ((r & 1ULL) << 63) | (static_cast<uint64_t>(e0 + 1023) << 52) |
                    (splitmix64(rng) & 0xFFULL)
                );
                b = bits_to_f64(
                    (((~r) & 1ULL) << 63) | (static_cast<uint64_t>(e0 + 1022) << 52) |
                    (0x000FFFFFFFFFFFFFULL - (splitmix64(rng) & 0xFFULL))
                );
            }
            c = fuzz_boundary_double(rng);
        } else if (op == kOpMul || op == kOpSqr) {
            // Craft operands whose product hits exact half-ULP ties (low 52 bits == 0, bit 52 ==
            // 1).
            int e1 = static_cast<int>((r >> 8) % 900) - 450;
            int e2 = static_cast<int>((r >> 20) % 900) - 450;
            if ((r >> 32) % 4 == 0) {
                // Subnormal product boundary: e1 + e2 in [-1076, -1020].
                e1 = -512;
                e2 = -564 + static_cast<int>((r >> 34) % 58);
            } else if ((r >> 32) % 4 == 1) {
                // Overflow boundary: e1 + e2 in [1020, 1026].
                e1 = 512;
                e2 = 508 + static_cast<int>((r >> 34) % 8);
            }
            // Choose short-precision factors (k bits + (54-k) bits) so 53rd bit is 1, tail is 0!
            int ka = 1 + static_cast<int>((r >> 40) % 26);
            int kb = 54 - ka;
            uint64_t ma = ((splitmix64(rng) & ((1ULL << (ka - 1)) - 1ULL)) << (53 - ka)) |
                          (1ULL << (53 - ka));
            uint64_t mb = ((splitmix64(rng) & ((1ULL << (kb - 1)) - 1ULL)) << (53 - kb)) |
                          (1ULL << (53 - kb));
            if (ka == 53) ma = splitmix64(rng);
            if (kb == 53) mb = splitmix64(rng);
            int64_t nudge = static_cast<int64_t>((r >> 48) % 3) - 1;
            uint64_t sa = (r & 1ULL) << 63;
            uint64_t sb = ((r >> 1) & 1ULL) << 63;
            a = bits_to_f64(
                sa | (static_cast<uint64_t>(e1 + 1023) << 52) |
                ((ma + nudge) & 0x000FFFFFFFFFFFFFULL)
            );
            b = bits_to_f64(
                sb | (static_cast<uint64_t>(e2 + 1023) << 52) | (mb & 0x000FFFFFFFFFFFFFULL)
            );
            c = 0.0;
        } else if (op == kOpFma) {
            // FMA cancellation and exponent-delta sweep: exact -(a*b) perturbed at bit depth d!
            cov |= kCovDeepCancel;
            int e1 = static_cast<int>((r >> 8) % 900) - 450;
            int e2 = static_cast<int>((r >> 20) % 900) - 450;
            if ((r >> 32) % 5 == 0) {
                e1 = -512;
                e2 = -520 + static_cast<int>((r >> 35) % 20);
            }
            a = fuzz_normal_in_exp(rng, e1);
            b = fuzz_normal_in_exp(rng, e2);
            double p = __dmul_rn(a, b);
            int mode = static_cast<int>((r >> 40) % 4);
            if (mode == 0) {
                // Near-exact cancellation of a*b + c (the exact pattern that breaks CCCL fma!).
                int64_t nudge = static_cast<int64_t>((r >> 44) % 9) - 4;
                c = bits_to_f64(
                    static_cast<uint64_t>(static_cast<int64_t>(f64_to_bits(-p)) + nudge)
                );
            } else if (mode == 1) {
                // Cancellation leaving residual at depth d in [1, 108] below a*b.
                int d = 1 + static_cast<int>((r >> 44) % 108);
                double err = __fma_rn(a, b, -p);  // exact low part of a*b
                double perturb = ldexp(fuzz_normal_in_exp(rng, 0), (e1 + e2) - d);
                c = __dadd_rn(-p, __dadd_rn(-err, perturb));
            } else if (mode == 2) {
                // Wide exponent delta n in [-110, 110] to test n <= 63 and n > 63 branches.
                int delta = static_cast<int>((r >> 44) % 221) - 110;
                int ec = (e1 + e2) + delta;
                c = fuzz_normal_in_exp(rng, ec);
            } else {
                // Exact tie on c + a*b where a*b sits at half-ULP of c.
                int shift = 53 + static_cast<int>((r >> 44) % 3) - 1;
                int ec = (e1 + e2) + shift;
                c = fuzz_normal_in_exp(rng, ec);
            }
        } else if (op == kOpDiv || op == kOpRcp) {
            int eb = static_cast<int>((r >> 8) % 1800) - 900;
            int eq = static_cast<int>((r >> 20) % 900) - 450;
            if ((r >> 32) % 4 == 0) {
                eb = 512;
                eq = -564 + static_cast<int>((r >> 34) % 58);  // subnormal quotient
            }
            b = fuzz_normal_in_exp(rng, eb);
            double q = fuzz_normal_in_exp(rng, eq);
            // Exact or half-ULP quotient target: a = q * b +/- nudge ULP.
            double prod = __dmul_rn(q, b);
            int64_t nudge = static_cast<int64_t>((r >> 40) % 7) - 3;
            a = bits_to_f64(static_cast<uint64_t>(static_cast<int64_t>(f64_to_bits(prod)) + nudge));
            if (op == kOpRcp) {
                // For rcp, also test values near 1/k and subnormal-producing large exponents.
                if ((r >> 44) & 1ULL)
                    a = fuzz_normal_in_exp(rng, 1020 + static_cast<int>((r >> 45) % 4));
            }
            c = 0.0;
        } else {
            // sqrt / rsqrt: exact squares, exact squares +/- 1 ULP, and near-midpoints.
            int es = static_cast<int>((r >> 8) % 900) - 450;
            double s = fabs(fuzz_normal_in_exp(rng, es));
            // Zero low 26 bits of s so s*s is exact in binary64, then nudge by -2..+2 ULP.
            uint64_t sb = f64_to_bits(s) & ~0x3FFFFFFULL;
            double exact_sq = __dmul_rn(bits_to_f64(sb), bits_to_f64(sb));
            int64_t nudge = static_cast<int64_t>((r >> 32) % 5) - 2;
            if ((r >> 36) % 4 == 0) {
                // Exact subnormal or near-2^61 mantissa (1.0 - 1 ULP, 2.0 - 1 ULP, min_subnormal).
                a = fuzz_boundary_double(rng);
            } else {
                a = bits_to_f64(
                    static_cast<uint64_t>(static_cast<int64_t>(f64_to_bits(exact_sq)) + nudge)
                );
            }
            b = 0.0;
            c = 0.0;
        }
    } else if (strategy == 1) {
        // Boundary and bit-flip mutation strategy.
        a = fuzz_boundary_double(rng);
        b = fuzz_boundary_double(rng);
        c = fuzz_boundary_double(rng);
    } else if (strategy == 2) {
        // Heterogeneous warp divergence: mix 1..3 cold/special lanes with normal hot lanes!
        cov |= kCovHeteroWarp;
        auto warp_pattern =
            static_cast<uint32_t>(__shfl_sync(0xFFFFFFFFu, static_cast<uint32_t>(r), 0));
        uint32_t hot_lane_mask = 1u << (warp_pattern & 31u);
        if ((warp_pattern >> 5) & 1u) hot_lane_mask |= 1u << ((warp_pattern >> 6) & 31u);
        if ((warp_pattern >> 11) & 1u) hot_lane_mask |= 1u << ((warp_pattern >> 12) & 31u);
        bool is_cold_lane = ((hot_lane_mask >> lane) & 1u) != 0u;
        if ((warp_pattern >> 17) % 4 == 0) is_cold_lane = ((lane & 1) == 0);  // checkerboard
        if (is_cold_lane) {
            a = fuzz_boundary_double(rng);
            b = fuzz_boundary_double(rng);
            c = fuzz_boundary_double(rng);
        } else {
            // Hot lane in normal range [2^-200, 2^200] that would take the fast path alone,
            // forced onto the warp-collective cold path by the sibling cold lane(s).
            int ea = static_cast<int>((r >> 8) % 200) - 100;
            int eb = static_cast<int>((r >> 16) % 200) - 100;
            int ec = static_cast<int>((r >> 24) % 200) - 100;
            a = fuzz_normal_in_exp(rng, ea);
            b = fuzz_normal_in_exp(rng, eb);
            c = fuzz_normal_in_exp(rng, ec);
        }
    } else {
        // Clustered exponents + random mantissas + boundary mixes.
        int base_e = static_cast<int>((r >> 8) % 1900) - 950;
        a = fuzz_normal_in_exp(rng, base_e + static_cast<int>((r >> 20) % 7) - 3);
        b = fuzz_normal_in_exp(rng, base_e + static_cast<int>((r >> 24) % 7) - 3);
        c = fuzz_normal_in_exp(rng, base_e + static_cast<int>((r >> 28) % 7) - 3);
    }
}

__device__ void record_coverage(uint32_t& cov, double a, double b, double got, ufp64 raw) {
    uint64_t ab = f64_to_bits(a), bb = f64_to_bits(b), gb = f64_to_bits(got);
    auto ae = static_cast<uint32_t>((ab >> 52) & 0x7FFu);
    auto be = static_cast<uint32_t>((bb >> 52) & 0x7FFu);
    auto ge = static_cast<uint32_t>((gb >> 52) & 0x7FFu);
    if ((ae == 0u && (ab & 0x000FFFFFFFFFFFFFULL) != 0ULL) ||
        (be == 0u && (bb & 0x000FFFFFFFFFFFFFULL) != 0ULL)) {
        cov |= kCovSubnormalIn;
    }
    if (ge == 0u) {
        if ((gb & 0x000FFFFFFFFFFFFFULL) != 0ULL) {
            cov |= kCovSubnormalOut;
        } else {
            cov |= kCovZeroOut;
            if ((gb >> 63) != 0ULL) cov |= kCovNegZeroOut;
        }
    } else if (ge == 0x7FFu) {
        if ((gb & 0x000FFFFFFFFFFFFFULL) != 0ULL) {
            cov |= kCovNaNOut;
        } else {
            cov |= kCovInfOut;
            if (ae != 0x7FFu && be != 0x7FFu) cov |= kCovOverflow;
        }
    } else {
        cov |= kCovNormal;
    }
    int64_t s64 = raw.m >> 63;
    auto mag = static_cast<uint64_t>((raw.m ^ s64) - s64);
    if (mag == (1ULL << 61)) cov |= kCovBoundary2p61;
}

__device__ void record_failure(
    FuzzFailure* out,
    uint32_t kind,
    uint32_t target_id,
    int32_t op,
    int32_t strategy,
    uint32_t tid,
    uint32_t lane,
    int32_t step,
    double a,
    double b,
    double c,
    double got,
    double ref,
    ufp64 raw,
    uint32_t inv_reason
) {
    if (atomicCAS(&out->found, 0u, 1u) == 0u) {
        out->kind = kind;
        out->target_id = target_id;
        out->op = op;
        out->strategy = strategy;
        out->tid = tid;
        out->lane = lane;
        out->step = step;
        out->a_bits = f64_to_bits(a);
        out->b_bits = f64_to_bits(b);
        out->c_bits = f64_to_bits(c);
        out->got_bits = f64_to_bits(got);
        out->ref_bits = f64_to_bits(ref);
        out->raw_m = raw.m;
        out->raw_exp_bits = __float_as_uint(raw.exp);
        out->inv_reason = inv_reason;
    }
}

// Kernel 1: Fuzz all 10 ufp64 operations across all 4 strategies + invariant checking.
__global__ void k_fuzz_ufp64_ops(
    uint64_t seed,
    uint64_t round_idx,
    int iters_per_thread,
    FuzzFailure* fail,
    uint32_t* cov_out
) {
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = seed ^ (round_idx * 0xD1B54A32D192ED03ULL) ^
                   (static_cast<uint64_t>(tid) * 0x9E3779B97F4A7C15ULL);
    uint32_t local_cov = 0u;

    // Pick warp-uniform strategy & op sequence so warps run lockstep through __any_sync paths.
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int it = 0; it < iters_per_thread; ++it) {
        int op = static_cast<int>((it + warp_id + round_idx) % kNumOps);
        double a = 0.0, b = 0.0, c = 0.0;
        synth_triple_for_strategy(strategy, op, rng, lane, a, b, c, local_cov);

        ufp64 ua = ufp64(a);
        ufp64 ub = ufp64(b);
        ufp64 uc = ufp64(c);
        ufp64 res = eval_ufp64_op(op, ua, ub, uc);

        uint32_t inv = check_ufp64_invariant(res);
        double got = static_cast<double>(res);
        double ref = eval_native_op(op, a, b, c);
        record_coverage(local_cov, a, b, got, res);
        // Set kCovExactTie only when an actual exact half-ULP tie occurs (exact TwoSum/TwoProd
        // remainder equals half an ULP of the finite normal rounded result).
        if (op == kOpAdd || op == kOpSub || op == kOpAddCancelling || op == kOpMul ||
            op == kOpSqr) {
            uint64_t rb = f64_to_bits(ref);
            uint32_t re = static_cast<uint32_t>((rb >> 52) & 0x7FFu);
            if (re > 54u && re < 2047u) {
                double rem = 0.0;
                if (op == kOpMul || op == kOpSqr) {
                    double bb = (op == kOpSqr) ? a : b;
                    rem = __fma_rn(a, bb, -ref);
                } else {
                    double bb = (op == kOpSub) ? -b : b;
                    double v = __dadd_rn(ref, -a);
                    rem = __dadd_rn(__dadd_rn(a, -__dadd_rn(ref, -v)), __dadd_rn(bb, -v));
                }
                uint64_t eb = f64_to_bits(rem) & 0x7FFFFFFFFFFFFFFFULL;
                if (eb != 0ULL && (eb & 0x000FFFFFFFFFFFFFULL) == 0ULL) {
                    uint32_t ee = static_cast<uint32_t>(eb >> 52);
                    const bool is_pow2 = ((rb & 0x000FFFFFFFFFFFFFULL) == 0ULL);
                    const bool opp = (((f64_to_bits(rem) ^ rb) >> 63) != 0ULL);
                    const uint32_t tie_exp = (is_pow2 && opp) ? (re - 54u) : (re - 53u);
                    if (ee == tie_exp) {
                        local_cov |= kCovExactTie;
                    }
                }
            }
        }

        if (inv != 0u) {
            record_failure(fail, 1u, 0u, op, strategy, tid, lane, it, a, b, c, got, ref, res, inv);
        }
        bool ok = (op == kOpRsqrt) ? rsqrt_within_ulp(a, got, 1ULL) : bits_match_exact(got, ref);
        if (!ok) {
            record_failure(fail, 0u, 0u, op, strategy, tid, lane, it, a, b, c, got, ref, res, 0u);
        }
    }
    atomicOr(cov_out, local_cov);
}

// Kernel 2: Fuzz 64-step unpacked register-program chains (checking invariant & bit-exactness at
// every step).
__global__ void k_fuzz_ufp64_chains(
    uint64_t seed,
    uint64_t round_idx,
    int chains_per_thread,
    FuzzFailure* fail,
    uint32_t* cov_out
) {
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = (seed + 0x5555555555555555ULL) ^ (round_idx * 0xBF58476D1CE4E5B9ULL) ^
                   (static_cast<uint64_t>(tid) * 0x94D049BB133111EBULL);
    uint32_t local_cov = 0u;
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int ch = 0; ch < chains_per_thread; ++ch) {
        double nat[8];
        ufp64 emu[8];
        for (int j = 0; j < 8; ++j) {
            double x = 0.0, dummy1 = 0.0, dummy2 = 0.0;
            synth_triple_for_strategy(strategy, kOpAdd, rng, lane, x, dummy1, dummy2, local_cov);
            nat[j] = x;
            emu[j] = ufp64(x);
        }

        // Warp-uniform op schedule with per-lane data so __any_sync mixes heterogeneous lanes!
        uint64_t sched_rng = seed ^ (round_idx * 0x100000001B3ULL) ^
                             (static_cast<uint64_t>(warp_id) * 0x9E3779B97F4A7C15ULL) ^
                             static_cast<uint64_t>(ch);
        for (int step = 0; step < 64; ++step) {
            uint64_t sr = splitmix64(sched_rng);
            int op = static_cast<int>(sr % kNumExactOps);
            int ix = static_cast<int>((sr >> 8) & 7u);
            int iy = static_cast<int>((sr >> 11) & 7u);
            int iz = static_cast<int>((sr >> 14) & 7u);
            int id = static_cast<int>((sr >> 17) & 7u);

            // Periodically inject cancellation: reg[iy] = -reg[ix] +/- nudge.
            if (((sr >> 20) & 7u) == 0u) {
                int64_t nudge = static_cast<int64_t>((splitmix64(rng) % 5)) - 2;
                double neg = bits_to_f64(
                    static_cast<uint64_t>(static_cast<int64_t>(f64_to_bits(-nat[ix])) + nudge)
                );
                nat[iy] = neg;
                emu[iy] = ufp64(neg);
                local_cov |= kCovDeepCancel;
            }

            double a = nat[ix], b = nat[iy], c = nat[iz];
            ufp64 res = eval_ufp64_op(op, emu[ix], emu[iy], emu[iz]);
            double ref = eval_native_op(op, a, b, c);
            double got = static_cast<double>(res);
            uint32_t inv = check_ufp64_invariant(res);
            record_coverage(local_cov, a, b, got, res);

            if (inv != 0u) {
                record_failure(
                    fail, 1u, 0u, op, strategy, tid, lane, step, a, b, c, got, ref, res, inv
                );
                break;
            }
            if (!bits_match_exact(got, ref)) {
                record_failure(
                    fail, 0u, 0u, op, strategy, tid, lane, step, a, b, c, got, ref, res, 0u
                );
                break;
            }
            nat[id] = ref;
            emu[id] = res;
        }
    }
    atomicOr(cov_out, local_cov);
}

// Kernel 3: Fuzz ufp64_fast against its documented ULP contract (1 ULP, 2 ULP for fma).
__global__ void k_fuzz_ufp64_fast(
    uint64_t seed,
    uint64_t round_idx,
    int iters_per_thread,
    FuzzFailure* fail,
    uint32_t* cov_out
) {
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = (seed + 0xAAAAAAAAAAAAAAAAULL) ^ (round_idx * 0x9E3779B97F4A7C15ULL) ^
                   (static_cast<uint64_t>(tid) * 0xBF58476D1CE4E5B9ULL);
    uint32_t local_cov = 0u;
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int it = 0; it < iters_per_thread; ++it) {
        int op = static_cast<int>((it + warp_id + round_idx) % kNumOps);
        double a = 0.0, b = 0.0, c = 0.0;
        synth_triple_for_strategy(strategy, op, rng, lane, a, b, c, local_cov);

        auto ua = ufp64_fast(a);
        auto ub = ufp64_fast(b);
        auto uc = ufp64_fast(c);
        ufp64_fast res = eval_ufp64_fast_op(op, ua, ub, uc);
        double got = static_cast<double>(res);
        double ref = eval_native_op(op, a, b, c);
        uint64_t tol = (op == kOpFma) ? 2ULL : 1ULL;
        bool ok =
            (op == kOpRsqrt) ? rsqrt_within_ulp(a, got, 1ULL) : bits_within_ulp(got, ref, tol);
        if (!ok) {
            ufp64 dummy = ufp64::from_raw(res.m, res.exp);
            record_failure(fail, 0u, 1u, op, strategy, tid, lane, it, a, b, c, got, ref, dummy, 0u);
        }
    }
    atomicOr(cov_out, local_cov);
}

// Kernel 5: Fuzz ufp64_native (native-fallback ablation) across all 10 ops + invariants.
__global__ void k_fuzz_ufp64_native_ops(
    uint64_t seed,
    uint64_t round_idx,
    int iters_per_thread,
    FuzzFailure* fail,
    uint32_t* cov_out
) {
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = seed ^ (round_idx * 0xD1B54A32D192ED03ULL) ^
                   (static_cast<uint64_t>(tid) * 0x9E3779B97F4A7C15ULL);
    uint32_t local_cov = 0u;
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int it = 0; it < iters_per_thread; ++it) {
        int op = static_cast<int>((it + warp_id + round_idx) % kNumOps);
        double a = 0.0, b = 0.0, c = 0.0;
        synth_triple_for_strategy(strategy, op, rng, lane, a, b, c, local_cov);

        ufp64_native res =
            eval_ufp64_native_op(op, ufp64_native(a), ufp64_native(b), ufp64_native(c));
        ufp64 raw = ufp64::from_raw(res.m, res.exp);
        uint32_t inv = check_ufp64_invariant(raw);
        double got = static_cast<double>(res);
        double ref = eval_native_op(op, a, b, c);
        record_coverage(local_cov, a, b, got, raw);

        if (inv != 0u) {
            record_failure(fail, 1u, 3u, op, strategy, tid, lane, it, a, b, c, got, ref, raw, inv);
        }
        bool ok = (op == kOpRsqrt) ? rsqrt_within_ulp(a, got, 1ULL) : bits_match_exact(got, ref);
        if (!ok) {
            record_failure(fail, 0u, 3u, op, strategy, tid, lane, it, a, b, c, got, ref, raw, 0u);
        }
    }
    atomicOr(cov_out, local_cov);
}

// Kernel 6: Fuzz 64-step unpacked ufp64_native register-program chains.
__global__ void k_fuzz_ufp64_native_chains(
    uint64_t seed,
    uint64_t round_idx,
    int chains_per_thread,
    FuzzFailure* fail,
    uint32_t* cov_out
) {
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = (seed + 0x5555555555555555ULL) ^ (round_idx * 0xBF58476D1CE4E5B9ULL) ^
                   (static_cast<uint64_t>(tid) * 0x94D049BB133111EBULL);
    uint32_t local_cov = 0u;
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int ch = 0; ch < chains_per_thread; ++ch) {
        double nat[8];
        ufp64_native emu[8];
        for (int j = 0; j < 8; ++j) {
            double x = 0.0, dummy1 = 0.0, dummy2 = 0.0;
            synth_triple_for_strategy(strategy, kOpAdd, rng, lane, x, dummy1, dummy2, local_cov);
            nat[j] = x;
            emu[j] = ufp64_native(x);
        }
        uint64_t sched_rng = seed ^ (round_idx * 0x100000001B3ULL) ^
                             (static_cast<uint64_t>(warp_id) * 0x9E3779B97F4A7C15ULL) ^
                             static_cast<uint64_t>(ch);
        for (int step = 0; step < 64; ++step) {
            uint64_t sr = splitmix64(sched_rng);
            int op = static_cast<int>(sr % kNumExactOps);
            int ix = static_cast<int>((sr >> 8) & 7u);
            int iy = static_cast<int>((sr >> 11) & 7u);
            int iz = static_cast<int>((sr >> 14) & 7u);
            int id = static_cast<int>((sr >> 17) & 7u);
            if (((sr >> 20) & 7u) == 0u) {
                int64_t nudge = static_cast<int64_t>((splitmix64(rng) % 5)) - 2;
                double neg = bits_to_f64(
                    static_cast<uint64_t>(static_cast<int64_t>(f64_to_bits(-nat[ix])) + nudge)
                );
                nat[iy] = neg;
                emu[iy] = ufp64_native(neg);
                local_cov |= kCovDeepCancel;
            }
            double a = nat[ix], b = nat[iy], c = nat[iz];
            ufp64_native res = eval_ufp64_native_op(op, emu[ix], emu[iy], emu[iz]);
            ufp64 raw = ufp64::from_raw(res.m, res.exp);
            double ref = eval_native_op(op, a, b, c);
            double got = static_cast<double>(res);
            uint32_t inv = check_ufp64_invariant(raw);
            record_coverage(local_cov, a, b, got, raw);
            if (inv != 0u) {
                record_failure(
                    fail, 1u, 3u, op, strategy, tid, lane, step, a, b, c, got, ref, raw, inv
                );
                break;
            }
            if (!bits_match_exact(got, ref)) {
                record_failure(
                    fail, 0u, 3u, op, strategy, tid, lane, step, a, b, c, got, ref, raw, 0u
                );
                break;
            }
            nat[id] = ref;
            emu[id] = res;
        }
    }
    atomicOr(cov_out, local_cov);
}

// Kernel 7: Fuzz Berkeley SoftFloat 3e exact ops (add, sub, mul, sqr, fma, div, rcp, sqrt).
__global__ void
k_fuzz_softfloat_ops(uint64_t seed, uint64_t round_idx, int iters_per_thread, FuzzFailure* fail) {
    static constexpr int kSfOps[8] = {
        kOpAdd, kOpSub, kOpMul, kOpSqr, kOpFma, kOpDiv, kOpRcp, kOpSqrt
    };
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = seed ^ (round_idx * 0xD1B54A32D192ED03ULL) ^
                   (static_cast<uint64_t>(tid) * 0x9E3779B97F4A7C15ULL);
    uint32_t dummy_cov = 0u;
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int it = 0; it < iters_per_thread; ++it) {
        int op = kSfOps[(it + warp_id + round_idx) % 8];
        double a = 0.0, b = 0.0, c = 0.0;
        synth_triple_for_strategy(strategy, op, rng, lane, a, b, c, dummy_cov);
        uint64_t res = eval_softfloat_op(op, f64_to_bits(a), f64_to_bits(b), f64_to_bits(c));
        double got = bits_to_f64(res);
        double ref = eval_native_op(op, a, b, c);
        if (!bits_match_exact(got, ref)) {
            record_failure(
                fail,
                0u,
                4u,
                op,
                strategy,
                tid,
                lane,
                it,
                a,
                b,
                c,
                got,
                ref,
                ufp64::from_raw(0, 0.0f),
                0u
            );
        }
    }
}

// Kernel 8: Fuzz Mesa float64.glsl exact ops (add, sub, mul, sqr, sqrt).
__global__ void
k_fuzz_mesa_ops(uint64_t seed, uint64_t round_idx, int iters_per_thread, FuzzFailure* fail) {
    static constexpr int kMesaOps[5] = {kOpAdd, kOpSub, kOpMul, kOpSqr, kOpSqrt};
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = seed ^ (round_idx * 0xD1B54A32D192ED03ULL) ^
                   (static_cast<uint64_t>(tid) * 0x9E3779B97F4A7C15ULL);
    uint32_t dummy_cov = 0u;
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int it = 0; it < iters_per_thread; ++it) {
        int op = kMesaOps[(it + warp_id + round_idx) % 5];
        double a = 0.0, b = 0.0, c = 0.0;
        synth_triple_for_strategy(strategy, op, rng, lane, a, b, c, dummy_cov);
        uint64_t res = eval_mesa_op(op, f64_to_bits(a), f64_to_bits(b));
        double got = bits_to_f64(res);
        double ref = eval_native_op(op, a, b, c);
        if (!bits_match_exact(got, ref)) {
            record_failure(
                fail,
                0u,
                5u,
                op,
                strategy,
                tid,
                lane,
                it,
                a,
                b,
                c,
                got,
                ref,
                ufp64::from_raw(0, 0.0f),
                0u
            );
        }
    }
}

// Kernel 9: Fuzz extended public ufp64 surface (fma_presplit_fast, directed rounding rz/rd/ru,
// conversions, comparisons including |m|=2^61 carry states, and rounding/remainder ops).
__global__ void
k_fuzz_ufp64_extended(uint64_t seed, uint64_t round_idx, int iters_per_thread, FuzzFailure* fail) {
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = seed ^ (round_idx * 0xF1357AEA2E62A9C5ULL) ^
                   (static_cast<uint64_t>(tid) * 0x9E3779B97F4A7C15ULL);
    uint32_t dummy_cov = 0u;
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int it = 0; it < iters_per_thread; ++it) {
        int kind = (it + static_cast<int>(warp_id + round_idx)) % 5;
        double a = 0.0, b = 0.0, c = 0.0;
        if (kind == 0) {
            // fma_presplit (fast path + zero/mul/fallback out-of-line paths) against __fma_rn.
            synth_triple_for_strategy(strategy, kOpFma, rng, lane, a, b, c, dummy_cov);
            ufp64 ua(a), ub(b), uc(c);
            int32_t a0 = static_cast<int32_t>(ua.m);
            int32_t a1 = static_cast<int32_t>((ua.m + 0x80000000LL) >> 32);
            float a_exp4 = __fadd_rn(ua.exp, 4.0f);
            int32_t b0 = static_cast<int32_t>(ub.m);
            int32_t b1 = static_cast<int32_t>((ub.m + 0x80000000LL) >> 32);
            ufp64 res = fma_presplit(a0, a1, a_exp4, b0, b1, ub.exp, uc);
            uint32_t inv = check_ufp64_invariant(res);
            double got = static_cast<double>(res);
            double ref = __fma_rn(a, b, c);
            if (inv != 0u) {
                record_failure(
                    fail, 1u, 0u, 200, strategy, tid, lane, it, a, b, c, got, ref, res, inv
                );
            } else if (!bits_match_exact(got, ref)) {
                record_failure(
                    fail, 0u, 0u, 200, strategy, tid, lane, it, a, b, c, got, ref, res, 0u
                );
            }
        } else if (kind == 1) {
            // All 18 directed-rounding ops (add/sub/mul/fma/div/sqrt x rz/rd/ru).
            int sub_op = static_cast<int>(splitmix64(rng) % 18ULL);
            int base_op = (sub_op / 3 == 0)   ? kOpAdd
                          : (sub_op / 3 == 1) ? kOpSub
                          : (sub_op / 3 == 2) ? kOpMul
                          : (sub_op / 3 == 3) ? kOpFma
                          : (sub_op / 3 == 4) ? kOpDiv
                                              : kOpSqrt;
            synth_triple_for_strategy(strategy, base_op, rng, lane, a, b, c, dummy_cov);
            ufp64 ua(a), ub(b), uc(c);
            ufp64 res{};
            double ref = 0.0;
            switch (sub_op) {
                case 0:
                    res = add_rz(ua, ub);
                    ref = __dadd_rz(a, b);
                    break;
                case 1:
                    res = add_rd(ua, ub);
                    ref = __dadd_rd(a, b);
                    break;
                case 2:
                    res = add_ru(ua, ub);
                    ref = __dadd_ru(a, b);
                    break;
                case 3:
                    res = sub_rz(ua, ub);
                    ref = __dsub_rz(a, b);
                    break;
                case 4:
                    res = sub_rd(ua, ub);
                    ref = __dsub_rd(a, b);
                    break;
                case 5:
                    res = sub_ru(ua, ub);
                    ref = __dsub_ru(a, b);
                    break;
                case 6:
                    res = mul_rz(ua, ub);
                    ref = __dmul_rz(a, b);
                    break;
                case 7:
                    res = mul_rd(ua, ub);
                    ref = __dmul_rd(a, b);
                    break;
                case 8:
                    res = mul_ru(ua, ub);
                    ref = __dmul_ru(a, b);
                    break;
                case 9:
                    res = fma_rz(ua, ub, uc);
                    ref = __fma_rz(a, b, c);
                    break;
                case 10:
                    res = fma_rd(ua, ub, uc);
                    ref = __fma_rd(a, b, c);
                    break;
                case 11:
                    res = fma_ru(ua, ub, uc);
                    ref = __fma_ru(a, b, c);
                    break;
                case 12:
                    res = div_rz(ua, ub);
                    ref = __ddiv_rz(a, b);
                    break;
                case 13:
                    res = div_rd(ua, ub);
                    ref = __ddiv_rd(a, b);
                    break;
                case 14:
                    res = div_ru(ua, ub);
                    ref = __ddiv_ru(a, b);
                    break;
                case 15:
                    res = sqrt_rz(ua);
                    ref = __dsqrt_rz(a);
                    break;
                case 16:
                    res = sqrt_rd(ua);
                    ref = __dsqrt_rd(a);
                    break;
                default:
                    res = sqrt_ru(ua);
                    ref = __dsqrt_ru(a);
                    break;
            }
            uint32_t inv = check_ufp64_invariant(res);
            double got = static_cast<double>(res);
            if (inv != 0u) {
                record_failure(
                    fail, 1u, 0u, 201, strategy, tid, lane, it, a, b, c, got, ref, res, inv
                );
            } else if (!bits_match_exact(got, ref)) {
                record_failure(
                    fail, 0u, 0u, 201, strategy, tid, lane, it, a, b, c, got, ref, res, 0u
                );
            }
        } else if (kind == 2) {
            // Conversions: float, int32, uint32, int64, uint64 (both directions).
            uint64_t r = splitmix64(rng);
            synth_triple_for_strategy(strategy, kOpAdd, rng, lane, a, b, c, dummy_cov);
            ufp64 ua(a);
            float f_got = static_cast<float>(ua);
            float f_ref = __double2float_rn(a);
            uint32_t fg = __float_as_uint(f_got);
            uint32_t fr = __float_as_uint(f_ref);
            bool f_ok =
                (((fr & 0x7FFFFFFFu) > 0x7F800000u) ? ((fg & 0x7FFFFFFFu) > 0x7F800000u)
                                                    : (fg == fr));
            float fin = __uint_as_float(static_cast<uint32_t>(r));
            ufp64 ufin(fin);
            bool fi_ok = bits_match_exact(static_cast<double>(ufin), static_cast<double>(fin)) &&
                         (check_ufp64_invariant(ufin) == 0u);
            int64_t i64_in = static_cast<int64_t>(r);
            uint64_t u64_in = r;
            int32_t i32_in = static_cast<int32_t>(r);
            uint32_t u32_in = static_cast<uint32_t>(r >> 32);
            ufp64 ui64(i64_in), uu64(u64_in), ui32(i32_in), uu32(u32_in);
            bool int_ok =
                bits_match_exact(static_cast<double>(ui64), __ll2double_rn(i64_in)) &&
                bits_match_exact(static_cast<double>(uu64), __ull2double_rn(u64_in)) &&
                bits_match_exact(static_cast<double>(ui32), static_cast<double>(i32_in)) &&
                bits_match_exact(static_cast<double>(uu32), static_cast<double>(u32_in)) &&
                check_ufp64_invariant(ui64) == 0u && check_ufp64_invariant(uu64) == 0u;
            bool to_int_ok = true;
            if (isfinite(a)) {
                if (a >= -2147483648.0 && a < 2147483648.0) {
                    to_int_ok &= (static_cast<int32_t>(ua) == __double2int_rz(a));
                }
                if (a >= 0.0 && a < 4294967296.0) {
                    to_int_ok &= (static_cast<uint32_t>(ua) == __double2uint_rz(a));
                }
                if (a >= -0x1p63 && a < 0x1p63) {
                    to_int_ok &= (static_cast<int64_t>(ua) == __double2ll_rz(a));
                }
                if (a >= 0.0 && a < 0x1p64) {
                    to_int_ok &= (static_cast<uint64_t>(ua) == __double2ull_rz(a));
                }
            }
            if (!(f_ok && fi_ok && int_ok && to_int_ok)) {
                record_failure(
                    fail,
                    0u,
                    0u,
                    202,
                    strategy,
                    tid,
                    lane,
                    it,
                    a,
                    b,
                    c,
                    static_cast<double>(f_got),
                    static_cast<double>(f_ref),
                    ua,
                    0u
                );
            }
        } else if (kind == 3) {
            // Comparisons: ==, !=, <, <=, >, >= (including non-canonical |m| == 2^61 carry states).
            synth_triple_for_strategy(strategy, kOpAdd, rng, lane, a, b, c, dummy_cov);
            ufp64 ua(a), ub(b);
            if ((splitmix64(rng) & 1ULL) && isfinite(a) && a != 0.0 &&
                (ua.m == detail::unpacked::kOne || ua.m == -detail::unpacked::kOne) &&
                ua.exp > -1074.0f) {
                ua = ufp64::from_raw(ua.m * 2LL, ua.exp - 1.0f);
            }
            int got_mask = ((ua == ub) ? 1 : 0) | ((ua != ub) ? 2 : 0) | ((ua < ub) ? 4 : 0) |
                           ((ua <= ub) ? 8 : 0) | ((ua > ub) ? 16 : 0) | ((ua >= ub) ? 32 : 0);
            int ref_mask = ((a == b) ? 1 : 0) | ((a != b) ? 2 : 0) | ((a < b) ? 4 : 0) |
                           ((a <= b) ? 8 : 0) | ((a > b) ? 16 : 0) | ((a >= b) ? 32 : 0);
            if (got_mask != ref_mask) {
                record_failure(
                    fail,
                    0u,
                    0u,
                    203,
                    strategy,
                    tid,
                    lane,
                    it,
                    a,
                    b,
                    c,
                    static_cast<double>(got_mask),
                    static_cast<double>(ref_mask),
                    ua,
                    0u
                );
            }
        } else {
            // Rounding & remainder ops: trunc, floor, ceil, round, rint, fmod, remainder, copysign,
            // nextafter.
            synth_triple_for_strategy(strategy, kOpAdd, rng, lane, a, b, c, dummy_cov);
            ufp64 ua(a), ub(b);
            int sub_op = static_cast<int>(splitmix64(rng) % 9ULL);
            ufp64 res{};
            double ref = 0.0;
            switch (sub_op) {
                case 0:
                    res = trunc(ua);
                    ref = trunc(a);
                    break;
                case 1:
                    res = floor(ua);
                    ref = floor(a);
                    break;
                case 2:
                    res = ceil(ua);
                    ref = ceil(a);
                    break;
                case 3:
                    res = round(ua);
                    ref = round(a);
                    break;
                case 4:
                    res = rint(ua);
                    ref = rint(a);
                    break;
                case 5:
                    res = fmod(ua, ub);
                    ref = fmod(a, b);
                    break;
                case 6:
                    res = remainder(ua, ub);
                    ref = remainder(a, b);
                    break;
                case 7:
                    res = copysign(ua, ub);
                    ref = copysign(a, b);
                    break;
                default:
                    res = nextafter(ua, ub);
                    ref = nextafter(a, b);
                    break;
            }
            uint32_t inv = check_ufp64_invariant(res);
            double got = static_cast<double>(res);
            if (inv != 0u) {
                record_failure(
                    fail, 1u, 0u, 204, strategy, tid, lane, it, a, b, c, got, ref, res, inv
                );
            } else if (!bits_match_exact(got, ref)) {
                record_failure(
                    fail, 0u, 0u, 204, strategy, tid, lane, it, a, b, c, got, ref, res, 0u
                );
            }
        }
    }
}

// Kernel 4 (optional): Differential fuzzing of CCCL fp64emu_high against native double.
__global__ void
k_fuzz_cccl_high(uint64_t seed, uint64_t round_idx, int iters_per_thread, FuzzFailure* fail) {
    using Emu = cuda::fpemu<double, cuda::fpemu_accuracy::high>;
    uint32_t tid = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = static_cast<int>(threadIdx.x & 31u);
    uint32_t warp_id = tid >> 5;
    uint64_t rng = seed ^ (round_idx * 0xD1B54A32D192ED03ULL) ^
                   (static_cast<uint64_t>(tid) * 0x9E3779B97F4A7C15ULL);
    uint32_t dummy_cov = 0u;
    int strategy = static_cast<int>((warp_id + round_idx) & 3u);

    for (int it = 0; it < iters_per_thread; ++it) {
        int op = static_cast<int>((it + warp_id + round_idx) % kNumExactOps);
        if (op == kOpAddCancelling) op = kOpAdd;
        double a = 0.0, b = 0.0, c = 0.0;
        synth_triple_for_strategy(strategy, op, rng, lane, a, b, c, dummy_cov);

        Emu ea(a), eb(b), ec(c), er;
        switch (op) {
            case kOpAdd:
                er = ea + eb;
                break;
            case kOpSub:
                er = ea - eb;
                break;
            case kOpMul:
                er = ea * eb;
                break;
            case kOpSqr:
                er = ea * ea;
                break;
            case kOpFma:
                er = cuda::fma(ea, eb, ec);
                break;
            case kOpDiv:
                er = ea / eb;
                break;
            case kOpRcp:
                er = Emu(1.0) / ea;
                break;
            case kOpSqrt:
                er = cuda::sqrt(ea);
                break;
            default:
                er = ea;
                break;
        }
        auto got = static_cast<double>(er);
        double ref = eval_native_op(op, a, b, c);
        if (!bits_match_exact(got, ref)) {
            ufp64 empty = ufp64::from_raw(0, 0.0f);
            record_failure(fail, 0u, 2u, op, strategy, tid, lane, it, a, b, c, got, ref, empty, 0u);
        }
    }
}

void print_failure(const char* target, uint64_t seed, uint64_t round_idx, const FuzzFailure& f) {
    double a, b, c, got, ref;
    std::memcpy(&a, &f.a_bits, 8);
    std::memcpy(&b, &f.b_bits, 8);
    std::memcpy(&c, &f.c_bits, 8);
    std::memcpy(&got, &f.got_bits, 8);
    std::memcpy(&ref, &f.ref_bits, 8);
    std::fprintf(
        stderr,
        "\nFAIL [%s] %s in op=%s strategy=%d seed=0x%016llx round=%llu tid=%u lane=%u step=%d\n"
        "  a   = 0x%016llx (%.17g)\n"
        "  b   = 0x%016llx (%.17g)\n"
        "  c   = 0x%016llx (%.17g)\n"
        "  got = 0x%016llx (%.17g)\n"
        "  ref = 0x%016llx (%.17g)\n"
        "  raw = {m=0x%016llx, exp_bits=0x%08x, inv_reason=%u}\n"
        "  repro: fuzz-ufp64 --target %s --seed 0x%llx --rounds %llu\n",
        target_id_name(f.target_id),
        f.kind == 1u ? "INVARIANT VIOLATION" : "VALUE MISMATCH",
        op_name(f.op),
        f.strategy,
        static_cast<unsigned long long>(seed),
        static_cast<unsigned long long>(round_idx),
        f.tid,
        f.lane,
        f.step,
        static_cast<unsigned long long>(f.a_bits),
        a,
        static_cast<unsigned long long>(f.b_bits),
        b,
        static_cast<unsigned long long>(f.c_bits),
        c,
        static_cast<unsigned long long>(f.got_bits),
        got,
        static_cast<unsigned long long>(f.ref_bits),
        ref,
        static_cast<unsigned long long>(static_cast<uint64_t>(f.raw_m)),
        f.raw_exp_bits,
        f.inv_reason,
        target,
        static_cast<unsigned long long>(seed),
        static_cast<unsigned long long>(round_idx) + 1ULL
    );
}

void print_coverage(uint32_t cov) {
    std::printf(
        "  coverage [0x%03x]: normal=%d sub_in=%d sub_out=%d zero=%d neg_zero=%d inf=%d nan=%d "
        "tie=%d cancel=%d mag2p61=%d hetero_warp=%d overflow=%d\n",
        cov,
        (cov & kCovNormal) != 0u,
        (cov & kCovSubnormalIn) != 0u,
        (cov & kCovSubnormalOut) != 0u,
        (cov & kCovZeroOut) != 0u,
        (cov & kCovNegZeroOut) != 0u,
        (cov & kCovInfOut) != 0u,
        (cov & kCovNaNOut) != 0u,
        (cov & kCovExactTie) != 0u,
        (cov & kCovDeepCancel) != 0u,
        (cov & kCovBoundary2p61) != 0u,
        (cov & kCovHeteroWarp) != 0u,
        (cov & kCovOverflow) != 0u
    );
}

}  // namespace

int main(int argc, char** argv) {
    double seconds = 5.0;
    uint64_t max_rounds = 0;  // 0 => bounded by seconds
    bool has_seed = false;
    uint64_t seed = 0;
    std::string target =
        "all";         // ufp64 | ufp64_fast | ufp64_native | softfloat | mesa | cccl | all
    int blocks = 280;  // 4 blocks/SM on 70-SM RTX 5070 Ti
    int threads = 256;
    int op_iters = 256;
    int chain_iters = 8;

    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        auto need_val = [&](const char* flag) -> const char* {
            if (i + 1 >= argc) {
                std::fprintf(stderr, "Missing value for %s\n", flag);
                std::exit(2);
            }
            return argv[++i];
        };
        if (arg == "--seconds") {
            seconds = std::strtod(need_val("--seconds"), nullptr);
        } else if (arg == "--rounds") {
            max_rounds = std::strtoull(need_val("--rounds"), nullptr, 0);
        } else if (arg == "--seed") {
            seed = std::strtoull(need_val("--seed"), nullptr, 0);
            has_seed = true;
        } else if (arg == "--target") {
            target = need_val("--target");
        } else if (arg == "--blocks") {
            blocks = static_cast<int>(std::strtol(need_val("--blocks"), nullptr, 10));
        } else if (arg == "--threads") {
            threads = static_cast<int>(std::strtol(need_val("--threads"), nullptr, 10));
        } else if (arg == "--help" || arg == "-h") {
            std::printf(
                "Usage: fuzz-ufp64 [--seconds N] [--rounds N] [--seed S] "
                "[--target ufp64|ufp64_fast|ufp64_native|softfloat|mesa|cccl|all] [--blocks B] "
                "[--threads T]\n"
            );
            return 0;
        } else {
            std::fprintf(stderr, "Unknown argument: %s\n", arg.c_str());
            return 2;
        }
    }

    if (!has_seed) {
        std::random_device rd;
        seed = (static_cast<uint64_t>(rd()) << 32) ^ static_cast<uint64_t>(rd());
    }

    const bool run_ufp64 = (target == "ufp64" || target == "all");
    const bool run_fast = (target == "ufp64_fast" || target == "all");
    const bool run_native = (target == "ufp64_native" || target == "all");
    const bool run_sf = (target == "softfloat" || target == "all");
    const bool run_mesa = (target == "mesa" || target == "all");
    const bool run_cccl = (target == "cccl");
    if (!run_ufp64 && !run_fast && !run_native && !run_sf && !run_mesa && !run_cccl) {
        std::fprintf(
            stderr,
            "Unknown target '%s' (expected "
            "ufp64|ufp64_fast|ufp64_native|softfloat|mesa|cccl|all)\n",
            target.c_str()
        );
        return 2;
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto d_fail = cuda::make_buffer<FuzzFailure>(stream, pool, 1, cuda::no_init);
    auto d_cov = cuda::make_buffer<uint32_t>(stream, pool, 1, cuda::no_init);
    FuzzFailure zero_fail{};
    uint32_t zero_cov = 0u;
    cuda::copy_bytes(
        stream,
        cuda::std::span<const FuzzFailure>{&zero_fail, 1},
        cuda::std::span<FuzzFailure>{d_fail.data(), 1}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{&zero_cov, 1},
        cuda::std::span<uint32_t>{d_cov.data(), 1}
    );
    stream.sync();

    auto cfg = cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims(threads));
    const uint64_t n_threads = static_cast<uint64_t>(blocks) * static_cast<uint64_t>(threads);

    std::printf(
        "fuzz-ufp64: target=%s seed=0x%016llx grid=%dx%d (%llu threads) %s\n",
        target.c_str(),
        static_cast<unsigned long long>(seed),
        blocks,
        threads,
        static_cast<unsigned long long>(n_threads),
        max_rounds > 0 ? "mode=rounds" : "mode=time"
    );

    auto t0 = std::chrono::steady_clock::now();
    uint64_t round = 0;
    uint64_t ops_ufp64 = 0, chains_ufp64 = 0;
    uint64_t ops_fast = 0;
    uint64_t ops_pure = 0, chains_pure = 0;
    uint64_t ops_sf = 0, ops_mesa = 0, ops_cccl = 0;

    while (true) {
        if (max_rounds > 0) {
            if (round >= max_rounds) break;
        } else {
            double elapsed =
                std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
            if (elapsed >= seconds && round > 0) break;
        }

        if (run_ufp64) {
            cuda::launch(
                stream, cfg, k_fuzz_ufp64_ops, seed, round, op_iters, d_fail.data(), d_cov.data()
            );
            ops_ufp64 += n_threads * static_cast<uint64_t>(op_iters);
            cuda::launch(stream, cfg, k_fuzz_ufp64_extended, seed, round, op_iters, d_fail.data());
            ops_ufp64 += n_threads * static_cast<uint64_t>(op_iters);
            cuda::launch(
                stream,
                cfg,
                k_fuzz_ufp64_chains,
                seed,
                round,
                chain_iters,
                d_fail.data(),
                d_cov.data()
            );
            chains_ufp64 += n_threads * static_cast<uint64_t>(chain_iters) * 64ULL;
        }
        if (run_fast) {
            cuda::launch(
                stream, cfg, k_fuzz_ufp64_fast, seed, round, op_iters, d_fail.data(), d_cov.data()
            );
            ops_fast += n_threads * static_cast<uint64_t>(op_iters);
        }
        if (run_native) {
            cuda::launch(
                stream,
                cfg,
                k_fuzz_ufp64_native_ops,
                seed,
                round,
                op_iters,
                d_fail.data(),
                d_cov.data()
            );
            ops_pure += n_threads * static_cast<uint64_t>(op_iters);
            cuda::launch(
                stream,
                cfg,
                k_fuzz_ufp64_native_chains,
                seed,
                round,
                chain_iters,
                d_fail.data(),
                d_cov.data()
            );
            chains_pure += n_threads * static_cast<uint64_t>(chain_iters) * 64ULL;
        }
        if (run_sf) {
            cuda::launch(stream, cfg, k_fuzz_softfloat_ops, seed, round, op_iters, d_fail.data());
            ops_sf += n_threads * static_cast<uint64_t>(op_iters);
        }
        if (run_mesa) {
            cuda::launch(stream, cfg, k_fuzz_mesa_ops, seed, round, op_iters, d_fail.data());
            ops_mesa += n_threads * static_cast<uint64_t>(op_iters);
        }
        if (run_cccl) {
            cuda::launch(stream, cfg, k_fuzz_cccl_high, seed, round, op_iters, d_fail.data());
            ops_cccl += n_threads * static_cast<uint64_t>(op_iters);
        }

        FuzzFailure h_fail{};
        cuda::copy_bytes(
            stream,
            cuda::std::span<const FuzzFailure>{d_fail.data(), 1},
            cuda::std::span<FuzzFailure>{&h_fail, 1}
        );
        stream.sync();

        if (h_fail.found != 0u) {
            print_failure(target.c_str(), seed, round, h_fail);
            return 1;
        }
        ++round;
    }

    uint32_t h_cov = 0u;
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{d_cov.data(), 1},
        cuda::std::span<uint32_t>{&h_cov, 1}
    );
    stream.sync();

    double elapsed = std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
    std::printf(
        "PASS: %llu rounds in %.2fs (per-target counts, %d ops/target):\n",
        static_cast<unsigned long long>(round),
        elapsed,
        kNumOps
    );
    auto print_target = [&](const char* name, uint64_t single_ops, uint64_t chain_ops) {
        std::printf(
            "  %-10s: %.3fB single (~%.3fB/op) + %.3fB chain steps\n",
            name,
            static_cast<double>(single_ops) / 1e9,
            static_cast<double>(single_ops) / (static_cast<double>(kNumOps) * 1e9),
            static_cast<double>(chain_ops) / 1e9
        );
    };
    if (run_ufp64) print_target("ufp64", ops_ufp64, chains_ufp64);
    if (run_native) print_target("ufp64_native", ops_pure, chains_pure);
    if (run_fast) print_target("ufp64_fast", ops_fast, 0ULL);
    if (run_sf) print_target("softfloat", ops_sf, 0ULL);
    if (run_mesa) print_target("mesa", ops_mesa, 0ULL);
    if (run_cccl) print_target("cccl", ops_cccl, 0ULL);
    if (run_ufp64) {
        print_coverage(h_cov);
    }
    return 0;
}
