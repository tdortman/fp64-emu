#include "detail/accuracy_common.cuh"

#ifdef FP64_EMU_HAVE_MPFR
#include "mpfr_oracle.hpp"
#endif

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
            if constexpr (detail::unpacked::is_exact_v<T>) {
                auto check_exact = [&](double g, double h, const char* fn) {
                    if (std::isnan(h)) {
                        EXPECT_TRUE(std::isnan(g)) << label << " " << fn << "(" << x << ")";
                    } else {
                        EXPECT_EQ(std::bit_cast<uint64_t>(g), std::bit_cast<uint64_t>(h))
                            << label << " host!=gpu 0-ULP " << fn << "(" << x << ")";
                    }
                };
                T hx{x};
                check_exact(out[i].log_v, static_cast<double>(log(hx)), "log");
                check_exact(out[i].exp_v, static_cast<double>(exp(hx)), "exp");
                check_exact(out[i].sin_v, static_cast<double>(sin(hx)), "sin");
                check_exact(out[i].cos_v, static_cast<double>(cos(hx)), "cos");
            }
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
            if constexpr (detail::unpacked::is_exact_v<T>) {
                auto check_exact = [&](double g, double h, const char* fn) {
                    if (std::isnan(h)) {
                        EXPECT_TRUE(std::isnan(g)) << label << " " << fn << "(" << x << ")";
                    } else {
                        EXPECT_EQ(std::bit_cast<uint64_t>(g), std::bit_cast<uint64_t>(h))
                            << label << " host!=gpu 0-ULP " << fn << "(" << x << ")";
                    }
                };
                T hx{x};
                check_exact(out1[i].log2_v, static_cast<double>(log2(hx)), "log2");
                check_exact(out1[i].log10_v, static_cast<double>(log10(hx)), "log10");
                check_exact(out1[i].log1p_v, static_cast<double>(log1p(hx)), "log1p");
                check_exact(out1[i].exp2_v, static_cast<double>(exp2(hx)), "exp2");
                check_exact(out1[i].expm1_v, static_cast<double>(expm1(hx)), "expm1");
                check_exact(out1[i].tan_v, static_cast<double>(tan(hx)), "tan");
                check_exact(out1[i].atan_v, static_cast<double>(atan(hx)), "atan");
                check_exact(out1[i].cbrt_v, static_cast<double>(cbrt(hx)), "cbrt");
                check_exact(out1[i].sinh_v, static_cast<double>(sinh(hx)), "sinh");
                check_exact(out1[i].cosh_v, static_cast<double>(cosh(hx)), "cosh");
                check_exact(out1[i].tanh_v, static_cast<double>(tanh(hx)), "tanh");
                check_exact(out1[i].erfc_v, static_cast<double>(erfc(hx)), "erfc");
            }
        }
        for (std::size_t i = 0; i < n2; ++i) {
            double x = xs2[i];
            double y = ys2[i];
            std::string p(label);
            check_fn2(out2[i].pow_v, std::pow(x, y), x, y, (p + " pow").c_str(), max_ulp);
            check_fn2(out2[i].atan2_v, std::atan2(x, y), x, y, (p + " atan2").c_str(), max_ulp);
            check_fn2(out2[i].hypot_v, std::hypot(x, y), x, y, (p + " hypot").c_str(), max_ulp);
            if constexpr (detail::unpacked::is_exact_v<T>) {
                auto check_exact2 = [&](double g, double h, const char* fn) {
                    if (std::isnan(h)) {
                        EXPECT_TRUE(std::isnan(g))
                            << label << " " << fn << "(" << x << "," << y << ")";
                    } else {
                        EXPECT_EQ(std::bit_cast<uint64_t>(g), std::bit_cast<uint64_t>(h))
                            << label << " host!=gpu 0-ULP " << fn << "(" << x << "," << y << ")";
                    }
                };
                T hx{x};
                T hy{y};
                check_exact2(out2[i].pow_v, static_cast<double>(pow(hx, hy)), "pow");
                check_exact2(out2[i].atan2_v, static_cast<double>(atan2(hx, hy)), "atan2");
                check_exact2(out2[i].hypot_v, static_cast<double>(hypot(hx, hy)), "hypot");
            }
        }
    };

    run_type(ufp64{}, "ufp64", 1ULL);
    run_type(ufp64_native{}, "ufp64_native", 1ULL);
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
#ifdef FP64_EMU_HAVE_MPFR
            auto check_mpfr = [](double got, int fid, double x, const char* name) {
                const uint64_t ref = fp64_emu_test::mpfr_oracle_36(
                    fid, std::bit_cast<uint64_t>(x)
                );
                const uint64_t gb = std::bit_cast<uint64_t>(got);
                ASSERT_TRUE(fp64_emu_test::bits_equal_ieee(gb, ref))
                    << name << "(" << x << "): got=0x" << std::hex << gb << " mpfr=0x" << ref
                    << std::dec;
            };
            check_mpfr(g.sinpi_v, 11, hx_trig[i], "sinpi");
            check_mpfr(g.cospi_v, 12, hx_trig[i], "cospi");
            ASSERT_EQ(std::bit_cast<uint64_t>(g.scpi_s), std::bit_cast<uint64_t>(g.sinpi_v));
            ASSERT_EQ(std::bit_cast<uint64_t>(g.scpi_c), std::bit_cast<uint64_t>(g.cospi_v));
            check_mpfr(g.asin_v, 15, hx_unit[i], "asin");
            check_mpfr(g.acos_v, 16, hx_unit[i], "acos");
            check_mpfr(g.asinh_v, 22, hx_trig[i], "asinh");
            check_mpfr(g.acosh_v, 23, hx_pos1[i], "acosh");
            check_mpfr(g.atanh_v, 24, hx_unit[i], "atanh");
            check_mpfr(g.erf_v, 25, hx_trig[i], "erf");
            check_mpfr(g.normcdf_v, 27, hx_trig[i], "normcdf");
            check_mpfr(g.erfinv_v, 28, hx_unit[i], "erfinv");
            check_mpfr(g.erfcinv_v, 29, hx_erfc[i], "erfcinv");
            check_mpfr(g.lgamma_v, 30, hx_gam[i], "lgamma");
            check_mpfr(g.tgamma_v, 31, hx_gam[i], "tgamma");
