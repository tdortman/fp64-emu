#ifndef FP64_EMU_DETAIL_MATH_KERNELS_CUH
#define FP64_EMU_DETAIL_MATH_KERNELS_CUH

#include "../../ufp64.cuh"
#include "../config.cuh"
#include "../ptx.cuh"
#include "tables.cuh"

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

FP64_EMU_DEVICE void
two_sum_fast(ufp64_fast a, ufp64_fast b, ufp64_fast& s, ufp64_fast& e) noexcept {
    s = fast_add(a, b);
    ufp64_fast v = fast_sub(s, a);
    e = fast_add(fast_sub(a, fast_sub(s, v)), fast_sub(b, v));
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
            return fast_mul(ln_val, ufp64_fast{0x1.71547652b82fep+0});
        } else {
            return fast_mul(ln_val, ufp64_fast{0x1.bcb7b1526e50ep-2});
        }
    }

    auto rj = static_cast<uint64_t>(kInvCenterQ62[idx]);
    uint64_t prod_lo = mag * rj;
    uint64_t prod_hi = __umul64hi(mag, rj);
    auto u_q62 =
        static_cast<int64_t>(((prod_hi << 4) | (prod_lo >> 60)) - static_cast<uint64_t>(kQ62One));
    int64_t p = eval_horner_q62(u_q62, kLogTailQ62);
    int64_t v = static_cast<int64_t>(static_cast<uint64_t>(u_q62) << 6);
    int64_t ln1p_u = u_q62 + (mul_q62(mul_q62(v, v), p) >> 12);

    if constexpr (Base == log_base::natural) {
        if (e == 0) return from_q62(kLnCenterQ62[idx] + ln1p_u);
        if (e == -1) return from_q62((kLnCenterQ62[idx] - kLn2Q62) + ln1p_u);
        return fast_fma(
            ufp64_fast{e}, ufp64_fast{0x1.62e42fefa39efp-1}, from_q62(kLnCenterQ62[idx] + ln1p_u)
        );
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
            ufp64_fast{e}, ufp64_fast{0x1.34413509f79ffp-2}, from_q62(kLog10CenterQ62[idx] + l10u)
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
    ufp64_fast r = fast_add(r_hi, r_lo);
    ufp64_fast y = fast_add(fast_sub(r_hi, r), r_lo);
    out.r_small = r;
    out.y_small = y;
    out.is_small = (r.exp < -4.0f);
    out.r_q62 = out.is_small ? 0LL : to_q62_unit(r);
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE trig_reduction trig_reduce_fast(ufp64_fast xf) noexcept {
    if (FP64_EMU_LIKELY(xf.exp < 20.0f)) {
        int32_t k = __float2int_rn(static_cast<float>(xf) * 0.63661977236758138f);
        auto ki = static_cast<int64_t>(k);
        int64_t r_q62 = static_cast<int64_t>(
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

}  // namespace fp64_emu::detail::math

#endif  // FP64_EMU_DETAIL_MATH_KERNELS_CUH
