#pragma once
#include "ufp64.cuh"

// uFP64-fast: uFP64 without per-operation rounding, for speed over bit-exactness.
//
// Operations have the same names as for ufp64, overloaded on this type, so a kernel templated on
// the type and unpacking with ufp64_unpack<U> can use either. The mantissa keeps 61 bits, 8 more
// than binary64, and only ufp64_to_double rounds. A single operation is within 1 ULP of native
// FP64, or 2 ULP for ufp64_fma. Chains do not reproduce native bits.
//
// Representation: as ufp64, with |m| anywhere in [2^60, 2^61], give or take a few LSB after sqrt
// and rsqrt. Zero, Inf, and NaN follow IEEE-754 through the FP32 exponent, signed zeros included.
// Overflow and underflow happen only in ufp64_to_double; exponents are exact for |exp| < 2^22.

namespace fp64_emu {

struct ufp64_fast {
    int64_t m;
    float exp;
};

// Exact unpack of any IEEE-754 double into ufp64 or ufp64_fast.
template <typename U>
__device__ __forceinline__ U ufp64_unpack(double x) {
    ufp64 u = ufp64_from_double(x);
    return {u.m, u.exp};
}

// Pure 32-bit high-word range checks valid on the closed mantissa interval [-2^61, -2^60] U [+2^60,
// +2^61]. True for p >= +2^61 or p < -2^61; false at p == -2^61 (which is valid in-range).
__device__ __forceinline__ bool ufp64_mag_gt_61(int64_t p) {
    auto hi = static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32);
    return (hi + 0x20000000u) >= 0x40000000u;
}

// True for p in [-2^60, +2^60). Normalising p == -2^60 yields -2^61 (in-range).
__device__ __forceinline__ bool ufp64_mag_lt_60(int64_t p) {
    auto hi = static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32);
    return (hi + 0x10000000u) < 0x20000000u;
}

// Pack ufp64_fast back to IEEE-754 double with round-to-nearest-even at bit 8.
__device__ __forceinline__ double ufp64_to_double(ufp64_fast a) {
    int64_t s64 = a.m >> 63;
    auto mag = static_cast<uint64_t>((a.m ^ s64) - s64);
    uint64_t sign_bit = static_cast<uint64_t>(s64) & 0x8000000000000000ULL;

    // Biased exponent; zero, Inf, NaN, and out-of-range values all land outside [1, 2046].
    int32_t biased = __float_as_int(__fadd_rn(a.exp, 8388608.0f + 1023.0f)) - 0x4B000000;
    if (__builtin_expect(static_cast<uint32_t>(biased - 1) >= 2046u, 0)) {
        if (a.exp != a.exp) return __longlong_as_double(0x7FF8000000000000LL);
        if (a.exp > 0.0f) {
            return __longlong_as_double(static_cast<long long>(sign_bit | 0x7FF0000000000000ULL));
        }
        if (a.exp < -1077.0f) return __longlong_as_double(static_cast<long long>(sign_bit));
        int shift = -1014 - static_cast<int>(a.exp);
        uint64_t sub = (mag + (1ULL << (shift - 1)) - 1ULL + ((mag >> shift) & 1ULL)) >> shift;
        return __longlong_as_double(static_cast<long long>(sign_bit | sub));
    }

    // Adding the significand with its leading 1 onto (biased - 1) lets a rounding carry, |m| =
    // 2^61, and overflow to Inf propagate through the exponent field.
    uint64_t rounded = (mag + 0x7FULL + ((mag >> 8) & 1ULL)) >> 8;
    uint64_t bits = (static_cast<uint64_t>(static_cast<uint32_t>(biased - 1)) << 52) + rounded;
    return __longlong_as_double(static_cast<long long>(sign_bit | bits));
}

