# Fast FP64 on Blackwell

NVIDIA `sm_120` GPUs execute `double` at 1/64 the `float` rate. `fp64-emu` is a header-only C++20 library under `include/fp64_emu/` that emulates IEEE-754 binary64 arithmetic with integer, FP32, and INT8 Tensor Core instructions on CUDA 13+. Top-level headers expose public types and entry points while implementation details live under `include/fp64_emu/detail/`; Meson wires in pinned NVIDIA CCCL for `cuda::std::span` and CCCL Runtime interfaces.

## Quick start

Pass `-Iinclude` to `nvcc -O3 -std=c++20 -arch=sm_120`. Keep arrays as `double` in global memory, unpack once at loop entry, and cast back on store:

```cpp
#include <fp64_emu/fp64_emu.cuh>

__global__ void saxpy_exp(const double* x, double* out, int n) {
    using fp64_emu::ufp64;
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 xi(x[i]), acc(0.0);
    for (int k = 0; k < 64; ++k) {
        acc = fma(xi, xi, acc);
    }
    out[i] = static_cast<double>(acc + exp(xi));
}
```

| Header           | Type / API                      | Contract and limits                                                                                                                                                                                                                                                                                                                         |
| ---------------- | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `ufp64.cuh`      | `ufp64`                         | Bit-exact IEEE-754 RNE `add`, `sub`, `mul`, `fma`, `div`, `sqrt` (canonical NaN payloads; native FP64 cold-path fallback). Also `_rz`/`_rd`/`_ru`, `<cmath>`, `rsqrt` (`<= 1 ULP`), 33 transcendentals (`<= 1 ULP`, not bit-exact), and 7 extended-precision ~106-bit DD `cr_*` functions (not guaranteed 0.5 ULP on worst-case midpoints). |
| `ufp64_pure.cuh` | `ufp64_pure`                    | Same IEEE-754 RNE contract as `ufp64` with 0 FP64 SASS instructions (SoftFloat 3e cold fallback, checked by `pure-sass-zero-fp64`).                                                                                                                                                                                                         |
| `ufp64_fast.cuh` | `ufp64_fast`                    | Per-operation `<= 1 ULP` (`fma <= 2 ULP`), 0 FP64 SASS. Chains can diverge on overflow/underflow boundaries (for example `1e200 * 1e200 * 1e-200` returns `1e200` instead of `inf`).                                                                                                                                                        |
| `bfp64.cuh`      | `BFP64`                         | Warp-uniform Q5.58 block floating point; caller checks range and falls back to `ufp64` on out-of-range tiles.                                                                                                                                                                                                                               |
| `dgemm_tc.cuh`   | `gemm_grade_a`, `gemm_exact_tc` | Reproducible 0-FP64-SASS INT8 Tensor Core + `ufp64_pure` DGEMM. `gemm_grade_a` targets Demmel Grade A componentwise accuracy (`                                                                                                                                                                                                             | C - AB | <= f(n) * eps * | A   |     | B   | `); `gemm_exact_tc`prototypes exact`fl(A * B)` via exact 148-bit CRT plus a Kulisch superaccumulator fallback for flagged cells. |
| `dgemm.cuh`      | `gemm_bit_exact`                | Bit-exact K-order IEEE-754 `double` DGEMM (solo and hybrid `dual_pipe` modes).                                                                                                                                                                                                                                                              |
| `dual_pipe.cuh`  | `dual_pipe::runner`             | Hybrid scheduler overlapping native FP64 and `ufp64` across SM pipes (requires CCCL Runtime).                                                                                                                                                                                                                                               |

Also included: `tf72.cuh`, `tc_fp64.cuh`, `ozaki2_fp64.cuh`, `atomic.cuh`, `complex.cuh`, warp shuffles, and `soa_array<T, N>`.

## Performance (RTX 5090, CUDA 13.5, pre-audit capture)

> **Capture status (stale pending single-revision re-run):** The RTX 5090 tables below come from the 2026-12-26 capture in [benchmarks/results/rtx_5090/PROVENANCE.md](benchmarks/results/rtx_5090/PROVENANCE.md) before the audit fixes to `dgemm_tc.cuh`, `bench_dgemm.cu`, `bench_ipm.cu`, `bench_ops.cu`, `bench_stiff_ode.cu`, `bench_orient2d.cu`, and `bench_workloads.cu`. Numbers affected by those fixes are marked stale until the single-revision `monster3` re-run completes via `scripts/run_benchmarks_with_telemetry.sh`.

### DGEMM (`N = 4096`, pre-audit capture, stale)

