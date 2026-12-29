#ifndef FP64_EMU_DETAIL_UFP64_PURE_FALLBACK_CUH
#define FP64_EMU_DETAIL_UFP64_PURE_FALLBACK_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/detail/ufp64/add.cuh>
#include <fp64_emu/detail/ufp64/directed.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

namespace fp64_emu {

namespace detail::unpacked {

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 pure_mul_fallback(ufp64 a, ufp64 b) noexcept {
    uint64_t ab = softfloat::from_double(static_cast<double>(a));
    uint64_t bb = softfloat::from_double(static_cast<double>(b));
    return ufp64{softfloat::to_double(softfloat::mul(ab, bb))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 pure_add_sf(ufp64 a, ufp64 b) noexcept {
    uint64_t ab = softfloat::from_double(static_cast<double>(a));
    uint64_t bb = softfloat::from_double(static_cast<double>(b));
    return ufp64{softfloat::to_double(softfloat::add(ab, bb))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 pure_fma_sf(ufp64 a, ufp64 b, ufp64 c) noexcept {
    uint64_t ab = softfloat::from_double(static_cast<double>(a));
    uint64_t bb = softfloat::from_double(static_cast<double>(b));
    uint64_t cb = softfloat::from_double(static_cast<double>(c));
    return ufp64{softfloat::to_double(softfloat::fma(ab, bb, cb))};
}

struct range_only_pure_add_fallback {
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 add(ufp64 a, ufp64 b) noexcept {
        return pure_add_sf(a, b);
    }
};

// Pure-integer exact IEEE-754 binary64 RNE FMA on unpacked normal-range operands.
// Calls out-of-line SoftFloat 3e wrappers for zeros, subnormals, overflow, underflow, Inf, or NaN
// so ptxas does not union SoftFloat live ranges with this path or caller loops.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64 fma_exact_int(ufp64 a, ufp64 b, ufp64 c) noexcept {
    if (!(fabsf(a.exp) < 1022.0f && fabsf(b.exp) < 1022.0f && fabsf(c.exp) < 1022.0f)) {
        // Resolve exact 0 * finite + non-NaN without calling SoftFloat 3e.
        const float p_exp = __fadd_rn(a.exp, b.exp);
        if (p_exp == -kInf && c.exp == c.exp) {
            return (c.exp == -kInf)
                       ? ufp64::from_raw((((a.m ^ b.m) ^ c.m) < 0LL) ? kOne : c.m, -kInf)
                       : c;
        }
        return pure_fma_sf(a, b, c);
    }

    int32_t prod_exp = static_cast<int32_t>(a.exp) + static_cast<int32_t>(b.exp);
    auto addend_exp = static_cast<int32_t>(c.exp);
    if (prod_exp <= -1018 || prod_exp >= 1018) {
        return pure_fma_sf(a, b, c);
    }

    bool a_neg = a.m < 0;
    bool b_neg = b.m < 0;
    bool c_neg = c.m < 0;
    uint64_t a_sig =
        (a_neg ? (0ULL - static_cast<uint64_t>(a.m)) : static_cast<uint64_t>(a.m)) >> 8;
    uint64_t b_sig =
        (b_neg ? (0ULL - static_cast<uint64_t>(b.m)) : static_cast<uint64_t>(b.m)) >> 8;
    uint64_t c_sig =
        (c_neg ? (0ULL - static_cast<uint64_t>(c.m)) : static_cast<uint64_t>(c.m)) >> 8;
    bool prod_neg = a_neg ^ b_neg;

    uint64_t lo = a_sig * b_sig;
    uint64_t hi = __umul64hi(a_sig, b_sig);
    uint64_t p_hi = (hi << 20) | (lo >> 44);
    uint64_t p_lo = lo << 20;
    if (p_hi >= (1ULL << 62)) {
        p_lo = (p_lo >> 2) | (p_hi << 62);
        p_hi >>= 2;
        prod_exp += 2;
    } else if (p_hi >= (1ULL << 61)) {
        p_lo = (p_lo >> 1) | (p_hi << 63);
        p_hi >>= 1;
        prod_exp += 1;
    }

    uint64_t c_hi = c_sig << 8;
    if (c_hi >= (1ULL << 61)) {
        c_hi >>= 1;
        addend_exp += 1;
    }

    bool c_bigger = (addend_exp > prod_exp) || (addend_exp == prod_exp && c_hi > p_hi);
    uint64_t b_hi = c_bigger ? c_hi : p_hi;
    uint64_t b_lo = c_bigger ? 0ULL : p_lo;
    uint64_t sm_hi = c_bigger ? p_hi : c_hi;
    uint64_t sm_lo = c_bigger ? p_lo : 0ULL;
    auto n = static_cast<uint32_t>(c_bigger ? (addend_exp - prod_exp) : (prod_exp - addend_exp));
    int32_t e_big = c_bigger ? addend_exp : prod_exp;
    bool s_res = c_bigger ? c_neg : prod_neg;
    bool sub_op = prod_neg != c_neg;

    uint64_t sticky = 0ULL;
    if (n == 0u) {
        sticky = 0ULL;
    } else if (n < 64u) {
        sticky = static_cast<uint64_t>((sm_lo << (64u - n)) != 0ULL);
        sm_lo = (sm_lo >> n) | (sm_hi << (64u - n));
        sm_hi >>= n;
    } else if (n < 128u) {
        uint32_t k = n - 64u;
        sticky =
            static_cast<uint64_t>((sm_lo != 0ULL) || (k > 0u && ((sm_hi << (64u - k)) != 0ULL)));
        sm_lo = sm_hi >> k;
        sm_hi = 0ULL;
    } else {
        sticky = static_cast<uint64_t>((sm_hi | sm_lo) != 0ULL);
        sm_hi = 0ULL;
        sm_lo = 0ULL;
    }

    uint64_t r_lo;
    uint64_t r_hi;
    if (!sub_op) {
        r_lo = b_lo + sm_lo;
        r_hi = b_hi + sm_hi + static_cast<uint64_t>(r_lo < b_lo);
    } else if (sticky != 0ULL) {
        uint64_t t_lo = b_lo - sm_lo;
        auto b1 = static_cast<uint64_t>(b_lo < sm_lo);
        auto b2 = static_cast<uint64_t>(t_lo == 0ULL);
        r_lo = t_lo - 1ULL;
        r_hi = b_hi - sm_hi - b1 - b2;
    } else {
        r_lo = b_lo - sm_lo;
        r_hi = b_hi - sm_hi - static_cast<uint64_t>(b_lo < sm_lo);
    }

    if ((r_hi | r_lo | sticky) == 0ULL) {
        return ufp64::from_raw(kOne, -kInf);
    }

    int shift_total;
    if (r_hi == 0ULL) {
        int leading_zeros = __clzll(static_cast<long long>(r_lo));
        r_hi = r_lo << leading_zeros;
        r_lo = 0ULL;
        shift_total = 64 + leading_zeros;
    } else {
        int leading_zeros = __clzll(static_cast<long long>(r_hi));
        if (leading_zeros > 0) {
            r_hi = (r_hi << leading_zeros) | (r_lo >> (64 - leading_zeros));
            r_lo <<= leading_zeros;
        }
        shift_total = leading_zeros;
    }

    int32_t e_res = e_big + 3 - shift_total;
    if (e_res < -1022) {
        auto sub_sh = static_cast<uint32_t>(-1022 - e_res);
        if (sub_sh > 53u) {
            return ufp64::from_raw(s_res ? -kOne : kOne, -kInf);
        }
        uint64_t sub_stk =
            sticky | static_cast<uint64_t>((r_lo != 0ULL) || ((r_hi << (64u - sub_sh)) != 0ULL));
        uint64_t sub_hi = r_hi >> sub_sh;
        uint64_t top = sub_hi >> 11;
        bool round_bit = (sub_hi & 0x400ULL) != 0ULL;
        bool sticky_tail = ((sub_hi & 0x3FFULL) != 0ULL) || (sub_stk != 0ULL);
        if (round_bit && (sticky_tail || ((top & 1ULL) != 0ULL))) {
            ++top;
        }
        if (top == 0ULL) {
            return ufp64::from_raw(s_res ? -kOne : kOne, -kInf);
        }
        int leading_zeros = __clzll(static_cast<long long>(top));
        uint64_t m_u = top << (leading_zeros - 3);
        int32_t e_sub = -1074 + 63 - leading_zeros;
        auto m_out = static_cast<int64_t>(s_res ? (0ULL - m_u) : m_u);
        return ufp64::from_raw(m_out, static_cast<float>(e_sub));
    }
    uint64_t top = r_hi >> 11;
    bool round_bit = (r_hi & 0x400ULL) != 0ULL;
    bool sticky_tail = ((r_hi & 0x3FFULL) != 0ULL) || (r_lo != 0ULL) || (sticky != 0ULL);
    if (round_bit && (sticky_tail || ((top & 1ULL) != 0ULL))) {
        ++top;
        if (top == (1ULL << 53)) {
            top >>= 1;
            ++e_res;
        }
    }
    if (e_res >= 1024) {
        return ufp64::from_raw(s_res ? -kOne : kOne, kInf);
    }
    uint64_t m_u = top << 8;
    auto m_out = static_cast<int64_t>(s_res ? (0ULL - m_u) : m_u);
    return ufp64::from_raw(m_out, static_cast<float>(e_res));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 pure_add_fallback(ufp64 a, ufp64 b) noexcept {
    if (!(fabsf(a.exp) < 1022.0f && fabsf(b.exp) < 1022.0f)) {
        return pure_add_sf(a, b);
    }
    return add_cancelling<ufp64, range_only_pure_add_fallback>(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64
pure_fma_fallback(ufp64 a, ufp64 b, ufp64 c) noexcept {
    return fma_exact_int(a, b, c);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 pure_div_fallback(ufp64 a, ufp64 b) noexcept {
    uint64_t ab = softfloat::from_double(static_cast<double>(a));
    uint64_t bb = softfloat::from_double(static_cast<double>(b));
    return ufp64{softfloat::to_double(softfloat::div(ab, bb))};
}

struct pure_fallback {
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 mul(ufp64 a, ufp64 b) noexcept {
        return pure_mul_fallback(a, b);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 add(ufp64 a, ufp64 b) noexcept {
        return pure_add_fallback(a, b);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 fma(ufp64 a, ufp64 b, ufp64 c) noexcept {
        return pure_fma_fallback(a, b, c);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 div(ufp64 a, ufp64 b) noexcept {
        return pure_div_fallback(a, b);
    }
};

template <>
struct directed_fallback<ufp64_mode::pure> {
    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64 mul_dir(ufp64 a, ufp64 b) noexcept {
        uint64_t ab = softfloat::from_double(static_cast<double>(a));
        uint64_t bb = softfloat::from_double(static_cast<double>(b));
        return ufp64{softfloat::to_double(softfloat::mul<RM>(ab, bb))};
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64 add_dir(ufp64 a, ufp64 b) noexcept {
        uint64_t ab = softfloat::from_double(static_cast<double>(a));
        uint64_t bb = softfloat::from_double(static_cast<double>(b));
        return ufp64{softfloat::to_double(softfloat::add<RM>(ab, bb))};
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64
    fma_dir(ufp64 a, ufp64 b, ufp64 c) noexcept {
        uint64_t ab = softfloat::from_double(static_cast<double>(a));
        uint64_t bb = softfloat::from_double(static_cast<double>(b));
        uint64_t cb = softfloat::from_double(static_cast<double>(c));
        return ufp64{softfloat::to_double(softfloat::fma<RM>(ab, bb, cb))};
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64 div_dir(ufp64 a, ufp64 b) noexcept {
        uint64_t ab = softfloat::from_double(static_cast<double>(a));
        uint64_t bb = softfloat::from_double(static_cast<double>(b));
        return ufp64{softfloat::to_double(softfloat::div<RM>(ab, bb))};
    }
};

}  // namespace detail::unpacked

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_PURE_FALLBACK_CUH
