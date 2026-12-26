#ifndef FP64_EMU_UFP64_CUH
#define FP64_EMU_UFP64_CUH

#include <cmath>

#include "detail/config.cuh"
#include "detail/ptx.cuh"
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

// uFP64: Unpacked binary64 for sm_120, bit-identical to native FP64 (round to nearest even).
//
// Every operation except rsqrt returns the bits the FP64 instruction would, NaN payloads aside, so
// chains of unpacked operations match native chains, including subnormals and overflow.
//
// Representation: value = m * 2^(exp - 60), with |m| in [2^60, 2^61] and the low 8 bits of m zero,
// so m holds exactly the 53-bit significand. Subnormals are normalised and have more trailing
// zeros.
//
// The exponent is an integer held in an FP32 register, so the special values are the FP32 ones and
// FP32 addition implements the IEEE-754 rules for them without any test in the integer pipe:
//   - Zero: exp = -Inf, Inf: exp = +Inf, NaN: exp = NaN (mantissa ignored).
//   - Zero and Inf keep a normalised mantissa as their sign, including -0.0.
//
// Each operation resolves the common case in integers and hands results outside the normal range,
// and the few roundings its integers cannot decide, to the FP64 instruction itself.
// External memory uses standard IEEE-754 double; loops keep values unpacked
// in three 32-bit registers (m_lo, m_hi, exp).

namespace fp64_emu {

namespace detail::unpacked {

// Cold-path IEEE-754 fallbacks kept out of line so large loops stay compact in L1I.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 mul_fallback(ufp64 a, ufp64 b) noexcept {
    return ufp64{__dmul_rn(static_cast<double>(a), static_cast<double>(b))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 add_fallback(ufp64 a, ufp64 b) noexcept {
    return ufp64{__dadd_rn(static_cast<double>(a), static_cast<double>(b))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 fma_fallback(ufp64 a, ufp64 b, ufp64 c) noexcept {
    return ufp64{__fma_rn(static_cast<double>(a), static_cast<double>(b), static_cast<double>(c))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64 div_fallback(ufp64 a, ufp64 b) noexcept {
    return ufp64{__ddiv_rn(static_cast<double>(a), static_cast<double>(b))};
}

struct native_fallback {
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 mul(ufp64 a, ufp64 b) noexcept {
        return mul_fallback(a, b);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 add(ufp64 a, ufp64 b) noexcept {
        return add_fallback(a, b);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 fma(ufp64 a, ufp64 b, ufp64 c) noexcept {
        return fma_fallback(a, b, c);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64 div(ufp64 a, ufp64 b) noexcept {
        return div_fallback(a, b);
    }
};

template <>
struct directed_fallback<ufp64_mode::exact> {
    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64 mul_dir(ufp64 a, ufp64 b) noexcept {
        auto da = static_cast<double>(a);
        auto db = static_cast<double>(b);
        if constexpr (RM == softfloat::round_mode::rz) {
            return ufp64{__dmul_rz(da, db)};
        } else if constexpr (RM == softfloat::round_mode::rd) {
            return ufp64{__dmul_rd(da, db)};
        } else {
            return ufp64{__dmul_ru(da, db)};
        }
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64 add_dir(ufp64 a, ufp64 b) noexcept {
        auto da = static_cast<double>(a);
        auto db = static_cast<double>(b);
        if constexpr (RM == softfloat::round_mode::rz) {
            return ufp64{__dadd_rz(da, db)};
        } else if constexpr (RM == softfloat::round_mode::rd) {
            return ufp64{__dadd_rd(da, db)};
        } else {
            return ufp64{__dadd_ru(da, db)};
        }
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64
    fma_dir(ufp64 a, ufp64 b, ufp64 c) noexcept {
        auto da = static_cast<double>(a);
        auto db = static_cast<double>(b);
        auto dc = static_cast<double>(c);
        if constexpr (RM == softfloat::round_mode::rz) {
            return ufp64{__fma_rz(da, db, dc)};
        } else if constexpr (RM == softfloat::round_mode::rd) {
            return ufp64{__fma_rd(da, db, dc)};
        } else {
            return ufp64{__fma_ru(da, db, dc)};
        }
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64 div_dir(ufp64 a, ufp64 b) noexcept {
        auto da = static_cast<double>(a);
        auto db = static_cast<double>(b);
        if constexpr (RM == softfloat::round_mode::rz) {
            return ufp64{__ddiv_rz(da, db)};
        } else if constexpr (RM == softfloat::round_mode::rd) {
            return ufp64{__ddiv_rd(da, db)};
        } else {
            return ufp64{__ddiv_ru(da, db)};
        }
    }
};

}  // namespace detail::unpacked

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 mul(ufp64 a, ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::mul<ufp64, detail::unpacked::native_fallback>(a, b);
#else
    return ufp64{static_cast<double>(a) * static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 sqr(ufp64 a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqr<ufp64, detail::unpacked::native_fallback>(a);
#else
    double d = static_cast<double>(a);
    return ufp64{d * d};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 add(ufp64 a, ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add<ufp64, detail::unpacked::native_fallback>(a, b);
#else
    return ufp64{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 sub(ufp64 a, ufp64 b) noexcept {
    return add(a, -b);
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 add_cancelling(ufp64 a, ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add_cancelling<ufp64, detail::unpacked::native_fallback>(a, b);
#else
    return ufp64{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 fma(ufp64 a, ufp64 b, ufp64 c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::fma<ufp64, detail::unpacked::native_fallback>(a, b, c);
#else
    return ufp64{std::fma(static_cast<double>(a), static_cast<double>(b), static_cast<double>(c))};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64 fma_presplit(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64 c
) noexcept {
    return detail::unpacked::fma_presplit<ufp64, detail::unpacked::native_fallback>(
        a0, a1, a_exp4, b0, b1, b_exp, c
    );
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 rcp(ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rcp<ufp64, detail::unpacked::native_fallback>(b);
#else
    return ufp64{1.0 / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 div(ufp64 a, ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::div<ufp64, detail::unpacked::native_fallback>(a, b);
#else
    return ufp64{static_cast<double>(a) / static_cast<double>(b)};
#endif
}

// Within 1 ULP, not always correctly rounded.
FP64_EMU_NODISCARD FP64_EMU_HD ufp64 rsqrt(ufp64 a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rsqrt(a);
#else
    return ufp64{1.0 / std::sqrt(static_cast<double>(a))};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HD ufp64 sqrt(ufp64 a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqrt(a);
#else
    return ufp64{std::sqrt(static_cast<double>(a))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_UFP64_CUH
