#ifndef FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH
#define FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH

#include <fp64_emu/detail/math/cr_exact_algebraic.cuh>
#include <fp64_emu/detail/math/cr_mpf_special.cuh>
#include <fp64_emu/detail/math/exp_log.cuh>

#include <cmath>

namespace fp64_emu {

// Euclidean hypotenuse: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T hypot(T x, T y) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isinf(x) || isinf(y)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    }
    if (isnan(x) || isnan(y)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    T a = abs(x);
    T b = abs(y);
    if (a < b) {
        T tmp = a;
        a = b;
        b = tmp;
    }
    if (iszero(a)) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (iszero(b)) return a;
    if ((a.exp - b.exp) > 60.0f) return a;

    bool neg = false;
    uint64_t ma = 0ULL;
    uint64_t mb = 0ULL;
    int32_t ea = 0;
    int32_t eb = 0;
    detail::unpacked::normalize_60(a, neg, ma, ea);
    detail::unpacked::normalize_60(b, neg, mb, eb);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast a_s = ufp64_fast::from_raw(static_cast<int64_t>(ma), 0.0f);
        ufp64_fast b_s =
            ufp64_fast::from_raw(static_cast<int64_t>(mb), static_cast<float>(eb - ea));
        ufp64_fast aa_hi{}, aa_lo{}, bb_hi{}, bb_lo{};
        detail::math::exact_mul_pair(a_s, a_s, aa_hi, aa_lo);
        detail::math::exact_mul_pair(b_s, b_s, bb_hi, bb_lo);
        ufp64_fast s_hi{}, s_e{};
        detail::math::two_sum_fast(aa_hi, bb_hi, s_hi, s_e);
        ufp64_fast s_lo = detail::math::fast_add(s_e, detail::math::fast_add(aa_lo, bb_lo));
        auto r = detail::math::dd_sqrt(s_hi, s_lo);
        T out{};
        // dd_sqrt(a^2 + b^2): exact_mul_pair + two_sum_fast + dd_sqrt (~115b) => rel err <= 2^-105
        // (<< 1u<<14 = 2^-18 ULP).
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_dd<T>(
                    detail::math::fast_ldexp(r.hi, ea),
                    detail::math::fast_ldexp(r.lo, ea),
                    1u << 14,
                    out
                )
            )) {
            return out;
        }
        return T{detail::math::cr::hypot_exact_rne(static_cast<double>(x), static_cast<double>(y))};
    }
    uint64_t ua2 = ma << 2;
    uint64_t ub2 = (mb << 2) >> static_cast<uint32_t>(ea - eb);
    uint64_t s = __umul64hi(ua2, ua2) + __umul64hi(ub2, ub2);
    ufp64_fast r =
        detail::math::fast_sqrt(detail::unpacked::renorm(static_cast<int64_t>(s), 0.0f, 3));
    ufp64_fast out = detail::math::fast_ldexp(r, ea);
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::hypot_exact_rne(static_cast<double>(x), static_cast<double>(y))};
    }
    return T{std::hypot(static_cast<double>(x), static_cast<double>(y))};
#endif
}

// Cube root: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cbrt(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x) || isinf(x)) return x;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    int32_t q = e / 3;
    int32_t rem = e - 3 * q;
    if (rem < 0) {
        --q;
        rem += 3;
    }
    ufp64_fast u = ufp64_fast::from_raw(static_cast<int64_t>(mag), static_cast<float>(rem));
    uint32_t uf_bits =
        (static_cast<uint32_t>(127 + rem) << 23) | (static_cast<uint32_t>(mag >> 37) & 0x7FFFFFu);
    ufp64_fast y = ufp64_fast{detail::ptx::ex2_approx_f32(
        detail::ptx::lg2_approx_f32(__uint_as_float(uf_bits)) * 0.3333333432674408f
    )};
    ufp64_fast y3 = detail::math::fast_mul(detail::math::fast_sqr(y), y);
    y = detail::math::fast_mul(
        y,
        detail::math::fast_div(
            detail::math::fast_add(y3, detail::math::fast_ldexp(u, 1)),
            detail::math::fast_add(detail::math::fast_ldexp(y3, 1), u)
        )
    );
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast y2_hi{}, y2_lo{}, y3_hi{}, y3_lo{};
        detail::math::exact_mul_pair(y, y, y2_hi, y2_lo);
        detail::math::exact_mul_pair(y2_hi, y, y3_hi, y3_lo);
        y3_lo = detail::math::fast_fma(y2_lo, y, y3_lo);
        ufp64_fast d_hi{}, d_lo{};
        detail::math::two_sum_fast(u, -y3_hi, d_hi, d_lo);
        ufp64_fast rem = detail::math::fast_sub(detail::math::fast_add(d_hi, d_lo), y3_lo);
        ufp64_fast dy = detail::math::fast_div(rem, detail::math::fast_mul(ufp64_fast{3.0}, y2_hi));
        // Cubic Halley/Newton DD refinement on 61-bit seed: rel err <= 2^-105 (<< 1u<<14).
        T out{};
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_dd<T>(
                    detail::math::fast_ldexp(y, q), detail::math::fast_ldexp(dy, q), 1u << 14, out
                )
            )) {
            return neg ? -out : out;
        }
        return T{detail::math::cr::cbrt_exact_rne(static_cast<double>(x))};
    }
    ufp64_fast res = detail::math::fast_ldexp(y, q);
    ufp64_fast out = neg ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::cbrt_exact_rne(static_cast<double>(x))};
    }
    return T{std::cbrt(static_cast<double>(x))};
