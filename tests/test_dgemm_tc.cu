#include <fp64_emu/dgemm.cuh>
#include <fp64_emu/dgemm_tc.cuh>
#include "experimental/dgemm_tc_grade_a.cuh"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <cublas_v2.h>
#include <gtest/gtest.h>

#include <algorithm>
#include <bit>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <limits>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

namespace {

struct cublas_guard {
    cublasHandle_t handle = nullptr;
    cublas_guard() {
        const auto st = cublasCreate(&handle);
        if (st != CUBLAS_STATUS_SUCCESS) {
            throw std::runtime_error("cublasCreate failed");
        }
    }
    ~cublas_guard() {
        if (handle != nullptr) cublasDestroy(handle);
    }
    cublas_guard(const cublas_guard&) = delete;
    cublas_guard& operator=(const cublas_guard&) = delete;
};

// Exact host Kulisch superaccumulator (138 radix-2^32 signed limbs) for true fl(A * B).
double exact_host_dot(
    const double* a_ptr,
    std::ptrdiff_t a_stride,
    const double* b_ptr,
    std::ptrdiff_t b_stride,
    int K
) {
    constexpr int kBitBase = -2272;
    constexpr int kBuckets = 138;
    int64_t acc[kBuckets] = {};
    bool has_nan = false, has_pos_inf = false, has_neg_inf = false;

    for (int k = 0; k < K; ++k) {
        const double av = a_ptr[static_cast<std::ptrdiff_t>(k) * a_stride];
        const double bv = b_ptr[static_cast<std::ptrdiff_t>(k) * b_stride];
        const auto ab = std::bit_cast<uint64_t>(av);
        const auto bb = std::bit_cast<uint64_t>(bv);
        const auto ae = static_cast<uint32_t>((ab >> 52) & 0x7FFULL);
        const auto be = static_cast<uint32_t>((bb >> 52) & 0x7FFULL);
        const uint64_t af = ab & 0x000FFFFFFFFFFFFFULL;
        const uint64_t bf = bb & 0x000FFFFFFFFFFFFFULL;
        const bool az = (ae == 0u && af == 0ULL);
        const bool bz = (be == 0u && bf == 0ULL);
        const bool an = (ae == 0x7FFu && af != 0ULL);
        const bool bn = (be == 0x7FFu && bf != 0ULL);
        const bool ai = (ae == 0x7FFu && af == 0ULL);
        const bool bi = (be == 0x7FFu && bf == 0ULL);
        if (an || bn || (ai && bz) || (bi && az)) {
            has_nan = true;
            continue;
        }
        if (ai || bi) {
            if (((ab ^ bb) >> 63) != 0ULL)
                has_neg_inf = true;
            else
                has_pos_inf = true;
            continue;
        }
        if (az || bz) continue;

        auto decompose = [](uint64_t bits, int32_t& e_out, uint64_t& m_out) {
            const auto er = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
            const uint64_t fr = bits & 0x000FFFFFFFFFFFFFULL;
            if (er == 0u) {
                const int lz = std::countl_zero(fr);
                const int sh = lz - 11;
                m_out = fr << sh;
                e_out = -1022 - sh;
            } else {
                m_out = fr | (1ULL << 52);
                e_out = static_cast<int32_t>(er) - 1023;
            }
        };
        int32_t ea = 0, eb = 0;
        uint64_t ma = 0, mb = 0;
        decompose(ab, ea, ma);
        decompose(bb, eb, mb);
        const bool p_neg = (((ab ^ bb) >> 63) != 0ULL);
        const unsigned __int128 prod = static_cast<unsigned __int128>(ma) * mb;
        const auto p_lo = static_cast<uint64_t>(prod);
        const auto p_hi = static_cast<uint64_t>(prod >> 64);

        const int bit_pos = (ea + eb - 104) - kBitBase;
        const int idx = bit_pos >> 5;
        const int rem = bit_pos & 31;
        const uint64_t s0 = p_lo << rem;
        const uint64_t s1 = (rem == 0) ? p_hi : ((p_hi << rem) | (p_lo >> (64 - rem)));
        const uint64_t s2 = (rem <= 22) ? 0ULL : (p_hi >> (64 - rem));
        const uint32_t w[5] = {
            static_cast<uint32_t>(s0),
            static_cast<uint32_t>(s0 >> 32),
            static_cast<uint32_t>(s1),
            static_cast<uint32_t>(s1 >> 32),
            static_cast<uint32_t>(s2),
        };
        for (int t = 0; t < 5; ++t) {
            acc[idx + t] += p_neg ? -static_cast<int64_t>(w[t]) : static_cast<int64_t>(w[t]);
        }
    }

    if (has_nan || (has_pos_inf && has_neg_inf)) return std::numeric_limits<double>::quiet_NaN();
    if (has_pos_inf) return std::numeric_limits<double>::infinity();
    if (has_neg_inf) return -std::numeric_limits<double>::infinity();

    uint32_t u[kBuckets];
    int64_t carry = 0;
    for (int b = 0; b < kBuckets; ++b) {
        const int64_t v = acc[b] + carry;
        u[b] = static_cast<uint32_t>(v & 0xFFFFFFFFLL);
        carry = v >> 32;
    }
    const bool neg = (carry < 0);
    if (neg) {
        uint64_t borrow = 0ULL;
        for (unsigned int& b : u) {
            const uint64_t diff = (0ULL - static_cast<uint64_t>(b)) - borrow;
            b = static_cast<uint32_t>(diff);
            borrow = (diff >> 63) & 1ULL;
        }
    }
    int top_b = -1;
    for (int b = kBuckets - 1; b >= 0; --b) {
        if (u[b] != 0u) {
            top_b = b;
            break;
        }
    }
    if (top_b < 0) return 0.0;

    const int lz = std::countl_zero(u[top_b]);
    int32_t exp_true = kBitBase + top_b * 32 + (31 - lz);
    const uint32_t u0 = u[top_b];
    const uint32_t u1 = (top_b >= 1) ? u[top_b - 1] : 0u;
    const uint32_t u2 = (top_b >= 2) ? u[top_b - 2] : 0u;
    uint64_t top64 = 0ULL;
    bool tail_sticky = false;
    if (lz == 0) {
        top64 = (static_cast<uint64_t>(u0) << 32) | u1;
        tail_sticky = (u2 != 0u);
    } else {
        top64 = (static_cast<uint64_t>(u0) << (32 + lz)) | (static_cast<uint64_t>(u1) << lz) |
                (static_cast<uint64_t>(u2) >> (32 - lz));
        tail_sticky = ((u2 << lz) != 0u);
    }
    for (int b = 0; b <= top_b - 3; ++b) {
        if (u[b] != 0u) {
            tail_sticky = true;
            break;
        }
    }

    const uint64_t sign_bit = neg ? 0x8000000000000000ULL : 0ULL;
    if (exp_true > 1023) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
    if (exp_true >= -1022) {
        uint64_t sig = top64 >> 11;
        const bool rb = (top64 & 0x400ULL) != 0ULL;
        const bool st = ((top64 & 0x3FFULL) != 0ULL) || tail_sticky;
        if (rb && (st || ((sig & 1ULL) != 0ULL))) {
            ++sig;
            if (sig == (1ULL << 53)) {
                sig >>= 1;
                ++exp_true;
            }
        }
        if (exp_true > 1023) return std::bit_cast<double>(sign_bit | 0x7FF0000000000000ULL);
        return std::bit_cast<double>(
            sign_bit | (static_cast<uint64_t>(exp_true + 1023) << 52) |
            (sig & 0x000FFFFFFFFFFFFFULL)
        );
    }
    const int32_t sub_sh = -1022 - exp_true;
    if (sub_sh > 53) return std::bit_cast<double>(sign_bit);
    uint64_t sig = 0ULL;
    bool rb = false, st = false;
    if (sub_sh == 53) {
        rb = true;
        st = ((top64 & 0x7FFFFFFFFFFFFFFFULL) != 0ULL) || tail_sticky;
    } else {
        const int shift = 11 + sub_sh;
        sig = top64 >> shift;
        rb = ((top64 >> (shift - 1)) & 1ULL) != 0ULL;
        st = ((top64 & ((1ULL << (shift - 1)) - 1ULL)) != 0ULL) || tail_sticky;
    }
    if (rb && (st || ((sig & 1ULL) != 0ULL))) ++sig;
    return std::bit_cast<double>(sign_bit | sig);
}

// Independent host exact Kulisch [fl_RD(dot), fl_RU(dot)] oracle (138 radix-2^32 signed limbs).
void exact_host_dot_interval(
    const double* a_ptr,
    std::ptrdiff_t a_stride,
    const double* b_ptr,
    std::ptrdiff_t b_stride,
    int K,
    double& out_lo,
    double& out_hi
) {
    constexpr int kBitBase = -2272;
    constexpr int kBuckets = 138;
    int64_t acc[kBuckets] = {};
    bool has_nan = false, has_pos_inf = false, has_neg_inf = false;

    for (int k = 0; k < K; ++k) {
        const double av = a_ptr[static_cast<std::ptrdiff_t>(k) * a_stride];
        const double bv = b_ptr[static_cast<std::ptrdiff_t>(k) * b_stride];
        const auto ab = std::bit_cast<uint64_t>(av);
        const auto bb = std::bit_cast<uint64_t>(bv);
        const auto ae = static_cast<uint32_t>((ab >> 52) & 0x7FFULL);
        const auto be = static_cast<uint32_t>((bb >> 52) & 0x7FFULL);
        const uint64_t af = ab & 0x000FFFFFFFFFFFFFULL;
        const uint64_t bf = bb & 0x000FFFFFFFFFFFFFULL;
        const bool az = (ae == 0u && af == 0ULL);
        const bool bz = (be == 0u && bf == 0ULL);
        const bool an = (ae == 0x7FFu && af != 0ULL);
        const bool bn = (be == 0x7FFu && bf != 0ULL);
        const bool ai = (ae == 0x7FFu && af == 0ULL);
        const bool bi = (be == 0x7FFu && bf == 0ULL);
        if (an || bn || (ai && bz) || (bi && az)) {
            has_nan = true;
            continue;
        }
        if (ai || bi) {
            if (((ab ^ bb) >> 63) != 0ULL)
                has_neg_inf = true;
            else
                has_pos_inf = true;
            continue;
        }
        if (az || bz) continue;

        auto decompose = [](uint64_t bits, int32_t& e_out, uint64_t& m_out) {
            const auto er = static_cast<uint32_t>((bits >> 52) & 0x7FFULL);
            const uint64_t fr = bits & 0x000FFFFFFFFFFFFFULL;
            if (er == 0u) {
                const int lz = std::countl_zero(fr);
                const int sh = lz - 11;
                m_out = fr << sh;
                e_out = -1022 - sh;
            } else {
                m_out = fr | (1ULL << 52);
                e_out = static_cast<int32_t>(er) - 1023;
            }
        };
        int32_t ea = 0, eb = 0;
        uint64_t ma = 0, mb = 0;
        decompose(ab, ea, ma);
        decompose(bb, eb, mb);
        const bool p_neg = (((ab ^ bb) >> 63) != 0ULL);
        const unsigned __int128 prod = static_cast<unsigned __int128>(ma) * mb;
        const auto p_lo = static_cast<uint64_t>(prod);
        const auto p_hi = static_cast<uint64_t>(prod >> 64);

        const int bit_pos = (ea + eb - 104) - kBitBase;
        const int idx = bit_pos >> 5;
        const int rem = bit_pos & 31;
        const uint64_t s0 = p_lo << rem;
        const uint64_t s1 = (rem == 0) ? p_hi : ((p_hi << rem) | (p_lo >> (64 - rem)));
        const uint64_t s2 = (rem <= 22) ? 0ULL : (p_hi >> (64 - rem));
        const uint32_t w[5] = {
            static_cast<uint32_t>(s0),
            static_cast<uint32_t>(s0 >> 32),
            static_cast<uint32_t>(s1),
            static_cast<uint32_t>(s1 >> 32),
            static_cast<uint32_t>(s2),
        };
        for (int t = 0; t < 5; ++t) {
            acc[idx + t] += p_neg ? -static_cast<int64_t>(w[t]) : static_cast<int64_t>(w[t]);
        }
    }

    if (has_nan || (has_pos_inf && has_neg_inf)) {
        out_lo = std::numeric_limits<double>::quiet_NaN();
        out_hi = out_lo;
        return;
    }
    if (has_pos_inf) {
        out_lo = std::numeric_limits<double>::infinity();
        out_hi = out_lo;
        return;
    }
    if (has_neg_inf) {
        out_lo = -std::numeric_limits<double>::infinity();
        out_hi = out_lo;
        return;
    }

    uint32_t u[kBuckets];
    int64_t carry = 0;
    for (int b = 0; b < kBuckets; ++b) {
        const int64_t v = acc[b] + carry;
        u[b] = static_cast<uint32_t>(v & 0xFFFFFFFFLL);
        carry = v >> 32;
    }
    const bool neg = (carry < 0);
    if (neg) {
        uint64_t borrow = 0ULL;
        for (unsigned int& b : u) {
            const uint64_t diff = (0ULL - static_cast<uint64_t>(b)) - borrow;
            b = static_cast<uint32_t>(diff);
            borrow = (diff >> 63) & 1ULL;
        }
    }
    int top_b = -1;
    for (int b = kBuckets - 1; b >= 0; --b) {
        if (u[b] != 0u) {
            top_b = b;
            break;
        }
    }
    if (top_b < 0) {
        out_lo = 0.0;
        out_hi = 0.0;
        return;
    }

    const int lz = std::countl_zero(u[top_b]);
    const int32_t exp_true = kBitBase + top_b * 32 + (31 - lz);
    const uint32_t u0 = u[top_b];
    const uint32_t u1 = (top_b >= 1) ? u[top_b - 1] : 0u;
    const uint32_t u2 = (top_b >= 2) ? u[top_b - 2] : 0u;
    uint64_t top64 = 0ULL;
    bool tail_sticky = false;
    if (lz == 0) {
        top64 = (static_cast<uint64_t>(u0) << 32) | u1;
        tail_sticky = (u2 != 0u);
    } else {
        top64 = (static_cast<uint64_t>(u0) << (32 + lz)) | (static_cast<uint64_t>(u1) << lz) |
                (static_cast<uint64_t>(u2) >> (32 - lz));
        tail_sticky = ((u2 << lz) != 0u);
    }
    for (int b = 0; b <= top_b - 3; ++b) {
        if (u[b] != 0u) {
            tail_sticky = true;
            break;
        }
    }

    const uint64_t sign_bit = neg ? 0x8000000000000000ULL : 0ULL;
    uint64_t bits_rz = 0ULL;
    uint64_t bits_ra = 0ULL;
    if (exp_true > 1023) {
        bits_rz = sign_bit | 0x7FEFFFFFFFFFFFFFULL;
        bits_ra = sign_bit | 0x7FF0000000000000ULL;
    } else if (exp_true >= -1022) {
        const uint64_t sig = top64 >> 11;
        const bool inexact = ((top64 & 0x7FFULL) != 0ULL) || tail_sticky;
        bits_rz = sign_bit | (static_cast<uint64_t>(exp_true + 1023) << 52) |
                  (sig & 0x000FFFFFFFFFFFFFULL);
        bits_ra = inexact ? (bits_rz + 1ULL) : bits_rz;
    } else {
        const int32_t sub_sh = -1022 - exp_true;
        if (sub_sh > 52) {
            bits_rz = sign_bit;
            bits_ra = sign_bit | 1ULL;
        } else {
            const int shift = 11 + sub_sh;
            const uint64_t sig = top64 >> shift;
            const bool inexact = ((top64 & ((1ULL << shift) - 1ULL)) != 0ULL) || tail_sticky;
            bits_rz = sign_bit | sig;
            bits_ra = inexact ? (bits_rz + 1ULL) : bits_rz;
        }
    }
    out_lo = std::bit_cast<double>(neg ? bits_ra : bits_rz);
    out_hi = std::bit_cast<double>(neg ? bits_rz : bits_ra);
}

// Exact Kulisch host reference + componentwise |A|*|B|.
void ref_gemm(
    const std::vector<double>& a,
    const std::vector<double>& b,
    const std::vector<double>& c_in,
    int M,
    int N,
    int K,
    bool trans_b,
    double alpha,
    double beta,
    std::vector<double>& c_ref,
    std::vector<double>& ab_abs
) {
    c_ref.resize(static_cast<std::size_t>(M) * static_cast<std::size_t>(N));
    ab_abs.resize(static_cast<std::size_t>(M) * static_cast<std::size_t>(N));
    for (int i = 0; i < M; ++i) {
        const double* a_row = a.data() + static_cast<std::size_t>(i) * static_cast<std::size_t>(K);
        for (int j = 0; j < N; ++j) {
            const double* b_col =
                trans_b ? (b.data() + static_cast<std::size_t>(j) * static_cast<std::size_t>(K))
                        : (b.data() + static_cast<std::size_t>(j));
            const std::ptrdiff_t b_stride = trans_b ? 1 : static_cast<std::ptrdiff_t>(N);
            const double exact_dot = exact_host_dot(a_row, 1, b_col, b_stride, K);
            long double abs_sum = 0.0L;
            for (int k = 0; k < K; ++k) {
                const double bv = b_col[static_cast<std::ptrdiff_t>(k) * b_stride];
                abs_sum +=
                    std::fabs(static_cast<long double>(a_row[k]) * static_cast<long double>(bv));
            }
            const std::size_t idx = static_cast<std::size_t>(i) * N + j;
            double out = exact_dot;
            if (alpha != 1.0) out = alpha * out;
            if (beta != 0.0) out = std::fma(beta, c_in[idx], out);
            c_ref[idx] = out;
            ab_abs[idx] = static_cast<double>(
                std::fabs(static_cast<long double>(alpha)) * abs_sum +
                (beta != 0.0
                     ? std::fabs(
                           static_cast<long double>(beta) * static_cast<long double>(c_in[idx])
                       )
                     : 0.0L)
            );
        }
    }
}

template <bool TransB, bool ExactMode = false>
std::vector<double> run_tc_gemm(
    const std::vector<double>& h_a,
    const std::vector<double>& h_b,
    const std::vector<double>& h_c_init,
    int M,
    int N,
    int K,
    double alpha = 1.0,
    double beta = 0.0,
    bool alias_ab = false
) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);

    cublas_guard blas;
    EXPECT_EQ(cublasSetStream(blas.handle, stream.get()), CUBLAS_STATUS_SUCCESS);

    auto d_a = cuda::make_buffer<double>(
        stream, pool, std::max<std::size_t>(h_a.size(), 1u), cuda::no_init
    );
    auto d_b = cuda::make_buffer<double>(
        stream, pool, std::max<std::size_t>(h_b.size(), 1u), cuda::no_init
    );
    auto d_c = cuda::make_buffer<double>(
        stream, pool, std::max<std::size_t>(h_c_init.size(), 1u), cuda::no_init
    );
    if (!h_a.empty()) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_a},
            cuda::std::span<double>{d_a.data(), h_a.size()}
        );
    }
    if (!alias_ab && !h_b.empty()) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_b},
            cuda::std::span<double>{d_b.data(), h_b.size()}
        );
    }
    if (!h_c_init.empty()) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_c_init},
            cuda::std::span<double>{d_c.data(), h_c_init.size()}
        );
    }

    cuda::std::span<const double> a_span{d_a.data(), h_a.size()};
    cuda::std::span<const double> b_span =
        alias_ab ? a_span : cuda::std::span<const double>{d_b.data(), h_b.size()};
    cuda::std::span<double> c_span{d_c.data(), h_c_init.size()};
    fp64_emu::dgemm_tc::workspace ws(dev, stream);
    if constexpr (ExactMode) {
        fp64_emu::dgemm_tc::gemm_exact_tc<TransB>(
            blas.handle, ws, stream, a_span, b_span, c_span, M, N, K, alpha, beta
        );
    } else {
        fp64_emu::dgemm_tc::gemm_grade_a<TransB>(
            blas.handle, ws, stream, a_span, b_span, c_span, M, N, K, alpha, beta
        );
    }

    std::vector<double> h_c(h_c_init.size());
    if (!h_c.empty()) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_c.data(), h_c.size()},
            cuda::std::span<double>{h_c}
        );
    }
    stream.sync();
    return h_c;
}

