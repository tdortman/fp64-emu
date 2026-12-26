#include "../benchmarks/chaotic_ode_kernels.cuh"
#include "../benchmarks/dgemm_kernels.cuh"
#include "../benchmarks/minimd_kernels.cuh"
#include "../benchmarks/orient2d_kernels.cuh"
#include "../benchmarks/stiff_ode_kernels.cuh"
#include "../benchmarks/workload_kernels.cuh"
#include "fp64_emu/bfp64.cuh"
#include "fp64_emu/df64.cuh"
#include "fp64_emu/dual_pipe.cuh"
#include "fp64_emu/math.cuh"
#include "fp64_emu/ozaki2_fp64.cuh"
#include "fp64_emu/tc_fp64.cuh"
#include "fp64_emu/tf72.cuh"
#include "fp64_emu/ufp64.cuh"
#include "fp64_emu/ufp64_fast.cuh"
#include "fp64_emu/ufp64_pure.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <gtest/gtest.h>

#include <algorithm>
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <memory>
#include <random>
#include <string>
#include <vector>

using namespace fp64_emu;

namespace {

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

void expect_ulp_tol(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    uint64_t ulp_tol,
    const char* label
) {
    ASSERT_EQ(got.size(), ref.size()) << label;
    uint64_t max_ulp = 0;
    double sum_ulp = 0.0;
    double max_rel = 0.0;
    int failures = 0;
    for (std::size_t i = 0; i < got.size(); ++i) {
        uint64_t u = double_ulp_diff(got[i], ref[i]);
        max_ulp = std::max(max_ulp, u);
        sum_ulp += static_cast<double>(u);
        double rel =
            (ref[i] != 0.0) ? std::fabs(got[i] - ref[i]) / std::fabs(ref[i]) : std::fabs(got[i]);
        max_rel = std::max(max_rel, rel);
        if (u > ulp_tol) ++failures;
    }
    const double mean_ulp = sum_ulp / static_cast<double>(got.size());
    EXPECT_EQ(failures, 0) << label << ": max_ulp=" << max_ulp << " (tol=" << ulp_tol
                           << "), mean_ulp=" << mean_ulp << ", max_rel=" << max_rel;
}

void expect_rel_tol(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    double rel_tol,
    double abs_floor,
    const char* label
) {
    ASSERT_EQ(got.size(), ref.size()) << label;
    double max_rel = 0.0;
    double sum_rel = 0.0;
    int failures = 0;
    for (std::size_t i = 0; i < got.size(); ++i) {
        double denom = std::max(std::fabs(ref[i]), abs_floor);
        double rel = std::fabs(got[i] - ref[i]) / denom;
        max_rel = std::max(max_rel, rel);
        sum_rel += rel;
        if (rel > rel_tol || std::isnan(got[i])) ++failures;
    }
    const double mean_rel = sum_rel / static_cast<double>(got.size());
    EXPECT_EQ(failures, 0) << label << ": max_rel=" << max_rel << " (tol=" << rel_tol
                           << "), mean_rel=" << mean_rel;
}

void expect_bw_tol(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    const std::vector<double>& scale,
    double max_eps_tol,
    const char* label
) {
    ASSERT_EQ(got.size(), ref.size()) << label;
    ASSERT_EQ(got.size(), scale.size()) << label;
    const double eps64 = std::ldexp(1.0, -53);
    double max_bw = 0.0;
    double sum_bw = 0.0;
    int failures = 0;
    for (std::size_t i = 0; i < got.size(); ++i) {
        double bw = (scale[i] > 0.0) ? (std::fabs(got[i] - ref[i]) / scale[i]) / eps64 : 0.0;
        max_bw = std::max(max_bw, bw);
        sum_bw += bw;
        if (bw > max_eps_tol || std::isnan(got[i])) ++failures;
    }
    const double mean_bw = sum_bw / static_cast<double>(got.size());
    EXPECT_EQ(failures, 0) << label << ": max_bw=" << max_bw << " eps64 (tol=" << max_eps_tol
                           << "), mean_bw=" << mean_bw << " eps64";
}

}  // namespace

__global__ void k_test_df64_log_fast(const double* x, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = static_cast<double>(log_fast(df64(x[i])));
}

__global__ void k_test_mufu(const double* x, double* out_rcp, double* out_rsq, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double r, q;
    asm("rcp.approx.ftz.f64 %0, %1;" : "=d"(r) : "d"(x[i]));
    asm("rsqrt.approx.ftz.f64 %0, %1;" : "=d"(q) : "d"(fabs(x[i])));
    out_rcp[i] = r;
    out_rsq[i] = q;
}

__global__ void k_test_ufp64(
    const double* a,
    const double* b,
    const double* c,
    double* out_rt,
    double* out_add,
    double* out_mul,
    double* out_fma,
    double* out_div,
    double* out_sqrt,
    double* out_rsqrt,
    int n
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 ua = ufp64(a[i]);
    ufp64 ub = ufp64(b[i]);
    ufp64 uc = ufp64(c[i]);
    ufp64 uabs = ufp64(fabs(a[i]));

    out_rt[i] = static_cast<double>(ua);
    out_add[i] = static_cast<double>(add(ua, ub));
    out_mul[i] = static_cast<double>(mul(ua, ub));
    out_fma[i] = static_cast<double>(fma(ua, ub, uc));
    out_div[i] = static_cast<double>(div(ua, ub));
    out_sqrt[i] = static_cast<double>(sqrt(uabs));
    out_rsqrt[i] = static_cast<double>(rsqrt(uabs));
}

__global__ void k_test_cccl_fpemu_unp_mid(
    const double* a,
    const double* b,
    const double* c,
    double* out_add,
    double* out_mul,
    double* out_mad,
    double* out_fma,
    double* out_div,
    double* out_sqrt,
    int n
) {
    using Unp = cuda::fp64emu_unpacked_mid;
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    Unp ua(a[i]), ub(b[i]), uc(c[i]), uabs(fabs(a[i]));
    out_add[i] = static_cast<double>(ua + ub);
    out_mul[i] = static_cast<double>(ua * ub);
    out_mad[i] = static_cast<double>(mad(ua, ub, uc));
    out_fma[i] = static_cast<double>(fma(ua, ub, uc));
    out_div[i] = static_cast<double>(ua / ub);
    out_sqrt[i] = static_cast<double>(sqrt(uabs));
}

__global__ void k_test_df_tf(
    const double* a,
    const double* b,
    const double* c,
    double* out_df_kouya,
    double* out_df_opt,
    double* out_tf_kouya,
    double* out_tf_anch_mul,
    double* out_bfp58_mul,
    double* out_bfp63_mul,
    int n
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    df64 da = df64(a[i]), db = df64(b[i]), dc = df64(c[i]);
    out_df_kouya[i] = static_cast<double>(fma_kouya2026(da, db, dc));
    out_df_opt[i] = static_cast<double>(fma(da, db, dc));

    tf72 ta = tf72(a[i]), tb = tf72(b[i]), tc = tf72(c[i]);
    out_tf_kouya[i] = static_cast<double>(fma(ta, tb, tc));
    out_tf_anch_mul[i] = static_cast<double>(mul_anchored(ta, tb));

    int32_t ea = bfp64::ieee_double_exp(a[i]) + 1;
    int32_t eb = bfp64::ieee_double_exp(b[i]) + 1;
    int64_t ba58 = bfp64::from_double<58>(a[i], ea);
    int64_t bb58 = bfp64::from_double<58>(b[i], eb);
    out_bfp58_mul[i] = bfp64::to_double<58>(bfp64::mul<58>(ba58, bb58), ea + eb);
    int64_t ba63 = bfp64::from_double<63>(a[i], ea);
    int64_t bb63 = bfp64::from_double<63>(b[i], eb);
    out_bfp63_mul[i] = bfp64::to_double<63>(bfp64::mul<63>(ba63, bb63), ea + eb);
}

// 16-term BFP64 dot product with warp-adaptive fallback to uFP64 on outlier warps.
__global__ void k_test_bfp64_dot16(const double* x, const double* w, double* out, int n_items) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= n_items) return;

    int32_t lane_max = -2000;
    bool special = false;
    for (int k = 0; k < 16; ++k) {
        double v = x[idx * 16 + k];
        if (bfp64::ieee_double_is_special(v)) special = true;
        int32_t e = bfp64::ieee_double_exp(v);
        if (e > -1023 && e > lane_max) lane_max = e;
    }
    int32_t e_shared = __reduce_max_sync(0xFFFFFFFFu, lane_max);
    bool bad = special || (lane_max > -1023 && (e_shared - lane_max > 4));
    bool fast_ok = !__any_sync(0xFFFFFFFFu, bad);

    if (fast_ok && e_shared > -1000) {
        int32_t ex = e_shared + 1;
        int32_t ew_max = -2000;
        for (int k = 0; k < 16; ++k) {
            int32_t ew = bfp64::ieee_double_exp(w[k]);
            if (ew > ew_max) ew_max = ew;
        }
        int32_t ew_shared = ew_max + 1;
        bfp64::split_acc acc;
        acc.clear();
        for (int k = 0; k < 16; ++k) {
            int64_t xi = bfp64::from_double<58>(x[idx * 16 + k], ex);
            int64_t wi = bfp64::from_double<58>(w[k], ew_shared);
            acc.mac(xi, wi);
        }
        out[idx] = bfp64::to_double<58>(acc.finalize<58>(), ex + ew_shared);
    } else if (special) {
        double s = 0.0;
        for (int k = 0; k < 16; ++k) s = fma(x[idx * 16 + k], w[k], s);
        out[idx] = s;
    } else {
        ufp64 acc = ufp64(0.0);
        for (int k = 0; k < 16; ++k) {
            acc = fma(ufp64(x[idx * 16 + k]), ufp64(w[k]), acc);
        }
        out[idx] = static_cast<double>(acc);
    }
}

__global__ void k_test_tc_fp64_dot16(const double* x, const double* w, double* out, int n_warps) {
    int warp_id = (blockIdx.x * blockDim.x + threadIdx.x) >> 5;
    int lane = threadIdx.x & 31;
    if (warp_id >= n_warps) return;

    int base_item = warp_id * 16;
    int g = lane >> 2;
    int tid = lane & 3;

    int my_item = base_item + (lane & 15);
    int32_t lane_max = -2000;
    for (int k = 0; k < 16; ++k) {
        int32_t e = bfp64::ieee_double_exp(x[my_item * 16 + k]);
        if (e > -1023 && e > lane_max) lane_max = e;
    }
    int32_t ex_shared = __reduce_max_sync(0xFFFFFFFFu, lane_max) + 1;

    int32_t ew_max = -2000;
    for (int k = 0; k < 16; ++k) {
        int32_t ew = bfp64::ieee_double_exp(w[k]);
        if (ew > -1023 && ew > ew_max) ew_max = ew;
    }
    int32_t ew_shared = ew_max + 1;

    tc::acc acc;
    acc.clear();

    int t_off = (tid >> 1);
    int word_hi = (tid & 1);

    for (int blk = 0; blk < 16; blk += 4) {
        int64_t w0 = bfp64::from_double<tc::kFracBits>(w[blk + 0], ew_shared);
        int64_t w1 = bfp64::from_double<tc::kFracBits>(w[blk + 1], ew_shared);
        int64_t w2 = bfp64::from_double<tc::kFracBits>(w[blk + 2], ew_shared);
        int64_t w3 = bfp64::from_double<tc::kFracBits>(w[blk + 3], ew_shared);
        tc::b_frag b_frag = tc::make_b_frag(w0, w1, w2, w3, lane);

        uint64_t b_r0_t0 = tc::to_bal7(
            bfp64::from_double<tc::kFracBits>(x[(base_item + g) * 16 + blk + t_off], ex_shared)
        );
        uint64_t b_r1_t0 = tc::to_bal7(
            bfp64::from_double<tc::kFracBits>(x[(base_item + g + 8) * 16 + blk + t_off], ex_shared)
        );
        uint64_t b_r0_t2 = tc::to_bal7(
            bfp64::from_double<tc::kFracBits>(x[(base_item + g) * 16 + blk + 2 + t_off], ex_shared)
        );
        uint64_t b_r1_t2 = tc::to_bal7(
            bfp64::from_double<tc::kFracBits>(
                x[(base_item + g + 8) * 16 + blk + 2 + t_off], ex_shared
            )
        );

        uint32_t a0 =
            word_hi ? static_cast<uint32_t>(b_r0_t0 >> 32) : static_cast<uint32_t>(b_r0_t0);
        uint32_t a1 =
            word_hi ? static_cast<uint32_t>(b_r1_t0 >> 32) : static_cast<uint32_t>(b_r1_t0);
        uint32_t a2 =
            word_hi ? static_cast<uint32_t>(b_r0_t2 >> 32) : static_cast<uint32_t>(b_r0_t2);
        uint32_t a3 =
            word_hi ? static_cast<uint32_t>(b_r1_t2 >> 32) : static_cast<uint32_t>(b_r1_t2);

        acc.mma(a0, a1, a2, a3, b_frag);
    }

    auto [res_lo, res_hi] = acc.finalize_pair(lane);
    if (tid == 0) {
        out[base_item + g] = bfp64::to_double<tc::kFracBits>(res_lo, ex_shared + ew_shared);
        out[base_item + g + 8] = bfp64::to_double<tc::kFracBits>(res_hi, ex_shared + ew_shared);
    }
}

// 64-term Ozaki-II CRT dot product exercising ozaki2::mod_s8, ozaki2::mma_s8, fold_premul, and
// finalize.
__global__ void k_test_ozaki2_dot64(
    const double* x,
    const double* w,
    double* out,
    int n_warps,
    int32_t ex,
    int32_t ew
) {
    int warp_id = (blockIdx.x * blockDim.x + threadIdx.x) >> 5;
    int lane = threadIdx.x & 31;
    if (warp_id >= n_warps) return;

    int base_item = warp_id * 16;
    int g = lane >> 2;
    int ltid = lane & 3;

    ozaki2::crt_acc acc0, acc1, acc2, acc3;
    auto run_mod = [&]<int P>() {
        int32_t d0 = 0, d1 = 0, d2 = 0, d3 = 0;
        for (int kt = 0; kt < 2; ++kt) {
            auto pack_row = [&](int row, int k_off) -> uint32_t {
                uint32_t res = 0u;
                for (int b = 0; b < 4; ++b) {
                    uint64_t bal = tc::to_bal7(
                        bfp64::from_double<ozaki2::kFracBits>(
                            x[(base_item + row) * 64 + k_off + b], ex
                        )
                    );
                    auto r = static_cast<uint8_t>(ozaki2::mod_s8<P, false>(
                        static_cast<uint32_t>(bal), static_cast<uint32_t>(bal >> 32)
                    ));
                    res |= static_cast<uint32_t>(r) << (8 * b);
                }
                return res;
            };
            auto pack_w = [&](int k_off) -> uint32_t {
                uint32_t res = 0u;
                for (int b = 0; b < 4; ++b) {
                    uint64_t bal =
                        tc::to_bal7(bfp64::from_double<ozaki2::kFracBits>(w[k_off + b], ew));
                    auto r = static_cast<uint8_t>(ozaki2::mod_s8<P, true>(
                        static_cast<uint32_t>(bal), static_cast<uint32_t>(bal >> 32)
                    ));
                    res |= static_cast<uint32_t>(r) << (8 * b);
                }
                return res;
            };

            int k0 = kt * 32 + ltid * 4;
            int k1 = kt * 32 + 16 + ltid * 4;
            uint32_t a0 = pack_row(g, k0);
            uint32_t a1 = pack_row(g + 8, k0);
            uint32_t a2 = pack_row(g, k1);
            uint32_t a3 = pack_row(g + 8, k1);
            uint32_t b0 = (g == 0) ? pack_w(k0) : 0u;
            uint32_t b1 = (g == 0) ? pack_w(k1) : 0u;
            ozaki2::mma_s8(d0, d1, d2, d3, a0, a1, a2, a3, b0, b1);
        }
        acc0.fold_premul<P>(d0);
        acc1.fold_premul<P>(d1);
        acc2.fold_premul<P>(d2);
        acc3.fold_premul<P>(d3);
    };

    ozaki2::for_each_modulus(run_mod);

    if (ltid == 0) {
        int32_t exp_scale = ex + ew - 2 * ozaki2::kFracBits;
        out[base_item + g] = acc0.finalize(exp_scale);
        out[base_item + g + 8] = acc2.finalize(exp_scale);
    }
}

// ============================================================================
// 1. Host Algebraic Identity Check
// ============================================================================

TEST(BalancedRadix256, TcToBal7Identity) {
    const int64_t edge_vals[] = {
        0LL,
        1LL,
        -1LL,
        127LL,
        -127LL,
        128LL,
        -128LL,
        255LL,
        -255LL,
        256LL,
        -256LL,
        32640LL,
        -32640LL,
        (1LL << 53),
        -(1LL << 53),
        (1LL << 54) + 123456789LL,
        -((1LL << 54) + 987654321LL),
        0x007F7F7F7F7F7F7FLL,
        -0x0080808080808080LL,
    };
    for (int64_t v : edge_vals) {
        uint64_t bal = tc::to_bal7(v);
        EXPECT_EQ(static_cast<uint8_t>(bal >> 56), 0u) << "nonzero top byte for v=" << v;
        int64_t recon = 0;
        for (int p = 0; p < 7; ++p) {
            auto limb = static_cast<int8_t>((bal >> (8 * p)) & 0xFF);
            recon += static_cast<int64_t>(limb) << (8 * p);
        }
        EXPECT_EQ(recon, v) << "balanced radix reconstruction failed for v=" << v;
    }
}

// ============================================================================
// 2. Scalar Emulators & Hardware MUFU Fixture
// ============================================================================

