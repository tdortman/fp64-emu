#pragma once
#include <cuda_runtime.h>
#include <cstdint>

// uFP64: Unpacked 62-bit signed integer mantissa + 32-bit exponent for sm_120.
//
// Representation:
//   value = m * 2^(exp - 61), with |m| in [2^61, 2^62) for nonzero values
//   (9 guard bits beyond IEEE-754 FP64) and {0, kUfp64ZeroExp} for zero.
//   External memory uses standard IEEE-754 double; loops keep values unpacked
//   in three 32-bit registers (m_lo, m_hi, exp).

namespace fp64_emu {

struct ufp64 {
    int64_t m;
    int32_t exp;
};

static constexpr int32_t kUfp64ZeroExp = -100000000;

// Unpack IEEE-754 double into ufp64 (handles normal, zero, and subnormal inputs).
__device__ __forceinline__ ufp64 ufp64_from_double(double x) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;
    int32_t sign_mask = static_cast<int32_t>(hi) >> 31;

    // Place implicit leading 1 (bit 52 of IEEE double) at bit 61.
    uint32_t m_hi = (((hi & 0x000FFFFFu) | 0x00100000u) << 9) | (lo >> 23);
    uint32_t m_lo = lo << 9;
    uint64_t mag = (static_cast<uint64_t>(m_hi) << 32) | m_lo;

    if (raw_exp == 0u) {
        uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
        if (frac == 0ULL) {
            return {0LL, kUfp64ZeroExp};
        }
        int lz = __clzll(frac);
        mag = frac << (lz - 2);
        int32_t exp = -1022 - (lz - 11);
        auto s64 = static_cast<uint64_t>(static_cast<int64_t>(sign_mask));
        auto sm = static_cast<int64_t>((mag ^ s64) - s64);
        return {sm, exp};
    }

    auto s64 = static_cast<uint64_t>(static_cast<int64_t>(sign_mask));
    auto sm = static_cast<int64_t>((mag ^ s64) - s64);
    int32_t exp = static_cast<int32_t>(raw_exp) - 1023;
    return {sm, exp};
}

// Branch-free unpack for normal and zero IEEE-754 doubles (flushes subnormals to zero).
__device__ __forceinline__ ufp64 ufp64_from_double_fast(double x) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;
    int32_t sign_mask = static_cast<int32_t>(hi) >> 31;

    uint32_t m_hi = (((hi & 0x000FFFFFu) | 0x00100000u) << 9) | (lo >> 23);
    uint32_t m_lo = lo << 9;
    uint64_t mag = (static_cast<uint64_t>(m_hi) << 32) | m_lo;
    auto s64 = static_cast<uint64_t>(static_cast<int64_t>(sign_mask));
    auto sm = static_cast<int64_t>((mag ^ s64) - s64);
    bool is_zero = (raw_exp == 0u);
    return {is_zero ? 0LL : sm, is_zero ? kUfp64ZeroExp : (static_cast<int32_t>(raw_exp) - 1023)};
}

// Pack ufp64 back to IEEE-754 double with round-to-nearest-even at bit 9.
__device__ __forceinline__ double ufp64_to_double(ufp64 a) {
    if (a.m == 0LL) return 0.0;
    int64_t s64 = a.m >> 63;
    auto mag = static_cast<uint64_t>((a.m ^ s64) - s64);
    uint64_t sign_bit = static_cast<uint64_t>(s64) & 0x8000000000000000ULL;

    uint64_t rounded = mag + 0xFFULL + ((mag >> 9) & 1ULL);
    int32_t exp = a.exp;
    if (rounded >= (1ULL << 62)) {
        rounded >>= 1;
        exp += 1;
    }

    int32_t biased = exp + 1023;
    if (biased <= 0) {
        int shift = 10 - biased;
        if (shift >= 63) return __longlong_as_double(static_cast<long long>(sign_bit));
        uint64_t sub = (mag + (1ULL << (shift - 1))) >> shift;
        return __longlong_as_double(static_cast<long long>(sign_bit | sub));
    }
    if (biased >= 2047) {
        return __longlong_as_double(static_cast<long long>(sign_bit | 0x7FF0000000000000ULL));
    }

    uint64_t frac = (rounded >> 9) & 0x000FFFFFFFFFFFFFULL;
    uint64_t bits = sign_bit | (static_cast<uint64_t>(biased) << 52) | frac;
    return __longlong_as_double(static_cast<long long>(bits));
}