template <bool TransB>
std::vector<double> run_grade_a(
    const std::vector<double>& h_a,
    const std::vector<double>& h_b,
    const std::vector<double>& h_c_init,
    int M,
    int N,
    int K,
    double alpha = 1.0,
    double beta = 0.0
) {
    return run_tc_gemm<TransB, false>(h_a, h_b, h_c_init, M, N, K, alpha, beta, false);
}

template <bool TransB>
std::vector<double> run_exact_kulisch_gpu(
    const std::vector<double>& h_a,
    const std::vector<double>& h_b,
    int M,
    int N,
    int K
) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_a = cuda::make_buffer<double>(
        stream, pool, std::max<std::size_t>(h_a.size(), 1u), cuda::no_init
    );
    auto d_b = cuda::make_buffer<double>(
        stream, pool, std::max<std::size_t>(h_b.size(), 1u), cuda::no_init
    );
    auto d_c =
        cuda::make_buffer<double>(stream, pool, static_cast<std::size_t>(M) * N, cuda::no_init);
    if (!h_a.empty()) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_a},
            cuda::std::span<double>{d_a.data(), h_a.size()}
        );
    }
    if (!h_b.empty()) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_b},
            cuda::std::span<double>{d_b.data(), h_b.size()}
        );
    }
    fp64_emu::dgemm_tc::gemm_exact_kulisch_ref<TransB>(
        stream,
        cuda::std::span<const double>{d_a.data(), h_a.size()},
        cuda::std::span<const double>{d_b.data(), h_b.size()},
        cuda::std::span<double>{d_c.data(), static_cast<std::size_t>(M) * N},
        M,
        N,
        K
    );
    std::vector<double> out(static_cast<std::size_t>(M) * N);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_c.data(), out.size()}, cuda::std::span<double>{out}
    );
    stream.sync();
    return out;
}

