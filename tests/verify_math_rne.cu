#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>

namespace {

using namespace fp64_emu;

__host__ __device__ double eval_public_36(int id, double xd, double yd) noexcept {
    ufp64 x{xd};
    ufp64 y{yd};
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
            ufp64 s{}, c{};
            sincos(x, s, c);
            return static_cast<double>(s);
        }
        case 33: {
            ufp64 s{}, c{};
            sincos(x, s, c);
            return static_cast<double>(c);
        }
        case 34: {
            ufp64 s{}, c{};
            sincospi(x, s, c);
            return static_cast<double>(s);
        }
        case 35: {
            ufp64 s{}, c{};
            sincospi(x, s, c);
            return static_cast<double>(c);
        }
        case 36:
            return static_cast<double>(exp10(x));
        case 37:
            return static_cast<double>(rcbrt(x));
        case 38:
            return static_cast<double>(erfcx(x));
        case 39:
            return static_cast<double>(normcdfinv(x));
        case 40:
            return static_cast<double>(rhypot(x, y));
        case 41:
            return static_cast<double>(powi(x, static_cast<int>(yd)));
        case 42:
            return static_cast<double>(cyl_bessel_i0(x));
        case 43:
            return static_cast<double>(cyl_bessel_i1(x));
        case 44:
            return static_cast<double>(j0(x));
        case 45:
            return static_cast<double>(j1(x));
        case 46:
            return static_cast<double>(y0(x));
        case 47:
            return static_cast<double>(y1(x));
        case 48:
            return static_cast<double>(jn(static_cast<int>(yd), x));
        case 49:
            return static_cast<double>(yn(static_cast<int>(yd), x));
        default:
            return 0.0;
    }
}

__global__ void
k_eval_public_36(const int* ids, const uint64_t* xs, const uint64_t* ys, uint64_t* out, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    double x = detail::math::mp::bits_to_f64(xs[i]);
    double y = detail::math::mp::bits_to_f64(ys[i]);
    out[i] = detail::math::mp::f64_to_bits(eval_public_36(ids[i], x, y));
}

// Measures Tier 1 fast-path acceptance on random normal inputs for key transcendentals so a
// precision drop cannot silently regress warp divergence into the mpf slow path.
__global__ void k_check_tier1_hits(const double* xs, uint32_t* misses, int n) {
    int i = static_cast<int>(blockIdx.x * blockDim.x + threadIdx.x);
    if (i >= n) return;
    using namespace detail::math;
    ufp64_fast xf = to_fast(ufp64{xs[i]});
    ufp64_fast ax = abs(xf);
    ufp64_fast pos = fast_add(ax, ufp64_fast{0.125});
    ufp64_fast zero = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    ufp64 out{};

    // 0: exp, 1: log, 2: sin, 3: cos, 4: atan, 5: erfc
    auto ep = exp_core_q93(xf, 0);
    if (!try_finish_rne_q93<ufp64>(ep.hi_q61, ep.lo_q93, ep.k - 1, 1u << 14, out)) {
        atomicAdd(&misses[0], 1u);
    }
    auto lg = log_dd_fast<log_base::natural>(pos);
    if (!try_finish_rne_dd<ufp64>(lg.hi, lg.lo, 1u << 14, out)) {
        atomicAdd(&misses[1], 1u);
    }
    auto tr = trig_reduce_q94(xf);
    if (!tr.fallback && !tr.is_small) {
        int64_t sh = 0LL, sl = 0LL, ch = 0LL, cl = 0LL;
        eval_sin_q94(tr.r_hi, tr.r_lo, sh, sl);
        eval_cos_q94(tr.r_hi, tr.r_lo, ch, cl);
        if (!try_finish_rne_q93<ufp64>(sh, sl, -2, 1u << 20, out)) atomicAdd(&misses[2], 1u);
        if (!try_finish_rne_q93<ufp64>(ch, cl, -2, 1u << 20, out)) atomicAdd(&misses[3], 1u);
    }
    auto at = atan_pos_dd(ax, zero);
    if (!try_finish_rne_dd<ufp64>(at.hi, at.lo, 1u << 19, out)) {
        atomicAdd(&misses[4], 1u);
    }
    ufp64_fast a2_hi{}, a2_lo{};
    if (ax > ufp64_fast{1.25}) exact_mul_pair(ax, ax, a2_hi, a2_lo);
    auto ec = erfc_pos_dd(ax, zero, -a2_hi, -a2_lo);
    if (!try_finish_rne_dd<ufp64>(ec.hi, ec.lo, 1u << 16, out)) {
        atomicAdd(&misses[5], 1u);
    }
}

