#ifndef FP64_EMU_DETAIL_MATH_KERNELS_CUH
#define FP64_EMU_DETAIL_MATH_KERNELS_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/math/tables.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/ufp64.cuh>

#include <cstdint>
#include <type_traits>

namespace fp64_emu::detail::math {

// --- 61-bit branch-free ufp64_fast wrappers and single-round finish<T> ---

template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast to_fast(T x) noexcept {
    return ufp64_fast::from_raw(x.m, x.exp);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fast_add(ufp64_fast a, ufp64_fast b) noexcept {
    return detail::unpacked::add_fast(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fast_sub(ufp64_fast a, ufp64_fast b) noexcept {
    return detail::unpacked::add_fast(a, -b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fast_mul(ufp64_fast a, ufp64_fast b) noexcept {
    return detail::unpacked::mul_fast(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fast_sqr(ufp64_fast a) noexcept {
    return detail::unpacked::sqr_fast(a);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
fast_fma(ufp64_fast a, ufp64_fast b, ufp64_fast c) noexcept {
    return detail::unpacked::fma_fast(a, b, c);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fast_rcp(ufp64_fast a) noexcept {
    return detail::unpacked::rcp_fast(a);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fast_div(ufp64_fast a, ufp64_fast b) noexcept {
    return detail::unpacked::div_fast(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fast_sqrt(ufp64_fast a) noexcept {
    return detail::unpacked::sqrt_fast(a);
}

// Exponent shift keeping full FP32 exponent range until finish<T> rounds once to binary64.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fast_ldexp(ufp64_fast x, int n) noexcept {
    return ufp64_fast::from_raw(x.m, __fadd_rn(x.exp, static_cast<float>(n)));
}

// Bit-exact non-overlapping TwoSum (s + e == a + b with |e| <= 2^-59 * |s|) for finite ufp64_fast.
FP64_EMU_DEVICE void
two_sum_fast(ufp64_fast a, ufp64_fast b, ufp64_fast& s, ufp64_fast& e) noexcept {
    const ufp64_fast zero = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (iszero(a)) {
        s = b;
        e = zero;
        return;
    }
    if (iszero(b)) {
        s = a;
        e = zero;
        return;
    }
    bool swap = (a.exp < b.exp);
    ufp64_fast x = swap ? b : a;
    ufp64_fast y = swap ? a : b;
    float df = __fsub_rn(x.exp, y.exp);
    if (!(df < 61.0f)) {
        s = x;
        e = y;
        return;
    }
    auto d = static_cast<uint32_t>(static_cast<int32_t>(df));
    if (d == 0u) {
        int64_t sum = x.m + y.m;
        bool wide = (static_cast<uint64_t>(sum) + (1ULL << 61)) >= (1ULL << 62);
        if (wide) {
            s = detail::unpacked::renorm(sum & ~1LL, x.exp, 3);
            e = ((sum & 1LL) != 0LL)
                    ? ufp64_fast::from_raw(detail::unpacked::kOne, __fsub_rn(x.exp, 60.0f))
                    : zero;
        } else {
            s = detail::unpacked::renorm(sum, x.exp, 3);
            e = zero;
        }
        return;
    }
    if (d == 1u && ((x.m ^ y.m) < 0LL)) {
        int64_t sum = (x.m << 1) + y.m;
        bool wide = (static_cast<uint64_t>(sum) + (1ULL << 61)) >= (1ULL << 62);
        if (wide) {
            s = detail::unpacked::renorm(sum & ~1LL, y.exp, 3);
            e = ((sum & 1LL) != 0LL)
                    ? ufp64_fast::from_raw(detail::unpacked::kOne, __fsub_rn(y.exp, 60.0f))
                    : zero;
        } else {
            s = detail::unpacked::renorm(sum, y.exp, 3);
            e = zero;
        }
        return;
    }
    int64_t y_hi = ptx::shift_right_arith64(y.m, d);
    uint64_t rem_u = static_cast<uint64_t>(y.m) & ((1ULL << d) - 1ULL);
    int64_t sum = x.m + y_hi;
    bool wide = (static_cast<uint64_t>(sum) + (1ULL << 61)) >= (1ULL << 62);
    uint64_t rem_all = rem_u;
    int64_t hi_top = sum;
    if (wide) {
        rem_all |= (static_cast<uint64_t>(sum & 1LL) << d);
        hi_top = sum & ~1LL;
    }
    s = detail::unpacked::renorm(hi_top, x.exp, 3);
    e = (rem_all == 0ULL) ? zero
                          : detail::unpacked::renorm(static_cast<int64_t>(rem_all), y.exp, 3);
}

// Exact 122-bit product split into (hi, lo) using one 4-IMAD mul_exact (no FMA).
FP64_EMU_DEVICE void
exact_mul_pair(ufp64_fast a, ufp64_fast b, ufp64_fast& hi, ufp64_fast& lo) noexcept {
    ptx::product p = ptx::mul_exact(a.m, b.m);
    uint32_t top_hi = ptx::high_u32(p.top);
    auto top_lo = static_cast<uint32_t>(p.top);
    bool big = (top_hi + 0x02000000u) >= 0x04000000u;
    uint32_t sh = big ? 3u : 4u;
    uint32_t lo_w = ptx::funnel_shl(p.mid, top_lo, sh);
    int64_t hi_m = ptx::pack_i64_lo_hi(lo_w, ptx::funnel_shl(top_lo, top_hi, sh));
    float e_hi = __fadd_rn(a.exp, b.exp);
    if (big) e_hi = __fadd_rn(e_hi, 1.0f);
    hi = detail::unpacked::renorm(hi_m, e_hi, 3);
    uint32_t r_hi = ptx::funnel_shl(p.low, p.mid, sh);
    uint32_t r_lo = p.low << sh;
    uint64_t rem64 = (static_cast<uint64_t>(r_hi) << 32) | r_lo;
    if (rem64 == 0ULL) {
        lo = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    } else {
        int lz = ptx::clz64(rem64);
        uint64_t m_lo = (lz >= 3) ? (rem64 << (lz - 3)) : (rem64 >> (3 - lz));
        lo = ufp64_fast::from_raw(
            static_cast<int64_t>(m_lo), __fsub_rn(e_hi, ptx::small_to_float(61 + lz))
        );
    }
}

template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE T finish(ufp64_fast v) noexcept {
    if constexpr (std::is_same_v<T, ufp64_fast>) {
        return v;
    } else {
        if (FP64_EMU_LIKELY(v.exp > -1022.0f && v.exp < 1023.0f)) {
            int64_t s64 = v.m >> 63;
            auto su = static_cast<uint64_t>(s64);
            auto mag = static_cast<uint64_t>((v.m ^ s64) - s64);
            if (FP64_EMU_UNLIKELY(mag == 0ULL)) {
                return T::from_raw(
                    (s64 != 0LL) ? -detail::unpacked::kOne : detail::unpacked::kOne,
                    -detail::unpacked::kInf
                );
            }
            float e = v.exp;
            if (FP64_EMU_UNLIKELY(mag < (1ULL << 60))) {
                int sh = ptx::clz64(mag) - 3;
                mag <<= sh;
                e = __fsub_rn(e, ptx::small_to_float(sh));
            }
            uint64_t rounded = (mag + 0x7FULL + ((mag >> 8) & 1ULL)) & ~0xFFULL;
            if (FP64_EMU_UNLIKELY(rounded >= (1ULL << 61))) {
                rounded >>= 1;
                e = __fadd_rn(e, 1.0f);
            }
            if (FP64_EMU_LIKELY(e >= -1022.0f && e <= 1023.0f)) {
                return T::from_raw(static_cast<int64_t>((rounded ^ su) - su), e);
            }
        }
        return T{v};
    }
}

// --- Q62/Q61 signed 64-bit fixed-point arithmetic (3 IMAD.WIDE.S32 per multiply) ---

FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t mul_q62_pre(int64_t a, int32_t b0, int32_t b1) noexcept {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    int64_t mid;
    int64_t hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(b1));
    return static_cast<int64_t>(
        (static_cast<uint64_t>(hi) << 2) + static_cast<uint64_t>(mid >> 30)
    );
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t mul_q62(int64_t a, int64_t b) noexcept {
    return mul_q62_pre(a, static_cast<int32_t>(b), static_cast<int32_t>((b + 0x80000000LL) >> 32));
}

template <int N>
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t
eval_horner_q62(int64_t x, const int64_t (&c)[N]) noexcept {
    auto x0 = static_cast<int32_t>(x);
    auto x1 = static_cast<int32_t>((x + 0x80000000LL) >> 32);
    int64_t acc = c[N - 1];
    FP64_EMU_UNROLL
    for (int i = N - 2; i >= 0; --i) {
        acc = mul_q62_pre(acc, x0, x1) + c[i];
    }
    return acc;
}

template <int N>
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
eval_horner_fast(ufp64_fast x, const double (&c)[N]) noexcept {
    ufp64_fast acc = ufp64_fast{c[N - 1]};
    FP64_EMU_UNROLL
    for (int i = N - 2; i >= 0; --i) {
        acc = fast_fma(acc, x, ufp64_fast{c[i]});
    }
    return acc;
}

// Converts finite |x| < 1 to signed Q62. Guards -kInf before float->int conversion.
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t to_q62_unit(ufp64_fast x) noexcept {
    if (!(x.exp > -64.0f)) return 0LL;
    auto rsh = static_cast<uint32_t>(-1 - static_cast<int32_t>(x.exp));
    return ptx::shift_right_arith64(static_cast<int64_t>(static_cast<uint64_t>(x.m) << 1), rsh);
}

// Converts finite x with x.exp <= 20 to x * 2^62 (mod 2^64).
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t to_q62_unsigned(ufp64_fast x) noexcept {
    if (!(x.exp > -64.0f)) return 0ULL;
    int32_t sh = static_cast<int32_t>(x.exp) + 2;
    if (sh >= 0) return static_cast<uint64_t>(x.m) << static_cast<uint32_t>(sh);
    return static_cast<uint64_t>(ptx::shift_right_arith64(x.m, static_cast<uint32_t>(-sh)));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
from_q62(int64_t raw, float exp_bias = 0.0f) noexcept {
    return detail::unpacked::renorm(raw, exp_bias, 1);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
from_q61(int64_t raw, float exp_bias = 0.0f) noexcept {
    return detail::unpacked::renorm(raw, exp_bias, 2);
}

// --- Shared range-reduction and evaluation kernels ---

struct exp_parts {
    int64_t val_q61;
    int32_t k;
};

FP64_EMU_NODISCARD FP64_EMU_DEVICE exp_parts exp_eval_r_q62(int64_t r_q62, int32_t n) noexcept {
    int32_t k = n >> 6;
    auto j = static_cast<uint32_t>(n) & 63u;
    int64_t r2 = mul_q62(r_q62, r_q62);
    int64_t p = eval_horner_q62(r_q62, kExpTailQ62);
    int64_t poly_r = r_q62 + mul_q62(r2, p);
    int64_t tab = kExp2TabQ61[j];
    return {tab + mul_q62(tab, poly_r), k};
}

// Evaluates 2^k * exp(r) in Q61 for x + lo_q62 * 2^-62.
FP64_EMU_NODISCARD FP64_EMU_DEVICE exp_parts
exp_core_q61(ufp64_fast x, int64_t lo_q62, int32_t extra_k) noexcept {
    int32_t n = __float2int_rn(static_cast<float>(x) * 92.332482616893657f);
    auto ni = static_cast<int64_t>(n);
    uint64_t red = to_q62_unsigned(x) -
                   static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62) -
                   static_cast<uint64_t>((ni * kLn2_64Rem32) >> 32);
    exp_parts out = exp_eval_r_q62(static_cast<int64_t>(red) + lo_q62, n);
    out.k += extra_k;
    return out;
}

// Computes expm1(xf) in ufp64_fast for finite |xf| < 22.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast expm1_core_fast(ufp64_fast xf) noexcept {
    if (xf.exp < -4.0f) {
        int64_t p = eval_horner_q62(to_q62_unit(xf), kExpm1TailQ62);
        return fast_fma(fast_sqr(xf), from_q62(p), xf);
    }
    exp_parts ep = exp_core_q61(xf, 0LL, 0);
    if (ep.k >= 0) {
        return from_q61(ep.val_q61 - (kQ61One >> ep.k), ptx::small_to_float(ep.k));
    }
    return from_q61((ep.val_q61 >> (-ep.k)) - kQ61One, 0.0f);
}

enum class log_base {
    natural,
    base2,
    base10,
};

// Evaluates ln/log2/log10 of positive finite xf using a 65-entry table with zero divisions.
template <log_base Base>
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast log_core_fast(ufp64_fast xf) noexcept {
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(xf, neg, mag, e);
    auto idx = ((static_cast<uint32_t>(mag >> 53) & 0x7Fu) + 1u) >> 1;

    // Exact Sterbenz path around 1.0 keeps full 61-bit relative accuracy on small |x - 1|.
    if ((e == 0 && idx <= 1u) || (e == -1 && idx >= 63u)) {
        ufp64_fast u = fast_sub(xf, ufp64_fast{1.0});
        int64_t p = eval_horner_q62(to_q62_unit(u), kLog1pTailQ62);
        ufp64_fast ln_val = fast_fma(fast_sqr(u), from_q62(p), u);
        if constexpr (Base == log_base::natural) {
            return ln_val;
        } else if constexpr (Base == log_base::base2) {
            return fast_mul(ln_val, from_q61(kInvLn2Q61));
        } else {
            return fast_mul(ln_val, from_q62(kLog10EQ62));
        }
    }

    auto rj = static_cast<uint64_t>(kInvCenterQ62[idx]);
    uint64_t prod_lo = mag * rj;
    uint64_t prod_hi = __umul64hi(mag, rj);
    auto u_q62 =
        static_cast<int64_t>(((prod_hi << 4) | (prod_lo >> 60)) - static_cast<uint64_t>(kQ62One));
    int64_t p = eval_horner_q62(u_q62, kLogTailQ62);
    auto v = static_cast<int64_t>(static_cast<uint64_t>(u_q62) << 6);
    int64_t ln1p_u = u_q62 + (mul_q62(mul_q62(v, v), p) >> 12);

    if constexpr (Base == log_base::natural) {
        if (e == 0) return from_q62(kLnCenterQ62[idx] + ln1p_u);
        if (e == -1) return from_q62((kLnCenterQ62[idx] - kLn2Q62) + ln1p_u);
        return fast_fma(ufp64_fast{e}, from_q62(kLn2Q62), from_q62(kLnCenterQ62[idx] + ln1p_u));
    } else if constexpr (Base == log_base::base2) {
        int64_t l2u =
            mul_q62(static_cast<int64_t>(static_cast<uint64_t>(ln1p_u) << 6), kInvLn2Q61) >> 5;
        if (e == 0) return from_q62(kLog2CenterQ62[idx] + l2u);
        if (e == -1) return from_q62((kLog2CenterQ62[idx] - kQ62One) + l2u);
        return fast_add(ufp64_fast{e}, from_q62(kLog2CenterQ62[idx] + l2u));
    } else {
        int64_t l10u =
            mul_q62(static_cast<int64_t>(static_cast<uint64_t>(ln1p_u) << 6), kLog10EQ62) >> 6;
        if (e == 0) return from_q62(kLog10CenterQ62[idx] + l10u);
        if (e == -1) return from_q62((kLog10CenterQ62[idx] - kLog10_2Q62) + l10u);
        return fast_fma(
            ufp64_fast{e}, from_q62(kLog10_2Q62), from_q62(kLog10CenterQ62[idx] + l10u)
        );
    }
}

struct double_double_pair {
    ufp64_fast hi;
    ufp64_fast lo;
};

// Cold ~100-bit Sterbenz log2(x) path for |x - 1| < 0.0235, keeping pow hot path compact.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE double_double_pair
log2_dd_near1(ufp64_fast xf) noexcept {
    ufp64_fast u_hi = fast_sub(xf, ufp64_fast{1.0});
    ufp64_fast z_hi;
    ufp64_fast z_lo;
    exact_mul_pair(u_hi, u_hi, z_hi, z_lo);

    ufp64_fast c3_hi = ufp64_fast{0x1.5555555555555p-2};
    ufp64_fast c3_lo = ufp64_fast{0x1.5555555555555p-56};
    ufp64_fast u3_hi;
    ufp64_fast u3_lo;
    exact_mul_pair(u_hi, z_hi, u3_hi, u3_lo);
    u3_lo = fast_fma(u_hi, z_lo, u3_lo);
    ufp64_fast t3_hi;
    ufp64_fast t3_lo;
    exact_mul_pair(c3_hi, u3_hi, t3_hi, t3_lo);
    t3_lo = fast_fma(c3_hi, u3_lo, fast_fma(c3_lo, u3_hi, t3_lo));

    ufp64_fast tail_q = from_q62(eval_horner_q62(to_q62_unit(u_hi), kLogPowTailQ62));
    ufp64_fast u5_tail = fast_mul(fast_mul(z_hi, u3_hi), tail_q);
    ufp64_fast h_hi = fast_ldexp(z_hi, -1);
    ufp64_fast h_lo = fast_ldexp(z_lo, -1);
    ufp64_fast q_hi = fast_ldexp(fast_sqr(z_hi), -2);

    ufp64_fast s1_hi;
    ufp64_fast s1_e;
    two_sum_fast(u_hi, -h_hi, s1_hi, s1_e);
    ufp64_fast s2_hi;
    ufp64_fast s2_e;
    two_sum_fast(s1_hi, t3_hi, s2_hi, s2_e);
    ufp64_fast ln_hi;
    ufp64_fast ln_e;
    two_sum_fast(s2_hi, -q_hi, ln_hi, ln_e);
    ufp64_fast ln_lo =
        fast_add(fast_add(fast_add(s1_e, s2_e), ln_e), fast_add(-h_lo, fast_add(t3_lo, u5_tail)));

    ufp64_fast inv_ln2_hi = ufp64_fast{0x1.71547652b82fep+0};
    ufp64_fast inv_ln2_lo = ufp64_fast{0x1.777d0ffda0d24p-56};
    ufp64_fast p_hi;
    ufp64_fast p_lo;
    exact_mul_pair(ln_hi, inv_ln2_hi, p_hi, p_lo);
    p_lo = fast_fma(ln_hi, inv_ln2_lo, fast_fma(ln_lo, inv_ln2_hi, p_lo));
    ufp64_fast l_hi;
    ufp64_fast l_lo;
    two_sum_fast(p_hi, p_lo, l_hi, l_lo);
    return {l_hi, l_lo};
}

// ~80-bit division-free Q62+Q30 log2(x) for positive finite x, powering pow(x, y) to <= 1 ULP.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair log2_dd_fast(ufp64_fast xf) noexcept {
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(xf, neg, mag, e);
    auto idx = ((static_cast<uint32_t>(mag >> 53) & 0x7Fu) + 1u) >> 1;
    if (FP64_EMU_UNLIKELY((e == 0 && idx <= 1u) || (e == -1 && idx >= 63u))) {
        return log2_dd_near1(xf);
    }

    auto rj = static_cast<uint64_t>(kInvCenterQ62[idx]);
    uint64_t prod_lo = mag * rj;
    uint64_t prod_hi = __umul64hi(mag, rj);
    auto u_q62 =
        static_cast<int64_t>(((prod_hi << 4) | (prod_lo >> 60)) - static_cast<uint64_t>(kQ62One));
    auto u_rem30 = static_cast<int64_t>((prod_lo >> 30) & 0x3FFFFFFFULL);
    auto v = static_cast<int64_t>((static_cast<uint64_t>(u_q62) << 6) | (u_rem30 >> 24));
    int64_t p_q62 = eval_horner_q62(u_q62, kLogTailQ62);
    int64_t t74 = mul_q62(mul_q62(v, v), p_q62);
    int64_t ln_hi = u_q62 + (t74 >> 12);
    int64_t ln_lo = u_rem30 + ((t74 & 0xFFFLL) << 18);

    __int128 prod = static_cast<__int128>(ln_hi) * kInvLn2Q61;
    auto l2u_hi = static_cast<int64_t>(prod >> 61);
    int64_t l2u_lo = static_cast<int64_t>((static_cast<uint64_t>(prod) >> 31) & 0x3FFFFFFFULL) +
                     static_cast<int64_t>((static_cast<__int128>(ln_hi) * kInvLn2Rem31) >> 62) +
                     static_cast<int64_t>((static_cast<__int128>(ln_lo) * kInvLn2Q61) >> 61);

    int64_t frac_lo = static_cast<int64_t>(kLog2CenterLowQ30[idx]) + l2u_lo;
    int64_t frac_hi = kLog2CenterQ62[idx] + l2u_hi + (frac_lo >> 30);
    frac_lo &= 0x3FFFFFFFLL;

    int64_t l_hi_q50 = static_cast<int64_t>(static_cast<uint64_t>(static_cast<int64_t>(e)) << 50) +
                       (frac_hi >> 12);
    int64_t l_lo_q92 = ((frac_hi & 0xFFFLL) << 30) + frac_lo;
    return {
        detail::unpacked::renorm(l_hi_q50, 0.0f, 13), detail::unpacked::renorm(l_lo_q92, -30.0f, 1)
    };
}

// 0 = non-integer, 1 = odd integer, 2 = even integer (for finite y).
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE int int_parity(T y) noexcept {
    if (isnan(y) || isinf(y)) return 0;
    if (trunc(y) != y) return 0;
    T hy = ldexp(y, -1);
    return (trunc(hy) == hy) ? 2 : 1;
}

// --- Trigonometric range reduction (by value, zero local-memory spills) ---

struct trig_reduction {
    int64_t r_q62;
    ufp64_fast r_small;
    ufp64_fast y_small;
    uint32_t q;
    bool is_small;
    bool neg_x;
};

// Fixed-shift-190 Payne-Hanek range reduction for |x| >= 2^20, covering up to DBL_MAX.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE trig_reduction payne_hanek(ufp64_fast x_abs) noexcept {
    static constexpr uint64_t kTwoOverPi[21] = {
        0x0000000000000000ULL, 0xa2f9836e4e441529ULL, 0xfc2757d1f534ddc0ULL, 0xdb6295993c439041ULL,
        0xfe5163abdebbc561ULL, 0xb7246e3a424dd2e0ULL, 0x06492eea09d1921cULL, 0xfe1deb1cb129a73eULL,
        0xe88235f52ebb4484ULL, 0xe99c7026b45f7e41ULL, 0x3991d639835339f4ULL, 0x9c845f8bbdf9283bULL,
        0x1ff897ffde05980fULL, 0xef2f118b5a0a6d1fULL, 0x6d367ecf27cb09b7ULL, 0x4f463f669e5fea2dULL,
        0x7527bac7ebe5f17bULL, 0x3d0739f78a5292eaULL, 0x6bfb5fb11f8d5d08ULL, 0x56033046fc7b6babULL,
        0xf0cfbc209af4361dULL,
    };

    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x_abs, neg, mag, e);
    uint64_t sig = mag >> 7;
    if (sig >= (1ULL << 54)) {
        sig >>= 1;
        ++e;
    } else if (sig >= (1ULL << 53)) {
        // Keep exact 53-bit significand when coming from ufp64/ufp64_pure.
        sig >>= 1;
    }

    int32_t start = e + 10;
    int32_t widx = start >> 6;
    auto boff = static_cast<uint32_t>(start & 63);
    uint64_t c0 = kTwoOverPi[widx];
    uint64_t c1 = kTwoOverPi[widx + 1];
    uint64_t c2 = kTwoOverPi[widx + 2];
    if (boff != 0u) {
        uint64_t c3 = kTwoOverPi[widx + 3];
        uint32_t rsh = 64u - boff;
        c0 = (c0 << boff) | (c1 >> rsh);
        c1 = (c1 << boff) | (c2 >> rsh);
        c2 = (c2 << boff) | (c3 >> rsh);
    }

    uint64_t p0 = sig * c2;
    uint64_t carry = __umul64hi(sig, c2);
    uint64_t m1 = sig * c1;
    uint64_t h1 = __umul64hi(sig, c1);
    uint64_t p1 = m1 + carry;
    carry = h1 + static_cast<uint64_t>(p1 < m1);
    uint64_t p2 = sig * c0 + carry;

    auto q = static_cast<uint32_t>(p2 >> 62) & 3u;
    uint64_t f2 = p2 & ((1ULL << 62) - 1ULL);
    uint64_t f1 = p1;
    uint64_t f0 = p0;
    bool neg_r = false;
    if ((f2 & (1ULL << 61)) != 0ULL) {
        q = (q + 1u) & 3u;
        neg_r = true;
        auto b0 = static_cast<uint64_t>(f0 != 0ULL);
        f0 = 0ULL - f0;
        uint64_t t = f1 + b0;
        auto b1 = static_cast<uint64_t>(t != 0ULL);
        f1 = 0ULL - t;
        f2 = (0ULL - (f2 + b1)) & ((1ULL << 62) - 1ULL);
    }

    trig_reduction out{};
    out.q = q;
    out.neg_x = false;
    if ((f2 | f1 | f0) == 0ULL) {
        out.r_q62 = 0LL;
        out.r_small = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        out.y_small = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        out.is_small = true;
        return out;
    }

    uint64_t hi64 = 0ULL;
    uint64_t lo64 = 0ULL;
    int32_t exp_f = 0;
    if (f2 != 0ULL) {
        int lz = ptx::clz64(f2);
        if (lz > 0) {
            hi64 = (f2 << lz) | (f1 >> (64 - lz));
            lo64 = (f1 << lz) | (f0 >> (64 - lz));
        } else {
            hi64 = f2;
            lo64 = f1;
        }
        exp_f = 1 - lz;
    } else if (f1 != 0ULL) {
        int lz = ptx::clz64(f1);
        if (lz > 0) {
            hi64 = (f1 << lz) | (f0 >> (64 - lz));
            lo64 = f0 << lz;
        } else {
            hi64 = f1;
            lo64 = f0;
        }
        exp_f = -63 - lz;
    } else {
        int lz = ptx::clz64(f0);
        hi64 = f0 << lz;
        lo64 = 0ULL;
        exp_f = -127 - lz;
    }

    uint64_t top61 = hi64 >> 3;
    ufp64_fast f_hi = ufp64_fast::from_raw(
        static_cast<int64_t>(neg_r ? (0ULL - top61) : top61), ptx::small_to_float(exp_f)
    );
    uint64_t rem64 = ((hi64 & 7ULL) << 61) | (lo64 >> 3);
    ufp64_fast f_lo = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (rem64 != 0ULL) {
        int lz2 = ptx::clz64(rem64);
        uint64_t flo_m = (lz2 >= 3) ? (rem64 << (lz2 - 3)) : (rem64 >> (3 - lz2));
        f_lo = ufp64_fast::from_raw(
            static_cast<int64_t>(neg_r ? (0ULL - flo_m) : flo_m),
            ptx::small_to_float(exp_f - 61 - lz2)
        );
    }

    ufp64_fast pio2_hi = ufp64_fast{0x1.921fb54442d18p+0};
    ufp64_fast pio2_lo = ufp64_fast{0x1.1a62633145c07p-54};
    ufp64_fast r_hi;
    ufp64_fast r_e;
    exact_mul_pair(f_hi, pio2_hi, r_hi, r_e);
    ufp64_fast r_lo = fast_add(r_e, fast_fma(f_hi, pio2_lo, fast_mul(f_lo, pio2_hi)));
    ufp64_fast r{};
    ufp64_fast y{};
    two_sum_fast(r_hi, r_lo, r, y);
    out.r_small = r;
    out.y_small = y;
    out.is_small = (r.exp < -6.0f);
    out.r_q62 = out.is_small ? 0LL : to_q62_unit(r);
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE trig_reduction trig_reduce_fast(ufp64_fast xf) noexcept {
    if (FP64_EMU_LIKELY(xf.exp < 20.0f)) {
        int32_t k = __float2int_rn(static_cast<float>(xf) * 0.63661977236758138f);
        auto ki = static_cast<int64_t>(k);
        auto r_q62 = static_cast<int64_t>(
            to_q62_unsigned(xf) - static_cast<uint64_t>(ki) * static_cast<uint64_t>(kHalfPiQ62) -
            static_cast<uint64_t>((ki * kHalfPiRem32) >> 32)
        );
        int64_t ar = (r_q62 < 0LL) ? -r_q62 : r_q62;
        if (FP64_EMU_LIKELY(ar >= (1LL << 58))) {
            return {r_q62, {}, {}, static_cast<uint32_t>(k) & 3u, false, false};
        }
        // Near k*pi/2 cancellation (|r| < 1/16): exact 4-part Cody-Waite in ufp64_fast.
        ufp64_fast kf = ufp64_fast{k};
        ufp64_fast r1 = fast_fma(kf, ufp64_fast{-0x1.921fb40000000p+0}, xf);
        ufp64_fast r2 = fast_fma(kf, ufp64_fast{-0x1.4442d00000000p-24}, r1);
        ufp64_fast r3 = fast_fma(kf, ufp64_fast{-0x1.8469880000000p-48}, r2);
        ufp64_fast neg_p4 = ufp64_fast{-0x1.8cc51701b839ap-72};
        ufp64_fast r = fast_fma(kf, neg_p4, r3);
        ufp64_fast y = fast_fma(kf, neg_p4, fast_sub(r3, r));
        return {0LL, r, y, static_cast<uint32_t>(k) & 3u, true, false};
    }
    trig_reduction out = payne_hanek(abs(xf));
    out.neg_x = (xf.m < 0LL);
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast eval_sin_q62(int64_t r, int64_t z) noexcept {
    int64_t p = eval_horner_q62(z, kSinTailQ62);
    return from_q62(r + mul_q62(mul_q62(r, z), p));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast eval_cos_q62(int64_t z) noexcept {
    int64_t p = eval_horner_q62(z, kCosTailQ62);
    return from_q62(kQ62One - (z >> 1) + mul_q62(mul_q62(z, z), p));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast eval_sin_small(ufp64_fast r, ufp64_fast y) noexcept {
    ufp64_fast z = fast_sqr(r);
    int64_t p = eval_horner_q62(to_q62_unit(z), kSinTailQ62);
    return fast_add(r, fast_add(y, fast_mul(fast_mul(r, z), from_q62(p))));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast eval_cos_small(ufp64_fast r) noexcept {
    int64_t z = to_q62_unit(fast_sqr(r));
    return eval_cos_q62(z);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast atan_pos_fast(ufp64_fast a) noexcept {
    if (a.exp > 60.0f) return from_q62(kAtanAnchorQ62[3]);

    int id = -1;
    ufp64_fast t;
    ufp64_fast one = ufp64_fast{1.0};
    if (a < ufp64_fast{0.4375}) {
        t = a;
    } else if (a < ufp64_fast{0.6875}) {
        id = 0;
        t = fast_div(fast_sub(a, ufp64_fast{0.5}), fast_add(one, fast_ldexp(a, -1)));
    } else if (a < ufp64_fast{1.1875}) {
        id = 1;
        t = fast_div(fast_sub(a, one), fast_add(a, one));
    } else if (a < ufp64_fast{2.4375}) {
        id = 2;
        t = fast_div(fast_sub(a, ufp64_fast{1.5}), fast_add(one, fast_add(a, fast_ldexp(a, -1))));
    } else {
        id = 3;
        t = fast_div(-one, a);
    }

    if (id < 0 && t.exp < -4.0f) {
        ufp64_fast z = fast_sqr(t);
        int64_t p = eval_horner_q62(to_q62_unit(z), kAtanPolyQ62);
        return fast_fma(fast_mul(t, z), from_q62(p), t);
    }
    int64_t tq = to_q62_unit(t);
    int64_t zq = mul_q62(tq, tq);
    int64_t p = eval_horner_q62(zq, kAtanPolyQ62);
    int64_t res_q = tq + mul_q62(mul_q62(tq, zq), p);
    if (id >= 0) res_q += kAtanAnchorQ62[id];
    return from_q62(res_q);
}

// Check whether 61-bit ufp64_fast `r` is safely outside the binary64 half-ULP midpoint band
// (normal range only). `margin` is in units of 2^-8 binary64 ULP (1/256 ULP).
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool cr_ziv_safe(ufp64_fast r, uint32_t margin = 32u) noexcept {
    if (!(r.exp > -1021.0f && r.exp < 1022.0f)) return false;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(r, neg, mag, e);
    if (e <= -1022 || e >= 1023 || mag == 0ULL) return false;
    if (margin >= 64u && (mag - (1ULL << 60)) <= (margin - 64u)) return false;
    uint32_t low8 = static_cast<uint32_t>(mag) & 0xFFu;
    return static_cast<uint32_t>((low8 - (0x80u - margin)) & 0xFFu) > (2u * margin);
}

// --- ~76-80-bit Q61+Q93 / DD Tier 1 kernels + Ziv rounding (20+ guard bits -> <0.02% warp miss)
// ---

// Converts finite x with x.exp <= 20 to (hi_q62, lo_q94) where lo_q94 is unsigned in [0, 2^32)
// and (hi_q62 * 2^32 + lo_q94) * 2^-94 == x (mod 4).
FP64_EMU_DEVICE void to_q94_parts(ufp64_fast x, uint64_t& hi_q62, uint32_t& lo_q94) noexcept {
    if (!(x.exp > -96.0f)) {
        hi_q62 = 0ULL;
        lo_q94 = 0u;
        return;
    }
    int32_t sh = static_cast<int32_t>(x.exp) + 2;
    if (sh >= 0) {
        hi_q62 = static_cast<uint64_t>(x.m) << static_cast<uint32_t>(sh);
        lo_q94 = 0u;
    } else if (sh > -64) {
        auto rsh = static_cast<uint32_t>(-sh);
        hi_q62 = static_cast<uint64_t>(ptx::shift_right_arith64(x.m, rsh));
        if (rsh >= 32u) {
            lo_q94 = static_cast<uint32_t>(static_cast<uint64_t>(x.m) >> (rsh - 32u));
        } else {
            lo_q94 = static_cast<uint32_t>(static_cast<uint64_t>(x.m) << (32u - rsh));
        }
    } else {
        auto rsh2 = static_cast<uint32_t>(-sh - 32);
        int64_t shifted = ptx::shift_right_arith64(x.m, rsh2);
        hi_q62 = (x.m < 0LL) ? ~0ULL : 0ULL;
        lo_q94 = static_cast<uint32_t>(shifted);
    }
}

// Exact ~92-bit multiply of two Q62+Q94 fixed-point numbers:
//   (a_hi + a_lo * 2^-32) * (b_hi + b_lo * 2^-32) * 2^-62.
FP64_EMU_DEVICE void mul_q62_q94(
    int64_t a_hi,
    int64_t a_lo,
    int64_t b_hi,
    int64_t b_lo,
    int64_t& out_hi,
    int64_t& out_lo
) noexcept {
    __int128 p = static_cast<__int128>(a_hi) * b_hi;
    auto hi = static_cast<int64_t>(p >> 62);
    auto lo = static_cast<int64_t>(static_cast<uint64_t>(p >> 30) & 0xFFFFFFFFULL);
    auto cross = static_cast<int64_t>(
        (static_cast<__int128>(a_hi) * b_lo + static_cast<__int128>(a_lo) * b_hi) >> 62
    );
    lo += cross;
    out_hi = hi + (lo >> 32);
    out_lo = static_cast<int64_t>(static_cast<uint32_t>(lo));
}

// Certified Ziv rounding of signed 96-bit fixed-point value:
//   val = (hi_q + lo_q * 2^-32) * 2^(exp_bias - 60)
// (so Q61 with scale 2^k passes exp_bias = k - 1; Q62 with scale 2^k passes exp_bias = k - 2).
// `margin32` is in units of 2^-32 binary64 ULP (half-ULP = 0x80000000u).
// When `AbsMargin == true`, `margin32` specifies the absolute Q94 error bound in f32 units at
// `lz == 3` (`mag_hi in [2^60, 2^61)`), and is automatically shifted by `lz - 3` so near-unit
// outputs avoid paying the worst-case small-argument Ziv margin.
template <typename T, bool AbsMargin = false>
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool try_finish_rne_q93(
    int64_t hi_q,
    int64_t lo_q,
    int32_t exp_bias,
    uint32_t margin32,
    T& out
) noexcept {
    hi_q += (lo_q >> 32);
    auto lo32 = static_cast<uint32_t>(lo_q);
    bool neg = (hi_q < 0LL);
    uint64_t mag_hi = 0ULL;
    if (neg) {
        uint32_t nlo = 0u - lo32;
        uint64_t borrow = (nlo != 0u) ? 1ULL : 0ULL;
        mag_hi = (0ULL - static_cast<uint64_t>(hi_q)) - borrow;
        lo32 = nlo;
    } else {
        mag_hi = static_cast<uint64_t>(hi_q);
    }
    if (FP64_EMU_UNLIKELY(mag_hi == 0ULL)) return false;

    int lz = ptx::clz64(mag_hi);
    int32_t e = exp_bias;
    uint64_t mag61 = 0ULL;
    uint32_t rem32 = 0u;
    if (lz < 3) {
        int rsh = 3 - lz;
        mag61 = mag_hi >> rsh;
        rem32 =
            static_cast<uint32_t>((mag_hi << (32 - rsh)) | (static_cast<uint64_t>(lo32) >> rsh));
        e += rsh;
        if constexpr (AbsMargin) {
            margin32 = (margin32 >> rsh) + 1u;
        }
    } else if (lz > 3) {
        int lsh = lz - 3;
        if (lsh >= 32) return false;
        mag61 = (mag_hi << lsh) | (static_cast<uint64_t>(lo32) >> (32 - lsh));
        rem32 = lo32 << lsh;
        e -= lsh;
        if constexpr (AbsMargin) {
            if (lsh >= 19) return false;
            margin32 <<= lsh;
        }
    } else {
        mag61 = mag_hi;
        rem32 = lo32;
    }
    if (FP64_EMU_UNLIKELY(e <= -1021 || e >= 1022)) return false;

    uint64_t q53 = mag61 >> 8;
    auto f32 = static_cast<uint32_t>(((mag61 & 0xFFULL) << 24) | (rem32 >> 8));
    // Guard binade boundary q53 == 2^52 against lower-binade midpoint crossing.
    if (FP64_EMU_UNLIKELY(q53 == (1ULL << 52) && f32 < margin32)) return false;
    if (FP64_EMU_UNLIKELY(
            static_cast<uint32_t>(f32 - (0x80000000u - margin32)) <= (2u * margin32)
        )) {
        return false;
    }
    if (f32 > 0x80000000u) {
        ++q53;
        if (FP64_EMU_UNLIKELY(q53 == (1ULL << 53))) {
            q53 >>= 1;
            ++e;
            if (FP64_EMU_UNLIKELY(e >= 1023)) return false;
        }
    }
    auto m_out = static_cast<int64_t>(q53 << 8);
    out = T::from_raw(neg ? -m_out : m_out, ptx::small_to_float(e));
    return true;
}

// Certified Ziv rounding of a double-double `ufp64_fast` pair `(hi, lo)` (error <= margin32 * 2^-32
// ULP).
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool
try_finish_rne_dd(ufp64_fast hi, ufp64_fast lo, uint32_t margin32, T& out) noexcept {
    if (FP64_EMU_UNLIKELY(!(hi.exp > -1021.0f && hi.exp < 1022.0f))) return false;
    bool neg_h = false;
    uint64_t mag_h = 0ULL;
    int32_t e_h = 0;
    detail::unpacked::normalize_60(hi, neg_h, mag_h, e_h);
    if (FP64_EMU_UNLIKELY(mag_h == 0ULL || e_h <= -1021 || e_h >= 1022)) return false;

    int64_t hi_s = neg_h ? -static_cast<int64_t>(mag_h) : static_cast<int64_t>(mag_h);
    int64_t lo_q32 = 0LL;
    if (!iszero(lo)) {
        if (FP64_EMU_UNLIKELY(!(lo.exp > -1100.0f && lo.exp < 1050.0f))) return false;
        int32_t rsh = (e_h - 32) - static_cast<int32_t>(lo.exp);
        if (FP64_EMU_UNLIKELY(rsh < 2)) {
            ufp64_fast s{};
            ufp64_fast e2{};
            two_sum_fast(hi, lo, s, e2);
            if (FP64_EMU_UNLIKELY(!(s.exp > -1021.0f && s.exp < 1022.0f))) return false;
            detail::unpacked::normalize_60(s, neg_h, mag_h, e_h);
            if (FP64_EMU_UNLIKELY(mag_h == 0ULL || e_h <= -1021 || e_h >= 1022)) return false;
            hi_s = neg_h ? -static_cast<int64_t>(mag_h) : static_cast<int64_t>(mag_h);
            if (iszero(e2)) {
                lo_q32 = 0LL;
            } else {
                rsh = (e_h - 32) - static_cast<int32_t>(e2.exp);
                if (FP64_EMU_UNLIKELY(rsh < 2)) return false;
                lo_q32 =
                    (rsh >= 63) ? 0LL : ptx::shift_right_arith64(e2.m, static_cast<uint32_t>(rsh));
            }
        } else {
            lo_q32 = (rsh >= 63) ? 0LL : ptx::shift_right_arith64(lo.m, static_cast<uint32_t>(rsh));
        }
    }
    return try_finish_rne_q93<T>(hi_s, lo_q32, e_h, margin32, out);
}

struct q93_result {
    int64_t hi;
    int64_t lo;
    int32_t exp_bias;
};

FP64_EMU_NODISCARD FP64_EMU_DEVICE float rcp_approx_f32(float x) noexcept {
    float r = 0.0f;
    asm("rcp.approx.ftz.f32 %0, %1;" : "=f"(r) : "f"(x));
    return r;
}

// Arithmetic right shift of signed 96-bit (hi:64b, lo:32b) by d >= 0 bits.
FP64_EMU_DEVICE void
shift_right_q93(int64_t hi, int64_t lo, uint32_t d, int64_t& out_hi, int64_t& out_lo) noexcept {
    hi += (lo >> 32);
    auto lo32 = static_cast<uint32_t>(lo);
    if (d == 0u) {
        out_hi = hi;
        out_lo = static_cast<int64_t>(lo32);
    } else if (d < 32u) {
        out_hi = ptx::shift_right_arith64(hi, d);
        out_lo = static_cast<int64_t>(
            static_cast<uint32_t>((static_cast<uint64_t>(hi) << (32u - d)) | (lo32 >> d))
        );
    } else if (d < 64u) {
        out_hi = ptx::shift_right_arith64(hi, d);
        out_lo = static_cast<int64_t>(static_cast<uint32_t>(ptx::shift_right_arith64(hi, d - 32u)));
    } else if (d < 96u) {
        out_hi = (hi < 0LL) ? -1LL : 0LL;
        out_lo = static_cast<int64_t>(static_cast<uint32_t>(ptx::shift_right_arith64(hi, d - 32u)));
    } else {
        out_hi = (hi < 0LL) ? -1LL : 0LL;
        out_lo = (hi < 0LL) ? 0xFFFFFFFFLL : 0LL;
    }
}

// Convert q93_result (|val| < 2) to signed Q62+Q94 (hi, lo).
FP64_EMU_DEVICE void q93_to_q94(q93_result r, int64_t& out_hi, int64_t& out_lo) noexcept {
    r.hi += (r.lo >> 32);
    auto lo32 = static_cast<uint32_t>(r.lo);
    int32_t sh = r.exp_bias + 2;
    if (sh > 0) {
        auto u = static_cast<uint32_t>(sh);
        out_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(r.hi) << u) | (static_cast<uint64_t>(lo32) >> (32u - u))
        );
        out_lo = static_cast<int64_t>(static_cast<uint32_t>(lo32 << u));
    } else {
        shift_right_q93(
            r.hi, static_cast<int64_t>(lo32), static_cast<uint32_t>(-sh), out_hi, out_lo
        );
    }
}

// Fast ~91-bit integer division (a_hi + a_lo*2^-32) / (b_hi + b_lo*2^-32) for b > 0.
// Returns q93_result directly compatible with try_finish_rne_q93 (Q60+Q92 scaled by 2^exp_bias).
FP64_EMU_NODISCARD FP64_EMU_DEVICE q93_result
div_q94(int64_t a_hi, int64_t a_lo, int64_t b_hi, int64_t b_lo) noexcept {
    a_hi += (a_lo >> 32);
    auto a_lo32 = static_cast<uint32_t>(a_lo);
    bool neg = (a_hi < 0LL);
    uint64_t mag_a_hi = 0ULL;
    uint32_t mag_a_lo = 0u;
    if (neg) {
        uint32_t nlo = 0u - a_lo32;
        uint64_t borrow = (nlo != 0u) ? 1ULL : 0ULL;
        mag_a_hi = (0ULL - static_cast<uint64_t>(a_hi)) - borrow;
        mag_a_lo = nlo;
    } else {
        mag_a_hi = static_cast<uint64_t>(a_hi);
        mag_a_lo = a_lo32;
    }
    b_hi += (b_lo >> 32);
    auto mag_b_hi = static_cast<uint64_t>(b_hi);
    auto mag_b_lo = static_cast<uint32_t>(b_lo);
    int extra_a = 0;
    if (FP64_EMU_UNLIKELY(mag_a_hi == 0ULL)) {
        if (mag_a_lo == 0u) return {0LL, 0LL, 0};
        mag_a_hi = static_cast<uint64_t>(mag_a_lo);
        mag_a_lo = 0u;
        extra_a = 32;
    }
    if (FP64_EMU_UNLIKELY(mag_b_hi == 0ULL)) return {0LL, 0LL, 0};

    int lz_a = ptx::clz64(mag_a_hi);
    int lz_b = ptx::clz64(mag_b_hi);
    uint64_t an_hi = mag_a_hi;
    uint32_t an_lo = mag_a_lo;
    if (lz_a > 0) {
        if (lz_a < 32) {
            an_hi = (mag_a_hi << lz_a) | (static_cast<uint64_t>(mag_a_lo) >> (32 - lz_a));
            an_lo = mag_a_lo << lz_a;
        } else {
            an_hi = (mag_a_hi << lz_a) | (static_cast<uint64_t>(mag_a_lo) << (lz_a - 32));
            an_lo = 0u;
        }
    }
    uint64_t bn_hi = mag_b_hi;
    uint32_t bn_lo = mag_b_lo;
    if (lz_b > 0) {
        if (lz_b < 32) {
            bn_hi = (mag_b_hi << lz_b) | (static_cast<uint64_t>(mag_b_lo) >> (32 - lz_b));
            bn_lo = mag_b_lo << lz_b;
        } else {
            bn_hi = (mag_b_hi << lz_b) | (static_cast<uint64_t>(mag_b_lo) << (lz_b - 32));
            bn_lo = 0u;
        }
    }

    auto bn_top = static_cast<uint32_t>(bn_hi >> 40);
    float rf = rcp_approx_f32(__uint2float_rn(bn_top));
    uint64_t r = static_cast<uint64_t>(__float2uint_rn(rf * 0x1p+54f)) << 32;
    if (r > (1ULL << 63)) r = (1ULL << 63);
    uint64_t p1 = __umul64hi(bn_hi, r);
    r = static_cast<uint64_t>((static_cast<__uint128_t>(r) * ((1ULL << 63) - p1)) >> 62);
    uint64_t p2 = __umul64hi(bn_hi, r);
    r = static_cast<uint64_t>((static_cast<__uint128_t>(r) * ((1ULL << 63) - p2)) >> 62);

    uint64_t q0 = __umul64hi(an_hi, r) >> 2;
    __int128 diff_hi = static_cast<__int128>(static_cast<__uint128_t>(an_hi) << 60) -
                       static_cast<__int128>(static_cast<__uint128_t>(q0) * bn_hi);
    __int128 diff_all = (diff_hi << 32) +
                        static_cast<__int128>(static_cast<__uint128_t>(an_lo) << 60) -
                        static_cast<__int128>(static_cast<__uint128_t>(q0) * bn_lo);
    auto rem_s = static_cast<int64_t>(diff_all >> 36);
    auto q_lo =
        static_cast<int64_t>((static_cast<__int128>(rem_s) * static_cast<__int128>(r)) >> 90);
    int64_t q_hi = static_cast<int64_t>(q0) + (q_lo >> 32);
    auto q_lo32 = static_cast<uint32_t>(q_lo);
    if (neg) {
        uint32_t nlo = 0u - q_lo32;
        int64_t borrow = (nlo != 0u) ? 1LL : 0LL;
        q_hi = -q_hi - borrow;
        q_lo32 = nlo;
    }
    return {q_hi, static_cast<int64_t>(q_lo32), lz_b - (lz_a + extra_a)};
}

// Unified zero-divergence ~83-bit (e^|x| +- e^-|x|) / 2 in Q61+Q93 for 0 <= ax <= 710.48.
// When sub_mode == false, computes cosh(ax) across all |x| (zero cancellation, rel <= 2^-83).
// When sub_mode == true, computes sinh(ax) for ax >= 1.0 (rel <= 2^-82.6).
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE q93_result
exp_pair_q93(ufp64_fast ax, bool sub_mode) noexcept {
    int32_t n = __float2int_rn(static_cast<float>(ax) * 92.332482616893657f);
    auto ni = static_cast<int64_t>(n);
    uint64_t x_hi = 0ULL;
    uint32_t x_lo = 0u;
    to_q94_parts(ax, x_hi, x_lo);
    int64_t diff_lo = static_cast<int64_t>(x_lo) - ni * kLn2_64Rem32 - ((ni * kLn2_64Rem64) >> 32);
    int64_t r_hi =
        static_cast<int64_t>(x_hi - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62)) +
        (diff_lo >> 32);
    auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));

    __int128 h2_q94 =
        ((static_cast<__int128>(r_hi) * r_hi) >> 31) + ((static_cast<__int128>(r_hi) * r_lo) >> 62);
    auto v = static_cast<int64_t>(
        (static_cast<uint64_t>(r_hi) << 7) | ((static_cast<uint64_t>(r_lo) >> 25) & 0x7FULL)
    );
    int64_t v2_q76 = mul_q62(v, v);
    int64_t v3_q83 = mul_q62(v2_q76, v);
    int64_t v4_q90 = mul_q62(v2_q76, v2_q76);
    int64_t z_q62 = v2_q76 >> 14;

    // E_odd(r) = r + r^3 * (1/6 + z*(1/120 + z/5040)) (r^9/9! = 2^-86.2)
    int64_t p_odd = mul_q62(kSinh32TailQ62[2], z_q62) + kSinh32TailQ62[1];
    p_odd = mul_q62(p_odd, z_q62) + kSinh32TailQ62[0];
    int64_t t_odd_q83 = mul_q62(v3_q83, p_odd);

    // E_even(r) = r^2/2 + r^4 * (1/24 + z*(1/720 + z/40320)) (r^10/10! = 2^-97.1)
    int64_t p_ev = mul_q62(kCosh32TailQ62[2], z_q62) + kCosh32TailQ62[1];
    p_ev = mul_q62(p_ev, z_q62) + kCosh32TailQ62[0];
    int64_t t_ev_q90 = mul_q62(v4_q90, p_ev);

    __int128 ev_q94 = h2_q94 + (static_cast<__int128>(t_ev_q90) << 4);
    __int128 odd_q94 = (static_cast<__int128>(r_hi) << 32) + static_cast<__int128>(r_lo) +
                       (static_cast<__int128>(t_odd_q83) << 11);
    __int128 pp = ev_q94 + odd_q94;
    __int128 pm = ev_q94 - odd_q94;
    auto pp_hi = static_cast<int64_t>(pp >> 32);
    auto pp_lo = static_cast<int64_t>(static_cast<uint64_t>(pp) & 0xFFFFFFFFULL);
    auto pm_hi = static_cast<int64_t>(pm >> 32);
    auto pm_lo = static_cast<int64_t>(static_cast<uint64_t>(pm) & 0xFFFFFFFFULL);

    int32_t kp = n >> 6;
    auto jp = static_cast<uint32_t>(n) & 63u;
    int32_t mn = -n;
    int32_t kn = mn >> 6;
    auto jn = static_cast<uint32_t>(mn) & 63u;

    int64_t th_p = kExp2TabQ61[jp];
    auto tl_p = static_cast<int64_t>(kExp2TabLo32[jp]);
    __int128 tp = static_cast<__int128>(th_p) * pp_hi;
    int64_t pos_lo =
        tl_p + static_cast<int64_t>((static_cast<uint64_t>(tp) >> 30) & 0xFFFFFFFFULL) +
        static_cast<int64_t>(
            (static_cast<__int128>(th_p) * pp_lo + static_cast<__int128>(tl_p) * pp_hi) >> 62
        );
    int64_t pos_hi = th_p + static_cast<int64_t>(tp >> 62) + (pos_lo >> 32);
    pos_lo = static_cast<int64_t>(static_cast<uint32_t>(pos_lo));

    int32_t d = kp - kn;
    if (d >= 95) {
        return {pos_hi, pos_lo, kp - 2};
    }
    int64_t th_n = kExp2TabQ61[jn];
    auto tl_n = static_cast<int64_t>(kExp2TabLo32[jn]);
    __int128 tn = static_cast<__int128>(th_n) * pm_hi;
    int64_t neg_lo =
        tl_n + static_cast<int64_t>((static_cast<uint64_t>(tn) >> 30) & 0xFFFFFFFFULL) +
        static_cast<int64_t>(
            (static_cast<__int128>(th_n) * pm_lo + static_cast<__int128>(tl_n) * pm_hi) >> 62
        );
    int64_t neg_hi = th_n + static_cast<int64_t>(tn >> 62) + (neg_lo >> 32);
    neg_lo = static_cast<int64_t>(static_cast<uint32_t>(neg_lo));

    int64_t ns_hi = 0LL, ns_lo = 0LL;
    shift_right_q93(neg_hi, neg_lo, static_cast<uint32_t>(d), ns_hi, ns_lo);
    int64_t out_lo = sub_mode ? (pos_lo - ns_lo) : (pos_lo + ns_lo);
    int64_t out_hi = (sub_mode ? (pos_hi - ns_hi) : (pos_hi + ns_hi)) + (out_lo >> 32);
    out_lo = static_cast<int64_t>(static_cast<uint32_t>(out_lo));
    // pos_hi is Q61 * 2^kp, representing e^|x|, so (e^|x| +- e^-|x|)/2 has scale 2^(kp - 1) in Q61
    // => exp_bias = (kp - 1) - 1 = kp - 2.
    return {out_hi, out_lo, kp - 2};
}

// Unified ~83-bit expm1(x) in Q61+Q93 for |x| >= 2^-14 (zero warp divergence across Wide domain).
FP64_EMU_NODISCARD FP64_EMU_DEVICE q93_result expm1_core_q93(ufp64_fast xf, bool& is_n0) noexcept {
    int32_t n = __float2int_rn(static_cast<float>(xf) * 92.332482616893657f);
    auto ni = static_cast<int64_t>(n);
    uint64_t x_hi = 0ULL;
    uint32_t x_lo = 0u;
    to_q94_parts(xf, x_hi, x_lo);
    int64_t diff_lo = static_cast<int64_t>(x_lo) - ni * kLn2_64Rem32 - ((ni * kLn2_64Rem64) >> 32);
    int64_t r_hi =
        static_cast<int64_t>(x_hi - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62)) +
        (diff_lo >> 32);
    auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));

    __int128 h2_q94 =
        ((static_cast<__int128>(r_hi) * r_hi) >> 31) + ((static_cast<__int128>(r_hi) * r_lo) >> 62);
    auto h2_hi = static_cast<int64_t>(h2_q94 >> 32);
    auto h2_lo = static_cast<int64_t>(static_cast<uint64_t>(h2_q94) & 0xFFFFFFFFULL);

    auto v = static_cast<int64_t>(
        (static_cast<uint64_t>(r_hi) << 7) | ((static_cast<uint64_t>(r_lo) >> 25) & 0x7FULL)
    );
    int64_t v2_q76 = mul_q62(v, v);
    int64_t v3_q84 = mul_q62(v2_q76, static_cast<int64_t>(static_cast<uint64_t>(v) << 1));
    int64_t p3_q62 = eval_horner_q62(r_hi, kExpTailC3Q62);
    int64_t t3_q84 = mul_q62(v3_q84, p3_q62);

    int64_t poly_lo = r_lo + h2_lo + ((t3_q84 & 0x3FFFFFLL) << 10);
    int64_t poly_hi = r_hi + h2_hi + (t3_q84 >> 22) + (poly_lo >> 32);
    poly_lo = static_cast<int64_t>(static_cast<uint32_t>(poly_lo));

    is_n0 = (n == 0);
    if (is_n0) {
        return {poly_hi, poly_lo, -2};
    }
    int32_t k = n >> 6;
    auto j = static_cast<uint32_t>(n) & 63u;
    int64_t tab_hi = kExp2TabQ61[j];
    auto tab_lo = static_cast<int64_t>(kExp2TabLo32[j]);
    __int128 tp = static_cast<__int128>(tab_hi) * poly_hi;
    int64_t e_lo =
        tab_lo + static_cast<int64_t>((static_cast<uint64_t>(tp) >> 30) & 0xFFFFFFFFULL) +
        static_cast<int64_t>(
            (static_cast<__int128>(tab_hi) * poly_lo + static_cast<__int128>(tab_lo) * poly_hi) >>
            62
        );
    int64_t e_hi = tab_hi + static_cast<int64_t>(tp >> 62) + (e_lo >> 32);
    e_lo = static_cast<int64_t>(static_cast<uint32_t>(e_lo));
    if (k >= 95) {
        return {e_hi, e_lo, k - 1};
    }
    if (k >= 0) {
        int64_t one_hi = 0LL, one_lo = 0LL;
        shift_right_q93(kQ61One, 0LL, static_cast<uint32_t>(k), one_hi, one_lo);
        int64_t out_lo = e_lo - one_lo;
        int64_t out_hi = e_hi - one_hi + (out_lo >> 32);
        return {out_hi, static_cast<int64_t>(static_cast<uint32_t>(out_lo)), k - 1};
    }
    int64_t es_hi = 0LL, es_lo = 0LL;
    shift_right_q93(e_hi, e_lo, static_cast<uint32_t>(-k), es_hi, es_lo);
    return {es_hi - kQ61One, es_lo, -1};
}

struct exp_parts_q93 {
    int64_t hi_q61;
    int64_t lo_q93;
    int32_t k;
};

// ~83-bit Q61+Q93 exp(r) * 2^k for |r| <= ln(2)/128 (30 guard bits -> <0.0001% warp miss).
FP64_EMU_NODISCARD FP64_EMU_DEVICE exp_parts_q93
exp_eval_q93(int64_t r_hi_q62, int64_t r_lo_q94, int32_t n) noexcept {
    int32_t k = n >> 6;
    auto j = static_cast<uint32_t>(n) & 63u;
    // Peel r^2 / 2 directly in Q94, then evaluate r^3 * (1/6 + r/24 + ...) in Q84 (~83b accuracy).
    __int128 h2_q94 = ((static_cast<__int128>(r_hi_q62) * r_hi_q62) >> 31) +
                      ((static_cast<__int128>(r_hi_q62) * r_lo_q94) >> 62);
    auto h2_hi = static_cast<int64_t>(h2_q94 >> 32);
    auto h2_lo = static_cast<int64_t>(static_cast<uint64_t>(h2_q94) & 0xFFFFFFFFULL);

    auto v = static_cast<int64_t>(
        (static_cast<uint64_t>(r_hi_q62) << 7) | ((static_cast<uint64_t>(r_lo_q94) >> 25) & 0x7FULL)
    );
    int64_t v2_q76 = mul_q62(v, v);
    int64_t v3_q84 = mul_q62(v2_q76, static_cast<int64_t>(static_cast<uint64_t>(v) << 1));
    int64_t p3_q62 = eval_horner_q62(r_hi_q62, kExpTailC3Q62);
    int64_t t3_q84 = mul_q62(v3_q84, p3_q62);

    int64_t poly_lo = r_lo_q94 + h2_lo + ((t3_q84 & 0x3FFFFFLL) << 10);
    int64_t poly_hi = r_hi_q62 + h2_hi + (t3_q84 >> 22) + (poly_lo >> 32);
    poly_lo = static_cast<int64_t>(static_cast<uint32_t>(poly_lo));

    int64_t tab_hi = kExp2TabQ61[j];
    auto tab_lo = static_cast<int64_t>(kExp2TabLo32[j]);
    __int128 tp = static_cast<__int128>(tab_hi) * poly_hi;
    auto mul_hi = static_cast<int64_t>(tp >> 62);
    auto mul_lo = static_cast<int64_t>(static_cast<uint64_t>(tp >> 30) & 0xFFFFFFFFULL);
    mul_lo += static_cast<int64_t>(
        (static_cast<__int128>(tab_hi) * poly_lo + static_cast<__int128>(tab_lo) * poly_hi) >> 62
    );

    int64_t out_lo = tab_lo + mul_lo;
    int64_t out_hi = tab_hi + mul_hi + (out_lo >> 32);
    out_lo = static_cast<int64_t>(static_cast<uint32_t>(out_lo));
    return {out_hi, out_lo, k};
}

// ~83-bit Q61+Q93 exp(x) * 2^extra_k for finite normal x in [-745, 710].
FP64_EMU_NODISCARD FP64_EMU_DEVICE exp_parts_q93
exp_core_q93(ufp64_fast x, int32_t extra_k = 0) noexcept {
    int32_t n = __float2int_rn(static_cast<float>(x) * 92.332482616893657f);
    auto ni = static_cast<int64_t>(n);
    uint64_t x_hi = 0ULL;
    uint32_t x_lo = 0u;
    to_q94_parts(x, x_hi, x_lo);
    int64_t diff_lo = static_cast<int64_t>(x_lo) - ni * kLn2_64Rem32 - ((ni * kLn2_64Rem64) >> 32);
    int64_t r_hi =
        static_cast<int64_t>(x_hi - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62)) +
        (diff_lo >> 32);
    auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));
    exp_parts_q93 out = exp_eval_q93(r_hi, r_lo, n);
    out.k += extra_k;
    return out;
}

// ~83-bit Q61+Q93 exp(x_hi + x_lo) * 2^extra_k for double-double argument (|x_hi| <= 745).
FP64_EMU_NODISCARD FP64_EMU_DEVICE exp_parts_q93
exp_core_q93_dd(ufp64_fast x_hi, ufp64_fast x_lo, int32_t extra_k = 0) noexcept {
    int32_t n = __float2int_rn(static_cast<float>(x_hi) * 92.332482616893657f);
    auto ni = static_cast<int64_t>(n);
    uint64_t xh = 0ULL, yh = 0ULL;
    uint32_t xl = 0u, yl = 0u;
    to_q94_parts(x_hi, xh, xl);
    to_q94_parts(x_lo, yh, yl);
    int64_t diff_lo = static_cast<int64_t>(xl) + static_cast<int64_t>(yl) - ni * kLn2_64Rem32 -
                      ((ni * kLn2_64Rem64) >> 32);
    int64_t r_hi = static_cast<int64_t>(
                       xh + yh - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62)
                   ) +
                   (diff_lo >> 32);
    auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));
    exp_parts_q93 out = exp_eval_q93(r_hi, r_lo, n);
    out.k += extra_k;
    return out;
}

// ~95-bit natural log near 1.0 (|x - 1| < 0.0235), shared by log/log2/log10/log1p DD fast paths.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE double_double_pair ln_dd_near1(ufp64_fast xf) noexcept {
    ufp64_fast u_hi = fast_sub(xf, ufp64_fast{1.0});
    ufp64_fast z_hi{};
    ufp64_fast z_lo{};
    exact_mul_pair(u_hi, u_hi, z_hi, z_lo);

