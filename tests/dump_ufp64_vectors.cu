#include "fp64_emu/ufp64.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <cfloat>
#include <cmath>
#include <cinttypes>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <random>
#include <vector>

using namespace fp64_emu;

namespace {

__host__ __device__ uint64_t dbl_bits(double x) {
    uint64_t u = 0;
    std::memcpy(&u, &x, sizeof(u));
    return u;
}

__host__ __device__ double bits_dbl(uint64_t u) {
    double x = 0.0;
    std::memcpy(&x, &u, sizeof(x));
    return x;
}

__device__ uint32_t flt_bits(float x) {
    return __float_as_uint(x);
}

// Mirror the exact lane-cold predicates of ufp64.cuh so we can record the exact
// warp-uniform ballot results alongside calling the real ufp64_* functions.

__device__ void add_ballots(ufp64 a, ufp64 b, uint8_t& wc1, uint8_t& wc2) {
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap = (a.exp < b.exp);
    int64_t sum = (swap ? b.m : a.m) + ufp64_sar(swap ? a.m : b.m, ufp64_shift_count(diff));
    float e = ufp64_max_exp(a.exp, b.exp);
    auto hi = static_cast<int32_t>(ufp64_hi(sum));
    uint32_t s = ufp64_norm_shift(hi);
    uint64_t m = ufp64_shl(static_cast<uint64_t>(sum), s) + 0x200ULL;
    bool tie = (static_cast<uint32_t>(m) & 1023u) == 0u;
    bool inexact_tie = tie && !(fabsf(diff) < 8.0f);
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    bool range = !(fabsf(e) < 1022.0f);
    bool zeros = (e == -kUfp64Inf);
    wc1 = __any_sync(0xFFFFFFFFu, inexact_tie || deep || range) ? 1 : 0;
    wc2 = __any_sync(0xFFFFFFFFu, inexact_tie || (deep && sum != 0LL) || (range && !zeros)) ? 1 : 0;
}

__device__ void addc_ballots(ufp64 a, ufp64 b, uint8_t& wc1, uint8_t& wc2) {
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap = (a.exp < b.exp) ||
                (a.exp == b.exp &&
                 static_cast<int32_t>(ufp64_hi(a.m)) < static_cast<int32_t>(ufp64_hi(b.m)));
    int64_t small = swap ? a.m : b.m;
    uint32_t n = ufp64_shift_count(diff);
    int64_t sum = (swap ? b.m : a.m) + ufp64_sar(small, n);
    float e = ufp64_max_exp(a.exp, b.exp);
    auto hi = static_cast<int32_t>(ufp64_hi(sum));
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(deep ? static_cast<int32_t>(sum >> 1) : hi));
    uint32_t s = min(amt, 32u) + (deep ? 30u : 0xFFFFFFFFu);
    uint64_t m = ufp64_shl(static_cast<uint64_t>(sum), s) + 0x200ULL;
    bool tie = (static_cast<uint32_t>(m) & 1023u) == 0u;
    bool inexact_tie = tie && !(fabsf(diff) < 8.0f);
    bool range = !(fabsf(e) < 1022.0f) && e != -kUfp64Inf;
    wc1 = __any_sync(0xFFFFFFFFu, inexact_tie || range) ? 1 : 0;
    wc2 = __any_sync(0xFFFFFFFFu, range) ? 1 : 0;
}

__device__ void mul_ballots(ufp64_product p, ufp64 a, ufp64 b, uint8_t& wc1, uint8_t& wc2) {
    uint32_t top_hi = ufp64_hi(p.top);
    auto top_lo = static_cast<uint32_t>(p.top);
    bool big = (top_hi + 0x02000000u) >= 0x04000000u;
    uint32_t sh = big ? 3u : 4u;
    uint32_t lo = ufp64_funnel_shl(p.mid, top_lo, sh);
    float e = __fadd_rn(a.exp, b.exp);
    e = big ? __fadd_rn(e, 1.0f) : e;
    bool tie = ((lo ^ 0x80u) & 0xFFu) == 0u;
    bool range = !(fabsf(e) < 1022.0f);
    wc1 = __any_sync(0xFFFFFFFFu, tie || range) ? 1 : 0;
    wc2 = __any_sync(0xFFFFFFFFu, range && e != -kUfp64Inf) ? 1 : 0;
}

