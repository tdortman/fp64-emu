#pragma once

namespace fp64_emu::workloads {

// ============================================================================
// Workload 4: 64-Tap 1D Convolution / FIR Filter
// ============================================================================

__constant__ double c_fir_d[64];
__constant__ int32_t c_fir_b1[64];
__constant__ int32_t c_fir_b0[64];
__constant__ tc::b_frag c_fir_tc_b[16][32];
__device__ uint2 g_fir_oz2_b[ozaki2::kNumModuli][3][32];

__global__ void k_fir64_native(const double* __restrict__ in, double* __restrict__ out, int n) {
    constexpr int BLOCK = 256;
    __shared__ double smem[BLOCK + 64];
    int base = blockIdx.x * BLOCK;
    int tid = threadIdx.x;
    smem[tid] = in[min(base + tid, n + 63)];
    if (tid < 64) smem[BLOCK + tid] = in[min(base + BLOCK + tid, n + 63)];
    __syncthreads();
    if (base + tid >= n) return;
    double acc = 0.0;
    _Pragma("unroll 8")
    for (int k = 0; k < 64; ++k) {
        acc = ::fma(smem[tid + k], c_fir_d[k], acc);
    }
    out[base + tid] = acc;
}

__global__ void k_fir64_tf72(const double* __restrict__ in, double* __restrict__ out, int n) {
    constexpr int BLOCK = 256;
    __shared__ double smem[BLOCK + 64];
    int base = blockIdx.x * BLOCK;
    int tid = threadIdx.x;
    smem[tid] = in[min(base + tid, n + 63)];
    if (tid < 64) smem[BLOCK + tid] = in[min(base + BLOCK + tid, n + 63)];
    __syncthreads();
    if (base + tid >= n) return;
    tf72 acc = {0.0f, 0.0f, 0.0f};
    for (int k = 0; k < 64; ++k) {
        acc = fma(tf72(smem[tid + k]), tf72(c_fir_d[k]), acc);
    }
    out[base + tid] = static_cast<double>(acc);
}

__device__ __noinline__ void
fir64_ufp64_fallback(const double* smem_d, double* out, int base, int tid, int n) {
    for (int j = 0; j < 4; ++j) {
        int out_idx = base + tid * 4 + j;
        if (out_idx >= n) return;
        ufp64 acc = ufp64(0.0);
        for (int k = 0; k < 64; ++k) {
            acc = fma(ufp64(smem_d[tid * 4 + j + k]), ufp64(c_fir_d[k]), acc);
        }
        out[out_idx] = static_cast<double>(acc);
    }
}

__global__ void k_fir64_ufp64(const double* __restrict__ in, double* __restrict__ out, int n) {
    constexpr int BLOCK = 256;
    __shared__ int2 smem_m[BLOCK + 64];
    __shared__ float smem_e4[BLOCK + 64];
    __shared__ int2 s_tm[64];
    __shared__ float s_te[64];
    int base = blockIdx.x * BLOCK;
    int tid = threadIdx.x;

    auto store_sample = [&](int idx) {
        ufp64 u(in[min(base + idx, n + 63)]);
        smem_m[idx] =
            make_int2(static_cast<int32_t>(u.m), static_cast<int32_t>((u.m + 0x80000000LL) >> 32));
        smem_e4[idx] = __fadd_rn(u.exp, 4.0f);
    };
    store_sample(tid);
    if (tid < 64) {
        store_sample(BLOCK + tid);
        ufp64 t(c_fir_d[tid]);
        s_tm[tid] =
            make_int2(static_cast<int32_t>(t.m), static_cast<int32_t>((t.m + 0x80000000LL) >> 32));
        s_te[tid] = t.exp;
    }
    __syncthreads();
    if (base + tid >= n) return;
    ufp64 acc = ufp64(0.0);
    _Pragma("unroll 4")
    for (int k = 0; k < 64; ++k) {
        int2 vm = smem_m[tid + k];
        float ve4 = smem_e4[tid + k];
        int2 tm = s_tm[k];
        float te = s_te[k];
        acc = fma_presplit(vm.x, vm.y, ve4, tm.x, tm.y, te, acc);
    }
    out[base + tid] = static_cast<double>(acc);
}

// Bit-exact warp-specialized dual-pipe 64-tap FIR: 4 native FP64 warps + 4 pre-split uFP64 warps
// per 256-thread CTA, unpacking each emulated input sample once into SMEM.
__global__ void k_fir64_ufp64_dual(const double* __restrict__ in, double* __restrict__ out, int n) {
    constexpr int BLOCK = 256;
    constexpr int kNatElems = 128;
    constexpr int kEmuElems = BLOCK - kNatElems;
    __shared__ double smem_d[kNatElems + 64];
    __shared__ int2 smem_m[kEmuElems + 64];
    __shared__ float smem_e4[kEmuElems + 64];
    __shared__ int2 s_tm[64];
    __shared__ float s_te[64];

    int base = blockIdx.x * BLOCK;
    int tid = threadIdx.x;

    auto load_sample = [&](int idx) {
        double val = in[min(base + idx, n + 63)];
        if (idx < kNatElems + 64) {
            smem_d[idx] = val;
        }
        if (idx >= kNatElems) {
            ufp64 u(val);
            int eidx = idx - kNatElems;
            smem_m[eidx] = make_int2(
                static_cast<int32_t>(u.m), static_cast<int32_t>((u.m + 0x80000000LL) >> 32)
            );
            smem_e4[eidx] = __fadd_rn(u.exp, 4.0f);
        }
    };
    load_sample(tid);
    if (tid < 64) {
        load_sample(BLOCK + tid);
        ufp64 t(c_fir_d[tid]);
        s_tm[tid] =
            make_int2(static_cast<int32_t>(t.m), static_cast<int32_t>((t.m + 0x80000000LL) >> 32));
        s_te[tid] = t.exp;
    }
    __syncthreads();
    if (base + tid >= n) return;
    if (tid < kNatElems) {
        double acc = 0.0;
        _Pragma("unroll 8")
        for (int k = 0; k < 64; ++k) {
            acc = ::fma(smem_d[tid + k], c_fir_d[k], acc);
        }
        out[base + tid] = acc;
    } else {
        int etid = tid - kNatElems;
        ufp64 acc = ufp64(0.0);
        _Pragma("unroll 4")
        for (int k = 0; k < 64; ++k) {
            int2 vm = smem_m[etid + k];
            float ve4 = smem_e4[etid + k];
            int2 tm = s_tm[k];
            float te = s_te[k];
            acc = fma_presplit(vm.x, vm.y, ve4, tm.x, tm.y, te, acc);
        }
        out[base + tid] = static_cast<double>(acc);
    }
}

// Pre-split LDS.128 sliding-window BFP64 FIR (4 consecutive outputs/thread = 1024/block),
// with runtime 32-sample chunk exponent checking and uFP64 fallback via a shared union.
__global__ void k_fir64_bfp64(const double* __restrict__ in, double* __restrict__ out, int n) {
    constexpr int BLOCK = 256;
    constexpr int BLOCK_OUT = BLOCK * 4;
    union __align__(16) FirSmem {
        struct {
            int32_t a1[BLOCK_OUT + 68];
            int32_t a0[BLOCK_OUT + 68];
        } bfp;
        double d[BLOCK_OUT + 68];
    };
    __shared__ FirSmem smem;
    __shared__ int32_t s_emax[8];
    __shared__ int32_t s_emin_chunk[8];
    __shared__ uint8_t s_bad[8];

    int base = blockIdx.x * BLOCK_OUT;
    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;

    double vals[5];
    int32_t warp_emax = -2000;
    int32_t warp_min_chunk = 2000;
    bool warp_bad = false;
    _Pragma("unroll")
    for (int iter = 0; iter < 5; ++iter) {
        int idx = tid + iter * BLOCK;
        bool active = (idx < BLOCK_OUT + 64);
        double v = active ? in[min(base + idx, n + 63)] : 0.0;
        vals[iter] = v;
        auto bits = static_cast<uint64_t>(__double_as_longlong(v));
        auto raw_exp = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
        bool special = (raw_exp == 0x7FFu);
        bool subnormal = (raw_exp == 0u) && ((bits & 0x000FFFFFFFFFFFFFULL) != 0ULL);
        int32_t e = (raw_exp != 0u && !special) ? (static_cast<int32_t>(raw_exp) - 1023) : -2000;
        warp_bad |= __any_sync(0xFFFFFFFFu, special || subnormal);
        int32_t e_chunk = __reduce_max_sync(0xFFFFFFFFu, e);
        if (e_chunk > -2000) {
            warp_emax = max(warp_emax, e_chunk);
            warp_min_chunk = min(warp_min_chunk, e_chunk);
        }
    }
    if (lane == 0) {
        s_emax[warp_id] = warp_emax;
        s_emin_chunk[warp_id] = warp_min_chunk;
        s_bad[warp_id] = warp_bad ? 1 : 0;
    }
    __syncthreads();

    int32_t block_emax = -2000, block_min_chunk = 2000;
    bool block_bad = false;
    _Pragma("unroll")
    for (int w = 0; w < 8; ++w) {
        block_emax = max(block_emax, s_emax[w]);
        block_min_chunk = min(block_min_chunk, s_emin_chunk[w]);
        block_bad |= (s_bad[w] != 0);
    }
    bool fast_ok = !block_bad && (block_emax == -2000 ||
                                  (block_emax - block_min_chunk <= 4 && ::abs(block_emax) <= 1000));

    if (fast_ok) {
        int32_t ex = (block_emax == -2000) ? 0 : (block_emax + 1);
        _Pragma("unroll")
        for (int iter = 0; iter < 5; ++iter) {
            int idx = tid + iter * BLOCK;
            if (idx < BLOCK_OUT + 64) {
                int64_t q = bfp64::from_double<58>(vals[iter], ex);
                auto [a1, a0] = bfp64::split(q);
                smem.bfp.a1[idx] = a1;
                smem.bfp.a0[idx] = a0;
            }
        }
        __syncthreads();
        int out_base = base + tid * 4;
        if (out_base >= n) return;

        const auto* v1 = reinterpret_cast<const int4*>(smem.bfp.a1);
        const auto* v0 = reinterpret_cast<const int4*>(smem.bfp.a0);
        int4 c1 = v1[tid];
        int4 c0 = v0[tid];

        bfp64::split_acc acc0, acc1, acc2, acc3;
        acc0.clear();
        acc1.clear();
        acc2.clear();
        acc3.clear();

        _Pragma("unroll 4")
        for (int blk = 0; blk < 16; ++blk) {
            int4 n1 = v1[tid + blk + 1];
            int4 n0 = v0[tid + blk + 1];
            int k = blk * 4;

            int32_t b1_0 = c_fir_b1[k + 0], b0_0 = c_fir_b0[k + 0];
            acc0.mac_limbs(c1.x, c0.x, b1_0, b0_0);
            acc1.mac_limbs(c1.y, c0.y, b1_0, b0_0);
            acc2.mac_limbs(c1.z, c0.z, b1_0, b0_0);
            acc3.mac_limbs(c1.w, c0.w, b1_0, b0_0);

            int32_t b1_1 = c_fir_b1[k + 1], b0_1 = c_fir_b0[k + 1];
            acc0.mac_limbs(c1.y, c0.y, b1_1, b0_1);
            acc1.mac_limbs(c1.z, c0.z, b1_1, b0_1);
            acc2.mac_limbs(c1.w, c0.w, b1_1, b0_1);
            acc3.mac_limbs(n1.x, n0.x, b1_1, b0_1);

            int32_t b1_2 = c_fir_b1[k + 2], b0_2 = c_fir_b0[k + 2];
            acc0.mac_limbs(c1.z, c0.z, b1_2, b0_2);
            acc1.mac_limbs(c1.w, c0.w, b1_2, b0_2);
            acc2.mac_limbs(n1.x, n0.x, b1_2, b0_2);
            acc3.mac_limbs(n1.y, n0.y, b1_2, b0_2);

            int32_t b1_3 = c_fir_b1[k + 3], b0_3 = c_fir_b0[k + 3];
            acc0.mac_limbs(c1.w, c0.w, b1_3, b0_3);
            acc1.mac_limbs(n1.x, n0.x, b1_3, b0_3);
            acc2.mac_limbs(n1.y, n0.y, b1_3, b0_3);
            acc3.mac_limbs(n1.z, n0.z, b1_3, b0_3);

            c1 = n1;
            c0 = n0;
        }

        out[out_base + 0] = bfp64::to_double<58>(acc0.finalize<58>(), ex);
        if (out_base + 1 < n) out[out_base + 1] = bfp64::to_double<58>(acc1.finalize<58>(), ex);
        if (out_base + 2 < n) out[out_base + 2] = bfp64::to_double<58>(acc2.finalize<58>(), ex);
        if (out_base + 3 < n) out[out_base + 3] = bfp64::to_double<58>(acc3.finalize<58>(), ex);
    } else {
        _Pragma("unroll")
        for (int iter = 0; iter < 5; ++iter) {
            int idx = tid + iter * BLOCK;
            if (idx < BLOCK_OUT + 64) smem.d[idx] = vals[iter];
        }
        __syncthreads();
        fir64_ufp64_fallback(smem.d, out, base, tid, n);
    }
}

// Even/odd sliding register window for 4 MMA tiles (64 outputs/warp, 64 taps).
// Separates even and odd tap blocks so each pass holds 8 pairs (16 regs) and loads
// 60 LDS.U32 total across all 64 IMMA instructions (0.94 LDS per IMMA).
__device__ __forceinline__ void fir64_tc_warp_sliding(
    const uint32_t* __restrict__ smem_u32,
    const uint2 (&smem_b)[16][32],
    int warp_out_base,
    int lane,
    tc::acc& acc0,
    tc::acc& acc1,
    tc::acc& acc2,
    tc::acc& acc3
) {
    int g = lane >> 2;
    int ltid = lane & 3;
    int t_off = ltid >> 1;
    int word_hi = ltid & 1;
    const uint32_t* u_ptr = smem_u32 + (warp_out_base + g + t_off) * 2 + word_hi;

    _Pragma("unroll")
    for (int parity = 0; parity < 2; ++parity) {
        uint32_t p0 = u_ptr[(0 + parity) * 8], q0 = u_ptr[(0 + parity) * 8 + 4];
        uint32_t p1 = u_ptr[(2 + parity) * 8], q1 = u_ptr[(2 + parity) * 8 + 4];
        uint32_t p2 = u_ptr[(4 + parity) * 8], q2 = u_ptr[(4 + parity) * 8 + 4];
        uint32_t p3 = u_ptr[(6 + parity) * 8], q3 = u_ptr[(6 + parity) * 8 + 4];
        uint32_t p4 = u_ptr[(8 + parity) * 8], q4 = u_ptr[(8 + parity) * 8 + 4];
        uint32_t p5 = u_ptr[(10 + parity) * 8], q5 = u_ptr[(10 + parity) * 8 + 4];
        uint32_t p6 = u_ptr[(12 + parity) * 8], q6 = u_ptr[(12 + parity) * 8 + 4];
        uint32_t p7 = u_ptr[(14 + parity) * 8], q7 = u_ptr[(14 + parity) * 8 + 4];

        _Pragma("unroll")
        for (int step = 0; step < 8; ++step) {
            int blk = step * 2 + parity;
            uint2 b_raw = smem_b[blk][lane];
            tc::b_frag bf = {b_raw.x, b_raw.y};
            acc0.mma(p0, p1, q0, q1, bf);
            acc1.mma(p2, p3, q2, q3, bf);
            acc2.mma(p4, p5, q4, q5, bf);
            acc3.mma(p6, p7, q6, q7, bf);

            if (step < 7) {
                int next_m = (step + 8) * 2 + parity;
                p0 = p1;
                p1 = p2;
                p2 = p3;
                p3 = p4;
                p4 = p5;
                p5 = p6;
                p6 = p7;
                q0 = q1;
                q1 = q2;
                q2 = q3;
                q3 = q4;
                q4 = q5;
                q5 = q6;
                q6 = q7;
                p7 = u_ptr[next_m * 8];
                q7 = u_ptr[next_m * 8 + 4];
            }
        }
    }
}

// TC-FP64 64-tap FIR (2,048 outputs/block = 8 warps x 4 sliding-window passes,
// 4 blocks/SM = 32 warps/SM, zero spills, 21.0 KB smem).
static constexpr int kFirTcBlockOut = 2048;
static constexpr int kFirTcThreads = 256;

__global__ void
k_fir64_tc_fp64(const double* __restrict__ in, double* __restrict__ out, int n, int32_t ex) {
    constexpr int PASSES = 4;
    constexpr int OUT_PER_WARP = 64 * PASSES;
    constexpr int BLOCK_OUT = kFirTcBlockOut;
    __shared__ alignas(16) uint64_t smem_bal[BLOCK_OUT + 64];
    __shared__ alignas(8) uint2 smem_b[16][32];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;
    int base = blockIdx.x * BLOCK_OUT;

    _Pragma("unroll")
    for (int blk = warp_id; blk < 16; blk += 8) {
        tc::b_frag bf = c_fir_tc_b[blk][lane];
        smem_b[blk][lane] = make_uint2(bf.b0, bf.b1);
    }

    const auto* in2 = reinterpret_cast<const double2*>(in);
    auto* smem_bal2 = reinterpret_cast<ulonglong2*>(smem_bal);
    int max_pair = (n + 62) >> 1;
    for (int idx2 = tid; idx2 < (BLOCK_OUT + 64) / 2; idx2 += kFirTcThreads) {
        double2 dv = in2[min((base >> 1) + idx2, max_pair)];
        smem_bal2[idx2] = make_ulonglong2(
            tc::to_bal7(bfp64::from_double<tc::kFracBits>(dv.x, ex)),
            tc::to_bal7(bfp64::from_double<tc::kFracBits>(dv.y, ex))
        );
    }
    __syncthreads();

    int g = lane >> 2;
    int ltid = lane & 3;
    const auto* smem_u32 = reinterpret_cast<const uint32_t*>(smem_bal);

    _Pragma("unroll 1")
    for (int pass = 0; pass < PASSES; ++pass) {
        int warp_out_base = warp_id * OUT_PER_WARP + pass * 64;
        if (base + warp_out_base >= n) break;

        tc::acc acc0, acc1, acc2, acc3;
        acc0.clear();
        acc1.clear();
        acc2.clear();
        acc3.clear();
        fir64_tc_warp_sliding(smem_u32, smem_b, warp_out_base, lane, acc0, acc1, acc2, acc3);

        auto [my_lo, my_hi] = tc::finalize_quad4(acc0, acc1, acc2, acc3, lane);
        int o0 = base + warp_out_base + ltid * 16 + g;
        int o1 = o0 + 8;
        if (o0 < n) out[o0] = bfp64::to_double<tc::kFracBits>(my_lo, ex);
        if (o1 < n) out[o1] = bfp64::to_double<tc::kFracBits>(my_hi, ex);
    }
}

// Symmetric-SMSP dual-pipe TC+Native FIR (512 threads = 16 warps, 4 warps/SMSP, 5,120
// outputs/block):
//   - Warps 0..11 (3/SMSP): TC-FP64 (4,608 outputs, 90.0%, Tensor pipe)
//   - Warps 12..15(1/SMSP): Native  (  512 outputs, 10.0%, FP64 pipe)
// 2 blocks/SM = 32 warps/SM (64 regs/thread, zero spills, 46.1 KB smem, 1.25% halo).
static constexpr int kFirDualBlockOut = 5120;

__global__ __launch_bounds__(512, 2) void k_fir64_dualpipe(
    const double* __restrict__ in,
    double* __restrict__ out,
    int n,
    int32_t ex
) {
    constexpr int kTcOut = 4608;
    constexpr int kNatOut = 512;
    constexpr int kTotalPairs = (kFirDualBlockOut + 64) / 2;

    __shared__ alignas(16) uint64_t smem_bal[kTcOut + 64];
    __shared__ alignas(8) uint2 smem_b[16][32];
    __shared__ alignas(16) double smem_d[kNatOut + 64];

    {
        int tid = threadIdx.x;
        int warp_id = tid >> 5;
        int lane = tid & 31;
        int base_pair = (blockIdx.x * kFirDualBlockOut) >> 1;

        {
            tc::b_frag bf = c_fir_tc_b[warp_id][lane];
            smem_b[warp_id][lane] = make_uint2(bf.b0, bf.b1);
        }

        const auto* in2 = reinterpret_cast<const double2*>(in);
        auto* smem_bal2 = reinterpret_cast<ulonglong2*>(smem_bal);
        auto* smem_d2 = reinterpret_cast<double2*>(smem_d);
        int max_pair = (n + 62) >> 1;

        for (int idx2 = tid; idx2 < kTotalPairs; idx2 += 512) {
            double2 dv = in2[min(base_pair + idx2, max_pair)];
            if (idx2 < (kTcOut + 64) / 2) {
                smem_bal2[idx2] = make_ulonglong2(
                    tc::to_bal7(bfp64::from_double<tc::kFracBits>(dv.x, ex)),
                    tc::to_bal7(bfp64::from_double<tc::kFracBits>(dv.y, ex))
                );
            }
            if (idx2 >= kTcOut / 2) {
                smem_d2[idx2 - kTcOut / 2] = dv;
            }
        }
    }
    __syncthreads();

    int warp_id = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    int base = blockIdx.x * kFirDualBlockOut;

    if (warp_id < 12) {
        _Pragma("unroll 1")
        for (int pass = 0; pass < 6; ++pass) {
            int warp_out_base = warp_id * 384 + pass * 64;
            if (base + warp_out_base >= n) break;
            tc::acc acc0, acc1, acc2, acc3;
            acc0.clear();
            acc1.clear();
            acc2.clear();
            acc3.clear();
            fir64_tc_warp_sliding(
                reinterpret_cast<const uint32_t*>(smem_bal),
                smem_b,
                warp_out_base,
                lane,
                acc0,
                acc1,
                acc2,
                acc3
            );

            auto [my_lo, my_hi] = tc::finalize_quad4(acc0, acc1, acc2, acc3, lane);
            int g = lane >> 2;
            int ltid = lane & 3;
            int o0 = base + warp_out_base + ltid * 16 + g;
            if (o0 < n) out[o0] = bfp64::to_double<tc::kFracBits>(my_lo, ex);
            if (o0 + 8 < n) out[o0 + 8] = bfp64::to_double<tc::kFracBits>(my_hi, ex);
        }
    } else {
        int n_tid = (warp_id - 12) * 32 + lane;
        int out_base = base + kTcOut + n_tid * 4;
        if (out_base >= n) return;
        const auto* sd2 = reinterpret_cast<const double2*>(smem_d);
        double2 d_cur0 = sd2[n_tid * 2 + 0];
        double2 d_cur1 = sd2[n_tid * 2 + 1];
        double acc0 = 0.0, acc1 = 0.0, acc2 = 0.0, acc3 = 0.0;
        _Pragma("unroll 4")
        for (int blk = 0; blk < 16; ++blk) {
            double2 d_nxt0 = sd2[n_tid * 2 + blk * 2 + 2];
            double2 d_nxt1 = sd2[n_tid * 2 + blk * 2 + 3];
            int k = blk * 4;
            double w0 = c_fir_d[k + 0];
            acc0 = ::fma(d_cur0.x, w0, acc0);
            acc1 = ::fma(d_cur0.y, w0, acc1);
            acc2 = ::fma(d_cur1.x, w0, acc2);
            acc3 = ::fma(d_cur1.y, w0, acc3);

            double w1 = c_fir_d[k + 1];
            acc0 = ::fma(d_cur0.y, w1, acc0);
            acc1 = ::fma(d_cur1.x, w1, acc1);
            acc2 = ::fma(d_cur1.y, w1, acc2);
            acc3 = ::fma(d_nxt0.x, w1, acc3);

            double w2 = c_fir_d[k + 2];
            acc0 = ::fma(d_cur1.x, w2, acc0);
            acc1 = ::fma(d_cur1.y, w2, acc1);
            acc2 = ::fma(d_nxt0.x, w2, acc2);
            acc3 = ::fma(d_nxt0.y, w2, acc3);

            double w3 = c_fir_d[k + 3];
            acc0 = ::fma(d_cur1.y, w3, acc0);
            acc1 = ::fma(d_nxt0.x, w3, acc1);
            acc2 = ::fma(d_nxt0.y, w3, acc2);
            acc3 = ::fma(d_nxt1.x, w3, acc3);

            d_cur0 = d_nxt0;
            d_cur1 = d_nxt1;
        }
        out[out_base + 0] = acc0;
        if (out_base + 1 < n) out[out_base + 1] = acc1;
        if (out_base + 2 < n) out[out_base + 2] = acc2;
        if (out_base + 3 < n) out[out_base + 3] = acc3;
    }
}

// Ozaki-II CRT 64-tap FIR (1,024 outputs/block = 8 warps x 128 outputs/warp via shift-tiled
// M=16, N=8, K=32 INT8 Tensor Core MMAs across 15 coprime moduli, pre-multiplied B-fragments,
// pure-FP32 90-bit CRT accumulation, PRMT residue packing, and coalesced STG.128 stores).
static constexpr int kFirOz2BlockOut = 1024;
static constexpr int kFirOz2Threads = 256;

__global__ void
k_fir64_ozaki2_crt(const double* __restrict__ in, double* __restrict__ out, int n, int32_t ex) {
    constexpr int kStrideWords = (kFirOz2BlockOut + 96) / 4;  // 280 uint32_t/modulus (16.8 KB)
    constexpr int kTotalPacks = (kFirOz2BlockOut + 64) / 4;   // 272 4-sample packs
    __shared__ alignas(16) uint32_t s_res[ozaki2::kNumModuli][kStrideWords];

    int base = blockIdx.x * kFirOz2BlockOut;
    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;

    _Pragma("unroll 1")
    for (int pack_idx = tid; pack_idx < kTotalPacks; pack_idx += kFirOz2Threads) {
        int i0 = base + pack_idx * 4;
        double v0, v1, v2, v3;
        if (i0 + 3 < n + 64) {
            double2 d01 = *reinterpret_cast<const double2*>(&in[i0]);
            double2 d23 = *reinterpret_cast<const double2*>(&in[i0 + 2]);
            v0 = d01.x;
            v1 = d01.y;
            v2 = d23.x;
            v3 = d23.y;
        } else {
            v0 = in[min(i0 + 0, n + 63)];
            v1 = in[min(i0 + 1, n + 63)];
            v2 = in[min(i0 + 2, n + 63)];
            v3 = in[min(i0 + 3, n + 63)];
        }
        uint64_t b0 = tc::to_bal7(bfp64::from_double<ozaki2::kFracBits>(v0, ex));
        uint64_t b1 = tc::to_bal7(bfp64::from_double<ozaki2::kFracBits>(v1, ex));
        uint64_t b2 = tc::to_bal7(bfp64::from_double<ozaki2::kFracBits>(v2, ex));
        uint64_t b3 = tc::to_bal7(bfp64::from_double<ozaki2::kFracBits>(v3, ex));
        auto b0l = static_cast<uint32_t>(b0), b0h = static_cast<uint32_t>(b0 >> 32);
        auto b1l = static_cast<uint32_t>(b1), b1h = static_cast<uint32_t>(b1 >> 32);
        auto b2l = static_cast<uint32_t>(b2), b2h = static_cast<uint32_t>(b2 >> 32);
        auto b3l = static_cast<uint32_t>(b3), b3h = static_cast<uint32_t>(b3 >> 32);

        auto store_mod = [&]<int P>() {
            auto r0 = static_cast<uint32_t>(static_cast<int32_t>(ozaki2::mod_s8<P>(b0l, b0h)));
            auto r1 = static_cast<uint32_t>(static_cast<int32_t>(ozaki2::mod_s8<P>(b1l, b1h)));
            auto r2 = static_cast<uint32_t>(static_cast<int32_t>(ozaki2::mod_s8<P>(b2l, b2h)));
            auto r3 = static_cast<uint32_t>(static_cast<int32_t>(ozaki2::mod_s8<P>(b3l, b3h)));
            uint32_t w01 = __byte_perm(r0, r1, 0x7740u);
            uint32_t w23 = __byte_perm(r2, r3, 0x7740u);
            s_res[P][pack_idx] = __byte_perm(w01, w23, 0x5410u);
        };
        ozaki2::for_each_modulus(store_mod);
    }
    __syncthreads();

    int warp_out_base = warp_id * 128;
    if (base + warp_out_base >= n) return;

    int g = lane >> 2;
    int ltid = lane & 3;
    int w0 = (warp_out_base + g * 8) / 4 + ltid;
    int w1 = (warp_out_base + (g + 8) * 8) / 4 + ltid;

    ozaki2::crt_acc acc0, acc1, acc2, acc3;

    auto run_mod = [&]<int P>() {
        const uint32_t* base_u32 = &s_res[P][0];
        int32_t d0 = 0, d1 = 0, d2 = 0, d3 = 0;

        uint2 b0 = __ldg(&g_fir_oz2_b[P][0][lane]);
        ozaki2::mma_s8(
            d0,
            d1,
            d2,
            d3,
            base_u32[w0],
            base_u32[w1],
            base_u32[w0 + 4],
            base_u32[w1 + 4],
            b0.x,
            b0.y
        );

        uint2 b1 = __ldg(&g_fir_oz2_b[P][1][lane]);
        ozaki2::mma_s8(
            d0,
            d1,
            d2,
            d3,
            base_u32[w0 + 8],
            base_u32[w1 + 8],
            base_u32[w0 + 12],
            base_u32[w1 + 12],
            b1.x,
            b1.y
        );

        uint2 b2 = __ldg(&g_fir_oz2_b[P][2][lane]);
        ozaki2::mma_s8(d0, d1, d2, d3, base_u32[w0 + 16], base_u32[w1 + 16], 0u, 0u, b2.x, b2.y);

        acc0.fold_premul<P>(d0);
        acc1.fold_premul<P>(d1);
        acc2.fold_premul<P>(d2);
        acc3.fold_premul<P>(d3);
    };

    ozaki2::for_each_modulus(run_mod);

    int32_t exp_scale = ex - 2 * ozaki2::kFracBits;
    int out_idx0 = base + warp_out_base + g * 8 + ltid * 2;
    {
        double r0 = acc0.finalize(exp_scale);
        double r1 = acc1.finalize(exp_scale);
        if (out_idx0 + 1 < n) {
            *reinterpret_cast<double2*>(&out[out_idx0]) = make_double2(r0, r1);
        } else if (out_idx0 < n) {
            out[out_idx0] = r0;
        }
    }
    int out_idx1 = base + warp_out_base + (g + 8) * 8 + ltid * 2;
    {
        double r2 = acc2.finalize(exp_scale);
        double r3 = acc3.finalize(exp_scale);
        if (out_idx1 + 1 < n) {
            *reinterpret_cast<double2*>(&out[out_idx1]) = make_double2(r2, r3);
        } else if (out_idx1 < n) {
            out[out_idx1] = r2;
        }
    }
}

__global__ void
k_fir64_cccl_fpemu_unp(const double* __restrict__ in, double* __restrict__ out, int n) {
    using Unp = cuda::fp64emu_unpacked_mid;
    static_assert(sizeof(Unp) == sizeof(uint4));
    constexpr int BLOCK = 256;
    __shared__ uint4 smem[BLOCK + 64];
    __shared__ uint4 s_taps[64];

    int base = blockIdx.x * BLOCK;
    int tid = threadIdx.x;
    smem[tid] = cuda::std::bit_cast<uint4>(Unp(in[min(base + tid, n + 63)]));
    if (tid < 64) {
        smem[BLOCK + tid] = cuda::std::bit_cast<uint4>(Unp(in[min(base + BLOCK + tid, n + 63)]));
        s_taps[tid] = cuda::std::bit_cast<uint4>(Unp(c_fir_d[tid]));
    }
    __syncthreads();
    if (base + tid >= n) return;

    Unp acc(0.0);
    _Pragma("unroll 4")
    for (int k = 0; k < 64; ++k) {
        Unp v = cuda::std::bit_cast<Unp>(smem[tid + k]);
        Unp w = cuda::std::bit_cast<Unp>(s_taps[k]);
        acc = mad(v, w, acc);
    }
    out[base + tid] = static_cast<double>(acc);
}

}  // namespace fp64_emu::workloads
