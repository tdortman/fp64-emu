#ifndef FP64_EMU_DETAIL_UFP64_TYPES_CUH
#define FP64_EMU_DETAIL_UFP64_TYPES_CUH

#include <cstdint>
#include <limits>
#include <type_traits>

#include <fp64_emu/detail/config.cuh>

namespace fp64_emu {

enum class ufp64_mode {
    pure,
    native_fallback,
    fast,
};

namespace detail::unpacked {

inline constexpr int64_t kOne = 1LL << 60;
inline constexpr float kInf = std::numeric_limits<float>::infinity();
inline constexpr float kNaN = std::numeric_limits<float>::quiet_NaN();

template <typename T>
concept integral_not_bool = std::is_integral_v<T> && !std::is_same_v<T, bool>;

template <typename T>
concept ufp64_scalar =
    std::is_same_v<T, double> || std::is_same_v<T, float> || integral_not_bool<T>;

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U fmin(U a, U b) noexcept;

template <typename U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U fmax(U a, U b) noexcept;

}  // namespace detail::unpacked

// Unpacked binary64 representation: value = m * 2^(exp - 60), with |m| in [2^60, 2^61].
// Zero has exp = -Inf, Inf has exp = +Inf, NaN has exp = NaN; zero and Inf keep a normalised
// mantissa as their sign carrier (including -0.0).
// External memory uses IEEE-754 double; loops keep values unpacked in (m_lo, m_hi, exp).
template <ufp64_mode Mode>
struct basic_ufp64 {
    int64_t m;
    float exp;

    static constexpr ufp64_mode mode = Mode;
    static constexpr int64_t one_mantissa = detail::unpacked::kOne;

    basic_ufp64() = default;
    basic_ufp64(const basic_ufp64&) = default;
    basic_ufp64(basic_ufp64&&) = default;
    basic_ufp64& operator=(const basic_ufp64&) = default;
    basic_ufp64& operator=(basic_ufp64&&) = default;
    ~basic_ufp64() = default;

    FP64_EMU_NODISCARD static FP64_EMU_HOST_DEVICE constexpr basic_ufp64
    from_raw(int64_t mantissa, float exponent) noexcept {
        return basic_ufp64(mantissa, exponent);
    }

    // Branch-free unpack for normal and zero IEEE-754 doubles (flushes subnormals to signed zero).
    FP64_EMU_NODISCARD static FP64_EMU_DEVICE basic_ufp64 from_double_ftz(double x) noexcept;

    FP64_EMU_HOST_DEVICE explicit basic_ufp64(double x) noexcept;
    FP64_EMU_HOST_DEVICE explicit basic_ufp64(float x) noexcept;

    template <detail::unpacked::integral_not_bool Int>
    FP64_EMU_HOST_DEVICE explicit basic_ufp64(Int x) noexcept;

    template <ufp64_mode OtherMode>
        requires(OtherMode != Mode)
    FP64_EMU_HOST_DEVICE explicit basic_ufp64(basic_ufp64<OtherMode> other) noexcept;

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE explicit operator double() const noexcept;
    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE explicit operator float() const noexcept;
    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE explicit operator bool() const noexcept;

    template <detail::unpacked::integral_not_bool Int>
    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE explicit operator Int() const noexcept;

    // Hidden-friend ADL overloads match CUDA's min/max without shadowing ::min/::max for integers.
    FP64_EMU_NODISCARD friend FP64_EMU_HOST_DEVICE basic_ufp64
    min(basic_ufp64 a, basic_ufp64 b) noexcept {
        return detail::unpacked::fmin(a, b);
    }

    FP64_EMU_NODISCARD friend FP64_EMU_HOST_DEVICE basic_ufp64
    max(basic_ufp64 a, basic_ufp64 b) noexcept {
        return detail::unpacked::fmax(a, b);
    }

   private:
    FP64_EMU_HOST_DEVICE constexpr basic_ufp64(int64_t mantissa, float exponent) noexcept
        : m(mantissa), exp(exponent) {}
};

using ufp64 = basic_ufp64<ufp64_mode::pure>;
using ufp64_native = basic_ufp64<ufp64_mode::native_fallback>;
using ufp64_fast = basic_ufp64<ufp64_mode::fast>;

static_assert(sizeof(ufp64) == 16);
static_assert(alignof(ufp64) == 8);
static_assert(std::is_trivially_copyable_v<ufp64>);
static_assert(std::is_trivially_default_constructible_v<ufp64>);
static_assert(std::is_standard_layout_v<ufp64>);

static_assert(sizeof(ufp64_native) == 16);
static_assert(alignof(ufp64_native) == 8);
static_assert(std::is_trivially_copyable_v<ufp64_native>);
static_assert(std::is_trivially_default_constructible_v<ufp64_native>);
static_assert(std::is_standard_layout_v<ufp64_native>);

static_assert(sizeof(ufp64_fast) == 16);
static_assert(alignof(ufp64_fast) == 8);
static_assert(std::is_trivially_copyable_v<ufp64_fast>);
static_assert(std::is_trivially_default_constructible_v<ufp64_fast>);
static_assert(std::is_standard_layout_v<ufp64_fast>);
static_assert(!std::is_constructible_v<ufp64, int64_t, float>);
static_assert(!std::is_constructible_v<ufp64_native, int64_t, float>);
static_assert(!std::is_constructible_v<ufp64_fast, int64_t, float>);
static_assert(!std::is_convertible_v<ufp64, double>);
static_assert(!std::is_convertible_v<ufp64_native, double>);
static_assert(!std::is_convertible_v<ufp64_fast, double>);

namespace detail::unpacked {

template <typename T>
inline constexpr bool is_ufp64_v = false;
template <ufp64_mode Mode>
inline constexpr bool is_ufp64_v<basic_ufp64<Mode>> = true;

template <typename T>
inline constexpr bool is_exact_v = false;
template <>
inline constexpr bool is_exact_v<ufp64> = true;
template <>
inline constexpr bool is_exact_v<ufp64_native> = true;

template <typename T>
inline constexpr bool is_pure_v = false;
template <>
inline constexpr bool is_pure_v<ufp64> = true;

template <typename A, typename B, typename C>
struct common_ufp64 {
    using type = std::conditional_t<is_ufp64_v<A>, A, std::conditional_t<is_ufp64_v<B>, B, C>>;
};

template <typename A, typename B, typename C>
using common_ufp64_t = typename common_ufp64<A, B, C>::type;

template <typename T, typename U>
concept same_or_scalar = std::is_same_v<T, U> || ufp64_scalar<T>;

template <typename A, typename B, typename C>
concept mixed_ufp64_ternary =
    (is_ufp64_v<A> || is_ufp64_v<B> || is_ufp64_v<C>) &&
    !(std::is_same_v<A, B> && std::is_same_v<B, C>) && same_or_scalar<A, common_ufp64_t<A, B, C>> &&
    same_or_scalar<B, common_ufp64_t<A, B, C>> && same_or_scalar<C, common_ufp64_t<A, B, C>>;

}  // namespace detail::unpacked

template <typename T>
concept ufp64_like = detail::unpacked::is_ufp64_v<T>;

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_TYPES_CUH
