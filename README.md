# fp64-emu

Header-only C++20 bit-exact FP64 emulation for NVIDIA GPUs (`sm_80+`, CUDA 13+, library licensed under BSL-1.0; the `miniMD` benchmark under `benchmarks/` is a modified port of Mantevo `miniMD` licensed under LGPL-3.0-or-later, see `LICENSES/`). Core arithmetic, atomics, complex, and math headers emit zero FP64 SASS and have no third-party dependency. `dual_pipe.cuh`, `dgemm.cuh`, and `dgemm_tc.cuh` use CCCL Runtime and CUB via pinned `cccl_dep` in Meson.

## Quick start

Compile with `-Iinclude -std=c++20 -O3 -arch=sm_86` (or `-arch=sm_120` / `-arch=native`), unpack `double` once at loop entry, and cast back on store.

```cpp
#include <fp64_emu/fp64_emu.cuh>

using fp64_emu::ufp64;

__global__ void kernel(const double* x, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 xi(x[i]), acc(0.0);
    for (int k = 0; k < 64; ++k) acc = fp64_emu::fma(xi, xi, acc);
    out[i] = static_cast<double>(acc + fp64_emu::exp(xi));
}
```

## Headers

| Header                     | Entry points                              | Accuracy and limits                                                                                                                                                                           |
| -------------------------- | ----------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `<fp64_emu/ufp64.cuh>`     | `ufp64`                                   | Bit-exact RNE `add`, `sub`, `mul`, `fma`, `div`, `sqrt` with 0 FP64 SASS (canonical NaNs, SoftFloat 3e cold fallback). `rsqrt` is within 1 ULP. Includes warp shuffles and `soa_array<T, N>`. |
| `<fp64_emu/atomic.cuh>`    | `atomic_add`, `atomic_min`, `atomic_max`  | Lock-free 64-bit CAS atomics on `double*`, 0 FP64 SASS.                                                                                                                                       |
| `<fp64_emu/complex.cuh>`   | `complex<ufp64>`                          | Complex FP64 arithmetic and elementary functions, 0 FP64 SASS.                                                                                                                                |
| `<fp64_emu/math.cuh>`      | `exp`, `log`, `sin`, `pow`, `erfc`, `lgamma`, `tgamma`, ... | 34 elementary and special functions (36 test entry points) with IEEE-754 RNE rounding (0 ULP, bit-identical host and device) and 0 FP64 SASS. Uses a 61-bit/Q94 fast path with a Ziv multi-limb fallback up to 1024 bits (`cr_*` are aliases). |
| `<fp64_emu/dual_pipe.cuh>` | `dual_pipe::runner`                       | Hybrid scheduler overlapping native FP64 and `ufp64` across SM pipes.                                                                                                                         |
| `<fp64_emu/dgemm.cuh>`     | `gemm_bit_exact`                          | Bit-exact K-order `double` DGEMM (solo 0-FP64-SASS `ufp64` and hybrid `dual_pipe`).                                                                                                           |
| `<fp64_emu/dgemm_tc.cuh>`  | `gemm_exact_tc`, `gemm_exact_kulisch_ref` | Reproducible 0-FP64-SASS INT8 Tensor Core DGEMM computing exact `fl(A * B)` with directed-upward certificate and Kulisch fallback.                                                            |

Literature baselines (`df64.cuh`, `tf72.cuh`, `mesa_float64.cuh`) live in `benchmarks/baselines/`. Non-exact and ablation prototypes (`bfp64.cuh`, `tc_fp64.cuh`, `ozaki2_fp64.cuh`, `ufp64_fast.cuh`, `ufp64_native.cuh`, `dgemm_tc_grade_a.cuh`) live in `experimental/` and are not installed.

## Performance (RTX 5090, CUDA 13.5)

Captured from commit `344c7f1` (`0.6.2`, identical library and benchmark code to `HEAD`) across 3 repeats with varied `Method` axis order (natural, reversed, seeded shuffle), continuous 1 s `nvidia-smi` telemetry (14,912 samples, unlocked clocks, median busy SM clock 2,857 MHz), and zero competing GPU jobs. Every value below is the median over 3 runs (half-range spreads are in [generated_tables.md](benchmarks/results/rtx_5090/generated_tables.md)). See [PROVENANCE.md](benchmarks/results/rtx_5090/PROVENANCE.md) for raw logs, telemetry ranges, IPM stress-test limits, workloads, and competitor error breakdowns.

