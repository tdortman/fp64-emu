#pragma once

#include "arithmetic_policies.cuh"
#include "fp64_emu/dual_pipe.cuh"

#include <cmath>
#include <cstdint>

namespace fp64_emu::orient2d {

struct Triangle {
    double ax, ay, bx, by, cx, cy;
};

// Coordinates in units of 2^-53, all in [0, 2^53), so that doubles hold them exactly.
struct IntTriangle {
    int64_t ax, ay, bx, by, cx, cy;
};

inline int exact_sign(const IntTriangle& t) {
    __int128 det = static_cast<__int128>(t.ax - t.cx) * (t.by - t.cy) -
                   static_cast<__int128>(t.ay - t.cy) * (t.bx - t.cx);
    return (det > 0) - (det < 0);
}

// Shewchuk Stage A FP64 error-bound constant: (3 + 16 * eps) * eps for binary64.
inline constexpr double kCcwErrBoundA = 3.3306690738754716e-16;

// Returns +1 / -1 when the FP64 determinant exceeds Shewchuk's Stage A error bound, else 0.
__device__ __forceinline__ int orient2d_filter_fp64(Triangle t) {
    double detleft = __dmul_rn(__dsub_rn(t.ax, t.cx), __dsub_rn(t.by, t.cy));
    double detright = __dmul_rn(__dsub_rn(t.ay, t.cy), __dsub_rn(t.bx, t.cx));
    double det = __dsub_rn(detleft, detright);
    double detsum = ::fabs(detleft) + ::fabs(detright);
    double errbound = __dmul_rn(kCcwErrBoundA, detsum);
    if (det > errbound) return 1;
    if (det < -errbound) return -1;
    return 0;
}

inline int orient2d_filter_fp64_host(const Triangle& t) {
    // Prevent contraction so the host filter matches device __dsub_rn / __dmul_rn semantics.
    volatile double dx1 = t.ax - t.cx;
    volatile double dy2 = t.by - t.cy;
    volatile double dy1 = t.ay - t.cy;
    volatile double dx2 = t.bx - t.cx;
    volatile double detleft = dx1 * dy2;
    volatile double detright = dy1 * dx2;
    volatile double det = detleft - detright;
    double detsum = std::fabs(detleft) + std::fabs(detright);
    double errbound = kCcwErrBoundA * detsum;
    if (det > errbound) return 1;
    if (det < -errbound) return -1;
    return 0;
}

// ============================================================================
// Exact Policy-Based Shewchuk Expansion (binary64-rounded EFTs)
// ============================================================================

template <typename P>
__device__ __forceinline__ void
two_sum(typename P::value a, typename P::value b, typename P::value& sum, typename P::value& err) {
    typename P::value s = P::add(a, b);
    typename P::value bv = P::sub(s, a);
    typename P::value av = P::sub(s, bv);
    err = P::add(P::sub(a, av), P::sub(b, bv));
    sum = s;
}

template <typename P>
__device__ __noinline__ void two_sum_call(
    typename P::value a,
    typename P::value b,
    typename P::value& sum,
    typename P::value& err
) {
    two_sum<P>(a, b, sum, err);
}

template <typename P, bool Inline>
__device__ __forceinline__ int8_t orient2d_policy(Triangle t) {
    using T = typename P::value;
    T ax = P::lit(t.ax), ay = P::lit(t.ay), bx = P::lit(t.bx), by = P::lit(t.by);
    T cx = P::lit(t.cx), cy = P::lit(t.cy);

    // ax*by - ay*bx + bx*cy - by*cx + cx*ay - cy*ax, one operand negated per subtracted term.
    T zero = P::lit(0.0);
    const T lhs[6] = {ax, P::sub(zero, ay), bx, P::sub(zero, by), cx, P::sub(zero, cy)};
    const T rhs[6] = {by, bx, cy, cx, ay, ax};

    T e[12];
    _Pragma("unroll")
    for (int k = 0; k < 6; ++k) {
        T p = P::mul(lhs[k], rhs[k]);
        T terms[2] = {P::fma(lhs[k], rhs[k], P::sub(zero, p)), p};
        _Pragma("unroll")
        for (int j = 0; j < 2; ++j) {
            T q = terms[j];
            _Pragma("unroll")
            for (int l = 0; l < 2 * k + j; ++l) {
                if constexpr (Inline) {
                    two_sum<P>(q, e[l], q, e[l]);
                } else {
                    two_sum_call<P>(q, e[l], q, e[l]);
                }
            }
            e[2 * k + j] = q;
        }
    }

    // Components do not overlap, so the largest nonzero one has the sign of the sum.
    int sign = 0;
    _Pragma("unroll")
    for (auto val : e) {
        int s = P::sign(val);
        sign = (s != 0) ? s : sign;
    }
    return static_cast<int8_t>(sign);
}

// ============================================================================
// Alternative Exact 1: Plain 128-bit Integer (bounded fixed-grid (-1, 1) at 2^-53)
// ============================================================================

__device__ __forceinline__ int64_t double_to_q53(double x) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto raw_exp = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
    uint64_t mant = (bits & 0x000FFFFFFFFFFFFFULL) | 0x0010000000000000ULL;
    uint64_t mag;
    // PTX clamps shifts >= 64 to 0, handling zero (raw_exp == 0) and |x| >= 1 (wrap) cleanly.
    asm("shr.u64 %0, %1, %2;" : "=l"(mag) : "l"(mant), "r"(1022u - raw_exp));
    auto s64 = static_cast<uint64_t>(static_cast<int64_t>(bits) >> 63);
    return static_cast<int64_t>((mag ^ s64) - s64);
}

