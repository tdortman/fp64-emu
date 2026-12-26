#ifndef FP64_EMU_DGEMM_TC_CUH
#define FP64_EMU_DGEMM_TC_CUH

// Exact and Grade-A Banded Tensor-Core + uFP64 DGEMM for Blackwell (sm_120).
//
// Provides two 100% bit-reproducible, zero-FP64-SASS Tensor-Core DGEMM entry points:
//
//   - gemm_exact_tc (primary): Exact fl(A * B) (correctly rounded to nearest-even IEEE-754 double,
//     0 ULP across ties, subnormals, and catastrophic cancellation), using exact 148-bit CRT
//     reconstruction on the single-band hot path, a rigorous DD error certificate, and a
//     warp-cooperative 138-limb exact Kulisch superaccumulator fallback for any multi-band or
//     outlier cell whose error bound could cross a rounding midpoint.
//   - gemm_grade_a: Explicit non-exact Demmel et al. (arXiv:2609.12307) Grade-A componentwise mode
//     (|C - AB| <= f(n) * eps * |A||B|), bit-reproducible across runs (inline outliers sorted by
//     ascending k to match the CSR path), using exact 148-bit CRT reconstruction on the single-band
//     hot path and 106-bit ufp64_pure double-double accumulation across multiple bands / outliers.
//   - gemm_exact_kulisch_ref: Standalone exact Kulisch GPU reference for fl(A * B).

#include "detail/dgemm_tc/crt.cuh"
#include "detail/dgemm_tc/kulisch.cuh"
#include "detail/dgemm_tc/launch.cuh"
#include "detail/dgemm_tc/quantize.cuh"
#include "detail/dgemm_tc/reconstruct.cuh"
#include "detail/dgemm_tc/workspace.cuh"

#include <cuda/algorithm>
#include <cuda/launch>
#include <cuda/std/span>
#include <cuda/stream>

#include <cstddef>
#include <stdexcept>

namespace fp64_emu::dgemm_tc {

#if defined(__CUDACC__) || defined(__CUDA__)

namespace detail {

inline void validate_gemm_spans(
    std::size_t a_size,
    std::size_t b_size,
    std::size_t c_size,
    int M,
    int N,
    int K
) {
    if (M <= 0 || N <= 0) return;
    const auto need_a = K > 0 ? static_cast<std::size_t>(M) * static_cast<std::size_t>(K) : 0u;
    const auto need_b = K > 0 ? static_cast<std::size_t>(K) * static_cast<std::size_t>(N) : 0u;
    const auto need_c = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
    if (a_size < need_a || b_size < need_b || c_size < need_c) {
        throw std::invalid_argument("fp64_emu::dgemm_tc span smaller than matrix dimensions");
    }
}

}  // namespace detail

// Computes row-major C[M x N] = alpha * op(A, B) + beta * C with Demmel Grade-A accuracy and
// 100% bit-reproducibility (zero FP64 SASS):
//   TransB == false: A[M x K] * B[K x N]
//   TransB == true : A[M x K] * B[N x K]^T
template <bool TransB = false>
inline void gemm_grade_a(
    cublasHandle_t cublas_handle,
    workspace& work,
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_c,
    int M,
    int N,
    int K,
    double alpha = 1.0,
    double beta = 0.0
) {
    detail::launch_banded_tc_gemm<TransB, false>(
        cublas_handle, work, stream, d_a, d_b, d_c, M, N, K, alpha, beta
    );
}

template <bool TransB = false>
inline void gemm_grade_a(
    cublasHandle_t cublas_handle,
    workspace& work,
    cuda::stream_ref stream,
    cuda::std::span<const double> a,
    cuda::std::span<const double> b,
    cuda::std::span<double> c,
    int M,
    int N,
    int K,
    double alpha = 1.0,
    double beta = 0.0
) {
    detail::validate_gemm_spans(a.size(), b.size(), c.size(), M, N, K);
    gemm_grade_a<TransB>(
        cublas_handle, work, stream, a.data(), b.data(), c.data(), M, N, K, alpha, beta
    );
}

// Prototype exact fl(A * B) Tensor-Core DGEMM: exact 148-bit CRT on single-band hot path plus
// rigorous DD error certificate and exact Kulisch superaccumulator fallback for flagged cells.
template <bool TransB = false>
inline void gemm_exact_tc(
    cublasHandle_t cublas_handle,
    workspace& work,
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_c,
    int M,
    int N,
    int K,
    double alpha = 1.0,
    double beta = 0.0
) {
    detail::launch_banded_tc_gemm<TransB, true>(
        cublas_handle, work, stream, d_a, d_b, d_c, M, N, K, alpha, beta
    );
}

template <bool TransB = false>
inline void gemm_exact_tc(
    cublasHandle_t cublas_handle,
    workspace& work,
    cuda::stream_ref stream,
    cuda::std::span<const double> a,
    cuda::std::span<const double> b,
    cuda::std::span<double> c,
    int M,
    int N,
    int K,
    double alpha = 1.0,
    double beta = 0.0
) {
    detail::validate_gemm_spans(a.size(), b.size(), c.size(), M, N, K);
    gemm_exact_tc<TransB>(
        cublas_handle, work, stream, a.data(), b.data(), c.data(), M, N, K, alpha, beta
    );
}

// Standalone exact Kulisch GPU reference for fl(A * B) (0 ULP on all finite/special inputs).
template <bool TransB = false>
inline void gemm_exact_kulisch_ref(
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_c,
    int M,
    int N,
    int K
) {
    if (M <= 0 || N <= 0) return;
    const int64_t total = static_cast<int64_t>(M) * static_cast<int64_t>(N);
    if (K <= 0) {
        cuda::fill_bytes(stream, cuda::std::span<double>{d_c, static_cast<std::size_t>(total)}, 0);
        return;
    }
    constexpr int kWarpsPerBlock = 8;
    const int blocks = static_cast<int>((total + kWarpsPerBlock - 1) / kWarpsPerBlock);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<256>()),
        detail::exact_kulisch_gemm_kernel<TransB>,
        d_a,
        d_b,
        d_c,
        M,
        N,
        K
    );
}

template <bool TransB = false>
inline void gemm_exact_kulisch_ref(
    cuda::stream_ref stream,
    cuda::std::span<const double> a,
    cuda::std::span<const double> b,
    cuda::std::span<double> c,
    int M,
    int N,
    int K
) {
    detail::validate_gemm_spans(a.size(), b.size(), c.size(), M, N, K);
    gemm_exact_kulisch_ref<TransB>(stream, a.data(), b.data(), c.data(), M, N, K);
}

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace fp64_emu::dgemm_tc

#endif  // FP64_EMU_DGEMM_TC_CUH
