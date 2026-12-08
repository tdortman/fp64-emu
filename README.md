# Non-matrix FP64 emulation on Blackwell

Consumer Blackwell GPUs throttle native IEEE-754 FP64 to 0.56 TFLOP/s on a card that ships with 896 GB/s of GDDR7 and 340 TOP/s of INT8 Tensor Cores. Matrix-multiply emulators based on Ozaki splitting solve GEMM, yet they do nothing for stencils, FIR filters, polynomials, or N-body kernels. Existing scalar alternatives fare no better on `sm_120`. Double-float `DF64` drops to 48 bits of mantissa and misses true FP64 by over 21,000 ULP. Triple-float `TF72` reaches 72 bits, yet its 72 FP32 instructions per FMA run slower than hardware `double` and collapse to 0.08x on `fir64` under register pressure.

This repository contains header-only CUDA C++20 emulators under `include/fp64_emu/` that hold at least 53 bits of IEEE-754 precision on non-matrix workloads, plus an accuracy test suite and locked-clock NVBench benchmarks on an RTX 5070 Ti.

## How the emulators work

`uFP64` in `include/fp64_emu/ufp64.cuh` is the general-purpose scalar fallback. It stores a signed 62-bit integer mantissa alongside a 32-bit exponent, so it keeps the full 11-bit IEEE-754 exponent range and passes tests out to `10^+-200`. Division, `sqrt`, and `rsqrt` pack the top 24 bits of the normalised mantissa into an FP32 value, query the 23-bit hardware `MUFU.RCP` or `MUFU.RSQ` unit, and run one cubic Halley step in Q2.61 fixed-point. That single iteration reaches 60-bit precision, stays within 1 ULP across all tested exponents, and runs 5.57x to 5.99x faster than native `DDIV` and `DSQRT`.

`BFP64` in `include/fp64_emu/bfp64.cuh` is warp-adaptive signed Q5.58 fixed-point with one exponent per warp. Additions compile to a single `IADD.64` instruction at 8.92 Tops/s. Multiplications and fused multiply-adds split operands into balanced signed radix-`2^32` halves and feed `bfp64_split_acc`, which executes three `IMAD.WIDE.S32` instructions per term and defers shifting and rounding to `finalize()`. When a warp hits `NaN`, `Inf`, or a wide exponent spread, `bfp64_warp_check` routes that warp to `uFP64`. `BFP64` is the workhorse here for `poly15`, `stencil27`, and `nbody`.

`TC-FP64` in `include/fp64_emu/tc_fp64.cuh` bends 5th-generation Tensor Core `mma.sync.aligned.m16n8k32.s8` into non-matrix kernels with shared weights. Each signed Q1.54 operand decomposes into 7 balanced signed `int8` limbs in two instructions, `(x + M) ^ M`, and the 8 upper product diagonals map onto the 8 columns of B. One warp MMA evaluates 16 independent 4-term FP64 dot products, or 64 FP64 FMAs per instruction. `tc_finalize_quad4` then reduce-scatters four tiles across each 4-lane quad in 6 64-bit shuffles instead of 16. This pays off on `fir64`, where pure Tensor Core execution reaches 4.23 TFLOP/s. On `poly15` and `stencil27`, the packing cost eats the Tensor Core advantage and `BFP64` stays ahead.

On top of the pure emulators, the workload suite includes warp-specialised dual-pipe kernels that assign a small fraction of warps inside each thread block to hardware `double` while the rest run `BFP64` or `TC-FP64`. Native FP64 runs on its own pipe, so those extra warps harvest the 0.56 TFLOP/s hardware unit for free without mixing registers or leaving tail waves behind. Every kernel compiles with zero register spills and zero local stack frames, and pure-emulation and dual-pipe numbers appear separately in every table below.

## What Nsight Compute turned up on sm_120

Running Nsight Compute on `sm_120` exposed four hardware quirks that cost tens of percent when ignored.

