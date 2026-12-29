#include <fp64_emu/ufp64.cuh>

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <cfloat>
#include <cinttypes>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <random>
#include <vector>

using namespace fp64_emu;
using namespace fp64_emu::detail;
using namespace fp64_emu::detail;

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

// Mirror the exact per-lane cold-path predicates of ufp64.cuh so we can record the exact
// fallback decisions alongside calling the real ufp64_* functions.

__device__ void add_ballots(ufp64 a, ufp64 b, uint8_t& wc1, uint8_t& wc2) {
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap = (a.exp < b.exp);
    int64_t sum =
        (swap ? b.m : a.m) +
        detail::ptx::shift_right_arith64(swap ? a.m : b.m, detail::ptx::shift_count(diff));
    float e = detail::ptx::max_exp(a.exp, b.exp);
    auto hi = static_cast<int32_t>(detail::ptx::high_u32(sum));
    uint32_t s = detail::ptx::norm_shift(hi);
    uint64_t m = detail::ptx::shift_left64(static_cast<uint64_t>(sum), s) + 0x200ULL;
    bool tie = (static_cast<uint32_t>(m) & 1023u) == 0u;
    bool inexact_tie = tie && !(fabsf(diff) < 8.0f);
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    bool range = !(fabsf(e) < 1022.0f);
    bool zeros = (e == -detail::unpacked::kInf);
    wc1 = (inexact_tie || deep || range) ? 1 : 0;
    wc2 = ((deep && sum != 0LL) || (range && !zeros)) ? 1 : 0;
}

__device__ void addc_ballots(ufp64 a, ufp64 b, uint8_t& wc1, uint8_t& wc2) {
    float diff = __fsub_rn(a.exp, b.exp);
    bool swap =
        (a.exp < b.exp) || (a.exp == b.exp && static_cast<int32_t>(detail::ptx::high_u32(a.m)) <
                                                  static_cast<int32_t>(detail::ptx::high_u32(b.m)));
    int64_t small = swap ? a.m : b.m;
    uint32_t n = detail::ptx::shift_count(diff);
    int64_t sum = (swap ? b.m : a.m) + detail::ptx::shift_right_arith64(small, n);
    float e = detail::ptx::max_exp(a.exp, b.exp);
    auto hi = static_cast<int32_t>(detail::ptx::high_u32(sum));
    bool deep = static_cast<uint32_t>(hi + 1) < 2u;
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(deep ? static_cast<int32_t>(sum >> 1) : hi));
    uint32_t s = min(amt, 32u) + (deep ? 30u : 0xFFFFFFFFu);
    uint64_t m = detail::ptx::shift_left64(static_cast<uint64_t>(sum), s) + 0x200ULL;
    bool tie = (static_cast<uint32_t>(m) & 1023u) == 0u;
    bool inexact_tie = tie && !(fabsf(diff) < 8.0f);
    bool range = !(fabsf(e) < 1022.0f) && e != -detail::unpacked::kInf;
    wc1 = (inexact_tie || range) ? 1 : 0;
    wc2 = range ? 1 : 0;
}

__device__ void mul_ballots(detail::ptx::product p, ufp64 a, ufp64 b, uint8_t& wc1, uint8_t& wc2) {
    uint32_t top_hi = detail::ptx::high_u32(p.top);
    auto top_lo = static_cast<uint32_t>(p.top);
    bool big = (top_hi + 0x02000000u) >= 0x04000000u;
    uint32_t sh = big ? 3u : 4u;
    uint32_t lo = detail::ptx::funnel_shl(p.mid, top_lo, sh);
    float e = __fadd_rn(a.exp, b.exp);
    e = big ? __fadd_rn(e, 1.0f) : e;
    bool tie = ((lo ^ 0x80u) & 0xFFu) == 0u;
    bool range = !(fabsf(e) < 1022.0f);
    wc1 = (tie || range) ? 1 : 0;
    wc2 = (range && e != -detail::unpacked::kInf) ? 1 : 0;
}

__device__ void fma_ballots(ufp64 a, ufp64 b, ufp64 c, uint8_t& wc1, uint8_t& wc2) {
    detail::ptx::product96 x = detail::ptx::mul_hi96(a.m, b.m);
    int64_t p = x.top;
    float p_exp = __fadd_rn(__fadd_rn(a.exp, b.exp), 4.0f);
    float diff = __fsub_rn(p_exp, c.exp);
    bool swap = (diff < 0.0f);
    uint32_t n = detail::ptx::shift_count(diff);
    int64_t small = swap ? p : c.m;
    int64_t sum = swap ? c.m : p;
    uint32_t frac = (n > 63u) ? static_cast<uint32_t>(detail::ptx::shift_right_arith32(
                                    static_cast<int32_t>(detail::ptx::high_u32(small)), n - 64u
                                ))
                              : detail::ptx::high_u32(
                                    static_cast<int64_t>(detail::ptx::shift_left64(
                                        static_cast<uint64_t>(small), 64u - n
                                    ))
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
        : "l"(detail::ptx::shift_right_arith64(small, n)), "r"(x.mid), "r"(swap ? n : 0u));
    float e = detail::ptx::max_exp(p_exp, c.exp);
    auto hi = static_cast<int32_t>(detail::ptx::high_u32(sum));
    auto lo = static_cast<uint32_t>(sum);
    uint32_t amt;
    asm("bfind.shiftamt.s32 %0, %1;" : "=r"(amt) : "r"(hi));
    uint32_t s = amt - 2u;
    uint32_t guard = detail::ptx::funnel_shl(frac, lo, amt + 10u);
    float rexp = __fadd_rn(e, detail::ptx::small_to_float(1 - static_cast<int32_t>(s)));
    bool ambiguous = (((guard + 1u) ^ 0x00100000u) & 0x001FFFFEu) == 0u;
    bool deep = static_cast<uint32_t>(hi + 2048) < 4096u;
    bool cold = ambiguous || deep || !(fabsf(rexp) < 1022.0f);
    bool zeros = (e == -detail::unpacked::kInf);
    wc1 = cold ? 1 : 0;
    wc2 = (cold && !zeros) ? 1 : 0;
}

