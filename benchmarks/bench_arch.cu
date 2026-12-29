#include <cuda_fp16.h>
#include <cstdint>
#include <cstdio>
#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/stream>
#include <exception>
#include <string>

// Microarchitecture throughput & concurrency probe (sm_80+).
// Each kernel executes ITERS unrolled iterations across 8 independent accumulators
// per thread to saturate throughput and hide 4-cycle ALU / MMA latencies.

static constexpr int kBlockSize = 256;
static constexpr int kIters = 4096;  // unrolled inner ops = kIters * 8

__global__ void k_ffma(float* out, float a, float b) {
    float c0 = threadIdx.x * 0.001f + 1.0f, c1 = c0 + 1.0f, c2 = c0 + 2.0f, c3 = c0 + 3.0f;
    float c4 = c0 + 4.0f, c5 = c0 + 5.0f, c6 = c0 + 6.0f, c7 = c0 + 7.0f;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        c0 = fmaf(c0, a, b);
        c1 = fmaf(c1, a, b);
        c2 = fmaf(c2, a, b);
        c3 = fmaf(c3, a, b);
        c4 = fmaf(c4, a, b);
        c5 = fmaf(c5, a, b);
        c6 = fmaf(c6, a, b);
        c7 = fmaf(c7, a, b);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 + c1 + c2 + c3 + c4 + c5 + c6 + c7;
}

__global__ void k_hfma2(float* out, float a_val, float b_val) {
    __half2 a = __float2half2_rn(a_val);
    __half2 b = __float2half2_rn(b_val);
    __half2 c0 = __float2half2_rn(threadIdx.x * 0.001f + 1.0f);
    __half2 c1 = c0, c2 = c0, c3 = c0, c4 = c0, c5 = c0, c6 = c0, c7 = c0;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        c0 = __hfma2(c0, a, b);
        c1 = __hfma2(c1, a, b);
        c2 = __hfma2(c2, a, b);
        c3 = __hfma2(c3, a, b);
        c4 = __hfma2(c4, a, b);
        c5 = __hfma2(c5, a, b);
        c6 = __hfma2(c6, a, b);
        c7 = __hfma2(c7, a, b);
    }
    __half2 s = __hadd2(
        __hadd2(__hadd2(c0, c1), __hadd2(c2, c3)), __hadd2(__hadd2(c4, c5), __hadd2(c6, c7))
    );
    out[blockIdx.x * blockDim.x + threadIdx.x] = __half2float(s.x) + __half2float(s.y);
}

