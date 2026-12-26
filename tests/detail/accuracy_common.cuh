#pragma once

#include <gtest/gtest.h>

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <vector>

inline uint64_t double_ulp_diff(double a, double b) {
    if (std::isnan(a) && std::isnan(b)) return 0;
    if (std::isnan(a) || std::isnan(b)) return UINT64_MAX;
    if (a == b) return 0;
    int64_t ia = 0, ib = 0;
    std::memcpy(&ia, &a, sizeof(ia));
    std::memcpy(&ib, &b, sizeof(ib));
    if (ia < 0) ia = static_cast<int64_t>(0x8000000000000000ULL) - ia;
    if (ib < 0) ib = static_cast<int64_t>(0x8000000000000000ULL) - ib;
    int64_t d = ia - ib;
    return static_cast<uint64_t>(d < 0 ? -d : d);
}

inline void expect_ulp_tol(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    uint64_t ulp_tol,
    const char* label
) {
    ASSERT_EQ(got.size(), ref.size()) << label;
    uint64_t max_ulp = 0;
    double sum_ulp = 0.0;
    double max_rel = 0.0;
    int failures = 0;
    for (std::size_t i = 0; i < got.size(); ++i) {
        uint64_t u = double_ulp_diff(got[i], ref[i]);
        max_ulp = std::max(max_ulp, u);
        sum_ulp += static_cast<double>(u);
        double rel =
            (ref[i] != 0.0) ? std::fabs(got[i] - ref[i]) / std::fabs(ref[i]) : std::fabs(got[i]);
        max_rel = std::max(max_rel, rel);
        if (u > ulp_tol) ++failures;
    }
    const double mean_ulp = sum_ulp / static_cast<double>(got.size());
    EXPECT_EQ(failures, 0) << label << ": max_ulp=" << max_ulp << " (tol=" << ulp_tol
                           << "), mean_ulp=" << mean_ulp << ", max_rel=" << max_rel;
}

inline void expect_rel_tol(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    double rel_tol,
    double abs_floor,
    const char* label
) {
    ASSERT_EQ(got.size(), ref.size()) << label;
    double max_rel = 0.0;
    double sum_rel = 0.0;
    int failures = 0;
    for (std::size_t i = 0; i < got.size(); ++i) {
        double denom = std::max(std::fabs(ref[i]), abs_floor);
        double rel = std::fabs(got[i] - ref[i]) / denom;
        max_rel = std::max(max_rel, rel);
        sum_rel += rel;
        if (rel > rel_tol || std::isnan(got[i])) ++failures;
    }
    const double mean_rel = sum_rel / static_cast<double>(got.size());
    EXPECT_EQ(failures, 0) << label << ": max_rel=" << max_rel << " (tol=" << rel_tol
                           << "), mean_rel=" << mean_rel;
}

inline void expect_bw_tol(
    const std::vector<double>& got,
    const std::vector<double>& ref,
    const std::vector<double>& scale,
    double max_eps_tol,
    const char* label
) {
    ASSERT_EQ(got.size(), ref.size()) << label;
    ASSERT_EQ(got.size(), scale.size()) << label;
    const double eps64 = std::ldexp(1.0, -53);
    double max_bw = 0.0;
    double sum_bw = 0.0;
    int failures = 0;
    for (std::size_t i = 0; i < got.size(); ++i) {
        double bw = (scale[i] > 0.0) ? (std::fabs(got[i] - ref[i]) / scale[i]) / eps64 : 0.0;
        max_bw = std::max(max_bw, bw);
        sum_bw += bw;
        if (bw > max_eps_tol || std::isnan(got[i])) ++failures;
    }
    const double mean_bw = sum_bw / static_cast<double>(got.size());
    EXPECT_EQ(failures, 0) << label << ": max_bw=" << max_bw << " eps64 (tol=" << max_eps_tol
                           << "), mean_bw=" << mean_bw << " eps64";
}