// Branch-free multiplication combining scale+normalisation into a single shift. Zero, +-Inf, and
// NaN need no handling: the FP32 exponent sum and the mantissa sign already follow IEEE-754.
__device__ __forceinline__ ufp64_fast ufp64_mul(ufp64_fast a, ufp64_fast b) {
    int64_t top = smul61_top64(a.m, b.m);
    auto top_hi = static_cast<int32_t>(top >> 32);
    float e = __fadd_rn(a.exp, b.exp);
    int64_t m_out;
    asm("{\n\t"
        ".reg .u32 t, sh;\n\t"
        ".reg .pred p_big;\n\t"
        "add.s32      t, %2, 0x02000000;\n\t"
        "setp.ge.u32  p_big, t, 0x04000000;\n\t"
        "selp.u32     sh, 3, 4, p_big;\n\t"
        "shl.b64      %0, %3, sh;\n\t"
        "@p_big add.f32 %1, %1, 0f3F800000;\n\t"
        "}"
        : "=l"(m_out), "+f"(e)
        : "r"(top_hi), "l"(top));
    return {m_out, e};
}

// Redundant sign bits of m, i.e. the left shift bringing its leading bit to bit 62 (63 for m = 0
// and m = -1). A single FLO on the 32-bit word holding the leading bit.
__device__ __forceinline__ uint32_t ufp64_shiftamt(int64_t m) {
    auto hi = static_cast<int32_t>(m >> 32);
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(deep ? static_cast<int32_t>(m >> 1) : hi));
    return min(amt, 32u) + (deep ? 31u : 0u);
}

// Normalise raw * 2^(e + up - 63), |raw| < 2^63. An exact zero yields +0, or NaN for Inf - Inf,
// from e - Inf.
__device__ __forceinline__ ufp64_fast ufp64_renorm(int64_t raw, float e, int32_t up) {
    uint32_t amt = ufp64_shiftamt(raw);
    int64_t m = (raw << (amt - 1u)) >> 2;
    float exp = __fadd_rn(e, ufp64_small_to_float(up - static_cast<int32_t>(amt)));
    if (raw == 0LL) {
        m = kUfp64One;
        exp = __fsub_rn(e, kUfp64Inf);
    }
    return {m, exp};
}

__device__ __forceinline__ ufp64_fast ufp64_add(ufp64_fast a, ufp64_fast b) {
    // NaN if either operand is NaN or both are the same special value.
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap = (a.exp < b.exp);
    bool far = !(fabsf(diff) < 64.0f);
    int64_t m_big = swap ? b.m : a.m;
    int64_t sum = m_big + ufp64_sar(swap ? a.m : b.m, ufp64_shift_count(diff));

    bool gt61 = ufp64_mag_gt_61(sum);
    ufp64_fast r = {sum >> (gt61 ? 1 : 0), ufp64_max_exp(a.exp, b.exp)};
    r.exp = gt61 ? __fadd_rn(r.exp, 1.0f) : r.exp;

    // Cancellation, or an operand shifted out entirely (including zeros), Inf, and NaN. Every lane
    // takes the branch-free cold path because it reproduces the hot result where that was right.
    bool need_cold = ufp64_mag_lt_60(sum) || far;
    if (ufp64_any(need_cold)) {
        // m_big rather than sum keeps x + tiny and x + (-0) exact.
        int64_t raw = far ? m_big : sum;
        if (diff != diff && (a.m ^ b.m) < 0LL) raw = 0LL;
        r = ufp64_renorm(raw, r.exp, gt61 ? 2 : 3);
    }
    return r;
}

__device__ __forceinline__ ufp64_fast ufp64_sub(ufp64_fast a, ufp64_fast b) {
    return ufp64_add(a, {-b.m, b.exp});
}

