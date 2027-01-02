#ifndef FP64_EMU_DETAIL_MATH_CR_MPF_BESSEL_CUH
#define FP64_EMU_DETAIL_MATH_CR_MPF_BESSEL_CUH

// Correctly rounded 0-ULP IEEE-754 RNE MPF cold paths for all 8 CUDA libm Bessel functions:
//   cyl_bessel_i0, cyl_bessel_i1, j0, j1, y0, y1, jn, yn.
// Zero FP64 SASS; host == device bit-identical; compact local stack & zero by-value mpf_val copies.

#include <fp64_emu/detail/math/cr_mpf_exp_log.cuh>
#include <fp64_emu/detail/math/cr_mpf_trig.cuh>
#include <fp64_emu/detail/math/mpf.cuh>

#include <cstdint>

namespace fp64_emu::detail::math::cr {

#if defined(__CUDACC__) || defined(__CUDA__)
    #define FP64_EMU_MPF_BESSEL_CONST __device__ static constexpr
#else
    #define FP64_EMU_MPF_BESSEL_CONST inline constexpr
#endif

FP64_EMU_MPF_BESSEL_CONST mpf_const::const512 kEulerGamma512 = {
    {0xE43B4673D74BAFEAULL,
     0x1056AE9132135A08ULL,
     0xD0649CCB621057D1ULL,
     0x8E4B59FA03A9F0EEULL,
     0x0C03DF34709AFFBDULL,
     0xA1CECC3AF65CC019ULL,
     0xD1BE3F810152CB56ULL,
     0x93C467E37DB0C7A4ULL},
    -1,
    false
};

#undef FP64_EMU_MPF_BESSEL_CONST

// ============================================================================
// Modified Bessel I0(x), I1(x) (x > 0, order in {0, 1})
// ============================================================================

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_bessel_i_eval(mp::mpf_val& dst, uint64_t ax, int order, int n) noexcept {
    mp::mpf_val x{};
    mp::mpf_from_bits(x, ax, n);
    // Asymptotic accuracy ~ 2.885 * x bits; power series has all positive terms (0 cancellation).
    uint64_t thresh_u = (n <= 2) ? 52ULL : ((n <= 4) ? 100ULL : 185ULL);
    mp::mpf_val thresh{};
    mp::mpf_from_u64(thresh, thresh_u, n);

    if (mp::mpf_cmp_abs(x, thresh) < 0) {
        // I_nu(x) = (x/2)^nu * sum_{k>=0} (x^2/4)^k / (k! (k+nu)!)
        mp::mpf_val z{}, term{}, sum{};
        mp::mpf_sqr(z, x);
        mp::mpf_ldexp_inplace(z, -2);
        if (order == 0) {
            mp::mpf_set_one(term, n, false);
        } else {
            mp::mpf_copy(term, x);
            mp::mpf_ldexp_inplace(term, -1);
        }
        mp::mpf_copy(sum, term);
        const int32_t stop_bits = 64 * n + 10;
        for (uint32_t k = 1u; k < 600u; ++k) {
            mp::mpf_mul(term, term, z);
            mp::mpf_div_u32(term, term, k);
            mp::mpf_div_u32(term, term, k + static_cast<uint32_t>(order));
            mp::mpf_add(sum, sum, term);
            if (term.zero || term.exp < sum.exp - stop_bits) break;
        }
        mp::mpf_copy(dst, sum);
        return;
    }

    // Asymptotic: I_nu(x) = exp(x) / sqrt(2*pi*x) * sum_{k>=0} a_k / (8x)^k.
    mp::mpf_val inv8x{}, term{}, sum{}, tmp{};
    mp::mpf_copy(inv8x, x);
    mp::mpf_ldexp_inplace(inv8x, 3);
    mp::mpf_rcp(inv8x, inv8x);
    mp::mpf_set_one(term, n, false);
    mp::mpf_set_one(sum, n, false);
    const int64_t m4 = (order == 0) ? 0LL : 4LL;
    const int32_t stop_bits = 64 * n + 10;
    int32_t prev_exp = 1000000;
    for (uint32_t k = 1u; k < 400u; ++k) {
        int64_t odd = 2LL * static_cast<int64_t>(k) - 1LL;
        int64_t num = odd * odd - m4;
        bool neg_num = (num < 0LL);
        auto unum = static_cast<uint64_t>(neg_num ? -num : num);
        mp::mpf_mul_u64(term, term, unum);
        if (neg_num) mp::mpf_neg_inplace(term);
        mp::mpf_mul(term, term, inv8x);
        mp::mpf_div_u32(term, term, k);
        if (!term.zero && term.exp > prev_exp) break;
        prev_exp = term.exp;
        mp::mpf_add(sum, sum, term);
        if (term.zero || term.exp < sum.exp - stop_bits) break;
    }
    // Multiply by exp(x) / sqrt(2*pi*x).
    mpf_exp_core(tmp, x);
    mp::mpf_mul(sum, sum, tmp);
    mp::mpf_from_const(tmp, mpf_const::kPi, n);
    mp::mpf_mul(tmp, tmp, x);
    mp::mpf_ldexp_inplace(tmp, 1);
    mp::mpf_sqrt(tmp, tmp);
    mp::mpf_div(dst, sum, tmp);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double cyl_bessel_i0_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == kInf) return mp::bits_to_f64(kInf);
    if (ax == 0ULL) return 1.0;
    if (ax >= 0x4086580000000000ULL) return mp::bits_to_f64(kInf);  // |x| >= 715.0 overflows

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_bessel_i_eval(val, ax, 0, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 26) : (1ULL << 30);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double cyl_bessel_i1_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == kInf) return mp::bits_to_f64((neg ? (1ULL << 63) : 0ULL) | kInf);
    if (ax == 0ULL) return x;
    if (ax >= 0x4086580000000000ULL) return mp::bits_to_f64((neg ? (1ULL << 63) : 0ULL) | kInf);

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_bessel_i_eval(val, ax, 1, n);
        val.neg = neg;
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 26) : (1ULL << 30);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