__device__ void fma_ballots(ufp64 a, ufp64 b, ufp64 c, uint8_t& wc1, uint8_t& wc2) {
    ufp64_product96 x = ufp64_mul_hi96(a.m, b.m);
    int64_t p = x.top;
    float p_exp = __fadd_rn(__fadd_rn(a.exp, b.exp), 4.0f);
    float diff = __fsub_rn(p_exp, c.exp);
    bool swap = (diff < 0.0f);
    uint32_t n = ufp64_shift_count(diff);
    int64_t small = swap ? p : c.m;
    int64_t sum = swap ? c.m : p;
    uint32_t frac =
        (n > 63u)
            ? static_cast<uint32_t>(ufp64_sar32(static_cast<int32_t>(ufp64_hi(small)), n - 64u))
            : ufp64_hi(static_cast<int64_t>(ufp64_shl(static_cast<uint64_t>(small), 64u - n)));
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
        : "l"(ufp64_sar(small, n)), "r"(x.mid), "r"(swap ? n : 0u));
    float e = ufp64_max_exp(p_exp, c.exp);
    auto hi = static_cast<int32_t>(ufp64_hi(sum));
    auto lo = static_cast<uint32_t>(sum);
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(hi));
    uint32_t s = amt - 2u;
    uint32_t guard = ufp64_funnel_shl(frac, lo, amt + 10u);
    float rexp = __fadd_rn(e, ufp64_small_to_float(1 - static_cast<int32_t>(s)));
    bool ambiguous = (((guard + 1u) ^ 0x00100000u) & 0x001FFFFEu) == 0u;
    bool deep = static_cast<uint32_t>(hi + 2048) < 4096u;
    bool cold = ambiguous || deep || !(fabsf(rexp) < 1022.0f);
    bool zeros = (e == -kUfp64Inf);
    wc1 = __any_sync(0xFFFFFFFFu, cold) ? 1 : 0;
    wc2 = __any_sync(0xFFFFFFFFu, cold && !zeros) ? 1 : 0;
}

__device__ void rcp_seed_and_ballot(ufp64 b, uint32_t& r0_out, uint8_t& wc) {
    int32_t r0 = ufp64_rcp_seed_q30(b.m);
    r0_out = static_cast<uint32_t>(r0);
    int64_t y = ufp64_rcp_q60(b.m);
    uint32_t k = (ufp64_hi(y) + 0x10000000u) < 0x20000000u ? 1u : 0u;
    float e = __fsub_rn((k != 0u) ? -1.0f : 0.0f, b.exp);
    wc = __any_sync(0xFFFFFFFFu, !(fabsf(e) < 1022.0f)) ? 1 : 0;
}

__device__ void div_seed_and_ballot(ufp64 a, ufp64 b, uint32_t& r0_out, uint8_t& wc) {
    int32_t r0 = ufp64_rcp_seed_q30(b.m);
    r0_out = static_cast<uint32_t>(r0);
    int64_t top = smul61_top64(a.m, ufp64_rcp_q60(b.m));
    uint32_t k = (ufp64_hi(top) + 0x01000000u) < 0x02000000u ? 1u : 0u;
    float e = __fsub_rn(a.exp, b.exp);
    e = (k != 0u) ? __fadd_rn(e, -1.0f) : e;
    wc = __any_sync(0xFFFFFFFFu, !(fabsf(e) < 1022.0f)) ? 1 : 0;
}