// Signed 62x62 -> top ~61-bit multiply via 3 IMAD.WIDE.S32 instructions.
// Balanced signed radix-2^32 decomposition: a = a1*2^32 + a0 with a0 in [-2^31, 2^31).
// Drops the a0*b0 term (bounded by 2^62, i.e., <= 2 LSBs after >> 61).
__device__ __forceinline__ int64_t smul62_hi61(int64_t a, int64_t b) {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    auto b0 = static_cast<int32_t>(b);
    auto b1 = static_cast<int32_t>((b + 0x80000000LL) >> 32);
    int64_t mid;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    int64_t prod_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(prod_hi) : "r"(a1), "r"(b1));
    return (prod_hi << 3) + (mid >> 29);
}

// Normalise product with |p| in [2^61, 2^63) into [2^61, 2^62) without __clzll.
__device__ __forceinline__ ufp64 ufp64_mul(ufp64 a, ufp64 b) {
    int64_t p = smul62_hi61(a.m, b.m);
    auto p_hi = static_cast<int32_t>(p >> 32);
    bool big = (static_cast<uint32_t>(abs(p_hi)) >= (1u << 30));
    int64_t m_norm = big ? (p >> 1) : p;
    int32_t e_norm = a.exp + b.exp + (big ? 1 : 0);
    return {m_norm, (p_hi == 0) ? kUfp64ZeroExp : e_norm};
}

// Normalise arbitrary signed mantissa (|s| < 2^63) into [2^61, 2^62).
// Fast paths test 32-bit |s >> 32| (single IABS) to avoid both 64-bit abs and
// the 16/SM/clk FLO (__clzll) instruction when no cancellation occurs.
__device__ __forceinline__ ufp64 ufp64_norm(int64_t s, int32_t exp) {
    auto hi_abs = static_cast<uint32_t>(abs(static_cast<int32_t>(s >> 32)));

    if (__builtin_expect((hi_abs > (1u << 29)) && (hi_abs < (1u << 30)), 1)) {
        return {s, exp};
    }
    if (__builtin_expect(hi_abs >= (1u << 30), 1)) {
        return {s >> 1, exp + 1};
    }
    if (s == 0LL) {
        return {0LL, kUfp64ZeroExp};
    }
    int64_t s64 = s >> 63;
    auto mag = static_cast<uint64_t>((s ^ s64) - s64);
    int lz = __clzll(mag);
    int shift = lz - 2;
    return {s << shift, exp - shift};
}

__device__ __forceinline__ ufp64 ufp64_add(ufp64 a, ufp64 b) {
    bool swap = (a.exp < b.exp);
    int64_t m_big = swap ? b.m : a.m;
    int64_t m_sml = swap ? a.m : b.m;
    int32_t e_big = swap ? b.exp : a.exp;
    int32_t e_sml = swap ? a.exp : b.exp;

    auto diff = static_cast<uint32_t>(e_big - e_sml);
    int64_t aligned;
    asm("shr.s64 %0, %1, %2;" : "=l"(aligned) : "l"(m_sml), "r"(diff));
    int64_t sum = m_big + aligned;
    return ufp64_norm(sum, e_big);
}

__device__ __forceinline__ ufp64 ufp64_sub(ufp64 a, ufp64 b) {
    return ufp64_add(a, {-b.m, b.exp});
}

// Fused multiply-add keeping a 61-bit intermediate product before alignment with c.
__device__ __forceinline__ ufp64 ufp64_fma(ufp64 a, ufp64 b, ufp64 c) {
    int64_t p = smul62_hi61(a.m, b.m);
    auto p_hi = static_cast<int32_t>(p >> 32);
    bool big = (static_cast<uint32_t>(abs(p_hi)) >= (1u << 30));
    int64_t pm = big ? (p >> 1) : p;
    int32_t e_p = (p_hi == 0) ? kUfp64ZeroExp : (a.exp + b.exp + (big ? 1 : 0));

    bool swap = (e_p < c.exp);
    int64_t m_big = swap ? c.m : pm;
    int64_t m_sml = swap ? pm : c.m;
    int32_t e_big = swap ? c.exp : e_p;
    int32_t e_sml = swap ? e_p : c.exp;

    auto diff = static_cast<uint32_t>(e_big - e_sml);
    int64_t aligned;
    asm("shr.s64 %0, %1, %2;" : "=l"(aligned) : "l"(m_sml), "r"(diff));
    int64_t sum = m_big + aligned;
    return ufp64_norm(sum, e_big);
}

// Multiply 62-bit `a` by 1-limb Q2.30 signed seed `r_q30` (|r_q30| in [2^29, 2^30])
// using 2 IMAD.WIDE.S32 instructions: returns (a * r_q30) / 2^30.
__device__ __forceinline__ int64_t smul62_by_q30(int64_t a, int32_t r_q30) {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    int64_t mid, prod_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a0), "r"(r_q30));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(prod_hi) : "r"(a1), "r"(r_q30));
    return (prod_hi << 2) + (mid >> 30);
}

