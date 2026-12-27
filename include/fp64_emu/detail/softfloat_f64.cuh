#ifndef FP64_EMU_DETAIL_SOFTFLOAT_F64_CUH
#define FP64_EMU_DETAIL_SOFTFLOAT_F64_CUH

// Minimal CUDA __device__ port of Berkeley SoftFloat Release 3e (binary64 core operations).
//
// Upstream: https://github.com/ucb-bar/berkeley-softfloat-3
// Commit:   c7108fe3ed4138751b141840b1cc359af0f1d445
// Files ported:
//   f64_add.c, f64_sub.c, f64_mul.c, f64_mulAdd.c, f64_div.c, f64_sqrt.c,
//   s_addMagsF64.c, s_subMagsF64.c, s_mulAddF64.c, s_roundPackToF64.c,
//   s_normRoundPackToF64.c, s_normSubnormalF64Sig.c, 8086-SSE/s_propagateNaNF64UI.c,
//   s_approxRecip32_1.c, s_approxRecipSqrt32_1.c, s_approxRecip_1Ks.c, s_approxRecipSqrt_1Ks.c,
//   and 64-bit fast-int64 primitives from include/primitives.h and s_*128.c.
//
// GPU-safe configuration (zero hardware FP64 instructions, no mutable global state):
//   - Rounding mode fixed at compile time to round-to-nearest-even (softfloat_round_near_even).
//   - Exception flags suppressed (softfloat_raiseFlags is a no-op; no global writes).
//   - Tininess detection before rounding (matches 8086-SSE/specialize.h; identical bit results
//     without flags).
//   - SOFTFLOAT_FAST_INT64 path using CUDA __umul64hi and __clzll / __clz.
//   - Lookup tables implemented via switch helpers to avoid cross-TU __constant__ ODR collisions
//     (including under -rdc=true).
//
// ============================================================================
// License for Berkeley SoftFloat Release 3e
//
// John R. Hauser
// 2018 January 20
//
// Copyright 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018 The Regents of the
// University of California.  All rights reserved.
//
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions are met:
//
//  1. Redistributions of source code must retain the above copyright notice,
//     this list of conditions, and the following disclaimer.
//
//  2. Redistributions in binary form must reproduce the above copyright notice,
//     this list of conditions, and the following disclaimer in the documentation
//     and/or other materials provided with the distribution.
//
//  3. Neither the name of the University nor the names of its contributors may
//     be used to endorse or promote products derived from this software without
//     specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE REGENTS AND CONTRIBUTORS "AS IS" AND ANY
// EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
// WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ARE
// DISCLAIMED.  IN NO EVENT SHALL THE REGENTS OR CONTRIBUTORS BE LIABLE FOR ANY
// DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
// (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
// LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND
// ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
// (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
// SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
// ============================================================================

#include <climits>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>

