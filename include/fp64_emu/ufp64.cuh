#pragma once
#include <cuda_runtime.h>
#include <cstdint>

// uFP64: Unpacked 61-bit signed integer mantissa + 32-bit exponent for sm_120.
//
// Representation:
//   - Finite nonzero: value = m * 2^(exp - 60), with |m| in [2^60, 2^61]
//     (8 guard bits beyond IEEE-754 FP64), exp in [-2^20, +2^20].
//     Closing the interval at +-2^61 lets multiplication and addition use pure
//     32-bit high-word range checks with zero 64-bit comparisons, clamps, or SEL.64.
//   - Zero: {0, kUfp64ZeroExp} (canonical unsigned zero; -0.0 maps to +0.0).
//   - +-Inf: {+-(1LL << 60), kUfp64InfExp} (band [kUfp64InfThresh, kUfp64NanThresh)).
//   - NaN: {1LL << 60, kUfp64NanExp} (band >= kUfp64NanThresh; canonical quiet NaN).
//   Keeping |m| = 2^60 on +-Inf/NaN lets multiplication propagate signs and special
//   exponent bands branch-free without reconvergence barriers.
//   External memory uses standard IEEE-754 double; loops keep values unpacked
//   in three 32-bit registers (m_lo, m_hi, exp).

namespace fp64_emu {

struct ufp64 {
    int64_t m;
    int32_t exp;
};

static constexpr int32_t kUfp64ZeroExp = -0x00800000;
static constexpr int32_t kUfp64ZeroThresh = -0x00400000;
static constexpr int32_t kUfp64InfZeroLo = 0x00400000;
static constexpr int32_t kUfp64InfThresh = 0x00C00000;
static constexpr int32_t kUfp64InfExp = 0x01000000;
static constexpr int32_t kUfp64NanThresh = 0x10000000;
static constexpr int32_t kUfp64NanExp = 0x20000000;

__device__ __forceinline__ ufp64 ufp64_make_nan() {
    return {1LL << 60, kUfp64NanExp};
}

__device__ __forceinline__ ufp64 ufp64_make_inf(bool neg) {
    return {neg ? -(1LL << 60) : (1LL << 60), kUfp64InfExp};
}

// Pure 32-bit high-word range checks valid on the closed mantissa interval [-2^61, -2^60] U [+2^60,
// +2^61]. True for p >= +2^61 or p < -2^61; false at p == -2^61 (which is valid in-range).
__device__ __forceinline__ bool ufp64_mag_gt_61(int64_t p) {
    auto hi = static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32);
    return (hi + 0x20000000u) >= 0x40000000u;
}

// True for p in [-2^60, +2^60); shifting p << 1 when p == -2^60 yields -2^61 (in-range).
__device__ __forceinline__ bool ufp64_mag_lt_60(int64_t p) {
    auto hi = static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32);
    return (hi + 0x10000000u) < 0x20000000u;
}

// Conservative 32-bit |p| < 2^60 test for paths whose cold handler computes shift =
// __clzll(|p|) - 3. Exact for all p != -2^60; at p == -2^60 the cold path shifts by 0.
__device__ __forceinline__ bool ufp64_mag_lt_60_for_clz(int64_t p) {
    auto hi = static_cast<int32_t>(p >> 32);
    return static_cast<uint32_t>(hi ^ (hi >> 31)) < (1u << 28);
}

// Unpack IEEE-754 double into ufp64 (handles normal, zero, subnormal, Inf, and NaN).
__device__ __forceinline__ ufp64 ufp64_from_double(double x) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;
    int32_t sign_mask = static_cast<int32_t>(hi) >> 31;

    if (__builtin_expect(raw_exp == 0x7FFu, 0)) {
        uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
        if (frac != 0ULL) return ufp64_make_nan();
        return ufp64_make_inf(sign_mask != 0);
    }

    if (__builtin_expect(raw_exp == 0u, 0)) {
        uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
        if (frac == 0ULL) {
            return {0LL, kUfp64ZeroExp};
        }
        int lz = __clzll(frac);
        uint64_t mag = frac << (lz - 3);
        int32_t exp = -1022 - (lz - 11);
        auto s64 = static_cast<uint64_t>(static_cast<int64_t>(sign_mask));
        auto sm = static_cast<int64_t>((mag ^ s64) - s64);
        return {sm, exp};
    }

    // Place implicit leading 1 (bit 52 of IEEE double) at bit 60.
    uint32_t m_hi = (((hi & 0x000FFFFFu) | 0x00100000u) << 8) | (lo >> 24);
    uint32_t m_lo = lo << 8;
    uint64_t mag = (static_cast<uint64_t>(m_hi) << 32) | m_lo;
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

    uint32_t m_hi = (((hi & 0x000FFFFFu) | 0x00100000u) << 8) | (lo >> 24);
    uint32_t m_lo = lo << 8;
    uint64_t mag = (static_cast<uint64_t>(m_hi) << 32) | m_lo;
    auto s64 = static_cast<uint64_t>(static_cast<int64_t>(sign_mask));
    auto sm = static_cast<int64_t>((mag ^ s64) - s64);
    bool is_zero = (raw_exp == 0u);
    return {is_zero ? 0LL : sm, is_zero ? kUfp64ZeroExp : (static_cast<int32_t>(raw_exp) - 1023)};
}

// Pack ufp64 back to IEEE-754 double with round-to-nearest-even at bit 8.
__device__ __forceinline__ double ufp64_to_double(ufp64 a) {
    if (__builtin_expect(a.exp >= kUfp64InfThresh, 0)) {
        if (a.exp >= kUfp64NanThresh) {
            return __longlong_as_double(0x7FF8000000000000LL);
        }
        uint64_t sign_bit = (a.m < 0LL) ? 0x8000000000000000ULL : 0ULL;
        return __longlong_as_double(static_cast<long long>(sign_bit | 0x7FF0000000000000ULL));
    }
    if (a.m == 0LL || a.exp <= kUfp64ZeroThresh) return 0.0;

    int64_t s64 = a.m >> 63;
    auto mag = static_cast<uint64_t>((a.m ^ s64) - s64);
    uint64_t sign_bit = static_cast<uint64_t>(s64) & 0x8000000000000000ULL;

    int32_t exp = a.exp;
    if (__builtin_expect(mag >= (1ULL << 61), 0)) {
        mag >>= 1;
        exp += 1;
    }

    uint64_t rounded = mag + 0x7FULL + ((mag >> 8) & 1ULL);
    int32_t r_exp = exp;
    if (rounded >= (1ULL << 61)) {
        rounded >>= 1;
        r_exp += 1;
    }

    int32_t biased = r_exp + 1023;
    if (__builtin_expect(static_cast<uint32_t>(biased - 1) >= 2046u, 0)) {
        if (biased <= 0) {
            // Round directly from un-shifted mag using pre-carry exp (no double-rounding).
            int shift = -1014 - exp;
            if (shift >= 63) return __longlong_as_double(static_cast<long long>(sign_bit));
            uint64_t sub = (mag + (1ULL << (shift - 1)) - 1ULL + ((mag >> shift) & 1ULL)) >> shift;
            return __longlong_as_double(static_cast<long long>(sign_bit | sub));
        }
        return __longlong_as_double(static_cast<long long>(sign_bit | 0x7FF0000000000000ULL));
    }

    uint64_t frac = (rounded >> 8) & 0x000FFFFFFFFFFFFFULL;
    uint64_t bits = sign_bit | (static_cast<uint64_t>(biased) << 52) | frac;
    return __longlong_as_double(static_cast<long long>(bits));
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

// Branch-free multiplication combining scale+normalisation into a single shift and
// propagating zero, +-Inf, and NaN through disjoint exponent bands (zero BSSY/BRA/BSYNC,
// zero 64-bit comparisons, zero clamps, zero SEL.64).
__device__ __forceinline__ ufp64 ufp64_mul(ufp64 a, ufp64 b) {
    int64_t top = smul61_top64(a.m, b.m);
    auto top_hi = static_cast<int32_t>(top >> 32);
    int64_t m_out;
    int32_t e;
    asm("{\n\t"
        ".reg .u32 t, sh;\n\t"
        ".reg .pred p_big, p_nan;\n\t"
        "add.s32      t, %2, 0x02000000;\n\t"
        "setp.ge.u32  p_big, t, 0x04000000;\n\t"
        "selp.u32     sh, 3, 4, p_big;\n\t"
        "shl.b64      %0, %3, sh;\n\t"
        "add.s32      %1, %4, %5;\n\t"
        "@p_big add.s32 %1, %1, 1;\n\t"
        "sub.s32      t, %1, 0x00400000;\n\t"
        "setp.lt.u32  p_nan, t, 0x00800000;\n\t"
        "@p_nan mov.s32 %1, 0x20000000;\n\t"
        "}"
        : "=l"(m_out), "=r"(e)
        : "r"(top_hi), "l"(top), "r"(a.exp), "r"(b.exp));
    return {m_out, e};
}

// Normalise arbitrary signed mantissa (|s| < 2^63) into [-2^61, -2^60] U [+2^60, +2^61].
// Avoids 64-bit comparisons and the 16/SM/clk FLO (__clzll) instruction when no cancellation
// occurs.
__device__ __forceinline__ ufp64 ufp64_norm(int64_t s, int32_t exp) {
    bool gt61 = ufp64_mag_gt_61(s);
    bool lt60 = ufp64_mag_lt_60_for_clz(s);
    if (__builtin_expect(!gt61 && !lt60, 1)) {
        return {s, exp};
    }
    if (__builtin_expect(gt61, 1)) {
        return {s >> 1, exp + 1};
    }
    if (s == 0LL) {
        return {0LL, kUfp64ZeroExp};
    }
    int64_t s64 = s >> 63;
    auto mag = static_cast<uint64_t>((s ^ s64) - s64);
    int lz = __clzll(mag);
    int shift = lz - 3;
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

    bool gt61 = ufp64_mag_gt_61(sum);
    int64_t m_out = gt61 ? (sum >> 1) : sum;
    int32_t e_out = e_big + (gt61 ? 1 : 0);

    bool need_cold = ufp64_mag_lt_60_for_clz(sum) || (e_big >= kUfp64InfThresh);
    if (__builtin_expect(__any_sync(__activemask(), need_cold), 0)) {
        if (e_big >= kUfp64InfThresh) {
            if (e_big >= kUfp64NanThresh) return ufp64_make_nan();
            if (e_sml >= kUfp64InfThresh && ((m_big ^ m_sml) < 0LL)) return ufp64_make_nan();
            return ufp64_make_inf(m_big < 0LL);
        }
        if (ufp64_mag_lt_60_for_clz(sum)) {
            if (sum == 0LL) return {0LL, kUfp64ZeroExp};
            int64_t s64 = sum >> 63;
            auto mag = static_cast<uint64_t>((sum ^ s64) - s64);
            int lz = __clzll(mag);
            int shift = lz - 3;
            return {sum << shift, e_big - shift};
        }
    }
    return {m_out, e_out};
}

__device__ __forceinline__ ufp64 ufp64_sub(ufp64 a, ufp64 b) {
    return ufp64_add(a, {-b.m, b.exp});
}

// Fused multiply-add keeping the unnormalised product top << 4 (|pm| in [2^60, 2^62])
// so exponent alignment overlaps smul61_top64 and carry normalisation folds into one
// branch-free 0/1/2-bit right shift.
__device__ __forceinline__ ufp64 ufp64_fma(ufp64 a, ufp64 b, ufp64 c) {
    int64_t top = smul61_top64(a.m, b.m);
    int64_t pm = top << 4;
    int32_t pe = a.exp + b.exp;

    bool swap = (pe < c.exp);
    int64_t m_big = swap ? c.m : pm;
    int64_t m_sml = swap ? pm : c.m;
    int32_t e_big = swap ? c.exp : pe;
    int32_t e_sml = swap ? pe : c.exp;

    auto diff = static_cast<uint32_t>(e_big - e_sml);
    int64_t aligned;
    asm("shr.s64 %0, %1, %2;" : "=l"(aligned) : "l"(m_sml), "r"(diff));
    int64_t sum = m_big + aligned;

    auto sum_hi_u = static_cast<uint32_t>(static_cast<uint64_t>(sum) >> 32);
    int64_t m_out;
    int32_t e_out;
    asm("{\n\t"
        ".reg .u32 t1, t2, sh;\n\t"
        ".reg .pred p1, p2;\n\t"
        "add.u32     t1, %2, 0x20000000;\n\t"
        "add.u32     t2, %2, 0x40000000;\n\t"
        "setp.ge.u32 p1, t1, 0x40000000;\n\t"
        "setp.ge.u32 p2, t2, 0x80000000;\n\t"
        "selp.u32    sh, 1, 0, p1;\n\t"
        "selp.u32    sh, 2, sh, p2;\n\t"
        "shr.s64     %0, %3, sh;\n\t"
        "add.s32     %1, %4, sh;\n\t"
        "}"
        : "=l"(m_out), "=r"(e_out)
        : "r"(sum_hi_u), "l"(sum), "r"(e_big));

    if (__builtin_expect(ufp64_mag_lt_60_for_clz(sum) || (e_big >= kUfp64InfZeroLo), 0)) {
        if (e_big >= kUfp64InfZeroLo) {
            bool p_is_nan =
                (pe >= kUfp64NanThresh) || (pe >= kUfp64InfZeroLo && pe < kUfp64InfThresh);
            if (p_is_nan || c.exp >= kUfp64NanThresh) return ufp64_make_nan();
            if (e_big >= kUfp64InfThresh) {
                if (e_sml >= kUfp64InfThresh && ((m_big ^ m_sml) < 0LL)) return ufp64_make_nan();
                return ufp64_make_inf(m_big < 0LL);
            }
        }
        if (sum == 0LL) return {0LL, kUfp64ZeroExp};
        int64_t s64 = sum >> 63;
        auto mag = static_cast<uint64_t>((sum ^ s64) - s64);
        int lz = __clzll(mag);
        int shift = lz - 3;
        return {sum << shift, e_big - shift};
    }
    return {m_out, e_out};
}

// Unsigned 62-bit by 1-limb U2.30 multiply (a * r_q30) >> 30 without balanced splits.
__device__ __forceinline__ uint64_t umul62_by_q30(uint64_t a, uint32_t r_q30) {
    auto a0 = static_cast<uint32_t>(a);
    auto a1 = static_cast<uint32_t>(a >> 32);
    uint64_t mid, hi;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(mid) : "r"(a0), "r"(r_q30));
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(r_q30));
    return (hi << 2) + (mid >> 30);
}

