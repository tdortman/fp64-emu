// Device-side CUDA kernels for the NVlabs/cuFuzz GPU fuzzing harness.
// Compiled by standard nvcc so the host AFL++ harness can be instrumented with afl-clang-fast++
// without cudafe++ host-compiler version conflicts.

#include "fuzz_cufuzz_gpu_iface.hpp"

#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>
#ifdef FP64_EMU_HAVE_CUBLAS
    #include <cublas_v2.h>
    #include <fp64_emu/dgemm_tc.cuh>
#endif

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <cstddef>
#include <cstdint>
#include <stdexcept>

// Global C++ symbol matching `_Z26cufuzz_notification_kerneli` in cuFuzz's `cufuzz_cov.cu:352`.
__global__ void cufuzz_notification_kernel(int /*signal_id*/) {}

namespace fp64_emu_cufuzz {
namespace {

using namespace fp64_emu;

__device__ bool is_valid_ufp64(ufp64 v) noexcept {
    // Matches Ufp64.Valid in proofs/Ufp64Proofs/Spec.lean and check_ufp64_invariant in
    // fuzz_ufp64.cu.
    if (v.exp != v.exp) return true;  // NaN
    const int64_t s64 = v.m >> 63;
    const auto mag = static_cast<uint64_t>((v.m ^ s64) - s64);
    if ((mag & 0xFFULL) != 0ULL) return false;
    if (mag < (1ULL << 60) || mag > (1ULL << 61)) return false;
    if (v.exp == -detail::unpacked::kInf || v.exp == detail::unpacked::kInf) return true;
    if (truncf(v.exp) != v.exp) return false;
    const int e = static_cast<int>(v.exp);
    if (e < -1075 || e > 1023) return false;
    if (mag == (1ULL << 61) && e >= 1023) return false;
    if (e < -1022) {
        const int shift = (-1022 - e) + 8;
        if (shift >= 64) return false;
        if ((mag & ((1ULL << shift) - 1ULL)) != 0ULL) return false;
    }
    return true;
}

__global__ void k_fuzz_core_warp(const CoreLaneIn* in, CoreLaneOut* out) {
    const int tid = static_cast<int>(threadIdx.x);
    if (tid >= kWarpLanes) return;
    const CoreLaneIn lane = in[tid];
    const ufp64 a{__longlong_as_double(static_cast<long long>(lane.ba))};
    const ufp64 b{__longlong_as_double(static_cast<long long>(lane.bb))};
    const ufp64 c{__longlong_as_double(static_cast<long long>(lane.bc))};

    ufp64 res{};
    switch (lane.op % 7u) {
        case 0:
            switch (lane.rnd & 3u) {
                case 0:
                    res = a + b;
                    break;
                case 1:
                    res = add_rz(a, b);
                    break;
                case 2:
                    res = add_rd(a, b);
                    break;
                default:
                    res = add_ru(a, b);
                    break;
            }
            break;
        case 1:
            switch (lane.rnd & 3u) {
                case 0:
                    res = a - b;
                    break;
                case 1:
                    res = sub_rz(a, b);
                    break;
                case 2:
                    res = sub_rd(a, b);
                    break;
                default:
                    res = sub_ru(a, b);
                    break;
            }
            break;
        case 2:
            switch (lane.rnd & 3u) {
                case 0:
                    res = a * b;
                    break;
                case 1:
                    res = mul_rz(a, b);
                    break;
                case 2:
                    res = mul_rd(a, b);
                    break;
                default:
                    res = mul_ru(a, b);
                    break;
            }
            break;
        case 3:
            switch (lane.rnd & 3u) {
                case 0:
                    res = fma(a, b, c);
                    break;
                case 1:
                    res = fma_rz(a, b, c);
                    break;
                case 2:
                    res = fma_rd(a, b, c);
                    break;
                default:
                    res = fma_ru(a, b, c);
                    break;
            }
            break;
        case 4:
            switch (lane.rnd & 3u) {
                case 0:
                    res = a / b;
                    break;
                case 1:
                    res = div_rz(a, b);
                    break;
                case 2:
                    res = div_rd(a, b);
                    break;
                default:
                    res = div_ru(a, b);
                    break;
            }
            break;
        case 5:
            switch (lane.rnd & 3u) {
                case 0:
                    res = sqrt(a);
                    break;
                case 1:
                    res = sqrt_rz(a);
                    break;
                case 2:
                    res = sqrt_rd(a);
                    break;
                default:
                    res = sqrt_ru(a);
                    break;
            }
            break;
        default: {
            const auto a0 = static_cast<int32_t>(a.m);
            const auto a1 = static_cast<int32_t>((a.m + 0x80000000LL) >> 32);
            const float a_exp4 = __fadd_rn(a.exp, 4.0f);
            const auto b0 = static_cast<int32_t>(b.m);
            const auto b1 = static_cast<int32_t>((b.m + 0x80000000LL) >> 32);
            bool cold = false;
            res = fma_presplit_fast(a0, a1, a_exp4, b0, b1, b.exp, c, cold);
            if (cold) {
                res = fma_presplit_fallback(a0, a1, a_exp4, b0, b1, b.exp, c);
            }
            break;
        }
    }

    out[tid].bits = static_cast<uint64_t>(__double_as_longlong(static_cast<double>(res)));
    out[tid].valid = is_valid_ufp64(res) ? 1u : 0u;
}

__device__ double eval_math_36(int id, double xd, double yd) noexcept {
    const ufp64 x{xd};
    const ufp64 y{yd};
    switch (id) {
        case 0:
            return static_cast<double>(exp(x));
        case 1:
            return static_cast<double>(exp2(x));
        case 2:
            return static_cast<double>(expm1(x));
        case 3:
            return static_cast<double>(log(x));
        case 4:
            return static_cast<double>(log2(x));
        case 5:
            return static_cast<double>(log10(x));
        case 6:
            return static_cast<double>(log1p(x));
        case 7:
            return static_cast<double>(pow(x, y));
        case 8:
            return static_cast<double>(sin(x));
        case 9:
            return static_cast<double>(cos(x));
        case 10:
            return static_cast<double>(tan(x));
        case 11:
            return static_cast<double>(sinpi(x));
        case 12:
            return static_cast<double>(cospi(x));
        case 13:
            return static_cast<double>(atan(x));
        case 14:
            return static_cast<double>(atan2(x, y));
        case 15:
            return static_cast<double>(asin(x));
        case 16:
            return static_cast<double>(acos(x));
        case 17:
            return static_cast<double>(hypot(x, y));
        case 18:
            return static_cast<double>(cbrt(x));
        case 19:
            return static_cast<double>(sinh(x));
        case 20:
            return static_cast<double>(cosh(x));
        case 21:
            return static_cast<double>(tanh(x));
        case 22:
            return static_cast<double>(asinh(x));
        case 23:
            return static_cast<double>(acosh(x));
        case 24:
            return static_cast<double>(atanh(x));
        case 25:
            return static_cast<double>(erf(x));
        case 26:
            return static_cast<double>(erfc(x));
        case 27:
            return static_cast<double>(normcdf(x));
        case 28:
            return static_cast<double>(erfinv(x));
        case 29:
            return static_cast<double>(erfcinv(x));
        case 30:
            return static_cast<double>(lgamma(x));
        case 31:
            return static_cast<double>(tgamma(x));
        case 32: {
            ufp64 s{}, c{};
            sincos(x, s, c);
            return static_cast<double>(s);
        }
        case 33: {
            ufp64 s{}, c{};
            sincos(x, s, c);
            return static_cast<double>(c);
        }
        case 34: {
            ufp64 s{}, c{};
            sincospi(x, s, c);
            return static_cast<double>(s);
        }
        case 35: {
            ufp64 s{}, c{};
            sincospi(x, s, c);
            return static_cast<double>(c);
        }
        default:
            return 0.0;
    }
}

__global__ void k_fuzz_math_warp(const MathLaneIn* in, uint64_t* out) {
    const int tid = static_cast<int>(threadIdx.x);
    if (tid >= kWarpLanes) return;
    const MathLaneIn lane = in[tid];
    const double xd = __longlong_as_double(static_cast<long long>(lane.bx));
    const double yd = __longlong_as_double(static_cast<long long>(lane.by));
    const double res = eval_math_36(lane.fid, xd, yd);
    out[tid] = static_cast<uint64_t>(__double_as_longlong(res));
}

}  // namespace

struct GpuState {
    cuda::device_ref dev;
    cuda::stream stream;
    cuda::device_memory_pool_ref pool;
    cuda::device_buffer<CoreLaneIn> d_core_in;
    cuda::device_buffer<CoreLaneOut> d_core_out;
    cuda::device_buffer<MathLaneIn> d_math_in;
    cuda::device_buffer<uint64_t> d_math_out;
#ifdef FP64_EMU_HAVE_CUBLAS
    cublasHandle_t cublas{};
    fp64_emu::dgemm_tc::workspace tc_ws;
    cuda::device_buffer<double> d_a;
    cuda::device_buffer<double> d_b;
    cuda::device_buffer<double> d_c_tc;
    cuda::device_buffer<double> d_c_ref;
#endif

