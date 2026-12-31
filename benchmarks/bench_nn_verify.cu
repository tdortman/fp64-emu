// Sound Neural Network Verification benchmark: DeepPoly / CROWN outward-rounded
// linear bound propagation on the official VNN-COMP `nn4sys / mscn_2048d` model
// (25.2M parameters, Kipf et al. CIDR'19; VNN-COMP 2022-2025) and a calibrated
// ill-conditioned Branch-and-Bound leaf soundness stress test.
//
// Workloads:
//   1. MSCN_2048d_BaB2048   - Official VNN-COMP `mscn_2048d.onnx` + first 8 queries of
//                             `cardinality_0_500_2048.vnnlib` partitioned into 256 contiguous
//                             BaB sub-boxes each (2,048 sub-boxes) verified to 100% UNSAT
//                             in one batched sound CROWN-IBP pass.
//   2. MSCN_2048d_DeepPoly  - Official VNN-COMP `mscn_2048d.onnx` + the same 8 unsplit root
//                             queries with full DeepPoly intermediate neuron back-substitution
//                             (4096x2048x2048 per query, verifying 3/8 vs 0/8 for IBP/CROWN-IBP).
//   3. IllCond_Soundness    - Calibrated Branch-and-Bound leaf (Width=2048, Queries=1024:
//                             512 safe + 512 unsafe) with exact +/-2^34 cancellation and +/-1e-6
//                             safety margins, demonstrating false verification in unsound cuBLAS
//                             and over-approximation loss in Rump / scalar GPUPoly.
//
// Methods compared on identical models and specifications:
//   1. Exact_TC_uFP64_Intv  - Ours: sound 2-GEMM midpoint-radius using fused exact
//                             directed-rounding Tensor-Core DGEMM ([fl_RD, fl_RU])
//                             and ufp64 directed rounding (zero FP64 SASS).
//   2. GPUPoly_Scalar_FP64  - Sound register-tiled CUDA kernel implementing GPUPoly's
//                             Intv<double>::fma (__fma_rd / __fma_ru).
//   3. Rump_cuBLAS_FP64     - Sound 3-GEMM Rump (2012) midpoint-radius via cublasDgemm
//                             with rigorous gamma_{K+1}|mA||W| + (1+gamma) rA|W| bound.
//   4. cuBLAS_FP64_Unsound  - Unsound RNE 2-GEMM midpoint-radius via cublasDgemm.

#include <fp64_emu/dgemm_tc.cuh>
#include <fp64_emu/ufp64.cuh>

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <cublas_v2.h>

#include <algorithm>
#include <bit>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <limits>
#include <memory>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

#ifndef VNNCOMP_DATA_DIR
    #define VNNCOMP_DATA_DIR "benchmarks/data/vnncomp"
#endif

namespace {

using fp64_emu::ufp64;

constexpr int kMscnH = 2048;
constexpr int kMscnInputDim = 154;  // 11 x 14
constexpr int kMscnDeepPolyQueries = 8;

struct cublas_guard {
    cublasHandle_t handle = nullptr;
    cublas_guard() {
        const auto st = cublasCreate(&handle);
        if (st != CUBLAS_STATUS_SUCCESS) {
            throw std::runtime_error("cublasCreate failed");
        }
    }
    ~cublas_guard() {
        if (handle != nullptr) cublasDestroy(handle);
    }
    cublas_guard(const cublas_guard&) = delete;
    cublas_guard& operator=(const cublas_guard&) = delete;
};

void check_cublas(cublasStatus_t st, const char* what) {
    if (st != CUBLAS_STATUS_SUCCESS) {
        throw std::runtime_error(std::string(what) + " failed");
    }
}

// --- Exact host Kulisch dot product (for IllCond_Soundness oracle) ---
double exact_host_dot(const double* a, const double* b, int n) {
    constexpr int kBitBase = -2272;
    constexpr int kBuckets = 138;
    int64_t acc[kBuckets] = {};
    for (int k = 0; k < n; ++k) {
        const auto ab = std::bit_cast<uint64_t>(a[k]);
        const auto bb = std::bit_cast<uint64_t>(b[k]);
        const auto ae = static_cast<uint32_t>((ab >> 52) & 0x7FFULL);
        const auto be = static_cast<uint32_t>((bb >> 52) & 0x7FFULL);
        const uint64_t af = ab & 0x000FFFFFFFFFFFFFULL;
        const uint64_t bf = bb & 0x000FFFFFFFFFFFFFULL;
        if ((ae == 0u && af == 0ULL) || (be == 0u && bf == 0ULL)) continue;
        auto decompose = [](uint64_t bits, int32_t& e_out, uint64_t& m_out) {
            const auto er = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
            const uint64_t fr = bits & 0x000FFFFFFFFFFFFFULL;
            if (er == 0u) {
                const int sh = std::countl_zero(fr) - 11;
                m_out = fr << sh;
                e_out = -1022 - sh;
            } else {
                m_out = fr | (1ULL << 52);
                e_out = static_cast<int32_t>(er) - 1023;
            }
        };
        int32_t ea = 0, eb = 0;
        uint64_t ma = 0, mb = 0;
        decompose(ab, ea, ma);
        decompose(bb, eb, mb);
        const bool p_neg = (((ab ^ bb) >> 63) != 0ULL);
        const unsigned __int128 prod = static_cast<unsigned __int128>(ma) * mb;
        const auto p_lo = static_cast<uint64_t>(prod);
        const auto p_hi = static_cast<uint64_t>(prod >> 64);
        const int bit_pos = (ea + eb - 104) - kBitBase;
        const int idx = bit_pos >> 5;
        const int rem = bit_pos & 31;
        const uint64_t s0 = p_lo << rem;
        const uint64_t s1 = (rem == 0) ? p_hi : ((p_hi << rem) | (p_lo >> (64 - rem)));
        const uint64_t s2 = (rem <= 22) ? 0ULL : (p_hi >> (64 - rem));
        const uint32_t w[5] = {
            static_cast<uint32_t>(s0),
            static_cast<uint32_t>(s0 >> 32),
            static_cast<uint32_t>(s1),
            static_cast<uint32_t>(s1 >> 32),
            static_cast<uint32_t>(s2),
        };
        for (int t = 0; t < 5; ++t) {  // NOLINT(modernize-loop-convert)
            acc[idx + t] += p_neg ? -static_cast<int64_t>(w[t]) : static_cast<int64_t>(w[t]);
        }
    }
    uint32_t u[kBuckets];
    int64_t carry = 0;
    for (int b = 0; b < kBuckets; ++b) {
        const int64_t v = acc[b] + carry;
        u[b] = static_cast<uint32_t>(v & 0xFFFFFFFFLL);
        carry = v >> 32;
    }
    const bool neg = (carry < 0);
    if (neg) {
        uint64_t c = 1ULL;
        for (int b = 0; b < kBuckets; ++b) {
            const uint64_t v = static_cast<uint64_t>(~u[b]) + c;
            u[b] = static_cast<uint32_t>(v & 0xFFFFFFFFULL);
            c = v >> 32;
        }
    }
    int top_b = -1;
    for (int b = kBuckets - 1; b >= 0; --b) {
        if (u[b] != 0u) {
            top_b = b;
            break;
        }
    }
    if (top_b < 0) return 0.0;
    const int lz = std::countl_zero(u[top_b]);
    int32_t exp_true = kBitBase + top_b * 32 + (31 - lz);
    const uint32_t u0 = u[top_b];
    const uint32_t u1 = (top_b >= 1) ? u[top_b - 1] : 0u;
    const uint32_t u2 = (top_b >= 2) ? u[top_b - 2] : 0u;
    uint64_t top64 = 0ULL;
    bool tail_sticky = false;
    if (lz == 0) {
        top64 = (static_cast<uint64_t>(u0) << 32) | u1;
        tail_sticky = (u2 != 0u);
    } else {
        top64 = (static_cast<uint64_t>(u0) << (32 + lz)) | (static_cast<uint64_t>(u1) << lz) |
                (static_cast<uint64_t>(u2) >> (32 - lz));
        tail_sticky = ((u2 << lz) != 0u);
    }
    for (int b = 0; b <= top_b - 3; ++b) {
        if (u[b] != 0u) {
            tail_sticky = true;
            break;
        }
    }
    const uint64_t sign_bit = neg ? 0x8000000000000000ULL : 0ULL;
    if (exp_true > 1023) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
    if (exp_true >= -1022) {
        uint64_t sig = top64 >> 11;
        const bool rb = ((top64 >> 10) & 1ULL) != 0ULL;
        const bool st = ((top64 & 0x3FFULL) != 0ULL) || tail_sticky;
        if (rb && (st || ((sig & 1ULL) != 0ULL))) {
            ++sig;
            if (sig == (1ULL << 53)) {
                sig >>= 1;
                ++exp_true;
                if (exp_true > 1023) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
            }
        }
        const uint64_t frac = sig & 0x000FFFFFFFFFFFFFULL;
        const auto eb = static_cast<uint64_t>(exp_true) + 1023ULL;
        return std::bit_cast<double>(sign_bit | (eb << 52) | frac);
    }
    const int32_t sub_sh = -1022 - exp_true;
    if (sub_sh > 53) return std::bit_cast<double>(sign_bit);
    uint64_t sig = 0ULL;
    bool rb = false, st = false;
    if (sub_sh == 53) {
        rb = true;
        st = ((top64 & 0x7FFFFFFFFFFFFFFFULL) != 0ULL) || tail_sticky;
    } else {
        const int shift = 11 + sub_sh;
        sig = top64 >> shift;
        rb = ((top64 >> (shift - 1)) & 1ULL) != 0ULL;
        st = ((top64 & ((1ULL << (shift - 1)) - 1ULL)) != 0ULL) || tail_sticky;
    }
    if (rb && (st || ((sig & 1ULL) != 0ULL))) ++sig;
    return std::bit_cast<double>(sign_bit | sig);
}

// ============================================================================
// Zero-FP64-SASS bit-level & ufp64 primitives (for Exact_TC_uFP64_Intv)
// ============================================================================

__device__ __forceinline__ bool bits_is_zero_f64(double x) noexcept {
    const auto b = static_cast<uint64_t>(__double_as_longlong(x));
    const auto lo = static_cast<uint32_t>(b);
    const auto hi = static_cast<uint32_t>(b >> 32);
    return (lo | (hi & 0x7FFFFFFFu)) == 0u;
}

__device__ __forceinline__ bool bits_eq_f64(double a, double b) noexcept {
    const auto ba = static_cast<uint64_t>(__double_as_longlong(a));
    const auto bb = static_cast<uint64_t>(__double_as_longlong(b));
    const uint64_t d = ba ^ bb;
    return (static_cast<uint32_t>(d) | static_cast<uint32_t>(d >> 32)) == 0u;
}

__device__ __forceinline__ bool bits_is_one_f64(double x) noexcept {
    const auto b = static_cast<uint64_t>(__double_as_longlong(x));
    const auto lo = static_cast<uint32_t>(b);
    const auto hi = static_cast<uint32_t>(b >> 32);
    return (lo == 0u) && (hi == 0x3FF00000u);
}

__device__ __forceinline__ bool bits_is_neg_nonzero_f64(double x) noexcept {
    const auto b = static_cast<uint64_t>(__double_as_longlong(x));
    const auto lo = static_cast<uint32_t>(b);
    const auto hi = static_cast<uint32_t>(b >> 32);
    return ((hi >> 31) != 0u) && ((lo | (hi & 0x7FFFFFFFu)) != 0u);
}

__device__ __forceinline__ bool bits_is_pos_nonzero_f64(double x) noexcept {
    const auto b = static_cast<uint64_t>(__double_as_longlong(x));
    const auto lo = static_cast<uint32_t>(b);
    const auto hi = static_cast<uint32_t>(b >> 32);
    return ((hi >> 31) == 0u) && ((lo | (hi & 0x7FFFFFFFu)) != 0u);
}

__device__ __forceinline__ double bits_neg_f64(double x) noexcept {
    const auto b = static_cast<uint64_t>(__double_as_longlong(x));
    const auto lo = static_cast<uint32_t>(b);
    const uint32_t hi = static_cast<uint32_t>(b >> 32) ^ 0x80000000u;
    const uint64_t nb = (static_cast<uint64_t>(hi) << 32) | lo;
    return __longlong_as_double(static_cast<long long>(nb));
}

__device__ __forceinline__ double bits_relu_f64(double x) noexcept {
    const auto b = static_cast<uint64_t>(__double_as_longlong(x));
    const auto hi = static_cast<uint32_t>(b >> 32);
    return ((hi >> 31) != 0u) ? __longlong_as_double(0LL) : x;
}

__device__ __forceinline__ int64_t f64_ord_key(double x) noexcept {
    const auto b = static_cast<uint64_t>(__double_as_longlong(x));
    const uint64_t mask =
        static_cast<uint64_t>(static_cast<int64_t>(b) >> 63) & 0x7FFFFFFFFFFFFFFFULL;
    return static_cast<int64_t>(b ^ mask);
}

__device__ __forceinline__ double bits_min_f64(double a, double b) noexcept {
    return (f64_ord_key(a) < f64_ord_key(b)) ? a : b;
}

__device__ __forceinline__ double bits_max_f64(double a, double b) noexcept {
    return (f64_ord_key(a) > f64_ord_key(b)) ? a : b;
}

__device__ __forceinline__ ufp64 ufp64_zero() noexcept {
    return ufp64::from_raw(::fp64_emu::detail::unpacked::kOne, -::fp64_emu::detail::unpacked::kInf);
}

__device__ __forceinline__ ufp64 add_rd_fast(ufp64 a, ufp64 b) noexcept {
    constexpr float kNegInf = -::fp64_emu::detail::unpacked::kInf;
    if (a.exp == kNegInf) return b;
    if (b.exp == kNegInf) return a;
    return fp64_emu::add_rd(a, b);
}

__device__ __forceinline__ ufp64 add_ru_fast(ufp64 a, ufp64 b) noexcept {
    constexpr float kNegInf = -::fp64_emu::detail::unpacked::kInf;
    if (a.exp == kNegInf) return b;
    if (b.exp == kNegInf) return a;
    return fp64_emu::add_ru(a, b);
}

__device__ __forceinline__ ufp64 sub_ru_fast(ufp64 a, ufp64 b) noexcept {
    constexpr float kNegInf = -::fp64_emu::detail::unpacked::kInf;
    if (b.exp == kNegInf) return a;
    if (a.exp == kNegInf) return -b;
    return fp64_emu::sub_ru(a, b);
}

__device__ __forceinline__ ufp64 sub_rd_fast(ufp64 a, ufp64 b) noexcept {
    constexpr float kNegInf = -::fp64_emu::detail::unpacked::kInf;
    if (b.exp == kNegInf) return a;
    if (a.exp == kNegInf) return -b;
    return fp64_emu::sub_rd(a, b);
}

__device__ __forceinline__ void inv_count_bounds_bits(int cnt, double& inv_lo, double& inv_hi) {
    if (cnt == 1) {
        inv_lo = __longlong_as_double(0x3FF0000000000000LL);
        inv_hi = inv_lo;
    } else if (cnt == 2) {
        inv_lo = __longlong_as_double(0x3FE0000000000000LL);
        inv_hi = inv_lo;
    } else if (cnt == 3) {
        inv_lo = __longlong_as_double(0x3FD5555555555555LL);
        inv_hi = __longlong_as_double(0x3FD5555555555556LL);
    } else if (cnt == 4) {
        inv_lo = __longlong_as_double(0x3FD0000000000000LL);
        inv_hi = inv_lo;
    } else {
        const ufp64 one{__longlong_as_double(0x3FF0000000000000LL)};
        const ufp64 den{static_cast<float>(cnt)};
        inv_lo = static_cast<double>(fp64_emu::div_rd(one, den));
        inv_hi = static_cast<double>(fp64_emu::div_ru(one, den));
    }
}

__device__ __forceinline__ double
interval_mul_min_ufp64(double a_lo, double a_hi, double b_lo, double b_hi) noexcept {
    const ufp64 al{a_lo};
    const ufp64 ah{a_hi};
    const ufp64 bl{b_lo};
    const ufp64 bh{b_hi};
    const double p0 = static_cast<double>(fp64_emu::mul_rd(al, bl));
    const double p1 = static_cast<double>(fp64_emu::mul_rd(al, bh));
    const double p2 = static_cast<double>(fp64_emu::mul_rd(ah, bl));
    const double p3 = static_cast<double>(fp64_emu::mul_rd(ah, bh));
    return bits_min_f64(bits_min_f64(p0, p1), bits_min_f64(p2, p3));
}

// ============================================================================
// Zero-FP64-SASS ufp64 kernels (Exact_TC_uFP64_Intv)
// ============================================================================

__global__ void split_midpoint_radius_ufp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    double* __restrict__ mA,
    double* __restrict__ rA,
    int M,
    int K
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    const double* row_lo = A_lo + static_cast<int64_t>(i) * K;
    const double* row_hi = A_hi + static_cast<int64_t>(i) * K;
    double* row_m = mA + static_cast<int64_t>(i) * K;
    double* row_r = rA + static_cast<int64_t>(i) * K;

    const ufp64 half{__longlong_as_double(0x3FE0000000000000LL)};
    uint64_t max_r_bits = 0ULL;
    for (int k = tid; k < K; k += static_cast<int>(blockDim.x)) {
        const double lo_d = row_lo[k];
        const double hi_d = row_hi[k];
        if (bits_eq_f64(lo_d, hi_d)) {
            row_m[k] = lo_d;
            row_r[k] = __longlong_as_double(0LL);
            continue;
        }
        const ufp64 lo{lo_d};
        const ufp64 hi{hi_d};
        const ufp64 mid = (lo + hi) * half;
        const ufp64 r1 = sub_ru_fast(mid, lo);
        const ufp64 r2 = sub_ru_fast(hi, mid);
        const auto r1_b = static_cast<uint64_t>(__double_as_longlong(static_cast<double>(r1)));
        const auto r2_b = static_cast<uint64_t>(__double_as_longlong(static_cast<double>(r2)));
        const uint64_t r_b = (r1_b > r2_b) ? r1_b : r2_b;
        row_m[k] = static_cast<double>(mid);
        row_r[k] = __longlong_as_double(static_cast<long long>(r_b));
        if (r_b > max_r_bits) max_r_bits = r_b;
    }

    __shared__ uint64_t s_max[256];
    s_max[tid] = max_r_bits;
    __syncthreads();
    for (int stride = 128; stride > 0; stride >>= 1) {
        if (tid < stride && s_max[tid + stride] > s_max[tid]) s_max[tid] = s_max[tid + stride];
        __syncthreads();
    }
    const uint64_t row_max_b = s_max[0];
    const auto max_exp = static_cast<int>((row_max_b >> 52) & 0x7FFULL);
    if (max_exp > 11) {
        // Sound upward clamp on positive radii to 2^-10 * row_max so rA*|W| stays outlier-free.
        const uint64_t floor_b = static_cast<uint64_t>(max_exp - 10) << 52;
        const double floor_d = __longlong_as_double(static_cast<long long>(floor_b));
        for (int k = tid; k < K; k += static_cast<int>(blockDim.x)) {
            const auto rb = static_cast<uint64_t>(__double_as_longlong(row_r[k]));
            if (rb != 0ULL && rb < floor_b) row_r[k] = floor_d;
        }
    }
}

__global__ void add_interval_ufp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const double* __restrict__ B_lo,
    const double* __restrict__ B_hi,
    double* __restrict__ Out_lo,
    double* __restrict__ Out_hi,
    int64_t count
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    if (idx >= count) return;
    Out_lo[idx] = static_cast<double>(add_rd_fast(ufp64{A_lo[idx]}, ufp64{B_lo[idx]}));
    Out_hi[idx] = static_cast<double>(add_ru_fast(ufp64{A_hi[idx]}, ufp64{B_hi[idx]}));
}

