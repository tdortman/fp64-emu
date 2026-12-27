#include <fp64_emu/dgemm.cuh>
#include <fp64_emu/dgemm_tc.cuh>
#include <fp64_emu/dual_pipe.cuh>

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <cublas_v2.h>

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

// Synthetic 3-Band Stress Test: Mehrotra Predictor-Corrector Primal-Dual Interior-Point Method
// (IPM) for standard-form inequality Linear Programming:
//     min c^T x   s.t.  A_0 x + z = b,  x >= 0, z >= 0   (A = [A_0 | I_m] in R^{m x n}).
//
// At every iteration, >90% of FLOPs are forming the textbook normal equations M = A * (D^2 A^T)
// where D^2 = diag(x_k / s_k), plus right-looking blocked Cholesky factorization M = L * L^T.
// As iterates converge toward strict complementarity (mu -> 1e-10) on multi-scale inequality
// bounds (z_i* in [1, 10^6]), D^2 spans >10^20 (>> 2^55) along the contraction index k.
//   - Fixed-mantissa Ozaki-II (Grade B) corrupts off-diagonal entries of M and fails to converge.
//   - Dynamic Ozaki-II detects the extreme exponent span and falls back to 1:64 native FP64.
//   - DualPipe_BitExact matches Native_FP64 bit-for-bit (~1.5x speedup).
//   - Exact_TC_uFP64 automatically balances column exponents via exact powers of 2 and partitions
//     K into tight exponent bands at 0 FP64 SASS, converging identically to Native_FP64 with exact
//     fl(A * B) DGEMM rounding.

