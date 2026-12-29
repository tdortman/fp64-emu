#ifndef FP64_EMU_UFP64_CUH
#define FP64_EMU_UFP64_CUH

#include <cmath>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/detail/ufp64/add.cuh>
#include <fp64_emu/detail/ufp64/cmp.cuh>
#include <fp64_emu/detail/ufp64/cvt.cuh>
#include <fp64_emu/detail/ufp64/directed.cuh>
#include <fp64_emu/detail/ufp64/divsqrt.cuh>
#include <fp64_emu/detail/ufp64/fma.cuh>
#include <fp64_emu/detail/ufp64/limits.cuh>
#include <fp64_emu/detail/ufp64/mul.cuh>
#include <fp64_emu/detail/ufp64/ops.cuh>
#include <fp64_emu/detail/ufp64/pure_fallback.cuh>
#include <fp64_emu/detail/ufp64/round.cuh>
#include <fp64_emu/detail/ufp64/storage.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>
#include <fp64_emu/detail/ufp64/warp.cuh>

// uFP64: Unpacked binary64 for NVIDIA GPUs (sm_80+), bit-identical to IEEE-754 binary64 (round to
// nearest even) with zero hardware FP64 instructions.
//
// Every operation except rsqrt returns the bits the FP64 instruction would, NaN payloads aside, so
// chains of unpacked operations match native chains, including subnormals and overflow.
// Cold-path fallbacks dispatch out-of-line to pure-integer exact FMA / Berkeley SoftFloat 3e,
// emitting zero FP64 SASS. External memory uses standard IEEE-754 double; loops keep values
// unpacked in three 32-bit registers (m_lo, m_hi, exp).

namespace fp64_emu {

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 mul(ufp64 a, ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::mul<ufp64, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64{static_cast<double>(a) * static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 sqr(ufp64 a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqr<ufp64, detail::unpacked::pure_fallback>(a);
#else
    double d = static_cast<double>(a);
    return ufp64{d * d};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 add(ufp64 a, ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add<ufp64, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 sub(ufp64 a, ufp64 b) noexcept {
    return add(a, -b);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 add_cancelling(ufp64 a, ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::add_cancelling<ufp64, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64{static_cast<double>(a) + static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 fma(ufp64 a, ufp64 b, ufp64 c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::fma<ufp64, detail::unpacked::pure_fallback>(a, b, c);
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
    return detail::unpacked::fma_presplit<ufp64, detail::unpacked::pure_fallback>(
        a0, a1, a_exp4, b0, b1, b_exp, c
    );
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64 fma_presplit_fast(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64 c,
    bool& cold
) noexcept {
    return detail::unpacked::fma_presplit_fast<ufp64>(a0, a1, a_exp4, b0, b1, b_exp, c, cold);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64 fma_presplit_fallback(
    int32_t a0,
    int32_t a1,
    float a_exp4,
    int32_t b0,
    int32_t b1,
    float b_exp,
    ufp64 c
) noexcept {
    return detail::unpacked::fma_presplit_fallback<ufp64, detail::unpacked::pure_fallback>(
        a0, a1, a_exp4, b0, b1, b_exp, c
    );
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 rcp(ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rcp<ufp64, detail::unpacked::pure_fallback>(b);
#else
    return ufp64{1.0 / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 div(ufp64 a, ufp64 b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::div<ufp64, detail::unpacked::pure_fallback>(a, b);
#else
    return ufp64{static_cast<double>(a) / static_cast<double>(b)};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 sqrt(ufp64 a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::sqrt(a);
#else
    return ufp64{std::sqrt(static_cast<double>(a))};
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64 rsqrt(ufp64 a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::unpacked::rsqrt(a);
#else
    return ufp64{1.0 / std::sqrt(static_cast<double>(a))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_UFP64_CUH
