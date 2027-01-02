#ifndef FP64_EMU_DETAIL_MATH_CR_MPF_EXP_LOG_CUH
#define FP64_EMU_DETAIL_MATH_CR_MPF_EXP_LOG_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/math/cr_exact_algebraic.cuh>
#include <fp64_emu/detail/math/mpf.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>

#include <cstdint>

// Certified Ziv-escalating correctly-rounded IEEE-754 RNE routines (0 FP64 SASS, identical host &
// device, runtime-precision mpf_val to avoid register explosion) for:
//   exp, exp2, expm1, log, log2, log10, log1p, pow.
// Last-level precision rationale (Table Maker's Dilemma):
//   - Univariate exp/exp2/expm1/log/log2/log10/log1p: worst-case binary64 TMD run of identical
//     bits after the rounding bit is <= 159 bits (Lefevre & Muller); 8 limbs (512 bits) gives
//     > 300 bits headroom after argument reduction and polynomial rounding.
//   - Bivariate pow(x, y): exact rational powers (small integer/dyadic y with exact base) are
//     handled separately in exact 1024-bit integer arithmetic before entering Ziv; for all
//     non-exact cases, Lefevre's worst-case binary64 pow TMD is <= 165 bits, and 16 limbs
//     (1024 bits) provides > 800 bits headroom.

