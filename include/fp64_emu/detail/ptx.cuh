#ifndef FP64_EMU_DETAIL_PTX_CUH
#define FP64_EMU_DETAIL_PTX_CUH

#include <bit>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>

namespace fp64_emu::detail::ptx {

// Adding 1.5 * 2^23 leaves an integer |e| < 2^22 in the low bits of the FP32 encoding.
inline constexpr float kFloatToIntMagic = 12582912.0f;

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int clz64(uint64_t x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __clzll(static_cast<long long>(x));
#else
    return std::countl_zero(x);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int clz32(uint32_t x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __clz(static_cast<int>(x));
#else
    return std::countl_zero(x);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint32_t f32_to_bits(float x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __float_as_uint(x);
#else
    return std::bit_cast<uint32_t>(x);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE float bits_to_f32(uint32_t u) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __uint_as_float(u);
#else
    return std::bit_cast<float>(u);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint32_t low_u32(int64_t m) noexcept {
    return static_cast<uint32_t>(static_cast<uint64_t>(m));
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint32_t high_u32(int64_t m) noexcept {
    return static_cast<uint32_t>(static_cast<uint64_t>(m) >> 32);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int64_t
pack_i64_hi_lo(uint32_t hi_word, uint32_t lo_word) noexcept {
    return static_cast<int64_t>((static_cast<uint64_t>(hi_word) << 32) | lo_word);
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int64_t
pack_i64_lo_hi(uint32_t lo_word, uint32_t hi_word) noexcept {
    return static_cast<int64_t>((static_cast<uint64_t>(hi_word) << 32) | lo_word);
}

// Integer |k| < 2^22 to FP32 without the I2F pipe.
FP64_EMU_NODISCARD FP64_EMU_DEVICE float small_to_float(int32_t k) noexcept {
    return __fsub_rn(__int_as_float(k + 0x4B400000), kFloatToIntMagic);
}

// Larger exponent, or NaN if either is NaN.
FP64_EMU_NODISCARD FP64_EMU_DEVICE float max_exp(float a, float b) noexcept {
    float e;
    asm("max.NaN.f32 %0, %1, %2;" : "=f"(e) : "f"(a), "f"(b));
    return e;
}

// |diff| as an integer shift count. Scaling an integer-valued FP32 by 2^-149 gives a subnormal
// whose encoding is the integer itself; Inf and NaN encode as huge counts.
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint32_t shift_count(float diff) noexcept {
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
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t shift_right_arith64(int64_t m, uint32_t n) noexcept {
    int64_t r;
    asm("shr.s64 %0, %1, %2;" : "=l"(r) : "l"(m), "r"(n));
    return r;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE int32_t shift_right_arith32(int32_t m, uint32_t n) noexcept {
    int32_t r;
    asm("shr.s32 %0, %1, %2;" : "=r"(r) : "r"(m), "r"(n));
    return r;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t shift_left64(uint64_t m, uint32_t n) noexcept {
    uint64_t r;
    asm("shl.b64 %0, %1, %2;" : "=l"(r) : "l"(m), "r"(n));
    return r;
}

// High word of {hi, lo} << n, and low word of {hi, lo} >> n.
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint32_t
funnel_shl(uint32_t lo_word, uint32_t hi_word, uint32_t n) noexcept {
    uint32_t r;
    asm("shf.l.clamp.b32 %0, %1, %2, %3;" : "=r"(r) : "r"(lo_word), "r"(hi_word), "r"(n));
    return r;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE uint32_t
funnel_shr(uint32_t lo_word, uint32_t hi_word, uint32_t n) noexcept {
    uint32_t r;
    asm("shf.r.clamp.b32 %0, %1, %2, %3;" : "=r"(r) : "r"(lo_word), "r"(hi_word), "r"(n));
    return r;
}

// True if any active lane needs a cold path. Cold paths are correct for every lane, and entering
// them warp-uniformly costs less than a divergent branch.
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool any(bool cold) noexcept {
    return FP64_EMU_UNLIKELY(__any_sync(__activemask(), cold));
}

// Pure 32-bit high-word range checks valid on the closed mantissa interval [-2^61, -2^60] U [+2^60,
// +2^61]. True for p >= +2^61 or p < -2^61; false at p == -2^61 (which is valid in-range).
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool mantissa_ge_2p61(int64_t p) noexcept {
    auto hi_word = static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32);
    return (hi_word + 0x20000000u) >= 0x40000000u;
}

// True for p in [-2^60, +2^60). Normalising p == -2^60 yields -2^61 (in-range).
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool mantissa_lt_2p60(int64_t p) noexcept {
    auto hi_word = static_cast<uint32_t>(static_cast<uint64_t>(p) >> 32);
    return (hi_word + 0x10000000u) < 0x20000000u;
}

// Left shift that brings the leading bit of a signed value to bit 62, from its high word alone.
// Valid unless hi is 0 or -1.
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint32_t norm_shift(int32_t hi_word) noexcept {
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(hi_word));
    return amt - 1u;
}

// Redundant sign bits of m, i.e. the left shift bringing its leading bit to bit 62 (63 for m = 0
// and m = -1). A single FLO on the 32-bit word holding the leading bit.
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint32_t leading_sign_shift_amount(int64_t m) noexcept {
    auto hi_word = static_cast<int32_t>(m >> 32);
    bool deep = static_cast<uint32_t>(hi_word + 1) < 2u;
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;"
        : "=r"(amt)
        : "r"(deep ? static_cast<int32_t>(m >> 1) : hi_word));
    return ::min(amt, 32u) + (deep ? 31u : 0u);
}

// Exact product top * 2^64 + mid * 2^32 + low of two signed 61-bit mantissas via 4 IMAD.WIDE.S32,
// with balanced signed radix-2^32 limbs.
struct product {
    int64_t top;
    uint32_t mid;
    uint32_t low;
};

// High balanced signed radix-2^32 limb: a = balanced_hi(a) * 2^32 + int32_t(a).
// Avoids 64-bit copy + UMOV.64 0x80000000 + IADD.64 in mul/fma/sqr/div.
FP64_EMU_NODISCARD FP64_EMU_DEVICE int32_t balanced_hi(int64_t a) noexcept {
    return static_cast<int32_t>(high_u32(a)) + static_cast<int32_t>(low_u32(a) >> 31);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE product
mul_exact_presplit(int32_t a0, int32_t a1, int32_t b0, int32_t b1) noexcept {
    int64_t low;
    int64_t mid;
    int64_t top;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(low) : "r"(a0), "r"(b0));
    mid = static_cast<int64_t>(static_cast<int32_t>(low >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(b1));
    return {top, static_cast<uint32_t>(mid), static_cast<uint32_t>(low)};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE product mul_exact(int64_t a, int64_t b) noexcept {
    auto a0 = static_cast<int32_t>(a);
    int32_t a1 = balanced_hi(a);
    auto b0 = static_cast<int32_t>(b);
    int32_t b1 = balanced_hi(b);
    return mul_exact_presplit(a0, a1, b0, b1);
}

// High 96 bits {top, mid} of the exact product a * b:
//   0 <= a * b - (top * 2^64 + mid * 2^32) < 2^32.
struct product96 {
    int64_t top;
    uint32_t mid;
};

FP64_EMU_NODISCARD FP64_EMU_DEVICE product96
mul_hi96_presplit(int32_t a0, int32_t a1, int32_t b0, int32_t b1) noexcept {
    auto mid = static_cast<int64_t>(__mulhi(a0, b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    auto top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(b1));
    return {top, static_cast<uint32_t>(mid)};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE product96 mul_hi96(int64_t a, int64_t b) noexcept {
    auto a0 = static_cast<int32_t>(a);
    int32_t a1 = balanced_hi(a);
    auto b0 = static_cast<int32_t>(b);
    int32_t b1 = balanced_hi(b);
    return mul_hi96_presplit(a0, a1, b0, b1);
}

// Signed 61x61 -> top 59-bit multiply (a * b) >> 64 via 3 IMAD.WIDE.S32.
// Balanced signed radix-2^32 decomposition: a = a1*2^32 + a0 with a0 in [-2^31, 2^31).
// Returns |top| in [2^56, 2^58] for |a|, |b| in [2^60, 2^61], accurate to <= 1 LSB of 2^-56
// (~0.06 ULP of IEEE FP64) with zero intermediate MOV/HFMA2 zeroing or LEA recombinations.
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t smul61_top64(int64_t a, int64_t b) noexcept {
    auto a0 = static_cast<int32_t>(a);
    int32_t a1 = balanced_hi(a);
    auto b0 = static_cast<int32_t>(b);
    int32_t b1 = balanced_hi(b);
    int64_t mid;
    int64_t top;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(b1));
    return top;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE float lg2_approx_f32(float x) noexcept {
    float r;
    asm("lg2.approx.ftz.f32 %0, %1;" : "=f"(r) : "f"(x));
    return r;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE float ex2_approx_f32(float x) noexcept {
    float r;
    asm("ex2.approx.ftz.f32 %0, %1;" : "=f"(r) : "f"(x));
    return r;
}

}  // namespace fp64_emu::detail::ptx

#endif  // FP64_EMU_DETAIL_PTX_CUH
