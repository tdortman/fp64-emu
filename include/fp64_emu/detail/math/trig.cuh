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
                detail::math::eval_sincos_q94(tr.r_hi, tr.r_lo, sr_hi, sr_lo, cr_hi, cr_lo);
                bool swap = (tr.q & 1u) != 0u;
                int64_t sf_hi = swap ? cr_hi : sr_hi;
                int64_t sf_lo = swap ? cr_lo : sr_lo;
                int64_t cf_hi = swap ? sr_hi : cr_hi;
                int64_t cf_lo = swap ? sr_lo : cr_lo;
                // |r| >= 2^-10: 65-entry eval_sincos_q94 max_abs <= 2^-75.66 (<= 1299 f32 units at
                // lz=3). AbsMargin=true with 1u<<12 (4096) scales by lz-3 with >3.1x headroom.
                s_ok = detail::math::try_finish_rne_q93<T, true>(sf_hi, sf_lo, -2, 1u << 12, s_out);
                c_ok = detail::math::try_finish_rne_q93<T, true>(cf_hi, cf_lo, -2, 1u << 12, c_out);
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
                                  : T{detail::math::cr::call_cold<detail::math::cr::sin_exact_rne>(
                                        static_cast<double>(x)
                                    )};
        c = FP64_EMU_LIKELY(c_ok) ? (neg_c ? -c_out : c_out)
                                  : T{detail::math::cr::call_cold<detail::math::cr::cos_exact_rne>(
                                        static_cast<double>(x)
                                    )};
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
                bool want_cos = (tr.q & 1u) != 0u;
                detail::math::eval_trig_q94(tr.r_hi, tr.r_lo, want_cos, hi, lo);
                // |r| >= 2^-10: 65-entry eval_trig_q94 max_abs <= 2^-75.66 (<= 1299 f32 units at
                // lz=3). AbsMargin=true with 1u<<12 (4096) scales by lz-3 with >3.1x headroom.
                ok = detail::math::try_finish_rne_q93<T, true>(hi, lo, -2, 1u << 12, out);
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
        return T{
            detail::math::cr::call_cold<detail::math::cr::sin_exact_rne>(static_cast<double>(x))
        };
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
                bool want_cos = (tr.q & 1u) == 0u;
                detail::math::eval_trig_q94(tr.r_hi, tr.r_lo, want_cos, hi, lo);
                // |r| >= 2^-10: 65-entry eval_trig_q94 max_abs <= 2^-75.66 (<= 1299 f32 units at
                // lz=3). AbsMargin=true with 1u<<12 (4096) scales by lz-3 with >3.1x headroom.
                ok = detail::math::try_finish_rne_q93<T, true>(hi, lo, -2, 1u << 12, out);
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
        return T{
            detail::math::cr::call_cold<detail::math::cr::cos_exact_rne>(static_cast<double>(x))
        };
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
            T out{};
            if (FP64_EMU_LIKELY(!tr.is_small)) {
                bool neg_res = false;
                auto q = detail::math::eval_tan_q94(tr.r_hi, tr.r_lo, (tr.q & 1u) != 0u, neg_res);
                // 33-entry tan(m*pi/128) + div_q94: abs err <= 2^-79.5 on num => rel err <= 2^-77
                // when |r| >= 0.245 (|tan| or |cot| in [1/4, 4], exp_bias in [-2, 1]), and
                // <= 2^-69.77 down to |r|=2^-10.
                uint32_t tan_margin =
                    (q.exp_bias >= -2 && q.exp_bias <= 1) ? (1u << 12) : (1u << 17);
                if (FP64_EMU_LIKELY(
                        detail::math::try_finish_rne_q93<T>(q.hi, q.lo, q.exp_bias, tan_margin, out)
                    )) {
                    return (neg_res ^ tr.neg_x) ? -out : out;
                }
            } else {
                auto sr_dd = detail::math::eval_sin_small_dd(tr.r_small, tr.y_small);
                auto cr_dd = detail::math::eval_cos_small_dd(tr.r_small, tr.y_small);
                auto q_dd = ((tr.q & 1u) == 0u)
                                ? detail::math::dd_div(sr_dd.hi, sr_dd.lo, cr_dd.hi, cr_dd.lo)
                                : detail::math::dd_div(-cr_dd.hi, -cr_dd.lo, sr_dd.hi, sr_dd.lo);
                if (FP64_EMU_LIKELY(
                        detail::math::try_finish_rne_dd<T>(q_dd.hi, q_dd.lo, 1u << 16, out)
                    )) {
                    return tr.neg_x ? -out : out;
                }
            }
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::tan_exact_rne>(static_cast<double>(x))
        };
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
        ufp64_fast ax = detail::math::to_fast(abs(x));
        T out{};
        if (ax.exp >= 85.0f) {
            if (FP64_EMU_LIKELY(
                    detail::math::try_finish_rne_q93<T>(
                        detail::math::kAtanAnchorQ62[3],
                        detail::math::kAtanAnchorLo32[3],
                        -2,
                        1u << 11,
                        out
                    )
                )) {
                return signbit(x) ? -out : out;
            }
        } else {
            const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
            bool recip = (ax > one);
            bool is_small = false;
            ufp64_fast lo = recip ? one : ax;
            ufp64_fast hi = recip ? ax : one;
            auto z = detail::math::atan_ratio_q94(lo, hi, is_small);
            uint32_t margin = is_small ? (1u << 15) : (1u << 13);
            if (recip) {
                int64_t zh = 0LL, zl = 0LL;
                detail::math::q93_to_q94(z, zh, zl);
                int64_t d_lo = static_cast<int64_t>(detail::math::kAtanAnchorLo32[3]) - zl;
                z.hi = detail::math::kAtanAnchorQ62[3] - zh + (d_lo >> 32);
                z.lo = static_cast<int64_t>(static_cast<uint32_t>(d_lo));
                z.exp_bias = -2;
            }
            // 65-anchor atan_ratio_q94: rel err <= 2^-75.96 (j>=1) / <= 2^-71 (j==0).
            if (FP64_EMU_LIKELY(
                    detail::math::try_finish_rne_q93<T>(z.hi, z.lo, z.exp_bias, margin, out)
                )) {
                return signbit(x) ? -out : out;
            }
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::atan_exact_rne>(static_cast<double>(x))
        };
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
                auto ratio = detail::math::div_q94(ay.m, 0LL, ax.m, 0LL);
                ratio.exp_bias += static_cast<int32_t>(ay.exp) - static_cast<int32_t>(ax.exp);
                // |q| < 2^-59: |atan(q) - q| < 2^-119*q and div_q94 rel err <= 2^-90.
                T out{};
                if (FP64_EMU_LIKELY(
                        detail::math::try_finish_rne_q93<T>(
                            ratio.hi, ratio.lo, ratio.exp_bias, 1u << 12, out
                        )
                    )) {
                    return ny ? -out : out;
                }
                return T{detail::math::cr::call_cold2<detail::math::cr::atan2_exact_rne>(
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
        // Single-division 65-anchor atan(min(|y|,|x|) / max(|y|,|x|)) in Q62+Q94.
        bool swap_xy = (ay > ax);
        bool is_small = false;
        ufp64_fast lo_arg = swap_xy ? ax : ay;
        ufp64_fast hi_arg = swap_xy ? ay : ax;
        auto z = detail::math::atan_ratio_q94(lo_arg, hi_arg, is_small);
        uint32_t margin = is_small ? (1u << 15) : (1u << 13);
        if (swap_xy || nx) {
            // Convert z to Q61+Q93 (exp_bias = -1) so pi/2 + z <= 3*pi/4 and pi - z <= pi fit
            // signed int64 without overflow.
            int64_t zh = 0LL, zl = 0LL;
            detail::math::q93_to_q94({z.hi, z.lo, z.exp_bias - 1}, zh, zl);
            if (swap_xy) {
                int64_t pio2_hi = detail::math::kAtanAnchorQ62[3] >> 1;
                int64_t pio2_lo = static_cast<int64_t>(detail::math::kAtanAnchorLo32[3]) >> 1;
                int64_t lo = nx ? (pio2_lo + zl) : (pio2_lo - zl);
                z.hi = (nx ? (pio2_hi + zh) : (pio2_hi - zh)) + (lo >> 32);
                z.lo = static_cast<int64_t>(static_cast<uint32_t>(lo));
                z.exp_bias = -1;
            } else {
                int64_t lo = static_cast<int64_t>(detail::math::kAtanAnchorLo32[3]) - zl;
                z.hi = detail::math::kAtanAnchorQ62[3] - zh + (lo >> 32);
                z.lo = static_cast<int64_t>(static_cast<uint32_t>(lo));
                z.exp_bias = -1;
            }
        }
        T out{};
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_q93<T>(z.hi, z.lo, z.exp_bias, margin, out)
            )) {
            return ny ? -out : out;
        }
        return T{detail::math::cr::call_cold2<detail::math::cr::atan2_exact_rne>(
            static_cast<double>(y), static_cast<double>(x)
        )};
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
