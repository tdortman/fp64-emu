#ifndef FP64_EMU_DGEMM_CUH
#define FP64_EMU_DGEMM_CUH

#include "detail/config.cuh"
#include "dual_pipe.cuh"
#include "ufp64.cuh"
#include "ufp64_pure.cuh"

#include <cuda/launch>
#include <cuda/stream>

#include <algorithm>
#include <cstdint>

// Bit-exact K-order IEEE-754 row-major DGEMM: C[M x N] = A[M x K] * B[K x N].
//
// Both native and emulated pipelines accumulate in strict ascending k = 0 .. K-1 order using
// rounded FMA (never executing dummy FMA past K), guaranteeing 0-ULP bit-identity across solo
// native, solo ufp64, solo ufp64_pure (zero FP64 SASS), and work-stealing dual-pipe runs.
//
// Emulated tiles pre-split A and B mantissas into balanced signed radix-2^32 limbs (m0, m1) and
// pre-bias A exponents by +4.0f once when staging into 2-stage double-buffered 32-bit SoA shared
// memory, eliminating per-FMA limb splits, +4.0f exponent adds, and 64-bit SMEM bank conflicts.

namespace fp64_emu::dgemm {

inline constexpr int kBM = 32;
inline constexpr int kBN = 32;
inline constexpr int kBK_Nat = 8;
inline constexpr int kBK_Emu = 8;
inline constexpr int kThreads = 128;

enum class mode {
    dual_pipe,
    ufp64_exact,
    ufp64_pure_exact,
    native,
};

#if defined(__CUDACC__) || defined(__CUDA__)

FP64_EMU_DEVICE void
swizzled_tile_coords(int tile_id, int num_tm, int num_tn, int& bm, int& bn) noexcept {
    constexpr int kGroupM = 8;
    const int tiles_per_group = kGroupM * num_tn;
    const int group_id = tile_id / tiles_per_group;
    const int first_m = group_id * kGroupM;
    const int group_size_m = min(num_tm - first_m, kGroupM);
    const int in_group = tile_id - group_id * tiles_per_group;
    bm = (first_m + (in_group % group_size_m)) * kBM;
    bn = (in_group / group_size_m) * kBN;
}

FP64_EMU_DEVICE void cp_async_f64(double* dst, const double* src, bool in_bounds) noexcept {
    auto smem_addr = static_cast<uint32_t>(__cvta_generic_to_shared(dst));
    int src_bytes = in_bounds ? 8 : 0;
    asm volatile("cp.async.ca.shared::cta.global.L2::128B [%0], [%1], 8, %2;"
                 :
                 : "r"(smem_addr), "l"(src), "r"(src_bytes)
                 : "memory");
}

FP64_EMU_DEVICE void cp_async_commit() noexcept {
    asm volatile("cp.async.commit_group;" ::: "memory");
}

template <int Pending>
FP64_EMU_DEVICE void cp_async_wait() noexcept {
    asm volatile("cp.async.wait_group %0;" : : "n"(Pending) : "memory");
}

FP64_EMU_DEVICE_NOINLINE void dgemm_tile_native(
    const double* __restrict__ A,
    const double* __restrict__ B,
    double* __restrict__ C,
    int M,
    int N,
    int K,
    int bm,
    int bn,
    double (*sA)[kBK_Nat][kBM + 2],
    double (*sB)[kBK_Nat][kBN]
) noexcept {
    const int tid = static_cast<int>(threadIdx.x);
    const int tx = tid & 15;
    const int ty = tid >> 4;

    // 128 threads copy 32 x 8 = 256 elements per tile (2 cp.async/thread for A and 2 for B).
    const int a_k = tid & 7;
    const int a_m_base = tid >> 3;  // 0..15, stride 16 for s=0,1
    const int b_n = tid & 31;
    const int b_k_base = tid >> 5;  // 0..3, stride 4 for s=0,1

    double acc[4][2] = {};
    if (K <= 0) return;

    auto issue_stage = [&](int stage, int k0) {
        const int gk_a = k0 + a_k;
        FP64_EMU_UNROLL
        for (int s = 0; s < 2; ++s) {
            const int m_loc = a_m_base + s * 16;
            const int gm = bm + m_loc;
            const bool ok = (gm < M && gk_a < K);
            const double* src =
                ok ? (A + static_cast<int64_t>(gm) * static_cast<int64_t>(K) + gk_a) : A;
            cp_async_f64(&sA[stage][a_k][m_loc], src, ok);
        }
        const int gn_b = bn + b_n;
        FP64_EMU_UNROLL
        for (int s = 0; s < 2; ++s) {
            const int k_loc = b_k_base + s * 4;
            const int gk = k0 + k_loc;
            const bool ok = (gk < K && gn_b < N);
            const double* src =
                ok ? (B + static_cast<int64_t>(gk) * static_cast<int64_t>(N) + gn_b) : B;
            cp_async_f64(&sB[stage][k_loc][b_n], src, ok);
        }
        cp_async_commit();
    };

    // Prologue: async copy stage 0 directly from L2/DRAM into SMEM (zero staging registers).
    int stage = 0;
    issue_stage(0, 0);
    cp_async_wait<0>();
    __syncthreads();

    for (int k0 = 0; k0 < K; k0 += kBK_Nat) {
        const int next_k0 = k0 + kBK_Nat;
        const int next_stage = stage ^ 1;
        if (next_k0 < K) {
            issue_stage(next_stage, next_k0);
        }

        const int k_lim = min(kBK_Nat, K - k0);
        if (k_lim == kBK_Nat) {
            FP64_EMU_UNROLL
            for (int kk = 0; kk < kBK_Nat; ++kk) {
                double a_reg[4];
                double b_reg[2];
                FP64_EMU_UNROLL
                for (int r = 0; r < 4; ++r) a_reg[r] = sA[stage][kk][ty + r * 8];
                FP64_EMU_UNROLL
                for (int c = 0; c < 2; ++c) b_reg[c] = sB[stage][kk][tx + c * 16];
                FP64_EMU_UNROLL
                for (int r = 0; r < 4; ++r) {
                    FP64_EMU_UNROLL
                    for (int c = 0; c < 2; ++c) {
                        acc[r][c] = __fma_rn(a_reg[r], b_reg[c], acc[r][c]);
                    }
                }
            }
        } else {
            for (int kk = 0; kk < k_lim; ++kk) {
                double a_reg[4];
                double b_reg[2];
                FP64_EMU_UNROLL
                for (int r = 0; r < 4; ++r) a_reg[r] = sA[stage][kk][ty + r * 8];
                FP64_EMU_UNROLL
                for (int c = 0; c < 2; ++c) b_reg[c] = sB[stage][kk][tx + c * 16];
                FP64_EMU_UNROLL
                for (int r = 0; r < 4; ++r) {
                    FP64_EMU_UNROLL
                    for (int c = 0; c < 2; ++c) {
                        acc[r][c] = __fma_rn(a_reg[r], b_reg[c], acc[r][c]);
                    }
                }
            }
        }

        if (next_k0 < K) {
            cp_async_wait<0>();
            __syncthreads();
            stage = next_stage;
        }
    }

    FP64_EMU_UNROLL
    for (int r = 0; r < 4; ++r) {
        const int gm = bm + ty + r * 8;
        if (gm < M) {
            double* c_row = C + static_cast<int64_t>(gm) * static_cast<int64_t>(N);
            FP64_EMU_UNROLL
            for (int c = 0; c < 2; ++c) {
                const int gn = bn + tx + c * 16;
                if (gn < N) {
                    c_row[gn] = acc[r][c];
                }
            }
        }
    }
}

template <ufp64_like U>
FP64_EMU_DEVICE_NOINLINE void dgemm_tile_emu(
    const double* __restrict__ A,
    const double* __restrict__ B,
    double* __restrict__ C,
    int M,
    int N,
    int K,
    int bm,
    int bn,
    int2 (*sA_m)[kBK_Emu][kBM + 2],
    float (*sA_e)[kBK_Emu][kBM + 4],
    int2 (*sB_m)[kBK_Emu][kBN],
    float (*sB_e)[kBK_Emu][kBN]
) noexcept {
    const int tid = static_cast<int>(threadIdx.x);
    const int tx = tid & 15;
    const int ty = tid >> 4;

    // 128 threads load 32 x 8 = 256 elements per tile (2 loads/thread for A and 2 for B).
    const int a_k = tid & 7;
    const int a_m_base = tid >> 3;  // 0..15, stride 16 for s=0,1
    const int b_n = tid & 31;
    const int b_k_base = tid >> 5;  // 0..3, stride 4 for s=0,1

    U acc[4][2];
    const U zero = U::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    FP64_EMU_UNROLL
    for (auto& row : acc) {
        FP64_EMU_UNROLL
        for (auto& val : row) val = zero;
    }
    if (K <= 0) return;

    auto store_a = [&](int stage, int s, double val) {
        U u{val};
        const int m_loc = a_m_base + s * 16;
        sA_m[stage][a_k][m_loc] =
            make_int2(static_cast<int32_t>(u.m), static_cast<int32_t>((u.m + 0x80000000LL) >> 32));
        sA_e[stage][a_k][m_loc] = __fadd_rn(u.exp, 4.0f);
    };
    auto store_b = [&](int stage, int s, double val) {
        U u{val};
        const int k_loc = b_k_base + s * 4;
        sB_m[stage][k_loc][b_n] =
            make_int2(static_cast<int32_t>(u.m), static_cast<int32_t>((u.m + 0x80000000LL) >> 32));
        sB_e[stage][k_loc][b_n] = u.exp;
    };

    // Prologue: load stage 0.
    {
        const int gk_a = a_k;
        FP64_EMU_UNROLL
        for (int s = 0; s < 2; ++s) {
            const int gm = bm + a_m_base + s * 16;
            double val = (gm < M && gk_a < K)
                             ? A[static_cast<int64_t>(gm) * static_cast<int64_t>(K) + gk_a]
                             : 0.0;
            store_a(0, s, val);
        }
        const int gn_b = bn + b_n;
        FP64_EMU_UNROLL
        for (int s = 0; s < 2; ++s) {
            const int gk = b_k_base + s * 4;
            double val = (gk < K && gn_b < N)
                             ? B[static_cast<int64_t>(gk) * static_cast<int64_t>(N) + gn_b]
                             : 0.0;
            store_b(0, s, val);
        }
    }
    __syncthreads();

    int stage = 0;
    for (int k0 = 0; k0 < K; k0 += kBK_Emu) {
        const int next_k0 = k0 + kBK_Emu;
        const int next_stage = stage ^ 1;
        double a_pf[2];
        double b_pf[2];
        if (next_k0 < K) {
            const int gk_a = next_k0 + a_k;
            FP64_EMU_UNROLL
            for (int s = 0; s < 2; ++s) {
                const int gm = bm + a_m_base + s * 16;
                a_pf[s] = (gm < M && gk_a < K)
                              ? A[static_cast<int64_t>(gm) * static_cast<int64_t>(K) + gk_a]
                              : 0.0;
            }
            const int gn_b = bn + b_n;
            FP64_EMU_UNROLL
            for (int s = 0; s < 2; ++s) {
                const int gk = next_k0 + b_k_base + s * 4;
                b_pf[s] = (gk < K && gn_b < N)
                              ? B[static_cast<int64_t>(gk) * static_cast<int64_t>(N) + gn_b]
                              : 0.0;
            }
        }

        const int k_lim = min(kBK_Emu, K - k0);
        _Pragma("unroll 1")
        for (int kk = 0; kk < k_lim; ++kk) {
            int2 bm_reg[2];
            float be[2];
            FP64_EMU_UNROLL
            for (int c = 0; c < 2; ++c) {
                const int idx = tx + c * 16;
                bm_reg[c] = sB_m[stage][kk][idx];
                be[c] = sB_e[stage][kk][idx];
            }
            FP64_EMU_UNROLL
            for (int r = 0; r < 4; ++r) {
                const int idx = ty + r * 8;
                int2 am = sA_m[stage][kk][idx];
                float ae4 = sA_e[stage][kk][idx];
                FP64_EMU_UNROLL
                for (int c = 0; c < 2; ++c) {
                    acc[r][c] =
                        fma_presplit(am.x, am.y, ae4, bm_reg[c].x, bm_reg[c].y, be[c], acc[r][c]);
                }
            }
        }

        if (next_k0 < K) {
            FP64_EMU_UNROLL
            for (int s = 0; s < 2; ++s) {
                store_a(next_stage, s, a_pf[s]);
                store_b(next_stage, s, b_pf[s]);
            }
            __syncthreads();
            stage = next_stage;
        }
    }

    FP64_EMU_UNROLL
    for (int r = 0; r < 4; ++r) {
        const int gm = bm + ty + r * 8;
        if (gm < M) {
            double* c_row = C + static_cast<int64_t>(gm) * static_cast<int64_t>(N);
            FP64_EMU_UNROLL
            for (int c = 0; c < 2; ++c) {
                const int gn = bn + tx + c * 16;
                if (gn < N) {
                    c_row[gn] = static_cast<double>(acc[r][c]);
                }
            }
        }
    }
}

__global__ void k_dgemm_native_ws(
    const double* __restrict__ A,
    const double* __restrict__ B,
    double* __restrict__ C,
    int M,
    int N,
    int K,
    int* __restrict__ next_tile
) {
    __shared__ double sA[2][kBK_Nat][kBM + 2];
    __shared__ double sB[2][kBK_Nat][kBN];

    const int num_tm = (M + kBM - 1) / kBM;
    const int num_tn = (N + kBN - 1) / kBN;
    const int num_tiles = num_tm * num_tn;
    fp64_emu::dual_pipe::for_each_tile(next_tile, num_tiles, 1, [&](int tile_id) {
        int bm = 0;
        int bn = 0;
        swizzled_tile_coords(tile_id, num_tm, num_tn, bm, bn);
        dgemm_tile_native(A, B, C, M, N, K, bm, bn, sA, sB);
    });
}

template <ufp64_like U>
__global__ __launch_bounds__(kThreads, 5) void k_dgemm_emu_ws(
    const double* __restrict__ A,
    const double* __restrict__ B,
    double* __restrict__ C,
    int M,
    int N,
    int K,
    int* __restrict__ next_tile
) {
    __shared__ int2 sA_m[2][kBK_Emu][kBM + 2];
    __shared__ float sA_e[2][kBK_Emu][kBM + 4];
    __shared__ int2 sB_m[2][kBK_Emu][kBN];
    __shared__ float sB_e[2][kBK_Emu][kBN];

    const int num_tm = (M + kBM - 1) / kBM;
    const int num_tn = (N + kBN - 1) / kBN;
    const int num_tiles = num_tm * num_tn;
    fp64_emu::dual_pipe::for_each_tile(next_tile, num_tiles, 1, [&](int tile_id) {
        int bm = 0;
        int bn = 0;
        swizzled_tile_coords(tile_id, num_tm, num_tn, bm, bn);
        dgemm_tile_emu<U>(A, B, C, M, N, K, bm, bn, sA_m, sA_e, sB_m, sB_e);
    });
}

inline void gemm_bit_exact(
    dual_pipe::runner& dp,
    cuda::stream_ref s,
    const double* d_a,
    const double* d_b,
    double* d_c,
    int M,
    int N,
    int K,
    mode m = mode::dual_pipe
) {
    const int num_tiles = ((M + kBM - 1) / kBM) * ((N + kBN - 1) / kBN);
    if (num_tiles <= 0) return;

    const int num_sms = dp.multiprocessor_count();
    const int nat_max = dp.max_blocks_per_sm(k_dgemm_native_ws, kThreads);

    if (m == mode::native || (m == mode::dual_pipe && !dp.should_use_dual_pipe(num_tiles, 2))) {
        dp.ensure_counters(s, 1);
        dp.reset_counters(s, 1);
        const int blocks = std::min(num_tiles, num_sms * nat_max);
        auto cfg = cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kThreads>());
        cuda::launch(s, cfg, k_dgemm_native_ws, d_a, d_b, d_c, M, N, K, dp.counter_ptr(0));
        return;
    }

