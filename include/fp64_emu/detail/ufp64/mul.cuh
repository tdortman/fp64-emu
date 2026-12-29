#ifndef FP64_EMU_DETAIL_UFP64_MUL_CUH
#define FP64_EMU_DETAIL_UFP64_MUL_CUH

#include <cmath>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

namespace fp64_emu::detail::unpacked {

// Round an exact normal-range product (|e_sum| <= 1020) to binary64 RNE without fallback.
template <typename U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U round_product_normal(ptx::product p, float e_sum) noexcept {
    uint32_t top_hi = ptx::high_u32(p.top);
    auto top_lo = static_cast<uint32_t>(p.top);
    bool big = (top_hi + 0x02000000u) >= 0x04000000u;
    uint32_t sh = big ? 3u : 4u;
    uint32_t lo = ptx::funnel_shl(p.mid, top_lo, sh);
    int64_t m = ptx::pack_i64_lo_hi(lo, ptx::funnel_shl(top_lo, top_hi, sh));
    float e = big ? __fadd_rn(e_sum, 1.0f) : e_sum;
    U r = U::from_raw((m + 0x80LL) & ~0xFFLL, e);
    if (((lo ^ 0x80u) & 0xFFu) == 0u && ((p.mid << sh) | p.low) == 0u) {
        r.m &= ~0x100LL;
    }
    return r;
}

// Round the exact product p = a.m * b.m to binary64.
template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U round_product(ptx::product p, U a, U b) noexcept {
    uint32_t top_hi = ptx::high_u32(p.top);
    auto top_lo = static_cast<uint32_t>(p.top);
    bool big = (top_hi + 0x02000000u) >= 0x04000000u;
    uint32_t sh = big ? 3u : 4u;
    uint32_t lo = ptx::funnel_shl(p.mid, top_lo, sh);
    int64_t m = ptx::pack_i64_lo_hi(lo, ptx::funnel_shl(top_lo, top_hi, sh));
    float e = __fadd_rn(a.exp, b.exp);
    e = big ? __fadd_rn(e, 1.0f) : e;

    // Rounds half up, which is right unless the discarded bits are exactly half.
    U r = U::from_raw((m + 0x80LL) & ~0xFFLL, e);
    bool tie = ((lo ^ 0x80u) & 0xFFu) == 0u;
    bool range = !(fabsf(e) < 1022.0f);
    if (FP64_EMU_UNLIKELY(tie || range)) {
        if (tie && ((p.mid << sh) | p.low) == 0u) r.m &= ~0x100LL;
        // A zero product already has the right sign and exponent.
        if (range && e != -kInf) r = Fallback::mul(a, b);
    }
    return r;
}

template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U mul(U a, U b) noexcept {
    return round_product<U, Fallback>(ptx::mul_exact(a.m, b.m), a, b);
}

// Squaring a*a via 3 IMAD.WIDE.S32.
template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U sqr(U a) noexcept {
    auto a0 = static_cast<int32_t>(a.m);
    int32_t a1 = ptx::balanced_hi(a.m);
    int64_t low;
    int64_t mid;
    int64_t top;
    asm("mul.wide.s32 %0, %1, %1;" : "=l"(low) : "r"(a0));
    mid = static_cast<int64_t>(static_cast<int32_t>(low >> 32));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a1 * 2), "r"(a0));
    top = static_cast<int64_t>(static_cast<int32_t>(mid >> 32));
    asm("mad.wide.s32 %0, %1, %1, %0;" : "+l"(top) : "r"(a1));
    return round_product<U, Fallback>(
        {top, static_cast<uint32_t>(mid), static_cast<uint32_t>(low)}, a, a
    );
}

// Branch-free multiplication combining scale+normalisation into a single shift. Zero, +-Inf, and
// NaN need no handling: the FP32 exponent sum and the mantissa sign already follow IEEE-754.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast mul_fast(ufp64_fast a, ufp64_fast b) noexcept {
    int64_t top = ptx::smul61_top64(a.m, b.m);
    auto top_hi = static_cast<int32_t>(top >> 32);
    float e = __fadd_rn(a.exp, b.exp);
    int64_t m_out;
    asm("{\n\t"
        ".reg .u32 t, sh;\n\t"
        ".reg .pred p_big;\n\t"
        "add.s32      t, %2, 0x02000000;\n\t"
        "setp.ge.u32  p_big, t, 0x04000000;\n\t"
        "selp.u32     sh, 3, 4, p_big;\n\t"
        "shl.b64      %0, %3, sh;\n\t"
        "@p_big add.f32 %1, %1, 0f3F800000;\n\t"
        "}"
        : "=l"(m_out), "+f"(e)
        : "r"(top_hi), "l"(top));
    return ufp64_fast::from_raw(m_out, e);
}

// Squaring a*a via 2 IMAD.WIDE.S32 (branch-free, specials via the FP32 exponent).
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast sqr_fast(ufp64_fast a) noexcept {
    auto a0 = static_cast<int32_t>(a.m);
    int32_t a1 = ptx::balanced_hi(a.m);
    int64_t cross;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(cross) : "r"(a1), "r"(a0));
    auto top = static_cast<int64_t>(static_cast<int32_t>(cross >> 31));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(top) : "r"(a1), "r"(a1));
    bool big = (static_cast<uint32_t>(static_cast<uint64_t>(top) >> 32) >= (1u << 25));
    int64_t final_mantissa = top << (big ? 3 : 4);
    float e = __fadd_rn(a.exp, a.exp);
    return ufp64_fast::from_raw(final_mantissa, big ? __fadd_rn(e, 1.0f) : e);
}

}  // namespace fp64_emu::detail::unpacked

#endif  // FP64_EMU_DETAIL_UFP64_MUL_CUH
