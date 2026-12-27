#ifndef FP64_EMU_OZAKI2_FP64_CUH
#define FP64_EMU_OZAKI2_FP64_CUH

#include <utility>
#include "detail/ozaki2/tables.cuh"

#include <fp64_emu/detail/config.cuh>
#include "tc_fp64.cuh"
#include "ufp64_fast.cuh"

// Ozaki-II (Chinese Remainder Theorem) Tensor Core FP64 engine for sm_120.
//
// Uses P = 15 pairwise-coprime moduli m_p <= 256 (product M ~ 2^117.78) on
// `mma.sync.aligned.m16n8k32.row.col.s32.s8.s8.s32`. Each MMA computes 16 x 8 x 32
// = 4,096 INT8 MACs with zero padding, yielding 4,096 / 15 = 273.1 FP64 FMAs per
// warp-MMA (4.27x the Tensor Core density of Toeplitz TC-FP64).
//
// Input residues use 2 DP4A + 2 IMAD + 1 SHF on the balanced base-256 limbs from
// tc::to_bal7. Output reconstruction folds each modulus online onto the 128-wide FP32
// pipe via exact balanced radix-2^15 signed chunks (6 x 15 = 90 bits, max partial sum
// < 14.5M < 2^24 so every FFMA is bit-exact with zero IMAD.WIDE / IMAD.HI) and
// converts to IEEE-754 double via uFP64 without touching the 1:64 native FP64 pipe.

namespace fp64_emu::ozaki2 {

// Per-modulus compile-time constants (resolved to immediates in device SASS).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE constexpr int32_t mod(int p) noexcept {
    constexpr int32_t kTab[kNumModuli] = {
        256,
        255,
        253,
        251,
        247,
        241,
        239,
        233,
        229,
        227,
        223,
        217,
        211,
        199,
        197,
    };
    return kTab[p];
}

// Reduce balanced-7 limbs {bal_lo, bal_hi} = tc::to_bal7(x) modulo mod(P) into [-128, 127].
// When PreMulB is true, folds detail::crt_inverse(P) into the DP4A weights at zero extra
// instruction cost for P != 1. Barrett-22 rounding is proven strictly within [-128, 127] across all
// valid inputs.
template <int P, bool PreMulB = false>
FP64_EMU_NODISCARD FP64_EMU_DEVICE int8_t mod_s8(uint32_t bal_lo, uint32_t bal_hi) noexcept {
    if constexpr (P == 0) {
        if constexpr (PreMulB) {
            return static_cast<int8_t>(
                static_cast<int32_t>(static_cast<int8_t>(bal_lo)) * detail::crt_inverse(0)
            );
        } else {
            return static_cast<int8_t>(bal_lo);
        }
    } else if constexpr (P == 1 && PreMulB) {
        // For m=255 with PreMulB, direct weights (-118) can reach |t|=105,728 where Barrett-22
        // may hit +-128; reduce with base weights first (|t0| <= 896), then multiply by -118.
        constexpr int32_t kInv = detail::barrett_inv22(1);
        int32_t t0 = __dp4a(static_cast<int32_t>(bal_lo), 0x01010101, 0);
        t0 = __dp4a(static_cast<int32_t>(bal_hi), 0x00010101, t0);
        int32_t r0 = t0 - ((t0 * kInv + (1 << 21)) >> 22) * 255;
        int32_t t1 = r0 * detail::crt_inverse(1);
        return static_cast<int8_t>(t1 - ((t1 * kInv + (1 << 21)) >> 22) * 255);
    } else {
        constexpr auto kPowLo = static_cast<int32_t>(
            PreMulB ? detail::radix256_pow_lo_premul(P) : detail::radix256_pow_lo(P)
        );
        constexpr auto kPowHi = static_cast<int32_t>(
            PreMulB ? detail::radix256_pow_hi_premul(P) : detail::radix256_pow_hi(P)
        );
        constexpr int32_t kInv = detail::barrett_inv22(P);
        constexpr int32_t kMod = mod(P);
        int32_t t = __dp4a(static_cast<int32_t>(bal_lo), kPowLo, 0);
        t = __dp4a(static_cast<int32_t>(bal_hi), kPowHi, t);
        int32_t q = (t * kInv + (1 << 21)) >> 22;
        return static_cast<int8_t>(t - q * kMod);
    }
}