__device__ void sqrt_seeds(ufp64 a, uint32_t& y0_q23, uint32_t& s0_q23, int64_t& second_out) {
    uint32_t odd;
    float half;
    float xf = ufp64_sqrt_split(a, odd, half);
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(xf));
    float y0p1 = __fadd_rn(y0f, 1.0f);
    y0f = __fsub_rn(y0p1, 1.0f);
    float s0f = __fmul_rn(xf, y0f);
    y0_q23 = __float_as_uint(y0p1) - 0x3F800000u;
    s0_q23 = __float_as_uint(s0f) - 0x3F000000u;
    uint32_t s0_q30 = s0_q23 << 7;
    uint64_t s2_q60;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(s2_q60) : "r"(s0_q30), "r"(s0_q30));
    int64_t r_q60 = static_cast<int64_t>((static_cast<uint64_t>(a.m) << odd) - s2_q60);
    float tf = __fmul_rn(ufp64_small_to_float(static_cast<int32_t>(r_q60 >> 20)), y0f);
    float eps = __fmaf_rn(s0f, y0f, -1.0f);
    float corr = __fmaf_rn(__fmul_rn(tf, 0x1p-42f), y0f, eps);
    float second = __fmaf_rn(__fmul_rn(tf, -0x1p19f), corr, kUfp64IntMagic);
    second_out = static_cast<int64_t>(__float_as_int(second) - 0x4B400000);
}

__device__ void rsqrt_seeds(ufp64 a, uint32_t& y0_q23, int64_t& d2_out) {
    uint32_t odd;
    float half;
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(ufp64_sqrt_split(a, odd, half)));
    y0_q23 = __float_as_uint(__fadd_rn(y0f, 1.0f)) - 0x3F800000u;
    uint64_t y2_q46;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(y2_q46) : "r"(y0_q23), "r"(y0_q23));
    uint64_t y2_q63 = y2_q46 << (17u + odd);
    auto mag_hi = static_cast<uint32_t>(static_cast<uint64_t>(a.m) >> 32);
    auto a0 = static_cast<uint32_t>(a.m);
    auto y2_lo = static_cast<uint32_t>(y2_q63);
    auto y2_hi = static_cast<uint32_t>(y2_q63 >> 32);
    uint64_t mid;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(mid) : "r"(mag_hi), "r"(y2_lo));
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(y2_hi));
    uint64_t xy2_q59 = mid >> 32;
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(xy2_q59) : "r"(mag_hi), "r"(y2_hi));
    auto e_q59 = static_cast<int64_t>((1ULL << 59) - xy2_q59);
    float ef = ufp64_small_to_float(static_cast<int32_t>(e_q59 >> 17));
    float d2 = __fmaf_rn(__fmul_rn(ef, 0.75f * 0x1p-24f), ef, kUfp64IntMagic);
    d2_out = static_cast<int64_t>(__float_as_int(d2) - 0x4B400000);
}

struct TripleIn {
    uint64_t a, b, c;
};

struct OpRecord {
    uint64_t unpack_m, unpack_dbl;
    uint32_t unpack_exp;

    uint8_t add_wc1, add_wc2;
    uint64_t add_m, add_dbl;
    uint32_t add_exp;

    uint8_t sub_wc1, sub_wc2;
    uint64_t sub_m, sub_dbl;
    uint32_t sub_exp;

    uint8_t addc_wc1, addc_wc2;
    uint64_t addc_m, addc_dbl;
    uint32_t addc_exp;

    uint8_t mul_wc1, mul_wc2;
    uint64_t mul_m, mul_dbl;
    uint32_t mul_exp;

    uint8_t sqr_wc1, sqr_wc2;
    uint64_t sqr_m, sqr_dbl;
    uint32_t sqr_exp;

    uint8_t fma_wc1, fma_wc2;
    uint64_t fma_m, fma_dbl;
    uint32_t fma_exp;

    uint32_t rcp_r0;
    uint8_t rcp_wc;
    uint64_t rcp_m, rcp_dbl;
    uint32_t rcp_exp;

    uint32_t div_r0;
    uint8_t div_wc;
    uint64_t div_m, div_dbl;
    uint32_t div_exp;

    uint32_t sqrt_y0, sqrt_s0;
    int64_t sqrt_sec;
    uint64_t sqrt_m, sqrt_dbl;
    uint32_t sqrt_exp;

