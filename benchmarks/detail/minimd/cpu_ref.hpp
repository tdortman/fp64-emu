// SPDX-License-Identifier: LGPL-3.0-or-later
//
// Modified OpenMP CPU port derived from Mantevo miniMD (ref/setup.cpp, ref/force_lj.cpp,
// ref/force_eam.cpp, ref/thermo.cpp). Modified by Tim Dortmann (2025-2026) for fp64-emu.
//
// Original upstream notice:
//   Copyright (2008) Sandia Corporation. Under the terms of Contract
//   DE-AC04-94AL85000 with Sandia Corporation, the U.S. Government retains
//   certain rights in this software. Licensed under the GNU Lesser General
//   Public License, version 3 or later (see LICENSES/LGPL-3.0-or-later.txt
//   and LICENSES/GPL-3.0-or-later.txt).

#pragma once

namespace minimd_cpu {

constexpr int kMaxNeigh = 128;
enum class Style { LJ, EAM };

struct Config {
    Style style = Style::LJ;
    int nx = 20, ny = 20, nz = 20;
    int natoms = 0;
    double rho = 0.0, t_init = 0.0, dt = 0.0;
    double cutforce = 0.0, cutforcesq = 0.0, skin = 0.0, cutneigh = 0.0, cutneighsq = 0.0;
    int reneigh_every = 20, nsteps = 100;
    double mass = 1.0, mvv2e = 1.0, dof_boltz = 1.0;
    double t_scale = 1.0, p_scale = 1.0, e_scale = 1.0, dtforce = 0.0;
    double box_x = 0.0, box_y = 0.0, box_z = 0.0;
    int nbinx = 1, nbiny = 1, nbinz = 1, nbins = 1;
    double lj_eps = 1.0, lj_sigma6 = 1.0;
    int nrho = 0, nr = 0;
    double rdrho = 0.0, rdr = 0.0;
};

struct EamTables {
    double mass = 0.0, cut = 0.0;
    int nrho = 0, nr = 0;
    double rdrho = 0.0, rdr = 0.0;
    std::vector<double> frho_spline, rhor_spline, z2r_spline;
};

struct Thermo {
    double temp = 0.0, pot_eng_mmd = 0.0, pressure = 0.0, tot_eng_per_atom = 0.0;
};

double pm_random(int* idum) {
    constexpr int kIA = 16807, kIM = 2147483647, kIQ = 127773, kIR = 2836;
    constexpr double kAM = 1.0 / kIM;
    int k = (*idum) / kIQ;
    *idum = kIA * (*idum - k * kIQ) - kIR * k;
    if (*idum < 0) *idum += kIM;
    return kAM * (*idum);
}

void eam_interpolate(
    int n,
    double delta,
    const std::vector<double>& f,
    std::vector<double>& spline
) {
    spline.assign(static_cast<std::size_t>(n + 1) * 7, 0.0);
    for (int m = 1; m <= n; ++m) spline[m * 7 + 6] = f[m];
    spline[1 * 7 + 5] = spline[2 * 7 + 6] - spline[1 * 7 + 6];
    spline[2 * 7 + 5] = 0.5 * (spline[3 * 7 + 6] - spline[1 * 7 + 6]);
    spline[(n - 1) * 7 + 5] = 0.5 * (spline[n * 7 + 6] - spline[(n - 2) * 7 + 6]);
    spline[n * 7 + 5] = spline[n * 7 + 6] - spline[(n - 1) * 7 + 6];
    for (int m = 3; m <= n - 2; ++m) {
        spline[m * 7 + 5] = ((spline[(m - 2) * 7 + 6] - spline[(m + 2) * 7 + 6]) +
                             8.0 * (spline[(m + 1) * 7 + 6] - spline[(m - 1) * 7 + 6])) /
                            12.0;
    }
    for (int m = 1; m <= n - 1; ++m) {
        spline[m * 7 + 4] = 3.0 * (spline[(m + 1) * 7 + 6] - spline[m * 7 + 6]) -
                            2.0 * spline[m * 7 + 5] - spline[(m + 1) * 7 + 5];
        spline[m * 7 + 3] = spline[m * 7 + 5] + spline[(m + 1) * 7 + 5] -
                            2.0 * (spline[(m + 1) * 7 + 6] - spline[m * 7 + 6]);
    }
    spline[n * 7 + 4] = 0.0;
    spline[n * 7 + 3] = 0.0;
    for (int m = 1; m <= n; ++m) {
        spline[m * 7 + 2] = spline[m * 7 + 5] / delta;
        spline[m * 7 + 1] = 2.0 * spline[m * 7 + 4] / delta;
        spline[m * 7 + 0] = 3.0 * spline[m * 7 + 3] / delta;
    }
}

std::filesystem::path find_cu_u6_path() {
    const std::vector<std::filesystem::path> candidates = {
        "benchmarks/data/Cu_u6.eam",
        "../benchmarks/data/Cu_u6.eam",
#ifdef MINIMD_DATA_DIR
        std::filesystem::path(MINIMD_DATA_DIR) / "Cu_u6.eam",
#endif
    };
    for (const auto& p : candidates) {
        if (std::filesystem::exists(p)) return p;
    }
    throw std::runtime_error("could not locate Cu_u6.eam");
}

EamTables load_cu_u6_eam() {
    const auto path = find_cu_u6_path();
    std::ifstream in(path);
    if (!in) throw std::runtime_error("failed to open " + path.string());
    std::string line;
    std::getline(in, line);
    std::getline(in, line);
    int z_num = 0;
    double mass = 0.0;
    std::istringstream(line) >> z_num >> mass;
    std::getline(in, line);
    int file_nrho = 0, file_nr = 0;
    double file_drho = 0.0, file_dr = 0.0, cut = 0.0;
    std::istringstream(line) >> file_nrho >> file_drho >> file_nr >> file_dr >> cut;

    auto read_vec = [&](int count) {
        std::vector<double> v(static_cast<std::size_t>(count) + 1, 0.0);
        for (int i = 1; i <= count; ++i) {
            if (!(in >> v[i])) throw std::runtime_error("short read in Cu_u6.eam");
        }
        return v;
    };
    const auto f_frho = read_vec(file_nrho);
    const auto f_zr = read_vec(file_nr);
    const auto f_rhor = read_vec(file_nr);

    const double dr = file_dr, drho = file_drho;
    const int nr = static_cast<int>(std::lround((file_nr - 1) * file_dr / dr));
    const int nrho = static_cast<int>(std::lround((file_nrho - 1) * file_drho / drho));
    constexpr double kSixth = 1.0 / 6.0;

    auto interp_grid = [&](int n_out,
                           double d_out,
                           int n_in,
                           double d_in,
                           const std::vector<double>& src,
                           bool is_z2r) {
        std::vector<double> dst(static_cast<std::size_t>(n_out) + 1, 0.0);
        for (int i = 1; i <= n_out; ++i) {
            double r = (i - 1) * d_out;
            double p = r / d_in + 1.0;
            int k = std::clamp(static_cast<int>(p), 2, n_in - 2);
            p = std::min(p - k, 1.0);
            double val = -kSixth * p * (p - 1.0) * (p - 2.0) * src[k - 1] +
                         0.5 * (p * p - 1.0) * (p - 2.0) * src[k] -
                         0.5 * p * (p + 1.0) * (p - 2.0) * src[k + 1] +
                         kSixth * p * (p * p - 1.0) * src[k + 2];
            dst[i] = is_z2r ? (27.2 * 0.529 * val * val) : val;
        }
        return dst;
    };

    const auto frho = interp_grid(nrho, drho, file_nrho, file_drho, f_frho, false);
    const auto rhor = interp_grid(nr, dr, file_nr, file_dr, f_rhor, false);
    const auto z2r = interp_grid(nr, dr, file_nr, file_dr, f_zr, true);

    EamTables tbl{};
    tbl.mass = mass;
    tbl.cut = cut;
    tbl.nrho = nrho;
    tbl.nr = nr;
    tbl.rdrho = 1.0 / drho;
    tbl.rdr = 1.0 / dr;
    eam_interpolate(nrho, drho, frho, tbl.frho_spline);
    eam_interpolate(nr, dr, rhor, tbl.rhor_spline);
    eam_interpolate(nr, dr, z2r, tbl.z2r_spline);
    return tbl;
}

struct State {
    Config cfg;
    EamTables eam;
    std::vector<double> x0, y0, z0, vx0, vy0, vz0;
    std::vector<double> x, y, z, vx, vy, vz, fx, fy, fz, fp, eng, vir, ke;
    std::vector<int> numneigh, neighbors;
    std::vector<int> bin_id, idx_order, bin_start, bin_end;
    int overflow = 0;

