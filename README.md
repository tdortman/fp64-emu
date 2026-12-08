# Non-matrix FP64 emulation on Blackwell (sm_120)

Consumer Blackwell GPUs throttle native IEEE-754 FP64 to 1:64 of FP32 throughput (roughly 2 `DFMA`/SM/clock on an RTX 5070 Ti). Existing high-speed FP64 emulators like Ozaki or IMMA GEMM assume matrix multiplication and break down on elementwise, stencil, particle, and filter kernels. Existing scalar emulators either drop to 48 bits of mantissa (`DF64`, double-float) or pay 72 FP32 instructions per FMA (`TF72`, triple-float), which runs slower than native FP64 on `sm_120`.

This repository implements header-only CUDA C++20 emulators (`include/fp64_emu/`) that deliver at least 53 bits of IEEE-754 FP64 precision on non-matrix workloads, along with an accuracy test suite and locked-clock NVBench benchmarks.

## Hardware measurements on RTX 5070 Ti (sm_120)

All measurements ran on an NVIDIA GeForce RTX 5070 Ti (70 SMs, 896 GB/s GDDR7) with graphics clocks locked to 2400 MHz (`nvidia-smi -lgc 2400,2400`).

`bench-arch` measures the actual pipe rates and overlap behaviour on `sm_120`:

| Pipe / instruction | Rate (Ginst/s) | Notes |
| --- | ---: | --- |
| `FFMA` (FP32) | 19,576 | 128 inst/SM/clk |
| `IMAD` / `IADD.64` / `SHF.R` / `DP4A` | 10,552 to 10,679 | 64 inst/SM/clk, shares issue port with `FFMA` |
| `IMAD.WIDE` (32x32->64) | 5,340 | 32 inst/SM/clk |
| `MUFU.RCP64H` / `MUFU.RSQ64H` | 2,665 | 16 inst/SM/clk, 20.0 bits accuracy, overlaps with `IMAD` |
| `DFMA` (native FP64) | 279.0 | 0.558 TFLOP/s, overlaps cleanly with `IMAD` and `FFMA` |
| `DDIV` / `DSQRT` (native FP64) | 37.3 / 32.5 | Software sequences on the FP64 pipe |
| `MMA.S8` (`m16n8k32`) | 340.3 TOP/s | Separate Tensor pipe, overlaps with `IMAD` and `DFMA` |

Two hardware facts drive the designs here. First, `IMAD` and `FFMA` share the unified SM datapath on `sm_120`, so mixing FP32 and INT32 adds no throughput, while INT32, native FP64, and Tensor Core `MMA.S8` run on independent pipes that overlap. Second, Blackwell executes `IADD.64` at full 64/SM/clk rate and `IMAD.WIDE.S32` at 32/SM/clk, making 64-bit integer mantissas cheaper than multi-float error-free transformations.

## Emulation methods

The library lives under `include/fp64_emu/`:

- `ufp64.cuh` (`uFP64`). Unpacked 62-bit signed integer mantissa with a separate 32-bit exponent (full 11-bit IEEE-754 exponent range, tested out to `10^+-200`). Division, `sqrt`, and `rsqrt` pack the top 24 bits of the normalized mantissa into an FP32 value, take a 23-bit `MUFU.RCP` or `MUFU.RSQ` seed, and run one cubic Halley step in Q2.61 fixed-point. This converges past 60 bits in a single iteration and reaches max 1 ULP error across all tested exponents.
- `bfp64.cuh` (`BFP64`). Warp-adaptive signed Q5.58 fixed-point with a warp-shared exponent. Additions map to single `IADD.64` instructions. Multiplications and MACs use a balanced signed radix-`2^32` split (`a0 in [-2^31, 2^31)`) and a split accumulator (`bfp64_split_acc`) that executes three `IMAD.WIDE.S32` per term and defers shifting and rounding to `finalize()`. Warps containing `NaN`, `Inf`, or large exponent spreads fall back to `uFP64` via `bfp64_warp_check`.
- `tc_fp64.cuh` (`TC-FP64`). Repurposes 5th-generation Tensor Core `mma.sync.aligned.m16n8k32.s8` for non-matrix kernels with shared weights (FIR filters, stencils, polynomials). Each signed Q1.54 value decomposes into 7 balanced signed `int8` limbs in two instructions (`(x + M) ^ M`), and the 8 upper product diagonals (`d in {5..12}`) map onto the `N = 8` columns of B. One warp MMA computes 16 independent 4-term FP64 dot products (64 FP64 FMAs) and reconstructs both rows in two XOR shuffles.
- `df64.cuh` and `tf72.cuh`. Double-float (48-bit mantissa, 8-bit exponent) and triple-float (72-bit mantissa, Kouya 2026 Algorithm 2) baselines for comparison. `DF64` does not meet 53-bit FP64 accuracy and is marked informational in tests and tables.

