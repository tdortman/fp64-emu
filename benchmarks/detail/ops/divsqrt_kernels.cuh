#pragma once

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

__device__ __forceinline__ void native_reset_exp1(double& v) {
    uint64_t raw = static_cast<uint64_t>(__double_as_longlong(v));
    raw = (raw & ~(0x7FFULL << 52)) | (1024ULL << 52);
    v = __longlong_as_double(static_cast<long long>(raw));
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
        native_reset_exp1(a0);
        native_reset_exp1(a1);
        native_reset_exp1(a2);
        native_reset_exp1(a3);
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
        a0 = rsqrt(a0);
        a1 = rsqrt(a1);
        a2 = rsqrt(a2);
        a3 = rsqrt(a3);
        native_reset_exp1(a0);
        native_reset_exp1(a1);
        native_reset_exp1(a2);
        native_reset_exp1(a3);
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
    } else if constexpr (sizeof(T) == 2 * sizeof(float)) {
        struct FloatPair {
            float hi;
            float lo;
        };
        auto p = cuda::std::bit_cast<FloatPair>(v);
        uint32_t hb = cuda::std::bit_cast<uint32_t>(p.hi);
        const bool below_pow2 = ((hb & 0x7FFFFFu) == 0u) && (p.lo < 0.0f);
        const int exp_eff = static_cast<int>((hb >> 23) & 0xFFu) - (below_pow2 ? 1 : 0);
        const int delta = 128 - exp_eff;  // scale value into [2, 4) (unbiased exp = +1)
        const int new_hi = static_cast<int>((hb >> 23) & 0xFFu) + delta;
        hb = (hb & ~(0xFFu << 23)) | (static_cast<uint32_t>(new_hi) << 23);
        p.hi = cuda::std::bit_cast<float>(hb);
        uint32_t lb = cuda::std::bit_cast<uint32_t>(p.lo);
        const int exp_lo = static_cast<int>((lb >> 23) & 0xFFu);
        if (exp_lo > 0 && exp_lo < 255) {
            const int new_lo = exp_lo + delta;
            p.lo = (new_lo > 0 && new_lo < 255)
                       ? cuda::std::bit_cast<float>(
                             (lb & ~(0xFFu << 23)) | (static_cast<uint32_t>(new_lo) << 23)
                         )
                       : 0.0f;
        }
        v = cuda::std::bit_cast<T>(p);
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
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = rsqrt(a0);
        a1 = rsqrt(a1);
        a2 = rsqrt(a2);
        a3 = rsqrt(a3);
        cccl_reset_sqrt_exp(a0);
        cccl_reset_sqrt_exp(a1);
        cccl_reset_sqrt_exp(a2);
        cccl_reset_sqrt_exp(a3);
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
    const double d0 = 1.0001 + threadIdx.x * 1e-6;
    uint64_t a0 = softfloat::from_double(d0);
    uint64_t a1 = softfloat::from_double(d0 + 1e-4);
    uint64_t a2 = softfloat::from_double(d0 + 2e-4);
    uint64_t a3 = softfloat::from_double(d0 + 3e-4);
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
    const double d0 = 1.0001 + threadIdx.x * 1e-6;
    uint64_t a0 = softfloat::from_double(d0);
    uint64_t a1 = softfloat::from_double(d0 + 1e-4);
    uint64_t a2 = softfloat::from_double(d0 + 2e-4);
    uint64_t a3 = softfloat::from_double(d0 + 3e-4);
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
    const double d0 = 1.0 + threadIdx.x * 1e-5;
    uint64_t a0 = softfloat::from_double(d0);
    uint64_t a1 = softfloat::from_double(d0 + 0.1);
    uint64_t a2 = softfloat::from_double(d0 + 0.2);
    uint64_t a3 = softfloat::from_double(d0 + 0.3);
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
