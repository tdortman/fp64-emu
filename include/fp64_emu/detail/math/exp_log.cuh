#ifndef FP64_EMU_DETAIL_MATH_EXP_LOG_CUH
#define FP64_EMU_DETAIL_MATH_EXP_LOG_CUH

#include <fp64_emu/detail/math/cr_mpf_exp_log.cuh>
#include <fp64_emu/detail/math/kernels.cuh>

#include <cmath>

namespace fp64_emu {

// Natural logarithm: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T log(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    if (x == T::from_raw(detail::unpacked::kOne, 0.0f)) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto dd =
            detail::math::log_dd_fast<detail::math::log_base::natural>(detail::math::to_fast(x));
        // log_dd_fast Q94 path has abs err <= 2^-88 for |ln(x)| >= 2^-5.45 (rel <= 2^-82.5);
        // ln_dd_near1 has rel err <= 2^-80. Both <= 2^-27 ULP (<< 1u<<14 = 2^-18 ULP).
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(dd.hi, dd.lo, 1u << 14, out))) {
            return out;
        }
        return T{detail::math::cr::log_exact_rne(static_cast<double>(x))};
    } else {
        ufp64_fast r =
            detail::math::log_core_fast<detail::math::log_base::natural>(detail::math::to_fast(x));
        return detail::math::finish<T>(r);
    }
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::log_exact_rne(static_cast<double>(x))};
    }
    return T{std::log(static_cast<double>(x))};
#endif
}

// Base-2 logarithm: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T log2(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    if (x == T::from_raw(detail::unpacked::kOne, 0.0f)) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto dd =
            detail::math::log_dd_fast<detail::math::log_base::base2>(detail::math::to_fast(x));
        // Same Q94 log_dd_fast / ln_dd_near1 bound as log(): rel err <= 2^-80 (<< 2^-18 ULP).
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(dd.hi, dd.lo, 1u << 14, out))) {
            return out;
        }
        return T{detail::math::cr::log2_exact_rne(static_cast<double>(x))};
    } else {
        ufp64_fast r =
            detail::math::log_core_fast<detail::math::log_base::base2>(detail::math::to_fast(x));
        return detail::math::finish<T>(r);
    }
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::log2_exact_rne(static_cast<double>(x))};
    }
    return T{std::log2(static_cast<double>(x))};
#endif
}

// Base-10 logarithm: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T log10(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    if (x == T::from_raw(detail::unpacked::kOne, 0.0f)) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto dd =
            detail::math::log_dd_fast<detail::math::log_base::base10>(detail::math::to_fast(x));
        // Same Q94 log_dd_fast / ln_dd_near1 bound as log(): rel err <= 2^-80 (<< 2^-18 ULP).
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(dd.hi, dd.lo, 1u << 14, out))) {
            return out;
        }
        return T{detail::math::cr::log10_exact_rne(static_cast<double>(x))};
    } else {
        ufp64_fast r =
            detail::math::log_core_fast<detail::math::log_base::base10>(detail::math::to_fast(x));
        return detail::math::finish<T>(r);
    }
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::log10_exact_rne(static_cast<double>(x))};
    }
    return T{std::log10(static_cast<double>(x))};
#endif
}

