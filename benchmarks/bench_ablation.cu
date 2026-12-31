#include "chaotic_ode_kernels.cuh"
#include "minimd_kernels.cuh"
#include "npb_ep_kernels.cuh"
#include "orient2d_kernels.cuh"
#include "stiff_ode_kernels.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <algorithm>
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <map>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

// Data-layout, pack/unpack, and register-pressure ablation across all five application kernels.
// Isolates:
//   - uFP64_Packed (IEEE-754 double storage, unpack/repack on every op) vs uFP64 (unpacked 3-reg)
//   - uFP64_AoS (16 B/elem padded AoS SMEM) vs uFP64 (12 B/elem bank-conflict-free SoA SMEM)

using namespace fp64_emu;
using namespace fp64_emu::policies;

namespace {

void add_text(nvbench::state& state, const char* tag, const char* name, const std::string& val) {
    auto& summary = state.add_summary(tag);
    summary.set_string("name", name);
    summary.set_string("value", val);
}

std::string fmt(const char* spec, double v) {
    char buf[64];
    std::snprintf(buf, sizeof(buf), spec, v);
    return buf;
}

// ============================================================================
// 1. miniMD (LJ_32k, EAM_32k)
// ============================================================================

namespace mmd_ablation {

using namespace fp64_emu::minimd;

constexpr int kCellsAxis = 20;  // 4 * 20^3 = 32,000 atoms
constexpr int kSteps = 100;

using StepFn = void (*)(MiniMdDeviceState&, cuda::stream_ref);
using FullFn = void (*)(MiniMdDeviceState&, cuda::stream_ref, int);

struct PolicyDispatch {
    StepFn step0;
    FullFn run;
};

PolicyDispatch select_policy(const std::string& method) {
    using cuda::fp64emu_high;
    if (method == "Native_FP64") return {run_minimd_step0<Native>, run_minimd_steps<Native>};
    if (method == "uFP64") {
        return {run_minimd_step0<Unpacked<ufp64>>, run_minimd_steps<Unpacked<ufp64>>};
    }
    if (method == "uFP64_Packed") {
        return {run_minimd_step0<PackedUfp64>, run_minimd_steps<PackedUfp64>};
    }
    if (method == "CCCL_fp64emu_high") {
        return {
            run_minimd_step0<CcclEmu<fp64emu_high, false>>,
            run_minimd_steps<CcclEmu<fp64emu_high, false>>,
        };
    }
    if (method == "SoftFloat") return {run_minimd_step0<SoftFloat>, run_minimd_steps<SoftFloat>};
    throw std::runtime_error("unknown miniMD ablation method " + method);
}

struct Snapshot {
    std::vector<double> x, y, z, vx, vy, vz;
    MiniMdThermo thermo_end;
};

Snapshot read_snapshot(MiniMdDeviceState& st, cuda::stream& stream) {
    const auto n = static_cast<std::size_t>(st.cfg.natoms);
    Snapshot s;
    s.x.resize(n);
    s.y.resize(n);
    s.z.resize(n);
    s.vx.resize(n);
    s.vy.resize(n);
    s.vz.resize(n);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_x.data(), n}, cuda::std::span<double>{s.x}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_y.data(), n}, cuda::std::span<double>{s.y}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_z.data(), n}, cuda::std::span<double>{s.z}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_vx.data(), n}, cuda::std::span<double>{s.vx}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_vy.data(), n}, cuda::std::span<double>{s.vy}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{st.d_vz.data(), n}, cuda::std::span<double>{s.vz}
    );
    stream.sync();
    s.thermo_end = read_thermo(st, stream);
    return s;
}

