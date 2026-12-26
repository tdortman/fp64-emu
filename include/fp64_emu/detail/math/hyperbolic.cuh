#ifndef FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH
#define FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH

#include "exp_log.cuh"

#include <cmath>

namespace fp64_emu {

// Overflow/underflow-free Euclidean hypotenuse via 128-bit integer sum of squares (<= 1 ULP).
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
    uint64_t ua2 = ma << 2;
    uint64_t ub2 = (mb << 2) >> static_cast<uint32_t>(ea - eb);
    uint64_t s = __umul64hi(ua2, ua2) + __umul64hi(ub2, ub2);
    ufp64_fast r =
        detail::math::fast_sqrt(detail::unpacked::renorm(static_cast<int64_t>(s), 0.0f, 3));
    return detail::math::finish<T>(detail::math::fast_ldexp(r, ea));
#else
    return T{std::hypot(static_cast<double>(x), static_cast<double>(y))};
#endif
}

// Cube root via FP32 seed and one 61-bit Halley step (<= 1 ULP).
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
    ufp64_fast res = detail::math::fast_ldexp(y, q);
    return detail::math::finish<T>(neg ? -res : res);
#else
    return T{std::cbrt(static_cast<double>(x))};
#endif
}

// Hyperbolic sine via direct Q62 odd polynomial on |x| < 1 and table exp for |x| >= 1 (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T sinh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x) || isinf(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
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
    return detail::math::finish<T>(signbit(x) ? -res : res);
#else
    return T{std::sinh(static_cast<double>(x))};
#endif
}

// Hyperbolic cosine via direct Q62 even polynomial on |x| < 1 and table exp for |x| >= 1 (<= 1
// ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cosh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if (ax.exp < 0.0f) {
        int64_t zq = detail::math::to_q62_unit(detail::math::fast_sqr(ax));
        int64_t p = detail::math::eval_horner_q62(zq, detail::math::kCoshTailQ62);
        return detail::math::finish<T>(
            detail::math::from_q62(detail::math::kQ62One + detail::math::mul_q62(zq, p))
        );
    }
    if (ax < ufp64_fast{22.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, 0);
        ufp64_fast e = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        return detail::math::finish<T>(
            detail::math::fast_ldexp(detail::math::fast_add(e, detail::math::fast_rcp(e)), -1)
        );
    }
    if (ax <= ufp64_fast{710.4758600739439}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, -1);
        return detail::math::finish<T>(
            detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k))
        );
    }
    return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
#else
    return T{std::cosh(static_cast<double>(x))};
#endif
}

// Hyperbolic tangent via Q62 small-|x| polynomial or single-division expm1(2|x|)/(expm1(2|x|)+2).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T tanh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
    ufp64_fast res;
    if (isinf(x) || ax >= ufp64_fast{22.0}) {
        res = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    } else if (ax.exp < -6.0f) {
        ufp64_fast z = detail::math::fast_sqr(ax);
        int64_t p =
            detail::math::eval_horner_q62(detail::math::to_q62_unit(z), detail::math::kTanhTailQ62);
        res = detail::math::fast_fma(detail::math::fast_mul(ax, z), detail::math::from_q62(p), ax);
    } else {
        ufp64_fast t = detail::math::expm1_core_fast(detail::math::fast_ldexp(ax, 1));
        res = detail::math::fast_div(t, detail::math::fast_add(t, ufp64_fast{2.0}));
    }
    return detail::math::finish<T>(signbit(x) ? -res : res);
#else
    return T{std::tanh(static_cast<double>(x))};
#endif
}

// Complementary error function across 5 minimax regions (<= 1 ULP including subnormal tail).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T erfc(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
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

    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if (x <= T{-6.0}) return T{2.0};
    if (x >= T{28.0}) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);

    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast af = abs(xf);
    if (af <= ufp64_fast{0.84375}) {
        int64_t xq = detail::math::to_q62_unit(xf);
        int64_t zq = detail::math::mul_q62(xq, xq);
        int64_t rq = detail::math::eval_horner_q62(zq, detail::math::kErfcP1Q62);
        return detail::math::finish<T>(
            detail::math::from_q62(detail::math::kQ62One - xq - detail::math::mul_q62(xq, rq))
        );
    }
    if (af <= ufp64_fast{1.25}) {
        int64_t dq =
            detail::math::to_q62_unit(detail::math::fast_sub(af, ufp64_fast{0x1.0c00000000000p+0}));
        ufp64_fast val =
            detail::math::from_q62(detail::math::eval_horner_q62(dq, detail::math::kErfcP2Q62));
        return detail::math::finish<T>(
            signbit(x) ? detail::math::fast_sub(ufp64_fast{2.0}, val) : val
        );
    }

    ufp64_fast s = detail::math::fast_rcp(detail::math::fast_sqr(af));
    ufp64_fast corr;
    if (af <= ufp64_fast{2.5}) {
        corr = detail::math::fast_mul(
            s,
            detail::math::fast_div(
                detail::math::eval_horner_fast(s, kP3), detail::math::eval_horner_fast(s, kQ3)
            )
        );
    } else if (af <= ufp64_fast{6.0}) {
        corr = detail::math::fast_mul(
            s,
            detail::math::fast_div(
                detail::math::eval_horner_fast(s, kP4), detail::math::eval_horner_fast(s, kQ4)
            )
        );
    } else {
        corr = detail::math::fast_mul(
            s,
            detail::math::fast_div(
                detail::math::eval_horner_fast(s, kP5), detail::math::eval_horner_fast(s, kQ5)
            )
        );
    }
    ufp64_fast g = detail::math::fast_add(ufp64_fast{0x1.20dd750429b6dp-1}, corr);
    ufp64_fast a2_hi;
    ufp64_fast a2_lo;
    detail::math::exact_mul_pair(af, af, a2_hi, a2_lo);
    int64_t lo_q62 = detail::math::to_q62_unit(-a2_lo);
    detail::math::exp_parts ep = detail::math::exp_core_q61(-a2_hi, lo_q62, 0);
    ufp64_fast y = detail::math::from_q61(ep.val_q61);
    ufp64_fast val =
        detail::math::fast_ldexp(detail::math::fast_div(detail::math::fast_mul(g, y), af), ep.k);
    return detail::math::finish<T>(signbit(x) ? detail::math::fast_sub(ufp64_fast{2.0}, val) : val);
#else
    return T{std::erfc(static_cast<double>(x))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH
