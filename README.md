# fp64-emu

> Bit-exact IEEE-754 binary64 emulation for NVIDIA GPUs (`sm_80+`) with zero FP64 SASS.

`C++20` | `sm_80+` | `CUDA 13+` | [BSL-1.0](LICENSE) | [Performance](#performance-rtx-5090-cuda-135) | [Formal verification](#formal-verification)

Consumer and workstation NVIDIA GPUs throttle native FP64 to 1/64 of FP32 throughput. `fp64-emu` runs double-precision arithmetic on the integer, FP32, and INT8 Tensor Core pipes instead, keeping values unpacked in three 32-bit registers (`m_lo`, `m_hi`, `exp`) inside hot loops. Core scalar arithmetic, atomics, complex numbers, and 34 correctly rounded math functions are standalone C++20 headers with zero FP64 SASS and no third-party dependencies; `dual_pipe.cuh`, `dgemm.cuh`, and `dgemm_tc.cuh` add optional CCCL Runtime and CUB support via pinned `cccl_dep` in Meson.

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

| Header                     | Entry points                                                | Behaviour                                                                                                                                                                                                     |
| -------------------------- | ----------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `<fp64_emu/ufp64.cuh>`     | `ufp64`                                                     | Bit-exact RNE `add`, `sub`, `mul`, `fma`, `div`, `sqrt` with 0 FP64 SASS (canonical NaNs, SoftFloat 3e cold path). `rsqrt` is within 1 ULP. Includes warp shuffles and `soa_array<T, N>`.                     |
| `<fp64_emu/atomic.cuh>`    | `atomic_add`, `atomic_min`, `atomic_max`                    | Lock-free 64-bit CAS atomics on `double*`, 0 FP64 SASS.                                                                                                                                                       |
| `<fp64_emu/complex.cuh>`   | `complex<ufp64>`                                            | Complex FP64 arithmetic and elementary functions, 0 FP64 SASS.                                                                                                                                                |
| `<fp64_emu/math.cuh>`      | `exp`, `log`, `sin`, `pow`, `erfc`, `lgamma`, `tgamma`, ... | 34 elementary and special functions (36 test entry points) with 0-ULP RNE rounding (host and device bit-identical) and 0 FP64 SASS, using a 61-bit/Q94 fast path and Ziv multi-limb fallback up to 1024 bits. |
| `<fp64_emu/dual_pipe.cuh>` | `dual_pipe::runner`                                         | Hybrid scheduler overlapping native FP64 and `ufp64` across SM pipes (uses CCCL).                                                                                                                             |
| `<fp64_emu/dgemm.cuh>`     | `gemm_bit_exact`                                            | Bit-exact K-order `double` DGEMM, solo 0-FP64-SASS `ufp64` or hybrid `dual_pipe` (uses CCCL).                                                                                                                 |
| `<fp64_emu/dgemm_tc.cuh>`  | `gemm_exact_tc`, `gemm_exact_kulisch_ref`                   | Reproducible 0-FP64-SASS INT8 Tensor Core DGEMM computing exact `fl(A * B)` with directed-upward certificate and Kulisch fallback (uses CCCL).                                                                |

Literature baselines (`df64.cuh`, `tf72.cuh`, `mesa_float64.cuh`) live in `benchmarks/baselines/`. Non-exact and ablation prototypes live in `experimental/` and are not installed.

## Performance (RTX 5090, CUDA 13.5)

Medians over 3 repeats from commit `344c7f1` (`0.6.2`) with varied `Method` axis order, continuous 1 s `nvidia-smi` telemetry (14,912 samples, median busy clock 2,857 MHz), and zero competing GPU jobs. Spreads, full per-op tables, telemetry, and error breakdowns are in [generated_tables.md](benchmarks/results/rtx_5090/generated_tables.md) and [PROVENANCE.md](benchmarks/results/rtx_5090/PROVENANCE.md).

### DGEMM (`N = 4096`, median cold GPU ms)

| Method                    | Uniform | WideRange | DiagScale |    Exact ULP | Notes                                                    |
| ------------------------- | ------: | --------: | --------: | -----------: | -------------------------------------------------------- |
| `cuBLAS_Native_FP64`      |   80.78 |     80.78 |     80.78 | 95M to 2.57B | K-order native FP64                                      |
| `Native_FP64`             |   70.81 |     70.81 |     70.45 | 95M to 2.57B | Faster K-order native                                    |
| `cuBLAS_FP64_Emu_Dynamic` |    7.36 |     81.17 |     81.18 |   1 to 2.57B | Stock cuBLAS; falls back to native on wide/scaled        |
| `cuBLAS_FP64_Emu_Fixed55` |    4.43 |      3.98 |      4.26 | 1 to 9.26e18 | Stock cuBLAS; fails on WideRange/DiagScale               |
| `cuBLAS_FP64_Emu_Fixed64` |    5.59 |      5.57 |      5.61 | 1 to 9.23e18 | Stock cuBLAS; fails on WideRange/DiagScale               |
| `cuBLAS_FP64_Emu_Fixed72` |    7.37 |      7.38 |      7.40 | 1 to 9.15e18 | Stock cuBLAS; fails on WideRange/DiagScale               |
| `cuBLAS_Bal_Emu_Dynamic`  |    7.89 |      7.89 |      7.88 |      1 to 42 | `fp64-emu` col-balancer + cuBLAS (timed)                 |
| `cuBLAS_Bal_Emu_Fixed55`  |    4.90 |      4.90 |      4.91 | 1 to 105,009 | `fp64-emu` col-balancer + cuBLAS; fails Demmel `2b`/`2c` |
| `cuBLAS_Bal_Emu_Fixed64`  |    6.03 |      6.03 |      6.04 |            1 | `fp64-emu` col-balancer + cuBLAS; fails Demmel `2b`/`2c` |
| `cuBLAS_Bal_Emu_Fixed72`  |    7.84 |      7.85 |      7.85 |            1 | `fp64-emu` col-balancer + cuBLAS; fails Demmel `2b`/`2c` |
| `GradeA_TC_uFP64`         |    6.15 |      6.17 |      6.15 |            0 | 0 FP64 SASS, non-certified experimental                  |
| `Exact_TC_uFP64`          |    6.37 |      6.40 |      6.37 |            0 | 0 FP64 SASS, certified exact (`FallbackCells = 0`)       |
| `uFP64`                   |   92.82 |     93.01 |     93.04 |  0 vs Native | Solo K-order (slower than native)                        |
| `DualPipe_BitExact`       |   54.55 |     54.58 |     54.50 |  0 vs Native | Hybrid, 1.30x native / 1.48x cuBLAS                      |

Stock cuBLAS (`cuBLAS_FP64_Emu_*`) does not balance columns. `Dynamic` falls back to native FP64 on `WideRange` and `DiagScale`, and `Fixed{55,64,72}` fail silently. The `cuBLAS_Bal_Emu_*` rows run `fp64-emu`'s own exact power-of-2 column balancer before cuBLAS (timed, about 0.45 ms) as a stronger baseline. That rescues `WideRange` and `DiagScale`, though `Fixed{55,64,72}` still fail silently on Demmel `2b`/`2c` (`GradeARatio` `1.4e11` to `1.2e15`) and cannot balance symmetric multi-band products such as `A D^2 A^T`.

`Exact_TC_uFP64` certifies 0-ULP rounding against exact real-arithmetic dot products (11.1x faster than `Native_FP64`, 12.7x over `cuBLAS_Native_FP64`). It runs 5.5% to 6.1% slower than `cuBLAS_Bal_Emu_Fixed64` (1 ULP) while beating both `cuBLAS_Bal_Emu_Fixed72` and `cuBLAS_Bal_Emu_Dynamic`. In the `N = 2048` sweep (`generated_tables.md`), `Exact_TC_uFP64` stays ahead of native through `Outlier_1%` (2.75x), `Bands_8` (1.97x), and `K = 8192` (10.50x), then loses at `Outlier_5%` (0.88x) and on Demmel `2b`/`2c` (`N = 1024`, 37.65 and 39.14 ms vs 1.31 ms `cuBLAS_Native_FP64`).

### Scalar ops (median Gop/s)

| Method                                   |  `add` | `mul` |       `fma` | `div` | `sqrt` | `rsqrt` (`<= 1 ULP`) |
| ---------------------------------------- | -----: | ----: | ----------: | ----: | -----: | -------------------: |
| Native `double`                          |    820 |   816 |         816 |   109 |    109 |                  169 |
| CCCL `fp64emu_high` (packed)             |    542 |   571 |         254 |   229 |    258 |                 123* |
| CCCL `fp64emu_mid` (packed, `mad`**)     |    955 | 1,396 |       446** |     - |      - |                    - |
| CCCL `fp64emu_unp_high`                  |    840 | 1,224 |         340 |     - |      - |                    - |
| CCCL `fp64emu_unp_mid` (`fma` / `mad`**) |  1,180 | 2,341 | 337 / 799** |   260 |    284 |                 144* |
| SoftFloat 3e                             |    508 |   556 |         308 |   248 |    342 |                    - |
| `ufp64` (0 FP64 SASS, default)           |  1,233 | 1,371 |         856 |   534 |    729 |                1,003 |
| `ufp64_native` (experimental fallback)   |  1,237 | 1,375 |         849 |   537 |    729 |                1,003 |
| `ufp64` dual-pipe (hybrid)               |  1,834 | 2,052 |       1,475 |   578 |      - |                    - |
| `ufp64_fast` (`61b` / `Cubic_60b`***)    |  2,208 | 2,974 |       1,254 |   720 |    981 |                1,050 |
| `BFP64` (`58b` / `SplitAcc_58b`****)     | 26,113 | 3,388 |       4,426 |     - |      - |                    - |

\* CCCL `rsqrt` computes `1 / sqrt(x)`; `ufp64` `rsqrt` is within 1 ULP, not exact RNE. \*\* Non-fused multiply-add. \*\*\* `uFP64_61b` for `add`/`mul`/`fma`, `uFP64_Cubic_60b` for `div`/`sqrt`/`rsqrt`. \*\*\*\* Raw Q5.58 with no runtime range check. `ufp64` and `ufp64_native` tie within spread, and `ufp64` `fma` beats native by 1.05x.

**Transcendentals.** CUDA's native `double` `libm` is 1 to 2 ULP, whereas `math.cuh` targets 0-ULP RNE (observed slow-path rates 0.0007% to 0.0985%). Solo `ufp64` beats native `libm` on 7 of 19 `Narrow` ops (up to 1.55x `exp`) and 6 of 18 `Wide` ops (up to 1.58x `exp`), and loses on the rest (down to 0.15x `sinh` on `Narrow` and 0.27x `erfc` on `Wide`). Non-exact `ufp64_fast` beats native on every op (1.17x to 6.65x). Full per-op tables are in [generated_tables.md](benchmarks/results/rtx_5090/generated_tables.md).

### GPU applications (median cold GPU ms)

Bit-exact rows match native FP64 bit for bit; the rightmost column shows the fastest approximate baseline (`CCCL_fp32mp2_mid`, not bit-exact). SoftFloat reports the faster of its out-of-line and inline builds per row.

| Application                               | Native |        `ufp64` | `ufp64_DualPipe` | CCCL `fp64emu_high` | SoftFloat 3e (best) | CCCL `fp32mp2_mid` (approx) |
| ----------------------------------------- | -----: | -------------: | ---------------: | ------------------: | ------------------: | --------------------------: |
| `miniMD` `LJ_32k`                         |  14.05 |   9.05 (1.55x) |     7.41 (1.90x) |               21.14 |               27.62 |      3.96 (RMSD `7.88e-13`) |
| `miniMD` `EAM_32k`                        |  23.81 |  16.44 (1.45x) |    13.21 (1.80x) |               40.53 |               43.34 |      7.84 (RMSD `8.14e-13`) |
| NPB EP class B                            |  74.46 |  35.89 (2.07x) |    29.52 (2.52x) |              103.26 |              133.95 |    6.26 (sum err `4.8e-13`) |
| Burrau 3-body Yoshida-4                   | 227.38 | 170.04 (1.34x) |   145.02 (1.57x) |              512.53 |     748.48 (inline) |       39.83 (14.4% flipped) |
| Stiff ODE `Robertson` 16k                 |  11.89 |  19.28 (0.62x) |   11.89 (native) |               37.46 |               59.55 |   4.05 (tol err `3.77e-03`) |
| Stiff ODE `E5` 16k                        |  31.56 |  53.56 (0.59x) |   31.56 (native) |              106.60 |              165.00 |   8.58 (tol err `5.93e+06`) |
| Stiff ODE `Robertson` 65k                 |  39.01 |  41.32 (0.94x) |    39.92 (0.98x) |               85.16 |               90.44 |   7.74 (tol err `4.56e-03`) |
| Stiff ODE `E5` 65k                        | 104.18 | 112.29 (0.93x) |    73.15 (1.42x) |              237.21 |              369.15 |  18.91 (tol err `6.35e+06`) |
| `orient2d` `NearCollinear` (`inline`)     |  0.582 |  0.668 (0.87x) |    0.529 (1.10x) | 1.015 (FAIL: 2,954) |               1.137 |       0.099 (FAIL: 609,265) |
| `orient2d` `NearCollinear` (`call`)       |  0.600 |  0.619 (0.97x) |    0.501 (1.20x) | 0.991 (FAIL: 2,954) |      1.005 (inline) |       0.380 (FAIL: 609,265) |
| `orient2d` `WideNearCollinear` (`inline`) |  0.582 |  0.698 (0.83x) |    0.558 (1.04x) |               1.065 |               0.927 |       0.098 (FAIL: 931,956) |
| `orient2d` `WideNearCollinear` (`call`)   |  0.600 |  0.617 (0.97x) |    0.498 (1.21x) |               1.043 |      0.767 (inline) |       0.379 (FAIL: 931,956) |

- Solo `ufp64` loses to native FP64 on stiff ODEs, `orient2d`, K-order DGEMM, `stencil27` (902.9 vs 589.6 us), and `fir64` (1.456 vs 1.303 ms; dual-pipe wins at 0.860 ms). On `poly15`, solo `ufp64` beats native (687.5 vs 710.7 us; dual-pipe 409.7 us).
- Approximate methods run faster when bit-identity is unnecessary, but fail `orient2d` and stiff `E5`. CCCL `fp64emu_high` fails 2,954 signs on `orient2d` `NearCollinear` ([NVIDIA/cccl#13218](https://github.com/NVIDIA/cccl/issues/13218)).

### Ampere cross-check (NVIDIA A40, `sm_86`, CUDA 13.3)

Single-repeat capture from commit `2c977ac` (`0.7.0`, 11,049 telemetry samples, median active clock 1,665 MHz against the 300 W power cap, zero competing jobs). Full tables and provenance are in [a40/generated_tables.md](benchmarks/results/a40/generated_tables.md) and [a40/PROVENANCE.md](benchmarks/results/a40/PROVENANCE.md).

| Benchmark                                                |         A40 Native |               `fp64-emu` solo |                                 `fp64-emu` DualPipe / TC | Notes                                                                                                                 |
| -------------------------------------------------------- | -----------------: | ----------------------------: | -------------------------------------------------------: | --------------------------------------------------------------------------------------------------------------------- |
| DGEMM `N = 4096` (`Uniform` / `WideRange` / `DiagScale`) |          275.08 ms | 385.06 to 388.66 ms (`uFP64`) | **21.56 to 21.66 ms** (`Exact_TC_uFP64`, 12.7x to 12.8x) | 0 ULP, 0 fallbacks; beats every cuBLAS emu mode (`Fixed55` 24.58 ms, `Dynamic` 31.99 / 275.48 ms, `Fixed64` 38.68 ms) |
| Scalar `add` / `mul` / `fma` (Gop/s)                     |    244 / 243 / 243 |               317 / 368 / 193 |                  463 / 536 / 376 (1.90x / 2.21x / 1.55x) | `div`/`sqrt`/`rsqrt` solo: 140 / 202 / 267 Gop/s (4.24x / 6.12x / 5.34x)                                              |
| `miniMD` `LJ_32k` / `EAM_32k`                            |   45.69 / 77.96 ms |              32.20 / 59.86 ms |                     **26.41 / 48.12 ms** (1.73x / 1.62x) | Bit-exact                                                                                                             |
| NPB EP class B                                           |          238.25 ms |             135.63 ms (1.76x) |                                    **104.79 ms** (2.27x) | Bit-exact                                                                                                             |
| Burrau 3-body Yoshida-4                                  |          614.47 ms |             522.71 ms (1.18x) |                                    **427.32 ms** (1.44x) | Bit-exact                                                                                                             |
| Stiff ODE `E5` / `Robertson` 65k                         | 337.25 / 131.06 ms |            368.64 / 108.58 ms |                    **228.64 / 73.56 ms** (1.48x / 1.78x) | Bit-exact                                                                                                             |
| `orient2d` `NearCollinear` (`inline`)                    |           1.891 ms |              2.179 ms (0.87x) |                                     **1.644 ms** (1.15x) | 0 wrong signs; CCCL `fp64emu_high` 3.989 ms (2,954 wrong)                                                             |

On `sm_86`, `IADD3` and `IADD.64` run at half Blackwell's per-SM rate (`33.2` vs `69.0` inst/SM/clk in [bench_arch.txt](benchmarks/results/a40/bench_arch.txt)), which trims scalar `ufp64` ratios by roughly 10% to 25% relative to RTX 5090. `MMA.S8` keeps its full ratio to native FP64, so `Exact_TC_uFP64` sustains 6.38 TFLOP/s (12.8x native) and beats every stock cuBLAS emulation mode on A40 even on `Uniform` inputs.

## Formal verification

`proofs/verify.sh` compiles `proofs/ptx_probe.cu` with `nvcc -std=c++20 -O3 --ptx` for `sm_120`, `sm_86`, `sm_80`, and `sm_89`, then lifts the emitted PTX into Lean 4 using `proofs/lift_ptx.py`. `Ufp64Proofs/PtxEquiv.lean` and `Ufp64Proofs/PtxAddEquiv.lean` prove 12 end-to-end theorems on the `sm_120` lifted PTX against `IEEEFloat.Spec` from `lean-hardware-float`: `ufp64(double)`, `static_cast<double>(ufp64)`, their roundtrip, `add`, `sub`, `mul`, `sqr`, directed-rounding `mul_rd`, `mul_ru`, and `mul_rz`, plus `lt` and `eq`. `Ufp64Proofs/PtxArchEquiv.lean` proves all 11 lifted `sm_86` operations equal to `sm_120` pointwise, and `verify.sh` confirms `sm_80` and `sm_89` lift identically to `sm_86`. Every audited theorem (23 total in `Ufp64Proofs/Axioms.lean`) uses 0 `sorry` and depends only on standard Lean axioms plus `bv_decide` LRAT certificate axioms. `tests/verify_mufu_seeds.cu` exhaustively checks hardware FP32 `rcp`/`rsqrt`/`d2` MUFU seed bounds. SoftFloat cold paths, remaining operations, transcendentals, experimental headers, and DGEMMs are tested and fuzzed (`libFuzzer` + MPFR/GMP and GPU fuzzers) rather than proved.

## Build and test

```bash
nix develop # or install Meson, Ninja, CMake, GCC, CUDA 13+, uv manually
meson setup build -Dbuildtype=release # probes local GPU, or pass -Dgpu_archs=86 or 80,86,89,90,120
meson compile -C build
meson test -C build
nix develop -c ./proofs/verify.sh
./scripts/run_benchmarks_with_telemetry.py benchmarks/results/rtx_5090
meson configure build -Dcufuzz=enabled && meson compile -C build && ./scripts/run_cufuzz.py
```

## Related work

- **Scalar FP64 emulation and dual-pipe execution.** NVIDIA CCCL [`<cuda/fpemu>`](https://nvidia.github.io/cccl/unstable/libcudacxx/extended_api/fp/fpemu.html) provides packed bit-exact and 62-bit unpacked emulation; Hatayama et al. ([arXiv:2611.09651](https://arxiv.org/abs/2611.09651)) overlap FP32 and FP64 pipes on Blackwell for WENO reconstruction.
- **Ozaki-scheme Tensor Core DGEMM.** Rostovskis and Platonenko ([arXiv:2610.26945](https://arxiv.org/abs/2610.26945)) build exact INT8 Ozaki-II on Xe2; Mazumder et al. ([arXiv:2609.37693](https://arxiv.org/abs/2609.37693)), Mukunoki ([arXiv:2508.00441](https://arxiv.org/abs/2508.00441)), Uchino et al. ([arXiv:2603.10634](https://arxiv.org/abs/2603.10634)), and Hayashi et al. ([arXiv:2608.06812](https://arxiv.org/abs/2608.06812)) target low-precision Tensor Cores; Demmel et al. ([arXiv:2609.12307](https://arxiv.org/abs/2609.12307)) define the Grade-A `2b`/`2c` tests used in `bench_dgemm.cu`.
- **Correctly rounded math.** [CORE-MATH](https://core-math.gitlabpages.inria.fr/) targets CPU IEEE-754 elementary functions, and Anderson et al. ([arXiv:2605.15547](https://arxiv.org/abs/2605.15547)) benchmark correctly rounded vector math across CPU SIMD and GPUs.

## License

The `fp64-emu` library is licensed under the [Boost Software License 1.0](LICENSE). The `miniMD` benchmark under `benchmarks/` is a modified port of Mantevo `miniMD` licensed under [LGPL-3.0-or-later](LICENSES/LGPL-3.0-or-later.txt).
