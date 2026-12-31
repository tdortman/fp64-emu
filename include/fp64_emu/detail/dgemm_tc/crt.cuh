#ifndef FP64_EMU_DETAIL_DGEMM_TC_CRT_CUH
#define FP64_EMU_DETAIL_DGEMM_TC_CRT_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/ufp64.cuh>

#include <cublas_v2.h>

#include <cstdint>
#include <stdexcept>
#include <string>

namespace fp64_emu::dgemm_tc {

inline constexpr int kNumModuli = 19;
inline constexpr int kExponentWindowBits = 14;
inline constexpr int kOutlierExponentThreshold =
    kExponentWindowBits;  // diff <= 14 exact in TC; diff > 14 exact ufp64
inline constexpr int kQuantizedFracBits = 52 + kExponentWindowBits;  // 66 bits: |q| < 2^67
inline constexpr int kBandWidth =
    6;  // 6-bit band leaves 8-bit per-entry headroom in kExponentWindowBits=14
inline constexpr int kMaxBandColumns = 4096;  // guarantees 2 * K * 2^134 < M (~2^148.08)
inline constexpr int kMaxStripRows = 4096;    // single strip up to M=4096 (~1.28 GB CRT int32)
inline constexpr int kInlineOutlierCapacity =
    32;  // inline outlier slots/row or col before CSR fallback
inline constexpr int kEmptyExponent = -32768;

namespace detail {

inline void check_cublas(cublasStatus_t st, const char* what) {
    if (st != CUBLAS_STATUS_SUCCESS) {
        throw std::runtime_error(
            std::string(what) +
            " failed with cublasStatus_t=" + std::to_string(static_cast<int>(st))
        );
    }
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr int32_t modulus(int p) noexcept {
    constexpr int32_t kTab[kNumModuli] = {
        256, 253, 251, 249, 247, 245, 241, 239, 233, 229,
        227, 223, 211, 199, 197, 193, 191, 181, 179,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr int32_t modular_inverse(int p) noexcept {
    constexpr int32_t kTab[kNumModuli] = {
        -109, -74, -43, -56, -103, -22, 94, 114, 51, 39, -20, 80, -92, -23, -26, -14, -72, 25, 16,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint32_t radix256_pow_lo(int p) noexcept {
    constexpr uint32_t kTab[kNumModuli] = {
        0x00000001u, 0x1b090301u, 0x7d190501u, 0x5e310701u, 0xf4510901u, 0x6a790b01u, 0x01f00f01u,
        0x96321101u, 0x333f1701u, 0xf52a1b01u, 0x64bd1d01u, 0x22e62101u, 0xe5ab2d01u, 0xb4413901u,
        0xa4bf3b01u, 0xafac3f01u, 0xdf174101u, 0xdc0e4b01u, 0x53164d01u,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint32_t radix256_pow_hi(int p) noexcept {
    constexpr uint32_t kTab[kNumModuli] = {
        0x00000000u, 0xa6e2f651u, 0x403f717bu, 0x64797ca7u, 0x3d991094u, 0x74de56c5u, 0x0f01f00fu,
        0x3303d66eu, 0xc626cf08u, 0x3d94fcbcu, 0x960c6ecdu, 0x0f290807u, 0x6460e633u, 0x5605232eu,
        0xedf94658u, 0xc1ff31abu, 0xb4c705d4u, 0x031d270fu, 0x4c5724cbu,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr int32_t radix256_pow8(int p) noexcept {
    constexpr int32_t kTab[kNumModuli] = {
        0, -17, 69, -47, 55, 51, -16, -89, 64, 44, 104, 49, 69, -73, 61, 84, 26, 44, -55,
    };
    return kTab[p];
}

// 13 balanced radix-2^13 chunks representing 1/modulus(p) to 169 bits.
// Max |sum_{p=0..18} a_p * c[k][p]| <= 5,264,243 < 2^24 (every FFMA is exact in FP32).
inline constexpr int kCrtChunks = 13;

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr float crt_weight_chunk(int k, int p) noexcept {
    constexpr float kTab[kCrtChunks][kNumModuli] = {
        {32.0f,
         32.0f,
         33.0f,
         33.0f,
         33.0f,
         33.0f,
         34.0f,
         34.0f,
         35.0f,
         36.0f,
         36.0f,
         37.0f,
         39.0f,
         41.0f,
         42.0f,
         42.0f,
         43.0f,
         45.0f,
         46.0f},
        {0.0f,
         3108.0f,
         -2970.0f,
         -822.0f,
         1360.0f,
         3578.0f,
         -68.0f,
         2262.0f,
         1301.0f,
         -1860.0f,
         722.0f,
         -2167.0f,
         -1437.0f,
         1358.0f,
         -3410.0f,
         3650.0f,
         -901.0f,
         2127.0f,
         -1922.0f},
        {0.0f,
         3497.0f,
         -65.0f,
         -4014.0f,
         -1592.0f,
         -2207.0f,
         136.0f,
         1851.0f,
         -1020.0f,
         -1574.0f,
         -1949.0f,
         -3196.0f,
         3999.0f,
         3870.0f,
         1081.0f,
         2632.0f,
         2531.0f,
         1675.0f,
         -1190.0f},
        {0.0f,
         -162.0f,
         -2252.0f,
         2040.0f,
         265.0f,
         1438.0f,
         -272.0f,
         -720.0f,
         3235.0f,
         -72.0f,
         1985.0f,
         147.0f,
         -505.0f,
         -3376.0f,
         1455.0f,
         -3056.0f,
         -3989.0f,
         -3213.0f,
         824.0f},
        {0.0f,
         842.0f,
         131.0f,
         -1842.0f,
         2686.0f,
         -1806.0f,
         544.0f,
         1645.0f,
         -3199.0f,
         3720.0f,
         -1263.0f,
         -478.0f,
         2291.0f,
         3293.0f,
         3535.0f,
         -679.0f,
         1844.0f,
         -3576.0f,
         -1831.0f},
        {0.0f,
         -1101.0f,
         -3688.0f,
         -3093.0f,
         3648.0f,
         3411.0f,
         -1088.0f,
         2091.0f,
         -3692.0f,
         3148.0f,
         -686.0f,
         3600.0f,
         -2834.0f,
         2182.0f,
         -3119.0f,
         -1061.0f,
         2230.0f,
         3983.0f,
         3158.0f},
        {0.0f,
         809.0f,
         -261.0f,
         3586.0f,
         2123.0f,
         -3711.0f,
         2175.0f,
         -1268.0f,
         2672.0f,
         143.0f,
         2671.0f,
         588.0f,
         -1631.0f,
         -1729.0f,
         1788.0f,
         -1146.0f,
         2316.0f,
         -1222.0f,
         -1556.0f},
        {0.0f,
         3983.0f,
         -816.0f,
         461.0f,
         -3084.0f,
         -3912.0f,
         3841.0f,
         -1782.0f,
         563.0f,
         751.0f,
         -3934.0f,
         -1910.0f,
         2989.0f,
         288.0f,
         832.0f,
         -255.0f,
         515.0f,
         -91.0f,
         -183.0f},
        {0.0f,
         -2687.0f,
         522.0f,
         -3323.0f,
         -3582.0f,
         -802.0f,
         510.0f,
         -2948.0f,
         -3762.0f,
         1896.0f,
         3248.0f,
         -1984.0f,
         4077.0f,
         1317.0f,
         -2661.0f,
         2674.0f,
         -2616.0f,
         3938.0f,
         -503.0f},
        {0.0f,
         -4047.0f,
         1632.0f,
         1151.0f,
         597.0f,
         -3946.0f,
         -1020.0f,
         2057.0f,
         70.0f,
         -286.0f,
         -577.0f,
         2351.0f,
         -3378.0f,
         2511.0f,
         -2952.0f,
         594.0f,
         -2402.0f,
         -3349.0f,
         -3432.0f},
        {0.0f,
         -3529.0f,
         -1044.0f,
         3981.0f,
         -99.0f,
         3812.0f,
         2040.0f,
         -3530.0f,
         2602.0f,
         -1502.0f,
         -3356.0f,
         551.0f,
         2097.0f,
         947.0f,
         -3659.0f,
         1952.0f,
         1287.0f,
         -1765.0f,
         -3295.0f},
        {0.0f,
         -2947.0f,
         -3264.0f,
         -1217.0f,
         -4079.0f,
         -1739.0f,
         -4079.0f,
         -3633.0f,
         -2039.0f,
         -3792.0f,
         -1588.0f,
         257.0f,
         -3844.0f,
         -1523.0f,
         -3036.0f,
         4075.0f,
         -2445.0f,
         -1041.0f,
         -870.0f},
        {0.0f,
         3853.0f,
         2089.0f,
         -2336.0f,
         -3416.0f,
         2374.0f,
         -34.0f,
         -2228.0f,
         -1723.0f,
         572.0f,
         1010.0f,
         1212.0f,
         2951.0f,
         -1111.0f,
         3160.0f,
         -1825.0f,
         2187.0f,
         226.0f,
         3753.0f},
    };
    return kTab[k][p];
}

// Exact 149-bit modulus M = prod(modulus) = 376493688206113162198719442548116162647530240.
inline constexpr uint64_t kExactM0 = 0xb187a9f1ce499b00ULL;
inline constexpr uint64_t kExactM1 = 0x824ee4fce3012e0cULL;
inline constexpr uint64_t kExactM2 = 0x000000000010e1efULL;

// 32-bit unsigned directed-upward floating-point error bound for exact_dd_certificate_ok:
//   - kErrZero (0u): exact zero rounding error
//   - kErrSentinel (0xFFFFFFFFu): +Inf (forces exact Kulisch re-evaluation)
//   - Otherwise: bits 31..20 hold biased exponent (bias 2048, range [-2047, +2046]),
//     bits 19..0 hold 20-bit fraction m, representing E = ((1<<20)|m) * 2^(exp - 20) in [2^exp,
//     2^(exp+1)).
inline constexpr uint32_t kErrZero = 0u;
inline constexpr uint32_t kErrSentinel = 0xFFFFFFFFu;
inline constexpr int32_t kErrBias = 2048;

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint32_t err_bound_pow2(int32_t p) noexcept {
    if (p > 2046) return kErrSentinel;
    if (p < -2047) p = -2047;
    return static_cast<uint32_t>(p + kErrBias) << 20;
}

// Strict upper bound on E(a) + E(b) with zero FP64 SASS:
//   - d == 0: sum = sa + sb in [2^21, 2^22 - 2]; ceil(sum/2) * 2^(ea+1-20) >= E(a) + E(b).
//   - 1 <= d <= 20: sum = sa + ceil(sb / 2^d) >= sa + sb / 2^d, then rounded up if >= 2^21.
//   - d > 20: 0 < sb / 2^d < 1, so sum = sa + 1 > sa + sb / 2^d.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint32_t
add_err_bound_up(uint32_t a, uint32_t b) noexcept {
    if (a == kErrZero) return b;
    if (b == kErrZero) return a;
    if (a == kErrSentinel || b == kErrSentinel) return kErrSentinel;
    if (a < b) {
        const uint32_t tmp = a;
        a = b;
        b = tmp;
    }
    const int32_t ea = static_cast<int32_t>(a >> 20) - kErrBias;
    const int32_t eb = static_cast<int32_t>(b >> 20) - kErrBias;
    const int32_t d = ea - eb;
    const uint32_t sa = (1u << 20) | (a & 0xFFFFFu);
    const uint32_t sb = (1u << 20) | (b & 0xFFFFFu);
    uint32_t sum = 0u;
    if (d == 0) {
        sum = sa + sb;
    } else if (d <= 20) {
        const uint32_t q = sb >> d;
        const uint32_t rem = sb & ((1u << d) - 1u);
        sum = sa + q + (rem != 0u ? 1u : 0u);
    } else {
        sum = sa + 1u;
    }
    int32_t res_e = ea;
    uint32_t res_sig = sum;
    if (res_sig >= (1u << 21)) {
        res_sig = (res_sig + 1u) >> 1;
        ++res_e;
        if (res_e > 2046) return kErrSentinel;
    }
    return (static_cast<uint32_t>(res_e + kErrBias) << 20) | (res_sig & 0xFFFFFu);
}

// Add upper bound on |fl_rne(x + y) - (x + y)| for finite operands x, y given r = fl_rne(x + y).
// In IEEE-754 binary64 RNE, fl(x + y) == 0 iff x + y == 0 exactly (zero error); otherwise
// |fl(x + y) - (x + y)| <= 0.5 * ulp(r) <= 2^(max(exp_true(r), -1022) - 53).
// Accounts for the exact ufp64 carry state |r.m| == 2^61, whose true exponent is r.exp + 1.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint32_t
add_half_ulp_err_up(uint32_t eb, ufp64 r) noexcept {
    if (eb == kErrSentinel) return kErrSentinel;
    if (!(r.exp < ::fp64_emu::detail::unpacked::kInf)) return kErrSentinel;
    if (r.exp == -::fp64_emu::detail::unpacked::kInf) return eb;
    constexpr int64_t kTwo = 2LL * ::fp64_emu::detail::unpacked::kOne;
    const int32_t carry = (r.m == kTwo || r.m == -kTwo) ? 1 : 0;
    const int32_t er = static_cast<int32_t>(r.exp) + carry;
    const int32_t e_eff = (er > -1022) ? er : -1022;
    return add_err_bound_up(eb, err_bound_pow2(e_eff - 53));
}

// Extract unbiased exponent and exact signed 53-bit significand (in [2^52, 2^53) or 0) without
// emitting any FP64 SASS instructions. Returns false if NaN or Inf.
FP64_EMU_HOST_DEVICE bool
decompose_double_exact(double val, int32_t& exp_out, int64_t& sig53_out) noexcept {
    const uint64_t bits = ::fp64_emu::detail::unpacked::double_to_u64(val);
    const auto exp_raw = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
    const uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
    const bool neg = (bits >> 63) != 0ULL;
    if (exp_raw == 0x7FFu) {
        exp_out = kEmptyExponent;
        sig53_out = 0;
        return false;
    }
    if (exp_raw == 0u) {
        if (frac == 0ULL) {
            exp_out = kEmptyExponent;
            sig53_out = 0;
            return true;
        }
        // Subnormal: normalize so leading bit is at bit 52.
        const int lz = ::fp64_emu::detail::ptx::clz64(frac) - 11;
        const uint64_t mag = frac << lz;
        exp_out = -1022 - lz;
        sig53_out = neg ? -static_cast<int64_t>(mag) : static_cast<int64_t>(mag);
        return true;
    }
    const uint64_t mag = frac | 0x0010000000000000ULL;
    exp_out = static_cast<int32_t>(exp_raw) - 1023;
    sig53_out = neg ? -static_cast<int64_t>(mag) : static_cast<int64_t>(mag);
    return true;
}

// Exact error-free TwoProd in ufp64 (zero FP64 SASS), safe for Inf/NaN.
FP64_EMU_HOST_DEVICE void two_prod_pure(ufp64 a, ufp64 b, ufp64& p, ufp64& e) noexcept {
    p = mul(a, b);
    if (!(p.exp < ::fp64_emu::detail::unpacked::kInf) ||
        !(p.exp > -::fp64_emu::detail::unpacked::kInf)) {
        e = ufp64::from_raw(
            ::fp64_emu::detail::unpacked::kOne, -::fp64_emu::detail::unpacked::kInf
        );
        return;
    }
    e = fma(a, b, -p);
}

// Knuth error-free TwoSum in ufp64 (zero FP64 SASS), safe for Inf/NaN.
FP64_EMU_HOST_DEVICE void two_sum_pure(ufp64 a, ufp64 b, ufp64& s, ufp64& e) noexcept {
    s = add(a, b);
    if (!(s.exp < ::fp64_emu::detail::unpacked::kInf) ||
        !(a.exp < ::fp64_emu::detail::unpacked::kInf) ||
        !(b.exp < ::fp64_emu::detail::unpacked::kInf)) {
        e = ufp64::from_raw(
            ::fp64_emu::detail::unpacked::kOne, -::fp64_emu::detail::unpacked::kInf
        );
        return;
    }
    const ufp64 bb = sub(s, a);
    e = add(sub(a, sub(s, bb)), sub(b, bb));
}

// Sound exactness certificate for a double-double (hi, lo) with total directed-upward error bound
// |S_exact - (hi + lo)| <= E(cell_err).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool
exact_dd_certificate_ok(ufp64 hi, ufp64 lo, uint32_t cell_err, double& out_val) noexcept {
    if (cell_err == kErrSentinel) return false;
    if (!(hi.exp < 1019.0f) || !(lo.exp < 1019.0f)) return false;

    ufp64 s, r;
    two_sum_pure(hi, lo, s, r);
    if (!(s.exp < ::fp64_emu::detail::unpacked::kInf)) return false;

    if (s.exp == -::fp64_emu::detail::unpacked::kInf) {
        if (cell_err == kErrZero) {
            out_val = 0.0;
            return true;
        }
        return false;
    }

    constexpr int64_t kOne = ::fp64_emu::detail::unpacked::kOne;
    constexpr int64_t kTwo = 2LL * kOne;
    const bool carry_pow2 = (s.m == kTwo || s.m == -kTwo);
    const int32_t s_exp = static_cast<int32_t>(s.exp) + (carry_pow2 ? 1 : 0);
    if (s_exp < -960 || s_exp > 1020) return false;

    if (cell_err == kErrZero) {
        out_val = static_cast<double>(s);
        return true;
    }

    const int32_t eb_exp = static_cast<int32_t>(cell_err >> 20) - kErrBias;
    const bool is_pow2 = carry_pow2 || (s.m == kOne || s.m == -kOne);
    const int32_t h_min_exp = is_pow2 ? (s_exp - 54) : (s_exp - 53);
    if (eb_exp >= h_min_exp) return false;

    if (r.exp != -::fp64_emu::detail::unpacked::kInf) {
        const bool opp_sign = ((s.m ^ r.m) < 0LL);
        const int32_t h_dir_exp = (opp_sign && is_pow2) ? (s_exp - 54) : (s_exp - 53);
        const ufp64 half_ulp = ufp64::from_raw(kOne, static_cast<float>(h_dir_exp));
        const ufp64 abs_r = ufp64::from_raw(r.m < 0LL ? -r.m : r.m, r.exp);
        const ufp64 dist = sub(half_ulp, abs_r);
        if (dist.m <= 0LL || dist.exp == -::fp64_emu::detail::unpacked::kInf ||
            eb_exp + 2 > static_cast<int32_t>(dist.exp)) {
            return false;
        }
    }
    out_val = static_cast<double>(s);
    return true;
}

// Sound exactness certificate for directed-rounding interval [fl_RD(S_exact), fl_RU(S_exact)]
// from a double-double (hi, lo) with total directed-upward error bound |S_exact - (hi + lo)| <= E.
// Guarantees 0-ULP exact RD and RU (cells that cannot be separated from a representable double
// are flagged for exact Kulisch).
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool exact_dd_certificate_interval_ok(
    ufp64 hi,
    ufp64 lo,
    uint32_t cell_err,
    double& out_lo,
    double& out_hi
) noexcept {
    if (cell_err == kErrSentinel) return false;
    if (!(hi.exp < 1019.0f) || !(lo.exp < 1019.0f)) return false;

    ufp64 s, r;
    two_sum_pure(hi, lo, s, r);
    if (!(s.exp < ::fp64_emu::detail::unpacked::kInf)) return false;

    if (s.exp == -::fp64_emu::detail::unpacked::kInf) {
        if (cell_err == kErrZero) {
            out_lo = 0.0;
            out_hi = 0.0;
            return true;
        }
        return false;
    }

    constexpr int64_t kOne = ::fp64_emu::detail::unpacked::kOne;
    constexpr int64_t kTwo = 2LL * kOne;
    const bool carry_pow2 = (s.m == kTwo || s.m == -kTwo);
    const int32_t s_exp = static_cast<int32_t>(s.exp) + (carry_pow2 ? 1 : 0);
    if (s_exp < -960 || s_exp > 1020) return false;

    const auto s_dbl = static_cast<double>(s);
    if (r.exp == -::fp64_emu::detail::unpacked::kInf) {
        if (cell_err == kErrZero) {
            out_lo = s_dbl;
            out_hi = s_dbl;
            return true;
        }
        return false;
    }
    if (!(r.exp < ::fp64_emu::detail::unpacked::kInf)) return false;

    const bool is_pow2 = carry_pow2 || (s.m == kOne || s.m == -kOne);
    const bool opp_sign = ((s.m ^ r.m) < 0LL);
    const int32_t ulp_dir_exp = (opp_sign && is_pow2) ? (s_exp - 53) : (s_exp - 52);
    const ufp64 ulp_step = ufp64::from_raw(kOne, static_cast<float>(ulp_dir_exp));
    const ufp64 abs_r = ufp64::from_raw(r.m < 0LL ? -r.m : r.m, r.exp);
    const ufp64 dist = sub(ulp_step, abs_r);
    if (dist.m <= 0LL || dist.exp == -::fp64_emu::detail::unpacked::kInf) {
        return false;
    }
    if (cell_err != kErrZero) {
        const auto eb_exp = static_cast<int32_t>(cell_err >> 20) - kErrBias;
        if (eb_exp + 2 > static_cast<int32_t>(r.exp) ||
            eb_exp + 2 > static_cast<int32_t>(dist.exp)) {
            return false;
        }
    }

    const auto b = static_cast<uint64_t>(__double_as_longlong(s_dbl));
    const bool s_neg = (b >> 63) != 0ULL;
    if (r.m > 0LL) {
        out_lo = s_dbl;
        out_hi = __longlong_as_double(static_cast<long long>(s_neg ? (b - 1ULL) : (b + 1ULL)));
    } else {
        out_lo = __longlong_as_double(static_cast<long long>(s_neg ? (b + 1ULL) : (b - 1ULL)));
        out_hi = s_dbl;
    }
    return true;
}

// Sound outward-rounded interval certificate for a double-double (hi, lo) with total
// directed-upward error bound `cell_err`: tries the 0-ULP exact certificate first; when a sum
// lands within `cell_err <= 0.25 * ulp_down(s)` of a representable double (e.g. exact dyadic
// radius products with non-zero multi-band/outlier error), returns the provably sound 1-ULP
// enclosure [prev_double(s), next_double(s)] instead of falling back to scalar Kulisch.
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool sound_dd_certificate_interval_ok(
    ufp64 hi,
    ufp64 lo,
    uint32_t cell_err,
    double& out_lo,
    double& out_hi
) noexcept {
    if (exact_dd_certificate_interval_ok(hi, lo, cell_err, out_lo, out_hi)) {
        return true;
    }
    if (cell_err == kErrSentinel) return false;
    if (!(hi.exp < 1019.0f) || !(lo.exp < 1019.0f)) return false;

    ufp64 s, r;
    two_sum_pure(hi, lo, s, r);
    if (!(s.exp < ::fp64_emu::detail::unpacked::kInf)) return false;
    if (s.exp == -::fp64_emu::detail::unpacked::kInf) return false;

    constexpr int64_t kOne = ::fp64_emu::detail::unpacked::kOne;
    constexpr int64_t kTwo = 2LL * kOne;
    const bool carry_pow2 = (s.m == kTwo || s.m == -kTwo);
    const int32_t s_exp = static_cast<int32_t>(s.exp) + (carry_pow2 ? 1 : 0);
    if (s_exp < -960 || s_exp > 1020) return false;
    if (!(r.exp < ::fp64_emu::detail::unpacked::kInf)) return false;

    if (cell_err != kErrZero) {
        const auto eb_exp = static_cast<int32_t>(cell_err >> 20) - kErrBias;
        if (eb_exp > s_exp - 56) return false;
    }

    const auto s_dbl = static_cast<double>(s);
    const auto b = static_cast<uint64_t>(__double_as_longlong(s_dbl));
    const bool s_neg = (b >> 63) != 0ULL;
    out_lo = __longlong_as_double(static_cast<long long>(s_neg ? (b + 1ULL) : (b - 1ULL)));
    out_hi = __longlong_as_double(static_cast<long long>(s_neg ? (b - 1ULL) : (b + 1ULL)));
    return true;
}

// Exact Kulisch superaccumulator geometry: covers full IEEE-754 double product exponent span
// [-2252, +2048] plus >= 28 bits of carry headroom (K up to 2^28) in 138 radix-2^32 signed limbs.
inline constexpr int kKulischBitBase = -2272;
inline constexpr int kKulischBuckets = 138;

#if defined(__CUDACC__) || defined(__CUDA__)

// Sentinel for column-balancing Stage 1 indicating at least one NaN/Inf in column k.
inline constexpr int32_t kNonFiniteColExp = 4096;

// Fast exponent extraction for max-exponent scans (returns kEmptyExponent for zero, NaN, or Inf).
FP64_EMU_DEVICE int32_t extract_finite_exp(double val) noexcept {
    const auto bits = static_cast<uint64_t>(__double_as_longlong(val));
    const auto exp_raw = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
    const uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
    if (exp_raw == 0x7FFu) return kEmptyExponent;
    if (exp_raw == 0u) {
        if (frac == 0ULL) return kEmptyExponent;
        return -1022 - (__clzll(static_cast<long long>(frac)) - 11);
    }
    return static_cast<int32_t>(exp_raw) - 1023;
}

// Column-scan exponent extraction: distinguishes NaN/Inf (kNonFiniteColExp) from finite zero
// (kEmptyExponent) so Stage 1 can safely skip all-zero finite columns without losing 0 * Inf = NaN.
FP64_EMU_DEVICE int32_t extract_col_scan_exp(double val) noexcept {
    const auto bits = static_cast<uint64_t>(__double_as_longlong(val));
    const auto exp_raw = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
    const uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
    if (exp_raw == 0x7FFu) return kNonFiniteColExp;
    if (exp_raw == 0u) {
        if (frac == 0ULL) return kEmptyExponent;
        return -1022 - (__clzll(static_cast<long long>(frac)) - 11);
    }
    return static_cast<int32_t>(exp_raw) - 1023;
}

// Reduce 9 balanced-8 signed limbs of 68-bit signed q (|q| < 2^67) modulo modulus(P) into [-128,
// 127].
template <int P>
FP64_EMU_DEVICE int8_t
reduce_balanced9_mod_s8(uint32_t bal_lo, uint32_t bal_hi, int32_t b8) noexcept {
    if constexpr (P == 0) {
        return static_cast<int8_t>(bal_lo);
    } else {
        int32_t t =
            __dp4a(static_cast<int32_t>(bal_lo), static_cast<int32_t>(radix256_pow_lo(P)), 0);
        t = __dp4a(static_cast<int32_t>(bal_hi), static_cast<int32_t>(radix256_pow_hi(P)), t);
        t += b8 * radix256_pow8(P);
        constexpr auto kInvM = static_cast<float>(1.0 / static_cast<double>(modulus(P)));
        const int32_t q_est = __float2int_rn(__fmul_rn(__int2float_rn(t), kInvM));
        return static_cast<int8_t>(t - q_est * modulus(P));
    }
}

FP64_EMU_DEVICE void to_balanced9(
    uint64_t q_lo,
    int32_t q_hi,
    uint32_t& bal_lo,
    uint32_t& bal_hi,
    int32_t& b8
) noexcept {
    constexpr uint64_t kMask = 0x8080808080808080ULL;
    const uint64_t t = q_lo + kMask;
    const uint32_t carry = (t < q_lo) ? 1u : 0u;
    const uint64_t bal = t ^ kMask;
    bal_lo = static_cast<uint32_t>(bal);
    bal_hi = static_cast<uint32_t>(bal >> 32);
    b8 = q_hi + static_cast<int32_t>(carry);
}

// Round normalized (neg, exp_true, top64 with bit 63 == 1, tail_sticky) ONCE to IEEE-754 binary64
// RNE (handling normal, exact ties, subnormal RNE, underflow, and overflow) with zero FP64 SASS.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double
round_top64_to_double_rne(bool neg, int32_t exp_true, uint64_t top64, bool tail_sticky) noexcept {
    const uint64_t sign_bit = neg ? 0x8000000000000000ULL : 0ULL;
    if (exp_true > 1023) {
        return __longlong_as_double(static_cast<long long>(sign_bit | 0x7FF0000000000000ULL));
    }
    if (exp_true >= -1022) {
        uint64_t sig = top64 >> 11;
        const bool round_bit = (top64 & 0x400ULL) != 0ULL;
        const bool sticky = ((top64 & 0x3FFULL) != 0ULL) || tail_sticky;
        if (round_bit && (sticky || ((sig & 1ULL) != 0ULL))) {
            ++sig;
            if (sig == (1ULL << 53)) {
                sig >>= 1;
                ++exp_true;
            }
        }
        if (exp_true > 1023) {
            return __longlong_as_double(static_cast<long long>(sign_bit | 0x7FF0000000000000ULL));
        }
        const uint64_t bits = sign_bit | (static_cast<uint64_t>(exp_true + 1023) << 52) |
                              (sig & 0x000FFFFFFFFFFFFFULL);
        return __longlong_as_double(static_cast<long long>(bits));
    }
    const int32_t sub_sh = -1022 - exp_true;  // >= 1
    if (sub_sh > 53) {
        return __longlong_as_double(static_cast<long long>(sign_bit));
    }
    uint64_t sig = 0ULL;
    bool round_bit = false;
    bool sticky = false;
    if (sub_sh == 53) {
        sig = 0ULL;
        round_bit = true;  // top64 bit 63 is 1
        sticky = ((top64 & 0x7FFFFFFFFFFFFFFFULL) != 0ULL) || tail_sticky;
    } else {
        const int shift = 11 + sub_sh;  // in [12, 63]
        sig = top64 >> shift;
        round_bit = ((top64 >> (shift - 1)) & 1ULL) != 0ULL;
        sticky = ((top64 & ((1ULL << (shift - 1)) - 1ULL)) != 0ULL) || tail_sticky;
    }
    if (round_bit && (sticky || ((sig & 1ULL) != 0ULL))) {
        ++sig;
    }
    // If sig promoted to 2^52, bit 52 naturally encodes biased exponent 1 (smallest normal
    // 2^-1022).
    return __longlong_as_double(static_cast<long long>(sign_bit | sig));
}

// Round normalized non-zero (neg, exp_true, top64 with bit 63 == 1, tail_sticky) ONCE to BOTH
// IEEE-754 binary64 directed-down (fl_RD) and directed-up (fl_RU) with zero FP64 SASS.
FP64_EMU_DEVICE void round_top64_to_double_rd_ru(
    bool neg,
    int32_t exp_true,
    uint64_t top64,
    bool tail_sticky,
    double& out_lo,
    double& out_hi
) noexcept {
    const uint64_t sign_bit = neg ? 0x8000000000000000ULL : 0ULL;
    uint64_t bits_rz = 0ULL;
    uint64_t bits_ra = 0ULL;
    if (exp_true > 1023) {
        bits_rz = sign_bit | 0x7FEFFFFFFFFFFFFFULL;
        bits_ra = sign_bit | 0x7FF0000000000000ULL;
    } else if (exp_true >= -1022) {
        const uint64_t sig = top64 >> 11;
        const bool inexact = ((top64 & 0x7FFULL) != 0ULL) || tail_sticky;
        bits_rz = sign_bit | (static_cast<uint64_t>(exp_true + 1023) << 52) |
                  (sig & 0x000FFFFFFFFFFFFFULL);
        bits_ra = inexact ? (bits_rz + 1ULL) : bits_rz;
    } else {
        const int32_t sub_sh = -1022 - exp_true;  // >= 1
        if (sub_sh > 52) {
            bits_rz = sign_bit;
            bits_ra = sign_bit | 1ULL;  // top64 bit 63 == 1 => strictly non-zero
        } else {
            const int shift = 11 + sub_sh;  // in [12, 63]
            const uint64_t sig = top64 >> shift;
            const bool inexact = ((top64 & ((1ULL << shift) - 1ULL)) != 0ULL) || tail_sticky;
            bits_rz = sign_bit | sig;
            bits_ra = inexact ? (bits_rz + 1ULL) : bits_rz;
        }
    }
    out_lo = __longlong_as_double(static_cast<long long>(neg ? bits_ra : bits_rz));
    out_hi = __longlong_as_double(static_cast<long long>(neg ? bits_rz : bits_ra));
}

// Reconstruct exact signed 148-bit integer C = +- (c0 + c1*2^64 + c2*2^128) from 19 int32 CRT
// residues with zero FP64 SASS. Guaranteed exact for all |C| <= 4096 * 2^134 (< 0.24 * M).
FP64_EMU_DEVICE void crt19_to_u148(
    const int32_t* __restrict__ C_s32,
    int64_t stride_c,
    int64_t elem_off,
    uint64_t& c0_out,
    uint64_t& c1_out,
    uint64_t& c2_out,
    bool& neg_out
) noexcept {
    c0_out = 0ULL;
    c1_out = 0ULL;
    c2_out = 0ULL;
    neg_out = false;

    float s[kCrtChunks];
    FP64_EMU_UNROLL
    for (float& k : s) k = 0.0f;

    auto fold = [&]<int P>() {
        const int32_t c_val = C_s32[static_cast<int64_t>(P) * stride_c + elem_off];
        float af;
        if constexpr (P == 0) {
            af = __int2float_rn(
                static_cast<int32_t>(static_cast<int8_t>(c_val * modular_inverse(0)))
            );
        } else {
            constexpr float kMagic = 12582912.0f;
            constexpr auto kModF = static_cast<float>(modulus(P));
            constexpr auto kInvModF = static_cast<float>(1.0 / static_cast<double>(modulus(P)));
            constexpr auto kInvMF = static_cast<float>(modular_inverse(P));
            constexpr auto kInvOverMF = static_cast<float>(
                static_cast<double>(modular_inverse(P)) / static_cast<double>(modulus(P))
            );
            const int32_t c_lo = c_val & 0xFFFF;
            const int32_t c_hi = c_val >> 16;
            constexpr int32_t kMod65536 =
                (65536 % modulus(P)) -
                ((65536 % modulus(P)) >= (modulus(P) + 1) / 2 ? modulus(P) : 0);
            const int32_t c_red = c_lo + c_hi * kMod65536;
            const float cf = __int2float_rn(c_red);
            const float q1 = __fsub_rn(__fmaf_rn(cf, kInvModF, kMagic), kMagic);
            const float rf = __fmaf_rn(-q1, kModF, cf);
            const float q2 = __fsub_rn(__fmaf_rn(rf, kInvOverMF, kMagic), kMagic);
            af = __fmaf_rn(-q2, kModF, __fmul_rn(rf, kInvMF));
        }
        FP64_EMU_UNROLL
        for (int k = 0; k < kCrtChunks; ++k) {
            s[k] = __fmaf_rn(af, crt_weight_chunk(k, P), s[k]);
        }
    };

    [&]<int... Ps>(std::integer_sequence<int, Ps...>) {
        (fold.template operator()<Ps>(), ...);
    }(std::make_integer_sequence<int, kNumModuli>{});

    int32_t d[kCrtChunks];
    int32_t carry = 0;
    FP64_EMU_UNROLL
    for (int k = kCrtChunks - 1; k >= 0; --k) {
        const int32_t v = __float2int_rn(s[k]) + carry;
        int32_t rem = v & 8191;
        if (rem >= 4096) rem -= 8192;
        carry = (v - rem) >> 13;
        d[k] = rem;
    }

    uint32_t w[6] = {0u, 0u, 0u, 0u, 0u, 0u};
    int32_t c2 = 0;
    uint32_t bitbuf = 0u;
    int bitcnt = 0;
    int wi = 0;
    FP64_EMU_UNROLL
    for (int k = kCrtChunks - 1; k >= 0; --k) {
        const int32_t v = d[k] + c2;
        const auto u = static_cast<uint32_t>(v & 8191);
        c2 = (v - static_cast<int32_t>(u)) >> 13;
        bitbuf |= (u << bitcnt);
        bitcnt += 13;
        if (bitcnt >= 32) {
            w[wi++] = bitbuf;
            bitcnt -= 32;
            bitbuf = (bitcnt > 0) ? (u >> (13 - bitcnt)) : 0u;
        }
    }
    w[5] = bitbuf | (static_cast<uint32_t>(c2) << 9);

    if ((w[0] | w[1] | w[2] | w[3] | w[4] | w[5]) == 0u) {
        return;
    }

    const bool neg = static_cast<int32_t>(w[5]) < 0;
    if (neg) {
        uint64_t borrow = 0ULL;
        FP64_EMU_UNROLL
        for (unsigned int& i : w) {
            const uint64_t diff = (0ULL - static_cast<uint64_t>(i)) - borrow;
            i = static_cast<uint32_t>(diff);
            borrow = (diff >> 63) & 1ULL;
        }
    }

    const uint64_t f0 = static_cast<uint64_t>(w[0]) | (static_cast<uint64_t>(w[1]) << 32);
    const uint64_t f1 = static_cast<uint64_t>(w[2]) | (static_cast<uint64_t>(w[3]) << 32);
    const uint64_t f2 = static_cast<uint64_t>(w[4]) | (static_cast<uint64_t>(w[5]) << 32);

    // Exact round((F * M) / 2^169): F*M/2^169 lies within 5.32e-4 of an exact integer, and
    // omitting the low 128 bits changes bit 169 by < 1.4e-12.
    auto add_u128 = [](uint64_t& lo, uint64_t& mid, uint64_t& hi, uint64_t p_lo, uint64_t p_hi) {
        lo += p_lo;
        const uint64_t c0 = (lo < p_lo) ? 1ULL : 0ULL;
        const uint64_t s1 = mid + p_hi;
        const uint64_t c1 = (s1 < mid) ? 1ULL : 0ULL;
        mid = s1 + c0;
        const uint64_t c2_c = (mid < s1) ? 1ULL : 0ULL;
        hi += c1 + c2_c;
    };

    uint64_t acc0 = (1ULL << 40);
    uint64_t acc1 = 0ULL;
    uint64_t acc2 = 0ULL;

    const auto h01 = static_cast<uint64_t>(__umul64hi(f0, kExactM1));
    acc0 += h01;
    if (acc0 < h01) ++acc1;
    const auto h10 = static_cast<uint64_t>(__umul64hi(f1, kExactM0));
    acc0 += h10;
    if (acc0 < h10) ++acc1;

    add_u128(acc0, acc1, acc2, f0 * kExactM2, static_cast<uint64_t>(__umul64hi(f0, kExactM2)));
    add_u128(acc0, acc1, acc2, f1 * kExactM1, static_cast<uint64_t>(__umul64hi(f1, kExactM1)));
    add_u128(acc0, acc1, acc2, f2 * kExactM0, static_cast<uint64_t>(__umul64hi(f2, kExactM0)));

    auto add_hi128 = [](uint64_t& mid, uint64_t& hi, uint64_t p_lo, uint64_t p_hi) {
        mid += p_lo;
        const uint64_t c0 = (mid < p_lo) ? 1ULL : 0ULL;
        hi += p_hi + c0;
    };
    add_hi128(acc1, acc2, f1 * kExactM2, static_cast<uint64_t>(__umul64hi(f1, kExactM2)));
    add_hi128(acc1, acc2, f2 * kExactM1, static_cast<uint64_t>(__umul64hi(f2, kExactM1)));
    acc2 += f2 * kExactM2;

    c0_out = (acc0 >> 41) | (acc1 << 23);
    c1_out = (acc1 >> 41) | (acc2 << 23);
    c2_out = acc2 >> 41;
    neg_out = neg && ((c0_out | c1_out | c2_out) != 0ULL);
}

// Normalize exact unsigned 148-bit integer {c2, c1, c0} into (top64, exp_c, tail_sticky).
FP64_EMU_DEVICE bool normalize_u148(
    uint64_t c0,
    uint64_t c1,
    uint64_t c2,
    uint64_t& top64,
    uint64_t& next64,
    int32_t& exp_c,
    bool& tail_sticky
) noexcept {
    if ((c0 | c1 | c2) == 0ULL) return false;
    if (c2 != 0ULL) {
        const int lz = __clzll(static_cast<long long>(c2));
        exp_c = 128 + (63 - lz);
        if (lz == 0) {
            top64 = c2;
            next64 = c1;
            tail_sticky = ((c1 | c0) != 0ULL);
        } else {
            top64 = (c2 << lz) | (c1 >> (64 - lz));
            next64 = (c1 << lz) | (c0 >> (64 - lz));
            tail_sticky = (next64 != 0ULL) || ((c0 << lz) != 0ULL);
        }
    } else if (c1 != 0ULL) {
        const int lz = __clzll(static_cast<long long>(c1));
        exp_c = 64 + (63 - lz);
        if (lz == 0) {
            top64 = c1;
            next64 = c0;
            tail_sticky = (c0 != 0ULL);
        } else {
            top64 = (c1 << lz) | (c0 >> (64 - lz));
            next64 = (c0 << lz);
            tail_sticky = (next64 != 0ULL);
        }
    } else {
        const int lz = __clzll(static_cast<long long>(c0));
        exp_c = 63 - lz;
        top64 = c0 << lz;
        next64 = 0ULL;
        tail_sticky = false;
    }
    return true;
}

// Round exact 148-bit CRT integer * 2^exp_scale ONCE to IEEE-754 binary64 RNE.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double pack_u148_to_double_rne(
    uint64_t c0,
    uint64_t c1,
    uint64_t c2,
    bool neg,
    int32_t exp_scale
) noexcept {
    uint64_t top64 = 0ULL;
    uint64_t next64 = 0ULL;
    int32_t exp_c = 0;
    bool tail_sticky = false;
    if (!normalize_u148(c0, c1, c2, top64, next64, exp_c, tail_sticky)) {
        return 0.0;
    }
    return round_top64_to_double_rne(neg, exp_c + exp_scale, top64, tail_sticky);
}

// Round exact 148-bit CRT integer * 2^exp_scale ONCE to BOTH binary64 fl_RD and fl_RU.
FP64_EMU_DEVICE void pack_u148_to_double_rd_ru(
    uint64_t c0,
    uint64_t c1,
    uint64_t c2,
    bool neg,
    int32_t exp_scale,
    double& out_lo,
    double& out_hi
) noexcept {
    uint64_t top64 = 0ULL;
    uint64_t next64 = 0ULL;
    int32_t exp_c = 0;
    bool tail_sticky = false;
    if (!normalize_u148(c0, c1, c2, top64, next64, exp_c, tail_sticky)) {
        out_lo = 0.0;
        out_hi = 0.0;
        return;
    }
    round_top64_to_double_rd_ru(neg, exp_c + exp_scale, top64, tail_sticky, out_lo, out_hi);
}

// Convert exact 148-bit CRT integer * 2^exp_scale to a valid 106-bit ufp64 double-double
// (respecting IEEE-754 normal/subnormal/overflow range on out_hi/out_lo).
// Error bound derivation: top64 (bits 127..64) and top 42 bits of next64 (bits 63..22) are
// represented identically by out_hi + out_lo (total 106 bits). The discarded tail (bottom 22 bits
// of next64 plus any bits below next64) has magnitude strictly < 2^22 * 2^(exp_total - 127)
// = 2^(exp_total - 105).
FP64_EMU_DEVICE void u148_to_ufp64_dd(
    uint64_t c0,
    uint64_t c1,
    uint64_t c2,
    bool neg,
    int32_t exp_scale,
    ufp64& out_hi,
    ufp64& out_lo,
    uint32_t& band_err_out
) noexcept {
    const ufp64 kZero =
        ufp64::from_raw(::fp64_emu::detail::unpacked::kOne, -::fp64_emu::detail::unpacked::kInf);
    out_hi = kZero;
    out_lo = kZero;
    band_err_out = kErrZero;

    uint64_t top64 = 0ULL;
    uint64_t next64 = 0ULL;
    int32_t exp_c = 0;
    bool tail_sticky = false;
    if (!normalize_u148(c0, c1, c2, top64, next64, exp_c, tail_sticky)) {
        return;
    }

    const int32_t exp_total = exp_c + exp_scale;

    // Subnormal or near-overflow: pack out_hi with exact IEEE-754 rounding and force Kulisch.
    if (exp_total < -1022 || exp_total > 1018) {
        out_hi = ufp64{round_top64_to_double_rne(neg, exp_total, top64, tail_sticky)};
        band_err_out = kErrSentinel;
        return;
    }

    uint64_t hi53 = top64 >> 11;
    const uint64_t rem11 = top64 & 0x7FFULL;
    const bool round_up =
        (rem11 > 0x400ULL) || (rem11 == 0x400ULL && (tail_sticky || ((hi53 & 1ULL) != 0ULL)));
    int32_t exp_hi = exp_total;
    const uint64_t tail53 = (rem11 << 42) | (next64 >> 22);
    auto lo_s = static_cast<int64_t>(tail53);
    if (round_up) {
        ++hi53;
        lo_s -= (1LL << 53);
        if (hi53 == (1ULL << 53)) {
            hi53 >>= 1;
            ++exp_hi;
        }
    }
    if (exp_hi > 1018) {
        out_hi = ufp64::from_raw(
            neg ? -::fp64_emu::detail::unpacked::kOne : ::fp64_emu::detail::unpacked::kOne,
            ::fp64_emu::detail::unpacked::kInf
        );
        band_err_out = kErrSentinel;
        return;
    }
    const int64_t hi_m = neg ? -static_cast<int64_t>(hi53 << 8) : static_cast<int64_t>(hi53 << 8);
    out_hi = ufp64::from_raw(hi_m, static_cast<float>(exp_hi));
    band_err_out = err_bound_pow2(exp_total - 105);
    if (lo_s != 0LL) {
        const bool lo_neg = neg ^ (lo_s < 0);
        const uint64_t lo_abs =
            (lo_s < 0) ? static_cast<uint64_t>(-lo_s) : static_cast<uint64_t>(lo_s);
        const int lz_l = __clzll(static_cast<long long>(lo_abs));
        const int32_t lo_exp = exp_total - 42 - lz_l;
        if (lo_exp >= -1022) {
            const uint64_t lo_m_u = lo_abs << (lz_l - 3);
            out_lo = ufp64::from_raw(
                lo_neg ? -static_cast<int64_t>(lo_m_u) : static_cast<int64_t>(lo_m_u),
                static_cast<float>(lo_exp)
            );
        } else {
            band_err_out = kErrSentinel;
        }
    }
}

// Check if 106-bit DD (hi, lo) with sound running error bound |(hi + lo) - S_exact| <= E(cell_err)
// is mathematically guaranteed to round to the exact IEEE-754 binary64 RNE value fl(A * B).
//
// Derivation:
//   1. Requiring hi.exp < 1019 and lo.exp < 1019 guarantees Knuth TwoSum (hi, lo) -> (s, r)
//      cannot overflow, so s + r == hi + lo identically (Boldo-Graillat-Muller holds under
//      gradual underflow). Hence S_exact = s + r + delta with |delta| <= E(cell_err).
//   2. If s == 0, then hi + lo == 0 (IEEE-754 RNE add produces 0 iff exact sum is 0); thus
#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace detail
}  // namespace fp64_emu::dgemm_tc

#endif  // FP64_EMU_DETAIL_DGEMM_TC_CRT_CUH
