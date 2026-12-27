// Binary differential harness for gemm_exact_tc and gemm_exact_kulisch_ref.
//
// Input file:  int32 ncases; per case: int32 M, N, K, mode; double alpha, beta;
//              A[M*K]; B[K*N or N*K]; C0[M*N].
//              mode 0: B row-major K x N; mode 1: B row-major N x K (TransB);
//              mode 2: A * A^T with d_a == d_b (TransB).
// Output file: per case C_tc[M*N], C_ref[M*N] (ref evaluates exact fl(A * B)).

#include <fp64_emu/dgemm_tc.cuh>

#include <cublas_v2.h>

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <cstdint>
#include <cstdio>
#include <exception>
#include <stdexcept>
#include <vector>

namespace {

template <class T>
void read_exact(std::FILE* f, T* ptr, std::size_t count) {
    if (std::fread(ptr, sizeof(T), count, f) != count) {
        throw std::runtime_error("dgemm_oracle_harness: unexpected EOF");
    }
}

void write_exact(std::FILE* f, const double* ptr, std::size_t count) {
    if (std::fwrite(ptr, sizeof(double), count, f) != count) {
        throw std::runtime_error("dgemm_oracle_harness: short write");
    }
}

}  // namespace

int main(int argc, char** argv) try {
    if (argc != 3) {
        std::fprintf(stderr, "Usage: %s <input.bin> <output.bin>\n", argv[0]);
        return 2;
    }
    std::FILE* in = std::fopen(argv[1], "rb");
    std::FILE* out = std::fopen(argv[2], "wb");
    if (!in || !out) {
        if (in) std::fclose(in);
        if (out) std::fclose(out);
        throw std::runtime_error("dgemm_oracle_harness: failed to open I/O files");
    }

    cuda::device_ref dev = cuda::devices[0];
    cuda::stream stream{dev};
    auto pool = cuda::device_default_memory_pool(dev);
    cublasHandle_t cublas = nullptr;
    if (cublasCreate(&cublas) != CUBLAS_STATUS_SUCCESS) {
        throw std::runtime_error("dgemm_oracle_harness: cublasCreate failed");
    }
    fp64_emu::dgemm_tc::workspace ws(dev, stream);

    std::int32_t ncases = 0;
    read_exact(in, &ncases, 1);
    for (int c = 0; c < ncases; ++c) {
        std::int32_t dims[4]{};
        double ab[2]{};
        read_exact(in, dims, 4);
        read_exact(in, ab, 2);
        const int M = dims[0];
        const int N = dims[1];
        const int K = dims[2];
        const int mode = dims[3];
        std::vector<double> a(static_cast<std::size_t>(M) * K);
        std::vector<double> b(static_cast<std::size_t>(K) * N);
        std::vector<double> c0(static_cast<std::size_t>(M) * N);
        read_exact(in, a.data(), a.size());
        read_exact(in, b.data(), b.size());
        read_exact(in, c0.data(), c0.size());

        auto da = cuda::make_buffer<double>(stream, pool, a.size(), cuda::no_init);
        auto db = cuda::make_buffer<double>(stream, pool, b.size(), cuda::no_init);
        auto dc = cuda::make_buffer<double>(stream, pool, c0.size(), cuda::no_init);
        auto dr = cuda::make_buffer<double>(stream, pool, c0.size(), cuda::no_init);
        cuda::copy_bytes(stream, a, da);
        cuda::copy_bytes(stream, b, db);
        cuda::copy_bytes(stream, c0, dc);
        const double* pb = (mode == 2) ? da.data() : db.data();
        if (mode != 0) {
            fp64_emu::dgemm_tc::gemm_exact_tc<true>(
                cublas, ws, stream, da.data(), pb, dc.data(), M, N, K, ab[0], ab[1]
            );
            fp64_emu::dgemm_tc::gemm_exact_kulisch_ref<true>(
                stream, da.data(), pb, dr.data(), M, N, K
            );
        } else {
            fp64_emu::dgemm_tc::gemm_exact_tc<false>(
                cublas, ws, stream, da.data(), pb, dc.data(), M, N, K, ab[0], ab[1]
            );
            fp64_emu::dgemm_tc::gemm_exact_kulisch_ref<false>(
                stream, da.data(), pb, dr.data(), M, N, K
            );
        }
        std::vector<double> rc(c0.size());
        std::vector<double> rr(c0.size());
        cuda::copy_bytes(stream, dc, rc);
        cuda::copy_bytes(stream, dr, rr);
        stream.sync();
        write_exact(out, rc.data(), rc.size());
        write_exact(out, rr.data(), rr.size());
    }

    std::fclose(in);
    std::fclose(out);
    cublasDestroy(cublas);
    return 0;
} catch (const std::exception& e) {
    std::fprintf(stderr, "dgemm_oracle_harness error: %s\n", e.what());
    return 1;
}