`IMAD`, `IADD.64`, `SHF.R`, and `FFMA` share one physical datapath on Blackwell. Mixing FP32 and INT32 instructions adds zero throughput. Worse, co-scheduling `IMMA.S8` and `IMAD.WIDE` in the same CTA on `fir64` caused pipe contention and lost to pure `TC-FP64`. Dropping `BFP64` from that hybrid and running 12 Tensor Core warps alongside 4 native FP64 warps let both pipes sustain 66% to 74% utilisation concurrently and pushed `fir64` to 493 us batched, or 7.74x native.

Casting `int64_t` to `float` via `__ll2float_rn` lowers to `I2F.S64`, which executes on the throttled 1:64 FP64 pipe. That one instruction silently burned 16.1% of the FP64 pipe inside the pure-integer `nbody` kernel. Replacing it with `__clz` and integer bit-packing dropped FP64 pipe activity in `BFP64_Cubic_58b` to 0.00% and helped cut `nbody` from 4.97 ms to 3.63 ms.

Native FP64 throughput divides across the 4 SM sub-partitions. On a 70-SM GPU, an even warp count like 6 warps per block starves half the sub-partitions, and flipping warp roles by `blockIdx.x & 1` fails to fix it because 70 is even. Using a warp count coprime to 4 solves this automatically. `nbody` uses 5 warps per block and `poly15` uses 11, so consecutive CTAs rotate across all four sub-partitions. Decoupling the native warp in `nbody` from the shared-memory tile barrier via `bar.sync 1, 128` then removed barrier stalls on the native warp and halved shared memory from 8 KB to 4 KB.

Instruction count and shared-memory layout dominate once the big stalls disappear. Replacing 64-bit branchless `abs` with a single 32-bit `IABS` on `s >> 32` sped up `uFP64` `add` by 21% and `div` by 10.5%. Widening `stencil27` tiles to 64 cells across with a 4-plane circular buffer and 128-bit `LDS.128` loads cut shared-memory bank conflicts from 23.9M to 402K and lifted `stencil27` from 562 GB/s to 675 GB/s batched, or 75.3% of peak GDDR7 bandwidth.

## Measurements on RTX 5070 Ti

All runs used an NVIDIA GeForce RTX 5070 Ti with 70 SMs, 896 GB/s GDDR7, CUDA 13.5, and graphics clocks locked via `nvidia-smi -lgc 2400,2400`.

### Hardware pipe rates from `bench-arch`

| Pipe or instruction                 |                    Rate | Notes                                            |
| ----------------------------------- | ----------------------: | ------------------------------------------------ |
| `FFMA`                              |          19,533 Ginst/s | FP32 FMA                                         |
| `IADD3`, `LOP3`, `SHF.R`, `DP4A`    |          10,676 Ginst/s | 64/SM/clk, shares datapath with `FFMA`           |
| `IMAD` / `IADD.64`                  | 10,667 / 10,551 Ginst/s | Full-rate 64-bit integer addition                |
| `IMAD.WIDE`                         |           5,340 Ginst/s | 32x32 to 64-bit multiply-add, 32/SM/clk          |
| `FLO`, `MUFU.RCP64H`, `MUFU.RSQ64H` |           2,666 Ginst/s | 16/SM/clk, `RCP64H` and `RSQ64H` give 20.0 bits  |
| `DFMA`                              |           279.0 Ginst/s | 0.558 TFLOP/s native FP64, overlaps with `IMAD`  |
| `DDIV` / `DSQRT`                    |     37.4 / 32.5 Ginst/s | Native FP64 software sequences                   |
| `MMA.S8` `m16n8k32`                 |             340.5 TOP/s | Separate Tensor pipe, overlaps cleanly with FP64 |

### Scalar and micro-op throughput from `bench-ops`

Cold GPU times from NVBench with `--stopping-criterion entropy`. `DF64` entries have only 48 bits of mantissa and sit in the table as non-FP64 references.

