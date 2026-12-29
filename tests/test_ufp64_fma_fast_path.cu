// Checks the rounding of the integer fast path of fma.
//
// fma takes the fallback per lane when a lane is cold. This translation unit invokes
// detail::unpacked::fma with a poisoning fallback returning NaN: any NaN result means that lane
// left the fast path.

#include <cuda_runtime.h>

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <gtest/gtest.h>

#include <bit>
#include <cfenv>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <random>
#include <vector>

#include <fp64_emu/ufp64.cuh>

using namespace fp64_emu;

namespace {

struct PoisonFmaFallback {
    __device__ __forceinline__ static ufp64 fma(ufp64, ufp64, ufp64) {
        return ufp64::from_raw(ufp64::one_mantissa, detail::unpacked::kNaN);
    }
};

constexpr int kBlockSize = 256;
constexpr int kLanes = 48 * kBlockSize;

struct Triple {
    double a, b, c;
};

__global__ void k_fma_presplit_poison(
    const Triple* in,
    const uint8_t* carry_mask,
    double* out,
    uint8_t* valid,
    int n
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    auto maybe_carry = [](ufp64 u, bool carry) {
        // Exercises |m| == 2^61 carry states (exact power-of-two doubles have |m| == 2^60).
        if (!carry || !std::isfinite(u.exp)) return u;
        if (u.m == (1LL << 60)) return ufp64::from_raw(1LL << 61, u.exp - 1.0f);
        if (u.m == -(1LL << 60)) return ufp64::from_raw(-(1LL << 61), u.exp - 1.0f);
        return u;
    };
    const uint8_t cm = carry_mask[i];
    ufp64 ua = maybe_carry(ufp64(in[i].a), (cm & 1u) != 0u);
    ufp64 ub = maybe_carry(ufp64(in[i].b), (cm & 2u) != 0u);
    ufp64 uc = maybe_carry(ufp64(in[i].c), (cm & 4u) != 0u);
    int32_t a0 = static_cast<int32_t>(ua.m);
    int32_t a1 = detail::ptx::balanced_hi(ua.m);
    int32_t b0 = static_cast<int32_t>(ub.m);
    int32_t b1 = detail::ptx::balanced_hi(ub.m);
    ufp64 r = detail::unpacked::fma_presplit<ufp64, PoisonFmaFallback>(
        a0, a1, __fadd_rn(ua.exp, 4.0f), b0, b1, ub.exp, uc
    );
    out[i] = static_cast<double>(r);
    const uint64_t abs_m =
        (r.m < 0) ? (0ULL - static_cast<uint64_t>(r.m)) : static_cast<uint64_t>(r.m);
    bool ok = (abs_m >= (1ULL << 60)) && (abs_m <= (1ULL << 61)) && ((r.m & 0xFFLL) == 0LL);
    valid[i] = ok ? 1u : 0u;
}

__global__ void
k_fma_and_presplit_specials(const double* vals, int nv, unsigned long long* mismatches) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    int total = nv * nv * nv;
    if (idx >= total) return;
    double a = vals[idx / (nv * nv)];
    double b = vals[(idx / nv) % nv];
    double c = vals[idx % nv];
    double ref = __fma_rn(a, b, c);
    uint64_t ref_bits = static_cast<uint64_t>(__double_as_longlong(ref));
    bool ref_nan = std::isnan(ref);

    ufp64 ua(a), ub(b), uc(c);
    double r1 = static_cast<double>(fma(ua, ub, uc));
    int32_t a0 = static_cast<int32_t>(ua.m);
    int32_t a1 = detail::ptx::balanced_hi(ua.m);
    int32_t b0 = static_cast<int32_t>(ub.m);
    int32_t b1 = detail::ptx::balanced_hi(ub.m);
    double r2 =
        static_cast<double>(fma_presplit(a0, a1, __fadd_rn(ua.exp, 4.0f), b0, b1, ub.exp, uc));
    auto match = [&](double got) {
        if (ref_nan) return std::isnan(got);
        return static_cast<uint64_t>(__double_as_longlong(got)) == ref_bits;
    };
    if (!match(r1) || !match(r2)) atomicAdd(mismatches, 1ULL);
}

// A hand-written kernel fixes which inputs share a warp: element i is lane i % 32 of warp i / 32.
__global__ void k_fma_fast_path(const Triple* in, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = static_cast<double>(detail::unpacked::fma<ufp64, PoisonFmaFallback>(
        ufp64(in[i].a), ufp64(in[i].b), ufp64(in[i].c)
    ));
}