void check_mantevo_ref(const std::string& workload, const MiniMdThermo& t0) {
    double ref_t = 0.0, ref_u = 0.0, ref_p = 0.0;
    if (workload == "LJ_32k") {
        ref_t = 1.44;
        ref_u = -6.773368;
        ref_p = -5.019707;
    } else {
        ref_t = 600.0;
        ref_u = -3.554527e+06;
        ref_p = -1.641970e+05;
    }
    auto rel = [](double a, double b) {
        return std::fabs(a - b) / std::fabs(b);
    };
    if (!(rel(t0.temp, ref_t) < 1e-4 && rel(t0.pot_eng_mmd, ref_u) < 1e-4 &&
          rel(t0.pressure, ref_p) < 1e-4)) {
        throw std::runtime_error(
            workload + " step-0 Mantevo mismatch: T=" + fmt("%.6e", t0.temp) +
            " U=" + fmt("%.6e", t0.pot_eng_mmd) + " P=" + fmt("%.6e", t0.pressure)
        );
    }
}

}  // namespace mmd_ablation

void ablation_minimd(nvbench::state& state) {
    using namespace mmd_ablation;
    const auto workload = state.get_string("Workload");
    const auto method = state.get_string("Method");
    Style style = (workload == "LJ_32k") ? Style::LJ : Style::EAM;
    if (workload != "LJ_32k" && workload != "EAM_32k") {
        throw std::runtime_error("unknown Workload " + workload);
    }
    const PolicyDispatch disp = select_policy(method);
    const auto init = make_minimd_init(style, kCellsAxis, kCellsAxis, kCellsAxis, kSteps);

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    MiniMdDeviceState dev_state(init, stream, pool);
    stream.sync();

    static std::map<std::string, Snapshot> ref_cache;
    auto ref_it = ref_cache.find(workload);
    if (ref_it == ref_cache.end()) {
        dev_state.reset(stream);
        run_minimd_step0<Native>(dev_state, stream);
        check_mantevo_ref(workload, read_thermo(dev_state, stream));
        if (read_overflow(dev_state, stream) != 0) {
            throw std::runtime_error(workload + " Native_FP64 step-0 neighbor overflow");
        }
        dev_state.reset(stream);
        run_minimd_steps<Native>(dev_state, stream, kSteps);
        if (read_overflow(dev_state, stream) != 0) {
            throw std::runtime_error(workload + " Native_FP64 neighbor overflow");
        }
        ref_it = ref_cache.emplace(workload, read_snapshot(dev_state, stream)).first;
    }
    const auto& ref = ref_it->second;

    state.add_element_count(static_cast<std::size_t>(init.cfg.natoms) * kSteps, "AtomSteps");
    state.exec(nvbench::exec_tag::timer, [&](nvbench::launch& launch, auto& timer) {
        cuda::stream_ref s{launch.get_stream()};
        dev_state.reset(s);
        timer.start();
        disp.run(dev_state, s, kSteps);
        timer.stop();
    });

    const int overflow = read_overflow(dev_state, stream);
    const Snapshot cur = read_snapshot(dev_state, stream);
    const auto n = static_cast<std::size_t>(init.cfg.natoms);
    std::size_t exact_atoms = 0;
    for (std::size_t i = 0; i < n; ++i) {
        bool eq = (std::bit_cast<uint64_t>(cur.x[i]) == std::bit_cast<uint64_t>(ref.x[i])) &&
                  (std::bit_cast<uint64_t>(cur.y[i]) == std::bit_cast<uint64_t>(ref.y[i])) &&
                  (std::bit_cast<uint64_t>(cur.z[i]) == std::bit_cast<uint64_t>(ref.z[i])) &&
                  (std::bit_cast<uint64_t>(cur.vx[i]) == std::bit_cast<uint64_t>(ref.vx[i])) &&
                  (std::bit_cast<uint64_t>(cur.vy[i]) == std::bit_cast<uint64_t>(ref.vy[i])) &&
                  (std::bit_cast<uint64_t>(cur.vz[i]) == std::bit_cast<uint64_t>(ref.vz[i]));
        if (eq) ++exact_atoms;
    }
    const bool bit_exact = (exact_atoms == n) &&
                           (std::bit_cast<uint64_t>(cur.thermo_end.temp) ==
                            std::bit_cast<uint64_t>(ref.thermo_end.temp)) &&
                           (std::bit_cast<uint64_t>(cur.thermo_end.pot_eng_mmd) ==
                            std::bit_cast<uint64_t>(ref.thermo_end.pot_eng_mmd)) &&
                           (std::bit_cast<uint64_t>(cur.thermo_end.pressure) ==
                            std::bit_cast<uint64_t>(ref.thermo_end.pressure));
    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_Packed" ||
         method == "SoftFloat") &&
        (overflow != 0 || !bit_exact)) {
        throw std::runtime_error(
            workload + " " + method +
            " failed bit-exact check: overflow=" + std::to_string(overflow) +
            ", exact=" + std::to_string(exact_atoms) + "/" + std::to_string(n)
        );
    }
    add_text(
        state, "ablation/exact", "Exact", std::to_string(exact_atoms) + "/" + std::to_string(n)
    );
    add_text(state, "ablation/bit_exact", "Bit-Exact", bit_exact ? "yes" : "no");
}

