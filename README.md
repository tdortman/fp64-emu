# Non-matrix FP64 emulation on Blackwell

Header-only CUDA C++20 emulators under `include/fp64_emu/` that keep at least 53 bits of IEEE-754 FP64 precision on non-matrix workloads for NVIDIA `sm_120` GPUs, where hardware `double` runs at 1:64 rate.

## Emulators

- `include/fp64_emu/ufp64.cuh`: `uFP64` stores a 61-bit signed integer mantissa and 32-bit exponent across the full IEEE-754 range, with `Inf`, `NaN`, and round-to-nearest-even subnormal support, canonical unsigned zero, fused `ufp64_fma`, and a 20-bit `MUFU` seed plus one branch-free cubic Halley step for `div`, `sqrt`, and `rsqrt`.
- `include/fp64_emu/bfp64.cuh`: `BFP64` uses warp-shared Q5.58 fixed-point with `IADD.64` adds, 3-`IMAD.WIDE` multiplies, Q0.63 and Q(-1).64 fast paths, and split accumulators. It packs round-to-nearest-even subnormals and falls back to `uFP64` on `NaN`, `Inf`, subnormal inputs, or wide exponent spreads.
- `include/fp64_emu/tf72.cuh`: `TF72` stores three FP32 components for 72-bit scalar arithmetic on the FP32 pipe, alongside `tf72_mul_anchored`, a 21-FLOP anchored-FMA multiply that hits 64-bit precision and `<= 1 ULP` IEEE FP64 error with zero INT32 ALU instructions.
- `include/fp64_emu/tc_fp64.cuh`: `TC-FP64` splits Q1.54 operands into 7 balanced `int8` limbs for Toeplitz `mma.sync.aligned.m16n8k32.s8` on shared-weight workloads such as FIR filters.
- `include/fp64_emu/ozaki2_fp64.cuh`: `Ozaki2` reduces balanced base-256 limbs across 15 coprime moduli up to 256 via `DP4A`, runs dense `mma.sync.aligned.m16n8k32.s8` per modulus, and folds residues onto the FP32 pipe in 6 exact radix-2^15 signed lanes for 90-bit CRT reconstruction.

Dual-pipe kernels run hardware `double` alongside `uFP64`, `TF64`, `BFP64`, `TC-FP64`, or `Ozaki2`, because native FP64 executes on an independent pipe on `sm_120`.

## Benchmarks

Measured on an RTX 5070 Ti locked to 2400 MHz, 2385 MHz effective, with CUDA 13.5, NVBench Cold GPU times. Every kernel compiles with zero register spills. All 28 GoogleTest cases pass across `tests/test_accuracy.cu`, `tests/test_edge_cases.cu`, and `tests/test_cccl_vectors.cu`. Those suites check power-of-two boundaries, subnormals, IEEE special-value matrices, 8,192 raw 64-bit bit-pattern fuzz triples, Gauss-Legendre Pi, and adversarial Barrett, CRT, N-body, and FIR inputs.

The CCCL column uses NVIDIA CCCL's fastest 53-bit-capable emulator, `cuda::experimental::fp64emu_unpacked_mid` from `<cuda/fpemu>`. Its `mad` variant is listed for `fma` because CCCL's strict `fma` runs at 109.5 GFMAs/s. `fp64emu_unpacked_mid` drops full IEEE `Inf`, `NaN`, and subnormal handling. CCCL's full-IEEE `fp64emu_unpacked_high` runs slower on every op: 301.4 Gops/s `add`, 454.8 Gops/s `mul`, 109.5 GFMAs/s `fma`, 82.6 Gops/s `div`, 92.2 Gops/s `sqrt`, and 44.5 Gops/s `rsqrt`.

### Micro-operations

