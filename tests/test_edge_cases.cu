#include "../benchmarks/baselines/mesa_float64.cuh"
#include "../benchmarks/workload_kernels.cuh"
#include "fp64_emu/detail/softfloat_f64.cuh"
#include "fp64_emu/dual_pipe.cuh"
#include "fp64_emu/fp64_emu.cuh"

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
#include <complex>
#include <cstdint>
#include <cstring>
#include <limits>
#include <random>
#include <type_traits>
#include <vector>

using namespace fp64_emu;

namespace {

uint64_t double_ulp_diff(double a, double b) {
    if (std::isnan(a) && std::isnan(b)) return 0;
    if (std::isnan(a) || std::isnan(b)) return UINT64_MAX;
    if (a == b) return 0;
    if (std::isinf(a) || std::isinf(b)) return UINT64_MAX;
    int64_t ia = 0, ib = 0;
    std::memcpy(&ia, &a, sizeof(ia));
    std::memcpy(&ib, &b, sizeof(ib));
    if (ia < 0) ia = static_cast<int64_t>(0x8000000000000000ULL) - ia;
    if (ib < 0) ib = static_cast<int64_t>(0x8000000000000000ULL) - ib;
    int64_t d = ia - ib;
    return static_cast<uint64_t>(d < 0 ? -d : d);
}

void expect_ieee_special_match(double got, double ref, const char* op, double a, double b) {
    if (std::isnan(ref)) {
        EXPECT_TRUE(std::isnan(got))
            << op << "(" << a << ", " << b << "): got=" << got << ", expected NaN";
    } else if (std::isinf(ref)) {
        EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
            << op << "(" << a << ", " << b << "): got=" << got << ", expected " << ref;
    } else if (ref == 0.0) {
        EXPECT_TRUE(got == 0.0 && std::signbit(got) == std::signbit(ref))
            << op << "(" << a << ", " << b << "): got=" << got << ", expected " << ref;
    } else {
        EXPECT_EQ(double_ulp_diff(got, ref), 0ULL)
            << op << "(" << a << ", " << b << "): got=" << got << ", ref=" << ref;
    }
}

}  // namespace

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
            uint32_t plo = premul ? fp64_emu::ozaki2::detail::pow_lo_premul(p)
                                  : fp64_emu::ozaki2::detail::pow_lo(p);
            uint32_t phi = premul ? fp64_emu::ozaki2::detail::pow_hi_premul(p)
                                  : fp64_emu::ozaki2::detail::pow_hi(p);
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
                (static_cast<int64_t>(r) * fp64_emu::ozaki2::detail::inv_m(p)) % m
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

    cudaMemsetAsync(d_got.data(), 0, sizeof(double) * NB * 3, stream.get());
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
    ufp64_pure pa = ufp64_pure(xa);
    ufp64_pure pb = ufp64_pure(xb);
    ufp64_pure pc = ufp64_pure(xc);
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

namespace {

template <typename T>
__host__ __device__ T make_ufp_val(double x) {
    if constexpr (std::is_same_v<T, ufp64>) {
        return ufp64(x);
    } else if constexpr (std::is_same_v<T, ufp64_pure>) {
        return ufp64_pure(x);
    } else {
        return ufp64_fast(x);
    }
}

template <typename T>
__host__ __device__ void check_ops_and_conversions(int& fails) {
    auto check = [&](bool ok) {
        if (!ok) ++fails;
    };

    // Host/device double round-trip across specials and subnormals.
    const double vals[] = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        1.5,
        -3.25,
        std::ldexp(1.0, -1022),
        std::ldexp(1.0, -1074),
        -std::ldexp(1.0, -1074),
        std::ldexp(1.0 - std::ldexp(1.0, -52), -1022),
        1.7976931348623157e308,
        -1.7976931348623157e308,
        INFINITY,
        -INFINITY,
    };
    for (double v : vals) {
        T u = make_ufp_val<T>(v);
        double rt = static_cast<double>(u);
        check(std::bit_cast<uint64_t>(rt) == std::bit_cast<uint64_t>(v));
    }
    check(isnan(make_ufp_val<T>(NAN)));
    check(std::isnan(static_cast<double>(make_ufp_val<T>(NAN))));

    // Boundary |m| = 2^61 representation and adjacent-exponent ordering.
    T neg_2p61 = T::from_raw(-(1LL << 61), 0.0f);
    check(static_cast<double>(neg_2p61) == -2.0);
    T pos_2p61 = T::from_raw(1LL << 61, 0.0f);
    check(static_cast<double>(pos_2p61) == 2.0);
    T pos_one = T::from_raw(1LL << 60, 1.0f);
    check(pos_2p61 == pos_one);
    check(!(pos_2p61 < pos_one));
    check(pos_2p61 <= pos_one);
    check(pos_2p61 >= pos_one);
    check(neg_2p61 == make_ufp_val<T>(-2.0));
    check(neg_2p61 < pos_one);

    // Extreme exponents must not invoke float-to-int UB on host or device.
    if constexpr (std::is_same_v<T, ufp64_fast>) {
        check(std::isinf(static_cast<double>(T::from_raw(1LL << 60, 1.0e10f))));
        check(static_cast<double>(T::from_raw(1LL << 60, -1.0e10f)) == 0.0);
        check(std::isinf(static_cast<float>(T::from_raw(1LL << 60, 1.0e10f))));
        check(static_cast<float>(T::from_raw(1LL << 60, -1.0e10f)) == 0.0f);
    }

    // Integer conversions including >53-bit rounding and low-8-zero invariant.
    const uint64_t u64_cases[] = {
        0ULL,
        1ULL,
        (1ULL << 53) - 1ULL,
        1ULL << 53,
        (1ULL << 53) + 1ULL,
        (1ULL << 53) + 3ULL,
        (1ULL << 60) + 1ULL,
        (1ULL << 60) + (1ULL << 7),
        (1ULL << 60) + (1ULL << 7) + 1ULL,
        UINT64_MAX,
    };
    for (uint64_t k : u64_cases) {
        T u = T(k);
        check((u.m & 0xFFLL) == 0LL);
        check(
            std::bit_cast<uint64_t>(static_cast<double>(u)) ==
            std::bit_cast<uint64_t>(static_cast<double>(k))
        );
    }
    const int64_t i64_cases[] = {
        INT64_MIN,
        -static_cast<int64_t>((1ULL << 53) + 1ULL),
        -static_cast<int64_t>((1ULL << 53) + 3ULL),
        -1LL,
        0LL,
        1LL,
        static_cast<int64_t>((1ULL << 53) + 1ULL),
        static_cast<int64_t>((1ULL << 53) + 3ULL),
        static_cast<int64_t>((1ULL << 60) + (1ULL << 7) + 1ULL),
        INT64_MAX,
    };
    for (int64_t k : i64_cases) {
        T u = T(k);
        check((u.m & 0xFFLL) == 0LL);
        check(
            std::bit_cast<uint64_t>(static_cast<double>(u)) ==
            std::bit_cast<uint64_t>(static_cast<double>(k))
        );
    }
    check(static_cast<double>(T(0)) == 0.0);
    check(static_cast<double>(T(INT32_MIN)) == static_cast<double>(INT32_MIN));
    check(static_cast<double>(T(INT32_MAX)) == static_cast<double>(INT32_MAX));
    check(static_cast<double>(T(UINT32_MAX)) == static_cast<double>(UINT32_MAX));

    // to_int_trunc including specials and boundaries.
    check(static_cast<int32_t>(make_ufp_val<T>(2.9)) == 2);
    check(static_cast<int32_t>(make_ufp_val<T>(-2.9)) == -2);
    check(static_cast<int32_t>(make_ufp_val<T>(0.0)) == 0);
    check(static_cast<int32_t>(make_ufp_val<T>(NAN)) == 0);
    check(static_cast<int32_t>(make_ufp_val<T>(INFINITY)) == INT32_MAX);
    check(static_cast<int32_t>(make_ufp_val<T>(-INFINITY)) == INT32_MIN);
    check(static_cast<int32_t>(make_ufp_val<T>(static_cast<double>(INT32_MIN))) == INT32_MIN);
    check(static_cast<int32_t>(make_ufp_val<T>(static_cast<double>(INT32_MAX))) == INT32_MAX);

    // from_float and to_float including subnormal boundary, tie-to-even, and overflow.
    const double f_cases[] = {
        0.0,
        -0.0,
        1.0,
        -3.5,
        std::ldexp(1.0, -126),
        std::ldexp(1.0, -127),
        std::ldexp(1.0, -149),
        std::ldexp(1.0, -150),
        std::ldexp(1.0 + std::ldexp(1.0, -20), -150),
        std::ldexp(1.0 - std::ldexp(1.0, -24), -126),
        std::ldexp(1.0 - std::ldexp(1.0, -25), -126),
        std::ldexp(1.0 + std::ldexp(1.0, -24), 0),
        std::ldexp(3.0, -24) + 1.0,
        std::ldexp(1.0, 128),
        -std::ldexp(1.0, 128),
        INFINITY,
        -INFINITY,
    };
    for (double d : f_cases) {
        float got = static_cast<float>(make_ufp_val<T>(d));
        auto ref = static_cast<float>(d);
        check(std::bit_cast<uint32_t>(got) == std::bit_cast<uint32_t>(ref));
    }
    check(std::isnan(static_cast<float>(make_ufp_val<T>(NAN))));
    const float f_in[] = {
        0.0f, -0.0f, 1.25f, std::ldexp(1.0f, -149), -std::ldexp(1.0f, -149), INFINITY, -INFINITY
    };
    for (float f : f_in) {
        check(
            std::bit_cast<uint64_t>(static_cast<double>(T(f))) ==
            std::bit_cast<uint64_t>(static_cast<double>(f))
        );
    }
    check(isnan(T(NAN)));

