# fp64-emu

Header-only C++20 FP64 emulation for NVIDIA Blackwell (`sm_120`, CUDA 13+, BSL-1.0). Scalar and math headers have no third-party dependency; `dual_pipe.cuh`, `dgemm.cuh`, and `dgemm_tc.cuh` use CCCL Runtime and CUB via pinned `cccl_dep` in Meson.

## Quick start

Compile with `-Iinclude -std=c++20 -O3 -arch=sm_120`, unpack `double` once at loop entry, and cast back on store.

```cpp
#include <fp64_emu/fp64_emu.cuh>

using fp64_emu::ufp64_pure;

__global__ void kernel(const double* x, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64_pure xi(x[i]), acc(0.0);
    for (int k = 0; k < 64; ++k) acc = fp64_emu::fma(xi, xi, acc);
    out[i] = static_cast<double>(acc + fp64_emu::exp(xi));
}
```

## Headers

| Header | Entry points | Accuracy and limits |
| --- | --- | --- |
| `ufp64.cuh` | `ufp64` | Bit-exact RNE `add`, `sub`, `mul`, `fma`, `div`, `sqrt` (canonical NaNs, native FP64 cold fallback). `rsqrt` is within 1 ULP. |
| `ufp64_pure.cuh` | `ufp64_pure` | Same contract as `ufp64`, 0 FP64 SASS (SoftFloat 3e cold fallback). |
| `ufp64_fast.cuh` | `ufp64_fast` | Per-op `<= 1 ULP` (`fma <= 2 ULP`), 0 FP64 SASS. Chains can diverge on overflow or underflow boundaries. |
| `math.cuh` | `exp`, `log`, `sin`, `cr_*` | 33 transcendentals `<= 1 ULP` (not bit-exact); 7 `cr_*` ~106-bit DD-refined (not guaranteed 0.5 ULP on worst-case midpoints). |
| `bfp64.cuh` | `BFP64` | Warp-uniform Q5.58 fixed point; caller checks range and falls back to `ufp64`. |
| `dgemm_tc.cuh` | `gemm_exact_tc`, `gemm_grade_a` | Reproducible 0-FP64-SASS INT8 Tensor Core DGEMM. `gemm_exact_tc` is exact `fl(A * B)` (Kulisch fallback); `gemm_grade_a` is optional non-exact Grade A. |
| `dgemm.cuh` | `gemm_bit_exact` | Bit-exact K-order `double` DGEMM (solo and hybrid `dual_pipe`). |
| `dual_pipe.cuh` | `dual_pipe::runner` | Hybrid scheduler overlapping native FP64 and `ufp64` across SM pipes. |

Also included: `tf72.cuh`, `tc_fp64.cuh`, `ozaki2_fp64.cuh`, `atomic.cuh`, `complex.cuh`, warp shuffles, and `soa_array<T, N>`.

## Performance (RTX 5090, CUDA 13.5)

Captured from commit `281dd668` with continuous 1 s `nvidia-smi` telemetry and zero competing GPU jobs. See [PROVENANCE.md](benchmarks/results/rtx_5090/PROVENANCE.md) for raw logs, IPM stress-test results, workloads, and competitor error breakdowns.

### DGEMM (`N = 4096`, cold GPU ms)

| Method | Uniform | WideRange | DiagScale | Exact ULP | Notes |
| --- | ---: | ---: | ---: | ---: | --- |
| `cuBLAS_Native_FP64` | 80.48 | 80.76 | 80.75 | 95M to 2.57B | K-order FP64 |
| `Native_FP64` | 70.81 | 70.81 | 70.80 | 95M to 2.57B | Faster K-order native |
| `cuBLAS_Bal_Emu_Dynamic` | 7.84 | 7.85 | 7.87 | 1 to 42 | Column-balanced, timed |
| `cuBLAS_Bal_Emu_Fixed55` | 4.97 | 4.98 | 4.98 | 1 to 105,009 | Column-balanced, timed |
| `GradeA_TC_uFP64` | 6.24 | 6.26 | 6.23 | 0 | 0 FP64 SASS, non-exact mode |
| `Exact_TC_uFP64` | 6.38 | 6.40 | 6.37 | 0 | Exact `fl(A * B)`, 0 FP64 SASS |
| `uFP64_Pure` | 94.99 | 95.09 | 95.00 | 0 vs Native | Solo K-order (slower than native) |
| `DualPipe_BitExact` | 54.46 | 54.48 | 54.44 | 0 vs Native | Hybrid, 1.30x native / 1.48x cuBLAS |

