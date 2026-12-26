#ifndef FP64_EMU_DETAIL_MATH_TRIG_CUH
#define FP64_EMU_DETAIL_MATH_TRIG_CUH

#include "kernels.cuh"

#include <cmath>

namespace fp64_emu {

template <ufp64_like T>
struct sincos_result {
    T sin;
    T cos;
};

// Simultaneous sine and cosine, bit-identical to sin(x) and cos(x).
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
    s = T{std::sin(d)};
    c = T{std::cos(d)};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE sincos_result<T> sincos(T x) noexcept {
    sincos_result<T> out{};
    sincos(x, out.sin, out.cos);
    return out;
}

// Sine evaluating only the needed quadrant kernel (bit-identical to sincos(x).sin).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T sin(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return x;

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
    return T{std::sin(static_cast<double>(x))};
#endif
}

// Cosine evaluating only the needed quadrant kernel (bit-identical to sincos(x).cos).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cos(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);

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
    return T{std::cos(static_cast<double>(x))};
#endif
}

// Tangent via shared Q62 sin/cos reduction and one 61-bit division (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T tan(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return x;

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
    return detail::math::finish<T>(tr.neg_x ? -res : res);
#else
    return T{std::tan(static_cast<double>(x))};
#endif
}

// Arctangent using 4 anchor intervals and degree-11 Q62 minimax polynomial (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T atan(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    if (isinf(x)) {
        ufp64_fast pio2 = detail::math::from_q62(detail::math::kAtanAnchorQ62[3]);
        return detail::math::finish<T>(signbit(x) ? -pio2 : pio2);
    }
    if (x.exp < -27.0f) return x;
    ufp64_fast res = detail::math::atan_pos_fast(detail::math::to_fast(abs(x)));
    return detail::math::finish<T>(signbit(x) ? -res : res);
#else
    return T{std::atan(static_cast<double>(x))};
#endif
}

// Two-argument arctangent with full C99 Annex F special table (<= 1 ULP).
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
    if (diff_e > 60.0f) return detail::math::finish<T>(ny ? -pio2 : pio2);
    if (diff_e < -60.0f) {
        if (!nx) {
            ufp64_fast ratio = detail::math::fast_div(ay, ax);
            return detail::math::finish<T>(ny ? -ratio : ratio);
        }
        return detail::math::finish<T>(ny ? -pi : pi);
    }

    ufp64_fast z = detail::math::atan_pos_fast(detail::math::fast_div(ay, ax));
    if (nx) z = detail::math::fast_sub(pi, z);
    return detail::math::finish<T>(ny ? -z : z);
#else
    return T{std::atan2(static_cast<double>(y), static_cast<double>(x))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_TRIG_CUH