    ufp64_fast c3_hi = ufp64_fast{0x1.5555555555555p-2};
    ufp64_fast c3_lo = ufp64_fast{0x1.5555555555555p-56};
    ufp64_fast u3_hi{};
    ufp64_fast u3_lo{};
    exact_mul_pair(u_hi, z_hi, u3_hi, u3_lo);
    u3_lo = fast_fma(u_hi, z_lo, u3_lo);
    ufp64_fast t3_hi{};
    ufp64_fast t3_lo{};
    exact_mul_pair(u3_hi, c3_hi, t3_hi, t3_lo);
    t3_lo = fast_fma(u3_hi, c3_lo, fast_fma(u3_lo, c3_hi, t3_lo));

    ufp64_fast z2_hi{};
    ufp64_fast z2_lo{};
    exact_mul_pair(z_hi, z_hi, z2_hi, z2_lo);
    ufp64_fast q_hi = fast_ldexp(z2_hi, -2);
    ufp64_fast q_lo = fast_ldexp(fast_fma(fast_ldexp(z_hi, 1), z_lo, z2_lo), -2);
    ufp64_fast u5_tail = fast_fma(
        fast_mul(u3_hi, z_hi), from_q62(eval_horner_q62(to_q62_unit(u_hi), kLogPowTailQ62)), -q_lo
    );