    uint32_t rsqrt_y0;
    int64_t rsqrt_d2;
    uint64_t rsqrt_m, rsqrt_dbl;
    uint32_t rsqrt_exp;
};

struct ChainIn {
    uint64_t a, b, c, d, e, f;
};

struct ChainRecord {
    uint8_t wca1, wca2, wcm1, wcm2, wcd, wcf1, wcf2;
    uint32_t y0, s0, r0;
    int64_t sec;
    uint64_t res_m, res_dbl, nat_dbl;
    uint32_t res_exp;
};

__global__ void k_dump_ops(const TripleIn* in, OpRecord* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double da = bits_dbl(in[i].a);
    double db = bits_dbl(in[i].b);
    double dc = bits_dbl(in[i].c);
    ufp64 ua = ufp64_from_double(da);
    ufp64 ub = ufp64_from_double(db);
    ufp64 uc = ufp64_from_double(dc);

    OpRecord rec{};
    rec.unpack_m = static_cast<uint64_t>(ua.m);
    rec.unpack_exp = flt_bits(ua.exp);
    rec.unpack_dbl = dbl_bits(ufp64_to_double(ua));

    add_ballots(ua, ub, rec.add_wc1, rec.add_wc2);
    ufp64 r_add = ufp64_add(ua, ub);
    rec.add_m = static_cast<uint64_t>(r_add.m);
    rec.add_exp = flt_bits(r_add.exp);
    rec.add_dbl = dbl_bits(ufp64_to_double(r_add));

    add_ballots(ua, {-ub.m, ub.exp}, rec.sub_wc1, rec.sub_wc2);
    ufp64 r_sub = ufp64_sub(ua, ub);
    rec.sub_m = static_cast<uint64_t>(r_sub.m);
    rec.sub_exp = flt_bits(r_sub.exp);
    rec.sub_dbl = dbl_bits(ufp64_to_double(r_sub));

    addc_ballots(ua, ub, rec.addc_wc1, rec.addc_wc2);
    ufp64 r_addc = ufp64_add_cancelling(ua, ub);
    rec.addc_m = static_cast<uint64_t>(r_addc.m);
    rec.addc_exp = flt_bits(r_addc.exp);
    rec.addc_dbl = dbl_bits(ufp64_to_double(r_addc));

    mul_ballots(ufp64_mul_exact(ua.m, ub.m), ua, ub, rec.mul_wc1, rec.mul_wc2);
    ufp64 r_mul = ufp64_mul(ua, ub);
    rec.mul_m = static_cast<uint64_t>(r_mul.m);
    rec.mul_exp = flt_bits(r_mul.exp);
    rec.mul_dbl = dbl_bits(ufp64_to_double(r_mul));

    mul_ballots(ufp64_mul_exact(ua.m, ua.m), ua, ua, rec.sqr_wc1, rec.sqr_wc2);
    ufp64 r_sqr = ufp64_sqr(ua);
    rec.sqr_m = static_cast<uint64_t>(r_sqr.m);
    rec.sqr_exp = flt_bits(r_sqr.exp);
    rec.sqr_dbl = dbl_bits(ufp64_to_double(r_sqr));

    fma_ballots(ua, ub, uc, rec.fma_wc1, rec.fma_wc2);
    ufp64 r_fma = ufp64_fma(ua, ub, uc);
    rec.fma_m = static_cast<uint64_t>(r_fma.m);
    rec.fma_exp = flt_bits(r_fma.exp);
    rec.fma_dbl = dbl_bits(ufp64_to_double(r_fma));

    rcp_seed_and_ballot(ub, rec.rcp_r0, rec.rcp_wc);
    ufp64 r_rcp = ufp64_rcp(ub);
    rec.rcp_m = static_cast<uint64_t>(r_rcp.m);
    rec.rcp_exp = flt_bits(r_rcp.exp);
    rec.rcp_dbl = dbl_bits(ufp64_to_double(r_rcp));

    div_seed_and_ballot(ua, ub, rec.div_r0, rec.div_wc);
    ufp64 r_div = ufp64_div(ua, ub);
    rec.div_m = static_cast<uint64_t>(r_div.m);
    rec.div_exp = flt_bits(r_div.exp);
    rec.div_dbl = dbl_bits(ufp64_to_double(r_div));

    sqrt_seeds(ua, rec.sqrt_y0, rec.sqrt_s0, rec.sqrt_sec);
    ufp64 r_sqrt = ufp64_sqrt(ua);
    rec.sqrt_m = static_cast<uint64_t>(r_sqrt.m);
    rec.sqrt_exp = flt_bits(r_sqrt.exp);
    rec.sqrt_dbl = dbl_bits(ufp64_to_double(r_sqrt));

    rsqrt_seeds(ua, rec.rsqrt_y0, rec.rsqrt_d2);
    ufp64 r_rsqrt = ufp64_rsqrt(ua);
    rec.rsqrt_m = static_cast<uint64_t>(r_rsqrt.m);
    rec.rsqrt_exp = flt_bits(r_rsqrt.exp);
    rec.rsqrt_dbl = dbl_bits(ufp64_to_double(r_rsqrt));

    out[i] = rec;
}

