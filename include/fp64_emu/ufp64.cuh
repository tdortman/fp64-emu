#pragma once
#include <cuda_runtime.h>
#include <cstdint>

// uFP64: Unpacked binary64 for sm_120, bit-identical to native FP64 (round to nearest even).
//
// Every operation except rsqrt returns the bits the FP64 instruction would, NaN payloads aside, so
// chains of unpacked operations match native chains, including subnormals and overflow.
//
// Representation: value = m * 2^(exp - 60), with |m| in [2^60, 2^61] and the low 8 bits of m zero,
// so m holds exactly the 53-bit significand. Subnormals are normalised and have more trailing
// zeros.
//
// The exponent is an integer held in an FP32 register, so the special values are the FP32 ones and
// FP32 addition implements the IEEE-754 rules for them without any test in the integer pipe:
//   - Zero: exp = -Inf, Inf: exp = +Inf, NaN: exp = NaN (mantissa ignored).
//   - Zero and Inf keep a normalised mantissa as their sign, including -0.0.
//
// Each operation resolves the common case in integers and hands results outside the normal range,
// and the few roundings its integers cannot decide, to the FP64 instruction itself.
// External memory uses standard IEEE-754 double; loops keep values unpacked
// in three 32-bit registers (m_lo, m_hi, exp).

namespace fp64_emu {

struct ufp64 {
    int64_t m;
    float exp;
};

static constexpr float kUfp64Inf = __builtin_huge_valf();
static constexpr float kUfp64NaN = __builtin_nanf("");
static constexpr int64_t kUfp64One = 1LL << 60;

// Adding 1.5 * 2^23 leaves an integer |e| < 2^22 in the low bits of the FP32 encoding.
static constexpr float kUfp64IntMagic = 12582912.0f;

// Unpack IEEE-754 double into ufp64 (handles normal, zero, subnormal, Inf, and NaN).
__device__ __forceinline__ ufp64 ufp64_from_double(double x) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;
    auto s64 = static_cast<uint64_t>(static_cast<int64_t>(static_cast<int32_t>(hi) >> 31));

    // Place implicit leading 1 (bit 52 of IEEE double) at bit 60. Zero and Inf keep this
    // mantissa as their sign carrier.
    uint32_t m_hi = (((hi & 0x000FFFFFu) | 0x00100000u) << 8) | (lo >> 24);
    uint32_t m_lo = lo << 8;
    uint64_t mag = (static_cast<uint64_t>(m_hi) << 32) | m_lo;
    // 0x4B000000 | raw_exp encodes 2^23 + raw_exp.
    float exp = __fadd_rn(__uint_as_float(raw_exp + 0x4B000000u), -(8388608.0f + 1023.0f));

    if (__builtin_expect(raw_exp - 1u >= 0x7FEu, 0)) {
        uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
        if (raw_exp != 0u) {
            exp = (frac != 0ULL) ? kUfp64NaN : kUfp64Inf;
        } else if (frac == 0ULL) {
            exp = -kUfp64Inf;
        } else {
            int lz = __clzll(frac);
            mag = frac << (lz - 3);
            exp = static_cast<float>(-1011 - lz);
        }
    }
    return {static_cast<int64_t>((mag ^ s64) - s64), exp};
}

// Branch-free unpack for normal and zero IEEE-754 doubles (flushes subnormals to signed zero).
__device__ __forceinline__ ufp64 ufp64_from_double_fast(double x) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;
    auto s64 = static_cast<uint64_t>(static_cast<int64_t>(static_cast<int32_t>(hi) >> 31));

    uint32_t m_hi = (((hi & 0x000FFFFFu) | 0x00100000u) << 8) | (lo >> 24);
    uint32_t m_lo = lo << 8;
    uint64_t mag = (static_cast<uint64_t>(m_hi) << 32) | m_lo;
    float exp = __fadd_rn(__uint_as_float(raw_exp + 0x4B000000u), -(8388608.0f + 1023.0f));
    return {static_cast<int64_t>((mag ^ s64) - s64), (raw_exp == 0u) ? -kUfp64Inf : exp};
}