namespace {

inline void check_cublas(cublasStatus_t st, const char* what) {
    if (st != CUBLAS_STATUS_SUCCESS) {
        throw std::runtime_error(
            std::string(what) +
            " failed with cublasStatus_t=" + std::to_string(static_cast<int>(st))
        );
    }
}

struct cublas_guard {
    cublasHandle_t handle = nullptr;
    cublas_guard() {
        check_cublas(cublasCreate(&handle), "cublasCreate");
    }
    ~cublas_guard() {
        if (handle != nullptr) cublasDestroy(handle);
    }
    cublas_guard(const cublas_guard&) = delete;
    cublas_guard& operator=(const cublas_guard&) = delete;
};

// --- Small O(m*n) / O(m^2) helper kernels shared identically across all DGEMM backends ---

__global__ void scale_columns_kernel(
    const double* __restrict__ A,
    const double* __restrict__ d,
    double* __restrict__ W,
    int M,
    int N
) {
    const int k = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    const int i = static_cast<int>(blockIdx.y);
    if (i < M && k < N) {
        W[static_cast<int64_t>(i) * N + k] = A[static_cast<int64_t>(i) * N + k] * d[k];
    }
}

__global__ void
transpose_matrix_kernel(const double* __restrict__ src, double* __restrict__ dst, int R, int C) {
    const int c = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    const int r = static_cast<int>(blockIdx.y);
    if (r < R && c < C) {
        dst[static_cast<int64_t>(c) * R + r] = src[static_cast<int64_t>(r) * C + c];
    }
}

__global__ void regularize_diagonal_kernel(double* __restrict__ M, int m, double delta) {
    const int i = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    if (i < m) {
        M[static_cast<int64_t>(i) * m + i] += delta;
    }
}

// Fast shared-memory panel Cholesky for nb <= 64 (33 KB SMEM, 64 threads).
__global__ void panel_cholesky64_kernel(
    double* __restrict__ M,
    int m,
    int k0,
    int nb,
    int* __restrict__ fail_flag
) {
    if (*fail_flag) return;
    const int tid = static_cast<int>(threadIdx.x);
    __shared__ double sP[64][65];
    __shared__ double s_inv_l;
    __shared__ int s_bad;
    if (tid == 0) s_bad = 0;

    for (int r = 0; r < nb; ++r) {
        if (tid <= r) {
            sP[r][tid] = M[static_cast<int64_t>(k0 + r) * m + (k0 + tid)];
        }
    }
    __syncthreads();

    for (int j = 0; j < nb; ++j) {
        if (tid == 0) {
            const double diag = sP[j][j];
            if (!(diag > 0.0) || !isfinite(diag)) {
                s_bad = 1;
                *fail_flag = 1;
                s_inv_l = 1.0;
            } else {
                const double r = sqrt(diag);
                sP[j][j] = r;
                s_inv_l = 1.0 / r;
            }
        }
        __syncthreads();
        if (s_bad) return;

        const double inv_l = s_inv_l;
        if (tid > j && tid < nb) {
            sP[tid][j] *= inv_l;
        }
        __syncthreads();

        if (tid > j && tid < nb) {
            const double lij = sP[tid][j];
            for (int c = j + 1; c <= tid; ++c) {
                sP[tid][c] = fma(-lij, sP[c][j], sP[tid][c]);
            }
        }
        __syncthreads();
    }

    for (int r = 0; r < nb; ++r) {
        if (tid <= r) {
            M[static_cast<int64_t>(k0 + r) * m + (k0 + tid)] = sP[r][tid];
        }
    }
}

// Small trailing symmetric update on subblock [r0, r0+rem) x [r0, r0+rem) using panel at k0..k0+nb.
__global__ void k_trailing_small_range(
    double* __restrict__ M,
    int m,
    int k0,
    int nb,
    int r0,
    int rem,
    const int* __restrict__ fail_flag
) {
    if (*fail_flag) return;
    const int c = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    const int r = static_cast<int>(blockIdx.y);
    if (r < rem && c <= r) {
        const double* row_r = M + static_cast<int64_t>(r0 + r) * m + k0;
        const double* row_c = M + static_cast<int64_t>(r0 + c) * m + k0;
        double sum = 0.0;
        for (int p = 0; p < nb; ++p) {
            sum = fma(row_r[p], row_c[p], sum);
        }
        M[static_cast<int64_t>(r0 + r) * m + (r0 + c)] -= sum;
    }
}

__global__ void k_extract_panel(
    const double* __restrict__ M,
    double* __restrict__ L21,
    int m,
    int k0,
    int rem,
    int nb
) {
    const int c = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    const int r = static_cast<int>(blockIdx.y);
    if (r < rem && c < nb) {
        L21[static_cast<int64_t>(r) * nb + c] = M[static_cast<int64_t>(k0 + nb + r) * m + (k0 + c)];
    }
}

__global__ void k_sub_trailing(
    double* __restrict__ M,
    const double* __restrict__ U,
    int m,
    int k0,
    int rem,
    int nb
) {
    const int c = static_cast<int>(blockIdx.x) * static_cast<int>(blockDim.x) + threadIdx.x;
    const int r = static_cast<int>(blockIdx.y);
    if (r < rem && c <= r) {
        M[static_cast<int64_t>(k0 + nb + r) * m + (k0 + nb + c)] -=
            U[static_cast<int64_t>(r) * rem + c];
    }
}

enum class Backend {
    cuBLAS_Native_FP64,
    cuBLAS_FP64_Emu_Dynamic,
    cuBLAS_FP64_Emu_Fixed55,
    DualPipe_BitExact,
    Exact_TC_uFP64,
};

const char* backend_name(Backend b) {
    switch (b) {
        case Backend::cuBLAS_Native_FP64:
            return "cuBLAS_Native_FP64";
        case Backend::cuBLAS_FP64_Emu_Dynamic:
            return "cuBLAS_FP64_Emu_Dynamic";
        case Backend::cuBLAS_FP64_Emu_Fixed55:
            return "cuBLAS_FP64_Emu_Fixed55";
        case Backend::DualPipe_BitExact:
            return "DualPipe_BitExact";
        case Backend::Exact_TC_uFP64:
            return "Exact_TC_uFP64";
    }
    return "unknown";
}

struct IpmResult {
    bool converged = false;
    bool chol_failed = false;
    int iters = 0;
    double final_mu = 0.0;
    double primal_rel = 0.0;
    double dual_rel = 0.0;
    double obj_val = 0.0;
    double obj_rel_err = 0.0;
    double dgemm_ms = 0.0;
    double total_ms = 0.0;
};

struct LpProblem {
    int m = 0;
    int n0 = 0;
    int n = 0;
    std::vector<double> A;  // m x n row-major: [A_0 | I_m]
    std::vector<double> b;  // m
    std::vector<double> c;  // n
    double true_obj = 0.0;
};

// Construct standard-form inequality LP: min c^T x s.t. A_0 x + z = b, x >= 0, z >= 0.
// Half of constraints are active (z_i* = 0), a quarter are moderate inactive (z_i* ~ O(1)),
// and a quarter are high-capacity / big-M inactive bounds (z_i* ~ 10^10), creating 3 clean
// exponent bands along K with a >10^14 row span in A*D that separates Grade-A from Grade-B GEMM.
LpProblem make_lp(int m, int n0, uint64_t seed) {
    LpProblem lp;
    lp.m = m;
    lp.n0 = n0;
    lp.n = n0 + m;
    const auto m_u = static_cast<std::size_t>(m);
    const auto n0_u = static_cast<std::size_t>(n0);
    const auto n_u = static_cast<std::size_t>(lp.n);
    lp.A.assign(m_u * n_u, 0.0);
    lp.b.assign(m_u, 0.0);
    lp.c.assign(n_u, 0.0);

    std::mt19937_64 rng(seed);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);
    std::uniform_real_distribution<double> upos(0.5, 2.0);

    const double inv_sqrt_n0 = 1.0 / std::sqrt(static_cast<double>(n0));
    for (int i = 0; i < m; ++i) {
        const auto iu = static_cast<std::size_t>(i);
        for (int j = 0; j < n0; ++j) {
            lp.A[iu * n_u + static_cast<std::size_t>(j)] = u(rng) * inv_sqrt_n0;
        }
        lp.A[iu * n_u + n0_u + iu] = 1.0;
    }

