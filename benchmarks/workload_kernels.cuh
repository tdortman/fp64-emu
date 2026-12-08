#pragma once

#include "fp64_emu/bfp64.cuh"
#include "fp64_emu/df64.cuh"
#include "fp64_emu/tc_fp64.cuh"
#include "fp64_emu/tf72.cuh"
#include "fp64_emu/ufp64.cuh"

#include <cuda/stream>

#include <cmath>
#include <cstdint>

namespace fp64_emu::workloads {

// ============================================================================
// Workload 1: Degree-15 Polynomial Evaluation (exp(x) on [-0.5, 0.5])
// ============================================================================

__constant__ double c_poly_d[16];
__constant__ int64_t c_poly_bfp[16];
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

// Q5.58 multiply at shared exponent e = 1 (unit 2^-57).
__device__ __forceinline__ int64_t bfp58_s1_mul_presplit(int64_t a, int32_t b1, int32_t b0) {
    int32_t a1, a0;
    bfp64_split(a, a1, a0);
    int64_t mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(b1));
    return (hi << 7) + (mid >> 25);
}

// Q5.58 squaring at shared exponent e = 1 via 2 IMAD.WIDE.S32.
__device__ __forceinline__ int64_t bfp58_s1_sqr(int64_t a) {
    int32_t a1, a0;
    bfp64_split(a, a1, a0);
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

// Paterson-Stockmeyer degree-15 polynomial evaluator using split accumulators.
// Splits x, x^2, x^3 once and evaluates the four degree-3 blocks via mac_limbs.
__device__ __forceinline__ int64_t bfp58_eval_poly15_ps(int64_t x) {
    int32_t x_1, x_0, x2_1, x2_0, x3_1, x3_0, x4_1, x4_0;
    bfp64_split(x, x_1, x_0);
    int64_t x2 = bfp58_s1_sqr(x);
    bfp64_split(x2, x2_1, x2_0);
    int64_t x3 = bfp58_s1_mul_presplit(x2, x_1, x_0);
    int64_t x4 = bfp58_s1_sqr(x2);
    bfp64_split(x3, x3_1, x3_0);
    bfp64_split(x4, x4_1, x4_0);

    auto eval_blk = [&](int base_k) -> int64_t {
        bfp64_split_acc acc;
        acc.clear();
        acc.mac_limbs(x_1, x_0, c_poly_b1[base_k + 1], c_poly_b0[base_k + 1]);
        acc.mac_limbs(x2_1, x2_0, c_poly_b1[base_k + 2], c_poly_b0[base_k + 2]);
        acc.mac_limbs(x3_1, x3_0, c_poly_b1[base_k + 3], c_poly_b0[base_k + 3]);
        return ((acc.hi << 7) + (acc.mid >> 25)) + c_poly_bfp[base_k];
    };

    int64_t b3 = eval_blk(12);
    int64_t b2 = eval_blk(8);
    int64_t b1 = eval_blk(4);
    int64_t b0 = eval_blk(0);

    int64_t p = bfp58_s1_mul_presplit(b3, x4_1, x4_0) + b2;
    p = bfp58_s1_mul_presplit(p, x4_1, x4_0) + b1;
    p = bfp58_s1_mul_presplit(p, x4_1, x4_0) + b0;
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

// Warp-specialised dual-pipe polynomial (224 threads = 7 warps, 384 items/block).
// Warps 0..4 run BFP64 Paterson-Stockmeyer (320 items); warps 5..6 run native FP64 (64 items).
__global__ void k_poly_bfp64_dualpipe(const double* in, double* out, int n) {
    constexpr int kBlockItems = 384;
    int warp_id = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    int block_base = blockIdx.x * kBlockItems;

    if (warp_id < 5) {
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
        int idx = block_base + 320 + (warp_id - 5) * 32 + lane;
        if (idx >= n) return;
        double x = in[idx];
        double sd = 0.0;
        for (int r = 0; r < kPolyRepeats; ++r) {
            double p = c_poly_d[15];
            _Pragma("unroll")
            for (int k = 14; k >= 0; --k) p = fma(p, x, c_poly_d[k]);
            sd += p;
            x = fma(p, kPolyStep, x);
        }
        out[idx] = sd;
    }
}

// 32-lane TC-FP64 Paterson-Stockmeyer (two 16-row MMA tiles per warp).
__global__ void k_poly_tc_fp64_32lane(const double* in, double* out, int n) {
    int warp_id = (blockIdx.x * blockDim.x + threadIdx.x) >> 5;
    int lane = threadIdx.x & 31;
    int warp_in_block = threadIdx.x >> 5;
    int base_item = warp_id * 32;
    if (base_item >= n) return;

    __shared__ uint64_t smem_bal[8][32][4];
    const uint32_t* smem_u32 = reinterpret_cast<const uint32_t*>(&smem_bal[warp_in_block][0][0]);

    int g = lane >> 2;
    int tid = lane & 3;
    int t_off = tid >> 1;
    int word_hi = tid & 1;

    tc_b_frag b0 = c_poly_tc_b[0][lane];
    tc_b_frag b1 = c_poly_tc_b[1][lane];
    tc_b_frag b2 = c_poly_tc_b[2][lane];
    tc_b_frag b3 = c_poly_tc_b[3][lane];

    int64_t x = double_to_bfp64<kTcFracBits>(in[min(base_item + lane, n - 1)], 0);
    int64_t acc_sum = 0LL;
    constexpr int64_t kOne = 1LL << kTcFracBits;
    const uint64_t kOneBal = tc_to_bal7(kOne);

    for (int r = 0; r < kPolyRepeats; ++r) {
        int64_t x2 = bfp54_s0_sqr(x);
        int64_t x3 = bfp54_s0_mul(x2, x);
        int64_t x4 = bfp54_s0_sqr(x2);
        smem_bal[warp_in_block][lane][0] = kOneBal;
        smem_bal[warp_in_block][lane][1] = tc_to_bal7(x);
        smem_bal[warp_in_block][lane][2] = tc_to_bal7(x2);
        smem_bal[warp_in_block][lane][3] = tc_to_bal7(x3);
        __syncwarp();

        _Pragma("unroll")
        for (int tile = 0; tile < 2; ++tile) {
            int row_off = tile * 16;
            int idx_r0 = (row_off + g) * 8;
            int idx_r1 = (row_off + g + 8) * 8;
            uint32_t a0 = smem_u32[idx_r0 + t_off * 2 + word_hi];
            uint32_t a1 = smem_u32[idx_r1 + t_off * 2 + word_hi];
            uint32_t a2 = smem_u32[idx_r0 + (2 + t_off) * 2 + word_hi];
            uint32_t a3 = smem_u32[idx_r1 + (2 + t_off) * 2 + word_hi];

            tc_fp64_acc p0, p1, p2, p3;
            p0.clear();
            p1.clear();
            p2.clear();
            p3.clear();
            p0.mma(a0, a1, a2, a3, b0);
            p1.mma(a0, a1, a2, a3, b1);
            p2.mma(a0, a1, a2, a3, b2);
            p3.mma(a0, a1, a2, a3, b3);

            int64_t p0_lo, p0_hi, p1_lo, p1_hi, p2_lo, p2_hi, p3_lo, p3_hi;
            p0.finalize_pair(p0_lo, p0_hi, lane);
            p1.finalize_pair(p1_lo, p1_hi, lane);
            p2.finalize_pair(p2_lo, p2_hi, lane);
            p3.finalize_pair(p3_lo, p3_hi, lane);

            if (tid == 0) {
                smem_bal[warp_in_block][row_off + g][0] = static_cast<uint64_t>(p0_lo);
                smem_bal[warp_in_block][row_off + g][1] = static_cast<uint64_t>(p1_lo);
                smem_bal[warp_in_block][row_off + g][2] = static_cast<uint64_t>(p2_lo);
                smem_bal[warp_in_block][row_off + g][3] = static_cast<uint64_t>(p3_lo);
                smem_bal[warp_in_block][row_off + g + 8][0] = static_cast<uint64_t>(p0_hi);
                smem_bal[warp_in_block][row_off + g + 8][1] = static_cast<uint64_t>(p1_hi);
                smem_bal[warp_in_block][row_off + g + 8][2] = static_cast<uint64_t>(p2_hi);
                smem_bal[warp_in_block][row_off + g + 8][3] = static_cast<uint64_t>(p3_hi);
            }
        }
        __syncwarp();

        int64_t v0 = static_cast<int64_t>(smem_bal[warp_in_block][lane][0]);
        int64_t v1 = static_cast<int64_t>(smem_bal[warp_in_block][lane][1]);
        int64_t v2 = static_cast<int64_t>(smem_bal[warp_in_block][lane][2]);
        int64_t v3 = static_cast<int64_t>(smem_bal[warp_in_block][lane][3]);
        int64_t res = bfp54_s0_mul(v3, x4) + v2;
        res = bfp54_s0_mul(res, x4) + v1;
        res = bfp54_s0_mul(res, x4) + v0;
        acc_sum += res;
        x += (res >> 20);
    }

    if (base_item + lane < n) {
        out[base_item + lane] = bfp64_to_double<kTcFracBits>(acc_sum, 0);
    }
}

// ============================================================================
// Workload 2: 2.5D Z-Streaming 27-Point 3D Stencil
// ============================================================================

__constant__ double c_st_d[28];
__constant__ int32_t c_st_b1[28];
__constant__ int32_t c_st_b0[28];
__constant__ tc_b_frag c_st_tc_b[7][32];

static constexpr int kZChunk = 16;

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

// 2.5D Z-streaming BFP64 stencil with pre-split shared planes and 2 cells/thread.
__global__ void k_stencil27_bfp64_zstream(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz,
    int32_t ex
) {
    constexpr int BX = 32, BY = 8;
    __shared__ int32_t tile_a1[3][BY + 2][BX + 2];
    __shared__ int32_t tile_a0[3][BY + 2][BX + 2];

    int tx = threadIdx.x, ty = threadIdx.y;
    int tid = ty * 16 + tx;
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (BY + 2) * (BX + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += 128) {
            int ly = idx / (BX + 2);
            int lx = idx - ly * (BX + 2);
            double v =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
            int64_t q = double_to_bfp64<58>(v, ex);
            int32_t a1, a0;
            bfp64_split(q, a1, a0);
            tile_a1[slot][ly][lx] = a1;
            tile_a0[slot][ly][lx] = a0;
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2;
    int gx0 = base_x + tx + 1, gx1 = gx0 + 16, gy = base_y + ty + 1;
    bool valid0 = (gx0 < nx - 1 && gy < ny - 1);
    bool valid1 = (gx1 < nx - 1 && gy < ny - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid0) {
            bfp64_split_acc acc0, acc1;
            acc0.clear();
            acc1.clear();
            int tap = 0;
            int slots[3] = {p0, p1, p2};
            _Pragma("unroll")
            for (int s : slots) {
                _Pragma("unroll")
                for (int dy = 0; dy < 3; ++dy) {
                    _Pragma("unroll")
                    for (int dx = 0; dx < 3; ++dx) {
                        int32_t b1 = c_st_b1[tap], b0 = c_st_b0[tap];
                        acc0.mac_limbs(
                            tile_a1[s][ty + dy][tx + dx], tile_a0[s][ty + dy][tx + dx], b1, b0
                        );
                        acc1.mac_limbs(
                            tile_a1[s][ty + dy][tx + 16 + dx],
                            tile_a0[s][ty + dy][tx + 16 + dx],
                            b1,
                            b0
                        );
                        ++tap;
                    }
                }
            }
            int row_base = gz * stride_z + gy * stride_y;
            out[row_base + gx0] = bfp64_to_double<58>(acc0.finalize<58>(), ex);
            if (valid1) out[row_base + gx1] = bfp64_to_double<58>(acc1.finalize<58>(), ex);
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

// Warp-specialised dual-pipe 3D stencil (160 threads = 5 warps, 32x10 tile).
// Warps 0..3 run BFP64 on rows 0..7 (256 cells); warp 4 runs native FP64 on rows 8..9 (64 cells).
__global__ void k_stencil27_dualpipe(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz,
    int32_t ex
) {
    constexpr int BX = 32, BY_BFP = 8, BY_NAT = 2, BY = BY_BFP + BY_NAT;
    __shared__ int32_t tile_a1[3][BY_BFP + 2][BX + 2];
    __shared__ int32_t tile_a0[3][BY_BFP + 2][BX + 2];
    __shared__ double tile_d[3][BY_NAT + 2][BX + 2];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);
    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (BY + 2) * (BX + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += 160) {
            int ly = idx / (BX + 2);
            int lx = idx - ly * (BX + 2);
            double v =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
            if (ly < BY_BFP + 2) {
                int64_t q = double_to_bfp64<58>(v, ex);
                int32_t a1, a0;
                bfp64_split(q, a1, a0);
                tile_a1[slot][ly][lx] = a1;
                tile_a0[slot][ly][lx] = a0;
            }
            if (ly >= BY_BFP) {
                tile_d[slot][ly - BY_BFP][lx] = v;
            }
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2;
    bool is_bfp = (warp_id < 4);
    int tx = is_bfp ? (tid & 15) : (lane & 15);
    int ty = is_bfp ? (tid >> 4) : (lane >> 4);
    int gx0 = base_x + tx + 1, gx1 = gx0 + 16;
    int gy = base_y + (is_bfp ? ty : (BY_BFP + ty)) + 1;
    bool valid0 = (gx0 < nx - 1 && gy < ny - 1);
    bool valid1 = (gx1 < nx - 1 && gy < ny - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid0) {
            int slots[3] = {p0, p1, p2};
            int row_base = gz * stride_z + gy * stride_y;
            if (is_bfp) {
                bfp64_split_acc acc0, acc1;
                acc0.clear();
                acc1.clear();
                int tap = 0;
                _Pragma("unroll")
                for (int s : slots) {
                    _Pragma("unroll")
                    for (int dy = 0; dy < 3; ++dy) {
                        _Pragma("unroll")
                        for (int dx = 0; dx < 3; ++dx) {
                            int32_t b1 = c_st_b1[tap], b0 = c_st_b0[tap];
                            acc0.mac_limbs(
                                tile_a1[s][ty + dy][tx + dx], tile_a0[s][ty + dy][tx + dx], b1, b0
                            );
                            acc1.mac_limbs(
                                tile_a1[s][ty + dy][tx + 16 + dx],
                                tile_a0[s][ty + dy][tx + 16 + dx],
                                b1,
                                b0
                            );
                            ++tap;
                        }
                    }
                }
                out[row_base + gx0] = bfp64_to_double<58>(acc0.finalize<58>(), ex);
                if (valid1) out[row_base + gx1] = bfp64_to_double<58>(acc1.finalize<58>(), ex);
            } else {
                double acc0 = 0.0, acc1 = 0.0;
                int tap = 0;
                _Pragma("unroll")
                for (int s : slots) {
                    _Pragma("unroll")
                    for (int dy = 0; dy < 3; ++dy) {
                        _Pragma("unroll")
                        for (int dx = 0; dx < 3; ++dx) {
                            double w = c_st_d[tap++];
                            acc0 = fma(tile_d[s][ty + dy][tx + dx], w, acc0);
                            acc1 = fma(tile_d[s][ty + dy][tx + 16 + dx], w, acc1);
                        }
                    }
                }
                out[row_base + gx0] = acc0;
                if (valid1) out[row_base + gx1] = acc1;
            }
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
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
        const uint32_t* row = reinterpret_cast<const uint32_t*>(&tile_bal[s][warp_id + dy][0]);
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

// Direct r^(-3/2) cubic Halley interaction in normalized fixed-point.
// Positions live in Q8.55, masses in Q5.58, r^2 in Q9.54; the 23-bit MUFU.RSQ
// seed is unpacked into a normalized Q2.29 mantissa + exponent e_y so r^(-3/2)
// refinement keeps full 57-bit precision across all pair separations.
__device__ __forceinline__ void nbody_bfp64_pair(
    int64_t xi,
    int64_t yi,
    int64_t zi,
    int64_t xj,
    int64_t yj,
    int64_t zj,
    int32_t m1,
    int32_t m0,
    int64_t eps2_q54,
    bfp64_split_acc& ax,
    bfp64_split_acc& ay,
    bfp64_split_acc& az
) {
    int64_t dx = xj - xi;
    int64_t dy = yj - yi;
    int64_t dz = zj - zi;

    int32_t dx1, dx0, dy1, dy0, dz1, dz0;
    bfp64_split(dx, dx1, dx0);
    bfp64_split(dy, dy1, dy0);
    bfp64_split(dz, dz1, dz0);

    int64_t r2_mid, r2_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(r2_mid) : "r"(dx1), "r"(dx0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_mid) : "r"(dy1), "r"(dy0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_mid) : "r"(dz1), "r"(dz0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(r2_hi) : "r"(dx1), "r"(dx1));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_hi) : "r"(dy1), "r"(dy1));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_hi) : "r"(dz1), "r"(dz1));
    int64_t r2_lo_hi = static_cast<int64_t>(__mulhi(dx0, dx0)) +
                       static_cast<int64_t>(__mulhi(dy0, dy0)) +
                       static_cast<int64_t>(__mulhi(dz0, dz0));
    int64_t r2_q54 = ((r2_hi << 8) + (((r2_mid << 1) + r2_lo_hi + (1LL << 23)) >> 24)) + eps2_q54;

    float r2_f = __ll2float_rn(r2_q54);
    float y0_f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0_f) : "f"(r2_f));
    uint32_t yb = __float_as_uint(y0_f);
    int32_t e_y = static_cast<int32_t>((yb >> 23) & 0xFFu) - 100;
    int32_t y0_q29 = static_cast<int32_t>(((yb & 0x7FFFFFu) | 0x800000u) << 6);

    int64_t y0_sq_q58;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(y0_sq_q58) : "r"(y0_q29), "r"(y0_q29));

    int32_t r2_sh = 6 + 2 * e_y;
    int64_t r2_norm = (r2_sh >= 0) ? (r2_q54 << r2_sh) : (r2_q54 >> (-r2_sh));

    int32_t r2_1, r2_0, y2_1, y2_0;
    bfp64_split(r2_norm, r2_1, r2_0);
    bfp64_split(y0_sq_q58, y2_1, y2_0);
    int64_t ay_mid, ay_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(ay_mid) : "r"(r2_1), "r"(y2_0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ay_mid) : "r"(r2_0), "r"(y2_1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(ay_hi) : "r"(r2_1), "r"(y2_1));
    int64_t ay2_q60 = (ay_hi << 6) + (ay_mid >> 26);
    int64_t e_q60 = (1LL << 60) - ay2_q60;

    int64_t y3_lo, y3_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(y3_lo) : "r"(y2_0), "r"(y0_q29));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(y3_hi) : "r"(y2_1), "r"(y0_q29));
    int64_t y3_q57 = (y3_hi << 2) + (y3_lo >> 30);

    int32_t e_top = static_cast<int32_t>(e_q60 >> 14);
    int64_t e2_raw;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(e2_raw) : "r"(e_top), "r"(e_top));
    int64_t e2_q60 = e2_raw >> 32;
    int64_t fac3_q60 = (1LL << 60) + e_q60 + (e_q60 >> 1) + (((e2_q60 << 4) - e2_q60) >> 3);

    int32_t y3_1, y3_0;
    bfp64_split(y3_q57, y3_1, y3_0);
    int64_t ym_mid, ym_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(ym_mid) : "r"(y3_1), "r"(m0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ym_mid) : "r"(y3_0), "r"(m1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(ym_hi) : "r"(y3_1), "r"(m1));
    int64_t y3m_q57 = (ym_hi << 6) + (ym_mid >> 26);

    int32_t ym1, ym0, f1, f0;
    bfp64_split(y3m_q57, ym1, ym0);
    bfp64_split(fac3_q60, f1, f0);
    int64_t s_mid, s_hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(s_mid) : "r"(ym1), "r"(f0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(s_mid) : "r"(ym0), "r"(f1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(s_hi) : "r"(ym1), "r"(f1));
    int64_t s_norm_q57 = (s_hi << 4) + (s_mid >> 28);

    int32_t s_sh = 3 * e_y - 6;
    int64_t s_q51 =
        (s_sh >= 0) ? (s_norm_q57 << s_sh) : ((s_norm_q57 + (1LL << (-s_sh - 1))) >> (-s_sh));

    int32_t s1, s0;
    bfp64_split(s_q51, s1, s0);
    ax.mac_limbs(dx1, dx0, s1, s0);
    ax.mid += static_cast<int64_t>(__mulhi(dx0, s0));
    ay.mac_limbs(dy1, dy0, s1, s0);
    ay.mid += static_cast<int64_t>(__mulhi(dy0, s0));
    az.mac_limbs(dz1, dz0, s1, s0);
    az.mid += static_cast<int64_t>(__mulhi(dz0, s0));
}

