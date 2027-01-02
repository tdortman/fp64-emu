#ifndef FP64_EMU_DETAIL_MATH_BESSEL_CUH
#define FP64_EMU_DETAIL_MATH_BESSEL_CUH

// Correctly rounded 0-ULP IEEE-754 RNE Bessel functions (0 FP64 SASS, host == device):
//   cyl_bessel_i0, cyl_bessel_i1, j0, j1, y0, y1, jn, yn.

#include <fp64_emu/detail/math/bessel_tables.cuh>
#include <fp64_emu/detail/math/cr_mpf_bessel.cuh>
#include <fp64_emu/detail/math/cuda_extra.cuh>
#include <fp64_emu/detail/math/exp_log.cuh>
#include <fp64_emu/detail/math/kernels.cuh>
#include <fp64_emu/detail/math/trig.cuh>

#include <cmath>
#include <cstdint>

namespace fp64_emu::detail::math {

#if FP64_EMU_IS_DEVICE_CODE

// q93f and q93f_norm are defined in cuda_extra.cuh (included above).

FP64_EMU_NODISCARD FP64_EMU_DEVICE q93f q93f_from_ufp(ufp64_fast x) noexcept {
    if (iszero(x)) return {0LL, 0LL, -1000000};
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t ex = 0;
    detail::unpacked::normalize_60(x, neg, mag, ex);
    return {neg ? -static_cast<int64_t>(mag) : static_cast<int64_t>(mag), 0LL, ex};
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE q93f q93f_mul(q93f a, q93f b) noexcept {
    if (a.hi == 0LL || b.hi == 0LL) return {0LL, 0LL, -1000000};
    auto a1_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(a.hi) << 1) | (static_cast<uint64_t>(a.lo) >> 31)
    );
    auto a1_lo = static_cast<int64_t>((static_cast<uint64_t>(a.lo) << 1) & 0xFFFFFFFFULL);
    int64_t p_hi = 0LL, p_lo = 0LL;
    mul_q62_q94(a1_hi, a1_lo, b.hi, b.lo, p_hi, p_lo);
    return q93f_norm(p_hi, p_lo, a.e + b.e + 1);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE q93f q93f_mul_u32(q93f a, uint32_t k) noexcept {
    if (a.hi == 0LL || k == 0u) return {0LL, 0LL, -1000000};
    int32_t lz = __clz(k);
    uint64_t km = static_cast<uint64_t>(k) << static_cast<uint32_t>(29 + lz);
    int32_t ke = 31 - lz;
    return q93f_mul(a, {static_cast<int64_t>(km), 0LL, ke});
}

// Fast ~90-bit division by uint32_t d (1 <= d < 2^31) via FP32 rcp.approx + 2 integer Newton steps.
FP64_EMU_NODISCARD FP64_EMU_DEVICE q93f q93f_div_u32(q93f a, uint32_t d) noexcept {
    if (a.hi == 0LL) return {0LL, 0LL, -1000000};
    int32_t lz = __clz(d);
    // dm in [2^61, 2^62) represents m = d * 2^(lz - 31) in [1, 2) in Q61.
    auto dm = static_cast<int64_t>(static_cast<uint64_t>(d) << static_cast<uint32_t>(30 + lz));
    int32_t de = 31 - lz;
    float r0f = 0.0f;
    // __uint2float_rn(dm >> 38) is m * 2^23 in [2^23, 2^24); rcp * 2^23 is 1/m in (0.5, 1].
    asm("rcp.approx.ftz.f32 %0, %1;"
        : "=f"(r0f)
        : "f"(__uint2float_rn(static_cast<uint32_t>(static_cast<uint64_t>(dm) >> 38))));
    // Convert r0f * 2^23 (in (0.5, 1]) to Q61: scale by 2^53 -> __float2ll_rn(r0f * 0x1p53f) << 31?
    // Simpler: r0f * 2^54 is in (2^30, 2^31], exact uint32 << 31 gives Q62 (1/m in Q62 = [2^61,
    // 2^62])!
    auto r0_q62 = static_cast<int64_t>(__float2ull_rn(r0f * 0x1p54f)) << 31;  // ~23-bit 1/m in Q62
    // Step 1 (23 -> 46 bits): e1 = 1 - m*r0 in Q61, r1 = r0 + r0*e1 in Q62.
    int64_t e1_q61 = (1LL << 61) - mul_q62(dm, r0_q62);
    int64_t r1_q62 = r0_q62 + (mul_q62(r0_q62, e1_q61) << 1);
    // Step 2 (46 -> 92 bits): (m * r1) in Q61+Q93, err = 1 - m*r1 in Q61+Q93.
    int64_t mr_hi = 0LL, mr_lo = 0LL;
    mul_q62_q94(dm, 0LL, r1_q62, 0LL, mr_hi, mr_lo);
    int64_t elo = -mr_lo;
    int64_t ehi = (1LL << 61) - mr_hi + (elo >> 32);
    // Shift err << 1 to Q62+Q94 so corr = r1 * err is directly in Q62+Q94:
    auto elo_u = static_cast<uint64_t>(static_cast<uint32_t>(elo));
    auto e2_hi = static_cast<int64_t>((static_cast<uint64_t>(ehi) << 1) | (elo_u >> 31));
    auto e2_lo = static_cast<int64_t>((elo_u << 1) & 0xFFFFFFFFULL);
    int64_t c_hi = 0LL, c_lo = 0LL;
    mul_q62_q94(r1_q62, 0LL, e2_hi, e2_lo, c_hi, c_lo);
    int64_t inv_hi = r1_q62 + c_hi;
    int64_t inv_lo = c_lo;
    // inv is (1/m) in Q62+Q94 (value = inv * 2^(-62)), so a / d = a * inv * 2^(-de).
    int64_t out_hi = 0LL, out_lo = 0LL;
    mul_q62_q94(a.hi, a.lo, inv_hi, inv_lo, out_hi, out_lo);
    return q93f_norm(out_hi, out_lo, a.e - de);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE q93f q93f_add(q93f a, q93f b) noexcept {
    if (a.hi == 0LL) return b;
    if (b.hi == 0LL) return a;
    if (b.e > a.e) {
        q93f tmp = a;
        a = b;
        b = tmp;
    }
    int32_t de = a.e - b.e;
    if (de >= 92) return a;
    int64_t bh = 0LL, bl = 0LL;
    shift_right_q93(b.hi, b.lo, static_cast<uint32_t>(de), bh, bl);
    int64_t slo = a.lo + bl;
    int64_t shi = a.hi + bh + (slo >> 32);
    return q93f_norm(shi, static_cast<int64_t>(static_cast<uint32_t>(slo)), a.e);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE q93f q93f_sub(q93f a, q93f b) noexcept {
    if (b.hi == 0LL) return a;
    int64_t nlo = -b.lo;
    q93f nb{-b.hi + (nlo >> 32), static_cast<int64_t>(static_cast<uint32_t>(nlo)), b.e};
    return q93f_add(a, nb);
}

template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool q93f_try_finish(q93f a, uint32_t margin, T& out) noexcept {
    if (a.hi == 0LL) return false;
    bool neg = (a.hi < 0LL);
    int64_t ah = a.hi, al = a.lo;
    if (neg) {
        int64_t nlo = -al;
        ah = -ah + (nlo >> 32);
        al = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }
    if (!try_finish_rne_q93<T>(ah, al, a.e, margin, out)) return false;
    if (neg) out = -out;
    return true;
}

// Generic Q61+Q93 Chebyshev polynomial evaluator (NHI hi coeffs in Q61+Q93, NTAIL tail in QTAIL).
template <int NHI, int NTAIL, int QTAIL>
FP64_EMU_DEVICE void eval_bessel_poly_q93(
    int64_t t_hi,
    int64_t t_lo,
    const int64_t (&c_hi)[NHI],
    const uint32_t (&c_lo)[NHI],
    const int64_t (&c_tail)[NTAIL],
    int64_t& out_hi,
    int64_t& out_lo
) noexcept {
    int64_t acc = c_tail[NTAIL - 1];
    #pragma unroll
    for (int i = NTAIL - 2; i >= 0; --i) {
        acc = c_tail[i] + mul_q62(acc, t_hi);
    }
    constexpr int kSh = QTAIL - 61;
    constexpr int64_t kMask = (1LL << kSh) - 1LL;
    int64_t p_hi = acc >> kSh;
    int64_t p_lo = (acc & kMask) << (32 - kSh);

    #pragma unroll
    for (int i = NHI - 1; i >= 0; --i) {
        int64_t prod_hi = 0LL, prod_lo = 0LL;
        mul_q62_q94(p_hi, p_lo, t_hi, t_lo, prod_hi, prod_lo);
        int64_t lo = static_cast<int64_t>(c_lo[i]) + prod_lo;
        p_hi = c_hi[i] + prod_hi + (lo >> 32);
        p_lo = static_cast<int64_t>(static_cast<uint32_t>(lo));
    }
    out_hi = p_hi;
    out_lo = p_lo;
}

// Compute 1/sqrt(x) in normalized Q61+Q93 using rsqrt_estimate + 1 integer Q93 Newton step.
// Returns (u_q61 in [2^61, 2^62), u_l32, eu) so 1/sqrt(x) = (u_q61 + u_l32*2^-32) * 2^(eu - 61).
FP64_EMU_DEVICE void
rsqrt_q93_norm(ufp64_fast x, int64_t& u_q61, int64_t& u_l32, int32_t& eu) noexcept {
    bool neg_x = false;
    uint64_t xm = 0ULL;
    int32_t ex = 0;
    detail::unpacked::normalize_60(x, neg_x, xm, ex);
    auto x_q61 = static_cast<int64_t>(xm << 1);

    ufp64_fast u0 = detail::unpacked::rsqrt_estimate(x);
    bool neg_u = false;
    uint64_t um = 0ULL;
    detail::unpacked::normalize_60(u0, neg_u, um, eu);
    auto u0_q61 = static_cast<int64_t>(um << 1);

    int64_t u2_hi = 0LL, u2_lo = 0LL;
    mul_q62_q94(u0_q61, 0LL, u0_q61, 0LL, u2_hi, u2_lo);
    int64_t xu2_hi = 0LL, xu2_lo = 0LL;
    mul_q62_q94(x_q61, 0LL, u2_hi, u2_lo, xu2_hi, xu2_lo);
    int32_t sh_p = ex + 2 * eu;
    int64_t p_hi = xu2_hi, p_lo = xu2_lo;
    if (sh_p > 0) {
        auto s = static_cast<uint32_t>(sh_p);
        p_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(xu2_hi) << s) | (static_cast<uint64_t>(xu2_lo) >> (32u - s))
        );
        p_lo = static_cast<int64_t>((static_cast<uint64_t>(xu2_lo) << s) & 0xFFFFFFFFULL);
    } else if (sh_p < 0) {
        shift_right_q93(xu2_hi, xu2_lo, static_cast<uint32_t>(-sh_p), p_hi, p_lo);
    }
    int64_t rlo = -p_lo;
    int64_t rhi = (1LL << 59) - p_hi + (rlo >> 32);
    auto rlo_u = static_cast<uint64_t>(static_cast<uint32_t>(rlo));
    auto h_hi = static_cast<int64_t>((static_cast<uint64_t>(rhi) << 2) | (rlo_u >> 30));
    auto h_lo = static_cast<int64_t>((rlo_u << 2) & 0xFFFFFFFFULL);
    int64_t c_hi = 0LL, c_lo = 0LL;
    mul_q62_q94(u0_q61, 0LL, h_hi, h_lo, c_hi, c_lo);
    u_q61 = u0_q61 + c_hi;
    u_l32 = c_lo;
    if (u_q61 < (1LL << 61)) {
        u_q61 = (u_q61 << 1) | (u_l32 >> 31);
        u_l32 = (u_l32 << 1) & 0xFFFFFFFFLL;
        --eu;
    } else if (u_q61 >= (1LL << 62)) {
        u_l32 = ((u_q61 & 1LL) << 31) | (u_l32 >> 1);
        u_q61 >>= 1;
        ++eu;
    }
}

// Compute signed |p_hi| with adaptive margin for oscillatory functions (J0, J1, Y0, Y1) whose
// absolute error is <= 2^-abs_bits. Near zeros where |p_hi| is small, shifts margin up so
// near-root cancellations safely escalate to the MPF cold path.
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE bool try_finish_bessel_abs(
    int64_t hi_q61,
    int64_t lo_q93,
    int32_t exp_bias,
    int32_t min_top_bit,
    uint32_t base_margin,
    T& out
) noexcept {
    bool neg = (hi_q61 < 0LL);
    int64_t ah = hi_q61;
    int64_t al = lo_q93;
    if (neg) {
        int64_t nlo = -al;
        ah = -ah + (nlo >> 32);
        al = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }
    if (ah == 0LL) return false;
    int32_t lz = __clzll(static_cast<unsigned long long>(ah));
    // Scale base_margin by leading-zero cancellation drop; allow up to 1u<<29 (< 0.125 ULP).
    int32_t drop = lz - 3;  // 0 when ah in [2^60, 2^61)
    if (drop > (61 - min_top_bit)) return false;
    uint32_t eff_margin = (drop > 0) ? (base_margin << static_cast<uint32_t>(drop)) : base_margin;
    if (eff_margin >= (1u << 29)) return false;
    if (!try_finish_rne_q93<T>(ah, al, exp_bias, eff_margin, out)) return false;
    if (neg) out = -out;
    return true;
}

// Unified Hankel asymptotic for x >= 16:
//   Order 0, !IsY: J0 = (1/sqrt(pi*x)) * ((P+Q)*cos(x) + (P-Q)*sin(x))
//   Order 0,  IsY: Y0 = (1/sqrt(pi*x)) * ((-P+Q)*cos(x) + (P+Q)*sin(x))
//   Order 1, !IsY: J1 = (1/sqrt(pi*x)) * ((-P+Q)*cos(x) + (P+Q)*sin(x))
//   Order 1,  IsY: Y1 = (1/sqrt(pi*x)) * ((-P-Q)*cos(x) + (-P+Q)*sin(x))
template <int Order, bool IsY>
FP64_EMU_DEVICE_NOINLINE bool
eval_hankel_q93(ufp64_fast ax, int64_t& out_hi, int64_t& out_lo, int32_t& out_eb) noexcept {
    // 1. Reduce angle x mod pi/2 (exact Payne-Hanek for huge x!) and evaluate sin(x), cos(x).
    auto tr = trig_reduce_q94(ax);
    if (FP64_EMU_UNLIKELY(tr.fallback)) return false;
    int64_t r_hi = tr.r_hi, r_lo = tr.r_lo;
    if (FP64_EMU_UNLIKELY(tr.is_small)) {
        uint64_t rh = 0ULL, yh = 0ULL;
        uint32_t rl = 0u, yl = 0u;
        to_q94_parts(tr.r_small, rh, rl);
        to_q94_parts(tr.y_small, yh, yl);
        int64_t slo = static_cast<int64_t>(rl) + static_cast<int64_t>(yl);
        r_hi = static_cast<int64_t>(rh) + static_cast<int64_t>(yh) + (slo >> 32);
        r_lo = static_cast<int64_t>(static_cast<uint32_t>(slo));
    }
    int64_t sr_hi = 0LL, sr_lo = 0LL, cr_hi = 0LL, cr_lo = 0LL;
    eval_sincos_q94(r_hi, r_lo, sr_hi, sr_lo, cr_hi, cr_lo);
    // Apply quadrant tr.q (0..3) to get (sin(ax), cos(ax)) in Q62+Q94:
    bool swap_sc = (tr.q & 1u) != 0u;
    int64_t s_q62 = swap_sc ? cr_hi : sr_hi;
    int64_t s_lo = swap_sc ? cr_lo : sr_lo;
    int64_t c_q62 = swap_sc ? sr_hi : cr_hi;
    int64_t c_lo = swap_sc ? sr_lo : cr_lo;
    if ((tr.q & 2u) != 0u) {
        int64_t nlo = -s_lo;
        s_q62 = -s_q62 + (nlo >> 32);
        s_lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }
    if (tr.q == 1u || tr.q == 2u) {
        int64_t nlo = -c_lo;
        c_q62 = -c_q62 + (nlo >> 32);
        c_lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }
    // Shift Q62 -> Q61 (>>1) so sin/cos are in Q61+Q93 (value = q61 * 2^-61).
    int64_t sx_hi = s_q62 >> 1;
    int64_t sx_lo = ((s_q62 & 1LL) << 31) | (s_lo >> 1);
    int64_t cx_hi = c_q62 >> 1;
    int64_t cx_lo = ((c_q62 & 1LL) << 31) | (c_lo >> 1);

    // 2. inv_x = 1 / ax in Q61+Q93 (for ax >= 16, inv_x <= 1/16).
    bool neg_a = false;
    uint64_t am = 0ULL;
    int32_t ea = 0;
    detail::unpacked::normalize_60(ax, neg_a, am, ea);
    auto rq = div_q94(1LL << 60, 0LL, static_cast<int64_t>(am), 0LL);
    int64_t inv_m_hi = 0LL, inv_m_lo = 0LL;
    q93_to_q94(rq, inv_m_hi, inv_m_lo);  // in [2^61, 2^62] = Q62 * 2^0; value = (inv_m)*2^(-ea-62)
    // Shift right by (ea) to get 1/x directly in Q62+Q94 (value <= 1/16 -> < 2^58).
    int64_t inv_hi = 0LL, inv_lo = 0LL;
    if (ea < 60) {
        shift_right_q93(inv_m_hi, inv_m_lo, static_cast<uint32_t>(ea), inv_hi, inv_lo);
    }

    // 3. z = 1/x^2 in [0, 1/256] (Q62+Q94), 8 segments of width 1/2048 (2^51 in Q62):
    int64_t z_hi = 0LL, z_lo = 0LL;
    mul_q62_q94(inv_hi, inv_lo, inv_hi, inv_lo, z_hi, z_lo);
    auto seg = static_cast<int32_t>(z_hi >> 51);
    if (seg > 7) seg = 7;
    int64_t c_q62_seg = static_cast<int64_t>(2 * seg + 1) << 50;
    int64_t d_hi = z_hi - c_q62_seg;
    auto t_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(d_hi) << 12) | ((static_cast<uint64_t>(z_lo) >> 20) & 0xFFFULL)
    );
    auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 12) & 0xFFFFFFFFULL);

    // 4. Evaluate P(z) and Q_poly(z) in Q61+Q93, then Q = Q_poly * (1/x) in Q61+Q93.
    int64_t P_hi = 0LL, P_lo = 0LL, Qp_hi = 0LL, Qp_lo = 0LL;
    if constexpr (Order == 0) {
        eval_bessel_poly_q93<3, 5, kHankelP0TailQ>(
            t_hi, t_lo, kHankelP0Hi[seg], kHankelP0Lo[seg], kHankelP0Tail[seg], P_hi, P_lo
        );
        eval_bessel_poly_q93<3, 5, kHankelQ0TailQ>(
            t_hi, t_lo, kHankelQ0Hi[seg], kHankelQ0Lo[seg], kHankelQ0Tail[seg], Qp_hi, Qp_lo
        );
    } else {
        eval_bessel_poly_q93<3, 5, kHankelP1TailQ>(
            t_hi, t_lo, kHankelP1Hi[seg], kHankelP1Lo[seg], kHankelP1Tail[seg], P_hi, P_lo
        );
        eval_bessel_poly_q93<3, 5, kHankelQ1TailQ>(
            t_hi, t_lo, kHankelQ1Hi[seg], kHankelQ1Lo[seg], kHankelQ1Tail[seg], Qp_hi, Qp_lo
        );
    }
    int64_t Q_hi = 0LL, Q_lo = 0LL;
    mul_q62_q94(Qp_hi, Qp_lo, inv_hi, inv_lo, Q_hi, Q_lo);

    // 5. Form (P + Q) and (P - Q) in Q61+Q93, then combine with (cos x, sin x).
    int64_t pq_lo = P_lo + Q_lo;
    int64_t pq_hi = P_hi + Q_hi + (pq_lo >> 32);
    pq_lo = static_cast<int64_t>(static_cast<uint32_t>(pq_lo));

    int64_t pmq_lo = P_lo - Q_lo;
    int64_t pmq_hi = P_hi - Q_hi + (pmq_lo >> 32);
    pmq_lo = static_cast<int64_t>(static_cast<uint32_t>(pmq_lo));

    int64_t ca_hi = 0LL, ca_lo = 0LL, sa_hi = 0LL, sa_lo = 0LL;
    if constexpr (Order == 0 && !IsY) {
        ca_hi = pq_hi;
        ca_lo = pq_lo;
        sa_hi = pmq_hi;
        sa_lo = pmq_lo;
    } else if constexpr (Order == 1 && IsY) {
        int64_t n1 = -pq_lo;
        ca_hi = -pq_hi + (n1 >> 32);
        ca_lo = static_cast<int64_t>(static_cast<uint32_t>(n1));
        int64_t n2 = -pmq_lo;
        sa_hi = -pmq_hi + (n2 >> 32);
        sa_lo = static_cast<int64_t>(static_cast<uint32_t>(n2));
    } else {
        int64_t n1 = -pmq_lo;
        ca_hi = -pmq_hi + (n1 >> 32);
        ca_lo = static_cast<int64_t>(static_cast<uint32_t>(n1));
        sa_hi = pq_hi;
        sa_lo = pq_lo;
    }
    // Multiply by cos(x), sin(x) (both Q61+Q93): mul_q62_q94 scales by 2^-62 => result in Q60+Q92!
    int64_t t1_hi = 0LL, t1_lo = 0LL, t2_hi = 0LL, t2_lo = 0LL;
    mul_q62_q94(ca_hi, ca_lo, cx_hi, cx_lo, t1_hi, t1_lo);
    mul_q62_q94(sa_hi, sa_lo, sx_hi, sx_lo, t2_hi, t2_lo);
    int64_t comb_lo = t1_lo + t2_lo;
    int64_t comb_hi = t1_hi + t2_hi + (comb_lo >> 32);
    comb_lo = static_cast<int64_t>(static_cast<uint32_t>(comb_lo));

    // 6. Multiply by 1/sqrt(pi * x) = (1/sqrt(pi)) * (1/sqrt(x)):
    int64_t rsq_hi = 0LL, rsq_lo = 0LL;
    int32_t e_rsq = 0;
    rsqrt_q93_norm(ax, rsq_hi, rsq_lo, e_rsq);
    constexpr int64_t kInvSqrtPiQ61Hi = 1300932607094779153LL;
    constexpr int64_t kInvSqrtPiQ61Lo = 2923073872LL;
    int64_t sc_hi = 0LL, sc_lo = 0LL;
    mul_q62_q94(rsq_hi, rsq_lo, kInvSqrtPiQ61Hi, kInvSqrtPiQ61Lo, sc_hi, sc_lo);
    // Shift sc (<= 0.564*2^61) left by 1 into Q61 and comb (|comb| <= 1.5*2^60) left by 1 into Q61
    // so product stays near bit 60 (no wasted leading zeros for try_finish_bessel_abs!).
    auto sc2_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(sc_hi) << 1) | (static_cast<uint64_t>(sc_lo) >> 31)
    );
    auto sc2_lo = static_cast<int64_t>((static_cast<uint64_t>(sc_lo) << 1) & 0xFFFFFFFFULL);
    auto cb2_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(comb_hi) << 1) | (static_cast<uint64_t>(comb_lo) >> 31)
    );
    auto cb2_lo = static_cast<int64_t>((static_cast<uint64_t>(comb_lo) << 1) & 0xFFFFFFFFULL);
    // sc2 is Q61 * 2^e_rsq, cb2 is Q61 * 2^0 => mul_q62_q94 gives Q60 * 2^e_rsq => try_finish eb =
    // e_rsq!
    mul_q62_q94(cb2_hi, cb2_lo, sc2_hi, sc2_lo, out_hi, out_lo);
    out_eb = e_rsq;
    return true;
}