    explicit GpuState(cuda::device_ref d)
        : dev(d),
          stream(d),
          pool(cuda::device_default_memory_pool(d)),
          d_core_in(cuda::make_buffer<CoreLaneIn>(stream, pool, kWarpLanes, cuda::no_init)),
          d_core_out(cuda::make_buffer<CoreLaneOut>(stream, pool, kWarpLanes, cuda::no_init)),
          d_math_in(cuda::make_buffer<MathLaneIn>(stream, pool, kWarpLanes, cuda::no_init)),
          d_math_out(cuda::make_buffer<uint64_t>(stream, pool, kWarpLanes, cuda::no_init))
#ifdef FP64_EMU_HAVE_CUBLAS
          ,
          tc_ws(d, stream),
          d_a(cuda::make_buffer<double>(
              stream,
              pool,
              static_cast<std::size_t>(kMaxDgemmM) * kMaxDgemmK,
              cuda::no_init
          )),
          d_b(cuda::make_buffer<double>(
              stream,
              pool,
              static_cast<std::size_t>(kMaxDgemmK) * kMaxDgemmN,
              cuda::no_init
          )),
          d_c_tc(
              cuda::make_buffer<double>(
                  stream,
                  pool,
                  static_cast<std::size_t>(kMaxDgemmM) * kMaxDgemmN,
                  cuda::no_init
              )
          ),
          d_c_ref(
              cuda::make_buffer<double>(
                  stream,
                  pool,
                  static_cast<std::size_t>(kMaxDgemmM) * kMaxDgemmN,
                  cuda::no_init
              )
          )
#endif
    {
#ifdef FP64_EMU_HAVE_CUBLAS
        if (cublasCreate(&cublas) != CUBLAS_STATUS_SUCCESS ||
            cublasSetStream(cublas, stream.get()) != CUBLAS_STATUS_SUCCESS) {
            throw std::runtime_error("cublasCreate/cublasSetStream failed");
        }
#endif
        stream.sync();
    }

