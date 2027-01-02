#ifndef FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH
#define FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH

#include <fp64_emu/detail/math/cr_exact_algebraic.cuh>
#include <fp64_emu/detail/math/cr_mpf_special.cuh>
#include <fp64_emu/detail/math/exp_log.cuh>

#include <cmath>

namespace fp64_emu {

// Euclidean hypotenuse: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T hypot(T x, T y) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isinf(x) || isinf(y)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    }
    if (isnan(x) || isnan(y)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    T a = abs(x);
    T b = abs(y);
    if (a < b) {
        T tmp = a;
        a = b;
        b = tmp;
    }
    if (iszero(a)) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (iszero(b)) return a;
    if ((a.exp - b.exp) > 60.0f) return a;

    bool neg = false;
    uint64_t ma = 0ULL;
    uint64_t mb = 0ULL;
    int32_t ea = 0;
    int32_t eb = 0;
    detail::unpacked::normalize_60(a, neg, ma, ea);
    detail::unpacked::normalize_60(b, neg, mb, eb);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        int32_t d = ea - eb;
        if (d >= 55) return a;
        if (FP64_EMU_LIKELY(ea >= -1022 && ea <= 1022)) {
            // Exact 128-bit integer 4*(ma^2 + mb^2*2^(-2d)) + sticky bit + exact midpoint square.
            uint64_t m_a = ma >> 8;
            uint64_t m_b = mb >> 8;
            unsigned __int128 ma_sq = static_cast<unsigned __int128>(m_a) * m_a;
            unsigned __int128 mb_sq = static_cast<unsigned __int128>(m_b) * m_b;
            unsigned __int128 s_int = 0;
            bool sticky = false;
            if (d == 0) {
                s_int = (ma_sq + mb_sq) << 2;
            } else {
                auto sh = static_cast<uint32_t>(2 * d - 2);
                s_int = (ma_sq << 2) + (mb_sq >> sh);
                sticky = (sh != 0u) && ((mb_sq << (128u - sh)) != 0);
            }
            bool carry_exp = (s_int >= (static_cast<unsigned __int128>(1) << 108));
            int32_t er = carry_exp ? (ea + 1) : ea;
            auto s_top = static_cast<uint64_t>(s_int >> 47);
            ufp64_fast s_in =
                carry_exp ? ufp64_fast::from_raw(static_cast<int64_t>(s_int >> 48), 0.0f)
                          : ((s_top >= (1ULL << 60))
                                 ? ufp64_fast::from_raw(static_cast<int64_t>(s_top), 1.0f)
                                 : ufp64_fast::from_raw(static_cast<int64_t>(s_top << 1), 0.0f));
            ufp64_fast r = detail::math::fast_sqrt(s_in);
            bool neg_r = false;
            uint64_t mag_r = 0ULL;
            int32_t e_r = 0;
            detail::unpacked::normalize_60(r, neg_r, mag_r, e_r);
            uint64_t q = (e_r < 0)   ? (1ULL << 52)
                         : (e_r > 0) ? ((1ULL << 53) - 1ULL)
                                     : (mag_r >> 8);
            uint64_t mid = (q << 1) | 1ULL;
            unsigned __int128 m2 = static_cast<unsigned __int128>(mid) * mid;
            if (carry_exp) m2 <<= 2;
            if (s_int > m2 || (s_int == m2 && (sticky || ((q & 1ULL) != 0ULL)))) {
                ++q;
                if (q == (1ULL << 53)) {
                    q >>= 1;
                    ++er;
                }
            }
            return T::from_raw(static_cast<int64_t>(q << 8), static_cast<float>(er));
        }
        return T{detail::math::cr::call_cold2<detail::math::cr::hypot_exact_rne>(
            static_cast<double>(x), static_cast<double>(y)
        )};
    }
    uint64_t ua2 = ma << 2;
    uint64_t ub2 = (mb << 2) >> static_cast<uint32_t>(ea - eb);
    uint64_t s = __umul64hi(ua2, ua2) + __umul64hi(ub2, ub2);
    ufp64_fast r =
        detail::math::fast_sqrt(detail::unpacked::renorm(static_cast<int64_t>(s), 0.0f, 3));
    ufp64_fast out = detail::math::fast_ldexp(r, ea);
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::hypot_exact_rne(static_cast<double>(x), static_cast<double>(y))};
    }
    return T{std::hypot(static_cast<double>(x), static_cast<double>(y))};
#endif
}