std::vector<double> run_fma(const std::vector<Triple>& in) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    int n = static_cast<int>(in.size());
    auto d_in = cuda::make_buffer<Triple>(stream, pool, in.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, in.size(), cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const Triple>{in}, cuda::std::span<Triple>{d_in.data(), d_in.size()}
    );
    cuda::launch(
        stream, cuda::distribute<kBlockSize>(n), k_fma_fast_path, d_in.data(), d_out.data(), n
    );
    std::vector<double> out(in.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), d_out.size()},
        cuda::std::span<double>{out}
    );
    stream.sync();
    return out;
}

// Volatile operands keep the compiler from reusing a result across rounding modes.
double fma_rounded(const Triple& t, int mode) {
    volatile double a = t.a, b = t.b, c = t.c;
    std::fesetround(mode);
    volatile double r = std::fma(a, b, c);
    std::fesetround(FE_TONEAREST);
    return r;
}

struct Corpus {
    std::vector<Triple> in;
    // Constructed results of the leading directed lanes.
    std::vector<double> directed;
};

Corpus make_corpus() {
    std::mt19937_64 rng(0x20261223);  // NOLINT(cert-msc51-cpp)
    auto pick = [&](int lo, int hi) {
        return std::uniform_int_distribution<int>(lo, hi)(rng);
    };
    auto sign = [&] {
        return (rng() & 1u) != 0u ? -1.0 : 1.0;
    };
    auto mantissa = [&] {
        return 1.0 + std::ldexp(static_cast<double>(rng() >> 12), -52);
    };

    Corpus corpus;
    auto add_directed = [&](double a, double b, double c, double r) {
        int x = pick(-200, 200);
        int y = pick(-200, 200);
        corpus.in.push_back({std::ldexp(a, x), std::ldexp(b, y), std::ldexp(c, x + y)});
        corpus.directed.push_back(std::ldexp(r, x + y));
    };

    // Exact results 2^-(j+1) ULP above (side = 1) or below (side = -1) a rounding midpoint. The
    // fallback band is within 2^-20 ULP of the midpoint.
    for (int rep = 0; rep < 8; ++rep) {
        for (int j = 10; j <= 18; ++j) {
            for (double s : {1.0, -1.0}) {
                for (double side : {1.0, -1.0}) {
                    for (double op : {1.0, -1.0}) {
                        // Addend larger: c +- half_ulp * (1 + side * 2^-j).
                        double c = mantissa();
                        if (c < 1.25 || c > 1.75) c = 1.5 + std::ldexp(pick(-1000, 1000), -52);
                        double r = side > 0.0 ? std::nextafter(c, op > 0.0 ? 2.0 : 1.0) : c;
                        add_directed(
                            s * (1.0 + side * std::ldexp(1.0, -j)),
                            std::ldexp(1.0, -53),
                            s * op * c,
                            s * op * r
                        );
                    }
                    // Product larger: (1 + 2^-k)(1 + 2^-(53-k)) is a midpoint; c moves it off.
                    int k = pick(1, 52);
                    double below = 1.0 + std::ldexp(1.0, -k) + std::ldexp(1.0, k - 53);
                    add_directed(
                        s * (1.0 + std::ldexp(1.0, -k)),
                        1.0 + std::ldexp(1.0, k - 53),
                        s * side * std::ldexp(1.0, -53 - j),
                        s * (side > 0.0 ? below + std::ldexp(1.0, -52) : below)
                    );
                }
                // Rounding up carries into the next binade, addend larger and product larger.
                double top = 2.0 - std::ldexp(1.0, -52);
                double tail = std::ldexp(1.0 + std::ldexp(1.0, -j), -53);
                add_directed(s * tail, 1.0, s * top, s * 2.0);
                add_directed(s * top, 1.0, s * tail, s * 2.0);
            }
        }
    }

    // Random lanes. diff = e_a + e_b + 4 - e_c is the alignment exponent difference of fma:
    // its magnitude is the shift count and its sign selects the shifted operand.
    constexpr int kShift[][2] = {
        {0, 0}, {1, 8}, {-8, -1}, {9, 31}, {-31, -9}, {32, 63}, {-63, -32}, {64, 120}, {-120, -64}
    };
    for (int i = 0; static_cast<int>(corpus.in.size()) < kLanes; ++i) {
        const auto& range = kShift[i % 9];
        int ea = pick(-200, 200);
        int eb = pick(-200, 200);
        int ec = ea + eb + 4 - pick(range[0], range[1]);
        corpus.in.push_back(
            {std::ldexp(sign() * mantissa(), ea),
             std::ldexp(sign() * mantissa(), eb),
             std::ldexp(sign() * mantissa(), ec)}
        );
    }
    return corpus;
}

