// Isolated -rdc=true benchmark for NVIDIA CCCL cuda::fp64emu_high in library ABI mode
// (CCCL_FPEMU_LIB=1 linked against cccl_fpemu_lib.cu), so non-RDC targets remain unperturbed.

#ifndef CCCL_FPEMU_LIB
    #define CCCL_FPEMU_LIB 1
#endif

#include "chaotic_ode_kernels.cuh"
#include "minimd_kernels.cuh"
#include "orient2d_kernels.cuh"
#include "stiff_ode_kernels.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/fpemu>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/bit>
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

using namespace fp64_emu;
using namespace fp64_emu::policies;

namespace {

using LibEmu = CcclEmu<cuda::fp64emu_high, false>;

constexpr int kOpBlockSize = 256;
constexpr int kOpGridBlocks = 1120;
constexpr std::size_t kOpThreads = static_cast<std::size_t>(kOpGridBlocks) * kOpBlockSize;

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

// --- Single-op micro-kernels (identical loops to bench_ops.cu) ---

template <int ITERS>
__global__ void k_add_lib(double* out, double b) {
    cuda::fp64emu_high tb(b);
    cuda::fp64emu_high a0(1.1 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a1(1.2 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a2(1.3 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a3(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = a0 + tb;
        a1 = a1 + tb;
        a2 = a2 + tb;
        a3 = a3 + tb;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_mul_lib(double* out, double b) {
    cuda::fp64emu_high tb(b);
    cuda::fp64emu_high a0(1.1 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a1(1.2 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a2(1.3 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a3(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = a0 * tb;
        a1 = a1 * tb;
        a2 = a2 * tb;
        a3 = a3 * tb;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_fma_lib(double* out, double b, double c) {
    cuda::fp64emu_high tb(b);
    cuda::fp64emu_high tc(c);
    cuda::fp64emu_high a0(1.1 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a1(1.2 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a2(1.3 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a3(1.4 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = fma(a0, tb, tc);
        a1 = fma(a1, tb, tc);
        a2 = fma(a2, tb, tc);
        a3 = fma(a3, tb, tc);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_div_lib(double* out, double a) {
    cuda::fp64emu_high ta(a);
    cuda::fp64emu_high b0(1.5 + threadIdx.x * 1e-4);
    cuda::fp64emu_high b1(1.6 + threadIdx.x * 1e-4);
    cuda::fp64emu_high b2(1.7 + threadIdx.x * 1e-4);
    cuda::fp64emu_high b3(1.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        b0 = ta / b0;
        b1 = ta / b1;
        b2 = ta / b2;
        b3 = ta / b3;
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(b0) + static_cast<double>(b1) +
                                                 static_cast<double>(b2) + static_cast<double>(b3);
}

__device__ __forceinline__ void reset_sqrt_exp(cuda::fp64emu_high& v) {
    auto raw = cuda::std::bit_cast<uint64_t>(v);
    raw = (raw & ~(0x7FFULL << 52)) | (1024ULL << 52);
    v = cuda::std::bit_cast<cuda::fp64emu_high>(raw);
}

template <int ITERS>
__global__ void k_sqrt_lib(double* out) {
    cuda::fp64emu_high a0(2.5 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a1(2.6 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a2(2.7 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a3(2.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = sqrt(a0);
        a1 = sqrt(a1);
        a2 = sqrt(a2);
        a3 = sqrt(a3);
        reset_sqrt_exp(a0);
        reset_sqrt_exp(a1);
        reset_sqrt_exp(a2);
        reset_sqrt_exp(a3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

template <int ITERS>
__global__ void k_rsqrt_lib(double* out) {
    cuda::fp64emu_high one(1.0);
    cuda::fp64emu_high a0(2.5 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a1(2.6 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a2(2.7 + threadIdx.x * 1e-4);
    cuda::fp64emu_high a3(2.8 + threadIdx.x * 1e-4);
    _Pragma("unroll 4")
    for (int i = 0; i < ITERS; ++i) {
        a0 = one / sqrt(a0);
        a1 = one / sqrt(a1);
        a2 = one / sqrt(a2);
        a3 = one / sqrt(a3);
        reset_sqrt_exp(a0);
        reset_sqrt_exp(a1);
        reset_sqrt_exp(a2);
        reset_sqrt_exp(a3);
    }
    out[blockIdx.x * blockDim.x + threadIdx.x] = static_cast<double>(a0) + static_cast<double>(a1) +
                                                 static_cast<double>(a2) + static_cast<double>(a3);
}

void bench_cccl_lib_ops(nvbench::state& state) {
    const auto op = state.get_string("Op");
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(stream, pool, kOpThreads, cuda::no_init);
    stream.sync();
    auto cfg = cuda::make_config(cuda::grid_dims(kOpGridBlocks), cuda::block_dims<kOpBlockSize>());

    const bool is_nl = (op == "div" || op == "sqrt" || op == "rsqrt");
    const int iters = is_nl ? 64 : 256;
    state.add_element_count(kOpThreads * static_cast<std::size_t>(iters) * 4, "Ops");

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (op == "add") {
            cuda::launch(s, cfg, k_add_lib<256>, d_out.data(), 0.1234567890123456);
        } else if (op == "mul") {
            cuda::launch(s, cfg, k_mul_lib<256>, d_out.data(), 0.999999123456789);
        } else if (op == "fma") {
            cuda::launch(
                s, cfg, k_fma_lib<256>, d_out.data(), 0.999999123456789, 0.1234567890123456
            );
        } else if (op == "div") {
            cuda::launch(s, cfg, k_div_lib<64>, d_out.data(), 3.141592653589793);
        } else if (op == "sqrt") {
            cuda::launch(s, cfg, k_sqrt_lib<64>, d_out.data());
        } else if (op == "rsqrt") {
            cuda::launch(s, cfg, k_rsqrt_lib<64>, d_out.data());
        } else {
            throw std::runtime_error("unknown Op " + op);
        }
    });
}
NVBENCH_BENCH(bench_cccl_lib_ops)
    .add_string_axis("Op", {"add", "mul", "fma", "div", "sqrt", "rsqrt"});

// --- miniMD (LJ_32k, EAM_32k) ---

void bench_cccl_lib_minimd(nvbench::state& state) {
    using namespace fp64_emu::minimd;
    const auto workload = state.get_string("Workload");
    const Style style = (workload == "LJ_32k") ? Style::LJ : Style::EAM;
    constexpr int kCellsAxis = 20;
    constexpr int kSteps = 100;

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    auto init = make_minimd_init(style, kCellsAxis, kCellsAxis, kCellsAxis, kSteps);
    MiniMdDeviceState st(init, stream, pool);
    const auto n = static_cast<std::size_t>(init.cfg.natoms);

    auto copy_state = [&]() {
        std::vector<double> x(n), y(n), z(n), vx(n), vy(n), vz(n);
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{st.d_x.data(), n}, cuda::std::span<double>{x}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{st.d_y.data(), n}, cuda::std::span<double>{y}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{st.d_z.data(), n}, cuda::std::span<double>{z}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{st.d_vx.data(), n}, cuda::std::span<double>{vx}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{st.d_vy.data(), n}, cuda::std::span<double>{vy}
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{st.d_vz.data(), n}, cuda::std::span<double>{vz}
        );
        stream.sync();
        return std::tuple{x, y, z, vx, vy, vz};
    };

    st.reset(stream);
    run_minimd_steps<Native>(st, stream, kSteps);
    const auto ref_t = read_thermo(st, stream);
    auto [rx, ry, rz, rvx, rvy, rvz] = copy_state();

    state.exec(nvbench::exec_tag::timer, [&](nvbench::launch& launch, auto& timer) {
        cuda::stream_ref s{launch.get_stream()};
        st.reset(s);
        timer.start();
        run_minimd_steps<LibEmu>(st, s, kSteps);
        timer.stop();
    });

    const int overflow = read_overflow(st, stream);
    const auto got_t = read_thermo(st, stream);
    auto [gx, gy, gz, gvx, gvy, gvz] = copy_state();
    std::size_t exact = 0;
    for (std::size_t i = 0; i < n; ++i) {
        bool eq = (std::bit_cast<uint64_t>(gx[i]) == std::bit_cast<uint64_t>(rx[i])) &&
                  (std::bit_cast<uint64_t>(gy[i]) == std::bit_cast<uint64_t>(ry[i])) &&
                  (std::bit_cast<uint64_t>(gz[i]) == std::bit_cast<uint64_t>(rz[i])) &&
                  (std::bit_cast<uint64_t>(gvx[i]) == std::bit_cast<uint64_t>(rvx[i])) &&
                  (std::bit_cast<uint64_t>(gvy[i]) == std::bit_cast<uint64_t>(rvy[i])) &&
                  (std::bit_cast<uint64_t>(gvz[i]) == std::bit_cast<uint64_t>(rvz[i]));
        if (eq) ++exact;
    }
    const bool bit_exact =
        (overflow == 0) && (exact == n) &&
        (std::bit_cast<uint64_t>(got_t.temp) == std::bit_cast<uint64_t>(ref_t.temp)) &&
        (std::bit_cast<uint64_t>(got_t.pot_eng_mmd) ==
         std::bit_cast<uint64_t>(ref_t.pot_eng_mmd)) &&
        (std::bit_cast<uint64_t>(got_t.pressure) == std::bit_cast<uint64_t>(ref_t.pressure));
    if (!bit_exact) {
        throw std::runtime_error(workload + " CCCL_fp64emu_high_lib failed bit-exact check");
    }
    add_text(state, "mmd/exact", "Exact Atoms", std::to_string(exact) + "/" + std::to_string(n));
    add_text(state, "mmd/bit_exact", "Bit-Exact", "yes");
}
NVBENCH_BENCH(bench_cccl_lib_minimd).add_string_axis("Workload", {"LJ_32k", "EAM_32k"});

// --- NPB EP Class B ---

constexpr uint64_t kLcgMult = 1220703125ULL;
constexpr uint64_t kLcgSeed = 271828183ULL;
constexpr uint64_t kLcgMask = (1ULL << 46) - 1;
constexpr int kLogPairsPerThread = 11;

struct EpTally {
    double sx, sy;
    uint64_t q[3];
};

template <typename P>
__global__ void k_ep_lib(EpTally* out) {
    using T = typename P::value;
    const uint64_t thread = static_cast<uint64_t>(blockIdx.x) * blockDim.x + threadIdx.x;
    uint64_t s = kLcgSeed;
    uint64_t power = kLcgMult;
    for (uint64_t n = thread << (kLogPairsPerThread + 1); n != 0; n >>= 1) {
        if (n & 1) s *= power;
        power *= power;
    }
    s &= kLcgMask;
    T sx = P::lit(0.0);
    T sy = sx;
    uint64_t q0 = 0, q1 = 0, q2 = 0;
    for (int i = 0; i < (1 << kLogPairsPerThread); ++i) {
        s = (s * kLcgMult) & kLcgMask;
        T x1 = P::from_uniform(s);
        s = (s * kLcgMult) & kLcgMask;
        T x2 = P::from_uniform(s);
        T t1 = P::fma(x1, x1, P::sqr(x2));
        if (P::at_most_one(t1)) {
            T t2 = P::sqrt(P::div(P::neg_twice(P::log(t1)), t1));
            T t3 = P::mul(x1, t2);
            T t4 = P::mul(x2, t2);
            int l = max(P::trunc_abs(t3), P::trunc_abs(t4));
            uint64_t one = 1ULL << (16 * (l & 3));
            q0 += (l >> 2) == 0 ? one : 0;
            q1 += (l >> 2) == 1 ? one : 0;
            q2 += (l >> 2) == 2 ? one : 0;
            sx = P::add(sx, t3);
            sy = P::add(sy, t4);
        }
    }
    out[thread] = {P::to_double(sx), P::to_double(sy), {q0, q1, q2}};
}

void bench_cccl_lib_npb_ep(nvbench::state& state) {
    constexpr int kM = 30;
    constexpr std::size_t kThreads = std::size_t{1} << (kM - kLogPairsPerThread);
    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<EpTally>(stream, pool, kThreads, cuda::no_init);
    std::vector<EpTally> h_ref(kThreads), h_got(kThreads);

    cuda::launch(stream, cuda::distribute<256>(kThreads), k_ep_lib<Native>, d_out.data());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const EpTally>{d_out.data(), kThreads},
        cuda::std::span<EpTally>{h_ref}
    );
    stream.sync();
    double ref_sx = 0.0, ref_sy = 0.0;
    for (const auto& t : h_ref) {
        ref_sx += t.sx;
        ref_sy += t.sy;
    }

    state.add_element_count(std::size_t{1} << (kM + 1), "Randoms");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(s, cuda::distribute<256>(kThreads), k_ep_lib<LibEmu>, d_out.data());
    });
    cuda::copy_bytes(
        stream,
        cuda::std::span<const EpTally>{d_out.data(), kThreads},
        cuda::std::span<EpTally>{h_got}
    );
    stream.sync();
    double sx = 0.0, sy = 0.0;
    for (const auto& t : h_got) {
        sx += t.sx;
        sy += t.sy;
    }
    const bool bit_exact = (std::bit_cast<uint64_t>(sx) == std::bit_cast<uint64_t>(ref_sx)) &&
                           (std::bit_cast<uint64_t>(sy) == std::bit_cast<uint64_t>(ref_sy));
    if (!bit_exact) throw std::runtime_error("NPB EP CCCL_fp64emu_high_lib not bit-exact");
    add_text(state, "ep/bit_exact", "Bit-Exact", "yes");
}
NVBENCH_BENCH(bench_cccl_lib_npb_ep).add_string_axis("Class", {"B"});

// --- Burrau 3-body ---

void bench_cccl_lib_chaotic_ode(nvbench::state& state) {
    using namespace fp64_emu::chaotic_ode;
    constexpr int kGrid = 128;
    constexpr int kTraj = kGrid * kGrid;
    constexpr int kSteps = 35000;
    constexpr int kBlockSize = 32;

    std::vector<ThreeBodyInit> h_inits(kTraj);
    for (int iy = 0; iy < kGrid; ++iy) {
        double dy = -0.15 + 0.30 * (static_cast<double>(iy) / static_cast<double>(kGrid - 1));
        for (int ix = 0; ix < kGrid; ++ix) {
            double dx = -0.15 + 0.30 * (static_cast<double>(ix) / static_cast<double>(kGrid - 1));
            h_inits[static_cast<std::size_t>(iy) * kGrid + ix] = {dx, dy};
        }
    }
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
    std::vector<ThreeBodyResult> h_ref(kTraj), h_got(kTraj);
    cuda::launch(
        stream,
        cuda::make_config(
            cuda::grid_dims(yoshida4_grid_blocks(kTraj, kBlockSize)), cuda::block_dims<kBlockSize>()
        ),
        k_threebody_yoshida4<Native>,
        d_inits.data(),
        d_out.data(),
        kTraj,
        kSteps
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ThreeBodyResult>{d_out.data(), kTraj},
        cuda::std::span<ThreeBodyResult>{h_ref}
    );
    stream.sync();

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(
            s,
            cuda::make_config(
                cuda::grid_dims(yoshida4_grid_blocks(kTraj, kBlockSize)),
                cuda::block_dims<kBlockSize>()
            ),
            k_threebody_yoshida4<LibEmu>,
            d_inits.data(),
            d_out.data(),
            kTraj,
            kSteps
        );
    });
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ThreeBodyResult>{d_out.data(), kTraj},
        cuda::std::span<ThreeBodyResult>{h_got}
    );
    stream.sync();
    int exact = 0, flipped = 0;
    for (int i = 0; i < kTraj; ++i) {
        if (h_got[i].escapee != h_ref[i].escapee) ++flipped;
        bool eq = (h_got[i].escapee == h_ref[i].escapee) &&
                  (std::bit_cast<uint64_t>(h_got[i].energy0) ==
                   std::bit_cast<uint64_t>(h_ref[i].energy0)) &&
                  (std::bit_cast<uint64_t>(h_got[i].energy_end) ==
                   std::bit_cast<uint64_t>(h_ref[i].energy_end));
        for (int j = 0; j < 6 && eq; ++j) {
            eq = (std::bit_cast<uint64_t>(h_got[i].q[j]) ==
                  std::bit_cast<uint64_t>(h_ref[i].q[j])) &&
                 (std::bit_cast<uint64_t>(h_got[i].v[j]) == std::bit_cast<uint64_t>(h_ref[i].v[j]));
        }
        if (eq) ++exact;
    }
    if (flipped != 0 || exact != kTraj) {
        throw std::runtime_error("Burrau 3-body CCCL_fp64emu_high_lib failed bit-exact check");
    }
    add_text(state, "chaos/bit_exact", "Bit-Exact", "yes");
}
NVBENCH_BENCH(bench_cccl_lib_chaotic_ode);

// --- Stiff ODE (Robertson, E5) ---

void bench_cccl_lib_stiff_ode(nvbench::state& state) {
    using namespace fp64_emu::stiff_ode;
    const auto problem = state.get_string("Problem");
    const auto n_cells = static_cast<int>(state.get_int64("Cells"));
    const bool is_e5 = (problem == "E5");
    constexpr int kBlockSize = 32;

    std::vector<StiffCellParams> params(n_cells);
    params[0] = {1.0, 1.0, 1.0};
    std::mt19937_64 rng(20270402);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(0.85, 1.15);
    for (int i = 1; i < n_cells; ++i) params[i] = {dist(rng), dist(rng), dist(rng)};

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_params = cuda::make_buffer<StiffCellParams>(stream, pool, n_cells, cuda::no_init);
    auto d_out = cuda::make_buffer<StiffCellResult>(stream, pool, n_cells, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const StiffCellParams>{params},
        cuda::std::span<StiffCellParams>{d_params.data(), static_cast<std::size_t>(n_cells)}
    );

    auto ref_kern = is_e5 ? k_stiff_ode<Native, E5Problem, kBlockSize>
                          : k_stiff_ode<Native, RobertsonProblem, kBlockSize>;
    auto lib_kern = is_e5 ? k_stiff_ode<LibEmu, E5Problem, kBlockSize>
                          : k_stiff_ode<LibEmu, RobertsonProblem, kBlockSize>;
    set_max_smem_carveout(ref_kern);
    set_max_smem_carveout(lib_kern);
    const int dim = is_e5 ? E5Problem::kDim : RobertsonProblem::kDim;

    std::vector<StiffCellResult> h_ref(n_cells), h_got(n_cells);
    const int stiff_blocks = is_e5 ? stiff_ode_grid_blocks<E5Problem, kBlockSize>(n_cells)
                                   : stiff_ode_grid_blocks<RobertsonProblem, kBlockSize>(n_cells);
    const auto stiff_cfg =
        cuda::make_config(cuda::grid_dims(stiff_blocks), cuda::block_dims<kBlockSize>());
    cuda::launch(stream, stiff_cfg, ref_kern, d_params.data(), d_out.data(), n_cells);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const StiffCellResult>{d_out.data(), static_cast<std::size_t>(n_cells)},
        cuda::std::span<StiffCellResult>{h_ref}
    );
    stream.sync();

    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(s, stiff_cfg, lib_kern, d_params.data(), d_out.data(), n_cells);
    });
    cuda::copy_bytes(
        stream,
        cuda::std::span<const StiffCellResult>{d_out.data(), static_cast<std::size_t>(n_cells)},
        cuda::std::span<StiffCellResult>{h_got}
    );
    stream.sync();
    int exact = 0, ok = 0;
    for (int i = 0; i < n_cells; ++i) {
        if (h_got[i].status == 0) ++ok;
        bool eq = (h_got[i].acc == h_ref[i].acc) && (h_got[i].rej == h_ref[i].rej) &&
                  (h_got[i].status == h_ref[i].status);
        for (int d = 0; d < dim && eq; ++d) {
            eq = (std::bit_cast<uint64_t>(h_got[i].y[d]) == std::bit_cast<uint64_t>(h_ref[i].y[d]));
        }
        if (eq) ++exact;
    }
    if (ok != n_cells || exact != n_cells) {
        throw std::runtime_error(problem + " CCCL_fp64emu_high_lib failed bit-exact check");
    }
    add_text(
        state, "stiff/converged", "Converged", std::to_string(ok) + "/" + std::to_string(n_cells)
    );
    add_text(state, "stiff/bit_exact", "Bit-Exact", "yes");
}
NVBENCH_BENCH(bench_cccl_lib_stiff_ode)
    .add_string_axis("Problem", {"E5", "Robertson"})
    .add_int64_axis("Cells", {16384, 65536});

// --- Shewchuk orient2d (reports #13218 wrong signs without throwing) ---

void bench_cccl_lib_orient2d(nvbench::state& state) {
    using namespace fp64_emu::orient2d;
    const auto input = state.get_string("Input");
    const auto form = state.get_string("TwoSum");
    const bool inlined = (form == "inline");
    constexpr int kTriangles = 1 << 20;

    std::vector<Triangle> tris(kTriangles);
    std::vector<int8_t> signs(kTriangles);
    std::mt19937_64 rng(20270401);  // NOLINT(cert-msc51-cpp)
    std::uniform_int_distribution<int64_t> coord(0, (1LL << 53) - 1);
    std::uniform_int_distribution<int64_t> base(1LL << 51, 3LL << 51);
    std::uniform_int_distribution<int64_t> step(-(1LL << 25), 1LL << 25);
    std::uniform_int_distribution<int64_t> nudge(-1, 1);
    for (int i = 0; i < kTriangles; ++i) {
        if (input == "Random") {
            IntTriangle t{coord(rng), coord(rng), coord(rng), coord(rng), coord(rng), coord(rng)};
            tris[i] = {
                t.ax * 0x1p-53,
                t.ay * 0x1p-53,
                t.bx * 0x1p-53,
                t.by * 0x1p-53,
                t.cx * 0x1p-53,
                t.cy * 0x1p-53
            };
            signs[i] = static_cast<int8_t>(exact_sign(t));
        } else if (input == "NearCollinear") {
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
            signs[i] = static_cast<int8_t>(exact_sign(t));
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
            signs[i] = static_cast<int8_t>((det > 0) - (det < 0));
        }
    }

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<Triangle>(stream, pool, kTriangles, cuda::no_init);
    auto d_out = cuda::make_buffer<int8_t>(stream, pool, kTriangles, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Triangle>{tris},
        cuda::std::span<Triangle>{d_in.data(), kTriangles}
    );
    stream.sync();

    auto kern = inlined ? k_orient2d<LibEmu, true> : k_orient2d<LibEmu, false>;
    state.add_element_count(kTriangles, "Triangles");
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        cuda::launch(
            s, cuda::distribute<256>(kTriangles), kern, d_in.data(), d_out.data(), kTriangles
        );
    });
    std::vector<int8_t> h_out(kTriangles);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int8_t>{d_out.data(), kTriangles},
        cuda::std::span<int8_t>{h_out}
    );
    stream.sync();
    int64_t wrong = 0;
    for (int i = 0; i < kTriangles; ++i) wrong += (h_out[i] != signs[i]);
    auto& count = state.add_summary("orient2d/wrong");
    count.set_string("name", "Wrong Signs");
    count.set_int64("value", wrong);
    add_text(state, "orient2d/verdict", "Verdict", wrong == 0 ? "PASS" : "FAIL");
    (void)fmt;
}
NVBENCH_BENCH(bench_cccl_lib_orient2d)
    .add_string_axis("Input", {"Random", "NearCollinear", "WideNearCollinear"})
    .add_string_axis("TwoSum", {"inline", "call"});

}  // namespace
