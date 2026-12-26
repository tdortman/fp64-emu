# Fast FP64 on Blackwell

NVIDIA `sm_120` GPUs run `double` at 1/64 the `float` rate. `fp64-emu` is a header-only C++20 library under `include/fp64_emu/` that emulates `double` with integer, FP32, and Tensor Core code.

It targets NVIDIA Blackwell `sm_120` GPUs with CUDA Toolkit 13 or newer, tested on 13.5, and C++20. The arithmetic and math headers have no third-party dependencies.

## Quick start

1. **Add the headers.** Copy `include/` into your project or pass `-Iinclude` to `nvcc`. To install system-wide with Meson and `pkg-config`:

   ```bash
   meson setup build-pkg -Dbenchmarks=disabled -Dtests=disabled --prefix=/usr/local
   meson install -C build-pkg
   pkg-config --cflags fp64-emu
   ```

2. **Use `ufp64` in a kernel.**

   ```cpp
   #include <fp64_emu/fp64_emu.cuh>

   __global__ void horner(
       const double* x, const double* coeff, double* out, int n, int degree
   ) {
       int i = blockIdx.x * blockDim.x + threadIdx.x;
       if (i >= n) return;

       fp64_emu::ufp64 xi{x[i]};
       fp64_emu::ufp64 acc{coeff[degree]};
       for (int k = degree - 1; k >= 0; --k) {
           acc = fma(acc, xi, coeff[k]);
       }
       out[i] = static_cast<double>(acc + exp(xi));
   }
   ```

3. **Compile.**

   ```bash
   nvcc -O3 -std=c++20 -arch=sm_120 -Iinclude kernel.cu -c
   ```

Keep arrays as standard `double` in global memory. Unpack once at loop entry with `ufp64{x}`, or `ufp64::from_double_ftz` when subnormals can flush to zero, stay unpacked inside the loop, and cast back with `static_cast<double>(...)` when storing. Swap `ufp64` for `ufp64_fast` or `ufp64_pure`, or template on `fp64_emu::ufp64_like U` to support all three.

## Choosing an emulator

Start with `ufp64_fast` if 1 ULP error is acceptable, `ufp64` if results must match `double` bit-for-bit, or `BFP64` when every lane in a warp shares a tight exponent range.

| Emulator     | Header            | Best for                                                      | Accuracy                                |
| ------------ | ----------------- | ------------------------------------------------------------- | --------------------------------------- |
| `ufp64`      | `ufp64.cuh`       | Results that must match native FP64 bit-for-bit               | Same bits as `double`                   |
| `ufp64_pure` | `ufp64_pure.cuh`  | Bit-exact FP64 without hardware FP64 instructions             | Same bits as `double`                   |
| `ufp64_fast` | `ufp64_fast.cuh`  | General code that can differ from `double` in the last bit    | 1 ULP per operation, 2 ULP for `fma`    |
| `BFP64`      | `bfp64.cuh`       | Warps whose values have similar exponents, for the most speed | Fixed point, 58 fraction bits default   |
| `TF72`       | `tf72.cuh`        | Arithmetic that uses only `float` instructions                | 72-bit significand, `float` exp range   |
| `TC-FP64`    | `tc_fp64.cuh`     | Convolutions and FIR filters on Tensor Cores                  | Fixed point, 54 fraction bits           |
| `Ozaki2`     | `ozaki2_fp64.cuh` | Long dot products with shared weights on Tensor Cores         | Fixed point, 54 fraction bits per input |