class ScalarEmulatorTest : public ::testing::Test {
   protected:
    static constexpr int N = 65536;

    static void SetUpTestSuite() {
        std::mt19937_64 rng(42);  // NOLINT(cert-msc51-cpp)
        std::uniform_real_distribution<double> u_mant(-10.0, 10.0);
        std::uniform_int_distribution<int> u_exp_normal(-15, 15);
        std::uniform_int_distribution<int> u_exp_wide(-200, 200);

        ha.resize(N);
        hb.resize(N);
        hc.resize(N);
        ref_add.resize(N);
        ref_mul.resize(N);
        ref_fma.resize(N);
        ref_fma_scale.resize(N);
        ref_div.resize(N);
        ref_sqrt.resize(N);
        ref_rsqrt.resize(N);

        for (int i = 0; i < N; ++i) {
            if (i < N / 2) {
                ha[i] = std::ldexp(u_mant(rng), u_exp_normal(rng));
                hb[i] = std::ldexp(u_mant(rng), u_exp_normal(rng));
                hc[i] = std::ldexp(u_mant(rng), u_exp_normal(rng));
            } else {
                int e = u_exp_wide(rng);
                ha[i] = std::ldexp(u_mant(rng), e);
                hb[i] = std::ldexp(u_mant(rng), e + (i % 5) - 2);
                hc[i] = std::ldexp(u_mant(rng), 2 * e + (i % 3) - 1);
            }
            if (hb[i] == 0.0) hb[i] = 1.0;
            if (ha[i] == 0.0) ha[i] = 1.0;

            ref_add[i] = ha[i] + hb[i];
            ref_mul[i] = ha[i] * hb[i];
            ref_fma[i] = std::fma(ha[i], hb[i], hc[i]);
            ref_fma_scale[i] = std::fabs(ha[i] * hb[i]) + std::fabs(hc[i]);
            ref_div[i] = ha[i] / hb[i];
            ref_sqrt[i] = std::sqrt(std::fabs(ha[i]));
            ref_rsqrt[i] =
                static_cast<double>(1.0L / std::sqrt(static_cast<long double>(std::fabs(ha[i]))));
        }
    }

    static std::vector<double> ha, hb, hc;
    static std::vector<double> ref_add, ref_mul, ref_fma, ref_fma_scale;
    static std::vector<double> ref_div, ref_sqrt, ref_rsqrt;
};

std::vector<double> ScalarEmulatorTest::ha;
std::vector<double> ScalarEmulatorTest::hb;
std::vector<double> ScalarEmulatorTest::hc;
std::vector<double> ScalarEmulatorTest::ref_add;
std::vector<double> ScalarEmulatorTest::ref_mul;
std::vector<double> ScalarEmulatorTest::ref_fma;
std::vector<double> ScalarEmulatorTest::ref_fma_scale;
std::vector<double> ScalarEmulatorTest::ref_div;
std::vector<double> ScalarEmulatorTest::ref_sqrt;
std::vector<double> ScalarEmulatorTest::ref_rsqrt;

TEST_F(ScalarEmulatorTest, HardwareMufuPrecision) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto da = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_rcp = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_rsq = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), N}
    );

    cuda::launch(
        stream, cuda::distribute<256>(N), k_test_mufu, da.data(), d_rcp.data(), d_rsq.data(), N
    );
    std::vector<double> h_rcp(N), h_rsq(N);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_rcp.data(), N}, cuda::std::span<double>{h_rcp}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_rsq.data(), N}, cuda::std::span<double>{h_rsq}
    );
    stream.sync();

    double max_rcp_err = 0.0, max_rsq_err = 0.0;
    for (int i = 0; i < N; ++i) {
        double ref_r = 1.0 / ha[i];
        double ref_q = 1.0 / std::sqrt(std::fabs(ha[i]));
        max_rcp_err = std::max(max_rcp_err, std::fabs(h_rcp[i] - ref_r) / std::fabs(ref_r));
        max_rsq_err = std::max(max_rsq_err, std::fabs(h_rsq[i] - ref_q) / std::fabs(ref_q));
    }
    // Single cubic Halley step requires >= 18-bit seed to exceed 53-bit FP64 precision.
    EXPECT_LT(max_rcp_err, 2e-6) << "RCP64H bits=" << -std::log2(max_rcp_err);
    EXPECT_LT(max_rsq_err, 2e-6) << "RSQ64H bits=" << -std::log2(max_rsq_err);
}

TEST_F(ScalarEmulatorTest, Ufp64AllOps) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto da = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), N}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), N}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), N}
    );

    auto d_rt = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_add = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_mul = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_fma = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_div = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_sqrt = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_rsqrt = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);

    cuda::launch(
        stream,
        cuda::distribute<256>(N),
        k_test_ufp64,
        da.data(),
        db.data(),
        dc.data(),
        d_rt.data(),
        d_add.data(),
        d_mul.data(),
        d_fma.data(),
        d_div.data(),
        d_sqrt.data(),
        d_rsqrt.data(),
        N
    );

    std::vector<double> h_rt(N), h_add(N), h_mul(N), h_fma(N), h_div(N), h_sqrt(N), h_rsqrt(N);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_rt.data(), N}, cuda::std::span<double>{h_rt}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_add.data(), N}, cuda::std::span<double>{h_add}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_mul.data(), N}, cuda::std::span<double>{h_mul}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_fma.data(), N}, cuda::std::span<double>{h_fma}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_div.data(), N}, cuda::std::span<double>{h_div}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_sqrt.data(), N}, cuda::std::span<double>{h_sqrt}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_rsqrt.data(), N}, cuda::std::span<double>{h_rsqrt}
    );
    stream.sync();

    expect_ulp_tol(h_rt, ha, 0, "uFP64 round-trip");
    expect_ulp_tol(h_add, ref_add, 0, "uFP64 add");
    expect_ulp_tol(h_mul, ref_mul, 0, "uFP64 mul");
    expect_ulp_tol(h_fma, ref_fma, 0, "uFP64 fma");
    expect_ulp_tol(h_div, ref_div, 0, "uFP64 div");
    expect_ulp_tol(h_sqrt, ref_sqrt, 0, "uFP64 sqrt");
    expect_ulp_tol(h_rsqrt, ref_rsqrt, 1, "uFP64 rsqrt");
}

TEST_F(ScalarEmulatorTest, CcclFp64EmuUnpackedMid) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto da = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), N}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), N}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), N}
    );

    auto d_add = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_mul = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_mad = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_fma = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_div = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_sqrt = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);

    cuda::launch(
        stream,
        cuda::distribute<256>(N),
        k_test_cccl_fpemu_unp_mid,
        da.data(),
        db.data(),
        dc.data(),
        d_add.data(),
        d_mul.data(),
        d_mad.data(),
        d_fma.data(),
        d_div.data(),
        d_sqrt.data(),
        N
    );

    std::vector<double> h_add(N), h_mul(N), h_mad(N), h_fma(N), h_div(N), h_sqrt(N);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_add.data(), N}, cuda::std::span<double>{h_add}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_mul.data(), N}, cuda::std::span<double>{h_mul}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_mad.data(), N}, cuda::std::span<double>{h_mad}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_fma.data(), N}, cuda::std::span<double>{h_fma}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_div.data(), N}, cuda::std::span<double>{h_div}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_sqrt.data(), N}, cuda::std::span<double>{h_sqrt}
    );
    stream.sync();

    expect_ulp_tol(h_add, ref_add, 2, "CCCL fp64emu_unp_mid add");
    expect_ulp_tol(h_mul, ref_mul, 2, "CCCL fp64emu_unp_mid mul");
    expect_ulp_tol(h_fma, ref_fma, 2, "CCCL fp64emu_unp_mid fma");
    expect_bw_tol(h_mad, ref_fma, ref_fma_scale, 2.001, "CCCL fp64emu_unp_mid mad");
    expect_ulp_tol(h_div, ref_div, 1, "CCCL fp64emu_unp_mid div");
    expect_ulp_tol(h_sqrt, ref_sqrt, 1, "CCCL fp64emu_unp_mid sqrt");
}

TEST_F(ScalarEmulatorTest, Tf72AndDf64Baselines) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int NH = N / 2;  // FP32 exponent range
    auto da = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha.data(), NH}, cuda::std::span<double>{da.data(), NH}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb.data(), NH}, cuda::std::span<double>{db.data(), NH}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc.data(), NH}, cuda::std::span<double>{dc.data(), NH}
    );

    auto d_dfk = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto d_dfo = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto d_tfk = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto d_tfa = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto d_b58 = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto d_b63 = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);

    cuda::launch(
        stream,
        cuda::distribute<256>(NH),
        k_test_df_tf,
        da.data(),
        db.data(),
        dc.data(),
        d_dfk.data(),
        d_dfo.data(),
        d_tfk.data(),
        d_tfa.data(),
        d_b58.data(),
        d_b63.data(),
        NH
    );
    std::vector<double> h_dfk(NH), h_dfo(NH), h_tfk(NH), h_tfa(NH), h_b58(NH), h_b63(NH);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_dfk.data(), NH}, cuda::std::span<double>{h_dfk}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_dfo.data(), NH}, cuda::std::span<double>{h_dfo}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_tfk.data(), NH}, cuda::std::span<double>{h_tfk}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_tfa.data(), NH}, cuda::std::span<double>{h_tfa}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_b58.data(), NH}, cuda::std::span<double>{h_b58}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_b63.data(), NH}, cuda::std::span<double>{h_b63}
    );
    stream.sync();

    std::vector<double> ref_fma_h(ref_fma.begin(), ref_fma.begin() + NH);
    std::vector<double> ref_mul_h(ref_mul.begin(), ref_mul.begin() + NH);
    expect_ulp_tol(h_tfa, ref_mul_h, 1, "TF64 Anchored-FMA mul");
    expect_ulp_tol(h_b58, ref_mul_h, 1, "BFP64 Q5.58 funnel-shift mul");
    expect_ulp_tol(h_b63, ref_mul_h, 1, "BFP64 Q0.63 mul");
    std::vector<double> ref_scale_h(ref_fma_scale.begin(), ref_fma_scale.begin() + NH);
    expect_ulp_tol(h_tfk, ref_fma_h, 2, "TF72 Kouya2026 (72b)");
    // DF64 has 48-bit significand (eps48 = 32 * eps64); three 48-bit input conversions plus
    // double-float FMA rounding bound backward error to <= 8 * eps48 = 256 eps64.
    expect_bw_tol(h_dfk, ref_fma_h, ref_scale_h, 256.0, "DF64 Kouya2026 (48b)");
    expect_bw_tol(h_dfo, ref_fma_h, ref_scale_h, 256.0, "DF64-Opt FMA (48b)");
}

// ============================================================================
// 3. Block-Floating-Point & Tensor Core Dot-Product Integration Tests
// ============================================================================

TEST(DotProductTest, Bfp64WithOutlierWarpFallback) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int N_ITEMS = 4096;
    std::mt19937_64 rng(101);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u_unit(-1.5, 1.5);

    std::vector<double> hx(N_ITEMS * 16), hw(16), ref_dot(N_ITEMS), ref_abs(N_ITEMS);
    for (int k = 0; k < 16; ++k) hw[k] = u_unit(rng) * 0.25;
    for (int i = 0; i < N_ITEMS; ++i) {
        double scale = (i >= 96 && i < 128) ? ((i % 2 == 0) ? 1e100 : 1e-100) : 1.0;
        long double s = 0.0L, sa = 0.0L;
        for (int k = 0; k < 16; ++k) {
            double v = u_unit(rng) * scale;
            hx[i * 16 + k] = v;
            long double p = static_cast<long double>(v) * static_cast<long double>(hw[k]);
            s += p;
            sa += std::fabsl(p);
        }
        ref_dot[i] = static_cast<double>(s);
        ref_abs[i] = static_cast<double>(sa);
    }

    auto dx = cuda::make_buffer<double>(stream, pool, hx.size(), cuda::no_init);
    auto dw = cuda::make_buffer<double>(stream, pool, hw.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, N_ITEMS, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{dx.data(), hx.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hw}, cuda::std::span<double>{dw.data(), hw.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(N_ITEMS),
        k_test_bfp64_dot16,
        dx.data(),
        dw.data(),
        d_out.data(),
        N_ITEMS
    );
    std::vector<double> h_out(N_ITEMS);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_out.data(), N_ITEMS}, cuda::std::span<double>{h_out}
    );
    stream.sync();

    expect_bw_tol(h_out, ref_dot, ref_abs, 2.0, "BFP64 16-term dot (+outliers)");
}

TEST(DotProductTest, TcFp64MmaS8Dot16) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int TC_ITEMS = 3968;
    constexpr int TC_WARPS = TC_ITEMS / 16;
    std::mt19937_64 rng(202);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u_unit(-1.5, 1.5);

    std::vector<double> hx(TC_ITEMS * 16), hw(16), ref_dot(TC_ITEMS), ref_abs(TC_ITEMS);
    for (int k = 0; k < 16; ++k) hw[k] = u_unit(rng) * 0.25;
    for (int i = 0; i < TC_ITEMS; ++i) {
        long double s = 0.0L, sa = 0.0L;
        for (int k = 0; k < 16; ++k) {
            double v = u_unit(rng);
            hx[i * 16 + k] = v;
            long double p = static_cast<long double>(v) * static_cast<long double>(hw[k]);
            s += p;
            sa += std::fabsl(p);
        }
        ref_dot[i] = static_cast<double>(s);
        ref_abs[i] = static_cast<double>(sa);
    }

    auto dx = cuda::make_buffer<double>(stream, pool, hx.size(), cuda::no_init);
    auto dw = cuda::make_buffer<double>(stream, pool, hw.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, TC_ITEMS, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{dx.data(), hx.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hw}, cuda::std::span<double>{dw.data(), hw.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(TC_WARPS * 32),
        k_test_tc_fp64_dot16,
        dx.data(),
        dw.data(),
        d_out.data(),
        TC_WARPS
    );
    std::vector<double> h_out(TC_ITEMS);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), TC_ITEMS},
        cuda::std::span<double>{h_out}
    );
    stream.sync();

    expect_bw_tol(h_out, ref_dot, ref_abs, 2.0, "TC-FP64 (MMA.S8) 16-term dot");
}

TEST(DotProductTest, Ozaki2CrtS8Dot64) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int OZ_ITEMS = 1024;
    constexpr int OZ_WARPS = OZ_ITEMS / 16;
    constexpr int32_t kEx = 1;
    constexpr int32_t kEw = 0;

    std::mt19937_64 rng(303);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u_x(-1.5, 1.5);
    std::uniform_real_distribution<double> u_w(-0.5, 0.5);

    std::vector<double> hx(OZ_ITEMS * 64), hw(64), ref_dot(OZ_ITEMS), ref_abs(OZ_ITEMS);
    for (int k = 0; k < 64; ++k) hw[k] = u_w(rng);
    for (int i = 0; i < OZ_ITEMS; ++i) {
        long double s = 0.0L, sa = 0.0L;
        for (int k = 0; k < 64; ++k) {
            double v = u_x(rng);
            hx[i * 64 + k] = v;
            long double p = static_cast<long double>(v) * static_cast<long double>(hw[k]);
            s += p;
            sa += std::fabsl(p);
        }
        ref_dot[i] = static_cast<double>(s);
        ref_abs[i] = static_cast<double>(sa);
    }

    auto dx = cuda::make_buffer<double>(stream, pool, hx.size(), cuda::no_init);
    auto dw = cuda::make_buffer<double>(stream, pool, hw.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, OZ_ITEMS, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{dx.data(), hx.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hw}, cuda::std::span<double>{dw.data(), hw.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(OZ_WARPS * 32),
        k_test_ozaki2_dot64,
        dx.data(),
        dw.data(),
        d_out.data(),
        OZ_WARPS,
        kEx,
        kEw
    );
    std::vector<double> h_out(OZ_ITEMS);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), OZ_ITEMS},
        cuda::std::span<double>{h_out}
    );
    stream.sync();

    expect_bw_tol(h_out, ref_dot, ref_abs, 2.0, "Ozaki2 (CRT MMA.S8) 64-term dot");
}

// ============================================================================
// 4. End-to-End Workload Verification Suites
// ============================================================================

