#include "../benchmarks/workload_kernels.cuh"
#include "fp64_emu/bfp64.cuh"
#include "fp64_emu/df64.cuh"
#include "fp64_emu/ozaki2_fp64.cuh"
#include "fp64_emu/tc_fp64.cuh"
#include "fp64_emu/tf72.cuh"
#include "fp64_emu/ufp64.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <gtest/gtest.h>

#include <algorithm>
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
    ufp64 ua = ufp64_from_double(a[i]);
    ufp64 ub = ufp64_from_double(b[i]);
    ufp64 uc = ufp64_from_double(c[i]);
    ufp64 uabs = ufp64_from_double(fabs(a[i]));

    out_rt[i] = ufp64_to_double(ua);
    out_add[i] = ufp64_to_double(ufp64_add(ua, ub));
    out_mul[i] = ufp64_to_double(ufp64_mul(ua, ub));
    out_fma[i] = ufp64_to_double(ufp64_fma(ua, ub, uc));
    out_div[i] = ufp64_to_double(ufp64_div(ua, ub));
    out_sqrt[i] = ufp64_to_double(ufp64_sqrt(uabs));
    out_rsqrt[i] = ufp64_to_double(ufp64_rsqrt(uabs));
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
    using Unp = cuda::experimental::fp64emu_unpacked_mid;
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
    df64 da = df64_from_double(a[i]), db = df64_from_double(b[i]), dc = df64_from_double(c[i]);
    out_df_kouya[i] = df64_to_double(df64_fma_kouya2026(da, db, dc));
    out_df_opt[i] = df64_to_double(df64_fma_opt(da, db, dc));

    tf72 ta = tf72_from_double(a[i]), tb = tf72_from_double(b[i]), tc = tf72_from_double(c[i]);
    out_tf_kouya[i] = tf72_to_double(tf72_fma_kouya2026(ta, tb, tc));
    out_tf_anch_mul[i] = tf72_to_double(tf72_mul_anchored(ta, tb));

    int32_t ea = ieee_double_exp(a[i]) + 1;
    int32_t eb = ieee_double_exp(b[i]) + 1;
    int64_t ba58 = double_to_bfp64<58>(a[i], ea);
    int64_t bb58 = double_to_bfp64<58>(b[i], eb);
    out_bfp58_mul[i] = bfp64_to_double<58>(bfp64_mul<58>(ba58, bb58), ea + eb);
    int64_t ba63 = double_to_bfp64<63>(a[i], ea);
    int64_t bb63 = double_to_bfp64<63>(b[i], eb);
    out_bfp63_mul[i] = bfp64_to_double<63>(bfp64_mul<63>(ba63, bb63), ea + eb);
}

