#ifndef FP64_EMU_DETAIL_UFP64_WARP_CUH
#define FP64_EMU_DETAIL_UFP64_WARP_CUH

#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

// Warp shuffle helpers for basic_ufp64<Mode>. Shuffles only the three live 32-bit registers
// (m lo, m hi, exp), skipping the 4 padding bytes and emitting zero FP64 instructions.

namespace fp64_emu {

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U
shfl_sync(uint32_t mask, U val, int src_lane, int width = 32) noexcept {
    uint32_t lo = __shfl_sync(mask, detail::ptx::low_u32(val.m), src_lane, width);
    uint32_t hi = __shfl_sync(mask, detail::ptx::high_u32(val.m), src_lane, width);
    float e = __shfl_sync(mask, val.exp, src_lane, width);
    return U::from_raw(detail::ptx::pack_i64_lo_hi(lo, hi), e);
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U
shfl_down_sync(uint32_t mask, U val, unsigned int delta, int width = 32) noexcept {
    uint32_t lo = __shfl_down_sync(mask, detail::ptx::low_u32(val.m), delta, width);
    uint32_t hi = __shfl_down_sync(mask, detail::ptx::high_u32(val.m), delta, width);
    float e = __shfl_down_sync(mask, val.exp, delta, width);
    return U::from_raw(detail::ptx::pack_i64_lo_hi(lo, hi), e);
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U
shfl_up_sync(uint32_t mask, U val, unsigned int delta, int width = 32) noexcept {
    uint32_t lo = __shfl_up_sync(mask, detail::ptx::low_u32(val.m), delta, width);
    uint32_t hi = __shfl_up_sync(mask, detail::ptx::high_u32(val.m), delta, width);
    float e = __shfl_up_sync(mask, val.exp, delta, width);
    return U::from_raw(detail::ptx::pack_i64_lo_hi(lo, hi), e);
}

template <ufp64_like U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U
shfl_xor_sync(uint32_t mask, U val, int lane_mask, int width = 32) noexcept {
    uint32_t lo = __shfl_xor_sync(mask, detail::ptx::low_u32(val.m), lane_mask, width);
    uint32_t hi = __shfl_xor_sync(mask, detail::ptx::high_u32(val.m), lane_mask, width);
    float e = __shfl_xor_sync(mask, val.exp, lane_mask, width);
    return U::from_raw(detail::ptx::pack_i64_lo_hi(lo, hi), e);
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_WARP_CUH
