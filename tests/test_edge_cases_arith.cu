#include "detail/edge_cases_common.cuh"

#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/fp64_emu.cuh>
#include "benchmarks/baselines/mesa_float64.cuh"
#include "benchmarks/workload_kernels.cuh"
#include "experimental/bfp64.cuh"
#include "experimental/ozaki2_fp64.cuh"
#include "experimental/tc_fp64.cuh"
#include "experimental/ufp64_fast.cuh"
#include "experimental/ufp64_native.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <gtest/gtest.h>

#include <algorithm>
#include <array>
#include <bit>
#include <cfloat>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <limits>
#include <random>
#include <type_traits>
#include <vector>

using namespace fp64_emu;

// ============================================================================
// Device Test Kernels
// ============================================================================

struct UfpPairOut {
    double add, sub, mul, div, rcp_a, sqrt_a, rsqrt_a, sqr_a, rt_a;
};

__global__ void k_ufp64_pair_ops(const double* a, const double* b, UfpPairOut* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 ua = ufp64(a[i]);
    ufp64 ub = ufp64(b[i]);
    out[i] = {
        static_cast<double>(add(ua, ub)),
        static_cast<double>(sub(ua, ub)),
        static_cast<double>(mul(ua, ub)),
        static_cast<double>(div(ua, ub)),
        static_cast<double>(rcp(ua)),
        static_cast<double>(sqrt(ua)),
        static_cast<double>(rsqrt(ua)),
        static_cast<double>(sqr(ua)),
        static_cast<double>(ua),
    };
}

__global__ void
k_ufp64_fma_batch(const double* a, const double* b, const double* c, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = static_cast<double>(fma(ufp64(a[i]), ufp64(b[i]), ufp64(c[i])));
}

__global__ void
k_ufp64_fast_fma_batch(const double* a, const double* b, const double* c, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = static_cast<double>(fma(ufp64_fast(a[i]), ufp64_fast(b[i]), ufp64_fast(c[i])));
}

// 500-step iterative Horner / recurrence chain to detect any mantissa denormalisation drift.
__global__ void k_ufp64_chain(const double* x, double* out_ufp, double* out_nat, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double xn = x[i];
    double an = -1.9999999999999991;  // -(2.0 - 4 ULP): hits negative boundary repeatedly
    ufp64 xu = ufp64(xn);
    ufp64 au = ufp64(an);
    ufp64 half = ufp64(0.5);
    ufp64 one = ufp64(1.0);
    for (int step = 0; step < 500; ++step) {
        // Stay near -2.0 + eps and -1.0 + eps so boundary normalisation is stressed every step.
        an = fma(an, 0.5, -1.0 + xn * 1e-12);
        au = fma(au, half, add(ufp64(-1.0), mul(xu, ufp64(1e-12))));
        an = an / 1.0;
        au = div(au, one);
    }
    out_nat[i] = an;
    out_ufp[i] = static_cast<double>(au);
}

struct UfpClosureOut {
    double sqr40, mul_sqr40, pow41, rcp_rcp, sub_zero, add_neg_zero;
};

// Chains that stay unpacked, so special values and overflow must survive without converting to
// double.
template <typename U>
__global__ void k_ufp64_closure(const double* x, UfpClosureOut* ufp, UfpClosureOut* nat, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double xn = x[i];
    U xu = U(xn);
    double sn = xn, pn = xn;
    U su = xu, mu = xu, pu = xu;
    for (int k = 0; k < 40; ++k) {
        sn = sn * sn;
        su = sqr(su);
        mu = mul(mu, mu);
        pn = pn * xn;
        pu = mul(pu, xu);
    }
    U pz = U(0.0), nz = U(-0.0);
    nat[i] = {sn, sn, pn, 1.0 / (1.0 / xn), (xn - 0.0) - xn, (xn + -0.0) - xn};
    ufp[i] = {
        static_cast<double>(su),
        static_cast<double>(mu),
        static_cast<double>(pu),
        static_cast<double>(rcp(rcp(xu))),
        static_cast<double>(sub(sub(xu, pz), xu)),
        static_cast<double>(sub(add(xu, nz), xu)),
    };
}

// Adversarial operands: long runs of ones or zeros, single set or cleared bits, and random
// mantissas, with exponents clustered (0), spread by up to 130 (1), near underflow (2), near
// overflow (3), or anywhere including subnormals, Inf, and NaN (4).
constexpr int kUfpExpModes = 5;

__device__ uint64_t test_rng(uint64_t& state) {
    state += 0x9E3779B97F4A7C15ULL;
    uint64_t z = state;
    z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL;
    z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL;
    return z ^ (z >> 31);
}

__device__ double adversarial_double(uint64_t& state, int mode) {
    uint64_t r = test_rng(state);
    uint64_t frac = 0ULL;
    uint64_t bit = 1ULL << (test_rng(state) % 52);
    switch (r % 6) {
        case 0:
            break;
        case 1:
            frac = ~0ULL;
            break;
        case 2:
            frac = bit;
            break;
        case 3:
            frac = ~bit;
            break;
        case 4:
            frac = ((r >> 8) & 1ULL) != 0ULL ? ~(bit - 1ULL) : bit - 1ULL;
            break;
        default:
            frac = test_rng(state);
            break;
    }
    uint64_t e = test_rng(state);
    switch (mode) {
        case 0:
            e = 1021 + e % 5;
            break;
        case 1:
            e = 958 + e % 130;
            break;
        case 2:
            e = e % 60;
            break;
        case 3:
            e = 2046 - e % 60;
            break;
        default:
            e = e % 2048;
            break;
    }
    return __longlong_as_double(
        static_cast<long long>((r & (1ULL << 63)) | (e << 52) | (frac & 0x000FFFFFFFFFFFFFULL))
    );
}

// NaN for NaN, else encodings at most max_ulp apart with the same sign, zeros and Inf included.
__device__ bool within_ulp(double got, double ref, long long max_ulp) {
    if (isnan(got) || isnan(ref)) return isnan(got) && isnan(ref);
    long long g = __double_as_longlong(got), r = __double_as_longlong(ref);
    return (g ^ r) >= 0 && llabs(g - r) <= max_ulp;
}

enum UfpOp : int { kAdd, kSub, kMul, kDiv, kFma, kSqrt, kRcp, kSqr, kAddCancelling, kUfpOps };

__device__ double native_op(int op, double a, double b, double c) {
    switch (op) {
        case kAdd:
        case kAddCancelling:
            return __dadd_rn(a, b);
        case kSub:
            return __dadd_rn(a, -b);
        case kMul:
            return __dmul_rn(a, b);
        case kDiv:
            return __ddiv_rn(a, b);
        case kFma:
            return __fma_rn(a, b, c);
        case kSqrt:
            return __dsqrt_rn(a);
        case kRcp:
            return __ddiv_rn(1.0, a);
        default:
            return __dmul_rn(a, a);
    }
}

// Contract of a single operation: bit-exact for ufp64, 1 ULP and 2 for fma for ufp64_fast.
template <typename U>
__device__ constexpr long long max_op_ulp(int op) {
    return std::is_same_v<U, ufp64> ? 0 : (op == kFma ? 2 : 1);
}

template <typename U>
__device__ U ufp64_op(int op, U a, U b, U c) {
    switch (op) {
        case kAdd:
            return add(a, b);
        case kSub:
            return sub(a, b);
        case kMul:
            return mul(a, b);
        case kDiv:
            return div(a, b);
        case kFma:
            return fma(a, b, c);
        case kSqrt:
            return sqrt(a);
        case kRcp:
            return rcp(a);
        case kAddCancelling:
            if constexpr (std::is_same_v<U, ufp64>) {
                return add_cancelling(a, b);
            } else {
                return add(a, b);
            }
        default:
            return sqr(a);
    }
}

struct UfpMismatch {
    unsigned count;
    int op;
    double a, b, c, got, ref;
};

// Every operation on adversarial operands, a third of them near-cancelling, against native FP64.
template <typename U>
__global__ void k_ufp64_adversarial_ops(UfpMismatch* out, int mode, int iters) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    uint64_t rng = (static_cast<uint64_t>(tid) << 8) + static_cast<uint64_t>(mode);
    UfpMismatch bad{};
    for (int i = 0; i < iters; ++i) {
        double a = adversarial_double(rng, mode);
        double b = adversarial_double(rng, mode);
        double c = adversarial_double(rng, mode);
        uint64_t r = test_rng(rng);
        long long nudge = static_cast<long long>((r >> 8) % 5) - 2;
        if (r % 6 == 0) c = __longlong_as_double(__double_as_longlong(-(a * b)) + nudge);
        if (r % 6 == 1) b = __longlong_as_double(__double_as_longlong(-a) + nudge);
        U ua = U(a), ub = U(b), uc = U(c);
        for (int op = 0; op < kUfpOps; ++op) {
            double got = static_cast<double>(ufp64_op(op, ua, ub, uc));
            double ref = native_op(op, a, b, c);
            if (!within_ulp(got, ref, max_op_ulp<U>(op))) {
                bad = {bad.count + 1, op, a, b, c, got, ref};
            }
        }
    }
    out[tid] = bad;
}

