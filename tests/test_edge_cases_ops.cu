#include "detail/edge_cases_common.cuh"

#include <fp64_emu/dual_pipe.cuh>
#include <fp64_emu/fp64_emu.cuh>
#include "benchmarks/baselines/df64.cuh"
#include "benchmarks/baselines/tf72.cuh"
#include "experimental/bfp64.cuh"
#include "experimental/ozaki2_fp64.cuh"
#include "experimental/tc_fp64.cuh"
#include "experimental/ufp64_fast.cuh"
#include "experimental/ufp64_native.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <gtest/gtest.h>

#include <algorithm>
#include <array>
#include <bit>
#include <cfloat>
#include <cmath>
#include <complex>
#include <cstdint>
#include <cstring>
#include <limits>
#include <random>
#include <type_traits>
#include <vector>

using namespace fp64_emu;

namespace {

template <typename T>
__host__ __device__ T make_ufp_val(double x) {
    if constexpr (std::is_same_v<T, ufp64>) {
        return ufp64(x);
    } else if constexpr (std::is_same_v<T, ufp64_native>) {
        return ufp64_native(x);
    } else {
        return ufp64_fast(x);
    }
}

template <typename T>
__host__ __device__ void check_ops_and_conversions(int& fails) {
    auto check = [&](bool ok) {
        if (!ok) ++fails;
    };

    // Host/device double round-trip across specials and subnormals.
    const double vals[] = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        1.5,
        -3.25,
        std::ldexp(1.0, -1022),
        std::ldexp(1.0, -1074),
        -std::ldexp(1.0, -1074),
        std::ldexp(1.0 - std::ldexp(1.0, -52), -1022),
        1.7976931348623157e308,
        -1.7976931348623157e308,
        INFINITY,
        -INFINITY,
    };
    for (double v : vals) {
        T u = make_ufp_val<T>(v);
        auto rt = static_cast<double>(u);
        check(std::bit_cast<uint64_t>(rt) == std::bit_cast<uint64_t>(v));
    }
    check(isnan(make_ufp_val<T>(NAN)));
    check(std::isnan(static_cast<double>(make_ufp_val<T>(NAN))));

    // Boundary |m| = 2^61 representation and adjacent-exponent ordering.
    T neg_2p61 = T::from_raw(-(1LL << 61), 0.0f);
    check(static_cast<double>(neg_2p61) == -2.0);
    T pos_2p61 = T::from_raw(1LL << 61, 0.0f);
    check(static_cast<double>(pos_2p61) == 2.0);
    T pos_one = T::from_raw(1LL << 60, 1.0f);
    check(pos_2p61 == pos_one);
    check(!(pos_2p61 < pos_one));
    check(pos_2p61 <= pos_one);
    check(pos_2p61 >= pos_one);
    check(neg_2p61 == make_ufp_val<T>(-2.0));
    check(neg_2p61 < pos_one);

    // Extreme exponents must not invoke float-to-int UB on host or device.
    if constexpr (std::is_same_v<T, ufp64_fast>) {
        check(std::isinf(static_cast<double>(T::from_raw(1LL << 60, 1.0e10f))));
        check(static_cast<double>(T::from_raw(1LL << 60, -1.0e10f)) == 0.0);
        check(std::isinf(static_cast<float>(T::from_raw(1LL << 60, 1.0e10f))));
        check(static_cast<float>(T::from_raw(1LL << 60, -1.0e10f)) == 0.0f);
    }

    // Integer conversions including >53-bit rounding and low-8-zero invariant.
    const uint64_t u64_cases[] = {
        0ULL,
        1ULL,
        (1ULL << 53) - 1ULL,
        1ULL << 53,
        (1ULL << 53) + 1ULL,
        (1ULL << 53) + 3ULL,
        (1ULL << 60) + 1ULL,
        (1ULL << 60) + (1ULL << 7),
        (1ULL << 60) + (1ULL << 7) + 1ULL,
        UINT64_MAX,
    };
    for (uint64_t k : u64_cases) {
        T u = T(k);
        check((u.m & 0xFFLL) == 0LL);
        check(
            std::bit_cast<uint64_t>(static_cast<double>(u)) ==
            std::bit_cast<uint64_t>(static_cast<double>(k))
        );
    }
    const int64_t i64_cases[] = {
        INT64_MIN,
        -static_cast<int64_t>((1ULL << 53) + 1ULL),
        -static_cast<int64_t>((1ULL << 53) + 3ULL),
        -1LL,
        0LL,
        1LL,
        static_cast<int64_t>((1ULL << 53) + 1ULL),
        static_cast<int64_t>((1ULL << 53) + 3ULL),
        static_cast<int64_t>((1ULL << 60) + (1ULL << 7) + 1ULL),
        INT64_MAX,
    };
    for (int64_t k : i64_cases) {
        T u = T(k);
        check((u.m & 0xFFLL) == 0LL);
        check(
            std::bit_cast<uint64_t>(static_cast<double>(u)) ==
            std::bit_cast<uint64_t>(static_cast<double>(k))
        );
    }
    check(static_cast<double>(T(0)) == 0.0);
    check(static_cast<double>(T(INT32_MIN)) == static_cast<double>(INT32_MIN));
    check(static_cast<double>(T(INT32_MAX)) == static_cast<double>(INT32_MAX));
    check(static_cast<double>(T(UINT32_MAX)) == static_cast<double>(UINT32_MAX));

    // to_int_trunc including specials and boundaries.
    check(static_cast<int32_t>(make_ufp_val<T>(2.9)) == 2);
    check(static_cast<int32_t>(make_ufp_val<T>(-2.9)) == -2);
    check(static_cast<int32_t>(make_ufp_val<T>(0.0)) == 0);
    check(static_cast<int32_t>(make_ufp_val<T>(NAN)) == 0);
    check(static_cast<int32_t>(make_ufp_val<T>(INFINITY)) == INT32_MAX);
    check(static_cast<int32_t>(make_ufp_val<T>(-INFINITY)) == INT32_MIN);
    check(static_cast<int32_t>(make_ufp_val<T>(static_cast<double>(INT32_MIN))) == INT32_MIN);
    check(static_cast<int32_t>(make_ufp_val<T>(static_cast<double>(INT32_MAX))) == INT32_MAX);

    // from_float and to_float including subnormal boundary, tie-to-even, and overflow.
    const double f_cases[] = {
        0.0,
        -0.0,
        1.0,
        -3.5,
        std::ldexp(1.0, -126),
        std::ldexp(1.0, -127),
        std::ldexp(1.0, -149),
        std::ldexp(1.0, -150),
        std::ldexp(1.0 + std::ldexp(1.0, -20), -150),
        std::ldexp(1.0 - std::ldexp(1.0, -24), -126),
        std::ldexp(1.0 - std::ldexp(1.0, -25), -126),
        std::ldexp(1.0 + std::ldexp(1.0, -24), 0),
        std::ldexp(3.0, -24) + 1.0,
        std::ldexp(1.0, 128),
        -std::ldexp(1.0, 128),
        INFINITY,
        -INFINITY,
    };
    for (double d : f_cases) {
        auto got = static_cast<float>(make_ufp_val<T>(d));
        auto ref = static_cast<float>(d);
        check(std::bit_cast<uint32_t>(got) == std::bit_cast<uint32_t>(ref));
    }
    check(std::isnan(static_cast<float>(make_ufp_val<T>(NAN))));
    const float f_in[] = {
        0.0f, -0.0f, 1.25f, std::ldexp(1.0f, -149), -std::ldexp(1.0f, -149), INFINITY, -INFINITY
    };
    for (float f : f_in) {
        check(
            std::bit_cast<uint64_t>(static_cast<double>(T(f))) ==
            std::bit_cast<uint64_t>(static_cast<double>(f))
        );
    }
    check(isnan(T(NAN)));

    // Predicates, comparisons, min/max, copysign, unary operators.
    T p0 = make_ufp_val<T>(0.0);
    T m0 = make_ufp_val<T>(-0.0);
    T a = make_ufp_val<T>(-2.5);
    T b = make_ufp_val<T>(3.5);
    T nanv = make_ufp_val<T>(NAN);
    T pinf = make_ufp_val<T>(INFINITY);
    T ninf = make_ufp_val<T>(-INFINITY);
    check(iszero(p0) && iszero(m0));
    check(signbit(m0) && !signbit(p0));
    check(sign(p0) == 0 && sign(m0) == 0 && sign(nanv) == 0);
    check(sign(a) == -1 && sign(b) == 1);
    check(isinf(pinf) && isinf(ninf) && !isfinite(pinf) && !isfinite(nanv));
    check(isfinite(p0) && isfinite(a));
    check((p0 == m0) && !(p0 != m0));
    check(
        !(nanv == nanv) && (nanv != nanv) && !(nanv < b) && !(nanv <= b) && !(nanv > b) &&
        !(nanv >= b)
    );
    check(ninf < a && a < p0 && p0 < b && b < pinf);
    check((b > a) && (b >= b) && (a <= a) && (a < b));
    check((+a == a) && (-a == abs(a)));
    check(signbit(copysign(b, a)) && !signbit(copysign(a, b)));
    check(signbit(fmin(m0, p0)) && !signbit(fmax(m0, p0)));
    check(fmin(nanv, b) == b && fmin(b, nanv) == b);
    check(fmax(nanv, a) == a && fmax(a, nanv) == a);
}

template <typename T>
__global__ void k_test_ops_and_arith(int* out_fails) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;
    int fails = 0;
    check_ops_and_conversions<T>(fails);

    // Device arithmetic operators.
    T x = make_ufp_val<T>(1.5);
    T y = make_ufp_val<T>(2.25);
    T z = ((x + y) * (y - x)) / y;
    double ref = ((1.5 + 2.25) * (2.25 - 1.5)) / 2.25;
    if constexpr (std::is_same_v<T, ufp64_fast>) {
        if (std::fabs(static_cast<double>(z) - ref) > 1e-15) ++fails;
    } else {
        if (std::bit_cast<uint64_t>(static_cast<double>(z)) != std::bit_cast<uint64_t>(ref))
            ++fails;
    }
    T acc = make_ufp_val<T>(4.0);
    acc += make_ufp_val<T>(2.0);
    acc -= make_ufp_val<T>(1.0);
    acc *= make_ufp_val<T>(3.0);
    acc /= make_ufp_val<T>(5.0);
    if (static_cast<double>(acc) != 3.0) ++fails;
    *out_fails = fails;
}

}  // namespace