    // Predicates, comparisons, min/max, copysign, unary operators.
    T p0 = make_ufp_val<T>(0.0);
    T m0 = make_ufp_val<T>(-0.0);
    T a = make_ufp_val<T>(-2.5);
    T b = make_ufp_val<T>(3.5);
    T nanv = make_ufp_val<T>(NAN);
    T pinf = make_ufp_val<T>(INFINITY);
    T ninf = make_ufp_val<T>(-INFINITY);
    check(iszero(p0) && iszero(m0));
    check(signbit(m0) && !signbit(p0));
    check(sign(p0) == 0 && sign(m0) == 0 && sign(nanv) == 0);
    check(sign(a) == -1 && sign(b) == 1);
    check(isinf(pinf) && isinf(ninf) && !isfinite(pinf) && !isfinite(nanv));
    check(isfinite(p0) && isfinite(a));
    check((p0 == m0) && !(p0 != m0));
    check(
        !(nanv == nanv) && (nanv != nanv) && !(nanv < b) && !(nanv <= b) && !(nanv > b) &&
        !(nanv >= b)
    );
    check(ninf < a && a < p0 && p0 < b && b < pinf);
    check((b > a) && (b >= b) && (a <= a) && (a < b));
    check((+a == a) && (-a == abs(a)));
    check(signbit(copysign(b, a)) && !signbit(copysign(a, b)));
    check(signbit(fmin(m0, p0)) && !signbit(fmax(m0, p0)));
    check(fmin(nanv, b) == b && fmin(b, nanv) == b);
    check(fmax(nanv, a) == a && fmax(a, nanv) == a);
}

template <typename T>
__global__ void k_test_ops_and_arith(int* out_fails) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;
    int fails = 0;
    check_ops_and_conversions<T>(fails);

    // Device arithmetic operators.
    T x = make_ufp_val<T>(1.5);
    T y = make_ufp_val<T>(2.25);
    T z = ((x + y) * (y - x)) / y;
    double ref = ((1.5 + 2.25) * (2.25 - 1.5)) / 2.25;
    if constexpr (std::is_same_v<T, ufp64_fast>) {
        if (std::fabs(static_cast<double>(z) - ref) > 1e-15) ++fails;
    } else {
        if (std::bit_cast<uint64_t>(static_cast<double>(z)) != std::bit_cast<uint64_t>(ref))
            ++fails;
    }
    T acc = make_ufp_val<T>(4.0);
    acc += make_ufp_val<T>(2.0);
    acc -= make_ufp_val<T>(1.0);
    acc *= make_ufp_val<T>(3.0);
    acc /= make_ufp_val<T>(5.0);
    if (static_cast<double>(acc) != 3.0) ++fails;
    *out_fails = fails;
}

}  // namespace

TEST(Ufp64OpsAndHostTest, PredicatesComparisonsConversionsOperators) {
    int host_fails_u = 0;
    int host_fails_p = 0;
    int host_fails_f = 0;
    check_ops_and_conversions<ufp64>(host_fails_u);
    check_ops_and_conversions<ufp64_pure>(host_fails_p);
    check_ops_and_conversions<ufp64_fast>(host_fails_f);
    EXPECT_EQ(host_fails_u, 0);
    EXPECT_EQ(host_fails_p, 0);
    EXPECT_EQ(host_fails_f, 0);

    // Direct constructors.
    EXPECT_EQ(static_cast<double>(ufp64(3.25)), 3.25);
    EXPECT_EQ(static_cast<double>(ufp64(-7)), -7.0);
    EXPECT_EQ(static_cast<double>(ufp64(9u)), 9.0);
    EXPECT_EQ(static_cast<double>(ufp64(-123LL)), -123.0);
    EXPECT_EQ(static_cast<double>(ufp64(456ULL)), 456.0);
    EXPECT_EQ(static_cast<double>(ufp64(2.5f)), 2.5);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_fails = cuda::make_buffer<int>(stream, pool, 1, cuda::no_init);
    auto run_dev = [&](auto tag) {
        using T = decltype(tag);
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<32>),
            k_test_ops_and_arith<T>,
            d_fails.data()
        );
        int h = -1;
        cuda::copy_bytes(
            stream, cuda::std::span<const int>{d_fails.data(), 1}, cuda::std::span<int>{&h, 1}
        );
        stream.sync();
        return h;
    };
    EXPECT_EQ(run_dev(ufp64{}), 0);
    EXPECT_EQ(run_dev(ufp64_pure{}), 0);
    EXPECT_EQ(run_dev(ufp64_fast{}), 0);
}

namespace {

__global__ void k_test_df64_tf72_ops(int* out_fails) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;
    int fails = 0;

    constexpr df64 dc = df64::from_const(1.5);
    df64 da{1.5};
    df64 db{2.25};
    double dref = ((1.5 + 2.25) * (2.25 - 1.5)) / 2.25;
    df64 dres = ((da + db) * (db - da)) / db;
    if (static_cast<double>(dc) != 1.5) ++fails;
    if (::fabs(static_cast<double>(dres) - dref) > 1e-13) ++fails;
    df64 dacc{4.0};
    dacc += df64{2.0};
    dacc -= df64{1.0};
    dacc *= df64{3.0};
    dacc /= df64{5.0};
    if (::fabs(static_cast<double>(dacc) - 3.0) > 1e-13) ++fails;
    if (static_cast<double>(+da) != 1.5 || static_cast<double>(-da) != -1.5) ++fails;

    tf72 ta{1.5};
    tf72 tb{2.25};
    double tref = (1.5 + 2.25) * (2.25 - 1.5);
    tf72 tres = (ta + tb) * (tb - ta);
    if (::fabs(static_cast<double>(tres) - tref) > 1e-15) ++fails;
    tf72 tacc{4.0};
    tacc += tf72{2.0};
    tacc -= tf72{1.0};
    tacc *= tf72{3.0};
    if (::fabs(static_cast<double>(tacc) - 15.0) > 1e-15) ++fails;
    if (static_cast<double>(+ta) != 1.5 || static_cast<double>(-ta) != -1.5) ++fails;

    *out_fails = fails;
}

}  // namespace

TEST(Df64Tf72OpsTest, ConstructorsCastsAndOperators) {
    constexpr df64 dc = df64::from_const(3.25);
    EXPECT_EQ(static_cast<double>(dc.hi) + static_cast<double>(dc.lo), 3.25);
    EXPECT_EQ((+dc).hi, dc.hi);
    EXPECT_EQ((-dc).hi, -dc.hi);
    constexpr tf72 tc{1.0f, 0.25f, 0.0f};
    EXPECT_EQ((+tc).x0, 1.0f);
    EXPECT_EQ((-tc).x0, -1.0f);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_fails = cuda::make_buffer<int>(stream, pool, 1, cuda::no_init);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<32>),
        k_test_df64_tf72_ops,
        d_fails.data()
    );
    int h = -1;
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{d_fails.data(), 1}, cuda::std::span<int>{&h, 1}
    );
    stream.sync();
    EXPECT_EQ(h, 0);
}

// ============================================================================
// Suite 6: C++20 Ergonomics (Host/Device Parity, Mixed Ops, Round, Warp, SoA)
// ============================================================================

namespace {

template <ufp64_like U>
__global__ void k_test_ergonomics_ops(uint32_t* out_fail_mask) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;
    uint32_t fail_mask = 0u;

    U x{3.0};
    if (static_cast<double>(x + 1.5) != 4.5) fail_mask |= 1u << 0;
    if (static_cast<double>(1.5 + x) != 4.5) fail_mask |= 1u << 1;
    if (static_cast<double>(x - 1) != 2.0) fail_mask |= 1u << 2;
    if (static_cast<double>(5 - x) != 2.0) fail_mask |= 1u << 3;
    if (static_cast<double>(x * 2.0f) != 6.0) fail_mask |= 1u << 4;
    if (static_cast<double>(2.0f * x) != 6.0) fail_mask |= 1u << 5;
    if (static_cast<double>(x / 2) != 1.5) fail_mask |= 1u << 6;
    if (static_cast<double>(6.0 / x) != 2.0) fail_mask |= 1u << 7;
    if (static_cast<double>(fma(x, 2.0, 1)) != 7.0) fail_mask |= 1u << 8;
    if (static_cast<double>(fma(2.0, x, 1.0f)) != 7.0) fail_mask |= 1u << 9;
    if (static_cast<double>(fma(2.0, 3.0, x)) != 9.0) fail_mask |= 1u << 10;

