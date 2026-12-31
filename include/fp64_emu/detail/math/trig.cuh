#ifndef FP64_EMU_DETAIL_MATH_TRIG_CUH
#define FP64_EMU_DETAIL_MATH_TRIG_CUH

#include <fp64_emu/detail/math/cr_mpf_trig.cuh>
#include <fp64_emu/detail/math/kernels.cuh>

#include <cmath>

namespace fp64_emu {

template <ufp64_like T>
struct sincos_result {
    T sin;
    T cos;
};

// Simultaneous sine and cosine: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical to
// sin(x) and cos(x) across host and device).
template <ufp64_like T>
FP64_EMU_HOST_DEVICE void sincos(T x, T& s, T& c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        s = T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
        c = T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
        return;
    }
    if (x.exp < -27.0f) {
        s = x;
        c = T::from_raw(detail::unpacked::kOne, 0.0f);
        return;
    }

    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto tr = detail::math::trig_reduce_q94(detail::math::to_fast(x));
        T s_out{};
        T c_out{};
        bool s_ok = false;
        bool c_ok = false;
        if (FP64_EMU_LIKELY(!tr.fallback)) {
            if (FP64_EMU_LIKELY(!tr.is_small)) {
                int64_t sr_hi = 0LL, sr_lo = 0LL;
                int64_t cr_hi = 0LL, cr_lo = 0LL;
                detail::math::eval_sin_q94(tr.r_hi, tr.r_lo, sr_hi, sr_lo);
                detail::math::eval_cos_q94(tr.r_hi, tr.r_lo, cr_hi, cr_lo);
                bool swap = (tr.q & 1u) != 0u;
                int64_t sf_hi = swap ? cr_hi : sr_hi;
                int64_t sf_lo = swap ? cr_lo : sr_lo;
                int64_t cf_hi = swap ? sr_hi : cr_hi;
                int64_t cf_lo = swap ? sr_lo : cr_lo;
                // |r| >= 2^-6: eval_sin_q94 has abs err <= 4*2^-74 => rel <= 2^-66 (2^-13 ULP);
                // eval_cos_q94 has abs err <= 4*2^-71 => rel <= 2^-68.5 (2^-15.5 ULP). Margin
                // 1u<<20.
                s_ok = detail::math::try_finish_rne_q93<T>(sf_hi, sf_lo, -2, 1u << 20, s_out);
                c_ok = detail::math::try_finish_rne_q93<T>(cf_hi, cf_lo, -2, 1u << 20, c_out);
            } else {
                auto sr_dd = detail::math::eval_sin_small_dd(tr.r_small, tr.y_small);
                auto cr_dd = detail::math::eval_cos_small_dd(tr.r_small, tr.y_small);
                bool swap = (tr.q & 1u) != 0u;
                auto sf_dd = swap ? cr_dd : sr_dd;
                auto cf_dd = swap ? sr_dd : cr_dd;
                // |r| < 2^-6 (and |r| >= 2^-25 CW / 2^-45 PH): rel err <= 2^-74 (2^-21 ULP).
                // Margin 1u<<16 (2^-16 ULP).
                s_ok = detail::math::try_finish_rne_dd<T>(sf_dd.hi, sf_dd.lo, 1u << 16, s_out);
                c_ok = detail::math::try_finish_rne_dd<T>(cf_dd.hi, cf_dd.lo, 1u << 16, c_out);
            }
        }
        bool neg_s = ((tr.q & 2u) != 0u) ^ tr.neg_x;
        bool neg_c = (tr.q == 1u || tr.q == 2u);
        s = FP64_EMU_LIKELY(s_ok) ? (neg_s ? -s_out : s_out)
                                  : T{detail::math::cr::sin_exact_rne(static_cast<double>(x))};
        c = FP64_EMU_LIKELY(c_ok) ? (neg_c ? -c_out : c_out)
                                  : T{detail::math::cr::cos_exact_rne(static_cast<double>(x))};
        return;
    }

    detail::math::trig_reduction tr = detail::math::trig_reduce_fast(detail::math::to_fast(x));
    ufp64_fast sr;
    ufp64_fast cr;
    if (FP64_EMU_LIKELY(!tr.is_small)) {
        int64_t z = detail::math::mul_q62(tr.r_q62, tr.r_q62);
        sr = detail::math::eval_sin_q62(tr.r_q62, z);
        cr = detail::math::eval_cos_q62(z);
    } else {
        sr = detail::math::eval_sin_small(tr.r_small, tr.y_small);
        cr = detail::math::eval_cos_small(tr.r_small);
    }

    ufp64_fast sf;
    ufp64_fast cf;
    switch (tr.q) {
        case 0u:
            sf = sr;
            cf = cr;
            break;
        case 1u:
            sf = cr;
            cf = -sr;
            break;
        case 2u:
            sf = -sr;
            cf = -cr;
            break;
        default:
            sf = -cr;
            cf = sr;
            break;
    }
    if (tr.neg_x) sf = -sf;
    s = detail::math::finish<T>(sf);
    c = detail::math::finish<T>(cf);