// 16-term BFP64 dot product with warp-adaptive fallback to uFP64 on outlier warps.
__global__ void k_test_bfp64_dot16(const double* x, const double* w, double* out, int n_items) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= n_items) return;

    int32_t lane_max = -2000;
    bool special = false;
    for (int k = 0; k < 16; ++k) {
        double v = x[idx * 16 + k];
        if (ieee_double_is_special(v)) special = true;
        int32_t e = ieee_double_exp(v);
        if (e > -1023 && e > lane_max) lane_max = e;
    }
    int32_t e_shared = __reduce_max_sync(0xFFFFFFFFu, lane_max);
    bool bad = special || (lane_max > -1023 && (e_shared - lane_max > 4));
    bool fast_ok = !__any_sync(0xFFFFFFFFu, bad);

    if (fast_ok && e_shared > -1000) {
        int32_t ex = e_shared + 1;
        int32_t ew_max = -2000;
        for (int k = 0; k < 16; ++k) {
            int32_t ew = ieee_double_exp(w[k]);
            if (ew > ew_max) ew_max = ew;
        }
        int32_t ew_shared = ew_max + 1;
        bfp64_split_acc acc;
        acc.clear();
        for (int k = 0; k < 16; ++k) {
            int64_t xi = double_to_bfp64<58>(x[idx * 16 + k], ex);
            int64_t wi = double_to_bfp64<58>(w[k], ew_shared);
            acc.mac(xi, wi);
        }
        out[idx] = bfp64_to_double<58>(acc.finalize<58>(), ex + ew_shared);
    } else if (special) {
        double s = 0.0;
        for (int k = 0; k < 16; ++k) s = fma(x[idx * 16 + k], w[k], s);
        out[idx] = s;
    } else {
        ufp64 acc = {0LL, kUfp64ZeroExp};
        for (int k = 0; k < 16; ++k) {
            acc = ufp64_fma(ufp64_from_double(x[idx * 16 + k]), ufp64_from_double(w[k]), acc);
        }
        out[idx] = ufp64_to_double(acc);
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
        int32_t e = ieee_double_exp(x[my_item * 16 + k]);
        if (e > -1023 && e > lane_max) lane_max = e;
    }
    int32_t ex_shared = __reduce_max_sync(0xFFFFFFFFu, lane_max) + 1;

    int32_t ew_max = -2000;
    for (int k = 0; k < 16; ++k) {
        int32_t ew = ieee_double_exp(w[k]);
        if (ew > -1023 && ew > ew_max) ew_max = ew;
    }
    int32_t ew_shared = ew_max + 1;

    tc_fp64_acc acc;
    acc.clear();

    int t_off = (tid >> 1);
    int word_hi = (tid & 1);

    for (int blk = 0; blk < 16; blk += 4) {
        int64_t w0 = double_to_bfp64<kTcFracBits>(w[blk + 0], ew_shared);
        int64_t w1 = double_to_bfp64<kTcFracBits>(w[blk + 1], ew_shared);
        int64_t w2 = double_to_bfp64<kTcFracBits>(w[blk + 2], ew_shared);
        int64_t w3 = double_to_bfp64<kTcFracBits>(w[blk + 3], ew_shared);
        tc_b_frag b_frag = tc_make_b_frag(w0, w1, w2, w3, lane);

        uint64_t b_r0_t0 = tc_to_bal7(
            double_to_bfp64<kTcFracBits>(x[(base_item + g) * 16 + blk + t_off], ex_shared)
        );
        uint64_t b_r1_t0 = tc_to_bal7(
            double_to_bfp64<kTcFracBits>(x[(base_item + g + 8) * 16 + blk + t_off], ex_shared)
        );
        uint64_t b_r0_t2 = tc_to_bal7(
            double_to_bfp64<kTcFracBits>(x[(base_item + g) * 16 + blk + 2 + t_off], ex_shared)
        );
        uint64_t b_r1_t2 = tc_to_bal7(
            double_to_bfp64<kTcFracBits>(x[(base_item + g + 8) * 16 + blk + 2 + t_off], ex_shared)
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

    int64_t res_lo, res_hi;
    acc.finalize_pair(res_lo, res_hi, lane);
    if (tid == 0) {
        out[base_item + g] = bfp64_to_double<kTcFracBits>(res_lo, ex_shared + ew_shared);
        out[base_item + g + 8] = bfp64_to_double<kTcFracBits>(res_hi, ex_shared + ew_shared);
    }
}

// 64-term Ozaki-II CRT dot product exercising oz2_mod_s8, oz2_mma_s8, fold_premul, and finalize.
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

    oz2_crt_acc acc0, acc1, acc2, acc3;
    auto run_mod = [&]<int P>() {
        int32_t d0 = 0, d1 = 0, d2 = 0, d3 = 0;
        for (int kt = 0; kt < 2; ++kt) {
            auto pack_row = [&](int row, int k_off) -> uint32_t {
                uint32_t res = 0u;
                for (int b = 0; b < 4; ++b) {
                    uint64_t bal = tc_to_bal7(
                        double_to_bfp64<kOzFracBits>(x[(base_item + row) * 64 + k_off + b], ex)
                    );
                    auto r = static_cast<uint8_t>(oz2_mod_s8<P, false>(
                        static_cast<uint32_t>(bal), static_cast<uint32_t>(bal >> 32)
                    ));
                    res |= static_cast<uint32_t>(r) << (8 * b);
                }
                return res;
            };
            auto pack_w = [&](int k_off) -> uint32_t {
                uint32_t res = 0u;
                for (int b = 0; b < 4; ++b) {
                    uint64_t bal = tc_to_bal7(double_to_bfp64<kOzFracBits>(w[k_off + b], ew));
                    auto r = static_cast<uint8_t>(oz2_mod_s8<P, true>(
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
            oz2_mma_s8(d0, d1, d2, d3, a0, a1, a2, a3, b0, b1);
        }
        acc0.fold_premul<P>(d0);
        acc1.fold_premul<P>(d1);
        acc2.fold_premul<P>(d2);
        acc3.fold_premul<P>(d3);
    };

    run_mod.template operator()<0>();
    run_mod.template operator()<1>();
    run_mod.template operator()<2>();
    run_mod.template operator()<3>();
    run_mod.template operator()<4>();
    run_mod.template operator()<5>();
    run_mod.template operator()<6>();
    run_mod.template operator()<7>();
    run_mod.template operator()<8>();
    run_mod.template operator()<9>();
    run_mod.template operator()<10>();
    run_mod.template operator()<11>();
    run_mod.template operator()<12>();
    run_mod.template operator()<13>();
    run_mod.template operator()<14>();

    if (ltid == 0) {
        int32_t exp_scale = ex + ew - 2 * kOzFracBits;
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
        uint64_t bal = tc_to_bal7(v);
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
    expect_ulp_tol(h_add, ref_add, 1, "uFP64 add");
    expect_ulp_tol(h_mul, ref_mul, 1, "uFP64 mul");
    expect_bw_tol(h_fma, ref_fma, ref_fma_scale, 2.001, "uFP64 fma");
    expect_ulp_tol(h_div, ref_div, 2, "uFP64 div");
    expect_ulp_tol(h_sqrt, ref_sqrt, 2, "uFP64 sqrt");
    expect_ulp_tol(h_rsqrt, ref_rsqrt, 2, "uFP64 rsqrt");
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
        k_poly_cccl_fpemu<cuda::experimental::fp64emu_unpacked_mid, true>,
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
        k_poly_cccl_fpemu<cuda::experimental::fp64emu_unpacked_high, false>,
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
    cudaMemsetAsync(d_ref.data(), 0, sizeof(double) * total, stream.get());
    cudaMemsetAsync(d_got.data(), 0, sizeof(double) * total, stream.get());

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

    auto cfg_bfp = cuda::make_config(
        cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 7) / 8, gz_blocks_bfp)),
        cuda::block_dims<256>()
    );
    cuda::launch(
        stream, cfg_bfp, k_stencil27_bfp64_zstream, d_in.data(), d_got.data(), NX, NY, NZ, kEx
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), total}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_rel_tol(extract_interior(h_got), ref_int, 2e-15, 1.0, "stencil27 BFP64");

    auto cfg_dp = cuda::make_config(
        cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 9) / 10, gz_blocks)),
        cuda::block_dims<320>()
    );
    cuda::launch(stream, cfg_dp, k_stencil27_dualpipe, d_in.data(), d_got.data(), NX, NY, NZ, kEx);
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

    cudaMemsetAsync(d_got.data(), 0, sizeof(double) * NB * 3, stream.get());
    auto cfg_bfp = cuda::make_config(
        cuda::grid_dims(dim3((NB + kNBodyBfpThreads - 1) / kNBodyBfpThreads, kNBodyBfpSplitK, 1)),
        cuda::block_dims<kNBodyBfpThreads>()
    );
    cuda::launch(stream, cfg_bfp, k_nbody_bfp64_cubic, d_bodies.data(), d_got.data(), NB);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_got.data(), NB * 3}, cuda::std::span<double>{h_got}
    );
    stream.sync();
    expect_bw_tol(h_got, h_ld_ref, h_abs_force, 64.0, "nbody BFP64_Cubic");

    cudaMemsetAsync(d_got.data(), 0, sizeof(double) * NB * 3, stream.get());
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

    auto cfg_bfp = cuda::make_config(cuda::grid_dims((NF + 1023) / 1024), cuda::block_dims<256>());
    cuda::launch(stream, cfg_bfp, k_fir64_bfp64, d_in.data(), d_got.data(), NF, kEx);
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
}
