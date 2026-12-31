#pragma once

#include <fp64_emu/dual_pipe.cuh>
#include "arithmetic_policies.cuh"

#include <cstdint>

// Batched stiff ODE integration using Steinebach's (2023) 8-stage, 5th-order, L-stable, stiffly
// accurate Rosenbrock method RODAS5P with dense N x N partial-pivoting LU factorization.
//
// Two classic stiff chemical kinetics benchmarks:
//   - Problem E5 (Hairer & Wanner Vol. II, p. 146; chemical pyrolysis, N = 4, t in [0, 1e13],
//     species decay below 1e-59 where FP32-exponent emulators underflow and stall).
//   - Robertson (Hairer & Wanner Vol. II, p. 3; autocatalytic kinetics, N = 3, t in [0, 1e11]).

namespace fp64_emu::stiff_ode {

struct StiffCellParams {
    double s0;
    double s1;
    double s2;
};

struct StiffCellResult {
    double y[4];
    int32_t acc;
    int32_t rej;
    int8_t status;  // 0 = OK, 1 = STALL, 2 = NaN/Inf/Singular
};

// Unrolled register array select/update to prevent dynamic indexing from spilling piv/b to local.
template <int N>
__device__ __forceinline__ int get_int(const int a[N], int idx) {
    int res = a[0];
    _Pragma("unroll")
    for (int i = 1; i < N; ++i) {
        if (idx == i) res = a[i];
    }
    return res;
}

template <int N>
__device__ __forceinline__ void set_int(int a[N], int idx, int val) {
    _Pragma("unroll")
    for (int i = 0; i < N; ++i) {
        if (idx == i) a[i] = val;
    }
}

template <typename T, int N>
__device__ __forceinline__ T get_reg(const T a[N], int idx) {
    T res = a[0];
    _Pragma("unroll")
    for (int i = 1; i < N; ++i) {
        if (idx == i) res = a[i];
    }
    return res;
}

template <typename P, int N>
__device__ __forceinline__ bool lu_factor(typename P::value U[N][N], int piv[N]) {
    using T = typename P::value;
    _Pragma("unroll")
    for (int i = 0; i < N; ++i) piv[i] = i;

    _Pragma("unroll")
    for (int col = 0; col < N; ++col) {
        int p = col;
        T best = P::abs(U[col][col]);
        _Pragma("unroll")
        for (int row = col + 1; row < N; ++row) {
            T cand = P::abs(U[row][col]);
            if (P::gt(cand, best)) {
                best = cand;
                p = row;
            }
        }
        if (!P::is_finite(best) || P::sign(best) == 0) return false;
        if (p != col) {
            _Pragma("unroll")
            for (int row = col + 1; row < N; ++row) {
                if (row == p) {
                    _Pragma("unroll")
                    for (int j = 0; j < N; ++j) {
                        T tmp = U[col][j];
                        U[col][j] = U[row][j];
                        U[row][j] = tmp;
                    }
                }
            }
            int ti = piv[col];
            int tp = get_int<N>(piv, p);
            piv[col] = tp;
            set_int<N>(piv, p, ti);
        }
        T inv = P::rcp(U[col][col]);
        _Pragma("unroll")
        for (int row = col + 1; row < N; ++row) {
            T fac = P::mul(U[row][col], inv);
            U[row][col] = fac;
            _Pragma("unroll")
            for (int j = col + 1; j < N; ++j) {
                U[row][j] = P::sub(U[row][j], P::mul(fac, U[col][j]));
            }
        }
    }
    return true;
}

template <typename P, int N>
__device__ __forceinline__ void lu_solve(
    const typename P::value U[N][N],
    const int piv[N],
    const typename P::value b[N],
    typename P::value x[N]
) {
    using T = typename P::value;
    _Pragma("unroll")
    for (int i = 0; i < N; ++i) x[i] = get_reg<T, N>(b, piv[i]);

    _Pragma("unroll")
    for (int row = 1; row < N; ++row) {
        T s = x[row];
        _Pragma("unroll")
        for (int j = 0; j < row; ++j) {
            s = P::sub(s, P::mul(U[row][j], x[j]));
        }
        x[row] = s;
    }

    _Pragma("unroll")
    for (int row = N - 1; row >= 0; --row) {
        T s = x[row];
        _Pragma("unroll")
        for (int j = row + 1; j < N; ++j) {
            s = P::sub(s, P::mul(U[row][j], x[j]));
        }
        x[row] = P::div(s, U[row][row]);
    }
}

struct E5Problem {
    static constexpr int kDim = 4;
    static constexpr int kMaxSteps = 2500;
    static constexpr double kTEnd = 1e13;
    static constexpr double kH0 = 1e-5;
    static constexpr double kRtol = 1e-7;
    static constexpr double kAtol[4] = {1e-24, 1e-24, 1e-24, 1e-24};
    static constexpr double kY0[4] = {1.76e-3, 0.0, 0.0, 0.0};