    ~GpuState() {
#ifdef FP64_EMU_HAVE_CUBLAS
        if (cublas) cublasDestroy(cublas);
#endif
    }
};

GpuState* create_gpu_state() {
    if (cuda::devices.size() == 0) {
        throw std::runtime_error("No CUDA devices available");
    }
    return new GpuState(cuda::devices[0]);
}

void destroy_gpu_state(GpuState* state) noexcept {
    delete state;
}

void signal_iteration(GpuState* state, int signal_id) {
    // cuFuzz's NVBit tool (cufuzz_cov.cu:352) intercepts cuLaunchKernel/cuLaunchKernel_ptsz.
    cufuzz_notification_kernel<<<1, 1, 0, state->stream.get()>>>(signal_id);
    state->stream.sync();
}

void run_core_warp(GpuState* state, const CoreLaneIn* h_in, CoreLaneOut* h_out) {
    cuda::copy_bytes(
        state->stream,
        cuda::std::span<const CoreLaneIn>{h_in, kWarpLanes},
        cuda::std::span<CoreLaneIn>{state->d_core_in.data(), kWarpLanes}
    );
    // cuFuzz's NVBit tool (cufuzz_cov.cu:342) hooks cuLaunchKernel/cuLaunchKernel_ptsz, not
    // cuLaunchKernelEx.
    k_fuzz_core_warp<<<1, kWarpLanes, 0, state->stream.get()>>>(
        state->d_core_in.data(), state->d_core_out.data()
    );
    cuda::copy_bytes(
        state->stream,
        cuda::std::span<const CoreLaneOut>{state->d_core_out.data(), kWarpLanes},
        cuda::std::span<CoreLaneOut>{h_out, kWarpLanes}
    );
    state->stream.sync();
}

void run_math_warp(GpuState* state, const MathLaneIn* h_in, uint64_t* h_out) {
    cuda::copy_bytes(
        state->stream,
        cuda::std::span<const MathLaneIn>{h_in, kWarpLanes},
        cuda::std::span<MathLaneIn>{state->d_math_in.data(), kWarpLanes}
    );
    // cuFuzz's NVBit tool (cufuzz_cov.cu:342) hooks cuLaunchKernel/cuLaunchKernel_ptsz.
    k_fuzz_math_warp<<<1, kWarpLanes, 0, state->stream.get()>>>(
        state->d_math_in.data(), state->d_math_out.data()
    );
    cuda::copy_bytes(
        state->stream,
        cuda::std::span<const uint64_t>{state->d_math_out.data(), kWarpLanes},
        cuda::std::span<uint64_t>{h_out, kWarpLanes}
    );
    state->stream.sync();
}

bool has_cublas() noexcept {
#ifdef FP64_EMU_HAVE_CUBLAS
    return true;
#else
    return false;
#endif
}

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
) {
#ifdef FP64_EMU_HAVE_CUBLAS
    const std::size_t na = static_cast<std::size_t>(M) * static_cast<std::size_t>(K);
    const std::size_t nb = static_cast<std::size_t>(K) * static_cast<std::size_t>(N);
    const std::size_t nc = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
    cuda::copy_bytes(
        state->stream,
        cuda::std::span<const double>{h_a, na},
        cuda::std::span<double>{state->d_a.data(), na}
    );
    cuda::copy_bytes(
        state->stream,
        cuda::std::span<const double>{h_b, nb},
        cuda::std::span<double>{state->d_b.data(), nb}
    );
    if (trans_b) {
        fp64_emu::dgemm_tc::gemm_exact_tc<true>(
            state->cublas,
            state->tc_ws,
            state->stream,
            state->d_a.data(),
            state->d_b.data(),
            state->d_c_tc.data(),
            M,
            N,
            K
        );
        fp64_emu::dgemm_tc::gemm_exact_kulisch_ref<true>(
            state->stream, state->d_a.data(), state->d_b.data(), state->d_c_ref.data(), M, N, K
        );
    } else {
        fp64_emu::dgemm_tc::gemm_exact_tc<false>(
            state->cublas,
            state->tc_ws,
            state->stream,
            state->d_a.data(),
            state->d_b.data(),
            state->d_c_tc.data(),
            M,
            N,
            K
        );
        fp64_emu::dgemm_tc::gemm_exact_kulisch_ref<false>(
            state->stream, state->d_a.data(), state->d_b.data(), state->d_c_ref.data(), M, N, K
        );
    }
    cuda::copy_bytes(
        state->stream,
        cuda::std::span<const double>{state->d_c_tc.data(), nc},
        cuda::std::span<double>{h_c_tc, nc}
    );
    cuda::copy_bytes(
        state->stream,
        cuda::std::span<const double>{state->d_c_ref.data(), nc},
        cuda::std::span<double>{h_c_ref, nc}
    );
    state->stream.sync();
#else
    (void)state;
    (void)M;
    (void)N;
    (void)K;
    (void)trans_b;
    (void)h_a;
    (void)h_b;
    (void)h_c_tc;
    (void)h_c_ref;
#endif
}

}  // namespace fp64_emu_cufuzz
