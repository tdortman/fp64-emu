#pragma once

#include <gtest/gtest.h>

#include <cmath>
#include <cstdint>
#include <cstring>

inline uint64_t double_ulp_diff(double a, double b) {
    if (std::isnan(a) && std::isnan(b)) return 0;
    if (std::isnan(a) || std::isnan(b)) return UINT64_MAX;
    if (a == b) return 0;
    if (std::isinf(a) || std::isinf(b)) return UINT64_MAX;
    int64_t ia = 0, ib = 0;
    std::memcpy(&ia, &a, sizeof(ia));
    std::memcpy(&ib, &b, sizeof(ib));
    if (ia < 0) ia = static_cast<int64_t>(0x8000000000000000ULL) - ia;
    if (ib < 0) ib = static_cast<int64_t>(0x8000000000000000ULL) - ib;
    int64_t d = ia - ib;
    return static_cast<uint64_t>(d < 0 ? -d : d);
}

inline void expect_ieee_special_match(double got, double ref, const char* op, double a, double b) {
    if (std::isnan(ref)) {
        EXPECT_TRUE(std::isnan(got))
            << op << "(" << a << ", " << b << "): got=" << got << ", expected NaN";
    } else if (std::isinf(ref)) {
        EXPECT_TRUE(std::isinf(got) && std::signbit(got) == std::signbit(ref))
            << op << "(" << a << ", " << b << "): got=" << got << ", expected " << ref;
    } else if (ref == 0.0) {
        EXPECT_TRUE(got == 0.0 && std::signbit(got) == std::signbit(ref))
            << op << "(" << a << ", " << b << "): got=" << got << ", expected " << ref;
    } else {
        EXPECT_EQ(double_ulp_diff(got, ref), 0ULL)
            << op << "(" << a << ", " << b << "): got=" << got << ", ref=" << ref;
    }
}
