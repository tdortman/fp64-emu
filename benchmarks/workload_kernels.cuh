#pragma once

#include "fp64_emu/bfp64.cuh"
#include "fp64_emu/df64.cuh"
#include "fp64_emu/ozaki2_fp64.cuh"
#include "fp64_emu/tc_fp64.cuh"
#include "fp64_emu/tf72.cuh"
#include "fp64_emu/ufp64.cuh"

#include <cuda/fpemu>
#include <cuda/fpmp>
#include <cuda/std/bit>
#include <cuda/stream>

#include <cmath>
#include <cstdint>

namespace fp64_emu::workloads {

// ============================================================================
// Workload 1: Degree-15 Polynomial Evaluation (exp(x) on [-0.5, 0.5])
// ============================================================================

__constant__ double c_poly_d[16];
__constant__ int64_t c_poly_seed_hi[5];
__constant__ int64_t c_poly_seed_mid[5];
__constant__ int32_t c_poly_b1[16];
__constant__ int32_t c_poly_b0[16];
__constant__ tc_b_frag c_poly_tc_b[4][32];

static constexpr int kPolyRepeats = 32;
static constexpr double kPolyStep = 1.0 / 1048576.0;  // 2^-20

__global__ void k_poly_native(const double* in, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double x = in[i];
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        double p = c_poly_d[15];
        _Pragma("unroll")
        for (int k = 14; k >= 0; --k) {
            p = fma(p, x, c_poly_d[k]);
        }
        acc_sum += p;
        x = fma(p, kPolyStep, x);
    }
    out[i] = acc_sum;
}

__global__ void k_poly_tf72(const double* in, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    tf72 coeffs[16];
    _Pragma("unroll")
    for (int k = 0; k < 16; ++k) coeffs[k] = tf72_from_double(c_poly_d[k]);
    tf72 x = tf72_from_double(in[i]);
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        tf72 p = coeffs[15];
        _Pragma("unroll")
        for (int k = 14; k >= 0; --k) {
            p = tf72_fma_kouya2026(p, x, coeffs[k]);
        }
        double pd = tf72_to_double(p);
        acc_sum += pd;
        x = tf72_add_sota(x, tf72_from_double(pd * kPolyStep));
    }
    out[i] = acc_sum;
}

__global__ void k_poly_df64_opt(const double* in, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    df64 coeffs[16];
    _Pragma("unroll")
    for (int k = 0; k < 16; ++k) coeffs[k] = df64_from_double(c_poly_d[k]);
    df64 x = df64_from_double(in[i]);
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        df64 p = coeffs[15];
        _Pragma("unroll")
        for (int k = 14; k >= 0; --k) {
            p = df64_fma_opt(p, x, coeffs[k]);
        }
        double pd = df64_to_double(p);
        acc_sum += pd;
        x = df64_add_sloppy(x, df64_from_double(pd * kPolyStep));
    }
    out[i] = acc_sum;
}

// Q5.58 multiply from pre-split limbs at shared exponent e = 1 (unit 2^-57).
__device__ __forceinline__ int64_t
bfp58_s1_mul_limbs(int32_t a1, int32_t a0, int32_t b1, int32_t b0) {
    int64_t mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(b1));
    return (hi << 7) + (mid >> 25);
}

// Q5.58 squaring from pre-split limbs at shared exponent e = 1 via 2 IMAD.WIDE.S32.
__device__ __forceinline__ int64_t bfp58_s1_sqr_limbs(int32_t a1, int32_t a0) {
    int64_t mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(a0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(a1));
    return (hi << 7) + (mid >> 24);
}

// Q1.54 exact squaring at shared exponent e = 0 (unit 2^-54).
__device__ __forceinline__ int64_t bfp54_s0_sqr(int64_t a) {
    int32_t a1, a0;
    bfp64_split(a, a1, a0);
    int64_t lo, mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(lo) : "r"(a0), "r"(a0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(a0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(a1));
    return (hi << 10) + ((mid + (lo >> 33) + (1LL << 20)) >> 21);
}

// Q1.54 exact multiply at shared exponent e = 0 (unit 2^-54).
__device__ __forceinline__ int64_t bfp54_s0_mul(int64_t a, int64_t b) {
    int32_t a1, a0, b1, b0;
    bfp64_split(a, a1, a0);
    bfp64_split(b, b1, b0);
    int64_t lo, mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(lo) : "r"(a0), "r"(b0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(b1));
    return (hi << 10) + ((mid + (lo >> 32) + (1LL << 21)) >> 22);
}

// Degree-3 Paterson-Stockmeyer polynomial evaluator with pre-seeded fused accumulators.
// Uses only {x, x^2, x^3} (5 IMAD.WIDE) and 5 fused blocks (45 IMAD.WIDE) = 50 IMAD.WIDE total
// (down from 52 for degree-4), with c_0/c_3/c_6/c_9/c_12 pre-seeded into acc.hi/acc.mid.
__device__ __forceinline__ int64_t bfp58_eval_poly15_ps(int64_t x) {
    int32_t x_1, x_0, x2_1, x2_0, x3_1, x3_0;
    bfp64_split(x, x_1, x_0);
    int64_t x2 = bfp58_s1_sqr_limbs(x_1, x_0);
    bfp64_split(x2, x2_1, x2_0);
    int64_t x3 = bfp58_s1_mul_limbs(x2_1, x2_0, x_1, x_0);
    bfp64_split(x3, x3_1, x3_0);

    // Top block: c_12 + c_13*x + c_14*x^2 + c_15*x^3
    bfp64_split_acc top;
    top.hi = c_poly_seed_hi[4];
    top.mid = c_poly_seed_mid[4];
    top.mac_limbs(x_1, x_0, c_poly_b1[13], c_poly_b0[13]);
    top.mac_limbs(x2_1, x2_0, c_poly_b1[14], c_poly_b0[14]);
    top.mac_limbs(x3_1, x3_0, c_poly_b1[15], c_poly_b0[15]);
    int64_t p = (top.hi << 7) + (top.mid >> 25);

    auto eval_step = [&](int blk, int64_t prev) -> int64_t {
        int base_k = blk * 3;
        bfp64_split_acc acc;
        acc.hi = c_poly_seed_hi[blk];
        acc.mid = c_poly_seed_mid[blk];
        acc.mac_presplit(prev, x3_1, x3_0);
        acc.mac_limbs(x_1, x_0, c_poly_b1[base_k + 1], c_poly_b0[base_k + 1]);
        acc.mac_limbs(x2_1, x2_0, c_poly_b1[base_k + 2], c_poly_b0[base_k + 2]);
        return (acc.hi << 7) + (acc.mid >> 25);
    };

    p = eval_step(3, p);
    p = eval_step(2, p);
    p = eval_step(1, p);
    p = eval_step(0, p);
    return p;
}

__global__ void k_poly_bfp64_ps(const double* in, double* out, int n) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    int i0 = tid * 2;
    if (i0 >= n) return;
    int i1 = min(i0 + 1, n - 1);

    int64_t xa = double_to_bfp64<58>(in[i0], 1);
    int64_t xb = double_to_bfp64<58>(in[i1], 1);
    int64_t acc_a = 0LL, acc_b = 0LL;

    for (int r = 0; r < kPolyRepeats; ++r) {
        int64_t pa = bfp58_eval_poly15_ps(xa);
        int64_t pb = bfp58_eval_poly15_ps(xb);
        acc_a += pa;
        acc_b += pb;
        xa += (pa >> 20);
        xb += (pb >> 20);
    }
    out[i0] = bfp64_to_double<58>(acc_a, 1);
    if (i0 + 1 < n) out[i1] = bfp64_to_double<58>(acc_b, 1);
}

// Coprime-SMSP dual-pipe polynomial (416 threads = 13 warps, 3 blocks/SM = 39 warps/SM,
// 832 items/block): 11 BFP64 warps (704 items = 84.6%) + 2 Native FP64 warps (128 items = 15.4%,
// 2 interleaved items/thread for ILP=2 with 15-FMA Horner). 13 is coprime to 4 SMSPs so CTAs
// distribute evenly across all sub-partitions (<= 40 regs, zero spills).
static constexpr int kPolyDualBlockItems = 832;

__global__
__launch_bounds__(416, 3) void k_poly_bfp64_dualpipe(const double* in, double* out, int n) {
    int warp_id = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    int block_base = blockIdx.x * kPolyDualBlockItems;

    if (warp_id < 11) {
        int i0 = block_base + warp_id * 64 + lane * 2;
        if (i0 >= n) return;
        int i1 = min(i0 + 1, n - 1);
        int64_t xa = double_to_bfp64<58>(in[i0], 1);
        int64_t xb = double_to_bfp64<58>(in[i1], 1);
        int64_t sa = 0LL, sb = 0LL;
        for (int r = 0; r < kPolyRepeats; ++r) {
            int64_t pa = bfp58_eval_poly15_ps(xa);
            int64_t pb = bfp58_eval_poly15_ps(xb);
            sa += pa;
            sb += pb;
            xa += (pa >> 20);
            xb += (pb >> 20);
        }
        out[i0] = bfp64_to_double<58>(sa, 1);
        if (i0 + 1 < n) out[i1] = bfp64_to_double<58>(sb, 1);
    } else {
        int i0 = block_base + 704 + (warp_id - 11) * 64 + lane * 2;
        if (i0 >= n) return;
        int i1 = min(i0 + 1, n - 1);
        double xa = in[i0];
        double xb = in[i1];
        double sa = 0.0, sb = 0.0;
        for (int r = 0; r < kPolyRepeats; ++r) {
            double pa = c_poly_d[15];
            double pb = c_poly_d[15];
            _Pragma("unroll")
            for (int k = 14; k >= 0; --k) {
                double ck = c_poly_d[k];
                pa = fma(pa, xa, ck);
                pb = fma(pb, xb, ck);
            }
            sa += pa;
            sb += pb;
            xa = fma(pa, kPolyStep, xa);
            xb = fma(pb, kPolyStep, xb);
        }
        out[i0] = sa;
        if (i0 + 1 < n) out[i1] = sb;
    }
}