// ============================================================================
// 2. Burrau 3-body Yoshida-4
// ============================================================================

namespace burrau_ablation {

using namespace fp64_emu::chaotic_ode;

constexpr int kGrid = 128;
constexpr int kTraj = kGrid * kGrid;
constexpr int kSteps = 35000;
constexpr int kBlockSize = 128;

const std::vector<ThreeBodyInit>& get_inits() {
    static std::vector<ThreeBodyInit> inits;
    if (!inits.empty()) return inits;
    inits.resize(kTraj);
    for (int iy = 0; iy < kGrid; ++iy) {
        double dy = -0.15 + 0.30 * (static_cast<double>(iy) / static_cast<double>(kGrid - 1));
        for (int ix = 0; ix < kGrid; ++ix) {
            double dx = -0.15 + 0.30 * (static_cast<double>(ix) / static_cast<double>(kGrid - 1));
            inits[static_cast<std::size_t>(iy) * kGrid + ix] = {dx, dy};
        }
    }
    return inits;
}

bool traj_bit_exact(const ThreeBodyResult& a, const ThreeBodyResult& b) {
    if (a.escapee != b.escapee) return false;
    if (std::bit_cast<uint64_t>(a.energy0) != std::bit_cast<uint64_t>(b.energy0)) return false;
    if (std::bit_cast<uint64_t>(a.energy_end) != std::bit_cast<uint64_t>(b.energy_end)) {
        return false;
    }
    for (int i = 0; i < 6; ++i) {
        if (std::bit_cast<uint64_t>(a.q[i]) != std::bit_cast<uint64_t>(b.q[i])) return false;
        if (std::bit_cast<uint64_t>(a.v[i]) != std::bit_cast<uint64_t>(b.v[i])) return false;
    }
    return true;
}

using Kernel = void (*)(const ThreeBodyInit*, ThreeBodyResult*, int, int);

Kernel select_kernel(const std::string& method) {
    using cuda::fp64emu_high;
    if (method == "Native_FP64") return k_threebody_yoshida4<Native>;
    if (method == "uFP64") return k_threebody_yoshida4<Unpacked<ufp64>>;
    if (method == "uFP64_Packed") return k_threebody_yoshida4<PackedUfp64>;
    if (method == "CCCL_fp64emu_high") return k_threebody_yoshida4<CcclEmu<fp64emu_high, false>>;
    if (method == "SoftFloat_Inline") return k_threebody_yoshida4<SoftFloatInline>;
    throw std::runtime_error("unknown Burrau ablation method " + method);
}

}  // namespace burrau_ablation