// Cube root: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cbrt(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x) || isinf(x)) return x;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    int32_t q = e / 3;
    int32_t rem = e - 3 * q;
    if (rem < 0) {
        --q;
        rem += 3;
    }
    ufp64_fast u = ufp64_fast::from_raw(static_cast<int64_t>(mag), static_cast<float>(rem));
    uint32_t uf_bits =
        (static_cast<uint32_t>(127 + rem) << 23) | (static_cast<uint32_t>(mag >> 37) & 0x7FFFFFu);
    ufp64_fast y = ufp64_fast{detail::ptx::ex2_approx_f32(
        detail::ptx::lg2_approx_f32(__uint_as_float(uf_bits)) * 0.3333333432674408f
    )};
    ufp64_fast y3 = detail::math::fast_mul(detail::math::fast_sqr(y), y);
    y = detail::math::fast_mul(
        y,
        detail::math::fast_div(
            detail::math::fast_add(y3, detail::math::fast_ldexp(u, 1)),
            detail::math::fast_add(detail::math::fast_ldexp(y3, 1), u)
        )
    );
    if constexpr (detail::unpacked::is_exact_v<T>) {
        // Exact 192-bit integer midpoint test (2*yi + 1)^3 <=> 8 * m * 2^(rem + 104).
        // Seed y is accurate to < 0.05 ULP (< 0.5 ULP), so RNE(cbrt(|x|)) is always yi or yi + 1.
        bool neg_y = false;
        uint64_t mag_y = 0ULL;
        int32_t e_y = 0;
        detail::unpacked::normalize_60(y, neg_y, mag_y, e_y);
        uint64_t yi = (e_y < 0) ? (1ULL << 52) : (e_y > 0) ? ((1ULL << 53) - 1ULL) : (mag_y >> 8);
        uint64_t v = (yi << 1) | 1ULL;
        unsigned __int128 v2 = static_cast<unsigned __int128>(v) * v;
        unsigned __int128 p_lo = static_cast<unsigned __int128>(static_cast<uint64_t>(v2)) * v;
        unsigned __int128 p_hi =
            static_cast<unsigned __int128>(static_cast<uint64_t>(v2 >> 64)) * v + (p_lo >> 64);
        auto w1 = static_cast<uint64_t>(p_hi);
        auto w2 = static_cast<uint64_t>(p_hi >> 64);

        uint64_t m = mag >> 8;
        int sh = rem + 107;  // 107, 108, or 109
        uint64_t x1 = m << (sh - 64);
        uint64_t x2 = m >> (128 - sh);
        // (2*yi + 1)^3 is odd (w0 >= 1) while 8*X has x0 == 0, so ties cannot occur.
        if (x2 > w2 || (x2 == w2 && x1 > w1)) {
            ++yi;
            if (yi == (1ULL << 53)) {
                yi >>= 1;
                ++q;
            }
        }
        auto m_out = static_cast<int64_t>(yi << 8);
        return T::from_raw(neg ? -m_out : m_out, static_cast<float>(q));
    }
    ufp64_fast res = detail::math::fast_ldexp(y, q);
    ufp64_fast out = neg ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::cbrt_exact_rne(static_cast<double>(x))};
    }
    return T{std::cbrt(static_cast<double>(x))};
#endif
}

