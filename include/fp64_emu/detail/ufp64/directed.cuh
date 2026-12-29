#ifndef FP64_EMU_DETAIL_UFP64_DIRECTED_CUH
#define FP64_EMU_DETAIL_UFP64_DIRECTED_CUH

#include <cfenv>
#include <cmath>
#include <cstdint>

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>
#include <fp64_emu/detail/ufp64/divsqrt.cuh>
#include <fp64_emu/detail/ufp64/types.cuh>

// IEEE-754 directed rounding modes (_rz = toward zero, _rd = toward -Inf, _ru = toward +Inf)
// for ufp64 and ufp64_pure. Fast paths run on Blackwell's integer + FP32 pipes at full uFP64
// speed; cold paths use hardware __d*_{rz,rd,ru} / __fma_{rz,rd,ru} for ufp64 and zero-FP64
// SoftFloat<RM> for ufp64_pure.

namespace fp64_emu::detail::unpacked {

using softfloat::round_mode;

#if !FP64_EMU_IS_DEVICE_CODE
// Portable host directed-rounding helper using <cfenv> with compiler barriers so -O3 cannot
// hoist or fold operations across fesetround().
template <round_mode RM, typename Fn>
FP64_EMU_NODISCARD inline double host_directed(Fn&& fn) noexcept {
    int prev = std::fegetround();
    int target = FE_TONEAREST;
    if constexpr (RM == round_mode::rz) {
        target = FE_TOWARDZERO;
    } else if constexpr (RM == round_mode::rd) {
        target = FE_DOWNWARD;
    } else if constexpr (RM == round_mode::ru) {
        target = FE_UPWARD;
    }
    std::fesetround(target);
    #if defined(__GNUC__) || defined(__clang__)
    asm volatile("" ::: "memory");
    #endif
    volatile double res = fn();
    #if defined(__GNUC__) || defined(__clang__)
    asm volatile("" ::: "memory");
    #endif
    std::fesetround(prev);
    return res;
}
#endif

#if FP64_EMU_IS_DEVICE_CODE

template <round_mode RM, typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U mul_dir(U a, U b) noexcept {
    ptx::product p = ptx::mul_exact(a.m, b.m);
    uint32_t top_hi = ptx::high_u32(p.top);
    auto top_lo = static_cast<uint32_t>(p.top);
    bool big = (top_hi + 0x02000000u) >= 0x04000000u;
    uint32_t sh = big ? 3u : 4u;
    uint32_t lo = ptx::funnel_shl(p.mid, top_lo, sh);
    int64_t m = ptx::pack_i64_lo_hi(lo, ptx::funnel_shl(top_lo, top_hi, sh));
    float e = __fadd_rn(a.exp, b.exp);
    e = big ? __fadd_rn(e, 1.0f) : e;

    bool inexact = (((lo & 0xFFu) | (p.mid << sh) | p.low) != 0u);
    int64_t m_out = m & ~0xFFLL;
    if constexpr (RM == round_mode::ru) {
        if (inexact) m_out += 0x100LL;
    } else if constexpr (RM == round_mode::rz) {
        if (m < 0LL && inexact) m_out += 0x100LL;
    }
    U r = U::from_raw(m_out, e);
    if (FP64_EMU_UNLIKELY(!(fabsf(e) < 1022.0f))) {
        if (e == -kInf) {
            r = U::from_raw((a.m ^ b.m) < 0LL ? -kOne : kOne, -kInf);
        } else {
            r = Fallback::template mul_dir<RM>(a, b);
        }
    }
    return r;
}

template <round_mode RM, typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U add_dir(U a, U b) noexcept {
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap = (a.exp < b.exp);
    float e = ptx::max_exp(a.exp, b.exp);
    float e_min = swap ? a.exp : b.exp;
    uint32_t n = ptx::shift_count(diff);
    int64_t small = (e_min == -kInf) ? 0LL : (swap ? a.m : b.m);
    int64_t aligned = ptx::shift_right_arith64(small, n);
    int64_t sum = (swap ? b.m : a.m) + aligned;

    auto hi = static_cast<int32_t>(ptx::high_u32(sum));
    uint32_t s = ptx::norm_shift(hi);
    uint64_t m = ptx::shift_left64(static_cast<uint64_t>(sum), s);
    auto m_lo = static_cast<uint32_t>(m);
    auto m_hi = static_cast<uint32_t>(m >> 32);

    bool dropped =
        (small != 0LL) && ((n >= 64u) || (ptx::shift_left64(static_cast<uint64_t>(aligned), n) !=
                                          static_cast<uint64_t>(small)));
    bool inexact = dropped || ((m_lo & 0x3FFu) != 0u);

    uint32_t r_lo = ptx::funnel_shr(m_lo, m_hi, 2u) & 0xFFFFFF00u;
    uint32_t r_hi = ptx::funnel_shr(m_hi, static_cast<uint32_t>(hi >> 31), 2u);
    int64_t m_out = ptx::pack_i64_lo_hi(r_lo, r_hi);
    if constexpr (RM == round_mode::ru) {
        if (inexact) m_out += 0x100LL;
    } else if constexpr (RM == round_mode::rz) {
        if (hi < 0 && inexact) m_out += 0x100LL;
    }
    float r_exp = __fadd_rn(e, ptx::small_to_float(2 - static_cast<int32_t>(s)));
    U r = U::from_raw(m_out, r_exp);

    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    bool cold = deep || (sum == 0LL) || !(fabsf(e) < 1022.0f) || !(fabsf(r_exp) < 1022.0f);
    if (FP64_EMU_UNLIKELY(cold)) {
        r = Fallback::template add_dir<RM>(a, b);
    }
    return r;
}

template <round_mode RM, typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U fma_dir(U a, U b, U c) noexcept {
    ptx::product96 x = ptx::mul_hi96(a.m, b.m);
    int64_t p = x.top;
    float p_exp = __fadd_rn(__fadd_rn(a.exp, b.exp), 4.0f);

    float diff = __fsub_rn(p_exp, c.exp);
    bool swap = (diff < 0.0f);
    uint32_t n = ptx::shift_count(diff);
    int64_t small = swap ? p : c.m;
    int64_t sum = swap ? c.m : p;

    uint32_t frac =
        (n > 63u)
            ? static_cast<uint32_t>(
                  ptx::shift_right_arith32(static_cast<int32_t>(ptx::high_u32(small)), n - 64u)
              )
            : ptx::high_u32(
                  static_cast<int64_t>(ptx::shift_left64(static_cast<uint64_t>(small), 64u - n))
              );
    asm("{\n\t"
        ".reg .u32 al, ah, sl, sh, f;\n\t"
        "mov.b64      {al, ah}, %2;\n\t"
        "mov.b64      {sl, sh}, %0;\n\t"
        "shr.u32      f, %3, %4;\n\t"
        "add.cc.u32   %1, %1, f;\n\t"
        "addc.cc.u32  sl, sl, al;\n\t"
        "addc.u32     sh, sh, ah;\n\t"
        "mov.b64      %0, {sl, sh};\n\t"
        "}"
        : "+l"(sum), "+r"(frac)
        : "l"(ptx::shift_right_arith64(small, n)), "r"(x.mid), "r"(swap ? n : 0u));

    float e = ptx::max_exp(p_exp, c.exp);
    auto hi = static_cast<int32_t>(ptx::high_u32(sum));
    auto lo = static_cast<uint32_t>(sum);
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(hi));
    uint32_t s = amt - 2u;
    uint32_t m_lo = ptx::funnel_shl(frac, lo, s);
    uint32_t m_hi = ptx::funnel_shl(lo, static_cast<uint32_t>(hi), s);
    uint32_t guard = ptx::funnel_shl(frac, lo, amt + 10u);

