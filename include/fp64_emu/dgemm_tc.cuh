#ifndef FP64_EMU_DGEMM_TC_CUH
#define FP64_EMU_DGEMM_TC_CUH

// Exact Banded Tensor-Core + uFP64 DGEMM for NVIDIA GPUs (sm_80+).
//
// Provides 100% bit-reproducible, zero-FP64-SASS exact Tensor-Core DGEMM entry points:
//
//   - gemm_exact_tc: Exact fl(A * B) (correctly rounded to nearest-even IEEE-754 double,
//     0 ULP across ties, subnormals, and catastrophic cancellation when alpha == 1 and beta == 0),
//     using exact 148-bit CRT reconstruction on the single-band hot path, a sound running
//     directed-upward DD error certificate, and a warp-cooperative 138-limb exact Kulisch
//     superaccumulator fallback for any multi-band or outlier cell whose error bound could cross
//     a rounding midpoint. When alpha != 1 or beta != 0, C = fma(beta, C, mul(fl(A * B), alpha))
//     incurs those extra IEEE-754 roundings, and alpha == 0 with a non-finite product gives NaN.
//   - gemm_exact_kulisch_ref: Standalone exact Kulisch GPU reference for fl(A * B).

#include <fp64_emu/detail/dgemm_tc/crt.cuh>
#include <fp64_emu/detail/dgemm_tc/kulisch.cuh>
#include <fp64_emu/detail/dgemm_tc/launch.cuh>
#include <fp64_emu/detail/dgemm_tc/quantize.cuh>
#include <fp64_emu/detail/dgemm_tc/reconstruct.cuh>
#include <fp64_emu/detail/dgemm_tc/workspace.cuh>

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

// Exact fl(A * B) Tensor-Core DGEMM: exact 148-bit CRT on single-band hot path plus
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

// Fused exact directed-rounding interval Tensor-Core DGEMM: computes BOTH exact fl_RD(A * B)
// (into d_c_lo, if non-null) and exact fl_RU(A * B) (into d_c_hi, if non-null) in a single
// Tensor-Core GEMM pass with zero FP64 SASS and 0-ULP certified exactness.
template <bool TransB = false>
inline void gemm_exact_tc_interval(
    cublasHandle_t cublas_handle,
    workspace& work,
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_c_lo,
    double* d_c_hi,
    int M,
    int N,
    int K
) {
    detail::launch_banded_tc_gemm<TransB, true, true>(
        cublas_handle, work, stream, d_a, d_b, d_c_lo, M, N, K, 1.0, 0.0, d_c_hi
    );
}

template <bool TransB = false>
inline void gemm_exact_tc_interval(
    cublasHandle_t cublas_handle,
    workspace& work,
    cuda::stream_ref stream,
    cuda::std::span<const double> a,
    cuda::std::span<const double> b,
    cuda::std::span<double> c_lo,
    cuda::std::span<double> c_hi,
    int M,
    int N,
    int K
) {
    if (!c_lo.empty()) detail::validate_gemm_spans(a.size(), b.size(), c_lo.size(), M, N, K);
    if (!c_hi.empty()) detail::validate_gemm_spans(a.size(), b.size(), c_hi.size(), M, N, K);
    gemm_exact_tc_interval<TransB>(
        cublas_handle,
        work,
        stream,
        a.data(),
        b.data(),
        c_lo.empty() ? nullptr : c_lo.data(),
        c_hi.empty() ? nullptr : c_hi.data(),
        M,
        N,
        K
    );
}

// Sound outward-rounded interval Tensor-Core DGEMM: returns exact [fl_RD, fl_RU] whenever
// certified and falls back to a provably sound 1-ULP enclosure [prev(s), next(s)] when
// `cell_err <= 0.25 * ulp_down(s)` (only invoking exact Kulisch under genuine cancellation).
template <bool TransB = false>
inline void gemm_sound_tc_interval(
    cublasHandle_t cublas_handle,
    workspace& work,
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_c_lo,
    double* d_c_hi,
    int M,
    int N,
    int K
) {
    detail::launch_banded_tc_gemm<TransB, true, true, true>(
        cublas_handle, work, stream, d_a, d_b, d_c_lo, M, N, K, 1.0, 0.0, d_c_hi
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
        detail::exact_kulisch_gemm_kernel<TransB, false>,
        d_a,
        d_b,
        d_c,
        static_cast<double*>(nullptr),
        M,
        N,
        K
    );
}

// Standalone exact Kulisch GPU reference for [fl_RD(A * B), fl_RU(A * B)] (0 ULP on all inputs).
template <bool TransB = false>
inline void gemm_exact_kulisch_interval_ref(
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_c_lo,
    double* d_c_hi,
    int M,
    int N,
    int K
) {
    if (M <= 0 || N <= 0) return;
    const int64_t total = static_cast<int64_t>(M) * static_cast<int64_t>(N);
    if (K <= 0) {
        if (d_c_lo != nullptr) {
            cuda::fill_bytes(
                stream, cuda::std::span<double>{d_c_lo, static_cast<std::size_t>(total)}, 0
            );
        }
        if (d_c_hi != nullptr) {
            cuda::fill_bytes(
                stream, cuda::std::span<double>{d_c_hi, static_cast<std::size_t>(total)}, 0
            );
        }
        return;
    }
    constexpr int kWarpsPerBlock = 8;
    const int blocks = static_cast<int>((total + kWarpsPerBlock - 1) / kWarpsPerBlock);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<256>()),
        detail::exact_kulisch_gemm_kernel<TransB, true>,
        d_a,
        d_b,
        d_c_lo,
        d_c_hi,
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