TEST(Ufp64OpsAndHostTest, PredicatesComparisonsConversionsOperators) {
    int host_fails_u = 0;
    int host_fails_p = 0;
    int host_fails_f = 0;
    check_ops_and_conversions<ufp64>(host_fails_u);
    check_ops_and_conversions<ufp64_native>(host_fails_p);
    check_ops_and_conversions<ufp64_fast>(host_fails_f);
    EXPECT_EQ(host_fails_u, 0);
    EXPECT_EQ(host_fails_p, 0);
    EXPECT_EQ(host_fails_f, 0);

    // Direct constructors.
    EXPECT_EQ(static_cast<double>(ufp64(3.25)), 3.25);
    EXPECT_EQ(static_cast<double>(ufp64(-7)), -7.0);
    EXPECT_EQ(static_cast<double>(ufp64(9u)), 9.0);
    EXPECT_EQ(static_cast<double>(ufp64(-123LL)), -123.0);
    EXPECT_EQ(static_cast<double>(ufp64(456ULL)), 456.0);
    EXPECT_EQ(static_cast<double>(ufp64(2.5f)), 2.5);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_fails = cuda::make_buffer<int>(stream, pool, 1, cuda::no_init);
    auto run_dev = [&](auto tag) {
        using T = decltype(tag);
        cuda::launch(
            stream,
            cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<32>),
            k_test_ops_and_arith<T>,
            d_fails.data()
        );
        int h = -1;
        cuda::copy_bytes(
            stream, cuda::std::span<const int>{d_fails.data(), 1}, cuda::std::span<int>{&h, 1}
        );
        stream.sync();
        return h;
    };
    EXPECT_EQ(run_dev(ufp64{}), 0);
    EXPECT_EQ(run_dev(ufp64_native{}), 0);
    EXPECT_EQ(run_dev(ufp64_fast{}), 0);
}

namespace {

__global__ void k_test_df64_tf72_ops(int* out_fails) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;
    int fails = 0;

    constexpr df64 dc = df64::from_const(1.5);
    df64 da{1.5};
    df64 db{2.25};
    double dref = ((1.5 + 2.25) * (2.25 - 1.5)) / 2.25;
    df64 dres = ((da + db) * (db - da)) / db;
    if (static_cast<double>(dc) != 1.5) ++fails;
    if (::fabs(static_cast<double>(dres) - dref) > 1e-13) ++fails;
    df64 dacc{4.0};
    dacc += df64{2.0};
    dacc -= df64{1.0};
    dacc *= df64{3.0};
    dacc /= df64{5.0};
    if (::fabs(static_cast<double>(dacc) - 3.0) > 1e-13) ++fails;
    if (static_cast<double>(+da) != 1.5 || static_cast<double>(-da) != -1.5) ++fails;

    tf72 ta{1.5};
    tf72 tb{2.25};
    double tref = (1.5 + 2.25) * (2.25 - 1.5);
    tf72 tres = (ta + tb) * (tb - ta);
    if (::fabs(static_cast<double>(tres) - tref) > 1e-15) ++fails;
    tf72 tacc{4.0};
    tacc += tf72{2.0};
    tacc -= tf72{1.0};
    tacc *= tf72{3.0};
    if (::fabs(static_cast<double>(tacc) - 15.0) > 1e-15) ++fails;
    if (static_cast<double>(+ta) != 1.5 || static_cast<double>(-ta) != -1.5) ++fails;

    *out_fails = fails;
}

}  // namespace

TEST(Df64Tf72OpsTest, ConstructorsCastsAndOperators) {
    constexpr df64 dc = df64::from_const(3.25);
    EXPECT_EQ(static_cast<double>(dc.hi) + static_cast<double>(dc.lo), 3.25);
    EXPECT_EQ((+dc).hi, dc.hi);
    EXPECT_EQ((-dc).hi, -dc.hi);
    constexpr tf72 tc{1.0f, 0.25f, 0.0f};
    EXPECT_EQ((+tc).x0, 1.0f);
    EXPECT_EQ((-tc).x0, -1.0f);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_fails = cuda::make_buffer<int>(stream, pool, 1, cuda::no_init);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<32>),
        k_test_df64_tf72_ops,
        d_fails.data()
    );
    int h = -1;
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{d_fails.data(), 1}, cuda::std::span<int>{&h, 1}
    );
    stream.sync();
    EXPECT_EQ(h, 0);
}

// ============================================================================
// Suite 6: C++20 Ergonomics (Host/Device Parity, Mixed Ops, Round, Warp, SoA)
// ============================================================================

namespace {

template <ufp64_like U>
__global__ void k_test_ergonomics_ops(uint32_t* out_fail_mask) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;
    uint32_t fail_mask = 0u;

    U x{3.0};
    if (static_cast<double>(x + 1.5) != 4.5) fail_mask |= 1u << 0;
    if (static_cast<double>(1.5 + x) != 4.5) fail_mask |= 1u << 1;
    if (static_cast<double>(x - 1) != 2.0) fail_mask |= 1u << 2;
    if (static_cast<double>(5 - x) != 2.0) fail_mask |= 1u << 3;
    if (static_cast<double>(x * 2.0f) != 6.0) fail_mask |= 1u << 4;
    if (static_cast<double>(2.0f * x) != 6.0) fail_mask |= 1u << 5;
    if (static_cast<double>(x / 2) != 1.5) fail_mask |= 1u << 6;
    if (static_cast<double>(6.0 / x) != 2.0) fail_mask |= 1u << 7;
    if (static_cast<double>(fma(x, 2.0, 1)) != 7.0) fail_mask |= 1u << 8;
    if (static_cast<double>(fma(2.0, x, 1.0f)) != 7.0) fail_mask |= 1u << 9;
    if (static_cast<double>(fma(2.0, 3.0, x)) != 9.0) fail_mask |= 1u << 10;

    U acc{4.0};
    acc += 2.0;
    acc -= 1;
    acc *= 3.0f;
    acc /= 5;
    if constexpr (detail::unpacked::is_exact_v<U>) {
        if (acc != 3.0 || 3.0 != acc || !(acc != 2.0) || !(2.0 != acc)) fail_mask |= 1u << 11;
        if (!(acc < 4.0) || !(2.0 < acc) || !(acc <= 3.0) || !(3.0 <= acc)) fail_mask |= 1u << 12;
        if (!(acc > 2.0) || !(4.0 > acc) || !(acc >= 3.0) || !(3.0 >= acc)) fail_mask |= 1u << 13;
        if (static_cast<double>(++acc) != 4.0) fail_mask |= 1u << 14;
        if (static_cast<double>(acc++) != 4.0 || acc != 5.0) fail_mask |= 1u << 15;
        if (static_cast<double>(--acc) != 4.0) fail_mask |= 1u << 16;
        if (static_cast<double>(acc--) != 4.0 || acc != 3.0) fail_mask |= 1u << 17;
    } else {
        // ufp64_fast division by non-power-of-2 retains extra-bit slack (rounds to 3.0).
        U exact3{3.0};
        if (static_cast<double>(acc) != 3.0 || exact3 != 3.0 || 3.0 != exact3 || !(exact3 != 2.0) ||
            !(2.0 != exact3)) {
            fail_mask |= 1u << 11;
        }
        if (!(exact3 < 4.0) || !(2.0 < exact3) || !(exact3 <= 3.0) || !(3.0 <= exact3)) {
            fail_mask |= 1u << 12;
        }
        if (!(exact3 > 2.0) || !(4.0 > exact3) || !(exact3 >= 3.0) || !(3.0 >= exact3)) {
            fail_mask |= 1u << 13;
        }
        if (static_cast<double>(++exact3) != 4.0) fail_mask |= 1u << 14;
        if (static_cast<double>(exact3++) != 4.0 || exact3 != 5.0) fail_mask |= 1u << 15;
        if (static_cast<double>(--exact3) != 4.0) fail_mask |= 1u << 16;
        if (static_cast<double>(exact3--) != 4.0 || exact3 != 3.0) fail_mask |= 1u << 17;
    }

    if (static_cast<double>(add_cancelling(U{1.0}, U{-1.0})) != 0.0) fail_mask |= 1u << 18;

    auto [s, c] = sincos(U{0.0});
    if (static_cast<double>(s) != 0.0 || static_cast<double>(c) != 1.0) fail_mask |= 1u << 19;

    if (static_cast<double>(sub(df64{5.0}, df64{2.25})) != 2.75) fail_mask |= 1u << 20;
    if (static_cast<double>(sub(tf72{5.0}, tf72{2.25})) != 2.75) fail_mask |= 1u << 21;

    bfp64::split_acc sa;
    if (sa.hi != 0LL || sa.mid != 0LL) fail_mask |= 1u << 22;
    tc::acc ta;
    if (ta.d0 != 0 || ta.d1 != 0 || ta.d2 != 0 || ta.d3 != 0) fail_mask |= 1u << 23;
    ozaki2::crt_acc oa;
    if (oa.s0 != 0.0f || oa.s1 != 0.0f || oa.s2 != 0.0f || oa.s3 != 0.0f || oa.s4 != 0.0f ||
        oa.s5 != 0.0f) {
        fail_mask |= 1u << 24;
    }

    auto sp = bfp64::split(0x00000003FFFFFFFFLL);
    if ((static_cast<int64_t>(sp.hi) << 32) + static_cast<int64_t>(sp.lo) != 0x00000003FFFFFFFFLL) {
        fail_mask |= 1u << 25;
    }
    if (sp.lo != -1 || sp.hi != 4) fail_mask |= 1u << 26;

    *out_fail_mask = fail_mask;
}

template <ufp64_like U>
__global__ void k_test_round_ops(
    const double* xs,
    const int* ns,
    double* out_ldexp,
    double* out_trunc,
    double* out_floor,
    double* out_ceil,
    int count
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= count) return;
    U u{xs[i]};
    out_ldexp[i] = static_cast<double>(ldexp(u, ns[i]));
    out_trunc[i] = static_cast<double>(trunc(u));
    out_floor[i] = static_cast<double>(floor(u));
    out_ceil[i] = static_cast<double>(ceil(u));
}