// Fused Hankel pair (Order 0 AND Order 1 simultaneously) for x >= 16: ONE trig_reduce_q94,
// ONE eval_sincos_q94, ONE div_q94, ONE rsqrt_q93_norm!
template <bool IsY>
FP64_EMU_DEVICE_NOINLINE bool eval_hankel_pair_q93(
    ufp64_fast ax,
    int64_t& o0_hi,
    int64_t& o0_lo,
    int64_t& o1_hi,
    int64_t& o1_lo,
    int32_t& out_eb
) noexcept {
    auto tr = trig_reduce_q94(ax);
    if (FP64_EMU_UNLIKELY(tr.fallback)) return false;
    int64_t r_hi = tr.r_hi, r_lo = tr.r_lo;
    if (FP64_EMU_UNLIKELY(tr.is_small)) {
        uint64_t rh = 0ULL, yh = 0ULL;
        uint32_t rl = 0u, yl = 0u;
        to_q94_parts(tr.r_small, rh, rl);
        to_q94_parts(tr.y_small, yh, yl);
        int64_t slo = static_cast<int64_t>(rl) + static_cast<int64_t>(yl);
        r_hi = static_cast<int64_t>(rh) + static_cast<int64_t>(yh) + (slo >> 32);
        r_lo = static_cast<int64_t>(static_cast<uint32_t>(slo));
    }
    int64_t sr_hi = 0LL, sr_lo = 0LL, cr_hi = 0LL, cr_lo = 0LL;
    eval_sincos_q94(r_hi, r_lo, sr_hi, sr_lo, cr_hi, cr_lo);
    bool swap_sc = (tr.q & 1u) != 0u;
    int64_t s_q62 = swap_sc ? cr_hi : sr_hi;
    int64_t s_lo = swap_sc ? cr_lo : sr_lo;
    int64_t c_q62 = swap_sc ? sr_hi : cr_hi;
    int64_t c_lo = swap_sc ? sr_lo : cr_lo;
    if ((tr.q & 2u) != 0u) {
        int64_t nlo = -s_lo;
        s_q62 = -s_q62 + (nlo >> 32);
        s_lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }
    if (tr.q == 1u || tr.q == 2u) {
        int64_t nlo = -c_lo;
        c_q62 = -c_q62 + (nlo >> 32);
        c_lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }
    int64_t sx_hi = s_q62 >> 1;
    int64_t sx_lo = ((s_q62 & 1LL) << 31) | (s_lo >> 1);
    int64_t cx_hi = c_q62 >> 1;
    int64_t cx_lo = ((c_q62 & 1LL) << 31) | (c_lo >> 1);

    bool neg_a = false;
    uint64_t am = 0ULL;
    int32_t ea = 0;
    detail::unpacked::normalize_60(ax, neg_a, am, ea);
    auto rq = div_q94(1LL << 60, 0LL, static_cast<int64_t>(am), 0LL);
    int64_t inv_m_hi = 0LL, inv_m_lo = 0LL;
    q93_to_q94(rq, inv_m_hi, inv_m_lo);
    int64_t inv_hi = 0LL, inv_lo = 0LL;
    if (ea < 60) shift_right_q93(inv_m_hi, inv_m_lo, static_cast<uint32_t>(ea), inv_hi, inv_lo);

    int64_t z_hi = 0LL, z_lo = 0LL;
    mul_q62_q94(inv_hi, inv_lo, inv_hi, inv_lo, z_hi, z_lo);
    auto seg = static_cast<int32_t>(z_hi >> 51);
    if (seg > 7) seg = 7;
    int64_t d_hi = z_hi - (static_cast<int64_t>(2 * seg + 1) << 50);
    auto t_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(d_hi) << 12) | ((static_cast<uint64_t>(z_lo) >> 20) & 0xFFFULL)
    );
    auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 12) & 0xFFFFFFFFULL);

    int64_t rsq_hi = 0LL, rsq_lo = 0LL;
    int32_t e_rsq = 0;
    rsqrt_q93_norm(ax, rsq_hi, rsq_lo, e_rsq);
    constexpr int64_t kInvSqrtPiQ61Hi = 1300932607094779153LL;
    constexpr int64_t kInvSqrtPiQ61Lo = 2923073872LL;
    int64_t sc_hi = 0LL, sc_lo = 0LL;
    mul_q62_q94(rsq_hi, rsq_lo, kInvSqrtPiQ61Hi, kInvSqrtPiQ61Lo, sc_hi, sc_lo);
    auto sc2_hi = static_cast<int64_t>(
        (static_cast<uint64_t>(sc_hi) << 1) | (static_cast<uint64_t>(sc_lo) >> 31)
    );
    auto sc2_lo = static_cast<int64_t>((static_cast<uint64_t>(sc_lo) << 1) & 0xFFFFFFFFULL);

    auto finish_ord = [&](int64_t P_hi,
                          int64_t P_lo,
                          int64_t Qp_hi,
                          int64_t Qp_lo,
                          bool is_ord1,
                          int64_t& out_h,
                          int64_t& out_l) {
        int64_t Q_hi = 0LL, Q_lo = 0LL;
        mul_q62_q94(Qp_hi, Qp_lo, inv_hi, inv_lo, Q_hi, Q_lo);
        int64_t pq_lo = P_lo + Q_lo;
        int64_t pq_hi = P_hi + Q_hi + (pq_lo >> 32);
        pq_lo = static_cast<int64_t>(static_cast<uint32_t>(pq_lo));
        int64_t pmq_lo = P_lo - Q_lo;
        int64_t pmq_hi = P_hi - Q_hi + (pmq_lo >> 32);
        pmq_lo = static_cast<int64_t>(static_cast<uint32_t>(pmq_lo));
        int64_t ca_hi = 0LL, ca_lo = 0LL, sa_hi = 0LL, sa_lo = 0LL;
        if (!is_ord1 && !IsY) {
            ca_hi = pq_hi;
            ca_lo = pq_lo;
            sa_hi = pmq_hi;
            sa_lo = pmq_lo;
        } else if (is_ord1 && IsY) {
            int64_t n1 = -pq_lo;
            ca_hi = -pq_hi + (n1 >> 32);
            ca_lo = static_cast<int64_t>(static_cast<uint32_t>(n1));
            int64_t n2 = -pmq_lo;
            sa_hi = -pmq_hi + (n2 >> 32);
            sa_lo = static_cast<int64_t>(static_cast<uint32_t>(n2));
        } else {
            int64_t n1 = -pmq_lo;
            ca_hi = -pmq_hi + (n1 >> 32);
            ca_lo = static_cast<int64_t>(static_cast<uint32_t>(n1));
            sa_hi = pq_hi;
            sa_lo = pq_lo;
        }
        int64_t t1_hi = 0LL, t1_lo = 0LL, t2_hi = 0LL, t2_lo = 0LL;
        mul_q62_q94(ca_hi, ca_lo, cx_hi, cx_lo, t1_hi, t1_lo);
        mul_q62_q94(sa_hi, sa_lo, sx_hi, sx_lo, t2_hi, t2_lo);
        int64_t comb_lo = t1_lo + t2_lo;
        int64_t comb_hi = t1_hi + t2_hi + (comb_lo >> 32);
        comb_lo = static_cast<int64_t>(static_cast<uint32_t>(comb_lo));
        auto cb2_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(comb_hi) << 1) | (static_cast<uint64_t>(comb_lo) >> 31)
        );
        auto cb2_lo = static_cast<int64_t>((static_cast<uint64_t>(comb_lo) << 1) & 0xFFFFFFFFULL);
        mul_q62_q94(cb2_hi, cb2_lo, sc2_hi, sc2_lo, out_h, out_l);
    };

    int64_t P0_h = 0LL, P0_l = 0LL, Q0_h = 0LL, Q0_l = 0LL;
    eval_bessel_poly_q93<3, 5, kHankelP0TailQ>(
        t_hi, t_lo, kHankelP0Hi[seg], kHankelP0Lo[seg], kHankelP0Tail[seg], P0_h, P0_l
    );
    eval_bessel_poly_q93<3, 5, kHankelQ0TailQ>(
        t_hi, t_lo, kHankelQ0Hi[seg], kHankelQ0Lo[seg], kHankelQ0Tail[seg], Q0_h, Q0_l
    );
    finish_ord(P0_h, P0_l, Q0_h, Q0_l, false, o0_hi, o0_lo);

    int64_t P1_h = 0LL, P1_l = 0LL, Q1_h = 0LL, Q1_l = 0LL;
    eval_bessel_poly_q93<3, 5, kHankelP1TailQ>(
        t_hi, t_lo, kHankelP1Hi[seg], kHankelP1Lo[seg], kHankelP1Tail[seg], P1_h, P1_l
    );
    eval_bessel_poly_q93<3, 5, kHankelQ1TailQ>(
        t_hi, t_lo, kHankelQ1Hi[seg], kHankelQ1Lo[seg], kHankelQ1Tail[seg], Q1_h, Q1_l
    );
    finish_ord(P1_h, P1_l, Q1_h, Q1_l, true, o1_hi, o1_lo);

    out_eb = e_rsq;
    return true;
}