// Pack ufp64 back to IEEE-754 double. Exact, because operations already round to binary64.
__device__ __forceinline__ double ufp64_to_double(ufp64 a) {
    int64_t s64 = a.m >> 63;
    auto mag = static_cast<uint64_t>((a.m ^ s64) - s64);
    uint64_t sign_bit = static_cast<uint64_t>(s64) & 0x8000000000000000ULL;

    // Biased exponent; zero, Inf, NaN, and subnormals all land outside [1, 2046].
    int32_t biased = __float_as_int(__fadd_rn(a.exp, 8388608.0f + 1023.0f)) - 0x4B000000;
    // Adding the significand with its leading 1 onto (biased - 1) carries |m| = 2^61 over.
    uint64_t bits = (static_cast<uint64_t>(static_cast<uint32_t>(biased - 1)) << 52) + (mag >> 8);
    if (__builtin_expect(static_cast<uint32_t>(biased - 1) >= 2046u, 0)) {
        if (a.exp != a.exp) return __longlong_as_double(0x7FF8000000000000LL);
        if (a.exp > 0.0f) {
            bits = 0x7FF0000000000000ULL;
        } else {
            bits = (a.exp == -kUfp64Inf) ? 0ULL : (mag >> (-1014 - static_cast<int>(a.exp)));
        }
    }
    return __longlong_as_double(static_cast<long long>(sign_bit | bits));
}

// Integer |k| < 2^22 to FP32 without the I2F pipe.
__device__ __forceinline__ float ufp64_small_to_float(int32_t k) {
    return __fsub_rn(__int_as_float(k + 0x4B400000), kUfp64IntMagic);
}

// Larger exponent, or NaN if either is NaN.
__device__ __forceinline__ float ufp64_max_exp(float a, float b) {
    float e;
    asm("max.NaN.f32 %0, %1, %2;" : "=f"(e) : "f"(a), "f"(b));
    return e;
}

// |diff| as an integer shift count. Scaling an integer-valued FP32 by 2^-149 gives a subnormal
// whose encoding is the integer itself; Inf and NaN encode as huge counts.
__device__ __forceinline__ uint32_t ufp64_shift_count(float diff) {
    uint32_t n;
    asm("{\n\t"
        ".reg .f32 t;\n\t"
        "abs.f32    t, %1;\n\t"
        "mul.rn.f32 t, t, 0f00000001;\n\t"
        "mov.b32    %0, t;\n\t"
        "}"
        : "=r"(n)
        : "f"(diff));
    return n;
}

// PTX shifts, which clamp counts past the width where C++ leaves them undefined.
__device__ __forceinline__ int64_t ufp64_sar(int64_t m, uint32_t n) {
    int64_t r;
    asm("shr.s64 %0, %1, %2;" : "=l"(r) : "l"(m), "r"(n));
    return r;
}

__device__ __forceinline__ int32_t ufp64_sar32(int32_t m, uint32_t n) {
    int32_t r;
    asm("shr.s32 %0, %1, %2;" : "=r"(r) : "r"(m), "r"(n));
    return r;
}

__device__ __forceinline__ uint64_t ufp64_shl(uint64_t m, uint32_t n) {
    uint64_t r;
    asm("shl.b64 %0, %1, %2;" : "=l"(r) : "l"(m), "r"(n));
    return r;
}

// High word of {hi, lo} << n, and low word of {hi, lo} >> n.
__device__ __forceinline__ uint32_t ufp64_funnel_shl(uint32_t lo, uint32_t hi, uint32_t n) {
    uint32_t r;
    asm("shf.l.clamp.b32 %0, %1, %2, %3;" : "=r"(r) : "r"(lo), "r"(hi), "r"(n));
    return r;
}

__device__ __forceinline__ uint32_t ufp64_funnel_shr(uint32_t lo, uint32_t hi, uint32_t n) {
    uint32_t r;
    asm("shf.r.clamp.b32 %0, %1, %2, %3;" : "=r"(r) : "r"(lo), "r"(hi), "r"(n));
    return r;
}

__device__ __forceinline__ int64_t ufp64_make_i64(uint32_t lo, uint32_t hi) {
    return static_cast<int64_t>((static_cast<uint64_t>(hi) << 32) | lo);
}

__device__ __forceinline__ uint32_t ufp64_hi(int64_t m) {
    return static_cast<uint32_t>(static_cast<uint64_t>(m) >> 32);
}

// True if any active lane needs a cold path. Cold paths are correct for every lane, and entering
// them warp-uniformly costs less than a divergent branch.
__device__ __forceinline__ bool ufp64_any(bool cold) {
    return __builtin_expect(__any_sync(__activemask(), cold), 0);
}

// Exact product top * 2^64 + mid * 2^32 + low of two signed 61-bit mantissas via 4 IMAD.WIDE.S32,
// with balanced signed radix-2^32 limbs.
struct ufp64_product {
    int64_t top;
    uint32_t mid;
    uint32_t low;
};