__global__ void k_dump_chains(const ChainIn* in, ChainRecord* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double da = bits_dbl(in[i].a), db = bits_dbl(in[i].b), dc = bits_dbl(in[i].c);
    double dd = bits_dbl(in[i].d), de = bits_dbl(in[i].e), df = bits_dbl(in[i].f);
    ufp64 ua = ufp64_from_double(da), ub = ufp64_from_double(db), uc = ufp64_from_double(dc);
    ufp64 ud = ufp64_from_double(dd), ue = ufp64_from_double(de), uf = ufp64_from_double(df);

    ChainRecord rec{};
    addc_ballots(ua, ub, rec.wca1, rec.wca2);
    ufp64 t1 = ufp64_add_cancelling(ua, ub);
    mul_ballots(ufp64_mul_exact(uc.m, ud.m), uc, ud, rec.wcm1, rec.wcm2);
    ufp64 t2 = ufp64_mul(uc, ud);
    sqrt_seeds(uf, rec.y0, rec.s0, rec.sec);
    ufp64 t3 = ufp64_sqrt(uf);
    div_seed_and_ballot(ue, t3, rec.r0, rec.wcd);
    ufp64 t4 = ufp64_div(ue, t3);
    fma_ballots(t1, t2, t4, rec.wcf1, rec.wcf2);
    ufp64 res = ufp64_fma(t1, t2, t4);

    double nat = __fma_rn(__dadd_rn(da, db), __dmul_rn(dc, dd), __ddiv_rn(de, __dsqrt_rn(df)));
    rec.res_m = static_cast<uint64_t>(res.m);
    rec.res_exp = flt_bits(res.exp);
    rec.res_dbl = dbl_bits(ufp64_to_double(res));
    rec.nat_dbl = dbl_bits(nat);
    out[i] = rec;
}

