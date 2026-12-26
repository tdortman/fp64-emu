#ifndef FP64_EMU_DETAIL_MATH_CR_CUH
#define FP64_EMU_DETAIL_MATH_CR_CUH

#ifndef FP64_EMU_MATH_CUH
    #include "../../math.cuh"
#endif
#include "../../ufp64_pure.cuh"

// Extended-precision (~106-bit double-double refined) transcendentals:
// cr_exp, cr_exp2, cr_log, cr_log2, cr_log10, cr_sin, cr_cos.
//
// Fast path reuses the Q62/Q61 61-bit ufp64_fast cores and checks a midpoint band around the
// binary64 half-ULP boundary. Values inside the band run an out-of-line ~106-bit double-double
// (Knuth TwoSum + FMA TwoProd over zero-FP64 ufp64_pure) slow path on GPU (host cr_sin/cr_cos
// use std::sinl/std::cosl and host cr_log seeds with std::log).
//
// Note: Because there is no dynamic precision escalation (Ziv loop) beyond ~106 bits, these
// functions are NOT guaranteed 0.5 ULP correctly rounded on worst-case Table Maker's Dilemma
// midpoints (e.g., cr_exp(0x1.9e9cbbfd6080bp-31) needs >111 bits and errs by 1 ULP), nor
// guaranteed bit-identical between CPU and GPU on hard midpoints. Emits zero hardware FP64
// instructions when instantiated with ufp64_pure (and ufp64_fast).

namespace fp64_emu::detail::math {

// --- 106-bit exact double-double over ufp64_pure (error-free TwoSum & FMA TwoProd, zero FP64) ---

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int cr_lrint_f32(float v) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __float2int_rn(v);
#else
    return static_cast<int>(std::lrint(v));
#endif
}