// Hyperbolic sine: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T sinh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x) || isinf(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
    if constexpr (detail::unpacked::is_exact_v<T>) {
        T out{};
        bool ok = false;
        if (ax.exp < 0.0f) {
            if (FP64_EMU_LIKELY(ax.exp >= -7.0f)) {
                // 2^-7 <= |x| < 1.0: table-free unsigned Q64+Q128 odd polynomial
                // (0 memory loads, __umul64hi, max rel err <= 2^-75.27). Margin 1u<<12 (2^-20 ULP).
                uint64_t x_q64 = (static_cast<uint64_t>(ax.m) << 3) >>
                                 static_cast<uint32_t>(-1 - static_cast<int32_t>(ax.exp));
                int64_t sh_hi = 0LL, sh_lo = 0LL;
                detail::math::eval_sinh_unit_q94(x_q64, sh_hi, sh_lo);
                ok = detail::math::try_finish_rne_q93<T>(sh_hi, sh_lo, -2, 1u << 12, out);
            } else {
                ufp64_fast z = detail::math::fast_sqr(ax);
                int64_t p = detail::math::eval_horner_q62(
                    detail::math::to_q62_unit(z), detail::math::kSinhTailQ62
                );
                ufp64_fast tail = detail::math::fast_mul(
                    detail::math::fast_mul(ax, z), detail::math::from_q62(p)
                );
                ufp64_fast s_hi{}, s_lo{};
                detail::math::two_sum_fast(ax, tail, s_hi, s_lo);
                // |x| < 2^-7: x^3/6 <= 2^-16.6 * |x|, fast_mul (2^-56) => rel err <= 2^-70.6
                // (2^-17.6 ULP). Margin 1u<<16 (2^-16 ULP).
                ok = detail::math::try_finish_rne_dd<T>(s_hi, s_lo, 1u << 16, out);
            }
        } else {
            if (ax > ufp64_fast{710.4758600739439}) {
                return T::from_raw(
                    signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne,
                    detail::unpacked::kInf
                );
            }
            // Unified ~83-bit (e^|x| - e^-|x|) / 2 in Q61+Q93 across all |x| >= 1.0 (zero dd_rcp,
            // rel err <= 2^-82.6). Margin 1u<<11 (2^-21 ULP).
            auto q = detail::math::exp_pair_q93(ax, true);
            ok = detail::math::try_finish_rne_q93<T>(q.hi, q.lo, q.exp_bias, 1u << 11, out);
        }
        if (FP64_EMU_LIKELY(ok)) return signbit(x) ? -out : out;
        return T{
            detail::math::cr::call_cold<detail::math::cr::sinh_exact_rne>(static_cast<double>(x))
        };
    }

    ufp64_fast res;
    if (ax.exp < 0.0f) {
        if (ax.exp < -4.0f) {
            ufp64_fast z = detail::math::fast_sqr(ax);
            int64_t p = detail::math::eval_horner_q62(
                detail::math::to_q62_unit(z), detail::math::kSinhTailQ62
            );
            res = detail::math::fast_fma(
                detail::math::fast_mul(ax, z), detail::math::from_q62(p), ax
            );
        } else {
            int64_t xq = detail::math::to_q62_unit(ax);
            int64_t zq = detail::math::mul_q62(xq, xq);
            int64_t p = detail::math::eval_horner_q62(zq, detail::math::kSinhTailQ62);
            res = detail::math::from_q62(
                xq + detail::math::mul_q62(detail::math::mul_q62(xq, zq), p)
            );
        }
    } else if (ax < ufp64_fast{22.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, 0);
        ufp64_fast e = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        res = detail::math::fast_ldexp(detail::math::fast_sub(e, detail::math::fast_rcp(e)), -1);
    } else if (ax <= ufp64_fast{710.4758600739439}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, -1);
        res = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
    } else {
        return T::from_raw(
            signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    ufp64_fast out = signbit(x) ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::sinh_exact_rne(static_cast<double>(x))};
    }
    return T{std::sinh(static_cast<double>(x))};
#endif
}

// Hyperbolic cosine: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cosh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        if (ax > ufp64_fast{710.4758600739439}) {
            return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
        }
        // Unified zero-divergence ~83-bit (e^|x| + e^-|x|) / 2 in Q61+Q93 across all |x| >= 2^-27
        // (zero cancellation, rel err <= 2^-83.02). Margin 1u<<11 (2^-21 ULP).
        auto q = detail::math::exp_pair_q93(ax, false);
        T out{};
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_q93<T>(q.hi, q.lo, q.exp_bias, 1u << 11, out)
            )) {
            return out;
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::cosh_exact_rne>(static_cast<double>(x))
        };
    }

    ufp64_fast res{};
    if (ax.exp < 0.0f) {
        int64_t zq = detail::math::to_q62_unit(detail::math::fast_sqr(ax));
        int64_t p = detail::math::eval_horner_q62(zq, detail::math::kCoshTailQ62);
        res = detail::math::from_q62(detail::math::kQ62One + detail::math::mul_q62(zq, p));
    } else if (ax < ufp64_fast{22.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, 0);
        ufp64_fast e = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        res = detail::math::fast_ldexp(detail::math::fast_add(e, detail::math::fast_rcp(e)), -1);
    } else if (ax <= ufp64_fast{710.4758600739439}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, -1);
        res = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
    } else {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    }
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::cosh_exact_rne(static_cast<double>(x))};
    }
    return T{std::cosh(static_cast<double>(x))};
#endif
}

