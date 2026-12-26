#ifndef FP64_EMU_DETAIL_DGEMM_KERNELS_CUH
#define FP64_EMU_DETAIL_DGEMM_KERNELS_CUH

#include "../../dual_pipe.cuh"
#include "../../ufp64.cuh"
#include "../../ufp64_pure.cuh"
#include "../config.cuh"

#include <cstdint>

namespace fp64_emu::dgemm {

inline constexpr int kTileM = 32;
inline constexpr int kTileN = 32;
inline constexpr int kTileKNative = 8;
inline constexpr int kTileKEmulated = 8;
inline constexpr int kNativeThreads = 128;
inline constexpr int kEmulatedThreads = 256;

namespace detail {

#if defined(__CUDACC__) || defined(__CUDA__)

FP64_EMU_DEVICE void
swizzled_tile_coords(int tile_id, int tiles_m, int tiles_n, int& tile_row, int& tile_col) noexcept {
    constexpr int kGroupM = 8;
    const int tiles_per_group = kGroupM * tiles_n;
    const int group_id = tile_id / tiles_per_group;
    const int first_m = group_id * kGroupM;
    const int group_size_m = min(tiles_m - first_m, kGroupM);
    const int in_group = tile_id - group_id * tiles_per_group;
    tile_row = (first_m + (in_group % group_size_m)) * kTileM;
    tile_col = (in_group / group_size_m) * kTileN;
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
    int tile_row,
    int tile_col,
    double (*shared_a)[kTileKNative][kTileM + 2],
    double (*shared_b)[kTileKNative][kTileN]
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
            const int gm = tile_row + m_loc;
            const bool ok = (gm < M && gk_a < K);
            const double* src =
                ok ? (A + static_cast<int64_t>(gm) * static_cast<int64_t>(K) + gk_a) : A;
            cp_async_f64(&shared_a[stage][a_k][m_loc], src, ok);
        }
        const int gn_b = tile_col + b_n;
        FP64_EMU_UNROLL
        for (int s = 0; s < 2; ++s) {
            const int k_loc = b_k_base + s * 4;
            const int gk = k0 + k_loc;
            const bool ok = (gk < K && gn_b < N);
            const double* src =
                ok ? (B + static_cast<int64_t>(gk) * static_cast<int64_t>(N) + gn_b) : B;
            cp_async_f64(&shared_b[stage][k_loc][b_n], src, ok);
        }
        cp_async_commit();
    };

    // Prologue: async copy stage 0 directly from L2/DRAM into SMEM (zero staging registers).
    int stage = 0;
    issue_stage(0, 0);
    cp_async_wait<0>();
    __syncthreads();