    uint32_t r_lo = ptx::funnel_shr(m_lo, m_hi, 1u) & 0xFFFFFF00u;
    auto r_hi = static_cast<uint32_t>(static_cast<int32_t>(m_hi) >> 1);
    int64_t m_out = ptx::pack_i64_lo_hi(r_lo, r_hi);
    // For g21 in [1, 0x1FFFFD], shortfall < 0.5 guard guarantees strictly inexact without carry.
    if constexpr (RM == round_mode::ru) {
        m_out += 0x100LL;
    } else if constexpr (RM == round_mode::rz) {
        if (hi < 0) m_out += 0x100LL;
    }
    float r_exp = __fadd_rn(e, ptx::small_to_float(1 - static_cast<int32_t>(s)));
    U r = U::from_raw(m_out, r_exp);

    uint32_t g21 = guard & 0x001FFFFFu;
    bool ambiguous = static_cast<uint32_t>(g21 - 1u) >= 0x001FFFFDu;
    bool cold = ambiguous || (amt >= 21u) || !(fabsf(r_exp) < 1022.0f) || !(fabsf(p_exp) < kInf) ||
                !(fabsf(c.exp) < kInf);
    if (FP64_EMU_UNLIKELY(cold)) {
        // Resolve exact boundaries (g21 == 0) inline when the 96-bit sum has zero truncation
        // error (common for small-integer / binary-rational operands).
        if (amt < 21u && fabsf(r_exp) < 1022.0f && fabsf(p_exp) < kInf && fabsf(c.exp) < kInf &&
            g21 == 0u && (static_cast<uint32_t>(a.m) == 0u || static_cast<uint32_t>(b.m) == 0u) &&
            n <= 32u && (!swap || x.mid == 0u)) {
            if ((frac << (amt + 10u)) == 0u) {
                if constexpr (RM == round_mode::ru) {
                    r.m -= 0x100LL;
                } else if constexpr (RM == round_mode::rz) {
                    if (hi < 0) r.m -= 0x100LL;
                }
            }
        } else {
            r = Fallback::template fma_dir<RM>(a, b, c);
        }
    }
    return r;
}