// Hyperbolic tangent: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host & device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T tanh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
    if (isinf(x) || ax >= ufp64_fast{22.0}) {
        return T::from_raw(signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, 0.0f);
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        T out{};
        bool ok = false;
        if (ax.exp < -7.0f) {
            ufp64_fast z = detail::math::fast_sqr(ax);
            int64_t p = detail::math::eval_horner_q62(
                detail::math::to_q62_unit(z), detail::math::kTanhTailQ62
            );
            ufp64_fast tail =
                detail::math::fast_mul(detail::math::fast_mul(ax, z), detail::math::from_q62(p));
            ufp64_fast s_hi{}, s_lo{};
            detail::math::two_sum_fast(ax, tail, s_hi, s_lo);
            // |x| < 2^-7: x^3/3 <= 2^-15.6 * |x|, fast_mul (2^-56) => rel err <= 2^-69.6
            // (2^-16.6 ULP). Margin 1u<<17 (2^-15 ULP).
            ok = detail::math::try_finish_rne_dd<T>(s_hi, s_lo, 1u << 17, out);
        } else {
            // Unified exp_core_q93(2*|x|) + direct Q61+Q93 div_q94((e-1)/(e+1)) across all
            // 2^-7 <= |x| < 22: rel err <= 2^-76.5 (2^-23.5 ULP). Margin 1u<<12 (2^-20 ULP).
            auto ep = detail::math::exp_core_q93(detail::math::fast_ldexp(ax, 1), 0);
            int64_t one_hi = 0LL, one_lo = 0LL;
            detail::math::shift_right_q93(
                detail::math::kQ61One, 0LL, static_cast<uint32_t>(ep.k), one_hi, one_lo
            );
            int64_t num_lo = ep.lo_q93 - one_lo;
            int64_t num_hi = ep.hi_q61 - one_hi + (num_lo >> 32);
            int64_t den_lo = ep.lo_q93 + one_lo;
            int64_t den_hi = ep.hi_q61 + one_hi + (den_lo >> 32);
            auto q = detail::math::div_q94(
                num_hi,
                static_cast<int64_t>(static_cast<uint32_t>(num_lo)),
                den_hi,
                static_cast<int64_t>(static_cast<uint32_t>(den_lo))
            );
            ok = detail::math::try_finish_rne_q93<T>(q.hi, q.lo, q.exp_bias, 1u << 12, out);
        }
        if (FP64_EMU_LIKELY(ok)) return signbit(x) ? -out : out;
        return T{
            detail::math::cr::call_cold<detail::math::cr::tanh_exact_rne>(static_cast<double>(x))
        };
    }

    ufp64_fast res;
    if (ax.exp < -6.0f) {
        ufp64_fast z = detail::math::fast_sqr(ax);
        int64_t p =
            detail::math::eval_horner_q62(detail::math::to_q62_unit(z), detail::math::kTanhTailQ62);
        res = detail::math::fast_fma(detail::math::fast_mul(ax, z), detail::math::from_q62(p), ax);
    } else {
        ufp64_fast t = detail::math::expm1_core_fast(detail::math::fast_ldexp(ax, 1));
        res = detail::math::fast_div(t, detail::math::fast_add(t, ufp64_fast{2.0}));
    }
    ufp64_fast out = signbit(x) ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::tanh_exact_rne(static_cast<double>(x))};
    }
    return T{std::tanh(static_cast<double>(x))};
#endif
}