// Clamp positive Q60 result whose true mathematical value lies in [1, 2] to closed [2^60, 2^61].
__device__ __forceinline__ int64_t ufp64_clamp_pos_60_61(int64_t p) {
    auto hi = static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32);
    if (hi < 0x10000000u) return 1LL << 60;
    if (hi >= 0x20000000u) return 1LL << 61;
    return p;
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

// Reciprocal 1/b via 23-bit FP32 MUFU.RCP seed + one cubic step r0 * (1 + e + e^2).
// Total cost: 3 IMAD.WIDE.S32 + 1 IMAD.HI, max 1 ULP IEEE FP64, branch-free specials.
__device__ __forceinline__ ufp64 ufp64_rcp(ufp64 b) {
    int32_t r0_q30 = ufp64_rcp_seed_q30(b.m);
    int64_t br_q60 = smul62_by_q30(b.m, r0_q30);
    int64_t e_q60 = ((1LL << 60) + 64LL) - br_q60;

    auto e_top = static_cast<int32_t>(e_q60 >> 14);
    int32_t e2_32 = __mulhi(e_top, e_top);
    int32_t delta_32 = static_cast<int32_t>(e_q60 >> 7) + ((e2_32 + 64) >> 7);

    int64_t dy;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(dy) : "r"(delta_32), "r"(r0_q30));
    int64_t p = (static_cast<int64_t>(r0_q30) << 31) + (dy >> 22);
    bool big = ufp64_mag_gt_61(p);
    int64_t m_fin = big ? (p >> 1) : p;
    int32_t e_fin = -b.exp - 1 + (big ? 1 : 0);

    bool is_nan = (b.exp >= kUfp64NanThresh);
    bool is_inf = (!is_nan) && (b.exp >= kUfp64InfThresh);
    bool is_zero = (b.exp <= kUfp64ZeroThresh);
    bool is_sp = is_nan || is_inf || is_zero;
    int64_t m_sp = is_inf ? 0LL : (1LL << 60);
    int32_t e_sp = is_nan ? kUfp64NanExp : (is_inf ? kUfp64ZeroExp : kUfp64InfExp);
    return {is_sp ? m_sp : m_fin, is_sp ? e_sp : e_fin};
}

