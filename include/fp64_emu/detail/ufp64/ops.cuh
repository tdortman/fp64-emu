#ifndef FP64_EMU_DETAIL_UFP64_OPS_CUH
#define FP64_EMU_DETAIL_UFP64_OPS_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ufp64/cmp.cuh>
#include <fp64_emu/detail/ufp64/cvt.cuh>
#include <fp64_emu/detail/ufp64/limits.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

// Arithmetic operator templates and mixed-scalar overloads for basic_ufp64<Mode>. Operators
// delegate via unqualified ADL to the mode-specific add/sub/mul/div/fma overloads supplied by
// ufp64.cuh (default pure mode), ufp64_native.cuh, or ufp64_fast.cuh, keeping this header acyclic.

namespace fp64_emu {

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode>
operator+(basic_ufp64<Mode> a, basic_ufp64<Mode> b) noexcept {
    return add(a, b);
}

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode>
operator-(basic_ufp64<Mode> a, basic_ufp64<Mode> b) noexcept {
    return sub(a, b);
}

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode>
operator*(basic_ufp64<Mode> a, basic_ufp64<Mode> b) noexcept {
    return mul(a, b);
}

template <ufp64_mode Mode>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE basic_ufp64<Mode>
operator/(basic_ufp64<Mode> a, basic_ufp64<Mode> b) noexcept {
    return div(a, b);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U operator+(U a, S b) noexcept {
    return add(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U operator+(S a, U b) noexcept {
    return add(U{a}, b);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U operator-(U a, S b) noexcept {
    return sub(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U operator-(S a, U b) noexcept {
    return sub(U{a}, b);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U operator*(U a, S b) noexcept {
    return mul(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U operator*(S a, U b) noexcept {
    return mul(U{a}, b);
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U operator/(U a, S b) noexcept {
    return div(a, U{b});
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U operator/(S a, U b) noexcept {
    return div(U{a}, b);
}

template <ufp64_mode Mode>
FP64_EMU_HOST_DEVICE basic_ufp64<Mode>&
operator+=(basic_ufp64<Mode>& a, basic_ufp64<Mode> b) noexcept {
    a = add(a, b);
    return a;
}

template <ufp64_mode Mode>
FP64_EMU_HOST_DEVICE basic_ufp64<Mode>&
operator-=(basic_ufp64<Mode>& a, basic_ufp64<Mode> b) noexcept {
    a = sub(a, b);
    return a;
}

template <ufp64_mode Mode>
FP64_EMU_HOST_DEVICE basic_ufp64<Mode>&
operator*=(basic_ufp64<Mode>& a, basic_ufp64<Mode> b) noexcept {
    a = mul(a, b);
    return a;
}

template <ufp64_mode Mode>
FP64_EMU_HOST_DEVICE basic_ufp64<Mode>&
operator/=(basic_ufp64<Mode>& a, basic_ufp64<Mode> b) noexcept {
    a = div(a, b);
    return a;
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_HOST_DEVICE U& operator+=(U& a, S b) noexcept {
    a = add(a, U{b});
    return a;
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_HOST_DEVICE U& operator-=(U& a, S b) noexcept {
    a = sub(a, U{b});
    return a;
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_HOST_DEVICE U& operator*=(U& a, S b) noexcept {
    a = mul(a, U{b});
    return a;
}

template <ufp64_like U, detail::unpacked::ufp64_scalar S>
FP64_EMU_HOST_DEVICE U& operator/=(U& a, S b) noexcept {
    a = div(a, U{b});
    return a;
}

template <ufp64_like U>
FP64_EMU_HOST_DEVICE U& operator++(U& a) noexcept {
    a = add(a, U::from_raw(detail::unpacked::kOne, 0.0f));
    return a;
}

template <ufp64_like U>
FP64_EMU_HOST_DEVICE U operator++(U& a, int) noexcept {
    U prev = a;
    a = add(a, U::from_raw(detail::unpacked::kOne, 0.0f));
    return prev;
}

template <ufp64_like U>
FP64_EMU_HOST_DEVICE U& operator--(U& a) noexcept {
    a = sub(a, U::from_raw(detail::unpacked::kOne, 0.0f));
    return a;
}

template <ufp64_like U>
FP64_EMU_HOST_DEVICE U operator--(U& a, int) noexcept {
    U prev = a;
    a = sub(a, U::from_raw(detail::unpacked::kOne, 0.0f));
    return prev;
}

template <typename A, typename B, typename C>
    requires detail::unpacked::mixed_ufp64_ternary<A, B, C>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE detail::unpacked::common_ufp64_t<A, B, C>
fma(A a, B b, C c) noexcept {
    using U = detail::unpacked::common_ufp64_t<A, B, C>;
    return fma(U{a}, U{b}, U{c});
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U fdim(U x, U y) noexcept {
    if (isnan(x)) return x;
    if (isnan(y)) return y;
    if (x <= y) return U::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    return sub(x, y);
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_OPS_CUH