// Fused multiply-add a * b + c keeping the unnormalised product top << 4 (|p.m| in [2^60, 2^62])
// so exponent alignment overlaps smul61_top64 and carry normalisation folds into one branch-free
// 0/1/2-bit right shift. Same structure as ufp64_add; <= 2 ULP IEEE FP64 under any cancellation.
__device__ __forceinline__ ufp64_fast ufp64_fma(ufp64_fast a, ufp64_fast b, ufp64_fast c) {
    ufp64_fast p = {smul61_top64(a.m, b.m) << 4, __fadd_rn(a.exp, b.exp)};
    float diff = __fsub_rn(p.exp, c.exp);
    bool swap = (diff < 0.0f);
    bool far = !(fabsf(diff) < 64.0f);
    int64_t m_big = swap ? c.m : p.m;
    int64_t sum = m_big + ufp64_sar(swap ? p.m : c.m, ufp64_shift_count(diff));

    auto sum_hi = static_cast<uint32_t>(static_cast<uint64_t>(sum) >> 32);
    bool gt61 = ufp64_mag_gt_61(sum);
    bool gt62 = (sum_hi + 0x40000000u) >= 0x80000000u;
    int32_t down = gt62 ? 2 : (gt61 ? 1 : 0);
    ufp64_fast r = {sum >> down, ufp64_max_exp(p.exp, c.exp)};
    r.exp = gt61 ? __fadd_rn(r.exp, 1.0f) : r.exp;
    r.exp = gt62 ? __fadd_rn(r.exp, 1.0f) : r.exp;

    bool need_cold = ufp64_mag_lt_60(sum) || far;
    if (ufp64_any(need_cold)) {
        int64_t raw = far ? m_big : sum;
        if (diff != diff && (p.m ^ c.m) < 0LL) raw = 0LL;
        int32_t up = 3 - down;
        if ((sum_hi + 0x02000000u) < 0x04000000u && !far) {
            // |sum| < 2^57 exposes the product bits smul61_top64 dropped: redo it in 128 bits.
            // Such cancellation needs -2 <= d <= 1.
            auto d = static_cast<int32_t>(diff);
            __int128 prod = static_cast<__int128>(a.m) * b.m;
            uint64_t c_lo = static_cast<uint64_t>(c.m) << (60 - d);
            uint64_t lo = static_cast<uint64_t>(prod) + c_lo;
            int64_t hi = static_cast<int64_t>(prod >> 64) + (c.m >> (4 + d)) + (lo < c_lo ? 1 : 0);
            uint32_t s = ufp64_shiftamt(hi) - 3u;
            raw = (hi << s) | static_cast<int64_t>((lo >> 1) >> (63u - s)) |
                  static_cast<int64_t>((lo << s) != 0ULL);
            up = 7 - static_cast<int32_t>(s) + min(d, 0);
        }
        r = ufp64_renorm(raw, r.exp, up);
    }
    return r;
}

// Squaring a*a via 2 IMAD.WIDE.S32 (branch-free, specials via the FP32 exponent).
__device__ __forceinline__ ufp64_fast ufp64_sqr(ufp64_fast a) {
    auto a0 = static_cast<int32_t>(a.m);
    auto a1 = static_cast<int32_t>((a.m + 0x80000000LL) >> 32);
    int64_t cross;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(cross) : "r"(a1), "r"(a0));
    int64_t top = static_cast<int64_t>(static_cast<int32_t>(cross >> 31));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(a1));
    bool big = (static_cast<uint32_t>(static_cast<uint64_t>(top) >> 32) >= (1u << 25));
    int64_t m_fin = top << (big ? 3 : 4);
    float e = __fadd_rn(a.exp, a.exp);
    return {m_fin, big ? __fadd_rn(e, 1.0f) : e};
}

__device__ __forceinline__ ufp64_fast ufp64_rcp(ufp64_fast b) {
    int64_t y = ufp64_rcp_q60(b.m);
    bool small = ufp64_mag_lt_60(y);
    return {y << (small ? 1 : 0), __fsub_rn(small ? -1.0f : 0.0f, b.exp)};
}

// x/0, x/Inf, 0/0, and Inf/Inf follow from the FP32 exponents.
__device__ __forceinline__ ufp64_fast ufp64_div(ufp64_fast a, ufp64_fast b) {
    return ufp64_mul(a, ufp64_rcp(b));
}

__device__ __forceinline__ ufp64_fast ufp64_rsqrt(ufp64_fast a) {
    ufp64 r = ufp64_rsqrt_estimate({a.m, a.exp});
    return {r.m, r.exp};
}

__device__ __forceinline__ ufp64_fast ufp64_sqrt(ufp64_fast a) {
    uint32_t odd;
    ufp64 r = ufp64_sqrt_estimate({a.m, a.exp}, odd);
    return {(a.m < 0LL) ? a.m : r.m, r.exp};
}

}  // namespace fp64_emu
