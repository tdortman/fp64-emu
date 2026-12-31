#include <fp64_emu/dgemm.cuh>
#include <fp64_emu/dgemm_tc.cuh>
#include <fp64_emu/dual_pipe.cuh>
#include "experimental/dgemm_tc_grade_a.cuh"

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
#include <cstdlib>
#include <map>
#include <random>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {

// Exact Kulisch superaccumulator reference for true fl(A * B) + componentwise |A|*|B|.
// Cached once per (N, Dist) outside NVBench timing so every method is scored against exact
// rational arithmetic rounded once (0 ULP on R1-R6) and against Demmel Grade-A bounds.
__global__ void abs_product_gemm_kernel(
    const double* __restrict__ A,
    const double* __restrict__ B,
    double* __restrict__ AB_abs,
    int n
) {
    constexpr int kTile = 16;
    __shared__ double sA[kTile][kTile + 1];
    __shared__ double sB[kTile][kTile];
    const int tx = static_cast<int>(threadIdx.x);
    const int ty = static_cast<int>(threadIdx.y);
    const int row = static_cast<int>(blockIdx.y) * kTile + ty;
    const int col = static_cast<int>(blockIdx.x) * kTile + tx;
    double acc = 0.0;
    for (int k0 = 0; k0 < n; k0 += kTile) {
        sA[ty][tx] =
            (row < n && k0 + tx < n) ? fabs(A[static_cast<int64_t>(row) * n + (k0 + tx)]) : 0.0;
        sB[ty][tx] =
            (k0 + ty < n && col < n) ? fabs(B[static_cast<int64_t>(k0 + ty) * n + col]) : 0.0;
        __syncthreads();
        _Pragma("unroll")
        for (int kk = 0; kk < kTile; ++kk) {
            acc = __fma_rn(sA[ty][kk], sB[kk][tx], acc);
        }
        __syncthreads();
    }
    if (row < n && col < n) {
        AB_abs[static_cast<int64_t>(row) * n + col] = acc;
    }
}

// Power-of-2 exact scaling kernel used for balanced cuBLAS baselines (cost included in timing).
__global__ void apply_column_balance_kernel(
    const double* __restrict__ A,
    const double* __restrict__ B,
    const int16_t* __restrict__ shift_k,
    double* __restrict__ A_bal,
    double* __restrict__ B_bal,
    int n
) {
    const int64_t idx =
        static_cast<int64_t>(blockIdx.x) * static_cast<int64_t>(blockDim.x) + threadIdx.x;
    const int64_t total = static_cast<int64_t>(n) * static_cast<int64_t>(n);
    if (idx >= total) return;
    const int r = static_cast<int>(idx / n);
    const int c = static_cast<int>(idx - static_cast<int64_t>(r) * n);
    A_bal[idx] = ldexp(A[idx], -static_cast<int>(shift_k[c]));
    B_bal[idx] = ldexp(B[idx], static_cast<int>(shift_k[r]));
}

struct ExactRefData {
    std::vector<double> exact;
    std::vector<double> ab_abs;
};

