#ifndef FP64_EMU_BFP64_CUH
#define FP64_EMU_BFP64_CUH

#include <cstdint>

#include <fp64_emu/detail/config.cuh>

// BFP64: Warp-adaptive 64-bit block-floating-point fixed-point arithmetic for sm_120.
//
// Each warp shares a maximum exponent e_shared and operates in signed Q(63-F).F
// fixed-point (default Q5.58, 5 guard bits beyond FP64). Additions map to single
// Blackwell IADD.64 instructions; split-accumulator MACs execute 3 IMAD.WIDE.S32
// per term with zero inner-loop shifts or carries. Warps with NaN/Inf or exponent
// spread exceeding max_spread fall back to uFP64 via warp_check.

namespace fp64_emu::bfp64 {

inline constexpr int kFracBits = 58;

// Unbiased IEEE-754 exponent (-1023 for zero/subnormal, 1024 for Inf/NaN).
FP64_EMU_NODISCARD FP64_EMU_DEVICE int32_t ieee_double_exp(double x) noexcept {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    return static_cast<int32_t>((bits >> 52) & 0x7FFULL) - 1023;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE bool ieee_double_is_special(double x) noexcept {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    return ((bits >> 52) & 0x7FFULL) == 0x7FFULL;
}

// Convert IEEE-754 double to signed Q(63-FRAC).FRAC scaled by 2^(-e_shared).
// Branch-free for FRAC in [52, 62]; handles any |x| < 2^(e_shared + 63 - FRAC).
template <int FRAC = kFracBits>
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t from_double(double x, int32_t e_shared) noexcept {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto hi = static_cast<uint32_t>(bits >> 32);
    auto lo = static_cast<uint32_t>(bits);
    uint32_t raw_exp = (hi >> 20) & 0x7FFu;

    int32_t e = static_cast<int32_t>(raw_exp) - 1023;
    uint64_t mant = (static_cast<uint64_t>((hi & 0x000FFFFFu) | 0x00100000u) << 32) | lo;
    uint64_t mag;
    if constexpr (FRAC >= 52 && FRAC <= 62) {
        uint64_t shifted = mant << 10;
        auto rshift = static_cast<uint32_t>((62 - FRAC) + (e_shared - e));
        asm("shr.u64 %0, %1, %2;" : "=l"(mag) : "l"(shifted), "r"(rshift));
        mag = (raw_exp == 0u) ? 0ULL : mag;
    } else {
        if (raw_exp == 0u) return 0LL;
        int32_t shift = (FRAC - 52) - (e_shared - e);
        if (shift >= 0) {
            mag = mant << shift;
        } else {
            auto rshift = static_cast<uint32_t>(-shift);
            mag = (rshift < 63u) ? (mant >> rshift) : 0ULL;
        }
    }
    auto s64 = static_cast<uint64_t>(static_cast<int64_t>(static_cast<int32_t>(hi) >> 31));
    return static_cast<int64_t>((mag ^ s64) - s64);
}

// Convert signed Q(63-FRAC).FRAC scaled by 2^(-e_shared) back to IEEE-754 double.
template <int FRAC = kFracBits>
FP64_EMU_NODISCARD FP64_EMU_DEVICE double to_double(int64_t val, int32_t e_shared) noexcept {
    if (FP64_EMU_UNLIKELY(val == 0LL)) return 0.0;
    int64_t s64 = val >> 63;
    auto mag = static_cast<uint64_t>((val ^ s64) - s64);
    uint64_t sign_bit = static_cast<uint64_t>(s64) & 0x8000000000000000ULL;

    int lz = __clzll(static_cast<long long>(mag));
    int32_t raw_exp = e_shared + (63 - FRAC) - lz;
    uint64_t norm = FP64_EMU_LIKELY(lz >= 2) ? (mag << (lz - 2)) : (mag >> (2 - lz));

    uint64_t rounded = norm + 0xFFULL + ((norm >> 9) & 1ULL);
    bool carry = (rounded >= (1ULL << 62));
    rounded = carry ? (rounded >> 1) : rounded;
    int32_t biased = raw_exp + (carry ? 1 : 0) + 1023;
    if (FP64_EMU_UNLIKELY(static_cast<uint32_t>(biased - 1) >= 2046u)) {
        if (biased <= 0) {
            // Round directly from un-shifted norm using pre-carry raw_exp (no double-rounding).
            int shift = -1013 - raw_exp;
            if (shift >= 63) return __longlong_as_double(static_cast<long long>(sign_bit));
            uint64_t sub =
                (norm + (1ULL << (shift - 1)) - 1ULL + ((norm >> shift) & 1ULL)) >> shift;
            return __longlong_as_double(static_cast<long long>(sign_bit | sub));
        }
        return __longlong_as_double(static_cast<long long>(sign_bit | 0x7FF0000000000000ULL));
    }

    uint64_t frac = (rounded >> 9) & 0x000FFFFFFFFFFFFFULL;
    return __longlong_as_double(
        static_cast<long long>(sign_bit | (static_cast<uint64_t>(biased) << 52) | frac)
    );
}

struct split_pair {
    int32_t hi;
    int32_t lo;
};

// Balanced signed radix-2^32 split: a = hi * 2^32 + lo exactly, with lo in [-2^31, 2^31).
// Zero-mean lo avoids coherent lo*lo truncation bias across multi-term accumulations.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr split_pair split(int64_t a) noexcept {
    return {static_cast<int32_t>((a + 0x80000000LL) >> 32), static_cast<int32_t>(a)};
}

// Fixed-point multiply (a * b) / 2^FRAC via 3 IMAD.WIDE.S32 instructions.
// - FRAC == 64 (Q(-1).64, |x| < 0.5): returns (a * b) >> 64 directly in 5 instructions.
// - FRAC == 63 (Q0.63, |x| < 1.0): returns ((a * b) >> 64) << 1 via 1 IADD.64.
// - FRAC in [33, 62]: emits 3 IMAD.WIDE + 2 SHF.R (64/clk) + 2 LEA (128/clk) with zero
//   MOV.64 rounding bias or register-pair copies (<= 0.015 ULP bias at Q5.58).
template <int FRAC = kFracBits>
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t mul(int64_t a, int64_t b) noexcept {
    auto [a1, a0] = split(a);
    auto [b1, b0] = split(b);

    constexpr int kHiShift = 64 - FRAC;
    constexpr int kMidShift = FRAC - 32;
    int64_t mid;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));

    if constexpr (kHiShift == 0) {
        auto top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(b1));
        return top;
    } else if constexpr (kHiShift == 1) {
        auto top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(b1));
        return top + top;
    } else {
        int64_t prod_hi;
        asm("mul.wide.s32 %0, %1, %2;" : "=l"(prod_hi) : "r"(a1), "r"(b1));
        return (prod_hi << kHiShift) + (mid >> kMidShift);
    }
}

