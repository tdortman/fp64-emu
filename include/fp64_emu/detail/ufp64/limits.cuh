#ifndef FP64_EMU_DETAIL_UFP64_LIMITS_CUH
#define FP64_EMU_DETAIL_UFP64_LIMITS_CUH

#include <limits>

#if defined(__CUDACC__) && defined(__has_include)
    #if __has_include(<cuda/std/limits>)
        #include <cuda/std/limits>
        #define FP64_EMU_HAS_CUDA_STD_LIMITS 1
    #endif
#endif

#include "../config.cuh"
#include "types.cuh"

namespace fp64_emu::detail::unpacked {

template <
    ufp64_mode Mode,
    typename DenormStyle = std::float_denorm_style,
    DenormStyle DenormVal = std::denorm_present,
    typename RoundStyle = std::float_round_style,
    RoundStyle RoundVal = std::round_to_nearest>
class numeric_limits_base {
   private:
    static constexpr bool is_exact_mode = (Mode != ufp64_mode::fast);

   public:
    using type = basic_ufp64<Mode>;

    static constexpr bool is_specialized = true;
    static constexpr bool is_signed = true;
    static constexpr bool is_integer = false;
    static constexpr bool is_exact = false;
    static constexpr int radix = 2;

    static constexpr int digits = 53;
    static constexpr int digits10 = 15;
    static constexpr int max_digits10 = 17;

    static constexpr int min_exponent = -1021;
    static constexpr int min_exponent10 = -307;
    static constexpr int max_exponent = 1024;
    static constexpr int max_exponent10 = 308;

    static constexpr bool has_infinity = true;
    static constexpr bool has_quiet_NaN = true;
    static constexpr bool has_signaling_NaN = false;
    static constexpr DenormStyle has_denorm = DenormVal;
    static constexpr bool has_denorm_loss = false;

    static constexpr bool is_iec559 = is_exact_mode;
    static constexpr bool is_bounded = true;
    static constexpr bool is_modulo = false;
    static constexpr bool traps = false;
    static constexpr bool tinyness_before = false;
    static constexpr RoundStyle round_style = RoundVal;

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type min() noexcept {
        return type::from_raw(kOne, -1022.0f);
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type max() noexcept {
        return type::from_raw(0x1FFFFFFFFFFFFF00LL, 1023.0f);
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type lowest() noexcept {
        return type::from_raw(-0x1FFFFFFFFFFFFF00LL, 1023.0f);
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type epsilon() noexcept {
        return type::from_raw(kOne, -52.0f);
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type round_error() noexcept {
        return type::from_raw(kOne, is_exact_mode ? -1.0f : 0.0f);
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type infinity() noexcept {
        return type::from_raw(kOne, kInf);
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type quiet_NaN() noexcept {
        return type::from_raw(kOne, kNaN);
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type signaling_NaN() noexcept {
        return type::from_raw(kOne, kNaN);
    }

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr type denorm_min() noexcept {
        return type::from_raw(kOne, -1074.0f);
    }
};

}  // namespace fp64_emu::detail::unpacked

namespace std {

template <>
class numeric_limits<fp64_emu::ufp64>
    : public fp64_emu::detail::unpacked::numeric_limits_base<fp64_emu::ufp64_mode::exact> {};

template <>
class numeric_limits<fp64_emu::ufp64_pure>
    : public fp64_emu::detail::unpacked::numeric_limits_base<fp64_emu::ufp64_mode::pure> {};

template <>
class numeric_limits<fp64_emu::ufp64_fast>
    : public fp64_emu::detail::unpacked::numeric_limits_base<fp64_emu::ufp64_mode::fast> {};

}  // namespace std

#if defined(FP64_EMU_HAS_CUDA_STD_LIMITS)
    #if defined(_CCCL_BEGIN_NAMESPACE_CUDA_STD)
_CCCL_BEGIN_NAMESPACE_CUDA_STD
    #elif defined(_LIBCUDACXX_BEGIN_NAMESPACE_STD)
_LIBCUDACXX_BEGIN_NAMESPACE_STD
    #endif

    #if defined(_CCCL_BEGIN_NAMESPACE_CUDA_STD) || defined(_LIBCUDACXX_BEGIN_NAMESPACE_STD)
template <>
class numeric_limits<fp64_emu::ufp64> : public fp64_emu::detail::unpacked::numeric_limits_base<
                                            fp64_emu::ufp64_mode::exact,
                                            float_denorm_style,
                                            denorm_present,
                                            float_round_style,
                                            round_to_nearest> {};

template <>
class numeric_limits<fp64_emu::ufp64_pure> : public fp64_emu::detail::unpacked::numeric_limits_base<
                                                 fp64_emu::ufp64_mode::pure,
                                                 float_denorm_style,
                                                 denorm_present,
                                                 float_round_style,
                                                 round_to_nearest> {};

template <>
class numeric_limits<fp64_emu::ufp64_fast> : public fp64_emu::detail::unpacked::numeric_limits_base<
                                                 fp64_emu::ufp64_mode::fast,
                                                 float_denorm_style,
                                                 denorm_present,
                                                 float_round_style,
                                                 round_to_nearest> {};
    #endif

    #if defined(_CCCL_END_NAMESPACE_CUDA_STD)
_CCCL_END_NAMESPACE_CUDA_STD
    #elif defined(_LIBCUDACXX_END_NAMESPACE_STD)
_LIBCUDACXX_END_NAMESPACE_STD
    #endif
    #undef FP64_EMU_HAS_CUDA_STD_LIMITS
#endif

#endif  // FP64_EMU_DETAIL_UFP64_LIMITS_CUH