// Same as smul62_by_q30 but returns (a * r_q30) / 2^29.
__device__ __forceinline__ int64_t smul62_by_q29(int64_t a, int32_t r_q30) {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    int64_t mid, prod_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a0), "r"(r_q30));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(prod_hi) : "r"(a1), "r"(r_q30));
    return (prod_hi << 3) + (mid >> 29);
}

// Compute a 23-bit signed Q2.30 reciprocal seed for the normalised mantissa
// |m| in [2^61, 2^62) via FP32 MUFU.RCP, keeping sign directly in the FP32 bits.
__device__ __forceinline__ int32_t ufp64_rcp_seed_q30(int64_t m) {
    auto m_hi = static_cast<int32_t>(m >> 32);
    auto mag_hi = static_cast<uint32_t>(abs(m_hi));
    uint32_t fbits = ((mag_hi >> 6) + 0x3F000000u) | (static_cast<uint32_t>(m_hi) & 0x80000000u);
    float r0f;
    asm("rcp.approx.ftz.f32 %0, %1;" : "=f"(r0f) : "f"(__uint_as_float(fbits)));
    return __float2int_rn(r0f * 1073741824.0f);
}

// Reciprocal 1/b via 23-bit FP32 MUFU.RCP seed + one cubic step r0 * (1 + e + e^2).
// Total cost: 4 IMAD.WIDE.S32, max 1 ULP IEEE FP64.
__device__ __forceinline__ ufp64 ufp64_rcp(ufp64 b) {
    int32_t r0_q30 = ufp64_rcp_seed_q30(b.m);
    int64_t br_q61 = smul62_by_q30(b.m, r0_q30);
    int64_t e_q61 = (1LL << 61) - br_q61;

    auto e_top = static_cast<int32_t>(e_q61 >> 15);
    int64_t e2_raw;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(e2_raw) : "r"(e_top), "r"(e_top));
    int64_t delta_q61 = e_q61 + (static_cast<int32_t>(e2_raw >> 31) + 128);

    auto delta_32 = static_cast<int32_t>(delta_q61 >> 8);
    int64_t dy;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(dy) : "r"(delta_32), "r"(r0_q30));
    int64_t p = (static_cast<int64_t>(r0_q30) << 32) + (dy >> 21);
    bool big = (static_cast<uint32_t>(abs(static_cast<int32_t>(p >> 32))) >= (1u << 30));
    return {big ? (p >> 1) : p, -b.exp - 1 + (big ? 1 : 0)};
}

// Division a/b overlapping q0 = a*r0 with br = b*r0 and applying delta in
// 1 IMAD.WIDE (6 IMAD.WIDE.S32 total, <= 2 ULP IEEE FP64).
__device__ __forceinline__ ufp64 ufp64_div(ufp64 a, ufp64 b) {
    if (a.m == 0LL) return {0LL, kUfp64ZeroExp};
    int32_t r0_q30 = ufp64_rcp_seed_q30(b.m);

    int64_t br_q61 = smul62_by_q30(b.m, r0_q30);
    int64_t q0_raw = smul62_by_q30(a.m, r0_q30);

    int64_t e_q61 = (1LL << 61) - br_q61;
    auto e_top = static_cast<int32_t>(e_q61 >> 15);
    int64_t e2_raw;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(e2_raw) : "r"(e_top), "r"(e_top));
    int64_t delta_q61 = e_q61 + (static_cast<int32_t>(e2_raw >> 31) + 128);

    auto delta_32 = static_cast<int32_t>(delta_q61 >> 8);
    auto q0_hi = static_cast<int32_t>((q0_raw + 0x80000000LL) >> 32);
    int64_t qd;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(qd) : "r"(q0_hi), "r"(delta_32));
    int64_t p = q0_raw + (qd >> 21);

    int32_t exp = a.exp - b.exp;
    auto pmag_hi = static_cast<uint32_t>(abs(static_cast<int32_t>(p >> 32)));
    if (pmag_hi < (1u << 29)) {
        return {p << 1, exp - 1};
    }
    if (__builtin_expect(pmag_hi >= (1u << 30), 0)) {
        return {p >> 1, exp + 1};
    }
    return {p, exp};
}