__device__ __forceinline__ ufp64_product ufp64_mul_exact(int64_t a, int64_t b) {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    auto b0 = static_cast<int32_t>(b);
    auto b1 = static_cast<int32_t>((b + 0x80000000LL) >> 32);
    int64_t low, mid, top;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(low) : "r"(a0), "r"(b0));
    mid = static_cast<int64_t>(static_cast<int32_t>(low >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(b1));
    return {top, static_cast<uint32_t>(mid), static_cast<uint32_t>(low)};
}

// High 96 bits {top, mid} of the exact product a * b:
//   0 <= a * b - (top * 2^64 + mid * 2^32) < 2^32.
struct ufp64_product96 {
    int64_t top;
    uint32_t mid;
};

__device__ __forceinline__ ufp64_product96 ufp64_mul_hi96(int64_t a, int64_t b) {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    auto b0 = static_cast<int32_t>(b);
    auto b1 = static_cast<int32_t>((b + 0x80000000LL) >> 32);
    auto mid = static_cast<int64_t>(__mulhi(a0, b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    auto top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(b1));
    return {top, static_cast<uint32_t>(mid)};
}

// Round the exact product p = a.m * b.m to binary64.
__device__ __forceinline__ ufp64 ufp64_round_product(ufp64_product p, ufp64 a, ufp64 b) {
    uint32_t top_hi = ufp64_hi(p.top);
    auto top_lo = static_cast<uint32_t>(p.top);
    bool big = (top_hi + 0x02000000u) >= 0x04000000u;
    uint32_t sh = big ? 3u : 4u;
    uint32_t lo = ufp64_funnel_shl(p.mid, top_lo, sh);
    int64_t m = ufp64_make_i64(lo, ufp64_funnel_shl(top_lo, top_hi, sh));
    float e = __fadd_rn(a.exp, b.exp);
    e = big ? __fadd_rn(e, 1.0f) : e;

    // Rounds half up, which is right unless the discarded bits are exactly half.
    ufp64 r = {(m + 0x80LL) & ~0xFFLL, e};
    bool tie = ((lo ^ 0x80u) & 0xFFu) == 0u;
    bool range = !(fabsf(e) < 1022.0f);
    if (ufp64_any(tie || range)) {
        if (tie && ((p.mid << sh) | p.low) == 0u) r.m &= ~0x100LL;
        // A zero product already has the right sign and exponent.
        if (ufp64_any(range && e != -kUfp64Inf)) {
            r = ufp64_from_double(__dmul_rn(ufp64_to_double(a), ufp64_to_double(b)));
        }
    }
    return r;
}

__device__ __forceinline__ ufp64 ufp64_mul(ufp64 a, ufp64 b) {
    return ufp64_round_product(ufp64_mul_exact(a.m, b.m), a, b);
}

// Squaring a*a via 3 IMAD.WIDE.S32.
__device__ __forceinline__ ufp64 ufp64_sqr(ufp64 a) {
    auto a0 = static_cast<int32_t>(a.m);
    auto a1 = static_cast<int32_t>((a.m + 0x80000000LL) >> 32);
    int64_t low, mid, top;
    asm("mul.wide.s32 %0, %1, %1;" : "=l"(low) : "r"(a0));
    mid = static_cast<int64_t>(static_cast<int32_t>(low >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1 * 2), "r"(a0));
    top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
    asm("mad.wide.s32 %0, %1, %1, %0;" : "+l"(top) : "r"(a1));
    return ufp64_round_product({top, static_cast<uint32_t>(mid), static_cast<uint32_t>(low)}, a, a);
}

// Left shift that brings the leading bit of a signed value to bit 62, from its high word alone.
// Valid unless hi is 0 or -1.
__device__ __forceinline__ uint32_t ufp64_norm_shift(int32_t hi) {
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(hi));
    return amt - 1u;
}

// The sum is always normalised by one FLO and one left shift, so speed does not depend on carries,
// cancellation, or zero operands, and no bit is lost before rounding.
__device__ __forceinline__ ufp64 ufp64_add(ufp64 a, ufp64 b) {
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap = (a.exp < b.exp);
    int64_t sum = (swap ? b.m : a.m) + ufp64_sar(swap ? a.m : b.m, ufp64_shift_count(diff));
    float e = ufp64_max_exp(a.exp, b.exp);
    auto hi = static_cast<int32_t>(ufp64_hi(sum));
    uint32_t s = ufp64_norm_shift(hi);

    // Leading bit at 62, rounding at bit 10. The rounding add may carry into bit 63, so the final
    // shift takes its sign from the sum.
    uint64_t m = ufp64_shl(static_cast<uint64_t>(sum), s) + 0x200ULL;
    auto m_lo = static_cast<uint32_t>(m);
    auto m_hi = static_cast<uint32_t>(m >> 32);
    bool tie;
    uint32_t r_lo;
    {
        // 32-bit PTX keeps the compiler from widening the tie test and mask to 64 bits.
        uint32_t tie_u;
        asm("{\n\t"
            ".reg .u32 t, k;\n\t"
            ".reg .pred p;\n\t"
            "and.b32         t, %2, 1023;\n\t"
            "setp.eq.u32     p, t, 0;\n\t"
            "selp.u32        k, 0xFFFFFE00, 0xFFFFFF00, p;\n\t"
            "shf.r.clamp.b32 %1, %2, %3, 2;\n\t"
            "and.b32         %1, %1, k;\n\t"
            "selp.u32        %0, 1, 0, p;\n\t"
            "}"
            : "=r"(tie_u), "=&r"(r_lo)
            : "r"(m_lo), "r"(m_hi));
        tie = tie_u != 0u;
    }
    ufp64 r = {
        ufp64_make_i64(r_lo, ufp64_funnel_shr(m_hi, static_cast<uint32_t>(hi >> 31), 2u)),
        __fadd_rn(e, ufp64_small_to_float(2 - static_cast<int32_t>(s)))
    };

    // Below 8 bits of alignment the sum is exact, so a tie is a true one.
    bool inexact_tie = tie && !(fabsf(diff) < 8.0f);
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    bool range = !(fabsf(e) < 1022.0f);
    if (ufp64_any(inexact_tie || deep || range)) {
        bool zeros = (e == -kUfp64Inf);
        if (zeros) {
            // Unlike-signed zeros sum to +0.
            r = {(a.m ^ b.m) < 0LL ? kUfp64One : a.m, e};
        } else if (sum == 0LL) {
            r = {kUfp64One, -kUfp64Inf};
        }
        if (ufp64_any(inexact_tie || (deep && sum != 0LL) || (range && !zeros))) {
            r = ufp64_from_double(__dadd_rn(ufp64_to_double(a), ufp64_to_double(b)));
        }
    }
    return r;
}

__device__ __forceinline__ ufp64 ufp64_sub(ufp64 a, ufp64 b) {
    return ufp64_add(a, {-b.m, b.exp});
}

// ufp64_add for error-free transformations such as two_sum, where most sums cancel deeply or to
// zero. Same result. Those cases stay on the hot path, which makes it slower than ufp64_add when
// they are rare.
__device__ __forceinline__ ufp64 ufp64_add_cancelling(ufp64 a, ufp64 b) {
    float diff = __fsub_rn(a.exp, b.exp);
    // Equal exponents put the larger mantissa first, which gives unlike-signed zeros a + sign.
    bool swap = (a.exp < b.exp) || (a.exp == b.exp && static_cast<int32_t>(ufp64_hi(a.m)) <
                                                          static_cast<int32_t>(ufp64_hi(b.m)));
    int64_t small = swap ? a.m : b.m;
    uint32_t n = ufp64_shift_count(diff);
    int64_t aligned = ufp64_sar(small, n);
    int64_t sum = (swap ? b.m : a.m) + aligned;
    float e = ufp64_max_exp(a.exp, b.exp);
    auto hi = static_cast<int32_t>(ufp64_hi(sum));
    // Below 2^32 the leading bit is found in the low word. Exponents are then at most 1 apart, so
    // the sum is exact.
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(deep ? static_cast<int32_t>(sum >> 1) : hi));
    uint32_t s = min(amt, 32u) + (deep ? 30u : 0xFFFFFFFFu);
    // Leading bit at 62, rounding at bit 10. The rounding add may carry into bit 63, so the final
    // shift takes its sign from the sum.
    uint64_t m = ufp64_shl(static_cast<uint64_t>(sum), s) + 0x200ULL;
    auto m_lo = static_cast<uint32_t>(m);
    auto m_hi = static_cast<uint32_t>(m >> 32);
    bool tie = (m_lo & 1023u) == 0u;
    uint32_t r_lo = ufp64_funnel_shr(m_lo, m_hi, 2u) & (tie ? 0xFFFFFE00u : 0xFFFFFF00u);
    uint32_t r_hi = ufp64_funnel_shr(m_hi, static_cast<uint32_t>(hi >> 31), 2u);
    bool zero = sum == 0LL;
    ufp64 r = {
        ufp64_make_i64(r_lo, zero ? 0x10000000u : r_hi),
        zero ? -kUfp64Inf : __fadd_rn(e, ufp64_small_to_float(2 - static_cast<int32_t>(s)))
    };
    // Below 8 bits of alignment the sum is exact, so a tie is a true one. Above, alignment rounds
    // down, so a tie that dropped nonzero bits lies above half.
    bool inexact_tie = tie && !(fabsf(diff) < 8.0f);
    bool range = !(fabsf(e) < 1022.0f) && e != -kUfp64Inf;
    if (ufp64_any(inexact_tie || range)) {
        if (inexact_tie &&
            ufp64_shl(static_cast<uint64_t>(aligned), n) != static_cast<uint64_t>(small)) {
            r.m = ufp64_make_i64(ufp64_funnel_shr(m_lo, m_hi, 2u) & 0xFFFFFF00u, r_hi);
        }
        if (ufp64_any(range)) {
            r = ufp64_from_double(__dadd_rn(ufp64_to_double(a), ufp64_to_double(b)));
        }
    }
    return r;
}

