// Dedicated zero-FP64-SASS probe covering every public pure operation in fp64_emu:
//   - ufp64 RNE arithmetic, directed rounding, rounding/remainder, conversions, comparisons,
//   helpers
//   - all public math functions in <fp64_emu/math.cuh> (CUDA 13.5 double-precision libm parity)
//   - complex<ufp64> arithmetic and elementary functions
//   - atomic_add, atomic_min, atomic_max on double*
//
// Audited by tests/check_pure_sass.py (matches k_pure_sass_probe).

#include <fp64_emu/atomic.cuh>
#include <fp64_emu/complex.cuh>
#include <fp64_emu/math.cuh>
#include <fp64_emu/ufp64.cuh>

#include <cstdint>

using namespace fp64_emu;

__global__ void k_pure_sass_probe_arith(
    int op,
    const double* __restrict__ a,
    const double* __restrict__ b,
    const double* __restrict__ c,
    double* __restrict__ out,
    int64_t* __restrict__ iout,
    float* __restrict__ fout
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    ufp64 ua(a[i]), ub(b[i]), uc(c[i]), r{};
    switch (op) {
        case 0:
            r = ua + ub;
            break;
        case 1:
            r = ua - ub;
            break;
        case 2:
            r = ua * ub;
            break;
        case 3:
            r = sqr(ua);
            break;
        case 4:
            r = fma(ua, ub, uc);
            break;
        case 5:
            r = ua / ub;
            break;
        case 6:
            r = rcp(ua);
            break;
        case 7:
            r = sqrt(ua);
            break;
        case 8:
            r = rsqrt(ua);
            break;
        case 9:
            r = mul_rz(ua, ub);
            break;
        case 10:
            r = mul_rd(ua, ub);
            break;
        case 11:
            r = mul_ru(ua, ub);
            break;
        case 12:
            r = add_rz(ua, ub);
            break;
        case 13:
            r = add_rd(ua, ub);
            break;
        case 14:
            r = add_ru(ua, ub);
            break;
        case 15:
            r = sub_rz(ua, ub);
            break;
        case 16:
            r = sub_rd(ua, ub);
            break;
        case 17:
            r = sub_ru(ua, ub);
            break;
        case 18:
            r = fma_rz(ua, ub, uc);
            break;
        case 19:
            r = fma_rd(ua, ub, uc);
            break;
        case 20:
            r = fma_ru(ua, ub, uc);
            break;
        case 21:
            r = floor(ua);
            break;
        case 22:
            r = ceil(ua);
            break;
        case 23:
            r = trunc(ua);
            break;
        case 24:
            r = rint(ua);
            break;
        case 25:
            r = round(ua);
            break;
        case 26:
            r = fmod(ua, ub);
            break;
        case 27:
            r = remainder(ua, ub);
            break;
        case 28:
            r = ldexp(ua, static_cast<int>(iout[i]));
            break;
        case 29: {
            int e = 0;
            r = frexp(ua, &e);
            iout[i] = e;
            break;
        }
        case 30:
            r = ufp64(fout[i]);
            break;
        case 31:
            r = ufp64(iout[i]);
            break;
        case 32:
            r = ufp64(static_cast<uint64_t>(iout[i]));
            break;
        case 33:
            fout[i] = static_cast<float>(ua);
            return;
        case 34:
            iout[i] = static_cast<int64_t>(ua);
            return;
        case 35:
            iout[i] = static_cast<int64_t>(static_cast<uint64_t>(ua));
            return;
        case 36:
            iout[i] = (ua == ub) + 2 * (ua < ub) + 4 * (ua <= ub) + 8 * (ua > ub);
            return;
        case 37:
            r = fmin(ua, ub);
            break;
        case 38:
            r = fmax(ua, ub);
            break;
        case 39:
            r = copysign(ua, ub);
            break;
        case 40:
            atomic_add(out + i, ua);
            return;
        case 41:
            atomic_min(out + i, ua);
            return;
        case 42:
            atomic_max(out + i, ua);
            return;
        case 43:
            iout[i] = lrint(ua);
            return;
        case 44:
            iout[i] = llrint(ua);
            return;
        case 45:
            r = scalbln(ua, static_cast<long>(iout[i]));
            break;
        case 46:
            r = fp64_emu::nan("");
            break;
        case 47:
            iout[i] = fpclassify(ua) + static_cast<int>(isnormal(ua));
            return;
        case 48:
            r = min(ua, ub) + max(ua, uc);
            break;
        default: {
            complex<ufp64> za(ua, ub), zb(ub, uc);
            complex<ufp64> zr = (op == 49)   ? (za * zb)
                                : (op == 50) ? (za / zb)
                                : (op == 51) ? exp(za)
                                : (op == 52) ? log(za)
                                : (op == 53) ? sqrt(za)
                                             : sin(za);
            r = zr.real() + zr.imag();
            break;
        }
    }
    out[i] = static_cast<double>(r);
}

