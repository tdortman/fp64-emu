#ifndef FP64_EMU_EXPERIMENTAL_UFP64_NATIVE_CUH
#define FP64_EMU_EXPERIMENTAL_UFP64_NATIVE_CUH

#include <cmath>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/add.cuh>
#include <fp64_emu/detail/ufp64/cmp.cuh>
#include <fp64_emu/detail/ufp64/cvt.cuh>
#include <fp64_emu/detail/ufp64/directed.cuh>
#include <fp64_emu/detail/ufp64/divsqrt.cuh>
#include <fp64_emu/detail/ufp64/fma.cuh>
#include <fp64_emu/detail/ufp64/limits.cuh>
#include <fp64_emu/detail/ufp64/mul.cuh>
#include <fp64_emu/detail/ufp64/ops.cuh>
#include <fp64_emu/detail/ufp64/round.cuh>
#include <fp64_emu/detail/ufp64/storage.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>
#include <fp64_emu/detail/ufp64/warp.cuh>

#include "detail/native_fallback.cuh"

// Experimental ablation variant of uFP64 whose out-of-line cold-path fallbacks dispatch to
// hardware FP64 instructions (__dmul_rn / __dadd_rn / __fma_rn / __ddiv_rn) instead of pure
// SoftFloat 3e. The default public <fp64_emu/ufp64.cuh> is zero-FP64-SASS pure emulation.

namespace fp64_emu {

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native mul(ufp64_native a, ufp64_native b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::mul<ufp64_native, detail::unpacked::native_fallback>(a, b);
#else
    return ufp64_native{static_cast<double>(a) * static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native sqr(ufp64_native a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqr<ufp64_native, detail::unpacked::native_fallback>(a);
#else
    double d = static_cast<double>(a);
    return ufp64_native{d * d};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native add(ufp64_native a, ufp64_native b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add<ufp64_native, detail::unpacked::native_fallback>(a, b);
#else
    return ufp64_native{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native sub(ufp64_native a, ufp64_native b) noexcept {
    return add(a, -b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native
add_cancelling(ufp64_native a, ufp64_native b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add_cancelling<ufp64_native, detail::unpacked::native_fallback>(a, b);
#else
    return ufp64_native{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native
fma(ufp64_native a, ufp64_native b, ufp64_native c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::fma<ufp64_native, detail::unpacked::native_fallback>(a, b, c);
#else
    return ufp64_native{
        std::fma(static_cast<double>(a), static_cast<double>(b), static_cast<double>(c))
    };
#endif
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_native fma_presplit(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64_native c
) noexcept {
    return detail::unpacked::fma_presplit<ufp64_native, detail::unpacked::native_fallback>(
        a0, a1, a_exp4, b0, b1, b_exp, c
    );
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_native fma_presplit_fast(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64_native c,
    bool& cold
) noexcept {
    return detail::unpacked::fma_presplit_fast<ufp64_native>(
        a0, a1, a_exp4, b0, b1, b_exp, c, cold
    );
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_native fma_presplit_fallback(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64_native c
) noexcept {
    return detail::unpacked::fma_presplit_fallback<ufp64_native, detail::unpacked::native_fallback>(
        a0, a1, a_exp4, b0, b1, b_exp, c
    );
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native rcp(ufp64_native b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rcp<ufp64_native, detail::unpacked::native_fallback>(b);
#else
    return ufp64_native{1.0 / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native div(ufp64_native a, ufp64_native b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::div<ufp64_native, detail::unpacked::native_fallback>(a, b);
#else
    return ufp64_native{static_cast<double>(a) / static_cast<double>(b)};
#endif
}

// Within 1 ULP, not always correctly rounded.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native rsqrt(ufp64_native a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rsqrt(a);
#else
    return ufp64_native{1.0 / std::sqrt(static_cast<double>(a))};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_native sqrt(ufp64_native a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqrt(a);
#else
    return ufp64_native{std::sqrt(static_cast<double>(a))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_EXPERIMENTAL_UFP64_NATIVE_CUH