template <ufp64_like U>
__global__ void k_test_round_raw_max_mant(double* out_vals) {
    if (threadIdx.x != 0 || blockIdx.x != 0) return;
    U max_normal_m = U::from_raw(1LL << 61, 1021.0f);
    out_vals[0] = static_cast<double>(ldexp(max_normal_m, 1));
    out_vals[1] = static_cast<double>(ldexp(max_normal_m, 2));
    U two_pow_52 = U::from_raw(1LL << 61, 51.0f);
    out_vals[2] = static_cast<double>(floor(two_pow_52));
    out_vals[3] = static_cast<double>(ceil(two_pow_52));
    out_vals[4] = static_cast<double>(trunc(two_pow_52));
}

template <ufp64_like U>
__global__ void k_test_warp_and_soa(const double* in, double* out_soa, double* out_shfl) {
    __shared__ soa_array<U, 32> tile;
    int lane = static_cast<int>(threadIdx.x & 31);
    U v{in[lane]};
    tile.store(lane, v);
    __syncwarp();
    U loaded = tile.load(31 - lane);
    out_soa[lane] = static_cast<double>(loaded);

    U s_bcast = shfl_sync(0xFFFFFFFFu, v, (lane + 3) & 31);
    U s_down = shfl_down_sync(0xFFFFFFFFu, v, 5u);
    U s_up = shfl_up_sync(0xFFFFFFFFu, v, 5u);
    U s_xor = shfl_xor_sync(0xFFFFFFFFu, v, 1);
    out_shfl[lane] = static_cast<double>(s_bcast);
    out_shfl[32 + lane] = static_cast<double>(s_down);
    out_shfl[64 + lane] = static_cast<double>(s_up);
    out_shfl[96 + lane] = static_cast<double>(s_xor);
}

__global__ void k_test_warp_check_bool(const double* in, int* out_ok, int32_t* out_exp) {
    int warp_id = static_cast<int>((blockIdx.x * blockDim.x + threadIdx.x) >> 5);
    int lane = static_cast<int>(threadIdx.x & 31);
    auto res = bfp64::warp_check(in[warp_id * 32 + lane], 4);
    if (lane == 0) {
        out_ok[warp_id] = res ? 1 : 0;
        out_exp[warp_id] = res.exp;
    }
}

__global__ void k_dual_split_inc(int* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i < n) out[i] += 1;
}

template <bool UseUfp64, int TileSize>
__global__ void
k_dual_dyn_work(const double* a, const double* b, double* out, int* counts, int n, int* next_idx) {
    dual_pipe::for_each_tile(next_idx, n, TileSize, [&](int base) {
        const int i = base + static_cast<int>(threadIdx.x);
        if (i < n) {
            atomicAdd(&counts[i], 1);
            if constexpr (UseUfp64) {
                ufp64 ua{a[i]};
                ufp64 ub{b[i]};
                out[i] = static_cast<double>(fma(ua, ub, ua + ub));
            } else {
                out[i] = __fma_rn(a[i], b[i], __dadd_rn(a[i], b[i]));
            }
        }
    });
}

template <ufp64_like U>
void run_host_and_device_ergonomics() {
    // Host-side mixed arithmetic, comparisons, operators, and math.
    U x{3.0};
    EXPECT_EQ(static_cast<double>(x + 1.5), 4.5);
    EXPECT_EQ(static_cast<double>(1.5 + x), 4.5);
    EXPECT_EQ(static_cast<double>(x - 1), 2.0);
    EXPECT_EQ(static_cast<double>(5 - x), 2.0);
    EXPECT_EQ(static_cast<double>(x * 2.0f), 6.0);
    EXPECT_EQ(static_cast<double>(2.0f * x), 6.0);
    EXPECT_EQ(static_cast<double>(x / 2), 1.5);
    EXPECT_EQ(static_cast<double>(6.0 / x), 2.0);
    EXPECT_EQ(static_cast<double>(fma(x, 2.0, 1)), 7.0);
    EXPECT_EQ(static_cast<double>(fma(2.0, x, 1.0f)), 7.0);
    EXPECT_EQ(static_cast<double>(fma(2.0, 3.0, x)), 9.0);
    U acc{4.0};
    acc += 2.0;
    acc -= 1;
    acc *= 3.0f;
    acc /= 5;
    EXPECT_EQ(acc, 3.0);
    EXPECT_EQ(3.0, acc);
    EXPECT_NE(acc, 2.0);
    EXPECT_NE(2.0, acc);
    EXPECT_LT(acc, 4.0);
    EXPECT_LT(2.0, acc);
    EXPECT_LE(acc, 3.0);
    EXPECT_LE(3.0, acc);
    EXPECT_GT(acc, 2.0);
    EXPECT_GT(4.0, acc);
    EXPECT_GE(acc, 3.0);
    EXPECT_GE(3.0, acc);
    EXPECT_EQ(static_cast<double>(++acc), 4.0);
    EXPECT_EQ(static_cast<double>(acc++), 4.0);
    EXPECT_EQ(acc, 5.0);
    EXPECT_EQ(static_cast<double>(--acc), 4.0);
    EXPECT_EQ(static_cast<double>(acc--), 4.0);
    EXPECT_EQ(acc, 3.0);
    EXPECT_EQ(static_cast<double>(log(U{1.0})), 0.0);
    EXPECT_EQ(static_cast<double>(exp(U{0.0})), 1.0);
    auto [hs, hc] = sincos(U{0.0});
    EXPECT_EQ(static_cast<double>(hs), 0.0);
    EXPECT_EQ(static_cast<double>(hc), 1.0);
    EXPECT_EQ(static_cast<double>(sin(U{0.0})), 0.0);
    EXPECT_EQ(static_cast<double>(cos(U{0.0})), 1.0);
    EXPECT_EQ(static_cast<double>(sqrt(U{9.0})), 3.0);
    EXPECT_EQ(static_cast<double>(rsqrt(U{4.0})), 0.5);
    EXPECT_EQ(static_cast<double>(rcp(U{4.0})), 0.25);
    EXPECT_EQ(static_cast<double>(sqr(U{3.0})), 9.0);
    EXPECT_EQ(static_cast<double>(add_cancelling(U{1.0}, U{-1.0})), 0.0);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_fail_mask = cuda::make_buffer<uint32_t>(stream, pool, 1, cuda::no_init);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<32>),
        k_test_ergonomics_ops<U>,
        d_fail_mask.data()
    );
    uint32_t h_fail_mask = 0xFFFFFFFFu;
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{d_fail_mask.data(), 1},
        cuda::std::span<uint32_t>{&h_fail_mask, 1}
    );
    stream.sync();
    EXPECT_EQ(h_fail_mask, 0u) << "fail_mask=0x" << std::hex << h_fail_mask;
}

template <ufp64_like U>
void run_round_ops_suite(const std::vector<double>& h_xs, const std::vector<int>& h_ns) {
    const int count = static_cast<int>(h_xs.size());
    auto expect_bits = [](double got, double ref, const char* op, double x, int n) {
        if (std::isnan(ref)) {
            EXPECT_TRUE(std::isnan(got)) << op << " x=" << x << " n=" << n;
        } else {
            EXPECT_EQ(std::bit_cast<uint64_t>(got), std::bit_cast<uint64_t>(ref))
                << op << " x=" << x << " n=" << n << " got=" << got << " ref=" << ref;
        }
    };

    for (int i = 0; i < count; ++i) {
        U u{h_xs[i]};
        expect_bits(
            static_cast<double>(ldexp(u, h_ns[i])),
            std::ldexp(h_xs[i], h_ns[i]),
            "h_ldexp",
            h_xs[i],
            h_ns[i]
        );
        expect_bits(
            static_cast<double>(trunc(u)), std::trunc(h_xs[i]), "h_trunc", h_xs[i], h_ns[i]
        );
        expect_bits(
            static_cast<double>(floor(u)), std::floor(h_xs[i]), "h_floor", h_xs[i], h_ns[i]
        );
        expect_bits(static_cast<double>(ceil(u)), std::ceil(h_xs[i]), "h_ceil", h_xs[i], h_ns[i]);
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_xs = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_ns = cuda::make_buffer<int>(stream, pool, count, cuda::no_init);
    auto d_ld = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_tr = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_fl = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_ce = cuda::make_buffer<double>(stream, pool, count, cuda::no_init);
    auto d_raw = cuda::make_buffer<double>(stream, pool, 5, cuda::no_init);

    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_xs.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{d_xs.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int>{h_ns.data(), static_cast<size_t>(count)},
        cuda::std::span<int>{d_ns.data(), static_cast<size_t>(count)}
    );
    cuda::launch(
        stream,
        cuda::distribute<128>(count),
        k_test_round_ops<U>,
        d_xs.data(),
        d_ns.data(),
        d_ld.data(),
        d_tr.data(),
        d_fl.data(),
        d_ce.data(),
        count
    );
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<1>),
        k_test_round_raw_max_mant<U>,
        d_raw.data()
    );

    std::vector<double> h_ld(count), h_tr(count), h_fl(count), h_ce(count), h_raw(5);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_ld.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{h_ld.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_tr.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{h_tr.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_fl.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{h_fl.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_ce.data(), static_cast<size_t>(count)},
        cuda::std::span<double>{h_ce.data(), static_cast<size_t>(count)}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_raw.data(), 5},
        cuda::std::span<double>{h_raw.data(), 5}
    );
    stream.sync();

    for (int i = 0; i < count; ++i) {
        expect_bits(h_ld[i], std::ldexp(h_xs[i], h_ns[i]), "d_ldexp", h_xs[i], h_ns[i]);
        expect_bits(h_tr[i], std::trunc(h_xs[i]), "d_trunc", h_xs[i], h_ns[i]);
        expect_bits(h_fl[i], std::floor(h_xs[i]), "d_floor", h_xs[i], h_ns[i]);
        expect_bits(h_ce[i], std::ceil(h_xs[i]), "d_ceil", h_xs[i], h_ns[i]);
    }
    if constexpr (detail::unpacked::is_exact_v<U>) {
        EXPECT_EQ(h_raw[0], std::ldexp(1.0, 1023));
        EXPECT_TRUE(std::isinf(h_raw[1]) && h_raw[1] > 0.0);
        EXPECT_EQ(h_raw[2], std::ldexp(1.0, 52));
        EXPECT_EQ(h_raw[3], std::ldexp(1.0, 52));
        EXPECT_EQ(h_raw[4], std::ldexp(1.0, 52));
    }
}