void assert_grade_a(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    const std::vector<double>& ab_abs,
    double eps_factor
) {
    constexpr double kEps = 2.2204460492503131e-16;
    ASSERT_EQ(got.size(), ref.size());
    for (std::size_t i = 0; i < got.size(); ++i) {
        const double err = std::fabs(got[i] - ref[i]);
        const double bound = eps_factor * kEps * std::max(ab_abs[i], std::fabs(ref[i])) +
                             std::numeric_limits<double>::denorm_min() * 4.0;
        ASSERT_LE(err, bound) << "at index " << i << " got=" << got[i] << " ref=" << ref[i]
                              << " ab_abs=" << ab_abs[i];
    }
}

TEST(DgemmTc, NonMultipleOf16AlphaBetaBothTransposeModes) {
    constexpr int M = 73, N = 91, K = 137;
    std::mt19937_64 rng(0x11223344ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);
    std::vector<double> a(M * K), b_nt(K * N), b_t(N * K), c0(M * N);
    for (auto& x : a) x = u(rng);
    for (auto& x : b_nt) x = u(rng);
    for (auto& x : b_t) x = u(rng);
    for (auto& x : c0) x = u(rng);

    std::vector<double> ref, ab_abs;
    ref_gemm(a, b_nt, c0, M, N, K, false, -2.5, 0.75, ref, ab_abs);
    auto got_nt = run_grade_a<false>(a, b_nt, c0, M, N, K, -2.5, 0.75);
    assert_grade_a(got_nt, ref, ab_abs, 4.0);

    ref_gemm(a, b_t, c0, M, N, K, true, 1.25, -0.5, ref, ab_abs);
    auto got_t = run_grade_a<true>(a, b_t, c0, M, N, K, 1.25, -0.5);
    assert_grade_a(got_t, ref, ab_abs, 4.0);
}