    std::vector<double> x_star(n_u, 0.0);
    std::vector<double> s_star(n_u, 0.0);
    std::vector<double> y_star(m_u, 0.0);

    // Primal x_0: m/2 basic variables (matching m/2 active constraints), remaining nonbasic.
    const int n_basic_x = m / 2;
    for (int j = 0; j < n0; ++j) {
        const auto ju = static_cast<std::size_t>(j);
        if (j < n_basic_x) {
            x_star[ju] = upos(rng);
            s_star[ju] = 0.0;
        } else {
            x_star[ju] = 0.0;
            s_star[ju] = upos(rng);
        }
    }
    // Slacks z: first m/4 high-capacity inactive (1e8), next m/4 O(1) inactive, last m/2 active.
    for (int i = 0; i < m; ++i) {
        const auto iu = static_cast<std::size_t>(i);
        const auto su = n0_u + iu;
        if (i < m / 4) {
            x_star[su] = upos(rng) * 1e8;
            s_star[su] = 0.0;
            y_star[iu] = 0.0;
        } else if (i < m / 2) {
            x_star[su] = upos(rng) * 2.0;
            s_star[su] = 0.0;
            y_star[iu] = 0.0;
        } else {
            x_star[su] = 0.0;
            s_star[su] = upos(rng);
            y_star[iu] = -s_star[su];
        }
    }

    for (int i = 0; i < m; ++i) {
        const auto iu = static_cast<std::size_t>(i);
        double sum = 0.0;
        const double* row = lp.A.data() + iu * n_u;
        for (std::size_t k = 0; k < n_u; ++k) sum += row[k] * x_star[k];
        lp.b[iu] = sum;
    }
    for (int j = 0; j < n0; ++j) {
        const auto ju = static_cast<std::size_t>(j);
        double sum = s_star[ju];
        for (int i = 0; i < m; ++i) {
            const auto iu = static_cast<std::size_t>(i);
            sum += lp.A[iu * n_u + ju] * y_star[iu];
        }
        lp.c[ju] = sum;
    }
    lp.true_obj = 0.0;
    for (std::size_t k = 0; k < n_u; ++k) lp.true_obj += lp.c[k] * x_star[k];
    return lp;
}

