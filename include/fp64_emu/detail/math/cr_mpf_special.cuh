#ifndef FP64_EMU_DETAIL_MATH_CR_MPF_SPECIAL_CUH
#define FP64_EMU_DETAIL_MATH_CR_MPF_SPECIAL_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/math/cr_exact_algebraic.cuh>
#include <fp64_emu/detail/math/cr_mpf_exp_log.cuh>
#include <fp64_emu/detail/math/cr_mpf_trig.cuh>
#include <fp64_emu/detail/math/mpf.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>

#include <cstdint>

// Certified Ziv-escalating correctly-rounded IEEE-754 RNE routines (0 FP64 SASS, identical host &
// device) for hyperbolic, inverse hyperbolic, error, normal CDF, and gamma functions:
//   sinh, cosh, tanh, asinh, acosh, atanh, erf, erfc, normcdf, erfinv, erfcinv, lgamma, tgamma.
// Last-level precision rationale (Table Maker's Dilemma):
//   - All univariate special functions in this file escalate up to 8 limbs (512 bits), exceeding
//     binary64 worst-case TMD runs (~159 bits for algebraic/elementary/erf/gamma) with > 300 bits
//     headroom after reduction and asymptotic/Taylor rounding.

namespace fp64_emu::detail::math::cr {

// ============================================================================
// Hyperbolic & Inverse Hyperbolic
// ============================================================================

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_sinh_eval(mp::mpf_val& dst, uint64_t ax, bool neg, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_bits(mx, ax, n);
    mp::mpf_val y{};
    mpf_expm1_core(y, mx);
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_val two{};
    mp::mpf_from_u64(two, 2ULL, n);
    mp::mpf_val num{};
    mp::mpf_add(num, y, two);
    mp::mpf_mul(num, y, num);
    mp::mpf_val den{};
    mp::mpf_add(den, y, one);
    mp::mpf_div(dst, num, den);
    mp::mpf_ldexp_inplace(dst, -1);
    dst.neg = neg;
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_cosh_eval(mp::mpf_val& dst, uint64_t ax, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_bits(mx, ax, n);
    mp::mpf_val e{};
    mpf_exp_core(e, mx);
    mp::mpf_val inv_e{};
    mp::mpf_rcp(inv_e, e);
    mp::mpf_add(dst, e, inv_e);
    mp::mpf_ldexp_inplace(dst, -1);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_tanh_eval(mp::mpf_val& dst, uint64_t ax, bool neg, int n) noexcept {
    mp::mpf_val two_x{};
    mp::mpf_from_bits(two_x, ax, n);
    mp::mpf_ldexp_inplace(two_x, 1);
    mp::mpf_val y{};
    mpf_expm1_core(y, two_x);
    mp::mpf_val two{};
    mp::mpf_from_u64(two, 2ULL, n);
    mp::mpf_val den{};
    mp::mpf_add(den, y, two);
    mp::mpf_div(dst, y, den);
    dst.neg = neg;
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_asinh_eval(mp::mpf_val& dst, uint64_t ax, bool neg, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_bits(mx, ax, n);
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_val x2{};
    mp::mpf_sqr(x2, mx);
    mp::mpf_val tmp{};
    mp::mpf_add(tmp, one, x2);
    mp::mpf_sqrt(tmp, tmp);
    mp::mpf_add(tmp, one, tmp);
    mp::mpf_div(tmp, x2, tmp);
    mp::mpf_val arg{};
    mp::mpf_add(arg, mx, tmp);
    mpf_log1p_core(dst, arg);
    dst.neg = neg;
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_acosh_eval(mp::mpf_val& dst, uint64_t bx, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_bits(mx, bx, n);
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_val two{};
    mp::mpf_from_u64(two, 2ULL, n);
    mp::mpf_val d{};
    mp::mpf_sub(d, mx, one);
    mp::mpf_val tmp{};
    mp::mpf_add(tmp, d, two);
    mp::mpf_mul(tmp, d, tmp);
    mp::mpf_sqrt(tmp, tmp);
    mp::mpf_val arg{};
    mp::mpf_add(arg, d, tmp);
    mpf_log1p_core(dst, arg);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_atanh_eval(mp::mpf_val& dst, uint64_t ax, bool neg, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_bits(mx, ax, n);
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_val num{};
    mp::mpf_copy(num, mx);
    mp::mpf_ldexp_inplace(num, 1);
    mp::mpf_val den{};
    mp::mpf_sub(den, one, mx);
    mp::mpf_val arg{};
    mp::mpf_div(arg, num, den);
    mpf_log1p_core(dst, arg);
    mp::mpf_ldexp_inplace(dst, -1);
    dst.neg = neg;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double sinh_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL || ax == kInf) return x;
    if (ax >= 0x408633CE8FB9F87EULL) {
        return mp::bits_to_f64((neg ? (1ULL << 63) : 0ULL) | kInf);
    }

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_sinh_eval(val, ax, neg, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double cosh_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return 1.0;
    if (ax == kInf || ax >= 0x408633CE8FB9F87EULL) return mp::bits_to_f64(kInf);

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_cosh_eval(val, ax, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double tanh_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return x;
    if (ax >= 0x4034000000000000ULL) return neg ? -1.0 : 1.0;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_tanh_eval(val, ax, neg, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double asinh_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL || ax == kInf) return x;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_asinh_eval(val, ax, neg, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double acosh_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    constexpr uint64_t kOne = 0x3FF0000000000000ULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if ((bx & 0x7FFFFFFFFFFFFFFFULL) > kInf) return mp::bits_to_f64(kQNaN);
    if ((bx >> 63) != 0ULL || bx < kOne) return mp::bits_to_f64(kQNaN);
    if (bx == kOne) return 0.0;
    if (bx == kInf) return x;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_acosh_eval(val, bx, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double atanh_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kOne = 0x3FF0000000000000ULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kOne) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return x;
    if (ax == kOne) return mp::bits_to_f64((neg ? (1ULL << 63) : 0ULL) | kInf);

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_atanh_eval(val, ax, neg, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

// ============================================================================
// Error Functions & Normal CDF: erf, erfc, normcdf, erfinv, erfcinv
// ============================================================================

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_erf_series_pos(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    mp::mpf_val x2{};
    mp::mpf_sqr(x2, x);
    mp::mpf_val two_x2{};
    mp::mpf_copy(two_x2, x2);
    mp::mpf_ldexp_inplace(two_x2, 1);
    mp::mpf_val sum{};
    mp::mpf_copy(sum, x);
    mp::mpf_val term{};
    mp::mpf_copy(term, x);
    const int32_t prec_bits = 64 * n + 8;
    for (uint32_t k = 1u; k < 600u; ++k) {
        mp::mpf_mul(term, term, two_x2);
        mp::mpf_div_u32(term, term, 2u * k + 1u);
        mp::mpf_add(sum, sum, term);
        if (term.zero || term.exp < sum.exp - prec_bits) break;
    }
    mp::mpf_neg_inplace(x2);
    mp::mpf_val ex{};
    mpf_exp_core(ex, x2);
    mp::mpf_val c{};
    mp::mpf_from_const(c, mpf_const::kTwoOverSqrtPi, n);
    mp::mpf_val scale{};
    mp::mpf_mul(scale, c, ex);
    mp::mpf_mul(dst, scale, sum);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_erfcx_cf_pos(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    // Even-contracted continued fraction for sqrt(pi) * x * erfcx(x):
    //   z / (z + 1 - 1*2 / (z + 5 - 3*4 / (z + 9 - ...))), z = 2 * x^2.
    // Pointer-swapped 3-term recurrence: zero divisions in the loop, zero struct copies.
    int n = x.n;
    mp::mpf_val z{};
    mp::mpf_sqr(z, x);
    mp::mpf_ldexp_inplace(z, 1);  // z = 2 * x^2

    mp::mpf_val p_buf0{}, p_buf1{}, q_buf0{}, q_buf1{}, t1{}, t2{};
    mp::mpf_val* p_m2 = &p_buf0;
    mp::mpf_val* p_m1 = &p_buf1;
    mp::mpf_val* q_m2 = &q_buf0;
    mp::mpf_val* q_m1 = &q_buf1;
    mp::mpf_set_zero(*p_m2, n, false);
    mp::mpf_copy(*p_m1, z);
    mp::mpf_set_one(*q_m2, n, false);
    mp::mpf_add(*q_m1, z, *q_m2);

    // Upper bound on log2(det): D_k = z * prod_{j=1}^k (2j-1)*(2j), using exact bit width (0
    // calls).
    int64_t det_bits = static_cast<int64_t>(z.exp) + 1LL;
    const int64_t stop_bits = 64LL * static_cast<int64_t>(n) + 16LL;
    for (uint32_t k = 1u; k < 400u; ++k) {
        mp::mpf_from_u64(t2, 4ULL * static_cast<uint64_t>(k) + 1ULL, n);
        mp::mpf_add(t1, z, t2);  // t1 = b_k = z + 4k + 1
        uint64_t ak = (2ULL * static_cast<uint64_t>(k) - 1ULL) * (2ULL * static_cast<uint64_t>(k));

        // p_next = b_k * p_m1 - a_k * p_m2 into *p_m2, then swap pointers.
        mp::mpf_mul_u64(t2, *p_m2, ak);
        mp::mpf_mul(*p_m2, t1, *p_m1);
        mp::mpf_sub(*p_m2, *p_m2, t2);
        mp::mpf_val* tmp_p = p_m1;
        p_m1 = p_m2;
        p_m2 = tmp_p;

        // q_next = b_k * q_m1 - a_k * q_m2 into *q_m2, then swap pointers.
        mp::mpf_mul_u64(t2, *q_m2, ak);
        mp::mpf_mul(*q_m2, t1, *q_m1);
        mp::mpf_sub(*q_m2, *q_m2, t2);
        mp::mpf_val* tmp_q = q_m1;
        q_m1 = q_m2;
        q_m2 = tmp_q;

        // Conservative integer ceil(log2(ak)) (zero FP/libm calls):
        int32_t ab = 0;
        for (uint64_t v = ak; v != 0ULL; v >>= 1) ++ab;
        det_bits += static_cast<int64_t>(ab);

        if (q_m1->exp > 1000000 || q_m1->exp < -1000000) {
            int32_t sh = q_m1->exp;
            mp::mpf_ldexp_inplace(*p_m2, -sh);
            mp::mpf_ldexp_inplace(*q_m2, -sh);
            mp::mpf_ldexp_inplace(*p_m1, -sh);
            mp::mpf_ldexp_inplace(*q_m1, -sh);
            det_bits -= 2LL * static_cast<int64_t>(sh);
        }

        if (det_bits <
            static_cast<int64_t>(q_m1->exp) + static_cast<int64_t>(q_m2->exp) - stop_bits) {
            break;
        }
    }
    // f = p_m1 / q_m1 = sqrt(pi) * x * erfcx(x)  =>  erfcx(x) = f / (sqrt(pi) * x).
    mp::mpf_from_const(t1, mpf_const::kOneOverSqrtPi, n);
    mp::mpf_mul(t2, t1, *p_m1);
    mp::mpf_mul(t1, x, *q_m1);
    mp::mpf_div(dst, t2, t1);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_erfc_cf_pos(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    mpf_erfcx_cf_pos(dst, x);
    mp::mpf_val x2{};
    mp::mpf_sqr(x2, x);
    mp::mpf_neg_inplace(x2);
    mp::mpf_val ex{};
    mpf_exp_core(ex, x2);
    mp::mpf_mul(dst, dst, ex);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_erfc_core(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    if (x.zero) {
        mp::mpf_copy(dst, one);
        return;
    }
    bool x_neg = x.neg;
    mp::mpf_val ax{};
    mp::mpf_copy(ax, x);
    mp::mpf_abs_inplace(ax);
    uint64_t kThresh = (n <= 2) ? 4ULL : (n <= 4) ? 6ULL : 8ULL;
    mp::mpf_val thresh{};
    mp::mpf_from_u64(thresh, kThresh, n);
    mp::mpf_val val{};
    if (!x_neg) {
        if (mp::mpf_cmp_abs(ax, thresh) >= 0) {
            mpf_erfc_cf_pos(dst, ax);
            return;
        }
        mpf_erf_series_pos(val, ax);
        mp::mpf_sub(dst, one, val);
        return;
    }
    if (mp::mpf_cmp_abs(ax, thresh) >= 0) {
        mpf_erfc_cf_pos(val, ax);
        mp::mpf_val two{};
        mp::mpf_from_u64(two, 2ULL, n);
        mp::mpf_sub(dst, two, val);
        return;
    }
    mpf_erf_series_pos(val, ax);
    mp::mpf_add(dst, one, val);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_erf_pos(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    if (x.zero) {
        mp::mpf_copy(dst, x);
        return;
    }
    uint64_t kThresh = (n <= 2) ? 4ULL : (n <= 4) ? 6ULL : 8ULL;
    mp::mpf_val thresh{};
    mp::mpf_from_u64(thresh, kThresh, n);
    if (mp::mpf_cmp_abs(x, thresh) >= 0) {
        mp::mpf_val cf{};
        mpf_erfc_cf_pos(cf, x);
        mp::mpf_val one{};
        mp::mpf_set_one(one, n, false);
        mp::mpf_sub(dst, one, cf);
        return;
    }
    mpf_erf_series_pos(dst, x);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_erf_eval(mp::mpf_val& dst, uint64_t ax, bool neg, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_bits(mx, ax, n);
    mpf_erf_pos(dst, mx);
    dst.neg = neg;
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_erfc_eval(mp::mpf_val& dst, double x, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_double(mx, x, n);
    mpf_erfc_core(dst, mx);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_normcdf_eval(mp::mpf_val& dst, double x, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_double(mx, x, n);
    mp::mpf_val inv_sqrt2{};
    mp::mpf_from_const(inv_sqrt2, mpf_const::kInvSqrt2, n);
    mp::mpf_val t{};
    mp::mpf_mul(t, mx, inv_sqrt2);
    mp::mpf_neg_inplace(t);
    mpf_erfc_core(dst, t);
    mp::mpf_ldexp_inplace(dst, -1);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double erf_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return x;
    if (ax >= 0x4018000000000000ULL) return neg ? -1.0 : 1.0;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_erf_eval(val, ax, neg, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 24) : (1ULL << 28);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double erfc_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return 1.0;
    if (neg) {
        if (ax >= 0x4018000000000000ULL) return 2.0;
    } else {
        if (ax >= 0x403B500000000000ULL) return 0.0;
    }

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_erfc_eval(val, x, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 32) : (1ULL << 36);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double normcdf_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return 0.5;
    if (!neg && ax >= 0x4021000000000000ULL) return 1.0;
    if (neg && ax >= 0x4043600000000000ULL) return 0.0;

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_normcdf_eval(val, x, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 32) : (1ULL << 36);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_exact_midpoint_pos(mp::mpf_val& dst, uint64_t lo_bits, int n) noexcept {
    if ((lo_bits >> 52) == 0ULL) {
        mp::mpf_from_u64(dst, (lo_bits << 1) | 1ULL, n);
        mp::mpf_ldexp_inplace(dst, -1075);
        return;
    }
    uint64_t m = 0ULL;
    int32_t e = 0;
    unpack_pos_double(lo_bits, m, e);
    mp::mpf_from_u64(dst, (m << 1) | 1ULL, n);
    mp::mpf_ldexp_inplace(dst, e - 53);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE bool
erfinv_check_mid(uint64_t lo_bits, uint64_t ap, int n, int& dir) noexcept {
    mp::mpf_val y_mid{};
    mpf_exact_midpoint_pos(y_mid, lo_bits, n);
    mp::mpf_val f_mid{};
    mpf_erf_pos(f_mid, y_mid);
    mp::mpf_val mp_ap{};
    mp::mpf_from_bits(mp_ap, ap, n);
    mp::mpf_val diff{};
    mp::mpf_sub(diff, mp_ap, f_mid);
    int32_t err_exp = f_mid.exp - 64 * n + 28;
    if (diff.zero || diff.exp <= err_exp) return false;
    dir = diff.neg ? -1 : 1;
    return true;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE bool
erfcinv_check_mid(uint64_t lo_bits, double p, int n, int& dir) noexcept {
    mp::mpf_val y_mid{};
    mpf_exact_midpoint_pos(y_mid, lo_bits, n);
    mp::mpf_val f_mid{};
    mpf_erfc_core(f_mid, y_mid);
    mp::mpf_val mp_p{};
    mp::mpf_from_double(mp_p, p, n);
    mp::mpf_val diff{};
    mp::mpf_sub(diff, f_mid, mp_p);
    int32_t err_exp = f_mid.exp - 64 * n + 32;
    if (diff.zero || diff.exp <= err_exp) return false;
    dir = diff.neg ? -1 : 1;
    return true;
}

// Core erfinv for 0 < ap < 0.5 (non-recursive).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double erfinv_pos_small_rne(uint64_t ap) noexcept {
    mp::mpf_val mp_p{};
    mp::mpf_from_bits(mp_p, ap, 2);
    mp::mpf_val two_over_sqrt_pi{};
    mp::mpf_from_const(two_over_sqrt_pi, mpf_const::kTwoOverSqrtPi, 2);
    mp::mpf_val y{};
    mp::mpf_div(y, mp_p, two_over_sqrt_pi);
    mp::mpf_val fy{};
    mp::mpf_val tmp{};
    mp::mpf_val ex{};
    mp::mpf_val dfy{};
    mp::mpf_val step{};
    for (int it = 0; it < 8; ++it) {
        mpf_erf_series_pos(fy, y);
        mp::mpf_sub(fy, fy, mp_p);
        mp::mpf_sqr(tmp, y);
        mp::mpf_neg_inplace(tmp);
        mpf_exp_core(ex, tmp);
        mp::mpf_mul(dfy, two_over_sqrt_pi, ex);
        mp::mpf_div(step, fy, dfy);
        mp::mpf_sub(y, y, step);
        if (step.zero || step.exp < y.exp - 108) break;
    }

    double out = 0.0;
    if (FP64_EMU_LIKELY(mp::mpf_try_round_rne(y, 1ULL << 26, out))) return out;

    uint64_t cand = mp::mpf_to_double_bits_rne(y);
    uint64_t lo_bits = cand;
    uint64_t hi_bits = cand;
    mp::mpf_val cand_mpf{};
    mp::mpf_from_bits(cand_mpf, cand, 2);
    if (mp::mpf_cmp(y, cand_mpf) >= 0) {
        hi_bits = cand + 1ULL;
    } else {
        lo_bits = (cand > 0ULL) ? (cand - 1ULL) : 0ULL;
    }
    int dir = 0;
    if (!erfinv_check_mid(lo_bits, ap, 4, dir)) {
        (void)erfinv_check_mid(lo_bits, ap, 8, dir);
    }
    return mp::bits_to_f64((dir > 0) ? hi_bits : lo_bits);
}

// Core erfcinv for 0 < p < 0.5 (non-recursive).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double erfcinv_pos_small_rne(double p) noexcept {
    mp::mpf_val mp_p{};
    mp::mpf_from_double(mp_p, p, 2);
    mp::mpf_val log_p{};
    mpf_log_core(log_p, mp_p);
    mp::mpf_val neg_log_p{};
    mp::mpf_copy(neg_log_p, log_p);
    mp::mpf_neg_inplace(neg_log_p);
    mp::mpf_val y{};
    mp::mpf_sqrt(y, neg_log_p);
    mp::mpf_val two_over_sqrt_pi{};
    mp::mpf_from_const(two_over_sqrt_pi, mpf_const::kTwoOverSqrtPi, 2);

    mp::mpf_val ey{};
    mp::mpf_val g{};
    mp::mpf_val tmp{};
    mp::mpf_val ex{};
    mp::mpf_val deriv{};
    mp::mpf_val step{};
    for (int it = 0; it < 12; ++it) {
        mpf_erfc_core(ey, y);
        mpf_log_core(g, ey);
        mp::mpf_sub(g, g, log_p);
        mp::mpf_sqr(tmp, y);
        mp::mpf_neg_inplace(tmp);
        mpf_exp_core(ex, tmp);
        mp::mpf_mul(deriv, two_over_sqrt_pi, ex);
        mp::mpf_div(deriv, deriv, ey);
        mp::mpf_div(step, g, deriv);
        mp::mpf_add(y, y, step);
        if (step.zero || step.exp < y.exp - 104) break;
    }

    double out = 0.0;
    if (FP64_EMU_LIKELY(mp::mpf_try_round_rne(y, 1ULL << 28, out))) return out;

    uint64_t cand = mp::mpf_to_double_bits_rne(y);
    uint64_t lo_bits = cand;
    uint64_t hi_bits = cand;
    mp::mpf_val cand_mpf{};
    mp::mpf_from_bits(cand_mpf, cand, 2);
    if (mp::mpf_cmp(y, cand_mpf) >= 0) {
        hi_bits = cand + 1ULL;
    } else {
        lo_bits = (cand > 0ULL) ? (cand - 1ULL) : 0ULL;
    }
    int dir = 0;
    if (!erfcinv_check_mid(lo_bits, p, 4, dir)) {
        (void)erfcinv_check_mid(lo_bits, p, 8, dir);
    }
    return mp::bits_to_f64((dir > 0) ? hi_bits : lo_bits);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double erfinv_exact_rne(double p) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bp = mp::f64_to_bits(p);
    bool neg = (bp >> 63) != 0ULL;
    uint64_t ap = bp & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kOne = 0x3FF0000000000000ULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ap > kOne) return mp::bits_to_f64(kQNaN);
    if (ap == 0ULL) return p;
    if (ap == kOne) return mp::bits_to_f64((neg ? (1ULL << 63) : 0ULL) | kInf);

    double r = (ap >= 0x3FE0000000000000ULL)
                   ? erfcinv_pos_small_rne(mp::bits_to_f64(mp::f64_sub_bits(kOne, ap)))
                   : erfinv_pos_small_rne(ap);
    return neg ? mp::f64_neg(r) : r;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double erfcinv_exact_rne(double p) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bp = mp::f64_to_bits(p);
    constexpr uint64_t kOne = 0x3FF0000000000000ULL;
    constexpr uint64_t kTwo = 0x4000000000000000ULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if ((bp & 0x7FFFFFFFFFFFFFFFULL) > kInf) return mp::bits_to_f64(kQNaN);
    if ((bp & 0x7FFFFFFFFFFFFFFFULL) == 0ULL) return mp::bits_to_f64(kInf);
    if ((bp >> 63) != 0ULL || bp > kTwo) return mp::bits_to_f64(kQNaN);
    if (bp == kTwo) return mp::bits_to_f64((1ULL << 63) | kInf);
    if (bp == kOne) return 0.0;

    if (bp > kOne) {
        if (bp <= 0x3FF8000000000000ULL) {
            return mp::f64_neg(erfinv_pos_small_rne(mp::f64_sub_bits(bp, kOne)));
        }
        return mp::f64_neg(erfcinv_pos_small_rne(mp::bits_to_f64(mp::f64_sub_bits(kTwo, bp))));
    }
    if (bp >= 0x3FE0000000000000ULL) {
        return erfinv_pos_small_rne(mp::f64_sub_bits(kOne, bp));
    }
    return erfcinv_pos_small_rne(p);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_erfcx_eval(mp::mpf_val& dst, double x, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_double(mx, x, n);
    if (mx.zero) {
        mp::mpf_set_one(dst, n, false);
        return;
    }
    bool x_neg = mx.neg;
    mp::mpf_val ax{};
    mp::mpf_copy(ax, mx);
    mp::mpf_abs_inplace(ax);
    uint64_t kThresh = (n <= 2) ? 4ULL : (n <= 4) ? 6ULL : 8ULL;
    mp::mpf_val thresh{};
    mp::mpf_from_u64(thresh, kThresh, n);
    if (!x_neg) {
        if (mp::mpf_cmp_abs(ax, thresh) >= 0) {
            mpf_erfcx_cf_pos(dst, ax);
            return;
        }
        mp::mpf_val ef{};
        mpf_erfc_core(ef, ax);
        mp::mpf_val x2{};
        mp::mpf_sqr(x2, ax);
        mp::mpf_val ex{};
        mpf_exp_core(ex, x2);
        mp::mpf_mul(dst, ef, ex);
        return;
    }
    // Negative x: erfcx(-ax) = 2*exp(ax^2) - erfcx(ax).
    mp::mpf_val x2{};
    mp::mpf_sqr(x2, ax);
    mp::mpf_val two_ex{};
    mpf_exp_core(two_ex, x2);
    mp::mpf_ldexp_inplace(two_ex, 1);
    mp::mpf_val pos_val{};
    if (mp::mpf_cmp_abs(ax, thresh) >= 0) {
        mpf_erfcx_cf_pos(pos_val, ax);
    } else {
        mp::mpf_val ef{};
        mpf_erfc_core(ef, ax);
        mp::mpf_val ex{};
        mp::mpf_copy(ex, two_ex);
        mp::mpf_ldexp_inplace(ex, -1);
        mp::mpf_mul(pos_val, ef, ex);
    }
    mp::mpf_sub(dst, two_ex, pos_val);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double erfcx_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return 1.0;
    if (ax == kInf) return (bx >> 63) ? mp::bits_to_f64(kInf) : 0.0;
    // x <= -27.5 overflows binary64 (2 * exp(27.5^2) > 2^1090).
    if ((bx >> 63) != 0ULL && ax >= 0x403B800000000000ULL) return mp::bits_to_f64(kInf);

    mp::mpf_val y{};
    double out = 0.0;
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_erfcx_eval(y, x, n);
        if (n == 8) return mp::mpf_to_double_rne(y);
        if (mp::mpf_try_round_rne(y, 1ULL << 26, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE bool
normcdfinv_check_mid(uint64_t lo_bits, double p, int n, int& dir) noexcept {
    // Check erfc(mid / sqrt(2)) <=> 2 * p (since normcdf(-mid) = 0.5 * erfc(mid / sqrt(2))).
    mp::mpf_val mid{};
    mpf_exact_midpoint_pos(mid, lo_bits, n);
    mp::mpf_val inv_s2{};
    mp::mpf_from_const(inv_s2, mpf_const::kInvSqrt2, n);
    mp::mpf_val arg{};
    mp::mpf_mul(arg, mid, inv_s2);
    mp::mpf_val f_mid{};
    mpf_erfc_core(f_mid, arg);
    mp::mpf_val mp_2p{};
    mp::mpf_from_double(mp_2p, p, n);
    mp::mpf_ldexp_inplace(mp_2p, 1);
    mp::mpf_val diff{};
    mp::mpf_sub(diff, f_mid, mp_2p);
    int32_t err_exp = f_mid.exp - 64 * n + 32;
    if (diff.zero || diff.exp <= err_exp) return false;
    // erfc(mid / sqrt(2)) > 2*p => true y > mid => round magnitude UP (dir > 0).
    dir = diff.neg ? -1 : 1;
    return true;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double normcdfinv_pos_mag_rne(double p) noexcept {
    // Returns positive magnitude y = -normcdfinv(p) = sqrt(2) * erfcinv(2*p) for 0 < p < 0.5.
    // Uses globally convergent log-domain Newton: f(z) = ln(erfc(z)) - ln(2*p), y = sqrt(2)*z.
    mp::mpf_val mp_2p{};
    mp::mpf_from_double(mp_2p, p, 2);
    mp::mpf_ldexp_inplace(mp_2p, 1);
    mp::mpf_val log_2p{};
    mpf_log_core(log_2p, mp_2p);
    mp::mpf_val neg_log_2p{};
    mp::mpf_copy(neg_log_2p, log_2p);
    mp::mpf_neg_inplace(neg_log_2p);
    mp::mpf_val z{};
    mp::mpf_sqrt(z, neg_log_2p);
    mp::mpf_val two_over_sqrt_pi{};
    mp::mpf_from_const(two_over_sqrt_pi, mpf_const::kTwoOverSqrtPi, 2);

    mp::mpf_val ez{};
    mp::mpf_val g{};
    mp::mpf_val tmp{};
    mp::mpf_val ex{};
    mp::mpf_val deriv{};
    mp::mpf_val step{};
    for (int it = 0; it < 12; ++it) {
        mpf_erfc_core(ez, z);
        mpf_log_core(g, ez);
        mp::mpf_sub(g, g, log_2p);
        mp::mpf_sqr(tmp, z);
        mp::mpf_neg_inplace(tmp);
        mpf_exp_core(ex, tmp);
        mp::mpf_mul(deriv, two_over_sqrt_pi, ex);
        mp::mpf_div(deriv, deriv, ez);
        mp::mpf_div(step, g, deriv);
        mp::mpf_add(z, z, step);
        if (step.zero || step.exp < z.exp - 104) break;
    }

    mp::mpf_val s2{};
    mp::mpf_from_const(s2, mpf_const::kSqrt2, 2);
    mp::mpf_val y{};
    mp::mpf_mul(y, z, s2);

    double out = 0.0;
    if (FP64_EMU_LIKELY(mp::mpf_try_round_rne(y, 1ULL << 28, out))) return out;

    uint64_t cand = mp::mpf_to_double_bits_rne(y);
    uint64_t lo_bits = cand;
    uint64_t hi_bits = cand;
    mp::mpf_val cand_mpf{};
    mp::mpf_from_bits(cand_mpf, cand, 2);
    if (mp::mpf_cmp(y, cand_mpf) >= 0) {
        hi_bits = cand + 1ULL;
    } else {
        lo_bits = (cand > 0ULL) ? (cand - 1ULL) : 0ULL;
    }
    int dir = 0;
    if (!normcdfinv_check_mid(lo_bits, p, 4, dir)) {
        (void)normcdfinv_check_mid(lo_bits, p, 8, dir);
    }
    return mp::bits_to_f64((dir > 0) ? hi_bits : lo_bits);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double normcdfinv_exact_rne(double p) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bp = mp::f64_to_bits(p);
    constexpr uint64_t kHalf = 0x3FE0000000000000ULL;
    constexpr uint64_t kOne = 0x3FF0000000000000ULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if ((bp & 0x7FFFFFFFFFFFFFFFULL) > kInf) return mp::bits_to_f64(kQNaN);
    if ((bp & 0x7FFFFFFFFFFFFFFFULL) == 0ULL) return mp::bits_to_f64((1ULL << 63) | kInf);
    if ((bp >> 63) != 0ULL) return mp::bits_to_f64(kQNaN);
    if (bp > kOne) return mp::bits_to_f64(kQNaN);
    if (bp == kOne) return mp::bits_to_f64(kInf);
    if (bp == kHalf) return 0.0;
    if (bp > kHalf) {
        // 1 - p is exact for p in (0.5, 1) by Sterbenz's lemma.
        double q = mp::bits_to_f64(mp::f64_sub_bits(kOne, bp));
        return normcdfinv_pos_mag_rne(q);
    }
    return mp::f64_neg(normcdfinv_pos_mag_rne(p));
}

// ============================================================================
// Gamma Functions: lgamma, tgamma
// ============================================================================

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_lgamma_stirling(mp::mpf_val& dst, const mp::mpf_val& z) noexcept {
    int n = z.n;
    mp::mpf_val half{};
    mp::mpf_set_one(half, n, false);
    mp::mpf_ldexp_inplace(half, -1);
    mp::mpf_val lz{};
    mpf_log_core(lz, z);
    mp::mpf_val lead{};
    mp::mpf_sub(lead, z, half);
    mp::mpf_mul(lead, lead, lz);
    mp::mpf_sub(lead, lead, z);
    mp::mpf_val hl2p{};
    mp::mpf_from_const(hl2p, mpf_const::kHalfLn2Pi, n);
    mp::mpf_add(lead, lead, hl2p);

    mp::mpf_val inv_z{};
    mp::mpf_rcp(inv_z, z);
    mp::mpf_val inv_z2{};
    mp::mpf_sqr(inv_z2, inv_z);
    mp::mpf_val p{};
    mp::mpf_copy(p, inv_z);
    mp::mpf_val sum{};
    mp::mpf_set_zero(sum, n, false);
    mp::mpf_val coeff{};
    mp::mpf_val term{};
    const int32_t stop_exp = lead.exp - 64 * n - 8;
    int kMaxTerms = (n <= 2) ? 24 : (n <= 4) ? 44 : 64;
    for (int k = 0; k < kMaxTerms; ++k) {
        mp::mpf_from_const512(coeff, mpf_const::stirling_coeff(k), n);
        mp::mpf_mul(term, coeff, p);
        mp::mpf_add(sum, sum, term);
        if (term.zero || term.exp < stop_exp) break;
        mp::mpf_mul(p, p, inv_z2);
    }
    mp::mpf_add(dst, lead, sum);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_lgamma_pos(mp::mpf_val& dst, const mp::mpf_val& x, int32_t& max_term_exp) noexcept {
    int n = x.n;
    int kThresh = (n <= 2) ? 24 : (n <= 4) ? 55 : 130;
    mp::mpf_val thresh{};
    mp::mpf_from_u64(thresh, static_cast<uint64_t>(kThresh), n);
    if (mp::mpf_cmp_abs(x, thresh) >= 0) {
        mpf_lgamma_stirling(dst, x);
        max_term_exp = dst.exp;
        return;
    }

    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_val cur{};
    mp::mpf_copy(cur, x);
    mp::mpf_val prod{};
    mp::mpf_copy(prod, one);
    for (int step = 0; step < kThresh + 2; ++step) {
        if (mp::mpf_cmp_abs(cur, thresh) >= 0) break;
        mp::mpf_mul(prod, prod, cur);
        mp::mpf_add(cur, cur, one);
    }
    mp::mpf_val lg_shift{};
    mpf_lgamma_stirling(lg_shift, cur);
    mp::mpf_val lp{};
    mpf_log_core(lp, prod);
    max_term_exp = (lg_shift.exp > lp.exp) ? lg_shift.exp : lp.exp;
    mp::mpf_sub(dst, lg_shift, lp);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_tgamma_pos(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    int kThresh = (n <= 2) ? 24 : (n <= 4) ? 55 : 130;
    mp::mpf_val thresh{};
    mp::mpf_from_u64(thresh, static_cast<uint64_t>(kThresh), n);
    mp::mpf_val lg{};
    if (mp::mpf_cmp_abs(x, thresh) >= 0) {
        mpf_lgamma_stirling(lg, x);
        mpf_exp_core(dst, lg);
        return;
    }
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_val cur{};
    mp::mpf_copy(cur, x);
    mp::mpf_val prod{};
    mp::mpf_copy(prod, one);
    for (int step = 0; step < kThresh + 2; ++step) {
        if (mp::mpf_cmp_abs(cur, thresh) >= 0) break;
        mp::mpf_mul(prod, prod, cur);
        mp::mpf_add(cur, cur, one);
    }
    mpf_lgamma_stirling(lg, cur);
    mp::mpf_val g_shift{};
    mpf_exp_core(g_shift, lg);
    mp::mpf_div(dst, g_shift, prod);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_sinpi_for_reflection(uint64_t ax_bits, int n, mp::mpf_val& abs_sin, bool& sin_neg) noexcept {
    uint64_t m = 0ULL;
    int32_t e = 0;
    unpack_pos_double(ax_bits, m, e);  // |x| = m * 2^(e - 52)
    uint32_t q = 0u;
    mp::mpf_val u{};
    bool exact_hi = false;
    if (e >= 53) {
        q = 0u;
        mp::mpf_set_zero(u, n, false);
        exact_hi = true;
    } else if (e < -2) {
        q = 0u;
        mp::mpf_from_bits(u, ax_bits, n);
        exact_hi = false;
    } else {
        mp::mpf_val two_x{};
        mp::mpf_from_bits(two_x, ax_bits, n);
        mp::mpf_ldexp_inplace(two_x, 1);
        int64_t q_all = mp::mpf_to_nearest_i64(two_x);
        mp::mpf_val q_mpf{};
        mp::mpf_from_i64(q_mpf, q_all, n);
        mp::mpf_val diff{};
        mp::mpf_sub(diff, two_x, q_mpf);
        q = static_cast<uint32_t>(q_all) & 3u;
        if (diff.zero) {
            mp::mpf_set_zero(u, n, false);
            exact_hi = true;
        } else {
            mp::mpf_ldexp_inplace(diff, -1);
            mp::mpf_copy(u, diff);
            exact_hi = false;
        }
    }

    if (exact_hi) {
        mp::mpf_set_one(abs_sin, n, false);
        bool pos_x_neg = ((q & 2u) != 0u);
        sin_neg = !pos_x_neg;
        return;
    }
    mp::mpf_val pi{};
    mp::mpf_from_const(pi, mpf_const::kPi, n);
    mp::mpf_val r{};
    mp::mpf_mul(r, u, pi);
    mp::mpf_val sr{};
    mp::mpf_val cr{};
    mpf_sin_cos_reduced(r, sr, cr);
    mp::mpf_val& sf = ((q & 1u) == 0u) ? sr : cr;
    if ((q & 2u) != 0u) mp::mpf_neg_inplace(sf);
    mp::mpf_neg_inplace(sf);
    sin_neg = sf.neg;
    mp::mpf_copy(abs_sin, sf);
    mp::mpf_abs_inplace(abs_sin);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE bool
lgamma_try_level(double x, uint64_t ax, bool neg, int n, double& out) noexcept {
    mp::mpf_val res{};
    int32_t max_exp = 0;
    if (!neg) {
        mp::mpf_val mx{};
        mp::mpf_from_double(mx, x, n);
        mpf_lgamma_pos(res, mx, max_exp);
    } else {
        mp::mpf_val mx{};
        mp::mpf_from_bits(mx, ax, n);
        mp::mpf_val one{};
        mp::mpf_set_one(one, n, false);
        mp::mpf_val cur{};
        mp::mpf_add(cur, one, mx);
        // Combine ln(pi) - ln|sin(pi*x)| - (lgamma(cur) - ln(prod)) into ONE mpf_log_core:
        //   lgamma(x) = ln(pi * prod / |sin(pi*x)|) - lgamma_stirling(cur).
        int kThresh = (n <= 2) ? 24 : (n <= 4) ? 55 : 130;
        mp::mpf_val thresh{};
        mp::mpf_from_u64(thresh, static_cast<uint64_t>(kThresh), n);
        mp::mpf_val prod{};
        mp::mpf_from_const(prod, mpf_const::kPi, n);
        for (int step = 0; step < kThresh + 2; ++step) {
            if (mp::mpf_cmp_abs(cur, thresh) >= 0) break;
            mp::mpf_mul(prod, prod, cur);
            mp::mpf_add(cur, cur, one);
        }
        mp::mpf_val lg_shift{};
        mpf_lgamma_stirling(lg_shift, cur);
        mp::mpf_val abs_sin{};
        bool sin_neg = false;
        mpf_sinpi_for_reflection(ax, n, abs_sin, sin_neg);
        mp::mpf_div(prod, prod, abs_sin);
        mp::mpf_val lnum{};
        mpf_log_core(lnum, prod);
        mp::mpf_sub(res, lnum, lg_shift);
        max_exp = lg_shift.exp;
        if (!lnum.zero && lnum.exp > max_exp) max_exp = lnum.exp;
    }
    // 8 limbs (512 bits) exceeds binary64 worst-case Table Maker's Dilemma (~160 bits for 1-arg
    // elementary/special functions, Lefevre-Muller) with >300 bits headroom after cancellation.
    if (n == 8) {
        out = mp::mpf_to_double_rne(res);
        return true;
    }
    int32_t err_exp = max_exp - 64 * n + 28;
    return mp::mpf_try_round_rne_abs(res, err_exp, out);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_tgamma_eval(mp::mpf_val& dst, double x, uint64_t ax, bool neg, int n) noexcept {
    if (!neg) {
        mp::mpf_val mx{};
        mp::mpf_from_double(mx, x, n);
        mpf_tgamma_pos(dst, mx);
        return;
    }
    mp::mpf_val mx{};
    mp::mpf_from_bits(mx, ax, n);
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_val one_minus_x{};
    mp::mpf_add(one_minus_x, one, mx);
    mp::mpf_val g1mx{};
    mpf_tgamma_pos(g1mx, one_minus_x);
    mp::mpf_val abs_sin{};
    bool sin_neg = false;
    mpf_sinpi_for_reflection(ax, n, abs_sin, sin_neg);
    mp::mpf_val pi{};
    mp::mpf_from_const(pi, mpf_const::kPi, n);
    mp::mpf_val den{};
    mp::mpf_mul(den, abs_sin, g1mx);
    mp::mpf_div(dst, pi, den);
    dst.neg = sin_neg;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double lgamma_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL || ax == kInf) return mp::bits_to_f64(kInf);
    if (!neg && (ax == 0x3FF0000000000000ULL || ax == 0x4000000000000000ULL)) return 0.0;

    if (neg) {
        bool is_int = false;
        bool is_odd = false;
        classify_double_int(ax, is_int, is_odd);
        if (is_int) return mp::bits_to_f64(kInf);
    }
    // Exact binary64 overflow boundary is between 0x7F5754D9278B51A7 (DBL_MAX) and
    // 0x7F5754D9278B51A8 (+Inf); for x >= 2^1015 (0x7F60...), lgamma(x) > 2.46e308 >> DBL_MAX.
    if (ax >= 0x7F60000000000000ULL) return mp::bits_to_f64(kInf);

    double out = 0.0;
    for (int n = 2; n <= 8; n <<= 1) {
        if (lgamma_try_level(x, ax, neg, n, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double tgamma_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return mp::bits_to_f64((neg ? (1ULL << 63) : 0ULL) | kInf);
    if (ax == kInf) return neg ? mp::bits_to_f64(kQNaN) : x;

    bool is_int = false;
    bool is_odd = false;
    classify_double_int(ax, is_int, is_odd);
    if (neg && is_int) return mp::bits_to_f64(kQNaN);
    if (!neg && is_int) {
        if (ax >= 0x4065800000000000ULL) return mp::bits_to_f64(kInf);
        mp::mpf_val mx{};
        mp::mpf_from_double(mx, x, 2);
        int k = static_cast<int>(mp::mpf_to_nearest_i64(mx));
        return tgamma_exact_int(k);
    }

    if (!neg && ax >= 0x4065800000000000ULL) return mp::bits_to_f64(kInf);
    if (neg && ax >= 0x4067200000000000ULL) {
        mp::mpf_val abs_sin{};
        bool sin_neg = false;
        mpf_sinpi_for_reflection(ax, 2, abs_sin, sin_neg);
        return sin_neg ? -0.0 : 0.0;
    }

    double out = 0.0;
    mp::mpf_val val{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_tgamma_eval(val, x, ax, neg, n);
        if (n == 8) return mp::mpf_to_double_rne(val);
        uint64_t err_ulps = (n == 2) ? (1ULL << 26) : (1ULL << 30);
        if (mp::mpf_try_round_rne(val, err_ulps, out)) return out;
    }
    return out;
}

}  // namespace fp64_emu::detail::math::cr

#endif  // FP64_EMU_DETAIL_MATH_CR_MPF_SPECIAL_CUH
