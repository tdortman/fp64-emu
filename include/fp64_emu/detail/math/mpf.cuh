#ifndef FP64_EMU_DETAIL_MATH_MPF_CUH
#define FP64_EMU_DETAIL_MATH_MPF_CUH

#include <fp64_emu/detail/config.cuh>
#include <fp64_emu/detail/math/mpf_constants.cuh>
#include <fp64_emu/detail/ptx.cuh>
#include <fp64_emu/detail/softfloat_f64.cuh>

#include <bit>
#include <cmath>
#include <cstdint>

#ifndef FP64_EMU_MATH_SLOWPATH_HOOK
    #define FP64_EMU_MATH_SLOWPATH_HOOK() ((void)0)
#endif

// Pure-integer runtime-precision multi-limb floating-point engine (`mpf_val`, up to 16 64-bit
// limbs = 1024 bits). Emits zero hardware FP64 SASS and produces bit-identical results on host and
// device.
//
// Runtime limb count `n` (2, 4, 8, or 16) + out-parameter API (`dst` may alias `a`/`b`) prevents
// nvcc/cicc from scalar-replacing 16-limb arrays into 160+ registers across math kernels.
//
// Representation for mpf_val (2 <= n <= 16, precision = 64*n bits):
//   - If zero == true: value is (-1)^neg * 0.0, w[0..n-1] = 0, exp = 0.
//   - If zero == false: w[n-1] has bit 63 == 1 (normalized), and
//       value = (-1)^neg * (sum_{i=0}^{n-1} w[i] * 2^(64*i)) * 2^(exp - 64*n + 1)
//     so the significand lies in [1, 2) and 1.0 has w[n-1] = 1ULL << 63, exp = 0.