// Host/device centered residue of any int64_t modulo mod(p) into [-128, 127].
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int8_t mod_s8_scalar(int64_t x, int p) noexcept {
    int32_t m = mod(p);
    if (m == 256) return static_cast<int8_t>(x);
    auto r = static_cast<int32_t>(x % m);
    if (r < 0) r += m;
    if (r >= (m + 1) / 2) r -= m;
    return static_cast<int8_t>(r);
}

// Host/device centered residue pre-multiplied by (M / m_p)^(-1) mod m_p.
// Applying this to the B-matrix eliminates per-element modular inverse multiplication in fold().
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int8_t mod_s8_premul(int64_t x, int p) noexcept {
    int32_t r{mod_s8_scalar(x, p)};
    return mod_s8_scalar(static_cast<int64_t>(r) * detail::crt_inverse(p), p);
}

FP64_EMU_DEVICE void mma_s8(
    int32_t& d0,
    int32_t& d1,
    int32_t& d2,
    int32_t& d3,
    uint32_t a0,
    uint32_t a1,
    uint32_t a2,
    uint32_t a3,
    uint32_t b0,
    uint32_t b1
) noexcept {
    asm volatile(
        "mma.sync.aligned.m16n8k32.row.col.s32.s8.s8.s32 "
        "{%0,%1,%2,%3}, {%4,%5,%6,%7}, {%8,%9}, {%0,%1,%2,%3};\n"
        : "+r"(d0), "+r"(d1), "+r"(d2), "+r"(d3)
        : "r"(a0), "r"(a1), "r"(a2), "r"(a3), "r"(b0), "r"(b1)
    );
}

// Streaming 90-bit exact FP32-pipe CRT accumulator modulo 1.
// Accumulates sum_p (alpha_p / m_p) in 6 balanced radix-2^15 signed integer lanes held in
// FP32 registers (every sum < 14.5M < 2^24 -> bit-exact FFMA, zero IMAD.WIDE / IMAD.HI).
struct crt_acc {
    float s0 = 0.0f;
    float s1 = 0.0f;
    float s2 = 0.0f;
    float s3 = 0.0f;
    float s4 = 0.0f;
    float s5 = 0.0f;

    FP64_EMU_DEVICE void clear() noexcept {
        s0 = 0.0f;
        s1 = 0.0f;
        s2 = 0.0f;
        s3 = 0.0f;
        s4 = 0.0f;
        s5 = 0.0f;
    }

    // Fold one modulus when the B-matrix was pre-multiplied by detail::crt_inverse(P) (valid for
    // |c| <= 2^24). P == 0 initialises s0 directly; P == 1 initialises s1..s5 directly.
    template <int P>
    FP64_EMU_DEVICE void fold_premul(int32_t c_val) noexcept {
        if constexpr (P == 0) {
            float alpha_float = __int2float_rn(static_cast<int32_t>(static_cast<int8_t>(c_val)));
            s0 = __fmul_rn(alpha_float, detail::crt_weight0(0));
        } else {
            constexpr float kMagic = 12582912.0f;  // 3 * 2^22 for exact FP32 round-to-nearest
            constexpr auto kModF = static_cast<float>(mod(P));
            constexpr auto kInvModF = static_cast<float>(1.0 / static_cast<double>(mod(P)));
            float c_float = __int2float_rn(c_val);
            float qf = __fsub_rn(__fmaf_rn(c_float, kInvModF, kMagic), kMagic);
            float alpha_float = __fmaf_rn(-qf, kModF, c_float);
            s0 = __fmaf_rn(alpha_float, detail::crt_weight0(P), s0);
            if constexpr (P == 1) {
                s1 = __fmul_rn(alpha_float, detail::crt_weight1(P));
                s2 = __fmul_rn(alpha_float, detail::crt_weight2(P));
                s3 = __fmul_rn(alpha_float, detail::crt_weight3(P));
                s4 = __fmul_rn(alpha_float, detail::crt_weight4(P));
                s5 = __fmul_rn(alpha_float, detail::crt_weight5(P));
            } else {
                s1 = __fmaf_rn(alpha_float, detail::crt_weight1(P), s1);
                s2 = __fmaf_rn(alpha_float, detail::crt_weight2(P), s2);
                s3 = __fmaf_rn(alpha_float, detail::crt_weight3(P), s3);
                s4 = __fmaf_rn(alpha_float, detail::crt_weight4(P), s4);
                s5 = __fmaf_rn(alpha_float, detail::crt_weight5(P), s5);
            }
        }
    }

    // General fold when B was NOT pre-multiplied by detail::crt_inverse(P) (valid for |c| <= 2^24).
    template <int P>
    FP64_EMU_DEVICE void fold(int32_t c_val) noexcept {
        if constexpr (P == 0) {
            float alpha_float = __int2float_rn(
                static_cast<int32_t>(static_cast<int8_t>(c_val * detail::crt_inverse(0)))
            );
            s0 = __fmul_rn(alpha_float, detail::crt_weight0(0));
        } else {
            constexpr float kMagic = 12582912.0f;
            constexpr auto kModF = static_cast<float>(mod(P));
            constexpr auto kInvModF = static_cast<float>(1.0 / static_cast<double>(mod(P)));
            constexpr auto kInvMF = static_cast<float>(detail::crt_inverse(P));
            constexpr auto kInvOverMF = static_cast<float>(
                static_cast<double>(detail::crt_inverse(P)) / static_cast<double>(mod(P))
            );
            float c_float = __int2float_rn(c_val);
            float q1 = __fsub_rn(__fmaf_rn(c_float, kInvModF, kMagic), kMagic);
            float rf = __fmaf_rn(-q1, kModF, c_float);
            float q2 = __fsub_rn(__fmaf_rn(rf, kInvOverMF, kMagic), kMagic);
            float alpha_float = __fmaf_rn(-q2, kModF, __fmul_rn(rf, kInvMF));
            s0 = __fmaf_rn(alpha_float, detail::crt_weight0(P), s0);
            if constexpr (P == 1) {
                s1 = __fmul_rn(alpha_float, detail::crt_weight1(P));
                s2 = __fmul_rn(alpha_float, detail::crt_weight2(P));
                s3 = __fmul_rn(alpha_float, detail::crt_weight3(P));
                s4 = __fmul_rn(alpha_float, detail::crt_weight4(P));
                s5 = __fmul_rn(alpha_float, detail::crt_weight5(P));
            } else {
                s1 = __fmaf_rn(alpha_float, detail::crt_weight1(P), s1);
                s2 = __fmaf_rn(alpha_float, detail::crt_weight2(P), s2);
                s3 = __fmaf_rn(alpha_float, detail::crt_weight3(P), s3);
                s4 = __fmaf_rn(alpha_float, detail::crt_weight4(P), s4);
                s5 = __fmaf_rn(alpha_float, detail::crt_weight5(P), s5);
            }
        }
    }

