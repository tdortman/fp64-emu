#include <fp64_emu/dgemm.cuh>
#include <fp64_emu/dgemm_tc.cuh>
#include <fp64_emu/dual_pipe.cuh>
#include <fp64_emu/ufp64.cuh>

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <cublas_v2.h>
#include <gtest/gtest.h>

#include <array>
#include <bit>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <stdexcept>
#include <string>
#include <vector>

namespace {

using fp64_emu::ufp64;

class ScopedDeviceGuard {
   private:
    int prev_device_ = 0;
    bool switched_ = false;

   public:
    explicit ScopedDeviceGuard(int target) {
        if (cudaGetDevice(&prev_device_) == cudaSuccess && prev_device_ != target) {
            if (cudaSetDevice(target) == cudaSuccess) {
                switched_ = true;
            }
        }
    }
    ~ScopedDeviceGuard() {
        if (switched_) {
            (void)cudaSetDevice(prev_device_);
        }
    }
    ScopedDeviceGuard(const ScopedDeviceGuard&) = delete;
    ScopedDeviceGuard& operator=(const ScopedDeviceGuard&) = delete;
};

struct DeviceCublasHandle {
    int device_id;
    cublasHandle_t handle = nullptr;

    explicit DeviceCublasHandle(int dev) : device_id(dev) {
        ScopedDeviceGuard guard(device_id);
        cublasStatus_t st = cublasCreate(&handle);
        if (st != CUBLAS_STATUS_SUCCESS) {
            throw std::runtime_error(
                "cublasCreate failed: " + std::to_string(static_cast<int>(st))
            );
        }
    }
    ~DeviceCublasHandle() {
        if (handle != nullptr) {
            ScopedDeviceGuard guard(device_id);
            cublasDestroy(handle);
        }
    }
    DeviceCublasHandle(const DeviceCublasHandle&) = delete;
    DeviceCublasHandle& operator=(const DeviceCublasHandle&) = delete;
};

__global__ void
pure_fma_kernel(const double* a, const double* b, const double* c, double* out, std::size_t count) {
    const std::size_t idx =
        static_cast<std::size_t>(blockIdx.x) * static_cast<std::size_t>(blockDim.x) + threadIdx.x;
    if (idx < count) {
        out[idx] = static_cast<double>(fp64_emu::fma(ufp64{a[idx]}, ufp64{b[idx]}, ufp64{c[idx]}));
    }
}

std::vector<double>
host_k_order_gemm(const std::vector<double>& a, const std::vector<double>& b, int M, int N, int K) {
    std::vector<double> out(static_cast<std::size_t>(M) * static_cast<std::size_t>(N), 0.0);
    for (int i = 0; i < M; ++i) {
        for (int j = 0; j < N; ++j) {
            double acc = 0.0;
            for (int k = 0; k < K; ++k) {
                acc = std::fma(
                    a[static_cast<std::size_t>(i) * static_cast<std::size_t>(K) + k],
                    b[static_cast<std::size_t>(k) * static_cast<std::size_t>(N) + j],
                    acc
                );
            }
            out[static_cast<std::size_t>(i) * static_cast<std::size_t>(N) + j] = acc;
        }
    }
    return out;
}

TEST(MultiGpuTest, ExplicitDeviceExecutionPreservesCallerDevice) {
    ASSERT_GT(cuda::devices.size(), 0u);
    const auto num_devices = static_cast<int>(cuda::devices.size());

    std::printf("Testing %d CUDA device(s):\n", num_devices);
    for (cuda::device_ref dev : cuda::devices) {
        const int target_id = dev.get();
        const int mismatched = (num_devices > 1) ? ((target_id + 1) % num_devices) : target_id;
        const auto dev_name = dev.name();
        std::printf(
            "  device %d: %.*s (caller current device=%d)\n",
            target_id,
            static_cast<int>(dev_name.size()),
            dev_name.data(),
            mismatched
        );

        cuda::stream stream{dev};
        auto pool = cuda::device_default_memory_pool(dev);

        auto check_caller_device = [&]() {
            int current = -1;
            ASSERT_EQ(cudaGetDevice(&current), cudaSuccess);
            ASSERT_EQ(current, mismatched);
        };

        // 1. ufp64 (pure) FMA kernel under mismatched current device.
        ASSERT_EQ(cudaSetDevice(mismatched), cudaSuccess);
        {
            constexpr std::size_t kCount = 257;
            std::vector<double> host_a(kCount), host_b(kCount), host_c(kCount),
                host_out(kCount, 0.0);
            for (std::size_t i = 0; i < kCount; ++i) {
                host_a[i] = (i % 2 == 0 ? 1.0 : -1.0) * (1.0 + static_cast<double>(i) * 1e-3);
                host_b[i] = 1.5 + static_cast<double>(i) * 0x1p-10;
                host_c[i] = (i == 0) ? 0x1p-52 : -0.25 * static_cast<double>(i % 7);
            }
            auto dev_a = cuda::make_buffer<double>(stream, pool, kCount, cuda::no_init);
            auto dev_b = cuda::make_buffer<double>(stream, pool, kCount, cuda::no_init);
            auto dev_c = cuda::make_buffer<double>(stream, pool, kCount, cuda::no_init);
            auto dev_out = cuda::make_buffer<double>(stream, pool, kCount, cuda::no_init);
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{host_a},
                cuda::std::span<double>{dev_a.data(), kCount}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{host_b},
                cuda::std::span<double>{dev_b.data(), kCount}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{host_c},
                cuda::std::span<double>{dev_c.data(), kCount}
            );
            cuda::launch(
                stream,
                cuda::distribute<128>(kCount),
                pure_fma_kernel,
                dev_a.data(),
                dev_b.data(),
                dev_c.data(),
                dev_out.data(),
                kCount
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{dev_out.data(), kCount},
                cuda::std::span<double>{host_out}
            );
            stream.sync();
            for (std::size_t i = 0; i < kCount; ++i) {
                const double expected = std::fma(host_a[i], host_b[i], host_c[i]);
                ASSERT_EQ(std::bit_cast<uint64_t>(host_out[i]), std::bit_cast<uint64_t>(expected));
            }
            check_caller_device();
        }

        // 2. dual_pipe::runner + dgemm::gemm_bit_exact (span overloads) under mismatched device.
        ASSERT_EQ(cudaSetDevice(mismatched), cudaSuccess);
        {
            constexpr int M = 64, N = 64, K = 32;
            const std::size_t size_a = static_cast<std::size_t>(M) * K;
            const std::size_t size_b = static_cast<std::size_t>(K) * N;
            const std::size_t size_c = static_cast<std::size_t>(M) * N;
            std::vector<double> host_a(size_a), host_b(size_b), host_c(size_c, 0.0);
            for (std::size_t i = 0; i < size_a; ++i)
                host_a[i] = std::sin(static_cast<double>(i) * 0.13);
            for (std::size_t i = 0; i < size_b; ++i)
                host_b[i] = std::cos(static_cast<double>(i) * 0.17);
            const std::vector<double> expected = host_k_order_gemm(host_a, host_b, M, N, K);

            auto dev_a = cuda::make_buffer<double>(stream, pool, size_a, cuda::no_init);
            auto dev_b = cuda::make_buffer<double>(stream, pool, size_b, cuda::no_init);
            auto dev_c = cuda::make_buffer<double>(stream, pool, size_c, cuda::no_init);
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{host_a},
                cuda::std::span<double>{dev_a.data(), size_a}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{host_b},
                cuda::std::span<double>{dev_b.data(), size_b}
            );

            fp64_emu::dual_pipe::runner runner(dev, 1);
            for (auto exec_mode :
                 {fp64_emu::dgemm::mode::ufp64_exact, fp64_emu::dgemm::mode::dual_pipe}) {
                fp64_emu::dgemm::gemm_bit_exact(
                    runner,
                    stream,
                    cuda::std::span<const double>{dev_a.data(), size_a},
                    cuda::std::span<const double>{dev_b.data(), size_b},
                    cuda::std::span<double>{dev_c.data(), size_c},
                    M,
                    N,
                    K,
                    exec_mode
                );
                cuda::copy_bytes(
                    stream,
                    cuda::std::span<const double>{dev_c.data(), size_c},
                    cuda::std::span<double>{host_c}
                );
                stream.sync();
                for (std::size_t i = 0; i < size_c; ++i) {
                    ASSERT_EQ(
                        std::bit_cast<uint64_t>(host_c[i]), std::bit_cast<uint64_t>(expected[i])
                    );
                }
                check_caller_device();
            }
        }