// Division a/b overlapping q0 = a*r0 with br = b*r0 and applying delta in
// 1 IMAD.WIDE (5 IMAD.WIDE.S32 + 1 IMAD.HI total, <= 2 ULP IEEE FP64).
// Single 32-bit exponent-tag guard handles zero, Inf, and NaN in one cold branch.
__device__ __forceinline__ ufp64 ufp64_div(ufp64 a, ufp64 b) {
    uint32_t tag =
        (static_cast<uint32_t>(a.exp + (1 << 21)) | static_cast<uint32_t>(b.exp + (1 << 21))) >> 22;
    if (__builtin_expect(tag != 0u, 0)) {
        if (a.exp >= kUfp64NanThresh || b.exp >= kUfp64NanThresh) return ufp64_make_nan();
        if (a.exp >= kUfp64InfThresh) {
            if (b.exp >= kUfp64InfThresh) return ufp64_make_nan();
            return ufp64_make_inf((b.m == 0LL) ? (a.m < 0LL) : ((a.m ^ b.m) < 0LL));
        }
        if (b.exp >= kUfp64InfThresh) return {0LL, kUfp64ZeroExp};
        if (b.m == 0LL || b.exp <= kUfp64ZeroThresh) {
            if (a.m == 0LL || a.exp <= kUfp64ZeroThresh) return ufp64_make_nan();
            return ufp64_make_inf(a.m < 0LL);
        }
        return {0LL, kUfp64ZeroExp};
    }
    int32_t r0_q30 = ufp64_rcp_seed_q30(b.m);

    int64_t br_q60 = smul62_by_q30(b.m, r0_q30);
    int64_t q0_q61 = smul62_by_q29(a.m, r0_q30);

    int64_t e_q60 = (1LL << 60) - br_q60;
    auto e_top = static_cast<int32_t>(e_q60 >> 14);
    int64_t e2_raw;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(e2_raw) : "r"(e_top), "r"(e_top));
    int64_t delta_q60 = e_q60 + (static_cast<int32_t>(e2_raw >> 32) + 64);

    auto delta_32 = static_cast<int32_t>(delta_q60 >> 7);

    auto q0_hi = static_cast<int32_t>((q0_q61 + 0x80000000LL) >> 32);
    int64_t qd;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(qd) : "r"(q0_hi), "r"(delta_32));
    int64_t p_q61 = q0_q61 + (qd >> 21);

    auto p_hi_u = static_cast<uint32_t>(static_cast<uint64_t>(p_q61) >> 32);
    uint32_t gt61 = ((p_hi_u + 0x20000000u) >= 0x40000000u) ? 1u : 0u;
    uint32_t gt62 = ((p_hi_u + 0x40000000u) >= 0x80000000u) ? 1u : 0u;
    uint32_t sh = gt61 + gt62;
    int64_t m_fin;
    asm("shr.s64 %0, %1, %2;" : "=l"(m_fin) : "l"(p_q61), "r"(sh));
    int32_t e_fin = (a.exp - b.exp - 1) + static_cast<int32_t>(sh);
    return {m_fin, e_fin};
}