    ufp64_fast h_hi = fast_ldexp(z_hi, -1);
    ufp64_fast h_lo = fast_ldexp(z_lo, -1);
    ufp64_fast s1_hi{};
    ufp64_fast s1_e{};
    two_sum_fast(u_hi, -h_hi, s1_hi, s1_e);
    ufp64_fast s2_hi{};
    ufp64_fast s2_e{};
    two_sum_fast(s1_hi, t3_hi, s2_hi, s2_e);
    ufp64_fast ln_hi{};
    ufp64_fast ln_e{};
    two_sum_fast(s2_hi, -q_hi, ln_hi, ln_e);
    ufp64_fast ln_lo =
        fast_add(fast_add(fast_add(s1_e, s2_e), ln_e), fast_add(-h_lo, fast_add(t3_lo, u5_tail)));
    ufp64_fast r_hi{};
    ufp64_fast r_lo{};
    two_sum_fast(ln_hi, ln_lo, r_hi, r_lo);
    return {r_hi, r_lo};
}

// Convert Q62+Q94 fixed-point value losslessly to non-overlapping double-double ufp64_fast pair.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
q94_to_dd(int64_t hi_q62, int64_t lo_q94, float exp_bias = 0.0f) noexcept {
    int64_t hi_top = hi_q62 & ~3LL;
    int64_t lo_all = ((hi_q62 & 3LL) << 32) + lo_q94;
    ufp64_fast a = from_q62(hi_top, exp_bias);
    ufp64_fast b = from_q62(lo_all, exp_bias - 32.0f);
    ufp64_fast s_hi{}, s_lo{};
    two_sum_fast(a, b, s_hi, s_lo);
    return {s_hi, s_lo};
}