__global__ void combine_interval_ufp64_kernel(
    const double* __restrict__ P_lo,
    const double* __restrict__ P_hi,
    const double* __restrict__ R_hi,
    double* __restrict__ C_lo,
    double* __restrict__ C_hi,
    int64_t count
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    if (idx >= count) return;
    const double r_d = R_hi[idx];
    if (bits_is_zero_f64(r_d)) {
        C_lo[idx] = P_lo[idx];
        C_hi[idx] = P_hi[idx];
        return;
    }
    const ufp64 pl{P_lo[idx]};
    const ufp64 ph{P_hi[idx]};
    const ufp64 r{r_d};
    C_lo[idx] = static_cast<double>(sub_rd_fast(pl, r));
    C_hi[idx] = static_cast<double>(add_ru_fast(ph, r));
}

__global__ void linear_smallk_ufp64_kernel(
    const double* __restrict__ X_lo,
    const double* __restrict__ X_hi,
    const double* __restrict__ W,
    const double* __restrict__ bias,
    double* __restrict__ Z_lo,
    double* __restrict__ Z_hi,
    double* __restrict__ A_lo,
    double* __restrict__ A_hi,
    int M,
    int K,
    int N
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(M) * N;
    if (idx >= total) return;
    const auto i = static_cast<int>(idx / N);
    const auto j = static_cast<int>(idx % N);
    ufp64 slo = ufp64_zero();
    ufp64 shi = ufp64_zero();
    const double* xlo = X_lo + static_cast<int64_t>(i) * K;
    const double* xhi = X_hi + static_cast<int64_t>(i) * K;
    for (int k = 0; k < K; ++k) {
        const double w_d = W[static_cast<int64_t>(k) * N + j];
        if (bits_is_zero_f64(w_d)) continue;
        const double xl = xlo[k];
        const double xh = xhi[k];
        if (bits_is_zero_f64(xl) && bits_is_zero_f64(xh)) continue;
        const ufp64 w{w_d};
        if (bits_is_neg_nonzero_f64(w_d)) {
            slo = add_rd_fast(slo, fp64_emu::mul_rd(ufp64{xh}, w));
            shi = add_ru_fast(shi, fp64_emu::mul_ru(ufp64{xl}, w));
        } else {
            slo = add_rd_fast(slo, fp64_emu::mul_rd(ufp64{xl}, w));
            shi = add_ru_fast(shi, fp64_emu::mul_ru(ufp64{xh}, w));
        }
    }
    const ufp64 b{bias[j]};
    const double zlo = static_cast<double>(add_rd_fast(slo, b));
    const double zhi = static_cast<double>(add_ru_fast(shi, b));
    if (Z_lo != nullptr) {
        Z_lo[idx] = zlo;
        Z_hi[idx] = zhi;
    }
    if (A_lo != nullptr) {
        A_lo[idx] = bits_relu_f64(zlo);
        A_hi[idx] = bits_relu_f64(zhi);
    }
}

__global__ void add_bias_optional_relu_ufp64_kernel(
    double* __restrict__ Z_lo,
    double* __restrict__ Z_hi,
    const double* __restrict__ bias,
    double* __restrict__ A_lo,
    double* __restrict__ A_hi,
    int M,
    int N
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(M) * N;
    if (idx >= total) return;
    const int j = static_cast<int>(idx % N);
    const ufp64 b{bias[j]};
    const double zlo = static_cast<double>(add_rd_fast(ufp64{Z_lo[idx]}, b));
    const double zhi = static_cast<double>(add_ru_fast(ufp64{Z_hi[idx]}, b));
    Z_lo[idx] = zlo;
    Z_hi[idx] = zhi;
    if (A_lo != nullptr) {
        A_lo[idx] = bits_relu_f64(zlo);
        A_hi[idx] = bits_relu_f64(zhi);
    }
}

__global__ void mean_pool_ufp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const int* __restrict__ row_off,
    const int* __restrict__ row_cnt,
    double* __restrict__ Out_lo,
    double* __restrict__ Out_hi,
    int Q,
    int N
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(Q) * N;
    if (idx >= total) return;
    const int q = static_cast<int>(idx / N);
    const int j = static_cast<int>(idx % N);
    const int off = row_off[q];
    const int cnt = row_cnt[q];
    if (cnt == 1) {
        const auto src = static_cast<int64_t>(off) * N + j;
        Out_lo[idx] = A_lo[src];
        Out_hi[idx] = A_hi[src];
        return;
    }
    ufp64 slo = ufp64_zero();
    ufp64 shi = ufp64_zero();
    for (int r = 0; r < cnt; ++r) {
        const auto src = static_cast<int64_t>(off + r) * N + j;
        slo = add_rd_fast(slo, ufp64{A_lo[src]});
        shi = add_ru_fast(shi, ufp64{A_hi[src]});
    }
    double inv_lo = 0.0;
    double inv_hi = 0.0;
    inv_count_bounds_bits(cnt, inv_lo, inv_hi);
    const double sl_d = static_cast<double>(slo);
    const double sh_d = static_cast<double>(shi);
    const double m_lo = bits_is_neg_nonzero_f64(sl_d) ? inv_hi : inv_lo;
    const double m_hi = bits_is_neg_nonzero_f64(sh_d) ? inv_lo : inv_hi;
    Out_lo[idx] = static_cast<double>(fp64_emu::mul_rd(slo, ufp64{m_lo}));
    Out_hi[idx] = static_cast<double>(fp64_emu::mul_ru(shi, ufp64{m_hi}));
}

__global__ void concat3_kernel(
    const double* __restrict__ S_lo,
    const double* __restrict__ S_hi,
    const double* __restrict__ P_lo,
    const double* __restrict__ P_hi,
    const double* __restrict__ J_lo,
    const double* __restrict__ J_hi,
    double* __restrict__ Cat_lo,
    double* __restrict__ Cat_hi,
    int Q,
    int H
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(Q) * 3 * H;
    if (idx >= total) return;
    const int q = static_cast<int>(idx / (3 * H));
    const int col = static_cast<int>(idx % (3 * H));
    const int seg = col / H;
    const int j = col % H;
    const auto src = static_cast<int64_t>(q) * H + j;
    if (seg == 0) {
        Cat_lo[idx] = S_lo[src];
        Cat_hi[idx] = S_hi[src];
    } else if (seg == 1) {
        Cat_lo[idx] = P_lo[src];
        Cat_hi[idx] = P_hi[src];
    } else {
        Cat_lo[idx] = J_lo[src];
        Cat_hi[idx] = J_hi[src];
    }
}

__global__ void compute_relu_relax_ufp64_kernel(
    const double* __restrict__ Z_lo,
    const double* __restrict__ Z_hi,
    double* __restrict__ lam_l,
    double* __restrict__ lam_u,
    double* __restrict__ mu_u,
    int64_t count
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    if (idx >= count) return;
    const double l_d = Z_lo[idx];
    const double u_d = Z_hi[idx];
    const double zero = __longlong_as_double(0LL);
    const double one = __longlong_as_double(0x3FF0000000000000LL);
    if (!bits_is_pos_nonzero_f64(u_d)) {
        lam_l[idx] = zero;
        lam_u[idx] = zero;
        mu_u[idx] = zero;
        return;
    }
    if (!bits_is_neg_nonzero_f64(l_d)) {
        lam_l[idx] = one;
        lam_u[idx] = one;
        mu_u[idx] = zero;
        return;
    }
    // Crossing ReLU: l < 0 < u.
    const double neg_l = bits_neg_f64(l_d);
    lam_l[idx] = (f64_ord_key(u_d) > f64_ord_key(neg_l)) ? one : zero;
    const ufp64 ul{l_d};
    const ufp64 uu{u_d};
    const ufp64 den = sub_ru_fast(uu, ul);
    const double lu_raw = static_cast<double>(uu / den);
    const double lu_d = bits_min_f64(one, bits_max_f64(zero, lu_raw));
    const ufp64 lu{lu_d};
    // Sound upper intercept at both endpoints x = l and x = u:
    // mu_u >= max(0, RU(-l * lam_u), RU(u - RD(lam_u * u))).
    const double m1 = static_cast<double>(fp64_emu::mul_ru(ufp64{neg_l}, lu));
    const double m2 = static_cast<double>(sub_ru_fast(uu, fp64_emu::mul_rd(lu, uu)));
    lam_u[idx] = lu_d;
    mu_u[idx] = bits_max_f64(zero, bits_max_f64(m1, m2));
}

__global__ void init_signed_rows_kernel(
    const double* __restrict__ Mat,
    const double* __restrict__ Bias_lo,
    const double* __restrict__ Bias_hi,
    double* __restrict__ A_lo,
    double* __restrict__ A_hi,
    double* __restrict__ b_lo,
    int num_base_rows,
    int repeat_count,
    int K
) {
    // Produces M = 2 * num_base_rows * repeat_count rows.
    // Row 2*t gets +Mat[t % num_base_rows], b = +Bias_lo[t];
    // Row 2*t+1 gets -Mat[t % num_base_rows], b = -Bias_hi[t].
    const int total_pairs = num_base_rows * repeat_count;
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(2 * total_pairs) * K;
    if (idx >= total) return;
    const int row = static_cast<int>(idx / K);
    const int k = static_cast<int>(idx % K);
    const int pair = row >> 1;
    const bool neg_row = ((row & 1) != 0);
    const int base_r = pair % num_base_rows;
    const auto* mat_u = reinterpret_cast<const uint32_t*>(Mat);
    const auto* blo_u = reinterpret_cast<const uint32_t*>(Bias_lo);
    const auto* bhi_u = reinterpret_cast<const uint32_t*>(Bias_hi);
    auto* alo_u = reinterpret_cast<uint32_t*>(A_lo);
    auto* ahi_u = reinterpret_cast<uint32_t*>(A_hi);
    auto* b_u = reinterpret_cast<uint32_t*>(b_lo);
    const auto src_off = (static_cast<int64_t>(base_r) * K + k) * 2;
    const uint32_t v_lo = mat_u[src_off];
    const uint32_t v_hi = mat_u[src_off + 1] ^ (neg_row ? 0x80000000u : 0u);
    alo_u[idx * 2] = v_lo;
    alo_u[idx * 2 + 1] = v_hi;
    ahi_u[idx * 2] = v_lo;
    ahi_u[idx * 2 + 1] = v_hi;
    if (k == 0) {
        const auto b_off = static_cast<int64_t>(pair % num_base_rows) * 2;
        const uint32_t bv_lo = neg_row ? bhi_u[b_off] : blo_u[b_off];
        const uint32_t bv_hi = neg_row ? (bhi_u[b_off + 1] ^ 0x80000000u) : blo_u[b_off + 1];
        b_u[static_cast<int64_t>(row) * 2] = bv_lo;
        b_u[static_cast<int64_t>(row) * 2 + 1] = bv_hi;
    }
}

__global__ void bias_accum_ufp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const double* __restrict__ d_vec,
    double* __restrict__ b_lo,
    int M,
    int K
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    ufp64 sum = ufp64_zero();
    const double* row_lo = A_lo + static_cast<int64_t>(i) * K;
    const double* row_hi = A_hi + static_cast<int64_t>(i) * K;
    for (int k = tid; k < K; k += static_cast<int>(blockDim.x)) {
        const double dv = d_vec[k];
        if (bits_is_zero_f64(dv)) continue;
        const double a_d = bits_is_neg_nonzero_f64(dv) ? row_hi[k] : row_lo[k];
        if (bits_is_zero_f64(a_d)) continue;
        sum = add_rd_fast(sum, fp64_emu::mul_rd(ufp64{a_d}, ufp64{dv}));
    }
    __shared__ double s_sum[256];
    s_sum[tid] = static_cast<double>(sum);
    __syncthreads();
    for (int stride = 128; stride > 0; stride >>= 1) {
        if (tid < stride) {
            s_sum[tid] =
                static_cast<double>(add_rd_fast(ufp64{s_sum[tid]}, ufp64{s_sum[tid + stride]}));
        }
        __syncthreads();
    }
    if (tid == 0) {
        b_lo[i] = static_cast<double>(add_rd_fast(ufp64{b_lo[i]}, ufp64{s_sum[0]}));
    }
}

__global__ void relu_backsub_indexed_ufp64_kernel(
    double* __restrict__ A_lo,
    double* __restrict__ A_hi,
    const double* __restrict__ lam_l,
    const double* __restrict__ lam_u,
    const double* __restrict__ mu_u,
    double* __restrict__ b_lo,
    int M,
    int K,
    int rows_per_relax
) {
    // Row i uses relaxation index (i / rows_per_relax), or 0 when rows_per_relax <= 0.
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    const int r_idx = (rows_per_relax > 0) ? (i / rows_per_relax) : 0;
    const double* r_ll = lam_l + static_cast<int64_t>(r_idx) * K;
    const double* r_lu = lam_u + static_cast<int64_t>(r_idx) * K;
    const double* r_mu = mu_u + static_cast<int64_t>(r_idx) * K;
    double* row_lo = A_lo + static_cast<int64_t>(i) * K;
    double* row_hi = A_hi + static_cast<int64_t>(i) * K;

    ufp64 b_delta = ufp64_zero();
    for (int k = tid; k < K; k += static_cast<int>(blockDim.x)) {
        const double al_d = row_lo[k];
        const double ah_d = row_hi[k];
        const double ll_d = r_ll[k];
        const double lu_d = r_lu[k];
        const double mu_d = r_mu[k];

        if ((bits_is_zero_f64(al_d) && bits_is_zero_f64(ah_d)) ||
            (bits_is_zero_f64(ll_d) && bits_is_zero_f64(lu_d))) {
            row_lo[k] = __longlong_as_double(0LL);
            row_hi[k] = __longlong_as_double(0LL);
            continue;
        }
        if (bits_is_one_f64(ll_d) && bits_is_one_f64(lu_d)) continue;

        const bool al_neg = bits_is_neg_nonzero_f64(al_d);
        const bool ah_neg = bits_is_neg_nonzero_f64(ah_d);
        if (al_neg && ah_neg) {
            if (!bits_is_zero_f64(mu_d)) {
                b_delta = add_rd_fast(b_delta, fp64_emu::mul_rd(ufp64{al_d}, ufp64{mu_d}));
            }
            const ufp64 lu{lu_d};
            row_lo[k] = static_cast<double>(fp64_emu::mul_rd(ufp64{al_d}, lu));
            row_hi[k] = static_cast<double>(fp64_emu::mul_ru(ufp64{ah_d}, lu));
        } else if (!al_neg && !ah_neg) {
            if (bits_is_zero_f64(ll_d)) {
                row_lo[k] = __longlong_as_double(0LL);
                row_hi[k] = __longlong_as_double(0LL);
            } else if (!bits_is_one_f64(ll_d)) {
                const ufp64 ll{ll_d};
                row_lo[k] = static_cast<double>(fp64_emu::mul_rd(ufp64{al_d}, ll));
                row_hi[k] = static_cast<double>(fp64_emu::mul_ru(ufp64{ah_d}, ll));
            }
        } else {
            // Spanning 0: al < 0 <= ah.
            if (!bits_is_zero_f64(mu_d)) {
                b_delta = add_rd_fast(b_delta, fp64_emu::mul_rd(ufp64{al_d}, ufp64{mu_d}));
            }
            const ufp64 lu{lu_d};
            const ufp64 ll{ll_d};
            const double nl = static_cast<double>(fp64_emu::mul_rd(ufp64{al_d}, lu));
            const double nh = bits_is_zero_f64(ll_d)
                                  ? __longlong_as_double(0LL)
                                  : (bits_is_one_f64(ll_d)
                                         ? ah_d
                                         : static_cast<double>(fp64_emu::mul_ru(ufp64{ah_d}, ll)));
            row_lo[k] = nl;
            row_hi[k] = nh;
        }
    }
    __shared__ double s_sum[256];
    s_sum[tid] = static_cast<double>(b_delta);
    __syncthreads();
    for (int stride = 128; stride > 0; stride >>= 1) {
        if (tid < stride) {
            s_sum[tid] =
                static_cast<double>(add_rd_fast(ufp64{s_sum[tid]}, ufp64{s_sum[tid + stride]}));
        }
        __syncthreads();
    }
    if (tid == 0) {
        b_lo[i] = static_cast<double>(add_rd_fast(ufp64{b_lo[i]}, ufp64{s_sum[0]}));
    }
}

__global__ void concretize_interval_vec_ufp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    int ldA,
    int col_off,
    const double* __restrict__ V_lo,
    const double* __restrict__ V_hi,
    double* __restrict__ b_lo,
    int M,
    int K,
    int rows_per_vec
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    const int v_idx = (rows_per_vec > 0) ? (i / rows_per_vec) : 0;
    const double* row_lo = A_lo + static_cast<int64_t>(i) * ldA + col_off;
    const double* row_hi = A_hi + static_cast<int64_t>(i) * ldA + col_off;
    const double* vl = V_lo + static_cast<int64_t>(v_idx) * K;
    const double* vh = V_hi + static_cast<int64_t>(v_idx) * K;

    ufp64 sum = ufp64_zero();
    for (int k = tid; k < K; k += static_cast<int>(blockDim.x)) {
        const double al_d = row_lo[k];
        const double ah_d = row_hi[k];
        if (bits_is_zero_f64(al_d) && bits_is_zero_f64(ah_d)) continue;
        const double mn = interval_mul_min_ufp64(al_d, ah_d, vl[k], vh[k]);
        sum = add_rd_fast(sum, ufp64{mn});
    }
    __shared__ double s_sum[256];
    s_sum[tid] = static_cast<double>(sum);
    __syncthreads();
    for (int stride = 128; stride > 0; stride >>= 1) {
        if (tid < stride) {
            s_sum[tid] =
                static_cast<double>(add_rd_fast(ufp64{s_sum[tid]}, ufp64{s_sum[tid + stride]}));
        }
        __syncthreads();
    }
    if (tid == 0) {
        b_lo[i] = static_cast<double>(add_rd_fast(ufp64{b_lo[i]}, ufp64{s_sum[0]}));
    }
}

__global__ void gather_scale_pred_rows_ufp64_kernel(
    const double* __restrict__ A_cat_lo,
    const double* __restrict__ A_cat_hi,
    const int* __restrict__ act_to_q,
    const int* __restrict__ q_p_cnt,
    double* __restrict__ A_p_lo,
    double* __restrict__ A_p_hi,
    double* __restrict__ b_pb,
    int M_p,
    int H
) {
    // Produces 2 * M_p rows from A_cat columns [H .. 2*H) scaled soundly by 1 / q_p_cnt[q].
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(2 * M_p) * H;
    if (idx >= total) return;
    const int out_row = static_cast<int>(idx / H);
    const int k = static_cast<int>(idx % H);
    const int r = out_row >> 1;
    const int parity = out_row & 1;
    const int q = act_to_q[r];
    const int cnt = q_p_cnt[q];
    const int src_row = 2 * q + parity;
    const auto src_idx = static_cast<int64_t>(src_row) * (3 * H) + H + k;
    const double al = A_cat_lo[src_idx];
    const double ah = A_cat_hi[src_idx];
    if (cnt == 1) {
        A_p_lo[idx] = al;
        A_p_hi[idx] = ah;
    } else {
        double inv_lo = 0.0;
        double inv_hi = 0.0;
        inv_count_bounds_bits(cnt, inv_lo, inv_hi);
        const double m_lo = bits_is_neg_nonzero_f64(al) ? inv_hi : inv_lo;
        const double m_hi = bits_is_neg_nonzero_f64(ah) ? inv_lo : inv_hi;
        A_p_lo[idx] = static_cast<double>(fp64_emu::mul_rd(ufp64{al}, ufp64{m_lo}));
        A_p_hi[idx] = static_cast<double>(fp64_emu::mul_ru(ufp64{ah}, ufp64{m_hi}));
    }
    if (k == 0) b_pb[out_row] = __longlong_as_double(0LL);
}

