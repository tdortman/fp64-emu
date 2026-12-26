#include "dgemm_kernels.cuh"
#include "fp64_emu/dual_pipe.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>
#include <nvbench/nvbench.cuh>

#include <cublas_v2.h>

#include <algorithm>
#include <bit>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

namespace {

inline void check_cublas(cublasStatus_t status, const char* what) {
    if (status != CUBLAS_STATUS_SUCCESS) {
        throw std::runtime_error(
            std::string(what) +
            " failed with cublasStatus_t=" + std::to_string(static_cast<int>(status))
        );
    }
}

struct cublas_guard {
    cublasHandle_t handle = nullptr;

    cublas_guard() {
        check_cublas(cublasCreate(&handle), "cublasCreate");
    }
    ~cublas_guard() {
        if (handle != nullptr) {
            cublasDestroy(handle);
        }
    }
    cublas_guard(const cublas_guard&) = delete;
    cublas_guard& operator=(const cublas_guard&) = delete;
};

uint64_t double_ulp_diff(double a, double b) {
    if (std::isnan(a) && std::isnan(b)) return 0ULL;
    if (std::isnan(a) || std::isnan(b)) return UINT64_MAX;
    auto ia = std::bit_cast<uint64_t>(a);
    auto ib = std::bit_cast<uint64_t>(b);
    if (ia == ib) return 0ULL;
    auto oa = (ia & (1ULL << 63)) ? (~ia) : (ia | (1ULL << 63));
    auto ob = (ib & (1ULL << 63)) ? (~ib) : (ib | (1ULL << 63));
    return (oa > ob) ? (oa - ob) : (ob - oa);
}

void run_cublas_native_fp64(
    cublasHandle_t h,
    int n,
    const double* d_a,
    const double* d_b,
    double* d_c
) {
    const double alpha = 1.0;
    const double beta = 0.0;
    // Row-major C = A * B via col-major C^T = B^T * A^T.
    check_cublas(
        cublasGemmEx(
            h,
            CUBLAS_OP_N,
            CUBLAS_OP_N,
            n,
            n,
            n,
            &alpha,
            d_b,
            CUDA_R_64F,
            n,
            d_a,
            CUDA_R_64F,
            n,
            &beta,
            d_c,
            CUDA_R_64F,
            n,
            CUBLAS_COMPUTE_64F,
            CUBLAS_GEMM_DEFAULT
        ),
        "cublasGemmEx(Native_FP64)"
    );
}

void run_cublas_emu_fp64(
    cublasHandle_t h,
    int n,
    const double* d_a,
    const double* d_b,
    double* d_c
) {
    const double alpha = 1.0;
    const double beta = 0.0;
    check_cublas(
        cublasGemmEx(
            h,
            CUBLAS_OP_N,
            CUBLAS_OP_N,
            n,
            n,
            n,
            &alpha,
            d_b,
            CUDA_R_64F,
            n,
            d_a,
            CUDA_R_64F,
            n,
            &beta,
            d_c,
            CUDA_R_64F,
            n,
            CUBLAS_COMPUTE_64F_EMULATED_FIXEDPOINT,
            CUBLAS_GEMM_DEFAULT
        ),
        "cublasGemmEx(FP64_Emu)"
    );
}

void bench_dgemm(nvbench::state& state) {
    using namespace fp64_emu::dgemm;

    const auto n = static_cast<int>(state.get_int64("N"));
    const std::string dist_name = state.get_string("Dist");
    const std::string method = state.get_string("Method");

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::size_t elems = static_cast<std::size_t>(n) * static_cast<std::size_t>(n);
    std::vector<double> h_a(elems);
    std::vector<double> h_b(elems);
    std::mt19937_64 rng(0x20261224ULL ^ static_cast<uint64_t>(n));  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);
    for (std::size_t i = 0; i < elems; ++i) {
        h_a[i] = u(rng);
        h_b[i] = u(rng);
    }
    if (dist_name == "WideRange") {
        // Every product is O(1) and the true sum is O(sqrt(N)), while each row of A and
        // column of B spans 10^18 >> 2^54 (breaking fixed-point Ozaki-II mantissa slicing).
        for (int i = 0; i < n; ++i) {
            h_a[static_cast<std::size_t>(i) * static_cast<std::size_t>(n)] = u(rng) * 1e18;
            h_b[static_cast<std::size_t>(i)] = u(rng) * 1e-18;
        }
    }

