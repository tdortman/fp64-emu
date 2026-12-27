#ifndef FP64_EMU_EXPERIMENTAL_DETAIL_NATIVE_FALLBACK_CUH
#define FP64_EMU_EXPERIMENTAL_DETAIL_NATIVE_FALLBACK_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/detail/ufp64/directed.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

namespace fp64_emu {

namespace detail::unpacked {

// Cold-path IEEE-754 fallbacks kept out of line so large loops stay compact in L1I.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_native
mul_fallback(ufp64_native a, ufp64_native b) noexcept {
    return ufp64_native{__dmul_rn(static_cast<double>(a), static_cast<double>(b))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_native
add_fallback(ufp64_native a, ufp64_native b) noexcept {
    return ufp64_native{__dadd_rn(static_cast<double>(a), static_cast<double>(b))};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_native
fma_fallback(ufp64_native a, ufp64_native b, ufp64_native c) noexcept {
    return ufp64_native{
        __fma_rn(static_cast<double>(a), static_cast<double>(b), static_cast<double>(c))
    };
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_native
div_fallback(ufp64_native a, ufp64_native b) noexcept {
    return ufp64_native{__ddiv_rn(static_cast<double>(a), static_cast<double>(b))};
}

struct native_fallback {
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_native
    mul(ufp64_native a, ufp64_native b) noexcept {
        return mul_fallback(a, b);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_native
    add(ufp64_native a, ufp64_native b) noexcept {
        return add_fallback(a, b);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_native
    fma(ufp64_native a, ufp64_native b, ufp64_native c) noexcept {
        return fma_fallback(a, b, c);
    }

    FP64_EMU_NODISCARD static FP64_EMU_DEVICE ufp64_native
    div(ufp64_native a, ufp64_native b) noexcept {
        return div_fallback(a, b);
    }
};

template <>
struct directed_fallback<ufp64_mode::native_fallback> {
    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64_native
    mul_dir(ufp64_native a, ufp64_native b) noexcept {
        auto da = static_cast<double>(a);
        auto db = static_cast<double>(b);
        if constexpr (RM == softfloat::round_mode::rz) {
            return ufp64_native{__dmul_rz(da, db)};
        } else if constexpr (RM == softfloat::round_mode::rd) {
            return ufp64_native{__dmul_rd(da, db)};
        } else {
            return ufp64_native{__dmul_ru(da, db)};
        }
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64_native
    add_dir(ufp64_native a, ufp64_native b) noexcept {
        auto da = static_cast<double>(a);
        auto db = static_cast<double>(b);
        if constexpr (RM == softfloat::round_mode::rz) {
            return ufp64_native{__dadd_rz(da, db)};
        } else if constexpr (RM == softfloat::round_mode::rd) {
            return ufp64_native{__dadd_rd(da, db)};
        } else {
            return ufp64_native{__dadd_ru(da, db)};
        }
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64_native
    fma_dir(ufp64_native a, ufp64_native b, ufp64_native c) noexcept {
        auto da = static_cast<double>(a);
        auto db = static_cast<double>(b);
        auto dc = static_cast<double>(c);
        if constexpr (RM == softfloat::round_mode::rz) {
            return ufp64_native{__fma_rz(da, db, dc)};
        } else if constexpr (RM == softfloat::round_mode::rd) {
            return ufp64_native{__fma_rd(da, db, dc)};
        } else {
            return ufp64_native{__fma_ru(da, db, dc)};
        }
    }

    template <softfloat::round_mode RM>
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE_NOINLINE ufp64_native
    div_dir(ufp64_native a, ufp64_native b) noexcept {
        auto da = static_cast<double>(a);
        auto db = static_cast<double>(b);
        if constexpr (RM == softfloat::round_mode::rz) {
            return ufp64_native{__ddiv_rz(da, db)};
        } else if constexpr (RM == softfloat::round_mode::rd) {
            return ufp64_native{__ddiv_rd(da, db)};
        } else {
            return ufp64_native{__ddiv_ru(da, db)};
        }
    }
};

}  // namespace detail::unpacked

}  // namespace fp64_emu

#endif  // FP64_EMU_EXPERIMENTAL_DETAIL_NATIVE_FALLBACK_CUH