// Unified I0 / I1 fast evaluator (Order in {0, 1}).
template <typename T, int Order>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE T bessel_i_dev(T x) noexcept {
    if (isnan(x)) return x;
    bool neg = signbit(x);
    if (iszero(x)) {
        return (Order == 0) ? T::from_raw(detail::unpacked::kOne, 0.0f) : x;
    }
    if (isinf(x)) {
        return T::from_raw(
            (Order == 1 && neg) ? -detail::unpacked::kOne : detail::unpacked::kOne,
            detail::unpacked::kInf
        );
    }
    ufp64_fast ax = to_fast(abs(x));
    if (ax >= ufp64_fast{715.0}) {
        return T::from_raw(
            (Order == 1 && neg) ? -detail::unpacked::kOne : detail::unpacked::kOne,
            detail::unpacked::kInf
        );
    }
    T out{};
    if (ax <= ufp64_fast{1.0}) {
        // Table-free [0, 1] polynomial in z = x^2 (t = 2*z - 1 in [-1, 1]):
        auto e = static_cast<int32_t>(ax.exp);
        if (Order == 0 && e < -30) return T::from_raw(detail::unpacked::kOne, 0.0f);
        if (Order == 1 && e < -30) return detail::math::finish<T>(fast_ldexp(to_fast(x), -1));
        int64_t z_hi = 0LL, z_lo = 0LL;
        if (e > -51) {
            auto sh = static_cast<uint32_t>(26 - 2 * e);
            unsigned __int128 z94 =
                (static_cast<unsigned __int128>(ax.m) * static_cast<unsigned __int128>(ax.m)) >> sh;
            z_hi = static_cast<int64_t>(z94 >> 32);
            z_lo = static_cast<int64_t>(static_cast<uint32_t>(z94));
        }
        auto t_hi = static_cast<int64_t>(
            ((static_cast<uint64_t>(z_hi) << 1) | ((static_cast<uint64_t>(z_lo) >> 31) & 1ULL)) -
            static_cast<uint64_t>(kQ62One)
        );
        auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 1) & 0xFFFFFFFFULL);
        int64_t p_hi = 0LL, p_lo = 0LL;
        if constexpr (Order == 0) {
            eval_bessel_poly_q93<4, 6, kI0SmallTailQ>(
                t_hi, t_lo, kI0SmallHi, kI0SmallLo, kI0SmallTail, p_hi, p_lo
            );
            // I0Small stores I0(x)/2 in Q61+Q93 => exp_bias = 0 (since Q61 already has 2^-61, *2 =
            // +1 -> wait: 2*p_hi*2^-61 = p_hi*2^(1-61), try_finish adds exp_bias so 0 means *1, +1
            // means *2!). Wait: try_finish_rne_q93(hi, lo, eb) computes (hi + lo*2^-32) * 2^(eb -
            // 60)! For Q61 value v = hi * 2^-61, eb = -1 gives v; so 2*v needs eb = 0!
            constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 7) : 0u;
            if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(p_hi, p_lo, 0, kMargin, out))) return out;
        } else {
            eval_bessel_poly_q93<4, 6, kI1SmallTailQ>(
                t_hi, t_lo, kI1SmallHi, kI1SmallLo, kI1SmallTail, p_hi, p_lo
            );
            // I1(x) = x * p(x^2), x = (ax.m << 1) * 2^(e - 61).
            int64_t res_hi = 0LL, res_lo = 0LL;
            mul_q62_q94(
                p_hi,
                p_lo,
                static_cast<int64_t>(static_cast<uint64_t>(ax.m) << 1),
                0LL,
                res_hi,
                res_lo
            );
            // p (Q61) * ax_q61 (Q61 * 2^e) >> 62 = Q60 * 2^e => try_finish uses eb = e!
            constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 7) : 0u;
            if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(res_hi, res_lo, e, kMargin, out))) {
                return neg ? -out : out;
            }
        }
    } else if (ax < ufp64_fast{709.0}) {
        // Unified (1, 709): 28 segs on [1, 8) + 8 segs on u=1/x in [0, 1/8], ONE exp_eval_q93!
        bool is_asym = (ax >= ufp64_fast{8.0});
        int32_t seg = 0;
        int64_t t_hi = 0LL, t_lo = 0LL;
        int64_t sc_hi = 1LL << 61, sc_lo = 0LL;
        int32_t sc_eb = 0;
        if (!is_asym) {
            uint64_t xh = 0ULL;
            uint32_t xl = 0u;
            to_q94_parts(ax, xh, xl);
            seg = __float2int_rd((static_cast<float>(ax) - 1.0f) * 4.0f);
            if (seg < 0) seg = 0;
            if (seg > 27) seg = 27;
            // Center = 1 + (2*seg + 1)/8 = (2*seg + 9)/8; in Q62: (2*seg + 9) << 59.
            int64_t c_q62 = static_cast<int64_t>(2 * seg + 9) << 59;
            auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
            t_hi = static_cast<int64_t>(
                (static_cast<uint64_t>(d_hi) << 3) | ((static_cast<uint64_t>(xl) >> 29) & 7ULL)
            );
            t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 3) & 0xFFFFFFFFULL);
            sc_hi = 1LL << 61;
            sc_lo = 0LL;
            sc_eb = 0;
        } else {
            // u = 1/x in (0, 1/8], 8 segs of width 1/64 -> seg in 28..35.
            bool neg_a = false;
            uint64_t am = 0ULL;
            int32_t ea = 0;
            detail::unpacked::normalize_60(ax, neg_a, am, ea);
            auto rq = div_q94(1LL << 60, 0LL, static_cast<int64_t>(am), 0LL);
            int64_t inv_m_hi = 0LL, inv_m_lo = 0LL;
            q93_to_q94(rq, inv_m_hi, inv_m_lo);
            int64_t u_hi = 0LL, u_lo = 0LL;
            shift_right_q93(inv_m_hi, inv_m_lo, static_cast<uint32_t>(ea), u_hi, u_lo);
            auto k_sub = static_cast<int32_t>(u_hi >> 56);
            if (k_sub < 0) k_sub = 0;
            if (k_sub > 7) k_sub = 7;
            seg = 28 + k_sub;
            int64_t c_q62 = static_cast<int64_t>(2 * k_sub + 1) << 55;
            int64_t d_hi = u_hi - c_q62;
            t_hi = static_cast<int64_t>(
                (static_cast<uint64_t>(d_hi) << 7) | ((static_cast<uint64_t>(u_lo) >> 25) & 0x7FULL)
            );
            t_lo = static_cast<int64_t>((static_cast<uint64_t>(u_lo) << 7) & 0xFFFFFFFFULL);

            // Scale factor = 2 / sqrt(2*pi*x) = 2 * (1/sqrt(2*pi)) * (1/sqrt(x)) (table stored /2).
            int64_t rsq_hi = 0LL, rsq_lo = 0LL;
            int32_t e_rsq = 0;
            rsqrt_q93_norm(ax, rsq_hi, rsq_lo, e_rsq);
            constexpr int64_t kInvSqrt2PiQ61Hi = 919898268343412806LL;
            constexpr int64_t kInvSqrt2PiQ61Lo = 2279972392LL;
            mul_q62_q94(rsq_hi, rsq_lo, kInvSqrt2PiQ61Hi, kInvSqrt2PiQ61Lo, sc_hi, sc_lo);
            // sc_hi is Q60 * 2^e_rsq = Q61 * 2^(e_rsq + 1); multiply by 2 (table stored /2) -> +2!
            sc_eb = e_rsq + 2;
        }
        int64_t p_hi = 0LL, p_lo = 0LL;
        if constexpr (Order == 0) {
            eval_bessel_poly_q93<5, 9, kI0UniTailQ>(
                t_hi, t_lo, kI0UniHi[seg], kI0UniLo[seg], kI0UniTail[seg], p_hi, p_lo
            );
        } else {
            eval_bessel_poly_q93<5, 9, kI1UniTailQ>(
                t_hi, t_lo, kI1UniHi[seg], kI1UniLo[seg], kI1UniTail[seg], p_hi, p_lo
            );
        }
        // Multiply p by sc (both Q61+Q93 -> Q60 * 2^sc_eb):
        int64_t ps_hi = 0LL, ps_lo = 0LL;
        mul_q62_q94(p_hi, p_lo, sc_hi, sc_lo, ps_hi, ps_lo);
        // Multiply by exp(ax): exp_core_q93 gives ep.hi_q61 * 2^(ep.k - 61).
        auto ep = exp_core_q93(ax, 0);
        int64_t res_hi = 0LL, res_lo = 0LL;
        mul_q62_q94(ps_hi, ps_lo, ep.hi_q61, ep.lo_q93, res_hi, res_lo);
        // ps (Q60 * 2^sc_eb) * ep (Q61 * 2^ep.k) >> 62 = Q59 * 2^(sc_eb + ep.k)
        // => try_finish_rne_q93 uses eb = sc_eb + ep.k + 1!
        constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 9) : 0u;
        if (FP64_EMU_LIKELY(
                try_finish_rne_q93<T>(res_hi, res_lo, sc_eb + ep.k + 1, kMargin, out)
            )) {
            return (Order == 1 && neg) ? -out : out;
        }
    }
    if constexpr (Order == 0) {
        return T{cr::call_cold<cr::cyl_bessel_i0_exact_rne>(static_cast<double>(x))};
    } else {
        return T{cr::call_cold<cr::cyl_bessel_i1_exact_rne>(static_cast<double>(x))};
    }
}

