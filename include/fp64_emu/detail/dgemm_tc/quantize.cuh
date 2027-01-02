#ifndef FP64_EMU_DETAIL_DGEMM_TC_QUANTIZE_CUH
#define FP64_EMU_DETAIL_DGEMM_TC_QUANTIZE_CUH

#include <fp64_emu/detail/dgemm_tc/crt.cuh>

namespace fp64_emu::dgemm_tc::detail {

#if defined(__CUDACC__) || defined(__CUDA__)

// --- Stage 1: Exact power-of-2 column balancing along K (100% coalesced) ---
__global__ void fill_int32_kernel(int32_t* __restrict__ dst, int n, int32_t val) {
    const int idx = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (idx < n) dst[idx] = val;
}

// Coalesced column-wise max finite exponent over row-major X[rows x cols].
__global__ void column_max_exponent_kernel(
    const double* __restrict__ X,
    int rows,
    int cols,
    int32_t* __restrict__ col_max
) {
    const int c = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (c >= cols) return;
    int32_t best = kEmptyExponent;
    const int stride = static_cast<int>(gridDim.y);
    for (int r = static_cast<int>(blockIdx.y); r < rows; r += stride) {
        const int32_t e =
            extract_col_scan_exp(X[static_cast<int64_t>(r) * static_cast<int64_t>(cols) + c]);
        if (e > best) best = e;
    }
    if (best > kEmptyExponent) {
        atomicMax(&col_max[c], best);
    }
}

__global__ void combine_column_scales_kernel(
    int K,
    const int32_t* __restrict__ col_max_exp_a,
    const int32_t* __restrict__ col_max_exp_b,
    int16_t* __restrict__ column_shift,
    int16_t* __restrict__ balanced_exponent
) {
    const int k = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (k >= K) return;
    const int32_t exp_a = col_max_exp_a[k];
    const int32_t exp_b = col_max_exp_b[k];
    if (exp_a == kNonFiniteColExp || exp_b == kNonFiniteColExp) {
        column_shift[k] = 0;
        balanced_exponent[k] = static_cast<int16_t>(kNonFiniteColExp);
    } else if (exp_a == kEmptyExponent || exp_b == kEmptyExponent) {
        column_shift[k] = 0;
        balanced_exponent[k] = static_cast<int16_t>(kEmptyExponent);
    } else {
        column_shift[k] = static_cast<int16_t>((exp_a - exp_b) >> 1);
        balanced_exponent[k] = static_cast<int16_t>((exp_a + exp_b) >> 1);
    }
}

// Row-wise max over B[K x N] (N-contiguous, 100% coalesced) combined directly with
// col_max_exp_a[k].
__global__ void column_scales_from_b_rows_kernel(
    const double* __restrict__ B,
    int N,
    int K,
    const int32_t* __restrict__ col_max_exp_a,
    int16_t* __restrict__ column_shift,
    int16_t* __restrict__ balanced_exponent
) {
    const int k = static_cast<int>(blockIdx.x);
    if (k >= K) return;
    int32_t local_eb = kEmptyExponent;
    const double* b_row = B + static_cast<int64_t>(k) * static_cast<int64_t>(N);
    for (int j = static_cast<int>(threadIdx.x); j < N; j += static_cast<int>(blockDim.x)) {
        const int32_t e = extract_col_scan_exp(b_row[j]);
        if (e > local_eb) local_eb = e;
    }
    for (int off = 16; off > 0; off >>= 1) {
        local_eb = ::max(local_eb, __shfl_down_sync(0xFFFFFFFFu, local_eb, off));
    }
    __shared__ int32_t s_eb[8];
    const int lane = static_cast<int>(threadIdx.x & 31);
    const int warp = static_cast<int>(threadIdx.x >> 5);
    if (lane == 0) s_eb[warp] = local_eb;
    __syncthreads();
    if (threadIdx.x == 0) {
        int32_t exp_b = kEmptyExponent;
        for (int w : s_eb) {
            if (w > exp_b) exp_b = w;
        }
        const int32_t exp_a = col_max_exp_a[k];
        if (exp_a == kNonFiniteColExp || exp_b == kNonFiniteColExp) {
            column_shift[k] = 0;
            balanced_exponent[k] = static_cast<int16_t>(kNonFiniteColExp);
        } else if (exp_a == kEmptyExponent || exp_b == kEmptyExponent) {
            column_shift[k] = 0;
            balanced_exponent[k] = static_cast<int16_t>(kEmptyExponent);
        } else {
            column_shift[k] = static_cast<int16_t>((exp_a - exp_b) >> 1);
            balanced_exponent[k] = static_cast<int16_t>((exp_a + exp_b) >> 1);
        }
    }
}

// --- Stage 2: Per-band row-max mu[i] of A' and col-max nu[j] of B' ---
__global__ void band_row_max_a_kernel(
    const double* __restrict__ A,
    const int* __restrict__ band_k,
    const int16_t* __restrict__ shift_k,
    int M,
    int K,
    int K_band,
    int32_t* __restrict__ mu
) {
    const int i = static_cast<int>(blockIdx.x);
    if (i >= M) return;
    int32_t best = kEmptyExponent;
    const double* a_row = A + static_cast<int64_t>(i) * static_cast<int64_t>(K);
    for (int kl = static_cast<int>(threadIdx.x); kl < K_band; kl += static_cast<int>(blockDim.x)) {
        const int k = band_k ? band_k[kl] : kl;
        const int32_t e = extract_finite_exp(a_row[k]);
        if (e != kEmptyExponent) {
            const int32_t es = e - static_cast<int32_t>(shift_k[k]);
            if (es > best) best = es;
        }
    }
    for (int off = 16; off > 0; off >>= 1) {
        best = ::max(best, __shfl_down_sync(0xFFFFFFFFu, best, off));
    }
    __shared__ int32_t s_best[8];
    const int lane = static_cast<int>(threadIdx.x & 31);
    const int warp = static_cast<int>(threadIdx.x >> 5);
    if (lane == 0) s_best[warp] = best;
    __syncthreads();
    if (threadIdx.x == 0) {
        int32_t res = kEmptyExponent;
        for (int w : s_best) {
            if (w > res) res = w;
        }
        mu[i] = res;
    }
}

// TransB == true: B[N x K] is K-contiguous -> 1 block per j.
__global__ void band_col_max_b_transposed_kernel(
    const double* __restrict__ B,
    const int* __restrict__ band_k,
    const int16_t* __restrict__ shift_k,
    int N,
    int K,
    int K_band,
    int32_t* __restrict__ nu
) {
    const int j = static_cast<int>(blockIdx.x);
    if (j >= N) return;
    int32_t best = kEmptyExponent;
    const double* b_row = B + static_cast<int64_t>(j) * static_cast<int64_t>(K);
    for (int kl = static_cast<int>(threadIdx.x); kl < K_band; kl += static_cast<int>(blockDim.x)) {
        const int k = band_k ? band_k[kl] : kl;
        const int32_t e = extract_finite_exp(b_row[k]);
        if (e != kEmptyExponent) {
            const int32_t es = e + static_cast<int32_t>(shift_k[k]);
            if (es > best) best = es;
        }
    }
    for (int off = 16; off > 0; off >>= 1) {
        best = ::max(best, __shfl_down_sync(0xFFFFFFFFu, best, off));
    }
    __shared__ int32_t s_best[8];
    const int lane = static_cast<int>(threadIdx.x & 31);
    const int warp = static_cast<int>(threadIdx.x >> 5);
    if (lane == 0) s_best[warp] = best;
    __syncthreads();
    if (threadIdx.x == 0) {
        int32_t res = kEmptyExponent;
        for (int w : s_best) {
            if (w > res) res = w;
        }
        nu[j] = res;
    }
}

// TransB == false: B[K x N] is N-contiguous -> 100% coalesced across j, striped over kl.
__global__ void band_col_max_b_kernel(
    const double* __restrict__ B,
    const int* __restrict__ band_k,
    const int16_t* __restrict__ shift_k,
    int N,
    int K_band,
    int32_t* __restrict__ nu
) {
    const int j = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (j >= N) return;
    int32_t best = kEmptyExponent;
    const int stride = static_cast<int>(gridDim.y);
    for (int kl = static_cast<int>(blockIdx.y); kl < K_band; kl += stride) {
        const int k = band_k ? band_k[kl] : kl;
        const int32_t e =
            extract_finite_exp(B[static_cast<int64_t>(k) * static_cast<int64_t>(N) + j]);
        if (e != kEmptyExponent) {
            const int32_t es = e + static_cast<int32_t>(shift_k[k]);
            if (es > best) best = es;
        }
    }
    if (best > kEmptyExponent) {
        atomicMax(&nu[j], best);
    }
}

// --- Stage 3: Quantize A_strip (M_sub x K_pad) and B (N_pad x K_pad) into 18 int8 slices ---
// Records up to kInlineOutlierCapacity outliers/row or col inline so CSR rescan is skipped on the
// common path.
__global__ void quantize_a_strip_kernel(
    const double* __restrict__ A,
    const int* __restrict__ band_k,
    const int16_t* __restrict__ shift_k,
    const int32_t* __restrict__ mu,
    int row_offset,
    int M_sub,
    int M_pad,
    int K,
    int K_band,
    int K_pad,
    int8_t* __restrict__ A_s8,
    int64_t stride_a,
    int* __restrict__ out_row_counts,
    int* __restrict__ fast_a_k,
    double* __restrict__ fast_a_vals,
    int* __restrict__ fast_b_k,
    double* __restrict__ fast_b_vals,
    int N_sym,
    int* __restrict__ out_overflow
) {
    const int row_l = static_cast<int>(blockIdx.y);
    const int kl = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (row_l >= M_pad || kl >= K_pad) return;

    const int i = row_offset + row_l;
    uint64_t q_lo = 0ULL;
    int32_t q_hi = 0;
    if (row_l < M_sub && kl < K_band) {
        const int k = band_k ? band_k[kl] : kl;
        const double val = A[static_cast<int64_t>(i) * static_cast<int64_t>(K) + k];
        const int32_t mu_i = mu[i];
        int32_t e = kEmptyExponent;
        int64_t sig53 = 0;
        const bool fin = decompose_double_exact(val, e, sig53);
        bool is_out = !fin;
        if (fin && e != kEmptyExponent) {
            const int32_t es = e - static_cast<int32_t>(shift_k[k]);
            const int32_t diff = mu_i - es;
            if (diff <= kExponentWindowBits) {
                const int sh = kExponentWindowBits - diff;
                q_lo = static_cast<uint64_t>(sig53) << sh;
                q_hi = (sh == 0) ? static_cast<int32_t>(sig53 >> 63)
                                 : static_cast<int32_t>(sig53 >> (64 - sh));
            } else {
                is_out = true;
            }
        }
        if (is_out) {
            const int slot = atomicAdd(&out_row_counts[i], 1);
            if (slot < kInlineOutlierCapacity) {
                const int64_t fidx = static_cast<int64_t>(i) * kInlineOutlierCapacity + slot;
                fast_a_k[fidx] = k;
                fast_a_vals[fidx] = val;
                if (fast_b_k != nullptr) {
                    const int64_t bidx = static_cast<int64_t>(slot) * N_sym + i;
                    fast_b_k[bidx] = k;
                    fast_b_vals[bidx] = val;
                }
            } else {
                atomicExch(out_overflow, 1);
            }
        }
    }

    uint32_t bal_lo, bal_hi;
    int32_t b8;
    to_balanced9(q_lo, q_hi, bal_lo, bal_hi, b8);
    const int64_t elem_off = static_cast<int64_t>(row_l) * static_cast<int64_t>(K_pad) + kl;

    [&]<int... Ps>(std::integer_sequence<int, Ps...>) {
        ((A_s8[static_cast<int64_t>(Ps) * stride_a + elem_off] =
              reduce_balanced9_mod_s8<Ps>(bal_lo, bal_hi, b8)),
         ...);
    }(std::make_integer_sequence<int, kNumModuli>{});
}

// TransB == true: B[N x K] is already K-contiguous -> direct coalesced read & write.
__global__ void quantize_b_transposed_kernel(
    const double* __restrict__ B,
    const int* __restrict__ band_k,
    const int16_t* __restrict__ shift_k,
    const int32_t* __restrict__ nu,
    int N,
    int N_pad,
    int K,
    int K_band,
    int K_pad,
    int8_t* __restrict__ B_s8,
    int64_t stride_b,
    int* __restrict__ out_col_counts,
    int* __restrict__ fast_b_k,
    double* __restrict__ fast_b_vals,
    int* __restrict__ out_overflow
) {
    const int j = static_cast<int>(blockIdx.y);
    const int kl = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (j >= N_pad || kl >= K_pad) return;

    uint64_t q_lo = 0ULL;
    int32_t q_hi = 0;
    if (j < N && kl < K_band) {
        const int k = band_k ? band_k[kl] : kl;
        const double val = B[static_cast<int64_t>(j) * static_cast<int64_t>(K) + k];
        const int32_t nu_j = nu[j];
        int32_t e = kEmptyExponent;
        int64_t sig53 = 0;
        const bool fin = decompose_double_exact(val, e, sig53);
        bool is_out = !fin;
        if (fin && e != kEmptyExponent) {
            const int32_t es = e + static_cast<int32_t>(shift_k[k]);
            const int32_t diff = nu_j - es;
            if (diff <= kExponentWindowBits) {
                const int sh = kExponentWindowBits - diff;
                q_lo = static_cast<uint64_t>(sig53) << sh;
                q_hi = (sh == 0) ? static_cast<int32_t>(sig53 >> 63)
                                 : static_cast<int32_t>(sig53 >> (64 - sh));
            } else {
                is_out = true;
            }
        }
        if (is_out) {
            const int slot = atomicAdd(&out_col_counts[j], 1);
            if (slot < kInlineOutlierCapacity) {
                const int64_t fidx = static_cast<int64_t>(slot) * N + j;
                fast_b_k[fidx] = k;
                fast_b_vals[fidx] = val;
            } else {
                atomicExch(out_overflow, 1);
            }
        }
    }

    uint32_t bal_lo, bal_hi;
    int32_t b8;
    to_balanced9(q_lo, q_hi, bal_lo, bal_hi, b8);
    const int64_t elem_off = static_cast<int64_t>(j) * static_cast<int64_t>(K_pad) + kl;

    [&]<int... Ps>(std::integer_sequence<int, Ps...>) {
        ((B_s8[static_cast<int64_t>(Ps) * stride_b + elem_off] =
              reduce_balanced9_mod_s8<Ps>(bal_lo, bal_hi, b8)),
         ...);
    }(std::make_integer_sequence<int, kNumModuli>{});
}

// TransB == false: 32x32 shared-memory transpose tile reads B[k, j] coalesced along j and writes
// B_s8[p][j][kl] coalesced along kl (0 bank conflicts).
__global__ void quantize_b_kernel(
    const double* __restrict__ B,
    const int* __restrict__ band_k,
    const int16_t* __restrict__ shift_k,
    const int32_t* __restrict__ nu,
    int N,
    int N_pad,
    int K_band,
    int K_pad,
    int8_t* __restrict__ B_s8,
    int64_t stride_b,
    int* __restrict__ out_col_counts,
    int* __restrict__ fast_b_k,
    double* __restrict__ fast_b_vals,
    int* __restrict__ out_overflow
) {
    __shared__ double sB[32][33];
    __shared__ int sK[32];
    __shared__ int16_t sShift[32];

    const int tx = static_cast<int>(threadIdx.x);
    const int ty = static_cast<int>(threadIdx.y);
    const int j0 = static_cast<int>(blockIdx.x) * 32;
    const int k0 = static_cast<int>(blockIdx.y) * 32;

    if (ty == 0) {
        const int kl_l = k0 + tx;
        if (kl_l < K_band) {
            const int k = band_k ? band_k[kl_l] : kl_l;
            sK[tx] = k;
            sShift[tx] = shift_k[k];
        } else {
            sK[tx] = 0;
            sShift[tx] = 0;
        }
    }
    __syncthreads();

    // Load tile coalesced along j = j0 + tx.
    const int j_ld = j0 + tx;
    const int kl_ld = k0 + ty;
    if (j_ld < N && kl_ld < K_band) {
        const int k = sK[ty];
        sB[ty][tx] = B[static_cast<int64_t>(k) * static_cast<int64_t>(N) + j_ld];
    } else {
        sB[ty][tx] = 0.0;
    }
    __syncthreads();

    // Quantize and store coalesced along kl = k0 + tx.
    const int j = j0 + ty;
    const int kl = k0 + tx;
    if (j >= N_pad || kl >= K_pad) return;

    uint64_t q_lo = 0ULL;
    int32_t q_hi = 0;
    if (j < N && kl < K_band) {
        const double val = sB[tx][ty];
        const int32_t nu_j = nu[j];
        int32_t e = kEmptyExponent;
        int64_t sig53 = 0;
        const bool fin = decompose_double_exact(val, e, sig53);
        bool is_out = !fin;
        if (fin && e != kEmptyExponent) {
            const int32_t es = e + static_cast<int32_t>(sShift[tx]);
            const int32_t diff = nu_j - es;
            if (diff <= kExponentWindowBits) {
                const int sh = kExponentWindowBits - diff;
                q_lo = static_cast<uint64_t>(sig53) << sh;
                q_hi = (sh == 0) ? static_cast<int32_t>(sig53 >> 63)
                                 : static_cast<int32_t>(sig53 >> (64 - sh));
            } else {
                is_out = true;
            }
        }
        if (is_out) {
            const int slot = atomicAdd(&out_col_counts[j], 1);
            if (slot < kInlineOutlierCapacity) {
                const int64_t fidx = static_cast<int64_t>(slot) * N + j;
                fast_b_k[fidx] = sK[tx];
                fast_b_vals[fidx] = val;
            } else {
                atomicExch(out_overflow, 1);
            }
        }
    }

    uint32_t bal_lo, bal_hi;
    int32_t b8;
    to_balanced9(q_lo, q_hi, bal_lo, bal_hi, b8);
    const int64_t elem_off = static_cast<int64_t>(j) * static_cast<int64_t>(K_pad) + kl;

    [&]<int... Ps>(std::integer_sequence<int, Ps...>) {
        ((B_s8[static_cast<int64_t>(Ps) * stride_b + elem_off] =
              reduce_balanced9_mod_s8<Ps>(bal_lo, bal_hi, b8)),
         ...);
    }(std::make_integer_sequence<int, kNumModuli>{});
}

// Deterministic ascending-k insertion sort for inline outlier arrays (<= kInlineOutlierCapacity=32
// items). Guarantees 100% bit-reproducible summation order identical to the CSR path.
__global__ void sort_inline_outliers_a_kernel(
    const int* __restrict__ out_row_counts,
    int* __restrict__ fast_a_k,
    double* __restrict__ fast_a_vals,
    int row_offset,
    int M_sub
) {
    const int row_l = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (row_l >= M_sub) return;
    const int i = row_offset + row_l;
    const int cnt = out_row_counts[i];
    if (cnt <= 1 || cnt > kInlineOutlierCapacity) return;
    const int64_t base = static_cast<int64_t>(i) * kInlineOutlierCapacity;
    for (int p = 1; p < cnt; ++p) {
        const int key_k = fast_a_k[base + p];
        const double key_v = fast_a_vals[base + p];
        int q = p - 1;
        while (q >= 0 && fast_a_k[base + q] > key_k) {
            fast_a_k[base + q + 1] = fast_a_k[base + q];
            fast_a_vals[base + q + 1] = fast_a_vals[base + q];
            --q;
        }
        fast_a_k[base + q + 1] = key_k;
        fast_a_vals[base + q + 1] = key_v;
    }
}

__global__ void sort_inline_outliers_b_kernel(
    const int* __restrict__ out_col_counts,
    int* __restrict__ fast_b_k,
    double* __restrict__ fast_b_vals,
    int N
) {
    const int j = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (j >= N) return;
    const int cnt = out_col_counts[j];
    if (cnt <= 1 || cnt > kInlineOutlierCapacity) return;
    for (int p = 1; p < cnt; ++p) {
        const int64_t pidx = static_cast<int64_t>(p) * N + j;
        const int key_k = fast_b_k[pidx];
        const double key_v = fast_b_vals[pidx];
        int q = p - 1;
        while (q >= 0 && fast_b_k[static_cast<int64_t>(q) * N + j] > key_k) {
            fast_b_k[static_cast<int64_t>(q + 1) * N + j] =
                fast_b_k[static_cast<int64_t>(q) * N + j];
            fast_b_vals[static_cast<int64_t>(q + 1) * N + j] =
                fast_b_vals[static_cast<int64_t>(q) * N + j];
            --q;
        }
        fast_b_k[static_cast<int64_t>(q + 1) * N + j] = key_k;
        fast_b_vals[static_cast<int64_t>(q + 1) * N + j] = key_v;
    }
}

// Pure ufp64 scaling for K <= 0 with beta != 0 (zero FP64 SASS).
__global__ void scale_matrix_beta_kernel(double* __restrict__ C, int64_t count, double beta) {
    const int64_t idx =
        static_cast<int64_t>(blockIdx.x) * static_cast<int64_t>(blockDim.x) + threadIdx.x;
    if (idx >= count) return;
    C[idx] = static_cast<double>(mul(ufp64{beta}, ufp64{C[idx]}));
}

    // Track maximum term exponent for rigorous DD error certificate in ExactMode.

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace fp64_emu::dgemm_tc::detail

#endif  // FP64_EMU_DETAIL_DGEMM_TC_QUANTIZE_CUH