### DGEMM (`N = 4096`, median cold GPU ms over 3 runs)

| Method                     | Uniform | WideRange | DiagScale |        Exact ULP | Notes                                      |
| -------------------------- | ------: | --------: | --------: | ---------------: | ------------------------------------------ |
| `cuBLAS_Native_FP64`       |   80.78 |     80.78 |     80.78 |     95M to 2.57B | K-order native FP64                        |
| `Native_FP64`              |   70.81 |     70.81 |     70.45 |     95M to 2.57B | Faster K-order native                      |
| `cuBLAS_FP64_Emu_Dynamic`  |    7.36 |     81.17 |     81.18 |   1 to 2.57B | Unbalanced; falls back on wide/scaled      |
| `cuBLAS_Bal_Emu_Dynamic`   |    7.89 |      7.89 |      7.88 |          1 to 42 | Column-balanced, timed                     |
| `cuBLAS_FP64_Emu_Fixed55`  |    4.43 |      3.98 |      4.26 |   1 to 9.26e18 | Unbalanced; fails on WideRange/DiagScale   |
| `cuBLAS_FP64_Emu_Fixed64`  |    5.59 |      5.57 |      5.61 |   1 to 9.23e18 | Unbalanced; fails on WideRange/DiagScale   |
| `cuBLAS_FP64_Emu_Fixed72`  |    7.37 |      7.38 |      7.40 |   1 to 9.15e18 | Unbalanced; fails on WideRange/DiagScale   |
| `cuBLAS_Bal_Emu_Fixed55`   |    4.90 |      4.90 |      4.91 |     1 to 105,009 | Column-balanced, timed                     |
| `cuBLAS_Bal_Emu_Fixed64`   |    6.03 |      6.03 |      6.04 |                1 | Column-balanced, timed                     |
| `cuBLAS_Bal_Emu_Fixed72`   |    7.84 |      7.85 |      7.85 |                1 | Column-balanced, timed                     |
| `GradeA_TC_uFP64`          |    6.15 |      6.17 |      6.15 |                0 | 0 FP64 SASS, non-certified experimental    |
| `Exact_TC_uFP64`           |    6.37 |      6.40 |      6.37 |                0 | 0 FP64 SASS, certified exact (`FallbackCells = 0`) |
| `uFP64`                    |   92.82 |     93.01 |     93.04 |      0 vs Native | Solo K-order (slower than native)          |
| `DualPipe_BitExact`        |   54.55 |     54.58 |     54.50 |      0 vs Native | Hybrid, 1.30x native / 1.48x cuBLAS        |

`Exact_TC_uFP64` targets exact IEEE-754 rounding (`0 ULP` against an exact real-arithmetic dot product) at competitive cost, not the fastest emulated DGEMM: cuBLAS `Fixed55` (4.43 ms unbalanced, 4.90 ms balanced) and `Fixed64` (5.59 ms unbalanced, 6.03 ms balanced) run faster at 1 ULP on `Uniform`, and balanced `Fixed64` holds 1 ULP across `WideRange` and `DiagScale`. `Exact_TC_uFP64` costs 3.6% to 3.8% over `GradeA_TC_uFP64` and runs 11.1x faster than `Native_FP64` (12.7x over `cuBLAS_Native_FP64`).

**Input envelope (`bench_dgemm_sweep`, `FallbackCells = 0` throughout).** At `N = 2048` (`cuBLAS_Native_FP64` 10.36 to 10.42 ms), `Exact_TC_uFP64` stays faster than native across `Outlier_0.1%` (1.34 ms, 7.78x), `Outlier_1%` (3.77 ms, 2.75x), `Bands_2` (1.64 ms, 6.32x), `Bands_4` (2.85 ms, 3.64x), and `Bands_8` (5.25 ms, 1.97x), and at `K = 8192` (`K8192_Uniform`: 3.94 vs 41.39 ms, 10.50x). It loses to native once random outliers reach 5% (`Outlier_5%`: 11.74 vs 10.36 ms, 0.88x) and on Demmel Tests `2b` and `2c` (`N = 1024`, which defeat column balancing: 37.65 and 39.14 ms vs 1.31 ms `cuBLAS_Native_FP64` and 8.07 / 8.90 ms solo `uFP64`).