    // Reconstruct exact integer C * 2^(exp_scale) as IEEE-754 double (e.g., for Q1.54 x Q1.54
    // with shared exponents ex and ew, pass exp_scale = ex + ew - 2 * kFracBits).
    FP64_EMU_NODISCARD FP64_EMU_DEVICE double finalize(int32_t exp_scale) const noexcept {
        int32_t i0 = __float2int_rn(s0);
        int32_t i1 = __float2int_rn(s1);
        int32_t i2 = __float2int_rn(s2);
        int32_t i3 = __float2int_rn(s3);
        int32_t i4 = __float2int_rn(s4);
        int32_t i5 = __float2int_rn(s5);

        int32_t t4 = i4 + (i5 >> 15);
        uint32_t d5 = static_cast<uint32_t>(i5) & 0x7FFFu;
        int32_t t3 = i3 + (t4 >> 15);
        uint32_t d4 = static_cast<uint32_t>(t4) & 0x7FFFu;
        int32_t t2 = i2 + (t3 >> 15);
        uint32_t d3 = static_cast<uint32_t>(t3) & 0x7FFFu;
        int32_t t1 = i1 + (t2 >> 15);
        uint32_t d2 = static_cast<uint32_t>(t2) & 0x7FFFu;
        int32_t t0 = i0 + (t1 >> 15);
        uint32_t d1 = static_cast<uint32_t>(t1) & 0x7FFFu;

        // Low 15 bits of t0 as signed two's-complement -> S in [-0.5, 0.5).
        int32_t d0 = (t0 << 17) >> 17;

        // Pack 90-bit signed value << 6 into 96-bit fixed-point (hi64, f_lo).
        uint32_t f_lo = (d5 << 6) | (d4 << 21);
        int64_t hi64_s = (static_cast<int64_t>(d0) << 49) | (static_cast<int64_t>(d1) << 34) |
                         (static_cast<int64_t>(d2) << 19) | (static_cast<int64_t>(d3) << 4) |
                         static_cast<int64_t>(d4 >> 11);

        int32_t sign_mask = d0 >> 31;
        auto hi64 = static_cast<uint64_t>(hi64_s);

        uint32_t mag_lo =
            (f_lo ^ static_cast<uint32_t>(sign_mask)) - static_cast<uint32_t>(sign_mask);
        auto sign64 = static_cast<uint64_t>(static_cast<int64_t>(sign_mask));
        uint64_t carry_hi = (sign_mask != 0 && f_lo == 0u) ? 1ULL : 0ULL;
        uint64_t mag_hi = (hi64 ^ sign64) + carry_hi;

        uint64_t mag61;
        int32_t frac_exp;
        if (mag_hi != 0ULL) {
            int lz = __clzll(mag_hi);
            frac_exp = -1 - lz;
            if (lz <= 3) {
                mag61 = mag_hi >> (3 - lz);
            } else {
                int sh = lz - 3;
                if (sh < 32) {
                    mag61 = (mag_hi << sh) | (static_cast<uint64_t>(mag_lo) >> (32 - sh));
                } else {
                    mag61 = (mag_hi << sh) | (static_cast<uint64_t>(mag_lo) << (sh - 32));
                }
            }
        } else if (mag_lo != 0u) {
            int lz = __clz(mag_lo);
            mag61 = static_cast<uint64_t>(mag_lo) << (lz + 29);
            frac_exp = (31 - lz) - 96;
        } else {
            return 0.0;
        }

        auto signed_mantissa = static_cast<int64_t>((mag61 ^ sign64) - sign64);
        ufp64_fast frac_ufp64 = ufp64_fast::from_raw(signed_mantissa, static_cast<float>(frac_exp));
        ufp64_fast scale_ufp64 =
            ufp64_fast::from_raw(detail::kMantM, static_cast<float>(detail::kExpM + exp_scale));
        return static_cast<double>(mul(frac_ufp64, scale_ufp64));
    }
};

template <typename Fn>
FP64_EMU_HOST_DEVICE void for_each_modulus(Fn&& fn) {
    detail::for_each_modulus_impl(
        static_cast<Fn&&>(fn), std::make_integer_sequence<int, kNumModuli>{}
    );
}

}  // namespace fp64_emu::ozaki2

#endif  // FP64_EMU_OZAKI2_FP64_CUH
