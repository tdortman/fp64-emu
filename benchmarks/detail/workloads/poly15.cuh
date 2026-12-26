#pragma once

namespace fp64_emu::workloads {

// ============================================================================
// Workload 1: Degree-15 Polynomial Evaluation (exp(x) on [-0.5, 0.5])
// ============================================================================

__constant__ double c_poly_d[16];
__constant__ int64_t c_poly_q58[16];
__constant__ int64_t c_poly_seed_hi[5];
__constant__ int64_t c_poly_seed_mid[5];
__constant__ int32_t c_poly_b1[16];
__constant__ int32_t c_poly_b0[16];
__constant__ tc::b_frag c_poly_tc_b[4][32];

static constexpr int kPolyRepeats = 32;
static constexpr double kPolyStep = 1.0 / 1048576.0;  // 2^-20

__device__ __forceinline__ double native_eval_poly15_ps(double x) {
    double x2 = x * x;
    double x4 = x2 * x2;
    double p0 = ::fma(::fma(::fma(c_poly_d[3], x, c_poly_d[2]), x, c_poly_d[1]), x, c_poly_d[0]);
    double p1 = ::fma(::fma(::fma(c_poly_d[7], x, c_poly_d[6]), x, c_poly_d[5]), x, c_poly_d[4]);
    double p2 = ::fma(::fma(::fma(c_poly_d[11], x, c_poly_d[10]), x, c_poly_d[9]), x, c_poly_d[8]);
    double p3 =
        ::fma(::fma(::fma(c_poly_d[15], x, c_poly_d[14]), x, c_poly_d[13]), x, c_poly_d[12]);
    return ::fma(::fma(::fma(p3, x4, p2), x4, p1), x4, p0);
}

__global__ void k_poly_native(const double* in, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double x = in[i];
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        double p = c_poly_d[15];
        _Pragma("unroll")
        for (int k = 14; k >= 0; --k) {
            p = ::fma(p, x, c_poly_d[k]);
        }
        acc_sum += p;
        x = ::fma(p, kPolyStep, x);
    }
    out[i] = acc_sum;
}

__global__ void k_poly_native_ps(const double* in, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    double x = in[i];
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        double p = native_eval_poly15_ps(x);
        acc_sum += p;
        x = ::fma(p, kPolyStep, x);
    }
    out[i] = acc_sum;
}

__device__ __noinline__ void
poly15_ufp64_fallback_pair(const double* in, double* out, int i0, int n) {
    auto eval_one = [](double x_in) -> double {
        ufp64 x = ufp64(x_in);
        ufp64 step = ufp64(kPolyStep);
        ufp64 acc_sum = ufp64(0.0);
        for (int r = 0; r < kPolyRepeats; ++r) {
            ufp64 p = ufp64(c_poly_d[15]);
            _Pragma("unroll 4")
            for (int k = 14; k >= 0; --k) {
                p = fma(p, x, ufp64(c_poly_d[k]));
            }
            acc_sum = add(acc_sum, p);
            x = fma(p, step, x);
        }
        return static_cast<double>(acc_sum);
    };
    if (i0 < n) out[i0] = eval_one(in[i0]);
    if (i0 + 1 < n) out[i0 + 1] = eval_one(in[i0 + 1]);
}

__global__ void k_poly_ufp64_horner(const double* in, double* out, int n) {
    __shared__ ufp64 s_coeffs[16];
    if (threadIdx.x < 16) s_coeffs[threadIdx.x] = ufp64(c_poly_d[threadIdx.x]);
    __syncthreads();
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 x = ufp64(in[i]);
    ufp64 step = ufp64(kPolyStep);
    ufp64 acc_sum = ufp64(0.0);
    for (int r = 0; r < kPolyRepeats; ++r) {
        auto x0 = static_cast<int32_t>(x.m);
        auto x1 = static_cast<int32_t>((x.m + 0x80000000LL) >> 32);
        float x_exp4 = __fadd_rn(x.exp, 4.0f);
        ufp64 p = s_coeffs[15];
        _Pragma("unroll 4")
        for (int k = 14; k >= 0; --k) {
            auto p0 = static_cast<int32_t>(p.m);
            auto p1 = static_cast<int32_t>((p.m + 0x80000000LL) >> 32);
            p = fma_presplit(x0, x1, x_exp4, p0, p1, p.exp, s_coeffs[k]);
        }
        acc_sum = add(acc_sum, p);
        x = fma(p, step, x);
    }
    out[i] = static_cast<double>(acc_sum);
}

