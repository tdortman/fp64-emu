# fp64-emu

Header-only C++20 bit-exact FP64 emulation for NVIDIA Blackwell (`sm_120`, CUDA 13+, library licensed under BSL-1.0; the `miniMD` benchmark under `benchmarks/` is a modified port of Mantevo `miniMD` licensed under LGPL-3.0-or-later, see `LICENSES/`). Core arithmetic, atomics, complex, and math headers emit zero FP64 SASS and have no third-party dependency. `dual_pipe.cuh`, `dgemm.cuh`, and `dgemm_tc.cuh` use CCCL Runtime and CUB via pinned `cccl_dep` in Meson.

## Quick start

Compile with `-Iinclude -std=c++20 -O3 -arch=sm_120`, unpack `double` once at loop entry, and cast back on store.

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

Captured from commit `281dd668` with continuous 1 s `nvidia-smi` telemetry and zero competing GPU jobs (in that capture, `ufp64_pure` is the current default `ufp64`, and `ufp64` is `experimental/ufp64_native.cuh`). See [PROVENANCE.md](benchmarks/results/rtx_5090/PROVENANCE.md) for raw logs, IPM stress-test results, workloads, and competitor error breakdowns.

### DGEMM (`N = 4096`, cold GPU ms)

| Method                   | Uniform | WideRange | DiagScale |    Exact ULP | Notes                               |
| ------------------------ | ------: | --------: | --------: | -----------: | ----------------------------------- |
| `cuBLAS_Native_FP64`     |   80.48 |     80.76 |     80.75 | 95M to 2.57B | K-order FP64                        |
| `Native_FP64`            |   70.81 |     70.81 |     70.80 | 95M to 2.57B | Faster K-order native               |
| `cuBLAS_Bal_Emu_Dynamic` |    7.84 |      7.85 |      7.87 |      1 to 42 | Column-balanced, timed              |
| `cuBLAS_Bal_Emu_Fixed55` |    4.97 |      4.98 |      4.98 | 1 to 105,009 | Column-balanced, timed              |
| `GradeA_TC_uFP64`        |    6.24 |      6.26 |      6.23 |            0 | 0 FP64 SASS, non-exact mode         |
| `Exact_TC_uFP64`         |    6.38 |      6.40 |      6.37 |            0 | 0 FP64 SASS, pre-certificate-fix log |
| `uFP64_Pure`             |   94.99 |     95.09 |     95.00 |  0 vs Native | Solo K-order (slower than native)   |
| `DualPipe_BitExact`      |   54.46 |     54.48 |     54.44 |  0 vs Native | Hybrid, 1.30x native / 1.48x cuBLAS |

`Exact_TC_uFP64` costs 2.2% to 2.3% over `GradeA_TC_uFP64` at `N = 4096` and runs 11.1x faster than `Native_FP64` (12.6x over `cuBLAS_Native_FP64`); unbalanced cuBLAS emulation (`Fixed55` 4.47 ms, `Fixed64` 5.62 ms) is faster on `Uniform` at 1 ULP. On Demmel Tests `2b` and `2c` (`N = 1024`, which defeat column balancing), `Exact_TC_uFP64` triggers dense outliers (33.83 and 35.21 ms vs 1.31 ms `cuBLAS_Native_FP64`). Exactness certificate audit fix (A3) is in progress.

### Scalar ops (Gop/s)

| Method                        |  `add` | `mul` | `fma` | `div` | `sqrt` | `rsqrt` |
| ----------------------------- | -----: | ----: | ----: | ----: | -----: | ------: |
| Native `double`               |    817 |   816 |   815 |   109 |    109 |     169 |
| CCCL `fp64emu_high` (packed)  |    533 |   560 |   250 |   226 |    255 |     120 |
| CCCL `fp64emu_unp_high`       |    816 | 1,192 |   332 |     - |      - |       - |
| CCCL `fp64emu_unp_mid`        |  1,155 | 2,321 |   331 |   255 |    282 |     142 |
| SoftFloat 3e                  |    494 |   542 |   302 |   245 |    337 |       - |
| `ufp64`                       |  1,215 | 1,353 |   837 |   539 |    759 |   1,035 |
| `ufp64_pure` (0 FP64 SASS)    |  1,211 | 1,348 |   843 |   537 |    758 |   1,035 |
| `ufp64` dual-pipe (hybrid)    |  1,812 | 2,033 | 1,460 |   583 |      - |       - |
| `ufp64_fast` (per-op approx)  |  2,198 | 2,949 | 1,239 |   736 |  1,057 |   1,083 |
| `BFP64` (raw Q5.58, no check) | 26,112 | 3,364 | 4,424 |     - |      - |       - |

Across 19 core transcendentals in the commit `281dd668` RTX 5090 capture (1-ULP math before the RNE rewrite), `ufp64_pure` beats native FP64 by 1.69x (`tanh`) to 7.37x (`erfc`) on `Narrow` (`[0.25, 0.77]`, degenerate fixed-point loop; see `HANDOFF-AUDIT-2.md` C6) and 1.04x (`sin`) to 3.39x (`log1p`) on `Wide` ([bench_ops.md](benchmarks/results/rtx_5090/bench_ops.md)). Benchmarks for the fixed RNE math library are pending re-capture.

### Bit-exact GPU applications (cold GPU ms)

