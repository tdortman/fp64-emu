#ifndef FP64_EMU_DETAIL_UFP64_CVT_CUH
#define FP64_EMU_DETAIL_UFP64_CVT_CUH

#include <bit>
#include <cmath>
#include <cstdint>
#include <type_traits>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/cmp.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

// Conversions between basic_ufp64<Mode> and IEEE-754 double/float, integer types, bool, and other
// ufp64 modes. Every direct-(m, exp) conversion emits zero FP64 instructions on device.

namespace fp64_emu::detail::unpacked {

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U from_double(double x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;

    // Place implicit leading 1 (bit 52 of IEEE double) at bit 60. Zero and Inf keep this
    // mantissa as their sign carrier.
    uint32_t m_hi = ptx::funnel_shl(lo, (hi & 0x000FFFFFu) | 0x00100000u, 8u);
    uint32_t m_lo;
    asm("prmt.b32 %0, %1, 0, 0x2104;" : "=r"(m_lo) : "r"(lo));
    uint64_t magnitude = (static_cast<uint64_t>(m_hi) << 32) | m_lo;
    // 0x4B000000 | raw_exp encodes 2^23 + raw_exp.
    float exp = __fadd_rn(__uint_as_float(raw_exp + 0x4B000000u), -(8388608.0f + 1023.0f));

    if (FP64_EMU_UNLIKELY(raw_exp - 1u >= 0x7FEu)) {
        uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
        if (raw_exp != 0u) {
            exp = (frac != 0ULL) ? kNaN : kInf;
        } else if (frac == 0ULL) {
            exp = -kInf;
        } else {
            int leading_zeros = __clzll(static_cast<long long>(frac));
            magnitude = frac << (leading_zeros - 3);
            exp = static_cast<float>(-1011 - leading_zeros);
        }
    }
    auto m = static_cast<int64_t>(magnitude);
    if (static_cast<int32_t>(hi) < 0) m = -m;
    return U::from_raw(m, exp);
#else
    auto bits = std::bit_cast<uint64_t>(x);
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;
    auto sign_mask = static_cast<uint64_t>(static_cast<int64_t>(static_cast<int32_t>(hi) >> 31));
    uint32_t m_hi = (((hi & 0x000FFFFFu) | 0x00100000u) << 8) | (lo >> 24);
    uint32_t m_lo = lo << 8;
    uint64_t magnitude = (static_cast<uint64_t>(m_hi) << 32) | m_lo;
    auto exp = static_cast<float>(static_cast<int32_t>(raw_exp) - 1023);
    if (raw_exp - 1u >= 0x7FEu) {
        uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
        if (raw_exp != 0u) {
            exp = (frac != 0ULL) ? kNaN : kInf;
        } else if (frac == 0ULL) {
            exp = -kInf;
        } else {
            int leading_zeros = std::countl_zero(frac);
            magnitude = frac << (leading_zeros - 3);
            exp = static_cast<float>(-1011 - leading_zeros);
        }
    }
    return U::from_raw(static_cast<int64_t>((magnitude ^ sign_mask) - sign_mask), exp);
#endif
}

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double to_double(basic_ufp64<Mode> a) noexcept {
    if constexpr (Mode == ufp64_mode::fast) {
#if FP64_EMU_IS_DEVICE_CODE
        int64_t sign_mask = a.m >> 63;
        auto magnitude = static_cast<uint64_t>((a.m ^ sign_mask) - sign_mask);
        uint64_t sign_bit = static_cast<uint64_t>(sign_mask) & 0x8000000000000000ULL;

        // Biased exponent; zero, Inf, NaN, and out-of-range values all land outside [1, 2046].
        int32_t biased = __float_as_int(__fadd_rn(a.exp, 8388608.0f + 1023.0f)) - 0x4B000000;
        if (FP64_EMU_UNLIKELY(static_cast<uint32_t>(biased - 1) >= 2046u)) {
            if (a.exp != a.exp) return __longlong_as_double(0x7FF8000000000000LL);
            if (a.exp > 0.0f) {
                return __longlong_as_double(
                    static_cast<long long>(sign_bit | 0x7FF0000000000000ULL)
                );
            }
            if (a.exp < -1077.0f) return __longlong_as_double(static_cast<long long>(sign_bit));
            int shift = -1014 - static_cast<int>(a.exp);
            uint64_t sub =
                (magnitude + (1ULL << (shift - 1)) - 1ULL + ((magnitude >> shift) & 1ULL)) >> shift;
            return __longlong_as_double(static_cast<long long>(sign_bit | sub));
        }

        // Adding the significand with its leading 1 onto (biased - 1) lets a rounding carry,
        // |m| = 2^61, and overflow to Inf propagate through the exponent field.
        uint64_t rounded = (magnitude + 0x7FULL + ((magnitude >> 8) & 1ULL)) >> 8;
        uint64_t bits = (static_cast<uint64_t>(static_cast<uint32_t>(biased - 1)) << 52) + rounded;
        return __longlong_as_double(static_cast<long long>(sign_bit | bits));
#else
        int64_t sign_mask = a.m >> 63;
        auto magnitude = static_cast<uint64_t>((a.m ^ sign_mask) - sign_mask);
        uint64_t sign_bit = static_cast<uint64_t>(sign_mask) & 0x8000000000000000ULL;
        if (a.exp != a.exp) return std::bit_cast<double>(0x7FF8000000000000ULL);
        if (a.exp == kInf) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
        if (a.exp == -kInf) return std::bit_cast<double>(sign_bit);
        if (a.exp > 1023.0f) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
        if (a.exp < -1077.0f) return std::bit_cast<double>(sign_bit);
        int32_t biased = static_cast<int32_t>(a.exp) + 1023;
        if (static_cast<uint32_t>(biased - 1) >= 2046u) {
            if (a.exp > 0.0f) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
            if (a.exp < -1077.0f) return std::bit_cast<double>(sign_bit);
            int shift = -1014 - static_cast<int>(a.exp);
            uint64_t sub =
                (magnitude + (1ULL << (shift - 1)) - 1ULL + ((magnitude >> shift) & 1ULL)) >> shift;
            return std::bit_cast<double>(sign_bit | sub);
        }
        uint64_t rounded = (magnitude + 0x7FULL + ((magnitude >> 8) & 1ULL)) >> 8;
        uint64_t bits = (static_cast<uint64_t>(static_cast<uint32_t>(biased - 1)) << 52) + rounded;
        return std::bit_cast<double>(sign_bit | bits);
#endif
    } else {
#if FP64_EMU_IS_DEVICE_CODE
        int64_t sign_mask = a.m >> 63;
        auto magnitude = static_cast<uint64_t>((a.m ^ sign_mask) - sign_mask);
        uint64_t sign_bit = static_cast<uint64_t>(sign_mask) & 0x8000000000000000ULL;

        // Biased exponent; zero, Inf, NaN, and subnormals all land outside [1, 2046].
        int32_t biased = __float_as_int(__fadd_rn(a.exp, 8388608.0f + 1023.0f)) - 0x4B000000;
        // Adding the significand with its leading 1 onto (biased - 1) carries |m| = 2^61 over.
        uint64_t bits =
            (static_cast<uint64_t>(static_cast<uint32_t>(biased - 1)) << 52) + (magnitude >> 8);
        if (FP64_EMU_UNLIKELY(static_cast<uint32_t>(biased - 1) >= 2046u)) {
            if (a.exp != a.exp) return __longlong_as_double(0x7FF8000000000000LL);
            if (a.exp > 0.0f) {
                bits = 0x7FF0000000000000ULL;
            } else {
                bits = (a.exp == -kInf) ? 0ULL : (magnitude >> (-1014 - static_cast<int>(a.exp)));
            }
        }
        return __longlong_as_double(static_cast<long long>(sign_bit | bits));
#else
        int64_t sign_mask = a.m >> 63;
        auto magnitude = static_cast<uint64_t>((a.m ^ sign_mask) - sign_mask);
        uint64_t sign_bit = static_cast<uint64_t>(sign_mask) & 0x8000000000000000ULL;
        if (a.exp != a.exp) return std::bit_cast<double>(0x7FF8000000000000ULL);
        if (a.exp == kInf) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
        if (a.exp == -kInf) return std::bit_cast<double>(sign_bit);
        if (a.exp > 1023.0f) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
        if (a.exp < -1077.0f) return std::bit_cast<double>(sign_bit);
        int32_t biased = static_cast<int32_t>(a.exp) + 1023;
        uint64_t bits = 0ULL;
        if (static_cast<uint32_t>(biased - 1) >= 2046u) {
            if (a.exp > 0.0f) {
                bits = 0x7FF0000000000000ULL;
            } else {
                int shift = -1014 - static_cast<int>(a.exp);
                bits = (shift >= 64) ? 0ULL : (magnitude >> shift);
            }
        } else {
            bits =
                (static_cast<uint64_t>(static_cast<uint32_t>(biased - 1)) << 52) + (magnitude >> 8);
        }
        return std::bit_cast<double>(sign_bit | bits);
#endif
    }
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U from_uint64(uint64_t k, bool neg) noexcept {
    if (k == 0ULL) return U::from_raw(neg ? -kOne : kOne, -kInf);
    int leading_zeros = ptx::clz64(k);
    int exp_i = 63 - leading_zeros;
    uint64_t magnitude = 0ULL;
    if (leading_zeros >= 11) {
        magnitude = k << (leading_zeros - 3);
    } else {
        int shr = 11 - leading_zeros;  // in [1, 11]
        uint64_t top53 = k >> shr;
        uint64_t half = 1ULL << (shr - 1);
        uint64_t rem = k & ((1ULL << shr) - 1ULL);
        if (rem > half || (rem == half && (top53 & 1ULL) != 0ULL)) {
            ++top53;
            if (top53 == (1ULL << 53)) {
                top53 >>= 1;
                ++exp_i;
            }
        }
        magnitude = top53 << 8;
    }
    auto m = static_cast<int64_t>(neg ? (0ULL - magnitude) : magnitude);
    return U::from_raw(m, static_cast<float>(exp_i));
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U from_int(int32_t k) noexcept {
    if (k == 0) return U::from_raw(kOne, -kInf);
    bool neg = k < 0;
    uint32_t magnitude = neg ? (0u - static_cast<uint32_t>(k)) : static_cast<uint32_t>(k);
    int leading_zeros = ptx::clz32(magnitude);
    auto m_u = static_cast<uint64_t>(magnitude) << (29 + leading_zeros);
    auto m = static_cast<int64_t>(neg ? (0ULL - m_u) : m_u);
#if FP64_EMU_IS_DEVICE_CODE
    return U::from_raw(m, ptx::small_to_float(31 - leading_zeros));
#else
    return U::from_raw(m, static_cast<float>(31 - leading_zeros));
#endif
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U from_uint(uint32_t k) noexcept {
    if (k == 0u) return U::from_raw(kOne, -kInf);
    int leading_zeros = ptx::clz32(k);
    auto m = static_cast<int64_t>(static_cast<uint64_t>(k) << (29 + leading_zeros));
#if FP64_EMU_IS_DEVICE_CODE
    return U::from_raw(m, ptx::small_to_float(31 - leading_zeros));
#else
    return U::from_raw(m, static_cast<float>(31 - leading_zeros));
#endif
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U from_int64(int64_t k) noexcept {
    if (k == 0LL) return U::from_raw(kOne, -kInf);
    bool neg = k < 0LL;
    uint64_t magnitude = neg ? (0ULL - static_cast<uint64_t>(k)) : static_cast<uint64_t>(k);
    return from_uint64<U>(magnitude, neg);
}

template <typename U, typename Int>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U from_integral(Int x) noexcept {
    if constexpr (std::is_unsigned_v<Int>) {
        if constexpr (sizeof(Int) <= 4) {
            return from_uint<U>(static_cast<uint32_t>(x));
        } else {
            return from_uint64<U>(static_cast<uint64_t>(x), false);
        }
    } else {
        if constexpr (sizeof(Int) <= 4) {
            return from_int<U>(static_cast<int32_t>(x));
        } else {
            return from_int64<U>(static_cast<int64_t>(x));
        }
    }
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U from_float(float x) noexcept {
    uint32_t bits = ptx::f32_to_bits(x);
    bool neg = (bits >> 31) != 0u;
    uint32_t raw_exp = (bits >> 23) & 0xFFu;
    uint32_t frac = bits & 0x007FFFFFu;
    uint64_t magnitude = static_cast<uint64_t>(frac | 0x00800000u) << 37;
    auto exp = static_cast<float>(static_cast<int32_t>(raw_exp) - 127);
    if (raw_exp == 0xFFu) {
        exp = (frac != 0u) ? kNaN : kInf;
    } else if (raw_exp == 0u) {
        if (frac == 0u) {
            exp = -kInf;
        } else {
            int leading_zeros = ptx::clz32(frac);
            magnitude = static_cast<uint64_t>(frac) << (29 + leading_zeros);
            exp = static_cast<float>(-118 - leading_zeros);
        }
    }
    auto m = static_cast<int64_t>(neg ? (0ULL - magnitude) : magnitude);
    return U::from_raw(m, exp);
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int32_t to_int_trunc(U a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if constexpr (is_exact_v<U>) {
        // Exact ufp64/ufp64_pure guarantees |a.m| in [2^60, 2^61] for finite nonzero values.
        if (!(a.exp >= -1.0f)) return 0;
        bool neg = a.m < 0LL;
        uint64_t magnitude = neg ? (0ULL - static_cast<uint64_t>(a.m)) : static_cast<uint64_t>(a.m);
        uint32_t top32 = ptx::funnel_shr(
            static_cast<uint32_t>(magnitude), static_cast<uint32_t>(magnitude >> 32), 30u
        );
        if (FP64_EMU_UNLIKELY(!(a.exp < 30.0f))) {
            if (a.exp == 30.0f && top32 < 0x80000000u) {
                return neg ? -static_cast<int32_t>(top32) : static_cast<int32_t>(top32);
            }
            return neg ? INT32_MIN : INT32_MAX;
        }
        int32_t e = __float_as_int(__fadd_rn(a.exp, ptx::kFloatToIntMagic)) - 0x4B400000;
        uint32_t v = top32 >> static_cast<uint32_t>(30 - e);
        return neg ? -static_cast<int32_t>(v) : static_cast<int32_t>(v);
    }
#endif
    if (isnan(a) || iszero(a)) return 0;
    if (isinf(a)) return (a.m < 0LL) ? INT32_MIN : INT32_MAX;
    bool neg = false;
    uint64_t mag_norm = 0ULL;
    float exp_norm = 0.0f;
    norm_for_cmp(a, neg, mag_norm, exp_norm);
    if (mag_norm == 0ULL) return 0;
    // Value is mag_norm * 2^(exp_norm - 62) with bit 62 set.
    float eff_exp = exp_norm + 2.0f;
    if (eff_exp < 0.0f) return 0;
    if (eff_exp >= 31.0f) {
        if (neg && eff_exp == 31.0f && mag_norm == (1ULL << 62)) return INT32_MIN;
        return neg ? INT32_MIN : INT32_MAX;
    }
    auto shift = static_cast<uint32_t>(62 - static_cast<int>(eff_exp));
    auto v = static_cast<uint32_t>(mag_norm >> shift);
    return neg ? -static_cast<int32_t>(v) : static_cast<int32_t>(v);
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint32_t to_uint_trunc(U a) noexcept {
    if (isnan(a) || iszero(a)) return 0u;
    if (isinf(a)) return (a.m < 0LL) ? 0u : UINT32_MAX;
    bool neg = false;
    uint64_t mag_norm = 0ULL;
    float exp_norm = 0.0f;
    norm_for_cmp(a, neg, mag_norm, exp_norm);
    if (mag_norm == 0ULL || neg) return 0u;
    float eff_exp = exp_norm + 2.0f;
    if (eff_exp < 0.0f) return 0u;
    if (eff_exp >= 32.0f) return UINT32_MAX;
    auto shift = static_cast<uint32_t>(62 - static_cast<int>(eff_exp));
    return static_cast<uint32_t>(mag_norm >> shift);
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int64_t to_int64_trunc(U a) noexcept {
    if (isnan(a) || iszero(a)) return 0LL;
    if (isinf(a)) return (a.m < 0LL) ? INT64_MIN : INT64_MAX;
    bool neg = false;
    uint64_t mag_norm = 0ULL;
    float exp_norm = 0.0f;
    norm_for_cmp(a, neg, mag_norm, exp_norm);
    if (mag_norm == 0ULL) return 0LL;
    float eff_exp = exp_norm + 2.0f;
    if (eff_exp < 0.0f) return 0LL;
    if (eff_exp >= 63.0f) {
        if (neg && eff_exp == 63.0f && mag_norm == (1ULL << 62)) return INT64_MIN;
        return neg ? INT64_MIN : INT64_MAX;
    }
    auto shift = static_cast<uint32_t>(62 - static_cast<int>(eff_exp));
    auto v = static_cast<int64_t>(mag_norm >> shift);
    return neg ? -v : v;
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint64_t to_uint64_trunc(U a) noexcept {
    if (isnan(a) || iszero(a)) return 0ULL;
    if (isinf(a)) return (a.m < 0LL) ? 0ULL : UINT64_MAX;
    bool neg = false;
    uint64_t mag_norm = 0ULL;
    float exp_norm = 0.0f;
    norm_for_cmp(a, neg, mag_norm, exp_norm);
    if (mag_norm == 0ULL || neg) return 0ULL;
    float eff_exp = exp_norm + 2.0f;
    if (eff_exp < 0.0f) return 0ULL;
    if (eff_exp >= 64.0f) return UINT64_MAX;
    int e_int = static_cast<int>(eff_exp);
    if (e_int == 63) return mag_norm << 1;
    return mag_norm >> static_cast<uint32_t>(62 - e_int);
}

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float to_float(U a) noexcept {
    uint32_t sign = (a.m < 0LL) ? 0x80000000u : 0u;
    if (isnan(a)) return ptx::bits_to_f32(0x7FC00000u);
    if (iszero(a)) return ptx::bits_to_f32(sign);
    if (isinf(a)) return ptx::bits_to_f32(sign | 0x7F800000u);
    bool neg = false;
    uint64_t mag_norm = 0ULL;
    float exp_norm = 0.0f;
    norm_for_cmp(a, neg, mag_norm, exp_norm);
    if (mag_norm == 0ULL) return ptx::bits_to_f32(sign);
    if (exp_norm > 125.0f) return ptx::bits_to_f32(sign | 0x7F800000u);
    if (exp_norm < -152.0f) return ptx::bits_to_f32(sign);
    int e = static_cast<int>(exp_norm) + 2;
    if (e > 127) return ptx::bits_to_f32(sign | 0x7F800000u);
    if (e >= -126) {
        // mag_norm has bit 62 set; top 24 bits are mag_norm >> 39.
        auto top24 = static_cast<uint32_t>(mag_norm >> 39);
        uint64_t tail = mag_norm & ((1ULL << 39) - 1ULL);
        constexpr uint64_t kHalf = 1ULL << 38;
        if (tail > kHalf || (tail == kHalf && (top24 & 1u) != 0u)) {
            ++top24;
            if (top24 == (1u << 24)) {
                top24 >>= 1;
                ++e;
                if (e > 127) return ptx::bits_to_f32(sign | 0x7F800000u);
            }
        }
        uint32_t bits = sign | (static_cast<uint32_t>(e + 127) << 23) | (top24 & 0x007FFFFFu);
        return ptx::bits_to_f32(bits);
    }
    if (e < -150) return ptx::bits_to_f32(sign);
    int shift = -87 - e;
    uint64_t half = 1ULL << (shift - 1);
    uint64_t rem = mag_norm & ((1ULL << shift) - 1ULL);
    auto sub = static_cast<uint32_t>(mag_norm >> shift);
    if (rem > half || (rem == half && (sub & 1u) != 0u)) ++sub;
    return ptx::bits_to_f32(sign | sub);
}

template <ufp64_mode Mode, ufp64_mode OtherMode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode> convert_mode(
    basic_ufp64<OtherMode> other
) noexcept {
    if constexpr (OtherMode == ufp64_mode::fast && Mode != ufp64_mode::fast) {
        return from_double<basic_ufp64<Mode>>(to_double(other));
    } else {
        return basic_ufp64<Mode>::from_raw(other.m, other.exp);
    }
}

}  // namespace fp64_emu::detail::unpacked

namespace fp64_emu {

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_DEVICE basic_ufp64<Mode> basic_ufp64<Mode>::from_double_ftz(
    double x
) noexcept {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;
    auto sign_mask = static_cast<uint64_t>(static_cast<int64_t>(static_cast<int32_t>(hi) >> 31));

    uint32_t m_hi = (((hi & 0x000FFFFFu) | 0x00100000u) << 8) | (lo >> 24);
    uint32_t m_lo = lo << 8;
    uint64_t magnitude = (static_cast<uint64_t>(m_hi) << 32) | m_lo;
    float exp = __fadd_rn(__uint_as_float(raw_exp + 0x4B000000u), -(8388608.0f + 1023.0f));
    return basic_ufp64::from_raw(
        static_cast<int64_t>((magnitude ^ sign_mask) - sign_mask),
        (raw_exp == 0u) ? -detail::unpacked::kInf : exp
    );
}

template <ufp64_mode Mode>
FP64_EMU_HOST_DEVICE basic_ufp64<Mode>::basic_ufp64(double x) noexcept
    : basic_ufp64(detail::unpacked::from_double<basic_ufp64>(x)) {}

template <ufp64_mode Mode>
FP64_EMU_HOST_DEVICE basic_ufp64<Mode>::basic_ufp64(float x) noexcept
    : basic_ufp64(detail::unpacked::from_float<basic_ufp64>(x)) {}

template <ufp64_mode Mode>
template <detail::unpacked::integral_not_bool Int>
FP64_EMU_HOST_DEVICE basic_ufp64<Mode>::basic_ufp64(Int x) noexcept
    : basic_ufp64(detail::unpacked::from_integral<basic_ufp64>(x)) {}

template <ufp64_mode Mode>
template <ufp64_mode OtherMode>
    requires(OtherMode != Mode)
FP64_EMU_HOST_DEVICE basic_ufp64<Mode>::basic_ufp64(basic_ufp64<OtherMode> other) noexcept
    : basic_ufp64(detail::unpacked::convert_mode<Mode>(other)) {}

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode>::operator double() const noexcept {
    return detail::unpacked::to_double(*this);
}

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode>::operator float() const noexcept {
    return detail::unpacked::to_float(*this);
}

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode>::operator bool() const noexcept {
    return !detail::unpacked::iszero(*this);
}

template <ufp64_mode Mode>
template <detail::unpacked::integral_not_bool Int>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode>::operator Int() const noexcept {
    if constexpr (std::is_unsigned_v<Int>) {
        if constexpr (sizeof(Int) <= 4) {
            return static_cast<Int>(detail::unpacked::to_uint_trunc(*this));
        } else {
            return static_cast<Int>(detail::unpacked::to_uint64_trunc(*this));
        }
    } else {
        if constexpr (sizeof(Int) <= 4) {
            return static_cast<Int>(detail::unpacked::to_int_trunc(*this));
        } else {
            return static_cast<Int>(detail::unpacked::to_int64_trunc(*this));
        }
    }
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_CVT_CUH