// 32-lane TC-FP64 Paterson-Stockmeyer (two 16-row MMA tiles per warp):
// - Computes powers x^2, x^3, x^4 in Q5.58 (e=1) via 7 IMAD.WIDE (2+3+2) instead of 10.
// - Stores only {x, x^2, x^3} in bank-conflict-free stride-7 smem (kOneBal is constant).
// - Uses tc_finalize_quad4 (12 shuffles vs 32) + 4-shuffle 4x4 in-register transpose
//   (zero post-MMA smem traffic) and 3-IMAD Q5.58 Horner combines (9 IMAD.WIDE vs 12).
__global__ void
k_poly_tc_fp64_32lane(const double* __restrict__ in, double* __restrict__ out, int n) {
    int warp_id = (blockIdx.x * blockDim.x + threadIdx.x) >> 5;
    int lane = threadIdx.x & 31;
    int warp_in_block = threadIdx.x >> 5;
    int base_item = warp_id * 32;
    if (base_item >= n) return;

    // Stride-7 uint32_t per item (gcd(7, 32) = 1 -> zero smem bank conflicts); 7 KB/block.
    __shared__ uint32_t smem_u32[8][32][7];

    int g = lane >> 2;
    int tid = lane & 3;
    int word_hi = tid & 1;
    int item_local = tid * 8 + g;
    int item_global = base_item + item_local;

    tc_b_frag b0 = c_poly_tc_b[0][lane];
    tc_b_frag b1 = c_poly_tc_b[1][lane];
    tc_b_frag b2 = c_poly_tc_b[2][lane];
    tc_b_frag b3 = c_poly_tc_b[3][lane];

    int64_t x = double_to_bfp64<58>(in[min(item_global, n - 1)], 1);
    int64_t acc_sum = 0LL;

    constexpr uint64_t kOneBal = tc_to_bal7(1LL << kTcFracBits);
    const uint32_t kOneWord =
        word_hi ? static_cast<uint32_t>(kOneBal >> 32) : static_cast<uint32_t>(kOneBal);
    const bool t_hi = (tid >= 2);

    for (int r = 0; r < kPolyRepeats; ++r) {
        int32_t x_1, x_0, x2_1, x2_0, x4_1, x4_0;
        bfp64_split(x, x_1, x_0);
        int64_t x2 = bfp58_s1_sqr_limbs(x_1, x_0);
        bfp64_split(x2, x2_1, x2_0);
        int64_t x3 = bfp58_s1_mul_limbs(x2_1, x2_0, x_1, x_0);
        int64_t x4 = bfp58_s1_sqr_limbs(x2_1, x2_0);
        bfp64_split(x4, x4_1, x4_0);

        // Convert Q5.58 (unit 2^-57 at e=1) -> Q1.54 (unit 2^-54 at e=0) via >> 3.
        uint64_t bx1 = tc_to_bal7((x + 4LL) >> 3);
        uint64_t bx2 = tc_to_bal7((x2 + 4LL) >> 3);
        uint64_t bx3 = tc_to_bal7((x3 + 4LL) >> 3);

        uint32_t* row_ptr = &smem_u32[warp_in_block][item_local][0];
        row_ptr[0] = static_cast<uint32_t>(bx1);
        row_ptr[1] = static_cast<uint32_t>(bx1 >> 32);
        row_ptr[2] = static_cast<uint32_t>(bx2);
        row_ptr[3] = static_cast<uint32_t>(bx2 >> 32);
        row_ptr[4] = static_cast<uint32_t>(bx3);
        row_ptr[5] = static_cast<uint32_t>(bx3 >> 32);
        __syncwarp();

        auto eval_tile = [&](int row_off, int64_t& o_lo, int64_t& o_hi) {
            const uint32_t* r0 = &smem_u32[warp_in_block][row_off + g][0];
            const uint32_t* r1 = &smem_u32[warp_in_block][row_off + g + 8][0];
            uint32_t a0 = t_hi ? r0[word_hi] : kOneWord;
            uint32_t a1 = t_hi ? r1[word_hi] : kOneWord;
            uint32_t a2 = r0[(t_hi ? 4 : 2) + word_hi];
            uint32_t a3 = r1[(t_hi ? 4 : 2) + word_hi];

            tc_fp64_acc p0, p1, p2, p3;
            p0.clear();
            p1.clear();
            p2.clear();
            p3.clear();
            p0.mma(a0, a1, a2, a3, b0);
            p1.mma(a0, a1, a2, a3, b1);
            p2.mma(a0, a1, a2, a3, b2);
            p3.mma(a0, a1, a2, a3, b3);
            tc_finalize_quad4(p0, p1, p2, p3, o_lo, o_hi, lane);
        };

        int64_t r0, r1, r2, r3;
        eval_tile(0, r0, r1);
        eval_tile(16, r2, r3);

        // 4x4 in-register transpose across 4-lane quad (4 64-bit shuffles):
        // Lane tid holds column tid of rows (r0, r1, r2, r3) -> receives row tid as (v0..v3).
        bool odd = (tid & 1) != 0;
        bool hi_half = (tid & 2) != 0;
        int64_t d_a =
            __shfl_xor_sync(0xFFFFFFFFu, odd ? (hi_half ? r2 : r0) : (hi_half ? r3 : r1), 1);
        int64_t d_b =
            __shfl_xor_sync(0xFFFFFFFFu, odd ? (hi_half ? r0 : r2) : (hi_half ? r1 : r3), 1);

        int64_t own0 = odd ? d_a : (hi_half ? r2 : r0);
        int64_t own1 = odd ? (hi_half ? r3 : r1) : d_a;
        int64_t oth0 = odd ? d_b : (hi_half ? r0 : r2);
        int64_t oth1 = odd ? (hi_half ? r1 : r3) : d_b;

        int64_t rem0 = __shfl_xor_sync(0xFFFFFFFFu, oth0, 2);
        int64_t rem1 = __shfl_xor_sync(0xFFFFFFFFu, oth1, 2);

        // Shift Q1.54 (unit 2^-54) -> Q5.58 at e=1 (unit 2^-57) via << 3.
        int64_t v0 = (hi_half ? rem0 : own0) << 3;
        int64_t v1 = (hi_half ? rem1 : own1) << 3;
        int64_t v2 = (hi_half ? own0 : rem0) << 3;
        int64_t v3 = (hi_half ? own1 : rem1) << 3;

        int32_t s1, s0;
        bfp64_split(v3, s1, s0);
        int64_t res = bfp58_s1_mul_limbs(s1, s0, x4_1, x4_0) + v2;
        bfp64_split(res, s1, s0);
        res = bfp58_s1_mul_limbs(s1, s0, x4_1, x4_0) + v1;
        bfp64_split(res, s1, s0);
        res = bfp58_s1_mul_limbs(s1, s0, x4_1, x4_0) + v0;

        acc_sum += res;
        x += (res >> 20);
    }

    if (item_global < n) {
        out[item_global] = bfp64_to_double<58>(acc_sum, 1);
    }
}

// ============================================================================
// Workload 2: 2.5D Z-Streaming 27-Point 3D Stencil
// ============================================================================

__constant__ double c_st_d[28];
__constant__ int32_t c_st_b1[28];
__constant__ int32_t c_st_b0[28];
__constant__ tc_b_frag c_st_tc_b[7][32];

static constexpr int kZChunk = 32;
static constexpr int kZChunkBfp =
    20;  // 13 slabs x 128 XY tiles = 1,664 blocks (99.0% on 70 SMs x 4)

__global__ void k_stencil27_native_zstream(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz
) {
    constexpr int BX = 16, BY = 8;
    __shared__ double tile[3][BY + 2][BX + 2];

    int tx = threadIdx.x, ty = threadIdx.y;
    int tid = ty * BX + tx;
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (BY + 2) * (BX + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += BX * BY) {
            int lx = idx % (BX + 2), ly = idx / (BX + 2);
            tile[slot][ly][lx] =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2;
    int gx = base_x + tx + 1, gy = base_y + ty + 1;
    bool valid = (gx < nx - 1 && gy < ny - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid) {
            double acc = 0.0;
            int tap = 0;
            int slots[3] = {p0, p1, p2};
            _Pragma("unroll")
            for (int s : slots) {
                _Pragma("unroll")
                for (int dy = 0; dy < 3; ++dy) {
                    _Pragma("unroll")
                    for (int dx = 0; dx < 3; ++dx) {
                        acc = fma(tile[s][ty + dy][tx + dx], c_st_d[tap++], acc);
                    }
                }
            }
            out[gz * stride_z + gy * stride_y + gx] = acc;
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

// 2.5D Z-streaming BFP64 stencil: BX=64, BY=8 (256 threads, 4 blocks/SM = 32 warps/SM),
// 16-byte aligned LDG.128 + STS.128 plane loads, packed int2 LDS.128, 4-plane circular
// buffer with 1 barrier/slice, and 1-shuffle coalesced STG.128 output stores.
__global__ void k_stencil27_bfp64_zstream(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz,
    int32_t ex
) {
    constexpr int BX = 64, BY = 8, STRIDE_X = BX + 4;
    constexpr int PAIRS_X = (BX + 2) / 2;            // 33 double2 pairs per row
    constexpr int kPlanePairs = (BY + 2) * PAIRS_X;  // 10 * 33 = 330 <= 2 * 256
    __shared__ alignas(16) int2 tile[4][BY + 2][STRIDE_X];

    int tid = threadIdx.x;
    int ty = tid >> 5;
    int tx = tid & 31;
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunkBfp + 1;
    int z_end = min(z_start + kZChunkBfp, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    bool even_nx = ((nx & 1) == 0);

    int pref_xy0[2], pref_xy1[2], pref_tile[2];
    bool pref_fast[2];
    _Pragma("unroll")
    for (int iter = 0; iter < 2; ++iter) {
        int idx = tid + iter * 256;
        if (idx < kPlanePairs) {
            int ly = idx / PAIRS_X;
            int lp = idx - ly * PAIRS_X;
            int lx = lp * 2;
            int gy_in = min(base_y + ly, ny - 1);
            int gx_in = base_x + lx;
            pref_tile[iter] = ly * (STRIDE_X / 2) + lp;
            pref_fast[iter] = even_nx && (gx_in + 1 < nx);
            pref_xy0[iter] = gy_in * stride_y + min(gx_in, nx - 1);
            pref_xy1[iter] = gy_in * stride_y + min(gx_in + 1, nx - 1);
        } else {
            pref_tile[iter] = -1;
            pref_fast[iter] = false;
            pref_xy0[iter] = 0;
            pref_xy1[iter] = 0;
        }
    }

    auto quant_pair = [&](double2 v) -> int4 {
        int64_t q0 = double_to_bfp64<58>(v.x, ex);
        int64_t q1 = double_to_bfp64<58>(v.y, ex);
        int32_t a1, a0, b1, b0;
        bfp64_split(q0, a1, a0);
        bfp64_split(q1, b1, b0);
        return make_int4(a1, a0, b1, b0);
    };

    auto load_plane_sync = [&](int slot, int iz) {
        int z_off = iz * stride_z;
        auto* dst_v4 = reinterpret_cast<int4*>(&tile[slot][0][0]);
        _Pragma("unroll")
        for (int iter = 0; iter < 2; ++iter) {
            if (pref_fast[iter]) {
                double2 v = *reinterpret_cast<const double2*>(&in[z_off + pref_xy0[iter]]);
                dst_v4[pref_tile[iter]] = quant_pair(v);
            } else if (pref_tile[iter] >= 0) {
                double2 v = make_double2(in[z_off + pref_xy0[iter]], in[z_off + pref_xy1[iter]]);
                dst_v4[pref_tile[iter]] = quant_pair(v);
            }
        }
    };

    load_plane_sync(0, z_start - 1);
    load_plane_sync(1, z_start);
    load_plane_sync(2, min(z_start + 1, nz - 1));
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2, p3 = 3;
    int gx0 = base_x + tx * 2 + 1;
    int gx1 = gx0 + 1;
    int gy = base_y + ty + 1;
    bool valid_y = (gy < ny - 1);
    bool valid0 = valid_y && (gx0 < nx - 1);
    bool valid1 = valid_y && (gx1 < nx - 1);
    bool full_row_stg128 = even_nx && valid_y && (base_x + BX < nx - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        double2 pref[2];
        int iz_next = gz + 2;
        if (iz_next < nz) {
            int z_off = iz_next * stride_z;
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_fast[iter]) {
                    pref[iter] = *reinterpret_cast<const double2*>(&in[z_off + pref_xy0[iter]]);
                } else if (pref_tile[iter] >= 0) {
                    pref[iter] =
                        make_double2(in[z_off + pref_xy0[iter]], in[z_off + pref_xy1[iter]]);
                }
            }
        }

        if (valid_y) {
            bfp64_split_acc acc0, acc1;
            acc0.clear();
            acc1.clear();
            int tap = 0;
            int slots[3] = {p0, p1, p2};
            _Pragma("unroll")
            for (int s : slots) {
                _Pragma("unroll")
                for (int dy = 0; dy < 3; ++dy) {
                    const auto* row_v4 = reinterpret_cast<const int4*>(&tile[s][ty + dy][0]);
                    int4 v0 = row_v4[tx];
                    int4 v1 = row_v4[tx + 1];

                    int32_t b1_0 = c_st_b1[tap], b0_0 = c_st_b0[tap];
                    acc0.mac_limbs(v0.x, v0.y, b1_0, b0_0);
                    acc1.mac_limbs(v0.z, v0.w, b1_0, b0_0);

                    int32_t b1_1 = c_st_b1[tap + 1], b0_1 = c_st_b0[tap + 1];
                    acc0.mac_limbs(v0.z, v0.w, b1_1, b0_1);
                    acc1.mac_limbs(v1.x, v1.y, b1_1, b0_1);

                    int32_t b1_2 = c_st_b1[tap + 2], b0_2 = c_st_b0[tap + 2];
                    acc0.mac_limbs(v1.x, v1.y, b1_2, b0_2);
                    acc1.mac_limbs(v1.z, v1.w, b1_2, b0_2);
                    tap += 3;
                }
            }
            double out0 = bfp64_to_double<58>(acc0.finalize<58>(), ex);
            double out1 = bfp64_to_double<58>(acc1.finalize<58>(), ex);
            int row_base = gz * stride_z + gy * stride_y;
            if (full_row_stg128) {
                double next_out0 = __shfl_down_sync(0xFFFFFFFFu, out0, 1);
                if (tx == 0) out[row_base + base_x + 1] = out0;
                if (tx < 31) {
                    reinterpret_cast<double2*>(&out[row_base + base_x + 2])[tx] =
                        make_double2(out1, next_out0);
                } else {
                    out[row_base + base_x + BX] = out1;
                }
            } else {
                if (valid0) out[row_base + gx0] = out0;
                if (valid1) out[row_base + gx1] = out1;
            }
        }

        if (iz_next < nz) {
            auto* dst_v4 = reinterpret_cast<int4*>(&tile[p3][0][0]);
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_tile[iter] >= 0) {
                    dst_v4[pref_tile[iter]] = quant_pair(pref[iter]);
                }
            }
        }

        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = p3;
        p3 = tmp;
    }
}