    __host__ __device__ __forceinline__ static double atol(int /*i*/) {
        return 1e-24;
    }

    __host__ __device__ __forceinline__ static double y0(int i) {
        return (i == 0) ? 1.76e-3 : 0.0;
    }

    template <typename P>
    struct Rates {
        using T = typename P::value;
        T a0, b0, c0, mc;
    };

    template <typename P>
    __device__ __forceinline__ static Rates<P> make_rates(StiffCellParams p) {
        using T = typename P::value;
        T c0 = P::mul(P::lit(1.13e3), P::lit(p.s2));
        return {
            P::mul(P::lit(7.89e-10), P::lit(p.s0)),
            P::mul(P::lit(1.1e7), P::lit(p.s1)),
            c0,
            P::mul(P::lit(1e6), c0),
        };
    }

    template <typename P>
    __device__ __forceinline__ static void
    rhs(const Rates<P>& r, const typename P::value y[4], typename P::value dy[4]) {
        using T = typename P::value;
        T t1 = P::mul(r.a0, y[0]);
        T t2 = P::mul(r.b0, P::mul(y[0], y[2]));
        T t3 = P::mul(r.mc, P::mul(y[1], y[2]));
        T t4 = P::mul(r.c0, y[3]);
        dy[0] = P::sub(P::neg(t1), t2);
        dy[1] = P::sub(t1, t3);
        dy[2] = P::add(P::sub(P::sub(t1, t2), t3), t4);
        dy[3] = P::sub(t2, t4);
    }

    template <typename P>
    __device__ __forceinline__ static void
    neg_jac(const Rates<P>& r, const typename P::value y[4], typename P::value M[4][4]) {
        using T = typename P::value;
        const T zero = P::lit(0.0);
        T b3 = P::mul(r.b0, y[2]);
        T b1 = P::mul(r.b0, y[0]);
        T m3 = P::mul(r.mc, y[2]);
        T m2 = P::mul(r.mc, y[1]);
        M[0][0] = P::add(r.a0, b3);
        M[0][1] = zero;
        M[0][2] = b1;
        M[0][3] = zero;
        M[1][0] = P::neg(r.a0);
        M[1][1] = m3;
        M[1][2] = m2;
        M[1][3] = zero;
        M[2][0] = P::sub(b3, r.a0);
        M[2][1] = m3;
        M[2][2] = P::add(b1, m2);
        M[2][3] = P::neg(r.c0);
        M[3][0] = P::neg(b3);
        M[3][1] = zero;
        M[3][2] = P::neg(b1);
        M[3][3] = r.c0;
    }
};

struct RobertsonProblem {
    static constexpr int kDim = 3;
    static constexpr int kMaxSteps = 2500;
    static constexpr double kTEnd = 1e11;
    static constexpr double kH0 = 1e-6;
    static constexpr double kRtol = 1e-8;
    static constexpr double kAtol[3] = {1e-11, 1e-15, 1e-11};
    static constexpr double kY0[3] = {1.0, 0.0, 0.0};

    __host__ __device__ __forceinline__ static double atol(int i) {
        return (i == 1) ? 1e-15 : 1e-11;
    }

    __host__ __device__ __forceinline__ static double y0(int i) {
        return (i == 0) ? 1.0 : 0.0;
    }

    template <typename P>
    struct Rates {
        using T = typename P::value;
        T k1, k2, k3;
    };

    template <typename P>
    __device__ __forceinline__ static Rates<P> make_rates(StiffCellParams p) {
        return {
            P::mul(P::lit(0.04), P::lit(p.s0)),
            P::mul(P::lit(1e4), P::lit(p.s1)),
            P::mul(P::lit(3e7), P::lit(p.s2)),
        };
    }

