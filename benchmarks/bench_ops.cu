#include "baselines/mesa_float64.cuh"
#include "fp64_emu/bfp64.cuh"
#include "fp64_emu/detail/softfloat_f64.cuh"
#include "fp64_emu/df64.cuh"
#include "fp64_emu/math.cuh"
#include "fp64_emu/ozaki2_fp64.cuh"
#include "fp64_emu/tc_fp64.cuh"
#include "fp64_emu/tf72.cuh"
#include "fp64_emu/ufp64.cuh"
#include "fp64_emu/ufp64_fast.cuh"
#include "fp64_emu/ufp64_pure.cuh"

#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/fpemu>
#include <cuda/fpmp>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/bit>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <cstdint>

using namespace fp64_emu;

// Compute-bound micro-op throughput benchmarks.
// All accumulators and inputs are data-dependent to prevent compiler CSE or hoisting.

static constexpr int kBlockSize = 256;
// Scale grid to a multiple of num_sms (24 blocks/SM, divisible by 1,2,3,4,6,8) to avoid tail waves.
static constexpr int kGridBlocksPerSm = 24;
static constexpr int kWsBlocksPerSm = 12;

// --- ADD ---
template <int ITERS>
__global__ void k_add_native(double* out, double b) {
    double a0 = 1.1 + threadIdx.x * 1e-4, a1 = a0 + 0.1, a2 = a0 + 0.2, a3 = a0 + 0.3;
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = __dadd_rn(a0, b);
        a1 = __dadd_rn(a1, b);
        a2 = __dadd_rn(a2, b);
        a3 = __dadd_rn(a3, b);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = a0 + a1 + a2 + a3;
}