// Fused multiply-add a * b + c. Same structure as ufp64_add with 32 more fraction bits; a
// 21-bit guard band keeps rounding fallbacks rare, leaving only deep cancellations, near-ties,
// and out-of-range results to the FP64 instruction.
__device__ __forceinline__ ufp64 ufp64_fma(ufp64 a, ufp64 b, ufp64 c) {
    // Product {p, x.mid} = (a.m * b.m) / 2^64, |p| in [2^56, 2^58], at exponent a.exp + b.exp + 4.
    ufp64_product96 x = ufp64_mul_hi96(a.m, b.m);
    int64_t p = x.top;
    float p_exp = __fadd_rn(__fadd_rn(a.exp, b.exp), 4.0f);

    float diff = __fsub_rn(p_exp, c.exp);
    bool swap = (diff < 0.0f);
    uint32_t n = ufp64_shift_count(diff);
    int64_t small = swap ? p : c.m;
    int64_t sum = swap ? c.m : p;

    // 96-bit aligned sum {sum, frac}, short of the exact sum by less than 2 units of 2^-32 for
    // every n >= 0.
    uint32_t frac =
        (n > 63u)
            ? static_cast<uint32_t>(ufp64_sar32(static_cast<int32_t>(ufp64_hi(small)), n - 64u))
            : ufp64_hi(static_cast<int64_t>(ufp64_shl(static_cast<uint64_t>(small), 64u - n)));
    asm("{\n\t"
        ".reg .u32 al, ah, sl, sh, f;\n\t"
        "mov.b64      {al, ah}, %2;\n\t"
        "mov.b64      {sl, sh}, %0;\n\t"
        "shr.u32      f, %3, %4;\n\t"
        "add.cc.u32   %1, %1, f;\n\t"
        "addc.cc.u32  sl, sl, al;\n\t"
        "addc.u32     sh, sh, ah;\n\t"
        "mov.b64      %0, {sl, sh};\n\t"
        "}"
        : "+l"(sum), "+r"(frac)
        : "l"(ufp64_sar(small, n)), "r"(x.mid), "r"(swap ? n : 0u));

    float e = ufp64_max_exp(p_exp, c.exp);
    auto hi = static_cast<int32_t>(ufp64_hi(sum));
    auto lo = static_cast<uint32_t>(sum);
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(hi));
    // |sum| < 2^62 guarantees amt >= 2. Leading bit at 61, rounding midpoint at bit 8 (0x100).
    uint32_t s = amt - 2u;
    uint32_t m_lo = ufp64_funnel_shl(frac, lo, s);
    uint32_t m_hi = ufp64_funnel_shl(lo, static_cast<uint32_t>(hi), s);
    // 21 bits below ULP; for amt <= 20 (s <= 18), shortfall < 1/2 unit of guard.
    uint32_t guard = ufp64_funnel_shl(frac, lo, amt + 10u);
    uint32_t r_lo, r_hi;
    asm("{\n\t"
        ".reg .u32 ml, mh;\n\t"
        "add.cc.u32      ml, %2, 0x100;\n\t"
        "addc.u32        mh, %3, 0;\n\t"
        "shf.r.clamp.b32 %0, ml, mh, 1;\n\t"
        "and.b32         %0, %0, 0xFFFFFF00;\n\t"
        "shr.s32         %1, mh, 1;\n\t"
        "}"
        : "=r"(r_lo), "=r"(r_hi)
        : "r"(m_lo), "r"(m_hi));
    ufp64 r = {
        ufp64_make_i64(r_lo, r_hi),
        __fadd_rn(e, ufp64_small_to_float(1 - static_cast<int32_t>(s)))
    };

    bool ambiguous = (((guard + 1u) ^ 0x00100000u) & 0x001FFFFEu) == 0u;
    bool deep = static_cast<uint32_t>(hi + 2048) < 4096u;
    bool cold = ambiguous || deep || !(fabsf(r.exp) < 1022.0f);
    if (ufp64_any(cold)) {
        bool zeros = (e == -kUfp64Inf);
        if (zeros) r = {(p ^ c.m) < 0LL ? kUfp64One : c.m, e};
        if (ufp64_any(cold && !zeros)) {
            r = ufp64_from_double(
                __fma_rn(ufp64_to_double(a), ufp64_to_double(b), ufp64_to_double(c))
            );
        }
    }
    return r;
}