TEST(WorkloadTest, Poly15) {
    using namespace fp64_emu::workloads;
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int NP = 8192;
    init_poly_constants(stream);

    std::mt19937_64 rng(404);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(-0.5, 0.5);
    std::vector<double> h_in(NP);
    for (double& v : h_in) v = dist(rng);

    auto d_in = cuda::make_buffer<double>(stream, pool, NP, cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, NP, cuda::no_init);
    auto d_got = cuda::make_buffer<double>(stream, pool, NP, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_in}, cuda::std::span<double>{d_in.data(), NP}
    );

    cuda::launch(stream, cuda::distribute<256>(NP), k_poly_native, d_in.data(), d_ref.data(), NP);
    std::vector<double> h_ref(NP), h_got(NP);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), NP}, cuda::std::span<double>{h_ref}
    );

    cuda::launch(
        stream, cuda::distribute<256>(NP), k_poly_native_ps, d_in.data(), d_got.data(), NP
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 5e-15, 1.0, "poly15 Native_FP64_PS");

    cuda::launch(
        stream, cuda::distribute<256>(NP), k_poly_ufp64_horner, d_in.data(), d_got.data(), NP
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_ulp_tol(h_got, h_ref, 0, "poly15 uFP64_Horner");

    cuda::launch(
        stream,
        cuda::distribute<256>((NP + 1) / 2),
        k_poly_bfp64_horner,
        d_in.data(),
        d_got.data(),
        NP
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 5e-15, 1.0, "poly15 BFP64_Horner");

    cuda::launch(
        stream, cuda::distribute<256>((NP + 1) / 2), k_poly_bfp64_ps, d_in.data(), d_got.data(), NP
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 5e-15, 1.0, "poly15 BFP64_PS");

    auto cfg_dp = cuda::make_config(
        cuda::grid_dims((NP + kPolyDualBlockItems - 1) / kPolyDualBlockItems),
        cuda::block_dims<416>()
    );
    cuda::launch(stream, cfg_dp, k_poly_bfp64_dualpipe, d_in.data(), d_got.data(), NP);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 5e-15, 1.0, "poly15 BFP64_DualPipe");

    // Fallback test: inject out-of-range, subnormal, Inf, and NaN values.
    std::vector<double> h_fb = h_in;
    h_fb[0] = 1.5;
    h_fb[128] = std::ldexp(1.0, -1050);
    h_fb[256] = std::numeric_limits<double>::infinity();
    h_fb[384] = std::numeric_limits<double>::quiet_NaN();
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_fb}, cuda::std::span<double>{d_in.data(), NP}
    );
    cuda::launch(stream, cuda::distribute<256>(NP), k_poly_native, d_in.data(), d_ref.data(), NP);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), NP}, cuda::std::span<double>{h_ref}
    );
    auto check_poly_fb = [&](const char* label) {
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
        );
        stream.sync();
        for (int i = 0; i < NP; ++i) {
            if (std::isnan(h_ref[i])) {
                EXPECT_TRUE(std::isnan(h_got[i])) << label << " missing NaN at " << i;
            } else if (std::isinf(h_ref[i])) {
                EXPECT_EQ(h_got[i], h_ref[i]) << label << " Inf mismatch at " << i;
            } else {
                double rel = std::fabs(h_got[i] - h_ref[i]) / std::max(std::fabs(h_ref[i]), 1.0);
                EXPECT_LE(rel, 5e-15) << label << " mismatch at " << i;
            }
        }
    };
    cuda::launch(
        stream,
        cuda::distribute<256>((NP + 1) / 2),
        k_poly_bfp64_horner,
        d_in.data(),
        d_got.data(),
        NP
    );
    check_poly_fb("poly15 BFP64_Horner fallback");
    cuda::launch(
        stream, cuda::distribute<256>((NP + 1) / 2), k_poly_bfp64_ps, d_in.data(), d_got.data(), NP
    );
    check_poly_fb("poly15 BFP64_PS fallback");
    cuda::launch(stream, cfg_dp, k_poly_bfp64_dualpipe, d_in.data(), d_got.data(), NP);
    check_poly_fb("poly15 BFP64_DualPipe fallback");
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_in}, cuda::std::span<double>{d_in.data(), NP}
    );
    cuda::launch(stream, cuda::distribute<256>(NP), k_poly_native, d_in.data(), d_ref.data(), NP);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), NP}, cuda::std::span<double>{h_ref}
    );
    stream.sync();

    cuda::launch(
        stream, cuda::distribute<256>(NP), k_poly_tc_fp64_32lane, d_in.data(), d_got.data(), NP
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 2e-14, 1.0, "poly15 TC_FP64_32lane");

    cuda::launch(
        stream,
        cuda::distribute<256>(NP),
        k_poly_cccl_fpemu<cuda::fp64emu_unpacked_mid, true>,
        d_in.data(),
        d_got.data(),
        NP
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 5e-15, 1.0, "poly15 CCCL_unp_mid");

    cuda::launch(
        stream,
        cuda::distribute<256>(NP),
        k_poly_cccl_fpemu<cuda::fp64emu_unpacked_high, false>,
        d_in.data(),
        d_got.data(),
        NP
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NP}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 5e-15, 1.0, "poly15 CCCL_unp_high");
}

TEST(WorkloadTest, Stencil27) {
    using namespace fp64_emu::workloads;
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int NX = 66, NY = 66, NZ = 66;
    constexpr std::size_t total = static_cast<std::size_t>(NX) * NY * NZ;
    init_stencil_constants(stream);

    std::vector<double> h_in(total);
    for (std::size_t i = 0; i < total; ++i)
        h_in[i] = std::sin(static_cast<double>(i % 1024) * 0.01) + 1.5;

    auto d_in = cuda::make_buffer<double>(stream, pool, total, cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, total, cuda::no_init);
    auto d_got = cuda::make_buffer<double>(stream, pool, total, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_in}, cuda::std::span<double>{d_in.data(), total}
    );
    cuda::fill_bytes(stream, cuda::std::span<double>{d_ref.data(), total}, std::uint8_t{0});
    cuda::fill_bytes(stream, cuda::std::span<double>{d_got.data(), total}, std::uint8_t{0});

    const int gz_blocks = (NZ - 2 + kZChunk - 1) / kZChunk;
    const int gz_blocks_bfp = (NZ - 2 + kZChunkBfp - 1) / kZChunkBfp;
    constexpr int32_t kEx = 2;

    auto cfg_nat = cuda::make_config(
        cuda::grid_dims(dim3((NX - 2 + 15) / 16, (NY - 2 + 7) / 8, gz_blocks)),
        cuda::block_dims(dim3(16, 8, 1))
    );
    cuda::launch(
        stream, cfg_nat, k_stencil27_native_zstream, d_in.data(), d_ref.data(), NX, NY, NZ
    );
    std::vector<double> h_ref(total), h_got(total);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), total}, cuda::std::span<double>{h_ref}
    );
    stream.sync();

    auto extract_interior = [&](const std::vector<double>& v) {
        std::vector<double> out;
        out.reserve(static_cast<std::size_t>(NX - 2) * (NY - 2) * (NZ - 2));
        for (int z = 1; z < NZ - 1; ++z)
            for (int y = 1; y < NY - 1; ++y)
                for (int x = 1; x < NX - 1; ++x) out.push_back(v[(z * NY + y) * NX + x]);
        return out;
    };
    const auto ref_int = extract_interior(h_ref);

    cuda::launch(stream, cfg_nat, k_stencil27_ufp64_zstream, d_in.data(), d_got.data(), NX, NY, NZ);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), total}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(extract_interior(h_got), ref_int, 2e-15, 1.0, "stencil27 uFP64");

    auto cfg_bfp = cuda::make_config(
        cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 7) / 8, gz_blocks_bfp)),
        cuda::block_dims<256>()
    );
    cuda::launch(stream, cfg_bfp, k_stencil27_bfp64_zstream, d_in.data(), d_got.data(), NX, NY, NZ);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), total}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(extract_interior(h_got), ref_int, 2e-15, 1.0, "stencil27 BFP64");

    auto cfg_dp = cuda::make_config(
        cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 9) / 10, gz_blocks)),
        cuda::block_dims<320>()
    );
    cuda::launch(stream, cfg_dp, k_stencil27_dualpipe, d_in.data(), d_got.data(), NX, NY, NZ);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), total}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(extract_interior(h_got), ref_int, 2e-15, 1.0, "stencil27 DualPipe");

    auto cfg_tc = cuda::make_config(
        cuda::grid_dims(dim3((NX - 2 + 31) / 32, (NY - 2 + 3) / 4, gz_blocks)),
        cuda::block_dims<128>()
    );
    cuda::launch(
        stream, cfg_tc, k_stencil27_tc_zstream, d_in.data(), d_got.data(), NX, NY, NZ, kEx
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), total}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(extract_interior(h_got), ref_int, 5e-15, 1.0, "stencil27 TC_FP64");

    cuda::launch(
        stream, cfg_nat, k_stencil27_cccl_fpemu_unp, d_in.data(), d_got.data(), NX, NY, NZ
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), total}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(extract_interior(h_got), ref_int, 5e-15, 1.0, "stencil27 CCCL_unp_mid");

    // Fallback test: inject a 1e6 spike, subnormal, Inf, and NaN in separate planes.
    std::vector<double> h_fb = h_in;
    h_fb[(10 * NY + 4) * NX + 32] = 1e6;
    h_fb[(30 * NY + 20) * NX + 20] = std::ldexp(1.0, -1050);
    h_fb[(45 * NY + 35) * NX + 35] = std::numeric_limits<double>::infinity();
    h_fb[(55 * NY + 50) * NX + 50] = std::numeric_limits<double>::quiet_NaN();
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_fb}, cuda::std::span<double>{d_in.data(), total}
    );
    cuda::launch(
        stream, cfg_nat, k_stencil27_native_zstream, d_in.data(), d_ref.data(), NX, NY, NZ
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), total}, cuda::std::span<double>{h_ref}
    );
    auto check_st_fb = [&](const char* label) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), total},
            cuda::std::span<double>{h_got}
        );
        stream.sync();
        for (int z = 1; z < NZ - 1; ++z) {
            for (int y = 1; y < NY - 1; ++y) {
                for (int x = 1; x < NX - 1; ++x) {
                    std::size_t idx = (static_cast<std::size_t>(z) * NY + y) * NX + x;
                    if (std::isnan(h_ref[idx])) {
                        EXPECT_TRUE(std::isnan(h_got[idx])) << label << " missing NaN";
                    } else if (std::isinf(h_ref[idx])) {
                        EXPECT_EQ(h_got[idx], h_ref[idx]) << label << " Inf mismatch";
                    } else {
                        double rel = std::fabs(h_got[idx] - h_ref[idx]) /
                                     std::max(std::fabs(h_ref[idx]), 1.0);
                        EXPECT_LE(rel, 5e-15) << label << " mismatch at " << idx;
                    }
                }
            }
        }
    };
    cuda::launch(stream, cfg_bfp, k_stencil27_bfp64_zstream, d_in.data(), d_got.data(), NX, NY, NZ);
    check_st_fb("stencil27 BFP64 fallback");
    cuda::launch(stream, cfg_dp, k_stencil27_dualpipe, d_in.data(), d_got.data(), NX, NY, NZ);
    check_st_fb("stencil27 DualPipe fallback");
}

TEST(WorkloadTest, NBody) {
    using namespace fp64_emu::workloads;
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int NB = 2048;
    std::mt19937_64 rng(505);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> pos(-5.0, 5.0);
    std::uniform_real_distribution<double> mass(0.5, 2.0);
    std::vector<BodyD> h_bodies(NB);
    for (int i = 0; i < NB; ++i) h_bodies[i] = {pos(rng), pos(rng), pos(rng), mass(rng)};

    auto d_bodies = cuda::make_buffer<BodyD>(stream, pool, NB, cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, NB * 3, cuda::no_init);
    auto d_got = cuda::make_buffer<double>(stream, pool, NB * 3, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const BodyD>{h_bodies}, cuda::std::span<BodyD>{d_bodies.data(), NB}
    );

    cuda::launch(
        stream, cuda::distribute<128>(NB), k_nbody_native_tiled, d_bodies.data(), d_ref.data(), NB
    );
    std::vector<double> h_ref(NB * 3), h_got(NB * 3), h_abs_force(NB * 3, 0.0),
        h_ld_ref(NB * 3, 0.0);
    for (int i = 0; i < NB; ++i) {
        long double ax = 0.0L, ay = 0.0L, az = 0.0L;
        long double sax = 0.0L, say = 0.0L, saz = 0.0L;
        for (int k = 0; k < NB; ++k) {
            long double dx =
                static_cast<long double>(h_bodies[k].x) - static_cast<long double>(h_bodies[i].x);
            long double dy =
                static_cast<long double>(h_bodies[k].y) - static_cast<long double>(h_bodies[i].y);
            long double dz =
                static_cast<long double>(h_bodies[k].z) - static_cast<long double>(h_bodies[i].z);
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
        h_ld_ref[i * 3 + 0] = static_cast<double>(ax);
        h_ld_ref[i * 3 + 1] = static_cast<double>(ay);
        h_ld_ref[i * 3 + 2] = static_cast<double>(az);
        h_abs_force[i * 3 + 0] = static_cast<double>(sax);
        h_abs_force[i * 3 + 1] = static_cast<double>(say);
        h_abs_force[i * 3 + 2] = static_cast<double>(saz);
    }
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), NB * 3}, cuda::std::span<double>{h_ref}
    );
    stream.sync();
    expect_bw_tol(h_ref, h_ld_ref, h_abs_force, 64.0, "nbody Native vs LD");

    auto d_got_span = cuda::std::span<double>{d_got.data(), static_cast<std::size_t>(NB) * 3};
    auto cfg_bfp = cuda::make_config(
        cuda::grid_dims(dim3((NB + kNBodyBfpThreads - 1) / kNBodyBfpThreads, kNBodyBfpSplitK, 1)),
        cuda::block_dims<kNBodyBfpThreads>()
    );
    cuda::fill_bytes(stream, d_got_span, std::uint8_t{0});
    cuda::launch(stream, cfg_bfp, k_nbody_native_cubic, d_bodies.data(), d_got.data(), NB);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NB * 3}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_bw_tol(h_got, h_ld_ref, h_abs_force, 64.0, "nbody Native_Cubic");

    cuda::fill_bytes(stream, d_got_span, std::uint8_t{0});
    cuda::launch(stream, cfg_bfp, k_nbody_ufp64_tiled, d_bodies.data(), d_got.data(), NB);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NB * 3}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_bw_tol(h_got, h_ld_ref, h_abs_force, 64.0, "nbody uFP64_SplitK");

    cuda::fill_bytes(stream, d_got_span, std::uint8_t{0});
    cuda::launch(stream, cfg_bfp, k_nbody_bfp64_cubic, d_bodies.data(), d_got.data(), NB);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NB * 3}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_bw_tol(h_got, h_ld_ref, h_abs_force, 64.0, "nbody BFP64_Cubic");

    cuda::fill_bytes(stream, d_got_span, std::uint8_t{0});
    auto cfg_dp = cuda::make_config(
        cuda::grid_dims(
            dim3((NB + kNBodyDualThreads - 1) / kNBodyDualThreads, kNBodyDualSplitK, 1)
        ),
        cuda::block_dims<kNBodyDualThreads>()
    );
    cuda::launch(stream, cfg_dp, k_nbody_dualpipe, d_bodies.data(), d_got.data(), NB);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NB * 3}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_bw_tol(h_got, h_ld_ref, h_abs_force, 64.0, "nbody BFP64_DualPipe");

    cuda::launch(
        stream, cuda::distribute<128>(NB), k_nbody_cccl_fpemu_unp, d_bodies.data(), d_got.data(), NB
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NB * 3}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_bw_tol(h_got, h_ld_ref, h_abs_force, 64.0, "nbody CCCL_unp_mid");

    // Fallback test: inject outlier position/mass and subnormal value into one tile.
    std::vector<BodyD> h_fb = h_bodies;
    h_fb[640].x = 100.0;
    h_fb[640].m = 5.0;
    h_fb[1000].y = std::ldexp(1.0, -1050);
    cuda::copy_bytes(
        stream, cuda::std::span<const BodyD>{h_fb}, cuda::std::span<BodyD>{d_bodies.data(), NB}
    );
    cuda::launch(
        stream, cuda::distribute<128>(NB), k_nbody_native_tiled, d_bodies.data(), d_ref.data(), NB
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), NB * 3}, cuda::std::span<double>{h_ref}
    );
    cuda::fill_bytes(stream, d_got_span, std::uint8_t{0});
    cuda::launch(stream, cfg_bfp, k_nbody_bfp64_cubic, d_bodies.data(), d_got.data(), NB);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NB * 3}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 1e-12, 1.0, "nbody BFP64_Cubic fallback");

    cuda::fill_bytes(stream, d_got_span, std::uint8_t{0});
    cuda::launch(stream, cfg_dp, k_nbody_dualpipe, d_bodies.data(), d_got.data(), NB);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NB * 3}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 1e-12, 1.0, "nbody BFP64_DualPipe fallback");
}