// Fused W_p1^T (H x D_in) + input box [x_lo, x_hi] concretization into b_lo (1 block per row).
// W_in is stored [D_in x H] row-major (contiguous in k for coalesced reads!).
__global__ void concretize_smallk_w_box_ufp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const double* __restrict__ W_in,
    const double* __restrict__ X_lo,
    const double* __restrict__ X_hi,
    double* __restrict__ b_lo,
    int M,
    int H,
    int D_in,
    int rows_per_box
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    const int box_idx = (rows_per_box > 0) ? (i / rows_per_box) : 0;
    const double* row_lo = A_lo + static_cast<int64_t>(i) * H;
    const double* row_hi = A_hi + static_cast<int64_t>(i) * H;
    const double* xlo = X_lo + static_cast<int64_t>(box_idx) * D_in;
    const double* xhi = X_hi + static_cast<int64_t>(box_idx) * D_in;

    __shared__ double s_lo[256];
    __shared__ double s_hi[256];
    ufp64 acc_b = (tid == 0) ? ufp64{b_lo[i]} : ufp64_zero();

    for (int j = 0; j < D_in; ++j) {
        const double xl = xlo[j];
        const double xh = xhi[j];
        if (bits_is_zero_f64(xl) && bits_is_zero_f64(xh)) continue;

        const double* w_row = W_in + static_cast<int64_t>(j) * H;
        ufp64 slo = ufp64_zero();
        ufp64 shi = ufp64_zero();
        for (int k = tid; k < H; k += static_cast<int>(blockDim.x)) {
            const double al = row_lo[k];
            const double ah = row_hi[k];
            if (bits_is_zero_f64(al) && bits_is_zero_f64(ah)) continue;
            const double w_d = w_row[k];
            if (bits_is_zero_f64(w_d)) continue;
            const ufp64 w{w_d};
            if (bits_is_neg_nonzero_f64(w_d)) {
                slo = add_rd_fast(slo, fp64_emu::mul_rd(ufp64{ah}, w));
                shi = add_ru_fast(shi, fp64_emu::mul_ru(ufp64{al}, w));
            } else {
                slo = add_rd_fast(slo, fp64_emu::mul_rd(ufp64{al}, w));
                shi = add_ru_fast(shi, fp64_emu::mul_ru(ufp64{ah}, w));
            }
        }
        s_lo[tid] = static_cast<double>(slo);
        s_hi[tid] = static_cast<double>(shi);
        __syncthreads();
        for (int stride = 128; stride > 0; stride >>= 1) {
            if (tid < stride) {
                s_lo[tid] =
                    static_cast<double>(add_rd_fast(ufp64{s_lo[tid]}, ufp64{s_lo[tid + stride]}));
                s_hi[tid] =
                    static_cast<double>(add_ru_fast(ufp64{s_hi[tid]}, ufp64{s_hi[tid + stride]}));
            }
            __syncthreads();
        }
        if (tid == 0) {
            const double mn = interval_mul_min_ufp64(s_lo[0], s_hi[0], xl, xh);
            acc_b = add_rd_fast(acc_b, ufp64{mn});
        }
        __syncthreads();
    }
    if (tid == 0) b_lo[i] = static_cast<double>(acc_b);
}

__global__ void reduce_pred_b_to_queries_ufp64_kernel(
    const double* __restrict__ b_pb,
    const int* __restrict__ q_p_off,
    const int* __restrict__ q_p_cnt,
    double* __restrict__ b_lo,
    int Q
) {
    const int row =
        static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + static_cast<int>(threadIdx.x);
    if (row >= 2 * Q) return;
    const int q = row >> 1;
    const int parity = row & 1;
    const int off = q_p_off[q];
    const int cnt = q_p_cnt[q];
    ufp64 acc{b_lo[row]};
    for (int r = 0; r < cnt; ++r) {
        acc = add_rd_fast(acc, ufp64{b_pb[2 * (off + r) + parity]});
    }
    b_lo[row] = static_cast<double>(acc);
}

__global__ void extract_signed_bounds_kernel(
    const double* __restrict__ b_lo,
    double* __restrict__ out_lo,
    double* __restrict__ out_hi,
    int N
) {
    const int k =
        static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + static_cast<int>(threadIdx.x);
    if (k >= N) return;
    out_lo[k] = b_lo[2 * k];
    out_hi[k] = bits_neg_f64(b_lo[2 * k + 1]);
}

// ============================================================================
// Native FP64 kernels (GPUPoly_Scalar_FP64, Rump_cuBLAS_FP64, cuBLAS_FP64_Unsound)
// ============================================================================

__global__ void gpupoly_interval_gemm_fp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const double* __restrict__ W,
    double* __restrict__ C_lo,
    double* __restrict__ C_hi,
    int M,
    int N,
    int K
) {
    constexpr int kBm = 64;
    constexpr int kBn = 64;
    constexpr int kBk = 8;
    constexpr int kTm = 4;
    constexpr int kTn = 4;

    __shared__ double sAl[kBk][kBm + 1];
    __shared__ double sAu[kBk][kBm + 1];
    __shared__ double sW[kBk][kBn + 1];

    const int tx = static_cast<int>(threadIdx.x);
    const int ty = static_cast<int>(threadIdx.y);
    const int tid = ty * 16 + tx;
    const int row_base = static_cast<int>(blockIdx.y) * kBm;
    const int col_base = static_cast<int>(blockIdx.x) * kBn;

    double lo[kTm][kTn];
    double hi[kTm][kTn];
    for (int i = 0; i < kTm; ++i) {
        for (int j = 0; j < kTn; ++j) {
            lo[i][j] = 0.0;
            hi[i][j] = 0.0;
        }
    }

    for (int k0 = 0; k0 < K; k0 += kBk) {
        for (int step = tid; step < kBm * kBk; step += 256) {
            const int r = step / kBk;
            const int c = step % kBk;
            const int gr = row_base + r;
            const int gc = k0 + c;
            if (gr < M && gc < K) {
                sAl[c][r] = A_lo[static_cast<int64_t>(gr) * K + gc];
                sAu[c][r] = A_hi[static_cast<int64_t>(gr) * K + gc];
            } else {
                sAl[c][r] = 0.0;
                sAu[c][r] = 0.0;
            }
        }
        for (int step = tid; step < kBk * kBn; step += 256) {
            const int r = step / kBn;
            const int c = step % kBn;
            const int gr = k0 + r;
            const int gc = col_base + c;
            sW[r][c] = (gr < K && gc < N) ? W[static_cast<int64_t>(gr) * N + gc] : 0.0;
        }
        __syncthreads();

#pragma unroll
        for (int kk = 0; kk < kBk; ++kk) {
            double al_r[kTm];
            double au_r[kTm];
#pragma unroll
            for (int i = 0; i < kTm; ++i) {
                al_r[i] = sAl[kk][ty * kTm + i];
                au_r[i] = sAu[kk][ty * kTm + i];
            }
#pragma unroll
            for (int j = 0; j < kTn; ++j) {
                const double wv = sW[kk][tx * kTn + j];
                if (wv >= 0.0) {
#pragma unroll
                    for (int i = 0; i < kTm; ++i) {
                        lo[i][j] = __fma_rd(al_r[i], wv, lo[i][j]);
                        hi[i][j] = __fma_ru(au_r[i], wv, hi[i][j]);
                    }
                } else {
#pragma unroll
                    for (int i = 0; i < kTm; ++i) {
                        lo[i][j] = __fma_rd(au_r[i], wv, lo[i][j]);
                        hi[i][j] = __fma_ru(al_r[i], wv, hi[i][j]);
                    }
                }
            }
        }
        __syncthreads();
    }

    for (int i = 0; i < kTm; ++i) {
        const int gr = row_base + ty * kTm + i;
        if (gr >= M) continue;
        for (int j = 0; j < kTn; ++j) {
            const int gc = col_base + tx * kTn + j;
            if (gc < N) {
                C_lo[static_cast<int64_t>(gr) * N + gc] = lo[i][j];
                C_hi[static_cast<int64_t>(gr) * N + gc] = hi[i][j];
            }
        }
    }
}

template <bool SoundDir>
__global__ void split_midpoint_radius_fp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    double* __restrict__ mA,
    double* __restrict__ abs_mA,
    double* __restrict__ rA,
    int64_t count
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    if (idx >= count) return;
    const double lo = A_lo[idx];
    const double hi = A_hi[idx];
    const double mid = __dmul_rn(__dadd_rn(lo, hi), 0.5);
    double rad = 0.0;
    if constexpr (SoundDir) {
        const double r1 = __dsub_ru(mid, lo);
        const double r2 = __dsub_ru(hi, mid);
        rad = (r1 > r2) ? r1 : r2;
    } else {
        rad = __dmul_rn(__dsub_rn(hi, lo), 0.5);
    }
    mA[idx] = mid;
    if (abs_mA != nullptr) abs_mA[idx] = fabs(mid);
    if (rA != nullptr) rA[idx] = rad;
}

__global__ void combine_rump_fp64_kernel(
    const double* __restrict__ P,
    const double* __restrict__ M_abs,
    const double* __restrict__ R_abs,
    double* __restrict__ C_lo,
    double* __restrict__ C_hi,
    int64_t count,
    double gamma_k1,
    double one_plus_gamma,
    double eta_k
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    if (idx >= count) return;
    const double p = P[idx];
    const double r_term = (R_abs != nullptr) ? __dmul_ru(one_plus_gamma, R_abs[idx]) : 0.0;
    const double err = __dadd_ru(__dadd_ru(__dmul_ru(gamma_k1, M_abs[idx]), r_term), eta_k);
    C_lo[idx] = __dsub_rd(p, err);
    C_hi[idx] = __dadd_ru(p, err);
}

template <bool SoundDir>
__global__ void add_interval_fp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const double* __restrict__ B_lo,
    const double* __restrict__ B_hi,
    double* __restrict__ Out_lo,
    double* __restrict__ Out_hi,
    int64_t count
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    if (idx >= count) return;
    Out_lo[idx] = SoundDir ? __dadd_rd(A_lo[idx], B_lo[idx]) : __dadd_rn(A_lo[idx], B_lo[idx]);
    Out_hi[idx] = SoundDir ? __dadd_ru(A_hi[idx], B_hi[idx]) : __dadd_rn(A_hi[idx], B_hi[idx]);
}

__global__ void combine_unsound_fp64_kernel(
    const double* __restrict__ P,
    const double* __restrict__ R_abs,
    double* __restrict__ C_lo,
    double* __restrict__ C_hi,
    int64_t count
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    if (idx >= count) return;
    const double p = P[idx];
    const double r = R_abs[idx];
    C_lo[idx] = __dsub_rn(p, r);
    C_hi[idx] = __dadd_rn(p, r);
}

template <bool SoundDir>
__global__ void linear_smallk_fp64_kernel(
    const double* __restrict__ X_lo,
    const double* __restrict__ X_hi,
    const double* __restrict__ W,
    const double* __restrict__ bias,
    double* __restrict__ Z_lo,
    double* __restrict__ Z_hi,
    double* __restrict__ A_lo,
    double* __restrict__ A_hi,
    int M,
    int K,
    int N
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(M) * N;
    if (idx >= total) return;
    const auto i = static_cast<int>(idx / N);
    const auto j = static_cast<int>(idx % N);
    double slo = 0.0;
    double shi = 0.0;
    const double* xlo = X_lo + static_cast<int64_t>(i) * K;
    const double* xhi = X_hi + static_cast<int64_t>(i) * K;
    for (int k = 0; k < K; ++k) {
        const double w = W[static_cast<int64_t>(k) * N + j];
        const double xl = xlo[k];
        const double xh = xhi[k];
        if (w >= 0.0) {
            slo = SoundDir ? __fma_rd(xl, w, slo) : __fma_rn(xl, w, slo);
            shi = SoundDir ? __fma_ru(xh, w, shi) : __fma_rn(xh, w, shi);
        } else {
            slo = SoundDir ? __fma_rd(xh, w, slo) : __fma_rn(xh, w, slo);
            shi = SoundDir ? __fma_ru(xl, w, shi) : __fma_rn(xl, w, shi);
        }
    }
    const double b = bias[j];
    const double zlo = SoundDir ? __dadd_rd(slo, b) : __dadd_rn(slo, b);
    const double zhi = SoundDir ? __dadd_ru(shi, b) : __dadd_rn(shi, b);
    if (Z_lo != nullptr) {
        Z_lo[idx] = zlo;
        Z_hi[idx] = zhi;
    }
    if (A_lo != nullptr) {
        A_lo[idx] = (zlo > 0.0) ? zlo : 0.0;
        A_hi[idx] = (zhi > 0.0) ? zhi : 0.0;
    }
}

template <bool SoundDir>
__global__ void add_bias_optional_relu_fp64_kernel(
    double* __restrict__ Z_lo,
    double* __restrict__ Z_hi,
    const double* __restrict__ bias,
    double* __restrict__ A_lo,
    double* __restrict__ A_hi,
    int M,
    int N
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(M) * N;
    if (idx >= total) return;
    const int j = static_cast<int>(idx % N);
    const double b = bias[j];
    const double zlo = SoundDir ? __dadd_rd(Z_lo[idx], b) : __dadd_rn(Z_lo[idx], b);
    const double zhi = SoundDir ? __dadd_ru(Z_hi[idx], b) : __dadd_rn(Z_hi[idx], b);
    Z_lo[idx] = zlo;
    Z_hi[idx] = zhi;
    if (A_lo != nullptr) {
        A_lo[idx] = (zlo > 0.0) ? zlo : 0.0;
        A_hi[idx] = (zhi > 0.0) ? zhi : 0.0;
    }
}

template <bool SoundDir>
__global__ void mean_pool_fp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const int* __restrict__ row_off,
    const int* __restrict__ row_cnt,
    double* __restrict__ Out_lo,
    double* __restrict__ Out_hi,
    int Q,
    int N
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(Q) * N;
    if (idx >= total) return;
    const int q = static_cast<int>(idx / N);
    const int j = static_cast<int>(idx % N);
    const int off = row_off[q];
    const int cnt = row_cnt[q];
    if (cnt == 1) {
        const auto src = static_cast<int64_t>(off) * N + j;
        Out_lo[idx] = A_lo[src];
        Out_hi[idx] = A_hi[src];
        return;
    }
    double slo = 0.0;
    double shi = 0.0;
    for (int r = 0; r < cnt; ++r) {
        const auto src = static_cast<int64_t>(off + r) * N + j;
        slo = SoundDir ? __dadd_rd(slo, A_lo[src]) : __dadd_rn(slo, A_lo[src]);
        shi = SoundDir ? __dadd_ru(shi, A_hi[src]) : __dadd_rn(shi, A_hi[src]);
    }
    const auto dcnt = static_cast<double>(cnt);
    Out_lo[idx] = SoundDir ? __ddiv_rd(slo, dcnt) : __ddiv_rn(slo, dcnt);
    Out_hi[idx] = SoundDir ? __ddiv_ru(shi, dcnt) : __ddiv_rn(shi, dcnt);
}

template <bool SoundDir>
__global__ void compute_relu_relax_fp64_kernel(
    const double* __restrict__ Z_lo,
    const double* __restrict__ Z_hi,
    double* __restrict__ lam_l,
    double* __restrict__ lam_u,
    double* __restrict__ mu_u,
    int64_t count
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    if (idx >= count) return;
    const double l = Z_lo[idx];
    const double u = Z_hi[idx];
    if (u <= 0.0) {
        lam_l[idx] = 0.0;
        lam_u[idx] = 0.0;
        mu_u[idx] = 0.0;
        return;
    }
    if (l >= 0.0) {
        lam_l[idx] = 1.0;
        lam_u[idx] = 1.0;
        mu_u[idx] = 0.0;
        return;
    }
    lam_l[idx] = (u > -l) ? 1.0 : 0.0;
    const double den = SoundDir ? __dsub_ru(u, l) : __dsub_rn(u, l);
    double lu = __ddiv_rn(u, den);
    if (lu < 0.0) lu = 0.0;
    if (lu > 1.0) lu = 1.0;
    lam_u[idx] = lu;
    if constexpr (SoundDir) {
        const double m1 = __dmul_ru(-l, lu);
        const double m2 = __dsub_ru(u, __dmul_rd(lu, u));
        double mu = (m1 > m2) ? m1 : m2;
        if (mu < 0.0) mu = 0.0;
        mu_u[idx] = mu;
    } else {
        mu_u[idx] = __dmul_rn(-l, lu);
    }
}

template <bool SoundDir>
__global__ void bias_accum_fp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const double* __restrict__ d_vec,
    double* __restrict__ b_lo,
    int M,
    int K
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    double sum = 0.0;
    const double* row_lo = A_lo + static_cast<int64_t>(i) * K;
    const double* row_hi = A_hi + static_cast<int64_t>(i) * K;
    for (int k = tid; k < K; k += static_cast<int>(blockDim.x)) {
        const double dv = d_vec[k];
        const double a_sel = (dv >= 0.0) ? row_lo[k] : row_hi[k];
        sum = SoundDir ? __fma_rd(a_sel, dv, sum) : __fma_rn(a_sel, dv, sum);
    }
    __shared__ double s_sum[256];
    s_sum[tid] = sum;
    __syncthreads();
    for (int stride = 128; stride > 0; stride >>= 1) {
        if (tid < stride) {
            s_sum[tid] = SoundDir ? __dadd_rd(s_sum[tid], s_sum[tid + stride])
                                  : __dadd_rn(s_sum[tid], s_sum[tid + stride]);
        }
        __syncthreads();
    }
    if (tid == 0) {
        b_lo[i] = SoundDir ? __dadd_rd(b_lo[i], s_sum[0]) : __dadd_rn(b_lo[i], s_sum[0]);
    }
}

template <bool SoundDir>
__global__ void relu_backsub_indexed_fp64_kernel(
    double* __restrict__ A_lo,
    double* __restrict__ A_hi,
    const double* __restrict__ lam_l,
    const double* __restrict__ lam_u,
    const double* __restrict__ mu_u,
    double* __restrict__ b_lo,
    int M,
    int K,
    int rows_per_relax
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    const int r_idx = (rows_per_relax > 0) ? (i / rows_per_relax) : 0;
    const double* r_ll = lam_l + static_cast<int64_t>(r_idx) * K;
    const double* r_lu = lam_u + static_cast<int64_t>(r_idx) * K;
    const double* r_mu = mu_u + static_cast<int64_t>(r_idx) * K;
    double* row_lo = A_lo + static_cast<int64_t>(i) * K;
    double* row_hi = A_hi + static_cast<int64_t>(i) * K;

    double b_delta = 0.0;
    for (int k = tid; k < K; k += static_cast<int>(blockDim.x)) {
        const double al = row_lo[k];
        const double ah = row_hi[k];
        const double ll = r_ll[k];
        const double lu = r_lu[k];
        const double mu = r_mu[k];
        if (ah < 0.0) {
            b_delta = SoundDir ? __fma_rd(al, mu, b_delta) : __fma_rn(al, mu, b_delta);
            row_lo[k] = SoundDir ? __dmul_rd(al, lu) : __dmul_rn(al, lu);
            row_hi[k] = SoundDir ? __dmul_ru(ah, lu) : __dmul_rn(ah, lu);
        } else if (al >= 0.0) {
            row_lo[k] = SoundDir ? __dmul_rd(al, ll) : __dmul_rn(al, ll);
            row_hi[k] = SoundDir ? __dmul_ru(ah, ll) : __dmul_rn(ah, ll);
        } else {
            b_delta = SoundDir ? __fma_rd(al, mu, b_delta) : __fma_rn(al, mu, b_delta);
            row_lo[k] = SoundDir ? __dmul_rd(al, lu) : __dmul_rn(al, lu);
            row_hi[k] = SoundDir ? __dmul_ru(ah, ll) : __dmul_rn(ah, ll);
        }
    }
    __shared__ double s_sum[256];
    s_sum[tid] = b_delta;
    __syncthreads();
    for (int stride = 128; stride > 0; stride >>= 1) {
        if (tid < stride) {
            s_sum[tid] = SoundDir ? __dadd_rd(s_sum[tid], s_sum[tid + stride])
                                  : __dadd_rn(s_sum[tid], s_sum[tid + stride]);
        }
        __syncthreads();
    }
    if (tid == 0) {
        b_lo[i] = SoundDir ? __dadd_rd(b_lo[i], s_sum[0]) : __dadd_rn(b_lo[i], s_sum[0]);
    }
}