template <ufp64_like U>
void run_warp_and_soa_suite() {
    std::array<double, 32> h_in{};
    h_in[0] = 0.0;
    h_in[1] = -0.0;
    h_in[2] = std::numeric_limits<double>::infinity();
    h_in[3] = -std::numeric_limits<double>::infinity();
    h_in[4] = std::numeric_limits<double>::quiet_NaN();
    h_in[5] = std::numeric_limits<double>::denorm_min();
    h_in[6] = -std::numeric_limits<double>::denorm_min();
    h_in[7] = std::numeric_limits<double>::min();
    h_in[8] = std::numeric_limits<double>::max();
    h_in[9] = std::numeric_limits<double>::lowest();
    for (int i = 10; i < 32; ++i) h_in[i] = std::ldexp(static_cast<double>(i - 20) + 0.375, i - 16);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<double>(stream, pool, 32, cuda::no_init);
    auto d_soa = cuda::make_buffer<double>(stream, pool, 32, cuda::no_init);
    auto d_shfl = cuda::make_buffer<double>(stream, pool, 128, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), 32},
        cuda::std::span<double>{d_in.data(), 32}
    );
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<32>),
        k_test_warp_and_soa<U>,
        d_in.data(),
        d_soa.data(),
        d_shfl.data()
    );

    std::array<double, 32> h_soa{};
    std::array<double, 128> h_shfl{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_soa.data(), 32},
        cuda::std::span<double>{h_soa.data(), 32}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_shfl.data(), 128},
        cuda::std::span<double>{h_shfl.data(), 128}
    );
    stream.sync();

    auto check = [](double got, double ref, const char* tag, int lane) {
        if (std::isnan(ref)) {
            EXPECT_TRUE(std::isnan(got)) << tag << " lane=" << lane;
        } else {
            EXPECT_EQ(std::bit_cast<uint64_t>(got), std::bit_cast<uint64_t>(ref))
                << tag << " lane=" << lane;
        }
    };
    for (int lane = 0; lane < 32; ++lane) {
        check(h_soa[lane], h_in[31 - lane], "soa", lane);
        check(h_shfl[lane], h_in[(lane + 3) & 31], "shfl_sync", lane);
        check(h_shfl[32 + lane], h_in[(lane + 5 < 32) ? (lane + 5) : lane], "shfl_down", lane);
        check(h_shfl[64 + lane], h_in[(lane >= 5) ? (lane - 5) : lane], "shfl_up", lane);
        check(h_shfl[96 + lane], h_in[lane ^ 1], "shfl_xor", lane);
    }
}

}  // namespace

TEST(ErgonomicsTest, HostAndDeviceMixedOpsMathAndDefaultAcc) {
    run_host_and_device_ergonomics<ufp64>();
    run_host_and_device_ergonomics<ufp64_native>();
    run_host_and_device_ergonomics<ufp64_fast>();

    // Host df64 / tf72 arithmetic including sub() and log_fast().
    df64 da{1.5}, db{2.25};
    EXPECT_NEAR(static_cast<double>(sub(db, da)), 0.75, 1e-13);
    EXPECT_NEAR(static_cast<double>(((da + db) * (db - da)) / db), 1.25, 1e-13);
    EXPECT_NEAR(static_cast<double>(fma(da, db, df64{1.0})), 4.375, 1e-13);
    EXPECT_NEAR(static_cast<double>(sqrt(df64{9.0})), 3.0, 1e-13);
    EXPECT_NEAR(static_cast<double>(rsqrt(df64{4.0})), 0.5, 1e-13);
    EXPECT_NEAR(static_cast<double>(log_fast(df64{std::exp(1.25)})), 1.25, 1e-13);

    tf72 ta{1.5}, tb{2.25};
    EXPECT_NEAR(static_cast<double>(sub(tb, ta)), 0.75, 1e-15);
    EXPECT_NEAR(static_cast<double>((ta + tb) * (tb - ta)), 2.8125, 1e-15);
    EXPECT_NEAR(static_cast<double>(fma(ta, tb, tf72{1.0})), 4.375, 1e-15);
    EXPECT_NEAR(static_cast<double>(mul_anchored(ta, tb)), 3.375, 1e-15);
}

TEST(ErgonomicsTest, LdexpFloorCeilTruncBitExact) {
    std::vector<double> vals = {
        0.0,
        -0.0,
        std::numeric_limits<double>::infinity(),
        -std::numeric_limits<double>::infinity(),
        std::numeric_limits<double>::quiet_NaN(),
        std::numeric_limits<double>::denorm_min(),
        -std::numeric_limits<double>::denorm_min(),
        std::numeric_limits<double>::min(),
        -std::numeric_limits<double>::min(),
        std::numeric_limits<double>::max(),
        std::numeric_limits<double>::lowest(),
        0.5,
        -0.5,
        1.0,
        -1.0,
        1.5,
        -1.5,
        std::nextafter(1.0, 0.0),
        std::nextafter(-1.0, 0.0),
        std::ldexp(1.0, 52) - 0.5,
        -(std::ldexp(1.0, 52) - 0.5),
        std::ldexp(1.0, 52) + 0.5,
        std::ldexp(1.0, 52),
        -std::ldexp(1.0, 52),
    };
    const std::array<int, 13> shifts = {
        INT32_MIN,
        -4097,
        -1075,
        -1074,
        -1023,
        -1,
        0,
        1,
        52,
        1023,
        1024,
        4097,
        INT32_MAX,
    };

    std::vector<double> h_xs;
    std::vector<int> h_ns;
    for (double v : vals) {
        for (int n : shifts) {
            h_xs.push_back(v);
            h_ns.push_back(n);
        }
    }
    std::mt19937_64 rng(0xE4601234ULL);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < 256; ++i) {
        uint64_t bits = rng();
        auto v = std::bit_cast<double>(bits);
        int n = static_cast<int>(rng() % 2401u) - 1200;
        h_xs.push_back(v);
        h_ns.push_back(n);
    }

    run_round_ops_suite<ufp64>(h_xs, h_ns);
    run_round_ops_suite<ufp64_native>(h_xs, h_ns);
    run_round_ops_suite<ufp64_fast>(h_xs, h_ns);
}

TEST(ErgonomicsTest, WarpShufflesSoaArrayCheckBoolAndZeroCounterRunner) {
    run_warp_and_soa_suite<ufp64>();
    run_warp_and_soa_suite<ufp64_native>();

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    std::array<double, 64> h_in{};
    for (int i = 0; i < 32; ++i) {
        h_in[i] = std::ldexp(1.0, (i & 3));
        h_in[32 + i] = std::ldexp(1.0, 0);
    }
    h_in[32 + 17] = std::ldexp(1.0, 10);
    auto d_in = cuda::make_buffer<double>(stream, pool, 64, cuda::no_init);
    auto d_ok = cuda::make_buffer<int>(stream, pool, 2, cuda::no_init);
    auto d_exp = cuda::make_buffer<int32_t>(stream, pool, 2, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_in.data(), 64},
        cuda::std::span<double>{d_in.data(), 64}
    );
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<64>),
        k_test_warp_check_bool,
        d_in.data(),
        d_ok.data(),
        d_exp.data()
    );
    std::array<int, 2> h_ok{};
    std::array<int32_t, 2> h_exp{};
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{d_ok.data(), 2}, cuda::std::span<int>{h_ok.data(), 2}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int32_t>{d_exp.data(), 2},
        cuda::std::span<int32_t>{h_exp.data(), 2}
    );
    stream.sync();
    EXPECT_EQ(h_ok[0], 1);
    EXPECT_EQ(h_exp[0], 3);
    EXPECT_EQ(h_ok[1], 0);
    EXPECT_EQ(h_exp[1], 10);

    dual_pipe::runner runner(dev);
    EXPECT_EQ(runner.counter_ptr(), nullptr);
    auto d_vals = cuda::make_buffer<int>(stream, pool, 64, cuda::no_init);
    cuda::fill_bytes(stream, cuda::std::span<int>{d_vals.data(), 64}, 0);
    runner.launch_split(
        stream,
        [&](cuda::stream_ref aux) {
            cuda::launch(aux, cuda::distribute<32>(32), k_dual_split_inc, d_vals.data(), 32);
        },
        [&](cuda::stream_ref main_s) {
            cuda::launch(
                main_s, cuda::distribute<32>(32), k_dual_split_inc, d_vals.data() + 32, 32
            );
        }
    );
    std::array<int, 64> h_vals{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const int>{d_vals.data(), 64},
        cuda::std::span<int>{h_vals.data(), 64}
    );
    stream.sync();
    for (int v : h_vals) EXPECT_EQ(v, 1);
}

