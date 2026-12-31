// Standalone MPFR batch oracle CLI used by tests/verify_math_rne.py for high-volume
// GPU-vs-MPFR 0-ULP IEEE-754 RNE verification.
#include "mpfr_oracle.hpp"

#include <cstdint>
#include <cstdio>
#include <cstdlib>

int main() {
    char line[256];
    while (std::fgets(line, sizeof(line), stdin) != nullptr) {
        char* end1 = nullptr;
        char* end2 = nullptr;
        char* end3 = nullptr;
        const long id = std::strtol(line, &end1, 10);
        if (end1 == line) continue;
        const unsigned long long bx = std::strtoull(end1, &end2, 16);
        if (end2 == end1) continue;
        const unsigned long long by = std::strtoull(end2, &end3, 16);
        if (end3 == end2) continue;
        const uint64_t ref = fp64_emu_test::mpfr_oracle_36(
            static_cast<int>(id), static_cast<uint64_t>(bx), static_cast<uint64_t>(by)
        );
        std::printf("%016llx\n", static_cast<unsigned long long>(ref));
    }
    return 0;
}