// log(1 + x): correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T log1p(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    T neg_one = T{-1.0};
    if (x == neg_one) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x < neg_one) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x) || iszero(x) || x.exp < -54.0f) return x;
    ufp64_fast xf = detail::math::to_fast(x);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast r_hi{};
        ufp64_fast r_lo{};
        if (xf.exp < -7.0f) {
            ufp64_fast x2_hi{};
            ufp64_fast x2_lo{};
            detail::math::exact_mul_pair(xf, xf, x2_hi, x2_lo);
            int64_t xq = detail::math::to_q62_unit(xf);
            int64_t acc = detail::math::kLog1pTailQ62[9];
            for (int i = 8; i >= 1; --i) {
                acc = detail::math::mul_q62(acc, xq) + detail::math::kLog1pTailQ62[i];
            }
            // Separate exact -x^2/2 so fast_mul only touches x^3/3 <= 2^-15.6 * |x|
            // (err <= 4 * 2^-71.6 = 2^-69.6 = 2^-16.6 ULP).
            ufp64_fast h_hi = detail::math::fast_ldexp(x2_hi, -1);
            ufp64_fast tail = detail::math::fast_fma(
                detail::math::fast_mul(x2_hi, xf),
                detail::math::from_q62(acc),
                -detail::math::fast_ldexp(x2_lo, -1)
            );
            ufp64_fast s_hi{};
            ufp64_fast s_e{};
            detail::math::two_sum_fast(xf, -h_hi, s_hi, s_e);
            detail::math::two_sum_fast(s_hi, detail::math::fast_add(s_e, tail), r_hi, r_lo);
        } else {
            ufp64_fast s_hi{};
            ufp64_fast s_lo{};
            if (xf.exp >= 60.0f) {
                s_hi = xf;
                s_lo = ufp64_fast{1.0};
            } else {
                detail::math::two_sum_fast(ufp64_fast{1.0}, xf, s_hi, s_lo);
            }
            auto dd = detail::math::log_dd_fast<detail::math::log_base::natural>(s_hi);
            r_hi = dd.hi;
            r_lo = iszero(s_lo) ? dd.lo
                                : detail::math::fast_add(dd.lo, detail::math::fast_div(s_lo, s_hi));
        }
        // Small branch <= 2^-16.6 ULP; large branch <= 2^-27 ULP (s_lo/s_hi <= 2^-60 so fast_div
        // err <= 2^-116). Margin 1u<<18 (2^-14 ULP) gives >6x headroom.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 18, out))) {
            return out;
        }
        return T{detail::math::cr::log1p_exact_rne(static_cast<double>(x))};
    } else {
        ufp64_fast r{};
        if (xf.exp < -6.0f) {
            int64_t p = detail::math::eval_horner_q62(
                detail::math::to_q62_unit(xf), detail::math::kLog1pTailQ62
            );
            r = detail::math::fast_fma(detail::math::fast_sqr(xf), detail::math::from_q62(p), xf);
        } else {
            ufp64_fast arg = (xf.exp >= 60.0f) ? xf : detail::math::fast_add(ufp64_fast{1.0}, xf);
            r = detail::math::log_core_fast<detail::math::log_base::natural>(arg);
        }
        return detail::math::finish<T>(r);
    }
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::log1p_exact_rne(static_cast<double>(x))};
    }
    return T{std::log1p(static_cast<double>(x))};
#endif
}

// Natural exponential: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T exp(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (x >= T{0x1.62e42fefa39f0p+9})
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x <= T{-0x1.74910d52d3052p+9}) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
    if (x.exp < -54.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto ep = detail::math::exp_core_q93(detail::math::to_fast(x), 0);
        T out{};
        // exp_core_q93: reduction <= 2^-78.9, Q76 poly <= 2^-73 => rel err <= 2^-72.5 (2^-19.5
        // ULP). Margin 1u<<14 (2^-18 ULP) gives ~2.8x headroom.
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_q93<T>(ep.hi_q61, ep.lo_q93, ep.k - 1, 1u << 14, out)
            )) {
            return out;
        }
        return T{detail::math::cr::exp_exact_rne(static_cast<double>(x))};
    } else {
        detail::math::exp_parts ep = detail::math::exp_core_q61(detail::math::to_fast(x), 0LL, 0);
        ufp64_fast r = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        return detail::math::finish<T>(r);
    }
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::exp_exact_rne(static_cast<double>(x))};
    }
    return T{std::exp(static_cast<double>(x))};
#endif
}

