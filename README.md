# Fast FP64 on Blackwell

NVIDIA `sm_120` GPUs run `double` at 1/64 of their `float` rate. The C++20 headers in `include/fp64_emu/` replace `double` arithmetic in CUDA kernels with integer, FP32, or Tensor Core code that is up to 36x faster.

## Pick an emulator

| Emulator     | Header             | Use it for                                                       | Accuracy                                  |
| ------------ | ------------------ | ---------------------------------------------------------------- | ----------------------------------------- |
| `ufp64`      | `ufp64.cuh`        | Results that must match native FP64                              | Same bits as `double`                     |
| `ufp64_fast` | `ufp64_fast.cuh`   | General code that can differ from `double` in the last bit       | 1 ULP per operation, 2 ULP for `fma`      |
| `BFP64`      | `bfp64.cuh`        | Warps whose values have similar exponents, for the most speed    | Fixed point, 58 fraction bits by default  |
| `TF72`       | `tf72.cuh`         | Arithmetic that uses only `float` instructions                   | 1 ULP for `mul`, with `float`'s range     |
| `TC-FP64`    | `tc_fp64.cuh`      | Convolutions and FIR filters on Tensor Cores                     | Fixed point, 54 fraction bits             |
| `Ozaki2`     | `ozaki2_fp64.cuh`  | Long dot products with shared weights on Tensor Cores            | Fixed point, 54 fraction bits per input   |

Start with `ufp64_fast`. Move to `ufp64` if you need reproducible bits, or to `BFP64` if the exponent range allows it.

Both `ufp64` types follow IEEE-754 for signed zeros, subnormals, `Inf`, and `NaN`. `ufp64` rounds to nearest even and does not keep NaN payloads. Only its `rsqrt` can differ from the correctly rounded result, by at most 1 ULP.

`BFP64` needs a check per warp. `bfp64_warp_check` returns `false` if the inputs contain `Inf`, `NaN`, or subnormals, or if their exponents differ too much. Run that warp with `ufp64` instead.

## Use it in a kernel

Add `include/` to your include path. Unpack once, stay unpacked inside the loop, and convert back at the end:

```cpp
#include <fp64_emu/ufp64_fast.cuh>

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

The available operations are `ufp64_add`, `ufp64_sub`, `ufp64_mul`, `ufp64_sqr`, `ufp64_fma`, `ufp64_div`, `ufp64_rcp`, `ufp64_sqrt`, and `ufp64_rsqrt`.

## Performance

All numbers come from an RTX 5070 Ti locked to 2400 MHz with CUDA 13.5.

### Single operations

Throughput in billions of operations per second:

|                                  |  `add` | `mul` |  `fma` | `div` | `sqrt` | `rsqrt` |
| -------------------------------- | -----: | ----: | -----: | ----: | -----: | ------: |
| Native `double`                  |    279 |   279 |    279 |    37 |     37 |      48 |
| CCCL `fp64emu_unpacked_high`     |    301 |   455 |    110 |    83 |     92 |      45 |
| `ufp64`                          |    517 |   529 |    267 |   196 |    278 |     371 |
| `ufp64_fast`                     |    811 |   996 |    431 |   268 |    370 |     389 |
| `TF72`                           |      - |   747 |      - |     - |      - |       - |
| `BFP64`                          |  8,960 | 1,216 |  1,569 |     - |      - |       - |
| `TC-FP64`                        |      - |     - |  2,560 |     - |      - |       - |
| `Ozaki2`                         |      - |     - | 10,140 |     - |      - |       - |

`fp64emu_unpacked_high` is the IEEE-compliant emulator in NVIDIA's CCCL. A dash means the README has no measurement or the emulator has no such operation.

Native FP64 runs on its own pipe, so a kernel can use it alongside an emulator and gain most of both rates. `ufp64` plus native `double` reaches 511 on `fma`, and every result has the same bits. I would not use `ufp64` alone for `fma`-heavy code, because it is 4% slower than native there.

### Whole workloads

| Workload                          |    Native |  Emulated | With native alongside | Best speedup |
| --------------------------------- | --------: | --------: | --------------------: | -----------: |
| Degree-15 polynomial, `BFP64`     |  2.023 ms |  0.387 ms |              0.339 ms |        5.96x |
| 27-point stencil, `BFP64`         |  1.642 ms |  0.404 ms |              0.414 ms |        4.07x |
| N-body, `BFP64`                   | 16.753 ms |  2.784 ms |              2.685 ms |        6.24x |
| 64-tap FIR filter, `TC-FP64`      |  3.816 ms |  0.506 ms |              0.494 ms |        7.72x |

## Build the tests and benchmarks

You need Nix with flakes. The dev shell has CUDA and the build tools, and Meson downloads the other dependencies.

```bash
nix develop
meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build
```

Lock the GPU clock before you benchmark, then reset it. Both `nvidia-smi` commands need root.

```bash
sudo nvidia-smi -lgc 2400,2400
./build/benchmarks/bench-ops --stopping-criterion entropy
./build/benchmarks/bench-workloads --stopping-criterion entropy
sudo nvidia-smi -rgc
```