| Op      | Method                  | Mantissa | Throughput                   | Speedup vs native |
| ------- | ----------------------- | -------- | ---------------------------: | ----------------: |
| `add`   | `Native_FP64`           | 53-bit   | 278.4 Gops/s                 | 1.00x             |
| `add`   | `TF72_72b`              | 72-bit   | 413.1 Gops/s                 | 1.48x             |
| `add`   | `uFP64_61b`             | 61-bit   | 764.1 Gops/s                 | 2.74x             |
| `add`   | `BFP64_58b`             | 58-bit   | 8.924 Tops/s                 | 32.06x            |
| `mul`   | `Native_FP64`           | 53-bit   | 278.4 Gops/s                 | 1.00x             |
| `mul`   | `TF72_72b`              | 72-bit   | 364.4 Gops/s                 | 1.31x             |
| `mul`   | `uFP64_61b`             | 61-bit   | 747.4 Gops/s                 | 2.68x             |
| `mul`   | `uFP64_DualPipe`        | 61-bit   | 940.1 Gops/s                 | 3.38x             |
| `mul`   | `BFP64_58b`             | 58-bit   | 1.079 Tops/s                 | 3.88x             |
| `mul`   | `BFP64_DualPipe`        | 58-bit   | 1.343 Tops/s                 | 4.82x             |
| `fma`   | `Native_FP64`           | 53-bit   | 278.4 GFMAs/s, 0.56 TFLOP/s  | 1.00x             |
| `fma`   | `TF72_Kouya26_72b`      | 72-bit   | 257.5 GFMAs/s, 0.52 TFLOP/s  | 0.93x             |
| `fma`   | `DF64_Opt_48b` ref      | 48-bit   | 1.141 TFMAs/s                | 4.10x             |
| `fma`   | `uFP64_61b`             | 61-bit   | 386.9 GFMAs/s, 0.77 TFLOP/s  | 1.39x             |
| `fma`   | `BFP64_SplitAcc_58b`    | 58-bit   | 2.240 TFMAs/s, 4.48 TFLOP/s  | 8.05x             |
| `fma`   | `BFP64_DualPipe`        | 58-bit   | 2.426 TFMAs/s, 4.85 TFLOP/s  | 8.72x             |
| `fma`   | `TC_FP64_MMA_S8`        | 54-bit   | 2.547 TFMAs/s, 5.09 TFLOP/s  | 9.15x             |
| `fma`   | `TriPipe_TC_BFP_Native` | >=54-bit | 3.499 TFMAs/s, 7.00 TFLOP/s  | 12.57x            |
| `div`   | `Native_FP64`           | 53-bit   | 37.32 Gops/s                 | 1.00x             |
| `div`   | `uFP64_Cubic_60b`       | 60-bit   | 214.1 Gops/s                 | 5.74x             |
| `sqrt`  | `Native_FP64`           | 53-bit   | 37.18 Gops/s                 | 1.00x             |
| `sqrt`  | `uFP64_Cubic_60b`       | 60-bit   | 207.0 Gops/s                 | 5.57x             |
| `rsqrt` | `Native_FP64`           | 53-bit   | 47.47 Gops/s                 | 1.00x             |
| `rsqrt` | `uFP64_Cubic_60b`       | 60-bit   | 284.3 Gops/s                 | 5.99x             |

### End-to-end workloads from `bench-workloads`

Four workloads exercise memory traffic, shared memory, and register pressure:

1. `poly15` evaluates a degree-15 `exp(x)` polynomial 32 times across `2^20` elements, 503.3M FP64 FMAs.
2. `stencil27` runs a 2.5D Z-streaming 27-point 3D stencil on a `258^3` grid, 453.0M FP64 FMAs.
3. `nbody` computes all-pairs gravity for 16,384 bodies, 268.4M interactions with `rsqrt`.
4. `fir64` runs a 64-tap 1D FIR filter across `2^24` outputs, 1.074B FP64 FMAs.

