#ifndef FP64_EMU_EXPERIMENTAL_DGEMM_TC_GRADE_A_CUH
#define FP64_EMU_EXPERIMENTAL_DGEMM_TC_GRADE_A_CUH

// Experimental non-exact Demmel et al. (arXiv:2609.12307) Grade-A componentwise mode
// (|C - AB| <= f(n) * eps * |A||B|), bit-reproducible across runs with zero FP64 SASS.
// For exact fl(A * B), use fp64_emu::dgemm_tc::gemm_exact_tc in <fp64_emu/dgemm_tc.cuh>.

#include <fp64_emu/dgemm_tc.cuh>

namespace fp64_emu::dgemm_tc {

#if defined(__CUDACC__) || defined(__CUDA__)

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

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace fp64_emu::dgemm_tc

#endif  // FP64_EMU_EXPERIMENTAL_DGEMM_TC_GRADE_A_CUH