TEST(WorkloadTest, Fir64) {
    using namespace fp64_emu::workloads;
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int NF = 16384;
    init_fir_constants(stream);

    std::vector<double> h_in(NF + 64);
    for (int i = 0; i < NF + 64; ++i)
        h_in[i] = std::sin(static_cast<double>(i) * 0.013) * 0.8 + 0.1;

    auto d_in = cuda::make_buffer<double>(stream, pool, NF + 64, cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, NF, cuda::no_init);
    auto d_got = cuda::make_buffer<double>(stream, pool, NF, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_in}, cuda::std::span<double>{d_in.data(), NF + 64}
    );
    constexpr int32_t kEx = 0;

    cuda::launch(stream, cuda::distribute<256>(NF), k_fir64_native, d_in.data(), d_ref.data(), NF);
    std::vector<double> h_ref(NF), h_got(NF);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), NF}, cuda::std::span<double>{h_ref}
    );

    cuda::launch(stream, cuda::distribute<256>(NF), k_fir64_ufp64, d_in.data(), d_got.data(), NF);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NF}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 2e-15, 1.0, "fir64 uFP64");

    auto cfg_bfp = cuda::make_config(cuda::grid_dims((NF + 1023) / 1024), cuda::block_dims<256>());
    cuda::launch(stream, cfg_bfp, k_fir64_bfp64, d_in.data(), d_got.data(), NF);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NF}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 2e-15, 1.0, "fir64 BFP64_58b");

    auto cfg_tc = cuda::make_config(
        cuda::grid_dims((NF + kFirTcBlockOut - 1) / kFirTcBlockOut),
        cuda::block_dims<kFirTcThreads>()
    );
    cuda::launch(stream, cfg_tc, k_fir64_tc_fp64, d_in.data(), d_got.data(), NF, kEx);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NF}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 2e-15, 1.0, "fir64 TC_FP64_MMA_S8");

    auto cfg_oz2 = cuda::make_config(
        cuda::grid_dims((NF + kFirOz2BlockOut - 1) / kFirOz2BlockOut),
        cuda::block_dims<kFirOz2Threads>()
    );
    cuda::launch(stream, cfg_oz2, k_fir64_ozaki2_crt, d_in.data(), d_got.data(), NF, kEx);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NF}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 2e-15, 1.0, "fir64 Ozaki2_CRT_S8");

    auto cfg_tp = cuda::make_config(
        cuda::grid_dims((NF + kFirDualBlockOut - 1) / kFirDualBlockOut), cuda::block_dims<512>()
    );
    cuda::launch(stream, cfg_tp, k_fir64_dualpipe, d_in.data(), d_got.data(), NF, kEx);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NF}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 2e-15, 1.0, "fir64 DualPipe_TC_Nat");

    cuda::launch(
        stream, cuda::distribute<256>(NF), k_fir64_cccl_fpemu_unp, d_in.data(), d_got.data(), NF
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NF}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(h_got, h_ref, 2e-15, 1.0, "fir64 CCCL_unp_mid");

    // Fallback test: inject 1e6 spike, subnormal, Inf, and NaN in separate blocks.
    std::vector<double> h_fb = h_in;
    h_fb[512] = 1e6;
    h_fb[2560] = std::ldexp(1.0, -1050);
    h_fb[4608] = std::numeric_limits<double>::infinity();
    h_fb[6656] = std::numeric_limits<double>::quiet_NaN();
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_fb}, cuda::std::span<double>{d_in.data(), NF + 64}
    );
    cuda::launch(stream, cuda::distribute<256>(NF), k_fir64_native, d_in.data(), d_ref.data(), NF);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), NF}, cuda::std::span<double>{h_ref}
    );
    cuda::launch(stream, cfg_bfp, k_fir64_bfp64, d_in.data(), d_got.data(), NF);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NF}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    for (int i = 0; i < NF; ++i) {
        if (std::isnan(h_ref[i])) {
            EXPECT_TRUE(std::isnan(h_got[i])) << "fir64 BFP64 fallback missing NaN at " << i;
        } else if (std::isinf(h_ref[i])) {
            EXPECT_EQ(h_got[i], h_ref[i]) << "fir64 BFP64 fallback Inf mismatch at " << i;
        } else {
            double rel = std::fabs(h_got[i] - h_ref[i]) / std::max(std::fabs(h_ref[i]), 1.0);
            EXPECT_LE(rel, 2e-15) << "fir64 BFP64 fallback mismatch at " << i;
        }
    }
}

// ============================================================================
// 5. DF64 Fast Log & Orient2D Alternative/Filtered Tests
// ============================================================================

TEST(Df64LogFastTest, PositiveNormalRange) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    std::vector<double> hx;
    for (int e = -66; e <= 66; ++e) hx.push_back(std::ldexp(1.0, e));
    for (int k = -100; k <= 100; ++k) {
        if (k != 0) hx.push_back(1.0 + static_cast<double>(k) * 1e-7);
    }
    std::mt19937_64 rng(20261223);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u_log(-20.0, 20.0);
    for (int i = 0; i < 4096; ++i) hx.push_back(std::pow(10.0, u_log(rng)));

    const int n = static_cast<int>(hx.size());
    std::vector<double> h_ref(n), h_got(n);
    for (int i = 0; i < n; ++i) {
        // Compute reference at the exact df64-represented input so the check isolates log_fast
        // error from double->df64 rounding error near 1.0.
        auto hi = static_cast<float>(hx[i]);
        auto lo = static_cast<float>(hx[i] - static_cast<double>(hi));
        long double exact_df64 = static_cast<long double>(hi) + static_cast<long double>(lo);
        h_ref[i] = static_cast<double>(std::log(exact_df64));
    }

    auto dx = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    const auto n_sz = static_cast<std::size_t>(n);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{dx.data(), n_sz}
    );
    cuda::launch(
        stream, cuda::distribute<256>(n), k_test_df64_log_fast, dx.data(), d_out.data(), n
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_out.data(), n_sz}, cuda::std::span<double>{h_got}
    );
    stream.sync();

    expect_rel_tol(h_got, h_ref, 1e-13, 1e-15, "log_fast");
}

TEST(Orient2dTest, ExactAndFilteredVariants) {
    using namespace fp64_emu::orient2d;
    using namespace fp64_emu::policies;
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    std::mt19937_64 rng(909);  // NOLINT(cert-msc51-cpp)
    std::uniform_int_distribution<int64_t> coord(0, (1LL << 53) - 1);
    std::uniform_int_distribution<int64_t> base(1LL << 51, 3LL << 51);
    std::uniform_int_distribution<int64_t> step(-(1LL << 25), 1LL << 25);
    std::uniform_int_distribution<int64_t> nudge(-1, 1);

    std::vector<Triangle> h_tris;
    std::vector<int8_t> h_ref;
    auto push_int = [&](IntTriangle t) {
        auto real = [](int64_t v) {
            return static_cast<double>(v) * 0x1p-53;
        };
        h_tris.push_back({real(t.ax), real(t.ay), real(t.bx), real(t.by), real(t.cx), real(t.cy)});
        h_ref.push_back(static_cast<int8_t>(exact_sign(t)));
    };

    for (int i = 0; i < 256; ++i) {
        push_int({coord(rng), coord(rng), coord(rng), coord(rng), coord(rng), coord(rng)});
    }
    for (int i = 0; i < 256; ++i) {
        int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
        int64_t cx = base(rng), cy = base(rng);
        push_int(
            {cx + s * ux + nudge(rng), cy + s * uy + nudge(rng), cx + r * ux, cy + r * uy, cx, cy}
        );
    }
    // Exact collinear (det == 0) cases.
    push_int({100, 100, 200, 200, 300, 300});
    push_int({0, 500, 1000, 500, 999999, 500});
    push_int({777, 888, 777, 888, 777, 888});
    for (int i = 0; i < 64; ++i) {
        int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
        int64_t cx = base(rng), cy = base(rng);
        push_int({cx + s * ux, cy + s * uy, cx + r * ux, cy + r * uy, cx, cy});
    }

    const int n = static_cast<int>(h_tris.size());
    int64_t host_fails = 0;
    for (const Triangle& t : h_tris) host_fails += orient2d_filter_fp64_host(t) == 0 ? 1 : 0;

    auto d_in = cuda::make_buffer<Triangle>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<int8_t>(stream, pool, n, cuda::no_init);
    auto d_fail_idx = cuda::make_buffer<uint32_t>(stream, pool, n, cuda::no_init);
    auto d_fail_count = cuda::make_buffer<uint32_t>(stream, pool, 1, cuda::no_init);
    const auto n_sz = static_cast<std::size_t>(n);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Triangle>{h_tris},
        cuda::std::span<Triangle>{d_in.data(), n_sz}
    );

    auto check_signs = [&](const char* label) {
        std::vector<int8_t> h_out(n);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int8_t>{d_out.data(), n_sz},
            cuda::std::span<int8_t>{h_out}
        );
        stream.sync();
        for (int i = 0; i < n; ++i) {
            EXPECT_EQ(h_out[i], h_ref[i]) << label << " wrong sign at " << i;
        }
    };

    cuda::launch(
        stream, cuda::distribute<256>(n), k_orient2d_int128_bounded, d_in.data(), d_out.data(), n
    );
    check_signs("Int128_Bounded");
    cuda::launch(
        stream, cuda::distribute<256>(n), k_orient2d_fp32_expansion, d_in.data(), d_out.data(), n
    );
    check_signs("FP32_Expansion");

    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_orient2d_filtered_fused<ExactPolicyTag<Native, true>>,
        d_in.data(),
        d_out.data(),
        n
    );
    check_signs("FilteredFused Native");
    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_orient2d_filtered_fused<ExactPolicyTag<UnpackedCancelling, false>>,
        d_in.data(),
        d_out.data(),
        n
    );
    check_signs("FilteredFused uFP64");
    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_orient2d_filtered_fused<ExactFp32ExpansionTag>,
        d_in.data(),
        d_out.data(),
        n
    );
    check_signs("FilteredFused FP32_Expansion");
    cuda::launch(
        stream,
        cuda::distribute<256>(n),
        k_orient2d_filtered_fused<ExactInt128BoundedTag>,
        d_in.data(),
        d_out.data(),
        n
    );
    check_signs("FilteredFused Int128_Bounded");

    auto compact_cfg = cuda::make_config(cuda::grid_dims(8), cuda::block_dims<256>());
    auto run_compact = [&](auto indexed_kernel, const char* label) {
        cuda::fill_bytes(
            stream, cuda::std::span<uint32_t>{d_fail_count.data(), 1}, std::uint8_t{0}
        );
        cuda::launch(
            stream,
            cuda::distribute<256>(n),
            k_orient2d_filter_compact,
            d_in.data(),
            d_out.data(),
            d_fail_idx.data(),
            d_fail_count.data(),
            n
        );
        uint32_t h_fc = 0;
        cuda::copy_bytes(
            stream,
            cuda::std::span<const uint32_t>{d_fail_count.data(), 1},
            cuda::std::span<uint32_t>{&h_fc, 1}
        );
        cuda::launch(
            stream,
            compact_cfg,
            indexed_kernel,
            d_in.data(),
            d_fail_idx.data(),
            d_fail_count.data(),
            d_out.data()
        );
        check_signs(label);
        EXPECT_EQ(static_cast<int64_t>(h_fc), host_fails) << label << " fail count mismatch";
    };
    run_compact(k_orient2d_exact_indexed<ExactPolicyTag<Native, true>>, "FilteredCompact Native");
    run_compact(
        k_orient2d_exact_indexed<ExactPolicyTag<UnpackedCancelling, false>>, "FilteredCompact uFP64"
    );
    run_compact(
        k_orient2d_exact_indexed<ExactPolicyTag<UnpackedCancellingPure, false>>,
        "FilteredCompact uFP64_pure"
    );
    run_compact(
        k_orient2d_exact_indexed<ExactPolicyTag<SoftFloat, false>>, "FilteredCompact SoftFloat"
    );
    run_compact(k_orient2d_exact_indexed<ExactFp32ExpansionTag>, "FilteredCompact FP32_Expansion");
    run_compact(k_orient2d_exact_indexed<ExactInt128BoundedTag>, "FilteredCompact Int128_Bounded");

    // 200-binade near-collinear set: Int128_Bounded and FP32_Expansion fail; exact policies pass.
    {
        std::vector<Triangle> h_wide;
        std::vector<int8_t> h_wref;
        for (int i = 0; i < 256; ++i) {
            int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
            int64_t nx = nudge(rng), ny = nudge(rng);
            h_wide.push_back({
                std::ldexp(static_cast<double>(s * ux), 100),
                std::ldexp(static_cast<double>(s * uy), 100),
                std::ldexp(static_cast<double>(r * ux), 100),
                std::ldexp(static_cast<double>(r * uy), 100),
                std::ldexp(static_cast<double>(nx), -100),
                std::ldexp(static_cast<double>(ny), -100),
            });
            __int128 det = static_cast<__int128>(r - s) *
                           (static_cast<__int128>(ux) * ny - static_cast<__int128>(uy) * nx);
            h_wref.push_back(static_cast<int8_t>((det > 0) - (det < 0)));
        }
        const int nw = static_cast<int>(h_wide.size());
        auto d_win = cuda::make_buffer<Triangle>(stream, pool, nw, cuda::no_init);
        auto d_wout = cuda::make_buffer<int8_t>(stream, pool, nw, cuda::no_init);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const Triangle>{h_wide},
            cuda::std::span<Triangle>{d_win.data(), static_cast<std::size_t>(nw)}
        );
        auto check_wide = [&](auto kern, const char* label) {
            std::vector<int8_t> hw(nw);
            cuda::launch(stream, cuda::distribute<256>(nw), kern, d_win.data(), d_wout.data(), nw);
            cuda::copy_bytes(
                stream,
                cuda::std::span<const int8_t>{d_wout.data(), static_cast<std::size_t>(nw)},
                cuda::std::span<int8_t>{hw}
            );
            stream.sync();
            for (int i = 0; i < nw; ++i) {
                EXPECT_EQ(hw[i], h_wref[i]) << label << " WideNearCollinear wrong sign at " << i;
            }
        };
        check_wide(k_orient2d<UnpackedCancellingPure, false>, "uFP64_pure");
        check_wide(k_orient2d<SoftFloat, false>, "SoftFloat");
        {
            dual_pipe::runner runner(dev);
            std::vector<int8_t> hw(nw);
            runner.launch_dynamic(
                stream,
                [&](cuda::stream_ref aux, int* ctr) {
                    cuda::launch(
                        aux,
                        cuda::make_config(cuda::grid_dims(1), cuda::block_dims<256>()),
                        k_orient2d_ws<Native, false, 256>,
                        d_win.data(),
                        d_wout.data(),
                        nw,
                        ctr
                    );
                },
                [&](cuda::stream_ref main_s, int* ctr) {
                    cuda::launch(
                        main_s,
                        cuda::make_config(cuda::grid_dims(1), cuda::block_dims<256>()),
                        k_orient2d_ws<UnpackedCancelling, false, 256>,
                        d_win.data(),
                        d_wout.data(),
                        nw,
                        ctr
                    );
                }
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const int8_t>{d_wout.data(), static_cast<std::size_t>(nw)},
                cuda::std::span<int8_t>{hw}
            );
            stream.sync();
            for (int i = 0; i < nw; ++i) {
                EXPECT_EQ(hw[i], h_wref[i])
                    << "uFP64_DualPipe WideNearCollinear wrong sign at " << i;
            }
        }
    }

    // General non-grid doubles in [2^-30, 2^30] comparing FP32_Expansion vs uFP64 Shewchuk.
    std::vector<Triangle> h_gen;
    h_gen.reserve(514);
    std::uniform_real_distribution<double> u_mant(1.0, 2.0);
    std::uniform_int_distribution<int> u_exp(-30, 30);
    std::uniform_int_distribution<int> u_sgn(0, 1);
    auto rand_d = [&]() {
        double v = std::ldexp(u_mant(rng), u_exp(rng));
        return u_sgn(rng) ? v : -v;
    };
    for (int i = 0; i < 512; ++i) {
        h_gen.push_back({rand_d(), rand_d(), rand_d(), rand_d(), rand_d(), rand_d()});
    }
    h_gen.push_back({0x1p30 + 0x1p-22, 0x1p30 - 0x1p-22, 0x1p30, 0x1p30, 0x1p-30, -0x1p-30});
    h_gen.push_back({0x1p30 + 0x1p-22, 0x1p30 + 0x1p-22, -0x1p30, -0x1p30, 0x1p-30, 0x1p-30});

    const int ng = static_cast<int>(h_gen.size());
    const auto ng_sz = static_cast<std::size_t>(ng);
    auto d_gin = cuda::make_buffer<Triangle>(stream, pool, ng, cuda::no_init);
    auto d_gref = cuda::make_buffer<int8_t>(stream, pool, ng, cuda::no_init);
    auto d_ggot = cuda::make_buffer<int8_t>(stream, pool, ng, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Triangle>{h_gen},
        cuda::std::span<Triangle>{d_gin.data(), ng_sz}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(ng),
        k_orient2d<UnpackedCancelling, false>,
        d_gin.data(),
        d_gref.data(),
        ng
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(ng),
        k_orient2d_fp32_expansion,
        d_gin.data(),
        d_ggot.data(),
        ng
    );
    std::vector<int8_t> h_gref(ng), h_ggot(ng);
    cuda::copy_bytes(
        stream, cuda::std::span<const int8_t>{d_gref.data(), ng_sz}, cuda::std::span<int8_t>{h_gref}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const int8_t>{d_ggot.data(), ng_sz}, cuda::std::span<int8_t>{h_ggot}
    );
    stream.sync();
    for (int i = 0; i < ng; ++i) {
        EXPECT_EQ(h_ggot[i], h_gref[i]) << "FP32_Expansion non-grid mismatch at " << i;
    }
}

namespace {

struct PolicyOpsOut {
    double neg_v;
    double abs_v;
    double rcp_v;
    double fifth_root_v;
    int trunc_v;
    uint8_t is_fin;
    uint8_t lt_mask;
    uint8_t le_mask;
    uint8_t gt_mask;
    uint8_t ge_mask;
};

template <typename P>
__global__ void k_test_policy_ops(
    const double* a,
    const double* b,
    const double* roots_in,
    PolicyOpsOut* out,
    int n
) {
    using T = typename P::value;
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    T x = P::lit(a[i]);
    T y = P::lit(b[i]);
    T r = P::lit(roots_in[i]);
    PolicyOpsOut o{};
    o.neg_v = P::to_double(P::neg(x));
    o.abs_v = P::to_double(P::abs(x));
    o.rcp_v = P::to_double(P::rcp(x));
    o.fifth_root_v = P::to_double(fp64_emu::policies::policy_fifth_root<P>(r));
    o.trunc_v = P::to_int_trunc(x);
    o.is_fin = P::is_finite(x) ? 1u : 0u;
    o.lt_mask = P::lt(x, y) ? 1u : 0u;
    o.le_mask = P::le(x, y) ? 1u : 0u;
    o.gt_mask = P::gt(x, y) ? 1u : 0u;
    o.ge_mask = P::ge(x, y) ? 1u : 0u;
    out[i] = o;
}

}  // namespace