TEST(DualPipeDynamic, WorkStealingCoverageAndReset) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    dual_pipe::runner runner(dev);
    EXPECT_EQ(runner.counter_ptr(), nullptr);

    auto run_case = [&](int total, int tile_size) {
        const auto buf_n = static_cast<std::size_t>(std::max(total, 1));
        std::vector<double> ha(buf_n), hb(buf_n), h_ref(buf_n);
        for (int i = 0; i < total; ++i) {
            ha[static_cast<std::size_t>(i)] = 1.0 + static_cast<double>(i) * 0.003125;
            hb[static_cast<std::size_t>(i)] = -2.5 + static_cast<double>(i) * 0.001953125;
            h_ref[static_cast<std::size_t>(i)] = std::fma(
                ha[static_cast<std::size_t>(i)],
                hb[static_cast<std::size_t>(i)],
                ha[static_cast<std::size_t>(i)] + hb[static_cast<std::size_t>(i)]
            );
        }
        auto da = cuda::make_buffer<double>(stream, pool, buf_n, cuda::no_init);
        auto db = cuda::make_buffer<double>(stream, pool, buf_n, cuda::no_init);
        auto d_out = cuda::make_buffer<double>(stream, pool, buf_n, cuda::no_init);
        auto d_counts = cuda::make_buffer<int>(
            stream, pool, static_cast<std::size_t>(total) + 1, cuda::no_init
        );
        cuda::fill_bytes(
            stream, cuda::std::span<int>{d_counts.data(), static_cast<std::size_t>(total) + 1}, 0
        );
        if (total > 0) {
            cuda::copy_bytes(
                stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), buf_n}
            );
            cuda::copy_bytes(
                stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), buf_n}
            );
        }
        auto launch_pair = [&](auto k_nat, auto k_emu, int block) {
            const int nat_max = runner.max_blocks_per_sm(k_nat, block);
            const int emu_max = runner.max_blocks_per_sm(k_emu, block);
            EXPECT_GT(nat_max, 0);
            EXPECT_GT(emu_max, 0);
            runner.launch_dynamic(
                stream,
                [&](cuda::stream_ref aux, int* ctr) {
                    cuda::launch(
                        aux,
                        cuda::make_config(cuda::grid_dims(2), cuda::block_dims(block)),
                        k_nat,
                        da.data(),
                        db.data(),
                        d_out.data(),
                        d_counts.data(),
                        total,
                        ctr
                    );
                },
                [&](cuda::stream_ref main_s, int* ctr) {
                    cuda::launch(
                        main_s,
                        cuda::make_config(cuda::grid_dims(4), cuda::block_dims(block)),
                        k_emu,
                        da.data(),
                        db.data(),
                        d_out.data(),
                        d_counts.data(),
                        total,
                        ctr
                    );
                }
            );
        };
        if (tile_size == 128) {
            launch_pair(k_dual_dyn_work<false, 128>, k_dual_dyn_work<true, 128>, 128);
        } else {
            launch_pair(k_dual_dyn_work<false, 64>, k_dual_dyn_work<true, 64>, 64);
        }

        std::vector<int> h_counts(static_cast<std::size_t>(total) + 1);
        std::vector<double> h_out(buf_n);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const int>{d_counts.data(), h_counts.size()},
            cuda::std::span<int>{h_counts}
        );
        if (total > 0) {
            cuda::copy_bytes(
                stream,
                cuda::std::span<const double>{d_out.data(), buf_n},
                cuda::std::span<double>{h_out}
            );
        }
        stream.sync();
        for (int i = 0; i < total; ++i) {
            EXPECT_EQ(h_counts[static_cast<std::size_t>(i)], 1)
                << "total=" << total << " idx=" << i;
            EXPECT_EQ(
                std::bit_cast<uint64_t>(h_out[static_cast<std::size_t>(i)]),
                std::bit_cast<uint64_t>(h_ref[static_cast<std::size_t>(i)])
            ) << "total="
              << total << " idx=" << i;
        }
        EXPECT_EQ(h_counts[static_cast<std::size_t>(total)], 0) << "canary touched";
    };

    run_case(10007, 128);
    run_case(0, 64);
    run_case(1, 64);
    run_case(4099, 64);
}

__global__ void k_signed_zero_parity(double* out) {
    ufp64 nz{-0.0};
    ufp64 pz{0.0};
    ufp64 one{1.0};
    ufp64 three{3.0};
    ufp64 two{2.0};
    out[0] = static_cast<double>(expm1(nz));
    out[1] = static_cast<double>(log1p(nz));
    out[2] = static_cast<double>(tan(nz));
    out[3] = static_cast<double>(atan(nz));
    out[4] = static_cast<double>(atan2(nz, one));
    out[5] = static_cast<double>(cbrt(nz));
    out[6] = static_cast<double>(sinh(nz));
    out[7] = static_cast<double>(tanh(nz));
    out[8] = static_cast<double>(pow(nz, three));
    out[9] = static_cast<double>(pow(nz, two));
    out[10] = static_cast<double>(atan2(nz, -one));
    out[11] = static_cast<double>(atan2(pz, -one));
}

TEST(Ufp64MathEdgeCases, HostDeviceSignedZeroParity) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<double>(stream, pool, 12, cuda::no_init);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims<1>, cuda::block_dims<1>),
        k_signed_zero_parity,
        d_out.data()
    );
    std::array<double, 12> dev_out{};
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_out.data(), 12}, cuda::std::span<double>{dev_out}
    );
    stream.sync();

    ufp64 nz{-0.0};
    ufp64 pz{0.0};
    ufp64 one{1.0};
    ufp64 three{3.0};
    ufp64 two{2.0};
    std::array<double, 12> host_out = {
        static_cast<double>(expm1(nz)),
        static_cast<double>(log1p(nz)),
        static_cast<double>(tan(nz)),
        static_cast<double>(atan(nz)),
        static_cast<double>(atan2(nz, one)),
        static_cast<double>(cbrt(nz)),
        static_cast<double>(sinh(nz)),
        static_cast<double>(tanh(nz)),
        static_cast<double>(pow(nz, three)),
        static_cast<double>(pow(nz, two)),
        static_cast<double>(atan2(nz, -one)),
        static_cast<double>(atan2(pz, -one)),
    };
    for (std::size_t i = 0; i < 12; ++i) {
        EXPECT_EQ(std::bit_cast<uint64_t>(dev_out[i]), std::bit_cast<uint64_t>(host_out[i]))
            << "idx=" << i << " dev=" << dev_out[i] << " host=" << host_out[i];
    }
    EXPECT_TRUE(std::signbit(dev_out[0]));
    EXPECT_TRUE(std::signbit(dev_out[1]));
    EXPECT_TRUE(std::signbit(dev_out[2]));
    EXPECT_TRUE(std::signbit(dev_out[3]));
    EXPECT_TRUE(std::signbit(dev_out[4]));
    EXPECT_TRUE(std::signbit(dev_out[5]));
    EXPECT_TRUE(std::signbit(dev_out[6]));
    EXPECT_TRUE(std::signbit(dev_out[7]));
    EXPECT_TRUE(std::signbit(dev_out[8]));
    EXPECT_FALSE(std::signbit(dev_out[9]));
    EXPECT_TRUE(std::signbit(dev_out[10]));
    EXPECT_FALSE(std::signbit(dev_out[11]));
}

namespace {

struct DirectedOut {
    double v[18];
};

template <typename U>
__global__ void
k_test_directed_emu(const double* a, const double* b, const double* c, DirectedOut* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    U ua{a[i]};
    U ub{b[i]};
    U uc{c[i]};
    DirectedOut r{};
    r.v[0] = static_cast<double>(add_rz(ua, ub));
    r.v[1] = static_cast<double>(add_rd(ua, ub));
    r.v[2] = static_cast<double>(add_ru(ua, ub));
    r.v[3] = static_cast<double>(sub_rz(ua, ub));
    r.v[4] = static_cast<double>(sub_rd(ua, ub));
    r.v[5] = static_cast<double>(sub_ru(ua, ub));
    r.v[6] = static_cast<double>(mul_rz(ua, ub));
    r.v[7] = static_cast<double>(mul_rd(ua, ub));
    r.v[8] = static_cast<double>(mul_ru(ua, ub));
    r.v[9] = static_cast<double>(fma_rz(ua, ub, uc));
    r.v[10] = static_cast<double>(fma_rd(ua, ub, uc));
    r.v[11] = static_cast<double>(fma_ru(ua, ub, uc));
    r.v[12] = static_cast<double>(div_rz(ua, ub));
    r.v[13] = static_cast<double>(div_rd(ua, ub));
    r.v[14] = static_cast<double>(div_ru(ua, ub));
    r.v[15] = static_cast<double>(sqrt_rz(ua));
    r.v[16] = static_cast<double>(sqrt_rd(ua));
    r.v[17] = static_cast<double>(sqrt_ru(ua));
    out[i] = r;
}

__global__ void
k_test_directed_native(const double* a, const double* b, const double* c, DirectedOut* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double da = a[i];
    double db = b[i];
    double dc = c[i];
    DirectedOut r{};
    r.v[0] = __dadd_rz(da, db);
    r.v[1] = __dadd_rd(da, db);
    r.v[2] = __dadd_ru(da, db);
    r.v[3] = __dsub_rz(da, db);
    r.v[4] = __dsub_rd(da, db);
    r.v[5] = __dsub_ru(da, db);
    r.v[6] = __dmul_rz(da, db);
    r.v[7] = __dmul_rd(da, db);
    r.v[8] = __dmul_ru(da, db);
    r.v[9] = __fma_rz(da, db, dc);
    r.v[10] = __fma_rd(da, db, dc);
    r.v[11] = __fma_ru(da, db, dc);
    r.v[12] = __ddiv_rz(da, db);
    r.v[13] = __ddiv_rd(da, db);
    r.v[14] = __ddiv_ru(da, db);
    r.v[15] = __dsqrt_rz(da);
    r.v[16] = __dsqrt_rd(da);
    r.v[17] = __dsqrt_ru(da);
    out[i] = r;
}

struct CmathUtilOut {
    double v[11];
    long lr;
    long long llr;
    int fexp;
    int ilb;
    int rquo;
};

template <typename U>
__global__ void k_test_cmath_utils_emu(const double* a, const double* b, CmathUtilOut* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    U ua{a[i]};
    U ub{b[i]};
    CmathUtilOut r{};
    r.v[0] = static_cast<double>(fp64_emu::round(ua));
    r.v[1] = static_cast<double>(fp64_emu::rint(ua));
    r.v[2] = static_cast<double>(fp64_emu::nearbyint(ua));
    r.lr = fp64_emu::lround(ua);
    r.llr = fp64_emu::llround(ua);
    r.v[3] = static_cast<double>(fp64_emu::frexp(ua, &r.fexp));
    U ip{};
    r.v[4] = static_cast<double>(fp64_emu::modf(ua, &ip));
    r.v[5] = static_cast<double>(ip);
    r.ilb = fp64_emu::ilogb(ua);
    r.v[6] = static_cast<double>(fp64_emu::logb(ua));
    r.v[7] = static_cast<double>(fp64_emu::nextafter(ua, ub));
    r.v[8] = static_cast<double>(fp64_emu::fmod(ua, ub));
    r.v[9] = static_cast<double>(fp64_emu::remquo(ua, ub, &r.rquo));
    r.v[10] = static_cast<double>(fp64_emu::fdim(ua, ub));
    out[i] = r;
}

__global__ void
k_test_cmath_utils_native(const double* a, const double* b, CmathUtilOut* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double da = a[i];
    double db = b[i];
    CmathUtilOut r{};
    r.v[0] = ::round(da);
    r.v[1] = ::rint(da);
    r.v[2] = ::nearbyint(da);
    r.lr = ::lround(da);
    r.llr = ::llround(da);
    r.v[3] = ::frexp(da, &r.fexp);
    double ip = 0.0;
    r.v[4] = ::modf(da, &ip);
    r.v[5] = ip;
    r.ilb = ::ilogb(da);
    r.v[6] = ::logb(da);
    r.v[7] = ::nextafter(da, db);
    r.v[8] = ::fmod(da, db);
    r.v[9] = ::remquo(da, db, &r.rquo);
    r.v[10] = ::fdim(da, db);
    out[i] = r;
}

}  // namespace