#endif
}

// Hyperbolic sine: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T sinh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x) || isinf(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
    if constexpr (detail::unpacked::is_exact_v<T>) {
        if (ax > ufp64_fast{710.4758600739439}) {
            return T::from_raw(
                signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne,
                detail::unpacked::kInf
            );
        }
        T out{};
        bool ok = false;
        if (ax.exp < -7.0f) {
            ufp64_fast z = detail::math::fast_sqr(ax);
            int64_t p = detail::math::eval_horner_q62(
                detail::math::to_q62_unit(z), detail::math::kSinhTailQ62
            );
            ufp64_fast tail =
                detail::math::fast_mul(detail::math::fast_mul(ax, z), detail::math::from_q62(p));
            ufp64_fast s_hi{}, s_lo{};
            detail::math::two_sum_fast(ax, tail, s_hi, s_lo);
            // |x| < 2^-7: x^3/6 <= 2^-16.6 * |x|, fast_mul (2^-56) => rel err <= 2^-70.6
            // (2^-17.6 ULP). Margin 1u<<17 (2^-15 ULP).
            ok = detail::math::try_finish_rne_dd<T>(s_hi, s_lo, 1u << 17, out);
        } else if (ax < ufp64_fast{28.0}) {
            auto ep = detail::math::exp_core_q93(ax, 0);
            auto e_dd = detail::math::q93_to_dd(ep.hi_q61, ep.lo_q93, static_cast<float>(ep.k));
            auto inv = detail::math::dd_rcp(e_dd.hi, e_dd.lo);
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(e_dd.hi, -inv.hi, s_hi, s_e);
            ufp64_fast s_lo = detail::math::fast_add(s_e, detail::math::fast_sub(e_dd.lo, inv.lo));
            // 2^-7 <= |x| < 28: exp_core_q93 (2^-72.5) canceled by <= 2^7 => rel err <= 2^-65.5
            // (2^-12.5 ULP). Margin 1u<<20 (2^-12 ULP).
            ok = detail::math::try_finish_rne_dd<T>(
                detail::math::fast_ldexp(s_hi, -1),
                detail::math::fast_ldexp(s_lo, -1),
                1u << 20,
                out
            );
        } else {
            auto ep = detail::math::exp_core_q93(ax, -1);
            // |x| >= 28: e^(-2|x|) <= e^-56 < 2^-80.7, so sinh(x) agrees with e^x/2 to >80 bits;
            // exp_core_q93 rel err <= 2^-72.5 (2^-19.5 ULP). Margin 1u<<14 (2^-18 ULP).
            ok = detail::math::try_finish_rne_q93<T>(ep.hi_q61, ep.lo_q93, ep.k - 1, 1u << 14, out);
        }
        if (FP64_EMU_LIKELY(ok)) return signbit(x) ? -out : out;
        return T{detail::math::cr::sinh_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast res;
    if (ax.exp < 0.0f) {
        if (ax.exp < -4.0f) {
            ufp64_fast z = detail::math::fast_sqr(ax);
            int64_t p = detail::math::eval_horner_q62(
                detail::math::to_q62_unit(z), detail::math::kSinhTailQ62
            );
            res = detail::math::fast_fma(
                detail::math::fast_mul(ax, z), detail::math::from_q62(p), ax
            );
        } else {
            int64_t xq = detail::math::to_q62_unit(ax);
            int64_t zq = detail::math::mul_q62(xq, xq);
            int64_t p = detail::math::eval_horner_q62(zq, detail::math::kSinhTailQ62);
            res = detail::math::from_q62(
                xq + detail::math::mul_q62(detail::math::mul_q62(xq, zq), p)
            );
        }
    } else if (ax < ufp64_fast{22.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, 0);
        ufp64_fast e = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        res = detail::math::fast_ldexp(detail::math::fast_sub(e, detail::math::fast_rcp(e)), -1);
    } else if (ax <= ufp64_fast{710.4758600739439}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, -1);
        res = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
    } else {
        return T::from_raw(
            signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    ufp64_fast out = signbit(x) ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::sinh_exact_rne(static_cast<double>(x))};
    }
    return T{std::sinh(static_cast<double>(x))};
#endif
}