// Warp-specialised dual-pipe 3D stencil (320 threads = 10 warps, 64x10 tile, 3 blocks/SM = 30
// warps/SM, 832 blocks = 99.0% balance at kZChunk=32). Warps 0..7 run BFP64 on rows 0..7; warps
// 8..9 run native FP64 on rows 8..9, sharing LDG.128/STS.128 loads and STG.128 stores.
__global__ void k_stencil27_dualpipe(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz,
    int32_t ex
) {
    constexpr int BX = 64, BY_BFP = 8, BY_NAT = 2, BY = BY_BFP + BY_NAT, STRIDE_X = BX + 4;
    constexpr int PAIRS_X = (BX + 2) / 2;
    constexpr int kPlanePairs = (BY + 2) * PAIRS_X;  // 12 * 33 = 396 <= 2 * 320
    __shared__ alignas(16) int2 tile_bfp[4][BY_BFP + 2][STRIDE_X];
    __shared__ alignas(16) double tile_d[4][BY_NAT + 2][STRIDE_X];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int tx = tid & 31;
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);
    int stride_y = nx, stride_z = nx * ny;
    bool even_nx = ((nx & 1) == 0);

    int pref_xy0[2], pref_xy1[2], pref_ly[2], pref_lp[2];
    bool pref_fast[2];
    _Pragma("unroll")
    for (int iter = 0; iter < 2; ++iter) {
        int idx = tid + iter * 320;
        if (idx < kPlanePairs) {
            int ly = idx / PAIRS_X;
            int lp = idx - ly * PAIRS_X;
            int lx = lp * 2;
            int gy_in = min(base_y + ly, ny - 1);
            int gx_in = base_x + lx;
            pref_ly[iter] = ly;
            pref_lp[iter] = lp;
            pref_fast[iter] = even_nx && (gx_in + 1 < nx);
            pref_xy0[iter] = gy_in * stride_y + min(gx_in, nx - 1);
            pref_xy1[iter] = gy_in * stride_y + min(gx_in + 1, nx - 1);
        } else {
            pref_ly[iter] = -1;
            pref_lp[iter] = 0;
            pref_fast[iter] = false;
            pref_xy0[iter] = 0;
            pref_xy1[iter] = 0;
        }
    }

    auto store_pair = [&](int slot, int ly, int lp, double2 v) {
        if (ly < BY_BFP + 2) {
            int64_t q0 = double_to_bfp64<58>(v.x, ex);
            int64_t q1 = double_to_bfp64<58>(v.y, ex);
            int32_t a1, a0, b1, b0;
            bfp64_split(q0, a1, a0);
            bfp64_split(q1, b1, b0);
            reinterpret_cast<int4*>(&tile_bfp[slot][ly][0])[lp] = make_int4(a1, a0, b1, b0);
        }
        if (ly >= BY_BFP) {
            reinterpret_cast<double2*>(&tile_d[slot][ly - BY_BFP][0])[lp] = v;
        }
    };

    auto load_plane_sync = [&](int slot, int iz) {
        int z_off = iz * stride_z;
        _Pragma("unroll")
        for (int iter = 0; iter < 2; ++iter) {
            if (pref_fast[iter]) {
                double2 v = *reinterpret_cast<const double2*>(&in[z_off + pref_xy0[iter]]);
                store_pair(slot, pref_ly[iter], pref_lp[iter], v);
            } else if (pref_ly[iter] >= 0) {
                double2 v = make_double2(in[z_off + pref_xy0[iter]], in[z_off + pref_xy1[iter]]);
                store_pair(slot, pref_ly[iter], pref_lp[iter], v);
            }
        }
    };

    load_plane_sync(0, z_start - 1);
    load_plane_sync(1, z_start);
    load_plane_sync(2, min(z_start + 1, nz - 1));
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2, p3 = 3;
    bool is_bfp = (warp_id < BY_BFP);
    int gx0 = base_x + tx * 2 + 1;
    int gx1 = gx0 + 1;
    int gy = base_y + warp_id + 1;
    bool valid_y = (gy < ny - 1);
    bool valid0 = valid_y && (gx0 < nx - 1);
    bool valid1 = valid_y && (gx1 < nx - 1);
    bool full_row_stg128 = even_nx && valid_y && (base_x + BX < nx - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        double2 pref[2];
        int iz_next = gz + 2;
        if (iz_next < nz) {
            int z_off = iz_next * stride_z;
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_fast[iter]) {
                    pref[iter] = *reinterpret_cast<const double2*>(&in[z_off + pref_xy0[iter]]);
                } else if (pref_ly[iter] >= 0) {
                    pref[iter] =
                        make_double2(in[z_off + pref_xy0[iter]], in[z_off + pref_xy1[iter]]);
                }
            }
        }

        if (valid_y) {
            int slots[3] = {p0, p1, p2};
            int row_base = gz * stride_z + gy * stride_y;
            double out0, out1;
            if (is_bfp) {
                bfp64_split_acc acc0, acc1;
                acc0.clear();
                acc1.clear();
                int tap = 0;
                _Pragma("unroll")
                for (int s : slots) {
                    _Pragma("unroll")
                    for (int dy = 0; dy < 3; ++dy) {
                        const auto* row_v4 =
                            reinterpret_cast<const int4*>(&tile_bfp[s][warp_id + dy][0]);
                        int4 v0 = row_v4[tx];
                        int4 v1 = row_v4[tx + 1];

                        int32_t b1_0 = c_st_b1[tap], b0_0 = c_st_b0[tap];
                        acc0.mac_limbs(v0.x, v0.y, b1_0, b0_0);
                        acc1.mac_limbs(v0.z, v0.w, b1_0, b0_0);

                        int32_t b1_1 = c_st_b1[tap + 1], b0_1 = c_st_b0[tap + 1];
                        acc0.mac_limbs(v0.z, v0.w, b1_1, b0_1);
                        acc1.mac_limbs(v1.x, v1.y, b1_1, b0_1);

                        int32_t b1_2 = c_st_b1[tap + 2], b0_2 = c_st_b0[tap + 2];
                        acc0.mac_limbs(v1.x, v1.y, b1_2, b0_2);
                        acc1.mac_limbs(v1.z, v1.w, b1_2, b0_2);
                        tap += 3;
                    }
                }
                out0 = bfp64_to_double<58>(acc0.finalize<58>(), ex);
                out1 = bfp64_to_double<58>(acc1.finalize<58>(), ex);
            } else {
                int nat_row = warp_id - BY_BFP;
                double acc0 = 0.0, acc1 = 0.0;
                int tap = 0;
                _Pragma("unroll")
                for (int s : slots) {
                    _Pragma("unroll")
                    for (int dy = 0; dy < 3; ++dy) {
                        const auto* row_d2 =
                            reinterpret_cast<const double2*>(&tile_d[s][nat_row + dy][0]);
                        double2 v0 = row_d2[tx];
                        double2 v1 = row_d2[tx + 1];

                        double w0 = c_st_d[tap];
                        acc0 = fma(v0.x, w0, acc0);
                        acc1 = fma(v0.y, w0, acc1);

                        double w1 = c_st_d[tap + 1];
                        acc0 = fma(v0.y, w1, acc0);
                        acc1 = fma(v1.x, w1, acc1);

                        double w2 = c_st_d[tap + 2];
                        acc0 = fma(v1.x, w2, acc0);
                        acc1 = fma(v1.y, w2, acc1);
                        tap += 3;
                    }
                }
                out0 = acc0;
                out1 = acc1;
            }
            if (full_row_stg128) {
                double next_out0 = __shfl_down_sync(0xFFFFFFFFu, out0, 1);
                if (tx == 0) out[row_base + base_x + 1] = out0;
                if (tx < 31) {
                    reinterpret_cast<double2*>(&out[row_base + base_x + 2])[tx] =
                        make_double2(out1, next_out0);
                } else {
                    out[row_base + base_x + BX] = out1;
                }
            } else {
                if (valid0) out[row_base + gx0] = out0;
                if (valid1) out[row_base + gx1] = out1;
            }
        }

        if (iz_next < nz) {
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_ly[iter] >= 0) {
                    store_pair(p3, pref_ly[iter], pref_lp[iter], pref[iter]);
                }
            }
        }

        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = p3;
        p3 = tmp;
    }
}