// Base-2 exponential: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T exp2(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (x >= T{1024.0}) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x <= T{-1075.0}) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (x.exp < -54.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    ufp64_fast xf = detail::math::to_fast(x);
    int32_t n = __float2int_rn(static_cast<float>(xf) * 64.0f);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        uint64_t x_hi = 0ULL;
        uint32_t x_lo = 0u;
        detail::math::to_q94_parts(xf, x_hi, x_lo);
        auto d_hi =
            static_cast<int64_t>(x_hi - (static_cast<uint64_t>(static_cast<int64_t>(n)) << 56));
        int64_t r_hi = 0LL, r_lo = 0LL;
        detail::math::mul_q62_q94(
            d_hi,
            static_cast<int64_t>(x_lo),
            detail::math::kLn2Q62,
            detail::math::kLn2Lo32,
            r_hi,
            r_lo
        );
        auto ep = detail::math::exp_eval_q93(r_hi, r_lo, n);
        // d = x - n/64 exact in Q94; r = d*ln2 has abs err <= 2^-90; exp_eval_q93 rel err <=
        // 2^-72.5 (2^-19.5 ULP). Margin 1u<<14 (2^-18 ULP) gives ~2.8x headroom.
        T out{};
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_q93<T>(ep.hi_q61, ep.lo_q93, ep.k - 1, 1u << 14, out)
            )) {
            return out;
        }
        return T{detail::math::cr::exp2_exact_rne(static_cast<double>(x))};
    } else {
        auto d_q62 = static_cast<int64_t>(
            detail::math::to_q62_unsigned(xf) -
            (static_cast<uint64_t>(static_cast<int64_t>(n)) << 56)
        );
        int64_t r_q62 = detail::math::mul_q62(d_q62, detail::math::kLn2Q62);
        detail::math::exp_parts ep = detail::math::exp_eval_r_q62(r_q62, n);
        ufp64_fast r = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        return detail::math::finish<T>(r);
    }
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::exp2_exact_rne(static_cast<double>(x))};
    }
    return T{std::exp2(static_cast<double>(x))};
#endif
}

