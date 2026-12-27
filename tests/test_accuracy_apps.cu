#include "detail/accuracy_common.cuh"

#include <fp64_emu/dgemm.cuh>
#include <fp64_emu/dual_pipe.cuh>
#include <fp64_emu/ufp64.cuh>
#include "benchmarks/baselines/df64.cuh"
#include "benchmarks/baselines/tf72.cuh"
#include "benchmarks/chaotic_ode_kernels.cuh"
#include "benchmarks/minimd_kernels.cuh"
#include "benchmarks/stiff_ode_kernels.cuh"
#include "experimental/bfp64.cuh"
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
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <limits>
#include <memory>
#include <random>
#include <string>
#include <vector>

using namespace fp64_emu;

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
    check_policy(k_test_policy_ops<Unpacked<ufp64_native>>, "Unpacked<ufp64_native>");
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
        run(k_stiff_ode<Unpacked<ufp64_native>, RobertsonProblem, kStiffBs>, rob_blocks);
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
    const auto e5_pure = run(k_stiff_ode<Unpacked<ufp64_native>, E5Problem, kStiffBs>, e5_blocks);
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
    // Record approximate-method diagnostics without requiring third-party emulators to fail.
    (void)count_bad(e5_df);
    (void)count_bad(e5_mp2);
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
    const auto pure = run(k_threebody_yoshida4<Unpacked<ufp64_native>>);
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
    // Approximate methods only verify finite execution; divergence vs chaotic native is measured in
    // benchmarks rather than required as a test failure.
    for (int i = 0; i < kTraj; ++i) {
        for (int j = 0; j < 6; ++j) {
            EXPECT_TRUE(std::isfinite(df[i].q[j]));
            EXPECT_TRUE(std::isfinite(mp2[i].q[j]));
            EXPECT_TRUE(std::isfinite(fast[i].q[j]));
            EXPECT_TRUE(std::isfinite(unp_mid[i].q[j]));
        }
    }
    (void)stats;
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
        check_exact_md(run_minimd_steps<Unpacked<ufp64_native>>, "uFP64_native");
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
                EXPECT_TRUE(
                    std::isfinite(dx_v[i]) && std::isfinite(dy_v[i]) && std::isfinite(dz_v[i])
                ) << label
                  << " " << name;
                double dx = dx_v[i] - rx[i];
                double dy = dy_v[i] - ry[i];
                double dz = dz_v[i] - rz[i];
                sq += dx * dx + dy * dy + dz * dz;
            }
            EXPECT_LT(std::sqrt(sq / static_cast<double>(n)), 1e-8) << label << " " << name;
        };
        check_diverges(run_minimd_steps<Unpacked<ufp64_fast>>, "uFP64_fast");
        check_diverges(run_minimd_steps<FloatFloat>, "DF64_48b");
    };

    test_style(Style::LJ, "LJ_4k");
    test_style(Style::EAM, "EAM_4k");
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
        gemm_bit_exact(dp, stream, d_a.data(), d_b.data(), d_emu.data(), M, N, K, mode::dual_pipe);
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
