// Coverage-guided LLVM libFuzzer harness for core ufp64 host representations, conversions,
// comparisons, rounding/remainder, directed rounding, complex<ufp64>, and dgemm_tc exactness
// certificate (verified against MPFR and exact GMP rational arithmetic) under ASan + UBSan.
//
// Build (inside nix develop):
//   clang++ -std=c++20 -O2 -g -fsanitize=fuzzer,address,undefined \
//     -Iinclude tests/fuzz_core_libfuzzer.cpp -lmpfr -lgmp -o build/fuzz-core-libfuzzer

#include <fp64_emu/complex.cuh>
#include <fp64_emu/detail/dgemm_tc/crt.cuh>
#include <fp64_emu/ufp64.cuh>

#include <gmp.h>
#include <mpfr.h>

#include <bit>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>

namespace {

using namespace fp64_emu;

constexpr uint64_t kSignBit = 1ULL << 63;
constexpr uint64_t kInfBits = 0x7FF0000000000000ULL;
constexpr uint64_t kQNaNBits = 0x7FF8000000000000ULL;

inline bool is_nan_u64(uint64_t u) noexcept {
    return (u & 0x7FFFFFFFFFFFFFFFULL) > kInfBits;
}

inline double u64_to_d(uint64_t u) noexcept {
    return std::bit_cast<double>(u);
}

inline uint64_t d_to_u64(double d) noexcept {
    return std::bit_cast<uint64_t>(d);
}

inline bool eq_ieee64(uint64_t a, uint64_t b) noexcept {
    if (is_nan_u64(b)) return is_nan_u64(a);
    return a == b;
}

inline bool eq_ieee32(uint32_t a, uint32_t b) noexcept {
    const bool nan_a = (a & 0x7FFFFFFFu) > 0x7F800000u;
    const bool nan_b = (b & 0x7FFFFFFFu) > 0x7F800000u;
    if (nan_b) return nan_a;
    return a == b;
}

struct MpfrIeeeScope {
    mpfr_exp_t old_emin;
    mpfr_exp_t old_emax;
    MpfrIeeeScope() noexcept : old_emin(mpfr_get_emin()), old_emax(mpfr_get_emax()) {
        mpfr_set_emin(-1073);
        mpfr_set_emax(1024);
    }
    ~MpfrIeeeScope() noexcept {
        mpfr_set_emin(old_emin);
        mpfr_set_emax(old_emax);
    }
};

uint64_t mpfr_dir_op(int op, mpfr_rnd_t rnd, double a, double b, double c) noexcept {
    MpfrIeeeScope scope;
    mpfr_t ma, mb, mc, mr;
    mpfr_init2(ma, 53);
    mpfr_init2(mb, 53);
    mpfr_init2(mc, 53);
    mpfr_init2(mr, 53);
    mpfr_set_d(ma, a, MPFR_RNDN);
    mpfr_set_d(mb, b, MPFR_RNDN);
    mpfr_set_d(mc, c, MPFR_RNDN);
    int t = 0;
    switch (op) {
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
    t = mpfr_check_range(mr, t, rnd);
    t = mpfr_subnormalize(mr, t, rnd);
    (void)t;
    uint64_t out = mpfr_nan_p(mr) ? kQNaNBits : d_to_u64(mpfr_get_d(mr, rnd));
    mpfr_clear(ma);
    mpfr_clear(mb);
    mpfr_clear(mc);
    mpfr_clear(mr);
    return out;
}

// Check ufp64 host representation, conversions, comparisons, rounding, remainder, and directed ops.
void fuzz_ufp64_core(uint8_t mode, uint64_t ba, uint64_t bb, uint64_t bc) noexcept {
    const double a = u64_to_d(ba);
    const double b = u64_to_d(bb);
    const double c = u64_to_d(bc);
    const ufp64 ua{a};
    const ufp64 ub{b};
    const ufp64 uc{c};

    // 1. Exact double round-trip (NaN payload aside).
    if (!eq_ieee64(d_to_u64(static_cast<double>(ua)), ba)) {
        std::fprintf(
            stderr, "from/to_double mismatch for 0x%016llx\n", static_cast<unsigned long long>(ba)
        );
        std::abort();
    }

    // 2. Float and integer conversions.
    const float fa_got = static_cast<float>(ua);
    const float fa_ref = static_cast<float>(a);
    if (!eq_ieee32(std::bit_cast<uint32_t>(fa_got), std::bit_cast<uint32_t>(fa_ref))) {
        std::fprintf(
            stderr, "to_float mismatch for 0x%016llx\n", static_cast<unsigned long long>(ba)
        );
        std::abort();
    }
    const float f_in = std::bit_cast<float>(static_cast<uint32_t>(ba));
    if (!eq_ieee64(
            d_to_u64(static_cast<double>(ufp64{f_in})), d_to_u64(static_cast<double>(f_in))
        )) {
        std::fprintf(stderr, "from_float mismatch for 0x%08x\n", static_cast<uint32_t>(ba));
        std::abort();
    }

    const auto i64_in = static_cast<int64_t>(ba);
    const auto u64_in = ba;
    const auto i32_in = static_cast<int32_t>(ba);
    const auto u32_in = static_cast<uint32_t>(ba);
    const ufp64 ui64{i64_in};
    const ufp64 uu64{u64_in};
    const ufp64 ui32{i32_in};
    const ufp64 uu32{u32_in};
    if ((ui64.m & 0xFFLL) != 0LL || (uu64.m & 0xFFLL) != 0LL || (ui32.m & 0xFFLL) != 0LL ||
        (uu32.m & 0xFFLL) != 0LL) {
        std::fprintf(stderr, "from_int low-8-zero invariant violated\n");
        std::abort();
    }
    if (d_to_u64(static_cast<double>(ui64)) != d_to_u64(static_cast<double>(i64_in)) ||
        d_to_u64(static_cast<double>(uu64)) != d_to_u64(static_cast<double>(u64_in)) ||
        d_to_u64(static_cast<double>(ui32)) != d_to_u64(static_cast<double>(i32_in)) ||
        d_to_u64(static_cast<double>(uu32)) != d_to_u64(static_cast<double>(u32_in))) {
        std::fprintf(
            stderr, "from_int value mismatch for 0x%016llx\n", static_cast<unsigned long long>(ba)
        );
        std::abort();
    }

    if (std::isfinite(a)) {
        if (a >= -2147483648.0 && a < 2147483648.0) {
            if (static_cast<int32_t>(ua) != static_cast<int32_t>(a)) std::abort();
        }
        if (a >= 0.0 && a < 4294967296.0) {
            if (static_cast<uint32_t>(ua) != static_cast<uint32_t>(a)) std::abort();
        }
        if (a >= -0x1p63 && a < 0x1p63) {
            if (static_cast<int64_t>(ua) != static_cast<int64_t>(a)) std::abort();
        }
        if (a >= 0.0 && a < 0x1p64) {
            if (static_cast<uint64_t>(ua) != static_cast<uint64_t>(a)) std::abort();
        }
    }

    // 3. Comparisons including non-canonical |m| == 2^61 representation when |a| is a power of 2.
    ufp64 ua_test = ua;
    if ((mode & 1u) && std::isfinite(a) && a != 0.0 &&
        (ua.m == detail::unpacked::kOne || ua.m == -detail::unpacked::kOne) && ua.exp > -1074.0f) {
        ua_test = ufp64::from_raw(ua.m * 2LL, ua.exp - 1.0f);
    }
    if ((ua_test == ub) != (a == b) || (ua_test != ub) != (a != b) || (ua_test < ub) != (a < b) ||
        (ua_test <= ub) != (a <= b) || (ua_test > ub) != (a > b) || (ua_test >= ub) != (a >= b)) {
        std::fprintf(
            stderr,
            "cmp mismatch for a=0x%016llx b=0x%016llx\n",
            static_cast<unsigned long long>(ba),
            static_cast<unsigned long long>(bb)
        );
        std::abort();
    }

    // 4. Rounding & remainder operations.
    if (!eq_ieee64(d_to_u64(static_cast<double>(trunc(ua))), d_to_u64(std::trunc(a))) ||
        !eq_ieee64(d_to_u64(static_cast<double>(floor(ua))), d_to_u64(std::floor(a))) ||
        !eq_ieee64(d_to_u64(static_cast<double>(ceil(ua))), d_to_u64(std::ceil(a))) ||
        !eq_ieee64(d_to_u64(static_cast<double>(round(ua))), d_to_u64(std::round(a))) ||
        !eq_ieee64(d_to_u64(static_cast<double>(rint(ua))), d_to_u64(std::rint(a))) ||
        !eq_ieee64(d_to_u64(static_cast<double>(fmod(ua, ub))), d_to_u64(std::fmod(a, b))) ||
        !eq_ieee64(
            d_to_u64(static_cast<double>(remainder(ua, ub))), d_to_u64(std::remainder(a, b))
        ) ||
        !eq_ieee64(
            d_to_u64(static_cast<double>(copysign(ua, ub))), d_to_u64(std::copysign(a, b))
        ) ||
        !eq_ieee64(
            d_to_u64(static_cast<double>(nextafter(ua, ub))), d_to_u64(std::nextafter(a, b))
        )) {
        std::fprintf(
            stderr,
            "round/rem mismatch for a=0x%016llx b=0x%016llx\n",
            static_cast<unsigned long long>(ba),
            static_cast<unsigned long long>(bb)
        );
        std::abort();
    }

    // 5. Directed rounding vs MPFR.
    const int dir_op = (mode >> 1) % 6;
    const int dir_rm = (mode >> 4) % 3;
    const mpfr_rnd_t mrnd = (dir_rm == 0) ? MPFR_RNDZ : (dir_rm == 1 ? MPFR_RNDD : MPFR_RNDU);
    ufp64 dgot{};
    if (dir_op == 0) {
        dgot = (dir_rm == 0) ? add_rz(ua, ub) : (dir_rm == 1 ? add_rd(ua, ub) : add_ru(ua, ub));
    } else if (dir_op == 1) {
        dgot = (dir_rm == 0) ? sub_rz(ua, ub) : (dir_rm == 1 ? sub_rd(ua, ub) : sub_ru(ua, ub));
    } else if (dir_op == 2) {
        dgot = (dir_rm == 0) ? mul_rz(ua, ub) : (dir_rm == 1 ? mul_rd(ua, ub) : mul_ru(ua, ub));
    } else if (dir_op == 3) {
        dgot = (dir_rm == 0) ? fma_rz(ua, ub, uc)
                             : (dir_rm == 1 ? fma_rd(ua, ub, uc) : fma_ru(ua, ub, uc));
    } else if (dir_op == 4) {
        dgot = (dir_rm == 0) ? div_rz(ua, ub) : (dir_rm == 1 ? div_rd(ua, ub) : div_ru(ua, ub));
    } else {
        dgot = (dir_rm == 0) ? sqrt_rz(ua) : (dir_rm == 1 ? sqrt_rd(ua) : sqrt_ru(ua));
    }
    const uint64_t dref = mpfr_dir_op(dir_op, mrnd, a, b, c);
    if (!eq_ieee64(d_to_u64(static_cast<double>(dgot)), dref)) {
        std::fprintf(
            stderr,
            "directed mismatch op=%d rm=%d a=0x%016llx b=0x%016llx c=0x%016llx got=0x%016llx "
            "mpfr=0x%016llx\n",
            dir_op,
            dir_rm,
            static_cast<unsigned long long>(ba),
            static_cast<unsigned long long>(bb),
            static_cast<unsigned long long>(bc),
            static_cast<unsigned long long>(d_to_u64(static_cast<double>(dgot))),
            static_cast<unsigned long long>(dref)
        );
        std::abort();
    }
}

// Check dgemm_tc exactness certificate soundness against exact GMP rational dot product:
// whenever exact_dd_certificate_ok returns true, its output MUST match RNE(sum a_k * b_k)
// bit-for-bit!
void fuzz_dgemm_certificate(const uint8_t* data, size_t size) noexcept {
    namespace tc = fp64_emu::dgemm_tc::detail;
    const size_t n_pairs = size / 16;
    if (n_pairs == 0) return;
    const size_t k_len = (n_pairs > 16) ? 16 : n_pairs;

    ufp64 hi = ufp64::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    ufp64 lo = hi;
    uint32_t cell_err = tc::kErrZero;

    mpq_t exact_sum, qa, qb, qprod;
    mpq_init(exact_sum);
    mpq_init(qa);
    mpq_init(qb);
    mpq_init(qprod);
    mpq_set_ui(exact_sum, 0u, 1u);
    bool all_finite = true;

    for (size_t k = 0; k < k_len; ++k) {
        uint64_t ba = 0ULL, bb = 0ULL;
        std::memcpy(&ba, data + k * 16, 8);
        std::memcpy(&bb, data + k * 16 + 8, 8);
        const double av = u64_to_d(ba);
        const double bv = u64_to_d(bb);

        int32_t exp_a = 0, exp_b = 0;
        int64_t sa = 0, sb = 0;
        const bool a_fin = tc::decompose_double_exact(av, exp_a, sa);
        const bool b_fin = tc::decompose_double_exact(bv, exp_b, sb);
        if (a_fin != std::isfinite(av) || b_fin != std::isfinite(bv)) std::abort();

        if (!a_fin || !b_fin || !(hi.exp < 1018.0f) || !(lo.exp < 1018.0f)) {
            cell_err = tc::kErrSentinel;
            all_finite = false;
        } else if (sa != 0 && sb != 0) {
            if (exp_a + exp_b < -968 || exp_a + exp_b > 1018) {
                cell_err = tc::kErrSentinel;
            }
        }
        ufp64 prod{}, prod_err{};
        tc::two_prod_pure(ufp64{av}, ufp64{bv}, prod, prod_err);
        ufp64 err{};
        tc::two_sum_pure(hi, prod, hi, err);
        const ufp64 delta = add(err, prod_err);
        lo = add(lo, delta);
        cell_err = tc::add_half_ulp_err_up(cell_err, delta);
        cell_err = tc::add_half_ulp_err_up(cell_err, lo);
        if (!(hi.exp < 1018.0f) || !(lo.exp < 1018.0f)) {
            cell_err = tc::kErrSentinel;
        }

        if (all_finite) {
            mpq_set_d(qa, av);
            mpq_set_d(qb, bv);
            mpq_mul(qprod, qa, qb);
            mpq_add(exact_sum, exact_sum, qprod);
        }
    }

    double cert_out = 0.0;
    const bool accepted = tc::exact_dd_certificate_ok(hi, lo, cell_err, cert_out);
    if (accepted) {
        if (!all_finite) {
            std::fprintf(stderr, "dgemm certificate accepted non-finite dot product!\n");
            std::abort();
        }
        // Round exact_sum (mpq_t) to exact IEEE-754 binary64 RNE via MPFR.
        MpfrIeeeScope scope;
        mpfr_t mr;
        mpfr_init2(mr, 53);
        int t = mpfr_set_q(mr, exact_sum, MPFR_RNDN);
        t = mpfr_check_range(mr, t, MPFR_RNDN);
        t = mpfr_subnormalize(mr, t, MPFR_RNDN);
        (void)t;
        const uint64_t ref_bits = mpfr_zero_p(mr) ? 0ULL : d_to_u64(mpfr_get_d(mr, MPFR_RNDN));
        mpfr_clear(mr);
        if (d_to_u64(cert_out) != ref_bits) {
            std::fprintf(
                stderr,
                "UNSOUND DGEMM CERTIFICATE! got=0x%016llx exact=0x%016llx cell_err=0x%08x\n",
                static_cast<unsigned long long>(d_to_u64(cert_out)),
                static_cast<unsigned long long>(ref_bits),
                cell_err
            );
            std::abort();
        }
    }

    mpq_clear(exact_sum);
    mpq_clear(qa);
    mpq_clear(qb);
    mpq_clear(qprod);
}

// Exercise complex<ufp64> operations under ASan + UBSan to catch UB, invalid shifts, or crashes.
void fuzz_complex(uint64_t ba, uint64_t bb, uint64_t bc, uint64_t bd) noexcept {
    complex<ufp64> za{u64_to_d(ba), u64_to_d(bb)};
    complex<ufp64> zb{u64_to_d(bc), u64_to_d(bd)};
    volatile double sink = 0.0;
    auto use = [&](const complex<ufp64>& z) {
        sink = static_cast<double>(z.real()) + static_cast<double>(z.imag());
    };
    use(za + zb);
    use(za - zb);
    use(za * zb);
    use(za / zb);
    sink = static_cast<double>(abs(za)) + static_cast<double>(arg(za));
    use(sqrt(za));
    use(exp(za));
    use(log(za));
    use(sin(za));
    use(cos(za));
    (void)sink;
}

}  // namespace

extern "C" int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
    if (size < 26) return 0;
    const uint8_t selector = data[0];
    if ((selector & 3u) == 0u) {
        fuzz_dgemm_certificate(data + 1, size - 1);
    } else if ((selector & 3u) == 1u && size >= 33) {
        uint64_t ba = 0, bb = 0, bc = 0, bd = 0;
        std::memcpy(&ba, data + 1, 8);
        std::memcpy(&bb, data + 9, 8);
        std::memcpy(&bc, data + 17, 8);
        std::memcpy(&bd, data + 25, 8);
        fuzz_complex(ba, bb, bc, bd);
    } else {
        uint64_t ba = 0, bb = 0, bc = 0;
        std::memcpy(&ba, data + 2, 8);
        std::memcpy(&bb, data + 10, 8);
        std::memcpy(&bc, data + 18, 8);
        fuzz_ufp64_core(data[1], ba, bb, bc);
    }
    return 0;
}
