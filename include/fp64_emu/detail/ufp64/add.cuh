#ifndef FP64_EMU_DETAIL_UFP64_ADD_CUH
#define FP64_EMU_DETAIL_UFP64_ADD_CUH

#include <cmath>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

namespace fp64_emu::detail::unpacked {

// Normalise raw * 2^(e + up - 63), |raw| < 2^63. An exact zero yields +0, or NaN for Inf - Inf,
// from e - Inf.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast renorm(int64_t raw, float e, int32_t up) noexcept {
    uint32_t shift_amount = ptx::leading_sign_shift_amount(raw);
    int64_t m = (raw << (shift_amount - 1u)) >> 2;
    float exp = __fadd_rn(e, ptx::small_to_float(up - static_cast<int32_t>(shift_amount)));
    if (raw == 0LL) {
        m = kOne;
        exp = __fsub_rn(e, kInf);
    }
    return ufp64_fast::from_raw(m, exp);
}

// The sum is always normalised by one FLO and one left shift, so speed does not depend on carries,
// cancellation, or zero operands, and no bit is lost before rounding.
template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U add(U a, U b) noexcept {
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap = (a.exp < b.exp);
    int64_t sum =
        (swap ? b.m : a.m) + ptx::shift_right_arith64(swap ? a.m : b.m, ptx::shift_count(diff));
    float e = ptx::max_exp(a.exp, b.exp);
    float biased_exp = __fsub_rn(e, ptx::kFloatToIntMagic);
    auto hi = static_cast<int32_t>(ptx::high_u32(sum));
    uint32_t shift_amount;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(shift_amount) : "r"(hi));
    uint32_t s = shift_amount - 1u;

    // Leading bit at 62, rounding at bit 10. The rounding add may carry into bit 63, so the final
    // shift takes its sign from the sum.
    uint64_t m = ptx::shift_left64(static_cast<uint64_t>(sum), s) + 0x200ULL;
    auto m_lo = static_cast<uint32_t>(m);
    auto m_hi = static_cast<uint32_t>(m >> 32);
    bool tie;
    uint32_t r_lo;
    {
        // 32-bit PTX keeps the compiler from widening the tie test and mask to 64 bits.
        uint32_t tie_u;
        asm("{\n\t"
            ".reg .u32 t;\n\t"
            ".reg .pred p;\n\t"
            "and.b32         t, %2, 1023;\n\t"
            "setp.eq.u32     p, t, 0;\n\t"
            "shf.r.clamp.b32 %1, %2, %3, 2;\n\t"
            "and.b32         %1, %1, 0xFFFFFF00;\n\t"
            "@p and.b32      %1, %1, 0xFFFFFE00;\n\t"
            "selp.u32        %0, 1, 0, p;\n\t"
            "}"
            : "=r"(tie_u), "=&r"(r_lo)
            : "r"(m_lo), "r"(m_hi));
        tie = tie_u != 0u;
    }
    U r = U::from_raw(
        ptx::pack_i64_lo_hi(r_lo, ptx::funnel_shr(m_hi, static_cast<uint32_t>(hi >> 31), 2u)),
        __fadd_rn(biased_exp, __int_as_float(0x4B400003 - static_cast<int32_t>(shift_amount)))
    );

    // Below 8 bits of alignment the sum is exact, so a tie is a true one.
    bool inexact_tie = tie && !(fabsf(diff) < 8.0f);
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    bool range = !(fabsf(e) < 1022.0f);
    if (FP64_EMU_UNLIKELY(inexact_tie || deep || range)) {
        if (e == -kInf) {
            // Unlike-signed zeros sum to +0; keep inline for zero-accumulator reductions.
            r = U::from_raw((a.m ^ b.m) < 0LL ? kOne : a.m, e);
        } else if (sum == 0LL && !range) {
            r = U::from_raw(kOne, -kInf);
        } else if (inexact_tie && !deep && !range) {
            uint32_t n = ptx::shift_count(diff);
            int64_t small = swap ? a.m : b.m;
            int64_t aligned = ptx::shift_right_arith64(small, n);
            if (ptx::shift_left64(static_cast<uint64_t>(aligned), n) !=
                static_cast<uint64_t>(small)) {
                r.m = ptx::pack_i64_lo_hi(
                    ptx::funnel_shr(m_lo, m_hi, 2u) & 0xFFFFFF00u,
                    ptx::funnel_shr(m_hi, static_cast<uint32_t>(hi >> 31), 2u)
                );
            }
        } else {
            r = Fallback::add(a, b);
        }
    }
    return r;
}

