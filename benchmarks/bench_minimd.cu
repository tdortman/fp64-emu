#include "minimd_kernels.cuh"

#include <nvbench/nvbench.cuh>

#include <algorithm>
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>

using namespace fp64_emu;
using namespace fp64_emu::policies;
using namespace fp64_emu::minimd;

namespace {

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
    using cuda::fp64emu_unpacked_high;
    using cuda::fp64emu_unpacked_mid;
    if (method == "Native_FP64") return {run_minimd_step0<Native>, run_minimd_steps<Native>};
    if (method == "uFP64") {
        return {run_minimd_step0<Unpacked<ufp64>>, run_minimd_steps<Unpacked<ufp64>>};
    }
    if (method == "uFP64_native") {
        return {run_minimd_step0<Unpacked<ufp64_native>>, run_minimd_steps<Unpacked<ufp64_native>>};
    }
    if (method == "SoftFloat") {
        return {run_minimd_step0<SoftFloat>, run_minimd_steps<SoftFloat>};
    }
    if (method == "SoftFloat_Inline") {
        return {run_minimd_step0<SoftFloatInline>, run_minimd_steps<SoftFloatInline>};
    }
    if (method == "uFP64_fast") {
        return {run_minimd_step0<Unpacked<ufp64_fast>>, run_minimd_steps<Unpacked<ufp64_fast>>};
    }
    if (method == "DF64_48b") {
        return {run_minimd_step0<FloatFloat>, run_minimd_steps<FloatFloat>};
    }
    if (method == "CCCL_fp32mp2_mid") {
        return {run_minimd_step0<CcclFloatFloat>, run_minimd_steps<CcclFloatFloat>};
    }
    if (method == "CCCL_fp64emu_high") {
        return {
            run_minimd_step0<CcclEmu<fp64emu_high, false>>,
            run_minimd_steps<CcclEmu<fp64emu_high, false>>
        };
    }
    if (method == "CCCL_fp64emu_unp_mid") {
        return {
            run_minimd_step0<CcclEmu<fp64emu_unpacked_mid, false>>,
            run_minimd_steps<CcclEmu<fp64emu_unpacked_mid, false>>
        };
    }
    if (method == "CCCL_fp64emu_unp_high") {
        return {
            run_minimd_step0<CcclEmu<fp64emu_unpacked_high, false>>,
            run_minimd_steps<CcclEmu<fp64emu_unpacked_high, false>>
        };
    }
    throw std::runtime_error("unknown method " + method);
}

