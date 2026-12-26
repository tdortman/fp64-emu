// Host CPU OpenMP native IEEE-754 binary64 baseline across all 5 bit-exact applications.
//
// Compiled with -O3 -march=x86-64-v3 -fopenmp -fno-fast-math -ffp-contract=off (explicit std::fma
// where GPU kernels call P::fma) so floating-point semantics match the GPU Native_FP64 kernels.
// Supports `--md <path>` to write a Markdown report with CPU metadata, thread count, and timings.

#include <omp.h>

#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <random>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

namespace {

struct BenchResult {
    std::string suite;
    std::string workload;
    double median_ms = 0.0;
    double min_ms = 0.0;
    double max_ms = 0.0;
    int iters = 0;
    std::string notes;
};

template <typename Fn>
BenchResult
time_fn(const std::string& suite, const std::string& workload, int warmup, int runs, Fn&& fn) {
    for (int i = 0; i < warmup; ++i) fn();
    std::vector<double> samples;
    samples.reserve(static_cast<std::size_t>(runs));
    for (int i = 0; i < runs; ++i) {
        auto t0 = std::chrono::steady_clock::now();
        fn();
        auto t1 = std::chrono::steady_clock::now();
        samples.push_back(std::chrono::duration<double, std::milli>(t1 - t0).count());
    }
    std::sort(samples.begin(), samples.end());
    BenchResult r{};
    r.suite = suite;
    r.workload = workload;
    r.min_ms = samples.front();
    r.max_ms = samples.back();
    r.median_ms = samples[samples.size() / 2];
    r.iters = runs;
    return r;
}

std::string cpu_model_name() {
    std::ifstream in("/proc/cpuinfo");
    std::string line;
    while (std::getline(in, line)) {
        if (line.rfind("model name", 0) == 0) {
            auto pos = line.find(':');
            if (pos != std::string::npos) {
                std::string val = line.substr(pos + 1);
                while (!val.empty() && (val.front() == ' ' || val.front() == '\t'))
                    val.erase(val.begin());
                return val;
            }
        }
    }
    return "Unknown CPU";
}

// ============================================================================
// 1. miniMD (LJ_32k, EAM_32k)
// ============================================================================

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

// ============================================================================
// 2. NPB EP Class B
// ============================================================================

namespace ep_cpu {

constexpr uint64_t kLcgMult = 1220703125ULL;
constexpr uint64_t kLcgSeed = 271828183ULL;
constexpr uint64_t kLcgMask = (1ULL << 46) - 1;
constexpr int kLogPairsPerThread = 11;
constexpr int kM = 30;
constexpr double kRefSx = 4.033815542441498e+4;
constexpr double kRefSy = -2.660669192809235e+4;

double split_double(double x, int& k) {
    auto bits = std::bit_cast<uint64_t>(x);
    int hx = static_cast<int>(static_cast<uint32_t>(bits >> 32));
    k = (hx >> 20) - 1023;
    hx &= 0x000FFFFF;
    int i = (hx + 0x95F64) & 0x100000;
    k += i >> 20;
    auto new_hi = static_cast<uint32_t>(hx | (i ^ 0x3FF00000));
    return std::bit_cast<double>(
        (static_cast<uint64_t>(new_hi) << 32) | static_cast<uint32_t>(bits)
    );
}

// fdlibm e_log.c, for normal x > 0.
/*
 * ====================================================
 * Copyright (C) 1993 by Sun Microsystems, Inc. All rights reserved.
 *
 * Developed at SunSoft, a Sun Microsystems, Inc. business.
 * Permission to use, copy, modify, and distribute this
 * software is freely granted, provided that this notice
 * is preserved.
 * ====================================================
 */
double fdlibm_log(double x) {
    int k = 0;
    double m = split_double(x, k);
    auto kt = static_cast<double>(k);
    double f = m - 1.0;
    double s = f / (m + 1.0);
    double z = s * s;
    double r = 1.479819860511658591e-01;
    r = std::fma(r, z, 1.531383769920937332e-01);
    r = std::fma(r, z, 1.818357216161805012e-01);
    r = std::fma(r, z, 2.222219843214978396e-01);
    r = std::fma(r, z, 2.857142874366239149e-01);
    r = std::fma(r, z, 3.999999999940941908e-01);
    r = std::fma(r, z, 6.666666666666735130e-01);
    r = r * z;
    double hfsq = (0.5 * f) * f;
    double tail = std::fma(s, hfsq + r, kt * 1.90821492927058770002e-10);
    return std::fma(kt, 6.93147180369123816490e-01, f - (hfsq - tail));
}

inline double from_uniform(uint64_t s) {
    auto two_plus = std::bit_cast<double>(0x4000000000000000ULL | (s << 6));
    return two_plus - 3.0;
}

BenchResult bench() {
    constexpr std::size_t kChunks = std::size_t{1} << (kM - kLogPairsPerThread);
    std::vector<double> sx_arr(kChunks), sy_arr(kChunks);
    auto run = [&] {
        // clang-format off
        _Pragma("omp parallel for default(none) shared(kChunks, kLcgSeed, kLcgMult, kLcgMask, kLogPairsPerThread, sx_arr, sy_arr) schedule(static)")
        // clang-format on
        for (std::size_t chunk = 0; chunk < kChunks; ++chunk) {
            uint64_t s = kLcgSeed, power = kLcgMult;
            for (uint64_t n = chunk << (kLogPairsPerThread + 1); n != 0; n >>= 1) {
                if (n & 1) s *= power;
                power *= power;
            }
            s &= kLcgMask;
            double sx = 0.0, sy = 0.0;
            for (int i = 0; i < (1 << kLogPairsPerThread); ++i) {
                s = (s * kLcgMult) & kLcgMask;
                double x1 = from_uniform(s);
                s = (s * kLcgMult) & kLcgMask;
                double x2 = from_uniform(s);
                double t1 = std::fma(x1, x1, x2 * x2);
                if (t1 <= 1.0) {
                    double t2 = std::sqrt((-2.0 * fdlibm_log(t1)) / t1);
                    sx += x1 * t2;
                    sy += x2 * t2;
                }
            }
            sx_arr[chunk] = sx;
            sy_arr[chunk] = sy;
        }
    };
    auto res = time_fn("NPB EP", "Class B", 1, 3, run);
    double sx = 0.0, sy = 0.0;
    for (std::size_t i = 0; i < kChunks; ++i) {
        sx += sx_arr[i];
        sy += sy_arr[i];
    }
    double err = std::max(std::fabs(sx / kRefSx - 1.0), std::fabs(sy / kRefSy - 1.0));
    if (!(err <= 1e-8)) throw std::runtime_error("CPU NPB EP failed verification");
    char buf[96];
    std::snprintf(buf, sizeof(buf), "rel_err=%.1e", err);
    res.notes = buf;
    return res;
}

}  // namespace ep_cpu

// ============================================================================
// 3. Burrau 3-body Yoshida-4
// ============================================================================

namespace chaotic_cpu {

constexpr int kGrid = 128;
constexpr int kTraj = kGrid * kGrid;
constexpr int kSteps = 35000;

inline double energy(const double q[6], const double v[6], const double m[3], double eps2) {
    double kin = 0.0;
    for (int i = 0; i < 3; ++i) {
        double v2 = std::fma(v[2 * i], v[2 * i], v[2 * i + 1] * v[2 * i + 1]);
        kin = std::fma(m[i], v2, kin);
    }
    kin *= 0.5;
    double pot = 0.0;
    constexpr int pi[3] = {0, 0, 1}, pj[3] = {1, 2, 2};
    for (int p = 0; p < 3; ++p) {
        double dx = q[2 * pj[p]] - q[2 * pi[p]];
        double dy = q[2 * pj[p] + 1] - q[2 * pi[p] + 1];
        double r2 = std::fma(dx, dx, std::fma(dy, dy, eps2));
        pot -= (m[pi[p]] * m[pj[p]]) / std::sqrt(r2);
    }
    return kin + pot;
}

inline void
pair_force(double qxi, double qyi, double qxj, double qyj, double eps2, double& fx, double& fy) {
    double dx = qxj - qxi, dy = qyj - qyi;
    double r2 = std::fma(dx, dx, std::fma(dy, dy, eps2));
    double inv3 = 1.0 / (r2 * std::sqrt(r2));
    fx = dx * inv3;
    fy = dy * inv3;
}

BenchResult bench() {
    constexpr double kW1 = 1.3512071919596577718181151794854;
    constexpr double kW0 = -1.7024143839193153215916254389396;
    constexpr double kDt = 0.002, kEps2 = 0.01;
    const double c0 = (0.5 * kW1) * kDt, c1 = (0.5 * (kW0 + kW1)) * kDt;
    const double d0 = kW1 * kDt, d1 = kW0 * kDt;
    const double m[3] = {3.0, 4.0, 5.0};
    std::vector<double> max_de_arr(kTraj);
    std::vector<int> esc_arr(kTraj);

    auto run = [&] {
        // clang-format off
        _Pragma("omp parallel for default(none) shared(kTraj, kGrid, kSteps, kEps2, c0, c1, d0, d1, m, max_de_arr, esc_arr) schedule(static)")
        // clang-format on
        for (int idx = 0; idx < kTraj; ++idx) {
            int iy = idx / kGrid, ix = idx % kGrid;
            double dx0 = -0.15 + 0.30 * (static_cast<double>(ix) / static_cast<double>(kGrid - 1));
            double dy0 = -0.15 + 0.30 * (static_cast<double>(iy) / static_cast<double>(kGrid - 1));
            double q[6] = {1.0 + dx0, 3.0 + dy0, -2.0, -1.0, 1.0, -1.0};
            double v[6] = {0.0, 0.0, 0.0, 0.0, 0.0, 0.0};
            double e0 = energy(q, v, m, kEps2);
            for (int step = 0; step < kSteps; ++step) {
                for (int s = 0; s < 3; ++s) {
                    double cs = (s == 0) ? c0 : c1;
                    for (int i = 0; i < 6; ++i) q[i] = std::fma(cs, v[i], q[i]);
                    double fx01, fy01, fx02, fy02, fx12, fy12;
                    pair_force(q[0], q[1], q[2], q[3], kEps2, fx01, fy01);
                    pair_force(q[0], q[1], q[4], q[5], kEps2, fx02, fy02);
                    pair_force(q[2], q[3], q[4], q[5], kEps2, fx12, fy12);
                    double a[6] = {
                        std::fma(m[2], fx02, m[1] * fx01),
                        std::fma(m[2], fy02, m[1] * fy01),
                        std::fma(m[2], fx12, -m[0] * fx01),
                        std::fma(m[2], fy12, -m[0] * fy01),
                        std::fma(-m[1], fx12, -m[0] * fx02),
                        std::fma(-m[1], fy12, -m[0] * fy02),
                    };
                    double ds = (s == 1) ? d1 : d0;
                    for (int i = 0; i < 6; ++i) v[i] = std::fma(ds, a[i], v[i]);
                }
                for (int i = 0; i < 6; ++i) q[i] = std::fma(c0, v[i], q[i]);
            }
            double e_end = energy(q, v, m, kEps2);
            max_de_arr[idx] = std::fabs(e_end - e0) / std::fabs(e0);
            auto d2 = [&](int i, int j) {
                double dx = q[2 * j] - q[2 * i], dy = q[2 * j + 1] - q[2 * i + 1];
                return std::fma(dx, dx, dy * dy);
            };
            double d01 = d2(0, 1), d02 = d2(0, 2), d12 = d2(1, 2);
            double r0 = std::min(d01, d02), r1 = std::min(d01, d12), r2 = std::min(d02, d12);
            int esc = 0;
            double best = r0;
            if (r1 > best) {
                best = r1;
                esc = 1;
            }
            if (r2 > best) esc = 2;
            esc_arr[idx] = esc;
        }
    };
    auto res = time_fn("Burrau 3-body", "16384x35000", 1, 3, run);
    double max_de = 0.0;
    int counts[3] = {0, 0, 0};
    for (int i = 0; i < kTraj; ++i) {
        max_de = std::max(max_de, max_de_arr[i]);
        ++counts[esc_arr[i]];
    }
    if (!(max_de < 1e-3)) throw std::runtime_error("CPU Burrau 3-body energy error too high");
    char buf[128];
    std::snprintf(
        buf, sizeof(buf), "max|dE/E0|=%.2e, esc=(%d,%d,%d)", max_de, counts[0], counts[1], counts[2]
    );
    res.notes = buf;
    return res;
}

}  // namespace chaotic_cpu

// ============================================================================
// 4. Stiff ODE RODAS5P (E5, Robertson)
// ============================================================================

namespace stiff_cpu {

constexpr int kCells = 16384;
constexpr double kGamma = 0.21193756319429014;
constexpr double kATbl[6][5] = {
    {0.0, 0.0, 0.0, 0.0, 0.0},
    {3.0, 0.0, 0.0, 0.0, 0.0},
    {2.849394379747939, 0.45842242204463923, 0.0, 0.0, 0.0},
    {-6.954028509809101, 2.489845061869568, -10.358996098473584, 0.0, 0.0},
    {2.8029986275628964, 0.5072464736228206, -0.3988312541770524, -0.04721187230404641, 0.0},
    {-7.502846399306121,
     2.561846144803919,
     -11.627539656261098,
     -0.18268767659942256,
     0.030198172008377946},
};
constexpr double kCTbl[8][7] = {
    {0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0},
    {-14.155112264123755, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0},
    {-17.97296035885952, -2.859693295451294, 0.0, 0.0, 0.0, 0.0, 0.0},
    {147.12150275711716, -1.41221402718213, 71.68940251302358, 0.0, 0.0, 0.0, 0.0},
    {165.43517024871676, -0.4592823456491126, 42.90938336958603, -5.961986721573306, 0.0, 0.0, 0.0},
    {24.854864614690072,
     -3.0009227002832186,
     47.4931110020768,
     5.5814197821558125,
     -0.6610691825249471,
     0.0,
     0.0},
    {30.91273214028599,
     -3.1208243349937974,
     77.79954646070892,
     34.28646028294783,
     -19.097331116725623,
     -28.087943162872662,
     0.0},
    {37.80277123390563,
     -3.2571969029072276,
     112.26918849496327,
     66.9347231244047,
     -40.06618937091002,
     -54.66780262877968,
     -9.48861652309627},
};

inline double fifth_root(double a) {
    double y = std::sqrt(std::sqrt(a));
    for (int i = 0; i < 4; ++i) {
        double y2 = y * y;
        double y5 = y2 * y2 * y;
        y = y * (std::fma(2.0, y5, 3.0 * a) / std::fma(3.0, y5, 2.0 * a));
    }
    return y;
}

template <int N>
bool lu_factor(double U[N][N], int piv[N]) {
    for (int i = 0; i < N; ++i) piv[i] = i;
    for (int col = 0; col < N; ++col) {
        int p = col;
        double best = std::fabs(U[col][col]);
        for (int row = col + 1; row < N; ++row) {
            double cand = std::fabs(U[row][col]);
            if (cand > best) {
                best = cand;
                p = row;
            }
        }
        if (!std::isfinite(best) || best == 0.0) return false;
        if (p != col) {
            for (int j = 0; j < N; ++j) std::swap(U[col][j], U[p][j]);
            std::swap(piv[col], piv[p]);
        }
        double inv = 1.0 / U[col][col];
        for (int row = col + 1; row < N; ++row) {
            double fac = U[row][col] * inv;
            U[row][col] = fac;
            for (int j = col + 1; j < N; ++j) U[row][j] -= fac * U[col][j];
        }
    }
    return true;
}

template <int N>
void lu_solve(const double U[N][N], const int piv[N], const double b[N], double x[N]) {
    for (int i = 0; i < N; ++i) x[i] = b[piv[i]];
    for (int row = 1; row < N; ++row) {
        double s = x[row];
        for (int j = 0; j < row; ++j) s -= U[row][j] * x[j];
        x[row] = s;
    }
    for (int row = N - 1; row >= 0; --row) {
        double s = x[row];
        for (int j = row + 1; j < N; ++j) s -= U[row][j] * x[j];
        x[row] = s / U[row][row];
    }
}

struct Params {
    double s0, s1, s2;
};

struct E5 {
    static constexpr int kDim = 4, kMaxSteps = 2500;
    static constexpr double kTEnd = 1e13, kH0 = 1e-5, kRtol = 1e-7;
    static constexpr double kAtol[4] = {1e-24, 1e-24, 1e-24, 1e-24};
    static constexpr double kY0[4] = {1.76e-3, 0.0, 0.0, 0.0};
    struct Rates {
        double a0, b0, c0, mc;
    };
    static Rates make_rates(Params p) {
        double c0 = 1.13e3 * p.s2;
        return {7.89e-10 * p.s0, 1.1e7 * p.s1, c0, 1e6 * c0};
    }
    static void rhs(const Rates& r, const double y[4], double dy[4]) {
        double t1 = r.a0 * y[0], t2 = r.b0 * (y[0] * y[2]);
        double t3 = r.mc * (y[1] * y[2]), t4 = r.c0 * y[3];
        dy[0] = -t1 - t2;
        dy[1] = t1 - t3;
        dy[2] = ((t1 - t2) - t3) + t4;
        dy[3] = t2 - t4;
    }
    static void neg_jac(const Rates& r, const double y[4], double M[4][4]) {
        double b3 = r.b0 * y[2], b1 = r.b0 * y[0], m3 = r.mc * y[2], m2 = r.mc * y[1];
        M[0][0] = r.a0 + b3;
        M[0][1] = 0.0;
        M[0][2] = b1;
        M[0][3] = 0.0;
        M[1][0] = -r.a0;
        M[1][1] = m3;
        M[1][2] = m2;
        M[1][3] = 0.0;
        M[2][0] = b3 - r.a0;
        M[2][1] = m3;
        M[2][2] = b1 + m2;
        M[2][3] = -r.c0;
        M[3][0] = -b3;
        M[3][1] = 0.0;
        M[3][2] = -b1;
        M[3][3] = r.c0;
    }
};

struct Robertson {
    static constexpr int kDim = 3, kMaxSteps = 2500;
    static constexpr double kTEnd = 1e11, kH0 = 1e-6, kRtol = 1e-8;
    static constexpr double kAtol[3] = {1e-11, 1e-15, 1e-11};
    static constexpr double kY0[3] = {1.0, 0.0, 0.0};
    struct Rates {
        double k1, k2, k3;
    };
    static Rates make_rates(Params p) {
        return {0.04 * p.s0, 1e4 * p.s1, 3e7 * p.s2};
    }
    static void rhs(const Rates& r, const double y[3], double dy[3]) {
        double t1 = r.k1 * y[0], t2 = r.k2 * (y[1] * y[2]), t3 = r.k3 * (y[1] * y[1]);
        dy[0] = t2 - t1;
        dy[1] = (t1 - t2) - t3;
        dy[2] = t3;
    }
    static void neg_jac(const Rates& r, const double y[3], double M[3][3]) {
        double a = r.k2 * y[2], b = r.k2 * y[1], c = 2.0 * (r.k3 * y[1]);
        M[0][0] = r.k1;
        M[0][1] = -a;
        M[0][2] = -b;
        M[1][0] = -r.k1;
        M[1][1] = a + c;
        M[1][2] = b;
        M[2][0] = 0.0;
        M[2][1] = -c;
        M[2][2] = 0.0;
    }
};

template <typename Problem>
BenchResult bench_problem(const char* name) {
    constexpr int N = Problem::kDim;
    std::vector<Params> params(kCells);
    params[0] = {1.0, 1.0, 1.0};
    std::mt19937_64 rng(20270402);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(0.85, 1.15);
    for (int i = 1; i < kCells; ++i) params[i] = {dist(rng), dist(rng), dist(rng)};

    std::vector<int> status_arr(kCells, 1);
    std::vector<int> steps_arr(kCells, 0);
    auto run = [&] {
        // clang-format off
        _Pragma("omp parallel for default(none) shared(kCells, kGamma, kATbl, kCTbl, params, status_arr, steps_arr) schedule(dynamic, 16)")
        // clang-format on
        for (int idx = 0; idx < kCells; ++idx) {
            auto rates = Problem::make_rates(params[idx]);
            double y[N];
            for (int i = 0; i < N; ++i) y[i] = Problem::kY0[i];
            double t = 0.0, h = Problem::kH0;
            int acc = 0, rej = 0, status = 1;
            double k_arr[7][N];
            for (int step = 0; step < Problem::kMaxSteps; ++step) {
                if (t >= Problem::kTEnd) {
                    status = 0;
                    break;
                }
                if (t + h > Problem::kTEnd) h = Problem::kTEnd - t;
                if (!(t + h > t)) {
                    status = 1;
                    break;
                }
                double M[N][N];
                Problem::neg_jac(rates, y, M);
                double gh_inv = 1.0 / (kGamma * h);
                for (int i = 0; i < N; ++i) M[i][i] += gh_inv;
                int piv[N];
                if (!lu_factor<N>(M, piv)) {
                    status = 2;
                    break;
                }
                double h_inv = 1.0 / h;
                double y_st[N]{}, k7[N]{};
                for (int s = 0; s < 8; ++s) {
                    if (s == 0) {
                        for (int i = 0; i < N; ++i) y_st[i] = y[i];
                    } else if (s <= 5) {
                        for (int i = 0; i < N; ++i) y_st[i] = y[i];
                        for (int j = 0; j < s; ++j) {
                            double aj = kATbl[s][j];
                            for (int i = 0; i < N; ++i) y_st[i] += aj * k_arr[j][i];
                        }
                    } else {
                        for (int i = 0; i < N; ++i) y_st[i] += k_arr[s - 1][i];
                    }
                    double rhs[N];
                    Problem::rhs(rates, y_st, rhs);
                    for (int j = 0; j < s; ++j) {
                        double cj = kCTbl[s][j] * h_inv;
                        for (int i = 0; i < N; ++i) rhs[i] += cj * k_arr[j][i];
                    }
                    double ks[N];
                    lu_solve<N>(M, piv, rhs, ks);
                    if (s < 7) {
                        for (int i = 0; i < N; ++i) k_arr[s][i] = ks[i];
                    } else {
                        for (int i = 0; i < N; ++i) k7[i] = ks[i];
                    }
                }
                double yn[N];
                bool ok = true;
                for (int i = 0; i < N; ++i) {
                    yn[i] = y_st[i] + k7[i];
                    if (!std::isfinite(yn[i])) ok = false;
                }
                if (!ok) {
                    status = 2;
                    break;
                }
                double s2 = 0.0;
                for (int i = 0; i < N; ++i) {
                    double sc = std::fma(
                        Problem::kRtol,
                        std::max(std::fabs(y[i]), std::fabs(yn[i])),
                        Problem::kAtol[i]
                    );
                    double q = k7[i] / sc;
                    s2 += q * q;
                }
                double err = std::sqrt(s2 * (1.0 / static_cast<double>(N)));
                if (!std::isfinite(err)) {
                    status = 2;
                    break;
                }
                const bool accepted = err <= 1.0;
                if (accepted) {
                    t += h;
                    for (int i = 0; i < N; ++i) y[i] = yn[i];
                    ++acc;
                } else {
                    ++rej;
                }
                double fac;
                if (accepted && err <= 1.89e-4)
                    fac = 6.0;
                else if (!accepted && err >= 59049.0)
                    fac = 0.1;
                else {
                    double raw = 0.9 / fifth_root(err);
                    fac = accepted ? std::min(6.0, std::max(0.2, raw))
                                   : std::max(0.1, std::min(0.5, raw));
                }
                h *= fac;
            }
            if (status == 1 && t >= Problem::kTEnd) status = 0;
            status_arr[idx] = status;
            steps_arr[idx] = acc + rej;
        }
    };
    auto res = time_fn("Stiff ODE", name, 1, 5, run);
    int ok = 0;
    double sum_steps = 0.0;
    for (int i = 0; i < kCells; ++i) {
        if (status_arr[i] == 0) ++ok;
        sum_steps += steps_arr[i];
    }
    if (ok != kCells) throw std::runtime_error(std::string("CPU Stiff ODE failed: ") + name);
    char buf[96];
    std::snprintf(
        buf, sizeof(buf), "converged=%d/%d, mean_steps=%.1f", ok, kCells, sum_steps / kCells
    );
    res.notes = buf;
    return res;
}

}  // namespace stiff_cpu

// ============================================================================
// 5. Shewchuk orient2d
// ============================================================================

namespace orient2d_cpu {

struct Triangle {
    double ax, ay, bx, by, cx, cy;
};
struct IntTriangle {
    int64_t ax, ay, bx, by, cx, cy;
};

int exact_sign(const IntTriangle& t) {
    __int128 det = static_cast<__int128>(t.ax - t.cx) * (t.by - t.cy) -
                   static_cast<__int128>(t.ay - t.cy) * (t.bx - t.cx);
    return (det > 0) - (det < 0);
}

inline void two_sum(double a, double b, double& sum, double& err) {
    double s = a + b;
    double bv = s - a;
    double av = s - bv;
    err = (a - av) + (b - bv);
    sum = s;
}

int8_t orient2d_exact(const Triangle& t) {
    const double lhs[6] = {t.ax, -t.ay, t.bx, -t.by, t.cx, -t.cy};
    const double rhs[6] = {t.by, t.bx, t.cy, t.cx, t.ay, t.ax};
    double e[12];
    for (int k = 0; k < 6; ++k) {
        double p = lhs[k] * rhs[k];
        double terms[2] = {std::fma(lhs[k], rhs[k], -p), p};
        for (int j = 0; j < 2; ++j) {
            double q = terms[j];
            for (int l = 0; l < 2 * k + j; ++l) two_sum(q, e[l], q, e[l]);
            e[2 * k + j] = q;
        }
    }
    int sign = 0;
    for (double val : e) {
        int s = (val > 0.0) - (val < 0.0);
        if (s != 0) sign = s;
    }
    return static_cast<int8_t>(sign);
}

BenchResult bench(const char* input) {
    constexpr int kTriangles = 1 << 20;
    std::vector<Triangle> tris(kTriangles);
    std::vector<int8_t> ref(kTriangles);
    std::vector<int8_t> got(kTriangles);
    std::mt19937_64 rng(20270401);  // NOLINT(cert-msc51-cpp)
    std::uniform_int_distribution<int64_t> coord(0, (1LL << 53) - 1);
    std::uniform_int_distribution<int64_t> base(1LL << 51, 3LL << 51);
    std::uniform_int_distribution<int64_t> step(-(1LL << 25), 1LL << 25);
    std::uniform_int_distribution<int64_t> nudge(-1, 1);
    for (int i = 0; i < kTriangles; ++i) {
        if (std::strcmp(input, "Random") == 0) {
            IntTriangle t{coord(rng), coord(rng), coord(rng), coord(rng), coord(rng), coord(rng)};
            tris[i] = {
                t.ax * 0x1p-53,
                t.ay * 0x1p-53,
                t.bx * 0x1p-53,
                t.by * 0x1p-53,
                t.cx * 0x1p-53,
                t.cy * 0x1p-53
            };
            ref[i] = static_cast<int8_t>(exact_sign(t));
        } else if (std::strcmp(input, "NearCollinear") == 0) {
            int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
            int64_t cx = base(rng), cy = base(rng);
            IntTriangle t{
                cx + s * ux + nudge(rng), cy + s * uy + nudge(rng), cx + r * ux, cy + r * uy, cx, cy
            };
            tris[i] = {
                t.ax * 0x1p-53,
                t.ay * 0x1p-53,
                t.bx * 0x1p-53,
                t.by * 0x1p-53,
                t.cx * 0x1p-53,
                t.cy * 0x1p-53
            };
            ref[i] = static_cast<int8_t>(exact_sign(t));
        } else {
            int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
            int64_t nx = nudge(rng), ny = nudge(rng);
            tris[i] = {
                std::ldexp(static_cast<double>(s * ux), 100),
                std::ldexp(static_cast<double>(s * uy), 100),
                std::ldexp(static_cast<double>(r * ux), 100),
                std::ldexp(static_cast<double>(r * uy), 100),
                std::ldexp(static_cast<double>(nx), -100),
                std::ldexp(static_cast<double>(ny), -100),
            };
            __int128 det = static_cast<__int128>(r - s) *
                           (static_cast<__int128>(ux) * ny - static_cast<__int128>(uy) * nx);
            ref[i] = static_cast<int8_t>((det > 0) - (det < 0));
        }
    }
    auto res = time_fn("orient2d", input, 1, 5, [&] {
        _Pragma("omp parallel for default(none) shared(kTriangles, got, tris) schedule(static)")
        for (int i = 0; i < kTriangles; ++i) got[i] = orient2d_exact(tris[i]);
    });
    int64_t wrong = 0;
    for (int i = 0; i < kTriangles; ++i) wrong += (got[i] != ref[i]);
    if (wrong != 0) throw std::runtime_error(std::string("CPU orient2d wrong signs on ") + input);
    res.notes = "wrong=0";
    return res;
}

}  // namespace orient2d_cpu

}  // namespace