__global__ void k_pure_sass_probe_math(
    int op,
    const double* __restrict__ a,
    const double* __restrict__ b,
    double* __restrict__ out
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    ufp64 x(a[i]), y(b[i]), r{}, s{}, c{};
    switch (op) {
        case 0:
            r = exp(x);
            break;
        case 1:
            r = exp2(x);
            break;
        case 2:
            r = expm1(x);
            break;
        case 3:
            r = log(x);
            break;
        case 4:
            r = log2(x);
            break;
        case 5:
            r = log10(x);
            break;
        case 6:
            r = log1p(x);
            break;
        case 7:
            r = pow(x, y);
            break;
        case 8:
            r = sin(x);
            break;
        case 9:
            r = cos(x);
            break;
        case 10:
            r = tan(x);
            break;
        case 11:
            r = sinpi(x);
            break;
        case 12:
            r = cospi(x);
            break;
        case 13:
            r = atan(x);
            break;
        case 14:
            r = atan2(x, y);
            break;
        case 15:
            r = asin(x);
            break;
        case 16:
            r = acos(x);
            break;
        case 17:
            r = hypot(x, y);
            break;
        case 18:
            r = cbrt(x);
            break;
        case 19:
            r = sinh(x);
            break;
        case 20:
            r = cosh(x);
            break;
        case 21:
            r = tanh(x);
            break;
        case 22:
            r = asinh(x);
            break;
        case 23:
            r = acosh(x);
            break;
        case 24:
            r = atanh(x);
            break;
        case 25:
            r = erf(x);
            break;
        case 26:
            r = erfc(x);
            break;
        case 27:
            r = normcdf(x);
            break;
        case 28:
            r = erfinv(x);
            break;
        case 29:
            r = erfcinv(x);
            break;
        case 30:
            r = lgamma(x);
            break;
        case 31:
            r = tgamma(x);
            break;
        case 32:
            sincos(x, s, c);
            r = s + c;
            break;
        case 33:
            sincospi(x, s, c);
            r = s + c;
            break;
        case 34:
            r = exp10(x);
            break;
        case 35:
            r = rcbrt(x);
            break;
        case 36:
            r = erfcx(x);
            break;
        case 37:
            r = normcdfinv(x);
            break;
        case 38:
            r = powi(x, i & 7);
            break;
        case 39:
            r = rhypot(x, y);
            break;
        case 40:
            r = norm3d(x, y, x + y);
            break;
        case 41:
            r = norm4d(x, y, x + y, x - y);
            break;
        case 42:
            r = rnorm3d(x, y, x + y);
            break;
        case 43:
            r = rnorm4d(x, y, x + y, x - y);
            break;
        case 44: {
            ufp64 v[4] = {x, y, x + y, x - y};
            r = norm(4, v);
            break;
        }
        case 45: {
            ufp64 v[4] = {x, y, x + y, x - y};
            r = rnorm(4, v);
            break;
        }
        case 46:
            r = cyl_bessel_i0(x);
            break;
        case 47:
            r = cyl_bessel_i1(x);
            break;
        case 48:
            r = j0(x);
            break;
        case 49:
            r = j1(x);
            break;
        case 50:
            r = y0(x);
            break;
        case 51:
            r = y1(x);
            break;
        case 52:
            r = jn((i & 7) - 2, x);
            break;
        default:
            r = yn((i & 7) - 2, x);
            break;
    }
    out[i] = static_cast<double>(r);
}

int main() {
    return 0;
}