#else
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
            // Note: glibc 80-bit lgammal loses bits near negative roots; full 0-ULP verification
            // against an independent oracle runs in verify-math-rne (and above when MPFR is linked).
            if (hx_gam[i] > 0.0) {
                check_ulp(g.lgamma_v, ld_lgamma, 1ULL, "lgamma", hx_gam[i]);
            }
            check_ulp(g.tgamma_v, ld_tgamma, 1ULL, "tgamma", hx_gam[i]);
#endif
        }
        // 0-ULP bit-identity between pure ufp64 and ufp64_native across all 14 extra functions,
        // plus host == GPU 0-ULP bit-identity check on every 8th sample (512 vectors x 14 ops).
        auto check_bit_eq = [](double a, double b, const char* fn, double x) {
            if (std::isnan(b)) {
                ASSERT_TRUE(std::isnan(a)) << fn << "(" << x << ")";
            } else {
                ASSERT_EQ(std::bit_cast<uint64_t>(a), std::bit_cast<uint64_t>(b))
                    << fn << "(" << x << "): a=" << a << " b=" << b;
            }
        };
        check_bit_eq(h_ufp[i].sinpi_v, h_pure[i].sinpi_v, "pure_vs_native sinpi", hx_trig[i]);
        check_bit_eq(h_ufp[i].cospi_v, h_pure[i].cospi_v, "pure_vs_native cospi", hx_trig[i]);
        check_bit_eq(h_ufp[i].asin_v, h_pure[i].asin_v, "pure_vs_native asin", hx_unit[i]);
        check_bit_eq(h_ufp[i].acos_v, h_pure[i].acos_v, "pure_vs_native acos", hx_unit[i]);
        check_bit_eq(h_ufp[i].asinh_v, h_pure[i].asinh_v, "pure_vs_native asinh", hx_trig[i]);
        check_bit_eq(h_ufp[i].acosh_v, h_pure[i].acosh_v, "pure_vs_native acosh", hx_pos1[i]);
        check_bit_eq(h_ufp[i].atanh_v, h_pure[i].atanh_v, "pure_vs_native atanh", hx_unit[i]);
        check_bit_eq(h_ufp[i].erf_v, h_pure[i].erf_v, "pure_vs_native erf", hx_trig[i]);
        check_bit_eq(h_ufp[i].normcdf_v, h_pure[i].normcdf_v, "pure_vs_native normcdf", hx_trig[i]);
        check_bit_eq(h_ufp[i].erfinv_v, h_pure[i].erfinv_v, "pure_vs_native erfinv", hx_unit[i]);
        check_bit_eq(h_ufp[i].erfcinv_v, h_pure[i].erfcinv_v, "pure_vs_native erfcinv", hx_erfc[i]);
        check_bit_eq(h_ufp[i].lgamma_v, h_pure[i].lgamma_v, "pure_vs_native lgamma", hx_gam[i]);
        check_bit_eq(h_ufp[i].tgamma_v, h_pure[i].tgamma_v, "pure_vs_native tgamma", hx_gam[i]);
        if ((i & 7) == 0) {
            check_bit_eq(
                h_ufp[i].sinpi_v,
                static_cast<double>(sinpi(ufp64{hx_trig[i]})),
                "host_vs_gpu sinpi",
                hx_trig[i]
            );
            check_bit_eq(
                h_ufp[i].cospi_v,
                static_cast<double>(cospi(ufp64{hx_trig[i]})),
                "host_vs_gpu cospi",
                hx_trig[i]
            );
            check_bit_eq(
                h_ufp[i].asin_v,
                static_cast<double>(asin(ufp64{hx_unit[i]})),
                "host_vs_gpu asin",
                hx_unit[i]
            );
            check_bit_eq(
                h_ufp[i].acos_v,
                static_cast<double>(acos(ufp64{hx_unit[i]})),
                "host_vs_gpu acos",
                hx_unit[i]
            );
            check_bit_eq(
                h_ufp[i].asinh_v,
                static_cast<double>(asinh(ufp64{hx_trig[i]})),
                "host_vs_gpu asinh",
                hx_trig[i]
            );
            check_bit_eq(
                h_ufp[i].acosh_v,
                static_cast<double>(acosh(ufp64{hx_pos1[i]})),
                "host_vs_gpu acosh",
                hx_pos1[i]
            );
            check_bit_eq(
                h_ufp[i].atanh_v,
                static_cast<double>(atanh(ufp64{hx_unit[i]})),
                "host_vs_gpu atanh",
                hx_unit[i]
            );
            check_bit_eq(
                h_ufp[i].erf_v,
                static_cast<double>(erf(ufp64{hx_trig[i]})),
                "host_vs_gpu erf",
                hx_trig[i]
            );
            check_bit_eq(
                h_ufp[i].normcdf_v,
                static_cast<double>(normcdf(ufp64{hx_trig[i]})),
                "host_vs_gpu normcdf",
                hx_trig[i]
            );
            check_bit_eq(
                h_ufp[i].erfinv_v,
                static_cast<double>(erfinv(ufp64{hx_unit[i]})),
                "host_vs_gpu erfinv",
                hx_unit[i]
            );
            check_bit_eq(
                h_ufp[i].erfcinv_v,
                static_cast<double>(erfcinv(ufp64{hx_erfc[i]})),
                "host_vs_gpu erfcinv",
                hx_erfc[i]
            );
            check_bit_eq(
                h_ufp[i].lgamma_v,
                static_cast<double>(lgamma(ufp64{hx_gam[i]})),
                "host_vs_gpu lgamma",
                hx_gam[i]
            );
            check_bit_eq(
                h_ufp[i].tgamma_v,
                static_cast<double>(tgamma(ufp64{hx_gam[i]})),
                "host_vs_gpu tgamma",
                hx_gam[i]
            );
        }
        // Correctly rounded IEEE-754 RNE cr_* checks (0-ULP host == GPU bit-identity).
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
            check_cr(g.sin_v, h_sin, ld_sin, 0ULL, "cr_sin", hx_cr_trig[i]);
            check_cr(g.cos_v, h_cos, ld_cos, 0ULL, "cr_cos", hx_cr_trig[i]);
        }
    }
}

