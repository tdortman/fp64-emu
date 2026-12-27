#ifndef FP64_EMU_DETAIL_MATH_CR_EXACT_ALGEBRAIC_CUH
#define FP64_EMU_DETAIL_MATH_CR_EXACT_ALGEBRAIC_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/math/mpf.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>

#include <cstdint>

// Exact algebraic IEEE-754 binary64 RNE routines (zero FP64 SASS, identical host & device):
//   - hypot_exact_rne: exact 256-bit integer a^2 + b^2 + exact midpoint square comparison
//   - cbrt_exact_rne : exact 192-bit integer (2y + 1)^3 vs 8X comparison
//   - tgamma_exact_int: exact 1024-bit integer (n - 1)! for 1 <= n <= 171

namespace fp64_emu::detail::math::cr {

// Exact 4-limb (256-bit) unsigned integer helpers.
struct u256 {
    uint64_t w[4];
};

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE u256 u256_add(u256 a, u256 b) noexcept {
    u256 r{};
    uint64_t c = 0ULL;
    for (int i = 0; i < 4; ++i) {
        uint64_t s1 = a.w[i] + b.w[i];
        uint64_t c1 = (s1 < a.w[i]) ? 1ULL : 0ULL;
        uint64_t s2 = s1 + c;
        uint64_t c2 = (s2 < s1) ? 1ULL : 0ULL;
        r.w[i] = s2;
        c = c1 + c2;
    }
    return r;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int u256_cmp(u256 a, u256 b) noexcept {
    for (int i = 3; i >= 0; --i) {
        if (a.w[i] != b.w[i]) return (a.w[i] < b.w[i]) ? -1 : 1;
    }
    return 0;
}

// Square a 128-bit unsigned integer (hi, lo) -> exact 256-bit u256.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE u256 u128_sqr(uint64_t lo, uint64_t hi) noexcept {
    uint64_t p00_lo, p00_hi, p11_lo, p11_hi, p01_lo, p01_hi;
    mp::mul64_wide(lo, lo, p00_lo, p00_hi);
    mp::mul64_wide(hi, hi, p11_lo, p11_hi);
    mp::mul64_wide(lo, hi, p01_lo, p01_hi);

    // 2 * p01 placed at limbs [1..3]
    uint64_t m1 = p01_lo << 1;
    uint64_t m2 = (p01_hi << 1) | (p01_lo >> 63);
    uint64_t m3 = p01_hi >> 63;

    u256 base = {{p00_lo, p00_hi, p11_lo, p11_hi}};
    u256 cross = {{0ULL, m1, m2, m3}};
    return u256_add(base, cross);
}

// Exact 192-bit cube of a <=64-bit unsigned integer x -> u256.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE u256 u64_cube(uint64_t x) noexcept {
    uint64_t s_lo, s_hi;
    mp::mul64_wide(x, x, s_lo, s_hi);
    uint64_t a_lo, a_hi, b_lo, b_hi;
    mp::mul64_wide(s_lo, x, a_lo, a_hi);
    mp::mul64_wide(s_hi, x, b_lo, b_hi);
    uint64_t w1 = a_hi + b_lo;
    uint64_t c1 = (w1 < a_hi) ? 1ULL : 0ULL;
    uint64_t w2 = b_hi + c1;
    return {{a_lo, w1, w2, 0ULL}};
}

// Shift a 64-bit value left by s in [0, 127] into (lo, hi).
FP64_EMU_HOST_DEVICE void shl_u64_to_u128(uint64_t v, int s, uint64_t& lo, uint64_t& hi) noexcept {
    if (s == 0) {
        lo = v;
        hi = 0ULL;
    } else if (s < 64) {
        lo = v << s;
        hi = v >> (64 - s);
    } else {
        lo = 0ULL;
        hi = v << (s - 64);
    }
}

