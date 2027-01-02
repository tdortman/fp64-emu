// Independent MPFR correctly-rounded IEEE-754 binary64 RNE oracle for all 36 public ufp64 math
// entry points (34 public functions in <fp64_emu/math.cuh>).
// Pure standard C++20 + <mpfr.h> (no CUDA headers required).
#ifndef FP64_EMU_TESTS_MPFR_ORACLE_HPP
#define FP64_EMU_TESTS_MPFR_ORACLE_HPP

#include <mpfr.h>

#include <bit>
#include <cmath>
#include <cstdint>
#include <cstdlib>

namespace fp64_emu_test {

inline constexpr uint64_t kSignBit = 1ULL << 63;
inline constexpr uint64_t kInfBits = 0x7FF0000000000000ULL;
inline constexpr uint64_t kQNaNBits = 0x7FF8000000000000ULL;

inline bool is_nan_u64(uint64_t u) noexcept {
    return (u & 0x7FFFFFFFFFFFFFFFULL) > kInfBits;
}

inline double u64_to_d(uint64_t u) noexcept {
    return std::bit_cast<double>(u);
}

inline uint64_t d_to_u64(double d) noexcept {
    return std::bit_cast<uint64_t>(d);
}

inline bool bits_equal_ieee(uint64_t got, uint64_t ref) noexcept {
    if (is_nan_u64(ref)) return is_nan_u64(got);
    return got == ref;
}

struct MpfrIeeeScope {
    mpfr_exp_t old_emin;
    mpfr_exp_t old_emax;
    MpfrIeeeScope() noexcept : old_emin(mpfr_get_emin()), old_emax(mpfr_get_emax()) {
        mpfr_set_emin(-1073);
        mpfr_set_emax(1024);
    }
    ~MpfrIeeeScope() noexcept {
        mpfr_set_emin(old_emin);
        mpfr_set_emax(old_emax);
    }
};

inline uint64_t mpfr_finalize_f64(mpfr_t r, int t, mpfr_rnd_t rnd = MPFR_RNDN) noexcept {
    t = mpfr_check_range(r, t, rnd);
    t = mpfr_subnormalize(r, t, rnd);
    (void)t;
    if (mpfr_nan_p(r)) return kQNaNBits;
    return d_to_u64(mpfr_get_d(r, rnd));
}

inline bool mpfr_try_round_f64(const mpfr_t v, mpfr_prec_t err_bits, uint64_t& out_bits) noexcept {
    if (mpfr_nan_p(v)) {
        out_bits = kQNaNBits;
        return true;
    }
    if (mpfr_inf_p(v)) {
        out_bits = (mpfr_signbit(v) ? kSignBit : 0ULL) | kInfBits;
        return true;
    }
    if (mpfr_zero_p(v)) {
        out_bits = mpfr_signbit(v) ? kSignBit : 0ULL;
        return true;
    }
    const mpfr_exp_t e = mpfr_get_exp(v);
    if (e > 1025) {
        out_bits = (mpfr_signbit(v) ? kSignBit : 0ULL) | kInfBits;
        return true;
    }
    if (e < -1075) {
        out_bits = mpfr_signbit(v) ? kSignBit : 0ULL;
        return true;
    }
    mpfr_prec_t target_prec = 53;
    if (e <= -1022) {
        mpfr_exp_t p = e + 1074;
        target_prec = (p <= 1) ? 1 : static_cast<mpfr_prec_t>(p);
    }
    const mpfr_prec_t prec = mpfr_get_prec(v);
    if (prec <= err_bits + target_prec + 4) return false;
    if (!mpfr_can_round(v, prec - err_bits, MPFR_RNDN, MPFR_RNDN, target_prec + 1)) {
        return false;
    }
    MpfrIeeeScope scope;
    mpfr_t r;
    mpfr_init2(r, 53);
    int t = mpfr_set(r, v, MPFR_RNDN);
    out_bits = mpfr_finalize_f64(r, t);
    mpfr_clear(r);
    return true;
}

inline uint64_t mpfr_oracle_normcdf(double x) noexcept {
    const uint64_t bx = d_to_u64(x);
    if (is_nan_u64(bx)) return kQNaNBits;
    if (std::isinf(x)) return (bx & kSignBit) ? 0ULL : d_to_u64(1.0);
    if (x == 0.0) return d_to_u64(0.5);
    if (x > 9.0) return d_to_u64(1.0);
    if (x < -39.0) return 0ULL;

    for (mpfr_prec_t prec = 128; prec <= 2048; prec <<= 1) {
        mpfr_t mx, s2, res;
        mpfr_init2(mx, prec);
        mpfr_init2(s2, prec);
        mpfr_init2(res, prec);
        mpfr_set_d(mx, x, MPFR_RNDN);
        mpfr_neg(mx, mx, MPFR_RNDN);
        mpfr_set_ui(s2, 2u, MPFR_RNDN);
        mpfr_sqrt(s2, s2, MPFR_RNDN);
        mpfr_div(mx, mx, s2, MPFR_RNDN);
        mpfr_erfc(res, mx, MPFR_RNDN);
        mpfr_mul_2si(res, res, -1, MPFR_RNDN);
        uint64_t out = 0ULL;
        const bool ok = mpfr_try_round_f64(res, 16, out);
        mpfr_clear(mx);
        mpfr_clear(s2);
        mpfr_clear(res);
        if (ok) return out;
    }
    std::abort();
}

inline uint64_t mpfr_oracle_erfinv(double x) noexcept {
    const uint64_t bx = d_to_u64(x);
    if (is_nan_u64(bx)) return kQNaNBits;
    const bool neg = (bx & kSignBit) != 0ULL;
    const double ax = std::fabs(x);
    if (ax == 0.0) return bx;
    if (ax == 1.0) return (neg ? kSignBit : 0ULL) | kInfBits;
    if (ax > 1.0) return kQNaNBits;

    double y0 = 0.0;
    if (ax < 1e-8) {
        y0 = 0.88622692545275801365 * ax;
    } else if (ax < 0.7) {
        y0 = 0.886226925452758 * ax * (1.0 + 0.261799 * ax * ax);
    } else if (ax < 0.99) {
        double w = -std::log((1.0 - ax) * (1.0 + ax));
        y0 = ax * std::sqrt(w) * 0.5;
    } else {
        double s = -std::log(1.0 - ax);
        y0 = std::sqrt(s - 0.5 * std::log(s + 1.0));
    }

    for (mpfr_prec_t prec = 128; prec <= 2048; prec <<= 1) {
        mpfr_t mx, y, fy, diff, y2, deriv, sp2, step;
        mpfr_init2(mx, prec);
        mpfr_init2(y, prec);
        mpfr_init2(fy, prec);
        mpfr_init2(diff, prec);
        mpfr_init2(y2, prec);
        mpfr_init2(deriv, prec);
        mpfr_init2(sp2, prec);
        mpfr_init2(step, prec);

        mpfr_set_d(mx, ax, MPFR_RNDN);
        mpfr_set_d(y, y0, MPFR_RNDN);
        mpfr_const_pi(sp2, MPFR_RNDN);
        mpfr_sqrt(sp2, sp2, MPFR_RNDN);
        mpfr_mul_2si(sp2, sp2, -1, MPFR_RNDN);

        for (int it = 0; it < 20; ++it) {
            mpfr_erf(fy, y, MPFR_RNDN);
            mpfr_sub(diff, fy, mx, MPFR_RNDN);
            if (mpfr_zero_p(diff)) break;
            mpfr_mul(y2, y, y, MPFR_RNDN);
            mpfr_exp(deriv, y2, MPFR_RNDN);
            mpfr_mul(step, diff, sp2, MPFR_RNDN);
            mpfr_mul(step, step, deriv, MPFR_RNDN);
            mpfr_sub(y, y, step, MPFR_RNDN);
            if (!mpfr_zero_p(y) && mpfr_get_exp(step) < mpfr_get_exp(y) - prec + 12) break;
        }
        if (neg) mpfr_neg(y, y, MPFR_RNDN);
        uint64_t out = 0ULL;
        const bool ok = mpfr_try_round_f64(y, 24, out);
        if (!ok) y0 = std::fabs(mpfr_get_d(y, MPFR_RNDN));
        mpfr_clear(mx);
        mpfr_clear(y);
        mpfr_clear(fy);
        mpfr_clear(diff);
        mpfr_clear(y2);
        mpfr_clear(deriv);
        mpfr_clear(sp2);
        mpfr_clear(step);
        if (ok) return out;
    }
    std::abort();
}

inline uint64_t mpfr_oracle_erfcinv(double x) noexcept {
    const uint64_t bx = d_to_u64(x);
    if (is_nan_u64(bx)) return kQNaNBits;
    if (x < 0.0 || x > 2.0) return kQNaNBits;
    if (x == 0.0) return kInfBits;
    if (x == 2.0) return kSignBit | kInfBits;
    if (x == 1.0) return 0ULL;

    const bool neg = (x > 1.0);
    if (x >= 0.5 && x <= 1.5) {
        return mpfr_oracle_erfinv(1.0 - x);
    }
    const double q = neg ? (2.0 - x) : x;
    double s = -std::log(q);
    double y0 = std::sqrt(std::fmax(s - 0.5 * std::log(s + 1.0), 0.25));

    for (mpfr_prec_t prec = 128; prec <= 2048; prec <<= 1) {
        mpfr_t mq, y, fy, diff, y2, deriv, sp2, step;
        mpfr_init2(mq, prec);
        mpfr_init2(y, prec);
        mpfr_init2(fy, prec);
        mpfr_init2(diff, prec);
        mpfr_init2(y2, prec);
        mpfr_init2(deriv, prec);
        mpfr_init2(sp2, prec);
        mpfr_init2(step, prec);

        mpfr_set_d(mq, q, MPFR_RNDN);
        mpfr_set_d(y, y0, MPFR_RNDN);
        mpfr_const_pi(sp2, MPFR_RNDN);
        mpfr_sqrt(sp2, sp2, MPFR_RNDN);
        mpfr_mul_2si(sp2, sp2, -1, MPFR_RNDN);

        for (int it = 0; it < 20; ++it) {
            mpfr_erfc(fy, y, MPFR_RNDN);
            mpfr_sub(diff, fy, mq, MPFR_RNDN);
            if (mpfr_zero_p(diff)) break;
            mpfr_mul(y2, y, y, MPFR_RNDN);
            mpfr_exp(deriv, y2, MPFR_RNDN);
            mpfr_mul(step, diff, sp2, MPFR_RNDN);
            mpfr_mul(step, step, deriv, MPFR_RNDN);
            mpfr_add(y, y, step, MPFR_RNDN);
            if (!mpfr_zero_p(y) && mpfr_get_exp(step) < mpfr_get_exp(y) - prec + 12) break;
        }
        if (neg) mpfr_neg(y, y, MPFR_RNDN);
        uint64_t out = 0ULL;
        const bool ok = mpfr_try_round_f64(y, 24, out);
        if (!ok) y0 = std::fabs(mpfr_get_d(y, MPFR_RNDN));
        mpfr_clear(mq);
        mpfr_clear(y);
        mpfr_clear(fy);
        mpfr_clear(diff);
        mpfr_clear(y2);
        mpfr_clear(deriv);
        mpfr_clear(sp2);
        mpfr_clear(step);
        if (ok) return out;
    }
    std::abort();
}

inline bool is_int_f64(double y) noexcept {
    return std::isfinite(y) && std::trunc(y) == y;
}

inline bool is_odd_int_f64(double y) noexcept {
    if (!is_int_f64(y)) return false;
    const double ay = std::fabs(y);
    if (ay >= 0x1p53) return false;
    return (static_cast<uint64_t>(ay) & 1ULL) != 0ULL;
}

inline uint64_t mpfr_oracle_pow(uint64_t bx, uint64_t by) noexcept {
    const double x = u64_to_d(bx);
    const double y = u64_to_d(by);
    const bool nx = (bx & kSignBit) != 0ULL;
    const bool ny = (by & kSignBit) != 0ULL;

    if (y == 0.0) return d_to_u64(1.0);
    if (x == 1.0 && !nx) return d_to_u64(1.0);
    if (is_nan_u64(bx) || is_nan_u64(by)) return kQNaNBits;
    if (x == -1.0 && std::isinf(y)) return d_to_u64(1.0);

    const bool y_odd = is_odd_int_f64(y);
    if (x == 0.0) {
        const uint64_t s = (nx && y_odd) ? kSignBit : 0ULL;
        return s | (ny ? kInfBits : 0ULL);
    }
    if (std::isinf(y)) {
        const double ax = std::fabs(x);
        if (ax < 1.0) return ny ? kInfBits : 0ULL;
        return ny ? 0ULL : kInfBits;
    }
    if (std::isinf(x)) {
        const uint64_t s = (nx && y_odd) ? kSignBit : 0ULL;
        return s | (ny ? 0ULL : kInfBits);
    }
    if (nx && !is_int_f64(y)) return kQNaNBits;

    const uint64_t res_sign = (nx && y_odd) ? kSignBit : 0ULL;
    MpfrIeeeScope scope;
    mpfr_t mx, my, mr;
    mpfr_init2(mx, 53);
    mpfr_init2(my, 53);
    mpfr_init2(mr, 53);
    mpfr_set_d(mx, std::fabs(x), MPFR_RNDN);
    mpfr_set_d(my, y, MPFR_RNDN);
    int t = mpfr_pow(mr, mx, my, MPFR_RNDN);
    uint64_t out = mpfr_finalize_f64(mr, t);
    mpfr_clear(mx);
    mpfr_clear(my);
    mpfr_clear(mr);
    return res_sign | (out & ~kSignBit);
}

inline uint64_t mpfr_oracle_rcbrt(double x) noexcept {
    const uint64_t bx = d_to_u64(x);
    if (is_nan_u64(bx)) return kQNaNBits;
    const bool neg = (bx & kSignBit) != 0ULL;
    if (x == 0.0) return (neg ? kSignBit : 0ULL) | kInfBits;
    if (std::isinf(x)) return neg ? kSignBit : 0ULL;
    for (mpfr_prec_t prec = 128; prec <= 2048; prec <<= 1) {
        mpfr_t mx, c, res;
        mpfr_init2(mx, prec);
        mpfr_init2(c, prec);
        mpfr_init2(res, prec);
        mpfr_set_d(mx, x, MPFR_RNDN);
        mpfr_cbrt(c, mx, MPFR_RNDN);
        mpfr_ui_div(res, 1UL, c, MPFR_RNDN);
        uint64_t out = 0ULL;
        const bool ok = mpfr_try_round_f64(res, 16, out);
        mpfr_clear(mx);
        mpfr_clear(c);
        mpfr_clear(res);
        if (ok) return out;
    }
    std::abort();
}

inline uint64_t mpfr_oracle_erfcx(double x) noexcept {
    const uint64_t bx = d_to_u64(x);
    if (is_nan_u64(bx)) return kQNaNBits;
    if (x == 0.0) return d_to_u64(1.0);
    if (std::isinf(x)) return (bx & kSignBit) ? kInfBits : 0ULL;
    if (x < -27.0) return kInfBits;
    if (x > 1e8) {
        // 1/(sqrt(pi)*x) * (1 - 1/(2x^2) + ...)
        for (mpfr_prec_t prec = 128; prec <= 2048; prec <<= 1) {
            mpfr_t mx, sp, inv2, s, term, res;
            mpfr_init2(mx, prec);
            mpfr_init2(sp, prec);
            mpfr_init2(inv2, prec);
            mpfr_init2(s, prec);
            mpfr_init2(term, prec);
            mpfr_init2(res, prec);
            mpfr_set_d(mx, x, MPFR_RNDN);
            mpfr_const_pi(sp, MPFR_RNDN);
            mpfr_sqrt(sp, sp, MPFR_RNDN);
            mpfr_mul(res, sp, mx, MPFR_RNDN);
            mpfr_ui_div(res, 1UL, res, MPFR_RNDN);
            mpfr_mul(inv2, mx, mx, MPFR_RNDN);
            mpfr_mul_2ui(inv2, inv2, 1, MPFR_RNDN);
            mpfr_ui_div(inv2, 1UL, inv2, MPFR_RNDN);
            mpfr_set_ui(s, 1UL, MPFR_RNDN);
            mpfr_set_ui(term, 1UL, MPFR_RNDN);
            for (unsigned long k = 1; k <= 8; ++k) {
                mpfr_mul_ui(term, term, 2UL * k - 1UL, MPFR_RNDN);
                mpfr_mul(term, term, inv2, MPFR_RNDN);
                mpfr_neg(term, term, MPFR_RNDN);
                mpfr_add(s, s, term, MPFR_RNDN);
            }
            mpfr_mul(res, res, s, MPFR_RNDN);
            uint64_t out = 0ULL;
            const bool ok = mpfr_try_round_f64(res, 24, out);
            mpfr_clear(mx);
            mpfr_clear(sp);
            mpfr_clear(inv2);
            mpfr_clear(s);
            mpfr_clear(term);
            mpfr_clear(res);
            if (ok) return out;
        }
        std::abort();
    }
    for (mpfr_prec_t prec = 128; prec <= 2048; prec <<= 1) {
        mpfr_t mx, x2, ex, ec, res;
        mpfr_init2(mx, prec);
        mpfr_init2(x2, prec);
        mpfr_init2(ex, prec);
        mpfr_init2(ec, prec);
        mpfr_init2(res, prec);
        mpfr_set_d(mx, x, MPFR_RNDN);
        mpfr_mul(x2, mx, mx, MPFR_RNDN);
        mpfr_exp(ex, x2, MPFR_RNDN);
        mpfr_erfc(ec, mx, MPFR_RNDN);
        mpfr_mul(res, ex, ec, MPFR_RNDN);
        uint64_t out = 0ULL;
        const bool ok = mpfr_try_round_f64(res, 24, out);
        mpfr_clear(mx);
        mpfr_clear(x2);
        mpfr_clear(ex);
        mpfr_clear(ec);
        mpfr_clear(res);
        if (ok) return out;
    }
    std::abort();
}

inline uint64_t mpfr_oracle_normcdfinv(double p) noexcept {
    const uint64_t bp = d_to_u64(p);
    if (is_nan_u64(bp)) return kQNaNBits;
    if (p < 0.0 || p > 1.0) return kQNaNBits;
    if (p == 0.0) return kSignBit | kInfBits;
    if (p == 1.0) return kInfBits;
    if (p == 0.5) return 0ULL;
    const bool neg = (p < 0.5);
    const double q = neg ? p : (1.0 - p);  // q in (0, 0.5), Phi(-y) = q, y > 0
    double y0 = 1.0;
    if (q < 0.25) {
        const double w = -std::log(2.0 * q);
        const double disc = 2.0 * w - std::log(4.0 * 3.14159265358979323846 * (w > 1.0 ? w : 1.0));
        y0 = std::sqrt(disc > 1e-6 ? disc : 1e-6);
    } else {
        y0 = (0.5 - q) * 2.5066282746310005;
    }
    for (mpfr_prec_t prec = 128; prec <= 2048; prec <<= 1) {
        mpfr_t mq, y, fy, diff, y2, deriv, s2, s2pi, step;
        mpfr_init2(mq, prec);
        mpfr_init2(y, prec);
        mpfr_init2(fy, prec);
        mpfr_init2(diff, prec);
        mpfr_init2(y2, prec);
        mpfr_init2(deriv, prec);
        mpfr_init2(s2, prec);
        mpfr_init2(s2pi, prec);
        mpfr_init2(step, prec);
        mpfr_set_d(mq, q, MPFR_RNDN);
        mpfr_set_d(y, y0, MPFR_RNDN);
        mpfr_set_ui(s2, 2UL, MPFR_RNDN);
        mpfr_sqrt(s2, s2, MPFR_RNDN);
        mpfr_const_pi(s2pi, MPFR_RNDN);
        mpfr_mul_2ui(s2pi, s2pi, 1, MPFR_RNDN);
        mpfr_sqrt(s2pi, s2pi, MPFR_RNDN);
        for (int iter = 0; iter < 32; ++iter) {
            mpfr_div(fy, y, s2, MPFR_RNDN);
            mpfr_erfc(fy, fy, MPFR_RNDN);
            mpfr_mul_2si(fy, fy, -1, MPFR_RNDN);
            mpfr_sub(diff, fy, mq, MPFR_RNDN);
            if (mpfr_zero_p(diff)) break;
            mpfr_mul(y2, y, y, MPFR_RNDN);
            mpfr_mul_2si(y2, y2, -1, MPFR_RNDN);
            mpfr_exp(deriv, y2, MPFR_RNDN);
            mpfr_mul(step, diff, s2pi, MPFR_RNDN);
            mpfr_mul(step, step, deriv, MPFR_RNDN);
            mpfr_add(y, y, step, MPFR_RNDN);
            if (!mpfr_zero_p(y) && mpfr_get_exp(step) < mpfr_get_exp(y) - prec + 12) break;
        }
        if (neg) mpfr_neg(y, y, MPFR_RNDN);
        uint64_t out = 0ULL;
        const bool ok = mpfr_try_round_f64(y, 24, out);
        if (!ok) y0 = std::fabs(mpfr_get_d(y, MPFR_RNDN));
        mpfr_clear(mq);
        mpfr_clear(y);
        mpfr_clear(fy);
        mpfr_clear(diff);
        mpfr_clear(y2);
        mpfr_clear(deriv);
        mpfr_clear(s2);
        mpfr_clear(s2pi);
        mpfr_clear(step);
        if (ok) return out;
    }
    std::abort();
}

inline uint64_t mpfr_oracle_rhypot(uint64_t bx, uint64_t by) noexcept {
    const double x = u64_to_d(bx);
    const double y = u64_to_d(by);
    if (std::isinf(x) || std::isinf(y)) return 0ULL;
    if (is_nan_u64(bx) || is_nan_u64(by)) return kQNaNBits;
    if (x == 0.0 && y == 0.0) return kInfBits;
    for (mpfr_prec_t prec = 128; prec <= 2048; prec <<= 1) {
        mpfr_t mx, my, h, res;
        mpfr_init2(mx, prec);
        mpfr_init2(my, prec);
        mpfr_init2(h, prec);
        mpfr_init2(res, prec);
        mpfr_set_d(mx, x, MPFR_RNDN);
        mpfr_set_d(my, y, MPFR_RNDN);
        mpfr_hypot(h, mx, my, MPFR_RNDN);
        mpfr_ui_div(res, 1UL, h, MPFR_RNDN);
        uint64_t out = 0ULL;
        const bool ok = mpfr_try_round_f64(res, 16, out);
        mpfr_clear(mx);
        mpfr_clear(my);
        mpfr_clear(h);
        mpfr_clear(res);
        if (ok) return out;
    }
    std::abort();
}

inline uint64_t mpfr_oracle_bessel_i01(double x, int order) noexcept {
    const uint64_t bx = d_to_u64(x);
    if (is_nan_u64(bx)) return kQNaNBits;
    const bool neg = (bx & kSignBit) != 0ULL;
    const double ax = std::fabs(x);
    if (x == 0.0) return (order == 0) ? d_to_u64(1.0) : bx;
    if (std::isinf(x)) return ((order == 1 && neg) ? kSignBit : 0ULL) | kInfBits;
    if (ax > 714.0) return ((order == 1 && neg) ? kSignBit : 0ULL) | kInfBits;
    for (mpfr_prec_t prec = 160; prec <= 2048; prec <<= 1) {
        mpfr_t mx, z, sum, term, res;
        mpfr_init2(mx, prec);
        mpfr_init2(z, prec);
        mpfr_init2(sum, prec);
        mpfr_init2(term, prec);
        mpfr_init2(res, prec);
        mpfr_set_d(mx, ax, MPFR_RNDN);
        mpfr_mul(z, mx, mx, MPFR_RNDN);
        mpfr_mul_2si(z, z, -2, MPFR_RNDN);  // x^2 / 4
        mpfr_set_ui(sum, 1UL, MPFR_RNDN);
        mpfr_set_ui(term, 1UL, MPFR_RNDN);
        const long min_exp = -prec - 32;
        for (unsigned long k = 1; k < 2000; ++k) {
            mpfr_mul(term, term, z, MPFR_RNDN);
            mpfr_div_ui(term, term, k, MPFR_RNDN);
            mpfr_div_ui(term, term, k + static_cast<unsigned long>(order), MPFR_RNDN);
            mpfr_add(sum, sum, term, MPFR_RNDN);
            if (!mpfr_zero_p(sum) && mpfr_get_exp(term) < mpfr_get_exp(sum) + min_exp) break;
        }
        if (order == 1) {
            mpfr_mul(res, sum, mx, MPFR_RNDN);
            mpfr_mul_2si(res, res, -1, MPFR_RNDN);
            if (neg) mpfr_neg(res, res, MPFR_RNDN);
        } else {
            mpfr_set(res, sum, MPFR_RNDN);
        }
        uint64_t out = 0ULL;
        const bool ok = mpfr_try_round_f64(res, 24, out);
        mpfr_clear(mx);
        mpfr_clear(z);
        mpfr_clear(sum);
        mpfr_clear(term);
        mpfr_clear(res);
        if (ok) return out;
    }
    std::abort();
}

inline uint64_t mpfr_oracle_36(int id, uint64_t bx, uint64_t by = 0ULL) noexcept {
    const double x = u64_to_d(bx);
    const double y = u64_to_d(by);
    const bool nx = (bx & kSignBit) != 0ULL;
    const bool ny = (by & kSignBit) != 0ULL;

    if (id == 7) return mpfr_oracle_pow(bx, by);
    if (id == 27) return mpfr_oracle_normcdf(x);
    if (id == 28) return mpfr_oracle_erfinv(x);
    if (id == 29) return mpfr_oracle_erfcinv(x);
    if (id == 37) return mpfr_oracle_rcbrt(x);
    if (id == 38) return mpfr_oracle_erfcx(x);
    if (id == 39) return mpfr_oracle_normcdfinv(x);
    if (id == 40) return mpfr_oracle_rhypot(bx, by);
    if (id == 41) {
        const auto n = static_cast<int>(y);
        if (n == 0) return d_to_u64(1.0);
        if (is_nan_u64(bx)) return kQNaNBits;
        const bool odd_neg = nx && ((n & 1) != 0);
        if (x == 0.0) {
            return (odd_neg ? kSignBit : 0ULL) | ((n < 0) ? kInfBits : 0ULL);
        }
        if (std::isinf(x)) {
            return (odd_neg ? kSignBit : 0ULL) | ((n > 0) ? kInfBits : 0ULL);
        }
        MpfrIeeeScope scope;
        mpfr_t mx, mr;
        mpfr_init2(mx, 53);
        mpfr_init2(mr, 53);
        mpfr_set_d(mx, x, MPFR_RNDN);
        const int t = mpfr_pow_si(mr, mx, static_cast<long>(n), MPFR_RNDN);
        const uint64_t out = mpfr_finalize_f64(mr, t);
        mpfr_clear(mx);
        mpfr_clear(mr);
        return out;
    }
    if (id == 42) return mpfr_oracle_bessel_i01(x, 0);
    if (id == 43) return mpfr_oracle_bessel_i01(x, 1);
    if (id == 44 || id == 45 || id == 48) {
        if (is_nan_u64(bx)) return kQNaNBits;
        if (std::isinf(x)) return 0ULL;
    }
    if (id == 46 || id == 47 || id == 49) {
        if (is_nan_u64(bx)) return kQNaNBits;
        if (x < 0.0) return kQNaNBits;
        if (x == 0.0) {
            const int n = (id == 46) ? 0 : (id == 47) ? 1 : static_cast<int>(y);
            const bool pos_inf = (n < 0) && (((-n) & 1) != 0);
            return (pos_inf ? 0ULL : kSignBit) | kInfBits;
        }
        if (std::isinf(x)) return 0ULL;
    }

    if (id == 17) {
        if (std::isinf(x) || std::isinf(y)) return kInfBits;
        if (is_nan_u64(bx) || is_nan_u64(by)) return kQNaNBits;
        if (x == 0.0 && y == 0.0) return 0ULL;
    } else if (id == 14) {
        if (is_nan_u64(bx) || is_nan_u64(by)) return kQNaNBits;
        if (x == 0.0 && y == 0.0) {
            if (!ny) return nx ? kSignBit : 0ULL;
            return (nx ? kSignBit : 0ULL) | d_to_u64(3.14159265358979323846);
        }
    } else {
        if (is_nan_u64(bx)) return kQNaNBits;
    }

    if (id == 11 || id == 34) {
        if (std::isinf(x)) return kQNaNBits;
        if (x == 0.0) return bx;
        if (is_int_f64(x)) return nx ? kSignBit : 0ULL;
    } else if (id == 12 || id == 35) {
        if (std::isinf(x)) return kQNaNBits;
        if (x == 0.0) return d_to_u64(1.0);
        if (std::isfinite(x) && std::fabs(x) < 0x1p52 && is_int_f64(2.0 * x) && !is_int_f64(x)) {
            return 0ULL;
        }
    } else if (id == 30) {
        if (std::isinf(x)) return kInfBits;
        if (x <= 0.0 && is_int_f64(x)) return kInfBits;
        if (x >= 0x1.754d9278b51a8p+1014) return kInfBits;
    } else if (id == 31) {
        if (x == 0.0) return (nx ? kSignBit : 0ULL) | kInfBits;
        if (std::isinf(x)) return nx ? kQNaNBits : kInfBits;
        if (x < 0.0 && is_int_f64(x)) return kQNaNBits;
        if (x > 172.0) return kInfBits;
        if (x < -184.0) {
            return is_odd_int_f64(std::floor(x)) ? kSignBit : 0ULL;
        }
    } else if (id == 3 || id == 4 || id == 5) {
        if (x == 0.0) return kSignBit | kInfBits;
        if (x < 0.0) return kQNaNBits;
        if (std::isinf(x)) return kInfBits;
        if (x == 1.0) return 0ULL;
    } else if (id == 6) {
        if (x == -1.0) return kSignBit | kInfBits;
        if (x < -1.0) return kQNaNBits;
        if (std::isinf(x)) return kInfBits;
        if (x == 0.0) return bx;
    } else if (id == 23) {
        if (x < 1.0) return kQNaNBits;
        if (x == 1.0) return 0ULL;
        if (std::isinf(x)) return kInfBits;
    } else if (id == 24) {
        if (std::fabs(x) > 1.0) return kQNaNBits;
        if (std::fabs(x) == 1.0) return (nx ? kSignBit : 0ULL) | kInfBits;
        if (x == 0.0) return bx;
    }

    MpfrIeeeScope scope;
    mpfr_t mx, my, mr;
    mpfr_init2(mx, 53);
    mpfr_init2(my, 53);
    mpfr_init2(mr, 53);
    mpfr_set_d(mx, x, MPFR_RNDN);
    mpfr_set_d(my, y, MPFR_RNDN);

    int t = 0;
    int lg_sign = 0;
    switch (id) {
        case 0:
            t = mpfr_exp(mr, mx, MPFR_RNDN);
            break;
        case 1:
            t = mpfr_exp2(mr, mx, MPFR_RNDN);
            break;
        case 2:
            t = mpfr_expm1(mr, mx, MPFR_RNDN);
            break;
        case 3:
            t = mpfr_log(mr, mx, MPFR_RNDN);
            break;
        case 4:
            t = mpfr_log2(mr, mx, MPFR_RNDN);
            break;
        case 5:
            t = mpfr_log10(mr, mx, MPFR_RNDN);
            break;
        case 6:
            t = mpfr_log1p(mr, mx, MPFR_RNDN);
            break;
        case 8:
        case 32:
            t = mpfr_sin(mr, mx, MPFR_RNDN);
            break;
        case 9:
        case 33:
            t = mpfr_cos(mr, mx, MPFR_RNDN);
            break;
        case 10:
            t = mpfr_tan(mr, mx, MPFR_RNDN);
            break;
        case 11:
        case 34:
            t = mpfr_sinpi(mr, mx, MPFR_RNDN);
            break;
        case 12:
        case 35:
            t = mpfr_cospi(mr, mx, MPFR_RNDN);
            break;
        case 13:
            t = mpfr_atan(mr, mx, MPFR_RNDN);
            break;
        case 14:
            t = mpfr_atan2(mr, mx, my, MPFR_RNDN);
            break;
        case 15:
            t = mpfr_asin(mr, mx, MPFR_RNDN);
            break;
        case 16:
            t = mpfr_acos(mr, mx, MPFR_RNDN);
            break;
        case 17:
            t = mpfr_hypot(mr, mx, my, MPFR_RNDN);
            break;
        case 18:
            t = mpfr_cbrt(mr, mx, MPFR_RNDN);
            break;
        case 19:
            t = mpfr_sinh(mr, mx, MPFR_RNDN);
            break;
        case 20:
            t = mpfr_cosh(mr, mx, MPFR_RNDN);
            break;
        case 21:
            t = mpfr_tanh(mr, mx, MPFR_RNDN);
            break;
        case 22:
            t = mpfr_asinh(mr, mx, MPFR_RNDN);
            break;
        case 23:
            t = mpfr_acosh(mr, mx, MPFR_RNDN);
            break;
        case 24:
            t = mpfr_atanh(mr, mx, MPFR_RNDN);
            break;
        case 25:
            t = mpfr_erf(mr, mx, MPFR_RNDN);
            break;
        case 26:
            t = mpfr_erfc(mr, mx, MPFR_RNDN);
            break;
        case 30:
            t = mpfr_lgamma(mr, &lg_sign, mx, MPFR_RNDN);
            break;
        case 31:
            t = mpfr_gamma(mr, mx, MPFR_RNDN);
            break;
        case 36:
            t = mpfr_exp10(mr, mx, MPFR_RNDN);
            break;
        case 44:
            t = mpfr_j0(mr, mx, MPFR_RNDN);
            break;
        case 45:
            t = mpfr_j1(mr, mx, MPFR_RNDN);
            break;
        case 46:
            t = mpfr_y0(mr, mx, MPFR_RNDN);
            break;
        case 47:
            t = mpfr_y1(mr, mx, MPFR_RNDN);
            break;
        case 48:
            t = mpfr_jn(mr, static_cast<long>(static_cast<int>(y)), mx, MPFR_RNDN);
            break;
        case 49:
            t = mpfr_yn(mr, static_cast<long>(static_cast<int>(y)), mx, MPFR_RNDN);
            break;
        default:
            std::abort();
    }
    uint64_t out = mpfr_finalize_f64(mr, t);
    mpfr_clear(mx);
    mpfr_clear(my);
    mpfr_clear(mr);
    return out;
}

}  // namespace fp64_emu_test

#endif  // FP64_EMU_TESTS_MPFR_ORACLE_HPP
