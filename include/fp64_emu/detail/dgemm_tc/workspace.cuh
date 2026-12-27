#ifndef FP64_EMU_DETAIL_DGEMM_TC_WORKSPACE_CUH
#define FP64_EMU_DETAIL_DGEMM_TC_WORKSPACE_CUH

#include <fp64_emu/detail/dgemm_tc/crt.cuh>

#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/memory_pool>
#include <cuda/stream>

#include <algorithm>
#include <cstddef>
#include <cstdint>

namespace fp64_emu::dgemm_tc {

#if defined(__CUDACC__) || defined(__CUDA__)

// Reusable workspace so repeated GEMM calls (e.g., IPM / blocked factorization iterations) do zero
// device allocations.
struct workspace {
    cuda::device_ref device;
    cuda::device_buffer<int16_t> column_shift;
    cuda::device_buffer<int16_t> balanced_exponent;
    cuda::device_buffer<int> band_columns;
    cuda::device_buffer<int32_t> row_max_exponent;
    cuda::device_buffer<int32_t> col_max_exponent;
    cuda::device_buffer<int8_t> a_residues;
    cuda::device_buffer<int8_t> b_residues;
    cuda::device_buffer<int32_t> c_residues;
    cuda::device_buffer<int64_t> accum_hi_mantissa;
    cuda::device_buffer<float> accum_hi_exponent;
    cuda::device_buffer<int64_t> accum_lo_mantissa;
    cuda::device_buffer<float> accum_lo_exponent;
    cuda::device_buffer<int> outlier_row_counts;
    cuda::device_buffer<int> outlier_row_offsets;
    cuda::device_buffer<int> outlier_col_counts;
    cuda::device_buffer<int> outlier_col_offsets;
    cuda::device_buffer<int> outlier_a_cols;
    cuda::device_buffer<int> outlier_b_cols;
    cuda::device_buffer<double> outlier_b_values;
    cuda::device_buffer<int32_t> col_max_exp_a;
    cuda::device_buffer<int32_t> col_max_exp_b;
    cuda::device_buffer<int> outlier_overflow;
    cuda::device_buffer<int> inline_outlier_a_cols;
    cuda::device_buffer<double> inline_outlier_a_values;
    cuda::device_buffer<int> inline_outlier_b_cols;
    cuda::device_buffer<double> inline_outlier_b_values;
    cuda::device_buffer<int32_t> cell_max_exponent;
    cuda::device_buffer<int> exact_fallback_count;
    cuda::device_buffer<int64_t> exact_fallback_cells;