// Unpack a finite positive IEEE-754 double into normalized 53-bit integer m in [2^52, 2^53) and
// unbiased exponent e such that x = m * 2^(e - 52).
FP64_EMU_HOST_DEVICE void unpack_pos_double(uint64_t abs_bits, uint64_t& m, int32_t& e) noexcept {
    uint32_t biased = static_cast<uint32_t>(abs_bits >> 52);
    uint64_t frac = abs_bits & 0x000FFFFFFFFFFFFFULL;
    if (biased == 0u) {
        int lz = detail::ptx::clz64(frac);
        m = frac << (lz - 11);
        e = -1011 - lz;
    } else {
        m = (1ULL << 52) | frac;
        e = static_cast<int32_t>(biased) - 1023;
    }
}

// Exact IEEE-754 binary64 RNE hypot(x, y) (0 FP64 SASS, handles all specials/subnormals/ties).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double
hypot_exact_rne(double x, double y) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x) & 0x7FFFFFFFFFFFFFFFULL;
    uint64_t by = mp::f64_to_bits(y) & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;

    // C99 Annex F: hypot(+-Inf, NaN) == +Inf.
    if (bx == kInf || by == kInf) return mp::bits_to_f64(kInf);
    if (bx > kInf || by > kInf) return mp::bits_to_f64(kQNaN);
    if (bx < by) {
        uint64_t t = bx;
        bx = by;
        by = t;
    }
    if (by == 0ULL) return mp::bits_to_f64(bx);

    uint64_t ma = 0ULL;
    uint64_t mb = 0ULL;
    int32_t ea = 0;
    int32_t eb = 0;
    unpack_pos_double(bx, ma, ea);
    unpack_pos_double(by, mb, eb);

    int32_t diff = ea - eb;
    if (diff >= 55) {
        // b^2 < 2^(2*ea - 108) << a * ulp(a), so sqrt(a^2 + b^2) strictly rounds to a.
        return mp::bits_to_f64(bx);
    }

    // Represent A = ma * 2^54 and B = mb * 2^(54 - diff) as exact 107-bit integers.
    // Common scale: value = integer * 2^(ea - 106), so S = A^2 + B^2 is exact in 215 bits
    // with true value S * 2^(2*ea - 212).
    uint64_t a_lo, a_hi, b_lo, b_hi;
    shl_u64_to_u128(ma, 54, a_lo, a_hi);
    shl_u64_to_u128(mb, 54 - diff, b_lo, b_hi);
    u256 s = u256_add(u128_sqr(a_lo, a_hi), u128_sqr(b_lo, b_hi));

    // Convert exact S into mpf_val (n = 4, 256 bits: zero precision loss).
    mp::mpf_val ms{};
    mp::mpf_set_zero(ms, 4, false);
    ms.zero = false;
    int top = 3;
    while (top > 0 && s.w[top] == 0ULL) --top;
    int lz = detail::ptx::clz64(s.w[top]);
    for (int i = 3; i >= 0; --i) {
        int src = top - (3 - i);
        uint64_t hi_p = (src >= 0) ? (s.w[src] << lz) : 0ULL;
        uint64_t lo_p = (lz > 0 && src - 1 >= 0) ? (s.w[src - 1] >> (64 - lz)) : 0ULL;
        ms.w[i] = hi_p | lo_p;
    }
    int32_t bit_len = top * 64 + (64 - lz);  // S in [2^(bit_len-1), 2^bit_len)
    ms.exp = (2 * ea - 212) + (bit_len - 1);

    mp::mpf_val r{};
    mp::mpf_sqrt(r, ms);
    double out = 0.0;
    if (FP64_EMU_LIKELY(mp::mpf_try_round_rne(r, 64ULL, out))) {
        return out;
    }

    // Exact midpoint tie resolution (e.g. Pythagorean triples or exact binary64 midpoints):
    // True result lies in [2^ea, 2^(ea + 1)) (at most 1 exponent step above a).
    // Note: if ea == 1023 and r >= 2^1024 - 0.5*ulp = (2^54 - 1)*2^970, check overflow midpoint.
    uint64_t cand_bits = mp::mpf_to_double_bits_rne(r);
    if (cand_bits == kInf) {
        // Overflow threshold is (2^54 - 1) * 2^970; scale to 2^(ea - 106) -> ea == 1023 -> M =
        // (2^54 - 1) * 2^53.
        uint64_t m_lo, m_hi;
        shl_u64_to_u128((1ULL << 54) - 1ULL, 53, m_lo, m_hi);
        u256 m2 = u128_sqr(m_lo, m_hi);
        int cmp = u256_cmp(s, m2);
        // Tie at overflow threshold rounds to even (Inf has LSB 0 in biased exp 0x7FF, IEEE rule:
        // >= threshold -> Inf).
        return mp::bits_to_f64(cmp >= 0 ? kInf : 0x7FEFFFFFFFFFFFFFULL);
    }

    // Candidate normal/subnormal double: determine exact floor `f` and midpoint `f + 0.5*ulp`.
    // Compare r's candidate against exact S by stepping to the bracket [lo_bits, lo_bits + 1].
    uint64_t lo_bits = cand_bits;
    uint64_t hi_bits = cand_bits;
    {
        mp::mpf_val mc{};
        mp::mpf_from_bits(mc, cand_bits, 4);
        if (mp::mpf_cmp(r, mc) >= 0) {
            hi_bits = cand_bits + 1ULL;
        } else {
            lo_bits = (cand_bits > 0ULL) ? (cand_bits - 1ULL) : 0ULL;
        }
    }

    // Midpoint M between lo_bits and hi_bits:
    // Both are positive finite (or hi_bits == kInf handled above).
    uint64_t ml = 0ULL;
    int32_t el = 0;
    if (lo_bits == 0ULL) {
        // Midpoint is 0.5 * 2^-1074 = 2^-1075 (impossible since hypot >= a >= 2^-1074).
        return mp::bits_to_f64(hi_bits);
    }
    unpack_pos_double(lo_bits, ml, el);
    // Midpoint value = (2 * ml + 1) * 2^(el - 53) when lo_bits is normal,
    // or (2 * frac_lo + 1) * 2^-1075 when lo_bits is subnormal.
    uint64_t mid_int = 0ULL;
    int32_t mid_shift = 0;
    if ((lo_bits >> 52) == 0ULL) {
        // Subnormal: lo_bits = frac_lo * 2^-1074, midpoint = (2*lo_bits + 1) * 2^-1075.
        mid_int = (lo_bits << 1) | 1ULL;
        mid_shift = -1075 - (ea - 106);
    } else {
        // Normal: lo_bits = ml * 2^(el - 52), midpoint = (2*ml + 1) * 2^(el - 53).
        mid_int = (ml << 1) | 1ULL;
        mid_shift = (el - 53) - (ea - 106);
    }

    // Shift mid_int left by mid_shift (guaranteed >= 0 since el >= ea and mid_shift >= 53).
    uint64_t m_lo, m_hi;
    shl_u64_to_u128(mid_int, mid_shift, m_lo, m_hi);
    u256 m2 = u128_sqr(m_lo, m_hi);
    int cmp = u256_cmp(s, m2);
    if (cmp > 0) return mp::bits_to_f64(hi_bits);
    if (cmp < 0) return mp::bits_to_f64(lo_bits);
    // Exact midpoint tie: round to even LSB!
    return mp::bits_to_f64(((lo_bits & 1ULL) == 0ULL) ? lo_bits : hi_bits);
}