    U acc{4.0};
    acc += 2.0;
    acc -= 1;
    acc *= 3.0f;
    acc /= 5;
    if constexpr (detail::unpacked::is_exact_v<U>) {
        if (acc != 3.0 || 3.0 != acc || !(acc != 2.0) || !(2.0 != acc)) fail_mask |= 1u << 11;
        if (!(acc < 4.0) || !(2.0 < acc) || !(acc <= 3.0) || !(3.0 <= acc)) fail_mask |= 1u << 12;
        if (!(acc > 2.0) || !(4.0 > acc) || !(acc >= 3.0) || !(3.0 >= acc)) fail_mask |= 1u << 13;
        if (static_cast<double>(++acc) != 4.0) fail_mask |= 1u << 14;
        if (static_cast<double>(acc++) != 4.0 || acc != 5.0) fail_mask |= 1u << 15;
        if (static_cast<double>(--acc) != 4.0) fail_mask |= 1u << 16;
        if (static_cast<double>(acc--) != 4.0 || acc != 3.0) fail_mask |= 1u << 17;
    } else {
        // ufp64_fast division by non-power-of-2 retains extra-bit slack (rounds to 3.0).
        U exact3{3.0};
        if (static_cast<double>(acc) != 3.0 || exact3 != 3.0 || 3.0 != exact3 || !(exact3 != 2.0) ||
            !(2.0 != exact3)) {
            fail_mask |= 1u << 11;
        }
        if (!(exact3 < 4.0) || !(2.0 < exact3) || !(exact3 <= 3.0) || !(3.0 <= exact3)) {
            fail_mask |= 1u << 12;
        }
        if (!(exact3 > 2.0) || !(4.0 > exact3) || !(exact3 >= 3.0) || !(3.0 >= exact3)) {
            fail_mask |= 1u << 13;
        }
        if (static_cast<double>(++exact3) != 4.0) fail_mask |= 1u << 14;
        if (static_cast<double>(exact3++) != 4.0 || exact3 != 5.0) fail_mask |= 1u << 15;
        if (static_cast<double>(--exact3) != 4.0) fail_mask |= 1u << 16;
        if (static_cast<double>(exact3--) != 4.0 || exact3 != 3.0) fail_mask |= 1u << 17;
    }

    if (static_cast<double>(add_cancelling(U{1.0}, U{-1.0})) != 0.0) fail_mask |= 1u << 18;

    auto [s, c] = sincos(U{0.0});
    if (static_cast<double>(s) != 0.0 || static_cast<double>(c) != 1.0) fail_mask |= 1u << 19;

    if (static_cast<double>(sub(df64{5.0}, df64{2.25})) != 2.75) fail_mask |= 1u << 20;
    if (static_cast<double>(sub(tf72{5.0}, tf72{2.25})) != 2.75) fail_mask |= 1u << 21;

    bfp64::split_acc sa;
    if (sa.hi != 0LL || sa.mid != 0LL) fail_mask |= 1u << 22;
    tc::acc ta;
    if (ta.d0 != 0 || ta.d1 != 0 || ta.d2 != 0 || ta.d3 != 0) fail_mask |= 1u << 23;
    ozaki2::crt_acc oa;
    if (oa.s0 != 0.0f || oa.s1 != 0.0f || oa.s2 != 0.0f || oa.s3 != 0.0f || oa.s4 != 0.0f ||
        oa.s5 != 0.0f) {
        fail_mask |= 1u << 24;
    }

    auto sp = bfp64::split(0x00000003FFFFFFFFLL);
    if ((static_cast<int64_t>(sp.hi) << 32) + static_cast<int64_t>(sp.lo) != 0x00000003FFFFFFFFLL) {
        fail_mask |= 1u << 25;
    }
    if (sp.lo != -1 || sp.hi != 4) fail_mask |= 1u << 26;

    *out_fail_mask = fail_mask;
}

template <ufp64_like U>
__global__ void k_test_round_ops(
    const double* xs,
    const int* ns,
    double* out_ldexp,
    double* out_trunc,
    double* out_floor,
    double* out_ceil,
    int count
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= count) return;
    U u{xs[i]};
    out_ldexp[i] = static_cast<double>(ldexp(u, ns[i]));
    out_trunc[i] = static_cast<double>(trunc(u));
    out_floor[i] = static_cast<double>(floor(u));
    out_ceil[i] = static_cast<double>(ceil(u));
}

template <ufp64_like U>
__global__ void k_test_round_raw_max_mant(double* out_vals) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;
    U max_normal_m = U::from_raw(1LL << 61, 1021.0f);
    out_vals[0] = static_cast<double>(ldexp(max_normal_m, 1));
    out_vals[1] = static_cast<double>(ldexp(max_normal_m, 2));
    U two_pow_52 = U::from_raw(1LL << 61, 51.0f);
    out_vals[2] = static_cast<double>(floor(two_pow_52));
    out_vals[3] = static_cast<double>(ceil(two_pow_52));
    out_vals[4] = static_cast<double>(trunc(two_pow_52));
}

template <ufp64_like U>
__global__ void k_test_warp_and_soa(const double* in, double* out_soa, double* out_shfl) {
    __shared__ soa_array<U, 32> tile;
    int lane = static_cast<int>(threadIdx.x & 31);
    U v{in[lane]};
    tile.store(lane, v);
    __syncwarp();
    U loaded = tile.load(31 - lane);
    out_soa[lane] = static_cast<double>(loaded);

    U s_bcast = shfl_sync(0xFFFFFFFFu, v, (lane + 3) & 31);
    U s_down = shfl_down_sync(0xFFFFFFFFu, v, 5u);
    U s_up = shfl_up_sync(0xFFFFFFFFu, v, 5u);
    U s_xor = shfl_xor_sync(0xFFFFFFFFu, v, 1);
    out_shfl[lane] = static_cast<double>(s_bcast);
    out_shfl[32 + lane] = static_cast<double>(s_down);
    out_shfl[64 + lane] = static_cast<double>(s_up);
    out_shfl[96 + lane] = static_cast<double>(s_xor);
}

__global__ void k_test_warp_check_bool(const double* in, int* out_ok, int32_t* out_exp) {
    int warp_id = static_cast<int>((blockIdx.x * blockDim.x + threadIdx.x) >> 5);
    int lane = static_cast<int>(threadIdx.x & 31);
    auto res = bfp64::warp_check(in[warp_id * 32 + lane], 4);
    if (lane == 0) {
        out_ok[warp_id] = res ? 1 : 0;
        out_exp[warp_id] = res.exp;
    }
}

__global__ void k_dual_split_inc(int* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i < n) out[i] += 1;
}

template <bool UseUfp64, int TileSize>
__global__ void
k_dual_dyn_work(const double* a, const double* b, double* out, int* counts, int n, int* next_idx) {
    dual_pipe::for_each_tile(next_idx, n, TileSize, [&](int base) {
        const int i = base + static_cast<int>(threadIdx.x);
        if (i < n) {
            atomicAdd(&counts[i], 1);
            if constexpr (UseUfp64) {
                ufp64 ua{a[i]};
                ufp64 ub{b[i]};
                out[i] = static_cast<double>(fma(ua, ub, ua + ub));
            } else {
                out[i] = __fma_rn(a[i], b[i], __dadd_rn(a[i], b[i]));
            }
        }
    });
}

template <ufp64_like U>
void run_host_and_device_ergonomics() {
    // Host-side mixed arithmetic, comparisons, operators, and math.
    U x{3.0};
    EXPECT_EQ(static_cast<double>(x + 1.5), 4.5);
    EXPECT_EQ(static_cast<double>(1.5 + x), 4.5);
    EXPECT_EQ(static_cast<double>(x - 1), 2.0);
    EXPECT_EQ(static_cast<double>(5 - x), 2.0);
    EXPECT_EQ(static_cast<double>(x * 2.0f), 6.0);
    EXPECT_EQ(static_cast<double>(2.0f * x), 6.0);
    EXPECT_EQ(static_cast<double>(x / 2), 1.5);
    EXPECT_EQ(static_cast<double>(6.0 / x), 2.0);
    EXPECT_EQ(static_cast<double>(fma(x, 2.0, 1)), 7.0);
    EXPECT_EQ(static_cast<double>(fma(2.0, x, 1.0f)), 7.0);
    EXPECT_EQ(static_cast<double>(fma(2.0, 3.0, x)), 9.0);
    U acc{4.0};
    acc += 2.0;
    acc -= 1;
    acc *= 3.0f;
    acc /= 5;
    EXPECT_EQ(acc, 3.0);
    EXPECT_EQ(3.0, acc);
    EXPECT_NE(acc, 2.0);
    EXPECT_NE(2.0, acc);
    EXPECT_LT(acc, 4.0);
    EXPECT_LT(2.0, acc);
    EXPECT_LE(acc, 3.0);
    EXPECT_LE(3.0, acc);
    EXPECT_GT(acc, 2.0);
    EXPECT_GT(4.0, acc);
    EXPECT_GE(acc, 3.0);
    EXPECT_GE(3.0, acc);
    EXPECT_EQ(static_cast<double>(++acc), 4.0);
    EXPECT_EQ(static_cast<double>(acc++), 4.0);
    EXPECT_EQ(acc, 5.0);
    EXPECT_EQ(static_cast<double>(--acc), 4.0);
    EXPECT_EQ(static_cast<double>(acc--), 4.0);
    EXPECT_EQ(acc, 3.0);
    EXPECT_EQ(static_cast<double>(log(U{1.0})), 0.0);
    EXPECT_EQ(static_cast<double>(exp(U{0.0})), 1.0);
    auto [hs, hc] = sincos(U{0.0});
    EXPECT_EQ(static_cast<double>(hs), 0.0);
    EXPECT_EQ(static_cast<double>(hc), 1.0);
    EXPECT_EQ(static_cast<double>(sin(U{0.0})), 0.0);
    EXPECT_EQ(static_cast<double>(cos(U{0.0})), 1.0);
    EXPECT_EQ(static_cast<double>(sqrt(U{9.0})), 3.0);
    EXPECT_EQ(static_cast<double>(rsqrt(U{4.0})), 0.5);
    EXPECT_EQ(static_cast<double>(rcp(U{4.0})), 0.25);
    EXPECT_EQ(static_cast<double>(sqr(U{3.0})), 9.0);
    EXPECT_EQ(static_cast<double>(add_cancelling(U{1.0}, U{-1.0})), 0.0);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_fail_mask = cuda::make_buffer<uint32_t>(stream, pool, 1, cuda::no_init);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<32>),
        k_test_ergonomics_ops<U>,
        d_fail_mask.data()
    );
    uint32_t h_fail_mask = 0xFFFFFFFFu;
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{d_fail_mask.data(), 1},
        cuda::std::span<uint32_t>{&h_fail_mask, 1}
    );
    stream.sync();
    EXPECT_EQ(h_fail_mask, 0u) << "fail_mask=0x" << std::hex << h_fail_mask;
}