    explicit workspace(cuda::device_ref device, cuda::stream_ref stream)
        : device(device),
          column_shift(
              cuda::make_buffer<int16_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          balanced_exponent(
              cuda::make_buffer<int16_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          band_columns(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          row_max_exponent(
              cuda::make_buffer<int32_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          col_max_exponent(
              cuda::make_buffer<int32_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          a_residues(
              cuda::make_buffer<int8_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          b_residues(
              cuda::make_buffer<int8_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          c_residues(
              cuda::make_buffer<int32_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          accum_hi_mantissa(
              cuda::make_buffer<int64_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          accum_hi_exponent(
              cuda::make_buffer<float>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          accum_lo_mantissa(
              cuda::make_buffer<int64_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          accum_lo_exponent(
              cuda::make_buffer<float>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          outlier_row_counts(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          outlier_row_offsets(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          outlier_col_counts(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          outlier_col_offsets(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          outlier_a_cols(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          outlier_b_cols(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          outlier_b_values(
              cuda::make_buffer<double>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          col_max_exp_a(
              cuda::make_buffer<int32_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          col_max_exp_b(
              cuda::make_buffer<int32_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          outlier_overflow(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          inline_outlier_a_cols(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          inline_outlier_a_values(
              cuda::make_buffer<double>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          inline_outlier_b_cols(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          inline_outlier_b_values(
              cuda::make_buffer<double>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          cell_max_exponent(
              cuda::make_buffer<int32_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          exact_fallback_count(
              cuda::make_buffer<int>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ),
          exact_fallback_cells(
              cuda::make_buffer<int64_t>(
                  stream,
                  cuda::device_default_memory_pool(device),
                  0,
                  cuda::no_init
              )
          ) {}

    void ensure(cuda::stream_ref stream, int M, int N, int K) {
        auto pool = cuda::device_default_memory_pool(device);
        auto grow = [&](auto& buf, std::size_t n) {
            using T = typename std::remove_reference_t<decltype(buf)>::value_type;
            if (buf.size() < n) {
                buf = cuda::make_buffer<T>(stream, pool, n, cuda::no_init);
            }
        };
        const int M_strip = std::min(M, kMaxStripRows);
        const int M_pad = ((M_strip + 15) / 16) * 16;
        const int N_pad = ((N + 15) / 16) * 16;
        const int K_band_max = std::min(K, kMaxBandColumns);
        const int K_pad = ((K_band_max + 15) / 16) * 16;

        grow(column_shift, static_cast<std::size_t>(K));
        grow(balanced_exponent, static_cast<std::size_t>(K));
        grow(band_columns, static_cast<std::size_t>(K));
        grow(row_max_exponent, static_cast<std::size_t>(M));
        grow(col_max_exponent, static_cast<std::size_t>(N));
        grow(
            a_residues,
            static_cast<std::size_t>(kNumModuli) * static_cast<std::size_t>(M_pad) *
                static_cast<std::size_t>(K_pad)
        );
        grow(
            b_residues,
            static_cast<std::size_t>(kNumModuli) * static_cast<std::size_t>(N_pad) *
                static_cast<std::size_t>(K_pad)
        );
        grow(
            c_residues,
            static_cast<std::size_t>(kNumModuli) * static_cast<std::size_t>(M_pad) *
                static_cast<std::size_t>(N_pad)
        );
        const std::size_t mn = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
        grow(accum_hi_mantissa, mn);
        grow(accum_hi_exponent, mn);
        grow(accum_lo_mantissa, mn);
        grow(accum_lo_exponent, mn);
        grow(outlier_row_counts, static_cast<std::size_t>(M) + 1u);
        grow(outlier_row_offsets, static_cast<std::size_t>(M) + 1u);
        grow(outlier_col_counts, static_cast<std::size_t>(N) + 1u);
        grow(outlier_col_offsets, static_cast<std::size_t>(N) + 1u);
        grow(col_max_exp_a, static_cast<std::size_t>(K));
        grow(col_max_exp_b, static_cast<std::size_t>(K));
        grow(outlier_overflow, 1u);
        grow(inline_outlier_a_cols, static_cast<std::size_t>(M) * kInlineOutlierCapacity);
        grow(inline_outlier_a_values, static_cast<std::size_t>(M) * kInlineOutlierCapacity);
        grow(inline_outlier_b_cols, static_cast<std::size_t>(N) * kInlineOutlierCapacity);
        grow(inline_outlier_b_values, static_cast<std::size_t>(N) * kInlineOutlierCapacity);
    }

    void ensure_exact(cuda::stream_ref stream, int M, int N) {
        auto pool = cuda::device_default_memory_pool(device);
        auto grow = [&](auto& buf, std::size_t n) {
            using T = typename std::remove_reference_t<decltype(buf)>::value_type;
            if (buf.size() < n) {
                buf = cuda::make_buffer<T>(stream, pool, n, cuda::no_init);
            }
        };
        const std::size_t mn = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
        grow(cell_max_exponent, mn);
        grow(exact_fallback_count, 1u);
        grow(exact_fallback_cells, mn);
    }
};

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace fp64_emu::dgemm_tc

#endif  // FP64_EMU_DETAIL_DGEMM_TC_WORKSPACE_CUH