__global__ void
k_nbody_bfp64_cubic(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = 128;
    __shared__ int64_t sx[TILE], sy[TILE], sz[TILE];
    __shared__ int32_t sm1[TILE], sm0[TILE];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int64_t xi = (i < n) ? double_to_bfp64<55>(bodies[i].x, 0) : 0LL;
    int64_t yi = (i < n) ? double_to_bfp64<55>(bodies[i].y, 0) : 0LL;
    int64_t zi = (i < n) ? double_to_bfp64<55>(bodies[i].z, 0) : 0LL;
    const int64_t eps2_q54 = double_to_bfp64<54>(1e-2, 0);

    int64_t fx = 0LL, fy = 0LL, fz = 0LL;

    for (int base = 0; base < n; base += TILE) {
        for (int idx = threadIdx.x; idx < TILE; idx += blockDim.x) {
            if (base + idx < n) {
                BodyD bj = bodies[base + idx];
                sx[idx] = double_to_bfp64<55>(bj.x, 0);
                sy[idx] = double_to_bfp64<55>(bj.y, 0);
                sz[idx] = double_to_bfp64<55>(bj.z, 0);
                int64_t mq = double_to_bfp64<58>(bj.m, 0);
                bfp64_split(mq, sm1[idx], sm0[idx]);
            }
        }
        __syncthreads();

        if (i < n) {
            int count = min(TILE, n - base);
            bfp64_split_acc ax, ay, az;
            ax.clear();
            ay.clear();
            az.clear();
            _Pragma("unroll 1")
            for (int k = 0; k < count; ++k) {
                nbody_bfp64_pair(
                    xi, yi, zi, sx[k], sy[k], sz[k], sm1[k], sm0[k], eps2_q54, ax, ay, az
                );
            }
            fx += (ax.hi << 6) + ((ax.mid + (1LL << 25)) >> 26);
            fy += (ay.hi << 6) + ((ay.mid + (1LL << 25)) >> 26);
            fz += (az.hi << 6) + ((az.mid + (1LL << 25)) >> 26);
        }
        __syncthreads();
    }

    if (i < n) {
        acc_out[i * 3 + 0] = bfp64_to_double<48>(fx, 0);
        acc_out[i * 3 + 1] = bfp64_to_double<48>(fy, 0);
        acc_out[i * 3 + 2] = bfp64_to_double<48>(fz, 0);
    }
}