namespace fp64_emu::softfloat {

enum class round_mode : uint8_t {
    rn = 0,
    rz = 1,
    rd = 2,
    ru = 3,
};

namespace detail {

struct uint128 {
    uint64_t v0;
    uint64_t v64;
};

struct exp16_sig64 {
    int_fast16_t exp;
    uint64_t sig;
};

inline constexpr uint64_t kDefaultNaNF64UI = 0xFFF8000000000000ULL;

__device__ __forceinline__ bool signF64UI(uint64_t a) {
    return (a >> 63) != 0ULL;
}

__device__ __forceinline__ int_fast16_t expF64UI(uint64_t a) {
    return static_cast<int_fast16_t>((a >> 52) & 0x7FFULL);
}

__device__ __forceinline__ uint64_t fracF64UI(uint64_t a) {
    return a & 0x000FFFFFFFFFFFFFULL;
}

__device__ __forceinline__ uint64_t packToF64UI(bool sign, int_fast16_t exp, uint64_t sig) {
    return (static_cast<uint64_t>(sign) << 63) +
           (static_cast<uint64_t>(static_cast<uint16_t>(exp)) << 52) + sig;
}

__device__ __forceinline__ bool isNaNF64UI(uint64_t a) {
    return ((~a & 0x7FF0000000000000ULL) == 0ULL) && ((a & 0x000FFFFFFFFFFFFFULL) != 0ULL);
}

__device__ __forceinline__ bool isSigNaNF64UI(uint64_t uiA) {
    return ((uiA & 0x7FF8000000000000ULL) == 0x7FF0000000000000ULL) &&
           ((uiA & 0x0007FFFFFFFFFFFFULL) != 0ULL);
}

__device__ __forceinline__ uint64_t propagateNaNF64UI(uint64_t uiA, uint64_t uiB) {
    if (isSigNaNF64UI(uiA)) return uiA | 0x0008000000000000ULL;
    return (isNaNF64UI(uiA) ? uiA : uiB) | 0x0008000000000000ULL;
}

__device__ __forceinline__ int_fast8_t countLeadingZeros64(uint64_t a) {
    return (a == 0ULL) ? int_fast8_t{64}
                       : static_cast<int_fast8_t>(__clzll(static_cast<long long>(a)));
}

__device__ __forceinline__ uint64_t shortShiftRightJam64(uint64_t a, uint_fast8_t dist) {
    return (a >> dist) | ((a & ((uint64_t{1} << dist) - 1ULL)) != 0ULL);
}

__device__ __forceinline__ uint64_t shiftRightJam64(uint64_t a, uint_fast32_t dist) {
    return (dist < 63u) ? ((a >> dist) | ((a << ((0u - dist) & 63u)) != 0ULL)) : (a != 0ULL);
}

__device__ __forceinline__ uint128 add128(uint64_t a64, uint64_t a0, uint64_t b64, uint64_t b0) {
    uint128 z;
    z.v0 = a0 + b0;
    z.v64 = a64 + b64 + (z.v0 < a0);
    return z;
}

__device__ __forceinline__ uint128 sub128(uint64_t a64, uint64_t a0, uint64_t b64, uint64_t b0) {
    uint128 z;
    z.v0 = a0 - b0;
    z.v64 = a64 - b64 - (a0 < b0);
    return z;
}

__device__ __forceinline__ uint128 shortShiftLeft128(uint64_t a64, uint64_t a0, uint_fast8_t dist) {
    uint128 z;
    z.v64 = (a64 << dist) | (a0 >> ((0u - static_cast<unsigned int>(dist)) & 63u));
    z.v0 = a0 << dist;
    return z;
}

__device__ __forceinline__ uint128
shortShiftRightJam128(uint64_t a64, uint64_t a0, uint_fast8_t dist) {
    unsigned int negDist = (0u - static_cast<unsigned int>(dist)) & 63u;
    uint128 z;
    z.v64 = a64 >> dist;
    z.v0 = (a64 << negDist) | (a0 >> dist) | ((a0 << negDist) != 0ULL);
    return z;
}

__device__ __forceinline__ uint128 shiftRightJam128(uint64_t a64, uint64_t a0, uint_fast32_t dist) {
    uint128 z;
    if (dist < 64u) {
        unsigned int negDist = (0u - static_cast<unsigned int>(dist)) & 63u;
        z.v64 = a64 >> dist;
        z.v0 = (a64 << negDist) | (a0 >> dist) | ((a0 << negDist) != 0ULL);
    } else {
        z.v64 = 0ULL;
        z.v0 = (dist < 127u) ? ((a64 >> (dist & 63u)) |
                                (((a64 & ((uint64_t{1} << (dist & 63u)) - 1ULL)) | a0) != 0ULL))
                             : ((a64 | a0) != 0ULL);
    }
    return z;
}

__device__ __forceinline__ uint128 mul64To128(uint64_t a, uint64_t b) {
    return {a * b, __umul64hi(a, b)};
}

__device__ __forceinline__ exp16_sig64 normSubnormalF64Sig(uint64_t sig) {
    auto shiftDist = static_cast<int_fast8_t>(countLeadingZeros64(sig) - 11);
    return {static_cast<int_fast16_t>(1 - shiftDist), sig << shiftDist};
}

template <round_mode RM = round_mode::rn>
__device__ __forceinline__ uint64_t roundPackToF64(bool sign, int_fast16_t exp, uint64_t sig) {
    uint_fast16_t roundIncrement = 0x200u;
    if constexpr (RM == round_mode::rz) {
        roundIncrement = 0u;
    } else if constexpr (RM == round_mode::rd) {
        roundIncrement = sign ? 0x3FFu : 0u;
    } else if constexpr (RM == round_mode::ru) {
        roundIncrement = sign ? 0u : 0x3FFu;
    }
    auto roundBits = static_cast<uint_fast16_t>(sig & 0x3FFULL);
    if (0x7FDu <= static_cast<uint16_t>(exp)) {
        if (exp < 0) {
            sig = shiftRightJam64(sig, static_cast<uint_fast32_t>(-exp));
            exp = 0;
            roundBits = static_cast<uint_fast16_t>(sig & 0x3FFULL);
        } else if ((0x7FD < exp) || (0x8000000000000000ULL <= (sig + roundIncrement))) {
            return packToF64UI(sign, 0x7FF, 0ULL) - (roundIncrement == 0u ? 1ULL : 0ULL);
        }
    }
    sig = (sig + roundIncrement) >> 10;
    if constexpr (RM == round_mode::rn) {
        sig &= ~static_cast<uint64_t>((roundBits ^ 0x200u) == 0u);
    }
    if (sig == 0ULL) exp = 0;
    return packToF64UI(sign, exp, sig);
}

template <round_mode RM = round_mode::rn>
__device__ __forceinline__ uint64_t normRoundPackToF64(bool sign, int_fast16_t exp, uint64_t sig) {
    auto shiftDist = static_cast<int_fast8_t>(countLeadingZeros64(sig) - 1);
    exp = static_cast<int_fast16_t>(exp - shiftDist);
    if ((10 <= shiftDist) && (static_cast<unsigned int>(exp) < 0x7FDu)) {
        return packToF64UI(sign, sig ? exp : int_fast16_t{0}, sig << (shiftDist - 10));
    }
    return roundPackToF64<RM>(sign, exp, sig << shiftDist);
}

__device__ __forceinline__ uint16_t approxRecip1k0(int index) {
    switch (index) {
        case 0:
            return 0xFFC4u;
        case 1:
            return 0xF0BEu;
        case 2:
            return 0xE363u;
        case 3:
            return 0xD76Fu;
        case 4:
            return 0xCCADu;
        case 5:
            return 0xC2F0u;
        case 6:
            return 0xBA16u;
        case 7:
            return 0xB201u;
        case 8:
            return 0xAA97u;
        case 9:
            return 0xA3C6u;
        case 10:
            return 0x9D7Au;
        case 11:
            return 0x97A6u;
        case 12:
            return 0x923Cu;
        case 13:
            return 0x8D32u;
        case 14:
            return 0x887Eu;
        default:
            return 0x8417u;
    }
}

__device__ __forceinline__ uint16_t approxRecip1k1(int index) {
    switch (index) {
        case 0:
            return 0xF0F1u;
        case 1:
            return 0xD62Cu;
        case 2:
            return 0xBFA1u;
        case 3:
            return 0xAC77u;
        case 4:
            return 0x9C0Au;
        case 5:
            return 0x8DDBu;
        case 6:
            return 0x8185u;
        case 7:
            return 0x76BAu;
        case 8:
            return 0x6D3Bu;
        case 9:
            return 0x64D4u;
        case 10:
            return 0x5D5Cu;
        case 11:
            return 0x56B1u;
        case 12:
            return 0x50B6u;
        case 13:
            return 0x4B55u;
        case 14:
            return 0x4679u;
        default:
            return 0x4211u;
    }
}

__device__ __forceinline__ uint16_t approxRecipSqrt1k0(int index) {
    switch (index) {
        case 0:
            return 0xB4C9u;
        case 1:
            return 0xFFABu;
        case 2:
            return 0xAA7Du;
        case 3:
            return 0xF11Cu;
        case 4:
            return 0xA1C5u;
        case 5:
            return 0xE4C7u;
        case 6:
            return 0x9A43u;
        case 7:
            return 0xDA29u;
        case 8:
            return 0x93B5u;
        case 9:
            return 0xD0E5u;
        case 10:
            return 0x8DEDu;
        case 11:
            return 0xC8B7u;
        case 12:
            return 0x88C6u;
        case 13:
            return 0xC16Du;
        case 14:
            return 0x8424u;
        default:
            return 0xBAE1u;
    }
}

__device__ __forceinline__ uint16_t approxRecipSqrt1k1(int index) {
    switch (index) {
        case 0:
            return 0xA5A5u;
        case 1:
            return 0xEA42u;
        case 2:
            return 0x8C21u;
        case 3:
            return 0xC62Du;
        case 4:
            return 0x788Fu;
        case 5:
            return 0xAA7Fu;
        case 6:
            return 0x6928u;
        case 7:
            return 0x94B6u;
        case 8:
            return 0x5CC7u;
        case 9:
            return 0x8335u;
        case 10:
            return 0x52A6u;
        case 11:
            return 0x74E2u;
        case 12:
            return 0x4A3Eu;
        case 13:
            return 0x68FEu;
        case 14:
            return 0x432Bu;
        default:
            return 0x5EFDu;
    }
}

__device__ __forceinline__ uint32_t approxRecip32_1(uint32_t a) {
    int index = static_cast<int>((a >> 27) & 0xFu);
    auto eps = static_cast<uint16_t>(a >> 11);
    auto r0 = static_cast<uint16_t>(
        approxRecip1k0(index) - ((static_cast<uint32_t>(approxRecip1k1(index)) * eps) >> 20)
    );
    uint32_t sigma0 = ~static_cast<uint32_t>((static_cast<uint64_t>(r0) * a) >> 7);
    uint32_t r = (static_cast<uint32_t>(r0) << 16) +
                 static_cast<uint32_t>((static_cast<uint64_t>(r0) * sigma0) >> 24);
    auto sqrSigma0 = static_cast<uint32_t>((static_cast<uint64_t>(sigma0) * sigma0) >> 32);
    r += static_cast<uint32_t>((static_cast<uint64_t>(r) * sqrSigma0) >> 48);
    return r;
}

__device__ __forceinline__ uint32_t approxRecipSqrt32_1(unsigned int oddExpA, uint32_t a) {
    int index = static_cast<int>((a >> 27) & 0xEu) + static_cast<int>(oddExpA);
    auto eps = static_cast<uint16_t>(a >> 12);
    auto r0 = static_cast<uint16_t>(
        approxRecipSqrt1k0(index) - ((static_cast<uint32_t>(approxRecipSqrt1k1(index)) * eps) >> 20)
    );
    uint32_t ESqrR0 = static_cast<uint32_t>(r0) * static_cast<uint32_t>(r0);
    if (!oddExpA) ESqrR0 <<= 1;
    uint32_t sigma0 = ~static_cast<uint32_t>((static_cast<uint64_t>(ESqrR0) * a) >> 23);
    uint32_t r = (static_cast<uint32_t>(r0) << 16) +
                 static_cast<uint32_t>((static_cast<uint64_t>(r0) * sigma0) >> 25);
    auto sqrSigma0 = static_cast<uint32_t>((static_cast<uint64_t>(sigma0) * sigma0) >> 32);
    r += static_cast<uint32_t>(
        (static_cast<uint64_t>((r >> 1) + (r >> 3) - (static_cast<uint32_t>(r0) << 14)) *
         sqrSigma0) >>
        48
    );
    if ((r & 0x80000000u) == 0u) r = 0x80000000u;
    return r;
}

template <round_mode RM = round_mode::rn>
__device__ __forceinline__ uint64_t addMagsF64(uint64_t uiA, uint64_t uiB, bool signZ) {
    int_fast16_t expA = expF64UI(uiA);
    uint64_t sigA = fracF64UI(uiA);
    int_fast16_t expB = expF64UI(uiB);
    uint64_t sigB = fracF64UI(uiB);
    auto expDiff = static_cast<int_fast16_t>(expA - expB);
    int_fast16_t expZ;
    uint64_t sigZ;

    if (!expDiff) {
        if (!expA) return uiA + sigB;
        if (expA == 0x7FF) {
            if ((sigA | sigB) != 0ULL) return propagateNaNF64UI(uiA, uiB);
            return uiA;
        }
        expZ = expA;
        sigZ = (0x0020000000000000ULL + sigA + sigB) << 9;
    } else {
        sigA <<= 9;
        sigB <<= 9;
        if (expDiff < 0) {
            if (expB == 0x7FF) {
                if (sigB != 0ULL) return propagateNaNF64UI(uiA, uiB);
                return packToF64UI(signZ, 0x7FF, 0ULL);
            }
            expZ = expB;
            if (expA) {
                sigA += 0x2000000000000000ULL;
            } else {
                sigA <<= 1;
            }
            sigA = shiftRightJam64(sigA, static_cast<uint_fast32_t>(-expDiff));
        } else {
            if (expA == 0x7FF) {
                if (sigA != 0ULL) return propagateNaNF64UI(uiA, uiB);
                return uiA;
            }
            expZ = expA;
            if (expB) {
                sigB += 0x2000000000000000ULL;
            } else {
                sigB <<= 1;
            }
            sigB = shiftRightJam64(sigB, static_cast<uint_fast32_t>(expDiff));
        }
        sigZ = 0x2000000000000000ULL + sigA + sigB;
        if (sigZ < 0x4000000000000000ULL) {
            --expZ;
            sigZ <<= 1;
        }
    }
    return roundPackToF64<RM>(signZ, expZ, sigZ);
}

template <round_mode RM = round_mode::rn>
__device__ __forceinline__ uint64_t subMagsF64(uint64_t uiA, uint64_t uiB, bool signZ) {
    int_fast16_t expA = expF64UI(uiA);
    uint64_t sigA = fracF64UI(uiA);
    int_fast16_t expB = expF64UI(uiB);
    uint64_t sigB = fracF64UI(uiB);
    auto expDiff = static_cast<int_fast16_t>(expA - expB);

    if (!expDiff) {
        if (expA == 0x7FF) {
            if ((sigA | sigB) != 0ULL) return propagateNaNF64UI(uiA, uiB);
            return kDefaultNaNF64UI;
        }
        auto sigDiff = static_cast<int64_t>(sigA - sigB);
        if (!sigDiff) return (RM == round_mode::rd) ? 0x8000000000000000ULL : 0ULL;
        if (expA) --expA;
        if (sigDiff < 0) {
            signZ = !signZ;
            sigDiff = -sigDiff;
        }
        auto uDiff = static_cast<uint64_t>(sigDiff);
        auto shiftDist = static_cast<int_fast8_t>(countLeadingZeros64(uDiff) - 11);
        auto expZ = static_cast<int_fast16_t>(expA - shiftDist);
        if (expZ < 0) {
            shiftDist = static_cast<int_fast8_t>(expA);
            expZ = 0;
        }
        return packToF64UI(signZ, expZ, uDiff << shiftDist);
    }

    int_fast16_t expZ;
    uint64_t sigZ;
    sigA <<= 10;
    sigB <<= 10;
    if (expDiff < 0) {
        signZ = !signZ;
        if (expB == 0x7FF) {
            if (sigB != 0ULL) return propagateNaNF64UI(uiA, uiB);
            return packToF64UI(signZ, 0x7FF, 0ULL);
        }
        sigA += expA ? 0x4000000000000000ULL : sigA;
        sigA = shiftRightJam64(sigA, static_cast<uint_fast32_t>(-expDiff));
        sigB |= 0x4000000000000000ULL;
        expZ = expB;
        sigZ = sigB - sigA;
    } else {
        if (expA == 0x7FF) {
            if (sigA != 0ULL) return propagateNaNF64UI(uiA, uiB);
            return uiA;
        }
        sigB += expB ? 0x4000000000000000ULL : sigB;
        sigB = shiftRightJam64(sigB, static_cast<uint_fast32_t>(expDiff));
        sigA |= 0x4000000000000000ULL;
        expZ = expA;
        sigZ = sigA - sigB;
    }
    return normRoundPackToF64<RM>(signZ, static_cast<int_fast16_t>(expZ - 1), sigZ);
}

}  // namespace detail

// --- Pure-integer conversions & predicates (zero FP64 instructions) ---

FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t from_double(double x) noexcept {
    return static_cast<uint64_t>(__double_as_longlong(x));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE double to_double(uint64_t x) noexcept {
    return __longlong_as_double(static_cast<long long>(x));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t neg(uint64_t x) noexcept {
    return x ^ 0x8000000000000000ULL;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t abs(uint64_t x) noexcept {
    return x & 0x7FFFFFFFFFFFFFFFULL;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE bool is_finite(uint64_t x) noexcept {
    return ((x >> 52) & 0x7FFULL) < 0x7FFULL;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t order_key(uint64_t x) noexcept {
    return (x & 0x8000000000000000ULL) ? ~x : (x | 0x8000000000000000ULL);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE bool lt(uint64_t a, uint64_t b) noexcept {
    if (((a << 1) > 0xFFE0000000000000ULL) || ((b << 1) > 0xFFE0000000000000ULL)) return false;
    if (((a | b) << 1) == 0ULL) return false;
    return order_key(a) < order_key(b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE bool le(uint64_t a, uint64_t b) noexcept {
    if (((a << 1) > 0xFFE0000000000000ULL) || ((b << 1) > 0xFFE0000000000000ULL)) return false;
    if (((a | b) << 1) == 0ULL) return true;
    return order_key(a) <= order_key(b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE int sign(uint64_t x) noexcept {
    if (((x << 1) == 0ULL) || ((x << 1) > 0xFFE0000000000000ULL)) return 0;
    return (x >> 63) ? -1 : 1;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t from_int(int k) noexcept {
    if (k == 0) return 0ULL;
    uint64_t sign = (k < 0) ? 0x8000000000000000ULL : 0ULL;
    uint32_t mag = (k < 0) ? (0u - static_cast<uint32_t>(k)) : static_cast<uint32_t>(k);
    int lz = __clz(static_cast<int>(mag));
    auto exp = static_cast<uint64_t>(1023 + 31 - lz);
    uint64_t frac = (static_cast<uint64_t>(mag) << (lz + 21)) & 0x000FFFFFFFFFFFFFULL;
    return sign | (exp << 52) | frac;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE int to_int_trunc(uint64_t x) noexcept {
    bool sign = (x >> 63) != 0ULL;
    auto exp = static_cast<uint32_t>((x >> 52) & 0x7FFULL);
    if (exp < 1023u) return 0;
    if (exp >= 1054u) return sign ? INT_MIN : INT_MAX;
    uint64_t sig = (x & 0x000FFFFFFFFFFFFFULL) | 0x0010000000000000ULL;
    auto mag = static_cast<uint32_t>(sig >> (1075u - exp));
    return sign ? -static_cast<int>(mag) : static_cast<int>(mag);
}

// --- Inline cores (for bench-ops and ufp64_pure out-of-line fallbacks) ---

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t add_inline(uint64_t uiA, uint64_t uiB) noexcept {
    bool signA = detail::signF64UI(uiA);
    bool signB = detail::signF64UI(uiB);
    return (signA == signB) ? detail::addMagsF64<RM>(uiA, uiB, signA)
                            : detail::subMagsF64<RM>(uiA, uiB, signA);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t sub_inline(uint64_t uiA, uint64_t uiB) noexcept {
    bool signA = detail::signF64UI(uiA);
    bool signB = detail::signF64UI(uiB);
    return (signA == signB) ? detail::subMagsF64<RM>(uiA, uiB, signA)
                            : detail::addMagsF64<RM>(uiA, uiB, signA);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t mul_inline(uint64_t uiA, uint64_t uiB) noexcept {
    bool signA = detail::signF64UI(uiA);
    int_fast16_t expA = detail::expF64UI(uiA);
    uint64_t sigA = detail::fracF64UI(uiA);
    bool signB = detail::signF64UI(uiB);
    int_fast16_t expB = detail::expF64UI(uiB);
    uint64_t sigB = detail::fracF64UI(uiB);
    bool signZ = signA ^ signB;

    if (expA == 0x7FF) {
        if (sigA || ((expB == 0x7FF) && sigB)) return detail::propagateNaNF64UI(uiA, uiB);
        if ((static_cast<uint64_t>(expB) | sigB) == 0ULL) return detail::kDefaultNaNF64UI;
        return detail::packToF64UI(signZ, 0x7FF, 0ULL);
    }
    if (expB == 0x7FF) {
        if (sigB) return detail::propagateNaNF64UI(uiA, uiB);
        if ((static_cast<uint64_t>(expA) | sigA) == 0ULL) return detail::kDefaultNaNF64UI;
        return detail::packToF64UI(signZ, 0x7FF, 0ULL);
    }
    if (!expA) {
        if (!sigA) return detail::packToF64UI(signZ, 0, 0ULL);
        auto norm = detail::normSubnormalF64Sig(sigA);
        expA = norm.exp;
        sigA = norm.sig;
    }
    if (!expB) {
        if (!sigB) return detail::packToF64UI(signZ, 0, 0ULL);
        auto norm = detail::normSubnormalF64Sig(sigB);
        expB = norm.exp;
        sigB = norm.sig;
    }

    auto expZ = static_cast<int_fast16_t>(expA + expB - 0x3FF);
    sigA = (sigA | 0x0010000000000000ULL) << 10;
    sigB = (sigB | 0x0010000000000000ULL) << 11;
    detail::uint128 sig128Z = detail::mul64To128(sigA, sigB);
    uint64_t sigZ = sig128Z.v64 | (sig128Z.v0 != 0ULL);
    if (sigZ < 0x4000000000000000ULL) {
        --expZ;
        sigZ <<= 1;
    }
    return detail::roundPackToF64<RM>(signZ, expZ, sigZ);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t
fma_inline(uint64_t uiA, uint64_t uiB, uint64_t uiC) noexcept {
    bool signA = detail::signF64UI(uiA);
    int_fast16_t expA = detail::expF64UI(uiA);
    uint64_t sigA = detail::fracF64UI(uiA);
    bool signB = detail::signF64UI(uiB);
    int_fast16_t expB = detail::expF64UI(uiB);
    uint64_t sigB = detail::fracF64UI(uiB);
    bool signC = detail::signF64UI(uiC);
    int_fast16_t expC = detail::expF64UI(uiC);
    uint64_t sigC = detail::fracF64UI(uiC);
    bool signZ = signA ^ signB;

    if (expA == 0x7FF) {
        if (sigA || ((expB == 0x7FF) && sigB)) {
            uint64_t uiZ = detail::propagateNaNF64UI(uiA, uiB);
            return detail::propagateNaNF64UI(uiZ, uiC);
        }
        uint64_t magBits = static_cast<uint64_t>(expB) | sigB;
        if (magBits) {
            uint64_t uiZ = detail::packToF64UI(signZ, 0x7FF, 0ULL);
            if (expC != 0x7FF) return uiZ;
            if (sigC) return detail::propagateNaNF64UI(uiZ, uiC);
            if (signZ == signC) return uiZ;
        }
        return detail::propagateNaNF64UI(detail::kDefaultNaNF64UI, uiC);
    }
    if (expB == 0x7FF) {
        if (sigB) {
            uint64_t uiZ = detail::propagateNaNF64UI(uiA, uiB);
            return detail::propagateNaNF64UI(uiZ, uiC);
        }
        uint64_t magBits = static_cast<uint64_t>(expA) | sigA;
        if (magBits) {
            uint64_t uiZ = detail::packToF64UI(signZ, 0x7FF, 0ULL);
            if (expC != 0x7FF) return uiZ;
            if (sigC) return detail::propagateNaNF64UI(uiZ, uiC);
            if (signZ == signC) return uiZ;
        }
        return detail::propagateNaNF64UI(detail::kDefaultNaNF64UI, uiC);
    }
    if (expC == 0x7FF) {
        if (sigC) return detail::propagateNaNF64UI(0ULL, uiC);
        return uiC;
    }

    if (!expA) {
        if (!sigA) {
            if (((static_cast<uint64_t>(expC) | sigC) == 0ULL) && (signZ != signC)) {
                return (RM == round_mode::rd) ? 0x8000000000000000ULL : 0ULL;
            }
            return uiC;
        }
        auto norm = detail::normSubnormalF64Sig(sigA);
        expA = norm.exp;
        sigA = norm.sig;
    }
    if (!expB) {
        if (!sigB) {
            if (((static_cast<uint64_t>(expC) | sigC) == 0ULL) && (signZ != signC)) {
                return (RM == round_mode::rd) ? 0x8000000000000000ULL : 0ULL;
            }
            return uiC;
        }
        auto norm = detail::normSubnormalF64Sig(sigB);
        expB = norm.exp;
        sigB = norm.sig;
    }

    auto expZ = static_cast<int_fast16_t>(expA + expB - 0x3FE);
    sigA = (sigA | 0x0010000000000000ULL) << 10;
    sigB = (sigB | 0x0010000000000000ULL) << 10;
    detail::uint128 sig128Z = detail::mul64To128(sigA, sigB);
    if (sig128Z.v64 < 0x2000000000000000ULL) {
        --expZ;
        sig128Z = detail::add128(sig128Z.v64, sig128Z.v0, sig128Z.v64, sig128Z.v0);
    }
    if (!expC) {
        if (!sigC) {
            --expZ;
            uint64_t sigZ = (sig128Z.v64 << 1) | (sig128Z.v0 != 0ULL);
            return detail::roundPackToF64<RM>(signZ, expZ, sigZ);
        }
        auto norm = detail::normSubnormalF64Sig(sigC);
        expC = norm.exp;
        sigC = norm.sig;
    }
    sigC = (sigC | 0x0010000000000000ULL) << 9;

    auto expDiff = static_cast<int_fast16_t>(expZ - expC);
    detail::uint128 sig128C{0ULL, 0ULL};
    if (expDiff < 0) {
        expZ = expC;
        if ((signZ == signC) || (expDiff < -1)) {
            sig128Z.v64 =
                detail::shiftRightJam64(sig128Z.v64, static_cast<uint_fast32_t>(-expDiff));
        } else {
            sig128Z = detail::shortShiftRightJam128(sig128Z.v64, sig128Z.v0, 1);
        }
    } else if (expDiff) {
        sig128C = detail::shiftRightJam128(sigC, 0ULL, static_cast<uint_fast32_t>(expDiff));
    }

    uint64_t sigZ;
    if (signZ == signC) {
        if (expDiff <= 0) {
            sigZ = (sigC + sig128Z.v64) | (sig128Z.v0 != 0ULL);
        } else {
            sig128Z = detail::add128(sig128Z.v64, sig128Z.v0, sig128C.v64, sig128C.v0);
            sigZ = sig128Z.v64 | (sig128Z.v0 != 0ULL);
        }
        if (sigZ < 0x4000000000000000ULL) {
            --expZ;
            sigZ <<= 1;
        }
    } else {
        if (expDiff < 0) {
            signZ = signC;
            sig128Z = detail::sub128(sigC, 0ULL, sig128Z.v64, sig128Z.v0);
        } else if (!expDiff) {
            sig128Z.v64 = sig128Z.v64 - sigC;
            if ((sig128Z.v64 | sig128Z.v0) == 0ULL) {
                return (RM == round_mode::rd) ? 0x8000000000000000ULL : 0ULL;
            }
            if ((sig128Z.v64 & 0x8000000000000000ULL) != 0ULL) {
                signZ = !signZ;
                sig128Z = detail::sub128(0ULL, 0ULL, sig128Z.v64, sig128Z.v0);
            }
        } else {
            sig128Z = detail::sub128(sig128Z.v64, sig128Z.v0, sig128C.v64, sig128C.v0);
        }
        if (!sig128Z.v64) {
            expZ = static_cast<int_fast16_t>(expZ - 64);
            sig128Z.v64 = sig128Z.v0;
            sig128Z.v0 = 0ULL;
        }
        auto shiftDist = static_cast<int_fast8_t>(detail::countLeadingZeros64(sig128Z.v64) - 1);
        expZ = static_cast<int_fast16_t>(expZ - shiftDist);
        if (shiftDist < 0) {
            sigZ = detail::shortShiftRightJam64(sig128Z.v64, static_cast<uint_fast8_t>(-shiftDist));
        } else {
            sig128Z = detail::shortShiftLeft128(
                sig128Z.v64, sig128Z.v0, static_cast<uint_fast8_t>(shiftDist)
            );
            sigZ = sig128Z.v64;
        }
        sigZ |= (sig128Z.v0 != 0ULL);
    }
    return detail::roundPackToF64<RM>(signZ, expZ, sigZ);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t div_inline(uint64_t uiA, uint64_t uiB) noexcept {
    bool signA = detail::signF64UI(uiA);
    int_fast16_t expA = detail::expF64UI(uiA);
    uint64_t sigA = detail::fracF64UI(uiA);
    bool signB = detail::signF64UI(uiB);
    int_fast16_t expB = detail::expF64UI(uiB);
    uint64_t sigB = detail::fracF64UI(uiB);
    bool signZ = signA ^ signB;

    if (expA == 0x7FF) {
        if (sigA) return detail::propagateNaNF64UI(uiA, uiB);
        if (expB == 0x7FF) {
            if (sigB) return detail::propagateNaNF64UI(uiA, uiB);
            return detail::kDefaultNaNF64UI;
        }
        return detail::packToF64UI(signZ, 0x7FF, 0ULL);
    }
    if (expB == 0x7FF) {
        if (sigB) return detail::propagateNaNF64UI(uiA, uiB);
        return detail::packToF64UI(signZ, 0, 0ULL);
    }
    if (!expB) {
        if (!sigB) {
            if ((static_cast<uint64_t>(expA) | sigA) == 0ULL) return detail::kDefaultNaNF64UI;
            return detail::packToF64UI(signZ, 0x7FF, 0ULL);
        }
        auto norm = detail::normSubnormalF64Sig(sigB);
        expB = norm.exp;
        sigB = norm.sig;
    }
    if (!expA) {
        if (!sigA) return detail::packToF64UI(signZ, 0, 0ULL);
        auto norm = detail::normSubnormalF64Sig(sigA);
        expA = norm.exp;
        sigA = norm.sig;
    }

    auto expZ = static_cast<int_fast16_t>(expA - expB + 0x3FE);
    sigA |= 0x0010000000000000ULL;
    sigB |= 0x0010000000000000ULL;
    if (sigA < sigB) {
        --expZ;
        sigA <<= 11;
    } else {
        sigA <<= 10;
    }
    sigB <<= 11;
    uint32_t recip32 = detail::approxRecip32_1(static_cast<uint32_t>(sigB >> 32)) - 2u;
    auto sig32Z = static_cast<uint32_t>(
        (static_cast<uint64_t>(static_cast<uint32_t>(sigA >> 32)) * recip32) >> 32
    );
    uint32_t doubleTerm = sig32Z << 1;
    uint64_t rem =
        ((sigA - static_cast<uint64_t>(doubleTerm) * static_cast<uint32_t>(sigB >> 32)) << 28) -
        static_cast<uint64_t>(doubleTerm) * (static_cast<uint32_t>(sigB) >> 4);
    uint32_t q = static_cast<uint32_t>(
                     (static_cast<uint64_t>(static_cast<uint32_t>(rem >> 32)) * recip32) >> 32
                 ) +
                 4u;
    uint64_t sigZ = (static_cast<uint64_t>(sig32Z) << 32) + (static_cast<uint64_t>(q) << 4);
    if ((sigZ & 0x1FFULL) < (4u << 4)) {
        q &= ~7u;
        sigZ &= ~uint64_t{0x7F};
        doubleTerm = q << 1;
        rem =
            ((rem - static_cast<uint64_t>(doubleTerm) * static_cast<uint32_t>(sigB >> 32)) << 28) -
            static_cast<uint64_t>(doubleTerm) * (static_cast<uint32_t>(sigB) >> 4);
        if ((rem & 0x8000000000000000ULL) != 0ULL) {
            sigZ -= 1u << 7;
        } else if (rem != 0ULL) {
            sigZ |= 1ULL;
        }
    }
    return detail::roundPackToF64<RM>(signZ, expZ, sigZ);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t sqrt_inline(uint64_t uiA) noexcept {
    bool signA = detail::signF64UI(uiA);
    int_fast16_t expA = detail::expF64UI(uiA);
    uint64_t sigA = detail::fracF64UI(uiA);

    if (expA == 0x7FF) {
        if (sigA) return detail::propagateNaNF64UI(uiA, 0ULL);
        if (!signA) return uiA;
        return detail::kDefaultNaNF64UI;
    }
    if (signA) {
        if ((static_cast<uint64_t>(expA) | sigA) == 0ULL) return uiA;
        return detail::kDefaultNaNF64UI;
    }
    if (!expA) {
        if (!sigA) return uiA;
        auto norm = detail::normSubnormalF64Sig(sigA);
        expA = norm.exp;
        sigA = norm.sig;
    }

    auto expZ = static_cast<int_fast16_t>(((expA - 0x3FF) >> 1) + 0x3FE);
    expA &= 1;
    sigA |= 0x0010000000000000ULL;
    auto sig32A = static_cast<uint32_t>(sigA >> 21);
    uint32_t recipSqrt32 = detail::approxRecipSqrt32_1(static_cast<unsigned int>(expA), sig32A);
    auto sig32Z = static_cast<uint32_t>((static_cast<uint64_t>(sig32A) * recipSqrt32) >> 32);
    if (expA) {
        sigA <<= 8;
        sig32Z >>= 1;
    } else {
        sigA <<= 9;
    }
    uint64_t rem = sigA - static_cast<uint64_t>(sig32Z) * static_cast<uint64_t>(sig32Z);
    auto q = static_cast<uint32_t>(
        (static_cast<uint64_t>(static_cast<uint32_t>(rem >> 2)) * recipSqrt32) >> 32
    );
    uint64_t sigZ =
        ((static_cast<uint64_t>(sig32Z) << 32) | (1ULL << 5)) + (static_cast<uint64_t>(q) << 3);
    if ((sigZ & 0x1FFULL) < 0x22ULL) {
        sigZ &= ~uint64_t{0x3F};
        uint64_t shiftedSigZ = sigZ >> 6;
        rem = (sigA << 52) - shiftedSigZ * shiftedSigZ;
        if ((rem & 0x8000000000000000ULL) != 0ULL) {
            --sigZ;
        } else if (rem != 0ULL) {
            sigZ |= 1ULL;
        }
    }
    return detail::roundPackToF64<RM>(false, expZ, sigZ);
}

// --- Out-of-line wrappers (keep large application kernels compact in L1I) ---

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE uint64_t add(uint64_t a, uint64_t b) noexcept {
    return add_inline<RM>(a, b);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE uint64_t sub(uint64_t a, uint64_t b) noexcept {
    return sub_inline<RM>(a, b);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE uint64_t mul(uint64_t a, uint64_t b) noexcept {
    return mul_inline<RM>(a, b);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE uint64_t
fma(uint64_t a, uint64_t b, uint64_t c) noexcept {
    return fma_inline<RM>(a, b, c);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE uint64_t div(uint64_t a, uint64_t b) noexcept {
    return div_inline<RM>(a, b);
}

template <round_mode RM = round_mode::rn>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE uint64_t sqrt(uint64_t a) noexcept {
    return sqrt_inline<RM>(a);
}

}  // namespace fp64_emu::softfloat

#endif  // FP64_EMU_DETAIL_SOFTFLOAT_F64_CUH