// Exact IEEE-754 binary64 RNE cbrt(x) (0 FP64 SASS, exact 192-bit (2y + 1)^3 vs 8X).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double cbrt_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bits = mp::f64_to_bits(x);
    uint64_t sign_bit = bits & (1ULL << 63);
    uint64_t abs_bits = bits & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;

    if (abs_bits > kInf) return mp::bits_to_f64(kQNaN);
    if (abs_bits == 0ULL || abs_bits == kInf) return x;

    uint64_t m = 0ULL;
    int32_t e = 0;
    unpack_pos_double(abs_bits, m, e);

    // Euclidean division e = 3*q + r with r in {0, 1, 2}.
    int32_t q = e / 3;
    int32_t r = e - 3 * q;
    if (r < 0) {
        r += 3;
        --q;
    }

    // |x| = X * 2^(3*(q - 52)), where X = m * 2^(r + 104) in [2^156, 2^159).
    // Seed Y using mpf_val (n=2) Newton-Raphson on f(y) = y^3 - (m * 2^(r - 52)).
    mp::mpf_val target{};
    mp::mpf_from_u64(target, m, 2);
    target.exp += r - 52;  // in [1, 8)
    mp::mpf_val y{};
    mp::mpf_from_u64(y, 3ULL, 2);
    y.exp -= 1;  // 1.5
    mp::mpf_val y2{};
    mp::mpf_val tmp{};
    mp::mpf_val two_y{};
    for (int it = 0; it < 7; ++it) {
        mp::mpf_mul(y2, y, y);
        mp::mpf_div(tmp, target, y2);
        mp::mpf_copy(two_y, y);
        mp::mpf_ldexp_inplace(two_y, 1);
        mp::mpf_add(tmp, two_y, tmp);
        mp::mpf_div_u32(y, tmp, 3u);
    }

    // Extract 53-bit integer candidate yi in [2^52, 2^53 - 1].
    uint64_t yi = y.w[1] >> 11;
    if (y.exp < 0) yi = 1ULL << 52;
    if (y.exp > 0) yi = (1ULL << 53) - 1ULL;
    if (yi < (1ULL << 52)) yi = 1ULL << 52;

    // Exact 8 * X = m * 2^(r + 107) as u256:
    // Shift m left by (r + 107) in [107, 109].
    int sh = r + 107;  // 107, 108, or 109 -> bits sit in words 1 and 2!
    u256 eight_x = {{0ULL, m << (sh - 64), m >> (128 - sh), 0ULL}};

    // Adjust yi so that yi^3 <= X < (yi + 1)^3 (i.e. (2*yi)^3 <= 8*X < (2*yi + 2)^3).
    // Since y is accurate to ~120 bits, yi is at most 1 away from floor(cbrt(X)).
    while (yi > (1ULL << 52)) {
        u256 c_lo = u64_cube(yi << 1);
        if (u256_cmp(c_lo, eight_x) <= 0) break;
        --yi;
    }
    while (yi < (1ULL << 53) - 1ULL) {
        u256 c_hi = u64_cube((yi + 1ULL) << 1);
        if (u256_cmp(c_hi, eight_x) > 0) break;
        ++yi;
    }

    // Exact midpoint test: compare (2*yi + 1)^3 vs 8 * X.
    // (2*yi + 1)^3 is odd while 8 * X is even, so an exact tie cannot occur.
    u256 c_mid = u64_cube((yi << 1) | 1ULL);
    if (u256_cmp(eight_x, c_mid) > 0) {
        ++yi;
    }

    int32_t out_exp = q;
    if (yi == (1ULL << 53)) {
        yi >>= 1;
        ++out_exp;
    }
    uint64_t out_bits =
        sign_bit | (static_cast<uint64_t>(out_exp + 1023) << 52) | (yi & 0x000FFFFFFFFFFFFFULL);
    return mp::bits_to_f64(out_bits);
}

// Exact IEEE-754 binary64 RNE tgamma(n) = (n - 1)! for integer 1 <= n <= 171.
// 170! has 1019 bits < 1024 bits, so n = 16 computes (n - 1)! with 0 truncation error.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double tgamma_exact_int(int n) noexcept {
    if (n <= 1) return 1.0;
    if (n > 171) return mp::bits_to_f64(0x7FF0000000000000ULL);
    mp::mpf_val acc{};
    mp::mpf_set_one(acc, 16, false);
    for (int k = 2; k < n; ++k) {
        mp::mpf_mul_u64(acc, acc, static_cast<uint64_t>(k));
    }
    return mp::mpf_to_double_rne(acc);
}

}  // namespace fp64_emu::detail::math::cr

#endif  // FP64_EMU_DETAIL_MATH_CR_EXACT_ALGEBRAIC_CUH
