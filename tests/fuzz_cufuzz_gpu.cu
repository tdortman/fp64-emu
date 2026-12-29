// GPU coverage-guided fuzzing harness for NVIDIA cuFuzz (NVlabs/cuFuzz) and Compute Sanitizer.
//
// Exercises device-side CUDA execution paths on sm_120 and checks every output against
// independent CPU oracles (MPFR + exact GMP rational arithmetic), aborting on any mismatch,
// invalid unpacked representation, or CUDA failure:
//   - Mode 0: ufp64 RNE + directed-rounding (rz/rd/ru) add/sub/mul/fma/div/sqrt + fma_presplit_fast
//   - Mode 1: all 34 public ufp64 math functions (36 entry points), 0-ULP RNE vs MPFR
//   - Mode 2: dgemm_tc::gemm_exact_tc & gemm_exact_kulisch_ref vs exact GMP rational arithmetic
//
// Compatible with:
//   - Vanilla nvcc build (Meson target `fuzz-cufuzz-gpu`): `--self-test`, `--write-seeds <dir>`,
//     single-file `<input>` replay, `compute-sanitizer` (memcheck/racecheck/initcheck/synccheck),
//     and cuFuzz SAND wrappers (`ORIGINAL_APP=build/tests/fuzz-cufuzz-gpu`).
//   - cuFuzz AFL++ persistent build (`nvcc --compiler-bindir
//   $CUFUZZ_DIR/Tools/AFLplusplus/afl-clang-fast++`):
//     amortizes CUDA/cuBLAS setup via `__AFL_INIT()` and `while (__AFL_LOOP(1000))`.

#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>
#ifdef FP64_EMU_HAVE_CUBLAS
    #include <cublas_v2.h>
    #include <fp64_emu/dgemm_tc.cuh>
#endif

#include "mpfr_oracle.hpp"

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/launch>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <gmp.h>
#include <mpfr.h>

#include <algorithm>
#include <array>
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <stdexcept>
#include <string>
#include <vector>