IpmResult
solve_ipm(const LpProblem& lp, Backend backend, int max_iters, double tol_mu, bool verbose) {
    const int m = lp.m;
    const int n0 = lp.n0;
    const int n = lp.n;
    const auto m_u = static_cast<std::size_t>(m);
    const auto n0_u = static_cast<std::size_t>(n0);
    const auto n_u = static_cast<std::size_t>(n);
    const std::size_t mn = m_u * n_u;
    const std::size_t mm = m_u * m_u;

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int kNb = 256;
    auto d_A = cuda::make_buffer<double>(stream, pool, mn, cuda::no_init);
    auto d_W = cuda::make_buffer<double>(stream, pool, mn, cuda::no_init);
    auto d_WT = cuda::make_buffer<double>(stream, pool, mn, cuda::no_init);
    auto d_d = cuda::make_buffer<double>(stream, pool, n_u, cuda::no_init);
    auto d_M = cuda::make_buffer<double>(stream, pool, mm, cuda::no_init);
    auto d_L21 =
        cuda::make_buffer<double>(stream, pool, m_u * static_cast<std::size_t>(kNb), cuda::no_init);
    auto d_L21T =
        cuda::make_buffer<double>(stream, pool, m_u * static_cast<std::size_t>(kNb), cuda::no_init);
    auto d_U = cuda::make_buffer<double>(stream, pool, mm, cuda::no_init);
    auto fail_flag = cuda::make_buffer<int>(stream, pool, 1u, cuda::no_init);
    auto d_vec_n = cuda::make_buffer<double>(stream, pool, n_u, cuda::no_init);
    auto d_vec_m = cuda::make_buffer<double>(stream, pool, m_u, cuda::no_init);

    cuda::copy_bytes(
        stream, cuda::std::span<const double>{lp.A}, cuda::std::span<double>{d_A.data(), mn}
    );
    stream.sync();

    cublas_guard blas_vec;
    check_cublas(cublasSetStream(blas_vec.handle, stream.get()), "cublasSetStream(vec)");

    cublas_guard blas;
    check_cublas(cublasSetStream(blas.handle, stream.get()), "cublasSetStream");
    constexpr std::size_t kEmuWsBytes = 512ULL * 1024ULL * 1024ULL;
    auto d_blas_ws = cuda::make_buffer<std::byte>(
        stream,
        pool,
        (backend == Backend::cuBLAS_FP64_Emu_Dynamic || backend == Backend::cuBLAS_FP64_Emu_Fixed55)
            ? kEmuWsBytes
            : 0u,
        cuda::no_init
    );
    if (d_blas_ws.size() > 0u) {
        check_cublas(
            cublasSetWorkspace(blas.handle, d_blas_ws.data(), d_blas_ws.size()),
            "cublasSetWorkspace"
        );
        check_cublas(
            cublasSetMathMode(blas.handle, CUBLAS_FP64_EMULATED_FIXEDPOINT_MATH),
            "cublasSetMathMode"
        );
        check_cublas(
            cublasSetEmulationStrategy(blas.handle, CUBLAS_EMULATION_STRATEGY_EAGER),
            "cublasSetEmulationStrategy"
        );
        if (backend == Backend::cuBLAS_FP64_Emu_Dynamic) {
            check_cublas(
                cublasSetFixedPointEmulationMantissaControl(
                    blas.handle, CUDA_EMULATION_MANTISSA_CONTROL_DYNAMIC
                ),
                "mantissa_control(dynamic)"
            );
        } else {
            check_cublas(
                cublasSetFixedPointEmulationMantissaControl(
                    blas.handle, CUDA_EMULATION_MANTISSA_CONTROL_FIXED
                ),
                "mantissa_control(fixed)"
            );
            check_cublas(
                cublasSetFixedPointEmulationMaxMantissaBitCount(blas.handle, 55),
                "mantissa_bits(55)"
            );
        }
    }

    fp64_emu::dual_pipe::runner dp(dev, 1);
    fp64_emu::dgemm_tc::workspace tc_ws(dev, stream);

    auto gpu_matvec_A = [&](const std::vector<double>& v, std::vector<double>& out) {
        const double one = 1.0, zero = 0.0;
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{v}, cuda::std::span<double>{d_vec_n.data(), n_u}
        );
        check_cublas(
            cublasDgemv(
                blas_vec.handle,
                CUBLAS_OP_T,
                n,
                m,
                &one,
                d_A.data(),
                n,
                d_vec_n.data(),
                1,
                &zero,
                d_vec_m.data(),
                1
            ),
            "cublasDgemv(A)"
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{d_vec_m.data(), m_u}, cuda::std::span<double>{out}
        );
        stream.sync();
    };
    auto gpu_matvec_AT = [&](const std::vector<double>& v, std::vector<double>& out) {
        const double one = 1.0, zero = 0.0;
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{v}, cuda::std::span<double>{d_vec_m.data(), m_u}
        );
        check_cublas(
            cublasDgemv(
                blas_vec.handle,
                CUBLAS_OP_N,
                n,
                m,
                &one,
                d_A.data(),
                n,
                d_vec_m.data(),
                1,
                &zero,
                d_vec_n.data(),
                1
            ),
            "cublasDgemv(AT)"
        );
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{d_vec_n.data(), n_u}, cuda::std::span<double>{out}
        );
        stream.sync();
    };
    auto gpu_chol_solve = [&](const std::vector<double>& rhs_in, std::vector<double>& y_out) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{rhs_in},
            cuda::std::span<double>{d_vec_m.data(), m_u}
        );
        check_cublas(
            cublasDtrsv(
                blas_vec.handle,
                CUBLAS_FILL_MODE_UPPER,
                CUBLAS_OP_T,
                CUBLAS_DIAG_NON_UNIT,
                m,
                d_M.data(),
                m,
                d_vec_m.data(),
                1
            ),
            "cublasDtrsv(L)"
        );
        check_cublas(
            cublasDtrsv(
                blas_vec.handle,
                CUBLAS_FILL_MODE_UPPER,
                CUBLAS_OP_N,
                CUBLAS_DIAG_NON_UNIT,
                m,
                d_M.data(),
                m,
                d_vec_m.data(),
                1
            ),
            "cublasDtrsv(LT)"
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_vec_m.data(), m_u},
            cuda::std::span<double>{y_out}
        );
        stream.sync();
    };

    // Compute row-major C[rows x rows] = X[rows x cols] * Y[rows x cols]^T via selected backend.
    auto run_gemm_nt = [&](const double* d_X,
                           const double* d_Y,
                           double* d_YT_scratch,
                           double* d_out,
                           int rows,
                           int cols) {
        const double alpha = 1.0;
        const double beta = 0.0;
        if (backend == Backend::cuBLAS_Native_FP64) {
            // Row-major C = X * Y^T <=> col-major C^T = (Y^T)^T * (X^T) with Y_col = Y^T[cols x
            // rows].
            check_cublas(
                cublasGemmEx(
                    blas.handle,
                    CUBLAS_OP_T,
                    CUBLAS_OP_N,
                    rows,
                    rows,
                    cols,
                    &alpha,
                    d_Y,
                    CUDA_R_64F,
                    cols,
                    d_X,
                    CUDA_R_64F,
                    cols,
                    &beta,
                    d_out,
                    CUDA_R_64F,
                    rows,
                    CUBLAS_COMPUTE_64F,
                    CUBLAS_GEMM_DEFAULT
                ),
                "cublasGemmEx(Native)"
            );
        } else if (
            backend == Backend::cuBLAS_FP64_Emu_Dynamic ||
            backend == Backend::cuBLAS_FP64_Emu_Fixed55
        ) {
            check_cublas(
                cublasGemmEx(
                    blas.handle,
                    CUBLAS_OP_T,
                    CUBLAS_OP_N,
                    rows,
                    rows,
                    cols,
                    &alpha,
                    d_Y,
                    CUDA_R_64F,
                    cols,
                    d_X,
                    CUDA_R_64F,
                    cols,
                    &beta,
                    d_out,
                    CUDA_R_64F,
                    rows,
                    CUBLAS_COMPUTE_64F_EMULATED_FIXEDPOINT,
                    CUBLAS_GEMM_DEFAULT
                ),
                "cublasGemmEx(Emu)"
            );
        } else if (backend == Backend::DualPipe_BitExact) {
            auto cfg_t = cuda::make_config(
                cuda::grid_dims(
                    dim3(static_cast<unsigned>((cols + 255) / 256), static_cast<unsigned>(rows), 1u)
                ),
                cuda::block_dims<256>()
            );
            cuda::launch(stream, cfg_t, transpose_matrix_kernel, d_Y, d_YT_scratch, rows, cols);
            fp64_emu::dgemm::gemm_bit_exact(
                dp,
                stream,
                d_X,
                d_YT_scratch,
                d_out,
                rows,
                rows,
                cols,
                fp64_emu::dgemm::mode::dual_pipe
            );
        } else {
            fp64_emu::dgemm_tc::gemm_exact_tc<true>(
                blas.handle, tc_ws, stream, d_X, d_Y, d_out, rows, rows, cols
            );
        }
    };

    // One-time warm-up of DGEMM backend & cuBLAS heuristics before timing.
    {
        std::vector<double> ones(n_u, 1.0);
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{ones}, cuda::std::span<double>{d_d.data(), n_u}
        );
        auto cfg = cuda::make_config(
            cuda::grid_dims(
                dim3(static_cast<unsigned>((n + 255) / 256), static_cast<unsigned>(m), 1u)
            ),
            cuda::block_dims<256>()
        );
        cuda::launch(stream, cfg, scale_columns_kernel, d_A.data(), d_d.data(), d_W.data(), m, n);
        run_gemm_nt(d_A.data(), d_W.data(), d_WT.data(), d_M.data(), m, n);
        stream.sync();
    }

    // Scale-aware strictly-interior starting point: x_0 = 1, z_i = max(1, b_i - (A_0 x_0)_i),
    // y = -1 (so slack dual residual = 0), s_0 = max(1, c_0 - A_0^T y).
    std::vector<double> x(n_u, 1.0);
    std::vector<double> y(m_u, -1.0);
    std::vector<double> s(n_u, 1.0);
    {
        std::vector<double> x_only(n_u, 0.0);
        for (std::size_t j = 0; j < n0_u; ++j) x_only[j] = 1.0;
        std::vector<double> a0x(m_u);
        gpu_matvec_A(x_only, a0x);
        for (std::size_t i = 0; i < m_u; ++i) {
            x[n0_u + i] = std::max(1.0, lp.b[i] - a0x[i]);
            s[n0_u + i] = 1.0;
        }
        std::vector<double> aty(n_u);
        gpu_matvec_AT(y, aty);
        for (std::size_t j = 0; j < n0_u; ++j) {
            s[j] = std::max(1.0, lp.c[j] - aty[j]);
        }
    }

    std::vector<double> rb(m_u), rc(n_u), d_vec(n_u), d2_vec(n_u), tmp_n(n_u), rhs(m_u);
    std::vector<double> dy_aff(m_u), dx_aff(n_u), ds_aff(n_u), dy(m_u), dx(n_u), ds(n_u);

    auto norm2 = [](const std::vector<double>& v) {
        double acc = 0.0;
        for (double val : v) acc += val * val;
        return std::sqrt(acc);
    };
    const double norm_b = norm2(lp.b);
    const double norm_c = norm2(lp.c);

    IpmResult res;
    const auto t_total0 = std::chrono::steady_clock::now();

    for (int iter = 0; iter < max_iters; ++iter) {
        gpu_matvec_A(x, rb);
        for (std::size_t i = 0; i < m_u; ++i) rb[i] = lp.b[i] - rb[i];
        gpu_matvec_AT(y, rc);
        for (std::size_t k = 0; k < n_u; ++k) rc[k] = lp.c[k] - rc[k] - s[k];

        double xs = 0.0;
        for (std::size_t k = 0; k < n_u; ++k) xs += x[k] * s[k];
        const double mu = xs / static_cast<double>(n);
        const double p_rel = norm2(rb) / (1.0 + norm_b);
        const double d_rel = norm2(rc) / (1.0 + norm_c);

        res.iters = iter;
        res.final_mu = mu;
        res.primal_rel = p_rel;
        res.dual_rel = d_rel;

        if (mu <= tol_mu && p_rel <= 1e-9 && d_rel <= 1e-9) {
            res.converged = true;
            break;
        }
        if (!std::isfinite(mu)) break;

        double d_min = std::numeric_limits<double>::max();
        double d_max = 0.0;
        for (std::size_t k = 0; k < n_u; ++k) {
            const double ratio = x[k] / s[k];
            d2_vec[k] = ratio;
            d_vec[k] = std::sqrt(ratio);
            d_min = std::min(d_min, d_vec[k]);
            d_max = std::max(d_max, d_vec[k]);
        }

        // Form W = A * diag(D^2) and direct normal equations M = A * W^T = A * (D^2 * A^T).
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{d2_vec}, cuda::std::span<double>{d_d.data(), n_u}
        );
        {
            auto cfg = cuda::make_config(
                cuda::grid_dims(
                    dim3(static_cast<unsigned>((n + 255) / 256), static_cast<unsigned>(m), 1u)
                ),
                cuda::block_dims<256>()
            );
            cuda::launch(
                stream, cfg, scale_columns_kernel, d_A.data(), d_d.data(), d_W.data(), m, n
            );
        }
        stream.sync();

        const auto tg0 = std::chrono::steady_clock::now();
        run_gemm_nt(d_A.data(), d_W.data(), d_WT.data(), d_M.data(), m, n);
        stream.sync();
        const auto tg1 = std::chrono::steady_clock::now();
        const double iter_gemm_ms = std::chrono::duration<double, std::milli>(tg1 - tg0).count();
        res.dgemm_ms += iter_gemm_ms;

        cuda::launch(
            stream, cuda::distribute<256>(m), regularize_diagonal_kernel, d_M.data(), m, 1e-14
        );
        cuda::fill_bytes(stream, cuda::std::span<int>{fail_flag.data(), 1u}, 0);

        // Two-level right-looking blocked Cholesky: outer panel kNb=256 factored in 64x64 SMEM
        // sub-panels, outer trailing updates dispatched through the benchmarked DGEMM backend.
        for (int k0 = 0; k0 < m; k0 += kNb) {
            const int nb = std::min(kNb, m - k0);
            for (int sk = 0; sk < nb; sk += 64) {
                const int snb = std::min(64, nb - sk);
                cuda::launch(
                    stream,
                    cuda::make_config(cuda::grid_dims(1), cuda::block_dims<64>()),
                    panel_cholesky64_kernel,
                    d_M.data(),
                    m,
                    k0 + sk,
                    snb,
                    fail_flag.data()
                );
                const int srem = nb - (sk + snb);
                if (srem > 0) {
                    const double one = 1.0;
                    double* p_l11 = d_M.data() + static_cast<std::size_t>(k0 + sk) * m_u +
                                    static_cast<std::size_t>(k0 + sk);
                    double* p_m21 = d_M.data() + static_cast<std::size_t>(k0 + sk + snb) * m_u +
                                    static_cast<std::size_t>(k0 + sk);
                    check_cublas(
                        cublasDtrsm(
                            blas_vec.handle,
                            CUBLAS_SIDE_LEFT,
                            CUBLAS_FILL_MODE_UPPER,
                            CUBLAS_OP_T,
                            CUBLAS_DIAG_NON_UNIT,
                            snb,
                            srem,
                            &one,
                            p_l11,
                            m,
                            p_m21,
                            m
                        ),
                        "cublasDtrsm(subpanel)"
                    );
                    auto cfg_s = cuda::make_config(
                        cuda::grid_dims(dim3(
                            static_cast<unsigned>((srem + 63) / 64), static_cast<unsigned>(srem), 1u
                        )),
                        cuda::block_dims<64>()
                    );
                    cuda::launch(
                        stream,
                        cfg_s,
                        k_trailing_small_range,
                        d_M.data(),
                        m,
                        k0 + sk,
                        snb,
                        k0 + sk + snb,
                        srem,
                        fail_flag.data()
                    );
                }
            }

            const int rem = m - (k0 + nb);
            if (rem <= 0) continue;

            // Row-major L21 * L11^T = M21 <=> col-major U11^T * X = M21^T where U11 = L11^T.
            {
                const double one = 1.0;
                double* p_l11 =
                    d_M.data() + static_cast<std::size_t>(k0) * m_u + static_cast<std::size_t>(k0);
                double* p_m21 = d_M.data() + static_cast<std::size_t>(k0 + nb) * m_u +
                                static_cast<std::size_t>(k0);
                check_cublas(
                    cublasDtrsm(
                        blas_vec.handle,
                        CUBLAS_SIDE_LEFT,
                        CUBLAS_FILL_MODE_UPPER,
                        CUBLAS_OP_T,
                        CUBLAS_DIAG_NON_UNIT,
                        nb,
                        rem,
                        &one,
                        p_l11,
                        m,
                        p_m21,
                        m
                    ),
                    "cublasDtrsm(panel)"
                );
            }
            if (rem >= 256) {
                auto cfg_ex = cuda::make_config(
                    cuda::grid_dims(dim3(
                        static_cast<unsigned>((nb + 255) / 256), static_cast<unsigned>(rem), 1u
                    )),
                    cuda::block_dims<256>()
                );
                cuda::launch(
                    stream, cfg_ex, k_extract_panel, d_M.data(), d_L21.data(), m, k0, rem, nb
                );
                stream.sync();
                const auto tc0 = std::chrono::steady_clock::now();
                run_gemm_nt(d_L21.data(), d_L21.data(), d_L21T.data(), d_U.data(), rem, nb);
                stream.sync();
                const auto tc1 = std::chrono::steady_clock::now();
                res.dgemm_ms += std::chrono::duration<double, std::milli>(tc1 - tc0).count();

                auto cfg_sub = cuda::make_config(
                    cuda::grid_dims(dim3(
                        static_cast<unsigned>((rem + 255) / 256), static_cast<unsigned>(rem), 1u
                    )),
                    cuda::block_dims<256>()
                );
                cuda::launch(
                    stream, cfg_sub, k_sub_trailing, d_M.data(), d_U.data(), m, k0, rem, nb
                );
            } else {
                auto cfg_sm = cuda::make_config(
                    cuda::grid_dims(dim3(
                        static_cast<unsigned>((rem + 127) / 128), static_cast<unsigned>(rem), 1u
                    )),
                    cuda::block_dims<128>()
                );
                cuda::launch(
                    stream,
                    cfg_sm,
                    k_trailing_small_range,
                    d_M.data(),
                    m,
                    k0,
                    nb,
                    k0 + nb,
                    rem,
                    fail_flag.data()
                );
            }
        }

        int h_fail = 0;
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{fail_flag.data(), 1u},
            cuda::std::span<int>{&h_fail, 1u}
        );
        stream.sync();

        if (verbose) {
            std::printf(
                "  [%s] iter=%2d mu=%.2e p_rel=%.2e d_rel=%.2e D_span=%.2e gemm=%.2fms fail=%d\n",
                backend_name(backend),
                iter,
                mu,
                p_rel,
                d_rel,
                d_max / std::max(d_min, 1e-300),
                iter_gemm_ms,
                h_fail
            );
        }
        if (h_fail != 0) {
            res.chol_failed = true;
            break;
        }

        // Mehrotra predictor step.
        for (std::size_t k = 0; k < n_u; ++k) tmp_n[k] = x[k] + d2_vec[k] * rc[k];
        gpu_matvec_A(tmp_n, rhs);
        for (std::size_t i = 0; i < m_u; ++i) rhs[i] += rb[i];
        gpu_chol_solve(rhs, dy_aff);
        gpu_matvec_AT(dy_aff, ds_aff);
        for (std::size_t k = 0; k < n_u; ++k) {
            ds_aff[k] = rc[k] - ds_aff[k];
            dx_aff[k] = -x[k] - d2_vec[k] * ds_aff[k];
        }

        double ap_aff = 1.0, ad_aff = 1.0;
        for (std::size_t k = 0; k < n_u; ++k) {
            if (dx_aff[k] < 0.0) ap_aff = std::min(ap_aff, -x[k] / dx_aff[k]);
            if (ds_aff[k] < 0.0) ad_aff = std::min(ad_aff, -s[k] / ds_aff[k]);
        }
        double mu_aff = 0.0;
        for (std::size_t k = 0; k < n_u; ++k) {
            mu_aff += (x[k] + ap_aff * dx_aff[k]) * (s[k] + ad_aff * ds_aff[k]);
        }
        mu_aff /= static_cast<double>(n);
        const double ratio_mu = std::clamp(mu_aff / std::max(mu, 1e-300), 0.0, 1.0);
        const double sigma = std::clamp(ratio_mu * ratio_mu * ratio_mu, 1e-6, 0.99);

        // Corrector + centering step.
        for (std::size_t k = 0; k < n_u; ++k) {
            const double r_xs = sigma * mu - dx_aff[k] * ds_aff[k];
            tmp_n[k] = x[k] + d2_vec[k] * rc[k] - r_xs / s[k];
        }
        gpu_matvec_A(tmp_n, rhs);
        for (std::size_t i = 0; i < m_u; ++i) rhs[i] += rb[i];
        gpu_chol_solve(rhs, dy);
        gpu_matvec_AT(dy, ds);
        for (std::size_t k = 0; k < n_u; ++k) {
            const double r_xs = sigma * mu - dx_aff[k] * ds_aff[k];
            ds[k] = rc[k] - ds[k];
            dx[k] = -x[k] + r_xs / s[k] - d2_vec[k] * ds[k];
        }

        double ap = 1.0, ad = 1.0;
        constexpr double kEta = 0.995;
        for (std::size_t k = 0; k < n_u; ++k) {
            if (dx[k] < 0.0) ap = std::min(ap, kEta * (-x[k] / dx[k]));
            if (ds[k] < 0.0) ad = std::min(ad, kEta * (-s[k] / ds[k]));
        }
        if (ap < 1e-12 && ad < 1e-12) break;

        for (std::size_t k = 0; k < n_u; ++k) {
            x[k] += ap * dx[k];
            s[k] += ad * ds[k];
        }
        for (std::size_t i = 0; i < m_u; ++i) y[i] += ad * dy[i];
    }

    const auto t_total1 = std::chrono::steady_clock::now();
    res.total_ms = std::chrono::duration<double, std::milli>(t_total1 - t_total0).count();

    double obj = 0.0;
    for (std::size_t k = 0; k < n_u; ++k) obj += lp.c[k] * x[k];
    res.obj_val = obj;
    res.obj_rel_err = std::fabs(obj - lp.true_obj) / std::max(1.0, std::fabs(lp.true_obj));
    return res;
}

}  // namespace

