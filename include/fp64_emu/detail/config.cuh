#ifndef FP64_EMU_DETAIL_CONFIG_CUH
#define FP64_EMU_DETAIL_CONFIG_CUH

#include <cuda_runtime.h>

#include <cstdint>
#include <type_traits>

#define FP64_EMU_VERSION_MAJOR 0
#define FP64_EMU_VERSION_MINOR 8
#define FP64_EMU_VERSION_PATCH 0
#define FP64_EMU_VERSION \
    (FP64_EMU_VERSION_MAJOR * 10000 + FP64_EMU_VERSION_MINOR * 100 + FP64_EMU_VERSION_PATCH)

#if defined(__CUDACC__) || defined(__CUDA__)
    #define FP64_EMU_HOST_DEVICE __host__ __device__ __forceinline__
    #define FP64_EMU_HOST_DEVICE_NOINLINE inline __host__ __device__ __noinline__
    #define FP64_EMU_DEVICE __device__ __forceinline__
    #define FP64_EMU_DEVICE_NOINLINE inline __device__ __noinline__
    #define FP64_EMU_HOST __host__ inline
#else
    #define FP64_EMU_HOST_DEVICE inline
    #define FP64_EMU_HOST_DEVICE_NOINLINE inline
    #define FP64_EMU_DEVICE inline
    #define FP64_EMU_DEVICE_NOINLINE inline
    #define FP64_EMU_HOST inline
#endif

#define FP64_EMU_NODISCARD [[nodiscard]]

#if defined(__CUDA_ARCH__)
    #define FP64_EMU_CUDA_ARCH __CUDA_ARCH__
    #define FP64_EMU_IS_DEVICE_CODE 1
    #define FP64_EMU_UNROLL _Pragma("unroll")
    #define FP64_EMU_NOUNROLL _Pragma("unroll 1")
#else
    #define FP64_EMU_CUDA_ARCH 0
    #define FP64_EMU_IS_DEVICE_CODE 0
    #define FP64_EMU_UNROLL
    #define FP64_EMU_NOUNROLL
#endif

#if defined(__GNUC__) || defined(__clang__) || defined(__CUDACC__)
    #define FP64_EMU_LIKELY(x) __builtin_expect(static_cast<bool>(x), 1)
    #define FP64_EMU_UNLIKELY(x) __builtin_expect(static_cast<bool>(x), 0)
#else
    #define FP64_EMU_LIKELY(x) static_cast<bool>(x)
    #define FP64_EMU_UNLIKELY(x) static_cast<bool>(x)
#endif

#endif  // FP64_EMU_DETAIL_CONFIG_CUH