void ablation_burrau(nvbench::state& state) {
    using namespace burrau_ablation;
    const auto method = state.get_string("Method");
    Kernel kernel = select_kernel(method);
    const auto& h_inits = get_inits();

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_inits = cuda::make_buffer<ThreeBodyInit>(stream, pool, kTraj, cuda::no_init);
    auto d_out = cuda::make_buffer<ThreeBodyResult>(stream, pool, kTraj, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ThreeBodyInit>{h_inits},
        cuda::std::span<ThreeBodyInit>{d_inits.data(), kTraj}
    );
    stream.sync();

    static std::vector<ThreeBodyResult> h_ref;
    if (h_ref.empty()) {
        h_ref.resize(kTraj);
        const int blocks = yoshida4_grid_blocks(kTraj, kBlockSize);
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kBlockSize>()),
            k_threebody_yoshida4<Native>,
            d_inits.data(),
            d_out.data(),
            kTraj,
            kSteps
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const ThreeBodyResult>{d_out.data(), kTraj},
            cuda::std::span<ThreeBodyResult>{h_ref.data(), kTraj}
        );
        stream.sync();
    }

    const int blocks = yoshida4_grid_blocks(kTraj, kBlockSize);
    state.add_element_count(static_cast<std::size_t>(kTraj) * kSteps, "TrajSteps");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(
            s,
            cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kBlockSize>()),
            kernel,
            d_inits.data(),
            d_out.data(),
            kTraj,
            kSteps
        );
    });

    std::vector<ThreeBodyResult> h_out(kTraj);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ThreeBodyResult>{d_out.data(), kTraj},
        cuda::std::span<ThreeBodyResult>{h_out.data(), kTraj}
    );
    stream.sync();

    int exact = 0;
    int flipped = 0;
    for (int i = 0; i < kTraj; ++i) {
        if (h_out[i].escapee != h_ref[i].escapee) ++flipped;
        if (traj_bit_exact(h_out[i], h_ref[i])) ++exact;
    }
    const bool bit_exact = (exact == kTraj);
    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_Packed" ||
         method == "SoftFloat_Inline") &&
        (flipped != 0 || !bit_exact)) {
        throw std::runtime_error(
            "Burrau " + method + " failed bit-exact check: flipped=" + std::to_string(flipped) +
            ", exact=" + std::to_string(exact) + "/" + std::to_string(kTraj)
        );
    }
    add_text(state, "ablation/exact", "Exact", std::to_string(exact) + "/" + std::to_string(kTraj));
    add_text(state, "ablation/bit_exact", "Bit-Exact", bit_exact ? "yes" : "no");
}

// ============================================================================
// 3. NPB EP Class B
// ============================================================================

void ablation_npb_ep(nvbench::state& state) {
    using namespace fp64_emu::npb_ep;
    using cuda::fp64emu_high;
    const auto method = state.get_string("Method");
    const EpClass cls = ep_class("B");
    const std::size_t threads = std::size_t{1} << (cls.m - kLogPairsPerThread);

    void (*kernel)(EpTally*) = nullptr;
    if (method == "Native_FP64") kernel = k_ep<Native>;
    if (method == "uFP64") kernel = k_ep<Unpacked<ufp64>>;
    if (method == "uFP64_Packed") kernel = k_ep<PackedUfp64>;
    if (method == "CCCL_fp64emu_high") kernel = k_ep<CcclEmu<fp64emu_high, false>>;
    if (method == "SoftFloat") kernel = k_ep<SoftFloat>;
    if (kernel == nullptr) throw std::runtime_error("unknown EP ablation method " + method);

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<EpTally>(stream, pool, threads, cuda::no_init);
    std::vector<EpTally> h_out(threads);

    static bool has_ref = false;
    static EpReduced ref_red{};
    if (!has_ref) {
        cuda::launch(stream, cuda::distribute<256>(threads), k_ep<Native>, d_out.data());
        cuda::copy_bytes(
            stream,
            cuda::std::span<const EpTally>{d_out.data(), threads},
            cuda::std::span<EpTally>{h_out.data(), threads}
        );
        stream.sync();
        ref_red = reduce_ep(h_out);
        has_ref = true;
    }

    state.add_element_count(std::size_t{1} << cls.m, "Pairs");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(s, cuda::distribute<256>(threads), kernel, d_out.data());
    });

    cuda::copy_bytes(
        stream,
        cuda::std::span<const EpTally>{d_out.data(), threads},
        cuda::std::span<EpTally>{h_out.data(), threads}
    );
    stream.sync();

    const EpReduced red = reduce_ep(h_out);
    const double err = std::max(std::abs(red.sx / cls.sx - 1.0), std::abs(red.sy / cls.sy - 1.0));
    if (!(err <= kEpsilon)) {
        throw std::runtime_error("NPB EP verification failed, rel err " + fmt("%.3e", err));
    }
    bool annuli_exact = true;
    for (int i = 0; i < 12; ++i) {
        if (red.q[i] != ref_red.q[i]) annuli_exact = false;
    }
    const bool bit_exact =
        (std::bit_cast<uint64_t>(red.sx) == std::bit_cast<uint64_t>(ref_red.sx)) &&
        (std::bit_cast<uint64_t>(red.sy) == std::bit_cast<uint64_t>(ref_red.sy)) && annuli_exact;
    if (!bit_exact) {
        throw std::runtime_error("EP " + method + " did not match Native_FP64 bit-for-bit");
    }
    add_text(state, "ablation/err", "Sum Err", fmt("%.1e", err));
    add_text(state, "ablation/bit_exact", "Bit-Exact", bit_exact ? "yes" : "no");
}

