// Minimal PTX translation-validation probe for core `ufp64` operations.
// Compiled by `proofs/verify.sh` with `nvcc -std=c++20 -O3 --ptx`, then lifted by
// `proofs/lift_ptx.py` into `proofs/Ufp64Proofs/PtxLifted.lean` and proved bit-identical
// to the Lean `IEEEFloat.Spec` models in `proofs/Ufp64Proofs/PtxEquiv.lean`.

#include <fp64_emu/ufp64.cuh>

using namespace fp64_emu;

extern "C" __global__ void ptx_ufp64_from_double(const double* in, int64_t* om, float* oe) {
    auto r = ufp64(in[0]);
    om[0] = r.m;
    oe[0] = r.exp;
}

extern "C" __global__ void ptx_ufp64_to_double(const int64_t* am, const float* ae, double* out) {
    out[0] = static_cast<double>(ufp64::from_raw(am[0], ae[0]));
}

extern "C" __global__ void ptx_ufp64_mul(
    const int64_t* am,
    const float* ae,
    const int64_t* bm,
    const float* be,
    int64_t* om,
    float* oe
) {
    auto r = mul(ufp64::from_raw(am[0], ae[0]), ufp64::from_raw(bm[0], be[0]));
    om[0] = r.m;
    oe[0] = r.exp;
}

extern "C" __global__ void
ptx_ufp64_sqr(const int64_t* am, const float* ae, int64_t* om, float* oe) {
    auto r = sqr(ufp64::from_raw(am[0], ae[0]));
    om[0] = r.m;
    oe[0] = r.exp;
}

extern "C" __global__ void ptx_ufp64_mul_rz(
    const int64_t* am,
    const float* ae,
    const int64_t* bm,
    const float* be,
    int64_t* om,
    float* oe
) {
    auto r = mul_rz(ufp64::from_raw(am[0], ae[0]), ufp64::from_raw(bm[0], be[0]));
    om[0] = r.m;
    oe[0] = r.exp;
}

extern "C" __global__ void ptx_ufp64_mul_rd(
    const int64_t* am,
    const float* ae,
    const int64_t* bm,
    const float* be,
    int64_t* om,
    float* oe
) {
    auto r = mul_rd(ufp64::from_raw(am[0], ae[0]), ufp64::from_raw(bm[0], be[0]));
    om[0] = r.m;
    oe[0] = r.exp;
}

extern "C" __global__ void ptx_ufp64_mul_ru(
    const int64_t* am,
    const float* ae,
    const int64_t* bm,
    const float* be,
    int64_t* om,
    float* oe
) {
    auto r = mul_ru(ufp64::from_raw(am[0], ae[0]), ufp64::from_raw(bm[0], be[0]));
    om[0] = r.m;
    oe[0] = r.exp;
}

extern "C" __global__ void ptx_ufp64_add(
    const int64_t* am,
    const float* ae,
    const int64_t* bm,
    const float* be,
    int64_t* om,
    float* oe
) {
    auto r = add(ufp64::from_raw(am[0], ae[0]), ufp64::from_raw(bm[0], be[0]));
    om[0] = r.m;
    oe[0] = r.exp;
}

extern "C" __global__ void ptx_ufp64_sub(
    const int64_t* am,
    const float* ae,
    const int64_t* bm,
    const float* be,
    int64_t* om,
    float* oe
) {
    auto r = sub(ufp64::from_raw(am[0], ae[0]), ufp64::from_raw(bm[0], be[0]));
    om[0] = r.m;
    oe[0] = r.exp;
}

extern "C" __global__ void
ptx_ufp64_lt(const int64_t* am, const float* ae, const int64_t* bm, const float* be, int* out) {
    out[0] = (ufp64::from_raw(am[0], ae[0]) < ufp64::from_raw(bm[0], be[0]) ? 1 : 0);
}

extern "C" __global__ void
ptx_ufp64_eq(const int64_t* am, const float* ae, const int64_t* bm, const float* be, int* out) {
    out[0] = (ufp64::from_raw(am[0], ae[0]) == ufp64::from_raw(bm[0], be[0]) ? 1 : 0);
}