namespace {

using namespace fp64_emu;

constexpr int kWarpLanes = 32;
constexpr int kMaxDgemmM = 8;
constexpr int kMaxDgemmN = 8;
constexpr int kMaxDgemmK = 48;

struct CoreLaneIn {
    uint64_t ba;
    uint64_t bb;
    uint64_t bc;
    uint8_t op;
    uint8_t rnd;
};

struct CoreLaneOut {
    uint64_t bits;
    uint8_t valid;
};

struct MathLaneIn {
    uint64_t bx;
    uint64_t by;
    int32_t fid;
};

__device__ bool is_valid_ufp64(ufp64 v) noexcept {
    // Matches Ufp64.Valid in proofs/Ufp64Proofs/Spec.lean and check_ufp64_invariant in
    // fuzz_ufp64.cu.
    if (v.exp != v.exp) return true;  // NaN
    const int64_t s64 = v.m >> 63;
    const auto mag = static_cast<uint64_t>((v.m ^ s64) - s64);
    if ((mag & 0xFFULL) != 0ULL) return false;
    if (mag < (1ULL << 60) || mag > (1ULL << 61)) return false;
    if (v.exp == -detail::unpacked::kInf || v.exp == detail::unpacked::kInf) return true;
    if (truncf(v.exp) != v.exp) return false;
    const int e = static_cast<int>(v.exp);
    if (e < -1075 || e > 1023) return false;
    if (mag == (1ULL << 61) && e >= 1023) return false;
    if (e < -1022) {
        const int shift = (-1022 - e) + 8;
        if (shift >= 64) return false;
        if ((mag & ((1ULL << shift) - 1ULL)) != 0ULL) return false;
    }
    return true;
}

__global__ void k_fuzz_core_warp(const CoreLaneIn* in, CoreLaneOut* out) {
    const int tid = static_cast<int>(threadIdx.x);
    if (tid >= kWarpLanes) return;
    const CoreLaneIn lane = in[tid];
    const ufp64 a{__longlong_as_double(static_cast<long long>(lane.ba))};
    const ufp64 b{__longlong_as_double(static_cast<long long>(lane.bb))};
    const ufp64 c{__longlong_as_double(static_cast<long long>(lane.bc))};

    ufp64 res{};
    switch (lane.op % 7u) {
        case 0:
            switch (lane.rnd & 3u) {
                case 0:
                    res = a + b;
                    break;
                case 1:
                    res = add_rz(a, b);
                    break;
                case 2:
                    res = add_rd(a, b);
                    break;
                default:
                    res = add_ru(a, b);
                    break;
            }
            break;
        case 1:
            switch (lane.rnd & 3u) {
                case 0:
                    res = a - b;
                    break;
                case 1:
                    res = sub_rz(a, b);
                    break;
                case 2:
                    res = sub_rd(a, b);
                    break;
                default:
                    res = sub_ru(a, b);
                    break;
            }
            break;
        case 2:
            switch (lane.rnd & 3u) {
                case 0:
                    res = a * b;
                    break;
                case 1:
                    res = mul_rz(a, b);
                    break;
                case 2:
                    res = mul_rd(a, b);
                    break;
                default:
                    res = mul_ru(a, b);
                    break;
            }
            break;
        case 3:
            switch (lane.rnd & 3u) {
                case 0:
                    res = fma(a, b, c);
                    break;
                case 1:
                    res = fma_rz(a, b, c);
                    break;
                case 2:
                    res = fma_rd(a, b, c);
                    break;
                default:
                    res = fma_ru(a, b, c);
                    break;
            }
            break;
        case 4:
            switch (lane.rnd & 3u) {
                case 0:
                    res = a / b;
                    break;
                case 1:
                    res = div_rz(a, b);
                    break;
                case 2:
                    res = div_rd(a, b);
                    break;
                default:
                    res = div_ru(a, b);
                    break;
            }
            break;
        case 5:
            switch (lane.rnd & 3u) {
                case 0:
                    res = sqrt(a);
                    break;
                case 1:
                    res = sqrt_rz(a);
                    break;
                case 2:
                    res = sqrt_rd(a);
                    break;
                default:
                    res = sqrt_ru(a);
                    break;
            }
            break;
        default: {
            const int32_t a0 = static_cast<int32_t>(a.m);
            const int32_t a1 = static_cast<int32_t>((a.m + 0x80000000LL) >> 32);
            const float a_exp4 = __fadd_rn(a.exp, 4.0f);
            const int32_t b0 = static_cast<int32_t>(b.m);
            const int32_t b1 = static_cast<int32_t>((b.m + 0x80000000LL) >> 32);
            bool cold = false;
            res = fma_presplit_fast(a0, a1, a_exp4, b0, b1, b.exp, c, cold);
            if (cold) {
                res = fma_presplit_fallback(a0, a1, a_exp4, b0, b1, b.exp, c);
            }
            break;
        }
    }

    out[tid].bits = static_cast<uint64_t>(__double_as_longlong(static_cast<double>(res)));
    out[tid].valid = is_valid_ufp64(res) ? 1u : 0u;
}

__device__ double eval_math_36(int id, double xd, double yd) noexcept {
    const ufp64 x{xd};
    const ufp64 y{yd};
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
        default:
            return 0.0;
    }
}

__global__ void k_fuzz_math_warp(const MathLaneIn* in, uint64_t* out) {
    const int tid = static_cast<int>(threadIdx.x);
    if (tid >= kWarpLanes) return;
    const MathLaneIn lane = in[tid];
    const double xd = __longlong_as_double(static_cast<long long>(lane.bx));
    const double yd = __longlong_as_double(static_cast<long long>(lane.by));
    const double res = eval_math_36(lane.fid, xd, yd);
    out[tid] = static_cast<uint64_t>(__double_as_longlong(res));
}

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

#ifdef FP64_EMU_HAVE_CUBLAS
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
#endif

struct FuzzContext {
    cuda::device_ref dev;
    cuda::stream stream;
    cuda::device_memory_pool_ref pool;
    cuda::device_buffer<CoreLaneIn> d_core_in;
    cuda::device_buffer<CoreLaneOut> d_core_out;
    cuda::device_buffer<MathLaneIn> d_math_in;
    cuda::device_buffer<uint64_t> d_math_out;
#ifdef FP64_EMU_HAVE_CUBLAS
    cublasHandle_t cublas{};
    dgemm_tc::workspace tc_ws;
    cuda::device_buffer<double> d_a;
    cuda::device_buffer<double> d_b;
    cuda::device_buffer<double> d_c_tc;
    cuda::device_buffer<double> d_c_ref;
#endif

