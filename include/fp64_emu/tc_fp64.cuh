#pragma once
#include "bfp64.cuh"

// TC-FP64: Tensor Core `mma.sync.aligned.m16n8k32.s8` Toeplitz-limb engine
// for non-matrix shared-coefficient FP64 workloads on sm_120.
//
// Each 56-bit signed Q1.54 fixed-point value x (|x| < 2^55) decomposes into
// 7 signed int8 limbs s_0..s_6 (with byte 7 == 0) in two instructions via
// balanced radix-256 biasing. The 8 output limb diagonals d in {5..12} of a
// scalar dot product map onto the N=8 columns of B, so one m16n8k32.s8 MMA
// computes 16 independent 4-term FP64 dot products (64 FP64 FMAs) per warp.

namespace fp64_emu {

static constexpr int kTcFracBits = 54;

// Exact 2-instruction balanced radix-256 decomposition for any signed int64_t
// in [-0x0080808080808080, +0x007F7F7F7F7F7F7F]. Bytes 0..6 hold signed int8
// limbs s_p in [-128, 127] satisfying sum_{p=0}^6 s_p * 2^(8p) == x; byte 7 is 0.
__device__ __host__ __forceinline__ uint64_t tc_to_bal7(int64_t x) {
    constexpr uint64_t kMask = 0x0080808080808080ULL;
    return (static_cast<uint64_t>(x) + kMask) ^ kMask;
}

// Pack 4 Toeplitz-shifted int8 limbs of weight `w` for output diagonal `d` (5..12)
// and input limb base `p_base` (0 or 4), placing limb q = d - p at byte j.
__device__ __host__ __forceinline__ uint32_t tc_pack_b_word(int64_t w, int d, int p_base) {
    uint64_t bal = tc_to_bal7(w);
    uint32_t word = 0u;
#ifdef __CUDA_ARCH__
    _Pragma("unroll")
#endif
    for (int j = 0; j < 4; ++j) {
        int p = p_base + j;
        int q = d - p;
        uint32_t byte_val = 0u;
        if (q >= 0 && q <= 6 && p <= 6) {
            byte_val = static_cast<uint32_t>((bal >> (8 * q)) & 0xFFULL);
        }
        word |= (byte_val << (8 * j));
    }
    return word;
}

struct tc_b_frag {
    uint32_t b0;
    uint32_t b1;
};

// Build the per-lane B-fragment {b0, b1} for a 4-term shared weight block {w0..w3}.
// Column (lane >> 2) maps to diagonal d = 5 + col; (lane & 3) selects term and half-word.
__device__ __host__ __forceinline__ tc_b_frag
tc_make_b_frag(int64_t w0, int64_t w1, int64_t w2, int64_t w3, int lane) {
    int d = 5 + (lane >> 2);
    int tid = lane & 3;
    int p_base = (tid & 1) * 4;
    int64_t wt_lo = (tid < 2) ? w0 : w1;
    int64_t wt_hi = (tid < 2) ? w2 : w3;
    return {
        tc_pack_b_word(wt_lo, d, p_base),
        tc_pack_b_word(wt_hi, d, p_base),
    };
}

// Warp-level accumulator for 16 independent scalar rows.
// Each 4-lane quad (g = lane >> 2, tid = lane & 3) holds rows g and g + 8
// across diagonals d in {5..12} (2 diagonals per lane).
struct tc_fp64_acc {
    int32_t d0, d1, d2, d3;

    __device__ __forceinline__ void clear() {
        d0 = 0;
        d1 = 0;
        d2 = 0;
        d3 = 0;
    }

    __device__ __forceinline__ void
    mma(uint32_t a0, uint32_t a1, uint32_t a2, uint32_t a3, tc_b_frag b) {
        asm volatile(
            "mma.sync.aligned.m16n8k32.row.col.s32.s8.s8.s32 "
            "{%0,%1,%2,%3}, {%4,%5,%6,%7}, {%8,%9}, {%0,%1,%2,%3};\n"
            : "+r"(d0), "+r"(d1), "+r"(d2), "+r"(d3)
            : "r"(a0), "r"(a1), "r"(a2), "r"(a3), "r"(b.b0), "r"(b.b1)
        );
    }

    // Reconstruct diagonals d in {5..12} across each 4-lane quad into Q1.54 int64_t.
    // Scales each diagonal pair to a common 2^-6 unit, all-reduces with two XOR
    // shuffles so all 4 lanes receive both rows, then rounds and shifts right by 6.
    __device__ __forceinline__ void
    finalize_pair(int64_t& out_row_lo, int64_t& out_row_hi, int lane) const {
        int tid = lane & 3;
        int64_t pair_lo = static_cast<int64_t>(d0) + (static_cast<int64_t>(d1) << 8);
        int64_t pair_hi = static_cast<int64_t>(d2) + (static_cast<int64_t>(d3) << 8);

        int64_t contrib_lo = (tid == 0) ? (pair_lo >> 8) : (pair_lo << (16 * tid - 8));
        int64_t contrib_hi = (tid == 0) ? (pair_hi >> 8) : (pair_hi << (16 * tid - 8));

        contrib_lo += __shfl_xor_sync(0xFFFFFFFFu, contrib_lo, 1);
        contrib_lo += __shfl_xor_sync(0xFFFFFFFFu, contrib_lo, 2);

        contrib_hi += __shfl_xor_sync(0xFFFFFFFFu, contrib_hi, 1);
        contrib_hi += __shfl_xor_sync(0xFFFFFFFFu, contrib_hi, 2);

        out_row_lo = (contrib_lo + 32LL) >> 6;
        out_row_hi = (contrib_hi + 32LL) >> 6;
    }
};

}  // namespace fp64_emu