| Workload    | Method                   | Cold GPU  | Batch GPU | Throughput                         | Speedup |
| ----------- | ------------------------ | --------: | --------: | ---------------------------------: | ------: |
| `poly15`    | `Native_FP64`            | 2.023 ms  | 2.020 ms  | 248.8 GFMAs/s                      | 1.00x   |
| `poly15`    | `TF72_Kouya26_72b`       | 2.280 ms  | 2.277 ms  | 220.7 GFMAs/s                      | 0.89x   |
| `poly15`    | `DF64_Opt_48b` ref       | 1.284 ms  | 1.282 ms  | 391.9 GFMAs/s                      | 1.58x   |
| `poly15`    | `TC_FP64_32lane`         | 1.243 ms  | 1.237 ms  | 404.9 GFMAs/s                      | 1.63x   |
| `poly15`    | `BFP64_PS_58b`           | 420.1 us  | 416.3 us  | 1.198 TFMAs/s, 2.40 TFLOP/s        | 4.82x   |
| `poly15`    | `BFP64_DualPipe`         | 362.6 us  | 358.0 us  | 1.388 TFMAs/s, 2.78 TFLOP/s        | 5.58x   |
| `stencil27` | `Native_FP64_ZStream`    | 1.644 ms  | 1.641 ms  | 275.6 GFMAs/s, 165 GB/s            | 1.00x   |
| `stencil27` | `TC_FP64_ZStream`        | 630.1 us  | 624.6 us  | 719.0 GFMAs/s, 431 GB/s            | 2.61x   |
| `stencil27` | `BFP64_ZStream_58b`      | 422.9 us  | 412.6 us  | 1.071 TFMAs/s, 642 GB/s            | 3.89x   |
| `stencil27` | `BFP64_DualPipe`         | 414.9 us  | 402.4 us  | 1.092 TFMAs/s, 655 GB/s            | 3.96x   |
| `nbody`     | `Native_FP64_Tiled`      | 16.779 ms | 16.776 ms | 16.00 Gpairs/s                     | 1.00x   |
| `nbody`     | `DF64_Opt_48b_Tiled` ref | 2.961 ms  | 2.958 ms  | 90.66 Gpairs/s                     | 5.67x   |
| `nbody`     | `BFP64_Cubic_58b`        | 3.634 ms  | 3.632 ms  | 73.87 Gpairs/s                     | 4.62x   |
| `nbody`     | `BFP64_DualPipe`         | 3.227 ms  | 3.224 ms  | 83.18 Gpairs/s                     | 5.20x   |
| `fir64`     | `Native_FP64`            | 3.817 ms  | 3.813 ms  | 281.3 GFMAs/s, 70 GB/s             | 1.00x   |
| `fir64`     | `TF72_Kouya26_72b`       | 50.749 ms | 50.746 ms | 21.16 GFMAs/s, 5.3 GB/s            | 0.08x   |
| `fir64`     | `BFP64_58b`              | 726.2 us  | 720.2 us  | 1.479 TFMAs/s, 370 GB/s            | 5.26x   |
| `fir64`     | `TC_FP64_MMA_S8`         | 507.9 us  | 503.4 us  | 2.114 TFMAs/s, 4.23 TFLOP/s        | 7.51x   |
| `fir64`     | `DualPipe_TC_Nat`        | 495.5 us  | 493.0 us  | 2.167 TFMAs/s, 4.33 TFLOP/s        | 7.70x   |

Speedup and throughput columns use Cold GPU time. On batched launches, `poly15` `BFP64_DualPipe` reaches 2.81 TFLOP/s, `stencil27` `BFP64_DualPipe` hits 675 GB/s and 4.08x native, and `fir64` `DualPipe_TC_Nat` reaches 4.36 TFLOP/s and 545 GB/s.