// 2.5D Z-streaming TC-FP64 stencil with direct LDS.U32 indexing and 4-lane epilogue.
__global__ void k_stencil27_tc_zstream(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz,
    int32_t ex
) {
    constexpr int TILE_X = 32;
    constexpr int TILE_Y = 4;
    constexpr int STRIDE_X = TILE_X + 4;
    __shared__ uint64_t tile_bal[3][TILE_Y + 2][STRIDE_X];
    __shared__ uint32_t smem_b0[7][32];
    __shared__ uint32_t smem_b1[7][32];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;
    int base_x = blockIdx.x * TILE_X;
    int base_y = blockIdx.y * TILE_Y;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    _Pragma("unroll")
    for (int blk = warp_id; blk < 7; blk += 4) {
        tc_b_frag bf = c_st_tc_b[blk][lane];
        smem_b0[blk][lane] = bf.b0;
        smem_b1[blk][lane] = bf.b1;
    }

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (TILE_Y + 2) * (TILE_X + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += 128) {
            int ly = idx / (TILE_X + 2);
            int lx = idx - ly * (TILE_X + 2);
            double v =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
            tile_bal[slot][ly][lx] = tc_to_bal7(double_to_bfp64<kTcFracBits>(v, ex));
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int g = lane >> 2;
    int ltid = lane & 3;
    int t_off = ltid >> 1;
    int word_hi = ltid & 1;

    int p0 = 0, p1 = 1, p2 = 2;
    int gy = base_y + warp_id + 1;
    bool valid_y = (gy < ny - 1);

    auto tap_word = [&](int p0_, int p1_, int p2_, int tap_idx, int col_off) -> uint32_t {
        if (tap_idx >= 27) return 0u;
        int dz = tap_idx / 9;
        int rem = tap_idx - dz * 9;
        int dy = rem / 3;
        int dx = rem - dy * 3;
        int s = (dz == 0) ? p0_ : ((dz == 1) ? p1_ : p2_);
        const auto* row = reinterpret_cast<const uint32_t*>(&tile_bal[s][warp_id + dy][0]);
        return row[(col_off + dx) * 2 + word_hi];
    };

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid_y) {
            tc_fp64_acc accA, accB;
            accA.clear();
            accB.clear();

            _Pragma("unroll")
            for (int blk = 0; blk < 7; ++blk) {
                int t0 = blk * 4 + t_off;
                int t2 = blk * 4 + 2 + t_off;
                tc_b_frag bf = {smem_b0[blk][lane], smem_b1[blk][lane]};
                accA.mma(
                    tap_word(p0, p1, p2, t0, g),
                    tap_word(p0, p1, p2, t0, g + 8),
                    tap_word(p0, p1, p2, t2, g),
                    tap_word(p0, p1, p2, t2, g + 8),
                    bf
                );
                accB.mma(
                    tap_word(p0, p1, p2, t0, g + 16),
                    tap_word(p0, p1, p2, t0, g + 24),
                    tap_word(p0, p1, p2, t2, g + 16),
                    tap_word(p0, p1, p2, t2, g + 24),
                    bf
                );
            }

            int64_t rA0, rA1, rB0, rB1;
            accA.finalize_pair(rA0, rA1, lane);
            accB.finalize_pair(rB0, rB1, lane);
            int64_t my_val = (ltid == 0) ? rA0 : ((ltid == 1) ? rA1 : ((ltid == 2) ? rB0 : rB1));
            int col_x = base_x + ltid * 8 + g + 1;
            if (col_x < nx - 1) {
                out[gz * stride_z + gy * stride_y + col_x] =
                    bfp64_to_double<kTcFracBits>(my_val, ex);
            }
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

// ============================================================================
// Workload 3: All-Pairs Gravitational N-Body
// ============================================================================

struct BodyD {
    double x, y, z, m;
};

__global__ void
k_nbody_native_tiled(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = 128;
    __shared__ BodyD sb[TILE];
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    BodyD bi = (i < n) ? bodies[i] : BodyD{0, 0, 0, 0};
    double ax = 0.0, ay = 0.0, az = 0.0;
    constexpr double eps2 = 1e-2;
    for (int base = 0; base < n; base += TILE) {
        if (base + threadIdx.x < n) sb[threadIdx.x] = bodies[base + threadIdx.x];
        __syncthreads();
        if (i < n) {
            int count = min(TILE, n - base);
            _Pragma("unroll 4")
            for (int k = 0; k < count; ++k) {
                double dx = sb[k].x - bi.x;
                double dy = sb[k].y - bi.y;
                double dz = sb[k].z - bi.z;
                double r2 = fma(dx, dx, fma(dy, dy, fma(dz, dz, eps2)));
                double inv_r = rsqrt(r2);
                double s = inv_r * inv_r * inv_r * sb[k].m;
                ax = fma(dx, s, ax);
                ay = fma(dy, s, ay);
                az = fma(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        acc_out[i * 3 + 0] = ax;
        acc_out[i * 3 + 1] = ay;
        acc_out[i * 3 + 2] = az;
    }
}

__global__ void
k_nbody_df64_tiled(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = 128;
    __shared__ df64 sx[TILE], sy[TILE], sz[TILE], sm[TILE];
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    df64 xi = (i < n) ? df64_from_double(bodies[i].x) : df64{0, 0};
    df64 yi = (i < n) ? df64_from_double(bodies[i].y) : df64{0, 0};
    df64 zi = (i < n) ? df64_from_double(bodies[i].z) : df64{0, 0};
    df64 ax = {0, 0}, ay = {0, 0}, az = {0, 0};
    df64 eps2 = df64_from_double(1e-2);
    for (int base = 0; base < n; base += TILE) {
        if (base + threadIdx.x < n) {
            BodyD bj = bodies[base + threadIdx.x];
            sx[threadIdx.x] = df64_from_double(bj.x);
            sy[threadIdx.x] = df64_from_double(bj.y);
            sz[threadIdx.x] = df64_from_double(bj.z);
            sm[threadIdx.x] = df64_from_double(bj.m);
        }
        __syncthreads();
        if (i < n) {
            int count = min(TILE, n - base);
            _Pragma("unroll 4")
            for (int k = 0; k < count; ++k) {
                df64 dx = df64_add_sloppy(sx[k], {-xi.hi, -xi.lo});
                df64 dy = df64_add_sloppy(sy[k], {-yi.hi, -yi.lo});
                df64 dz = df64_add_sloppy(sz[k], {-zi.hi, -zi.lo});
                df64 r2 = df64_fma_opt(dx, dx, df64_fma_opt(dy, dy, df64_fma_opt(dz, dz, eps2)));
                df64 inv_r = df64_rsqrt_opt(r2);
                df64 s = df64_mul_sota(df64_mul_sota(inv_r, inv_r), df64_mul_sota(inv_r, sm[k]));
                ax = df64_fma_lazy(dx, s, ax);
                ay = df64_fma_lazy(dy, s, ay);
                az = df64_fma_lazy(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        acc_out[i * 3 + 0] = df64_to_double(ax);
        acc_out[i * 3 + 1] = df64_to_double(ay);
        acc_out[i * 3 + 2] = df64_to_double(az);
    }
}

struct alignas(16) BfpBody {
    int64_t x, y, z;
    uint32_t m_hi, m_lo;
};

// Branchless direct r^(-3/2) cubic Halley interaction in normalized fixed-point.
// Positions live in Q8.55, masses in U6.58, r^2 in Q9.54; even-CLZ normalization maps
// r^2 = R * 2^(2k) with R in [1, 4). Positive intermediates use unsigned mul.wide.u32
// directly on raw 32-bit halves (zero bfp64_split on R, y0^2, y0^3, and m) and exact
// >>32 high-word reduction for y0^3.
__device__ __forceinline__ void nbody_bfp64_pair(
    int64_t xi,
    int64_t yi,
    int64_t zi,
    const BfpBody& bj,
    bfp64_split_acc& ax,
    bfp64_split_acc& ay,
    bfp64_split_acc& az
) {
    constexpr int64_t kEps2Q54 = 180143985094819LL;  // llround(1e-2 * 2^54)
    constexpr int64_t kEps2Hi = kEps2Q54 >> 8;
    constexpr int64_t kEps2Mid = ((kEps2Q54 & 0xFFLL) << 23) + (1LL << 22);

    int64_t dx = bj.x - xi;
    int64_t dy = bj.y - yi;
    int64_t dz = bj.z - zi;

    int32_t dx1, dx0, dy1, dy0, dz1, dz0;
    bfp64_split(dx, dx1, dx0);
    bfp64_split(dy, dy1, dy0);
    bfp64_split(dz, dz1, dz0);

    int64_t r2_mid = kEps2Mid;
    int64_t r2_hi = kEps2Hi;
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_mid) : "r"(dx1), "r"(dx0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_mid) : "r"(dy1), "r"(dy0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_mid) : "r"(dz1), "r"(dz0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_hi) : "r"(dx1), "r"(dx1));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_hi) : "r"(dy1), "r"(dy1));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_hi) : "r"(dz1), "r"(dz1));
    uint32_t r2_lo_hi = static_cast<uint32_t>(__mulhi(dx0, dx0)) +
                        static_cast<uint32_t>(__mulhi(dy0, dy0)) +
                        static_cast<uint32_t>(__mulhi(dz0, dz0));
    r2_mid += static_cast<int64_t>(r2_lo_hi >> 1);
    auto r2_u64 = static_cast<uint64_t>((r2_hi << 8) + (r2_mid >> 23));

    auto r2_hi32 = static_cast<uint32_t>(r2_u64 >> 32);
    int lz = __clz(r2_hi32);
    int lz_even = lz & ~1;
    uint32_t odd = static_cast<uint32_t>(lz & 1);

    uint64_t r2_norm = (r2_u64 << lz_even) >> 2;  // R * 2^60, R in [1, 4)
    auto r2_n1 = static_cast<uint32_t>(r2_norm >> 32);
    auto r2_n0 = static_cast<uint32_t>(r2_norm);

    uint32_t fbits = (r2_n1 >> (6u - odd)) + (0x3F800000u - (odd << 23));
    float y0_f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0_f) : "f"(__uint_as_float(fbits)));
    uint32_t y0_q30 = __float2uint_rn(y0_f * 1073741824.0f);  // (0.5, 1.0] in U2.30

    uint64_t y0_sq_q60;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(y0_sq_q60) : "r"(y0_q30), "r"(y0_q30));
    auto y2_1 = static_cast<uint32_t>(y0_sq_q60 >> 32);
    auto y2_0 = static_cast<uint32_t>(y0_sq_q60);

    uint64_t ay_mid, ay_hi;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ay_mid) : "r"(r2_n1), "r"(y2_0));
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(ay_mid) : "r"(r2_n0), "r"(y2_1));
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ay_hi) : "r"(r2_n1), "r"(y2_1));
    int64_t e_q60 = ((1LL << 60) + 85LL) - static_cast<int64_t>((ay_hi << 4) + (ay_mid >> 28));

    uint32_t y3_lo_hi;
    asm("mul.hi.u32 %0, %1, %2;" : "=r"(y3_lo_hi) : "r"(y2_0), "r"(y0_q30));
    uint64_t y3_q58 = static_cast<uint64_t>(y3_lo_hi);
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(y3_q58) : "r"(y2_1), "r"(y0_q30));

    auto e_32 = static_cast<int32_t>(e_q60 >> 8);
    auto e_top = static_cast<int32_t>(e_q60 >> 14);
    int32_t e2_32 = __mulhi(e_top, e_top);
    int32_t delta3_32 = e_32 + (e_32 >> 1) + ((e2_32 * 15) >> 11);

    auto y3_1 = static_cast<uint32_t>(y3_q58 >> 32);
    auto y3_0 = static_cast<uint32_t>(y3_q58);
    uint64_t ym_mid, ym_hi;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ym_mid) : "r"(y3_1), "r"(bj.m_lo));
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(ym_mid) : "r"(y3_0), "r"(bj.m_hi));
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ym_hi) : "r"(y3_1), "r"(bj.m_hi));
    uint64_t y3m_q60 = (ym_hi << 8) + (ym_mid >> 24);

    auto y3m_hi32 = static_cast<int32_t>((y3m_q60 + 0x80000000ULL) >> 32);
    int64_t sd;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(sd) : "r"(y3m_hi32), "r"(delta3_32));
    // Q1.63 scale (valid for 0 <= m < 2.0) keeps rsh = 24 - 3*(lz_even/2) in [0, 24]
    // for all softened pairs r^2 >= 0.01, eliminating the rsh <= 0 select path.
    uint64_t s_norm_q63 = (y3m_q60 << 3) + static_cast<uint64_t>(sd >> 17);
    int32_t rsh = 24 - 3 * (lz_even >> 1);
    auto s_q51 = static_cast<int64_t>((s_norm_q63 + ((1ULL << rsh) >> 1)) >> rsh);

    int32_t s1, s0_i;
    bfp64_split(s_q51, s1, s0_i);
    uint32_t mx, my, mz;
    asm("mad.hi.s32 %0, %1, %2, 0x40000000;" : "=r"(mx) : "r"(dx0), "r"(s0_i));
    asm("mad.hi.s32 %0, %1, %2, 0x40000000;" : "=r"(my) : "r"(dy0), "r"(s0_i));
    asm("mad.hi.s32 %0, %1, %2, 0x40000000;" : "=r"(mz) : "r"(dz0), "r"(s0_i));
    ax.mid += static_cast<uint64_t>(mx);
    ay.mid += static_cast<uint64_t>(my);
    az.mid += static_cast<uint64_t>(mz);
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ax.mid) : "r"(dx1), "r"(s0_i));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ax.mid) : "r"(dx0), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ax.hi) : "r"(dx1), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ay.mid) : "r"(dy1), "r"(s0_i));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ay.mid) : "r"(dy0), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ay.hi) : "r"(dy1), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(az.mid) : "r"(dz1), "r"(s0_i));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(az.mid) : "r"(dz0), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(az.hi) : "r"(dz1), "r"(s1));
}

// 2D Split-K BFP64 N-Body (128 threads/block x Split-K=12 = 1,536 blocks = 99.7% SM balance on
// 70 SMs at 75% occupancy, TILE=128 packed BfpBody LDS.128).
static constexpr int kNBodyBfpSplitK = 12;
static constexpr int kNBodyBfpThreads = 128;