Because the INT32, Tensor Core, and native FP64 pipes run concurrently on `sm_120`, warp-specialized dual-pipe and tri-pipe kernels split warps inside each thread block across separate pipes to avoid tail-wave stragglers and register mixing.

## Verified accuracy

`tests/test_accuracy.cu` checks `tc_to_bal7` on the host, all scalar `uFP64` ops on 65,536 inputs (half in normal FP32 range, half spanning `2^-200` to `2^+200`), 16-term dot products (including `10^+-100` outlier warps), and every benchmarked workload kernel against `Native_FP64` or 80-bit `long double`:

| Test | Precision target | Measured error | Status |
| --- | --- | --- | --- |
| `uFP64` round-trip | exact | 0 ULP | PASS |
| `uFP64` `add` / `mul` / `div` / `sqrt` / `rsqrt` | <= 2 ULP | max 1 ULP (`<= 2.22e-16` rel) | PASS |
| `uFP64` `fma` | <= 2 `eps64` bw | max 2.000 `eps64`, mean 0.002 | PASS |
| `TF72` Kouya2026 (72-bit) | <= 2 ULP | 0 ULP | PASS |
| `DF64` Kouya2026 / Opt (48-bit baseline) | informational | max 21,244 ULP (`2.82e-12` rel) | non-FP64 |
| `BFP64` 16-term dot (`+10^+-100` outliers) | <= 2 `eps64` bw | max 1.759 `eps64`, mean 0.232 | PASS |
| `TC-FP64` 16-term dot (`MMA.S8`) | <= 2 `eps64` bw | max 1.550 `eps64`, mean 0.068 | PASS |
| `poly15` (`BFP64_PS`, `DualPipe`, `TC_FP64`) | vs `Native_FP64` | max `7.32e-16` to `1.10e-15` rel | PASS |
| `stencil27` (`BFP64`, `DualPipe`, `TC_FP64`) | vs `Native_FP64` | max `9.44e-16` to `1.67e-15` rel | PASS |
| `nbody` (`BFP64_Cubic`, `DualPipe`) vs `long double` | <= 64 `eps64` bw | max 26.5 to 29.5 `eps64` (native: 34.7) | PASS |
| `fir64` (`BFP64`, `TC_FP64`, `DualPipe`) | vs `Native_FP64` | max `7.77e-16` to `8.88e-16` rel | PASS |

In `nbody`, the BFP64 split accumulator produces lower backward error against 80-bit `long double` than hardware `Native_FP64` (26.5 `eps64` vs 34.7 `eps64`) because it eliminates intermediate rounding inside each 128-body tile.

## Benchmarks (locked 2400 MHz, NVBench)

### Micro-operation throughput (`bench-ops`)

Cold GPU times from NVBench with `--stopping-criterion entropy` (timing noise <= 1.4% on compute kernels). All kernels compile with zero register spills and zero stack frames.

