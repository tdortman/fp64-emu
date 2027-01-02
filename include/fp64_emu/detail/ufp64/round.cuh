#ifndef FP64_EMU_DETAIL_UFP64_ROUND_CUH
#define FP64_EMU_DETAIL_UFP64_ROUND_CUH

#include <bit>
#include <climits>
#include <cmath>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/cmp.cuh>
#include <fp64_emu/detail/ufp64/cvt.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

// Direct-(m, exp) IEEE-754 rounding, decomposition, scaling, remainder, and step utilities for
// basic_ufp64<Mode>. Emits zero FP64 instructions on device and matches IEEE-754 binary64
// bit-for-bit on exact modes.

namespace fp64_emu::detail::unpacked {

enum class round_dir {
    trunc,
    floor,
    ceil,
    round_away,
    rint_even,
};

template <ufp64_like T>
FP64_EMU_HOST_DEVICE void normalize_60(T x, bool& neg, uint64_t& mag, int32_t& e) noexcept {
    neg = x.m < 0LL;
    mag = neg ? (0ULL - static_cast<uint64_t>(x.m)) : static_cast<uint64_t>(x.m);
    e = static_cast<int32_t>(x.exp);
    if constexpr (is_exact_v<T>) {
        if (mag == (1ULL << 61)) {
            mag >>= 1;
            ++e;
        }
    } else {
        if (mag == 0ULL) return;
        int lz = ptx::clz64(mag);
        if (lz < 3) {
            mag >>= (3 - lz);
            e += (3 - lz);
        } else if (lz > 3) {
            mag <<= (lz - 3);
            e -= (lz - 3);
        }
    }
}

template <round_dir Dir, ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T round_int(T x) noexcept {
    if (isnan(x) || isinf(x) || iszero(x)) return x;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    normalize_60(x, neg, mag, e);
    if (mag == 0ULL) return T::from_raw(neg ? -kOne : kOne, -kInf);

    constexpr int32_t kIntExp = is_exact_v<T> ? 52 : 60;
    if (e >= kIntExp) return x;
    if (e < 0) {
        if constexpr (Dir == round_dir::trunc) {
            return T::from_raw(neg ? -kOne : kOne, -kInf);
        } else if constexpr (Dir == round_dir::floor) {
            return neg ? T::from_raw(-kOne, 0.0f) : T::from_raw(kOne, -kInf);
        } else if constexpr (Dir == round_dir::ceil) {
            return neg ? T::from_raw(-kOne, -kInf) : T::from_raw(kOne, 0.0f);
        } else if constexpr (Dir == round_dir::round_away) {
            if (e == -1) return T::from_raw(neg ? -kOne : kOne, 0.0f);
            return T::from_raw(neg ? -kOne : kOne, -kInf);
        } else {
            // rint_even: tie at 0.5 (e == -1, mag == 2^60) rounds to even (0.0).
            if (e == -1 && mag > (1ULL << 60)) return T::from_raw(neg ? -kOne : kOne, 0.0f);
            return T::from_raw(neg ? -kOne : kOne, -kInf);
        }
    }

    int frac_bits = 60 - e;
    uint64_t unit = 1ULL << frac_bits;
    uint64_t frac = mag & (unit - 1ULL);
    uint64_t int_mag = mag & ~(unit - 1ULL);
    if constexpr (Dir == round_dir::floor) {
        if (neg && frac != 0ULL) int_mag += unit;
    } else if constexpr (Dir == round_dir::ceil) {
        if (!neg && frac != 0ULL) int_mag += unit;
    } else if constexpr (Dir == round_dir::round_away) {
        uint64_t half = unit >> 1;
        if (frac >= half) int_mag += unit;
    } else if constexpr (Dir == round_dir::rint_even) {
        uint64_t half = unit >> 1;
        if (frac > half || (frac == half && (int_mag & unit) != 0ULL)) int_mag += unit;
    }
    if (int_mag == (1ULL << 61)) {
        int_mag >>= 1;
        ++e;
    }
    return T::from_raw(
        neg ? -static_cast<int64_t>(int_mag) : static_cast<int64_t>(int_mag), static_cast<float>(e)
    );
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint64_t double_to_u64(double d) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return static_cast<uint64_t>(__double_as_longlong(d));
#else
    return std::bit_cast<uint64_t>(d);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double u64_to_double(uint64_t b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __longlong_as_double(static_cast<long long>(b));
#else
    return std::bit_cast<double>(b);
#endif
}

// Shared exact binary long-division remainder engine for fmod, remainder, and remquo.
template <bool Nearest, ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T rem_core(T x, T y, int* quo_out) noexcept {
    if (quo_out != nullptr) *quo_out = 0;
    if (isnan(x) || isnan(y) || isinf(x) || iszero(y)) {
        return T::from_raw(kOne, kNaN);
    }
    if (iszero(x) || isinf(y)) return x;

    bool nx = false;
    bool ny = false;
    uint64_t mag_x = 0ULL;
    uint64_t mag_y = 0ULL;
    int32_t ex = 0;
    int32_t ey = 0;
    normalize_60(x, nx, mag_x, ex);
    normalize_60(y, ny, mag_y, ey);
    const bool q_neg = (nx != ny);

    // Exact 53-bit significands (exact modes have low 8 bits zero; fast mode truncates to 61b).
    uint64_t mx = mag_x >> 8;
    uint64_t my = mag_y >> 8;
    if (ex < ey) {
        if constexpr (!Nearest) {
            return x;
        } else {
            if (ex < ey - 1 || mx <= my) return x;
            // ey - 1 == ex and |x| > |y|/2: quotient = 1, remainder = -(y - x).
            uint64_t rem = (my << 1) - mx;
            if (quo_out != nullptr) *quo_out = q_neg ? -1 : 1;
            int shift = ptx::clz64(rem) - 3;
            uint64_t m_out = rem << shift;
            int32_t e_out = (ey - 1) + 8 - shift;
            return T::from_raw(
                nx ? static_cast<int64_t>(m_out) : -static_cast<int64_t>(m_out),
                static_cast<float>(e_out)
            );
        }
    }

    uint64_t rem = mx;
    uint64_t q_low = 0ULL;
    int32_t e = ex;
    while (e > ey && rem != 0ULL) {
        if (rem >= my) {
            rem -= my;
            if constexpr (Nearest) {
                int32_t bit = e - ey;
                if (bit < 31) q_low |= (1ULL << bit);
            }
        }
        if (rem == 0ULL) break;
        int lz = ptx::clz64(rem) - 11;
        if (lz < 1) lz = 1;
        int32_t diff = e - ey;
        int step = (diff < lz) ? static_cast<int>(diff) : lz;
        rem <<= step;
        e -= step;
    }
    if (e == ey && rem >= my) {
        rem -= my;
        if constexpr (Nearest) q_low |= 1ULL;
    }

    bool res_neg = nx;
    if constexpr (Nearest) {
        uint64_t twice = rem << 1;
        if (twice > my || (twice == my && (q_low & 1ULL) != 0ULL)) {
            rem = my - rem;
            ++q_low;
            res_neg = !res_neg;
        }
        if (quo_out != nullptr) {
            int q_int = static_cast<int>(q_low & 7ULL);
            *quo_out = q_neg ? -q_int : q_int;
        }
    }

    if (rem == 0ULL) {
        return T::from_raw(res_neg ? -kOne : kOne, -kInf);
    }
    int shift = ptx::clz64(rem) - 3;
    uint64_t m_out = rem << shift;
    int32_t e_out = ey + 8 - shift;
    return T::from_raw(
        res_neg ? -static_cast<int64_t>(m_out) : static_cast<int64_t>(m_out),
        static_cast<float>(e_out)
    );
}

}  // namespace fp64_emu::detail::unpacked

namespace fp64_emu {

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T ldexp(T x, int n) noexcept {
    if (n == 0 || isnan(x) || iszero(x) || isinf(x)) return x;
    int n_clamped = (n > 4096) ? 4096 : ((n < -4096) ? -4096 : n);
#if FP64_EMU_IS_DEVICE_CODE
    float e_sum = __fadd_rn(x.exp, static_cast<float>(n_clamped));
#else
    float e_sum = x.exp + static_cast<float>(n_clamped);
#endif
    if (FP64_EMU_LIKELY(e_sum > -1022.0f && e_sum < 1022.0f)) {
        return T::from_raw(x.m, e_sum);
    }

    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    if (mag == 0ULL)
        return T::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );

    int32_t new_e = e + n_clamped;
    if (new_e > 1023) {
        return T::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    if (new_e < -1075) {
        return T::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }
    if (new_e >= -1022) {
        return T::from_raw(
            neg ? -static_cast<int64_t>(mag) : static_cast<int64_t>(mag), static_cast<float>(new_e)
        );
    }

    int drop = -1014 - new_e;  // in [9, 61]
    uint64_t half = 1ULL << (drop - 1);
    uint64_t mask = (1ULL << drop) - 1ULL;
    uint64_t rem = mag & mask;
    uint64_t hi = mag >> drop;
    if (rem > half || (rem == half && (hi & 1ULL) != 0ULL)) ++hi;
    if (hi == 0ULL) {
        return T::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }
    uint64_t rounded = hi << drop;
    if (rounded == (1ULL << 61)) {
        rounded >>= 1;
        ++new_e;
    }
    return T::from_raw(
        neg ? -static_cast<int64_t>(rounded) : static_cast<int64_t>(rounded),
        static_cast<float>(new_e)
    );
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T scalbn(T x, int n) noexcept {
    return ldexp(x, n);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T scalbln(T x, long n) noexcept {
    int clamped = (n > 100000L) ? 100000 : ((n < -100000L) ? -100000 : static_cast<int>(n));
    return ldexp(x, clamped);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T trunc(T x) noexcept {
    return detail::unpacked::round_int<detail::unpacked::round_dir::trunc>(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T floor(T x) noexcept {
    return detail::unpacked::round_int<detail::unpacked::round_dir::floor>(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T ceil(T x) noexcept {
    return detail::unpacked::round_int<detail::unpacked::round_dir::ceil>(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T round(T x) noexcept {
    return detail::unpacked::round_int<detail::unpacked::round_dir::round_away>(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T rint(T x) noexcept {
    return detail::unpacked::round_int<detail::unpacked::round_dir::rint_even>(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T nearbyint(T x) noexcept {
    return rint(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE long long llround(T x) noexcept {
    T r = round(x);
    if (isnan(r) || isinf(r)) return LLONG_MIN;
    if (iszero(r)) return 0LL;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(r, neg, mag, e);
    if (e >= 63) return LLONG_MIN;
    uint64_t val = (e >= 60) ? (mag << (e - 60)) : (mag >> (60 - e));
    return neg ? -static_cast<long long>(val) : static_cast<long long>(val);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE long lround(T x) noexcept {
    return static_cast<long>(llround(x));
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE long long llrint(T x) noexcept {
    T r = rint(x);
    if (isnan(r) || isinf(r)) return LLONG_MIN;
    if (iszero(r)) return 0LL;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(r, neg, mag, e);
    if (e >= 63) return LLONG_MIN;
    uint64_t val = (e >= 60) ? (mag << (e - 60)) : (mag >> (60 - e));
    return neg ? -static_cast<long long>(val) : static_cast<long long>(val);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE long lrint(T x) noexcept {
    return static_cast<long>(llrint(x));
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T frexp(T x, int* exp) noexcept {
    if (isnan(x) || isinf(x) || iszero(x)) {
        if (exp != nullptr) *exp = 0;
        return x;
    }
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    if (exp != nullptr) *exp = static_cast<int>(e + 1);
    return T::from_raw(neg ? -static_cast<int64_t>(mag) : static_cast<int64_t>(mag), -1.0f);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T modf(T x, T* iptr) noexcept {
    if (isnan(x)) {
        if (iptr != nullptr) *iptr = x;
        return x;
    }
    if (isinf(x)) {
        if (iptr != nullptr) *iptr = x;
        return T::from_raw(
            x.m < 0LL ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }
    if (iszero(x)) {
        if (iptr != nullptr) *iptr = x;
        return x;
    }
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    constexpr int32_t kIntExp = detail::unpacked::is_exact_v<T> ? 52 : 60;
    if (e >= kIntExp) {
        if (iptr != nullptr) *iptr = x;
        return T::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }
    if (e < 0) {
        if (iptr != nullptr) {
            *iptr = T::from_raw(
                neg ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
            );
        }
        return x;
    }
    int frac_bits = 60 - e;
    uint64_t unit = 1ULL << frac_bits;
    uint64_t int_mag = mag & ~(unit - 1ULL);
    uint64_t frac = mag & (unit - 1ULL);
    if (iptr != nullptr) {
        *iptr = T::from_raw(
            neg ? -static_cast<int64_t>(int_mag) : static_cast<int64_t>(int_mag),
            static_cast<float>(e)
        );
    }
    if (frac == 0ULL) {
        return T::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }
    int shift = detail::ptx::clz64(frac) - 3;
    uint64_t f_mag = frac << shift;
    return T::from_raw(
        neg ? -static_cast<int64_t>(f_mag) : static_cast<int64_t>(f_mag),
        static_cast<float>(e - shift)
    );
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int ilogb(T x) noexcept {
    if (iszero(x)) return FP_ILOGB0;
    if (isnan(x)) return FP_ILOGBNAN;
    if (isinf(x)) return INT_MAX;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    return static_cast<int>(e);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T logb(T x) noexcept {
    if (isnan(x)) return x;
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    return T{static_cast<int>(e)};
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T nextafter(T x, T y) noexcept {
    if (isnan(x)) return x;
    if (isnan(y)) return y;
    if (x == y) return y;
    if (iszero(x)) {
        uint64_t tiny = signbit(y) ? 0x8000000000000001ULL : 0x0000000000000001ULL;
        return T{detail::unpacked::u64_to_double(tiny)};
    }
    uint64_t bx = detail::unpacked::double_to_u64(static_cast<double>(x));
    bool inc = (x < y) ^ signbit(x);
    bx = inc ? (bx + 1ULL) : (bx - 1ULL);
    return T{detail::unpacked::u64_to_double(bx)};
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T fmod(T x, T y) noexcept {
    return detail::unpacked::rem_core<false>(x, y, nullptr);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T remainder(T x, T y) noexcept {
    return detail::unpacked::rem_core<true>(x, y, nullptr);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T remquo(T x, T y, int* quo) noexcept {
    return detail::unpacked::rem_core<true>(x, y, quo);
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_ROUND_CUH
