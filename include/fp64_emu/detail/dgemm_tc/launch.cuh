#ifndef FP64_EMU_DETAIL_DGEMM_TC_LAUNCH_CUH
#define FP64_EMU_DETAIL_DGEMM_TC_LAUNCH_CUH

#include <fp64_emu/detail/dgemm_tc/crt.cuh>
#include <fp64_emu/detail/dgemm_tc/kulisch.cuh>
#include <fp64_emu/detail/dgemm_tc/quantize.cuh>
#include <fp64_emu/detail/dgemm_tc/reconstruct.cuh>
#include <fp64_emu/detail/dgemm_tc/workspace.cuh>

#include <cub/device/device_reduce.cuh>
#include <cub/device/device_scan.cuh>
#include <cuda/algorithm>
#include <cuda/launch>
#include <cuda/std/span>
#include <cuda/stream>

#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <limits>
#include <vector>

#if defined(__CUDACC__) || defined(__CUDA__)

namespace fp64_emu::dgemm_tc::detail {

// Restores the caller's CUDA current device around cuBLAS calls tied to a device context.
class scoped_device_guard {
   private:
    int prev_device_ = 0;
    bool switched_ = false;

   public:
    explicit scoped_device_guard(int target_device) {
        if (cudaGetDevice(&prev_device_) == cudaSuccess && prev_device_ != target_device) {
            if (cudaSetDevice(target_device) == cudaSuccess) {
                switched_ = true;
            }
        }
    }
    ~scoped_device_guard() {
        if (switched_) {
            (void)cudaSetDevice(prev_device_);
        }
    }
    scoped_device_guard(const scoped_device_guard&) = delete;
    scoped_device_guard& operator=(const scoped_device_guard&) = delete;
};

template <bool TransB, bool ExactMode, bool IntervalOut = false, bool SoundInterval = false>
inline void launch_banded_tc_gemm(
    cublasHandle_t cublas_handle,
    workspace& work,
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_c,
    int M,
    int N,
    int K,
    double alpha,
    double beta,
    double* d_c_hi = nullptr
) {
    if (M <= 0 || N <= 0) return;
    if (K <= 0) {
        const std::size_t total = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
        if constexpr (IntervalOut) {
            if (d_c != nullptr) {
                cuda::fill_bytes(stream, cuda::std::span<double>{d_c, total}, 0);
            }
            if (d_c_hi != nullptr) {
                cuda::fill_bytes(stream, cuda::std::span<double>{d_c_hi, total}, 0);
            }
            return;
        }
        if (beta == 0.0) {
            cuda::fill_bytes(stream, cuda::std::span<double>{d_c, total}, 0);
        } else {
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(total)),
                detail::scale_matrix_beta_kernel,
                d_c,
                static_cast<int64_t>(total),
                beta
            );
        }
        return;
    }

    work.ensure(stream, M, N, K);
    if constexpr (ExactMode) {
        work.ensure_exact(stream, M, N);
        cuda::fill_bytes(stream, cuda::std::span<int>{work.exact_fallback_count.data(), 1u}, 0);
    }
    auto pool = cuda::device_default_memory_pool(work.device);
    auto cub_env = cuda::std::execution::env{stream, pool};
    const bool is_symmetric_aa = TransB && (d_a == d_b) && (M == N);
    const bool sym_single_strip = is_symmetric_aa && (M <= kMaxStripRows);
    const bool sym_out = is_symmetric_aa && (beta == 0.0);

    // Stage 1: Exact power-of-2 column balancing along K (100% coalesced).
    {
        const int k_blocks = (K + 255) / 256;
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims(k_blocks), cuda::block_dims<256>()),
            detail::fill_int32_kernel,
            work.col_max_exp_a.data(),
            K,
            kEmptyExponent
        );
        const int a_stripes = std::max(1, std::min(32, (M + 31) / 32));
        cuda::launch(
            stream,
            cuda::make_config(
                cuda::grid_dims(
                    dim3(static_cast<unsigned>(k_blocks), static_cast<unsigned>(a_stripes), 1u)
                ),
                cuda::block_dims<256>()
            ),
            detail::column_max_exponent_kernel,
            d_a,
            M,
            K,
            work.col_max_exp_a.data()
        );
        if constexpr (TransB) {
            if (is_symmetric_aa) {
                cuda::launch(
                    stream,
                    cuda::make_config(cuda::grid_dims(k_blocks), cuda::block_dims<256>()),
                    detail::combine_column_scales_kernel,
                    K,
                    work.col_max_exp_a.data(),
                    work.col_max_exp_a.data(),
                    work.column_shift.data(),
                    work.balanced_exponent.data()
                );
            } else {
                cuda::launch(
                    stream,
                    cuda::make_config(cuda::grid_dims(k_blocks), cuda::block_dims<256>()),
                    detail::fill_int32_kernel,
                    work.col_max_exp_b.data(),
                    K,
                    kEmptyExponent
                );
                const int b_stripes = std::max(1, std::min(32, (N + 31) / 32));
                cuda::launch(
                    stream,
                    cuda::make_config(
                        cuda::grid_dims(dim3(
                            static_cast<unsigned>(k_blocks), static_cast<unsigned>(b_stripes), 1u
                        )),
                        cuda::block_dims<256>()
                    ),
                    detail::column_max_exponent_kernel,
                    d_b,
                    N,
                    K,
                    work.col_max_exp_b.data()
                );
                cuda::launch(
                    stream,
                    cuda::make_config(cuda::grid_dims(k_blocks), cuda::block_dims<256>()),
                    detail::combine_column_scales_kernel,
                    K,
                    work.col_max_exp_a.data(),
                    work.col_max_exp_b.data(),
                    work.column_shift.data(),
                    work.balanced_exponent.data()
                );
            }
        } else {
            cuda::launch(
                stream,
                cuda::make_config(cuda::grid_dims(K), cuda::block_dims<256>()),
                detail::column_scales_from_b_rows_kernel,
                d_b,
                N,
                K,
                work.col_max_exp_a.data(),
                work.column_shift.data(),
                work.balanced_exponent.data()
            );
        }
    }

    // Read K balanced exponents (only 2*K bytes, e.g. 8 KB at K=4096) to partition K into bands.
    std::vector<int16_t> host_balanced_exp(static_cast<std::size_t>(K));
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int16_t>{work.balanced_exponent.data(), static_cast<std::size_t>(K)},
        cuda::std::span<int16_t>{host_balanced_exp}
    );
    stream.sync();

    int e_min = std::numeric_limits<int>::max();
    int e_max = std::numeric_limits<int>::min();
    int empty_count = 0;
    int nonfin_count = 0;
    for (int k = 0; k < K; ++k) {
        const int e = static_cast<int>(host_balanced_exp[static_cast<std::size_t>(k)]);
        if (e == kEmptyExponent) {
            ++empty_count;
        } else if (e == kNonFiniteColExp) {
            ++nonfin_count;
        } else {
            if (e < e_min) e_min = e;
            if (e > e_max) e_max = e;
        }
    }

    // All K columns are finite and contribute exact 0.0 (at least one of A[:,k] or B[k,:] is 0).
    if (e_min > e_max && nonfin_count == 0 && (IntervalOut || std::isfinite(alpha))) {
        const std::size_t total = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
        if constexpr (IntervalOut) {
            if (d_c != nullptr) {
                cuda::fill_bytes(stream, cuda::std::span<double>{d_c, total}, 0);
            }
            if (d_c_hi != nullptr) {
                cuda::fill_bytes(stream, cuda::std::span<double>{d_c_hi, total}, 0);
            }
        } else if (beta == 0.0) {
            cuda::fill_bytes(stream, cuda::std::span<double>{d_c, total}, 0);
        } else {
            cuda::launch(
                stream,
                cuda::distribute<256>(static_cast<int64_t>(total)),
                detail::scale_matrix_beta_kernel,
                d_c,
                static_cast<int64_t>(total),
                beta
            );
        }
        return;
    }

    struct Band {
        int offset;
        int len;
        bool identity;
    };
    std::vector<Band> bands;
    std::vector<int> h_band_k;

    if (empty_count == 0 && nonfin_count == 0 && (e_max - e_min) <= kBandWidth &&
        K <= kMaxBandColumns) {
        bands.push_back({0, K, true});
    } else if (e_min > e_max && nonfin_count == 0) {
        // Non-finite alpha with all-zero finite columns: keep a single minimal pass for NaN.
        bands.push_back({0, 1, true});
    } else {
        // Skip finite all-zero columns (kEmptyExponent) so unshifted B values in dead A columns
        // never pollute nu[j] and trigger spurious B-outliers. Sort active finite K indices
        // descending by e_bal[k] and greedily group into minimal bands of width <= kBandWidth.
        std::vector<std::pair<int, int>> fin_k;
        std::vector<int> nonfin_k;
        fin_k.reserve(static_cast<std::size_t>(K));
        for (int k = 0; k < K; ++k) {
            const int e = static_cast<int>(host_balanced_exp[static_cast<std::size_t>(k)]);
            if (e == kEmptyExponent) continue;
            if (e == kNonFiniteColExp) {
                nonfin_k.push_back(k);
            } else {
                fin_k.emplace_back(e, k);
            }
        }
        std::sort(fin_k.begin(), fin_k.end(), [](const auto& a, const auto& b) {
            return (a.first != b.first) ? (a.first > b.first) : (a.second < b.second);
        });
        h_band_k.reserve(fin_k.size() + nonfin_k.size());
        std::size_t idx = 0;
        while (idx < fin_k.size()) {
            const int e_hi = fin_k[idx].first;
            const int start = static_cast<int>(h_band_k.size());
            int cnt = 0;
            while (idx < fin_k.size() && (e_hi - fin_k[idx].first) <= kBandWidth &&
                   cnt < kMaxBandColumns) {
                h_band_k.push_back(fin_k[idx].second);
                ++idx;
                ++cnt;
            }
            bands.push_back({start, cnt, false});
        }
        if (!nonfin_k.empty()) {
            const int total_nf = static_cast<int>(nonfin_k.size());
            for (int off = 0; off < total_nf; off += kMaxBandColumns) {
                const int chunk = std::min(kMaxBandColumns, total_nf - off);
                const int start = static_cast<int>(h_band_k.size());
                h_band_k.insert(
                    h_band_k.end(), nonfin_k.begin() + off, nonfin_k.begin() + off + chunk
                );
                bands.push_back({start, chunk, false});
            }
        }
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{h_band_k},
            cuda::std::span<int>{work.band_columns.data(), h_band_k.size()}
        );
    }

    const int N_pad = ((N + 15) / 16) * 16;
    const int32_t alpha_i = 1;
    const int32_t beta_i = 0;

    bool finalized = false;
    for (std::size_t bi = 0; bi < bands.size(); ++bi) {
        const Band& band = bands[bi];
        const bool first_band = (bi == 0u);
        const bool last_band = (bi + 1u == bands.size());
        const int K_band = band.len;
        const int K_pad = ((K_band + 15) / 16) * 16;
        const int* d_bk = band.identity ? nullptr : (work.band_columns.data() + band.offset);

        int32_t* d_nu_ptr =
            is_symmetric_aa ? work.row_max_exponent.data() : work.col_max_exponent.data();
        // Compute per-band row max mu[i] of A' and col max nu[j] of B'.
        {
            auto cfg_a = cuda::make_config(cuda::grid_dims(M), cuda::block_dims<256>());
            cuda::launch(
                stream,
                cfg_a,
                detail::band_row_max_a_kernel,
                d_a,
                d_bk,
                work.column_shift.data(),
                M,
                K,
                K_band,
                work.row_max_exponent.data()
            );
            if constexpr (TransB) {
                if (!is_symmetric_aa) {
                    auto cfg_b = cuda::make_config(cuda::grid_dims(N), cuda::block_dims<256>());
                    cuda::launch(
                        stream,
                        cfg_b,
                        detail::band_col_max_b_transposed_kernel,
                        d_b,
                        d_bk,
                        work.column_shift.data(),
                        N,
                        K,
                        K_band,
                        work.col_max_exponent.data()
                    );
                }
            } else {
                const int n_blks = (N + 255) / 256;
                cuda::launch(
                    stream,
                    cuda::make_config(cuda::grid_dims(n_blks), cuda::block_dims<256>()),
                    detail::fill_int32_kernel,
                    work.col_max_exponent.data(),
                    N,
                    kEmptyExponent
                );
                const int k_stripes = std::max(1, std::min(32, (K_band + 31) / 32));
                cuda::launch(
                    stream,
                    cuda::make_config(
                        cuda::grid_dims(dim3(
                            static_cast<unsigned>(n_blks), static_cast<unsigned>(k_stripes), 1u
                        )),
                        cuda::block_dims<256>()
                    ),
                    detail::band_col_max_b_kernel,
                    d_b,
                    d_bk,
                    work.column_shift.data(),
                    N,
                    K_band,
                    work.col_max_exponent.data()
                );
            }
        }

        // Zero outlier counters and overflow flag for this band.
        cuda::fill_bytes(
            stream,
            cuda::std::span<int>{work.outlier_row_counts.data(), static_cast<std::size_t>(M) + 1u},
            0
        );
        if (!sym_single_strip) {
            cuda::fill_bytes(
                stream,
                cuda::std::span<int>{
                    work.outlier_col_counts.data(), static_cast<std::size_t>(N) + 1u
                },
                0
            );
        }
        cuda::fill_bytes(stream, cuda::std::span<int>{work.outlier_overflow.data(), 1u}, 0);

        // Quantize B once for this band into [19][N_pad][K_pad] (skipped when sym_single_strip:
        // B_s8 == A_s8).
        const int64_t stride_b = static_cast<int64_t>(N_pad) * static_cast<int64_t>(K_pad);
        if constexpr (TransB) {
            if (!sym_single_strip) {
                auto cfg = cuda::make_config(
                    cuda::grid_dims(dim3(
                        static_cast<unsigned>((K_pad + 255) / 256), static_cast<unsigned>(N_pad), 1u
                    )),
                    cuda::block_dims<256>()
                );
                cuda::launch(
                    stream,
                    cfg,
                    detail::quantize_b_transposed_kernel,
                    d_b,
                    d_bk,
                    work.column_shift.data(),
                    d_nu_ptr,
                    N,
                    N_pad,
                    K,
                    K_band,
                    K_pad,
                    work.b_residues.data(),
                    stride_b,
                    work.outlier_col_counts.data(),
                    work.inline_outlier_b_cols.data(),
                    work.inline_outlier_b_values.data(),
                    work.outlier_overflow.data()
                );
                cuda::launch(
                    stream,
                    cuda::distribute<256>(N),
                    detail::sort_inline_outliers_b_kernel,
                    work.outlier_col_counts.data(),
                    work.inline_outlier_b_cols.data(),
                    work.inline_outlier_b_values.data(),
                    N
                );
            }
        } else {
            auto cfg = cuda::make_config(
                cuda::grid_dims(dim3(
                    static_cast<unsigned>((N_pad + 31) / 32),
                    static_cast<unsigned>((K_pad + 31) / 32),
                    1u
                )),
                cuda::block_dims<32, 32>()
            );
            cuda::launch(
                stream,
                cfg,
                detail::quantize_b_kernel,
                d_b,
                d_bk,
                work.column_shift.data(),
                work.col_max_exponent.data(),
                N,
                N_pad,
                K_band,
                K_pad,
                work.b_residues.data(),
                stride_b,
                work.outlier_col_counts.data(),
                work.inline_outlier_b_cols.data(),
                work.inline_outlier_b_values.data(),
                work.outlier_overflow.data()
            );
            cuda::launch(
                stream,
                cuda::distribute<256>(N),
                detail::sort_inline_outliers_b_kernel,
                work.outlier_col_counts.data(),
                work.inline_outlier_b_cols.data(),
                work.inline_outlier_b_values.data(),
                N
            );
        }

        // Process M in strips of kMaxStripRows to bound CRT int32 workspace.
        for (int row_offset = 0; row_offset < M; row_offset += kMaxStripRows) {
            const int M_sub = std::min(kMaxStripRows, M - row_offset);
            const int M_pad = ((M_sub + 15) / 16) * 16;
            const int64_t stride_a = static_cast<int64_t>(M_pad) * static_cast<int64_t>(K_pad);
            const int64_t stride_c = static_cast<int64_t>(M_pad) * static_cast<int64_t>(N_pad);

            {
                auto cfg = cuda::make_config(
                    cuda::grid_dims(dim3(
                        static_cast<unsigned>((K_pad + 255) / 256), static_cast<unsigned>(M_pad), 1u
                    )),
                    cuda::block_dims<256>()
                );
                cuda::launch(
                    stream,
                    cfg,
                    detail::quantize_a_strip_kernel,
                    d_a,
                    d_bk,
                    work.column_shift.data(),
                    work.row_max_exponent.data(),
                    row_offset,
                    M_sub,
                    M_pad,
                    K,
                    K_band,
                    K_pad,
                    work.a_residues.data(),
                    stride_a,
                    work.outlier_row_counts.data(),
                    work.inline_outlier_a_cols.data(),
                    work.inline_outlier_a_values.data(),
                    sym_single_strip ? work.inline_outlier_b_cols.data() : nullptr,
                    sym_single_strip ? work.inline_outlier_b_values.data() : nullptr,
                    N,
                    work.outlier_overflow.data()
                );
                cuda::launch(
                    stream,
                    cuda::distribute<256>(M_sub),
                    detail::sort_inline_outliers_a_kernel,
                    work.outlier_row_counts.data(),
                    work.inline_outlier_a_cols.data(),
                    work.inline_outlier_a_values.data(),
                    row_offset,
                    M_sub
                );
                if (sym_single_strip) {
                    cuda::launch(
                        stream,
                        cuda::distribute<256>(N),
                        detail::sort_inline_outliers_b_kernel,
                        work.outlier_row_counts.data(),
                        work.inline_outlier_b_cols.data(),
                        work.inline_outlier_b_values.data(),
                        N
                    );
                }
            }

            const int8_t* d_b_s8_ptr =
                sym_single_strip ? work.a_residues.data() : work.b_residues.data();
            const int* d_col_cnt_ptr =
                sym_single_strip ? work.outlier_row_counts.data() : work.outlier_col_counts.data();

            // 19 modular INT8->INT32 Tensor Core GEMMs in a single strided-batched call:
            // Col-major C^T[N_pad x M_pad] = (B_col[K_pad x N_pad])^T * A_col[K_pad x M_pad].
            {
                scoped_device_guard dev_guard(work.device.get());
                cudaStream_t prev_stream = nullptr;
                detail::check_cublas(
                    cublasGetStream(cublas_handle, &prev_stream), "cublasGetStream"
                );
                if (prev_stream != stream.get()) {
                    detail::check_cublas(
                        cublasSetStream(cublas_handle, stream.get()), "cublasSetStream"
                    );
                }
                detail::check_cublas(
                    cublasGemmStridedBatchedEx(
                        cublas_handle,
                        CUBLAS_OP_T,
                        CUBLAS_OP_N,
                        N_pad,
                        M_pad,
                        K_pad,
                        &alpha_i,
                        d_b_s8_ptr,
                        CUDA_R_8I,
                        K_pad,
                        stride_b,
                        work.a_residues.data(),
                        CUDA_R_8I,
                        K_pad,
                        stride_a,
                        &beta_i,
                        work.c_residues.data(),
                        CUDA_R_32I,
                        N_pad,
                        stride_c,
                        kNumModuli,
                        CUBLAS_COMPUTE_32I,
                        CUBLAS_GEMM_DEFAULT_TENSOR_OP
                    ),
                    "cublasGemmStridedBatchedEx(INT8->INT32)"
                );
                if (prev_stream != stream.get()) {
                    detail::check_cublas(
                        cublasSetStream(cublas_handle, prev_stream), "cublasSetStream(restore)"
                    );
                }
            }

            {
                auto cfg = cuda::make_config(
                    cuda::grid_dims(dim3(
                        static_cast<unsigned>((N + 127) / 128), static_cast<unsigned>(M_sub), 1u
                    )),
                    cuda::block_dims<128>()
                );
                uint32_t* d_err_ptr = ExactMode ? work.cell_error_bound.data() : nullptr;
                int* d_flag_cnt_ptr = ExactMode ? work.exact_fallback_count.data() : nullptr;
                int64_t* d_flag_cells_ptr = ExactMode ? work.exact_fallback_cells.data() : nullptr;
                if (last_band) {
                    cuda::launch(
                        stream,
                        cfg,
                        detail::crt_reconstruct_accumulate_kernel<
                            TransB,
                            true,
                            ExactMode,
                            IntervalOut,
                            SoundInterval>,
                        work.c_residues.data(),
                        stride_c,
                        d_a,
                        d_b,
                        work.column_shift.data(),
                        work.row_max_exponent.data(),
                        d_nu_ptr,
                        work.outlier_row_counts.data(),
                        work.inline_outlier_a_cols.data(),
                        work.inline_outlier_a_values.data(),
                        d_col_cnt_ptr,
                        work.inline_outlier_b_cols.data(),
                        work.inline_outlier_b_values.data(),
                        row_offset,
                        M_sub,
                        N,
                        N_pad,
                        K,
                        first_band,
                        work.accum_hi_mantissa.data(),
                        work.accum_hi_exponent.data(),
                        work.accum_lo_mantissa.data(),
                        work.accum_lo_exponent.data(),
                        d_err_ptr,
                        d_flag_cnt_ptr,
                        d_flag_cells_ptr,
                        d_c,
                        d_c_hi,
                        alpha,
                        alpha != 1.0,
                        beta,
                        beta != 0.0,
                        sym_out
                    );
                } else {
                    cuda::launch(
                        stream,
                        cfg,
                        detail::crt_reconstruct_accumulate_kernel<
                            TransB,
                            false,
                            ExactMode,
                            IntervalOut,
                            SoundInterval>,
                        work.c_residues.data(),
                        stride_c,
                        d_a,
                        d_b,
                        work.column_shift.data(),
                        work.row_max_exponent.data(),
                        d_nu_ptr,
                        work.outlier_row_counts.data(),
                        work.inline_outlier_a_cols.data(),
                        work.inline_outlier_a_values.data(),
                        d_col_cnt_ptr,
                        work.inline_outlier_b_cols.data(),
                        work.inline_outlier_b_values.data(),
                        row_offset,
                        M_sub,
                        N,
                        N_pad,
                        K,
                        first_band,
                        work.accum_hi_mantissa.data(),
                        work.accum_hi_exponent.data(),
                        work.accum_lo_mantissa.data(),
                        work.accum_lo_exponent.data(),
                        d_err_ptr,
                        d_flag_cnt_ptr,
                        d_flag_cells_ptr,
                        d_c,
                        d_c_hi,
                        alpha,
                        false,
                        beta,
                        false,
                        sym_out
                    );
                }
            }
        }

        if (last_band) finalized = true;

        // Check if any row/col exceeded kInlineOutlierCapacity inline outlier slots; if not (common
        // case), every cell in this band is already complete with zero CSR rescan.
        int out_overflow = 0;
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{work.outlier_overflow.data(), 1},
            cuda::std::span<int>{&out_overflow, 1}
        );
        stream.sync();
        if (out_overflow == 0) continue;

        // Exact CSR ufp64 fallback for overflow rows/cols (> kInlineOutlierCapacity outliers).
        auto check_cuda = [](cudaError_t err, const char* what) {
            if (err != cudaSuccess) {
                throw std::runtime_error(std::string(what) + " failed: " + cudaGetErrorString(err));
            }
        };
        check_cuda(
            cub::DeviceScan::ExclusiveSum(
                work.outlier_row_counts.data(), work.outlier_row_offsets.data(), M + 1, cub_env
            ),
            "cub::DeviceScan::ExclusiveSum(A outliers)"
        );
        check_cuda(
            cub::DeviceScan::ExclusiveSum(
                sym_single_strip ? work.outlier_row_counts.data() : work.outlier_col_counts.data(),
                work.outlier_col_offsets.data(),
                N + 1,
                cub_env
            ),
            "cub::DeviceScan::ExclusiveSum(B outliers)"
        );
        int total_a_out = 0;
        int total_b_out = 0;
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{work.outlier_row_offsets.data() + M, 1},
            cuda::std::span<int>{&total_a_out, 1}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{work.outlier_col_offsets.data() + N, 1},
            cuda::std::span<int>{&total_b_out, 1}
        );
        stream.sync();

        if (total_a_out > 0) {
            if (work.outlier_a_cols.size() < static_cast<std::size_t>(total_a_out)) {
                work.outlier_a_cols = cuda::make_buffer<int>(
                    stream, pool, static_cast<std::size_t>(total_a_out), cuda::no_init
                );
            }
            cuda::launch(
                stream,
                cuda::make_config(cuda::grid_dims(M), cuda::block_dims<256>()),
                detail::fill_outlier_a_csr_kernel,
                d_a,
                d_bk,
                work.column_shift.data(),
                work.row_max_exponent.data(),
                M,
                K,
                K_band,
                work.outlier_row_offsets.data(),
                work.outlier_a_cols.data()
            );
        }

        if (total_b_out > 0) {
            if (work.outlier_b_cols.size() < static_cast<std::size_t>(total_b_out)) {
                work.outlier_b_cols = cuda::make_buffer<int>(
                    stream, pool, static_cast<std::size_t>(total_b_out), cuda::no_init
                );
            }
            if (work.outlier_b_values.size() < static_cast<std::size_t>(total_b_out)) {
                work.outlier_b_values = cuda::make_buffer<double>(
                    stream, pool, static_cast<std::size_t>(total_b_out), cuda::no_init
                );
            }
            if constexpr (TransB) {
                cuda::launch(
                    stream,
                    cuda::make_config(cuda::grid_dims(N), cuda::block_dims<256>()),
                    detail::fill_outlier_b_csr_kernel<true>,
                    d_b,
                    d_bk,
                    work.column_shift.data(),
                    d_nu_ptr,
                    N,
                    K,
                    K_band,
                    work.outlier_col_offsets.data(),
                    work.outlier_b_cols.data(),
                    work.outlier_b_values.data()
                );
            } else {
                cuda::launch(
                    stream,
                    cuda::make_config(cuda::grid_dims((N + 63) / 64), cuda::block_dims<64>()),
                    detail::fill_outlier_b_csr_kernel<false>,
                    d_b,
                    d_bk,
                    work.column_shift.data(),
                    work.col_max_exponent.data(),
                    N,
                    K,
                    K_band,
                    work.outlier_col_offsets.data(),
                    work.outlier_b_cols.data(),
                    work.outlier_b_values.data()
                );
            }
        }

        if (total_a_out > 0 || total_b_out > 0) {
            auto cfg_res = cuda::make_config(
                cuda::grid_dims(
                    dim3(static_cast<unsigned>((N + 255) / 256), static_cast<unsigned>(M), 1u)
                ),
                cuda::block_dims<256>()
            );
            uint32_t* d_err_ptr = ExactMode ? work.cell_error_bound.data() : nullptr;
            int* d_flag_cnt_ptr = ExactMode ? work.exact_fallback_count.data() : nullptr;
            int64_t* d_flag_cells_ptr = ExactMode ? work.exact_fallback_cells.data() : nullptr;
            if (last_band) {
                cuda::launch(
                    stream,
                    cfg_res,
                    detail::accumulate_csr_outliers_kernel<
                        TransB,
                        true,
                        ExactMode,
                        IntervalOut,
                        SoundInterval>,
                    d_a,
                    d_b,
                    work.column_shift.data(),
                    work.row_max_exponent.data(),
                    M,
                    N,
                    K,
                    work.outlier_row_offsets.data(),
                    work.outlier_a_cols.data(),
                    total_a_out > 0,
                    work.outlier_col_offsets.data(),
                    work.outlier_b_cols.data(),
                    work.outlier_b_values.data(),
                    total_b_out > 0,
                    true,
                    work.accum_hi_mantissa.data(),
                    work.accum_hi_exponent.data(),
                    work.accum_lo_mantissa.data(),
                    work.accum_lo_exponent.data(),
                    d_err_ptr,
                    d_flag_cnt_ptr,
                    d_flag_cells_ptr,
                    d_c,
                    d_c_hi,
                    alpha,
                    alpha != 1.0,
                    beta,
                    beta != 0.0,
                    sym_out
                );
                finalized = true;
            } else {
                cuda::launch(
                    stream,
                    cfg_res,
                    detail::accumulate_csr_outliers_kernel<
                        TransB,
                        false,
                        ExactMode,
                        IntervalOut,
                        SoundInterval>,
                    d_a,
                    d_b,
                    work.column_shift.data(),
                    work.row_max_exponent.data(),
                    M,
                    N,
                    K,
                    work.outlier_row_offsets.data(),
                    work.outlier_a_cols.data(),
                    total_a_out > 0,
                    work.outlier_col_offsets.data(),
                    work.outlier_b_cols.data(),
                    work.outlier_b_values.data(),
                    total_b_out > 0,
                    true,
                    work.accum_hi_mantissa.data(),
                    work.accum_hi_exponent.data(),
                    work.accum_lo_mantissa.data(),
                    work.accum_lo_exponent.data(),
                    d_err_ptr,
                    d_flag_cnt_ptr,
                    d_flag_cells_ptr,
                    d_c,
                    d_c_hi,
                    alpha,
                    false,
                    beta,
                    false,
                    sym_out
                );
            }
        }
    }

    // Finalize C = alpha * (acc_hi + acc_lo) + beta * C (skipped if fused into last residual).
    if (!finalized) {
        const int64_t total_c = static_cast<int64_t>(M) * static_cast<int64_t>(N);
        uint32_t* d_err_ptr = ExactMode ? work.cell_error_bound.data() : nullptr;
        int* d_flag_cnt_ptr = ExactMode ? work.exact_fallback_count.data() : nullptr;
        int64_t* d_flag_cells_ptr = ExactMode ? work.exact_fallback_cells.data() : nullptr;
        cuda::launch(
            stream,
            cuda::distribute<256>(total_c),
            detail::finalize_output_kernel<ExactMode, IntervalOut, SoundInterval>,
            work.accum_hi_mantissa.data(),
            work.accum_hi_exponent.data(),
            work.accum_lo_mantissa.data(),
            work.accum_lo_exponent.data(),
            d_err_ptr,
            d_flag_cnt_ptr,
            d_flag_cells_ptr,
            true,
            d_c,
            d_c_hi,
            total_c,
            N,
            sym_out,
            alpha,
            alpha != 1.0,
            beta,
            beta != 0.0
        );
    }

    if constexpr (ExactMode) {
        int h_flag_cnt = 0;
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{work.exact_fallback_count.data(), 1},
            cuda::std::span<int>{&h_flag_cnt, 1}
        );
        stream.sync();
        if (h_flag_cnt > 0) {
            constexpr int kWarpsPerBlock = 8;
            const int blocks = (h_flag_cnt + kWarpsPerBlock - 1) / kWarpsPerBlock;
            cuda::launch(
                stream,
                cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<256>()),
                detail::exact_kulisch_cells_kernel<TransB, IntervalOut>,
                d_a,
                d_b,
                d_c,
                d_c_hi,
                work.exact_fallback_cells.data(),
                h_flag_cnt,
                N,
                K,
                alpha,
                alpha != 1.0,
                beta,
                beta != 0.0,
                sym_out
            );
        }
    }
}

}  // namespace fp64_emu::dgemm_tc::detail

#endif  // defined(__CUDACC__) || defined(__CUDA__)

#endif  // FP64_EMU_DETAIL_DGEMM_TC_LAUNCH_CUH