#else
    double d = static_cast<double>(x);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        s = T{detail::math::cr::sin_exact_rne(d)};
        c = T{detail::math::cr::cos_exact_rne(d)};
    } else {
        s = T{std::sin(d)};
        c = T{std::cos(d)};
    }
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE sincos_result<T> sincos(T x) noexcept {
    sincos_result<T> out{};
    sincos(x, out.sin, out.cos);
    return out;
}

// Sine: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical to sincos(x).sin).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T sin(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return x;

    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto tr = detail::math::trig_reduce_q94(detail::math::to_fast(x));
        T out{};
        bool ok = false;
        if (FP64_EMU_LIKELY(!tr.fallback)) {
            if (FP64_EMU_LIKELY(!tr.is_small)) {
                int64_t hi = 0LL, lo = 0LL;
                if ((tr.q & 1u) == 0u) {
                    detail::math::eval_sin_q94(tr.r_hi, tr.r_lo, hi, lo);
                } else {
                    detail::math::eval_cos_q94(tr.r_hi, tr.r_lo, hi, lo);
                }
                // |r| >= 2^-6: eval_sin_q94 / eval_cos_q94 rel err <= 2^-66 (2^-13 ULP). Margin
                // 1u<<20.
                ok = detail::math::try_finish_rne_q93<T>(hi, lo, -2, 1u << 20, out);
            } else {
                auto dd = ((tr.q & 1u) == 0u)
                              ? detail::math::eval_sin_small_dd(tr.r_small, tr.y_small)
                              : detail::math::eval_cos_small_dd(tr.r_small, tr.y_small);
                // |r| < 2^-6 (and |r| >= 2^-25 CW / 2^-45 PH): rel err <= 2^-74 (2^-21 ULP).
                ok = detail::math::try_finish_rne_dd<T>(dd.hi, dd.lo, 1u << 16, out);
            }
        }
        if (FP64_EMU_LIKELY(ok)) {
            bool neg = ((tr.q & 2u) != 0u) ^ tr.neg_x;
            return neg ? -out : out;
        }
        return T{detail::math::cr::sin_exact_rne(static_cast<double>(x))};
    }

    detail::math::trig_reduction tr = detail::math::trig_reduce_fast(detail::math::to_fast(x));
    ufp64_fast res;
    if ((tr.q & 1u) == 0u) {
        if (FP64_EMU_LIKELY(!tr.is_small)) {
            res = detail::math::eval_sin_q62(tr.r_q62, detail::math::mul_q62(tr.r_q62, tr.r_q62));
        } else {
            res = detail::math::eval_sin_small(tr.r_small, tr.y_small);
        }
    } else {
        if (FP64_EMU_LIKELY(!tr.is_small)) {
            res = detail::math::eval_cos_q62(detail::math::mul_q62(tr.r_q62, tr.r_q62));
        } else {
            res = detail::math::eval_cos_small(tr.r_small);
        }
    }
    if ((tr.q & 2u) != 0u) res = -res;
    if (tr.neg_x) res = -res;
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::sin_exact_rne(static_cast<double>(x))};
    }
    return T{std::sin(static_cast<double>(x))};