// Bit-exact warp-specialized dual-pipe Horner polynomial: 4 native FP64 warps + 4 uFP64 warps
// per 256-thread CTA, zero atomics and zero cross-stream overhead.
__global__ void k_poly_ufp64_dual(const double* in, double* out, int n) {
    __shared__ ufp64 s_coeffs[16];
    if (threadIdx.x < 16) s_coeffs[threadIdx.x] = ufp64(c_poly_d[threadIdx.x]);
    __syncthreads();
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    if (threadIdx.x < 128) {
        double x = in[i];
        double acc_sum = 0.0;
        for (int r = 0; r < kPolyRepeats; ++r) {
            double p = c_poly_d[15];
            _Pragma("unroll")
            for (int k = 14; k >= 0; --k) {
                p = ::fma(p, x, c_poly_d[k]);
            }
            acc_sum += p;
            x = ::fma(p, kPolyStep, x);
        }
        out[i] = acc_sum;
    } else {
        ufp64 x = ufp64(in[i]);
        ufp64 step = ufp64(kPolyStep);
        ufp64 acc_sum = ufp64(0.0);
        for (int r = 0; r < kPolyRepeats; ++r) {
            int32_t x0 = static_cast<int32_t>(x.m);
            int32_t x1 = static_cast<int32_t>((x.m + 0x80000000LL) >> 32);
            float x_exp4 = __fadd_rn(x.exp, 4.0f);
            ufp64 p = s_coeffs[15];
            _Pragma("unroll 4")
            for (int k = 14; k >= 0; --k) {
                int32_t p0 = static_cast<int32_t>(p.m);
                int32_t p1 = static_cast<int32_t>((p.m + 0x80000000LL) >> 32);
                p = fma_presplit(x0, x1, x_exp4, p0, p1, p.exp, s_coeffs[k]);
            }
            acc_sum = add(acc_sum, p);
            x = fma(p, step, x);
        }
        out[i] = static_cast<double>(acc_sum);
    }
}

__global__ void k_poly_tf72(const double* in, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    tf72 coeffs[16];
    _Pragma("unroll")
    for (int k = 0; k < 16; ++k) coeffs[k] = tf72(c_poly_d[k]);
    tf72 x = tf72(in[i]);
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        tf72 p = coeffs[15];
        _Pragma("unroll")
        for (int k = 14; k >= 0; --k) {
            p = fma(p, x, coeffs[k]);
        }
        double pd = static_cast<double>(p);
        acc_sum += pd;
        x = add(x, tf72(pd * kPolyStep));
    }
    out[i] = acc_sum;
}

__global__ void k_poly_df64_opt(const double* in, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    df64 coeffs[16];
    _Pragma("unroll")
    for (int k = 0; k < 16; ++k) coeffs[k] = df64(c_poly_d[k]);
    df64 x = df64(in[i]);
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        df64 p = coeffs[15];
        _Pragma("unroll")
        for (int k = 14; k >= 0; --k) {
            p = fma(p, x, coeffs[k]);
        }
        double pd = static_cast<double>(p);
        acc_sum += pd;
        x = add_sloppy(x, df64(pd * kPolyStep));
    }
    out[i] = acc_sum;
}