// exp(x) - 1: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T expm1(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    if (x >= T{0x1.62e42fefa39f0p+9})
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x < T{-54.0}) return T{-1.0};
    if (x.exp < -54.0f) return x;
    ufp64_fast xf = detail::math::to_fast(x);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        T out{};
        if (xf.exp >= 5.0f && xf >= ufp64_fast{56.0}) {
            auto ep = detail::math::exp_core_q93(xf, 0);
            // x >= 56: 1/exp(x) < 2^-80.7, so exp(x) - 1 agrees with exp(x) to 80+ bits;
            // exp_core_q93 rel err <= 2^-72.5 (2^-19.5 ULP). Margin 1u<<14 (2^-18 ULP).
            if (FP64_EMU_LIKELY(
                    detail::math::try_finish_rne_q93<T>(
                        ep.hi_q61, ep.lo_q93, ep.k - 1, 1u << 14, out
                    )
                )) {
                return out;
            }
        } else if (xf.exp < -5.0f) {
            ufp64_fast x2_hi{};
            ufp64_fast x2_lo{};
            detail::math::exact_mul_pair(xf, xf, x2_hi, x2_lo);
            int64_t xq = detail::math::to_q62_unit(xf);
            int64_t acc = detail::math::kExpm1TailQ62[8];
            for (int i = 7; i >= 1; --i) {
                acc = detail::math::mul_q62(acc, xq) + detail::math::kExpm1TailQ62[i];
            }
            ufp64_fast h_hi = detail::math::fast_ldexp(x2_hi, -1);
            ufp64_fast tail = detail::math::fast_fma(
                detail::math::fast_mul(x2_hi, xf),
                detail::math::from_q62(acc),
                detail::math::fast_ldexp(x2_lo, -1)
            );
            ufp64_fast s_hi{};
            ufp64_fast s_e{};
            detail::math::two_sum_fast(xf, h_hi, s_hi, s_e);
            // |x| < 2^-5: x^3/6 <= 2^-12.6 * |x|, fast_mul/fma (2^-56) => rel err <= 4 * 2^-68.6
            // = 2^-66.6 (2^-13.6 ULP). Margin 1u<<19 (2^-13 ULP) covers all |x| < 2^-5.
            if (FP64_EMU_LIKELY(
                    detail::math::try_finish_rne_dd<T>(
                        s_hi, detail::math::fast_add(s_e, tail), 1u << 19, out
                    )
                )) {
                return out;
            }
        } else {
            auto ep = detail::math::exp_core_q93(xf, 0);
            auto e_dd = detail::math::q93_to_dd(ep.hi_q61, ep.lo_q93, static_cast<float>(ep.k));
            ufp64_fast s_hi{};
            ufp64_fast s_e{};
            detail::math::two_sum_fast(e_dd.hi, ufp64_fast{-1.0}, s_hi, s_e);
            // 2^-5 <= |x| < 56: exp_core_q93 rel err <= 2^-72.5, cancellation <= 2^5.05 =>
            // rel err <= 2^-67.45 (2^-14.45 ULP). Margin 1u<<18 (2^-14 ULP).
            if (FP64_EMU_LIKELY(
                    detail::math::try_finish_rne_dd<T>(
                        s_hi, detail::math::fast_add(s_e, e_dd.lo), 1u << 18, out
                    )
                )) {
                return out;
            }
        }
        return T{detail::math::cr::expm1_exact_rne(static_cast<double>(x))};
    } else {
        ufp64_fast r{};
        if (xf.exp >= 5.0f && xf >= ufp64_fast{44.0}) {
            detail::math::exp_parts ep = detail::math::exp_core_q61(xf, 0LL, 0);
            r = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        } else {
            r = detail::math::expm1_core_fast(xf);
        }
        return detail::math::finish<T>(r);
    }
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::expm1_exact_rne(static_cast<double>(x))};
    }
    return T{std::expm1(static_cast<double>(x))};
#endif
}