| Application                         | Native |   `ufp64_pure` | `ufp64` dual-pipe (hybrid) | CCCL `fp64emu_high` | SoftFloat 3e |
| ----------------------------------- | -----: | -------------: | -------------------------: | ------------------: | -----------: |
| `miniMD` `LJ_32k`                   |  14.06 |   9.09 (1.55x) |                       7.21 |               21.19 |        27.70 |
| `miniMD` `EAM_32k`                  |  23.88 |  16.61 (1.44x) |                      12.74 |               40.79 |        43.43 |
| NPB EP class B                      |  74.35 |  36.35 (2.05x) |                      29.70 |              104.21 |       134.83 |
| Burrau 3-body Yoshida-4             | 227.29 | 169.23 (1.34x) |                     142.79 |              516.00 |       846.69 |
| Stiff ODE `Robertson` 65k           |  39.02 |          41.36 |                      21.51 |               85.32 |        90.76 |
| Stiff ODE `E5` 65k                  | 104.20 |         112.40 |                      73.43 |              237.74 |       370.11 |
| `orient2d` `NearCollinear` (`call`) |  0.600 |          0.621 |                      0.501 | 1.006 (FAIL: 2,954) |        1.060 |

- Solo `ufp64` and `ufp64_pure` lose to native on 16k and 65k stiff ODEs, `orient2d`, K-order DGEMM, `stencil27`, and `fir64` (`poly15` ties within noise). On 16k stiff ODE cells, `ufp64_DualPipe` dispatches native-only.
- On `orient2d` `NearCollinear`, CCCL `fp64emu_high` fails 2,954 signs ([NVIDIA/cccl#13218](https://github.com/NVIDIA/cccl/issues/13218)). `FP32_Expansion` (0.387 ms) and `Int128_Bounded` (0.041 ms) pass `NearCollinear` but fail `WideNearCollinear` (931,956 wrong signs).

## Formal verification

`proofs/` contains Lean 4 proofs for hand-written Lean models of core `ufp64` (pure and native-fallback) RNE `add`, `sub`, `mul`, `fma`, `div`, `sqrt`, directed `mul`, `cmp`, `cvt`, and `rsqrt` (`<= 1 ULP`), with 100 audited theorems (including 33 validity lemmas and `ufp64PureFmaShipped` for shipped pure `fma`), 0 `sorry`, and 0 custom axioms beyond Lean's standard axioms plus `bv_decide` native-evaluation axioms (81 of 100 theorems). Correspondence between the Lean models and CUDA C++ is checked via 26,520 GPU vectors; `tests/verify_mufu_seeds.cu` exhaustively checks the `sm_120` FP32 `rcp`, `rsqrt`, and `d2` seed hypotheses plus `second` endpoints and analytic bound. SoftFloat cold paths, transcendentals, experimental headers, and DGEMMs are tested and fuzzed (`libFuzzer` + MPFR/GMP and GPU fuzzers) rather than proved.

## Build and test

```bash
nix develop # or install Meson, Ninja, CMake, GCC, CUDA 13+, uv manually
meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build
nix develop -c ./proofs/verify.sh
./scripts/run_benchmarks_with_telemetry.sh benchmarks/results/rtx_5090
meson configure build -Dcufuzz=enabled && meson compile -C build && ./scripts/run_cufuzz.sh # NVlabs/cuFuzz subproject
```

## Related work

- **Scalar GPU FP64 emulation and dual-pipe execution.** NVIDIA CCCL [`<cuda/fpemu>`](https://nvidia.github.io/cccl/unstable/libcudacxx/extended_api/fp/fpemu.html) documents packed bit-exact FP64 emulation and non-bit-exact 62-bit unpacked modes, and notes concurrent native-plus-emulated range splitting as an unimplemented direction. Hatayama et al. ([arXiv:2611.09651](https://arxiv.org/abs/2611.09651)) study concurrent use of FP32 and FP64 units on Blackwell GPUs for WENO reconstruction.
- **Ozaki-scheme DGEMM on low-precision matrix engines.** Rostovskis and Platonenko ([arXiv:2610.26945](https://arxiv.org/abs/2610.26945)) implement Ozaki-II DGEMM/ZGEMM on INT8 matrix engines (Intel Xe2) with correct rounding for well-scaled inputs. Mazumder, Calotoiu, and Hoefler ([arXiv:2609.37693](https://arxiv.org/abs/2609.37693)) formulate Ozaki-II across Blackwell INT8, FP8, FP6, and FP4 Tensor Cores. Mukunoki ([arXiv:2508.00441](https://arxiv.org/abs/2508.00441)), Uchino, Ozaki, and Imamura ([arXiv:2603.10634](https://arxiv.org/abs/2603.10634)), and Hayashi et al. ([arXiv:2608.06812](https://arxiv.org/abs/2608.06812)) develop FP8 and FP4 Ozaki DGEMM without FP64 arithmetic. Demmel et al. ([arXiv:2609.12307](https://arxiv.org/abs/2609.12307)) define the Grade-A componentwise DGEMM accuracy test cases (`2b` and `2c`) used in `bench_dgemm.cu`.
- **Correctly rounded elementary functions.** [CORE-MATH](https://core-math.gitlabpages.inria.fr/) provides correctly rounded IEEE-754 elementary functions for CPUs, and Anderson et al. ([arXiv:2605.15547](https://arxiv.org/abs/2605.15547)) evaluate correctly rounded vector math functions across CPU SIMD and GPU targets.