// Inverse square root 1/sqrt(a) via 23-bit FP32 MUFU.RSQ seed + one cubic step
// y0 * (1 + e/2 + 3e^2/8). Uses unsigned mul.wide.u32 on raw 32-bit halves, 32-bit delta,
// and closed-[2^60, 2^61] clamping (zero normalisation shifts, branch-free specials).
__device__ __forceinline__ ufp64 ufp64_rsqrt(ufp64 a) {
    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    uint32_t odd = static_cast<uint32_t>(a.exp & 1);
    int32_t half_exp = a.exp >> 1;
    uint32_t fbits = ((mag_hi + 16u) >> 5) + (0x3F000000u | (odd << 23));
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(__uint_as_float(fbits)));
    uint32_t y0_q30 = __float2uint_rn(y0f * 1073741824.0f);

    uint64_t y2_q60;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(y2_q60) : "r"(y0_q30), "r"(y0_q30));
    uint64_t y2_adj = y2_q60 << odd;

    auto a0 = static_cast<uint32_t>(a.m);
    auto y0 = static_cast<uint32_t>(y2_adj);
    auto y1 = static_cast<uint32_t>(y2_adj >> 32);
    uint64_t ay_mid, ay_hi;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ay_mid) : "r"(mag_hi), "r"(y0));
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(ay_mid) : "r"(a0), "r"(y1));
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ay_hi) : "r"(mag_hi), "r"(y1));
    int64_t ay2_q60 = static_cast<int64_t>((ay_hi << 4) + (ay_mid >> 28));

    int64_t e_q60 = ((1LL << 60) + 128LL) - ay2_q60;
    auto e_top = static_cast<int32_t>(e_q60 >> 14);
    int32_t e2_32 = __mulhi(e_top, e_top);
    int32_t delta_32 = static_cast<int32_t>(e_q60 >> 8) + (((e2_32 * 3) + 512) >> 10);

    int64_t dy;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(dy) : "r"(delta_32), "r"(static_cast<int32_t>(y0_q30)));
    int64_t p = (static_cast<int64_t>(y0_q30) << 31) + (dy >> 22);
    int64_t m_fin = ufp64_clamp_pos_60_61(p);
    int32_t e_fin = -half_exp - 1;

    bool is_neg_or_nan = (static_cast<int32_t>(mag_hi) < 0) || (a.exp >= kUfp64NanThresh);
    bool is_inf = (!is_neg_or_nan) && (a.exp >= kUfp64InfThresh);
    bool is_zero = (a.exp <= kUfp64ZeroThresh);
    bool is_sp = is_neg_or_nan || is_inf || is_zero;
    int64_t m_sp = is_inf ? 0LL : (1LL << 60);
    int32_t e_sp = is_neg_or_nan ? kUfp64NanExp : (is_inf ? kUfp64ZeroExp : kUfp64InfExp);
    return {is_sp ? m_sp : m_fin, is_sp ? e_sp : e_fin};
}