TEST(DgemmTc, ExtremeDiagScale600BitRange) {
    // Column scaling D_k spanning 2^-300 .. 2^+300 (10^-90 .. 10^+90).
    constexpr int M = 64, N = 64, K = 128;
    std::mt19937_64 rng(0x55667788ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);
    std::vector<double> a(M * K), b(K * N), c0(M * N, 0.0);
    for (int k = 0; k < K; ++k) {
        const int ek = -300 + (600 * k) / (K - 1);
        const double dk = std::ldexp(1.0, ek);
        const double inv_dk = std::ldexp(1.0, -ek);
        for (int i = 0; i < M; ++i) a[i * K + k] = u(rng) * dk;
        for (int j = 0; j < N; ++j) b[k * N + j] = u(rng) * inv_dk;
    }

    std::vector<double> ref, ab_abs;
    ref_gemm(a, b, c0, M, N, K, false, 1.0, 0.0, ref, ab_abs);
    auto got = run_grade_a<false>(a, b, c0, M, N, K);
    assert_grade_a(got, ref, ab_abs, 4.0);
}

TEST(DgemmTc, MultiBandIpmNormalEquationsTransB) {
    // M = (A*D)(A*D)^T where D_k spans 2^-32 .. 2^+32: forces multiple exponent bands along K
    // with TransB = true and Knuth TwoSum accumulation across bands.
    constexpr int M = 64, K = 192;
    std::mt19937_64 rng(0x99AABBCCULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);
    std::vector<double> ad(M * K), c0(M * M, 0.0);
    for (int k = 0; k < K; ++k) {
        const int ek = -32 + (64 * k) / (K - 1);
        const double dk = std::ldexp(1.0, ek);
        for (int i = 0; i < M; ++i) {
            // Make rows partially sparse across bands so small bands matter to some entries!
            const bool active = ((i + k) % 3 != 0) || (ek < 0);
            ad[i * K + k] = active ? (u(rng) * dk) : 0.0;
        }
    }

    std::vector<double> ref, ab_abs;
    ref_gemm(ad, ad, c0, M, M, K, true, 1.0, 0.0, ref, ab_abs);
    auto got = run_grade_a<true>(ad, ad, c0, M, M, K);
    assert_grade_a(got, ref, ab_abs, 4.0);
}

TEST(DgemmTc, OutliersZeroDoubleCountAndSubnormals) {
    constexpr int M = 48, N = 48, K = 64;
    std::mt19937_64 rng(0xDEADBEEFULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);
    std::vector<double> a(M * K), b(K * N), c0(M * N, 0.0);
    for (auto& x : a) x = u(rng);
    for (auto& x : b) x = u(rng);
    // Inject extreme tiny/large outliers in overlapping rows/cols so A_out*B and A_tc*B_out both
    // trigger and would double-count if exclusion logic failed.
    for (int i = 0; i < M; i += 3) {
        a[i * K + 0] = u(rng) * 1e18;
        a[i * K + 7] = u(rng) * 1e-18;
        a[i * K + 13] = u(rng) * 1e-315;  // subnormal
    }
    for (int j = 0; j < N; j += 4) {
        b[0 * N + j] = u(rng) * 1e-18;
        b[7 * N + j] = u(rng) * 1e18;
        b[19 * N + j] = u(rng) * 1e-25;
    }

    std::vector<double> ref, ab_abs;
    ref_gemm(a, b, c0, M, N, K, false, 1.0, 0.0, ref, ab_abs);
    auto got = run_grade_a<false>(a, b, c0, M, N, K);
    assert_grade_a(got, ref, ab_abs, 4.0);
}

TEST(DgemmTc, ExactCancellationToZeroAndUnitIntegers) {
    // Exercises crt18_to_ufp64_pure integer snap for C_exact in {0, +1, -1, 2, -2, 2^52-1}.
    constexpr int M = 16, N = 16, K = 32;
    std::vector<double> a(M * K, 0.0), b(K * N, 0.0), c0(M * N, 0.0);
    for (int i = 0; i < M; ++i) {
        for (int k = 0; k < K; ++k) {
            a[i * K + k] = (k % 2 == 0) ? 1.0 : -1.0;
        }
    }
    for (int k = 0; k < K; ++k) {
        for (int j = 0; j < N; ++j) {
            b[k * N + j] = 1.0;
        }
    }
    // Row 0 -> exact 0; Row 1 -> exact +1; Row 2 -> exact -1; Row 3 -> exact 2^-61*2^61 = +1.
    a[1 * K + 0] = 2.0;
    a[2 * K + 1] = -2.0;
    a[3 * K + 0] = 1.0 + std::ldexp(1.0, -52);
    a[3 * K + 1] = -1.0;

    auto got = run_grade_a<false>(a, b, c0, M, N, K);
    for (int j = 0; j < N; ++j) {
        EXPECT_EQ(got[0 * N + j], 0.0);
        EXPECT_EQ(got[1 * N + j], 1.0);
        EXPECT_EQ(got[2 * N + j], -1.0);
        EXPECT_DOUBLE_EQ(got[3 * N + j], std::ldexp(1.0, -52));
    }
}

TEST(DgemmTc, IeeeSpecialValuesInfNanZeroTimesInf) {
    constexpr int M = 16, N = 16, K = 16;
    std::vector<double> a(M * K, 0.0), b(K * N, 0.0), c0(M * N, 0.0);
    for (int i = 0; i < M; ++i) a[i * K + i] = 1.0;
    for (int j = 0; j < N; ++j) b[j * N + j] = 1.0;

    // (0, 0): Inf + finite -> +Inf (must not become NaN in TwoSum)
    a[0 * K + 0] = std::numeric_limits<double>::infinity();
    b[0 * N + 0] = 2.0;
    a[0 * K + 1] = 3.0;
    b[1 * N + 0] = 4.0;
    // (1, 1): 0.0 * Inf -> NaN (tests A_tc == 0.0 paired with non-finite B_out!)
    a[1 * K + 1] = 0.0;
    b[1 * N + 1] = std::numeric_limits<double>::infinity();
    // (2, 2): NaN propagates
    a[2 * K + 2] = std::numeric_limits<double>::quiet_NaN();

    auto got = run_grade_a<false>(a, b, c0, M, N, K);
    EXPECT_TRUE(std::isinf(got[0 * N + 0]) && got[0 * N + 0] > 0.0);
    EXPECT_TRUE(std::isnan(got[1 * N + 1]));
    EXPECT_TRUE(std::isnan(got[2 * N + 2]));
    EXPECT_EQ(got[3 * N + 3], 1.0);
}