`poly15` `BFP64_PS_58b` sits at 97.2% of the theoretical `Shared FMA Heavy` pipe limit for its instruction mix, and `BFP64_DualPipe` reaches 96.6% of the combined integer and FP64 ceiling. `nbody` `BFP64_DualPipe` hits 83.2 Gpairs/s, reaching 92.6% of the sum of solo `BFP64_Cubic_58b` and solo `Native_FP64_Tiled`.

### Verified accuracy from `test-accuracy`

`tests/test_accuracy.cu` checks `tc_to_bal7` on the host, all scalar `uFP64` ops on 65,536 inputs spanning `2^-200` to `2^+200`, 16-term dot products including `10^+-100` outlier warps, and every workload kernel against `Native_FP64` or 80-bit `long double`.

| Test                                             | Target           | Measured error                     | Status   |
| ------------------------------------------------ | ---------------- | ---------------------------------- | -------- |
| `uFP64` round-trip                               | exact            | 0 ULP                              | PASS     |
| `uFP64` `add`, `mul`, `div`, `sqrt`, `rsqrt`     | <= 2 ULP         | max 1 ULP, <= 2.22e-16 rel         | PASS     |
| `uFP64` `fma`                                    | <= 2 `eps64` bw  | max 2.000 `eps64`, mean 0.002      | PASS     |
| `TF72` Kouya2026                                 | <= 2 ULP         | 0 ULP                              | PASS     |
| `DF64` Kouya2026 and Opt                         | informational    | max 21,244 ULP, 2.82e-12 rel       | non-FP64 |
| `BFP64` 16-term dot with `10^+-100` outliers     | <= 2 `eps64` bw  | max 1.759 `eps64`, mean 0.232      | PASS     |
| `TC-FP64` 16-term dot                            | <= 2 `eps64` bw  | max 1.550 `eps64`, mean 0.068      | PASS     |
| `poly15` `BFP64_PS`, `DualPipe`, `TC_FP64`       | vs `Native_FP64` | max 7.15e-16 to 1.10e-15 rel       | PASS     |
| `stencil27` `BFP64`, `DualPipe`, `TC_FP64`       | vs `Native_FP64` | max 9.44e-16 to 1.67e-15 rel       | PASS     |
| `nbody` `BFP64_Cubic`, `DualPipe` vs long double | <= 64 `eps64` bw | max 26.5 to 30.2 `eps64`           | PASS     |
| `fir64` `BFP64`, `TC_FP64`, `DualPipe`           | vs `Native_FP64` | max 7.77e-16 to 8.88e-16 rel       | PASS     |

In `nbody`, both `BFP64_Cubic_58b` at 30.2 `eps64` and `BFP64_DualPipe` at 26.5 `eps64` beat hardware `Native_FP64` at 34.7 `eps64` against 80-bit `long double` because the split accumulator avoids intermediate rounding inside each 128-body tile.

## Build and run

The Nix flake ships CUDA 13.5, Meson, Ninja, `clang-tidy`, and `clang-format`. Meson pulls CCCL, NVBench, and `nlohmann_json` as subprojects.

```bash
nix develop

meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build -v
```

Lock graphics clocks before running benchmarks so boost drift does not skew ratios:

```bash
nvidia-smi -lgc 2400,2400

./build/benchmarks/bench-arch
./build/benchmarks/bench-ops --stopping-criterion entropy
./build/benchmarks/bench-workloads --stopping-criterion entropy

nvidia-smi -rgc
```

## Layout

- `include/fp64_emu/` contains the header-only emulators `ufp64.cuh`, `bfp64.cuh`, `tc_fp64.cuh`, `df64.cuh`, and `tf72.cuh`.
- `benchmarks/` provides the pipe probe `bench_arch.cu`, micro-op benchmarks `bench_ops.cu`, workload kernels `workload_kernels.cuh`, and workload runner `bench_workloads.cu`.
- `tests/` runs `test_accuracy.cu` across scalar ops, dot products, and all workload kernels.
- `subprojects/` carries Meson wrap files and patches for CCCL, NVBench, and `nlohmann_json`.