// Helper: map x in [0.25, 16) to kY0Mid/kY1Mid segment index [0, 59], local t in Q62+Q94,
// and Y1 scaling shift (2 for [0.25, 0.5), 1 for [0.5, 1.0), 0 for [1.0, 16.0)).
FP64_EMU_DEVICE void map_y_mid_seg(
    ufp64_fast ax,
    int32_t& seg,
    int64_t& t_hi,
    int64_t& t_lo,
    int32_t& y1_shift
) noexcept {
    uint64_t xh = 0ULL;
    uint32_t xl = 0u;
    to_q94_parts(ax, xh, xl);
    auto af = static_cast<float>(ax);
    y1_shift = 0;
    if (ax < ufp64_fast{0.5}) {
        int32_t k = __float2int_rd((af - 0.25f) * 32.0f);
        if (k < 0) k = 0;
        if (k > 7) k = 7;
        seg = k;
        y1_shift = 2;
        int64_t c_q62 = static_cast<int64_t>(2 * k + 17) << 56;
        auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 6) | ((static_cast<uint64_t>(xl) >> 26) & 0x3FULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 6) & 0xFFFFFFFFULL);
    } else if (ax < ufp64_fast{1.0}) {
        int32_t k = __float2int_rd((af - 0.5f) * 16.0f);
        if (k < 0) k = 0;
        if (k > 7) k = 7;
        seg = 8 + k;
        y1_shift = 1;
        int64_t c_q62 = static_cast<int64_t>(2 * k + 17) << 57;
        auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 5) | ((static_cast<uint64_t>(xl) >> 27) & 0x1FULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 5) & 0xFFFFFFFFULL);
    } else if (ax < ufp64_fast{3.0}) {
        int32_t k = __float2int_rd((af - 1.0f) * 8.0f);
        if (k < 0) k = 0;
        if (k > 15) k = 15;
        seg = 16 + k;
        int64_t c_q62 = static_cast<int64_t>(2 * k + 17) << 58;
        auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 4) | ((static_cast<uint64_t>(xl) >> 28) & 0xFULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 4) & 0xFFFFFFFFULL);
    } else if (ax < ufp64_fast{4.0}) {
        int32_t k = __float2int_rd((af - 3.0f) * 4.0f);
        if (k < 0) k = 0;
        if (k > 3) k = 3;
        seg = 32 + k;
        int64_t c_q62 = static_cast<int64_t>(2 * k + 25) << 59;
        auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 3) | ((static_cast<uint64_t>(xl) >> 29) & 7ULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 3) & 0xFFFFFFFFULL);
    } else {
        int32_t k = __float2int_rd((af - 4.0f) * 2.0f);
        if (k < 0) k = 0;
        if (k > 23) k = 23;
        seg = 36 + k;
        int64_t c_q62 = static_cast<int64_t>(2 * k + 17) << 60;
        auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
        t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 2) | ((static_cast<uint64_t>(xl) >> 30) & 3ULL)
        );
        t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 2) & 0xFFFFFFFFULL);
    }
}