| Method                          |          Uniform |     Uniform err |        WideRange |   WideRange err |        DiagScale |   DiagScale err | Notes                             |
| ------------------------------- | ---------------: | --------------: | ---------------: | --------------: | ---------------: | --------------: | --------------------------------- |
| `cuBLAS_Native_FP64`            |         80.77 ms |        2.14e-15 |         80.76 ms |        2.14e-15 |         80.76 ms |        2.14e-15 | K-order FP64                      |
| `Native_FP64` (ours)            |         70.43 ms |        2.14e-15 |         70.44 ms |        2.14e-15 |         70.44 ms |        2.14e-15 | Faster K-order native             |
| `cuBLAS_FP64_Emu_Dynamic`       |          7.32 ms |        8.11e-17 |         80.87 ms |        2.08e-15 |         80.86 ms |        2.08e-15 | Unbalanced; falls back to native  |
| `cuBLAS_FP64_Emu_Fixed55`       |          4.42 ms |        8.11e-17 |          3.97 ms |  9.84e-1 (fail) |          4.28 ms |  5.18e-1 (fail) | Unbalanced; loses accuracy        |
| `GradeA_TC_uFP64` (ours, stale) |          6.23 ms |       0.00e+00* |          6.24 ms |       0.00e+00* |          6.23 ms |       0.00e+00* | Pre-audit; 0 FP64 SASS            |
| `uFP64` / `uFP64_Pure` (ours)   | 92.04 / 94.73 ms | 0 ULP vs Native | 92.70 / 94.83 ms | 0 ULP vs Native | 92.99 / 94.74 ms | 0 ULP vs Native | Solo K-order (slower than native) |
| `DualPipe_BitExact` (hybrid)    |         54.47 ms | 0 ULP vs Native |         54.42 ms | 0 ULP vs Native |         54.43 ms | 0 ULP vs Native | Hybrid native + `ufp64`, K-order  |

Notes on this table:

- Errors marked `*` were scored against the pre-audit `k_gemm_exact_159` kernel, which fails on hard cancellation inputs; `bench-dgemm` now uses an exact Kulisch superaccumulator reference.
- `WideRange` and `DiagScale` apply inverse scales along `k`, which `gemm_grade_a` removes in Stage 1 while the unbalanced cuBLAS rows above did not. On local RTX 5070 Ti with the updated `bench-dgemm`, giving cuBLAS the same column balancing (cost included) makes `cuBLAS_Bal_Emu_Fixed55` run in 10.53 ms at `N = 4096` (370 us at `N = 1024`) vs 12.55 to 12.63 ms for `GradeA_TC_uFP64` (438 us at `N = 1024`) and 12.98 to 13.04 ms (+3.3%) for `Exact_TC_uFP64` (460 us at `N = 1024`), while `cuBLAS_Bal_Emu_Dynamic` takes 16.26 ms (`N = 4096`). On Demmel Tests `2b` and `2c` (`N = 1024`, which defeat simple balancing), `GradeA_TC_uFP64` (71 to 74 ms) and `Exact_TC_uFP64` (75 to 78 ms) trigger dense CSR outliers and run slower than `cuBLAS_Native_FP64` (3.36 ms).
- For K-order bit-exact DGEMM, `DualPipe_BitExact` (hybrid native + `ufp64`) runs 1.29x faster than our `Native_FP64` (70.43 ms) and 1.48x faster than `cuBLAS_Native_FP64` (80.77 ms). Solo `uFP64` and `uFP64_Pure` are slower than both native baselines.

### Synthetic 3-band IPM LP stress test (`m = 4096, n = 16384`, pre-audit capture, stale)

This synthetic LP uses $A = [A_0 \mid I_m]$ with three constructed exponent bands along `k` and computes $M = A (A D^2)^T$ through full GEMM (without folding the $I_m$ slack block into the diagonal). It is a stress test for scaled normal equations, not a general interior-point solver benchmark. `Total ms` times the iterative solve loop and excludes setup and warm-up ([bench_ipm.md](benchmarks/results/rtx_5090/bench_ipm.md)).

| Backend                      | Status    | Iters | PrimalRes | DGEMM ms | Total ms | Speedup |
| ---------------------------- | --------- | ----: | --------: | -------: | -------: | ------: |
| `cuBLAS_Native_FP64`         | CONVERGED |    24 |  9.24e-16 |  8330.50 |  8819.02 |   1.00x |
| `cuBLAS_FP64_Emu_Dynamic`    | CONVERGED |    24 |  8.92e-16 |  5233.13 |  5710.01 |   1.54x |
| `cuBLAS_FP64_Emu_Fixed55`    | STALLED   |    39 |  1.82e-01 |   729.79 |  1535.52 |       - |
| `DualPipe_BitExact` (hybrid) | CONVERGED |    24 |  8.95e-16 |  6668.09 |  7149.29 |   1.23x |
| `GradeA_TC_uFP64` (stale)    | CONVERGED |    24 |  9.01e-16 |   855.29 |  1333.09 |   6.62x |

