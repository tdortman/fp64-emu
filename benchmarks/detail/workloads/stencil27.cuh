#pragma once

namespace fp64_emu::workloads {

// ============================================================================
// Workload 2: 2.5D Z-Streaming 27-Point 3D Stencil
// ============================================================================

__constant__ double c_st_d[28];
__constant__ int32_t c_st_b1[28];
__constant__ int32_t c_st_b0[28];
__constant__ tc::b_frag c_st_tc_b[7][32];

static constexpr int kZChunk = 32;
static constexpr int kZChunkBfp =
    20;  // 13 slabs x 128 XY tiles = 1,664 blocks (99.0% on 70 SMs x 4)

__global__ void k_stencil27_native_zstream(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz
) {
    constexpr int BX = 16, BY = 8;
    __shared__ double tile[3][BY + 2][BX + 2];

    int tx = threadIdx.x, ty = threadIdx.y;
    int tid = ty * BX + tx;
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (BY + 2) * (BX + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += BX * BY) {
            int lx = idx % (BX + 2), ly = idx / (BX + 2);
            tile[slot][ly][lx] =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2;
    int gx = base_x + tx + 1, gy = base_y + ty + 1;
    bool valid = (gx < nx - 1 && gy < ny - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid) {
            double acc = 0.0;
            int tap = 0;
            int slots[3] = {p0, p1, p2};
            _Pragma("unroll")
            for (int s : slots) {
                _Pragma("unroll")
                for (int dy = 0; dy < 3; ++dy) {
                    _Pragma("unroll")
                    for (int dx = 0; dx < 3; ++dx) {
                        acc = ::fma(tile[s][ty + dy][tx + dx], c_st_d[tap++], acc);
                    }
                }
            }
            out[gz * stride_z + gy * stride_y + gx] = acc;
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

static constexpr int kStencilMaxSpread = 5;

__device__ __forceinline__ void
bfp64_check_sample(double x, int32_t& lane_emax, int32_t& lane_emin, bool& lane_bad) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto raw_exp = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
    bool special = (raw_exp == 0x7FFu);
    bool subnormal = (raw_exp == 0u) && ((bits & 0x000FFFFFFFFFFFFFULL) != 0ULL);
    bool nonzero = (raw_exp != 0u) && !special;
    int32_t e = static_cast<int32_t>(raw_exp) - 1023;
    if (special || subnormal || (nonzero && ::abs(e) > 1000)) {
        lane_bad = true;
    } else if (nonzero) {
        lane_emax = max(lane_emax, e);
        lane_emin = min(lane_emin, e);
    }
}

__device__ __forceinline__ bool bfp64_fits_ex(double x, int32_t ex_slab, int max_spread) {
    auto bits = static_cast<uint64_t>(__double_as_longlong(x));
    auto raw_exp = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
    bool special = (raw_exp == 0x7FFu);
    bool subnormal = (raw_exp == 0u) && ((bits & 0x000FFFFFFFFFFFFFULL) != 0ULL);
    if (special || subnormal) return false;
    if (raw_exp == 0u) return true;
    int32_t e = static_cast<int32_t>(raw_exp) - 1023;
    return (e <= ex_slab - 1) && ((ex_slab - 1) - e <= max_spread);
}

__device__ __noinline__ void stencil27_ufp64_slice_fallback(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int gx0,
    int gx1,
    int gy,
    int gz,
    bool valid0,
    bool valid1
) {
    int stride_y = nx, stride_z = nx * ny;
    int row_base = gz * stride_z + gy * stride_y;
    auto eval_pt = [&](int gx) -> double {
        ufp64 acc = ufp64(0.0);
        int tap = 0;
        for (int dz = -1; dz <= 1; ++dz) {
            for (int dy = -1; dy <= 1; ++dy) {
                for (int dx = -1; dx <= 1; ++dx) {
                    double v = in[(gz + dz) * stride_z + (gy + dy) * stride_y + (gx + dx)];
                    acc = fma(ufp64(v), ufp64(c_st_d[tap++]), acc);
                }
            }
        }
        return static_cast<double>(acc);
    };
    if (valid0) out[row_base + gx0] = eval_pt(gx0);
    if (valid1) out[row_base + gx1] = eval_pt(gx1);
}

__global__ void k_stencil27_ufp64_zstream(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz
) {
    constexpr int BX = 16, BY = 8;
    __shared__ int2 tile_m[3][BY + 2][BX + 2];
    __shared__ float tile_e4[3][BY + 2][BX + 2];
    __shared__ int2 s_wm[27];
    __shared__ float s_we[27];

    int tx = threadIdx.x, ty = threadIdx.y;
    int tid = ty * BX + tx;
    if (tid < 27) {
        ufp64 w(c_st_d[tid]);
        s_wm[tid] =
            make_int2(static_cast<int32_t>(w.m), static_cast<int32_t>((w.m + 0x80000000LL) >> 32));
        s_we[tid] = w.exp;
    }
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (BY + 2) * (BX + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += BX * BY) {
            int lx = idx % (BX + 2), ly = idx / (BX + 2);
            ufp64 u(
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)]
            );
            tile_m[slot][ly][lx] = make_int2(
                static_cast<int32_t>(u.m), static_cast<int32_t>((u.m + 0x80000000LL) >> 32)
            );
            tile_e4[slot][ly][lx] = __fadd_rn(u.exp, 4.0f);
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2;
    int gx = base_x + tx + 1, gy = base_y + ty + 1;
    bool valid = (gx < nx - 1 && gy < ny - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid) {
            ufp64 acc = ufp64(0.0);
            auto eval_plane = [&](int s, int tap_base) {
                int tap = tap_base;
                _Pragma("unroll 1")
                for (int dy = 0; dy < 3; ++dy) {
                    _Pragma("unroll")
                    for (int dx = 0; dx < 3; ++dx) {
                        int2 vm = tile_m[s][ty + dy][tx + dx];
                        float ve4 = tile_e4[s][ty + dy][tx + dx];
                        int2 wm = s_wm[tap];
                        float we = s_we[tap];
                        acc = fma_presplit(vm.x, vm.y, ve4, wm.x, wm.y, we, acc);
                        ++tap;
                    }
                }
            };
            eval_plane(p0, 0);
            eval_plane(p1, 9);
            eval_plane(p2, 18);
            out[gz * stride_z + gy * stride_y + gx] = static_cast<double>(acc);
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

// Bit-exact warp-specialized dual-pipe 27-point Z-streaming stencil: 4 native FP64 warps + 4
// pre-split uFP64 warps per 32x8 CTA, unpacking each stencil input once per plane load.
__global__ void k_stencil27_ufp64_dual(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz
) {
    constexpr int BX = 32, BY = 8;
    constexpr int kNatRows = 4;
    constexpr int kEmuRows = BY - kNatRows;
    __shared__ double tile_d[3][kNatRows + 2][BX + 2];
    __shared__ int2 tile_m[3][kEmuRows + 2][BX + 2];
    __shared__ float tile_e4[3][kEmuRows + 2][BX + 2];
    __shared__ int2 s_wm[27];
    __shared__ float s_we[27];

    int tx = threadIdx.x, ty = threadIdx.y;
    int tid = ty * BX + tx;
    if (tid < 27) {
        ufp64 w(c_st_d[tid]);
        s_wm[tid] =
            make_int2(static_cast<int32_t>(w.m), static_cast<int32_t>((w.m + 0x80000000LL) >> 32));
        s_we[tid] = w.exp;
    }
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (BY + 2) * (BX + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += BX * BY) {
            int lx = idx % (BX + 2), ly = idx / (BX + 2);
            double val =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
            if (ly < kNatRows + 2) {
                tile_d[slot][ly][lx] = val;
            }
            if (ly >= kNatRows) {
                ufp64 u(val);
                int ely = ly - kNatRows;
                tile_m[slot][ely][lx] = make_int2(
                    static_cast<int32_t>(u.m), static_cast<int32_t>((u.m + 0x80000000LL) >> 32)
                );
                tile_e4[slot][ely][lx] = __fadd_rn(u.exp, 4.0f);
            }
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2;
    int gx = base_x + tx + 1, gy = base_y + ty + 1;
    bool valid = (gx < nx - 1 && gy < ny - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid) {
            if (ty < kNatRows) {
                double acc = 0.0;
                int tap = 0;
                int slots[3] = {p0, p1, p2};
                _Pragma("unroll")
                for (int s : slots) {
                    _Pragma("unroll")
                    for (int dy = 0; dy < 3; ++dy) {
                        _Pragma("unroll")
                        for (int dx = 0; dx < 3; ++dx) {
                            acc = ::fma(tile_d[s][ty + dy][tx + dx], c_st_d[tap++], acc);
                        }
                    }
                }
                out[gz * stride_z + gy * stride_y + gx] = acc;
            } else {
                int ey = ty - kNatRows;
                ufp64 acc = ufp64(0.0);
                auto eval_plane = [&](int s, int tap_base) {
                    int tap = tap_base;
                    _Pragma("unroll 1")
                    for (int dy = 0; dy < 3; ++dy) {
                        _Pragma("unroll")
                        for (int dx = 0; dx < 3; ++dx) {
                            int2 vm = tile_m[s][ey + dy][tx + dx];
                            float ve4 = tile_e4[s][ey + dy][tx + dx];
                            int2 wm = s_wm[tap];
                            float we = s_we[tap];
                            acc = fma_presplit(vm.x, vm.y, ve4, wm.x, wm.y, we, acc);
                            ++tap;
                        }
                    }
                };
                eval_plane(p0, 0);
                eval_plane(p1, 9);
                eval_plane(p2, 18);
                out[gz * stride_z + gy * stride_y + gx] = static_cast<double>(acc);
            }
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

// 2.5D Z-streaming BFP64 stencil: BX=64, BY=8 (256 threads, 4 blocks/SM = 32 warps/SM),
// 16-byte aligned LDG.128 + STS.128 plane loads, packed int2 LDS.128, 4-plane circular
// buffer with runtime exponent discovery (bfp64::warp_check) and uFP64 fallback.
__global__ __launch_bounds__(256, 4) void k_stencil27_bfp64_zstream(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz
) {
    constexpr int BX = 64, BY = 8, STRIDE_X = BX + 4;
    constexpr int PAIRS_X = (BX + 2) / 2;            // 33 double2 pairs per row
    constexpr int kPlanePairs = (BY + 2) * PAIRS_X;  // 10 * 33 = 330 <= 2 * 256
    union __align__(16) StencilTile {
        int2 bfp[4][BY + 2][STRIDE_X];
        double raw[4][BY + 2][STRIDE_X];
    };
    __shared__ StencilTile tile;
    __shared__ int32_t s_emax[3][8];
    __shared__ int32_t s_emin[3][8];
    __shared__ uint8_t s_bad[3][8];
    __shared__ uint8_t s_plane_bad[4][8];

    int tid = threadIdx.x;
    int ty = tid >> 5;
    int tx = tid & 31;
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunkBfp + 1;
    int z_end = min(z_start + kZChunkBfp, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    bool even_nx = ((nx & 1) == 0);

    int pref_xy0[2], pref_xy1[2], pref_tile[2];
    bool pref_fast[2];
    _Pragma("unroll")
    for (int iter = 0; iter < 2; ++iter) {
        int idx = tid + iter * 256;
        if (idx < kPlanePairs) {
            int ly = idx / PAIRS_X;
            int lp = idx - ly * PAIRS_X;
            int lx = lp * 2;
            int gy_in = min(base_y + ly, ny - 1);
            int gx_in = base_x + lx;
            pref_tile[iter] = ly * (STRIDE_X / 2) + lp;
            pref_fast[iter] = even_nx && (gx_in + 1 < nx);
            pref_xy0[iter] = gy_in * stride_y + min(gx_in, nx - 1);
            pref_xy1[iter] = gy_in * stride_y + min(gx_in + 1, nx - 1);
        } else {
            pref_tile[iter] = -1;
            pref_fast[iter] = false;
            pref_xy0[iter] = 0;
            pref_xy1[iter] = 0;
        }
    }

    auto quant_pair = [&](double2 v, int32_t ex) -> int4 {
        int64_t q0 = bfp64::from_double<58>(v.x, ex);
        int64_t q1 = bfp64::from_double<58>(v.y, ex);
        auto [a1, a0] = bfp64::split(q0);
        auto [b1, b0] = bfp64::split(q1);
        return make_int4(a1, a0, b1, b0);
    };

    auto load_raw = [&](int iz, double2 out_v[2]) {
        int z_off = iz * stride_z;
        _Pragma("unroll")
        for (int iter = 0; iter < 2; ++iter) {
            if (pref_fast[iter]) {
                out_v[iter] = *reinterpret_cast<const double2*>(&in[z_off + pref_xy0[iter]]);
            } else if (pref_tile[iter] >= 0) {
                out_v[iter] = make_double2(in[z_off + pref_xy0[iter]], in[z_off + pref_xy1[iter]]);
            } else {
                out_v[iter] = make_double2(0.0, 0.0);
            }
        }
    };

    // Prologue: stage initial 3 raw planes in the tile union, discover ex with bfp64::warp_check.
    const int init_z[3] = {z_start - 1, z_start, min(z_start + 1, nz - 1)};
    _Pragma("unroll")
    for (int s = 0; s < 3; ++s) {
        double2 v[2];
        load_raw(init_z[s], v);
        auto* raw_v2 = reinterpret_cast<double2*>(&tile.raw[s][0][0]);
        _Pragma("unroll")
        for (int iter = 0; iter < 2; ++iter) {
            if (pref_tile[iter] >= 0) raw_v2[pref_tile[iter]] = v[iter];
        }
        int32_t lemax = -2000, lemin = 2000;
        bool lbad = false;
        auto [e0, ok0] = bfp64::warp_check(v[0].x, kStencilMaxSpread);
        auto [e1, ok1] = bfp64::warp_check(v[0].y, kStencilMaxSpread);
        auto [e2, ok2] = bfp64::warp_check(v[1].x, kStencilMaxSpread);
        auto [e3, ok3] = bfp64::warp_check(v[1].y, kStencilMaxSpread);
        bfp64_check_sample(v[0].x, lemax, lemin, lbad);
        bfp64_check_sample(v[0].y, lemax, lemin, lbad);
        bfp64_check_sample(v[1].x, lemax, lemin, lbad);
        bfp64_check_sample(v[1].y, lemax, lemin, lbad);
        int32_t wemax = max(max(e0, e1), max(e2, e3));
        int32_t wemin = __reduce_min_sync(0xFFFFFFFFu, lemin);
        bool wbad = !(ok0 && ok1 && ok2 && ok3) || __any_sync(0xFFFFFFFFu, lbad);
        if (tx == 0) {
            s_emax[s][ty] = wemax;
            s_emin[s][ty] = wemin;
            s_bad[s][ty] = wbad ? 1 : 0;
        }
    }
    __syncthreads();

    int32_t p_emax[3], p_emin[3];
    bool p_ok[3];
    int32_t slab_emax = -2000;
    _Pragma("unroll")
    for (int s = 0; s < 3; ++s) {
        int32_t emax = -2000, emin = 2000;
        bool bad = false;
        _Pragma("unroll")
        for (int w = 0; w < 8; ++w) {
            emax = max(emax, s_emax[s][w]);
            emin = min(emin, s_emin[s][w]);
            bad |= (s_bad[s][w] != 0);
        }
        p_emax[s] = emax;
        p_emin[s] = emin;
        p_ok[s] =
            !bad && (emax == -2000 || (emax - emin <= kStencilMaxSpread && ::abs(emax) <= 1000));
        if (p_ok[s] && emax > -2000) slab_emax = max(slab_emax, emax);
    }
    int32_t ex = (slab_emax > -2000) ? (slab_emax + 1) : 0;

    _Pragma("unroll")
    for (int s = 0; s < 3; ++s) {
        bool valid_plane =
            p_ok[s] && (p_emax[s] == -2000 || (slab_emax > -2000 && p_emax[s] <= slab_emax &&
                                               slab_emax - p_emin[s] <= kStencilMaxSpread));
        if (tx == 0) s_plane_bad[s][ty] = valid_plane ? 0 : 1;
        if (valid_plane) {
            auto* raw_v2 = reinterpret_cast<const double2*>(&tile.raw[s][0][0]);
            auto* dst_v4 = reinterpret_cast<int4*>(&tile.bfp[s][0][0]);
            _Pragma("unroll")
            for (int pt : pref_tile) {
                if (pt >= 0) {
                    dst_v4[pt] = quant_pair(raw_v2[pt], ex);
                }
            }
        }
    }
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2, p3 = 3;
    int gx0 = base_x + tx * 2 + 1;
    int gx1 = gx0 + 1;
    int gy = base_y + ty + 1;
    bool valid_y = (gy < ny - 1);
    bool valid0 = valid_y && (gx0 < nx - 1);
    bool valid1 = valid_y && (gx1 < nx - 1);
    bool full_row_stg128 = even_nx && valid_y && (base_x + BX < nx - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        double2 pref[2] = {make_double2(0.0, 0.0), make_double2(0.0, 0.0)};
        int iz_next = gz + 2;
        bool next_bad = false;
        if (iz_next < nz) {
            load_raw(iz_next, pref);
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_tile[iter] >= 0) {
                    next_bad |= !bfp64_fits_ex(pref[iter].x, ex, kStencilMaxSpread) ||
                                !bfp64_fits_ex(pref[iter].y, ex, kStencilMaxSpread);
                }
            }
        }
        bool warp_next_bad = __any_sync(0xFFFFFFFFu, next_bad);
        if (tx == 0) s_plane_bad[p3][ty] = warp_next_bad ? 1 : 0;

        bool cur_bad = false;
        _Pragma("unroll")
        for (int w = 0; w < 8; ++w) {
            cur_bad |= (s_plane_bad[p0][w] | s_plane_bad[p1][w] | s_plane_bad[p2][w]) != 0;
        }

        if (!cur_bad) {
            if (valid_y) {
                bfp64::split_acc acc0, acc1;
                acc0.clear();
                acc1.clear();
                int tap = 0;
                int slots[3] = {p0, p1, p2};
                _Pragma("unroll")
                for (int s : slots) {
                    _Pragma("unroll")
                    for (int dy = 0; dy < 3; ++dy) {
                        const auto* row_v4 =
                            reinterpret_cast<const int4*>(&tile.bfp[s][ty + dy][0]);
                        int4 v0 = row_v4[tx];
                        int4 v1 = row_v4[tx + 1];

                        int32_t b1_0 = c_st_b1[tap], b0_0 = c_st_b0[tap];
                        acc0.mac_limbs(v0.x, v0.y, b1_0, b0_0);
                        acc1.mac_limbs(v0.z, v0.w, b1_0, b0_0);

                        int32_t b1_1 = c_st_b1[tap + 1], b0_1 = c_st_b0[tap + 1];
                        acc0.mac_limbs(v0.z, v0.w, b1_1, b0_1);
                        acc1.mac_limbs(v1.x, v1.y, b1_1, b0_1);

                        int32_t b1_2 = c_st_b1[tap + 2], b0_2 = c_st_b0[tap + 2];
                        acc0.mac_limbs(v1.x, v1.y, b1_2, b0_2);
                        acc1.mac_limbs(v1.z, v1.w, b1_2, b0_2);
                        tap += 3;
                    }
                }
                double out0 = bfp64::to_double<58>(acc0.finalize<58>(), ex);
                double out1 = bfp64::to_double<58>(acc1.finalize<58>(), ex);
                int row_base = gz * stride_z + gy * stride_y;
                if (full_row_stg128) {
                    double next_out0 = __shfl_down_sync(0xFFFFFFFFu, out0, 1);
                    if (tx == 0) out[row_base + base_x + 1] = out0;
                    if (tx < 31) {
                        reinterpret_cast<double2*>(&out[row_base + base_x + 2])[tx] =
                            make_double2(out1, next_out0);
                    } else {
                        out[row_base + base_x + BX] = out1;
                    }
                } else {
                    if (valid0) out[row_base + gx0] = out0;
                    if (valid1) out[row_base + gx1] = out1;
                }
            }
        } else if (valid_y) {
            stencil27_ufp64_slice_fallback(in, out, nx, ny, gx0, gx1, gy, gz, valid0, valid1);
        }

        if (iz_next < nz) {
            auto* dst_v4 = reinterpret_cast<int4*>(&tile.bfp[p3][0][0]);
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_tile[iter] >= 0) {
                    dst_v4[pref_tile[iter]] = quant_pair(pref[iter], ex);
                }
            }
        }

        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = p3;
        p3 = tmp;
    }
}

// Warp-specialised dual-pipe 3D stencil (320 threads = 10 warps, 64x10 tile, 3 blocks/SM = 30
// warps/SM, 832 blocks = 99.0% balance at kZChunk=32). Warps 0..7 run BFP64 on rows 0..7 with
// runtime exponent checking and uFP64 fallback; warps 8..9 run native FP64 on rows 8..9.
__global__ __launch_bounds__(320, 3) void k_stencil27_dualpipe(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz
) {
    constexpr int BX = 64, BY_BFP = 8, BY_NAT = 2, BY = BY_BFP + BY_NAT, STRIDE_X = BX + 4;
    constexpr int PAIRS_X = (BX + 2) / 2;
    constexpr int kPlanePairs = (BY + 2) * PAIRS_X;  // 12 * 33 = 396 <= 2 * 320
    union __align__(16) StencilBfpTile {
        int2 bfp[4][BY_BFP + 2][STRIDE_X];
        double raw[4][BY_BFP + 2][STRIDE_X];
    };
    __shared__ StencilBfpTile tile_bfp;
    __shared__ alignas(16) double tile_d[4][BY_NAT + 2][STRIDE_X];
    __shared__ int32_t s_emax[3][10];
    __shared__ int32_t s_emin[3][10];
    __shared__ uint8_t s_bad[3][10];
    __shared__ uint8_t s_plane_bad[4][10];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int tx = tid & 31;
    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);
    int stride_y = nx, stride_z = nx * ny;
    bool even_nx = ((nx & 1) == 0);

    int pref_xy0[2], pref_xy1[2], pref_ly[2], pref_lp[2];
    bool pref_fast[2];
    _Pragma("unroll")
    for (int iter = 0; iter < 2; ++iter) {
        int idx = tid + iter * 320;
        if (idx < kPlanePairs) {
            int ly = idx / PAIRS_X;
            int lp = idx - ly * PAIRS_X;
            int lx = lp * 2;
            int gy_in = min(base_y + ly, ny - 1);
            int gx_in = base_x + lx;
            pref_ly[iter] = ly;
            pref_lp[iter] = lp;
            pref_fast[iter] = even_nx && (gx_in + 1 < nx);
            pref_xy0[iter] = gy_in * stride_y + min(gx_in, nx - 1);
            pref_xy1[iter] = gy_in * stride_y + min(gx_in + 1, nx - 1);
        } else {
            pref_ly[iter] = -1;
            pref_lp[iter] = 0;
            pref_fast[iter] = false;
            pref_xy0[iter] = 0;
            pref_xy1[iter] = 0;
        }
    }

    auto quant_pair = [&](double2 v, int32_t ex) -> int4 {
        int64_t q0 = bfp64::from_double<58>(v.x, ex);
        int64_t q1 = bfp64::from_double<58>(v.y, ex);
        auto [a1, a0] = bfp64::split(q0);
        auto [b1, b0] = bfp64::split(q1);
        return make_int4(a1, a0, b1, b0);
    };

    auto store_pair = [&](int slot, int ly, int lp, double2 v, int32_t ex) {
        if (ly < BY_BFP + 2) {
            reinterpret_cast<int4*>(&tile_bfp.bfp[slot][ly][0])[lp] = quant_pair(v, ex);
        }
        if (ly >= BY_BFP) {
            reinterpret_cast<double2*>(&tile_d[slot][ly - BY_BFP][0])[lp] = v;
        }
    };

    auto load_raw = [&](int iz, double2 out_v[2]) {
        int z_off = iz * stride_z;
        _Pragma("unroll")
        for (int iter = 0; iter < 2; ++iter) {
            if (pref_fast[iter]) {
                out_v[iter] = *reinterpret_cast<const double2*>(&in[z_off + pref_xy0[iter]]);
            } else if (pref_ly[iter] >= 0) {
                out_v[iter] = make_double2(in[z_off + pref_xy0[iter]], in[z_off + pref_xy1[iter]]);
            } else {
                out_v[iter] = make_double2(0.0, 0.0);
            }
        }
    };

    const int init_z[3] = {z_start - 1, z_start, min(z_start + 1, nz - 1)};
    _Pragma("unroll")
    for (int s = 0; s < 3; ++s) {
        double2 v[2];
        load_raw(init_z[s], v);
        _Pragma("unroll")
        for (int iter = 0; iter < 2; ++iter) {
            if (pref_ly[iter] >= 0) {
                if (pref_ly[iter] < BY_BFP + 2) {
                    reinterpret_cast<double2*>(&tile_bfp.raw[s][pref_ly[iter]][0])[pref_lp[iter]] =
                        v[iter];
                }
                if (pref_ly[iter] >= BY_BFP) {
                    reinterpret_cast<double2*>(
                        &tile_d[s][pref_ly[iter] - BY_BFP][0]
                    )[pref_lp[iter]] = v[iter];
                }
            }
        }
        int32_t lemax = -2000, lemin = 2000;
        bool lbad = false;
        double c0x = (pref_ly[0] >= 0 && pref_ly[0] < BY_BFP + 2) ? v[0].x : 0.0;
        double c0y = (pref_ly[0] >= 0 && pref_ly[0] < BY_BFP + 2) ? v[0].y : 0.0;
        double c1x = (pref_ly[1] >= 0 && pref_ly[1] < BY_BFP + 2) ? v[1].x : 0.0;
        double c1y = (pref_ly[1] >= 0 && pref_ly[1] < BY_BFP + 2) ? v[1].y : 0.0;
        auto [e0, ok0] = bfp64::warp_check(c0x, kStencilMaxSpread);
        auto [e1, ok1] = bfp64::warp_check(c0y, kStencilMaxSpread);
        auto [e2, ok2] = bfp64::warp_check(c1x, kStencilMaxSpread);
        auto [e3, ok3] = bfp64::warp_check(c1y, kStencilMaxSpread);
        bfp64_check_sample(c0x, lemax, lemin, lbad);
        bfp64_check_sample(c0y, lemax, lemin, lbad);
        bfp64_check_sample(c1x, lemax, lemin, lbad);
        bfp64_check_sample(c1y, lemax, lemin, lbad);
        int32_t wemax = max(max(e0, e1), max(e2, e3));
        int32_t wemin = __reduce_min_sync(0xFFFFFFFFu, lemin);
        bool wbad = !(ok0 && ok1 && ok2 && ok3) || __any_sync(0xFFFFFFFFu, lbad);
        if (tx == 0) {
            s_emax[s][warp_id] = wemax;
            s_emin[s][warp_id] = wemin;
            s_bad[s][warp_id] = wbad ? 1 : 0;
        }
    }
    __syncthreads();

    int32_t p_emax[3], p_emin[3];
    bool p_ok[3];
    int32_t slab_emax = -2000;
    _Pragma("unroll")
    for (int s = 0; s < 3; ++s) {
        int32_t emax = -2000, emin = 2000;
        bool bad = false;
        _Pragma("unroll")
        for (int w = 0; w < 10; ++w) {
            emax = max(emax, s_emax[s][w]);
            emin = min(emin, s_emin[s][w]);
            bad |= (s_bad[s][w] != 0);
        }
        p_emax[s] = emax;
        p_emin[s] = emin;
        p_ok[s] =
            !bad && (emax == -2000 || (emax - emin <= kStencilMaxSpread && ::abs(emax) <= 1000));
        if (p_ok[s] && emax > -2000) slab_emax = max(slab_emax, emax);
    }
    int32_t ex = (slab_emax > -2000) ? (slab_emax + 1) : 0;

    _Pragma("unroll")
    for (int s = 0; s < 3; ++s) {
        bool valid_plane =
            p_ok[s] && (p_emax[s] == -2000 || (slab_emax > -2000 && p_emax[s] <= slab_emax &&
                                               slab_emax - p_emin[s] <= kStencilMaxSpread));
        if (tx == 0) s_plane_bad[s][warp_id] = valid_plane ? 0 : 1;
        if (valid_plane) {
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_ly[iter] >= 0 && pref_ly[iter] < BY_BFP + 2) {
                    double2 raw_val = reinterpret_cast<const double2*>(
                        &tile_bfp.raw[s][pref_ly[iter]][0]
                    )[pref_lp[iter]];
                    reinterpret_cast<int4*>(&tile_bfp.bfp[s][pref_ly[iter]][0])[pref_lp[iter]] =
                        quant_pair(raw_val, ex);
                }
            }
        }
    }
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2, p3 = 3;
    bool is_bfp = (warp_id < BY_BFP);
    int gx0 = base_x + tx * 2 + 1;
    int gx1 = gx0 + 1;
    int gy = base_y + warp_id + 1;
    bool valid_y = (gy < ny - 1);
    bool valid0 = valid_y && (gx0 < nx - 1);
    bool valid1 = valid_y && (gx1 < nx - 1);
    bool full_row_stg128 = even_nx && valid_y && (base_x + BX < nx - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        double2 pref[2] = {make_double2(0.0, 0.0), make_double2(0.0, 0.0)};
        int iz_next = gz + 2;
        bool next_bad = false;
        if (iz_next < nz) {
            load_raw(iz_next, pref);
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_ly[iter] >= 0 && pref_ly[iter] < BY_BFP + 2) {
                    next_bad |= !bfp64_fits_ex(pref[iter].x, ex, kStencilMaxSpread) ||
                                !bfp64_fits_ex(pref[iter].y, ex, kStencilMaxSpread);
                }
            }
        }
        bool warp_next_bad = __any_sync(0xFFFFFFFFu, next_bad);
        if (tx == 0) s_plane_bad[p3][warp_id] = warp_next_bad ? 1 : 0;

