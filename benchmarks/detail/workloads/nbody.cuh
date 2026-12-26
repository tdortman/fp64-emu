#pragma once

namespace fp64_emu::workloads {

// ============================================================================
// Workload 3: All-Pairs Gravitational N-Body
// ============================================================================

struct BodyD {
    double x, y, z, m;
};

__global__ void
k_nbody_native_tiled(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = 128;
    __shared__ BodyD sb[TILE];
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    BodyD bi = (i < n) ? bodies[i] : BodyD{0, 0, 0, 0};
    double ax = 0.0, ay = 0.0, az = 0.0;
    constexpr double eps2 = 1e-2;
    for (int base = 0; base < n; base += TILE) {
        if (base + threadIdx.x < n) sb[threadIdx.x] = bodies[base + threadIdx.x];
        __syncthreads();
        if (i < n) {
            int count = min(TILE, n - base);
            _Pragma("unroll 4")
            for (int k = 0; k < count; ++k) {
                double dx = sb[k].x - bi.x;
                double dy = sb[k].y - bi.y;
                double dz = sb[k].z - bi.z;
                double r2 = ::fma(dx, dx, ::fma(dy, dy, ::fma(dz, dz, eps2)));
                double inv_r = ::rsqrt(r2);
                double s = inv_r * inv_r * inv_r * sb[k].m;
                ax = ::fma(dx, s, ax);
                ay = ::fma(dy, s, ay);
                az = ::fma(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        acc_out[i * 3 + 0] = ax;
        acc_out[i * 3 + 1] = ay;
        acc_out[i * 3 + 2] = az;
    }
}

__global__ void
k_nbody_df64_tiled(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = 128;
    __shared__ df64 sx[TILE], sy[TILE], sz[TILE], sm[TILE];
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    df64 xi = (i < n) ? df64(bodies[i].x) : df64{0, 0};
    df64 yi = (i < n) ? df64(bodies[i].y) : df64{0, 0};
    df64 zi = (i < n) ? df64(bodies[i].z) : df64{0, 0};
    df64 ax = {0, 0}, ay = {0, 0}, az = {0, 0};
    df64 eps2 = df64(1e-2);
    for (int base = 0; base < n; base += TILE) {
        if (base + threadIdx.x < n) {
            BodyD bj = bodies[base + threadIdx.x];
            sx[threadIdx.x] = df64(bj.x);
            sy[threadIdx.x] = df64(bj.y);
            sz[threadIdx.x] = df64(bj.z);
            sm[threadIdx.x] = df64(bj.m);
        }
        __syncthreads();
        if (i < n) {
            int count = min(TILE, n - base);
            _Pragma("unroll 4")
            for (int k = 0; k < count; ++k) {
                df64 dx = add_sloppy(sx[k], {-xi.hi, -xi.lo});
                df64 dy = add_sloppy(sy[k], {-yi.hi, -yi.lo});
                df64 dz = add_sloppy(sz[k], {-zi.hi, -zi.lo});
                df64 r2 = fma(dx, dx, fma(dy, dy, fma(dz, dz, eps2)));
                df64 inv_r = rsqrt(r2);
                df64 s = mul(mul(inv_r, inv_r), mul(inv_r, sm[k]));
                ax = fma_lazy(dx, s, ax);
                ay = fma_lazy(dy, s, ay);
                az = fma_lazy(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        acc_out[i * 3 + 0] = static_cast<double>(ax);
        acc_out[i * 3 + 1] = static_cast<double>(ay);
        acc_out[i * 3 + 2] = static_cast<double>(az);
    }
}

struct alignas(16) BfpBody {
    int64_t x, y, z;
    uint32_t m_hi, m_lo;
};

// Branchless direct r^(-3/2) cubic Halley interaction in normalized fixed-point.
// Positions live in Q8.55, masses in U6.58, r^2 in Q9.54; even-CLZ normalization maps
// r^2 = R * 2^(2k) with R in [1, 4). Positive intermediates use unsigned mul.wide.u32
// directly on raw 32-bit halves (zero bfp64::split on R, y0^2, y0^3, and m) and exact
// >>32 high-word reduction for y0^3.
__device__ __forceinline__ void nbody_bfp64_pair(
    int64_t xi,
    int64_t yi,
    int64_t zi,
    const BfpBody& bj,
    bfp64::split_acc& ax,
    bfp64::split_acc& ay,
    bfp64::split_acc& az
) {
    constexpr int64_t kEps2Q54 = 180143985094819LL;  // llround(1e-2 * 2^54)
    constexpr int64_t kEps2Hi = kEps2Q54 >> 8;
    constexpr int64_t kEps2Mid = ((kEps2Q54 & 0xFFLL) << 23) + (1LL << 22);

    int64_t dx = bj.x - xi;
    int64_t dy = bj.y - yi;
    int64_t dz = bj.z - zi;

    auto [dx1, dx0] = bfp64::split(dx);
    auto [dy1, dy0] = bfp64::split(dy);
    auto [dz1, dz0] = bfp64::split(dz);

    int64_t r2_mid = kEps2Mid;
    int64_t r2_hi = kEps2Hi;
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_mid) : "r"(dx1), "r"(dx0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_mid) : "r"(dy1), "r"(dy0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_mid) : "r"(dz1), "r"(dz0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_hi) : "r"(dx1), "r"(dx1));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_hi) : "r"(dy1), "r"(dy1));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(r2_hi) : "r"(dz1), "r"(dz1));
    uint32_t r2_lo_hi = static_cast<uint32_t>(__mulhi(dx0, dx0)) +
                        static_cast<uint32_t>(__mulhi(dy0, dy0)) +
                        static_cast<uint32_t>(__mulhi(dz0, dz0));
    r2_mid += static_cast<int64_t>(r2_lo_hi >> 1);
    auto r2_u64 = static_cast<uint64_t>((r2_hi << 8) + (r2_mid >> 23));

    auto r2_hi32 = static_cast<uint32_t>(r2_u64 >> 32);
    int lz = __clz(r2_hi32);
    int lz_even = lz & ~1;
    auto odd = static_cast<uint32_t>(lz & 1);

    uint64_t r2_norm = (r2_u64 << lz_even) >> 2;  // R * 2^60, R in [1, 4)
    auto r2_n1 = static_cast<uint32_t>(r2_norm >> 32);
    auto r2_n0 = static_cast<uint32_t>(r2_norm);

    uint32_t fbits = (r2_n1 >> (6u - odd)) + (0x3F800000u - (odd << 23));
    float y0_f;
    asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(y0_f) : "f"(__uint_as_float(fbits)));
    uint32_t y0_q30 = __float2uint_rn(y0_f * 1073741824.0f);  // (0.5, 1.0] in U2.30

    uint64_t y0_sq_q60;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(y0_sq_q60) : "r"(y0_q30), "r"(y0_q30));
    auto y2_1 = static_cast<uint32_t>(y0_sq_q60 >> 32);
    auto y2_0 = static_cast<uint32_t>(y0_sq_q60);

