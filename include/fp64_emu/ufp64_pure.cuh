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
#include "detail/ufp64/pure_fallback.cuh"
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

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure mul(ufp64_pure a, ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::mul<ufp64_pure, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64_pure{static_cast<double>(a) * static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure sqr(ufp64_pure a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqr<ufp64_pure, detail::unpacked::pure_fallback>(a);
#else
    double d = static_cast<double>(a);
    return ufp64_pure{d * d};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure add(ufp64_pure a, ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add<ufp64_pure, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64_pure{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure sub(ufp64_pure a, ufp64_pure b) noexcept {
    return add(a, -b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure
add_cancelling(ufp64_pure a, ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add_cancelling<ufp64_pure, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64_pure{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure
fma(ufp64_pure a, ufp64_pure b, ufp64_pure c) noexcept {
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

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_pure fma_presplit_fast(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64_pure c,
    bool& cold
) noexcept {
    return detail::unpacked::fma_presplit_fast<ufp64_pure>(a0, a1, a_exp4, b0, b1, b_exp, c, cold);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_pure fma_presplit_fallback(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64_pure c
) noexcept {
    return detail::unpacked::fma_presplit_fallback<ufp64_pure, detail::unpacked::pure_fallback>(
        a0, a1, a_exp4, b0, b1, b_exp, c
    );
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure rcp(ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rcp<ufp64_pure, detail::unpacked::pure_fallback>(b);
#else
    return ufp64_pure{1.0 / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure div(ufp64_pure a, ufp64_pure b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::div<ufp64_pure, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64_pure{static_cast<double>(a) / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure sqrt(ufp64_pure a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqrt(a);
#else
    return ufp64_pure{std::sqrt(static_cast<double>(a))};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure rsqrt(ufp64_pure a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rsqrt(a);
#else
    return ufp64_pure{1.0 / std::sqrt(static_cast<double>(a))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_UFP64_PURE_CUH