TEST(Ufp64DirectedRounding, BitExactVsHardwareAllModes) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::vector<double> specials = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        -2.0,
        3.0,
        -3.0,
        4.0,
        9.0,
        2.25,
        0.5,
        -0.5,
        std::nextafter(1.0, 0.0),
        std::nextafter(1.0, 2.0),
        std::nextafter(-1.0, -2.0),
        std::nextafter(-1.0, 0.0),
        std::numeric_limits<double>::denorm_min(),
        -std::numeric_limits<double>::denorm_min(),
        std::numeric_limits<double>::min(),
        -std::numeric_limits<double>::min(),
        std::numeric_limits<double>::max(),
        -std::numeric_limits<double>::max(),
        1e308,
        -1e308,
        1e-308,
        -1e-308,
        std::numeric_limits<double>::infinity(),
        -std::numeric_limits<double>::infinity(),
        std::numeric_limits<double>::quiet_NaN(),
    };

    std::vector<double> ha, hb, hc;
    for (double x : specials) {
        for (double y : specials) {
            ha.push_back(x);
            hb.push_back(y);
            hc.push_back(-x);
            ha.push_back(x);
            hb.push_back(y);
            hc.push_back(0.0);
        }
    }
    std::mt19937_64 rng(0xD1EC7ED2026ULL);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < 16384; ++i) {
        auto rand_d = [&]() -> double {
            int cls = static_cast<int>(rng() % 6);
            if (cls == 0) {
                return std::ldexp(
                    static_cast<double>(static_cast<int64_t>(rng() & ((1ULL << 53) - 1))) *
                        (rng() & 1 ? -1.0 : 1.0),
                    static_cast<int>(rng() % 40) - 72
                );
            }
            if (cls == 1) {
                return std::bit_cast<double>(
                    (rng() & (1ULL << 63)) | ((rng() % 5 + 1) << 52) | (rng() & 0xFFFFFFFFFFFFFULL)
                );
            }
            if (cls == 2) {
                return std::bit_cast<double>(
                    (rng() & (1ULL << 63)) | ((2046ULL - (rng() % 5)) << 52) |
                    (rng() & 0xFFFFFFFFFFFFFULL)
                );
            }
            if (cls == 3) {
                return std::bit_cast<double>((rng() & (1ULL << 63)) | (rng() & 0xFFFFFFFFFFFFFULL));
            }
            double u = std::uniform_real_distribution<double>(-10.0, 10.0)(rng);
            return std::ldexp(u, static_cast<int>(rng() % 60) - 30);
        };
        double a = rand_d();
        double b = rand_d();
        double c = (i % 4 == 0) ? -(a * b) : rand_d();
        ha.push_back(a);
        hb.push_back(b);
        hc.push_back(c);
    }

    // Regression triples exercising directed FMA exact/borrowing boundaries and near-midpoint div.
    const double one_p_ulp = std::nextafter(1.0, 2.0);
    const auto tiny_sub = std::bit_cast<double>(0x0000000100000000ULL);  // 2^-1042
    const struct {
        double a, b, c;
    } extra_triples[] = {
        {one_p_ulp, one_p_ulp, -std::ldexp(1.0, -104)},
        {-one_p_ulp, one_p_ulp, std::ldexp(1.0, -104)},
        {one_p_ulp, one_p_ulp, -std::ldexp(1.0, -103)},
        {1.0, tiny_sub, -tiny_sub},
        {1.0, 2.0 * tiny_sub, -tiny_sub},
        {-1.0, 2.0 * tiny_sub, tiny_sub},
        {3.0, 5.0, 7.0},
        {-3.0, 5.0, -7.0},
        {1.5, 4.0, -6.0},
        {3.0, std::ldexp(1.0, -32), 1.0},
        {-3.0, std::ldexp(1.0, -32), -1.0},
        {1.0, 1.0, std::ldexp(1.0, -32)},
        {-1.0, 1.0, -std::ldexp(1.0, -32)},
        {1.0, 1.0, -std::ldexp(1.0, -32)},
        {std::ldexp(1.0, 20), 3.0, 1.0},
        {-std::ldexp(1.0, 20), 3.0, -1.0},
    };
    for (const auto& t : extra_triples) {
        ha.push_back(t.a);
        hb.push_back(t.b);
        hc.push_back(t.c);
    }

    // Modular-inverse near-midpoint division pairs: a / b within < 2^-45 ULP of a midpoint.
    constexpr uint64_t kMask54 = (1ULL << 54) - 1ULL;
    for (int i = 0; i < 512; ++i) {
        const uint64_t B = (1ULL << 52) | (rng() & ((1ULL << 52) - 1ULL)) | 1ULL;
        uint64_t inv = 1ULL;
        for (int s = 0; s < 5; ++s) {
            inv *= 2ULL - B * inv;
        }
        const uint64_t r = 1ULL + (rng() % 31ULL);
        const bool above = (i & 1) != 0;
        uint64_t Q = ((above ? (0ULL - r) : r) * inv) & kMask54;
        if (Q < (1ULL << 53)) Q += (1ULL << 53);
        const unsigned __int128 prod = static_cast<unsigned __int128>(Q) * B;
        const unsigned __int128 num = above ? (prod + r) : (prod - r);
        const auto A = static_cast<uint64_t>(num >> 54);
        const int ea = static_cast<int>(rng() % 200) - 100;
        const int eb = static_cast<int>(rng() % 200) - 100;
        const double sa = (i & 2) ? -1.0 : 1.0;
        const double sb = (i & 4) ? -1.0 : 1.0;
        ha.push_back(sa * std::ldexp(static_cast<double>(A), ea - 52));
        hb.push_back(sb * std::ldexp(static_cast<double>(B), eb - 52));
        hc.push_back(0.0);
    }

    const std::size_t n_sz = ha.size();
    const int n = static_cast<int>(n_sz);
    auto da = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto dc = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_ref = cuda::make_buffer<DirectedOut>(stream, pool, n_sz, cuda::no_init);
    auto d_ufp = cuda::make_buffer<DirectedOut>(stream, pool, n_sz, cuda::no_init);
    auto d_pure = cuda::make_buffer<DirectedOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hc}, cuda::std::span<double>{dc.data(), n_sz}
    );

    auto cfg = cuda::distribute<256>(n);
    cuda::launch(
        stream, cfg, k_test_directed_native, da.data(), db.data(), dc.data(), d_ref.data(), n
    );
    cuda::launch(
        stream, cfg, k_test_directed_emu<ufp64>, da.data(), db.data(), dc.data(), d_ufp.data(), n
    );
    cuda::launch(
        stream,
        cfg,
        k_test_directed_emu<ufp64_native>,
        da.data(),
        db.data(),
        dc.data(),
        d_pure.data(),
        n
    );

    std::vector<DirectedOut> h_ref(n_sz), h_ufp(n_sz), h_pure(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const DirectedOut>{d_ref.data(), n_sz},
        cuda::std::span<DirectedOut>{h_ref}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const DirectedOut>{d_ufp.data(), n_sz},
        cuda::std::span<DirectedOut>{h_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const DirectedOut>{d_pure.data(), n_sz},
        cuda::std::span<DirectedOut>{h_pure}
    );
    stream.sync();

    static constexpr const char* kOpNames[18] = {
        "add_rz",
        "add_rd",
        "add_ru",
        "sub_rz",
        "sub_rd",
        "sub_ru",
        "mul_rz",
        "mul_rd",
        "mul_ru",
        "fma_rz",
        "fma_rd",
        "fma_ru",
        "div_rz",
        "div_rd",
        "div_ru",
        "sqrt_rz",
        "sqrt_rd",
        "sqrt_ru",
    };
    for (int i = 0; i < n; ++i) {
        for (int op = 0; op < 18; ++op) {
            double ref = h_ref[i].v[op];
            for (int m = 0; m < 2; ++m) {
                double got = (m == 0) ? h_ufp[i].v[op] : h_pure[i].v[op];
                const char* mode = (m == 0) ? "ufp64" : "ufp64_pure";
                if (std::isnan(ref)) {
                    ASSERT_TRUE(std::isnan(got))
                        << mode << " " << kOpNames[op] << " i=" << i << " a=" << ha[i]
                        << " b=" << hb[i] << " c=" << hc[i];
                } else {
                    ASSERT_EQ(std::bit_cast<uint64_t>(got), std::bit_cast<uint64_t>(ref))
                        << mode << " " << kOpNames[op] << " i=" << i << " a=" << ha[i]
                        << " b=" << hb[i] << " c=" << hc[i] << " got=" << got << " ref=" << ref;
                }
            }
        }
    }

    // Host directed rounding sanity check.
    ufp64 h1{1.0};
    ufp64 h3{3.0};
    EXPECT_LT(static_cast<double>(div_rd(h1, h3)), static_cast<double>(div_ru(h1, h3)));
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(div_rz(h1, h3))),
        std::bit_cast<uint64_t>(static_cast<double>(div_rd(h1, h3)))
    );
    EXPECT_TRUE(std::signbit(static_cast<double>(sub_rd(h1, h1))));
    EXPECT_FALSE(std::signbit(static_cast<double>(sub_ru(h1, h1))));
}