// Convert Q61+Q93 fixed-point value losslessly to non-overlapping double-double ufp64_fast pair.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
q93_to_dd(int64_t hi_q61, int64_t lo_q93, float exp_bias = 0.0f) noexcept {
    int64_t hi_top = hi_q61 & ~3LL;
    int64_t lo_all = ((hi_q61 & 3LL) << 32) + lo_q93;
    ufp64_fast a = from_q61(hi_top, exp_bias);
    ufp64_fast b = from_q61(lo_all, exp_bias - 32.0f);
    ufp64_fast s_hi{}, s_lo{};
    two_sum_fast(a, b, s_hi, s_lo);
    return {s_hi, s_lo};
}

// ~78-80-bit division-free Q62+Q32 log/log2/log10 for positive finite xf (25+ guard bits).
template <log_base Base>
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair log_dd_fast(ufp64_fast xf) noexcept {
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(xf, neg, mag, e);
    auto idx = ((static_cast<uint32_t>(mag >> 53) & 0x7Fu) + 1u) >> 1;
    if (FP64_EMU_UNLIKELY((e == 0 && idx <= 1u) || (e == -1 && idx >= 63u))) {
        double_double_pair ln = ln_dd_near1(xf);
        if constexpr (Base == log_base::natural) {
            return ln;
        } else if constexpr (Base == log_base::base2) {
            ufp64_fast s_hi = ufp64_fast{0x1.71547652b82fep+0};
            ufp64_fast s_lo = ufp64_fast{0x1.777d0ffda0d24p-56};
            ufp64_fast p_hi{};
            ufp64_fast p_lo{};
            exact_mul_pair(ln.hi, s_hi, p_hi, p_lo);
            p_lo = fast_fma(ln.hi, s_lo, fast_fma(ln.lo, s_hi, p_lo));
            return {p_hi, p_lo};
        } else {
            ufp64_fast s_hi = ufp64_fast{0x1.bcb7b1526e50ep-2};
            ufp64_fast s_lo = ufp64_fast{0x1.95355baaafad3p-57};
            ufp64_fast p_hi{};
            ufp64_fast p_lo{};
            exact_mul_pair(ln.hi, s_hi, p_hi, p_lo);
            p_lo = fast_fma(ln.hi, s_lo, fast_fma(ln.lo, s_hi, p_lo));
            return {p_hi, p_lo};
        }
    }

    auto rj = static_cast<uint64_t>(kInvCenterQ62[idx]);
    uint64_t prod_lo = mag * rj;
    uint64_t prod_hi = __umul64hi(mag, rj);
    auto u_q62 =
        static_cast<int64_t>(((prod_hi << 4) | (prod_lo >> 60)) - static_cast<uint64_t>(kQ62One));
    auto u_rem32 = static_cast<int64_t>((prod_lo >> 28) & 0xFFFFFFFFULL);
    // |u| <= 2^-7: evaluate -u^2/2 + u^3/3 - u^4/4 + u^5*(1/5 - u/6 + ...) in full Q62+Q94 (~90b
    // accuracy, abs error <= 2^-88).
    int64_t u2_hi = 0LL, u2_lo = 0LL;
    mul_q62_q94(u_q62, u_rem32, u_q62, u_rem32, u2_hi, u2_lo);
    int64_t u3_hi = 0LL, u3_lo = 0LL;
    mul_q62_q94(u2_hi, u2_lo, u_q62, u_rem32, u3_hi, u3_lo);
    int64_t u4_hi = 0LL, u4_lo = 0LL;
    mul_q62_q94(u2_hi, u2_lo, u2_hi, u2_lo, u4_hi, u4_lo);

    int64_t h2_hi = u2_hi >> 1;
    auto h2_lo = static_cast<int64_t>(
        ((static_cast<uint64_t>(u2_hi) & 1ULL) << 31) | (static_cast<uint64_t>(u2_lo) >> 1)
    );
    int64_t t3_hi = 0LL, t3_lo = 0LL;
    mul_q62_q94(u3_hi, u3_lo, 1537228672809129301LL, 1431655765LL, t3_hi, t3_lo);
    int64_t q4_hi = u4_hi >> 2;
    auto q4_lo = static_cast<int64_t>(
        ((static_cast<uint64_t>(u4_hi) & 3ULL) << 30) | (static_cast<uint64_t>(u4_lo) >> 2)
    );
    // |u^3| <= 2^-21 (<<20 -> Q82), |u^2| <= 2^-14 (<<12 -> Q74) => mul_q62 gives u^5 in Q94
    // with <= 2^-94 error by folding u3_lo/u2_lo bits into the shifted operands.
    auto u3_q82 = static_cast<int64_t>(
        (static_cast<uint64_t>(u3_hi) << 20) | (static_cast<uint64_t>(u3_lo) >> 12)
    );
    auto u2_q74 = static_cast<int64_t>(
        (static_cast<uint64_t>(u2_hi) << 12) | (static_cast<uint64_t>(u2_lo) >> 20)
    );
    int64_t u5_q94 = mul_q62(u3_q82, u2_q74);
    int64_t t5_q94 = mul_q62(u5_q94, eval_horner_q62(u_q62, kLogPowTailQ62));

    int64_t ln_lo = u_rem32 - h2_lo + t3_lo - q4_lo + t5_q94;
    int64_t ln_hi = u_q62 - h2_hi + t3_hi - q4_hi + (ln_lo >> 32);
    ln_lo = static_cast<int64_t>(static_cast<uint32_t>(ln_lo));

    if constexpr (Base == log_base::natural) {
        int64_t tot_lo =
            static_cast<int64_t>(kLnCenterLo32[idx]) + ln_lo + static_cast<int64_t>(e) * kLn2Lo32;
        int64_t c_hi = kLnCenterQ62[idx] + ln_hi + (tot_lo >> 32);
        tot_lo = static_cast<int64_t>(static_cast<uint32_t>(tot_lo));
        if (e == 0) {
            return q94_to_dd(c_hi, tot_lo);
        }
        __int128 e_prod = static_cast<__int128>(e) * kLn2Q62;
        int64_t hi_q50 = static_cast<int64_t>(e_prod >> 12) + (c_hi >> 12);
        auto e_rem12 = static_cast<int64_t>(static_cast<uint64_t>(e_prod) & 0xFFFULL);
        int64_t lo_q94 = ((e_rem12 + (c_hi & 0xFFFLL)) << 32) + tot_lo;
        return {
            detail::unpacked::renorm(hi_q50, 0.0f, 13), detail::unpacked::renorm(lo_q94, -32.0f, 1)
        };
    } else if constexpr (Base == log_base::base2) {
        __int128 pr = static_cast<__int128>(ln_hi) * kInvLn2Q61;
        auto l2_hi = static_cast<int64_t>(pr >> 61);
        int64_t l2_lo = static_cast<int64_t>((static_cast<uint64_t>(pr) >> 29) & 0xFFFFFFFFULL) +
                        static_cast<int64_t>(
                            (static_cast<__int128>(ln_hi) * kInvLn2Lo32 +
                             static_cast<__int128>(ln_lo) * kInvLn2Q61) >>
                            61
                        );
        int64_t tot_lo = static_cast<int64_t>(kLog2CenterLo32[idx]) + l2_lo;
        int64_t c_hi = kLog2CenterQ62[idx] + l2_hi + (tot_lo >> 32);
        tot_lo = static_cast<int64_t>(static_cast<uint32_t>(tot_lo));
        if (e == 0) {
            return q94_to_dd(c_hi, tot_lo);
        }
        int64_t hi_q50 =
            static_cast<int64_t>(static_cast<uint64_t>(static_cast<int64_t>(e)) << 50) +
            (c_hi >> 12);
        int64_t lo_q94 = ((c_hi & 0xFFFLL) << 32) + tot_lo;
        return {
            detail::unpacked::renorm(hi_q50, 0.0f, 13), detail::unpacked::renorm(lo_q94, -32.0f, 1)
        };
    } else {
        __int128 pr = static_cast<__int128>(ln_hi) * kLog10EQ62;
        auto l10_hi = static_cast<int64_t>(pr >> 62);
        int64_t l10_lo = static_cast<int64_t>((static_cast<uint64_t>(pr) >> 30) & 0xFFFFFFFFULL) +
                         static_cast<int64_t>(
                             (static_cast<__int128>(ln_hi) * kLog10ELo32 +
                              static_cast<__int128>(ln_lo) * kLog10EQ62) >>
                             62
                         );
        int64_t tot_lo = static_cast<int64_t>(kLog10CenterLo32[idx]) + l10_lo +
                         static_cast<int64_t>(e) * kLog10_2Lo32;
        int64_t c_hi = kLog10CenterQ62[idx] + l10_hi + (tot_lo >> 32);
        tot_lo = static_cast<int64_t>(static_cast<uint32_t>(tot_lo));
        if (e == 0) {
            return q94_to_dd(c_hi, tot_lo);
        }
        __int128 e_prod = static_cast<__int128>(e) * kLog10_2Q62;
        int64_t hi_q50 = static_cast<int64_t>(e_prod >> 12) + (c_hi >> 12);
        auto e_rem12 = static_cast<int64_t>(static_cast<uint64_t>(e_prod) & 0xFFFULL);
        int64_t lo_q94 = ((e_rem12 + (c_hi & 0xFFFLL)) << 32) + tot_lo;
        return {
            detail::unpacked::renorm(hi_q50, 0.0f, 13), detail::unpacked::renorm(lo_q94, -32.0f, 1)
        };
    }
}

