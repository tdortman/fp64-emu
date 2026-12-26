#ifndef FP64_EMU_UFP64_PURE_CUH
#define FP64_EMU_UFP64_PURE_CUH

#include <cmath>

#include "detail/config.cuh"
#include "detail/ptx.cuh"
#include "detail/softfloat_f64.cuh"
#include "detail/ufp64/add.cuh"
#include "detail/ufp64/cmp.cuh"
#include "detail/ufp64/cvt.cuh"
#include "detail/ufp64/directed.cuh"
#include "detail/ufp64/divsqrt.cuh"
#include "detail/ufp64/fma.cuh"
#include "detail/ufp64/limits.cuh"
#include "detail/ufp64/mul.cuh"
#include "detail/ufp64/ops.cuh"
#include "detail/ufp64/round.cuh"
#include "detail/ufp64/storage.cuh"
#include "detail/ufp64/types.cuh"
#include "detail/ufp64/warp.cuh"

// uFP64-pure: Pure-integer uFP64 with zero hardware FP64 instructions.
//
// Identical representation, hot path, and bit-exact IEEE-754 binary64 RNE semantics as ufp64,
// except the four out-of-line cold-path fallbacks dispatch to Berkeley SoftFloat 3e instead of
// native __dmul_rn / __dadd_rn / __fma_rn / __ddiv_rn. Works on GPUs with zero FP64 hardware and
// ablates how much of ufp64's performance depends on the 1/64-rate native FP64 fallback pipe.

