#ifndef FP64_EMU_DETAIL_UFP64_STORAGE_CUH
#define FP64_EMU_DETAIL_UFP64_STORAGE_CUH

#include <cstddef>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

// Bank-conflict-free SoA array suitable for shared memory. Specializes basic_ufp64<Mode> into
// three contiguous 32-bit arrays (12 bytes/element instead of 16, skipping struct padding).

namespace fp64_emu {

template <typename T, std::size_t N>
struct soa_array {
    T v[N];

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T load(std::size_t i) const noexcept {
        return v[i];
    }

    FP64_EMU_HOST_DEVICE void store(std::size_t i, T x) noexcept {
        v[i] = x;
    }
};

template <ufp64_like U, std::size_t N>
struct soa_array<U, N> {
    uint32_t lo[N];
    uint32_t hi[N];
    float exp[N];

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U load(std::size_t i) const noexcept {
        return U::from_raw(detail::ptx::pack_i64_lo_hi(lo[i], hi[i]), exp[i]);
    }

    FP64_EMU_HOST_DEVICE void store(std::size_t i, U x) noexcept {
        lo[i] = detail::ptx::low_u32(x.m);
        hi[i] = detail::ptx::high_u32(x.m);
        exp[i] = x.exp;
    }
};

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_STORAGE_CUH