    template <typename P>
    __device__ __forceinline__ static void
    rhs(const Rates<P>& r, const typename P::value y[3], typename P::value dy[3]) {
        using T = typename P::value;
        T t1 = P::mul(r.k1, y[0]);
        T t2 = P::mul(r.k2, P::mul(y[1], y[2]));
        T t3 = P::mul(r.k3, P::sqr(y[1]));
        dy[0] = P::sub(t2, t1);
        dy[1] = P::sub(P::sub(t1, t2), t3);
        dy[2] = t3;
    }

    template <typename P>
    __device__ __forceinline__ static void
    neg_jac(const Rates<P>& r, const typename P::value y[3], typename P::value M[3][3]) {
        using T = typename P::value;
        const T zero = P::lit(0.0);
        T a = P::mul(r.k2, y[2]);
        T b = P::mul(r.k2, y[1]);
        T c = P::mul(P::lit(2.0), P::mul(r.k3, y[1]));
        M[0][0] = r.k1;
        M[0][1] = P::neg(a);
        M[0][2] = P::neg(b);
        M[1][0] = P::neg(r.k1);
        M[1][1] = P::add(a, c);
        M[1][2] = b;
        M[2][0] = zero;
        M[2][1] = P::neg(c);
        M[2][2] = zero;
    }
};

// RODAS5P tableau (Steinebach 2023, BIT Numer. Math. 63, 27).
inline constexpr double kRodas5pGamma = 0.21193756319429014;
__device__ __constant__ constexpr double kRodas5pATbl[6][5] = {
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

__device__ __constant__ constexpr double kRodas5pCTbl[8][7] = {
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

__device__ __forceinline__ double rodas5p_a(int s, int j) {
    return kRodas5pATbl[s][j];
}

__device__ __forceinline__ double rodas5p_c(int s, int j) {
    return kRodas5pCTbl[s][j];
}

// Padded AoS shared-memory container (16 B/elem for ufp64) for layout ablation vs soa_array.
template <typename T, std::size_t N>
struct aos_array {
    T v[N];

    FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE T load(std::size_t i) const noexcept {
        return v[i];
    }

    FP64_EMU_HOST_DEVICE void store(std::size_t i, T x) noexcept {
        v[i] = x;
    }
};

template <
    typename P,
    typename Problem,
    int BlockSize,
    template <typename, std::size_t> class Array = soa_array>
__device__ __forceinline__ void stiff_ode_cell(
    const StiffCellParams* params,
    StiffCellResult* out,
    int idx,
    Array<typename P::value, BlockSize> k_sh[6][Problem::kDim],
    int tid
) {
    using T = typename P::value;
    constexpr int N = Problem::kDim;

    const auto rates = Problem::template make_rates<P>(params[idx]);

    T y[N];
    _Pragma("unroll")
    for (int i = 0; i < N; ++i) {
        y[i] = P::lit(Problem::y0(i));
    }

    T t = P::lit(0.0);
    T h = P::lit(Problem::kH0);
    int32_t acc = 0;
    int32_t rej = 0;
    int8_t status = 1;  // STALL unless t >= t_end or failure occurs

    for (int step = 0; step < Problem::kMaxSteps; ++step) {
        const T t_end = P::lit(Problem::kTEnd);
        if (P::ge(t, t_end)) {
            status = 0;
            break;
        }
        if (P::gt(P::add(t, h), t_end)) {
            h = P::sub(t_end, t);
        }
        if (!P::gt(P::add(t, h), t)) {
            status = 1;
            break;
        }

        T M[N][N];
        Problem::template neg_jac<P>(rates, y, M);
        T gh_inv = P::rcp(P::mul(P::lit(kRodas5pGamma), h));
        _Pragma("unroll")
        for (int i = 0; i < N; ++i) {
            M[i][i] = P::add(M[i][i], gh_inv);
        }

        int piv[N];
        if (!lu_factor<P, N>(M, piv)) {
            status = 2;
            break;
        }

        T h_inv = P::rcp(h);
        T y_st[N];
        T k6[N];
        T k7[N];
        bool ok = true;

        _Pragma("unroll 1")
        for (int s = 0; s < 8; ++s) {
            if (s == 0) {
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) y_st[i] = y[i];
            } else if (s <= 5) {
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) y_st[i] = y[i];
                _Pragma("unroll 1")
                for (int j = 0; j < s; ++j) {
                    T aj = P::lit(rodas5p_a(s, j));
                    _Pragma("unroll")
                    for (int i = 0; i < N; ++i) {
                        y_st[i] = P::add(y_st[i], P::mul(aj, k_sh[j][i].load(tid)));
                    }
                }
            } else if (s == 6) {
                // RODAS5P row 6 extends row 5 by +1.0 * k[5].
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) {
                    y_st[i] = P::add(y_st[i], k_sh[5][i].load(tid));
                }
            } else {
                // RODAS5P row 7 extends row 6 by +1.0 * k[6], kept in registers.
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) {
                    y_st[i] = P::add(y_st[i], k6[i]);
                }
            }

            T rhs[N];
            Problem::template rhs<P>(rates, y_st, rhs);
            const int j_end = (s < 7) ? s : 6;
            _Pragma("unroll 1")
            for (int j = 0; j < j_end; ++j) {
                T cj = P::mul(P::lit(rodas5p_c(s, j)), h_inv);
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) {
                    rhs[i] = P::add(rhs[i], P::mul(cj, k_sh[j][i].load(tid)));
                }
            }
            if (s == 7) {
                T c76 = P::mul(P::lit(rodas5p_c(7, 6)), h_inv);
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) {
                    rhs[i] = P::add(rhs[i], P::mul(c76, k6[i]));
                }
            }

            T ks[N];
            lu_solve<P, N>(M, piv, rhs, ks);
            if (s < 6) {
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) k_sh[s][i].store(tid, ks[i]);
            } else if (s == 6) {
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) k6[i] = ks[i];
            } else {
                _Pragma("unroll")
                for (int i = 0; i < N; ++i) k7[i] = ks[i];
            }
        }

        T yn[N];
        _Pragma("unroll")
        for (int i = 0; i < N; ++i) {
            yn[i] = P::add(y_st[i], k7[i]);
            if (!P::is_finite(yn[i])) ok = false;
        }
        if (!ok) {
            status = 2;
            break;
        }

        T s2 = P::lit(0.0);
        const T rtol = P::lit(Problem::kRtol);
        _Pragma("unroll")
        for (int i = 0; i < N; ++i) {
            T sc = P::fma(rtol, P::max_val(P::abs(y[i]), P::abs(yn[i])), P::lit(Problem::atol(i)));
            T q = P::div(k7[i], sc);
            s2 = P::add(s2, P::sqr(q));
        }
        T err = P::sqrt(P::mul(s2, P::lit(1.0 / static_cast<double>(N))));
        if (!P::is_finite(err)) {
            status = 2;
            break;
        }

        const bool accepted = P::le(err, P::lit(1.0));
        if (accepted) {
            t = P::add(t, h);
            _Pragma("unroll")
            for (int i = 0; i < N; ++i) y[i] = yn[i];
            ++acc;
        } else {
            ++rej;
        }
        T fac;
        if (accepted && P::le(err, P::lit(1.89e-4))) {
            fac = P::lit(6.0);
        } else if (!accepted && P::ge(err, P::lit(59049.0))) {
            fac = P::lit(0.1);
        } else {
            T raw = P::div(P::lit(0.9), policies::policy_fifth_root<P>(err));
            fac = accepted ? P::min_val(P::lit(6.0), P::max_val(P::lit(0.2), raw))
                           : P::max_val(P::lit(0.1), P::min_val(P::lit(0.5), raw));
        }
        h = P::mul(h, fac);
    }

    if (status == 1 && P::ge(t, P::lit(Problem::kTEnd))) status = 0;

    StiffCellResult res{};
    _Pragma("unroll")
    for (int i = 0; i < N; ++i) res.y[i] = P::to_double(y[i]);
    res.acc = acc;
    res.rej = rej;
    res.status = status;
    out[idx] = res;
}

