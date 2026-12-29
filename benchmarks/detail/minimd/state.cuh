// SPDX-License-Identifier: LGPL-3.0-or-later
//
// Modified CUDA C++20 port derived from Mantevo miniMD (ref/setup.cpp, ref/thermo.cpp,
// ref/force_eam.cpp). Modified by Tim Dortmann (2025-2026) for fp64-emu.
//
// Original upstream notice:
//   Copyright (2008) Sandia Corporation. Under the terms of Contract
//   DE-AC04-94AL85000 with Sandia Corporation, the U.S. Government retains
//   certain rights in this software. Licensed under the GNU Lesser General
//   Public License, version 3 or later (see LICENSES/LGPL-3.0-or-later.txt
//   and LICENSES/GPL-3.0-or-later.txt).

#pragma once

namespace fp64_emu::minimd {

inline constexpr int kMaxNeigh = 128;
inline constexpr int kBlockSize = 256;
inline constexpr int kBuildGroup = 4;
inline constexpr int kBuildBlockSize = 64;
inline constexpr int kForceGroup = 4;
inline constexpr int kForceGroupLog2 = 2;
inline constexpr int kForceBlockSize = 64;

// Coalesced neighbor layout for kForceGroup-thread-per-atom cooperative force kernels:
// each warp reads 32 contiguous ints per iteration (one 128 B cache line).
__device__ __forceinline__ int neigh_index(int jj, int atom, int n) {
    return ((jj >> kForceGroupLog2) * n + atom) * kForceGroup + (jj & (kForceGroup - 1));
}

struct alignas(32) Pos4 {
    double x, y, z, w;
};

__host__ __device__ __forceinline__ Pos4 make_pos4(double x, double y, double z, double w) {
    return Pos4{x, y, z, w};
}

__device__ __forceinline__ Pos4 ldg_pos4(const Pos4* __restrict__ p) {
    uint64_t a, b, c, d;
#if defined(__CUDA_ARCH__) && __CUDA_ARCH__ >= 1000
    asm("ld.global.nc.v4.b64 {%0, %1, %2, %3}, [%4];"
        : "=l"(a), "=l"(b), "=l"(c), "=l"(d)
        : "l"(p));
#else
    asm("ld.global.nc.v2.b64 {%0, %1}, [%2];" : "=l"(a), "=l"(b) : "l"(p));
    asm("ld.global.nc.v2.b64 {%0, %1}, [%2 + 16];" : "=l"(c), "=l"(d) : "l"(p));
#endif
    return Pos4{
        __longlong_as_double(static_cast<long long>(a)),
        __longlong_as_double(static_cast<long long>(b)),
        __longlong_as_double(static_cast<long long>(c)),
        __longlong_as_double(static_cast<long long>(d)),
    };
}

enum class Style { LJ, EAM };

struct MiniMdConfig {
    Style style;
    int nx, ny, nz;
    int natoms;
    double rho;
    double t_init;
    double dt;
    double cutforce;
    double cutforcesq;
    double skin;
    double cutneigh;
    double cutneighsq;
    int reneigh_every;
    int nsteps;
    double mass;
    double mvv2e;
    double dof_boltz;
    double t_scale;
    double p_scale;
    double e_scale;
    double dtforce;
    double box_x, box_y, box_z;
    double half_box_x, half_box_y, half_box_z;
    double nhalf_box_x, nhalf_box_y, nhalf_box_z;
    int nbinx, nbiny, nbinz;
    int nbins;
    // LJ parameters
    double lj_eps;
    double lj_sigma6;
    // EAM spline parameters
    int nrho;
    int nr;
    double rdrho;
    double rdr;
};

struct EamTables {
    double mass = 0.0;
    double cut = 0.0;
    int nrho = 0;
    int nr = 0;
    double rdrho = 0.0;
    double rdr = 0.0;
    std::vector<double> frho_spline;
    std::vector<double> rhor_spline;
    std::vector<double> z2r_spline;
};

struct MiniMdHostInit {
    MiniMdConfig cfg;
    std::vector<double> x, y, z;
    std::vector<double> vx, vy, vz;
    EamTables eam;
};

struct MiniMdThermo {
    double temp = 0.0;
    double pot_eng_mmd = 0.0;
    double pressure = 0.0;
    double tot_eng_per_atom = 0.0;
};

inline double pm_random(int* idum) {
    constexpr int kIA = 16807;
    constexpr int kIM = 2147483647;
    constexpr double kAM = 1.0 / kIM;
    constexpr int kIQ = 127773;
    constexpr int kIR = 2836;
    int k = (*idum) / kIQ;
    *idum = kIA * (*idum - k * kIQ) - kIR * k;
    if (*idum < 0) *idum += kIM;
    return kAM * (*idum);
}

inline void
eam_interpolate(int n, double delta, const std::vector<double>& f, std::vector<double>& spline) {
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

inline std::filesystem::path find_cu_u6_path() {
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
    throw std::runtime_error("could not locate Cu_u6.eam potential file");
}

inline EamTables load_cu_u6_eam() {
    const auto path = find_cu_u6_path();
    std::ifstream in(path);
    if (!in) throw std::runtime_error("failed to open " + path.string());

    std::string line;
    std::getline(in, line);  // comment
    std::getline(in, line);  // atomic number, mass, lattice constant, lattice type
    int z_num = 0;
    double mass = 0.0;
    {
        std::istringstream ss(line);
        ss >> z_num >> mass;
    }
    std::getline(in, line);  // nrho, drho, nr, dr, cut
    int file_nrho = 0, file_nr = 0;
    double file_drho = 0.0, file_dr = 0.0, cut = 0.0;
    {
        std::istringstream ss(line);
        ss >> file_nrho >> file_drho >> file_nr >> file_dr >> cut;
    }
    if (file_nrho <= 0 || file_nr <= 0) {
        throw std::runtime_error("invalid header in " + path.string());
    }

    auto read_vec = [&](int count) {
        std::vector<double> v(static_cast<std::size_t>(count + 1), 0.0);
        for (int i = 1; i <= count; ++i) {
            if (!(in >> v[i])) {
                throw std::runtime_error("unexpected EOF reading " + path.string());
            }
        }
        return v;
    };

    const std::vector<double> f_frho = read_vec(file_nrho);
    const std::vector<double> f_zr = read_vec(file_nr);
    const std::vector<double> f_rhor = read_vec(file_nr);

    const double dr = file_dr;
    const double drho = file_drho;
    const double rmax = (file_nr - 1) * file_dr;
    const double rhomax = (file_nrho - 1) * file_drho;
    const int nr = static_cast<int>(std::lround(rmax / dr));
    const int nrho = static_cast<int>(std::lround(rhomax / drho));
    constexpr double kSixth = 1.0 / 6.0;

    auto interp_grid = [&](int n_out,
                           double d_out,
                           int n_in,
                           double d_in,
                           const std::vector<double>& src,
                           bool is_z2r) {
        std::vector<double> dst(static_cast<std::size_t>(n_out + 1), 0.0);
        for (int m = 1; m <= n_out; ++m) {
            double r = (m - 1) * d_out;
            double p = r / d_in + 1.0;
            int k = static_cast<int>(p);
            k = std::min(k, n_in - 2);
            k = std::max(k, 2);
            p -= k;
            p = std::min(p, 2.0);
            double cof1 = -kSixth * p * (p - 1.0) * (p - 2.0);
            double cof2 = 0.5 * (p * p - 1.0) * (p - 2.0);
            double cof3 = -0.5 * p * (p + 1.0) * (p - 2.0);
            double cof4 = kSixth * p * (p * p - 1.0);
            double val = cof1 * src[k - 1] + cof2 * src[k] + cof3 * src[k + 1] + cof4 * src[k + 2];
            dst[m] = is_z2r ? (27.2 * 0.529 * val * val) : val;
        }
        return dst;
    };

    const std::vector<double> frho = interp_grid(nrho, drho, file_nrho, file_drho, f_frho, false);
    const std::vector<double> rhor = interp_grid(nr, dr, file_nr, file_dr, f_rhor, false);
    const std::vector<double> z2r = interp_grid(nr, dr, file_nr, file_dr, f_zr, true);

    EamTables tbl;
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

inline MiniMdHostInit make_minimd_init(Style style, int nx, int ny, int nz, int nsteps = 100) {
    MiniMdHostInit init;
    MiniMdConfig& c = init.cfg;
    c.style = style;
    c.nx = nx;
    c.ny = ny;
    c.nz = nz;
    c.natoms = 4 * nx * ny * nz;
    c.reneigh_every = 20;
    c.nsteps = nsteps;
    c.lj_eps = 1.0;
    c.lj_sigma6 = 1.0;

    if (style == Style::LJ) {
        c.rho = 0.8442;
        c.t_init = 1.44;
        c.dt = 0.005;
        c.cutforce = 2.5;
        c.skin = 0.30;
        c.mass = 1.0;
        c.nrho = 0;
        c.nr = 0;
        c.rdrho = 0.0;
        c.rdr = 0.0;
    } else {
        init.eam = load_cu_u6_eam();
        c.rho = 0.07041125;
        c.t_init = 600.0;
        c.dt = 0.001;
        c.cutforce = init.eam.cut;
        c.skin = 1.00;
        c.mass = init.eam.mass;
        c.nrho = init.eam.nrho;
        c.nr = init.eam.nr;
        c.rdrho = init.eam.rdrho;
        c.rdr = init.eam.rdr;
    }

    c.cutforcesq = c.cutforce * c.cutforce;
    c.cutneigh = c.cutforce + c.skin;
    c.cutneighsq = c.cutneigh * c.cutneigh;

    const double alat = std::pow(4.0 / c.rho, 1.0 / 3.0);
    c.box_x = nx * alat;
    c.box_y = ny * alat;
    c.box_z = nz * alat;
    c.half_box_x = 0.5 * c.box_x;
    c.half_box_y = 0.5 * c.box_y;
    c.half_box_z = 0.5 * c.box_z;
    c.nhalf_box_x = -c.half_box_x;
    c.nhalf_box_y = -c.half_box_y;
    c.nhalf_box_z = -c.half_box_z;

    c.nbinx = std::max(1, static_cast<int>(c.box_x / c.cutneigh));
    c.nbiny = std::max(1, static_cast<int>(c.box_y / c.cutneigh));
    c.nbinz = std::max(1, static_cast<int>(c.box_z / c.cutneigh));
    c.nbins = c.nbinx * c.nbiny * c.nbinz;
    if (c.nbins > 65536) {
        throw std::runtime_error("miniMD bin count exceeds 16-bit radix sort key range");
    }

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

    // Replicate ref/setup.cpp subboxdim=8 FCC lattice traversal and Park-Miller RNG.
    init.x.reserve(c.natoms);
    init.y.reserve(c.natoms);
    init.z.reserve(c.natoms);
    init.vx.reserve(c.natoms);
    init.vy.reserve(c.natoms);
    init.vz.reserve(c.natoms);

    const int ihi = 2 * nx - 1;
    const int jhi = 2 * ny - 1;
    const int khi = 2 * nz - 1;
    constexpr int kSub = 8;
    int sx = 0, sy = 0, sz = 0;
    int ox = 0, oy = 0, oz = 0;
    while (oz * kSub <= khi) {
        int k = oz * kSub + sz;
        int j = oy * kSub + sy;
        int i = ox * kSub + sx;
        if (((i + j + k) % 2 == 0) && i >= 0 && i <= ihi && j >= 0 && j <= jhi && k >= 0 &&
            k <= khi) {
            double xtmp = 0.5 * alat * i;
            double ytmp = 0.5 * alat * j;
            double ztmp = 0.5 * alat * k;
            if (xtmp < c.box_x && ytmp < c.box_y && ztmp < c.box_z) {
                int n = k * (2 * ny) * (2 * nx) + j * (2 * nx) + i + 1;
                for (int m = 0; m < 5; ++m) pm_random(&n);
                double vx = pm_random(&n);
                for (int m = 0; m < 5; ++m) pm_random(&n);
                double vy = pm_random(&n);
                for (int m = 0; m < 5; ++m) pm_random(&n);
                double vz = pm_random(&n);
                init.x.push_back(xtmp);
                init.y.push_back(ytmp);
                init.z.push_back(ztmp);
                init.vx.push_back(vx);
                init.vy.push_back(vy);
                init.vz.push_back(vz);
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

    if (static_cast<int>(init.x.size()) != c.natoms) {
        throw std::runtime_error("miniMD lattice atom count mismatch");
    }

    double vxtot = 0.0, vytot = 0.0, vztot = 0.0;
    for (int i = 0; i < c.natoms; ++i) {
        vxtot += init.vx[i];
        vytot += init.vy[i];
        vztot += init.vz[i];
    }
    vxtot /= c.natoms;
    vytot /= c.natoms;
    vztot /= c.natoms;

    double t_sum = 0.0;
    for (int i = 0; i < c.natoms; ++i) {
        init.vx[i] -= vxtot;
        init.vy[i] -= vytot;
        init.vz[i] -= vztot;
        t_sum +=
            (init.vx[i] * init.vx[i] + init.vy[i] * init.vy[i] + init.vz[i] * init.vz[i]) * c.mass;
    }
    const double t_cur = t_sum * c.t_scale;
    const double factor = std::sqrt(c.t_init / t_cur);
    for (int i = 0; i < c.natoms; ++i) {
        init.vx[i] *= factor;
        init.vy[i] *= factor;
        init.vz[i] *= factor;
    }
    return init;
}

// ============================================================================
// Device Kernels (templated on arithmetic policy P)
// ============================================================================

template <typename P>
__device__ __forceinline__ typename P::value
min_image(typename P::value d, typename P::value box, typename P::value half_box) {
    if (FP64_EMU_UNLIKELY(P::gt(P::abs(d), half_box))) {
        d = P::add(d, P::signbit(d) ? box : P::neg(box));
    }
    return d;
}

template <typename P>
__global__ void k_compute_bin_id(
    const double* x,
    const double* y,
    const double* z,
    uint32_t* bin_in,
    int* idx_in,
    int n,
    double inv_bin_x,
    double inv_bin_y,
    double inv_bin_z,
    int nbinx,
    int nbiny,
    int nbinz
) {
    using T = typename P::value;
    const int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    T xi = P::lit(x[i]);
    T yi = P::lit(y[i]);
    T zi = P::lit(z[i]);
    int ix = P::is_finite(xi) ? P::to_int_trunc(P::mul(xi, P::lit(inv_bin_x))) : 0;
    int iy = P::is_finite(yi) ? P::to_int_trunc(P::mul(yi, P::lit(inv_bin_y))) : 0;
    int iz = P::is_finite(zi) ? P::to_int_trunc(P::mul(zi, P::lit(inv_bin_z))) : 0;
    ix = max(0, min(ix, nbinx - 1));
    iy = max(0, min(iy, nbiny - 1));
    iz = max(0, min(iz, nbinz - 1));
    bin_in[i] = static_cast<uint32_t>((iz * nbiny + iy) * nbinx + ix);
    idx_in[i] = i;
}

__global__ void k_find_bin_bounds(const uint32_t* bin_out, int* bin_start, int* bin_end, int n) {
    const int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    uint32_t b = bin_out[i];
    if (i == 0 || bin_out[i - 1] != b) bin_start[b] = i;
    if (i == n - 1 || bin_out[i + 1] != b) bin_end[b] = i + 1;
}

template <typename P>
__device__ __forceinline__ void build_neighbors_one(
    int tid,
    const Pos4* __restrict__ pos,
    const uint32_t* bin_out,
    const int* idx_out,
    const int* bin_start,
    const int* bin_end,
    int* numneigh,
    int* neighbors,
    int* overflow,
    int n,
    double box_x,
    double box_y,
    double box_z,
    double half_box_x,
    double half_box_y,
    double half_box_z,
    double cutneighsq,
    int nbinx,
    int nbiny,
    int nbinz
) {
    using T = typename P::value;
    const int i = __ldg(&idx_out[tid]);
    const uint32_t bi = __ldg(&bin_out[tid]);
    const int bx_i = static_cast<int>(bi % static_cast<uint32_t>(nbinx));
    const int rem = static_cast<int>(bi / static_cast<uint32_t>(nbinx));
    const int by_i = rem % nbiny;
    const int bz_i = rem / nbiny;

    const T bx = P::lit(box_x);
    const T by = P::lit(box_y);
    const T bz = P::lit(box_z);
    const T half_bx = P::lit(half_box_x);
    const T half_by = P::lit(half_box_y);
    const T half_bz = P::lit(half_box_z);
    const T cutsq = P::lit(cutneighsq);

    const Pos4 pi = ldg_pos4(&pos[i]);
    const T xi = P::lit(pi.x);
    const T yi = P::lit(pi.y);
    const T zi = P::lit(pi.z);

    constexpr uint32_t kGroupBits = (1u << kBuildGroup) - 1u;
    const int group_shift = static_cast<int>(threadIdx.x & (31 & ~(kBuildGroup - 1)));
    const int glane = static_cast<int>(threadIdx.x & (kBuildGroup - 1));
    const uint32_t mask = kGroupBits << group_shift;

    int count = 0;
    for (int dz = -1; dz <= 1; ++dz) {
        int nbz = bz_i + dz;
        if (nbz < 0) nbz += nbinz;
        if (nbz >= nbinz) nbz -= nbinz;
        for (int dy = -1; dy <= 1; ++dy) {
            int nby = by_i + dy;
            if (nby < 0) nby += nbiny;
            if (nby >= nbiny) nby -= nbiny;
            for (int dx = -1; dx <= 1; ++dx) {
                int nbx = bx_i + dx;
                if (nbx < 0) nbx += nbinx;
                if (nbx >= nbinx) nbx -= nbinx;
                const int nb = (nbz * nbiny + nby) * nbinx + nbx;
                const int start = __ldg(&bin_start[nb]);
                const int end = __ldg(&bin_end[nb]);
                int j = (start + glane < end) ? __ldg(&idx_out[start + glane]) : -1;
                for (int k_base = start; k_base < end; k_base += kBuildGroup) {
                    const int next_k = k_base + kBuildGroup + glane;
                    const int j_next = (next_k < end) ? __ldg(&idx_out[next_k]) : -1;
                    bool hit = false;
                    if (j >= 0 && j != i) {
                        const Pos4 pj = ldg_pos4(&pos[j]);
                        T delx = min_image<P>(P::sub(xi, P::lit(pj.x)), bx, half_bx);
                        T dely = min_image<P>(P::sub(yi, P::lit(pj.y)), by, half_by);
                        T delz = min_image<P>(P::sub(zi, P::lit(pj.z)), bz, half_bz);
                        T rsq = P::fma(delx, delx, P::fma(dely, dely, P::sqr(delz)));
                        hit = P::lt(rsq, cutsq);
                    }
                    const uint32_t hits = (__ballot_sync(mask, hit) >> group_shift) & kGroupBits;
                    if (hit) {
                        const int slot = count + __popc(hits & ((1u << glane) - 1u));
                        if (slot < kMaxNeigh) {
                            neighbors[neigh_index(slot, i, n)] = j;
                        } else {
                            atomicExch(overflow, 1);
                        }
                    }
                    count += __popc(hits);
                    j = j_next;
                }
            }
        }
    }
    if (glane == 0) numneigh[i] = min(count, kMaxNeigh);
}

template <typename P, bool GridStride = false>
__global__ void k_build_neighbors(
    const Pos4* __restrict__ pos,
    const uint32_t* bin_out,
    const int* idx_out,
    const int* bin_start,
    const int* bin_end,
    int* numneigh,
    int* neighbors,
    int* overflow,
    int n,
    int atom_begin,
    int atom_end,
    double box_x,
    double box_y,
    double box_z,
    double half_box_x,
    double half_box_y,
    double half_box_z,
    double cutneighsq,
    int nbinx,
    int nbiny,
    int nbinz
) {
    const int tid0 =
        atom_begin + static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x) / kBuildGroup;
    if constexpr (GridStride) {
        const int stride = static_cast<int>(gridDim.x * blockDim.x) / kBuildGroup;
        for (int tid = tid0; tid < atom_end; tid += stride) {
            build_neighbors_one<P>(
                tid,
                pos,
                bin_out,
                idx_out,
                bin_start,
                bin_end,
                numneigh,
                neighbors,
                overflow,
                n,
                box_x,
                box_y,
                box_z,
                half_box_x,
                half_box_y,
                half_box_z,
                cutneighsq,
                nbinx,
                nbiny,
                nbinz
            );
        }
    } else {
        if (tid0 >= atom_end) return;
        build_neighbors_one<P>(
            tid0,
            pos,
            bin_out,
            idx_out,
            bin_start,
            bin_end,
            numneigh,
            neighbors,
            overflow,
            n,
            box_x,
            box_y,
            box_z,
            half_box_x,
            half_box_y,
            half_box_z,
            cutneighsq,
            nbinx,
            nbiny,
            nbinz
        );
    }
}

template <typename P>
__global__ void k_initial_integrate(
    double* x,
    double* y,
    double* z,
    Pos4* pos,
    double* vx,
    double* vy,
    double* vz,
    const double* fx,
    const double* fy,
    const double* fz,
    int n,
    double dtforce_val,
    double dt_val,
    double box_x,
    double box_y,
    double box_z
) {
    using T = typename P::value;
    const int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    const T zero = P::lit(0.0);
    const T dtf = P::lit(dtforce_val);
    const T dt = P::lit(dt_val);
    const T bx = P::lit(box_x);
    const T by = P::lit(box_y);
    const T bz = P::lit(box_z);

    T vxi = P::fma(dtf, P::lit(fx[i]), P::lit(vx[i]));
    T vyi = P::fma(dtf, P::lit(fy[i]), P::lit(vy[i]));
    T vzi = P::fma(dtf, P::lit(fz[i]), P::lit(vz[i]));
    T xi = P::fma(dt, vxi, P::lit(x[i]));
    T yi = P::fma(dt, vyi, P::lit(y[i]));
    T zi = P::fma(dt, vzi, P::lit(z[i]));

    if (P::lt(xi, zero))
        xi = P::add(xi, bx);
    else if (P::ge(xi, bx))
        xi = P::sub(xi, bx);
    if (P::lt(yi, zero))
        yi = P::add(yi, by);
    else if (P::ge(yi, by))
        yi = P::sub(yi, by);
    if (P::lt(zi, zero))
        zi = P::add(zi, bz);
    else if (P::ge(zi, bz))
        zi = P::sub(zi, bz);

    const double dx = P::to_double(xi);
    const double dy = P::to_double(yi);
    const double dz = P::to_double(zi);
    vx[i] = P::to_double(vxi);
    vy[i] = P::to_double(vyi);
    vz[i] = P::to_double(vzi);
    x[i] = dx;
    y[i] = dy;
    z[i] = dz;
    pos[i] = make_pos4(dx, dy, dz, 0.0);
}

template <typename P>
__global__ void k_final_integrate(
    double* vx,
    double* vy,
    double* vz,
    const double* fx,
    const double* fy,
    const double* fz,
    int n,
    double dtforce_val
) {
    using T = typename P::value;
    const int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    const T dtf = P::lit(dtforce_val);
    vx[i] = P::to_double(P::fma(dtf, P::lit(fx[i]), P::lit(vx[i])));
    vy[i] = P::to_double(P::fma(dtf, P::lit(fy[i]), P::lit(vy[i])));
    vz[i] = P::to_double(P::fma(dtf, P::lit(fz[i]), P::lit(vz[i])));
}

template <typename P>
__global__ void k_compute_ke(
    const double* vx,
    const double* vy,
    const double* vz,
    double* ke_out,
    int n,
    double mass_val
) {
    using T = typename P::value;
    const int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    T vxi = P::lit(vx[i]);
    T vyi = P::lit(vy[i]);
    T vzi = P::lit(vz[i]);
    T v2 = P::fma(vxi, vxi, P::fma(vyi, vyi, P::sqr(vzi)));
    ke_out[i] = P::to_double(P::mul(v2, P::lit(mass_val)));
}

// ============================================================================
// Device State & Execution Helpers (CCCL Runtime)
// ============================================================================

struct MiniMdDeviceState {
    MiniMdConfig cfg;
    cuda::device_buffer<double> d_x0, d_y0, d_z0;
    cuda::device_buffer<double> d_vx0, d_vy0, d_vz0;
    cuda::device_buffer<double> d_x, d_y, d_z;
    cuda::device_buffer<Pos4> d_pos0, d_pos, d_pos_fp;
    cuda::device_buffer<double> d_vx, d_vy, d_vz;
    cuda::device_buffer<double> d_fx, d_fy, d_fz;
    cuda::device_buffer<double> d_eng, d_vir, d_ke;
    cuda::device_buffer<double> d_frho_spline;
    cuda::device_buffer<Pos4> d_rhor_rho_spline, d_eam_force_spline;
    cuda::device_buffer<int> d_numneigh, d_neighbors, d_overflow;
    cuda::device_buffer<uint32_t> d_bin_in, d_bin_out;
    cuda::device_buffer<int> d_idx_in, d_idx_out;
    cuda::device_buffer<int> d_bin_start, d_bin_end;
    cuda::device_buffer<std::byte> d_sort_temp;
    std::size_t sort_temp_bytes = 0;

    MiniMdDeviceState(
        const MiniMdHostInit& init,
        cuda::stream_ref stream,
        cuda::device_memory_pool_ref pool
    )
        : cfg(init.cfg),
          d_x0(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_y0(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_z0(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_vx0(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_vy0(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_vz0(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_x(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_y(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_z(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_pos0(cuda::make_buffer<Pos4>(stream, pool, cfg.natoms, cuda::no_init)),
          d_pos(cuda::make_buffer<Pos4>(stream, pool, cfg.natoms, cuda::no_init)),
          d_pos_fp(cuda::make_buffer<Pos4>(stream, pool, cfg.natoms, cuda::no_init)),
          d_vx(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_vy(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_vz(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_fx(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_fy(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_fz(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_eng(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_vir(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_ke(cuda::make_buffer<double>(stream, pool, cfg.natoms, cuda::no_init)),
          d_frho_spline(
              cuda::make_buffer<double>(
                  stream,
                  pool,
                  std::max<std::size_t>(init.eam.frho_spline.size(), 1),
                  cuda::no_init
              )
          ),
          d_rhor_rho_spline(
              cuda::make_buffer<Pos4>(
                  stream,
                  pool,
                  std::max<std::size_t>(static_cast<std::size_t>(cfg.nr) + 1, 1),
                  cuda::no_init
              )
          ),
          d_eam_force_spline(
              cuda::make_buffer<Pos4>(
                  stream,
                  pool,
                  std::max<std::size_t>((static_cast<std::size_t>(cfg.nr) + 1) * 3, 1),
                  cuda::no_init
              )
          ),
          d_numneigh(cuda::make_buffer<int>(stream, pool, cfg.natoms, cuda::no_init)),
          d_neighbors(
              cuda::make_buffer<int>(
                  stream,
                  pool,
                  static_cast<std::size_t>(cfg.natoms) * kMaxNeigh,
                  cuda::no_init
              )
          ),
          d_overflow(cuda::make_buffer<int>(stream, pool, 1, cuda::no_init)),
          d_bin_in(cuda::make_buffer<uint32_t>(stream, pool, cfg.natoms, cuda::no_init)),
          d_bin_out(cuda::make_buffer<uint32_t>(stream, pool, cfg.natoms, cuda::no_init)),
          d_idx_in(cuda::make_buffer<int>(stream, pool, cfg.natoms, cuda::no_init)),
          d_idx_out(cuda::make_buffer<int>(stream, pool, cfg.natoms, cuda::no_init)),
          d_bin_start(cuda::make_buffer<int>(stream, pool, cfg.nbins, cuda::no_init)),
          d_bin_end(cuda::make_buffer<int>(stream, pool, cfg.nbins, cuda::no_init)),
          d_sort_temp(cuda::make_buffer<std::byte>(stream, pool, 1, cuda::no_init)) {
        const auto n = static_cast<std::size_t>(cfg.natoms);
        std::vector<Pos4> h_pos0(n);
        for (std::size_t i = 0; i < n; ++i) {
            h_pos0[i] = make_pos4(init.x[i], init.y[i], init.z[i], 0.0);
        }
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{init.x}, cuda::std::span<double>{d_x0.data(), n}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{init.y}, cuda::std::span<double>{d_y0.data(), n}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{init.z}, cuda::std::span<double>{d_z0.data(), n}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const Pos4>{h_pos0}, cuda::std::span<Pos4>{d_pos0.data(), n}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{init.vx}, cuda::std::span<double>{d_vx0.data(), n}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{init.vy}, cuda::std::span<double>{d_vy0.data(), n}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{init.vz}, cuda::std::span<double>{d_vz0.data(), n}
        );
        if (!init.eam.frho_spline.empty()) {
            const auto nr_cnt = static_cast<std::size_t>(cfg.nr) + 1;
            std::vector<Pos4> h_rhor_rho(nr_cnt);
            std::vector<Pos4> h_eam_force(nr_cnt * 3);
            for (std::size_t m = 0; m < nr_cnt; ++m) {
                const double* rsp = &init.eam.rhor_spline[m * 7];
                const double* zsp = &init.eam.z2r_spline[m * 7];
                h_rhor_rho[m] = make_pos4(rsp[3], rsp[4], rsp[5], rsp[6]);
                h_eam_force[m * 3 + 0] = make_pos4(rsp[0], rsp[1], rsp[2], 0.0);
                h_eam_force[m * 3 + 1] = make_pos4(zsp[0], zsp[1], zsp[2], 0.0);
                h_eam_force[m * 3 + 2] = make_pos4(zsp[3], zsp[4], zsp[5], zsp[6]);
            }
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{init.eam.frho_spline},
                cuda::std::span<double>{d_frho_spline.data(), init.eam.frho_spline.size()}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const Pos4>{h_rhor_rho},
                cuda::std::span<Pos4>{d_rhor_rho_spline.data(), h_rhor_rho.size()}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const Pos4>{h_eam_force},
                cuda::std::span<Pos4>{d_eam_force_spline.data(), h_eam_force.size()}
            );
        }

        cudaError_t err = cub::DeviceRadixSort::SortPairs(
            nullptr,
            sort_temp_bytes,
            d_bin_in.data(),
            d_bin_out.data(),
            d_idx_in.data(),
            d_idx_out.data(),
            cfg.natoms,
            0,
            16,
            stream.get()
        );
        if (err != cudaSuccess) {
            throw std::runtime_error(
                std::string("CUB SortPairs temp query failed: ") + cudaGetErrorString(err)
            );
        }
        d_sort_temp = cuda::make_buffer<std::byte>(
            stream, pool, std::max<std::size_t>(sort_temp_bytes, 1), cuda::no_init
        );
        // Ensure async copies from temporary host Pos4 staging buffers complete before return.
        stream.sync();
    }

    void reset(cuda::stream_ref stream) {
        const auto n = static_cast<std::size_t>(cfg.natoms);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_x0.data(), n},
            cuda::std::span<double>{d_x.data(), n}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_y0.data(), n},
            cuda::std::span<double>{d_y.data(), n}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_z0.data(), n},
            cuda::std::span<double>{d_z.data(), n}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const Pos4>{d_pos0.data(), n},
            cuda::std::span<Pos4>{d_pos.data(), n}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_vx0.data(), n},
            cuda::std::span<double>{d_vx.data(), n}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_vy0.data(), n},
            cuda::std::span<double>{d_vy.data(), n}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_vz0.data(), n},
            cuda::std::span<double>{d_vz.data(), n}
        );
        cuda::fill_bytes(stream, cuda::std::span<int>{d_overflow.data(), 1}, std::uint8_t{0});
    }
};

template <typename P>
inline void rebuild_neighbors(MiniMdDeviceState& st, cuda::stream_ref stream) {
    const auto& c = st.cfg;
    const auto launch_cfg = cuda::distribute<kBlockSize>(c.natoms);
    cuda::launch(
        stream,
        launch_cfg,
        k_compute_bin_id<P>,
        st.d_x.data(),
        st.d_y.data(),
        st.d_z.data(),
        st.d_bin_in.data(),
        st.d_idx_in.data(),
        c.natoms,
        static_cast<double>(c.nbinx) / c.box_x,
        static_cast<double>(c.nbiny) / c.box_y,
        static_cast<double>(c.nbinz) / c.box_z,
        c.nbinx,
        c.nbiny,
        c.nbinz
    );
    cudaError_t err = cub::DeviceRadixSort::SortPairs(
        st.d_sort_temp.data(),
        st.sort_temp_bytes,
        st.d_bin_in.data(),
        st.d_bin_out.data(),
        st.d_idx_in.data(),
        st.d_idx_out.data(),
        c.natoms,
        0,
        16,
        stream.get()
    );
    if (err != cudaSuccess) {
        throw std::runtime_error(std::string("CUB SortPairs failed: ") + cudaGetErrorString(err));
    }
    const auto nbins_sz = static_cast<std::size_t>(c.nbins);
    cuda::fill_bytes(
        stream, cuda::std::span<int>{st.d_bin_start.data(), nbins_sz}, std::uint8_t{0}
    );
    cuda::fill_bytes(stream, cuda::std::span<int>{st.d_bin_end.data(), nbins_sz}, std::uint8_t{0});
    cuda::launch(
        stream,
        launch_cfg,
        k_find_bin_bounds,
        st.d_bin_out.data(),
        st.d_bin_start.data(),
        st.d_bin_end.data(),
        c.natoms
    );
    cuda::launch(
        stream,
        cuda::distribute<kBuildBlockSize>(c.natoms * kBuildGroup),
        k_build_neighbors<P>,
        st.d_pos.data(),
        st.d_bin_out.data(),
        st.d_idx_out.data(),
        st.d_bin_start.data(),
        st.d_bin_end.data(),
        st.d_numneigh.data(),
        st.d_neighbors.data(),
        st.d_overflow.data(),
        c.natoms,
        0,
        c.natoms,
        c.box_x,
        c.box_y,
        c.box_z,
        c.half_box_x,
        c.half_box_y,
        c.half_box_z,
        c.cutneighsq,
        c.nbinx,
        c.nbiny,
        c.nbinz
    );
}

inline int dualpipe_split(int n, int nat_pct, int align) noexcept {
    int s = ((n * nat_pct) / 100 / align) * align;
    return std::max(0, std::min(s, n));
}

inline void rebuild_neighbors_dualpipe(
    MiniMdDeviceState& st,
    dual_pipe::runner& runner,
    cuda::stream_ref stream
) {
    using Nat = policies::Native;
    using Emu = policies::Unpacked<ufp64>;
    const auto& c = st.cfg;
    const auto launch_cfg = cuda::distribute<kBlockSize>(c.natoms);
    cuda::launch(
        stream,
        launch_cfg,
        k_compute_bin_id<Nat>,
        st.d_x.data(),
        st.d_y.data(),
        st.d_z.data(),
        st.d_bin_in.data(),
        st.d_idx_in.data(),
        c.natoms,
        static_cast<double>(c.nbinx) / c.box_x,
        static_cast<double>(c.nbiny) / c.box_y,
        static_cast<double>(c.nbinz) / c.box_z,
        c.nbinx,
        c.nbiny,
        c.nbinz
    );
    cudaError_t err = cub::DeviceRadixSort::SortPairs(
        st.d_sort_temp.data(),
        st.sort_temp_bytes,
        st.d_bin_in.data(),
        st.d_bin_out.data(),
        st.d_idx_in.data(),
        st.d_idx_out.data(),
        c.natoms,
        0,
        16,
        stream.get()
    );
    if (err != cudaSuccess) {
        throw std::runtime_error(std::string("CUB SortPairs failed: ") + cudaGetErrorString(err));
    }
    const auto nbins_sz = static_cast<std::size_t>(c.nbins);
    cuda::fill_bytes(
        stream, cuda::std::span<int>{st.d_bin_start.data(), nbins_sz}, std::uint8_t{0}
    );
    cuda::fill_bytes(stream, cuda::std::span<int>{st.d_bin_end.data(), nbins_sz}, std::uint8_t{0});
    cuda::launch(
        stream,
        launch_cfg,
        k_find_bin_bounds,
        st.d_bin_out.data(),
        st.d_bin_start.data(),
        st.d_bin_end.data(),
        c.natoms
    );
    const int split = dualpipe_split(c.natoms, 38, kBuildBlockSize / kBuildGroup);
    const int sms = runner.multiprocessor_count();
    const int nat_work = (split * kBuildGroup + kBuildBlockSize - 1) / kBuildBlockSize;
    const int emu_work = ((c.natoms - split) * kBuildGroup + kBuildBlockSize - 1) / kBuildBlockSize;
    const int max_nat_ctas = sms * 5;
    const int max_emu_ctas = sms * 10;
    runner.launch_split(
        stream,
        [&](cuda::stream_ref s) {
            if (split > 0) {
                auto launch_nat = [&](auto kernel, int ctas) {
                    cuda::launch(
                        s,
                        cuda::make_config(
                            cuda::grid_dims(ctas), cuda::block_dims<kBuildBlockSize>()
                        ),
                        kernel,
                        st.d_pos.data(),
                        st.d_bin_out.data(),
                        st.d_idx_out.data(),
                        st.d_bin_start.data(),
                        st.d_bin_end.data(),
                        st.d_numneigh.data(),
                        st.d_neighbors.data(),
                        st.d_overflow.data(),
                        c.natoms,
                        0,
                        split,
                        c.box_x,
                        c.box_y,
                        c.box_z,
                        c.half_box_x,
                        c.half_box_y,
                        c.half_box_z,
                        c.cutneighsq,
                        c.nbinx,
                        c.nbiny,
                        c.nbinz
                    );
                };
                if (nat_work <= max_nat_ctas) {
                    launch_nat(k_build_neighbors<Nat, false>, nat_work);
                } else {
                    launch_nat(k_build_neighbors<Nat, true>, sms * 4);
                }
            }
        },
        [&](cuda::stream_ref s) {
            if (split < c.natoms) {
                auto launch_emu = [&](auto kernel, int ctas) {
                    cuda::launch(
                        s,
                        cuda::make_config(
                            cuda::grid_dims(ctas), cuda::block_dims<kBuildBlockSize>()
                        ),
                        kernel,
                        st.d_pos.data(),
                        st.d_bin_out.data(),
                        st.d_idx_out.data(),
                        st.d_bin_start.data(),
                        st.d_bin_end.data(),
                        st.d_numneigh.data(),
                        st.d_neighbors.data(),
                        st.d_overflow.data(),
                        c.natoms,
                        split,
                        c.natoms,
                        c.box_x,
                        c.box_y,
                        c.box_z,
                        c.half_box_x,
                        c.half_box_y,
                        c.half_box_z,
                        c.cutneighsq,
                        c.nbinx,
                        c.nbiny,
                        c.nbinz
                    );
                };
                if (emu_work <= max_emu_ctas) {
                    launch_emu(k_build_neighbors<Emu, false>, emu_work);
                } else {
                    launch_emu(k_build_neighbors<Emu, true>, max_emu_ctas);
                }
            }
        }
    );
}

inline MiniMdThermo read_thermo(MiniMdDeviceState& st, cuda::stream& stream) {
    const auto n = static_cast<std::size_t>(st.cfg.natoms);
    std::vector<double> h_eng(n), h_vir(n), h_ke(n);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_eng.data(), n}, cuda::std::span<double>{h_eng}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_vir.data(), n}, cuda::std::span<double>{h_vir}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_ke.data(), n}, cuda::std::span<double>{h_ke}
    );
    stream.sync();

    double sum_eng = 0.0, sum_vir = 0.0, sum_ke = 0.0;
    for (std::size_t i = 0; i < n; ++i) {
        sum_eng += h_eng[i];
        sum_vir += h_vir[i];
        sum_ke += h_ke[i];
    }

    const auto& c = st.cfg;
    MiniMdThermo out{};
    out.temp = sum_ke * c.t_scale;
    out.pressure = (out.temp * c.dof_boltz + sum_vir) * c.p_scale;
    if (c.style == Style::LJ) {
        out.pot_eng_mmd = sum_eng / static_cast<double>(c.natoms);
        out.tot_eng_per_atom = (0.5 * sum_ke + sum_eng) / static_cast<double>(c.natoms);
    } else {
        out.pot_eng_mmd = (2.0 * sum_eng) * c.e_scale / static_cast<double>(c.natoms);
        out.tot_eng_per_atom = (0.5 * c.mvv2e * sum_ke + sum_eng) / static_cast<double>(c.natoms);
    }
    return out;
}

inline int read_overflow(MiniMdDeviceState& st, cuda::stream& stream) {
    int ov = 0;
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{st.d_overflow.data(), 1}, cuda::std::span<int>{&ov, 1}
    );
    stream.sync();
    return ov;
}

}  // namespace fp64_emu::minimd
