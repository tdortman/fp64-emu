// SPDX-License-Identifier: LGPL-3.0-or-later
//
// Modified CUDA C++20 port derived from Mantevo miniMD (ref/force_eam.cpp).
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
__device__ __forceinline__ void force_eam_rho_one(
    int i,
    const Pos4* __restrict__ pos,
    Pos4* __restrict__ pos_fp,
    double* eng_out,
    const int* numneigh,
    const int* neighbors,
    const double* frho_spline,
    const Pos4* __restrict__ rhor_rho_spline,
    int n,
    double box_x,
    double box_y,
    double box_z,
    double half_box_x,
    double half_box_y,
    double half_box_z,
    double cutforcesq,
    double rdr,
    double rdrho,
    int nr,
    int nrho
) {
    using T = typename P::value;
    const T bx = P::lit(box_x);
    const T by = P::lit(box_y);
    const T bz = P::lit(box_z);
    const T half_bx = P::lit(half_box_x);
    const T half_by = P::lit(half_box_y);
    const T half_bz = P::lit(half_box_z);
    const T cutsq = P::lit(cutforcesq);
    const T rdr_t = P::lit(rdr);
    const T rdrho_t = P::lit(rdrho);
    const T one = P::lit(1.0);
    const T zero = P::lit(0.0);

    const Pos4 pi = ldg_pos4(&pos[i]);
    const T xi = P::lit(pi.x);
    const T yi = P::lit(pi.y);
    const T zi = P::lit(pi.z);
    T rhoi = zero;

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
            T p = P::fma(P::sqrt(rsq), rdr_t, one);
            int m = P::is_finite(p) ? P::to_int_trunc(p) : 1;
            m = max(1, min(m, nr - 1));
            p = P::min_val(P::sub(p, P::from_int(m)), one);
            const Pos4 sp = ldg_pos4(&rhor_rho_spline[m]);
            T v = P::fma(P::lit(sp.x), p, P::lit(sp.y));
            v = P::fma(v, p, P::lit(sp.z));
            v = P::fma(v, p, P::lit(sp.w));
            rhoi = P::add(rhoi, v);
        }
    }

    _Pragma("unroll")
    for (int delta = kForceGroup / 2; delta > 0; delta >>= 1) {
        rhoi = P::add(rhoi, policies::shfl_down_val(mask, rhoi, delta));
    }

    if (lane == 0) {
        T p = P::fma(rhoi, rdrho_t, one);
        int m = P::is_finite(p) ? P::to_int_trunc(p) : 1;
        m = max(1, min(m, nrho - 1));
        p = P::min_val(P::sub(p, P::from_int(m)), one);
        const double* fsp = &frho_spline[m * 7];
        T fpi = P::fma(P::fma(P::lit(fsp[0]), p, P::lit(fsp[1])), p, P::lit(fsp[2]));
        pos_fp[i] = make_pos4(pi.x, pi.y, pi.z, P::to_double(fpi));

        if constexpr (EvFlag) {
            T ev = P::fma(P::lit(fsp[3]), p, P::lit(fsp[4]));
            ev = P::fma(ev, p, P::lit(fsp[5]));
            ev = P::fma(ev, p, P::lit(fsp[6]));
            eng_out[i] = P::to_double(ev);
        }
    }
}

template <typename P, bool EvFlag, bool GridStride = false>
__global__ void __launch_bounds__(kForceBlockSize, 12) k_force_eam_rho(
    const Pos4* __restrict__ pos,
    Pos4* __restrict__ pos_fp,
    double* eng_out,
    const int* numneigh,
    const int* neighbors,
    const double* frho_spline,
    const Pos4* __restrict__ rhor_rho_spline,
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
    double rdr,
    double rdrho,
    int nr,
    int nrho
) {
    const int i0 =
        atom_begin + static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x) / kForceGroup;
    if constexpr (GridStride) {
        const int stride = static_cast<int>(gridDim.x * blockDim.x) / kForceGroup;
        for (int i = i0; i < atom_end; i += stride) {
            force_eam_rho_one<P, EvFlag>(
                i,
                pos,
                pos_fp,
                eng_out,
                numneigh,
                neighbors,
                frho_spline,
                rhor_rho_spline,
                n,
                box_x,
                box_y,
                box_z,
                half_box_x,
                half_box_y,
                half_box_z,
                cutforcesq,
                rdr,
                rdrho,
                nr,
                nrho
            );
        }
    } else {
        if (i0 >= atom_end) return;
        force_eam_rho_one<P, EvFlag>(
            i0,
            pos,
            pos_fp,
            eng_out,
            numneigh,
            neighbors,
            frho_spline,
            rhor_rho_spline,
            n,
            box_x,
            box_y,
            box_z,
            half_box_x,
            half_box_y,
            half_box_z,
            cutforcesq,
            rdr,
            rdrho,
            nr,
            nrho
        );
    }
}