// Q5.58 multiply from pre-split limbs at shared exponent e = 1 (unit 2^-57).
__device__ __forceinline__ int64_t
bfp58_s1_mul_limbs(int32_t a1, int32_t a0, int32_t b1, int32_t b0) {
    int64_t mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(b1));
    return (hi << 7) + (mid >> 25);
}

// Q5.58 squaring from pre-split limbs at shared exponent e = 1 via 2 IMAD.WIDE.S32.
__device__ __forceinline__ int64_t bfp58_s1_sqr_limbs(int32_t a1, int32_t a0) {
    int64_t mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(a0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(a1));
    return (hi << 7) + (mid >> 24);
}

// Q1.54 exact squaring at shared exponent e = 0 (unit 2^-54).
__device__ __forceinline__ int64_t bfp54_s0_sqr(int64_t a) {
    auto [a1, a0] = bfp64::split(a);
    int64_t lo, mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(lo) : "r"(a0), "r"(a0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(a0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(a1));
    return (hi << 10) + ((mid + (lo >> 33) + (1LL << 20)) >> 21);
}

// Q1.54 exact multiply at shared exponent e = 0 (unit 2^-54).
__device__ __forceinline__ int64_t bfp54_s0_mul(int64_t a, int64_t b) {
    auto [a1, a0] = bfp64::split(a);
    auto [b1, b0] = bfp64::split(b);
    int64_t lo, mid, hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(lo) : "r"(a0), "r"(b0));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(b1));
    return (hi << 10) + ((mid + (lo >> 32) + (1LL << 21)) >> 22);
}

// Degree-3 Paterson-Stockmeyer polynomial evaluator with pre-seeded fused accumulators.
// Uses only {x, x^2, x^3} (5 IMAD.WIDE) and 5 fused blocks (45 IMAD.WIDE) = 50 IMAD.WIDE total
// (down from 52 for degree-4), with c_0/c_3/c_6/c_9/c_12 pre-seeded into acc.hi/acc.mid.
__device__ __forceinline__ int64_t bfp58_eval_poly15_ps(int64_t x) {
    auto [x_1, x_0] = bfp64::split(x);
    int64_t x2 = bfp58_s1_sqr_limbs(x_1, x_0);
    auto [x2_1, x2_0] = bfp64::split(x2);
    int64_t x3 = bfp58_s1_mul_limbs(x2_1, x2_0, x_1, x_0);
    auto [x3_1, x3_0] = bfp64::split(x3);

    // Top block: c_12 + c_13*x + c_14*x^2 + c_15*x^3
    bfp64::split_acc top;
    top.hi = c_poly_seed_hi[4];
    top.mid = c_poly_seed_mid[4];
    top.mac_limbs(x_1, x_0, c_poly_b1[13], c_poly_b0[13]);
    top.mac_limbs(x2_1, x2_0, c_poly_b1[14], c_poly_b0[14]);
    top.mac_limbs(x3_1, x3_0, c_poly_b1[15], c_poly_b0[15]);
    int64_t p = (top.hi << 7) + (top.mid >> 25);

    auto eval_step = [&](int blk, int64_t prev) -> int64_t {
        int base_k = blk * 3;
        bfp64::split_acc acc;
        acc.hi = c_poly_seed_hi[blk];
        acc.mid = c_poly_seed_mid[blk];
        acc.mac_presplit(prev, x3_1, x3_0);
        acc.mac_limbs(x_1, x_0, c_poly_b1[base_k + 1], c_poly_b0[base_k + 1]);
        acc.mac_limbs(x2_1, x2_0, c_poly_b1[base_k + 2], c_poly_b0[base_k + 2]);
        return (acc.hi << 7) + (acc.mid >> 25);
    };

    p = eval_step(3, p);
    p = eval_step(2, p);
    p = eval_step(1, p);
    p = eval_step(0, p);
    return p;
}