namespace fp64_emu::detail::math::mp {

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint64_t f64_to_bits(double x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    uint64_t bits;
    asm("mov.b64 %0, %1;" : "=l"(bits) : "d"(x));
    return bits;
#else
    return std::bit_cast<uint64_t>(x);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double bits_to_f64(uint64_t b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    double d;
    asm("mov.b64 %0, %1;" : "=d"(d) : "l"(b));
    return d;
#else
    return std::bit_cast<double>(b);
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint64_t f64_div_bits(uint64_t a, uint64_t b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return softfloat::div(a, b);
#else
    return std::bit_cast<uint64_t>(std::bit_cast<double>(a) / std::bit_cast<double>(b));
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint64_t f64_sqrt_bits(uint64_t a) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return softfloat::sqrt(a);
#else
    return std::bit_cast<uint64_t>(std::sqrt(std::bit_cast<double>(a)));
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE uint64_t f64_sub_bits(uint64_t a, uint64_t b) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return softfloat::sub(a, b);
#else
    return std::bit_cast<uint64_t>(std::bit_cast<double>(a) - std::bit_cast<double>(b));
#endif
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double f64_neg(double x) noexcept {
    return bits_to_f64(f64_to_bits(x) ^ (1ULL << 63));
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int ctz64(uint64_t v) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    return __ffsll(static_cast<long long>(v)) - 1;
#else
    return __builtin_ctzll(v);
#endif
}

FP64_EMU_HOST_DEVICE void mul64_wide(uint64_t a, uint64_t b, uint64_t& lo, uint64_t& hi) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    lo = a * b;
    hi = __umul64hi(a, b);
#else
    unsigned __int128 p = static_cast<unsigned __int128>(a) * static_cast<unsigned __int128>(b);
    lo = static_cast<uint64_t>(p);
    hi = static_cast<uint64_t>(p >> 64);
#endif
}

struct mpf_val {
    static constexpr int kMaxLimbs = 16;
    uint64_t w[kMaxLimbs];
    int32_t exp;
    int16_t n;
    bool neg;
    bool zero;
};

FP64_EMU_HOST_DEVICE void mpf_set_zero(mpf_val& r, int n, bool neg = false) noexcept {
    FP64_EMU_NOUNROLL
    for (int i = 0; i < n; ++i) r.w[i] = 0ULL;
    r.exp = 0;
    r.n = static_cast<int16_t>(n);
    r.neg = neg;
    r.zero = true;
}

FP64_EMU_HOST_DEVICE void mpf_set_one(mpf_val& r, int n, bool neg = false) noexcept {
    mpf_set_zero(r, n, neg);
    r.w[n - 1] = 1ULL << 63;
    r.zero = false;
}

FP64_EMU_HOST_DEVICE void mpf_copy(mpf_val& dst, const mpf_val& src) noexcept {
    if (&dst == &src) return;
    int n = src.n;
    FP64_EMU_NOUNROLL
    for (int i = 0; i < n; ++i) dst.w[i] = src.w[i];
    dst.exp = src.exp;
    dst.n = src.n;
    dst.neg = src.neg;
    dst.zero = src.zero;
}

FP64_EMU_HOST_DEVICE void mpf_from_u64(mpf_val& r, uint64_t v, int n, bool neg = false) noexcept {
    if (v == 0ULL) {
        mpf_set_zero(r, n, neg);
        return;
    }
    mpf_set_zero(r, n, neg);
    int lz = detail::ptx::clz64(v);
    r.w[n - 1] = v << lz;
    r.exp = 63 - lz;
    r.zero = false;
}

FP64_EMU_HOST_DEVICE void mpf_from_i64(mpf_val& r, int64_t v, int n) noexcept {
    if (v == 0LL) {
        mpf_set_zero(r, n, false);
        return;
    }
    bool neg = v < 0LL;
    uint64_t mag = neg ? (0ULL - static_cast<uint64_t>(v)) : static_cast<uint64_t>(v);
    mpf_from_u64(r, mag, n, neg);
}

// Exact conversion from IEEE-754 binary64 bit pattern (zero FP64 SASS).
FP64_EMU_HOST_DEVICE void mpf_from_bits(mpf_val& r, uint64_t bits, int n) noexcept {
    bool neg = (bits >> 63) != 0ULL;
    auto biased = static_cast<uint32_t>((bits >> 52) & 0x7FFu);
    uint64_t frac = bits & 0x000FFFFFFFFFFFFFULL;
    if (biased == 0u && frac == 0ULL) {
        mpf_set_zero(r, n, neg);
        return;
    }
    mpf_set_zero(r, n, neg);
    r.zero = false;
    if (biased == 0u) {
        int lz = detail::ptx::clz64(frac);
        r.w[n - 1] = frac << lz;
        r.exp = -1011 - lz;
    } else {
        r.w[n - 1] = ((1ULL << 52) | frac) << 11;
        r.exp = static_cast<int32_t>(biased) - 1023;
    }
}

FP64_EMU_HOST_DEVICE void mpf_from_double(mpf_val& r, double x, int n) noexcept {
    mpf_from_bits(r, f64_to_bits(x), n);
}

// Load a 1024-bit constant into mpf_val with `n` limbs (rounded to nearest at bit 64*n).
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_from_const(mpf_val& r, mpf_const::const_id id, int n) noexcept {
    const mpf_const::const1024& c = mpf_const::get_const(id);
    int off = 16 - n;
    FP64_EMU_NOUNROLL
    for (int i = 0; i < n; ++i) r.w[i] = c.w[off + i];
    r.exp = c.exp;
    r.n = static_cast<int16_t>(n);
    r.neg = c.neg;
    r.zero = false;
    if (off > 0 && (c.w[off - 1] >> 63) != 0ULL) {
        uint64_t carry = 1ULL;
        FP64_EMU_NOUNROLL
        for (int i = 0; i < n && carry; ++i) {
            uint64_t s = r.w[i] + carry;
            carry = (s < r.w[i]) ? 1ULL : 0ULL;
            r.w[i] = s;
        }
        if (carry) {
            r.w[n - 1] = 1ULL << 63;
            FP64_EMU_NOUNROLL
            for (int i = 0; i < n - 1; ++i) r.w[i] = 0ULL;
            ++r.exp;
        }
    }
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_from_const512(mpf_val& r, const mpf_const::const512& c, int n) noexcept {
    int off = 8 - n;
    FP64_EMU_NOUNROLL
    for (int i = 0; i < n; ++i) r.w[i] = c.w[off + i];
    r.exp = c.exp;
    r.n = static_cast<int16_t>(n);
    r.neg = c.neg;
    r.zero = false;
    if (off > 0 && (c.w[off - 1] >> 63) != 0ULL) {
        uint64_t carry = 1ULL;
        FP64_EMU_NOUNROLL
        for (int i = 0; i < n && carry; ++i) {
            uint64_t s = r.w[i] + carry;
            carry = (s < r.w[i]) ? 1ULL : 0ULL;
            r.w[i] = s;
        }
        if (carry) {
            r.w[n - 1] = 1ULL << 63;
            FP64_EMU_NOUNROLL
            for (int i = 0; i < n - 1; ++i) r.w[i] = 0ULL;
            ++r.exp;
        }
    }
}

FP64_EMU_HOST_DEVICE void mpf_neg_inplace(mpf_val& a) noexcept {
    a.neg = !a.neg;
}

FP64_EMU_HOST_DEVICE void mpf_abs_inplace(mpf_val& a) noexcept {
    a.neg = false;
}

FP64_EMU_HOST_DEVICE void mpf_ldexp_inplace(mpf_val& a, int32_t k) noexcept {
    if (!a.zero) a.exp += k;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int
mpf_cmp_abs(const mpf_val& a, const mpf_val& b) noexcept {
    if (a.zero && b.zero) return 0;
    if (a.zero) return -1;
    if (b.zero) return 1;
    if (a.exp != b.exp) return (a.exp < b.exp) ? -1 : 1;
    int n = a.n;
    FP64_EMU_NOUNROLL
    for (int i = n - 1; i >= 0; --i) {
        if (a.w[i] != b.w[i]) return (a.w[i] < b.w[i]) ? -1 : 1;
    }
    return 0;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE int mpf_cmp(const mpf_val& a, const mpf_val& b) noexcept {
    if (a.zero && b.zero) return 0;
    if (a.zero) return b.neg ? 1 : -1;
    if (b.zero) return a.neg ? -1 : 1;
    if (a.neg != b.neg) return a.neg ? -1 : 1;
    int c = mpf_cmp_abs(a, b);
    return a.neg ? -c : c;
}

// Faithful addition/subtraction (dst = a + (flip_b ? -b : b)), aliasing-safe.
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_add_signed(mpf_val& dst, const mpf_val& a_in, const mpf_val& b_in, bool flip_b) noexcept {
    int n = a_in.n;
    bool b_neg_eff = b_in.neg ^ flip_b;
    if (a_in.zero) {
        mpf_copy(dst, b_in);
        dst.neg = b_neg_eff;
        return;
    }
    if (b_in.zero) {
        mpf_copy(dst, a_in);
        return;
    }

    int cmp = mpf_cmp_abs(a_in, b_in);
    if (cmp == 0 && a_in.neg != b_neg_eff) {
        mpf_set_zero(dst, n, false);
        return;
    }

    const mpf_val* pa = &a_in;
    const mpf_val* pb = &b_in;
    bool a_neg = a_in.neg;
    bool b_neg = b_neg_eff;
    if (cmp < 0) {
        pa = &b_in;
        pb = &a_in;
        a_neg = b_neg_eff;
        b_neg = a_in.neg;
    }

    int32_t diff = pa->exp - pb->exp;
    int32_t max_shift = 64 * n + 2;
    if (diff >= max_shift) {
        mpf_copy(dst, *pa);
        dst.neg = a_neg;
        return;
    }

    uint64_t bs[mpf_val::kMaxLimbs + 1];
    FP64_EMU_NOUNROLL
    for (int i = 0; i <= n; ++i) bs[i] = 0ULL;
    int word_shift = diff >> 6;
    int bit_shift = diff & 63;

    FP64_EMU_NOUNROLL
    for (int i = 0; i < n; ++i) {
        int dst_idx = i + 1 - word_shift;
        uint64_t v = pb->w[i];
        if (bit_shift == 0) {
            if (dst_idx >= 0 && dst_idx <= n) bs[dst_idx] |= v;
        } else {
            if (dst_idx >= 0 && dst_idx <= n) bs[dst_idx] |= (v >> bit_shift);
            if (dst_idx - 1 >= 0 && dst_idx - 1 <= n) bs[dst_idx - 1] |= (v << (64 - bit_shift));
        }
    }

    uint64_t res[mpf_val::kMaxLimbs + 1];
    if (a_neg == b_neg) {
        res[0] = bs[0];
        uint64_t carry = 0ULL;
        FP64_EMU_NOUNROLL
        for (int i = 0; i < n; ++i) {
            uint64_t ai = pa->w[i];
            uint64_t s1 = ai + bs[i + 1];
            uint64_t c1 = (s1 < ai) ? 1ULL : 0ULL;
            uint64_t s2 = s1 + carry;
            uint64_t c2 = (s2 < s1) ? 1ULL : 0ULL;
            res[i + 1] = s2;
            carry = c1 + c2;
        }
        int32_t out_exp = pa->exp;
        if (carry) {
            FP64_EMU_NOUNROLL
            for (int i = 0; i < n - 1; ++i) {
                dst.w[i] = (res[i + 1] >> 1) | (res[i + 2] << 63);
            }
            dst.w[n - 1] = (res[n] >> 1) | (1ULL << 63);
            out_exp += 1;
        } else {
            FP64_EMU_NOUNROLL
            for (int i = 0; i < n; ++i) dst.w[i] = res[i + 1];
        }
        dst.exp = out_exp;
        dst.n = static_cast<int16_t>(n);
        dst.neg = a_neg;
        dst.zero = false;
        return;
    }

    uint64_t borrow = (bs[0] != 0ULL) ? 1ULL : 0ULL;
    res[0] = 0ULL - bs[0];
    FP64_EMU_NOUNROLL
    for (int i = 0; i < n; ++i) {
        uint64_t ai = pa->w[i];
        uint64_t bi = bs[i + 1];
        uint64_t d1 = ai - bi;
        uint64_t b1 = (ai < bi) ? 1ULL : 0ULL;
        uint64_t d2 = d1 - borrow;
        uint64_t b2 = (d1 < borrow) ? 1ULL : 0ULL;
        res[i + 1] = d2;
        borrow = b1 + b2;
    }

    int top = n;
    while (top >= 0 && res[top] == 0ULL) --top;
    if (top < 0) {
        mpf_set_zero(dst, n, false);
        return;
    }

    int lz = detail::ptx::clz64(res[top]);
    int32_t total_shift = (n - top) * 64 + lz;
    dst.exp = pa->exp - total_shift;
    dst.n = static_cast<int16_t>(n);
    dst.neg = a_neg;
    dst.zero = false;

    FP64_EMU_NOUNROLL
    for (int i = n - 1; i >= 0; --i) {
        int src = top - (n - 1 - i);
        uint64_t hi_part = (src >= 0) ? (res[src] << lz) : 0ULL;
        uint64_t lo_part = (lz > 0 && src - 1 >= 0) ? (res[src - 1] >> (64 - lz)) : 0ULL;
        dst.w[i] = hi_part | lo_part;
    }
}

FP64_EMU_HOST_DEVICE void mpf_add(mpf_val& dst, const mpf_val& a, const mpf_val& b) noexcept {
    mpf_add_signed(dst, a, b, false);
}

FP64_EMU_HOST_DEVICE void mpf_sub(mpf_val& dst, const mpf_val& a, const mpf_val& b) noexcept {
    mpf_add_signed(dst, a, b, true);
}

// Faithful multiplication (error <= 1 ULP of mpf_val), aliasing-safe.
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_mul(mpf_val& dst, const mpf_val& a, const mpf_val& b) noexcept {
    int n = a.n;
    bool out_neg = a.neg ^ b.neg;
    if (a.zero || b.zero) {
        mpf_set_zero(dst, n, out_neg);
        return;
    }

    int32_t exp_sum = a.exp + b.exp;
    if (n == 2) {
        uint64_t lo00 = 0ULL, hi00 = 0ULL;
        uint64_t lo01 = 0ULL, hi01 = 0ULL;
        uint64_t lo10 = 0ULL, hi10 = 0ULL;
        uint64_t lo11 = 0ULL, hi11 = 0ULL;
        mul64_wide(a.w[0], b.w[0], lo00, hi00);
        mul64_wide(a.w[0], b.w[1], lo01, hi01);
        mul64_wide(a.w[1], b.w[0], lo10, hi10);
        mul64_wide(a.w[1], b.w[1], lo11, hi11);
        uint64_t p1 = hi00 + lo01;
        uint64_t c1 = (p1 < hi00) ? 1ULL : 0ULL;
        uint64_t p1b = p1 + lo10;
        c1 += (p1b < p1) ? 1ULL : 0ULL;
        uint64_t p2 = hi01 + hi10;
        uint64_t c2 = (p2 < hi01) ? 1ULL : 0ULL;
        uint64_t p2b = p2 + lo11;
        c2 += (p2b < p2) ? 1ULL : 0ULL;
        uint64_t p2c = p2b + c1;
        c2 += (p2c < p2b) ? 1ULL : 0ULL;
        uint64_t p3 = hi11 + c2;
        dst.neg = out_neg;
        dst.zero = false;
        dst.n = 2;
        if ((p3 >> 63) != 0ULL) {
            dst.w[0] = p2c;
            dst.w[1] = p3;
            dst.exp = exp_sum + 1;
        } else {
            dst.w[0] = (p2c << 1) | (p1b >> 63);
            dst.w[1] = (p3 << 1) | (p2c >> 63);
            dst.exp = exp_sum;
        }
        return;
    }

    uint64_t prod[2 * mpf_val::kMaxLimbs];
    FP64_EMU_NOUNROLL
    for (int i = 0; i < 2 * n; ++i) prod[i] = 0ULL;

    FP64_EMU_NOUNROLL
    for (int i = 0; i < n; ++i) {
        uint64_t carry = 0ULL;
        uint64_t ai = a.w[i];
        FP64_EMU_NOUNROLL
        for (int j = 0; j < n; ++j) {
            uint64_t lo = 0ULL;
            uint64_t hi = 0ULL;
            mul64_wide(ai, b.w[j], lo, hi);
            uint64_t s1 = prod[i + j] + lo;
            uint64_t c1 = (s1 < prod[i + j]) ? 1ULL : 0ULL;
            uint64_t s2 = s1 + carry;
            uint64_t c2 = (s2 < s1) ? 1ULL : 0ULL;
            prod[i + j] = s2;
            carry = hi + c1 + c2;
        }
        prod[i + n] += carry;
    }

    dst.neg = out_neg;
    dst.zero = false;
    dst.n = static_cast<int16_t>(n);
    if ((prod[2 * n - 1] >> 63) != 0ULL) {
        FP64_EMU_NOUNROLL
        for (int i = 0; i < n; ++i) dst.w[i] = prod[n + i];
        dst.exp = exp_sum + 1;
    } else {
        FP64_EMU_NOUNROLL
        for (int i = 0; i < n; ++i) {
            dst.w[i] = (prod[n + i] << 1) | (prod[n + i - 1] >> 63);
        }
        dst.exp = exp_sum;
    }
}

FP64_EMU_HOST_DEVICE void mpf_sqr(mpf_val& dst, const mpf_val& a) noexcept {
    mpf_mul(dst, a, a);
}

// Fast O(n) multiplication by an unsigned 64-bit integer, aliasing-safe.
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_mul_u64(mpf_val& dst, const mpf_val& a, uint64_t k) noexcept {
    int n = a.n;
    if (a.zero || k == 0ULL) {
        mpf_set_zero(dst, n, a.neg);
        return;
    }
    if (k == 1ULL) {
        mpf_copy(dst, a);
        return;
    }
    uint64_t prod[mpf_val::kMaxLimbs + 1];
    uint64_t carry = 0ULL;
    FP64_EMU_NOUNROLL
    for (int i = 0; i < n; ++i) {
        uint64_t lo = 0ULL;
        uint64_t hi = 0ULL;
        mul64_wide(a.w[i], k, lo, hi);
        uint64_t s = lo + carry;
        uint64_t c = (s < lo) ? 1ULL : 0ULL;
        prod[i] = s;
        carry = hi + c;
    }
    prod[n] = carry;

    dst.neg = a.neg;
    dst.zero = false;
    dst.n = static_cast<int16_t>(n);
    int32_t a_exp = a.exp;
    if (prod[n] != 0ULL) {
        int lz = detail::ptx::clz64(prod[n]);
        int shift = 64 - lz;
        dst.exp = a_exp + shift;
        FP64_EMU_NOUNROLL
        for (int i = 0; i < n; ++i) {
            uint64_t hi_part = prod[i + 1] << lz;
            uint64_t lo_part = (lz > 0) ? (prod[i] >> (64 - lz)) : 0ULL;
            dst.w[i] = hi_part | lo_part;
        }
    } else {
        int lz = detail::ptx::clz64(prod[n - 1]);
        dst.exp = a_exp - lz;
        FP64_EMU_NOUNROLL
        for (int i = 0; i < n; ++i) {
            uint64_t hi_part = prod[i] << lz;
            uint64_t lo_part = (lz > 0 && i > 0) ? (prod[i - 1] >> (64 - lz)) : 0ULL;
            dst.w[i] = hi_part | lo_part;
        }
    }
}

// Fast O(n) division by a positive uint32_t, aliasing-safe.
FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_div_u32(mpf_val& dst, const mpf_val& a, uint32_t d) noexcept {
    int n = a.n;
    if (a.zero || d == 1u) {
        mpf_copy(dst, a);
        return;
    }
    uint64_t rem = 0ULL;
    uint64_t q[mpf_val::kMaxLimbs + 1];
    const auto d64 = static_cast<uint64_t>(d);

    auto div_word = [&](uint64_t w) -> uint64_t {
        uint64_t hi32 = (rem << 32) | (w >> 32);
        uint64_t qhi = hi32 / d64;
        rem = hi32 - qhi * d64;
        uint64_t lo32 = (rem << 32) | (w & 0xFFFFFFFFULL);
        uint64_t qlo = lo32 / d64;
        rem = lo32 - qlo * d64;
        return (qhi << 32) | qlo;
    };

    FP64_EMU_NOUNROLL
    for (int i = n - 1; i >= 0; --i) q[i + 1] = div_word(a.w[i]);
    q[0] = div_word(0ULL);

    int top = (q[n] != 0ULL) ? n : (n - 1);
    int lz = detail::ptx::clz64(q[top]);
    int32_t total_shift = (n - top) * 64 + lz;
    dst.exp = a.exp - total_shift;
    dst.n = static_cast<int16_t>(n);
    dst.neg = a.neg;
    dst.zero = false;
    FP64_EMU_NOUNROLL
    for (int i = n - 1; i >= 0; --i) {
        int src = top - (n - 1 - i);
        uint64_t hi_part = (src >= 0) ? (q[src] << lz) : 0ULL;
        uint64_t lo_part = (lz > 0 && src - 1 >= 0) ? (q[src - 1] >> (64 - lz)) : 0ULL;
        dst.w[i] = hi_part | lo_part;
    }
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double mpf_top_unit_double(const mpf_val& a) noexcept {
    uint64_t frac = (a.w[a.n - 1] >> 11) & 0x000FFFFFFFFFFFFFULL;
    return bits_to_f64((1023ULL << 52) | frac);
}

// Faithful reciprocal 1 / b via Newton-Raphson (0 FP64 SASS), aliasing-safe.
FP64_EMU_HOST_DEVICE_NOINLINE void mpf_rcp(mpf_val& dst, const mpf_val& b) noexcept {
    int n = b.n;
    int32_t b_exp = b.exp;
    bool b_neg = b.neg;

    mpf_val bn{};
    mpf_copy(bn, b);
    bn.neg = false;
    bn.exp = 0;

    uint64_t b_bits = f64_to_bits(mpf_top_unit_double(bn));
    uint64_t one_bits = 0x3FF0000000000000ULL;
    double y0 = bits_to_f64(f64_div_bits(one_bits, b_bits));

    mpf_val y{};
    mpf_from_double(y, y0, n);
    mpf_val two{};
    mpf_from_u64(two, 2ULL, n);
    mpf_val tmp{};

    int iters = (n <= 2) ? 2 : (n <= 4) ? 3 : (n <= 8) ? 4 : 5;
    FP64_EMU_NOUNROLL
    for (int it = 0; it < iters; ++it) {
        mpf_mul(tmp, bn, y);
        mpf_sub(tmp, two, tmp);
        mpf_mul(y, y, tmp);
    }
    y.exp -= b_exp;
    y.neg = b_neg;
    mpf_copy(dst, y);
}

FP64_EMU_HOST_DEVICE_NOINLINE void
mpf_div(mpf_val& dst, const mpf_val& a, const mpf_val& b) noexcept {
    int n = a.n;
    if (a.zero) {
        mpf_set_zero(dst, n, a.neg ^ b.neg);
        return;
    }
    mpf_val inv_b{};
    mpf_rcp(inv_b, b);
    mpf_mul(dst, a, inv_b);
}

// Faithful sqrt(a) for a >= 0 via Newton-Raphson on 1/sqrt(a) (0 FP64 SASS), aliasing-safe.
FP64_EMU_HOST_DEVICE_NOINLINE void mpf_sqrt(mpf_val& dst, const mpf_val& a) noexcept {
    int n = a.n;
    if (a.zero) {
        mpf_set_zero(dst, n, a.neg);
        return;
    }
    int32_t half_e = a.exp >> 1;
    int32_t rem_e = a.exp - 2 * half_e;

    mpf_val an{};
    mpf_copy(an, a);
    an.neg = false;
    an.exp = rem_e;

    uint64_t a_bits =
        (static_cast<uint64_t>(1023 + rem_e) << 52) | ((an.w[n - 1] >> 11) & 0x000FFFFFFFFFFFFFULL);
    uint64_t s_bits = f64_sqrt_bits(a_bits);
    uint64_t inv_bits = f64_div_bits(0x3FF0000000000000ULL, s_bits);

    mpf_val y{};
    mpf_from_double(y, bits_to_f64(inv_bits), n);
    mpf_val three{};
    mpf_from_u64(three, 3ULL, n);
    mpf_val tmp{};

    int iters = (n <= 2) ? 2 : (n <= 4) ? 3 : (n <= 8) ? 4 : 5;
    FP64_EMU_NOUNROLL
    for (int it = 0; it < iters; ++it) {
        mpf_mul(tmp, y, y);
        mpf_mul(tmp, an, tmp);
        mpf_sub(tmp, three, tmp);
        mpf_ldexp_inplace(tmp, -1);
        mpf_mul(y, y, tmp);
    }
    mpf_mul(dst, an, y);
    dst.exp += half_e;
    dst.neg = false;
}

// Exact IEEE-754 binary64 round-to-nearest-even of an mpf_val (0 FP64 SASS).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE uint64_t
mpf_to_double_bits_rne(const mpf_val& a) noexcept {
    uint64_t sign_bit = a.neg ? (1ULL << 63) : 0ULL;
    if (a.zero) return sign_bit;
    if (a.exp > 1023) return sign_bit | 0x7FF0000000000000ULL;

    int n = a.n;
    bool tail_nonzero = false;
    FP64_EMU_NOUNROLL
    for (int i = 0; i < n - 1; ++i) {
        if (a.w[i] != 0ULL) {
            tail_nonzero = true;
            break;
        }
    }

    if (a.exp >= -1022) {
        uint64_t top = a.w[n - 1];
        uint64_t m53 = top >> 11;
        bool round_bit = ((top >> 10) & 1ULL) != 0ULL;
        bool sticky = ((top & 0x3FFULL) != 0ULL) || tail_nonzero;
        if (round_bit && (sticky || ((m53 & 1ULL) != 0ULL))) {
            ++m53;
            if (m53 == (1ULL << 53)) {
                m53 >>= 1;
                int32_t e = a.exp + 1;
                if (e > 1023) return sign_bit | 0x7FF0000000000000ULL;
                return sign_bit | (static_cast<uint64_t>(e + 1023) << 52) |
                       (m53 & 0x000FFFFFFFFFFFFFULL);
            }
        }
        return sign_bit | (static_cast<uint64_t>(a.exp + 1023) << 52) |
               (m53 & 0x000FFFFFFFFFFFFFULL);
    }

    int32_t shift = -1022 - a.exp;
    if (shift > 53) return sign_bit;
    uint64_t top = a.w[n - 1];
    if (shift == 53) {
        bool sticky = ((top & ~(1ULL << 63)) != 0ULL) || tail_nonzero;
        return sticky ? (sign_bit | 1ULL) : sign_bit;
    }
    int tot = 11 + shift;
    uint64_t q = top >> tot;
    bool round_bit = ((top >> (tot - 1)) & 1ULL) != 0ULL;
    bool sticky = ((top & ((1ULL << (tot - 1)) - 1ULL)) != 0ULL) || tail_nonzero;
    if (round_bit && (sticky || ((q & 1ULL) != 0ULL))) {
        ++q;
    }
    return sign_bit | q;
}

FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double mpf_to_double_rne(const mpf_val& a) noexcept {
    return bits_to_f64(mpf_to_double_bits_rne(a));
}

// Certified Ziv rounding test for relative error bound:
//   |y_true - y| <= err_ulps * 2^(y.exp - 64*n + 1).
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE bool
mpf_try_round_rne(const mpf_val& y, uint64_t err_ulps, double& out) noexcept {
    if (y.zero) return false;
    int n = y.n;
    mpf_val delta{};
    mpf_from_u64(delta, err_ulps, n, false);
    delta.exp += (y.exp - 64 * n + 1);
    if (mpf_cmp_abs(y, delta) <= 0) return false;
    mpf_val lo{};
    mpf_val hi{};
    mpf_sub(lo, y, delta);
    mpf_add(hi, y, delta);
    if (lo.neg != hi.neg) return false;
    uint64_t b_lo = mpf_to_double_bits_rne(lo);
    uint64_t b_hi = mpf_to_double_bits_rne(hi);
    if (b_lo != b_hi) return false;
    out = bits_to_f64(b_lo);
    return true;
}

// Certified Ziv rounding test for absolute error bound:
//   |y_true - y| <= 2^err_exp.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE bool
mpf_try_round_rne_abs(const mpf_val& y, int32_t err_exp, double& out) noexcept {
    if (y.zero || y.exp <= err_exp + 2) return false;
    int n = y.n;
    mpf_val delta{};
    mpf_set_one(delta, n, false);
    delta.exp = err_exp;
    mpf_val lo{};
    mpf_val hi{};
    mpf_sub(lo, y, delta);
    mpf_add(hi, y, delta);
    if (lo.neg != hi.neg) return false;
    uint64_t b_lo = mpf_to_double_bits_rne(lo);
    uint64_t b_hi = mpf_to_double_bits_rne(hi);
    if (b_lo != b_hi) return false;
    out = bits_to_f64(b_lo);
    return true;
}

// Split an mpf_val into nearest integer k (fitting in int64_t). Assumes |x| < 2^60.
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE_NOINLINE int64_t
mpf_to_nearest_i64(const mpf_val& x) noexcept {
    if (x.zero || x.exp < -1) return 0LL;
    if (x.exp >= 60) return x.neg ? -(1LL << 60) : (1LL << 60);
    int n = x.n;
    if (x.exp == -1) {
        bool gt_half = (x.w[n - 1] != (1ULL << 63));
        FP64_EMU_NOUNROLL
        for (int i = 0; i < n - 1 && !gt_half; ++i) {
            if (x.w[i] != 0ULL) gt_half = true;
        }
        if (!gt_half) return 0LL;
        return x.neg ? -1LL : 1LL;
    }
    int shift = 63 - x.exp;
    uint64_t q = x.w[n - 1] >> shift;
    bool round_bit = ((x.w[n - 1] >> (shift - 1)) & 1ULL) != 0ULL;
    bool sticky = (x.w[n - 1] & ((1ULL << (shift - 1)) - 1ULL)) != 0ULL;
    FP64_EMU_NOUNROLL
    for (int i = 0; i < n - 1 && !sticky; ++i) {
        if (x.w[i] != 0ULL) sticky = true;
    }
    if (round_bit && (sticky || ((q & 1ULL) != 0ULL))) ++q;
    return x.neg ? -static_cast<int64_t>(q) : static_cast<int64_t>(q);
}

}  // namespace fp64_emu::detail::math::mp

namespace fp64_emu::detail::math::cr {

// Indirect-call barrier isolating cold multi-limb fallbacks from ptxas whole-program
// register-union partitioning on the hot fast path.
template <double (*Fn)(double) noexcept>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double call_cold(double x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    auto* fn = Fn;
    asm("" : "+l"(fn));
    return fn(x);
#else
    return Fn(x);
#endif
}

template <double (*Fn)(double, double) noexcept>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double call_cold2(double x, double y) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    auto* fn = Fn;
    asm("" : "+l"(fn));
    return fn(x, y);
#else
    return Fn(x, y);
#endif
}

template <double (*Fn)(double, double, double) noexcept>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double call_cold3(double a, double b, double c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    auto* fn = Fn;
    asm("" : "+l"(fn));
    return fn(a, b, c);
#else
    return Fn(a, b, c);
#endif
}

template <double (*Fn)(double, double, double, double) noexcept>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double
call_cold4(double a, double b, double c, double d) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    auto* fn = Fn;
    asm("" : "+l"(fn));
    return fn(a, b, c, d);
#else
    return Fn(a, b, c, d);
#endif
}

template <double (*Fn)(int, double) noexcept>
FP64_EMU_NODISCARD FP64_EMU_HOST_DEVICE double call_cold_id(int n, double x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    auto* fn = Fn;
    asm("" : "+l"(fn));
    return fn(n, x);
#else
    return Fn(n, x);
#endif
}

}  // namespace fp64_emu::detail::math::cr

#endif  // FP64_EMU_DETAIL_MATH_MPF_CUH