template <typename P, bool EvFlag>
__device__ __forceinline__ void force_eam_force_one(
    int i,
    const Pos4* __restrict__ pos_fp,
    double* fx,
    double* fy,
    double* fz,
    double* eng_out,
    double* vir_out,
    const int* numneigh,
    const int* neighbors,
    const Pos4* __restrict__ eam_force_spline,
    int n,
    double box_x,
    double box_y,
    double box_z,
    double half_box_x,
    double half_box_y,
    double half_box_z,
    double cutforcesq,
    double rdr,
    int nr
) {
    using T = typename P::value;
    const T bx = P::lit(box_x);
    const T by = P::lit(box_y);
    const T bz = P::lit(box_z);
    const T half_bx = P::lit(half_box_x);
    const T half_by = P::lit(half_box_y);
    const T half_bz = P::lit(half_box_z);
    const T cutsq = P::lit(cutforcesq);
    const T rdr_t = P::lit(rdr);
    const T half = P::lit(0.5);
    const T one = P::lit(1.0);
    const T zero = P::lit(0.0);

    const Pos4 pi = ldg_pos4(&pos_fp[i]);
    const T xi = P::lit(pi.x);
    const T yi = P::lit(pi.y);
    const T zi = P::lit(pi.z);
    const T fpi = P::lit(pi.w);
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
        const Pos4 pj = ldg_pos4(&pos_fp[j]);
        j = j_next;
        T delx = min_image<P>(P::sub(xi, P::lit(pj.x)), bx, half_bx);
        T dely = min_image<P>(P::sub(yi, P::lit(pj.y)), by, half_by);
        T delz = min_image<P>(P::sub(zi, P::lit(pj.z)), bz, half_bz);
        T rsq = P::fma(delx, delx, P::fma(dely, dely, P::sqr(delz)));
        if (P::lt(rsq, cutsq)) {
            T r = P::sqrt(rsq);
            T p = P::fma(r, rdr_t, one);
            T recip = P::rcp(r);
            int m = P::is_finite(p) ? P::to_int_trunc(p) : 1;
            m = max(1, min(m, nr - 1));
            p = P::min_val(P::sub(p, P::from_int(m)), one);

            const Pos4* esp = &eam_force_spline[m * 3];
            const Pos4 s2 = ldg_pos4(&esp[2]);
            T z2 = P::fma(P::lit(s2.x), p, P::lit(s2.y));
            z2 = P::fma(z2, p, P::lit(s2.z));
            z2 = P::fma(z2, p, P::lit(s2.w));
            T phi = P::mul(z2, recip);

            const Pos4 s1 = ldg_pos4(&esp[1]);
            T z2p = P::fma(P::fma(P::lit(s1.x), p, P::lit(s1.y)), p, P::lit(s1.z));
            T phip = P::sub(P::mul(z2p, recip), P::mul(phi, recip));

            const Pos4 s0 = ldg_pos4(&esp[0]);
            T rhoip = P::fma(P::fma(P::lit(s0.x), p, P::lit(s0.y)), p, P::lit(s0.z));
            T psip = P::fma(P::add(fpi, P::lit(pj.w)), rhoip, phip);
            T fpair = P::mul(P::neg(psip), recip);

            fxi = P::fma(delx, fpair, fxi);
            fyi = P::fma(dely, fpair, fyi);
            fzi = P::fma(delz, fpair, fzi);
            if constexpr (EvFlag) {
                eng = P::add(eng, phi);
                vir = P::fma(rsq, fpair, vir);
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
            eng_out[i] = P::to_double(P::fma(half, eng, P::lit(eng_out[i])));
            vir_out[i] = P::to_double(P::mul(half, vir));
        }
    }
}

