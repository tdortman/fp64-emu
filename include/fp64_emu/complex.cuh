#ifndef FP64_EMU_COMPLEX_CUH
#define FP64_EMU_COMPLEX_CUH

#include "detail/config.cuh"
#include "math.cuh"
#include "ufp64.cuh"
#include "ufp64_fast.cuh"
#include "ufp64_pure.cuh"

// Complex FP64 arithmetic over ufp64 / ufp64_pure / ufp64_fast with overflow-safe Smith
// division, FMA-protected multiplication, and elementary functions (abs, arg, sqrt, exp, log,
// sin, cos). Zero external dependency and zero hardware FP64 SASS with ufp64_pure.

namespace fp64_emu {

template <ufp64_like U>
struct complex {
    using value_type = U;

    U re;
    U im;

    FP64_EMU_HOST_DEVICE constexpr complex() noexcept : re{}, im{} {}
    FP64_EMU_HOST_DEVICE constexpr complex(  // NOLINT(google-explicit-constructor)
        U r, U i = U::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf)
    ) noexcept
        : re(r), im(i) {}
    FP64_EMU_HOST_DEVICE explicit complex(double r, double i = 0.0) noexcept : re{r}, im{i} {}

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr U real() const noexcept {
        return re;
    }

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr U imag() const noexcept {
        return im;
    }

    FP64_EMU_HOST_DEVICE void real(U r) noexcept {
        re = r;
    }

    FP64_EMU_HOST_DEVICE void imag(U i) noexcept {
        im = i;
    }

    FP64_EMU_HOST_DEVICE complex& operator+=(const complex& o) noexcept {
        re = add(re, o.re);
        im = add(im, o.im);
        return *this;
    }

    FP64_EMU_HOST_DEVICE complex& operator-=(const complex& o) noexcept {
        re = sub(re, o.re);
        im = sub(im, o.im);
        return *this;
    }

    FP64_EMU_HOST_DEVICE complex& operator*=(const complex& o) noexcept {
        *this = *this * o;
        return *this;
    }

    FP64_EMU_HOST_DEVICE complex& operator/=(const complex& o) noexcept {
        *this = *this / o;
        return *this;
    }
};

using complex_ufp64 = complex<ufp64>;
using complex_ufp64_pure = complex<ufp64_pure>;
using complex_ufp64_fast = complex<ufp64_fast>;

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> operator+(const complex<U>& a) noexcept {
    return a;
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> operator-(const complex<U>& a) noexcept {
    return {-a.re, -a.im};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U>
operator+(const complex<U>& a, const complex<U>& b) noexcept {
    return {add(a.re, b.re), add(a.im, b.im)};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U>
operator-(const complex<U>& a, const complex<U>& b) noexcept {
    return {sub(a.re, b.re), sub(a.im, b.im)};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U>
operator*(const complex<U>& a, const complex<U>& b) noexcept {
    U r = fma(a.re, b.re, -mul(a.im, b.im));
    U i = fma(a.re, b.im, mul(a.im, b.re));
    return {r, i};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> operator*(const complex<U>& a, U s) noexcept {
    return {mul(a.re, s), mul(a.im, s)};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> operator*(U s, const complex<U>& a) noexcept {
    return {mul(s, a.re), mul(s, a.im)};
}

// Overflow-safe Smith's algorithm for complex division (a + bi) / (c + di).
template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U>
operator/(const complex<U>& a, const complex<U>& b) noexcept {
    U ac = abs(b.re);
    U ad = abs(b.im);
    if (ad <= ac) {
        U r = div(b.im, b.re);
        U d = fma(b.im, r, b.re);
        return {div(fma(a.im, r, a.re), d), div(fma(-a.re, r, a.im), d)};
    }
    U r = div(b.re, b.im);
    U d = fma(b.re, r, b.im);
    return {div(fma(a.re, r, a.im), d), div(fma(a.im, r, -a.re), d)};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> operator/(const complex<U>& a, U s) noexcept {
    return {div(a.re, s), div(a.im, s)};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE bool
operator==(const complex<U>& a, const complex<U>& b) noexcept {
    return (a.re == b.re) && (a.im == b.im);
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U real(const complex<U>& z) noexcept {
    return z.re;
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U imag(const complex<U>& z) noexcept {
    return z.im;
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> conj(const complex<U>& z) noexcept {
    return {z.re, -z.im};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U norm(const complex<U>& z) noexcept {
    return fma(z.re, z.re, sqr(z.im));
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U abs(const complex<U>& z) noexcept {
    return hypot(z.re, z.im);
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U arg(const complex<U>& z) noexcept {
    return atan2(z.im, z.re);
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> polar(U r, U theta) noexcept {
    U s{};
    U c{};
    sincos(theta, s, c);
    return {mul(r, c), mul(r, s)};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> sqrt(const complex<U>& z) noexcept {
    const U pzero = U::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (iszero(z.re) && iszero(z.im)) return {pzero, z.im};
    U r = hypot(z.re, z.im);
    U half = U::from_raw(detail::unpacked::kOne, -1.0f);
    if (!signbit(z.re)) {
        U u = sqrt(mul(add(r, z.re), half));
        U v = div(z.im, ldexp(u, 1));
        return {u, v};
    }
    U v = sqrt(mul(sub(r, z.re), half));
    if (signbit(z.im)) v = -v;
    U u = div(z.im, ldexp(v, 1));
    return {abs(u), v};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> exp(const complex<U>& z) noexcept {
    U er = exp(z.re);
    U s{};
    U c{};
    sincos(z.im, s, c);
    return {mul(er, c), mul(er, s)};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> log(const complex<U>& z) noexcept {
    return {log(hypot(z.re, z.im)), atan2(z.im, z.re)};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> sin(const complex<U>& z) noexcept {
    U s{};
    U c{};
    sincos(z.re, s, c);
    return {mul(s, cosh(z.im)), mul(c, sinh(z.im))};
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE complex<U> cos(const complex<U>& z) noexcept {
    U s{};
    U c{};
    sincos(z.re, s, c);
    return {mul(c, cosh(z.im)), -mul(s, sinh(z.im))};
}

}  // namespace fp64_emu

#endif  // FP64_EMU_COMPLEX_CUH
