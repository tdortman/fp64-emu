#ifndef FP64_EMU_DETAIL_MATH_CR_CUH
#define FP64_EMU_DETAIL_MATH_CR_CUH

#ifndef FP64_EMU_MATH_CUH
    #include <fp64_emu/math.cuh>
#endif

// Compatibility aliases: all 33 math functions in <fp64_emu/math.cuh> are now correctly rounded
// IEEE-754 RNE (0.5 ULP, zero FP64 SASS, bit-identical across host and device).

namespace fp64_emu {

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_exp(T x) noexcept {
    return exp(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_exp2(T x) noexcept {
    return exp2(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_log(T x) noexcept {
    return log(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_log2(T x) noexcept {
    return log2(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_log10(T x) noexcept {
    return log10(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_sin(T x) noexcept {
    return sin(x);
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_cos(T x) noexcept {
    return cos(x);
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_CR_CUH