TEST(DgemmTc, BitwiseDeterminismAndBitExactKOrderNonAligned) {
    constexpr int M = 97, N = 113, K = 71;
    std::mt19937_64 rng(0xCAFEBABEULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);
    std::vector<double> a(M * K), b(K * N), c0(M * N, 0.0);
    for (auto& x : a) x = u(rng);
    for (auto& x : b) x = u(rng);

    auto r1 = run_grade_a<false>(a, b, c0, M, N, K);
    auto r2 = run_grade_a<false>(a, b, c0, M, N, K);
    for (std::size_t i = 0; i < r1.size(); ++i) {
        ASSERT_EQ(std::bit_cast<uint64_t>(r1[i]), std::bit_cast<uint64_t>(r2[i]));
    }

    // Verify strict 0-ULP K-order bit-identity across native, ufp64 (pure), dual_pipe.
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_a = cuda::make_buffer<double>(stream, pool, a.size(), cuda::no_init);
    auto d_b = cuda::make_buffer<double>(stream, pool, b.size(), cuda::no_init);
    auto d_ref = cuda::make_buffer<double>(stream, pool, c0.size(), cuda::no_init);
    auto d_out = cuda::make_buffer<double>(stream, pool, c0.size(), cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{a}, cuda::std::span<double>{d_a.data(), a.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{b}, cuda::std::span<double>{d_b.data(), b.size()}
    );

    fp64_emu::dual_pipe::runner dp(dev, 1);
    using fp64_emu::dgemm::mode;
    fp64_emu::dgemm::gemm_bit_exact(
        dp, stream, d_a.data(), d_b.data(), d_ref.data(), M, N, K, mode::native
    );
    std::vector<double> h_ref(c0.size()), h_out(c0.size());
    cuda::copy_bytes(
        stream,
        cuda::std::span<const double>{d_ref.data(), h_ref.size()},
        cuda::std::span<double>{h_ref}
    );
    stream.sync();

    for (mode m : {mode::ufp64_exact, mode::dual_pipe}) {
        fp64_emu::dgemm::gemm_bit_exact(
            dp, stream, d_a.data(), d_b.data(), d_out.data(), M, N, K, m
        );
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_out.data(), h_out.size()},
            cuda::std::span<double>{h_out}
        );
        stream.sync();
        for (std::size_t i = 0; i < h_ref.size(); ++i) {
            ASSERT_EQ(std::bit_cast<uint64_t>(h_out[i]), std::bit_cast<uint64_t>(h_ref[i]))
                << "bit mismatch at index " << i;
        }
    }
}

TEST(DgemmTc, RegressionF2ReproducibilityR6) {
    // R6: K=256, row 0 zero except 1, -1 at k=0,1 and five small terms at k=40,80,120,160,200;
    // row 1 all ones; B = 256x1 ones. Must return the exact same bit pattern across 120 calls.
    constexpr int M = 2, N = 1, K = 256;
    std::vector<double> a(M * K, 0.0), b(K * N, 1.0), c0(M * N, 0.0);
    a[0] = 1.0;
    a[1] = -1.0;
    a[40] = std::ldexp(1.0, -20);
    a[80] = std::ldexp(1.0, -80);
    a[120] = std::ldexp(1.0, -140);
    a[160] = -std::ldexp(1.0, -20);
    a[200] = -std::ldexp(1.0, -80);
    for (int k = 0; k < K; ++k) a[1 * K + k] = 1.0;

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_a = cuda::make_buffer<double>(stream, pool, a.size(), cuda::no_init);
    auto d_b = cuda::make_buffer<double>(stream, pool, b.size(), cuda::no_init);
    auto d_c = cuda::make_buffer<double>(stream, pool, c0.size(), cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{a}, cuda::std::span<double>{d_a.data(), a.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{b}, cuda::std::span<double>{d_b.data(), b.size()}
    );
    cublas_guard blas;
    ASSERT_EQ(cublasSetStream(blas.handle, stream.get()), CUBLAS_STATUS_SUCCESS);
    fp64_emu::dgemm_tc::workspace ws(dev, stream);

    uint64_t first_bits = 0;
    for (int iter = 0; iter < 120; ++iter) {
        fp64_emu::dgemm_tc::gemm_grade_a<false>(
            blas.handle, ws, stream, d_a.data(), d_b.data(), d_c.data(), M, N, K, 1.0, 0.0
        );
        std::vector<double> out(M * N);
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_c.data(), out.size()},
            cuda::std::span<double>{out}
        );
        stream.sync();
        const auto bits = std::bit_cast<uint64_t>(out[0]);
        if (iter == 0) {
            first_bits = bits;
        } else {
            ASSERT_EQ(bits, first_bits) << "Non-deterministic output on R6 at iter " << iter;
        }
    }
}

TEST(DgemmTc, RegressionF4ZeroKWithBeta) {
    constexpr int M = 17, N = 19, K = 0;
    std::vector<double> a(1, 0.0), b(1, 0.0), c0(M * N);
    for (int i = 0; i < M * N; ++i) c0[i] = static_cast<double>(i + 1) * 0.25;
    auto got = run_grade_a<false>(a, b, c0, M, N, K, 1.0, 3.5);
    for (int i = 0; i < M * N; ++i) {
        ASSERT_EQ(std::bit_cast<uint64_t>(got[i]), std::bit_cast<uint64_t>(3.5 * c0[i]))
            << "K=0 with beta=3.5 failed at index " << i;
    }
    auto got_zero = run_grade_a<false>(a, b, c0, M, N, K, 1.0, 0.0);
    for (int i = 0; i < M * N; ++i) {
        ASSERT_EQ(std::bit_cast<uint64_t>(got_zero[i]), 0ULL);
    }
}

TEST(DgemmTc, RegressionF1F3ExactCounterexamplesR1ToR6) {
    // R1: (1 + 2^-52) * 1.5 -> exact tie, rounds to even 0x1.8000000000002p+0 (and negated)
    {
        const double x = 1.0 + std::ldexp(1.0, -52);
        const double exp_pos = 0x1.8000000000002p+0;
        const double exp_neg = -0x1.8000000000002p+0;
        auto g_pos = run_tc_gemm<false, true>({x}, {1.5}, {0.0}, 1, 1, 1);
        auto g_neg = run_tc_gemm<false, true>({-x}, {1.5}, {0.0}, 1, 1, 1);
        auto r_pos = run_exact_kulisch_gpu<false>({x}, {1.5}, 1, 1, 1);
        auto ga_pos = run_grade_a<false>({x}, {1.5}, {0.0}, 1, 1, 1);
        ASSERT_EQ(std::bit_cast<uint64_t>(g_pos[0]), std::bit_cast<uint64_t>(exp_pos));
        ASSERT_EQ(std::bit_cast<uint64_t>(g_neg[0]), std::bit_cast<uint64_t>(exp_neg));
        ASSERT_EQ(std::bit_cast<uint64_t>(r_pos[0]), std::bit_cast<uint64_t>(exp_pos));
        ASSERT_EQ(std::bit_cast<uint64_t>(ga_pos[0]), std::bit_cast<uint64_t>(exp_pos));
    }
    // R2: 2^-537 * (1.75 * 2^-537) -> 2 * 2^-1074
    {
        const double a = std::ldexp(1.0, -537);
        const double b = std::ldexp(1.75, -537);
        const double expected = std::ldexp(2.0, -1074);
        auto g = run_tc_gemm<false, true>({a}, {b}, {0.0}, 1, 1, 1);
        auto r = run_exact_kulisch_gpu<false>({a}, {b}, 1, 1, 1);
        auto ga = run_grade_a<false>({a}, {b}, {0.0}, 1, 1, 1);
        ASSERT_EQ(std::bit_cast<uint64_t>(g[0]), std::bit_cast<uint64_t>(expected));
        ASSERT_EQ(std::bit_cast<uint64_t>(r[0]), std::bit_cast<uint64_t>(expected));
        ASSERT_EQ(std::bit_cast<uint64_t>(ga[0]), std::bit_cast<uint64_t>(expected));
    }
    // R3: A = [1, 2^-16, 2^-69, 2^-123; 1, 1, 1, 1], B = [0,1; 1,1; 1,1; 1,1], C[0][0] =
    // 0x1.0000000000001p-16
    {
        std::vector<double> a = {
            1.0,
            std::ldexp(1.0, -16),
            std::ldexp(1.0, -69),
            std::ldexp(1.0, -123),
            1.0,
            1.0,
            1.0,
            1.0
        };
        std::vector<double> b = {0.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0};
        const double expected = 0x1.0000000000001p-16;
        auto g = run_tc_gemm<false, true>(a, b, std::vector<double>(4, 0.0), 2, 2, 4);
        auto r = run_exact_kulisch_gpu<false>(a, b, 2, 2, 4);
        ASSERT_EQ(std::bit_cast<uint64_t>(g[0]), std::bit_cast<uint64_t>(expected));
        ASSERT_EQ(std::bit_cast<uint64_t>(r[0]), std::bit_cast<uint64_t>(expected));
    }
    // R4: A row 0 = [1, -1, 2^-20, 2^-80, 2^-140, -2^-20, -2^-80], row 1 ones, B = 7x1 ones ->
    // 2^-140
    {
        std::vector<double> a = {
            1.0,
            -1.0,
            std::ldexp(1.0, -20),
            std::ldexp(1.0, -80),
            std::ldexp(1.0, -140),
            -std::ldexp(1.0, -20),
            -std::ldexp(1.0, -80),
            1.0,
            1.0,
            1.0,
            1.0,
            1.0,
            1.0,
            1.0,
        };
        std::vector<double> b(7, 1.0);
        const double expected = std::ldexp(1.0, -140);
        auto g = run_tc_gemm<false, true>(a, b, std::vector<double>(2, 0.0), 2, 1, 7);
        auto r = run_exact_kulisch_gpu<false>(a, b, 2, 1, 7);
        ASSERT_EQ(std::bit_cast<uint64_t>(g[0]), std::bit_cast<uint64_t>(expected));
        ASSERT_EQ(std::bit_cast<uint64_t>(r[0]), std::bit_cast<uint64_t>(expected));
    }
    // R5: A row 0 = eight 2^-1022, row 1 ones, B rows = [2^-54, 1], C[0][0] = 2 * 2^-1074
    {
        std::vector<double> a(16, 1.0);
        for (int k = 0; k < 8; ++k) a[k] = std::ldexp(1.0, -1022);
        std::vector<double> b(16);
        for (int k = 0; k < 8; ++k) {
            b[2 * k] = std::ldexp(1.0, -54);
            b[2 * k + 1] = 1.0;
        }
        const double expected = std::ldexp(2.0, -1074);
        auto g = run_tc_gemm<false, true>(a, b, std::vector<double>(4, 0.0), 2, 2, 8);
        auto r = run_exact_kulisch_gpu<false>(a, b, 2, 2, 8);
        ASSERT_EQ(std::bit_cast<uint64_t>(g[0]), std::bit_cast<uint64_t>(expected));
        ASSERT_EQ(std::bit_cast<uint64_t>(r[0]), std::bit_cast<uint64_t>(expected));
    }
    // R6: K=256 sparse cancellation -> exact 2^-140 bit-for-bit on gemm_exact_tc & Kulisch ref
    {
        constexpr int M = 2, N = 1, K = 256;
        std::vector<double> a(M * K, 0.0), b(K * N, 1.0);
        a[0] = 1.0;
        a[1] = -1.0;
        a[40] = std::ldexp(1.0, -20);
        a[80] = std::ldexp(1.0, -80);
        a[120] = std::ldexp(1.0, -140);
        a[160] = -std::ldexp(1.0, -20);
        a[200] = -std::ldexp(1.0, -80);
        for (int k = 0; k < K; ++k) a[K + k] = 1.0;
        const double expected = std::ldexp(1.0, -140);
        auto g = run_tc_gemm<false, true>(a, b, std::vector<double>(2, 0.0), M, N, K);
        auto r = run_exact_kulisch_gpu<false>(a, b, M, N, K);
        ASSERT_EQ(std::bit_cast<uint64_t>(g[0]), std::bit_cast<uint64_t>(expected));
        ASSERT_EQ(std::bit_cast<uint64_t>(r[0]), std::bit_cast<uint64_t>(expected));
    }
}