template <bool SoundDir>
__device__ __forceinline__ double
interval_mul_min_fp64(double a_lo, double a_hi, double b_lo, double b_hi) noexcept {
    if constexpr (SoundDir) {
        const double p0 = __dmul_rd(a_lo, b_lo);
        const double p1 = __dmul_rd(a_lo, b_hi);
        const double p2 = __dmul_rd(a_hi, b_lo);
        const double p3 = __dmul_rd(a_hi, b_hi);
        return fmin(fmin(p0, p1), fmin(p2, p3));
    } else {
        const double p0 = __dmul_rn(a_lo, b_lo);
        const double p1 = __dmul_rn(a_lo, b_hi);
        const double p2 = __dmul_rn(a_hi, b_lo);
        const double p3 = __dmul_rn(a_hi, b_hi);
        return fmin(fmin(p0, p1), fmin(p2, p3));
    }
}

template <bool SoundDir>
__global__ void concretize_interval_vec_fp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    int ldA,
    int col_off,
    const double* __restrict__ V_lo,
    const double* __restrict__ V_hi,
    double* __restrict__ b_lo,
    int M,
    int K,
    int rows_per_vec
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    const int v_idx = (rows_per_vec > 0) ? (i / rows_per_vec) : 0;
    const double* row_lo = A_lo + static_cast<int64_t>(i) * ldA + col_off;
    const double* row_hi = A_hi + static_cast<int64_t>(i) * ldA + col_off;
    const double* vl = V_lo + static_cast<int64_t>(v_idx) * K;
    const double* vh = V_hi + static_cast<int64_t>(v_idx) * K;

    double sum = 0.0;
    for (int k = tid; k < K; k += static_cast<int>(blockDim.x)) {
        const double mn = interval_mul_min_fp64<SoundDir>(row_lo[k], row_hi[k], vl[k], vh[k]);
        sum = SoundDir ? __dadd_rd(sum, mn) : __dadd_rn(sum, mn);
    }
    __shared__ double s_sum[256];
    s_sum[tid] = sum;
    __syncthreads();
    for (int stride = 128; stride > 0; stride >>= 1) {
        if (tid < stride) {
            s_sum[tid] = SoundDir ? __dadd_rd(s_sum[tid], s_sum[tid + stride])
                                  : __dadd_rn(s_sum[tid], s_sum[tid + stride]);
        }
        __syncthreads();
    }
    if (tid == 0) {
        b_lo[i] = SoundDir ? __dadd_rd(b_lo[i], s_sum[0]) : __dadd_rn(b_lo[i], s_sum[0]);
    }
}

template <bool SoundDir>
__global__ void gather_scale_pred_rows_fp64_kernel(
    const double* __restrict__ A_cat_lo,
    const double* __restrict__ A_cat_hi,
    const int* __restrict__ act_to_q,
    const int* __restrict__ q_p_cnt,
    double* __restrict__ A_p_lo,
    double* __restrict__ A_p_hi,
    double* __restrict__ b_pb,
    int M_p,
    int H
) {
    const auto idx = static_cast<int64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    const auto total = static_cast<int64_t>(2 * M_p) * H;
    if (idx >= total) return;
    const int out_row = static_cast<int>(idx / H);
    const int k = static_cast<int>(idx % H);
    const int r = out_row >> 1;
    const int parity = out_row & 1;
    const int q = act_to_q[r];
    const int cnt = q_p_cnt[q];
    const int src_row = 2 * q + parity;
    const auto src_idx = static_cast<int64_t>(src_row) * (3 * H) + H + k;
    const double al = A_cat_lo[src_idx];
    const double ah = A_cat_hi[src_idx];
    if (cnt == 1) {
        A_p_lo[idx] = al;
        A_p_hi[idx] = ah;
    } else {
        const auto dcnt = static_cast<double>(cnt);
        A_p_lo[idx] = SoundDir ? __ddiv_rd(al, dcnt) : __ddiv_rn(al, dcnt);
        A_p_hi[idx] = SoundDir ? __ddiv_ru(ah, dcnt) : __ddiv_rn(ah, dcnt);
    }
    if (k == 0) b_pb[out_row] = 0.0;
}

template <bool SoundDir>
__global__ void concretize_smallk_w_box_fp64_kernel(
    const double* __restrict__ A_lo,
    const double* __restrict__ A_hi,
    const double* __restrict__ W_in,
    const double* __restrict__ X_lo,
    const double* __restrict__ X_hi,
    double* __restrict__ b_lo,
    int M,
    int H,
    int D_in,
    int rows_per_box
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int tid = static_cast<int>(threadIdx.x);
    const int box_idx = (rows_per_box > 0) ? (i / rows_per_box) : 0;
    const double* row_lo = A_lo + static_cast<int64_t>(i) * H;
    const double* row_hi = A_hi + static_cast<int64_t>(i) * H;
    const double* xlo = X_lo + static_cast<int64_t>(box_idx) * D_in;
    const double* xhi = X_hi + static_cast<int64_t>(box_idx) * D_in;

    __shared__ double s_lo[256];
    __shared__ double s_hi[256];
    double acc_b = (tid == 0) ? b_lo[i] : 0.0;

    for (int j = 0; j < D_in; ++j) {
        const double xl = xlo[j];
        const double xh = xhi[j];
        if (xl == 0.0 && xh == 0.0) continue;
        const double* w_row = W_in + static_cast<int64_t>(j) * H;
        double slo = 0.0;
        double shi = 0.0;
        for (int k = tid; k < H; k += static_cast<int>(blockDim.x)) {
            const double w = w_row[k];
            const double al = row_lo[k];
            const double ah = row_hi[k];
            if (w >= 0.0) {
                slo = SoundDir ? __fma_rd(al, w, slo) : __fma_rn(al, w, slo);
                shi = SoundDir ? __fma_ru(ah, w, shi) : __fma_rn(ah, w, shi);
            } else {
                slo = SoundDir ? __fma_rd(ah, w, slo) : __fma_rn(ah, w, slo);
                shi = SoundDir ? __fma_ru(al, w, shi) : __fma_rn(al, w, shi);
            }
        }
        s_lo[tid] = slo;
        s_hi[tid] = shi;
        __syncthreads();
        for (int stride = 128; stride > 0; stride >>= 1) {
            if (tid < stride) {
                s_lo[tid] = SoundDir ? __dadd_rd(s_lo[tid], s_lo[tid + stride])
                                     : __dadd_rn(s_lo[tid], s_lo[tid + stride]);
                s_hi[tid] = SoundDir ? __dadd_ru(s_hi[tid], s_hi[tid + stride])
                                     : __dadd_rn(s_hi[tid], s_hi[tid + stride]);
            }
            __syncthreads();
        }
        if (tid == 0) {
            const double mn = interval_mul_min_fp64<SoundDir>(s_lo[0], s_hi[0], xl, xh);
            acc_b = SoundDir ? __dadd_rd(acc_b, mn) : __dadd_rn(acc_b, mn);
        }
        __syncthreads();
    }
    if (tid == 0) b_lo[i] = acc_b;
}

template <bool SoundDir>
__global__ void reduce_pred_b_to_queries_fp64_kernel(
    const double* __restrict__ b_pb,
    const int* __restrict__ q_p_off,
    const int* __restrict__ q_p_cnt,
    double* __restrict__ b_lo,
    int Q
) {
    const int row =
        static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + static_cast<int>(threadIdx.x);
    if (row >= 2 * Q) return;
    const int q = row >> 1;
    const int parity = row & 1;
    const int off = q_p_off[q];
    const int cnt = q_p_cnt[q];
    double acc = b_lo[row];
    for (int r = 0; r < cnt; ++r) {
        const double v = b_pb[2 * (off + r) + parity];
        acc = SoundDir ? __dadd_rd(acc, v) : __dadd_rn(acc, v);
    }
    b_lo[row] = acc;
}

// ============================================================================
// Shared Interval GEMM Dispatcher (all 4 methods)
// ============================================================================

struct IntervalGemmScratch {
    fp64_emu::dgemm_tc::workspace tc_ws;
    cuda::device_buffer<double> mA;
    cuda::device_buffer<double> abs_mA;
    cuda::device_buffer<double> rA;
    cuda::device_buffer<double> P_lo;
    cuda::device_buffer<double> P_hi;
    cuda::device_buffer<double> M_abs;
    cuda::device_buffer<double> R_hi;

    IntervalGemmScratch(
        cuda::device_ref dev,
        cuda::stream_ref stream,
        int max_m,
        int max_n,
        int max_k,
        std::size_t max_mk,
        std::size_t max_mn
    )
        : tc_ws(dev, stream),
          mA(cuda::make_buffer<double>(
              stream,
              cuda::device_default_memory_pool(dev),
              max_mk,
              cuda::no_init
          )),
          abs_mA(
              cuda::make_buffer<double>(
                  stream,
                  cuda::device_default_memory_pool(dev),
                  max_mk,
                  cuda::no_init
              )
          ),
          rA(cuda::make_buffer<double>(
              stream,
              cuda::device_default_memory_pool(dev),
              max_mk,
              cuda::no_init
          )),
          P_lo(
              cuda::make_buffer<double>(
                  stream,
                  cuda::device_default_memory_pool(dev),
                  max_mn,
                  cuda::no_init
              )
          ),
          P_hi(
              cuda::make_buffer<double>(
                  stream,
                  cuda::device_default_memory_pool(dev),
                  max_mn,
                  cuda::no_init
              )
          ),
          M_abs(
              cuda::make_buffer<double>(
                  stream,
                  cuda::device_default_memory_pool(dev),
                  max_mn,
                  cuda::no_init
              )
          ),
          R_hi(
              cuda::make_buffer<double>(
                  stream,
                  cuda::device_default_memory_pool(dev),
                  max_mn,
                  cuda::no_init
              )
          ) {
        tc_ws.ensure(stream, max_m, max_n, max_k);
        tc_ws.ensure_exact(stream, max_m, max_n);
    }
};

void run_cublas_rm(
    cublasHandle_t handle,
    int M,
    int N,
    int K,
    const double* A,
    const double* B,
    double* C
) {
    const double alpha = 1.0;
    const double beta = 0.0;
    check_cublas(
        cublasDgemm(handle, CUBLAS_OP_N, CUBLAS_OP_N, N, M, K, &alpha, B, N, A, K, &beta, C, N),
        "cublasDgemm"
    );
}

void run_interval_gemm(
    const std::string& method,
    cublasHandle_t handle,
    cuda::stream_ref stream,
    IntervalGemmScratch& sc,
    int M,
    int N,
    int K,
    const double* d_Al,
    const double* d_Au,
    const double* d_W,
    const double* d_absW,
    double* d_Cl,
    double* d_Cu,
    bool exact_input
) {
    const auto mk = static_cast<int64_t>(M) * K;
    const auto mn = static_cast<int64_t>(M) * N;

    if (method == "Exact_TC_uFP64_Intv") {
        if (exact_input) {
            fp64_emu::dgemm_tc::gemm_exact_tc_interval<false>(
                handle, sc.tc_ws, stream, d_Al, d_W, d_Cl, d_Cu, M, N, K
            );
        } else {
            cuda::launch(
                stream,
                cuda::make_config(cuda::grid_dims(M), cuda::block_dims<256>()),
                split_midpoint_radius_ufp64_kernel,
                d_Al,
                d_Au,
                sc.mA.data(),
                sc.rA.data(),
                M,
                K
            );
            fp64_emu::dgemm_tc::gemm_exact_tc_interval<false>(
                handle, sc.tc_ws, stream, sc.mA.data(), d_W, sc.P_lo.data(), sc.P_hi.data(), M, N, K
            );
            fp64_emu::dgemm_tc::gemm_sound_tc_interval<false>(
                handle, sc.tc_ws, stream, sc.rA.data(), d_absW, nullptr, sc.R_hi.data(), M, N, K
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(mn),
                combine_interval_ufp64_kernel,
                sc.P_lo.data(),
                sc.P_hi.data(),
                sc.R_hi.data(),
                d_Cl,
                d_Cu,
                mn
            );
        }
    } else if (method == "GPUPoly_Scalar_FP64") {
        const auto cfg_tile = cuda::make_config(
            cuda::grid_dims(
                dim3{static_cast<unsigned>((N + 63) / 64), static_cast<unsigned>((M + 63) / 64)}
            ),
            cuda::block_dims<16, 16>()
        );
        cuda::launch(
            stream,
            cfg_tile,
            gpupoly_interval_gemm_fp64_kernel,
            d_Al,
            d_Au,
            d_W,
            d_Cl,
            d_Cu,
            M,
            N,
            K
        );
    } else if (method == "Rump_cuBLAS_FP64") {
        const double u_eps = std::ldexp(1.0, -53);
        const double gamma_k1 = std::nextafter(
            (static_cast<double>(K + 1) * u_eps) / (1.0 - static_cast<double>(K + 1) * u_eps),
            std::numeric_limits<double>::infinity()
        );
        const double one_plus_gamma =
            std::nextafter(1.0 + gamma_k1, std::numeric_limits<double>::infinity());
        const double eta_k = static_cast<double>(K + 1) * std::numeric_limits<double>::min();

        cuda::launch(
            stream,
            cuda::distribute<256>(mk),
            split_midpoint_radius_fp64_kernel<true>,
            d_Al,
            d_Au,
            sc.mA.data(),
            sc.abs_mA.data(),
            exact_input ? nullptr : sc.rA.data(),
            mk
        );
        run_cublas_rm(handle, M, N, K, sc.mA.data(), d_W, sc.P_lo.data());
        run_cublas_rm(handle, M, N, K, sc.abs_mA.data(), d_absW, sc.M_abs.data());
        if (!exact_input) {
            run_cublas_rm(handle, M, N, K, sc.rA.data(), d_absW, sc.R_hi.data());
        }
        cuda::launch(
            stream,
            cuda::distribute<256>(mn),
            combine_rump_fp64_kernel,
            sc.P_lo.data(),
            sc.M_abs.data(),
            exact_input ? nullptr : sc.R_hi.data(),
            d_Cl,
            d_Cu,
            mn,
            gamma_k1,
            one_plus_gamma,
            eta_k
        );
    } else {  // cuBLAS_FP64_Unsound
        if (exact_input) {
            run_cublas_rm(handle, M, N, K, d_Al, d_W, d_Cl);
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{d_Cl, static_cast<std::size_t>(mn)},
                cuda::std::span<double>{d_Cu, static_cast<std::size_t>(mn)}
            );
        } else {
            cuda::launch(
                stream,
                cuda::distribute<256>(mk),
                split_midpoint_radius_fp64_kernel<false>,
                d_Al,
                d_Au,
                sc.mA.data(),
                nullptr,
                sc.rA.data(),
                mk
            );
            run_cublas_rm(handle, M, N, K, sc.mA.data(), d_W, sc.P_lo.data());
            run_cublas_rm(handle, M, N, K, sc.rA.data(), d_absW, sc.R_hi.data());
            cuda::launch(
                stream,
                cuda::distribute<256>(mn),
                combine_unsound_fp64_kernel,
                sc.P_lo.data(),
                sc.R_hi.data(),
                d_Cl,
                d_Cu,
                mn
            );
        }
    }
}

// ============================================================================
// Official VNN-COMP nn4sys / mscn_2048d Data Loader
// ============================================================================

struct MscnQueryBatch {
    int Q = 0;
    int M_s = 0;
    int M_p = 0;
    int M_j = 0;
    std::vector<double> s_x;           // M_s x 6 (exact point inputs)
    std::vector<int> s_off;            // Q
    std::vector<int> s_cnt;            // Q
    std::vector<double> p_x_lo;        // M_p x 13
    std::vector<double> p_x_hi;        // M_p x 13
    std::vector<double> p_x_mid;       // M_p x 13
    std::vector<int> p_off;            // Q
    std::vector<int> p_cnt;            // Q
    std::vector<int> p_act_to_q;       // M_p
    std::vector<double> j_x;           // M_j x 6 (exact point inputs)
    std::vector<int> j_off;            // Q
    std::vector<int> j_cnt;            // Q
    std::vector<double> y_lo_spec;     // Q (probability space)
    std::vector<double> y_hi_spec;     // Q (probability space)
    std::vector<double> logit_lo_req;  // Q (sound outward-rounded logit threshold)
    std::vector<double> logit_hi_req;  // Q (sound outward-rounded logit threshold)
};

struct MscnModelData {
    std::vector<double> W_s1, b_s1, W_s2, absW_s2, b_s2;
    std::vector<double> W_p1, b_p1, W_p2, absW_p2, W_p2_T, absW_p2_T, b_p2;
    std::vector<double> W_j1, b_j1, W_j2, absW_j2, b_j2;
    std::vector<double> W_o1, absW_o1, W_o1_T, absW_o1_T, b_o1;
    std::vector<double> W_os_T, absW_os_T, W_oj_T, absW_oj_T, W_op, absW_op;
    std::vector<double> W_o2, b_o2;
    MscnQueryBatch q500_head;     // First kMscnDeepPolyQueries of cardinality_0_500_2048
    MscnQueryBatch q500_bab2048;  // 256-way BaB input split of q500_head (2,048 sub-boxes)
    MscnQueryBatch q2120;         // All 2,120 queries of cardinality_0_2120_2048
};

MscnQueryBatch make_mscn_bab_split_batch(const MscnQueryBatch& src, int splits_per_query) {
    MscnQueryBatch b;
    b.Q = src.Q * splits_per_query;
    b.s_off.resize(b.Q);
    b.s_cnt.resize(b.Q);
    b.p_off.resize(b.Q);
    b.p_cnt.resize(b.Q);
    b.j_off.resize(b.Q);
    b.j_cnt.resize(b.Q);
    b.y_lo_spec.resize(b.Q);
    b.y_hi_spec.resize(b.Q);
    b.logit_lo_req.resize(b.Q);
    b.logit_hi_req.resize(b.Q);

    for (int q = 0; q < src.Q; ++q) {
        if (src.p_cnt[q] != 1) {
            throw std::runtime_error("Expected 1 active predicate row in q500_head");
        }
        const int p_src = src.p_off[q];
        int split_col = -1;
        for (int c = 0; c < 13; ++c) {
            if (src.p_x_lo[static_cast<std::size_t>(p_src) * 13 + c] <
                src.p_x_hi[static_cast<std::size_t>(p_src) * 13 + c]) {
                split_col = c;
                break;
            }
        }
        if (split_col < 0) {
            throw std::runtime_error("Expected perturbed predicate input in q500_head");
        }
        const double x0 = src.p_x_lo[static_cast<std::size_t>(p_src) * 13 + split_col];
        const double x1 = src.p_x_hi[static_cast<std::size_t>(p_src) * 13 + split_col];

        for (int s = 0; s < splits_per_query; ++s) {
            const int out_q = q * splits_per_query + s;
            b.y_lo_spec[out_q] = src.y_lo_spec[q];
            b.y_hi_spec[out_q] = src.y_hi_spec[q];
            b.logit_lo_req[out_q] = src.logit_lo_req[q];
            b.logit_hi_req[out_q] = src.logit_hi_req[q];

            b.s_off[out_q] = b.M_s;
            b.s_cnt[out_q] = src.s_cnt[q];
            for (int r = 0; r < src.s_cnt[q]; ++r) {
                const auto off = static_cast<std::size_t>(src.s_off[q] + r) * 6;
                b.s_x.insert(b.s_x.end(), src.s_x.begin() + off, src.s_x.begin() + off + 6);
                ++b.M_s;
            }

            b.p_off[out_q] = b.M_p;
            b.p_cnt[out_q] = 1;
            const double sub_lo =
                (s == 0) ? x0 : (x0 + (x1 - x0) * static_cast<double>(s) / splits_per_query);
            const double sub_hi =
                (s + 1 == splits_per_query)
                    ? x1
                    : (x0 + (x1 - x0) * static_cast<double>(s + 1) / splits_per_query);
            for (int c = 0; c < 13; ++c) {
                const double lo_v = (c == split_col)
                                        ? sub_lo
                                        : src.p_x_lo[static_cast<std::size_t>(p_src) * 13 + c];
                const double hi_v = (c == split_col)
                                        ? sub_hi
                                        : src.p_x_hi[static_cast<std::size_t>(p_src) * 13 + c];
                b.p_x_lo.push_back(lo_v);
                b.p_x_hi.push_back(hi_v);
                b.p_x_mid.push_back(0.5 * (lo_v + hi_v));
            }
            b.p_act_to_q.push_back(out_q);
            ++b.M_p;

            b.j_off[out_q] = b.M_j;
            b.j_cnt[out_q] = src.j_cnt[q];
            for (int r = 0; r < src.j_cnt[q]; ++r) {
                const auto off = static_cast<std::size_t>(src.j_off[q] + r) * 6;
                b.j_x.insert(b.j_x.end(), src.j_x.begin() + off, src.j_x.begin() + off + 6);
                ++b.M_j;
            }
        }
    }
    return b;
}