// Unified J0 / J1 fast evaluator (Order in {0, 1}).
// [0, 16) (J0) and [0.0625, 16) (J1) share a single 32-segment Mid table (zero Small/Mid
// divergence).
template <typename T, int Order>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE T bessel_j01_dev(T x) noexcept {
    if (isnan(x)) return x;
    bool neg = signbit(x);
    if (iszero(x)) return (Order == 0) ? T::from_raw(detail::unpacked::kOne, 0.0f) : x;
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    ufp64_fast ax = to_fast(abs(x));
    T out{};
    if (Order == 1 && FP64_EMU_UNLIKELY(ax < ufp64_fast{0.0625})) {
        auto e = static_cast<int32_t>(ax.exp);
        if (e < -30) return detail::math::finish<T>(fast_ldexp(to_fast(x), -1));
        int64_t z_hi = 0LL, z_lo = 0LL;
        if (e > -51) {
            auto sh = static_cast<uint32_t>(26 - 2 * e);
            unsigned __int128 z94 =
                (static_cast<unsigned __int128>(ax.m) * static_cast<unsigned __int128>(ax.m)) >> sh;
            z_hi = static_cast<int64_t>(z94 >> 32);
            z_lo = static_cast<int64_t>(static_cast<uint32_t>(z94));
        }
        auto t_hi = static_cast<int64_t>(
            ((static_cast<uint64_t>(z_hi) << 1) | ((static_cast<uint64_t>(z_lo) >> 31) & 1ULL)) -
            static_cast<uint64_t>(kQ62One)
        );
        auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 1) & 0xFFFFFFFFULL);
        int64_t p_hi = 0LL, p_lo = 0LL;
        eval_bessel_poly_q93<4, 6, kJ1SmallTailQ>(
            t_hi, t_lo, kJ1SmallHi, kJ1SmallLo, kJ1SmallTail, p_hi, p_lo
        );
        int64_t res_hi = 0LL, res_lo = 0LL;
        mul_q62_q94(
            p_hi, p_lo, static_cast<int64_t>(static_cast<uint64_t>(ax.m) << 1), 0LL, res_hi, res_lo
        );
        constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 7) : 0u;
        if (FP64_EMU_LIKELY(try_finish_rne_q93<T>(res_hi, res_lo, e, kMargin, out))) {
            return neg ? -out : out;
        }
    } else if (ax < ufp64_fast{16.0}) {
        if (Order == 0 && FP64_EMU_UNLIKELY(ax.exp < -30.0f)) {
            return T::from_raw(detail::unpacked::kOne, 0.0f);
        }
        uint64_t xh = 0ULL;
        uint32_t xl = 0u;
        to_q94_parts(ax, xh, xl);
        int32_t seg = __float2int_rd(static_cast<float>(ax) * 2.0f);
        if (seg < 0) seg = 0;
        if (seg > 31) seg = 31;
        // Center = (2*seg + 1)/4; in Q62: (2*seg + 1) << 60.
        int64_t c_q62 = static_cast<int64_t>(2 * seg + 1) << 60;
        auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
        auto t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 2) | ((static_cast<uint64_t>(xl) >> 30) & 3ULL)
        );
        auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 2) & 0xFFFFFFFFULL);
        int64_t p_hi = 0LL, p_lo = 0LL;
        if constexpr (Order == 0) {
            eval_bessel_poly_q93<5, 10, kJ0MidTailQ>(
                t_hi, t_lo, kJ0MidHi[seg], kJ0MidLo[seg], kJ0MidTail[seg], p_hi, p_lo
            );
        } else {
            eval_bessel_poly_q93<5, 10, kJ1MidTailQ>(
                t_hi, t_lo, kJ1MidHi[seg], kJ1MidLo[seg], kJ1MidTail[seg], p_hi, p_lo
            );
        }
        constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 9) : 0u;
        if (FP64_EMU_LIKELY(try_finish_bessel_abs<T>(p_hi, p_lo, -1, 35, kMargin, out))) {
            return (Order == 1 && neg) ? -out : out;
        }
    } else {
        int64_t h_hi = 0LL, h_lo = 0LL;
        int32_t h_eb = 0;
        if (FP64_EMU_LIKELY((eval_hankel_q93<Order, false>(ax, h_hi, h_lo, h_eb)))) {
            constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 11) : 0u;
            if (FP64_EMU_LIKELY(try_finish_bessel_abs<T>(h_hi, h_lo, h_eb, 35, kMargin, out))) {
                return (Order == 1 && neg) ? -out : out;
            }
        }
    }
    if constexpr (Order == 0) {
        return T{cr::call_cold<cr::j0_exact_rne>(static_cast<double>(x))};
    } else {
        return T{cr::call_cold<cr::j1_exact_rne>(static_cast<double>(x))};
    }
}

