#ifndef FP64_EMU_UFP64_FAST_CUH
#define FP64_EMU_UFP64_FAST_CUH

#include <cmath>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/add.cuh>
#include <fp64_emu/detail/ufp64/cmp.cuh>
#include <fp64_emu/detail/ufp64/cvt.cuh>
#include <fp64_emu/detail/ufp64/divsqrt.cuh>
#include <fp64_emu/detail/ufp64/fma.cuh>
#include <fp64_emu/detail/ufp64/limits.cuh>
#include <fp64_emu/detail/ufp64/mul.cuh>
#include <fp64_emu/detail/ufp64/ops.cuh>
#include <fp64_emu/detail/ufp64/round.cuh>
#include <fp64_emu/detail/ufp64/storage.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>
#include <fp64_emu/detail/ufp64/warp.cuh>

// uFP64-fast: uFP64 without per-operation rounding, for speed over bit-exactness.
//
// Operations have the same names as for ufp64, overloaded on this type, so a kernel templated on
// ufp64_like U can use either. The mantissa keeps 61 bits, 8 more than binary64, and only
// static_cast<double>(x) rounds. A single operation is within 1 ULP of native FP64, or 2 ULP for
// fma. Chains do not reproduce native bits.
//
// Representation: as ufp64, with |m| anywhere in [2^60, 2^61], give or take a few LSB after sqrt
// and rsqrt. Zero, Inf, and NaN follow IEEE-754 through the FP32 exponent, signed zeros included.
// Overflow and underflow happen only when converting to double; exponents are exact for
// |exp| < 2^22.

namespace fp64_emu {

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast mul(ufp64_fast a, ufp64_fast b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::mul_fast(a, b);
#else
    return ufp64_fast{static_cast<double>(a) * static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast add(ufp64_fast a, ufp64_fast b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add_fast(a, b);
#else
    return ufp64_fast{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast
add_cancelling(ufp64_fast a, ufp64_fast b) noexcept {
    return add(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast sub(ufp64_fast a, ufp64_fast b) noexcept {
    return add(a, -b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast
fma(ufp64_fast a, ufp64_fast b, ufp64_fast c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::fma_fast(a, b, c);
#else
    return ufp64_fast{
        std::fma(static_cast<double>(a), static_cast<double>(b), static_cast<double>(c))
    };
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast sqr(ufp64_fast a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqr_fast(a);
#else
    double d = static_cast<double>(a);
    return ufp64_fast{d * d};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast rcp(ufp64_fast b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rcp_fast(b);
#else
    return ufp64_fast{1.0 / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast div(ufp64_fast a, ufp64_fast b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::div_fast(a, b);
#else
    return ufp64_fast{static_cast<double>(a) / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast rsqrt(ufp64_fast a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rsqrt_fast(a);
#else
    return ufp64_fast{1.0 / std::sqrt(static_cast<double>(a))};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_fast sqrt(ufp64_fast a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqrt_fast(a);
#else
    return ufp64_fast{std::sqrt(static_cast<double>(a))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_UFP64_FAST_CUH
