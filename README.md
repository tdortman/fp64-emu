# Non-matrix FP64 emulation on Blackwell

Header-only CUDA C++20 emulators under `include/fp64_emu/` that keep at least 53 bits of IEEE-754 FP64 precision on non-matrix workloads for NVIDIA `sm_120` GPUs, where hardware `double` runs at 1:64 rate.

## Emulators

- `include/fp64_emu/ufp64.cuh`: `uFP64` stores a 62-bit signed integer mantissa and 32-bit exponent across the full IEEE-754 range, with a 23-bit `MUFU` seed plus one cubic Halley step for `div`, `sqrt`, and `rsqrt`.
- `include/fp64_emu/bfp64.cuh`: `BFP64` uses warp-shared Q5.58 fixed-point with `IADD.64` adds and 3-`IMAD.WIDE` split accumulators, and falls back to `uFP64` on `NaN`, `Inf`, or wide exponent spreads.
- `include/fp64_emu/tc_fp64.cuh`: `TC-FP64` splits Q1.54 operands into 7 balanced `int8` limbs for `mma.sync.aligned.m16n8k32.s8` on shared-weight workloads such as FIR filters.

Dual-pipe workload kernels assign a fraction of warps per block to hardware `double` alongside `BFP64` or `TC-FP64`, since native FP64 runs on an independent pipe on `sm_120`.

## Benchmarks

Measured on an RTX 5070 Ti locked to 2400 MHz with CUDA 13.5, NVBench Cold GPU times. Every kernel compiles with zero register spills and passes `tests/test_accuracy.cu` with zero failures.

### Micro-operations

| Op      | Native FP64   | Pure emulation           | Speedup |
| ------- | ------------: | -----------------------: | ------: |
| `add`   | 278.5 Gops/s  | 838.4 Gops/s `uFP64`     |   3.01x |
| `add`   | 278.5 Gops/s  | 8.941 Tops/s `BFP64`     |  32.11x |
| `mul`   | 278.3 Gops/s  | 747.7 Gops/s `uFP64`     |   2.69x |
| `mul`   | 278.3 Gops/s  | 1.084 Tops/s `BFP64`     |   3.89x |
| `fma`   | 278.4 GFMAs/s | 401.0 GFMAs/s `uFP64`    |   1.44x |
| `fma`   | 278.4 GFMAs/s | 2.550 TFMAs/s `TC-FP64`  |   9.16x |
| `div`   | 37.32 Gops/s  | 272.9 Gops/s `uFP64`     |   7.31x |
| `sqrt`  | 37.18 Gops/s  | 221.4 Gops/s `uFP64`     |   5.95x |
| `rsqrt` | 47.47 Gops/s  | 303.8 Gops/s `uFP64`     |   6.40x |

### Workloads

| Workload    | Native FP64 | Pure emulation           | Dual-pipe               | Peak speedup |
| ----------- | ----------: | -----------------------: | ----------------------: | -----------: |
| `poly15`    |    2.023 ms | 403.7 us `BFP64`, 5.01x  | 347.6 us, 2.90 TFLOP/s  |        5.82x |
| `stencil27` |    1.644 ms | 416.6 us `BFP64`, 3.95x  | 415.1 us, 654 GB/s      |        3.96x |
| `nbody`     |   16.778 ms | 3.156 ms `BFP64`, 5.32x  | 2.990 ms, 89.8 Gpairs/s |        5.61x |
| `fir64`     |    3.817 ms | 506.2 us `TC-FP64`, 7.54x | 493.4 us, 4.35 TFLOP/s  |        7.74x |

`stencil27` reaches 678 GB/s batched on `BFP64`, or 75.6% of peak GDDR7 bandwidth. `nbody` `BFP64` achieves 29.9 `eps64` backward error against 80-bit `long double`, lower than native FP64 at 34.7 `eps64`.

## Build and run

Requires Nix with flakes. The dev shell provides CUDA 13.5, Meson, Ninja, `clang-tidy`, and `clang-format`.

```bash
nix develop
meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build -v
```

Run benchmarks with locked clocks:

```bash
nvidia-smi -lgc 2400,2400
./build/benchmarks/bench-arch
./build/benchmarks/bench-ops --stopping-criterion entropy
./build/benchmarks/bench-workloads --stopping-criterion entropy
nvidia-smi -rgc
```
