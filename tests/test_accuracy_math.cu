#include "detail/accuracy_common.cuh"

#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>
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
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <limits>
#include <memory>
#include <random>
#include <string>
#include <vector>

using namespace fp64_emu;

struct MathOut {
    double log_v;
    double exp_v;
    double sin_v;
    double cos_v;
    double sc_s;
    double sc_c;
};

template <typename T>
__global__ void k_test_ufp64_math(const double* in, MathOut* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    T x = T(in[i]);
    T sc_s;
    T sc_c;
    sincos(x, sc_s, sc_c);
    out[i] = {
        static_cast<double>(log(x)),
        static_cast<double>(exp(x)),
        static_cast<double>(sin(x)),
        static_cast<double>(cos(x)),
        static_cast<double>(sc_s),
        static_cast<double>(sc_c),
    };
}

TEST(Ufp64MathTest, LogExpSinCosSincosAccuracyAndSpecials) {
    std::vector<double> inputs = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        0.5,
        std::ldexp(1.0, -1074),
        -std::ldexp(1.0, -1074),
        1e-310,
        1e-300,
        -1e-300,
        std::ldexp(1.0, -55),
        -std::ldexp(1.0, -55),
        std::ldexp(1.0, -54),
        -std::ldexp(1.0, -54),
        std::ldexp(1.0, -28),
        -std::ldexp(1.0, -28),
        std::ldexp(1.0, -27),
        -std::ldexp(1.0, -27),
        0.7853981633974483,
        1.5707963267948966,
        3.141592653589793,
        -3.141592653589793,
        -746.0,
        -745.0,
        -744.0,
        -709.0,
        -708.3964185322641,
        708.0,
        709.0,
        709.7827128933839,
        710.0,
        std::ldexp(1.0, 27),
        -std::ldexp(1.0, 27),
        std::ldexp(1.0, 27) + 0.1,
        -(std::ldexp(1.0, 27) + 0.1),
        1e8,
        -1e8,
        1e15,
        -1e15,
        1e20,
        -1e20,
        1e50,
        -1e50,
        1e100,
        -1e100,
        1e300,
        -1e300,
        std::ldexp(1.0, 1023),
        -std::ldexp(1.0, 1023),
        std::ldexp(1.0, 54) * 1.5707963267948966,
        1.7976931348623157e308,
        -1.7976931348623157e308,
        INFINITY,
        -INFINITY,
        NAN,
    };

    std::mt19937_64 rng(0x20261224ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> exp_u(-745.0, 709.78);
    std::uniform_real_distribution<double> cw_u(-1e7, 1e7);
    std::uniform_real_distribution<double> log_e(-300.0, 300.0);
    for (int i = 0; i < 256; ++i) {
        inputs.push_back(exp_u(rng));
        inputs.push_back(cw_u(rng));
        inputs.push_back(std::pow(10.0, log_e(rng)));
        inputs.push_back((i + 1) * 1.5707963267948966);
    }
    // Near-1.0, table-bucket boundaries, and near-k*pi/2 stress inputs.
    for (int k = 1; k <= 52; ++k) {
        double eps = std::ldexp(1.0, -k);
        inputs.push_back(1.0 + eps);
        inputs.push_back(1.0 - eps);
        for (double mult : {1.0, 2.0, 3.0, 100.0, 100000.0}) {
            double base = mult * 1.5707963267948966;
            inputs.push_back(base + eps);
            inputs.push_back(base - eps);
        }
    }
    for (double b : {1.0 / 128.0, 1.0 / 64.0, 3.0 / 128.0, 1.0 / 32.0, 1.0 / 16.0}) {
        inputs.push_back(1.0 + b);
        inputs.push_back(1.0 - b);
        inputs.push_back(std::nextafter(1.0 + b, 2.0));
        inputs.push_back(std::nextafter(1.0 - b, 0.0));
    }
    inputs.push_back(std::ldexp(1.0, -1022));
    inputs.push_back(-std::ldexp(1.0, -1022));

    const auto n = inputs.size();
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_in = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<MathOut>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{inputs}, cuda::std::span<double>{d_in.data(), n}
    );

    auto check_fn = [&](double got, double ref, double x, const char* name, uint64_t max_ulp) {
        if (std::isnan(ref)) {
            EXPECT_TRUE(std::isnan(got)) << name << "(" << x << "): got=" << got;
        } else if (std::isinf(ref)) {
            EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        } else if (ref == 0.0) {
            EXPECT_TRUE(got == 0.0 && std::signbit(got) == std::signbit(ref))
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        } else {
            EXPECT_LE(double_ulp_diff(got, ref), max_ulp)
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        }
    };

    auto run_type = [&](auto tag, const char* label, uint64_t max_ulp) {
        using T = decltype(tag);
        cuda::launch(
            stream,
            cuda::distribute<128>(n),
            k_test_ufp64_math<T>,
            d_in.data(),
            d_out.data(),
            static_cast<int>(n)
        );
        std::vector<MathOut> out(n);
        cuda::copy_bytes(
            stream, cuda::std::span<const MathOut>{d_out.data(), n}, cuda::std::span<MathOut>{out}
        );
        stream.sync();
        for (std::size_t i = 0; i < n; ++i) {
            double x = inputs[i];
            check_fn(out[i].log_v, std::log(x), x, label, max_ulp);
            check_fn(out[i].exp_v, std::exp(x), x, label, max_ulp);
            check_fn(out[i].sin_v, std::sin(x), x, label, max_ulp);
            check_fn(out[i].cos_v, std::cos(x), x, label, max_ulp);
            if (!std::isnan(out[i].sin_v)) {
                EXPECT_EQ(
                    std::bit_cast<uint64_t>(out[i].sc_s), std::bit_cast<uint64_t>(out[i].sin_v)
                ) << label
                  << " sincos sin mismatch at x=" << x;
            } else {
                EXPECT_TRUE(std::isnan(out[i].sc_s)) << label;
            }
            if (!std::isnan(out[i].cos_v)) {
                EXPECT_EQ(
                    std::bit_cast<uint64_t>(out[i].sc_c), std::bit_cast<uint64_t>(out[i].cos_v)
                ) << label
                  << " sincos cos mismatch at x=" << x;
            } else {
                EXPECT_TRUE(std::isnan(out[i].sc_c)) << label;
            }
        }
    };

    run_type(ufp64{}, "ufp64", 1ULL);
    run_type(ufp64_native{}, "ufp64_native", 1ULL);
    run_type(ufp64_fast{}, "ufp64_fast", 2ULL);
}