__device__ __forceinline__ int64_t bfp58_eval_poly15_horner(int64_t x) {
    auto [x_1, x_0] = bfp64::split(x);
    int64_t p = c_poly_q58[15];
    _Pragma("unroll")
    for (int k = 14; k >= 0; --k) {
        auto [p_1, p_0] = bfp64::split(p);
        p = bfp58_s1_mul_limbs(p_1, p_0, x_1, x_0) + c_poly_q58[k];
    }
    return p;
}

__global__ void k_poly_bfp64_horner(const double* in, double* out, int n) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    int i0 = tid * 2;
    int i1 = min(i0 + 1, n - 1);
    double dxa = (i0 < n) ? in[i0] : 0.0;
    double dxb = (i0 + 1 < n) ? in[i1] : 0.0;

    auto [ea_shared, ok_a] = bfp64::warp_check(dxa, 64);
    auto [eb_shared, ok_b] = bfp64::warp_check(dxb, 64);
    bool fast_ok = ok_a && ok_b && ea_shared <= -2 && eb_shared <= -2;

    if (fast_ok) {
        int64_t xa = bfp64::from_double<58>(dxa, 1);
        int64_t xb = bfp64::from_double<58>(dxb, 1);
        int64_t acc_a = 0LL, acc_b = 0LL;

        for (int r = 0; r < kPolyRepeats; ++r) {
            int64_t pa = bfp58_eval_poly15_horner(xa);
            int64_t pb = bfp58_eval_poly15_horner(xb);
            acc_a += pa;
            acc_b += pb;
            xa += (pa >> 20);
            xb += (pb >> 20);
        }
        if (i0 < n) out[i0] = bfp64::to_double<58>(acc_a, 1);
        if (i0 + 1 < n) out[i1] = bfp64::to_double<58>(acc_b, 1);
    } else {
        poly15_ufp64_fallback_pair(in, out, i0, n);
    }
}

__global__ void k_poly_bfp64_ps(const double* in, double* out, int n) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    int i0 = tid * 2;
    int i1 = min(i0 + 1, n - 1);
    double dxa = (i0 < n) ? in[i0] : 0.0;
    double dxb = (i0 + 1 < n) ? in[i1] : 0.0;

    auto [ea_shared, ok_a] = bfp64::warp_check(dxa, 64);
    auto [eb_shared, ok_b] = bfp64::warp_check(dxb, 64);
    bool fast_ok = ok_a && ok_b && ea_shared <= -2 && eb_shared <= -2;

    if (fast_ok) {
        int64_t xa = bfp64::from_double<58>(dxa, 1);
        int64_t xb = bfp64::from_double<58>(dxb, 1);
        int64_t acc_a = 0LL, acc_b = 0LL;

        for (int r = 0; r < kPolyRepeats; ++r) {
            int64_t pa = bfp58_eval_poly15_ps(xa);
            int64_t pb = bfp58_eval_poly15_ps(xb);
            acc_a += pa;
            acc_b += pb;
            xa += (pa >> 20);
            xb += (pb >> 20);
        }
        if (i0 < n) out[i0] = bfp64::to_double<58>(acc_a, 1);
        if (i0 + 1 < n) out[i1] = bfp64::to_double<58>(acc_b, 1);
    } else {
        poly15_ufp64_fallback_pair(in, out, i0, n);
    }
}

// Coprime-SMSP dual-pipe polynomial (416 threads = 13 warps, 3 blocks/SM = 39 warps/SM,
// 832 items/block): 11 BFP64 warps (704 items = 84.6%) + 2 Native FP64 warps (128 items = 15.4%,
// 2 interleaved items/thread for ILP=2 with 15-FMA Horner). 13 is coprime to 4 SMSPs so CTAs
// distribute evenly across all sub-partitions (<= 40 regs, zero spills).
static constexpr int kPolyDualBlockItems = 832;