int run_tier1_check() {
    constexpr int n = 8192;
    std::mt19937_64 rng(0x71E41026ULL);  // NOLINT(cert-msc51-cpp)
    std::uniform_real_distribution<double> dist(-4.0, 4.0);
    std::vector<double> hx(n);
    for (int i = 0; i < n; ++i) hx[i] = dist(rng);

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_x = cuda::make_buffer<double>(stream, pool, n, cuda::no_init);
    auto d_misses = cuda::make_buffer<uint32_t>(stream, pool, 6, cuda::no_init);
    std::vector<uint32_t> h_misses(6, 0u);
    cuda::copy_bytes(
        stream, cuda::std::span<const double>{hx}, cuda::std::span<double>{d_x.data(), n}
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{h_misses},
        cuda::std::span<uint32_t>{d_misses.data(), 6}
    );
    cuda::launch(
        stream, cuda::distribute<256>(n), k_check_tier1_hits, d_x.data(), d_misses.data(), n
    );
    cuda::copy_bytes(
        stream,
        cuda::std::span<const uint32_t>{d_misses.data(), 6},
        cuda::std::span<uint32_t>{h_misses}
    );
    stream.sync();

    const char* names[6] = {"exp", "log", "sin", "cos", "atan", "erfc"};
    int failed = 0;
    // Expected miss rate is <= 2^-11 (~4 misses per 8192 at margin 1u<<20); allow <= 32 (< 0.4%).
    for (int k = 0; k < 6; ++k) {
        std::fprintf(
            stderr,
            "TIER1 %s: %u/%d misses (%.4f%%)\n",
            names[k],
            h_misses[k],
            n,
            100.0 * static_cast<double>(h_misses[k]) / static_cast<double>(n)
        );
        if (h_misses[k] > 32u) ++failed;
    }
    return failed == 0 ? 0 : 1;
}

}  // namespace

int main(int argc, char** argv) {
    if (argc >= 2 && std::strcmp(argv[1], "--check-tier1") == 0) {
        return run_tier1_check();
    }

    std::vector<int> ids;
    std::vector<uint64_t> xs;
    std::vector<uint64_t> ys;
    char line[256];
    while (std::fgets(line, sizeof(line), stdin) != nullptr) {
        char* end1 = nullptr;
        char* end2 = nullptr;
        char* end3 = nullptr;
        const long id = std::strtol(line, &end1, 10);
        if (end1 == line) continue;
        const unsigned long long bx = std::strtoull(end1, &end2, 16);
        if (end2 == end1) continue;
        const unsigned long long by = std::strtoull(end2, &end3, 16);
        if (end3 == end2) continue;
        ids.push_back(static_cast<int>(id));
        xs.push_back(static_cast<uint64_t>(bx));
        ys.push_back(static_cast<uint64_t>(by));
    }

    const std::size_t n = ids.size();
    if (n == 0) return 0;

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    auto d_ids = cuda::make_buffer<int>(stream, pool, n, cuda::no_init);
    auto d_xs = cuda::make_buffer<uint64_t>(stream, pool, n, cuda::no_init);
    auto d_ys = cuda::make_buffer<uint64_t>(stream, pool, n, cuda::no_init);
    auto d_out = cuda::make_buffer<uint64_t>(stream, pool, n, cuda::no_init);
    cuda::copy_bytes(
        stream, cuda::std::span<const int>{ids}, cuda::std::span<int>{d_ids.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const uint64_t>{xs}, cuda::std::span<uint64_t>{d_xs.data(), n}
    );
    cuda::copy_bytes(
        stream, cuda::std::span<const uint64_t>{ys}, cuda::std::span<uint64_t>{d_ys.data(), n}
    );
    cuda::launch(
        stream,
        cuda::distribute<128>(n),
        k_eval_public_36,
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

    int host_gpu_diffs = 0;
    for (std::size_t i = 0; i < n; ++i) {
        auto host_out = std::bit_cast<uint64_t>(
            eval_public_36(ids[i], std::bit_cast<double>(xs[i]), std::bit_cast<double>(ys[i]))
        );
        bool g_nan = ((gpu_out[i] & 0x7FF0000000000000ULL) == 0x7FF0000000000000ULL) &&
                     ((gpu_out[i] & 0x000FFFFFFFFFFFFFULL) != 0ULL);
        bool h_nan = ((host_out & 0x7FF0000000000000ULL) == 0x7FF0000000000000ULL) &&
                     ((host_out & 0x000FFFFFFFFFFFFFULL) != 0ULL);
        if (!(g_nan && h_nan) && gpu_out[i] != host_out) ++host_gpu_diffs;
        std::printf(
            "%016llx %016llx\n", (unsigned long long)gpu_out[i], (unsigned long long)host_out
        );
    }
    std::fprintf(stderr, "TOTAL=%zu HOST_GPU_DIFFS=%d\n", n, host_gpu_diffs);
    return host_gpu_diffs == 0 ? 0 : 1;
}