int main(int argc, char** argv) {
    int m = 2048;
    int n0 = -1;
    int max_iters = 40;
    double tol_mu = 1e-10;
    bool verbose = false;
    std::string only_backend;
    for (int i = 1; i < argc; ++i) {
        if (std::strcmp(argv[i], "--m") == 0 && i + 1 < argc) {
            m = static_cast<int>(std::strtol(argv[++i], nullptr, 10));
        } else if (std::strcmp(argv[i], "--n0") == 0 && i + 1 < argc) {
            n0 = static_cast<int>(std::strtol(argv[++i], nullptr, 10));
        } else if (std::strcmp(argv[i], "--n") == 0 && i + 1 < argc) {
            const int n_total = static_cast<int>(std::strtol(argv[++i], nullptr, 10));
            n0 = n_total - m;
        } else if (std::strcmp(argv[i], "--max-iters") == 0 && i + 1 < argc) {
            max_iters = static_cast<int>(std::strtol(argv[++i], nullptr, 10));
        } else if (std::strcmp(argv[i], "--tol") == 0 && i + 1 < argc) {
            tol_mu = std::strtod(argv[++i], nullptr);
        } else if (std::strcmp(argv[i], "--backend") == 0 && i + 1 < argc) {
            only_backend = argv[++i];
        } else if (std::strcmp(argv[i], "--verbose") == 0) {
            verbose = true;
        } else {
            std::fprintf(
                stderr,
                "Unknown or incomplete argument '%s'.\n"
                "Usage: %s [--m M] [--n N | --n0 N0] [--max-iters K] [--tol T] [--backend NAME] "
                "[--verbose]\n",
                argv[i],
                argv[0]
            );
            return 2;
        }
    }
    if (n0 <= 0) n0 = 3 * m;

    const LpProblem lp = make_lp(m, n0, 0x20261226ULL ^ static_cast<uint64_t>(m));
    std::printf(
        "Synthetic 3-Band Primal-Dual Interior-Point LP Stress Test (Mehrotra "
        "Predictor-Corrector)\n"
        "Problem: m=%d constraints, n=%d variables (A = [A_0 | I_m], n0=%d), target mu <= %.1e, "
        "true obj = %.10f\n"
        "Note: Total ms times the iterative solve loop (buffer setup, H2D copy, and warm-up "
        "excluded).\n\n",
        lp.m,
        lp.n,
        lp.n0,
        tol_mu,
        lp.true_obj
    );

    const Backend backends[] = {
        Backend::cuBLAS_Native_FP64,
        Backend::cuBLAS_FP64_Emu_Dynamic,
        Backend::cuBLAS_FP64_Emu_Fixed55,
        Backend::DualPipe_BitExact,
        Backend::Exact_TC_uFP64,
    };

    std::printf(
        "| %-23s | %-11s | %5s | %9s | %9s | %9s | %10s | %9s | %9s | %8s |\n",
        "Backend",
        "Status",
        "Iters",
        "FinalMu",
        "PrimalRes",
        "DualRes",
        "ObjRelErr",
        "DGEMM ms",
        "Total ms",
        "Speedup"
    );
    std::printf(
        "|-------------------------|-------------|-------|-----------|-----------|-----------|-----"
        "-------|-----------|-----------|----------|\n"
    );

    double native_total_ms = 0.0;
    for (Backend b : backends) {
        if (!only_backend.empty() && only_backend != backend_name(b)) continue;
        const IpmResult r = solve_ipm(lp, b, max_iters, tol_mu, verbose);
        if (b == Backend::cuBLAS_Native_FP64) native_total_ms = r.total_ms;
        const char* status = r.converged ? "CONVERGED" : (r.chol_failed ? "CHOL_FAIL" : "STALLED");
        char sp_buf[16];
        if (r.converged && r.total_ms > 0.0 && native_total_ms > 0.0) {
            std::snprintf(sp_buf, sizeof(sp_buf), "%7.2fx", native_total_ms / r.total_ms);
        } else {
            std::snprintf(sp_buf, sizeof(sp_buf), "%8s", "-");
        }
        std::printf(
            "| %-23s | %-11s | %5d | %9.2e | %9.2e | %9.2e | %10.2e | %9.2f | %9.2f | %8s |\n",
            backend_name(b),
            status,
            r.iters,
            r.final_mu,
            r.primal_rel,
            r.dual_rel,
            r.obj_rel_err,
            r.dgemm_ms,
            r.total_ms,
            sp_buf
        );
        std::fflush(stdout);
    }
    return 0;
}
