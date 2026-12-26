#pragma once

#include "arithmetic_policies.cuh"

#include <fp64_emu/dual_pipe.cuh>

#include <cstdint>

// Batched chaotic long-horizon integration: Burrau's Pythagorean 3-body problem (softened with
// eps = 0.1, eps^2 = 0.01) using Yoshida's 4th-order symplectic integrator (dt = 0.002, T = 70.0,
// 35,000 steps).
//
// Each thread integrates an independent initial perturbation (dx, dy) in [-0.15, 0.15]^2 applied
// to body 0. Across chaotic close encounters, even 1-ULP arithmetic drift flips which star escapes,
// while uFP64 reproduces Native_FP64 bit-for-bit on every trajectory.

namespace fp64_emu::chaotic_ode {

struct ThreeBodyInit {
    double dx;
    double dy;
};

struct ThreeBodyResult {
    double q[6];
    double v[6];
    double energy0;
    double energy_end;
    int8_t escapee;
};

template <typename P>
__device__ __forceinline__ typename P::value threebody_energy(
    const typename P::value q[6],
    const typename P::value v[6],
    const typename P::value m[3],
    typename P::value eps2
) {
    using T = typename P::value;
    T kin = P::lit(0.0);
    _Pragma("unroll")
    for (int i = 0; i < 3; ++i) {
        T v2 = P::fma(v[2 * i], v[2 * i], P::sqr(v[2 * i + 1]));
        kin = P::fma(m[i], v2, kin);
    }
    kin = P::mul(P::lit(0.5), kin);

    T pot = P::lit(0.0);
    constexpr int pair_i[3] = {0, 0, 1};
    constexpr int pair_j[3] = {1, 2, 2};
    _Pragma("unroll")
    for (int p = 0; p < 3; ++p) {
        int i = pair_i[p];
        int j = pair_j[p];
        T dx = P::sub(q[2 * j], q[2 * i]);
        T dy = P::sub(q[2 * j + 1], q[2 * i + 1]);
        T r2 = P::fma(dx, dx, P::fma(dy, dy, eps2));
        pot = P::sub(pot, P::div(P::mul(m[i], m[j]), P::sqrt(r2)));
    }
    return P::add(kin, pot);
}

template <typename P>
__device__ __forceinline__ typename P::value
pair_dist_sq(const typename P::value q[6], int i, int j) {
    using T = typename P::value;
    T dx = P::sub(q[2 * j], q[2 * i]);
    T dy = P::sub(q[2 * j + 1], q[2 * i + 1]);
    return P::fma(dx, dx, P::sqr(dy));
}

template <typename P>
__device__ __forceinline__ void compute_pair_force(
    typename P::value qxi,
    typename P::value qyi,
    typename P::value qxj,
    typename P::value qyj,
    typename P::value eps2,
    typename P::value& fx,
    typename P::value& fy
) {
    using T = typename P::value;
    T dx = P::sub(qxj, qxi);
    T dy = P::sub(qyj, qyi);
    T r2 = P::fma(dx, dx, P::fma(dy, dy, eps2));
    T dist = P::sqrt(r2);
    T inv3 = P::rcp(P::mul(r2, dist));
    fx = P::mul(dx, inv3);
    fy = P::mul(dy, inv3);
}

template <typename P>
__device__ __forceinline__ void
threebody_yoshida4_one(const ThreeBodyInit* inits, ThreeBodyResult* out, int idx, int nsteps) {
    using T = typename P::value;

    constexpr double kW1 = 1.3512071919596577718181151794854;
    constexpr double kW0 = -1.7024143839193153215916254389396;
    constexpr double kDt = 0.002;
    constexpr double kEps2 = 0.01;

    const T dt = P::lit(kDt);
    const T eps2 = P::lit(kEps2);
    const T c_step[4] = {
        P::mul(P::lit(0.5 * kW1), dt),
        P::mul(P::lit(0.5 * (kW0 + kW1)), dt),
        P::mul(P::lit(0.5 * (kW0 + kW1)), dt),
        P::mul(P::lit(0.5 * kW1), dt),
    };
    const T d_step[3] = {
        P::mul(P::lit(kW1), dt),
        P::mul(P::lit(kW0), dt),
        P::mul(P::lit(kW1), dt),
    };
    const T m[3] = {P::lit(3.0), P::lit(4.0), P::lit(5.0)};
    const T neg_m[3] = {P::neg(m[0]), P::neg(m[1]), P::neg(m[2])};

    const ThreeBodyInit init = inits[idx];
    T q[6] = {
        P::add(P::lit(1.0), P::lit(init.dx)),
        P::add(P::lit(3.0), P::lit(init.dy)),
        P::lit(-2.0),
        P::lit(-1.0),
        P::lit(1.0),
        P::lit(-1.0),
    };
    const T zero = P::lit(0.0);
    T v[6] = {zero, zero, zero, zero, zero, zero};

    const T e0 = threebody_energy<P>(q, v, m, eps2);

    for (int step = 0; step < nsteps; ++step) {
        _Pragma("unroll 1")
        for (int s = 0; s < 3; ++s) {
            const T cs = (s == 0) ? c_step[0] : c_step[1];
            _Pragma("unroll")
            for (int i = 0; i < 6; ++i) q[i] = P::fma(cs, v[i], q[i]);

            T fx01, fy01, fx02, fy02, fx12, fy12;
            compute_pair_force<P>(q[0], q[1], q[2], q[3], eps2, fx01, fy01);
            compute_pair_force<P>(q[0], q[1], q[4], q[5], eps2, fx02, fy02);
            compute_pair_force<P>(q[2], q[3], q[4], q[5], eps2, fx12, fy12);

            T a[6] = {
                P::fma(m[2], fx02, P::mul(m[1], fx01)),
                P::fma(m[2], fy02, P::mul(m[1], fy01)),
                P::fma(m[2], fx12, P::mul(neg_m[0], fx01)),
                P::fma(m[2], fy12, P::mul(neg_m[0], fy01)),
                P::fma(neg_m[1], fx12, P::mul(neg_m[0], fx02)),
                P::fma(neg_m[1], fy12, P::mul(neg_m[0], fy02)),
            };

            const T ds = (s == 1) ? d_step[1] : d_step[0];
            _Pragma("unroll")
            for (int i = 0; i < 6; ++i) v[i] = P::fma(ds, a[i], v[i]);
        }
        const T c3 = c_step[3];
        _Pragma("unroll")
        for (int i = 0; i < 6; ++i) q[i] = P::fma(c3, v[i], q[i]);
    }

    const T e_end = threebody_energy<P>(q, v, m, eps2);

    const T d01 = pair_dist_sq<P>(q, 0, 1);
    const T d02 = pair_dist_sq<P>(q, 0, 2);
    const T d12 = pair_dist_sq<P>(q, 1, 2);
    const T r0 = P::min_val(d01, d02);
    const T r1 = P::min_val(d01, d12);
    const T r2 = P::min_val(d02, d12);
    int8_t esc = 0;
    T best = r0;
    if (P::gt(r1, best)) {
        best = r1;
        esc = 1;
    }
    if (P::gt(r2, best)) {
        esc = 2;
    }

    ThreeBodyResult res{};
    _Pragma("unroll")
    for (int i = 0; i < 6; ++i) {
        res.q[i] = P::to_double(q[i]);
        res.v[i] = P::to_double(v[i]);
    }
    res.energy0 = P::to_double(e0);
    res.energy_end = P::to_double(e_end);
    res.escapee = esc;
    out[idx] = res;
}

inline constexpr int kTrajPerWarp = 10;
inline constexpr uint32_t kTrajWarpMask = 0x3FFFFFFFu;  // lanes 0..29 active (10 * 3 bodies)

inline int yoshida4_grid_blocks(int n_traj, int block_size = 128) {
    const int warps = (n_traj + kTrajPerWarp - 1) / kTrajPerWarp;
    return (warps * 32 + block_size - 1) / block_size;
}

// 3-threads-per-trajectory warp-packed Burrau solver (10 trajectories/warp, 93.75% lane use).
// Lane body in {0, 1, 2} owns body `body`'s (qx, qy, vx, vy) and computes one distinct pair force
// in parallel per substep, then shuffles to reproduce the scalar reduction order bit-for-bit.
template <typename P>
__device__ __forceinline__ void threebody_yoshida4_group3(
    const ThreeBodyInit* inits,
    ThreeBodyResult* out,
    int traj,
    int offset,
    int end_traj,
    int nsteps
) {
    using T = typename P::value;
    const int lane = static_cast<int>(threadIdx.x & 31);
    if (lane >= 30) return;

    const int grp = lane / 3;
    const int body = lane - grp * 3;
    const int base = grp * 3;
    const bool valid = (traj < end_traj);

    constexpr double kW1 = 1.3512071919596577718181151794854;
    constexpr double kW0 = -1.7024143839193153215916254389396;
    constexpr double kDt = 0.002;
    constexpr double kEps2 = 0.01;

    const T dt = P::lit(kDt);
    const T eps2 = P::lit(kEps2);
    const T c0 = P::mul(P::lit(0.5 * kW1), dt);
    const T c1 = P::mul(P::lit(0.5 * (kW0 + kW1)), dt);
    const T d0 = P::mul(P::lit(kW1), dt);
    const T d1 = P::mul(P::lit(kW0), dt);
    const T m0 = P::lit(3.0);
    const T m1 = P::lit(4.0);
    const T m2 = P::lit(5.0);
    const T nm0 = P::neg(m0);
    const T nm1 = P::neg(m1);

    const ThreeBodyInit init = inits[valid ? (offset + traj) : 0];
    T qx = (body == 0) ? P::add(P::lit(1.0), P::lit(init.dx))
                       : ((body == 1) ? P::lit(-2.0) : P::lit(1.0));
    T qy = (body == 0) ? P::add(P::lit(3.0), P::lit(init.dy)) : P::lit(-1.0);
    T vx = P::lit(0.0);
    T vy = P::lit(0.0);

    // Pair assignment: lane 0 -> (0, 1), lane 1 -> (0, 2), lane 2 -> (1, 2).
    const int src_i = base + ((body == 2) ? 1 : 0);
    const int src_j = base + ((body == 0) ? 1 : 2);
    // Acceleration weights and source pair lanes match the scalar formula order exactly.
    const T ca = (body == 0) ? m1 : nm0;
    const T cb = (body == 2) ? nm1 : m2;
    const int src_fa = base + ((body == 2) ? 1 : 0);
    const int src_fb = base + ((body == 0) ? 1 : 2);

    auto compute_energy = [&]() -> T {
        T v2 = P::fma(vx, vx, P::sqr(vy));
        T v2_0 = policies::shfl_val(kTrajWarpMask, v2, base + 0);
        T v2_1 = policies::shfl_val(kTrajWarpMask, v2, base + 1);
        T v2_2 = policies::shfl_val(kTrajWarpMask, v2, base + 2);

        T qxi = policies::shfl_val(kTrajWarpMask, qx, src_i);
        T qyi = policies::shfl_val(kTrajWarpMask, qy, src_i);
        T qxj = policies::shfl_val(kTrajWarpMask, qx, src_j);
        T qyj = policies::shfl_val(kTrajWarpMask, qy, src_j);
        T mi = (body == 2) ? m1 : m0;
        T mj = (body == 0) ? m1 : m2;
        T dx = P::sub(qxj, qxi);
        T dy = P::sub(qyj, qyi);
        T r2 = P::fma(dx, dx, P::fma(dy, dy, eps2));
        T term = P::div(P::mul(mi, mj), P::sqrt(r2));
        T t01 = policies::shfl_val(kTrajWarpMask, term, base + 0);
        T t02 = policies::shfl_val(kTrajWarpMask, term, base + 1);
        T t12 = policies::shfl_val(kTrajWarpMask, term, base + 2);

        T kin = P::lit(0.0);
        kin = P::fma(m0, v2_0, kin);
        kin = P::fma(m1, v2_1, kin);
        kin = P::fma(m2, v2_2, kin);
        kin = P::mul(P::lit(0.5), kin);

        T pot = P::lit(0.0);
        pot = P::sub(pot, t01);
        pot = P::sub(pot, t02);
        pot = P::sub(pot, t12);
        return P::add(kin, pot);
    };

    const T e0 = compute_energy();

    for (int step = 0; step < nsteps; ++step) {
        _Pragma("unroll 1")
        for (int s = 0; s < 3; ++s) {
            const T cs = (s == 0) ? c0 : c1;
            qx = P::fma(cs, vx, qx);
            qy = P::fma(cs, vy, qy);

            T qxi = policies::shfl_val(kTrajWarpMask, qx, src_i);
            T qyi = policies::shfl_val(kTrajWarpMask, qy, src_i);
            T qxj = policies::shfl_val(kTrajWarpMask, qx, src_j);
            T qyj = policies::shfl_val(kTrajWarpMask, qy, src_j);

            T fx, fy;
            compute_pair_force<P>(qxi, qyi, qxj, qyj, eps2, fx, fy);

            T fxa = policies::shfl_val(kTrajWarpMask, fx, src_fa);
            T fya = policies::shfl_val(kTrajWarpMask, fy, src_fa);
            T fxb = policies::shfl_val(kTrajWarpMask, fx, src_fb);
            T fyb = policies::shfl_val(kTrajWarpMask, fy, src_fb);

            T ax = P::fma(cb, fxb, P::mul(ca, fxa));
            T ay = P::fma(cb, fyb, P::mul(ca, fya));

            const T ds = (s == 1) ? d1 : d0;
            vx = P::fma(ds, ax, vx);
            vy = P::fma(ds, ay, vy);
        }
        qx = P::fma(c0, vx, qx);
        qy = P::fma(c0, vy, qy);
    }

    const T e_end = compute_energy();

    T qxi = policies::shfl_val(kTrajWarpMask, qx, src_i);
    T qyi = policies::shfl_val(kTrajWarpMask, qy, src_i);
    T qxj = policies::shfl_val(kTrajWarpMask, qx, src_j);
    T qyj = policies::shfl_val(kTrajWarpMask, qy, src_j);
    T dx = P::sub(qxj, qxi);
    T dy = P::sub(qyj, qyi);
    T dpair = P::fma(dx, dx, P::sqr(dy));
    T d01 = policies::shfl_val(kTrajWarpMask, dpair, base + 0);
    T d02 = policies::shfl_val(kTrajWarpMask, dpair, base + 1);
    T d12 = policies::shfl_val(kTrajWarpMask, dpair, base + 2);

    T q0x = policies::shfl_val(kTrajWarpMask, qx, base + 0);
    T q0y = policies::shfl_val(kTrajWarpMask, qy, base + 0);
    T q1x = policies::shfl_val(kTrajWarpMask, qx, base + 1);
    T q1y = policies::shfl_val(kTrajWarpMask, qy, base + 1);
    T q2x = policies::shfl_val(kTrajWarpMask, qx, base + 2);
    T q2y = policies::shfl_val(kTrajWarpMask, qy, base + 2);
    T v0x = policies::shfl_val(kTrajWarpMask, vx, base + 0);
    T v0y = policies::shfl_val(kTrajWarpMask, vy, base + 0);
    T v1x = policies::shfl_val(kTrajWarpMask, vx, base + 1);
    T v1y = policies::shfl_val(kTrajWarpMask, vy, base + 1);
    T v2x = policies::shfl_val(kTrajWarpMask, vx, base + 2);
    T v2y = policies::shfl_val(kTrajWarpMask, vy, base + 2);

    if (valid && body == 0) {
        const T r0 = P::min_val(d01, d02);
        const T r1 = P::min_val(d01, d12);
        const T r2 = P::min_val(d02, d12);
        int8_t esc = 0;
        T best = r0;
        if (P::gt(r1, best)) {
            best = r1;
            esc = 1;
        }
        if (P::gt(r2, best)) {
            esc = 2;
        }

        ThreeBodyResult res{};
        res.q[0] = P::to_double(q0x);
        res.q[1] = P::to_double(q0y);
        res.q[2] = P::to_double(q1x);
        res.q[3] = P::to_double(q1y);
        res.q[4] = P::to_double(q2x);
        res.q[5] = P::to_double(q2y);
        res.v[0] = P::to_double(v0x);
        res.v[1] = P::to_double(v0y);
        res.v[2] = P::to_double(v1x);
        res.v[3] = P::to_double(v1y);
        res.v[4] = P::to_double(v2x);
        res.v[5] = P::to_double(v2y);
        res.energy0 = P::to_double(e0);
        res.energy_end = P::to_double(e_end);
        res.escapee = esc;
        out[offset + traj] = res;
    }
}

template <typename P>
__global__ void
k_threebody_yoshida4(const ThreeBodyInit* inits, ThreeBodyResult* out, int n, int nsteps) {
    const int lane = static_cast<int>(threadIdx.x & 31);
    const int warp_global = static_cast<int>((blockIdx.x * blockDim.x + threadIdx.x) >> 5);
    const int traj = warp_global * kTrajPerWarp + lane / 3;
    threebody_yoshida4_group3<P>(inits, out, traj, 0, n, nsteps);
}

template <typename P, bool GridStride = true>
__global__ void k_threebody_yoshida4_range(
    const ThreeBodyInit* inits,
    ThreeBodyResult* out,
    int offset,
    int count,
    int nsteps
) {
    const int lane = static_cast<int>(threadIdx.x & 31);
    const int warp0 = static_cast<int>((blockIdx.x * blockDim.x + threadIdx.x) >> 5);
    if constexpr (GridStride) {
        const int total_warps = (count + kTrajPerWarp - 1) / kTrajPerWarp;
        const int warps_per_grid = static_cast<int>((gridDim.x * blockDim.x) >> 5);
        for (int w = warp0; w < total_warps; w += warps_per_grid) {
            const int traj = w * kTrajPerWarp + lane / 3;
            threebody_yoshida4_group3<P>(inits, out, traj, offset, count, nsteps);
        }
    } else {
        const int traj = warp0 * kTrajPerWarp + lane / 3;
        threebody_yoshida4_group3<P>(inits, out, traj, offset, count, nsteps);
    }
}

}  // namespace fp64_emu::chaotic_ode