// Random programs over four registers that stay unpacked for 32 operations at a time.
__global__ void k_ufp64_bit_exact_programs(UfpMismatch* out, int mode, int programs) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    uint64_t rng = (static_cast<uint64_t>(tid) << 8) + 128ULL + static_cast<uint64_t>(mode);
    UfpMismatch bad{};
    for (int p = 0; p < programs; ++p) {
        double nat[4];
        ufp64 emu[4];
        for (int j = 0; j < 4; ++j) {
            nat[j] = adversarial_double(rng, mode);
            emu[j] = ufp64(nat[j]);
        }
        for (int step = 0; step < 32; ++step) {
            uint64_t r = test_rng(rng);
            int x = r & 3, y = (r >> 2) & 3, z = (r >> 4) & 3, d = (r >> 6) & 3;
            int op = static_cast<int>((r >> 8) % kUfpOps);
            nat[d] = native_op(op, nat[x], nat[y], nat[z]);
            emu[d] = ufp64_op(op, emu[x], emu[y], emu[z]);
        }
        for (int j = 0; j < 4; ++j) {
            double got = static_cast<double>(emu[j]);
            if (!within_ulp(got, nat[j], 0)) bad = {bad.count + 1, -1, 0, 0, 0, got, nat[j]};
        }
    }
    out[tid] = bad;
}

__global__ void k_bfp64_warp_check_test(
    const double* x,
    int max_spread,
    int* warp_ok,
    int32_t* warp_eshared,
    int n_warps
) {
    int warp_id = (blockIdx.x * blockDim.x + threadIdx.x) >> 5;
    int lane = threadIdx.x & 31;
    if (warp_id >= n_warps) return;
    auto [es, ok] = bfp64::warp_check(x[warp_id * 32 + lane], max_spread);
    if (lane == 0) {
        warp_ok[warp_id] = ok ? 1 : 0;
        warp_eshared[warp_id] = es;
    }
}

__global__ void
k_bfp64_to_double_test(const int64_t* vals, const int32_t* exps, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = bfp64::to_double<58>(vals[i], exps[i]);
}

__global__ void
k_oz2_mod_exhaustive(const int64_t* xs, int8_t* out_plain, int8_t* out_premul, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    uint64_t bal = tc::to_bal7(xs[i]);
    auto lo = static_cast<uint32_t>(bal);
    auto hi = static_cast<uint32_t>(bal >> 32);

    auto run_p = [&]<int P>() {
        out_plain[i * ozaki2::kNumModuli + P] = ozaki2::mod_s8<P, false>(lo, hi);
        out_premul[i * ozaki2::kNumModuli + P] = ozaki2::mod_s8<P, true>(lo, hi);
    };
    ozaki2::for_each_modulus(run_p);
}

// Test ozaki2::crt_acc::fold() and fold_premul() directly on arbitrary per-modulus int32_t
// residues.
__global__ void k_oz2_crt_fold_test(
    const int32_t* c_plain,
    const int32_t* c_premul,
    const int32_t* exp_scales,
    double* out_plain,
    double* out_premul,
    int n
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ozaki2::crt_acc ap, am;
    ap.clear();
    am.clear();
    const int32_t* rp = c_plain + i * ozaki2::kNumModuli;
    const int32_t* rm = c_premul + i * ozaki2::kNumModuli;

    auto step = [&]<int P>() {
        ap.fold<P>(rp[P]);
        am.fold_premul<P>(rm[P]);
    };
    ozaki2::for_each_modulus(step);

    out_plain[i] = ap.finalize(exp_scales[i]);
    out_premul[i] = am.finalize(exp_scales[i]);
}

// Verify tc::finalize_quad4 matches 4x finalize_pair bit-for-bit across random & extreme MMA tiles.
__global__ void k_tc_quad4_equiv(
    const uint32_t* a_words,
    const tc::b_frag* b_frags,
    int64_t* out_pair,
    int64_t* out_quad,
    int n_warps
) {
    int warp_id = (blockIdx.x * blockDim.x + threadIdx.x) >> 5;
    int lane = threadIdx.x & 31;
    if (warp_id >= n_warps) return;
    int g = lane >> 2;
    int ltid = lane & 3;

    tc::acc acc[4];
    for (int t = 0; t < 4; ++t) {
        acc[t].clear();
        const uint32_t* aw = a_words + (warp_id * 4 + t) * 32 * 4 + lane * 4;
        acc[t].mma(aw[0], aw[1], aw[2], aw[3], b_frags[warp_id * 32 + lane]);
    }

    auto [q_lo, q_hi] = tc::finalize_quad4(acc[0], acc[1], acc[2], acc[3], lane);
    out_quad[warp_id * 64 + ltid * 16 + g] = q_lo;
    out_quad[warp_id * 64 + ltid * 16 + g + 8] = q_hi;

    for (int t = 0; t < 4; ++t) {
        auto [p_lo, p_hi] = acc[t].finalize_pair(lane);
        if (ltid == 0) {
            out_pair[warp_id * 64 + t * 16 + g] = p_lo;
            out_pair[warp_id * 64 + t * 16 + g + 8] = p_hi;
        }
    }
}

// ============================================================================
// Suite 1: uFP64 Boundary, Cancellation, Subnormal, and Chain Stress
// ============================================================================