std::vector<double> make_abs_vec(const std::vector<double>& v) {
    std::vector<double> out(v.size());
    for (std::size_t i = 0; i < v.size(); ++i) out[i] = std::fabs(v[i]);
    return out;
}

std::vector<double> make_transpose(const std::vector<double>& v, int rows, int cols) {
    std::vector<double> out(v.size());
    for (int r = 0; r < rows; ++r) {
        for (int c = 0; c < cols; ++c) {
            out[static_cast<std::size_t>(c) * rows + r] = v[static_cast<std::size_t>(r) * cols + c];
        }
    }
    return out;
}

MscnQueryBatch pack_mscn_queries(
    const std::vector<double>& x_lo,
    const std::vector<double>& x_hi,
    const std::vector<double>& y_lo,
    const std::vector<double>& y_hi,
    int Q
) {
    MscnQueryBatch b;
    b.Q = Q;
    b.s_off.resize(Q);
    b.s_cnt.resize(Q);
    b.p_off.resize(Q);
    b.p_cnt.resize(Q);
    b.j_off.resize(Q);
    b.j_cnt.resize(Q);
    b.y_lo_spec.assign(y_lo.begin(), y_lo.begin() + Q);
    b.y_hi_spec.assign(y_hi.begin(), y_hi.begin() + Q);
    b.logit_lo_req.resize(Q);
    b.logit_hi_req.resize(Q);

    for (int q = 0; q < Q; ++q) {
        const double* lo = &x_lo[static_cast<std::size_t>(q) * kMscnInputDim];
        const double* hi = &x_hi[static_cast<std::size_t>(q) * kMscnInputDim];

        // Sound outward-rounded logit(y) thresholds using 80-bit long double + 2-ULP margin.
        const auto yl = static_cast<long double>(y_lo[q]);
        const auto yh = static_cast<long double>(y_hi[q]);
        const auto l_lo = static_cast<double>(std::log(yl / (1.0L - yl)));
        const auto l_hi = static_cast<double>(std::log(yh / (1.0L - yh)));
        b.logit_lo_req[q] = std::nextafter(
            std::nextafter(l_lo, std::numeric_limits<double>::infinity()),
            std::numeric_limits<double>::infinity()
        );
        b.logit_hi_req[q] = std::nextafter(
            std::nextafter(l_hi, -std::numeric_limits<double>::infinity()),
            -std::numeric_limits<double>::infinity()
        );

        // Sample rows 0..2, features 0..5, mask col 6.
        b.s_off[q] = b.M_s;
        int sc = 0;
        for (int r = 0; r < 3; ++r) {
            const double mask = lo[r * 14 + 6];
            if (mask > 0.0) {
                for (int c = 0; c < 6; ++c) {
                    if (lo[r * 14 + c] != hi[r * 14 + c]) {
                        throw std::runtime_error("Unexpected non-point sample feature in VNN-LIB");
                    }
                    b.s_x.push_back(lo[r * 14 + c]);
                }
                ++sc;
                ++b.M_s;
            }
        }
        b.s_cnt[q] = sc;

        // Predicate rows 3..8, features 0..12, mask col 13.
        b.p_off[q] = b.M_p;
        int pc = 0;
        for (int r = 0; r < 6; ++r) {
            const double mask = lo[(3 + r) * 14 + 13];
            if (mask > 0.0) {
                for (int c = 0; c < 13; ++c) {
                    const double xl = lo[(3 + r) * 14 + c];
                    const double xh = hi[(3 + r) * 14 + c];
                    b.p_x_lo.push_back(xl);
                    b.p_x_hi.push_back(xh);
                    b.p_x_mid.push_back(0.5 * (xl + xh));
                }
                b.p_act_to_q.push_back(q);
                ++pc;
                ++b.M_p;
            }
        }
        b.p_cnt[q] = pc;

        // Join rows 9..10, features 0..5, mask col 6.
        b.j_off[q] = b.M_j;
        int jc = 0;
        for (int r = 0; r < 2; ++r) {
            const double mask = lo[(9 + r) * 14 + 6];
            if (mask > 0.0) {
                for (int c = 0; c < 6; ++c) {
                    if (lo[(9 + r) * 14 + c] != hi[(9 + r) * 14 + c]) {
                        throw std::runtime_error("Unexpected non-point join feature in VNN-LIB");
                    }
                    b.j_x.push_back(lo[(9 + r) * 14 + c]);
                }
                ++jc;
                ++b.M_j;
            }
        }
        b.j_cnt[q] = jc;
    }
    return b;
}

const MscnModelData& load_mscn_2048d() {
    static std::unique_ptr<MscnModelData> cached;
    if (cached != nullptr) return *cached;

    const char* env_dir = std::getenv("FP64_VNNCOMP_DIR");
    const std::string dir = (env_dir != nullptr && env_dir[0] != '\0') ? env_dir : VNNCOMP_DATA_DIR;
    const std::string bin_path = dir + "/mscn_2048d.bin";

    std::ifstream f(bin_path, std::ios::binary);
    if (!f) {
        throw std::runtime_error(
            "Missing VNN-COMP binary '" + bin_path +
            "'; run: uv run --script scripts/prepare_vnncomp_models.py"
        );
    }

    char magic[8] = {};
    uint32_t ver = 0, H = 0, q500 = 0, q2120 = 0;
    f.read(magic, 8);
    f.read(reinterpret_cast<char*>(&ver), sizeof(ver));
    f.read(reinterpret_cast<char*>(&H), sizeof(H));
    f.read(reinterpret_cast<char*>(&q500), sizeof(q500));
    f.read(reinterpret_cast<char*>(&q2120), sizeof(q2120));
    if (!f || std::memcmp(magic, "MSCN2048", 8) != 0 || ver != 1u || H != kMscnH) {
        throw std::runtime_error("Corrupt or incompatible VNN-COMP binary: " + bin_path);
    }

    auto read_f32_as_f64 = [&](std::size_t n) {
        std::vector<float> tmp(n);
        f.read(
            reinterpret_cast<char*>(tmp.data()), static_cast<std::streamsize>(n * sizeof(float))
        );
        if (!f) throw std::runtime_error("Truncated tensor data in " + bin_path);
        std::vector<double> out(n);
        for (std::size_t i = 0; i < n; ++i) out[i] = static_cast<double>(tmp[i]);
        return out;
    };
    auto read_f64 = [&](std::size_t n) {
        std::vector<double> out(n);
        f.read(
            reinterpret_cast<char*>(out.data()), static_cast<std::streamsize>(n * sizeof(double))
        );
        if (!f) throw std::runtime_error("Truncated query data in " + bin_path);
        return out;
    };

    auto m = std::make_unique<MscnModelData>();
    const auto hh = static_cast<std::size_t>(kMscnH) * kMscnH;
    m->W_s1 = read_f32_as_f64(6u * kMscnH);
    m->b_s1 = read_f32_as_f64(kMscnH);
    m->W_s2 = read_f32_as_f64(hh);
    m->b_s2 = read_f32_as_f64(kMscnH);
    m->W_p1 = read_f32_as_f64(13u * kMscnH);
    m->b_p1 = read_f32_as_f64(kMscnH);
    m->W_p2 = read_f32_as_f64(hh);
    m->b_p2 = read_f32_as_f64(kMscnH);
    m->W_j1 = read_f32_as_f64(6u * kMscnH);
    m->b_j1 = read_f32_as_f64(kMscnH);
    m->W_j2 = read_f32_as_f64(hh);
    m->b_j2 = read_f32_as_f64(kMscnH);
    m->W_o1 = read_f32_as_f64(static_cast<std::size_t>(kMscnH) * (3u * kMscnH));
    m->b_o1 = read_f32_as_f64(kMscnH);
    m->W_o2 = read_f32_as_f64(kMscnH);
    m->b_o2 = read_f32_as_f64(1u);

    m->absW_s2 = make_abs_vec(m->W_s2);
    m->absW_p2 = make_abs_vec(m->W_p2);
    m->W_p2_T = make_transpose(m->W_p2, kMscnH, kMscnH);
    m->absW_p2_T = make_abs_vec(m->W_p2_T);
    m->absW_j2 = make_abs_vec(m->W_j2);
    m->absW_o1 = make_abs_vec(m->W_o1);
    m->W_o1_T = make_transpose(m->W_o1, kMscnH, 3 * kMscnH);
    m->absW_o1_T = make_abs_vec(m->W_o1_T);

    m->W_op.resize(hh);
    std::vector<double> W_os(hh);
    std::vector<double> W_oj(hh);
    for (int r = 0; r < kMscnH; ++r) {
        const auto row_off = static_cast<std::size_t>(r) * (3 * kMscnH);
        const auto dst_off = static_cast<std::size_t>(r) * kMscnH;
        std::memcpy(&W_os[dst_off], &m->W_o1[row_off], kMscnH * sizeof(double));
        std::memcpy(&m->W_op[dst_off], &m->W_o1[row_off + kMscnH], kMscnH * sizeof(double));
        std::memcpy(&W_oj[dst_off], &m->W_o1[row_off + 2 * kMscnH], kMscnH * sizeof(double));
    }
    m->absW_op = make_abs_vec(m->W_op);
    m->W_os_T = make_transpose(W_os, kMscnH, kMscnH);
    m->absW_os_T = make_abs_vec(m->W_os_T);
    m->W_oj_T = make_transpose(W_oj, kMscnH, kMscnH);
    m->absW_oj_T = make_abs_vec(m->W_oj_T);

    const auto x500_lo = read_f64(static_cast<std::size_t>(q500) * kMscnInputDim);
    const auto x500_hi = read_f64(static_cast<std::size_t>(q500) * kMscnInputDim);
    const auto y500_lo = read_f64(q500);
    const auto y500_hi = read_f64(q500);
    m->q500_head = pack_mscn_queries(x500_lo, x500_hi, y500_lo, y500_hi, kMscnDeepPolyQueries);
    m->q500_bab2048 = make_mscn_bab_split_batch(m->q500_head, 256);

    const auto x2120_lo = read_f64(static_cast<std::size_t>(q2120) * kMscnInputDim);
    const auto x2120_hi = read_f64(static_cast<std::size_t>(q2120) * kMscnInputDim);
    const auto y2120_lo = read_f64(q2120);
    const auto y2120_hi = read_f64(q2120);
    m->q2120 = pack_mscn_queries(x2120_lo, x2120_hi, y2120_lo, y2120_hi, static_cast<int>(q2120));

    cached = std::move(m);
    return *cached;
}

// ============================================================================
// Calibrated Branch-and-Bound Leaf Stress Test (IllCond_Soundness)
// ============================================================================

struct IllCondProblem {
    static constexpr int kLayers = 4;
    static constexpr int kM = 1024;
    static constexpr int kW = 2048;
    std::vector<std::vector<double>> weights;
    std::vector<std::vector<double>> abs_weights;
    std::vector<std::vector<double>> biases;
    std::vector<std::vector<double>> lam_l;
    std::vector<std::vector<double>> lam_u;
    std::vector<std::vector<double>> mu_u;
    std::vector<double> spec_A;
    std::vector<double> spec_b;
    std::vector<double> x_lo;
    std::vector<double> x_hi;
    std::vector<double> exact_fx0;
};

const IllCondProblem& get_illcond_problem() {
    static std::unique_ptr<IllCondProblem> cached;
    if (cached != nullptr) return *cached;

    constexpr int M = IllCondProblem::kM;
    constexpr int W = IllCondProblem::kW;
    constexpr int kLayers = IllCondProblem::kLayers;
    auto p = std::make_unique<IllCondProblem>();
    std::mt19937_64 rng(0x5A1E2027ULL);  // NOLINT(cert-msc51-cpp)

    const auto ww = static_cast<std::size_t>(W) * W;
    const auto mw = static_cast<std::size_t>(M) * W;
    p->weights.resize(kLayers);
    p->abs_weights.resize(kLayers);
    p->biases.resize(kLayers);
    p->lam_l.resize(kLayers - 1);
    p->lam_u.resize(kLayers - 1);
    p->mu_u.resize(kLayers - 1);
    p->x_lo.resize(W);
    p->x_hi.resize(W);

    std::vector<double> x0(W);
    const double eps = 1e-11;
    for (int j = 0; j < W; ++j) {
        const int q = 64 + static_cast<int>(rng() % 64u);
        x0[j] = std::ldexp(static_cast<double>(q), -7);
        p->x_lo[j] = x0[j] - eps;
        p->x_hi[j] = x0[j] + eps;
    }

    std::vector<double> z = x0;
    const double cancel_mag = std::ldexp(1.0, 34);
    const int half = W / 2;
    std::vector<double> sig_w3(ww, 0.0);
    for (int l = 0; l < kLayers; ++l) {
        p->weights[l].assign(ww, 0.0);
        p->abs_weights[l].resize(ww);
        p->biases[l].assign(W, 0.0);
        if (l < kLayers - 1) {
            for (int r = 0; r < W; ++r) {
                const int j0 = (r * 3 + l * 7) % W;
                const int j1 = (r * 5 + l * 11 + 1) % W;
                const int j2 = (r * 7 + l * 13 + 2) % W;
                p->weights[l][static_cast<std::size_t>(r) * W + j0] = 0.5;
                p->weights[l][static_cast<std::size_t>(r) * W + j1] = 0.25;
                p->weights[l][static_cast<std::size_t>(r) * W + j2] = 0.25;
            }
            std::vector<double> z_next(W);
            for (int k = 0; k < W; ++k) {
                z_next[k] =
                    exact_host_dot(&p->weights[l][static_cast<std::size_t>(k) * W], z.data(), W);
            }
            p->lam_l[l].assign(W, 1.0);
            p->lam_u[l].assign(W, 1.0);
            p->mu_u[l].assign(W, 0.0);
            z = std::move(z_next);
        } else {
            for (int r = 0; r < half; ++r) {
                for (int c = 0; c < W; ++c) {
                    const int s_int = (static_cast<int>(rng() % 7u)) - 3;
                    const double sig = std::ldexp(static_cast<double>(s_int), -15);
                    sig_w3[static_cast<std::size_t>(r) * W + c] = sig;
                    sig_w3[static_cast<std::size_t>(r + half) * W + c] = sig;
                    p->weights[l][static_cast<std::size_t>(r) * W + c] = cancel_mag + sig;
                    p->weights[l][static_cast<std::size_t>(r + half) * W + c] = -cancel_mag + sig;
                }
            }
        }
        p->abs_weights[l] = make_abs_vec(p->weights[l]);
    }

    std::vector<double> sig_w3_z(W);
    for (int k = 0; k < W; ++k) {
        sig_w3_z[k] = exact_host_dot(&sig_w3[static_cast<std::size_t>(k) * W], z.data(), W);
    }
    p->spec_A.resize(mw);
    p->spec_b.resize(M);
    p->exact_fx0.resize(M);
    for (int i = 0; i < M; ++i) {
        for (int k = 0; k < half; ++k) {
            const int s_int = (static_cast<int>(rng() % 5u)) - 2;
            const double val_a = std::ldexp(static_cast<double>(s_int), -12);
            p->spec_A[static_cast<std::size_t>(i) * W + k] = val_a;
            p->spec_A[static_cast<std::size_t>(i) * W + k + half] = val_a;
        }
        const double raw =
            exact_host_dot(&p->spec_A[static_cast<std::size_t>(i) * W], sig_w3_z.data(), W);
        const double target = (i < M / 2) ? 1e-6 : -1e-6;
        p->spec_b[i] = target - raw;
        p->exact_fx0[i] = raw + p->spec_b[i];
    }

    cached = std::move(p);
    return *cached;
}

// ============================================================================
// Benchmark 1: MSCN_2048d_BaB2048 (Official VNN-COMP batched BaB CROWN-IBP)
// ============================================================================