// ============================================================================
// 4. Stiff ODE (Robertson 65k, E5 65k)
// ============================================================================

namespace stiff_ablation {

using namespace fp64_emu::stiff_ode;

constexpr int kBlockSize = 32;
constexpr int kCells = 65536;

const std::vector<StiffCellParams>& get_params(int n_cells) {
    static std::map<int, std::vector<StiffCellParams>> cache;
    auto it = cache.find(n_cells);
    if (it != cache.end()) return it->second;
    std::vector<StiffCellParams> params(n_cells);
    params[0] = {1.0, 1.0, 1.0};
    std::mt19937_64 rng(20270402);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(0.85, 1.15);
    for (int i = 1; i < n_cells; ++i) {
        params[i] = {dist(rng), dist(rng), dist(rng)};
    }
    return cache.emplace(n_cells, std::move(params)).first->second;
}

using Kernel = void (*)(const StiffCellParams*, StiffCellResult*, int);

template <typename Problem>
Kernel select_kernel(const std::string& method) {
    using cuda::fp64emu_high;
    if (method == "Native_FP64") return k_stiff_ode<Native, Problem, kBlockSize>;
    if (method == "uFP64") return k_stiff_ode<Unpacked<ufp64>, Problem, kBlockSize>;
    if (method == "uFP64_AoS") {
        return k_stiff_ode<Unpacked<ufp64>, Problem, kBlockSize, aos_array>;
    }
    if (method == "uFP64_Packed") return k_stiff_ode<PackedUfp64, Problem, kBlockSize>;
    if (method == "CCCL_fp64emu_high") {
        return k_stiff_ode<CcclEmu<fp64emu_high, false>, Problem, kBlockSize>;
    }
    if (method == "SoftFloat") return k_stiff_ode<SoftFloat, Problem, kBlockSize>;
    throw std::runtime_error("unknown stiff ODE ablation method " + method);
}

bool cell_bit_exact(const StiffCellResult& a, const StiffCellResult& b, int dim) {
    if (a.acc != b.acc || a.rej != b.rej || a.status != b.status) return false;
    for (int i = 0; i < dim; ++i) {
        if (std::bit_cast<uint64_t>(a.y[i]) != std::bit_cast<uint64_t>(b.y[i])) return false;
    }
    return true;
}

}  // namespace stiff_ablation