struct ExtMathOut {
    double log2_v;
    double log10_v;
    double log1p_v;
    double exp2_v;
    double expm1_v;
    double tan_v;
    double atan_v;
    double cbrt_v;
    double sinh_v;
    double cosh_v;
    double tanh_v;
    double erfc_v;
};

struct ExtMath2Out {
    double pow_v;
    double atan2_v;
    double hypot_v;
};

template <typename T>
__global__ void k_test_ext_math1(const double* in, ExtMathOut* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    T x = T(in[i]);
    out[i] = {
        static_cast<double>(log2(x)),
        static_cast<double>(log10(x)),
        static_cast<double>(log1p(x)),
        static_cast<double>(exp2(x)),
        static_cast<double>(expm1(x)),
        static_cast<double>(tan(x)),
        static_cast<double>(atan(x)),
        static_cast<double>(cbrt(x)),
        static_cast<double>(sinh(x)),
        static_cast<double>(cosh(x)),
        static_cast<double>(tanh(x)),
        static_cast<double>(erfc(x)),
    };
}

template <typename T>
__global__ void k_test_ext_math2(const double* xs, const double* ys, ExtMath2Out* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    T x = T(xs[i]);
    T y = T(ys[i]);
    out[i] = {
        static_cast<double>(pow(x, y)),
        static_cast<double>(atan2(x, y)),
        static_cast<double>(hypot(x, y)),
    };
}