// 2D Split-K warp-specialised dual-pipe N-Body (160 threads = 4 BFP64 warps + 1 Native warp).
static constexpr int kNBodySplitK = 4;
__global__ void
k_nbody_dualpipe(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = 128;
    __shared__ BodyD sb_d[TILE];
    __shared__ int64_t sx[TILE], sy[TILE], sz[TILE];
    __shared__ int32_t sm1[TILE], sm0[TILE];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int warp_id = threadIdx.x >> 5;
    bool is_bfp = (warp_id < 4);

    int chunk = (n + kNBodySplitK - 1) / kNBodySplitK;
    int k_start = blockIdx.y * chunk;
    int k_end = min(k_start + chunk, n);

    if (is_bfp) {
        int64_t xi = (i < n) ? double_to_bfp64<55>(bodies[i].x, 0) : 0LL;
        int64_t yi = (i < n) ? double_to_bfp64<55>(bodies[i].y, 0) : 0LL;
        int64_t zi = (i < n) ? double_to_bfp64<55>(bodies[i].z, 0) : 0LL;
        const int64_t eps2_q54 = double_to_bfp64<54>(1e-2, 0);
        int64_t fx = 0LL, fy = 0LL, fz = 0LL;

        for (int base = k_start; base < k_end; base += TILE) {
            if (threadIdx.x < TILE && base + threadIdx.x < k_end) {
                BodyD bj = bodies[base + threadIdx.x];
                sb_d[threadIdx.x] = bj;
                sx[threadIdx.x] = double_to_bfp64<55>(bj.x, 0);
                sy[threadIdx.x] = double_to_bfp64<55>(bj.y, 0);
                sz[threadIdx.x] = double_to_bfp64<55>(bj.z, 0);
                int64_t mq = double_to_bfp64<58>(bj.m, 0);
                bfp64_split(mq, sm1[threadIdx.x], sm0[threadIdx.x]);
            }
            __syncthreads();
            if (i < n) {
                int count = min(TILE, k_end - base);
                bfp64_split_acc ax, ay, az;
                ax.clear();
                ay.clear();
                az.clear();
                _Pragma("unroll 1")
                for (int k = 0; k < count; ++k) {
                    nbody_bfp64_pair(
                        xi, yi, zi, sx[k], sy[k], sz[k], sm1[k], sm0[k], eps2_q54, ax, ay, az
                    );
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
    } else {
        BodyD bi = (i < n) ? bodies[i] : BodyD{0, 0, 0, 0};
        double ax = 0.0, ay = 0.0, az = 0.0;
        constexpr double eps2 = 1e-2;
        for (int base = k_start; base < k_end; base += TILE) {
            if (threadIdx.x < TILE && base + threadIdx.x < k_end) {
                BodyD bj = bodies[base + threadIdx.x];
                sb_d[threadIdx.x] = bj;
                sx[threadIdx.x] = double_to_bfp64<55>(bj.x, 0);
                sy[threadIdx.x] = double_to_bfp64<55>(bj.y, 0);
                sz[threadIdx.x] = double_to_bfp64<55>(bj.z, 0);
                int64_t mq = double_to_bfp64<58>(bj.m, 0);
                bfp64_split(mq, sm1[threadIdx.x], sm0[threadIdx.x]);
            }
            __syncthreads();
            if (i < n) {
                int count = min(TILE, k_end - base);
                _Pragma("unroll 4")
                for (int k = 0; k < count; ++k) {
                    double dx = sb_d[k].x - bi.x;
                    double dy = sb_d[k].y - bi.y;
                    double dz = sb_d[k].z - bi.z;
                    double r2 = fma(dx, dx, fma(dy, dy, fma(dz, dz, eps2)));
                    double inv_r = rsqrt(r2);
                    double s = inv_r * inv_r * inv_r * sb_d[k].m;
                    ax = fma(dx, s, ax);
                    ay = fma(dy, s, ay);
                    az = fma(dz, s, az);
                }
            }
            __syncthreads();
        }
        if (i < n) {
            atomicAdd(&acc_out[i * 3 + 0], ax);
            atomicAdd(&acc_out[i * 3 + 1], ay);
            atomicAdd(&acc_out[i * 3 + 2], az);
        }
    }
}

// ============================================================================
// Workload 4: 64-Tap 1D Convolution / FIR Filter
// ============================================================================

__constant__ double c_fir_d[64];
__constant__ int32_t c_fir_b1[64];
__constant__ int32_t c_fir_b0[64];
__constant__ tc_b_frag c_fir_tc_b[16][32];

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

    const int4* v1 = reinterpret_cast<const int4*>(smem_a1);
    const int4* v0 = reinterpret_cast<const int4*>(smem_a0);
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
    const uint32_t (&smem_b0)[16][32],
    const uint32_t (&smem_b1)[16][32],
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
            tc_b_frag bf = {smem_b0[blk][lane], smem_b1[blk][lane]};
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

// TC-FP64 64-tap FIR (2048 outputs/block = 8 warps x 4 sliding-window passes).
__global__ void
k_fir64_tc_fp64(const double* __restrict__ in, double* __restrict__ out, int n, int32_t ex) {
    constexpr int PASSES = 4;
    constexpr int OUT_PER_WARP = 64 * PASSES;
    constexpr int WARPS = 8;
    constexpr int BLOCK_OUT = WARPS * OUT_PER_WARP;
    __shared__ uint64_t smem_bal[BLOCK_OUT + 64];
    __shared__ uint32_t smem_b0[16][32];
    __shared__ uint32_t smem_b1[16][32];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;
    int base = blockIdx.x * BLOCK_OUT;

    _Pragma("unroll")
    for (int blk = warp_id; blk < 16; blk += 8) {
        tc_b_frag bf = c_fir_tc_b[blk][lane];
        smem_b0[blk][lane] = bf.b0;
        smem_b1[blk][lane] = bf.b1;
    }

    for (int idx = tid; idx < BLOCK_OUT + 64; idx += 256) {
        smem_bal[idx] = tc_to_bal7(double_to_bfp64<kTcFracBits>(in[min(base + idx, n + 63)], ex));
    }
    __syncthreads();

    int g = lane >> 2;
    int ltid = lane & 3;
    const uint32_t* smem_u32 = reinterpret_cast<const uint32_t*>(smem_bal);

    _Pragma("unroll 1")
    for (int pass = 0; pass < PASSES; ++pass) {
        int warp_out_base = warp_id * OUT_PER_WARP + pass * 64;
        if (base + warp_out_base >= n) break;

        tc_fp64_acc acc0, acc1, acc2, acc3;
        acc0.clear();
        acc1.clear();
        acc2.clear();
        acc3.clear();
        fir64_tc_warp_sliding(
            smem_u32, smem_b0, smem_b1, warp_out_base, lane, acc0, acc1, acc2, acc3
        );

        int64_t r0a, r0b, r1a, r1b, r2a, r2b, r3a, r3b;
        acc0.finalize_pair(r0a, r0b, lane);
        acc1.finalize_pair(r1a, r1b, lane);
        acc2.finalize_pair(r2a, r2b, lane);
        acc3.finalize_pair(r3a, r3b, lane);

        int64_t my_lo = (ltid == 0) ? r0a : ((ltid == 1) ? r1a : ((ltid == 2) ? r2a : r3a));
        int64_t my_hi = (ltid == 0) ? r0b : ((ltid == 1) ? r1b : ((ltid == 2) ? r2b : r3b));
        int o0 = base + warp_out_base + ltid * 16 + g;
        int o1 = o0 + 8;
        if (o0 < n) out[o0] = bfp64_to_double<kTcFracBits>(my_lo, ex);
        if (o1 < n) out[o1] = bfp64_to_double<kTcFracBits>(my_hi, ex);
    }
}

// Symmetric sub-partition dual-pipe FIR (4 TC-FP64 warps + 4 BFP64 warps = 1024 outputs/block).
__global__ void
k_fir64_dualpipe(const double* __restrict__ in, double* __restrict__ out, int n, int32_t ex) {
    constexpr int BLOCK_OUT = 1024;
    __shared__ uint64_t smem_bal[512 + 64];
    __shared__ uint32_t smem_b0[16][32];
    __shared__ uint32_t smem_b1[16][32];
    __shared__ alignas(16) int32_t smem_a1[512 + 68];
    __shared__ alignas(16) int32_t smem_a0[512 + 68];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;
    int base = blockIdx.x * BLOCK_OUT;

    _Pragma("unroll")
    for (int blk = warp_id; blk < 16; blk += 8) {
        tc_b_frag bf = c_fir_tc_b[blk][lane];
        smem_b0[blk][lane] = bf.b0;
        smem_b1[blk][lane] = bf.b1;
    }

    for (int idx = tid; idx < BLOCK_OUT + 64; idx += 256) {
        double v = in[min(base + idx, n + 63)];
        int64_t q58 = double_to_bfp64<58>(v, ex);
        if (idx < 512 + 64) {
            smem_bal[idx] = tc_to_bal7(q58 >> 4);
        }
        if (idx >= 512) {
            int32_t a1, a0;
            bfp64_split(q58, a1, a0);
            smem_a1[idx - 512] = a1;
            smem_a0[idx - 512] = a0;
        }
    }
    __syncthreads();

    if (warp_id < 4) {
        int g = lane >> 2, ltid = lane & 3;
        const uint32_t* smem_u32 = reinterpret_cast<const uint32_t*>(smem_bal);
        _Pragma("unroll")
        for (int pass = 0; pass < 2; ++pass) {
            int warp_out_base = warp_id * 128 + pass * 64;
            if (base + warp_out_base >= n) continue;
            tc_fp64_acc acc0, acc1, acc2, acc3;
            acc0.clear();
            acc1.clear();
            acc2.clear();
            acc3.clear();
            fir64_tc_warp_sliding(
                smem_u32, smem_b0, smem_b1, warp_out_base, lane, acc0, acc1, acc2, acc3
            );

            int64_t r0a, r0b, r1a, r1b, r2a, r2b, r3a, r3b;
            acc0.finalize_pair(r0a, r0b, lane);
            acc1.finalize_pair(r1a, r1b, lane);
            acc2.finalize_pair(r2a, r2b, lane);
            acc3.finalize_pair(r3a, r3b, lane);

            int64_t my_lo = (ltid == 0) ? r0a : ((ltid == 1) ? r1a : ((ltid == 2) ? r2a : r3a));
            int64_t my_hi = (ltid == 0) ? r0b : ((ltid == 1) ? r1b : ((ltid == 2) ? r2b : r3b));
            int o0 = base + warp_out_base + ltid * 16 + g;
            if (o0 < n) out[o0] = bfp64_to_double<kTcFracBits>(my_lo, ex);
            if (o0 + 8 < n) out[o0 + 8] = bfp64_to_double<kTcFracBits>(my_hi, ex);
        }
    } else {
        int bfp_tid = (warp_id - 4) * 32 + lane;
        int out_base = base + 512 + bfp_tid * 4;
        if (out_base >= n) return;
        const int4* v1 = reinterpret_cast<const int4*>(smem_a1);
        const int4* v0 = reinterpret_cast<const int4*>(smem_a0);
        int4 c1 = v1[bfp_tid], c0 = v0[bfp_tid];
        bfp64_split_acc acc0, acc1, acc2, acc3;
        acc0.clear();
        acc1.clear();
        acc2.clear();
        acc3.clear();
        _Pragma("unroll 4")
        for (int blk = 0; blk < 16; ++blk) {
            int4 n1 = v1[bfp_tid + blk + 1], n0 = v0[bfp_tid + blk + 1];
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
}

// ============================================================================
// Constant-Memory Initialisers
// ============================================================================

inline void init_poly_constants(cuda::stream_ref stream) {
    double h_d[16];
    int64_t h_bfp[16];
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
        c_poly_bfp, h_bfp, sizeof(h_bfp), 0, cudaMemcpyHostToDevice, stream.get()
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
                int64_t q58 =
                    static_cast<int64_t>(std::llround(w * static_cast<double>(1LL << 58)));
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
        int64_t q58 = static_cast<int64_t>(std::llround(w * static_cast<double>(1LL << 58)));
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
}

}  // namespace fp64_emu::workloads