    uint64_t ay_mid, ay_hi;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ay_mid) : "r"(r2_n1), "r"(y2_0));
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(ay_mid) : "r"(r2_n0), "r"(y2_1));
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ay_hi) : "r"(r2_n1), "r"(y2_1));
    int64_t e_q60 = ((1LL << 60) + 85LL) - static_cast<int64_t>((ay_hi << 4) + (ay_mid >> 28));

    uint32_t y3_lo_hi;
    asm("mul.hi.u32 %0, %1, %2;" : "=r"(y3_lo_hi) : "r"(y2_0), "r"(y0_q30));
    auto y3_q58 = static_cast<uint64_t>(y3_lo_hi);
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(y3_q58) : "r"(y2_1), "r"(y0_q30));

    auto e_32 = static_cast<int32_t>(e_q60 >> 8);
    auto e_top = static_cast<int32_t>(e_q60 >> 14);
    int32_t e2_32 = __mulhi(e_top, e_top);
    int32_t delta3_32 = e_32 + (e_32 >> 1) + ((e2_32 * 15) >> 11);

    auto y3_1 = static_cast<uint32_t>(y3_q58 >> 32);
    auto y3_0 = static_cast<uint32_t>(y3_q58);
    uint64_t ym_mid, ym_hi;
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ym_mid) : "r"(y3_1), "r"(bj.m_lo));
    asm("mad.wide.u32 %0, %1, %2, %0;" : "+l"(ym_mid) : "r"(y3_0), "r"(bj.m_hi));
    asm("mul.wide.u32 %0, %1, %2;" : "=l"(ym_hi) : "r"(y3_1), "r"(bj.m_hi));
    uint64_t y3m_q60 = (ym_hi << 8) + (ym_mid >> 24);

    auto y3m_hi32 = static_cast<int32_t>((y3m_q60 + 0x80000000ULL) >> 32);
    int64_t sd;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(sd) : "r"(y3m_hi32), "r"(delta3_32));
    // Q1.63 scale (valid for 0 <= m < 2.0) keeps rsh = 24 - 3*(lz_even/2) in [0, 24]
    // for all softened pairs r^2 >= 0.01, eliminating the rsh <= 0 select path.
    uint64_t s_norm_q63 = (y3m_q60 << 3) + static_cast<uint64_t>(sd >> 17);
    int32_t rsh = 24 - 3 * (lz_even >> 1);
    auto s_q51 = static_cast<int64_t>((s_norm_q63 + ((1ULL << rsh) >> 1)) >> rsh);

    auto [s1, s0_i] = bfp64::split(s_q51);
    uint32_t mx, my, mz;
    asm("mad.hi.s32 %0, %1, %2, 0x40000000;" : "=r"(mx) : "r"(dx0), "r"(s0_i));
    asm("mad.hi.s32 %0, %1, %2, 0x40000000;" : "=r"(my) : "r"(dy0), "r"(s0_i));
    asm("mad.hi.s32 %0, %1, %2, 0x40000000;" : "=r"(mz) : "r"(dz0), "r"(s0_i));
    ax.mid += static_cast<uint64_t>(mx);
    ay.mid += static_cast<uint64_t>(my);
    az.mid += static_cast<uint64_t>(mz);
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ax.mid) : "r"(dx1), "r"(s0_i));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ax.mid) : "r"(dx0), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ax.hi) : "r"(dx1), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ay.mid) : "r"(dy1), "r"(s0_i));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ay.mid) : "r"(dy0), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(ay.hi) : "r"(dy1), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(az.mid) : "r"(dz1), "r"(s0_i));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(az.mid) : "r"(dz0), "r"(s1));
    asm volatile("mad.wide.s32 %0, %1, %2, %0;" : "+l"(az.hi) : "r"(dz1), "r"(s1));
}