__device__ void rcp_seed_and_ballot(ufp64 b, uint32_t& r0_out, uint8_t& wc) {
    int32_t r0 = detail::unpacked::rcp_seed_q30(b.m);
    r0_out = static_cast<uint32_t>(r0);
    int64_t y = detail::unpacked::rcp_q60(b.m);
    uint32_t k = (detail::ptx::high_u32(y) + 0x10000000u) < 0x20000000u ? 1u : 0u;
    float e = __fsub_rn((k != 0u) ? -1.0f : 0.0f, b.exp);
    wc = !(fabsf(e) < 1022.0f) ? 1 : 0;
}

__device__ void div_seed_and_ballot(ufp64 a, ufp64 b, uint32_t& r0_out, uint8_t& wc) {
    int32_t r0 = detail::unpacked::rcp_seed_q30(b.m);
    r0_out = static_cast<uint32_t>(r0);
    int64_t top = detail::ptx::smul61_top64(a.m, detail::unpacked::rcp_q60(b.m));
    uint32_t k = (detail::ptx::high_u32(top) + 0x01000000u) < 0x02000000u ? 1u : 0u;
    float e = __fsub_rn(a.exp, b.exp);
    e = (k != 0u) ? __fadd_rn(e, -1.0f) : e;
    wc = !(fabsf(e) < 1022.0f) ? 1 : 0;
}

__device__ void sqrt_seeds(ufp64 a, uint32_t& y0_q23, uint32_t& s0_q23, int64_t& second_out) {
    uint32_t odd;
    float half;
    float xf = detail::unpacked::sqrt_split(a, odd, half);
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0f) : "f"(xf));
    y0f = ::fminf(::fmaxf(y0f, 0.5f), 1.0f);
    float y0p1 = __fadd_rn(y0f, 1.0f);
    y0f = __fsub_rn(y0p1, 1.0f);
    float s0f = ::fminf(::fmaxf(__fmul_rn(xf, y0f), 1.0f), 2.0f);
    y0_q23 = __float_as_uint(y0p1) - 0x3F800000u;
    s0_q23 = __float_as_uint(s0f) - 0x3F000000u;
    uint32_t s0_q30 = s0_q23 << 7;
    uint64_t s2_q60;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(s2_q60) : "r"(s0_q30), "r"(s0_q30));
    auto r_q60 = static_cast<int64_t>((static_cast<uint64_t>(a.m) << odd) - s2_q60);
    float tf = __fmul_rn(detail::ptx::small_to_float(static_cast<int32_t>(r_q60 >> 20)), y0f);
    float eps = __fmaf_rn(s0f, y0f, -1.0f);
    float corr = __fmaf_rn(__fmul_rn(tf, 0x1p-42f), y0f, eps);
    float second = __fmaf_rn(__fmul_rn(tf, -0x1p19f), corr, detail::ptx::kFloatToIntMagic);
    second_out = static_cast<int64_t>(__float_as_int(second) - 0x4B400000);
}