TEST(Ufp64FmaFastPath, CorrectlyRounded) {
    Corpus corpus = make_corpus();
    ASSERT_EQ(corpus.in.size(), static_cast<std::size_t>(kLanes));
    std::vector<double> out = run_fma(corpus.in);

    // Inexact results by [result negative][effective subtraction][magnitude rounded up].
    int rounded[2][2][2] = {};
    int product_larger = 0;
    int addend_larger = 0;
    int carries = 0;
    int fallbacks = 0;
    int wrong = 0;
    for (std::size_t i = 0; i < corpus.in.size(); ++i) {
        const Triple& t = corpus.in[i];
        double ref = std::fma(t.a, t.b, t.c);
        if (i < corpus.directed.size()) {
            ASSERT_EQ(ref, corpus.directed[i]) << "directed lane " << i << " is misconstructed";
        }
        double down = fma_rounded(t, FE_DOWNWARD);
        double up = fma_rounded(t, FE_UPWARD);
        bool subtract = std::signbit(t.a * t.b) != std::signbit(t.c);
        if (down != up) {
            double toward_zero = std::signbit(ref) ? up : down;
            bool away = ref != toward_zero;
            ++rounded[std::signbit(ref)][subtract][away];
            if (away && std::ilogb(ref) > std::ilogb(toward_zero)) ++carries;
        }
        ++(std::fabs(t.a * t.b) > std::fabs(t.c) ? product_larger : addend_larger);

        if (std::isnan(out[i])) {
            if (++fallbacks <= 3) {
                ADD_FAILURE() << "FALLBACK (poisoned __fma_rn) in warp " << i / 32 << " lane "
                              << i % 32 << std::hexfloat << ": fma(" << t.a << ", " << t.b << ", "
                              << t.c << ")";
            }
        } else if (std::bit_cast<uint64_t>(out[i]) != std::bit_cast<uint64_t>(ref)) {
            if (++wrong <= 3) {
                ADD_FAILURE() << "WRONG ROUNDING at lane " << i << std::hexfloat << ": fma(" << t.a
                              << ", " << t.b << ", " << t.c << ") = " << out[i] << ", expected "
                              << ref;
            }
        }
    }
    EXPECT_EQ(fallbacks, 0) << "lanes that left the fast path";
    EXPECT_EQ(wrong, 0) << "wrongly rounded lanes";

    // Sensitivity of the corpus.
    for (int negative = 0; negative < 2; ++negative) {
        for (int subtract = 0; subtract < 2; ++subtract) {
            for (int away = 0; away < 2; ++away) {
                EXPECT_GE(rounded[negative][subtract][away], 500)
                    << "negative=" << negative << " subtract=" << subtract << " away=" << away;
            }
        }
    }
    EXPECT_GE(product_larger, 2000);
    EXPECT_GE(addend_larger, 2000);
    EXPECT_GE(carries, 100);
}

// One cold lane takes the fallback without pulling the rest of its warp off the fast path.
TEST(Ufp64FmaFastPath, ColdLanePoisonsOnlyItself) {
    std::vector<Triple> warp = make_corpus().in;
    warp.resize(32);
    // 1 * 2^-53 + 1 is an exact tie, which the fast path leaves to the fallback.
    warp[7] = {1.0, std::ldexp(1.0, -53), 1.0};
    std::vector<double> out = run_fma(warp);
    for (std::size_t lane = 0; lane < out.size(); ++lane) {
        if (lane == 7) {
            EXPECT_TRUE(std::isnan(out[lane])) << "expected fallback in lane " << lane;
        } else {
            double ref = std::fma(warp[lane].a, warp[lane].b, warp[lane].c);
            EXPECT_FALSE(std::isnan(out[lane])) << "unexpected fallback in lane " << lane;
            EXPECT_EQ(std::bit_cast<uint64_t>(out[lane]), std::bit_cast<uint64_t>(ref))
                << "wrong result in lane " << lane;
        }
    }
}