int main(int argc, char** argv) {
    std::string md_path;
    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        if (arg == "--md" && i + 1 < argc) {
            md_path = argv[++i];
        } else if (arg == "--help" || arg == "-h") {
            std::printf("Usage: bench-cpu-native [--md <path>]\n");
            return 0;
        } else {
            std::fprintf(stderr, "Unknown argument: %s\n", arg.c_str());
            return 2;
        }
    }

    const std::string model = cpu_model_name();
    const int threads = omp_get_max_threads();
    std::printf("CPU: %s | OpenMP threads: %d\n", model.c_str(), threads);
    std::printf("Flags: -O3 -march=x86-64-v3 -fopenmp -fno-fast-math -ffp-contract=off\n\n");

    std::vector<BenchResult> results;
    results.push_back(minimd_cpu::bench(minimd_cpu::Style::LJ, "LJ_32k"));
    results.push_back(minimd_cpu::bench(minimd_cpu::Style::EAM, "EAM_32k"));
    results.push_back(ep_cpu::bench());
    results.push_back(chaotic_cpu::bench());
    results.push_back(stiff_cpu::bench_problem<stiff_cpu::Robertson>("Robertson"));
    results.push_back(stiff_cpu::bench_problem<stiff_cpu::E5>("E5"));
    results.push_back(orient2d_cpu::bench("Random"));
    results.push_back(orient2d_cpu::bench("NearCollinear"));
    results.push_back(orient2d_cpu::bench("WideNearCollinear"));

    std::ostringstream md;
    md << "# Host CPU OpenMP Native FP64 Baseline\n\n";
    md << "- CPU: `" << model << "`\n";
    md << "- OpenMP threads: `" << threads << "`\n";
    md << "- Compiler flags: `-O3 -march=x86-64-v3 -fopenmp -fno-fast-math -ffp-contract=off` "
          "(explicit `std::fma`)\n\n";
    md << "| Benchmark | Workload | Median (ms) | Min (ms) | Max (ms) | Runs | Verification |\n";
    md << "| --- | --- | ---: | ---: | ---: | ---: | --- |\n";
    for (const auto& r : results) {
        char line[256];
        std::snprintf(
            line,
            sizeof(line),
            "| %s | `%s` | %.3f | %.3f | %.3f | %d | %s |\n",
            r.suite.c_str(),
            r.workload.c_str(),
            r.median_ms,
            r.min_ms,
            r.max_ms,
            r.iters,
            r.notes.c_str()
        );
        md << line;
    }

    const std::string out = md.str();
    std::fputs(out.c_str(), stdout);
    if (!md_path.empty()) {
        std::ofstream f(md_path);
        if (!f) throw std::runtime_error("failed to write " + md_path);
        f << out;
    }
    return 0;
}