template <typename P, bool EvFlag, bool GridStride = false>
__global__ void __launch_bounds__(kForceBlockSize, 12) k_force_eam_force(
    const Pos4* __restrict__ pos_fp,
    double* fx,
    double* fy,
    double* fz,
    double* eng_out,
    double* vir_out,
    const int* numneigh,
    const int* neighbors,
    const Pos4* __restrict__ eam_force_spline,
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
    double rdr,
    int nr
) {
    const int i0 =
        atom_begin + static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x) / kForceGroup;
    if constexpr (GridStride) {
        const int stride = static_cast<int>(gridDim.x * blockDim.x) / kForceGroup;
        for (int i = i0; i < atom_end; i += stride) {
            force_eam_force_one<P, EvFlag>(
                i,
                pos_fp,
                fx,
                fy,
                fz,
                eng_out,
                vir_out,
                numneigh,
                neighbors,
                eam_force_spline,
                n,
                box_x,
                box_y,
                box_z,
                half_box_x,
                half_box_y,
                half_box_z,
                cutforcesq,
                rdr,
                nr
            );
        }
    } else {
        if (i0 >= atom_end) return;
        force_eam_force_one<P, EvFlag>(
            i0,
            pos_fp,
            fx,
            fy,
            fz,
            eng_out,
            vir_out,
            numneigh,
            neighbors,
            eam_force_spline,
            n,
            box_x,
            box_y,
            box_z,
            half_box_x,
            half_box_y,
            half_box_z,
            cutforcesq,
            rdr,
            nr
        );
    }
}

template <typename P, bool EvFlag>
inline void compute_forces(MiniMdDeviceState& st, cuda::stream_ref stream) {
    const auto& c = st.cfg;
    const auto launch_cfg = cuda::distribute<kForceBlockSize>(c.natoms * kForceGroup);
    if (c.style == Style::LJ) {
        cuda::launch(
            stream,
            launch_cfg,
            k_force_lj<P, EvFlag>,
            st.d_pos.data(),
            st.d_fx.data(),
            st.d_fy.data(),
            st.d_fz.data(),
            st.d_eng.data(),
            st.d_vir.data(),
            st.d_numneigh.data(),
            st.d_neighbors.data(),
            c.natoms,
            0,
            c.natoms,
            c.box_x,
            c.box_y,
            c.box_z,
            c.half_box_x,
            c.half_box_y,
            c.half_box_z,
            c.cutforcesq,
            c.lj_eps,
            c.lj_sigma6
        );
    } else {
        cuda::launch(
            stream,
            launch_cfg,
            k_force_eam_rho<P, EvFlag>,
            st.d_pos.data(),
            st.d_pos_fp.data(),
            st.d_eng.data(),
            st.d_numneigh.data(),
            st.d_neighbors.data(),
            st.d_frho_spline.data(),
            st.d_rhor_rho_spline.data(),
            c.natoms,
            0,
            c.natoms,
            c.box_x,
            c.box_y,
            c.box_z,
            c.half_box_x,
            c.half_box_y,
            c.half_box_z,
            c.cutforcesq,
            c.rdr,
            c.rdrho,
            c.nr,
            c.nrho
        );
        cuda::launch(
            stream,
            launch_cfg,
            k_force_eam_force<P, EvFlag>,
            st.d_pos_fp.data(),
            st.d_fx.data(),
            st.d_fy.data(),
            st.d_fz.data(),
            st.d_eng.data(),
            st.d_vir.data(),
            st.d_numneigh.data(),
            st.d_neighbors.data(),
            st.d_eam_force_spline.data(),
            c.natoms,
            0,
            c.natoms,
            c.box_x,
            c.box_y,
            c.box_z,
            c.half_box_x,
            c.half_box_y,
            c.half_box_z,
            c.cutforcesq,
            c.rdr,
            c.nr
        );
    }
}