TEST(DgemmTc, CoverageF4CsrOverflowSymmetricAndLargeBounds) {
    std::mt19937_64 rng(0x44556677ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);

    // 1) > 32 outliers per row AND per column (exercises CSR overflow path in both TransB modes).
    {
        constexpr int M = 32, N = 32, K = 96;
        std::vector<double> a(M * K), b_nt(K * N), b_t(N * K), c0(M * N, 0.0);
        for (int i = 0; i < M; ++i) {
            for (int k = 0; k < K; ++k) {
                a[i * K + k] = (k < 48) ? (u(rng) * 1e-12) : u(rng);
            }
        }
        for (int k = 0; k < K; ++k) {
            for (int j = 0; j < N; ++j) {
                const double v = (k >= 48) ? (u(rng) * 1e-12) : u(rng);
                b_nt[k * N + j] = v;
                b_t[j * K + k] = v;
            }
        }
        std::vector<double> ref_nt, ab_nt, ref_t, ab_t;
        ref_gemm(a, b_nt, c0, M, N, K, false, 1.0, 0.0, ref_nt, ab_nt);
        auto ga_nt = run_grade_a<false>(a, b_nt, c0, M, N, K);
        auto ex_nt = run_tc_gemm<false, true>(a, b_nt, c0, M, N, K);
        assert_grade_a(ga_nt, ref_nt, ab_nt, 4.0);
        for (std::size_t idx = 0; idx < ref_nt.size(); ++idx) {
            ASSERT_EQ(std::bit_cast<uint64_t>(ex_nt[idx]), std::bit_cast<uint64_t>(ref_nt[idx]));
        }

        ref_gemm(a, b_t, c0, M, N, K, true, 1.0, 0.0, ref_t, ab_t);
        auto ga_t = run_grade_a<true>(a, b_t, c0, M, N, K);
        auto ex_t = run_tc_gemm<true, true>(a, b_t, c0, M, N, K);
        assert_grade_a(ga_t, ref_t, ab_t, 4.0);
        for (std::size_t idx = 0; idx < ref_t.size(); ++idx) {
            ASSERT_EQ(std::bit_cast<uint64_t>(ex_t[idx]), std::bit_cast<uint64_t>(ref_t[idx]));
        }
    }

    // 2) d_a == d_b symmetric path (TransB=true, M == N), with CSR outliers.
    {
        constexpr int M = 32, K = 80;
        std::vector<double> a(M * K), c0(M * M, 0.0);
        for (int i = 0; i < M; ++i) {
            for (int k = 0; k < K; ++k) {
                a[i * K + k] = (i == 0 && k < 40) ? (u(rng) * 1e-12) : u(rng);
            }
        }
        std::vector<double> ref, ab;
        ref_gemm(a, a, c0, M, M, K, true, 1.0, 0.0, ref, ab);
        auto ga_sym = run_tc_gemm<true, false>(a, a, c0, M, M, K, 1.0, 0.0, /*alias_ab=*/true);
        auto ex_sym = run_tc_gemm<true, true>(a, a, c0, M, M, K, 1.0, 0.0, /*alias_ab=*/true);
        assert_grade_a(ga_sym, ref, ab, 4.0);
        for (std::size_t idx = 0; idx < ref.size(); ++idx) {
            ASSERT_EQ(std::bit_cast<uint64_t>(ex_sym[idx]), std::bit_cast<uint64_t>(ref[idx]));
        }
    }

    // 3) K > 4096 (band splitting past kMaxBandK=4096).
    {
        constexpr int M = 16, N = 16, K = 4112;
        std::vector<double> a(M * K), b(K * N), c0(M * N, 0.0);
        for (auto& x : a) x = u(rng);
        for (auto& x : b) x = u(rng);
        std::vector<double> ref, ab;
        ref_gemm(a, b, c0, M, N, K, false, 1.0, 0.0, ref, ab);
        auto ga = run_grade_a<false>(a, b, c0, M, N, K);
        auto ex = run_tc_gemm<false, true>(a, b, c0, M, N, K);
        assert_grade_a(ga, ref, ab, 4.0);
        for (std::size_t idx = 0; idx < ref.size(); ++idx) {
            ASSERT_EQ(std::bit_cast<uint64_t>(ex[idx]), std::bit_cast<uint64_t>(ref[idx]));
        }
    }

    // 4) M > 4096 (multi-strip past kMStrip=4096).
    {
        constexpr int M = 4112, N = 16, K = 32;
        std::vector<double> a(M * K), b(K * N), c0(M * N, 0.0);
        for (auto& x : a) x = u(rng);
        for (auto& x : b) x = u(rng);
        std::vector<double> ref, ab;
        ref_gemm(a, b, c0, M, N, K, false, 1.0, 0.0, ref, ab);
        auto ga = run_grade_a<false>(a, b, c0, M, N, K);
        auto ex = run_tc_gemm<false, true>(a, b, c0, M, N, K);
        assert_grade_a(ga, ref, ab, 4.0);
        for (std::size_t idx = 0; idx < ref.size(); ++idx) {
            ASSERT_EQ(std::bit_cast<uint64_t>(ex[idx]), std::bit_cast<uint64_t>(ref[idx]));
        }
    }
}

