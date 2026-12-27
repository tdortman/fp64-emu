#ifndef FP64_EMU_DETAIL_MATH_EXTRA_CUH
#define FP64_EMU_DETAIL_MATH_EXTRA_CUH

#ifndef FP64_EMU_MATH_CUH
    #include <fp64_emu/math.cuh>
#endif

// Extended elementary and special math functions:
// sinpi, cospi, sincospi, asin, acos, asinh, acosh, atanh, erf, normcdf, erfinv, erfcinv,
// lgamma, tgamma.
//
// Correctly rounded IEEE-754 RNE for ufp64 (0 FP64 SASS, bit-identical host & device).
// Included at the bottom of <fp64_emu/math.cuh>.

#include <fp64_emu/detail/math/cr_mpf_special.cuh>
#include <fp64_emu/detail/math/cr_mpf_trig.cuh>

namespace fp64_emu::detail::math {

#if defined(__CUDACC__) || defined(__CUDA__)
    #define FP64_EMU_EXTRA_TABLE __device__ static constexpr
#else
    #define FP64_EMU_EXTRA_TABLE inline constexpr
#endif

// Degree-14 Chebyshev polynomial for (asin(x) - x) / x^3 on z = x^2 in [0, 0.25] (Q62, err <
// 7e-20).
FP64_EMU_EXTRA_TABLE int64_t kAsinTailQ62[15] = {
    768614336404564651LL,
    345876451382053686LL,
    205878840108486639LL,
    140111988392875164LL,
    103173374152130698LL,
    80025469041622823LL,
    64402241050851222LL,
    53260761258721022LL,
    45161094345311884LL,
    37519893115739124LL,
    40559806554925612LL,
    1756374608702502LL,
    104009954096013017LL,
    -110775211155905312LL,
    141665317478423523LL,
};

// Degree-13 Chebyshev polynomial for erf(x) / x on z = x^2 in [0, 0.7225] (Q61, err < 3e-23).
FP64_EMU_EXTRA_TABLE int64_t kErfDivXQ61[14] = {
    2601865214189558307LL,
    -867288404729852769LL,
    260186521418955828LL,
    -61949171766417952LL,
    12045672287912722LL,
    -1971110010728585LL,
    277977052646368LL,
    -34416205795632LL,
    3795902604709LL,
    -377364600158LL,
    34132748692LL,
    -2821934933LL,
    207918878LL,
    -11079261LL,
};

// Degree-22 Chebyshev polynomial for lgamma(2 + t) / t on t in [-0.5, 0.5] (Q62, err < 2e-22).
FP64_EMU_EXTRA_TABLE int64_t kLgamma2DivTQ62[23] = {
    1949748606983720471LL, 1487116709445740102LL, -310607665075945888LL, 94912226474346543LL,
    -34059842417317827LL,  13330126078401376LL,   -5500606538026873LL,   2350435821239246LL,
    -1029119679488243LL,   458666822100313LL,     -207185698295181LL,    94572810607515LL,
    -43531948495731LL,     20175676285486LL,      -9404301709730LL,      4403697788468LL,
    -2071250719717LL,      982899528958LL,        -465511614624LL,       206648141084LL,
    -98337545128LL,        70027560287LL,         -33531058211LL,
};

// Stirling series B_{2k} / (2k * (2k - 1)) for k = 1..8 (Q62).
FP64_EMU_EXTRA_TABLE int64_t kStirlingQ62[8] = {
    384307168202282325LL,
    -12810238940076078LL,
    3660068268593165LL,
    -2745051201444874LL,
    3881890587901842LL,
    -8843032075517053LL,
    29562089861714025LL,
    -136278336018397566LL,
};

#undef FP64_EMU_EXTRA_TABLE

#if FP64_EMU_IS_DEVICE_CODE

// Exact range reduction of x for sinpi/cospi: x = 0.5 * q + r with |r| <= 0.25, q in {0,1,2,3}.
FP64_EMU_DEVICE void sinpi_reduce_fast(ufp64_fast ax, uint32_t& q, ufp64_fast& r) noexcept {
    // Multiply by 2, round to nearest even integer via exact bit mask.
    ufp64_fast ax2 = fast_ldexp(ax, 1);
    ufp64_fast n = rint(ax2);
    r = fast_sub(ax, fast_ldexp(n, -1));
    // Extract low 2 bits of integer n (|ax| < 2^52 -> n < 2^53).
    bool neg_n = false;
    uint64_t mag_n = 0ULL;
    int32_t e_n = 0;
    detail::unpacked::normalize_60(n, neg_n, mag_n, e_n);
    if (iszero(n) || e_n > 54) {
        q = 0u;
    } else if (e_n >= 0) {
        q = static_cast<uint32_t>((mag_n >> (60 - e_n)) & 3ULL);
    } else {
        q = 0u;
    }
}

FP64_EMU_DEVICE_NOINLINE void
sincospi_core_fast(ufp64_fast x, ufp64_fast& s_out, ufp64_fast& c_out) noexcept {
    bool neg_x = signbit(x);
    ufp64_fast ax = abs(x);
    const ufp64_fast pzero = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);

    // |x| >= 2^52 is always an integer; |x| >= 2^53 is always an even integer.
    if (ax.exp >= 52.0f) {
        s_out = neg_x ? -pzero : pzero;
        if (ax.exp >= 53.0f) {
            c_out = one;
        } else {
            bool neg_n = false;
            uint64_t mag_n = 0ULL;
            int32_t e_n = 0;
            detail::unpacked::normalize_60(ax, neg_n, mag_n, e_n);
            bool odd = ((mag_n >> (60 - e_n)) & 1ULL) != 0ULL;
            c_out = odd ? -one : one;
        }
        return;
    }

    uint32_t q = 0u;
    ufp64_fast r{};
    sinpi_reduce_fast(ax, q, r);

    // Handle exact integer (r == 0, q even) and exact half-integer (r == 0, q odd) with IEEE signs.
    if (iszero(r)) {
        if ((q & 1u) == 0u) {
            s_out = neg_x ? -pzero : pzero;
            c_out = (q == 2u) ? -one : one;
        } else {
            ufp64_fast s_mag = (q == 3u) ? -one : one;
            s_out = neg_x ? -s_mag : s_mag;
            c_out = pzero;  // cospi(+-half-integer) = +0.0 per IEEE-754.
        }
        return;
    }

    // t = pi * r (|t| <= pi/4) computed in 61-bit accuracy (pi_hi + pi_lo).
    const ufp64_fast pi_hi = ufp64_fast{3.141592653589793115997963468544185161590576171875};
    const ufp64_fast pi_lo = ufp64_fast{1.22464679914735320717376402945839660462569212467758e-16};
    ufp64_fast t_hi{};
    ufp64_fast t_lo{};
    exact_mul_pair(r, pi_hi, t_hi, t_lo);
    ufp64_fast t_rem = fast_fma(r, pi_lo, t_lo);

    ufp64_fast sr{};
    ufp64_fast cr{};
    if (t_hi.exp < -30.0f) {
        sr = fast_add(t_hi, t_rem);
        cr = one;
    } else if (t_hi.exp < -3.0f) {
        sr = eval_sin_small(t_hi, t_rem);
        cr = eval_cos_small(t_hi);
    } else {
        int64_t t_q62 = to_q62_unit(fast_add(t_hi, t_rem));
        int64_t z = mul_q62(t_q62, t_q62);
        sr = eval_sin_q62(t_q62, z);
        cr = eval_cos_q62(z);
    }

    ufp64_fast sf = ((q & 1u) == 0u) ? sr : cr;
    ufp64_fast cf = ((q & 1u) == 0u) ? cr : sr;
    if (q >= 2u) sf = -sf;
    if (q == 1u || q == 2u) cf = -cf;
    s_out = neg_x ? -sf : sf;
    c_out = cf;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast asin_small_fast(ufp64_fast ax) noexcept {
    if (ax.exp < -27.0f) return ax;
    ufp64_fast z = fast_sqr(ax);
    int64_t p_q62 = eval_horner_q62(to_q62_unit(z), kAsinTailQ62);
    return fast_fma(fast_mul(ax, z), from_q62(p_q62), ax);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_fast erf_core_fast(ufp64_fast xf) noexcept {
    bool neg_x = signbit(xf);
    ufp64_fast ax = abs(xf);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    if (ax.exp < -27.0f) {
        ufp64_fast r = fast_mul(xf, ufp64_fast::from_raw(1300932607094779154LL, 0.0f));
        return r;
    }
    if (ax >= ufp64_fast{6.0}) {
        return neg_x ? -one : one;
    }
    if (ax <= ufp64_fast{0.84375}) {
        ufp64_fast z = fast_sqr(ax);
        int64_t p_q61 = eval_horner_q62(to_q62_unit(z), kErfDivXQ61);
        ufp64_fast r = fast_mul(ax, from_q61(p_q61, 0.0f));
        return neg_x ? -r : r;
    }
    // |x| in (0.84375, 6.0): erf(|x|) = 1 - erfc(|x|), zero cancellation (erfc <= 0.233).
    // Compute erfc(|x|) in 61-bit ufp64_fast directly via erfc<ufp64_fast>.
    ufp64_fast ec = erfc(ax);
    ufp64_fast r = fast_sub(one, ec);
    return neg_x ? -r : r;
}

// Compute erfc(|x|) * exp(x^2) accurately in 61-bit ufp64_fast for x >= 0 (never underflows).
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_fast erfcx_fast(ufp64_fast x) noexcept {
    if (x >= ufp64_fast{20.0}) {
        ufp64_fast inv_x = fast_rcp(x);
        ufp64_fast w = fast_ldexp(fast_sqr(inv_x), -1);  // 1 / (2 x^2)
        ufp64_fast p = ufp64_fast{2027025.0};
        p = fast_fma(p, -w, ufp64_fast{135135.0});
        p = fast_fma(p, -w, ufp64_fast{10395.0});
        p = fast_fma(p, -w, ufp64_fast{945.0});
        p = fast_fma(p, -w, ufp64_fast{105.0});
        p = fast_fma(p, -w, ufp64_fast{15.0});
        p = fast_fma(p, -w, ufp64_fast{3.0});
        p = fast_fma(p, -w, ufp64_fast{1.0});
        p = fast_fma(p, -w, ufp64_fast{1.0});
        const ufp64_fast inv_sqrt_pi = ufp64_fast::from_raw(1300932607094779154LL, -1.0f);
        return fast_mul(fast_mul(inv_sqrt_pi, inv_x), p);
    }
    if (x > ufp64_fast{1.25}) {
        return erfcx_gt125_fast(x);
    }
    ufp64_fast a2_hi{};
    ufp64_fast a2_lo{};
    exact_mul_pair(x, x, a2_hi, a2_lo);
    exp_parts ep = exp_core_q61(a2_hi, to_q62_unit(a2_lo), 0);
    ufp64_fast ex2 = from_q61(ep.val_q61, static_cast<float>(ep.k));
    return fast_mul(erfc(x), ex2);
}

// Fast FP32 seed for erfcinv(p) on p in (0, 1], accurate to ~18-22 bits (Giles / Blair style).
FP64_EMU_NODISCARD FP64_EMU_DEVICE float erfcinv_seed_f32(ufp64_fast p) noexcept {
    // w = -ln(p) using unbounded-exponent fast log.
    float w = static_cast<float>(-log_core_fast<log_base::natural>(p));
    if (w < 1.38629436f) {
        // p in (0.25, 1]: y = 1 - p in [0, 0.75), central approximation for erfinv(y).
        float y = static_cast<float>(fast_sub(ufp64_fast{1.0}, p));
        float z = y * y;
        // Padé/polynomial seed for erfinv(y) on [0, 0.75]
        float s = 0.000124f;
        s = __fmaf_rn(s, z, 0.00055f);
        s = __fmaf_rn(s, z, 0.00195f);
        s = __fmaf_rn(s, z, 0.00635f);
        s = __fmaf_rn(s, z, 0.02006f);
        s = __fmaf_rn(s, z, 0.06200f);
        s = __fmaf_rn(s, z, 0.19437f);
        s = __fmaf_rn(s, z, 0.23201f);
        s = __fmaf_rn(s, z, 0.8862269f);
        return y * s;
    }
    // Tail: erfc(x) ~ exp(-x^2) / (sqrt(pi) * x) -> x ~ sqrt(w - 0.5 * ln(pi * w))
    float t = w - 0.5f * __logf(3.14159265f * w);
    float x0 = sqrtf(fmaxf(t, 0.01f));
    return x0;
}

// Central erfinv(ay) for ay in (0, 0.75] without 1 - ay cancellation.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_fast erfinv_central_fast(ufp64_fast ay) noexcept {
    const ufp64_fast half_sqrt_pi = ufp64_fast::from_raw(2043500160632187560LL, -1.0f);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    float y = static_cast<float>(ay);
    float z = y * y;
    float s = 0.000124f;
    s = __fmaf_rn(s, z, 0.00055f);
    s = __fmaf_rn(s, z, 0.00195f);
    s = __fmaf_rn(s, z, 0.00635f);
    s = __fmaf_rn(s, z, 0.02006f);
    s = __fmaf_rn(s, z, 0.06200f);
    s = __fmaf_rn(s, z, 0.19437f);
    s = __fmaf_rn(s, z, 0.23201f);
    s = __fmaf_rn(s, z, 0.8862269f);
    ufp64_fast x = ufp64_fast{y * s};
    FP64_EMU_NOUNROLL
    for (int it = 0; it < 3; ++it) {
        ufp64_fast err = fast_sub(erf_core_fast(x), ay);
        exp_parts ep = exp_core_q61(fast_sqr(x), 0LL, 0);
        ufp64_fast ex2 = from_q61(ep.val_q61, static_cast<float>(ep.k));
        ufp64_fast u = fast_mul(fast_mul(err, half_sqrt_pi), ex2);
        x = fast_sub(x, fast_div(u, fast_fma(x, u, one)));
    }
    return x;
}

// High-accuracy erfcinv(p) for p in (0, 1] via FP32 seed + Halley iterations in 61-bit ufp64_fast.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_fast erfcinv_pos_fast(ufp64_fast p) noexcept {
    const ufp64_fast half_sqrt_pi = ufp64_fast::from_raw(2043500160632187560LL, -1.0f);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    ufp64_fast x = ufp64_fast{erfcinv_seed_f32(p)};

    if (p >= ufp64_fast{0.25}) {
        // Solve erf(x) = 1 - p (well-conditioned near x = 0).
        ufp64_fast target = fast_sub(one, p);
        FP64_EMU_NOUNROLL
        for (int it = 0; it < 3; ++it) {
            ufp64_fast err = fast_sub(erf_core_fast(x), target);
            exp_parts ep = exp_core_q61(fast_sqr(x), 0LL, 0);
            ufp64_fast ex2 = from_q61(ep.val_q61, static_cast<float>(ep.k));
            ufp64_fast u = fast_mul(fast_mul(err, half_sqrt_pi), ex2);
            x = fast_sub(x, fast_div(u, fast_fma(x, u, one)));
        }
        return x;
    }

    // Tail p < 0.25: solve log(erfc(x)) = log(p) via erfcx(x) (never underflows down to 2^-1074!).
    // Wait: f(x) = erfc(x) - p -> u = (p * exp(x^2) - erfcx(x)) * (sqrt(pi)/2)
    // Even for p = 2^-1074, p * exp(x^2) stays O(1) in unbounded ufp64_fast!
    ufp64_fast ln_p = log_core_fast<log_base::natural>(p);
    FP64_EMU_NOUNROLL
    for (int it = 0; it < 3; ++it) {
        ufp64_fast x2_hi{};
        ufp64_fast x2_lo{};
        exact_mul_pair(x, x, x2_hi, x2_lo);
        // Compute p * exp(x^2) = exp(ln(p) + x^2) or direct multiplication in unbounded ufp64_fast.
        exp_parts ep = exp_core_q61(x2_hi, to_q62_unit(x2_lo), 0);
        ufp64_fast p_ex2 = fast_mul(p, from_q61(ep.val_q61, static_cast<float>(ep.k)));
        ufp64_fast ex = erfcx_fast(x);
        // On iteration 0, x may be off by ~0.05 so p_ex2 could be large; damp via log step first!
        if (it == 0) {
            // Newton on g(x) = -x^2 + ln(erfcx(x)) - ln(p): g'(x) = -2 / (sqrt(pi) * erfcx(x))
            ufp64_fast g = fast_sub(fast_sub(log_core_fast<log_base::natural>(ex), x2_hi), ln_p);
            ufp64_fast step = fast_mul(fast_mul(g, half_sqrt_pi), ex);
            x = fast_add(x, step);
        } else {
            ufp64_fast u = fast_mul(fast_sub(p_ex2, ex), half_sqrt_pi);
            x = fast_sub(x, fast_div(u, fast_fma(x, u, one)));
        }
    }
    return x;
}

// Compute lgamma(x) as (hi, lo) for positive finite x >= 12 (used by tgamma for <= 1 ULP up to
// 171.6).
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair lgamma_stirling_dd(ufp64_fast x) noexcept {
    ufp64_fast inv_x = fast_rcp(x);
    ufp64_fast inv_x2 = fast_sqr(inv_x);
    int64_t s_q62 = eval_horner_q62(to_q62_unit(inv_x2), kStirlingQ62);
    ufp64_fast corr = fast_mul(inv_x, from_q62(s_q62));

    // High-accuracy log(x) = log2_dd_fast(x) * ln(2).
    double_double_pair l2 = log2_dd_fast(x);
    const ufp64_fast ln2_hi = ufp64_fast{0.69314718055994528622676398299518041312694549560547};
    const ufp64_fast ln2_lo = ufp64_fast{2.3190468138462995584177714021365352059449144729297e-17};
    ufp64_fast lx_hi{};
    ufp64_fast lx_lo{};
    exact_mul_pair(l2.hi, ln2_hi, lx_hi, lx_lo);
    lx_lo = fast_fma(l2.hi, ln2_lo, fast_fma(l2.lo, ln2_hi, lx_lo));
    ufp64_fast lnx_hi{};
    ufp64_fast lnx_lo{};
    two_sum_fast(lx_hi, lx_lo, lnx_hi, lnx_lo);

    ufp64_fast xm = fast_sub(x, ufp64_fast{0.5});
    ufp64_fast p_hi{};
    ufp64_fast p_lo{};
    exact_mul_pair(xm, lnx_hi, p_hi, p_lo);
    p_lo = fast_fma(xm, lnx_lo, p_lo);

    ufp64_fast s1_hi{};
    ufp64_fast s1_lo{};
    two_sum_fast(p_hi, -x, s1_hi, s1_lo);
    const ufp64_fast half_ln_2pi_hi =
        ufp64_fast{0.91893853320467278056327131707803346216678619384766};
    const ufp64_fast half_ln_2pi_lo =
        ufp64_fast{-3.878294158067241439081994418193137645721435546875e-17};
    ufp64_fast s2_hi{};
    ufp64_fast s2_lo{};
    two_sum_fast(s1_hi, half_ln_2pi_hi, s2_hi, s2_lo);
    ufp64_fast lo =
        fast_add(fast_add(fast_add(s1_lo, s2_lo), fast_add(p_lo, half_ln_2pi_lo)), corr);
    ufp64_fast res_hi{};
    ufp64_fast res_lo{};
    two_sum_fast(s2_hi, lo, res_hi, res_lo);
    return {res_hi, res_lo};
}

// Full 61-bit multiply (error < 1/256 binary64 ULP) for chained products in gamma functions.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast mul_61_hi(ufp64_fast a, ufp64_fast b) noexcept {
    ufp64_fast hi{};
    ufp64_fast lo{};
    exact_mul_pair(a, b, hi, lo);
    return hi;
}

// Compute tgamma(x) for positive finite x in (0, 172) to <= 1 ULP.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_fast tgamma_pos_fast(ufp64_fast x) noexcept {
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    const ufp64_fast two = ufp64_fast{2.0};
    if (x < ufp64_fast{12.0}) {
        // Shift into [1.5, 2.5]: Gamma(x) = prod * exp(lgamma(y)), |lgamma(y)| < 0.3.
        ufp64_fast y = x;
        ufp64_fast num = one;
        ufp64_fast den = one;
        bool has_den = false;
        while (y < ufp64_fast{1.5}) {
            den = mul_61_hi(den, y);
            y = fast_add(y, one);
            has_den = true;
        }
        while (y > ufp64_fast{2.5}) {
            y = fast_sub(y, one);
            num = mul_61_hi(num, y);
        }
        ufp64_fast t = fast_sub(y, two);
        ufp64_fast lg = fast_mul(t, from_q62(eval_horner_q62(to_q62_unit(t), kLgamma2DivTQ62)));
        exp_parts ep = exp_core_q61(lg, 0LL, 0);
        ufp64_fast gy = from_q61(ep.val_q61, static_cast<float>(ep.k));
        ufp64_fast res = mul_61_hi(num, gy);
        return has_den ? fast_div(res, den) : res;
    }
    double_double_pair lg = lgamma_stirling_dd(x);
    exp_parts ep = exp_core_q61(lg.hi, to_q62_unit(lg.lo), 0);
    return from_q61(ep.val_q61, static_cast<float>(ep.k));
}

// Compute lgamma(x) for positive finite x > 0 in 61-bit ufp64_fast.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE ufp64_fast lgamma_pos_fast(ufp64_fast x) noexcept {
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    const ufp64_fast two = ufp64_fast{2.0};

    if (x < ufp64_fast{0.5}) {
        // lgamma(x) = lgamma(x + 2) - log(x) - log1p(x).
        ufp64_fast lg2 = fast_mul(x, from_q62(eval_horner_q62(to_q62_unit(x), kLgamma2DivTQ62)));
        return fast_sub(fast_sub(lg2, log_core_fast<log_base::natural>(x)), log1p(x));
    }
    if (x < ufp64_fast{1.5}) {
        // lgamma(1 + t) = lgamma(2 + t) - log1p(t), t = x - 1 in [-0.5, 0.5].
        ufp64_fast t = fast_sub(x, one);
        if (iszero(t)) {
            return ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        }
        ufp64_fast lg2 = fast_mul(t, from_q62(eval_horner_q62(to_q62_unit(t), kLgamma2DivTQ62)));
        return fast_sub(lg2, log1p(t));
    }
    if (x <= ufp64_fast{2.5}) {
        // lgamma(2 + t) = t * P(t), t = x - 2 in [-0.5, 0.5].
        ufp64_fast t = fast_sub(x, two);
        if (iszero(t)) {
            return ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        }
        return fast_mul(t, from_q62(eval_horner_q62(to_q62_unit(t), kLgamma2DivTQ62)));
    }
    if (x < ufp64_fast{12.0}) {
        // Reduce x into [1.5, 2.5]: lgamma(x) = lgamma(y) + log(prod).
        ufp64_fast y = x;
        ufp64_fast prod = one;
        while (y > ufp64_fast{2.5}) {
            y = fast_sub(y, one);
            prod = mul_61_hi(prod, y);
        }
        ufp64_fast t = fast_sub(y, two);
        ufp64_fast lg2 = fast_mul(t, from_q62(eval_horner_q62(to_q62_unit(t), kLgamma2DivTQ62)));
        return fast_add(lg2, log_core_fast<log_base::natural>(prod));
    }

    // Stirling's series for x >= 12 (remainder < 4e-19 < 2^-61):
    // lgamma(x) = (x - 0.5) * log(x) - x + 0.5*log(2*pi) + (1/x) * P(1/x^2).
    ufp64_fast inv_x = fast_rcp(x);
    ufp64_fast inv_x2 = fast_sqr(inv_x);
    int64_t s_q62 = eval_horner_q62(to_q62_unit(inv_x2), kStirlingQ62);
    ufp64_fast corr = fast_mul(inv_x, from_q62(s_q62));
    const ufp64_fast half_ln_2pi = ufp64_fast::from_raw(2118927992687080615LL, -1.0f);
    ufp64_fast lnx = log_core_fast<log_base::natural>(x);
    // For huge x > 2^58, (x - 0.5) * log(x) - x avoids x - 0.5 loss: x * (log(x) - 1).
    if (x.exp >= 58.0f) {
        return fast_mul(x, fast_sub(lnx, one));
    }
    // Use exact_mul_pair on (x - 0.5) * log(x) so subtracting x loses 0 bits!
    ufp64_fast xm = fast_sub(x, ufp64_fast{0.5});
    ufp64_fast p_hi{};
    ufp64_fast p_lo{};
    exact_mul_pair(xm, lnx, p_hi, p_lo);
    ufp64_fast main = fast_add(fast_sub(p_hi, x), p_lo);
    return fast_add(main, fast_add(half_ln_2pi, corr));
}

#else  // Host fallbacks for CUDA-only math functions (sinpi, cospi, erfinv, erfcinv, normcdf)

inline double host_sinpi(double x) noexcept {
    if (std::isnan(x) || std::isinf(x)) return std::numeric_limits<double>::quiet_NaN();
    if (x == 0.0) return x;
    double ax = std::fabs(x);
    if (ax >= 4503599627370496.0) return std::copysign(0.0, x);
    double n = std::rint(2.0 * ax);
    double r = ax - 0.5 * n;
    auto q = static_cast<unsigned int>(static_cast<long long>(n) & 3LL);
    if (r == 0.0) {
        if ((q & 1u) == 0u) return std::copysign(0.0, x);
        double v = (q == 3u) ? -1.0 : 1.0;
        return std::signbit(x) ? -v : v;
    }
    constexpr double kPi = 3.14159265358979323846;
    double s = ((q & 1u) == 0u) ? std::sin(kPi * r) : std::cos(kPi * r);
    if (q >= 2u) s = -s;
    return std::signbit(x) ? -s : s;
}

inline double host_cospi(double x) noexcept {
    if (std::isnan(x) || std::isinf(x)) return std::numeric_limits<double>::quiet_NaN();
    double ax = std::fabs(x);
    if (ax >= 9007199254740992.0) return 1.0;
    if (ax >= 4503599627370496.0) {
        return (static_cast<long long>(ax) & 1LL) ? -1.0 : 1.0;
    }
    double n = std::rint(2.0 * ax);
    double r = ax - 0.5 * n;
    auto q = static_cast<unsigned int>(static_cast<long long>(n) & 3LL);
    if (r == 0.0) {
        if ((q & 1u) != 0u) return 0.0;
        return (q == 2u) ? -1.0 : 1.0;
    }
    constexpr double kPi = 3.14159265358979323846;
    double c = ((q & 1u) == 0u) ? std::cos(kPi * r) : std::sin(kPi * r);
    if (q == 1u || q == 2u) c = -c;
    return c;
}

inline double host_erfcinv(double p) noexcept {
    if (std::isnan(p) || p < 0.0 || p > 2.0) return std::numeric_limits<double>::quiet_NaN();
    if (p == 0.0) return std::numeric_limits<double>::infinity();
    if (p == 2.0) return -std::numeric_limits<double>::infinity();
    if (p == 1.0) return 0.0;
    bool neg = (p > 1.0);
    double q = neg ? (2.0 - p) : p;
    constexpr double kHalfSqrtPi = 0.88622692545275801365;
    double w = -std::log(q);
    double x = (w < 1.38629436)
                   ? ((1.0 - q) * kHalfSqrtPi)
                   : std::sqrt(std::max(w - 0.5 * std::log(3.14159265358979323846 * w), 0.01));
    for (int it = 0; it < 6; ++it) {
        if (q >= 0.25) {
            double err = std::erf(x) - (1.0 - q);
            double u = err * kHalfSqrtPi * std::exp(x * x);
            x -= u / (1.0 + x * u);
        } else {
            double err = std::erfc(x) - q;
            if (x > 26.5) {
                double inv_x = 1.0 / x;
                double t = 0.5 * inv_x * inv_x;
                double ex = (0.56418958354775628695 * inv_x) *
                            (1.0 - t * (1.0 - t * (3.0 - t * (15.0 - t * (105.0 - t * 945.0)))));
                double g = -x * x + std::log(ex) - std::log(q);
                x += g * kHalfSqrtPi * ex;
            } else {
                double u = (-err) * kHalfSqrtPi * std::exp(x * x);
                x -= u / (1.0 + x * u);
            }
        }
    }
    return neg ? -x : x;
}

inline double host_erfinv(double y) noexcept {
    if (std::isnan(y) || y < -1.0 || y > 1.0) return std::numeric_limits<double>::quiet_NaN();
    if (y == 0.0) return y;
    if (y == 1.0) return std::numeric_limits<double>::infinity();
    if (y == -1.0) return -std::numeric_limits<double>::infinity();
    bool neg = std::signbit(y);
    double ay = std::fabs(y);
    double x = host_erfcinv(1.0 - ay);
    return neg ? -x : x;
}

inline double host_normcdf(double x) noexcept {
    if (std::isnan(x)) return x;
    return 0.5 * std::erfc(-x * 0.70710678118654752440);
}

#endif  // FP64_EMU_IS_DEVICE_CODE

}  // namespace fp64_emu::detail::math

namespace fp64_emu {

template <ufp64_like T>
FP64_EMU_HOST_DEVICE void sincospi(T x, T& s, T& c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        T nan = T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
        s = nan;
        c = nan;
        return;
    }
    if (iszero(x)) {
        s = x;
        c = T::from_raw(detail::unpacked::kOne, 0.0f);
        return;
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast xf = detail::math::to_fast(x);
        bool neg_x = signbit(xf);
        ufp64_fast ax = abs(xf);
        const T pzero = T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        const T one = T::from_raw(detail::unpacked::kOne, 0.0f);
        if (ax.exp >= 52.0f) {
            s = neg_x ? -pzero : pzero;
            if (ax.exp >= 53.0f) {
                c = one;
            } else {
                bool neg_n = false;
                uint64_t mag_n = 0ULL;
                int32_t e_n = 0;
                detail::unpacked::normalize_60(ax, neg_n, mag_n, e_n);
                bool odd = ((mag_n >> (60 - e_n)) & 1ULL) != 0ULL;
                c = odd ? -one : one;
            }
            return;
        }
        uint32_t q = 0u;
        ufp64_fast r{};
        detail::math::sinpi_reduce_fast(ax, q, r);
        if (iszero(r)) {
            if ((q & 1u) == 0u) {
                s = neg_x ? -pzero : pzero;
                c = (q == 2u) ? -one : one;
            } else {
                T s_mag = (q == 3u) ? -one : one;
                s = neg_x ? -s_mag : s_mag;
                c = pzero;
            }
            return;
        }
        T s_out{};
        T c_out{};
        bool s_ok = false;
        bool c_ok = false;
        bool swap = (q & 1u) != 0u;
        if (r.exp < -8.0f) {
            auto pi_dd = detail::math::q94_to_dd(
                detail::math::kAtanAnchorQ62[3], detail::math::kAtanAnchorLo32[3], 1.0f
            );
            ufp64_fast t_hi{}, t_lo{};
            detail::math::exact_mul_pair(r, pi_dd.hi, t_hi, t_lo);
            t_lo = detail::math::fast_fma(r, pi_dd.lo, t_lo);
            auto sr_dd = detail::math::eval_sin_small_dd(t_hi, t_lo);
            auto cr_dd = detail::math::eval_cos_small_dd(t_hi, t_lo);
            auto sf_dd = swap ? cr_dd : sr_dd;
            auto cf_dd = swap ? sr_dd : cr_dd;
            // |r| < 2^-8 => |t| = |pi*r| < 2^-6.34 => t^3/6 < 2^-15.3*|t|, fast_mul (2^-56) =>
            // rel err <= 2^-69.3 (2^-16.3 ULP). Margin 1u<<18 (2^-14 ULP).
            s_ok = detail::math::try_finish_rne_dd<T>(sf_dd.hi, sf_dd.lo, 1u << 18, s_out);
            c_ok = detail::math::try_finish_rne_dd<T>(cf_dd.hi, cf_dd.lo, 1u << 18, c_out);
        } else {
            uint64_t r2_hi = 0ULL;
            uint32_t r2_lo = 0u;
            detail::math::to_q94_parts(detail::math::fast_ldexp(r, 1), r2_hi, r2_lo);
            int64_t t_hi = 0LL, t_lo = 0LL;
            detail::math::mul_q62_q94(
                static_cast<int64_t>(r2_hi),
                static_cast<int64_t>(r2_lo),
                detail::math::kHalfPiQ62,
                detail::math::kHalfPiRem32,
                t_hi,
                t_lo
            );
            int64_t sr_hi = 0LL, sr_lo = 0LL;
            int64_t cr_hi = 0LL, cr_lo = 0LL;
            detail::math::eval_sin_q94(t_hi, t_lo, sr_hi, sr_lo);
            detail::math::eval_cos_q94(t_hi, t_lo, cr_hi, cr_lo);
            // |r| >= 2^-8 => |t| >= 2^-6.35: eval_sin_q94 abs err <= 4*2^-74 => rel <= 2^-65.65
            // (2^-12.65 ULP). Margin 1u<<21 (2^-11 ULP).
            s_ok = detail::math::try_finish_rne_q93<T>(
                swap ? cr_hi : sr_hi, swap ? cr_lo : sr_lo, -2, 1u << 21, s_out
            );
            c_ok = detail::math::try_finish_rne_q93<T>(
                swap ? sr_hi : cr_hi, swap ? sr_lo : cr_lo, -2, 1u << 21, c_out
            );
        }
        bool neg_s = (q >= 2u) ^ neg_x;
        bool neg_c = (q == 1u || q == 2u);
        s = FP64_EMU_LIKELY(s_ok) ? (neg_s ? -s_out : s_out)
                                  : T{detail::math::cr::sinpi_exact_rne(static_cast<double>(x))};
        c = FP64_EMU_LIKELY(c_ok) ? (neg_c ? -c_out : c_out)
                                  : T{detail::math::cr::cospi_exact_rne(static_cast<double>(x))};
        return;
    }

    ufp64_fast sf{};
    ufp64_fast cf{};
    detail::math::sincospi_core_fast(detail::math::to_fast(x), sf, cf);
    s = detail::math::finish<T>(sf);
    c = detail::math::finish<T>(cf);
#else
    double d = static_cast<double>(x);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        s = T{detail::math::cr::sinpi_exact_rne(d)};
        c = T{detail::math::cr::cospi_exact_rne(d)};
    } else {
        s = T{detail::math::host_sinpi(d)};
        c = T{detail::math::host_cospi(d)};
    }
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T sinpi(T x) noexcept {
    T s{};
    T c{};
    sincospi(x, s, c);
    return s;
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cospi(T x) noexcept {
    T s{};
    T c{};
    sincospi(x, s, c);
    return c;
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T asin(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    if (ax > one) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        if (ax.exp < -27.0f) return x;
        const ufp64_fast zero =
            ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        ufp64_fast r_hi{}, r_lo{};
        if (ax <= ufp64_fast{0.5}) {
            ufp64_fast z_hi{}, z_lo{}, d_hi{}, d_e{};
            detail::math::exact_mul_pair(ax, ax, z_hi, z_lo);
            detail::math::two_sum_fast(one, -z_hi, d_hi, d_e);
            auto s = detail::math::dd_sqrt(d_hi, detail::math::fast_sub(d_e, z_lo));
            auto q = detail::math::dd_div(ax, zero, s.hi, s.lo);
            auto a = detail::math::atan_pos_dd(q.hi, q.lo);
            r_hi = a.hi;
            r_lo = a.lo;
        } else if (ax == one) {
            auto pio2 = detail::math::q94_to_dd(
                detail::math::kAtanAnchorQ62[3], detail::math::kAtanAnchorLo32[3]
            );
            r_hi = pio2.hi;
            r_lo = pio2.lo;
        } else {
            ufp64_fast d = detail::math::fast_ldexp(detail::math::fast_sub(one, ax), -1);
            auto s = detail::math::dd_sqrt(d, zero);
            auto c = detail::math::dd_sqrt(detail::math::fast_sub(one, d), zero);
            auto q = detail::math::dd_div(s.hi, s.lo, c.hi, c.lo);
            auto t = detail::math::atan_pos_dd(q.hi, q.lo);
            auto pio2 = detail::math::q94_to_dd(
                detail::math::kAtanAnchorQ62[3], detail::math::kAtanAnchorLo32[3]
            );
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(pio2.hi, -detail::math::fast_ldexp(t.hi, 1), s_hi, s_e);
            r_hi = s_hi;
            r_lo = detail::math::fast_add(
                s_e, detail::math::fast_sub(pio2.lo, detail::math::fast_ldexp(t.lo, 1))
            );
        }
        // atan_pos_dd rel err <= 2^-69.6 (2^-16.6 ULP); pi/2 - 2*t adds <= 2^-75. Margin 1u<<18.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 18, out))) {
            return signbit(x) ? -out : out;
        }
        return T{detail::math::cr::asin_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast res{};
    if (ax <= ufp64_fast{0.5}) {
        res = detail::math::asin_small_fast(ax);
    } else {
        // |x| in (0.5, 1]: 1 - |x| is Sterbenz-exact; s = sqrt((1 - |x|) / 2) in [0, 0.5].
        ufp64_fast s =
            detail::math::fast_sqrt(detail::math::fast_ldexp(detail::math::fast_sub(one, ax), -1));
        ufp64_fast as = detail::math::asin_small_fast(s);
        const ufp64_fast pio2_hi = ufp64_fast{1.5707963267948965579989817342720925807952880859375};
        const ufp64_fast pio2_lo =
            ufp64_fast{6.1232339957367660358688201472919830231284606233879e-17};
        res = detail::math::fast_add(
            detail::math::fast_sub(pio2_hi, detail::math::fast_ldexp(as, 1)), pio2_lo
        );
    }
    ufp64_fast out = signbit(x) ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::asin_exact_rne(static_cast<double>(x))};
    }
    return T{std::asin(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T acos(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast ax = abs(xf);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    if (ax > one) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (xf == one) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        const ufp64_fast zero =
            ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        ufp64_fast r_hi{}, r_lo{};
        if (ax <= ufp64_fast{0.5}) {
            auto pio2 = detail::math::q94_to_dd(
                detail::math::kAtanAnchorQ62[3], detail::math::kAtanAnchorLo32[3]
            );
            if (iszero(x)) {
                r_hi = pio2.hi;
                r_lo = pio2.lo;
            } else {
                ufp64_fast z_hi{}, z_lo{}, d_hi{}, d_e{};
                detail::math::exact_mul_pair(ax, ax, z_hi, z_lo);
                detail::math::two_sum_fast(one, -z_hi, d_hi, d_e);
                auto s = detail::math::dd_sqrt(d_hi, detail::math::fast_sub(d_e, z_lo));
                auto q = detail::math::dd_div(ax, zero, s.hi, s.lo);
                auto a = detail::math::atan_pos_dd(q.hi, q.lo);
                ufp64_fast ah = signbit(x) ? -a.hi : a.hi;
                ufp64_fast al = signbit(x) ? -a.lo : a.lo;
                ufp64_fast s_hi{}, s_e{};
                detail::math::two_sum_fast(pio2.hi, -ah, s_hi, s_e);
                r_hi = s_hi;
                r_lo = detail::math::fast_add(s_e, detail::math::fast_sub(pio2.lo, al));
            }
        } else if (ax == one) {
            auto pi_dd = detail::math::q94_to_dd(
                detail::math::kAtanAnchorQ62[3], detail::math::kAtanAnchorLo32[3], 1.0f
            );
            r_hi = pi_dd.hi;
            r_lo = pi_dd.lo;
        } else {
            ufp64_fast d = detail::math::fast_ldexp(detail::math::fast_sub(one, ax), -1);
            auto s = detail::math::dd_sqrt(d, zero);
            auto c = detail::math::dd_sqrt(detail::math::fast_sub(one, d), zero);
            auto q = detail::math::dd_div(s.hi, s.lo, c.hi, c.lo);
            auto t = detail::math::atan_pos_dd(q.hi, q.lo);
            ufp64_fast t2_hi = detail::math::fast_ldexp(t.hi, 1);
            ufp64_fast t2_lo = detail::math::fast_ldexp(t.lo, 1);
            if (!signbit(x)) {
                r_hi = t2_hi;
                r_lo = t2_lo;
            } else {
                auto pi_dd = detail::math::q94_to_dd(
                    detail::math::kAtanAnchorQ62[3], detail::math::kAtanAnchorLo32[3], 1.0f
                );
                ufp64_fast s_hi{}, s_e{};
                detail::math::two_sum_fast(pi_dd.hi, -t2_hi, s_hi, s_e);
                r_hi = s_hi;
                r_lo = detail::math::fast_add(s_e, detail::math::fast_sub(pi_dd.lo, t2_lo));
            }
        }
        // atan_pos_dd rel err <= 2^-69.6 (2^-16.6 ULP). Margin 1u<<18 (2^-14 ULP).
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 18, out))) {
            return out;
        }
        return T{detail::math::cr::acos_exact_rne(static_cast<double>(x))};
    }

    const ufp64_fast pio2_hi = ufp64_fast{1.5707963267948965579989817342720925807952880859375};
    const ufp64_fast pio2_lo = ufp64_fast{6.1232339957367660358688201472919830231284606233879e-17};
    ufp64_fast res{};
    if (ax <= ufp64_fast{0.5}) {
        ufp64_fast a = detail::math::asin_small_fast(ax);
        if (signbit(x)) a = -a;
        res = detail::math::fast_add(detail::math::fast_sub(pio2_hi, a), pio2_lo);
    } else if (!signbit(x)) {
        // x in (0.5, 1]: acos(x) = 2 * asin(sqrt((1 - x) / 2)) (exact 0 at x = 1).
        ufp64_fast s =
            detail::math::fast_sqrt(detail::math::fast_ldexp(detail::math::fast_sub(one, ax), -1));
        res = detail::math::fast_ldexp(detail::math::asin_small_fast(s), 1);
    } else {
        // x in [-1, -0.5): acos(x) = pi - 2 * asin(sqrt((1 + x) / 2)).
        ufp64_fast s =
            detail::math::fast_sqrt(detail::math::fast_ldexp(detail::math::fast_sub(one, ax), -1));
        const ufp64_fast pi_hi = ufp64_fast{3.141592653589793115997963468544185161590576171875};
        const ufp64_fast pi_lo =
            ufp64_fast{1.22464679914735320717376402945839660462569212467758e-16};
        res = detail::math::fast_add(
            detail::math::fast_sub(
                pi_hi, detail::math::fast_ldexp(detail::math::asin_small_fast(s), 1)
            ),
            pi_lo
        );
    }
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::acos_exact_rne(static_cast<double>(x))};
    }
    return T{std::acos(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T asinh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x) || isinf(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast r_hi{}, r_lo{};
        // For x >= 2^40, 1/(4*x^2) <= 2^-82 (< 2^-33 ULP of ln(2x)).
        if (ax.exp >= 40.0f) {
            auto lg = detail::math::log_dd_fast<detail::math::log_base::natural>(ax);
            auto ln2 = detail::math::q94_to_dd(detail::math::kLn2Q62, detail::math::kLn2Lo32);
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(lg.hi, ln2.hi, s_hi, s_e);
            r_hi = s_hi;
            r_lo = detail::math::fast_add(s_e, detail::math::fast_add(lg.lo, ln2.lo));
        } else {
            ufp64_fast z_hi{}, z_lo{}, s_hi{}, s_e{};
            detail::math::exact_mul_pair(ax, ax, z_hi, z_lo);
            detail::math::two_sum_fast(one, z_hi, s_hi, s_e);
            auto sq = detail::math::dd_sqrt(s_hi, detail::math::fast_add(s_e, z_lo));
            if (ax.exp < -4.0f) {
                ufp64_fast d_hi{}, d_e{};
                detail::math::two_sum_fast(one, sq.hi, d_hi, d_e);
                ufp64_fast dn_hi{}, dn_lo{};
                detail::math::two_sum_fast(d_hi, detail::math::fast_add(d_e, sq.lo), dn_hi, dn_lo);
                auto q = detail::math::dd_div(z_hi, z_lo, dn_hi, dn_lo);
                ufp64_fast u_hi{}, u_e{};
                detail::math::two_sum_fast(ax, q.hi, u_hi, u_e);
                auto lp = detail::math::log1p_dd_pos(u_hi, detail::math::fast_add(u_e, q.lo));
                r_hi = lp.hi;
                r_lo = lp.lo;
            } else {
                ufp64_fast u_hi{}, u_e{};
                detail::math::two_sum_fast(ax, sq.hi, u_hi, u_e);
                auto lg = detail::math::log_dd_fast<detail::math::log_base::natural>(u_hi);
                r_hi = lg.hi;
                r_lo = detail::math::fast_add(
                    lg.lo, detail::math::fast_div(detail::math::fast_add(u_e, sq.lo), u_hi)
                );
            }
        }
        // log1p_dd_pos (<= 2^-16.6 ULP) / Q94 log_dd_fast (<= 2^-27 ULP). Margin 1u<<18.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 18, out))) {
            return signbit(x) ? -out : out;
        }
        return T{detail::math::cr::asinh_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast res{};
    if (ax.exp >= 28.0f) {
        const ufp64_fast ln2 = detail::math::from_q62(detail::math::kLn2Q62);
        res = detail::math::fast_add(
            detail::math::log_core_fast<detail::math::log_base::natural>(ax), ln2
        );
    } else if (ax >= ufp64_fast{2.0}) {
        ufp64_fast sq = detail::math::fast_sqrt(detail::math::fast_fma(ax, ax, one));
        res = detail::math::log_core_fast<detail::math::log_base::natural>(
            detail::math::fast_add(ax, sq)
        );
    } else {
        ufp64_fast x2 = detail::math::fast_sqr(ax);
        ufp64_fast denom =
            detail::math::fast_add(one, detail::math::fast_sqrt(detail::math::fast_add(one, x2)));
        res = log1p(detail::math::fast_add(ax, detail::math::fast_div(x2, denom)));
    }
    ufp64_fast out = signbit(x) ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::asinh_exact_rne(static_cast<double>(x))};
    }
    return T{std::asinh(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T acosh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    ufp64_fast xf = detail::math::to_fast(x);
    if (xf < one) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    if (xf == one) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast r_hi{}, r_lo{};
        // For x >= 2^40, 1/(4*x^2) <= 2^-82 (< 2^-33 ULP of ln(2x)).
        if (xf.exp >= 40.0f) {
            auto lg = detail::math::log_dd_fast<detail::math::log_base::natural>(xf);
            auto ln2 = detail::math::q94_to_dd(detail::math::kLn2Q62, detail::math::kLn2Lo32);
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(lg.hi, ln2.hi, s_hi, s_e);
            r_hi = s_hi;
            r_lo = detail::math::fast_add(s_e, detail::math::fast_add(lg.lo, ln2.lo));
        } else {
            ufp64_fast d_hi{}, d_lo{};
            detail::math::two_sum_fast(xf, -one, d_hi, d_lo);
            ufp64_fast d2_hi{}, d2_lo{};
            detail::math::exact_mul_pair(d_hi, d_hi, d2_hi, d2_lo);
            ufp64_fast w_hi{}, w_e{};
            detail::math::two_sum_fast(detail::math::fast_ldexp(d_hi, 1), d2_hi, w_hi, w_e);
            ufp64_fast w_lo = detail::math::fast_add(
                w_e,
                detail::math::fast_add(
                    detail::math::fast_ldexp(d_lo, 1),
                    detail::math::fast_fma(detail::math::fast_ldexp(d_hi, 1), d_lo, d2_lo)
                )
            );
            auto sq = detail::math::dd_sqrt(w_hi, w_lo);
            ufp64_fast u_hi{}, u_e{};
            detail::math::two_sum_fast(d_hi, sq.hi, u_hi, u_e);
            auto lp = detail::math::log1p_dd_pos(
                u_hi, detail::math::fast_add(u_e, detail::math::fast_add(d_lo, sq.lo))
            );
            r_hi = lp.hi;
            r_lo = lp.lo;
        }
        // log1p_dd_pos (<= 2^-16.6 ULP) / Q94 log_dd_fast (<= 2^-27 ULP). Margin 1u<<18.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 18, out))) {
            return out;
        }
        return T{detail::math::cr::acosh_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast res{};
    if (xf.exp >= 28.0f) {
        const ufp64_fast ln2 = detail::math::from_q62(detail::math::kLn2Q62);
        res = detail::math::fast_add(
            detail::math::log_core_fast<detail::math::log_base::natural>(xf), ln2
        );
    } else if (xf >= ufp64_fast{2.0}) {
        ufp64_fast sq = detail::math::fast_sqrt(detail::math::fast_fma(xf, xf, -one));
        res = detail::math::log_core_fast<detail::math::log_base::natural>(
            detail::math::fast_add(xf, sq)
        );
    } else {
        ufp64_fast t = detail::math::fast_sub(xf, one);
        ufp64_fast sq =
            detail::math::fast_sqrt(detail::math::fast_fma(t, t, detail::math::fast_ldexp(t, 1)));
        res = log1p(detail::math::fast_add(t, sq));
    }
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::acosh_exact_rne(static_cast<double>(x))};
    }
    return T{std::acosh(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T atanh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    if (ax > one) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (ax == one) {
        return T::from_raw(
            signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    if (ax.exp < -28.0f) return x;
    if constexpr (detail::unpacked::is_exact_v<T>) {
        const ufp64_fast zero =
            ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        ufp64_fast r_hi{}, r_lo{};
        if (ax.exp < -7.0f) {
            ufp64_fast den_hi{}, den_lo{};
            detail::math::two_sum_fast(one, -ax, den_hi, den_lo);
            auto q = detail::math::dd_div(detail::math::fast_ldexp(ax, 1), zero, den_hi, den_lo);
            auto lp = detail::math::log1p_dd_pos(q.hi, q.lo);
            r_hi = detail::math::fast_ldexp(lp.hi, -1);
            r_lo = detail::math::fast_ldexp(lp.lo, -1);
        } else {
            ufp64_fast p_hi{}, p_lo{}, m_hi{}, m_lo{};
            detail::math::two_sum_fast(one, ax, p_hi, p_lo);
            detail::math::two_sum_fast(one, -ax, m_hi, m_lo);
            auto q = detail::math::dd_div(p_hi, p_lo, m_hi, m_lo);
            auto lg = detail::math::log_dd_fast<detail::math::log_base::natural>(q.hi);
            r_hi = detail::math::fast_ldexp(lg.hi, -1);
            r_lo = detail::math::fast_ldexp(
                detail::math::fast_add(lg.lo, detail::math::fast_div(q.lo, q.hi)), -1
            );
        }
        // log1p_dd_pos (<= 2^-16.6 ULP) / Q94 log_dd_fast (<= 2^-27 ULP). Margin 1u<<18.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 18, out))) {
            return signbit(x) ? -out : out;
        }
        return T{detail::math::cr::atanh_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast t =
        detail::math::fast_div(detail::math::fast_ldexp(ax, 1), detail::math::fast_sub(one, ax));
    ufp64_fast res = detail::math::fast_ldexp(log1p(t), -1);
    ufp64_fast out = signbit(x) ? -res : res;
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::atanh_exact_rne(static_cast<double>(x))};
    }
    return T{std::atanh(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T erf(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    if (isinf(x)) {
        return T::from_raw(signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, 0.0f);
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast ax = detail::math::to_fast(abs(x));
        if (ax >= ufp64_fast{6.0}) {
            return T::from_raw(signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, 0.0f);
        }
        const ufp64_fast zero =
            ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        ufp64_fast r_hi{}, r_lo{};
        if (ax <= ufp64_fast{0.84375}) {
            auto e = detail::math::erf_small_dd(ax, zero);
            r_hi = e.hi;
            r_lo = e.lo;
        } else {
            ufp64_fast a2_hi{}, a2_lo{};
            if (ax > ufp64_fast{1.25}) {
                detail::math::exact_mul_pair(ax, ax, a2_hi, a2_lo);
            }
            auto ec = detail::math::erfc_pos_dd(ax, zero, -a2_hi, -a2_lo);
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(ufp64_fast{1.0}, -ec.hi, s_hi, s_e);
            r_hi = s_hi;
            r_lo = detail::math::fast_sub(s_e, ec.lo);
        }
        // erf_small_dd / 1 - erfc_pos_dd: Q94 Chebyshev + exp_core_q93_dd => rel err <= 2^-71
        // (2^-18 ULP). Margin 1u<<16 (2^-16 ULP) gives 4x headroom.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 16, out))) {
            return signbit(x) ? -out : out;
        }
        return T{detail::math::cr::erf_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast res = detail::math::erf_core_fast(detail::math::to_fast(x));
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::erf_exact_rne(static_cast<double>(x))};
    }
    return T{std::erf(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T normcdf(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    ufp64_fast xf = detail::math::to_fast(x);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    const ufp64_fast pzero = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (xf >= ufp64_fast{8.5}) return detail::math::finish<T>(one);
    if (xf <= ufp64_fast{-39.0}) return detail::math::finish<T>(pzero);
    const ufp64_fast inv_sqrt2_hi =
        ufp64_fast{0.70710678118654757273731092936941422522068023681641};
    const ufp64_fast inv_sqrt2_lo =
        ufp64_fast{-4.8336466567264567255250368128031607577611420312143e-17};
    if constexpr (detail::unpacked::is_exact_v<T>) {
        ufp64_fast u_p{}, u_e{};
        detail::math::exact_mul_pair(xf, inv_sqrt2_hi, u_p, u_e);
        ufp64_fast u_hi{}, u_lo{};
        detail::math::two_sum_fast(u_p, detail::math::fast_fma(xf, inv_sqrt2_lo, u_e), u_hi, u_lo);
        ufp64_fast r_hi{}, r_lo{};
        if (abs(u_hi) <= ufp64_fast{0.84375}) {
            auto e = detail::math::erf_small_dd(u_hi, u_lo);
            ufp64_fast s_hi{}, s_e{};
            detail::math::two_sum_fast(
                ufp64_fast{0.5}, detail::math::fast_ldexp(e.hi, -1), s_hi, s_e
            );
            r_hi = s_hi;
            r_lo = detail::math::fast_add(s_e, detail::math::fast_ldexp(e.lo, -1));
        } else {
            ufp64_fast x2_hi{}, x2_lo{};
            detail::math::exact_mul_pair(xf, xf, x2_hi, x2_lo);
            ufp64_fast au_hi = abs(u_hi);
            ufp64_fast au_lo = signbit(x) ? -u_lo : u_lo;
            auto ec = detail::math::erfc_pos_dd(
                au_hi,
                au_lo,
                detail::math::fast_ldexp(-x2_hi, -1),
                detail::math::fast_ldexp(-x2_lo, -1)
            );
            if (!signbit(x)) {
                ufp64_fast s_hi{}, s_e{};
                detail::math::two_sum_fast(one, -detail::math::fast_ldexp(ec.hi, -1), s_hi, s_e);
                r_hi = s_hi;
                r_lo = detail::math::fast_sub(s_e, detail::math::fast_ldexp(ec.lo, -1));
            } else {
                r_hi = detail::math::fast_ldexp(ec.hi, -1);
                r_lo = detail::math::fast_ldexp(ec.lo, -1);
            }
        }
        // normcdf via erfc_pos_dd(x / sqrt(2)): Q94 Chebyshev + exp_core_q93_dd => rel err <= 2^-71
        // (2^-18 ULP). Margin 1u<<16 (2^-16 ULP) gives 4x headroom.
        T out{};
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 16, out))) {
            return out;
        }
        return T{detail::math::cr::normcdf_exact_rne(static_cast<double>(x))};
    }

    ufp64_fast u_hi{};
    ufp64_fast u_lo{};
    detail::math::exact_mul_pair(xf, inv_sqrt2_hi, u_hi, u_lo);
    ufp64_fast u = detail::math::fast_add(u_hi, detail::math::fast_fma(xf, inv_sqrt2_lo, u_lo));
    ufp64_fast res{};
    if (abs(xf) < ufp64_fast{0.85}) {
        ufp64_fast e = detail::math::erf_core_fast(u);
        res = detail::math::fast_add(ufp64_fast{0.5}, detail::math::fast_ldexp(e, -1));
    } else if (!signbit(x)) {
        res = detail::math::fast_sub(one, detail::math::fast_ldexp(erfc(u), -1));
    } else {
        // Negative tail x <= -0.85: normcdf(x) = 0.5 * erfc(-x / sqrt(2)).
        // Use exact -x^2/2 = -u^2 with zero rounding loss in the exponent for tail accuracy.
        ufp64_fast neg_u = -u;
        if (neg_u >= ufp64_fast{2.0}) {
            ufp64_fast x2_hi{};
            ufp64_fast x2_lo{};
            detail::math::exact_mul_pair(xf, xf, x2_hi, x2_lo);
            detail::math::exp_parts ep = detail::math::exp_core_q61(
                detail::math::fast_ldexp(-x2_hi, -1),
                detail::math::to_q62_unit(detail::math::fast_ldexp(-x2_lo, -1)),
                0
            );
            ufp64_fast ex = detail::math::erfcx_fast(neg_u);
            res = detail::math::fast_ldexp(
                detail::math::fast_mul(
                    ex, detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k))
                ),
                -1
            );
        } else {
            res = detail::math::fast_ldexp(erfc(neg_u), -1);
        }
    }
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::normcdf_exact_rne(static_cast<double>(x))};
    }
    return T{detail::math::host_normcdf(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T erfinv(T y) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(y) || iszero(y)) return y;
    ufp64_fast ay = detail::math::to_fast(abs(y));
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    if (ay > one) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (ay == one) {
        return T::from_raw(
            signbit(y) ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    ufp64_fast out{};
    // For |y| < 2^-30, (pi/12)*y^2 < 2^-61.9 (< 0.002 ULP); fast_mul error <= 0.0625 ULP.
    if (ay.exp < -30.0f) {
        const ufp64_fast half_sqrt_pi = ufp64_fast::from_raw(2043500160632187560LL, -1.0f);
        out = detail::math::fast_mul(detail::math::to_fast(y), half_sqrt_pi);
    } else if (ay <= ufp64_fast{0.75}) {
        ufp64_fast res = detail::math::erfinv_central_fast(ay);
        out = signbit(y) ? -res : res;
    } else {
        ufp64_fast res = detail::math::erfcinv_pos_fast(detail::math::fast_sub(one, ay));
        out = signbit(y) ? -res : res;
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        // 61-bit ufp64_fast rational + Newton step: <= 5 ops * 0.0625 ULP = 0.3125 ULP (80/256).
        if (FP64_EMU_UNLIKELY(!detail::math::cr_ziv_safe(out, 80u))) {
            return T{detail::math::cr::erfinv_exact_rne(static_cast<double>(y))};
        }
    }
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::erfinv_exact_rne(static_cast<double>(y))};
    }
    return T{detail::math::host_erfinv(static_cast<double>(y))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T erfcinv(T p) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(p)) return p;
    ufp64_fast pf = detail::math::to_fast(p);
    const ufp64_fast pzero = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    const ufp64_fast two = ufp64_fast{2.0};
    if (pf < pzero || pf > two) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (iszero(p)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (pf == two) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (pf == one) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    bool neg = (pf > one);
    ufp64_fast q = neg ? detail::math::fast_sub(two, pf) : pf;
    ufp64_fast res = detail::math::erfcinv_pos_fast(q);
    ufp64_fast out = neg ? -res : res;
    if constexpr (detail::unpacked::is_exact_v<T>) {
        // 61-bit ufp64_fast rational + Newton step: <= 5 ops * 0.0625 ULP = 0.3125 ULP (80/256).
        if (FP64_EMU_UNLIKELY(!detail::math::cr_ziv_safe(out, 80u))) {
            return T{detail::math::cr::erfcinv_exact_rne(static_cast<double>(p))};
        }
    }
    return detail::math::finish<T>(out);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::erfcinv_exact_rne(static_cast<double>(p))};
    }
    return T{detail::math::host_erfcinv(static_cast<double>(p))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T lgamma(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (iszero(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    ufp64_fast xf = detail::math::to_fast(x);
    if (!signbit(x)) {
        if (xf > ufp64_fast{2.6e305}) {
            return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
        }
        if (xf == ufp64_fast{1.0} || xf == ufp64_fast{2.0}) {
            return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        }
        ufp64_fast res = detail::math::lgamma_pos_fast(xf);
        if constexpr (detail::unpacked::is_exact_v<T>) {
            // Positive x: 61-bit ufp64_fast Stirling / polynomial <= 0.3125 ULP (80/256).
            if (FP64_EMU_UNLIKELY(!detail::math::cr_ziv_safe(res, 80u))) {
                return T{detail::math::cr::lgamma_exact_rne(static_cast<double>(x))};
            }
        }
        return detail::math::finish<T>(res);
    }
    // Negative x: reflection log|pi/sin(pi*x)| - lgamma(1-x) cancels severely near poles and
    // zeros; exact mode routes negative x directly to lgamma_exact_rne.
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::lgamma_exact_rne(static_cast<double>(x))};
    }
    // Negative x: poles at all negative integers (sinpi(x) == 0).
    ufp64_fast ax = abs(xf);
    if (ax.exp >= 52.0f) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    ufp64_fast sp{};
    ufp64_fast cp{};
    detail::math::sincospi_core_fast(ax, sp, cp);
    ufp64_fast asp = abs(sp);
    if (iszero(asp)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    // Reflection: log|Gamma(x)| = log(pi) - log|sin(pi * x)| - lgamma(1 - x).
    const ufp64_fast ln_pi = ufp64_fast::from_raw(1319783702361914636LL, 0.0f);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    ufp64_fast lg1mx = detail::math::lgamma_pos_fast(detail::math::fast_add(one, ax));
    ufp64_fast log_asp = detail::math::log_core_fast<detail::math::log_base::natural>(asp);
    ufp64_fast res = detail::math::fast_sub(detail::math::fast_sub(ln_pi, log_asp), lg1mx);
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::lgamma_exact_rne(static_cast<double>(x))};
    }
    return T{std::lgamma(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T tgamma(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) {
        return T::from_raw(
            signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    if (isinf(x)) {
        return signbit(x) ? T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN) : x;
    }
    ufp64_fast xf = detail::math::to_fast(x);
    if (xf > ufp64_fast{171.63}) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    }
    if (xf < ufp64_fast{-185.0}) {
        // Negative integer -> NaN; otherwise underflows to +-0 according to floor(x) parity.
        ufp64_fast fl = floor(xf);
        if (fl == xf) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
        ufp64_fast sp{};
        ufp64_fast cp{};
        detail::math::sincospi_core_fast(xf, sp, cp);
        bool neg_res = signbit(sp);
        return T::from_raw(
            neg_res ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }

    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    ufp64_fast res{};
    if (!signbit(x)) {
        res = detail::math::tgamma_pos_fast(xf);
    } else {
        // Negative x in [-185, 0): reflection Gamma(x) = pi / (sinpi(x) * Gamma(1 - x)).
        ufp64_fast sp{};
        ufp64_fast cp{};
        detail::math::sincospi_core_fast(xf, sp, cp);
        if (iszero(sp)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
        const ufp64_fast pi = ufp64_fast::from_raw(1811004864519280711LL, 1.0f);
        ufp64_fast omx = detail::math::fast_sub(one, xf);
        if (omx < ufp64_fast{12.0}) {
            res = detail::math::fast_div(
                pi, detail::math::fast_mul(sp, detail::math::tgamma_pos_fast(omx))
            );
        } else {
            detail::math::double_double_pair lg = detail::math::lgamma_stirling_dd(omx);
            detail::math::exp_parts ep =
                detail::math::exp_core_q61(-lg.hi, detail::math::to_q62_unit(-lg.lo), 0);
            ufp64_fast inv_g = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
            res = detail::math::fast_mul(detail::math::fast_div(pi, sp), inv_g);
        }
    }
    if constexpr (detail::unpacked::is_exact_v<T>) {
        // Guard negative near-poles and 61-bit ufp64_fast accumulation (<= 0.3125 ULP = 80/256).
        if (FP64_EMU_UNLIKELY(
                (signbit(x) && abs(detail::math::fast_sub(xf, rint(xf))) < ufp64_fast{0.0625}) ||
                !detail::math::cr_ziv_safe(res, 80u)
            )) {
            return T{detail::math::cr::tgamma_exact_rne(static_cast<double>(x))};
        }
    }
    return detail::math::finish<T>(res);
#else
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return T{detail::math::cr::tgamma_exact_rne(static_cast<double>(x))};
    }
    return T{std::tgamma(static_cast<double>(x))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_EXTRA_CUH