template <bool EvFlag>
inline void
compute_forces_dualpipe(MiniMdDeviceState& st, dual_pipe::runner& runner, cuda::stream_ref stream) {
    using Nat = policies::Native;
    using Emu = policies::Unpacked<ufp64>;
    const auto& c = st.cfg;
    constexpr int kAtomsPerCta = kForceBlockSize / kForceGroup;
    // Partition each SM's 12 CTA slots (24 warps/SM) into disjoint Native + uFP64 budgets
    // (<=5 Nat + <=8 Emu). When work fits in one co-resident wave, launch exact work CTAs with
    // GridStride=false; otherwise cap both grids so neither stream can saturate all SMs and block
    // the other.
    const int sms = runner.multiprocessor_count();
    const int max_nat_1w = sms * 5;
    const int cap_nat_gs = sms * 4;
    const int cap_emu_gs = sms * 8;
    if (c.style == Style::LJ) {
        const int split = dualpipe_split(c.natoms, 36, kAtomsPerCta);
        const int nat_work = (split * kForceGroup + kForceBlockSize - 1) / kForceBlockSize;
        const int emu_work =
            ((c.natoms - split) * kForceGroup + kForceBlockSize - 1) / kForceBlockSize;
        runner.launch_split(
            stream,
            [&](cuda::stream_ref s) {
                if (split > 0) {
                    auto launch_nat = [&](auto kernel, int ctas) {
                        cuda::launch(
                            s,
                            cuda::make_config(
                                cuda::grid_dims(ctas), cuda::block_dims<kForceBlockSize>()
                            ),
                            kernel,
                            st.d_pos.data(),
                            st.d_fx.data(),
                            st.d_fy.data(),
                            st.d_fz.data(),
                            st.d_eng.data(),
                            st.d_vir.data(),
                            st.d_numneigh.data(),
                            st.d_neighbors.data(),
                            c.natoms,
                            0,
                            split,
                            c.box_x,
                            c.box_y,
                            c.box_z,
                            c.half_box_x,
                            c.half_box_y,
                            c.half_box_z,
                            c.cutforcesq,
                            c.lj_eps,
                            c.lj_sigma6
                        );
                    };
                    if (nat_work <= max_nat_1w) {
                        launch_nat(k_force_lj<Nat, EvFlag, false>, nat_work);
                    } else {
                        launch_nat(k_force_lj<Nat, EvFlag, true>, cap_nat_gs);
                    }
                }
            },
            [&](cuda::stream_ref s) {
                if (split < c.natoms) {
                    auto launch_emu = [&](auto kernel, int ctas) {
                        cuda::launch(
                            s,
                            cuda::make_config(
                                cuda::grid_dims(ctas), cuda::block_dims<kForceBlockSize>()
                            ),
                            kernel,
                            st.d_pos.data(),
                            st.d_fx.data(),
                            st.d_fy.data(),
                            st.d_fz.data(),
                            st.d_eng.data(),
                            st.d_vir.data(),
                            st.d_numneigh.data(),
                            st.d_neighbors.data(),
                            c.natoms,
                            split,
                            c.natoms,
                            c.box_x,
                            c.box_y,
                            c.box_z,
                            c.half_box_x,
                            c.half_box_y,
                            c.half_box_z,
                            c.cutforcesq,
                            c.lj_eps,
                            c.lj_sigma6
                        );
                    };
                    if (emu_work <= cap_emu_gs) {
                        launch_emu(k_force_lj<Emu, EvFlag, false>, emu_work);
                    } else {
                        launch_emu(k_force_lj<Emu, EvFlag, true>, cap_emu_gs);
                    }
                }
            }
        );
    } else {
        const int split_rho = dualpipe_split(c.natoms, 37, kAtomsPerCta);
        const int nat_rho_work = (split_rho * kForceGroup + kForceBlockSize - 1) / kForceBlockSize;
        const int emu_rho_work =
            ((c.natoms - split_rho) * kForceGroup + kForceBlockSize - 1) / kForceBlockSize;
        runner.launch_split(
            stream,
            [&](cuda::stream_ref s) {
                if (split_rho > 0) {
                    auto launch_nat = [&](auto kernel, int ctas) {
                        cuda::launch(
                            s,
                            cuda::make_config(
                                cuda::grid_dims(ctas), cuda::block_dims<kForceBlockSize>()
                            ),
                            kernel,
                            st.d_pos.data(),
                            st.d_pos_fp.data(),
                            st.d_eng.data(),
                            st.d_numneigh.data(),
                            st.d_neighbors.data(),
                            st.d_frho_spline.data(),
                            st.d_rhor_rho_spline.data(),
                            c.natoms,
                            0,
                            split_rho,
                            c.box_x,
                            c.box_y,
                            c.box_z,
                            c.half_box_x,
                            c.half_box_y,
                            c.half_box_z,
                            c.cutforcesq,
                            c.rdr,
                            c.rdrho,
                            c.nr,
                            c.nrho
                        );
                    };
                    if (nat_rho_work <= max_nat_1w) {
                        launch_nat(k_force_eam_rho<Nat, EvFlag, false>, nat_rho_work);
                    } else {
                        launch_nat(k_force_eam_rho<Nat, EvFlag, true>, cap_nat_gs);
                    }
                }
            },
            [&](cuda::stream_ref s) {
                if (split_rho < c.natoms) {
                    auto launch_emu = [&](auto kernel, int ctas) {
                        cuda::launch(
                            s,
                            cuda::make_config(
                                cuda::grid_dims(ctas), cuda::block_dims<kForceBlockSize>()
                            ),
                            kernel,
                            st.d_pos.data(),
                            st.d_pos_fp.data(),
                            st.d_eng.data(),
                            st.d_numneigh.data(),
                            st.d_neighbors.data(),
                            st.d_frho_spline.data(),
                            st.d_rhor_rho_spline.data(),
                            c.natoms,
                            split_rho,
                            c.natoms,
                            c.box_x,
                            c.box_y,
                            c.box_z,
                            c.half_box_x,
                            c.half_box_y,
                            c.half_box_z,
                            c.cutforcesq,
                            c.rdr,
                            c.rdrho,
                            c.nr,
                            c.nrho
                        );
                    };
                    if (emu_rho_work <= cap_emu_gs) {
                        launch_emu(k_force_eam_rho<Emu, EvFlag, false>, emu_rho_work);
                    } else {
                        launch_emu(k_force_eam_rho<Emu, EvFlag, true>, cap_emu_gs);
                    }
                }
            }
        );
        const int split_frc = dualpipe_split(c.natoms, 41, kAtomsPerCta);
        const int nat_frc_work = (split_frc * kForceGroup + kForceBlockSize - 1) / kForceBlockSize;
        const int emu_frc_work =
            ((c.natoms - split_frc) * kForceGroup + kForceBlockSize - 1) / kForceBlockSize;
        runner.launch_split(
            stream,
            [&](cuda::stream_ref s) {
                if (split_frc > 0) {
                    auto launch_nat = [&](auto kernel, int ctas) {
                        cuda::launch(
                            s,
                            cuda::make_config(
                                cuda::grid_dims(ctas), cuda::block_dims<kForceBlockSize>()
                            ),
                            kernel,
                            st.d_pos_fp.data(),
                            st.d_fx.data(),
                            st.d_fy.data(),
                            st.d_fz.data(),
                            st.d_eng.data(),
                            st.d_vir.data(),
                            st.d_numneigh.data(),
                            st.d_neighbors.data(),
                            st.d_eam_force_spline.data(),
                            c.natoms,
                            0,
                            split_frc,
                            c.box_x,
                            c.box_y,
                            c.box_z,
                            c.half_box_x,
                            c.half_box_y,
                            c.half_box_z,
                            c.cutforcesq,
                            c.rdr,
                            c.nr
                        );
                    };
                    if (nat_frc_work <= max_nat_1w) {
                        launch_nat(k_force_eam_force<Nat, EvFlag, false>, nat_frc_work);
                    } else {
                        launch_nat(k_force_eam_force<Nat, EvFlag, true>, cap_nat_gs);
                    }
                }
            },
            [&](cuda::stream_ref s) {
                if (split_frc < c.natoms) {
                    auto launch_emu = [&](auto kernel, int ctas) {
                        cuda::launch(
                            s,
                            cuda::make_config(
                                cuda::grid_dims(ctas), cuda::block_dims<kForceBlockSize>()
                            ),
                            kernel,
                            st.d_pos_fp.data(),
                            st.d_fx.data(),
                            st.d_fy.data(),
                            st.d_fz.data(),
                            st.d_eng.data(),
                            st.d_vir.data(),
                            st.d_numneigh.data(),
                            st.d_neighbors.data(),
                            st.d_eam_force_spline.data(),
                            c.natoms,
                            split_frc,
                            c.natoms,
                            c.box_x,
                            c.box_y,
                            c.box_z,
                            c.half_box_x,
                            c.half_box_y,
                            c.half_box_z,
                            c.cutforcesq,
                            c.rdr,
                            c.nr
                        );
                    };
                    if (emu_frc_work <= cap_emu_gs) {
                        launch_emu(k_force_eam_force<Emu, EvFlag, false>, emu_frc_work);
                    } else {
                        launch_emu(k_force_eam_force<Emu, EvFlag, true>, cap_emu_gs);
                    }
                }
            }
        );
    }
}