__device__ __forceinline__ int8_t orient2d_int128_bounded(Triangle t) {
    int64_t ax = double_to_q53(t.ax);
    int64_t ay = double_to_q53(t.ay);
    int64_t bx = double_to_q53(t.bx);
    int64_t by = double_to_q53(t.by);
    int64_t cx = double_to_q53(t.cx);
    int64_t cy = double_to_q53(t.cy);

    int64_t dx1 = ax - cx;
    int64_t dy2 = by - cy;
    int64_t dy1 = ay - cy;
    int64_t dx2 = bx - cx;

    uint64_t p1_lo = static_cast<uint64_t>(dx1) * static_cast<uint64_t>(dy2);
    int64_t p1_hi = __mul64hi(dx1, dy2);
    uint64_t p2_lo = static_cast<uint64_t>(dy1) * static_cast<uint64_t>(dx2);
    int64_t p2_hi = __mul64hi(dy1, dx2);

    if (p1_hi != p2_hi) return p1_hi > p2_hi ? 1 : -1;
    if (p1_lo != p2_lo) return p1_lo > p2_lo ? 1 : -1;
    return 0;
}

// ============================================================================
// Alternative Exact 2: Shewchuk Expansion Built Directly from FP32
// ============================================================================

__device__ __forceinline__ void fp32_two_sum(float a, float b, float& s, float& e) {
    s = __fadd_rn(a, b);
    float bv = __fsub_rn(s, a);
    float av = __fsub_rn(s, bv);
    e = __fadd_rn(__fsub_rn(a, av), __fsub_rn(b, bv));
}

__device__ __forceinline__ void fp32_two_prod(float a, float b, float& p, float& e) {
    p = __fmul_rn(a, b);
    e = __fmaf_rn(a, b, -p);
}

__device__ __forceinline__ bool
encode_fp32_piece(uint32_t m, int32_t pow2, uint32_t sign, float& out) {
    if (m == 0u) return false;
    int msb = 31 - __clz(m);
    int32_t biased = pow2 + msb + 127;
    if (biased <= 0) return false;
    if (biased >= 255) {
        out = __uint_as_float(sign | 0x7F800000u);
        return true;
    }
    uint32_t fmant = (m << (23 - msb)) & 0x007FFFFFu;
    out = __uint_as_float(sign | (static_cast<uint32_t>(biased) << 23) | fmant);
    return true;
}

