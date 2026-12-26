// Out-of-line static library definitions for NVIDIA CCCL cuda::fp64emu_high (CCCL_FPEMU_LIB=1).
//
// Compiled with -rdc=true -D_CCCL_FPEMU_BUILD_LIB (and optionally
// -D_CCCL_FPEMU_ABI_PRESERVE_N_DATA=16 -D_CCCL_FPEMU_ABI_PRESERVE_N_CONTROL=2 for CUDA 13 nv_abi).
// CUDA 13.5 does not ship a prebuilt libcufp archive, so this TU instantiates the packed high
// extern "C" symbols declared by CCCL when CCCL_FPEMU_LIB=1.

#ifndef _CCCL_FPEMU_BUILD_LIB
    #error "Compile cccl_fpemu_lib.cu with -D_CCCL_FPEMU_BUILD_LIB"
#endif

#include <cuda/fpemu>

_CCCL_BEGIN_NAMESPACE_CUDA

_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_dadd_rn(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_dadd<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_high_dadd_rn(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_dadd<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y);
}

_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_dsub_rn(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_dsub<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_high_dsub_rn(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_dsub<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y);
}

_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_dmul_rn(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_dmul<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_high_dmul_rn(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_dmul<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y);
}

_CCCL_FPEMU_BUILTIN_DECL __fpbits64
__fp64emu_fma_rn(__fpbits64 x, __fpbits64 y, __fpbits64 z) noexcept {
    return ::cuda::__internal_fp64emu_fma<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y, z);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64
__fp64emu_high_fma_rn(__fpbits64 x, __fpbits64 y, __fpbits64 z) noexcept {
    return ::cuda::__internal_fp64emu_fma<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y, z);
}

_CCCL_FPEMU_BUILTIN_DECL __fpbits64
__fp64emu_mad_rn(__fpbits64 x, __fpbits64 y, __fpbits64 z) noexcept {
    return ::cuda::__internal_fp64emu_mad<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y, z);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64
__fp64emu_high_mad_rn(__fpbits64 x, __fpbits64 y, __fpbits64 z) noexcept {
    return ::cuda::__internal_fp64emu_mad<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y, z);
}

_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_ddiv_rn(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_ddiv<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_high_ddiv_rn(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_ddiv<__fpemu_rounding::rn, fpemu_accuracy::high>(x, y);
}

_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_dsqrt_rn(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_dsqrt<__fpemu_rounding::rn, fpemu_accuracy::high>(x);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_high_dsqrt_rn(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_dsqrt<__fpemu_rounding::rn, fpemu_accuracy::high>(x);
}

_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_neg(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_neg(x);
}

_CCCL_FPEMU_BUILTIN_DECL bool __fp64emu_cmp_eq(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_cmp_eq(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL bool __fp64emu_cmp_ne(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_cmp_ne(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL bool __fp64emu_cmp_le(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_cmp_le(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL bool __fp64emu_cmp_lt(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_cmp_lt(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL bool __fp64emu_cmp_ge(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_cmp_ge(x, y);
}
_CCCL_FPEMU_BUILTIN_DECL bool __fp64emu_cmp_gt(__fpbits64 x, __fpbits64 y) noexcept {
    return ::cuda::__internal_fp64emu_cmp_gt(x, y);
}

_CCCL_FPEMU_BUILTIN_DECL double __fp64emu_to_double(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_double(x);
}
_CCCL_FPEMU_BUILTIN_DECL float __fp64emu_to_float(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_float(x);
}
_CCCL_FPEMU_BUILTIN_DECL int32_t __fp64emu_to_int_rn(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_int<__fpemu_rounding::rn>(x);
}
_CCCL_FPEMU_BUILTIN_DECL int32_t __fp64emu_to_int_rz(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_int<__fpemu_rounding::rz>(x);
}
_CCCL_FPEMU_BUILTIN_DECL uint32_t __fp64emu_to_uint_rn(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_uint<__fpemu_rounding::rn>(x);
}
_CCCL_FPEMU_BUILTIN_DECL uint32_t __fp64emu_to_uint_rz(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_uint<__fpemu_rounding::rz>(x);
}
_CCCL_FPEMU_BUILTIN_DECL int64_t __fp64emu_to_ll_rn(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_ll<__fpemu_rounding::rn>(x);
}
_CCCL_FPEMU_BUILTIN_DECL int64_t __fp64emu_to_ll_rz(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_ll<__fpemu_rounding::rz>(x);
}
_CCCL_FPEMU_BUILTIN_DECL uint64_t __fp64emu_to_ull_rn(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_ull<__fpemu_rounding::rn>(x);
}
_CCCL_FPEMU_BUILTIN_DECL uint64_t __fp64emu_to_ull_rz(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_to_ull<__fpemu_rounding::rz>(x);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_from_double(double x) noexcept {
    return ::cuda::__internal_fp64emu_double_to_fpbits64(x);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_from_float(float x) noexcept {
    return ::cuda::__internal_fp64emu_float_to_fpbits64(x);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_from_int(int32_t x) noexcept {
    return ::cuda::__internal_fp64emu_int_to_fpbits64(x);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_from_uint(uint32_t x) noexcept {
    return ::cuda::__internal_fp64emu_uint_to_fpbits64(x);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_from_ll(int64_t x) noexcept {
    return ::cuda::__internal_fp64emu_ll_to_fpbits64(x);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_from_ull(uint64_t x) noexcept {
    return ::cuda::__internal_fp64emu_ull_to_fpbits64(x);
}
_CCCL_FPEMU_BUILTIN_DECL uint64_t __fp64emu_fpbits64_cast_ull(__fpbits64 x) noexcept {
    return ::cuda::__internal_fp64emu_fpbits64_cast_ull(x);
}
_CCCL_FPEMU_BUILTIN_DECL __fpbits64 __fp64emu_ull_cast_fpbits64(uint64_t x) noexcept {
    return ::cuda::__internal_fp64emu_ull_cast_fpbits64(x);
}

_CCCL_END_NAMESPACE_CUDA
