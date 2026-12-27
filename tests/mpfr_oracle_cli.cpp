// Standalone MPFR batch oracle CLI used by tests/verify_math_rne.py for high-volume
// GPU-vs-MPFR 0-ULP IEEE-754 RNE verification.
#include "mpfr_oracle.hpp"

#include <cstdint>
#include <cstdio>

int main() {
    int id = 0;
    unsigned long long bx = 0ULL;
    unsigned long long by = 0ULL;
    while (std::scanf("%d %llx %llx", &id, &bx, &by) == 3) {
        const uint64_t ref = fp64_emu_test::mpfr_oracle_36(
            id, static_cast<uint64_t>(bx), static_cast<uint64_t>(by)
        );
        std::printf("%016llx\n", static_cast<unsigned long long>(ref));
    }
    return 0;
}