inline void run_minimd_step0_dualpipe(
    MiniMdDeviceState& st,
    dual_pipe::runner& runner,
    cuda::stream_ref stream
) {
    using Nat = policies::Native;
    rebuild_neighbors_dualpipe(st, runner, stream);
    compute_forces_dualpipe<true>(st, runner, stream);
    cuda::launch(
        stream,
        cuda::distribute<kBlockSize>(st.cfg.natoms),
        k_compute_ke<Nat>,
        st.d_vx.data(),
        st.d_vy.data(),
        st.d_vz.data(),
        st.d_ke.data(),
        st.cfg.natoms,
        st.cfg.mass
    );
}

inline void run_minimd_steps_dualpipe(
    MiniMdDeviceState& st,
    dual_pipe::runner& runner,
    cuda::stream_ref stream,
    int nsteps
) {
    using Nat = policies::Native;
    const auto& c = st.cfg;
    const auto launch_cfg = cuda::distribute<kBlockSize>(c.natoms);
    rebuild_neighbors_dualpipe(st, runner, stream);
    compute_forces_dualpipe<false>(st, runner, stream);

    for (int step = 0; step < nsteps; ++step) {
        cuda::launch(
            stream,
            launch_cfg,
            k_initial_integrate<Nat>,
            st.d_x.data(),
            st.d_y.data(),
            st.d_z.data(),
            st.d_pos.data(),
            st.d_vx.data(),
            st.d_vy.data(),
            st.d_vz.data(),
            st.d_fx.data(),
            st.d_fy.data(),
            st.d_fz.data(),
            c.natoms,
            c.dtforce,
            c.dt,
            c.box_x,
            c.box_y,
            c.box_z
        );
        if ((step + 1) % c.reneigh_every == 0) {
            rebuild_neighbors_dualpipe(st, runner, stream);
        }
        if (step == nsteps - 1) {
            compute_forces_dualpipe<true>(st, runner, stream);
        } else {
            compute_forces_dualpipe<false>(st, runner, stream);
        }
        cuda::launch(
            stream,
            launch_cfg,
            k_final_integrate<Nat>,
            st.d_vx.data(),
            st.d_vy.data(),
            st.d_vz.data(),
            st.d_fx.data(),
            st.d_fy.data(),
            st.d_fz.data(),
            c.natoms,
            c.dtforce
        );
    }

    cuda::launch(
        stream,
        launch_cfg,
        k_compute_ke<Nat>,
        st.d_vx.data(),
        st.d_vy.data(),
        st.d_vz.data(),
        st.d_ke.data(),
        c.natoms,
        c.mass
    );
}

