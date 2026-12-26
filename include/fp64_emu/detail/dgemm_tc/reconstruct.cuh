#ifndef FP64_EMU_DETAIL_DGEMM_TC_RECONSTRUCT_CUH
#define FP64_EMU_DETAIL_DGEMM_TC_RECONSTRUCT_CUH

#include "crt.cuh"

#include <cub/block/block_scan.cuh>

namespace fp64_emu::dgemm_tc::detail {

#if defined(__CUDACC__) || defined(__CUDA__)

FP64_EMU_DEVICE void
update_cell_max_product_exponent(double a_value, double b_value, int32_t& cell_max_exp) noexcept {
    int32_t exp_a = kEmptyExponent, exp_b = kEmptyExponent;
    int64_t sa = 0, sb = 0;
    const bool a_is_finite = decompose_double_exact(a_value, exp_a, sa);
    const bool b_is_finite = decompose_double_exact(b_value, exp_b, sb);
    if (!a_is_finite || !b_is_finite) {
        cell_max_exp = kForceExactSentinel;
        return;
    }
    if (exp_a == kEmptyExponent || exp_b == kEmptyExponent) return;
    const int32_t product_exp = exp_a + exp_b + 1;
    if (product_exp < -940 || product_exp > 940) {
        cell_max_exp = kForceExactSentinel;
        return;
    }
    if (cell_max_exp != kForceExactSentinel && product_exp > cell_max_exp) {
        cell_max_exp = product_exp;
    }
}

// Out-of-line inline-outlier residual so the hot CRT reconstruction path keeps low register count.
template <bool TransB, bool TrackExact>
FP64_EMU_DEVICE_NOINLINE void accumulate_inline_outliers(
    const double* __restrict__ A,
    const double* __restrict__ B,
    const int16_t* __restrict__ shift_k,
    int32_t mu_i,
    int i,
    int j,
    int N,
    int K,
    int row_cnt,
    const int* __restrict__ fast_a_k,
    const double* __restrict__ fast_a_vals,
    int col_cnt,
    const int* __restrict__ fast_b_k,
    const double* __restrict__ fast_b_vals,
    ufp64_pure& hi,
    ufp64_pure& lo,
    int32_t& cell_max_exp
) noexcept {
    const int64_t a_base = static_cast<int64_t>(i) * kInlineOutlierCapacity;
    for (int p = 0; p < row_cnt; ++p) {
        const int k = fast_a_k[a_base + p];
        const double a_value = fast_a_vals[a_base + p];
        const double b_value = TransB ? B[static_cast<int64_t>(j) * static_cast<int64_t>(K) + k]
                                      : B[static_cast<int64_t>(k) * static_cast<int64_t>(N) + j];
        if constexpr (TrackExact) {
            update_cell_max_product_exponent(a_value, b_value, cell_max_exp);
        }
        ufp64_pure prod, prod_err, err;
        two_prod_pure(ufp64_pure{a_value}, ufp64_pure{b_value}, prod, prod_err);
        two_sum_pure(hi, prod, hi, err);
        lo = add(lo, add(err, prod_err));
    }

    if (col_cnt > 0) {
        const double* a_row = A + static_cast<int64_t>(i) * static_cast<int64_t>(K);
        for (int p = 0; p < col_cnt; ++p) {
            const int64_t b_idx = static_cast<int64_t>(p) * N + j;
            const int k = fast_b_k[b_idx];
            const double a_value = a_row[k];
            int32_t e = kEmptyExponent;
            int64_t sig53 = 0;
            const bool fin = decompose_double_exact(a_value, e, sig53);
            const double b_value = fast_b_vals[b_idx];
            const bool b_nonfin = ((static_cast<uint64_t>(__double_as_longlong(b_value)) >> 52) &
                                   0x7FFULL) == 0x7FFULL;
            const bool in_a_tc =
                fin && ((e != kEmptyExponent && (mu_i - (e - static_cast<int32_t>(shift_k[k]))) <=
                                                    kOutlierExponentThreshold) ||
                        (e == kEmptyExponent && b_nonfin));
            if (in_a_tc) {
                if constexpr (TrackExact) {
                    update_cell_max_product_exponent(a_value, b_value, cell_max_exp);
                }
                ufp64_pure prod, prod_err, err;
                two_prod_pure(ufp64_pure{a_value}, ufp64_pure{b_value}, prod, prod_err);
                two_sum_pure(hi, prod, hi, err);
                lo = add(lo, add(err, prod_err));
            }
        }
    }
}

// --- Stage 4: Reconstruct exact 148-bit CRT strip, fuse fast inline outlier residual, and
// write C directly on last_band when row/col outlier counts fit in kInlineOutlierCapacity ---
template <bool TransB, bool FinalizeDirect, bool ExactMode>
__global__ void crt_reconstruct_accumulate_kernel(
    const int32_t* __restrict__ C_s32,
    int64_t stride_c,
    const double* __restrict__ A,
    const double* __restrict__ B,
    const int16_t* __restrict__ shift_k,
    const int32_t* __restrict__ mu,
    const int32_t* __restrict__ nu,
    const int* __restrict__ out_row_counts,
    const int* __restrict__ fast_a_k,
    const double* __restrict__ fast_a_vals,
    const int* __restrict__ out_col_counts,
    const int* __restrict__ fast_b_k,
    const double* __restrict__ fast_b_vals,
    int row_offset,
    int M_sub,
    int N,
    int N_pad,
    int K,
    bool first_band,
    int64_t* __restrict__ acc_hi_m,
    float* __restrict__ acc_hi_e,
    int64_t* __restrict__ acc_lo_m,
    float* __restrict__ acc_lo_e,
    int32_t* __restrict__ cell_max_exp_buf,
    int* __restrict__ flag_cnt,
    int64_t* __restrict__ flag_cells,
    double* __restrict__ C,
    double alpha,
    bool has_alpha,
    double beta,
    bool has_beta,
    bool sym_out
) {
    const int j = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    const int row_l = static_cast<int>(blockIdx.y);
    if (row_l >= M_sub || j >= N) return;

    const int i = row_offset + row_l;
    if (sym_out && j > i) return;
    const int32_t mu_i = mu[i];
    const int32_t nu_j = nu[j];

    const int row_cnt = out_row_counts[i];
    const int col_cnt = out_col_counts[j];
    const bool fast_ok = (row_cnt <= kInlineOutlierCapacity && col_cnt <= kInlineOutlierCapacity);
    const int64_t out_idx = static_cast<int64_t>(i) * static_cast<int64_t>(N) + j;

    uint64_t c0 = 0ULL, c1 = 0ULL, c2 = 0ULL;
    bool c_neg = false;
    const int32_t exp_scale = mu_i + nu_j - 2 * kQuantizedFracBits;
    if (mu_i != kEmptyExponent && nu_j != kEmptyExponent) {
        const int64_t elem_off = static_cast<int64_t>(row_l) * static_cast<int64_t>(N_pad) + j;
        crt19_to_u148(C_s32, stride_c, elem_off, c0, c1, c2, c_neg);
    }

    if constexpr (FinalizeDirect) {
        if (first_band && row_cnt == 0 && col_cnt == 0) {
            double out_val = pack_u148_to_double_rne(c0, c1, c2, c_neg, exp_scale);
            if (has_alpha || has_beta) {
                ufp64_pure v{out_val};
                if (has_alpha) v = mul(v, ufp64_pure{alpha});
                if (has_beta) v = fma(ufp64_pure{beta}, ufp64_pure{C[out_idx]}, v);
                out_val = static_cast<double>(v);
            }
            C[out_idx] = out_val;
            if (sym_out && i != j) {
                C[static_cast<int64_t>(j) * static_cast<int64_t>(N) + i] = out_val;
            }
            return;
        }
    }

    ufp64_pure val_hi, val_lo;
    int32_t band_exp = kEmptyExponent;
    u148_to_ufp64_pure_dd(c0, c1, c2, c_neg, exp_scale, val_hi, val_lo, band_exp);

    ufp64_pure hi, lo;
    int32_t cell_max_exp = kEmptyExponent;
    if (first_band) {
        hi = val_hi;
        lo = val_lo;
        cell_max_exp = band_exp;
    } else {
        const ufp64_pure prev_hi = ufp64_pure::from_raw(acc_hi_m[out_idx], acc_hi_e[out_idx]);
        const ufp64_pure prev_lo = ufp64_pure::from_raw(acc_lo_m[out_idx], acc_lo_e[out_idx]);
        ufp64_pure s, e;
        two_sum_pure(prev_hi, val_hi, s, e);
        const ufp64_pure new_lo = add(add(prev_lo, val_lo), e);
        two_sum_pure(s, new_lo, hi, lo);
        if constexpr (ExactMode) {
            cell_max_exp = cell_max_exp_buf[out_idx];
            if (band_exp == kForceExactSentinel || cell_max_exp == kForceExactSentinel) {
                cell_max_exp = kForceExactSentinel;
            } else if (band_exp > cell_max_exp) {
                cell_max_exp = band_exp;
            }
        }
    }

    if (fast_ok && (row_cnt > 0 || col_cnt > 0)) {
        accumulate_inline_outliers<TransB, ExactMode>(
            A,
            B,
            shift_k,
            mu_i,
            i,
            j,
            N,
            K,
            row_cnt,
            fast_a_k,
            fast_a_vals,
            col_cnt,
            fast_b_k,
            fast_b_vals,
            hi,
            lo,
            cell_max_exp
        );
    }

    if constexpr (FinalizeDirect) {
        if (fast_ok) {
            if constexpr (ExactMode) {
                double dot_val = 0.0;
                if (!exact_dd_certificate_ok(hi, lo, cell_max_exp, K, dot_val)) {
                    const int slot = atomicAdd(flag_cnt, 1);
                    flag_cells[slot] = out_idx;
                    return;
                }
                double out_val = dot_val;
                if (has_alpha || has_beta) {
                    ufp64_pure val{dot_val};
                    if (has_alpha) val = mul(val, ufp64_pure{alpha});
                    if (has_beta) val = fma(ufp64_pure{beta}, ufp64_pure{C[out_idx]}, val);
                    out_val = static_cast<double>(val);
                }
                C[out_idx] = out_val;
                if (sym_out && i != j) {
                    C[static_cast<int64_t>(j) * static_cast<int64_t>(N) + i] = out_val;
                }
                return;
            } else {
                ufp64_pure val = add(hi, lo);
                if (has_alpha) val = mul(val, ufp64_pure{alpha});
                if (has_beta) val = fma(ufp64_pure{beta}, ufp64_pure{C[out_idx]}, val);
                const double out_val = static_cast<double>(val);
                C[out_idx] = out_val;
                if (sym_out && i != j) {
                    C[static_cast<int64_t>(j) * static_cast<int64_t>(N) + i] = out_val;
                }
                return;
            }
        }
    }
    acc_hi_m[out_idx] = hi.m;
    acc_hi_e[out_idx] = hi.exp;
    acc_lo_m[out_idx] = lo.m;
    acc_lo_e[out_idx] = lo.exp;
    if constexpr (ExactMode) {
        cell_max_exp_buf[out_idx] = cell_max_exp;
    }
}

// --- Stage 5: Exact deterministic CSR ufp64_pure outlier residual ---
// Parallel 256-thread BlockScan per row preserves exact ascending kl order with coalesced loads.
__global__ void fill_outlier_a_csr_kernel(
    const double* __restrict__ A,
    const int* __restrict__ band_k,
    const int16_t* __restrict__ shift_k,
    const int32_t* __restrict__ mu,
    int M,
    int K,
    int K_band,
    const int* __restrict__ row_offsets,
    int* __restrict__ out_k_indices
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    const int start = row_offsets[i];
    const int end = row_offsets[i + 1];
    if (start == end) return;

    using BlockScan = cub::BlockScan<int, 256>;
    __shared__ typename BlockScan::TempStorage scan_tmp;
    __shared__ int s_pos;
    if (threadIdx.x == 0) s_pos = start;
    __syncthreads();

    const int32_t mu_i = mu[i];
    const double* a_row = A + static_cast<int64_t>(i) * static_cast<int64_t>(K);
    for (int base = 0; base < K_band; base += 256) {
        const int kl = base + static_cast<int>(threadIdx.x);
        int is_out = 0;
        int k = 0;
        if (kl < K_band) {
            k = band_k ? band_k[kl] : kl;
            const double val = a_row[k];
            int32_t e = kEmptyExponent;
            int64_t sig53 = 0;
            const bool fin = decompose_double_exact(val, e, sig53);
            if (!fin || (e != kEmptyExponent && (mu_i - (e - static_cast<int32_t>(shift_k[k]))) >
                                                    kOutlierExponentThreshold)) {
                is_out = 1;
            }
        }
        int rank = 0;
        int block_cnt = 0;
        BlockScan(scan_tmp).ExclusiveSum(is_out, rank, block_cnt);
        if (is_out) {
            out_k_indices[s_pos + rank] = k;
        }
        __syncthreads();
        if (threadIdx.x == 0) s_pos += block_cnt;
        __syncthreads();
    }
}

// TransB == true: B[j, k] is K-contiguous -> 1 block per col j with BlockScan.
// TransB == false: B[k, j] is N-contiguous -> 64 cols per block looping kl (100% coalesced,
// saturates all SMs) and caches B outlier values so accumulate_csr_outliers_kernel avoids strided
// DRAM reads.
template <bool TransB>
__global__ void fill_outlier_b_csr_kernel(
    const double* __restrict__ B,
    const int* __restrict__ band_k,
    const int16_t* __restrict__ shift_k,
    const int32_t* __restrict__ nu,
    int N,
    int K,
    int K_band,
    const int* __restrict__ col_offsets,
    int* __restrict__ out_k_indices,
    double* __restrict__ out_b_vals
) {
    if constexpr (TransB) {
        const int j = static_cast<int>(blockIdx.x);
        if (j >= N) return;
        const int start = col_offsets[j];
        const int end = col_offsets[j + 1];
        if (start == end) return;

        using BlockScan = cub::BlockScan<int, 256>;
        __shared__ typename BlockScan::TempStorage scan_tmp;
        __shared__ int s_pos;
        if (threadIdx.x == 0) s_pos = start;
        __syncthreads();

        const int32_t nu_j = nu[j];
        const double* b_row = B + static_cast<int64_t>(j) * static_cast<int64_t>(K);
        for (int base = 0; base < K_band; base += 256) {
            const int kl = base + static_cast<int>(threadIdx.x);
            int is_out = 0;
            int k = 0;
            double val = 0.0;
            if (kl < K_band) {
                k = band_k ? band_k[kl] : kl;
                val = b_row[k];
                int32_t e = kEmptyExponent;
                int64_t sig53 = 0;
                const bool fin = decompose_double_exact(val, e, sig53);
                if (!fin ||
                    (e != kEmptyExponent &&
                     (nu_j - (e + static_cast<int32_t>(shift_k[k]))) > kOutlierExponentThreshold)) {
                    is_out = 1;
                }
            }
            int rank = 0;
            int block_cnt = 0;
            BlockScan(scan_tmp).ExclusiveSum(is_out, rank, block_cnt);
            if (is_out) {
                out_k_indices[s_pos + rank] = k;
                out_b_vals[s_pos + rank] = val;
            }
            __syncthreads();
            if (threadIdx.x == 0) s_pos += block_cnt;
            __syncthreads();
        }
    } else {
        const int j = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
        const bool active = (j < N) && (col_offsets[j] < col_offsets[j + 1]);
        if (!__syncthreads_or(active ? 1 : 0)) return;
        if (!active) return;

        int pos = col_offsets[j];
        const int32_t nu_j = nu[j];
        for (int kl = 0; kl < K_band; ++kl) {
            const int k = band_k ? band_k[kl] : kl;
            const double val = B[static_cast<int64_t>(k) * static_cast<int64_t>(N) + j];
            int32_t e = kEmptyExponent;
            int64_t sig53 = 0;
            const bool fin = decompose_double_exact(val, e, sig53);
            if (!fin || (e != kEmptyExponent && (nu_j - (e + static_cast<int32_t>(shift_k[k]))) >
                                                    kOutlierExponentThreshold)) {
                out_k_indices[pos] = k;
                out_b_vals[pos] = val;
                ++pos;
            }
        }
    }
}

// Fused coalesced outlier residual (A_out * B + A_tc * B_out), optionally finalizing directly to C
// on the last band so acc_hi/acc_lo are touched once instead of three times.
template <bool TransB, bool Finalize, bool ExactMode>
__global__ void accumulate_csr_outliers_kernel(
    const double* __restrict__ A,
    const double* __restrict__ B,
    const int16_t* __restrict__ shift_k,
    const int32_t* __restrict__ mu,
    int M,
    int N,
    int K,
    const int* __restrict__ row_offsets,
    const int* __restrict__ out_a_k,
    bool has_a_out,
    const int* __restrict__ col_offsets,
    const int* __restrict__ out_b_k,
    const double* __restrict__ out_b_vals,
    bool has_b_out,
    bool has_lo,
    int64_t* __restrict__ acc_hi_m,
    float* __restrict__ acc_hi_e,
    int64_t* __restrict__ acc_lo_m,
    float* __restrict__ acc_lo_e,
    int32_t* __restrict__ cell_max_exp_buf,
    int* __restrict__ flag_cnt,
    int64_t* __restrict__ flag_cells,
    double* __restrict__ C,
    double alpha,
    bool has_alpha,
    double beta,
    bool has_beta,
    bool sym_out
) {
    const int j = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    const int i = static_cast<int>(blockIdx.y);
    if (i >= M || j >= N) return;
    if (sym_out && j > i) return;

    const int a_start = has_a_out ? row_offsets[i] : 0;
    const int a_end = has_a_out ? row_offsets[i + 1] : 0;
    const int b_start = has_b_out ? col_offsets[j] : 0;
    const int b_end = has_b_out ? col_offsets[j + 1] : 0;

    // Cells with row_cnt <= kInlineOutlierCapacity && col_cnt <= kInlineOutlierCapacity were
    // already completed inline inside crt_reconstruct_accumulate_kernel.
    if ((a_end - a_start) <= kInlineOutlierCapacity && (b_end - b_start) <= kInlineOutlierCapacity)
        return;

    const int64_t out_idx = static_cast<int64_t>(i) * static_cast<int64_t>(N) + j;
    ufp64_pure hi = ufp64_pure::from_raw(acc_hi_m[out_idx], acc_hi_e[out_idx]);
    ufp64_pure lo =
        has_lo ? ufp64_pure::from_raw(acc_lo_m[out_idx], acc_lo_e[out_idx])
               : ufp64_pure::from_raw(
                     ::fp64_emu::detail::unpacked::kOne, -::fp64_emu::detail::unpacked::kInf
                 );
    int32_t cell_max_exp = ExactMode ? cell_max_exp_buf[out_idx] : kEmptyExponent;

    if (a_start < a_end || b_start < b_end) {
        const double* a_row = A + static_cast<int64_t>(i) * static_cast<int64_t>(K);
        for (int p = a_start; p < a_end; ++p) {
            const int k = out_a_k[p];
            const double a_value = a_row[k];
            const double b_value = TransB
                                       ? B[static_cast<int64_t>(j) * static_cast<int64_t>(K) + k]
                                       : B[static_cast<int64_t>(k) * static_cast<int64_t>(N) + j];
            if constexpr (ExactMode) {
                update_cell_max_product_exponent(a_value, b_value, cell_max_exp);
            }
            ufp64_pure prod, prod_err, err;
            two_prod_pure(ufp64_pure{a_value}, ufp64_pure{b_value}, prod, prod_err);
            two_sum_pure(hi, prod, hi, err);
            lo = add(lo, add(err, prod_err));
        }

        if (b_start < b_end) {
            const int32_t mu_i = mu[i];
            for (int p = b_start; p < b_end; ++p) {
                const int k = out_b_k[p];
                const double a_value = a_row[k];
                int32_t e = kEmptyExponent;
                int64_t sig53 = 0;
                const bool fin = decompose_double_exact(a_value, e, sig53);
                const double b_value = out_b_vals[p];
                const bool b_nonfin =
                    ((static_cast<uint64_t>(__double_as_longlong(b_value)) >> 52) & 0x7FFULL) ==
                    0x7FFULL;
                const bool in_a_tc =
                    fin &&
                    ((e != kEmptyExponent && (mu_i - (e - static_cast<int32_t>(shift_k[k]))) <=
                                                 kOutlierExponentThreshold) ||
                     (e == kEmptyExponent && b_nonfin));
                if (in_a_tc) {
                    if constexpr (ExactMode) {
                        update_cell_max_product_exponent(a_value, b_value, cell_max_exp);
                    }
                    ufp64_pure prod, prod_err, err;
                    two_prod_pure(ufp64_pure{a_value}, ufp64_pure{b_value}, prod, prod_err);
                    two_sum_pure(hi, prod, hi, err);
                    lo = add(lo, add(err, prod_err));
                }
            }
        }
    }

    if constexpr (Finalize) {
        if constexpr (ExactMode) {
            double dot_val = 0.0;
            if (!exact_dd_certificate_ok(hi, lo, cell_max_exp, K, dot_val)) {
                const int slot = atomicAdd(flag_cnt, 1);
                flag_cells[slot] = out_idx;
                return;
            }
            double out_val = dot_val;
            if (has_alpha || has_beta) {
                ufp64_pure val{dot_val};
                if (has_alpha) val = mul(val, ufp64_pure{alpha});
                if (has_beta) val = fma(ufp64_pure{beta}, ufp64_pure{C[out_idx]}, val);
                out_val = static_cast<double>(val);
            }
            C[out_idx] = out_val;
            if (sym_out && i != j) {
                C[static_cast<int64_t>(j) * static_cast<int64_t>(N) + i] = out_val;
            }
        } else {
            ufp64_pure val = add(hi, lo);
            if (has_alpha) {
                val = mul(val, ufp64_pure{alpha});
            }
            if (has_beta) {
                val = fma(ufp64_pure{beta}, ufp64_pure{C[out_idx]}, val);
            }
            const double out_val = static_cast<double>(val);
            C[out_idx] = out_val;
            if (sym_out && i != j) {
                C[static_cast<int64_t>(j) * static_cast<int64_t>(N) + i] = out_val;
            }
        }
    } else {
        acc_hi_m[out_idx] = hi.m;
        acc_hi_e[out_idx] = hi.exp;
        acc_lo_m[out_idx] = lo.m;
        acc_lo_e[out_idx] = lo.exp;
        if constexpr (ExactMode) {
            cell_max_exp_buf[out_idx] = cell_max_exp;
        }
    }
}

// --- Stage 6: Finalize C = alpha * (acc_hi + acc_lo) + beta * C in ufp64_pure ---
template <bool ExactMode>
__global__ void finalize_output_kernel(
    const int64_t* __restrict__ acc_hi_m,
    const float* __restrict__ acc_hi_e,
    const int64_t* __restrict__ acc_lo_m,
    const float* __restrict__ acc_lo_e,
    const int32_t* __restrict__ cell_max_exp_buf,
    int* __restrict__ flag_cnt,
    int64_t* __restrict__ flag_cells,
    bool has_lo,
    double* __restrict__ C,
    int64_t count,
    int N,
    int K,
    bool sym_out,
    double alpha,
    bool has_alpha,
    double beta,
    bool has_beta
) {
    const int64_t idx =
        static_cast<int64_t>(blockIdx.x) * static_cast<int64_t>(blockDim.x) + threadIdx.x;
    if (idx >= count) return;
    if (sym_out) {
        const int64_t i = idx / N;
        const int64_t j = idx - i * N;
        if (j > i) return;
    }
    const ufp64_pure hi = ufp64_pure::from_raw(acc_hi_m[idx], acc_hi_e[idx]);
    const ufp64_pure lo =
        has_lo ? ufp64_pure::from_raw(acc_lo_m[idx], acc_lo_e[idx])
               : ufp64_pure::from_raw(
                     ::fp64_emu::detail::unpacked::kOne, -::fp64_emu::detail::unpacked::kInf
                 );
    if constexpr (ExactMode) {
        double dot_val = 0.0;
        if (!exact_dd_certificate_ok(hi, lo, cell_max_exp_buf[idx], K, dot_val)) {
            const int slot = atomicAdd(flag_cnt, 1);
            flag_cells[slot] = idx;
            return;
        }
        double out_val = dot_val;
        if (has_alpha || has_beta) {
            ufp64_pure val{dot_val};
            if (has_alpha) val = mul(val, ufp64_pure{alpha});
            if (has_beta) val = fma(ufp64_pure{beta}, ufp64_pure{C[idx]}, val);
            out_val = static_cast<double>(val);
        }
        C[idx] = out_val;
        if (sym_out) {
            const int64_t i = idx / N;
            const int64_t j = idx - i * N;
            if (i != j) C[j * N + i] = out_val;
        }
    } else {
        ufp64_pure val = add(hi, lo);
        if (has_alpha) {
            val = mul(val, ufp64_pure{alpha});
        }
        if (has_beta) {
            val = fma(ufp64_pure{beta}, ufp64_pure{C[idx]}, val);
        }
        const double out_val = static_cast<double>(val);
        C[idx] = out_val;
        if (sym_out) {
            const int64_t i = idx / N;
            const int64_t j = idx - i * N;
            if (i != j) C[j * N + i] = out_val;
        }
    }
}

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace fp64_emu::dgemm_tc::detail

#endif  // FP64_EMU_DETAIL_DGEMM_TC_RECONSTRUCT_CUH