// Split-accumulator for K-term dot products, stencils, and polynomials.
// Accumulates hi (weight 2^64) and mid (weight 2^32) separately with 3 IMAD.WIDE.S32
// per term and defers shifting and recombination to finalize().
struct split_acc {
    int64_t hi = 0LL;
    int64_t mid = 0LL;

    FP64_EMU_DEVICE void clear() noexcept {
        hi = 0LL;
        mid = 0LL;
    }

    FP64_EMU_DEVICE void mac(int64_t a, int64_t b) noexcept {
        auto [a1, a0] = split(a);
        auto [b1, b0] = split(b);
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1), "r"(b0));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(hi) : "r"(a1), "r"(b1));
    }

    FP64_EMU_DEVICE void mac_presplit(int64_t a, int32_t b1, int32_t b0) noexcept {
        auto [a1, a0] = split(a);
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1), "r"(b0));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(hi) : "r"(a1), "r"(b1));
    }

    FP64_EMU_DEVICE void mac_limbs(int32_t a1, int32_t a0, int32_t b1, int32_t b0) noexcept {
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1), "r"(b0));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(hi) : "r"(a1), "r"(b1));
    }

    // Accumulate a^2 in 2 IMAD.WIDE.S32 instructions (stores half-cross term in mid;
    // caller combines via finalize_sqr()).
    FP64_EMU_DEVICE void mac_sqr_half(int64_t a) noexcept {
        auto [a1, a0] = split(a);
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1), "r"(a0));
        asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(hi) : "r"(a1), "r"(a1));
    }

    template <int FRAC = kFracBits>
    FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t finalize_sqr() const noexcept {
        constexpr int kHiShift = 64 - FRAC;
        constexpr int kMidShift = FRAC - 33;
        return (hi << kHiShift) + ((mid + (1LL << (kMidShift - 1))) >> kMidShift);
    }

    template <int FRAC = kFracBits>
    FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t finalize() const noexcept {
        constexpr int kHiShift = 64 - FRAC;
        constexpr int kMidShift = FRAC - 32;
        return (hi << kHiShift) + ((mid + (1LL << (kMidShift - 1))) >> kMidShift);
    }
};

struct check_result {
    int32_t exp;
    bool ok;

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr explicit operator bool() const noexcept {
        return ok;
    }
};

// Compute warp-shared max exponent and check whether all 32 lanes stay within
// max_spread with no NaN, Inf, or subnormal values.
FP64_EMU_NODISCARD FP64_EMU_DEVICE check_result warp_check(double x, int max_spread) noexcept {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto raw_exp = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
    bool special = (raw_exp == 0x7FFu);
    bool subnormal = (raw_exp == 0u) && ((bits & 0x000FFFFFFFFFFFFFULL) != 0ULL);
    bool nonzero = (raw_exp != 0u);
    int32_t e = nonzero ? (static_cast<int32_t>(raw_exp) - 1023) : -2000;
    int32_t e_shared = __reduce_max_sync(0xFFFFFFFFu, e);
    bool bad = special || subnormal || (nonzero && (e_shared - e > max_spread));
    return {e_shared, !__any_sync(0xFFFFFFFFu, bad)};
}

}  // namespace fp64_emu::bfp64

#endif  // FP64_EMU_BFP64_CUH