// Signed 61x61 -> top 59-bit multiply (a * b) >> 64 via 3 IMAD.WIDE.S32.
// Balanced signed radix-2^32 decomposition: a = a1*2^32 + a0 with a0 in [-2^31, 2^31).
// Returns |top| in [2^56, 2^58] for |a|, |b| in [2^60, 2^61], accurate to <= 1 LSB of 2^-56
// (~0.06 ULP of IEEE FP64) with zero intermediate MOV/HFMA2 zeroing or LEA recombinations.
__device__ __forceinline__ int64_t smul61_top64(int64_t a, int64_t b) {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    auto b0 = static_cast<int32_t>(b);
    auto b1 = static_cast<int32_t>((b + 0x80000000LL) >> 32);
    int64_t mid, top;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(b1));
    return top;
}

// Multiply 61-bit `a` by 1-limb Q2.30 signed seed `r_q30` (|r_q30| in [2^29, 2^30])
// using 2 IMAD.WIDE.S32 instructions: returns (a * r_q30) / 2^30.
__device__ __forceinline__ int64_t smul62_by_q30(int64_t a, int32_t r_q30) {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    int64_t mid, prod_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a0), "r"(r_q30));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(prod_hi) : "r"(a1), "r"(r_q30));
    return (prod_hi << 2) + (mid >> 30);
}

// Compute a 23-bit signed Q2.30 reciprocal seed for the normalised mantissa
// |m| in [2^60, 2^61] via FP32 MUFU.RCP, rounding the mantissa to nearest FP32
// and keeping sign directly in the FP32 bits.
__device__ __forceinline__ int32_t ufp64_rcp_seed_q30(int64_t m) {
    auto m_hi = static_cast<int32_t>(m >> 32);
    auto mag_hi = static_cast<uint32_t>(abs(m_hi));
    uint32_t fbits =
        (((mag_hi + 16u) >> 5) + 0x3F000000u) | (static_cast<uint32_t>(m_hi) & 0x80000000u);
    float r0f;
    asm("rcp.approx.ftz.f32 %0, %1;" : "=f"(r0f) : "f"(__uint_as_float(fbits)));
    return __float2int_rn(r0f * 1073741824.0f);
}

// Round a quotient estimate m ~ a.m / b.m * 2^(60 + k) that is off by less than half an ULP: the
// sign of the exact remainder at the midpoint of m's 53-bit interval picks the end. A quotient in
// the normal range never lies on a midpoint. The remainder fits 64 bits, so it is computed mod
// 2^64.
__device__ __forceinline__ ufp64
ufp64_round_quotient(int64_t m, uint32_t k, float e, ufp64 a, ufp64 b) {
    int64_t mid = (m & ~0xFFLL) | 0x80LL;
    uint64_t num = static_cast<uint64_t>(static_cast<uint32_t>(a.m) << (13u + k)) << 32;
    auto rem = static_cast<int64_t>(num - static_cast<uint64_t>((mid >> 7) * (b.m >> 8)));
    bool above = (rem ^ b.m) >= 0LL;
    ufp64 r = {(above ? mid + 0x80LL : mid) & ~0xFFLL, e};
    if (ufp64_any(!(fabsf(e) < 1022.0f))) {
        r = ufp64_from_double(__ddiv_rn(ufp64_to_double(a), ufp64_to_double(b)));
    }
    return r;
}