TEST(Ufp64CmathUtilities, BitExactVsStdAllOps) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    const std::vector<double> vals = {
        0.0,
        -0.0,
        0.25,
        -0.25,
        0.5,
        -0.5,
        0.75,
        -0.75,
        1.0,
        -1.0,
        1.5,
        -1.5,
        2.5,
        -2.5,
        3.5,
        -3.5,
        42.125,
        -42.875,
        std::nextafter(0.5, 0.0),
        std::nextafter(0.5, 1.0),
        std::nextafter(-0.5, 0.0),
        std::nextafter(-0.5, -1.0),
        std::ldexp(1.0, 52) + 0.5,
        std::ldexp(1.0, 53),
        std::numeric_limits<double>::denorm_min(),
        -std::numeric_limits<double>::denorm_min(),
        std::numeric_limits<double>::min(),
        -std::numeric_limits<double>::min(),
        std::numeric_limits<double>::max(),
        -std::numeric_limits<double>::max(),
        std::numeric_limits<double>::infinity(),
        -std::numeric_limits<double>::infinity(),
        std::numeric_limits<double>::quiet_NaN(),
    };

    std::vector<double> ha, hb;
    for (double x : vals) {
        for (double y : vals) {
            ha.push_back(x);
            hb.push_back(y);
        }
    }
    std::mt19937_64 rng(0xC3A742026ULL);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < 4096; ++i) {
        double a = std::ldexp(
            std::uniform_real_distribution<double>(-100.0, 100.0)(rng),
            static_cast<int>(rng() % 80) - 40
        );
        double b = std::ldexp(
            std::uniform_real_distribution<double>(-100.0, 100.0)(rng),
            static_cast<int>(rng() % 80) - 40
        );
        ha.push_back(a);
        hb.push_back(b);
    }

    const std::size_t n_sz = ha.size();
    const int n = static_cast<int>(n_sz);
    auto da = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto db = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_ref = cuda::make_buffer<CmathUtilOut>(stream, pool, n_sz, cuda::no_init);
    auto d_ufp = cuda::make_buffer<CmathUtilOut>(stream, pool, n_sz, cuda::no_init);
    auto d_pure = cuda::make_buffer<CmathUtilOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ha}, cuda::std::span<double>{da.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hb}, cuda::std::span<double>{db.data(), n_sz}
    );

    auto cfg = cuda::distribute<256>(n);
    cuda::launch(stream, cfg, k_test_cmath_utils_native, da.data(), db.data(), d_ref.data(), n);
    cuda::launch(stream, cfg, k_test_cmath_utils_emu<ufp64>, da.data(), db.data(), d_ufp.data(), n);
    cuda::launch(
        stream, cfg, k_test_cmath_utils_emu<ufp64_native>, da.data(), db.data(), d_pure.data(), n
    );

    std::vector<CmathUtilOut> h_ref(n_sz), h_ufp(n_sz), h_pure(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CmathUtilOut>{d_ref.data(), n_sz},
        cuda::std::span<CmathUtilOut>{h_ref}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CmathUtilOut>{d_ufp.data(), n_sz},
        cuda::std::span<CmathUtilOut>{h_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CmathUtilOut>{d_pure.data(), n_sz},
        cuda::std::span<CmathUtilOut>{h_pure}
    );
    stream.sync();

    static constexpr const char* kNames[11] = {
        "round",
        "rint",
        "nearbyint",
        "frexp_m",
        "modf_f",
        "modf_i",
        "logb",
        "nextafter",
        "fmod",
        "remquo",
        "fdim",
    };
    for (int i = 0; i < n; ++i) {
        const auto& ref = h_ref[i];
        for (int m = 0; m < 2; ++m) {
            const auto& got = (m == 0) ? h_ufp[i] : h_pure[i];
            const char* mode = (m == 0) ? "ufp64" : "ufp64_pure";
            for (int op = 0; op < 11; ++op) {
                if (std::isnan(ref.v[op])) {
                    ASSERT_TRUE(std::isnan(got.v[op])) << mode << " " << kNames[op] << " i=" << i
                                                       << " a=" << ha[i] << " b=" << hb[i];
                } else {
                    ASSERT_EQ(
                        std::bit_cast<uint64_t>(got.v[op]), std::bit_cast<uint64_t>(ref.v[op])
                    ) << mode
                      << " " << kNames[op] << " i=" << i << " a=" << ha[i] << " b=" << hb[i]
                      << " got=" << got.v[op] << " ref=" << ref.v[op];
                }
            }
            if (std::isfinite(ha[i]) && std::abs(ha[i]) < 9e18) {
                ASSERT_EQ(got.lr, ref.lr) << mode << " lround a=" << ha[i];
                ASSERT_EQ(got.llr, ref.llr) << mode << " llround a=" << ha[i];
            }
            if (std::isfinite(ha[i])) {
                ASSERT_EQ(got.fexp, ref.fexp) << mode << " frexp_e a=" << ha[i];
            }
            ASSERT_EQ(got.ilb, ref.ilb) << mode << " ilogb a=" << ha[i];
            if (std::isfinite(ha[i]) && std::isfinite(hb[i]) && hb[i] != 0.0) {
                // C++ standard guarantees remquo sign and low 3 quotient bits match.
                ASSERT_EQ(got.rquo < 0, ref.rquo < 0)
                    << mode << " remquo sign a=" << ha[i] << " b=" << hb[i];
                ASSERT_EQ(std::abs(got.rquo) & 7, std::abs(ref.rquo) & 7)
                    << mode << " remquo low3 a=" << ha[i] << " b=" << hb[i] << " got=" << got.rquo
                    << " ref=" << ref.rquo;
            }
        }
    }
}

namespace {

template <ufp64_mode Mode>
__global__ void
k_test_atomics(const double* vals, double* out_sum, double* out_min, double* out_max, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double v = vals[i];
    atomic_add<Mode>(out_sum, v);
    atomic_min<Mode>(out_min, v);
    atomic_max<Mode>(out_max, v);
}

struct ComplexOut {
    double add_re, add_im;
    double sub_re, sub_im;
    double mul_re, mul_im;
    double div_re, div_im;
    double big_div_re, big_div_im;
    double abs_v, arg_v;
    double sqrt_re, sqrt_im;
    double exp_re, exp_im;
    double log_re, log_im;
    double sin_re, sin_im;
    double cos_re, cos_im;
    double lim_max;
    double lim_eps;
    int lim_ok;
};

template <typename U>
__global__ void k_test_complex_and_limits(
    const double* ar,
    const double* ai,
    const double* br,
    const double* bi,
    ComplexOut* out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    complex<U> a{U{ar[i]}, U{ai[i]}};
    complex<U> b{U{br[i]}, U{bi[i]}};
    complex<U> s = a + b;
    complex<U> d = a - b;
    complex<U> p = a * b;
    complex<U> q = a / b;
    // Overflow-safe Smith division at 1e300 scale
    const U scale{1e300};
    complex<U> big_a = a * scale;
    complex<U> big_b = b * scale;
    complex<U> big_q = big_a / big_b;
    complex<U> sq = sqrt(a);
    complex<U> ex = exp(a);
    complex<U> lg = log(a);
    complex<U> sn = sin(a);
    complex<U> cs = cos(a);
    ComplexOut r{};
    r.add_re = static_cast<double>(s.re);
    r.add_im = static_cast<double>(s.im);
    r.sub_re = static_cast<double>(d.re);
    r.sub_im = static_cast<double>(d.im);
    r.mul_re = static_cast<double>(p.re);
    r.mul_im = static_cast<double>(p.im);
    r.div_re = static_cast<double>(q.re);
    r.div_im = static_cast<double>(q.im);
    r.big_div_re = static_cast<double>(big_q.re);
    r.big_div_im = static_cast<double>(big_q.im);
    r.abs_v = static_cast<double>(abs(a));
    r.arg_v = static_cast<double>(arg(a));
    r.sqrt_re = static_cast<double>(sq.re);
    r.sqrt_im = static_cast<double>(sq.im);
    r.exp_re = static_cast<double>(ex.re);
    r.exp_im = static_cast<double>(ex.im);
    r.log_re = static_cast<double>(lg.re);
    r.log_im = static_cast<double>(lg.im);
    r.sin_re = static_cast<double>(sn.re);
    r.sin_im = static_cast<double>(sn.im);
    r.cos_re = static_cast<double>(cs.re);
    r.cos_im = static_cast<double>(cs.im);
    r.lim_max = static_cast<double>(cuda::std::numeric_limits<U>::max());
    r.lim_eps = static_cast<double>(cuda::std::numeric_limits<U>::epsilon());
    r.lim_ok =
        (cuda::std::numeric_limits<U>::is_specialized &&
         cuda::std::numeric_limits<U>::digits == 53 && cuda::std::numeric_limits<U>::is_iec559)
            ? 1
            : 0;
    out[i] = r;
}

}  // namespace