__global__
__launch_bounds__(416, 3) void k_poly_bfp64_dualpipe(const double* in, double* out, int n) {
    int warp_id = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    int block_base = blockIdx.x * kPolyDualBlockItems;

    if (warp_id < 11) {
        int i0 = block_base + warp_id * 64 + lane * 2;
        int i1 = min(i0 + 1, n - 1);
        double dxa = (i0 < n) ? in[i0] : 0.0;
        double dxb = (i0 + 1 < n) ? in[i1] : 0.0;

        auto [ea_shared, ok_a] = bfp64::warp_check(dxa, 64);
        auto [eb_shared, ok_b] = bfp64::warp_check(dxb, 64);
        bool fast_ok = ok_a && ok_b && ea_shared <= -2 && eb_shared <= -2;

        if (fast_ok) {
            int64_t xa = bfp64::from_double<58>(dxa, 1);
            int64_t xb = bfp64::from_double<58>(dxb, 1);
            int64_t sa = 0LL, sb = 0LL;
            for (int r = 0; r < kPolyRepeats; ++r) {
                int64_t pa = bfp58_eval_poly15_ps(xa);
                int64_t pb = bfp58_eval_poly15_ps(xb);
                sa += pa;
                sb += pb;
                xa += (pa >> 20);
                xb += (pb >> 20);
            }
            if (i0 < n) out[i0] = bfp64::to_double<58>(sa, 1);
            if (i0 + 1 < n) out[i1] = bfp64::to_double<58>(sb, 1);
        } else {
            poly15_ufp64_fallback_pair(in, out, i0, n);
        }
    } else {
        int i0 = block_base + 704 + (warp_id - 11) * 64 + lane * 2;
        if (i0 >= n) return;
        int i1 = min(i0 + 1, n - 1);
        double xa = in[i0];
        double xb = in[i1];
        double sa = 0.0, sb = 0.0;
        for (int r = 0; r < kPolyRepeats; ++r) {
            double pa = c_poly_d[15];
            double pb = c_poly_d[15];
            _Pragma("unroll")
            for (int k = 14; k >= 0; --k) {
                double ck = c_poly_d[k];
                pa = ::fma(pa, xa, ck);
                pb = ::fma(pb, xb, ck);
            }
            sa += pa;
            sb += pb;
            xa = ::fma(pa, kPolyStep, xa);
            xb = ::fma(pb, kPolyStep, xb);
        }
        out[i0] = sa;
        if (i0 + 1 < n) out[i1] = sb;
    }
}