void ablation_stiff_ode(nvbench::state& state) {
    using namespace stiff_ablation;
    const auto problem = state.get_string("Problem");
    const auto method = state.get_string("Method");
    const bool is_e5 = (problem == "E5");
    if (!is_e5 && problem != "Robertson") {
        throw std::runtime_error("unknown Problem " + problem);
    }
    const int dim = is_e5 ? E5Problem::kDim : RobertsonProblem::kDim;
    Kernel kernel =
        is_e5 ? select_kernel<E5Problem>(method) : select_kernel<RobertsonProblem>(method);
    Kernel ref_kernel = is_e5 ? k_stiff_ode<Native, E5Problem, kBlockSize>
                              : k_stiff_ode<Native, RobertsonProblem, kBlockSize>;
    set_max_smem_carveout(ref_kernel);
    set_max_smem_carveout(kernel);

    const auto& h_params = get_params(kCells);
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_params = cuda::make_buffer<StiffCellParams>(stream, pool, kCells, cuda::no_init);
    auto d_out = cuda::make_buffer<StiffCellResult>(stream, pool, kCells, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const StiffCellParams>{h_params},
        cuda::std::span<StiffCellParams>{d_params.data(), kCells}
    );
    stream.sync();

    const int blocks = is_e5 ? stiff_ode_grid_blocks<E5Problem, kBlockSize>(kCells)
                             : stiff_ode_grid_blocks<RobertsonProblem, kBlockSize>(kCells);
    static std::map<std::string, std::vector<StiffCellResult>> ref_cache;
    auto ref_it = ref_cache.find(problem);
    if (ref_it == ref_cache.end()) {
        std::vector<StiffCellResult> ref(kCells);
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kBlockSize>()),
            ref_kernel,
            d_params.data(),
            d_out.data(),
            kCells
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const StiffCellResult>{d_out.data(), kCells},
            cuda::std::span<StiffCellResult>{ref.data(), kCells}
        );
        stream.sync();
        ref_it = ref_cache.emplace(problem, std::move(ref)).first;
    }
    const auto& h_ref = ref_it->second;

    state.add_element_count(kCells, "Cells");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(
            s,
            cuda::make_config(cuda::grid_dims(blocks), cuda::block_dims<kBlockSize>()),
            kernel,
            d_params.data(),
            d_out.data(),
            kCells
        );
    });

    std::vector<StiffCellResult> h_out(kCells);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const StiffCellResult>{d_out.data(), kCells},
        cuda::std::span<StiffCellResult>{h_out.data(), kCells}
    );
    stream.sync();

    int ok_count = 0;
    int exact_count = 0;
    for (int i = 0; i < kCells; ++i) {
        if (h_out[i].status == 0) ++ok_count;
        if (cell_bit_exact(h_out[i], h_ref[i], dim)) ++exact_count;
    }
    const bool bit_exact = (exact_count == kCells);
    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_AoS" ||
         method == "uFP64_Packed" || method == "SoftFloat") &&
        (ok_count != kCells || !bit_exact)) {
        throw std::runtime_error(
            problem + " " + method + " failed bit-exact check: ok=" + std::to_string(ok_count) +
            "/" + std::to_string(kCells) + ", exact=" + std::to_string(exact_count)
        );
    }
    add_text(
        state, "ablation/exact", "Exact", std::to_string(exact_count) + "/" + std::to_string(kCells)
    );
    add_text(state, "ablation/bit_exact", "Bit-Exact", bit_exact ? "yes" : "no");
}

// ============================================================================
// 5. orient2d NearCollinear (inline)
// ============================================================================

namespace orient_ablation {

using namespace fp64_emu::orient2d;

constexpr int kTriangles = 1 << 20;

struct OrientDataset {
    std::vector<Triangle> tris;
    std::vector<int8_t> signs;
};

double grid_to_double(int64_t v) {
    return static_cast<double>(v) * 0x1p-53;
}

const OrientDataset& get_near_collinear() {
    static OrientDataset ds;
    if (!ds.tris.empty()) return ds;
    ds.tris.resize(kTriangles);
    ds.signs.resize(kTriangles);

    std::mt19937_64 rng(20270401);  // NOLINT(cert-msc51-cpp)
    std::uniform_int_distribution<int64_t> base(1LL << 51, 3LL << 51);
    std::uniform_int_distribution<int64_t> step(-(1LL << 25), 1LL << 25);
    std::uniform_int_distribution<int64_t> nudge(-1, 1);

    for (int i = 0; i < kTriangles; ++i) {
        int64_t ux = step(rng), uy = step(rng), s = step(rng), r = step(rng);
        IntTriangle t{};
        t.cx = base(rng);
        t.cy = base(rng);
        t.ax = t.cx + s * ux + nudge(rng);
        t.ay = t.cy + s * uy + nudge(rng);
        t.bx = t.cx + r * ux;
        t.by = t.cy + r * uy;
        ds.tris[i] = {
            grid_to_double(t.ax),
            grid_to_double(t.ay),
            grid_to_double(t.bx),
            grid_to_double(t.by),
            grid_to_double(t.cx),
            grid_to_double(t.cy),
        };
        ds.signs[i] = static_cast<int8_t>(exact_sign(t));
    }
    return ds;
}

}  // namespace orient_ablation