#endif
}

// Cosine: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical to sincos(x).cos).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cos(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);

    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto tr = detail::math::trig_reduce_q94(detail::math::to_fast(x));
        T out{};
        bool ok = false;
        if (FP64_EMU_LIKELY(!tr.fallback)) {
            if (FP64_EMU_LIKELY(!tr.is_small)) {
                int64_t hi = 0LL, lo = 0LL;
                if ((tr.q & 1u) == 0u) {
                    detail::math::eval_cos_q94(tr.r_hi, tr.r_lo, hi, lo);
                } else {
                    detail::math::eval_sin_q94(tr.r_hi, tr.r_lo, hi, lo);
                }
                // |r| >= 2^-6: eval_sin_q94 / eval_cos_q94 rel err <= 2^-66 (2^-13 ULP). Margin
                // 1u<<20.
                ok = detail::math::try_finish_rne_q93<T>(hi, lo, -2, 1u << 20, out);
            } else {
                auto dd = ((tr.q & 1u) == 0u)
                              ? detail::math::eval_cos_small_dd(tr.r_small, tr.y_small)
                              : detail::math::eval_sin_small_dd(tr.r_small, tr.y_small);
                // |r| < 2^-6 (and |r| >= 2^-25 CW / 2^-45 PH): rel err <= 2^-74 (2^-21 ULP).
                ok = detail::math::try_finish_rne_dd<T>(dd.hi, dd.lo, 1u << 16, out);
            }
        }
        if (FP64_EMU_LIKELY(ok)) {
            bool neg = (tr.q == 1u || tr.q == 2u);
            return neg ? -out : out;
        }
        return T{detail::math::cr::cos_exact_rne(static_cast<double>(x))};
    }

    detail::math::trig_reduction tr = detail::math::trig_reduce_fast(detail::math::to_fast(x));
    ufp64_fast res;
    if ((tr.q & 1u) == 0u) {
        if (FP64_EMU_LIKELY(!tr.is_small)) {
            res = detail::math::eval_cos_q62(detail::math::mul_q62(tr.r_q62, tr.r_q62));
        } else {
            res = detail::math::eval_cos_small(tr.r_small);
        }
    } else {
        if (FP64_EMU_LIKELY(!tr.is_small)) {
            res = detail::math::eval_sin_q62(tr.r_q62, detail::math::mul_q62(tr.r_q62, tr.r_q62));
        } else {
            res = detail::math::eval_sin_small(tr.r_small, tr.y_small);
        }
    }
    if (tr.q == 1u || tr.q == 2u) res = -res;
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::cos_exact_rne(static_cast<double>(x))};
    }
    return T{std::cos(static_cast<double>(x))};
#endif
}