    if (m == mode::ufp64_exact) {
        const int emu_max = dp.max_blocks_per_sm(k_dgemm_emu_ws<ufp64>, kThreads);
        dp.ensure_counters(s, 1);
        dp.reset_counters(s, 1);
        const int blocks = std::min(num_tiles, num_sms * emu_max);
        auto cfg = cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kThreads>());
        cuda::launch(s, cfg, k_dgemm_emu_ws<ufp64>, d_a, d_b, d_c, M, N, K, dp.counter_ptr(0));
        return;
    }

    if (m == mode::ufp64_pure_exact) {
        const int emu_max = dp.max_blocks_per_sm(k_dgemm_emu_ws<ufp64_pure>, kThreads);
        dp.ensure_counters(s, 1);
        dp.reset_counters(s, 1);
        const int blocks = std::min(num_tiles, num_sms * emu_max);
        auto cfg = cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kThreads>());
        cuda::launch(s, cfg, k_dgemm_emu_ws<ufp64_pure>, d_a, d_b, d_c, M, N, K, dp.counter_ptr(0));
        return;
    }

    // Dual-pipe mode uses ufp64 on the emulated stream (native FP64 is already active on main_s).
    // Two native blocks/SM keep the FP64 pipe saturated across barrier/LDS stalls while capping
    // emulated residency at 3 blocks/SM (and <= 40% of total tiles) avoids wave-0 over-claiming
    // at small N and power/SMEM contention at large N.
    const int nat_bps = std::min(nat_max, 2);
    const int emu_bps = std::min(
        3,
        dp.co_resident_blocks(k_dgemm_native_ws, kThreads, nat_bps, k_dgemm_emu_ws<ufp64>, kThreads)
    );
    const int nat_blocks = std::min(num_tiles, num_sms * nat_bps);
    const int emu_blocks = std::min(std::max(1, (num_tiles * 40) / 100), num_sms * emu_bps);
    dp.launch_dynamic(
        s,
        [&](cuda::stream_ref main_s, int* ctr) {
            auto cfg = cuda::make_config(cuda::grid_dims(nat_blocks), cuda::block_dims<kThreads>());
            cuda::launch(main_s, cfg, k_dgemm_native_ws, d_a, d_b, d_c, M, N, K, ctr);
        },
        [&](cuda::stream_ref aux_s, int* ctr) {
            auto cfg = cuda::make_config(cuda::grid_dims(emu_blocks), cuda::block_dims<kThreads>());
            cuda::launch(aux_s, cfg, k_dgemm_emu_ws<ufp64>, d_a, d_b, d_c, M, N, K, ctr);
        }
    );
}

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace fp64_emu::dgemm

#endif  // FP64_EMU_DGEMM_CUH