template <round_mode RM, typename U, typename Fallback>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U div_dir(U a, U b) noexcept {
    int64_t top = ptx::smul61_top64(a.m, rcp_q60(b.m));
    uint32_t k = (ptx::high_u32(top) + 0x01000000u) < 0x02000000u ? 1u : 0u;
    float e = __fsub_rn(a.exp, b.exp);
    e = (k != 0u) ? __fadd_rn(e, -1.0f) : e;
    int64_t m = top << (4u + k);

    int64_t q = (m + 0x80LL) & ~0xFFLL;
    uint64_t num = static_cast<uint64_t>(static_cast<uint32_t>(a.m) << (12u + k)) << 32;
    auto rem = static_cast<int64_t>(num - static_cast<uint64_t>((q >> 8) * (b.m >> 8)));
    bool below = (rem != 0LL) && ((rem ^ b.m) < 0LL);
    bool above = (rem != 0LL) && !below;
    int64_t q_out = q;
    if constexpr (RM == round_mode::rd) {
        if (below) q_out -= 0x100LL;
    } else if constexpr (RM == round_mode::ru) {
        if (above) q_out += 0x100LL;
    } else if constexpr (RM == round_mode::rz) {
        if (q >= 0LL) {
            if (below) q_out -= 0x100LL;
        } else {
            if (above) q_out += 0x100LL;
        }
    }
    U r = U::from_raw(q_out, e);
    if (FP64_EMU_UNLIKELY(
            !(fabsf(e) < 1022.0f) || ptx::mantissa_lt_2p60(q_out) || ptx::mantissa_ge_2p61(q_out)
        )) {
        r = Fallback::template div_dir<RM>(a, b);
    }
    return r;
}

template <round_mode RM, typename U>
FP64_EMU_NODISCARD FP64_EMU_DEVICE U sqrt_dir(U a) noexcept {
    uint32_t odd;
    U r = sqrt_estimate(a, odd);
    int64_t q = (r.m + 0x80LL) & ~0xFFLL;
    uint64_t root = static_cast<uint64_t>(q) >> 8;
    auto rem = static_cast<int64_t>(
        (static_cast<uint64_t>(static_cast<uint32_t>(a.m) << (12u + odd)) << 32) - root * root
    );
    int64_t q_out = q;
    if constexpr (RM == round_mode::ru) {
        if (rem > 0LL) q_out += 0x100LL;
    } else {
        // sqrt(a) >= 0 so _rd and _rz are identical.
        if (rem < 0LL) q_out -= 0x100LL;
    }
    if (FP64_EMU_UNLIKELY(ptx::mantissa_lt_2p60(q_out) && a.m >= 0LL && fabsf(a.exp) < kInf)) {
        r.m = (1LL << 61) - 0x100LL;
        r.exp = __fsub_rn(r.exp, 1.0f);
    } else {
        r.m = (a.m < 0LL || !(fabsf(a.exp) < kInf)) ? a.m : q_out;
    }
    return r;
}

#endif  // FP64_EMU_IS_DEVICE_CODE

// Mode-specific cold-path fallback trait specialized in ufp64.cuh (hardware __d*_{rz,rd,ru}) and
// ufp64 (zero-FP64 SoftFloat<RM>).
template <ufp64_mode Mode>
struct directed_fallback;

}  // namespace fp64_emu::detail::unpacked