// ============================================================================
// Bessel J0, J1, Y0, Y1 (x > 0, order in {0, 1})
// ============================================================================

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_bessel_jy01_series(mp::mpf_val& dst, uint64_t ax, int order, bool is_y, int n) noexcept {
    mp::mpf_val x{}, z{}, term{}, j_sum{}, y_sum{}, H{}, tmp{};
    mp::mpf_from_bits(x, ax, n);
    mp::mpf_sqr(z, x);
    mp::mpf_ldexp_inplace(z, -2);
    mp::mpf_neg_inplace(z);  // z = -x^2 / 4

    if (order == 0) {
        mp::mpf_set_one(term, n, false);
        mp::mpf_set_one(j_sum, n, false);
        mp::mpf_set_zero(y_sum, n, false);
        mp::mpf_set_zero(H, n, false);
    } else {
        mp::mpf_copy(term, x);
        mp::mpf_ldexp_inplace(term, -1);
        mp::mpf_copy(j_sum, term);
        mp::mpf_copy(y_sum, term);  // k=0: H_0 + H_1 = 1
        mp::mpf_set_one(H, n, false);
    }
    int32_t max_exp = term.exp;
    const int32_t stop_bits = 64 * n + 12;
    for (uint32_t k = 1u; k < 700u; ++k) {
        mp::mpf_mul(term, term, z);
        mp::mpf_div_u32(term, term, k);
        mp::mpf_div_u32(term, term, k + static_cast<uint32_t>(order));
        mp::mpf_add(j_sum, j_sum, term);
        if (!term.zero && term.exp > max_exp) max_exp = term.exp;
        if (is_y) {
            if (order == 0) {
                mp::mpf_set_one(tmp, n, false);
                mp::mpf_div_u32(tmp, tmp, k);
                mp::mpf_add(H, H, tmp);
                mp::mpf_mul(tmp, term, H);
                mp::mpf_add(y_sum, y_sum, tmp);
            } else {
                mp::mpf_copy(tmp, H);
                mp::mpf_set_one(dst, n, false);
                mp::mpf_div_u32(dst, dst, k + 1u);
                mp::mpf_add(H, H, dst);
                mp::mpf_add(tmp, tmp, H);
                mp::mpf_mul(tmp, term, tmp);
                mp::mpf_add(y_sum, y_sum, tmp);
            }
        }
        if (term.zero || term.exp < max_exp - stop_bits) break;
    }
    if (!is_y) {
        mp::mpf_copy(dst, j_sum);
        return;
    }
    // Y_0(x) = (2/pi)*((ln(x/2) + gamma)*J_0 - y_sum)
    // Y_1(x) = (2/pi)*((ln(x/2) + gamma)*J_1 - 1/x) - (1/pi)*y_sum
    mp::mpf_copy(tmp, x);
    mp::mpf_ldexp_inplace(tmp, -1);
    mpf_log_core(H, tmp);
    mp::mpf_from_const512(tmp, kEulerGamma512, n);
    mp::mpf_add(H, H, tmp);
    mp::mpf_mul(H, H, j_sum);
    if (order == 0) {
        mp::mpf_sub(H, H, y_sum);
        mp::mpf_from_const(tmp, mpf_const::kTwoOverPi, n);
        mp::mpf_mul(dst, tmp, H);
    } else {
        mp::mpf_rcp(tmp, x);
        mp::mpf_sub(H, H, tmp);
        mp::mpf_from_const(tmp, mpf_const::kTwoOverPi, n);
        mp::mpf_mul(H, tmp, H);
        mp::mpf_from_const(tmp, mpf_const::kOneOverPi, n);
        mp::mpf_mul(y_sum, tmp, y_sum);
        mp::mpf_sub(dst, H, y_sum);
    }
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_bessel_jy01_hankel(mp::mpf_val& dst, uint64_t ax, int order, bool is_y, int n) noexcept {
    mp::mpf_val x{}, inv8x{}, term{}, P{}, Q{}, s_val{}, c_val{};
    mp::mpf_from_bits(x, ax, n);
    mp::mpf_copy(inv8x, x);
    mp::mpf_ldexp_inplace(inv8x, 3);
    mp::mpf_rcp(inv8x, inv8x);
    mp::mpf_set_one(term, n, false);
    mp::mpf_set_one(P, n, false);
    mp::mpf_set_zero(Q, n, false);
    const int64_t m4 = (order == 0) ? 0LL : 4LL;
    const int32_t stop_bits = 64 * n + 10;
    int32_t prev_exp = 1000000;
    for (uint32_t k = 1u; k < 400u; ++k) {
        int64_t odd = 2LL * static_cast<int64_t>(k) - 1LL;
        int64_t num = m4 - odd * odd;
        bool neg_num = (num < 0LL);
        auto unum = static_cast<uint64_t>(neg_num ? -num : num);
        mp::mpf_mul_u64(term, term, unum);
        if (neg_num) mp::mpf_neg_inplace(term);
        mp::mpf_mul(term, term, inv8x);
        mp::mpf_div_u32(term, term, k);
        if (!term.zero && term.exp > prev_exp) break;
        prev_exp = term.exp;
        bool flip = ((k >> 1) & 1u) != 0u;
        if ((k & 1u) != 0u) {
            if (flip) {
                mp::mpf_sub(Q, Q, term);
            } else {
                mp::mpf_add(Q, Q, term);
            }
        } else {
            if (flip) {
                mp::mpf_sub(P, P, term);
            } else {
                mp::mpf_add(P, P, term);
            }
        }
        if (term.zero || term.exp < -stop_bits) break;
    }

    mpf_eval_trig(ax, n, true, true, s_val, c_val);
    mp::mpf_val ca{}, sa{};
    if (order == 0 && !is_y) {
        mp::mpf_add(ca, P, Q);
        mp::mpf_sub(sa, P, Q);
    } else if (order == 1 && is_y) {
        mp::mpf_add(ca, P, Q);
        mp::mpf_neg_inplace(ca);
        mp::mpf_sub(sa, Q, P);
    } else {
        mp::mpf_sub(ca, Q, P);
        mp::mpf_add(sa, P, Q);
    }
    mp::mpf_mul(ca, ca, c_val);
    mp::mpf_mul(sa, sa, s_val);
    mp::mpf_add(ca, ca, sa);

    mp::mpf_from_const(sa, mpf_const::kPi, n);
    mp::mpf_mul(sa, sa, x);
    mp::mpf_sqrt(sa, sa);
    mp::mpf_div(dst, ca, sa);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_bessel_jy01_eval(mp::mpf_val& dst, uint64_t ax, int order, bool is_y, int n) noexcept {
    // Crossover: series loses ~1.44*x bits, Hankel gives ~2.88*x bits.
    // n=2: 30 (>=84b both sides), n=4: 65 (>=162b), n=8: 140 (>=310b).
    const uint64_t thresh_bits = (n <= 2) ? 0x403E000000000000ULL                // 30.0
                                          : ((n <= 4) ? 0x4050400000000000ULL    // 65.0
                                                      : 0x4061800000000000ULL);  // 140.0
    if (ax < thresh_bits) {
        mpf_bessel_jy01_series(dst, ax, order, is_y, n);
    } else {
        mpf_bessel_jy01_hankel(dst, ax, order, is_y, n);
    }
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double j0_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == kInf) return 0.0;
    if (ax == 0ULL) return 1.0;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_bessel_jy01_eval(val, ax, 0, false, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 32) : (1ULL << 36);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double j1_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == kInf) return 0.0;
    if (ax == 0ULL) return x;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_bessel_jy01_eval(val, ax, 1, false, n);
        if (neg && !val.zero) val.neg = !val.neg;
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 32) : (1ULL << 36);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double y0_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return mp::bits_to_f64((1ULL << 63) | kInf);
    if (neg) return mp::bits_to_f64(kQNaN);
    if (ax == kInf) return 0.0;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_bessel_jy01_eval(val, ax, 0, true, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 32) : (1ULL << 36);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double y1_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return mp::bits_to_f64((1ULL << 63) | kInf);
    if (neg) return mp::bits_to_f64(kQNaN);
    if (ax == kInf) return 0.0;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_bessel_jy01_eval(val, ax, 1, true, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 32) : (1ULL << 36);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