// Pure-integer exact split of an IEEE-754 double into 0..3 ascending non-overlapping floats.
// Underflows biased <= 0 return 0; overflows biased >= 255 emit signed Inf.
__device__ __forceinline__ int double_to_fp32_exp(double x, float out[3]) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    uint32_t sign = static_cast<uint32_t>(bits >> 32) & 0x80000000u;
    auto raw_exp = static_cast<int32_t>((bits >> 52) & 0x7FFULL);
    uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
    if (raw_exp == 0x7FF) {
        out[0] = __uint_as_float(sign | (frac != 0ULL ? 0x7FC00000u : 0x7F800000u));
        return 1;
    }
    if (raw_exp == 0 && frac == 0ULL) return 0;

    int32_t e;
    uint64_t mant;
    if (raw_exp == 0) {
        int lz = __clzll(frac);
        mant = frac << (lz - 11);
        e = -1011 - lz;
    } else {
        mant = (1ULL << 52) | frac;
        e = raw_exp - 1023;
    }

    auto m2 = static_cast<uint32_t>(mant & 0x1Fu);
    auto m1 = static_cast<uint32_t>((mant >> 5) & 0xFFFFFFu);
    auto m0 = static_cast<uint32_t>(mant >> 29);

    int len = 0;
    float f;
    if (encode_fp32_piece(m2, e - 52, sign, f)) out[len++] = f;
    if (encode_fp32_piece(m1, e - 47, sign, f)) out[len++] = f;
    if (encode_fp32_piece(m0, e - 23, sign, f)) out[len++] = f;
    return len;
}

__device__ __forceinline__ int
fp32_fast_expansion_sum_zeroelim(const float* e, int elen, const float* f, int flen, float* h) {
    if (elen == 0) {
        int hidx = 0;
        for (int i = 0; i < flen; ++i) {
            if (f[i] != 0.0f) h[hidx++] = f[i];
        }
        return hidx;
    }
    if (flen == 0) {
        int hidx = 0;
        for (int i = 0; i < elen; ++i) {
            if (e[i] != 0.0f) h[hidx++] = e[i];
        }
        return hidx;
    }

    int eidx = 0, fidx = 0, hidx = 0;
    float enow = e[0];
    float fnow = f[0];
    float Q;
    if (fabsf(fnow) <= fabsf(enow)) {
        Q = fnow;
        fnow = (++fidx < flen) ? f[fidx] : 0.0f;
    } else {
        Q = enow;
        enow = (++eidx < elen) ? e[eidx] : 0.0f;
    }
    while (eidx < elen || fidx < flen) {
        float next;
        if (fidx >= flen || (eidx < elen && fabsf(enow) < fabsf(fnow))) {
            next = enow;
            enow = (++eidx < elen) ? e[eidx] : 0.0f;
        } else {
            next = fnow;
            fnow = (++fidx < flen) ? f[fidx] : 0.0f;
        }
        float Qnew, hh;
        fp32_two_sum(Q, next, Qnew, hh);
        Q = Qnew;
        if (hh != 0.0f) h[hidx++] = hh;
    }
    if (Q != 0.0f) h[hidx++] = Q;
    return hidx;
}

__device__ __forceinline__ int
fp32_scale_expansion_zeroelim(const float* e, int elen, float b, float* h) {
    if (elen == 0 || b == 0.0f) return 0;
    float Q, hh;
    int hidx = 0;
    fp32_two_prod(e[0], b, Q, hh);
    if (hh != 0.0f) h[hidx++] = hh;
    for (int i = 1; i < elen; ++i) {
        float p, pl, sum, err;
        fp32_two_prod(e[i], b, p, pl);
        fp32_two_sum(Q, pl, sum, err);
        if (err != 0.0f) h[hidx++] = err;
        fp32_two_sum(p, sum, Q, hh);
        if (hh != 0.0f) h[hidx++] = hh;
    }
    if (Q != 0.0f) h[hidx++] = Q;
    return hidx;
}