// Zero-product and zero-addend inputs resolve in fma_presplit_fallback without calling
// Fallback::fma (skipping SoftFloat 3e), including |m| == 2^61 carry states and exact ties.
TEST(Ufp64FmaFastPath, PresplitZeroPathsAvoidFallbackAndMatchIEEE) {
    const double zeros[] = {0.0, -0.0};
    const double finites[] = {
        1.0,
        -1.0,
        2.0,
        -2.0,
        1.5,
        -1.5,
        1.0 + std::ldexp(1.0, -52),
        1.0 + std::ldexp(1.0, -51),
        std::ldexp(1.0, -1074),
        -std::ldexp(1.0, -1022),
    };
    const double infs[] = {
        std::numeric_limits<double>::infinity(),
        -std::numeric_limits<double>::infinity(),
    };

    std::vector<Triple> cases;
    std::vector<uint8_t> masks;
    auto push = [&](double a, double b, double c, uint8_t m) {
        cases.push_back({a, b, c});
        masks.push_back(m);
    };

    // 0 * finite + {+-0, finite, subnormal, +-Inf} (and swapped factor order)
    for (double z : zeros) {
        for (double f : finites) {
            for (double c0 : zeros) {
                push(z, f, c0, 0);
                push(f, z, c0, 0);
            }
            for (double cf : finites) {
                push(z, f, cf, 4);
                push(f, z, cf, 4);
            }
            for (double ci : infs) {
                push(z, f, ci, 0);
                push(f, z, ci, 0);
            }
        }
        for (double z2 : zeros) {
            for (double c0 : zeros) push(z, z2, c0, 0);
        }
    }
    // Normal finite * finite + +-0 (exact ties and |m| == 2^61 carry states)
    for (double a : finites) {
        if (std::fabs(a) < 1e-100) continue;
        for (double b : finites) {
            if (std::fabs(b) < 1e-100) continue;
            for (double z : zeros) {
                push(a, b, z, 0);
                push(a, b, z, 1);
                push(a, b, z, 2);
                push(a, b, z, 3);
            }
        }
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    const int n = static_cast<int>(cases.size());
    auto d_in = cuda::make_buffer<Triple>(stream, pool, cases.size(), cuda::no_init);
    auto d_mask = cuda::make_buffer<uint8_t>(stream, pool, masks.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, cases.size(), cuda::no_init);
    auto d_valid = cuda::make_buffer<uint8_t>(stream, pool, cases.size(), cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const Triple>{cases},
        cuda::std::span<Triple>{d_in.data(), d_in.size()}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint8_t>{masks},
        cuda::std::span<uint8_t>{d_mask.data(), d_mask.size()}
    );
    cuda::launch(
        stream,
        cuda::distribute<kBlockSize>(n),
        k_fma_presplit_poison,
        d_in.data(),
        d_mask.data(),
        d_out.data(),
        d_valid.data(),
        n
    );
    std::vector<double> out(cases.size());
    std::vector<uint8_t> valid(cases.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_out.data(), d_out.size()},
        cuda::std::span<double>{out}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint8_t>{d_valid.data(), d_valid.size()},
        cuda::std::span<uint8_t>{valid}
    );
    stream.sync();

    for (std::size_t i = 0; i < cases.size(); ++i) {
        const double ref = std::fma(cases[i].a, cases[i].b, cases[i].c);
        ASSERT_EQ(valid[i], 1u) << "invalid ufp64 at case " << i;
        ASSERT_FALSE(std::isnan(out[i]))
            << "unexpected Fallback::fma call at case " << i << ": fma(" << cases[i].a << ", "
            << cases[i].b << ", " << cases[i].c << ")";
        EXPECT_EQ(std::bit_cast<uint64_t>(out[i]), std::bit_cast<uint64_t>(ref))
            << "mismatch at case " << i << ": fma(" << cases[i].a << ", " << cases[i].b << ", "
            << cases[i].c << ")";
    }
}

// Exhaustive 18^3 special-value sweep covering signed zeros, subnormals, overflow, underflow, Inf,
// and NaN for both shipped fma and fma_presplit.
TEST(Ufp64FmaFastPath, SpecialsSweepExact) {
    const std::vector<double> vals = {
        0.0,
        -0.0,
        1.0,
        -1.0,
        1.5,
        -1.5,
        1.0 + std::ldexp(1.0, -52),
        -(1.0 + std::ldexp(1.0, -52)),
        std::ldexp(1.0, -1074),
        -std::ldexp(1.0, -1074),
        std::ldexp(1.0, -1022),
        -std::ldexp(1.0, -1022),
        std::ldexp(1.0, -600),
        -std::ldexp(1.0, -600),
        std::ldexp(1.0, 600),
        -std::ldexp(1.0, 600),
        std::numeric_limits<double>::infinity(),
        -std::numeric_limits<double>::infinity(),
        std::numeric_limits<double>::quiet_NaN(),
    };
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_vals = cuda::make_buffer<double>(stream, pool, vals.size(), cuda::no_init);
    auto d_mism = cuda::make_buffer<unsigned long long>(stream, pool, 1, cuda::no_init);
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{vals},
        cuda::std::span<double>{d_vals.data(), d_vals.size()}
    );
    cuda::fill_bytes(stream, cuda::std::span<unsigned long long>{d_mism.data(), 1}, 0);
    const int nv = static_cast<int>(vals.size());
    const int total = nv * nv * nv;
    cuda::launch(
        stream,
        cuda::distribute<kBlockSize>(total),
        k_fma_and_presplit_specials,
        d_vals.data(),
        nv,
        d_mism.data()
    );
    unsigned long long mism = 1;
    cuda::copy_bytes(
        stream,
        cuda::std::span<const unsigned long long>{d_mism.data(), 1},
        cuda::std::span<unsigned long long>{&mism, 1}
    );
    stream.sync();
    EXPECT_EQ(mism, 0ULL);
}

}  // namespace