        if (valid_y) {
            int slots[3] = {p0, p1, p2};
            int row_base = gz * stride_z + gy * stride_y;
            double out0, out1;
            if (is_bfp) {
                bool cur_bad = false;
                _Pragma("unroll")
                for (int w = 0; w < 10; ++w) {
                    cur_bad |= (s_plane_bad[p0][w] | s_plane_bad[p1][w] | s_plane_bad[p2][w]) != 0;
                }
                if (cur_bad) {
                    stencil27_ufp64_slice_fallback(
                        in, out, nx, ny, gx0, gx1, gy, gz, valid0, valid1
                    );
                    goto after_store;
                }
                bfp64::split_acc acc0, acc1;
                acc0.clear();
                acc1.clear();
                int tap = 0;
                _Pragma("unroll")
                for (int s : slots) {
                    _Pragma("unroll")
                    for (int dy = 0; dy < 3; ++dy) {
                        const auto* row_v4 =
                            reinterpret_cast<const int4*>(&tile_bfp.bfp[s][warp_id + dy][0]);
                        int4 v0 = row_v4[tx];
                        int4 v1 = row_v4[tx + 1];

                        int32_t b1_0 = c_st_b1[tap], b0_0 = c_st_b0[tap];
                        acc0.mac_limbs(v0.x, v0.y, b1_0, b0_0);
                        acc1.mac_limbs(v0.z, v0.w, b1_0, b0_0);

                        int32_t b1_1 = c_st_b1[tap + 1], b0_1 = c_st_b0[tap + 1];
                        acc0.mac_limbs(v0.z, v0.w, b1_1, b0_1);
                        acc1.mac_limbs(v1.x, v1.y, b1_1, b0_1);

                        int32_t b1_2 = c_st_b1[tap + 2], b0_2 = c_st_b0[tap + 2];
                        acc0.mac_limbs(v1.x, v1.y, b1_2, b0_2);
                        acc1.mac_limbs(v1.z, v1.w, b1_2, b0_2);
                        tap += 3;
                    }
                }
                out0 = bfp64::to_double<58>(acc0.finalize<58>(), ex);
                out1 = bfp64::to_double<58>(acc1.finalize<58>(), ex);
            } else {
                int nat_row = warp_id - BY_BFP;
                double acc0 = 0.0, acc1 = 0.0;
                int tap = 0;
                _Pragma("unroll")
                for (int s : slots) {
                    _Pragma("unroll")
                    for (int dy = 0; dy < 3; ++dy) {
                        const auto* row_d2 =
                            reinterpret_cast<const double2*>(&tile_d[s][nat_row + dy][0]);
                        double2 v0 = row_d2[tx];
                        double2 v1 = row_d2[tx + 1];

                        double w0 = c_st_d[tap];
                        acc0 = ::fma(v0.x, w0, acc0);
                        acc1 = ::fma(v0.y, w0, acc1);

                        double w1 = c_st_d[tap + 1];
                        acc0 = ::fma(v0.y, w1, acc0);
                        acc1 = ::fma(v1.x, w1, acc1);

                        double w2 = c_st_d[tap + 2];
                        acc0 = ::fma(v1.x, w2, acc0);
                        acc1 = ::fma(v1.y, w2, acc1);
                        tap += 3;
                    }
                }
                out0 = acc0;
                out1 = acc1;
            }
            if (full_row_stg128) {
                double next_out0 = __shfl_down_sync(0xFFFFFFFFu, out0, 1);
                if (tx == 0) out[row_base + base_x + 1] = out0;
                if (tx < 31) {
                    reinterpret_cast<double2*>(&out[row_base + base_x + 2])[tx] =
                        make_double2(out1, next_out0);
                } else {
                    out[row_base + base_x + BX] = out1;
                }
            } else {
                if (valid0) out[row_base + gx0] = out0;
                if (valid1) out[row_base + gx1] = out1;
            }
        }
    after_store:

        if (iz_next < nz) {
            _Pragma("unroll")
            for (int iter = 0; iter < 2; ++iter) {
                if (pref_ly[iter] >= 0) {
                    store_pair(p3, pref_ly[iter], pref_lp[iter], pref[iter], ex);
                }
            }
        }

        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = p3;
        p3 = tmp;
    }
}

// 2.5D Z-streaming TC-FP64 stencil with direct LDS.U32 indexing and 4-lane epilogue.
__global__ void k_stencil27_tc_zstream(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz,
    int32_t ex
) {
    constexpr int TILE_X = 32;
    constexpr int TILE_Y = 4;
    constexpr int STRIDE_X = TILE_X + 4;
    __shared__ uint64_t tile_bal[3][TILE_Y + 2][STRIDE_X];
    __shared__ uint32_t smem_b0[7][32];
    __shared__ uint32_t smem_b1[7][32];

    int tid = threadIdx.x;
    int warp_id = tid >> 5;
    int lane = tid & 31;
    int base_x = blockIdx.x * TILE_X;
    int base_y = blockIdx.y * TILE_Y;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    _Pragma("unroll")
    for (int blk = warp_id; blk < 7; blk += 4) {
        tc::b_frag bf = c_st_tc_b[blk][lane];
        smem_b0[blk][lane] = bf.b0;
        smem_b1[blk][lane] = bf.b1;
    }

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (TILE_Y + 2) * (TILE_X + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += 128) {
            int ly = idx / (TILE_X + 2);
            int lx = idx - ly * (TILE_X + 2);
            double v =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
            tile_bal[slot][ly][lx] = tc::to_bal7(bfp64::from_double<tc::kFracBits>(v, ex));
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int g = lane >> 2;
    int ltid = lane & 3;
    int t_off = ltid >> 1;
    int word_hi = ltid & 1;

    int p0 = 0, p1 = 1, p2 = 2;
    int gy = base_y + warp_id + 1;
    bool valid_y = (gy < ny - 1);

    auto tap_word = [&](int p0_, int p1_, int p2_, int tap_idx, int col_off) -> uint32_t {
        if (tap_idx >= 27) return 0u;
        int dz = tap_idx / 9;
        int rem = tap_idx - dz * 9;
        int dy = rem / 3;
        int dx = rem - dy * 3;
        int s = (dz == 0) ? p0_ : ((dz == 1) ? p1_ : p2_);
        const auto* row = reinterpret_cast<const uint32_t*>(&tile_bal[s][warp_id + dy][0]);
        return row[(col_off + dx) * 2 + word_hi];
    };

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid_y) {
            tc::acc accA, accB;
            accA.clear();
            accB.clear();

            _Pragma("unroll")
            for (int blk = 0; blk < 7; ++blk) {
                int t0 = blk * 4 + t_off;
                int t2 = blk * 4 + 2 + t_off;
                tc::b_frag bf = {smem_b0[blk][lane], smem_b1[blk][lane]};
                accA.mma(
                    tap_word(p0, p1, p2, t0, g),
                    tap_word(p0, p1, p2, t0, g + 8),
                    tap_word(p0, p1, p2, t2, g),
                    tap_word(p0, p1, p2, t2, g + 8),
                    bf
                );
                accB.mma(
                    tap_word(p0, p1, p2, t0, g + 16),
                    tap_word(p0, p1, p2, t0, g + 24),
                    tap_word(p0, p1, p2, t2, g + 16),
                    tap_word(p0, p1, p2, t2, g + 24),
                    bf
                );
            }

            auto [rA0, rA1] = accA.finalize_pair(lane);
            auto [rB0, rB1] = accB.finalize_pair(lane);
            int64_t my_val = (ltid == 0) ? rA0 : ((ltid == 1) ? rA1 : ((ltid == 2) ? rB0 : rB1));
            int col_x = base_x + ltid * 8 + g + 1;
            if (col_x < nx - 1) {
                out[gz * stride_z + gy * stride_y + col_x] =
                    bfp64::to_double<tc::kFracBits>(my_val, ex);
            }
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

__global__ void k_stencil27_cccl_fpemu_unp(
    const double* __restrict__ in,
    double* __restrict__ out,
    int nx,
    int ny,
    int nz
) {
    using Unp = cuda::fp64emu_unpacked_mid;
    static_assert(sizeof(Unp) == sizeof(uint4));
    constexpr int BX = 16, BY = 8;
    __shared__ uint4 tile[3][BY + 2][BX + 2];
    __shared__ uint4 s_w[27];

    int tx = threadIdx.x, ty = threadIdx.y;
    int tid = ty * BX + tx;
    if (tid < 27) {
        s_w[tid] = cuda::std::bit_cast<uint4>(Unp(c_st_d[tid]));
    }

    int base_x = blockIdx.x * BX;
    int base_y = blockIdx.y * BY;
    int z_start = blockIdx.z * kZChunk + 1;
    int z_end = min(z_start + kZChunk, nz - 1);

    int stride_y = nx, stride_z = nx * ny;
    constexpr int kPlaneElems = (BY + 2) * (BX + 2);

    auto load_plane = [&](int slot, int iz) {
        for (int idx = tid; idx < kPlaneElems; idx += BX * BY) {
            int lx = idx % (BX + 2), ly = idx / (BX + 2);
            double v =
                in[iz * stride_z + min(base_y + ly, ny - 1) * stride_y + min(base_x + lx, nx - 1)];
            tile[slot][ly][lx] = cuda::std::bit_cast<uint4>(Unp(v));
        }
    };

    load_plane(0, z_start - 1);
    load_plane(1, z_start);
    __syncthreads();

    int p0 = 0, p1 = 1, p2 = 2;
    int gx = base_x + tx + 1, gy = base_y + ty + 1;
    bool valid = (gx < nx - 1 && gy < ny - 1);

    for (int gz = z_start; gz < z_end; ++gz) {
        load_plane(p2, gz + 1);
        __syncthreads();

        if (valid) {
            Unp acc(0.0);
            int tap = 0;
            int slots[3] = {p0, p1, p2};
            for (int s : slots) {
                _Pragma("unroll")
                for (int dy = 0; dy < 3; ++dy) {
                    _Pragma("unroll")
                    for (int dx = 0; dx < 3; ++dx) {
                        Unp v = cuda::std::bit_cast<Unp>(tile[s][ty + dy][tx + dx]);
                        Unp w = cuda::std::bit_cast<Unp>(s_w[tap++]);
                        acc = mad(v, w, acc);
                    }
                }
            }
            out[gz * stride_z + gy * stride_y + gx] = static_cast<double>(acc);
        }
        __syncthreads();
        int tmp = p0;
        p0 = p1;
        p1 = p2;
        p2 = tmp;
    }
}

}  // namespace fp64_emu::workloads