__global__ void k_imad(uint32_t* out, uint32_t a, uint32_t b) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    uint32_t c4 = c0 + 4u, c5 = c0 + 5u, c6 = c0 + 6u, c7 = c0 + 7u;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        c0 = c0 * a + b;
        c1 = c1 * a + b;
        c2 = c2 * a + b;
        c3 = c3 * a + b;
        c4 = c4 * a + b;
        c5 = c5 * a + b;
        c6 = c6 * a + b;
        c7 = c7 * a + b;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_imad_hi(uint32_t* out, uint32_t a, uint32_t b) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    uint32_t c4 = c0 + 4u, c5 = c0 + 5u, c6 = c0 + 6u, c7 = c0 + 7u;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        asm("mad.hi.u32 %0, %0, %1, %2;" : "+r"(c0) : "r"(a), "r"(b));
        asm("mad.hi.u32 %0, %0, %1, %2;" : "+r"(c1) : "r"(a), "r"(b));
        asm("mad.hi.u32 %0, %0, %1, %2;" : "+r"(c2) : "r"(a), "r"(b));
        asm("mad.hi.u32 %0, %0, %1, %2;" : "+r"(c3) : "r"(a), "r"(b));
        asm("mad.hi.u32 %0, %0, %1, %2;" : "+r"(c4) : "r"(a), "r"(b));
        asm("mad.hi.u32 %0, %0, %1, %2;" : "+r"(c5) : "r"(a), "r"(b));
        asm("mad.hi.u32 %0, %0, %1, %2;" : "+r"(c6) : "r"(a), "r"(b));
        asm("mad.hi.u32 %0, %0, %1, %2;" : "+r"(c7) : "r"(a), "r"(b));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_imad_wide(uint64_t* out, uint32_t a, uint32_t b) {
    uint64_t c0 = threadIdx.x + 1ULL, c1 = c0 + 1ULL, c2 = c0 + 2ULL, c3 = c0 + 3ULL;
    uint64_t c4 = c0 + 4ULL, c5 = c0 + 5ULL, c6 = c0 + 6ULL, c7 = c0 + 7ULL;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        auto l0 = static_cast<uint32_t>(c0), l1 = static_cast<uint32_t>(c1);
        auto l2 = static_cast<uint32_t>(c2), l3 = static_cast<uint32_t>(c3);
        auto l4 = static_cast<uint32_t>(c4), l5 = static_cast<uint32_t>(c5);
        auto l6 = static_cast<uint32_t>(c6), l7 = static_cast<uint32_t>(c7);
        asm volatile("mad.wide.u32 %0, %1, %2, %0;" : "+l"(c0) : "r"(l0), "r"(a));
        asm volatile("mad.wide.u32 %0, %1, %2, %0;" : "+l"(c1) : "r"(l1), "r"(b));
        asm volatile("mad.wide.u32 %0, %1, %2, %0;" : "+l"(c2) : "r"(l2), "r"(a));
        asm volatile("mad.wide.u32 %0, %1, %2, %0;" : "+l"(c3) : "r"(l3), "r"(b));
        asm volatile("mad.wide.u32 %0, %1, %2, %0;" : "+l"(c4) : "r"(l4), "r"(a));
        asm volatile("mad.wide.u32 %0, %1, %2, %0;" : "+l"(c5) : "r"(l5), "r"(b));
        asm volatile("mad.wide.u32 %0, %1, %2, %0;" : "+l"(c6) : "r"(l6), "r"(a));
        asm volatile("mad.wide.u32 %0, %1, %2, %0;" : "+l"(c7) : "r"(l7), "r"(b));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_iadd64(uint64_t* out, uint64_t a, uint64_t b) {
    uint64_t c0 = threadIdx.x + 1ULL, c1 = c0 + 1ULL, c2 = c0 + 2ULL, c3 = c0 + 3ULL;
    uint64_t c4 = c0 + 4ULL, c5 = c0 + 5ULL, c6 = c0 + 6ULL, c7 = c0 + 7ULL;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        asm volatile("add.u64 %0, %0, %1;" : "+l"(c0) : "l"(a));
        asm volatile("add.u64 %0, %0, %1;" : "+l"(c1) : "l"(b));
        asm volatile("add.u64 %0, %0, %1;" : "+l"(c2) : "l"(a));
        asm volatile("add.u64 %0, %0, %1;" : "+l"(c3) : "l"(b));
        asm volatile("add.u64 %0, %0, %1;" : "+l"(c4) : "l"(a));
        asm volatile("add.u64 %0, %0, %1;" : "+l"(c5) : "l"(b));
        asm volatile("add.u64 %0, %0, %1;" : "+l"(c6) : "l"(a));
        asm volatile("add.u64 %0, %0, %1;" : "+l"(c7) : "l"(b));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_mul64hi(uint64_t* out, int64_t a) {
    int64_t c0 = threadIdx.x + 1LL, c1 = c0 + 1LL, c2 = c0 + 2LL, c3 = c0 + 3LL;
    int64_t c4 = c0 + 4LL, c5 = c0 + 5LL, c6 = c0 + 6LL, c7 = c0 + 7LL;
    constexpr int kMIters = kIters / 4;
    _Pragma("unroll 8")
    for (int i = 0; i < kMIters; ++i) {
        c0 = __mul64hi(c0, a);
        c1 = __mul64hi(c1, a);
        c2 = __mul64hi(c2, a);
        c3 = __mul64hi(c3, a);
        c4 = __mul64hi(c4, a);
        c5 = __mul64hi(c5, a);
        c6 = __mul64hi(c6, a);
        c7 = __mul64hi(c7, a);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        static_cast<uint64_t>(c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7);
}

__global__ void k_iadd3(uint32_t* out, uint32_t a, uint32_t b) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    uint32_t c4 = c0 + 4u, c5 = c0 + 5u, c6 = c0 + 6u, c7 = c0 + 7u;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        asm("add.u32 %0, %0, %1;" : "+r"(c0) : "r"(a));
        asm("add.u32 %0, %0, %1;" : "+r"(c1) : "r"(b));
        asm("add.u32 %0, %0, %1;" : "+r"(c2) : "r"(a));
        asm("add.u32 %0, %0, %1;" : "+r"(c3) : "r"(b));
        asm("add.u32 %0, %0, %1;" : "+r"(c4) : "r"(a));
        asm("add.u32 %0, %0, %1;" : "+r"(c5) : "r"(b));
        asm("add.u32 %0, %0, %1;" : "+r"(c6) : "r"(a));
        asm("add.u32 %0, %0, %1;" : "+r"(c7) : "r"(b));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_iadd3_real(uint32_t* out, uint32_t a, uint32_t b) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    uint32_t c4 = c0 + 4u, c5 = c0 + 5u, c6 = c0 + 6u, c7 = c0 + 7u;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        asm volatile("add.u32 %0, %0, %1;\n add.u32 %0, %0, %2;" : "+r"(c0) : "r"(a), "r"(b));
        asm volatile("add.u32 %0, %0, %1;\n add.u32 %0, %0, %2;" : "+r"(c1) : "r"(a), "r"(b));
        asm volatile("add.u32 %0, %0, %1;\n add.u32 %0, %0, %2;" : "+r"(c2) : "r"(a), "r"(b));
        asm volatile("add.u32 %0, %0, %1;\n add.u32 %0, %0, %2;" : "+r"(c3) : "r"(a), "r"(b));
        asm volatile("add.u32 %0, %0, %1;\n add.u32 %0, %0, %2;" : "+r"(c4) : "r"(a), "r"(b));
        asm volatile("add.u32 %0, %0, %1;\n add.u32 %0, %0, %2;" : "+r"(c5) : "r"(a), "r"(b));
        asm volatile("add.u32 %0, %0, %1;\n add.u32 %0, %0, %2;" : "+r"(c6) : "r"(a), "r"(b));
        asm volatile("add.u32 %0, %0, %1;\n add.u32 %0, %0, %2;" : "+r"(c7) : "r"(a), "r"(b));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_lop3(uint32_t* out, uint32_t a, uint32_t b) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    uint32_t c4 = c0 + 4u, c5 = c0 + 5u, c6 = c0 + 6u, c7 = c0 + 7u;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        asm volatile("lop3.b32 %0, %0, %1, %2, 0x96;" : "+r"(c0) : "r"(a), "r"(b));
        asm volatile("lop3.b32 %0, %0, %1, %2, 0x96;" : "+r"(c1) : "r"(a), "r"(b));
        asm volatile("lop3.b32 %0, %0, %1, %2, 0x96;" : "+r"(c2) : "r"(a), "r"(b));
        asm volatile("lop3.b32 %0, %0, %1, %2, 0x96;" : "+r"(c3) : "r"(a), "r"(b));
        asm volatile("lop3.b32 %0, %0, %1, %2, 0x96;" : "+r"(c4) : "r"(a), "r"(b));
        asm volatile("lop3.b32 %0, %0, %1, %2, 0x96;" : "+r"(c5) : "r"(a), "r"(b));
        asm volatile("lop3.b32 %0, %0, %1, %2, 0x96;" : "+r"(c6) : "r"(a), "r"(b));
        asm volatile("lop3.b32 %0, %0, %1, %2, 0x96;" : "+r"(c7) : "r"(a), "r"(b));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_clz(uint32_t* out) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    uint32_t c4 = c0 + 4u, c5 = c0 + 5u, c6 = c0 + 6u, c7 = c0 + 7u;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        asm volatile("clz.b32 %0, %0;" : "+r"(c0));
        asm volatile("clz.b32 %0, %0;" : "+r"(c1));
        asm volatile("clz.b32 %0, %0;" : "+r"(c2));
        asm volatile("clz.b32 %0, %0;" : "+r"(c3));
        asm volatile("clz.b32 %0, %0;" : "+r"(c4));
        asm volatile("clz.b32 %0, %0;" : "+r"(c5));
        asm volatile("clz.b32 %0, %0;" : "+r"(c6));
        asm volatile("clz.b32 %0, %0;" : "+r"(c7));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_overlap_ffma_dfma(double* out, float fa, float fb, double da, double db) {
    float f0 = threadIdx.x * 0.001f + 1.0f, f1 = f0 + 1.0f, f2 = f0 + 2.0f, f3 = f0 + 3.0f;
    double d0 = threadIdx.x * 0.001 + 1.0, d1 = d0 + 1.0;
    constexpr int kOIters = kIters / 4;
    _Pragma("unroll 4")
    for (int i = 0; i < kOIters; ++i) {
        _Pragma("unroll")
        for (int j = 0; j < 16; ++j) {
            f0 = fmaf(f0, fa, fb);
            f1 = fmaf(f1, fa, fb);
            f2 = fmaf(f2, fa, fb);
            f3 = fmaf(f3, fa, fb);
        }
        d0 = fma(d0, da, db);
        d1 = fma(d1, da, db);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = d0 + d1 + static_cast<double>(f0 + f1 + f2 + f3);
}

__global__ void k_shf(uint32_t* out, uint32_t a, uint32_t s) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    uint32_t c4 = c0 + 4u, c5 = c0 + 5u, c6 = c0 + 6u, c7 = c0 + 7u;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        c0 = __funnelshift_r(c0, a, s);
        c1 = __funnelshift_r(c1, a, s);
        c2 = __funnelshift_r(c2, a, s);
        c3 = __funnelshift_r(c3, a, s);
        c4 = __funnelshift_r(c4, a, s);
        c5 = __funnelshift_r(c5, a, s);
        c6 = __funnelshift_r(c6, a, s);
        c7 = __funnelshift_r(c7, a, s);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_dp4a(int32_t* out, int32_t a, int32_t b) {
    int32_t c0 = threadIdx.x + 1, c1 = c0 + 1, c2 = c0 + 2, c3 = c0 + 3;
    int32_t c4 = c0 + 4, c5 = c0 + 5, c6 = c0 + 6, c7 = c0 + 7;
    _Pragma("unroll 16")
    for (int i = 0; i < kIters; ++i) {
        c0 = __dp4a(c0, a, b);
        c1 = __dp4a(c1, a, b);
        c2 = __dp4a(c2, a, b);
        c3 = __dp4a(c3, a, b);
        c4 = __dp4a(c4, a, b);
        c5 = __dp4a(c5, a, b);
        c6 = __dp4a(c6, a, b);
        c7 = __dp4a(c7, a, b);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 ^ c1 ^ c2 ^ c3 ^ c4 ^ c5 ^ c6 ^ c7;
}

__global__ void k_dfma(double* out, double a, double b) {
    double c0 = threadIdx.x * 0.001 + 1.0, c1 = c0 + 1.0, c2 = c0 + 2.0, c3 = c0 + 3.0;
    double c4 = c0 + 4.0, c5 = c0 + 5.0, c6 = c0 + 6.0, c7 = c0 + 7.0;
    constexpr int kDIters = kIters / 16;
    _Pragma("unroll 8")
    for (int i = 0; i < kDIters; ++i) {
        c0 = fma(c0, a, b);
        c1 = fma(c1, a, b);
        c2 = fma(c2, a, b);
        c3 = fma(c3, a, b);
        c4 = fma(c4, a, b);
        c5 = fma(c5, a, b);
        c6 = fma(c6, a, b);
        c7 = fma(c7, a, b);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 + c1 + c2 + c3 + c4 + c5 + c6 + c7;
}

__global__ void k_ddiv(double* out, double a) {
    double c0 = threadIdx.x * 0.001 + 1.5, c1 = c0 + 1.0, c2 = c0 + 2.0, c3 = c0 + 3.0;
    double c4 = c0 + 4.0, c5 = c0 + 5.0, c6 = c0 + 6.0, c7 = c0 + 7.0;
    constexpr int kDIters = kIters / 64;
    _Pragma("unroll 4")
    for (int i = 0; i < kDIters; ++i) {
        c0 = __ddiv_rn(a, c0);
        c1 = __ddiv_rn(a, c1);
        c2 = __ddiv_rn(a, c2);
        c3 = __ddiv_rn(a, c3);
        c4 = __ddiv_rn(a, c4);
        c5 = __ddiv_rn(a, c5);
        c6 = __ddiv_rn(a, c6);
        c7 = __ddiv_rn(a, c7);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 + c1 + c2 + c3 + c4 + c5 + c6 + c7;
}

__global__ void k_dsqrt(double* out) {
    double c0 = threadIdx.x * 0.001 + 1.5, c1 = c0 + 1.0, c2 = c0 + 2.0, c3 = c0 + 3.0;
    double c4 = c0 + 4.0, c5 = c0 + 5.0, c6 = c0 + 6.0, c7 = c0 + 7.0;
    constexpr int kDIters = kIters / 64;
    _Pragma("unroll 4")
    for (int i = 0; i < kDIters; ++i) {
        c0 = __dsqrt_rn(c0 + 2.0);
        c1 = __dsqrt_rn(c1 + 2.0);
        c2 = __dsqrt_rn(c2 + 2.0);
        c3 = __dsqrt_rn(c3 + 2.0);
        c4 = __dsqrt_rn(c4 + 2.0);
        c5 = __dsqrt_rn(c5 + 2.0);
        c6 = __dsqrt_rn(c6 + 2.0);
        c7 = __dsqrt_rn(c7 + 2.0);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 + c1 + c2 + c3 + c4 + c5 + c6 + c7;
}

__global__ void k_rcp64h(double* out) {
    double c0 = threadIdx.x * 0.001 + 1.5, c1 = c0 + 1.0, c2 = c0 + 2.0, c3 = c0 + 3.0;
    double c4 = c0 + 4.0, c5 = c0 + 5.0, c6 = c0 + 6.0, c7 = c0 + 7.0;
    constexpr int kRIters = kIters / 4;
    _Pragma("unroll 8")
    for (int i = 0; i < kRIters; ++i) {
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(c0));
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(c1));
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(c2));
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(c3));
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(c4));
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(c5));
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(c6));
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(c7));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 + c1 + c2 + c3 + c4 + c5 + c6 + c7;
}

__global__ void k_rsq64h(double* out) {
    double c0 = threadIdx.x * 0.001 + 1.5, c1 = c0 + 1.0, c2 = c0 + 2.0, c3 = c0 + 3.0;
    double c4 = c0 + 4.0, c5 = c0 + 5.0, c6 = c0 + 6.0, c7 = c0 + 7.0;
    constexpr int kRIters = kIters / 4;
    _Pragma("unroll 8")
    for (int i = 0; i < kRIters; ++i) {
        asm("rsqrt.approx.ftz.f64 %0, %0;" : "+d"(c0));
        asm("rsqrt.approx.ftz.f64 %0, %0;" : "+d"(c1));
        asm("rsqrt.approx.ftz.f64 %0, %0;" : "+d"(c2));
        asm("rsqrt.approx.ftz.f64 %0, %0;" : "+d"(c3));
        asm("rsqrt.approx.ftz.f64 %0, %0;" : "+d"(c4));
        asm("rsqrt.approx.ftz.f64 %0, %0;" : "+d"(c5));
        asm("rsqrt.approx.ftz.f64 %0, %0;" : "+d"(c6));
        asm("rsqrt.approx.ftz.f64 %0, %0;" : "+d"(c7));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = c0 + c1 + c2 + c3 + c4 + c5 + c6 + c7;
}

__global__ void k_mma_s8(int32_t* out, uint32_t a0, uint32_t b0) {
    uint32_t a1 = a0 ^ 0x11111111u, a2 = a0 ^ 0x22222222u, a3 = a0 ^ 0x33333333u;
    uint32_t b1 = b0 ^ 0x01010101u;
    int32_t d0 = threadIdx.x, d1 = 1, d2 = 2, d3 = 3;
    int32_t e0 = threadIdx.x, e1 = 4, e2 = 5, e3 = 6;
    constexpr int kMIters = kIters / 2;
    _Pragma("unroll 8")
    for (int i = 0; i < kMIters; ++i) {
        asm volatile(
            "mma.sync.aligned.m16n8k32.row.col.s32.s8.s8.s32 "
            "{%0,%1,%2,%3}, {%4,%5,%6,%7}, {%8,%9}, {%0,%1,%2,%3};\n"
            : "+r"(d0), "+r"(d1), "+r"(d2), "+r"(d3)
            : "r"(a0), "r"(a1), "r"(a2), "r"(a3), "r"(b0), "r"(b1)
        );
        asm volatile(
            "mma.sync.aligned.m16n8k32.row.col.s32.s8.s8.s32 "
            "{%0,%1,%2,%3}, {%4,%5,%6,%7}, {%8,%9}, {%0,%1,%2,%3};\n"
            : "+r"(e0), "+r"(e1), "+r"(e2), "+r"(e3)
            : "r"(a0), "r"(a1), "r"(a2), "r"(a3), "r"(b0), "r"(b1)
        );
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = d0 ^ d1 ^ d2 ^ d3 ^ e0 ^ e1 ^ e2 ^ e3;
}

__global__ void k_mma_fp8(float* out, uint32_t a0, uint32_t b0) {
#if defined(__CUDA_ARCH__) && __CUDA_ARCH__ >= 890
    uint32_t a1 = a0, a2 = a0, a3 = a0, b1 = b0;
    float d0 = 0.0f, d1 = 0.0f, d2 = 0.0f, d3 = 0.0f;
    float e0 = 0.0f, e1 = 0.0f, e2 = 0.0f, e3 = 0.0f;
    constexpr int kMIters = kIters / 2;
    _Pragma("unroll 8")
    for (int i = 0; i < kMIters; ++i) {
        asm volatile(
            "mma.sync.aligned.m16n8k32.row.col.f32.e4m3.e4m3.f32 "
            "{%0,%1,%2,%3}, {%4,%5,%6,%7}, {%8,%9}, {%0,%1,%2,%3};\n"
            : "+f"(d0), "+f"(d1), "+f"(d2), "+f"(d3)
            : "r"(a0), "r"(a1), "r"(a2), "r"(a3), "r"(b0), "r"(b1)
        );
        asm volatile(
            "mma.sync.aligned.m16n8k32.row.col.f32.e4m3.e4m3.f32 "
            "{%0,%1,%2,%3}, {%4,%5,%6,%7}, {%8,%9}, {%0,%1,%2,%3};\n"
            : "+f"(e0), "+f"(e1), "+f"(e2), "+f"(e3)
            : "r"(a0), "r"(a1), "r"(a2), "r"(a3), "r"(b0), "r"(b1)
        );
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = d0 + d1 + d2 + d3 + e0 + e1 + e2 + e3;
#else
    (void)a0;
    (void)b0;
    out[blockIdx.x * blockDim.x + threadIdx.x] = 0.0f;
#endif
}

// Concurrency probe: 1 DFMA per 16 IMADs (overlapped time approaches max rather than sum).
__global__ void k_overlap_imad_dfma(double* out, uint32_t a, uint32_t b, double da, double db) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    double d0 = threadIdx.x * 0.001 + 1.0, d1 = d0 + 1.0;
    constexpr int kOIters = kIters / 4;
    _Pragma("unroll 4")
    for (int i = 0; i < kOIters; ++i) {
        _Pragma("unroll")
        for (int j = 0; j < 16; ++j) {
            c0 = c0 * a + b;
            c1 = c1 * a + b;
            c2 = c2 * a + b;
            c3 = c3 * a + b;
        }
        d0 = fma(d0, da, db);
        d1 = fma(d1, da, db);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = d0 + d1 + static_cast<double>(c0 ^ c1 ^ c2 ^ c3);
}

// Concurrency test: IMAD + MMA.S8
__global__ void k_overlap_imad_mma(int32_t* out, uint32_t a, uint32_t b) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    int32_t d0 = 0, d1 = 0, d2 = 0, d3 = 0;
    constexpr int kOIters = kIters / 2;
    _Pragma("unroll 4")
    for (int i = 0; i < kOIters; ++i) {
        c0 = c0 * a + b;
        c1 = c1 * a + b;
        c2 = c2 * a + b;
        c3 = c3 * a + b;
        c0 = c0 * a + b;
        c1 = c1 * a + b;
        c2 = c2 * a + b;
        c3 = c3 * a + b;
        asm volatile(
            "mma.sync.aligned.m16n8k32.row.col.s32.s8.s8.s32 "
            "{%0,%1,%2,%3}, {%4,%5,%6,%7}, {%8,%9}, {%0,%1,%2,%3};\n"
            : "+r"(d0), "+r"(d1), "+r"(d2), "+r"(d3)
            : "r"(a), "r"(b), "r"(a), "r"(b), "r"(a), "r"(b)
        );
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        d0 ^ d1 ^ d2 ^ d3 ^ static_cast<int32_t>(c0 ^ c1 ^ c2 ^ c3);
}

// Concurrency test: IMAD + FFMA (test unified pipe contention)
__global__ void k_overlap_imad_ffma(float* out, uint32_t a, uint32_t b, float fa, float fb) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    float f0 = threadIdx.x * 0.001f + 1.0f, f1 = f0 + 1.0f, f2 = f0 + 2.0f, f3 = f0 + 3.0f;
    _Pragma("unroll 8")
    for (int i = 0; i < kIters; ++i) {
        c0 = c0 * a + b;
        c1 = c1 * a + b;
        c2 = c2 * a + b;
        c3 = c3 * a + b;
        f0 = fmaf(f0, fa, fb);
        f1 = fmaf(f1, fa, fb);
        f2 = fmaf(f2, fa, fb);
        f3 = fmaf(f3, fa, fb);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        f0 + f1 + f2 + f3 + static_cast<float>(c0 ^ c1 ^ c2 ^ c3);
}

// Concurrency test: IMAD + MUFU.RCP64H
__global__ void k_overlap_imad_rcp64h(double* out, uint32_t a, uint32_t b) {
    uint32_t c0 = threadIdx.x + 1u, c1 = c0 + 1u, c2 = c0 + 2u, c3 = c0 + 3u;
    double d0 = threadIdx.x * 0.001 + 1.5, d1 = d0 + 1.0;
    constexpr int kOIters = kIters / 2;
    _Pragma("unroll 4")
    for (int i = 0; i < kOIters; ++i) {
        c0 = c0 * a + b;
        c1 = c1 * a + b;
        c2 = c2 * a + b;
        c3 = c3 * a + b;
        c0 = c0 * a + b;
        c1 = c1 * a + b;
        c2 = c2 * a + b;
        c3 = c3 * a + b;
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(d0));
        asm("rcp.approx.ftz.f64 %0, %0;" : "+d"(d1));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = d0 + d1 + static_cast<double>(c0 ^ c1 ^ c2 ^ c3);
}

template <typename Fn>
double time_ms(cuda::stream_ref stream, Fn&& launch_fn, int warmup = 3, int runs = 10) {
    for (int i = 0; i < warmup; ++i) launch_fn();
    stream.sync();
    cuda::timed_event start{stream};
    for (int i = 0; i < runs; ++i) launch_fn();
    cuda::timed_event stop{stream};
    stop.sync();
    auto dur = stop - start;
    return static_cast<double>(dur.count()) * 1e-6 / runs;
}

int main() try {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const int cc_major = dev.attribute(cuda::device_attributes::compute_capability_major);
    const int cc_minor = dev.attribute(cuda::device_attributes::compute_capability_minor);
    const int cc = cc_major * 10 + cc_minor;
    const int sm_count = dev.attribute(cuda::device_attributes::multiprocessor_count);
    const int clock_khz = dev.attribute(cuda::device_attributes::clock_rate);
    const double clock_ghz = clock_khz * 1e-6;
    const int num_blocks = sm_count * 16;
    const std::size_t n_threads = static_cast<std::size_t>(num_blocks) * kBlockSize;

    const auto dev_name = dev.name();
    std::printf(
        "Device: %.*s (sm_%d%d) | SMs: %d | Nominal Clock: %.3f GHz | Grid: %d x %d (%zu "
        "threads)\n\n",
        static_cast<int>(dev_name.size()),
        dev_name.data(),
        cc_major,
        cc_minor,
        sm_count,
        clock_ghz,
        num_blocks,
        kBlockSize,
        n_threads
    );

    auto f_buf = cuda::make_buffer<float>(stream, pool, n_threads, cuda::no_init);
    auto u_buf = cuda::make_buffer<uint32_t>(stream, pool, n_threads, cuda::no_init);
    auto i_buf = cuda::make_buffer<int32_t>(stream, pool, n_threads, cuda::no_init);
    auto u64_buf = cuda::make_buffer<uint64_t>(stream, pool, n_threads, cuda::no_init);
    auto d_buf = cuda::make_buffer<double>(stream, pool, n_threads, cuda::no_init);

    auto cfg = cuda::make_config(cuda::grid_dims(num_blocks), cuda::block_dims<kBlockSize>());

    auto report =
        [&](const char* name, double ms, double total_insts, double eff_boost_ghz_ref = 0.0) {
            const double ginst_s = total_insts / (ms * 1e6);
            const double ops_per_sm_clk_nom = ginst_s / (sm_count * clock_ghz);
            if (eff_boost_ghz_ref > 0.0) {
                std::printf(
                    "%-24s | %7.3f ms | %9.1f Ginst/s | %6.1f inst/SM/clk (@%.2fGHz)\n",
                    name,
                    ms,
                    ginst_s,
                    ginst_s / (sm_count * eff_boost_ghz_ref),
                    eff_boost_ghz_ref
                );
            } else {
                std::printf(
                    "%-24s | %7.3f ms | %9.1f Ginst/s | %6.1f inst/SM/clk (nom)\n",
                    name,
                    ms,
                    ginst_s,
                    ops_per_sm_clk_nom
                );
            }
            return ginst_s;
        };

    const double inst_8 = static_cast<double>(n_threads) * kIters * 8.0;

    // Measure FFMA first to infer actual boost clock (64 on sm_80/GA100; 128 on sm_86+).
    const double ffma_per_sm_clk = (cc <= 80) ? 64.0 : 128.0;
    double ms_ffma =
        time_ms(stream, [&]() { cuda::launch(stream, cfg, k_ffma, f_buf.data(), 1.0001f, 0.5f); });
    double ginst_ffma = inst_8 / (ms_ffma * 1e6);
    double est_boost_ghz = ginst_ffma / (sm_count * ffma_per_sm_clk);
    std::printf(
        "Estimated boost clock (assuming %.0f FFMA/SM/clk): %.3f GHz\n\n",
        ffma_per_sm_clk,
        est_boost_ghz
    );
    std::printf(
        "%-24s | %10s | %17s | %s\n", "Instruction / Pipe", "Time", "Throughput", "Rate / SM / clk"
    );
    std::printf(
        "--------------------------------------------------------------------------------\n"
    );

    report("FFMA (FP32 FMA)", ms_ffma, inst_8, est_boost_ghz);

    double ms_hfma2 =
        time_ms(stream, [&]() { cuda::launch(stream, cfg, k_hfma2, f_buf.data(), 1.001f, 0.5f); });
    report("HFMA2 (FP16x2 inst)", ms_hfma2, inst_8, est_boost_ghz);

    double ms_imad = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_imad, u_buf.data(), 1664525u, 1013904223u);
    });
    report("IMAD (INT32 32x32->32)", ms_imad, inst_8, est_boost_ghz);

    double ms_imad_hi = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_imad_hi, u_buf.data(), 1664525u, 1013904223u);
    });
    report("IMAD.HI (32x32->hi32)", ms_imad_hi, inst_8, est_boost_ghz);

    double ms_imad_wide = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_imad_wide, u64_buf.data(), 1664525u, 1013904223u);
    });
    report("IMAD.WIDE (non-hoist)", ms_imad_wide, inst_8, est_boost_ghz);

    double ms_iadd64 = time_ms(stream, [&]() {
        cuda::launch(
            stream, cfg, k_iadd64, u64_buf.data(), 0x123456789abcdef0ULL, 0xfedcba9876543210ULL
        );
    });
    report("IADD.64 (INT64 add)", ms_iadd64, inst_8, est_boost_ghz);

    double ms_mul64hi = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_mul64hi, u64_buf.data(), 0x123456789abcdef1LL);
    });
    report("mul64hi (64x64->hi64)", ms_mul64hi, inst_8 / 4.0, est_boost_ghz);

    double ms_iadd3 = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_iadd3, u_buf.data(), 12345u, 67890u);
    });
    report("IADD (INT32 add)", ms_iadd3, inst_8, est_boost_ghz);

    double ms_iadd3r = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_iadd3_real, u_buf.data(), 12345u, 67890u);
    });
    report("IADD3 (INT32 3-in add)", ms_iadd3r, inst_8, est_boost_ghz);

    double ms_lop3 = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_lop3, u_buf.data(), 0x12345678u, 0x9abcdef0u);
    });
    report("LOP3 (INT32 logic)", ms_lop3, inst_8, est_boost_ghz);

    double ms_clz = time_ms(stream, [&]() { cuda::launch(stream, cfg, k_clz, u_buf.data()); });
    report("FLO (CLZ b32)", ms_clz, inst_8, est_boost_ghz);

    double ms_shf =
        time_ms(stream, [&]() { cuda::launch(stream, cfg, k_shf, u_buf.data(), 0x12345678u, 7u); });
    report("SHF.R (funnel shift)", ms_shf, inst_8, est_boost_ghz);

    double ms_dp4a =
        time_ms(stream, [&]() { cuda::launch(stream, cfg, k_dp4a, i_buf.data(), 0x01020304, 17); });
    report("DP4A (4x INT8 dot)", ms_dp4a, inst_8, est_boost_ghz);

    double ms_dfma =
        time_ms(stream, [&]() { cuda::launch(stream, cfg, k_dfma, d_buf.data(), 1.000001, 0.5); });
    report("DFMA (native FP64)", ms_dfma, inst_8 / 16.0, est_boost_ghz);

    double ms_ddiv = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_ddiv, d_buf.data(), 3.141592653589793);
    });
    report("DDIV (native FP64 div)", ms_ddiv, inst_8 / 64.0, est_boost_ghz);

    double ms_dsqrt = time_ms(stream, [&]() { cuda::launch(stream, cfg, k_dsqrt, d_buf.data()); });
    report("DSQRT (native FP64)", ms_dsqrt, inst_8 / 64.0, est_boost_ghz);

    double ms_rcp64h =
        time_ms(stream, [&]() { cuda::launch(stream, cfg, k_rcp64h, d_buf.data()); });
    report("MUFU.RCP64H (SFU)", ms_rcp64h, inst_8 / 4.0, est_boost_ghz);

    double ms_rsq64h =
        time_ms(stream, [&]() { cuda::launch(stream, cfg, k_rsq64h, d_buf.data()); });
    report("MUFU.RSQ64H (SFU)", ms_rsq64h, inst_8 / 4.0, est_boost_ghz);

    // MMA warp instructions (1 instruction per warp = n_threads / 32)
    const std::size_t n_warps = n_threads / 32;
    const int mma_iters = kIters / 2;
    const double warp_mma_insts =
        static_cast<double>(n_warps) * static_cast<double>(mma_iters) * 2.0;
    double ms_mma_s8 = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_mma_s8, i_buf.data(), 0x01010101u, 0x02020202u);
    });
    double mma_s8_tops = (warp_mma_insts * 16.0 * 8.0 * 32.0 * 2.0) / (ms_mma_s8 * 1e9);
    std::printf(
        "%-24s | %7.3f ms | %9.1f TOP/s   | %6.2f warp-MMA/SM/clk\n",
        "MMA.S8 (m16n8k32)",
        ms_mma_s8,
        mma_s8_tops,
        (warp_mma_insts / (ms_mma_s8 * 1e6)) / (sm_count * est_boost_ghz)
    );

    if (cc >= 89) {
        double ms_mma_fp8 = time_ms(stream, [&]() {
            cuda::launch(stream, cfg, k_mma_fp8, f_buf.data(), 0x38383838u, 0x38383838u);
        });
        double mma_fp8_tflops = (warp_mma_insts * 16.0 * 8.0 * 32.0 * 2.0) / (ms_mma_fp8 * 1e9);
        std::printf(
            "%-24s | %7.3f ms | %9.1f TFLOP/s | %6.2f warp-MMA/SM/clk\n",
            "MMA.FP8 (m16n8k32)",
            ms_mma_fp8,
            mma_fp8_tflops,
            (warp_mma_insts / (ms_mma_fp8 * 1e6)) / (sm_count * est_boost_ghz)
        );
    } else {
        std::printf("%-24s | skipped (requires sm_89+)\n", "MMA.FP8 (m16n8k32)");
    }

    std::printf("\n--- Concurrent Pipeline Overlap Probes ---\n");
    // Expected isolated times for overlap kernels:
    // k_overlap_imad_dfma: (kIters/4)*64 IMADs = 16*kIters IMADs (= 2x inst_8) + (kIters/4)*2 DFMAs
    // (= inst_8/16)
    double ms_ov_imad_dfma = time_ms(stream, [&]() {
        cuda::launch(
            stream, cfg, k_overlap_imad_dfma, d_buf.data(), 1664525u, 1013904223u, 1.000001, 0.5
        );
    });
    double exp_imad_2x = ms_imad * 2.0;
    double exp_dfma_1x = ms_dfma;
    std::printf(
        "IMAD(2x) + DFMA(1x)   : measured %6.3f ms | solo IMAD=%.3f, solo DFMA=%.3f | sum=%.3f, "
        "max=%.3f\n",
        ms_ov_imad_dfma,
        exp_imad_2x,
        exp_dfma_1x,
        exp_imad_2x + exp_dfma_1x,
        exp_imad_2x > exp_dfma_1x ? exp_imad_2x : exp_dfma_1x
    );

    // k_overlap_ffma_dfma: 2x FFMA + 1x DFMA
    double ms_ov_ffma_dfma = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_overlap_ffma_dfma, d_buf.data(), 1.0001f, 0.5f, 1.000001, 0.5);
    });
    std::printf(
        "FFMA(2x) + DFMA(1x)   : measured %6.3f ms | solo FFMA=%.3f, solo DFMA=%.3f | sum=%.3f, "
        "max=%.3f\n",
        ms_ov_ffma_dfma,
        ms_ffma * 2.0,
        exp_dfma_1x,
        ms_ffma * 2.0 + exp_dfma_1x,
        ms_ffma * 2.0 > exp_dfma_1x ? ms_ffma * 2.0 : exp_dfma_1x
    );

    // k_overlap_imad_mma: (kIters/2)*8 IMADs (= 0.5x inst_8) + (kIters/2)*1 MMA (= 0.5x
    // warp_mma_insts)
    double ms_ov_imad_mma = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_overlap_imad_mma, i_buf.data(), 0x01010101u, 0x02020202u);
    });
    double exp_imad_05 = ms_imad * 0.5;
    double exp_mma_05 = ms_mma_s8 * 0.5;
    std::printf(
        "IMAD(0.5x) + MMA(0.5x): measured %6.3f ms | solo IMAD=%.3f, solo MMA =%.3f | sum=%.3f, "
        "max=%.3f\n",
        ms_ov_imad_mma,
        exp_imad_05,
        exp_mma_05,
        exp_imad_05 + exp_mma_05,
        exp_imad_05 > exp_mma_05 ? exp_imad_05 : exp_mma_05
    );

    // k_overlap_imad_ffma: 0.5x IMAD + 0.5x FFMA
    double ms_ov_imad_ffma = time_ms(stream, [&]() {
        cuda::launch(
            stream, cfg, k_overlap_imad_ffma, f_buf.data(), 1664525u, 1013904223u, 1.0001f, 0.5f
        );
    });
    std::printf(
        "IMAD(0.5x) + FFMA(.5x): measured %6.3f ms | solo IMAD=%.3f, solo FFMA=%.3f | sum=%.3f, "
        "max=%.3f\n",
        ms_ov_imad_ffma,
        ms_imad * 0.5,
        ms_ffma * 0.5,
        (ms_imad + ms_ffma) * 0.5,
        (ms_imad > ms_ffma ? ms_imad : ms_ffma) * 0.5
    );

    // k_overlap_imad_rcp64h: 0.5x IMAD + 0.5x RCP64H
    double ms_ov_imad_rcp = time_ms(stream, [&]() {
        cuda::launch(stream, cfg, k_overlap_imad_rcp64h, d_buf.data(), 1664525u, 1013904223u);
    });
    std::printf(
        "IMAD(0.5x) + RCP64H   : measured %6.3f ms | solo IMAD=%.3f, solo RCP =%.3f | sum=%.3f, "
        "max=%.3f\n",
        ms_ov_imad_rcp,
        ms_imad * 0.5,
        ms_rcp64h * 0.5,
        (ms_imad + ms_rcp64h) * 0.5,
        (ms_imad > ms_rcp64h ? ms_imad : ms_rcp64h) * 0.5
    );

    return 0;
} catch (const std::exception& e) {
    std::fprintf(stderr, "Error: %s\n", e.what());
    return 1;
}