__global__ void
k_nbody_bfp64_cubic(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = kNBodyBfpThreads;
    __shared__ BfpBody sb[TILE];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int chunk = (n + kNBodyBfpSplitK - 1) / kNBodyBfpSplitK;
    int k_start = blockIdx.y * chunk;
    int k_end = min(k_start + chunk, n);

    int64_t xi = (i < n) ? double_to_bfp64<55>(bodies[i].x, 0) : 0LL;
    int64_t yi = (i < n) ? double_to_bfp64<55>(bodies[i].y, 0) : 0LL;
    int64_t zi = (i < n) ? double_to_bfp64<55>(bodies[i].z, 0) : 0LL;

    int64_t fx = 0LL, fy = 0LL, fz = 0LL;

    for (int base = k_start; base < k_end; base += TILE) {
        if (base + threadIdx.x < k_end) {
            BodyD bj = bodies[base + threadIdx.x];
            auto mq = static_cast<uint64_t>(double_to_bfp64<58>(bj.m, 0));
            sb[threadIdx.x] = {
                double_to_bfp64<55>(bj.x, 0),
                double_to_bfp64<55>(bj.y, 0),
                double_to_bfp64<55>(bj.z, 0),
                static_cast<uint32_t>(mq >> 32),
                static_cast<uint32_t>(mq),
            };
        }
        __syncthreads();

        if (i < n) {
            int count = min(TILE, k_end - base);
            bfp64_split_acc ax, ay, az;
            ax.hi = 0LL;
            ay.hi = 0LL;
            az.hi = 0LL;
            int64_t mid_bias = -static_cast<int64_t>(count) * 0x40000000LL;
            ax.mid = mid_bias;
            ay.mid = mid_bias;
            az.mid = mid_bias;
            _Pragma("unroll 2")
            for (int k = 0; k < count; ++k) {
                nbody_bfp64_pair(xi, yi, zi, sb[k], ax, ay, az);
            }
            fx += (ax.hi << 6) + ((ax.mid + (1LL << 25)) >> 26);
            fy += (ay.hi << 6) + ((ay.mid + (1LL << 25)) >> 26);
            fz += (az.hi << 6) + ((az.mid + (1LL << 25)) >> 26);
        }
        __syncthreads();
    }

    if (i < n) {
        atomicAdd(&acc_out[i * 3 + 0], bfp64_to_double<48>(fx, 0));
        atomicAdd(&acc_out[i * 3 + 1], bfp64_to_double<48>(fy, 0));
        atomicAdd(&acc_out[i * 3 + 2], bfp64_to_double<48>(fz, 0));
    }
}

// Decoupled 2D Split-K dual-pipe N-Body (224 threads = 6 BFP64 warps + 1 Native warp,
// coprime to 4 SMSPs so Native warps balance across all sub-partitions at 85.7%:14.3%).
// BFP64 warps sync only among themselves via bar.sync 1, 192; the Native warp streams
// bodies[k] from L1/L2 with zero shared memory and zero CTA-wide barriers.
static constexpr int kNBodyDualSplitK = 17;
static constexpr int kNBodyDualThreads = 224;

__global__ void
k_nbody_dualpipe(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = 192;
    __shared__ BfpBody sb[TILE];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int warp_id = threadIdx.x >> 5;
    bool is_bfp = (warp_id < 6);

    int chunk = (n + kNBodyDualSplitK - 1) / kNBodyDualSplitK;
    int k_start = blockIdx.y * chunk;
    int k_end = min(k_start + chunk, n);

    if (is_bfp) {
        int64_t xi = (i < n) ? double_to_bfp64<55>(bodies[i].x, 0) : 0LL;
        int64_t yi = (i < n) ? double_to_bfp64<55>(bodies[i].y, 0) : 0LL;
        int64_t zi = (i < n) ? double_to_bfp64<55>(bodies[i].z, 0) : 0LL;
        int64_t fx = 0LL, fy = 0LL, fz = 0LL;

        for (int base = k_start; base < k_end; base += TILE) {
            if (base + threadIdx.x < k_end) {
                BodyD bj = bodies[base + threadIdx.x];
                auto mq = static_cast<uint64_t>(double_to_bfp64<58>(bj.m, 0));
                sb[threadIdx.x] = {
                    double_to_bfp64<55>(bj.x, 0),
                    double_to_bfp64<55>(bj.y, 0),
                    double_to_bfp64<55>(bj.z, 0),
                    static_cast<uint32_t>(mq >> 32),
                    static_cast<uint32_t>(mq),
                };
            }
            asm volatile("bar.sync 1, 192;" ::: "memory");
            if (i < n) {
                int count = min(TILE, k_end - base);
                bfp64_split_acc ax, ay, az;
                ax.hi = 0LL;
                ay.hi = 0LL;
                az.hi = 0LL;
                int64_t mid_bias = -static_cast<int64_t>(count) * 0x40000000LL;
                ax.mid = mid_bias;
                ay.mid = mid_bias;
                az.mid = mid_bias;
                _Pragma("unroll 2")
                for (int k = 0; k < count; ++k) {
                    nbody_bfp64_pair(xi, yi, zi, sb[k], ax, ay, az);
                }
                fx += (ax.hi << 6) + ((ax.mid + (1LL << 25)) >> 26);
                fy += (ay.hi << 6) + ((ay.mid + (1LL << 25)) >> 26);
                fz += (az.hi << 6) + ((az.mid + (1LL << 25)) >> 26);
            }
            asm volatile("bar.sync 1, 192;" ::: "memory");
        }
        if (i < n) {
            atomicAdd(&acc_out[i * 3 + 0], bfp64_to_double<48>(fx, 0));
            atomicAdd(&acc_out[i * 3 + 1], bfp64_to_double<48>(fy, 0));
            atomicAdd(&acc_out[i * 3 + 2], bfp64_to_double<48>(fz, 0));
        }
    } else {
        if (i >= n) return;
        BodyD bi = bodies[i];
        double ax = 0.0, ay = 0.0, az = 0.0;
        constexpr double eps2 = 1e-2;
        _Pragma("unroll 4")
        for (int k = k_start; k < k_end; ++k) {
            BodyD bj = bodies[k];
            double dx = bj.x - bi.x;
            double dy = bj.y - bi.y;
            double dz = bj.z - bi.z;
            double r2 = fma(dx, dx, fma(dy, dy, fma(dz, dz, eps2)));
            double inv_r = rsqrt(r2);
            double s = inv_r * inv_r * inv_r * bj.m;
            ax = fma(dx, s, ax);
            ay = fma(dy, s, ay);
            az = fma(dz, s, az);
        }
        atomicAdd(&acc_out[i * 3 + 0], ax);
        atomicAdd(&acc_out[i * 3 + 1], ay);
        atomicAdd(&acc_out[i * 3 + 2], az);
    }
}

// ============================================================================
// Workload 4: 64-Tap 1D Convolution / FIR Filter
// ============================================================================

__constant__ double c_fir_d[64];
__constant__ int32_t c_fir_b1[64];
__constant__ int32_t c_fir_b0[64];
__constant__ tc_b_frag c_fir_tc_b[16][32];
__device__ uint2 g_fir_oz2_b[kOzNumModuli][3][32];

__global__ void k_fir64_native(const double* __restrict__ in, double* __restrict__ out, int n) {
    constexpr int BLOCK = 256;
    __shared__ double smem[BLOCK + 64];
    int base = blockIdx.x * BLOCK;
    int tid = threadIdx.x;
    smem[tid] = in[min(base + tid, n + 63)];
    if (tid < 64) smem[BLOCK + tid] = in[min(base + BLOCK + tid, n + 63)];
    __syncthreads();
    if (base + tid >= n) return;
    double acc = 0.0;
    _Pragma("unroll 8")
    for (int k = 0; k < 64; ++k) {
        acc = fma(smem[tid + k], c_fir_d[k], acc);
    }
    out[base + tid] = acc;
}

__global__ void k_fir64_tf72(const double* __restrict__ in, double* __restrict__ out, int n) {
    constexpr int BLOCK = 256;
    __shared__ double smem[BLOCK + 64];
    int base = blockIdx.x * BLOCK;
    int tid = threadIdx.x;
    smem[tid] = in[min(base + tid, n + 63)];
    if (tid < 64) smem[BLOCK + tid] = in[min(base + BLOCK + tid, n + 63)];
    __syncthreads();
    if (base + tid >= n) return;
    tf72 acc = {0.0f, 0.0f, 0.0f};
    for (int k = 0; k < 64; ++k) {
        acc =
            tf72_fma_kouya2026(tf72_from_double(smem[tid + k]), tf72_from_double(c_fir_d[k]), acc);
    }
    out[base + tid] = tf72_to_double(acc);
}

// Pre-split LDS.128 sliding-window BFP64 FIR (4 consecutive outputs/thread = 1024/block).
__global__ void
k_fir64_bfp64(const double* __restrict__ in, double* __restrict__ out, int n, int32_t ex) {
    constexpr int BLOCK = 256;
    constexpr int BLOCK_OUT = BLOCK * 4;
    __shared__ alignas(16) int32_t smem_a1[BLOCK_OUT + 68];
    __shared__ alignas(16) int32_t smem_a0[BLOCK_OUT + 68];
    int base = blockIdx.x * BLOCK_OUT;
    int tid = threadIdx.x;
    for (int idx = tid; idx < BLOCK_OUT + 64; idx += BLOCK) {
        int64_t q = double_to_bfp64<58>(in[min(base + idx, n + 63)], ex);
        int32_t a1, a0;
        bfp64_split(q, a1, a0);
        smem_a1[idx] = a1;
        smem_a0[idx] = a0;
    }
    __syncthreads();
    int out_base = base + tid * 4;
    if (out_base >= n) return;

    const auto* v1 = reinterpret_cast<const int4*>(smem_a1);
    const auto* v0 = reinterpret_cast<const int4*>(smem_a0);
    int4 c1 = v1[tid];
    int4 c0 = v0[tid];

    bfp64_split_acc acc0, acc1, acc2, acc3;
    acc0.clear();
    acc1.clear();
    acc2.clear();
    acc3.clear();

    _Pragma("unroll 4")
    for (int blk = 0; blk < 16; ++blk) {
        int4 n1 = v1[tid + blk + 1];
        int4 n0 = v0[tid + blk + 1];
        int k = blk * 4;

        int32_t b1_0 = c_fir_b1[k + 0], b0_0 = c_fir_b0[k + 0];
        acc0.mac_limbs(c1.x, c0.x, b1_0, b0_0);
        acc1.mac_limbs(c1.y, c0.y, b1_0, b0_0);
        acc2.mac_limbs(c1.z, c0.z, b1_0, b0_0);
        acc3.mac_limbs(c1.w, c0.w, b1_0, b0_0);

        int32_t b1_1 = c_fir_b1[k + 1], b0_1 = c_fir_b0[k + 1];
        acc0.mac_limbs(c1.y, c0.y, b1_1, b0_1);
        acc1.mac_limbs(c1.z, c0.z, b1_1, b0_1);
        acc2.mac_limbs(c1.w, c0.w, b1_1, b0_1);
        acc3.mac_limbs(n1.x, n0.x, b1_1, b0_1);

        int32_t b1_2 = c_fir_b1[k + 2], b0_2 = c_fir_b0[k + 2];
        acc0.mac_limbs(c1.z, c0.z, b1_2, b0_2);
        acc1.mac_limbs(c1.w, c0.w, b1_2, b0_2);
        acc2.mac_limbs(n1.x, n0.x, b1_2, b0_2);
        acc3.mac_limbs(n1.y, n0.y, b1_2, b0_2);

        int32_t b1_3 = c_fir_b1[k + 3], b0_3 = c_fir_b0[k + 3];
        acc0.mac_limbs(c1.w, c0.w, b1_3, b0_3);
        acc1.mac_limbs(n1.x, n0.x, b1_3, b0_3);
        acc2.mac_limbs(n1.y, n0.y, b1_3, b0_3);
        acc3.mac_limbs(n1.z, n0.z, b1_3, b0_3);

        c1 = n1;
        c0 = n0;
    }

    out[out_base + 0] = bfp64_to_double<58>(acc0.finalize<58>(), ex);
    if (out_base + 1 < n) out[out_base + 1] = bfp64_to_double<58>(acc1.finalize<58>(), ex);
    if (out_base + 2 < n) out[out_base + 2] = bfp64_to_double<58>(acc2.finalize<58>(), ex);
    if (out_base + 3 < n) out[out_base + 3] = bfp64_to_double<58>(acc3.finalize<58>(), ex);
}

