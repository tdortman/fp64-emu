// Exhaustive hardware MUFU + PTX-ISA worst-case seed verification for Lean hypotheses
// (RcpSeedValid, SqrtSeedValid, RsqrtSeedValid in proofs/Ufp64Proofs/{DivSqrt,Sqrt}.lean).
//
// Sweeps 100% of all 2^23 + 1 possible FP32 inputs to rcp.approx.ftz.f32 in [1, 2]
// and 100% of all 2 * (2^23 + 1) possible FP32 inputs to rsqrt.approx.ftz.f32 in [1, 4],
// evaluating the worst-case endpoint over the full 53-bit binary64 mantissa bucket for both
// the current GPU's MUFU output and the worst-case PTX-ISA error bounds (+-1 ULP for
// rcp.approx.f32, +-2^-22.9 relative error for rsqrt.approx.f32).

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

namespace {

struct SeedStats {
    unsigned long long max_rcp_err_q74;      // ceil(max |2^90 - B * R0| / 2^16) (Lean bound: 2^53)
    unsigned long long max_sqrt_r;           // max |X - S0^2|      (Lean bound: 2^43)
    unsigned long long max_sqrt_sy;          // max |S0 * Y0 - 2^60| (Lean bound: 2^40)
    unsigned long long max_rsqrt_e_hi;       // high 64 bits of max |2^106 - X * y0^2| (bound: 2^87)
    unsigned long long max_rsqrt_e_lo;       // low 64 bits
    unsigned long long max_rcp_raw_rel_u64;  // max |1 - x*r0| as uint64 double bits
    unsigned long long max_rsqrt_raw_rel_u64;
    unsigned long long max_rsqrt_d2_err_u64;  // max |d2 - (3/8)*e^2*2^61| (Lean bound: 16)
    unsigned long long max_sqrt_sec_err_u64;  // max |second - c_ex*2^60|  (Lean bound: 16)
    unsigned int violations;
};

__device__ __forceinline__ void atomic_max_u64(unsigned long long* addr, unsigned long long val) {
    atomicMax(addr, val);
}

__device__ __forceinline__ void atomic_max_u128_approx(
    unsigned long long* hi_addr,
    unsigned long long* lo_addr,
    unsigned __int128 v
) {
    unsigned long long hi = static_cast<unsigned long long>(v >> 64);
    unsigned long long lo = static_cast<unsigned long long>(v);
    unsigned long long prev_hi = atomicMax(hi_addr, hi);
    if (hi >= prev_hi) {
        atomicMax(lo_addr, lo);
    }
}

__device__ __forceinline__ void
check_rcp_seed(uint32_t k, float xf, float r0f_raw, SeedStats* stats) {
    const float r0f = ::fminf(::fmaxf(r0f_raw, 0.5f), 1.0f);
    const uint32_t r0_q30 = (__float_as_uint(__fadd_rn(r0f, 1.0f)) - 0x3F800000u) << 7;

    if (r0_q30 < (1u << 29) || r0_q30 > (1u << 30)) {
        atomicAdd(&stats->violations, 1u);
    }

    // Exact [B_min, B_max] subset of [2^60, 2^61] whose ((mag_hi + 16) >> 5) maps to k.
    const int64_t j_lo = static_cast<int64_t>(k) * 32LL - 16LL;
    const int64_t j_hi = static_cast<int64_t>(k) * 32LL + 15LL;
    const uint64_t b_min =
        (j_lo <= 0) ? (1ULL << 60)
                    : ((static_cast<uint64_t>(1u << 28) + static_cast<uint64_t>(j_lo)) << 32);
    const uint64_t b_max_raw =
        ((static_cast<uint64_t>(1u << 28) + static_cast<uint64_t>(j_hi)) << 32) | 0xFFFFFFFFULL;
    const uint64_t b_max = (b_max_raw > (1ULL << 61)) ? (1ULL << 61) : b_max_raw;

    const unsigned __int128 two90 = static_cast<unsigned __int128>(1) << 90;
    const unsigned __int128 p_min = static_cast<unsigned __int128>(b_min) * r0_q30;
    const unsigned __int128 p_max = static_cast<unsigned __int128>(b_max) * r0_q30;
    const unsigned __int128 e_min = (p_min > two90) ? (p_min - two90) : (two90 - p_min);
    const unsigned __int128 e_max = (p_max > two90) ? (p_max - two90) : (two90 - p_max);
    const unsigned __int128 e_worst = (e_min > e_max) ? e_min : e_max;

    if (e_worst > (static_cast<unsigned __int128>(1) << 69)) {
        atomicAdd(&stats->violations, 1u);
    }
    atomic_max_u64(
        &stats->max_rcp_err_q74, static_cast<unsigned long long>((e_worst + 0xFFFFULL) >> 16)
    );

    // Raw FP32 MUFU.RCP relative error |1 - xf * r0f_raw|
    const double rel = fabs(1.0 - static_cast<double>(xf) * static_cast<double>(r0f_raw));
    const unsigned long long rel_bits = static_cast<unsigned long long>(__double_as_longlong(rel));
    atomic_max_u64(&stats->max_rcp_raw_rel_u64, rel_bits);
}

__global__ void k_sweep_rcp_seeds(SeedStats* stats) {
    constexpr uint32_t kCount = (1u << 23) + 1u;
    const uint32_t k = blockIdx.x * blockDim.x + threadIdx.x;
    if (k >= kCount) return;

    const uint32_t fbits = 0x3F800000u + k;
    const float xf = __uint_as_float(fbits);
    float r0f;
    asm("rcp.approx.ftz.f32 %0, %1;" : "=f"(r0f) : "f"(xf));
    check_rcp_seed(k, xf, r0f, stats);
}

__global__ void k_sweep_ptx_rcp_worst(SeedStats* stats) {
    constexpr uint32_t kCount = (1u << 23) + 1u;
    const uint32_t k = blockIdx.x * blockDim.x + threadIdx.x;
    if (k >= kCount) return;

    const uint32_t fbits = 0x3F800000u + k;
    const float xf = __uint_as_float(fbits);
    const float r_near = __double2float_rn(1.0 / static_cast<double>(xf));
    const uint32_t u_near = __float_as_uint(r_near);
    check_rcp_seed(k, xf, __uint_as_float(u_near - 1u), stats);
    check_rcp_seed(k, xf, r_near, stats);
    check_rcp_seed(k, xf, __uint_as_float(u_near + 1u), stats);
}

__device__ __forceinline__ void
check_rsqrt_seed(uint32_t odd, uint32_t k, float xf, float y0f_raw, SeedStats* stats) {
    const float y0f_clamped = ::fminf(::fmaxf(y0f_raw, 0.5f), 1.0f);
    const float y0p1 = __fadd_rn(y0f_clamped, 1.0f);
    const float y0f = __fsub_rn(y0p1, 1.0f);
    const float s0f = ::fminf(::fmaxf(__fmul_rn(xf, y0f), 1.0f), 2.0f);
    const uint32_t y0_q23 = __float_as_uint(y0p1) - 0x3F800000u;
    const uint32_t s0_q23 = __float_as_uint(s0f) - 0x3F000000u;

    if (y0_q23 < (1u << 22) || y0_q23 > (1u << 23) || s0_q23 < (1u << 23) || s0_q23 > (1u << 24)) {
        atomicAdd(&stats->violations, 1u);
    }

    // Check RsqrtSeedValid overflow guard: y0_q23^2 * 2^(17 + odd) < 2^64.
    const unsigned __int128 y2_shifted = (static_cast<unsigned __int128>(y0_q23) * y0_q23)
                                         << (17u + odd);
    if (y2_shifted >= (static_cast<unsigned __int128>(1) << 64)) {
        atomicAdd(&stats->violations, 1u);
    }

    // Check SqrtSeedValid: |S0 * Y0 - 2^60| <= 2^40.
    const uint64_t S0 = static_cast<uint64_t>(s0_q23) << 7;
    const uint64_t Y0 = static_cast<uint64_t>(y0_q23) << 7;
    const uint64_t sy = S0 * Y0;
    const uint64_t sy_err = (sy > (1ULL << 60)) ? (sy - (1ULL << 60)) : ((1ULL << 60) - sy);
    if (sy_err > (1ULL << 40)) {
        atomicAdd(&stats->violations, 1u);
    }
    atomic_max_u64(&stats->max_sqrt_sy, sy_err);

    // Exact [X_min, X_max] = [B_min * 2^odd, B_max * 2^odd].
    const int64_t j_lo = static_cast<int64_t>(k) * 32LL - 16LL;
    const int64_t j_hi = static_cast<int64_t>(k) * 32LL + 15LL;
    const uint64_t b_min =
        (j_lo <= 0) ? (1ULL << 60)
                    : ((static_cast<uint64_t>(1u << 28) + static_cast<uint64_t>(j_lo)) << 32);
    const uint64_t b_max_raw =
        ((static_cast<uint64_t>(1u << 28) + static_cast<uint64_t>(j_hi)) << 32) | 0xFFFFFFFFULL;
    const uint64_t b_max = (b_max_raw > (1ULL << 61)) ? (1ULL << 61) : b_max_raw;
    const uint64_t x_min = b_min << odd;
    const uint64_t x_max = b_max << odd;

    // Check SqrtSeedValid: |X - S0^2| <= 2^43, and < 2^42 so |r_q60 >> 20| < 2^22 for
    // ptx::small_to_float().
    const uint64_t s2 = S0 * S0;
    const uint64_t r_min = (x_min > s2) ? (x_min - s2) : (s2 - x_min);
    const uint64_t r_max = (x_max > s2) ? (x_max - s2) : (s2 - x_max);
    const uint64_t r_worst = (r_min > r_max) ? r_min : r_max;
    if (r_worst >= (1ULL << 42)) {
        atomicAdd(&stats->violations, 1u);
    }
    atomic_max_u64(&stats->max_sqrt_r, r_worst);

    // Check RsqrtSeedValid: |2^106 - X * y0_q23^2| <= 2^87, and < 2^86 so |e_q59 >> 17| < 2^22
    // for ptx::small_to_float().
    const unsigned __int128 two106 = static_cast<unsigned __int128>(1) << 106;
    const unsigned __int128 y2 = static_cast<unsigned __int128>(y0_q23) * y0_q23;
    const unsigned __int128 q_min = static_cast<unsigned __int128>(x_min) * y2;
    const unsigned __int128 q_max = static_cast<unsigned __int128>(x_max) * y2;
    const unsigned __int128 re_min = (q_min > two106) ? (q_min - two106) : (two106 - q_min);
    const unsigned __int128 re_max = (q_max > two106) ? (q_max - two106) : (two106 - q_max);
    const unsigned __int128 re_worst = (re_min > re_max) ? re_min : re_max;
    if (re_worst >= (static_cast<unsigned __int128>(1) << 86)) {
        atomicAdd(&stats->violations, 1u);
    }
    atomic_max_u128_approx(&stats->max_rsqrt_e_hi, &stats->max_rsqrt_e_lo, re_worst);

    // Check SqrtSeedValid FP32 second-order term `second` against exact c_ex_q60 at endpoints
    // and midpoint of [x_min, x_max] (analytically bounded < 7.1 < 16 over all |R| <= 2^43 and
    // |S0*Y0 - 2^60| <= 2^40: |r_trunc| <= 2^-40, |eps_err| <= 2^-44, |corr_err| < 2^-40.5,
    // |second - c_ex_q60| <= 2.83 + 3.0 + 0.75 + 0.5 = 7.08 < 16).
    const double s_d = static_cast<double>(S0) * 0x1p-30;
    const double y_d = static_cast<double>(Y0) * 0x1p-30;
    const double eps_ex = fma(s_d, y_d, -1.0);
    const uint64_t x_pts[3] = {x_min, x_min + ((x_max - x_min) >> 1), x_max};
    for (int pi = 0; pi < 3; ++pi) {
        const int64_t r_q60 = static_cast<int64_t>(x_pts[pi] - s2);
        const int32_t r_hi = static_cast<int32_t>(r_q60 >> 20);
        const float r_hi_f = __fsub_rn(__int_as_float(r_hi + 0x4B400000), 12582912.0f);
        const float tf = __fmul_rn(r_hi_f, y0f);
        const float eps_f = __fmaf_rn(s0f, y0f, -1.0f);
        const float corr_f = __fmaf_rn(__fmul_rn(tf, 0x1p-42f), y0f, eps_f);
        const float sec_f = __fmaf_rn(__fmul_rn(tf, -0x1p19f), corr_f, 12582912.0f);
        const int32_t sec_i = __float_as_int(sec_f) - 0x4B400000;
        const double r_d = static_cast<double>(r_q60) * 0x1p-60;
        const double t_d = 0.5 * r_d * y_d;
        const double c_ex_q60 = -(t_d * (eps_ex + 0.5 * t_d * y_d)) * 0x1p60;
        const double sec_err = fabs(static_cast<double>(sec_i) - c_ex_q60);
        if (!(sec_err <= 16.0)) {
            atomicAdd(&stats->violations, 1u);
        }
        const unsigned long long sec_err_bits =
            static_cast<unsigned long long>(__double_as_longlong(sec_err));
        atomic_max_u64(&stats->max_sqrt_sec_err_u64, sec_err_bits);
    }

    // Raw FP32 MUFU.RSQRT relative error |y0f_raw - 1/sqrt(xf)| / (1/sqrt(xf)) = |y0f_raw *
    // sqrt(xf) - 1|.
    const double rel = fabs(static_cast<double>(y0f_raw) * sqrt(static_cast<double>(xf)) - 1.0);
    const unsigned long long rel_bits = static_cast<unsigned long long>(__double_as_longlong(rel));
    atomic_max_u64(&stats->max_rsqrt_raw_rel_u64, rel_bits);
}

__global__ void k_sweep_rsqrt_seeds(SeedStats* stats) {
    constexpr uint32_t kPerOdd = (1u << 23) + 1u;
    const uint32_t gid = blockIdx.x * blockDim.x + threadIdx.x;
    if (gid >= 2u * kPerOdd) return;

    const uint32_t odd = (gid >= kPerOdd) ? 1u : 0u;
    const uint32_t k = odd ? (gid - kPerOdd) : gid;
    const uint32_t fbits = 0x3F800000u + (odd << 23) + k;
    const float xf = __uint_as_float(fbits);

    float y0f_raw;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f_raw) : "f"(xf));
    check_rsqrt_seed(odd, k, xf, y0f_raw, stats);
}

