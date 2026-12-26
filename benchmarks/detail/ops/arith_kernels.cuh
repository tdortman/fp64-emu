#pragma once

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

// NOTE: BFP64 scalar microbenchmarks below measure raw Q5.58 fixed-point inner-loop throughput
// (no per-op exponent range check or FP64 fallback; add is add.s64, fma is 3-mul split acc).
template <int ITERS>
__global__ void k_mul_bfp64(double* out, double b) {
    // e_shared = 0 puts both b (~0.999999) and a (~1.0001) in Q5.58 so mul<58>(a, ib) computes a*b.
    int64_t ib = bfp64::from_double<58>(b, 0);
    int64_t a0 = bfp64::from_double<58>(1.0001 + threadIdx.x * 1e-6, 0);
    int64_t a1 = bfp64::from_double<58>(1.0002 + threadIdx.x * 1e-6, 0);
    int64_t a2 = bfp64::from_double<58>(1.0003 + threadIdx.x * 1e-6, 0);
    int64_t a3 = bfp64::from_double<58>(1.0004 + threadIdx.x * 1e-6, 0);
    _Pragma("unroll 8")
    for (int i = 0; i < ITERS; ++i) {
        a0 = bfp64::mul<58>(a0, ib);
        a1 = bfp64::mul<58>(a1, ib);
        a2 = bfp64::mul<58>(a2, ib);
        a3 = bfp64::mul<58>(a3, ib);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = bfp64::to_double<58>(a0 + a1 + a2 + a3, 0);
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