// Square root sqrt(a) = s0 + s0 * delta using unsigned umul62_by_q30, 32-bit delta,
// and closed-[2^60, 2^61] clamping (zero normalisation shifts, branch-free specials).
__device__ __forceinline__ ufp64 ufp64_sqrt(ufp64 a) {
    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    uint32_t odd = static_cast<uint32_t>(a.exp & 1);
    int32_t half_exp = a.exp >> 1;
    uint32_t fbits = ((mag_hi + 16u) >> 5) + (0x3F000000u | (odd << 23));
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(__uint_as_float(fbits)));
    uint32_t y0_q30 = __float2uint_rn(y0f * 1073741824.0f);

    uint64_t s0_raw = umul62_by_q30(static_cast<uint64_t>(a.m), y0_q30);
    uint64_t s0_q60 = s0_raw << odd;
    int64_t ay2_q60 = static_cast<int64_t>(umul62_by_q30(s0_q60, y0_q30));

    int64_t e_q60 = ((1LL << 60) + 128LL) - ay2_q60;
    auto e_top = static_cast<int32_t>(e_q60 >> 14);
    int32_t e2_32 = __mulhi(e_top, e_top);
    int32_t delta_32 = static_cast<int32_t>(e_q60 >> 8) + (((e2_32 * 3) + 512) >> 10);

    auto s0_hi = static_cast<int32_t>((s0_q60 + 0x80000000ULL) >> 32);
    int64_t sd;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(sd) : "r"(s0_hi), "r"(delta_32));
    int64_t p = static_cast<int64_t>(s0_q60) + (sd >> 21);

    int64_t m_fin = ufp64_clamp_pos_60_61(p);
    int32_t e_fin = half_exp;

    bool is_neg_or_nan = (static_cast<int32_t>(mag_hi) < 0) || (a.exp >= kUfp64NanThresh);
    bool is_inf = (!is_neg_or_nan) && (a.exp >= kUfp64InfThresh);
    bool is_zero = (a.exp <= kUfp64ZeroThresh);
    bool is_sp = is_neg_or_nan || is_inf || is_zero;
    int64_t m_sp = is_zero ? 0LL : (1LL << 60);
    int32_t e_sp = is_zero ? kUfp64ZeroExp : (is_neg_or_nan ? kUfp64NanExp : kUfp64InfExp);
    return {is_sp ? m_sp : m_fin, is_sp ? e_sp : e_fin};
}

// Squaring a*a via 2 IMAD.WIDE.S32 (branch-free exponent-band specials).
__device__ __forceinline__ ufp64 ufp64_sqr(ufp64 a) {
    auto a0 = static_cast<int32_t>(a.m);
    auto a1 = static_cast<int32_t>((a.m + 0x80000000LL) >> 32);
    int64_t cross;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(cross) : "r"(a1), "r"(a0));
    int64_t top = static_cast<int64_t>(static_cast<int32_t>(cross >> 31));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(a1));
    bool big = (static_cast<uint32_t>(static_cast<uint64_t>(top) >> 32) >= (1u << 25));
    int64_t m_fin = top << (big ? 3 : 4);
    int32_t e = (a.exp <= kUfp64ZeroThresh) ? kUfp64ZeroExp : (2 * a.exp + (big ? 1 : 0));
    e = (a.exp >= kUfp64NanThresh) ? kUfp64NanExp : ((a.exp >= kUfp64InfThresh) ? kUfp64InfExp : e);
    return {m_fin, e};
}

}  // namespace fp64_emu