    void reset() {
        x = x0;
        y = y0;
        z = z0;
        vx = vx0;
        vy = vy0;
        vz = vz0;
        overflow = 0;
    }
};

State make_state(Style style, int nx = 20, int ny = 20, int nz = 20, int nsteps = 100) {
    State st{};
    Config& c = st.cfg;
    c.style = style;
    c.nx = nx;
    c.ny = ny;
    c.nz = nz;
    c.natoms = 4 * nx * ny * nz;
    c.nsteps = nsteps;
    if (style == Style::LJ) {
        c.rho = 0.8442;
        c.t_init = 1.44;
        c.dt = 0.005;
        c.cutforce = 2.5;
        c.skin = 0.30;
        c.mass = 1.0;
    } else {
        st.eam = load_cu_u6_eam();
        c.rho = 0.07041125;
        c.t_init = 600.0;
        c.dt = 0.001;
        c.cutforce = st.eam.cut;
        c.skin = 1.00;
        c.mass = st.eam.mass;
        c.nrho = st.eam.nrho;
        c.nr = st.eam.nr;
        c.rdrho = st.eam.rdrho;
        c.rdr = st.eam.rdr;
    }
    c.cutforcesq = c.cutforce * c.cutforce;
    c.cutneigh = c.cutforce + c.skin;
    c.cutneighsq = c.cutneigh * c.cutneigh;
    const double alat = std::pow(4.0 / c.rho, 1.0 / 3.0);
    c.box_x = nx * alat;
    c.box_y = ny * alat;
    c.box_z = nz * alat;
    c.nbinx = std::max(1, static_cast<int>(c.box_x / c.cutneigh));
    c.nbiny = std::max(1, static_cast<int>(c.box_y / c.cutneigh));
    c.nbinz = std::max(1, static_cast<int>(c.box_z / c.cutneigh));
    c.nbins = c.nbinx * c.nbiny * c.nbinz;
    const double vol = c.box_x * c.box_y * c.box_z;
    if (style == Style::LJ) {
        c.mvv2e = 1.0;
        c.dof_boltz = static_cast<double>(c.natoms * 3 - 3);
        c.t_scale = c.mvv2e / c.dof_boltz;
        c.p_scale = 1.0 / (3.0 * vol);
        c.e_scale = 0.5;
        c.dtforce = 0.5 * c.dt / c.mass;
    } else {
        c.mvv2e = 1.036427e-04;
        c.dof_boltz = static_cast<double>(c.natoms * 3 - 3) * 8.617343e-05;
        c.t_scale = c.mvv2e / c.dof_boltz;
        c.p_scale = 1.602176e+06 / (3.0 * vol);
        c.e_scale = 524287.985533;
        c.dtforce = 0.5 * c.dt / (c.mass * c.mvv2e);
    }

    const int ihi = 2 * nx - 1, jhi = 2 * ny - 1, khi = 2 * nz - 1;
    constexpr int kSub = 8;
    int sx = 0, sy = 0, sz = 0, ox = 0, oy = 0, oz = 0;
    while (oz * kSub <= khi) {
        int k = oz * kSub + sz, j = oy * kSub + sy, i = ox * kSub + sx;
        if (((i + j + k) % 2 == 0) && i <= ihi && j <= jhi && k <= khi) {
            double xtmp = 0.5 * alat * i, ytmp = 0.5 * alat * j, ztmp = 0.5 * alat * k;
            if (xtmp < c.box_x && ytmp < c.box_y && ztmp < c.box_z) {
                int n = k * (2 * ny) * (2 * nx) + j * (2 * nx) + i + 1;
                for (int m = 0; m < 5; ++m) pm_random(&n);
                double vx = pm_random(&n);
                for (int m = 0; m < 5; ++m) pm_random(&n);
                double vy = pm_random(&n);
                for (int m = 0; m < 5; ++m) pm_random(&n);
                double vz = pm_random(&n);
                st.x0.push_back(xtmp);
                st.y0.push_back(ytmp);
                st.z0.push_back(ztmp);
                st.vx0.push_back(vx);
                st.vy0.push_back(vy);
                st.vz0.push_back(vz);
            }
        }
        ++sx;
        if (sx == kSub) {
            sx = 0;
            ++sy;
        }
        if (sy == kSub) {
            sy = 0;
            ++sz;
        }
        if (sz == kSub) {
            sz = 0;
            ++ox;
        }
        if (ox * kSub > ihi) {
            ox = 0;
            ++oy;
        }
        if (oy * kSub > jhi) {
            oy = 0;
            ++oz;
        }
    }
    double vxt = 0.0, vyt = 0.0, vzt = 0.0;
    for (int i = 0; i < c.natoms; ++i) {
        vxt += st.vx0[i];
        vyt += st.vy0[i];
        vzt += st.vz0[i];
    }
    vxt /= c.natoms;
    vyt /= c.natoms;
    vzt /= c.natoms;
    double tsum = 0.0;
    for (int i = 0; i < c.natoms; ++i) {
        st.vx0[i] -= vxt;
        st.vy0[i] -= vyt;
        st.vz0[i] -= vzt;
        tsum += (st.vx0[i] * st.vx0[i] + st.vy0[i] * st.vy0[i] + st.vz0[i] * st.vz0[i]) * c.mass;
    }
    const double factor = std::sqrt(c.t_init / (tsum * c.t_scale));
    for (int i = 0; i < c.natoms; ++i) {
        st.vx0[i] *= factor;
        st.vy0[i] *= factor;
        st.vz0[i] *= factor;
    }

    const auto n = static_cast<std::size_t>(c.natoms);
    st.fx.resize(n);
    st.fy.resize(n);
    st.fz.resize(n);
    st.fp.resize(n);
    st.eng.resize(n);
    st.vir.resize(n);
    st.ke.resize(n);
    st.numneigh.resize(n);
    st.neighbors.resize(n * kMaxNeigh);
    st.bin_id.resize(n);
    st.idx_order.resize(n);
    st.bin_start.resize(static_cast<std::size_t>(c.nbins));
    st.bin_end.resize(static_cast<std::size_t>(c.nbins));
    st.reset();
    return st;
}

inline double min_image(double d, double box, double half_box, double neg_half_box) {
    if (d > half_box) return d - box;
    if (d < neg_half_box) return d + box;
    return d;
}

void rebuild_neighbors(State& st) {
    const auto& c = st.cfg;
    const int n = c.natoms;
    const double inv_x = c.nbinx / c.box_x;
    const double inv_y = c.nbiny / c.box_y;
    const double inv_z = c.nbinz / c.box_z;
    std::fill(st.bin_start.begin(), st.bin_start.end(), 0);
    std::fill(st.bin_end.begin(), st.bin_end.end(), 0);

    for (int i = 0; i < n; ++i) {
        int ix = std::clamp(static_cast<int>(st.x[i] * inv_x), 0, c.nbinx - 1);
        int iy = std::clamp(static_cast<int>(st.y[i] * inv_y), 0, c.nbiny - 1);
        int iz = std::clamp(static_cast<int>(st.z[i] * inv_z), 0, c.nbinz - 1);
        int b = (iz * c.nbiny + iy) * c.nbinx + ix;
        st.bin_id[i] = b;
        ++st.bin_end[b];
    }
    int off = 0;
    for (int b = 0; b < c.nbins; ++b) {
        st.bin_start[b] = off;
        off += st.bin_end[b];
        st.bin_end[b] = st.bin_start[b];
    }
    for (int i = 0; i < n; ++i) {
        st.idx_order[st.bin_end[st.bin_id[i]]++] = i;
    }

    const double hbx = 0.5 * c.box_x, hby = 0.5 * c.box_y, hbz = 0.5 * c.box_z;
    int ov = 0;
    // clang-format off
    _Pragma("omp parallel for default(none) shared(st, c, n, hbx, hby, hbz) schedule(static) reduction(| : ov)")
    // clang-format on
    for (int tid = 0; tid < n; ++tid) {
        const int i = st.idx_order[tid];
        const int bi = st.bin_id[i];
        const int bx_i = bi % c.nbinx;
        const int rem = bi / c.nbinx;
        const int by_i = rem % c.nbiny;
        const int bz_i = rem / c.nbiny;
        const double xi = st.x[i], yi = st.y[i], zi = st.z[i];
        int count = 0;
        for (int dz = -1; dz <= 1; ++dz) {
            int nbz = bz_i + dz;
            if (nbz < 0) nbz += c.nbinz;
            if (nbz >= c.nbinz) nbz -= c.nbinz;
            for (int dy = -1; dy <= 1; ++dy) {
                int nby = by_i + dy;
                if (nby < 0) nby += c.nbiny;
                if (nby >= c.nbiny) nby -= c.nbiny;
                for (int dx = -1; dx <= 1; ++dx) {
                    int nbx = bx_i + dx;
                    if (nbx < 0) nbx += c.nbinx;
                    if (nbx >= c.nbinx) nbx -= c.nbinx;
                    int nb = (nbz * c.nbiny + nby) * c.nbinx + nbx;
                    for (int k = st.bin_start[nb]; k < st.bin_end[nb]; ++k) {
                        const int j = st.idx_order[k];
                        if (j == i) continue;
                        double delx = min_image(xi - st.x[j], c.box_x, hbx, -hbx);
                        double dely = min_image(yi - st.y[j], c.box_y, hby, -hby);
                        double delz = min_image(zi - st.z[j], c.box_z, hbz, -hbz);
                        double rsq = std::fma(delx, delx, std::fma(dely, dely, delz * delz));
                        if (rsq < c.cutneighsq) {
                            if (count < kMaxNeigh) {
                                st.neighbors[static_cast<std::size_t>(count) * n + i] = j;
                                ++count;
                            } else {
                                ov = 1;
                            }
                        }
                    }
                }
            }
        }
        st.numneigh[i] = count;
    }
    st.overflow |= ov;
}

template <bool EvFlag>
void compute_forces(State& st) {
    const auto& c = st.cfg;
    const int n = c.natoms;
    const double hbx = 0.5 * c.box_x, hby = 0.5 * c.box_y, hbz = 0.5 * c.box_z;
    if (c.style == Style::LJ) {
        _Pragma("omp parallel for default(none) shared(st, c, n, hbx, hby, hbz) schedule(static)")
        for (int i = 0; i < n; ++i) {
            const double xi = st.x[i], yi = st.y[i], zi = st.z[i];
            double fxi = 0.0, fyi = 0.0, fzi = 0.0, eng = 0.0, vir = 0.0;
            const int nn = st.numneigh[i];
            for (int jj = 0; jj < nn; ++jj) {
                const int j = st.neighbors[static_cast<std::size_t>(jj) * n + i];
                double delx = min_image(xi - st.x[j], c.box_x, hbx, -hbx);
                double dely = min_image(yi - st.y[j], c.box_y, hby, -hby);
                double delz = min_image(zi - st.z[j], c.box_z, hbz, -hbz);
                double rsq = std::fma(delx, delx, std::fma(dely, dely, delz * delz));
                if (rsq < c.cutforcesq) {
                    double sr2 = 1.0 / rsq;
                    double sr6 = sr2 * sr2 * sr2 * c.lj_sigma6;
                    double force = (48.0 * sr6) * (sr6 - 0.5) * (sr2 * c.lj_eps);
                    fxi = std::fma(delx, force, fxi);
                    fyi = std::fma(dely, force, fyi);
                    fzi = std::fma(delz, force, fzi);
                    if constexpr (EvFlag) {
                        eng = std::fma(4.0 * sr6, (sr6 - 1.0) * c.lj_eps, eng);
                        vir = std::fma(rsq, force, vir);
                    }
                }
            }
            st.fx[i] = fxi;
            st.fy[i] = fyi;
            st.fz[i] = fzi;
            if constexpr (EvFlag) {
                st.eng[i] = 0.5 * eng;
                st.vir[i] = 0.5 * vir;
            }
        }
    } else {
        const auto& frho = st.eam.frho_spline;
        const auto& rhor = st.eam.rhor_spline;
        const auto& z2r = st.eam.z2r_spline;
        // clang-format off
        _Pragma("omp parallel for default(none) shared(st, c, n, hbx, hby, hbz, frho, rhor) schedule(static)")
        // clang-format on
        for (int i = 0; i < n; ++i) {
            const double xi = st.x[i], yi = st.y[i], zi = st.z[i];
            double rhoi = 0.0;
            const int nn = st.numneigh[i];
            for (int jj = 0; jj < nn; ++jj) {
                const int j = st.neighbors[static_cast<std::size_t>(jj) * n + i];
                double delx = min_image(xi - st.x[j], c.box_x, hbx, -hbx);
                double dely = min_image(yi - st.y[j], c.box_y, hby, -hby);
                double delz = min_image(zi - st.z[j], c.box_z, hbz, -hbz);
                double rsq = std::fma(delx, delx, std::fma(dely, dely, delz * delz));
                if (rsq < c.cutforcesq) {
                    double p = std::fma(std::sqrt(rsq), c.rdr, 1.0);
                    int m = std::clamp(std::isfinite(p) ? static_cast<int>(p) : 1, 1, c.nr - 1);
                    p = std::min(p - static_cast<double>(m), 1.0);
                    const double* sp = &rhor[m * 7];
                    double v = std::fma(sp[3], p, sp[4]);
                    v = std::fma(v, p, sp[5]);
                    v = std::fma(v, p, sp[6]);
                    rhoi += v;
                }
            }
            double p = std::fma(rhoi, c.rdrho, 1.0);
            int m = std::clamp(std::isfinite(p) ? static_cast<int>(p) : 1, 1, c.nrho - 1);
            p = std::min(p - static_cast<double>(m), 1.0);
            const double* fsp = &frho[m * 7];
            st.fp[i] = std::fma(std::fma(fsp[0], p, fsp[1]), p, fsp[2]);
            if constexpr (EvFlag) {
                double ev = std::fma(fsp[3], p, fsp[4]);
                ev = std::fma(ev, p, fsp[5]);
                ev = std::fma(ev, p, fsp[6]);
                st.eng[i] = ev;
            }
        }
        // clang-format off
        _Pragma("omp parallel for default(none) shared(st, c, n, hbx, hby, hbz, rhor, z2r) schedule(static)")
        // clang-format on
        for (int i = 0; i < n; ++i) {
            const double xi = st.x[i], yi = st.y[i], zi = st.z[i], fpi = st.fp[i];
            double fxi = 0.0, fyi = 0.0, fzi = 0.0, eng = 0.0, vir = 0.0;
            const int nn = st.numneigh[i];
            for (int jj = 0; jj < nn; ++jj) {
                const int j = st.neighbors[static_cast<std::size_t>(jj) * n + i];
                double delx = min_image(xi - st.x[j], c.box_x, hbx, -hbx);
                double dely = min_image(yi - st.y[j], c.box_y, hby, -hby);
                double delz = min_image(zi - st.z[j], c.box_z, hbz, -hbz);
                double rsq = std::fma(delx, delx, std::fma(dely, dely, delz * delz));
                if (rsq < c.cutforcesq) {
                    double r = std::sqrt(rsq);
                    double p = std::fma(r, c.rdr, 1.0);
                    int m = std::clamp(std::isfinite(p) ? static_cast<int>(p) : 1, 1, c.nr - 1);
                    p = std::min(p - static_cast<double>(m), 1.0);
                    const double* rsp = &rhor[m * 7];
                    const double* zsp = &z2r[m * 7];
                    double rhoip = std::fma(std::fma(rsp[0], p, rsp[1]), p, rsp[2]);
                    double z2p = std::fma(std::fma(zsp[0], p, zsp[1]), p, zsp[2]);
                    double z2 = std::fma(zsp[3], p, zsp[4]);
                    z2 = std::fma(z2, p, zsp[5]);
                    z2 = std::fma(z2, p, zsp[6]);
                    double recip = 1.0 / r;
                    double phi = z2 * recip;
                    double phip = z2p * recip - phi * recip;
                    double psip = std::fma(fpi + st.fp[j], rhoip, phip);
                    double fpair = -psip * recip;
                    fxi = std::fma(delx, fpair, fxi);
                    fyi = std::fma(dely, fpair, fyi);
                    fzi = std::fma(delz, fpair, fzi);
                    if constexpr (EvFlag) {
                        eng += phi;
                        vir = std::fma(rsq, fpair, vir);
                    }
                }
            }
            st.fx[i] = fxi;
            st.fy[i] = fyi;
            st.fz[i] = fzi;
            if constexpr (EvFlag) {
                st.eng[i] = std::fma(0.5, eng, st.eng[i]);
                st.vir[i] = 0.5 * vir;
            }
        }
    }
}

Thermo compute_thermo(State& st) {
    const auto& c = st.cfg;
    const int n = c.natoms;
    double sum_eng = 0.0, sum_vir = 0.0, sum_ke = 0.0;
    for (int i = 0; i < n; ++i) {
        double v2 = std::fma(st.vx[i], st.vx[i], std::fma(st.vy[i], st.vy[i], st.vz[i] * st.vz[i]));
        sum_ke += v2 * c.mass;
        sum_eng += st.eng[i];
        sum_vir += st.vir[i];
    }
    Thermo out{};
    out.temp = sum_ke * c.t_scale;
    out.pressure = (out.temp * c.dof_boltz + sum_vir) * c.p_scale;
    if (c.style == Style::LJ) {
        out.pot_eng_mmd = sum_eng / c.natoms;
        out.tot_eng_per_atom = (0.5 * sum_ke + sum_eng) / c.natoms;
    } else {
        out.pot_eng_mmd = (2.0 * sum_eng) * c.e_scale / c.natoms;
        out.tot_eng_per_atom = (0.5 * c.mvv2e * sum_ke + sum_eng) / c.natoms;
    }
    return out;
}

void run_steps(State& st, int nsteps) {
    const auto& c = st.cfg;
    const int n = c.natoms;
    rebuild_neighbors(st);
    compute_forces<false>(st);
    for (int step = 0; step < nsteps; ++step) {
        _Pragma("omp parallel for default(none) shared(st, c, n) schedule(static)")
        for (int i = 0; i < n; ++i) {
            double vxi = std::fma(c.dtforce, st.fx[i], st.vx[i]);
            double vyi = std::fma(c.dtforce, st.fy[i], st.vy[i]);
            double vzi = std::fma(c.dtforce, st.fz[i], st.vz[i]);
            double xi = std::fma(c.dt, vxi, st.x[i]);
            double yi = std::fma(c.dt, vyi, st.y[i]);
            double zi = std::fma(c.dt, vzi, st.z[i]);
            if (xi < 0.0)
                xi += c.box_x;
            else if (xi >= c.box_x)
                xi -= c.box_x;
            if (yi < 0.0)
                yi += c.box_y;
            else if (yi >= c.box_y)
                yi -= c.box_y;
            if (zi < 0.0)
                zi += c.box_z;
            else if (zi >= c.box_z)
                zi -= c.box_z;
            st.vx[i] = vxi;
            st.vy[i] = vyi;
            st.vz[i] = vzi;
            st.x[i] = xi;
            st.y[i] = yi;
            st.z[i] = zi;
        }
        if ((step + 1) % c.reneigh_every == 0) rebuild_neighbors(st);
        if (step == nsteps - 1)
            compute_forces<true>(st);
        else
            compute_forces<false>(st);
        _Pragma("omp parallel for default(none) shared(st, c, n) schedule(static)")
        for (int i = 0; i < n; ++i) {
            st.vx[i] = std::fma(c.dtforce, st.fx[i], st.vx[i]);
            st.vy[i] = std::fma(c.dtforce, st.fy[i], st.vy[i]);
            st.vz[i] = std::fma(c.dtforce, st.fz[i], st.vz[i]);
        }
    }
}

BenchResult bench(Style style, const char* name) {
    State st = make_state(style);
    rebuild_neighbors(st);
    compute_forces<true>(st);
    const Thermo t0 = compute_thermo(st);
    double ref_t = (style == Style::LJ) ? 1.44 : 600.0;
    double ref_u = (style == Style::LJ) ? -6.773368 : -3.554527e+06;
    double ref_p = (style == Style::LJ) ? -5.019707 : -1.641970e+05;
    if (std::fabs(t0.temp - ref_t) / std::fabs(ref_t) > 1e-4 ||
        std::fabs(t0.pot_eng_mmd - ref_u) / std::fabs(ref_u) > 1e-4 ||
        std::fabs(t0.pressure - ref_p) / std::fabs(ref_p) > 1e-4) {
        char msg[256];
        std::snprintf(
            msg,
            sizeof(msg),
            "miniMD %s step-0 mismatch: T=%.6f U=%.6f P=%.6f",
            name,
            t0.temp,
            t0.pot_eng_mmd,
            t0.pressure
        );
        throw std::runtime_error(msg);
    }
    auto res = time_fn("miniMD", name, 1, 5, [&] {
        st.reset();
        run_steps(st, 100);
    });
    if (st.overflow != 0) throw std::runtime_error("miniMD neighbor overflow");
    const Thermo te = compute_thermo(st);
    const double de = std::fabs(te.tot_eng_per_atom - t0.tot_eng_per_atom) /
                      std::max(std::fabs(t0.tot_eng_per_atom), 1e-30);
    const double max_de = (style == Style::LJ) ? 5e-3 : 1e-5;
    if (!(de < max_de)) throw std::runtime_error("miniMD energy drift exceeded bound");
    char buf[128];
    std::snprintf(buf, sizeof(buf), "|dE/E0|=%.2e, T0=%.2f, U0=%.6f", de, t0.temp, t0.pot_eng_mmd);
    res.notes = buf;
    return res;
}

}  // namespace minimd_cpu