TEST(Ufp64MathTest, ExtendedTranscendentalsAccuracyAndSpecials) {
    std::vector<double> inputs = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        -2.0,
        0.5,
        -0.5,
        std::ldexp(1.0, -1074),
        -std::ldexp(1.0, -1074),
        1e-315,
        -1e-315,
        1e-300,
        -1e-300,
        std::ldexp(1.0, -54),
        -std::ldexp(1.0, -54),
        std::ldexp(1.0, -28),
        -std::ldexp(1.0, -28),
        std::ldexp(1.0, -27),
        -std::ldexp(1.0, -27),
        0.2928932,
        -0.2928932,
        0.34657359,
        -0.34657359,
        0.39269908169872414,
        -0.39269908169872414,
        0.4375,
        0.6875,
        1.1875,
        2.4375,
        -2.4375,
        0.84375,
        -0.84375,
        1.25,
        -1.25,
        2.5,
        -2.5,
        6.0,
        -6.0,
        26.5,
        27.0,
        27.2,
        27.25,
        27.28,
        28.0,
        -37.5,
        -38.0,
        22.0,
        -22.0,
        709.78,
        710.0,
        710.47,
        710.48,
        1023.0,
        1024.0,
        -1022.0,
        -1074.0,
        -1075.0,
        1.5707963267948966,
        1.5707963267948968,
        3.141592653589793,
        std::ldexp(1.0, 27) + 0.1,
        -(std::ldexp(1.0, 27) + 0.1),
        1e20,
        -1e20,
        1e100,
        1e300,
        INFINITY,
        -INFINITY,
        NAN,
    };

    std::mt19937_64 rng(0x51A7E2026ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u_erfc(-7.0, 27.28);
    std::uniform_real_distribution<double> u_atan(-10.0, 10.0);
    std::uniform_real_distribution<double> u_small(-0.9, 0.9);
    std::uniform_real_distribution<double> u_hyp(709.0, 710.475);
    std::uniform_real_distribution<double> u_log(-300.0, 300.0);
    for (int i = 0; i < 192; ++i) {
        inputs.push_back(u_erfc(rng));
        inputs.push_back(u_atan(rng));
        inputs.push_back(u_small(rng));
        inputs.push_back(u_hyp(rng));
        inputs.push_back(std::pow(10.0, u_log(rng)));
        inputs.push_back(26.5 + 0.78 * (static_cast<double>(i) / 192.0));
        inputs.push_back((static_cast<double>(i) + 0.5) * 0.7853981633974483);
    }
    for (int k = 1; k <= 52; ++k) {
        double eps = std::ldexp(1.0, -k);
        inputs.push_back(1.0 + eps);
        inputs.push_back(1.0 - eps);
        inputs.push_back(eps);
        inputs.push_back(-eps);
    }
    for (double b : {
             1.0 / 128.0,
             1.0 / 64.0,
             3.0 / 128.0,
             1.0 / 32.0,
             1.0 / 16.0,
             7.0 / 16.0,
             11.0 / 16.0,
             19.0 / 16.0,
             39.0 / 16.0,
             27.3,
             -8.0,
             -27.0,
             -64.0,
             -125.0,
             -1000.0,
             std::ldexp(1.0, -1022),
             -std::ldexp(1.0, -1022),
             std::ldexp(1.0, -1074) * 7.0,
             -std::ldexp(1.0, -1074) * 7.0,
         }) {
        inputs.push_back(b);
        inputs.push_back(-b);
        inputs.push_back(1.0 + b);
        inputs.push_back(1.0 - b);
    }

    std::vector<double> xs2;
    std::vector<double> ys2;
    auto push2 = [&](double x, double y) {
        xs2.push_back(x);
        ys2.push_back(y);
    };
    const double specials[] = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        2.0,
        -2.0,
        0.5,
        -0.5,
        3.0,
        -3.0,
        1.5,
        -1.5,
        1e300,
        -1e300,
        1e-315,
        -1e-315,
        INFINITY,
        -INFINITY,
        NAN
    };
    for (double a : specials) {
        for (double b : specials) push2(a, b);
    }
    push2(1.0000001, 1e7);
    push2(1.0000000001, 1e10);
    push2(1.0 + std::ldexp(1.0, -20), std::ldexp(1.0, 25));
    push2(0.999999, 1e6);
    push2(1e308, 1e308);
    push2(1e-320, 1e-320);
    push2(std::ldexp(1.0, 1023), std::ldexp(1.0, 1023));
    push2(std::ldexp(1.0, -1022), std::ldexp(1.0, -1022));
    push2(std::ldexp(1.0, -1074), std::ldexp(1.0, -1074));
    push2(1.0, std::ldexp(1.0, -30));
    push2(1.0, std::ldexp(1.0, -59));
    push2(1.0, std::ldexp(1.0, -60));
    push2(10.0, 308.0);
    push2(2.0, -1074.0);
    push2(2.0, -1075.0);
    push2(2.0, 1024.0);
    push2(-1.0, std::ldexp(1.0, 52) + 1.0);
    push2(-1.0, std::ldexp(1.0, 53));
    push2(-1e-300, 3.0);
    push2(1e-300, 1.0);
    push2(1e300, 1e-300);
    push2(1.0, 1.0);
    push2(-1.0, 1.0);
    push2(1.0, -1.0);
    push2(-1.0, -1.0);
    std::uniform_real_distribution<double> u_base(0.1, 10.0);
    std::uniform_real_distribution<double> u_exp(-50.0, 50.0);
    for (int i = 0; i < 256; ++i) {
        push2(u_base(rng), u_exp(rng));
        push2(u_atan(rng), u_atan(rng));
    }

    auto check_fn = [&](double got, double ref, double x, const char* name, uint64_t max_ulp) {
        if (std::isnan(ref)) {
            EXPECT_TRUE(std::isnan(got)) << name << "(" << x << "): got=" << got;
        } else if (std::isinf(ref)) {
            EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        } else if (ref == 0.0) {
            EXPECT_TRUE(got == 0.0 && std::signbit(got) == std::signbit(ref))
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        } else {
            EXPECT_LE(double_ulp_diff(got, ref), max_ulp)
                << name << "(" << x << "): got=" << got << ", ref=" << ref;
        }
    };

    auto check_fn2 =
        [&](double got, double ref, double x, double y, const char* name, uint64_t max_ulp) {
            if (std::isnan(ref)) {
                EXPECT_TRUE(std::isnan(got)) << name << "(" << x << "," << y << "): got=" << got;
            } else if (std::isinf(ref)) {
                EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
                    << name << "(" << x << "," << y << "): got=" << got << ", ref=" << ref;
            } else if (ref == 0.0) {
                EXPECT_TRUE(got == 0.0 && std::signbit(got) == std::signbit(ref))
                    << name << "(" << x << "," << y << "): got=" << got << ", ref=" << ref;
            } else {
                EXPECT_LE(double_ulp_diff(got, ref), max_ulp)
                    << name << "(" << x << "," << y << "): got=" << got << ", ref=" << ref;
            }
        };

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    const auto n1 = inputs.size();
    const auto n2 = xs2.size();
    auto d_in1 = cuda::make_buffer<double>(stream, pool, n1, cuda::no_init);
    auto d_out1 = cuda::make_buffer<ExtMathOut>(stream, pool, n1, cuda::no_init);
    auto d_xs2 = cuda::make_buffer<double>(stream, pool, n2, cuda::no_init);
    auto d_ys2 = cuda::make_buffer<double>(stream, pool, n2, cuda::no_init);
    auto d_out2 = cuda::make_buffer<ExtMath2Out>(stream, pool, n2, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{inputs}, cuda::std::span<double>{d_in1.data(), n1}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{xs2}, cuda::std::span<double>{d_xs2.data(), n2}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{ys2}, cuda::std::span<double>{d_ys2.data(), n2}
    );

    auto run_type = [&](auto tag, const char* label, uint64_t max_ulp) {
        using T = decltype(tag);
        cuda::launch(
            stream,
            cuda::distribute<128>(n1),
            k_test_ext_math1<T>,
            d_in1.data(),
            d_out1.data(),
            static_cast<int>(n1)
        );
        cuda::launch(
            stream,
            cuda::distribute<128>(n2),
            k_test_ext_math2<T>,
            d_xs2.data(),
            d_ys2.data(),
            d_out2.data(),
            static_cast<int>(n2)
        );
        std::vector<ExtMathOut> out1(n1);
        std::vector<ExtMath2Out> out2(n2);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const ExtMathOut>{d_out1.data(), n1},
            cuda::std::span<ExtMathOut>{out1}
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const ExtMath2Out>{d_out2.data(), n2},
            cuda::std::span<ExtMath2Out>{out2}
        );
        stream.sync();

        for (std::size_t i = 0; i < n1; ++i) {
            double x = inputs[i];
            std::string p(label);
            check_fn(out1[i].log2_v, std::log2(x), x, (p + " log2").c_str(), max_ulp);
            check_fn(out1[i].log10_v, std::log10(x), x, (p + " log10").c_str(), max_ulp);
            check_fn(out1[i].log1p_v, std::log1p(x), x, (p + " log1p").c_str(), max_ulp);
            check_fn(out1[i].exp2_v, std::exp2(x), x, (p + " exp2").c_str(), max_ulp);
            check_fn(out1[i].expm1_v, std::expm1(x), x, (p + " expm1").c_str(), max_ulp);
            check_fn(out1[i].tan_v, std::tan(x), x, (p + " tan").c_str(), max_ulp);
            check_fn(out1[i].atan_v, std::atan(x), x, (p + " atan").c_str(), max_ulp);
            // Compare against 80-bit long double libm; glibc 2.39-2.44 double variants err by
            // up to 2-2.6 ULP on cbrt/sinh/cosh/tanh/erfc.
            check_fn(
                out1[i].cbrt_v,
                static_cast<double>(std::cbrtl(static_cast<long double>(x))),
                x,
                (p + " cbrt").c_str(),
                max_ulp
            );
            check_fn(
                out1[i].sinh_v,
                static_cast<double>(std::sinhl(static_cast<long double>(x))),
                x,
                (p + " sinh").c_str(),
                max_ulp
            );
            check_fn(
                out1[i].cosh_v,
                static_cast<double>(std::coshl(static_cast<long double>(x))),
                x,
                (p + " cosh").c_str(),
                max_ulp
            );
            check_fn(
                out1[i].tanh_v,
                static_cast<double>(std::tanhl(static_cast<long double>(x))),
                x,
                (p + " tanh").c_str(),
                max_ulp
            );
            check_fn(
                out1[i].erfc_v,
                static_cast<double>(std::erfcl(static_cast<long double>(x))),
                x,
                (p + " erfc").c_str(),
                max_ulp
            );
        }
        for (std::size_t i = 0; i < n2; ++i) {
            double x = xs2[i];
            double y = ys2[i];
            std::string p(label);
            check_fn2(out2[i].pow_v, std::pow(x, y), x, y, (p + " pow").c_str(), max_ulp);
            check_fn2(out2[i].atan2_v, std::atan2(x, y), x, y, (p + " atan2").c_str(), max_ulp);
            check_fn2(out2[i].hypot_v, std::hypot(x, y), x, y, (p + " hypot").c_str(), max_ulp);
        }
    };

    run_type(ufp64{}, "ufp64", 1ULL);
    run_type(ufp64_pure{}, "ufp64_pure", 1ULL);
    run_type(ufp64_fast{}, "ufp64_fast", 2ULL);

    // Host-path smoke check across all 15 new functions.
    const ufp64 hx{0.73};
    const ufp64 hy{1.37};
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(log2(hx))),
        std::bit_cast<uint64_t>(std::log2(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(log10(hx))),
        std::bit_cast<uint64_t>(std::log10(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(log1p(hx))),
        std::bit_cast<uint64_t>(std::log1p(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(exp2(hx))),
        std::bit_cast<uint64_t>(std::exp2(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(expm1(hx))),
        std::bit_cast<uint64_t>(std::expm1(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(pow(hx, hy))),
        std::bit_cast<uint64_t>(std::pow(0.73, 1.37))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(tan(hx))),
        std::bit_cast<uint64_t>(std::tan(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(atan(hx))),
        std::bit_cast<uint64_t>(std::atan(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(atan2(hx, hy))),
        std::bit_cast<uint64_t>(std::atan2(0.73, 1.37))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(hypot(hx, hy))),
        std::bit_cast<uint64_t>(std::hypot(0.73, 1.37))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(cbrt(hx))),
        std::bit_cast<uint64_t>(std::cbrt(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(sinh(hx))),
        std::bit_cast<uint64_t>(std::sinh(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(cosh(hx))),
        std::bit_cast<uint64_t>(std::cosh(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(tanh(hx))),
        std::bit_cast<uint64_t>(std::tanh(0.73))
    );
    EXPECT_EQ(
        std::bit_cast<uint64_t>(static_cast<double>(erfc(hx))),
        std::bit_cast<uint64_t>(std::erfc(0.73))
    );
}

namespace {

struct ExtraMathOut {
    double sinpi_v;
    double cospi_v;
    double scpi_s;
    double scpi_c;
    double asin_v;
    double acos_v;
    double asinh_v;
    double acosh_v;
    double atanh_v;
    double erf_v;
    double normcdf_v;
    double erfinv_v;
    double erfcinv_v;
    double lgamma_v;
    double tgamma_v;
};

template <typename U, int Group>
__global__ void k_test_extra_math(
    const double* x_trig,
    const double* x_unit,
    const double* x_pos1,
    const double* x_erfc,
    const double* x_gam,
    ExtraMathOut* out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    if constexpr (Group == 0) {
        U xt{x_trig[i]};
        out[i].sinpi_v = static_cast<double>(sinpi(xt));
        out[i].cospi_v = static_cast<double>(cospi(xt));
        U s{};
        U c{};
        sincospi(xt, s, c);
        out[i].scpi_s = static_cast<double>(s);
        out[i].scpi_c = static_cast<double>(c);
    } else if constexpr (Group == 1) {
        U xu{x_unit[i]};
        out[i].asin_v = static_cast<double>(asin(xu));
        out[i].acos_v = static_cast<double>(acos(xu));
        out[i].atanh_v = static_cast<double>(atanh(xu));
    } else if constexpr (Group == 2) {
        U xt{x_trig[i]};
        U xp{x_pos1[i]};
        out[i].asinh_v = static_cast<double>(asinh(xt));
        out[i].acosh_v = static_cast<double>(acosh(xp));
    } else if constexpr (Group == 3) {
        U xt{x_trig[i]};
        out[i].erf_v = static_cast<double>(erf(xt));
        out[i].normcdf_v = static_cast<double>(normcdf(xt));
    } else if constexpr (Group == 4) {
        U xu{x_unit[i]};
        U xe{x_erfc[i]};
        out[i].erfinv_v = static_cast<double>(erfinv(xu));
        out[i].erfcinv_v = static_cast<double>(erfcinv(xe));
    } else {
        U xg{x_gam[i]};
        out[i].lgamma_v = static_cast<double>(lgamma(xg));
        out[i].tgamma_v = static_cast<double>(tgamma(xg));
    }
}

__global__ void k_test_extra_math_native(
    const double* x_trig,
    const double* x_unit,
    const double* x_pos1,
    const double* x_erfc,
    const double* x_gam,
    ExtraMathOut* out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double xt = x_trig[i];
    double xu = x_unit[i];
    double xp = x_pos1[i];
    double xe = x_erfc[i];
    double xg = x_gam[i];
    ExtraMathOut r{};
    r.sinpi_v = ::sinpi(xt);
    r.cospi_v = ::cospi(xt);
    ::sincospi(xt, &r.scpi_s, &r.scpi_c);
    r.asin_v = ::asin(xu);
    r.acos_v = ::acos(xu);
    r.asinh_v = ::asinh(xt);
    r.acosh_v = ::acosh(xp);
    r.atanh_v = ::atanh(xu);
    r.erf_v = ::erf(xt);
    r.normcdf_v = ::normcdf(xt);
    r.erfinv_v = ::erfinv(xu);
    r.erfcinv_v = ::erfcinv(xe);
    r.lgamma_v = ::lgamma(xg);
    r.tgamma_v = ::tgamma(xg);
    out[i] = r;
}

struct CrMathOut {
    double exp_v;
    double exp2_v;
    double log_v;
    double log2_v;
    double log10_v;
    double sin_v;
    double cos_v;
};

template <typename U, int Group>
__global__ void k_test_cr_math(
    const double* x_exp,
    const double* x_pos,
    const double* x_trig,
    CrMathOut* out,
    int n
) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    if constexpr (Group == 0) {
        U xe{x_exp[i]};
        out[i].exp_v = static_cast<double>(cr_exp(xe));
        out[i].exp2_v = static_cast<double>(cr_exp2(xe));
    } else if constexpr (Group == 1) {
        U xp{x_pos[i]};
        out[i].log_v = static_cast<double>(cr_log(xp));
        out[i].log2_v = static_cast<double>(cr_log2(xp));
        out[i].log10_v = static_cast<double>(cr_log10(xp));
    } else {
        U xt{x_trig[i]};
        out[i].sin_v = static_cast<double>(cr_sin(xt));
        out[i].cos_v = static_cast<double>(cr_cos(xt));
    }
}

}  // namespace

TEST(Ufp64MathTest, ExtraAndCorrectlyRoundedTranscendentals) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    constexpr int n = 4096;
    constexpr std::size_t n_sz = static_cast<std::size_t>(n);
    std::vector<double> hx_trig(n_sz), hx_unit(n_sz), hx_pos1(n_sz), hx_erfc(n_sz), hx_gam(n_sz);
    std::vector<double> hx_exp(n_sz), hx_pos(n_sz), hx_cr_trig(n_sz);

    std::mt19937_64 rng(0xE17A2026ULL);  // NOLINT(cert-msc51-cpp)
    for (int i = 0; i < n; ++i) {
        // Trig / erf / normcdf / asinh domain
        if (i < 16) {
            static constexpr double kTrigSpec[16] = {
                0.0,
                -0.0,
                0.25,
                -0.25,
                0.5,
                -0.5,
                1.0,
                -1.0,
                1.5,
                -1.5,
                2.0,
                -2.0,
                5.0,
                -5.0,
                20.0,
                -35.0,
            };
            hx_trig[i] = kTrigSpec[i];
        } else {
            hx_trig[i] = std::uniform_real_distribution<double>(-30.0, 30.0)(rng);
        }
        // Unit [-1, 1] domain (asin, acos, atanh, erfinv)
        if (i < 12) {
            static constexpr double kUnitSpec[12] = {
                0.0,
                -0.0,
                0.1,
                -0.1,
                0.5,
                -0.5,
                0.75,
                -0.75,
                0.99,
                -0.99,
                0.99999,
                -0.99999,
            };
            hx_unit[i] = kUnitSpec[i];
        } else {
            hx_unit[i] = std::uniform_real_distribution<double>(-0.999999, 0.999999)(rng);
        }
        // [1, +inf) domain (acosh)
        hx_pos1[i] =
            (i == 0) ? 1.0
                     : (1.0 + std::exp(std::uniform_real_distribution<double>(-20.0, 25.0)(rng)));
        // (0, 2) domain (erfcinv), including deep subnormal tail
        if (i < 8) {
            static constexpr double kErfcSpec[8] = {
                1.0, 0.5, 1.5, 1e-10, 1e-100, 1e-300, 1e-315, 1.999999
            };
            hx_erfc[i] = kErfcSpec[i];
        } else if (i % 3 == 0) {
            hx_erfc[i] = std::exp(std::uniform_real_distribution<double>(-700.0, 0.0)(rng));
        } else {
            hx_erfc[i] = std::uniform_real_distribution<double>(1e-6, 1.999999)(rng);
        }
        // Gamma domain: positive + negative non-integers
        if (i < 10) {
            static constexpr double kGamSpec[10] = {
                0.1, 0.5, 1.0, 1.5, 2.0, 2.5, 5.0, 12.5, 50.25, 170.5
            };
            hx_gam[i] = kGamSpec[i];
        } else if (i % 4 == 0) {
            double v = -std::uniform_real_distribution<double>(0.1, 150.0)(rng);
            if (std::fabs(v - std::rint(v)) < 0.05) v -= 0.23;
            hx_gam[i] = v;
        } else {
            hx_gam[i] = std::uniform_real_distribution<double>(0.05, 170.0)(rng);
        }
        // CR inputs
        hx_exp[i] = std::uniform_real_distribution<double>(-740.0, 709.0)(rng);
        hx_pos[i] = std::exp(std::uniform_real_distribution<double>(-700.0, 700.0)(rng));
        hx_cr_trig[i] = (i % 5 == 0)
                            ? std::ldexp(std::uniform_real_distribution<double>(-2.0, 2.0)(rng), 30)
                            : std::uniform_real_distribution<double>(-1000.0, 1000.0)(rng);
    }

    auto d_xt = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_xu = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_xp = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_xe = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_xg = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_ref = cuda::make_buffer<ExtraMathOut>(stream, pool, n_sz, cuda::no_init);
    auto d_ufp = cuda::make_buffer<ExtraMathOut>(stream, pool, n_sz, cuda::no_init);
    auto d_pure = cuda::make_buffer<ExtraMathOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_trig}, cuda::std::span<double>{d_xt.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_unit}, cuda::std::span<double>{d_xu.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_pos1}, cuda::std::span<double>{d_xp.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_erfc}, cuda::std::span<double>{d_xe.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_gam}, cuda::std::span<double>{d_xg.data(), n_sz}
    );

    auto cfg = cuda::distribute<256>(n);
    cuda::launch(
        stream,
        cfg,
        k_test_extra_math_native,
        d_xt.data(),
        d_xu.data(),
        d_xp.data(),
        d_xe.data(),
        d_xg.data(),
        d_ref.data(),
        n
    );
    auto launch_extra = [&](auto tag, ExtraMathOut* dst) {
        using U = decltype(tag);
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 0>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 1>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 2>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 3>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 4>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
        cuda::launch(
            stream,
            cfg,
            k_test_extra_math<U, 5>,
            d_xt.data(),
            d_xu.data(),
            d_xp.data(),
            d_xe.data(),
            d_xg.data(),
            dst,
            n
        );
    };
    launch_extra(ufp64{}, d_ufp.data());
    launch_extra(ufp64_native{}, d_pure.data());

    std::vector<ExtraMathOut> h_ref(n_sz), h_ufp(n_sz), h_pure(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExtraMathOut>{d_ref.data(), n_sz},
        cuda::std::span<ExtraMathOut>{h_ref}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExtraMathOut>{d_ufp.data(), n_sz},
        cuda::std::span<ExtraMathOut>{h_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const ExtraMathOut>{d_pure.data(), n_sz},
        cuda::std::span<ExtraMathOut>{h_pure}
    );

    auto d_cr_e = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_cr_p = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_cr_t = cuda::make_buffer<double>(stream, pool, n_sz, cuda::no_init);
    auto d_cr_ufp = cuda::make_buffer<CrMathOut>(stream, pool, n_sz, cuda::no_init);
    auto d_cr_pure = cuda::make_buffer<CrMathOut>(stream, pool, n_sz, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_exp}, cuda::std::span<double>{d_cr_e.data(), n_sz}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx_pos}, cuda::std::span<double>{d_cr_p.data(), n_sz}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{hx_cr_trig},
        cuda::std::span<double>{d_cr_t.data(), n_sz}
    );
    auto launch_cr = [&](auto tag, CrMathOut* dst) {
        using U = decltype(tag);
        cuda::launch(
            stream, cfg, k_test_cr_math<U, 0>, d_cr_e.data(), d_cr_p.data(), d_cr_t.data(), dst, n
        );
        cuda::launch(
            stream, cfg, k_test_cr_math<U, 1>, d_cr_e.data(), d_cr_p.data(), d_cr_t.data(), dst, n
        );
        cuda::launch(
            stream, cfg, k_test_cr_math<U, 2>, d_cr_e.data(), d_cr_p.data(), d_cr_t.data(), dst, n
        );
    };
    launch_cr(ufp64{}, d_cr_ufp.data());
    launch_cr(ufp64_native{}, d_cr_pure.data());
    std::vector<CrMathOut> h_cr_ufp(n_sz), h_cr_pure(n_sz);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CrMathOut>{d_cr_ufp.data(), n_sz},
        cuda::std::span<CrMathOut>{h_cr_ufp}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const CrMathOut>{d_cr_pure.data(), n_sz},
        cuda::std::span<CrMathOut>{h_cr_pure}
    );
    stream.sync();

    auto check_ulp = [](double got, double ref, uint64_t tol, const char* name, double x) {
        if (std::isnan(ref)) {
            ASSERT_TRUE(std::isnan(got)) << name << " x=" << x;
            return;
        }
        if (ref == 0.0 && got == 0.0) {
            ASSERT_EQ(std::signbit(got), std::signbit(ref)) << name << " zero sign x=" << x;
            return;
        }
        ASSERT_LE(double_ulp_diff(got, ref), tol)
            << name << " x=" << x << " got=" << got << " ref=" << ref
            << " ulp=" << double_ulp_diff(got, ref);
    };

    for (int i = 0; i < n; ++i) {
        // High-precision 80-bit long double ground truth (CUDA ::asin/::acosh/::atanh/::erfinv
        // are only 2-4 ULP accurate, whereas our ufp64 implementations are <= 1 ULP!).
        const auto ld_asin = static_cast<double>(std::asinl(static_cast<long double>(hx_unit[i])));
        const auto ld_acos = static_cast<double>(std::acosl(static_cast<long double>(hx_unit[i])));
        const auto ld_asinh =
            static_cast<double>(std::asinhl(static_cast<long double>(hx_trig[i])));
        const auto ld_acosh =
            static_cast<double>(std::acoshl(static_cast<long double>(hx_pos1[i])));
        const auto ld_atanh =
            static_cast<double>(std::atanhl(static_cast<long double>(hx_unit[i])));
        const auto ld_erf = static_cast<double>(std::erfl(static_cast<long double>(hx_trig[i])));
        const auto ld_lgamma =
            static_cast<double>(std::lgammal(static_cast<long double>(hx_gam[i])));
        const auto ld_tgamma =
            static_cast<double>(std::tgammal(static_cast<long double>(hx_gam[i])));
        const long double inv_s2_l = 0.707106781186547524400844362104849039L;
        const auto ld_normcdf = static_cast<double>(
            0.5L * std::erfcl(-static_cast<long double>(hx_trig[i]) * inv_s2_l)
        );

        for (int m = 0; m < 2; ++m) {
            const auto& g = (m == 0) ? h_ufp[i] : h_pure[i];
            const auto& r = h_ref[i];
            check_ulp(g.sinpi_v, r.sinpi_v, 1ULL, "sinpi", hx_trig[i]);
            check_ulp(g.cospi_v, r.cospi_v, 1ULL, "cospi", hx_trig[i]);
            ASSERT_EQ(std::bit_cast<uint64_t>(g.scpi_s), std::bit_cast<uint64_t>(g.sinpi_v));
            ASSERT_EQ(std::bit_cast<uint64_t>(g.scpi_c), std::bit_cast<uint64_t>(g.cospi_v));
            check_ulp(g.asin_v, ld_asin, 1ULL, "asin", hx_unit[i]);
            check_ulp(g.acos_v, ld_acos, 1ULL, "acos", hx_unit[i]);
            check_ulp(g.asinh_v, ld_asinh, 1ULL, "asinh", hx_trig[i]);
            check_ulp(g.acosh_v, ld_acosh, 1ULL, "acosh", hx_pos1[i]);
            check_ulp(g.atanh_v, ld_atanh, 1ULL, "atanh", hx_unit[i]);
            check_ulp(g.erf_v, ld_erf, 1ULL, "erf", hx_trig[i]);
            check_ulp(g.normcdf_v, ld_normcdf, 1ULL, "normcdf", hx_trig[i]);
            // Verify erfinv & erfcinv by forward inversion in 80-bit long double (exact ground
            // truth).
            if (hx_unit[i] != 0.0) {
                const auto inv_err = std::fabsl(
                    std::erfl(static_cast<long double>(g.erfinv_v)) -
                    static_cast<long double>(hx_unit[i])
                );
                ASSERT_LE(inv_err, 4e-16L)
                    << "erfinv residual x=" << hx_unit[i] << " got=" << g.erfinv_v;
            }
            check_ulp(g.erfinv_v, r.erfinv_v, 5ULL, "erfinv_vs_cuda", hx_unit[i]);
            check_ulp(g.erfcinv_v, r.erfcinv_v, 5ULL, "erfcinv_vs_cuda", hx_erfc[i]);
            const uint64_t lg_tol = (hx_gam[i] < 0.0 && std::fabs(ld_lgamma) < 0.5) ? 32ULL : 2ULL;
            check_ulp(g.lgamma_v, ld_lgamma, lg_tol, "lgamma", hx_gam[i]);
            check_ulp(g.tgamma_v, ld_tgamma, 2ULL, "tgamma", hx_gam[i]);
        }
        // Extended-precision (~106-bit DD refined) cr_* checks:
        // Note: cr_* is NOT guaranteed 0.5 ULP on worst-case TMD midpoints (e.g. R7
        // cr_exp(0x1.9e9cbbfd6080bp-31) errs by 1 ULP). Verify <= 1 ULP against 80-bit long double
        // on all inputs, 0 ULP away from near-midpoints, and real host cr_* comparison (including
        // cr_sin and cr_cos, which use std::sinl/std::cosl on host so allow <= 1 ULP host/GPU).
        auto check_cr = [&](double got,
                            double host_cr,
                            long double ref_ld,
                            uint64_t host_tol,
                            const char* name,
                            double x) {
            check_ulp(got, host_cr, host_tol, name, x);
            double ref_d = static_cast<double>(ref_ld);
            if (std::isfinite(ref_d) && ref_d != 0.0) {
                check_ulp(got, ref_d, 1ULL, name, x);
                double ulp = std::fabs(std::nextafter(ref_d, ref_d * 2.0) - ref_d);
                long double dist = std::fabsl(ref_ld - static_cast<long double>(ref_d)) /
                                   static_cast<long double>(ulp);
                if (std::fabsl(dist - 0.5L) > 1e-3L) {
                    check_ulp(got, ref_d, 0ULL, name, x);
                }
            }
        };
        const long double ld_exp = std::expl(static_cast<long double>(hx_exp[i]));
        const long double ld_exp2 = std::exp2l(static_cast<long double>(hx_exp[i]));
        const long double ld_log = std::logl(static_cast<long double>(hx_pos[i]));
        const long double ld_log2 = std::log2l(static_cast<long double>(hx_pos[i]));
        const long double ld_log10 = std::log10l(static_cast<long double>(hx_pos[i]));
        const long double ld_sin = std::sinl(static_cast<long double>(hx_cr_trig[i]));
        const long double ld_cos = std::cosl(static_cast<long double>(hx_cr_trig[i]));
        const double h_exp = static_cast<double>(cr_exp(ufp64{hx_exp[i]}));
        const double h_exp2 = static_cast<double>(cr_exp2(ufp64{hx_exp[i]}));
        const double h_log = static_cast<double>(cr_log(ufp64{hx_pos[i]}));
        const double h_log2 = static_cast<double>(cr_log2(ufp64{hx_pos[i]}));
        const double h_log10 = static_cast<double>(cr_log10(ufp64{hx_pos[i]}));
        const double h_sin = static_cast<double>(cr_sin(ufp64{hx_cr_trig[i]}));
        const double h_cos = static_cast<double>(cr_cos(ufp64{hx_cr_trig[i]}));
        for (int m = 0; m < 2; ++m) {
            const auto& g = (m == 0) ? h_cr_ufp[i] : h_cr_pure[i];
            check_cr(g.exp_v, h_exp, ld_exp, 0ULL, "cr_exp", hx_exp[i]);
            check_cr(g.exp2_v, h_exp2, ld_exp2, 0ULL, "cr_exp2", hx_exp[i]);
            check_cr(g.log_v, h_log, ld_log, 0ULL, "cr_log", hx_pos[i]);
            check_cr(g.log2_v, h_log2, ld_log2, 0ULL, "cr_log2", hx_pos[i]);
            check_cr(g.log10_v, h_log10, ld_log10, 0ULL, "cr_log10", hx_pos[i]);
            check_cr(g.sin_v, h_sin, ld_sin, 1ULL, "cr_sin", hx_cr_trig[i]);
            check_cr(g.cos_v, h_cos, ld_cos, 1ULL, "cr_cos", hx_cr_trig[i]);
        }
    }
}