struct dd_exact {
    ufp64_pure hi;
    ufp64_pure lo;
};

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact dd_two_sum(ufp64_pure a, ufp64_pure b) noexcept {
    ufp64_pure s = add(a, b);
    ufp64_pure v = sub(s, a);
    ufp64_pure e = add(sub(a, sub(s, v)), sub(b, v));
    return {s, e};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact
dd_quick_two_sum(ufp64_pure a, ufp64_pure b) noexcept {
    ufp64_pure s = add(a, b);
    ufp64_pure e = sub(b, sub(s, a));
    return {s, e};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact dd_two_prod(ufp64_pure a, ufp64_pure b) noexcept {
    ufp64_pure p = mul(a, b);
    ufp64_pure e = fma(a, b, -p);
    return {p, e};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE dd_exact dd_add(dd_exact a, dd_exact b) noexcept {
    dd_exact s = dd_two_sum(a.hi, b.hi);
    dd_exact t = dd_two_sum(a.lo, b.lo);
    dd_exact c = dd_quick_two_sum(s.hi, add(s.lo, t.hi));
    return dd_quick_two_sum(c.hi, add(c.lo, t.lo));
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact dd_sub(dd_exact a, dd_exact b) noexcept {
    return dd_add(a, {-b.hi, -b.lo});
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE dd_exact dd_mul(dd_exact a, dd_exact b) noexcept {
    dd_exact p = dd_two_prod(a.hi, b.hi);
    ufp64_pure t = fma(a.hi, b.lo, fma(a.lo, b.hi, p.lo));
    return dd_quick_two_sum(p.hi, t);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact dd_mul_pure(dd_exact a, ufp64_pure b) noexcept {
    dd_exact p = dd_two_prod(a.hi, b);
    return dd_quick_two_sum(p.hi, fma(a.lo, b, p.lo));
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE dd_exact dd_div(dd_exact a, dd_exact b) noexcept {
    ufp64_pure q1 = div(a.hi, b.hi);
    dd_exact r = dd_sub(a, dd_mul_pure(b, q1));
    ufp64_pure q2 = div(r.hi, b.hi);
    r = dd_sub(r, dd_mul_pure(b, q2));
    ufp64_pure q3 = div(r.hi, b.hi);
    dd_exact out = dd_quick_two_sum(q1, q2);
    return dd_add(out, {q3, ufp64_pure::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf)});
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact dd_ldexp(dd_exact a, int n) noexcept {
    return {ldexp(a.hi, n), ldexp(a.lo, n)};
}

// Check whether 61-bit ufp64_fast `r` is safely outside the Ziv midpoint band (normal range only).
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool cr_ziv_safe(ufp64_fast r, uint32_t margin = 64u) noexcept {
    if (!(r.exp > -1021.0f && r.exp < 1022.0f)) return false;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(r, neg, mag, e);
    if (e <= -1022 || e >= 1023 || mag == 0ULL) return false;
    uint32_t low8 = static_cast<uint32_t>(mag) & 0xFFu;
    return static_cast<uint32_t>((low8 - (0x80u - margin)) & 0xFFu) > (2u * margin);
}

template <typename T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T finish_pure(ufp64_pure r) noexcept {
    if constexpr (std::is_same_v<T, ufp64_pure>) {
        return r;
    } else {
        return T::from_raw(r.m, r.exp);
    }
}

// Round a 106-bit exact dd_exact to IEEE-754 binary64 RNE via exact ufp64_pure addition.
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T finish_dd(dd_exact v) noexcept {
    return finish_pure<T>(add(v.hi, v.lo));
}

// Single-rounded exact RNE of (v.hi + v.lo) * 2^k, avoiding y.lo underflow and subnormal
// double-rounding when k brings the result near or below 2^-1022.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure round_dd_ldexp_pure(dd_exact v, int k) noexcept {
    dd_exact y = dd_quick_two_sum(v.hi, v.lo);
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(y.hi, neg, mag, e);
    int32_t new_e = e + k;
    if (new_e > 1023) {
        return ufp64_pure::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    if (new_e >= -1022) {
        // y.hi is already RNE(v.hi + v.lo) in normal scale; scaling by 2^k is exact.
        return ldexp(y.hi, k);
    }
    int32_t shift = -1022 - new_e;
    if (shift > 53) {
        return ufp64_pure::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }
    uint64_t m53 = mag >> 8;
    uint64_t q = (shift == 53) ? 0ULL : (m53 >> shift);
    uint64_t mask = (shift == 53) ? ((1ULL << 53) - 1ULL) : ((1ULL << shift) - 1ULL);
    uint64_t rem = m53 & mask;
    uint64_t half = 1ULL << (shift - 1);
    bool lo_nonzero = !iszero(y.lo);
    bool lo_same_sign = lo_nonzero && (signbit(y.lo) == neg);
    bool lo_opp_sign = lo_nonzero && (signbit(y.lo) != neg);
    bool round_up =
        (rem > half) || (rem == half && (lo_same_sign || (!lo_opp_sign && ((q & 1ULL) != 0ULL))));
    if (round_up) ++q;
    if (q == 0ULL) {
        return ufp64_pure::from_raw(
            neg ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }
    int lz = detail::ptx::clz64(q);
    auto m_out = static_cast<int64_t>(q << (lz - 3));
    return ufp64_pure::from_raw(neg ? -m_out : m_out, static_cast<float>(-1011 - lz));
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact dd_const_ln2() noexcept {
    return {ufp64_pure{0x1.62e42fefa39efp-1}, ufp64_pure{0x1.abc9e3b39803fp-56}};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact dd_const_inv_ln2() noexcept {
    return {ufp64_pure{0x1.71547652b82fep+0}, ufp64_pure{0x1.777d0ffda0d24p-56}};
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE dd_exact dd_const_inv_ln10() noexcept {
    return {ufp64_pure{0x1.bcb7b1526e50ep-2}, ufp64_pure{0x1.95355baaafad3p-57}};
}

// 106-bit exp(r) for |r| <= 0.7 via 6 halvings (|t| < 0.011) + degree-14 Taylor + 6 squarings.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE dd_exact exp_reduced_dd(dd_exact r) noexcept {
    const ufp64_pure pzero = ufp64_pure::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    const dd_exact one = {ufp64_pure::from_raw(detail::unpacked::kOne, 0.0f), pzero};
    dd_exact t = dd_ldexp(r, -6);

    static constexpr double kInvFact[13][2] = {
        {0x1.0000000000000p-1, 0x0.0p+0},
        {0x1.5555555555555p-3, 0x1.5555555555555p-57},
        {0x1.5555555555555p-5, 0x1.5555555555555p-59},
        {0x1.1111111111111p-7, 0x1.1111111111111p-63},
        {0x1.6c16c16c16c17p-10, -0x1.f49f49f49f49fp-65},
        {0x1.a01a01a01a01ap-13, 0x1.a01a01a01a01ap-73},
        {0x1.a01a01a01a01ap-16, 0x1.a01a01a01a01ap-76},
        {0x1.71de3a556c734p-19, -0x1.c154f8ddc6c00p-73},
        {0x1.27e4fb7789f5cp-22, 0x1.cbbc05b4fa99ap-76},
        {0x1.ae64567f544e4p-26, -0x1.c062e06d1f209p-80},
        {0x1.1eed8eff8d898p-29, -0x1.2aec959e14c06p-83},
        {0x1.6124613a86d09p-33, 0x1.f28e0cc748ebep-87},
        {0x1.93974a8c07c9dp-37, 0x1.05d6f8a2efd1fp-92},
    };
    dd_exact acc = {ufp64_pure{kInvFact[12][0]}, ufp64_pure{kInvFact[12][1]}};
    for (int i = 11; i >= 0; --i) {
        dd_exact c = {ufp64_pure{kInvFact[i][0]}, ufp64_pure{kInvFact[i][1]}};
        acc = dd_add(dd_mul(acc, t), c);
    }
    dd_exact y = dd_add(one, dd_add(t, dd_mul(dd_mul(t, t), acc)));
    FP64_EMU_NOUNROLL
    for (int s = 0; s < 6; ++s) {
        y = dd_mul(y, y);
    }
    return y;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE ufp64_pure exp_dd_slow(ufp64_pure x) noexcept {
    const ufp64_pure pzero = ufp64_pure::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    int k = cr_lrint_f32(static_cast<float>(x) * 1.4426950408889634f);
    dd_exact kf = {ufp64_pure{k}, pzero};
    // 3-part ln2 subtraction for full 106-bit accuracy up to |k| = 1075.
    dd_exact p0 = dd_two_prod(ufp64_pure{0x1.62e42fefa39efp-1}, kf.hi);
    dd_exact p1 = dd_two_prod(ufp64_pure{0x1.abc9e3b39803fp-56}, kf.hi);
    dd_exact p2 = dd_two_prod(ufp64_pure{0x1.7b57a079a1934p-111}, kf.hi);
    dd_exact r = dd_sub(dd_sub(dd_sub({x, pzero}, p0), p1), p2);
    return round_dd_ldexp_pure(exp_reduced_dd(r), k);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE ufp64_pure exp2_dd_slow(ufp64_pure x) noexcept {
    int k = cr_lrint_f32(static_cast<float>(x));
    ufp64_pure f = sub(x, ufp64_pure{k});
    dd_exact r = dd_mul_pure(dd_const_ln2(), f);
    return round_dd_ldexp_pure(exp_reduced_dd(r), k);
}

// 106-bit log(x) via 53-bit seed + one 106-bit Newton/Halley step with exp_reduced_dd.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE dd_exact log_dd_slow(ufp64_pure x) noexcept {
    const ufp64_pure pzero = ufp64_pure::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    ufp64_pure m = ufp64_pure::from_raw(static_cast<int64_t>(mag), 0.0f);
    if (m > ufp64_pure{1.4142135623730951}) {
        m = ldexp(m, -1);
        ++e;
    }
#if FP64_EMU_IS_DEVICE_CODE
    ufp64_pure y0 = finish<ufp64_pure>(log_core_fast<log_base::natural>(to_fast(m)));
#else
    ufp64_pure y0{std::log(static_cast<double>(m))};
#endif
    dd_exact e0 = exp_reduced_dd({y0, pzero});
    dd_exact d = dd_div(dd_sub({m, pzero}, e0), e0);
    dd_exact corr = dd_sub(d, dd_ldexp(dd_mul(d, d), -1));
    dd_exact lm = dd_add({y0, pzero}, corr);
    if (e == 0) return lm;
    return dd_add(dd_mul_pure(dd_const_ln2(), ufp64_pure{e}), lm);
}

// 106-bit sin(r) and cos(r) for |r| <= pi/4 via 6 halvings + degree-13 Taylor + 6 double-angles.
FP64_EMU_HOST_DEVICE_NOINLINE void
sincos_reduced_dd(dd_exact r, dd_exact& s_out, dd_exact& c_out) noexcept {
    const ufp64_pure pzero = ufp64_pure::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    const dd_exact one = {ufp64_pure::from_raw(detail::unpacked::kOne, 0.0f), pzero};
    dd_exact t = dd_ldexp(r, -6);
    dd_exact t2 = dd_mul(t, t);

    dd_exact ps = {ufp64_pure{0x1.6124613a86d09p-33}, ufp64_pure{0x1.f28e0cc748ebep-87}};
    ps = dd_sub(
        {ufp64_pure{0x1.ae64567f544e4p-26}, ufp64_pure{-0x1.c062e06d1f209p-80}}, dd_mul(t2, ps)
    );
    ps = dd_sub(
        {ufp64_pure{0x1.71de3a556c734p-19}, ufp64_pure{-0x1.c154f8ddc6c00p-73}}, dd_mul(t2, ps)
    );
    ps = dd_sub(
        {ufp64_pure{0x1.a01a01a01a01ap-13}, ufp64_pure{0x1.a01a01a01a01ap-73}}, dd_mul(t2, ps)
    );
    ps = dd_sub(
        {ufp64_pure{0x1.1111111111111p-7}, ufp64_pure{0x1.1111111111111p-63}}, dd_mul(t2, ps)
    );
    ps = dd_sub(
        {ufp64_pure{0x1.5555555555555p-3}, ufp64_pure{0x1.5555555555555p-57}}, dd_mul(t2, ps)
    );
    dd_exact s = dd_sub(t, dd_mul(dd_mul(t, t2), ps));

    dd_exact pc = {ufp64_pure{0x1.93974a8c07c9dp-37}, ufp64_pure{0x1.05d6f8a2efd1fp-92}};
    pc = dd_sub(
        {ufp64_pure{0x1.1eed8eff8d898p-29}, ufp64_pure{-0x1.2aec959e14c06p-83}}, dd_mul(t2, pc)
    );
    pc = dd_sub(
        {ufp64_pure{0x1.27e4fb7789f5cp-22}, ufp64_pure{0x1.cbbc05b4fa99ap-76}}, dd_mul(t2, pc)
    );
    pc = dd_sub(
        {ufp64_pure{0x1.a01a01a01a01ap-16}, ufp64_pure{0x1.a01a01a01a01ap-76}}, dd_mul(t2, pc)
    );
    pc = dd_sub(
        {ufp64_pure{0x1.6c16c16c16c17p-10}, ufp64_pure{-0x1.f49f49f49f49fp-65}}, dd_mul(t2, pc)
    );
    pc = dd_sub(
        {ufp64_pure{0x1.5555555555555p-5}, ufp64_pure{0x1.5555555555555p-59}}, dd_mul(t2, pc)
    );
    pc = dd_sub({ufp64_pure{0x1.0000000000000p-1}, pzero}, dd_mul(t2, pc));
    dd_exact c = dd_sub(one, dd_mul(t2, pc));

    FP64_EMU_NOUNROLL
    for (int i = 0; i < 6; ++i) {
        dd_exact s_next = dd_ldexp(dd_mul(s, c), 1);
        dd_exact c_next = dd_sub(one, dd_ldexp(dd_mul(s, s), 1));
        s = s_next;
        c = c_next;
    }
    s_out = s;
    c_out = c;
}

FP64_EMU_DEVICE_NOINLINE void
trig_reduce_dd(ufp64_pure x, uint32_t& q_out, dd_exact& r_out, bool& neg_x_out) noexcept {
    neg_x_out = signbit(x);
    ufp64_pure ax = abs(x);
    const ufp64_pure pzero = ufp64_pure::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (ax.exp >= 20.0f) {
        trig_reduction ph = payne_hanek(to_fast(ax));
        q_out = ph.q;
        ufp64_pure rh = finish<ufp64_pure>(ph.r_small);
        ufp64_pure rl =
            add(finish<ufp64_pure>(fast_sub(ph.r_small, to_fast(rh))),
                finish<ufp64_pure>(ph.y_small));
        r_out = dd_two_sum(rh, rl);
        return;
    }
    int k = cr_lrint_f32(static_cast<float>(ax) * 0.6366197723675814f);
    q_out = static_cast<uint32_t>(k) & 3u;
    ufp64_pure kf{k};
    dd_exact p0 = dd_two_prod(ufp64_pure{0x1.921fb54442d18p+0}, kf);
    dd_exact p1 = dd_two_prod(ufp64_pure{0x1.1a62633145c07p-54}, kf);
    dd_exact p2 = dd_two_prod(ufp64_pure{-0x1.f1976b7ed8fbcp-110}, kf);
    dd_exact r = dd_sub({ax, pzero}, p0);
    r = dd_sub(r, p1);
    r = dd_sub(r, p2);
    r_out = r;
}

template <typename T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE ufp64_pure to_pure(T x) noexcept {
    if constexpr (std::is_same_v<T, ufp64_pure>) {
        return x;
    } else if constexpr (std::is_same_v<T, ufp64>) {
        return ufp64_pure::from_raw(x.m, x.exp);
    } else {
        return ufp64_pure{static_cast<double>(x)};
    }
}

}  // namespace fp64_emu::detail::math

namespace fp64_emu {

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_exp(T x) noexcept {
    if (isnan(x)) return x;
    const T pzero = T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    const T pinf = T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    const T one = T::from_raw(detail::unpacked::kOne, 0.0f);
    if (iszero(x)) return one;
    if (isinf(x)) return signbit(x) ? pzero : pinf;
    if (x > T{709.7827128933840}) return pinf;
    if (x < T{-745.1332191019412}) return pzero;
    if (x.exp < -54.0f) return one;
#if FP64_EMU_IS_DEVICE_CODE
    ufp64_fast xf = detail::math::to_fast(x);
    detail::math::exp_parts ep = detail::math::exp_core_q61(xf, 0LL, 0);
    ufp64_fast fast_r = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
    if (FP64_EMU_LIKELY(detail::math::cr_ziv_safe(fast_r, 64u))) {
        return detail::math::finish<T>(fast_r);
    }
#endif
    return detail::math::finish_pure<T>(detail::math::exp_dd_slow(detail::math::to_pure(x)));
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_exp2(T x) noexcept {
    if (isnan(x)) return x;
    const T pzero = T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    const T pinf = T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    const T one = T::from_raw(detail::unpacked::kOne, 0.0f);
    if (iszero(x)) return one;
    if (isinf(x)) return signbit(x) ? pzero : pinf;
    if (x >= T{1024.0}) return pinf;
    if (x < T{-1075.0}) return pzero;
    if (x.exp < -54.0f) return one;
#if FP64_EMU_IS_DEVICE_CODE
    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast fast_r = detail::math::to_fast(exp2(xf));
    if (FP64_EMU_LIKELY(detail::math::cr_ziv_safe(fast_r, 64u))) {
        return detail::math::finish<T>(fast_r);
    }
#endif
    return detail::math::finish_pure<T>(detail::math::exp2_dd_slow(detail::math::to_pure(x)));
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_log(T x) noexcept {
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (signbit(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    if (x == T::from_raw(detail::unpacked::kOne, 0.0f)) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
#if FP64_EMU_IS_DEVICE_CODE
    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast fast_r = detail::math::log_core_fast<detail::math::log_base::natural>(xf);
    if (FP64_EMU_LIKELY(detail::math::cr_ziv_safe(fast_r, 64u))) {
        return detail::math::finish<T>(fast_r);
    }
#endif
    return detail::math::finish_dd<T>(detail::math::log_dd_slow(detail::math::to_pure(x)));
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_log2(T x) noexcept {
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (signbit(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    if (x == T::from_raw(detail::unpacked::kOne, 0.0f)) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
#if FP64_EMU_IS_DEVICE_CODE
    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast fast_r = detail::math::to_fast(log2(xf));
    if (FP64_EMU_LIKELY(detail::math::cr_ziv_safe(fast_r, 64u))) {
        return detail::math::finish<T>(fast_r);
    }
#endif
    return detail::math::finish_dd<T>(detail::math::dd_mul(
        detail::math::log_dd_slow(detail::math::to_pure(x)), detail::math::dd_const_inv_ln2()
    ));
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_log10(T x) noexcept {
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (signbit(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    if (x == T::from_raw(detail::unpacked::kOne, 0.0f)) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
#if FP64_EMU_IS_DEVICE_CODE
    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast fast_r = detail::math::to_fast(log10(xf));
    if (FP64_EMU_LIKELY(detail::math::cr_ziv_safe(fast_r, 64u))) {
        return detail::math::finish<T>(fast_r);
    }
#endif
    return detail::math::finish_dd<T>(detail::math::dd_mul(
        detail::math::log_dd_slow(detail::math::to_pure(x)), detail::math::dd_const_inv_ln10()
    ));
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_sin(T x) noexcept {
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (iszero(x) || x.exp < -27.0f) return x;
#if FP64_EMU_IS_DEVICE_CODE
    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast fast_r = detail::math::to_fast(sin(xf));
    if (FP64_EMU_LIKELY(detail::math::cr_ziv_safe(fast_r, 64u))) {
        return detail::math::finish<T>(fast_r);
    }
    uint32_t q = 0u;
    detail::math::dd_exact r{};
    bool neg_x = false;
    detail::math::trig_reduce_dd(detail::math::to_pure(x), q, r, neg_x);
    detail::math::dd_exact s{};
    detail::math::dd_exact c{};
    detail::math::sincos_reduced_dd(r, s, c);
    detail::math::dd_exact res = ((q & 1u) == 0u) ? s : c;
    if ((q >= 2u) ^ neg_x) res = {-res.hi, -res.lo};
    return detail::math::finish_dd<T>(res);
#else
    return T{static_cast<double>(std::sinl(static_cast<long double>(static_cast<double>(x))))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cr_cos(T x) noexcept {
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (iszero(x) || x.exp < -27.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
#if FP64_EMU_IS_DEVICE_CODE
    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast fast_r = detail::math::to_fast(cos(xf));
    if (FP64_EMU_LIKELY(detail::math::cr_ziv_safe(fast_r, 64u))) {
        return detail::math::finish<T>(fast_r);
    }
    uint32_t q = 0u;
    detail::math::dd_exact r{};
    bool neg_x = false;
    detail::math::trig_reduce_dd(detail::math::to_pure(x), q, r, neg_x);
    detail::math::dd_exact s{};
    detail::math::dd_exact c{};
    detail::math::sincos_reduced_dd(r, s, c);
    detail::math::dd_exact res = ((q & 1u) == 0u) ? c : s;
    if (q == 1u || q == 2u) res = {-res.hi, -res.lo};
    return detail::math::finish_dd<T>(res);
#else
    return T{static_cast<double>(std::cosl(static_cast<long double>(static_cast<double>(x))))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_CR_CUH