### Scalar operations (Gop/s) and transcendentals (pre-audit capture)

| Method                                   | Category                                     |  `add` |  `mul` | `fma` | `div` | `sqrt`* |          `rsqrt`* |
| ---------------------------------------- | -------------------------------------------- | -----: | -----: | ----: | ----: | ------: | ----------------: |
| Native `double`                          | Hardware                                     |    821 |    816 |   816 |   109 |     109 |               139 |
| CCCL `fp64emu_high`                      | Bit-exact packed                             |    535 |    562 |   250 |   226 |     255 |               121 |
| SoftFloat 3e                             | Bit-exact                                    |    497 |    544 |   302 |   245 |     338 |                 - |
| `ufp64`                                  | Bit-exact (native cold fallback)             |  1,221 |  1,357 |   839 |   539 |     759 | 1,035 (`<=1 ULP`) |
| `ufp64_pure`                             | Bit-exact, 0 FP64 SASS                       |  1,218 |  1,353 |   845 |   537 |     759 | 1,035 (`<=1 ULP`) |
| `ufp64` dual-pipe                        | Hybrid (native + `ufp64`, 50% native on FMA) |  1,833 |  2,040 | 1,463 |   583 |       - |                 - |
| CCCL `fp64emu_unp_high`                  | Unpacked (not chain bit-exact)               |    821 |  1,195 |   332 |     - |       - |                 - |
| CCCL `fp64emu_unp_mid`                   | Approximate unpacked                         |  1,160 |  2,329 |   332 |   255 |     282 |               142 |
| CCCL `fp32mp2_mid`                       | Approximate                                  |  4,452 |  6,000 | 3,247 | 2,842 |   2,856 |             1,886 |
| `ufp64_fast`                             | Approximate (`<=1 ULP/op`, `fma <=2`)        |  2,212 |  2,955 | 1,243 |   729 |   1,057 |             1,083 |
| `BFP64` (raw Q5.58 loop, no range check) | Fixed-point inner loop                       | 26,112 | 3,503* | 4,424 |     - |       - |                 - |

`*` Stale columns: in the 2026-12-26 capture, `sqrt` and `rsqrt` loops did unequal work across methods, and `BFP64 mul` used `e_shared = 1` (multiplying by ~0.5 per step). `bench_ops.cu` now unifies `sqrt`/`rsqrt` recurrences and fixes `BFP64 mul` (`e_shared = 0`), awaiting the RTX 5090 re-run.

On the narrow positive input domain (`[0.25, 0.77]`), all 19 core transcendentals in `math.cuh` ran 1.69x (`tanh`) to 7.42x (`erfc`) faster than native FP64 in `ufp64` (1.70x to 7.40x in `ufp64_pure`) within 1 ULP ([bench_ops.md](benchmarks/results/rtx_5090/bench_ops.md)). `bench-ops` now includes a `Wide` domain (negative inputs, large trig arguments, tails, and mixed warp paths), awaiting re-run.

### Bit-exact GPU applications (cold GPU ms, RTX 5090)

| Application                                   | Native | `ufp64` | `ufp64` dual-pipe (hybrid) | `ufp64_pure` (0 FP64 SASS) |       CCCL `fp64emu_high` | SoftFloat 3e |
| --------------------------------------------- | -----: | ------: | -------------------------: | -------------------------: | ------------------------: | -----------: |
| `miniMD` `LJ_32k`                             |  14.02 |    8.83 |                       7.21 |                       9.08 |                     21.19 |        27.69 |
| `miniMD` `EAM_32k`                            |  23.76 |   15.98 |                      12.75 |                      16.55 |                     40.75 |        43.41 |
| NPB EP class B                                |  74.34 |   36.03 |                      29.67 |                      36.28 |                    104.10 |       134.73 |
| Burrau 3-body Yoshida-4                       | 226.15 |  169.61 |                     142.73 |                     169.16 |                    515.57 |       843.52 |
| Stiff ODE `Robertson` 65k                     |  39.02 |   41.65 |                      21.51 |                      41.34 |                     85.33 |        90.72 |
| Stiff ODE `E5` 65k                            | 104.19 |  113.31 |                      73.40 |                     112.42 |                    238.00 |       370.23 |
| Shewchuk `orient2d` (`NearCollinear`, `call`) |  0.600 |   0.619 |                      0.501 |                      0.624 | 1.006 (FAIL: 2,954 wrong) |        1.063 |