__device__ void rsqrt_seeds(ufp64 a, uint32_t& y0_q23, int64_t& d2_out) {
    uint32_t odd;
    float half;
    float y0f;
    asm("rsqrt.approx.ftz.f32 %0, %1;"
        : "=f"(y0f)
        : "f"(detail::unpacked::sqrt_split(a, odd, half)));
    y0f = ::fminf(::fmaxf(y0f, 0.5f), 1.0f);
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
    float ef = detail::ptx::small_to_float(static_cast<int32_t>(e_q59 >> 17));
    float d2 = __fmaf_rn(__fmul_rn(ef, 0.75f * 0x1p-24f), ef, detail::ptx::kFloatToIntMagic);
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

    uint64_t pure_fma_m, pure_fma_dbl;
    uint32_t pure_fma_exp;

    uint64_t exact_int_m, exact_int_dbl;
    uint32_t exact_int_exp;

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

struct RawUfp64 {
    uint64_t m;
    uint32_t exp;
};

struct CmpIn {
    RawUfp64 a, b;
};

struct CmpRecord {
    uint32_t flags;
    uint64_t fmin_m, fmin_dbl;
    uint32_t fmin_exp;
    uint64_t fmax_m, fmax_dbl;
    uint32_t fmax_exp;
};

struct RoundIn {
    RawUfp64 a;
    int32_t n;
};

struct RoundRecord {
    uint64_t tr_m, tr_dbl;
    uint32_t tr_exp;
    uint64_t fl_m, fl_dbl;
    uint32_t fl_exp;
    uint64_t ce_m, ce_dbl;
    uint32_t ce_exp;
    uint64_t ld_m, ld_dbl;
    uint32_t ld_exp;
};

struct CvtFromI32Record {
    uint32_t k;
    uint64_t m, dbl;
    uint32_t exp;
};

struct CvtFromI64Record {
    uint64_t k;
    uint64_t m, dbl;
    uint32_t exp;
};

struct CvtFromF32Record {
    uint32_t f;
    uint64_t m, dbl;
    uint32_t exp;
};

struct CvtToRecord {
    uint32_t i32, u32, f32;
    uint64_t i64, u64;
};

__device__ ufp64 raw_to_ufp64(RawUfp64 r) {
    return ufp64::from_raw(static_cast<int64_t>(r.m), __uint_as_float(r.exp));
}

__global__ void k_dump_cmp(const CmpIn* in, CmpRecord* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 a = raw_to_ufp64(in[i].a);
    ufp64 b = raw_to_ufp64(in[i].b);
    CmpRecord r{};
    r.flags = (fp64_emu::isnan(a) ? 1u : 0u) | (fp64_emu::iszero(a) ? 2u : 0u) |
              (fp64_emu::isinf(a) ? 4u : 0u) | (fp64_emu::isfinite(a) ? 8u : 0u) |
              (fp64_emu::signbit(a) ? 16u : 0u) | ((a == b) ? 32u : 0u) | ((a < b) ? 64u : 0u) |
              ((a <= b) ? 128u : 0u);
    ufp64 mn = fp64_emu::fmin(a, b);
    ufp64 mx = fp64_emu::fmax(a, b);
    r.fmin_m = static_cast<uint64_t>(mn.m);
    r.fmin_exp = flt_bits(mn.exp);
    r.fmin_dbl = dbl_bits(static_cast<double>(mn));
    r.fmax_m = static_cast<uint64_t>(mx.m);
    r.fmax_exp = flt_bits(mx.exp);
    r.fmax_dbl = dbl_bits(static_cast<double>(mx));
    out[i] = r;
}

__global__ void k_dump_round(const RoundIn* in, RoundRecord* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 a = raw_to_ufp64(in[i].a);
    ufp64 tr = fp64_emu::trunc(a);
    ufp64 fl = fp64_emu::floor(a);
    ufp64 ce = fp64_emu::ceil(a);
    ufp64 ld = fp64_emu::ldexp(a, in[i].n);
    RoundRecord r{};
    r.tr_m = static_cast<uint64_t>(tr.m);
    r.tr_exp = flt_bits(tr.exp);
    r.tr_dbl = dbl_bits(static_cast<double>(tr));
    r.fl_m = static_cast<uint64_t>(fl.m);
    r.fl_exp = flt_bits(fl.exp);
    r.fl_dbl = dbl_bits(static_cast<double>(fl));
    r.ce_m = static_cast<uint64_t>(ce.m);
    r.ce_exp = flt_bits(ce.exp);
    r.ce_dbl = dbl_bits(static_cast<double>(ce));
    r.ld_m = static_cast<uint64_t>(ld.m);
    r.ld_exp = flt_bits(ld.exp);
    r.ld_dbl = dbl_bits(static_cast<double>(ld));
    out[i] = r;
}

__global__ void
k_dump_cvt_from_i32(const uint32_t* in, CvtFromI32Record* out_s, CvtFromI32Record* out_u, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    uint32_t bits = in[i];
    ufp64 us = ufp64(static_cast<int32_t>(bits));
    ufp64 uu = ufp64(bits);
    out_s[i] = {
        bits, static_cast<uint64_t>(us.m), dbl_bits(static_cast<double>(us)), flt_bits(us.exp)
    };
    out_u[i] = {
        bits, static_cast<uint64_t>(uu.m), dbl_bits(static_cast<double>(uu)), flt_bits(uu.exp)
    };
}

__global__ void
k_dump_cvt_from_i64(const uint64_t* in, CvtFromI64Record* out_s, CvtFromI64Record* out_u, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    uint64_t bits = in[i];
    ufp64 us = ufp64(static_cast<int64_t>(bits));
    ufp64 uu = ufp64(bits);
    out_s[i] = {
        bits, static_cast<uint64_t>(us.m), dbl_bits(static_cast<double>(us)), flt_bits(us.exp)
    };
    out_u[i] = {
        bits, static_cast<uint64_t>(uu.m), dbl_bits(static_cast<double>(uu)), flt_bits(uu.exp)
    };
}

__global__ void k_dump_cvt_from_f32(const uint32_t* in, CvtFromF32Record* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    uint32_t bits = in[i];
    ufp64 u = ufp64(__uint_as_float(bits));
    out[i] = {bits, static_cast<uint64_t>(u.m), dbl_bits(static_cast<double>(u)), flt_bits(u.exp)};
}

__global__ void k_dump_cvt_to(const RawUfp64* in, CvtToRecord* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 a = raw_to_ufp64(in[i]);
    CvtToRecord r{};
    r.i32 = static_cast<uint32_t>(static_cast<int32_t>(a));
    r.u32 = static_cast<uint32_t>(a);
    r.i64 = static_cast<uint64_t>(static_cast<int64_t>(a));
    r.u64 = static_cast<uint64_t>(a);
    r.f32 = flt_bits(static_cast<float>(a));
    out[i] = r;
}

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
    ufp64 ua = ufp64(da);
    ufp64 ub = ufp64(db);
    ufp64 uc = ufp64(dc);

    OpRecord rec{};
    rec.unpack_m = static_cast<uint64_t>(ua.m);
    rec.unpack_exp = flt_bits(ua.exp);
    rec.unpack_dbl = dbl_bits(static_cast<double>(ua));

    add_ballots(ua, ub, rec.add_wc1, rec.add_wc2);
    ufp64 r_add = add(ua, ub);
    rec.add_m = static_cast<uint64_t>(r_add.m);
    rec.add_exp = flt_bits(r_add.exp);
    rec.add_dbl = dbl_bits(static_cast<double>(r_add));

    add_ballots(ua, -ub, rec.sub_wc1, rec.sub_wc2);
    ufp64 r_sub = sub(ua, ub);
    rec.sub_m = static_cast<uint64_t>(r_sub.m);
    rec.sub_exp = flt_bits(r_sub.exp);
    rec.sub_dbl = dbl_bits(static_cast<double>(r_sub));

    addc_ballots(ua, ub, rec.addc_wc1, rec.addc_wc2);
    ufp64 r_addc = add_cancelling(ua, ub);
    rec.addc_m = static_cast<uint64_t>(r_addc.m);
    rec.addc_exp = flt_bits(r_addc.exp);
    rec.addc_dbl = dbl_bits(static_cast<double>(r_addc));

    mul_ballots(detail::ptx::mul_exact(ua.m, ub.m), ua, ub, rec.mul_wc1, rec.mul_wc2);
    ufp64 r_mul = mul(ua, ub);
    rec.mul_m = static_cast<uint64_t>(r_mul.m);
    rec.mul_exp = flt_bits(r_mul.exp);
    rec.mul_dbl = dbl_bits(static_cast<double>(r_mul));

    mul_ballots(detail::ptx::mul_exact(ua.m, ua.m), ua, ua, rec.sqr_wc1, rec.sqr_wc2);
    ufp64 r_sqr = sqr(ua);
    rec.sqr_m = static_cast<uint64_t>(r_sqr.m);
    rec.sqr_exp = flt_bits(r_sqr.exp);
    rec.sqr_dbl = dbl_bits(static_cast<double>(r_sqr));

    fma_ballots(ua, ub, uc, rec.fma_wc1, rec.fma_wc2);
    ufp64 r_fma = fma(ua, ub, uc);
    rec.fma_m = static_cast<uint64_t>(r_fma.m);
    rec.fma_exp = flt_bits(r_fma.exp);
    rec.fma_dbl = dbl_bits(static_cast<double>(r_fma));

    ufp64 pa{ua};
    ufp64 pb{ub};
    ufp64 pc{uc};
    ufp64 r_pfma = fma(pa, pb, pc);
    rec.pure_fma_m = static_cast<uint64_t>(r_pfma.m);
    rec.pure_fma_exp = flt_bits(r_pfma.exp);
    rec.pure_fma_dbl = dbl_bits(static_cast<double>(r_pfma));

    ufp64 r_eint = detail::unpacked::fma_exact_int(pa, pb, pc);
    rec.exact_int_m = static_cast<uint64_t>(r_eint.m);
    rec.exact_int_exp = flt_bits(r_eint.exp);
    rec.exact_int_dbl = dbl_bits(static_cast<double>(r_eint));

    rcp_seed_and_ballot(ub, rec.rcp_r0, rec.rcp_wc);
    ufp64 r_rcp = rcp(ub);
    rec.rcp_m = static_cast<uint64_t>(r_rcp.m);
    rec.rcp_exp = flt_bits(r_rcp.exp);
    rec.rcp_dbl = dbl_bits(static_cast<double>(r_rcp));

    div_seed_and_ballot(ua, ub, rec.div_r0, rec.div_wc);
    ufp64 r_div = div(ua, ub);
    rec.div_m = static_cast<uint64_t>(r_div.m);
    rec.div_exp = flt_bits(r_div.exp);
    rec.div_dbl = dbl_bits(static_cast<double>(r_div));

    sqrt_seeds(ua, rec.sqrt_y0, rec.sqrt_s0, rec.sqrt_sec);
    ufp64 r_sqrt = sqrt(ua);
    rec.sqrt_m = static_cast<uint64_t>(r_sqrt.m);
    rec.sqrt_exp = flt_bits(r_sqrt.exp);
    rec.sqrt_dbl = dbl_bits(static_cast<double>(r_sqrt));

    rsqrt_seeds(ua, rec.rsqrt_y0, rec.rsqrt_d2);
    ufp64 r_rsqrt = rsqrt(ua);
    rec.rsqrt_m = static_cast<uint64_t>(r_rsqrt.m);
    rec.rsqrt_exp = flt_bits(r_rsqrt.exp);
    rec.rsqrt_dbl = dbl_bits(static_cast<double>(r_rsqrt));

    out[i] = rec;
}

