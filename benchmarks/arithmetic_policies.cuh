#pragma once

#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>
#include "baselines/df64.cuh"
#include "baselines/tf72.cuh"
#include "experimental/ufp64_fast.cuh"
#include "experimental/ufp64_native.cuh"

#include <cuda/fpemu>
#include <cuda/fpmp>

#include <cstdint>
#include <cstring>
#include <type_traits>

// One interface over native FP64, our emulators, and CCCL's, so that a benchmark kernel templated
// on the policy differs between contenders only in its arithmetic.

namespace fp64_emu::policies {

// Splits a positive normal double into 2^k * m with m in [sqrt(1/2), sqrt(2)), as fdlibm does.
__device__ __forceinline__ double split_double(double x, int& k) {
    int hx = __double2hiint(x);
    k = (hx >> 20) - 1023;
    hx &= 0x000FFFFF;
    int i = (hx + 0x95F64) & 0x100000;
    k += i >> 20;
    return __hiloint2double(hx | (i ^ 0x3FF00000), __double2loint(x));
}

// 2 * (1 + s / 2^46) as a double, built without the FP64 pipe.
__device__ __forceinline__ double uniform_plus_one_twice(uint64_t s) {
    return __longlong_as_double(static_cast<long long>(0x4000000000000000ULL | (s << 6)));
}

// 2 * s / 2^46 - 1 as an exact pair of floats.
__device__ __forceinline__ df64 uniform_to_float_pair(uint64_t s) {
    auto v = static_cast<int64_t>(s << 1) - (1LL << 46);
    auto hi = static_cast<int32_t>((v + (1LL << 22)) >> 23);
    auto lo = static_cast<int32_t>(v - (static_cast<int64_t>(hi) << 23));
    return fast_two_sum(static_cast<float>(hi) * 0x1p-23f, static_cast<float>(lo) * 0x1p-46f);
}

__device__ __forceinline__ int trunc_float_pair(float hi, float lo) {
    float sign = copysignf(1.0f, hi);
    float mag = fabsf(hi);
    int t = static_cast<int>(mag);
    return t - ((static_cast<float>(t) == mag && lo * sign < 0.0f) ? 1 : 0);
}

// Generic 5th root for a in [1e-4, 2e3] using only sqrt, sqr, mul, fma, and div.
template <typename P>
__device__ __forceinline__ typename P::value policy_fifth_root(typename P::value a) {
    using T = typename P::value;
    const T two = P::lit(2.0);
    const T three = P::lit(3.0);
    T y = P::sqrt(P::sqrt(a));
    _Pragma("unroll")
    for (int i = 0; i < 4; ++i) {
        T y2 = P::sqr(y);
        T y5 = P::mul(P::sqr(y2), y);
        T num = P::fma(two, y5, P::mul(three, a));
        T den = P::fma(three, y5, P::mul(two, a));
        y = P::mul(y, P::div(num, den));
    }
    return y;
}

// fdlibm e_log.c, for normal x > 0.
/*
 * ====================================================
 * Copyright (C) 1993 by Sun Microsystems, Inc. All rights reserved.
 *
 * Developed at SunSoft, a Sun Microsystems, Inc. business.
 * Permission to use, copy, modify, and distribute this
 * software is freely granted, provided that this notice
 * is preserved.
 * ====================================================
 */
template <typename P>
__device__ __forceinline__ typename P::value fdlibm_log(typename P::value x) {
    using T = typename P::value;
    int k;
    T m = P::split(x, k);
    T kt = P::from_int(k);
    T f = P::sub(m, P::lit(1.0));
    T s = P::div(f, P::add(m, P::lit(1.0)));
    T z = P::sqr(s);
    T r = P::lit(1.479819860511658591e-01);
    r = P::fma(r, z, P::lit(1.531383769920937332e-01));
    r = P::fma(r, z, P::lit(1.818357216161805012e-01));
    r = P::fma(r, z, P::lit(2.222219843214978396e-01));
    r = P::fma(r, z, P::lit(2.857142874366239149e-01));
    r = P::fma(r, z, P::lit(3.999999999940941908e-01));
    r = P::fma(r, z, P::lit(6.666666666666735130e-01));
    r = P::mul(r, z);
    T hfsq = P::mul(P::mul(P::lit(0.5), f), f);
    T tail = P::fma(s, P::add(hfsq, r), P::mul(kt, P::lit(1.90821492927058770002e-10)));
    return P::fma(kt, P::lit(6.93147180369123816490e-01), P::sub(f, P::sub(hfsq, tail)));
}

// Arithmetic policies. trunc_abs(x) is |x| rounded towards zero, for |x| < 16.

struct Native {
    using value = double;
    __device__ __forceinline__ static double lit(double x) {
        return x;
    }
    __device__ __forceinline__ static double from_int(int k) {
        return k;
    }
    __device__ __forceinline__ static double from_uniform(uint64_t s) {
        return __dsub_rn(uniform_plus_one_twice(s), 3.0);
    }
    __device__ __forceinline__ static int sign(double a) {
        return (a > 0.0) - (a < 0.0);
    }
    __device__ __forceinline__ static double to_double(double x) {
        return x;
    }
    __device__ __forceinline__ static double add(double a, double b) {
        return __dadd_rn(a, b);
    }
    __device__ __forceinline__ static double sub(double a, double b) {
        return __dsub_rn(a, b);
    }
    __device__ __forceinline__ static double mul(double a, double b) {
        return __dmul_rn(a, b);
    }
    __device__ __forceinline__ static double sqr(double a) {
        return __dmul_rn(a, a);
    }
    __device__ __forceinline__ static double fma(double a, double b, double c) {
        return __fma_rn(a, b, c);
    }
    __device__ __forceinline__ static double div(double a, double b) {
        return __ddiv_rn(a, b);
    }
    __device__ __forceinline__ static double sqrt(double a) {
        return __dsqrt_rn(a);
    }
    __device__ __forceinline__ static double rcp(double a) {
        return __ddiv_rn(1.0, a);
    }
    __device__ __forceinline__ static double neg(double a) {
        return -a;
    }
    __device__ __forceinline__ static double abs(double a) {
        return ::fabs(a);
    }
    __device__ __forceinline__ static bool signbit(double a) {
        return __double2hiint(a) < 0;
    }
    __device__ __forceinline__ static bool lt(double a, double b) {
        return a < b;
    }
    __device__ __forceinline__ static bool le(double a, double b) {
        return a <= b;
    }
    __device__ __forceinline__ static bool gt(double a, double b) {
        return a > b;
    }
    __device__ __forceinline__ static bool ge(double a, double b) {
        return a >= b;
    }
    __device__ __forceinline__ static double min_val(double a, double b) {
        return lt(a, b) ? a : b;
    }
    __device__ __forceinline__ static double max_val(double a, double b) {
        return gt(a, b) ? a : b;
    }
    __device__ __forceinline__ static int to_int_trunc(double a) {
        return static_cast<int>(a);
    }
    __device__ __forceinline__ static bool is_finite(double a) {
        return ::isfinite(a);
    }
    __device__ __forceinline__ static double neg_twice(double a) {
        return __dmul_rn(a, -2.0);
    }
    __device__ __forceinline__ static bool at_most_one(double a) {
        return a <= 1.0;
    }
    __device__ __forceinline__ static int trunc_abs(double a) {
        return static_cast<int>(::fabs(a));
    }
    __device__ __forceinline__ static double split(double a, int& k) {
        return split_double(a, k);
    }
    __device__ __forceinline__ static double log(double a) {
        return fdlibm_log<Native>(a);
    }
};

// Native FP64 with the CUDA math library's log.
struct NativeLibm : Native {
    __device__ __forceinline__ static double log(double a) {
        return ::log(a);
    }
};

template <typename U>
struct Unpacked {
    using value = U;
    __device__ __forceinline__ static U lit(double x) {
        return U(x);
    }
    __device__ __forceinline__ static U from_int(int k) {
        return U(k);
    }
    __device__ __forceinline__ static U from_uniform(uint64_t s) {
        return fp64_emu::sub(lit(uniform_plus_one_twice(s)), lit(3.0));
    }
    __device__ __forceinline__ static int sign(U a) {
        return fp64_emu::sign(a);
    }
    __device__ __forceinline__ static double to_double(U a) {
        return static_cast<double>(a);
    }
    __device__ __forceinline__ static U add(U a, U b) {
        return fp64_emu::add(a, b);
    }
    __device__ __forceinline__ static U sub(U a, U b) {
        return fp64_emu::sub(a, b);
    }
    __device__ __forceinline__ static U mul(U a, U b) {
        return fp64_emu::mul(a, b);
    }
    __device__ __forceinline__ static U sqr(U a) {
        return fp64_emu::sqr(a);
    }
    __device__ __forceinline__ static U fma(U a, U b, U c) {
        return fp64_emu::fma(a, b, c);
    }
    __device__ __forceinline__ static U div(U a, U b) {
        return fp64_emu::div(a, b);
    }
    __device__ __forceinline__ static U sqrt(U a) {
        return fp64_emu::sqrt(a);
    }
    __device__ __forceinline__ static U rcp(U a) {
        return fp64_emu::rcp(a);
    }
    __device__ __forceinline__ static U neg(U a) {
        return -a;
    }
    __device__ __forceinline__ static U abs(U a) {
        return fp64_emu::abs(a);
    }
    __device__ __forceinline__ static bool signbit(U a) {
        return fp64_emu::signbit(a);
    }
    __device__ __forceinline__ static bool lt(U a, U b) {
        return a < b;
    }
    __device__ __forceinline__ static bool le(U a, U b) {
        return a <= b;
    }
    __device__ __forceinline__ static bool gt(U a, U b) {
        return a > b;
    }
    __device__ __forceinline__ static bool ge(U a, U b) {
        return a >= b;
    }
    __device__ __forceinline__ static U min_val(U a, U b) {
        return fp64_emu::fmin(a, b);
    }
    __device__ __forceinline__ static U max_val(U a, U b) {
        return fp64_emu::fmax(a, b);
    }
    __device__ __forceinline__ static int to_int_trunc(U a) {
        return static_cast<int32_t>(a);
    }
    __device__ __forceinline__ static bool is_finite(U a) {
        return fp64_emu::isfinite(a) && a.exp <= 1023.0f;
    }
    __device__ __forceinline__ static U neg_twice(U a) {
        return U::from_raw(-a.m, a.exp + 1.0f);
    }
    __device__ __forceinline__ static bool at_most_one(U a) {
        return a.exp < 0.0f || (a.exp == 0.0f && a.m <= ufp64::one_mantissa);
    }
    __device__ __forceinline__ static int trunc_abs(U a) {
        if (a.exp < 0.0f) return 0;
        return static_cast<int>(llabs(a.m) >> (60 - static_cast<int>(a.exp)));
    }
    __device__ __forceinline__ static U split(U a, int& k) {
        // The high word of the significand from which fdlibm's reduction halves it.
        bool halve = (detail::ptx::high_u32(a.m) >> 8) >= 0x16A09Cu;
        k = static_cast<int>(a.exp) + (halve ? 1 : 0);
        return U::from_raw(a.m, halve ? -1.0f : 0.0f);
    }
    __device__ __forceinline__ static U log(U a) {
        return fdlibm_log<Unpacked<U>>(a);
    }
};

// Default pure-integer uFP64 (zero hardware FP64 instructions) for error-free transformations.
struct UnpackedCancelling : Unpacked<ufp64> {
    __device__ __forceinline__ static ufp64 add(ufp64 a, ufp64 b) {
        return add_cancelling(a, b);
    }
    __device__ __forceinline__ static ufp64 sub(ufp64 a, ufp64 b) {
        return add_cancelling(a, -b);
    }
};

// Native-FP64 cold-fallback uFP64 ablation for error-free transformations.
struct UnpackedCancellingNative : Unpacked<ufp64_native> {
    __device__ __forceinline__ static ufp64_native add(ufp64_native a, ufp64_native b) {
        return add_cancelling(a, b);
    }
    __device__ __forceinline__ static ufp64_native sub(ufp64_native a, ufp64_native b) {
        return add_cancelling(a, -b);
    }
};

// Packed uFP64 ablation: stores IEEE-754 double everywhere and unpacks/repacks around every op.
struct PackedUfp64 {
    using value = double;
    __device__ __forceinline__ static double lit(double x) {
        return x;
    }
    __device__ __forceinline__ static double from_int(int k) {
        return static_cast<double>(Unpacked<ufp64>::from_int(k));
    }
    __device__ __forceinline__ static double from_uniform(uint64_t s) {
        return static_cast<double>(Unpacked<ufp64>::from_uniform(s));
    }
    __device__ __forceinline__ static int sign(double a) {
        return Unpacked<ufp64>::sign(ufp64(a));
    }
    __device__ __forceinline__ static double to_double(double a) {
        return a;
    }
    __device__ __forceinline__ static double add(double a, double b) {
        return static_cast<double>(Unpacked<ufp64>::add(ufp64(a), ufp64(b)));
    }
    __device__ __forceinline__ static double sub(double a, double b) {
        return static_cast<double>(Unpacked<ufp64>::sub(ufp64(a), ufp64(b)));
    }
    __device__ __forceinline__ static double mul(double a, double b) {
        return static_cast<double>(Unpacked<ufp64>::mul(ufp64(a), ufp64(b)));
    }
    __device__ __forceinline__ static double sqr(double a) {
        return static_cast<double>(Unpacked<ufp64>::sqr(ufp64(a)));
    }
    __device__ __forceinline__ static double fma(double a, double b, double c) {
        return static_cast<double>(Unpacked<ufp64>::fma(ufp64(a), ufp64(b), ufp64(c)));
    }
    __device__ __forceinline__ static double div(double a, double b) {
        return static_cast<double>(Unpacked<ufp64>::div(ufp64(a), ufp64(b)));
    }
    __device__ __forceinline__ static double sqrt(double a) {
        return static_cast<double>(Unpacked<ufp64>::sqrt(ufp64(a)));
    }
    __device__ __forceinline__ static double rcp(double a) {
        return static_cast<double>(Unpacked<ufp64>::rcp(ufp64(a)));
    }
    __device__ __forceinline__ static double neg(double a) {
        return static_cast<double>(Unpacked<ufp64>::neg(ufp64(a)));
    }
    __device__ __forceinline__ static double abs(double a) {
        return static_cast<double>(Unpacked<ufp64>::abs(ufp64(a)));
    }
    __device__ __forceinline__ static bool signbit(double a) {
        return Unpacked<ufp64>::signbit(ufp64(a));
    }
    __device__ __forceinline__ static bool lt(double a, double b) {
        return Unpacked<ufp64>::lt(ufp64(a), ufp64(b));
    }
    __device__ __forceinline__ static bool le(double a, double b) {
        return Unpacked<ufp64>::le(ufp64(a), ufp64(b));
    }
    __device__ __forceinline__ static bool gt(double a, double b) {
        return Unpacked<ufp64>::gt(ufp64(a), ufp64(b));
    }
    __device__ __forceinline__ static bool ge(double a, double b) {
        return Unpacked<ufp64>::ge(ufp64(a), ufp64(b));
    }
    __device__ __forceinline__ static double min_val(double a, double b) {
        return static_cast<double>(Unpacked<ufp64>::min_val(ufp64(a), ufp64(b)));
    }
    __device__ __forceinline__ static double max_val(double a, double b) {
        return static_cast<double>(Unpacked<ufp64>::max_val(ufp64(a), ufp64(b)));
    }
    __device__ __forceinline__ static int to_int_trunc(double a) {
        return Unpacked<ufp64>::to_int_trunc(ufp64(a));
    }
    __device__ __forceinline__ static bool is_finite(double a) {
        return Unpacked<ufp64>::is_finite(ufp64(a));
    }
    __device__ __forceinline__ static double neg_twice(double a) {
        return static_cast<double>(Unpacked<ufp64>::neg_twice(ufp64(a)));
    }
    __device__ __forceinline__ static bool at_most_one(double a) {
        return Unpacked<ufp64>::at_most_one(ufp64(a));
    }
    __device__ __forceinline__ static int trunc_abs(double a) {
        return Unpacked<ufp64>::trunc_abs(ufp64(a));
    }
    __device__ __forceinline__ static double split(double a, int& k) {
        return static_cast<double>(Unpacked<ufp64>::split(ufp64(a), k));
    }
    __device__ __forceinline__ static double log(double a) {
        return fdlibm_log<PackedUfp64>(a);
    }
};

struct PackedUfp64Cancelling : PackedUfp64 {
    __device__ __forceinline__ static double add(double a, double b) {
        return static_cast<double>(UnpackedCancelling::add(ufp64(a), ufp64(b)));
    }
    __device__ __forceinline__ static double sub(double a, double b) {
        return static_cast<double>(UnpackedCancelling::sub(ufp64(a), ufp64(b)));
    }
};

// Berkeley SoftFloat 3e (zero hardware FP64 instructions), out-of-line calls to keep L1I compact.
struct SoftFloat {
    using value = uint64_t;
    __device__ __forceinline__ static uint64_t lit(double x) {
        return softfloat::from_double(x);
    }
    __device__ __forceinline__ static uint64_t from_int(int k) {
        return softfloat::from_int(k);
    }
    __device__ __forceinline__ static uint64_t from_uniform(uint64_t s) {
        return softfloat::sub(
            softfloat::from_double(uniform_plus_one_twice(s)),
            0x4008000000000000ULL  // 3.0
        );
    }
    __device__ __forceinline__ static int sign(uint64_t a) {
        return softfloat::sign(a);
    }
    __device__ __forceinline__ static double to_double(uint64_t x) {
        return softfloat::to_double(x);
    }
    __device__ __forceinline__ static uint64_t add(uint64_t a, uint64_t b) {
        return softfloat::add(a, b);
    }
    __device__ __forceinline__ static uint64_t sub(uint64_t a, uint64_t b) {
        return softfloat::sub(a, b);
    }
    __device__ __forceinline__ static uint64_t mul(uint64_t a, uint64_t b) {
        return softfloat::mul(a, b);
    }
    __device__ __forceinline__ static uint64_t sqr(uint64_t a) {
        return softfloat::mul(a, a);
    }
    __device__ __forceinline__ static uint64_t fma(uint64_t a, uint64_t b, uint64_t c) {
        return softfloat::fma(a, b, c);
    }
    __device__ __forceinline__ static uint64_t div(uint64_t a, uint64_t b) {
        return softfloat::div(a, b);
    }
    __device__ __forceinline__ static uint64_t sqrt(uint64_t a) {
        return softfloat::sqrt(a);
    }
    __device__ __forceinline__ static uint64_t rcp(uint64_t a) {
        return softfloat::div(0x3FF0000000000000ULL, a);
    }
    __device__ __forceinline__ static uint64_t neg(uint64_t a) {
        return softfloat::neg(a);
    }
    __device__ __forceinline__ static uint64_t abs(uint64_t a) {
        return softfloat::abs(a);
    }
    __device__ __forceinline__ static bool signbit(uint64_t a) {
        return (a >> 63) != 0ULL;
    }
    __device__ __forceinline__ static bool lt(uint64_t a, uint64_t b) {
        return softfloat::lt(a, b);
    }
    __device__ __forceinline__ static bool le(uint64_t a, uint64_t b) {
        return softfloat::le(a, b);
    }
    __device__ __forceinline__ static bool gt(uint64_t a, uint64_t b) {
        return softfloat::lt(b, a);
    }
    __device__ __forceinline__ static bool ge(uint64_t a, uint64_t b) {
        return softfloat::le(b, a);
    }
    __device__ __forceinline__ static uint64_t min_val(uint64_t a, uint64_t b) {
        return lt(a, b) ? a : b;
    }
    __device__ __forceinline__ static uint64_t max_val(uint64_t a, uint64_t b) {
        return gt(a, b) ? a : b;
    }
    __device__ __forceinline__ static int to_int_trunc(uint64_t a) {
        return softfloat::to_int_trunc(a);
    }
    __device__ __forceinline__ static bool is_finite(uint64_t a) {
        return softfloat::is_finite(a);
    }
    __device__ __forceinline__ static uint64_t neg_twice(uint64_t a) {
        return softfloat::mul(a, 0xC000000000000000ULL);  // -2.0
    }
    __device__ __forceinline__ static bool at_most_one(uint64_t a) {
        return le(a, 0x3FF0000000000000ULL);
    }
    __device__ __forceinline__ static int trunc_abs(uint64_t a) {
        return softfloat::to_int_trunc(softfloat::abs(a));
    }
    __device__ __forceinline__ static uint64_t split(uint64_t a, int& k) {
        auto hx = static_cast<int>(static_cast<uint32_t>(a >> 32));
        k = (hx >> 20) - 1023;
        hx &= 0x000FFFFF;
        int i = (hx + 0x95F64) & 0x100000;
        k += i >> 20;
        auto hi = static_cast<uint32_t>(hx | (i ^ 0x3FF00000));
        return (static_cast<uint64_t>(hi) << 32) | static_cast<uint32_t>(a);
    }
    __device__ __forceinline__ static uint64_t log(uint64_t a) {
        return fdlibm_log<SoftFloat>(a);
    }
};

// Berkeley SoftFloat 3e inlined variant (C8 ablation vs out-of-line SoftFloat).
struct SoftFloatInline : SoftFloat {
    __device__ __forceinline__ static uint64_t from_uniform(uint64_t s) {
        return softfloat::sub_inline(
            softfloat::from_double(uniform_plus_one_twice(s)), 0x4008000000000000ULL
        );
    }
    __device__ __forceinline__ static uint64_t add(uint64_t a, uint64_t b) {
        return softfloat::add_inline(a, b);
    }
    __device__ __forceinline__ static uint64_t sub(uint64_t a, uint64_t b) {
        return softfloat::sub_inline(a, b);
    }
    __device__ __forceinline__ static uint64_t mul(uint64_t a, uint64_t b) {
        return softfloat::mul_inline(a, b);
    }
    __device__ __forceinline__ static uint64_t sqr(uint64_t a) {
        return softfloat::mul_inline(a, a);
    }
    __device__ __forceinline__ static uint64_t fma(uint64_t a, uint64_t b, uint64_t c) {
        return softfloat::fma_inline(a, b, c);
    }
    __device__ __forceinline__ static uint64_t div(uint64_t a, uint64_t b) {
        return softfloat::div_inline(a, b);
    }
    __device__ __forceinline__ static uint64_t sqrt(uint64_t a) {
        return softfloat::sqrt_inline(a);
    }
    __device__ __forceinline__ static uint64_t rcp(uint64_t a) {
        return softfloat::div_inline(0x3FF0000000000000ULL, a);
    }
    __device__ __forceinline__ static uint64_t neg_twice(uint64_t a) {
        return softfloat::mul_inline(a, 0xC000000000000000ULL);
    }
    __device__ __forceinline__ static uint64_t log(uint64_t a) {
        return fdlibm_log<SoftFloatInline>(a);
    }
};

struct FloatFloat {
    using value = df64;
    __device__ __forceinline__ static df64 lit(double x) {
        return df64(x);
    }
    __device__ __forceinline__ static df64 from_int(int k) {
        return {static_cast<float>(k), 0.0f};
    }
    __device__ __forceinline__ static df64 from_uniform(uint64_t s) {
        return uniform_to_float_pair(s);
    }
    __device__ __forceinline__ static int sign(df64 a) {
        return (a.hi > 0.0f) - (a.hi < 0.0f);
    }
    __device__ __forceinline__ static double to_double(df64 a) {
        return static_cast<double>(a);
    }
    __device__ __forceinline__ static df64 add(df64 a, df64 b) {
        return fp64_emu::add(a, b);
    }
    __device__ __forceinline__ static df64 sub(df64 a, df64 b) {
        return fp64_emu::add(a, {-b.hi, -b.lo});
    }
    __device__ __forceinline__ static df64 mul(df64 a, df64 b) {
        return fp64_emu::mul(a, b);
    }
    __device__ __forceinline__ static df64 sqr(df64 a) {
        return fp64_emu::mul(a, a);
    }
    __device__ __forceinline__ static df64 fma(df64 a, df64 b, df64 c) {
        return fp64_emu::fma(a, b, c);
    }
    __device__ __forceinline__ static df64 div(df64 a, df64 b) {
        return fp64_emu::div(a, b);
    }
    __device__ __forceinline__ static df64 sqrt(df64 a) {
        return fp64_emu::sqrt(a);
    }
    __device__ __forceinline__ static df64 rcp(df64 a) {
        return fp64_emu::div(df64{1.0f, 0.0f}, a);
    }
    __device__ __forceinline__ static df64 neg(df64 a) {
        return {-a.hi, -a.lo};
    }
    __device__ __forceinline__ static df64 abs(df64 a) {
        return {fabsf(a.hi), (a.hi < 0.0f) ? -a.lo : a.lo};
    }
    __device__ __forceinline__ static bool signbit(df64 a) {
        return __float_as_int(a.hi) < 0;
    }
    __device__ __forceinline__ static bool lt(df64 a, df64 b) {
        return a.hi < b.hi || (a.hi == b.hi && a.lo < b.lo);
    }
    __device__ __forceinline__ static bool le(df64 a, df64 b) {
        return a.hi < b.hi || (a.hi == b.hi && a.lo <= b.lo);
    }
    __device__ __forceinline__ static bool gt(df64 a, df64 b) {
        return lt(b, a);
    }
    __device__ __forceinline__ static bool ge(df64 a, df64 b) {
        return le(b, a);
    }
    __device__ __forceinline__ static df64 min_val(df64 a, df64 b) {
        return lt(a, b) ? a : b;
    }
    __device__ __forceinline__ static df64 max_val(df64 a, df64 b) {
        return gt(a, b) ? a : b;
    }
    __device__ __forceinline__ static int to_int_trunc(df64 a) {
        int t = trunc_float_pair(a.hi, a.lo);
        return (a.hi < 0.0f) ? -t : t;
    }
    __device__ __forceinline__ static bool is_finite(df64 a) {
        return ::isfinite(a.hi) && ::isfinite(a.lo);
    }
    __device__ __forceinline__ static df64 neg_twice(df64 a) {
        return {-2.0f * a.hi, -2.0f * a.lo};
    }
    __device__ __forceinline__ static bool at_most_one(df64 a) {
        return a.hi < 1.0f || (a.hi == 1.0f && a.lo <= 0.0f);
    }
    __device__ __forceinline__ static int trunc_abs(df64 a) {
        return trunc_float_pair(a.hi, a.lo);
    }
    __device__ __forceinline__ static df64 split(df64 a, int& k) {
        k = static_cast<int>(__float_as_uint(a.hi) >> 23) - 127;
        k += (__float_as_uint(a.hi) & 0x007FFFFFu) >= 0x003504F3u ? 1 : 0;
        float scale = __uint_as_float(static_cast<uint32_t>(127 - k) << 23);
        return {a.hi * scale, a.lo * scale};
    }
    __device__ __forceinline__ static df64 log(df64 a) {
        return log_fast(a);
    }
};

// DF64 using the shared generic fdlibm log for matched-algorithm comparisons.
struct FloatFloatFdlibm : FloatFloat {
    __device__ __forceinline__ static df64 log(df64 a) {
        return fdlibm_log<FloatFloatFdlibm>(a);
    }
};

// CCCL float-float, with its own log.
template <typename V>
struct CcclMp2 {
    using value = V;
    __device__ __forceinline__ static value lit(double x) {
        return value(x);
    }
    __device__ __forceinline__ static value from_int(int k) {
        return {static_cast<float>(k), 0.0f};
    }
    __device__ __forceinline__ static value from_uniform(uint64_t s) {
        df64 x = uniform_to_float_pair(s);
        return {x.hi, x.lo};
    }
    __device__ __forceinline__ static int sign(value a) {
        return (a.hi() > 0.0f) - (a.hi() < 0.0f);
    }
    __device__ __forceinline__ static value sub(value a, value b) {
        return a - b;
    }
    __device__ __forceinline__ static double to_double(value a) {
        return static_cast<double>(a);
    }
    __device__ __forceinline__ static value add(value a, value b) {
        return a + b;
    }
    __device__ __forceinline__ static value mul(value a, value b) {
        return a * b;
    }
    __device__ __forceinline__ static value sqr(value a) {
        return a * a;
    }
    __device__ __forceinline__ static value fma(value a, value b, value c) {
        return cuda::fma(a, b, c);
    }
    __device__ __forceinline__ static value div(value a, value b) {
        return a / b;
    }
    __device__ __forceinline__ static value sqrt(value a) {
        return cuda::sqrt(a);
    }
    __device__ __forceinline__ static value rcp(value a) {
        return value(1.0) / a;
    }
    __device__ __forceinline__ static value neg(value a) {
        return {-a.hi(), -a.lo()};
    }
    __device__ __forceinline__ static value abs(value a) {
        return cuda::fabs(a);
    }
    __device__ __forceinline__ static bool signbit(value a) {
        return __float_as_int(a.hi()) < 0;
    }
    __device__ __forceinline__ static bool lt(value a, value b) {
        return a < b;
    }
    __device__ __forceinline__ static bool le(value a, value b) {
        return a <= b;
    }
    __device__ __forceinline__ static bool gt(value a, value b) {
        return a > b;
    }
    __device__ __forceinline__ static bool ge(value a, value b) {
        return a >= b;
    }
    __device__ __forceinline__ static value min_val(value a, value b) {
        return lt(a, b) ? a : b;
    }
    __device__ __forceinline__ static value max_val(value a, value b) {
        return gt(a, b) ? a : b;
    }
    __device__ __forceinline__ static int to_int_trunc(value a) {
        int t = trunc_float_pair(a.hi(), a.lo());
        return (a.hi() < 0.0f) ? -t : t;
    }
    __device__ __forceinline__ static bool is_finite(value a) {
        return ::isfinite(a.hi()) && ::isfinite(a.lo());
    }
    __device__ __forceinline__ static value neg_twice(value a) {
        return {-2.0f * a.hi(), -2.0f * a.lo()};
    }
    __device__ __forceinline__ static bool at_most_one(value a) {
        return a.hi() < 1.0f || (a.hi() == 1.0f && a.lo() <= 0.0f);
    }
    __device__ __forceinline__ static int trunc_abs(value a) {
        return trunc_float_pair(a.hi(), a.lo());
    }
    __device__ __forceinline__ static value split(value a, int& k) {
        k = static_cast<int>(__float_as_uint(a.hi()) >> 23) - 127;
        k += (__float_as_uint(a.hi()) & 0x007FFFFFu) >= 0x003504F3u ? 1 : 0;
        float scale = __uint_as_float(static_cast<uint32_t>(127 - k) << 23);
        return {a.hi() * scale, a.lo() * scale};
    }
    __device__ __forceinline__ static value log(value a) {
        return cuda::log(a);
    }
};

using CcclFloatFloat = CcclMp2<cuda::fp32mp2_mid>;
using CcclFloatFloatHigh = CcclMp2<cuda::fp32mp2_high>;

// CCCL float-float using the shared generic fdlibm log for matched-algorithm comparisons.
struct CcclFloatFloatFdlibm : CcclFloatFloat {
    __device__ __forceinline__ static value log(value a) {
        return fdlibm_log<CcclFloatFloatFdlibm>(a);
    }
};

// CCCL integer emulation, packed or unpacked. UseMad picks mad, which rounds the product, over the
// slower fma.
template <typename V, bool UseMad>
struct CcclEmu {
    using value = V;
    __device__ __forceinline__ static V lit(double x) {
        return V(x);
    }
    __device__ __forceinline__ static V from_int(int k) {
        return V(k);
    }
    __device__ __forceinline__ static V from_uniform(uint64_t s) {
        return V(uniform_plus_one_twice(s)) - V(3.0);
    }
    __device__ __forceinline__ static int sign(V a) {
        return (a > V(0.0)) - (a < V(0.0));
    }
    __device__ __forceinline__ static double to_double(V a) {
        return static_cast<double>(a);
    }
    __device__ __forceinline__ static V add(V a, V b) {
        return a + b;
    }
    __device__ __forceinline__ static V sub(V a, V b) {
        return a - b;
    }
    __device__ __forceinline__ static V mul(V a, V b) {
        return a * b;
    }
    __device__ __forceinline__ static V sqr(V a) {
        return a * a;
    }
    __device__ __forceinline__ static V fma(V a, V b, V c) {
        if constexpr (UseMad) {
            return cuda::mad(a, b, c);
        } else {
            return cuda::fma(a, b, c);
        }
    }
    __device__ __forceinline__ static V div(V a, V b) {
        return a / b;
    }
    __device__ __forceinline__ static V sqrt(V a) {
        return cuda::sqrt(a);
    }
    __device__ __forceinline__ static V rcp(V a) {
        return V(1.0) / a;
    }
    __device__ __forceinline__ static V neg(V a) {
        return -a;
    }
    __device__ __forceinline__ static V abs(V a) {
        return (a < V(0.0)) ? -a : a;
    }
    __device__ __forceinline__ static bool signbit(V a) {
        return __double2hiint(static_cast<double>(a)) < 0;
    }
    __device__ __forceinline__ static bool lt(V a, V b) {
        return a < b;
    }
    __device__ __forceinline__ static bool le(V a, V b) {
        return a <= b;
    }
    __device__ __forceinline__ static bool gt(V a, V b) {
        return a > b;
    }
    __device__ __forceinline__ static bool ge(V a, V b) {
        return a >= b;
    }
    __device__ __forceinline__ static V min_val(V a, V b) {
        return lt(a, b) ? a : b;
    }
    __device__ __forceinline__ static V max_val(V a, V b) {
        return gt(a, b) ? a : b;
    }
    __device__ __forceinline__ static int to_int_trunc(V a) {
        return static_cast<int>(a);
    }
    __device__ __forceinline__ static bool is_finite(V a) {
        return ::isfinite(static_cast<double>(a));
    }
    __device__ __forceinline__ static V neg_twice(V a) {
        return -(a + a);
    }
    __device__ __forceinline__ static bool at_most_one(V a) {
        return a <= V(1.0);
    }
    __device__ __forceinline__ static int trunc_abs(V a) {
        return ::abs(static_cast<int>(a));
    }
    // Goes through the packed encoding, whose layout is public; this costs integer work only.
    __device__ __forceinline__ static V split(V a, int& k) {
        return V(split_double(static_cast<double>(a), k));
    }
    __device__ __forceinline__ static V log(V a) {
        return fdlibm_log<CcclEmu>(a);
    }
};

// Triple-float, for kernels that need no division, square root, or log.
struct TripleFloat {
    using value = tf72;
    __device__ __forceinline__ static tf72 lit(double x) {
        return tf72(x);
    }
    __device__ __forceinline__ static int sign(tf72 a) {
        return (a.x0 > 0.0f) - (a.x0 < 0.0f);
    }
    __device__ __forceinline__ static tf72 add(tf72 a, tf72 b) {
        return fp64_emu::add(a, b);
    }
    __device__ __forceinline__ static tf72 sub(tf72 a, tf72 b) {
        return fp64_emu::add(a, {-b.x0, -b.x1, -b.x2});
    }
    __device__ __forceinline__ static tf72 mul(tf72 a, tf72 b) {
        return fp64_emu::mul(a, b);
    }
    __device__ __forceinline__ static tf72 fma(tf72 a, tf72 b, tf72 c) {
        return fp64_emu::fma(a, b, c);
    }
};

// Warp shuffle helpers. Specialize ufp64 types to shuffle only the 3 live 32-bit words
// (m lo, m hi, exp), skipping the 4 padding bytes and emitting zero FP64 instructions.
template <typename T>
__device__ __forceinline__ T shfl_val(uint32_t mask, T val, int src_lane) {
    if constexpr (ufp64_like<T>) {
        return fp64_emu::shfl_sync(mask, val, src_lane);
    } else {
        static_assert(std::is_trivially_copyable_v<T> && (sizeof(T) % sizeof(uint32_t) == 0));
        constexpr int kWords = static_cast<int>(sizeof(T) / sizeof(uint32_t));
        uint32_t words[kWords];
        std::memcpy(words, &val, sizeof(T));
        _Pragma("unroll")
        for (int i = 0; i < kWords; ++i) {
            words[i] = __shfl_sync(mask, words[i], src_lane);
        }
        T out;
        std::memcpy(&out, words, sizeof(T));
        return out;
    }
}

template <typename T>
__device__ __forceinline__ T shfl_down_val(uint32_t mask, T val, int delta) {
    if constexpr (ufp64_like<T>) {
        return fp64_emu::shfl_down_sync(mask, val, static_cast<unsigned int>(delta));
    } else {
        static_assert(std::is_trivially_copyable_v<T> && (sizeof(T) % sizeof(uint32_t) == 0));
        constexpr int kWords = static_cast<int>(sizeof(T) / sizeof(uint32_t));
        uint32_t words[kWords];
        std::memcpy(words, &val, sizeof(T));
        _Pragma("unroll")
        for (int i = 0; i < kWords; ++i) {
            words[i] = __shfl_down_sync(mask, words[i], delta);
        }
        T out;
        std::memcpy(&out, words, sizeof(T));
        return out;
    }
}

}  // namespace fp64_emu::policies