Where pure emulation wins and where it loses:

- **Wins (`ufp64_pure` / `ufp64` vs native, 0-ULP bit-identical):** `miniMD` `LJ_32k` (1.54x / 1.59x), `miniMD` `EAM_32k` (1.44x / 1.49x), NPB EP (2.05x / 2.06x), and Burrau (1.34x / 1.33x). Hybrid `ufp64` dual-pipe adds further speedups by running native FP64 alongside `ufp64` (note: on 16k stiff ODE cells, `ufp64` dual-pipe dispatches native-only because the grid has `<= 4` warps/SM).
- **Losses (solo `ufp64` and `ufp64_pure` slower than native):** both 65k stiff ODEs (`Robertson` 41.65 / 41.34 vs 39.02 ms; `E5` 113.31 / 112.42 vs 104.19 ms), `orient2d` (0.619 / 0.624 vs 0.600 ms), K-order DGEMM (92.04 / 94.73 vs 70.43 ms), and solo `poly15`, `stencil27`, and `fir64`.
- **Competitor context and limits:**
  - On `orient2d` `NearCollinear`, CCCL `fp64emu_high` fails 2,954 signs in both `inline` and `call` forms due to [NVIDIA/cccl#13218](https://github.com/NVIDIA/cccl/issues/13218). On the same `NearCollinear` input, `FP32_Expansion` (0.387 ms) and `Int128_Bounded` (0.041 ms) pass with 0 wrong signs and beat `ufp64` dual-pipe (0.501 ms), but both fail `WideNearCollinear` (931,956 wrong signs).
  - Approximate emulators are not bit-identical to native FP64: on `miniMD`, approximate methods differ by position RMSD `<= 8.1e-13` with the same printed energy drift (and `CCCL_fp32mp2_mid` runs `LJ_32k` in 3.96 ms). On chaotic Burrau, native FP64 is not exact ground truth, so trajectory differences measure sensitivity rather than error against exact dynamics. On stiff `E5`, `DF64_48b` fails to converge on 31,824 of 65,536 cells (`33,712/65,536` converged).
  - Mixed-scale and fixed-range workloads in [bench_workloads.md](benchmarks/results/rtx_5090/bench_workloads.md) span 0.99x (`stencil27 MixedScale`, `BFP64`) to 6.31x (`fir64 Smooth`, `BFP64`). On hard inputs: `poly15` 1.97x, `stencil27` 0.99x (1.24x with hybrid `ufp64` dual-pipe), `nbody` 2.39x vs `Native_FP64_Cubic` (5.45 ms, faster than `Native_FP64_Tiled` 6.94 ms), and `fir64` 2.40x. `TC-FP64` has no runtime range check and is skipped on hard inputs.

## Formal verification scope

`proofs/` contains Lean 4 proofs for core `ufp64` and `ufp64_pure` RNE `add`, `sub`, `mul`, `fma`, `div`, `sqrt`, `mul` directed rounding (`_rz`/`_rd`/`_ru`), `cmp`, `cvt`, and `rsqrt` (`<= 1 ULP`), with 0 `sorry` and 0 custom axioms beyond Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`) and `bv_decide` native certificate axioms. Hardware FP32 MUFU seed bounds (`RcpSeedValid`, `SqrtSeedValid`, `RsqrtSeedValid`) are stated as explicit hypotheses and verified exhaustively over all `2^23 + 1` `rcp` and `2 * (2^23 + 1)` `rsqrt` `sm_120` inputs by `tests/verify_mufu_seeds.cu`. SoftFloat 3e cold paths, directed modes other than `mul`, transcendentals, `ufp64_fast`, `BFP64`, and both DGEMMs are tested rather than formally proved.

## Build, test, proofs, and benchmarks

```bash
nix develop                         # or install Meson, Ninja, CMake, GCC, CUDA 13+
meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build
./build/tests/verify-mufu-seeds
./build/tests/fuzz-ufp64 --target all --seconds 30
nix develop -c ./proofs/verify.sh
```

Run benchmarks with `./scripts/run_benchmarks_with_telemetry.sh benchmarks/results/rtx_5090` (single clean commit, 1 s continuous GPU telemetry) or individually via `./build/benchmarks/bench-{dgemm,ipm,minimd,ops,npb-ep,chaotic-ode,stiff-ode,orient2d,workloads}` (`--stopping-criterion entropy` for NVBench targets; `--m 4096 --n 16384` for `bench-ipm`).