void run_mscn_bab2048(nvbench::state& state, const std::string& method) {
    const auto& m = load_mscn_2048d();
    const auto& qb = m.q500_bab2048;
    const int Q = qb.Q;
    const int H = kMscnH;
    const int M_s = qb.M_s;
    const int M_p = qb.M_p;
    const int M_j = qb.M_j;
    const bool is_tc = (method == "Exact_TC_uFP64_Intv");
    const bool is_unsound = (method == "cuBLAS_FP64_Unsound");

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    cublas_guard blas;
    check_cublas(cublasSetStream(blas.handle, stream.get()), "cublasSetStream");

    auto upload_d = [&](const std::vector<double>& h) {
        auto buf = cuda::make_buffer<double>(stream, pool, h.size(), cuda::no_init);
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{h}, cuda::std::span<double>{buf.data(), h.size()}
        );
        return buf;
    };
    auto upload_i = [&](const std::vector<int>& h) {
        auto buf = cuda::make_buffer<int>(stream, pool, h.size(), cuda::no_init);
        cuda::copy_bytes(
            stream, cuda::std::span<const int>{h}, cuda::std::span<int>{buf.data(), h.size()}
        );
        return buf;
    };

    auto d_W_s1 = upload_d(m.W_s1);
    auto d_b_s1 = upload_d(m.b_s1);
    auto d_W_s2 = upload_d(m.W_s2);
    auto d_absW_s2 = upload_d(m.absW_s2);
    auto d_b_s2 = upload_d(m.b_s2);

    auto d_W_p1 = upload_d(m.W_p1);
    auto d_b_p1 = upload_d(m.b_p1);
    auto d_W_p2 = upload_d(m.W_p2);
    auto d_absW_p2 = upload_d(m.absW_p2);
    auto d_W_p2_T = upload_d(m.W_p2_T);
    auto d_absW_p2_T = upload_d(m.absW_p2_T);
    auto d_b_p2 = upload_d(m.b_p2);

    auto d_W_j1 = upload_d(m.W_j1);
    auto d_b_j1 = upload_d(m.b_j1);
    auto d_W_j2 = upload_d(m.W_j2);
    auto d_absW_j2 = upload_d(m.absW_j2);
    auto d_b_j2 = upload_d(m.b_j2);

    auto d_W_o1 = upload_d(m.W_o1);
    auto d_absW_o1 = upload_d(m.absW_o1);
    auto d_W_o1_T = upload_d(m.W_o1_T);
    auto d_absW_o1_T = upload_d(m.absW_o1_T);
    auto d_b_o1 = upload_d(m.b_o1);
    auto d_W_o2 = upload_d(m.W_o2);
    auto d_b_o2 = upload_d(m.b_o2);

    auto d_s_x = upload_d(qb.s_x);
    auto d_s_off = upload_i(qb.s_off);
    auto d_s_cnt = upload_i(qb.s_cnt);
    auto d_p_x_lo = upload_d(qb.p_x_lo);
    auto d_p_x_hi = upload_d(qb.p_x_hi);
    auto d_p_x_mid = upload_d(qb.p_x_mid);
    auto d_p_off = upload_i(qb.p_off);
    auto d_p_cnt = upload_i(qb.p_cnt);
    auto d_p_act_to_q = upload_i(qb.p_act_to_q);
    auto d_j_x = upload_d(qb.j_x);
    auto d_j_off = upload_i(qb.j_off);
    auto d_j_cnt = upload_i(qb.j_cnt);

    const int max_branch_m = std::max({M_s, M_p, M_j});
    const auto sz_branch = static_cast<std::size_t>(max_branch_m) * H;
    const auto sz_q_h = static_cast<std::size_t>(Q) * H;
    const auto sz_q_3h = static_cast<std::size_t>(Q) * 3 * H;
    const auto sz_2q_h = static_cast<std::size_t>(Q) * 2u * H;
    const auto sz_2q_3h = static_cast<std::size_t>(Q) * 6u * H;
    const auto sz_2p_h = static_cast<std::size_t>(M_p) * 2u * H;

    auto mkbuf = [&](std::size_t n) {
        return cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    };
    auto d_tmp1_lo = mkbuf(sz_branch);
    auto d_tmp1_hi = mkbuf(sz_branch);
    auto d_tmp2_lo = mkbuf(sz_branch);
    auto d_tmp2_hi = mkbuf(sz_branch);
    auto d_zp1_lo = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_zp1_hi = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_zp2_lo = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_zp2_hi = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_s_lo = mkbuf(sz_q_h);
    auto d_s_hi = mkbuf(sz_q_h);
    auto d_p_lo = mkbuf(sz_q_h);
    auto d_p_hi = mkbuf(sz_q_h);
    auto d_j_lo = mkbuf(sz_q_h);
    auto d_j_hi = mkbuf(sz_q_h);
    auto d_cat_lo = mkbuf(sz_q_3h);
    auto d_cat_hi = mkbuf(sz_q_3h);
    auto d_zo1_lo = mkbuf(sz_q_h);
    auto d_zo1_hi = mkbuf(sz_q_h);

    auto d_lo1_l = mkbuf(sz_q_h);
    auto d_lo1_u = mkbuf(sz_q_h);
    auto d_mo1_u = mkbuf(sz_q_h);
    auto d_lp2_l = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_lp2_u = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_mp2_u = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_lp1_l = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_lp1_u = mkbuf(static_cast<std::size_t>(M_p) * H);
    auto d_mp1_u = mkbuf(static_cast<std::size_t>(M_p) * H);

    auto d_A_lo = mkbuf(sz_2q_h);
    auto d_A_hi = mkbuf(sz_2q_h);
    auto d_Acat_lo = mkbuf(sz_2q_3h);
    auto d_Acat_hi = mkbuf(sz_2q_3h);
    auto d_Ap_lo = mkbuf(sz_2p_h);
    auto d_Ap_hi = mkbuf(sz_2p_h);
    auto d_Bp_lo = mkbuf(sz_2p_h);
    auto d_Bp_hi = mkbuf(sz_2p_h);
    auto d_b_lo = mkbuf(static_cast<std::size_t>(Q) * 2u);
    auto d_b_pb = mkbuf(static_cast<std::size_t>(M_p) * 2u);
    auto d_logit_lo = mkbuf(Q);
    auto d_logit_hi = mkbuf(Q);

    const int max_m = std::max(2 * Q, 2 * M_p);
    const std::size_t max_mk = std::max({sz_q_3h, sz_2q_h, sz_2p_h});
    const std::size_t max_mn = std::max({sz_2q_3h, sz_2p_h, sz_branch});
    IntervalGemmScratch sc(dev, stream, max_m, 3 * H, 3 * H, max_mk, max_mn);

    auto run_forward_ibp = [&](const std::string& m_name,
                               const double* px_lo,
                               const double* px_hi) {
        const bool tc = (m_name == "Exact_TC_uFP64_Intv");
        const bool uns = (m_name == "cuBLAS_FP64_Unsound");
        auto launch_lin = [&](const double* xl,
                              const double* xh,
                              const double* W,
                              const double* b,
                              double* zl,
                              double* zh,
                              double* al,
                              double* ah,
                              int rows,
                              int K_in) {
            const auto tot = static_cast<int64_t>(rows) * H;
            if (tc) {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    linear_smallk_ufp64_kernel,
                    xl,
                    xh,
                    W,
                    b,
                    zl,
                    zh,
                    al,
                    ah,
                    rows,
                    K_in,
                    H
                );
            } else if (uns) {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    linear_smallk_fp64_kernel<false>,
                    xl,
                    xh,
                    W,
                    b,
                    zl,
                    zh,
                    al,
                    ah,
                    rows,
                    K_in,
                    H
                );
            } else {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    linear_smallk_fp64_kernel<true>,
                    xl,
                    xh,
                    W,
                    b,
                    zl,
                    zh,
                    al,
                    ah,
                    rows,
                    K_in,
                    H
                );
            }
        };
        auto launch_bias_relu =
            [&](double* zl, double* zh, const double* b, double* al, double* ah, int rows) {
                const auto tot = static_cast<int64_t>(rows) * H;
                if (tc) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(tot),
                        add_bias_optional_relu_ufp64_kernel,
                        zl,
                        zh,
                        b,
                        al,
                        ah,
                        rows,
                        H
                    );
                } else if (uns) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(tot),
                        add_bias_optional_relu_fp64_kernel<false>,
                        zl,
                        zh,
                        b,
                        al,
                        ah,
                        rows,
                        H
                    );
                } else {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(tot),
                        add_bias_optional_relu_fp64_kernel<true>,
                        zl,
                        zh,
                        b,
                        al,
                        ah,
                        rows,
                        H
                    );
                }
            };
        auto launch_pool = [&](const double* al,
                               const double* ah,
                               const int* off,
                               const int* cnt,
                               double* ol,
                               double* oh) {
            const auto tot = static_cast<int64_t>(Q) * H;
            if (tc) {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    mean_pool_ufp64_kernel,
                    al,
                    ah,
                    off,
                    cnt,
                    ol,
                    oh,
                    Q,
                    H
                );
            } else if (uns) {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    mean_pool_fp64_kernel<false>,
                    al,
                    ah,
                    off,
                    cnt,
                    ol,
                    oh,
                    Q,
                    H
                );
            } else {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    mean_pool_fp64_kernel<true>,
                    al,
                    ah,
                    off,
                    cnt,
                    ol,
                    oh,
                    Q,
                    H
                );
            }
        };

        // 1. Sample branch
        launch_lin(
            d_s_x.data(),
            d_s_x.data(),
            d_W_s1.data(),
            d_b_s1.data(),
            nullptr,
            nullptr,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_s,
            6
        );
        run_interval_gemm(
            m_name,
            blas.handle,
            stream,
            sc,
            M_s,
            H,
            H,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_W_s2.data(),
            d_absW_s2.data(),
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            false
        );
        launch_bias_relu(
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            d_b_s2.data(),
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_s
        );
        launch_pool(
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_s_off.data(),
            d_s_cnt.data(),
            d_s_lo.data(),
            d_s_hi.data()
        );

        // 2. Join branch
        launch_lin(
            d_j_x.data(),
            d_j_x.data(),
            d_W_j1.data(),
            d_b_j1.data(),
            nullptr,
            nullptr,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_j,
            6
        );
        run_interval_gemm(
            m_name,
            blas.handle,
            stream,
            sc,
            M_j,
            H,
            H,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_W_j2.data(),
            d_absW_j2.data(),
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            false
        );
        launch_bias_relu(
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            d_b_j2.data(),
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_j
        );
        launch_pool(
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_j_off.data(),
            d_j_cnt.data(),
            d_j_lo.data(),
            d_j_hi.data()
        );

        // 3. Predicate branch
        launch_lin(
            px_lo,
            px_hi,
            d_W_p1.data(),
            d_b_p1.data(),
            d_zp1_lo.data(),
            d_zp1_hi.data(),
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_p,
            13
        );
        run_interval_gemm(
            m_name,
            blas.handle,
            stream,
            sc,
            M_p,
            H,
            H,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_W_p2.data(),
            d_absW_p2.data(),
            d_zp2_lo.data(),
            d_zp2_hi.data(),
            false
        );
        launch_bias_relu(
            d_zp2_lo.data(), d_zp2_hi.data(), d_b_p2.data(), d_tmp1_lo.data(), d_tmp1_hi.data(), M_p
        );
        launch_pool(
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_p_off.data(),
            d_p_cnt.data(),
            d_p_lo.data(),
            d_p_hi.data()
        );

        // 4. Concat [s, p, j] -> out_mlp1
        cuda::launch(
            stream,
            cuda::distribute<256>(static_cast<int64_t>(sz_q_3h)),
            concat3_kernel,
            d_s_lo.data(),
            d_s_hi.data(),
            d_p_lo.data(),
            d_p_hi.data(),
            d_j_lo.data(),
            d_j_hi.data(),
            d_cat_lo.data(),
            d_cat_hi.data(),
            Q,
            H
        );
        run_interval_gemm(
            m_name,
            blas.handle,
            stream,
            sc,
            Q,
            H,
            3 * H,
            d_cat_lo.data(),
            d_cat_hi.data(),
            d_W_o1_T.data(),
            d_absW_o1_T.data(),
            d_zo1_lo.data(),
            d_zo1_hi.data(),
            false
        );
        launch_bias_relu(d_zo1_lo.data(), d_zo1_hi.data(), d_b_o1.data(), nullptr, nullptr, Q);
    };

    // Independent sound concrete-midpoint oracle via hardware __fma_rd/__fma_ru (outside timing).
    run_forward_ibp("GPUPoly_Scalar_FP64", d_p_x_mid.data(), d_p_x_mid.data());
    std::vector<double> h_zo1_l(sz_q_h), h_zo1_u(sz_q_h);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_zo1_lo.data(), sz_q_h},
        cuda::std::span<double>{h_zo1_l}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_zo1_hi.data(), sz_q_h},
        cuda::std::span<double>{h_zo1_u}
    );
    stream.sync();
    std::vector<double> mid_logit_lo(Q), mid_logit_hi(Q);
    for (int q = 0; q < Q; ++q) {
        long double lo = m.b_o2[0];
        long double hi = m.b_o2[0];
        for (int k = 0; k < H; ++k) {
            const auto al = static_cast<long double>(
                std::max(0.0, h_zo1_l[static_cast<std::size_t>(q) * H + k])
            );
            const auto ah = static_cast<long double>(
                std::max(0.0, h_zo1_u[static_cast<std::size_t>(q) * H + k])
            );
            const auto w = static_cast<long double>(m.W_o2[k]);
            lo += (w >= 0.0L) ? (al * w) : (ah * w);
            hi += (w >= 0.0L) ? (ah * w) : (al * w);
        }
        mid_logit_lo[q] = static_cast<double>(lo) - 1e-11;
        mid_logit_hi[q] = static_cast<double>(hi) + 1e-11;
    }

    auto run_once = [&]() {
        run_forward_ibp(method, d_p_x_lo.data(), d_p_x_hi.data());

        // Compute ReLU relaxations for out_mlp1, predicate_mlp2, predicate_mlp1.
        auto launch_relax =
            [&](
                const double* zl, const double* zh, double* ll, double* lu, double* mu, int64_t cnt
            ) {
                if (is_tc) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(cnt),
                        compute_relu_relax_ufp64_kernel,
                        zl,
                        zh,
                        ll,
                        lu,
                        mu,
                        cnt
                    );
                } else if (is_unsound) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(cnt),
                        compute_relu_relax_fp64_kernel<false>,
                        zl,
                        zh,
                        ll,
                        lu,
                        mu,
                        cnt
                    );
                } else {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(cnt),
                        compute_relu_relax_fp64_kernel<true>,
                        zl,
                        zh,
                        ll,
                        lu,
                        mu,
                        cnt
                    );
                }
            };
        launch_relax(
            d_zo1_lo.data(),
            d_zo1_hi.data(),
            d_lo1_l.data(),
            d_lo1_u.data(),
            d_mo1_u.data(),
            static_cast<int64_t>(sz_q_h)
        );
        launch_relax(
            d_zp2_lo.data(),
            d_zp2_hi.data(),
            d_lp2_l.data(),
            d_lp2_u.data(),
            d_mp2_u.data(),
            static_cast<int64_t>(M_p) * H
        );
        launch_relax(
            d_zp1_lo.data(),
            d_zp1_hi.data(),
            d_lp1_l.data(),
            d_lp1_u.data(),
            d_mp1_u.data(),
            static_cast<int64_t>(M_p) * H
        );

        // Init 2Q rows: [+W_o2, -W_o2] and [+b_o2, -b_o2].
        cuda::launch(
            stream,
            cuda::distribute<256>(static_cast<int64_t>(sz_2q_h)),
            init_signed_rows_kernel,
            d_W_o2.data(),
            d_b_o2.data(),
            d_b_o2.data(),
            d_A_lo.data(),
            d_A_hi.data(),
            d_b_lo.data(),
            1,
            Q,
            H
        );

        const auto cfg_2q = cuda::make_config(cuda::grid_dims(2 * Q), cuda::block_dims<256>());
        const auto cfg_2p = cuda::make_config(cuda::grid_dims(2 * M_p), cuda::block_dims<256>());

        // Back-sub through out_mlp1 ReLU + bias b_o1.
        if (is_tc) {
            cuda::launch(
                stream,
                cfg_2q,
                relu_backsub_indexed_ufp64_kernel,
                d_A_lo.data(),
                d_A_hi.data(),
                d_lo1_l.data(),
                d_lo1_u.data(),
                d_mo1_u.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2q,
                bias_accum_ufp64_kernel,
                d_A_lo.data(),
                d_A_hi.data(),
                d_b_o1.data(),
                d_b_lo.data(),
                2 * Q,
                H
            );
        } else if (is_unsound) {
            cuda::launch(
                stream,
                cfg_2q,
                relu_backsub_indexed_fp64_kernel<false>,
                d_A_lo.data(),
                d_A_hi.data(),
                d_lo1_l.data(),
                d_lo1_u.data(),
                d_mo1_u.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2q,
                bias_accum_fp64_kernel<false>,
                d_A_lo.data(),
                d_A_hi.data(),
                d_b_o1.data(),
                d_b_lo.data(),
                2 * Q,
                H
            );
        } else {
            cuda::launch(
                stream,
                cfg_2q,
                relu_backsub_indexed_fp64_kernel<true>,
                d_A_lo.data(),
                d_A_hi.data(),
                d_lo1_l.data(),
                d_lo1_u.data(),
                d_mo1_u.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2q,
                bias_accum_fp64_kernel<true>,
                d_A_lo.data(),
                d_A_hi.data(),
                d_b_o1.data(),
                d_b_lo.data(),
                2 * Q,
                H
            );
        }

        // Big GEMM 1: [2Q x 2048] * W_o1 [2048 x 6144] -> A_cat [2Q x 6144].
        run_interval_gemm(
            method,
            blas.handle,
            stream,
            sc,
            2 * Q,
            3 * H,
            H,
            d_A_lo.data(),
            d_A_hi.data(),
            d_W_o1.data(),
            d_absW_o1.data(),
            d_Acat_lo.data(),
            d_Acat_hi.data(),
            false
        );

        // Concretize sample (col 0..H) and join (col 2H..3H) directly into b_lo,
        // and gather scaled predicate columns (col H..2H) into 2*M_p active rows.
        if (is_tc) {
            cuda::launch(
                stream,
                cfg_2q,
                concretize_interval_vec_ufp64_kernel,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                3 * H,
                0,
                d_s_lo.data(),
                d_s_hi.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2q,
                concretize_interval_vec_ufp64_kernel,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                3 * H,
                2 * H,
                d_j_lo.data(),
                d_j_hi.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(sz_2p_h)),
                gather_scale_pred_rows_ufp64_kernel,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                d_p_act_to_q.data(),
                d_p_cnt.data(),
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_b_pb.data(),
                M_p,
                H
            );
            cuda::launch(
                stream,
                cfg_2p,
                relu_backsub_indexed_ufp64_kernel,
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_lp2_l.data(),
                d_lp2_u.data(),
                d_mp2_u.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2p,
                bias_accum_ufp64_kernel,
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_b_p2.data(),
                d_b_pb.data(),
                2 * M_p,
                H
            );
        } else if (is_unsound) {
            cuda::launch(
                stream,
                cfg_2q,
                concretize_interval_vec_fp64_kernel<false>,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                3 * H,
                0,
                d_s_lo.data(),
                d_s_hi.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2q,
                concretize_interval_vec_fp64_kernel<false>,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                3 * H,
                2 * H,
                d_j_lo.data(),
                d_j_hi.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(sz_2p_h)),
                gather_scale_pred_rows_fp64_kernel<false>,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                d_p_act_to_q.data(),
                d_p_cnt.data(),
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_b_pb.data(),
                M_p,
                H
            );
            cuda::launch(
                stream,
                cfg_2p,
                relu_backsub_indexed_fp64_kernel<false>,
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_lp2_l.data(),
                d_lp2_u.data(),
                d_mp2_u.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2p,
                bias_accum_fp64_kernel<false>,
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_b_p2.data(),
                d_b_pb.data(),
                2 * M_p,
                H
            );
        } else {
            cuda::launch(
                stream,
                cfg_2q,
                concretize_interval_vec_fp64_kernel<true>,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                3 * H,
                0,
                d_s_lo.data(),
                d_s_hi.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2q,
                concretize_interval_vec_fp64_kernel<true>,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                3 * H,
                2 * H,
                d_j_lo.data(),
                d_j_hi.data(),
                d_b_lo.data(),
                2 * Q,
                H,
                2
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(sz_2p_h)),
                gather_scale_pred_rows_fp64_kernel<true>,
                d_Acat_lo.data(),
                d_Acat_hi.data(),
                d_p_act_to_q.data(),
                d_p_cnt.data(),
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_b_pb.data(),
                M_p,
                H
            );
            cuda::launch(
                stream,
                cfg_2p,
                relu_backsub_indexed_fp64_kernel<true>,
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_lp2_l.data(),
                d_lp2_u.data(),
                d_mp2_u.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2p,
                bias_accum_fp64_kernel<true>,
                d_Ap_lo.data(),
                d_Ap_hi.data(),
                d_b_p2.data(),
                d_b_pb.data(),
                2 * M_p,
                H
            );
        }

        // Big GEMM 2: [2*M_p x 2048] * W_p2^T [2048 x 2048] -> B_p.
        run_interval_gemm(
            method,
            blas.handle,
            stream,
            sc,
            2 * M_p,
            H,
            H,
            d_Ap_lo.data(),
            d_Ap_hi.data(),
            d_W_p2_T.data(),
            d_absW_p2_T.data(),
            d_Bp_lo.data(),
            d_Bp_hi.data(),
            false
        );

        // Back-sub through predicate_mlp1 ReLU + bias b_p1 + W_p1^T + input box.
        if (is_tc) {
            cuda::launch(
                stream,
                cfg_2p,
                relu_backsub_indexed_ufp64_kernel,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_lp1_l.data(),
                d_lp1_u.data(),
                d_mp1_u.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2p,
                bias_accum_ufp64_kernel,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_b_p1.data(),
                d_b_pb.data(),
                2 * M_p,
                H
            );
            cuda::launch(
                stream,
                cfg_2p,
                concretize_smallk_w_box_ufp64_kernel,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_W_p1.data(),
                d_p_x_lo.data(),
                d_p_x_hi.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                13,
                2
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(2 * Q)),
                reduce_pred_b_to_queries_ufp64_kernel,
                d_b_pb.data(),
                d_p_off.data(),
                d_p_cnt.data(),
                d_b_lo.data(),
                Q
            );
        } else if (is_unsound) {
            cuda::launch(
                stream,
                cfg_2p,
                relu_backsub_indexed_fp64_kernel<false>,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_lp1_l.data(),
                d_lp1_u.data(),
                d_mp1_u.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2p,
                bias_accum_fp64_kernel<false>,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_b_p1.data(),
                d_b_pb.data(),
                2 * M_p,
                H
            );
            cuda::launch(
                stream,
                cfg_2p,
                concretize_smallk_w_box_fp64_kernel<false>,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_W_p1.data(),
                d_p_x_lo.data(),
                d_p_x_hi.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                13,
                2
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(2 * Q)),
                reduce_pred_b_to_queries_fp64_kernel<false>,
                d_b_pb.data(),
                d_p_off.data(),
                d_p_cnt.data(),
                d_b_lo.data(),
                Q
            );
        } else {
            cuda::launch(
                stream,
                cfg_2p,
                relu_backsub_indexed_fp64_kernel<true>,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_lp1_l.data(),
                d_lp1_u.data(),
                d_mp1_u.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                2
            );
            cuda::launch(
                stream,
                cfg_2p,
                bias_accum_fp64_kernel<true>,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_b_p1.data(),
                d_b_pb.data(),
                2 * M_p,
                H
            );
            cuda::launch(
                stream,
                cfg_2p,
                concretize_smallk_w_box_fp64_kernel<true>,
                d_Bp_lo.data(),
                d_Bp_hi.data(),
                d_W_p1.data(),
                d_p_x_lo.data(),
                d_p_x_hi.data(),
                d_b_pb.data(),
                2 * M_p,
                H,
                13,
                2
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(2 * Q)),
                reduce_pred_b_to_queries_fp64_kernel<true>,
                d_b_pb.data(),
                d_p_off.data(),
                d_p_cnt.data(),
                d_b_lo.data(),
                Q
            );
        }
        cuda::launch(
            stream,
            cuda::distribute<256>(static_cast<int64_t>(Q)),
            extract_signed_bounds_kernel,
            d_b_lo.data(),
            d_logit_lo.data(),
            d_logit_hi.data(),
            Q
        );
    };

    run_once();
    std::vector<double> h_ll(Q), h_lh(Q);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_logit_lo.data(), static_cast<std::size_t>(Q)},
        cuda::std::span<double>{h_ll}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_logit_hi.data(), static_cast<std::size_t>(Q)},
        cuda::std::span<double>{h_lh}
    );
    stream.sync();

    int64_t verified = 0;
    int64_t sound_viol = 0;
    int64_t false_verif = 0;
    double sig_width_sum = 0.0;
    for (int q = 0; q < Q; ++q) {
        const bool ok = (h_ll[q] > qb.logit_lo_req[q]) && (h_lh[q] < qb.logit_hi_req[q]);
        if (ok) ++verified;
        if (h_ll[q] > mid_logit_hi[q] || h_lh[q] < mid_logit_lo[q]) ++sound_viol;
        if (ok &&
            (mid_logit_lo[q] <= qb.logit_lo_req[q] || mid_logit_hi[q] >= qb.logit_hi_req[q])) {
            ++false_verif;
        }
        const double sl = 1.0 / (1.0 + std::exp(-h_ll[q]));
        const double su = 1.0 / (1.0 + std::exp(-h_lh[q]));
        sig_width_sum += (su - sl);
    }

    auto& ver_s = state.add_summary("Verified");
    ver_s.set_string("short_name", "Verified");
    ver_s.set_int64("value", verified);
    auto& tot_s = state.add_summary("Total");
    tot_s.set_string("short_name", "Total");
    tot_s.set_int64("value", Q);
    auto& fv_s = state.add_summary("FalseVerif");
    fv_s.set_string("short_name", "FalseVerif");
    fv_s.set_int64("value", false_verif);
    auto& sv_s = state.add_summary("SoundViol");
    sv_s.set_string("short_name", "SoundViol");
    sv_s.set_int64("value", sound_viol);
    auto& gap_s = state.add_summary("MeanGap");
    gap_s.set_string("short_name", "MeanGap");
    gap_s.set_float64("value", sig_width_sum / static_cast<double>(Q));

    state.exec(nvbench::exec_tag::sync, [&](nvbench::launch&) {
        run_once();
        stream.sync();
    });
}