TEST(DgemmTc, RegressionOutlierCertificate) {
    struct Case {
        int K;
        double s;
        uint64_t want;
    };
    const std::vector<Case> cases{
        {4096, 1.0, 0x4270000000000201ULL},
        {4096, -1.0, 0xc270000000000201ULL},
        {4000, 1.0, 0x4270000000000201ULL},
        {4000, -1.0, 0xc270000000000201ULL},
        {2500, 1.0, 0x4270000000000201ULL},
        {2500, -1.0, 0xc270000000000201ULL},
    };
    for (const Case& c : cases) {
        const int M = 2, N = 1, K = c.K;
        std::vector<double> a(static_cast<std::size_t>(2) * K), b(K, 1.0);
        a[0] = c.s * std::ldexp(1.0, 100);
        b[0] = 0.0;
        a[K] = 0.0;
        for (int k = 1; k < K; ++k) {
            a[k] = c.s * (k <= 1024   ? std::ldexp(1.0, 30)
                          : k <= 2048 ? std::ldexp(1.0, -13)
                          : k == 2049 ? std::ldexp(1.0, -13) - std::ldexp(1.0, -50)
                                      : std::ldexp(1.0, -57));
            a[K + k] = std::ldexp(1.0, 30);
        }
        auto g = run_tc_gemm<false, true>(a, b, std::vector<double>(2, 0.0), M, N, K);
        auto r = run_exact_kulisch_gpu<false>(a, b, M, N, K);
        EXPECT_EQ(std::bit_cast<uint64_t>(g[0]), c.want) << "K=" << K << " s=" << c.s;
        EXPECT_EQ(std::bit_cast<uint64_t>(r[0]), c.want) << "K=" << K << " s=" << c.s;
    }
}

template <bool TransB>
std::pair<std::vector<double>, std::vector<double>> run_tc_interval_gemm(
    const std::vector<double>& h_a,
    const std::vector<double>& h_b,
    int M,
    int N,
    int K,
    bool want_lo = true,
    bool want_hi = true
) {
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    cublas_guard blas;
    const auto out_sz = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
    auto d_a = cuda::make_buffer<double>(
        stream, pool, std::max<std::size_t>(1, h_a.size()), cuda::no_init
    );
    auto d_b = cuda::make_buffer<double>(
        stream, pool, std::max<std::size_t>(1, h_b.size()), cuda::no_init
    );
    auto d_lo =
        cuda::make_buffer<double>(stream, pool, std::max<std::size_t>(1, out_sz), cuda::no_init);
    auto d_hi =
        cuda::make_buffer<double>(stream, pool, std::max<std::size_t>(1, out_sz), cuda::no_init);
    if (!h_a.empty()) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_a},
            cuda::std::span<double>{d_a.data(), h_a.size()}
        );
    }
    if (!h_b.empty()) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{h_b},
            cuda::std::span<double>{d_b.data(), h_b.size()}
        );
    }
    fp64_emu::dgemm_tc::workspace ws(dev, stream);
    fp64_emu::dgemm_tc::gemm_exact_tc_interval<TransB>(
        blas.handle,
        ws,
        stream,
        d_a.data(),
        d_b.data(),
        want_lo ? d_lo.data() : nullptr,
        want_hi ? d_hi.data() : nullptr,
        M,
        N,
        K
    );
    std::vector<double> h_lo(out_sz, 0.0), h_hi(out_sz, 0.0);
    if (want_lo && out_sz > 0) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_lo.data(), out_sz},
            cuda::std::span<double>{h_lo}
        );
    }
    if (want_hi && out_sz > 0) {
        cuda::copy_bytes(
            stream,
            cuda::std::span<const double>{d_hi.data(), out_sz},
            cuda::std::span<double>{h_hi}
        );
    }
    stream.sync();
    return {h_lo, h_hi};
}