    explicit FuzzContext(cuda::device_ref d)
        : dev(d),
          stream(d),
          pool(cuda::device_default_memory_pool(d)),
          d_core_in(cuda::make_buffer<CoreLaneIn>(stream, pool, kWarpLanes, cuda::no_init)),
          d_core_out(cuda::make_buffer<CoreLaneOut>(stream, pool, kWarpLanes, cuda::no_init)),
          d_math_in(cuda::make_buffer<MathLaneIn>(stream, pool, kWarpLanes, cuda::no_init)),
          d_math_out(cuda::make_buffer<uint64_t>(stream, pool, kWarpLanes, cuda::no_init))
#ifdef FP64_EMU_HAVE_CUBLAS
          ,
          tc_ws(d, stream),
          d_a(cuda::make_buffer<double>(
              stream,
              pool,
              static_cast<std::size_t>(kMaxDgemmM * kMaxDgemmK),
              cuda::no_init
          )),
          d_b(cuda::make_buffer<double>(
              stream,
              pool,
              static_cast<std::size_t>(kMaxDgemmK * kMaxDgemmN),
              cuda::no_init
          )),
          d_c_tc(
              cuda::make_buffer<double>(
                  stream,
                  pool,
                  static_cast<std::size_t>(kMaxDgemmM * kMaxDgemmN),
                  cuda::no_init
              )
          ),
          d_c_ref(
              cuda::make_buffer<double>(
                  stream,
                  pool,
                  static_cast<std::size_t>(kMaxDgemmM * kMaxDgemmN),
                  cuda::no_init
              )
          )
#endif
    {
#ifdef FP64_EMU_HAVE_CUBLAS
        if (cublasCreate(&cublas) != CUBLAS_STATUS_SUCCESS ||
            cublasSetStream(cublas, stream.get()) != CUBLAS_STATUS_SUCCESS) {
            throw std::runtime_error("cublasCreate/cublasSetStream failed");
        }
#endif
        stream.sync();
    }

    ~FuzzContext() {
#ifdef FP64_EMU_HAVE_CUBLAS
        if (cublas) cublasDestroy(cublas);
#endif
    }
};

uint64_t read_u64_cyclic(const uint8_t* data, std::size_t len, std::size_t& pos) noexcept {
    uint64_t v = 0;
    for (int i = 0; i < 8; ++i) {
        const uint8_t byte = data[pos % len];
        v |= static_cast<uint64_t>(byte) << (8 * i);
        ++pos;
    }
    return v;
}

void run_one_input(FuzzContext& ctx, const uint8_t* data, std::size_t size) {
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
                // Mix lanes within the warp to drive heterogeneous warp divergence.
                h_in[i] = h_in[0];
                h_in[i].op = static_cast<uint8_t>((h_in[0].op + i) % 7u);
                h_in[i].rnd = static_cast<uint8_t>((h_in[0].rnd + (i >> 2)) & 3u);
                h_in[i].ba ^= (static_cast<uint64_t>(i & 1) << 63);
            }
        }
        cuda::copy_bytes(
            ctx.stream,
            cuda::std::span<const CoreLaneIn>{h_in.data(), kWarpLanes},
            cuda::std::span<CoreLaneIn>{ctx.d_core_in.data(), kWarpLanes}
        );
        cuda::launch(
            ctx.stream,
            cuda::make_config(cuda::grid_dims<1>(), cuda::block_dims<kWarpLanes>()),
            k_fuzz_core_warp,
            ctx.d_core_in.data(),
            ctx.d_core_out.data()
        );
        cuda::copy_bytes(
            ctx.stream,
            cuda::std::span<const CoreLaneOut>{ctx.d_core_out.data(), kWarpLanes},
            cuda::std::span<CoreLaneOut>{h_out.data(), kWarpLanes}
        );
        ctx.stream.sync();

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
        cuda::copy_bytes(
            ctx.stream,
            cuda::std::span<const MathLaneIn>{h_in.data(), kWarpLanes},
            cuda::std::span<MathLaneIn>{ctx.d_math_in.data(), kWarpLanes}
        );
        cuda::launch(
            ctx.stream,
            cuda::make_config(cuda::grid_dims<1>(), cuda::block_dims<kWarpLanes>()),
            k_fuzz_math_warp,
            ctx.d_math_in.data(),
            ctx.d_math_out.data()
        );
        cuda::copy_bytes(
            ctx.stream,
            cuda::std::span<const uint64_t>{ctx.d_math_out.data(), kWarpLanes},
            cuda::std::span<uint64_t>{h_out.data(), kWarpLanes}
        );
        ctx.stream.sync();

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