// Hyperbolic cosine: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cosh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        if (ax > ufp64_fast{710.4758600739439}) {
            return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
        }
        T out{};
        bool ok = false;
        if (ax.exp < -4.0f) {
            ufp64_fast z_hi{}, z_lo{};
            detail::math::exact_mul_pair(ax, ax, z_hi, z_lo);
            int64_t zq = detail::math::to_q62_unit(z_hi);
            int64_t acc = detail::math::kCoshTailQ62[9];
            for (int i = 8; i >= 1; --i) {
                acc = detail::math::mul_q62(acc, zq) + detail::math::kCoshTailQ62[i];
            }
            ufp64_fast tail = detail::math::fast_fma(
                detail::math::fast_sqr(z_hi),
                detail::math::from_q62(acc),
                detail::math::fast_ldexp(z_lo, -1)
            );
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(
                ufp64_fast{1.0}, detail::math::fast_ldexp(z_hi, -1), s_hi, s_e
            );
            // |x| < 2^-4: x^4/24 <= 2^-20.6, fast_fma (2^-56) => rel err <= 2^-74.6 (2^-21.6 ULP).
            // Margin 1u<<15 (2^-17 ULP).
            ok = detail::math::try_finish_rne_dd<T>(
                s_hi, detail::math::fast_add(s_e, tail), 1u << 15, out
            );
        } else if (ax < ufp64_fast{28.0}) {
            auto ep = detail::math::exp_core_q93(ax, 0);
            auto e_dd = detail::math::q93_to_dd(ep.hi_q61, ep.lo_q93, static_cast<float>(ep.k));
            auto inv = detail::math::dd_rcp(e_dd.hi, e_dd.lo);
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(e_dd.hi, inv.hi, s_hi, s_e);
            ufp64_fast s_lo = detail::math::fast_add(s_e, detail::math::fast_add(e_dd.lo, inv.lo));
            // 2^-4 <= |x| < 28: e^|x| + e^-|x| has no cancellation; exp_core_q93 (<= 2^-72.5) +
            // dd_rcp preserves rel err <= 2^-72 (2^-19 ULP). Margin 1u<<15 (2^-17 ULP).
            ok = detail::math::try_finish_rne_dd<T>(
                detail::math::fast_ldexp(s_hi, -1),
                detail::math::fast_ldexp(s_lo, -1),
                1u << 15,
                out
            );
        } else {
            auto ep = detail::math::exp_core_q93(ax, -1);
            // |x| >= 28: e^(-2|x|) < 2^-80.7, so cosh(x) agrees with e^|x|/2 to >80 bits;
            // exp_core_q93 rel err <= 2^-72.5 (2^-19.5 ULP). Margin 1u<<14 (2^-18 ULP).
            ok = detail::math::try_finish_rne_q93<T>(ep.hi_q61, ep.lo_q93, ep.k - 1, 1u << 14, out);
        }
        if (FP64_EMU_LIKELY(ok)) return out;
        return T{detail::math::cr::cosh_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast res{};
    if (ax.exp < 0.0f) {
        int64_t zq = detail::math::to_q62_unit(detail::math::fast_sqr(ax));
        int64_t p = detail::math::eval_horner_q62(zq, detail::math::kCoshTailQ62);
        res = detail::math::from_q62(detail::math::kQ62One + detail::math::mul_q62(zq, p));
    } else if (ax < ufp64_fast{22.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, 0);
        ufp64_fast e = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        res = detail::math::fast_ldexp(detail::math::fast_add(e, detail::math::fast_rcp(e)), -1);
    } else if (ax <= ufp64_fast{710.4758600739439}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, -1);
        res = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
    } else {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    }
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::cosh_exact_rne(static_cast<double>(x))};
    }
    return T{std::cosh(static_cast<double>(x))};
#endif
}

