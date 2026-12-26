#ifndef FP64_EMU_ATOMIC_CUH
#define FP64_EMU_ATOMIC_CUH

#include <cstdint>

#include "detail/config.cuh"
#include "ufp64.cuh"
#include "ufp64_fast.cuh"
#include "ufp64_pure.cuh"

// Lock-free 64-bit CAS-based FP64 atomics on `double*` using ufp64 / ufp64_pure / ufp64_fast.
// Avoids hardware FP64 atomic pipes; emits zero FP64 SASS when instantiated with ufp64_pure.

namespace fp64_emu {

#if FP64_EMU_IS_DEVICE_CODE

template <ufp64_mode Mode = ufp64_mode::exact>
FP64_EMU_DEVICE double atomic_add(double* address, double val) noexcept {
    auto* addr_ull = reinterpret_cast<unsigned long long int*>(address);
    unsigned long long int old = *addr_ull;
    unsigned long long int assumed;
    const basic_ufp64<Mode> v{val};
    do {
        assumed = old;
        basic_ufp64<Mode> cur{__longlong_as_double(static_cast<long long>(assumed))};
        auto sum = static_cast<double>(add(cur, v));
        auto next = static_cast<unsigned long long int>(__double_as_longlong(sum));
        old = atomicCAS(addr_ull, assumed, next);
    } while (assumed != old);
    return __longlong_as_double(static_cast<long long>(old));
}

template <ufp64_like U>
FP64_EMU_DEVICE double atomic_add(double* address, U val) noexcept {
    auto* addr_ull = reinterpret_cast<unsigned long long int*>(address);
    unsigned long long int old = *addr_ull;
    unsigned long long int assumed;
    do {
        assumed = old;
        U cur{__longlong_as_double(static_cast<long long>(assumed))};
        auto sum = static_cast<double>(add(cur, val));
        auto next = static_cast<unsigned long long int>(__double_as_longlong(sum));
        old = atomicCAS(addr_ull, assumed, next);
    } while (assumed != old);
    return __longlong_as_double(static_cast<long long>(old));
}

template <ufp64_mode Mode = ufp64_mode::exact>
FP64_EMU_DEVICE double atomic_min(double* address, double val) noexcept {
    auto* addr_ull = reinterpret_cast<unsigned long long int*>(address);
    unsigned long long int old = *addr_ull;
    unsigned long long int assumed;
    const basic_ufp64<Mode> v{val};
    do {
        assumed = old;
        basic_ufp64<Mode> cur{__longlong_as_double(static_cast<long long>(assumed))};
        auto res = static_cast<double>(fmin(cur, v));
        auto next = static_cast<unsigned long long int>(__double_as_longlong(res));
        if (next == assumed) break;
        old = atomicCAS(addr_ull, assumed, next);
    } while (assumed != old);
    return __longlong_as_double(static_cast<long long>(old));
}

template <ufp64_like U>
FP64_EMU_DEVICE double atomic_min(double* address, U val) noexcept {
    auto* addr_ull = reinterpret_cast<unsigned long long int*>(address);
    unsigned long long int old = *addr_ull;
    unsigned long long int assumed;
    do {
        assumed = old;
        U cur{__longlong_as_double(static_cast<long long>(assumed))};
        auto res = static_cast<double>(fmin(cur, val));
        auto next = static_cast<unsigned long long int>(__double_as_longlong(res));
        if (next == assumed) break;
        old = atomicCAS(addr_ull, assumed, next);
    } while (assumed != old);
    return __longlong_as_double(static_cast<long long>(old));
}

template <ufp64_mode Mode = ufp64_mode::exact>
FP64_EMU_DEVICE double atomic_max(double* address, double val) noexcept {
    auto* addr_ull = reinterpret_cast<unsigned long long int*>(address);
    unsigned long long int old = *addr_ull;
    unsigned long long int assumed;
    const basic_ufp64<Mode> v{val};
    do {
        assumed = old;
        basic_ufp64<Mode> cur{__longlong_as_double(static_cast<long long>(assumed))};
        auto res = static_cast<double>(fmax(cur, v));
        auto next = static_cast<unsigned long long int>(__double_as_longlong(res));
        if (next == assumed) break;
        old = atomicCAS(addr_ull, assumed, next);
    } while (assumed != old);
    return __longlong_as_double(static_cast<long long>(old));
}

template <ufp64_like U>
FP64_EMU_DEVICE double atomic_max(double* address, U val) noexcept {
    auto* addr_ull = reinterpret_cast<unsigned long long int*>(address);
    unsigned long long int old = *addr_ull;
    unsigned long long int assumed;
    do {
        assumed = old;
        U cur{__longlong_as_double(static_cast<long long>(assumed))};
        auto res = static_cast<double>(fmax(cur, val));
        auto next = static_cast<unsigned long long int>(__double_as_longlong(res));
        if (next == assumed) break;
        old = atomicCAS(addr_ull, assumed, next);
    } while (assumed != old);
    return __longlong_as_double(static_cast<long long>(old));
}

#endif  // FP64_EMU_IS_DEVICE_CODE

}  // namespace fp64_emu

#endif  // FP64_EMU_ATOMIC_CUH