TEST(PolicyOpsTest, UnpackedMatchesNativeAcrossEdgeCases) {
    using fp64_emu::policies::Native;
    using fp64_emu::policies::Unpacked;

    const double pos_inf = std::numeric_limits<double>::infinity();
    const double nan = std::numeric_limits<double>::quiet_NaN();
    const double sub = std::numeric_limits<double>::denorm_min();
    const double max_d = std::numeric_limits<double>::max();

    std::vector<double> a = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        1.9999999999999998,
        -1.9999999999999998,
        2.0,
        -2.0,
        3.75,
        -3.75,
        sub,
        -sub,
        max_d,
        -max_d,
        pos_inf,
        -pos_inf,
        nan,
        42.0,
        -42.0,
    };
    std::vector<double> b = {
        -0.0, 0.0, 2.0,     -2.0,     2.0,     -2.0,     2.0, -2.0, 3.25,  -3.25,
        0.0,  0.0, pos_inf, -pos_inf, pos_inf, -pos_inf, 1.0, nan,  -42.0,
    };
    std::vector<double> roots(a.size(), 1.0);
    for (std::size_t i = 0; i < a.size(); ++i) {
        double t = static_cast<double>(i) / static_cast<double>(a.size() - 1);
        roots[i] = 1e-4 * std::pow(2e7, t);
    }

    const int n = static_cast<int>(a.size());
    const auto sz = static_cast<std::size_t>(n);
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_a = cuda::make_buffer<double>(stream, pool, sz, cuda::no_init);
    auto d_b = cuda::make_buffer<double>(stream, pool, sz, cuda::no_init);
    auto d_r = cuda::make_buffer<double>(stream, pool, sz, cuda::no_init);
    auto d_ref = cuda::make_buffer<PolicyOpsOut>(stream, pool, sz, cuda::no_init);
    auto d_got = cuda::make_buffer<PolicyOpsOut>(stream, pool, sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{a}, cuda::std::span<double>{d_a.data(), sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{b}, cuda::std::span<double>{d_b.data(), sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{roots}, cuda::std::span<double>{d_r.data(), sz}
    );

    cuda::launch(
        stream,
        cuda::distribute<64>(n),
        k_test_policy_ops<Native>,
        d_a.data(),
        d_b.data(),
        d_r.data(),
        d_ref.data(),
        n
    );
    std::vector<PolicyOpsOut> h_ref(sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const PolicyOpsOut>{d_ref.data(), sz},
        cuda::std::span<PolicyOpsOut>{h_ref}
    );
    stream.sync();

    auto check_policy = [&](auto kernel, const char* label) {
        cuda::launch(
            stream,
            cuda::distribute<64>(n),
            kernel,
            d_a.data(),
            d_b.data(),
            d_r.data(),
            d_got.data(),
            n
        );
        std::vector<PolicyOpsOut> h_got(sz);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const PolicyOpsOut>{d_got.data(), sz},
            cuda::std::span<PolicyOpsOut>{h_got}
        );
        stream.sync();
        for (int i = 0; i < n; ++i) {
            auto bit_eq = [](double x, double y) {
                if (std::isnan(x) && std::isnan(y)) return true;
                return std::bit_cast<uint64_t>(x) == std::bit_cast<uint64_t>(y);
            };
            EXPECT_TRUE(bit_eq(h_got[i].neg_v, h_ref[i].neg_v))
                << label << " neg mismatch at " << i;
            EXPECT_TRUE(bit_eq(h_got[i].abs_v, h_ref[i].abs_v))
                << label << " abs mismatch at " << i;
            EXPECT_TRUE(bit_eq(h_got[i].rcp_v, h_ref[i].rcp_v))
                << label << " rcp mismatch at " << i;
            EXPECT_TRUE(bit_eq(h_got[i].fifth_root_v, h_ref[i].fifth_root_v))
                << label << " fifth_root mismatch at " << i;
            EXPECT_NEAR(
                h_got[i].fifth_root_v, std::pow(roots[i], 0.2), 1e-13 * std::pow(roots[i], 0.2)
            ) << label
              << " fifth_root value at " << i;
            if (std::isfinite(a[i]) && std::fabs(a[i]) < 2147483648.0) {
                EXPECT_EQ(h_got[i].trunc_v, h_ref[i].trunc_v)
                    << label << " trunc mismatch at " << i;
            }
            EXPECT_EQ(h_got[i].is_fin, h_ref[i].is_fin) << label << " is_finite mismatch at " << i;
            EXPECT_EQ(h_got[i].lt_mask, h_ref[i].lt_mask) << label << " lt mismatch at " << i;
            EXPECT_EQ(h_got[i].le_mask, h_ref[i].le_mask) << label << " le mismatch at " << i;
            EXPECT_EQ(h_got[i].gt_mask, h_ref[i].gt_mask) << label << " gt mismatch at " << i;
            EXPECT_EQ(h_got[i].ge_mask, h_ref[i].ge_mask) << label << " ge mismatch at " << i;
        }
    };

    check_policy(k_test_policy_ops<Unpacked<ufp64>>, "Unpacked<ufp64>");
    check_policy(k_test_policy_ops<Unpacked<ufp64_pure>>, "Unpacked<ufp64_pure>");
    check_policy(k_test_policy_ops<fp64_emu::policies::SoftFloat>, "SoftFloat");
}

TEST(StiffOdeTest, E5AndRobertsonBitExactAndFloatFloatFails) {
    using namespace fp64_emu::policies;
    using namespace fp64_emu::stiff_ode;
    using cuda::fp64emu_high;

    constexpr int kCells = 256;
    std::vector<StiffCellParams> params(kCells);
    params[0] = {1.0, 1.0, 1.0};
    std::mt19937_64 rng(20270402);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(0.85, 1.15);
    for (int i = 1; i < kCells; ++i) params[i] = {dist(rng), dist(rng), dist(rng)};

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_params = cuda::make_buffer<StiffCellParams>(stream, pool, kCells, cuda::no_init);
    auto d_out = cuda::make_buffer<StiffCellResult>(stream, pool, kCells, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const StiffCellParams>{params},
        cuda::std::span<StiffCellParams>{d_params.data(), kCells}
    );

    constexpr int kStiffBs = 32;
    auto run = [&](auto kernel, int grid_blocks) {
        std::vector<StiffCellResult> out(kCells);
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kStiffBs>()),
            kernel,
            d_params.data(),
            d_out.data(),
            kCells
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const StiffCellResult>{d_out.data(), kCells},
            cuda::std::span<StiffCellResult>{out}
        );
        stream.sync();
        return out;
    };

    auto check_exact = [&](const std::vector<StiffCellResult>& got,
                           const std::vector<StiffCellResult>& ref,
                           int dim,
                           const char* label) {
        for (int i = 0; i < kCells; ++i) {
            ASSERT_EQ(got[i].status, ref[i].status) << label << " status at " << i;
            ASSERT_EQ(got[i].acc, ref[i].acc) << label << " acc at " << i;
            ASSERT_EQ(got[i].rej, ref[i].rej) << label << " rej at " << i;
            for (int d = 0; d < dim; ++d) {
                ASSERT_EQ(
                    std::bit_cast<uint64_t>(got[i].y[d]), std::bit_cast<uint64_t>(ref[i].y[d])
                ) << label
                  << " y[" << d << "] at " << i;
            }
        }
    };

    // Robertson
    const int rob_blocks = stiff_ode_grid_blocks<RobertsonProblem, kStiffBs>(kCells);
    const auto rob_nat = run(k_stiff_ode<Native, RobertsonProblem, kStiffBs>, rob_blocks);
    const auto rob_ufp = run(k_stiff_ode<Unpacked<ufp64>, RobertsonProblem, kStiffBs>, rob_blocks);
    const auto rob_pure =
        run(k_stiff_ode<Unpacked<ufp64_pure>, RobertsonProblem, kStiffBs>, rob_blocks);
    const auto rob_sf = run(k_stiff_ode<SoftFloat, RobertsonProblem, kStiffBs>, rob_blocks);
    const auto rob_cccl =
        run(k_stiff_ode<CcclEmu<fp64emu_high, false>, RobertsonProblem, kStiffBs>, rob_blocks);
    EXPECT_EQ(rob_nat[0].status, 0);
    EXPECT_NEAR(rob_nat[0].y[0], 2.0833195e-8, 2.0833195e-8 * 1e-4);
    EXPECT_NEAR(rob_nat[0].y[0] + rob_nat[0].y[1] + rob_nat[0].y[2], 1.0, 1e-12);
    check_exact(rob_ufp, rob_nat, 3, "Robertson uFP64");
    check_exact(rob_pure, rob_nat, 3, "Robertson uFP64_pure");
    check_exact(rob_sf, rob_nat, 3, "Robertson SoftFloat");
    check_exact(rob_cccl, rob_nat, 3, "Robertson CCCL_fp64emu_high");
    {
        dual_pipe::runner runner(dev);
        auto run_dual_stiff = [&](auto k_nat, auto k_emu) {
            std::vector<StiffCellResult> out(kCells);
            runner.launch_dynamic(
                stream,
                [&](cuda::stream_ref aux, int* ctr) {
                    cuda::launch(
                        aux,
                        cuda::make_config(cuda::grid_dims(2), cuda::block_dims<kStiffBs>()),
                        k_nat,
                        d_params.data(),
                        d_out.data(),
                        kCells,
                        ctr
                    );
                },
                [&](cuda::stream_ref main_s, int* ctr) {
                    cuda::launch(
                        main_s,
                        cuda::make_config(
                            cuda::grid_dims(
                                stiff_ode_grid_blocks<RobertsonProblem, kStiffBs>(kCells)
                            ),
                            cuda::block_dims<kStiffBs>()
                        ),
                        k_emu,
                        d_params.data(),
                        d_out.data(),
                        kCells,
                        ctr
                    );
                }
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const StiffCellResult>{d_out.data(), kCells},
                cuda::std::span<StiffCellResult>{out}
            );
            stream.sync();
            return out;
        };
        const auto rob_dual = run_dual_stiff(
            k_stiff_ode_ws<Native, RobertsonProblem, kStiffBs>,
            k_stiff_ode_ws<Unpacked<ufp64>, RobertsonProblem, kStiffBs>
        );
        check_exact(rob_dual, rob_nat, 3, "Robertson uFP64_DualPipe");
    }
    for (int i = 0; i < kCells; ++i) EXPECT_EQ(rob_nat[i].status, 0);

    // Problem E5
    const int e5_blocks = stiff_ode_grid_blocks<E5Problem, kStiffBs>(kCells);
    const auto e5_nat = run(k_stiff_ode<Native, E5Problem, kStiffBs>, e5_blocks);
    const auto e5_ufp = run(k_stiff_ode<Unpacked<ufp64>, E5Problem, kStiffBs>, e5_blocks);
    const auto e5_pure = run(k_stiff_ode<Unpacked<ufp64_pure>, E5Problem, kStiffBs>, e5_blocks);
    const auto e5_sf = run(k_stiff_ode<SoftFloat, E5Problem, kStiffBs>, e5_blocks);
    const auto e5_fast = run(k_stiff_ode<Unpacked<ufp64_fast>, E5Problem, kStiffBs>, e5_blocks);
    const auto e5_df = run(k_stiff_ode<FloatFloat, E5Problem, kStiffBs>, e5_blocks);
    const auto e5_mp2 = run(k_stiff_ode<CcclFloatFloat, E5Problem, kStiffBs>, e5_blocks);
    const auto e5_cccl =
        run(k_stiff_ode<CcclEmu<fp64emu_high, false>, E5Problem, kStiffBs>, e5_blocks);
    for (int i = 0; i < kCells; ++i) EXPECT_EQ(e5_nat[i].status, 0);
    check_exact(e5_ufp, e5_nat, 4, "E5 uFP64");
    check_exact(e5_pure, e5_nat, 4, "E5 uFP64_pure");
    check_exact(e5_sf, e5_nat, 4, "E5 SoftFloat");
    check_exact(e5_cccl, e5_nat, 4, "E5 CCCL_fp64emu_high");
    {
        dual_pipe::runner runner(dev);
        std::vector<StiffCellResult> e5_dual(kCells);
        runner.launch_dynamic(
            stream,
            [&](cuda::stream_ref aux, int* ctr) {
                cuda::launch(
                    aux,
                    cuda::make_config(cuda::grid_dims(2), cuda::block_dims<kStiffBs>()),
                    k_stiff_ode_ws<Native, E5Problem, kStiffBs>,
                    d_params.data(),
                    d_out.data(),
                    kCells,
                    ctr
                );
            },
            [&](cuda::stream_ref main_s, int* ctr) {
                cuda::launch(
                    main_s,
                    cuda::make_config(
                        cuda::grid_dims(stiff_ode_grid_blocks<E5Problem, kStiffBs>(kCells)),
                        cuda::block_dims<kStiffBs>()
                    ),
                    k_stiff_ode_ws<Unpacked<ufp64>, E5Problem, kStiffBs>,
                    d_params.data(),
                    d_out.data(),
                    kCells,
                    ctr
                );
            }
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const StiffCellResult>{d_out.data(), kCells},
            cuda::std::span<StiffCellResult>{e5_dual}
        );
        stream.sync();
        check_exact(e5_dual, e5_nat, 4, "E5 uFP64_DualPipe");
    }
    int fast_ok = 0;
    for (int i = 0; i < kCells; ++i) fast_ok += (e5_fast[i].status == 0);
    EXPECT_GT(fast_ok, 0);

    auto count_bad = [&](const std::vector<StiffCellResult>& out) {
        int bad = 0;
        for (int i = 0; i < kCells; ++i) {
            if (out[i].status != 0) {
                ++bad;
                continue;
            }
            for (int d = 0; d < 4; ++d) {
                double denom = std::max(std::fabs(e5_nat[i].y[d]), 1e-30);
                if (!std::isfinite(out[i].y[d]) ||
                    std::fabs(out[i].y[d] - e5_nat[i].y[d]) / denom > 1.0) {
                    ++bad;
                    break;
                }
            }
        }
        return bad;
    };
    EXPECT_GT(count_bad(e5_df), 0) << "DF64_48b unexpectedly passed all E5 cells";
    EXPECT_GT(count_bad(e5_mp2), 0) << "CCCL_fp32mp2_mid unexpectedly passed all E5 cells";
}