// Isolated small-x Y0/Y1 evaluator for 0 < x < 0.25 (kept NOINLINE so [0.25, 16) stays low-reg).
template <int Order>
FP64_EMU_DEVICE_NOINLINE bool
eval_y01_small_q93(ufp64_fast ax, int64_t& out_hi, int64_t& out_lo, int32_t& out_eb) noexcept {
    auto e = static_cast<int32_t>(ax.exp);
    if (Order == 1 && e < -1020) return false;
    int64_t z_hi = 0LL, z_lo = 0LL;
    if (e > -51) {
        auto sh = static_cast<uint32_t>(26 - 2 * e);
        unsigned __int128 z94 =
            (static_cast<unsigned __int128>(ax.m) * static_cast<unsigned __int128>(ax.m)) >> sh;
        z_hi = static_cast<int64_t>(z94 >> 32);
        z_lo = static_cast<int64_t>(static_cast<uint32_t>(z94));
    }
    auto t_hi = static_cast<int64_t>(
        ((static_cast<uint64_t>(z_hi) << 1) | ((static_cast<uint64_t>(z_lo) >> 31) & 1ULL)) -
        static_cast<uint64_t>(kQ62One)
    );
    auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 1) & 0xFFFFFFFFULL);

    auto lnx = log_dd_fast<log_base::natural>(ax);
    constexpr int64_t kTwoOverPiQ61Hi = 1467945251641000613LL;
    constexpr int64_t kTwoOverPiQ61Lo = 1065675514LL;
    int64_t l_q61 = 0LL, l_l32 = 0LL;
    int32_t el = 0;
    bool l_neg = (lnx.hi.m < 0LL);
    ufp64_fast al_hi = l_neg ? -lnx.hi : lnx.hi;
    ufp64_fast al_lo = l_neg ? -lnx.lo : lnx.lo;
    if (!iszero(al_hi)) dd_to_q93_norm(al_hi, al_lo, l_q61, l_l32, el);
    int64_t c_hi = 0LL, c_lo = 0LL;
    mul_q62_q94(l_q61, l_l32, kTwoOverPiQ61Hi, kTwoOverPiQ61Lo, c_hi, c_lo);
    if (l_neg) {
        int64_t nlo = -c_lo;
        c_hi = -c_hi + (nlo >> 32);
        c_lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    }

    if constexpr (Order == 0) {
        int64_t j_hi = 0LL, j_lo = 0LL, r_hi = 0LL, r_lo = 0LL;
        eval_bessel_poly_q93<4, 6, kJ0SmallTailQ>(
            t_hi, t_lo, kJ0SmallHi, kJ0SmallLo, kJ0SmallTail, j_hi, j_lo
        );
        eval_bessel_poly_q93<4, 7, kR0SmallTailQ>(
            t_hi, t_lo, kR0SmallHi, kR0SmallLo, kR0SmallTail, r_hi, r_lo
        );
        int64_t m_hi = 0LL, m_lo = 0LL;
        mul_q62_q94(c_hi, c_lo, j_hi, j_lo, m_hi, m_lo);
        int32_t e1 = el + 2;
        int32_t top_e = (e1 > 0) ? (e1 + 1) : 1;
        int64_t a_hi = 0LL, a_lo = 0LL, b_hi = 0LL, b_lo = 0LL;
        if (!iszero(al_hi) && (top_e - e1) < 92) {
            shift_right_q93(m_hi, m_lo, static_cast<uint32_t>(top_e - e1), a_hi, a_lo);
        }
        if (top_e < 92) shift_right_q93(r_hi, r_lo, static_cast<uint32_t>(top_e), b_hi, b_lo);
        int64_t s_lo = a_lo + b_lo;
        out_hi = a_hi + b_hi + (s_lo >> 32);
        out_lo = static_cast<int64_t>(static_cast<uint32_t>(s_lo));
        out_eb = top_e - 1;
        return true;
    } else {
        int64_t j_hi = 0LL, j_lo = 0LL, r_hi = 0LL, r_lo = 0LL;
        eval_bessel_poly_q93<4, 6, kJ1SmallTailQ>(
            t_hi, t_lo, kJ1SmallHi, kJ1SmallLo, kJ1SmallTail, j_hi, j_lo
        );
        eval_bessel_poly_q93<4, 7, kR1SmallTailQ>(
            t_hi, t_lo, kR1SmallHi, kR1SmallLo, kR1SmallTail, r_hi, r_lo
        );
        int64_t m_hi = 0LL, m_lo = 0LL;
        mul_q62_q94(c_hi, c_lo, j_hi, j_lo, m_hi, m_lo);
        int32_t e1 = el + 2;
        int32_t e_in = (e1 > 0) ? (e1 + 1) : 1;
        int64_t a_hi = 0LL, a_lo = 0LL, b_hi = 0LL, b_lo = 0LL;
        if (!iszero(al_hi) && (e_in - e1) < 92) {
            shift_right_q93(m_hi, m_lo, static_cast<uint32_t>(e_in - e1), a_hi, a_lo);
        }
        if (e_in < 92) shift_right_q93(r_hi, r_lo, static_cast<uint32_t>(e_in), b_hi, b_lo);
        int64_t in_lo = a_lo + b_lo;
        int64_t in_hi = a_hi + b_hi + (in_lo >> 32);
        in_lo = static_cast<int64_t>(static_cast<uint32_t>(in_lo));
        int64_t x_in_hi = 0LL, x_in_lo = 0LL;
        mul_q62_q94(
            in_hi,
            in_lo,
            static_cast<int64_t>(static_cast<uint64_t>(ax.m) << 1),
            0LL,
            x_in_hi,
            x_in_lo
        );
        int32_t e_xin = e_in + e + 1;
        bool neg_a = false;
        uint64_t am = 0ULL;
        int32_t ea = 0;
        detail::unpacked::normalize_60(ax, neg_a, am, ea);
        auto pq = div_q94(kTwoOverPiQ61Hi, kTwoOverPiQ61Lo, static_cast<int64_t>(am), 0LL);
        int32_t e_pole = pq.exp_bias - ea;
        int64_t nlo = -pq.lo;
        int64_t pole_hi = -pq.hi + (nlo >> 32);
        auto pole_lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
        int32_t top_e = ((e_pole > e_xin) ? e_pole : e_xin) + 2;
        int64_t p1_hi = 0LL, p1_lo = 0LL, p2_hi = 0LL, p2_lo = 0LL;
        if (top_e - e_pole < 92) {
            shift_right_q93(pole_hi, pole_lo, static_cast<uint32_t>(top_e - e_pole), p1_hi, p1_lo);
        }
        if (top_e - e_xin < 92) {
            shift_right_q93(x_in_hi, x_in_lo, static_cast<uint32_t>(top_e - e_xin), p2_hi, p2_lo);
        }
        int64_t s_lo = p1_lo + p2_lo;
        out_hi = p1_hi + p2_hi + (s_lo >> 32);
        out_lo = static_cast<int64_t>(static_cast<uint32_t>(s_lo));
        out_eb = top_e - 1;
        return true;
    }
}

