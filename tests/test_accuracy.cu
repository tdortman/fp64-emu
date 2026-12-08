#include "../benchmarks/workload_kernels.cuh"
#include "fp64_emu/bfp64.cuh"
#include "fp64_emu/df64.cuh"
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

#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <exception>
#include <random>
#include <vector>

using namespace fp64_emu;

static uint64_t double_ulp_diff(double a, double b) {
    if (std::isnan(a) && std::isnan(b)) return 0;
    if (std::isnan(a) || std::isnan(b)) return UINT64_MAX;
    if (a == b) return 0;
    int64_t ia, ib;
    std::memcpy(&ia, &a, sizeof(ia));
    std::memcpy(&ib, &b, sizeof(ib));
    if (ia < 0) ia = static_cast<int64_t>(0x8000000000000000ULL) - ia;
    if (ib < 0) ib = static_cast<int64_t>(0x8000000000000000ULL) - ib;
    int64_t d = ia - ib;
    return static_cast<uint64_t>(d < 0 ? -d : d);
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

__global__ void k_test_df_tf(
    const double* a,
    const double* b,
    const double* c,
    double* out_df_kouya,
    double* out_df_opt,
    double* out_tf_kouya,
    int n
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    df64 da = df64_from_double(a[i]), db = df64_from_double(b[i]), dc = df64_from_double(c[i]);
    out_df_kouya[i] = df64_to_double(df64_fma_kouya2026(da, db, dc));
    out_df_opt[i] = df64_to_double(df64_fma_opt(da, db, dc));

    tf72 ta = tf72_from_double(a[i]), tb = tf72_from_double(b[i]), tc = tf72_from_double(c[i]);
    out_tf_kouya[i] = tf72_to_double(tf72_fma_kouya2026(ta, tb, tc));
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

struct AccuracyStats {
    uint64_t max_ulp = 0;
    double mean_ulp = 0.0;
    double max_rel = 0.0;
    int failures = 0;
};

static AccuracyStats eval_stats(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    uint64_t ulp_tol,
    const char* label
) {
    AccuracyStats st;
    double sum_ulp = 0.0;
    for (std::size_t i = 0; i < got.size(); ++i) {
        uint64_t u = double_ulp_diff(got[i], ref[i]);
        if (u > st.max_ulp) st.max_ulp = u;
        sum_ulp += static_cast<double>(u);
        double rel =
            (ref[i] != 0.0) ? std::fabs(got[i] - ref[i]) / std::fabs(ref[i]) : std::fabs(got[i]);
        if (rel > st.max_rel) st.max_rel = rel;
        if (u > ulp_tol) st.failures++;
    }
    st.mean_ulp = sum_ulp / static_cast<double>(got.size());
    std::printf(
        "%-32s | max ULP: %6llu | mean ULP: %7.3f | max rel: %.3e | %s\n",
        label,
        static_cast<unsigned long long>(st.max_ulp),
        st.mean_ulp,
        st.max_rel,
        st.failures == 0 ? "PASS" : "FAIL"
    );
    return st;
}

static int eval_rel_tol(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    double rel_tol,
    double abs_floor,
    const char* label
) {
    double max_rel = 0.0, mean_rel = 0.0;
    int fails = 0;
    for (std::size_t i = 0; i < got.size(); ++i) {
        double denom = std::max(std::fabs(ref[i]), abs_floor);
        double rel = std::fabs(got[i] - ref[i]) / denom;
        if (rel > max_rel) max_rel = rel;
        mean_rel += rel;
        if (rel > rel_tol || std::isnan(got[i])) fails++;
    }
    mean_rel /= static_cast<double>(got.size());
    std::printf(
        "%-32s | max rel: %.3e | mean rel: %.3e | %s\n",
        label,
        max_rel,
        mean_rel,
        fails == 0 ? "PASS" : "FAIL"
    );
    return fails;
}

int main() try {
    // 1. Host algebraic identity check for tc_to_bal7.
    {
        int64_t edge_vals[] = {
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
            int64_t recon = 0;
            auto top = static_cast<uint8_t>(bal >> 56);
            if (top != 0) {
                std::fprintf(
                    stderr,
                    "FAIL: tc_to_bal7 top byte nonzero (%u) for %lld\n",
                    top,
                    static_cast<long long>(v)
                );
                return 1;
            }
            for (int p = 0; p < 7; ++p) {
                auto limb = static_cast<int8_t>((bal >> (8 * p)) & 0xFF);
                recon += static_cast<int64_t>(limb) << (8 * p);
            }
            if (recon != v) {
                std::fprintf(
                    stderr,
                    "FAIL: tc_to_bal7(%lld) reconstructed %lld\n",
                    static_cast<long long>(v),
                    static_cast<long long>(recon)
                );
                return 1;
            }
        }
        std::printf("[HOST] tc_to_bal7 balanced-radix-256 identity check: PASS\n\n");
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int N = 65536;
    std::mt19937_64 rng(42);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u_mant(-10.0, 10.0);
    std::uniform_int_distribution<int> u_exp_normal(-15, 15);
    std::uniform_int_distribution<int> u_exp_wide(-200, 200);

    std::vector<double> ha(N), hb(N), hc(N);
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
    }

    auto da = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha.data(), N}, cuda::std::span<double>{da.data(), N}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb.data(), N}, cuda::std::span<double>{db.data(), N}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc.data(), N}, cuda::std::span<double>{dc.data(), N}
    );

    // 2. Measure hardware MUFU.RCP64H / RSQ64H accuracy.
    auto d_rcp = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    auto d_rsq = cuda::make_buffer<double>(stream, pool, N, cuda::no_init);
    cuda::launch(
        stream, cuda::distribute<256>(N), k_test_mufu, da.data(), d_rcp.data(), d_rsq.data(), N
    );
    std::vector<double> h_rcp(N), h_rsq(N);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_rcp.data(), N},
        cuda::std::span<double>{h_rcp.data(), N}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_rsq.data(), N},
        cuda::std::span<double>{h_rsq.data(), N}
    );
    stream.sync();

    double max_rcp_err = 0.0, max_rsq_err = 0.0;
    for (int i = 0; i < N; ++i) {
        double ref_r = 1.0 / ha[i];
        double ref_q = 1.0 / std::sqrt(std::fabs(ha[i]));
        max_rcp_err = std::max(max_rcp_err, std::fabs(h_rcp[i] - ref_r) / std::fabs(ref_r));
        max_rsq_err = std::max(max_rsq_err, std::fabs(h_rsq[i] - ref_q) / std::fabs(ref_q));
    }
    std::printf(
        "[MUFU sm_120] RCP64H max rel err = %.3e (%.1f bits) | RSQ64H max rel err = %.3e (%.1f "
        "bits)\n\n",
        max_rcp_err,
        -std::log2(max_rcp_err),
        max_rsq_err,
        -std::log2(max_rsq_err)
    );

    // 3. uFP64 scalar op accuracy across all 65,536 inputs (including 10^+-60 exponents).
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
        stream,
        cuda::std::span<const double>{d_rt.data(), N},
        cuda::std::span<double>{h_rt.data(), N}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_add.data(), N},
        cuda::std::span<double>{h_add.data(), N}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_mul.data(), N},
        cuda::std::span<double>{h_mul.data(), N}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_fma.data(), N},
        cuda::std::span<double>{h_fma.data(), N}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_div.data(), N},
        cuda::std::span<double>{h_div.data(), N}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_sqrt.data(), N},
        cuda::std::span<double>{h_sqrt.data(), N}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_rsqrt.data(), N},
        cuda::std::span<double>{h_rsqrt.data(), N}
    );
    stream.sync();

    std::vector<double> ref_add(N), ref_mul(N), ref_fma(N), ref_div(N), ref_sqrt(N), ref_rsqrt(N);
    for (int i = 0; i < N; ++i) {
        ref_add[i] = ha[i] + hb[i];
        ref_mul[i] = ha[i] * hb[i];
        ref_fma[i] = std::fma(ha[i], hb[i], hc[i]);
        ref_div[i] = ha[i] / hb[i];
        ref_sqrt[i] = std::sqrt(std::fabs(ha[i]));
        ref_rsqrt[i] =
            static_cast<double>(1.0L / std::sqrt(static_cast<long double>(std::fabs(ha[i]))));
    }

    int total_fail = 0;
    total_fail += eval_stats(h_rt, ha, 0, "uFP64 round-trip (all exp)").failures;
    total_fail += eval_stats(h_add, ref_add, 1, "uFP64 add (incl. 10^+-60)").failures;
    total_fail += eval_stats(h_mul, ref_mul, 1, "uFP64 mul (incl. 10^+-60)").failures;
    {
        double max_bw = 0.0, mean_bw = 0.0;
        double eps64 = std::ldexp(1.0, -53);
        int fails = 0;
        for (int i = 0; i < N; ++i) {
            double scale = std::fabs(ha[i] * hb[i]) + std::fabs(hc[i]);
            double bw = (scale > 0.0) ? (std::fabs(h_fma[i] - ref_fma[i]) / scale) / eps64 : 0.0;
            if (bw > max_bw) max_bw = bw;
            mean_bw += bw;
            if (bw > 2.001) fails++;
        }
        mean_bw /= N;
        std::printf(
            "%-32s | max bw: %6.3f eps64 | mean bw: %6.3f eps64 | %s\n",
            "uFP64 fma (incl. 10^+-60)",
            max_bw,
            mean_bw,
            fails == 0 ? "PASS" : "FAIL"
        );
        total_fail += fails;
    }
    total_fail += eval_stats(h_div, ref_div, 2, "uFP64 div (MUFU+1Cubic)").failures;
    total_fail += eval_stats(h_sqrt, ref_sqrt, 2, "uFP64 sqrt (MUFU+1Cubic)").failures;
    total_fail += eval_stats(h_rsqrt, ref_rsqrt, 2, "uFP64 rsqrt (MUFU+1Cubic)").failures;

    // 4. DF64 (48-bit informational) and TF72 (72-bit) baselines on FP32-range exponents.
    constexpr int NH = N / 2;
    auto d_dfk = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto d_dfo = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
    auto d_tfk = cuda::make_buffer<double>(stream, pool, NH, cuda::no_init);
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
        NH
    );
    std::vector<double> h_dfk(NH), h_dfo(NH), h_tfk(NH);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_dfk.data(), NH},
        cuda::std::span<double>{h_dfk.data(), NH}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_dfo.data(), NH},
        cuda::std::span<double>{h_dfo.data(), NH}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_tfk.data(), NH},
        cuda::std::span<double>{h_tfk.data(), NH}
    );
    stream.sync();

    std::vector<double> ref_fma_h(ref_fma.begin(), ref_fma.begin() + NH);
    eval_stats(h_dfk, ref_fma_h, 256, "DF64 Kouya2026 (48b info)");
    eval_stats(h_dfo, ref_fma_h, 256, "DF64-Opt FMA (48b info)");
    total_fail += eval_stats(h_tfk, ref_fma_h, 2, "TF72 Kouya2026 (72b)").failures;

    // 5. BFP64 (+10^+-100 outlier warp fallback) and TC-FP64 16-term dot products.
    constexpr int N_ITEMS = 4096;
    std::vector<double> hx16(N_ITEMS * 16), hw16(16), ref_dot(N_ITEMS), ref_abs_dot(N_ITEMS);
    std::uniform_real_distribution<double> u_unit(-1.5, 1.5);
    for (int k = 0; k < 16; ++k) hw16[k] = u_unit(rng) * 0.25;
    for (int i = 0; i < N_ITEMS; ++i) {
        double scale = (i >= 96 && i < 128) ? ((i % 2 == 0) ? 1e100 : 1e-100) : 1.0;
        long double s = 0.0L, sa = 0.0L;
        for (int k = 0; k < 16; ++k) {
            double v = u_unit(rng) * scale;
            hx16[i * 16 + k] = v;
            long double p = static_cast<long double>(v) * static_cast<long double>(hw16[k]);
            s += p;
            sa += std::fabsl(p);
        }
        ref_dot[i] = static_cast<double>(s);
        ref_abs_dot[i] = static_cast<double>(sa);
    }

    auto eval_dot_bw = [&](const std::vector<double>& got,
                           const std::vector<double>& ref,
                           const std::vector<double>& abs_sum,
                           const char* label,
                           double max_eps_tol) {
        double max_bw = 0.0, mean_bw = 0.0;
        double eps64 = std::ldexp(1.0, -53);
        int fails = 0;
        for (std::size_t i = 0; i < got.size(); ++i) {
            double bw = (std::fabs(got[i] - ref[i]) / abs_sum[i]) / eps64;
            if (bw > max_bw) max_bw = bw;
            mean_bw += bw;
            if (bw > max_eps_tol) fails++;
        }
        mean_bw /= static_cast<double>(got.size());
        std::printf(
            "%-32s | max bw: %6.3f eps64 | mean bw: %6.3f eps64 | %s\n",
            label,
            max_bw,
            mean_bw,
            fails == 0 ? "PASS" : "FAIL"
        );
        return fails;
    };

    auto dx16 = cuda::make_buffer<double>(stream, pool, N_ITEMS * 16, cuda::no_init);
    auto dw16 = cuda::make_buffer<double>(stream, pool, 16, cuda::no_init);
    auto d_bfp_out = cuda::make_buffer<double>(stream, pool, N_ITEMS, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{hx16.data(), hx16.size()},
        cuda::std::span<double>{dx16.data(), dx16.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{hw16.data(), hw16.size()},
        cuda::std::span<double>{dw16.data(), dw16.size()}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(N_ITEMS),
        k_test_bfp64_dot16,
        dx16.data(),
        dw16.data(),
        d_bfp_out.data(),
        N_ITEMS
    );
    std::vector<double> h_bfp_out(N_ITEMS);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_bfp_out.data(), N_ITEMS},
        cuda::std::span<double>{h_bfp_out.data(), N_ITEMS}
    );
    stream.sync();
    total_fail +=
        eval_dot_bw(h_bfp_out, ref_dot, ref_abs_dot, "BFP64 16-term dot (+outliers)", 2.0);

    constexpr int TC_ITEMS = 3968;
    constexpr int TC_WARPS = TC_ITEMS / 16;
    auto d_tc_out = cuda::make_buffer<double>(stream, pool, TC_ITEMS, cuda::no_init);
    cuda::launch(
        stream,
        cuda::distribute<256>(TC_WARPS * 32),
        k_test_tc_fp64_dot16,
        dx16.data() + 128 * 16,
        dw16.data(),
        d_tc_out.data(),
        TC_WARPS
    );
    std::vector<double> h_tc_out(TC_ITEMS);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_tc_out.data(), TC_ITEMS},
        cuda::std::span<double>{h_tc_out.data(), TC_ITEMS}
    );
    stream.sync();
    std::vector<double> ref_dot_tc(ref_dot.begin() + 128, ref_dot.begin() + 128 + TC_ITEMS);
    std::vector<double> ref_abs_tc(ref_abs_dot.begin() + 128, ref_abs_dot.begin() + 128 + TC_ITEMS);
    total_fail +=
        eval_dot_bw(h_tc_out, ref_dot_tc, ref_abs_tc, "TC-FP64 (MMA.S8) 16-term dot", 2.0);

    // 6. End-to-end verification of all 4 benchmarked workload suites against Native_FP64.
    std::printf("\n--- End-to-End Workload Verification vs Native_FP64 ---\n");
    using namespace fp64_emu::workloads;

    // 6a. Poly15 (degree-15 polynomial, 32 iterations)
    {
        constexpr int NP = 8192;
        init_poly_constants(stream);
        std::uniform_real_distribution<double> dist(-0.5, 0.5);
        std::vector<double> h_in(NP);
        for (int i = 0; i < NP; ++i) h_in[i] = dist(rng);
        auto d_in = cuda::make_buffer<double>(stream, pool, NP, cuda::no_init);
        auto d_ref = cuda::make_buffer<double>(stream, pool, NP, cuda::no_init);
        auto d_got = cuda::make_buffer<double>(stream, pool, NP, cuda::no_init);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_in.data(), NP},
            cuda::std::span<double>{d_in.data(), NP}
        );

        cuda::launch(
            stream, cuda::distribute<256>(NP), k_poly_native, d_in.data(), d_ref.data(), NP
        );
        std::vector<double> h_ref(NP), h_got(NP);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_ref.data(), NP},
            cuda::std::span<double>{h_ref.data(), NP}
        );

        cuda::launch(
            stream,
            cuda::distribute<256>((NP + 1) / 2),
            k_poly_bfp64_ps,
            d_in.data(),
            d_got.data(),
            NP
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), NP},
            cuda::std::span<double>{h_got.data(), NP}
        );
        stream.sync();
        total_fail += eval_rel_tol(h_got, h_ref, 5e-15, 1.0, "Workload poly15 BFP64_PS");

        auto cfg_dp = cuda::make_config(
            cuda::grid_dims((NP + kPolyDualBlockItems - 1) / kPolyDualBlockItems),
            cuda::block_dims<416>()
        );
        cuda::launch(stream, cfg_dp, k_poly_bfp64_dualpipe, d_in.data(), d_got.data(), NP);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), NP},
            cuda::std::span<double>{h_got.data(), NP}
        );
        stream.sync();
        total_fail += eval_rel_tol(h_got, h_ref, 5e-15, 1.0, "Workload poly15 BFP64_DualPipe");

        cuda::launch(
            stream, cuda::distribute<256>(NP), k_poly_tc_fp64_32lane, d_in.data(), d_got.data(), NP
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), NP},
            cuda::std::span<double>{h_got.data(), NP}
        );
        stream.sync();
        total_fail += eval_rel_tol(h_got, h_ref, 2e-14, 1.0, "Workload poly15 TC_FP64_32lane");
    }

    // 6b. Stencil27 (2.5D Z-streaming 27-point 3D stencil on 66^3 grid)
    {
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
            stream,
            cuda::std::span<const double>{h_in.data(), total},
            cuda::std::span<double>{d_in.data(), total}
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
            stream,
            cuda::std::span<const double>{d_ref.data(), total},
            cuda::std::span<double>{h_ref.data(), total}
        );

        auto extract_interior = [&](const std::vector<double>& v) {
            std::vector<double> out;
            out.reserve(static_cast<std::size_t>(NX - 2) * (NY - 2) * (NZ - 2));
            for (int z = 1; z < NZ - 1; ++z)
                for (int y = 1; y < NY - 1; ++y)
                    for (int x = 1; x < NX - 1; ++x) out.push_back(v[(z * NY + y) * NX + x]);
            return out;
        };
        stream.sync();
        auto ref_int = extract_interior(h_ref);

        auto cfg_bfp = cuda::make_config(
            cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 7) / 8, gz_blocks_bfp)),
            cuda::block_dims<256>()
        );
        cuda::launch(
            stream, cfg_bfp, k_stencil27_bfp64_zstream, d_in.data(), d_got.data(), NX, NY, NZ, kEx
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), total},
            cuda::std::span<double>{h_got.data(), total}
        );
        stream.sync();
        total_fail +=
            eval_rel_tol(extract_interior(h_got), ref_int, 2e-15, 1.0, "Workload stencil27 BFP64");

        auto cfg_dp = cuda::make_config(
            cuda::grid_dims(dim3((NX - 2 + 63) / 64, (NY - 2 + 9) / 10, gz_blocks)),
            cuda::block_dims<320>()
        );
        cuda::launch(
            stream, cfg_dp, k_stencil27_dualpipe, d_in.data(), d_got.data(), NX, NY, NZ, kEx
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), total},
            cuda::std::span<double>{h_got.data(), total}
        );
        stream.sync();
        total_fail += eval_rel_tol(
            extract_interior(h_got), ref_int, 2e-15, 1.0, "Workload stencil27 DualPipe"
        );

        auto cfg_tc = cuda::make_config(
            cuda::grid_dims(dim3((NX - 2 + 31) / 32, (NY - 2 + 3) / 4, gz_blocks)),
            cuda::block_dims<128>()
        );
        cuda::launch(
            stream, cfg_tc, k_stencil27_tc_zstream, d_in.data(), d_got.data(), NX, NY, NZ, kEx
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), total},
            cuda::std::span<double>{h_got.data(), total}
        );
        stream.sync();
        total_fail += eval_rel_tol(
            extract_interior(h_got), ref_int, 5e-15, 1.0, "Workload stencil27 TC_FP64"
        );
    }

    // 6c. N-Body (all-pairs gravitational force on 2048 bodies)
    {
        constexpr int NB = 2048;
        std::uniform_real_distribution<double> pos(-5.0, 5.0);
        std::uniform_real_distribution<double> mass(0.5, 2.0);
        std::vector<BodyD> h_bodies(NB);
        for (int i = 0; i < NB; ++i) h_bodies[i] = {pos(rng), pos(rng), pos(rng), mass(rng)};
        auto d_bodies = cuda::make_buffer<BodyD>(stream, pool, NB, cuda::no_init);
        auto d_ref = cuda::make_buffer<double>(stream, pool, NB * 3, cuda::no_init);
        auto d_got = cuda::make_buffer<double>(stream, pool, NB * 3, cuda::no_init);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const BodyD>{h_bodies.data(), NB},
            cuda::std::span<BodyD>{d_bodies.data(), NB}
        );

        cuda::launch(
            stream,
            cuda::distribute<128>(NB),
            k_nbody_native_tiled,
            d_bodies.data(),
            d_ref.data(),
            NB
        );
        std::vector<double> h_ref(NB * 3), h_got(NB * 3), h_abs_force(NB * 3, 0.0);
        std::vector<double> h_ld_ref(NB * 3, 0.0);
        for (int i = 0; i < NB; ++i) {
            long double ax = 0.0L, ay = 0.0L, az = 0.0L;
            long double sax = 0.0L, say = 0.0L, saz = 0.0L;
            for (int k = 0; k < NB; ++k) {
                long double dx = static_cast<long double>(h_bodies[k].x) -
                                 static_cast<long double>(h_bodies[i].x);
                long double dy = static_cast<long double>(h_bodies[k].y) -
                                 static_cast<long double>(h_bodies[i].y);
                long double dz = static_cast<long double>(h_bodies[k].z) -
                                 static_cast<long double>(h_bodies[i].z);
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
            stream,
            cuda::std::span<const double>{d_ref.data(), NB * 3},
            cuda::std::span<double>{h_ref.data(), NB * 3}
        );
        stream.sync();
        eval_dot_bw(h_ref, h_ld_ref, h_abs_force, "Workload nbody Native vs LD", 64.0);

        cudaMemsetAsync(d_got.data(), 0, sizeof(double) * NB * 3, stream.get());
        auto cfg_bfp = cuda::make_config(
            cuda::grid_dims(
                dim3((NB + kNBodyBfpThreads - 1) / kNBodyBfpThreads, kNBodyBfpSplitK, 1)
            ),
            cuda::block_dims<kNBodyBfpThreads>()
        );
        cuda::launch(stream, cfg_bfp, k_nbody_bfp64_cubic, d_bodies.data(), d_got.data(), NB);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), NB * 3},
            cuda::std::span<double>{h_got.data(), NB * 3}
        );
        stream.sync();
        total_fail += eval_dot_bw(h_got, h_ld_ref, h_abs_force, "Workload nbody BFP64_Cubic", 64.0);

        cudaMemsetAsync(d_got.data(), 0, sizeof(double) * NB * 3, stream.get());
        auto cfg_dp = cuda::make_config(
            cuda::grid_dims(
                dim3((NB + kNBodyDualThreads - 1) / kNBodyDualThreads, kNBodyDualSplitK, 1)
            ),
            cuda::block_dims<kNBodyDualThreads>()
        );
        cuda::launch(stream, cfg_dp, k_nbody_dualpipe, d_bodies.data(), d_got.data(), NB);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), NB * 3},
            cuda::std::span<double>{h_got.data(), NB * 3}
        );
        stream.sync();
        total_fail +=
            eval_dot_bw(h_got, h_ld_ref, h_abs_force, "Workload nbody BFP64_DualPipe", 64.0);
    }

    // 6d. FIR64 (64-tap 1D convolution on 16,384 outputs)
    {
        constexpr int NF = 16384;
        init_fir_constants(stream);
        std::vector<double> h_in(NF + 64);
        for (int i = 0; i < NF + 64; ++i)
            h_in[i] = std::sin(static_cast<double>(i) * 0.013) * 0.8 + 0.1;
        auto d_in = cuda::make_buffer<double>(stream, pool, NF + 64, cuda::no_init);
        auto d_ref = cuda::make_buffer<double>(stream, pool, NF, cuda::no_init);
        auto d_got = cuda::make_buffer<double>(stream, pool, NF, cuda::no_init);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_in.data(), NF + 64},
            cuda::std::span<double>{d_in.data(), NF + 64}
        );
        constexpr int32_t kEx = 0;

        cuda::launch(
            stream, cuda::distribute<256>(NF), k_fir64_native, d_in.data(), d_ref.data(), NF
        );
        std::vector<double> h_ref(NF), h_got(NF);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_ref.data(), NF},
            cuda::std::span<double>{h_ref.data(), NF}
        );

        auto cfg_bfp =
            cuda::make_config(cuda::grid_dims((NF + 1023) / 1024), cuda::block_dims<256>());
        cuda::launch(stream, cfg_bfp, k_fir64_bfp64, d_in.data(), d_got.data(), NF, kEx);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), NF},
            cuda::std::span<double>{h_got.data(), NF}
        );
        stream.sync();
        total_fail += eval_rel_tol(h_got, h_ref, 2e-15, 1.0, "Workload fir64 BFP64_58b");

        auto cfg_tc = cuda::make_config(
            cuda::grid_dims((NF + kFirTcBlockOut - 1) / kFirTcBlockOut),
            cuda::block_dims<kFirTcThreads>()
        );
        cuda::launch(stream, cfg_tc, k_fir64_tc_fp64, d_in.data(), d_got.data(), NF, kEx);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), NF},
            cuda::std::span<double>{h_got.data(), NF}
        );
        stream.sync();
        total_fail += eval_rel_tol(h_got, h_ref, 2e-15, 1.0, "Workload fir64 TC_FP64_MMA_S8");

        auto cfg_tp = cuda::make_config(
            cuda::grid_dims((NF + kFirDualBlockOut - 1) / kFirDualBlockOut), cuda::block_dims<512>()
        );
        cuda::launch(stream, cfg_tp, k_fir64_dualpipe, d_in.data(), d_got.data(), NF, kEx);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_got.data(), NF},
            cuda::std::span<double>{h_got.data(), NF}
        );
        stream.sync();
        total_fail += eval_rel_tol(h_got, h_ref, 2e-15, 1.0, "Workload fir64 DualPipe_TC_Nat");
    }

    std::printf("\nTotal accuracy failures: %d\n", total_fail);
    return total_fail == 0 ? 0 : 1;
} catch (const std::exception& e) {
    std::fprintf(stderr, "Error: %s\n", e.what());
    return 1;
}