struct trig_reduction_q94 {
    int64_t r_hi;
    int64_t r_lo;
    ufp64_fast r_small;
    ufp64_fast y_small;
    uint32_t q;
    bool is_small;
    bool neg_x;
    bool fallback;
};

// ~78-bit range reduction for sin/cos/sincos/tan (|x| < 2^30 Cody-Waite fast path + Payne-Hanek
// for |x| >= 2^30).
FP64_EMU_NODISCARD FP64_EMU_DEVICE trig_reduction_q94 trig_reduce_q94(ufp64_fast xf) noexcept {
    if (FP64_EMU_LIKELY(xf.exp < 30.0f)) {
        int32_t k = 0;
        if (xf.exp >= -1.0f) {
            auto e = static_cast<int32_t>(xf.exp);
            auto hi = static_cast<int64_t>((static_cast<__int128>(xf.m) * kTwoOverPiQ62) >> 62);
            auto s = static_cast<uint32_t>(60 - e);
            k = static_cast<int32_t>(ptx::shift_right_arith64(hi + (1LL << (s - 1u)), s));
        }
        auto ki = static_cast<int64_t>(k);
        uint64_t x_hi = 0ULL;
        uint32_t x_lo = 0u;
        to_q94_parts(xf, x_hi, x_lo);
        int64_t diff_lo =
            static_cast<int64_t>(x_lo) - ki * kHalfPiRem32 - ((ki * kHalfPiRem64) >> 32);
        int64_t r_hi = static_cast<int64_t>(
                           x_hi - static_cast<uint64_t>(ki) * static_cast<uint64_t>(kHalfPiQ62)
                       ) +
                       (diff_lo >> 32);
        auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));
        int64_t ar = (r_hi < 0LL) ? -r_hi : r_hi;
        if (FP64_EMU_LIKELY(ar >= (1LL << 52))) {
            return {r_hi, r_lo, {}, {}, static_cast<uint32_t>(k) & 3u, false, false, false};
        }
        // Near k*pi/2 cancellation (|r| < 2^-10): exact 4-part Cody-Waite via bit-exact ufp64
        // products (p1..p3 have <= 23 bits and |k| < 2^30 so k*p1..p3 are exact) chained with
        // exact two_sum_fast. Residual truncation of p4 is <= |k|*2^-125 (< 2^-95 for |k|<2^30).
        ufp64 ku{k};
        ufp64_fast t1 = to_fast(::fp64_emu::mul(ku, ufp64{-0x1.921fb40000000p+0}));
        ufp64_fast t2 = to_fast(::fp64_emu::mul(ku, ufp64{-0x1.4442d00000000p-24}));
        ufp64_fast t3 = to_fast(::fp64_emu::mul(ku, ufp64{-0x1.8469880000000p-48}));
        ufp64_fast t4_hi{}, t4_lo{};
        exact_mul_pair(to_fast(ku), ufp64_fast{-0x1.8cc51701b839ap-72}, t4_hi, t4_lo);
        ufp64_fast s1{}, e1{}, s2{}, e2{}, s3{}, e3{}, r{}, e4{};
        two_sum_fast(xf, t1, s1, e1);
        two_sum_fast(s1, t2, s2, e2);
        two_sum_fast(s2, t3, s3, e3);
        two_sum_fast(s3, t4_hi, r, e4);
        ufp64_fast y = fast_add(fast_add(e1, e2), fast_add(fast_add(e3, e4), t4_lo));
        bool fb = (r.exp < -25.0f) || (xf.exp >= 20.0f && r.exp < -15.0f);
        return {0LL, 0LL, r, y, static_cast<uint32_t>(k) & 3u, true, false, fb};
    }
    trig_reduction ph = payne_hanek(abs(xf));
    bool neg_x = (xf.m < 0LL);
    if (ph.is_small) {
        // 190-bit kTwoOverPi gives abs err <= 2^-139; for |r| >= 2^-45 rel err <= 2^-94.
        bool fb = (ph.r_small.exp < -45.0f);
        return {0LL, 0LL, ph.r_small, ph.y_small, ph.q, true, neg_x, fb};
    }
    uint64_t r_hi = 0ULL;
    uint32_t r_lo = 0u;
    uint64_t y_hi = 0ULL;
    uint32_t y_lo = 0u;
    to_q94_parts(ph.r_small, r_hi, r_lo);
    to_q94_parts(ph.y_small, y_hi, y_lo);
    int64_t sum_lo = static_cast<int64_t>(r_lo) + static_cast<int64_t>(y_lo);
    int64_t sum_hi = static_cast<int64_t>(r_hi) + static_cast<int64_t>(y_hi) + (sum_lo >> 32);
    return {
        sum_hi,
        static_cast<int64_t>(static_cast<uint32_t>(sum_lo)),
        {},
        {},
        ph.q,
        false,
        neg_x,
        false
    };
}