// Domain check for BFP64 N-Body fixed-point formats:
// positions in (-9, 9) guarantee r^2 = |dx|^2+|dy|^2+|dz|^2+0.01 < 3*18^2 = 972 < 1024 (Q10.54),
// masses in [0, 2) fit U1.63 without overflow, and no special/subnormal values appear.
__device__ __forceinline__ bool nbody_body_ok(const BodyD& b) {
    auto is_bad = [](double x) {
        auto bits = static_cast<uint64_t>(__double_as_longlong(x));
        auto raw_exp = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
        bool special = (raw_exp == 0x7FFu);
        bool subnormal = (raw_exp == 0u) && ((bits & 0x000FFFFFFFFFFFFFULL) != 0ULL);
        return special || subnormal;
    };
    if (is_bad(b.x) || is_bad(b.y) || is_bad(b.z) || is_bad(b.m)) return false;
    return ::fabs(b.x) < 9.0 && ::fabs(b.y) < 9.0 && ::fabs(b.z) < 9.0 && b.m >= 0.0 && b.m < 2.0;
}

__device__ __forceinline__ void
nbody_native_cubic_pair(BodyD bi, BodyD bj, double& ax, double& ay, double& az) {
    constexpr double eps2 = 1e-2;
    double dx = bj.x - bi.x;
    double dy = bj.y - bi.y;
    double dz = bj.z - bi.z;
    double r2 = ::fma(dx, dx, ::fma(dy, dy, ::fma(dz, dz, eps2)));
    double y0;
    asm("rsqrt.approx.ftz.f64 %0, %1;" : "=d"(y0) : "d"(r2));
    double y2 = y0 * y0;
    double e = ::fma(-r2, y2, 1.0);
    double y3m = (y0 * bj.m) * y2;
    double c1 = ::fma(1.875, e, 1.5);
    double c2 = ::fma(c1, e, 1.0);
    double s = y3m * c2;
    ax = ::fma(dx, s, ax);
    ay = ::fma(dy, s, ay);
    az = ::fma(dz, s, az);
}

