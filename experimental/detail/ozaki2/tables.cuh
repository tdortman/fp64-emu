#ifndef FP64_EMU_DETAIL_OZAKI2_TABLES_CUH
#define FP64_EMU_DETAIL_OZAKI2_TABLES_CUH

#include <fp64_emu/detail/config.cuh>

#include <cstdint>
#include <utility>

namespace fp64_emu::ozaki2 {

inline constexpr int kNumModuli = 15;
inline constexpr int kFracBits = 54;

namespace detail {

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint32_t radix256_pow_lo(int p) noexcept {
    constexpr uint32_t kTab[kNumModuli] = {
        0x00000001u,
        0x01010101u,
        0x1b090301u,
        0x7d190501u,
        0xf4510901u,
        0x01f00f01u,
        0x96321101u,
        0x333f1701u,
        0xf52a1b01u,
        0x64bd1d01u,
        0x22e62101u,
        0x4e022701u,
        0xe5ab2d01u,
        0xb4413901u,
        0xa4bf3b01u,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint32_t radix256_pow_hi(int p) noexcept {
    constexpr uint32_t kTab[kNumModuli] = {
        0x00000000u,
        0x00010101u,
        0x00e2f651u,
        0x003f717bu,
        0x00991094u,
        0x0001f00fu,
        0x0003d66eu,
        0x0026cf08u,
        0x0094fcbcu,
        0x000c6ecdu,
        0x00290807u,
        0x0008c304u,
        0x0060e633u,
        0x0005232eu,
        0x00f94658u,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint32_t radix256_pow_lo_premul(int p) noexcept {
    constexpr uint32_t kTab[kNumModuli] = {
        0x000000e1u,
        0x8a8a8a8au,
        0x61cc43c2u,
        0x23079dbau,
        0x2a575c78u,
        0x01f00f01u,
        0xea45f69du,
        0x8eaae850u,
        0xe4eeb341u,
        0xc85c0b3fu,
        0x6cef0d5fu,
        0xcbc75250u,
        0xe2b93230u,
        0x17dabdb9u,
        0x9efb325bu,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr uint32_t radix256_pow_hi_premul(int p) noexcept {
    constexpr uint32_t kTab[kNumModuli] = {
        0x00000000u,
        0x008a8a8au,
        0x00597226u,
        0x006c7ab4u,
        0x00f6c88cu,
        0x0001f00fu,
        0x00c65f68u,
        0x000b29c5u,
        0x004fe1bbu,
        0x004b95ddu,
        0x00685bfcu,
        0x00f59667u,
        0x00de12acu,
        0x002b9faeu,
        0x00d242bbu,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr int32_t barrett_inv22(int p) noexcept {
    constexpr int32_t kTab[kNumModuli] = {
        16384,
        16448,
        16578,
        16710,
        16981,
        17404,
        17549,
        18001,
        18316,
        18477,
        18809,
        19329,
        19878,
        21077,
        21291,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr int32_t crt_inverse(int p) noexcept {
    constexpr int32_t kTab[kNumModuli] = {
        -31,
        -118,
        -62,
        -70,
        120,
        1,
        -99,
        80,
        65,
        63,
        95,
        80,
        48,
        -71,
        91,
    };
    return kTab[p];
}

// Balanced radix-2^15 decomposition of 2^90 / m_p for bit-exact FP32 FFMA accumulation.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr float crt_weight0(int p) noexcept {
    constexpr float kTab[kNumModuli] = {
        128.0f,
        129.0f,
        130.0f,
        131.0f,
        133.0f,
        136.0f,
        137.0f,
        141.0f,
        143.0f,
        144.0f,
        147.0f,
        151.0f,
        155.0f,
        165.0f,
        166.0f,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr float crt_weight1(int p) noexcept {
    constexpr float kTab[kNumModuli] = {
        0.0f,
        -16320.0f,
        -15801.0f,
        -14752.0f,
        -11011.0f,
        -1088.0f,
        3428.0f,
        -11954.0f,
        3005.0f,
        11548.0f,
        -1910.0f,
        151.0f,
        9784.0f,
        -11032.0f,
        10978.0f,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr float crt_weight2(int p) noexcept {
    constexpr float kTab[kNumModuli] = {
        0.0f,
        8224.0f,
        -5569.0f,
        -4178.0f,
        -3582.0f,
        8702.0f,
        -12614.0f,
        281.0f,
        -2433.0f,
        6352.0f,
        -7935.0f,
        151.0f,
        -6212.0f,
        -14490.0f,
        3659.0f,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr float crt_weight3(int p) noexcept {
    constexpr float kTab[kNumModuli] = {
        0.0f,
        4112.0f,
        -8678.0f,
        13316.0f,
        2388.0f,
        -4079.0f,
        12339.0f,
        8860.0f,
        14452.0f,
        -16167.0f,
        4849.0f,
        151.0f,
        1864.0f,
        -12185.0f,
        12142.0f,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr float crt_weight4(int p) noexcept {
    constexpr float kTab[kNumModuli] = {
        0.0f,
        2056.0f,
        10102.0f,
        2611.0f,
        -1592.0f,
        -136.0f,
        13573.0f,
        563.0f,
        8586.0f,
        -15446.0f,
        2498.0f,
        151.0f,
        -13666.0f,
        -2799.0f,
        14970.0f,
    };
    return kTab[p];
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr float crt_weight5(int p) noexcept {
    constexpr float kTab[kNumModuli] = {
        0.0f,
        1028.0f,
        12693.0f,
        -131.0f,
        1061.0f,
        1088.0f,
        11654.0f,
        -15048.0f,
        -16312.0f,
        9527.0f,
        294.0f,
        151.0f,
        -9007.0f,
        -9056.0f,
        4990.0f,
    };
    return kTab[p];
}

// Normalised uFP64 representation of M = prod(mod): M ~ kMantM * 2^(kExpM - 60).
inline constexpr int64_t kMantM = 1984084423804551560LL;
inline constexpr int32_t kExpM = 117;

template <typename Fn, int... Ps>
FP64_EMU_HOST_DEVICE void for_each_modulus_impl(Fn&& fn, std::integer_sequence<int, Ps...>) {
    (fn.template operator()<Ps>(), ...);
}

}  // namespace detail
}  // namespace fp64_emu::ozaki2

#endif  // FP64_EMU_DETAIL_OZAKI2_TABLES_CUH