// Unified zero-divergence ~70-74-bit Q62+Q94 sin(r) / cos(r) for 2^-10 <= |r| <= pi/4 via
// 65-entry sin/cos(m*pi/256) table (zero mul_q62_q94 calls, max rel err <= 2^-69.76 sin /
// <= 2^-73.70 cos). Evaluates sin(r) when !want_cos and cos(r) when want_cos in lockstep.
FP64_EMU_DEVICE void eval_trig_q94(
    int64_t r_hi,
    int64_t r_lo,
    bool want_cos,
    int64_t& out_hi,
    int64_t& out_lo
) noexcept {
    r_hi += (r_lo >> 32);
    auto lo32 = static_cast<uint32_t>(r_lo);
    bool neg_r = (r_hi < 0LL);
    int64_t ar_hi = r_hi;
    auto ar_lo = static_cast<int64_t>(lo32);
    if (neg_r) {
        uint32_t nlo = 0u - lo32;
        int64_t borrow = (nlo != 0u) ? 1LL : 0LL;
        ar_hi = -r_hi - borrow;
        ar_lo = static_cast<int64_t>(nlo);
    }
    int32_t m = __float2int_rn(__int2float_rn(static_cast<int32_t>(ar_hi >> 32)) * 7.58909908e-8f);
    if (m < 0) m = 0;
    if (m > 64) m = 64;
    auto mi = static_cast<int64_t>(m);
    int64_t dlo = ar_lo - mi * kPi256Rem32;
    int64_t r2_hi = ar_hi - mi * kPi256Q62 + (dlo >> 32);
    auto r2_lo = static_cast<int64_t>(static_cast<uint32_t>(dlo));

    // |r2| <= pi/512 < 2^-7.35: evaluate sr_tail in Q83 (2 Horner steps) and cr_tail in Q77 (1).
    auto r_q69 = static_cast<int64_t>(
        (static_cast<uint64_t>(r2_hi) << 7) | ((static_cast<uint64_t>(r2_lo) >> 25) & 0x7FULL)
    );
    int64_t z_q76 = mul_q62(r_q69, r_q69);
    int64_t r3_q83 = mul_q62(r_q69, z_q76);
    int64_t z_q62 = z_q76 >> 14;
    int64_t ps = mul_q62(kSin64TailQ62[2], z_q62) + kSin64TailQ62[1];
    ps = mul_q62(ps, z_q62) + kSin64TailQ62[0];
    int64_t sr_tail_q83 = mul_q62(r3_q83, ps);
    int64_t z2_q90 = mul_q62(z_q76, z_q76);
    int64_t pc = mul_q62(kCos64TailQ62[2], z_q62) + kCos64TailQ62[1];
    pc = mul_q62(pc, z_q62) + kCos64TailQ62[0];
    int64_t cr_tail_q77 = -z_q76 + (mul_q62(z2_q90, pc) >> 13);

    int64_t sm_hi = kSin64HiQ62[m];
    auto sm_lo = static_cast<int64_t>(kSin64Lo32[m]);
    int64_t cm_hi = kCos64HiQ62[m];
    auto cm_lo = static_cast<int64_t>(kCos64Lo32[m]);
    int64_t ah = want_cos ? cm_hi : sm_hi;
    int64_t al = want_cos ? cm_lo : sm_lo;
    int64_t bh = want_cos ? -sm_hi : cm_hi;
    int64_t bl = want_cos ? -sm_lo : cm_lo;

    int64_t a_cr_q77 = mul_q62(ah, cr_tail_q77);
    int64_t b_sr_q83 = mul_q62(bh, sr_tail_q83);
    __int128 p = static_cast<__int128>(bh) * r2_hi;
    auto br_hi = static_cast<int64_t>(p >> 62);
    int64_t br_lo =
        static_cast<int64_t>((static_cast<uint64_t>(p) >> 30) & 0xFFFFFFFFULL) +
        static_cast<int64_t>(
            (static_cast<__int128>(bh) * r2_lo + static_cast<__int128>(bl) * r2_hi) >> 62
        );
    int64_t lo = al + br_lo + ((a_cr_q77 & 0x7FFFLL) << 17) + ((b_sr_q83 & 0x1FFFFFLL) << 11);
    int64_t hi = ah + br_hi + (a_cr_q77 >> 15) + (b_sr_q83 >> 21) + (lo >> 32);
    auto olo = static_cast<uint32_t>(lo);
    if (!want_cos && neg_r) {
        uint32_t nlo = 0u - olo;
        int64_t borrow = (nlo != 0u) ? 1LL : 0LL;
        hi = -hi - borrow;
        olo = nlo;
    }
    out_hi = hi;
    out_lo = static_cast<int64_t>(olo);
}

FP64_EMU_DEVICE void
eval_sin_q94(int64_t r_hi, int64_t r_lo, int64_t& out_hi, int64_t& out_lo) noexcept {
    eval_trig_q94(r_hi, r_lo, false, out_hi, out_lo);
}

FP64_EMU_DEVICE void
eval_cos_q94(int64_t r_hi, int64_t r_lo, int64_t& out_hi, int64_t& out_lo) noexcept {
    eval_trig_q94(r_hi, r_lo, true, out_hi, out_lo);
}

// Fused ~70-74-bit Q62+Q94 sin(r) and cos(r) for 2^-10 <= |r| <= pi/4 sharing 65-entry table.
FP64_EMU_DEVICE void eval_sincos_q94(
    int64_t r_hi,
    int64_t r_lo,
    int64_t& sin_hi,
    int64_t& sin_lo,
    int64_t& cos_hi,
    int64_t& cos_lo
) noexcept {
    r_hi += (r_lo >> 32);
    auto lo32 = static_cast<uint32_t>(r_lo);
    bool neg_r = (r_hi < 0LL);
    int64_t ar_hi = r_hi;
    auto ar_lo = static_cast<int64_t>(lo32);
    if (neg_r) {
        uint32_t nlo = 0u - lo32;
        int64_t borrow = (nlo != 0u) ? 1LL : 0LL;
        ar_hi = -r_hi - borrow;
        ar_lo = static_cast<int64_t>(nlo);
    }
    int32_t m = __float2int_rn(__int2float_rn(static_cast<int32_t>(ar_hi >> 32)) * 7.58909908e-8f);
    if (m < 0) m = 0;
    if (m > 64) m = 64;
    auto mi = static_cast<int64_t>(m);
    int64_t dlo = ar_lo - mi * kPi256Rem32;
    int64_t r2_hi = ar_hi - mi * kPi256Q62 + (dlo >> 32);
    auto r2_lo = static_cast<int64_t>(static_cast<uint32_t>(dlo));

    auto r_q69 = static_cast<int64_t>(
        (static_cast<uint64_t>(r2_hi) << 7) | ((static_cast<uint64_t>(r2_lo) >> 25) & 0x7FULL)
    );
    int64_t z_q76 = mul_q62(r_q69, r_q69);
    int64_t r3_q83 = mul_q62(r_q69, z_q76);
    int64_t z_q62 = z_q76 >> 14;
    int64_t ps = mul_q62(kSin64TailQ62[2], z_q62) + kSin64TailQ62[1];
    ps = mul_q62(ps, z_q62) + kSin64TailQ62[0];
    int64_t sr_tail_q83 = mul_q62(r3_q83, ps);
    int64_t z2_q90 = mul_q62(z_q76, z_q76);
    int64_t pc = mul_q62(kCos64TailQ62[2], z_q62) + kCos64TailQ62[1];
    pc = mul_q62(pc, z_q62) + kCos64TailQ62[0];
    int64_t cr_tail_q77 = -z_q76 + (mul_q62(z2_q90, pc) >> 13);

    int64_t sm_hi = kSin64HiQ62[m];
    auto sm_lo = static_cast<int64_t>(kSin64Lo32[m]);
    int64_t cm_hi = kCos64HiQ62[m];
    auto cm_lo = static_cast<int64_t>(kCos64Lo32[m]);

    // sin(ar) = sm + sm*cr_tail + cm*r2 + cm*sr_tail
    int64_t s_cr = mul_q62(sm_hi, cr_tail_q77);
    int64_t c_sr = mul_q62(cm_hi, sr_tail_q83);
    __int128 p_cr = static_cast<__int128>(cm_hi) * r2_hi;
    auto cr_hi = static_cast<int64_t>(p_cr >> 62);
    int64_t cr_lo =
        static_cast<int64_t>((static_cast<uint64_t>(p_cr) >> 30) & 0xFFFFFFFFULL) +
        static_cast<int64_t>(
            (static_cast<__int128>(cm_hi) * r2_lo + static_cast<__int128>(cm_lo) * r2_hi) >> 62
        );
    int64_t slo = sm_lo + cr_lo + ((s_cr & 0x7FFFLL) << 17) + ((c_sr & 0x1FFFFFLL) << 11);
    int64_t shi = sm_hi + cr_hi + (s_cr >> 15) + (c_sr >> 21) + (slo >> 32);
    auto solo = static_cast<uint32_t>(slo);
    if (neg_r) {
        uint32_t nlo = 0u - solo;
        int64_t borrow = (nlo != 0u) ? 1LL : 0LL;
        shi = -shi - borrow;
        solo = nlo;
    }
    sin_hi = shi;
    sin_lo = static_cast<int64_t>(solo);

    // cos(ar) = cm + cm*cr_tail - sm*r2 - sm*sr_tail
    int64_t c_cr = mul_q62(cm_hi, cr_tail_q77);
    int64_t s_sr = mul_q62(sm_hi, sr_tail_q83);
    __int128 p_sr = static_cast<__int128>(sm_hi) * r2_hi;
    auto sr_hi = static_cast<int64_t>(p_sr >> 62);
    int64_t sr_lo =
        static_cast<int64_t>((static_cast<uint64_t>(p_sr) >> 30) & 0xFFFFFFFFULL) +
        static_cast<int64_t>(
            (static_cast<__int128>(sm_hi) * r2_lo + static_cast<__int128>(sm_lo) * r2_hi) >> 62
        );
    int64_t clo = cm_lo - sr_lo + ((c_cr & 0x7FFFLL) << 17) - ((s_sr & 0x1FFFFFLL) << 11);
    cos_hi = cm_hi - sr_hi + (c_cr >> 15) - (s_sr >> 21) + (clo >> 32);
    cos_lo = static_cast<int64_t>(static_cast<uint32_t>(clo));
}

// ~70-75-bit Q62+Q94 tan/cot evaluator for 2^-10 <= |r| <= pi/4 via 33-entry tan(m*pi/128) table
// and single convergent div_q94 (max rel err <= 2^-69.77 down to 2^-10).
FP64_EMU_NODISCARD FP64_EMU_DEVICE q93_result
eval_tan_q94(int64_t r_hi, int64_t r_lo, bool odd_q, bool& neg_out) noexcept {
    r_hi += (r_lo >> 32);
    auto lo32 = static_cast<uint32_t>(r_lo);
    bool neg_r = (r_hi < 0LL);
    int64_t ar_hi = r_hi;
    auto ar_lo = static_cast<int64_t>(lo32);
    if (neg_r) {
        uint32_t nlo = 0u - lo32;
        int64_t borrow = (nlo != 0u) ? 1LL : 0LL;
        ar_hi = -r_hi - borrow;
        ar_lo = static_cast<int64_t>(nlo);
    }
    int32_t m = __float2int_rn(__int2float_rn(static_cast<int32_t>(ar_hi >> 32)) * 3.79458821e-8f);
    if (m < 0) m = 0;
    if (m > 32) m = 32;
    auto mi = static_cast<int64_t>(m);
    int64_t dlo = ar_lo - mi * kPi128Rem32;
    int64_t r2_hi = ar_hi - mi * kPi128Q62 + (dlo >> 32);
    auto r2_lo = static_cast<int64_t>(static_cast<uint32_t>(dlo));

    // |r2| <= pi/256 < 2^-6.34: evaluate tan(r2) - r2 in Q80 via 5-term Q62 Horner
    // (|r2^3 * 2^80| < 0.25 * 2^63, 4x overflow headroom, max rel err <= 2^-69.77 down to 2^-10).
    auto r_q68 = static_cast<int64_t>(
        (static_cast<uint64_t>(r2_hi) << 6) | ((static_cast<uint64_t>(r2_lo) >> 26) & 0x3FULL)
    );
    int64_t z_q74 = mul_q62(r_q68, r_q68);
    int64_t r3_q80 = mul_q62(r_q68, z_q74);
    int64_t z_q62 = z_q74 >> 12;
    int64_t t_q80 = mul_q62(r3_q80, eval_horner_q62(z_q62, kTanSmallQ62));

    int64_t tr_lo = r2_lo + ((t_q80 & 0x3FFFFLL) << 14);
    int64_t tr_hi = r2_hi + (t_q80 >> 18) + (tr_lo >> 32);
    tr_lo = static_cast<int64_t>(static_cast<uint32_t>(tr_lo));

    int64_t th = kTan32HiQ62[m];
    auto tl = static_cast<int64_t>(kTan32Lo32[m]);
    int64_t num_lo = tl + tr_lo;
    int64_t num_hi = th + tr_hi + (num_lo >> 32);
    num_lo = static_cast<int64_t>(static_cast<uint32_t>(num_lo));

    int64_t prod_hi = 0LL, prod_lo = 0LL;
    mul_q62_q94(th, tl, tr_hi, tr_lo, prod_hi, prod_lo);
    int64_t den_lo = -prod_lo;
    int64_t den_hi = kQ62One - prod_hi + (den_lo >> 32);
    den_lo = static_cast<int64_t>(static_cast<uint32_t>(den_lo));

    neg_out = odd_q ? !neg_r : neg_r;
    // Select operands before a single div_q94 call to avoid 2x warp serialization across odd/even.
    int64_t a_hi = odd_q ? den_hi : num_hi;
    int64_t a_lo = odd_q ? den_lo : num_lo;
    int64_t b_hi = odd_q ? num_hi : den_hi;
    int64_t b_lo = odd_q ? num_lo : den_lo;
    return div_q94(a_hi, a_lo, b_hi, b_lo);
}