__global__ void k_sweep_ptx_rsqrt_worst(SeedStats* stats) {
    constexpr uint32_t kPerOdd = (1u << 23) + 1u;
    const uint32_t gid = blockIdx.x * blockDim.x + threadIdx.x;
    if (gid >= 2u * kPerOdd) return;

    const uint32_t odd = (gid >= kPerOdd) ? 1u : 0u;
    const uint32_t k = odd ? (gid - kPerOdd) : gid;
    const uint32_t fbits = 0x3F800000u + (odd << 23) + k;
    const float xf = __uint_as_float(fbits);
    // PTX ISA rsqrt.approx.f32 guarantees relative error <= 2^-22.9.
    constexpr double kPtxRel = 1.2775645529055143e-7;  // 2^-22.9
    const double exact = 1.0 / sqrt(static_cast<double>(xf));
    check_rsqrt_seed(odd, k, xf, __double2float_rd(exact * (1.0 - kPtxRel)), stats);
    check_rsqrt_seed(odd, k, xf, __double2float_rn(exact), stats);
    check_rsqrt_seed(odd, k, xf, __double2float_ru(exact * (1.0 + kPtxRel)), stats);
}

// Exhaustive sweep of RsqrtSeedValid's FP32 second-order term `d2` over all 2^23 - 1 integer
// values k_e = int32_t(e_q59 >> 17) in [-(2^22 - 1), +(2^22 - 1)], which is the full domain of
// ptx::small_to_float() and covers 100% of all k_e reachable when |2^106 - X*y0^2| < 2^86
// (exhaustively verified on hardware by k_sweep_rsqrt_seeds above).
__global__ void k_sweep_rsqrt_d2(SeedStats* stats) {
    constexpr uint32_t kCount = (1u << 23) - 1u;
    const uint32_t gid = blockIdx.x * blockDim.x + threadIdx.x;
    if (gid >= kCount) return;

    const int32_t k_e = static_cast<int32_t>(gid) - ((1 << 22) - 1);
    const float ef = __fsub_rn(__int_as_float(k_e + 0x4B400000), 12582912.0f);
    const float d2_f = __fmaf_rn(__fmul_rn(ef, 0.75f * 0x1p-24f), ef, 12582912.0f);
    const int32_t d2_i = __float_as_int(d2_f) - 0x4B400000;

    // Since xy2_q59 = floor(X * y0^2 / 2^47) up to 2 LSBs, e_ex * 2^59 in [k_e*2^17 - 2,
    // (k_e+1)*2^17 + 2].
    const double e_lo = static_cast<double>(k_e) * 0x1p-42 - 0x1p-58;
    const double e_hi = static_cast<double>(k_e + 1) * 0x1p-42 + 0x1p-58;
    const double d2_ex_lo = 0.375 * e_lo * e_lo * 0x1p61;
    const double d2_ex_hi = 0.375 * e_hi * e_hi * 0x1p61;
    double err = fmax(
        fabs(static_cast<double>(d2_i) - d2_ex_lo), fabs(static_cast<double>(d2_i) - d2_ex_hi)
    );
    if (e_lo <= 0.0 && 0.0 <= e_hi) {
        err = fmax(err, fabs(static_cast<double>(d2_i)));
    }
    if (!(err <= 16.0)) {
        atomicAdd(&stats->violations, 1u);
    }
    const unsigned long long err_bits = static_cast<unsigned long long>(__double_as_longlong(err));
    atomic_max_u64(&stats->max_rsqrt_d2_err_u64, err_bits);
}

}  // namespace