namespace detail::math {

#if FP64_EMU_IS_DEVICE_CODE
// Compute erfc(af) * exp(af^2) * af = g(af) for af > 1.25 (rational minimax in s = 1/af^2).
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast erfcx_gt125_fast(ufp64_fast af) noexcept {
    static constexpr double kP3[8] = {
        -0x1.20dd738389183p-2,
        -0x1.48795f428cb63p+2,
        -0x1.fe9186baff1a3p+4,
        -0x1.507a5c291db09p+6,
        -0x1.7d35775b4e83bp+6,
        -0x1.4dc883a936e35p+5,
        -0x1.4810356b9efa1p+2,
        -0x1.2e866ded2c806p-6,
    };
    static constexpr double kQ3[8] = {
        1.0,
        0x1.3b1a3ddb9ea9cp+4,
        0x1.15d26930c9862p+7,
        0x1.bdd45d26f6573p+8,
        0x1.56992d68bd4afp+9,
        0x1.e6d7ab85e7544p+8,
        0x1.192c686cce4f3p+7,
        0x1.75c15a165b0c4p+3,
    };
    static constexpr double kP4[7] = {
        -0x1.20dd750415058p-2,
        -0x1.c8f21a7eb43a1p+2,
        -0x1.ed38315dddf9fp+5,
        -0x1.b7bfa26c913b4p+7,
        -0x1.34ee487124888p+8,
        -0x1.00c52c90d6b4dp+7,
        -0x1.4cf850f3a56aap+1,
    };
    static constexpr double kQ4[7] = {
        1.0,
        0x1.acf5251e1ad43p+4,
        0x1.fe08b13b65286p+7,
        0x1.0ca30b1396bbbp+10,
        0x1.fedd3e0baae1fp+10,
        0x1.8acbab5517942p+10,
        0x1.6373bfa5f67e9p+8,
    };
    static constexpr double kP5[6] = {
        -0x1.20dd750429b6dp-2,
        -0x1.ea7ee0a2a36dap+2,
        -0x1.0d064931a3e3fp+6,
        -0x1.b5d6c0c4ae4fdp+7,
        -0x1.ae418d8a8a67bp+7,
        -0x1.cf696cf839000p+3,
    };
    static constexpr double kQ5[6] = {
        1.0,
        0x1.cab0bf6dceb64p+4,
        0x1.15ab45978cd93p+8,
        0x1.128b0516811aep+10,
        0x1.a5742fdcb8f5bp+10,
        0x1.70f9a6a2fca25p+9,
    };
    ufp64_fast s = fast_rcp(fast_sqr(af));
    ufp64_fast corr;
    if (af <= ufp64_fast{2.5}) {
        corr = fast_mul(s, fast_div(eval_horner_fast(s, kP3), eval_horner_fast(s, kQ3)));
    } else if (af <= ufp64_fast{6.0}) {
        corr = fast_mul(s, fast_div(eval_horner_fast(s, kP4), eval_horner_fast(s, kQ4)));
    } else {
        corr = fast_mul(s, fast_div(eval_horner_fast(s, kP5), eval_horner_fast(s, kQ5)));
    }
    ufp64_fast g = fast_add(ufp64_fast::from_raw(1300932607094779154LL, -1.0f), corr);
    return fast_div(g, af);
}
#endif

}  // namespace detail::math

// Complementary error function: correctly rounded IEEE-754 RNE (0 FP64 SASS, bit-identical host &
// device).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T erfc(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if (x <= T{-6.0}) return T{2.0};
    if (x >= T{28.0}) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);

    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast af = abs(xf);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        if (af.exp < -55.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
        auto q = detail::math::erfc_exact_q93(af, signbit(x));
        // Unified 20-segment Q76 Chebyshev (<= 2^-71.53) + exp_core_q93_dd (<= 2^-82.5) =>
        // rel err <= 2^-71.53 (2^-18.53 ULP). Margin 1u<<15 (2^-17 ULP) gives >2.9x headroom.
        T out{};
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_q93<T>(q.hi, q.lo, q.exp_bias, 1u << 15, out)
            )) {
            return out;
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::erfc_exact_rne>(static_cast<double>(x))
        };
    }

    ufp64_fast res{};
    if (af <= ufp64_fast{0.84375}) {
        int64_t xq = detail::math::to_q62_unit(xf);
        int64_t zq = detail::math::mul_q62(xq, xq);
        int64_t rq = detail::math::eval_horner_q62(zq, detail::math::kErfcP1Q62);
        res = detail::math::from_q62(detail::math::kQ62One - xq - detail::math::mul_q62(xq, rq));
    } else if (af <= ufp64_fast{1.25}) {
        int64_t dq =
            detail::math::to_q62_unit(detail::math::fast_sub(af, ufp64_fast{0x1.0c00000000000p+0}));
        ufp64_fast val =
            detail::math::from_q62(detail::math::eval_horner_q62(dq, detail::math::kErfcP2Q62));
        res = signbit(x) ? detail::math::fast_sub(ufp64_fast{2.0}, val) : val;
    } else {
        ufp64_fast ex = detail::math::erfcx_gt125_fast(af);
        ufp64_fast a2_hi;
        ufp64_fast a2_lo;
        detail::math::exact_mul_pair(af, af, a2_hi, a2_lo);
        int64_t lo_q62 = detail::math::to_q62_unit(-a2_lo);
        detail::math::exp_parts ep = detail::math::exp_core_q61(-a2_hi, lo_q62, 0);
        ufp64_fast y = detail::math::from_q61(ep.val_q61);
        ufp64_fast val = detail::math::fast_ldexp(detail::math::fast_mul(ex, y), ep.k);
        res = signbit(x) ? detail::math::fast_sub(ufp64_fast{2.0}, val) : val;
    }
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::erfc_exact_rne(static_cast<double>(x))};
    }
    return T{std::erfc(static_cast<double>(x))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_HYPERBOLIC_CUH