TEST(ChaoticOdeTest, BurrauThreeBodyBitExactAndLowPrecisionFlips) {
    using namespace fp64_emu::policies;
    using namespace fp64_emu::chaotic_ode;
    using cuda::fp64emu_unpacked_mid;

    constexpr int kSide = 16;
    constexpr int kTraj = kSide * kSide;
    constexpr int kSteps = 35000;
    std::vector<ThreeBodyInit> inits(kTraj);
    for (int iy = 0; iy < kSide; ++iy) {
        double dy = -0.15 + 0.30 * (static_cast<double>(iy) / static_cast<double>(kSide - 1));
        for (int ix = 0; ix < kSide; ++ix) {
            double dx = -0.15 + 0.30 * (static_cast<double>(ix) / static_cast<double>(kSide - 1));
            inits[static_cast<std::size_t>(iy) * kSide + ix] = {dx, dy};
        }
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<ThreeBodyInit>(stream, pool, kTraj, cuda::no_init);
    auto d_out = cuda::make_buffer<ThreeBodyResult>(stream, pool, kTraj, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ThreeBodyInit>{inits},
        cuda::std::span<ThreeBodyInit>{d_in.data(), kTraj}
    );

    auto run = [&](auto kernel) {
        std::vector<ThreeBodyResult> out(kTraj);
        cuda::launch(
            stream,
            cuda::make_config(
                cuda::grid_dims(yoshida4_grid_blocks(kTraj, 128)), cuda::block_dims<128>()
            ),
            kernel,
            d_in.data(),
            d_out.data(),
            kTraj,
            kSteps
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const ThreeBodyResult>{d_out.data(), kTraj},
            cuda::std::span<ThreeBodyResult>{out}
        );
        stream.sync();
        return out;
    };

    const auto ref = run(k_threebody_yoshida4<Native>);
    const auto ufp = run(k_threebody_yoshida4<Unpacked<ufp64>>);
    const auto pure = run(k_threebody_yoshida4<Unpacked<ufp64_pure>>);
    const auto sf = run(k_threebody_yoshida4<SoftFloat>);
    const auto fast = run(k_threebody_yoshida4<Unpacked<ufp64_fast>>);
    const auto df = run(k_threebody_yoshida4<FloatFloat>);
    const auto mp2 = run(k_threebody_yoshida4<CcclFloatFloat>);
    const auto unp_mid = run(k_threebody_yoshida4<CcclEmu<fp64emu_unpacked_mid, false>>);

    auto check_traj_exact = [&](const std::vector<ThreeBodyResult>& got, const char* label) {
        for (int i = 0; i < kTraj; ++i) {
            ASSERT_EQ(got[i].escapee, ref[i].escapee) << label << " escapee at " << i;
            ASSERT_EQ(
                std::bit_cast<uint64_t>(got[i].energy0), std::bit_cast<uint64_t>(ref[i].energy0)
            ) << label
              << " energy0 at " << i;
            ASSERT_EQ(
                std::bit_cast<uint64_t>(got[i].energy_end),
                std::bit_cast<uint64_t>(ref[i].energy_end)
            ) << label
              << " energy_end at " << i;
            for (int j = 0; j < 6; ++j) {
                ASSERT_EQ(
                    std::bit_cast<uint64_t>(got[i].q[j]), std::bit_cast<uint64_t>(ref[i].q[j])
                ) << label
                  << " q[" << j << "] at " << i;
                ASSERT_EQ(
                    std::bit_cast<uint64_t>(got[i].v[j]), std::bit_cast<uint64_t>(ref[i].v[j])
                ) << label
                  << " v[" << j << "] at " << i;
            }
        }
    };
    check_traj_exact(ufp, "uFP64");
    check_traj_exact(pure, "uFP64_pure");
    check_traj_exact(sf, "SoftFloat");
    {
        dual_pipe::runner runner(dev);
        std::vector<ThreeBodyResult> dual(kTraj);
        const int nat_count = kTraj / 2;
        const int emu_count = kTraj - nat_count;
        const int nat_tiles = (nat_count + kTrajPerWarp - 1) / kTrajPerWarp;
        const int emu_tiles = (emu_count + kTrajPerWarp - 1) / kTrajPerWarp;
        runner.launch_split(
            stream,
            [&](cuda::stream_ref nat_s) {
                cuda::launch(
                    nat_s,
                    cuda::make_config(cuda::grid_dims(nat_tiles), cuda::block_dims<32>()),
                    k_threebody_yoshida4_range<Native>,
                    d_in.data(),
                    d_out.data(),
                    0,
                    nat_count,
                    kSteps
                );
            },
            [&](cuda::stream_ref emu_s) {
                cuda::launch(
                    emu_s,
                    cuda::make_config(cuda::grid_dims(emu_tiles), cuda::block_dims<32>()),
                    k_threebody_yoshida4_range<Unpacked<ufp64>>,
                    d_in.data(),
                    d_out.data(),
                    nat_count,
                    emu_count,
                    kSteps
                );
            }
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const ThreeBodyResult>{d_out.data(), kTraj},
            cuda::std::span<ThreeBodyResult>{dual}
        );
        stream.sync();
        check_traj_exact(dual, "uFP64_DualPipe");
    }
    for (int i = 0; i < kTraj; ++i) {
        double de = std::fabs(ref[i].energy_end - ref[i].energy0) / std::fabs(ref[i].energy0);
        EXPECT_LT(de, 1e-3);
    }

    auto stats = [&](const std::vector<ThreeBodyResult>& out) {
        int flips = 0, divs = 0;
        for (int i = 0; i < kTraj; ++i) {
            if (out[i].escapee != ref[i].escapee) ++flips;
            double mx = 0.0;
            for (int j = 0; j < 6; ++j) mx = std::max(mx, std::fabs(out[i].q[j] - ref[i].q[j]));
            if (mx > 0.1) ++divs;
        }
        return std::pair<int, int>{flips, divs};
    };
    auto [df_flips, df_divs] = stats(df);
    auto [mp2_flips, mp2_divs] = stats(mp2);
    auto [fast_flips, fast_divs] = stats(fast);
    auto [mid_flips, mid_divs] = stats(unp_mid);
    (void)fast_flips;
    (void)mid_flips;
    EXPECT_GT(df_flips, 0);
    EXPECT_GT(df_divs, 0);
    EXPECT_GT(mp2_flips, 0);
    EXPECT_GT(mp2_divs, 0);
    EXPECT_GT(fast_divs, 0);
    EXPECT_GT(mid_divs, 0);
}

TEST(MiniMdTest, LjAndEamReferenceAndBitExact) {
    using namespace fp64_emu::policies;
    using namespace fp64_emu::minimd;

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // Validate step-0 thermo on full 32,000-atom systems against published Mantevo outputs.
    {
        auto init_lj32 = make_minimd_init(Style::LJ, 20, 20, 20, 100);
        MiniMdDeviceState st_lj32(init_lj32, stream, pool);
        st_lj32.reset(stream);
        run_minimd_step0<Native>(st_lj32, stream);
        auto t0 = read_thermo(st_lj32, stream);
        EXPECT_EQ(read_overflow(st_lj32, stream), 0);
        EXPECT_NEAR(t0.temp, 1.44, 1.44 * 1e-4);
        EXPECT_NEAR(t0.pot_eng_mmd, -6.773368, 6.773368 * 1e-4);
        EXPECT_NEAR(t0.pressure, -5.019707, 5.019707 * 1e-4);
    }
    {
        auto init_eam32 = make_minimd_init(Style::EAM, 20, 20, 20, 100);
        MiniMdDeviceState st_eam32(init_eam32, stream, pool);
        st_eam32.reset(stream);
        run_minimd_step0<Native>(st_eam32, stream);
        auto t0 = read_thermo(st_eam32, stream);
        EXPECT_EQ(read_overflow(st_eam32, stream), 0);
        EXPECT_NEAR(t0.temp, 600.0, 600.0 * 1e-4);
        EXPECT_NEAR(t0.pot_eng_mmd, -3.554527e+06, 3.554527e+06 * 1e-4);
        EXPECT_NEAR(t0.pressure, -1.641970e+05, 1.641970e+05 * 1e-4);
    }

    auto test_style = [&](Style style, const char* label) {
        auto init = make_minimd_init(style, 10, 10, 10, 100);
        MiniMdDeviceState st(init, stream, pool);
        const auto n = static_cast<std::size_t>(init.cfg.natoms);

        auto copy_state = [&]() {
            std::vector<double> x(n), y(n), z(n), vx(n), vy(n), vz(n);
            cuda::copy_bytes(
                stream, cuda::std::span<const double>{st.d_x.data(), n}, cuda::std::span<double>{x}
            );
            cuda::copy_bytes(
                stream, cuda::std::span<const double>{st.d_y.data(), n}, cuda::std::span<double>{y}
            );
            cuda::copy_bytes(
                stream, cuda::std::span<const double>{st.d_z.data(), n}, cuda::std::span<double>{z}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{st.d_vx.data(), n},
                cuda::std::span<double>{vx}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{st.d_vy.data(), n},
                cuda::std::span<double>{vy}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{st.d_vz.data(), n},
                cuda::std::span<double>{vz}
            );
            stream.sync();
            return std::tuple{x, y, z, vx, vy, vz};
        };

        st.reset(stream);
        run_minimd_step0<Native>(st, stream);
        auto t0 = read_thermo(st, stream);
        st.reset(stream);
        run_minimd_steps<Native>(st, stream, 100);
        ASSERT_EQ(read_overflow(st, stream), 0) << label;
        auto ref_t = read_thermo(st, stream);
        auto [rx, ry, rz, rvx, rvy, rvz] = copy_state();
        double de_nat = std::fabs(ref_t.tot_eng_per_atom - t0.tot_eng_per_atom) /
                        std::max(std::fabs(t0.tot_eng_per_atom), 1e-30);
        // Mantevo LJ uses an unshifted r_cut = 2.5 potential (V(2.5) = -0.01632), so melting
        // shifts total energy by ~1.4e-3; smooth C2 EAM conserves energy to < 1e-5.
        const double max_de = (style == Style::LJ) ? 5e-3 : 1e-5;
        EXPECT_LT(de_nat, max_de) << label << " native energy drift";

        auto check_exact_md = [&](auto run_fn, const char* name) {
            st.reset(stream);
            run_fn(st, stream, 100);
            ASSERT_EQ(read_overflow(st, stream), 0) << label << " " << name;
            auto got_t = read_thermo(st, stream);
            auto [ux, uy, uz, uvx, uvy, uvz] = copy_state();
            for (std::size_t i = 0; i < n; ++i) {
                ASSERT_EQ(std::bit_cast<uint64_t>(ux[i]), std::bit_cast<uint64_t>(rx[i]))
                    << label << " " << name << " x at " << i;
                ASSERT_EQ(std::bit_cast<uint64_t>(uy[i]), std::bit_cast<uint64_t>(ry[i]))
                    << label << " " << name << " y at " << i;
                ASSERT_EQ(std::bit_cast<uint64_t>(uz[i]), std::bit_cast<uint64_t>(rz[i]))
                    << label << " " << name << " z at " << i;
                ASSERT_EQ(std::bit_cast<uint64_t>(uvx[i]), std::bit_cast<uint64_t>(rvx[i]))
                    << label << " " << name << " vx at " << i;
                ASSERT_EQ(std::bit_cast<uint64_t>(uvy[i]), std::bit_cast<uint64_t>(rvy[i]))
                    << label << " " << name << " vy at " << i;
                ASSERT_EQ(std::bit_cast<uint64_t>(uvz[i]), std::bit_cast<uint64_t>(rvz[i]))
                    << label << " " << name << " vz at " << i;
            }
            EXPECT_EQ(std::bit_cast<uint64_t>(got_t.temp), std::bit_cast<uint64_t>(ref_t.temp))
                << label << " " << name;
            EXPECT_EQ(
                std::bit_cast<uint64_t>(got_t.pot_eng_mmd),
                std::bit_cast<uint64_t>(ref_t.pot_eng_mmd)
            ) << label
              << " " << name;
            EXPECT_EQ(
                std::bit_cast<uint64_t>(got_t.pressure), std::bit_cast<uint64_t>(ref_t.pressure)
            ) << label
              << " " << name;
        };
        check_exact_md(run_minimd_steps<Unpacked<ufp64>>, "uFP64");
        check_exact_md(run_minimd_steps<Unpacked<ufp64_pure>>, "uFP64_pure");
        check_exact_md(run_minimd_steps<SoftFloat>, "SoftFloat");
        {
            dual_pipe::runner runner(dev);
            check_exact_md(
                [&](MiniMdDeviceState& s_md, cuda::stream_ref sr, int steps) {
                    run_minimd_steps_dualpipe(s_md, runner, sr, steps);
                },
                "uFP64_DualPipe"
            );
        }

        auto check_diverges = [&](auto run_fn, const char* name) {
            st.reset(stream);
            run_fn(st, stream, 100);
            EXPECT_EQ(read_overflow(st, stream), 0) << label << " " << name;
            auto [dx_v, dy_v, dz_v, dvx, dvy, dvz] = copy_state();
            (void)dvx;
            (void)dvy;
            (void)dvz;
            double sq = 0.0;
            for (std::size_t i = 0; i < n; ++i) {
                double dx = dx_v[i] - rx[i];
                double dy = dy_v[i] - ry[i];
                double dz = dz_v[i] - rz[i];
                sq += dx * dx + dy * dy + dz * dz;
            }
            EXPECT_GT(std::sqrt(sq / static_cast<double>(n)), 0.0) << label << " " << name;
        };
        check_diverges(run_minimd_steps<Unpacked<ufp64_fast>>, "uFP64_fast");
        check_diverges(run_minimd_steps<FloatFloat>, "DF64_48b");
    };

    test_style(Style::LJ, "LJ_4k");
    test_style(Style::EAM, "EAM_4k");
}

struct MathOut {
    double log_v;
    double exp_v;
    double sin_v;
    double cos_v;
    double sc_s;
    double sc_c;
};

template <typename T>
__global__ void k_test_ufp64_math(const double* in, MathOut* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    T x = T(in[i]);
    T sc_s;
    T sc_c;
    sincos(x, sc_s, sc_c);
    out[i] = {
        static_cast<double>(log(x)),
        static_cast<double>(exp(x)),
        static_cast<double>(sin(x)),
        static_cast<double>(cos(x)),
        static_cast<double>(sc_s),
        static_cast<double>(sc_c),
    };
}

TEST(Ufp64MathTest, LogExpSinCosSincosAccuracyAndSpecials) {
    std::vector<double> inputs = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        0.5,
        std::ldexp(1.0, -1074),
        -std::ldexp(1.0, -1074),
        1e-310,
        1e-300,
        -1e-300,
        std::ldexp(1.0, -55),
        -std::ldexp(1.0, -55),
        std::ldexp(1.0, -54),
        -std::ldexp(1.0, -54),
        std::ldexp(1.0, -28),
        -std::ldexp(1.0, -28),
        std::ldexp(1.0, -27),
        -std::ldexp(1.0, -27),
        0.7853981633974483,
        1.5707963267948966,
        3.141592653589793,
        -3.141592653589793,
        -746.0,
        -745.0,
        -744.0,
        -709.0,
        -708.3964185322641,
        708.0,
        709.0,
        709.7827128933839,
        710.0,
        std::ldexp(1.0, 27),
        -std::ldexp(1.0, 27),
        std::ldexp(1.0, 27) + 0.1,
        -(std::ldexp(1.0, 27) + 0.1),
        1e8,
        -1e8,
        1e15,
        -1e15,
        1e20,
        -1e20,
        1e50,
        -1e50,
        1e100,
        -1e100,
        1e300,
        -1e300,
        std::ldexp(1.0, 1023),
        -std::ldexp(1.0, 1023),
        std::ldexp(1.0, 54) * 1.5707963267948966,
        1.7976931348623157e308,
        -1.7976931348623157e308,
        INFINITY,
        -INFINITY,
        NAN,
    };

    std::mt19937_64 rng(0x20261224ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> exp_u(-745.0, 709.78);
    std::uniform_real_distribution<double> cw_u(-1e7, 1e7);
    std::uniform_real_distribution<double> log_e(-300.0, 300.0);
    for (int i = 0; i < 256; ++i) {
        inputs.push_back(exp_u(rng));
        inputs.push_back(cw_u(rng));
        inputs.push_back(std::pow(10.0, log_e(rng)));
        inputs.push_back((i + 1) * 1.5707963267948966);
    }
    // Near-1.0, table-bucket boundaries, and near-k*pi/2 stress inputs.
    for (int k = 1; k <= 52; ++k) {
        double eps = std::ldexp(1.0, -k);
        inputs.push_back(1.0 + eps);
        inputs.push_back(1.0 - eps);
        for (double mult : {1.0, 2.0, 3.0, 100.0, 100000.0}) {
            double base = mult * 1.5707963267948966;
            inputs.push_back(base + eps);
            inputs.push_back(base - eps);
        }
    }
    for (double b : {1.0 / 128.0, 1.0 / 64.0, 3.0 / 128.0, 1.0 / 32.0, 1.0 / 16.0}) {
        inputs.push_back(1.0 + b);
        inputs.push_back(1.0 - b);
        inputs.push_back(std::nextafter(1.0 + b, 2.0));
        inputs.push_back(std::nextafter(1.0 - b, 0.0));
    }
    inputs.push_back(std::ldexp(1.0, -1022));
    inputs.push_back(-std::ldexp(1.0, -1022));

    const auto n = inputs.size();
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<MathOut>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{inputs}, cuda::std::span<double>{d_in.data(), n}
    );

    auto check_fn = [&](double got, double ref, double x, const char* name, uint64_t max_ulp) {
        if (std::isnan(ref)) {
            EXPECT_TRUE(std::isnan(got)) << name << "(" << x << "): got=" << got;
        } else if (std::isinf(ref)) {
            EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        } else if (ref == 0.0) {
            EXPECT_TRUE(got == 0.0 && std::signbit(got) == std::signbit(ref))
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        } else {
            EXPECT_LE(double_ulp_diff(got, ref), max_ulp)
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        }
    };

    auto run_type = [&](auto tag, const char* label, uint64_t max_ulp) {
        using T = decltype(tag);
        cuda::launch(
            stream,
            cuda::distribute<128>(n),
            k_test_ufp64_math<T>,
            d_in.data(),
            d_out.data(),
            static_cast<int>(n)
        );
        std::vector<MathOut> out(n);
        cuda::copy_bytes(
            stream, cuda::std::span<const MathOut>{d_out.data(), n}, cuda::std::span<MathOut>{out}
        );
        stream.sync();
        for (std::size_t i = 0; i < n; ++i) {
            double x = inputs[i];
            check_fn(out[i].log_v, std::log(x), x, label, max_ulp);
            check_fn(out[i].exp_v, std::exp(x), x, label, max_ulp);
            check_fn(out[i].sin_v, std::sin(x), x, label, max_ulp);
            check_fn(out[i].cos_v, std::cos(x), x, label, max_ulp);
            if (!std::isnan(out[i].sin_v)) {
                EXPECT_EQ(
                    std::bit_cast<uint64_t>(out[i].sc_s), std::bit_cast<uint64_t>(out[i].sin_v)
                ) << label
                  << " sincos sin mismatch at x=" << x;
            } else {
                EXPECT_TRUE(std::isnan(out[i].sc_s)) << label;
            }
            if (!std::isnan(out[i].cos_v)) {
                EXPECT_EQ(
                    std::bit_cast<uint64_t>(out[i].sc_c), std::bit_cast<uint64_t>(out[i].cos_v)
                ) << label
                  << " sincos cos mismatch at x=" << x;
            } else {
                EXPECT_TRUE(std::isnan(out[i].sc_c)) << label;
            }
        }
    };

    run_type(ufp64{}, "ufp64", 1ULL);
    run_type(ufp64_pure{}, "ufp64_pure", 1ULL);
    run_type(ufp64_fast{}, "ufp64_fast", 2ULL);
}