// Tangent: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T tan(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return x;

    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto tr = detail::math::trig_reduce_q94(detail::math::to_fast(x));
        if (FP64_EMU_LIKELY(!tr.fallback)) {
            detail::math::double_double_pair sr_dd{};
            detail::math::double_double_pair cr_dd{};
            if (FP64_EMU_LIKELY(!tr.is_small)) {
                int64_t sr_hi = 0LL, sr_lo = 0LL;
                int64_t cr_hi = 0LL, cr_lo = 0LL;
                detail::math::eval_sin_q94(tr.r_hi, tr.r_lo, sr_hi, sr_lo);
                detail::math::eval_cos_q94(tr.r_hi, tr.r_lo, cr_hi, cr_lo);
                sr_dd = detail::math::q94_to_dd(sr_hi, sr_lo);
                cr_dd = detail::math::q94_to_dd(cr_hi, cr_lo);
            } else {
                sr_dd = detail::math::eval_sin_small_dd(tr.r_small, tr.y_small);
                cr_dd = detail::math::eval_cos_small_dd(tr.r_small, tr.y_small);
            }
            auto q_dd = ((tr.q & 1u) == 0u)
                            ? detail::math::dd_div(sr_dd.hi, sr_dd.lo, cr_dd.hi, cr_dd.lo)
                            : detail::math::dd_div(-cr_dd.hi, -cr_dd.lo, sr_dd.hi, sr_dd.lo);
            // |r| >= 2^-6: sin/cos rel err <= 2^-66 + 2^-68.5 => tan rel err <= 2^-65 (2^-12 ULP).
            // Margin 1u<<21 (2^-11 ULP).
            T out{};
            if (FP64_EMU_LIKELY(
                    detail::math::try_finish_rne_dd<T>(q_dd.hi, q_dd.lo, 1u << 21, out)
                )) {
                return tr.neg_x ? -out : out;
            }
        }
        return T{detail::math::cr::tan_exact_rne(static_cast<double>(x))};
    }

    detail::math::trig_reduction tr = detail::math::trig_reduce_fast(detail::math::to_fast(x));
    ufp64_fast sr;
    ufp64_fast cr;
    if (FP64_EMU_LIKELY(!tr.is_small)) {
        int64_t z = detail::math::mul_q62(tr.r_q62, tr.r_q62);
        sr = detail::math::eval_sin_q62(tr.r_q62, z);
        cr = detail::math::eval_cos_q62(z);
    } else {
        sr = detail::math::eval_sin_small(tr.r_small, tr.y_small);
        cr = detail::math::eval_cos_small(tr.r_small);
    }
    ufp64_fast res =
        ((tr.q & 1u) == 0u) ? detail::math::fast_div(sr, cr) : detail::math::fast_div(-cr, sr);
    ufp64_fast out = tr.neg_x ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::tan_exact_rne(static_cast<double>(x))};
    }
    return T{std::tan(static_cast<double>(x))};
#endif
}

// Arctangent: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T atan(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    if (isinf(x)) {
        ufp64_fast pio2 = detail::math::from_q62(detail::math::kAtanAnchorQ62[3]);
        return detail::math::finish<T>(signbit(x) ? -pio2 : pio2);
    }
    if (x.exp < -27.0f) return x;
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast zero = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        auto dd = detail::math::atan_pos_dd(detail::math::to_fast(abs(x)), zero);
        // atan_pos_dd: |t| < 2^-7 has rel err <= 2^-69.6 (2^-16.6 ULP); |t| >= 2^-7 Q82 has
        // rel err <= 2^-73 (2^-20 ULP). Margin 1u<<18 (2^-14 ULP).
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(dd.hi, dd.lo, 1u << 18, out))) {
            return signbit(x) ? -out : out;
        }
        return T{detail::math::cr::atan_exact_rne(static_cast<double>(x))};
    }
    ufp64_fast res = detail::math::atan_pos_fast(detail::math::to_fast(abs(x)));
    ufp64_fast out = signbit(x) ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::atan_exact_rne(static_cast<double>(x))};
    }
    return T{std::atan(static_cast<double>(x))};
#endif
}

