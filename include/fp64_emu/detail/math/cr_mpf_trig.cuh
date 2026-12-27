#ifndef FP64_EMU_DETAIL_MATH_CR_MPF_TRIG_CUH
#define FP64_EMU_DETAIL_MATH_CR_MPF_TRIG_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/math/cr_exact_algebraic.cuh>
#include <fp64_emu/detail/math/mpf.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>

#include <cstdint>

// Certified Ziv-escalating correctly-rounded IEEE-754 RNE routines (0 FP64 SASS, identical host &
// device) for the trigonometric and inverse-trigonometric family:
//   sin, cos, sincos, tan, sinpi, cospi, sincospi, atan, atan2, asin, acos.
// Last-level precision rationale (Table Maker's Dilemma):
//   - Univariate sin/cos/tan/sinpi/cospi/atan/asin/acos: worst-case binary64 TMD is <= 160 bits
//     (Lefevre & Muller); 8 limbs (512 bits) gives > 300 bits headroom after 1792-bit Payne-Hanek
//     reduction.
//   - Bivariate atan2(y, x): extreme ratios |y|/|x| <= 2^-61 (x > 0) are resolved via an exact
//     128-bit integer midpoint test before entering Ziv; remaining inputs have worst-case TMD
//     <= 160 bits, covered with > 300 bits headroom by 8 limbs (512 bits).