template <ufp64_like U>
void run_round_ops_suite(const std::vector<double>& h_xs, const std::vector<int>& h_ns) {
    const int count = static_cast<int>(h_xs.size());
    auto expect_bits = [](double got, double ref, const char* op, double x, int n) {
        if (std::isnan(ref)) {
            EXPECT_TRUE(std::isnan(got)) << op << " x=" << x << " n=" << n;
        } else {
            EXPECT_EQ(std::bit_cast<uint64_t>(got), std::bit_cast<uint64_t>(ref))
                << op << " x=" << x << " n=" << n << " got=" << got << " ref=" << ref;
        }
    };

    for (int i = 0; i < count; ++i) {
        U u{h_xs[i]};
        expect_bits(
            static_cast<double>(ldexp(u, h_ns[i])),
            std::ldexp(h_xs[i], h_ns[i]),
            "h_ldexp",
            h_xs[i],
            h_ns[i]
        );
        expect_bits(
            static_cast<double>(trunc(u)), std::trunc(h_xs[i]), "h_trunc", h_xs[i], h_ns[i]
        );
        expect_bits(
            static_cast<double>(floor(u)), std::floor(h_xs[i]), "h_floor", h_xs[i], h_ns[i]
        );
        expect_bits(static_cast<double>(ceil(u)), std::ceil(h_xs[i]), "h_ceil", h_xs[i], h_ns[i]);
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_xs = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_ns = cuda::make_buffer<int>(stream, pool, count, cuda::no_init);
    auto d_ld = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_tr = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_fl = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_ce = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_raw = cuda::make_buffer<double>(stream, pool, 5, cuda::no_init);

    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_xs.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{d_xs.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int>{h_ns.data(), static_cast<size_t>(count)},
        cuda::std::span<int>{d_ns.data(), static_cast<size_t>(count)}
    );
    cuda::launch(
        stream,
        cuda::distribute<128>(count),
        k_test_round_ops<U>,
        d_xs.data(),
        d_ns.data(),
        d_ld.data(),
        d_tr.data(),
        d_fl.data(),
        d_ce.data(),
        count
    );
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<1>),
        k_test_round_raw_max_mant<U>,
        d_raw.data()
    );

    std::vector<double> h_ld(count), h_tr(count), h_fl(count), h_ce(count), h_raw(5);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_ld.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{h_ld.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_tr.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{h_tr.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_fl.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{h_fl.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_ce.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{h_ce.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_raw.data(), 5},
        cuda::std::span<double>{h_raw.data(), 5}
    );
    stream.sync();

    for (int i = 0; i < count; ++i) {
        expect_bits(h_ld[i], std::ldexp(h_xs[i], h_ns[i]), "d_ldexp", h_xs[i], h_ns[i]);
        expect_bits(h_tr[i], std::trunc(h_xs[i]), "d_trunc", h_xs[i], h_ns[i]);
        expect_bits(h_fl[i], std::floor(h_xs[i]), "d_floor", h_xs[i], h_ns[i]);
        expect_bits(h_ce[i], std::ceil(h_xs[i]), "d_ceil", h_xs[i], h_ns[i]);
    }
    if constexpr (detail::unpacked::is_exact_v<U>) {
        EXPECT_EQ(h_raw[0], std::ldexp(1.0, 1023));
        EXPECT_TRUE(std::isinf(h_raw[1]) && h_raw[1] > 0.0);
        EXPECT_EQ(h_raw[2], std::ldexp(1.0, 52));
        EXPECT_EQ(h_raw[3], std::ldexp(1.0, 52));
        EXPECT_EQ(h_raw[4], std::ldexp(1.0, 52));
    }
}

template <ufp64_like U>
void run_warp_and_soa_suite() {
    std::array<double, 32> h_in{};
    h_in[0] = 0.0;
    h_in[1] = -0.0;
    h_in[2] = std::numeric_limits<double>::infinity();
    h_in[3] = -std::numeric_limits<double>::infinity();
    h_in[4] = std::numeric_limits<double>::quiet_NaN();
    h_in[5] = std::numeric_limits<double>::denorm_min();
    h_in[6] = -std::numeric_limits<double>::denorm_min();
    h_in[7] = std::numeric_limits<double>::min();
    h_in[8] = std::numeric_limits<double>::max();
    h_in[9] = std::numeric_limits<double>::lowest();
    for (int i = 10; i < 32; ++i) h_in[i] = std::ldexp(static_cast<double>(i - 20) + 0.375, i - 16);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<double>(stream, pool, 32, cuda::no_init);
    auto d_soa = cuda::make_buffer<double>(stream, pool, 32, cuda::no_init);
    auto d_shfl = cuda::make_buffer<double>(stream, pool, 128, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), 32},
        cuda::std::span<double>{d_in.data(), 32}
    );
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<32>),
        k_test_warp_and_soa<U>,
        d_in.data(),
        d_soa.data(),
        d_shfl.data()
    );

    std::array<double, 32> h_soa{};
    std::array<double, 128> h_shfl{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_soa.data(), 32},
        cuda::std::span<double>{h_soa.data(), 32}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_shfl.data(), 128},
        cuda::std::span<double>{h_shfl.data(), 128}
    );
    stream.sync();

    auto check = [](double got, double ref, const char* tag, int lane) {
        if (std::isnan(ref)) {
            EXPECT_TRUE(std::isnan(got)) << tag << " lane=" << lane;
        } else {
            EXPECT_EQ(std::bit_cast<uint64_t>(got), std::bit_cast<uint64_t>(ref))
                << tag << " lane=" << lane;
        }
    };
    for (int lane = 0; lane < 32; ++lane) {
        check(h_soa[lane], h_in[31 - lane], "soa", lane);
        check(h_shfl[lane], h_in[(lane + 3) & 31], "shfl_sync", lane);
        check(h_shfl[32 + lane], h_in[(lane + 5 < 32) ? (lane + 5) : lane], "shfl_down", lane);
        check(h_shfl[64 + lane], h_in[(lane >= 5) ? (lane - 5) : lane], "shfl_up", lane);
        check(h_shfl[96 + lane], h_in[lane ^ 1], "shfl_xor", lane);
    }
}

}  // namespace

TEST(ErgonomicsTest, HostAndDeviceMixedOpsMathAndDefaultAcc) {
    run_host_and_device_ergonomics<ufp64>();
    run_host_and_device_ergonomics<ufp64_pure>();
    run_host_and_device_ergonomics<ufp64_fast>();

    // Host df64 / tf72 arithmetic including sub() and log_fast().
    df64 da{1.5}, db{2.25};
    EXPECT_NEAR(static_cast<double>(sub(db, da)), 0.75, 1e-13);
    EXPECT_NEAR(static_cast<double>(((da + db) * (db - da)) / db), 1.25, 1e-13);
    EXPECT_NEAR(static_cast<double>(fma(da, db, df64{1.0})), 4.375, 1e-13);
    EXPECT_NEAR(static_cast<double>(sqrt(df64{9.0})), 3.0, 1e-13);
    EXPECT_NEAR(static_cast<double>(rsqrt(df64{4.0})), 0.5, 1e-13);
    EXPECT_NEAR(static_cast<double>(log_fast(df64{std::exp(1.25)})), 1.25, 1e-13);

    tf72 ta{1.5}, tb{2.25};
    EXPECT_NEAR(static_cast<double>(sub(tb, ta)), 0.75, 1e-15);
    EXPECT_NEAR(static_cast<double>((ta + tb) * (tb - ta)), 2.8125, 1e-15);
    EXPECT_NEAR(static_cast<double>(fma(ta, tb, tf72{1.0})), 4.375, 1e-15);
    EXPECT_NEAR(static_cast<double>(mul_anchored(ta, tb)), 3.375, 1e-15);
}