__global__ void k_dump_chains(const ChainIn* in, ChainRecord* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double da = bits_dbl(in[i].a), db = bits_dbl(in[i].b), dc = bits_dbl(in[i].c);
    double dd = bits_dbl(in[i].d), de = bits_dbl(in[i].e), df = bits_dbl(in[i].f);
    ufp64 ua = ufp64(da), ub = ufp64(db), uc = ufp64(dc);
    ufp64 ud = ufp64(dd), ue = ufp64(de), uf = ufp64(df);

    ChainRecord rec{};
    addc_ballots(ua, ub, rec.wca1, rec.wca2);
    ufp64 t1 = add_cancelling(ua, ub);
    mul_ballots(detail::ptx::mul_exact(uc.m, ud.m), uc, ud, rec.wcm1, rec.wcm2);
    ufp64 t2 = mul(uc, ud);
    sqrt_seeds(uf, rec.y0, rec.s0, rec.sec);
    ufp64 t3 = sqrt(uf);
    div_seed_and_ballot(ue, t3, rec.r0, rec.wcd);
    ufp64 t4 = div(ue, t3);
    fma_ballots(t1, t2, t4, rec.wcf1, rec.wcf2);
    ufp64 res = fma(t1, t2, t4);

    double nat = __fma_rn(__dadd_rn(da, db), __dmul_rn(dc, dd), __ddiv_rn(de, __dsqrt_rn(df)));
    rec.res_m = static_cast<uint64_t>(res.m);
    rec.res_exp = flt_bits(res.exp);
    rec.res_dbl = dbl_bits(static_cast<double>(res));
    rec.nat_dbl = dbl_bits(nat);
    out[i] = rec;
}