template <typename KernelFn>
inline void set_max_smem_carveout(KernelFn kernel) {
    // No CCCL Runtime C++ equivalent for cudaFuncSetAttribute carveout hint.
    (void)cudaFuncSetAttribute(kernel, cudaFuncAttributePreferredSharedMemoryCarveout, 100);
}

template <typename Problem, int BlockSize = 32>
inline int stiff_ode_grid_blocks(int n_cells) {
    return (n_cells + BlockSize - 1) / BlockSize;
}

template <
    typename P,
    typename Problem,
    int BlockSize = 32,
    template <typename, std::size_t> class Array = soa_array>
__global__ void k_stiff_ode(const StiffCellParams* params, StiffCellResult* out, int n_cells) {
    using T = typename P::value;
    constexpr int N = Problem::kDim;
    __shared__ Array<T, BlockSize> k_sh[6][N];
    const int tid = static_cast<int>(threadIdx.x);
    const int idx = static_cast<int>(blockIdx.x) * BlockSize + tid;
    if (idx >= n_cells) return;
    stiff_ode_cell<P, Problem, BlockSize, Array>(params, out, idx, k_sh, tid);
}

template <typename P, typename Problem, int BlockSize = 32, bool GridStride = true>
__global__ void
k_stiff_ode_range(const StiffCellParams* params, StiffCellResult* out, int begin, int end) {
    using T = typename P::value;
    constexpr int N = Problem::kDim;
    __shared__ soa_array<T, BlockSize> k_sh[6][N];
    const int tid = static_cast<int>(threadIdx.x);
    const int base = begin + static_cast<int>(blockIdx.x) * BlockSize + tid;
    if constexpr (GridStride) {
        const int stride = static_cast<int>(gridDim.x) * BlockSize;
        for (int idx = base; idx < end; idx += stride) {
            stiff_ode_cell<P, Problem, BlockSize>(params, out, idx, k_sh, tid);
        }
    } else {
        if (base < end) stiff_ode_cell<P, Problem, BlockSize>(params, out, base, k_sh, tid);
    }
}