        // 3 & 4. gemm_exact_kulisch_ref + gemm_exact_tc (with exact R1 tie and R4 cancellation).
        {
            constexpr int M = 2, N = 2, K = 7;
            // Row 0: R4 exact cancellation -> 2^-140; Row 1 col 0: R1 tie (1 + 2^-52) * 1.5.
            const std::vector<double> host_a = {
                1.0,
                -1.0,
                0x1p-20,
                0x1p-80,
                0x1p-140,
                -0x1p-20,
                -0x1p-80,
                1.0 + 0x1p-52,
                0.0,
                0.0,
                0.0,
                0.0,
                0.0,
                0.0,
            };
            const std::vector<double> host_b = {
                1.0,
                1.5,
                1.0,
                0.0,
                1.0,
                0.0,
                1.0,
                0.0,
                1.0,
                0.0,
                1.0,
                0.0,
                1.0,
                0.0,
            };
            // Swap row 1 product into col 1 so we test both exact tie and exact cancellation.
            const std::vector<double> expected = {
                0x1p-140,
                1.5,
                1.0 + 0x1p-52,
                std::bit_cast<double>(uint64_t{0x3FF8000000000002ULL}),
            };

            const std::size_t size_a = static_cast<std::size_t>(M) * K;
            const std::size_t size_b = static_cast<std::size_t>(K) * N;
            const std::size_t size_c = static_cast<std::size_t>(M) * N;
            auto dev_a = cuda::make_buffer<double>(stream, pool, size_a, cuda::no_init);
            auto dev_b = cuda::make_buffer<double>(stream, pool, size_b, cuda::no_init);
            auto dev_c = cuda::make_buffer<double>(stream, pool, size_c, cuda::no_init);
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{host_a},
                cuda::std::span<double>{dev_a.data(), size_a}
            );
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{host_b},
                cuda::std::span<double>{dev_b.data(), size_b}
            );

            ASSERT_EQ(cudaSetDevice(mismatched), cudaSuccess);
            fp64_emu::dgemm_tc::gemm_exact_kulisch_ref<false>(
                stream,
                cuda::std::span<const double>{dev_a.data(), size_a},
                cuda::std::span<const double>{dev_b.data(), size_b},
                cuda::std::span<double>{dev_c.data(), size_c},
                M,
                N,
                K
            );
            std::vector<double> host_kulisch(size_c, 0.0);
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{dev_c.data(), size_c},
                cuda::std::span<double>{host_kulisch}
            );
            stream.sync();
            for (std::size_t i = 0; i < size_c; ++i) {
                ASSERT_EQ(
                    std::bit_cast<uint64_t>(host_kulisch[i]), std::bit_cast<uint64_t>(expected[i])
                );
            }
            check_caller_device();

            DeviceCublasHandle cublas(target_id);
            fp64_emu::dgemm_tc::workspace work(dev, stream);
            ASSERT_EQ(cudaSetDevice(mismatched), cudaSuccess);
            fp64_emu::dgemm_tc::gemm_exact_tc<false>(
                cublas.handle,
                work,
                stream,
                cuda::std::span<const double>{dev_a.data(), size_a},
                cuda::std::span<const double>{dev_b.data(), size_b},
                cuda::std::span<double>{dev_c.data(), size_c},
                M,
                N,
                K
            );
            std::vector<double> host_exact(size_c, 0.0);
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{dev_c.data(), size_c},
                cuda::std::span<double>{host_exact}
            );
            stream.sync();
            for (std::size_t i = 0; i < size_c; ++i) {
                ASSERT_EQ(
                    std::bit_cast<uint64_t>(host_exact[i]), std::bit_cast<uint64_t>(expected[i])
                );
            }
            check_caller_device();
        }
    }
}

}  // namespace