TEST(ErgonomicsTest, LdexpFloorCeilTruncBitExact) {
    std::vector<double> vals = {
        0.0,
        -0.0,
        std::numeric_limits<double>::infinity(),
        -std::numeric_limits<double>::infinity(),
        std::numeric_limits<double>::quiet_NaN(),
        std::numeric_limits<double>::denorm_min(),
        -std::numeric_limits<double>::denorm_min(),
        std::numeric_limits<double>::min(),
        -std::numeric_limits<double>::min(),
        std::numeric_limits<double>::max(),
        std::numeric_limits<double>::lowest(),
        0.5,
        -0.5,
        1.0,
        -1.0,
        1.5,
        -1.5,
        std::nextafter(1.0, 0.0),
        std::nextafter(-1.0, 0.0),
        std::ldexp(1.0, 52) - 0.5,
        -(std::ldexp(1.0, 52) - 0.5),
        std::ldexp(1.0, 52) + 0.5,
        std::ldexp(1.0, 52),
        -std::ldexp(1.0, 52),
    };
    const std::array<int, 13> shifts = {
        INT32_MIN,
        -4097,
        -1075,
        -1074,
        -1023,
        -1,
        0,
        1,
        52,
        1023,
        1024,
        4097,
        INT32_MAX,
    };

    std::vector<double> h_xs;
    std::vector<int> h_ns;
    for (double v : vals) {
        for (int n : shifts) {
            h_xs.push_back(v);
            h_ns.push_back(n);
        }
    }
    std::mt19937_64 rng(0xE4601234ULL);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < 256; ++i) {
        uint64_t bits = rng();
        double v = std::bit_cast<double>(bits);
        int n = static_cast<int>(rng() % 2401u) - 1200;
        h_xs.push_back(v);
        h_ns.push_back(n);
    }

    run_round_ops_suite<ufp64>(h_xs, h_ns);
    run_round_ops_suite<ufp64_pure>(h_xs, h_ns);
    run_round_ops_suite<ufp64_fast>(h_xs, h_ns);
}

TEST(ErgonomicsTest, WarpShufflesSoaArrayCheckBoolAndZeroCounterRunner) {
    run_warp_and_soa_suite<ufp64>();
    run_warp_and_soa_suite<ufp64_pure>();

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    std::array<double, 64> h_in{};
    for (int i = 0; i < 32; ++i) {
        h_in[i] = std::ldexp(1.0, (i & 3));
        h_in[32 + i] = std::ldexp(1.0, 0);
    }
    h_in[32 + 17] = std::ldexp(1.0, 10);
    auto d_in = cuda::make_buffer<double>(stream, pool, 64, cuda::no_init);
    auto d_ok = cuda::make_buffer<int>(stream, pool, 2, cuda::no_init);
    auto d_exp = cuda::make_buffer<int32_t>(stream, pool, 2, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), 64},
        cuda::std::span<double>{d_in.data(), 64}
    );
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<64>),
        k_test_warp_check_bool,
        d_in.data(),
        d_ok.data(),
        d_exp.data()
    );
    std::array<int, 2> h_ok{};
    std::array<int32_t, 2> h_exp{};
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{d_ok.data(), 2}, cuda::std::span<int>{h_ok.data(), 2}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int32_t>{d_exp.data(), 2},
        cuda::std::span<int32_t>{h_exp.data(), 2}
    );
    stream.sync();
    EXPECT_EQ(h_ok[0], 1);
    EXPECT_EQ(h_exp[0], 3);
    EXPECT_EQ(h_ok[1], 0);
    EXPECT_EQ(h_exp[1], 10);

    dual_pipe::runner runner(dev);
    EXPECT_EQ(runner.counter_ptr(), nullptr);
    auto d_vals = cuda::make_buffer<int>(stream, pool, 64, cuda::no_init);
    cuda::fill_bytes(stream, cuda::std::span<int>{d_vals.data(), 64}, 0);
    runner.launch_split(
        stream,
        [&](cuda::stream_ref aux) {
            cuda::launch(aux, cuda::distribute<32>(32), k_dual_split_inc, d_vals.data(), 32);
        },
        [&](cuda::stream_ref main_s) {
            cuda::launch(
                main_s, cuda::distribute<32>(32), k_dual_split_inc, d_vals.data() + 32, 32
            );
        }
    );
    std::array<int, 64> h_vals{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int>{d_vals.data(), 64},
        cuda::std::span<int>{h_vals.data(), 64}
    );
    stream.sync();
    for (int v : h_vals) EXPECT_EQ(v, 1);
}

TEST(DualPipeDynamic, WorkStealingCoverageAndReset) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    dual_pipe::runner runner(dev);
    EXPECT_EQ(runner.counter_ptr(), nullptr);

    auto run_case = [&](int total, int tile_size) {
        const auto buf_n = static_cast<std::size_t>(std::max(total, 1));
        std::vector<double> ha(buf_n), hb(buf_n), h_ref(buf_n);
        for (int i = 0; i < total; ++i) {
            ha[static_cast<std::size_t>(i)] = 1.0 + static_cast<double>(i) * 0.003125;
            hb[static_cast<std::size_t>(i)] = -2.5 + static_cast<double>(i) * 0.001953125;
            h_ref[static_cast<std::size_t>(i)] = std::fma(
                ha[static_cast<std::size_t>(i)],
                hb[static_cast<std::size_t>(i)],
                ha[static_cast<std::size_t>(i)] + hb[static_cast<std::size_t>(i)]
            );
        }
        auto da = cuda::make_buffer<double>(stream, pool, buf_n, cuda::no_init);
        auto db = cuda::make_buffer<double>(stream, pool, buf_n, cuda::no_init);
        auto d_out = cuda::make_buffer<double>(stream, pool, buf_n, cuda::no_init);
        auto d_counts = cuda::make_buffer<int>(
            stream, pool, static_cast<std::size_t>(total) + 1, cuda::no_init
        );
        cuda::fill_bytes(
            stream, cuda::std::span<int>{d_counts.data(), static_cast<std::size_t>(total) + 1}, 0
        );
        if (total > 0) {
            cuda::copy_bytes(
                stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), buf_n}
            );
            cuda::copy_bytes(
                stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), buf_n}
            );
        }
        auto launch_pair = [&](auto k_nat, auto k_emu, int block) {
            const int nat_max = runner.max_blocks_per_sm(k_nat, block);
            const int emu_max = runner.max_blocks_per_sm(k_emu, block);
            EXPECT_GT(nat_max, 0);
            EXPECT_GT(emu_max, 0);
            runner.launch_dynamic(
                stream,
                [&](cuda::stream_ref aux, int* ctr) {
                    cuda::launch(
                        aux,
                        cuda::make_config(cuda::grid_dims(2), cuda::block_dims(block)),
                        k_nat,
                        da.data(),
                        db.data(),
                        d_out.data(),
                        d_counts.data(),
                        total,
                        ctr
                    );
                },
                [&](cuda::stream_ref main_s, int* ctr) {
                    cuda::launch(
                        main_s,
                        cuda::make_config(cuda::grid_dims(4), cuda::block_dims(block)),
                        k_emu,
                        da.data(),
                        db.data(),
                        d_out.data(),
                        d_counts.data(),
                        total,
                        ctr
                    );
                }
            );
        };
        if (tile_size == 128) {
            launch_pair(k_dual_dyn_work<false, 128>, k_dual_dyn_work<true, 128>, 128);
        } else {
            launch_pair(k_dual_dyn_work<false, 64>, k_dual_dyn_work<true, 64>, 64);
        }

        std::vector<int> h_counts(static_cast<std::size_t>(total) + 1);
        std::vector<double> h_out(buf_n);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{d_counts.data(), h_counts.size()},
            cuda::std::span<int>{h_counts}
        );
        if (total > 0) {
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{d_out.data(), buf_n},
                cuda::std::span<double>{h_out}
            );
        }
        stream.sync();
        for (int i = 0; i < total; ++i) {
            EXPECT_EQ(h_counts[static_cast<std::size_t>(i)], 1)
                << "total=" << total << " idx=" << i;
            EXPECT_EQ(
                std::bit_cast<uint64_t>(h_out[static_cast<std::size_t>(i)]),
                std::bit_cast<uint64_t>(h_ref[static_cast<std::size_t>(i)])
            ) << "total="
              << total << " idx=" << i;
        }
        EXPECT_EQ(h_counts[static_cast<std::size_t>(total)], 0) << "canary touched";
    };

    run_case(10007, 128);
    run_case(0, 64);
    run_case(1, 64);
    run_case(4099, 64);
}

__global__ void k_signed_zero_parity(double* out) {
    ufp64 nz{-0.0};
    ufp64 pz{0.0};
    ufp64 one{1.0};
    ufp64 three{3.0};
    ufp64 two{2.0};
    out[0] = static_cast<double>(expm1(nz));
    out[1] = static_cast<double>(log1p(nz));
    out[2] = static_cast<double>(tan(nz));
    out[3] = static_cast<double>(atan(nz));
    out[4] = static_cast<double>(atan2(nz, one));
    out[5] = static_cast<double>(cbrt(nz));
    out[6] = static_cast<double>(sinh(nz));
    out[7] = static_cast<double>(tanh(nz));
    out[8] = static_cast<double>(pow(nz, three));
    out[9] = static_cast<double>(pow(nz, two));
    out[10] = static_cast<double>(atan2(nz, -one));
    out[11] = static_cast<double>(atan2(pz, -one));
}

