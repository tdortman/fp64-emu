// Host driver and MPFR/GMP differential oracle for the NVlabs/cuFuzz GPU fuzzing target.
// Pure C++20 so it compiles cleanly under both g++ (Meson vanilla target) and AFL++'s
// afl-clang-fast++ (cuFuzz forkserver & persistent modes) while linking the nvcc GPU kernels.

#include "fuzz_cufuzz_gpu_iface.hpp"
#include "mpfr_oracle.hpp"

#include <gmp.h>
#include <mpfr.h>

#include <array>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <memory>
#include <string>
#include <utility>
#include <vector>

#if defined(__AFL_HAVE_MANUAL_CONTROL) && defined(FUZZ_CUFUZZ_PERSISTENT)
    #include <unistd.h>
__AFL_FUZZ_INIT();
#endif

namespace {

using namespace fp64_emu_cufuzz;

uint64_t mpfr_core_oracle(uint8_t op, uint8_t rnd_idx, uint64_t ba, uint64_t bb, uint64_t bc) {
    constexpr mpfr_rnd_t kRnds[4] = {MPFR_RNDN, MPFR_RNDZ, MPFR_RNDD, MPFR_RNDU};
    const mpfr_rnd_t rnd = (op % 7u == 6u) ? MPFR_RNDN : kRnds[rnd_idx & 3u];
    fp64_emu_test::MpfrIeeeScope scope;
    mpfr_t ma, mb, mc, mr;
    mpfr_init2(ma, 53);
    mpfr_init2(mb, 53);
    mpfr_init2(mc, 53);
    mpfr_init2(mr, 53);
    mpfr_set_d(ma, fp64_emu_test::u64_to_d(ba), MPFR_RNDN);
    mpfr_set_d(mb, fp64_emu_test::u64_to_d(bb), MPFR_RNDN);
    mpfr_set_d(mc, fp64_emu_test::u64_to_d(bc), MPFR_RNDN);
    int t = 0;
    switch (op % 7u) {
        case 0:
            t = mpfr_add(mr, ma, mb, rnd);
            break;
        case 1:
            t = mpfr_sub(mr, ma, mb, rnd);
            break;
        case 2:
            t = mpfr_mul(mr, ma, mb, rnd);
            break;
        case 3:
        case 6:
            t = mpfr_fma(mr, ma, mb, mc, rnd);
            break;
        case 4:
            t = mpfr_div(mr, ma, mb, rnd);
            break;
        case 5:
            t = mpfr_sqrt(mr, ma, rnd);
            break;
        default:
            std::abort();
    }
    const uint64_t out = fp64_emu_test::mpfr_finalize_f64(mr, t, rnd);
    mpfr_clear(ma);
    mpfr_clear(mb);
    mpfr_clear(mc);
    mpfr_clear(mr);
    return out;
}

uint64_t exact_dot_gmp(const double* a_row, const double* b_col, int K) {
    mpq_t sum, qa, qb, prod;
    mpq_init(sum);
    mpq_init(qa);
    mpq_init(qb);
    mpq_init(prod);
    bool pinf = false;
    bool ninf = false;
    bool nan_flag = false;
    for (int k = 0; k < K; ++k) {
        const double x = a_row[k];
        const double y = b_col[k];
        if (std::isfinite(x) && std::isfinite(y)) {
            if (x != 0.0 && y != 0.0) {
                mpq_set_d(qa, x);
                mpq_set_d(qb, y);
                mpq_mul(prod, qa, qb);
                mpq_add(sum, sum, prod);
            }
            continue;
        }
        if (std::isnan(x) || std::isnan(y) || x == 0.0 || y == 0.0) {
            nan_flag = true;
            break;
        }
        if (std::signbit(x) == std::signbit(y)) {
            pinf = true;
        } else {
            ninf = true;
        }
    }
    uint64_t res_bits = 0ULL;
    if (nan_flag || (pinf && ninf)) {
        res_bits = fp64_emu_test::kQNaNBits;
    } else if (pinf) {
        res_bits = fp64_emu_test::kInfBits;
    } else if (ninf) {
        res_bits = fp64_emu_test::kSignBit | fp64_emu_test::kInfBits;
    } else if (mpq_sgn(sum) == 0) {
        res_bits = 0ULL;
    } else {
        fp64_emu_test::MpfrIeeeScope scope;
        mpfr_t mr;
        mpfr_init2(mr, 53);
        const int t = mpfr_set_q(mr, sum, MPFR_RNDN);
        res_bits = fp64_emu_test::mpfr_finalize_f64(mr, t, MPFR_RNDN);
        mpfr_clear(mr);
    }
    mpq_clear(sum);
    mpq_clear(qa);
    mpq_clear(qb);
    mpq_clear(prod);
    return res_bits;
}

uint64_t read_u64_cyclic(const uint8_t* data, std::size_t len, std::size_t& pos) noexcept {
    uint64_t v = 0;
    for (int i = 0; i < 8; ++i) {
        const uint8_t byte = data[pos % len];
        v |= static_cast<uint64_t>(byte) << (8 * i);
        ++pos;
    }
    return v;
}

void run_one_input(GpuState* gpu, const uint8_t* data, std::size_t size) {
    if (size < 18u) return;
    const uint8_t mode = data[0] % 3u;
    const uint8_t* body = data + 1;
    const std::size_t body_len = size - 1;

    if (mode == 0u) {
        std::array<CoreLaneIn, kWarpLanes> h_in{};
        std::array<CoreLaneOut, kWarpLanes> h_out{};
        std::size_t pos = 0;
        for (int i = 0; i < kWarpLanes; ++i) {
            if (pos + 26u <= body_len || i == 0) {
                h_in[i].op = body[pos % body_len];
                ++pos;
                h_in[i].rnd = body[pos % body_len];
                ++pos;
                h_in[i].ba = read_u64_cyclic(body, body_len, pos);
                h_in[i].bb = read_u64_cyclic(body, body_len, pos);
                h_in[i].bc = read_u64_cyclic(body, body_len, pos);
            } else {
                h_in[i] = h_in[0];
                h_in[i].op = static_cast<uint8_t>((h_in[0].op + i) % 7u);
                h_in[i].rnd = static_cast<uint8_t>((h_in[0].rnd + (i >> 2)) & 3u);
                h_in[i].ba ^= (static_cast<uint64_t>(i & 1) << 63);
            }
        }
        run_core_warp(gpu, h_in.data(), h_out.data());
        for (int i = 0; i < kWarpLanes; ++i) {
            if (!h_out[i].valid) {
                std::fprintf(
                    stderr,
                    "CUFUZZ CORE INVALID ufp64 lane=%d op=%u rnd=%u a=0x%016llx b=0x%016llx "
                    "c=0x%016llx\n",
                    i,
                    h_in[i].op % 7u,
                    h_in[i].rnd & 3u,
                    static_cast<unsigned long long>(h_in[i].ba),
                    static_cast<unsigned long long>(h_in[i].bb),
                    static_cast<unsigned long long>(h_in[i].bc)
                );
                std::abort();
            }
            const uint64_t ref =
                mpfr_core_oracle(h_in[i].op, h_in[i].rnd, h_in[i].ba, h_in[i].bb, h_in[i].bc);
            if (!fp64_emu_test::bits_equal_ieee(h_out[i].bits, ref)) {
                std::fprintf(
                    stderr,
                    "CUFUZZ CORE MISMATCH lane=%d op=%u rnd=%u a=0x%016llx b=0x%016llx c=0x%016llx "
                    "gpu=0x%016llx mpfr=0x%016llx\n",
                    i,
                    h_in[i].op % 7u,
                    h_in[i].rnd & 3u,
                    static_cast<unsigned long long>(h_in[i].ba),
                    static_cast<unsigned long long>(h_in[i].bb),
                    static_cast<unsigned long long>(h_in[i].bc),
                    static_cast<unsigned long long>(h_out[i].bits),
                    static_cast<unsigned long long>(ref)
                );
                std::abort();
            }
        }
        return;
    }

    if (mode == 1u) {
        std::array<MathLaneIn, kWarpLanes> h_in{};
        std::array<uint64_t, kWarpLanes> h_out{};
        std::size_t pos = 0;
        for (int i = 0; i < kWarpLanes; ++i) {
            if (pos + 17u <= body_len || i == 0) {
                h_in[i].fid = static_cast<int32_t>(body[pos % body_len] % 36u);
                ++pos;
                h_in[i].bx = read_u64_cyclic(body, body_len, pos);
                h_in[i].by = read_u64_cyclic(body, body_len, pos);
            } else {
                h_in[i] = h_in[0];
                h_in[i].bx = h_in[0].bx + static_cast<uint64_t>(i);
            }
        }
        run_math_warp(gpu, h_in.data(), h_out.data());
        for (int i = 0; i < kWarpLanes; ++i) {
            const uint64_t ref = fp64_emu_test::mpfr_oracle_36(h_in[i].fid, h_in[i].bx, h_in[i].by);
            if (!fp64_emu_test::bits_equal_ieee(h_out[i], ref)) {
                std::fprintf(
                    stderr,
                    "CUFUZZ MATH MISMATCH lane=%d id=%d x=0x%016llx y=0x%016llx "
                    "gpu=0x%016llx mpfr=0x%016llx\n",
                    i,
                    h_in[i].fid,
                    static_cast<unsigned long long>(h_in[i].bx),
                    static_cast<unsigned long long>(h_in[i].by),
                    static_cast<unsigned long long>(h_out[i]),
                    static_cast<unsigned long long>(ref)
                );
                std::abort();
            }
        }
        return;
    }

    if (!has_cublas()) return;
    const int M = 1 + static_cast<int>(body[0] % kMaxDgemmM);
    const int N = 1 + static_cast<int>(body[1] % kMaxDgemmN);
    const int K = 1 + static_cast<int>(body[2] % kMaxDgemmK);
    const bool trans_b = (body[3] & 1u) != 0u;
    std::size_t pos = 4;
    const std::size_t na = static_cast<std::size_t>(M) * static_cast<std::size_t>(K);
    const std::size_t nb = static_cast<std::size_t>(K) * static_cast<std::size_t>(N);
    const std::size_t nc = static_cast<std::size_t>(M) * static_cast<std::size_t>(N);
    std::vector<double> h_a(na), h_b(nb), h_c_tc(nc), h_c_ref(nc);
    for (std::size_t i = 0; i < na; ++i) {
        h_a[i] = fp64_emu_test::u64_to_d(read_u64_cyclic(body, body_len, pos));
    }
    for (std::size_t i = 0; i < nb; ++i) {
        h_b[i] = fp64_emu_test::u64_to_d(read_u64_cyclic(body, body_len, pos));
    }
    run_dgemm(gpu, M, N, K, trans_b, h_a.data(), h_b.data(), h_c_tc.data(), h_c_ref.data());

    std::vector<double> b_col(static_cast<std::size_t>(K));
    for (int i = 0; i < M; ++i) {
        for (int j = 0; j < N; ++j) {
            for (int k = 0; k < K; ++k) {
                const std::size_t idx = trans_b ? static_cast<std::size_t>(j) * K + k
                                                : static_cast<std::size_t>(k) * N + j;
                b_col[static_cast<std::size_t>(k)] = h_b[idx];
            }
            const uint64_t exact_bits =
                exact_dot_gmp(&h_a[static_cast<std::size_t>(i) * K], b_col.data(), K);
            const std::size_t c_idx = static_cast<std::size_t>(i) * N + j;
            const uint64_t got_tc = fp64_emu_test::d_to_u64(h_c_tc[c_idx]);
            const uint64_t got_ref = fp64_emu_test::d_to_u64(h_c_ref[c_idx]);
            if (!fp64_emu_test::bits_equal_ieee(got_tc, exact_bits) ||
                !fp64_emu_test::bits_equal_ieee(got_ref, exact_bits)) {
                std::fprintf(
                    stderr,
                    "CUFUZZ DGEMM MISMATCH (%d,%d) M=%d N=%d K=%d transB=%d "
                    "tc=0x%016llx ref=0x%016llx gmp=0x%016llx\n",
                    i,
                    j,
                    M,
                    N,
                    K,
                    trans_b ? 1 : 0,
                    static_cast<unsigned long long>(got_tc),
                    static_cast<unsigned long long>(got_ref),
                    static_cast<unsigned long long>(exact_bits)
                );
                std::abort();
            }
        }
    }
}

void append_u64(std::vector<uint8_t>& buf, uint64_t v) {
    for (int i = 0; i < 8; ++i) buf.push_back(static_cast<uint8_t>((v >> (8 * i)) & 0xFFu));
}

std::vector<std::pair<std::string, std::vector<uint8_t>>> make_builtin_seeds() {
    std::vector<std::pair<std::string, std::vector<uint8_t>>> seeds;

    {
        std::vector<uint8_t> b{0u, 3u, 2u};
        append_u64(b, 0x3ff0000000000001ULL);
        append_u64(b, 0x3ff0000000000001ULL);
        append_u64(b, 0xbff0000000000002ULL);
        seeds.emplace_back("seed_00_core_fma_dir.bin", std::move(b));
    }
    {
        std::vector<uint8_t> b{0u, 4u, 3u};
        append_u64(b, 0x0010000000000001ULL);
        append_u64(b, 0x4008000000000000ULL);
        append_u64(b, 0x0000000000000001ULL);
        seeds.emplace_back("seed_01_core_div_subnorm.bin", std::move(b));
    }
    {
        std::vector<uint8_t> b{0u, 6u, 0u};
        append_u64(b, 0x41a123456789abcdULL);
        append_u64(b, 0x3e5fedcba9876543ULL);
        append_u64(b, 0xbff0000000000000ULL);
        seeds.emplace_back("seed_02_core_presplit.bin", std::move(b));
    }
    {
        std::vector<uint8_t> b{1u, 7u};
        append_u64(b, 0x3feffff4b9f9ee34ULL);
        append_u64(b, 0xc18f7acb6183f507ULL);
        seeds.emplace_back("seed_03_math_pow_a1.bin", std::move(b));
    }
    {
        std::vector<uint8_t> b{1u, 14u};
        append_u64(b, 0x3b58000000000000ULL);
        append_u64(b, 0x7e70000000000000ULL);
        seeds.emplace_back("seed_04_math_atan2_a1.bin", std::move(b));
    }
    {
        std::vector<uint8_t> b{1u, 30u};
        append_u64(b, 0x7f5754d9278b51a7ULL);
        append_u64(b, 0ULL);
        b.push_back(30u);
        append_u64(b, 0xc02e000000001ae0ULL);
        append_u64(b, 0ULL);
        seeds.emplace_back("seed_05_math_lgamma_a2.bin", std::move(b));
    }
    {
        std::vector<uint8_t> b{1u, 6u};
        append_u64(b, 0x3f7f9798803fb4c8ULL);
        append_u64(b, 0ULL);
        b.push_back(2u);
        append_u64(b, 0x3f9e4ebb518947eeULL);
        append_u64(b, 0ULL);
        seeds.emplace_back("seed_06_math_narrow.bin", std::move(b));
    }
    {
        std::vector<uint8_t> b{2u, 1u, 1u, 11u, 0u};
        constexpr double kA[] = {
            0x1p40,  0x1p-12, 0x1p-13, -0x1p-13, 0x1p-14, 0x1p-15, 0x1p-16, 0x1p-17,
            0x1p-18, 0x1p-19, 0x1p-20, 0x1p-21,  0x1p60,  1.0,     -1.0,    0.5,
            -0.5,    0.25,    -0.25,   0.125,    -0.125,  0.0625,  -0.0625, 1.0,
        };
        for (double v : kA) append_u64(b, fp64_emu_test::d_to_u64(v));
        for (int i = 0; i < 24; ++i) {
            append_u64(b, fp64_emu_test::d_to_u64((i & 1) ? 1.0 : -1.0));
        }
        seeds.emplace_back("seed_07_dgemm_outlier.bin", std::move(b));
    }
    {
        std::vector<uint8_t> b{2u, 3u, 2u, 7u, 1u};
        for (int i = 0; i < 32; ++i) {
            const double v =
                (i % 5 == 0) ? -0.0 : std::ldexp(1.0 + 0.125 * (i & 7), (i % 9) * 12 - 48);
            append_u64(b, fp64_emu_test::d_to_u64(v));
        }
        seeds.emplace_back("seed_08_dgemm_transb.bin", std::move(b));
    }
    return seeds;
}

std::vector<uint8_t> read_input_bytes(const char* path) {
    std::vector<uint8_t> buf;
    if (path != nullptr) {
        std::ifstream ifs(path, std::ios::binary);
        if (!ifs) return buf;
        buf.assign(std::istreambuf_iterator<char>(ifs), std::istreambuf_iterator<char>());
    } else {
        char chunk[4096];
        while (std::size_t n = std::fread(chunk, 1, sizeof(chunk), stdin)) {
            buf.insert(
                buf.end(), reinterpret_cast<uint8_t*>(chunk), reinterpret_cast<uint8_t*>(chunk) + n
            );
        }
    }
    return buf;
}

struct GpuDeleter {
    void operator()(GpuState* s) const noexcept {
        destroy_gpu_state(s);
    }
};

}  // namespace