void ablation_orient2d(nvbench::state& state) {
    using namespace orient_ablation;
    using cuda::fp64emu_high;
    const auto method = state.get_string("Method");

    void (*kernel)(const Triangle*, int8_t*, int) = nullptr;
    if (method == "Native_FP64") kernel = k_orient2d<Native, true>;
    if (method == "uFP64") kernel = k_orient2d<UnpackedCancelling, true>;
    if (method == "uFP64_Packed") kernel = k_orient2d<PackedUfp64Cancelling, true>;
    if (method == "CCCL_fp64emu_high") kernel = k_orient2d<CcclEmu<fp64emu_high, false>, true>;
    if (method == "SoftFloat") kernel = k_orient2d<SoftFloat, true>;
    if (kernel == nullptr) throw std::runtime_error("unknown orient2d ablation method " + method);

    const OrientDataset& ds = get_near_collinear();
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<Triangle>(stream, pool, ds.tris.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<int8_t>(stream, pool, ds.tris.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Triangle>{ds.tris.data(), ds.tris.size()},
        cuda::std::span<Triangle>{d_in.data(), ds.tris.size()}
    );
    stream.sync();

    state.add_element_count(ds.tris.size(), "Triangles");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(
            s, cuda::distribute<256>(kTriangles), kernel, d_in.data(), d_out.data(), kTriangles
        );
    });

    std::vector<int8_t> h_out(ds.tris.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int8_t>{d_out.data(), h_out.size()},
        cuda::std::span<int8_t>{h_out.data(), h_out.size()}
    );
    stream.sync();

    int64_t wrong = 0;
    for (int i = 0; i < kTriangles; ++i) wrong += h_out[i] != ds.signs[i];
    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_Packed" ||
         method == "SoftFloat") &&
        wrong != 0) {
        throw std::runtime_error(
            "orient2d " + method + " returned " + std::to_string(wrong) + " wrong signs"
        );
    }
    add_text(state, "ablation/exact", "Wrong", std::to_string(wrong));
    add_text(state, "ablation/bit_exact", "Bit-Exact", wrong == 0 ? "yes" : "no");
}

}  // namespace

NVBENCH_BENCH(ablation_minimd)
    .add_string_axis("Workload", {"LJ_32k", "EAM_32k"})
    .add_string_axis(
        "Method",
        {"Native_FP64", "uFP64", "uFP64_Packed", "CCCL_fp64emu_high", "SoftFloat"}
    );

NVBENCH_BENCH(ablation_burrau)
    .add_string_axis(
        "Method",
        {"Native_FP64", "uFP64", "uFP64_Packed", "CCCL_fp64emu_high", "SoftFloat_Inline"}
    );

NVBENCH_BENCH(ablation_npb_ep)
    .add_string_axis(
        "Method",
        {"Native_FP64", "uFP64", "uFP64_Packed", "CCCL_fp64emu_high", "SoftFloat"}
    );

NVBENCH_BENCH(ablation_stiff_ode)
    .add_string_axis("Problem", {"Robertson", "E5"})
    .add_string_axis(
        "Method",
        {"Native_FP64", "uFP64", "uFP64_AoS", "uFP64_Packed", "CCCL_fp64emu_high", "SoftFloat"}
    );

NVBENCH_BENCH(ablation_orient2d)
    .add_string_axis(
        "Method",
        {"Native_FP64", "uFP64", "uFP64_Packed", "CCCL_fp64emu_high", "SoftFloat"}
    );