TEST(Ufp64MathEdgeCases, HostDeviceSignedZeroParity) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(stream, pool, 12, cuda::no_init);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<1>),
        k_signed_zero_parity,
        d_out.data()
    );
    std::array<double, 12> dev_out{};
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_out.data(), 12}, cuda::std::span<double>{dev_out}
    );
    stream.sync();

    ufp64 nz{-0.0};
    ufp64 pz{0.0};
    ufp64 one{1.0};
    ufp64 three{3.0};
    ufp64 two{2.0};
    std::array<double, 12> host_out = {
        static_cast<double>(expm1(nz)),
        static_cast<double>(log1p(nz)),
        static_cast<double>(tan(nz)),
        static_cast<double>(atan(nz)),
        static_cast<double>(atan2(nz, one)),
        static_cast<double>(cbrt(nz)),
        static_cast<double>(sinh(nz)),
        static_cast<double>(tanh(nz)),
        static_cast<double>(pow(nz, three)),
        static_cast<double>(pow(nz, two)),
        static_cast<double>(atan2(nz, -one)),
        static_cast<double>(atan2(pz, -one)),
    };
    for (std::size_t i = 0; i < 12; ++i) {
        EXPECT_EQ(std::bit_cast<uint64_t>(dev_out[i]), std::bit_cast<uint64_t>(host_out[i]))
            << "idx=" << i << " dev=" << dev_out[i] << " host=" << host_out[i];
    }
    EXPECT_TRUE(std::signbit(dev_out[0]));
    EXPECT_TRUE(std::signbit(dev_out[1]));
    EXPECT_TRUE(std::signbit(dev_out[2]));
    EXPECT_TRUE(std::signbit(dev_out[3]));
    EXPECT_TRUE(std::signbit(dev_out[4]));
    EXPECT_TRUE(std::signbit(dev_out[5]));
    EXPECT_TRUE(std::signbit(dev_out[6]));
    EXPECT_TRUE(std::signbit(dev_out[7]));
    EXPECT_TRUE(std::signbit(dev_out[8]));
    EXPECT_FALSE(std::signbit(dev_out[9]));
    EXPECT_TRUE(std::signbit(dev_out[10]));
    EXPECT_FALSE(std::signbit(dev_out[11]));
}

namespace {

struct DirectedOut {
    double v[18];
};

template <typename U>
__global__ void
k_test_directed_emu(const double* a, const double* b, const double* c, DirectedOut* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    U ua{a[i]};
    U ub{b[i]};
    U uc{c[i]};
    DirectedOut r{};
    r.v[0] = static_cast<double>(add_rz(ua, ub));
    r.v[1] = static_cast<double>(add_rd(ua, ub));
    r.v[2] = static_cast<double>(add_ru(ua, ub));
    r.v[3] = static_cast<double>(sub_rz(ua, ub));
    r.v[4] = static_cast<double>(sub_rd(ua, ub));
    r.v[5] = static_cast<double>(sub_ru(ua, ub));
    r.v[6] = static_cast<double>(mul_rz(ua, ub));
    r.v[7] = static_cast<double>(mul_rd(ua, ub));
    r.v[8] = static_cast<double>(mul_ru(ua, ub));
    r.v[9] = static_cast<double>(fma_rz(ua, ub, uc));
    r.v[10] = static_cast<double>(fma_rd(ua, ub, uc));
    r.v[11] = static_cast<double>(fma_ru(ua, ub, uc));
    r.v[12] = static_cast<double>(div_rz(ua, ub));
    r.v[13] = static_cast<double>(div_rd(ua, ub));
    r.v[14] = static_cast<double>(div_ru(ua, ub));
    r.v[15] = static_cast<double>(sqrt_rz(ua));
    r.v[16] = static_cast<double>(sqrt_rd(ua));
    r.v[17] = static_cast<double>(sqrt_ru(ua));
    out[i] = r;
}

__global__ void
k_test_directed_native(const double* a, const double* b, const double* c, DirectedOut* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double da = a[i];
    double db = b[i];
    double dc = c[i];
    DirectedOut r{};
    r.v[0] = __dadd_rz(da, db);
    r.v[1] = __dadd_rd(da, db);
    r.v[2] = __dadd_ru(da, db);
    r.v[3] = __dsub_rz(da, db);
    r.v[4] = __dsub_rd(da, db);
    r.v[5] = __dsub_ru(da, db);
    r.v[6] = __dmul_rz(da, db);
    r.v[7] = __dmul_rd(da, db);
    r.v[8] = __dmul_ru(da, db);
    r.v[9] = __fma_rz(da, db, dc);
    r.v[10] = __fma_rd(da, db, dc);
    r.v[11] = __fma_ru(da, db, dc);
    r.v[12] = __ddiv_rz(da, db);
    r.v[13] = __ddiv_rd(da, db);
    r.v[14] = __ddiv_ru(da, db);
    r.v[15] = __dsqrt_rz(da);
    r.v[16] = __dsqrt_rd(da);
    r.v[17] = __dsqrt_ru(da);
    out[i] = r;
}

struct CmathUtilOut {
    double v[11];
    long lr;
    long long llr;
    int fexp;
    int ilb;
    int rquo;
};

template <typename U>
__global__ void k_test_cmath_utils_emu(const double* a, const double* b, CmathUtilOut* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    U ua{a[i]};
    U ub{b[i]};
    CmathUtilOut r{};
    r.v[0] = static_cast<double>(fp64_emu::round(ua));
    r.v[1] = static_cast<double>(fp64_emu::rint(ua));
    r.v[2] = static_cast<double>(fp64_emu::nearbyint(ua));
    r.lr = fp64_emu::lround(ua);
    r.llr = fp64_emu::llround(ua);
    r.v[3] = static_cast<double>(fp64_emu::frexp(ua, &r.fexp));
    U ip{};
    r.v[4] = static_cast<double>(fp64_emu::modf(ua, &ip));
    r.v[5] = static_cast<double>(ip);
    r.ilb = fp64_emu::ilogb(ua);
    r.v[6] = static_cast<double>(fp64_emu::logb(ua));
    r.v[7] = static_cast<double>(fp64_emu::nextafter(ua, ub));
    r.v[8] = static_cast<double>(fp64_emu::fmod(ua, ub));
    r.v[9] = static_cast<double>(fp64_emu::remquo(ua, ub, &r.rquo));
    r.v[10] = static_cast<double>(fp64_emu::fdim(ua, ub));
    out[i] = r;
}

__global__ void
k_test_cmath_utils_native(const double* a, const double* b, CmathUtilOut* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double da = a[i];
    double db = b[i];
    CmathUtilOut r{};
    r.v[0] = ::round(da);
    r.v[1] = ::rint(da);
    r.v[2] = ::nearbyint(da);
    r.lr = ::lround(da);
    r.llr = ::llround(da);
    r.v[3] = ::frexp(da, &r.fexp);
    double ip = 0.0;
    r.v[4] = ::modf(da, &ip);
    r.v[5] = ip;
    r.ilb = ::ilogb(da);
    r.v[6] = ::logb(da);
    r.v[7] = ::nextafter(da, db);
    r.v[8] = ::fmod(da, db);
    r.v[9] = ::remquo(da, db, &r.rquo);
    r.v[10] = ::fdim(da, db);
    out[i] = r;
}

}  // namespace