template <int ITERS>
__global__ void k_add_df64(double* out, double b) {
    df64 db = df64(b);
    df64 a0 = df64(1.1 + threadIdx.x * 1e-4);
    df64 a1 = df64(1.2 + threadIdx.x * 1e-4);
    df64 a2 = df64(1.3 + threadIdx.x * 1e-4);
    df64 a3 = df64(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = add(a0, db);
        a1 = add(a1, db);
        a2 = add(a2, db);
        a3 = add(a3, db);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_add_tf72(double* out, double b) {
    tf72 tb = tf72(b);
    tf72 a0 = tf72(1.1 + threadIdx.x * 1e-4);
    tf72 a1 = tf72(1.2 + threadIdx.x * 1e-4);
    tf72 a2 = tf72(1.3 + threadIdx.x * 1e-4);
    tf72 a3 = tf72(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = add(a0, tb);
        a1 = add(a1, tb);
        a2 = add(a2, tb);
        a3 = add(a3, tb);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <typename U, int ITERS>
__global__ void k_add_ufp64(double* out, double b) {
    U ub = U(b);
    U a0 = U(1.1 + threadIdx.x * 1e-4);
    U a1 = U(1.2 + threadIdx.x * 1e-4);
    U a2 = U(1.3 + threadIdx.x * 1e-4);
    U a3 = U(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = add(a0, ub);
        a1 = add(a1, ub);
        a2 = add(a2, ub);
        a3 = add(a3, ub);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

// Balanced dual-pipe uFP64 add: EMU uFP64 adds on INT32 pipe + 1 native DADD on FP64 pipe.
template <typename U, int EMU, int ITERS>
__global__ void k_add_ufp64_dualpipe(double* out, double b) {
    U ub = U(b);
    U a[EMU];
    for (int j = 0; j < EMU; ++j) a[j] = U(1.1 + 0.1 * j + threadIdx.x * 1e-4);
    double d0 = 1.4 + threadIdx.x * 1e-4;
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        d0 = __dadd_rn(d0, b);
        for (int j = 0; j < EMU; ++j) a[j] = add(a[j], ub);
    }
    for (int j = 0; j < EMU; ++j) d0 += static_cast<double>(a[j]);
    out[blockIdx.x * blockDim.x + threadIdx.x] = d0;
}

template <int ITERS>
__global__ void k_add_bfp64(double* out, int64_t b0, int64_t b1) {
    int64_t a0 = (1LL << 50) + threadIdx.x, a1 = a0 + 17LL, a2 = a0 + 31LL, a3 = a0 + 53LL;
    _Pragma("unroll 16")
    for (int i = 0; i < ITERS; ++i) {
        asm volatile("add.s64 %0, %0, %1;" : "+l"(a0) : "l"(b0));
        asm volatile("add.s64 %0, %0, %1;" : "+l"(a1) : "l"(b1));
        asm volatile("add.s64 %0, %0, %1;" : "+l"(a2) : "l"(b0));
        asm volatile("add.s64 %0, %0, %1;" : "+l"(a3) : "l"(b1));
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = bfp64::to_double<58>(a0 + a1 + a2 + a3, 1);
}

template <typename T, int ITERS>
__global__ void k_add_cccl(double* out, double b) {
    T tb(b);
    T a0(1.1 + threadIdx.x * 1e-4);
    T a1(1.2 + threadIdx.x * 1e-4);
    T a2(1.3 + threadIdx.x * 1e-4);
    T a3(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = a0 + tb;
        a1 = a1 + tb;
        a2 = a2 + tb;
        a3 = a3 + tb;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

// --- MUL ---
template <int ITERS>
__global__ void k_mul_native(double* out, double b) {
    double a0 = 1.0001 + threadIdx.x * 1e-6, a1 = a0 + 1e-4, a2 = a0 + 2e-4, a3 = a0 + 3e-4;
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = __dmul_rn(a0, b);
        a1 = __dmul_rn(a1, b);
        a2 = __dmul_rn(a2, b);
        a3 = __dmul_rn(a3, b);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = a0 + a1 + a2 + a3;
}

template <int ITERS>
__global__ void k_mul_df64(double* out, double b) {
    df64 db = df64(b);
    df64 a0 = df64(1.0001 + threadIdx.x * 1e-6);
    df64 a1 = df64(1.0002 + threadIdx.x * 1e-6);
    df64 a2 = df64(1.0003 + threadIdx.x * 1e-6);
    df64 a3 = df64(1.0004 + threadIdx.x * 1e-6);
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = mul(a0, db);
        a1 = mul(a1, db);
        a2 = mul(a2, db);
        a3 = mul(a3, db);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_mul_tf72(double* out, double b) {
    tf72 tb = tf72(b);
    tf72 a0 = tf72(1.0001 + threadIdx.x * 1e-6);
    tf72 a1 = tf72(1.0002 + threadIdx.x * 1e-6);
    tf72 a2 = tf72(1.0003 + threadIdx.x * 1e-6);
    tf72 a3 = tf72(1.0004 + threadIdx.x * 1e-6);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = mul(a0, tb);
        a1 = mul(a1, tb);
        a2 = mul(a2, tb);
        a3 = mul(a3, tb);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <typename U, int ITERS>
__global__ void k_mul_ufp64(double* out, double b) {
    U ub = U(b);
    U a0 = U(1.0001 + threadIdx.x * 1e-6);
    U a1 = U(1.0002 + threadIdx.x * 1e-6);
    U a2 = U(1.0003 + threadIdx.x * 1e-6);
    U a3 = U(1.0004 + threadIdx.x * 1e-6);
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = mul(a0, ub);
        a1 = mul(a1, ub);
        a2 = mul(a2, ub);
        a3 = mul(a3, ub);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_mul_bfp64(double* out, double b) {
    int64_t ib = bfp64::from_double<58>(b, 1);
    int64_t a0 = bfp64::from_double<58>(1.0001 + threadIdx.x * 1e-6, 1);
    int64_t a1 = bfp64::from_double<58>(1.0002 + threadIdx.x * 1e-6, 1);
    int64_t a2 = bfp64::from_double<58>(1.0003 + threadIdx.x * 1e-6, 1);
    int64_t a3 = bfp64::from_double<58>(1.0004 + threadIdx.x * 1e-6, 1);
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = bfp64::mul<58>(a0, ib);
        a1 = bfp64::mul<58>(a1, ib);
        a2 = bfp64::mul<58>(a2, ib);
        a3 = bfp64::mul<58>(a3, ib);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = bfp64::to_double<58>(a0 + a1 + a2 + a3, 1);
}

template <int ITERS>
__global__ void k_mul_tf64_anchored(double* out, double b) {
    tf72 tb = tf72(b);
    tf72 a0 = tf72(1.0001 + threadIdx.x * 1e-6);
    tf72 a1 = tf72(1.0002 + threadIdx.x * 1e-6);
    tf72 a2 = tf72(1.0003 + threadIdx.x * 1e-6);
    tf72 a3 = tf72(1.0004 + threadIdx.x * 1e-6);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = mul_anchored(a0, tb);
        a1 = mul_anchored(a1, tb);
        a2 = mul_anchored(a2, tb);
        a3 = mul_anchored(a3, tb);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

// Balanced warp-specialised dual-pipe TF64_Anchored + native DMUL (12 warps: 8 TF64 on FP32 pipe +
// 4 Native on FP64 pipe, zero INT32 ALU; 2 TF64 + 1 Native per SMSP).
template <int T_ITERS, int N_ITERS>
__global__ void k_mul_tf64_dualpipe(double* out, double b) {
    int warp_id = threadIdx.x >> 5;
    int gid = blockIdx.x * blockDim.x + threadIdx.x;
    if (warp_id < 8) {
        tf72 tb = tf72(b);
        tf72 a0 = tf72(1.0001 + threadIdx.x * 1e-6);
        tf72 a1 = tf72(1.0002 + threadIdx.x * 1e-6);
        tf72 a2 = tf72(1.0003 + threadIdx.x * 1e-6);
        tf72 a3 = tf72(1.0004 + threadIdx.x * 1e-6);
        _Pragma("unroll 4")
        for (int i = 0; i < T_ITERS; ++i) {
            a0 = mul_anchored(a0, tb);
            a1 = mul_anchored(a1, tb);
            a2 = mul_anchored(a2, tb);
            a3 = mul_anchored(a3, tb);
        }
        out[gid] = static_cast<double>(a0) + static_cast<double>(a1) + static_cast<double>(a2) +
                   static_cast<double>(a3);
    } else {
        double d0 = 1.0001 + threadIdx.x * 1e-6;
        double d1 = d0 + 1e-4, d2 = d0 + 2e-4, d3 = d0 + 3e-4;
        _Pragma("unroll 8")
        for (int i = 0; i < N_ITERS; ++i) {
            d0 = __dmul_rn(d0, b);
            d1 = __dmul_rn(d1, b);
            d2 = __dmul_rn(d2, b);
            d3 = __dmul_rn(d3, b);
        }
        out[gid] = d0 + d1 + d2 + d3;
    }
}

// Balanced dual-pipe uFP64 mul: EMU uFP64 muls on INT32 pipe + 1 native DMUL on FP64 pipe.
template <typename U, int EMU, int ITERS>
__global__ void k_mul_ufp64_dualpipe(double* out, double b) {
    U ub = U(b);
    U a[EMU];
    for (int j = 0; j < EMU; ++j) a[j] = U(1.0001 + 1e-4 * j + threadIdx.x * 1e-6);
    double d0 = 1.0005 + threadIdx.x * 1e-6;
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        d0 = __dmul_rn(d0, b);
        for (int j = 0; j < EMU; ++j) a[j] = mul(a[j], ub);
    }
    for (int j = 0; j < EMU; ++j) d0 += static_cast<double>(a[j]);
    out[blockIdx.x * blockDim.x + threadIdx.x] = d0;
}

// Balanced dual-pipe BFP64 Q5.58 mul: 5 BFP64 muls + 1 native DMUL per iteration.
template <int ITERS>
__global__ void k_mul_bfp64_dualpipe(double* out, double b) {
    int64_t ib = bfp64::from_double<58>(b, 1);
    int64_t a0 = bfp64::from_double<58>(1.0001 + threadIdx.x * 1e-6, 1);
    int64_t a1 = bfp64::from_double<58>(1.0002 + threadIdx.x * 1e-6, 1);
    int64_t a2 = bfp64::from_double<58>(1.0003 + threadIdx.x * 1e-6, 1);
    int64_t a3 = bfp64::from_double<58>(1.0004 + threadIdx.x * 1e-6, 1);
    int64_t a4 = bfp64::from_double<58>(1.0005 + threadIdx.x * 1e-6, 1);
    double d0 = 1.0006 + threadIdx.x * 1e-6;
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = bfp64::mul<58>(a0, ib);
        a1 = bfp64::mul<58>(a1, ib);
        d0 = __dmul_rn(d0, b);
        a2 = bfp64::mul<58>(a2, ib);
        a3 = bfp64::mul<58>(a3, ib);
        a4 = bfp64::mul<58>(a4, ib);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        bfp64::to_double<58>(a0 + a1 + a2 + a3 + a4, 1) + d0;
}

template <typename T, int ITERS>
__global__ void k_mul_cccl(double* out, double b) {
    T tb(b);
    T a0(1.0001 + threadIdx.x * 1e-6);
    T a1(1.0002 + threadIdx.x * 1e-6);
    T a2(1.0003 + threadIdx.x * 1e-6);
    T a3(1.0004 + threadIdx.x * 1e-6);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = a0 * tb;
        a1 = a1 * tb;
        a2 = a2 * tb;
        a3 = a3 * tb;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

// --- FMA ---
template <int ITERS>
__global__ void k_fma_native(double* out, double b, double c) {
    double a0 = 1.0 + threadIdx.x * 1e-5, a1 = a0 + 0.1, a2 = a0 + 0.2, a3 = a0 + 0.3;
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = fma(a0, b, c);
        a1 = fma(a1, b, c);
        a2 = fma(a2, b, c);
        a3 = fma(a3, b, c);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = a0 + a1 + a2 + a3;
}

template <int ITERS>
__global__ void k_fma_df64_kouya(double* out, double b, double c) {
    df64 db = df64(b), dc = df64(c);
    df64 a0 = df64(1.0 + threadIdx.x * 1e-5);
    df64 a1 = df64(1.1 + threadIdx.x * 1e-5);
    df64 a2 = df64(1.2 + threadIdx.x * 1e-5);
    df64 a3 = df64(1.3 + threadIdx.x * 1e-5);
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = fma_kouya2026(a0, db, dc);
        a1 = fma_kouya2026(a1, db, dc);
        a2 = fma_kouya2026(a2, db, dc);
        a3 = fma_kouya2026(a3, db, dc);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_fma_df64_opt(double* out, double b, double c) {
    df64 db = df64(b), dc = df64(c);
    df64 a0 = df64(1.0 + threadIdx.x * 1e-5);
    df64 a1 = df64(1.1 + threadIdx.x * 1e-5);
    df64 a2 = df64(1.2 + threadIdx.x * 1e-5);
    df64 a3 = df64(1.3 + threadIdx.x * 1e-5);
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = fma(a0, db, dc);
        a1 = fma(a1, db, dc);
        a2 = fma(a2, db, dc);
        a3 = fma(a3, db, dc);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_fma_df64_lazy(double* out, double b, double c) {
    df64 db = df64(b), dc = df64(c);
    df64 a0 = df64(1.0 + threadIdx.x * 1e-5);
    df64 a1 = df64(1.1 + threadIdx.x * 1e-5);
    df64 a2 = df64(1.2 + threadIdx.x * 1e-5);
    df64 a3 = df64(1.3 + threadIdx.x * 1e-5);
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = fma_lazy(dc, db, a0);
        a1 = fma_lazy(dc, db, a1);
        a2 = fma_lazy(dc, db, a2);
        a3 = fma_lazy(dc, db, a3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_fma_tf72_kouya(double* out, double b, double c) {
    tf72 tb = tf72(b), tc = tf72(c);
    tf72 a0 = tf72(1.0 + threadIdx.x * 1e-5);
    tf72 a1 = tf72(1.1 + threadIdx.x * 1e-5);
    tf72 a2 = tf72(1.2 + threadIdx.x * 1e-5);
    tf72 a3 = tf72(1.3 + threadIdx.x * 1e-5);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = fma(a0, tb, tc);
        a1 = fma(a1, tb, tc);
        a2 = fma(a2, tb, tc);
        a3 = fma(a3, tb, tc);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <typename U, int ITERS>
__global__ void k_fma_ufp64(double* out, double b, double c) {
    U ub = U(b), uc = U(c);
    U a0 = U(1.0 + threadIdx.x * 1e-5);
    U a1 = U(1.1 + threadIdx.x * 1e-5);
    U a2 = U(1.2 + threadIdx.x * 1e-5);
    U a3 = U(1.3 + threadIdx.x * 1e-5);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = fma(a0, ub, uc);
        a1 = fma(a1, ub, uc);
        a2 = fma(a2, ub, uc);
        a3 = fma(a3, ub, uc);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

// Balanced dual-pipe uFP64 fma: EMU uFP64 FMAs on INT32 pipe + 2 native DFMAs on FP64 pipe.
template <typename U, int EMU, int ITERS>
__global__ void k_fma_ufp64_dualpipe(double* out, double b, double c) {
    U ub = U(b), uc = U(c);
    U a[EMU];
    for (int j = 0; j < EMU; ++j) a[j] = U(1.0 + 0.1 * j + threadIdx.x * 1e-5);
    double d0 = 1.3 + threadIdx.x * 1e-5;
    double d1 = 1.4 + threadIdx.x * 1e-5;
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        d0 = __fma_rn(d0, b, c);
        d1 = __fma_rn(d1, b, c);
        for (int j = 0; j < EMU; ++j) a[j] = fma(a[j], ub, uc);
    }
    for (int j = 0; j < EMU; ++j) d0 += static_cast<double>(a[j]);
    out[blockIdx.x * blockDim.x + threadIdx.x] = d0 + d1;
}

template <typename T, bool UseMad, int ITERS>
__global__ void k_fma_cccl(double* out, double b, double c) {
    T tb(b), tc(c);
    T a0(1.0 + threadIdx.x * 1e-5);
    T a1(1.1 + threadIdx.x * 1e-5);
    T a2(1.2 + threadIdx.x * 1e-5);
    T a3(1.3 + threadIdx.x * 1e-5);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        if constexpr (UseMad) {
            a0 = mad(a0, tb, tc);
            a1 = mad(a1, tb, tc);
            a2 = mad(a2, tb, tc);
            a3 = mad(a3, tb, tc);
        } else {
            a0 = fma(a0, tb, tc);
            a1 = fma(a1, tb, tc);
            a2 = fma(a2, tb, tc);
            a3 = fma(a3, tb, tc);
        }
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

// BFP64 split-accumulator FMA with 4 independent live accumulators.
template <int ITERS>
__global__ void k_fma_bfp64_split(double* out, double b) {
    int64_t ib = bfp64::from_double<58>(b, 1);
    auto [b1, b0] = bfp64::split(ib);
    bfp64::split_acc acc0, acc1, acc2, acc3;
    acc0.clear();
    acc1.clear();
    acc2.clear();
    acc3.clear();
    int32_t x0_1 = 0x1000000 + threadIdx.x, x0_0 = 0x1234567 + threadIdx.x;
    int32_t x1_1 = 0x2000000 + threadIdx.x, x1_0 = 0x2345678 + threadIdx.x;
    int32_t x2_1 = 0x3000000 + threadIdx.x, x2_0 = 0x3456789 + threadIdx.x;
    int32_t x3_1 = 0x4000000 + threadIdx.x, x3_0 = 0x456789a + threadIdx.x;
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.mid) : "r"(x0_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.mid) : "r"(x0_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.hi) : "r"(x0_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.mid) : "r"(x1_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.mid) : "r"(x1_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.hi) : "r"(x1_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.mid) : "r"(x2_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.mid) : "r"(x2_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.hi) : "r"(x2_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.mid) : "r"(x3_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.mid) : "r"(x3_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.hi) : "r"(x3_1), "r"(b1));

        x0_1 += 1;
        x0_0 += 1;
        x1_1 += 1;
        x1_0 += 1;
        x2_1 += 1;
        x2_0 += 1;
        x3_1 += 1;
        x3_0 += 1;
    }
    int64_t s =
        acc0.finalize<58>() + acc1.finalize<58>() + acc2.finalize<58>() + acc3.finalize<58>();
    out[blockIdx.x * blockDim.x + threadIdx.x] = bfp64::to_double<58>(s, 2);
}

// Dual-pipe BFP64 + native DFMA (8:1 ratio across INT32 and FP64 pipes).
template <int ITERS>
__global__ void k_fma_bfp64_dualpipe(double* out, double b, double c) {
    int64_t ib = bfp64::from_double<58>(b, 1);
    auto [b1, b0] = bfp64::split(ib);
    bfp64::split_acc acc0, acc1, acc2, acc3;
    acc0.clear();
    acc1.clear();
    acc2.clear();
    acc3.clear();
    int32_t x0_1 = 0x1000000 + threadIdx.x, x0_0 = 0x1234567 + threadIdx.x;
    int32_t x1_1 = 0x2000000 + threadIdx.x, x1_0 = 0x2345678 + threadIdx.x;
    int32_t x2_1 = 0x3000000 + threadIdx.x, x2_0 = 0x3456789 + threadIdx.x;
    int32_t x3_1 = 0x4000000 + threadIdx.x, x3_0 = 0x456789a + threadIdx.x;
    double d0 = 1.0 + threadIdx.x * 1e-5;
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.mid) : "r"(x0_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.mid) : "r"(x0_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.hi) : "r"(x0_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.mid) : "r"(x1_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.mid) : "r"(x1_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.hi) : "r"(x1_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.mid) : "r"(x2_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.mid) : "r"(x2_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.hi) : "r"(x2_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.mid) : "r"(x3_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.mid) : "r"(x3_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.hi) : "r"(x3_1), "r"(b1));

        d0 = fma(d0, b, c);

        x0_1 += 1;
        x0_0 += 1;
        x1_1 += 1;
        x1_0 += 1;
        x2_1 += 1;
        x2_0 += 1;
        x3_1 += 1;
        x3_0 += 1;
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.mid) : "r"(x0_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.mid) : "r"(x0_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc0.hi) : "r"(x0_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.mid) : "r"(x1_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.mid) : "r"(x1_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc1.hi) : "r"(x1_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.mid) : "r"(x2_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.mid) : "r"(x2_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc2.hi) : "r"(x2_1), "r"(b1));

        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.mid) : "r"(x3_1), "r"(b0));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.mid) : "r"(x3_0), "r"(b1));
        asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(acc3.hi) : "r"(x3_1), "r"(b1));
        x0_1 += 1;
        x0_0 += 1;
        x1_1 += 1;
        x1_0 += 1;
        x2_1 += 1;
        x2_0 += 1;
        x3_1 += 1;
        x3_0 += 1;
    }
    int64_t s =
        acc0.finalize<58>() + acc1.finalize<58>() + acc2.finalize<58>() + acc3.finalize<58>();
    out[blockIdx.x * blockDim.x + threadIdx.x] = bfp64::to_double<58>(s, 2) + d0;
}

// TC-FP64 (mma.sync.m16n8k32.s8) sustained FMA ceiling: 2 MMAs/iter = 4 FP64 FMAs/thread.
template <int ITERS>
__global__ void k_fma_tc_fp64(double* out, uint32_t a_seed, uint32_t b_seed) {
    int lane = threadIdx.x & 31;
    uint32_t a0 = a_seed ^ lane, a1 = a0 ^ 0x01010101u, a2 = a0 ^ 0x02020202u,
             a3 = a0 ^ 0x03030303u;
    tc::b_frag bf = {b_seed, b_seed ^ 0x01010101u};
    tc::acc acc0, acc1;
    acc0.clear();
    acc1.clear();
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        acc0.mma(a0, a1, a2, a3, bf);
        acc1.mma(a0, a1, a2, a3, bf);
    }
    auto [r0, r1] = acc0.finalize_pair(lane);
    auto [r2, r3] = acc1.finalize_pair(lane);
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        bfp64::to_double<tc::kFracBits>(r0 + r1 + r2 + r3, 2);
}

// Ozaki-II CRT (mma.sync.m16n8k32.s8) sustained FMA ceiling:
// 15 coprime moduli x 2 independent tiles x ITERS MMAs per modulus.
// Each warp-MMA executes 4,096 INT8 MACs -> 4,096 / 15 = 273.1 FP64 FMAs/warp-MMA
// (= 8.533 FP64 FMAs/thread/MMA). With ITERS = 16 (480 MMAs/thread across 15 moduli),
// total = 4,096 FP64 FMAs/thread (equivalent to K = 1,024 GEMM inner dimension).
template <int ITERS>
__global__ void k_fma_ozaki2_crt(double* out, uint32_t a_seed, uint32_t b_seed) {
    int lane = threadIdx.x & 31;
    uint32_t a0 = a_seed ^ lane, a1 = a0 ^ 0x01010101u, a2 = a0 ^ 0x02020202u,
             a3 = a0 ^ 0x03030303u;
    uint32_t b0 = b_seed, b1 = b_seed ^ 0x01010101u;
    ozaki2::crt_acc c0, c1, c2, c3;
    c0.clear();
    c1.clear();
    c2.clear();
    c3.clear();

    auto run_mod = [&]<int P>() {
        uint32_t ap0 = a0 ^ static_cast<uint32_t>(P * 0x05030107u);
        uint32_t bp0 = b0 ^ static_cast<uint32_t>(P * 0x03070501u);
        uint32_t be0 = bp0 ^ 0x11223344u;
        int32_t d0 = 0, d1 = 0, d2 = 0, d3 = 0;
        int32_t e0 = 0, e1 = 0, e2 = 0, e3 = 0;
        _Pragma("unroll")
        for (int it = 0; it < ITERS; ++it) {
            ozaki2::mma_s8(d0, d1, d2, d3, ap0, a1, a2, a3, bp0, b1);
            ozaki2::mma_s8(e0, e1, e2, e3, ap0, a1, a2, a3, be0, b1);
        }
        c0.fold_premul<P>(d0 + e0);
        c1.fold_premul<P>(d1 + e1);
        c2.fold_premul<P>(d2 + e2);
        c3.fold_premul<P>(d3 + e3);
    };
    ozaki2::for_each_modulus(run_mod);

    out[blockIdx.x * blockDim.x + threadIdx.x] =
        c0.finalize(-2 * ozaki2::kFracBits) + c1.finalize(-2 * ozaki2::kFracBits) +
        c2.finalize(-2 * ozaki2::kFracBits) + c3.finalize(-2 * ozaki2::kFracBits);
}

// Warp-specialised Ozaki-II CRT + native DFMA dual-pipe FMA (12 warps: 8 Ozaki-II on Tensor pipe
// + 4 Native on FP64 pipe; 2 Ozaki-II + 1 Native per SMSP).
template <int OZ_ITERS, int N_ITERS>
__global__ void
k_fma_ozaki2_dualpipe(double* out, uint32_t a_seed, uint32_t b_seed, double db, double dc) {
    int warp_id = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    int gid = blockIdx.x * blockDim.x + threadIdx.x;
    if (warp_id < 8) {
        uint32_t a0 = a_seed ^ lane, a1 = a0 ^ 0x01010101u, a2 = a0 ^ 0x02020202u,
                 a3 = a0 ^ 0x03030303u;
        uint32_t b0 = b_seed, b1 = b_seed ^ 0x01010101u;
        ozaki2::crt_acc c0, c1, c2, c3;
        c0.clear();
        c1.clear();
        c2.clear();
        c3.clear();
        auto run_mod = [&]<int P>() {
            uint32_t ap0 = a0 ^ static_cast<uint32_t>(P * 0x05030107u);
            uint32_t bp0 = b0 ^ static_cast<uint32_t>(P * 0x03070501u);
            uint32_t be0 = bp0 ^ 0x11223344u;
            int32_t d0 = 0, d1 = 0, d2 = 0, d3 = 0;
            int32_t e0 = 0, e1 = 0, e2 = 0, e3 = 0;
            _Pragma("unroll")
            for (int it = 0; it < OZ_ITERS; ++it) {
                ozaki2::mma_s8(d0, d1, d2, d3, ap0, a1, a2, a3, bp0, b1);
                ozaki2::mma_s8(e0, e1, e2, e3, ap0, a1, a2, a3, be0, b1);
            }
            c0.fold_premul<P>(d0 + e0);
            c1.fold_premul<P>(d1 + e1);
            c2.fold_premul<P>(d2 + e2);
            c3.fold_premul<P>(d3 + e3);
        };
        ozaki2::for_each_modulus(run_mod);
        out[gid] = c0.finalize(-2 * ozaki2::kFracBits) + c1.finalize(-2 * ozaki2::kFracBits) +
                   c2.finalize(-2 * ozaki2::kFracBits) + c3.finalize(-2 * ozaki2::kFracBits);
    } else {
        double a0 = 1.0 + threadIdx.x * 1e-5, a1 = a0 + 0.1, a2 = a0 + 0.2, a3 = a0 + 0.3;
        _Pragma("unroll 8")
        for (int i = 0; i < N_ITERS; ++i) {
            a0 = fma(a0, db, dc);
            a1 = fma(a1, db, dc);
            a2 = fma(a2, db, dc);
            a3 = fma(a3, db, dc);
        }
        out[gid] = a0 + a1 + a2 + a3;
    }
}

// Warp-specialised tri-pipe FMA across Tensor, INT32, and native FP64 pipes:
//   - Warps 0..3 (4 warps): TC-FP64 (10 FMAs/thread/iter)
//   - Warps 4..6 (3 warps): BFP64 split-acc (12 FMAs/thread/iter)
//   - Warp 7     (1 warp):  native DFMA (4 FMAs/thread/iter)
// Block average: 10 >=53-bit FP64 FMAs/thread/iter.
template <int ITERS>
__global__ void k_fma_tripipe(double* out, uint32_t a_seed, uint32_t b_seed, double db, double dc) {
    int warp_id = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    int gid = blockIdx.x * blockDim.x + threadIdx.x;

    if (warp_id < 4) {
        uint32_t a0 = a_seed ^ lane, a1 = a0 ^ 0x01010101u, a2 = a0 ^ 0x02020202u,
                 a3 = a0 ^ 0x03030303u;
        tc::b_frag bf = {b_seed, b_seed ^ 0x01010101u};
        tc::acc t0, t1, t2, t3;
        t0.clear();
        t1.clear();
        t2.clear();
        t3.clear();
        _Pragma("unroll 4")
        for (int i = 0; i < ITERS; ++i) {
            t0.mma(a0, a1, a2, a3, bf);
            t1.mma(a0, a1, a2, a3, bf);
            t2.mma(a0, a1, a2, a3, bf);
            t3.mma(a0, a1, a2, a3, bf);
            t0.mma(a0, a1, a2, a3, bf);
        }
        auto [r0, r1] = t0.finalize_pair(lane);
        auto [r2, r3] = t1.finalize_pair(lane);
        auto [r4, r5] = t2.finalize_pair(lane);
        auto [r6, r7] = t3.finalize_pair(lane);
        out[gid] = bfp64::to_double<tc::kFracBits>(r0 + r1 + r2 + r3 + r4 + r5 + r6 + r7, 2);
    } else if (warp_id < 7) {
        int64_t ib = bfp64::from_double<58>(db, 1);
        auto [b1, b0] = bfp64::split(ib);
        bfp64::split_acc ba0, ba1, ba2, ba3;
        ba0.clear();
        ba1.clear();
        ba2.clear();
        ba3.clear();
        int32_t x0_1 = 0x1000000 + threadIdx.x, x0_0 = 0x1234567 + threadIdx.x;
        int32_t x1_1 = 0x2000000 + threadIdx.x, x1_0 = 0x2345678 + threadIdx.x;
        int32_t x2_1 = 0x3000000 + threadIdx.x, x2_0 = 0x3456789 + threadIdx.x;
        int32_t x3_1 = 0x4000000 + threadIdx.x, x3_0 = 0x456789a + threadIdx.x;
        _Pragma("unroll 4")
        for (int i = 0; i < ITERS * 3; ++i) {
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba0.mid) : "r"(x0_1), "r"(b0));
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba0.mid) : "r"(x0_0), "r"(b1));
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba0.hi) : "r"(x0_1), "r"(b1));

            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba1.mid) : "r"(x1_1), "r"(b0));
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba1.mid) : "r"(x1_0), "r"(b1));
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba1.hi) : "r"(x1_1), "r"(b1));

            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba2.mid) : "r"(x2_1), "r"(b0));
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba2.mid) : "r"(x2_0), "r"(b1));
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba2.hi) : "r"(x2_1), "r"(b1));

            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba3.mid) : "r"(x3_1), "r"(b0));
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba3.mid) : "r"(x3_0), "r"(b1));
            asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ba3.hi) : "r"(x3_1), "r"(b1));
            x0_1 += 1;
            x0_0 += 1;
            x1_1 += 1;
            x1_0 += 1;
            x2_1 += 1;
            x2_0 += 1;
            x3_1 += 1;
            x3_0 += 1;
        }
        int64_t s =
            ba0.finalize<58>() + ba1.finalize<58>() + ba2.finalize<58>() + ba3.finalize<58>();
        out[gid] = bfp64::to_double<58>(s, 2);
    } else {
        double a0 = 1.0 + threadIdx.x * 1e-5, a1 = a0 + 0.1, a2 = a0 + 0.2, a3 = a0 + 0.3;
        _Pragma("unroll 8")
        for (int i = 0; i < ITERS; ++i) {
            a0 = fma(a0, db, dc);
            a1 = fma(a1, db, dc);
            a2 = fma(a2, db, dc);
            a3 = fma(a3, db, dc);
        }
        out[gid] = a0 + a1 + a2 + a3;
    }
}