// ============================================================================
// Benchmark 2: MSCN_2048d_DeepPoly (Full intermediate neuron back-substitution)
// ============================================================================

void run_mscn_deeppoly(nvbench::state& state, const std::string& method) {
    const auto& m = load_mscn_2048d();
    const auto& qb = m.q500_head;
    const int Q = qb.Q;  // 8 official queries (each has 1 active predicate row)
    const int H = kMscnH;
    const int M_s = qb.M_s;
    const int M_j = qb.M_j;
    const bool is_tc = (method == "Exact_TC_uFP64_Intv");
    const bool is_unsound = (method == "cuBLAS_FP64_Unsound");

    for (int q = 0; q < Q; ++q) {
        if (qb.p_cnt[q] != 1) {
            throw std::runtime_error(
                "Expected 1 active predicate row in Q0..Q7 of cardinality_0_500_2048"
            );
        }
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    cublas_guard blas;
    check_cublas(cublasSetStream(blas.handle, stream.get()), "cublasSetStream");

    auto upload_d = [&](const std::vector<double>& h) {
        auto buf = cuda::make_buffer<double>(stream, pool, h.size(), cuda::no_init);
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{h}, cuda::std::span<double>{buf.data(), h.size()}
        );
        return buf;
    };
    auto upload_i = [&](const std::vector<int>& h) {
        auto buf = cuda::make_buffer<int>(stream, pool, h.size(), cuda::no_init);
        cuda::copy_bytes(
            stream, cuda::std::span<const int>{h}, cuda::std::span<int>{buf.data(), h.size()}
        );
        return buf;
    };

    auto d_W_s1 = upload_d(m.W_s1);
    auto d_b_s1 = upload_d(m.b_s1);
    auto d_W_s2 = upload_d(m.W_s2);
    auto d_absW_s2 = upload_d(m.absW_s2);
    auto d_b_s2 = upload_d(m.b_s2);
    auto d_W_p1 = upload_d(m.W_p1);
    auto d_b_p1 = upload_d(m.b_p1);
    auto d_W_p2_T = upload_d(m.W_p2_T);
    auto d_absW_p2_T = upload_d(m.absW_p2_T);
    auto d_b_p2 = upload_d(m.b_p2);
    auto d_W_j1 = upload_d(m.W_j1);
    auto d_b_j1 = upload_d(m.b_j1);
    auto d_W_j2 = upload_d(m.W_j2);
    auto d_absW_j2 = upload_d(m.absW_j2);
    auto d_b_j2 = upload_d(m.b_j2);
    auto d_W_os_T = upload_d(m.W_os_T);
    auto d_absW_os_T = upload_d(m.absW_os_T);
    auto d_W_oj_T = upload_d(m.W_oj_T);
    auto d_absW_oj_T = upload_d(m.absW_oj_T);
    auto d_W_op = upload_d(m.W_op);
    auto d_absW_op = upload_d(m.absW_op);
    auto d_b_o1 = upload_d(m.b_o1);
    auto d_W_o2 = upload_d(m.W_o2);
    auto d_b_o2 = upload_d(m.b_o2);

    auto d_s_x = upload_d(qb.s_x);
    auto d_s_off = upload_i(qb.s_off);
    auto d_s_cnt = upload_i(qb.s_cnt);
    auto d_p_x_lo = upload_d(qb.p_x_lo);
    auto d_p_x_hi = upload_d(qb.p_x_hi);
    auto d_j_x = upload_d(qb.j_x);
    auto d_j_off = upload_i(qb.j_off);
    auto d_j_cnt = upload_i(qb.j_cnt);

    const auto sz_2h_h = static_cast<std::size_t>(2 * H) * H;
    const auto sz_q_h = static_cast<std::size_t>(Q) * H;
    const auto sz_sj = static_cast<std::size_t>(std::max(M_s, M_j)) * H;

    auto mkbuf = [&](std::size_t n) {
        return cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    };
    auto d_tmp1_lo = mkbuf(std::max(sz_sj, sz_q_h));
    auto d_tmp1_hi = mkbuf(std::max(sz_sj, sz_q_h));
    auto d_tmp2_lo = mkbuf(std::max(sz_sj, sz_q_h));
    auto d_tmp2_hi = mkbuf(std::max(sz_sj, sz_q_h));
    auto d_s_lo = mkbuf(sz_q_h);
    auto d_s_hi = mkbuf(sz_q_h);
    auto d_j_lo = mkbuf(sz_q_h);
    auto d_j_hi = mkbuf(sz_q_h);
    auto d_csj_lo = mkbuf(sz_q_h);
    auto d_csj_hi = mkbuf(sz_q_h);
    auto d_zp1_lo = mkbuf(sz_q_h);
    auto d_zp1_hi = mkbuf(sz_q_h);

    auto d_A_lo = mkbuf(sz_2h_h);
    auto d_A_hi = mkbuf(sz_2h_h);
    auto d_C_lo = mkbuf(sz_2h_h);
    auto d_C_hi = mkbuf(sz_2h_h);
    auto d_b_lo = mkbuf(2 * H);

    auto d_l1_l = mkbuf(H);
    auto d_l1_u = mkbuf(H);
    auto d_m1_u = mkbuf(H);
    auto d_zp2_lo = mkbuf(H);
    auto d_zp2_hi = mkbuf(H);
    auto d_l2_l = mkbuf(H);
    auto d_l2_u = mkbuf(H);
    auto d_m2_u = mkbuf(H);
    auto d_zo1_lo = mkbuf(H);
    auto d_zo1_hi = mkbuf(H);
    auto d_lo1_l = mkbuf(H);
    auto d_lo1_u = mkbuf(H);
    auto d_mo1_u = mkbuf(H);
    auto d_out_lo = mkbuf(Q);
    auto d_out_hi = mkbuf(Q);

    IntervalGemmScratch sc(dev, stream, 2 * H, H, H, sz_2h_h, sz_2h_h);

    // Exact host midpoint oracle (in 80-bit long double, independent of GPU methods).
    std::vector<double> mid_logit(Q);
    for (int q = 0; q < Q; ++q) {
        std::vector<long double> s_vec(H, 0.0L);
        for (int r = 0; r < qb.s_cnt[q]; ++r) {
            std::vector<long double> a1(H);
            for (int k = 0; k < H; ++k) {
                long double v = m.b_s1[k];
                for (int c = 0; c < 6; ++c) {
                    v += static_cast<long double>(
                             qb.s_x[static_cast<std::size_t>(qb.s_off[q] + r) * 6 + c]
                         ) *
                         static_cast<long double>(m.W_s1[static_cast<std::size_t>(c) * H + k]);
                }
                a1[k] = (v > 0.0L) ? v : 0.0L;
            }
            for (int k = 0; k < H; ++k) {
                long double v = m.b_s2[k];
                for (int c = 0; c < H; ++c)
                    v += a1[c] *
                         static_cast<long double>(m.W_s2[static_cast<std::size_t>(c) * H + k]);
                s_vec[k] += (v > 0.0L) ? v : 0.0L;
            }
        }
        for (int k = 0; k < H; ++k) s_vec[k] /= static_cast<long double>(qb.s_cnt[q]);

        std::vector<long double> j_vec(H, 0.0L);
        for (int r = 0; r < qb.j_cnt[q]; ++r) {
            std::vector<long double> a1(H);
            for (int k = 0; k < H; ++k) {
                long double v = m.b_j1[k];
                for (int c = 0; c < 6; ++c) {
                    v += static_cast<long double>(
                             qb.j_x[static_cast<std::size_t>(qb.j_off[q] + r) * 6 + c]
                         ) *
                         static_cast<long double>(m.W_j1[static_cast<std::size_t>(c) * H + k]);
                }
                a1[k] = (v > 0.0L) ? v : 0.0L;
            }
            for (int k = 0; k < H; ++k) {
                long double v = m.b_j2[k];
                for (int c = 0; c < H; ++c)
                    v += a1[c] *
                         static_cast<long double>(m.W_j2[static_cast<std::size_t>(c) * H + k]);
                j_vec[k] += (v > 0.0L) ? v : 0.0L;
            }
        }
        for (int k = 0; k < H; ++k) j_vec[k] /= static_cast<long double>(qb.j_cnt[q]);

        std::vector<long double> p_a1(H);
        for (int k = 0; k < H; ++k) {
            long double v = m.b_p1[k];
            for (int c = 0; c < 13; ++c) {
                v += static_cast<long double>(qb.p_x_mid[static_cast<std::size_t>(q) * 13 + c]) *
                     static_cast<long double>(m.W_p1[static_cast<std::size_t>(c) * H + k]);
            }
            p_a1[k] = (v > 0.0L) ? v : 0.0L;
        }
        std::vector<long double> p_vec(H);
        for (int k = 0; k < H; ++k) {
            long double v = m.b_p2[k];
            for (int c = 0; c < H; ++c)
                v +=
                    p_a1[c] * static_cast<long double>(m.W_p2[static_cast<std::size_t>(c) * H + k]);
            p_vec[k] = (v > 0.0L) ? v : 0.0L;
        }

        long double logit = m.b_o2[0];
        for (int k = 0; k < H; ++k) {
            long double z = m.b_o1[k];
            const auto row_off = static_cast<std::size_t>(k) * (3 * H);
            for (int c = 0; c < H; ++c) {
                z += s_vec[c] * static_cast<long double>(m.W_o1[row_off + c]) +
                     p_vec[c] * static_cast<long double>(m.W_o1[row_off + H + c]) +
                     j_vec[c] * static_cast<long double>(m.W_o1[row_off + 2 * H + c]);
            }
            if (z > 0.0L) logit += z * static_cast<long double>(m.W_o2[k]);
        }
        mid_logit[q] = static_cast<double>(logit);
    }

    const auto cfg_2h = cuda::make_config(cuda::grid_dims(2 * H), cuda::block_dims<256>());
    const auto cfg_2 = cuda::make_config(cuda::grid_dims(2), cuda::block_dims<256>());

    auto run_once = [&]() {
        // 1. Sample & Join exact constant contributions c_sj = s*W_os^T + j*W_oj^T + b_o1.
        auto launch_lin = [&](const double* xl,
                              const double* xh,
                              const double* W,
                              const double* b,
                              double* zl,
                              double* zh,
                              double* al,
                              double* ah,
                              int rows,
                              int K_in) {
            const auto tot = static_cast<int64_t>(rows) * H;
            if (is_tc) {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    linear_smallk_ufp64_kernel,
                    xl,
                    xh,
                    W,
                    b,
                    zl,
                    zh,
                    al,
                    ah,
                    rows,
                    K_in,
                    H
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    linear_smallk_fp64_kernel<false>,
                    xl,
                    xh,
                    W,
                    b,
                    zl,
                    zh,
                    al,
                    ah,
                    rows,
                    K_in,
                    H
                );
            } else {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    linear_smallk_fp64_kernel<true>,
                    xl,
                    xh,
                    W,
                    b,
                    zl,
                    zh,
                    al,
                    ah,
                    rows,
                    K_in,
                    H
                );
            }
        };
        auto launch_bias_relu =
            [&](double* zl, double* zh, const double* b, double* al, double* ah, int rows) {
                const auto tot = static_cast<int64_t>(rows) * H;
                if (is_tc) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(tot),
                        add_bias_optional_relu_ufp64_kernel,
                        zl,
                        zh,
                        b,
                        al,
                        ah,
                        rows,
                        H
                    );
                } else if (is_unsound) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(tot),
                        add_bias_optional_relu_fp64_kernel<false>,
                        zl,
                        zh,
                        b,
                        al,
                        ah,
                        rows,
                        H
                    );
                } else {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(tot),
                        add_bias_optional_relu_fp64_kernel<true>,
                        zl,
                        zh,
                        b,
                        al,
                        ah,
                        rows,
                        H
                    );
                }
            };
        auto launch_pool = [&](const double* al,
                               const double* ah,
                               const int* off,
                               const int* cnt,
                               double* ol,
                               double* oh) {
            const auto tot = static_cast<int64_t>(Q) * H;
            if (is_tc) {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    mean_pool_ufp64_kernel,
                    al,
                    ah,
                    off,
                    cnt,
                    ol,
                    oh,
                    Q,
                    H
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    mean_pool_fp64_kernel<false>,
                    al,
                    ah,
                    off,
                    cnt,
                    ol,
                    oh,
                    Q,
                    H
                );
            } else {
                cuda::launch(
                    stream,
                    cuda::distribute<256>(tot),
                    mean_pool_fp64_kernel<true>,
                    al,
                    ah,
                    off,
                    cnt,
                    ol,
                    oh,
                    Q,
                    H
                );
            }
        };
        auto launch_relax =
            [&](const double* zl, const double* zh, double* ll, double* lu, double* mu) {
                if (is_tc) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(static_cast<int64_t>(H)),
                        compute_relu_relax_ufp64_kernel,
                        zl,
                        zh,
                        ll,
                        lu,
                        mu,
                        static_cast<int64_t>(H)
                    );
                } else if (is_unsound) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(static_cast<int64_t>(H)),
                        compute_relu_relax_fp64_kernel<false>,
                        zl,
                        zh,
                        ll,
                        lu,
                        mu,
                        static_cast<int64_t>(H)
                    );
                } else {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(static_cast<int64_t>(H)),
                        compute_relu_relax_fp64_kernel<true>,
                        zl,
                        zh,
                        ll,
                        lu,
                        mu,
                        static_cast<int64_t>(H)
                    );
                }
            };

        launch_lin(
            d_s_x.data(),
            d_s_x.data(),
            d_W_s1.data(),
            d_b_s1.data(),
            nullptr,
            nullptr,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_s,
            6
        );
        run_interval_gemm(
            method,
            blas.handle,
            stream,
            sc,
            M_s,
            H,
            H,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_W_s2.data(),
            d_absW_s2.data(),
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            false
        );
        launch_bias_relu(
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            d_b_s2.data(),
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_s
        );
        launch_pool(
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_s_off.data(),
            d_s_cnt.data(),
            d_s_lo.data(),
            d_s_hi.data()
        );

        launch_lin(
            d_j_x.data(),
            d_j_x.data(),
            d_W_j1.data(),
            d_b_j1.data(),
            nullptr,
            nullptr,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_j,
            6
        );
        run_interval_gemm(
            method,
            blas.handle,
            stream,
            sc,
            M_j,
            H,
            H,
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_W_j2.data(),
            d_absW_j2.data(),
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            false
        );
        launch_bias_relu(
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            d_b_j2.data(),
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            M_j
        );
        launch_pool(
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            d_j_off.data(),
            d_j_cnt.data(),
            d_j_lo.data(),
            d_j_hi.data()
        );

        run_interval_gemm(
            method,
            blas.handle,
            stream,
            sc,
            Q,
            H,
            H,
            d_s_lo.data(),
            d_s_hi.data(),
            d_W_os_T.data(),
            d_absW_os_T.data(),
            d_tmp1_lo.data(),
            d_tmp1_hi.data(),
            false
        );
        run_interval_gemm(
            method,
            blas.handle,
            stream,
            sc,
            Q,
            H,
            H,
            d_j_lo.data(),
            d_j_hi.data(),
            d_W_oj_T.data(),
            d_absW_oj_T.data(),
            d_tmp2_lo.data(),
            d_tmp2_hi.data(),
            false
        );
        launch_bias_relu(d_tmp1_lo.data(), d_tmp1_hi.data(), d_b_o1.data(), nullptr, nullptr, Q);
        if (is_tc) {
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(sz_q_h)),
                add_interval_ufp64_kernel,
                d_tmp1_lo.data(),
                d_tmp1_hi.data(),
                d_tmp2_lo.data(),
                d_tmp2_hi.data(),
                d_csj_lo.data(),
                d_csj_hi.data(),
                static_cast<int64_t>(sz_q_h)
            );
        } else if (is_unsound) {
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(sz_q_h)),
                add_interval_fp64_kernel<false>,
                d_tmp1_lo.data(),
                d_tmp1_hi.data(),
                d_tmp2_lo.data(),
                d_tmp2_hi.data(),
                d_csj_lo.data(),
                d_csj_hi.data(),
                static_cast<int64_t>(sz_q_h)
            );
        } else {
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(sz_q_h)),
                add_interval_fp64_kernel<true>,
                d_tmp1_lo.data(),
                d_tmp1_hi.data(),
                d_tmp2_lo.data(),
                d_tmp2_hi.data(),
                d_csj_lo.data(),
                d_csj_hi.data(),
                static_cast<int64_t>(sz_q_h)
            );
        }

        // Predicate Layer p1 exact interval bounds for all Q queries.
        launch_lin(
            d_p_x_lo.data(),
            d_p_x_hi.data(),
            d_W_p1.data(),
            d_b_p1.data(),
            d_zp1_lo.data(),
            d_zp1_hi.data(),
            nullptr,
            nullptr,
            Q,
            13
        );

        for (int q = 0; q < Q; ++q) {
            const double* q_zp1_lo = d_zp1_lo.data() + static_cast<std::size_t>(q) * H;
            const double* q_zp1_hi = d_zp1_hi.data() + static_cast<std::size_t>(q) * H;
            const double* q_csj_lo = d_csj_lo.data() + static_cast<std::size_t>(q) * H;
            const double* q_csj_hi = d_csj_hi.data() + static_cast<std::size_t>(q) * H;
            const double* q_xlo = d_p_x_lo.data() + static_cast<std::size_t>(q) * 13;
            const double* q_xhi = d_p_x_hi.data() + static_cast<std::size_t>(q) * 13;

            // Step A: ReLU p1 relaxation -> DeepPoly layer p2 bounds (4096 rows -> W_p1^T -> x).
            launch_relax(q_zp1_lo, q_zp1_hi, d_l1_l.data(), d_l1_u.data(), d_m1_u.data());
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(sz_2h_h)),
                init_signed_rows_kernel,
                d_W_p2_T.data(),
                d_b_p2.data(),
                d_b_p2.data(),
                d_A_lo.data(),
                d_A_hi.data(),
                d_b_lo.data(),
                H,
                1,
                H
            );
            if (is_tc) {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    concretize_smallk_w_box_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2 * H,
                    H,
                    13,
                    0
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    concretize_smallk_w_box_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2 * H,
                    H,
                    13,
                    0
                );
            } else {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    concretize_smallk_w_box_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2 * H,
                    H,
                    13,
                    0
                );
            }
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(H)),
                extract_signed_bounds_kernel,
                d_b_lo.data(),
                d_zp2_lo.data(),
                d_zp2_hi.data(),
                H
            );

            // Step B: Full DeepPoly out_mlp1 intermediate back-substitution
            // (4096 rows * W_p2^T [2048x2048] -> ReLU p1 -> W_p1^T -> x).
            launch_relax(
                d_zp2_lo.data(), d_zp2_hi.data(), d_l2_l.data(), d_l2_u.data(), d_m2_u.data()
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(sz_2h_h)),
                init_signed_rows_kernel,
                d_W_op.data(),
                q_csj_lo,
                q_csj_hi,
                d_A_lo.data(),
                d_A_hi.data(),
                d_b_lo.data(),
                H,
                1,
                H
            );
            if (is_tc) {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l2_l.data(),
                    d_l2_u.data(),
                    d_m2_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p2.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l2_l.data(),
                    d_l2_u.data(),
                    d_m2_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p2.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
            } else {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l2_l.data(),
                    d_l2_u.data(),
                    d_m2_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p2.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
            }

            run_interval_gemm(
                method,
                blas.handle,
                stream,
                sc,
                2 * H,
                H,
                H,
                d_A_lo.data(),
                d_A_hi.data(),
                d_W_p2_T.data(),
                d_absW_p2_T.data(),
                d_C_lo.data(),
                d_C_hi.data(),
                false
            );

            if (is_tc) {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_ufp64_kernel,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_ufp64_kernel,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    concretize_smallk_w_box_ufp64_kernel,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2 * H,
                    H,
                    13,
                    0
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_fp64_kernel<false>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_fp64_kernel<false>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    concretize_smallk_w_box_fp64_kernel<false>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2 * H,
                    H,
                    13,
                    0
                );
            } else {
                cuda::launch(
                    stream,
                    cfg_2h,
                    relu_backsub_indexed_fp64_kernel<true>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2 * H,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    bias_accum_fp64_kernel<true>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2 * H,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2h,
                    concretize_smallk_w_box_fp64_kernel<true>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2 * H,
                    H,
                    13,
                    0
                );
            }
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(H)),
                extract_signed_bounds_kernel,
                d_b_lo.data(),
                d_zo1_lo.data(),
                d_zo1_hi.data(),
                H
            );

            // Step C: Final output head out_mlp2 full DeepPoly back-substitution (2 rows).
            launch_relax(
                d_zo1_lo.data(), d_zo1_hi.data(), d_lo1_l.data(), d_lo1_u.data(), d_mo1_u.data()
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(2 * H)),
                init_signed_rows_kernel,
                d_W_o2.data(),
                d_b_o2.data(),
                d_b_o2.data(),
                d_A_lo.data(),
                d_A_hi.data(),
                d_b_lo.data(),
                1,
                1,
                H
            );
            if (is_tc) {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_lo1_l.data(),
                    d_lo1_u.data(),
                    d_mo1_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    concretize_interval_vec_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    H,
                    0,
                    q_csj_lo,
                    q_csj_hi,
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_lo1_l.data(),
                    d_lo1_u.data(),
                    d_mo1_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    concretize_interval_vec_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    H,
                    0,
                    q_csj_lo,
                    q_csj_hi,
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
            } else {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_lo1_l.data(),
                    d_lo1_u.data(),
                    d_mo1_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    concretize_interval_vec_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    H,
                    0,
                    q_csj_lo,
                    q_csj_hi,
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
            }

            run_interval_gemm(
                method,
                blas.handle,
                stream,
                sc,
                2,
                H,
                H,
                d_A_lo.data(),
                d_A_hi.data(),
                d_W_op.data(),
                d_absW_op.data(),
                d_C_lo.data(),
                d_C_hi.data(),
                false
            );
            if (is_tc) {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_ufp64_kernel,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_l2_l.data(),
                    d_l2_u.data(),
                    d_m2_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    bias_accum_ufp64_kernel,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_b_p2.data(),
                    d_b_lo.data(),
                    2,
                    H
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_fp64_kernel<false>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_l2_l.data(),
                    d_l2_u.data(),
                    d_m2_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    bias_accum_fp64_kernel<false>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_b_p2.data(),
                    d_b_lo.data(),
                    2,
                    H
                );
            } else {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_fp64_kernel<true>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_l2_l.data(),
                    d_l2_u.data(),
                    d_m2_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    bias_accum_fp64_kernel<true>,
                    d_C_lo.data(),
                    d_C_hi.data(),
                    d_b_p2.data(),
                    d_b_lo.data(),
                    2,
                    H
                );
            }

            run_interval_gemm(
                method,
                blas.handle,
                stream,
                sc,
                2,
                H,
                H,
                d_C_lo.data(),
                d_C_hi.data(),
                d_W_p2_T.data(),
                d_absW_p2_T.data(),
                d_A_lo.data(),
                d_A_hi.data(),
                false
            );
            if (is_tc) {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    bias_accum_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    concretize_smallk_w_box_ufp64_kernel,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2,
                    H,
                    13,
                    0
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    bias_accum_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    concretize_smallk_w_box_fp64_kernel<false>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2,
                    H,
                    13,
                    0
                );
            } else {
                cuda::launch(
                    stream,
                    cfg_2,
                    relu_backsub_indexed_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_l1_l.data(),
                    d_l1_u.data(),
                    d_m1_u.data(),
                    d_b_lo.data(),
                    2,
                    H,
                    0
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    bias_accum_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_b_p1.data(),
                    d_b_lo.data(),
                    2,
                    H
                );
                cuda::launch(
                    stream,
                    cfg_2,
                    concretize_smallk_w_box_fp64_kernel<true>,
                    d_A_lo.data(),
                    d_A_hi.data(),
                    d_W_p1.data(),
                    q_xlo,
                    q_xhi,
                    d_b_lo.data(),
                    2,
                    H,
                    13,
                    0
                );
            }
            cuda::launch(
                stream,
                cuda::distribute<256>(1),
                extract_signed_bounds_kernel,
                d_b_lo.data(),
                d_out_lo.data() + q,
                d_out_hi.data() + q,
                1
            );
        }
    };

    run_once();
    std::vector<double> h_ll(Q), h_lh(Q);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out_lo.data(), static_cast<std::size_t>(Q)},
        cuda::std::span<double>{h_ll}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out_hi.data(), static_cast<std::size_t>(Q)},
        cuda::std::span<double>{h_lh}
    );
    stream.sync();

    int64_t verified = 0;
    int64_t sound_viol = 0;
    int64_t false_verif = 0;
    double sig_width_sum = 0.0;
    for (int q = 0; q < Q; ++q) {
        const bool ok = (h_ll[q] > qb.logit_lo_req[q]) && (h_lh[q] < qb.logit_hi_req[q]);
        if (ok) ++verified;
        if (h_ll[q] > mid_logit[q] + 1e-12 || h_lh[q] < mid_logit[q] - 1e-12) ++sound_viol;
        if (ok && (mid_logit[q] <= qb.logit_lo_req[q] || mid_logit[q] >= qb.logit_hi_req[q])) {
            ++false_verif;
        }
        const double sl = 1.0 / (1.0 + std::exp(-h_ll[q]));
        const double su = 1.0 / (1.0 + std::exp(-h_lh[q]));
        sig_width_sum += (su - sl);
    }

    auto& ver_s = state.add_summary("Verified");
    ver_s.set_string("short_name", "Verified");
    ver_s.set_int64("value", verified);
    auto& tot_s = state.add_summary("Total");
    tot_s.set_string("short_name", "Total");
    tot_s.set_int64("value", Q);
    auto& fv_s = state.add_summary("FalseVerif");
    fv_s.set_string("short_name", "FalseVerif");
    fv_s.set_int64("value", false_verif);
    auto& sv_s = state.add_summary("SoundViol");
    sv_s.set_string("short_name", "SoundViol");
    sv_s.set_int64("value", sound_viol);
    auto& gap_s = state.add_summary("MeanGap");
    gap_s.set_string("short_name", "MeanGap");
    gap_s.set_float64("value", sig_width_sum / static_cast<double>(Q));

    state.exec(nvbench::exec_tag::sync, [&](nvbench::launch&) {
        run_once();
        stream.sync();
    });
}