TEST(Ufp64DirectedRounding, BitExactVsHardwareAllModes) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::vector<double> specials = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        -2.0,
        3.0,
        -3.0,
        4.0,
        9.0,
        2.25,
        0.5,
        -0.5,
        std::nextafter(1.0, 0.0),
        std::nextafter(1.0, 2.0),
        std::nextafter(-1.0, -2.0),
        std::nextafter(-1.0, 0.0),
        std::numeric_limits<double>::denorm_min(),
        -std::numeric_limits<double>::denorm_min(),
        std::numeric_limits<double>::min(),
        -std::numeric_limits<double>::min(),
        std::numeric_limits<double>::max(),
        -std::numeric_limits<double>::max(),
        1e308,
        -1e308,
        1e-308,
        -1e-308,
        std::numeric_limits<double>::infinity(),
        -std::numeric_limits<double>::infinity(),
        std::numeric_limits<double>::quiet_NaN(),
    };

    std::vector<double> ha, hb, hc;
    for (double x : specials) {
        for (double y : specials) {
            ha.push_back(x);
            hb.push_back(y);
            hc.push_back(-x);
            ha.push_back(x);
            hb.push_back(y);
            hc.push_back(0.0);
        }
    }
    std::mt19937_64 rng(0xD1EC7ED2026ULL);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < 16384; ++i) {
        auto rand_d = [&]() -> double {
            int cls = static_cast<int>(rng() % 6);
            if (cls == 0) {
                return std::ldexp(
                    static_cast<double>(static_cast<int64_t>(rng() & ((1ULL << 53) - 1))) *
                        (rng() & 1 ? -1.0 : 1.0),
                    static_cast<int>(rng() % 40) - 72
                );
            }
            if (cls == 1) {
                return std::bit_cast<double>(
                    (rng() & (1ULL << 63)) | ((rng() % 5 + 1) << 52) | (rng() & 0xFFFFFFFFFFFFFULL)
                );
            }
            if (cls == 2) {
                return std::bit_cast<double>(
                    (rng() & (1ULL << 63)) | ((2046ULL - (rng() % 5)) << 52) |
                    (rng() & 0xFFFFFFFFFFFFFULL)
                );
            }
            if (cls == 3) {
                return std::bit_cast<double>((rng() & (1ULL << 63)) | (rng() & 0xFFFFFFFFFFFFFULL));
            }
            double u = std::uniform_real_distribution<double>(-10.0, 10.0)(rng);
            return std::ldexp(u, static_cast<int>(rng() % 60) - 30);
        };
        double a = rand_d();
        double b = rand_d();
        double c = (i % 4 == 0) ? -(a * b) : rand_d();
        ha.push_back(a);
        hb.push_back(b);
        hc.push_back(c);
    }

    const std::size_t n_sz = ha.size();
    const int n = static_cast<int>(n_sz);
    auto da = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_ref = cuda::make_buffer<DirectedOut>(stream, pool, n_sz, cuda::no_init);
    auto d_ufp = cuda::make_buffer<DirectedOut>(stream, pool, n_sz, cuda::no_init);
    auto d_pure = cuda::make_buffer<DirectedOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), n_sz}
    );

    auto cfg = cuda::distribute<256>(n);
    cuda::launch(
        stream, cfg, k_test_directed_native, da.data(), db.data(), dc.data(), d_ref.data(), n
    );
    cuda::launch(
        stream, cfg, k_test_directed_emu<ufp64>, da.data(), db.data(), dc.data(), d_ufp.data(), n
    );
    cuda::launch(
        stream,
        cfg,
        k_test_directed_emu<ufp64_pure>,
        da.data(),
        db.data(),
        dc.data(),
        d_pure.data(),
        n
    );

    std::vector<DirectedOut> h_ref(n_sz), h_ufp(n_sz), h_pure(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const DirectedOut>{d_ref.data(), n_sz},
        cuda::std::span<DirectedOut>{h_ref}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const DirectedOut>{d_ufp.data(), n_sz},
        cuda::std::span<DirectedOut>{h_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const DirectedOut>{d_pure.data(), n_sz},
        cuda::std::span<DirectedOut>{h_pure}
    );
    stream.sync();

    static constexpr const char* kOpNames[18] = {
        "add_rz",
        "add_rd",
        "add_ru",
        "sub_rz",
        "sub_rd",
        "sub_ru",
        "mul_rz",
        "mul_rd",
        "mul_ru",
        "fma_rz",
        "fma_rd",
        "fma_ru",
        "div_rz",
        "div_rd",
        "div_ru",
        "sqrt_rz",
        "sqrt_rd",
        "sqrt_ru",
    };
    for (int i = 0; i < n; ++i) {
        for (int op = 0; op < 18; ++op) {
            double ref = h_ref[i].v[op];
            for (int m = 0; m < 2; ++m) {
                double got = (m == 0) ? h_ufp[i].v[op] : h_pure[i].v[op];
                const char* mode = (m == 0) ? "ufp64" : "ufp64_pure";
                if (std::isnan(ref)) {
                    ASSERT_TRUE(std::isnan(got))
                        << mode << " " << kOpNames[op] << " i=" << i << " a=" << ha[i]
                        << " b=" << hb[i] << " c=" << hc[i];
                } else {
                    ASSERT_EQ(std::bit_cast<uint64_t>(got), std::bit_cast<uint64_t>(ref))
                        << mode << " " << kOpNames[op] << " i=" << i << " a=" << ha[i]
                        << " b=" << hb[i] << " c=" << hc[i] << " got=" << got << " ref=" << ref;
                }
            }
        }
    }

    // Host directed rounding sanity check.
    ufp64 h1{1.0};
    ufp64 h3{3.0};
    EXPECT_LT(static_cast<double>(div_rd(h1, h3)), static_cast<double>(div_ru(h1, h3)));
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(div_rz(h1, h3))),
        std::bit_cast<uint64_t>(static_cast<double>(div_rd(h1, h3)))
    );
    EXPECT_TRUE(std::signbit(static_cast<double>(sub_rd(h1, h1))));
    EXPECT_FALSE(std::signbit(static_cast<double>(sub_ru(h1, h1))));
}

TEST(Ufp64CmathUtilities, BitExactVsStdAllOps) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::vector<double> vals = {
        0.0,
        -0.0,
        0.25,
        -0.25,
        0.5,
        -0.5,
        0.75,
        -0.75,
        1.0,
        -1.0,
        1.5,
        -1.5,
        2.5,
        -2.5,
        3.5,
        -3.5,
        42.125,
        -42.875,
        std::nextafter(0.5, 0.0),
        std::nextafter(0.5, 1.0),
        std::nextafter(-0.5, 0.0),
        std::nextafter(-0.5, -1.0),
        std::ldexp(1.0, 52) + 0.5,
        std::ldexp(1.0, 53),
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

    std::vector<double> ha, hb;
    for (double x : vals) {
        for (double y : vals) {
            ha.push_back(x);
            hb.push_back(y);
        }
    }
    std::mt19937_64 rng(0xC3A742026ULL);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < 4096; ++i) {
        double a = std::ldexp(
            std::uniform_real_distribution<double>(-100.0, 100.0)(rng),
            static_cast<int>(rng() % 80) - 40
        );
        double b = std::ldexp(
            std::uniform_real_distribution<double>(-100.0, 100.0)(rng),
            static_cast<int>(rng() % 80) - 40
        );
        ha.push_back(a);
        hb.push_back(b);
    }

    const std::size_t n_sz = ha.size();
    const int n = static_cast<int>(n_sz);
    auto da = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_ref = cuda::make_buffer<CmathUtilOut>(stream, pool, n_sz, cuda::no_init);
    auto d_ufp = cuda::make_buffer<CmathUtilOut>(stream, pool, n_sz, cuda::no_init);
    auto d_pure = cuda::make_buffer<CmathUtilOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), n_sz}
    );

    auto cfg = cuda::distribute<256>(n);
    cuda::launch(stream, cfg, k_test_cmath_utils_native, da.data(), db.data(), d_ref.data(), n);
    cuda::launch(stream, cfg, k_test_cmath_utils_emu<ufp64>, da.data(), db.data(), d_ufp.data(), n);
    cuda::launch(
        stream, cfg, k_test_cmath_utils_emu<ufp64_pure>, da.data(), db.data(), d_pure.data(), n
    );

    std::vector<CmathUtilOut> h_ref(n_sz), h_ufp(n_sz), h_pure(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CmathUtilOut>{d_ref.data(), n_sz},
        cuda::std::span<CmathUtilOut>{h_ref}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CmathUtilOut>{d_ufp.data(), n_sz},
        cuda::std::span<CmathUtilOut>{h_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CmathUtilOut>{d_pure.data(), n_sz},
        cuda::std::span<CmathUtilOut>{h_pure}
    );
    stream.sync();

    static constexpr const char* kNames[11] = {
        "round",
        "rint",
        "nearbyint",
        "frexp_m",
        "modf_f",
        "modf_i",
        "logb",
        "nextafter",
        "fmod",
        "remquo",
        "fdim",
    };
    for (int i = 0; i < n; ++i) {
        const auto& ref = h_ref[i];
        for (int m = 0; m < 2; ++m) {
            const auto& got = (m == 0) ? h_ufp[i] : h_pure[i];
            const char* mode = (m == 0) ? "ufp64" : "ufp64_pure";
            for (int op = 0; op < 11; ++op) {
                if (std::isnan(ref.v[op])) {
                    ASSERT_TRUE(std::isnan(got.v[op])) << mode << " " << kNames[op] << " i=" << i
                                                       << " a=" << ha[i] << " b=" << hb[i];
                } else {
                    ASSERT_EQ(
                        std::bit_cast<uint64_t>(got.v[op]), std::bit_cast<uint64_t>(ref.v[op])
                    ) << mode
                      << " " << kNames[op] << " i=" << i << " a=" << ha[i] << " b=" << hb[i]
                      << " got=" << got.v[op] << " ref=" << ref.v[op];
                }
            }
            if (std::isfinite(ha[i]) && std::abs(ha[i]) < 9e18) {
                ASSERT_EQ(got.lr, ref.lr) << mode << " lround a=" << ha[i];
                ASSERT_EQ(got.llr, ref.llr) << mode << " llround a=" << ha[i];
            }
            if (std::isfinite(ha[i])) {
                ASSERT_EQ(got.fexp, ref.fexp) << mode << " frexp_e a=" << ha[i];
            }
            ASSERT_EQ(got.ilb, ref.ilb) << mode << " ilogb a=" << ha[i];
            if (std::isfinite(ha[i]) && std::isfinite(hb[i]) && hb[i] != 0.0) {
                // C++ standard guarantees remquo sign and low 3 quotient bits match.
                ASSERT_EQ(got.rquo < 0, ref.rquo < 0)
                    << mode << " remquo sign a=" << ha[i] << " b=" << hb[i];
                ASSERT_EQ(std::abs(got.rquo) & 7, std::abs(ref.rquo) & 7)
                    << mode << " remquo low3 a=" << ha[i] << " b=" << hb[i] << " got=" << got.rquo
                    << " ref=" << ref.rquo;
            }
        }
    }
}

