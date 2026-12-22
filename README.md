# Fast FP64 on Blackwell

NVIDIA `sm_120` GPUs run `double` at 1/64 of their `float` rate. The C++20 headers in `include/fp64_emu/` replace `double` arithmetic in CUDA kernels with integer, FP32, or Tensor Core code.

## Pick an emulator

| Emulator     | Header            | Use it for                                                    | Accuracy                                |
| ------------ | ----------------- | ------------------------------------------------------------- | --------------------------------------- |
| `ufp64`      | `ufp64.cuh`       | Results that must match native FP64 bit-for-bit               | Same bits as `double`                   |
| `ufp64_fast` | `ufp64_fast.cuh`  | General code that can differ from `double` in the last bit    | 1 ULP per operation, 2 ULP for `fma`    |
| `BFP64`      | `bfp64.cuh`       | Warps whose values have similar exponents, for the most speed | Fixed point, 58 fraction bits default   |
| `TF72`       | `tf72.cuh`        | Arithmetic that uses only `float` instructions                | 72-bit significand, `float` exp range   |
| `TC-FP64`    | `tc_fp64.cuh`     | Convolutions and FIR filters on Tensor Cores                  | Fixed point, 54 fraction bits           |
| `Ozaki2`     | `ozaki2_fp64.cuh` | Long dot products with shared weights on Tensor Cores         | Fixed point, 54 fraction bits per input |

Start with `ufp64_fast`. Move to `ufp64` if you need reproducible bits, or to `BFP64` if your warp exponent spread is small.

Both `ufp64` types follow IEEE-754 for signed zeros, subnormals, `Inf`, and `NaN`. `ufp64` rounds to nearest even and does not preserve NaN payloads. Only its `rsqrt` can differ from the correctly rounded result, by less than 1 ULP. Every operation in `ufp64` has a machine-checked Lean 4 proof in `proofs/` against `kim-em/lean-hardware-float`.

`BFP64` needs a check per warp. `bfp64_warp_check` returns `false` if the inputs contain `Inf`, `NaN`, or subnormals, or if their exponents differ too much. Run that warp with `ufp64` instead.

## Use it in a kernel

Add `include/` to your include path. Unpack once, stay unpacked inside the loop, and convert back at the end:

```cpp
#include <fp64_emu/ufp64.cuh>

using namespace fp64_emu;

template <typename U>  // ufp64 or ufp64_fast
__global__ void horner(const double* x, const double* coeff, double* out, int degree) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    U xi = ufp64_unpack<U>(x[i]);
    U acc = ufp64_unpack<U>(coeff[degree]);
    for (int k = degree - 1; k >= 0; --k) {
        acc = ufp64_fma(acc, xi, ufp64_unpack<U>(coeff[k]));
    }
    out[i] = ufp64_to_double(acc);
}
```

The available operations are `ufp64_add`, `ufp64_add_cancelling`, `ufp64_sub`, `ufp64_mul`, `ufp64_sqr`, `ufp64_fma`, `ufp64_div`, `ufp64_rcp`, `ufp64_sqrt`, and `ufp64_rsqrt`. Use `ufp64_add_cancelling` in error-free transformations where exact cancellation is common.

## Performance

All numbers come from an RTX 5070 Ti with locked clocks on CUDA 13.5, with CCCL pinned at `486de1c`. Raw logs and environment provenance live in `benchmarks/results/`.

### Single operations

Throughput in billions of operations per second:

|                              | `add` | `mul` |  `fma` | `div` | `sqrt` | `rsqrt` |
| ---------------------------- | ----: | ----: | -----: | ----: | -----: | ------: |
| Native `double`              |   278 |   278 |    278 |    37 |     37 |      47 |
| CCCL `fp64emu_high`          |   201 |   216 |     84 |    83 |     92 |      44 |
| CCCL `fp64emu_unpacked_high` |   301 |   454 |    109 |     - |      - |       - |
| `ufp64`                      |   517 |   529 |    306 |   196 |    278 |     371 |
| `ufp64_fast`                 |   811 |   996 |    431 |   268 |    370 |     389 |
| `TF72`                       |   413 |   365 |    258 |     - |      - |       - |
| `BFP64`                      | 8,960 | 1,215 |  1,565 |     - |      - |       - |
| `TC-FP64`                    |     - |     - |  2,560 |     - |      - |       - |
| `Ozaki2`                     |     - |     - | 10,178 |     - |      - |       - |