namespace fp64_emu {

namespace detail::unpacked {

template <round_mode RM, ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U dispatch_add_dir(U a, U b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return add_dir<RM, U, directed_fallback<U::mode>>(a, b);
#else
    volatile double da = static_cast<double>(a);
    volatile double db = static_cast<double>(b);
    return U{host_directed<RM>([&]() { return da + db; })};
#endif
}

template <round_mode RM, ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U dispatch_mul_dir(U a, U b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return mul_dir<RM, U, directed_fallback<U::mode>>(a, b);
#else
    volatile double da = static_cast<double>(a);
    volatile double db = static_cast<double>(b);
    return U{host_directed<RM>([&]() { return da * db; })};
#endif
}

template <round_mode RM, ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U dispatch_fma_dir(U a, U b, U c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return fma_dir<RM, U, directed_fallback<U::mode>>(a, b, c);
#else
    volatile double da = static_cast<double>(a);
    volatile double db = static_cast<double>(b);
    volatile double dc = static_cast<double>(c);
    return U{host_directed<RM>([&]() {
        return std::fma(static_cast<double>(da), static_cast<double>(db), static_cast<double>(dc));
    })};
#endif
}

template <round_mode RM, ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U dispatch_div_dir(U a, U b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return div_dir<RM, U, directed_fallback<U::mode>>(a, b);
#else
    volatile double da = static_cast<double>(a);
    volatile double db = static_cast<double>(b);
    return U{host_directed<RM>([&]() { return da / db; })};
#endif
}

template <round_mode RM, ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U dispatch_sqrt_dir(U a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return sqrt_dir<RM, U>(a);
#else
    volatile double da = static_cast<double>(a);
    return U{host_directed<RM>([&]() { return std::sqrt(static_cast<double>(da)); })};
#endif
}

}  // namespace detail::unpacked

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U add_rz(U a, U b) noexcept {
    return detail::unpacked::dispatch_add_dir<softfloat::round_mode::rz>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U add_rd(U a, U b) noexcept {
    return detail::unpacked::dispatch_add_dir<softfloat::round_mode::rd>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U add_ru(U a, U b) noexcept {
    return detail::unpacked::dispatch_add_dir<softfloat::round_mode::ru>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U sub_rz(U a, U b) noexcept {
    return add_rz(a, -b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U sub_rd(U a, U b) noexcept {
    return add_rd(a, -b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U sub_ru(U a, U b) noexcept {
    return add_ru(a, -b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U mul_rz(U a, U b) noexcept {
    return detail::unpacked::dispatch_mul_dir<softfloat::round_mode::rz>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U mul_rd(U a, U b) noexcept {
    return detail::unpacked::dispatch_mul_dir<softfloat::round_mode::rd>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U mul_ru(U a, U b) noexcept {
    return detail::unpacked::dispatch_mul_dir<softfloat::round_mode::ru>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U fma_rz(U a, U b, U c) noexcept {
    return detail::unpacked::dispatch_fma_dir<softfloat::round_mode::rz>(a, b, c);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U fma_rd(U a, U b, U c) noexcept {
    return detail::unpacked::dispatch_fma_dir<softfloat::round_mode::rd>(a, b, c);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U fma_ru(U a, U b, U c) noexcept {
    return detail::unpacked::dispatch_fma_dir<softfloat::round_mode::ru>(a, b, c);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U div_rz(U a, U b) noexcept {
    return detail::unpacked::dispatch_div_dir<softfloat::round_mode::rz>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U div_rd(U a, U b) noexcept {
    return detail::unpacked::dispatch_div_dir<softfloat::round_mode::rd>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U div_ru(U a, U b) noexcept {
    return detail::unpacked::dispatch_div_dir<softfloat::round_mode::ru>(a, b);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U sqrt_rz(U a) noexcept {
    return detail::unpacked::dispatch_sqrt_dir<softfloat::round_mode::rz>(a);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U sqrt_rd(U a) noexcept {
    return detail::unpacked::dispatch_sqrt_dir<softfloat::round_mode::rd>(a);
}

template <ufp64_like U>
    requires(U::mode != ufp64_mode::fast)
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE U sqrt_ru(U a) noexcept {
    return detail::unpacked::dispatch_sqrt_dir<softfloat::round_mode::ru>(a);
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_UFP64_DIRECTED_CUH
