#ifndef FP64_EMU_TC_FP64_CUH
#define FP64_EMU_TC_FP64_CUH

#include <fp64_emu/detail/config.cuh>
#include "bfp64.cuh"

// TC-FP64: Tensor Core `mma.sync.aligned.m16n8k32.s8` Toeplitz-limb engine
// for non-matrix shared-coefficient FP64 workloads on sm_120.
//
// Each 56-bit signed Q1.54 fixed-point value x (|x| < 2^55) decomposes into
// 7 signed int8 limbs s_0..s_6 (with byte 7 == 0) in two instructions via
// balanced radix-256 biasing. The 8 output limb diagonals d in {5..12} of a
// scalar dot product map onto the N=8 columns of B, so one m16n8k32.s8 MMA
// computes 16 independent 4-term FP64 dot products (64 FP64 FMAs) per warp.

namespace fp64_emu::tc {

inline constexpr int kFracBits = 54;

// Exact 2-instruction balanced radix-256 decomposition for any signed int64_t
// in [-0x0080808080808080, +0x007F7F7F7F7F7F7F]. Bytes 0..6 hold signed int8
// limbs s_p in [-128, 127] satisfying sum_{p=0}^6 s_p * 2^(8p) == x; byte 7 is 0.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint64_t to_bal7(int64_t x) noexcept {
    constexpr uint64_t kMask = 0x0080808080808080ULL;
    return (static_cast<uint64_t>(x) + kMask) ^ kMask;
}

namespace detail {

// Pack 4 Toeplitz-shifted int8 limbs of weight `w` for output diagonal `d` (5..12)
// and input limb base `p_base` (0 or 4), placing limb q = d - p at byte j.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint32_t
pack_b_word(int64_t w, int d, int p_base) noexcept {
    uint64_t bal = to_bal7(w);
    uint32_t word = 0u;
    FP64_EMU_UNROLL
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

}  // namespace detail

struct b_frag {
    uint32_t b0;
    uint32_t b1;
};

// Build the per-lane B-fragment {b0, b1} for a 4-term shared weight block {w0..w3}.
// Column (lane >> 2) maps to diagonal d = 5 + col; (lane & 3) selects term and half-word.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE b_frag
make_b_frag(int64_t w0, int64_t w1, int64_t w2, int64_t w3, int lane) noexcept {
    int d = 5 + (lane >> 2);
    int tid = lane & 3;
    int p_base = (tid & 1) * 4;
    int64_t wt_lo = (tid < 2) ? w0 : w1;
    int64_t wt_hi = (tid < 2) ? w2 : w3;
    return {
        detail::pack_b_word(wt_lo, d, p_base),
        detail::pack_b_word(wt_hi, d, p_base),
    };
}

struct row_pair {
    int64_t lo;
    int64_t hi;
};

// Warp-level accumulator for 16 independent scalar rows.
// Each 4-lane quad (g = lane >> 2, tid = lane & 3) holds rows g and g + 8
// across diagonals d in {5..12} (2 diagonals per lane).
struct acc {
    int32_t d0 = 0;
    int32_t d1 = 0;
    int32_t d2 = 0;
    int32_t d3 = 0;

    FP64_EMU_DEVICE void clear() noexcept {
        d0 = 0;
        d1 = 0;
        d2 = 0;
        d3 = 0;
    }

    FP64_EMU_DEVICE void
    mma(uint32_t a0, uint32_t a1, uint32_t a2, uint32_t a3, b_frag b) noexcept {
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
    FP64_EMU_NODISCARD FP64_EMU_DEVICE row_pair finalize_pair(int lane) const noexcept {
        int tid = lane & 3;
        int64_t pair_lo = static_cast<int64_t>(d0) + (static_cast<int64_t>(d1) << 8);
        int64_t pair_hi = static_cast<int64_t>(d2) + (static_cast<int64_t>(d3) << 8);

        int64_t contrib_lo = (tid == 0) ? (pair_lo >> 8) : (pair_lo << (16 * tid - 8));
        int64_t contrib_hi = (tid == 0) ? (pair_hi >> 8) : (pair_hi << (16 * tid - 8));

        contrib_lo += __shfl_xor_sync(0xFFFFFFFFu, contrib_lo, 1);
        contrib_lo += __shfl_xor_sync(0xFFFFFFFFu, contrib_lo, 2);

        contrib_hi += __shfl_xor_sync(0xFFFFFFFFu, contrib_hi, 1);
        contrib_hi += __shfl_xor_sync(0xFFFFFFFFu, contrib_hi, 2);

        return {(contrib_lo + 32LL) >> 6, (contrib_hi + 32LL) >> 6};
    }
};

// Reduce-scatter 4 independent acc tiles across each 4-lane quad so lane
// (lane & 3) == t receives the exact Q1.54 sum for tile t (both row g and row g + 8).
// Uses 6 64-bit shuffles instead of 16 (2.67x less shuffle and ALU traffic than 4x finalize_pair).
FP64_EMU_NODISCARD FP64_EMU_DEVICE row_pair finalize_quad4(
    const acc& acc0,
    const acc& acc1,
    const acc& acc2,
    const acc& acc3,
    int lane
) noexcept {
    int tid = lane & 3;
    auto scale = [tid](int32_t d_lo, int32_t d_hi) -> int64_t {
        int64_t pair = static_cast<int64_t>(d_lo) + (static_cast<int64_t>(d_hi) << 8);
        return (tid == 0) ? (pair >> 8) : (pair << (16 * tid - 8));
    };

    int64_t c0_lo = scale(acc0.d0, acc0.d1), c0_hi = scale(acc0.d2, acc0.d3);
    int64_t c1_lo = scale(acc1.d0, acc1.d1), c1_hi = scale(acc1.d2, acc1.d3);
    int64_t c2_lo = scale(acc2.d0, acc2.d1), c2_hi = scale(acc2.d2, acc2.d3);
    int64_t c3_lo = scale(acc3.d0, acc3.d1), c3_hi = scale(acc3.d2, acc3.d3);

    bool odd = (tid & 1) != 0;
    int64_t a_lo = odd ? c1_lo : c0_lo;
    int64_t b_lo = odd ? c3_lo : c2_lo;
    a_lo += __shfl_xor_sync(0xFFFFFFFFu, odd ? c0_lo : c1_lo, 1);
    b_lo += __shfl_xor_sync(0xFFFFFFFFu, odd ? c2_lo : c3_lo, 1);

    int64_t a_hi = odd ? c1_hi : c0_hi;
    int64_t b_hi = odd ? c3_hi : c2_hi;
    a_hi += __shfl_xor_sync(0xFFFFFFFFu, odd ? c0_hi : c1_hi, 1);
    b_hi += __shfl_xor_sync(0xFFFFFFFFu, odd ? c2_hi : c3_hi, 1);

    bool hi_half = (tid & 2) != 0;
    int64_t sum_lo =
        (hi_half ? b_lo : a_lo) + __shfl_xor_sync(0xFFFFFFFFu, hi_half ? a_lo : b_lo, 2);
    int64_t sum_hi =
        (hi_half ? b_hi : a_hi) + __shfl_xor_sync(0xFFFFFFFFu, hi_half ? a_hi : b_hi, 2);

    return {(sum_lo + 32LL) >> 6, (sum_hi + 32LL) >> 6};
}

}  // namespace fp64_emu::tc

#endif  // FP64_EMU_TC_FP64_CUH