// --- DIV / SQRT / RSQRT ---
template <int ITERS>
__global__ void k_div_native(double* out, double a) {
    double b0 = 1.5 + threadIdx.x * 1e-4, b1 = b0 + 0.1, b2 = b0 + 0.2, b3 = b0 + 0.3;
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        b0 = __ddiv_rn(a, b0);
        b1 = __ddiv_rn(a, b1);
        b2 = __ddiv_rn(a, b2);
        b3 = __ddiv_rn(a, b3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = b0 + b1 + b2 + b3;
}

template <int ITERS>
__global__ void k_div_df64(double* out, double a) {
    df64 da = df64(a);
    df64 b0 = df64(1.5 + threadIdx.x * 1e-4);
    df64 b1 = df64(1.6 + threadIdx.x * 1e-4);
    df64 b2 = df64(1.7 + threadIdx.x * 1e-4);
    df64 b3 = df64(1.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        b0 = div(da, b0);
        b1 = div(da, b1);
        b2 = div(da, b2);
        b3 = div(da, b3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(b0) + static_cast<double>(b1) +
                                                 static_cast<double>(b2) + static_cast<double>(b3);
}

template <typename U, int ITERS>
__global__ void k_div_ufp64(double* out, double a) {
    U ua = U(a);
    U b0 = U(1.5 + threadIdx.x * 1e-4);
    U b1 = U(1.6 + threadIdx.x * 1e-4);
    U b2 = U(1.7 + threadIdx.x * 1e-4);
    U b3 = U(1.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        b0 = div(ua, b0);
        b1 = div(ua, b1);
        b2 = div(ua, b2);
        b3 = div(ua, b3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(b0) + static_cast<double>(b1) +
                                                 static_cast<double>(b2) + static_cast<double>(b3);
}

// Warp-specialised dual-pipe div: 8 uFP64 warps (INT32+SFU) + 4 native DDIV warps (FP64) across
// 12 warps/block (2 uFP64 + 1 Native per SMSP).
template <typename U, int U_ITERS, int N_ITERS>
__global__ void k_div_ufp64_dualpipe(double* out, double a) {
    int warp_id = threadIdx.x >> 5;
    int gid = blockIdx.x * blockDim.x + threadIdx.x;
    if (warp_id < 8) {
        U ua = U(a);
        U b0 = U(1.5 + threadIdx.x * 1e-4);
        U b1 = U(1.6 + threadIdx.x * 1e-4);
        U b2 = U(1.7 + threadIdx.x * 1e-4);
        U b3 = U(1.8 + threadIdx.x * 1e-4);
        _Pragma("unroll 4")
        for (int i = 0; i < U_ITERS; ++i) {
            b0 = div(ua, b0);
            b1 = div(ua, b1);
            b2 = div(ua, b2);
            b3 = div(ua, b3);
        }
        out[gid] = static_cast<double>(b0) + static_cast<double>(b1) + static_cast<double>(b2) +
                   static_cast<double>(b3);
    } else {
        double b0 = 1.5 + threadIdx.x * 1e-4, b1 = b0 + 0.1, b2 = b0 + 0.2, b3 = b0 + 0.3;
        _Pragma("unroll 4")
        for (int i = 0; i < N_ITERS; ++i) {
            b0 = __ddiv_rn(a, b0);
            b1 = __ddiv_rn(a, b1);
            b2 = __ddiv_rn(a, b2);
            b3 = __ddiv_rn(a, b3);
        }
        out[gid] = b0 + b1 + b2 + b3;
    }
}

template <int ITERS>
__global__ void k_sqrt_native(double* out) {
    double a0 = 2.5 + threadIdx.x * 1e-4, a1 = a0 + 0.1, a2 = a0 + 0.2, a3 = a0 + 0.3;
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = __dsqrt_rn(a0);
        a1 = __dsqrt_rn(a1);
        a2 = __dsqrt_rn(a2);
        a3 = __dsqrt_rn(a3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = a0 + a1 + a2 + a3;
}

template <typename U, int ITERS>
__global__ void k_sqrt_ufp64(double* out) {
    U a0 = U(2.5 + threadIdx.x * 1e-4);
    U a1 = U(2.6 + threadIdx.x * 1e-4);
    U a2 = U(2.7 + threadIdx.x * 1e-4);
    U a3 = U(2.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = sqrt(a0);
        a1 = sqrt(a1);
        a2 = sqrt(a2);
        a3 = sqrt(a3);
        a0.exp = 1;
        a1.exp = 1;
        a2.exp = 1;
        a3.exp = 1;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_rsqrt_native(double* out) {
    double a0 = 2.5 + threadIdx.x * 1e-4, a1 = a0 + 0.1, a2 = a0 + 0.2, a3 = a0 + 0.3;
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = rsqrt(a0 + 2.0);
        a1 = rsqrt(a1 + 2.0);
        a2 = rsqrt(a2 + 2.0);
        a3 = rsqrt(a3 + 2.0);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = a0 + a1 + a2 + a3;
}

template <typename U, int ITERS>
__global__ void k_rsqrt_ufp64(double* out) {
    U a0 = U(2.5 + threadIdx.x * 1e-4);
    U a1 = U(2.6 + threadIdx.x * 1e-4);
    U a2 = U(2.7 + threadIdx.x * 1e-4);
    U a3 = U(2.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = rsqrt(a0);
        a1 = rsqrt(a1);
        a2 = rsqrt(a2);
        a3 = rsqrt(a3);
        a0.exp = 1;
        a1.exp = 1;
        a2.exp = 1;
        a3.exp = 1;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <typename T, int ITERS>
__global__ void k_div_cccl(double* out, double a) {
    T ta(a);
    T b0(1.5 + threadIdx.x * 1e-4);
    T b1(1.6 + threadIdx.x * 1e-4);
    T b2(1.7 + threadIdx.x * 1e-4);
    T b3(1.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        b0 = ta / b0;
        b1 = ta / b1;
        b2 = ta / b2;
        b3 = ta / b3;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(b0) + static_cast<double>(b1) +
                                                 static_cast<double>(b2) + static_cast<double>(b3);
}

template <typename T>
__device__ __forceinline__ void cccl_reset_sqrt_exp(T& v) {
    if constexpr (sizeof(T) == sizeof(cuda::__fpbits64_unpacked)) {
        auto raw = cuda::std::bit_cast<cuda::__fpbits64_unpacked>(v);
        raw.exponent = 1024u;
        v = cuda::std::bit_cast<T>(raw);
    } else if constexpr (
        cuda::std::is_same_v<T, cuda::fp64emu_high> || cuda::std::is_same_v<T, cuda::fp64emu_mid>
    ) {
        auto raw = cuda::std::bit_cast<uint64_t>(v);
        raw = (raw & ~(0x7FFULL << 52)) | (1024ULL << 52);
        v = cuda::std::bit_cast<T>(raw);
    }
}

template <typename T, int ITERS>
__global__ void k_sqrt_cccl(double* out) {
    T a0(2.5 + threadIdx.x * 1e-4);
    T a1(2.6 + threadIdx.x * 1e-4);
    T a2(2.7 + threadIdx.x * 1e-4);
    T a3(2.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = sqrt(a0);
        a1 = sqrt(a1);
        a2 = sqrt(a2);
        a3 = sqrt(a3);
        cccl_reset_sqrt_exp(a0);
        cccl_reset_sqrt_exp(a1);
        cccl_reset_sqrt_exp(a2);
        cccl_reset_sqrt_exp(a3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <typename T, int ITERS>
__global__ void k_rsqrt_cccl_mp2(double* out) {
    T a0(2.5 + threadIdx.x * 1e-4);
    T a1(2.6 + threadIdx.x * 1e-4);
    T a2(2.7 + threadIdx.x * 1e-4);
    T a3(2.8 + threadIdx.x * 1e-4);
    T two(2.0);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = rsqrt(a0 + two);
        a1 = rsqrt(a1 + two);
        a2 = rsqrt(a2 + two);
        a3 = rsqrt(a3 + two);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <typename T, int ITERS>
__global__ void k_rsqrt_cccl_fpemu(double* out) {
    T a0(2.5 + threadIdx.x * 1e-4);
    T a1(2.6 + threadIdx.x * 1e-4);
    T a2(2.7 + threadIdx.x * 1e-4);
    T a3(2.8 + threadIdx.x * 1e-4);
    T one(1.0);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = one / sqrt(a0);
        a1 = one / sqrt(a1);
        a2 = one / sqrt(a2);
        a3 = one / sqrt(a3);
        cccl_reset_sqrt_exp(a0);
        cccl_reset_sqrt_exp(a1);
        cccl_reset_sqrt_exp(a2);
        cccl_reset_sqrt_exp(a3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

// --- SoftFloat 3e and Mesa float64.glsl inline micro-op kernels (zero FP64 instructions) ---

template <int ITERS>
__global__ void k_add_softfloat(double* out, double b) {
    uint64_t ub = softfloat::from_double(b);
    uint64_t a0 = softfloat::from_double(1.1 + threadIdx.x * 1e-4);
    uint64_t a1 = softfloat::from_double(1.2 + threadIdx.x * 1e-4);
    uint64_t a2 = softfloat::from_double(1.3 + threadIdx.x * 1e-4);
    uint64_t a3 = softfloat::from_double(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = softfloat::add_inline(a0, ub);
        a1 = softfloat::add_inline(a1, ub);
        a2 = softfloat::add_inline(a2, ub);
        a3 = softfloat::add_inline(a3, ub);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        softfloat::to_double(a0) + softfloat::to_double(a1) + softfloat::to_double(a2) +
        softfloat::to_double(a3);
}

template <int ITERS>
__global__ void k_add_mesa(double* out, double b) {
    uint64_t ub = softfloat::from_double(b);
    uint64_t a0 = softfloat::from_double(1.1 + threadIdx.x * 1e-4);
    uint64_t a1 = softfloat::from_double(1.2 + threadIdx.x * 1e-4);
    uint64_t a2 = softfloat::from_double(1.3 + threadIdx.x * 1e-4);
    uint64_t a3 = softfloat::from_double(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = mesa_f64::fadd64(a0, ub);
        a1 = mesa_f64::fadd64(a1, ub);
        a2 = mesa_f64::fadd64(a2, ub);
        a3 = mesa_f64::fadd64(a3, ub);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        softfloat::to_double(a0) + softfloat::to_double(a1) + softfloat::to_double(a2) +
        softfloat::to_double(a3);
}

template <int ITERS>
__global__ void k_mul_softfloat(double* out, double b) {
    uint64_t ub = softfloat::from_double(b);
    uint64_t a0 = softfloat::from_double(1.1 + threadIdx.x * 1e-4);
    uint64_t a1 = softfloat::from_double(1.2 + threadIdx.x * 1e-4);
    uint64_t a2 = softfloat::from_double(1.3 + threadIdx.x * 1e-4);
    uint64_t a3 = softfloat::from_double(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = softfloat::mul_inline(a0, ub);
        a1 = softfloat::mul_inline(a1, ub);
        a2 = softfloat::mul_inline(a2, ub);
        a3 = softfloat::mul_inline(a3, ub);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        softfloat::to_double(a0) + softfloat::to_double(a1) + softfloat::to_double(a2) +
        softfloat::to_double(a3);
}

template <int ITERS>
__global__ void k_mul_mesa(double* out, double b) {
    uint64_t ub = softfloat::from_double(b);
    uint64_t a0 = softfloat::from_double(1.1 + threadIdx.x * 1e-4);
    uint64_t a1 = softfloat::from_double(1.2 + threadIdx.x * 1e-4);
    uint64_t a2 = softfloat::from_double(1.3 + threadIdx.x * 1e-4);
    uint64_t a3 = softfloat::from_double(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = mesa_f64::fmul64(a0, ub);
        a1 = mesa_f64::fmul64(a1, ub);
        a2 = mesa_f64::fmul64(a2, ub);
        a3 = mesa_f64::fmul64(a3, ub);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        softfloat::to_double(a0) + softfloat::to_double(a1) + softfloat::to_double(a2) +
        softfloat::to_double(a3);
}

template <int ITERS>
__global__ void k_fma_softfloat(double* out, double b, double c) {
    uint64_t ub = softfloat::from_double(b);
    uint64_t uc = softfloat::from_double(c);
    uint64_t a0 = softfloat::from_double(1.1 + threadIdx.x * 1e-4);
    uint64_t a1 = softfloat::from_double(1.2 + threadIdx.x * 1e-4);
    uint64_t a2 = softfloat::from_double(1.3 + threadIdx.x * 1e-4);
    uint64_t a3 = softfloat::from_double(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = softfloat::fma_inline(a0, ub, uc);
        a1 = softfloat::fma_inline(a1, ub, uc);
        a2 = softfloat::fma_inline(a2, ub, uc);
        a3 = softfloat::fma_inline(a3, ub, uc);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        softfloat::to_double(a0) + softfloat::to_double(a1) + softfloat::to_double(a2) +
        softfloat::to_double(a3);
}

template <int ITERS>
__global__ void k_div_softfloat(double* out, double a) {
    uint64_t ua = softfloat::from_double(a);
    uint64_t b0 = softfloat::from_double(1.5 + threadIdx.x * 1e-4);
    uint64_t b1 = softfloat::from_double(1.6 + threadIdx.x * 1e-4);
    uint64_t b2 = softfloat::from_double(1.7 + threadIdx.x * 1e-4);
    uint64_t b3 = softfloat::from_double(1.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        b0 = softfloat::div_inline(ua, b0);
        b1 = softfloat::div_inline(ua, b1);
        b2 = softfloat::div_inline(ua, b2);
        b3 = softfloat::div_inline(ua, b3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        softfloat::to_double(b0) + softfloat::to_double(b1) + softfloat::to_double(b2) +
        softfloat::to_double(b3);
}

__device__ __forceinline__ void raw_reset_sqrt_exp(uint64_t& v) {
    v = (v & ~(0x7FFULL << 52)) | (1024ULL << 52);
}

template <int ITERS>
__global__ void k_sqrt_softfloat(double* out) {
    uint64_t a0 = softfloat::from_double(2.5 + threadIdx.x * 1e-4);
    uint64_t a1 = softfloat::from_double(2.6 + threadIdx.x * 1e-4);
    uint64_t a2 = softfloat::from_double(2.7 + threadIdx.x * 1e-4);
    uint64_t a3 = softfloat::from_double(2.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = softfloat::sqrt_inline(a0);
        a1 = softfloat::sqrt_inline(a1);
        a2 = softfloat::sqrt_inline(a2);
        a3 = softfloat::sqrt_inline(a3);
        raw_reset_sqrt_exp(a0);
        raw_reset_sqrt_exp(a1);
        raw_reset_sqrt_exp(a2);
        raw_reset_sqrt_exp(a3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        softfloat::to_double(a0) + softfloat::to_double(a1) + softfloat::to_double(a2) +
        softfloat::to_double(a3);
}

template <int ITERS>
__global__ void k_sqrt_mesa(double* out) {
    uint64_t a0 = softfloat::from_double(2.5 + threadIdx.x * 1e-4);
    uint64_t a1 = softfloat::from_double(2.6 + threadIdx.x * 1e-4);
    uint64_t a2 = softfloat::from_double(2.7 + threadIdx.x * 1e-4);
    uint64_t a3 = softfloat::from_double(2.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = mesa_f64::fsqrt64(a0);
        a1 = mesa_f64::fsqrt64(a1);
        a2 = mesa_f64::fsqrt64(a2);
        a3 = mesa_f64::fsqrt64(a3);
        raw_reset_sqrt_exp(a0);
        raw_reset_sqrt_exp(a1);
        raw_reset_sqrt_exp(a2);
        raw_reset_sqrt_exp(a3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] =
        softfloat::to_double(a0) + softfloat::to_double(a1) + softfloat::to_double(a2) +
        softfloat::to_double(a3);
}

// --- NVBench Registrations ---

static void bench_add(nvbench::state& state) {
    const auto method = state.get_string("Method");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int grid_blocks = cuda::device_attributes::multiprocessor_count(dev) * kGridBlocksPerSm;
    const std::size_t num_threads = static_cast<std::size_t>(grid_blocks) * kBlockSize;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(stream, pool, num_threads, cuda::no_init);
    stream.sync();

    constexpr int ITERS = 256;
    const std::size_t ops_per_iter = (method == "uFP64_Exact_DualPipe") ? 3 : 4;
    state.add_element_count(num_threads * ITERS * ops_per_iter, "Ops");
    auto cfg = cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>());

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(s, cfg, k_add_native<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "DF64_48b") {
            cuda::launch(s, cfg, k_add_df64<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "TF72_72b") {
            cuda::launch(s, cfg, k_add_tf72<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "uFP64_61b") {
            cuda::launch(s, cfg, k_add_ufp64<ufp64_fast, ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "uFP64_DualPipe") {
            cuda::launch(
                s, cfg, k_add_ufp64_dualpipe<ufp64_fast, 3, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "uFP64_Exact") {
            cuda::launch(s, cfg, k_add_ufp64<ufp64, ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "uFP64_Exact_Pure") {
            cuda::launch(s, cfg, k_add_ufp64<ufp64_pure, ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "SoftFloat") {
            cuda::launch(s, cfg, k_add_softfloat<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "Mesa_float64") {
            cuda::launch(s, cfg, k_add_mesa<ITERS>, d_out.data(), 0.1234567890123456);
        } else if (method == "uFP64_Exact_DualPipe") {
            cuda::launch(
                s, cfg, k_add_ufp64_dualpipe<ufp64, 2, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "BFP64_58b") {
            cuda::launch(s, cfg, k_add_bfp64<ITERS>, d_out.data(), 0x123456789LL, 0x987654321LL);
        } else if (method == "CCCL_fp32mp2_mid") {
            cuda::launch(
                s, cfg, k_add_cccl<cuda::fp32mp2_mid, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_mid") {
            cuda::launch(
                s, cfg, k_add_cccl<cuda::fp64emu_mid, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_high") {
            cuda::launch(
                s, cfg, k_add_cccl<cuda::fp64emu_high, ITERS>, d_out.data(), 0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_mid") {
            cuda::launch(
                s,
                cfg,
                k_add_cccl<cuda::fp64emu_unpacked_mid, ITERS>,
                d_out.data(),
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_high") {
            cuda::launch(
                s,
                cfg,
                k_add_cccl<cuda::fp64emu_unpacked_high, ITERS>,
                d_out.data(),
                0.1234567890123456
            );
        }
    });
}
NVBENCH_BENCH(bench_add).add_string_axis(
    "Method",
    {
        "Native_FP64",
        "DF64_48b",
        "CCCL_fp32mp2_mid",
        "TF72_72b",
        "uFP64_61b",
        "uFP64_DualPipe",
        "uFP64_Exact",
        "uFP64_Exact_Pure",
        "SoftFloat",
        "Mesa_float64",
        "uFP64_Exact_DualPipe",
        "BFP64_58b",
        "CCCL_fp64emu_mid",
        "CCCL_fp64emu_high",
        "CCCL_fp64emu_unp_mid",
        "CCCL_fp64emu_unp_high",
    }
);

static void bench_mul(nvbench::state& state) {
    const auto method = state.get_string("Method");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int num_sms = cuda::device_attributes::multiprocessor_count(dev);
    const int grid_blocks = num_sms * kGridBlocksPerSm;
    const std::size_t num_threads = static_cast<std::size_t>(grid_blocks) * kBlockSize;
    const int ws_blocks = num_sms * kWsBlocksPerSm;
    constexpr int kWsBlockSize = 384;
    const std::size_t ws_threads = static_cast<std::size_t>(ws_blocks) * kWsBlockSize;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(
        stream, pool, (method == "TF64_DualPipe") ? ws_threads : num_threads, cuda::no_init
    );
    stream.sync();

    constexpr int ITERS = 256;
    constexpr int kTfNatIters = 160;
    if (method == "TF64_DualPipe") {
        state.add_element_count(
            static_cast<std::size_t>(ws_blocks) * (256ULL * ITERS * 4 + 128ULL * kTfNatIters * 4),
            "Ops"
        );
    } else {
        std::size_t ops_per_iter = 4;
        if (method == "BFP64_DualPipe")
            ops_per_iter = 6;
        else if (method == "uFP64_Exact_DualPipe")
            ops_per_iter = 3;
        state.add_element_count(num_threads * ITERS * ops_per_iter, "Ops");
    }
    auto cfg = cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>());
    auto cfg_ws = cuda::make_config(cuda::grid_dims(ws_blocks), cuda::block_dims<kWsBlockSize>());

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(s, cfg, k_mul_native<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "DF64_48b") {
            cuda::launch(s, cfg, k_mul_df64<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "TF72_72b") {
            cuda::launch(s, cfg, k_mul_tf72<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "TF64_Anchored") {
            cuda::launch(s, cfg, k_mul_tf64_anchored<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "TF64_DualPipe") {
            cuda::launch(
                s, cfg_ws, k_mul_tf64_dualpipe<ITERS, kTfNatIters>, d_out.data(), 0.999999123456789
            );
        } else if (method == "uFP64_61b") {
            cuda::launch(s, cfg, k_mul_ufp64<ufp64_fast, ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "uFP64_DualPipe") {
            cuda::launch(
                s, cfg, k_mul_ufp64_dualpipe<ufp64_fast, 3, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "uFP64_Exact") {
            cuda::launch(s, cfg, k_mul_ufp64<ufp64, ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "uFP64_Exact_Pure") {
            cuda::launch(s, cfg, k_mul_ufp64<ufp64_pure, ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "SoftFloat") {
            cuda::launch(s, cfg, k_mul_softfloat<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "Mesa_float64") {
            cuda::launch(s, cfg, k_mul_mesa<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "uFP64_Exact_DualPipe") {
            cuda::launch(
                s, cfg, k_mul_ufp64_dualpipe<ufp64, 2, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "BFP64_58b") {
            cuda::launch(s, cfg, k_mul_bfp64<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "BFP64_DualPipe") {
            cuda::launch(s, cfg, k_mul_bfp64_dualpipe<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "CCCL_fp32mp2_mid") {
            cuda::launch(
                s, cfg, k_mul_cccl<cuda::fp32mp2_mid, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "CCCL_fp64emu_mid") {
            cuda::launch(
                s, cfg, k_mul_cccl<cuda::fp64emu_mid, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "CCCL_fp64emu_high") {
            cuda::launch(
                s, cfg, k_mul_cccl<cuda::fp64emu_high, ITERS>, d_out.data(), 0.999999123456789
            );
        } else if (method == "CCCL_fp64emu_unp_mid") {
            cuda::launch(
                s,
                cfg,
                k_mul_cccl<cuda::fp64emu_unpacked_mid, ITERS>,
                d_out.data(),
                0.999999123456789
            );
        } else if (method == "CCCL_fp64emu_unp_high") {
            cuda::launch(
                s,
                cfg,
                k_mul_cccl<cuda::fp64emu_unpacked_high, ITERS>,
                d_out.data(),
                0.999999123456789
            );
        }
    });
}
NVBENCH_BENCH(bench_mul).add_string_axis(
    "Method",
    {
        "Native_FP64",
        "DF64_48b",
        "CCCL_fp32mp2_mid",
        "TF72_72b",
        "TF64_Anchored",
        "TF64_DualPipe",
        "uFP64_61b",
        "uFP64_DualPipe",
        "uFP64_Exact",
        "uFP64_Exact_Pure",
        "SoftFloat",
        "Mesa_float64",
        "uFP64_Exact_DualPipe",
        "BFP64_58b",
        "BFP64_DualPipe",
        "CCCL_fp64emu_mid",
        "CCCL_fp64emu_high",
        "CCCL_fp64emu_unp_mid",
        "CCCL_fp64emu_unp_high",
    }
);

static void bench_fma(nvbench::state& state) {
    const auto method = state.get_string("Method");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int num_sms = cuda::device_attributes::multiprocessor_count(dev);
    const int grid_blocks = num_sms * kGridBlocksPerSm;
    const std::size_t num_threads = static_cast<std::size_t>(grid_blocks) * kBlockSize;
    const int ws_blocks = num_sms * kWsBlocksPerSm;
    constexpr int kWsBlockSize = 384;
    const std::size_t ws_threads = static_cast<std::size_t>(ws_blocks) * kWsBlockSize;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(
        stream, pool, (method == "Ozaki2_DualPipe") ? ws_threads : num_threads, cuda::no_init
    );
    stream.sync();

    constexpr int ITERS = 256;
    constexpr int kOzDualIters = 16;
    constexpr int kOzDualNatIters = 56;
    if (method == "Ozaki2_DualPipe") {
        state.add_element_count(
            static_cast<std::size_t>(ws_blocks) *
                (256ULL * 256ULL * kOzDualIters + 128ULL * kOzDualNatIters * 4),
            "FMAs"
        );
    } else {
        std::size_t ops_per_iter = 4;
        if (method == "uFP64_DualPipe")
            ops_per_iter = 5;
        else if (method == "BFP64_DualPipe")
            ops_per_iter = 9;
        else if (method == "TriPipe_TC_BFP_Native")
            ops_per_iter = 10;
        else if (method == "Ozaki2_CRT_S8")
            ops_per_iter = 16;
        state.add_element_count(num_threads * ITERS * ops_per_iter, "FMAs");
    }
    auto cfg = cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>());
    auto cfg_ws = cuda::make_config(cuda::grid_dims(ws_blocks), cuda::block_dims<kWsBlockSize>());

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (method == "Native_FP64") {
            cuda::launch(
                s, cfg, k_fma_native<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "DF64_Kouya26_48b") {
            cuda::launch(
                s, cfg, k_fma_df64_kouya<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "DF64_Opt_48b") {
            cuda::launch(
                s, cfg, k_fma_df64_opt<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "DF64_Lazy_48b") {
            cuda::launch(
                s, cfg, k_fma_df64_lazy<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "TF72_Kouya26_72b") {
            cuda::launch(
                s, cfg, k_fma_tf72_kouya<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "uFP64_61b") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64<ufp64_fast, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "uFP64_DualPipe") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64_dualpipe<ufp64_fast, 3, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "uFP64_Exact") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64<ufp64, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "uFP64_Exact_Pure") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64<ufp64_pure, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "SoftFloat") {
            cuda::launch(
                s, cfg, k_fma_softfloat<ITERS>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (method == "uFP64_Exact_DualPipe") {
            cuda::launch(
                s,
                cfg,
                k_fma_ufp64_dualpipe<ufp64, 2, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "BFP64_SplitAcc_58b") {
            cuda::launch(s, cfg, k_fma_bfp64_split<ITERS>, d_out.data(), 0.999999123456789);
        } else if (method == "BFP64_DualPipe") {
            cuda::launch(
                s,
                cfg,
                k_fma_bfp64_dualpipe<ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "TC_FP64_MMA_S8") {
            cuda::launch(s, cfg, k_fma_tc_fp64<ITERS>, d_out.data(), 0x01020304u, 0x05060708u);
        } else if (method == "Ozaki2_CRT_S8") {
            cuda::launch(s, cfg, k_fma_ozaki2_crt<16>, d_out.data(), 0x01020304u, 0x05060708u);
        } else if (method == "Ozaki2_DualPipe") {
            cuda::launch(
                s,
                cfg_ws,
                k_fma_ozaki2_dualpipe<kOzDualIters, kOzDualNatIters>,
                d_out.data(),
                0x01020304u,
                0x05060708u,
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "TriPipe_TC_BFP_Native") {
            cuda::launch(
                s,
                cfg,
                k_fma_tripipe<ITERS>,
                d_out.data(),
                0x01020304u,
                0x05060708u,
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp32mp2_mid") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp32mp2_mid, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp32mp2_low") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp32mp2_low, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_mid_mad") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_mid, true, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_high_fma") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_high, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_mid_mad") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_unpacked_mid, true, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_mid_fma") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_unpacked_mid, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        } else if (method == "CCCL_fp64emu_unp_high_fma") {
            cuda::launch(
                s,
                cfg,
                k_fma_cccl<cuda::fp64emu_unpacked_high, false, ITERS>,
                d_out.data(),
                0.999999123456789,
                0.1234567890123456
            );
        }
    });
}
NVBENCH_BENCH(bench_fma).add_string_axis(
    "Method",
    {
        "Native_FP64",
        "DF64_Kouya26_48b",
        "DF64_Opt_48b",
        "DF64_Lazy_48b",
        "CCCL_fp32mp2_mid",
        "CCCL_fp32mp2_low",
        "TF72_Kouya26_72b",
        "uFP64_61b",
        "uFP64_DualPipe",
        "uFP64_Exact",
        "uFP64_Exact_Pure",
        "SoftFloat",
        "uFP64_Exact_DualPipe",
        "BFP64_SplitAcc_58b",
        "BFP64_DualPipe",
        "TC_FP64_MMA_S8",
        "Ozaki2_CRT_S8",
        "Ozaki2_DualPipe",
        "TriPipe_TC_BFP_Native",
        "CCCL_fp64emu_mid_mad",
        "CCCL_fp64emu_high_fma",
        "CCCL_fp64emu_unp_mid_mad",
        "CCCL_fp64emu_unp_mid_fma",
        "CCCL_fp64emu_unp_high_fma",
    }
);

static void bench_div_sqrt(nvbench::state& state) {
    const auto op = state.get_string("Op");
    const auto method = state.get_string("Method");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    const int num_sms = cuda::device_attributes::multiprocessor_count(dev);
    const int grid_blocks = num_sms * kGridBlocksPerSm;
    const std::size_t num_threads = static_cast<std::size_t>(grid_blocks) * kBlockSize;
    const int ws_blocks = num_sms * kWsBlocksPerSm;
    constexpr int kWsBlockSize = 384;
    const std::size_t ws_threads = static_cast<std::size_t>(ws_blocks) * kWsBlockSize;
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    const bool dual_pipe = (method == "uFP64_DualPipe") || (method == "uFP64_Exact_DualPipe");
    auto d_out = cuda::make_buffer<double>(
        stream, pool, dual_pipe ? ws_threads : num_threads, cuda::no_init
    );
    stream.sync();

    constexpr int ITERS = 64;
    constexpr int kFastNatIters = 16;
    constexpr int kExactNatIters = 24;
    if (dual_pipe) {
        const std::size_t nat_iters = (method == "uFP64_DualPipe") ? kFastNatIters : kExactNatIters;
        state.add_element_count(
            static_cast<std::size_t>(ws_blocks) * (256ULL * ITERS * 4 + 128ULL * nat_iters * 4),
            "Ops"
        );
    } else {
        state.add_element_count(num_threads * ITERS * 4, "Ops");
    }
    auto cfg = cuda::make_config(cuda::grid_dims(grid_blocks), cuda::block_dims<kBlockSize>());
    auto cfg_ws = cuda::make_config(cuda::grid_dims(ws_blocks), cuda::block_dims<kWsBlockSize>());

    if (op == "div") {
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            if (method == "Native_FP64") {
                cuda::launch(s, cfg, k_div_native<ITERS>, d_out.data(), 3.141592653589793);
            } else if (method == "DF64_Opt_48b") {
                cuda::launch(s, cfg, k_div_df64<ITERS>, d_out.data(), 3.141592653589793);
            } else if (method == "CCCL_fp32mp2_mid") {
                cuda::launch(
                    s, cfg, k_div_cccl<cuda::fp32mp2_mid, ITERS>, d_out.data(), 3.141592653589793
                );
            } else if (method == "uFP64_Cubic_60b") {
                cuda::launch(
                    s, cfg, k_div_ufp64<ufp64_fast, ITERS>, d_out.data(), 3.141592653589793
                );
            } else if (method == "uFP64_DualPipe") {
                cuda::launch(
                    s,
                    cfg_ws,
                    k_div_ufp64_dualpipe<ufp64_fast, ITERS, kFastNatIters>,
                    d_out.data(),
                    3.141592653589793
                );
            } else if (method == "uFP64_Exact") {
                cuda::launch(s, cfg, k_div_ufp64<ufp64, ITERS>, d_out.data(), 3.141592653589793);
            } else if (method == "uFP64_Exact_Pure") {
                cuda::launch(
                    s, cfg, k_div_ufp64<ufp64_pure, ITERS>, d_out.data(), 3.141592653589793
                );
            } else if (method == "SoftFloat") {
                cuda::launch(s, cfg, k_div_softfloat<ITERS>, d_out.data(), 3.141592653589793);
            } else if (method == "Mesa_float64") {
                state.skip("N/A");
                return;
            } else if (method == "uFP64_Exact_DualPipe") {
                cuda::launch(
                    s,
                    cfg_ws,
                    k_div_ufp64_dualpipe<ufp64, ITERS, kExactNatIters>,
                    d_out.data(),
                    3.141592653589793
                );
            } else if (method == "CCCL_fp64emu_high") {
                cuda::launch(
                    s, cfg, k_div_cccl<cuda::fp64emu_high, ITERS>, d_out.data(), 3.141592653589793
                );
            } else if (method == "CCCL_fp64emu_unp_mid") {
                cuda::launch(
                    s,
                    cfg,
                    k_div_cccl<cuda::fp64emu_unpacked_mid, ITERS>,
                    d_out.data(),
                    3.141592653589793
                );
            }
        });
    } else if (op == "sqrt") {
        if (method == "DF64_Opt_48b" || dual_pipe) {
            state.skip("N/A");
            return;
        }
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            if (method == "Native_FP64") {
                cuda::launch(s, cfg, k_sqrt_native<ITERS>, d_out.data());
            } else if (method == "CCCL_fp32mp2_mid") {
                cuda::launch(s, cfg, k_sqrt_cccl<cuda::fp32mp2_mid, ITERS>, d_out.data());
            } else if (method == "uFP64_Cubic_60b") {
                cuda::launch(s, cfg, k_sqrt_ufp64<ufp64_fast, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact") {
                cuda::launch(s, cfg, k_sqrt_ufp64<ufp64, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact_Pure") {
                cuda::launch(s, cfg, k_sqrt_ufp64<ufp64_pure, ITERS>, d_out.data());
            } else if (method == "SoftFloat") {
                cuda::launch(s, cfg, k_sqrt_softfloat<ITERS>, d_out.data());
            } else if (method == "Mesa_float64") {
                cuda::launch(s, cfg, k_sqrt_mesa<ITERS>, d_out.data());
            } else if (method == "CCCL_fp64emu_high") {
                cuda::launch(s, cfg, k_sqrt_cccl<cuda::fp64emu_high, ITERS>, d_out.data());
            } else if (method == "CCCL_fp64emu_unp_mid") {
                cuda::launch(s, cfg, k_sqrt_cccl<cuda::fp64emu_unpacked_mid, ITERS>, d_out.data());
            }
        });
    } else if (op == "rsqrt") {
        if (method == "DF64_Opt_48b" || method == "SoftFloat" || method == "Mesa_float64" ||
            dual_pipe) {
            state.skip("N/A");
            return;
        }
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            if (method == "Native_FP64") {
                cuda::launch(s, cfg, k_rsqrt_native<ITERS>, d_out.data());
            } else if (method == "CCCL_fp32mp2_mid") {
                cuda::launch(s, cfg, k_rsqrt_cccl_mp2<cuda::fp32mp2_mid, ITERS>, d_out.data());
            } else if (method == "uFP64_Cubic_60b") {
                cuda::launch(s, cfg, k_rsqrt_ufp64<ufp64_fast, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact") {
                cuda::launch(s, cfg, k_rsqrt_ufp64<ufp64, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact_Pure") {
                cuda::launch(s, cfg, k_rsqrt_ufp64<ufp64_pure, ITERS>, d_out.data());
            } else if (method == "CCCL_fp64emu_high") {
                cuda::launch(s, cfg, k_rsqrt_cccl_fpemu<cuda::fp64emu_high, ITERS>, d_out.data());
            } else if (method == "CCCL_fp64emu_unp_mid") {
                cuda::launch(
                    s, cfg, k_rsqrt_cccl_fpemu<cuda::fp64emu_unpacked_mid, ITERS>, d_out.data()
                );
            }
        });
    }
}
NVBENCH_BENCH(bench_div_sqrt)
    .add_string_axis("Op", {"div", "sqrt", "rsqrt"})
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "DF64_Opt_48b",
            "CCCL_fp32mp2_mid",
            "uFP64_Cubic_60b",
            "uFP64_DualPipe",
            "uFP64_Exact",
            "uFP64_Exact_Pure",
            "SoftFloat",
            "Mesa_float64",
            "uFP64_Exact_DualPipe",
            "CCCL_fp64emu_high",
            "CCCL_fp64emu_unp_mid",
        }
    );

// --- MATH (Transcendentals) ---
enum class MathOp {
    Log,
    Log2,
    Log10,
    Log1p,
    Exp,
    Exp2,
    Expm1,
    Sin,
    Cos,
    Tan,
    Atan,
    Atan2,
    Pow,
    Cbrt,
    Hypot,
    Sinh,
    Cosh,
    Tanh,
    Erfc,
};

template <MathOp Op>
__device__ __noinline__ double eval_math_native(double a) noexcept {
    if constexpr (Op == MathOp::Log)
        return ::log(a);
    else if constexpr (Op == MathOp::Log2)
        return ::log2(a);
    else if constexpr (Op == MathOp::Log10)
        return ::log10(a);
    else if constexpr (Op == MathOp::Log1p)
        return ::log1p(a);
    else if constexpr (Op == MathOp::Exp)
        return ::exp(a);
    else if constexpr (Op == MathOp::Exp2)
        return ::exp2(a);
    else if constexpr (Op == MathOp::Expm1)
        return ::expm1(a);
    else if constexpr (Op == MathOp::Sin)
        return ::sin(a);
    else if constexpr (Op == MathOp::Cos)
        return ::cos(a);
    else if constexpr (Op == MathOp::Tan)
        return ::tan(a);
    else if constexpr (Op == MathOp::Atan)
        return ::atan(a);
    else if constexpr (Op == MathOp::Atan2)
        return ::atan2(a, 1.3);
    else if constexpr (Op == MathOp::Pow)
        return ::pow(a, 1.37);
    else if constexpr (Op == MathOp::Cbrt)
        return ::cbrt(a);
    else if constexpr (Op == MathOp::Hypot)
        return ::hypot(a, 0.7);
    else if constexpr (Op == MathOp::Sinh)
        return ::sinh(a);
    else if constexpr (Op == MathOp::Cosh)
        return ::cosh(a);
    else if constexpr (Op == MathOp::Tanh)
        return ::tanh(a);
    else
        return ::erfc(a);
}

template <typename U, MathOp Op>
__device__ __noinline__ U eval_math_ufp64(U a) noexcept {
    if constexpr (Op == MathOp::Log)
        return fp64_emu::log(a);
    else if constexpr (Op == MathOp::Log2)
        return fp64_emu::log2(a);
    else if constexpr (Op == MathOp::Log10)
        return fp64_emu::log10(a);
    else if constexpr (Op == MathOp::Log1p)
        return fp64_emu::log1p(a);
    else if constexpr (Op == MathOp::Exp)
        return fp64_emu::exp(a);
    else if constexpr (Op == MathOp::Exp2)
        return fp64_emu::exp2(a);
    else if constexpr (Op == MathOp::Expm1)
        return fp64_emu::expm1(a);
    else if constexpr (Op == MathOp::Sin)
        return fp64_emu::sin(a);
    else if constexpr (Op == MathOp::Cos)
        return fp64_emu::cos(a);
    else if constexpr (Op == MathOp::Tan)
        return fp64_emu::tan(a);
    else if constexpr (Op == MathOp::Atan)
        return fp64_emu::atan(a);
    else if constexpr (Op == MathOp::Atan2)
        return fp64_emu::atan2(a, U{1.3});
    else if constexpr (Op == MathOp::Pow)
        return fp64_emu::pow(a, U{1.37});
    else if constexpr (Op == MathOp::Cbrt)
        return fp64_emu::cbrt(a);
    else if constexpr (Op == MathOp::Hypot)
        return fp64_emu::hypot(a, U{0.7});
    else if constexpr (Op == MathOp::Sinh)
        return fp64_emu::sinh(a);
    else if constexpr (Op == MathOp::Cosh)
        return fp64_emu::cosh(a);
    else if constexpr (Op == MathOp::Tanh)
        return fp64_emu::tanh(a);
    else
        return fp64_emu::erfc(a);
}

template <MathOp Op, int ITERS>
__global__ void k_math_native(double* out) {
    double a0 = 0.55 + static_cast<double>(threadIdx.x) * 1e-4;
    double a1 = a0 + 0.05;
    double a2 = a0 + 0.10;
    double a3 = a0 + 0.15;
    _Pragma("unroll 1")
    for (int i = 0; i < ITERS; ++i) {
        a0 = __fma_rn(eval_math_native<Op>(a0), 0.125, 0.5);
        a1 = __fma_rn(eval_math_native<Op>(a1), 0.125, 0.5);
        a2 = __fma_rn(eval_math_native<Op>(a2), 0.125, 0.5);
        a3 = __fma_rn(eval_math_native<Op>(a3), 0.125, 0.5);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = a0 + a1 + a2 + a3;
}

template <typename U, MathOp Op, int ITERS>
__global__ void k_math_ufp64(double* out) {
    U base = fma(U(static_cast<int>(threadIdx.x)), U(1e-4), U(0.55));
    U a0 = base;
    U a1 = add(base, U(0.05));
    U a2 = add(base, U(0.10));
    U a3 = add(base, U(0.15));
    const U c_scale = U(0.125);
    const U c_bias = U(0.5);
    _Pragma("unroll 1")
    for (int i = 0; i < ITERS; ++i) {
        a0 = fma(eval_math_ufp64<U, Op>(a0), c_scale, c_bias);
        a1 = fma(eval_math_ufp64<U, Op>(a1), c_scale, c_bias);
        a2 = fma(eval_math_ufp64<U, Op>(a2), c_scale, c_bias);
        a3 = fma(eval_math_ufp64<U, Op>(a3), c_scale, c_bias);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(add(add(a0, a1), add(a2, a3)));
}

void bench_math(nvbench::state& state) {
    const std::string op = state.get_string("Op");
    const std::string method = state.get_string("Method");
    constexpr int ITERS = 32;

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    const int num_blocks = kGridBlocksPerSm * cuda::device_attributes::multiprocessor_count(dev);
    const auto num_threads =
        static_cast<std::size_t>(num_blocks) * static_cast<std::size_t>(kBlockSize);
    auto d_out = cuda::make_buffer<double>(stream, pool, num_threads, cuda::no_init);
    auto cfg = cuda::make_config(cuda::grid_dims(num_blocks), cuda::block_dims<kBlockSize>());

    state.add_element_count(num_threads * static_cast<std::size_t>(ITERS) * 4ULL, "Ops");

    auto run_for = [&]<MathOp Op>() {
        state.exec([&](nvbench::launch& launch) {
            cuda::stream_ref s{launch.get_stream()};
            if (method == "Native_FP64") {
                cuda::launch(s, cfg, k_math_native<Op, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact") {
                cuda::launch(s, cfg, k_math_ufp64<ufp64, Op, ITERS>, d_out.data());
            } else if (method == "uFP64_Exact_Pure") {
                cuda::launch(s, cfg, k_math_ufp64<ufp64_pure, Op, ITERS>, d_out.data());
            } else if (method == "uFP64_Fast") {
                cuda::launch(s, cfg, k_math_ufp64<ufp64_fast, Op, ITERS>, d_out.data());
            }
        });
    };

    if (op == "log")
        run_for.template operator()<MathOp::Log>();
    else if (op == "log2")
        run_for.template operator()<MathOp::Log2>();
    else if (op == "log10")
        run_for.template operator()<MathOp::Log10>();
    else if (op == "log1p")
        run_for.template operator()<MathOp::Log1p>();
    else if (op == "exp")
        run_for.template operator()<MathOp::Exp>();
    else if (op == "exp2")
        run_for.template operator()<MathOp::Exp2>();
    else if (op == "expm1")
        run_for.template operator()<MathOp::Expm1>();
    else if (op == "sin")
        run_for.template operator()<MathOp::Sin>();
    else if (op == "cos")
        run_for.template operator()<MathOp::Cos>();
    else if (op == "tan")
        run_for.template operator()<MathOp::Tan>();
    else if (op == "atan")
        run_for.template operator()<MathOp::Atan>();
    else if (op == "atan2")
        run_for.template operator()<MathOp::Atan2>();
    else if (op == "pow")
        run_for.template operator()<MathOp::Pow>();
    else if (op == "cbrt")
        run_for.template operator()<MathOp::Cbrt>();
    else if (op == "hypot")
        run_for.template operator()<MathOp::Hypot>();
    else if (op == "sinh")
        run_for.template operator()<MathOp::Sinh>();
    else if (op == "cosh")
        run_for.template operator()<MathOp::Cosh>();
    else if (op == "tanh")
        run_for.template operator()<MathOp::Tanh>();
    else if (op == "erfc")
        run_for.template operator()<MathOp::Erfc>();
}
NVBENCH_BENCH(bench_math)
    .add_string_axis(
        "Op",
        {
            "log",  "log2",  "log10", "log1p", "exp",   "exp2", "expm1", "sin",  "cos",  "tan",
            "atan", "atan2", "pow",   "cbrt",  "hypot", "sinh", "cosh",  "tanh", "erfc",
        }
    )
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "uFP64_Exact",
            "uFP64_Exact_Pure",
            "uFP64_Fast",
        }
    );