TEST(Ufp64EdgeCases, PowerOfTwoNeighborhoodsAndBoundaries) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // Construct dense neighborhoods around critical binary boundaries, including
    // -(2.0 - k ULP), -(1.0 - k ULP), DBL_TRUE_MIN, DBL_MIN, and DBL_MAX.
    std::vector<double> vals = {
        0.0,
        -0.0,
        DBL_TRUE_MIN,
        -DBL_TRUE_MIN,
        std::nextafter(DBL_TRUE_MIN, 1.0),
        -std::nextafter(DBL_TRUE_MIN, 1.0),
        std::nextafter(DBL_MIN, 0.0),  // largest subnormal
        -std::nextafter(DBL_MIN, 0.0),
        DBL_MIN,
        -DBL_MIN,
        DBL_MAX,
        -DBL_MAX,
        std::nextafter(DBL_MAX, 0.0),
        -std::nextafter(DBL_MAX, 0.0),
    };
    const int exps[] = {-1022, -500, -1, 0, 1, 2, 500, 1022};
    for (int e : exps) {
        double base = std::ldexp(1.0, e);
        for (double s : {1.0, -1.0}) {
            double v = s * base;
            vals.push_back(v);
            double up = v, dn = v;
            for (int k = 0; k < 4; ++k) {
                up = std::nextafter(up, std::numeric_limits<double>::infinity());
                dn = std::nextafter(dn, -std::numeric_limits<double>::infinity());
                vals.push_back(up);
                vals.push_back(dn);
            }
        }
    }

    // Build all-pairs (filtered to finite inputs) covering every sign & boundary interaction.
    std::vector<double> ha, hb;
    ha.reserve(vals.size() * vals.size());
    hb.reserve(vals.size() * vals.size());
    for (double x : vals) {
        for (double y : vals) {
            ha.push_back(x);
            hb.push_back(y);
        }
    }
    const int n = static_cast<int>(ha.size());

    auto da = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<UfpPairOut>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), da.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), db.size()}
    );

    cuda::launch(
        stream, cuda::distribute<256>(n), k_ufp64_pair_ops, da.data(), db.data(), d_out.data(), n
    );
    std::vector<UfpPairOut> h_out(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const UfpPairOut>{d_out.data(), d_out.size()},
        cuda::std::span<UfpPairOut>{h_out}
    );
    stream.sync();

    int add_fail = 0, sub_fail = 0, mul_fail = 0, div_fail = 0, rcp_fail = 0;
    int sqrt_fail = 0, rsqrt_fail = 0, sqr_fail = 0, rt_fail = 0;

    for (int i = 0; i < n; ++i) {
        double x = ha[i], y = hb[i];
        const auto& o = h_out[i];

        // Round-trip (exact 0 ULP on every normal, zero, and subnormal!).
        if (double_ulp_diff(o.rt_a, x) > 0) {
            if (++rt_fail <= 3) ADD_FAILURE() << "rt(" << x << ")=" << o.rt_a;
        }

        // Every op but rsqrt is correctly rounded, including subnormals and overflow to +-Inf.
        double ref_add = x + y;
        if (std::isinf(ref_add)) {
            if (!(std::isinf(o.add) && std::signbit(o.add) == std::signbit(ref_add))) {
                if (++add_fail <= 3)
                    ADD_FAILURE() << "add(" << x << "," << y << ")=" << o.add << " ref=" << ref_add;
            }
        } else if (double_ulp_diff(o.add, ref_add) > 0) {
            if (++add_fail <= 3)
                ADD_FAILURE() << "add(" << x << "," << y << ")=" << o.add << " ref=" << ref_add;
        }

        double ref_sub = x - y;
        if (std::isinf(ref_sub)) {
            if (!(std::isinf(o.sub) && std::signbit(o.sub) == std::signbit(ref_sub))) {
                if (++sub_fail <= 3)
                    ADD_FAILURE() << "sub(" << x << "," << y << ")=" << o.sub << " ref=" << ref_sub;
            }
        } else if (double_ulp_diff(o.sub, ref_sub) > 0) {
            if (++sub_fail <= 3)
                ADD_FAILURE() << "sub(" << x << "," << y << ")=" << o.sub << " ref=" << ref_sub;
        }

        double ref_mul = x * y;
        if (std::isinf(ref_mul)) {
            if (!(std::isinf(o.mul) && std::signbit(o.mul) == std::signbit(ref_mul))) {
                if (++mul_fail <= 3)
                    ADD_FAILURE() << "mul(" << x << "," << y << ")=" << o.mul << " ref=" << ref_mul;
            }
        } else if (double_ulp_diff(o.mul, ref_mul) > 0) {
            if (++mul_fail <= 3)
                ADD_FAILURE() << "mul(" << x << "," << y << ")=" << o.mul << " ref=" << ref_mul;
        }

        // Div (nonzero y).
        if (y != 0.0) {
            double ref_div = x / y;
            if (std::isinf(ref_div)) {
                if (!(std::isinf(o.div) && std::signbit(o.div) == std::signbit(ref_div))) {
                    if (++div_fail <= 3)
                        ADD_FAILURE()
                            << "div(" << x << "," << y << ")=" << o.div << " ref=" << ref_div;
                }
            } else if (double_ulp_diff(o.div, ref_div) > 0) {
                if (++div_fail <= 3)
                    ADD_FAILURE() << "div(" << x << "," << y << ")=" << o.div << " ref=" << ref_div;
            }
        }

        // Unary checks once per unique x (when y is vals[0]).
        if (i % vals.size() == 0) {
            if (x != 0.0) {
                double ref_rcp = 1.0 / x;
                if (std::isinf(ref_rcp)) {
                    if (!(std::isinf(o.rcp_a) && std::signbit(o.rcp_a) == std::signbit(ref_rcp))) {
                        if (++rcp_fail <= 3)
                            ADD_FAILURE() << "rcp(" << x << ")=" << o.rcp_a << " ref=" << ref_rcp;
                    }
                } else if (double_ulp_diff(o.rcp_a, ref_rcp) > 0) {
                    if (++rcp_fail <= 3)
                        ADD_FAILURE() << "rcp(" << x << ")=" << o.rcp_a << " ref=" << ref_rcp;
                }
            }
            if (x >= 0.0) {
                double ref_sq = std::sqrt(x);
                if (double_ulp_diff(o.sqrt_a, ref_sq) > 0) {
                    if (++sqrt_fail <= 3)
                        ADD_FAILURE() << "sqrt(" << x << ")=" << o.sqrt_a << " ref=" << ref_sq;
                }
            }
            if (x > 0.0) {
                auto ref_rsq = static_cast<double>(1.0L / std::sqrt(static_cast<long double>(x)));
                if (double_ulp_diff(o.rsqrt_a, ref_rsq) > 1) {
                    if (++rsqrt_fail <= 3)
                        ADD_FAILURE() << "rsqrt(" << x << ")=" << o.rsqrt_a << " ref=" << ref_rsq;
                }
            }
            double ref_sqr = x * x;
            if (std::isinf(ref_sqr)) {
                if (!(std::isinf(o.sqr_a) && !std::signbit(o.sqr_a))) {
                    if (++sqr_fail <= 3) ADD_FAILURE() << "sqr(" << x << ")=" << o.sqr_a;
                }
            } else if (double_ulp_diff(o.sqr_a, ref_sqr) > 0) {
                if (++sqr_fail <= 3)
                    ADD_FAILURE() << "sqr(" << x << ")=" << o.sqr_a << " ref=" << ref_sqr;
            }
        }
    }

    EXPECT_EQ(rt_fail, 0);
    EXPECT_EQ(add_fail, 0);
    EXPECT_EQ(sub_fail, 0);
    EXPECT_EQ(mul_fail, 0);
    EXPECT_EQ(div_fail, 0);
    EXPECT_EQ(rcp_fail, 0);
    EXPECT_EQ(sqrt_fail, 0);
    EXPECT_EQ(rsqrt_fail, 0);
    EXPECT_EQ(sqr_fail, 0);
}

TEST(Ufp64EdgeCases, IeeeSpecialValues) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const double qnan = std::numeric_limits<double>::quiet_NaN();
    const double pinf = std::numeric_limits<double>::infinity();
    const std::vector<double> specials = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        4.0,
        -4.0,
        DBL_MAX,
        -DBL_MAX,
        DBL_TRUE_MIN,
        -DBL_TRUE_MIN,
        pinf,
        -pinf,
        qnan,
        -qnan,
    };

    std::vector<double> ha, hb;
    for (double x : specials) {
        for (double y : specials) {
            ha.push_back(x);
            hb.push_back(y);
        }
    }
    const int n = static_cast<int>(ha.size());

    auto da = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<UfpPairOut>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), da.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), db.size()}
    );

    cuda::launch(
        stream, cuda::distribute<256>(n), k_ufp64_pair_ops, da.data(), db.data(), d_out.data(), n
    );
    std::vector<UfpPairOut> h_out(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const UfpPairOut>{d_out.data(), d_out.size()},
        cuda::std::span<UfpPairOut>{h_out}
    );
    stream.sync();

    for (int i = 0; i < n; ++i) {
        double x = ha[i], y = hb[i];
        const auto& o = h_out[i];
        expect_ieee_special_match(o.rt_a, x, "rt", x, 0.0);
        expect_ieee_special_match(o.add, x + y, "add", x, y);
        expect_ieee_special_match(o.sub, x - y, "sub", x, y);
        expect_ieee_special_match(o.mul, x * y, "mul", x, y);
        expect_ieee_special_match(o.div, x / y, "div", x, y);
        if (i % specials.size() == 0) {
            expect_ieee_special_match(o.rcp_a, 1.0 / x, "rcp", x, 0.0);
            expect_ieee_special_match(o.sqrt_a, std::sqrt(x), "sqrt", x, 0.0);
            if (x < 0.0 || std::isnan(x)) {
                EXPECT_TRUE(std::isnan(o.rsqrt_a)) << "rsqrt(" << x << ")=" << o.rsqrt_a;
            } else if (x == 0.0) {
                EXPECT_TRUE(std::isinf(o.rsqrt_a) && std::signbit(o.rsqrt_a) == std::signbit(x))
                    << "rsqrt(" << x << ")=" << o.rsqrt_a;
            } else if (std::isinf(x)) {
                EXPECT_EQ(o.rsqrt_a, 0.0) << "rsqrt(+Inf)=" << o.rsqrt_a;
            }
            expect_ieee_special_match(o.sqr_a, x * x, "sqr", x, 0.0);
        }
    }
}

template <typename U>
class Ufp64TypedTest : public testing::Test {};
using Ufp64Types = testing::Types<ufp64, ufp64_fast>;
TYPED_TEST_SUITE(Ufp64TypedTest, Ufp64Types);

