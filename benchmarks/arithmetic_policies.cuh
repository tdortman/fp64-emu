#pragma once

#include "fp64_emu/df64.cuh"
#include "fp64_emu/tf72.cuh"
#include "fp64_emu/ufp64.cuh"
#include "fp64_emu/ufp64_fast.cuh"

#include <cuda/fpemu>
#include <cuda/fpmp>
#include <cuda/fpmp_math>

#include <cstdint>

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

// fdlibm e_log.c, for normal x > 0.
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
    __device__ __forceinline__ static double neg_twice(double a) {
        return __dmul_rn(a, -2.0);
    }
    __device__ __forceinline__ static bool at_most_one(double a) {
        return a <= 1.0;
    }
    __device__ __forceinline__ static int trunc_abs(double a) {
        return static_cast<int>(fabs(a));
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
        return ufp64_unpack<U>(x);
    }
    __device__ __forceinline__ static U from_int(int k) {
        if (k == 0) return {kUfp64One, -kUfp64Inf};
        int lz = __clz(abs(k));
        return {static_cast<int64_t>(k) << (29 + lz), ufp64_small_to_float(31 - lz)};
    }
    __device__ __forceinline__ static U from_uniform(uint64_t s) {
        return ufp64_sub(lit(uniform_plus_one_twice(s)), lit(3.0));
    }
    __device__ __forceinline__ static int sign(U a) {
        return (a.exp == -kUfp64Inf) ? 0 : (a.m < 0LL ? -1 : 1);
    }
    __device__ __forceinline__ static double to_double(U a) {
        return ufp64_to_double(a);
    }
    __device__ __forceinline__ static U add(U a, U b) {
        return ufp64_add(a, b);
    }
    __device__ __forceinline__ static U sub(U a, U b) {
        return ufp64_sub(a, b);
    }
    __device__ __forceinline__ static U mul(U a, U b) {
        return ufp64_mul(a, b);
    }
    __device__ __forceinline__ static U sqr(U a) {
        return ufp64_sqr(a);
    }
    __device__ __forceinline__ static U fma(U a, U b, U c) {
        return ufp64_fma(a, b, c);
    }
    __device__ __forceinline__ static U div(U a, U b) {
        return ufp64_div(a, b);
    }
    __device__ __forceinline__ static U sqrt(U a) {
        return ufp64_sqrt(a);
    }
    __device__ __forceinline__ static U neg_twice(U a) {
        return {-a.m, a.exp + 1.0f};
    }
    __device__ __forceinline__ static bool at_most_one(U a) {
        return a.exp < 0.0f || (a.exp == 0.0f && a.m <= kUfp64One);
    }
    __device__ __forceinline__ static int trunc_abs(U a) {
        if (a.exp < 0.0f) return 0;
        return static_cast<int>(llabs(a.m) >> (60 - static_cast<int>(a.exp)));
    }
    __device__ __forceinline__ static U split(U a, int& k) {
        // The high word of the significand from which fdlibm's reduction halves it.
        bool halve = (ufp64_hi(a.m) >> 8) >= 0x16A09Cu;
        k = static_cast<int>(a.exp) + (halve ? 1 : 0);
        return {a.m, halve ? -1.0f : 0.0f};
    }
    __device__ __forceinline__ static U log(U a) {
        return fdlibm_log<Unpacked>(a);
    }
};

// uFP64 for kernels made of error-free transformations.
struct UnpackedCancelling : Unpacked<ufp64> {
    __device__ __forceinline__ static ufp64 add(ufp64 a, ufp64 b) {
        return ufp64_add_cancelling(a, b);
    }
    __device__ __forceinline__ static ufp64 sub(ufp64 a, ufp64 b) {
        return ufp64_add_cancelling(a, {-b.m, b.exp});
    }
};

struct FloatFloat {
    using value = df64;
    __device__ __forceinline__ static df64 lit(double x) {
        return df64_from_double(x);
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
        return df64_to_double(a);
    }
    __device__ __forceinline__ static df64 add(df64 a, df64 b) {
        return df64_add_sota(a, b);
    }
    __device__ __forceinline__ static df64 sub(df64 a, df64 b) {
        return df64_add_sota(a, {-b.hi, -b.lo});
    }
    __device__ __forceinline__ static df64 mul(df64 a, df64 b) {
        return df64_mul_sota(a, b);
    }
    __device__ __forceinline__ static df64 sqr(df64 a) {
        return df64_mul_sota(a, a);
    }
    __device__ __forceinline__ static df64 fma(df64 a, df64 b, df64 c) {
        return df64_fma_opt(a, b, c);
    }
    __device__ __forceinline__ static df64 div(df64 a, df64 b) {
        return df64_div_opt(a, b);
    }
    __device__ __forceinline__ static df64 sqrt(df64 a) {
        return df64_sqrt_opt(a);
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
        return fdlibm_log<FloatFloat>(a);
    }
};

// CCCL float-float, with its own log.
template <typename V>
struct CcclMp2 {
    using value = V;
    __device__ __forceinline__ static value lit(double x) {
        return value(x);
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
        return cuda::experimental::fma(a, b, c);
    }
    __device__ __forceinline__ static value div(value a, value b) {
        return a / b;
    }
    __device__ __forceinline__ static value sqrt(value a) {
        return cuda::experimental::sqrt(a);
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
    __device__ __forceinline__ static value log(value a) {
        return cuda::experimental::log(a);
    }
};

using CcclFloatFloat = CcclMp2<cuda::experimental::fp32mp2_mid>;
using CcclFloatFloatHigh = CcclMp2<cuda::experimental::fp32mp2_high>;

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
            return cuda::experimental::mad(a, b, c);
        } else {
            return cuda::experimental::fma(a, b, c);
        }
    }
    __device__ __forceinline__ static V div(V a, V b) {
        return a / b;
    }
    __device__ __forceinline__ static V sqrt(V a) {
        return cuda::experimental::sqrt(a);
    }
    __device__ __forceinline__ static V neg_twice(V a) {
        return -(a + a);
    }
    __device__ __forceinline__ static bool at_most_one(V a) {
        return a <= V(1.0);
    }
    __device__ __forceinline__ static int trunc_abs(V a) {
        return abs(static_cast<int>(a));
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
        return tf72_from_double(x);
    }
    __device__ __forceinline__ static int sign(tf72 a) {
        return (a.x0 > 0.0f) - (a.x0 < 0.0f);
    }
    __device__ __forceinline__ static tf72 add(tf72 a, tf72 b) {
        return tf72_add_sota(a, b);
    }
    __device__ __forceinline__ static tf72 sub(tf72 a, tf72 b) {
        return tf72_add_sota(a, {-b.x0, -b.x1, -b.x2});
    }
    __device__ __forceinline__ static tf72 mul(tf72 a, tf72 b) {
        return tf72_mul_sota(a, b);
    }
    __device__ __forceinline__ static tf72 fma(tf72 a, tf72 b, tf72 c) {
        return tf72_fma_kouya2026(a, b, c);
    }
};

}  // namespace fp64_emu::policies