TEST(Ufp64EcosystemTest, AtomicsComplexAndCcclLimits) {
    static_assert(cuda::std::numeric_limits<ufp64>::is_specialized);
    static_assert(cuda::std::numeric_limits<ufp64_native>::is_iec559);
    static_assert(!cuda::std::numeric_limits<ufp64_fast>::is_iec559);
    static_assert(cuda::std::numeric_limits<ufp64>::digits == 53);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    // 1. Atomics test: exact integer-representable doubles so sum is order-independent.
    constexpr int n_atom = 4096;
    constexpr auto n_atom_sz = static_cast<std::size_t>(n_atom);
    std::vector<double> h_vals(n_atom_sz);
    double expected_sum = 0.0;
    double expected_min = 1e300;
    double expected_max = -1e300;
    for (int i = 0; i < n_atom; ++i) {
        auto v = static_cast<double>((i - 2000) * 0.25);
        h_vals[i] = v;
        expected_sum += v;
        expected_min = std::min(expected_min, v);
        expected_max = std::max(expected_max, v);
    }
    auto d_vals = cuda::make_buffer<double>(stream, pool, n_atom_sz, cuda::no_init);
    auto d_res = cuda::make_buffer<double>(stream, pool, 3, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{h_vals},
        cuda::std::span<double>{d_vals.data(), n_atom_sz}
    );
    for (int m = 0; m < 2; ++m) {
        std::array<double, 3> init = {0.0, 1e300, -1e300};
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{init}, cuda::std::span<double>{d_res.data(), 3}
        );
        if (m == 0) {
            cuda::launch(
                stream,
                cuda::distribute<256>(n_atom),
                k_test_atomics<ufp64_mode::pure>,
                d_vals.data(),
                d_res.data(),
                d_res.data() + 1,
                d_res.data() + 2,
                n_atom
            );
        } else {
            cuda::launch(
                stream,
                cuda::distribute<256>(n_atom),
                k_test_atomics<ufp64_mode::native_fallback>,
                d_vals.data(),
                d_res.data(),
                d_res.data() + 1,
                d_res.data() + 2,
                n_atom
            );
        }
        std::array<double, 3> h_res{};
        cuda::copy_bytes(
            stream, cuda::std::span<const double>{d_res.data(), 3}, cuda::std::span<double>{h_res}
        );
        stream.sync();
        EXPECT_EQ(std::bit_cast<uint64_t>(h_res[0]), std::bit_cast<uint64_t>(expected_sum));
        EXPECT_EQ(std::bit_cast<uint64_t>(h_res[1]), std::bit_cast<uint64_t>(expected_min));
        EXPECT_EQ(std::bit_cast<uint64_t>(h_res[2]), std::bit_cast<uint64_t>(expected_max));
    }

    // 2. Complex + cuda::std::numeric_limits test
    constexpr int n_c = 512;
    constexpr auto n_c_sz = static_cast<std::size_t>(n_c);
    std::vector<double> har(n_c_sz), hai(n_c_sz), hbr(n_c_sz), hbi(n_c_sz);
    std::mt19937_64 rng(0xC0391E2026ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-3.0, 3.0);
    for (int i = 0; i < n_c; ++i) {
        har[i] = u(rng);
        hai[i] = u(rng);
        hbr[i] = u(rng);
        hbi[i] = u(rng);
        if (std::hypot(hbr[i], hbi[i]) < 0.25) hbr[i] += 1.0;
        if (std::hypot(har[i], hai[i]) < 0.1) har[i] += 0.5;
    }
    auto dar = cuda::make_buffer<double>(stream, pool, n_c_sz, cuda::no_init);
    auto dai = cuda::make_buffer<double>(stream, pool, n_c_sz, cuda::no_init);
    auto dbr = cuda::make_buffer<double>(stream, pool, n_c_sz, cuda::no_init);
    auto dbi = cuda::make_buffer<double>(stream, pool, n_c_sz, cuda::no_init);
    auto d_out = cuda::make_buffer<ComplexOut>(stream, pool, n_c_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{har}, cuda::std::span<double>{dar.data(), n_c_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hai}, cuda::std::span<double>{dai.data(), n_c_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hbr}, cuda::std::span<double>{dbr.data(), n_c_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hbi}, cuda::std::span<double>{dbi.data(), n_c_sz}
    );

    cuda::launch(
        stream,
        cuda::distribute<256>(n_c),
        k_test_complex_and_limits<ufp64>,
        dar.data(),
        dai.data(),
        dbr.data(),
        dbi.data(),
        d_out.data(),
        n_c
    );
    std::vector<ComplexOut> h_out(n_c_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ComplexOut>{d_out.data(), n_c_sz},
        cuda::std::span<ComplexOut>{h_out}
    );
    stream.sync();

    for (int i = 0; i < n_c; ++i) {
        std::complex<double> a(har[i], hai[i]);
        std::complex<double> b(hbr[i], hbi[i]);
        auto check_c =
            [&](double gr, double gi, std::complex<double> ref, double rel_tol, const char* nm) {
                double err = std::hypot(gr - ref.real(), gi - ref.imag());
                double scale = std::max(std::abs(ref), 1e-15);
                ASSERT_LE(err / scale, rel_tol) << nm << " i=" << i;
            };
        const auto& g = h_out[i];
        check_c(g.add_re, g.add_im, a + b, 1e-15, "add");
        check_c(g.sub_re, g.sub_im, a - b, 1e-15, "sub");
        check_c(g.mul_re, g.mul_im, a * b, 1e-15, "mul");
        check_c(g.div_re, g.div_im, a / b, 1e-14, "div");
        check_c(g.big_div_re, g.big_div_im, a / b, 1e-14, "big_div");
        EXPECT_LE(double_ulp_diff(g.abs_v, std::abs(a)), 1ULL);
        EXPECT_LE(double_ulp_diff(g.arg_v, std::arg(a)), 1ULL);
        check_c(g.sqrt_re, g.sqrt_im, std::sqrt(a), 1e-14, "sqrt");
        check_c(g.exp_re, g.exp_im, std::exp(a), 1e-14, "exp");
        check_c(g.log_re, g.log_im, std::log(a), 1e-14, "log");
        check_c(g.sin_re, g.sin_im, std::sin(a), 1e-14, "sin");
        check_c(g.cos_re, g.cos_im, std::cos(a), 1e-14, "cos");
        EXPECT_EQ(g.lim_ok, 1);
        EXPECT_EQ(
            std::bit_cast<uint64_t>(g.lim_max),
            std::bit_cast<uint64_t>(std::numeric_limits<double>::max())
        );
        EXPECT_EQ(
            std::bit_cast<uint64_t>(g.lim_eps),
            std::bit_cast<uint64_t>(std::numeric_limits<double>::epsilon())
        );
    }
}

namespace {

struct Cuda135HelperOut {
    int fails;
    double n3_big;
    double n4_small;
    double rn3_exact;
    double rn4_exact;
    double norm5;
    double rnorm5;
    long lr_tie_even;
    long lr_tie_odd;
    long long llr_big;
};

__host__ __device__ void eval_cuda135_helpers(Cuda135HelperOut& out) noexcept {
    int fails = 0;
    auto check = [&](bool ok) {
        if (!ok) ++fails;
    };

    const ufp64 pzero(0.0);
    const ufp64 nzero(-0.0);
    const ufp64 subn(0x1p-1050);
    const ufp64 one(1.0);
    const ufp64 pinf(INFINITY);
    const ufp64 qnan = fp64_emu::nan("");

    check(isnan(qnan));
    check(
        !isnormal(pzero) && !isnormal(nzero) && !isnormal(subn) && !isnormal(pinf) &&
        !isnormal(qnan) && isnormal(one)
    );
    check(fpclassify(pzero) == FP_ZERO && fpclassify(nzero) == FP_ZERO);
    check(fpclassify(subn) == FP_SUBNORMAL);
    check(fpclassify(one) == FP_NORMAL);
    check(fpclassify(pinf) == FP_INFINITE);
    check(fpclassify(qnan) == FP_NAN);

    check(static_cast<double>(min(ufp64(2.0), ufp64(-3.0))) == -3.0);
    check(static_cast<double>(max(ufp64(2.0), ufp64(-3.0))) == 2.0);
    check(static_cast<double>(min(qnan, one)) == 1.0);
    check(static_cast<double>(max(one, qnan)) == 1.0);
    check(static_cast<double>(scalbln(ufp64(1.5), 10L)) == 1536.0);
    check(static_cast<double>(scalbln(ufp64(1.0), -1074L)) == 0x1p-1074);

    out.lr_tie_even = lrint(ufp64(2.5));
    out.lr_tie_odd = lrint(ufp64(3.5));
    out.llr_big = llrint(ufp64(-1099511627776.5));
    check(out.lr_tie_even == 2L && out.lr_tie_odd == 4L);
    check(out.llr_big == -1099511627776LL);

    // Overflow/underflow-safe exact 3D/4D/N-D norms.
    out.n3_big = static_cast<double>(norm3d(ufp64(3e200), ufp64(4e200), ufp64(12e200)));
    out.n4_small =
        static_cast<double>(norm4d(ufp64(1e-200), ufp64(2e-200), ufp64(2e-200), ufp64(4e-200)));
    out.rn3_exact = static_cast<double>(rnorm3d(ufp64(3.0), ufp64(4.0), ufp64(12.0)));
    out.rn4_exact = static_cast<double>(rnorm4d(ufp64(1.0), ufp64(2.0), ufp64(2.0), ufp64(4.0)));
    ufp64 vec[5] = {ufp64(1.0), ufp64(2.0), ufp64(2.0), ufp64(4.0), ufp64(0.0)};
    out.norm5 = static_cast<double>(norm(5, vec));
    out.rnorm5 = static_cast<double>(rnorm(5, vec));
    out.fails = fails;
}

__global__ void k_test_cuda135_helpers(Cuda135HelperOut* out) {
    if (blockIdx.x == 0 && threadIdx.x == 0) {
        eval_cuda135_helpers(*out);
    }
}

}  // namespace

TEST(EdgeCasesOps, Cuda135HelpersAndNorms) {
    Cuda135HelperOut host_out{};
    eval_cuda135_helpers(host_out);
    EXPECT_EQ(host_out.fails, 0);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_out = cuda::make_buffer<Cuda135HelperOut>(stream, pool, 1, cuda::no_init);
    cuda::launch(
        stream,
        cuda::make_config(cuda::grid_dims(1), cuda::block_dims<1>()),
        k_test_cuda135_helpers,
        d_out.data()
    );
    Cuda135HelperOut gpu_out{};
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Cuda135HelperOut>{d_out.data(), 1},
        cuda::std::span<Cuda135HelperOut>{&gpu_out, 1}
    );
    stream.sync();

    EXPECT_EQ(gpu_out.fails, 0);
    EXPECT_EQ(std::bit_cast<uint64_t>(gpu_out.n3_big), std::bit_cast<uint64_t>(host_out.n3_big));
    EXPECT_EQ(std::bit_cast<uint64_t>(gpu_out.n3_big), std::bit_cast<uint64_t>(13e200));
    EXPECT_EQ(
        std::bit_cast<uint64_t>(gpu_out.n4_small), std::bit_cast<uint64_t>(host_out.n4_small)
    );
    EXPECT_EQ(std::bit_cast<uint64_t>(gpu_out.n4_small), std::bit_cast<uint64_t>(5e-200));
    EXPECT_EQ(
        std::bit_cast<uint64_t>(gpu_out.rn3_exact), std::bit_cast<uint64_t>(host_out.rn3_exact)
    );
    EXPECT_EQ(std::bit_cast<uint64_t>(gpu_out.rn3_exact), std::bit_cast<uint64_t>(1.0 / 13.0));
    EXPECT_EQ(
        std::bit_cast<uint64_t>(gpu_out.rn4_exact), std::bit_cast<uint64_t>(host_out.rn4_exact)
    );
    EXPECT_EQ(std::bit_cast<uint64_t>(gpu_out.rn4_exact), std::bit_cast<uint64_t>(0.2));
    EXPECT_EQ(std::bit_cast<uint64_t>(gpu_out.norm5), std::bit_cast<uint64_t>(5.0));
    EXPECT_EQ(std::bit_cast<uint64_t>(gpu_out.rnorm5), std::bit_cast<uint64_t>(0.2));
}
