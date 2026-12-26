#pragma once

// Faithful CUDA __device__ port of Mesa src/compiler/glsl/float64.glsl (add, mul, sqrt).
//
// Upstream: https://gitlab.freedesktop.org/mesa/mesa/-/blob/main/src/compiler/glsl/float64.glsl
// Commit:   bd5b39bee6a1b95ea93b472db203a04928d9e6e6
//
// Mesa float64.glsl does not implement fused multiply-add (__fmad64 is unfused
// __fadd64(__fmul64(a, b), c)) or division, so only __fadd64, __fsub64, __fneg64, __fmul64,
// and __fsqrt64 are ported here.
//
// GLSL builtins translated directly to CUDA:
//   uint -> uint32_t, uvec2 -> uint2, out T -> T&
//   packUint2x32 / unpackUint2x32 -> 64-bit shift/mask
//   umulExtended -> 32x32->64 unsigned multiply
//   findMSB -> (x == 0u) ? -1 : (31 - __clz(x))
//   mix(a, b, c) -> c ? b : a
//
// Three upstream RNE rounding bugs (commit bd5b39be) are patched below:
//   - line 428: `z2 = mix(z2, a1, (count == 32));` (clobbers sticky bit from a2 != 0u at count ==
//   32,
//               e.g. 0x815000007fffffff * 0x3cb0000000000001 -> 0x8000000000100000 vs ...100001)
//               -> preserve `orig_a2 != 0u` in sticky bit
//   - line 535: `increment = zFrac2 < 0u;` (unsigned compare; never rounds subnormals up)
//               -> `static_cast<int>(zFrac2) < 0`
//   - line 549: `zFrac1 &= ~((zFrac2 + uint(zFrac2 == 0u)) & uint(roundNearestEven));`
//               (clears LSB on odd sticky words >= 0x80000001u and misses ties at 0x80000000u,
//                e.g. 0xb244479f9fffffff * 0x4f9c778729800000 -> 0xc1f20a6bae114e02 vs ...e03)
//               -> `zFrac1 &= ~static_cast<uint>(zFrac2 == 0x80000000u);`
//
// ============================================================================
// The implementations contained in this file are heavily based on the
// implementations found in the Berkeley SoftFloat library. As such, they are
// licensed under the same 3-clause BSD license:
//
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

#include <cuda_runtime.h>
#include <cstdint>