TYPED_TEST(Ufp64TypedTest, UnpackedChainsKeepSpecialsAndSaturate) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const double qnan = std::numeric_limits<double>::quiet_NaN();
    const double pinf = std::numeric_limits<double>::infinity();
    // Magnitudes whose 40-step chains are exact, overflow, or underflow.
    const std::vector<double> hx = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        -2.0,
        0.5,
        -0.5,
        DBL_MAX,
        -DBL_MAX,
        DBL_MIN,
        pinf,
        -pinf,
        qnan,
    };
    const int n = static_cast<int>(hx.size());

    auto dx = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_ufp = cuda::make_buffer<UfpClosureOut>(stream, pool, n, cuda::no_init);
    auto d_nat = cuda::make_buffer<UfpClosureOut>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{dx.data(), dx.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_ufp64_closure<TypeParam>,
        dx.data(),
        d_ufp.data(),
        d_nat.data(),
        n
    );
    std::vector<UfpClosureOut> h_ufp(n), h_nat(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const UfpClosureOut>{d_ufp.data(), d_ufp.size()},
        cuda::std::span<UfpClosureOut>{h_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const UfpClosureOut>{d_nat.data(), d_nat.size()},
        cuda::std::span<UfpClosureOut>{h_nat}
    );
    stream.sync();

    for (int i = 0; i < n; ++i) {
        const auto &u = h_ufp[i], &r = h_nat[i];
        expect_ieee_special_match(u.sqr40, r.sqr40, "sqr^40", hx[i], 0.0);
        expect_ieee_special_match(u.mul_sqr40, r.mul_sqr40, "square-by-mul^40", hx[i], 0.0);
        expect_ieee_special_match(u.pow41, r.pow41, "pow41", hx[i], 0.0);
        // 1/DBL_MAX is subnormal, which only ufp64_fast keeps exact.
        double rcp_rcp = std::is_same_v<TypeParam, ufp64> ? r.rcp_rcp : hx[i];
        expect_ieee_special_match(u.rcp_rcp, rcp_rcp, "rcp(rcp)", hx[i], 0.0);
        expect_ieee_special_match(u.sub_zero, r.sub_zero, "(x-0)-x", hx[i], 0.0);
        expect_ieee_special_match(u.add_neg_zero, r.add_neg_zero, "(x+-0)-x", hx[i], 0.0);
    }
}

void expect_no_mismatch(
    cuda::stream& stream,
    cuda::std::span<const UfpMismatch> d_out,
    const char* suite,
    int mode
) {
    const char* const names[] = {
        "add", "sub", "mul", "div", "fma", "sqrt", "rcp", "sqr", "add_cancelling"
    };
    std::vector<UfpMismatch> h_out(d_out.size());
    cuda::copy_bytes(stream, d_out, cuda::std::span<UfpMismatch>{h_out});
    stream.sync();
    uint64_t total = 0;
    const UfpMismatch* first = nullptr;
    for (const auto& m : h_out) {
        total += m.count;
        if (m.count != 0 && first == nullptr) first = &m;
    }
    ASSERT_EQ(total, 0ULL) << suite << " mode " << mode << ": "
                           << (first->op >= 0 ? names[first->op] : "program") << std::hexfloat
                           << " a=" << first->a << " b=" << first->b << " c=" << first->c
                           << " got=" << first->got << " native=" << first->ref;
}

TYPED_TEST(Ufp64TypedTest, AdversarialOperationsMeetContract) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int kThreads = 1 << 15;
    auto d_out = cuda::make_buffer<UfpMismatch>(stream, pool, kThreads, cuda::no_init);
    for (int mode = 0; mode < kUfpExpModes; ++mode) {
        cuda::launch(
            stream,
            cuda::distribute<256>(kThreads),
            k_ufp64_adversarial_ops<TypeParam>,
            d_out.data(),
            mode,
            256
        );
        expect_no_mismatch(stream, {d_out.data(), d_out.size()}, "ops", mode);
    }
}

TEST(Ufp64EdgeCases, RandomProgramsMatchNativeBits) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int kThreads = 1 << 15;
    auto d_out = cuda::make_buffer<UfpMismatch>(stream, pool, kThreads, cuda::no_init);
    for (int mode = 0; mode < kUfpExpModes; ++mode) {
        cuda::launch(
            stream,
            cuda::distribute<256>(kThreads),
            k_ufp64_bit_exact_programs,
            d_out.data(),
            mode,
            64
        );
        expect_no_mismatch(stream, {d_out.data(), d_out.size()}, "programs", mode);
    }
}

TEST(Ufp64EdgeCases, Ufp64FastFmaModerateCancellationWithin2Ulp) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto bits_to_double = [](uint64_t u) {
        double d = 0.0;
        std::memcpy(&d, &u, sizeof(d));
        return d;
    };

    // 6-bit cancellation right above 2^55 exercises the 128-bit fallback threshold in ufp64_fast.
    std::vector<double> ha = {bits_to_double(0x2462f816ca7308e8ULL)};
    std::vector<double> hb = {bits_to_double(0x3ab82bd44d7d1715ULL)};
    std::vector<double> hc = {bits_to_double(0x9f2d28189ff8d836ULL)};

    const int n = static_cast<int>(ha.size());
    auto da = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), da.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), db.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), dc.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_ufp64_fast_fma_batch,
        da.data(),
        db.data(),
        dc.data(),
        d_out.data(),
        n
    );
    std::vector<double> h_out(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), d_out.size()},
        cuda::std::span<double>{h_out}
    );
    stream.sync();

    for (int i = 0; i < n; ++i) {
        double ref = std::fma(ha[i], hb[i], hc[i]);
        EXPECT_LE(double_ulp_diff(h_out[i], ref), 2ULL)
            << "case " << i << std::hexfloat << " got=" << h_out[i] << " ref=" << ref;
    }
}

TEST(Ufp64EdgeCases, CatastrophicCancellationAndFmaSpecials) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    std::vector<double> ha, hb, hc;
    std::mt19937_64 rng(777);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-10.0, 10.0);
    // Exact and near-exact cancellation in FMA across 4,096 cases
    for (int i = 0; i < 4096; ++i) {
        double a = std::ldexp(u(rng), (i % 60) - 30);
        double b = std::ldexp(u(rng), (i % 60) - 30);
        double p = a * b;
        double c = (i % 4 == 0)
                       ? -p
                       : ((i % 4 == 1) ? -std::nextafter(p, 0.0)
                                       : ((i % 4 == 2) ? -(p * (1.0 + 1e-13)) : -p + 1e-30 * p));
        ha.push_back(a);
        hb.push_back(b);
        hc.push_back(c);
    }
    // Special-value FMA cases
    const double qnan = std::numeric_limits<double>::quiet_NaN();
    const double pinf = std::numeric_limits<double>::infinity();
    const struct {
        double a, b, c;
    } sp[] = {
        {pinf, 0.0, 1.0},    // Inf * 0 + 1 -> NaN
        {pinf, 1.0, -pinf},  // Inf - Inf -> NaN
        {pinf, 2.0, 1.0},    // +Inf
        {-pinf, 2.0, 1.0},   // -Inf
        {qnan, 1.0, 1.0},    // NaN
        {1.0, 1.0, qnan},    // NaN
        {0.0, 0.0, 0.0},     // 0
        {-1.9999999999999991, 1.0, 0.0},
    };
    for (const auto& s : sp) {
        ha.push_back(s.a);
        hb.push_back(s.b);
        hc.push_back(s.c);
    }

    const int n = static_cast<int>(ha.size());
    auto da = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), da.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), db.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), dc.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_ufp64_fma_batch,
        da.data(),
        db.data(),
        dc.data(),
        d_out.data(),
        n
    );
    std::vector<double> h_out(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), d_out.size()},
        cuda::std::span<double>{h_out}
    );
    stream.sync();

    for (int i = 0; i < 4096; ++i) {
        double ref = std::fma(ha[i], hb[i], hc[i]);
        EXPECT_EQ(double_ulp_diff(h_out[i], ref), 0ULL)
            << "i=" << i << " a=" << ha[i] << " b=" << hb[i] << " c=" << hc[i]
            << " got=" << h_out[i] << " ref=" << ref;
    }
    for (int i = 4096; i < n; ++i) {
        double ref = std::fma(ha[i], hb[i], hc[i]);
        expect_ieee_special_match(h_out[i], ref, "fma", ha[i], hb[i]);
    }
}

TEST(Ufp64EdgeCases, IterativeBoundaryChainNoDrift) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int n = 1024;
    std::vector<double> hx(n);
    for (int i = 0; i < n; ++i) hx[i] = static_cast<double>(i - 512) * 0.01;

    auto dx = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_ufp = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_nat = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{dx.data(), dx.size()}
    );

    cuda::launch(
        stream, cuda::distribute<256>(n), k_ufp64_chain, dx.data(), d_ufp.data(), d_nat.data(), n
    );
    std::vector<double> h_ufp(n), h_nat(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_ufp.data(), d_ufp.size()},
        cuda::std::span<double>{h_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_nat.data(), d_nat.size()},
        cuda::std::span<double>{h_nat}
    );
    stream.sync();

    for (int i = 0; i < n; ++i) {
        EXPECT_LE(double_ulp_diff(h_ufp[i], h_nat[i]), 4ULL)
            << "chain drift at i=" << i << ": ufp=" << h_ufp[i] << ", nat=" << h_nat[i];
    }
}