`Exact_TC_uFP64` costs 2.2% to 2.3% over `GradeA_TC_uFP64` at `N = 4096` and runs 12.6x faster than `cuBLAS_Native_FP64`. On Demmel Tests `2b` and `2c` (`N = 1024`, which defeat column balancing), `Exact_TC_uFP64` triggers dense outliers (33.83 and 35.21 ms vs 1.31 ms `cuBLAS_Native_FP64`).

### Scalar ops (Gop/s)

| Method | `add` | `mul` | `fma` | `div` | `sqrt` | `rsqrt` |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Native `double` | 817 | 816 | 815 | 109 | 109 | 169 |
| CCCL `fp64emu_high` (packed) | 533 | 560 | 250 | 226 | 255 | 120 |
| CCCL `fp64emu_unp_high` | 816 | 1,192 | 332 | - | - | - |
| CCCL `fp64emu_unp_mid` | 1,155 | 2,321 | 331 | 255 | 282 | 142 |
| SoftFloat 3e | 494 | 542 | 302 | 245 | 337 | - |
| `ufp64` | 1,215 | 1,353 | 837 | 539 | 759 | 1,035 |
| `ufp64_pure` (0 FP64 SASS) | 1,211 | 1,348 | 843 | 537 | 758 | 1,035 |
| `ufp64` dual-pipe (hybrid) | 1,812 | 2,033 | 1,460 | 583 | - | - |
| `ufp64_fast` (per-op approx) | 2,198 | 2,949 | 1,239 | 736 | 1,057 | 1,083 |
| `BFP64` (raw Q5.58, no check) | 26,112 | 3,364 | 4,424 | - | - | - |

Across 19 core transcendentals, `ufp64_pure` beats native FP64 by 1.69x (`tanh`) to 7.37x (`erfc`) on the `Narrow` domain (`[0.25, 0.77]`) and 1.04x (`sin`) to 3.39x (`log1p`) on the `Wide` domain ([bench_ops.md](benchmarks/results/rtx_5090/bench_ops.md)).

### Bit-exact GPU applications (cold GPU ms)

| Application | Native | `ufp64_pure` | `ufp64` dual-pipe (hybrid) | CCCL `fp64emu_high` | SoftFloat 3e |
| --- | ---: | ---: | ---: | ---: | ---: |
| `miniMD` `LJ_32k` | 14.06 | 9.09 (1.55x) | 7.21 | 21.19 | 27.70 |
| `miniMD` `EAM_32k` | 23.88 | 16.61 (1.44x) | 12.74 | 40.79 | 43.43 |
| NPB EP class B | 74.35 | 36.35 (2.05x) | 29.70 | 104.21 | 134.83 |
| Burrau 3-body Yoshida-4 | 227.29 | 169.23 (1.34x) | 142.79 | 516.00 | 846.69 |
| Stiff ODE `Robertson` 65k | 39.02 | 41.36 | 21.51 | 85.32 | 90.76 |
| Stiff ODE `E5` 65k | 104.20 | 112.40 | 73.43 | 237.74 | 370.11 |
| `orient2d` `NearCollinear` (`call`) | 0.600 | 0.621 | 0.501 | 1.006 (FAIL: 2,954) | 1.060 |

- Solo `ufp64` and `ufp64_pure` lose to native on 65k stiff ODEs, `orient2d`, K-order DGEMM, `poly15`, `stencil27`, and `fir64`. On 16k stiff ODE cells, `ufp64_DualPipe` dispatches native-only.
- On `orient2d` `NearCollinear`, CCCL `fp64emu_high` fails 2,954 signs ([NVIDIA/cccl#13218](https://github.com/NVIDIA/cccl/issues/13218)). `FP32_Expansion` (0.387 ms) and `Int128_Bounded` (0.041 ms) pass `NearCollinear` but fail `WideNearCollinear` (931,956 wrong signs).

## Formal verification

`proofs/` contains Lean 4 proofs for core `ufp64` and `ufp64_pure` RNE `add`, `sub`, `mul`, `fma`, `div`, `sqrt`, directed `mul`, `cmp`, `cvt`, and `rsqrt` (`<= 1 ULP`), with 94 audited theorems, 0 `sorry`, and 0 custom axioms. `tests/verify_mufu_seeds.cu` exhaustively checks the `sm_120` FP32 `rcp` and `rsqrt` seed hypotheses; SoftFloat cold paths, transcendentals, `ufp64_fast`, `BFP64`, and DGEMMs are tested rather than proved.

## Build and test

```bash
nix develop                         # or Meson, Ninja, CMake, GCC, CUDA 13+, uv
meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build
nix develop -c ./proofs/verify.sh
./scripts/run_benchmarks_with_telemetry.sh benchmarks/results/rtx_5090
```