__device__ __forceinline__ int fp32_compress(const float* e, int elen, float* h) {
    if (elen == 0) return 0;
    float Q = e[elen - 1];
    int bottom = elen;
    for (int i = elen - 2; i >= 0; --i) {
        float Qnew, q;
        fp32_two_sum(Q, e[i], Qnew, q);
        if (q != 0.0f) {
            h[--bottom] = Qnew;
            Q = q;
        } else {
            Q = Qnew;
        }
    }
    int top = 0;
    for (int i = bottom; i < elen; ++i) {
        float Qnew, q;
        fp32_two_sum(h[i], Q, Qnew, q);
        if (q != 0.0f) h[top++] = q;
        Q = Qnew;
    }
    if (Q != 0.0f) h[top++] = Q;
    return top;
}

__device__ __forceinline__ int
fp32_sub_exp(const float* a, int alen, const float* b, int blen, float out[6]) {
    float nb[3];
    for (int i = 0; i < blen; ++i) nb[i] = -b[i];
    int len = fp32_fast_expansion_sum_zeroelim(a, alen, nb, blen, out);
    if (len > 3) {
        float tmp[6];
        len = fp32_compress(out, len, tmp);
        for (int i = 0; i < len; ++i) out[i] = tmp[i];
    }
    return len;
}

__device__ __forceinline__ int
fp32_mul_exp(const float* a, int alen, const float* b, int blen, float out[48]) {
    if (alen == 0 || blen == 0) return 0;
    int len = 0;
    float term[12];
    float tmp[48];
    for (int i = 0; i < blen; ++i) {
        int tlen = fp32_scale_expansion_zeroelim(a, alen, b[i], term);
        if (tlen == 0) continue;
        if (len == 0) {
            for (int k = 0; k < tlen; ++k) out[k] = term[k];
            len = tlen;
        } else {
            len = fp32_fast_expansion_sum_zeroelim(out, len, term, tlen, tmp);
            if (len > 24) {
                len = fp32_compress(tmp, len, out);
            } else {
                for (int k = 0; k < len; ++k) out[k] = tmp[k];
            }
        }
    }
    return len;
}

__device__ __forceinline__ int8_t orient2d_fp32_expansion(Triangle t) {
    float ax[3], ay[3], bx[3], by[3], cx[3], cy[3];
    int lax = double_to_fp32_exp(t.ax, ax);
    int lay = double_to_fp32_exp(t.ay, ay);
    int lbx = double_to_fp32_exp(t.bx, bx);
    int lby = double_to_fp32_exp(t.by, by);
    int lcx = double_to_fp32_exp(t.cx, cx);
    int lcy = double_to_fp32_exp(t.cy, cy);

    float dx1[6], dy2[6], dy1[6], dx2[6];
    int ldx1 = fp32_sub_exp(ax, lax, cx, lcx, dx1);
    int ldy2 = fp32_sub_exp(by, lby, cy, lcy, dy2);
    int ldy1 = fp32_sub_exp(ay, lay, cy, lcy, dy1);
    int ldx2 = fp32_sub_exp(bx, lbx, cx, lcx, dx2);

    float p1[48], p2[48];
    int lp1 = fp32_mul_exp(dx1, ldx1, dy2, ldy2, p1);
    int lp2 = fp32_mul_exp(dy1, ldy1, dx2, ldx2, p2);
    for (int i = 0; i < lp2; ++i) p2[i] = -p2[i];

    float det[64];
    int ldet = fp32_fast_expansion_sum_zeroelim(p1, lp1, p2, lp2, det);
    if (ldet == 0) return 0;
    float top = det[ldet - 1];
    return static_cast<int8_t>((top > 0.0f) - (top < 0.0f));
}

// ============================================================================
// Exact-Stage Tags & Kernels (unfiltered, fused filtered, compacted filtered)
// ============================================================================