namespace fp64_emu {

namespace detail::unpacked {

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_pure
pure_mul_fallback(ufp64_pure a, ufp64_pure b) noexcept {
    uint64_t ab = softfloat::from_double(static_cast<double>(a));
    uint64_t bb = softfloat::from_double(static_cast<double>(b));
    return ufp64_pure{softfloat::to_double(softfloat::mul(ab, bb))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_pure
pure_add_sf(ufp64_pure a, ufp64_pure b) noexcept {
    uint64_t ab = softfloat::from_double(static_cast<double>(a));
    uint64_t bb = softfloat::from_double(static_cast<double>(b));
    return ufp64_pure{softfloat::to_double(softfloat::add(ab, bb))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_pure
pure_fma_sf(ufp64_pure a, ufp64_pure b, ufp64_pure c) noexcept {
    uint64_t ab = softfloat::from_double(static_cast<double>(a));
    uint64_t bb = softfloat::from_double(static_cast<double>(b));
    uint64_t cb = softfloat::from_double(static_cast<double>(c));
    return ufp64_pure{softfloat::to_double(softfloat::fma(ab, bb, cb))};
}

struct range_only_pure_add_fallback {
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_pure add(ufp64_pure a, ufp64_pure b) noexcept {
        return pure_add_sf(a, b);
    }
};

// Pure-integer exact IEEE-754 binary64 RNE FMA on unpacked normal-range operands.
// Calls out-of-line SoftFloat 3e wrappers for zeros, subnormals, overflow, underflow, Inf, or NaN
// so ptxas does not union SoftFloat live ranges with this path or caller loops.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_pure
fma_exact_int(ufp64_pure a, ufp64_pure b, ufp64_pure c) noexcept {
    if (!(fabsf(a.exp) < 1022.0f && fabsf(b.exp) < 1022.0f && fabsf(c.exp) < 1022.0f)) {
        return pure_fma_sf(a, b, c);
    }

    int32_t pe = static_cast<int32_t>(a.exp) + static_cast<int32_t>(b.exp);
    auto ce = static_cast<int32_t>(c.exp);
    if (pe <= -1018 || pe >= 1018) {
        return pure_fma_sf(a, b, c);
    }

    bool sa = a.m < 0;
    bool sb = b.m < 0;
    bool sc = c.m < 0;
    uint64_t ma = (sa ? (0ULL - static_cast<uint64_t>(a.m)) : static_cast<uint64_t>(a.m)) >> 8;
    uint64_t mb = (sb ? (0ULL - static_cast<uint64_t>(b.m)) : static_cast<uint64_t>(b.m)) >> 8;
    uint64_t mc = (sc ? (0ULL - static_cast<uint64_t>(c.m)) : static_cast<uint64_t>(c.m)) >> 8;
    bool sp = sa ^ sb;

    uint64_t lo = ma * mb;
    uint64_t hi = __umul64hi(ma, mb);
    uint64_t p_hi = (hi << 20) | (lo >> 44);
    uint64_t p_lo = lo << 20;
    if (p_hi >= (1ULL << 62)) {
        p_lo = (p_lo >> 2) | (p_hi << 62);
        p_hi >>= 2;
        pe += 2;
    } else if (p_hi >= (1ULL << 61)) {
        p_lo = (p_lo >> 1) | (p_hi << 63);
        p_hi >>= 1;
        pe += 1;
    }

    uint64_t c_hi = mc << 8;
    if (c_hi >= (1ULL << 61)) {
        c_hi >>= 1;
        ce += 1;
    }

    bool c_bigger = (ce > pe) || (ce == pe && c_hi > p_hi);
    uint64_t b_hi = c_bigger ? c_hi : p_hi;
    uint64_t b_lo = c_bigger ? 0ULL : p_lo;
    uint64_t sm_hi = c_bigger ? p_hi : c_hi;
    uint64_t sm_lo = c_bigger ? p_lo : 0ULL;
    auto n = static_cast<uint32_t>(c_bigger ? (ce - pe) : (pe - ce));
    int32_t e_big = c_bigger ? ce : pe;
    bool s_res = c_bigger ? sc : sp;
    bool sub_op = sp != sc;

    uint64_t stk = 0ULL;
    if (n == 0u) {
        stk = 0ULL;
    } else if (n < 64u) {
        stk = static_cast<uint64_t>((sm_lo << (64u - n)) != 0ULL);
        sm_lo = (sm_lo >> n) | (sm_hi << (64u - n));
        sm_hi >>= n;
    } else if (n < 128u) {
        uint32_t k = n - 64u;
        stk = static_cast<uint64_t>((sm_lo != 0ULL) || (k > 0u && ((sm_hi << (64u - k)) != 0ULL)));
        sm_lo = sm_hi >> k;
        sm_hi = 0ULL;
    } else {
        stk = static_cast<uint64_t>((sm_hi | sm_lo) != 0ULL);
        sm_hi = 0ULL;
        sm_lo = 0ULL;
    }

    uint64_t r_lo;
    uint64_t r_hi;
    if (!sub_op) {
        r_lo = b_lo + sm_lo;
        r_hi = b_hi + sm_hi + static_cast<uint64_t>(r_lo < b_lo);
    } else if (stk != 0ULL) {
        uint64_t t_lo = b_lo - sm_lo;
        auto b1 = static_cast<uint64_t>(b_lo < sm_lo);
        auto b2 = static_cast<uint64_t>(t_lo == 0ULL);
        r_lo = t_lo - 1ULL;
        r_hi = b_hi - sm_hi - b1 - b2;
    } else {
        r_lo = b_lo - sm_lo;
        r_hi = b_hi - sm_hi - static_cast<uint64_t>(b_lo < sm_lo);
    }

    if ((r_hi | r_lo | stk) == 0ULL) {
        return ufp64_pure::from_raw(kOne, -kInf);
    }

    int shift_total;
    if (r_hi == 0ULL) {
        int lz = __clzll(static_cast<long long>(r_lo));
        r_hi = r_lo << lz;
        r_lo = 0ULL;
        shift_total = 64 + lz;
    } else {
        int lz = __clzll(static_cast<long long>(r_hi));
        if (lz > 0) {
            r_hi = (r_hi << lz) | (r_lo >> (64 - lz));
            r_lo <<= lz;
        }
        shift_total = lz;
    }

    int32_t e_res = e_big + 3 - shift_total;
    uint64_t top = r_hi >> 11;
    bool round_bit = (r_hi & 0x400ULL) != 0ULL;
    bool sticky_tail = ((r_hi & 0x3FFULL) != 0ULL) || (r_lo != 0ULL) || (stk != 0ULL);
    if (round_bit && (sticky_tail || ((top & 1ULL) != 0ULL))) {
        ++top;
        if (top == (1ULL << 53)) {
            top >>= 1;
            ++e_res;
        }
    }
    if (e_res <= -1022 || e_res >= 1022) {
        return pure_fma_sf(a, b, c);
    }
    uint64_t m_u = top << 8;
    auto m_out = static_cast<int64_t>(s_res ? (0ULL - m_u) : m_u);
    return ufp64_pure::from_raw(m_out, static_cast<float>(e_res));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_pure
pure_add_fallback(ufp64_pure a, ufp64_pure b) noexcept {
    if (!(fabsf(a.exp) < 1022.0f && fabsf(b.exp) < 1022.0f)) {
        return pure_add_sf(a, b);
    }
    return add_cancelling<ufp64_pure, range_only_pure_add_fallback>(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_pure
pure_fma_fallback(ufp64_pure a, ufp64_pure b, ufp64_pure c) noexcept {
    return fma_exact_int(a, b, c);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_pure
pure_div_fallback(ufp64_pure a, ufp64_pure b) noexcept {
    uint64_t ab = softfloat::from_double(static_cast<double>(a));
    uint64_t bb = softfloat::from_double(static_cast<double>(b));
    return ufp64_pure{softfloat::to_double(softfloat::div(ab, bb))};
}

struct pure_fallback {
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_pure mul(ufp64_pure a, ufp64_pure b) noexcept {
        return pure_mul_fallback(a, b);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_pure add(ufp64_pure a, ufp64_pure b) noexcept {
        return pure_add_fallback(a, b);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_pure
    fma(ufp64_pure a, ufp64_pure b, ufp64_pure c) noexcept {
        return pure_fma_fallback(a, b, c);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_pure div(ufp64_pure a, ufp64_pure b) noexcept {
        return pure_div_fallback(a, b);
    }
};

template <>
struct directed_fallback<ufp64_mode::pure> {
    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64_pure
    mul_dir(ufp64_pure a, ufp64_pure b) noexcept {
        uint64_t ab = softfloat::from_double(static_cast<double>(a));
        uint64_t bb = softfloat::from_double(static_cast<double>(b));
        return ufp64_pure{softfloat::to_double(softfloat::mul<RM>(ab, bb))};
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64_pure
    add_dir(ufp64_pure a, ufp64_pure b) noexcept {
        uint64_t ab = softfloat::from_double(static_cast<double>(a));
        uint64_t bb = softfloat::from_double(static_cast<double>(b));
        return ufp64_pure{softfloat::to_double(softfloat::add<RM>(ab, bb))};
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64_pure
    fma_dir(ufp64_pure a, ufp64_pure b, ufp64_pure c) noexcept {
        uint64_t ab = softfloat::from_double(static_cast<double>(a));
        uint64_t bb = softfloat::from_double(static_cast<double>(b));
        uint64_t cb = softfloat::from_double(static_cast<double>(c));
        return ufp64_pure{softfloat::to_double(softfloat::fma<RM>(ab, bb, cb))};
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64_pure
    div_dir(ufp64_pure a, ufp64_pure b) noexcept {
        uint64_t ab = softfloat::from_double(static_cast<double>(a));
        uint64_t bb = softfloat::from_double(static_cast<double>(b));
        return ufp64_pure{softfloat::to_double(softfloat::div<RM>(ab, bb))};
    }
};

}  // namespace detail::unpacked

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure mul(ufp64_pure a, ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::mul<ufp64_pure, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64_pure{static_cast<double>(a) * static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure sqr(ufp64_pure a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqr<ufp64_pure, detail::unpacked::pure_fallback>(a);
#else
    double d = static_cast<double>(a);
    return ufp64_pure{d * d};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure add(ufp64_pure a, ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add<ufp64_pure, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64_pure{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure sub(ufp64_pure a, ufp64_pure b) noexcept {
    return add(a, -b);
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure add_cancelling(ufp64_pure a, ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add_cancelling<ufp64_pure, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64_pure{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure fma(ufp64_pure a, ufp64_pure b, ufp64_pure c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::fma<ufp64_pure, detail::unpacked::pure_fallback>(a, b, c);
#else
    return ufp64_pure{
        std::fma(static_cast<double>(a), static_cast<double>(b), static_cast<double>(c))
    };
#endif
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_pure fma_presplit(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64_pure c
) noexcept {
    return detail::unpacked::fma_presplit<ufp64_pure, detail::unpacked::pure_fallback>(
        a0, a1, a_exp4, b0, b1, b_exp, c
    );
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure rcp(ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rcp<ufp64_pure, detail::unpacked::pure_fallback>(b);
#else
    return ufp64_pure{1.0 / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure div(ufp64_pure a, ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::div<ufp64_pure, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64_pure{static_cast<double>(a) / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure sqrt(ufp64_pure a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqrt(a);
#else
    return ufp64_pure{std::sqrt(static_cast<double>(a))};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64_pure rsqrt(ufp64_pure a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rsqrt(a);
#else
    return ufp64_pure{1.0 / std::sqrt(static_cast<double>(a))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_UFP64_PURE_CUH
