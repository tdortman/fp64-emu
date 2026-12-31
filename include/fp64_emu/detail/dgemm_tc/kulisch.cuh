#ifndef FP64_EMU_DETAIL_DGEMM_TC_KULISCH_CUH
#define FP64_EMU_DETAIL_DGEMM_TC_KULISCH_CUH

#include <fp64_emu/detail/dgemm_tc/crt.cuh>

namespace fp64_emu::dgemm_tc::detail {

#if defined(__CUDACC__) || defined(__CUDA__)

// --- Exact Kulisch superaccumulator (zero FP64 SASS, exact fl(A*B) for all K <= 2^28) ---
FP64_EMU_DEVICE void kulisch_accum_product(
    int64_t* smem_acc,
    double av,
    double bv,
    bool& has_nan,
    bool& has_pos_inf,
    bool& has_neg_inf
) noexcept {
    const auto abits = static_cast<uint64_t>(__double_as_longlong(av));
    const auto bbits = static_cast<uint64_t>(__double_as_longlong(bv));
    const auto aexp = static_cast<uint32_t>((abits >> 52) & 0x7FFULL);
    const auto bexp = static_cast<uint32_t>((bbits >> 52) & 0x7FFULL);
    const uint64_t afrac = abits & 0x000FFFFFFFFFFFFFULL;
    const uint64_t bfrac = bbits & 0x000FFFFFFFFFFFFFULL;
    const bool a_zero = (aexp == 0u && afrac == 0ULL);
    const bool b_zero = (bexp == 0u && bfrac == 0ULL);
    const bool a_nan = (aexp == 0x7FFu && afrac != 0ULL);
    const bool b_nan = (bexp == 0x7FFu && bfrac != 0ULL);
    const bool a_inf = (aexp == 0x7FFu && afrac == 0ULL);
    const bool b_inf = (bexp == 0x7FFu && bfrac == 0ULL);
    if (a_nan || b_nan || (a_inf && b_zero) || (b_inf && a_zero)) {
        has_nan = true;
        return;
    }
    if (a_inf || b_inf) {
        const bool neg = (((abits ^ bbits) >> 63) != 0ULL);
        if (neg)
            has_neg_inf = true;
        else
            has_pos_inf = true;
        return;
    }
    if (a_zero || b_zero) return;

    int32_t exp_a = kEmptyExponent, exp_b = kEmptyExponent;
    int64_t sa = 0, sb = 0;
    decompose_double_exact(av, exp_a, sa);
    decompose_double_exact(bv, exp_b, sb);
    const bool p_neg = (sa < 0) ^ (sb < 0);
    const uint64_t ma = (sa < 0) ? static_cast<uint64_t>(-sa) : static_cast<uint64_t>(sa);
    const uint64_t mb = (sb < 0) ? static_cast<uint64_t>(-sb) : static_cast<uint64_t>(sb);
    const uint64_t p_lo = ma * mb;
    const auto p_hi = static_cast<uint64_t>(__umul64hi(ma, mb));

    const int bit_pos = (exp_a + exp_b - 104) - kKulischBitBase;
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
    FP64_EMU_UNROLL
    for (int t = 0; t < 5; ++t) {
        if (w[t] != 0u) {
            const int64_t delta = p_neg ? -static_cast<int64_t>(w[t]) : static_cast<int64_t>(w[t]);
            atomicAdd(
                reinterpret_cast<unsigned long long*>(&smem_acc[idx + t]),
                static_cast<unsigned long long>(delta)
            );
        }
    }
}

FP64_EMU_DEVICE bool kulisch_extract_top64(
    int64_t* smem_acc,
    bool& neg_out,
    int32_t& exp_true_out,
    uint64_t& top64_out,
    bool& tail_sticky_out
) noexcept {
    int64_t carry = 0;
    for (int b = 0; b < kKulischBuckets; ++b) {
        const int64_t v = smem_acc[b] + carry;
        smem_acc[b] = static_cast<int64_t>(static_cast<uint32_t>(v & 0xFFFFFFFFLL));
        carry = v >> 32;
    }

    const bool neg = (carry < 0);
    if (neg) {
        uint64_t borrow = 0ULL;
        for (int b = 0; b < kKulischBuckets; ++b) {
            const uint64_t diff =
                (0ULL - static_cast<uint64_t>(static_cast<uint32_t>(smem_acc[b]))) - borrow;
            smem_acc[b] = static_cast<int64_t>(static_cast<uint32_t>(diff));
            borrow = (diff >> 63) & 1ULL;
        }
    }

    int top_b = -1;
    for (int b = kKulischBuckets - 1; b >= 0; --b) {
        if (static_cast<uint32_t>(smem_acc[b]) != 0u) {
            top_b = b;
            break;
        }
    }
    if (top_b < 0) {
        return false;
    }

    const auto u0 = static_cast<uint32_t>(smem_acc[top_b]);
    const uint32_t u1 = (top_b >= 1) ? static_cast<uint32_t>(smem_acc[top_b - 1]) : 0u;
    const uint32_t u2 = (top_b >= 2) ? static_cast<uint32_t>(smem_acc[top_b - 2]) : 0u;
    const int lz = __clz(static_cast<int>(u0));
    exp_true_out = kKulischBitBase + top_b * 32 + (31 - lz);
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
        if (static_cast<uint32_t>(smem_acc[b]) != 0u) {
            tail_sticky = true;
            break;
        }
    }
    neg_out = neg;
    top64_out = top64;
    tail_sticky_out = tail_sticky;
    return true;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE double kulisch_finalize_to_double(
    int64_t* smem_acc,
    bool any_nan,
    bool any_pos_inf,
    bool any_neg_inf
) noexcept {
    if (any_nan || (any_pos_inf && any_neg_inf)) {
        return __longlong_as_double(0x7FF8000000000000LL);
    }
    if (any_pos_inf) {
        return __longlong_as_double(0x7FF0000000000000LL);
    }
    if (any_neg_inf) {
        return __longlong_as_double(static_cast<long long>(0xFFF0000000000000ULL));
    }

    bool neg = false;
    int32_t exp_true = 0;
    uint64_t top64 = 0ULL;
    bool tail_sticky = false;
    if (!kulisch_extract_top64(smem_acc, neg, exp_true, top64, tail_sticky)) {
        return 0.0;
    }
    return round_top64_to_double_rne(neg, exp_true, top64, tail_sticky);
}

FP64_EMU_DEVICE void kulisch_finalize_to_interval(
    int64_t* smem_acc,
    bool any_nan,
    bool any_pos_inf,
    bool any_neg_inf,
    double& out_lo,
    double& out_hi
) noexcept {
    if (any_nan || (any_pos_inf && any_neg_inf)) {
        const double qnan = __longlong_as_double(0x7FF8000000000000LL);
        out_lo = qnan;
        out_hi = qnan;
        return;
    }
    if (any_pos_inf) {
        const double pinf = __longlong_as_double(0x7FF0000000000000LL);
        out_lo = pinf;
        out_hi = pinf;
        return;
    }
    if (any_neg_inf) {
        const double ninf = __longlong_as_double(static_cast<long long>(0xFFF0000000000000ULL));
        out_lo = ninf;
        out_hi = ninf;
        return;
    }

    bool neg = false;
    int32_t exp_true = 0;
    uint64_t top64 = 0ULL;
    bool tail_sticky = false;
    if (!kulisch_extract_top64(smem_acc, neg, exp_true, top64, tail_sticky)) {
        out_lo = 0.0;
        out_hi = 0.0;
        return;
    }
    round_top64_to_double_rd_ru(neg, exp_true, top64, tail_sticky, out_lo, out_hi);
}

// Warp-cooperative exact Kulisch dot product for flagged cells in gemm_exact_tc (8 warps/block).
template <bool TransB, bool IntervalOut = false>
__global__ void exact_kulisch_cells_kernel(
    const double* __restrict__ A,
    const double* __restrict__ B,
    double* __restrict__ C,
    double* __restrict__ C_hi,
    const int64_t* __restrict__ flag_cells,
    int num_flagged,
    int N,
    int K,
    double alpha,
    bool has_alpha,
    double beta,
    bool has_beta,
    bool sym_out
) {
    constexpr int kWarpsPerBlock = 8;
    __shared__ int64_t s_acc[kWarpsPerBlock][kKulischBuckets];

    const int warp_local = static_cast<int>(threadIdx.x) >> 5;
    const int lane = static_cast<int>(threadIdx.x) & 31;
    const int cell_idx = static_cast<int>(blockIdx.x) * kWarpsPerBlock + warp_local;
    if (cell_idx >= num_flagged) return;

    int64_t* w_acc = s_acc[warp_local];
    for (int b = lane; b < kKulischBuckets; b += 32) {
        w_acc[b] = 0LL;
    }
    __syncwarp();

    const int64_t out_idx = flag_cells[cell_idx];
    const int i = static_cast<int>(out_idx / N);
    const int j = static_cast<int>(out_idx - static_cast<int64_t>(i) * N);
    const double* a_row = A + static_cast<int64_t>(i) * static_cast<int64_t>(K);

    bool has_nan = false, has_pos_inf = false, has_neg_inf = false;
    for (int k = lane; k < K; k += 32) {
        const double av = a_row[k];
        const double bv = TransB ? B[static_cast<int64_t>(j) * static_cast<int64_t>(K) + k]
                                 : B[static_cast<int64_t>(k) * static_cast<int64_t>(N) + j];
        kulisch_accum_product(w_acc, av, bv, has_nan, has_pos_inf, has_neg_inf);
    }
    __syncwarp();

    const bool any_nan = __any_sync(0xFFFFFFFFu, has_nan);
    const bool any_pos_inf = __any_sync(0xFFFFFFFFu, has_pos_inf);
    const bool any_neg_inf = __any_sync(0xFFFFFFFFu, has_neg_inf);
    if (lane == 0) {
        if constexpr (IntervalOut) {
            double lo_v = 0.0, hi_v = 0.0;
            kulisch_finalize_to_interval(w_acc, any_nan, any_pos_inf, any_neg_inf, lo_v, hi_v);
            if (C != nullptr) {
                C[out_idx] = lo_v;
                if (sym_out && i != j) {
                    C[static_cast<int64_t>(j) * static_cast<int64_t>(N) + i] = lo_v;
                }
            }
            if (C_hi != nullptr) {
                C_hi[out_idx] = hi_v;
                if (sym_out && i != j) {
                    C_hi[static_cast<int64_t>(j) * static_cast<int64_t>(N) + i] = hi_v;
                }
            }
        } else {
            double out_val = kulisch_finalize_to_double(w_acc, any_nan, any_pos_inf, any_neg_inf);
            if (has_alpha || has_beta) {
                ufp64 val{out_val};
                if (has_alpha) val = mul(val, ufp64{alpha});
                if (has_beta) val = fma(ufp64{beta}, ufp64{C[out_idx]}, val);
                out_val = static_cast<double>(val);
            }
            C[out_idx] = out_val;
            if (sym_out && i != j) {
                C[static_cast<int64_t>(j) * static_cast<int64_t>(N) + i] = out_val;
            }
        }
    }
}

// Standalone exact Kulisch GEMM reference kernel (exact fl(A * B), or [fl_RD, fl_RU], zero FP64
// SASS).
template <bool TransB, bool IntervalOut = false>
__global__ void exact_kulisch_gemm_kernel(
    const double* __restrict__ A,
    const double* __restrict__ B,
    double* __restrict__ C,
    double* __restrict__ C_hi,
    int M,
    int N,
    int K
) {
    constexpr int kWarpsPerBlock = 8;
    __shared__ int64_t s_acc[kWarpsPerBlock][kKulischBuckets];

    const int warp_local = static_cast<int>(threadIdx.x) >> 5;
    const int lane = static_cast<int>(threadIdx.x) & 31;
    const int64_t total = static_cast<int64_t>(M) * static_cast<int64_t>(N);
    const int64_t cell = static_cast<int64_t>(blockIdx.x) * kWarpsPerBlock + warp_local;
    if (cell >= total) return;

    int64_t* w_acc = s_acc[warp_local];
    for (int b = lane; b < kKulischBuckets; b += 32) {
        w_acc[b] = 0LL;
    }
    __syncwarp();

    const int i = static_cast<int>(cell / N);
    const int j = static_cast<int>(cell - static_cast<int64_t>(i) * N);
    const double* a_row = A + static_cast<int64_t>(i) * static_cast<int64_t>(K);

    bool has_nan = false, has_pos_inf = false, has_neg_inf = false;
    for (int k = lane; k < K; k += 32) {
        const double av = a_row[k];
        const double bv = TransB ? B[static_cast<int64_t>(j) * static_cast<int64_t>(K) + k]
                                 : B[static_cast<int64_t>(k) * static_cast<int64_t>(N) + j];
        kulisch_accum_product(w_acc, av, bv, has_nan, has_pos_inf, has_neg_inf);
    }
    __syncwarp();

    const bool any_nan = __any_sync(0xFFFFFFFFu, has_nan);
    const bool any_pos_inf = __any_sync(0xFFFFFFFFu, has_pos_inf);
    const bool any_neg_inf = __any_sync(0xFFFFFFFFu, has_neg_inf);
    if (lane == 0) {
        if constexpr (IntervalOut) {
            double lo_v = 0.0, hi_v = 0.0;
            kulisch_finalize_to_interval(w_acc, any_nan, any_pos_inf, any_neg_inf, lo_v, hi_v);
            if (C != nullptr) C[cell] = lo_v;
            if (C_hi != nullptr) C_hi[cell] = hi_v;
        } else {
            C[cell] = kulisch_finalize_to_double(w_acc, any_nan, any_pos_inf, any_neg_inf);
        }
    }
}

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace fp64_emu::dgemm_tc::detail

#endif  // FP64_EMU_DETAIL_DGEMM_TC_KULISCH_CUH