namespace fp64_emu::mesa_f64 {

namespace glsl {

using uint = uint32_t;

__device__ __forceinline__ uint2 unpackUint2x32(uint64_t x) {
    return {static_cast<uint32_t>(x), static_cast<uint32_t>(x >> 32)};
}

__device__ __forceinline__ uint64_t packUint2x32(uint2 v) {
    return (static_cast<uint64_t>(v.y) << 32) | static_cast<uint64_t>(v.x);
}

__device__ __forceinline__ void umulExtended(uint a, uint b, uint& msb, uint& lsb) {
    uint64_t p = static_cast<uint64_t>(a) * static_cast<uint64_t>(b);
    lsb = static_cast<uint>(p);
    msb = static_cast<uint>(p >> 32);
}

__device__ __forceinline__ int findMSB(uint x) {
    return (x == 0u) ? -1 : (31 - __clz(static_cast<int>(x)));
}

template <typename T>
__device__ __forceinline__ T mix(T x, T y, bool a) {
    return a ? y : x;
}

__device__ __forceinline__ int iabs(int x) {
    return (x < 0) ? -x : x;
}

__device__ __forceinline__ uint64_t fneg64(uint64_t a_bits) {
    uint2 a = unpackUint2x32(a_bits);
    a.y ^= (1u << 31);
    return packUint2x32(a);
}

__device__ __forceinline__ bool is_nan(uint64_t a_bits) {
    uint2 a = unpackUint2x32(a_bits);
    return (0xFFE00000u <= (a.y << 1)) && ((a.x != 0u) || ((a.y & 0x000FFFFFu) != 0u));
}

__device__ __forceinline__ uint extractFloat64FracLo(uint64_t a) {
    return unpackUint2x32(a).x;
}

__device__ __forceinline__ uint extractFloat64FracHi(uint64_t a) {
    return unpackUint2x32(a).y & 0x000FFFFFu;
}

__device__ __forceinline__ int extractFloat64Exp(uint64_t a_bits) {
    uint2 a = unpackUint2x32(a_bits);
    return static_cast<int>((a.y >> 20) & 0x7FFu);
}

__device__ __forceinline__ uint extractFloat64Sign(uint64_t a) {
    return unpackUint2x32(a).y & 0x80000000u;
}

__device__ __forceinline__ void
add64(uint a0, uint a1, uint b0, uint b1, uint& z0Ptr, uint& z1Ptr) {
    uint z1 = a1 + b1;
    z1Ptr = z1;
    z0Ptr = a0 + b0 + static_cast<uint>(z1 < a1);
}

__device__ __forceinline__ void
sub64(uint a0, uint a1, uint b0, uint b1, uint& z0Ptr, uint& z1Ptr) {
    z1Ptr = a1 - b1;
    z0Ptr = a0 - b0 - static_cast<uint>(a1 < b1);
}

__device__ __forceinline__ void
shift64RightJamming(uint a0, uint a1, int count, uint& z0Ptr, uint& z1Ptr) {
    uint z0;
    uint z1;
    int negCount = (-count) & 31;

    z0 = mix(0u, a0, count == 0);
    z0 = mix(z0, (a0 >> count), count < 32);

    z1 = static_cast<uint>((a0 | a1) != 0u);  // count >= 64
    uint z1_lt64 = (a0 >> (count & 31)) | static_cast<uint>(((a0 << negCount) | a1) != 0u);
    z1 = mix(z1, z1_lt64, count < 64);
    z1 = mix(z1, (a0 | static_cast<uint>(a1 != 0u)), count == 32);
    uint z1_lt32 = (a0 << negCount) | (a1 >> count) | static_cast<uint>((a1 << negCount) != 0u);
    z1 = mix(z1, z1_lt32, count < 32);
    z1 = mix(z1, a1, count == 0);
    z1Ptr = z1;
    z0Ptr = z0;
}

__device__ __forceinline__ void shift64ExtraRightJamming(
    uint a0,
    uint a1,
    uint a2,
    int count,
    uint& z0Ptr,
    uint& z1Ptr,
    uint& z2Ptr
) {
    uint z0 = 0u;
    uint z1;
    uint z2;
    int negCount = (-count) & 31;

    z2 = mix(static_cast<uint>(a0 != 0u), a0, count == 64);
    z2 = mix(z2, a0 << negCount, count < 64);
    z2 = mix(z2, a1 << negCount, count < 32);

    z1 = mix(0u, (a0 >> (count & 31)), count < 64);
    z1 = mix(z1, (a0 << negCount) | (a1 >> count), count < 32);

    uint orig_a2 = a2;
    a2 = mix(a2 | a1, a2, count < 32);
    z0 = mix(z0, a0 >> count, count < 32);
    z2 |= static_cast<uint>(a2 != 0u);

    z0 = mix(z0, 0u, (count == 32));
    z1 = mix(z1, a0, (count == 32));
    // Patched from upstream line 428 (`z2 = mix(z2, a1, (count == 32));`, drops orig_a2 != 0u).
    z2 = mix(z2, a1 | static_cast<uint>(orig_a2 != 0u), (count == 32));
    z0 = mix(z0, a0, (count == 0));
    z1 = mix(z1, a1, (count == 0));
    z2 = mix(z2, a2, (count == 0));
    z2Ptr = z2;
    z1Ptr = z1;
    z0Ptr = z0;
}

__device__ __forceinline__ void
shortShift64Left(uint a0, uint a1, int count, uint& z0Ptr, uint& z1Ptr) {
    z1Ptr = a1 << count;
    z0Ptr = mix((a0 << count) | (a1 >> ((-count) & 31)), a0, count == 0);
}

__device__ __forceinline__ uint64_t packFloat64(uint zSign, int zExp, uint zFrac0, uint zFrac1) {
    uint2 z;
    z.y = zSign + (static_cast<uint>(zExp) << 20) + zFrac0;
    z.x = zFrac1;
    return packUint2x32(z);
}

__device__ __forceinline__ uint64_t
roundAndPackFloat64(uint zSign, int zExp, uint zFrac0, uint zFrac1, uint zFrac2) {
    bool increment = static_cast<int>(zFrac2) < 0;
    if (0x7FD <= zExp) {
        if ((0x7FD < zExp) ||
            ((zExp == 0x7FD) && (0x001FFFFFu == zFrac0 && 0xFFFFFFFFu == zFrac1) && increment)) {
            return packFloat64(zSign, 0x7FF, 0u, 0u);
        }
    }

    if (zExp < 0) {
        shift64ExtraRightJamming(zFrac0, zFrac1, zFrac2, -zExp, zFrac0, zFrac1, zFrac2);
        zExp = 0;
        // Patched from upstream line 535 (`zFrac2 < 0u`, always false on unsigned uint).
        increment = static_cast<int>(zFrac2) < 0;
    }

    if (increment) {
        add64(zFrac0, zFrac1, 0u, 1u, zFrac0, zFrac1);
        // Patched from upstream line 549 (`(zFrac2 + uint(zFrac2 == 0u)) &
        // uint(roundNearestEven)`).
        zFrac1 &= ~static_cast<uint>(zFrac2 == 0x80000000u);
    } else {
        zExp = mix(zExp, 0, (zFrac0 | zFrac1) == 0u);
    }
    return packFloat64(zSign, zExp, zFrac0, zFrac1);
}

__device__ __forceinline__ int countLeadingZeros32(uint a) {
    return 31 - findMSB(a);
}

__device__ __forceinline__ uint64_t
normalizeRoundAndPackFloat64(uint zSign, int zExp, uint zFrac0, uint zFrac1) {
    int shiftCount;
    uint zFrac2;

    if (zFrac0 == 0u) {
        zExp -= 32;
        zFrac0 = zFrac1;
        zFrac1 = 0u;
    }

    shiftCount = countLeadingZeros32(zFrac0) - 11;
    if (0 <= shiftCount) {
        zFrac2 = 0u;
        shortShift64Left(zFrac0, zFrac1, shiftCount, zFrac0, zFrac1);
    } else {
        shift64ExtraRightJamming(zFrac0, zFrac1, 0u, -shiftCount, zFrac0, zFrac1, zFrac2);
    }
    zExp -= shiftCount;
    return roundAndPackFloat64(zSign, zExp, zFrac0, zFrac1, zFrac2);
}

__device__ __forceinline__ uint64_t propagateFloat64NaN(uint64_t a_bits, uint64_t b_bits) {
    // Upstream RELAXED_NAN_PROPAGATION path.
    uint2 a = unpackUint2x32(a_bits);
    uint2 b = unpackUint2x32(b_bits);
    return packUint2x32(uint2{a.x | b.x, a.y | b.y});
}

#define MESA_F64_EXCHANGE(a, b) \
    do {                        \
        (a) ^= (b);             \
        (b) ^= (a);             \
        (a) ^= (b);             \
    } while (false)

__device__ __forceinline__ uint64_t fadd64(uint64_t a, uint64_t b) {
    uint aSign = extractFloat64Sign(a);
    uint bSign = extractFloat64Sign(b);
    uint aFracLo = extractFloat64FracLo(a);
    uint aFracHi = extractFloat64FracHi(a);
    uint bFracLo = extractFloat64FracLo(b);
    uint bFracHi = extractFloat64FracHi(b);
    int aExp = extractFloat64Exp(a);
    int bExp = extractFloat64Exp(b);
    int expDiff = aExp - bExp;
    if (aSign == bSign) {
        uint zFrac0;
        uint zFrac1;
        uint zFrac2;
        int zExp;

        if (expDiff == 0) {
            if (aExp == 0x7FF) {
                bool propagate = ((aFracHi | bFracHi) | (aFracLo | bFracLo)) != 0u;
                return mix(a, propagateFloat64NaN(a, b), propagate);
            }
            add64(aFracHi, aFracLo, bFracHi, bFracLo, zFrac0, zFrac1);
            if (aExp == 0) return packFloat64(aSign, 0, zFrac0, zFrac1);
            zFrac2 = 0u;
            zFrac0 |= 0x00200000u;
            zExp = aExp;
            shift64ExtraRightJamming(zFrac0, zFrac1, zFrac2, 1, zFrac0, zFrac1, zFrac2);
        } else {
            if (expDiff < 0) {
                MESA_F64_EXCHANGE(aFracHi, bFracHi);
                MESA_F64_EXCHANGE(aFracLo, bFracLo);
                MESA_F64_EXCHANGE(aExp, bExp);
            }

            if (aExp == 0x7FF) {
                bool propagate = (aFracHi | aFracLo) != 0u;
                return mix(packFloat64(aSign, 0x7ff, 0u, 0u), propagateFloat64NaN(a, b), propagate);
            }

            expDiff = mix(iabs(expDiff), iabs(expDiff) - 1, bExp == 0);
            bFracHi = mix(bFracHi | 0x00100000u, bFracHi, bExp == 0);
            shift64ExtraRightJamming(bFracHi, bFracLo, 0u, expDiff, bFracHi, bFracLo, zFrac2);
            zExp = aExp;

            aFracHi |= 0x00100000u;
            add64(aFracHi, aFracLo, bFracHi, bFracLo, zFrac0, zFrac1);
            --zExp;
            if (!(zFrac0 < 0x00200000u)) {
                shift64ExtraRightJamming(zFrac0, zFrac1, zFrac2, 1, zFrac0, zFrac1, zFrac2);
                ++zExp;
            }
        }
        return roundAndPackFloat64(aSign, zExp, zFrac0, zFrac1, zFrac2);
    } else {
        int zExp;

        shortShift64Left(aFracHi, aFracLo, 10, aFracHi, aFracLo);
        shortShift64Left(bFracHi, bFracLo, 10, bFracHi, bFracLo);
        if (expDiff != 0) {
            uint zFrac0;
            uint zFrac1;

            if (expDiff < 0) {
                MESA_F64_EXCHANGE(aFracHi, bFracHi);
                MESA_F64_EXCHANGE(aFracLo, bFracLo);
                MESA_F64_EXCHANGE(aExp, bExp);
                aSign ^= 0x80000000u;
            }

            if (aExp == 0x7FF) {
                bool propagate = (aFracHi | aFracLo) != 0u;
                return mix(packFloat64(aSign, 0x7ff, 0u, 0u), propagateFloat64NaN(a, b), propagate);
            }

            expDiff = mix(iabs(expDiff), iabs(expDiff) - 1, bExp == 0);
            bFracHi = mix(bFracHi | 0x40000000u, bFracHi, bExp == 0);
            shift64RightJamming(bFracHi, bFracLo, expDiff, bFracHi, bFracLo);
            aFracHi |= 0x40000000u;
            sub64(aFracHi, aFracLo, bFracHi, bFracLo, zFrac0, zFrac1);
            zExp = aExp;
            --zExp;
            return normalizeRoundAndPackFloat64(aSign, zExp - 10, zFrac0, zFrac1);
        }
        if (aExp == 0x7FF) {
            bool propagate = ((aFracHi | bFracHi) | (aFracLo | bFracLo)) != 0u;
            return mix(uint64_t{0xFFFFFFFFFFFFFFFFULL}, propagateFloat64NaN(a, b), propagate);
        }
        bExp = mix(bExp, 1, aExp == 0);
        aExp = mix(aExp, 1, aExp == 0);

        uint zFrac0;
        uint zFrac1;
        uint sign_of_difference = 0u;
        if (bFracHi < aFracHi || (aFracHi == bFracHi && bFracLo <= aFracLo)) {
            sub64(aFracHi, aFracLo, bFracHi, bFracLo, zFrac0, zFrac1);
        } else {
            sub64(bFracHi, bFracLo, aFracHi, aFracLo, zFrac0, zFrac1);
            sign_of_difference = 0x80000000u;
        }
        zExp = mix(bExp, aExp, sign_of_difference == 0u);
        aSign ^= sign_of_difference;
        uint64_t retval_0 = packFloat64(0u, 0, 0u, 0u);
        uint64_t retval_1 = normalizeRoundAndPackFloat64(aSign, zExp - 11, zFrac0, zFrac1);
        return mix(retval_0, retval_1, zFrac0 != 0u || zFrac1 != 0u);
    }
}

#undef MESA_F64_EXCHANGE

__device__ __forceinline__ void
mul64To128(uint a0, uint a1, uint b0, uint b1, uint& z0Ptr, uint& z1Ptr, uint& z2Ptr, uint& z3Ptr) {
    uint z0 = 0u;
    uint z1 = 0u;
    uint z2 = 0u;
    uint z3 = 0u;
    uint more1 = 0u;
    uint more2 = 0u;

    umulExtended(a1, b1, z2, z3);
    umulExtended(a1, b0, z1, more2);
    add64(z1, more2, 0u, z2, z1, z2);
    umulExtended(a0, b0, z0, more1);
    add64(z0, more1, 0u, z1, z0, z1);
    umulExtended(a0, b1, more1, more2);
    add64(more1, more2, 0u, z2, more1, z2);
    add64(z0, z1, 0u, more1, z0, z1);
    z3Ptr = z3;
    z2Ptr = z2;
    z1Ptr = z1;
    z0Ptr = z0;
}

__device__ __forceinline__ void normalizeFloat64Subnormal(
    uint aFrac0,
    uint aFrac1,
    int& zExpPtr,
    uint& zFrac0Ptr,
    uint& zFrac1Ptr
) {
    int shiftCount = countLeadingZeros32(mix(aFrac0, aFrac1, aFrac0 == 0u)) - 11;
    zExpPtr = mix(1 - shiftCount, -shiftCount - 31, aFrac0 == 0u);

    uint temp_zfrac0 = mix(aFrac1 << shiftCount, aFrac1 >> (-shiftCount), shiftCount < 0);
    uint temp_zfrac1 = mix(0u, aFrac1 << (shiftCount & 31), shiftCount < 0);

    shortShift64Left(aFrac0, aFrac1, shiftCount, zFrac0Ptr, zFrac1Ptr);

    zFrac0Ptr = mix(zFrac0Ptr, temp_zfrac0, aFrac0 == 0u);
    zFrac1Ptr = mix(zFrac1Ptr, temp_zfrac1, aFrac0 == 0u);
}

__device__ __forceinline__ uint64_t fmul64(uint64_t a, uint64_t b) {
    uint zFrac0 = 0u;
    uint zFrac1 = 0u;
    uint zFrac2 = 0u;
    uint zFrac3 = 0u;
    int zExp;

    uint aFracLo = extractFloat64FracLo(a);
    uint aFracHi = extractFloat64FracHi(a);
    uint bFracLo = extractFloat64FracLo(b);
    uint bFracHi = extractFloat64FracHi(b);
    int aExp = extractFloat64Exp(a);
    uint aSign = extractFloat64Sign(a);
    int bExp = extractFloat64Exp(b);
    uint bSign = extractFloat64Sign(b);
    uint zSign = aSign ^ bSign;
    if (aExp == 0x7FF) {
        if (((aFracHi | aFracLo) != 0u) || ((bExp == 0x7FF) && ((bFracHi | bFracLo) != 0u))) {
            return propagateFloat64NaN(a, b);
        }
        if ((static_cast<uint>(bExp) | bFracHi | bFracLo) == 0u) return 0xFFFFFFFFFFFFFFFFULL;
        return packFloat64(zSign, 0x7FF, 0u, 0u);
    }
    if (bExp == 0x7FF) {
        if ((bFracHi | bFracLo) != 0u) return b;
        if ((static_cast<uint>(aExp) | aFracHi | aFracLo) == 0u) return 0xFFFFFFFFFFFFFFFFULL;
        return packFloat64(zSign, 0x7FF, 0u, 0u);
    }
    if (aExp == 0) {
        if ((aFracHi | aFracLo) == 0u) return packFloat64(zSign, 0, 0u, 0u);
        normalizeFloat64Subnormal(aFracHi, aFracLo, aExp, aFracHi, aFracLo);
    }
    if (bExp == 0) {
        if ((bFracHi | bFracLo) == 0u) return packFloat64(zSign, 0, 0u, 0u);
        normalizeFloat64Subnormal(bFracHi, bFracLo, bExp, bFracHi, bFracLo);
    }
    zExp = aExp + bExp - 0x400;
    aFracHi |= 0x00100000u;
    shortShift64Left(bFracHi, bFracLo, 12, bFracHi, bFracLo);
    mul64To128(aFracHi, aFracLo, bFracHi, bFracLo, zFrac0, zFrac1, zFrac2, zFrac3);
    add64(zFrac0, zFrac1, aFracHi, aFracLo, zFrac0, zFrac1);
    zFrac2 |= static_cast<uint>(zFrac3 != 0u);
    if (0x00200000u <= zFrac0) {
        shift64ExtraRightJamming(zFrac0, zFrac1, zFrac2, 1, zFrac0, zFrac1, zFrac2);
        ++zExp;
    }
    return roundAndPackFloat64(zSign, zExp, zFrac0, zFrac1, zFrac2);
}

__device__ __forceinline__ void
add96(uint a0, uint a1, uint a2, uint b0, uint b1, uint b2, uint& z0Ptr, uint& z1Ptr, uint& z2Ptr) {
    uint z2 = a2 + b2;
    uint carry1 = static_cast<uint>(z2 < a2);
    uint z1 = a1 + b1;
    uint carry0 = static_cast<uint>(z1 < a1);
    uint z0 = a0 + b0;
    z1 += carry1;
    z0 += static_cast<uint>(z1 < carry1);
    z0 += carry0;
    z2Ptr = z2;
    z1Ptr = z1;
    z0Ptr = z0;
}

__device__ __forceinline__ void
sub96(uint a0, uint a1, uint a2, uint b0, uint b1, uint b2, uint& z0Ptr, uint& z1Ptr, uint& z2Ptr) {
    uint z2 = a2 - b2;
    uint borrow1 = static_cast<uint>(a2 < b2);
    uint z1 = a1 - b1;
    uint borrow0 = static_cast<uint>(a1 < b1);
    uint z0 = a0 - b0;
    z0 -= static_cast<uint>(z1 < borrow1);
    z1 -= borrow1;
    z0 -= borrow0;
    z2Ptr = z2;
    z1Ptr = z1;
    z0Ptr = z0;
}

__device__ __forceinline__ uint estimateDiv64To32(uint a0, uint a1, uint b) {
    uint b0;
    uint b1;
    uint rem0 = 0u;
    uint rem1 = 0u;
    uint term0 = 0u;
    uint term1 = 0u;
    uint z;

    if (b <= a0) return 0xFFFFFFFFu;
    b0 = b >> 16;
    z = ((b0 << 16) <= a0) ? 0xFFFF0000u : ((a0 / b0) << 16);
    umulExtended(b, z, term0, term1);
    sub64(a0, a1, term0, term1, rem0, rem1);
    while (static_cast<int>(rem0) < 0) {
        z -= 0x10000u;
        b1 = b << 16;
        add64(rem0, rem1, b0, b1, rem0, rem1);
    }
    rem0 = (rem0 << 16) | (rem1 >> 16);
    z |= ((b0 << 16) <= rem0) ? 0xFFFFu : (rem0 / b0);
    return z;
}

__device__ __forceinline__ uint sqrtOddAdjustments(int index) {
    uint res = 0u;
    if (index == 0) res = 0x0004u;
    if (index == 1) res = 0x0022u;
    if (index == 2) res = 0x005Du;
    if (index == 3) res = 0x00B1u;
    if (index == 4) res = 0x011Du;
    if (index == 5) res = 0x019Fu;
    if (index == 6) res = 0x0236u;
    if (index == 7) res = 0x02E0u;
    if (index == 8) res = 0x039Cu;
    if (index == 9) res = 0x0468u;
    if (index == 10) res = 0x0545u;
    if (index == 11) res = 0x0631u;
    if (index == 12) res = 0x072Bu;
    if (index == 13) res = 0x0832u;
    if (index == 14) res = 0x0946u;
    if (index == 15) res = 0x0A67u;
    return res;
}

__device__ __forceinline__ uint sqrtEvenAdjustments(int index) {
    uint res = 0u;
    if (index == 0) res = 0x0A2Du;
    if (index == 1) res = 0x08AFu;
    if (index == 2) res = 0x075Au;
    if (index == 3) res = 0x0629u;
    if (index == 4) res = 0x051Au;
    if (index == 5) res = 0x0429u;
    if (index == 6) res = 0x0356u;
    if (index == 7) res = 0x029Eu;
    if (index == 8) res = 0x0200u;
    if (index == 9) res = 0x0179u;
    if (index == 10) res = 0x0109u;
    if (index == 11) res = 0x00AFu;
    if (index == 12) res = 0x0068u;
    if (index == 13) res = 0x0034u;
    if (index == 14) res = 0x0012u;
    if (index == 15) res = 0x0002u;
    return res;
}

__device__ __forceinline__ uint estimateSqrt32(int aExp, uint a) {
    uint z;
    int index = static_cast<int>((a >> 27) & 15u);
    if ((aExp & 1) != 0) {
        z = 0x4000u + (a >> 17) - sqrtOddAdjustments(index);
        z = ((a / z) << 14) + (z << 15);
        a >>= 1;
    } else {
        z = 0x8000u + (a >> 17) - sqrtEvenAdjustments(index);
        z = a / z + z;
        z = (0x20000u <= z) ? 0xFFFF8000u : (z << 15);
        if (z <= a) return static_cast<uint>(static_cast<int>(a) >> 1);
    }
    return (estimateDiv64To32(a, 0u, z) >> 1) + (z >> 1);
}

__device__ __forceinline__ uint64_t fsqrt64(uint64_t a) {
    uint zFrac0 = 0u;
    uint zFrac1 = 0u;
    uint zFrac2 = 0u;
    uint doubleZFrac0 = 0u;
    uint rem0 = 0u;
    uint rem1 = 0u;
    uint rem2 = 0u;
    uint rem3 = 0u;
    uint term0 = 0u;
    uint term1 = 0u;
    uint term2 = 0u;
    uint term3 = 0u;
    uint64_t default_nan = 0xFFFFFFFFFFFFFFFFULL;

    uint aFracLo = extractFloat64FracLo(a);
    uint aFracHi = extractFloat64FracHi(a);
    int aExp = extractFloat64Exp(a);
    uint aSign = extractFloat64Sign(a);
    if (aExp == 0x7FF) {
        if ((aFracHi | aFracLo) != 0u) return propagateFloat64NaN(a, a);
        if (aSign == 0u) return a;
        return default_nan;
    }
    if (aSign != 0u) {
        if ((static_cast<uint>(aExp) | aFracHi | aFracLo) == 0u) return a;
        return default_nan;
    }
    if (aExp == 0) {
        if ((aFracHi | aFracLo) == 0u) return packFloat64(0u, 0, 0u, 0u);
        normalizeFloat64Subnormal(aFracHi, aFracLo, aExp, aFracHi, aFracLo);
    }
    int zExp = ((aExp - 0x3FF) >> 1) + 0x3FE;
    aFracHi |= 0x00100000u;
    shortShift64Left(aFracHi, aFracLo, 11, term0, term1);
    zFrac0 = (estimateSqrt32(aExp, term0) >> 1) + 1u;
    if (zFrac0 == 0u) zFrac0 = 0x7FFFFFFFu;
    doubleZFrac0 = zFrac0 + zFrac0;
    shortShift64Left(aFracHi, aFracLo, 9 - (aExp & 1), aFracHi, aFracLo);
    umulExtended(zFrac0, zFrac0, term0, term1);
    sub64(aFracHi, aFracLo, term0, term1, rem0, rem1);
    while (static_cast<int>(rem0) < 0) {
        --zFrac0;
        doubleZFrac0 -= 2u;
        add64(rem0, rem1, 0u, doubleZFrac0 | 1u, rem0, rem1);
    }
    zFrac1 = estimateDiv64To32(rem1, 0u, doubleZFrac0);
    if ((zFrac1 & 0x1FFu) <= 5u) {
        if (zFrac1 == 0u) zFrac1 = 1u;
        umulExtended(doubleZFrac0, zFrac1, term1, term2);
        sub64(rem1, 0u, term1, term2, rem1, rem2);
        umulExtended(zFrac1, zFrac1, term2, term3);
        sub96(rem1, rem2, 0u, 0u, term2, term3, rem1, rem2, rem3);
        while (static_cast<int>(rem1) < 0) {
            --zFrac1;
            shortShift64Left(0u, zFrac1, 1, term2, term3);
            term3 |= 1u;
            term2 |= doubleZFrac0;
            add96(rem1, rem2, rem3, 0u, term2, term3, rem1, rem2, rem3);
        }
        zFrac1 |= static_cast<uint>((rem1 | rem2 | rem3) != 0u);
    }
    shift64ExtraRightJamming(zFrac0, zFrac1, 0u, 10, zFrac0, zFrac1, zFrac2);
    return roundAndPackFloat64(0u, zExp, zFrac0, zFrac1, zFrac2);
}

}  // namespace glsl

using glsl::fadd64;
using glsl::fmul64;
using glsl::fneg64;
using glsl::fsqrt64;

__device__ __forceinline__ uint64_t fsub64(uint64_t a, uint64_t b) {
    return glsl::fadd64(a, glsl::fneg64(b));
}

}  // namespace fp64_emu::mesa_f64
