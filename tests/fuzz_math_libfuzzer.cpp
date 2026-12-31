// Coverage-guided LLVM libFuzzer harness for all 34 public ufp64 math functions (36 entry points)
// checked for 0-ULP IEEE-754 RNE bit-exactness against MPFR under ASan + UBSan.
//
// Build (inside nix develop):
//   clang++ -x cuda --cuda-host-only --cuda-path=$CUDA_HOME --cuda-gpu-arch=sm_120 \
//     -Wno-unknown-cuda-version -std=c++20 -O2 -g -fsanitize=fuzzer,address,undefined \
//     -Iinclude -Itests tests/fuzz_math_libfuzzer.cpp -lmpfr -lgmp -o build/fuzz-math-libfuzzer

#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>

#include "mpfr_oracle.hpp"

#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace {

using namespace fp64_emu;

uint64_t eval_ufp64_36(int id, uint64_t bx, uint64_t by) noexcept {
    ufp64 x{fp64_emu_test::u64_to_d(bx)};
    ufp64 y{fp64_emu_test::u64_to_d(by)};
    double res = 0.0;
    switch (id) {
        case 0:
            res = static_cast<double>(exp(x));
            break;
        case 1:
            res = static_cast<double>(exp2(x));
            break;
        case 2:
            res = static_cast<double>(expm1(x));
            break;
        case 3:
            res = static_cast<double>(log(x));
            break;
        case 4:
            res = static_cast<double>(log2(x));
            break;
        case 5:
            res = static_cast<double>(log10(x));
            break;
        case 6:
            res = static_cast<double>(log1p(x));
            break;
        case 7:
            res = static_cast<double>(pow(x, y));
            break;
        case 8:
            res = static_cast<double>(sin(x));
            break;
        case 9:
            res = static_cast<double>(cos(x));
            break;
        case 10:
            res = static_cast<double>(tan(x));
            break;
        case 11:
            res = static_cast<double>(sinpi(x));
            break;
        case 12:
            res = static_cast<double>(cospi(x));
            break;
        case 13:
            res = static_cast<double>(atan(x));
            break;
        case 14:
            res = static_cast<double>(atan2(x, y));
            break;
        case 15:
            res = static_cast<double>(asin(x));
            break;
        case 16:
            res = static_cast<double>(acos(x));
            break;
        case 17:
            res = static_cast<double>(hypot(x, y));
            break;
        case 18:
            res = static_cast<double>(cbrt(x));
            break;
        case 19:
            res = static_cast<double>(sinh(x));
            break;
        case 20:
            res = static_cast<double>(cosh(x));
            break;
        case 21:
            res = static_cast<double>(tanh(x));
            break;
        case 22:
            res = static_cast<double>(asinh(x));
            break;
        case 23:
            res = static_cast<double>(acosh(x));
            break;
        case 24:
            res = static_cast<double>(atanh(x));
            break;
        case 25:
            res = static_cast<double>(erf(x));
            break;
        case 26:
            res = static_cast<double>(erfc(x));
            break;
        case 27:
            res = static_cast<double>(normcdf(x));
            break;
        case 28:
            res = static_cast<double>(erfinv(x));
            break;
        case 29:
            res = static_cast<double>(erfcinv(x));
            break;
        case 30:
            res = static_cast<double>(lgamma(x));
            break;
        case 31:
            res = static_cast<double>(tgamma(x));
            break;
        case 32: {
            ufp64 s{}, c{};
            sincos(x, s, c);
            res = static_cast<double>(s);
            break;
        }
        case 33: {
            ufp64 s{}, c{};
            sincos(x, s, c);
            res = static_cast<double>(c);
            break;
        }
        case 34: {
            ufp64 s{}, c{};
            sincospi(x, s, c);
            res = static_cast<double>(s);
            break;
        }
        case 35: {
            ufp64 s{}, c{};
            sincospi(x, s, c);
            res = static_cast<double>(c);
            break;
        }
        default:
            std::abort();
    }
    return fp64_emu_test::d_to_u64(res);
}

}  // namespace

extern "C" int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
    if (size < 17) return 0;
    const int id = static_cast<int>(data[0] % 36u);
    uint64_t bx = 0ULL;
    uint64_t by = 0ULL;
    std::memcpy(&bx, data + 1, 8);
    std::memcpy(&by, data + 9, 8);

    const uint64_t got = eval_ufp64_36(id, bx, by);
    const uint64_t ref = fp64_emu_test::mpfr_oracle_36(id, bx, by);
    if (!fp64_emu_test::bits_equal_ieee(got, ref)) {
        std::fprintf(
            stderr,
            "MISMATCH id=%d x=0x%016llx y=0x%016llx got=0x%016llx mpfr=0x%016llx\n",
            id,
            static_cast<unsigned long long>(bx),
            static_cast<unsigned long long>(by),
            static_cast<unsigned long long>(got),
            static_cast<unsigned long long>(ref)
        );
        std::abort();
    }
    return 0;
}
