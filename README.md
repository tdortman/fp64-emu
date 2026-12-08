# Non-matrix FP64 emulation on Blackwell

Header-only CUDA C++20 emulators under `include/fp64_emu/` that keep at least 53 bits of IEEE-754 FP64 precision on non-matrix workloads for NVIDIA `sm_120` GPUs, where hardware `double` runs at 1:64 rate.

## Emulators

- `include/fp64_emu/ufp64.cuh`: `uFP64` stores a 62-bit signed integer mantissa and 32-bit exponent across the full IEEE-754 range, with `Inf`, `NaN`, and round-to-nearest-even subnormal support, canonical unsigned zero, and a 20-bit `MUFU` seed plus one cubic Halley step for `div`, `sqrt`, and `rsqrt`.
- `include/fp64_emu/bfp64.cuh`: `BFP64` uses warp-shared Q5.58 fixed-point with `IADD.64` adds and 3-`IMAD.WIDE` split accumulators, packs round-to-nearest-even subnormals, and falls back to `uFP64` on `NaN`, `Inf`, subnormal inputs, or wide exponent spreads.
- `include/fp64_emu/tc_fp64.cuh`: `TC-FP64` splits Q1.54 operands into 7 balanced `int8` limbs for Toeplitz `mma.sync.aligned.m16n8k32.s8` on shared-weight workloads such as FIR filters.
- `include/fp64_emu/ozaki2_fp64.cuh`: `Ozaki2` reduces balanced base-256 limbs across 15 coprime moduli up to 256 via `DP4A`, runs dense `mma.sync.aligned.m16n8k32.s8` per modulus, and folds residues onto the FP32 pipe in 6 exact radix-2^15 signed lanes for 90-bit CRT reconstruction.

Dual-pipe workload kernels assign a fraction of warps per block to hardware `double` alongside `BFP64` or `TC-FP64`, since native FP64 runs on an independent pipe on `sm_120`.

## Benchmarks

Measured on an RTX 5070 Ti locked to 2400 MHz with CUDA 13.5, NVBench Cold GPU times. Every kernel compiles with zero register spills. All 28 GoogleTest cases pass across `tests/test_accuracy.cu`, `tests/test_edge_cases.cu`, and `tests/test_cccl_vectors.cu`. Those suites test power-of-two boundaries, subnormals, IEEE special-value matrices, 8,192 raw 64-bit bit-pattern fuzz triples, Gauss-Legendre Pi, and adversarial Barrett, CRT, N-body, and FIR inputs.

The CCCL column uses NVIDIA CCCL's fastest 53-bit-capable emulator, `cuda::experimental::fp64emu_unpacked_mid` from `<cuda/fpemu>`. Its `mad` variant is listed for `fma` because CCCL's strict `fma` runs at 109.4 GFMAs/s. `fp64emu_unpacked_mid` drops full IEEE `Inf`, `NaN`, and subnormal handling. CCCL's full-IEEE `fp64emu_unpacked_high` runs slower on every op: 300.9 Gops/s `add`, 454.0 Gops/s `mul`, 109.4 GFMAs/s `fma`, 82.5 Gops/s `div`, 92.0 Gops/s `sqrt`, and 44.4 Gops/s `rsqrt`.

### Micro-operations

| Op      |   Native FP64 |        CCCL `fp64emu` |          Pure emulation | vs Native | vs CCCL |
| ------- | ------------: | --------------------: | ----------------------: | --------: | ------: |
| `add`   |  278.2 Gops/s |          428.9 Gops/s |    773.8 Gops/s `uFP64` |     2.78x |   1.80x |
| `add`   |  278.2 Gops/s |          428.9 Gops/s |    8.940 Tops/s `BFP64` |    32.14x |  20.84x |
| `mul`   |  278.5 Gops/s |          832.3 Gops/s |    607.4 Gops/s `uFP64` |     2.18x |   0.73x |
| `mul`   |  278.5 Gops/s |          832.3 Gops/s |    1.084 Tops/s `BFP64` |     3.89x |   1.30x |
| `fma`   | 278.4 GFMAs/s |   295.1 GFMAs/s `mad` |   313.8 GFMAs/s `uFP64` |     1.13x |   1.06x |
| `fma`   | 278.4 GFMAs/s |   295.1 GFMAs/s `mad` |   2.240 TFMAs/s `BFP64` |     8.05x |   7.59x |
| `fma`   | 278.4 GFMAs/s |   295.1 GFMAs/s `mad` | 2.549 TFMAs/s `TC-FP64` |     9.16x |   8.64x |
| `fma`   | 278.4 GFMAs/s |   295.1 GFMAs/s `mad` |  10.10 TFMAs/s `Ozaki2` |    36.29x |  34.24x |
| `div`   |  37.32 Gops/s |          92.67 Gops/s |    231.2 Gops/s `uFP64` |     6.20x |   2.50x |
| `sqrt`  |  37.18 Gops/s |          100.3 Gops/s |    249.3 Gops/s `uFP64` |     6.71x |   2.49x |
| `rsqrt` |  47.47 Gops/s | 51.57 Gops/s `1/sqrt` |    293.8 Gops/s `uFP64` |     6.19x |   5.70x |

`Ozaki2` reaches 88.6% of the RTX 5070 Ti INT8 Tensor Core ceiling divided by 15 moduli at 2385 MHz when inner-dimension accumulation amortizes CRT folding across 1,024 FMAs.

### Workloads

| Workload    | Native FP64 | CCCL `fp64emu` |            Pure emulation |               Dual-pipe | vs Native | vs CCCL |
| ----------- | ----------: | -------------: | ------------------------: | ----------------------: | --------: | ------: |
| `poly15`    |    2.023 ms |       2.192 ms |   387.6 us `BFP64`, 5.22x |  339.8 us, 2.96 TFLOP/s |     5.95x |   6.45x |
| `stencil27` |    1.644 ms |       1.852 ms |   406.2 us `BFP64`, 4.05x |      413.8 us, 656 GB/s |     4.05x |   4.56x |
| `nbody`     |   16.778 ms |      22.701 ms |   2.917 ms `BFP64`, 5.75x | 2.815 ms, 95.4 Gpairs/s |     5.96x |   8.06x |
| `fir64`     |    3.817 ms |       4.116 ms | 506.4 us `TC-FP64`, 7.54x |  493.3 us, 4.35 TFLOP/s |     7.74x |   8.34x |

CCCL `fp64emu_unpacked_mid` trails native 1:64 FP64 on all four workloads because scalar per-element unpacking and normalization cannot amortize across warp-shared exponents or Tensor Core tiles. On `fir64`, `Ozaki2` runs in 530.1 us, 7.20x native and 7.76x CCCL, behind Toeplitz `TC-FP64` at 506.4 us because `K = 64` taps does not fully amortize 15-modulus input conversion.

`stencil27` reaches 685 GB/s batched on `BFP64`, which is 76.5% of theoretical GDDR7 bandwidth and 90.4% of raw `cudaMemcpy` D2D on this card. `nbody` `BFP64` runs faster than 48-bit `DF64` at 2.962 ms and CCCL 48-bit `fp32mp2_mid` at 3.799 ms while holding 28.6 `eps64` backward error against 80-bit `long double`, lower than native FP64 at 34.7 `eps64`.

## Build and run

Requires Nix with flakes. The dev shell provides CUDA 13.5, Meson, Ninja, `clang-tidy`, and `clang-format`. Meson fetches CCCL, NVBench, `nlohmann_json`, and GoogleTest via wraps under `subprojects/`.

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