// Unified Y0 / Y1 fast evaluator (Order in {0, 1}).
// [0.25, 16) shares a single 60-segment Mid table (zero log/div on [0.25, 1.0]!).
template <typename T, int Order>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE T bessel_y01_dev(T x) noexcept {
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (signbit(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    ufp64_fast ax = to_fast(x);
    T out{};
    if (FP64_EMU_UNLIKELY(ax < ufp64_fast{0.25})) {
        int64_t s_hi = 0LL, s_lo = 0LL;
        int32_t s_eb = 0;
        if (eval_y01_small_q93<Order>(ax, s_hi, s_lo, s_eb)) {
            constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 9) : 0u;
            if (FP64_EMU_LIKELY(try_finish_bessel_abs<T>(s_hi, s_lo, s_eb, 35, kMargin, out))) {
                return out;
            }
        }
    } else if (ax < ufp64_fast{16.0}) {
        int32_t seg = 0, y1_shift = 0;
        int64_t t_hi = 0LL, t_lo = 0LL;
        map_y_mid_seg(ax, seg, t_hi, t_lo, y1_shift);
        int64_t p_hi = 0LL, p_lo = 0LL;
        if constexpr (Order == 0) {
            eval_bessel_poly_q93<5, 10, kY0MidTailQ>(
                t_hi, t_lo, kY0MidHi[seg], kY0MidLo[seg], kY0MidTail[seg], p_hi, p_lo
            );
            constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 10) : 0u;
            if (FP64_EMU_LIKELY(try_finish_bessel_abs<T>(p_hi, p_lo, -1, 35, kMargin, out))) {
                return out;
            }
        } else {
            eval_bessel_poly_q93<5, 10, kY1MidTailQ>(
                t_hi, t_lo, kY1MidHi[seg], kY1MidLo[seg], kY1MidTail[seg], p_hi, p_lo
            );
            constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 12) : 0u;
            if (FP64_EMU_LIKELY(
                    try_finish_bessel_abs<T>(p_hi, p_lo, y1_shift - 1, 35, kMargin, out)
                )) {
                return out;
            }
        }
    } else {
        int64_t h_hi = 0LL, h_lo = 0LL;
        int32_t h_eb = 0;
        if (FP64_EMU_LIKELY((eval_hankel_q93<Order, true>(ax, h_hi, h_lo, h_eb)))) {
            constexpr uint32_t kMargin = detail::unpacked::is_exact_v<T> ? (1u << 11) : 0u;
            if (FP64_EMU_LIKELY(try_finish_bessel_abs<T>(h_hi, h_lo, h_eb, 35, kMargin, out))) {
                return out;
            }
        }
    }
    if constexpr (Order == 0) {
        return T{cr::call_cold<cr::y0_exact_rne>(static_cast<double>(x))};
    } else {
        return T{cr::call_cold<cr::y1_exact_rne>(static_cast<double>(x))};
    }
}

// Isolated NOINLINE small-x pair evaluator (ax < 0.0625 for J, ax < 0.25 for Y).
template <bool IsY>
FP64_EMU_DEVICE_NOINLINE bool eval_jy01_small_pair_q93(ufp64_fast ax, q93f& v0, q93f& v1) noexcept {
    auto e = static_cast<int32_t>(ax.exp);
    if (IsY && e < -900) return false;
    int64_t z_hi = 0LL, z_lo = 0LL;
    if (e > -51) {
        auto sh = static_cast<uint32_t>(26 - 2 * e);
        unsigned __int128 z94 =
            (static_cast<unsigned __int128>(ax.m) * static_cast<unsigned __int128>(ax.m)) >> sh;
        z_hi = static_cast<int64_t>(z94 >> 32);
        z_lo = static_cast<int64_t>(static_cast<uint32_t>(z94));
    }
    auto t_hi = static_cast<int64_t>(
        ((static_cast<uint64_t>(z_hi) << 1) | ((static_cast<uint64_t>(z_lo) >> 31) & 1ULL)) -
        static_cast<uint64_t>(kQ62One)
    );
    auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(z_lo) << 1) & 0xFFFFFFFFULL);
    int64_t j0_h = 0LL, j0_l = 0LL, j1_h = 0LL, j1_l = 0LL;
    eval_bessel_poly_q93<4, 6, kJ0SmallTailQ>(
        t_hi, t_lo, kJ0SmallHi, kJ0SmallLo, kJ0SmallTail, j0_h, j0_l
    );
    eval_bessel_poly_q93<4, 6, kJ1SmallTailQ>(
        t_hi, t_lo, kJ1SmallHi, kJ1SmallLo, kJ1SmallTail, j1_h, j1_l
    );
    if constexpr (!IsY) {
        v0 = q93f_norm(j0_h, j0_l, -1);
        int64_t r1_h = 0LL, r1_l = 0LL;
        mul_q62_q94(
            j1_h, j1_l, static_cast<int64_t>(static_cast<uint64_t>(ax.m) << 1), 0LL, r1_h, r1_l
        );
        v1 = q93f_norm(r1_h, r1_l, e);
    } else {
        auto lnx = log_dd_fast<log_base::natural>(ax);
        constexpr int64_t kTwoOverPiQ61Hi = 1467945251641000613LL;
        constexpr int64_t kTwoOverPiQ61Lo = 1065675514LL;
        q93f two_pi = q93f_norm(kTwoOverPiQ61Hi, kTwoOverPiQ61Lo, -1);
        int64_t l_q61 = 0LL, l_l32 = 0LL;
        int32_t el = 0;
        bool l_neg = (lnx.hi.m < 0LL);
        ufp64_fast al_hi = l_neg ? -lnx.hi : lnx.hi;
        ufp64_fast al_lo = l_neg ? -lnx.lo : lnx.lo;
        q93f cl{0LL, 0LL, -1000000};
        if (!iszero(al_hi)) {
            dd_to_q93_norm(al_hi, al_lo, l_q61, l_l32, el);
            q93f lq = q93f_norm(l_q61, l_l32, el - 1);
            if (l_neg) {
                int64_t nlo = -lq.lo;
                lq.hi = -lq.hi + (nlo >> 32);
                lq.lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
            }
            cl = q93f_mul(two_pi, lq);
        }
        int64_t r0_h = 0LL, r0_l = 0LL, r1_h = 0LL, r1_l = 0LL;
        eval_bessel_poly_q93<4, 7, kR0SmallTailQ>(
            t_hi, t_lo, kR0SmallHi, kR0SmallLo, kR0SmallTail, r0_h, r0_l
        );
        eval_bessel_poly_q93<4, 7, kR1SmallTailQ>(
            t_hi, t_lo, kR1SmallHi, kR1SmallLo, kR1SmallTail, r1_h, r1_l
        );
        v0 = q93f_add(q93f_mul(cl, q93f_norm(j0_h, j0_l, -1)), q93f_norm(r0_h, r0_l, -1));
        q93f in1 = q93f_add(q93f_mul(cl, q93f_norm(j1_h, j1_l, -1)), q93f_norm(r1_h, r1_l, -1));
        q93f axq = q93f_from_ufp(ax);
        q93f xin = q93f_mul(in1, axq);
        auto pq = div_q94(kTwoOverPiQ61Hi, kTwoOverPiQ61Lo, axq.hi, 0LL);
        q93f pole = q93f_norm(pq.hi, pq.lo, pq.exp_bias - axq.e - 1);
        v1 = q93f_sub(xin, pole);
    }
    return true;
}

// Isolated NOINLINE mid-x pair evaluator ([0.0625, 16) for J, [0.25, 16) for Y).
template <bool IsY>
FP64_EMU_DEVICE_NOINLINE bool eval_jy01_mid_pair_q93(ufp64_fast ax, q93f& v0, q93f& v1) noexcept {
    int64_t p0_h = 0LL, p0_l = 0LL, p1_h = 0LL, p1_l = 0LL;
    int32_t y1_shift = 0;
    if constexpr (!IsY) {
        uint64_t xh = 0ULL;
        uint32_t xl = 0u;
        to_q94_parts(ax, xh, xl);
        int32_t seg = __float2int_rd(static_cast<float>(ax) * 2.0f);
        if (seg < 0) seg = 0;
        if (seg > 31) seg = 31;
        int64_t c_q62 = static_cast<int64_t>(2 * seg + 1) << 60;
        auto d_hi = static_cast<int64_t>(xh - static_cast<uint64_t>(c_q62));
        auto t_hi = static_cast<int64_t>(
            (static_cast<uint64_t>(d_hi) << 2) | ((static_cast<uint64_t>(xl) >> 30) & 3ULL)
        );
        auto t_lo = static_cast<int64_t>((static_cast<uint64_t>(xl) << 2) & 0xFFFFFFFFULL);
        eval_bessel_poly_q93<5, 10, kJ0MidTailQ>(
            t_hi, t_lo, kJ0MidHi[seg], kJ0MidLo[seg], kJ0MidTail[seg], p0_h, p0_l
        );
        eval_bessel_poly_q93<5, 10, kJ1MidTailQ>(
            t_hi, t_lo, kJ1MidHi[seg], kJ1MidLo[seg], kJ1MidTail[seg], p1_h, p1_l
        );
    } else {
        int32_t seg = 0;
        int64_t t_hi = 0LL, t_lo = 0LL;
        map_y_mid_seg(ax, seg, t_hi, t_lo, y1_shift);
        eval_bessel_poly_q93<5, 10, kY0MidTailQ>(
            t_hi, t_lo, kY0MidHi[seg], kY0MidLo[seg], kY0MidTail[seg], p0_h, p0_l
        );
        eval_bessel_poly_q93<5, 10, kY1MidTailQ>(
            t_hi, t_lo, kY1MidHi[seg], kY1MidLo[seg], kY1MidTail[seg], p1_h, p1_l
        );
    }
    v0 = q93f_norm(p0_h, p0_l, -1);
    v1 = q93f_norm(p1_h, p1_l, y1_shift - 1);
    return true;
}

// Fused pair evaluator for (J0, J1) or (Y0, Y1) directly in pure Q60+Q92 q93f.
template <bool IsY>
FP64_EMU_DEVICE bool eval_jy01_pair_q93(ufp64_fast ax, q93f& v0, q93f& v1) noexcept {
    if (FP64_EMU_UNLIKELY(ax < (IsY ? ufp64_fast{0.25} : ufp64_fast{0.0625}))) {
        return eval_jy01_small_pair_q93<IsY>(ax, v0, v1);
    }
    if (ax < ufp64_fast{16.0}) {
        return eval_jy01_mid_pair_q93<IsY>(ax, v0, v1);
    }
    int64_t h0_h = 0LL, h0_l = 0LL, h1_h = 0LL, h1_l = 0LL;
    int32_t h_eb = 0;
    if (!eval_hankel_pair_q93<IsY>(ax, h0_h, h0_l, h1_h, h1_l, h_eb)) return false;
    v0 = q93f_norm(h0_h, h0_l, h_eb);
    v1 = q93f_norm(h1_h, h1_l, h_eb);
    return true;
}