template <typename P, typename Problem, int BlockSize = 32>
__global__ void
k_stiff_ode_ws(const StiffCellParams* params, StiffCellResult* out, int n_cells, int* next_idx) {
    using T = typename P::value;
    constexpr int N = Problem::kDim;
    __shared__ soa_array<T, BlockSize> k_sh[6][N];
    if constexpr (BlockSize == 32) {
        dual_pipe::for_each_warp_bounded(next_idx, n_cells, 32, [&](int base, int lane) {
            const int idx = base + lane;
            if (idx < n_cells) stiff_ode_cell<P, Problem, 32>(params, out, idx, k_sh, lane);
        });
    } else {
        const int tid = static_cast<int>(threadIdx.x);
        dual_pipe::for_each_tile(next_idx, n_cells, BlockSize, [&](int base) {
            const int idx = base + tid;
            if (idx < n_cells) stiff_ode_cell<P, Problem, BlockSize>(params, out, idx, k_sh, tid);
        });
    }
}

template <typename P, typename Problem>
FP64_EMU_DEVICE void stiff_ode_warp_ws_loop(
    const StiffCellParams* params,
    StiffCellResult* out,
    int n_cells,
    soa_array<typename P::value, 32> (*k_sh)[Problem::kDim],
    int* next_idx
) noexcept {
    dual_pipe::for_each_warp(next_idx, n_cells, 32, [&](int base, int lane) {
        const int idx = base + lane;
        if (idx < n_cells) stiff_ode_cell<P, Problem, 32>(params, out, idx, k_sh, lane);
    });
}

template <typename Problem, int NatWarps, int EmuWarps>
__global__ void k_stiff_ode_dual_ws(
    const StiffCellParams* params,
    StiffCellResult* out,
    int n_cells,
    int* next_idx
) {
    constexpr int N = Problem::kDim;
    __shared__ soa_array<double, 32> k_sh_nat[NatWarps][6][N];
    __shared__ soa_array<ufp64, 32> k_sh_emu[EmuWarps][6][N];
    const int warp_in_block = static_cast<int>(threadIdx.x >> 5);
    if (warp_in_block < NatWarps) {
        stiff_ode_warp_ws_loop<policies::Native, Problem>(
            params, out, n_cells, k_sh_nat[warp_in_block], next_idx
        );
    } else {
        stiff_ode_warp_ws_loop<policies::Unpacked<ufp64>, Problem>(
            params, out, n_cells, k_sh_emu[warp_in_block - NatWarps], next_idx
        );
    }
}

}  // namespace fp64_emu::stiff_ode