// add for error-free transformations such as two_sum, where most sums cancel deeply or to zero.
// Same result. Those cases stay on the hot path, which makes it slower than add when they are rare.
template <typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U add_cancelling(U a, U b) noexcept {
    float diff = __fsub_rn(a.exp, b.exp);
    // Equal exponents put the larger mantissa first, which gives unlike-signed zeros a + sign.
    bool swap = (a.exp < b.exp) || (a.exp == b.exp && static_cast<int32_t>(ptx::high_u32(a.m)) <
                                                          static_cast<int32_t>(ptx::high_u32(b.m)));
    int64_t small = swap ? a.m : b.m;
    uint32_t n = ptx::shift_count(diff);
    int64_t aligned = ptx::shift_right_arith64(small, n);
    int64_t sum = (swap ? b.m : a.m) + aligned;
    float e = ptx::max_exp(a.exp, b.exp);
    auto hi = static_cast<int32_t>(ptx::high_u32(sum));
    // Below 2^32 the leading bit is found in the low word. Exponents are then at most 1 apart, so
    // the sum is exact.
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    uint32_t shift_amount;
    asm("bfind.shiftamt.s32 %0, %1;"
        : "=r"(shift_amount)
        : "r"(deep ? static_cast<int32_t>(sum >> 1) : hi));
    uint32_t s = ::min(shift_amount, 32u) + (deep ? 30u : 0xFFFFFFFFu);
    // Leading bit at 62, rounding at bit 10. The rounding add may carry into bit 63, so the final
    // shift takes its sign from the sum.
    uint64_t m = ptx::shift_left64(static_cast<uint64_t>(sum), s) + 0x200ULL;
    auto m_lo = static_cast<uint32_t>(m);
    auto m_hi = static_cast<uint32_t>(m >> 32);
    bool tie = (m_lo & 1023u) == 0u;
    uint32_t r_lo = ptx::funnel_shr(m_lo, m_hi, 2u) & (tie ? 0xFFFFFE00u : 0xFFFFFF00u);
    uint32_t r_hi = ptx::funnel_shr(m_hi, static_cast<uint32_t>(hi >> 31), 2u);
    bool zero = sum == 0LL;
    U r = U::from_raw(
        ptx::pack_i64_lo_hi(r_lo, zero ? 0x10000000u : r_hi),
        zero ? -kInf : __fadd_rn(e, ptx::small_to_float(2 - static_cast<int32_t>(s)))
    );
    // Below 8 bits of alignment the sum is exact, so a tie is a true one. Above, alignment rounds
    // down, so a tie that dropped nonzero bits lies above half.
    bool inexact_tie = tie && !(fabsf(diff) < 8.0f);
    bool range = !(fabsf(e) < 1022.0f) && e != -kInf;
    if (FP64_EMU_UNLIKELY(inexact_tie || range)) {
        if (inexact_tie &&
            ptx::shift_left64(static_cast<uint64_t>(aligned), n) != static_cast<uint64_t>(small)) {
            r.m = ptx::pack_i64_lo_hi(ptx::funnel_shr(m_lo, m_hi, 2u) & 0xFFFFFF00u, r_hi);
        }
        if (range) r = Fallback::add(a, b);
    }
    return r;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast add_fast(ufp64_fast a, ufp64_fast b) noexcept {
    // NaN if either operand is NaN or both are the same special value.
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap = (a.exp < b.exp);
    bool far = !(fabsf(diff) < 64.0f);
    int64_t larger_mantissa = swap ? b.m : a.m;
    int64_t sum =
        larger_mantissa + ptx::shift_right_arith64(swap ? a.m : b.m, ptx::shift_count(diff));

    bool overflowed_61 = ptx::mantissa_ge_2p61(sum);
    ufp64_fast r = ufp64_fast::from_raw(sum >> (overflowed_61 ? 1 : 0), ptx::max_exp(a.exp, b.exp));
    r.exp = overflowed_61 ? __fadd_rn(r.exp, 1.0f) : r.exp;

    // Cancellation, or an operand shifted out entirely (including zeros), Inf, and NaN. Every lane
    // takes the branch-free cold path because it reproduces the hot result where that was right.
    bool need_cold = ptx::mantissa_lt_2p60(sum) || far;
    if (ptx::any(need_cold)) {
        // larger_mantissa rather than sum keeps x + tiny and x + (-0) exact.
        int64_t raw = far ? larger_mantissa : sum;
        if (diff != diff && (a.m ^ b.m) < 0LL) raw = 0LL;
        r = renorm(raw, r.exp, overflowed_61 ? 2 : 3);
    }
    return r;
}

}  // namespace fp64_emu::detail::unpacked

#endif  // FP64_EMU_DETAIL_UFP64_ADD_CUH