// 32-lane TC-FP64 Paterson-Stockmeyer (two 16-row MMA tiles per warp):
// - Computes powers x^2, x^3, x^4 in Q5.58 (e=1) via 7 IMAD.WIDE (2+3+2) instead of 10.
// - Stores only {x, x^2, x^3} in bank-conflict-free stride-7 smem (kOneBal is constant).
// - Uses tc::finalize_quad4 (12 shuffles vs 32) + 4-shuffle 4x4 in-register transpose
//   (zero post-MMA smem traffic) and 3-IMAD Q5.58 Horner combines (9 IMAD.WIDE vs 12).
__global__ void
k_poly_tc_fp64_32lane(const double* __restrict__ in, double* __restrict__ out, int n) {
    int warp_id = (blockIdx.x * blockDim.x + threadIdx.x) >> 5;
    int lane = threadIdx.x & 31;
    int warp_in_block = threadIdx.x >> 5;
    int base_item = warp_id * 32;
    if (base_item >= n) return;

    // Stride-7 uint32_t per item (gcd(7, 32) = 1 -> zero smem bank conflicts); 7 KB/block.
    __shared__ uint32_t smem_u32[8][32][7];

    int g = lane >> 2;
    int tid = lane & 3;
    int word_hi = tid & 1;
    int item_local = tid * 8 + g;
    int item_global = base_item + item_local;

    tc::b_frag b0 = c_poly_tc_b[0][lane];
    tc::b_frag b1 = c_poly_tc_b[1][lane];
    tc::b_frag b2 = c_poly_tc_b[2][lane];
    tc::b_frag b3 = c_poly_tc_b[3][lane];

    int64_t x = bfp64::from_double<58>(in[min(item_global, n - 1)], 1);
    int64_t acc_sum = 0LL;

    constexpr uint64_t kOneBal = tc::to_bal7(1LL << tc::kFracBits);
    const uint32_t kOneWord =
        word_hi ? static_cast<uint32_t>(kOneBal >> 32) : static_cast<uint32_t>(kOneBal);
    const bool t_hi = (tid >= 2);

    for (int r = 0; r < kPolyRepeats; ++r) {
        auto [x_1, x_0] = bfp64::split(x);
        int64_t x2 = bfp58_s1_sqr_limbs(x_1, x_0);
        auto [x2_1, x2_0] = bfp64::split(x2);
        int64_t x3 = bfp58_s1_mul_limbs(x2_1, x2_0, x_1, x_0);
        int64_t x4 = bfp58_s1_sqr_limbs(x2_1, x2_0);
        auto [x4_1, x4_0] = bfp64::split(x4);

        // Convert Q5.58 (unit 2^-57 at e=1) -> Q1.54 (unit 2^-54 at e=0) via >> 3.
        uint64_t bx1 = tc::to_bal7((x + 4LL) >> 3);
        uint64_t bx2 = tc::to_bal7((x2 + 4LL) >> 3);
        uint64_t bx3 = tc::to_bal7((x3 + 4LL) >> 3);

        uint32_t* row_ptr = &smem_u32[warp_in_block][item_local][0];
        row_ptr[0] = static_cast<uint32_t>(bx1);
        row_ptr[1] = static_cast<uint32_t>(bx1 >> 32);
        row_ptr[2] = static_cast<uint32_t>(bx2);
        row_ptr[3] = static_cast<uint32_t>(bx2 >> 32);
        row_ptr[4] = static_cast<uint32_t>(bx3);
        row_ptr[5] = static_cast<uint32_t>(bx3 >> 32);
        __syncwarp();

        auto eval_tile = [&](int row_off, int64_t& o_lo, int64_t& o_hi) {
            const uint32_t* r0 = &smem_u32[warp_in_block][row_off + g][0];
            const uint32_t* r1 = &smem_u32[warp_in_block][row_off + g + 8][0];
            uint32_t a0 = t_hi ? r0[word_hi] : kOneWord;
            uint32_t a1 = t_hi ? r1[word_hi] : kOneWord;
            uint32_t a2 = r0[(t_hi ? 4 : 2) + word_hi];
            uint32_t a3 = r1[(t_hi ? 4 : 2) + word_hi];

            tc::acc p0, p1, p2, p3;
            p0.clear();
            p1.clear();
            p2.clear();
            p3.clear();
            p0.mma(a0, a1, a2, a3, b0);
            p1.mma(a0, a1, a2, a3, b1);
            p2.mma(a0, a1, a2, a3, b2);
            p3.mma(a0, a1, a2, a3, b3);
            auto [q_lo, q_hi] = tc::finalize_quad4(p0, p1, p2, p3, lane);
            o_lo = q_lo;
            o_hi = q_hi;
        };

        int64_t r0, r1, r2, r3;
        eval_tile(0, r0, r1);
        eval_tile(16, r2, r3);

        // 4x4 in-register transpose across 4-lane quad (4 64-bit shuffles):
        // Lane tid holds column tid of rows (r0, r1, r2, r3) -> receives row tid as (v0..v3).
        bool odd = (tid & 1) != 0;
        bool hi_half = (tid & 2) != 0;
        int64_t d_a =
            __shfl_xor_sync(0xFFFFFFFFu, odd ? (hi_half ? r2 : r0) : (hi_half ? r3 : r1), 1);
        int64_t d_b =
            __shfl_xor_sync(0xFFFFFFFFu, odd ? (hi_half ? r0 : r2) : (hi_half ? r1 : r3), 1);

        int64_t own0 = odd ? d_a : (hi_half ? r2 : r0);
        int64_t own1 = odd ? (hi_half ? r3 : r1) : d_a;
        int64_t oth0 = odd ? d_b : (hi_half ? r0 : r2);
        int64_t oth1 = odd ? (hi_half ? r1 : r3) : d_b;

        int64_t rem0 = __shfl_xor_sync(0xFFFFFFFFu, oth0, 2);
        int64_t rem1 = __shfl_xor_sync(0xFFFFFFFFu, oth1, 2);

        // Shift Q1.54 (unit 2^-54) -> Q5.58 at e=1 (unit 2^-57) via << 3.
        int64_t v0 = (hi_half ? rem0 : own0) << 3;
        int64_t v1 = (hi_half ? rem1 : own1) << 3;
        int64_t v2 = (hi_half ? own0 : rem0) << 3;
        int64_t v3 = (hi_half ? own1 : rem1) << 3;

        auto s = bfp64::split(v3);
        int64_t res = bfp58_s1_mul_limbs(s.hi, s.lo, x4_1, x4_0) + v2;
        s = bfp64::split(res);
        res = bfp58_s1_mul_limbs(s.hi, s.lo, x4_1, x4_0) + v1;
        s = bfp64::split(res);
        res = bfp58_s1_mul_limbs(s.hi, s.lo, x4_1, x4_0) + v0;

        acc_sum += res;
        x += (res >> 20);
    }

    if (item_global < n) {
        out[item_global] = bfp64::to_double<58>(acc_sum, 1);
    }
}