// Even/odd sliding register window for 4 MMA tiles (64 outputs/warp, 64 taps).
// Separates even and odd tap blocks so each pass holds 8 pairs (16 regs) and loads
// 60 LDS.U32 total across all 64 IMMA instructions (0.94 LDS per IMMA).
__device__ __forceinline__ void fir64_tc_warp_sliding(
    const uint32_t* __restrict__ smem_u32,
    const uint2 (&smem_b)[16][32],
    int warp_out_base,
    int lane,
    tc_fp64_acc& acc0,
    tc_fp64_acc& acc1,
    tc_fp64_acc& acc2,
    tc_fp64_acc& acc3
) {
    int g = lane >> 2;
    int ltid = lane & 3;
    int t_off = ltid >> 1;
    int word_hi = ltid & 1;
    const uint32_t* u_ptr = smem_u32 + (warp_out_base + g + t_off) * 2 + word_hi;

    _Pragma("unroll")
    for (int parity = 0; parity < 2; ++parity) {
        uint32_t p0 = u_ptr[(0 + parity) * 8], q0 = u_ptr[(0 + parity) * 8 + 4];
        uint32_t p1 = u_ptr[(2 + parity) * 8], q1 = u_ptr[(2 + parity) * 8 + 4];
        uint32_t p2 = u_ptr[(4 + parity) * 8], q2 = u_ptr[(4 + parity) * 8 + 4];
        uint32_t p3 = u_ptr[(6 + parity) * 8], q3 = u_ptr[(6 + parity) * 8 + 4];
        uint32_t p4 = u_ptr[(8 + parity) * 8], q4 = u_ptr[(8 + parity) * 8 + 4];
        uint32_t p5 = u_ptr[(10 + parity) * 8], q5 = u_ptr[(10 + parity) * 8 + 4];
        uint32_t p6 = u_ptr[(12 + parity) * 8], q6 = u_ptr[(12 + parity) * 8 + 4];
        uint32_t p7 = u_ptr[(14 + parity) * 8], q7 = u_ptr[(14 + parity) * 8 + 4];

        _Pragma("unroll")
        for (int step = 0; step < 8; ++step) {
            int blk = step * 2 + parity;
            uint2 b_raw = smem_b[blk][lane];
            tc_b_frag bf = {b_raw.x, b_raw.y};
            acc0.mma(p0, p1, q0, q1, bf);
            acc1.mma(p2, p3, q2, q3, bf);
            acc2.mma(p4, p5, q4, q5, bf);
            acc3.mma(p6, p7, q6, q7, bf);

            if (step < 7) {
                int next_m = (step + 8) * 2 + parity;
                p0 = p1;
                p1 = p2;
                p2 = p3;
                p3 = p4;
                p4 = p5;
                p5 = p6;
                p6 = p7;
                q0 = q1;
                q1 = q2;
                q2 = q3;
                q3 = q4;
                q4 = q5;
                q5 = q6;
                q6 = q7;
                p7 = u_ptr[next_m * 8];
                q7 = u_ptr[next_m * 8 + 4];
            }
        }
    }
}

// TC-FP64 64-tap FIR (2,048 outputs/block = 8 warps x 4 sliding-window passes,
// 4 blocks/SM = 32 warps/SM, zero spills, 21.0 KB smem).
static constexpr int kFirTcBlockOut = 2048;
static constexpr int kFirTcThreads = 256;

__global__ void
k_fir64_tc_fp64(const double* __restrict__ in, double* __restrict__ out, int n, int32_t ex) {
    constexpr int PASSES = 4;
    constexpr int OUT_PER_WARP = 64 * PASSES;
    constexpr int BLOCK_OUT = kFirTcBlockOut;
    __shared__ alignas(16) uint64_t smem_bal[BLOCK_OUT + 64];
    __shared__ alignas(8) uint2 smem_b[16][32];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;
    int base = blockIdx.x * BLOCK_OUT;

    _Pragma("unroll")
    for (int blk = warp_id; blk < 16; blk += 8) {
        tc_b_frag bf = c_fir_tc_b[blk][lane];
        smem_b[blk][lane] = make_uint2(bf.b0, bf.b1);
    }

    const auto* in2 = reinterpret_cast<const double2*>(in);
    auto* smem_bal2 = reinterpret_cast<ulonglong2*>(smem_bal);
    int max_pair = (n + 62) >> 1;
    for (int idx2 = tid; idx2 < (BLOCK_OUT + 64) / 2; idx2 += kFirTcThreads) {
        double2 dv = in2[min((base >> 1) + idx2, max_pair)];
        smem_bal2[idx2] = make_ulonglong2(
            tc_to_bal7(double_to_bfp64<kTcFracBits>(dv.x, ex)),
            tc_to_bal7(double_to_bfp64<kTcFracBits>(dv.y, ex))
        );
    }
    __syncthreads();

    int g = lane >> 2;
    int ltid = lane & 3;
    const auto* smem_u32 = reinterpret_cast<const uint32_t*>(smem_bal);

    _Pragma("unroll 1")
    for (int pass = 0; pass < PASSES; ++pass) {
        int warp_out_base = warp_id * OUT_PER_WARP + pass * 64;
        if (base + warp_out_base >= n) break;

        tc_fp64_acc acc0, acc1, acc2, acc3;
        acc0.clear();
        acc1.clear();
        acc2.clear();
        acc3.clear();
        fir64_tc_warp_sliding(smem_u32, smem_b, warp_out_base, lane, acc0, acc1, acc2, acc3);

        int64_t my_lo, my_hi;
        tc_finalize_quad4(acc0, acc1, acc2, acc3, my_lo, my_hi, lane);
        int o0 = base + warp_out_base + ltid * 16 + g;
        int o1 = o0 + 8;
        if (o0 < n) out[o0] = bfp64_to_double<kTcFracBits>(my_lo, ex);
        if (o1 < n) out[o1] = bfp64_to_double<kTcFracBits>(my_hi, ex);
    }
}

// Symmetric-SMSP dual-pipe TC+Native FIR (512 threads = 16 warps, 4 warps/SMSP, 5,120
// outputs/block):
//   - Warps 0..11 (3/SMSP): TC-FP64 (4,608 outputs, 90.0%, Tensor pipe)
//   - Warps 12..15(1/SMSP): Native  (  512 outputs, 10.0%, FP64 pipe)
// 2 blocks/SM = 32 warps/SM (64 regs/thread, zero spills, 46.1 KB smem, 1.25% halo).
static constexpr int kFirDualBlockOut = 5120;

__global__ __launch_bounds__(512, 2) void k_fir64_dualpipe(
    const double* __restrict__ in,
    double* __restrict__ out,
    int n,
    int32_t ex
) {
    constexpr int kTcOut = 4608;
    constexpr int kNatOut = 512;
    constexpr int kTotalPairs = (kFirDualBlockOut + 64) / 2;

    __shared__ alignas(16) uint64_t smem_bal[kTcOut + 64];
    __shared__ alignas(8) uint2 smem_b[16][32];
    __shared__ alignas(16) double smem_d[kNatOut + 64];

    {
        int tid = threadIdx.x;
        int warp_id = tid >> 5;
        int lane = tid & 31;
        int base_pair = (blockIdx.x * kFirDualBlockOut) >> 1;

        {
            tc_b_frag bf = c_fir_tc_b[warp_id][lane];
            smem_b[warp_id][lane] = make_uint2(bf.b0, bf.b1);
        }

        const auto* in2 = reinterpret_cast<const double2*>(in);
        auto* smem_bal2 = reinterpret_cast<ulonglong2*>(smem_bal);
        auto* smem_d2 = reinterpret_cast<double2*>(smem_d);
        int max_pair = (n + 62) >> 1;

        for (int idx2 = tid; idx2 < kTotalPairs; idx2 += 512) {
            double2 dv = in2[min(base_pair + idx2, max_pair)];
            if (idx2 < (kTcOut + 64) / 2) {
                smem_bal2[idx2] = make_ulonglong2(
                    tc_to_bal7(double_to_bfp64<kTcFracBits>(dv.x, ex)),
                    tc_to_bal7(double_to_bfp64<kTcFracBits>(dv.y, ex))
                );
            }
            if (idx2 >= kTcOut / 2) {
                smem_d2[idx2 - kTcOut / 2] = dv;
            }
        }
    }
    __syncthreads();

    int warp_id = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    int base = blockIdx.x * kFirDualBlockOut;

    if (warp_id < 12) {
        _Pragma("unroll 1")
        for (int pass = 0; pass < 6; ++pass) {
            int warp_out_base = warp_id * 384 + pass * 64;
            if (base + warp_out_base >= n) break;
            tc_fp64_acc acc0, acc1, acc2, acc3;
            acc0.clear();
            acc1.clear();
            acc2.clear();
            acc3.clear();
            fir64_tc_warp_sliding(
                reinterpret_cast<const uint32_t*>(smem_bal),
                smem_b,
                warp_out_base,
                lane,
                acc0,
                acc1,
                acc2,
                acc3
            );

            int64_t my_lo, my_hi;
            tc_finalize_quad4(acc0, acc1, acc2, acc3, my_lo, my_hi, lane);
            int g = lane >> 2;
            int ltid = lane & 3;
            int o0 = base + warp_out_base + ltid * 16 + g;
            if (o0 < n) out[o0] = bfp64_to_double<kTcFracBits>(my_lo, ex);
            if (o0 + 8 < n) out[o0 + 8] = bfp64_to_double<kTcFracBits>(my_hi, ex);
        }
    } else {
        int n_tid = (warp_id - 12) * 32 + lane;
        int out_base = base + kTcOut + n_tid * 4;
        if (out_base >= n) return;
        const auto* sd2 = reinterpret_cast<const double2*>(smem_d);
        double2 d_cur0 = sd2[n_tid * 2 + 0];
        double2 d_cur1 = sd2[n_tid * 2 + 1];
        double acc0 = 0.0, acc1 = 0.0, acc2 = 0.0, acc3 = 0.0;
        _Pragma("unroll 4")
        for (int blk = 0; blk < 16; ++blk) {
            double2 d_nxt0 = sd2[n_tid * 2 + blk * 2 + 2];
            double2 d_nxt1 = sd2[n_tid * 2 + blk * 2 + 3];
            int k = blk * 4;
            double w0 = c_fir_d[k + 0];
            acc0 = fma(d_cur0.x, w0, acc0);
            acc1 = fma(d_cur0.y, w0, acc1);
            acc2 = fma(d_cur1.x, w0, acc2);
            acc3 = fma(d_cur1.y, w0, acc3);

            double w1 = c_fir_d[k + 1];
            acc0 = fma(d_cur0.y, w1, acc0);
            acc1 = fma(d_cur1.x, w1, acc1);
            acc2 = fma(d_cur1.y, w1, acc2);
            acc3 = fma(d_nxt0.x, w1, acc3);

            double w2 = c_fir_d[k + 2];
            acc0 = fma(d_cur1.x, w2, acc0);
            acc1 = fma(d_cur1.y, w2, acc1);
            acc2 = fma(d_nxt0.x, w2, acc2);
            acc3 = fma(d_nxt0.y, w2, acc3);

            double w3 = c_fir_d[k + 3];
            acc0 = fma(d_cur1.y, w3, acc0);
            acc1 = fma(d_nxt0.x, w3, acc1);
            acc2 = fma(d_nxt0.y, w3, acc2);
            acc3 = fma(d_nxt1.x, w3, acc3);

            d_cur0 = d_nxt0;
            d_cur1 = d_nxt1;
        }
        out[out_base + 0] = acc0;
        if (out_base + 1 < n) out[out_base + 1] = acc1;
        if (out_base + 2 < n) out[out_base + 2] = acc2;
        if (out_base + 3 < n) out[out_base + 3] = acc3;
    }
}