struct Snapshot {
    std::vector<double> x, y, z, vx, vy, vz;
    MiniMdThermo thermo0;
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

void bench_minimd(nvbench::state& state) {
    const auto workload = state.get_string("Workload");
    const auto method = state.get_string("Method");
    Style style = Style::LJ;
    if (workload == "LJ_32k") {
        style = Style::LJ;
    } else if (workload == "EAM_32k") {
        style = Style::EAM;
    } else {
        throw std::runtime_error("unknown Workload " + workload);
    }

    const bool is_dual = (method == "uFP64_DualPipe");
    const PolicyDispatch disp = is_dual ? PolicyDispatch{nullptr, nullptr} : select_policy(method);
    const auto init = make_minimd_init(style, kCellsAxis, kCellsAxis, kCellsAxis, kSteps);
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    MiniMdDeviceState dev_state(init, stream, pool);
    dual_pipe::runner runner(dev);
    stream.sync();

    static std::map<std::string, Snapshot> ref_cache;
    auto ref_it = ref_cache.find(workload);
    if (ref_it == ref_cache.end()) {
        dev_state.reset(stream);
        run_minimd_step0<Native>(dev_state, stream);
        MiniMdThermo t0 = read_thermo(dev_state, stream);
        check_mantevo_ref(workload, t0);
        if (read_overflow(dev_state, stream) != 0) {
            throw std::runtime_error(workload + " Native_FP64 step-0 neighbor overflow");
        }
        dev_state.reset(stream);
        run_minimd_steps<Native>(dev_state, stream, kSteps);
        if (read_overflow(dev_state, stream) != 0) {
            throw std::runtime_error(workload + " Native_FP64 neighbor overflow");
        }
        Snapshot snap = read_snapshot(dev_state, stream);
        snap.thermo0 = t0;
        ref_it = ref_cache.emplace(workload, std::move(snap)).first;
    }
    const auto& ref = ref_it->second;

    // Untimed step-0 thermo for this method's own NVE baseline energy E0.
    dev_state.reset(stream);
    if (is_dual) {
        run_minimd_step0_dualpipe(dev_state, runner, stream);
    } else {
        disp.step0(dev_state, stream);
    }
    const MiniMdThermo t0_cur = read_thermo(dev_state, stream);
    stream.sync();

    state.add_element_count(static_cast<std::size_t>(init.cfg.natoms) * kSteps, "AtomSteps");
    state.exec(nvbench::exec_tag::timer, [&](nvbench::launch& launch, auto& timer) {
        cuda::stream_ref s{launch.get_stream()};
        dev_state.reset(s);
        timer.start();
        if (is_dual) {
            run_minimd_steps_dualpipe(dev_state, runner, s, kSteps);
        } else {
            disp.run(dev_state, s, kSteps);
        }
        timer.stop();
    });

    const int overflow = read_overflow(dev_state, stream);
    const Snapshot cur = read_snapshot(dev_state, stream);
    const auto n = static_cast<std::size_t>(init.cfg.natoms);

    double sq_sum = 0.0;
    std::size_t exact_atoms = 0;
    for (std::size_t i = 0; i < n; ++i) {
        double dx = cur.x[i] - ref.x[i];
        double dy = cur.y[i] - ref.y[i];
        double dz = cur.z[i] - ref.z[i];
        sq_sum += dx * dx + dy * dy + dz * dz;
        bool eq = (std::bit_cast<uint64_t>(cur.x[i]) == std::bit_cast<uint64_t>(ref.x[i])) &&
                  (std::bit_cast<uint64_t>(cur.y[i]) == std::bit_cast<uint64_t>(ref.y[i])) &&
                  (std::bit_cast<uint64_t>(cur.z[i]) == std::bit_cast<uint64_t>(ref.z[i])) &&
                  (std::bit_cast<uint64_t>(cur.vx[i]) == std::bit_cast<uint64_t>(ref.vx[i])) &&
                  (std::bit_cast<uint64_t>(cur.vy[i]) == std::bit_cast<uint64_t>(ref.vy[i])) &&
                  (std::bit_cast<uint64_t>(cur.vz[i]) == std::bit_cast<uint64_t>(ref.vz[i]));
        if (eq) ++exact_atoms;
    }
    const double rmsd = std::sqrt(sq_sum / static_cast<double>(n));
    const bool bit_exact = (exact_atoms == n) &&
                           (std::bit_cast<uint64_t>(cur.thermo_end.temp) ==
                            std::bit_cast<uint64_t>(ref.thermo_end.temp)) &&
                           (std::bit_cast<uint64_t>(cur.thermo_end.pot_eng_mmd) ==
                            std::bit_cast<uint64_t>(ref.thermo_end.pot_eng_mmd)) &&
                           (std::bit_cast<uint64_t>(cur.thermo_end.pressure) ==
                            std::bit_cast<uint64_t>(ref.thermo_end.pressure));
    const double de = std::fabs(cur.thermo_end.tot_eng_per_atom - t0_cur.tot_eng_per_atom) /
                      std::max(std::fabs(t0_cur.tot_eng_per_atom), 1e-30);

    if ((method == "Native_FP64" || method == "uFP64" || method == "uFP64_native" ||
         method == "uFP64_DualPipe" || method == "SoftFloat" || method == "SoftFloat_Inline") &&
        (overflow != 0 || exact_atoms != n || rmsd != 0.0 || !bit_exact)) {
        throw std::runtime_error(
            workload + " " + method + " failed strict check: overflow=" + std::to_string(overflow) +
            ", exact=" + std::to_string(exact_atoms) + "/" + std::to_string(n) +
            ", rmsd=" + fmt("%.3e", rmsd)
        );
    }

    add_text(state, "mmd/temp", "Temp", fmt("%.4f", cur.thermo_end.temp));
    add_text(state, "mmd/pot_eng", "PotEng", fmt("%.5e", cur.thermo_end.pot_eng_mmd));
    add_text(state, "mmd/de", "|dE/E0|", fmt("%.2e", de));
    add_text(state, "mmd/rmsd", "Pos RMSD", fmt("%.2e", rmsd));
    add_text(
        state, "mmd/exact", "Exact Atoms", std::to_string(exact_atoms) + "/" + std::to_string(n)
    );
    add_text(state, "mmd/bit_exact", "Bit-Exact", bit_exact ? "yes" : "no");
}

}  // namespace

NVBENCH_BENCH(bench_minimd)
    .add_string_axis("Workload", {"LJ_32k", "EAM_32k"})
    .add_string_axis(
        "Method",
        {
            "Native_FP64",
            "uFP64",
            "uFP64_native",
            "uFP64_DualPipe",
            "SoftFloat",
            "SoftFloat_Inline",
            "uFP64_fast",
            "DF64_48b",
            "CCCL_fp32mp2_mid",
            "CCCL_fp64emu_high",
            "CCCL_fp64emu_unp_mid",
            "CCCL_fp64emu_unp_high",
        }
    );