namespace fp64_emu::detail::math::cr {

// Cancellation-free expm1(r) = exp(r) - 1 for |r| <= 0.5 via halvings + Taylor + doubling
// identity y -> y * (y + 2).
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_expm1_reduced(mp::mpf_val& dst, const mp::mpf_val& r) noexcept {
    int n = r.n;
    if (r.zero) {
        mp::mpf_copy(dst, r);
        return;
    }
    int s = 0;
    if (r.exp >= -8) {
        s = r.exp + 9;
        if (s > 12) s = 12;
    }
    mp::mpf_val t{};
    mp::mpf_copy(t, r);
    mp::mpf_ldexp_inplace(t, -s);
    mp::mpf_val sum{};
    mp::mpf_val term{};
    mp::mpf_copy(sum, t);
    mp::mpf_copy(term, t);
    const int32_t stop_exp = t.exp - 64 * n - 8;
    for (uint32_t k = 2u; k < 200u; ++k) {
        mp::mpf_mul(term, term, t);
        mp::mpf_div_u32(term, term, k);
        mp::mpf_add(sum, sum, term);
        if (term.zero || term.exp < stop_exp) break;
    }
    mp::mpf_val two{};
    mp::mpf_from_u64(two, 2ULL, n);
    for (int i = 0; i < s; ++i) {
        mp::mpf_add(term, sum, two);
        mp::mpf_mul(sum, sum, term);
    }
    mp::mpf_copy(dst, sum);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_exp_core(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    if (x.zero) {
        mp::mpf_set_one(dst, n, false);
        return;
    }
    mp::mpf_val tmp{};
    mp::mpf_from_const(tmp, mpf_const::kInvLn2, n);
    mp::mpf_mul(tmp, x, tmp);
    int64_t k = mp::mpf_to_nearest_i64(tmp);

    mp::mpf_val ln2{};
    mp::mpf_from_const(ln2, mpf_const::kLn2, n);
    mp::mpf_from_i64(tmp, k, n);
    mp::mpf_mul(tmp, tmp, ln2);
    mp::mpf_sub(tmp, x, tmp);  // r = x - k * ln2
    mpf_expm1_reduced(tmp, tmp);

    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_add(dst, one, tmp);
    mp::mpf_ldexp_inplace(dst, static_cast<int32_t>(k));
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_expm1_core(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    if (x.zero) {
        mp::mpf_copy(dst, x);
        return;
    }
    if (x.exp <= -2) {
        mpf_expm1_reduced(dst, x);
        return;
    }
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mpf_exp_core(dst, x);
    mp::mpf_sub(dst, dst, one);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_exp2_core(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    if (x.zero) {
        mp::mpf_set_one(dst, n, false);
        return;
    }
    int64_t k = mp::mpf_to_nearest_i64(x);
    mp::mpf_val tmp{};
    mp::mpf_from_i64(tmp, k, n);
    mp::mpf_sub(tmp, x, tmp);  // f = x - k
    if (tmp.zero) {
        mp::mpf_set_one(dst, n, false);
        mp::mpf_ldexp_inplace(dst, static_cast<int32_t>(k));
        return;
    }
    mp::mpf_val ln2{};
    mp::mpf_from_const(ln2, mpf_const::kLn2, n);
    mp::mpf_mul(tmp, tmp, ln2);
    mpf_expm1_reduced(tmp, tmp);
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_add(dst, one, tmp);
    mp::mpf_ldexp_inplace(dst, static_cast<int32_t>(k));
}

// Compute log(1 + d) for |d| < 0.04 directly via u = d / (2 + d), log(1 + d) = 2 * sum
// u^(2k+1)/(2k+1).
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_log1p_small(mp::mpf_val& dst, const mp::mpf_val& d) noexcept {
    int n = d.n;
    if (d.zero) {
        mp::mpf_copy(dst, d);
        return;
    }
    mp::mpf_val u{};
    mp::mpf_val u2{};
    mp::mpf_from_u64(u2, 2ULL, n);
    mp::mpf_add(u2, u2, d);
    mp::mpf_div(u, d, u2);
    mp::mpf_mul(u2, u, u);

    mp::mpf_val sum{};
    mp::mpf_val p{};
    mp::mpf_val term{};
    mp::mpf_copy(sum, u);
    mp::mpf_copy(p, u);
    const int32_t stop_exp = u.exp - 64 * n - 8;
    for (uint32_t k = 1u; k < 200u; ++k) {
        mp::mpf_mul(p, p, u2);
        mp::mpf_div_u32(term, p, 2u * k + 1u);
        mp::mpf_add(sum, sum, term);
        if (term.zero || term.exp < stop_exp) break;
    }
    mp::mpf_ldexp_inplace(sum, 1);
    mp::mpf_copy(dst, sum);
}

// Natural logarithm for x > 0 via scaling to [sqrt(1/2), sqrt(2)], square-root argument reduction,
// and series 2 * sum u^(2k+1)/(2k+1).
FP64_EMU_HOST_DEVICE_NOINLINE void mpf_log_core(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    int32_t e = x.exp;
    mp::mpf_val m{};
    mp::mpf_copy(m, x);
    mp::mpf_ldexp_inplace(m, -e);

    mp::mpf_val tmp{};
    mp::mpf_from_const(tmp, mpf_const::kSqrt2, n);
    if (mp::mpf_cmp_abs(m, tmp) > 0) {
        mp::mpf_ldexp_inplace(m, -1);
        ++e;
    }

    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    mp::mpf_sub(tmp, m, one);  // d = m - 1
    if (tmp.zero) {
        if (e == 0) {
            mp::mpf_set_zero(dst, n, false);
            return;
        }
        mp::mpf_from_i64(dst, e, n);
        mp::mpf_from_const(tmp, mpf_const::kLn2, n);
        mp::mpf_mul(dst, dst, tmp);
        return;
    }

    int s = 0;
    if (tmp.exp >= -5) {
        s = 5;
        for (int i = 0; i < s; ++i) {
            mp::mpf_sqrt(m, m);
        }
        mp::mpf_sub(tmp, m, one);
    }
    mpf_log1p_small(dst, tmp);
    mp::mpf_ldexp_inplace(dst, s);
    if (e == 0) return;

    mp::mpf_from_i64(m, e, n);
    mp::mpf_from_const(tmp, mpf_const::kLn2, n);
    mp::mpf_mul(tmp, m, tmp);
    mp::mpf_add(dst, tmp, dst);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_log1p_core(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    int n = x.n;
    if (x.zero) {
        mp::mpf_copy(dst, x);
        return;
    }
    if (x.exp <= -5) {
        mpf_log1p_small(dst, x);
        return;
    }
    mp::mpf_val tmp{};
    mp::mpf_set_one(tmp, n, false);
    mp::mpf_add(tmp, tmp, x);
    mpf_log_core(dst, tmp);
}

// --- Public Ziv-escalating IEEE-754 RNE cold-path entry points ---

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double exp_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t abs_x = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (abs_x > kInf) return mp::bits_to_f64(kQNaN);
    if (abs_x == 0ULL) return 1.0;
    if (abs_x == kInf) return (bx >> 63) ? 0.0 : mp::bits_to_f64(kInf);

    if ((bx >> 63) == 0ULL) {
        if (abs_x >= 0x40862E42FEFA39F0ULL) return mp::bits_to_f64(kInf);
    } else {
        if (abs_x >= 0x40874910D52D3052ULL) return 0.0;
    }

    mp::mpf_val mx{};
    mp::mpf_val my{};
    double out = 0.0;
    int err_sh = 18;
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(mx, bx, n);
        mpf_exp_core(my, mx);
        if (n == 16) return mp::mpf_to_double_rne(my);
        if (mp::mpf_try_round_rne(my, 1ULL << err_sh, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double exp2_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t abs_x = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (abs_x > kInf) return mp::bits_to_f64(kQNaN);
    if (abs_x == 0ULL) return 1.0;
    if (abs_x == kInf) return (bx >> 63) ? 0.0 : mp::bits_to_f64(kInf);
    if ((bx >> 63) == 0ULL) {
        if (abs_x >= 0x4090000000000000ULL) return mp::bits_to_f64(kInf);
    } else {
        if (abs_x >= 0x4090CC0000000000ULL) return 0.0;
    }

    mp::mpf_val mx{};
    mp::mpf_val my{};
    mp::mpf_from_bits(mx, bx, 2);
    int64_t k = mp::mpf_to_nearest_i64(mx);
    mp::mpf_from_i64(my, k, 2);
    mp::mpf_sub(my, mx, my);
    if (my.zero) {
        mp::mpf_set_one(my, 2, false);
        mp::mpf_ldexp_inplace(my, static_cast<int32_t>(k));
        return mp::mpf_to_double_rne(my);
    }

    double out = 0.0;
    int err_sh = 18;
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(mx, bx, n);
        mpf_exp2_core(my, mx);
        if (n == 16) return mp::mpf_to_double_rne(my);
        if (mp::mpf_try_round_rne(my, 1ULL << err_sh, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double expm1_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t abs_x = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (abs_x > kInf) return mp::bits_to_f64(kQNaN);
    if (abs_x == 0ULL) return x;
    if (abs_x == kInf) return (bx >> 63) ? -1.0 : mp::bits_to_f64(kInf);
    if ((bx >> 63) == 0ULL) {
        if (abs_x >= 0x40862E42FEFA39F0ULL) return mp::bits_to_f64(kInf);
    } else {
        if (abs_x >= 0x4042C00000000000ULL) return -1.0;
    }

    mp::mpf_val mx{};
    mp::mpf_val my{};
    double out = 0.0;
    int err_sh = 18;
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(mx, bx, n);
        mpf_expm1_core(my, mx);
        if (n == 16) return mp::mpf_to_double_rne(my);
        if (mp::mpf_try_round_rne(my, 1ULL << err_sh, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double exp10_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t abs_x = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (abs_x > kInf) return mp::bits_to_f64(kQNaN);
    if (abs_x == 0ULL) return 1.0;
    if (abs_x == kInf) return (bx >> 63) ? 0.0 : mp::bits_to_f64(kInf);
    if ((bx >> 63) == 0ULL) {
        // 10^308.25471555991675 overflows binary64.
        if (abs_x >= 0x4073500000000000ULL) return mp::bits_to_f64(kInf);
        // Exact non-negative integer powers 10^0..10^22 fit exactly in 53 bits.
        if (abs_x <= 0x4036000000000000ULL) {
            auto biased = static_cast<uint32_t>(abs_x >> 52);
            if (biased >= 1023u) {
                int shift = 52 - static_cast<int>(biased - 1023u);
                uint64_t sig = (1ULL << 52) | (abs_x & 0x000FFFFFFFFFFFFFULL);
                uint64_t mask = (shift == 0) ? 0ULL : ((1ULL << shift) - 1ULL);
                if ((sig & mask) == 0ULL) {
                    int k = static_cast<int>(sig >> shift);
                    if (k <= 22) {
                        mp::mpf_val p{};
                        mp::mpf_set_one(p, 2, false);
                        for (int i = 0; i < k; ++i) mp::mpf_mul_u64(p, p, 10ULL);
                        return mp::mpf_to_double_rne(p);
                    }
                }
            }
        }
    } else {
        // 10^-323.60724533877976 underflows below 0.5 * 2^-1074.
        if (abs_x >= 0x4074500000000000ULL) return 0.0;
    }

    mp::mpf_val mx{};
    mp::mpf_val ln10{};
    mp::mpf_val prod{};
    mp::mpf_val my{};
    double out = 0.0;
    int err_sh = 18;
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(mx, bx, n);
        mp::mpf_from_const(ln10, mpf_const::kLn10, n);
        mp::mpf_mul(prod, mx, ln10);
        mpf_exp_core(my, prod);
        if (n == 16) return mp::mpf_to_double_rne(my);
        if (mp::mpf_try_round_rne(my, 1ULL << err_sh, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double log_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if ((bx & 0x7FFFFFFFFFFFFFFFULL) > kInf) return mp::bits_to_f64(kQNaN);
    if ((bx & 0x7FFFFFFFFFFFFFFFULL) == 0ULL) return mp::bits_to_f64(0xFFF0000000000000ULL);
    if ((bx >> 63) != 0ULL) return mp::bits_to_f64(kQNaN);
    if (bx == kInf) return x;
    if (bx == 0x3FF0000000000000ULL) return 0.0;

    mp::mpf_val mx{};
    mp::mpf_val my{};
    double out = 0.0;
    int err_sh = 18;
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(mx, bx, n);
        mpf_log_core(my, mx);
        if (n == 16) return mp::mpf_to_double_rne(my);
        if (mp::mpf_try_round_rne(my, 1ULL << err_sh, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double log2_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if ((bx & 0x7FFFFFFFFFFFFFFFULL) > kInf) return mp::bits_to_f64(kQNaN);
    if ((bx & 0x7FFFFFFFFFFFFFFFULL) == 0ULL) return mp::bits_to_f64(0xFFF0000000000000ULL);
    if ((bx >> 63) != 0ULL) return mp::bits_to_f64(kQNaN);
    if (bx == kInf) return x;

    uint64_t m = 0ULL;
    int32_t e = 0;
    unpack_pos_double(bx, m, e);
    mp::mpf_val mx{};
    mp::mpf_val my{};
    if (m == (1ULL << 52)) {
        mp::mpf_from_i64(my, e, 2);
        return mp::mpf_to_double_rne(my);
    }

    mp::mpf_val scale{};
    double out = 0.0;
    int err_sh = 18;
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(mx, bx, n);
        mpf_log_core(my, mx);
        mp::mpf_from_const(scale, mpf_const::kInvLn2, n);
        mp::mpf_mul(my, my, scale);
        if (n == 16) return mp::mpf_to_double_rne(my);
        if (mp::mpf_try_round_rne(my, 1ULL << err_sh, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double log10_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if ((bx & 0x7FFFFFFFFFFFFFFFULL) > kInf) return mp::bits_to_f64(kQNaN);
    if ((bx & 0x7FFFFFFFFFFFFFFFULL) == 0ULL) return mp::bits_to_f64(0xFFF0000000000000ULL);
    if ((bx >> 63) != 0ULL) return mp::bits_to_f64(kQNaN);
    if (bx == kInf) return x;

    mp::mpf_val mx{};
    mp::mpf_val my{};
    {
        uint64_t p10 = 1ULL;
        for (int k = 0; k <= 19; ++k) {
            mp::mpf_from_u64(mx, p10, 2);
            if (bx == mp::mpf_to_double_bits_rne(mx)) {
                mp::mpf_from_i64(my, k, 2);
                return mp::mpf_to_double_rne(my);
            }
            if (k < 19) p10 *= 10ULL;
        }
        if (bx == 0x4415AF1D78B58C40ULL) return 20.0;
        if (bx == 0x444B1AE4D6E2EF50ULL) return 21.0;
        if (bx == 0x4480F0CF064DD592ULL) return 22.0;
    }

    mp::mpf_val scale{};
    double out = 0.0;
    int err_sh = 18;
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(mx, bx, n);
        mpf_log_core(my, mx);
        mp::mpf_from_const(scale, mpf_const::kInvLn10, n);
        mp::mpf_mul(my, my, scale);
        if (n == 16) return mp::mpf_to_double_rne(my);
        if (mp::mpf_try_round_rne(my, 1ULL << err_sh, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double log1p_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t abs_x = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (abs_x > kInf) return mp::bits_to_f64(kQNaN);
    if (abs_x == 0ULL) return x;
    if ((bx >> 63) != 0ULL) {
        if (abs_x == 0x3FF0000000000000ULL) return mp::bits_to_f64(0xFFF0000000000000ULL);
        if (abs_x > 0x3FF0000000000000ULL) return mp::bits_to_f64(kQNaN);
    } else if (abs_x == kInf) {
        return x;
    }

    mp::mpf_val mx{};
    mp::mpf_val my{};
    double out = 0.0;
    int err_sh = 18;
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(mx, bx, n);
        mpf_log1p_core(my, mx);
        if (n == 16) return mp::mpf_to_double_rne(my);
        if (mp::mpf_try_round_rne(my, 1ULL << err_sh, out)) return out;
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE bool
u64_exact_isqrt(uint64_t v, uint64_t& root) noexcept {
    uint64_t rem = v;
    uint64_t res = 0ULL;
    uint64_t bit = 1ULL << 62;
    FP64_EMU_NOUNROLL
    while (bit > rem) bit >>= 2;
    FP64_EMU_NOUNROLL
    while (bit != 0ULL) {
        if (rem >= res + bit) {
            rem -= res + bit;
            res = (res >> 1) + bit;
        } else {
            res >>= 1;
        }
        bit >>= 2;
    }
    root = res;
    return (rem == 0ULL);
}

FP64_EMU_HOST_DEVICE void
classify_double_int(uint64_t abs_by, bool& is_int, bool& is_odd_int) noexcept {
    auto biased = static_cast<uint32_t>(abs_by >> 52);
    int32_t e = static_cast<int32_t>(biased) - 1023;
    if (e < 0) {
        is_int = false;
        is_odd_int = false;
        return;
    }
    if (e >= 53) {
        is_int = true;
        is_odd_int = false;
        return;
    }
    uint64_t sig = (1ULL << 52) | (abs_by & 0x000FFFFFFFFFFFFFULL);
    int frac_bits = 52 - e;
    uint64_t frac_mask = (frac_bits == 0) ? 0ULL : ((1ULL << frac_bits) - 1ULL);
    if ((sig & frac_mask) != 0ULL) {
        is_int = false;
        is_odd_int = false;
        return;
    }
    is_int = true;
    is_odd_int = (((sig >> frac_bits) & 1ULL) != 0ULL);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double
pow_exact_pow2(int32_t sx, uint64_t by, uint64_t res_sign) noexcept {
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    mp::mpf_val a_mp{};
    mp::mpf_val b_mp{};
    mp::mpf_from_i64(a_mp, sx, 2);
    mp::mpf_from_bits(b_mp, by, 2);
    mp::mpf_mul(b_mp, a_mp, b_mp);
    if (b_mp.exp >= 12) {
        return mp::bits_to_f64(res_sign | (b_mp.neg ? 0ULL : kInf));
    }
    int64_t k = mp::mpf_to_nearest_i64(b_mp);
    mp::mpf_from_i64(a_mp, k, 2);
    mp::mpf_sub(a_mp, b_mp, a_mp);
    if (a_mp.zero) {
        mp::mpf_set_one(b_mp, 2, false);
        mp::mpf_ldexp_inplace(b_mp, static_cast<int32_t>(k));
        return mp::bits_to_f64(res_sign | mp::mpf_to_double_bits_rne(b_mp));
    }
    double out = 0.0;
    int err_sh = 18;
    FP64_EMU_NOUNROLL
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_i64(a_mp, sx, n);
        mp::mpf_from_bits(b_mp, by, n);
        mp::mpf_mul(a_mp, a_mp, b_mp);
        mpf_exp2_core(b_mp, a_mp);
        if (n == 16) return mp::bits_to_f64(res_sign | mp::mpf_to_double_bits_rne(b_mp));
        if (mp::mpf_try_round_rne(b_mp, 1ULL << err_sh, out)) {
            return mp::bits_to_f64(res_sign | mp::f64_to_bits(out));
        }
    }
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE bool pow_exact_dyadic(
    uint64_t mx_odd,
    int32_t sx,
    uint64_t ay,
    uint64_t res_sign,
    double& out
) noexcept {
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    uint64_t my = 0ULL;
    int32_t ey = 0;
    unpack_pos_double(ay, my, ey);
    int tz_y = mp::ctz64(my);
    uint64_t my_odd = my >> tz_y;
    int32_t sy = (ey - 52) + tz_y;

    uint64_t base_odd = mx_odd;
    int32_t base_s = sx;
    uint64_t exp_int = 0ULL;
    bool check_exact_pow = false;

    if (sy >= 0 && ey <= 5) {
        uint64_t y_u = my_odd << sy;
        if (y_u <= 34ULL) {
            exp_int = y_u;
            check_exact_pow = true;
        }
    } else if (sy < 0 && sy >= -5 && my_odd <= 34ULL) {
        int r = -sy;
        int32_t div = 1 << r;
        if ((sx & (div - 1)) == 0) {
            uint64_t cur = mx_odd;
            bool ok = true;
            FP64_EMU_NOUNROLL
            for (int step = 0; step < r; ++step) {
                uint64_t rt = 0ULL;
                if (!u64_exact_isqrt(cur, rt)) {
                    ok = false;
                    break;
                }
                cur = rt;
            }
            if (ok) {
                base_odd = cur;
                base_s = sx >> r;
                exp_int = my_odd;
                check_exact_pow = true;
            }
        }
    }

    if (!check_exact_pow) return false;
    uint64_t bits_base = 64u - static_cast<uint64_t>(detail::ptx::clz64(base_odd));
    if (bits_base * exp_int > 1020ULL) return false;

    mp::mpf_val a_mp{};
    mp::mpf_val b_mp{};
    mp::mpf_set_one(a_mp, 16, false);
    mp::mpf_from_u64(b_mp, base_odd, 16);
    uint64_t e_rem = exp_int;
    FP64_EMU_NOUNROLL
    while (e_rem > 0ULL) {
        if ((e_rem & 1ULL) != 0ULL) mp::mpf_mul(a_mp, a_mp, b_mp);
        e_rem >>= 1;
        if (e_rem > 0ULL) mp::mpf_mul(b_mp, b_mp, b_mp);
    }
    int64_t total_shift = static_cast<int64_t>(base_s) * static_cast<int64_t>(exp_int);
    if (total_shift > 10000LL) {
        out = mp::bits_to_f64(res_sign | kInf);
        return true;
    }
    if (total_shift < -10000LL) {
        out = mp::bits_to_f64(res_sign);
        return true;
    }
    mp::mpf_ldexp_inplace(a_mp, static_cast<int32_t>(total_shift));
    out = mp::bits_to_f64(res_sign | mp::mpf_to_double_bits_rne(a_mp));
    return true;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double
pow_exact_general(uint64_t ax, uint64_t by, uint64_t res_sign) noexcept {
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    mp::mpf_val a_mp{};
    mp::mpf_val b_mp{};
    // Coarse overflow / underflow guard using n = 2: y * log2(|x|).
    {
        mp::mpf_from_bits(a_mp, ax, 2);
        mpf_log_core(a_mp, a_mp);
        mp::mpf_from_const(b_mp, mpf_const::kInvLn2, 2);
        mp::mpf_mul(a_mp, a_mp, b_mp);
        mp::mpf_from_bits(b_mp, by, 2);
        mp::mpf_mul(a_mp, b_mp, a_mp);
        if (!a_mp.zero && a_mp.exp >= 11) {
            return mp::bits_to_f64(res_sign | (a_mp.neg ? 0ULL : kInf));
        }
    }

    double out = 0.0;
    int err_sh = 26;
    FP64_EMU_NOUNROLL
    for (int n = 2; n <= 16; n <<= 1, err_sh += 4) {
        mp::mpf_from_bits(a_mp, ax, n);
        mpf_log_core(a_mp, a_mp);
        mp::mpf_from_bits(b_mp, by, n);
        mp::mpf_mul(a_mp, b_mp, a_mp);
        mpf_exp_core(b_mp, a_mp);
        if (n == 16) return mp::bits_to_f64(res_sign | mp::mpf_to_double_bits_rne(b_mp));
        if (mp::mpf_try_round_rne(b_mp, 1ULL << err_sh, out)) {
            return mp::bits_to_f64(res_sign | mp::f64_to_bits(out));
        }
    }
    return out;
}

// Exact IEEE-754 binary64 RNE pow(x, y) (0 FP64 SASS, C99 Annex F specials + exact dyadic
// midpoint resolution + Ziv up to 1024 bits covering all known binary64 TMD worst cases).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double pow_exact_rne(double x, double y) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t by = mp::f64_to_bits(y);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    uint64_t ay = by & 0x7FFFFFFFFFFFFFFFULL;
    bool nx = (bx >> 63) != 0ULL;
    bool ny = (by >> 63) != 0ULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    constexpr uint64_t kOne = 0x3FF0000000000000ULL;

    if (ay == 0ULL) return 1.0;
    if (bx == kOne) return 1.0;
    if (ax > kInf || ay > kInf) return mp::bits_to_f64(kQNaN);

    bool y_is_int = false;
    bool y_is_odd = false;
    if (ay < kInf) classify_double_int(ay, y_is_int, y_is_odd);

    if (ax == 0ULL) {
        uint64_t sign_bit = (nx && y_is_odd) ? (1ULL << 63) : 0ULL;
        return ny ? mp::bits_to_f64(sign_bit | kInf) : mp::bits_to_f64(sign_bit);
    }
    if (ay == kInf) {
        if (ax == kOne) return 1.0;
        bool gt1 = (ax > kOne);
        return (gt1 != ny) ? mp::bits_to_f64(kInf) : 0.0;
    }
    if (ax == kInf) {
        uint64_t sign_bit = (nx && y_is_odd) ? (1ULL << 63) : 0ULL;
        return ny ? mp::bits_to_f64(sign_bit) : mp::bits_to_f64(sign_bit | kInf);
    }
    if (nx && !y_is_int) return mp::bits_to_f64(kQNaN);
    bool neg_res = nx && y_is_odd;
    uint64_t res_sign = neg_res ? (1ULL << 63) : 0ULL;

    if (ax == kOne) return mp::bits_to_f64(res_sign | kOne);
    if (by == kOne) return x;
    if (by == (kOne | (1ULL << 63))) return mp::bits_to_f64(mp::f64_div_bits(kOne, bx));
    if (ay == 0x3FE0000000000000ULL && !ny) {
        return mp::bits_to_f64(mp::f64_sqrt_bits(ax));
    }

    uint64_t mx = 0ULL;
    int32_t ex = 0;
    unpack_pos_double(ax, mx, ex);
    int tz_x = mp::ctz64(mx);
    uint64_t mx_odd = mx >> tz_x;
    int32_t sx = (ex - 52) + tz_x;

    if (mx_odd == 1ULL) return pow_exact_pow2(sx, by, res_sign);
    double out = 0.0;
    if (!ny && pow_exact_dyadic(mx_odd, sx, ay, res_sign, out)) return out;
    return pow_exact_general(ax, by, res_sign);
}

}  // namespace fp64_emu::detail::math::cr

#endif  // FP64_EMU_DETAIL_MATH_CR_MPF_EXP_LOG_CUH