CCCL provides two high-accuracy integer emulators. Packed `fp64emu_high` is the bit-exact baseline; CCCL documents that `fp64emu_unpacked_high` does not guarantee bit-identical results across chains of operations. A dash means `bench-ops` has no measurement or the emulator has no such operation.

`ufp64` beats native `double` on every operation, including `fma` at 306 vs 278 Gop/s. Native FP64 runs on its own pipe, so a kernel can schedule native warps alongside `ufp64` warps and collect most of both rates. Dual-pipe `ufp64` plus native `double` reaches 754 Gop/s on `add`, 771 on `mul`, and 543 on `fma`, with bit-identical results on every lane.

### Whole workloads

| Workload                         |    Native |  Emulated | With native alongside | Best speedup |
| -------------------------------- | --------: | --------: | --------------------: | -----------: |
| NPB EP class B, `ufp64`          | 207.57 ms |  98.87 ms |                     - |        2.10x |
| Shewchuk `orient2d`, `ufp64`     |  1.655 ms |  1.420 ms |                     - |        1.17x |
| Degree-15 polynomial, `BFP64`    |  2.025 ms |  0.388 ms |              0.340 ms |        5.96x |
| 27-point stencil, `BFP64`        |  1.643 ms |  0.404 ms |              0.414 ms |        4.06x |
| N-body, `BFP64`                  | 16.779 ms |  2.788 ms |              2.686 ms |        6.25x |
| 64-tap FIR filter, `TC-FP64`     |  3.817 ms |  0.506 ms |              0.495 ms |        7.72x |

On NPB EP class B, `ufp64` matches native `double` bit-for-bit and runs 2.90x faster than packed CCCL `fp64emu_high` at 286.55 ms. On Shewchuk's exact `orient2d` predicate over 1,048,576 nearly collinear triangles, `ufp64` gets 0 wrong signs using the non-inlined `two_sum` build.

## Build, test, and fuzz

You need Nix with flakes. The dev shell includes CUDA, Meson, Ninja, Lean via `elan`, and `cadical`.

```bash
nix develop
meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build
```

Run the GPU differential fuzzer for longer campaigns on `ufp64`, `ufp64_fast`, or CCCL `fp64emu_high`:

```bash
./build/tests/fuzz-ufp64 --target all --seconds 30
```

## Verify the formal proofs

`proofs/` contains Lean 4 proofs of the `ufp64` representation invariant and bit-exactness against `IEEEFloat.Spec` from `kim-em/lean-hardware-float` for every operation and for arbitrary unpacked chains, plus the 1-ULP bound for `ufp64_rsqrt`.

Rebuild all proofs, audit axioms, and cross-check the Lean executable models against live `sm_120` GPU outputs and MUFU seeds:

```bash
nix develop -c bash -c 'cd proofs && lake build && lake env lean Ufp64Proofs/Axioms.lean'
./build/tests/dump-ufp64-vectors | ./proofs/.lake/build/bin/ufp64-verify
```

## Run the benchmarks

Lock the GPU clock before you benchmark, then reset it. Both `nvidia-smi` commands need root.

```bash
sudo nvidia-smi -lgc 2400,2400
./build/benchmarks/bench-ops --stopping-criterion entropy
./build/benchmarks/bench-workloads --stopping-criterion entropy
./build/benchmarks/bench-npb-ep --stopping-criterion entropy
./build/benchmarks/bench-orient2d --stopping-criterion entropy
sudo nvidia-smi -rgc
```
