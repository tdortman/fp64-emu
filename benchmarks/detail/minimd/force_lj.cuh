// SPDX-License-Identifier: LGPL-3.0-or-later
//
// Modified CUDA C++20 port derived from Mantevo miniMD (ref/force_lj.cpp).
// Modified by Tim Dortmann (2025-2026) for fp64-emu.
//
// Original upstream notice:
//   Copyright (2008) Sandia Corporation. Under the terms of Contract
//   DE-AC04-94AL85000 with Sandia Corporation, the U.S. Government retains
//   certain rights in this software. Licensed under the GNU Lesser General
//   Public License, version 3 or later (see LICENSES/LGPL-3.0-or-later.txt
//   and LICENSES/GPL-3.0-or-later.txt).

#pragma once

namespace fp64_emu::minimd {

template <typename P, bool EvFlag>
__device__ __forceinline__ void force_lj_one(
    int i,
    const Pos4* __restrict__ pos,
    double* fx,
    double* fy,
    double* fz,
    double* eng_out,
    double* vir_out,
    const int* numneigh,
    const int* neighbors,
    int n,
    double box_x,
    double box_y,
    double box_z,
    double half_box_x,
    double half_box_y,
    double half_box_z,
    double cutforcesq,
    double eps_val,
    double sigma6_val
) {
    using T = typename P::value;
    const T bx = P::lit(box_x);
    const T by = P::lit(box_y);
    const T bz = P::lit(box_z);
    const T half_bx = P::lit(half_box_x);
    const T half_by = P::lit(half_box_y);
    const T half_bz = P::lit(half_box_z);
    const T cutsq = P::lit(cutforcesq);
    const T eps = P::lit(eps_val);
    const T sigma6 = P::lit(sigma6_val);
    const T c48 = P::lit(48.0);
    const T c4 = P::lit(4.0);
    const T half = P::lit(0.5);
    const T one = P::lit(1.0);
    const T zero = P::lit(0.0);

    const Pos4 pi = ldg_pos4(&pos[i]);
    const T xi = P::lit(pi.x);
    const T yi = P::lit(pi.y);
    const T zi = P::lit(pi.z);
    T fxi = zero;
    T fyi = zero;
    T fzi = zero;
    T eng = zero;
    T vir = zero;

    const uint32_t mask = ((1u << kForceGroup) - 1u) << (threadIdx.x & (31 & ~(kForceGroup - 1)));
    const int lane = static_cast<int>(threadIdx.x & (kForceGroup - 1));
    const int nn = __ldg(&numneigh[i]);
    int j = (lane < nn) ? __ldg(&neighbors[neigh_index(lane, i, n)]) : 0;
    for (int jj = lane; jj < nn; jj += kForceGroup) {
        const int next_jj = jj + kForceGroup;
        const int j_next = (next_jj < nn) ? __ldg(&neighbors[neigh_index(next_jj, i, n)]) : 0;
        const Pos4 pj = ldg_pos4(&pos[j]);
        j = j_next;
        T delx = min_image<P>(P::sub(xi, P::lit(pj.x)), bx, half_bx);
        T dely = min_image<P>(P::sub(yi, P::lit(pj.y)), by, half_by);
        T delz = min_image<P>(P::sub(zi, P::lit(pj.z)), bz, half_bz);
        T rsq = P::fma(delx, delx, P::fma(dely, dely, P::sqr(delz)));
        if (P::lt(rsq, cutsq)) {
            T sr2 = P::rcp(rsq);
            T sr6 = P::mul(P::mul(P::mul(sr2, sr2), sr2), sigma6);
            T force = P::mul(P::mul(P::mul(c48, sr6), P::sub(sr6, half)), P::mul(sr2, eps));
            fxi = P::fma(delx, force, fxi);
            fyi = P::fma(dely, force, fyi);
            fzi = P::fma(delz, force, fzi);
            if constexpr (EvFlag) {
                eng = P::fma(P::mul(c4, sr6), P::mul(P::sub(sr6, one), eps), eng);
                vir = P::fma(rsq, force, vir);
            }
        }
    }

    _Pragma("unroll")
    for (int delta = kForceGroup / 2; delta > 0; delta >>= 1) {
        fxi = P::add(fxi, policies::shfl_down_val(mask, fxi, delta));
        fyi = P::add(fyi, policies::shfl_down_val(mask, fyi, delta));
        fzi = P::add(fzi, policies::shfl_down_val(mask, fzi, delta));
        if constexpr (EvFlag) {
            eng = P::add(eng, policies::shfl_down_val(mask, eng, delta));
            vir = P::add(vir, policies::shfl_down_val(mask, vir, delta));
        }
    }

    if (lane == 0) {
        fx[i] = P::to_double(fxi);
        fy[i] = P::to_double(fyi);
        fz[i] = P::to_double(fzi);
        if constexpr (EvFlag) {
            eng_out[i] = P::to_double(P::mul(half, eng));
            vir_out[i] = P::to_double(P::mul(half, vir));
        }
    }
}

template <typename P, bool EvFlag, bool GridStride = false>
__global__ void __launch_bounds__(kForceBlockSize, 12) k_force_lj(
    const Pos4* __restrict__ pos,
    double* fx,
    double* fy,
    double* fz,
    double* eng_out,
    double* vir_out,
    const int* numneigh,
    const int* neighbors,
    int n,
    int atom_begin,
    int atom_end,
    double box_x,
    double box_y,
    double box_z,
    double half_box_x,
    double half_box_y,
    double half_box_z,
    double cutforcesq,
    double eps_val,
    double sigma6_val
) {
    const int i0 =
        atom_begin + static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x) / kForceGroup;
    if constexpr (GridStride) {
        const int stride = static_cast<int>(gridDim.x * blockDim.x) / kForceGroup;
        for (int i = i0; i < atom_end; i += stride) {
            force_lj_one<P, EvFlag>(
                i,
                pos,
                fx,
                fy,
                fz,
                eng_out,
                vir_out,
                numneigh,
                neighbors,
                n,
                box_x,
                box_y,
                box_z,
                half_box_x,
                half_box_y,
                half_box_z,
                cutforcesq,
                eps_val,
                sigma6_val
            );
        }
    } else {
        if (i0 >= atom_end) return;
        force_lj_one<P, EvFlag>(
            i0,
            pos,
            fx,
            fy,
            fz,
            eng_out,
            vir_out,
            numneigh,
            neighbors,
            n,
            box_x,
            box_y,
            box_z,
            half_box_x,
            half_box_y,
            half_box_z,
            cutforcesq,
            eps_val,
            sigma6_val
        );
    }
}

}  // namespace fp64_emu::minimd