// ============================================================================
// Constant-Memory Initialisers
// ============================================================================

inline void init_poly_constants(cuda::stream_ref stream) {
    double h_d[16];
    int64_t h_bfp[16];
    int64_t h_seed_hi[5], h_seed_mid[5];
    int32_t h_b1[16], h_b0[16];
    tc_b_frag h_tc[4][32];
    double fact = 1.0;
    for (int k = 0; k < 16; ++k) {
        if (k > 0) fact *= k;
        h_d[k] = 1.0 / fact;
        h_bfp[k] = static_cast<int64_t>(std::llround(h_d[k] * static_cast<double>(1LL << 57)));
        h_b0[k] = static_cast<int32_t>(h_bfp[k]);
        h_b1[k] = static_cast<int32_t>((h_bfp[k] + 0x80000000LL) >> 32);
    }
    for (int blk = 0; blk < 5; ++blk) {
        int64_t c = h_bfp[blk * 3];
        h_seed_hi[blk] = c >> 7;
        h_seed_mid[blk] = (c & 0x7FLL) << 25;
    }
    for (int blk = 0; blk < 4; ++blk) {
        int64_t w[4];
        for (int j = 0; j < 4; ++j) {
            w[j] = static_cast<int64_t>(
                std::llround(h_d[blk * 4 + j] * static_cast<double>(1LL << 54))
            );
        }
        for (int lane = 0; lane < 32; ++lane)
            h_tc[blk][lane] = tc_make_b_frag(w[0], w[1], w[2], w[3], lane);
    }
    cudaMemcpyToSymbolAsync(c_poly_d, h_d, sizeof(h_d), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(
        c_poly_seed_hi, h_seed_hi, sizeof(h_seed_hi), 0, cudaMemcpyHostToDevice, stream.get()
    );
    cudaMemcpyToSymbolAsync(
        c_poly_seed_mid, h_seed_mid, sizeof(h_seed_mid), 0, cudaMemcpyHostToDevice, stream.get()
    );
    cudaMemcpyToSymbolAsync(c_poly_b1, h_b1, sizeof(h_b1), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_poly_b0, h_b0, sizeof(h_b0), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(
        c_poly_tc_b, h_tc, sizeof(h_tc), 0, cudaMemcpyHostToDevice, stream.get()
    );
}

inline void init_stencil_constants(cuda::stream_ref stream) {
    double h_d[28] = {};
    int32_t h_b1[28] = {}, h_b0[28] = {};
    tc_b_frag h_tc[7][32];
    int tap = 0;
    for (int dz = -1; dz <= 1; ++dz) {
        for (int dy = -1; dy <= 1; ++dy) {
            for (int dx = -1; dx <= 1; ++dx) {
                int r2 = dx * dx + dy * dy + dz * dz;
                double w = (r2 == 0) ? -0.5
                                     : ((r2 == 1) ? (1.0 / 24.0)
                                                  : ((r2 == 2) ? (1.0 / 72.0) : (1.0 / 96.0)));
                h_d[tap] = w;
                auto q58 = static_cast<int64_t>(std::llround(w * static_cast<double>(1LL << 58)));
                h_b0[tap] = static_cast<int32_t>(q58);
                h_b1[tap] = static_cast<int32_t>((q58 + 0x80000000LL) >> 32);
                ++tap;
            }
        }
    }
    for (int blk = 0; blk < 7; ++blk) {
        int64_t w[4];
        for (int j = 0; j < 4; ++j) {
            w[j] = static_cast<int64_t>(
                std::llround(h_d[blk * 4 + j] * static_cast<double>(1LL << 54))
            );
        }
        for (int lane = 0; lane < 32; ++lane)
            h_tc[blk][lane] = tc_make_b_frag(w[0], w[1], w[2], w[3], lane);
    }
    cudaMemcpyToSymbolAsync(c_st_d, h_d, sizeof(h_d), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_st_b1, h_b1, sizeof(h_b1), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_st_b0, h_b0, sizeof(h_b0), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_st_tc_b, h_tc, sizeof(h_tc), 0, cudaMemcpyHostToDevice, stream.get());
}

inline void init_fir_constants(cuda::stream_ref stream) {
    double h_d[64];
    int32_t h_b1[64], h_b0[64];
    tc_b_frag h_tc[16][32];
    for (int k = 0; k < 64; ++k) {
        double x = (static_cast<double>(k) - 31.5) * 0.25;
        double w = (std::sin(x) / x) * (0.54 - 0.46 * std::cos(2.0 * M_PI * k / 63.0)) * 0.05;
        h_d[k] = w;
        auto q58 = static_cast<int64_t>(std::llround(w * static_cast<double>(1LL << 58)));
        h_b0[k] = static_cast<int32_t>(q58);
        h_b1[k] = static_cast<int32_t>((q58 + 0x80000000LL) >> 32);
    }
    for (int blk = 0; blk < 16; ++blk) {
        int64_t w[4];
        for (int j = 0; j < 4; ++j) {
            w[j] = static_cast<int64_t>(
                std::llround(h_d[blk * 4 + j] * static_cast<double>(1LL << 54))
            );
        }
        for (int lane = 0; lane < 32; ++lane)
            h_tc[blk][lane] = tc_make_b_frag(w[0], w[1], w[2], w[3], lane);
    }
    cudaMemcpyToSymbolAsync(c_fir_d, h_d, sizeof(h_d), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_fir_b1, h_b1, sizeof(h_b1), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_fir_b0, h_b0, sizeof(h_b0), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(
        c_fir_tc_b, h_tc, sizeof(h_tc), 0, cudaMemcpyHostToDevice, stream.get()
    );

    // Precompute shift-tiled Ozaki-II B-fragments for 64-tap 1D convolution (N=8 shifted cols,
    // 3 K=32 tiles covering k = c + j in [0, 70]).
    uint2 h_oz2[kOzNumModuli][3][32];
    int64_t w_q54[64];
    for (int j = 0; j < 64; ++j) {
        w_q54[j] = static_cast<int64_t>(std::llround(h_d[j] * static_cast<double>(1LL << 54)));
    }
    for (int p = 0; p < kOzNumModuli; ++p) {
        int8_t w_mod[64];
        for (int j = 0; j < 64; ++j) w_mod[j] = oz2_mod_s8_premul(w_q54[j], p);
        for (int tile = 0; tile < 3; ++tile) {
            for (int lane = 0; lane < 32; ++lane) {
                int col = lane >> 2;
                int ltid = lane & 3;
                auto pack4 = [&](int k_base) -> uint32_t {
                    uint32_t word = 0u;
                    for (int b = 0; b < 4; ++b) {
                        int j = tile * 32 + k_base + b - col;
                        uint32_t bv = (j >= 0 && j < 64) ? static_cast<uint8_t>(w_mod[j]) : 0u;
                        word |= (bv << (8 * b));
                    }
                    return word;
                };
                h_oz2[p][tile][lane] = make_uint2(pack4(ltid * 4), pack4(16 + ltid * 4));
            }
        }
    }
    cudaMemcpyToSymbolAsync(
        g_fir_oz2_b, h_oz2, sizeof(h_oz2), 0, cudaMemcpyHostToDevice, stream.get()
    );
}

// Ozaki-II CRT 64-tap FIR (1,024 outputs/block = 8 warps x 128 outputs/warp via shift-tiled
// M=16, N=8, K=32 INT8 Tensor Core MMAs across 15 coprime moduli, pre-multiplied B-fragments,
// pure-FP32 90-bit CRT accumulation, PRMT residue packing, and coalesced STG.128 stores).
static constexpr int kFirOz2BlockOut = 1024;
static constexpr int kFirOz2Threads = 256;

__global__ void
k_fir64_ozaki2_crt(const double* __restrict__ in, double* __restrict__ out, int n, int32_t ex) {
    constexpr int kStrideWords = (kFirOz2BlockOut + 96) / 4;  // 280 uint32_t/modulus (16.8 KB)
    constexpr int kTotalPacks = (kFirOz2BlockOut + 64) / 4;   // 272 4-sample packs
    __shared__ alignas(16) uint32_t s_res[kOzNumModuli][kStrideWords];

    int base = blockIdx.x * kFirOz2BlockOut;
    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;

    _Pragma("unroll 1")
    for (int pack_idx = tid; pack_idx < kTotalPacks; pack_idx += kFirOz2Threads) {
        int i0 = base + pack_idx * 4;
        double v0, v1, v2, v3;
        if (i0 + 3 < n + 64) {
            double2 d01 = *reinterpret_cast<const double2*>(&in[i0]);
            double2 d23 = *reinterpret_cast<const double2*>(&in[i0 + 2]);
            v0 = d01.x;
            v1 = d01.y;
            v2 = d23.x;
            v3 = d23.y;
        } else {
            v0 = in[min(i0 + 0, n + 63)];
            v1 = in[min(i0 + 1, n + 63)];
            v2 = in[min(i0 + 2, n + 63)];
            v3 = in[min(i0 + 3, n + 63)];
        }
        uint64_t b0 = tc_to_bal7(double_to_bfp64<kOzFracBits>(v0, ex));
        uint64_t b1 = tc_to_bal7(double_to_bfp64<kOzFracBits>(v1, ex));
        uint64_t b2 = tc_to_bal7(double_to_bfp64<kOzFracBits>(v2, ex));
        uint64_t b3 = tc_to_bal7(double_to_bfp64<kOzFracBits>(v3, ex));
        auto b0l = static_cast<uint32_t>(b0), b0h = static_cast<uint32_t>(b0 >> 32);
        auto b1l = static_cast<uint32_t>(b1), b1h = static_cast<uint32_t>(b1 >> 32);
        auto b2l = static_cast<uint32_t>(b2), b2h = static_cast<uint32_t>(b2 >> 32);
        auto b3l = static_cast<uint32_t>(b3), b3h = static_cast<uint32_t>(b3 >> 32);

        auto store_mod = [&]<int P>() {
            uint32_t r0 = static_cast<uint32_t>(static_cast<int32_t>(oz2_mod_s8<P>(b0l, b0h)));
            uint32_t r1 = static_cast<uint32_t>(static_cast<int32_t>(oz2_mod_s8<P>(b1l, b1h)));
            uint32_t r2 = static_cast<uint32_t>(static_cast<int32_t>(oz2_mod_s8<P>(b2l, b2h)));
            uint32_t r3 = static_cast<uint32_t>(static_cast<int32_t>(oz2_mod_s8<P>(b3l, b3h)));
            uint32_t w01 = __byte_perm(r0, r1, 0x7740u);
            uint32_t w23 = __byte_perm(r2, r3, 0x7740u);
            s_res[P][pack_idx] = __byte_perm(w01, w23, 0x5410u);
        };
        store_mod.template operator()<0>();
        store_mod.template operator()<1>();
        store_mod.template operator()<2>();
        store_mod.template operator()<3>();
        store_mod.template operator()<4>();
        store_mod.template operator()<5>();
        store_mod.template operator()<6>();
        store_mod.template operator()<7>();
        store_mod.template operator()<8>();
        store_mod.template operator()<9>();
        store_mod.template operator()<10>();
        store_mod.template operator()<11>();
        store_mod.template operator()<12>();
        store_mod.template operator()<13>();
        store_mod.template operator()<14>();
    }
    __syncthreads();

    int warp_out_base = warp_id * 128;
    if (base + warp_out_base >= n) return;

    int g = lane >> 2;
    int ltid = lane & 3;
    int w0 = (warp_out_base + g * 8) / 4 + ltid;
    int w1 = (warp_out_base + (g + 8) * 8) / 4 + ltid;

    oz2_crt_acc acc0, acc1, acc2, acc3;

    auto run_mod = [&]<int P>() {
        const uint32_t* base_u32 = &s_res[P][0];
        int32_t d0 = 0, d1 = 0, d2 = 0, d3 = 0;

        uint2 b0 = __ldg(&g_fir_oz2_b[P][0][lane]);
        oz2_mma_s8(
            d0,
            d1,
            d2,
            d3,
            base_u32[w0],
            base_u32[w1],
            base_u32[w0 + 4],
            base_u32[w1 + 4],
            b0.x,
            b0.y
        );

        uint2 b1 = __ldg(&g_fir_oz2_b[P][1][lane]);
        oz2_mma_s8(
            d0,
            d1,
            d2,
            d3,
            base_u32[w0 + 8],
            base_u32[w1 + 8],
            base_u32[w0 + 12],
            base_u32[w1 + 12],
            b1.x,
            b1.y
        );

        uint2 b2 = __ldg(&g_fir_oz2_b[P][2][lane]);
        oz2_mma_s8(d0, d1, d2, d3, base_u32[w0 + 16], base_u32[w1 + 16], 0u, 0u, b2.x, b2.y);

        acc0.fold_premul<P>(d0);
        acc1.fold_premul<P>(d1);
        acc2.fold_premul<P>(d2);
        acc3.fold_premul<P>(d3);
    };

    run_mod.template operator()<0>();
    run_mod.template operator()<1>();
    run_mod.template operator()<2>();
    run_mod.template operator()<3>();
    run_mod.template operator()<4>();
    run_mod.template operator()<5>();
    run_mod.template operator()<6>();
    run_mod.template operator()<7>();
    run_mod.template operator()<8>();
    run_mod.template operator()<9>();
    run_mod.template operator()<10>();
    run_mod.template operator()<11>();
    run_mod.template operator()<12>();
    run_mod.template operator()<13>();
    run_mod.template operator()<14>();

    int32_t exp_scale = ex - 2 * kOzFracBits;
    int out_idx0 = base + warp_out_base + g * 8 + ltid * 2;
    {
        double r0 = acc0.finalize(exp_scale);
        double r1 = acc1.finalize(exp_scale);
        if (out_idx0 + 1 < n) {
            *reinterpret_cast<double2*>(&out[out_idx0]) = make_double2(r0, r1);
        } else if (out_idx0 < n) {
            out[out_idx0] = r0;
        }
    }
    int out_idx1 = base + warp_out_base + (g + 8) * 8 + ltid * 2;
    {
        double r2 = acc2.finalize(exp_scale);
        double r3 = acc3.finalize(exp_scale);
        if (out_idx1 + 1 < n) {
            *reinterpret_cast<double2*>(&out[out_idx1]) = make_double2(r2, r3);
        } else if (out_idx1 < n) {
            out[out_idx1] = r2;
        }
    }
}

// ============================================================================
// NVIDIA CCCL fpemu / fpmp2 Workload Baselines
// ============================================================================

template <typename T, bool UseMad>
__global__ void k_poly_cccl_fpemu(const double* __restrict__ in, double* __restrict__ out, int n) {
    static_assert(sizeof(T) == sizeof(uint4));
    __shared__ uint4 s_coeffs[16];
    if (threadIdx.x < 16) {
        s_coeffs[threadIdx.x] = cuda::std::bit_cast<uint4>(T(c_poly_d[threadIdx.x]));
    }
    __syncthreads();

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;

    T x(in[i]);
    T acc_sum(0.0);
    T step(kPolyStep);
    for (int r = 0; r < kPolyRepeats; ++r) {
        T p = cuda::std::bit_cast<T>(s_coeffs[15]);
        _Pragma("unroll 4")
        for (int k = 14; k >= 0; --k) {
            T ck = cuda::std::bit_cast<T>(s_coeffs[k]);
            if constexpr (UseMad) {
                p = mad(p, x, ck);
            } else {
                p = fma(p, x, ck);
            }
        }
        acc_sum = acc_sum + p;
        if constexpr (UseMad) {
            x = mad(p, step, x);
        } else {
            x = fma(p, step, x);
        }
    }
    out[i] = static_cast<double>(acc_sum);
}

__global__ void
k_poly_cccl_fp32mp2(const double* __restrict__ in, double* __restrict__ out, int n) {
    using Mp2 = cuda::experimental::fp32mp2_mid;
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    Mp2 coeffs[16];
    _Pragma("unroll")
    for (int k = 0; k < 16; ++k) coeffs[k] = Mp2(c_poly_d[k]);
    Mp2 x(in[i]);
    Mp2 step(kPolyStep);
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        Mp2 p = coeffs[15];
        _Pragma("unroll")
        for (int k = 14; k >= 0; --k) {
            p = fma(p, x, coeffs[k]);
        }
        double pd = static_cast<double>(p);
        acc_sum += pd;
        x = x + Mp2(pd * kPolyStep);
    }
    out[i] = acc_sum;
}

__global__ void k_stencil27_cccl_fpemu_unp(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz
) {
    using Unp = cuda::experimental::fp64emu_unpacked_mid;
    static_assert(sizeof(Unp) == sizeof(uint4));
    constexpr int BX = 16, BY = 8;
    __shared__ uint4 tile[3][BY + 2][BX + 2];
    __shared__ uint4 s_w[27];

    int tx = threadIdx.x, ty = threadIdx.y;
    int tid = ty * BX + tx;
    if (tid < 27) {
        s_w[tid] = cuda::std::bit_cast<uint4>(Unp(c_st_d[tid]));
    }

    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (BY + 2) * (BX + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += BX * BY) {
            int lx = idx % (BX + 2), ly = idx / (BX + 2);
            double v =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
            tile[slot][ly][lx] = cuda::std::bit_cast<uint4>(Unp(v));
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2;
    int gx = base_x + tx + 1, gy = base_y + ty + 1;
    bool valid = (gx < nx - 1 && gy < ny - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid) {
            Unp acc(0.0);
            int tap = 0;
            int slots[3] = {p0, p1, p2};
            for (int s : slots) {
                _Pragma("unroll")
                for (int dy = 0; dy < 3; ++dy) {
                    _Pragma("unroll")
                    for (int dx = 0; dx < 3; ++dx) {
                        Unp v = cuda::std::bit_cast<Unp>(tile[s][ty + dy][tx + dx]);
                        Unp w = cuda::std::bit_cast<Unp>(s_w[tap++]);
                        acc = mad(v, w, acc);
                    }
                }
            }
            out[gz * stride_z + gy * stride_y + gx] = static_cast<double>(acc);
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

__global__ void
k_nbody_cccl_fpemu_unp(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    using Unp = cuda::experimental::fp64emu_unpacked_mid;
    static_assert(sizeof(Unp) == sizeof(uint4));
    constexpr int TILE = 128;
    __shared__ uint4 sx[TILE], sy[TILE], sz[TILE], sm[TILE];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    Unp xi = (i < n) ? Unp(bodies[i].x) : Unp(0.0);
    Unp yi = (i < n) ? Unp(bodies[i].y) : Unp(0.0);
    Unp zi = (i < n) ? Unp(bodies[i].z) : Unp(0.0);
    Unp ax(0.0), ay(0.0), az(0.0);
    Unp eps2(1e-2);
    Unp one(1.0);

    for (int base = 0; base < n; base += TILE) {
        if (base + threadIdx.x < n) {
            BodyD bj = bodies[base + threadIdx.x];
            sx[threadIdx.x] = cuda::std::bit_cast<uint4>(Unp(bj.x));
            sy[threadIdx.x] = cuda::std::bit_cast<uint4>(Unp(bj.y));
            sz[threadIdx.x] = cuda::std::bit_cast<uint4>(Unp(bj.z));
            sm[threadIdx.x] = cuda::std::bit_cast<uint4>(Unp(bj.m));
        }
        __syncthreads();
        if (i < n) {
            int count = min(TILE, n - base);
            for (int k = 0; k < count; ++k) {
                Unp dx = cuda::std::bit_cast<Unp>(sx[k]) - xi;
                Unp dy = cuda::std::bit_cast<Unp>(sy[k]) - yi;
                Unp dz = cuda::std::bit_cast<Unp>(sz[k]) - zi;
                Unp r2 = mad(dx, dx, mad(dy, dy, mad(dz, dz, eps2)));
                Unp inv_r = one / sqrt(r2);
                Unp s = (inv_r * inv_r) * (inv_r * cuda::std::bit_cast<Unp>(sm[k]));
                ax = mad(dx, s, ax);
                ay = mad(dy, s, ay);
                az = mad(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        acc_out[i * 3 + 0] = static_cast<double>(ax);
        acc_out[i * 3 + 1] = static_cast<double>(ay);
        acc_out[i * 3 + 2] = static_cast<double>(az);
    }
}

__global__ void
k_nbody_cccl_fp32mp2(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    using Mp2 = cuda::experimental::fp32mp2_mid;
    constexpr int TILE = 128;
    __shared__ Mp2 sx[TILE], sy[TILE], sz[TILE], sm[TILE];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    Mp2 xi = (i < n) ? Mp2(bodies[i].x) : Mp2(0.0f, 0.0f);
    Mp2 yi = (i < n) ? Mp2(bodies[i].y) : Mp2(0.0f, 0.0f);
    Mp2 zi = (i < n) ? Mp2(bodies[i].z) : Mp2(0.0f, 0.0f);
    Mp2 ax(0.0f, 0.0f), ay(0.0f, 0.0f), az(0.0f, 0.0f);
    Mp2 eps2(1e-2);

    for (int base = 0; base < n; base += TILE) {
        if (base + threadIdx.x < n) {
            BodyD bj = bodies[base + threadIdx.x];
            sx[threadIdx.x] = Mp2(bj.x);
            sy[threadIdx.x] = Mp2(bj.y);
            sz[threadIdx.x] = Mp2(bj.z);
            sm[threadIdx.x] = Mp2(bj.m);
        }
        __syncthreads();
        if (i < n) {
            int count = min(TILE, n - base);
            _Pragma("unroll 4")
            for (int k = 0; k < count; ++k) {
                Mp2 dx = sx[k] - xi;
                Mp2 dy = sy[k] - yi;
                Mp2 dz = sz[k] - zi;
                Mp2 r2 = fma(dx, dx, fma(dy, dy, fma(dz, dz, eps2)));
                Mp2 inv_r = rsqrt(r2);
                Mp2 s = (inv_r * inv_r) * (inv_r * sm[k]);
                ax = fma(dx, s, ax);
                ay = fma(dy, s, ay);
                az = fma(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        acc_out[i * 3 + 0] = static_cast<double>(ax);
        acc_out[i * 3 + 1] = static_cast<double>(ay);
        acc_out[i * 3 + 2] = static_cast<double>(az);
    }
}

__global__ void
k_fir64_cccl_fpemu_unp(const double* __restrict__ in, double* __restrict__ out, int n) {
    using Unp = cuda::experimental::fp64emu_unpacked_mid;
    static_assert(sizeof(Unp) == sizeof(uint4));
    constexpr int BLOCK = 256;
    __shared__ uint4 smem[BLOCK + 64];
    __shared__ uint4 s_taps[64];

    int base = blockIdx.x * BLOCK;
    int tid = threadIdx.x;
    smem[tid] = cuda::std::bit_cast<uint4>(Unp(in[min(base + tid, n + 63)]));
    if (tid < 64) {
        smem[BLOCK + tid] = cuda::std::bit_cast<uint4>(Unp(in[min(base + BLOCK + tid, n + 63)]));
        s_taps[tid] = cuda::std::bit_cast<uint4>(Unp(c_fir_d[tid]));
    }
    __syncthreads();
    if (base + tid >= n) return;

    Unp acc(0.0);
    _Pragma("unroll 4")
    for (int k = 0; k < 64; ++k) {
        Unp v = cuda::std::bit_cast<Unp>(smem[tid + k]);
        Unp w = cuda::std::bit_cast<Unp>(s_taps[k]);
        acc = mad(v, w, acc);
    }
    out[base + tid] = static_cast<double>(acc);
}

}  // namespace fp64_emu::workloads