// Hyperbolic tangent: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T tanh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
    if (isinf(x) || ax >= ufp64_fast{22.0}) {
        return T::from_raw(signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, 0.0f);
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        T out{};
        bool ok = false;
        if (ax.exp < -7.0f) {
            ufp64_fast z = detail::math::fast_sqr(ax);
            int64_t p = detail::math::eval_horner_q62(
                detail::math::to_q62_unit(z), detail::math::kTanhTailQ62
            );
            ufp64_fast tail =
                detail::math::fast_mul(detail::math::fast_mul(ax, z), detail::math::from_q62(p));
            ufp64_fast s_hi{}, s_lo{};
            detail::math::two_sum_fast(ax, tail, s_hi, s_lo);
            // |x| < 2^-7: x^3/3 <= 2^-15.6 * |x|, fast_mul (2^-56) => rel err <= 2^-69.6
            // (2^-16.6 ULP). Margin 1u<<18 (2^-14 ULP).
            ok = detail::math::try_finish_rne_dd<T>(s_hi, s_lo, 1u << 18, out);
        } else {
            auto ep = detail::math::exp_core_q93(detail::math::fast_ldexp(ax, 1), 0);
            auto e_dd = detail::math::q93_to_dd(ep.hi_q61, ep.lo_q93, static_cast<float>(ep.k));
            ufp64_fast n_hi{}, n_e{}, d_hi{}, d_e{};
            detail::math::two_sum_fast(e_dd.hi, ufp64_fast{-1.0}, n_hi, n_e);
            detail::math::two_sum_fast(e_dd.hi, ufp64_fast{1.0}, d_hi, d_e);
            ufp64_fast dn_hi{}, dn_lo{};
            detail::math::two_sum_fast(d_hi, detail::math::fast_add(d_e, e_dd.lo), dn_hi, dn_lo);
            auto q_dd =
                detail::math::dd_div(n_hi, detail::math::fast_add(n_e, e_dd.lo), dn_hi, dn_lo);
            // |x| >= 2^-7: exp(2x)-1 cancels by <= 2^6 => rel err <= 2^-66.5 (2^-13.5 ULP).
            // Margin 1u<<19 (2^-13 ULP).
            ok = detail::math::try_finish_rne_dd<T>(q_dd.hi, q_dd.lo, 1u << 19, out);
        }
        if (FP64_EMU_LIKELY(ok)) return signbit(x) ? -out : out;
        return T{detail::math::cr::tanh_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast res;
    if (ax.exp < -6.0f) {
        ufp64_fast z = detail::math::fast_sqr(ax);
        int64_t p =
            detail::math::eval_horner_q62(detail::math::to_q62_unit(z), detail::math::kTanhTailQ62);
        res = detail::math::fast_fma(detail::math::fast_mul(ax, z), detail::math::from_q62(p), ax);
    } else {
        ufp64_fast t = detail::math::expm1_core_fast(detail::math::fast_ldexp(ax, 1));
        res = detail::math::fast_div(t, detail::math::fast_add(t, ufp64_fast{2.0}));
    }
    ufp64_fast out = signbit(x) ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::tanh_exact_rne(static_cast<double>(x))};
    }
    return T{std::tanh(static_cast<double>(x))};
#endif
}