// ============================================================================
// Suite 2: BFP64 Warp Guard, Subnormals, Overflow/Underflow
// ============================================================================

TEST(Bfp64EdgeCases, WarpCheckGuardsSpecialsSubnormalsAndSpread) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const double qnan = std::numeric_limits<double>::quiet_NaN();
    const double pinf = std::numeric_limits<double>::infinity();
    const double max_sub = std::nextafter(DBL_MIN, 0.0);

    // 9 distinct warps testing every fast-path and fallback trigger:
    // 0: normal uniform [1.0..1.5] -> OK
    // 1: all zeros -> OK
    // 2: 31 normals + 1 qNaN -> FALLBACK
    // 3: 31 normals + 1 +Inf -> FALLBACK
    // 4: 31 normals + 1 -Inf -> FALLBACK
    // 5: all subnormals (DBL_TRUE_MIN..max_sub) -> FALLBACK (must NOT flush to zero!)
    // 6: 31 normals (DBL_MIN) + 1 subnormal (max_sub) -> FALLBACK
    // 7: wide exponent spread (1e-100 and 1e100) -> FALLBACK
    // 8: uniform extreme normals (1e-280) -> OK
    constexpr int kWarps = 9;
    std::vector<double> hx(kWarps * 32, 1.0);
    for (int l = 0; l < 32; ++l) {
        hx[0 * 32 + l] = 1.0 + l * 0.01;
        hx[1 * 32 + l] = 0.0;
        hx[2 * 32 + l] = (l == 17) ? qnan : 1.0;
        hx[3 * 32 + l] = (l == 31) ? pinf : 1.0;
        hx[4 * 32 + l] = (l == 0) ? -pinf : 1.0;
        hx[5 * 32 + l] = (l % 2 == 0) ? DBL_TRUE_MIN : max_sub;
        hx[6 * 32 + l] = (l == 5) ? max_sub : DBL_MIN;
        hx[7 * 32 + l] = (l == 0) ? 1e100 : 1e-100;
        hx[8 * 32 + l] = std::ldexp(1.0 + l * 0.01, -930);
    }

    auto dx = cuda::make_buffer<double>(stream, pool, hx.size(), cuda::no_init);
    auto d_ok = cuda::make_buffer<int>(stream, pool, kWarps, cuda::no_init);
    auto d_es = cuda::make_buffer<int32_t>(stream, pool, kWarps, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{dx.data(), hx.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(kWarps * 32),
        k_bfp64_warp_check_test,
        dx.data(),
        4,
        d_ok.data(),
        d_es.data(),
        kWarps
    );
    std::vector<int> h_ok(kWarps);
    std::vector<int32_t> h_es(kWarps);
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{d_ok.data(), d_ok.size()}, cuda::std::span<int>{h_ok}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int32_t>{d_es.data(), d_es.size()},
        cuda::std::span<int32_t>{h_es}
    );
    stream.sync();

    EXPECT_EQ(h_ok[0], 1) << "uniform normals should use fast path";
    EXPECT_EQ(h_ok[1], 1) << "all-zero warp should use fast path";
    EXPECT_EQ(h_ok[2], 0) << "NaN lane must trigger fallback";
    EXPECT_EQ(h_ok[3], 0) << "+Inf lane must trigger fallback";
    EXPECT_EQ(h_ok[4], 0) << "-Inf lane must trigger fallback";
    EXPECT_EQ(h_ok[5], 0) << "all-subnormal warp must trigger uFP64 fallback";
    EXPECT_EQ(h_ok[6], 0) << "mixed subnormal+normal warp must trigger uFP64 fallback";
    EXPECT_EQ(h_ok[7], 0) << "wide exponent spread must trigger fallback";
    EXPECT_EQ(h_ok[8], 1) << "uniform extreme normals (2^-930) should use fast path";
    EXPECT_EQ(h_es[8], -930);
}

TEST(Bfp64EdgeCases, ToDoubleSubnormalsOverflowAndInt64Min) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::vector<int64_t> vals = {
        0LL,
        1LL << 58,
        -(1LL << 58),
        1LL << 58,
        -(1LL << 58),
        1LL << 58,
        INT64_MIN,
        INT64_MAX,
        (1LL << 59) - 1,
        -((1LL << 59) - 1),
        (1LL << 59) - 1,
        (1LL << 59) - (1LL << 7),
    };
    const std::vector<int32_t> exps = {
        0,
        -1030,  // subnormal: +2^-1030
        -1030,  // subnormal: -2^-1030
        -1074,  // DBL_TRUE_MIN: +2^-1074
        1024,   // overflow: -Inf
        1024,   // overflow: +Inf
        0,      // -2^(63 - 58) = -32.0
        0,      // +(32.0 - 2^-58) -> rounds to +32.0
        -1024,  // subnormal carry boundary: rounds to +2^-1023 (NOT DBL_MIN!)
        -1024,  // negative subnormal carry boundary: rounds to -2^-1023
        -1023,  // subnormal-to-normal carry: rounds to +DBL_MIN
        -1023,  // exact largest subnormal
    };
    const std::vector<double> refs = {
        0.0,
        std::ldexp(1.0, -1030),
        -std::ldexp(1.0, -1030),
        DBL_TRUE_MIN,
        -std::numeric_limits<double>::infinity(),
        std::numeric_limits<double>::infinity(),
        -32.0,
        32.0,
        std::ldexp(1.0, -1023),
        -std::ldexp(1.0, -1023),
        DBL_MIN,
        std::nextafter(DBL_MIN, 0.0),
    };
    const int n = static_cast<int>(vals.size());

    auto dv = cuda::make_buffer<int64_t>(stream, pool, n, cuda::no_init);
    auto de = cuda::make_buffer<int32_t>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const int64_t>{vals}, cuda::std::span<int64_t>{dv.data(), dv.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const int32_t>{exps}, cuda::std::span<int32_t>{de.data(), de.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_bfp64_to_double_test,
        dv.data(),
        de.data(),
        d_out.data(),
        n
    );
    std::vector<double> h_out(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), d_out.size()},
        cuda::std::span<double>{h_out}
    );
    stream.sync();

    for (int i = 0; i < n; ++i) {
        expect_ieee_special_match(
            h_out[i], refs[i], "bfp64::to_double", static_cast<double>(vals[i]), exps[i]
        );
    }
}

// ============================================================================
// Suite 3: TC-FP64 & Ozaki-II Adversarial Modulus, Residue, and CRT Tests
// ============================================================================

