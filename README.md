# fp64-emu

Bit-exact IEEE-754 binary64 emulation for NVIDIA GPUs (`sm_80+`) with zero FP64 SASS.

`C++20` | `sm_80+` | `CUDA 13+` | [BSL-1.0](LICENSE) | [Benchmarks](#benchmarks) | [Formal verification](#formal-verification) | [Build and test](#build-and-test)

Consumer and workstation NVIDIA GPUs throttle native FP64 throughput to 1/64 of FP32. `fp64-emu` moves double-precision arithmetic onto the integer, FP32, and INT8 Tensor Core pipes instead. Inside hot loops, `ufp64` keeps each value unpacked across three 32-bit registers (`m_lo`, `m_hi`, and `exp`) and packs back to `double` only at memory boundaries.

Core arithmetic, atomics, complex numbers, and 34 correctly rounded math functions are standalone C++20 headers with zero third-party dependencies. `dual_pipe.cuh`, `dgemm.cuh`, and `dgemm_tc.cuh` add optional CCCL Runtime and CUB support through Meson's pinned `cccl_dep`.

## Quick start

Compile with `-Iinclude -std=c++20 -O3 -arch=sm_86` (or `-arch=sm_120`, or `-arch=native`). Unpack `double` inputs once at loop entry and cast back on store.

```cpp
#include <fp64_emu/fp64_emu.cuh>

using fp64_emu::ufp64;

__global__ void kernel(const double* x, double* out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    ufp64 xi(x[i]), acc(0.0);
    for (int k = 0; k < 64; ++k) {
        acc = fp64_emu::fma(xi, xi, acc);
    }
    out[i] = static_cast<double>(acc + fp64_emu::exp(xi));
}
```

## Headers

| Header                     | Contents                                                       |
| -------------------------- | -------------------------------------------------------------- |
| `<fp64_emu/ufp64.cuh>`     | `ufp64` bit-exact RNE arithmetic, `rsqrt`, and `soa_array`     |
| `<fp64_emu/atomic.cuh>`    | Lock-free CAS `atomic_add`, `atomic_min`, and `atomic_max`     |
| `<fp64_emu/complex.cuh>`   | `complex<ufp64>` arithmetic and elementary functions           |
| `<fp64_emu/math.cuh>`      | 34 correctly rounded (0-ULP RNE) math functions                |
| `<fp64_emu/dual_pipe.cuh>` | `dual_pipe::runner` overlapping native FP64 and `ufp64` (CCCL) |
| `<fp64_emu/dgemm.cuh>`     | `gemm_bit_exact` K-order DGEMM, solo or dual-pipe (CCCL)       |
| `<fp64_emu/dgemm_tc.cuh>`  | `gemm_exact_tc` and `gemm_exact_tc_interval` on INT8 TC (CCCL) |

Every header in `include/fp64_emu/` emits zero FP64 SASS on the `ufp64` paths. `ufp64::rsqrt` stays within 1 ULP rather than exact RNE, and `ufp64` canonicalizes NaNs while delegating subnormals and infinities to an out-of-line SoftFloat 3e cold path. Literature baselines (`df64.cuh`, `tf72.cuh`, `mesa_float64.cuh`) live in `benchmarks/baselines/`, and non-exact prototypes live in `experimental/`.

## Benchmarks

All results below are 3-repeat medians:

- **RTX PRO 6000 Blackwell** (`sm_120`, CUDA 13.5): [tables](benchmarks/results/rtx_pro_6000/generated_tables.md) and [provenance](benchmarks/results/rtx_pro_6000/PROVENANCE.md)
- **RTX 4090** (`sm_89`, CUDA 13.5): [tables](benchmarks/results/rtx_4090/generated_tables.md) and [provenance](benchmarks/results/rtx_4090/PROVENANCE.md)
- **NVIDIA A40** (`sm_86`, CUDA 13.3): [tables](benchmarks/results/a40/generated_tables.md) and [provenance](benchmarks/results/a40/PROVENANCE.md)

### Scalar arithmetic

Median throughput in Gop/s on RTX PRO 6000 (`sm_120`). `CCCL high` is `CCCL_fp64emu_high` (packed bit-exact).

| Op      | Native | `ufp64` | `DualPipe` | CCCL high |
| ------- | -----: | ------: | ---------: | --------: |
| `add`   |    761 |   1,250 |      1,814 |       552 |
| `mul`   |    761 |   1,378 |      2,061 |       572 |
| `fma`   |    761 |     885 |      1,492 |       256 |
| `div`   |    102 |     537 |        581 |       228 |
| `sqrt`  |    102 |     728 |          - |       254 |
| `rsqrt` |    157 |     982 |          - |      122* |

\* CCCL computes `1 / sqrt(x)`; `ufp64` `rsqrt` is within 1 ULP. SoftFloat 3e runs at 298 to 554 Gop/s on `add`, `mul`, and `fma`. On A40 and RTX 4090, half-rate `IADD3` lowers solo `ufp64` `fma` below native (`0.85x` and `0.83x`), while `DualPipe` reaches `1.68x` and `1.65x`.

### Transcendentals

`math.cuh` covers all 90 double-precision math APIs shipped in CUDA 13.5, targeting 0-ULP IEEE-754 RNE (host and device bit-identical) with zero FP64 SASS, while CUDA's native `double` `libm` allows 1 to 5 ULP. Solo `ufp64` beats native `libm` on all 54 benchmarked functions across both `Narrow` and `Wide` domains on all three GPUs (324/324 wins; peak slow-path rate `0.0063%`).

| GPU          | Narrow wins | Narrow geomean | Wide wins | Wide geomean |
| ------------ | ----------: | -------------: | --------: | -----------: |
| RTX PRO 6000 |       54/54 |          2.21x |     54/54 |        1.86x |
| RTX 4090     |       54/54 |          2.00x |     54/54 |        1.72x |
| NVIDIA A40   |       54/54 |          2.06x |     54/54 |        1.78x |

Per-op speedups span `1.11x` (`jn` Wide on RTX 4090) to `11.07x` (`powi` Narrow on RTX PRO 6000). On RTX PRO 6000, the slowest ops are `1.27x` Narrow (`tgamma`, `sinh`) and `1.26x` Wide (`jn`). Non-exact `uFP64_Fast` and full per-op tables are in each GPU's `generated_tables.md`.

### Scientific applications

Every `ufp64` entry matches native FP64 bit for bit. Each cell shows solo `ufp64` speedup over native FP64, with `DualPipe` in parentheses.

| Workload           |  RTX PRO 6000 |      RTX 4090 |    NVIDIA A40 |
| ------------------ | ------------: | ------------: | ------------: |
| `miniMD` `LJ_32k`  | 1.49x (1.87x) | 1.42x (1.67x) | 1.45x (1.61x) |
| `miniMD` `EAM_32k` | 1.42x (1.78x) | 1.32x (1.51x) | 1.33x (1.58x) |
| NPB EP class B     | 2.19x (2.56x) | 1.78x (2.25x) | 1.79x (2.34x) |
| Burrau 3-body ODE  | 1.37x (1.61x) | 1.20x (1.96x) | 1.20x (1.47x) |
| `Robertson` 65k    | 1.38x (0.83x) | 1.06x (1.93x) | 1.23x (1.81x) |
| `E5` stiff ODE 65k | 0.79x (1.31x) | 1.00x (1.29x) | 0.91x (1.47x) |
| `orient2d` inline  | 0.85x (1.11x) | 0.82x (0.98x) | 0.88x (1.15x) |

Keeping values unpacked across loops matters: packing and unpacking per operation slows these same kernels by `1.89x` to `4.29x` on RTX PRO 6000 (`bench-ablation`). On the same workloads, `CCCL_fp64emu_high` runs at `0.37x` to `0.75x` of native (and returns 2,954 wrong signs on `orient2d` `NearCollinear`, [NVIDIA/cccl#13218](https://github.com/NVIDIA/cccl/issues/13218)), while SoftFloat 3e runs at `0.29x` to `0.58x`.

Solo `ufp64` loses to native FP64 on register-heavy `E5`, `orient2d`, and `stencil27` (`780.5` vs `618.7 us` on RTX PRO 6000; `DualPipe` recovers to `524.2 us`). On `fir64` and `poly15`, solo `ufp64` beats native (`1.284` vs `1.408 ms` and `679.2` vs `747.8 us`).

### Tensor Core DGEMM

Median cold GPU time in ms at `N = 4096`. `Exact_TC_uFP64` certifies 0-ULP rounding against the exact real dot product with zero fallbacks and zero FP64 SASS.

| Method (`Dist`)               | PRO 6000 | RTX 4090 |   A40 |    Exact ULP |
| ----------------------------- | -------: | -------: | ----: | -----------: |
| `cuBLAS_Native_FP64`          |    87.03 |   110.31 | 275.1 | 95M to 2.57B |
| `cuBLAS_FP64_Emu_Dynamic` (U) |     7.05 |    10.94 | 31.75 |     1 to 37k |
| `cuBLAS_FP64_Emu_Dynamic` (W) |    87.39 |   112.81 | 275.5 |        2.57B |
| `cuBLAS_FP64_Emu_Fixed64` (W) |     5.46 |     8.45 | 33.69 |     > 9.1e18 |
| `Exact_TC_uFP64` (U, W, D)    |     5.78 |     8.32 | 21.01 |            0 |
| `DualPipe_BitExact` (K-order) |    47.94 |    70.53 | 175.7 |  0 vs Native |

`U`, `W`, and `D` stand for `Uniform`, `WideRange`, and `DiagScale`; `Exact_TC_uFP64` shows the slowest of the three (`15.0x` over `cuBLAS_Native_FP64` on RTX PRO 6000, `13.3x` on RTX 4090, `13.1x` on A40). Stock cuBLAS `Dynamic` falls back to native FP64 on wide or diagonally scaled inputs, and `Fixed64` fails silently with errors above `9.1e18` ULP.

In the `N = 2048` RTX PRO 6000 sweep, `Exact_TC_uFP64` stays ahead of `cuBLAS_Native_FP64` through `Outlier_1%` (`2.88x`), `Bands_8` (`1.97x`), and `K = 8192` (`11.39x`). It loses at `Outlier_5%` (`0.91x`) and on adversarial Demmel `2b` and `2c` cancellation (`N = 1024`, `37.9` and `39.4 ms` vs `1.49 ms` native).

### Sound neural network verification

`gemm_exact_tc_interval` produces certified `[fl_RD(AB), fl_RU(AB)]` bounds in a single Tensor Core pass. The table lists `Exact_TC_uFP64_Intv` speedup over scalar `GPUPoly` FP64 (`bench-nn-verify`), with zero soundness violations on every case.

| Workload              | PRO 6000 | RTX 4090 |   A40 |     Verified |
| --------------------- | -------: | -------: | ----: | -----------: |
| `MSCN_2048d_BaB2048`  |    23.6x |    18.8x | 22.5x | 2048 of 2048 |
| `MSCN_2048d_DeepPoly` |    19.3x |    14.4x | 19.0x |       3 of 8 |
| `IllCond_Soundness`   |    17.3x |    13.2x | 16.6x |   512 of 512 |

On `IllCond_Soundness`, scalar `GPUPoly` verifies 0 of 512 instances because intermediate rounding inflates its bounds, while unsound `cuBLAS` FP64 reports 227 to 230 false verifications across the three GPUs.

## Formal verification

`proofs/verify.sh` compiles `proofs/ptx_probe.cu` with `nvcc -std=c++20 -O3 --ptx` for `sm_120`, `sm_86`, `sm_80`, and `sm_89`, then lifts the emitted PTX into Lean 4 with `proofs/lift_ptx.py`. `Ufp64Proofs/PtxEquiv.lean` and `Ufp64Proofs/PtxAddEquiv.lean` prove 12 end-to-end theorems on the `sm_120` lifted PTX against `IEEEFloat.Spec` from `lean-hardware-float`:

- `ufp64(double)`, `static_cast<double>(ufp64)`, and their roundtrip
- `add`, `sub`, `mul`, `sqr`, `lt`, and `eq`
- directed-rounding `mul_rd`, `mul_ru`, and `mul_rz`

`Ufp64Proofs/PtxArchEquiv.lean` proves all 11 lifted `sm_86` operations equal to `sm_120` pointwise, and `verify.sh` checks that `sm_80` and `sm_89` lift identically to `sm_86`. All 23 audited theorems in `proofs/Ufp64Proofs/Axioms.lean` use zero `sorry` and depend only on standard Lean axioms plus `bv_decide` LRAT certificates.

`tests/verify_mufu_seeds.cu` exhaustively checks hardware FP32 `rcp`, `rsqrt`, and `d2` MUFU seed bounds. SoftFloat cold paths, `fma`, `div`, `sqrt`, transcendentals, experimental headers, and DGEMMs are tested and fuzzed against MPFR and GMP rather than proved in Lean.

## Build and test

Enter the Nix development shell (`nix develop`), or install Meson, Ninja, CMake, GCC, CUDA 13+, and `uv` directly.

```bash
# Configure (probes the local GPU, or pass -Dgpu_archs=86 or 80,86,89,90,120)
meson setup build -Dbuildtype=release
meson compile -C build
meson test -C build

# Run live-PTX Lean 4 translation validation
nix develop -c ./proofs/verify.sh

# Capture benchmarks with 1 s nvidia-smi telemetry
REPEATS=3 ./scripts/run_benchmarks_with_telemetry.py benchmarks/results/local

# Build and run the GPU fuzzer
meson configure build -Dcufuzz=enabled && meson compile -C build
./scripts/run_cufuzz.py
```

## Related work

- **Scalar FP64 emulation and dual-pipe execution.** NVIDIA CCCL [`<cuda/fpemu>`](https://nvidia.github.io/cccl/unstable/libcudacxx/extended_api/fp/fpemu.html) provides packed bit-exact and 62-bit unpacked emulation. Hatayama et al. ([arXiv:2611.09651](https://arxiv.org/abs/2611.09651)) overlap FP32 and FP64 pipes on Blackwell for WENO reconstruction.
- **Ozaki-scheme Tensor Core DGEMM.** Rostovskis and Platonenko ([arXiv:2610.26945](https://arxiv.org/abs/2610.26945)) build exact INT8 Ozaki-II on Xe2. Mazumder et al. ([arXiv:2609.37693](https://arxiv.org/abs/2609.37693)), Mukunoki ([arXiv:2508.00441](https://arxiv.org/abs/2508.00441)), Uchino et al. ([arXiv:2603.10634](https://arxiv.org/abs/2603.10634)), and Hayashi et al. ([arXiv:2608.06812](https://arxiv.org/abs/2608.06812)) target low-precision Tensor Cores. Demmel et al. ([arXiv:2609.12307](https://arxiv.org/abs/2609.12307)) define the Grade-A `2b` and `2c` tests used in `bench_dgemm.cu`.
- **Correctly rounded math.** [CORE-MATH](https://core-math.gitlabpages.inria.fr/) targets CPU IEEE-754 elementary functions, and Anderson et al. ([arXiv:2605.15547](https://arxiv.org/abs/2605.15547)) benchmark correctly rounded vector math across CPU SIMD and GPUs.

## License

`fp64-emu` is licensed under the [Boost Software License 1.0](LICENSE). The `miniMD` benchmark in `benchmarks/` is a modified port of Mantevo `miniMD` licensed under [LGPL-3.0-or-later](LICENSES/LGPL-3.0-or-later.txt).