Both `ufp64` and `ufp64_pure` follow IEEE-754 RNE for signed zeros, subnormals, `Inf`, and `NaN` apart from NaN payloads, and stay below 1 ULP on `rsqrt`. `proofs/` holds a Lean 4 proof for their model; see [Verify the formal proofs](#verify-the-formal-proofs).

## What is included

Include `<fp64_emu/fp64_emu.cuh>` for every zero-dependency header, or include only the single header you need from the table above.

- **Operators and mixed scalars.** `+`, `-`, `*`, `/`, compound assignments, `++` and `--`, comparisons, and `fma` work in host and device code and accept `double`, `float`, or integers directly. ADL resolves free functions on `fp64_emu` types without `using namespace fp64_emu;`.
- **Directed IEEE-754 rounding and exact `<cmath>` utilities.** `add`, `sub`, `mul`, `div`, `fma`, and `sqrt` each provide `_rz`, `_rd`, and `_ru` directed rounding modes matching hardware `__d*_{rz,rd,ru}` and `__fma_{rz,rd,ru}` bit-for-bit. Rounding and manipulation utilities cover `floor`, `ceil`, `trunc`, `round`, `rint`, `nearbyint`, `lround`, `llround`, `lrint`, `llrint`, `ldexp`, `frexp`, `modf`, `fmod`, `remainder`, `remquo`, `nextafter`, `ilogb`, and `logb`.
- **Transcendental and correctly-rounded math.** `math.cuh` implements 33 transcendental and special functions within 1 ULP on `ufp64` and `ufp64_pure`, with zero FP64 SASS instructions on `ufp64_pure`. The core 19 cover `log`, `log2`, `log10`, `log1p`, `exp`, `exp2`, `expm1`, `sin`, `cos`, `tan`, `atan`, `atan2`, `pow`, `cbrt`, `hypot`, `sinh`, `cosh`, `tanh`, and `erfc`, plus `sincos`, `sqrt`, `rsqrt`, and `rcp`. Extended functions add `sinpi`, `cospi`, `sincospi`, `asin`, `acos`, `asinh`, `acosh`, `atanh`, `erf`, `normcdf`, `erfinv`, `erfcinv`, `lgamma`, and `tgamma`. Seven Ziv correctly-rounded functions, `cr_exp`, `cr_exp2`, `cr_log`, `cr_log2`, `cr_log10`, `cr_sin`, and `cr_cos`, return 0.5 ULP IEEE-754 RNE bit-identical results across CPU and GPU.
- **CUDA and CCCL ecosystem helpers.** `shfl_sync`, `shfl_down_sync`, `shfl_up_sync`, `shfl_xor_sync`, and `soa_array<T, N>` move only the 3 live 32-bit words of an unpacked value without bank conflicts. `<fp64_emu/atomic.cuh>` provides `atomic_add`, `atomic_min`, `atomic_max`, and `atomic_cas` on `double*` via 64-bit CAS loops. `<fp64_emu/complex.cuh>` provides `complex<T>` with Smith's overflow-safe division and branch-cut `sqrt`. `detail/ufp64/limits.cuh` specializes `std::numeric_limits` and, when CCCL is present, `cuda::std::numeric_limits`.
- **Checked block floating point.** `if (auto w = bfp64::warp_check(x, max_spread))` checks whether a warp fits in `BFP64` and exposes `w.exp`; warps that fail run `ufp64`.
- **Optional dual-pipe scheduler and bit-exact DGEMM.** `<fp64_emu/dual_pipe.cuh>` provides `dual_pipe::runner` to overlap native FP64 and `ufp64` work with `launch_dynamic`, `launch_split`, single-kernel `launch_fused`, warp-level work-stealing helpers, and SMSP-aware `co_resident_blocks` and `should_use_dual_pipe`. `<fp64_emu/dgemm.cuh>` provides a reusable `32x32` bit-exact K-order DGEMM kernel using `cp.async` and pre-split `int2` shared-memory tiles. These two headers require CCCL Runtime.

## Performance

Measured on an RTX 5090 with 170 SMs at unlocked 1972 to 2917 MHz active clocks on CUDA 13.5 against CCCL `88352de`, alongside a 120-thread AVX-512 Intel Xeon w9-3595X. Full logs live in `benchmarks/results/rtx_5090/PROVENANCE.md`, with a locked-2400 MHz RTX 5070 Ti capture in `benchmarks/results/rtx_5070_ti/PROVENANCE.md`.

### Single operations

Throughput in Gop/s on the RTX 5090:

|                              |  `add` | `mul` |  `fma` | `div` | `sqrt` | `rsqrt` |
| ---------------------------- | -----: | ----: | -----: | ----: | -----: | ------: |
| Native `double`              |    828 |   824 |    824 |   110 |    110 |     140 |
| CCCL `fp64emu_high`          |    557 |   584 |    259 |   232 |    261 |     124 |
| CCCL `fp64emu_high` lib      |    401 |   385 |    174 |   195 |    213 |     102 |
| CCCL `fp64emu_unpacked_high` |    851 | 1,229 |    343 |     - |      - |       - |
| SoftFloat 3e                 |    512 |   566 |    310 |   250 |    346 |       - |
| Mesa `float64.glsl`          |    495 |   541 |      - |     - |    191 |       - |
| `ufp64`                      |  1,252 | 1,280 |    809 |   546 |    775 |   1,044 |
| `ufp64` dual-pipe            |  1,948 | 1,907 |  1,490 |   583 |      - |       - |
| `ufp64_pure`                 |  1,262 | 1,280 |    808 |   542 |    772 |   1,044 |
| `ufp64_fast`                 |  2,304 | 2,826 |  1,199 |   743 |  1,069 |   1,095 |
| `TF72`                       |  1,154 | 1,006 |    683 |     - |      - |       - |
| `BFP64`                      | 26,112 | 3,544 |  4,464 |     - |      - |       - |
| `TC-FP64`                    |      - |     - |  7,461 |     - |      - |       - |
| `Ozaki2`                     |      - |     - | 30,177 |     - |      - |       - |

Dual-pipe runs native FP64 and `ufp64` together, reaching 1,948 Gop/s on `add` and 1,490 Gop/s on `fma` with bit-identical results. Single-pipe `ufp64` `fma` reaches 809 Gop/s, within 2% of native on the unlocked RTX 5090 under its 575 W power limit, while at a locked 2400 MHz on the RTX 5070 Ti `ufp64` beats native at 290 vs 279 Gop/s.

`ufp64_pure` handles cold `fma` fallbacks with exact integer code and other cold fallbacks with SoftFloat 3e, executing zero FP64 instructions. Packed `fp64emu_high` is CCCL's bit-exact baseline; `fp64emu_unpacked_high` is not bit-exact across chains. Library mode uses `-rdc=true` default ABI, and SoftFloat 3e and patched Mesa `float64.glsl` commit `bd5b39be` use zero FP64 instructions. A dash means not measured or unsupported.

### Transcendental math

RTX 5090 GPU time from `benchmarks/results/rtx_5090/bench_ops.md` across 133.7 million evaluations per op. `ufp64` and `ufp64_pure` stay within 1 ULP of 80-bit `long double` libm, `ufp64_fast` stays within 2 ULP, and all 19 `ufp64_pure` kernels emit zero FP64 SASS instructions. All 19 functions beat native FP64 in every mode.

| Function |    Native |  `ufp64` | `ufp64_pure` | `ufp64_fast` | `ufp64` speedup | `ufp64_fast` speedup |
| -------- | --------: | -------: | -----------: | -----------: | --------------: | -------------------: |
| `erfc`   |  9.952 ms | 1.192 ms |     1.208 ms |     1.164 ms |           8.35x |                8.55x |
| `pow`    | 13.441 ms | 2.756 ms |     2.822 ms |     2.664 ms |           4.88x |                5.05x |
| `atan2`  |  5.856 ms | 1.271 ms |     1.289 ms |     1.122 ms |           4.61x |                5.22x |
| `log2`   |  5.069 ms | 1.254 ms |     1.272 ms |     1.148 ms |           4.04x |                4.42x |
| `log10`  |  5.069 ms | 1.272 ms |     1.297 ms |     1.188 ms |           3.99x |                4.27x |
| `log`    |  4.748 ms | 1.245 ms |     1.286 ms |     1.161 ms |           3.81x |                4.09x |
| `cosh`   |  3.353 ms | 0.907 ms |     0.926 ms |     0.730 ms |           3.70x |                4.59x |
| `hypot`  |  2.398 ms | 0.778 ms |     0.781 ms |     0.749 ms |           3.08x |                3.20x |
| `log1p`  |  3.602 ms | 1.177 ms |     1.195 ms |     1.131 ms |           3.06x |                3.18x |
| `expm1`  |  3.199 ms | 1.047 ms |     1.069 ms |     1.013 ms |           3.06x |                3.16x |
| `cos`    |  3.181 ms | 1.092 ms |     1.112 ms |     0.904 ms |           2.91x |                3.52x |
| `sin`    |  3.182 ms | 1.101 ms |     1.101 ms |     0.923 ms |           2.89x |                3.45x |
| `exp2`   |  2.754 ms | 1.027 ms |     1.050 ms |     1.004 ms |           2.68x |                2.74x |
| `atan`   |  4.028 ms | 1.581 ms |     1.595 ms |     1.425 ms |           2.55x |                2.83x |
| `tan`    |  4.326 ms | 1.714 ms |     1.708 ms |     1.531 ms |           2.52x |                2.83x |
| `exp`    |  2.593 ms | 1.028 ms |     1.046 ms |     1.015 ms |           2.52x |                2.55x |
| `cbrt`   |  2.171 ms | 0.938 ms |     0.958 ms |     0.795 ms |           2.31x |                2.73x |
| `tanh`   |  2.439 ms | 1.350 ms |     1.368 ms |     1.189 ms |           1.81x |                2.05x |
| `sinh`   |  1.606 ms | 0.897 ms |     0.920 ms |     0.702 ms |           1.79x |                2.29x |

`math.cuh` runs internal range reductions, polynomials, and refinements in Q62 and Q61 signed 64-bit integer arithmetic and branch-free 61-bit `ufp64_fast` math, rounding once on return. `ufp64_pure` beats native FP64 on all 19 functions, from 1.75x on `sinh` to 8.24x on `erfc`, within 3% of `ufp64`. At locked 2400 MHz on the RTX 5070 Ti, `ufp64` runs 1.69x to 8.28x faster than native FP64 across all 19 functions.

### Bit-exact DGEMM

RTX 5090 `N = 4096` DGEMM from `benchmarks/results/rtx_5090/bench_dgemm.md`. Our `32x32` kernel preserves K-order accumulation and matches native FP64 bit-for-bit on both distributions.

| Method                    |   Uniform | Uniform err | WideRange | WideRange err | Bit-exact |
| ------------------------- | --------: | ----------: | --------: | ------------: | --------- |
| `cuBLAS_Native_FP64`      |  81.06 ms |       0 ULP |  81.07 ms |         0 ULP | yes       |
| Custom `Native_FP64`      |  70.43 ms |       0 ULP |  70.43 ms |         0 ULP | yes       |
| `uFP64`                   | 102.58 ms |       0 ULP | 102.98 ms |         0 ULP | yes       |
| `uFP64_Pure`              | 106.26 ms |       0 ULP | 106.47 ms |         0 ULP | yes       |
| `DualPipe_BitExact`       |  53.82 ms |       0 ULP |  53.83 ms |         0 ULP | yes       |
| `cuBLAS_FP64_Emu_Dynamic` |   7.31 ms |   9.5e7 ULP |  81.18 ms |     4.8e7 ULP | no        |
| `cuBLAS_FP64_Emu_Fixed55` |   4.38 ms |   9.5e7 ULP |   3.97 ms |   9.84e-1 rel | no        |

`DualPipe_BitExact` runs at 2.55 TFLOP/s on both `Uniform` and `WideRange`, beating `cuBLAS_Native_FP64` by 1.51x and custom `Native_FP64` by 1.31x with zero ULP error. On `WideRange`, cuBLAS dynamic emulation falls back to native speed while still differing by 48 million ULPs, and fixed 55-bit emulation loses almost every digit. At locked 2400 MHz on the RTX 5070 Ti, `DualPipe_BitExact` finishes in 134.58 ms vs 236.14 ms for `cuBLAS_Native_FP64`, a 1.75x speedup.

### Bit-exact applications

Cold GPU time on the RTX 5090 alongside the 120-thread Xeon w9-3595X:

| Application                         |    Native |   `ufp64` | `ufp64` dual-pipe | `ufp64_pure` | CCCL inline |  CCCL lib | SoftFloat 3e | Xeon w9-3595X |
| ----------------------------------- | --------: | --------: | ----------------: | -----------: | ----------: | --------: | -----------: | ------------: |
| `miniMD` `LJ_32k`                   |  16.50 ms |  16.33 ms |          11.26 ms |     16.57 ms |    30.01 ms |  42.78 ms |     34.67 ms |      87.66 ms |
| `miniMD` `EAM_32k`                  |  26.50 ms |  24.78 ms |          18.77 ms |     24.97 ms |    49.04 ms |  69.58 ms |     49.55 ms |     345.27 ms |
| NPB EP class B                      |  74.32 ms |  36.39 ms |          29.24 ms |     36.61 ms |   103.30 ms | 136.61 ms |    133.93 ms |     198.85 ms |
| Burrau 3-body Yoshida-4             | 226.21 ms | 165.29 ms |         140.31 ms |    166.46 ms |   512.63 ms | 642.40 ms |    841.80 ms |     188.72 ms |
| Stiff ODE `Robertson`, 65,536 cells |  38.87 ms |  42.48 ms |          22.17 ms |     42.39 ms |    85.06 ms | 105.14 ms |     90.43 ms |             - |
| Stiff ODE `E5`, 65,536 cells        | 103.79 ms | 116.21 ms |          73.23 ms |    114.74 ms |   237.14 ms | 278.48 ms |    369.01 ms |             - |
| Stiff ODE `Robertson`, 16,384 cells |  11.84 ms |  20.01 ms |          11.89 ms |     19.96 ms |    37.45 ms |  43.63 ms |     59.53 ms |      26.08 ms |
| Stiff ODE `E5`, 16,384 cells        |  31.44 ms |  55.25 ms |          31.55 ms |     54.42 ms |   106.54 ms | 115.71 ms |    164.95 ms |      65.74 ms |
| Shewchuk `orient2d`                 |  0.579 ms |  0.610 ms |          0.453 ms |     0.612 ms |    0.984 ms |  1.123 ms |     1.042 ms |      1.635 ms |

Non-bit-exact emulators diverge on all 32,000 `miniMD` atoms except 1 atom for `fp64emu_unp_mid` on `EAM_32k`, flip 8.3% to 14.4% of Burrau escaping stars, and blow up by `10^8` to `10^12` on Hairer-Wanner `E5` where `df64` stalls on half the cells. Even `ufp64_pure`, with zero FP64 instructions, beats native on `miniMD` `EAM_32k`, runs 1.36x faster than native on Burrau, and runs 2.03x faster than native on NPB EP.

`RODAS5P` runs with zero local-memory spills. At 16,384 cells, 170 SMs hold only 3 warps per SM and sit latency-bound, so `should_use_dual_pipe` routes them to the native pipe at 11.89 ms on `Robertson` and 31.55 ms on `E5`. At 65,536 cells, dual-pipe `ufp64` beats native by 1.75x on `Robertson`, reaching 91.6% of additive peak, and by 1.42x on `E5`.

`orient2d` reports `NearCollinear` using each method's faster build, `inline` or `call`. Batched `ufp64` reaches 0.555 ms, ahead of native batch at 0.575 ms, and single-kernel warp-specialized batched dual-pipe reaches 0.380 ms, 1.51x faster than native. `ufp64`, `ufp64_pure`, and SoftFloat 3e return 0 wrong signs on bounded and 200-binade inputs, while CCCL `fp64emu_high` hits `NVIDIA/cccl#13218` with 2,954 wrong signs in both inline and library modes.

The Xeon w9-3595X row runs strict IEEE-754 OpenMP on all 120 threads with AVX-512, 573 `zmm` instructions, and 0 `libm` `fma` calls. Dual-pipe `ufp64` beats it on every measured benchmark, from 1.35x on Burrau to 18.39x on `miniMD` `EAM_32k`.

### Fixed-point, Tensor Core, and bit-exact workloads

RTX 5090 times from `benchmarks/results/rtx_5090/bench_workloads.md`:

| Workload                      |   Native |    Clean | With native | 10% fallback | Best speedup |
| ----------------------------- | -------: | -------: | ----------: | -----------: | -----------: |
| Degree-15 polynomial, `ufp64` | 0.710 ms | 0.735 ms |    0.409 ms |     0.410 ms |        1.74x |
| 27-point stencil, `ufp64`     | 0.589 ms | 0.747 ms |    0.466 ms |     0.476 ms |        1.26x |
| 64-tap FIR filter, `ufp64`    | 1.303 ms | 1.404 ms |    0.849 ms |     0.850 ms |        1.53x |
| Degree-15 polynomial, `BFP64` | 0.710 ms | 0.147 ms |    0.131 ms |     0.361 ms |        5.42x |
| 27-point stencil, `BFP64`     | 0.589 ms | 0.256 ms |    0.266 ms |     0.596 ms |        2.30x |
| N-body, `BFP64`               | 5.451 ms | 1.106 ms |    1.163 ms |     2.324 ms |        4.93x |
| 64-tap FIR filter, `BFP64`    | 1.303 ms | 0.283 ms |           - |     0.543 ms |        4.60x |
| 64-tap FIR filter, `TC-FP64`  | 1.303 ms | 0.207 ms |    0.219 ms |            - |        6.31x |

The three `ufp64` rows are bit-exact with `0.00e+00` error on both clean and outlier or mixed-scale inputs, reaching 1.23 T FMA/s on `poly15`, 972 G FMA/s on `stencil27`, and 1.26 T FMA/s on `fir64` with warp-specialized dual-pipe kernels. Every `BFP64` row includes runtime exponent checks and a `ufp64` fallback. The `10% fallback` column measures `Outliers_10pct` on `poly15` and `nbody`, and `MixedScale` on `stencil27` and `fir64`. `TC-FP64` runs only on clean inputs, and both 48-bit float-float baselines fail N-body accuracy.

## Build, test, and fuzz

With Nix flakes:

```bash
nix develop
meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build
./build/tests/fuzz-ufp64 --target all --seconds 30
./build/tests/fuzz-ufp64 --target cccl --rounds 8
```

Without Nix, install Meson, Ninja, CMake, GCC, and CUDA 13 or newer, then pass `-Ddriver_library_dir=` to `meson setup`.

## Verify the formal proofs

`proofs/` contains 13 Lean 4 modules covering `Ptx`, `Spec`, `Mul`, `Add`, `Fma`, `PureFma`, `DivSqrt`, `Sqrt`, `Chain`, `Cmp`, `Round`, `Cvt`, and `Directed`. Across 94 audited theorems with zero `sorry` and zero custom axioms, the model matches `IEEEFloat.Spec` bit-for-bit apart from NaN payloads for RNE arithmetic, directed `mul` modes, `round`, `rint`, inline tie resolution in `add` and `fma`, and pre-split `fma` multiplication, stays below 1 ULP on `rsqrt`, and preserves the invariant across arbitrary unpacked chains. `ufp64-verify` and `ufp64-fma-fast-path` cross-check 26,520 GPU vectors on `sm_120` against that model; the proofs do not cover `ufp64.cuh` or `ptxas` output directly.

Assumptions:

- Hardware `rcp`, `sqrt`, and `rsqrt` seeds satisfy `RcpSeedValid`, `SqrtSeedValid`, and `RsqrtSeedValid`.
- Every lane that needs the native FP64 fallback receives it.
- Native FP64 instructions follow `IEEEFloat.Spec`.
- Lean's compiler evaluates `bv_decide` certificates accurately.

After setting up `build` as in [Build, test, and fuzz](#build-test-and-fuzz), run the full check or the GPU-free verifier test:

```bash
nix develop -c ./proofs/verify.sh
nix develop -c ./proofs/test_verify.sh
```

## Run the benchmarks

Pass `-Dcpu_march=sapphirerapids` or your target CPU arch to `meson setup` for AVX-512 host baselines. Lock clocks with root when allowed; otherwise record pre and post `nvidia-smi` clocks and power.

```bash
sudo nvidia-smi -lgc 2400,2400
./build/benchmarks/bench-ops --stopping-criterion entropy
./build/benchmarks/bench-dgemm --stopping-criterion entropy
./build/benchmarks/bench-minimd --stopping-criterion entropy
./build/benchmarks/bench-npb-ep --stopping-criterion entropy
./build/benchmarks/bench-chaotic-ode --stopping-criterion entropy
./build/benchmarks/bench-stiff-ode --stopping-criterion entropy
./build/benchmarks/bench-orient2d --stopping-criterion entropy
./build/benchmarks/bench-cccl-lib --stopping-criterion entropy
./build/benchmarks/bench-workloads --stopping-criterion entropy
./build/benchmarks/bench-cpu-native
sudo nvidia-smi -rgc
```
