#ifndef FP64_EMU_DETAIL_UFP64_CMP_CUH
#define FP64_EMU_DETAIL_UFP64_CMP_CUH

#include <cstdint>

#include "../config.cuh"
#include "../ptx.cuh"
#include "types.cuh"

// Direct-(m, exp) predicates, comparisons, sign helpers, and host+device relational operators for
// basic_ufp64<Mode>. Every helper avoids packing back to double and emits zero FP64 instructions.

namespace fp64_emu::detail::unpacked {

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD bool isnan(U a) noexcept {
    return a.exp != a.exp;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD bool iszero(U a) noexcept {
    return a.exp == -kInf;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD bool isinf(U a) noexcept {
    return a.exp == kInf;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD bool isfinite(U a) noexcept {
    return a.exp < kInf;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD bool signbit(U a) noexcept {
    return a.m < 0LL;
}

// Normalise a nonzero finite magnitude so its MSB sits at bit 62 without dropping any LSB,
// making |m| = 2^61 (and slight ufp64_fast drift) compare strictly by (exp_norm, mag_norm).
template <typename U>
FP64_EMU_HD void norm_for_cmp(U a, bool& neg, uint64_t& mag_norm, float& exp_norm) noexcept {
    neg = a.m < 0LL;
    uint64_t mag = neg ? (0ULL - static_cast<uint64_t>(a.m)) : static_cast<uint64_t>(a.m);
    if (mag == 0ULL) {
        mag_norm = 0ULL;
        exp_norm = -kInf;
        return;
    }
    int lz = ptx::clz64(mag);
    mag_norm = mag << (lz - 1);
    exp_norm = a.exp + static_cast<float>(1 - lz);
}

// Total-order comparison helper on finite nonzero values (returns -1, 0, +1).
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD int cmp_finite_nonzero(U a, U b) noexcept {
    bool na = false;
    bool nb = false;
    uint64_t ma = 0ULL;
    uint64_t mb = 0ULL;
    float ea = 0.0f;
    float eb = 0.0f;
    norm_for_cmp(a, na, ma, ea);
    norm_for_cmp(b, nb, mb, eb);
    if (ma == 0ULL && mb == 0ULL) return 0;
    if (ma == 0ULL) return nb ? 1 : -1;
    if (mb == 0ULL) return na ? -1 : 1;
    if (na != nb) return na ? -1 : 1;
    int mag_cmp = 0;
    if (ea < eb || (ea == eb && ma < mb)) {
        mag_cmp = -1;
    } else if (ea > eb || ma > mb) {
        mag_cmp = 1;
    }
    return na ? -mag_cmp : mag_cmp;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD int cmp_ordered(U a, U b) noexcept {
    bool za = iszero(a);
    bool zb = iszero(b);
    if (za && zb) return 0;
    bool ia = isinf(a);
    bool ib = isinf(b);
    if (ia || ib) {
        if (ia && ib) {
            bool na = a.m < 0LL;
            bool nb = b.m < 0LL;
            return (na == nb) ? 0 : (na ? -1 : 1);
        }
        if (ia) return (a.m < 0LL) ? -1 : 1;
        return (b.m < 0LL) ? 1 : -1;
    }
    if (za) return (b.m < 0LL) ? 1 : -1;
    if (zb) return (a.m < 0LL) ? -1 : 1;
    return cmp_finite_nonzero(a, b);
}

// Branch-free monotone magnitude key for exact ufp64/ufp64_pure (|m| in [2^60, 2^61], low 8 bits
// zero, exp in [-1074, 1023] U {-Inf, +Inf}). Collapses |m| = 2^61 onto (exp + 1, 2^60) and maps
// +-0 -> 0, +Inf -> 2099 * 2^52 without FLO/I2F/branches or FP64 instructions.
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD uint64_t exact_mag_key(U a) noexcept {
    uint64_t mag = (a.m < 0LL) ? (0ULL - static_cast<uint64_t>(a.m)) : static_cast<uint64_t>(a.m);
#if FP64_EMU_IS_DEVICE_CODE
    int32_t e_raw = __float2int_rn(a.exp);
    uint64_t u_fin =
        (static_cast<uint64_t>(static_cast<uint32_t>(e_raw + 1074)) << 52) + (mag >> 8);
    uint64_t u = (a.exp == kInf) ? (2099ULL << 52) : u_fin;
    return (a.exp == -kInf) ? 0ULL : u;
#else
    if (a.exp == -kInf) return 0ULL;
    if (a.exp == kInf) return 2099ULL << 52;
    auto e_raw = static_cast<int32_t>(a.exp);
    return (static_cast<uint64_t>(static_cast<uint32_t>(e_raw + 1074)) << 52) + (mag >> 8);
#endif
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD bool eq(U a, U b) noexcept {
    if (isnan(a) || isnan(b)) return false;
    if constexpr (is_exact_v<U>) {
        uint64_t ua = exact_mag_key(a);
        uint64_t ub = exact_mag_key(b);
        bool na = (a.m < 0LL) && (ua != 0ULL);
        bool nb = (b.m < 0LL) && (ub != 0ULL);
        return (na == nb) && (ua == ub);
    } else {
        return cmp_ordered(a, b) == 0;
    }
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD bool lt(U a, U b) noexcept {
    if (isnan(a) || isnan(b)) return false;
    if constexpr (is_exact_v<U>) {
        uint64_t ua = exact_mag_key(a);
        uint64_t ub = exact_mag_key(b);
        bool na = (a.m < 0LL) && (ua != 0ULL);
        bool nb = (b.m < 0LL) && (ub != 0ULL);
        return (na != nb) ? na : (na ? (ua > ub) : (ua < ub));
    } else {
        return cmp_ordered(a, b) < 0;
    }
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD bool le(U a, U b) noexcept {
    if (isnan(a) || isnan(b)) return false;
    if constexpr (is_exact_v<U>) {
        uint64_t ua = exact_mag_key(a);
        uint64_t ub = exact_mag_key(b);
        bool na = (a.m < 0LL) && (ua != 0ULL);
        bool nb = (b.m < 0LL) && (ub != 0ULL);
        return (na != nb) ? na : (na ? (ua >= ub) : (ua <= ub));
    } else {
        return cmp_ordered(a, b) <= 0;
    }
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD U fmin(U a, U b) noexcept {
    if (isnan(a)) return b;
    if (isnan(b)) return a;
    if (iszero(a) && iszero(b)) return (a.m < 0LL) ? a : b;
    return lt(a, b) ? a : b;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD U fmax(U a, U b) noexcept {
    if (isnan(a)) return b;
    if (isnan(b)) return a;
    if (iszero(a) && iszero(b)) return (a.m >= 0LL) ? a : b;
    return lt(b, a) ? a : b;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HD int sign(U a) noexcept {
    if (isnan(a) || iszero(a)) return 0;
    if (isinf(a)) return (a.m < 0LL) ? INT32_MIN : INT32_MAX;
    return (a.m < 0LL) ? -1 : 1;
}

}  // namespace fp64_emu::detail::unpacked

namespace fp64_emu {

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool isnan(T a) noexcept {
    return detail::unpacked::isnan(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool iszero(T a) noexcept {
    return detail::unpacked::iszero(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool isinf(T a) noexcept {
    return detail::unpacked::isinf(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool isfinite(T a) noexcept {
    return detail::unpacked::isfinite(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool signbit(T a) noexcept {
    return detail::unpacked::signbit(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD int sign(T a) noexcept {
    return detail::unpacked::sign(a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T abs(T a) noexcept {
    return T::from_raw(a.m < 0LL ? -a.m : a.m, a.exp);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T fabs(T a) noexcept {
    return T::from_raw(a.m < 0LL ? -a.m : a.m, a.exp);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T copysign(T mag, T sgn) noexcept {
    int64_t m = mag.m < 0LL ? -mag.m : mag.m;
    return T::from_raw(sgn.m < 0LL ? -m : m, mag.exp);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T fmin(T a, T b) noexcept {
    return detail::unpacked::fmin(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T fmax(T a, T b) noexcept {
    return detail::unpacked::fmax(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T operator+(T a) noexcept {
    return a;
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T operator-(T a) noexcept {
    return T::from_raw(-a.m, a.exp);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator==(T a, T b) noexcept {
    return detail::unpacked::eq(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator<(T a, T b) noexcept {
    return detail::unpacked::lt(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator<=(T a, T b) noexcept {
    return detail::unpacked::le(a, b);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator>(T a, T b) noexcept {
    return detail::unpacked::lt(b, a);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator>=(T a, T b) noexcept {
    return detail::unpacked::le(b, a);
}

// Mixed-scalar comparisons; C++20 rewrites != and reversed == from operator==(U, S).
template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator==(U a, S b) noexcept {
    return detail::unpacked::eq(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator<(U a, S b) noexcept {
    return detail::unpacked::lt(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator<(S a, U b) noexcept {
    return detail::unpacked::lt(U{a}, b);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator<=(U a, S b) noexcept {
    return detail::unpacked::le(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator<=(S a, U b) noexcept {
    return detail::unpacked::le(U{a}, b);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator>(U a, S b) noexcept {
    return detail::unpacked::lt(U{b}, a);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator>(S a, U b) noexcept {
    return detail::unpacked::lt(b, U{a});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator>=(U a, S b) noexcept {
    return detail::unpacked::le(U{b}, a);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HD bool operator>=(S a, U b) noexcept {
    return detail::unpacked::le(b, U{a});
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_CMP_CUH
