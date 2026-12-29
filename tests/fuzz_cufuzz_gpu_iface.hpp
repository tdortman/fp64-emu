#ifndef FP64_EMU_TESTS_FUZZ_CUFUZZ_GPU_IFACE_HPP
#define FP64_EMU_TESTS_FUZZ_CUFUZZ_GPU_IFACE_HPP

#include <cstdint>

namespace fp64_emu_cufuzz {

inline constexpr int kWarpLanes = 32;
inline constexpr int kMaxDgemmM = 8;
inline constexpr int kMaxDgemmN = 8;
inline constexpr int kMaxDgemmK = 48;

inline constexpr int kSignalStart = 1234;
inline constexpr int kSignalEnd = 5678;

struct CoreLaneIn {
    uint64_t ba;
    uint64_t bb;
    uint64_t bc;
    uint8_t op;
    uint8_t rnd;
};

struct CoreLaneOut {
    uint64_t bits;
    uint8_t valid;
};

struct MathLaneIn {
    uint64_t bx;
    uint64_t by;
    int32_t fid;
};

struct GpuState;

GpuState* create_gpu_state();
void destroy_gpu_state(GpuState* state) noexcept;
void signal_iteration(GpuState* state, int signal_id);
void run_core_warp(GpuState* state, const CoreLaneIn* h_in, CoreLaneOut* h_out);
void run_math_warp(GpuState* state, const MathLaneIn* h_in, uint64_t* h_out);
bool has_cublas() noexcept;
void run_dgemm(
    GpuState* state,
    int M,
    int N,
    int K,
    bool trans_b,
    const double* h_a,
    const double* h_b,
    double* h_c_tc,
    double* h_c_ref
);

}  // namespace fp64_emu_cufuzz

#endif  // FP64_EMU_TESTS_FUZZ_CUFUZZ_GPU_IFACE_HPP