namespace {

template <typename U>
__host__ __device__ double eval_exact33_fn(int id, double x_d, double y_d) {
    U x{x_d};
    U y{y_d};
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
            U s{};
            U c{};
            sincos(x, s, c);
            return static_cast<double>(s);
        }
        case 33: {
            U s{};
            U c{};
            sincos(x, s, c);
            return static_cast<double>(c);
        }
        case 34: {
            U s{};
            U c{};
            sincospi(x, s, c);
            return static_cast<double>(s);
        }
        case 35: {
            U s{};
            U c{};
            sincospi(x, s, c);
            return static_cast<double>(c);
        }
        default:
            return 0.0;
    }
}

template <typename U>
__global__ void
k_test_exact_rne_33(const int* ids, const uint64_t* xs, const uint64_t* ys, uint64_t* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double x = fp64_emu::detail::math::mp::bits_to_f64(xs[i]);
    double y = fp64_emu::detail::math::mp::bits_to_f64(ys[i]);
    out[i] = fp64_emu::detail::math::mp::f64_to_bits(eval_exact33_fn<U>(ids[i], x, y));
}

}  // namespace

TEST(Ufp64MathTest, CorrectlyRoundedRneExact33) {
    struct ExactCase {
        const char* name;
        int id;
        uint64_t bx;
        uint64_t by;
        uint64_t expected;
    };
    // Exact 0-ULP IEEE-754 RNE vectors verified against 400-1500-bit mpmath, including
    // worst-case TMD midpoints, subnormals, overflow boundaries, and fast-path stitch points.
    // clang-format off
    const ExactCase cases[] = {
        {"exp_tmd",      0, 0x3e09e9cbbfd6080bULL, 0x0000000000000000ULL, 0x3ff000000033d398ULL},
        {"exp2_sub",     1, 0xc090cbffffffffffULL, 0x0000000000000000ULL, 0x0000000000000001ULL},
        {"expm1_cut",    2, 0x4043526f5ad6ad8eULL, 0x0000000000000000ULL, 0x436aeffbf2276a89ULL},
        {"log_1e-16",    3, 0x3c9cd2b297d889bcULL, 0x0000000000000000ULL, 0xc0426bb1bbb55516ULL},
        {"log2_near1",   4, 0x3ff0a9eb35404a22ULL, 0x0000000000000000ULL, 0x3fae062a2be280bfULL},
        {"log10_near1",  5, 0x3fee865c8051a86cULL, 0x0000000000000000ULL, 0xbf94fd05ca03af28ULL},
        {"log1p_neg",    6, 0xbfe00e53731fa56aULL, 0x0000000000000000ULL, 0xbfe64af6c0a37ef5ULL},
        {"pow_3_34",     7, 0x4008000000000000ULL, 0x4041000000000000ULL, 0x434d9fe779881944ULL},
        {"pow_9_17.5",   7, 0x4022000000000000ULL, 0x4031800000000000ULL, 0x436637ed9b2612f3ULL},
        {"sin_2p1000",   8, 0x7e70000000000000ULL, 0x0000000000000000ULL, 0xbfc460b8ae1c886eULL},
        {"cos_2p1000",   9, 0x7e70000000000000ULL, 0x0000000000000000ULL, 0x3fef9785160c8815ULL},
        {"tan_2p1000",  10, 0x7e70000000000000ULL, 0x0000000000000000ULL, 0xbfc4a41d560c08ccULL},
        {"sinpi_small", 11, 0xbe33ef57e6367632ULL, 0x0000000000000000ULL, 0xbe4f505020b05356ULL},
        {"cospi_large", 12, 0x418addbf939c2898ULL, 0x0000000000000000ULL, 0x3fc386fb25f897e1ULL},
        {"atan",        13, 0x4003bc654eed886cULL, 0x0000000000000000ULL, 0x3ff2f8904763ce4eULL},
        {"atan2_under", 14, 0x01a56e1fc2f8f359ULL, 0x7e37e43c8800759cULL, 0x0000000000000000ULL},
        {"asin",        15, 0x3fe0c2f10219e36fULL, 0x0000000000000000ULL, 0x3fe1a44393097210ULL},
        {"acos",        16, 0x3fe5b3625d5df77aULL, 0x0000000000000000ULL, 0x3fea6af7299a1d8dULL},
        {"hypot_sub",   17, 0x0000000000000003ULL, 0x0000000000000004ULL, 0x0000000000000005ULL},
        {"cbrt_neg",    18, 0xc094bafd8951b800ULL, 0x0000000000000000ULL, 0xc025f9fee75534adULL},
        {"sinh_max",    19, 0x408633ce8fb9f87cULL, 0x0000000000000000ULL, 0x7feffffffffff93bULL},
        {"cosh_max",    20, 0x408633ce8fb9f87cULL, 0x0000000000000000ULL, 0x7feffffffffff93bULL},
        {"tanh",        21, 0x40096aea60654060ULL, 0x0000000000000000ULL, 0x3fefe38e82b0b3ceULL},
        {"asinh_1e100", 22, 0x54b249ad2594c37dULL, 0x0000000000000000ULL, 0x406cde73f84a4f2cULL},
        {"acosh_1e100", 23, 0x54b249ad2594c37dULL, 0x0000000000000000ULL, 0x406cde73f84a4f2cULL},
        {"atanh",       24, 0x3fe41b1b1f513bd5ULL, 0x0000000000000000ULL, 0x3fe7a2c006788fdcULL},
        {"erf_5.92",    25, 0x4017ae147ae147aeULL, 0x0000000000000000ULL, 0x3fefffffffffffffULL},
        {"erfc_1.245",  26, 0x3ff3ed66e2c78e9eULL, 0x0000000000000000ULL, 0x3fb403996484145dULL},
        {"normcdf_sub", 27, 0xc04339999999999aULL, 0x0000000000000000ULL, 0x0000000000000002ULL},
        {"erfinv_1e-8", 28, 0x3e518abe56e19540ULL, 0x0000000000000000ULL, 0x3e4f17a2b8dee728ULL},
        {"erfcinv_sub", 29, 0x0000000000000001ULL, 0x0000000000000000ULL, 0x403b369a6244e684ULL},
        {"lgamma_neg",  30, 0xc00921fb54442d18ULL, 0x0000000000000000ULL, 0x3f8fe5e672b2793aULL},
        {"tgamma_neg",  31, 0xc025f0f83153ec42ULL, 0x0000000000000000ULL, 0xbeaece49b6809c46ULL},
        {"sincos_s",    32, 0x7e70000000000000ULL, 0x0000000000000000ULL, 0xbfc460b8ae1c886eULL},
        {"sincos_c",    33, 0x7e70000000000000ULL, 0x0000000000000000ULL, 0x3fef9785160c8815ULL},
        {"sincospi_s",  34, 0xbe33ef57e6367632ULL, 0x0000000000000000ULL, 0xbe4f505020b05356ULL},
        {"sincospi_c",  35, 0x418addbf939c2898ULL, 0x0000000000000000ULL, 0x3fc386fb25f897e1ULL},
        // Deep 61-78-bit TMD worst-case midpoints (crossing Tier 1 Ziv boundaries into mpf):
        {"exp_tmd67",    0, 0x3fe75c28f5c29c29ULL, 0x0000000000000000ULL, 0x400099c3dc943820ULL},
        {"exp2_tmd73",   1, 0x3ff5eb851ebbb6d8ULL, 0x0000000000000000ULL, 0x4004ad7a296abcc8ULL},
        {"expm1_tmd70",  2, 0x3fcd70a3d70a40f6ULL, 0x0000000000000000ULL, 0x3fd08ce70e591f04ULL},
        {"log_tmd62",    3, 0x3ffbae147ae147e0ULL, 0x0000000000000000ULL, 0x3fe18a35e8792bc3ULL},
        {"log2_tmd72",   4, 0x4002f5c28f66fad5ULL, 0x0000000000000000ULL, 0x3ff3eb0eb16f8f56ULL},
        {"log10_tmd69",  5, 0x40095c28f5c3cccaULL, 0x0000000000000000ULL, 0x3fe008ad6f1356f7ULL},
        {"log1p_tmd61",  6, 0x3fd3d70a3d70a42bULL, 0x0000000000000000ULL, 0x3fd1481fe6d7350fULL},
        {"pow_tmd75",    7, 0x40010a3d70a4220dULL, 0x3ff5eb851eb851ecULL, 0x40068a744fb4f47dULL},
        {"sin_tmd72",    8, 0x3ff2147ae1490080ULL, 0x0000000000000000ULL, 0x3fecf0f1d4f0ac96ULL},
        {"cos_tmd71",    9, 0x3febd70a3d720b61ULL, 0x0000000000000000ULL, 0x3fe4a26b487e8e34ULL},
        {"tan_tmd71",   10, 0x3fe428f5c294311aULL, 0x0000000000000000ULL, 0x3fe754e869ab4cc3ULL},
        {"tan_smallr",  10, 0x4022f94193fb8654ULL, 0x0000000000000000ULL, 0x3fafcf891341c75eULL},
        {"sinpi_tmd77", 11, 0x3fd7ae147ae29700ULL, 0x0000000000000000ULL, 0x3fed5e3ef2e2e91cULL},
        {"cospi_tmd78", 12, 0x3fd28f5c28f61cd3ULL, 0x0000000000000000ULL, 0x3fe39cef40dd3c03ULL},
        {"atan_tmd68",  13, 0x3fea8f5c28f5e64eULL, 0x0000000000000000ULL, 0x3fe62b277398203bULL},
        {"atan_large",  13, 0x40a385e1fc87053fULL, 0x0000000000000000ULL, 0x3ff92057b89a5db8ULL},
        {"atan2_tmd66", 14, 0x3febd70a3d70a4fbULL, 0x3ff3ae147ae147aeULL, 0x3fe3b3287b7bb008ULL},
        {"asin_tmd74",  15, 0x3fe3851eb8598731ULL, 0x0000000000000000ULL, 0x3fe4fe72c7d08b6aULL},
        {"acos_tmd74",  16, 0x3fdb851eb85c981eULL, 0x0000000000000000ULL, 0x3ff20556defd4263ULL},
        {"hypot_tmd73", 17, 0x4000e147ae26a4d0ULL, 0x3ff5eb851eb851ecULL, 0x40042041bcf59283ULL},
        {"cbrt_tmd72",  18, 0x4005ae147ae14b22ULL, 0x0000000000000000ULL, 0x3ff64e9dfd40f2efULL},
        {"sinh_tmd72",  19, 0x3ff3ae147aea4088ULL, 0x0000000000000000ULL, 0x3ff9081019b46c6bULL},
        {"cosh_tmd71",  20, 0x3ff7851eb851f8aeULL, 0x0000000000000000ULL, 0x4002510f7bb38ad2ULL},
        {"tanh_tmd74",  21, 0x3fe947ae147dd057ULL, 0x0000000000000000ULL, 0x3fe511afd39bdc32ULL},
        {"asinh_tmd73", 22, 0x3ff4f5c28f625d21ULL, 0x0000000000000000ULL, 0x3ff15a3fc3d2f6c2ULL},
        {"acosh_tmd70", 23, 0x4001851eb8686fc5ULL, 0x0000000000000000ULL, 0x3ff6b98b9c8fcdb6ULL},
        {"atanh_tmd68", 24, 0x3fde147ae147e46aULL, 0x0000000000000000ULL, 0x3fe0527f06cd6142ULL},
        {"erf_tmd75",   25, 0x3fe6b851eb8a5960ULL, 0x0000000000000000ULL, 0x3fe5e8c7ba5fc7dfULL},
        {"erfc_tmd71",  26, 0x3ff87ae147ae38a5ULL, 0x0000000000000000ULL, 0x3f9f372494014c09ULL},
        {"erfc_22.95",  26, 0x4036f2db837eecccULL, 0x0000000000000000ULL, 0x101d3e6c9c65b6eeULL},
        {"normcdf_t72", 27, 0xbffbae147ae34bbaULL, 0x0000000000000000ULL, 0x3fa568cb3108a3d5ULL},
        {"erfinv_t73",  28, 0x3fe0f5c28f5ff6d5ULL, 0x0000000000000000ULL, 0x3fe0590bb3421090ULL},
        {"erfcinv_t72", 29, 0x3fd7ae147ae982a0ULL, 0x0000000000000000ULL, 0x3fe448edacd09932ULL},
        {"lgamma_t72",  30, 0x400dae147ae4d969ULL, 0x0000000000000000ULL, 0x3ff709411929f6a2ULL},
        {"tgamma_t67",  31, 0x4010851eb851ff86ULL, 0x0000000000000000ULL, 0x401c5302a3477cddULL},
    };
    // clang-format on

    constexpr std::size_t n = sizeof(cases) / sizeof(cases[0]);
    std::vector<int> h_ids(n);
    std::vector<uint64_t> h_xs(n);
    std::vector<uint64_t> h_ys(n);
    for (std::size_t i = 0; i < n; ++i) {
        h_ids[i] = cases[i].id;
        h_xs[i] = cases[i].bx;
        h_ys[i] = cases[i].by;
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_ids = cuda::make_buffer<int>(stream, pool, n, cuda::no_init);
    auto d_xs = cuda::make_buffer<uint64_t>(stream, pool, n, cuda::no_init);
    auto d_ys = cuda::make_buffer<uint64_t>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<uint64_t>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{h_ids}, cuda::std::span<int>{d_ids.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const uint64_t>{h_xs}, cuda::std::span<uint64_t>{d_xs.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const uint64_t>{h_ys}, cuda::std::span<uint64_t>{d_ys.data(), n}
    );
    cuda::launch(
        stream,
        cuda::distribute<64>(n),
        k_test_exact_rne_33<ufp64>,
        d_ids.data(),
        d_xs.data(),
        d_ys.data(),
        d_out.data(),
        static_cast<int>(n)
    );
    std::vector<uint64_t> gpu_out(n);
    cuda::copy_bytes(
        stream, cuda::std::span<const uint64_t>{d_out.data(), n}, cuda::std::span<uint64_t>{gpu_out}
    );
    stream.sync();

    for (std::size_t i = 0; i < n; ++i) {
        const uint64_t host_out = std::bit_cast<uint64_t>(eval_exact33_fn<ufp64>(
            cases[i].id, std::bit_cast<double>(cases[i].bx), std::bit_cast<double>(cases[i].by)
        ));
        EXPECT_EQ(gpu_out[i], cases[i].expected) << "GPU 0-ULP RNE mismatch on " << cases[i].name;
        EXPECT_EQ(host_out, cases[i].expected) << "Host 0-ULP RNE mismatch on " << cases[i].name;
    }
}