const ExactRefData& get_exact_ref(
    cuda::stream_ref stream,
    const double* d_a,
    const double* d_b,
    double* d_tmp,
    int n,
    const std::string& dist_name
) {
    static std::map<std::pair<int, std::string>, ExactRefData> cache;
    const auto key = std::make_pair(n, dist_name);
    auto it = cache.find(key);
    if (it != cache.end()) return it->second;

    const std::size_t elems = static_cast<std::size_t>(n) * static_cast<std::size_t>(n);
    fp64_emu::dgemm_tc::gemm_exact_kulisch_ref<false>(stream, d_a, d_b, d_tmp, n, n, n);
    ExactRefData data;
    data.exact.resize(elems);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_tmp, elems}, cuda::std::span<double>{data.exact}
    );

    auto cfg = cuda::make_config(
        cuda::grid_dims(
            dim3(static_cast<unsigned>((n + 15) / 16), static_cast<unsigned>((n + 15) / 16), 1u)
        ),
        cuda::block_dims<16, 16>()
    );
    cuda::launch(stream, cfg, abs_product_gemm_kernel, d_a, d_b, d_tmp, n);
    data.ab_abs.resize(elems);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_tmp, elems}, cuda::std::span<double>{data.ab_abs}
    );
    stream.sync();
    return cache.emplace(key, std::move(data)).first->second;
}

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
    int m,
    int n,
    int k,
    const double* d_a,
    const double* d_b,
    double* d_c
) {
    const double alpha = 1.0;
    const double beta = 0.0;
    // Row-major C[m,n] = A[m,k] * B[k,n] via col-major C^T[n,m] = B^T[n,k] * A^T[k,m].
    check_cublas(
        cublasGemmEx(
            h,
            CUBLAS_OP_N,
            CUBLAS_OP_N,
            n,
            m,
            k,
            &alpha,
            d_b,
            CUDA_R_64F,
            n,
            d_a,
            CUDA_R_64F,
            k,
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
    int m,
    int n,
    int k,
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
            m,
            k,
            &alpha,
            d_b,
            CUDA_R_64F,
            n,
            d_a,
            CUDA_R_64F,
            k,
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

std::size_t choose_cublas_emu_workspace_bytes() {
    if (const char* env_mib = std::getenv("CUBLAS_EMU_WS_MIB"); env_mib && env_mib[0] != '\0') {
        const auto mib = static_cast<std::size_t>(std::strtoull(env_mib, nullptr, 10));
        if (mib > 0u) return mib << 20;
    }
    // cuBLAS docs (1.5.2.3): fixed-point emulation workspace never exceeds 8 GiB.
    constexpr std::size_t kMinWs = 512ULL << 20;
    constexpr std::size_t kMaxWs = 8ULL << 30;
    std::size_t free_bytes = 0;
    std::size_t total_bytes = 0;
    if (cudaMemGetInfo(&free_bytes, &total_bytes) == cudaSuccess) {
        return std::max(kMinWs, std::min(kMaxWs, free_bytes / 3));
    }
    return kMinWs;
}

void bench_dgemm(nvbench::state& state) {
    using namespace fp64_emu::dgemm;

    const auto n = static_cast<int>(state.get_int64("N"));
    const std::string dist_name = state.get_string("Dist");
    const std::string method = state.get_string("Method");

    if ((dist_name == "Demmel_2b" || dist_name == "Demmel_2c") && n > 1024) {
        state.skip("Demmel 2b/2c benchmarked at N=1024");
        return;
    }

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
    } else if (dist_name == "DiagScale") {
        // Demmel (2026) Grade-A canonical scaling: A <- A*D, B <- D^{-1}*B where D_kk spans
        // 2^-32 .. 2^+32 (1.8e19 range) along contraction index k. Left/right equilibration
        // cannot remove D; every term contributes O(1), breaking fixed Ozaki-II and forcing
        // dynamic Ozaki-II to fall back to native FP64.
        std::vector<double> d_scale(static_cast<std::size_t>(n));
        for (int k = 0; k < n; ++k) {
            const int exp_k = -32 + (64 * k) / std::max(n - 1, 1);
            d_scale[static_cast<std::size_t>(k)] = std::ldexp(1.0, exp_k);
        }
        for (int i = 0; i < n; ++i) {
            for (int k = 0; k < n; ++k) {
                h_a[static_cast<std::size_t>(i) * static_cast<std::size_t>(n) +
                    static_cast<std::size_t>(k)] *= d_scale[static_cast<std::size_t>(k)];
            }
        }
        for (int k = 0; k < n; ++k) {
            const double inv_dk = 1.0 / d_scale[static_cast<std::size_t>(k)];
            for (int j = 0; j < n; ++j) {
                h_b[static_cast<std::size_t>(k) * static_cast<std::size_t>(n) +
                    static_cast<std::size_t>(j)] *= inv_dk;
            }
        }
    } else if (dist_name == "Demmel_2b" || dist_name == "Demmel_2c") {
        // Demmel et al. (arXiv:2609.12307) Tests 2b & 2c: circularly shifted 2^-32..2^+32
        // scaling followed by random permutations P1*A*P2 and P2^T*B*P3 so every row and column
        // has identical norm (defeating simple diagonal equilibration). Test 2b uses positive
        // entries [1, 2]; Test 2c uses random signed entries [-1, 1].
        std::vector<double> d_scale(static_cast<std::size_t>(n));
        for (int k = 0; k < n; ++k) {
            const int exp_k = -32 + (64 * k) / std::max(n - 1, 1);
            d_scale[static_cast<std::size_t>(k)] = std::ldexp(1.0, exp_k);
        }
        std::vector<int> p1(static_cast<std::size_t>(n)), p2(static_cast<std::size_t>(n)),
            p3(static_cast<std::size_t>(n));
        for (int i = 0; i < n; ++i) {
            p1[static_cast<std::size_t>(i)] = i;
            p2[static_cast<std::size_t>(i)] = i;
            p3[static_cast<std::size_t>(i)] = i;
        }
        std::shuffle(p1.begin(), p1.end(), rng);
        std::shuffle(p2.begin(), p2.end(), rng);
        std::shuffle(p3.begin(), p3.end(), rng);

        std::uniform_real_distribution<double> u_pos(1.0, 2.0);
        const bool signed_mode = (dist_name == "Demmel_2c");
        std::vector<double> a_raw(elems), b_raw(elems);
        for (int i = 0; i < n; ++i) {
            for (int k = 0; k < n; ++k) {
                const int col_a = (k + i) % n;
                const double mag_a = signed_mode ? u(rng) : u_pos(rng);
                a_raw[static_cast<std::size_t>(i) * n + col_a] =
                    mag_a * d_scale[static_cast<std::size_t>(k)];
            }
        }
        for (int j = 0; j < n; ++j) {
            for (int k = 0; k < n; ++k) {
                const int row_b = (k + j) % n;
                const double mag_b = signed_mode ? u(rng) : u_pos(rng);
                b_raw[static_cast<std::size_t>(row_b) * n + j] =
                    mag_b / d_scale[static_cast<std::size_t>(k)];
            }
        }
        for (int i = 0; i < n; ++i) {
            for (int k = 0; k < n; ++k) {
                h_a[static_cast<std::size_t>(i) * n + k] =
                    a_raw[static_cast<std::size_t>(p1[i]) * n + p2[k]];
                h_b[static_cast<std::size_t>(k) * n + i] =
                    b_raw[static_cast<std::size_t>(p2[k]) * n + p3[i]];
            }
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
    fp64_emu::dgemm_tc::workspace tc_ws(dev, stream);

    const bool is_bal_cublas =
        (method == "cuBLAS_Bal_Native_FP64" || method == "cuBLAS_Bal_Emu_Dynamic" ||
         method == "cuBLAS_Bal_Emu_Fixed55" || method == "cuBLAS_Bal_Emu_Fixed64" ||
         method == "cuBLAS_Bal_Emu_Fixed72");
    const bool is_emu_cublas =
        (method == "cuBLAS_FP64_Emu_Dynamic" || method == "cuBLAS_FP64_Emu_Fixed55" ||
         method == "cuBLAS_FP64_Emu_Fixed64" || method == "cuBLAS_FP64_Emu_Fixed72" ||
         method == "cuBLAS_Bal_Emu_Dynamic" || method == "cuBLAS_Bal_Emu_Fixed55" ||
         method == "cuBLAS_Bal_Emu_Fixed64" || method == "cuBLAS_Bal_Emu_Fixed72");
    const bool uses_cublas =
        (method == "cuBLAS_Native_FP64" || is_bal_cublas || is_emu_cublas ||
         method == "GradeA_TC_uFP64" || method == "Exact_TC_uFP64");

    auto d_a_bal =
        cuda::make_buffer<double>(stream, pool, is_bal_cublas ? elems : 0u, cuda::no_init);
    auto d_b_bal =
        cuda::make_buffer<double>(stream, pool, is_bal_cublas ? elems : 0u, cuda::no_init);
    if (is_bal_cublas) {
        tc_ws.ensure(stream, n, n, n);
    }

    cublas_guard blas;
    check_cublas(cublasSetStream(blas.handle, stream.get()), "cublasSetStream");

    const std::size_t emu_ws_bytes = is_emu_cublas ? choose_cublas_emu_workspace_bytes() : 0u;
    auto d_blas_ws = cuda::make_buffer<std::byte>(stream, pool, emu_ws_bytes, cuda::no_init);
    if (d_blas_ws.size() > 0u) {
        check_cublas(
            cublasSetWorkspace(blas.handle, d_blas_ws.data(), d_blas_ws.size()),
            "cublasSetWorkspace"
        );
    }
    if (is_emu_cublas) {
        check_cublas(
            cublasSetMathMode(blas.handle, CUBLAS_FP64_EMULATED_FIXEDPOINT_MATH),
            "cublasSetMathMode(emulated)"
        );
        check_cublas(
            cublasSetEmulationStrategy(blas.handle, CUBLAS_EMULATION_STRATEGY_EAGER),
            "cublasSetEmulationStrategy"
        );
        if (method == "cuBLAS_FP64_Emu_Dynamic" || method == "cuBLAS_Bal_Emu_Dynamic") {
            check_cublas(
                cublasSetFixedPointEmulationMantissaControl(
                    blas.handle, CUDA_EMULATION_MANTISSA_CONTROL_DYNAMIC
                ),
                "cublasSetFixedPointEmulationMantissaControl(dynamic)"
            );
        } else {
            const int mant_bits =
                (method == "cuBLAS_FP64_Emu_Fixed72" || method == "cuBLAS_Bal_Emu_Fixed72")   ? 72
                : (method == "cuBLAS_FP64_Emu_Fixed64" || method == "cuBLAS_Bal_Emu_Fixed64") ? 64
                                                                                              : 55;
            check_cublas(
                cublasSetFixedPointEmulationMantissaControl(
                    blas.handle, CUDA_EMULATION_MANTISSA_CONTROL_FIXED
                ),
                "cublasSetFixedPointEmulationMantissaControl(fixed)"
            );
            check_cublas(
                cublasSetFixedPointEmulationMaxMantissaBitCount(blas.handle, mant_bits),
                "cublasSetFixedPointEmulationMaxMantissaBitCount"
            );
        }
    }

    auto run_solo_native = [&](cuda::stream_ref stream, double* dst) {
        gemm_bit_exact(dp, stream, d_a.data(), d_b.data(), dst, n, n, n, mode::native);
    };
    auto balance_ab = [&](cuda::stream_ref stream) {
        namespace tc_det = fp64_emu::dgemm_tc::detail;
        const int k_blocks = (n + 255) / 256;
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims(k_blocks), cuda::block_dims<256>()),
            tc_det::fill_int32_kernel,
            tc_ws.col_max_exp_a.data(),
            n,
            fp64_emu::dgemm_tc::kEmptyExponent
        );
        const int a_stripes = std::max(1, std::min(32, (n + 31) / 32));
        cuda::launch(
            stream,
            cuda::make_config(
                cuda::grid_dims(
                    dim3(static_cast<unsigned>(k_blocks), static_cast<unsigned>(a_stripes), 1u)
                ),
                cuda::block_dims<256>()
            ),
            tc_det::column_max_exponent_kernel,
            d_a.data(),
            n,
            n,
            tc_ws.col_max_exp_a.data()
        );
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims(n), cuda::block_dims<256>()),
            tc_det::column_scales_from_b_rows_kernel,
            d_b.data(),
            n,
            n,
            tc_ws.col_max_exp_a.data(),
            tc_ws.column_shift.data(),
            tc_ws.balanced_exponent.data()
        );
        cuda::launch(
            stream,
            cuda::distribute<256>(static_cast<int64_t>(elems)),
            apply_column_balance_kernel,
            d_a.data(),
            d_b.data(),
            tc_ws.column_shift.data(),
            d_a_bal.data(),
            d_b_bal.data(),
            n
        );
    };

    auto invoke = [&](cuda::stream_ref stream) {
        if (method == "cuBLAS_Native_FP64") {
            run_cublas_native_fp64(blas.handle, n, n, n, d_a.data(), d_b.data(), d_c.data());
        } else if (method == "cuBLAS_Bal_Native_FP64") {
            balance_ab(stream);
            run_cublas_native_fp64(
                blas.handle, n, n, n, d_a_bal.data(), d_b_bal.data(), d_c.data()
            );
        } else if (is_bal_cublas && is_emu_cublas) {
            balance_ab(stream);
            run_cublas_emu_fp64(blas.handle, n, n, n, d_a_bal.data(), d_b_bal.data(), d_c.data());
        } else if (is_emu_cublas) {
            run_cublas_emu_fp64(blas.handle, n, n, n, d_a.data(), d_b.data(), d_c.data());
        } else if (method == "Native_FP64") {
            run_solo_native(stream, d_c.data());
        } else if (method == "uFP64") {
            gemm_bit_exact(
                dp, stream, d_a.data(), d_b.data(), d_c.data(), n, n, n, mode::ufp64_exact
            );
        } else if (method == "DualPipe_BitExact") {
            gemm_bit_exact(
                dp, stream, d_a.data(), d_b.data(), d_c.data(), n, n, n, mode::dual_pipe
            );
        } else if (method == "GradeA_TC_uFP64") {
            fp64_emu::dgemm_tc::gemm_grade_a<false>(
                blas.handle, tc_ws, stream, d_a.data(), d_b.data(), d_c.data(), n, n, n
            );
        } else if (method == "Exact_TC_uFP64") {
            fp64_emu::dgemm_tc::gemm_exact_tc<false>(
                blas.handle, tc_ws, stream, d_a.data(), d_b.data(), d_c.data(), n, n, n
            );
        }
    };

    // Exact Kulisch reference fl(A * B) + |A|*|B| (cached per N, Dist) AND K-order Native_FP64.
    const ExactRefData& ref_data =
        get_exact_ref(stream, d_a.data(), d_b.data(), d_ref.data(), n, dist_name);
    const std::vector<double>& h_exact = ref_data.exact;
    const std::vector<double>& h_ab_abs = ref_data.ab_abs;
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
    int fallback_cells = 0;
    if (method == "Exact_TC_uFP64") {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{tc_ws.exact_fallback_count.data(), 1u},
            cuda::std::span<int>{&fallback_cells, 1u}
        );
    }
    stream.sync();

    auto& s_fb = state.add_summary("FallbackCells");
    s_fb.set_string("name", "FallbackCells");
    s_fb.set_string("value", method == "Exact_TC_uFP64" ? std::to_string(fallback_cells) : "-");

    std::size_t korder_mismatches = 0;
    std::size_t exact_mismatches = 0;
    uint64_t exact_max_ulp = 0ULL;
    double sq_err = 0.0;
    double sq_ref = 0.0;
    double max_grade_a_ratio = 0.0;
    constexpr double kEps = 2.2204460492503131e-16;
    for (std::size_t i = 0; i < elems; ++i) {
        if (std::bit_cast<uint64_t>(h_c[i]) != std::bit_cast<uint64_t>(h_ref[i])) {
            ++korder_mismatches;
        }
        const auto bc = std::bit_cast<uint64_t>(h_c[i]);
        const auto be = std::bit_cast<uint64_t>(h_exact[i]);
        if (bc != be) {
            ++exact_mismatches;
            exact_max_ulp = std::max(exact_max_ulp, double_ulp_diff(h_c[i], h_exact[i]));
        }
        const double diff = h_c[i] - h_exact[i];
        sq_err += diff * diff;
        sq_ref += h_exact[i] * h_exact[i];
        const double denom_a = kEps * std::max(h_ab_abs[i], std::fabs(h_exact[i]));
        if (denom_a > 0.0) {
            max_grade_a_ratio = std::max(max_grade_a_ratio, std::fabs(diff) / denom_a);
        }
    }
    const double exact_frob_rel = std::sqrt(sq_err) / std::max(std::sqrt(sq_ref), 1e-300);

    auto& s_korder = state.add_summary("KOrderExact");
    s_korder.set_string("name", "KOrderExact");
    s_korder.set_string("value", korder_mismatches == 0 ? "yes" : "no");
    auto& s_exact = state.add_summary("ExactMatch");
    s_exact.set_string("name", "ExactMatch");
    s_exact.set_string("value", exact_mismatches == 0 ? "yes" : "no");
    char ulp_buf[32];
    char frob_buf[32];
    char ga_buf[32];
    std::snprintf(ulp_buf, sizeof(ulp_buf), "%llu", static_cast<unsigned long long>(exact_max_ulp));
    std::snprintf(frob_buf, sizeof(frob_buf), "%.2e", exact_frob_rel);
    std::snprintf(ga_buf, sizeof(ga_buf), "%.2e", max_grade_a_ratio);
    auto& s_ulp = state.add_summary("ExactULP");
    s_ulp.set_string("name", "ExactULP");
    s_ulp.set_string("value", ulp_buf);
    auto& s_frob = state.add_summary("ExactFrobErr");
    s_frob.set_string("name", "ExactFrobErr");
    s_frob.set_string("value", frob_buf);
    auto& s_ga = state.add_summary("GradeARatio");
    s_ga.set_string("name", "GradeARatio");
    s_ga.set_string("value", ga_buf);

    if ((method == "uFP64" || method == "uFP64_Pure" || method == "DualPipe_BitExact") &&
        korder_mismatches > 0) {
        throw std::runtime_error(
            method + " N=" + std::to_string(n) + " Dist=" + dist_name + " had " +
            std::to_string(korder_mismatches) + " bit mismatches vs K-order Native_FP64"
        );
    }
    if (method == "Exact_TC_uFP64" && exact_max_ulp > 0ULL) {
        throw std::runtime_error(
            "Exact_TC_uFP64 N=" + std::to_string(n) + " Dist=" + dist_name +
            " exceeded exact 0-ULP fl(A*B) requirement: ExactULP=" + std::to_string(exact_max_ulp)
        );
    }
    if (method == "GradeA_TC_uFP64" && max_grade_a_ratio > 8.0) {
        throw std::runtime_error(
            "GradeA_TC_uFP64 N=" + std::to_string(n) + " Dist=" + dist_name +
            " exceeded Demmel Grade-A componentwise bound: GradeARatio=" +
            std::to_string(max_grade_a_ratio)
        );
    }

    const std::size_t flops = 2ULL * static_cast<std::size_t>(n) * static_cast<std::size_t>(n) *
                              static_cast<std::size_t>(n);
    state.add_element_count(flops, "FLOPs");

    cudaStream_t cur_stream = stream.get();
    auto exec_body = [&](nvbench::launch& launch) {
        cuda::stream_ref stream{launch.get_stream()};
        if (uses_cublas && stream.get() != cur_stream) {
            cur_stream = stream.get();
            check_cublas(cublasSetStream(blas.handle, cur_stream), "cublasSetStream(exec)");
            if (d_blas_ws.size() > 0u) {
                check_cublas(
                    cublasSetWorkspace(blas.handle, d_blas_ws.data(), d_blas_ws.size()),
                    "cublasSetWorkspace(exec)"
                );
            }
        }
        invoke(stream);
    };
    if (method == "GradeA_TC_uFP64" || method == "Exact_TC_uFP64") {
        state.exec(nvbench::exec_tag::sync, exec_body);
    } else {
        state.exec(exec_body);
    }
}

}  // namespace