    for (int k0 = 0; k0 < K; k0 += kTileKNative) {
        const int next_k0 = k0 + kTileKNative;
        const int next_stage = stage ^ 1;
        if (next_k0 < K) {
            issue_stage(next_stage, next_k0);
        }

        const int k_lim = min(kTileKNative, K - k0);
        if (k_lim == kTileKNative) {
            FP64_EMU_UNROLL
            for (int kk = 0; kk < kTileKNative; ++kk) {
                double a_reg[4];
                double b_reg[2];
                FP64_EMU_UNROLL
                for (int r = 0; r < 4; ++r) a_reg[r] = shared_a[stage][kk][ty + r * 8];
                FP64_EMU_UNROLL
                for (int c = 0; c < 2; ++c) b_reg[c] = shared_b[stage][kk][tx + c * 16];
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
                for (int r = 0; r < 4; ++r) a_reg[r] = shared_a[stage][kk][ty + r * 8];
                FP64_EMU_UNROLL
                for (int c = 0; c < 2; ++c) b_reg[c] = shared_b[stage][kk][tx + c * 16];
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
        const int gm = tile_row + ty + r * 8;
        if (gm < M) {
            double* c_row = C + static_cast<int64_t>(gm) * static_cast<int64_t>(N);
            FP64_EMU_UNROLL
            for (int c = 0; c < 2; ++c) {
                const int gn = tile_col + tx + c * 16;
                if (gn < N) {
                    c_row[gn] = acc[r][c];
                }
            }
        }
    }
}

FP64_EMU_DEVICE void cp_async_16(void* smem_ptr, const void* gmem_ptr) noexcept {
    uint32_t smem_addr = static_cast<uint32_t>(__cvta_generic_to_shared(smem_ptr));
    asm volatile("cp.async.cg.shared.global [%0], [%1], 16;\n"
                 :
                 : "r"(smem_addr), "l"(gmem_ptr)
                 : "memory");
}

template <ufp64_like U, bool AddFour>
__global__ void
unpack_presplit_kernel(const double* __restrict__ src, int4* __restrict__ dst, int64_t count) {
    const int64_t i =
        static_cast<int64_t>(blockIdx.x) * static_cast<int64_t>(blockDim.x) + threadIdx.x;
    if (i >= count) return;
    U u{src[i]};
    const auto m0 = static_cast<int32_t>(u.m);
    const auto m1 = static_cast<int32_t>((u.m + 0x80000000LL) >> 32);
    const float exp = AddFour ? __fadd_rn(u.exp, 4.0f) : u.exp;
    dst[i] = make_int4(m0, m1, __float_as_int(exp), 0);
}

template <ufp64_like U>
FP64_EMU_DEVICE void dgemm_tile_emu(
    const int4* __restrict__ A,
    const int4* __restrict__ B,
    double* __restrict__ C,
    int M,
    int N,
    int K,
    int tile_row,
    int tile_col,
    int4 (*shared_a)[kTileKEmulated][kTileM + 1],
    int4 (*shared_b)[kTileKEmulated][kTileN]
) noexcept {
    const int tid = static_cast<int>(threadIdx.x);
    const int tx = tid & 15;  // 0..15 -> cols tx, tx+16
    const int ty = tid >> 4;  // 0..15 -> rows ty, ty+16

    // 256 threads load 32 x 8 = 256 int4 of A and 8 x 32 = 256 int4 of B (1/thread each).
    const int a_k = tid & 7;
    const int a_m = tid >> 3;  // 0..31
    const int b_n = tid & 31;
    const int b_k = tid >> 5;  // 0..7

    U acc[2][2];
    const U zero = U::from_raw(fp64_emu::detail::unpacked::kOne, -fp64_emu::detail::unpacked::kInf);
    FP64_EMU_UNROLL
    for (auto& row : acc) {
        FP64_EMU_UNROLL
        for (auto& val : row) val = zero;
    }
    if (K <= 0) return;

    const int4 zero_a = make_int4(
        0, 0x10000000, __float_as_int(__fadd_rn(-fp64_emu::detail::unpacked::kInf, 4.0f)), 0
    );
    const int4 zero_b =
        make_int4(0, 0x10000000, __float_as_int(-fp64_emu::detail::unpacked::kInf), 0);
    const bool full_mn = (tile_row + kTileM <= M) && (tile_col + kTileN <= N);
    const int gm_a = tile_row + a_m;
    const int gn_b = tile_col + b_n;

    auto issue_stage = [&](int stage, int k0) {
        const bool full_k = (k0 + kTileKEmulated <= K);
        const int gk_a = k0 + a_k;
        const int gk_b = k0 + b_k;
        if (full_mn && full_k) {
            cp_async_16(
                &shared_a[stage][a_k][a_m],
                A + static_cast<int64_t>(gm_a) * static_cast<int64_t>(K) + gk_a
            );
            cp_async_16(
                &shared_b[stage][b_k][b_n],
                B + static_cast<int64_t>(gk_b) * static_cast<int64_t>(N) + gn_b
            );
        } else {
            if (gm_a < M && gk_a < K) {
                cp_async_16(
                    &shared_a[stage][a_k][a_m],
                    A + static_cast<int64_t>(gm_a) * static_cast<int64_t>(K) + gk_a
                );
            } else {
                shared_a[stage][a_k][a_m] = zero_a;
            }
            if (gk_b < K && gn_b < N) {
                cp_async_16(
                    &shared_b[stage][b_k][b_n],
                    B + static_cast<int64_t>(gk_b) * static_cast<int64_t>(N) + gn_b
                );
            } else {
                shared_b[stage][b_k][b_n] = zero_b;
            }
        }
        cp_async_commit();
    };

    int stage = 0;
    issue_stage(0, 0);
    cp_async_wait<0>();
    __syncthreads();

    for (int k0 = 0; k0 < K; k0 += kTileKEmulated) {
        const int next_k0 = k0 + kTileKEmulated;
        const int next_stage = stage ^ 1;
        if (next_k0 < K) {
            issue_stage(next_stage, next_k0);
        }

        const int k_lim = min(kTileKEmulated, K - k0);
        _Pragma("unroll 1")
        for (int kk = 0; kk < k_lim; ++kk) {
            const int4 b0 = shared_b[stage][kk][tx];
            const int4 b1 = shared_b[stage][kk][tx + 16];
            const float be0 = __int_as_float(b0.z);
            const float be1 = __int_as_float(b1.z);

            FP64_EMU_UNROLL
            for (int r = 0; r < 2; ++r) {
                const int4 a = shared_a[stage][kk][ty + r * 16];
                const float ae4 = __int_as_float(a.z);
                acc[r][0] = fma_presplit(a.x, a.y, ae4, b0.x, b0.y, be0, acc[r][0]);
                acc[r][1] = fma_presplit(a.x, a.y, ae4, b1.x, b1.y, be1, acc[r][1]);
            }
        }

        if (next_k0 < K) {
            cp_async_wait<0>();
            __syncthreads();
            stage = next_stage;
        }
    }

    FP64_EMU_UNROLL
    for (int r = 0; r < 2; ++r) {
        const int gm = tile_row + ty + r * 16;
        if (gm < M) {
            double* c_row = C + static_cast<int64_t>(gm) * static_cast<int64_t>(N);
            FP64_EMU_UNROLL
            for (int c = 0; c < 2; ++c) {
                const int gn = tile_col + tx + c * 16;
                if (gn < N) {
                    c_row[gn] = static_cast<double>(acc[r][c]);
                }
            }
        }
    }
}

__global__ void dgemm_native_worksteal_kernel(
    const double* __restrict__ A,
    const double* __restrict__ B,
    double* __restrict__ C,
    int M,
    int N,
    int K,
    int* __restrict__ next_tile
) {
    __shared__ double shared_a[2][kTileKNative][kTileM + 2];
    __shared__ double shared_b[2][kTileKNative][kTileN];

    const int tiles_m = (M + kTileM - 1) / kTileM;
    const int tiles_n = (N + kTileN - 1) / kTileN;
    const int num_tiles = tiles_m * tiles_n;
    fp64_emu::dual_pipe::for_each_tile(next_tile, num_tiles, 1, [&](int tile_id) {
        int tile_row = 0;
        int tile_col = 0;
        swizzled_tile_coords(tile_id, tiles_m, tiles_n, tile_row, tile_col);
        dgemm_tile_native(A, B, C, M, N, K, tile_row, tile_col, shared_a, shared_b);
    });
}

template <ufp64_like U>
__global__ __launch_bounds__(kEmulatedThreads, 4) void dgemm_emulated_worksteal_kernel(
    const int4* __restrict__ A,
    const int4* __restrict__ B,
    double* __restrict__ C,
    int M,
    int N,
    int K,
    int* __restrict__ next_tile
) {
    __shared__ int4 shared_a[2][kTileKEmulated][kTileM + 1];
    __shared__ int4 shared_b[2][kTileKEmulated][kTileN];

    const int tiles_m = (M + kTileM - 1) / kTileM;
    const int tiles_n = (N + kTileN - 1) / kTileN;
    const int num_tiles = tiles_m * tiles_n;
    fp64_emu::dual_pipe::for_each_tile(next_tile, num_tiles, 1, [&](int tile_id) {
        int tile_row = 0;
        int tile_col = 0;
        swizzled_tile_coords(tile_id, tiles_m, tiles_n, tile_row, tile_col);
        dgemm_tile_emu<U>(A, B, C, M, N, K, tile_row, tile_col, shared_a, shared_b);
    });
}

#endif  // defined(__CUDACC__) || defined(__CUDA__)

}  // namespace detail
}  // namespace fp64_emu::dgemm

#endif  // FP64_EMU_DETAIL_DGEMM_KERNELS_CUH