int main(int argc, char** argv) try {
    if (argc >= 2 && std::string(argv[1]) == "--write-seeds") {
        if (argc < 3) {
            std::fprintf(stderr, "Usage: %s --write-seeds <dir>\n", argv[0]);
            return 2;
        }
        const std::filesystem::path dir{argv[2]};
        std::filesystem::create_directories(dir);
        const auto seeds = make_builtin_seeds();
        for (const auto& [name, bytes] : seeds) {
            std::ofstream ofs(dir / name, std::ios::binary);
            ofs.write(
                reinterpret_cast<const char*>(bytes.data()),
                static_cast<std::streamsize>(bytes.size())
            );
        }
        std::printf("Wrote %zu cuFuzz seeds to %s\n", seeds.size(), dir.c_str());
        return 0;
    }

    if (argc >= 2 && std::string(argv[1]) == "--self-test") {
        std::unique_ptr<GpuState, GpuDeleter> gpu{create_gpu_state()};
        const auto seeds = make_builtin_seeds();
        for (const auto& [name, bytes] : seeds) {
            run_one_input(gpu.get(), bytes.data(), bytes.size());
        }
        std::printf("PASS: fuzz-cufuzz-gpu --self-test (%zu GPU seeds verified)\n", seeds.size());
        return 0;
    }

    const char* input_path = (argc >= 2) ? argv[1] : nullptr;

#if defined(__AFL_HAVE_MANUAL_CONTROL) && defined(FUZZ_CUFUZZ_PERSISTENT)
    // Forkserver MUST fork before CUDA context initialization (CUDA contexts are invalid across
    // fork).
    __AFL_INIT();
    std::unique_ptr<GpuState, GpuDeleter> gpu{create_gpu_state()};
    unsigned char* buf = __AFL_FUZZ_TESTCASE_BUF;
    while (__AFL_LOOP(1000)) {
        signal_iteration(gpu.get(), kSignalStart);
        const int len = __AFL_FUZZ_TESTCASE_LEN;
        if (len > 0) {
            run_one_input(gpu.get(), buf, static_cast<std::size_t>(len));
        }
        signal_iteration(gpu.get(), kSignalEnd);
    }
    (void)input_path;
#else
    std::unique_ptr<GpuState, GpuDeleter> gpu{create_gpu_state()};
    const auto bytes = read_input_bytes(input_path);
    if (!bytes.empty()) {
        run_one_input(gpu.get(), bytes.data(), bytes.size());
    }
#endif
    return 0;
} catch (const std::exception& e) {
    std::fprintf(stderr, "fuzz-cufuzz-gpu error: %s\n", e.what());
    return 1;
}