namespace {

template <ufp64_mode Mode>
__global__ void
k_test_atomics(const double* vals, double* out_sum, double* out_min, double* out_max, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double v = vals[i];
    atomic_add<Mode>(out_sum, v);
    atomic_min<Mode>(out_min, v);
    atomic_max<Mode>(out_max, v);
}

struct ComplexOut {
    double add_re, add_im;
    double sub_re, sub_im;
    double mul_re, mul_im;
    double div_re, div_im;
    double big_div_re, big_div_im;
    double abs_v, arg_v;
    double sqrt_re, sqrt_im;
    double exp_re, exp_im;
    double log_re, log_im;
    double sin_re, sin_im;
    double cos_re, cos_im;
    double lim_max;
    double lim_eps;
    int lim_ok;
};

template <typename U>
__global__ void k_test_complex_and_limits(
    const double* ar,
    const double* ai,
    const double* br,
    const double* bi,
    ComplexOut* out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    complex<U> a{U{ar[i]}, U{ai[i]}};
    complex<U> b{U{br[i]}, U{bi[i]}};
    complex<U> s = a + b;
    complex<U> d = a - b;
    complex<U> p = a * b;
    complex<U> q = a / b;
    // Overflow-safe Smith division at 1e300 scale
    const U scale{1e300};
    complex<U> big_a = a * scale;
    complex<U> big_b = b * scale;
    complex<U> big_q = big_a / big_b;
    complex<U> sq = sqrt(a);
    complex<U> ex = exp(a);
    complex<U> lg = log(a);
    complex<U> sn = sin(a);
    complex<U> cs = cos(a);
    ComplexOut r{};
    r.add_re = static_cast<double>(s.re);
    r.add_im = static_cast<double>(s.im);
    r.sub_re = static_cast<double>(d.re);
    r.sub_im = static_cast<double>(d.im);
    r.mul_re = static_cast<double>(p.re);
    r.mul_im = static_cast<double>(p.im);
    r.div_re = static_cast<double>(q.re);
    r.div_im = static_cast<double>(q.im);
    r.big_div_re = static_cast<double>(big_q.re);
    r.big_div_im = static_cast<double>(big_q.im);
    r.abs_v = static_cast<double>(abs(a));
    r.arg_v = static_cast<double>(arg(a));
    r.sqrt_re = static_cast<double>(sq.re);
    r.sqrt_im = static_cast<double>(sq.im);
    r.exp_re = static_cast<double>(ex.re);
    r.exp_im = static_cast<double>(ex.im);
    r.log_re = static_cast<double>(lg.re);
    r.log_im = static_cast<double>(lg.im);
    r.sin_re = static_cast<double>(sn.re);
    r.sin_im = static_cast<double>(sn.im);
    r.cos_re = static_cast<double>(cs.re);
    r.cos_im = static_cast<double>(cs.im);
    r.lim_max = static_cast<double>(cuda::std::numeric_limits<U>::max());
    r.lim_eps = static_cast<double>(cuda::std::numeric_limits<U>::epsilon());
    r.lim_ok =
        (cuda::std::numeric_limits<U>::is_specialized &&
         cuda::std::numeric_limits<U>::digits == 53 && cuda::std::numeric_limits<U>::is_iec559)
            ? 1
            : 0;
    out[i] = r;
}

}  // namespace

TEST(Ufp64EcosystemTest, AtomicsComplexAndCcclLimits) {
    static_assert(cuda::std::numeric_limits<ufp64>::is_specialized);
    static_assert(cuda::std::numeric_limits<ufp64_pure>::is_iec559);
    static_assert(!cuda::std::numeric_limits<ufp64_fast>::is_iec559);
    static_assert(cuda::std::numeric_limits<ufp64>::digits == 53);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // 1. Atomics test: exact integer-representable doubles so sum is order-independent.
    constexpr int n_atom = 4096;
    constexpr std::size_t n_atom_sz = static_cast<std::size_t>(n_atom);
    std::vector<double> h_vals(n_atom_sz);
    double expected_sum = 0.0;
    double expected_min = 1e300;
    double expected_max = -1e300;
    for (int i = 0; i < n_atom; ++i) {
        double v = static_cast<double>((i - 2000) * 0.25);
        h_vals[i] = v;
        expected_sum += v;
        expected_min = std::min(expected_min, v);
        expected_max = std::max(expected_max, v);
    }
    auto d_vals = cuda::make_buffer<double>(stream, pool, n_atom_sz, cuda::no_init);
    auto d_res = cuda::make_buffer<double>(stream, pool, 3, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_vals},
        cuda::std::span<double>{d_vals.data(), n_atom_sz}
    );
    for (int m = 0; m < 2; ++m) {
        std::array<double, 3> init = {0.0, 1e300, -1e300};
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{init}, cuda::std::span<double>{d_res.data(), 3}
        );
        if (m == 0) {
            cuda::launch(
                stream,
                cuda::distribute<256>(n_atom),
                k_test_atomics<ufp64_mode::exact>,
                d_vals.data(),
                d_res.data(),
                d_res.data() + 1,
                d_res.data() + 2,
                n_atom
            );
        } else {
            cuda::launch(
                stream,
                cuda::distribute<256>(n_atom),
                k_test_atomics<ufp64_mode::pure>,
                d_vals.data(),
                d_res.data(),
                d_res.data() + 1,
                d_res.data() + 2,
                n_atom
            );
        }
        std::array<double, 3> h_res{};
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{d_res.data(), 3}, cuda::std::span<double>{h_res}
        );
        stream.sync();
        EXPECT_EQ(std::bit_cast<uint64_t>(h_res[0]), std::bit_cast<uint64_t>(expected_sum));
        EXPECT_EQ(std::bit_cast<uint64_t>(h_res[1]), std::bit_cast<uint64_t>(expected_min));
        EXPECT_EQ(std::bit_cast<uint64_t>(h_res[2]), std::bit_cast<uint64_t>(expected_max));
    }

    // 2. Complex + cuda::std::numeric_limits test
    constexpr int n_c = 512;
    constexpr std::size_t n_c_sz = static_cast<std::size_t>(n_c);
    std::vector<double> har(n_c_sz), hai(n_c_sz), hbr(n_c_sz), hbi(n_c_sz);
    std::mt19937_64 rng(0xC0391E2026ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-3.0, 3.0);
    for (int i = 0; i < n_c; ++i) {
        har[i] = u(rng);
        hai[i] = u(rng);
        hbr[i] = u(rng);
        hbi[i] = u(rng);
        if (std::hypot(hbr[i], hbi[i]) < 0.25) hbr[i] += 1.0;
        if (std::hypot(har[i], hai[i]) < 0.1) har[i] += 0.5;
    }
    auto dar = cuda::make_buffer<double>(stream, pool, n_c_sz, cuda::no_init);
    auto dai = cuda::make_buffer<double>(stream, pool, n_c_sz, cuda::no_init);
    auto dbr = cuda::make_buffer<double>(stream, pool, n_c_sz, cuda::no_init);
    auto dbi = cuda::make_buffer<double>(stream, pool, n_c_sz, cuda::no_init);
    auto d_out = cuda::make_buffer<ComplexOut>(stream, pool, n_c_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{har}, cuda::std::span<double>{dar.data(), n_c_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hai}, cuda::std::span<double>{dai.data(), n_c_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hbr}, cuda::std::span<double>{dbr.data(), n_c_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hbi}, cuda::std::span<double>{dbi.data(), n_c_sz}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(n_c),
        k_test_complex_and_limits<ufp64_pure>,
        dar.data(),
        dai.data(),
        dbr.data(),
        dbi.data(),
        d_out.data(),
        n_c
    );
    std::vector<ComplexOut> h_out(n_c_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ComplexOut>{d_out.data(), n_c_sz},
        cuda::std::span<ComplexOut>{h_out}
    );
    stream.sync();

    for (int i = 0; i < n_c; ++i) {
        std::complex<double> a(har[i], hai[i]);
        std::complex<double> b(hbr[i], hbi[i]);
        auto check_c =
            [&](double gr, double gi, std::complex<double> ref, double rel_tol, const char* nm) {
                double err = std::hypot(gr - ref.real(), gi - ref.imag());
                double scale = std::max(std::abs(ref), 1e-15);
                ASSERT_LE(err / scale, rel_tol) << nm << " i=" << i;
            };
        const auto& g = h_out[i];
        check_c(g.add_re, g.add_im, a + b, 1e-15, "add");
        check_c(g.sub_re, g.sub_im, a - b, 1e-15, "sub");
        check_c(g.mul_re, g.mul_im, a * b, 1e-15, "mul");
        check_c(g.div_re, g.div_im, a / b, 1e-14, "div");
        check_c(g.big_div_re, g.big_div_im, a / b, 1e-14, "big_div");
        EXPECT_LE(double_ulp_diff(g.abs_v, std::abs(a)), 1ULL);
        EXPECT_LE(double_ulp_diff(g.arg_v, std::arg(a)), 1ULL);
        check_c(g.sqrt_re, g.sqrt_im, std::sqrt(a), 1e-14, "sqrt");
        check_c(g.exp_re, g.exp_im, std::exp(a), 1e-14, "exp");
        check_c(g.log_re, g.log_im, std::log(a), 1e-14, "log");
        check_c(g.sin_re, g.sin_im, std::sin(a), 1e-14, "sin");
        check_c(g.cos_re, g.cos_im, std::cos(a), 1e-14, "cos");
        EXPECT_EQ(g.lim_ok, 1);
        EXPECT_EQ(
            std::bit_cast<uint64_t>(g.lim_max),
            std::bit_cast<uint64_t>(std::numeric_limits<double>::max())
        );
        EXPECT_EQ(
            std::bit_cast<uint64_t>(g.lim_eps),
            std::bit_cast<uint64_t>(std::numeric_limits<double>::epsilon())
        );
    }
}