// Power x^y: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T pow(T x, T y) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    T one = T{1.0};
    T pzero = T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    T nzero = T::from_raw(-detail::unpacked::kOne, -detail::unpacked::kInf);
    T pinf = T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    T ninf = T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    T nan_v = T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);

    if (iszero(y)) return one;
    if (x == one && !signbit(x)) return one;
    if (isnan(x) || isnan(y)) return nan_v;

    if (iszero(x)) {
        int par = detail::math::int_parity(y);
        bool neg_res = signbit(x) && (par == 1);
        if (signbit(y)) return neg_res ? ninf : pinf;
        return neg_res ? nzero : pzero;
    }

    if (isinf(y)) {
        T ax = abs(x);
        if (ax == one) return one;
        if (ax < one) return signbit(y) ? pinf : pzero;
        return signbit(y) ? pzero : pinf;
    }

    if (isinf(x)) {
        int par = detail::math::int_parity(y);
        bool neg_res = signbit(x) && (par == 1);
        if (signbit(y)) return neg_res ? nzero : pzero;
        return neg_res ? ninf : pinf;
    }

    bool neg_res = false;
    if (signbit(x)) {
        int par = detail::math::int_parity(y);
        if (par == 0) return nan_v;
        neg_res = (par == 1);
    }

    if (y == one) return x;
    if (y == T{2.0}) return sqr(x);
    if (y == T{-1.0}) return div(one, x);
    if (y == T{0.5}) return sqrt(abs(x));

    ufp64_fast yf = detail::math::to_fast(y);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        auto lp =
            detail::math::log_dd_fast<detail::math::log_base::base2>(detail::math::to_fast(abs(x)));
        ufp64_fast p_hi{};
        ufp64_fast p_e{};
        detail::math::exact_mul_pair(yf, lp.hi, p_hi, p_e);
        ufp64_fast p_lo = detail::math::fast_fma(yf, lp.lo, p_e);
        if (p_hi > ufp64_fast{1025.0}) return neg_res ? ninf : pinf;
        if (p_hi < ufp64_fast{-1076.0}) return neg_res ? nzero : pzero;

        int32_t n = __float2int_rn(static_cast<float>(p_hi) * 64.0f);
        // Exact TwoSum avoids dropping the low bit of p_hi when p_hi is just below a power of 2.
        ufp64_fast d_hi_f{};
        ufp64_fast d_hi_err{};
        detail::math::two_sum_fast(
            p_hi, -detail::math::fast_ldexp(ufp64_fast{n}, -6), d_hi_f, d_hi_err
        );
        p_lo = detail::math::fast_add(p_lo, d_hi_err);
        uint64_t dh_u = 0ULL;
        uint32_t dl_u = 0u;
        uint64_t ph_u = 0ULL;
        uint32_t pl_u = 0u;
        detail::math::to_q94_parts(d_hi_f, dh_u, dl_u);
        detail::math::to_q94_parts(p_lo, ph_u, pl_u);
        int64_t d_lo = static_cast<int64_t>(dl_u) + static_cast<int64_t>(pl_u);
        int64_t d_hi = static_cast<int64_t>(dh_u) + static_cast<int64_t>(ph_u) + (d_lo >> 32);
        d_lo = static_cast<int64_t>(static_cast<uint32_t>(d_lo));
        int64_t r_hi = 0LL, r_lo = 0LL;
        detail::math::mul_q62_q94(
            d_hi, d_lo, detail::math::kLn2Q62, detail::math::kLn2Lo32, r_hi, r_lo
        );
        auto ep = detail::math::exp_eval_q93(r_hi, r_lo, n);
        // |p| <= 1076 < 2^10.1; log2 rel err <= 2^-80 (near1) or abs err <= 2^-88 with |log2| >=
        // 2^-4.9 (table) => |dp| <= 2^-69.9 => rel err(2^p) <= ln2*2^-69.9 + 2^-72.5 <= 2^-17 ULP.
        // Margin 1u<<17 (2^-15 ULP) gives 4x headroom.
        T out{};
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_q93<T>(ep.hi_q61, ep.lo_q93, ep.k - 1, 1u << 17, out)
            )) {
            return neg_res ? -out : out;
        }
        return T{detail::math::cr::pow_exact_rne(static_cast<double>(x), static_cast<double>(y))};
    } else {
        detail::math::double_double_pair lp =
            detail::math::log2_dd_fast(detail::math::to_fast(abs(x)));
        ufp64_fast l_hi = lp.hi;
        ufp64_fast l_lo = lp.lo;
        ufp64_fast p_hi;
        ufp64_fast p_e;
        detail::math::exact_mul_pair(yf, l_hi, p_hi, p_e);
        ufp64_fast p_lo = detail::math::fast_fma(yf, l_lo, p_e);
        if (p_hi > ufp64_fast{1025.0}) return neg_res ? ninf : pinf;
        if (p_hi < ufp64_fast{-1076.0}) return neg_res ? nzero : pzero;

        int32_t n = __float2int_rn(static_cast<float>(p_hi) * 64.0f);
        ufp64_fast d = detail::math::fast_add(
            detail::math::fast_sub(p_hi, detail::math::fast_ldexp(ufp64_fast{n}, -6)), p_lo
        );
        int64_t r_q62 = detail::math::mul_q62(detail::math::to_q62_unit(d), detail::math::kLn2Q62);
        detail::math::exp_parts ep = detail::math::exp_eval_r_q62(r_q62, n);
        ufp64_fast res = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        ufp64_fast out = neg_res ? -res : res;
        return detail::math::finish<T>(out);
    }
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::pow_exact_rne(static_cast<double>(x), static_cast<double>(y))};
    }
    return T{std::pow(static_cast<double>(x), static_cast<double>(y))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_EXP_LOG_CUH