| Op | Method | Mantissa | Throughput | Speedup vs native |
| --- | --- | --- | ---: | ---: |
| `add` | `Native_FP64` | 53-bit | 278.1 Gops/s | 1.00x |
| `add` | `TF72_72b` | 72-bit | 413.9 Gops/s | 1.49x |
| `add` | `uFP64_61b` | 61-bit | 631.2 Gops/s | 2.27x |
| `add` | `BFP64_58b` | 58-bit | 8.937 Tops/s | 32.14x |
| `mul` | `Native_FP64` | 53-bit | 278.3 Gops/s | 1.00x |
| `mul` | `TF72_72b` | 72-bit | 364.3 Gops/s | 1.31x |
| `mul` | `uFP64_DualPipe` | 61-bit | 873.5 Gops/s | 3.14x |
| `mul` | `BFP64_DualPipe` | 58-bit | 1.342 Tops/s | 4.82x |
| `fma` | `Native_FP64` | 53-bit | 278.3 GFMAs/s (0.557 TFLOP/s) | 1.00x |
| `fma` | `TF72_Kouya26_72b` | 72-bit | 257.6 GFMAs/s (0.515 TFLOP/s) | 0.93x |
| `fma` | `DF64_Opt_48b` (ref) | 48-bit | 1.141 TFMAs/s | 4.10x |
| `fma` | `BFP64_SplitAcc_58b` | 58-bit | 2.240 TFMAs/s (4.48 TFLOP/s) | 8.05x |
| `fma` | `BFP64_DualPipe` | 58-bit | 2.427 TFMAs/s (4.85 TFLOP/s) | 8.72x |
| `fma` | `TC_FP64_MMA_S8` | 54-bit | 2.548 TFMAs/s (5.10 TFLOP/s) | 9.16x |
| `fma` | `TriPipe_TC_BFP_Native` | >=54-bit | 3.499 TFMAs/s (7.00 TFLOP/s) | 12.57x |
| `div` | `Native_FP64` | 53-bit | 37.33 Gops/s | 1.00x |
| `div` | `uFP64_Cubic_60b` | 60-bit | 193.9 Gops/s | 5.19x |
| `div` | `uFP64_DualPipe` | 60-bit | 206.3 Gops/s | 5.53x |
| `sqrt` | `Native_FP64` | 53-bit | 37.18 Gops/s | 1.00x |
| `sqrt` | `uFP64_Cubic_60b` | 60-bit | 196.5 Gops/s | 5.29x |
| `rsqrt` | `Native_FP64` | 53-bit | 47.46 Gops/s | 1.00x |
| `rsqrt` | `uFP64_Cubic_60b` | 60-bit | 261.5 Gops/s | 5.51x |

### End-to-end non-matrix workloads (`bench-workloads`)

Four non-matrix workloads with verified true FP64 outputs:

1. `poly15`. Degree-15 `exp(x)` polynomial evaluated 32 times across `2^20` elements (503.3M FP64 FMAs).
2. `stencil27`. 2.5D Z-streaming 27-point 3D stencil on a `258^3` grid (453.0M FP64 FMAs).
3. `nbody`. All-pairs gravitational force on 16,384 bodies (268.4M interactions).
4. `fir64`. 64-tap 1D FIR convolution across `2^24` outputs (1.074B FP64 FMAs).