// ============================================================================
// Benchmark 3: IllCond_Soundness (Calibrated BaB leaf soundness stress test)
// ============================================================================

void run_illcond_soundness(nvbench::state& state, const std::string& method) {
    const auto& prob = get_illcond_problem();
    constexpr int M = IllCondProblem::kM;
    constexpr int W = IllCondProblem::kW;
    const auto mw = static_cast<std::size_t>(M) * W;
    const bool is_tc = (method == "Exact_TC_uFP64_Intv");
    const bool is_unsound = (method == "cuBLAS_FP64_Unsound");

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    cublas_guard blas;
    check_cublas(cublasSetStream(blas.handle, stream.get()), "cublasSetStream");

    auto upload_d = [&](const std::vector<double>& h) {
        auto buf = cuda::make_buffer<double>(stream, pool, h.size(), cuda::no_init);
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{h}, cuda::std::span<double>{buf.data(), h.size()}
        );
        return buf;
    };

    std::vector<cuda::device_buffer<double>> d_W;
    std::vector<cuda::device_buffer<double>> d_absW;
    std::vector<cuda::device_buffer<double>> d_bias;
    std::vector<cuda::device_buffer<double>> d_lam_l;
    std::vector<cuda::device_buffer<double>> d_lam_u;
    std::vector<cuda::device_buffer<double>> d_mu_u;
    for (int l = 0; l < IllCondProblem::kLayers; ++l) {
        d_W.push_back(upload_d(prob.weights[l]));
        d_absW.push_back(upload_d(prob.abs_weights[l]));
        d_bias.push_back(upload_d(prob.biases[l]));
        if (l < IllCondProblem::kLayers - 1) {
            d_lam_l.push_back(upload_d(prob.lam_l[l]));
            d_lam_u.push_back(upload_d(prob.lam_u[l]));
            d_mu_u.push_back(upload_d(prob.mu_u[l]));
        }
    }
    auto d_spec_A = upload_d(prob.spec_A);
    auto d_spec_b = upload_d(prob.spec_b);
    auto d_x_lo = upload_d(prob.x_lo);
    auto d_x_hi = upload_d(prob.x_hi);

    auto mkbuf = [&](std::size_t n) {
        return cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    };
    auto d_Al = mkbuf(mw);
    auto d_Au = mkbuf(mw);
    auto d_Cl = mkbuf(mw);
    auto d_Cu = mkbuf(mw);
    auto d_blo = mkbuf(M);
    IntervalGemmScratch sc(dev, stream, M, W, W, mw, mw);

    const auto cfg_rows = cuda::make_config(cuda::grid_dims(M), cuda::block_dims<256>());

    auto run_once = [&]() {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_spec_A.data(), mw},
            cuda::std::span<double>{d_Al.data(), mw}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_spec_A.data(), mw},
            cuda::std::span<double>{d_Au.data(), mw}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_spec_b.data(), M},
            cuda::std::span<double>{d_blo.data(), M}
        );

        for (int l = IllCondProblem::kLayers - 1; l >= 0; --l) {
            if (is_tc) {
                cuda::launch(
                    stream,
                    cfg_rows,
                    bias_accum_ufp64_kernel,
                    d_Al.data(),
                    d_Au.data(),
                    d_bias[l].data(),
                    d_blo.data(),
                    M,
                    W
                );
            } else if (is_unsound) {
                cuda::launch(
                    stream,
                    cfg_rows,
                    bias_accum_fp64_kernel<false>,
                    d_Al.data(),
                    d_Au.data(),
                    d_bias[l].data(),
                    d_blo.data(),
                    M,
                    W
                );
            } else {
                cuda::launch(
                    stream,
                    cfg_rows,
                    bias_accum_fp64_kernel<true>,
                    d_Al.data(),
                    d_Au.data(),
                    d_bias[l].data(),
                    d_blo.data(),
                    M,
                    W
                );
            }
            const bool exact_in = (l == IllCondProblem::kLayers - 1);
            run_interval_gemm(
                method,
                blas.handle,
                stream,
                sc,
                M,
                W,
                W,
                d_Al.data(),
                d_Au.data(),
                d_W[l].data(),
                d_absW[l].data(),
                d_Cl.data(),
                d_Cu.data(),
                exact_in
            );
            if (l > 0) {
                if (is_tc) {
                    cuda::launch(
                        stream,
                        cfg_rows,
                        relu_backsub_indexed_ufp64_kernel,
                        d_Cl.data(),
                        d_Cu.data(),
                        d_lam_l[l - 1].data(),
                        d_lam_u[l - 1].data(),
                        d_mu_u[l - 1].data(),
                        d_blo.data(),
                        M,
                        W,
                        0
                    );
                } else if (is_unsound) {
                    cuda::launch(
                        stream,
                        cfg_rows,
                        relu_backsub_indexed_fp64_kernel<false>,
                        d_Cl.data(),
                        d_Cu.data(),
                        d_lam_l[l - 1].data(),
                        d_lam_u[l - 1].data(),
                        d_mu_u[l - 1].data(),
                        d_blo.data(),
                        M,
                        W,
                        0
                    );
                } else {
                    cuda::launch(
                        stream,
                        cfg_rows,
                        relu_backsub_indexed_fp64_kernel<true>,
                        d_Cl.data(),
                        d_Cu.data(),
                        d_lam_l[l - 1].data(),
                        d_lam_u[l - 1].data(),
                        d_mu_u[l - 1].data(),
                        d_blo.data(),
                        M,
                        W,
                        0
                    );
                }
            }
            std::swap(d_Al, d_Cl);
            std::swap(d_Au, d_Cu);
        }

        if (is_tc) {
            cuda::launch(
                stream,
                cfg_rows,
                concretize_interval_vec_ufp64_kernel,
                d_Al.data(),
                d_Au.data(),
                W,
                0,
                d_x_lo.data(),
                d_x_hi.data(),
                d_blo.data(),
                M,
                W,
                0
            );
        } else if (is_unsound) {
            cuda::launch(
                stream,
                cfg_rows,
                concretize_interval_vec_fp64_kernel<false>,
                d_Al.data(),
                d_Au.data(),
                W,
                0,
                d_x_lo.data(),
                d_x_hi.data(),
                d_blo.data(),
                M,
                W,
                0
            );
        } else {
            cuda::launch(
                stream,
                cfg_rows,
                concretize_interval_vec_fp64_kernel<true>,
                d_Al.data(),
                d_Au.data(),
                W,
                0,
                d_x_lo.data(),
                d_x_hi.data(),
                d_blo.data(),
                M,
                W,
                0
            );
        }
    };

    run_once();
    std::vector<double> h_ylb(M);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_blo.data(), M}, cuda::std::span<double>{h_ylb}
    );
    stream.sync();

    int64_t verified = 0;
    int64_t sound_viol = 0;
    int64_t false_verif = 0;
    double gap_sum = 0.0;
    for (int i = 0; i < M; ++i) {
        if (h_ylb[i] > 0.0) ++verified;
        if (h_ylb[i] > prob.exact_fx0[i]) ++sound_viol;
        if (h_ylb[i] > 0.0 && prob.exact_fx0[i] <= 0.0) ++false_verif;
        gap_sum += (prob.exact_fx0[i] - h_ylb[i]);
    }

    auto& ver_s = state.add_summary("Verified");
    ver_s.set_string("short_name", "Verified");
    ver_s.set_int64("value", verified);
    auto& tot_s = state.add_summary("Total");
    tot_s.set_string("short_name", "Total");
    tot_s.set_int64("value", M / 2);
    auto& fv_s = state.add_summary("FalseVerif");
    fv_s.set_string("short_name", "FalseVerif");
    fv_s.set_int64("value", false_verif);
    auto& sv_s = state.add_summary("SoundViol");
    sv_s.set_string("short_name", "SoundViol");
    sv_s.set_int64("value", sound_viol);
    auto& gap_s = state.add_summary("MeanGap");
    gap_s.set_string("short_name", "MeanGap");
    gap_s.set_float64("value", gap_sum / static_cast<double>(M));

    state.exec(nvbench::exec_tag::sync, [&](nvbench::launch&) {
        run_once();
        stream.sync();
    });
}

void bench_nn_verify(nvbench::state& state) {
    const std::string workload = state.get_string("Workload");
    const std::string method = state.get_string("Method");
    if (workload == "MSCN_2048d_BaB2048") {
        run_mscn_bab2048(state, method);
    } else if (workload == "MSCN_2048d_DeepPoly") {
        run_mscn_deeppoly(state, method);
    } else {
        run_illcond_soundness(state, method);
    }
}

NVBENCH_BENCH(bench_nn_verify)
    .set_name("bench_nn_verify")
    .add_string_axis("Workload", {"MSCN_2048d_BaB2048", "MSCN_2048d_DeepPoly", "IllCond_Soundness"})
    .add_string_axis(
        "Method",
        {"Exact_TC_uFP64_Intv", "GPUPoly_Scalar_FP64", "Rump_cuBLAS_FP64", "cuBLAS_FP64_Unsound"}
    );

}  // namespace