// Two-argument arctangent: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host &
// device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T atan2(T y, T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isnan(y)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    T pzero = T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    T nzero = T::from_raw(-detail::unpacked::kOne, -detail::unpacked::kInf);
    ufp64_fast pi = detail::math::from_q62(detail::math::kAtanAnchorQ62[3], 1.0f);
    ufp64_fast pio2 = detail::math::from_q62(detail::math::kAtanAnchorQ62[3]);
    ufp64_fast pio4 = detail::math::from_q62(detail::math::kAtanAnchorQ62[1]);
    ufp64_fast three_pio4 = detail::math::fast_add(pio2, pio4);

    bool ny = signbit(y);
    bool nx = signbit(x);
    if (iszero(y)) {
        if (nx) return detail::math::finish<T>(ny ? -pi : pi);
        return ny ? nzero : pzero;
    }
    if (iszero(x)) return detail::math::finish<T>(ny ? -pio2 : pio2);
    if (isinf(x)) {
        if (isinf(y)) {
            ufp64_fast ang = nx ? three_pio4 : pio4;
            return detail::math::finish<T>(ny ? -ang : ang);
        }
        if (nx) return detail::math::finish<T>(ny ? -pi : pi);
        return ny ? nzero : pzero;
    }
    if (isinf(y)) return detail::math::finish<T>(ny ? -pio2 : pio2);

    ufp64_fast ay = detail::math::to_fast(abs(y));
    ufp64_fast ax = detail::math::to_fast(abs(x));
    float diff_e = ay.exp - ax.exp;
    // For |y|/|x| >= 2^85, |pi/2 - atan(|y|/|x|)| < 2^-85 (< 2^-32 ULP of pi/2).
    if (diff_e > 85.0f) return detail::math::finish<T>(ny ? -pio2 : pio2);
    if (diff_e < -60.0f) {
        if (!nx) {
            if constexpr (detail::unpacked::is_exact_v<T>) {
                ufp64_fast zero =
                    ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
                auto ratio = detail::math::dd_div(ay, zero, ax, zero);
                // |q| < 2^-59: |atan(q) - q| < q^3/3 < 2^-119 * q and dd_div err <= 2^-105
                // (<< 1u<<14 = 2^-18 ULP); exact midpoints fall through to atan2_exact_rne.
                T out{};
                if (FP64_EMU_LIKELY(
                        detail::math::try_finish_rne_dd<T>(ratio.hi, ratio.lo, 1u << 14, out)
                    )) {
                    return ny ? -out : out;
                }
                return T{detail::math::cr::atan2_exact_rne(
                    static_cast<double>(y), static_cast<double>(x)
                )};
            }
            ufp64_fast ratio = detail::math::fast_div(ay, ax);
            ufp64_fast out = ny ? -ratio : ratio;
            return detail::math::finish<T>(out);
        }
        return detail::math::finish<T>(ny ? -pi : pi);
    }

    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast zero = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        auto ratio = detail::math::dd_div(ay, zero, ax, zero);
        auto z = detail::math::atan_pos_dd(ratio.hi, ratio.lo);
        ufp64_fast r_hi = z.hi;
        ufp64_fast r_lo = z.lo;
        if (nx) {
            auto pi_dd = detail::math::q94_to_dd(
                detail::math::kAtanAnchorQ62[3], detail::math::kAtanAnchorLo32[3], 1.0f
            );
            ufp64_fast s_hi{};
            ufp64_fast s_e{};
            detail::math::two_sum_fast(pi_dd.hi, -z.hi, s_hi, s_e);
            r_hi = s_hi;
            r_lo = detail::math::fast_add(s_e, detail::math::fast_sub(pi_dd.lo, z.lo));
        }
        // atan_pos_dd rel err <= 2^-69.6 (2^-16.6 ULP); pi - z adds <= 2^-85. Margin 1u<<18.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 18, out))) {
            return ny ? -out : out;
        }
        return T{detail::math::cr::atan2_exact_rne(static_cast<double>(y), static_cast<double>(x))};
    }
    ufp64_fast z = detail::math::atan_pos_fast(detail::math::fast_div(ay, ax));
    if (nx) z = detail::math::fast_sub(pi, z);
    ufp64_fast out = ny ? -z : z;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::atan2_exact_rne(static_cast<double>(y), static_cast<double>(x))};
    }
    return T{std::atan2(static_cast<double>(y), static_cast<double>(x))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_TRIG_CUH