| Op      |   Native FP64 |        CCCL `fp64emu` |          Pure emulation |     Dual-pipe | vs Native | vs CCCL |
| ------- | ------------: | --------------------: | ----------------------: | ------------: | --------: | ------: |
| `add`   |  278.6 Gops/s |          429.2 Gops/s |    801.5 Gops/s `uFP64` |  1.039 Tops/s |     3.73x |   2.42x |
| `add`   |  278.6 Gops/s |          429.2 Gops/s |    8.960 Tops/s `BFP64` |             - |    32.16x |  20.88x |
| `mul`   |  279.0 Gops/s |          833.6 Gops/s |     746.6 Gops/s `TF64` |  940.7 Gops/s |     3.37x |   1.13x |
| `mul`   |  279.0 Gops/s |          833.6 Gops/s |    874.0 Gops/s `uFP64` |  1.078 Tops/s |     3.86x |   1.29x |
| `mul`   |  279.0 Gops/s |          833.6 Gops/s |    1.216 Tops/s `BFP64` |  1.468 Tops/s |     5.26x |   1.76x |
| `fma`   | 279.0 GFMAs/s |   295.6 GFMAs/s `mad` |   437.1 GFMAs/s `uFP64` | 676.2 GFMAs/s |     2.42x |   2.29x |
| `fma`   | 279.0 GFMAs/s |   295.6 GFMAs/s `mad` |   1.569 TFMAs/s `BFP64` | 1.745 TFMAs/s |     6.26x |   5.90x |
| `fma`   | 279.0 GFMAs/s |   295.6 GFMAs/s `mad` | 2.560 TFMAs/s `TC-FP64` |             - |     9.18x |   8.66x |
| `fma`   | 279.0 GFMAs/s |   295.6 GFMAs/s `mad` |  10.14 TFMAs/s `Ozaki2` | 10.21 TFMAs/s |    36.60x |  34.54x |
| `div`   |  37.39 Gops/s |          92.82 Gops/s |    258.1 Gops/s `uFP64` |  274.9 Gops/s |     7.35x |   2.96x |
| `sqrt`  |  37.24 Gops/s |          100.5 Gops/s |    335.3 Gops/s `uFP64` |             - |     9.00x |   3.34x |
| `rsqrt` |  47.55 Gops/s | 51.65 Gops/s `1/sqrt` |    393.8 Gops/s `uFP64` |             - |     8.28x |   7.62x |

Speedups compare the fastest column in each row against native FP64 and CCCL. `BFP64` split-accumulator `fma` hits 88.1% of the 32 `IMAD.WIDE`/SM/clock ceiling at 2385 MHz. `Ozaki2` reaches 88.9% of the RTX 5070 Ti INT8 Tensor Core ceiling divided by 15 moduli when inner-dimension accumulation amortizes CRT folding across 1,024 FMAs, and hits 10.52 TFMAs/s batched when paired with native `DFMA`. On `sqrt` and `rsqrt`, pairing `uFP64` with native FP64 slows throughput down because hardware `sqrt` and `rsqrt` share the SFU pipe via `MUFU.RSQ64H`.

### Workloads

| Workload    | Native FP64 | CCCL `fp64emu` |            Pure emulation |                Dual-pipe | vs Native | vs CCCL |
| ----------- | ----------: | -------------: | ------------------------: | -----------------------: | --------: | ------: |
| `poly15`    |    2.023 ms |       2.192 ms |   387.2 us `BFP64`, 5.22x |   339.4 us, 2.97 TFLOP/s |     5.96x |   6.46x |
| `stencil27` |    1.642 ms |       1.852 ms |   403.6 us `BFP64`, 4.07x |       414.3 us, 656 GB/s |     4.07x |   4.59x |
| `nbody`     |   16.753 ms |      22.670 ms |   2.784 ms `BFP64`, 6.02x | 2.685 ms, 100.0 Gpairs/s |     6.24x |   8.44x |
| `fir64`     |    3.816 ms |       4.116 ms | 505.9 us `TC-FP64`, 7.54x |   494.4 us, 4.34 TFLOP/s |     7.72x |   8.32x |

CCCL `fp64emu_unpacked_mid` trails native 1:64 FP64 on all four workloads because scalar per-element unpacking and normalization cannot amortize across warp-shared exponents or Tensor Core tiles. On `fir64`, `Ozaki2` runs in 533.0 us, 7.16x native and 7.72x CCCL, behind Toeplitz `TC-FP64` at 505.9 us because `K = 64` taps does not fully amortize 15-modulus input conversion.

`stencil27` reaches 691 GB/s batched on `BFP64`, which is 77.1% of theoretical GDDR7 bandwidth and 91.1% of raw `cudaMemcpy` D2D on this card. `nbody` `BFP64` runs faster than 48-bit `DF64` at 2.958 ms and CCCL 48-bit `fp32mp2_mid` at 3.793 ms while staying within 64 `eps64` backward error against 80-bit `long double`.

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