namespace fp64_emu::detail::math::cr {

// Exact Payne-Hanek range reduction for any finite positive double |x| <= DBL_MAX:
//   |x| = q * (pi / 2) + r,  q in {0, 1, 2, 3} (mod 4),  |r| <= pi / 4.
// Uses 1792-bit kTwoOverPiBig[28] so post-reduction r retains full 64*n bits (n <= 8) even at
// |x| = 2^1023 with >60 bits of cancellation against a multiple of pi/2.
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_trig_reduce(uint64_t abs_x_bits, int n, uint32_t& q, mp::mpf_val& r) noexcept {
    constexpr int kMaxK = 8 + 4;
    uint64_t m = 0ULL;
    int32_t e = 0;
    unpack_pos_double(abs_x_bits, m, e);  // |x| = m * 2^(e - 52), m in [2^52, 2^53)

    if (e < -1) {
        // |x| < 0.5 < pi/4: no range reduction needed.
        q = 0u;
        mp::mpf_from_bits(r, abs_x_bits, n);
        return;
    }

    // We need bits of (|x| * 2/pi) from weight 2^1 down to 2^-(64*n + 128).
    // Word j of kTwoOverPiBig holds bits 2^(-(64*j + 1)) .. 2^(-(64*j + 64)).
    // Multiplying by m * 2^(e - 52) shifts weight up by (e - 52) + 53 = e + 1.
    // Start word w0 so highest bit of m * word[w0] has weight >= 2^2:
    //   -(64*w0 + 1) + (e - 52) >= 2  =>  64*w0 <= e - 55.
    int w0 = (e >= 55) ? ((e - 55) >> 6) : 0;
    const int k = n + 4;  // Extra 256 bits handle up to 64+ bits of cancellation + rounding.

    // Multiply m (53-bit) by k big-endian words kTwoOverPiBig[w0 .. w0 + k - 1]
    // into little-endian product p[0 .. k], where p[0] has LSB weight 2^(e - 52 - 64*(w0 + k)).
    uint64_t p[kMaxK + 1];
    uint64_t carry = 0ULL;
    FP64_EMU_NOUNROLL
    for (int i = 0; i < k; ++i) {
        int idx = w0 + (k - 1 - i);
        uint64_t word = (idx < 28) ? mpf_const::two_over_pi_word(idx) : 0ULL;
        uint64_t lo = 0ULL;
        uint64_t hi = 0ULL;
        mp::mul64_wide(m, word, lo, hi);
        uint64_t s = lo + carry;
        uint64_t c = (s < lo) ? 1ULL : 0ULL;
        p[i] = s;
        carry = hi + c;
    }
    p[k] = carry;

    // Bit position of 2^0 (the binary point) from LSB of p[0]:
    //   bp = 64*(w0 + k) - (e - 52).
    int bp = 64 * (w0 + k) - (e - 52);
    int bp_word = bp >> 6;
    int bp_bit = bp & 63;

    // Extract low 2 integer bits q_raw = floor(p / 2^bp) & 3.
    uint64_t int_part = 0ULL;
    if (bp_word <= k) {
        int_part = p[bp_word] >> bp_bit;
        if (bp_bit > 62 && bp_word + 1 <= k) {
            int_part |= (p[bp_word + 1] << (64 - bp_bit));
        }
    }
    uint32_t q_raw = static_cast<uint32_t>(int_part) & 3u;

    // Extract fractional bits below bit `bp` into frac[0..k] (aligned so bit 63 of frac[k] is
    // 2^-1).
    uint64_t frac[kMaxK + 1]{};
    // Bit k_bit (0 <= k_bit < bp) of p moves to position (64*(k+1) - bp) + k_bit, i.e., shift left
    // by sh = 64*(k+1) - bp. Equivalently, word j of frac (from top: j = k down to 0) reads bits
    // [bp - 64*(k+1-j) .. bp - 64*(k-j) - 1] of p.
    FP64_EMU_NOUNROLL
    for (int j = k; j >= 0; --j) {
        int top_bit = bp - 64 * (k - j);  // exclusive upper bit index in p
        if (top_bit <= 0) {
            frac[j] = 0ULL;
            continue;
        }
        int hi_w = (top_bit - 1) >> 6;
        int hi_b = (top_bit - 1) & 63;  // position of MSB in p[hi_w] (0..63)
        uint64_t val = 0ULL;
        int lsh = 63 - hi_b;
        if (hi_w >= 0 && hi_w <= k) val |= (p[hi_w] << lsh);
        if (lsh > 0 && hi_w - 1 >= 0 && hi_w - 1 <= k) val |= (p[hi_w - 1] >> (64 - lsh));
        frac[j] = val;
    }

    // Center fractional part to [-0.5, 0.5): if frac >= 0.5 (MSB of frac[k] == 1), negate: f = -(1
    // - frac).
    bool f_neg = (frac[k] >> 63) != 0ULL;
    if (f_neg) {
        q_raw = (q_raw + 1u) & 3u;
        // Two's complement of frac[0..k] computes 1.0 - frac in [0, 0.5].
        uint64_t borrow = 0ULL;
        FP64_EMU_NOUNROLL
        for (int i = 0; i <= k; ++i) {
            uint64_t v = frac[i];
            uint64_t d = 0ULL - v - borrow;
            borrow = (v != 0ULL || borrow != 0ULL) ? 1ULL : 0ULL;
            frac[i] = d;
        }
    }
    q = q_raw;

    // Normalize frac[0..k] into r (MSB of frac[k] has weight 2^-1).
    int top = k;
    while (top >= 0 && frac[top] == 0ULL) --top;
    if (top < 0) {
        mp::mpf_set_zero(r, n, f_neg);
        return;
    }
    int lz = detail::ptx::clz64(frac[top]);
    int32_t shift = (k - top) * 64 + lz;
    mp::mpf_set_zero(r, n, f_neg);
    r.zero = false;
    r.exp = -1 - shift;
    FP64_EMU_NOUNROLL
    for (int i = n - 1; i >= 0; --i) {
        int src = top - (n - 1 - i);
        uint64_t hi_p = (src >= 0) ? (frac[src] << lz) : 0ULL;
        uint64_t lo_p = (lz > 0 && src - 1 >= 0) ? (frac[src - 1] >> (64 - lz)) : 0ULL;
        r.w[i] = hi_p | lo_p;
    }

    mp::mpf_val pio2{};
    mp::mpf_from_const(pio2, mpf_const::kPiOver2, n);
    mp::mpf_mul(r, r, pio2);
}

// Simultaneous sin(r) and cos(r) for |r| <= pi/4 via halving + Taylor + cancellation-free doubling:
//   sin(2u) = 2 * sin(u) * (1 - cm1(u)),   cm1(2u) = 1 - cos(2u) = 2 * sin(u)^2.
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_sin_cos_reduced(const mp::mpf_val& r, mp::mpf_val& s_out, mp::mpf_val& c_out) noexcept {
    const int n = r.n;
    if (r.zero) {
        mp::mpf_copy(s_out, r);
        mp::mpf_set_one(c_out, n, false);
        return;
    }

    int s = 0;
    if (r.exp >= -6) {
        s = r.exp + 7;
        if (s > 10) s = 10;
    }
    const int32_t t_exp = r.exp - s;

    mp::mpf_val t2{};
    mp::mpf_copy(t2, r);
    mp::mpf_ldexp_inplace(t2, -s);  // t

    mp::mpf_copy(s_out, t2);
    mp::mpf_val term{};
    mp::mpf_copy(term, t2);
    mp::mpf_mul(t2, t2, t2);  // t^2

    // sin(t) = t - t^3/3! + t^5/5! - ...
    const int32_t stop_s = t_exp - 64 * n - 8;
    for (uint32_t k = 1u; k < 150u; ++k) {
        mp::mpf_mul(term, term, t2);
        mp::mpf_div_u32(term, term, (2u * k) * (2u * k + 1u));
        mp::mpf_neg_inplace(term);
        mp::mpf_add(s_out, s_out, term);
        if (term.zero || term.exp < stop_s) break;
    }

    // cm1(t) = 1 - cos(t) = t^2/2! - t^4/4! + t^6/6! - ...
    mp::mpf_copy(c_out, t2);
    mp::mpf_ldexp_inplace(c_out, -1);  // cm1
    mp::mpf_copy(term, c_out);         // cterm
    const int32_t stop_c = c_out.exp - 64 * n - 8;
    for (uint32_t k = 2u; k < 150u; ++k) {
        mp::mpf_mul(term, term, t2);
        mp::mpf_div_u32(term, term, (2u * k - 1u) * (2u * k));
        mp::mpf_neg_inplace(term);
        mp::mpf_add(c_out, c_out, term);
        if (term.zero || term.exp < stop_c) break;
    }

    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    for (int i = 0; i < s; ++i) {
        mp::mpf_sub(term, one, c_out);
        mp::mpf_mul(c_out, s_out, s_out);
        mp::mpf_ldexp_inplace(c_out, 1);
        mp::mpf_mul(s_out, s_out, term);
        mp::mpf_ldexp_inplace(s_out, 1);
    }

    mp::mpf_sub(c_out, one, c_out);
}

FP64_EMU_HOST_DEVICE void mpf_eval_trig(
    uint64_t bx,
    int n,
    bool want_sin,
    bool want_cos,
    mp::mpf_val& s_res,
    mp::mpf_val& c_res
) noexcept {
    bool neg_x = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    uint32_t q = 0u;
    mp::mpf_val r{};
    mpf_trig_reduce(ax, n, q, r);
    mpf_sin_cos_reduced(r, s_res, c_res);

    if ((q & 1u) != 0u) {
        mp::mpf_copy(r, s_res);
        mp::mpf_copy(s_res, c_res);
        mp::mpf_copy(c_res, r);
    }
    if (want_sin) {
        if ((q & 2u) != 0u) mp::mpf_neg_inplace(s_res);
        if (neg_x) mp::mpf_neg_inplace(s_res);
    }
    if (want_cos) {
        if (q == 1u || q == 2u) mp::mpf_neg_inplace(c_res);
    }
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_sin_eval(mp::mpf_val& dst, uint64_t bx, int n) noexcept {
    mp::mpf_val c{};
    mpf_eval_trig(bx, n, true, false, dst, c);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_cos_eval(mp::mpf_val& dst, uint64_t bx, int n) noexcept {
    mp::mpf_val s{};
    mpf_eval_trig(bx, n, false, true, s, dst);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_tan_eval(mp::mpf_val& dst, uint64_t bx, int n) noexcept {
    mp::mpf_val c{};
    mpf_eval_trig(bx, n, true, true, dst, c);
    mp::mpf_div(dst, dst, c);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double sin_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax >= kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return x;  // preserves -0.0

    mp::mpf_val r{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_sin_eval(r, bx, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double cos_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax >= kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return 1.0;

    mp::mpf_val r{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_cos_eval(r, bx, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double tan_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax >= kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return x;  // preserves -0.0

    mp::mpf_val r{};
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_tan_eval(r, bx, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 22) : (1ULL << 26);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

// Exact binary64 reduction for sinpi/cospi: |x| = 0.5 * q_int + u with u in [-0.25, 0.25].
// Returns exact q in {0, 1, 2, 3} and exact u as mpf_val (zero precision loss).
FP64_EMU_HOST_DEVICE void mpf_sinpi_reduce(
    uint64_t ax_bits,
    int n,
    uint32_t& q,
    mp::mpf_val& u,
    bool& is_exact_half_int
) noexcept {
    uint64_t m = 0ULL;
    int32_t e = 0;
    unpack_pos_double(ax_bits, m, e);  // |x| = m * 2^(e - 52)
    if (e >= 53) {
        // Even integer: |x| is a multiple of 2.
        q = 0u;
        mp::mpf_set_zero(u, n, false);
        is_exact_half_int = true;
        return;
    }
    if (e < -2) {
        // |x| < 0.25: already reduced!
        q = 0u;
        mp::mpf_from_bits(u, ax_bits, n);
        is_exact_half_int = false;
        return;
    }
    // 2 * |x| = m * 2^(e - 51). Split into nearest integer q_all and remainder 2*u in [-0.5, 0.5].
    mp::mpf_from_bits(u, ax_bits, n);
    mp::mpf_ldexp_inplace(u, 1);
    int64_t q_all = mp::mpf_to_nearest_i64(u);
    mp::mpf_val q_mpf{};
    mp::mpf_from_i64(q_mpf, q_all, n);
    mp::mpf_sub(u, u, q_mpf);
    q = static_cast<uint32_t>(q_all) & 3u;
    if (u.zero) {
        mp::mpf_set_zero(u, n, false);
        is_exact_half_int = true;
    } else {
        mp::mpf_ldexp_inplace(u, -1);
        is_exact_half_int = false;
    }
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_sinpi_eval(mp::mpf_val& dst, uint64_t ax, bool neg_x, int n) noexcept {
    uint32_t q = 0u;
    bool exact_hi = false;
    mpf_sinpi_reduce(ax, n, q, dst, exact_hi);
    mp::mpf_val c{};
    mp::mpf_from_const(c, mpf_const::kPi, n);
    mp::mpf_mul(dst, dst, c);
    mpf_sin_cos_reduced(dst, dst, c);
    if ((q & 1u) != 0u) mp::mpf_copy(dst, c);
    if ((q & 2u) != 0u) mp::mpf_neg_inplace(dst);
    if (neg_x) mp::mpf_neg_inplace(dst);
}

FP64_EMU_HOST_DEVICE_NOINLINE void mpf_cospi_eval(mp::mpf_val& dst, uint64_t ax, int n) noexcept {
    uint32_t q = 0u;
    bool exact_hi = false;
    mpf_sinpi_reduce(ax, n, q, dst, exact_hi);
    mp::mpf_val s{};
    mp::mpf_from_const(s, mpf_const::kPi, n);
    mp::mpf_mul(dst, dst, s);
    mpf_sin_cos_reduced(dst, s, dst);
    if ((q & 1u) != 0u) mp::mpf_copy(dst, s);
    if (q == 1u || q == 2u) mp::mpf_neg_inplace(dst);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double sinpi_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg_x = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax >= kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return x;  // preserves -0.0

    mp::mpf_val r{};
    {
        uint32_t q = 0u;
        bool exact_hi = false;
        mpf_sinpi_reduce(ax, 2, q, r, exact_hi);
        if (exact_hi) {
            if ((q & 1u) == 0u) return neg_x ? -0.0 : 0.0;
            bool neg = ((q & 2u) != 0u) ^ neg_x;
            return neg ? -1.0 : 1.0;
        }
    }

    for (int n = 2; n <= 8; n <<= 1) {
        mpf_sinpi_eval(r, ax, neg_x, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double cospi_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax >= kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return 1.0;

    mp::mpf_val r{};
    {
        uint32_t q = 0u;
        bool exact_hi = false;
        mpf_sinpi_reduce(ax, 2, q, r, exact_hi);
        if (exact_hi) {
            if ((q & 1u) != 0u) return 0.0;
            return (q == 2u) ? -1.0 : 1.0;
        }
    }

    for (int n = 2; n <= 8; n <<= 1) {
        mpf_cospi_eval(r, ax, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

// atan(x) for x >= 0 via inversion (x > 1 -> pi/2 - atan(1/x)), half-angle reduction
// u -> u / (1 + sqrt(1 + u^2)), and alternating Taylor series.
FP64_EMU_HOST_DEVICE_NOINLINE void mpf_atan_pos(mp::mpf_val& dst, const mp::mpf_val& x) noexcept {
    if (x.zero) {
        mp::mpf_copy(dst, x);
        return;
    }
    const int n = x.n;
    mp::mpf_val one{};
    mp::mpf_set_one(one, n, false);
    bool invert = (mp::mpf_cmp_abs(x, one) > 0);
    if (invert) {
        mp::mpf_rcp(dst, x);
    } else {
        mp::mpf_copy(dst, x);
    }

    mp::mpf_val u2{};
    int s = 0;
    if (dst.exp >= -5) {
        s = 5;
        for (int i = 0; i < s; ++i) {
            mp::mpf_mul(u2, dst, dst);
            mp::mpf_add(u2, one, u2);
            mp::mpf_sqrt(u2, u2);
            mp::mpf_add(u2, one, u2);
            mp::mpf_div(dst, dst, u2);
        }
    }

    // Reuse `one` for `p` since `one` is no longer needed after half-angle reduction.
    mp::mpf_mul(u2, dst, dst);
    mp::mpf_copy(one, dst);
    mp::mpf_val term{};
    const int32_t stop_exp = dst.exp - 64 * n - 8;
    for (uint32_t k = 1u; k < 200u; ++k) {
        mp::mpf_mul(one, one, u2);
        mp::mpf_neg_inplace(one);
        mp::mpf_div_u32(term, one, 2u * k + 1u);
        mp::mpf_add(dst, dst, term);
        if (term.zero || term.exp < stop_exp) break;
    }

    mp::mpf_ldexp_inplace(dst, s);
    if (invert) {
        mp::mpf_from_const(one, mpf_const::kPiOver2, n);
        mp::mpf_sub(dst, one, dst);
    }
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_atan_eval(mp::mpf_val& dst, uint64_t ax, bool neg, int n) noexcept {
    mp::mpf_from_bits(dst, ax, n);
    mpf_atan_pos(dst, dst);
    dst.neg = neg;
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_atan2_eval(mp::mpf_val& dst, uint64_t ay, uint64_t ax, bool ny, bool nx, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_from_bits(dst, ay, n);
    mp::mpf_from_bits(mx, ax, n);
    if (mp::mpf_cmp_abs(dst, mx) <= 0) {
        mp::mpf_div(dst, dst, mx);
        mpf_atan_pos(dst, dst);
    } else {
        mp::mpf_div(dst, mx, dst);
        mpf_atan_pos(dst, dst);
        mp::mpf_from_const(mx, mpf_const::kPiOver2, n);
        mp::mpf_sub(dst, mx, dst);
    }
    if (nx) {
        mp::mpf_from_const(mx, mpf_const::kPi, n);
        mp::mpf_sub(dst, mx, dst);
    }
    dst.neg = ny;
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_asin_eval(mp::mpf_val& dst, uint64_t ax, bool neg, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_val tmp{};
    mp::mpf_from_bits(mx, ax, n);
    mp::mpf_set_one(dst, n, false);
    mp::mpf_sub(tmp, dst, mx);
    mp::mpf_add(dst, dst, mx);
    mp::mpf_mul(dst, tmp, dst);
    mp::mpf_sqrt(dst, dst);
    if (mp::mpf_cmp_abs(mx, dst) <= 0) {
        mp::mpf_div(dst, mx, dst);
        mpf_atan_pos(dst, dst);
    } else {
        mp::mpf_div(dst, dst, mx);
        mpf_atan_pos(dst, dst);
        mp::mpf_from_const(tmp, mpf_const::kPiOver2, n);
        mp::mpf_sub(dst, tmp, dst);
    }
    dst.neg = neg;
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_acos_eval(mp::mpf_val& dst, uint64_t ax, bool neg, int n) noexcept {
    mp::mpf_val mx{};
    mp::mpf_val tmp{};
    mp::mpf_from_bits(mx, ax, n);
    mp::mpf_set_one(dst, n, false);
    mp::mpf_sub(tmp, dst, mx);
    mp::mpf_add(dst, dst, mx);
    mp::mpf_div(dst, tmp, dst);
    mp::mpf_sqrt(dst, dst);
    mpf_atan_pos(dst, dst);
    mp::mpf_ldexp_inplace(dst, 1);
    if (neg) {
        mp::mpf_from_const(tmp, mpf_const::kPi, n);
        mp::mpf_sub(dst, tmp, dst);
    }
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double atan_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kInf) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return x;
    mp::mpf_val r{};
    if (ax == kInf) {
        mp::mpf_from_const(r, mpf_const::kPiOver2, 2);
        return mp::bits_to_f64((neg ? (1ULL << 63) : 0ULL) | mp::mpf_to_double_bits_rne(r));
    }

    for (int n = 2; n <= 8; n <<= 1) {
        mpf_atan_eval(r, ax, neg, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double
atan2_exact_rne(double y, double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t by = mp::f64_to_bits(y);
    uint64_t bx = mp::f64_to_bits(x);
    bool ny = (by >> 63) != 0ULL;
    bool nx = (bx >> 63) != 0ULL;
    uint64_t ay = by & 0x7FFFFFFFFFFFFFFFULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kInf = 0x7FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    uint64_t s_bit = ny ? (1ULL << 63) : 0ULL;

    if (ax > kInf || ay > kInf) return mp::bits_to_f64(kQNaN);
    mp::mpf_val r{};
    if (ay == 0ULL) {
        if (!nx) return mp::bits_to_f64(s_bit);
        mp::mpf_from_const(r, mpf_const::kPi, 2);
        return mp::bits_to_f64(s_bit | mp::mpf_to_double_bits_rne(r));
    }
    if (ax == 0ULL) {
        mp::mpf_from_const(r, mpf_const::kPiOver2, 2);
        return mp::bits_to_f64(s_bit | mp::mpf_to_double_bits_rne(r));
    }
    if (ax == kInf) {
        if (ay == kInf) {
            if (nx) {
                mp::mpf_val tmp{};
                mp::mpf_from_const(r, mpf_const::kPiOver2, 2);
                mp::mpf_from_const(tmp, mpf_const::kPiOver4, 2);
                mp::mpf_add(r, r, tmp);
            } else {
                mp::mpf_from_const(r, mpf_const::kPiOver4, 2);
            }
            return mp::bits_to_f64(s_bit | mp::mpf_to_double_bits_rne(r));
        }
        if (!nx) return mp::bits_to_f64(s_bit);
        mp::mpf_from_const(r, mpf_const::kPi, 2);
        return mp::bits_to_f64(s_bit | mp::mpf_to_double_bits_rne(r));
    }
    if (ay == kInf) {
        mp::mpf_from_const(r, mpf_const::kPiOver2, 2);
        return mp::bits_to_f64(s_bit | mp::mpf_to_double_bits_rne(r));
    }

    // For x > 0 and |y| / |x| < 2^-60 (ey - ex <= -61):
    //   0 < q - atan(q) < q^3 / 3 < 2^-121 * q,
    // while any non-midpoint distance |y/x - M| for binary64 inputs y, x and any binary64 midpoint
    // M = (2k+1) * 2^e_M is >= 2^e_M / (2 * m_x) > 2^-108 * q. Hence fl_rne(atan(q)) == fl_rne(q)
    // unless fl_rne(q) is positive even and y/x equals its exact lower midpoint M_-, in which case
    // atan(q) < M_- forces rounding toward zero (q_bits - 1).
    if (!nx) {
        uint64_t my = 0ULL, mx = 0ULL;
        int32_t ey = 0, ex = 0;
        unpack_pos_double(ay, my, ey);  // |y| = my * 2^(ey - 52), my in [2^52, 2^53)
        unpack_pos_double(ax, mx, ex);  // |x| = mx * 2^(ex - 52), mx in [2^52, 2^53)
        if (ey - ex <= -61) {
            uint64_t q_bits = mp::f64_div_bits(ay, ax);
            if (q_bits > 0ULL && (q_bits & 1ULL) == 0ULL) {
                uint64_t m_mid = 0ULL;
                int32_t p_mid = 0;
                const uint32_t q_exp = static_cast<uint32_t>(q_bits >> 52);
                const uint64_t q_frac = q_bits & 0x000FFFFFFFFFFFFFULL;
                if (q_exp == 0u) {
                    m_mid = (q_bits << 1) - 1ULL;
                    p_mid = -1075;
                } else if (q_frac == 0ULL) {
                    if (q_exp == 1u) {
                        m_mid = (1ULL << 53) - 1ULL;
                        p_mid = -1075;
                    } else {
                        m_mid = (1ULL << 54) - 1ULL;
                        p_mid = static_cast<int32_t>(q_exp) - 1023 - 54;
                    }
                } else {
                    m_mid = (((1ULL << 52) | q_frac) << 1) - 1ULL;
                    p_mid = static_cast<int32_t>(q_exp) - 1023 - 53;
                }
                const int32_t shift = (ey - ex) - p_mid;
                const unsigned __int128 rhs = static_cast<unsigned __int128>(m_mid) * mx;
                bool exact_mid = false;
                if (shift >= 0 && shift <= 75) {
                    exact_mid = ((static_cast<unsigned __int128>(my) << shift) == rhs);
                } else if (shift < 0 && shift >= -53) {
                    const uint32_t rsh = static_cast<uint32_t>(-shift);
                    exact_mid =
                        ((my & ((1ULL << rsh) - 1ULL)) == 0ULL) &&
                        (static_cast<unsigned __int128>(my >> rsh) == rhs);
                }
                if (exact_mid) --q_bits;
            }
            return mp::bits_to_f64(s_bit | q_bits);
        }
    }

    // For all remaining inputs (x < 0 or |y|/|x| >= 2^-61), 8 limbs (512 bits) exceeds binary64
    // worst-case Table Maker's Dilemma (~160 bits) with >300 bits headroom.
    for (int n = 2; n <= 8; n <<= 1) {
        mpf_atan2_eval(r, ay, ax, ny, nx, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double asin_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kOne = 0x3FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kOne) return mp::bits_to_f64(kQNaN);
    if (ax == 0ULL) return x;
    mp::mpf_val r{};
    if (ax == kOne) {
        mp::mpf_from_const(r, mpf_const::kPiOver2, 2);
        return mp::bits_to_f64((neg ? (1ULL << 63) : 0ULL) | mp::mpf_to_double_bits_rne(r));
    }

    for (int n = 2; n <= 8; n <<= 1) {
        mpf_asin_eval(r, ax, neg, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE double acos_exact_rne(double x) noexcept {
    FP64_EMU_MATH_SLOWPATH_HOOK();
    uint64_t bx = mp::f64_to_bits(x);
    bool neg = (bx >> 63) != 0ULL;
    uint64_t ax = bx & 0x7FFFFFFFFFFFFFFFULL;
    constexpr uint64_t kOne = 0x3FF0000000000000ULL;
    constexpr uint64_t kQNaN = 0x7FF8000000000000ULL;
    if (ax > kOne) return mp::bits_to_f64(kQNaN);
    if (bx == kOne) return 0.0;
    mp::mpf_val r{};
    if (bx == (kOne | (1ULL << 63))) {
        mp::mpf_from_const(r, mpf_const::kPi, 2);
        return mp::mpf_to_double_rne(r);
    }
    if (ax == 0ULL) {
        mp::mpf_from_const(r, mpf_const::kPiOver2, 2);
        return mp::mpf_to_double_rne(r);
    }

    for (int n = 2; n <= 8; n <<= 1) {
        mpf_acos_eval(r, ax, neg, n);
        if (n == 8) break;
        double out = 0.0;
        uint64_t err = (n == 2) ? (1ULL << 20) : (1ULL << 24);
        if (mp::mpf_try_round_rne(r, err, out)) return out;
    }
    return mp::mpf_to_double_rne(r);
}

}  // namespace fp64_emu::detail::math::cr

#endif  // FP64_EMU_DETAIL_MATH_CR_MPF_TRIG_CUH