// Isolated NOINLINE Jn power-series helper so bessel_jn_dev stays low-register.
FP64_EMU_DEVICE_NOINLINE bool
bessel_jn_series_q93(uint32_t uord, ufp64_fast ax, q93f& out_sum, int32_t& out_loss) noexcept {
    q93f hx = q93f_from_ufp(fast_ldexp(ax, -1));
    q93f pwr{1LL << 60, 0LL, 0};
    q93f base = hx;
    for (uint32_t e_rem = uord; e_rem != 0u; e_rem >>= 1) {
        if ((e_rem & 1u) != 0u) pwr = q93f_mul(pwr, base);
        if (e_rem > 1u) base = q93f_mul(base, base);
    }
    q93f fact{1LL << 60, 0LL, 0};
    for (uint32_t i = 2u; i <= uord; ++i) fact = q93f_mul_u32(fact, i);
    auto fq = div_q94(pwr.hi, pwr.lo, fact.hi, fact.lo);
    q93f term = q93f_norm(fq.hi, fq.lo, pwr.e - fact.e + fq.exp_bias);
    if (term.hi == 0LL || term.e < -1080) {
        out_sum = {0LL, 0LL, -1000000};
        out_loss = 0;
        return true;
    }
    q93f sum = term;
    q93f z = q93f_mul(hx, hx);
    int64_t nlo = -z.lo;
    z.hi = -z.hi + (nlo >> 32);
    z.lo = static_cast<int64_t>(static_cast<uint32_t>(nlo));
    int32_t max_e = term.e;
    for (uint32_t k = 1u; k <= 28u; ++k) {
        term = q93f_div_u32(q93f_mul(term, z), k * (uord + k));
        sum = q93f_add(sum, term);
        if (term.e > max_e) max_e = term.e;
        if (term.hi == 0LL || term.e < max_e - 82) break;
    }
    out_sum = sum;
    out_loss = max_e - sum.e;
    return true;
}

// Non-inlined Jn / Yn device cores so multi-way caller loops stay compact inside L1 I-cache.
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE T bessel_jn_dev(int order, T x) noexcept {
    if (isnan(x)) return x;
    if (order == 0) return bessel_j01_dev<T, 0>(x);
    if (order == 1) return bessel_j01_dev<T, 1>(x);
    if (order == -1) return -bessel_j01_dev<T, 1>(x);
    bool neg_ord = (order < 0);
    bool neg_x = signbit(x);
    uint32_t uord = neg_ord ? (0u - static_cast<uint32_t>(order)) : static_cast<uint32_t>(order);
    bool flip_sign = ((uord & 1u) != 0u) && (neg_ord != neg_x);
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (iszero(x)) {
        return T::from_raw(
            flip_sign ? -detail::unpacked::kOne : detail::unpacked::kOne, -detail::unpacked::kInf
        );
    }
    ufp64_fast ax = to_fast(abs(x));

    if (uord <= 64u) {
        auto ord_f = static_cast<float>(uord);
        T out{};
        if (ax <= ufp64_fast{ord_f * 0.55f} && ax <= ufp64_fast{6.0}) {
            q93f sum{};
            int32_t loss = 0;
            if (bessel_jn_series_q93(uord, ax, sum, loss)) {
                if (sum.hi == 0LL && sum.e < -1080) {
                    return T::from_raw(
                        flip_sign ? -detail::unpacked::kOne : detail::unpacked::kOne,
                        -detail::unpacked::kInf
                    );
                }
                if (sum.hi != 0LL && loss <= 20 && sum.e > -1020 && sum.e < 1020) {
                    uint32_t margin =
                        detail::unpacked::is_exact_v<T>
                            ? ((1u << 8) << static_cast<uint32_t>(loss > 0 ? loss : 0))
                            : 0u;
                    if (margin < (1u << 29) &&
                        FP64_EMU_LIKELY(q93f_try_finish<T>(sum, margin, out))) {
                        return flip_sign ? -out : out;
                    }
                }
            }
        } else if (ax > ufp64_fast{ord_f * 0.55f}) {
            q93f j_prev{}, j_curr{};
            if (eval_jy01_pair_q93<false>(ax, j_prev, j_curr)) {
                q93f axq = q93f_from_ufp(ax);
                auto iq = div_q94(1LL << 60, 0LL, axq.hi, 0LL);
                q93f two_over_x = q93f_norm(iq.hi, iq.lo, iq.exp_bias - axq.e + 1);
                q93f coeff = two_over_x;
                int32_t max_e = (j_prev.e > j_curr.e) ? j_prev.e : j_curr.e;
                for (uint32_t k = 1u; k < uord; ++k) {
                    q93f next = q93f_sub(q93f_mul(coeff, j_curr), j_prev);
                    j_prev = j_curr;
                    j_curr = next;
                    if (j_curr.e > max_e) max_e = j_curr.e;
                    if (k + 1u < uord) coeff = q93f_add(coeff, two_over_x);
                }
                int32_t loss = max_e - j_curr.e;
                if (j_curr.hi != 0LL && loss <= 18 && j_curr.e > -1020 && j_curr.e < 1020) {
                    uint32_t margin =
                        detail::unpacked::is_exact_v<T>
                            ? ((1u << 11) << static_cast<uint32_t>(loss > 0 ? loss : 0))
                            : 0u;
                    if (margin < (1u << 29) &&
                        FP64_EMU_LIKELY(q93f_try_finish<T>(j_curr, margin, out))) {
                        return flip_sign ? -out : out;
                    }
                }
            }
        }
    }
    return T{cr::call_cold_id<cr::jn_exact_rne>(order, static_cast<double>(x))};
}

template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE T bessel_yn_dev(int order, T x) noexcept {
    if (isnan(x)) return x;
    if (order == 0) return bessel_y01_dev<T, 0>(x);
    if (order == 1) return bessel_y01_dev<T, 1>(x);
    bool neg_ord = (order < 0);
    uint32_t uord = neg_ord ? (0u - static_cast<uint32_t>(order)) : static_cast<uint32_t>(order);
    bool flip_sign = neg_ord && ((uord & 1u) != 0u);
    if (iszero(x)) {
        return T::from_raw(
            flip_sign ? detail::unpacked::kOne : -detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    if (signbit(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (order == -1) return -bessel_y01_dev<T, 1>(x);

    ufp64_fast ax = to_fast(x);
    if (uord <= 64u) {
        q93f y_prev{}, y_curr{};
        if (eval_jy01_pair_q93<true>(ax, y_prev, y_curr)) {
            q93f axq = q93f_from_ufp(ax);
            auto iq = div_q94(1LL << 60, 0LL, axq.hi, 0LL);
            q93f two_over_x = q93f_norm(iq.hi, iq.lo, iq.exp_bias - axq.e + 1);
            q93f coeff = two_over_x;
            int32_t max_e = (y_prev.e > y_curr.e) ? y_prev.e : y_curr.e;
            for (uint32_t k = 1u; k < uord; ++k) {
                q93f next = q93f_sub(q93f_mul(coeff, y_curr), y_prev);
                y_prev = y_curr;
                y_curr = next;
                if (y_curr.e > max_e) max_e = y_curr.e;
                if (y_curr.e > 1030) {
                    return T::from_raw(
                        (flip_sign != (y_curr.hi < 0LL)) ? -detail::unpacked::kOne
                                                         : detail::unpacked::kOne,
                        detail::unpacked::kInf
                    );
                }
                if (k + 1u < uord) coeff = q93f_add(coeff, two_over_x);
            }
            int32_t loss = max_e - y_curr.e;
            if (y_curr.hi != 0LL && loss <= 18 && y_curr.e > -1020 && y_curr.e < 1020) {
                T out{};
                uint32_t margin = detail::unpacked::is_exact_v<T>
                                      ? ((1u << 10) << static_cast<uint32_t>(loss > 0 ? loss : 0))
                                      : 0u;
                if (margin < (1u << 29) &&
                    FP64_EMU_LIKELY(q93f_try_finish<T>(y_curr, margin, out))) {
                    return flip_sign ? -out : out;
                }
            }
        }
    }
    return T{cr::call_cold_id<cr::yn_exact_rne>(order, static_cast<double>(x))};
}

#endif  // FP64_EMU_IS_DEVICE_CODE

}  // namespace fp64_emu::detail::math

namespace fp64_emu {

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cyl_bessel_i0(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::math::bessel_i_dev<T, 0>(x);
#else
    return T{detail::math::cr::cyl_bessel_i0_exact_rne(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T cyl_bessel_i1(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::math::bessel_i_dev<T, 1>(x);
#else
    return T{detail::math::cr::cyl_bessel_i1_exact_rne(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T j0(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::math::bessel_j01_dev<T, 0>(x);
#else
    return T{detail::math::cr::j0_exact_rne(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T j1(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::math::bessel_j01_dev<T, 1>(x);
#else
    return T{detail::math::cr::j1_exact_rne(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T y0(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::math::bessel_y01_dev<T, 0>(x);
#else
    return T{detail::math::cr::y0_exact_rne(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T y1(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::math::bessel_y01_dev<T, 1>(x);
#else
    return T{detail::math::cr::y1_exact_rne(static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T jn(int order, T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::math::bessel_jn_dev<T>(order, x);
#else
    return T{detail::math::cr::jn_exact_rne(order, static_cast<double>(x))};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T yn(int order, T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return detail::math::bessel_yn_dev<T>(order, x);
#else
    return T{detail::math::cr::yn_exact_rne(order, static_cast<double>(x))};
#endif
}

}  // namespace fp64_emu

#endif  // FP64_EMU_DETAIL_MATH_BESSEL_CUH
