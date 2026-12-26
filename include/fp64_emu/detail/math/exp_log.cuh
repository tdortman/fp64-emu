#ifndef FP64_EMU_DETAIL_MATH_EXP_LOG_CUH
#define FP64_EMU_DETAIL_MATH_EXP_LOG_CUH

#include "kernels.cuh"

#include <cmath>

namespace fp64_emu {

// Natural logarithm using 65-entry Q62 table (zero divisions, <= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T log(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    return detail::math::finish<T>(
        detail::math::log_core_fast<detail::math::log_base::natural>(detail::math::to_fast(x))
    );
#else
    return T{std::log(static_cast<double>(x))};
#endif
}

// Base-2 logarithm (<= 1 ULP, bit-exact on powers of 2).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T log2(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    return detail::math::finish<T>(
        detail::math::log_core_fast<detail::math::log_base::base2>(detail::math::to_fast(x))
    );
#else
    return T{std::log2(static_cast<double>(x))};
#endif
}

// Base-10 logarithm (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T log10(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    return detail::math::finish<T>(
        detail::math::log_core_fast<detail::math::log_base::base10>(detail::math::to_fast(x))
    );
#else
    return T{std::log10(static_cast<double>(x))};
#endif
}

// log(1 + x) accurate near zero (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T log1p(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    T neg_one = T{-1.0};
    if (x == neg_one) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x < neg_one) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x) || iszero(x) || x.exp < -54.0f) return x;
    ufp64_fast xf = detail::math::to_fast(x);
    if (xf.exp < -6.0f) {
        int64_t p = detail::math::eval_horner_q62(
            detail::math::to_q62_unit(xf), detail::math::kLog1pTailQ62
        );
        return detail::math::finish<T>(
            detail::math::fast_fma(detail::math::fast_sqr(xf), detail::math::from_q62(p), xf)
        );
    }
    ufp64_fast arg = (xf.exp >= 60.0f) ? xf : detail::math::fast_add(ufp64_fast{1.0}, xf);
    return detail::math::finish<T>(
        detail::math::log_core_fast<detail::math::log_base::natural>(arg)
    );
#else
    return T{std::log1p(static_cast<double>(x))};
#endif
}

// Natural exponential via 64-entry Q61 table + degree-5 Q62 polynomial (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T exp(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (x > T{709.782712893384}) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x < T{-745.1332191019412}) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
    if (x.exp < -54.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    detail::math::exp_parts ep = detail::math::exp_core_q61(detail::math::to_fast(x), 0LL, 0);
    return detail::math::finish<T>(detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k)));
#else
    return T{std::exp(static_cast<double>(x))};
#endif
}

// Base-2 exponential (<= 1 ULP, bit-exact on integer exponents).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T exp2(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (x >= T{1024.0}) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x <= T{-1075.0}) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (x.exp < -54.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    ufp64_fast xf = detail::math::to_fast(x);
    int32_t n = __float2int_rn(static_cast<float>(xf) * 64.0f);
    auto d_q62 = static_cast<int64_t>(
        detail::math::to_q62_unsigned(xf) - (static_cast<uint64_t>(static_cast<int64_t>(n)) << 56)
    );
    int64_t r_q62 = detail::math::mul_q62(d_q62, detail::math::kLn2Q62);
    detail::math::exp_parts ep = detail::math::exp_eval_r_q62(r_q62, n);
    return detail::math::finish<T>(detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k)));
#else
    return T{std::exp2(static_cast<double>(x))};
#endif
}

// exp(x) - 1 accurate near zero (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T expm1(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    if (x > T{709.782712893384}) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x < T{-54.0}) return T{-1.0};
    if (x.exp < -54.0f) return x;
    ufp64_fast xf = detail::math::to_fast(x);
    if (xf.exp >= 5.0f && xf >= ufp64_fast{38.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(xf, 0LL, 0);
        return detail::math::finish<T>(
            detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k))
        );
    }
    return detail::math::finish<T>(detail::math::expm1_core_fast(xf));
#else
    return T{std::expm1(static_cast<double>(x))};
#endif
}

// Power x^y with C99 Annex F specials and ~95-bit division-free log2(x) * y (<= 1 ULP).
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
    detail::math::double_double_pair lp = detail::math::log2_dd_fast(detail::math::to_fast(abs(x)));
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
    return detail::math::finish<T>(neg_res ? -res : res);
#else
    return T{std::pow(static_cast<double>(x), static_cast<double>(y))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_EXP_LOG_CUH