// ============================================================================
// Integer-order Bessel Jn(order, x), Yn(order, x)
// ============================================================================

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_yn_eval(mp::mpf_val& dst, int order, uint64_t ax, int n) noexcept {
    // Upward recurrence Y_{k+1}(x) = (2k/x)*Y_k(x) - Y_{k-1}(x) is always stable for x > 0.
    mp::mpf_val y_buf0{}, y_buf1{}, inv_x{}, tmp{};
    mp::mpf_val* y_prev = &y_buf0;
    mp::mpf_val* y_curr = &y_buf1;
    mpf_bessel_jy01_eval(*y_prev, ax, 0, true, n);
    mpf_bessel_jy01_eval(*y_curr, ax, 1, true, n);
    mp::mpf_from_bits(inv_x, ax, n);
    mp::mpf_rcp(inv_x, inv_x);
    for (int k = 1; k < order; ++k) {
        mp::mpf_mul_u64(tmp, inv_x, 2ULL * static_cast<uint64_t>(k));
        mp::mpf_mul(tmp, tmp, *y_curr);
        mp::mpf_sub(*y_prev, tmp, *y_prev);
        mp::mpf_val* sw = y_prev;
        y_prev = y_curr;
        y_curr = sw;
        // Stop early if |Y_k| already far exceeds DBL_MAX (monotonic growth in k once |Y_k| large).
        if (!y_curr->zero && y_curr->exp > 1100 && k > 2) break;
    }
    mp::mpf_copy(dst, *y_curr);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_jn_upward(mp::mpf_val& dst, int order, uint64_t ax, int n) noexcept {
    mp::mpf_val x{}, j_buf0{}, j_buf1{}, inv_x{}, tmp{};
    mp::mpf_from_bits(x, ax, n);
    mp::mpf_val* j_prev = &j_buf0;
    mp::mpf_val* j_curr = &j_buf1;
    mpf_bessel_jy01_eval(*j_prev, ax, 0, false, n);
    mpf_bessel_jy01_eval(*j_curr, ax, 1, false, n);
    mp::mpf_rcp(inv_x, x);
    for (int k = 1; k < order; ++k) {
        mp::mpf_mul_u64(tmp, inv_x, 2ULL * static_cast<uint64_t>(k));
        mp::mpf_mul(tmp, tmp, *j_curr);
        mp::mpf_sub(*j_prev, tmp, *j_prev);
        mp::mpf_val* sw = j_prev;
        j_prev = j_curr;
        j_curr = sw;
    }
    mp::mpf_copy(dst, *j_curr);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_jn_series(mp::mpf_val& dst, int order, uint64_t ax, int n) noexcept {
    mp::mpf_val half_x{}, term{}, sum{}, z{};
    mp::mpf_from_bits(half_x, ax, n);
    mp::mpf_ldexp_inplace(half_x, -1);
    mp::mpf_set_one(term, n, false);
    for (int i = 1; i <= order; ++i) {
        mp::mpf_mul(term, term, half_x);
        mp::mpf_div_u32(term, term, static_cast<uint32_t>(i));
        if (term.zero || term.exp < -1120) {
            mp::mpf_set_zero(dst, n, false);
            return;
        }
    }
    mp::mpf_copy(sum, term);
    mp::mpf_sqr(z, half_x);
    mp::mpf_neg_inplace(z);
    int32_t max_exp = term.exp;
    const int32_t stop_bits = 64 * n + 12;
    for (uint32_t k = 1u; k < 600u; ++k) {
        mp::mpf_mul(term, term, z);
        mp::mpf_div_u32(term, term, k);
        mp::mpf_div_u32(term, term, static_cast<uint32_t>(order) + k);
        mp::mpf_add(sum, sum, term);
        if (!term.zero && term.exp > max_exp) max_exp = term.exp;
        if (term.zero || term.exp < max_exp - stop_bits) break;
    }
    mp::mpf_copy(dst, sum);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_jn_miller(mp::mpf_val& dst, int order, uint64_t ax, int n) noexcept {
    int M = order + 40 + 16 * n;
    int extra = 2 * n;
    if (order > 200) M += (order / 8) + extra * 4;
    mp::mpf_val inv_x{}, f_buf0{}, f_buf1{}, saved{}, tmp{};
    mp::mpf_from_bits(inv_x, ax, n);
    mp::mpf_rcp(inv_x, inv_x);
    mp::mpf_val* f_next = &f_buf0;
    mp::mpf_val* f_curr = &f_buf1;
    mp::mpf_set_zero(*f_next, n, false);
    mp::mpf_set_one(*f_curr, n, false);
    mp::mpf_set_zero(saved, n, false);
    int32_t saved_shift = 0;
    bool have_saved = false;
    for (int k = M; k >= 1; --k) {
        if (k == order) {
            mp::mpf_copy(saved, *f_curr);
            have_saved = true;
            saved_shift = 0;
        }
        mp::mpf_mul_u64(tmp, inv_x, 2ULL * static_cast<uint64_t>(k));
        mp::mpf_mul(tmp, tmp, *f_curr);
        mp::mpf_sub(*f_next, tmp, *f_next);
        mp::mpf_val* sw = f_next;
        f_next = f_curr;
        f_curr = sw;
        if (!f_curr->zero && (f_curr->exp > 500 || f_curr->exp < -500)) {
            int32_t sh = f_curr->exp;
            mp::mpf_ldexp_inplace(*f_curr, -sh);
            mp::mpf_ldexp_inplace(*f_next, -sh);
            if (have_saved) saved_shift -= sh;
        }
    }
    mp::mpf_val ref{};
    if (!f_curr->zero && (f_next->zero || f_curr->exp >= f_next->exp)) {
        mpf_bessel_jy01_eval(ref, ax, 0, false, n);
        mp::mpf_div(tmp, saved, *f_curr);
    } else {
        mpf_bessel_jy01_eval(ref, ax, 1, false, n);
        mp::mpf_div(tmp, saved, *f_next);
    }
    mp::mpf_mul(dst, tmp, ref);
    mp::mpf_ldexp_inplace(dst, saved_shift);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_jn_eval(mp::mpf_val& dst, int order, uint64_t ax, int n) noexcept {
    mp::mpf_val x{}, ord_m{};
    mp::mpf_from_bits(x, ax, n);
    mp::mpf_from_u64(ord_m, static_cast<uint64_t>(order), n);
    if (mp::mpf_cmp_abs(x, ord_m) > 0) {
        mpf_jn_upward(dst, order, ax, n);
        return;
    }
    const uint64_t lim_bits = (n <= 2) ? 0x4038000000000000ULL                // 24.0
                                       : ((n <= 4) ? 0x404B800000000000ULL    // 55.0
                                                   : 0x405E000000000000ULL);  // 120.0
    if (ax <= lim_bits || order <= 64) {
        mpf_jn_series(dst, order, ax, n);
    } else {
        mpf_jn_miller(dst, order, ax, n);
    }
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double jn_exact_rne(int order, double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg_x = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (order == 0) return j0_exact_rne(x);
    if (order == 1) return j1_exact_rne(x);
    if (order == -1) return mp::f64_neg(j1_exact_rne(x));
    bool neg_ord = (order < 0);
    // Avoid INT_MIN UB by computing in uint32_t.
    uint32_t uord = neg_ord ? (0u - static_cast<uint32_t>(order)) : static_cast<uint32_t>(order);
    bool flip_sign = ((uord & 1u) != 0u) && (neg_ord != neg_x);
    if (ax == kInf) return 0.0;
    if (ax == 0ULL) return mp::bits_to_f64(flip_sign ? (1ULL << 63) : 0ULL);
    if (uord > 1000000u) {
        // For huge order >> x, J_n(x) underflows to 0 whenever |x| < 2^(floor(log2(uord)) - 1) <=
        // uord / 2.
        auto ax_exp = static_cast<int32_t>(ax >> 52) - 1023;
        int32_t ord_exp = 31 - detail::ptx::clz32(uord);
        if (ax_exp < ord_exp - 1) {
            return mp::bits_to_f64(flip_sign ? (1ULL << 63) : 0ULL);
        }
    }
    int pos_ord = static_cast<int>(uord);
    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_jn_eval(val, pos_ord, ax, n);
        if (flip_sign && !val.zero) val.neg = !val.neg;
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 32) : (1ULL << 36);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double yn_exact_rne(int order, double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg_x = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (order == 0) return y0_exact_rne(x);
    if (order == 1) return y1_exact_rne(x);
    bool neg_ord = (order < 0);
    uint32_t uord = neg_ord ? (0u - static_cast<uint32_t>(order)) : static_cast<uint32_t>(order);
    bool flip_sign = neg_ord && ((uord & 1u) != 0u);
    if (ax == 0ULL) return mp::bits_to_f64((flip_sign ? 0ULL : (1ULL << 63)) | kInf);
    if (neg_x) return mp::bits_to_f64(kQNaN);
    if (ax == kInf) return 0.0;
    if (order == -1) return mp::f64_neg(y1_exact_rne(x));

    int pos_ord = static_cast<int>(uord);
    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_yn_eval(val, pos_ord, ax, n);
        if (flip_sign && !val.zero) val.neg = !val.neg;
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 32) : (1ULL << 36);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

}  // namespace fp64_emu::detail::math::cr

#endif  // FP64_EMU_DETAIL_MATH_CR_MPF_BESSEL_CUH