| Workload | Method | Cold GPU | Throughput | Speedup vs native |
| --- | --- | ---: | ---: | ---: |
| `poly15` | `Native_FP64` | 2.023 ms | 248.8 GFMAs/s | 1.00x |
| `poly15` | `TF72_Kouya26_72b` | 2.280 ms | 220.8 GFMAs/s | 0.89x |
| `poly15` | `DF64_Opt_48b` (48-bit ref) | 1.285 ms | 391.7 GFMAs/s | 1.57x |
| `poly15` | `BFP64_PS_58b` | 420.1 us | 1.198 TFMAs/s | 4.82x |
| `poly15` | `BFP64_DualPipe` | 363.1 us | 1.386 TFMAs/s (2.77 TFLOP/s) | 5.57x |
| `stencil27` | `Native_FP64_ZStream` | 1.634 ms | 277.2 GFMAs/s (166 GB/s) | 1.00x |
| `stencil27` | `TC_FP64_ZStream` | 624.7 us | 725.1 GFMAs/s (435 GB/s) | 2.62x |
| `stencil27` | `BFP64_ZStream_58b` | 485.2 us | 933.6 GFMAs/s (560 GB/s) | 3.37x |
| `stencil27` | `BFP64_DualPipe` | 483.5 us | 936.8 GFMAs/s (562 GB/s, 63% BW) | 3.38x |
| `nbody` | `Native_FP64_Tiled` | 16.780 ms | 16.00 Gpairs/s | 1.00x |
| `nbody` | `DF64_Opt_48b_Tiled` (48-bit ref) | 2.962 ms | 90.64 Gpairs/s | 5.67x |
| `nbody` | `BFP64_Cubic_58b` | 4.968 ms | 54.03 Gpairs/s | 3.38x |
| `nbody` | `BFP64_DualPipe` | 3.950 ms | 67.96 Gpairs/s | 4.25x |
| `fir64` | `Native_FP64` | 3.817 ms | 281.3 GFMAs/s (70 GB/s) | 1.00x |
| `fir64` | `TF72_Kouya26_72b` | 50.747 ms | 21.16 GFMAs/s | 0.08x |
| `fir64` | `BFP64_58b` | 726.0 us | 1.479 TFMAs/s (370 GB/s) | 5.26x |
| `fir64` | `DualPipe_TC_BFP` | 613.2 us | 1.751 TFMAs/s (438 GB/s) | 6.22x |
| `fir64` | `TC_FP64_MMA_S8` | 544.8 us | 1.971 TFMAs/s (3.94 TFLOP/s, 493 GB/s) | 7.01x |

Two details stand out in the workload numbers. First, `stencil27` saturates GDDR7 bandwidth at 562 GB/s (63% of theoretical peak), so emulation removes the FP64 compute bottleneck completely. Second, `fir64` with `TC_FP64_MMA_S8` reaches 3.94 TFLOP/s (4.00 TFLOP/s batched) by splitting tap blocks into even and odd passes over a 16-register sliding window (0.94 `LDS.U32` loads per `IMMA`) and distributing output conversion across all 4 lanes of every quad.

## Building and running

The Nix flake provides CUDA 13.5, Meson, Ninja, `clang-tidy`, and `clang-format`. CCCL and NVBench are fetched as Meson subprojects.

```bash
nix develop

meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build -v
```

To reproduce the locked-clock benchmarks:

```bash
pkexec nvidia-smi -lgc 2400,2400

./build/benchmarks/bench-arch
./build/benchmarks/bench-ops --stopping-criterion entropy
./build/benchmarks/bench-workloads --stopping-criterion entropy

pkexec nvidia-smi -rgc
```

To run `clang-tidy` with warnings as errors:

```bash
CUDA_PATH=$(dirname $(dirname $(which nvcc)))
NVB_INC=$(dirname $(dirname $(find build -name config.cuh | head -n1)))
clang-tidy \
  --warnings-as-errors='*' \
  --header-filter='^(include/fp64_emu|benchmarks|tests)/' \
  tests/test_accuracy.cu benchmarks/bench_arch.cu \
  benchmarks/bench_ops.cu benchmarks/bench_workloads.cu \
  -- \
  -xcuda -std=c++20 --cuda-gpu-arch=sm_120 --cuda-path="$CUDA_PATH" \
  --cuda-device-only \
  -Iinclude -Ibenchmarks \
  -isystem subprojects/cccl/libcudacxx/include \
  -isystem subprojects/cccl/cub -isystem subprojects/cccl/thrust \
  -isystem subprojects/nvbench -isystem "$NVB_INC" \
  -D__CUDACC_EXTENDED_LAMBDA__
```

## Layout

- `include/fp64_emu/`: header-only emulators (`ufp64.cuh`, `bfp64.cuh`, `tc_fp64.cuh`, `df64.cuh`, `tf72.cuh`).
- `benchmarks/`: architecture probe (`bench_arch.cu`), micro-op benchmarks (`bench_ops.cu`), shared workload kernels (`workload_kernels.cuh`), and workload benchmarks (`bench_workloads.cu`).
- `tests/`: scalar, dot-product, and end-to-end workload accuracy tests (`test_accuracy.cu`).
- `subprojects/`: Meson wrap files and patches for CCCL, NVBench, and `nlohmann_json`.