### Scalar ops (median Gop/s over 3 runs)

| Method                                     |  `add` | `mul` | `fma` | `div` | `sqrt` | `rsqrt` (`<= 1 ULP`) |
| ------------------------------------------ | -----: | ----: | ----: | ----: | -----: | -------------------: |
| Native `double`                            |    820 |   816 |   816 |   109 |    109 |                  169 |
| CCCL `fp64emu_high` (packed)               |    542 |   571 |   254 |   229 |    258 |                 123* |
| CCCL `fp64emu_mid` (packed, `mad`**)       |    955 | 1,396 | 446** |     - |      - |                    - |
| CCCL `fp64emu_unp_high`                    |    840 | 1,224 |   340 |     - |      - |                    - |
| CCCL `fp64emu_unp_mid` (`fma` / `mad`**)   |  1,180 | 2,341 | 337 / 799** | 260 | 284 |             144* |
| SoftFloat 3e                               |    508 |   556 |   308 |   248 |    342 |                    - |
| `ufp64` (0 FP64 SASS, default)             |  1,233 | 1,371 |   856 |   534 |    729 |                1,003 |
| `ufp64_native` (experimental fallback)     |  1,237 | 1,375 |   849 |   537 |    729 |                1,003 |
| `ufp64` dual-pipe (hybrid)                 |  1,834 | 2,052 | 1,475 |   578 |      - |                    - |
| `ufp64_fast` (`61b` / `Cubic_60b`***)      |  2,208 | 2,974 | 1,254 |   720 |    981 |                1,050 |
| `BFP64` (`58b` / `SplitAcc_58b`****)       | 26,113 | 3,388 | 4,426 |     - |      - |                    - |

\* CCCL's `rsqrt` computes `1 / sqrt(x)`. `uFP64_Exact` `rsqrt` is within 1 ULP, not exact RNE. \*\* CCCL `mid_mad` and `unp_mid_mad` are non-fused multiply-add. \*\*\* `uFP64_61b` for `add`/`mul`/`fma`, `uFP64_Cubic_60b` for `div`/`sqrt`/`rsqrt`. \*\*\*\* `BFP64_58b` for `add`/`mul`, `BFP64_SplitAcc_58b` for `fma` (raw Q5.58, no runtime range check). `uFP64_Exact` (`1,233 ± 9`, `1,371 ± 10`, `856 ± 3`) and `uFP64_Exact_Native` (`1,237 ± 8`, `1,375 ± 10`, `849 ± 6`) tie within spread; `uFP64_Exact` `fma` (`856 ± 3`) beats `Native_FP64` (`816 ± 2`) by 1.05x.

**Transcendentals (`bench_ops`, correctly rounded RNE vs non-correctly-rounded CUDA `libm`).** CUDA's native `double` `libm` is not correctly rounded (typically 1 to 2 ULP), whereas `ufp64`'s `math.cuh` targets 0 ULP RNE with an exact MPFR-checked slow path (observed slow-path rates 0.0007% to 0.0985%). On `Narrow` (`[0.25, 0.75)` uniform per-iteration inputs, 19 ops), `ufp64` beats native `libm` on 7 of 19 ops (`exp` 1.55x, `exp2` 1.50x, `log1p` 1.44x, `log2` 1.42x, `log` 1.37x, `pow` 1.35x, `log10` 1.34x) and loses on 12 (`erfc` 0.98x, `tanh` 0.94x, `expm1` 0.93x, `cbrt` 0.80x, `cos` 0.78x, `hypot` 0.76x, `cosh` 0.76x, `sin` 0.71x, `atan2` 0.69x, `atan` 0.58x, `tan` 0.44x, `sinh` 0.15x). On `Wide` (18 ops; `log1p` omitted because its generator hit `<= -1.0` on lane 0), `ufp64` beats native on 6 (`exp` 1.58x, `log2` 1.18x, `log` 1.15x, `pow` 1.13x, `log10` 1.11x, `exp2` 1.07x) and loses on 12 (`cbrt` 0.85x down to `erfc` 0.27x). Non-exact `ufp64_fast` beats native across all 19 `Narrow` ops (1.62x `atan` to 6.65x `erfc`) and all 18 `Wide` ops (1.17x `sin` to 4.40x `tanh`). Full per-op timings and slow-path rates are in [generated_tables.md](benchmarks/results/rtx_5090/generated_tables.md).