// 2D Split-K tuned Native FP64 N-Body using hardware MUFU rsqrt.approx.ftz.f64 + direct cubic
// Halley r^(-3/2) refinement, matching BFP64's Split-K = 12 SM-balancing launch geometry.
static constexpr int kNBodyBfpSplitK = 12;
static constexpr int kNBodyBfpThreads = 128;

__global__ void
k_nbody_native_cubic(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = kNBodyBfpThreads;
    __shared__ BodyD sb[TILE];
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int chunk = (n + kNBodyBfpSplitK - 1) / kNBodyBfpSplitK;
    int k_start = blockIdx.y * chunk;
    int k_end = min(k_start + chunk, n);

    BodyD bi = (i < n) ? bodies[i] : BodyD{0, 0, 0, 0};
    double ax = 0.0, ay = 0.0, az = 0.0;
    for (int base = k_start; base < k_end; base += TILE) {
        if (base + threadIdx.x < k_end) sb[threadIdx.x] = bodies[base + threadIdx.x];
        __syncthreads();
        if (i < n) {
            int count = min(TILE, k_end - base);
            _Pragma("unroll 4")
            for (int k = 0; k < count; ++k) {
                nbody_native_cubic_pair(bi, sb[k], ax, ay, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        atomicAdd(&acc_out[i * 3 + 0], ax);
        atomicAdd(&acc_out[i * 3 + 1], ay);
        atomicAdd(&acc_out[i * 3 + 2], az);
    }
}

__device__ __noinline__ void nbody_ufp64_tile_fallback(
    const BodyD* __restrict__ bodies,
    double* __restrict__ acc_out,
    int i,
    int base,
    int count
) {
    BodyD bi = bodies[i];
    ufp64 xi = ufp64(bi.x);
    ufp64 yi = ufp64(bi.y);
    ufp64 zi = ufp64(bi.z);
    ufp64 ax = ufp64(0.0);
    ufp64 ay = ufp64(0.0);
    ufp64 az = ufp64(0.0);
    ufp64 eps2 = ufp64(1e-2);
    for (int k = 0; k < count; ++k) {
        BodyD bj = bodies[base + k];
        ufp64 dx = sub(ufp64(bj.x), xi);
        ufp64 dy = sub(ufp64(bj.y), yi);
        ufp64 dz = sub(ufp64(bj.z), zi);
        ufp64 r2 = fma(dx, dx, fma(dy, dy, fma(dz, dz, eps2)));
        ufp64 inv_r = rsqrt(r2);
        ufp64 s = mul(mul(inv_r, inv_r), mul(inv_r, ufp64(bj.m)));
        ax = fma(dx, s, ax);
        ay = fma(dy, s, ay);
        az = fma(dz, s, az);
    }
    atomicAdd(&acc_out[i * 3 + 0], static_cast<double>(ax));
    atomicAdd(&acc_out[i * 3 + 1], static_cast<double>(ay));
    atomicAdd(&acc_out[i * 3 + 2], static_cast<double>(az));
}

__global__ void
k_nbody_ufp64_tiled(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = kNBodyBfpThreads;
    __shared__ BodyD sb[TILE];
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int chunk = (n + kNBodyBfpSplitK - 1) / kNBodyBfpSplitK;
    int k_start = blockIdx.y * chunk;
    int k_end = min(k_start + chunk, n);

    ufp64 xi = (i < n) ? ufp64(bodies[i].x) : ufp64(0.0);
    ufp64 yi = (i < n) ? ufp64(bodies[i].y) : ufp64(0.0);
    ufp64 zi = (i < n) ? ufp64(bodies[i].z) : ufp64(0.0);
    ufp64 ax = ufp64(0.0);
    ufp64 ay = ufp64(0.0);
    ufp64 az = ufp64(0.0);
    ufp64 eps2 = ufp64(1e-2);

    for (int base = k_start; base < k_end; base += TILE) {
        if (base + threadIdx.x < k_end) sb[threadIdx.x] = bodies[base + threadIdx.x];
        __syncthreads();
        if (i < n) {
            int count = min(TILE, k_end - base);
            for (int k = 0; k < count; ++k) {
                BodyD bj = sb[k];
                ufp64 dx = sub(ufp64(bj.x), xi);
                ufp64 dy = sub(ufp64(bj.y), yi);
                ufp64 dz = sub(ufp64(bj.z), zi);
                ufp64 r2 = fma(dx, dx, fma(dy, dy, fma(dz, dz, eps2)));
                ufp64 inv_r = rsqrt(r2);
                ufp64 s = mul(mul(inv_r, inv_r), mul(inv_r, ufp64(bj.m)));
                ax = fma(dx, s, ax);
                ay = fma(dy, s, ay);
                az = fma(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        atomicAdd(&acc_out[i * 3 + 0], static_cast<double>(ax));
        atomicAdd(&acc_out[i * 3 + 1], static_cast<double>(ay));
        atomicAdd(&acc_out[i * 3 + 2], static_cast<double>(az));
    }
}

// 2D Split-K BFP64 N-Body (128 threads/block x Split-K=12 = 1,536 blocks = 99.7% SM balance on
// 70 SMs at 75% occupancy, TILE=128 packed BfpBody LDS.128), with runtime range checks and uFP64
// fallback on out-of-range tiles or target bodies.
__global__ void
k_nbody_bfp64_cubic(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = kNBodyBfpThreads;
    __shared__ BfpBody sb[TILE];
    __shared__ uint8_t s_warp_bad[4];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int warp_in_block = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    int chunk = (n + kNBodyBfpSplitK - 1) / kNBodyBfpSplitK;
    int k_start = blockIdx.y * chunk;
    int k_end = min(k_start + chunk, n);

    int64_t xi = 0LL, yi = 0LL, zi = 0LL;
    bool i_bad = false;
    if (i < n) {
        BodyD bi = bodies[i];
        i_bad = !nbody_body_ok(bi);
        if (!i_bad) {
            xi = bfp64::from_double<55>(bi.x, 0);
            yi = bfp64::from_double<55>(bi.y, 0);
            zi = bfp64::from_double<55>(bi.z, 0);
        }
    }
    bool i_ok = !__any_sync(0xFFFFFFFFu, i_bad);

    int64_t fx = 0LL, fy = 0LL, fz = 0LL;

    for (int base = k_start; base < k_end; base += TILE) {
        bool lane_bad = false;
        if (base + threadIdx.x < k_end) {
            BodyD bj = bodies[base + threadIdx.x];
            lane_bad = !nbody_body_ok(bj);
            auto mq = static_cast<uint64_t>(bfp64::from_double<58>(bj.m, 0));
            sb[threadIdx.x] = {
                bfp64::from_double<55>(bj.x, 0),
                bfp64::from_double<55>(bj.y, 0),
                bfp64::from_double<55>(bj.z, 0),
                static_cast<uint32_t>(mq >> 32),
                static_cast<uint32_t>(mq),
            };
        }
        bool warp_bad = __any_sync(0xFFFFFFFFu, lane_bad);
        if (lane == 0) s_warp_bad[warp_in_block] = warp_bad ? 1 : 0;
        __syncthreads();

        bool tile_bad = (s_warp_bad[0] | s_warp_bad[1] | s_warp_bad[2] | s_warp_bad[3]) != 0;
        int count = min(TILE, k_end - base);
        if (i_ok && !tile_bad) {
            if (i < n) {
                bfp64::split_acc ax, ay, az;
                ax.hi = 0LL;
                ay.hi = 0LL;
                az.hi = 0LL;
                int64_t mid_bias = -static_cast<int64_t>(count) * 0x40000000LL;
                ax.mid = mid_bias;
                ay.mid = mid_bias;
                az.mid = mid_bias;
                _Pragma("unroll 2")
                for (int k = 0; k < count; ++k) {
                    nbody_bfp64_pair(xi, yi, zi, sb[k], ax, ay, az);
                }
                fx += (ax.hi << 6) + ((ax.mid + (1LL << 25)) >> 26);
                fy += (ay.hi << 6) + ((ay.mid + (1LL << 25)) >> 26);
                fz += (az.hi << 6) + ((az.mid + (1LL << 25)) >> 26);
            }
        } else if (i < n) {
            nbody_ufp64_tile_fallback(bodies, acc_out, i, base, count);
        }
        __syncthreads();
    }

    if (i < n) {
        atomicAdd(&acc_out[i * 3 + 0], bfp64::to_double<48>(fx, 0));
        atomicAdd(&acc_out[i * 3 + 1], bfp64::to_double<48>(fy, 0));
        atomicAdd(&acc_out[i * 3 + 2], bfp64::to_double<48>(fz, 0));
    }
}

// Decoupled 2D Split-K dual-pipe N-Body (224 threads = 6 BFP64 warps + 1 Native warp,
// coprime to 4 SMSPs so Native warps balance across all sub-partitions at 85.7%:14.3%).
// BFP64 warps check tile bounds and sync via bar.sync 1, 192; the Native warp uses hardware
// rsqrt.approx.ftz.f64 + cubic Halley refinement with zero CTA-wide barriers.
static constexpr int kNBodyDualSplitK = 17;
static constexpr int kNBodyDualThreads = 224;

__global__ __launch_bounds__(
    224,
    3
) void k_nbody_dualpipe(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    constexpr int TILE = 192;
    __shared__ BfpBody sb[TILE];
    __shared__ uint8_t s_warp_bad[6];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int warp_id = threadIdx.x >> 5;
    int lane = threadIdx.x & 31;
    bool is_bfp = (warp_id < 6);

    int chunk = (n + kNBodyDualSplitK - 1) / kNBodyDualSplitK;
    int k_start = blockIdx.y * chunk;
    int k_end = min(k_start + chunk, n);

    if (is_bfp) {
        int64_t xi = 0LL, yi = 0LL, zi = 0LL;
        bool i_bad = false;
        if (i < n) {
            BodyD bi = bodies[i];
            i_bad = !nbody_body_ok(bi);
            if (!i_bad) {
                xi = bfp64::from_double<55>(bi.x, 0);
                yi = bfp64::from_double<55>(bi.y, 0);
                zi = bfp64::from_double<55>(bi.z, 0);
            }
        }
        bool i_ok = !__any_sync(0xFFFFFFFFu, i_bad);
        int64_t fx = 0LL, fy = 0LL, fz = 0LL;

        for (int base = k_start; base < k_end; base += TILE) {
            bool lane_bad = false;
            if (base + threadIdx.x < k_end) {
                BodyD bj = bodies[base + threadIdx.x];
                lane_bad = !nbody_body_ok(bj);
                auto mq = static_cast<uint64_t>(bfp64::from_double<58>(bj.m, 0));
                sb[threadIdx.x] = {
                    bfp64::from_double<55>(bj.x, 0),
                    bfp64::from_double<55>(bj.y, 0),
                    bfp64::from_double<55>(bj.z, 0),
                    static_cast<uint32_t>(mq >> 32),
                    static_cast<uint32_t>(mq),
                };
            }
            bool warp_bad = __any_sync(0xFFFFFFFFu, lane_bad);
            if (lane == 0) s_warp_bad[warp_id] = warp_bad ? 1 : 0;
            asm volatile("bar.sync 1, 192;" ::: "memory");

            bool tile_bad = (s_warp_bad[0] | s_warp_bad[1] | s_warp_bad[2] | s_warp_bad[3] |
                             s_warp_bad[4] | s_warp_bad[5]) != 0;
            int count = min(TILE, k_end - base);
            if (i_ok && !tile_bad) {
                if (i < n) {
                    bfp64::split_acc ax, ay, az;
                    ax.hi = 0LL;
                    ay.hi = 0LL;
                    az.hi = 0LL;
                    int64_t mid_bias = -static_cast<int64_t>(count) * 0x40000000LL;
                    ax.mid = mid_bias;
                    ay.mid = mid_bias;
                    az.mid = mid_bias;
                    _Pragma("unroll 2")
                    for (int k = 0; k < count; ++k) {
                        nbody_bfp64_pair(xi, yi, zi, sb[k], ax, ay, az);
                    }
                    fx += (ax.hi << 6) + ((ax.mid + (1LL << 25)) >> 26);
                    fy += (ay.hi << 6) + ((ay.mid + (1LL << 25)) >> 26);
                    fz += (az.hi << 6) + ((az.mid + (1LL << 25)) >> 26);
                }
            } else if (i < n) {
                nbody_ufp64_tile_fallback(bodies, acc_out, i, base, count);
            }
            asm volatile("bar.sync 1, 192;" ::: "memory");
        }
        if (i < n) {
            atomicAdd(&acc_out[i * 3 + 0], bfp64::to_double<48>(fx, 0));
            atomicAdd(&acc_out[i * 3 + 1], bfp64::to_double<48>(fy, 0));
            atomicAdd(&acc_out[i * 3 + 2], bfp64::to_double<48>(fz, 0));
        }
    } else {
        if (i >= n) return;
        BodyD bi = bodies[i];
        double ax = 0.0, ay = 0.0, az = 0.0;
        _Pragma("unroll 4")
        for (int k = k_start; k < k_end; ++k) {
            nbody_native_cubic_pair(bi, bodies[k], ax, ay, az);
        }
        atomicAdd(&acc_out[i * 3 + 0], ax);
        atomicAdd(&acc_out[i * 3 + 1], ay);
        atomicAdd(&acc_out[i * 3 + 2], az);
    }
}

__global__ void
k_nbody_cccl_fpemu_unp(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    using Unp = cuda::fp64emu_unpacked_mid;
    static_assert(sizeof(Unp) == sizeof(uint4));
    constexpr int TILE = 128;
    __shared__ uint4 sx[TILE], sy[TILE], sz[TILE], sm[TILE];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    Unp xi = (i < n) ? Unp(bodies[i].x) : Unp(0.0);
    Unp yi = (i < n) ? Unp(bodies[i].y) : Unp(0.0);
    Unp zi = (i < n) ? Unp(bodies[i].z) : Unp(0.0);
    Unp ax(0.0), ay(0.0), az(0.0);
    Unp eps2(1e-2);
    Unp one(1.0);

    for (int base = 0; base < n; base += TILE) {
        if (base + threadIdx.x < n) {
            BodyD bj = bodies[base + threadIdx.x];
            sx[threadIdx.x] = cuda::std::bit_cast<uint4>(Unp(bj.x));
            sy[threadIdx.x] = cuda::std::bit_cast<uint4>(Unp(bj.y));
            sz[threadIdx.x] = cuda::std::bit_cast<uint4>(Unp(bj.z));
            sm[threadIdx.x] = cuda::std::bit_cast<uint4>(Unp(bj.m));
        }
        __syncthreads();
        if (i < n) {
            int count = min(TILE, n - base);
            for (int k = 0; k < count; ++k) {
                Unp dx = cuda::std::bit_cast<Unp>(sx[k]) - xi;
                Unp dy = cuda::std::bit_cast<Unp>(sy[k]) - yi;
                Unp dz = cuda::std::bit_cast<Unp>(sz[k]) - zi;
                Unp r2 = mad(dx, dx, mad(dy, dy, mad(dz, dz, eps2)));
                Unp inv_r = one / sqrt(r2);
                Unp s = (inv_r * inv_r) * (inv_r * cuda::std::bit_cast<Unp>(sm[k]));
                ax = mad(dx, s, ax);
                ay = mad(dy, s, ay);
                az = mad(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        acc_out[i * 3 + 0] = static_cast<double>(ax);
        acc_out[i * 3 + 1] = static_cast<double>(ay);
        acc_out[i * 3 + 2] = static_cast<double>(az);
    }
}

__global__ void
k_nbody_cccl_fp32mp2(const BodyD* __restrict__ bodies, double* __restrict__ acc_out, int n) {
    using Mp2 = cuda::fp32mp2_mid;
    constexpr int TILE = 128;
    __shared__ Mp2 sx[TILE], sy[TILE], sz[TILE], sm[TILE];

    int i = blockIdx.x * blockDim.x + threadIdx.x;
    Mp2 xi = (i < n) ? Mp2(bodies[i].x) : Mp2(0.0f, 0.0f);
    Mp2 yi = (i < n) ? Mp2(bodies[i].y) : Mp2(0.0f, 0.0f);
    Mp2 zi = (i < n) ? Mp2(bodies[i].z) : Mp2(0.0f, 0.0f);
    Mp2 ax(0.0f, 0.0f), ay(0.0f, 0.0f), az(0.0f, 0.0f);
    Mp2 eps2(1e-2);

    for (int base = 0; base < n; base += TILE) {
        if (base + threadIdx.x < n) {
            BodyD bj = bodies[base + threadIdx.x];
            sx[threadIdx.x] = Mp2(bj.x);
            sy[threadIdx.x] = Mp2(bj.y);
            sz[threadIdx.x] = Mp2(bj.z);
            sm[threadIdx.x] = Mp2(bj.m);
        }
        __syncthreads();
        if (i < n) {
            int count = min(TILE, n - base);
            _Pragma("unroll 4")
            for (int k = 0; k < count; ++k) {
                Mp2 dx = sx[k] - xi;
                Mp2 dy = sy[k] - yi;
                Mp2 dz = sz[k] - zi;
                Mp2 r2 = fma(dx, dx, fma(dy, dy, fma(dz, dz, eps2)));
                Mp2 inv_r = rsqrt(r2);
                Mp2 s = (inv_r * inv_r) * (inv_r * sm[k]);
                ax = fma(dx, s, ax);
                ay = fma(dy, s, ay);
                az = fma(dz, s, az);
            }
        }
        __syncthreads();
    }
    if (i < n) {
        acc_out[i * 3 + 0] = static_cast<double>(ax);
        acc_out[i * 3 + 1] = static_cast<double>(ay);
        acc_out[i * 3 + 2] = static_cast<double>(az);
    }
}

}  // namespace fp64_emu::workloads
