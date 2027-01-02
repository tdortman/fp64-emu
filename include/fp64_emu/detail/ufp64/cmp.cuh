#ifndef FP64_EMU_DETAIL_UFP64_CMP_CUH
#define FP64_EMU_DETAIL_UFP64_CMP_CUH

#include <cmath>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

// Direct-(m, exp) predicates, comparisons, sign helpers, and host+device relational operators for
// basic_ufp64<Mode>. Every helper avoids packing back to double and emits zero FP64 instructions.

namespace fp64_emu::detail::unpacked {

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool isnan(U a) noexcept {
    return a.exp != a.exp;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool iszero(U a) noexcept {
    return a.exp == -kInf;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool isinf(U a) noexcept {
    return a.exp == kInf;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool isfinite(U a) noexcept {
    return a.exp < kInf;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool signbit(U a) noexcept {
    return a.m < 0LL;
}

// Normalise a nonzero finite magnitude so its MSB sits at bit 62 without dropping any LSB,
// making |m| = 2^61 (and slight ufp64_fast drift) compare strictly by (exp_norm, mag_norm).
template <typename U>
FP64_EMU_HOST_DEVICE void
norm_for_cmp(U a, bool& neg, uint64_t& mag_norm, float& exp_norm) noexcept {
    neg = a.m < 0LL;
    uint64_t magnitude = neg ? (0ULL - static_cast<uint64_t>(a.m)) : static_cast<uint64_t>(a.m);
    if (magnitude == 0ULL) {
        mag_norm = 0ULL;
        exp_norm = -kInf;
        return;
    }
    int leading_zeros = ptx::clz64(magnitude);
    mag_norm = magnitude << (leading_zeros - 1);
    exp_norm = a.exp + static_cast<float>(1 - leading_zeros);
}

// Total-order comparison helper on finite nonzero values (returns -1, 0, +1).
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int cmp_finite_nonzero(U a, U b) noexcept {
    bool a_is_neg = false;
    bool b_is_neg = false;
    uint64_t ma = 0ULL;
    uint64_t mb = 0ULL;
    float ea = 0.0f;
    float eb = 0.0f;
    norm_for_cmp(a, a_is_neg, ma, ea);
    norm_for_cmp(b, b_is_neg, mb, eb);
    if (ma == 0ULL && mb == 0ULL) return 0;
    if (ma == 0ULL) return b_is_neg ? 1 : -1;
    if (mb == 0ULL) return a_is_neg ? -1 : 1;
    if (a_is_neg != b_is_neg) return a_is_neg ? -1 : 1;
    int mag_cmp = 0;
    if (ea < eb || (ea == eb && ma < mb)) {
        mag_cmp = -1;
    } else if (ea > eb || ma > mb) {
        mag_cmp = 1;
    }
    return a_is_neg ? -mag_cmp : mag_cmp;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int cmp_ordered(U a, U b) noexcept {
    bool a_is_zero = iszero(a);
    bool b_is_zero = iszero(b);
    if (a_is_zero && b_is_zero) return 0;
    bool a_is_inf = isinf(a);
    bool b_is_inf = isinf(b);
    if (a_is_inf || b_is_inf) {
        if (a_is_inf && b_is_inf) {
            bool a_is_neg = a.m < 0LL;
            bool b_is_neg = b.m < 0LL;
            return (a_is_neg == b_is_neg) ? 0 : (a_is_neg ? -1 : 1);
        }
        if (a_is_inf) return (a.m < 0LL) ? -1 : 1;
        return (b.m < 0LL) ? 1 : -1;
    }
    if (a_is_zero) return (b.m < 0LL) ? 1 : -1;
    if (b_is_zero) return (a.m < 0LL) ? -1 : 1;
    return cmp_finite_nonzero(a, b);
}

// Branch-free canonical signed exponent + mantissa key for exact ufp64/ufp64_pure (|m| in
// [2^60, 2^61], exp in [-1074, 1023] U {-Inf, +Inf}). Collapses |m| == 2^61 onto (exp + 1, +-2^60),
// maps +-0 -> signed_exp = +-0.0f, finite -> +- (exp + 2048.0f), +-Inf -> +-Inf, NaN -> NaN without
// F2I, 64-bit abs/shifts, or branches.
struct exact_ord_key {
    float signed_exp;
    int64_t m;
};

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE exact_ord_key make_exact_ord_key(U a) noexcept {
    uint32_t hi = ptx::high_u32(a.m);
    uint32_t lo = ptx::low_u32(a.m);
    bool carry = (((hi & 0x1FFFFFFFu) | lo) == 0u);
    int64_t canonical_mantissa =
        carry ? ptx::pack_i64_lo_hi(lo, static_cast<uint32_t>(static_cast<int32_t>(hi) >> 1)) : a.m;
#if FP64_EMU_IS_DEVICE_CODE
    float canonical_exp = carry ? __fadd_rn(a.exp, 1.0f) : a.exp;
    float biased_positive_exp = ptx::max_exp(__fadd_rn(canonical_exp, 2048.0f), 0.0f);
#else
    float canonical_exp = carry ? (a.exp + 1.0f) : a.exp;
    float biased_positive_exp = (canonical_exp == -kInf) ? 0.0f : (canonical_exp + 2048.0f);
#endif
    float signed_exp = (static_cast<int32_t>(hi) < 0) ? -biased_positive_exp : biased_positive_exp;
    return {signed_exp, canonical_mantissa};
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool eq(U a, U b) noexcept {
    if constexpr (is_exact_v<U>) {
        exact_ord_key ka = make_exact_ord_key(a);
        exact_ord_key kb = make_exact_ord_key(b);
        return (ka.signed_exp == kb.signed_exp) & ((ka.signed_exp == 0.0f) | (ka.m == kb.m));
    } else {
        if (isnan(a) || isnan(b)) return false;
        return cmp_ordered(a, b) == 0;
    }
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool lt(U a, U b) noexcept {
    if constexpr (is_exact_v<U>) {
        exact_ord_key ka = make_exact_ord_key(a);
        exact_ord_key kb = make_exact_ord_key(b);
        return (ka.signed_exp < kb.signed_exp) |
               ((ka.signed_exp == kb.signed_exp) & (ka.signed_exp != 0.0f) & (ka.m < kb.m));
    } else {
        if (isnan(a) || isnan(b)) return false;
        return cmp_ordered(a, b) < 0;
    }
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool le(U a, U b) noexcept {
    if constexpr (is_exact_v<U>) {
        exact_ord_key ka = make_exact_ord_key(a);
        exact_ord_key kb = make_exact_ord_key(b);
        return (ka.signed_exp < kb.signed_exp) |
               ((ka.signed_exp == kb.signed_exp) & ((ka.signed_exp == 0.0f) | (ka.m <= kb.m)));
    } else {
        if (isnan(a) || isnan(b)) return false;
        return cmp_ordered(a, b) <= 0;
    }
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U fmin(U a, U b) noexcept {
    if (isnan(a)) return b;
    if (isnan(b)) return a;
    if (iszero(a) && iszero(b)) return (a.m < 0LL) ? a : b;
    return lt(a, b) ? a : b;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U fmax(U a, U b) noexcept {
    if (isnan(a)) return b;
    if (isnan(b)) return a;
    if (iszero(a) && iszero(b)) return (a.m >= 0LL) ? a : b;
    return lt(b, a) ? a : b;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int sign(U a) noexcept {
    if (isnan(a) || iszero(a)) return 0;
    if (isinf(a)) return (a.m < 0LL) ? INT32_MIN : INT32_MAX;
    return (a.m < 0LL) ? -1 : 1;
}

}  // namespace fp64_emu::detail::unpacked

namespace fp64_emu {

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool isnan(T a) noexcept {
    return detail::unpacked::isnan(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool iszero(T a) noexcept {
    return detail::unpacked::iszero(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool isinf(T a) noexcept {
    return detail::unpacked::isinf(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool isfinite(T a) noexcept {
    return detail::unpacked::isfinite(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool isnormal(T a) noexcept {
    if (isnan(a) || isinf(a) || iszero(a)) return false;
    auto mag = static_cast<uint64_t>(a.m < 0LL ? -a.m : a.m);
    float ce = (mag == (1ULL << 61)) ? (a.exp + 1.0f) : a.exp;
    return ce >= -1022.0f;
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int fpclassify(T a) noexcept {
    if (isnan(a)) return FP_NAN;
    if (isinf(a)) return FP_INFINITE;
    if (iszero(a)) return FP_ZERO;
    return isnormal(a) ? FP_NORMAL : FP_SUBNORMAL;
}

template <ufp64_like T = ufp64>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T nan(const char* = "") noexcept {
    return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool signbit(T a) noexcept {
    return detail::unpacked::signbit(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int sign(T a) noexcept {
    return detail::unpacked::sign(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T abs(T a) noexcept {
    return T::from_raw(a.m < 0LL ? -a.m : a.m, a.exp);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T fabs(T a) noexcept {
    return T::from_raw(a.m < 0LL ? -a.m : a.m, a.exp);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T copysign(T magnitude, T sgn) noexcept {
    int64_t m = magnitude.m < 0LL ? -magnitude.m : magnitude.m;
    return T::from_raw(sgn.m < 0LL ? -m : m, magnitude.exp);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T fmin(T a, T b) noexcept {
    return detail::unpacked::fmin(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T fmax(T a, T b) noexcept {
    return detail::unpacked::fmax(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T operator+(T a) noexcept {
    return a;
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T operator-(T a) noexcept {
    return T::from_raw(-a.m, a.exp);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator==(T a, T b) noexcept {
    return detail::unpacked::eq(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator<(T a, T b) noexcept {
    return detail::unpacked::lt(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator<=(T a, T b) noexcept {
    return detail::unpacked::le(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator>(T a, T b) noexcept {
    return detail::unpacked::lt(b, a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator>=(T a, T b) noexcept {
    return detail::unpacked::le(b, a);
}

// Mixed-scalar comparisons; C++20 rewrites != and reversed == from operator==(U, S).
template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator==(U a, S b) noexcept {
    return detail::unpacked::eq(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator<(U a, S b) noexcept {
    return detail::unpacked::lt(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator<(S a, U b) noexcept {
    return detail::unpacked::lt(U{a}, b);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator<=(U a, S b) noexcept {
    return detail::unpacked::le(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator<=(S a, U b) noexcept {
    return detail::unpacked::le(U{a}, b);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator>(U a, S b) noexcept {
    return detail::unpacked::lt(U{b}, a);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator>(S a, U b) noexcept {
    return detail::unpacked::lt(b, U{a});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator>=(U a, S b) noexcept {
    return detail::unpacked::le(U{b}, a);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool operator>=(S a, U b) noexcept {
    return detail::unpacked::le(b, U{a});
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_CMP_CUH