int main() {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto d_stats = cuda::make_buffer<SeedStats>(stream, pool, 2, cuda::no_init);
    SeedStats zeros[2]{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const SeedStats>{zeros, 2},
        cuda::std::span<SeedStats>{d_stats.data(), 2}
    );

    constexpr uint32_t kRcpCount = (1u << 23) + 1u;
    constexpr uint32_t kRsqrtCount = 2u * ((1u << 23) + 1u);
    constexpr uint32_t kD2Count = (1u << 23) - 1u;
    cuda::launch(stream, cuda::distribute<256>(kRcpCount), k_sweep_rcp_seeds, d_stats.data());
    cuda::launch(stream, cuda::distribute<256>(kRsqrtCount), k_sweep_rsqrt_seeds, d_stats.data());
    cuda::launch(stream, cuda::distribute<256>(kD2Count), k_sweep_rsqrt_d2, d_stats.data());
    cuda::launch(
        stream, cuda::distribute<256>(kRcpCount), k_sweep_ptx_rcp_worst, d_stats.data() + 1
    );
    cuda::launch(
        stream, cuda::distribute<256>(kRsqrtCount), k_sweep_ptx_rsqrt_worst, d_stats.data() + 1
    );
    cuda::launch(stream, cuda::distribute<256>(kD2Count), k_sweep_rsqrt_d2, d_stats.data() + 1);

    SeedStats hs[2]{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const SeedStats>{d_stats.data(), 2},
        cuda::std::span<SeedStats>{hs, 2}
    );
    stream.sync();

    auto print_report = [&](const char* label, const SeedStats& h) {
        double rcp_raw_rel = 0.0, rsqrt_raw_rel = 0.0, rsqrt_d2_err = 0.0, sqrt_sec_err = 0.0;
        std::memcpy(&rcp_raw_rel, &h.max_rcp_raw_rel_u64, sizeof(double));
        std::memcpy(&rsqrt_raw_rel, &h.max_rsqrt_raw_rel_u64, sizeof(double));
        std::memcpy(&rsqrt_d2_err, &h.max_rsqrt_d2_err_u64, sizeof(double));
        std::memcpy(&sqrt_sec_err, &h.max_sqrt_sec_err_u64, sizeof(double));

        const double rcp_ratio = static_cast<double>(h.max_rcp_err_q74) / std::ldexp(1.0, 53);
        const double sqrt_r_ratio = static_cast<double>(h.max_sqrt_r) / std::ldexp(1.0, 43);
        const double sqrt_sy_ratio = static_cast<double>(h.max_sqrt_sy) / std::ldexp(1.0, 40);
        const double rsqrt_e_val = static_cast<double>(h.max_rsqrt_e_hi) * std::ldexp(1.0, 64) +
                                   static_cast<double>(h.max_rsqrt_e_lo);
        const double rsqrt_e_ratio = rsqrt_e_val / std::ldexp(1.0, 87);

        std::printf(
            "%s (rcp: %u inputs, rsqrt: %u inputs, d2: %u inputs)\n"
            "  rcp.approx.ftz.f32   max raw rel err = %.3e | RcpSeedValid   |2^90 - B*R0|    <= "
            "%.4f * 2^69 (margin %.2fx)\n"
            "  rsqrt.approx.ftz.f32 max raw rel err = %.3e | SqrtSeedValid  |X - S0^2|       <= "
            "%.4f * 2^43 (margin %.2fx)\n"
            "                                               | SqrtSeedValid  |S0*Y0 - 2^60|   <= "
            "%.4f * 2^40 (margin %.2fx)\n"
            "                                               | SqrtSeedValid  |second - c_ex|  <= "
            "%.4f (bound 16, endpoint/mid sweep + analytic <= 7.1)\n"
            "                                               | RsqrtSeedValid |2^106 - X*y0^2| <= "
            "%.4f * 2^87 (margin %.2fx)\n"
            "                                               | RsqrtSeedValid |d2 - d2_ex|     <= "
            "%.4f (bound 16, exhaustive)\n"
            "  violations = %u\n",
            label,
            kRcpCount,
            kRsqrtCount,
            kD2Count,
            rcp_raw_rel,
            rcp_ratio,
            1.0 / rcp_ratio,
            rsqrt_raw_rel,
            sqrt_r_ratio,
            1.0 / sqrt_r_ratio,
            sqrt_sy_ratio,
            1.0 / sqrt_sy_ratio,
            sqrt_sec_err,
            rsqrt_e_ratio,
            1.0 / rsqrt_e_ratio,
            rsqrt_d2_err,
            h.violations
        );
    };

    print_report("Exhaustive hardware MUFU seed sweep", hs[0]);
    print_report("Exhaustive PTX-ISA worst-case seed sweep (+-1 ULP rcp, +-2^-22.9 rsqrt)", hs[1]);

    return (hs[0].violations == 0u && hs[1].violations == 0u) ? 0 : 1;
}