// Reciprocal 2^120 / b of a mantissa, in [2^59, 2^60] up to sign, via 23-bit FP32 MUFU.RCP seed
// + one cubic step r0 * (1 + e + e^2). Off by a few units.
__device__ __forceinline__ int64_t ufp64_rcp_q60(int64_t b) {
    int32_t r0_q30 = ufp64_rcp_seed_q30(b);
    int64_t e_q60 = (1LL << 60) - smul62_by_q30(b, r0_q30);
    auto e_top = static_cast<int32_t>(e_q60 >> 14);
    int64_t d_q60 = e_q60 + __mulhi(e_top, e_top);
    auto d0 = static_cast<int32_t>(d_q60);
    auto d1 = static_cast<int32_t>((d_q60 + 0x80000000LL) >> 32);
    int64_t lo, y;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(lo) : "r"(r0_q30), "r"(d0));
    y = lo >> 30;
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(y) : "r"(r0_q30), "r"((1 << 30) + d1 * 4));
    return y;
}

__device__ __forceinline__ ufp64 ufp64_rcp(ufp64 b) {
    int64_t y = ufp64_rcp_q60(b.m);
    uint32_t k = (ufp64_hi(y) + 0x10000000u) < 0x20000000u ? 1u : 0u;
    float e = __fsub_rn((k != 0u) ? -1.0f : 0.0f, b.exp);
    return ufp64_round_quotient(y << k, k, e, {kUfp64One, 0.0f}, b);
}

__device__ __forceinline__ ufp64 ufp64_div(ufp64 a, ufp64 b) {
    int64_t top = smul61_top64(a.m, ufp64_rcp_q60(b.m));
    uint32_t k = (ufp64_hi(top) + 0x01000000u) < 0x02000000u ? 1u : 0u;
    float e = __fsub_rn(a.exp, b.exp);
    e = (k != 0u) ? __fadd_rn(e, -1.0f) : e;
    return ufp64_round_quotient(top << (4u + k), k, e, a, b);
}

// Split a >= 0 for (r)sqrt: returns FP32 x = m * 2^odd in [1, 4], with exp = 2 * half + odd.
// +-Inf exponents give half = +-Inf and odd = 0.
__device__ __forceinline__ float ufp64_sqrt_split(ufp64 a, uint32_t& odd, float& half) {
    half = __fsub_rn(__fmaf_rn(__fadd_rn(a.exp, -0.5f), 0.5f, kUfp64IntMagic), kUfp64IntMagic);
    odd = __float_as_uint(__fadd_rn(a.exp, kUfp64IntMagic)) & 1u;
    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    return __uint_as_float(((mag_hi + 16u) >> 5) + (0x3F000000u | (odd << 23)));
}

// Inverse square root 1/sqrt(a) via FP32 MUFU.RSQ seed + one cubic step y0 * (1 + e/2 + 3e^2/8),
// with the first-order correction applied in full. The mantissa keeps all 61 bits.
__device__ __forceinline__ ufp64 ufp64_rsqrt_estimate(ufp64 a) {
    uint32_t odd;
    float half;
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(ufp64_sqrt_split(a, odd, half)));
    // y0 in [0.5, 1] rounded to Q23.
    uint32_t y0_q23 = __float_as_uint(__fadd_rn(y0f, 1.0f)) - 0x3F800000u;

    uint64_t y2_q46;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(y2_q46) : "r"(y0_q23), "r"(y0_q23));
    uint64_t y2_q63 = y2_q46 << (17u + odd);

    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    auto a0 = static_cast<uint32_t>(a.m);
    auto y2_lo = static_cast<uint32_t>(y2_q63);
    auto y2_hi = static_cast<uint32_t>(y2_q63 >> 32);
    uint64_t mid;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(mid) : "r"(mag_hi), "r"(y2_lo));
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(y2_hi));
    uint64_t xy2_q59 = mid >> 32;
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(xy2_q59) : "r"(mag_hi), "r"(y2_hi));
    auto e_q59 = static_cast<int64_t>((1ULL << 59) - xy2_q59);

    // d = e/2 + 3e^2/8 in Q61; the FP32 second-order term is good to the last bit.
    float ef = ufp64_small_to_float(static_cast<int32_t>(e_q59 >> 17));
    float d2 = __fmaf_rn(__fmul_rn(ef, 0.75f * 0x1p-24f), ef, kUfp64IntMagic);
    int64_t d_q61 = e_q59 + e_q59 + (__float_as_int(d2) - 0x4B400000);

    // y0 * (1 + d) in Q61.
    uint32_t y0_q31 = y0_q23 << 8;
    uint32_t lo = __umulhi(y0_q31, static_cast<uint32_t>(d_q61));
    uint64_t p = lo + lo;
    asm("mad.wide.u32 %0, %1, %2, %0;"
        : "+l"(p)
        : "r"(y0_q31), "r"((1u << 30) + (static_cast<uint32_t>(d_q61 >> 32) << 1)));
    auto m_fin = static_cast<int64_t>(p);
    float e_fin = __fsub_rn(-1.0f, half);

    // +-0 gives +-Inf; anything else negative gives NaN.
    if (static_cast<int32_t>(mag_hi) < 0) {
        m_fin = a.m;
        if (a.exp > -kUfp64Inf) e_fin = kUfp64NaN;
    }
    return {m_fin, e_fin};
}

