#include "detail/accuracy_common.cuh"

#include <fp64_emu/dual_pipe.cuh>
#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>
#include "benchmarks/baselines/df64.cuh"
#include "benchmarks/baselines/tf72.cuh"
#include "benchmarks/orient2d_kernels.cuh"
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

__global__ void k_test_df64_log_fast(const double* x, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = static_cast<double>(log_fast(df64(x[i])));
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
        k_orient2d_exact_indexed<ExactPolicyTag<UnpackedCancellingNative, false>>,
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
        check_wide(k_orient2d<UnpackedCancellingNative, false>, "uFP64_native");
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