TEST(Ozaki2AndTcEdgeCases, AdversarialModS8NeverWrapsInt8) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // Construct adversarial 7-byte balanced values whose limb signs align with EVERY modulus's
    // kPowLo/kPowHi AND kPowLoPremul/kPowHiPremul (hitting max possible |t| = 105,728!).
    std::vector<int64_t> xs = {
        0LL,
        1LL,
        -1LL,
        0x007F7F7F7F7F7F7FLL,
        -0x0080808080808080LL,
        (1LL << 54),
        -(1LL << 54),
        (1LL << 54) - 1,
        -(1LL << 54) + 1,
    };

    auto from_limbs = [](const int8_t limbs[7]) -> int64_t {
        int64_t v = 0;
        for (int k = 0; k < 7; ++k) v += static_cast<int64_t>(limbs[k]) << (8 * k);
        return v;
    };
    for (int p = 1; p < ozaki2::kNumModuli; ++p) {
        for (bool premul : {false, true}) {
            uint32_t plo = premul ? fp64_emu::ozaki2::detail::radix256_pow_lo_premul(p)
                                  : fp64_emu::ozaki2::detail::radix256_pow_lo(p);
            uint32_t phi = premul ? fp64_emu::ozaki2::detail::radix256_pow_hi_premul(p)
                                  : fp64_emu::ozaki2::detail::radix256_pow_hi(p);
            int8_t pos_max[7], neg_max[7];
            for (int k = 0; k < 7; ++k) {
                uint32_t word = (k < 4) ? plo : phi;
                auto wbyte = static_cast<int8_t>((word >> (8 * (k & 3))) & 0xFFu);
                // Align signs to maximise +t and -t, and also test +/-1 perturbations around max.
                pos_max[k] = (wbyte >= 0) ? 127 : -128;
                neg_max[k] = (wbyte >= 0) ? -128 : 127;
            }
            int64_t vp = from_limbs(pos_max);
            int64_t vn = from_limbs(neg_max);
            for (int d = -64; d <= 64; ++d) {
                int64_t a = vp + d;
                int64_t b = vn + d;
                if (a >= -0x0080808080808080LL && a <= 0x007F7F7F7F7F7F7FLL) xs.push_back(a);
                if (b >= -0x0080808080808080LL && b <= 0x007F7F7F7F7F7F7FLL) xs.push_back(b);
            }
        }
    }
    // Add 32,768 uniform random values across the exact balanced-7 domain.
    std::mt19937_64 rng(888);  // NOLINT(cert-msc51-cpp)
    std::uniform_int_distribution<int64_t> dist(-0x0080808080808080LL, 0x007F7F7F7F7F7F7FLL);
    for (int i = 0; i < 32768; ++i) xs.push_back(dist(rng));

    const int n = static_cast<int>(xs.size());
    auto dx = cuda::make_buffer<int64_t>(stream, pool, n, cuda::no_init);
    auto d_plain = cuda::make_buffer<int8_t>(stream, pool, n * ozaki2::kNumModuli, cuda::no_init);
    auto d_premul = cuda::make_buffer<int8_t>(stream, pool, n * ozaki2::kNumModuli, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const int64_t>{xs}, cuda::std::span<int64_t>{dx.data(), dx.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_oz2_mod_exhaustive,
        dx.data(),
        d_plain.data(),
        d_premul.data(),
        n
    );
    std::vector<int8_t> h_plain(n * ozaki2::kNumModuli), h_premul(n * ozaki2::kNumModuli);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int8_t>{d_plain.data(), h_plain.size()},
        cuda::std::span<int8_t>{h_plain}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int8_t>{d_premul.data(), h_premul.size()},
        cuda::std::span<int8_t>{h_premul}
    );
    stream.sync();

    int plain_fail = 0, premul_fail = 0;
    for (int i = 0; i < n; ++i) {
        for (int p = 0; p < ozaki2::kNumModuli; ++p) {
            int32_t m = ozaki2::mod(p);
            int32_t gp{h_plain[i * ozaki2::kNumModuli + p]};
            int32_t ep{ozaki2::mod_s8_scalar(xs[i], p)};
            if (((gp - ep) % m) != 0) {
                if (++plain_fail <= 5) {
                    ADD_FAILURE() << "ozaki2::mod_s8<" << p << ", false>(" << xs[i] << ")=" << gp
                                  << " != " << ep << " (mod " << m << ")";
                }
            }
            int32_t gm{h_premul[i * ozaki2::kNumModuli + p]};
            int32_t em{ozaki2::mod_s8_premul(xs[i], p)};
            if (((gm - em) % m) != 0) {
                if (++premul_fail <= 5) {
                    ADD_FAILURE() << "ozaki2::mod_s8<" << p << ", true>(" << xs[i] << ")=" << gm
                                  << " != " << em << " (mod " << m << ")";
                }
            }
        }
    }
    EXPECT_EQ(plain_fail, 0);
    EXPECT_EQ(premul_fail, 0);
}

TEST(Ozaki2AndTcEdgeCases, CrtFoldAndFinalizeBoundaryValues) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // Exact 128-bit M = prod(ozaki2::mod).
    __int128 M = 1;
    for (int p = 0; p < ozaki2::kNumModuli; ++p) M *= ozaki2::mod(p);

    struct Case {
        __int128 C;
        int32_t exp_scale;
        int32_t
            c_offset_mult;  // add k * m_p to test large nonzero modular multiples cancelling to C
    };
    std::vector<Case> cases = {
        {0, -108, 0},                     // exact zero from zero residues
        {0, -108, 3000},                  // exact zero from large nonzero multiples of m_p!
        {M / 2 - (M >> 40), -108, 1000},  // near maximum positive CRT range (+0.499999999999 * M)
        {
            -(M / 2 - (M >> 40)), -108, -1000
        },                   // near maximum negative CRT range (-0.499999999999 * M)
        {M / 4, -108, 500},  // quarter range
        {-(M / 4), -108, -500},
        {static_cast<__int128>(1) << 100, -108, 2500},
        {-(static_cast<__int128>(1) << 100), -108, -2500},
        {static_cast<__int128>(1) << 70, -108, 4000},  // 48 bits below M (extreme cancellation)
        {-(static_cast<__int128>(1) << 70), -108, -4000},
        {M / 4, 900, 100},    // near DBL_MAX (~2^1016)
        {M / 4, -1145, 100},  // subnormal output (~2^-1029)
    };

    // Add 256 random 115-bit integers spanning positive/negative values and scales.
    std::mt19937_64 rng(999);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < 256; ++i) {
        uint64_t hi = rng() & ((1ULL << 51) - 1);
        uint64_t lo = rng();
        __int128 v = (static_cast<__int128>(hi) << 64) | lo;
        if (i & 1) v = -v;
        cases.push_back({v, -108, static_cast<int32_t>((i % 9 - 4) * 500)});
    }

    const int n = static_cast<int>(cases.size());
    std::vector<int32_t> h_plain(n * ozaki2::kNumModuli), h_premul(n * ozaki2::kNumModuli),
        h_exp(n);
    std::vector<double> h_ref(n);

    for (int i = 0; i < n; ++i) {
        h_exp[i] = cases[i].exp_scale;
        // Reference double via long double (exact to 64 bits).
        auto ld = static_cast<long double>(cases[i].C);
        h_ref[i] = static_cast<double>(std::ldexp(ld, cases[i].exp_scale));

        for (int p = 0; p < ozaki2::kNumModuli; ++p) {
            int32_t m = ozaki2::mod(p);
            auto r = static_cast<int32_t>(cases[i].C % m);
            if (r < 0) r += m;
            if (r >= (m + 1) / 2) r -= m;
            int32_t rp = r + cases[i].c_offset_mult * m;
            auto rm_base = static_cast<int32_t>(
                (static_cast<int64_t>(r) * fp64_emu::ozaki2::detail::crt_inverse(p)) % m
            );
            if (rm_base < 0) rm_base += m;
            if (rm_base >= (m + 1) / 2) rm_base -= m;
            int32_t rm = rm_base + cases[i].c_offset_mult * m;
            h_plain[i * ozaki2::kNumModuli + p] = rp;
            h_premul[i * ozaki2::kNumModuli + p] = rm;
        }
    }

    auto d_plain = cuda::make_buffer<int32_t>(stream, pool, h_plain.size(), cuda::no_init);
    auto d_premul = cuda::make_buffer<int32_t>(stream, pool, h_premul.size(), cuda::no_init);
    auto d_exp = cuda::make_buffer<int32_t>(stream, pool, n, cuda::no_init);
    auto d_out_p = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out_m = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int32_t>{h_plain},
        cuda::std::span<int32_t>{d_plain.data(), h_plain.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int32_t>{h_premul},
        cuda::std::span<int32_t>{d_premul.data(), h_premul.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int32_t>{h_exp},
        cuda::std::span<int32_t>{d_exp.data(), d_exp.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_oz2_crt_fold_test,
        d_plain.data(),
        d_premul.data(),
        d_exp.data(),
        d_out_p.data(),
        d_out_m.data(),
        n
    );
    std::vector<double> got_p(n), got_m(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out_p.data(), d_out_p.size()},
        cuda::std::span<double>{got_p}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out_m.data(), d_out_m.size()},
        cuda::std::span<double>{got_m}
    );
    stream.sync();

    for (int i = 0; i < n; ++i) {
        if (cases[i].C == 0) {
            EXPECT_EQ(got_p[i], 0.0) << "plain fold exact zero failed at case " << i;
            EXPECT_EQ(got_m[i], 0.0) << "premul fold exact zero failed at case " << i;
        } else {
            // For extreme cancellation (2^70 / M ~ 2^-48), 81.5-bit CRT retains ~33 bits -> check
            // relative error against max(1e-14, 2^-75 * M / |C|).
            double ratio = static_cast<double>(M) / std::fabs(static_cast<double>(cases[i].C));
            double tol = std::max(5e-15, std::ldexp(ratio, -74));
            double rel_p = std::fabs(got_p[i] - h_ref[i]) / std::fabs(h_ref[i]);
            double rel_m = std::fabs(got_m[i] - h_ref[i]) / std::fabs(h_ref[i]);
            EXPECT_LE(rel_p, tol) << "plain fold case " << i << ": got=" << got_p[i]
                                  << " ref=" << h_ref[i];
            EXPECT_LE(rel_m, tol) << "premul fold case " << i << ": got=" << got_m[i]
                                  << " ref=" << h_ref[i];
        }
    }
}