// False if no warp appended for the FMA fast path stayed on it.
bool run_on_device(cuda::device_ref dev) {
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
    // Exact FMA ties (guard == 0x00100000), rounding carry at 2^53, and exact zero cancellation.
    triples.push_back({dbl_bits(1.0), dbl_bits(0x1p-53), dbl_bits(1.0)});
    triples.push_back({dbl_bits(1.0), dbl_bits(0x1p-53), dbl_bits(1.0 + 0x1p-52)});
    triples.push_back({dbl_bits(1.5), dbl_bits(0x1p-53), dbl_bits(2.0 - 0x1p-52)});
    triples.push_back({dbl_bits(2.0 - 0x1p-52), dbl_bits(1.0), dbl_bits(0x1p-53)});
    triples.push_back(
        {dbl_bits(1.0 + 0x1p-52),
         dbl_bits(1.0 + 0x1p-52),
         dbl_bits(-(1.0 + 0x1p-52) * (1.0 + 0x1p-52))}
    );
    triples.push_back(
        {dbl_bits(1.0 + 0x1p-27), dbl_bits(1.0 + 0x1p-27), dbl_bits(-1.0 - 0x1p-26 - 0x1p-54)}
    );
    triples.push_back({dbl_bits(1.0), dbl_bits(0x1p-120), dbl_bits(1.0)});
    triples.push_back({dbl_bits(1.0), dbl_bits(0x1p-120), dbl_bits(-1.0)});
    std::mt19937_64 rng(0x20270401ULL);  // NOLINT(cert-msc51-cpp)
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

    // Exponents in [0, 7] keep whole warps on the FMA fast path, which the corpus above does not.
    std::mt19937_64 fast_rng(0x20261223ULL);  // NOLINT(cert-msc51-cpp)
    auto fast_operand = [&] {
        uint64_t r = fast_rng();
        return (r & 0x800FFFFFFFFFFFFFULL) | ((1023 + ((r >> 52) & 7)) << 52);
    };
    const std::size_t fast_begin = triples.size();
    for (int k = 0; k < 256; ++k) {
        triples.push_back({fast_operand(), fast_operand(), fast_operand()});
    }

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

    int fast_warps = 0;
    for (std::size_t w = fast_begin; w < h_out.size(); w += 32) {
        bool fast = true;
        for (std::size_t i = w; i < w + 32; ++i) fast = fast && h_out[i].fma_wc1 == 0;
        fast_warps += fast;
    }
    if (fast_warps == 0) {
        std::fprintf(stderr, "FAIL: no appended warp ran the FMA fast path\n");
        return false;
    }

    for (std::size_t i = 0; i < triples.size(); ++i) {
        const auto& t = triples[i];
        const auto& r = h_out[i];
        std::printf(
            "UNPACK %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a,
            r.unpack_m,
            r.unpack_exp,
            r.unpack_dbl
        );
        std::printf(
            "ADD %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a,
            t.b,
            r.add_wc1,
            r.add_wc2,
            r.add_m,
            r.add_exp,
            r.add_dbl
        );
        std::printf(
            "SUB %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a,
            t.b,
            r.sub_wc1,
            r.sub_wc2,
            r.sub_m,
            r.sub_exp,
            r.sub_dbl
        );
        std::printf(
            "ADDC %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64
            "\n",
            t.a,
            t.b,
            r.addc_wc1,
            r.addc_wc2,
            r.addc_m,
            r.addc_exp,
            r.addc_dbl
        );
        std::printf(
            "MUL %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a,
            t.b,
            r.mul_wc1,
            r.mul_wc2,
            r.mul_m,
            r.mul_exp,
            r.mul_dbl
        );
        std::printf(
            "SQR %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.a,
            r.sqr_wc1,
            r.sqr_wc2,
            r.sqr_m,
            r.sqr_exp,
            r.sqr_dbl
        );
        std::printf(
            "FMA %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %u %u %016" PRIx64 " %08" PRIx32
            " %016" PRIx64 "\n",
            t.a,
            t.b,
            t.c,
            r.fma_wc1,
            r.fma_wc2,
            r.fma_m,
            r.fma_exp,
            r.fma_dbl
        );
        std::printf(
            "PURE_FMA %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %u %016" PRIx64 " %08" PRIx32
            " %016" PRIx64 "\n",
            t.a,
            t.b,
            t.c,
            r.fma_wc1,
            r.pure_fma_m,
            r.pure_fma_exp,
            r.pure_fma_dbl
        );
        std::printf(
            "FMA_EXACT_INT %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %08" PRIx32
            " %016" PRIx64 "\n",
            t.a,
            t.b,
            t.c,
            r.exact_int_m,
            r.exact_int_exp,
            r.exact_int_dbl
        );
        std::printf(
            "RCP %016" PRIx64 " %08" PRIx32 " %u %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            t.b,
            r.rcp_r0,
            r.rcp_wc,
            r.rcp_m,
            r.rcp_exp,
            r.rcp_dbl
        );
        std::printf(
            "DIV %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %u %016" PRIx64 " %08" PRIx32
            " %016" PRIx64 "\n",
            t.a,
            t.b,
            r.div_r0,
            r.div_wc,
            r.div_m,
            r.div_exp,
            r.div_dbl
        );
        std::printf(
            "SQRT %016" PRIx64 " %" PRIu32 " %" PRIu32 " %" PRId64 " %016" PRIx64 " %08" PRIx32
            " %016" PRIx64 "\n",
            t.a,
            r.sqrt_y0,
            r.sqrt_s0,
            r.sqrt_sec,
            r.sqrt_m,
            r.sqrt_exp,
            r.sqrt_dbl
        );
        std::printf(
            "RSQRT %016" PRIx64 " %" PRIu32 " %" PRId64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64
            "\n",
            t.a,
            r.rsqrt_y0,
            r.rsqrt_d2,
            r.rsqrt_m,
            r.rsqrt_exp,
            r.rsqrt_dbl
        );
    }

    for (std::size_t i = 0; i < chains.size(); ++i) {
        const auto& c = chains[i];
        const auto& r = h_cout[i];
        std::printf(
            "CHAIN %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %016" PRIx64 " %016" PRIx64
            " %016" PRIx64 " %u %u %u %u %" PRIu32 " %" PRIu32 " %" PRId64 " %08" PRIx32
            " %u %u %u"
            " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 " %016" PRIx64 "\n",
            c.a,
            c.b,
            c.c,
            c.d,
            c.e,
            c.f,
            r.wca1,
            r.wca2,
            r.wcm1,
            r.wcm2,
            r.y0,
            r.s0,
            r.sec,
            r.r0,
            r.wcd,
            r.wcf1,
            r.wcf2,
            r.res_m,
            r.res_exp,
            r.res_dbl,
            r.nat_dbl
        );
    }

    auto h_flt_bits = [](float x) {
        uint32_t u = 0;
        std::memcpy(&u, &x, sizeof(u));
        return u;
    };
    constexpr uint64_t kOneM = 1ULL << 60;
    constexpr uint64_t kNegOneM = 0ULL - kOneM;
    constexpr uint64_t kTwo61M = 1ULL << 61;
    constexpr uint64_t kNegTwo61M = 0ULL - kTwo61M;
    const uint32_t kExpNegInf = h_flt_bits(-HUGE_VALF);
    const uint32_t kExpPosInf = h_flt_bits(HUGE_VALF);
    const uint32_t kExpNaN = h_flt_bits(NAN);
    auto mk_raw = [&](int64_t m, float e) -> RawUfp64 {
        return {static_cast<uint64_t>(m), h_flt_bits(e)};
    };
    auto mk_from_double = [&](double x) -> RawUfp64 {
        ufp64 u = ufp64(x);
        return {static_cast<uint64_t>(u.m), h_flt_bits(u.exp)};
    };

    // Valid raw ufp64 corpus covering +-0, +-Inf, NaN, subnormals, rounding edges, and |m| = 2^61
    // (keep e <= 1022 whenever |m| == 2^61 to satisfy Ufp64.Valid).
    std::vector<RawUfp64> raw_vals = {
        {kOneM, kExpNegInf},
        {kNegOneM, kExpNegInf},
        {kOneM, kExpPosInf},
        {kNegOneM, kExpPosInf},
        {kOneM, kExpNaN},
        {kNegOneM, kExpNaN},
        mk_from_double(0.5),
        mk_from_double(-0.5),
        mk_from_double(1.0),
        mk_from_double(-1.0),
        mk_from_double(1.5),
        mk_from_double(-1.5),
        mk_from_double(std::ldexp(1.0, 52) - 0.5),
        mk_from_double(-(std::ldexp(1.0, 52) - 0.5)),
        mk_from_double(std::ldexp(1.0, 52)),
        mk_from_double(-std::ldexp(1.0, 52)),
        mk_from_double(std::ldexp(1.0, 53) - 1.0),
        mk_from_double(DBL_TRUE_MIN),
        mk_from_double(-DBL_TRUE_MIN),
        mk_from_double(DBL_MIN),
        mk_from_double(-DBL_MIN),
        mk_from_double(DBL_MAX),
        mk_from_double(-DBL_MAX),
        {kTwo61M, h_flt_bits(0.0f)},
        {kNegTwo61M, h_flt_bits(0.0f)},
        {kTwo61M, h_flt_bits(-1.0f)},
        {kNegTwo61M, h_flt_bits(-1.0f)},
        {kTwo61M, h_flt_bits(-1022.0f)},
        {kNegTwo61M, h_flt_bits(-1022.0f)},
        {kTwo61M, h_flt_bits(1022.0f)},
        {kNegTwo61M, h_flt_bits(1022.0f)},
        {kOneM, h_flt_bits(1023.0f)},
        {kNegOneM, h_flt_bits(1023.0f)},
        {kOneM, h_flt_bits(-1023.0f)},
        {kNegOneM, h_flt_bits(-1023.0f)},
        {kOneM, h_flt_bits(-1074.0f)},
        {kNegOneM, h_flt_bits(-1074.0f)},
        mk_raw(static_cast<int64_t>(kOneM + 0x100ULL), -1023.0f),
        mk_raw(-static_cast<int64_t>(kOneM + 0x100ULL), -1023.0f),
        mk_raw(static_cast<int64_t>(kOneM + 0x100ULL), 0.0f),
        mk_raw(-static_cast<int64_t>(kOneM + 0x100ULL), 0.0f),
        mk_from_double(std::ldexp(1.0, -1022) - DBL_TRUE_MIN),
        mk_from_double(-std::ldexp(1.0, 31) - 0.5),
        mk_from_double(-std::ldexp(1.0, 31)),
        mk_from_double(std::ldexp(1.0, 31) - 0.5),
        mk_from_double(std::ldexp(1.0, 31)),
        mk_from_double(std::ldexp(1.0, 32) - 0.5),
        mk_from_double(std::ldexp(1.0, 32)),
        mk_from_double(-std::ldexp(1.0, 63)),
        mk_from_double(std::ldexp(1.0, 63) - 1024.0),
        mk_from_double(std::ldexp(1.0, 63)),
        mk_from_double(std::ldexp(1.0, 64) - 2048.0),
        mk_from_double(std::ldexp(1.0, 64)),
        mk_from_double(1e20),
        mk_from_double(-1e20),
        mk_from_double(std::ldexp(1.0, -150)),
        mk_from_double(-std::ldexp(1.0, -150)),
        mk_from_double(std::ldexp(3.0, -150)),
        mk_from_double(-std::ldexp(3.0, -150)),
        mk_from_double(std::ldexp(1.0, -149)),
        mk_from_double(-std::ldexp(1.0, -149)),
        mk_from_double(std::ldexp(1.0, -126) - std::ldexp(1.0, -150)),
        mk_from_double(static_cast<double>(FLT_MAX)),
        mk_from_double(-static_cast<double>(FLT_MAX)),
        mk_from_double(std::ldexp(static_cast<double>((1u << 25) - 1u), 103)),
        mk_from_double(-std::ldexp(static_cast<double>((1u << 25) - 1u), 103)),
    };
    std::vector<RawUfp64> cmp_set;
    for (int idx : {
             0,  1,  2,  3,  4,  5,  6,  7,  8,  9,  10, 11, 17, 18, 19, 20, 21, 22,
             23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
         }) {
        cmp_set.push_back(raw_vals[idx]);
    }
    std::vector<CmpIn> cmp_in;
    cmp_in.reserve(cmp_set.size() * cmp_set.size());
    for (const auto& a : cmp_set) {
        for (const auto& b : cmp_set) cmp_in.push_back({a, b});
    }

    const int32_t ldexp_ns[] = {-4097, -1075, -1074, -1023, -53, -1, 0, 1, 53, 1023, 2098, 4097};
    std::vector<RoundIn> round_in;
    round_in.reserve(raw_vals.size() * 12);
    for (const auto& a : raw_vals) {
        for (int32_t n_val : ldexp_ns) round_in.push_back({a, n_val});
    }

    std::vector<uint32_t> i32_in = {
        0u,
        1u,
        0xFFFFFFFFu,
        2u,
        0xFFFFFFFEu,
        0x40000001u,
        0xBFFFFFFFu,
        0x7FFFFFFFu,
        0x80000000u,
        0x80000001u,
        0x00800000u,
        0x01000001u,
    };
    for (int k = 0; k < 64; ++k) i32_in.push_back(static_cast<uint32_t>(rng()));

    std::vector<uint64_t> i64_in = {
        0ULL,
        1ULL,
        0xFFFFFFFFFFFFFFFFULL,
        2ULL,
        0xFFFFFFFFFFFFFFFEULL,
        (1ULL << 53) - 1ULL,
        1ULL << 53,
        (1ULL << 53) + 1ULL,
        (1ULL << 53) + 2ULL,
        (1ULL << 53) + 3ULL,
        0ULL - ((1ULL << 53) + 1ULL),
        0ULL - ((1ULL << 53) + 3ULL),
        (1ULL << 54) - 1ULL,
        0x7FFFFFFFFFFFFFFFULL,
        0x8000000000000000ULL,
        0x8000000000000001ULL,
        0x000FFFFFFFFFFFFFULL,
        0x0010000000000001ULL,
    };
    for (int k = 0; k < 64; ++k) i64_in.push_back(rng());

    std::vector<uint32_t> f32_in = {
        0x00000000u,
        0x80000000u,
        0x7F800000u,
        0xFF800000u,
        0x7FC00000u,
        0x7F800001u,
        0xFFC01234u,
        h_flt_bits(FLT_TRUE_MIN),
        h_flt_bits(-FLT_TRUE_MIN),
        h_flt_bits(FLT_MIN),
        h_flt_bits(-FLT_MIN),
        h_flt_bits(1.0f),
        h_flt_bits(-1.0f),
        h_flt_bits(FLT_MAX),
        h_flt_bits(-FLT_MAX),
        0x007FFFFFu,
        0x807FFFFFu,
        0x00000002u,
    };
    for (int k = 0; k < 64; ++k) f32_in.push_back(static_cast<uint32_t>(rng()));

    auto d_cmp_in = cuda::make_buffer<CmpIn>(stream, pool, cmp_in.size(), cuda::no_init);
    auto d_cmp_out = cuda::make_buffer<CmpRecord>(stream, pool, cmp_in.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CmpIn>{cmp_in.data(), cmp_in.size()},
        cuda::std::span<CmpIn>{d_cmp_in.data(), cmp_in.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(cmp_in.size()),
        k_dump_cmp,
        d_cmp_in.data(),
        d_cmp_out.data(),
        static_cast<int>(cmp_in.size())
    );
    std::vector<CmpRecord> h_cmp_out(cmp_in.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CmpRecord>{d_cmp_out.data(), h_cmp_out.size()},
        cuda::std::span<CmpRecord>{h_cmp_out.data(), h_cmp_out.size()}
    );

    auto d_rnd_in = cuda::make_buffer<RoundIn>(stream, pool, round_in.size(), cuda::no_init);
    auto d_rnd_out = cuda::make_buffer<RoundRecord>(stream, pool, round_in.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const RoundIn>{round_in.data(), round_in.size()},
        cuda::std::span<RoundIn>{d_rnd_in.data(), round_in.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(round_in.size()),
        k_dump_round,
        d_rnd_in.data(),
        d_rnd_out.data(),
        static_cast<int>(round_in.size())
    );
    std::vector<RoundRecord> h_rnd_out(round_in.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const RoundRecord>{d_rnd_out.data(), h_rnd_out.size()},
        cuda::std::span<RoundRecord>{h_rnd_out.data(), h_rnd_out.size()}
    );

    auto d_i32_in = cuda::make_buffer<uint32_t>(stream, pool, i32_in.size(), cuda::no_init);
    auto d_i32_s = cuda::make_buffer<CvtFromI32Record>(stream, pool, i32_in.size(), cuda::no_init);
    auto d_i32_u = cuda::make_buffer<CvtFromI32Record>(stream, pool, i32_in.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{i32_in.data(), i32_in.size()},
        cuda::std::span<uint32_t>{d_i32_in.data(), i32_in.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(i32_in.size()),
        k_dump_cvt_from_i32,
        d_i32_in.data(),
        d_i32_s.data(),
        d_i32_u.data(),
        static_cast<int>(i32_in.size())
    );
    std::vector<CvtFromI32Record> h_i32_s(i32_in.size()), h_i32_u(i32_in.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CvtFromI32Record>{d_i32_s.data(), h_i32_s.size()},
        cuda::std::span<CvtFromI32Record>{h_i32_s.data(), h_i32_s.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CvtFromI32Record>{d_i32_u.data(), h_i32_u.size()},
        cuda::std::span<CvtFromI32Record>{h_i32_u.data(), h_i32_u.size()}
    );

    auto d_i64_in = cuda::make_buffer<uint64_t>(stream, pool, i64_in.size(), cuda::no_init);
    auto d_i64_s = cuda::make_buffer<CvtFromI64Record>(stream, pool, i64_in.size(), cuda::no_init);
    auto d_i64_u = cuda::make_buffer<CvtFromI64Record>(stream, pool, i64_in.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint64_t>{i64_in.data(), i64_in.size()},
        cuda::std::span<uint64_t>{d_i64_in.data(), i64_in.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(i64_in.size()),
        k_dump_cvt_from_i64,
        d_i64_in.data(),
        d_i64_s.data(),
        d_i64_u.data(),
        static_cast<int>(i64_in.size())
    );
    std::vector<CvtFromI64Record> h_i64_s(i64_in.size()), h_i64_u(i64_in.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CvtFromI64Record>{d_i64_s.data(), h_i64_s.size()},
        cuda::std::span<CvtFromI64Record>{h_i64_s.data(), h_i64_s.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CvtFromI64Record>{d_i64_u.data(), h_i64_u.size()},
        cuda::std::span<CvtFromI64Record>{h_i64_u.data(), h_i64_u.size()}
    );

    auto d_f32_in = cuda::make_buffer<uint32_t>(stream, pool, f32_in.size(), cuda::no_init);
    auto d_f32_out =
        cuda::make_buffer<CvtFromF32Record>(stream, pool, f32_in.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{f32_in.data(), f32_in.size()},
        cuda::std::span<uint32_t>{d_f32_in.data(), f32_in.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(f32_in.size()),
        k_dump_cvt_from_f32,
        d_f32_in.data(),
        d_f32_out.data(),
        static_cast<int>(f32_in.size())
    );
    std::vector<CvtFromF32Record> h_f32_out(f32_in.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CvtFromF32Record>{d_f32_out.data(), h_f32_out.size()},
        cuda::std::span<CvtFromF32Record>{h_f32_out.data(), h_f32_out.size()}
    );

    auto d_raw_in = cuda::make_buffer<RawUfp64>(stream, pool, raw_vals.size(), cuda::no_init);
    auto d_cvt_to_out =
        cuda::make_buffer<CvtToRecord>(stream, pool, raw_vals.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const RawUfp64>{raw_vals.data(), raw_vals.size()},
        cuda::std::span<RawUfp64>{d_raw_in.data(), raw_vals.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<256>(raw_vals.size()),
        k_dump_cvt_to,
        d_raw_in.data(),
        d_cvt_to_out.data(),
        static_cast<int>(raw_vals.size())
    );
    std::vector<CvtToRecord> h_cvt_to(raw_vals.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CvtToRecord>{d_cvt_to_out.data(), h_cvt_to.size()},
        cuda::std::span<CvtToRecord>{h_cvt_to.data(), h_cvt_to.size()}
    );
    stream.sync();

    for (std::size_t i = 0; i < cmp_in.size(); ++i) {
        const auto& c = cmp_in[i];
        const auto& r = h_cmp_out[i];
        std::printf(
            "CMP_RAW %016" PRIx64 " %08" PRIx32 " %016" PRIx64 " %08" PRIx32 " %u %016" PRIx64
            " %08" PRIx32 " %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            c.a.m,
            c.a.exp,
            c.b.m,
            c.b.exp,
            r.flags,
            r.fmin_m,
            r.fmin_exp,
            r.fmin_dbl,
            r.fmax_m,
            r.fmax_exp,
            r.fmax_dbl
        );
    }
    for (std::size_t i = 0; i < round_in.size(); ++i) {
        const auto& q = round_in[i];
        const auto& r = h_rnd_out[i];
        std::printf(
            "ROUND_RAW %016" PRIx64 " %08" PRIx32 " %" PRId32 " %016" PRIx64 " %08" PRIx32
            " %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 " %016" PRIx64 " %08" PRIx32
            " %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            q.a.m,
            q.a.exp,
            q.n,
            r.tr_m,
            r.tr_exp,
            r.tr_dbl,
            r.fl_m,
            r.fl_exp,
            r.fl_dbl,
            r.ce_m,
            r.ce_exp,
            r.ce_dbl,
            r.ld_m,
            r.ld_exp,
            r.ld_dbl
        );
    }
    for (const auto& r : h_i32_s) {
        std::printf(
            "CVT_FROM_I32 %08" PRIx32 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            r.k,
            r.m,
            r.exp,
            r.dbl
        );
    }
    for (const auto& r : h_i32_u) {
        std::printf(
            "CVT_FROM_U32 %08" PRIx32 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            r.k,
            r.m,
            r.exp,
            r.dbl
        );
    }
    for (const auto& r : h_i64_s) {
        std::printf(
            "CVT_FROM_I64 %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            r.k,
            r.m,
            r.exp,
            r.dbl
        );
    }
    for (const auto& r : h_i64_u) {
        std::printf(
            "CVT_FROM_U64 %016" PRIx64 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            r.k,
            r.m,
            r.exp,
            r.dbl
        );
    }
    for (const auto& r : h_f32_out) {
        std::printf(
            "CVT_FROM_F32 %08" PRIx32 " %016" PRIx64 " %08" PRIx32 " %016" PRIx64 "\n",
            r.f,
            r.m,
            r.exp,
            r.dbl
        );
    }
    for (std::size_t i = 0; i < raw_vals.size(); ++i) {
        const auto& a = raw_vals[i];
        const auto& r = h_cvt_to[i];
        std::printf(
            "CVT_TO_RAW %016" PRIx64 " %08" PRIx32 " %08" PRIx32 " %08" PRIx32 " %016" PRIx64
            " %016" PRIx64 " %08" PRIx32 "\n",
            a.m,
            a.exp,
            r.i32,
            r.u32,
            r.i64,
            r.u64,
            r.f32
        );
    }
    return true;
}

}  // namespace

int main() {
    return run_on_device(cuda::devices[0]) ? 0 : 1;
}