namespace detail::math {

#if FP64_EMU_IS_DEVICE_CODE
// Compute erfc(af) * exp(af^2) * af = g(af) for af > 1.25 (rational minimax in s = 1/af^2).
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast erfcx_gt125_fast(ufp64_fast af) noexcept {
    static constexpr double kP3[8] = {
        -0x1.20dd738389183p-2,
        -0x1.48795f428cb63p+2,
        -0x1.fe9186baff1a3p+4,
        -0x1.507a5c291db09p+6,
        -0x1.7d35775b4e83bp+6,
        -0x1.4dc883a936e35p+5,
        -0x1.4810356b9efa1p+2,
        -0x1.2e866ded2c806p-6,
    };
    static constexpr double kQ3[8] = {
        1.0,
        0x1.3b1a3ddb9ea9cp+4,
        0x1.15d26930c9862p+7,
        0x1.bdd45d26f6573p+8,
        0x1.56992d68bd4afp+9,
        0x1.e6d7ab85e7544p+8,
        0x1.192c686cce4f3p+7,
        0x1.75c15a165b0c4p+3,
    };
    static constexpr double kP4[7] = {
        -0x1.20dd750415058p-2,
        -0x1.c8f21a7eb43a1p+2,
        -0x1.ed38315dddf9fp+5,
        -0x1.b7bfa26c913b4p+7,
        -0x1.34ee487124888p+8,
        -0x1.00c52c90d6b4dp+7,
        -0x1.4cf850f3a56aap+1,
    };
    static constexpr double kQ4[7] = {
        1.0,
        0x1.acf5251e1ad43p+4,
        0x1.fe08b13b65286p+7,
        0x1.0ca30b1396bbbp+10,
        0x1.fedd3e0baae1fp+10,
        0x1.8acbab5517942p+10,
        0x1.6373bfa5f67e9p+8,
    };
    static constexpr double kP5[6] = {
        -0x1.20dd750429b6dp-2,
        -0x1.ea7ee0a2a36dap+2,
        -0x1.0d064931a3e3fp+6,
        -0x1.b5d6c0c4ae4fdp+7,
        -0x1.ae418d8a8a67bp+7,
        -0x1.cf696cf839000p+3,
    };
    static constexpr double kQ5[6] = {
        1.0,
        0x1.cab0bf6dceb64p+4,
        0x1.15ab45978cd93p+8,
        0x1.128b0516811aep+10,
        0x1.a5742fdcb8f5bp+10,
        0x1.70f9a6a2fca25p+9,
    };
    ufp64_fast s = fast_rcp(fast_sqr(af));
    ufp64_fast corr;
    if (af <= ufp64_fast{2.5}) {
        corr = fast_mul(s, fast_div(eval_horner_fast(s, kP3), eval_horner_fast(s, kQ3)));
    } else if (af <= ufp64_fast{6.0}) {
        corr = fast_mul(s, fast_div(eval_horner_fast(s, kP4), eval_horner_fast(s, kQ4)));
    } else {
        corr = fast_mul(s, fast_div(eval_horner_fast(s, kP5), eval_horner_fast(s, kQ5)));
    }
    ufp64_fast g = fast_add(ufp64_fast::from_raw(1300932607094779154LL, -1.0f), corr);
    return fast_div(g, af);
}
#endif

}  // namespace detail::math

// Complementary error function: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host &
// device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T erfc(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if (x <= T{-6.0}) return T{2.0};
    if (x >= T{28.0}) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);

    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast af = abs(xf);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast zero = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        ufp64_fast a2_hi{}, a2_lo{};
        if (af > ufp64_fast{1.25}) {
            detail::math::exact_mul_pair(af, af, a2_hi, a2_lo);
        }
        auto ec = detail::math::erfc_pos_dd(af, zero, -a2_hi, -a2_lo);
        ufp64_fast r_hi = ec.hi;
        ufp64_fast r_lo = ec.lo;
        if (signbit(x)) {
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(ufp64_fast{2.0}, -ec.hi, s_hi, s_e);
            r_hi = s_hi;
            r_lo = detail::math::fast_sub(s_e, ec.lo);
        }
        // erfc_pos_dd: Q94 Chebyshev (<= 2^-78) * exp_core_q93_dd (<= 2^-72.5) => rel err <= 2^-71
        // (2^-18 ULP). Margin 1u<<16 (2^-16 ULP) gives 4x headroom.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 16, out))) {
            return out;
        }
        return T{detail::math::cr::erfc_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast res{};
    if (af <= ufp64_fast{0.84375}) {
        int64_t xq = detail::math::to_q62_unit(xf);
        int64_t zq = detail::math::mul_q62(xq, xq);
        int64_t rq = detail::math::eval_horner_q62(zq, detail::math::kErfcP1Q62);
        res = detail::math::from_q62(detail::math::kQ62One - xq - detail::math::mul_q62(xq, rq));
    } else if (af <= ufp64_fast{1.25}) {
        int64_t dq =
            detail::math::to_q62_unit(detail::math::fast_sub(af, ufp64_fast{0x1.0c00000000000p+0}));
        ufp64_fast val =
            detail::math::from_q62(detail::math::eval_horner_q62(dq, detail::math::kErfcP2Q62));
        res = signbit(x) ? detail::math::fast_sub(ufp64_fast{2.0}, val) : val;
    } else {
        ufp64_fast ex = detail::math::erfcx_gt125_fast(af);
        ufp64_fast a2_hi;
        ufp64_fast a2_lo;
        detail::math::exact_mul_pair(af, af, a2_hi, a2_lo);
        int64_t lo_q62 = detail::math::to_q62_unit(-a2_lo);
        detail::math::exp_parts ep = detail::math::exp_core_q61(-a2_hi, lo_q62, 0);
        ufp64_fast y = detail::math::from_q61(ep.val_q61);
        ufp64_fast val = detail::math::fast_ldexp(detail::math::fast_mul(ex, y), ep.k);
        res = signbit(x) ? detail::math::fast_sub(ufp64_fast{2.0}, val) : val;
    }
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::erfc_exact_rne(static_cast<double>(x))};
    }
    return T{std::erfc(static_cast<double>(x))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH
