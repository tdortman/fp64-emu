#ifndef FP64_EMU_DETAIL_MATH_EXTRA_CUH
#define FP64_EMU_DETAIL_MATH_EXTRA_CUH

// Extended elementary and special math functions:
// sinpi, cospi, sincospi, asin, acos, asinh, acosh, atanh, erf, normcdf, erfinv, erfcinv,
// lgamma, tgamma.
//
// Correctly rounded IEEE-754 RNE for ufp64 (0 FP64 SASS, bit-identical host & device).
// Included at the bottom of <fp64_emu/math.cuh>.

#include <fp64_emu/detail/math/bessel.cuh>
#include <fp64_emu/detail/math/cr_mpf_special.cuh>
#include <fp64_emu/detail/math/cr_mpf_trig.cuh>
#include <fp64_emu/detail/math/cuda_extra.cuh>
#include <fp64_emu/detail/math/exp_log.cuh>
#include <fp64_emu/detail/math/extra_tables.cuh>
#include <fp64_emu/detail/math/hyperbolic.cuh>
#include <fp64_emu/detail/math/trig.cuh>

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
    if (iszero(n) || e_n > 54 || e_n < 0) {
        q = 0u;
    } else {
        q = static_cast<uint32_t>((mag_n >> (60 - e_n)) & 3ULL);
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
    auto w = static_cast<float>(-log_core_fast<log_base::natural>(p));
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
    auto y = static_cast<float>(ay);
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

// ============================================================================
// High-speed Q61+Q93 / q93f device evaluators for Bucket B extended functions:
//   sinpi, cospi, asin, acos, acosh, atanh, erf, normcdf, lgamma, tgamma.
// ============================================================================

// Single-output sinpi / cospi using direct mod-4 Q94 reduction + eval_trig_q94 (0 redundant work).
template <typename T, bool IsCos>
FP64_EMU_NODISCARD FP64_EMU_DEVICE T trigpi_single_dev(T x) noexcept {
    if (isnan(x) || isinf(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    const T pzero = T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    const T one = T::from_raw(detail::unpacked::kOne, 0.0f);
    if (iszero(x)) return IsCos ? one : x;
    ufp64_fast xf = to_fast(x);
    bool neg_x = signbit(xf);
    ufp64_fast ax = abs(xf);
    if (FP64_EMU_UNLIKELY(ax.exp >= 52.0f)) {
        if constexpr (!IsCos) {
            return neg_x ? -pzero : pzero;
        } else {
            if (ax.exp >= 53.0f) return one;
            bool neg_n = false;
            uint64_t mag_n = 0ULL;
            int32_t e_n = 0;
            detail::unpacked::normalize_60(ax, neg_n, mag_n, e_n);
            return (((mag_n >> (60 - e_n)) & 1ULL) != 0ULL) ? -one : one;
        }
    }
    T out{};
    bool ok = false;
    if (FP64_EMU_UNLIKELY(ax.exp < -20.0f)) {
        if constexpr (IsCos) {
            if (ax.exp < -29.0f) return one;
            q93f t = q93f_mul(q93f_from_ufp(ax), q93f_norm(kHalfPiQ62, kHalfPiRem32, -1));
            q93f t2 = q93f_mul(t, t);
            t2.e -= 1;
            ok = q93f_try_finish<T>(q93f_sub({1LL << 60, 0LL, 0}, t2), 1u << 12, out);
        } else {
            q93f t = q93f_mul(q93f_from_ufp(ax), q93f_norm(kHalfPiQ62, kHalfPiRem32, -1));
            if (ax.exp >= -30.0f) {
                q93f t2 = q93f_mul(t, t);
                constexpr int64_t kInv6Q60Hi = 192153584101141162LL;
                constexpr int64_t kInv6Q60Lo = 2863311531LL;
                q93f c = q93f_mul(t2, q93f_norm(kInv6Q60Hi, kInv6Q60Lo, 0));
                t = q93f_mul(t, q93f_sub({1LL << 60, 0LL, 0}, c));
            }
            ok = q93f_try_finish<T>(t, 1u << 12, out);
        }
        if (FP64_EMU_LIKELY(ok)) return (!IsCos && neg_x) ? -out : out;
        if constexpr (IsCos) {
            return T{cr::call_cold<cr::cospi_exact_rne>(static_cast<double>(x))};
        } else {
            return T{cr::call_cold<cr::sinpi_exact_rne>(static_cast<double>(x))};
        }
    }

    // Direct mod-4 Q94 reduction: sin(pi*x) and cos(pi*x) have period 2 | 4, and to_q94_parts(ax)
    // yields ax mod 4 bit-exactly for all -20 <= ax.exp < 52 in 4 integer instructions.
    uint64_t x_hi = 0ULL;
    uint32_t x_lo = 0u;
    to_q94_parts(ax, x_hi, x_lo);
    auto q_raw = static_cast<uint32_t>((x_hi + (1ULL << 60)) >> 61);
    auto r_hi = static_cast<int64_t>(x_hi - (static_cast<uint64_t>(q_raw) << 61));
    uint32_t q = q_raw & 3u;
    if (FP64_EMU_UNLIKELY(r_hi == 0LL && x_lo == 0u)) {
        if constexpr (!IsCos) {
            if ((q & 1u) == 0u) return neg_x ? -pzero : pzero;
            T mag = (q == 3u) ? -one : one;
            return neg_x ? -mag : mag;
        } else {
            if ((q & 1u) != 0u) return pzero;
            return (q == 2u) ? -one : one;
        }
    }
    bool swap = (q & 1u) != 0u;
    bool want_cos = IsCos ^ swap;
    bool neg_out = IsCos ? (q == 1u || q == 2u) : ((q >= 2u) ^ neg_x);
    int64_t abs_r_hi = (r_hi < 0LL) ? -r_hi : r_hi;
    if (FP64_EMU_LIKELY(abs_r_hi >= (1LL << 42))) {
        auto r2_hi = static_cast<int64_t>((static_cast<uint64_t>(r_hi) << 1) | (x_lo >> 31));
        auto r2_lo = static_cast<int64_t>((static_cast<uint64_t>(x_lo) << 1) & 0xFFFFFFFFULL);
        int64_t t_hi = 0LL, t_lo = 0LL;
        mul_q62_q94(r2_hi, r2_lo, kHalfPiQ62, kHalfPiRem32, t_hi, t_lo);
        int64_t v_hi = 0LL, v_lo = 0LL;
        eval_trig_q94(t_hi, t_lo, want_cos, v_hi, v_lo);
        // For abs_r_hi >= 2^42, |sin(pi*r)| >= 2^-19 (never subnormal), so sin & cos share ONE
        // finish!
        ok = try_finish_rne_q93<T>(v_hi, v_lo, -2, 1u << 12, out);
    } else {
        q93f rq = q93f_norm(r_hi, static_cast<int64_t>(x_lo), -2);
        q93f t = q93f_mul(rq, q93f_norm(kHalfPiQ62, kHalfPiRem32, -1));
        if (want_cos) {
            if (rq.e < -29) {
                out = one;
                ok = true;
            } else {
                q93f t2 = q93f_mul(t, t);
                t2.e -= 1;
                ok = q93f_try_finish<T>(q93f_sub({1LL << 60, 0LL, 0}, t2), 1u << 12, out);
            }
        } else {
            if (rq.e >= -30) {
                q93f t2 = q93f_mul(t, t);
                constexpr int64_t kInv6Q60Hi = 192153584101141162LL;
                constexpr int64_t kInv6Q60Lo = 2863311531LL;
                q93f c = q93f_mul(t2, q93f_norm(kInv6Q60Hi, kInv6Q60Lo, 0));
                t = q93f_mul(t, q93f_sub({1LL << 60, 0LL, 0}, c));
            }
            ok = q93f_try_finish<T>(t, 1u << 12, out);
        }
    }
    if (FP64_EMU_LIKELY(ok)) return neg_out ? -out : out;
    if constexpr (IsCos) {
        return T{cr::call_cold<cr::cospi_exact_rne>(static_cast<double>(x))};
    } else {
        return T{cr::call_cold<cr::sinpi_exact_rne>(static_cast<double>(x))};
    }
}

// ~92-bit reciprocal 1 / (m60 * 2^-60) in Q62+Q94 for m60 in [2^60, 2^61):
// 1 FP32 rcp.approx + 1 64-bit Q62 Newton + 1 Q94 Newton (0 div_q94, 0 fast_rcp).
FP64_EMU_DEVICE void rcp_q93_norm(uint64_t m60, int64_t& r_hi, int64_t& r_lo) noexcept {
    auto m_q61 = static_cast<int64_t>(m60 << 1);
    float mf = __uint2float_rn(static_cast<uint32_t>(m60 >> 37)) * 0x1p-23f;
    float rf = 0.0f;
    asm("rcp.approx.ftz.f32 %0, %1;" : "=f"(rf) : "f"(mf));
    int64_t r0 = __float2ll_rn(rf * 0x1p62f);
    int64_t e1 = (1LL << 61) - mul_q62(m_q61, r0);
    int64_t r1 = r0 + mul_q62(r0, e1 << 1);
    int64_t p2_hi = 0LL, p2_lo = 0LL;
    mul_q62_q94(m_q61, 0LL, r1, 0LL, p2_hi, p2_lo);
    int64_t elo = -p2_lo;
    int64_t ehi = (1LL << 61) - p2_hi + (elo >> 32);
    auto elo_u = static_cast<uint64_t>(static_cast<uint32_t>(elo));
    auto e2_hi = static_cast<int64_t>((static_cast<uint64_t>(ehi) << 1) | (elo_u >> 31));
    auto e2_lo = static_cast<int64_t>((elo_u << 1) & 0xFFFFFFFFULL);
    int64_t c_hi = 0LL, c_lo = 0LL;
    mul_q62_q94(r1, 0LL, e2_hi, e2_lo, c_hi, c_lo);
    r_hi = r1 + c_hi;
    r_lo = c_lo;
}

// Compute sinpi(x) in q93f for reflection formulas (lgamma/tgamma negative x), returned by value.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE q93f sinpi_q93f(ufp64_fast xf) noexcept {
    bool neg_x = signbit(xf);
    ufp64_fast ax = abs(xf);
    if (ax.exp >= 52.0f) return {0LL, 0LL, -1000000};
    if (ax.exp < -20.0f) {
        q93f t = q93f_mul(q93f_from_ufp(ax), q93f_norm(kHalfPiQ62, kHalfPiRem32, -1));
        if (ax.exp >= -32.0f) {
            q93f t2 = q93f_mul(t, t);
            constexpr int64_t kInv6Q60Hi = 192153584101141162LL;
            constexpr int64_t kInv6Q60Lo = 2863311531LL;
            t = q93f_mul(
                t, q93f_sub({1LL << 60, 0LL, 0}, q93f_mul(t2, q93f_norm(kInv6Q60Hi, kInv6Q60Lo, 0)))
            );
        }
        if (neg_x && t.hi != 0LL) {
            int64_t nlo = -t.lo;
            t.hi = -t.hi + (nlo >> 32);
            t.lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
        }
        return t;
    }
    uint64_t x_hi = 0ULL;
    uint32_t x_lo = 0u;
    to_q94_parts(ax, x_hi, x_lo);
    auto q_raw = static_cast<uint32_t>((x_hi + (1ULL << 60)) >> 61);
    auto r_hi = static_cast<int64_t>(x_hi - (static_cast<uint64_t>(q_raw) << 61));
    uint32_t q = q_raw & 3u;
    if (FP64_EMU_UNLIKELY(r_hi == 0LL && x_lo == 0u)) {
        if ((q & 1u) == 0u) return {0LL, 0LL, -1000000};
        bool neg = ((q == 3u) ^ neg_x);
        return {neg ? -(1LL << 60) : (1LL << 60), 0LL, 0};
    }
    bool swap = (q & 1u) != 0u;
    bool neg_out = (q >= 2u) ^ neg_x;
    int64_t abs_r_hi = (r_hi < 0LL) ? -r_hi : r_hi;
    q93f res{};
    if (FP64_EMU_LIKELY(abs_r_hi >= (1LL << 42))) {
        auto r2_hi = static_cast<int64_t>((static_cast<uint64_t>(r_hi) << 1) | (x_lo >> 31));
        auto r2_lo = static_cast<int64_t>((static_cast<uint64_t>(x_lo) << 1) & 0xFFFFFFFFULL);
        int64_t t_hi = 0LL, t_lo = 0LL;
        mul_q62_q94(r2_hi, r2_lo, kHalfPiQ62, kHalfPiRem32, t_hi, t_lo);
        int64_t v_hi = 0LL, v_lo = 0LL;
        eval_trig_q94(t_hi, t_lo, swap, v_hi, v_lo);
        res = q93f_norm(v_hi, v_lo, -2);
    } else {
        q93f rq = q93f_norm(r_hi, static_cast<int64_t>(x_lo), -2);
        q93f t = q93f_mul(rq, q93f_norm(kHalfPiQ62, kHalfPiRem32, -1));
        if (swap) {
            q93f t2 = q93f_mul(t, t);
            t2.e -= 1;
            res = q93f_sub({1LL << 60, 0LL, 0}, t2);
        } else {
            q93f t2 = q93f_mul(t, t);
            constexpr int64_t kInv6Q60Hi = 192153584101141162LL;
            constexpr int64_t kInv6Q60Lo = 2863311531LL;
            res = q93f_mul(
                t, q93f_sub({1LL << 60, 0LL, 0}, q93f_mul(t2, q93f_norm(kInv6Q60Hi, kInv6Q60Lo, 0)))
            );
        }
    }
    if (neg_out && res.hi != 0LL) {
        int64_t nlo = -res.lo;
        res.hi = -res.hi + (nlo >> 32);
        res.lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }
    return res;
}

// Unified convergent Q61+Q93 evaluator for asin(x) (IsAcos == false) and acos(x) (IsAcos == true).
// Both |x| <= 0.5 and 0.5 < |x| < 1 share ONE 8-segment kAsinQ polynomial (<= 2^-81.6)!
template <typename T, bool IsAcos>
FP64_EMU_NODISCARD FP64_EMU_DEVICE T asin_acos_q93_dev(T x) noexcept {
    ufp64_fast xf = to_fast(x);
    ufp64_fast ax = abs(xf);
    bool neg_x = signbit(x);
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    bool is_hi = (ax > ufp64_fast{0.5});

    int64_t z_hi = 0LL, z_lo = 0LL;
    int64_t sc_hi = 0LL, sc_lo = 0LL;
    int32_t sc_e = 0;
    if (!is_hi) {
        auto e = static_cast<int32_t>(ax.exp);
        if (e > -51) {
            auto sh = static_cast<uint32_t>(26 - 2 * e);
            unsigned __int128 z94 =
                (static_cast<unsigned __int128>(ax.m) * static_cast<unsigned __int128>(ax.m)) >> sh;
            z_hi = static_cast<int64_t>(z94 >> 32);
            z_lo = static_cast<int64_t>(static_cast<uint32_t>(z94));
        }
        sc_hi = static_cast<int64_t>(static_cast<uint64_t>(ax.m) << 1);
        sc_lo = 0LL;
        sc_e = e;
    } else {
        // z = (1 - |x|) / 2 in (0, 1/4) (Sterbenz-exact!), s = sqrt(z) = z * rsqrt_q93_norm(z).
        ufp64_fast z = fast_ldexp(fast_sub(one, ax), -1);
        uint64_t zh = 0ULL;
        uint32_t zl = 0u;
        to_q94_parts(z, zh, zl);
        z_hi = static_cast<int64_t>(zh);
        z_lo = static_cast<int64_t>(zl);
        int64_t rsq_h = 0LL, rsq_l = 0LL;
        int32_t eu = 0;
        rsqrt_q93_norm(z, rsq_h, rsq_l, eu);
        bool neg_z = false;
        uint64_t zm = 0ULL;
        int32_t ez = 0;
        detail::unpacked::normalize_60(z, neg_z, zm, ez);
        mul_q62_q94(static_cast<int64_t>(zm << 1), 0LL, rsq_h, rsq_l, sc_hi, sc_lo);
        // z_q61 (Q61*2^ez) * rsq_q61 (Q61*2^eu) >> 62 = Q60 * 2^(ez + eu) = Q61 * 2^(ez + eu + 1)
        sc_e = ez + eu + 1;
    }

    auto seg = static_cast<int32_t>(z_hi >> 57);
    if (seg < 0) seg = 0;
    if (seg > 7) seg = 7;
    int64_t d_hi = z_hi - (static_cast<int64_t>(2 * seg + 1) << 56);
    auto t_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(d_hi) << 6) | ((static_cast<uint64_t>(z_lo) >> 26) & 0x3FULL)
    );
    auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 6) & 0xFFFFFFFFULL);

    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_bessel_poly_q93<4, 8, kAsinQTailQ>(
        t_hi, t_lo, kAsinQHi[seg], kAsinQLo[seg], kAsinQTail[seg], p_hi, p_lo
    );
    // p_hi is asin(s)/(2*s) in Q61+Q93; sc is s in Q61+Q93 * 2^sc_e.
    // p * sc via mul_q62_q94 -> (asin(s)/2) in Q60 * 2^sc_e => asin(s) = prod in Q60 * 2^(sc_e +
    // 1)!
    int64_t a_hi = 0LL, a_lo = 0LL;
    mul_q62_q94(p_hi, p_lo, sc_hi, sc_lo, a_hi, a_lo);
    T out{};
    if constexpr (!IsAcos) {
        if (!is_hi) {
            if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(a_hi, a_lo, sc_e + 1, 1u << 8, out))) {
                return neg_x ? -out : out;
            }
        } else {
            // asin(|x|) = pi/2 - 2*asin(s)
            q93f pio2 = q93f_norm(kHalfPiQ62, kHalfPiRem32, -2);
            q93f two_as = q93f_norm(a_hi, a_lo, sc_e + 2);
            q93f res = q93f_sub(pio2, two_as);
            if (FP64_EMU_LIKELY(q93f_try_finish<T>(res, 1u << 9, out))) {
                return neg_x ? -out : out;
            }
        }
        return T{cr::call_cold<cr::asin_exact_rne>(static_cast<double>(x))};
    } else {
        if (!is_hi) {
            // acos(x) = pi/2 - asin(x) directly in Q61+Q93 (|x| <= 0.5 => sc_e <= -1).
            constexpr int64_t kHalfPiQ61Hi = kHalfPiQ62 >> 1;
            constexpr int64_t kHalfPiQ61Lo = ((kHalfPiQ62 & 1LL) << 31) | (kHalfPiRem32 >> 1);
            int64_t as_hi = 0LL, as_lo = 0LL;
            int32_t sh = -sc_e - 2;
            if (sh == -1) {
                as_hi = (a_hi << 1) | (a_lo >> 31);
                as_lo = (a_lo << 1) & 0xFFFFFFFFLL;
            } else if (sh == 0) {
                as_hi = a_hi;
                as_lo = a_lo;
            } else if (sh > 0 && sh < 92) {
                shift_right_q93(a_hi, a_lo, static_cast<uint32_t>(sh), as_hi, as_lo);
            }
            int64_t r_lo = neg_x ? (kHalfPiQ61Lo + as_lo) : (kHalfPiQ61Lo - as_lo);
            int64_t r_hi = (neg_x ? (kHalfPiQ61Hi + as_hi) : (kHalfPiQ61Hi - as_hi)) + (r_lo >> 32);
            if (FP64_EMU_LIKELY(
                    try_finish_rne_q93<T>(
                        r_hi, static_cast<int64_t>(static_cast<uint32_t>(r_lo)), -1, 1u << 9, out
                    )
                )) {
                return out;
            }
        } else if (!neg_x) {
            // acos(x) = 2 * asin(s)
            if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(a_hi, a_lo, sc_e + 2, 1u << 9, out))) {
                return out;
            }
        } else {
            // acos(x) = pi - 2 * asin(s)
            q93f pi_q = q93f_norm(kHalfPiQ62, kHalfPiRem32, -1);
            q93f two_as = q93f_norm(a_hi, a_lo, sc_e + 2);
            q93f res = q93f_sub(pi_q, two_as);
            if (FP64_EMU_LIKELY(q93f_try_finish<T>(res, 1u << 9, out))) return out;
        }
        return T{cr::call_cold<cr::acos_exact_rne>(static_cast<double>(x))};
    }
}

// Isolated NOINLINE tail exp(-x^2) * pf -> ec in Q62+Q94 for erf(|x|) on 1.25 < |x| < 6.0.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE q93_result
erf_tail_ec_q93(ufp64_fast af, int64_t pf_hi, int64_t pf_lo) noexcept {
    auto e = static_cast<int32_t>(af.exp);
    __uint128_t u2_94 = (static_cast<__uint128_t>(af.m) * static_cast<__uint128_t>(af.m)) >>
                        static_cast<uint32_t>(26 - 2 * e);
    __uint128_t neg_u2 = static_cast<__uint128_t>(0) - u2_94;
    auto x_lo = static_cast<uint32_t>(neg_u2);
    auto x_hi = static_cast<uint64_t>(neg_u2 >> 32);
    auto af_f = static_cast<float>(af);
    int32_t n = __float2int_rn(-(af_f * af_f) * 92.332482616893657f);
    auto ni = static_cast<int64_t>(n);
    int64_t diff_lo = static_cast<int64_t>(x_lo) - ni * kLn2_64Rem32 - ((ni * kLn2_64Rem64) >> 32);
    int64_t r_hi =
        static_cast<int64_t>(x_hi - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62)) +
        (diff_lo >> 32);
    auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));
    auto ep = exp_eval_q93(r_hi, r_lo, n);
    int64_t v_hi = 0LL, v_lo = 0LL;
    mul_q62_q94(pf_hi, pf_lo, ep.hi_q61, ep.lo_q93, v_hi, v_lo);
    int64_t ec_hi = 0LL, ec_lo = 0LL;
    int32_t sh_ec = -1 - ep.k;
    if (sh_ec > 0 && sh_ec < 92) {
        shift_right_q93(v_hi, v_lo, static_cast<uint32_t>(sh_ec), ec_hi, ec_lo);
    }
    return {ec_hi, ec_lo, 0};
}

// Convergent Q61+Q93 evaluator for erf(x) on 0 < |x| < 6.0 (single kErfcUni[20] poly + single
// finish across all branches; isolated NOINLINE exp_eval_q93 when |x| > 1.25).
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE T erf_exact_q93_dev(T x) noexcept {
    ufp64_fast af = to_fast(abs(x));
    int32_t seg = 0;
    int32_t kind = 0;
    int64_t t_hi = 0LL, t_lo = 0LL;
    int64_t fac_hi = kQ62One, fac_lo = 0LL;
    if (af <= ufp64_fast{0.84375}) {
        kind = 0;
        uint64_t uh = 0ULL;
        uint32_t ul = 0u;
        to_q94_parts(af, uh, ul);
        fac_hi = static_cast<int64_t>(uh);
        fac_lo = static_cast<int64_t>(ul);
        int64_t z_hi = 0LL, z_lo = 0LL;
        mul_q62_q94(fac_hi, fac_lo, fac_hi, fac_lo, z_hi, z_lo);
        seg = (z_hi < (1LL << 60)) ? 0 : ((z_hi < (1LL << 61)) ? 1 : 2);
        int64_t d_hi = z_hi - (static_cast<int64_t>(2 * seg + 1) << 59);
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 3) | ((static_cast<uint64_t>(z_lo) >> 29) & 7ULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 3) & 0xFFFFFFFFULL);
    } else if (af <= ufp64_fast{1.25}) {
        kind = 1;
        uint64_t uh = 0ULL;
        uint32_t ul = 0u;
        to_q94_parts(af, uh, ul);
        auto u_hi = static_cast<int64_t>(uh);
        auto u_lo = static_cast<int64_t>(ul);
        int64_t c_num = 154LL;
        if (u_hi <= (61LL << 56)) {
            seg = 3;
            c_num = 115LL;
        } else if (u_hi <= (67LL << 56)) {
            seg = 4;
            c_num = 128LL;
        } else if (u_hi <= (74LL << 56)) {
            seg = 5;
            c_num = 141LL;
        } else {
            seg = 6;
        }
        int64_t d_hi = u_hi - (c_num << 55);
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 4) | ((static_cast<uint64_t>(u_lo) >> 28) & 0xFULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(u_lo) << 4) & 0xFFFFFFFFULL);
    } else {
        kind = 2;
        auto e = static_cast<int32_t>(af.exp);
        int64_t r_hi = 0LL, r_lo = 0LL;
        rcp_q93_norm(static_cast<uint64_t>(af.m), r_hi, r_lo);
        if (e == 0) {
            fac_hi = r_hi;
            fac_lo = r_lo;
        } else {
            shift_right_q93(r_hi, r_lo, static_cast<uint32_t>(e), fac_hi, fac_lo);
        }
        int32_t j =
            __float2int_rn(__int2float_rn(static_cast<int32_t>(fac_hi >> 32)) * 1.49011612e-8f);
        if (j < 1) j = 1;
        if (j > 13) j = 13;
        seg = 6 + j;
        int64_t d_hi = fac_hi - (static_cast<int64_t>(j) << 58);
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 5) | ((static_cast<uint64_t>(fac_lo) >> 27) & 0x1FULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(fac_lo) << 5) & 0xFFFFFFFFULL);
    }

    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_cheb_q94<kErfcUniQTail>(
        t_hi, t_lo, kErfcUniHiQ62[seg], kErfcUniLo32[seg], kErfcUniTailQ76[seg], p_hi, p_lo
    );
    int64_t pf_hi = 0LL, pf_lo = 0LL;
    mul_q62_q94(p_hi, p_lo, fac_hi, fac_lo, pf_hi, pf_lo);

    int64_t out_hi = pf_hi;
    int64_t out_lo = pf_lo;
    if (kind != 0) {
        int64_t ec_hi = pf_hi;
        int64_t ec_lo = pf_lo;
        if (kind == 2) {
            auto ec = erf_tail_ec_q93(af, pf_hi, pf_lo);
            ec_hi = ec.hi;
            ec_lo = ec.lo;
        }
        int64_t lo = -ec_lo;
        out_hi = kQ62One - ec_hi + (lo >> 32);
        out_lo = static_cast<int64_t>(static_cast<uint32_t>(lo));
    }
    T out{};
    if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(out_hi, out_lo, -2, 1u << 12, out))) {
        return signbit(x) ? -out : out;
    }
    return T{cr::call_cold<cr::erf_exact_rne>(static_cast<double>(x))};
}

// Unified Q61+Q93 evaluator for normcdf(x) = 0.5 * erfc(-x / sqrt(2)) on -39 < x < 8.5.
// Uses exact 128-bit -x^2/2 in the exponent + single convergent kErfcUni evaluation!
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE T normcdf_exact_q93_dev(T x) noexcept {
    ufp64_fast xf = to_fast(x);
    bool neg_x = signbit(x);
    ufp64_fast af = abs(xf);
    // Compute u = af / sqrt(2) in Q62+Q94 when af < 2.0 (or q93f for af >= 2.0):
    constexpr int64_t kInvSqrt2Q62Hi = 3260954456333195553LL;
    constexpr int64_t kInvSqrt2Q62Lo = 375349869LL;
    // u <= 0.84375 <=> af <= 1.19324269...; u <= 1.25 <=> af <= 1.76776695...
    int32_t seg = 0;
    int32_t kind = 0;
    int64_t t_hi = 0LL, t_lo = 0LL;
    int64_t fac_hi = kQ62One, fac_lo = 0LL;
    if (af <= ufp64_fast{1.193}) {
        kind = 0;
        uint64_t ah = 0ULL;
        uint32_t al = 0u;
        to_q94_parts(af, ah, al);
        mul_q62_q94(
            static_cast<int64_t>(ah),
            static_cast<int64_t>(al),
            kInvSqrt2Q62Hi,
            kInvSqrt2Q62Lo,
            fac_hi,
            fac_lo
        );
        int64_t z_hi = 0LL, z_lo = 0LL;
        mul_q62_q94(fac_hi, fac_lo, fac_hi, fac_lo, z_hi, z_lo);
        seg = (z_hi < (1LL << 60)) ? 0 : ((z_hi < (1LL << 61)) ? 1 : 2);
        int64_t d_hi = z_hi - (static_cast<int64_t>(2 * seg + 1) << 59);
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 3) | ((static_cast<uint64_t>(z_lo) >> 29) & 7ULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 3) & 0xFFFFFFFFULL);
    } else if (af <= ufp64_fast{1.767}) {
        kind = 1;
        uint64_t ah = 0ULL;
        uint32_t al = 0u;
        to_q94_parts(af, ah, al);
        int64_t u_hi = 0LL, u_lo = 0LL;
        mul_q62_q94(
            static_cast<int64_t>(ah),
            static_cast<int64_t>(al),
            kInvSqrt2Q62Hi,
            kInvSqrt2Q62Lo,
            u_hi,
            u_lo
        );
        // Thresholds in Q62: 0.953125 = 61<<56, 1.046875 = 67<<56, 1.15625 = 74<<56
        int64_t c_num = 154LL;
        if (u_hi <= (61LL << 56)) {
            seg = 3;
            c_num = 115LL;
        } else if (u_hi <= (67LL << 56)) {
            seg = 4;
            c_num = 128LL;
        } else if (u_hi <= (74LL << 56)) {
            seg = 5;
            c_num = 141LL;
        } else {
            seg = 6;
        }
        int64_t d_hi = u_hi - (c_num << 55);
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 4) | ((static_cast<uint64_t>(u_lo) >> 28) & 0xFULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(u_lo) << 4) & 0xFFFFFFFFULL);
    } else {
        kind = 2;
        // 1 / u = sqrt(2) / af = (sqrt(2)*2^60) / (af.m * 2^(e - 60)):
        auto e = static_cast<int32_t>(af.exp);
        auto rq = div_q94(
            kInvSqrt2Q62Hi >> 1, ((kInvSqrt2Q62Hi & 1LL) << 31) | (kInvSqrt2Q62Lo >> 1), af.m, 0LL
        );
        q93f inv_u = q93f_norm(rq.hi, rq.lo, rq.exp_bias - e);
        if (inv_u.e == -1) {
            fac_hi = (inv_u.hi << 1) | (inv_u.lo >> 31);
            fac_lo = (inv_u.lo << 1) & 0xFFFFFFFFLL;
        } else if (inv_u.e == -2) {
            fac_hi = inv_u.hi;
            fac_lo = inv_u.lo;
        } else if (inv_u.e < -2 && (-2 - inv_u.e) < 92) {
            shift_right_q93(
                inv_u.hi, inv_u.lo, static_cast<uint32_t>(-2 - inv_u.e), fac_hi, fac_lo
            );
        }
        int32_t j =
            __float2int_rn(__int2float_rn(static_cast<int32_t>(fac_hi >> 32)) * 1.49011612e-8f);
        if (j < 1) j = 1;
        if (j > 13) j = 13;
        seg = 6 + j;
        int64_t d_hi = fac_hi - (static_cast<int64_t>(j) << 58);
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 5) | ((static_cast<uint64_t>(fac_lo) >> 27) & 0x1FULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(fac_lo) << 5) & 0xFFFFFFFFULL);
    }

    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_cheb_q94<kErfcUniQTail>(
        t_hi, t_lo, kErfcUniHiQ62[seg], kErfcUniLo32[seg], kErfcUniTailQ76[seg], p_hi, p_lo
    );
    int64_t pf_hi = 0LL, pf_lo = 0LL;
    mul_q62_q94(p_hi, p_lo, fac_hi, fac_lo, pf_hi, pf_lo);

    T out{};
    if (kind == 0) {
        // normcdf(x) = 0.5 * (1 +- erf(|x|/sqrt(2))) = (1 +- pf) / 2!
        if (!neg_x) {
            if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(kQ62One + pf_hi, pf_lo, -3, 1u << 12, out))) {
                return out;
            }
        } else {
            int64_t lo = -pf_lo;
            if (FP64_EMU_LIKELY(
                    try_finish_rne_q93<T>(
                        kQ62One - pf_hi + (lo >> 32),
                        static_cast<int64_t>(static_cast<uint32_t>(lo)),
                        -3,
                        1u << 12,
                        out
                    )
                )) {
                return out;
            }
        }
    } else if (kind == 1) {
        // pf is erfc(|x|/sqrt(2)) in Q62+Q94; normcdf = 0.5*pf (x<0) or 1 - 0.5*pf (x>0).
        if (neg_x) {
            if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(pf_hi, pf_lo, -3, 1u << 12, out))) {
                return out;
            }
        } else {
            int64_t ph_hi = 0LL, ph_lo = 0LL;
            shift_right_q93(pf_hi, pf_lo, 1u, ph_hi, ph_lo);
            int64_t lo = -ph_lo;
            if (FP64_EMU_LIKELY(
                    try_finish_rne_q93<T>(
                        kQ62One - ph_hi + (lo >> 32),
                        static_cast<int64_t>(static_cast<uint32_t>(lo)),
                        -2,
                        1u << 12,
                        out
                    )
                )) {
                return out;
            }
        }
    } else {
        // Exact 128-bit -x^2/2 in Q62+Q94 (1.767 < af < 39 => e in [0, 5]):
        // (af^2 / 2) * 2^94 = (af.m * af.m) >> (27 - 2*e)!
        auto e = static_cast<int32_t>(af.exp);
        __uint128_t u2_94 = (static_cast<__uint128_t>(af.m) * static_cast<__uint128_t>(af.m)) >>
                            static_cast<uint32_t>(27 - 2 * e);
        __uint128_t neg_u2 = static_cast<__uint128_t>(0) - u2_94;
        auto x_lo = static_cast<uint32_t>(neg_u2);
        auto x_hi = static_cast<uint64_t>(neg_u2 >> 32);
        auto af_f = static_cast<float>(af);
        int32_t n = __float2int_rn(-(af_f * af_f) * 46.166241308446828f);  // -0.5 * 64 / ln(2)
        auto ni = static_cast<int64_t>(n);
        int64_t diff_lo =
            static_cast<int64_t>(x_lo) - ni * kLn2_64Rem32 - ((ni * kLn2_64Rem64) >> 32);
        int64_t r_hi = static_cast<int64_t>(
                           x_hi - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62)
                       ) +
                       (diff_lo >> 32);
        auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));
        auto ep = exp_eval_q93(r_hi, r_lo, n);
        int64_t v_hi = 0LL, v_lo = 0LL;
        mul_q62_q94(pf_hi, pf_lo, ep.hi_q61, ep.lo_q93, v_hi, v_lo);
        // v = erfc(u) in Q60 * 2^(ep.k - 1) => 0.5 * erfc(u) is Q60 * 2^(ep.k - 2)!
        if (neg_x) {
            if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(v_hi, v_lo, ep.k - 2, 1u << 12, out))) {
                return out;
            }
        } else {
            q93f half_ec = q93f_norm(v_hi, v_lo, ep.k - 2);
            q93f res = q93f_sub({1LL << 60, 0LL, 0}, half_ec);
            if (FP64_EMU_LIKELY(q93f_try_finish<T>(res, 1u << 12, out))) return out;
        }
    }
    return T{cr::call_cold<cr::normcdf_exact_rne>(static_cast<double>(x))};
}

// ~85-bit sqrt(w_hi + w_lo) using rsqrt_q93_norm (0 divisions, replaces dd_sqrt in asinh/acosh).
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
sqrt_q93_dd(ufp64_fast w_hi, ufp64_fast w_lo) noexcept {
    ufp64_fast w0{}, w1{};
    two_sum_fast(w_hi, w_lo, w0, w1);
    int64_t u_q61 = 0LL, u_l32 = 0LL;
    int32_t eu = 0;
    rsqrt_q93_norm(w0, u_q61, u_l32, eu);
    bool dummy = false;
    uint64_t wm = 0ULL;
    int32_t ew = 0;
    detail::unpacked::normalize_60(w0, dummy, wm, ew);
    int64_t sq_hi = 0LL, sq_lo = 0LL;
    mul_q62_q94(static_cast<int64_t>(wm << 1), 0LL, u_q61, u_l32, sq_hi, sq_lo);
    q93f sq = q93f_norm(sq_hi, sq_lo, ew + eu);
    ufp64_fast out_hi = ufp64_fast::from_raw(sq.hi, static_cast<float>(sq.e));
    ufp64_fast lo_q = ufp64_fast{__uint2float_rn(static_cast<uint32_t>(sq.lo))};
    lo_q.exp += static_cast<float>(sq.e - 92);
    ufp64_fast u_approx = ufp64_fast::from_raw(u_q61 >> 1, static_cast<float>(eu));
    ufp64_fast out_lo = fast_fma(fast_ldexp(w1, -1), u_approx, lo_q);
    return {out_hi, out_lo};
}

// Helper: Stirling lgamma(x) in q93f for x >= 12.0 (~79+ accurate bits).
FP64_EMU_DEVICE_NOINLINE q93f lgamma_stirling_q93f(ufp64_fast x) noexcept {
    auto lnx_dd = log_dd_fast<log_base::natural>(x);
    int64_t l_q61 = 0LL, l_l32 = 0LL;
    int32_t el = 0;
    dd_to_q93_norm(lnx_dd.hi, lnx_dd.lo, l_q61, l_l32, el);
    q93f lnx = q93f_norm(l_q61, l_l32, el - 1);
    q93f xq = q93f_from_ufp(x);

    // (x - 0.5) * ln(x) - x + 0.5*ln(2*pi) + B(1/x^2)/x
    q93f xm = q93f_sub(xq, {1LL << 60, 0LL, -1});
    q93f main_t = q93f_sub(q93f_mul(xm, lnx), xq);
    constexpr int64_t kHalfLn2PiQ61Hi = 2118927992687080614LL;
    constexpr int64_t kHalfLn2PiQ61Lo = 2459406848LL;
    q93f res = q93f_add(main_t, q93f_norm(kHalfLn2PiQ61Hi, kHalfLn2PiQ61Lo, -1));

    if (x.exp < 45.0f) {
        int64_t r_hi = 0LL, r_lo = 0LL;
        rcp_q93_norm(static_cast<uint64_t>(xq.hi), r_hi, r_lo);
        q93f inv_x = q93f_norm(r_hi, r_lo, -2 - xq.e);
        // z = 1/x^2 in [0, 1/144]; convert to Q62+Q94 and map t = 288*z - 1 in [-1, 1].
        q93f z = q93f_mul(inv_x, inv_x);
        int64_t z_q62_h = 0LL, z_q62_l = 0LL;
        int32_t sh_z = -2 - z.e;
        if (sh_z > 0 && sh_z < 92) {
            shift_right_q93(z.hi, z.lo, static_cast<uint32_t>(sh_z), z_q62_h, z_q62_l);
        }
        // 288 * z = (256 + 32) * z = (z << 8) + (z << 5):
        auto z8_h = static_cast<uint64_t>(z_q62_h) << 8 |
                    ((static_cast<uint64_t>(z_q62_l) >> 24) & 0xFFULL);
        auto z8_l = (static_cast<uint64_t>(z_q62_l) << 8) & 0xFFFFFFFFULL;
        auto z5_h = static_cast<uint64_t>(z_q62_h) << 5 |
                    ((static_cast<uint64_t>(z_q62_l) >> 27) & 0x1FULL);
        auto z5_l = (static_cast<uint64_t>(z_q62_l) << 5) & 0xFFFFFFFFULL;
        uint64_t slo = z8_l + z5_l;
        auto t_hi =
            static_cast<int64_t>(z8_h + z5_h + (slo >> 32) - static_cast<uint64_t>(kQ62One));
        auto t_lo = static_cast<int64_t>(slo & 0xFFFFFFFFULL);
        int64_t b_hi = 0LL, b_lo = 0LL;
        eval_bessel_poly_q93<4, 8, kStirlingBTailQ>(
            t_hi, t_lo, kStirlingBHi, kStirlingBLo, kStirlingBTail, b_hi, b_lo
        );
        q93f corr = q93f_mul(q93f_norm(b_hi, b_lo, -1), inv_x);
        res = q93f_add(res, corr);
    }
    return res;
}

// Evaluate lgamma(x) in q93f for x > 0 (~76+ accurate bits, convergent on x <= 1.5).
FP64_EMU_DEVICE_NOINLINE q93f lgamma_pos_q93f(ufp64_fast x) noexcept {
    if (x >= ufp64_fast{12.0}) return lgamma_stirling_q93f(x);
    if (x <= ufp64_fast{2.5}) {
        // Unified convergent kLgammaZ1 / kLgammaZ2 across (0, 2.5]:
        //   x < 0.5:  u = x in (0, 0.5),         lgamma(x) = u*P1(u) - ln(x)
        //   0.5..1.5: u = x - 1 in [-0.5, 0.5],  lgamma(x) = u*P1(u)
        //   1.5..2.5: u = x - 2 in [-0.5, 0.5],  lgamma(x) = u*P2(u)
        bool is_z1 = (x <= ufp64_fast{1.5});
        bool lt_half = (x < ufp64_fast{0.5});
        ufp64_fast u = lt_half ? x : fast_sub(x, is_z1 ? ufp64_fast{1.0} : ufp64_fast{2.0});
        uint64_t uh = 0ULL;
        uint32_t ul = 0u;
        to_q94_parts(u, uh, ul);
        int32_t seg = __float2int_rd((static_cast<float>(u) + 0.5f) * 16.0f);
        if (seg < 0) seg = 0;
        if (seg > 15) seg = 15;
        int64_t c_q62 = static_cast<int64_t>(2 * seg - 15) << 57;
        auto d_hi = static_cast<int64_t>(uh - static_cast<uint64_t>(c_q62));
        auto t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 5) | ((static_cast<uint64_t>(ul) >> 27) & 0x1FULL)
        );
        auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(ul) << 5) & 0xFFFFFFFFULL);
        int64_t p_hi = 0LL, p_lo = 0LL;
        eval_bessel_poly_q93<4, 11, kLgammaZ1TailQ>(
            t_hi,
            t_lo,
            is_z1 ? kLgammaZ1Hi[seg] : kLgammaZ2Hi[seg],
            is_z1 ? kLgammaZ1Lo[seg] : kLgammaZ2Lo[seg],
            is_z1 ? kLgammaZ1Tail[seg] : kLgammaZ2Tail[seg],
            p_hi,
            p_lo
        );
        q93f res = q93f_mul(q93f_from_ufp(u), q93f_norm(p_hi, p_lo, -1));
        if (lt_half) {
            auto lnx_dd = log_dd_fast<log_base::natural>(x);
            int64_t l_q61 = 0LL, l_l32 = 0LL;
            int32_t el = 0;
            dd_to_q93_norm(-lnx_dd.hi, -lnx_dd.lo, l_q61, l_l32, el);
            res = q93f_add(res, q93f_norm(l_q61, l_l32, el - 1));
        }
        return res;
    }
    // (2.5, 12.0): 38 segments of width 1/4, stored / 32.
    uint64_t xh = 0ULL;
    uint32_t xl = 0u;
    to_q94_parts(x, xh, xl);
    int32_t seg = __float2int_rd((static_cast<float>(x) - 2.5f) * 4.0f);
    if (seg < 0) seg = 0;
    if (seg > 37) seg = 37;
    // Center = 2.5 + (2*seg + 1)/8 = (2*seg + 21)/8; in Q62: (2*seg + 21) << 59 (mod 4 fits!).
    int64_t c_q62 = static_cast<int64_t>(2 * seg + 21) << 59;
    auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
    auto t_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(d_hi) << 3) | ((static_cast<uint64_t>(xl) >> 29) & 7ULL)
    );
    auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 3) & 0xFFFFFFFFULL);
    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_bessel_poly_q93<4, 10, kLgammaMidTailQ>(
        t_hi, t_lo, kLgammaMidHi[seg], kLgammaMidLo[seg], kLgammaMidTail[seg], p_hi, p_lo
    );
    return q93f_norm(p_hi, p_lo, 4);  // * 32 / 2^61 = * 2^(4 - 60)
}

// Fast exact Q61+Q93 lgamma(x) device implementation (convergent across positive & negative x).
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE T lgamma_q93_dev(T x) noexcept {
    if (isnan(x)) return x;
    if (isinf(x) || iszero(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    ufp64_fast xf = to_fast(x);
    bool neg_x = signbit(x);
    ufp64_fast ax = abs(xf);
    if (!neg_x) {
        if (xf > ufp64_fast{2.6e305}) {
            return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
        }
        if (xf == ufp64_fast{1.0} || xf == ufp64_fast{2.0}) {
            return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        }
    } else if (ax.exp >= 52.0f) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    }

    q93f sp{};
    bool neg_ok = true;
    if (neg_x) {
        if (ax >= ufp64_fast{0x1p-40}) {
            sp = sinpi_q93f(ax);
            if (sp.hi == 0LL) {
                return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
            }
            neg_ok = (sp.e >= -1000);
        } else {
            neg_ok = false;
        }
    }

    // Convergent lgamma_pos_q93f evaluation shared across positive (x) and negative (1 - x) lanes.
    ufp64_fast pos_arg = neg_x ? (neg_ok ? fast_add(ufp64_fast{1.0}, ax) : ufp64_fast{1.5}) : xf;
    q93f lg_pos = lgamma_pos_q93f(pos_arg);

    T out{};
    if (!neg_x) {
        constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 11) : 0u;
        if (FP64_EMU_LIKELY(q93f_try_finish<T>(lg_pos, kMargin, out))) return out;
    } else if (neg_ok) {
        bool sp_neg = (sp.hi < 0LL);
        int64_t ah = sp.hi, al = sp.lo;
        if (sp_neg) {
            int64_t nlo = -al;
            ah = -ah + (nlo >> 32);
            al = static_cast<int64_t>(static_cast<uint32_t>(nlo));
        }
        ufp64_fast sp_hi_u = ufp64_fast::from_raw(ah, static_cast<float>(sp.e));
        auto ln_sp = log_dd_fast<log_base::natural>(sp_hi_u);
        int64_t l_q61 = 0LL, l_l32 = 0LL;
        int32_t el = 0;
        bool l_neg = (ln_sp.hi.m < 0LL);
        dd_to_q93_norm(
            l_neg ? -ln_sp.hi : ln_sp.hi, l_neg ? -ln_sp.lo : ln_sp.lo, l_q61, l_l32, el
        );
        q93f ln_sp_q = q93f_norm(l_q61, l_l32, el - 1);
        if (l_neg && ln_sp_q.hi != 0LL) {
            int64_t nlo = -ln_sp_q.lo;
            ln_sp_q.hi = -ln_sp_q.hi + (nlo >> 32);
            ln_sp_q.lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
        }
        if (al != 0LL) {
            // da/a = (al * 2^-32) / ah < 2^-60: 23-bit FP32 rcp gives accuracy <= 2^-83 in 3 insns.
            float ah_f = __uint2float_rn(static_cast<uint32_t>(static_cast<uint64_t>(ah) >> 37));
            float inv_f = 0.0f;
            asm("rcp.approx.ftz.f32 %0, %1;" : "=f"(inv_f) : "f"(ah_f));
            // al * 2^-32 / (ah_f * 2^37) = al * inv_f * 2^-69 -> shift to Q60 * 2^-60 = * 2^0:
            // Wait: corr_q60_m60 = (al * inv_f) * 2^(60 - 69) = (al * inv_f) * 2^-9 -> put at e =
            // -60:
            auto corr_hi = static_cast<int64_t>(
                __float2ll_rn(__uint2float_rn(static_cast<uint32_t>(al)) * inv_f * 16777216.0f)
            );
            // corr_hi represents (al / ah) * 2^(32 + 37 + 24) = (al / ah) * 2^93!
            // In q93f with e = -60, value is hi * 2^(-120), so hi = (al/ah)*2^120 = corr_hi << 27!
            q93f corr = q93f_norm(corr_hi << 27, 0LL, -60);
            ln_sp_q = q93f_add(ln_sp_q, corr);
        }
        constexpr int64_t kLnPiQ61Hi = 2639567404723829271LL;
        constexpr int64_t kLnPiQ61Lo = 2884808077LL;
        q93f term = q93f_sub(q93f_norm(kLnPiQ61Hi, kLnPiQ61Lo, -1), ln_sp_q);
        int32_t top_e = (term.e > lg_pos.e) ? term.e : lg_pos.e;
        q93f res = q93f_sub(term, lg_pos);
        int32_t loss = top_e - res.e;
        if (res.hi != 0LL && loss <= 18) {
            uint32_t margin = detail::unpacked::is_exact_v<T>
                                  ? ((1u << 11) << static_cast<uint32_t>(loss > 0 ? loss : 0))
                                  : 0u;
            if (margin < (1u << 29) && FP64_EMU_LIKELY(q93f_try_finish<T>(res, margin, out))) {
                return out;
            }
        }
    }
    return T{cr::call_cold<cr::lgamma_exact_rne>(static_cast<double>(x))};
}

// Helper: Gamma(x) on [1, 2] in q93f using 16-segment kGamma12 (<= 2^-79.6).
FP64_EMU_DEVICE q93f gamma_12_q93f(ufp64_fast x) noexcept {
    uint64_t xh = 0ULL;
    uint32_t xl = 0u;
    to_q94_parts(x, xh, xl);
    int32_t seg = __float2int_rd((static_cast<float>(x) - 1.0f) * 16.0f);
    if (seg < 0) seg = 0;
    if (seg > 15) seg = 15;
    // Center = 1 + (2*seg + 1)/32 = (2*seg + 33)/32; in Q62: (2*seg + 33) << 57.
    int64_t c_q62 = static_cast<int64_t>(2 * seg + 33) << 57;
    auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
    auto t_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(d_hi) << 5) | ((static_cast<uint64_t>(xl) >> 27) & 0x1FULL)
    );
    auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 5) & 0xFFFFFFFFULL);
    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_bessel_poly_q93<4, 10, kGamma12TailQ>(
        t_hi, t_lo, kGamma12Hi[seg], kGamma12Lo[seg], kGamma12Tail[seg], p_hi, p_lo
    );
    return q93f_norm(p_hi, p_lo, -1);
}

// Helper: Stirling exp(lgamma(u)) in q93f for u >= 12.0 (isolated NOINLINE so small u stays tight).
FP64_EMU_DEVICE_NOINLINE bool tgamma_stirling_q93f(ufp64_fast u, q93f& out_g) noexcept {
    if (u > ufp64_fast{171.6}) return false;
    q93f lg = lgamma_stirling_q93f(u);
    float lg_f = static_cast<float>(static_cast<int32_t>(lg.hi >> 30)) * ldexpf(1.0f, lg.e - 30);
    int32_t n = __float2int_rn(lg_f * 92.332482616893657f);
    int32_t sh_lg = lg.e + 2;
    uint64_t x_hi = 0ULL;
    uint32_t x_lo = 0u;
    if (sh_lg >= 0 && sh_lg < 32) {
        auto s = static_cast<uint32_t>(sh_lg);
        x_hi = (static_cast<uint64_t>(lg.hi) << s) | (static_cast<uint64_t>(lg.lo) >> (32u - s));
        x_lo = static_cast<uint32_t>((static_cast<uint64_t>(lg.lo) << s) & 0xFFFFFFFFULL);
    } else {
        return false;
    }
    auto ni = static_cast<int64_t>(n);
    int64_t diff_lo = static_cast<int64_t>(x_lo) - ni * kLn2_64Rem32 - ((ni * kLn2_64Rem64) >> 32);
    int64_t r_hi =
        static_cast<int64_t>(x_hi - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62)) +
        (diff_lo >> 32);
    auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));
    auto ep = exp_eval_q93(r_hi, r_lo, n);
    out_g = q93f_norm(ep.hi_q61, ep.lo_q93, ep.k - 1);
    return true;
}

// Isolated NOINLINE negative reflection finish pi / (sinpi(x) * Gamma(1 - x)) for tgamma.
// Returns NaN on rare Ziv miss so caller falls through to its single shared call_cold.
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE T tgamma_reflect_finish(q93f sp, q93f g) noexcept {
    q93f denom = q93f_mul(sp, g);
    bool neg_res = (denom.hi < 0LL);
    int64_t dh = denom.hi, dl = denom.lo;
    if (neg_res) {
        int64_t nlo = -dl;
        dh = -dh + (nlo >> 32);
        dl = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }
    q93f pi_q = q93f_norm(kHalfPiQ62, kHalfPiRem32, -1);
    auto dq = div_q94(pi_q.hi, pi_q.lo, dh, dl);
    q93f res = q93f_norm(dq.hi, dq.lo, pi_q.e - denom.e + dq.exp_bias);
    T out{};
    if (res.e > -1020 && res.e < 1020) {
        constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 13) : 0u;
        if (FP64_EMU_LIKELY(q93f_try_finish<T>(res, kMargin, out))) {
            return neg_res ? -out : out;
        }
    }
    return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
}

// Isolated NOINLINE Gamma(u) in q93f for u > 2.0 (returned by value; e == -2000000 on fail).
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE q93f tgamma_gt2_q93f(ufp64_fast u) noexcept {
    if (u < ufp64_fast{12.0}) {
        int32_t k = __float2int_rd(static_cast<float>(u)) - 1;
        if (k < 1) k = 1;
        if (k > 10) k = 10;
        ufp64_fast base_u = fast_sub(u, ufp64_fast{static_cast<float>(k)});
        q93f g = gamma_12_q93f(base_u);
        q93f cur = q93f_from_ufp(base_u);
        const q93f q_one{1LL << 60, 0LL, 0};
        for (int32_t j = 0; j < k; ++j) {
            g = q93f_mul(g, cur);
            if (j + 1 < k) cur = q93f_add(cur, q_one);
        }
        return g;
    }
    q93f g{};
    if (tgamma_stirling_q93f(u, g)) return g;
    return {0LL, 0LL, -2000000};
}

// Fast exact Q61+Q93 tgamma(x) device implementation (handles positive AND negative x!).
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE T tgamma_q93_dev(T x) noexcept {
    if (isnan(x)) return x;
    if (iszero(x)) {
        return T::from_raw(
            signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    if (isinf(x)) {
        return signbit(x) ? T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN) : x;
    }
    ufp64_fast xf = to_fast(x);
    if (xf > ufp64_fast{171.63}) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    }
    if (xf < ufp64_fast{-185.0}) {
        ufp64_fast fl = floor(xf);
        if (fl == xf) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
        ufp64_fast sp{}, cp{};
        sincospi_core_fast(xf, sp, cp);
        return T::from_raw(
            signbit(sp) ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }

    bool neg_x = signbit(x);
    q93f sp{};
    bool neg_ok = true;
    if (neg_x) {
        if (abs(xf) >= ufp64_fast{0x1p-40}) {
            sp = sinpi_q93f(xf);
            if (sp.hi == 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
            neg_ok = (sp.e >= -1000);
        } else {
            neg_ok = false;
        }
    }

    // Convergent Gamma evaluation shared across positive (x) and negative (1 - x) lanes.
    ufp64_fast pos_arg = neg_x ? (neg_ok ? fast_sub(ufp64_fast{1.0}, xf) : ufp64_fast{1.5}) : xf;
    q93f g{};
    bool g_ok = true;
    if (pos_arg <= ufp64_fast{2.0}) {
        bool lt1 = (pos_arg < ufp64_fast{1.0});
        if (lt1 && pos_arg.exp < -1020.0f) {
            g_ok = false;
        } else {
            // Single shared kGamma12 polynomial for both (0, 1) (at 1 + u) and [1, 2] (at u):
            // frac = u (if u < 1) or u - 1 (if 1 <= u <= 2), both exact in Q62+Q94!
            uint64_t uh = 0ULL;
            uint32_t ul = 0u;
            to_q94_parts(pos_arg, uh, ul);
            uint64_t fh = lt1 ? uh : (uh - static_cast<uint64_t>(kQ62One));
            auto seg = static_cast<int32_t>(fh >> 58);
            if (seg < 0) seg = 0;
            if (seg > 15) seg = 15;
            int64_t c_q62 = static_cast<int64_t>(2 * seg + 1) << 57;
            auto d_hi = static_cast<int64_t>(fh - static_cast<uint64_t>(c_q62));
            auto t_hi = static_cast<int64_t>(
                (static_cast<uint64_t>(d_hi) << 5) | ((static_cast<uint64_t>(ul) >> 27) & 0x1FULL)
            );
            auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(ul) << 5) & 0xFFFFFFFFULL);
            int64_t p_hi = 0LL, p_lo = 0LL;
            eval_bessel_poly_q93<4, 10, kGamma12TailQ>(
                t_hi, t_lo, kGamma12Hi[seg], kGamma12Lo[seg], kGamma12Tail[seg], p_hi, p_lo
            );
            if (lt1) {
                bool dummy = false;
                uint64_t um = 0ULL;
                int32_t eu = 0;
                detail::unpacked::normalize_60(pos_arg, dummy, um, eu);
                int64_t r_hi = 0LL, r_lo = 0LL;
                rcp_q93_norm(um, r_hi, r_lo);
                int64_t g_hi = 0LL, g_lo = 0LL;
                mul_q62_q94(p_hi, p_lo, r_hi, r_lo, g_hi, g_lo);
                g = q93f_norm(g_hi, g_lo, -1 - eu);
            } else {
                g = q93f_norm(p_hi, p_lo, -1);
            }
        }
    } else {
        g = tgamma_gt2_q93f(pos_arg);
        g_ok = (g.e > -1500000);
    }

    T out{};
    if (!neg_x) {
        if (g_ok && g.e > -1020 && g.e < 1020) {
            constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 11) : 0u;
            if (FP64_EMU_LIKELY(q93f_try_finish<T>(g, kMargin, out))) return out;
        }
    } else if (neg_ok && g_ok) {
        T r = tgamma_reflect_finish<T>(sp, g);
        if (FP64_EMU_LIKELY(!isnan(r))) return r;
    }
    return T{cr::call_cold<cr::tgamma_exact_rne>(static_cast<double>(x))};
}

// Pure-Q93 ln(x + sqrt(x^2 +- 1)) for asinh (|x| >= 0.125) and acosh (x >= 1.005):
// ZERO ufp64_fast arithmetic, ZERO divisions, ZERO log_dd_fast, ZERO warp divergence!
template <bool IsAcosh>
FP64_EMU_NODISCARD FP64_EMU_DEVICE q93f asinh_acosh_q93f(ufp64_fast ax) noexcept {
    bool dummy = false;
    uint64_t xm = 0ULL;
    int32_t ex = 0;
    detail::unpacked::normalize_60(ax, dummy, xm, ex);
    if (ex >= 40) {
        return ln_q93f_from_norm(xm, 0u, ex + 1);
    }
    unsigned __int128 x2 = static_cast<unsigned __int128>(xm) * xm;
    unsigned __int128 w128 = 0;
    int32_t w_base_e = 0;
    if constexpr (IsAcosh) {
        w128 = x2 - (static_cast<unsigned __int128>(1) << static_cast<uint32_t>(120 - 2 * ex));
        w_base_e = 2 * ex - 120;
    } else {
        if (ex >= 0) {
            w128 = x2 + (static_cast<unsigned __int128>(1) << static_cast<uint32_t>(120 - 2 * ex));
            w_base_e = 2 * ex - 120;
        } else {
            w128 =
                (static_cast<unsigned __int128>(1) << 120) + (x2 >> static_cast<uint32_t>(-2 * ex));
            w_base_e = -120;
        }
    }
    auto w_hi64 = static_cast<uint64_t>(w128 >> 64);
    int32_t lz = __clzll(static_cast<unsigned long long>(w_hi64));
    int32_t rsh = 67 - lz;  // MSB at (127 - lz) -> bring to bit 60
    auto wm60 = static_cast<uint64_t>(w128 >> static_cast<uint32_t>(rsh));
    uint32_t wl32 = (rsh >= 32) ? static_cast<uint32_t>(w128 >> static_cast<uint32_t>(rsh - 32))
                                : static_cast<uint32_t>(w128 << static_cast<uint32_t>(32 - rsh));
    int32_t ew = w_base_e + 127 - lz;

    int64_t u_q61 = 0LL, u_l32 = 0LL;
    int32_t eu = 0;
    rsqrt_q93_fast(wm60, wl32, ew, u_q61, u_l32, eu);
    auto w_q61 = static_cast<int64_t>((wm60 << 1) | (wl32 >> 31));
    auto w_l32 = static_cast<int64_t>((static_cast<uint64_t>(wl32) << 1) & 0xFFFFFFFFULL);
    int64_t sq_hi = 0LL, sq_lo = 0LL;
    mul_q62_q94(w_q61, w_l32, u_q61, u_l32, sq_hi, sq_lo);
    q93f sq = q93f_norm(sq_hi, sq_lo, ew + eu);
    q93f s = q93f_add({static_cast<int64_t>(xm), 0LL, ex}, sq);
    return ln_q93f_from_norm(static_cast<uint64_t>(s.hi), static_cast<uint32_t>(s.lo), s.e);
}

// Isolated NOINLINE small-x Q61+Q93 helpers for asinh (|x| < 0.125) and acosh (1 < x < 2)
// so register pressure stays <= 80 on both small and general paths.
template <typename T>
FP64_EMU_DEVICE_NOINLINE bool asinh_small_q93(ufp64_fast ax, T& out) noexcept {
    bool dummy = false;
    uint64_t xm = 0ULL;
    int32_t ex = 0;
    detail::unpacked::normalize_60(ax, dummy, xm, ex);
    auto x_q61 = static_cast<int64_t>(xm << 1);
    int64_t x2_hi = 0LL, x2_lo = 0LL;
    mul_q62_q94(x_q61, 0LL, x_q61, 0LL, x2_hi, x2_lo);
    int32_t sh = -2 * ex - 2;
    int64_t z_hi = 0LL, z_lo = 0LL;
    if (sh == 0) {
        z_hi = x2_hi;
        z_lo = x2_lo;
    } else if (sh > 0 && sh < 92) {
        shift_right_q93(x2_hi, x2_lo, static_cast<uint32_t>(sh), z_hi, z_lo);
    }
    auto seg = static_cast<int32_t>(z_hi >> 57);
    if (seg > 7) seg = 7;
    int64_t d_hi = z_hi - (static_cast<int64_t>(2 * seg + 1) << 56);
    auto t_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(d_hi) << 6) | ((static_cast<uint64_t>(z_lo) >> 26) & 0x3FULL)
    );
    auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 6) & 0xFFFFFFFFULL);
    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_bessel_poly_q93<4, 8, kAsinhQTailQ>(
        t_hi, t_lo, kAsinhQHi[seg], kAsinhQLo[seg], kAsinhQTail[seg], p_hi, p_lo
    );
    int64_t a_hi = 0LL, a_lo = 0LL;
    mul_q62_q94(p_hi, p_lo, x_q61, 0LL, a_hi, a_lo);
    return try_finish_rne_q93<T>(a_hi, a_lo, ex + 1, 1u << 8, out);
}

template <typename T>
FP64_EMU_DEVICE_NOINLINE bool acosh_small_q93(ufp64_fast xf, T& out) noexcept {
    // 1 < x < 2: t = x - 1 in (0, 1) is Sterbenz-exact; acosh(1+t) = sqrt(2*t) * P(t) (<= 2^-82.8).
    const ufp64_fast one = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    ufp64_fast t = fast_sub(xf, one);
    ufp64_fast s2t = fast_ldexp(t, 1);
    int64_t rq_hi = 0LL, rq_lo = 0LL;
    int32_t rq_e = 0;
    rsqrt_q93_norm(s2t, rq_hi, rq_lo, rq_e);
    q93f sq = q93f_mul(q93f_from_ufp(s2t), q93f_norm(rq_hi, rq_lo, rq_e - 1));
    uint64_t th = 0ULL;
    uint32_t tl = 0u;
    to_q94_parts(t, th, tl);
    auto seg = static_cast<int32_t>(th >> 59);
    if (seg < 0) seg = 0;
    if (seg > 7) seg = 7;
    int64_t c_q62 = static_cast<int64_t>(2 * seg + 1) << 58;
    auto d_hi = static_cast<int64_t>(th - static_cast<uint64_t>(c_q62));
    auto u_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(d_hi) << 4) | ((static_cast<uint64_t>(tl) >> 28) & 0xFULL)
    );
    auto u_lo = static_cast<int64_t>((static_cast<uint64_t>(tl) << 4) & 0xFFFFFFFFULL);
    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_bessel_poly_q93<4, 9, kAcoshQTailQ>(
        u_hi, u_lo, kAcoshQHi[seg], kAcoshQLo[seg], kAcoshQTail[seg], p_hi, p_lo
    );
    q93f res = q93f_mul(sq, q93f_norm(p_hi, p_lo, -1));
    return q93f_try_finish<T>(res, 1u << 8, out);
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
        uint64_t x_hi = 0ULL;
        uint32_t x_lo = 0u;
        uint32_t q = 0u;
        int64_t r_hi = 0LL;
        bool tiny_x = (ax.exp < -20.0f);
        if (!tiny_x) {
            detail::math::to_q94_parts(ax, x_hi, x_lo);
            auto q_raw = static_cast<uint32_t>((x_hi + (1ULL << 60)) >> 61);
            r_hi = static_cast<int64_t>(x_hi - (static_cast<uint64_t>(q_raw) << 61));
            q = q_raw & 3u;
            if (FP64_EMU_UNLIKELY(r_hi == 0LL && x_lo == 0u)) {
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
        }
        T s_out{};
        T c_out{};
        bool s_ok = false;
        bool c_ok = false;
        bool swap = (q & 1u) != 0u;
        int64_t abs_r_hi = (r_hi < 0LL) ? -r_hi : r_hi;
        if (FP64_EMU_LIKELY(!tiny_x && abs_r_hi >= (1LL << 42))) {
            auto r2_hi = static_cast<int64_t>((static_cast<uint64_t>(r_hi) << 1) | (x_lo >> 31));
            auto r2_lo = static_cast<int64_t>((static_cast<uint64_t>(x_lo) << 1) & 0xFFFFFFFFULL);
            int64_t t_hi = 0LL, t_lo = 0LL;
            detail::math::mul_q62_q94(
                r2_hi, r2_lo, detail::math::kHalfPiQ62, detail::math::kHalfPiRem32, t_hi, t_lo
            );
            int64_t sr_hi = 0LL, sr_lo = 0LL;
            int64_t cr_hi = 0LL, cr_lo = 0LL;
            detail::math::eval_sincos_q94(t_hi, t_lo, sr_hi, sr_lo, cr_hi, cr_lo);
            s_ok = detail::math::try_finish_rne_q93<T, true>(
                swap ? cr_hi : sr_hi, swap ? cr_lo : sr_lo, -2, 1u << 12, s_out
            );
            c_ok = detail::math::try_finish_rne_q93<T, true>(
                swap ? sr_hi : cr_hi, swap ? sr_lo : cr_lo, -2, 1u << 12, c_out
            );
        } else {
            detail::math::q93f rq =
                tiny_x ? detail::math::q93f_from_ufp(ax)
                       : detail::math::q93f_norm(r_hi, static_cast<int64_t>(x_lo), -2);
            detail::math::q93f pi_q =
                detail::math::q93f_norm(detail::math::kHalfPiQ62, detail::math::kHalfPiRem32, -1);
            detail::math::q93f t = detail::math::q93f_mul(rq, pi_q);
            detail::math::q93f sv = t;
            detail::math::q93f cv = {1LL << 60, 0LL, 0};
            if (rq.e >= -30) {
                detail::math::q93f t2 = detail::math::q93f_mul(t, t);
                constexpr int64_t kInv6Q60Hi = 192153584101141162LL;
                constexpr int64_t kInv6Q60Lo = 2863311531LL;
                detail::math::q93f s_corr =
                    detail::math::q93f_mul(t2, detail::math::q93f_norm(kInv6Q60Hi, kInv6Q60Lo, 0));
                sv = detail::math::q93f_mul(t, detail::math::q93f_sub({1LL << 60, 0LL, 0}, s_corr));
                t2.e -= 1;
                cv = detail::math::q93f_sub({1LL << 60, 0LL, 0}, t2);
            }
            s_ok = detail::math::q93f_try_finish<T>(swap ? cv : sv, 1u << 12, s_out);
            c_ok = detail::math::q93f_try_finish<T>(swap ? sv : cv, 1u << 12, c_out);
        }
        bool neg_s = (q >= 2u) ^ neg_x;
        bool neg_c = (q == 1u || q == 2u);
        s = FP64_EMU_LIKELY(s_ok)
                ? (neg_s ? -s_out : s_out)
                : T{detail::math::cr::call_cold<detail::math::cr::sinpi_exact_rne>(
                      static_cast<double>(x)
                  )};
        c = FP64_EMU_LIKELY(c_ok)
                ? (neg_c ? -c_out : c_out)
                : T{detail::math::cr::call_cold<detail::math::cr::cospi_exact_rne>(
                      static_cast<double>(x)
                  )};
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
#if FP64_EMU_IS_DEVICE_CODE
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return detail::math::trigpi_single_dev<T, false>(x);
    }
#endif
    T s{};
    T c{};
    sincospi(x, s, c);
    return s;
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cospi(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return detail::math::trigpi_single_dev<T, true>(x);
    }
#endif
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
        if (ax == one) {
            const T kHalfPi = T{1.57079632679489661923132169163975144};
            return signbit(x) ? -kHalfPi : kHalfPi;
        }
        return detail::math::asin_acos_q93_dev<T, false>(x);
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
        if (iszero(x)) return T{1.57079632679489661923132169163975144};
        if (ax == one) return T{3.14159265358979323846264338327950288};
        return detail::math::asin_acos_q93_dev<T, true>(x);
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
        T out{};
        if (FP64_EMU_UNLIKELY(ax.exp < -3.0f)) {
            if (FP64_EMU_LIKELY(detail::math::asinh_small_q93<T>(ax, out))) {
                return signbit(x) ? -out : out;
            }
            return T{detail::math::cr::call_cold<detail::math::cr::asinh_exact_rne>(
                static_cast<double>(x)
            )};
        }
        detail::math::q93f res = detail::math::asinh_acosh_q93f<false>(ax);
        if (FP64_EMU_LIKELY(detail::math::q93f_try_finish<T>(res, 1u << 12, out))) {
            return signbit(x) ? -out : out;
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::asinh_exact_rne>(static_cast<double>(x))
        };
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
        T out{};
        if (FP64_EMU_UNLIKELY(xf < ufp64_fast{1.005})) {
            if (FP64_EMU_LIKELY(detail::math::acosh_small_q93<T>(xf, out))) return out;
            return T{detail::math::cr::call_cold<detail::math::cr::acosh_exact_rne>(
                static_cast<double>(x)
            )};
        }
        detail::math::q93f res = detail::math::asinh_acosh_q93f<true>(xf);
        if (FP64_EMU_LIKELY(detail::math::q93f_try_finish<T>(res, 1u << 12, out))) {
            return out;
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::acosh_exact_rne>(static_cast<double>(x))
        };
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
        T out{};
        if (FP64_EMU_UNLIKELY(ax.exp < -4.0f)) {
            // |x| < 1/16: 8-segment Q61+Q93 polynomial for atanh(|x|)/(2*|x|) on z = x^2 (<=
            // 2^-82).
            bool dummy = false;
            uint64_t xm = 0ULL;
            int32_t ex = 0;
            detail::unpacked::normalize_60(ax, dummy, xm, ex);
            auto x_q61 = static_cast<int64_t>(xm << 1);
            int64_t x2_hi = 0LL, x2_lo = 0LL;
            detail::math::mul_q62_q94(x_q61, 0LL, x_q61, 0LL, x2_hi, x2_lo);
            int32_t sh = -2 * ex - 2;
            int64_t z_hi = 0LL, z_lo = 0LL;
            if (sh == 0) {
                z_hi = x2_hi;
                z_lo = x2_lo;
            } else if (sh > 0 && sh < 92) {
                detail::math::shift_right_q93(x2_hi, x2_lo, static_cast<uint32_t>(sh), z_hi, z_lo);
            }
            auto seg = static_cast<int32_t>(z_hi >> 57);
            if (seg > 7) seg = 7;
            int64_t d_hi = z_hi - (static_cast<int64_t>(2 * seg + 1) << 56);
            auto t_hi = static_cast<int64_t>(
                (static_cast<uint64_t>(d_hi) << 6) | ((static_cast<uint64_t>(z_lo) >> 26) & 0x3FULL)
            );
            auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 6) & 0xFFFFFFFFULL);
            int64_t p_hi = 0LL, p_lo = 0LL;
            detail::math::eval_bessel_poly_q93<4, 8, detail::math::kAtanhQTailQ>(
                t_hi,
                t_lo,
                detail::math::kAtanhQHi[seg],
                detail::math::kAtanhQLo[seg],
                detail::math::kAtanhQTail[seg],
                p_hi,
                p_lo
            );
            int64_t a_hi = 0LL, a_lo = 0LL;
            detail::math::mul_q62_q94(p_hi, p_lo, x_q61, 0LL, a_hi, a_lo);
            if (FP64_EMU_LIKELY(
                    detail::math::try_finish_rne_q93<T>(a_hi, a_lo, ex + 1, 1u << 8, out)
                )) {
                return signbit(x) ? -out : out;
            }
            return T{detail::math::cr::call_cold<detail::math::cr::atanh_exact_rne>(
                static_cast<double>(x)
            )};
        }
        // 0.5 < |x| < 1: 1 + |x| (<= 54 bits) and 1 - |x| (Sterbenz-exact) are both exact in
        // 61-bit ufp64_fast! Use single Q94 div_q94 + log_dd_fast + 3-insn FP32 rcp refinement.
        ufp64_fast p = detail::math::fast_add(one, ax);
        ufp64_fast m = detail::math::fast_sub(one, ax);
        bool dp = false, dm = false;
        uint64_t pm = 0ULL, mm = 0ULL;
        int32_t pe = 0, me = 0;
        detail::unpacked::normalize_60(p, dp, pm, pe);
        detail::unpacked::normalize_60(m, dm, mm, me);
        auto q =
            detail::math::div_q94(static_cast<int64_t>(pm), 0LL, static_cast<int64_t>(mm), 0LL);
        ufp64_fast q_hi_u = ufp64_fast::from_raw(q.hi, static_cast<float>(pe - me + q.exp_bias));
        auto lg = detail::math::log_dd_fast<detail::math::log_base::natural>(q_hi_u);
        float qh_f = __uint2float_rn(static_cast<uint32_t>(static_cast<uint64_t>(q.hi) >> 37));
        float inv_f = 0.0f;
        asm("rcp.approx.ftz.f32 %0, %1;" : "=f"(inv_f) : "f"(qh_f));
        ufp64_fast corr =
            ufp64_fast{__uint2float_rn(static_cast<uint32_t>(q.lo)) * inv_f * 0x1p-69f};
        ufp64_fast r_hi = detail::math::fast_ldexp(lg.hi, -1);
        ufp64_fast r_lo = detail::math::fast_ldexp(detail::math::fast_add(lg.lo, corr), -1);
        // Q94 log_dd_fast (<= 2^-27 ULP). Margin 1u<<14.
        if (FP64_EMU_LIKELY(detail::math::try_finish_rne_dd<T>(r_hi, r_lo, 1u << 14, out))) {
            return signbit(x) ? -out : out;
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::atanh_exact_rne>(static_cast<double>(x))
        };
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
        return detail::math::erf_exact_q93_dev<T>(x);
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
        return detail::math::normcdf_exact_q93_dev<T>(x);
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
    if constexpr (detail::unpacked::is_exact_v<T>) {
        bool is_tail = (ay > ufp64_fast{0.75});
        ufp64_fast arg = is_tail ? detail::math::fast_sub(one, ay) : ay;
        detail::math::q93_result z = detail::math::eval_erfinv_uni_q93(arg, is_tail);
        T res{};
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_q93<T>(z.hi, z.lo, z.exp_bias, 1u << 7, res)
            )) {
            return signbit(y) ? -res : res;
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::erfinv_exact_rne>(static_cast<double>(y))
        };
    }
    ufp64_fast out{};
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
    if (iszero(p)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (pf.m < 0LL || pf.exp > 1.0f || (pf.exp == 1.0f && pf.m > detail::unpacked::kOne)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (pf.exp == 1.0f) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (pf.exp == 0.0f && pf.m == detail::unpacked::kOne) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
    bool neg = (pf.exp >= 0.0f);
    if constexpr (detail::unpacked::is_exact_v<T>) {
        bool is_tail = (pf.exp < -2.0f || (pf.exp == 0.0f && pf.m > (7LL << 58)));
        int64_t a_hi = 0LL, a_lo = 0LL;
        ufp64_fast tail_p{};
        if (!is_tail) {
            uint64_t ph = 0ULL;
            uint32_t pl = 0u;
            detail::math::to_q94_parts(pf, ph, pl);
            // |1 - pf| in Q62+Q94 (exact for pf in [0.25, 1.75]; zero fast_sub/renorm!).
            if (neg) {
                a_hi = static_cast<int64_t>(ph) - detail::math::kQ62One;
                a_lo = static_cast<int64_t>(pl);
            } else {
                int64_t dlo = -static_cast<int64_t>(pl);
                a_hi = detail::math::kQ62One - static_cast<int64_t>(ph) + (dlo >> 32);
                a_lo = static_cast<int64_t>(static_cast<uint32_t>(dlo));
            }
        } else {
            tail_p = neg ? detail::math::fast_sub(ufp64_fast{2.0}, pf) : pf;
        }
        detail::math::q93_result z = detail::math::eval_erfinv_uni_q94(a_hi, a_lo, tail_p, is_tail);
        T res{};
        if (FP64_EMU_LIKELY(
                detail::math::try_finish_rne_q93<T>(z.hi, z.lo, z.exp_bias, 1u << 7, res)
            )) {
            return neg ? -res : res;
        }
        return T{
            detail::math::cr::call_cold<detail::math::cr::erfcinv_exact_rne>(static_cast<double>(p))
        };
    }
    ufp64_fast q = neg ? detail::math::fast_sub(ufp64_fast{2.0}, pf) : pf;
    ufp64_fast res = detail::math::erfcinv_pos_fast(q);
    ufp64_fast out = neg ? -res : res;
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
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return detail::math::lgamma_q93_dev<T>(x);
    }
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
        return detail::math::finish<T>(res);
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
    if constexpr (detail::unpacked::is_exact_v<T>) {
        return detail::math::tgamma_q93_dev<T>(x);
    }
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