NVBENCH_BENCH(bench_dgemm)
    .add_int64_axis("N", {1024, 2048, 4096})
    .add_string_axis("Dist", {"Uniform", "WideRange", "DiagScale", "Demmel_2b", "Demmel_2c"})
    .add_string_axis(
        "Method",
        {
            "cuBLAS_Native_FP64",
            "cuBLAS_Bal_Native_FP64",
            "cuBLAS_FP64_Emu_Dynamic",
            "cuBLAS_Bal_Emu_Dynamic",
            "cuBLAS_FP64_Emu_Fixed55",
            "cuBLAS_FP64_Emu_Fixed64",
            "cuBLAS_FP64_Emu_Fixed72",
            "cuBLAS_Bal_Emu_Fixed55",
            "cuBLAS_Bal_Emu_Fixed64",
            "cuBLAS_Bal_Emu_Fixed72",
            "Native_FP64",
            "uFP64",
            "DualPipe_BitExact",
            "GradeA_TC_uFP64",
            "Exact_TC_uFP64",
        }
    );

// B3 sweep: cost vs random outlier rate, number of exponent bands, and K > 4096 (K = 8192).
void bench_dgemm_sweep(nvbench::state& state) {
    using namespace fp64_emu::dgemm;

    const std::string case_name = state.get_string("Case");
    const std::string method = state.get_string("Method");

    const int m = 2048;
    const int n = 2048;
    const int k = (case_name == "K8192_Uniform") ? 8192 : 2048;
    const std::size_t elems_a = static_cast<std::size_t>(m) * static_cast<std::size_t>(k);
    const std::size_t elems_b = static_cast<std::size_t>(k) * static_cast<std::size_t>(n);
    const std::size_t elems_c = static_cast<std::size_t>(m) * static_cast<std::size_t>(n);

    cuda::device_ref dev = cuda::devices[state.get_device().value().get_id()];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    std::vector<double> h_a(elems_a);
    std::vector<double> h_b(elems_b);
    std::mt19937_64 rng(0x20261227ULL ^ static_cast<uint64_t>(k));  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);
    std::uniform_real_distribution<double> u01(0.0, 1.0);
    for (std::size_t i = 0; i < elems_a; ++i) h_a[i] = u(rng);
    for (std::size_t i = 0; i < elems_b; ++i) h_b[i] = u(rng);

    if (case_name == "Outlier_0.1%" || case_name == "Outlier_1%" || case_name == "Outlier_5%") {
        const double rate = (case_name == "Outlier_0.1%") ? 0.001
                            : (case_name == "Outlier_1%") ? 0.01
                                                          : 0.05;
        // Random entries 20 bits below row max exit the 14-bit TC window into the outlier path.
        for (std::size_t i = 0; i < elems_a; ++i) {
            if (u01(rng) < rate) h_a[i] *= std::ldexp(1.0, -20);
        }
    } else if (case_name == "Bands_2" || case_name == "Bands_4" || case_name == "Bands_8") {
        const int nb = (case_name == "Bands_2") ? 2 : (case_name == "Bands_4") ? 4 : 8;
        // Scale column k of A and row k of B identically so balanced_exponent[k] splits into nb
        // distinct bands spaced by 12 bits (> kBandWidth = 6).
        for (int col = 0; col < k; ++col) {
            const double s = std::ldexp(1.0, 12 * (col % nb));
            for (int row = 0; row < m; ++row) {
                h_a[static_cast<std::size_t>(row) * static_cast<std::size_t>(k) + col] *= s;
            }
            for (int j = 0; j < n; ++j) {
                h_b[static_cast<std::size_t>(col) * static_cast<std::size_t>(n) + j] *= s;
            }
        }
    }

    auto d_a = cuda::make_buffer<double>(stream, pool, elems_a, cuda::no_init);
    auto d_b = cuda::make_buffer<double>(stream, pool, elems_b, cuda::no_init);
    auto d_c = cuda::make_buffer<double>(stream, pool, elems_c, cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, elems_c, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_a}, cuda::std::span<double>{d_a.data(), elems_a}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{h_b}, cuda::std::span<double>{d_b.data(), elems_b}
    );

    fp64_emu::dual_pipe::runner dp(dev, 1);
    fp64_emu::dgemm_tc::workspace tc_ws(dev, stream);
    const bool is_emu_cublas =
        (method == "cuBLAS_FP64_Emu_Dynamic" || method == "cuBLAS_FP64_Emu_Fixed55" ||
         method == "cuBLAS_FP64_Emu_Fixed64");
    const bool uses_cublas =
        (method == "cuBLAS_Native_FP64" || is_emu_cublas || method == "Exact_TC_uFP64");

    cublas_guard blas;
    check_cublas(cublasSetStream(blas.handle, stream.get()), "cublasSetStream");
    const std::size_t emu_ws_bytes = is_emu_cublas ? choose_cublas_emu_workspace_bytes() : 0u;
    auto d_blas_ws = cuda::make_buffer<std::byte>(stream, pool, emu_ws_bytes, cuda::no_init);
    if (d_blas_ws.size() > 0u) {
        check_cublas(
            cublasSetWorkspace(blas.handle, d_blas_ws.data(), d_blas_ws.size()),
            "cublasSetWorkspace"
        );
    }
    if (is_emu_cublas) {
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
            const int mant_bits = (method == "cuBLAS_FP64_Emu_Fixed64") ? 64 : 55;
            check_cublas(
                cublasSetFixedPointEmulationMantissaControl(
                    blas.handle, CUDA_EMULATION_MANTISSA_CONTROL_FIXED
                ),
                "cublasSetFixedPointEmulationMantissaControl(fixed)"
            );
            check_cublas(
                cublasSetFixedPointEmulationMaxMantissaBitCount(blas.handle, mant_bits),
                "cublasSetFixedPointEmulationMaxMantissaBitCount"
            );
        }
    }

    auto invoke = [&](cuda::stream_ref s) {
        if (method == "cuBLAS_Native_FP64") {
            run_cublas_native_fp64(blas.handle, m, n, k, d_a.data(), d_b.data(), d_c.data());
        } else if (is_emu_cublas) {
            run_cublas_emu_fp64(blas.handle, m, n, k, d_a.data(), d_b.data(), d_c.data());
        } else if (method == "uFP64") {
            gemm_bit_exact(dp, s, d_a.data(), d_b.data(), d_c.data(), m, n, k, mode::ufp64_exact);
        } else if (method == "DualPipe_BitExact") {
            gemm_bit_exact(dp, s, d_a.data(), d_b.data(), d_c.data(), m, n, k, mode::dual_pipe);
        } else if (method == "Exact_TC_uFP64") {
            fp64_emu::dgemm_tc::gemm_exact_tc<false>(
                blas.handle, tc_ws, s, d_a.data(), d_b.data(), d_c.data(), m, n, k
            );
        }
    };

    // Verify Exact_TC_uFP64 against exact Kulisch reference.
    if (method == "Exact_TC_uFP64") {
        fp64_emu::dgemm_tc::gemm_exact_kulisch_ref<false>(
            stream, d_a.data(), d_b.data(), d_ref.data(), m, n, k
        );
        invoke(stream);
        std::vector<double> h_c(elems_c), h_exact(elems_c);
        int fb_cells = 0;
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{d_c.data(), elems_c}, cuda::std::span<double>{h_c}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_ref.data(), elems_c},
            cuda::std::span<double>{h_exact}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{tc_ws.exact_fallback_count.data(), 1u},
            cuda::std::span<int>{&fb_cells, 1u}
        );
        stream.sync();
        for (std::size_t i = 0; i < elems_c; ++i) {
            if (std::bit_cast<uint64_t>(h_c[i]) != std::bit_cast<uint64_t>(h_exact[i])) {
                throw std::runtime_error("Exact_TC_uFP64 sweep mismatch on " + case_name);
            }
        }
        auto& s_fb = state.add_summary("FallbackCells");
        s_fb.set_string("name", "FallbackCells");
        s_fb.set_string("value", std::to_string(fb_cells));
    } else {
        invoke(stream);
        stream.sync();
        auto& s_fb = state.add_summary("FallbackCells");
        s_fb.set_string("name", "FallbackCells");
        s_fb.set_string("value", "-");
    }

    state.add_element_count(
        2ULL * static_cast<std::size_t>(m) * static_cast<std::size_t>(n) *
            static_cast<std::size_t>(k),
        "FLOPs"
    );
    cudaStream_t cur_stream = stream.get();
    auto exec_body = [&](nvbench::launch& launch) {
        cuda::stream_ref s{launch.get_stream()};
        if (uses_cublas && s.get() != cur_stream) {
            cur_stream = s.get();
            check_cublas(cublasSetStream(blas.handle, cur_stream), "cublasSetStream(sweep)");
            if (d_blas_ws.size() > 0u) {
                check_cublas(
                    cublasSetWorkspace(blas.handle, d_blas_ws.data(), d_blas_ws.size()),
                    "cublasSetWorkspace(sweep)"
                );
            }
        }
        invoke(s);
    };
    if (method == "Exact_TC_uFP64") {
        state.exec(nvbench::exec_tag::sync, exec_body);
    } else {
        state.exec(exec_body);
    }
}

NVBENCH_BENCH(bench_dgemm_sweep)
    .add_string_axis(
        "Case",
        {"Outlier_0.1%",
         "Outlier_1%",
         "Outlier_5%",
         "Bands_2",
         "Bands_4",
         "Bands_8",
         "K8192_Uniform"}
    )
    .add_string_axis(
        "Method",
        {
            "cuBLAS_Native_FP64",
            "cuBLAS_FP64_Emu_Dynamic",
            "cuBLAS_FP64_Emu_Fixed55",
            "cuBLAS_FP64_Emu_Fixed64",
            "uFP64",
            "DualPipe_BitExact",
            "Exact_TC_uFP64",
        }
    );