    auto d_a = cuda::make_buffer<double>(stream, pool, elems, cuda::no_init);
    auto d_b = cuda::make_buffer<double>(stream, pool, elems, cuda::no_init);
    auto d_c = cuda::make_buffer<double>(stream, pool, elems, cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, elems, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_a}, cuda::std::span<double>{d_a.data(), elems}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_b}, cuda::std::span<double>{d_b.data(), elems}
    );

    fp64_emu::dual_pipe::runner dp(dev, 1);

    const bool uses_cublas =
        (method == "cuBLAS_Native_FP64" || method == "cuBLAS_FP64_Emu_Dynamic" ||
         method == "cuBLAS_FP64_Emu_Fixed55");
    cublas_guard blas;
    check_cublas(cublasSetStream(blas.handle, stream.get()), "cublasSetStream");

    constexpr std::size_t kEmuWorkspaceBytes = 512ULL * 1024ULL * 1024ULL;
    auto d_blas_ws = cuda::make_buffer<std::byte>(
        stream,
        pool,
        (method == "cuBLAS_FP64_Emu_Dynamic" || method == "cuBLAS_FP64_Emu_Fixed55")
            ? kEmuWorkspaceBytes
            : 0u,
        cuda::no_init
    );
    if (d_blas_ws.size() > 0u) {
        check_cublas(
            cublasSetWorkspace(blas.handle, d_blas_ws.data(), d_blas_ws.size()),
            "cublasSetWorkspace"
        );
    }
    if (method == "cuBLAS_FP64_Emu_Dynamic" || method == "cuBLAS_FP64_Emu_Fixed55") {
        check_cublas(
            cublasSetMathMode(blas.handle, CUBLAS_FP64_EMULATED_FIXEDPOINT_MATH),
            "cublasSetMathMode(emulated)"
        );
        check_cublas(
            cublasSetEmulationStrategy(blas.handle, CUBLAS_EMULATION_STRATEGY_EAGER),
            "cublasSetEmulationStrategy"
        );
        if (method == "cuBLAS_FP64_Emu_Dynamic") {
            check_cublas(
                cublasSetFixedPointEmulationMantissaControl(
                    blas.handle, CUDA_EMULATION_MANTISSA_CONTROL_DYNAMIC
                ),
                "cublasSetFixedPointEmulationMantissaControl(dynamic)"
            );
        } else {
            check_cublas(
                cublasSetFixedPointEmulationMantissaControl(
                    blas.handle, CUDA_EMULATION_MANTISSA_CONTROL_FIXED
                ),
                "cublasSetFixedPointEmulationMantissaControl(fixed)"
            );
            check_cublas(
                cublasSetFixedPointEmulationMaxMantissaBitCount(blas.handle, 55),
                "cublasSetFixedPointEmulationMaxMantissaBitCount(55)"
            );
        }
    }

    auto run_solo_native = [&](cuda::stream_ref s, double* dst) {
        gemm_bit_exact(dp, s, d_a.data(), d_b.data(), dst, n, n, n, mode::native);
    };

    auto invoke = [&](cuda::stream_ref s) {
        if (method == "cuBLAS_Native_FP64") {
            run_cublas_native_fp64(blas.handle, n, d_a.data(), d_b.data(), d_c.data());
        } else if (method == "cuBLAS_FP64_Emu_Dynamic" || method == "cuBLAS_FP64_Emu_Fixed55") {
            run_cublas_emu_fp64(blas.handle, n, d_a.data(), d_b.data(), d_c.data());
        } else if (method == "Native_FP64") {
            run_solo_native(s, d_c.data());
        } else if (method == "uFP64") {
            gemm_bit_exact(dp, s, d_a.data(), d_b.data(), d_c.data(), n, n, n, mode::ufp64_exact);
        } else if (method == "uFP64_Pure") {
            gemm_bit_exact(
                dp, s, d_a.data(), d_b.data(), d_c.data(), n, n, n, mode::ufp64_pure_exact
            );
        } else if (method == "DualPipe_BitExact") {
            gemm_bit_exact(dp, s, d_a.data(), d_b.data(), d_c.data(), n, n, n, mode::dual_pipe);
        }
    };

    // Exact K-order Native_FP64 reference.
    run_solo_native(stream, d_ref.data());
    invoke(stream);

    std::vector<double> h_c(elems);
    std::vector<double> h_ref(elems);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_c.data(), elems}, cuda::std::span<double>{h_c}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_ref.data(), elems}, cuda::std::span<double>{h_ref}
    );
    stream.sync();

    std::size_t bit_mismatches = 0;
    uint64_t max_ulp = 0ULL;
    double sq_err = 0.0;
    double sq_ref = 0.0;
    for (std::size_t i = 0; i < elems; ++i) {
        const auto ba = std::bit_cast<uint64_t>(h_c[i]);
        const auto bb = std::bit_cast<uint64_t>(h_ref[i]);
        if (ba != bb) {
            ++bit_mismatches;
            max_ulp = std::max(max_ulp, double_ulp_diff(h_c[i], h_ref[i]));
        }
        const double diff = h_c[i] - h_ref[i];
        sq_err += diff * diff;
        sq_ref += h_ref[i] * h_ref[i];
    }
    const double frob_rel = std::sqrt(sq_err) / std::max(std::sqrt(sq_ref), 1e-300);

    auto& s_exact = state.add_summary("BitExact");
    s_exact.set_string("name", "BitExact");
    s_exact.set_string("value", bit_mismatches == 0 ? "yes" : "no");
    char ulp_buf[32];
    char frob_buf[32];
    std::snprintf(ulp_buf, sizeof(ulp_buf), "%llu", static_cast<unsigned long long>(max_ulp));
    std::snprintf(frob_buf, sizeof(frob_buf), "%.2e", frob_rel);
    auto& s_ulp = state.add_summary("MaxULP");
    s_ulp.set_string("name", "MaxULP");
    s_ulp.set_string("value", ulp_buf);
    auto& s_frob = state.add_summary("FrobRelErr");
    s_frob.set_string("name", "FrobRelErr");
    s_frob.set_string("value", frob_buf);

    if ((method == "uFP64" || method == "uFP64_Pure" || method == "DualPipe_BitExact") &&
        bit_mismatches > 0) {
        throw std::runtime_error(
            method + " N=" + std::to_string(n) + " Dist=" + dist_name + " had " +
            std::to_string(bit_mismatches) + " bit mismatches vs Native_FP64"
        );
    }

    const std::size_t flops = 2ULL * static_cast<std::size_t>(n) * static_cast<std::size_t>(n) *
                              static_cast<std::size_t>(n);
    state.add_element_count(flops, "FLOPs");

    cudaStream_t cur_stream = stream.get();
    state.exec([&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (uses_cublas && s.get() != cur_stream) {
            cur_stream = s.get();
            check_cublas(cublasSetStream(blas.handle, cur_stream), "cublasSetStream(exec)");
            if (d_blas_ws.size() > 0u) {
                check_cublas(
                    cublasSetWorkspace(blas.handle, d_blas_ws.data(), d_blas_ws.size()),
                    "cublasSetWorkspace(exec)"
                );
            }
        }
        invoke(s);
    });
}

}  // namespace

NVBENCH_BENCH(bench_dgemm)
    .add_int64_axis("N", {1024, 2048, 4096})
    .add_string_axis("Dist", {"Uniform", "WideRange"})
    .add_string_axis(
        "Method",
        {
            "cuBLAS_Native_FP64",
            "cuBLAS_FP64_Emu_Dynamic",
            "cuBLAS_FP64_Emu_Fixed55",
            "Native_FP64",
            "uFP64",
            "uFP64_Pure",
            "DualPipe_BitExact",
        }
    );