template <typename P, bool Inline>
struct ExactPolicyTag {
    __device__ __noinline__ static int8_t eval(Triangle t) {
        return orient2d_policy<P, Inline>(t);
    }
};

struct ExactFp32ExpansionTag {
    __device__ __noinline__ static int8_t eval(Triangle t) {
        return orient2d_fp32_expansion(t);
    }
};

struct ExactInt128BoundedTag {
    __device__ __noinline__ static int8_t eval(Triangle t) {
        return orient2d_int128_bounded(t);
    }
};

template <typename P, bool Inline>
__global__ void k_orient2d(const Triangle* __restrict__ in, int8_t* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = orient2d_policy<P, Inline>(in[i]);
}

template <bool Inline>
__global__ void k_orient2d_dual(const Triangle* __restrict__ in, int8_t* __restrict__ out, int n) {
    const int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    if ((threadIdx.x >> 5) < 2) {
        out[i] = orient2d_policy<policies::Native, Inline>(in[i]);
    } else {
        out[i] = orient2d_policy<policies::UnpackedCancelling, Inline>(in[i]);
    }
}

template <typename P, bool Inline, int BlockSize>
__global__ void
k_orient2d_ws(const Triangle* __restrict__ in, int8_t* __restrict__ out, int n, int* next_idx) {
    dual_pipe::for_each_tile(next_idx, n, BlockSize, [&](int base) {
        const int i = base + static_cast<int>(threadIdx.x);
        if (i < n) out[i] = orient2d_policy<P, Inline>(in[i]);
    });
}

__global__ void
k_orient2d_fp32_expansion(const Triangle* __restrict__ in, int8_t* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = orient2d_fp32_expansion(in[i]);
}

__global__ void
k_orient2d_int128_bounded(const Triangle* __restrict__ in, int8_t* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = orient2d_int128_bounded(in[i]);
}

template <typename ExactTag>
__global__ void
k_orient2d_filtered_fused(const Triangle* __restrict__ in, int8_t* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    Triangle t = in[i];
    auto s = static_cast<int8_t>(orient2d_filter_fp64(t));
    if (__builtin_expect(s == 0, 0)) {
        s = ExactTag::eval(t);
    }
    out[i] = s;
}

// Single-pass Stage A filter with warp-ballot compaction of uncertain indices (avoids a
// separate cub::DeviceSelect pass over the triangle array).
__global__ void k_orient2d_filter_compact(
    const Triangle* __restrict__ in,
    int8_t* __restrict__ out,
    uint32_t* __restrict__ failed_idx,
    uint32_t* __restrict__ failed_count,
    int n
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    bool failed = false;
    if (i < n) {
        auto s = static_cast<int8_t>(orient2d_filter_fp64(in[i]));
        out[i] = s;
        failed = (s == 0);
    }
    unsigned mask = __ballot_sync(0xFFFFFFFFu, failed);
    if (mask != 0u) {
        int lane = threadIdx.x & 31;
        uint32_t base = 0u;
        if (lane == 0) base = atomicAdd(failed_count, static_cast<uint32_t>(__popc(mask)));
        base = __shfl_sync(0xFFFFFFFFu, base, 0);
        if (failed) {
            auto offset = static_cast<uint32_t>(__popc(mask & ((1u << lane) - 1u)));
            failed_idx[base + offset] = static_cast<uint32_t>(i);
        }
    }
}

template <typename ExactTag>
__global__ void k_orient2d_exact_indexed(
    const Triangle* __restrict__ in,
    const uint32_t* __restrict__ failed_idx,
    const uint32_t* __restrict__ failed_count,
    int8_t* __restrict__ out
) {
    uint32_t n_fail = *failed_count;
    uint32_t stride = gridDim.x * blockDim.x;
    for (uint32_t k = blockIdx.x * blockDim.x + threadIdx.x; k < n_fail; k += stride) {
        uint32_t idx = failed_idx[k];
        out[idx] = ExactTag::eval(in[idx]);
    }
}

}  // namespace fp64_emu::orient2d
