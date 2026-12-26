#pragma once

namespace fp64_emu::workloads {

// ============================================================================
// Constant-Memory Initialisers
// ============================================================================

inline void init_poly_constants(cuda::stream_ref stream) {
    double h_d[16];
    int64_t h_bfp[16];
    int64_t h_seed_hi[5], h_seed_mid[5];
    int32_t h_b1[16], h_b0[16];
    tc::b_frag h_tc[4][32];
    double fact = 1.0;
    for (int k = 0; k < 16; ++k) {
        if (k > 0) fact *= k;
        h_d[k] = 1.0 / fact;
        h_bfp[k] = static_cast<int64_t>(std::llround(h_d[k] * static_cast<double>(1LL << 57)));
        h_b0[k] = static_cast<int32_t>(h_bfp[k]);
        h_b1[k] = static_cast<int32_t>((h_bfp[k] + 0x80000000LL) >> 32);
    }
    for (int blk = 0; blk < 5; ++blk) {
        int64_t c = h_bfp[blk * 3];
        h_seed_hi[blk] = c >> 7;
        h_seed_mid[blk] = (c & 0x7FLL) << 25;
    }
    for (int blk = 0; blk < 4; ++blk) {
        int64_t w[4];
        for (int j = 0; j < 4; ++j) {
            w[j] = static_cast<int64_t>(
                std::llround(h_d[blk * 4 + j] * static_cast<double>(1LL << 54))
            );
        }
        for (int lane = 0; lane < 32; ++lane)
            h_tc[blk][lane] = tc::make_b_frag(w[0], w[1], w[2], w[3], lane);
    }
    cudaMemcpyToSymbolAsync(c_poly_d, h_d, sizeof(h_d), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(
        c_poly_q58, h_bfp, sizeof(h_bfp), 0, cudaMemcpyHostToDevice, stream.get()
    );
    cudaMemcpyToSymbolAsync(
        c_poly_seed_hi, h_seed_hi, sizeof(h_seed_hi), 0, cudaMemcpyHostToDevice, stream.get()
    );
    cudaMemcpyToSymbolAsync(
        c_poly_seed_mid, h_seed_mid, sizeof(h_seed_mid), 0, cudaMemcpyHostToDevice, stream.get()
    );
    cudaMemcpyToSymbolAsync(c_poly_b1, h_b1, sizeof(h_b1), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_poly_b0, h_b0, sizeof(h_b0), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(
        c_poly_tc_b, h_tc, sizeof(h_tc), 0, cudaMemcpyHostToDevice, stream.get()
    );
}

inline void init_stencil_constants(cuda::stream_ref stream) {
    double h_d[28] = {};
    int32_t h_b1[28] = {}, h_b0[28] = {};
    tc::b_frag h_tc[7][32];
    int tap = 0;
    for (int dz = -1; dz <= 1; ++dz) {
        for (int dy = -1; dy <= 1; ++dy) {
            for (int dx = -1; dx <= 1; ++dx) {
                int r2 = dx * dx + dy * dy + dz * dz;
                double w = (r2 == 0) ? -0.5
                                     : ((r2 == 1) ? (1.0 / 24.0)
                                                  : ((r2 == 2) ? (1.0 / 72.0) : (1.0 / 96.0)));
                h_d[tap] = w;
                auto q58 = static_cast<int64_t>(std::llround(w * static_cast<double>(1LL << 58)));
                h_b0[tap] = static_cast<int32_t>(q58);
                h_b1[tap] = static_cast<int32_t>((q58 + 0x80000000LL) >> 32);
                ++tap;
            }
        }
    }
    for (int blk = 0; blk < 7; ++blk) {
        int64_t w[4];
        for (int j = 0; j < 4; ++j) {
            w[j] = static_cast<int64_t>(
                std::llround(h_d[blk * 4 + j] * static_cast<double>(1LL << 54))
            );
        }
        for (int lane = 0; lane < 32; ++lane)
            h_tc[blk][lane] = tc::make_b_frag(w[0], w[1], w[2], w[3], lane);
    }
    cudaMemcpyToSymbolAsync(c_st_d, h_d, sizeof(h_d), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_st_b1, h_b1, sizeof(h_b1), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_st_b0, h_b0, sizeof(h_b0), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_st_tc_b, h_tc, sizeof(h_tc), 0, cudaMemcpyHostToDevice, stream.get());
}

inline void init_fir_constants(cuda::stream_ref stream) {
    double h_d[64];
    int32_t h_b1[64], h_b0[64];
    tc::b_frag h_tc[16][32];
    for (int k = 0; k < 64; ++k) {
        double x = (static_cast<double>(k) - 31.5) * 0.25;
        double w = (std::sin(x) / x) * (0.54 - 0.46 * std::cos(2.0 * M_PI * k / 63.0)) * 0.05;
        h_d[k] = w;
        auto q58 = static_cast<int64_t>(std::llround(w * static_cast<double>(1LL << 58)));
        h_b0[k] = static_cast<int32_t>(q58);
        h_b1[k] = static_cast<int32_t>((q58 + 0x80000000LL) >> 32);
    }
    for (int blk = 0; blk < 16; ++blk) {
        int64_t w[4];
        for (int j = 0; j < 4; ++j) {
            w[j] = static_cast<int64_t>(
                std::llround(h_d[blk * 4 + j] * static_cast<double>(1LL << 54))
            );
        }
        for (int lane = 0; lane < 32; ++lane)
            h_tc[blk][lane] = tc::make_b_frag(w[0], w[1], w[2], w[3], lane);
    }
    cudaMemcpyToSymbolAsync(c_fir_d, h_d, sizeof(h_d), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_fir_b1, h_b1, sizeof(h_b1), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(c_fir_b0, h_b0, sizeof(h_b0), 0, cudaMemcpyHostToDevice, stream.get());
    cudaMemcpyToSymbolAsync(
        c_fir_tc_b, h_tc, sizeof(h_tc), 0, cudaMemcpyHostToDevice, stream.get()
    );

    // Precompute shift-tiled Ozaki-II B-fragments for 64-tap 1D convolution (N=8 shifted cols,
    // 3 K=32 tiles covering k = c + j in [0, 70]).
    uint2 h_oz2[ozaki2::kNumModuli][3][32];
    int64_t w_q54[64];
    for (int j = 0; j < 64; ++j) {
        w_q54[j] = static_cast<int64_t>(std::llround(h_d[j] * static_cast<double>(1LL << 54)));
    }
    for (int p = 0; p < ozaki2::kNumModuli; ++p) {
        int8_t w_mod[64];
        for (int j = 0; j < 64; ++j) w_mod[j] = ozaki2::mod_s8_premul(w_q54[j], p);
        for (int tile = 0; tile < 3; ++tile) {
            for (int lane = 0; lane < 32; ++lane) {
                int col = lane >> 2;
                int ltid = lane & 3;
                auto pack4 = [&](int k_base) -> uint32_t {
                    uint32_t word = 0u;
                    for (int b = 0; b < 4; ++b) {
                        int j = tile * 32 + k_base + b - col;
                        uint32_t bv = (j >= 0 && j < 64) ? static_cast<uint8_t>(w_mod[j]) : 0u;
                        word |= (bv << (8 * b));
                    }
                    return word;
                };
                h_oz2[p][tile][lane] = make_uint2(pack4(ltid * 4), pack4(16 + ltid * 4));
            }
        }
    }
    cudaMemcpyToSymbolAsync(
        g_fir_oz2_b, h_oz2, sizeof(h_oz2), 0, cudaMemcpyHostToDevice, stream.get()
    );
}

}  // namespace fp64_emu::workloads