// ============================================================================
// NVIDIA CCCL fpemu / fpmp2 Workload Baselines
// ============================================================================

template <typename T, bool UseMad>
__global__ void k_poly_cccl_fpemu(const double* __restrict__ in, double* __restrict__ out, int n) {
    static_assert(sizeof(T) == sizeof(uint4));
    __shared__ uint4 s_coeffs[16];
    if (threadIdx.x < 16) {
        s_coeffs[threadIdx.x] = cuda::std::bit_cast<uint4>(T(c_poly_d[threadIdx.x]));
    }
    __syncthreads();

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;

    T x(in[i]);
    T acc_sum(0.0);
    T step(kPolyStep);
    for (int r = 0; r < kPolyRepeats; ++r) {
        T p = cuda::std::bit_cast<T>(s_coeffs[15]);
        _Pragma("unroll 4")
        for (int k = 14; k >= 0; --k) {
            T ck = cuda::std::bit_cast<T>(s_coeffs[k]);
            if constexpr (UseMad) {
                p = mad(p, x, ck);
            } else {
                p = fma(p, x, ck);
            }
        }
        acc_sum = acc_sum + p;
        if constexpr (UseMad) {
            x = mad(p, step, x);
        } else {
            x = fma(p, step, x);
        }
    }
    out[i] = static_cast<double>(acc_sum);
}

__global__ void
k_poly_cccl_fp32mp2(const double* __restrict__ in, double* __restrict__ out, int n) {
    using Mp2 = cuda::fp32mp2_mid;
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    Mp2 coeffs[16];
    _Pragma("unroll")
    for (int k = 0; k < 16; ++k) coeffs[k] = Mp2(c_poly_d[k]);
    Mp2 x(in[i]);
    Mp2 step(kPolyStep);
    double acc_sum = 0.0;
    for (int r = 0; r < kPolyRepeats; ++r) {
        Mp2 p = coeffs[15];
        _Pragma("unroll")
        for (int k = 14; k >= 0; --k) {
            p = fma(p, x, coeffs[k]);
        }
        auto pd = static_cast<double>(p);
        acc_sum += pd;
        x = x + Mp2(pd * kPolyStep);
    }
    out[i] = acc_sum;
}

}  // namespace fp64_emu::workloads