// Table-free unsigned Q64+Q128 sinh(x) for 2^-7 <= x < 1.0 (exact 53-bit x_q64 = x * 2^64):
// sinh(x) = x + x^3 * (1/6 + z/120 + z^2 * R(z)), R(z) degree-6 Chebyshev minimax in unsigned Q76.
// Uses __umul64hi (zero signed-shift fixups, zero memory loads; max rel err <= 2^-75.27).
FP64_EMU_DEVICE void eval_sinh_unit_q94(uint64_t x_q64, int64_t& out_hi, int64_t& out_lo) noexcept {
    constexpr uint64_t kC6Hi = 3074457345618258602ULL;
    constexpr uint64_t kC6Lo = 12297829382473034411ULL;
    constexpr uint64_t kC120Hi = 153722867280912930ULL;
    constexpr uint64_t kC120Lo = 2459565876494606882ULL;

    unsigned __int128 x2 = static_cast<unsigned __int128>(x_q64) * x_q64;
    auto z_hi = static_cast<uint64_t>(x2 >> 64);
    auto z_lo = static_cast<uint64_t>(x2);

    unsigned __int128 x3 = static_cast<unsigned __int128>(x_q64) * z_hi + __umul64hi(x_q64, z_lo);
    auto x3_hi = static_cast<uint64_t>(x3 >> 64);
    auto x3_lo = static_cast<uint64_t>(x3);

    uint64_t z2 = __umul64hi(z_hi, z_hi);
    uint64_t z32 = z_hi >> 32;
    uint64_t r = 212420547ULL + ((626332ULL * z32) >> 32);
    r = 57780340397ULL + ((r * z32) >> 32);
    r = 12133870456201ULL + __umul64hi(r, z_hi);
    r = 1892883791434326ULL + __umul64hi(r, z_hi);
    r = 208217217057744480ULL + __umul64hi(r, z_hi);
    r = 14991639628157603856ULL + __umul64hi(r, z_hi);
    uint64_t z2r_q76 = __umul64hi(z2, r);

    unsigned __int128 zp = static_cast<unsigned __int128>(z_hi) * kC120Hi +
                           __umul64hi(z_hi, kC120Lo) + __umul64hi(z_lo, kC120Hi);
    unsigned __int128 p128 = ((static_cast<unsigned __int128>(kC6Hi) << 64) | kC6Lo) + zp +
                             (static_cast<unsigned __int128>(z2r_q76) << 52);
    auto p_hi = static_cast<uint64_t>(p128 >> 64);
    auto p_lo = static_cast<uint64_t>(p128);

    unsigned __int128 t = static_cast<unsigned __int128>(x3_hi) * p_hi + __umul64hi(x3_hi, p_lo) +
                          __umul64hi(x3_lo, p_hi);
    auto t_hi = static_cast<uint64_t>(t >> 64);
    auto t_lo = static_cast<uint64_t>(t);
    uint64_t sum_hi = x_q64 + t_hi;
    uint64_t carry = (sum_hi < x_q64) ? 1ULL : 0ULL;
    out_hi = static_cast<int64_t>((carry << 62) | (sum_hi >> 2));
    out_lo = static_cast<int64_t>(static_cast<uint32_t>(((sum_hi & 3ULL) << 30) | (t_lo >> 34)));
}

// ~76-bit DD sin(r + y) for small |r| < 1/16.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
eval_sin_small_dd(ufp64_fast r, ufp64_fast y) noexcept {
    ufp64_fast z = fast_sqr(r);
    int64_t p = eval_horner_q62(to_q62_unit(z), kSinTailQ62);
    ufp64_fast tail = fast_add(y, fast_mul(fast_mul(r, z), from_q62(p)));
    ufp64_fast hi{};
    ufp64_fast lo{};
    two_sum_fast(r, tail, hi, lo);
    return {hi, lo};
}

// ~78-bit DD cos(r + y) for small |r| < 1/16.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
eval_cos_small_dd(ufp64_fast r, ufp64_fast y) noexcept {
    ufp64_fast z_hi{};
    ufp64_fast z_lo{};
    exact_mul_pair(r, r, z_hi, z_lo);
    ufp64_fast h_hi = fast_ldexp(z_hi, -1);
    ufp64_fast h_lo = fast_fma(r, y, fast_ldexp(z_lo, -1));
    int64_t p = eval_horner_q62(to_q62_unit(z_hi), kCosTailQ62);
    ufp64_fast tail = fast_fma(fast_sqr(z_hi), from_q62(p), -h_lo);
    ufp64_fast s_hi{};
    ufp64_fast s_e{};
    two_sum_fast(ufp64_fast{1.0}, -h_hi, s_hi, s_e);
    ufp64_fast out_hi{};
    ufp64_fast out_lo{};
    two_sum_fast(s_hi, fast_add(s_e, tail), out_hi, out_lo);
    return {out_hi, out_lo};
}

// ~115-bit double-double division (a_hi + a_lo) / (b_hi + b_lo) using a single fast_rcp.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
dd_div(ufp64_fast a_hi, ufp64_fast a_lo, ufp64_fast b_hi, ufp64_fast b_lo) noexcept {
    ufp64_fast inv_b = fast_rcp(b_hi);
    ufp64_fast q0 = fast_mul(a_hi, inv_b);
    ufp64_fast p_hi{};
    ufp64_fast p_lo{};
    exact_mul_pair(q0, b_hi, p_hi, p_lo);
    ufp64_fast d_hi{};
    ufp64_fast d_lo{};
    two_sum_fast(a_hi, -p_hi, d_hi, d_lo);
    ufp64_fast rem = fast_add(fast_sub(fast_add(d_hi, d_lo), p_lo), fast_fma(-q0, b_lo, a_lo));
    return {q0, fast_mul(rem, inv_b)};
}

// ~115-bit double-double reciprocal 1 / (b_hi + b_lo).
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
dd_rcp(ufp64_fast b_hi, ufp64_fast b_lo) noexcept {
    ufp64_fast q0 = fast_rcp(b_hi);
    ufp64_fast p_hi{};
    ufp64_fast p_lo{};
    exact_mul_pair(q0, b_hi, p_hi, p_lo);
    ufp64_fast d_hi{};
    ufp64_fast d_lo{};
    two_sum_fast(ufp64_fast{1.0}, -p_hi, d_hi, d_lo);
    ufp64_fast rem = fast_sub(fast_add(d_hi, d_lo), fast_fma(q0, b_lo, p_lo));
    return {q0, fast_mul(rem, q0)};
}

// ~115-bit double-double square root sqrt(a_hi + a_lo) for positive finite (a_hi + a_lo).
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
dd_sqrt(ufp64_fast a_hi, ufp64_fast a_lo) noexcept {
    ufp64_fast r0 = fast_sqrt(a_hi);
    ufp64_fast r2_hi{};
    ufp64_fast r2_lo{};
    exact_mul_pair(r0, r0, r2_hi, r2_lo);
    ufp64_fast d_hi{};
    ufp64_fast d_lo{};
    two_sum_fast(a_hi, -r2_hi, d_hi, d_lo);
    ufp64_fast rem = fast_add(fast_sub(fast_add(d_hi, d_lo), r2_lo), a_lo);
    return {r0, fast_div(rem, fast_ldexp(r0, 1))};
}

// ~78-bit DD log(1 + u_hi + u_lo) for positive finite (u_hi + u_lo).
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
log1p_dd_pos(ufp64_fast u_hi, ufp64_fast u_lo) noexcept {
    if (u_hi.exp < -9.0f) {
        ufp64_fast u2_hi{};
        ufp64_fast u2_lo{};
        exact_mul_pair(u_hi, u_hi, u2_hi, u2_lo);
        int64_t uq = to_q62_unit(u_hi);
        int64_t acc = kLog1pTailQ62[9];
        for (int i = 8; i >= 1; --i) {
            acc = mul_q62(acc, uq) + kLog1pTailQ62[i];
        }
        // Separate exact -u_hi^2 / 2 so fast_mul only touches O(u^3) <= 2^-15.6 * |u|.
        ufp64_fast h_hi = fast_ldexp(u2_hi, -1);
        ufp64_fast h_lo = fast_fma(u_hi, u_lo, fast_ldexp(u2_lo, -1));
        ufp64_fast tail =
            fast_add(fast_sub(u_lo, h_lo), fast_mul(fast_mul(u2_hi, u_hi), from_q62(acc)));
        ufp64_fast s_hi{};
        ufp64_fast s_e{};
        two_sum_fast(u_hi, -h_hi, s_hi, s_e);
        ufp64_fast r_hi{};
        ufp64_fast r_lo{};
        two_sum_fast(s_hi, fast_add(s_e, tail), r_hi, r_lo);
        return {r_hi, r_lo};
    }
    ufp64_fast s_hi{};
    ufp64_fast s_e{};
    if (u_hi.exp >= 60.0f) {
        s_hi = u_hi;
        s_e = fast_add(ufp64_fast{1.0}, u_lo);
    } else {
        two_sum_fast(ufp64_fast{1.0}, u_hi, s_hi, s_e);
        s_e = fast_add(s_e, u_lo);
    }
    auto dd = log_dd_fast<log_base::natural>(s_hi);
    return {dd.hi, iszero(s_e) ? dd.lo : fast_add(dd.lo, fast_div(s_e, s_hi))};
}

// ~80-bit Q62+Q94 polynomial evaluator: high terms in Q62+Lo32, tail terms in QTail (63..93).
template <int QTail, int NHi, int NTail>
FP64_EMU_DEVICE void eval_cheb_q94(
    int64_t t_hi,
    int64_t t_lo,
    const int64_t (&c_hi)[NHi],
    const int32_t (&c_lo)[NHi],
    const int64_t (&c_tail)[NTail],
    int64_t& out_hi,
    int64_t& out_lo
) noexcept {
    int64_t acc = eval_horner_q62(t_hi, c_tail);
    constexpr int sh = QTail - 62;
    int64_t hi = acc >> sh;
    int64_t lo = (acc & ((1LL << sh) - 1LL)) << (32 - sh);
    for (int k = NHi - 1; k >= 0; --k) {
        mul_q62_q94(hi, lo, t_hi, t_lo, hi, lo);
        lo += static_cast<int64_t>(c_lo[k]);
        hi += c_hi[k] + (lo >> 32);
        lo = static_cast<int64_t>(static_cast<uint32_t>(lo));
    }
    out_hi = hi;
    out_lo = lo;
}

// Convert non-overlapping DD (hi, lo) with |hi| <= 2 to Q62+Q94 signed pair.
FP64_EMU_DEVICE void
dd_to_q94(ufp64_fast hi_f, ufp64_fast lo_f, int64_t& out_hi, int64_t& out_lo) noexcept {
    uint64_t hh = 0ULL, lh = 0ULL;
    uint32_t hl = 0u, ll = 0u;
    to_q94_parts(hi_f, hh, hl);
    to_q94_parts(lo_f, lh, ll);
    int64_t lo = static_cast<int64_t>(hl) + static_cast<int64_t>(ll);
    out_hi = static_cast<int64_t>(hh) + static_cast<int64_t>(lh) + (lo >> 32);
    out_lo = static_cast<int64_t>(static_cast<uint32_t>(lo));
}

// ~74-bit DD erf(u_hi + u_lo) for |u_hi| <= 0.84375 via unified 20-segment Chebyshev table.
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
erf_small_dd(ufp64_fast u_hi, ufp64_fast u_lo) noexcept {
    ufp64_fast z_hi{}, z_lo{};
    exact_mul_pair(u_hi, u_hi, z_hi, z_lo);
    z_lo = fast_fma(fast_ldexp(u_hi, 1), u_lo, z_lo);
    int seg = (z_hi < ufp64_fast{0.25}) ? 0 : ((z_hi < ufp64_fast{0.5}) ? 1 : 2);
    ufp64_fast center =
        (seg == 0) ? ufp64_fast{-0.125} : ((seg == 1) ? ufp64_fast{-0.375} : ufp64_fast{-0.625});
    ufp64_fast d_hi{}, d_e{};
    two_sum_fast(z_hi, center, d_hi, d_e);
    int64_t t_hi = 0LL, t_lo = 0LL;
    dd_to_q94(fast_ldexp(d_hi, 3), fast_ldexp(fast_add(d_e, z_lo), 3), t_hi, t_lo);
    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_cheb_q94<kErfcUniQTail>(
        t_hi, t_lo, kErfcUniHiQ62[seg], kErfcUniLo32[seg], kErfcUniTailQ76[seg], p_hi, p_lo
    );
    auto p_dd = q94_to_dd(p_hi, p_lo);
    ufp64_fast r_hi{}, r_lo{};
    exact_mul_pair(u_hi, p_dd.hi, r_hi, r_lo);
    r_lo = fast_fma(u_hi, p_dd.lo, fast_fma(u_lo, p_dd.hi, r_lo));
    ufp64_fast out_hi{}, out_lo{};
    two_sum_fast(r_hi, r_lo, out_hi, out_lo);
    return {out_hi, out_lo};
}

// Unified convergent ~72-bit Q61+Q93 erfc(x) for -6 < x < 28 (single 20-segment eval_cheb_q94
// and single Stage-3 mul_q62_q94 shared by all warp lanes, direct 128-bit integer square for
// exp(-af^2), max rel err <= 2^-71.53).
FP64_EMU_NODISCARD FP64_EMU_DEVICE q93_result erfc_exact_q93(ufp64_fast af, bool neg_x) noexcept {
    int seg = 0;
    int64_t t_hi = 0LL, t_lo = 0LL;
    int64_t fac_hi = kQ62One, fac_lo = 0LL;
    int kind = 0;  // 0: u <= 0.84375, 1: (0.84375, 1.25], 2: u > 1.25
    if (af <= ufp64_fast{0.84375}) {
        uint64_t uh = 0ULL;
        uint32_t ul = 0u;
        to_q94_parts(af, uh, ul);
        fac_hi = static_cast<int64_t>(uh);
        fac_lo = static_cast<int64_t>(ul);
        int64_t z_hi = 0LL, z_lo = 0LL;
        mul_q62_q94(fac_hi, fac_lo, fac_hi, fac_lo, z_hi, z_lo);
        // seg 0: [0, 0.25) c=0.125; seg 1: [0.25, 0.5) c=0.375; seg 2: [0.5, 0.75) c=0.625
        seg = (z_hi < (1LL << 60)) ? 0 : ((z_hi < (1LL << 61)) ? 1 : 2);
        int64_t c_q62 = static_cast<int64_t>(2 * seg + 1) << 59;
        int64_t d_hi = z_hi - c_q62;
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 3) | ((static_cast<uint64_t>(z_lo) >> 29) & 7ULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 3) & 0xFFFFFFFFULL);
    } else if (af <= ufp64_fast{1.25}) {
        kind = 1;
        uint64_t uh = 0ULL;
        uint32_t ul = 0u;
        to_q94_parts(af, uh, ul);
        auto u_hi = static_cast<int64_t>(uh);
        auto u_lo = static_cast<int64_t>(ul);
        int64_t c_num = 154LL;
        if (af <= ufp64_fast{0.953125}) {
            seg = 3;
            c_num = 115LL;
        } else if (af <= ufp64_fast{1.046875}) {
            seg = 4;
            c_num = 128LL;
        } else if (af <= ufp64_fast{1.15625}) {
            seg = 5;
            c_num = 141LL;
        } else {
            seg = 6;
        }
        int64_t d_hi = u_hi - (c_num << 55);
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 4) | ((static_cast<uint64_t>(u_lo) >> 28) & 0xFULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(u_lo) << 4) & 0xFFFFFFFFULL);
    } else {
        kind = 2;
        auto e = static_cast<int32_t>(af.exp);
        auto rq = div_q94(1LL << (60 - e), 0LL, af.m, 0LL);
        q93_to_q94(rq, fac_hi, fac_lo);
        int32_t j =
            __float2int_rn(__int2float_rn(static_cast<int32_t>(fac_hi >> 32)) * 1.49011612e-8f);
        if (j < 1) j = 1;
        if (j > 13) j = 13;
        seg = 6 + j;
        int64_t d_hi = fac_hi - (static_cast<int64_t>(j) << 58);
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 5) | ((static_cast<uint64_t>(fac_lo) >> 27) & 0x1FULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(fac_lo) << 5) & 0xFFFFFFFFULL);
    }

    // Convergent across all warp lanes: Chebyshev evaluation + unified factor multiply.
    int64_t p_hi = 0LL, p_lo = 0LL;
    eval_cheb_q94<kErfcUniQTail>(
        t_hi, t_lo, kErfcUniHiQ62[seg], kErfcUniLo32[seg], kErfcUniTailQ76[seg], p_hi, p_lo
    );
    int64_t pf_hi = 0LL, pf_lo = 0LL;
    mul_q62_q94(p_hi, p_lo, fac_hi, fac_lo, pf_hi, pf_lo);

    if (kind == 0) {
        if (neg_x) {
            return {kQ62One + pf_hi, pf_lo, -2};
        }
        int64_t lo = -pf_lo;
        return {kQ62One - pf_hi + (lo >> 32), static_cast<int64_t>(static_cast<uint32_t>(lo)), -2};
    }
    if (kind == 1) {
        if (!neg_x) {
            return {pf_hi, pf_lo, -2};
        }
        int64_t ph_hi = 0LL, ph_lo = 0LL;
        shift_right_q93(pf_hi, pf_lo, 1u, ph_hi, ph_lo);
        int64_t lo = -ph_lo;
        return {kQ62One - ph_hi + (lo >> 32), static_cast<int64_t>(static_cast<uint32_t>(lo)), -1};
    }
    // Direct 128-bit integer square for -af^2 in Q62+Q94 (1.25 < af < 28 => e in [0, 4]):
    // af^2 * 2^94 = (af.m * af.m) >> (26 - 2*e), avoiding exact_mul_pair and 2x to_q94_parts.
    auto e = static_cast<int32_t>(af.exp);
    __uint128_t u2_94 = (static_cast<__uint128_t>(af.m) * static_cast<__uint128_t>(af.m)) >>
                        static_cast<uint32_t>(26 - 2 * e);
    __uint128_t neg_u2 = static_cast<__uint128_t>(0) - u2_94;
    auto x_lo = static_cast<uint32_t>(neg_u2);
    auto x_hi = static_cast<uint64_t>(neg_u2 >> 32);
    auto af_f = static_cast<float>(af);
    int32_t n = __float2int_rn(-(af_f * af_f) * 92.332482616893657f);
    auto ni = static_cast<int64_t>(n);
    int64_t diff_lo = static_cast<int64_t>(x_lo) - ni * kLn2_64Rem32 - ((ni * kLn2_64Rem64) >> 32);
    int64_t r_hi =
        static_cast<int64_t>(x_hi - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62)) +
        (diff_lo >> 32);
    auto r_lo = static_cast<int64_t>(static_cast<uint32_t>(diff_lo));
    auto ep = exp_eval_q93(r_hi, r_lo, n);

    int64_t v_hi = 0LL, v_lo = 0LL;
    mul_q62_q94(pf_hi, pf_lo, ep.hi_q61, ep.lo_q93, v_hi, v_lo);
    if (!neg_x) {
        return {v_hi, v_lo, ep.k - 1};
    }
    int64_t vs_hi = 0LL, vs_lo = 0LL;
    shift_right_q93(v_hi, v_lo, static_cast<uint32_t>(-ep.k), vs_hi, vs_lo);
    int64_t lo = -vs_lo;
    return {kQ62One - vs_hi + (lo >> 32), static_cast<int64_t>(static_cast<uint32_t>(lo)), -1};
}

