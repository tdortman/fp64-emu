#ifndef FP64_EMU_DETAIL_UFP64_NATIVE_FALLBACK_CUH
#define FP64_EMU_DETAIL_UFP64_NATIVE_FALLBACK_CUH

#include "../config.cuh"
#include "../softfloat_f64.cuh"
#include "directed.cuh"
#include "types.cuh"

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

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_NATIVE_FALLBACK_CUH