// Inverse square root 1/sqrt(a) via 23-bit FP32 MUFU.RSQ seed + one cubic step
// y0 * (1 + e/2 + 3e^2/8). Total cost: 6 IMAD.WIDE.S32, max 1 ULP IEEE FP64.
__device__ __forceinline__ ufp64 ufp64_rsqrt(ufp64 a) {
    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    int32_t odd = a.exp & 1;
    int32_t half_exp = a.exp >> 1;
    uint32_t fbits = (mag_hi >> 6) + (odd ? 0x3F800000u : 0x3F000000u);
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(__uint_as_float(fbits)));
    int32_t y0_q30 = __float2int_rn(y0f * 1073741824.0f);

    int64_t y2_q60;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(y2_q60) : "r"(y0_q30), "r"(y0_q30));
    int64_t y2_adj = y2_q60 << odd;

    auto a0 = static_cast<int32_t>(a.m);
    auto a1 = static_cast<int32_t>((a.m + 0x80000000LL) >> 32);
    auto y0 = static_cast<int32_t>(y2_adj);
    auto y1 = static_cast<int32_t>((y2_adj + 0x80000000LL) >> 32);
    int64_t ay_mid, ay_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(ay_mid) : "r"(a1), "r"(y0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ay_mid) : "r"(a0), "r"(y1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(ay_hi) : "r"(a1), "r"(y1));
    int64_t ay2_q61 = (ay_hi << 4) + (ay_mid >> 28);

    int64_t e_q61 = (1LL << 61) - ay2_q61;
    auto e_top = static_cast<int32_t>(e_q61 >> 15);
    int64_t e2_raw;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(e2_raw) : "r"(e_top), "r"(e_top));
    auto e2_32 = static_cast<int32_t>(e2_raw >> 31);
    int64_t delta_q61 = (e_q61 >> 1) + (((e2_32 * 3) >> 3) + 128);

    auto delta_32 = static_cast<int32_t>(delta_q61 >> 8);
    int64_t dy;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(dy) : "r"(delta_32), "r"(y0_q30));
    int64_t p = (static_cast<int64_t>(y0_q30) << 32) + (dy >> 21);
    bool big = (static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32) >= (1u << 30));
    return {big ? (p >> 1) : p, -half_exp - 1 + (big ? 1 : 0)};
}

// Branch-free square root sqrt(a) = s0 + s0 * delta (6 IMAD.WIDE.S32 total, max 1 ULP IEEE FP64).
__device__ __forceinline__ ufp64 ufp64_sqrt(ufp64 a) {
    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    int32_t odd = a.exp & 1;
    int32_t half_exp = a.exp >> 1;
    uint32_t fbits = (mag_hi >> 6) + (odd ? 0x3F800000u : 0x3F000000u);
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(__uint_as_float(fbits)));
    int32_t y0_q30 = __float2int_rn(y0f * 1073741824.0f);

    int64_t s0_raw = smul62_by_q30(a.m, y0_q30);
    int64_t s0_q61 = odd ? (s0_raw << 1) : s0_raw;
    int64_t ay2_q61 = smul62_by_q30(s0_q61, y0_q30);

    int64_t e_q61 = (1LL << 61) - ay2_q61;
    auto e_top = static_cast<int32_t>(e_q61 >> 15);
    int64_t e2_raw;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(e2_raw) : "r"(e_top), "r"(e_top));
    auto e2_32 = static_cast<int32_t>(e2_raw >> 31);
    int64_t delta_q61 = (e_q61 >> 1) + (((e2_32 * 3) >> 3) + 128);

    auto delta_32 = static_cast<int32_t>(delta_q61 >> 8);
    auto s0_hi = static_cast<int32_t>((s0_q61 + 0x80000000LL) >> 32);
    int64_t sd;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(sd) : "r"(s0_hi), "r"(delta_32));
    int64_t p = s0_q61 + (sd >> 21);

    auto pmag_hi = static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32);
    int64_t m_out = p;
    int32_t e_out = half_exp;
    if (__builtin_expect(pmag_hi >= (1u << 30), 0)) {
        m_out = p >> 1;
        e_out = half_exp + 1;
    } else if (__builtin_expect(pmag_hi < (1u << 29), 0)) {
        m_out = p << 1;
        e_out = half_exp - 1;
    }
    bool is_zero = (a.m == 0LL);
    return {is_zero ? 0LL : m_out, is_zero ? kUfp64ZeroExp : e_out};
}

// Squaring a*a via 2 IMAD.WIDE.S32 instructions (exploits cross-term symmetry).
__device__ __forceinline__ ufp64 ufp64_sqr(ufp64 a) {
    auto a0 = static_cast<int32_t>(a.m);
    auto a1 = static_cast<int32_t>((a.m + 0x80000000LL) >> 32);
    int64_t mid, prod_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(a0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(prod_hi) : "r"(a1), "r"(a1));
    int64_t p = (prod_hi << 3) + (mid >> 28);
    bool big = (static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32) >= (1u << 30));
    return {big ? (p >> 1) : p, (p == 0LL) ? kUfp64ZeroExp : (2 * a.exp + (big ? 1 : 0))};
}

}  // namespace fp64_emu