TEST(DgemmTc, ExactIntervalBitExactAllPaths) {
    auto verify_case = [](const char* label,
                          const std::vector<double>& a,
                          const std::vector<double>& b,
                          int M,
                          int N,
                          int K,
                          bool trans_b) {
        auto [got_lo, got_hi] = trans_b ? run_tc_interval_gemm<true>(a, b, M, N, K)
                                        : run_tc_interval_gemm<false>(a, b, M, N, K);
        for (int i = 0; i < M; ++i) {
            for (int j = 0; j < N; ++j) {
                double ref_lo = 0.0, ref_hi = 0.0;
                if (trans_b) {
                    exact_host_dot_interval(&a[i * K], 1, &b[j * K], 1, K, ref_lo, ref_hi);
                } else {
                    exact_host_dot_interval(&a[i * K], 1, &b[j], N, K, ref_lo, ref_hi);
                }
                const auto idx = static_cast<std::size_t>(i) * N + j;
                if (std::isnan(ref_lo)) {
                    ASSERT_TRUE(std::isnan(got_lo[idx])) << label << " (" << i << "," << j << ")";
                    ASSERT_TRUE(std::isnan(got_hi[idx])) << label << " (" << i << "," << j << ")";
                } else {
                    ASSERT_EQ(std::bit_cast<uint64_t>(got_lo[idx]), std::bit_cast<uint64_t>(ref_lo))
                        << label << " lo (" << i << "," << j << ")";
                    ASSERT_EQ(std::bit_cast<uint64_t>(got_hi[idx]), std::bit_cast<uint64_t>(ref_hi))
                        << label << " hi (" << i << "," << j << ")";
                    ASSERT_LE(got_lo[idx], got_hi[idx]) << label << " (" << i << "," << j << ")";
                }
            }
        }
    };

    std::mt19937_64 rng(0xC0FFEE42ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> u(-1.0, 1.0);

    // 1) Single-band CRT hot path (non-multiple-of-16, both TransB=false and TransB=true).
    {
        constexpr int M = 37, N = 41, K = 67;
        std::vector<double> a(M * K), b_nt(K * N), b_t(N * K);
        for (auto& x : a) x = u(rng);
        for (auto& x : b_nt) x = u(rng);
        for (int k = 0; k < K; ++k) {
            for (int j = 0; j < N; ++j) b_t[j * K + k] = b_nt[k * N + j];
        }
        verify_case("SingleBand_NT", a, b_nt, M, N, K, false);
        verify_case("SingleBand_T", a, b_t, M, N, K, true);

        // Also test single-endpoint output modes (d_c_lo == nullptr and d_c_hi == nullptr).
        auto [both_lo, both_hi] = run_tc_interval_gemm<false>(a, b_nt, M, N, K, true, true);
        auto [only_lo, skip_hi] = run_tc_interval_gemm<false>(a, b_nt, M, N, K, true, false);
        auto [skip_lo, only_hi] = run_tc_interval_gemm<false>(a, b_nt, M, N, K, false, true);
        for (std::size_t idx = 0; idx < both_lo.size(); ++idx) {
            ASSERT_EQ(std::bit_cast<uint64_t>(only_lo[idx]), std::bit_cast<uint64_t>(both_lo[idx]));
            ASSERT_EQ(std::bit_cast<uint64_t>(only_hi[idx]), std::bit_cast<uint64_t>(both_hi[idx]));
        }
    }

    // 2) Wide-range multi-band + outliers + exact cancellation + subnormal + overflow + exact ties.
    {
        constexpr int M = 16, N = 16, K = 64;
        std::vector<double> a(M * K, 0.0), b(K * N, 0.0);
        for (int i = 0; i < M; ++i) {
            for (int k = 0; k < K; ++k) {
                a[i * K + k] = (k % 11 == 0) ? (u(rng) * std::ldexp(1.0, 40)) : u(rng);
            }
        }
        for (int k = 0; k < K; ++k) {
            for (int j = 0; j < N; ++j) {
                b[k * N + j] = (k % 13 == 0) ? (u(rng) * std::ldexp(1.0, -40)) : u(rng);
            }
        }
        // Row 0: exact cancellation + tiny residual (+2^-100, -2^-100, 0, subnormal 2^-1050).
        for (int k = 0; k < K; ++k) a[k] = 0.0;
        a[0] = std::ldexp(1.0, 60);
        a[1] = -std::ldexp(1.0, 60);
        a[2] = std::ldexp(1.0, -100);
        a[3] = std::ldexp(1.0, -1050);
        b[0 * N + 0] = 1.0;
        b[1 * N + 0] = 1.0;
        b[2 * N + 0] = 1.0;
        b[3 * N + 0] = 0.0;
        b[0 * N + 1] = 1.0;
        b[1 * N + 1] = 1.0;
        b[2 * N + 1] = -1.0;
        b[3 * N + 1] = 0.0;
        b[0 * N + 2] = 1.0;
        b[1 * N + 2] = 1.0;
        b[2 * N + 2] = 0.0;
        b[3 * N + 2] = 1.0;
        // Row 1: exact overflow (+DBL_MAX * 2 -> [DBL_MAX, +inf]) and negative overflow.
        for (int k = 0; k < K; ++k) a[1 * K + k] = 0.0;
        a[1 * K + 0] = std::numeric_limits<double>::max();
        b[0 * N + 3] = 2.0;
        b[0 * N + 4] = -2.0;
        // Row 2: exact representable power-of-2 and exact ULP midpoint tie.
        for (int k = 0; k < K; ++k) a[2 * K + k] = 0.0;
        a[2 * K + 0] = 1.0;
        a[2 * K + 1] = std::ldexp(1.0, -53);
        b[0 * N + 5] = 1.0;
        b[1 * N + 5] = 1.0;
        b[0 * N + 6] = 1.0;
        b[1 * N + 6] = -1.0;
        b[0 * N + 7] = 1.0;
        b[1 * N + 7] = 0.0;
        verify_case("MultiBand_Specials", a, b, M, N, K, false);
    }

    // 3) K == 0 writes exact zeros.
    {
        auto [lo0, hi0] = run_tc_interval_gemm<false>({}, {}, 4, 5, 0);
        for (std::size_t idx = 0; idx < lo0.size(); ++idx) {
            ASSERT_EQ(std::bit_cast<uint64_t>(lo0[idx]), 0ULL);
            ASSERT_EQ(std::bit_cast<uint64_t>(hi0[idx]), 0ULL);
        }
    }

    // 4) Zero columns in A with small active A scale + 0 * Inf = NaN safety check.
    {
        constexpr int M = 16, N = 16, K = 64;
        std::vector<double> a(M * K, 0.0), b(K * N, 0.0);
        for (int i = 0; i < M; ++i) {
            for (int k = 0; k < K; ++k) {
                a[i * K + k] = (k % 2 == 0) ? 0.0 : (u(rng) * std::ldexp(1.0, -55));
            }
        }
        for (auto& x : b) x = std::fabs(u(rng));
        verify_case("SparseZeroCols_Finite", a, b, M, N, K, false);

        // Put +Inf in B on a zero column of A: 0.0 * +Inf must still produce NaN!
        b[0 * N + 3] = std::numeric_limits<double>::infinity();
        verify_case("SparseZeroCols_ZeroTimesInf", a, b, M, N, K, false);
    }
}

TEST(DgemmTc, SoundIntervalEnclosureAllPaths) {
    // Verify gemm_sound_tc_interval produces a sound <=1-ULP enclosure of the exact
    // interval [fl_RD(AB), fl_RU(AB)] across multi-band exact dyadic sums (including exact
    // powers of 2 with non-zero error bounds), outliers, and catastrophic cancellation.
    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    cublas_guard blas;
    ASSERT_EQ(cublasSetStream(blas.handle, stream.get()), CUBLAS_STATUS_SUCCESS);

    constexpr int M = 32, N = 32, K = 128;
    std::mt19937_64 rng(0x501D17C0ULL);  // NOLINT(cert-msc51-cpp)
    std::vector<double> a(M * K, 0.0), b(K * N, 0.0);
    for (int i = 0; i < M; ++i) {
        for (int k = 0; k < K; ++k) {
            const int exp_k = (k < 64) ? -50 : -80;
            a[i * K + k] = (k % 3 == 0) ? 0.0 : std::ldexp(1.0, exp_k + (i % 5));
        }
    }
    for (int k = 0; k < K; ++k) {
        for (int j = 0; j < N; ++j) {
            const auto q = static_cast<float>(1 + (rng() % 1000u)) * 1e-3f;
            b[k * N + j] = (k == 0 && j == 0) ? 1e-10 : static_cast<double>(q);
        }
    }
    // Row 0: exact power-of-two sum + multi-band tiny perturbation (tests 2^e boundary).
    for (int k = 0; k < K; ++k) a[k] = 0.0;
    a[0] = 1.0;
    a[64] = std::ldexp(1.0, -54);
    b[0 * N + 1] = 1.0;
    b[64 * N + 1] = -1.0;  // 1.0 - 2^-54 (just below power of 2!)
    b[0 * N + 2] = 1.0;
    b[64 * N + 2] = 1.0;  // 1.0 + 2^-54 (just above power of 2!)
    // Row 1: catastrophic cancellation (+/- 2^50 + 2^-20).
    for (int k = 0; k < K; ++k) a[1 * K + k] = 0.0;
    a[1 * K + 0] = std::ldexp(1.0, 50);
    a[1 * K + 1] = -std::ldexp(1.0, 50);
    a[1 * K + 2] = std::ldexp(1.0, -20);
    b[0 * N + 3] = 1.0;
    b[1 * N + 3] = 1.0;
    b[2 * N + 3] = 1.0;

    auto d_a = cuda::make_buffer<double>(stream, pool, a.size(), cuda::no_init);
    auto d_b = cuda::make_buffer<double>(stream, pool, b.size(), cuda::no_init);
    auto d_lo = cuda::make_buffer<double>(stream, pool, M * N, cuda::no_init);
    auto d_hi = cuda::make_buffer<double>(stream, pool, M * N, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{a}, cuda::std::span<double>{d_a.data(), a.size()}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{b}, cuda::std::span<double>{d_b.data(), b.size()}
    );

    fp64_emu::dgemm_tc::workspace ws(dev, stream);
    ws.ensure(stream, M, N, K);
    ws.ensure_exact(stream, M, N);
    fp64_emu::dgemm_tc::gemm_sound_tc_interval<false>(
        blas.handle, ws, stream, d_a.data(), d_b.data(), d_lo.data(), d_hi.data(), M, N, K
    );

    std::vector<double> got_lo(M * N), got_hi(M * N);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_lo.data(), M * N}, cuda::std::span<double>{got_lo}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{d_hi.data(), M * N}, cuda::std::span<double>{got_hi}
    );
    stream.sync();

    for (int i = 0; i < M; ++i) {
        for (int j = 0; j < N; ++j) {
            double ref_lo = 0.0, ref_hi = 0.0;
            exact_host_dot_interval(&a[i * K], 1, &b[j], N, K, ref_lo, ref_hi);
            const auto idx = static_cast<std::size_t>(i) * N + j;
            ASSERT_LE(got_lo[idx], ref_lo)
                << "Soundness violation (lo) at (" << i << "," << j << ")";
            ASSERT_GE(got_hi[idx], ref_hi)
                << "Soundness violation (hi) at (" << i << "," << j << ")";
            const double lo_min = std::nextafter(ref_lo, -std::numeric_limits<double>::infinity());
            const double hi_max = std::nextafter(ref_hi, std::numeric_limits<double>::infinity());
            ASSERT_GE(got_lo[idx], lo_min)
                << "Overly loose lower bound at (" << i << "," << j << ")";
            ASSERT_LE(got_hi[idx], hi_max)
                << "Overly loose upper bound at (" << i << "," << j << ")";
        }
    }
}

}  // namespace