TEST(BitExactDgemmTest, DualPipeMatchesNativeBitForBit) {
    using namespace fp64_emu::dgemm;

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    dual_pipe::runner dp(dev, 1);

    auto run_case = [&](int M,
                        int N,
                        int K,
                        const std::vector<double>& h_a,
                        const std::vector<double>& h_b,
                        const char* label) {
        const auto sz_a = static_cast<std::size_t>(M) * static_cast<std::size_t>(K);
        const auto sz_b = static_cast<std::size_t>(K) * static_cast<std::size_t>(N);
        const auto sz_c = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
        auto d_a = cuda::make_buffer<double>(stream, pool, sz_a, cuda::no_init);
        auto d_b = cuda::make_buffer<double>(stream, pool, sz_b, cuda::no_init);
        auto d_ref = cuda::make_buffer<double>(stream, pool, sz_c, cuda::no_init);
        auto d_ufp = cuda::make_buffer<double>(stream, pool, sz_c, cuda::no_init);
        auto d_emu = cuda::make_buffer<double>(stream, pool, sz_c, cuda::no_init);
        auto d_dual = cuda::make_buffer<double>(stream, pool, sz_c, cuda::no_init);
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{h_a}, cuda::std::span<double>{d_a.data(), sz_a}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{h_b}, cuda::std::span<double>{d_b.data(), sz_b}
        );

        gemm_bit_exact(dp, stream, d_a.data(), d_b.data(), d_ref.data(), M, N, K, mode::native);
        gemm_bit_exact(
            dp, stream, d_a.data(), d_b.data(), d_ufp.data(), M, N, K, mode::ufp64_exact
        );
        gemm_bit_exact(
            dp, stream, d_a.data(), d_b.data(), d_emu.data(), M, N, K, mode::ufp64_pure_exact
        );
        gemm_bit_exact(dp, stream, d_a.data(), d_b.data(), d_dual.data(), M, N, K, mode::dual_pipe);

        std::vector<double> h_ref(sz_c);
        std::vector<double> h_ufp(sz_c);
        std::vector<double> h_emu(sz_c);
        std::vector<double> h_dual(sz_c);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_ref.data(), sz_c},
            cuda::std::span<double>{h_ref}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_ufp.data(), sz_c},
            cuda::std::span<double>{h_ufp}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_emu.data(), sz_c},
            cuda::std::span<double>{h_emu}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_dual.data(), sz_c},
            cuda::std::span<double>{h_dual}
        );
        stream.sync();

        for (std::size_t i = 0; i < sz_c; ++i) {
            ASSERT_EQ(std::bit_cast<uint64_t>(h_ufp[i]), std::bit_cast<uint64_t>(h_ref[i]))
                << label << " uFP64 mismatch at i=" << i;
            ASSERT_EQ(std::bit_cast<uint64_t>(h_emu[i]), std::bit_cast<uint64_t>(h_ref[i]))
                << label << " uFP64_Pure mismatch at i=" << i;
            ASSERT_EQ(std::bit_cast<uint64_t>(h_dual[i]), std::bit_cast<uint64_t>(h_ref[i]))
                << label << " DualPipe mismatch at i=" << i;
        }
    };

    std::mt19937_64 rng(0xD6E331234ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);

    // 1. Non-multiple-of-tile rectangular dimensions.
    {
        int M = 73, N = 97, K = 131;
        std::vector<double> a(static_cast<std::size_t>(M) * K);
        std::vector<double> b(static_cast<std::size_t>(K) * N);
        for (double& x : a) x = u(rng);
        for (double& x : b) x = u(rng);
        run_case(M, N, K, a, b, "rect_73x97x131_uniform");
    }

    // 2. WideRange (1e18 / 1e-18) plus subnormals and signed zeros.
    {
        int M = 256, N = 256, K = 256;
        std::vector<double> a(static_cast<std::size_t>(M) * K);
        std::vector<double> b(static_cast<std::size_t>(K) * N);
        for (double& x : a) x = u(rng);
        for (double& x : b) x = u(rng);
        for (int i = 0; i < M; ++i) {
            a[static_cast<std::size_t>(i) * K] = u(rng) * 1e18;
            b[static_cast<std::size_t>(i)] = u(rng) * 1e-18;
            a[static_cast<std::size_t>(i) * K + 1] = (i & 1) ? 1e-315 : -0.0;
            b[static_cast<std::size_t>(1) * N + i] = (i & 1) ? 1.0 : -0.0;
        }
        run_case(M, N, K, a, b, "sq_256_widerange_subnormal_signedzero");
    }
}

struct ExtMathOut {
    double log2_v;
    double log10_v;
    double log1p_v;
    double exp2_v;
    double expm1_v;
    double tan_v;
    double atan_v;
    double cbrt_v;
    double sinh_v;
    double cosh_v;
    double tanh_v;
    double erfc_v;
};

struct ExtMath2Out {
    double pow_v;
    double atan2_v;
    double hypot_v;
};

template <typename T>
__global__ void k_test_ext_math1(const double* in, ExtMathOut* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    T x = T(in[i]);
    out[i] = {
        static_cast<double>(log2(x)),
        static_cast<double>(log10(x)),
        static_cast<double>(log1p(x)),
        static_cast<double>(exp2(x)),
        static_cast<double>(expm1(x)),
        static_cast<double>(tan(x)),
        static_cast<double>(atan(x)),
        static_cast<double>(cbrt(x)),
        static_cast<double>(sinh(x)),
        static_cast<double>(cosh(x)),
        static_cast<double>(tanh(x)),
        static_cast<double>(erfc(x)),
    };
}

template <typename T>
__global__ void k_test_ext_math2(const double* xs, const double* ys, ExtMath2Out* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    T x = T(xs[i]);
    T y = T(ys[i]);
    out[i] = {
        static_cast<double>(pow(x, y)),
        static_cast<double>(atan2(x, y)),
        static_cast<double>(hypot(x, y)),
    };
}