TEST(Ozaki2AndTcEdgeCases, TcFinalizeQuad4MatchesFinalizePairBitExact) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int kWarps = 128;
    std::mt19937_64 rng(1234);  // NOLINT(cert-msc51-cpp)
    std::vector<uint32_t> h_a(kWarps * 4 * 32 * 4);
    std::vector<tc::b_frag> h_b(kWarps * 32);

    for (int w = 0; w < kWarps; ++w) {
        int64_t wts[4];
        for (int64_t& wt : wts) {
            wt = (w == 0) ? 0LL : static_cast<int64_t>((rng() % (1ULL << 54)) - (1ULL << 53));
        }
        for (int lane = 0; lane < 32; ++lane) {
            h_b[w * 32 + lane] = tc::make_b_frag(wts[0], wts[1], wts[2], wts[3], lane);
            for (int t = 0; t < 4; ++t) {
                for (int k = 0; k < 4; ++k) {
                    uint32_t v = (w == 0) ? 0u : static_cast<uint32_t>(rng());
                    if ((lane & 1) == 1) v &= 0x00FFFFFFu;  // byte 7 of bal7 is always 0
                    h_a[(w * 4 + t) * 128 + lane * 4 + k] = v;
                }
            }
        }
    }

    auto da = cuda::make_buffer<uint32_t>(stream, pool, h_a.size(), cuda::no_init);
    auto db = cuda::make_buffer<tc::b_frag>(stream, pool, h_b.size(), cuda::no_init);
    auto d_pair = cuda::make_buffer<int64_t>(stream, pool, kWarps * 64, cuda::no_init);
    auto d_quad = cuda::make_buffer<int64_t>(stream, pool, kWarps * 64, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{h_a},
        cuda::std::span<uint32_t>{da.data(), h_a.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const tc::b_frag>{h_b},
        cuda::std::span<tc::b_frag>{db.data(), h_b.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(kWarps * 32),
        k_tc_quad4_equiv,
        da.data(),
        db.data(),
        d_pair.data(),
        d_quad.data(),
        kWarps
    );
    std::vector<int64_t> h_pair(kWarps * 64), h_quad(kWarps * 64);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int64_t>{d_pair.data(), h_pair.size()},
        cuda::std::span<int64_t>{h_pair}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int64_t>{d_quad.data(), h_quad.size()},
        cuda::std::span<int64_t>{h_quad}
    );
    stream.sync();

    for (std::size_t i = 0; i < h_pair.size(); ++i) {
        EXPECT_EQ(h_quad[i], h_pair[i]) << "mismatch at idx " << i;
    }
}

// ============================================================================
// Suite 4: Adversarial Workload Inputs (Zero, Colocated N-Body, Sign-Flip FIR)
// ============================================================================

TEST(WorkloadAdversarialTest, NBodyCloseEncountersAndColocatedBodies) {
    using namespace fp64_emu::workloads;
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // Stress close encounters (r = 0, r = 1e-6, r = 0.01) AND far-field pairs (r ~ 17)
    // in the same run so every rsh branch of nbody_bfp64_pair is hit!
    constexpr int NB = 512;
    std::mt19937_64 rng(2027);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> pos(-5.0, 5.0);
    std::uniform_real_distribution<double> mass(0.5, 2.0);
    std::vector<BodyD> h_bodies(NB);
    for (int i = 0; i < NB; ++i) {
        if (i < 16) {
            // Exact colocated cluster at origin (r^2 == eps2 == 0.01!)
            h_bodies[i] = {0.0, 0.0, 0.0, mass(rng)};
        } else if (i < 48) {
            // Ultra-close pairs separated by 1e-5..1e-2 (hits rsh <= 0 s_l branch!)
            double d = std::ldexp(1.0, -(i - 16) / 2);
            h_bodies[i] = {d, -d * 0.5, d * 0.25, mass(rng)};
        } else if (i < 64) {
            // Corner bodies at +/-5.0 (hits maximum r^2 = 300!)
            h_bodies[i] = {
                (i & 1) ? 5.0 : -5.0, (i & 2) ? 5.0 : -5.0, (i & 4) ? 5.0 : -5.0, mass(rng)
            };
        } else {
            h_bodies[i] = {pos(rng), pos(rng), pos(rng), mass(rng)};
        }
    }

    auto d_bodies = cuda::make_buffer<BodyD>(stream, pool, NB, cuda::no_init);
    auto d_got = cuda::make_buffer<double>(stream, pool, NB * 3, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const BodyD>{h_bodies},
        cuda::std::span<BodyD>{d_bodies.data(), d_bodies.size()}
    );

    // 80-bit long double reference
    std::vector<double> h_ld(NB * 3), h_abs(NB * 3);
    for (int i = 0; i < NB; ++i) {
        long double ax = 0, ay = 0, az = 0, sax = 0, say = 0, saz = 0;
        for (int k = 0; k < NB; ++k) {
            long double dx = static_cast<long double>(h_bodies[k].x) - h_bodies[i].x;
            long double dy = static_cast<long double>(h_bodies[k].y) - h_bodies[i].y;
            long double dz = static_cast<long double>(h_bodies[k].z) - h_bodies[i].z;
            long double r2 = dx * dx + dy * dy + dz * dz + 0.01L;
            long double inv_r = 1.0L / std::sqrt(r2);
            long double s = inv_r * inv_r * inv_r * static_cast<long double>(h_bodies[k].m);
            ax += dx * s;
            ay += dy * s;
            az += dz * s;
            sax += std::fabsl(dx * s);
            say += std::fabsl(dy * s);
            saz += std::fabsl(dz * s);
        }
        h_ld[i * 3 + 0] = static_cast<double>(ax);
        h_ld[i * 3 + 1] = static_cast<double>(ay);
        h_ld[i * 3 + 2] = static_cast<double>(az);
        h_abs[i * 3 + 0] = static_cast<double>(sax);
        h_abs[i * 3 + 1] = static_cast<double>(say);
        h_abs[i * 3 + 2] = static_cast<double>(saz);
    }

    cuda::fill_bytes(stream, cuda::std::span<double>{d_got.data(), d_got.size()}, 0);
    auto cfg_bfp = cuda::make_config(
        cuda::grid_dims(dim3((NB + kNBodyBfpThreads - 1) / kNBodyBfpThreads, kNBodyBfpSplitK, 1)),
        cuda::block_dims<kNBodyBfpThreads>()
    );
    cuda::launch(stream, cfg_bfp, k_nbody_bfp64_cubic, d_bodies.data(), d_got.data(), NB);
    std::vector<double> h_got(NB * 3);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_got.data(), d_got.size()},
        cuda::std::span<double>{h_got}
    );
    stream.sync();

    const double eps64 = std::ldexp(1.0, -53);
    double max_bw = 0.0;
    for (int i = 0; i < NB * 3; ++i) {
        ASSERT_FALSE(std::isnan(h_got[i])) << "NaN at index " << i;
        double bw = (h_abs[i] > 0.0) ? (std::fabs(h_got[i] - h_ld[i]) / h_abs[i]) / eps64
                                     : std::fabs(h_got[i]) / eps64;
        max_bw = std::max(max_bw, bw);
    }
    EXPECT_LE(max_bw, 64.0) << "close-encounter N-body backward error=" << max_bw << " eps64";
}