#ifdef FP64_EMU_HAVE_CUBLAS
    const int M = 1 + static_cast<int>(body[0] % kMaxDgemmM);
    const int N = 1 + static_cast<int>(body[1] % kMaxDgemmN);
    const int K = 1 + static_cast<int>(body[2] % kMaxDgemmK);
    const bool trans_b = (body[3] & 1u) != 0u;
    std::size_t pos = 4;
    const std::size_t na = static_cast<std::size_t>(M * K);
    const std::size_t nb = static_cast<std::size_t>(K * N);
    const std::size_t nc = static_cast<std::size_t>(M * N);
    std::vector<double> h_a(na), h_b(nb), h_c_tc(nc), h_c_ref(nc);
    for (std::size_t i = 0; i < na; ++i) {
        h_a[i] = fp64_emu_test::u64_to_d(read_u64_cyclic(body, body_len, pos));
    }
    for (std::size_t i = 0; i < nb; ++i) {
        h_b[i] = fp64_emu_test::u64_to_d(read_u64_cyclic(body, body_len, pos));
    }
    cuda::copy_bytes(
        ctx.stream,
        cuda::std::span<const double>{h_a.data(), na},
        cuda::std::span<double>{ctx.d_a.data(), na}
    );
    cuda::copy_bytes(
        ctx.stream,
        cuda::std::span<const double>{h_b.data(), nb},
        cuda::std::span<double>{ctx.d_b.data(), nb}
    );
    if (trans_b) {
        dgemm_tc::gemm_exact_tc<true>(
            ctx.cublas,
            ctx.tc_ws,
            ctx.stream,
            ctx.d_a.data(),
            ctx.d_b.data(),
            ctx.d_c_tc.data(),
            M,
            N,
            K
        );
        dgemm_tc::gemm_exact_kulisch_ref<true>(
            ctx.stream, ctx.d_a.data(), ctx.d_b.data(), ctx.d_c_ref.data(), M, N, K
        );
    } else {
        dgemm_tc::gemm_exact_tc<false>(
            ctx.cublas,
            ctx.tc_ws,
            ctx.stream,
            ctx.d_a.data(),
            ctx.d_b.data(),
            ctx.d_c_tc.data(),
            M,
            N,
            K
        );
        dgemm_tc::gemm_exact_kulisch_ref<false>(
            ctx.stream, ctx.d_a.data(), ctx.d_b.data(), ctx.d_c_ref.data(), M, N, K
        );
    }
    cuda::copy_bytes(
        ctx.stream,
        cuda::std::span<const double>{ctx.d_c_tc.data(), nc},
        cuda::std::span<double>{h_c_tc.data(), nc}
    );
    cuda::copy_bytes(
        ctx.stream,
        cuda::std::span<const double>{ctx.d_c_ref.data(), nc},
        cuda::std::span<double>{h_c_ref.data(), nc}
    );
    ctx.stream.sync();

    std::vector<double> b_col(static_cast<std::size_t>(K));
    for (int i = 0; i < M; ++i) {
        for (int j = 0; j < N; ++j) {
            for (int k = 0; k < K; ++k) {
                b_col[static_cast<std::size_t>(k)] = trans_b
                                                         ? h_b[static_cast<std::size_t>(j * K + k)]
                                                         : h_b[static_cast<std::size_t>(k * N + j)];
            }
            const uint64_t exact_bits =
                exact_dot_gmp(&h_a[static_cast<std::size_t>(i * K)], b_col.data(), K);
            const uint64_t got_tc =
                fp64_emu_test::d_to_u64(h_c_tc[static_cast<std::size_t>(i * N + j)]);
            const uint64_t got_ref =
                fp64_emu_test::d_to_u64(h_c_ref[static_cast<std::size_t>(i * N + j)]);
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
#endif
}

void append_u64(std::vector<uint8_t>& buf, uint64_t v) {
    for (int i = 0; i < 8; ++i) buf.push_back(static_cast<uint8_t>((v >> (8 * i)) & 0xFFu));
}

std::vector<std::pair<std::string, std::vector<uint8_t>>> make_builtin_seeds() {
    std::vector<std::pair<std::string, std::vector<uint8_t>>> seeds;

    // Seed 0: Core RNE + directed FMA tie & cancellation.
    {
        std::vector<uint8_t> b{0u, 3u, 2u};
        append_u64(b, 0x3ff0000000000001ULL);
        append_u64(b, 0x3ff0000000000001ULL);
        append_u64(b, 0xbff0000000000002ULL);
        seeds.emplace_back("seed_00_core_fma_dir.bin", std::move(b));
    }
    // Seed 1: Core div/sqrt subnormal and near-midpoint boundary.
    {
        std::vector<uint8_t> b{0u, 4u, 3u};
        append_u64(b, 0x0010000000000001ULL);
        append_u64(b, 0x4008000000000000ULL);
        append_u64(b, 0x0000000000000001ULL);
        seeds.emplace_back("seed_01_core_div_subnorm.bin", std::move(b));
    }
    // Seed 2: Core fma_presplit_fast.
    {
        std::vector<uint8_t> b{0u, 6u, 0u};
        append_u64(b, 0x41a123456789abcdULL);
        append_u64(b, 0x3e5fedcba9876543ULL);
        append_u64(b, 0xbff0000000000000ULL);
        seeds.emplace_back("seed_02_core_presplit.bin", std::move(b));
    }
    // Seed 3: Math pow near-1 large exponent (A1 regression).
    {
        std::vector<uint8_t> b{1u, 7u};
        append_u64(b, 0x3feffff4b9f9ee34ULL);
        append_u64(b, 0xc18f7acb6183f507ULL);
        seeds.emplace_back("seed_03_math_pow_a1.bin", std::move(b));
    }
    // Seed 4: Math atan2 exact subnormal midpoint (A1 regression).
    {
        std::vector<uint8_t> b{1u, 14u};
        append_u64(b, 0x3b58000000000000ULL);
        append_u64(b, 0x7e70000000000000ULL);
        seeds.emplace_back("seed_04_math_atan2_a1.bin", std::move(b));
    }
    // Seed 5: Math lgamma overflow edge & negative near-integer (A1/A2 regressions).
    {
        std::vector<uint8_t> b{1u, 30u};
        append_u64(b, 0x7f5754d9278b51a7ULL);
        append_u64(b, 0ULL);
        b.push_back(30u);
        append_u64(b, 0xc02e000000001ae0ULL);
        append_u64(b, 0ULL);
        seeds.emplace_back("seed_05_math_lgamma_a2.bin", std::move(b));
    }
    // Seed 6: Math log1p/expm1/asin/atan narrow-range triggers.
    {
        std::vector<uint8_t> b{1u, 6u};
        append_u64(b, 0x3f7f9798803fb4c8ULL);
        append_u64(b, 0ULL);
        b.push_back(2u);
        append_u64(b, 0x3f9e4ebb518947eeULL);
        append_u64(b, 0ULL);
        seeds.emplace_back("seed_06_math_narrow.bin", std::move(b));
    }
    // Seed 7: DGEMM A3-style outlier + certificate case (M=2, N=2, K=12, TransB=0).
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
    // Seed 8: DGEMM TransB=1 with mixed exponents & zeros.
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

    if (cuda::devices.size() == 0) {
        std::fprintf(stderr, "No CUDA devices available\n");
        return 1;
    }
    FuzzContext ctx{cuda::devices[0]};

    if (argc >= 2 && std::string(argv[1]) == "--self-test") {
        const auto seeds = make_builtin_seeds();
        for (const auto& [name, bytes] : seeds) {
            run_one_input(ctx, bytes.data(), bytes.size());
        }
        std::printf("PASS: fuzz-cufuzz-gpu --self-test (%zu GPU seeds verified)\n", seeds.size());
        return 0;
    }

    const char* input_path = (argc >= 2) ? argv[1] : nullptr;

#ifdef __AFL_HAVE_MANUAL_CONTROL
    __AFL_INIT();
    while (__AFL_LOOP(1000)) {
        const auto bytes = read_input_bytes(input_path);
        if (!bytes.empty()) {
            run_one_input(ctx, bytes.data(), bytes.size());
        }
    }
#else
    const auto bytes = read_input_bytes(input_path);
    if (!bytes.empty()) {
        run_one_input(ctx, bytes.data(), bytes.size());
    }
#endif
    return 0;
} catch (const std::exception& e) {
    std::fprintf(stderr, "fuzz-cufuzz-gpu error: %s\n", e.what());
    return 1;
}