### GPU applications (median cold GPU ms over 3 runs)

Bit-exact rows produce bit-identical output to native FP64; the rightmost column shows the fastest approximate baseline (`CCCL_fp32mp2_mid`, **not bit-identical to native**). SoftFloat reports the faster of its out-of-line and inline builds per row (see [PROVENANCE.md](benchmarks/results/rtx_5090/PROVENANCE.md) for both).

| Application                             | Native |        `ufp64` | `ufp64_DualPipe` | CCCL `fp64emu_high` | SoftFloat 3e (best) | CCCL `fp32mp2_mid` (approx, not bit-exact) |
| --------------------------------------- | -----: | -------------: | ---------------: | ------------------: | ------------------: | -----------------------------------------: |
| `miniMD` `LJ_32k`                       |  14.05 |   9.05 (1.55x) |     7.41 (1.90x) |               21.14 |               27.62 |                  3.96 (RMSD `7.88e-13`)    |
| `miniMD` `EAM_32k`                      |  23.81 |  16.44 (1.45x) |    13.21 (1.80x) |               40.53 |               43.34 |                  7.84 (RMSD `8.14e-13`)    |
| NPB EP class B                          |  74.46 |  35.89 (2.07x) |    29.52 (2.52x) |              103.26 |              133.95 |                6.26 (sum err `4.8e-13`)    |
| Burrau 3-body Yoshida-4                 | 227.38 | 170.04 (1.34x) |   145.02 (1.57x) |              512.53 |      748.48 (inline) |            39.83 (14.4% flipped, not exact) |
| Stiff ODE `Robertson` 16k               |  11.89 |  19.28 (0.62x) |   11.89 (native) |               37.46 |               59.55 |                4.05 (tol err `3.77e-03`)   |
| Stiff ODE `E5` 16k                      |  31.56 |  53.56 (0.59x) |   31.56 (native) |              106.60 |              165.00 |                8.58 (tol err `5.93e+06`)   |
| Stiff ODE `Robertson` 65k               |  39.01 |  41.32 (0.94x) |    39.92 (0.98x) |               85.16 |               90.44 |                7.74 (tol err `4.56e-03`)   |
| Stiff ODE `E5` 65k                      | 104.18 | 112.29 (0.93x) |    73.15 (1.42x) |              237.21 |              369.15 |               18.91 (tol err `6.35e+06`)   |
| `orient2d` `NearCollinear` (`inline`)   |  0.582 |  0.668 (0.87x) |    0.529 (1.10x) |  1.015 (FAIL: 2,954) |               1.137 |              0.099 (FAIL: 609,265)         |
| `orient2d` `NearCollinear` (`call`)     |  0.600 |  0.619 (0.97x) |    0.501 (1.20x) |  0.991 (FAIL: 2,954) |       1.005 (inline) |              0.380 (FAIL: 609,265)         |
| `orient2d` `WideNearCollinear` (`inline`) | 0.582 | 0.698 (0.83x) |   0.558 (1.04x) |               1.065 |               0.927 |              0.098 (FAIL: 931,956)         |
| `orient2d` `WideNearCollinear` (`call`) |  0.600 |  0.617 (0.97x) |    0.498 (1.21x) |               1.043 |       0.767 (inline) |              0.379 (FAIL: 931,956)         |