// ~72-bit DD erfc(u_hi + u_lo) for positive u_hi in (0, 32], given precomputed neg_u2 = -(u^2).
// Used by erf() and normcdf() (and verify_math_rne Tier-1 probe).
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
erfc_pos_dd(ufp64_fast u_hi, ufp64_fast u_lo, ufp64_fast neg_u2_hi, ufp64_fast neg_u2_lo) noexcept {
    if (u_hi <= ufp64_fast{0.84375}) {
        auto e = erf_small_dd(u_hi, u_lo);
        ufp64_fast s_hi{}, s_e{};
        two_sum_fast(ufp64_fast{1.0}, -e.hi, s_hi, s_e);
        return {s_hi, fast_sub(s_e, e.lo)};
    }
    int seg = 0;
    int64_t t_hi = 0LL, t_lo = 0LL;
    double_double_pair inv_u{};
    bool gt125 = (u_hi > ufp64_fast{1.25});
    if (!gt125) {
        ufp64_fast neg_c = ufp64_fast{-1.203125};
        if (u_hi <= ufp64_fast{0.953125}) {
            seg = 3;
            neg_c = ufp64_fast{-0.8984375};
        } else if (u_hi <= ufp64_fast{1.046875}) {
            seg = 4;
            neg_c = ufp64_fast{-1.0};
        } else if (u_hi <= ufp64_fast{1.15625}) {
            seg = 5;
            neg_c = ufp64_fast{-1.1015625};
        } else {
            seg = 6;
        }
        ufp64_fast d_hi{}, d_e{};
        two_sum_fast(u_hi, neg_c, d_hi, d_e);
        dd_to_q94(fast_ldexp(d_hi, 4), fast_ldexp(fast_add(d_e, u_lo), 4), t_hi, t_lo);
    } else {
        inv_u = dd_rcp(u_hi, u_lo);
        int32_t j = __float2int_rn(static_cast<float>(inv_u.hi) * 16.0f);
        if (j < 1) j = 1;
        if (j > 13) j = 13;
        seg = 6 + j;
        ufp64_fast d_hi{}, d_e{};
        two_sum_fast(inv_u.hi, fast_ldexp(ufp64_fast{-j}, -4), d_hi, d_e);
        dd_to_q94(fast_ldexp(d_hi, 5), fast_ldexp(fast_add(d_e, inv_u.lo), 5), t_hi, t_lo);
    }
    int64_t g_hi = 0LL, g_lo = 0LL;
    eval_cheb_q94<kErfcUniQTail>(
        t_hi, t_lo, kErfcUniHiQ62[seg], kErfcUniLo32[seg], kErfcUniTailQ76[seg], g_hi, g_lo
    );
    auto g_dd = q94_to_dd(g_hi, g_lo);
    if (!gt125) return g_dd;
    ufp64_fast ex_hi{}, ex_lo{};
    exact_mul_pair(g_dd.hi, inv_u.hi, ex_hi, ex_lo);
    ex_lo = fast_fma(g_dd.hi, inv_u.lo, fast_fma(g_dd.lo, inv_u.hi, ex_lo));

    auto ep = exp_core_q93_dd(neg_u2_hi, neg_u2_lo, 0);
    auto y_dd = q93_to_dd(ep.hi_q61, ep.lo_q93, 0.0f);
    ufp64_fast v_hi{}, v_lo{};
    exact_mul_pair(ex_hi, y_dd.hi, v_hi, v_lo);
    v_lo = fast_fma(ex_hi, y_dd.lo, fast_fma(ex_lo, y_dd.hi, v_lo));
    return {fast_ldexp(v_hi, ep.k), fast_ldexp(v_lo, ep.k)};
}

// Single-division ~76-bit Q62+Q94 atan(lo / hi) for positive finite 0 < lo <= hi (d_e <= 60).
// Eliminates redundant divisions and Q94<->DD round-trips for both atan() and atan2().
FP64_EMU_NODISCARD FP64_EMU_DEVICE q93_result
atan_ratio_q94(ufp64_fast lo, ufp64_fast hi, bool& is_small_ratio) noexcept {
    int32_t d_e = static_cast<int32_t>(hi.exp) - static_cast<int32_t>(lo.exp);
    if (FP64_EMU_LIKELY(d_e <= 7)) {
        int64_t H = hi.m;
        int64_t L = (d_e == 0) ? lo.m : ptx::shift_right_arith64(lo.m, static_cast<uint32_t>(d_e));
        uint32_t L_lo = (d_e == 0)
                            ? 0u
                            : static_cast<uint32_t>(
                                  static_cast<uint64_t>(lo.m) << static_cast<uint32_t>(32 - d_e)
                              );
        float r_f = __int2float_rn(static_cast<int32_t>(L >> 32)) *
                    rcp_approx_f32(__int2float_rn(static_cast<int32_t>(H >> 32)));
        int32_t j = __float2int_rn(r_f * 64.0f);
        if (j < 0) j = 0;
        if (j > 64) j = 64;
        if (FP64_EMU_LIKELY(j >= 1)) {
            is_small_ratio = false;
            __int128 num128 = (static_cast<__int128>(L) << 6) - static_cast<__int128>(H) * j;
            __uint128_t den128 = (static_cast<__uint128_t>(H) << 6) +
                                 static_cast<__uint128_t>(L) * static_cast<uint32_t>(j);
            auto num_hi = static_cast<int64_t>(num128 >> 6);
            int64_t num_lo = static_cast<int64_t>((static_cast<uint64_t>(num128) & 0x3FULL) << 26) +
                             static_cast<int64_t>(L_lo);
            auto den_hi = static_cast<int64_t>(den128 >> 6);
            int64_t den_lo =
                static_cast<int64_t>((static_cast<uint64_t>(den128) & 0x3FULL) << 26) +
                static_cast<int64_t>((static_cast<uint64_t>(L_lo) * static_cast<uint32_t>(j)) >> 6);
            if (FP64_EMU_UNLIKELY(num_hi == 0LL && num_lo == 0LL)) {
                return {kAtan64HiQ62[j], static_cast<int64_t>(kAtan64Lo32[j]), -2};
            }
            auto t_q = div_q94(num_hi, num_lo, den_hi, den_lo);
            int64_t t_hi = 0LL, t_lo = 0LL;
            q93_to_q94(t_q, t_hi, t_lo);

            // |t| <= 1/128: evaluate atan(t) - t in Q83 via 5-term Q62 Horner (0 mul_q62_q94s).
            auto t_q69 = static_cast<int64_t>(
                (static_cast<uint64_t>(t_hi) << 7) | ((static_cast<uint64_t>(t_lo) >> 25) & 0x7FULL)
            );
            int64_t z_q76 = mul_q62(t_q69, t_q69);
            int64_t t3_q83 = mul_q62(t_q69, z_q76);
            int64_t z_q62 = z_q76 >> 14;
            int64_t tail_q83 = mul_q62(t3_q83, eval_horner_q62(z_q62, kAtan64TailQ62));

            int64_t sum_lo =
                static_cast<int64_t>(kAtan64Lo32[j]) + t_lo + ((tail_q83 & 0x1FFFFFLL) << 11);
            int64_t sum_hi = kAtan64HiQ62[j] + t_hi + (tail_q83 >> 21) + (sum_lo >> 32);
            return {sum_hi, static_cast<int64_t>(static_cast<uint32_t>(sum_lo)), -2};
        }
    }
    // Small ratio lo/hi < 1/128: single div_q94 + scaled odd series (rel err <= 2^-71).
    is_small_ratio = true;
    auto u_q = div_q94(lo.m, 0LL, hi.m, 0LL);
    u_q.exp_bias -= d_e;
    if (u_q.exp_bias <= -48) return u_q;
    auto u_q62 = static_cast<int64_t>(static_cast<uint64_t>(u_q.hi) << 1);
    int64_t z_norm = mul_q62(u_q62, u_q62);
    auto z_rsh = static_cast<uint32_t>(-2 * u_q.exp_bias - 2);
    int64_t z_q62 = (z_rsh < 63u) ? (z_norm >> z_rsh) : 0LL;
    int64_t uz_norm = mul_q62(u_q62, z_norm);
    int64_t tail_norm = mul_q62(uz_norm, eval_horner_q62(z_q62, kAtan64TailQ62));
    auto rsh = static_cast<uint32_t>(-2 * u_q.exp_bias - 1);
    int64_t th = 0LL, tl = 0LL;
    shift_right_q93(tail_norm, 0LL, rsh, th, tl);
    int64_t out_lo = u_q.lo + tl;
    int64_t out_hi = u_q.hi + th + (out_lo >> 32);
    return {out_hi, static_cast<int64_t>(static_cast<uint32_t>(out_lo)), u_q.exp_bias};
}

// ~76-bit DD atan(a_hi + a_lo) for positive finite (a_hi + a_lo) using 65-anchor table
// (|t|<=1/128). Used by asin()/acos() (and verify_math_rne Tier-1 probe).
FP64_EMU_NODISCARD FP64_EMU_DEVICE double_double_pair
atan_pos_dd(ufp64_fast a_hi, ufp64_fast a_lo) noexcept {
    if (a_hi.exp >= 85.0f) {
        return q94_to_dd(kAtanAnchorQ62[3], kAtanAnchorLo32[3]);
    }
    bool recip = (a_hi > ufp64_fast{1.0});
    ufp64_fast u_hi = a_hi;
    ufp64_fast u_lo = a_lo;
    if (recip) {
        double_double_pair r = dd_rcp(a_hi, a_lo);
        u_hi = r.hi;
        u_lo = r.lo;
    }
    int32_t j = __float2int_rn(static_cast<float>(u_hi) * 64.0f);
    if (j < 0) j = 0;
    if (j > 64) j = 64;

    double_double_pair t{};
    if (j == 0) {
        t = {u_hi, u_lo};
    } else {
        ufp64_fast cj = fast_ldexp(ufp64_fast{j}, -6);
        ufp64_fast num_hi{};
        ufp64_fast num_e{};
        two_sum_fast(u_hi, -cj, num_hi, num_e);
        ufp64_fast num_lo = fast_add(num_e, u_lo);

        ufp64_fast prod_hi{};
        ufp64_fast prod_lo{};
        exact_mul_pair(u_hi, cj, prod_hi, prod_lo);
        ufp64_fast den_hi{};
        ufp64_fast den_e{};
        two_sum_fast(ufp64_fast{1.0}, prod_hi, den_hi, den_e);
        ufp64_fast den_lo = fast_add(den_e, fast_fma(u_lo, cj, prod_lo));
        t = dd_div(num_hi, num_lo, den_hi, den_lo);
    }

    if (j == 0) {
        ufp64_fast z = fast_sqr(t.hi);
        int64_t p = eval_horner_q62(to_q62_unit(z), kAtan64TailQ62);
        ufp64_fast tail = fast_fma(fast_mul(t.hi, z), from_q62(p), t.lo);
        ufp64_fast res_hi{}, res_lo{};
        two_sum_fast(t.hi, tail, res_hi, res_lo);
        if (recip) {
            auto pio2 = q94_to_dd(kAtanAnchorQ62[3], kAtanAnchorLo32[3]);
            ufp64_fast d_hi{}, d_e{};
            two_sum_fast(pio2.hi, -res_hi, d_hi, d_e);
            return {d_hi, fast_add(d_e, fast_sub(pio2.lo, res_lo))};
        }
        return {res_hi, res_lo};
    }

    int64_t t_hi = 0LL, t_lo = 0LL;
    dd_to_q94(t.hi, t.lo, t_hi, t_lo);
    auto t_q69 = static_cast<int64_t>(
        (static_cast<uint64_t>(t_hi) << 7) | ((static_cast<uint64_t>(t_lo) >> 25) & 0x7FULL)
    );
    int64_t z_q76 = mul_q62(t_q69, t_q69);
    int64_t t3_q83 = mul_q62(t_q69, z_q76);
    int64_t z_q62 = z_q76 >> 14;
    int64_t tail_q83 = mul_q62(t3_q83, eval_horner_q62(z_q62, kAtan64TailQ62));

    int64_t sum_lo = static_cast<int64_t>(kAtan64Lo32[j]) + t_lo + ((tail_q83 & 0x1FFFFFLL) << 11);
    int64_t sum_hi = kAtan64HiQ62[j] + t_hi + (tail_q83 >> 21) + (sum_lo >> 32);
    sum_lo = static_cast<int64_t>(static_cast<uint32_t>(sum_lo));
    if (recip) {
        int64_t d_lo = static_cast<int64_t>(kAtanAnchorLo32[3]) - sum_lo;
        int64_t d_hi = kAtanAnchorQ62[3] - sum_hi + (d_lo >> 32);
        sum_hi = d_hi;
        sum_lo = static_cast<int64_t>(static_cast<uint32_t>(d_lo));
    }
    return q94_to_dd(sum_hi, sum_lo);
}

}  // namespace fp64_emu::detail::math

#endif  // FP64_EMU_DETAIL_MATH_KERNELS_CUH