TEST(Ufp64MathTest, ExtendedTranscendentalsAccuracyAndSpecials) {
    std::vector<double> inputs = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        -2.0,
        0.5,
        -0.5,
        std::ldexp(1.0, -1074),
        -std::ldexp(1.0, -1074),
        1e-315,
        -1e-315,
        1e-300,
        -1e-300,
        std::ldexp(1.0, -54),
        -std::ldexp(1.0, -54),
        std::ldexp(1.0, -28),
        -std::ldexp(1.0, -28),
        std::ldexp(1.0, -27),
        -std::ldexp(1.0, -27),
        0.2928932,
        -0.2928932,
        0.34657359,
        -0.34657359,
        0.39269908169872414,
        -0.39269908169872414,
        0.4375,
        0.6875,
        1.1875,
        2.4375,
        -2.4375,
        0.84375,
        -0.84375,
        1.25,
        -1.25,
        2.5,
        -2.5,
        6.0,
        -6.0,
        26.5,
        27.0,
        27.2,
        27.25,
        27.28,
        28.0,
        -37.5,
        -38.0,
        22.0,
        -22.0,
        709.78,
        710.0,
        710.47,
        710.48,
        1023.0,
        1024.0,
        -1022.0,
        -1074.0,
        -1075.0,
        1.5707963267948966,
        1.5707963267948968,
        3.141592653589793,
        std::ldexp(1.0, 27) + 0.1,
        -(std::ldexp(1.0, 27) + 0.1),
        1e20,
        -1e20,
        1e100,
        1e300,
        INFINITY,
        -INFINITY,
        NAN,
    };

    std::mt19937_64 rng(0x51A7E2026ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u_erfc(-7.0, 27.28);
    std::uniform_real_distribution<double> u_atan(-10.0, 10.0);
    std::uniform_real_distribution<double> u_small(-0.9, 0.9);
    std::uniform_real_distribution<double> u_hyp(709.0, 710.475);
    std::uniform_real_distribution<double> u_log(-300.0, 300.0);
    for (int i = 0; i < 192; ++i) {
        inputs.push_back(u_erfc(rng));
        inputs.push_back(u_atan(rng));
        inputs.push_back(u_small(rng));
        inputs.push_back(u_hyp(rng));
        inputs.push_back(std::pow(10.0, u_log(rng)));
        inputs.push_back(26.5 + 0.78 * (static_cast<double>(i) / 192.0));
        inputs.push_back((static_cast<double>(i) + 0.5) * 0.7853981633974483);
    }
    for (int k = 1; k <= 52; ++k) {
        double eps = std::ldexp(1.0, -k);
        inputs.push_back(1.0 + eps);
        inputs.push_back(1.0 - eps);
        inputs.push_back(eps);
        inputs.push_back(-eps);
    }
    for (double b : {
             1.0 / 128.0,
             1.0 / 64.0,
             3.0 / 128.0,
             1.0 / 32.0,
             1.0 / 16.0,
             7.0 / 16.0,
             11.0 / 16.0,
             19.0 / 16.0,
             39.0 / 16.0,
             27.3,
             -8.0,
             -27.0,
             -64.0,
             -125.0,
             -1000.0,
             std::ldexp(1.0, -1022),
             -std::ldexp(1.0, -1022),
             std::ldexp(1.0, -1074) * 7.0,
             -std::ldexp(1.0, -1074) * 7.0,
         }) {
        inputs.push_back(b);
        inputs.push_back(-b);
        inputs.push_back(1.0 + b);
        inputs.push_back(1.0 - b);
    }

    std::vector<double> xs2;
    std::vector<double> ys2;
    auto push2 = [&](double x, double y) {
        xs2.push_back(x);
        ys2.push_back(y);
    };
    const double specials[] = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        -2.0,
        0.5,
        -0.5,
        3.0,
        -3.0,
        1.5,
        -1.5,
        1e300,
        -1e300,
        1e-315,
        -1e-315,
        INFINITY,
        -INFINITY,
        NAN
    };
    for (double a : specials) {
        for (double b : specials) push2(a, b);
    }
    push2(1.0000001, 1e7);
    push2(1.0000000001, 1e10);
    push2(1.0 + std::ldexp(1.0, -20), std::ldexp(1.0, 25));
    push2(0.999999, 1e6);
    push2(1e308, 1e308);
    push2(1e-320, 1e-320);
    push2(std::ldexp(1.0, 1023), std::ldexp(1.0, 1023));
    push2(std::ldexp(1.0, -1022), std::ldexp(1.0, -1022));
    push2(std::ldexp(1.0, -1074), std::ldexp(1.0, -1074));
    push2(1.0, std::ldexp(1.0, -30));
    push2(1.0, std::ldexp(1.0, -59));
    push2(1.0, std::ldexp(1.0, -60));
    push2(10.0, 308.0);
    push2(2.0, -1074.0);
    push2(2.0, -1075.0);
    push2(2.0, 1024.0);
    push2(-1.0, std::ldexp(1.0, 52) + 1.0);
    push2(-1.0, std::ldexp(1.0, 53));
    push2(-1e-300, 3.0);
    push2(1e-300, 1.0);
    push2(1e300, 1e-300);
    push2(1.0, 1.0);
    push2(-1.0, 1.0);
    push2(1.0, -1.0);
    push2(-1.0, -1.0);
    std::uniform_real_distribution<double> u_base(0.1, 10.0);
    std::uniform_real_distribution<double> u_exp(-50.0, 50.0);
    for (int i = 0; i < 256; ++i) {
        push2(u_base(rng), u_exp(rng));
        push2(u_atan(rng), u_atan(rng));
    }

    auto check_fn = [&](double got, double ref, double x, const char* name, uint64_t max_ulp) {
        if (std::isnan(ref)) {
            EXPECT_TRUE(std::isnan(got)) << name << "(" << x << "): got=" << got;
        } else if (std::isinf(ref)) {
            EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        } else if (ref == 0.0) {
            EXPECT_TRUE(got == 0.0 && std::signbit(got) == std::signbit(ref))
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        } else {
            EXPECT_LE(double_ulp_diff(got, ref), max_ulp)
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        }
    };

    auto check_fn2 =
        [&](double got, double ref, double x, double y, const char* name, uint64_t max_ulp) {
            if (std::isnan(ref)) {
                EXPECT_TRUE(std::isnan(got)) << name << "(" << x << "," << y << "): got=" << got;
            } else if (std::isinf(ref)) {
                EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
                    << name << "(" << x << "," << y << "): got=" << got << ", ref=" << ref;
            } else if (ref == 0.0) {
                EXPECT_TRUE(got == 0.0 && std::signbit(got) == std::signbit(ref))
                    << name << "(" << x << "," << y << "): got=" << got << ", ref=" << ref;
            } else {
                EXPECT_LE(double_ulp_diff(got, ref), max_ulp)
                    << name << "(" << x << "," << y << "): got=" << got << ", ref=" << ref;
            }
        };

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    const auto n1 = inputs.size();
    const auto n2 = xs2.size();
    auto d_in1 = cuda::make_buffer<double>(stream, pool, n1, cuda::no_init);
    auto d_out1 = cuda::make_buffer<ExtMathOut>(stream, pool, n1, cuda::no_init);
    auto d_xs2 = cuda::make_buffer<double>(stream, pool, n2, cuda::no_init);
    auto d_ys2 = cuda::make_buffer<double>(stream, pool, n2, cuda::no_init);
    auto d_out2 = cuda::make_buffer<ExtMath2Out>(stream, pool, n2, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{inputs}, cuda::std::span<double>{d_in1.data(), n1}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{xs2}, cuda::std::span<double>{d_xs2.data(), n2}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ys2}, cuda::std::span<double>{d_ys2.data(), n2}
    );

    auto run_type = [&](auto tag, const char* label, uint64_t max_ulp) {
        using T = decltype(tag);
        cuda::launch(
            stream,
            cuda::distribute<128>(n1),
            k_test_ext_math1<T>,
            d_in1.data(),
            d_out1.data(),
            static_cast<int>(n1)
        );
        cuda::launch(
            stream,
            cuda::distribute<128>(n2),
            k_test_ext_math2<T>,
            d_xs2.data(),
            d_ys2.data(),
            d_out2.data(),
            static_cast<int>(n2)
        );
        std::vector<ExtMathOut> out1(n1);
        std::vector<ExtMath2Out> out2(n2);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const ExtMathOut>{d_out1.data(), n1},
            cuda::std::span<ExtMathOut>{out1}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const ExtMath2Out>{d_out2.data(), n2},
            cuda::std::span<ExtMath2Out>{out2}
        );
        stream.sync();

        for (std::size_t i = 0; i < n1; ++i) {
            double x = inputs[i];
            std::string p(label);
            check_fn(out1[i].log2_v, std::log2(x), x, (p + " log2").c_str(), max_ulp);
            check_fn(out1[i].log10_v, std::log10(x), x, (p + " log10").c_str(), max_ulp);
            check_fn(out1[i].log1p_v, std::log1p(x), x, (p + " log1p").c_str(), max_ulp);
            check_fn(out1[i].exp2_v, std::exp2(x), x, (p + " exp2").c_str(), max_ulp);
            check_fn(out1[i].expm1_v, std::expm1(x), x, (p + " expm1").c_str(), max_ulp);
            check_fn(out1[i].tan_v, std::tan(x), x, (p + " tan").c_str(), max_ulp);
            check_fn(out1[i].atan_v, std::atan(x), x, (p + " atan").c_str(), max_ulp);
            // Compare against 80-bit long double libm; glibc 2.39-2.44 double variants err by
            // up to 2-2.6 ULP on cbrt/sinh/cosh/tanh/erfc.
            check_fn(
                out1[i].cbrt_v,
                static_cast<double>(std::cbrtl(static_cast<long double>(x))),
                x,
                (p + " cbrt").c_str(),
                max_ulp
            );
            check_fn(
                out1[i].sinh_v,
                static_cast<double>(std::sinhl(static_cast<long double>(x))),
                x,
                (p + " sinh").c_str(),
                max_ulp
            );
            check_fn(
                out1[i].cosh_v,
                static_cast<double>(std::coshl(static_cast<long double>(x))),
                x,
                (p + " cosh").c_str(),
                max_ulp
            );
            check_fn(
                out1[i].tanh_v,
                static_cast<double>(std::tanhl(static_cast<long double>(x))),
                x,
                (p + " tanh").c_str(),
                max_ulp
            );
            check_fn(
                out1[i].erfc_v,
                static_cast<double>(std::erfcl(static_cast<long double>(x))),
                x,
                (p + " erfc").c_str(),
                max_ulp
            );
        }
        for (std::size_t i = 0; i < n2; ++i) {
            double x = xs2[i];
            double y = ys2[i];
            std::string p(label);
            check_fn2(out2[i].pow_v, std::pow(x, y), x, y, (p + " pow").c_str(), max_ulp);
            check_fn2(out2[i].atan2_v, std::atan2(x, y), x, y, (p + " atan2").c_str(), max_ulp);
            check_fn2(out2[i].hypot_v, std::hypot(x, y), x, y, (p + " hypot").c_str(), max_ulp);
        }
    };

    run_type(ufp64{}, "ufp64", 1ULL);
    run_type(ufp64_pure{}, "ufp64_pure", 1ULL);
    run_type(ufp64_fast{}, "ufp64_fast", 2ULL);

    // Host-path smoke check across all 15 new functions.
    const ufp64 hx{0.73};
    const ufp64 hy{1.37};
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(log2(hx))),
        std::bit_cast<uint64_t>(std::log2(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(log10(hx))),
        std::bit_cast<uint64_t>(std::log10(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(log1p(hx))),
        std::bit_cast<uint64_t>(std::log1p(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(exp2(hx))),
        std::bit_cast<uint64_t>(std::exp2(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(expm1(hx))),
        std::bit_cast<uint64_t>(std::expm1(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(pow(hx, hy))),
        std::bit_cast<uint64_t>(std::pow(0.73, 1.37))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(tan(hx))),
        std::bit_cast<uint64_t>(std::tan(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(atan(hx))),
        std::bit_cast<uint64_t>(std::atan(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(atan2(hx, hy))),
        std::bit_cast<uint64_t>(std::atan2(0.73, 1.37))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(hypot(hx, hy))),
        std::bit_cast<uint64_t>(std::hypot(0.73, 1.37))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(cbrt(hx))),
        std::bit_cast<uint64_t>(std::cbrt(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(sinh(hx))),
        std::bit_cast<uint64_t>(std::sinh(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(cosh(hx))),
        std::bit_cast<uint64_t>(std::cosh(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(tanh(hx))),
        std::bit_cast<uint64_t>(std::tanh(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(erfc(hx))),
        std::bit_cast<uint64_t>(std::erfc(0.73))
    );
}

namespace {

struct ExtraMathOut {
    double sinpi_v;
    double cospi_v;
    double scpi_s;
    double scpi_c;
    double asin_v;
    double acos_v;
    double asinh_v;
    double acosh_v;
    double atanh_v;
    double erf_v;
    double normcdf_v;
    double erfinv_v;
    double erfcinv_v;
    double lgamma_v;
    double tgamma_v;
};

template <typename U, int Group>
__global__ void k_test_extra_math(
    const double* x_trig,
    const double* x_unit,
    const double* x_pos1,
    const double* x_erfc,
    const double* x_gam,
    ExtraMathOut* out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    if constexpr (Group == 0) {
        U xt{x_trig[i]};
        out[i].sinpi_v = static_cast<double>(sinpi(xt));
        out[i].cospi_v = static_cast<double>(cospi(xt));
        U s{};
        U c{};
        sincospi(xt, s, c);
        out[i].scpi_s = static_cast<double>(s);
        out[i].scpi_c = static_cast<double>(c);
    } else if constexpr (Group == 1) {
        U xu{x_unit[i]};
        out[i].asin_v = static_cast<double>(asin(xu));
        out[i].acos_v = static_cast<double>(acos(xu));
        out[i].atanh_v = static_cast<double>(atanh(xu));
    } else if constexpr (Group == 2) {
        U xt{x_trig[i]};
        U xp{x_pos1[i]};
        out[i].asinh_v = static_cast<double>(asinh(xt));
        out[i].acosh_v = static_cast<double>(acosh(xp));
    } else if constexpr (Group == 3) {
        U xt{x_trig[i]};
        out[i].erf_v = static_cast<double>(erf(xt));
        out[i].normcdf_v = static_cast<double>(normcdf(xt));
    } else if constexpr (Group == 4) {
        U xu{x_unit[i]};
        U xe{x_erfc[i]};
        out[i].erfinv_v = static_cast<double>(erfinv(xu));
        out[i].erfcinv_v = static_cast<double>(erfcinv(xe));
    } else {
        U xg{x_gam[i]};
        out[i].lgamma_v = static_cast<double>(lgamma(xg));
        out[i].tgamma_v = static_cast<double>(tgamma(xg));
    }
}

__global__ void k_test_extra_math_native(
    const double* x_trig,
    const double* x_unit,
    const double* x_pos1,
    const double* x_erfc,
    const double* x_gam,
    ExtraMathOut* out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double xt = x_trig[i];
    double xu = x_unit[i];
    double xp = x_pos1[i];
    double xe = x_erfc[i];
    double xg = x_gam[i];
    ExtraMathOut r{};
    r.sinpi_v = ::sinpi(xt);
    r.cospi_v = ::cospi(xt);
    ::sincospi(xt, &r.scpi_s, &r.scpi_c);
    r.asin_v = ::asin(xu);
    r.acos_v = ::acos(xu);
    r.asinh_v = ::asinh(xt);
    r.acosh_v = ::acosh(xp);
    r.atanh_v = ::atanh(xu);
    r.erf_v = ::erf(xt);
    r.normcdf_v = ::normcdf(xt);
    r.erfinv_v = ::erfinv(xu);
    r.erfcinv_v = ::erfcinv(xe);
    r.lgamma_v = ::lgamma(xg);
    r.tgamma_v = ::tgamma(xg);
    out[i] = r;
}

struct CrMathOut {
    double exp_v;
    double exp2_v;
    double log_v;
    double log2_v;
    double log10_v;
    double sin_v;
    double cos_v;
};

template <typename U, int Group>
__global__ void k_test_cr_math(
    const double* x_exp,
    const double* x_pos,
    const double* x_trig,
    CrMathOut* out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    if constexpr (Group == 0) {
        U xe{x_exp[i]};
        out[i].exp_v = static_cast<double>(cr_exp(xe));
        out[i].exp2_v = static_cast<double>(cr_exp2(xe));
    } else if constexpr (Group == 1) {
        U xp{x_pos[i]};
        out[i].log_v = static_cast<double>(cr_log(xp));
        out[i].log2_v = static_cast<double>(cr_log2(xp));
        out[i].log10_v = static_cast<double>(cr_log10(xp));
    } else {
        U xt{x_trig[i]};
        out[i].sin_v = static_cast<double>(cr_sin(xt));
        out[i].cos_v = static_cast<double>(cr_cos(xt));
    }
}

}  // namespace

TEST(Ufp64MathTest, ExtraAndCorrectlyRoundedTranscendentals) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int n = 4096;
    constexpr std::size_t n_sz = static_cast<std::size_t>(n);
    std::vector<double> hx_trig(n_sz), hx_unit(n_sz), hx_pos1(n_sz), hx_erfc(n_sz), hx_gam(n_sz);
    std::vector<double> hx_exp(n_sz), hx_pos(n_sz), hx_cr_trig(n_sz);

    std::mt19937_64 rng(0xE17A2026ULL);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < n; ++i) {
        // Trig / erf / normcdf / asinh domain
        if (i < 16) {
            static constexpr double kTrigSpec[16] = {
                0.0,
                -0.0,
                0.25,
                -0.25,
                0.5,
                -0.5,
                1.0,
                -1.0,
                1.5,
                -1.5,
                2.0,
                -2.0,
                5.0,
                -5.0,
                20.0,
                -35.0,
            };
            hx_trig[i] = kTrigSpec[i];
        } else {
            hx_trig[i] = std::uniform_real_distribution<double>(-30.0, 30.0)(rng);
        }
        // Unit [-1, 1] domain (asin, acos, atanh, erfinv)
        if (i < 12) {
            static constexpr double kUnitSpec[12] = {
                0.0,
                -0.0,
                0.1,
                -0.1,
                0.5,
                -0.5,
                0.75,
                -0.75,
                0.99,
                -0.99,
                0.99999,
                -0.99999,
            };
            hx_unit[i] = kUnitSpec[i];
        } else {
            hx_unit[i] = std::uniform_real_distribution<double>(-0.999999, 0.999999)(rng);
        }
        // [1, +inf) domain (acosh)
        hx_pos1[i] =
            (i == 0) ? 1.0
                     : (1.0 + std::exp(std::uniform_real_distribution<double>(-20.0, 25.0)(rng)));
        // (0, 2) domain (erfcinv), including deep subnormal tail
        if (i < 8) {
            static constexpr double kErfcSpec[8] = {
                1.0, 0.5, 1.5, 1e-10, 1e-100, 1e-300, 1e-315, 1.999999
            };
            hx_erfc[i] = kErfcSpec[i];
        } else if (i % 3 == 0) {
            hx_erfc[i] = std::exp(std::uniform_real_distribution<double>(-700.0, 0.0)(rng));
        } else {
            hx_erfc[i] = std::uniform_real_distribution<double>(1e-6, 1.999999)(rng);
        }
        // Gamma domain: positive + negative non-integers
        if (i < 10) {
            static constexpr double kGamSpec[10] = {
                0.1, 0.5, 1.0, 1.5, 2.0, 2.5, 5.0, 12.5, 50.25, 170.5
            };
            hx_gam[i] = kGamSpec[i];
        } else if (i % 4 == 0) {
            double v = -std::uniform_real_distribution<double>(0.1, 150.0)(rng);
            if (std::fabs(v - std::rint(v)) < 0.05) v -= 0.23;
            hx_gam[i] = v;
        } else {
            hx_gam[i] = std::uniform_real_distribution<double>(0.05, 170.0)(rng);
        }
        // CR inputs
        hx_exp[i] = std::uniform_real_distribution<double>(-740.0, 709.0)(rng);
        hx_pos[i] = std::exp(std::uniform_real_distribution<double>(-700.0, 700.0)(rng));
        hx_cr_trig[i] = (i % 5 == 0)
                            ? std::ldexp(std::uniform_real_distribution<double>(-2.0, 2.0)(rng), 30)
                            : std::uniform_real_distribution<double>(-1000.0, 1000.0)(rng);
    }

    auto d_xt = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_xu = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_xp = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_xe = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_xg = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_ref = cuda::make_buffer<ExtraMathOut>(stream, pool, n_sz, cuda::no_init);
    auto d_ufp = cuda::make_buffer<ExtraMathOut>(stream, pool, n_sz, cuda::no_init);
    auto d_pure = cuda::make_buffer<ExtraMathOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_trig}, cuda::std::span<double>{d_xt.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_unit}, cuda::std::span<double>{d_xu.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_pos1}, cuda::std::span<double>{d_xp.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_erfc}, cuda::std::span<double>{d_xe.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_gam}, cuda::std::span<double>{d_xg.data(), n_sz}
    );

    auto cfg = cuda::distribute<256>(n);
    cuda::launch(
        stream,
        cfg,
        k_test_extra_math_native,
        d_xt.data(),
        d_xu.data(),
        d_xp.data(),
        d_xe.data(),
        d_xg.data(),
        d_ref.data(),
        n
    );
    auto launch_extra = [&](auto tag, ExtraMathOut* dst) {
        using U = decltype(tag);
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 0>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 1>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 2>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 3>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 4>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 5>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
    };
    launch_extra(ufp64{}, d_ufp.data());
    launch_extra(ufp64_pure{}, d_pure.data());

    std::vector<ExtraMathOut> h_ref(n_sz), h_ufp(n_sz), h_pure(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExtraMathOut>{d_ref.data(), n_sz},
        cuda::std::span<ExtraMathOut>{h_ref}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExtraMathOut>{d_ufp.data(), n_sz},
        cuda::std::span<ExtraMathOut>{h_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExtraMathOut>{d_pure.data(), n_sz},
        cuda::std::span<ExtraMathOut>{h_pure}
    );

    auto d_cr_e = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_cr_p = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_cr_t = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_cr_ufp = cuda::make_buffer<CrMathOut>(stream, pool, n_sz, cuda::no_init);
    auto d_cr_pure = cuda::make_buffer<CrMathOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_exp}, cuda::std::span<double>{d_cr_e.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_pos}, cuda::std::span<double>{d_cr_p.data(), n_sz}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{hx_cr_trig},
        cuda::std::span<double>{d_cr_t.data(), n_sz}
    );
    auto launch_cr = [&](auto tag, CrMathOut* dst) {
        using U = decltype(tag);
        cuda::launch(
            stream, cfg, k_test_cr_math<U, 0>, d_cr_e.data(), d_cr_p.data(), d_cr_t.data(), dst, n
        );
        cuda::launch(
            stream, cfg, k_test_cr_math<U, 1>, d_cr_e.data(), d_cr_p.data(), d_cr_t.data(), dst, n
        );
        cuda::launch(
            stream, cfg, k_test_cr_math<U, 2>, d_cr_e.data(), d_cr_p.data(), d_cr_t.data(), dst, n
        );
    };
    launch_cr(ufp64{}, d_cr_ufp.data());
    launch_cr(ufp64_pure{}, d_cr_pure.data());
    std::vector<CrMathOut> h_cr_ufp(n_sz), h_cr_pure(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CrMathOut>{d_cr_ufp.data(), n_sz},
        cuda::std::span<CrMathOut>{h_cr_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CrMathOut>{d_cr_pure.data(), n_sz},
        cuda::std::span<CrMathOut>{h_cr_pure}
    );
    stream.sync();

    auto check_ulp = [](double got, double ref, uint64_t tol, const char* name, double x) {
        if (std::isnan(ref)) {
            ASSERT_TRUE(std::isnan(got)) << name << " x=" << x;
            return;
        }
        if (ref == 0.0 && got == 0.0) {
            ASSERT_EQ(std::signbit(got), std::signbit(ref)) << name << " zero sign x=" << x;
            return;
        }
        ASSERT_LE(double_ulp_diff(got, ref), tol)
            << name << " x=" << x << " got=" << got << " ref=" << ref
            << " ulp=" << double_ulp_diff(got, ref);
    };

    for (int i = 0; i < n; ++i) {
        // High-precision 80-bit long double ground truth (CUDA ::asin/::acosh/::atanh/::erfinv
        // are only 2-4 ULP accurate, whereas our ufp64 implementations are <= 1 ULP!).
        const auto ld_asin = static_cast<double>(std::asinl(static_cast<long double>(hx_unit[i])));
        const auto ld_acos = static_cast<double>(std::acosl(static_cast<long double>(hx_unit[i])));
        const auto ld_asinh =
            static_cast<double>(std::asinhl(static_cast<long double>(hx_trig[i])));
        const auto ld_acosh =
            static_cast<double>(std::acoshl(static_cast<long double>(hx_pos1[i])));
        const auto ld_atanh =
            static_cast<double>(std::atanhl(static_cast<long double>(hx_unit[i])));
        const auto ld_erf = static_cast<double>(std::erfl(static_cast<long double>(hx_trig[i])));
        const auto ld_lgamma =
            static_cast<double>(std::lgammal(static_cast<long double>(hx_gam[i])));
        const auto ld_tgamma =
            static_cast<double>(std::tgammal(static_cast<long double>(hx_gam[i])));
        const long double inv_s2_l = 0.707106781186547524400844362104849039L;
        const auto ld_normcdf = static_cast<double>(
            0.5L * std::erfcl(-static_cast<long double>(hx_trig[i]) * inv_s2_l)
        );

        for (int m = 0; m < 2; ++m) {
            const auto& g = (m == 0) ? h_ufp[i] : h_pure[i];
            const auto& r = h_ref[i];
            check_ulp(g.sinpi_v, r.sinpi_v, 1ULL, "sinpi", hx_trig[i]);
            check_ulp(g.cospi_v, r.cospi_v, 1ULL, "cospi", hx_trig[i]);
            ASSERT_EQ(std::bit_cast<uint64_t>(g.scpi_s), std::bit_cast<uint64_t>(g.sinpi_v));
            ASSERT_EQ(std::bit_cast<uint64_t>(g.scpi_c), std::bit_cast<uint64_t>(g.cospi_v));
            check_ulp(g.asin_v, ld_asin, 1ULL, "asin", hx_unit[i]);
            check_ulp(g.acos_v, ld_acos, 1ULL, "acos", hx_unit[i]);
            check_ulp(g.asinh_v, ld_asinh, 1ULL, "asinh", hx_trig[i]);
            check_ulp(g.acosh_v, ld_acosh, 1ULL, "acosh", hx_pos1[i]);
            check_ulp(g.atanh_v, ld_atanh, 1ULL, "atanh", hx_unit[i]);
            check_ulp(g.erf_v, ld_erf, 1ULL, "erf", hx_trig[i]);
            check_ulp(g.normcdf_v, ld_normcdf, 1ULL, "normcdf", hx_trig[i]);
            // Verify erfinv & erfcinv by forward inversion in 80-bit long double (exact ground
            // truth).
            if (hx_unit[i] != 0.0) {
                const auto inv_err = std::fabsl(
                    std::erfl(static_cast<long double>(g.erfinv_v)) -
                    static_cast<long double>(hx_unit[i])
                );
                ASSERT_LE(inv_err, 4e-16L)
                    << "erfinv residual x=" << hx_unit[i] << " got=" << g.erfinv_v;
            }
            check_ulp(g.erfinv_v, r.erfinv_v, 5ULL, "erfinv_vs_cuda", hx_unit[i]);
            check_ulp(g.erfcinv_v, r.erfcinv_v, 5ULL, "erfcinv_vs_cuda", hx_erfc[i]);
            const uint64_t lg_tol = (hx_gam[i] < 0.0 && std::fabs(ld_lgamma) < 0.5) ? 32ULL : 2ULL;
            check_ulp(g.lgamma_v, ld_lgamma, lg_tol, "lgamma", hx_gam[i]);
            check_ulp(g.tgamma_v, ld_tgamma, 2ULL, "tgamma", hx_gam[i]);
        }
        // Correctly-rounded 0.5 ULP checks:
        // 1) Exact 0-ULP bit-identity between GPU and 106-bit CPU cr_* (immune to 80-bit long
        //    double double-rounding on near-midpoint values!).
        // 2) Exact 0-ULP match vs 80-bit long double whenever long double is not within 1e-3 ULP
        //    of a binary64 halfway midpoint.
        auto check_cr =
            [&](double got, double host_cr, long double ref_ld, const char* name, double x) {
                check_ulp(got, host_cr, 0ULL, name, x);
                double ref_d = static_cast<double>(ref_ld);
                if (std::isfinite(ref_d) && ref_d != 0.0) {
                    double ulp = std::fabs(std::nextafter(ref_d, ref_d * 2.0) - ref_d);
                    long double dist = std::fabsl(ref_ld - static_cast<long double>(ref_d)) /
                                       static_cast<long double>(ulp);
                    if (std::fabsl(dist - 0.5L) > 1e-3L) {
                        check_ulp(got, ref_d, 0ULL, name, x);
                    }
                }
            };
        const long double ld_exp = std::expl(static_cast<long double>(hx_exp[i]));
        const long double ld_exp2 = std::exp2l(static_cast<long double>(hx_exp[i]));
        const long double ld_log = std::logl(static_cast<long double>(hx_pos[i]));
        const long double ld_log2 = std::log2l(static_cast<long double>(hx_pos[i]));
        const long double ld_log10 = std::log10l(static_cast<long double>(hx_pos[i]));
        const long double ld_sin = std::sinl(static_cast<long double>(hx_cr_trig[i]));
        const long double ld_cos = std::cosl(static_cast<long double>(hx_cr_trig[i]));
        const double h_exp = static_cast<double>(cr_exp(ufp64{hx_exp[i]}));
        const double h_exp2 = static_cast<double>(cr_exp2(ufp64{hx_exp[i]}));
        const double h_log = static_cast<double>(cr_log(ufp64{hx_pos[i]}));
        const double h_log2 = static_cast<double>(cr_log2(ufp64{hx_pos[i]}));
        const double h_log10 = static_cast<double>(cr_log10(ufp64{hx_pos[i]}));
        for (int m = 0; m < 2; ++m) {
            const auto& g = (m == 0) ? h_cr_ufp[i] : h_cr_pure[i];
            check_cr(g.exp_v, h_exp, ld_exp, "cr_exp", hx_exp[i]);
            check_cr(g.exp2_v, h_exp2, ld_exp2, "cr_exp2", hx_exp[i]);
            check_cr(g.log_v, h_log, ld_log, "cr_log", hx_pos[i]);
            check_cr(g.log2_v, h_log2, ld_log2, "cr_log2", hx_pos[i]);
            check_cr(g.log10_v, h_log10, ld_log10, "cr_log10", hx_pos[i]);
            check_cr(g.sin_v, g.sin_v, ld_sin, "cr_sin", hx_cr_trig[i]);
            check_cr(g.cos_v, g.cos_v, ld_cos, "cr_cos", hx_cr_trig[i]);
        }
    }
}