- `ufp64` and `ufp64_DualPipe` are the fastest bit-exact methods across all rows above. Approximate methods (`CCCL_fp32mp2_mid`, `DF64_48b`) run much faster on `miniMD`, NPB EP, and Burrau when bit-identity is not required, but fail `orient2d` and stiff `E5`.
- Solo `ufp64` loses to native FP64 on 16k and 65k stiff ODEs, both `orient2d` builds, K-order DGEMM, `stencil27` (902.9 vs 589.6 us; `uFP64_ZStream_DualPipe` 608.5 us), and `fir64` (1.456 vs 1.303 ms; `uFP64_DualPipe` 0.860 ms). On `poly15` (`Uniform`), solo `uFP64_Horner` runs in 687.5 vs 710.7 us native (1.03x; `uFP64_Horner_DualPipe` 409.7 us). On 16k stiff ODE cells, `uFP64_DualPipe` dispatches native-only.
- On `orient2d` `NearCollinear`, CCCL `fp64emu_high` fails 2,954 signs ([NVIDIA/cccl#13218](https://github.com/NVIDIA/cccl/issues/13218)). `FP32_Expansion` (0.385 ms) and `Int128_Bounded` (0.041 ms) pass `NearCollinear` but fail `WideNearCollinear` (931,956 wrong signs).

## Formal verification

`proofs/` contains Lean 4 proofs for hand-written Lean models of core `ufp64` (pure and native-fallback) RNE `add`, `sub`, `mul`, `fma`, `div`, `sqrt`, directed `mul`, `cmp`, `cvt`, and `rsqrt` (`<= 1 ULP`), with 100 audited theorems (including 33 validity lemmas and `ufp64PureFmaShipped` for shipped pure `fma`), 0 `sorry`, and 0 custom axioms beyond Lean's standard axioms plus `bv_decide` native-evaluation axioms (81 of 100 theorems). Correspondence between the Lean models and CUDA C++ is checked via 26,520 GPU vectors; `tests/verify_mufu_seeds.cu` exhaustively checks the `sm_120` FP32 `rcp`, `rsqrt`, and `d2` seed hypotheses plus `second` endpoints and analytic bound. SoftFloat cold paths, transcendentals, experimental headers, and DGEMMs are tested and fuzzed (`libFuzzer` + MPFR/GMP and GPU fuzzers) rather than proved.

## Build and test

```bash
nix develop # or install Meson, Ninja, CMake, GCC, CUDA 13+, uv manually
meson setup build -Dbuildtype=release # probes local GPU, or pass -Dgpu_archs=86 or 80,86,89,90,120
meson compile -C build
meson test -C build
nix develop -c ./proofs/verify.sh
./scripts/run_benchmarks_with_telemetry.py benchmarks/results/rtx_5090
meson configure build -Dcufuzz=enabled && meson compile -C build && ./scripts/run_cufuzz.py # NVlabs/cuFuzz subproject
```

## Related work

- **Scalar GPU FP64 emulation and dual-pipe execution.** NVIDIA CCCL [`<cuda/fpemu>`](https://nvidia.github.io/cccl/unstable/libcudacxx/extended_api/fp/fpemu.html) documents packed bit-exact FP64 emulation and non-bit-exact 62-bit unpacked modes, and notes concurrent native-plus-emulated range splitting as an unimplemented direction. Hatayama et al. ([arXiv:2611.09651](https://arxiv.org/abs/2611.09651)) study concurrent use of FP32 and FP64 units on Blackwell GPUs for WENO reconstruction.
- **Ozaki-scheme DGEMM on low-precision matrix engines.** Rostovskis and Platonenko ([arXiv:2610.26945](https://arxiv.org/abs/2610.26945)) implement Ozaki-II DGEMM/ZGEMM on INT8 matrix engines (Intel Xe2) with correct rounding for well-scaled inputs. Mazumder, Calotoiu, and Hoefler ([arXiv:2609.37693](https://arxiv.org/abs/2609.37693)) formulate Ozaki-II across Blackwell INT8, FP8, FP6, and FP4 Tensor Cores. Mukunoki ([arXiv:2508.00441](https://arxiv.org/abs/2508.00441)), Uchino, Ozaki, and Imamura ([arXiv:2603.10634](https://arxiv.org/abs/2603.10634)), and Hayashi et al. ([arXiv:2608.06812](https://arxiv.org/abs/2608.06812)) develop FP8 and FP4 Ozaki DGEMM without FP64 arithmetic. Demmel et al. ([arXiv:2609.12307](https://arxiv.org/abs/2609.12307)) define the Grade-A componentwise DGEMM accuracy test cases (`2b` and `2c`) used in `bench_dgemm.cu`.
- **Correctly rounded elementary functions.** [CORE-MATH](https://core-math.gitlabpages.inria.fr/) provides correctly rounded IEEE-754 elementary functions for CPUs, and Anderson et al. ([arXiv:2605.15547](https://arxiv.org/abs/2605.15547)) evaluate correctly rounded vector math functions across CPU SIMD and GPU targets.