void run_on_device(cuda::device_ref dev) {
    // Build adversarial + random corpus (multiple of 32 for full-warp ballots).
    std::vector<uint64_t> edges = {
        0x0000000000000000ULL,  // +0
        0x8000000000000000ULL,  // -0
        0x7FF0000000000000ULL,  // +Inf
        0xFFF0000000000000ULL,  // -Inf
        0x7FF8000000000000ULL,  // qNaN
        0xFFF8000000000001ULL,  // -qNaN with payload
        0x7FF0000000000001ULL,  // sNaN
        0x0000000000000001ULL,  // +DBL_TRUE_MIN
        0x8000000000000001ULL,  // -DBL_TRUE_MIN
        0x000FFFFFFFFFFFFFULL,  // max subnormal
        0x800FFFFFFFFFFFFFULL,  // -max subnormal
        0x0010000000000000ULL,  // +DBL_MIN
        0x8010000000000000ULL,  // -DBL_MIN
        0x7FEFFFFFFFFFFFFFULL,  // +DBL_MAX
        0xFFEFFFFFFFFFFFFFULL,  // -DBL_MAX
        0x3FF0000000000000ULL,  // +1.0
        0xBFF0000000000000ULL,  // -1.0
        0x4000000000000000ULL,  // +2.0
        0xC000000000000000ULL,  // -2.0
        0x3FEFFFFFFFFFFFFFULL,  // 1 - 2^-53
        0x3FF0000000000001ULL,  // 1 + 2^-52
        0x3FFFFFFFFFFFFFFFULL,  // 2 - 2^-52 (near a.m = 2^61!)
        0x400FFFFFFFFFFFFFULL,  // 4 - 2^-51
        0x4010000000000000ULL,  // 4.0 (odd/even sqrt boundary)
        0x4020000000000000ULL,  // 8.0
        0x3CA0000000000000ULL,  // 2^-53
        0x3CB0000000000000ULL,  // 2^-52
        0x3C90000000000000ULL,  // 2^-54
        0x4340000000000000ULL,  // 2^53
        0x0000000100000000ULL,  // mid subnormal
        0x0000800000000000ULL,  // subnormal bit 47
        0x7FDFFFFFFFFFFFFFULL,  // near-overflow
    };

    std::vector<TripleIn> triples;
    // All pairs of edge values (plus cancellation & FMA-cancellation triples)
    for (std::size_t i = 0; i < edges.size(); ++i) {
        for (std::size_t j = 0; j < edges.size(); ++j) {
            uint64_t c = edges[(i * 7 + j * 13) % edges.size()];
            triples.push_back({edges[i], edges[j], c});
        }
    }
    // Targeted FMA near-cancellation (including the CCCL-failing input!) + Sterbenz + ties
    triples.push_back({
        dbl_bits(0x1.65be536431d12p-1),
        dbl_bits(0x1.d704f465cfa7cp-2),
        dbl_bits(-0x1.491c0bf7297d2p-2),
    });
    std::mt19937_64 rng(0x20270401ULL);
    for (int k = 0; k < 512; ++k) {
        uint64_t a = rng(), b = rng(), c = rng();
        if (k % 4 == 0) {
            // Near-exact FMA cancellation: c = -(a * b)
            double da = bits_dbl(a), db = bits_dbl(b);
            if (std::isfinite(da) && std::isfinite(db) && std::isfinite(da * db)) {
                c = dbl_bits(-(da * db));
            }
        } else if (k % 4 == 1) {
            // Exact or 1-ULP cancellation for add / add_cancelling
            b = (a ^ 0x8000000000000000ULL) + (k % 3) - 1;
        } else if (k % 4 == 2) {
            // Subnormal inputs
            a = (a & 0x800FFFFFFFFFFFFFULL);
            b = (b & 0x800FFFFFFFFFFFFFULL);
        }
        triples.push_back({a, b, c});
    }
    while (triples.size() % 32 != 0) triples.push_back({edges[15], edges[15], edges[0]});

    std::vector<ChainIn> chains;
    for (int k = 0; k < 256; ++k) {
        if (k < 32) {
            chains.push_back({
                edges[k % edges.size()],
                edges[(k * 3 + 1) % edges.size()],
                edges[(k * 5 + 2) % edges.size()],
                edges[(k * 7 + 3) % edges.size()],
                edges[(k * 11 + 4) % edges.size()],
                edges[(k * 13 + 5) % edges.size()],
            });
        } else {
            uint64_t a = rng(), b = rng(), c = rng(), d = rng(), e = rng(), f = rng();
            if (k % 3 == 0) f &= 0x7FFFFFFFFFFFFFFFULL;  // positive f for sqrt
            if (k % 3 == 1) b = (a ^ 0x8000000000000000ULL) + ((k & 7) - 3);
            chains.push_back({a, b, c, d, e, f});
        }
    }

    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto d_in = cuda::make_buffer<TripleIn>(stream, pool, triples.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<OpRecord>(stream, pool, triples.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const TripleIn>{triples.data(), triples.size()},
        cuda::std::span<TripleIn>{d_in.data(), triples.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(triples.size()),
        k_dump_ops,
        d_in.data(),
        d_out.data(),
        static_cast<int>(triples.size())
    );
    std::vector<OpRecord> h_out(triples.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const OpRecord>{d_out.data(), h_out.size()},
        cuda::std::span<OpRecord>{h_out.data(), h_out.size()}
    );

    auto d_cin = cuda::make_buffer<ChainIn>(stream, pool, chains.size(), cuda::no_init);
    auto d_cout = cuda::make_buffer<ChainRecord>(stream, pool, chains.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ChainIn>{chains.data(), chains.size()},
        cuda::std::span<ChainIn>{d_cin.data(), chains.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(chains.size()),
        k_dump_chains,
        d_cin.data(),
        d_cout.data(),
        static_cast<int>(chains.size())
    );
    std::vector<ChainRecord> h_cout(chains.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ChainRecord>{d_cout.data(), h_cout.size()},
        cuda::std::span<ChainRecord>{h_cout.data(), h_cout.size()}
    );
    stream.sync();

    for (std::size_t i = 0; i < triples.size(); ++i) {
        const auto& t = triples[i];
        const auto& r = h_out[i];
        std::printf(
            "UNPACK %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, r.unpack_m, r.unpack_exp, r.unpack_dbl
        );
        std::printf(
            "ADD %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, t.b, r.add_wc1, r.add_wc2, r.add_m, r.add_exp, r.add_dbl
        );
        std::printf(
            "SUB %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, t.b, r.sub_wc1, r.sub_wc2, r.sub_m, r.sub_exp, r.sub_dbl
        );
        std::printf(
            "ADDC %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, t.b, r.addc_wc1, r.addc_wc2, r.addc_m, r.addc_exp, r.addc_dbl
        );
        std::printf(
            "MUL %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, t.b, r.mul_wc1, r.mul_wc2, r.mul_m, r.mul_exp, r.mul_dbl
        );
        std::printf(
            "SQR %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, r.sqr_wc1, r.sqr_wc2, r.sqr_m, r.sqr_exp, r.sqr_dbl
        );
        std::printf(
            "FMA %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, t.b, t.c, r.fma_wc1, r.fma_wc2, r.fma_m, r.fma_exp, r.fma_dbl
        );
        std::printf(
            "RCP %016" PRIx64 " %08" PRIx32 " %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.b, r.rcp_r0, r.rcp_wc, r.rcp_m, r.rcp_exp, r.rcp_dbl
        );
        std::printf(
            "DIV %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, t.b, r.div_r0, r.div_wc, r.div_m, r.div_exp, r.div_dbl
        );
        std::printf(
            "SQRT %016" PRIx64 " %" PRIu32 " %" PRIu32 " %" PRId64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, r.sqrt_y0, r.sqrt_s0, r.sqrt_sec, r.sqrt_m, r.sqrt_exp, r.sqrt_dbl
        );
        std::printf(
            "RSQRT %016" PRIx64 " %" PRIu32 " %" PRId64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a, r.rsqrt_y0, r.rsqrt_d2, r.rsqrt_m, r.rsqrt_exp, r.rsqrt_dbl
        );
    }

    for (std::size_t i = 0; i < chains.size(); ++i) {
        const auto& c = chains[i];
        const auto& r = h_cout[i];
        std::printf(
            "CHAIN %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %016" PRIx64
            " %u %u %u %u %" PRIu32 " %" PRIu32 " %" PRId64 " %08" PRIx32 " %u %u %u"
            " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 " %016" PRIx64 "\n",
            c.a, c.b, c.c, c.d, c.e, c.f,
            r.wca1, r.wca2, r.wcm1, r.wcm2,
            r.y0, r.s0, r.sec, r.r0, r.wcd, r.wcf1, r.wcf2,
            r.res_m, r.res_exp, r.res_dbl, r.nat_dbl
        );
    }
}

}  // namespace

int main() {
    run_on_device(cuda::devices[0]);
    return 0;
}