// Within 1 ULP, not always correctly rounded.
__device__ __forceinline__ ufp64 ufp64_rsqrt(ufp64 a) {
    ufp64 r = ufp64_rsqrt_estimate(a);
    return {(r.m + 0x80LL) & ~0xFFLL, r.exp};
}

// Square root via FP32 MUFU.RSQ seed y0, s0 = x * y0, and the exact residual r = x - s0^2:
// s0 + (r * y0 / 2) * (1 - (s0 * y0 - 1) - r * y0^2 / 4). The mantissa keeps all 61 bits and is
// meaningful only for a >= 0; the exponent covers every input.
__device__ __forceinline__ ufp64 ufp64_sqrt_estimate(ufp64 a, uint32_t& odd) {
    float half;
    float xf = ufp64_sqrt_split(a, odd, half);
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(xf));
    // y0 in [0.5, 1] rounded to Q23, s0 in [1, 2] exact in Q23.
    float y0p1 = __fadd_rn(y0f, 1.0f);
    y0f = __fsub_rn(y0p1, 1.0f);
    float s0f = __fmul_rn(xf, y0f);
    uint32_t y0_q30 = (__float_as_uint(y0p1) - 0x3F800000u) << 7;
    uint32_t s0_q30 = (__float_as_uint(s0f) - 0x3F000000u) << 7;

    uint64_t s2_q60;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(s2_q60) : "r"(s0_q30), "r"(s0_q30));
    int64_t r_q60 = static_cast<int64_t>((static_cast<uint64_t>(a.m) << odd) - s2_q60);

    // The FP32 second-order term is good to the last bit.
    float tf = __fmul_rn(ufp64_small_to_float(static_cast<int32_t>(r_q60 >> 20)), y0f);
    float eps = __fmaf_rn(s0f, y0f, -1.0f);
    float corr = __fmaf_rn(__fmul_rn(tf, 0x1p-42f), y0f, eps);
    float second = __fmaf_rn(__fmul_rn(tf, -0x1p19f), corr, kUfp64IntMagic);

    // s0 + r * y0 / 2 in Q60.
    uint32_t lo = __umulhi(static_cast<uint32_t>(r_q60), y0_q30 + y0_q30);
    int64_t p = static_cast<int64_t>(lo) + (__float_as_int(second) - 0x4B400000);
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(p) : "r"(s0_q30), "r"(1u << 30));
    asm("mad.wide.s32 %0, %1, %2, %0;"
        : "+l"(p)
        : "r"(static_cast<int32_t>(r_q60 >> 32) * 2), "r"(y0_q30));
    // -0 stays -0; anything else negative gives NaN.
    bool invalid = a.m < 0LL && a.exp > -kUfp64Inf;
    return {p, invalid ? kUfp64NaN : half};
}

// Rounds the estimate by the sign of the exact residual x - mid^2 at the midpoint of its 53-bit
// interval, mod 2^64. A square root never lies on a midpoint.
__device__ __forceinline__ ufp64 ufp64_sqrt(ufp64 a) {
    uint32_t odd;
    ufp64 r = ufp64_sqrt_estimate(a, odd);
    int64_t mid = (r.m & ~0xFFLL) | 0x80LL;
    uint64_t root = static_cast<uint64_t>(mid) >> 7;
    auto rem = static_cast<int64_t>(
        (static_cast<uint64_t>(static_cast<uint32_t>(a.m) << (14u + odd)) << 32) - root * root
    );
    r.m = (rem >= 0LL ? mid + 0x80LL : mid) & ~0xFFLL;
    // +-0 and +Inf keep their mantissa; that of a NaN is ignored.
    if (a.m < 0LL || !(fabsf(a.exp) < kUfp64Inf)) r.m = a.m;
    return r;
}

}  // namespace fp64_emu