TEST(WorkloadAdversarialTest, Fir64AllZeroAndAlternatingInputs) {
    using namespace fp64_emu::workloads;
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int NF = 4096;
    init_fir_constants(stream);

    // Pattern: first 1024 all zero, next 1024 exact +1.0/-1.0 alternating, next 1024 constant
    // +0.9999999999999999, final 1024 tiny 1e-12 signal.
    std::vector<double> h_in(NF + 64, 0.0);
    for (int i = 0; i < NF + 64; ++i) {
        if (i < 1024)
            h_in[i] = 0.0;
        else if (i < 2048)
            h_in[i] = (i & 1) ? 1.0 : -1.0;
        else if (i < 3072)
            h_in[i] = std::nextafter(1.0, 0.0);
        else
            h_in[i] = ((i & 1) ? 1.0 : -1.0) * 1e-12;
    }

    auto d_in = cuda::make_buffer<double>(stream, pool, NF + 64, cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, NF, cuda::no_init);
    auto d_got = cuda::make_buffer<double>(stream, pool, NF, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in},
        cuda::std::span<double>{d_in.data(), d_in.size()}
    );
    constexpr int32_t kEx = 1;  // |in| <= 1.0 < 2^1

    cuda::launch(stream, cuda::distribute<256>(NF), k_fir64_native, d_in.data(), d_ref.data(), NF);
    std::vector<double> h_ref(NF), h_got(NF);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_ref.data(), d_ref.size()},
        cuda::std::span<double>{h_ref}
    );
    stream.sync();

    auto check = [&](const char* label) {
        double max_rel = 0.0;
        for (int i = 0; i < NF; ++i) {
            ASSERT_FALSE(std::isnan(h_got[i])) << label << " NaN at " << i;
            if (i < 960) {
                EXPECT_EQ(h_got[i], 0.0) << label << " all-zero region nonzero at " << i;
            }
            double denom = std::max(std::fabs(h_ref[i]), 1.0);
            max_rel = std::max(max_rel, std::fabs(h_got[i] - h_ref[i]) / denom);
        }
        EXPECT_LE(max_rel, 2e-15) << label << " max_rel=" << max_rel;
    };

    auto cfg_tc = cuda::make_config(
        cuda::grid_dims((NF + kFirTcBlockOut - 1) / kFirTcBlockOut),
        cuda::block_dims<kFirTcThreads>()
    );
    cuda::launch(stream, cfg_tc, k_fir64_tc_fp64, d_in.data(), d_got.data(), NF, kEx);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_got.data(), d_got.size()},
        cuda::std::span<double>{h_got}
    );
    stream.sync();
    check("fir64 TC_FP64 adversarial");

    auto cfg_oz2 = cuda::make_config(
        cuda::grid_dims((NF + kFirOz2BlockOut - 1) / kFirOz2BlockOut),
        cuda::block_dims<kFirOz2Threads>()
    );
    cuda::launch(stream, cfg_oz2, k_fir64_ozaki2_crt, d_in.data(), d_got.data(), NF, kEx);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_got.data(), d_got.size()},
        cuda::std::span<double>{h_got}
    );
    stream.sync();
    check("fir64 Ozaki2 adversarial");
}

namespace {

struct ExactBaselineOut {
    double add, sub, mul, fma, div, sqrt;
};

__global__ void k_pure_and_sf_specials(
    const double* a,
    const double* b,
    const double* c,
    ExactBaselineOut* out_pure,
    ExactBaselineOut* out_sf,
    ExactBaselineOut* out_mesa,
    ExactBaselineOut* out_ref,
    int n
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double xa = a[i], xb = b[i], xc = c[i];
    ufp64_native pa = ufp64_native(xa);
    ufp64_native pb = ufp64_native(xb);
    ufp64_native pc = ufp64_native(xc);
    out_pure[i] = {
        static_cast<double>(add(pa, pb)),
        static_cast<double>(sub(pa, pb)),
        static_cast<double>(mul(pa, pb)),
        static_cast<double>(fma(pa, pb, pc)),
        static_cast<double>(div(pa, pb)),
        static_cast<double>(sqrt(pa)),
    };
    uint64_t sa = softfloat::from_double(xa);
    uint64_t sb = softfloat::from_double(xb);
    uint64_t sc = softfloat::from_double(xc);
    out_sf[i] = {
        softfloat::to_double(softfloat::add_inline(sa, sb)),
        softfloat::to_double(softfloat::sub_inline(sa, sb)),
        softfloat::to_double(softfloat::mul_inline(sa, sb)),
        softfloat::to_double(softfloat::fma_inline(sa, sb, sc)),
        softfloat::to_double(softfloat::div_inline(sa, sb)),
        softfloat::to_double(softfloat::sqrt_inline(sa)),
    };
    out_mesa[i] = {
        softfloat::to_double(mesa_f64::fadd64(sa, sb)),
        softfloat::to_double(mesa_f64::fsub64(sa, sb)),
        softfloat::to_double(mesa_f64::fmul64(sa, sb)),
        0.0,
        0.0,
        softfloat::to_double(mesa_f64::fsqrt64(sa)),
    };
    out_ref[i] = {
        __dadd_rn(xa, xb),
        __dsub_rn(xa, xb),
        __dmul_rn(xa, xb),
        __fma_rn(xa, xb, xc),
        __ddiv_rn(xa, xb),
        __dsqrt_rn(xa),
    };
}

}  // namespace

TEST(ExactBaselinesEdgeCases, Ufp64PureSoftFloatAndMesaMatchNativeSpecials) {
    const double vals[] = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        3.0,
        0.5,
        -0.5,
        std::numeric_limits<double>::denorm_min(),
        -std::numeric_limits<double>::denorm_min(),
        std::numeric_limits<double>::min(),
        -std::numeric_limits<double>::min(),
        std::numeric_limits<double>::max(),
        -std::numeric_limits<double>::max(),
        std::numeric_limits<double>::infinity(),
        -std::numeric_limits<double>::infinity(),
        std::numeric_limits<double>::quiet_NaN(),
    };
    constexpr int kV = static_cast<int>(sizeof(vals) / sizeof(vals[0]));
    std::vector<double> ha, hb, hc;
    for (int i = 0; i < kV; ++i) {
        for (int j = 0; j < kV; ++j) {
            ha.push_back(vals[i]);
            hb.push_back(vals[j]);
            hc.push_back(vals[(i + j) % kV]);
        }
    }
    const int n = static_cast<int>(ha.size());
    const auto n_sz = static_cast<std::size_t>(n);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto da = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto dp = cuda::make_buffer<ExactBaselineOut>(stream, pool, n_sz, cuda::no_init);
    auto ds = cuda::make_buffer<ExactBaselineOut>(stream, pool, n_sz, cuda::no_init);
    auto dm = cuda::make_buffer<ExactBaselineOut>(stream, pool, n_sz, cuda::no_init);
    auto dr = cuda::make_buffer<ExactBaselineOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), n_sz}
    );
    cuda::launch(
        stream,
        cuda::distribute<128>(n),
        k_pure_and_sf_specials,
        da.data(),
        db.data(),
        dc.data(),
        dp.data(),
        ds.data(),
        dm.data(),
        dr.data(),
        n
    );
    std::vector<ExactBaselineOut> hp(n_sz), hs(n_sz), hm(n_sz), hr(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExactBaselineOut>{dp.data(), n_sz},
        cuda::std::span<ExactBaselineOut>{hp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExactBaselineOut>{ds.data(), n_sz},
        cuda::std::span<ExactBaselineOut>{hs}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExactBaselineOut>{dm.data(), n_sz},
        cuda::std::span<ExactBaselineOut>{hm}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExactBaselineOut>{dr.data(), n_sz},
        cuda::std::span<ExactBaselineOut>{hr}
    );
    stream.sync();

    for (int i = 0; i < n; ++i) {
        expect_ieee_special_match(hp[i].add, hr[i].add, "ufp64_pure add", ha[i], hb[i]);
        expect_ieee_special_match(hp[i].sub, hr[i].sub, "ufp64_pure sub", ha[i], hb[i]);
        expect_ieee_special_match(hp[i].mul, hr[i].mul, "ufp64_pure mul", ha[i], hb[i]);
        expect_ieee_special_match(hp[i].fma, hr[i].fma, "ufp64_pure fma", ha[i], hb[i]);
        expect_ieee_special_match(hp[i].div, hr[i].div, "ufp64_pure div", ha[i], hb[i]);
        expect_ieee_special_match(hp[i].sqrt, hr[i].sqrt, "ufp64_pure sqrt", ha[i], 0.0);

        expect_ieee_special_match(hs[i].add, hr[i].add, "softfloat add", ha[i], hb[i]);
        expect_ieee_special_match(hs[i].sub, hr[i].sub, "softfloat sub", ha[i], hb[i]);
        expect_ieee_special_match(hs[i].mul, hr[i].mul, "softfloat mul", ha[i], hb[i]);
        expect_ieee_special_match(hs[i].fma, hr[i].fma, "softfloat fma", ha[i], hb[i]);
        expect_ieee_special_match(hs[i].div, hr[i].div, "softfloat div", ha[i], hb[i]);
        expect_ieee_special_match(hs[i].sqrt, hr[i].sqrt, "softfloat sqrt", ha[i], 0.0);

        expect_ieee_special_match(hm[i].add, hr[i].add, "mesa add", ha[i], hb[i]);
        expect_ieee_special_match(hm[i].sub, hr[i].sub, "mesa sub", ha[i], hb[i]);
        expect_ieee_special_match(hm[i].mul, hr[i].mul, "mesa mul", ha[i], hb[i]);
        expect_ieee_special_match(hm[i].sqrt, hr[i].sqrt, "mesa sqrt", ha[i], 0.0);
    }
}