template <typename P>
inline void run_minimd_step0(MiniMdDeviceState& st, cuda::stream_ref stream) {
    rebuild_neighbors<P>(st, stream);
    compute_forces<P, true>(st, stream);
    cuda::launch(
        stream,
        cuda::distribute<kBlockSize>(st.cfg.natoms),
        k_compute_ke<P>,
        st.d_vx.data(),
        st.d_vy.data(),
        st.d_vz.data(),
        st.d_ke.data(),
        st.cfg.natoms,
        st.cfg.mass
    );
}

template <typename P>
inline void run_minimd_steps(MiniMdDeviceState& st, cuda::stream_ref stream, int nsteps) {
    const auto& c = st.cfg;
    const auto launch_cfg = cuda::distribute<kBlockSize>(c.natoms);
    rebuild_neighbors<P>(st, stream);
    compute_forces<P, false>(st, stream);

    for (int step = 0; step < nsteps; ++step) {
        cuda::launch(
            stream,
            launch_cfg,
            k_initial_integrate<P>,
            st.d_x.data(),
            st.d_y.data(),
            st.d_z.data(),
            st.d_pos.data(),
            st.d_vx.data(),
            st.d_vy.data(),
            st.d_vz.data(),
            st.d_fx.data(),
            st.d_fy.data(),
            st.d_fz.data(),
            c.natoms,
            c.dtforce,
            c.dt,
            c.box_x,
            c.box_y,
            c.box_z
        );
        if ((step + 1) % c.reneigh_every == 0) {
            rebuild_neighbors<P>(st, stream);
        }
        if (step == nsteps - 1) {
            compute_forces<P, true>(st, stream);
        } else {
            compute_forces<P, false>(st, stream);
        }
        cuda::launch(
            stream,
            launch_cfg,
            k_final_integrate<P>,
            st.d_vx.data(),
            st.d_vy.data(),
            st.d_vz.data(),
            st.d_fx.data(),
            st.d_fy.data(),
            st.d_fz.data(),
            c.natoms,
            c.dtforce
        );
    }

    cuda::launch(
        stream,
        launch_cfg,
        k_compute_ke<P>,
        st.d_vx.data(),
        st.d_vy.data(),
        st.d_vz.data(),
        st.d_ke.data(),
        c.natoms,
        c.mass
    );
}

}  // namespace fp64_emu::minimd
