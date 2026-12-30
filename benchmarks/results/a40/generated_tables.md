### DGEMM (N = 4096, from bench_dgemm)

| Method | Dist | GPU Time | ExactMatch | ExactULP | ExactFrobErr | GradeARatio | KOrderExact | FallbackCells |
| --- | --- | ---: | --- | ---: | ---: | ---: | --- | ---: |
| `cuBLAS_Native_FP64` | Uniform | 275.079 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `cuBLAS_Native_FP64` | WideRange | 275.079 ms | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `cuBLAS_Native_FP64` | DiagScale | 275.082 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `cuBLAS_Bal_Native_FP64` | Uniform | 276.523 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `cuBLAS_Bal_Native_FP64` | WideRange | 276.517 ms | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `cuBLAS_Bal_Native_FP64` | DiagScale | 276.518 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `cuBLAS_FP64_Emu_Dynamic` | Uniform | 31.993 ms | no | 37345 | 9.37e-17 | 6.61e-02 | no | - |
| `cuBLAS_FP64_Emu_Dynamic` | WideRange | 275.482 ms | no | 2570304580 | 2.11e-15 | 2.67e+00 | no | - |
| `cuBLAS_FP64_Emu_Dynamic` | DiagScale | 275.481 ms | no | 95100722 | 2.11e-15 | 2.61e+00 | no | - |
| `cuBLAS_Bal_Emu_Dynamic` | Uniform | 33.394 ms | no | 37345 | 9.37e-17 | 6.61e-02 | no | - |
| `cuBLAS_Bal_Emu_Dynamic` | WideRange | 33.903 ms | no | 1114405 | 9.38e-17 | 6.55e-02 | no | - |
| `cuBLAS_Bal_Emu_Dynamic` | DiagScale | 34.094 ms | no | 37345 | 9.37e-17 | 6.61e-02 | no | - |
| `cuBLAS_FP64_Emu_Fixed55` | Uniform | 24.579 ms | no | 11769132 | 1.59e-16 | 1.26e-01 | no | - |
| `cuBLAS_FP64_Emu_Fixed55` | WideRange | 22.273 ms | no | 9249198475532416415 | 9.91e-01 | 4.98e+14 | no | - |
| `cuBLAS_FP64_Emu_Fixed55` | DiagScale | 21.958 ms | no | 9254943493541249018 | 1.00e+00 | 4.99e+14 | no | - |
| `cuBLAS_FP64_Emu_Fixed64` | Uniform | 38.682 ms | no | 73 | 9.37e-17 | 6.61e-02 | no | - |
| `cuBLAS_FP64_Emu_Fixed64` | WideRange | 35.047 ms | no | 9162780337528738594 | 4.92e-04 | 3.45e+11 | no | - |
| `cuBLAS_FP64_Emu_Fixed64` | DiagScale | 34.747 ms | no | 9204539240587868441 | 5.62e-03 | 6.22e+12 | no | - |
| `cuBLAS_FP64_Emu_Fixed72` | Uniform | 59.173 ms | no | 2 | 9.37e-17 | 6.61e-02 | no | - |
| `cuBLAS_FP64_Emu_Fixed72` | WideRange | 47.720 ms | no | 9088082522102842549 | 2.35e-06 | 1.60e+09 | no | - |
| `cuBLAS_FP64_Emu_Fixed72` | DiagScale | 44.507 ms | no | 9130991244812550455 | 2.99e-05 | 3.64e+10 | no | - |
| `cuBLAS_Bal_Emu_Fixed55` | Uniform | 26.051 ms | no | 11769132 | 1.59e-16 | 1.26e-01 | no | - |
| `cuBLAS_Bal_Emu_Fixed55` | WideRange | 26.043 ms | no | 338848549 | 1.59e-16 | 1.25e-01 | no | - |
| `cuBLAS_Bal_Emu_Fixed55` | DiagScale | 26.039 ms | no | 11769132 | 1.59e-16 | 1.26e-01 | no | - |
| `cuBLAS_Bal_Emu_Fixed64` | Uniform | 40.387 ms | no | 73 | 9.37e-17 | 6.61e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed64` | WideRange | 40.563 ms | no | 3485 | 9.38e-17 | 6.55e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed64` | DiagScale | 40.520 ms | no | 73 | 9.37e-17 | 6.61e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed72` | Uniform | 61.828 ms | no | 2 | 9.37e-17 | 6.61e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed72` | WideRange | 62.641 ms | no | 13 | 9.38e-17 | 6.55e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed72` | DiagScale | 60.138 ms | no | 2 | 9.37e-17 | 6.61e-02 | no | - |
| `Native_FP64` | Uniform | 237.381 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `Native_FP64` | WideRange | 237.379 ms | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `Native_FP64` | DiagScale | 237.378 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `uFP64` | Uniform | 385.057 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `uFP64` | WideRange | 388.178 ms | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `uFP64` | DiagScale | 388.656 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `DualPipe_BitExact` | Uniform | 181.755 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `DualPipe_BitExact` | WideRange | 181.644 ms | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `DualPipe_BitExact` | DiagScale | 181.723 ms | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `GradeA_TC_uFP64` | Uniform | 20.661 ms | yes | 0 | 0.00e+00 | 0.00e+00 | no | - |
| `GradeA_TC_uFP64` | WideRange | 20.710 ms | yes | 0 | 0.00e+00 | 0.00e+00 | no | - |
| `GradeA_TC_uFP64` | DiagScale | 20.668 ms | yes | 0 | 0.00e+00 | 0.00e+00 | no | - |
| `Exact_TC_uFP64` | Uniform | 21.560 ms | yes | 0 | 0.00e+00 | 0.00e+00 | no | 0 |
| `Exact_TC_uFP64` | WideRange | 21.655 ms | yes | 0 | 0.00e+00 | 0.00e+00 | no | 0 |
| `Exact_TC_uFP64` | DiagScale | 21.555 ms | yes | 0 | 0.00e+00 | 0.00e+00 | no | 0 |

### DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm)

| Method | Dist | GPU Time | ExactMatch | ExactULP | GradeARatio | FallbackCells |
| --- | --- | ---: | --- | ---: | ---: | ---: |
| `cuBLAS_Native_FP64` | Demmel_2b | 4.931 ms | no | 32 | 1.90e+01 | - |
| `cuBLAS_Native_FP64` | Demmel_2c | 4.933 ms | no | 2961475 | 4.14e+00 | - |
| `cuBLAS_Bal_Native_FP64` | Demmel_2b | 5.023 ms | no | 32 | 1.90e+01 | - |
| `cuBLAS_Bal_Native_FP64` | Demmel_2c | 5.022 ms | no | 2961475 | 4.14e+00 | - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2b | 4.422 ms | no | 23 | 1.18e+01 | - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2c | 4.422 ms | no | 2033734 | 4.14e+00 | - |
| `cuBLAS_Bal_Emu_Dynamic` | Demmel_2b | 4.520 ms | no | 23 | 1.18e+01 | - |
| `cuBLAS_Bal_Emu_Dynamic` | Demmel_2c | 4.514 ms | no | 2033734 | 4.14e+00 | - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2b | 604.438 us | no | 4670591805976312309 | 4.50e+15 | - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2c | 606.501 us | no | 9336356184969730189 | 8.71e+14 | - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2b | 849.893 us | no | 5119746296291 | 4.33e+12 | - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2c | 848.597 us | no | 9175385416707686023 | 5.05e+12 | - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2b | 990.944 us | no | 31875524035 | 1.89e+10 | - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2c | 1.001 ms | no | 1542156532184018 | 2.72e+10 | - |
| `cuBLAS_Bal_Emu_Fixed55` | Demmel_2b | 702.729 us | no | 4670591805976312309 | 4.50e+15 | - |
| `cuBLAS_Bal_Emu_Fixed55` | Demmel_2c | 704.855 us | no | 9332609867851462695 | 8.69e+14 | - |
| `cuBLAS_Bal_Emu_Fixed64` | Demmel_2b | 943.060 us | no | 5119746296291 | 4.33e+12 | - |
| `cuBLAS_Bal_Emu_Fixed64` | Demmel_2c | 946.494 us | no | 9179523262238978462 | 5.89e+12 | - |
| `cuBLAS_Bal_Emu_Fixed72` | Demmel_2b | 1.084 ms | no | 31875524035 | 1.89e+10 | - |
| `cuBLAS_Bal_Emu_Fixed72` | Demmel_2c | 1.093 ms | no | 1579539927528402 | 3.23e+10 | - |
| `Native_FP64` | Demmel_2b | 3.950 ms | no | 32 | 1.90e+01 | - |
| `Native_FP64` | Demmel_2c | 3.951 ms | no | 2961475 | 4.14e+00 | - |
| `uFP64` | Demmel_2b | 26.913 ms | no | 32 | 1.90e+01 | - |
| `uFP64` | Demmel_2c | 29.402 ms | no | 2961475 | 4.14e+00 | - |
| `DualPipe_BitExact` | Demmel_2b | 7.366 ms | no | 32 | 1.90e+01 | - |
| `DualPipe_BitExact` | Demmel_2c | 8.009 ms | no | 2961475 | 4.14e+00 | - |
| `GradeA_TC_uFP64` | Demmel_2b | 106.270 ms | yes | 0 | 0.00e+00 | - |
| `GradeA_TC_uFP64` | Demmel_2c | 110.323 ms | yes | 0 | 0.00e+00 | - |
| `Exact_TC_uFP64` | Demmel_2b | 126.452 ms | yes | 0 | 0.00e+00 | 0 |
| `Exact_TC_uFP64` | Demmel_2c | 131.044 ms | yes | 0 | 0.00e+00 | 0 |

### DGEMM outlier/band/K sweep (from bench_dgemm)

| Case | Method | GPU Time | FallbackCells |
| --- | --- | ---: | ---: |
| Outlier_0.1% | `cuBLAS_Native_FP64` | 35.108 ms | - |
| Outlier_1% | `cuBLAS_Native_FP64` | 35.104 ms | - |
| Outlier_5% | `cuBLAS_Native_FP64` | 35.105 ms | - |
| Bands_2 | `cuBLAS_Native_FP64` | 35.104 ms | - |
| Bands_4 | `cuBLAS_Native_FP64` | 35.104 ms | - |
| Bands_8 | `cuBLAS_Native_FP64` | 35.104 ms | - |
| K8192_Uniform | `cuBLAS_Native_FP64` | 140.330 ms | - |
| Outlier_0.1% | `cuBLAS_FP64_Emu_Dynamic` | 5.056 ms | - |
| Outlier_1% | `cuBLAS_FP64_Emu_Dynamic` | 5.102 ms | - |
| Outlier_5% | `cuBLAS_FP64_Emu_Dynamic` | 5.136 ms | - |
| Bands_2 | `cuBLAS_FP64_Emu_Dynamic` | 6.090 ms | - |
| Bands_4 | `cuBLAS_FP64_Emu_Dynamic` | 34.664 ms | - |
| Bands_8 | `cuBLAS_FP64_Emu_Dynamic` | 34.659 ms | - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Dynamic` | 26.060 ms | - |
| Outlier_0.1% | `cuBLAS_FP64_Emu_Fixed55` | 3.937 ms | - |
| Outlier_1% | `cuBLAS_FP64_Emu_Fixed55` | 3.961 ms | - |
| Outlier_5% | `cuBLAS_FP64_Emu_Fixed55` | 3.972 ms | - |
| Bands_2 | `cuBLAS_FP64_Emu_Fixed55` | 3.920 ms | - |
| Bands_4 | `cuBLAS_FP64_Emu_Fixed55` | 3.804 ms | - |
| Bands_8 | `cuBLAS_FP64_Emu_Fixed55` | 3.697 ms | - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed55` | 18.928 ms | - |
| Outlier_0.1% | `cuBLAS_FP64_Emu_Fixed64` | 5.932 ms | - |
| Outlier_1% | `cuBLAS_FP64_Emu_Fixed64` | 5.940 ms | - |
| Outlier_5% | `cuBLAS_FP64_Emu_Fixed64` | 5.960 ms | - |
| Bands_2 | `cuBLAS_FP64_Emu_Fixed64` | 5.904 ms | - |
| Bands_4 | `cuBLAS_FP64_Emu_Fixed64` | 5.752 ms | - |
| Bands_8 | `cuBLAS_FP64_Emu_Fixed64` | 5.565 ms | - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed64` | 35.667 ms | - |
| Outlier_0.1% | `uFP64` | 48.822 ms | - |
| Outlier_1% | `uFP64` | 49.041 ms | - |
| Outlier_5% | `uFP64` | 49.494 ms | - |
| Bands_2 | `uFP64` | 69.855 ms | - |
| Bands_4 | `uFP64` | 142.771 ms | - |
| Bands_8 | `uFP64` | 177.772 ms | - |
| K8192_Uniform | `uFP64` | 195.672 ms | - |
| Outlier_0.1% | `DualPipe_BitExact` | 23.511 ms | - |
| Outlier_1% | `DualPipe_BitExact` | 23.620 ms | - |
| Outlier_5% | `DualPipe_BitExact` | 23.821 ms | - |
| Bands_2 | `DualPipe_BitExact` | 26.944 ms | - |
| Bands_4 | `DualPipe_BitExact` | 31.052 ms | - |
| Bands_8 | `DualPipe_BitExact` | 37.704 ms | - |
| K8192_Uniform | `DualPipe_BitExact` | 94.103 ms | - |
| Outlier_0.1% | `Exact_TC_uFP64` | 4.608 ms | 0 |
| Outlier_1% | `Exact_TC_uFP64` | 12.645 ms | 0 |
| Outlier_5% | `Exact_TC_uFP64` | 41.050 ms | 0 |
| Bands_2 | `Exact_TC_uFP64` | 5.902 ms | 0 |
| Bands_4 | `Exact_TC_uFP64` | 9.765 ms | 0 |
| Bands_8 | `Exact_TC_uFP64` | 17.322 ms | 0 |
| K8192_Uniform | `Exact_TC_uFP64` | 13.055 ms | 0 |

### Synthetic 3-band IPM LP (from bench_ipm)

| Backend | Status | Iters | PrimalRes | DGEMM ms | Total ms | Speedup |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| `cuBLAS_Native_FP64` | CONVERGED | 24 | 9.02e-16 | 28453.99 | 29451.26 | 1.00x |
| `cuBLAS_FP64_Emu_Dynamic` | CONVERGED | 24 | 9.28e-16 | 24981.65 | 25963.71 | 1.13x |
| `cuBLAS_FP64_Emu_Fixed55` | CONVERGED | 24 | 8.78e-16 | 4727.44 | 5717.13 | 5.15x |
| `DualPipe_BitExact` | CONVERGED | 24 | 9.02e-16 | 20448.34 | 21488.22 | 1.37x |
| `Exact_TC_uFP64` | CONVERGED | 24 | 8.99e-16 | 3083.82 | 4138.11 | 7.12x |

### Scalar ops (Gop/s, from bench_ops)

| Method | `add` | `mul` | `fma` | `div` | `sqrt` | `rsqrt` |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `Native_FP64` | 244 | 243 | 243 | 33 | 33 | 50 |
| `DF64_48b` | 763 | 1982 | - | - | - | - |
| `CCCL_fp32mp2_mid` | 1362 | 1913 | 983 | 851 | 363 | 380 |
| `TF72_72b` | 347 | 300 | - | - | - | - |
| `uFP64_61b` | 422 | 739 | 270 | - | - | - |
| `uFP64_DualPipe` | 558 | 888 | 435 | 194 | - | - |
| `uFP64_Exact` | 317 | 368 | 193 | 140 | 202 | 267 |
| `uFP64_Exact_Native` | 314 | 362 | 192 | 140 | 202 | 266 |
| `SoftFloat` | 151 | 170 | 92 | 76 | 96 | - |
| `Mesa_float64` | 126 | 144 | - | - | 50 | - |
| `uFP64_Exact_DualPipe` | 463 | 536 | 376 | 157 | - | - |
| `BFP64_58b` | 4212 | 1027 | - | - | - | - |
| `CCCL_fp64emu_mid` | 214 | 397 | - | - | - | - |
| `CCCL_fp64emu_high` | 128 | 161 | - | 73 | 75 | 37 |
| `CCCL_fp64emu_unp_mid` | 274 | 724 | - | 79 | 86 | 43 |
| `CCCL_fp64emu_unp_high` | 196 | 360 | - | - | - | - |
| `TF64_Anchored` | - | 600 | - | - | - | - |
| `TF64_DualPipe` | - | 732 | - | - | - | - |
| `BFP64_DualPipe` | - | 1291 | 1176 | - | - | - |
| `DF64_Kouya26_48b` | - | - | 852 | - | - | - |
| `DF64_Opt_48b` | - | - | 908 | 853 | - | - |
| `DF64_Lazy_48b` | - | - | 1446 | - | - | - |
| `CCCL_fp32mp2_low` | - | - | 1080 | - | - | - |
| `TF72_Kouya26_72b` | - | - | 203 | - | - | - |
| `BFP64_SplitAcc_58b` | - | - | 1066 | - | - | - |
| `TC_FP64_MMA_S8` | - | - | 2213 | - | - | - |
| `Ozaki2_CRT_S8` | - | - | 8983 | - | - | - |
| `Ozaki2_DualPipe` | - | - | 8295 | - | - | - |
| `TriPipe_TC_BFP_Native` | - | - | 1561 | - | - | - |
| `CCCL_fp64emu_mid_mad` | - | - | 108 | - | - | - |
| `CCCL_fp64emu_high_fma` | - | - | 69 | - | - | - |
| `CCCL_fp64emu_unp_mid_mad` | - | - | 192 | - | - | - |
| `CCCL_fp64emu_unp_mid_fma` | - | - | 98 | - | - | - |
| `CCCL_fp64emu_unp_high_fma` | - | - | 98 | - | - | - |
| `uFP64_Cubic_60b` | - | - | - | 181 | 284 | 280 |

### Transcendentals vs Native_FP64 (from bench_ops)

| Domain | Method | Ops | Min Speedup | Max Speedup |
| --- | --- | ---: | ---: | ---: |
| Narrow | `uFP64_Exact` | 19 | 0.23x (sinh) | 1.92x (log) |
| Narrow | `uFP64_Exact_Native` | 19 | 0.23x (sinh) | 2.02x (log1p) |
| Narrow | `uFP64_Fast` | 19 | 1.53x (atan) | 6.10x (erfc) |
| Wide | `uFP64_Exact` | 19 | 0.27x (erfc) | 1.49x (exp) |
| Wide | `uFP64_Exact_Native` | 19 | 0.27x (erfc) | 1.49x (exp) |
| Wide | `uFP64_Fast` | 19 | 0.99x (sin) | 3.80x (tanh) |

### Transcendentals per-op (uFP64_Exact vs Native_FP64)

| Domain | Op | Native_FP64 | uFP64_Exact | Speedup | SlowPath |
| --- | --- | ---: | ---: | ---: | ---: |
| Narrow | `log` | 8.163 ms | 4.260 ms | 1.92x | 0.0008% (528) |
| Narrow | `log2` | 8.692 ms | 5.576 ms | 1.56x | 0.0008% (518) |
| Narrow | `log10` | 8.693 ms | 5.841 ms | 1.49x | 0.0007% (474) |
| Narrow | `log1p` | 14.083 ms | 9.284 ms | 1.52x | 0.0121% (7978) |
| Narrow | `exp` | 4.312 ms | 3.000 ms | 1.44x | 0.0008% (531) |
| Narrow | `exp2` | 4.579 ms | 3.192 ms | 1.43x | 0.0008% (531) |
| Narrow | `expm1` | 5.312 ms | 5.863 ms | 0.91x | 0.0120% (7929) |
| Narrow | `sin` | 4.942 ms | 7.618 ms | 0.65x | 0.0487% (32159) |
| Narrow | `cos` | 4.931 ms | 6.879 ms | 0.72x | 0.0492% (32524) |
| Narrow | `tan` | 6.942 ms | 18.066 ms | 0.38x | 0.0972% (64201) |
| Narrow | `atan` | 6.692 ms | 12.256 ms | 0.55x | 0.0121% (8016) |
| Narrow | `atan2` | 10.047 ms | 15.284 ms | 0.66x | 0.0121% (7991) |
| Narrow | `pow` | 22.655 ms | 15.742 ms | 1.44x | 0.0062% (4103) |
| Narrow | `cbrt` | 4.128 ms | 5.045 ms | 0.82x | 0.0008% (518) |
| Narrow | `hypot` | 3.988 ms | 5.652 ms | 0.71x | 0.0008% (534) |
| Narrow | `sinh` | 2.656 ms | 11.795 ms | 0.23x | 0.0487% (32146) |
| Narrow | `cosh` | 5.831 ms | 8.045 ms | 0.72x | 0.0015% (986) |
| Narrow | `tanh` | 10.027 ms | 11.405 ms | 0.88x | 0.0245% (16152) |
| Narrow | `erfc` | 16.566 ms | 16.393 ms | 1.01x | 0.0029% (1935) |
| Wide | `log` | 8.443 ms | 7.021 ms | 1.20x | 0.0008% (525) |
| Wide | `log2` | 8.985 ms | 7.146 ms | 1.26x | 0.0006% (422) |
| Wide | `log10` | 8.986 ms | 7.459 ms | 1.20x | 0.0010% (669) |
| Wide | `log1p` | 14.405 ms | 13.827 ms | 1.04x | 0.0119% (7873) |
| Wide | `exp` | 4.592 ms | 3.073 ms | 1.49x | 0.0007% (475) |
| Wide | `exp2` | 4.858 ms | 3.335 ms | 1.46x | 0.0007% (475) |
| Wide | `expm1` | 6.144 ms | 8.009 ms | 0.77x | 0.0060% (3987) |
| Wide | `sin` | 5.283 ms | 12.280 ms | 0.43x | 0.0483% (31924) |
| Wide | `cos` | 5.284 ms | 12.109 ms | 0.44x | 0.0498% (32891) |
| Wide | `tan` | 9.094 ms | 27.528 ms | 0.33x | 0.0985% (65080) |
| Wide | `atan` | 7.987 ms | 14.859 ms | 0.54x | 0.0123% (8096) |
| Wide | `atan2` | 10.341 ms | 23.110 ms | 0.45x | 0.0120% (7912) |
| Wide | `pow` | 22.947 ms | 17.938 ms | 1.28x | 0.0063% (4161) |
| Wide | `cbrt` | 4.422 ms | 5.128 ms | 0.86x | 0.0008% (524) |
| Wide | `hypot` | 4.273 ms | 5.772 ms | 0.74x | 0.0007% (480) |
| Wide | `sinh` | 10.753 ms | 16.967 ms | 0.63x | 0.0244% (16101) |
| Wide | `cosh` | 6.116 ms | 10.256 ms | 0.60x | 0.0012% (813) |
| Wide | `tanh` | 10.330 ms | 11.722 ms | 0.88x | 0.0239% (15788) |
| Wide | `erfc` | 16.858 ms | 62.175 ms | 0.27x | 0.0032% (2095) |

### miniMD (from bench_minimd)

| Workload | Method | GPU Time | Pos RMSD | Bit-Exact |
| --- | --- | ---: | ---: | --- |
| LJ_32k | Native_FP64 | 45.688 ms | 0.00e+00 | yes |
| EAM_32k | Native_FP64 | 77.957 ms | 0.00e+00 | yes |
| LJ_32k | uFP64 | 32.195 ms | 0.00e+00 | yes |
| EAM_32k | uFP64 | 59.858 ms | 0.00e+00 | yes |
| LJ_32k | uFP64_native | 32.272 ms | 0.00e+00 | yes |
| EAM_32k | uFP64_native | 60.054 ms | 0.00e+00 | yes |
| LJ_32k | uFP64_DualPipe | 26.412 ms | 0.00e+00 | yes |
| EAM_32k | uFP64_DualPipe | 48.122 ms | 0.00e+00 | yes |
| LJ_32k | SoftFloat | 88.028 ms | 0.00e+00 | yes |
| EAM_32k | SoftFloat | 145.035 ms | 0.00e+00 | yes |
| LJ_32k | SoftFloat_Inline | 97.303 ms | 0.00e+00 | yes |
| EAM_32k | SoftFloat_Inline | 174.812 ms | 0.00e+00 | yes |
| LJ_32k | uFP64_fast | 39.892 ms | 1.20e-14 | no |
| EAM_32k | uFP64_fast | 73.294 ms | 7.18e-15 | no |
| LJ_32k | DF64_48b | 28.593 ms | 7.80e-13 | no |
| EAM_32k | DF64_48b | 83.423 ms | 8.04e-13 | no |
| LJ_32k | CCCL_fp32mp2_mid | 11.739 ms | 7.88e-13 | no |
| EAM_32k | CCCL_fp32mp2_mid | 24.076 ms | 8.14e-13 | no |
| LJ_32k | CCCL_fp64emu_high | 74.237 ms | 0.00e+00 | yes |
| EAM_32k | CCCL_fp64emu_high | 146.327 ms | 0.00e+00 | yes |
| LJ_32k | CCCL_fp64emu_unp_mid | 49.847 ms | 9.19e-15 | no |
| EAM_32k | CCCL_fp64emu_unp_mid | 107.802 ms | 2.32e-15 | no |
| LJ_32k | CCCL_fp64emu_unp_high | 55.256 ms | 9.21e-15 | no |
| EAM_32k | CCCL_fp64emu_unp_high | 114.189 ms | 2.32e-15 | no |

### NPB EP (from bench_npb_ep)

| Class | Method | GPU Time | Sum Err | Bit-Exact |
| --- | --- | ---: | ---: | --- |
| B | Native_FP64_libm | 251.556 ms | 4.5e-13 | no |
| B | Native_FP64 | 238.255 ms | 4.5e-13 | yes |
| B | uFP64 | 135.629 ms | 4.5e-13 | yes |
| B | uFP64_native | 137.246 ms | 4.5e-13 | yes |
| B | uFP64_DualPipe | 104.788 ms | 4.5e-13 | yes |
| B | SoftFloat | 442.113 ms | 4.5e-13 | yes |
| B | SoftFloat_Inline | 424.434 ms | 4.5e-13 | yes |
| B | uFP64_fast | 121.834 ms | 7.1e-13 | no |
| B | DF64_48b | 27.770 ms | 4.8e-13 | no |
| B | DF64_48b_fdlibm | 36.082 ms | 5.2e-13 | no |
| B | CCCL_fp32mp2_mid | 21.139 ms | 4.8e-13 | no |
| B | CCCL_fp32mp2_mid_fdlibm | 33.188 ms | 5.0e-13 | no |
| B | CCCL_fp64emu_high | 366.129 ms | 4.5e-13 | yes |
| B | CCCL_fp64emu_unp_mid | 157.715 ms | 5.5e-13 | no |
| B | CCCL_fp64emu_unp_high | 246.091 ms | 4.6e-13 | no |

### Burrau ODE (from bench_chaotic_ode)

| Method | GPU Time | Bit-Exact |
| --- | ---: | --- |
| Native_FP64 | 614.471 ms | yes |
| uFP64 | 522.708 ms | yes |
| uFP64_native | 527.714 ms | yes |
| uFP64_DualPipe | 427.319 ms | yes |
| SoftFloat | 2.049 s | yes |
| SoftFloat_Inline | 1.949 s | yes |
| uFP64_fast | 441.150 ms | no |
| DF64_48b | 117.186 ms | no |
| CCCL_fp32mp2_mid | 115.253 ms | no |
| CCCL_fp64emu_high | 1.570 s | yes |
| CCCL_fp64emu_unp_mid | 997.466 ms | no |
| CCCL_fp64emu_unp_high | 1.051 s | no |

### Stiff ODE (from bench_stiff_ode)

| Problem | Cells | Method | GPU Time | Max Tol Err | Native Share | Bit-Exact |
| --- | ---: | --- | ---: | ---: | ---: | --- |
| E5 | 16384 | Native_FP64 | 90.713 ms | 0.00e+00 | 100% | yes |
| Robertson | 16384 | Native_FP64 | 34.322 ms | 0.00e+00 | 100% | yes |
| E5 | 65536 | Native_FP64 | 337.250 ms | 0.00e+00 | 100% | yes |
| Robertson | 65536 | Native_FP64 | 131.060 ms | 0.00e+00 | 100% | yes |
| E5 | 16384 | uFP64 | 93.458 ms | 0.00e+00 | 0% | yes |
| Robertson | 16384 | uFP64 | 33.475 ms | 0.00e+00 | 0% | yes |
| E5 | 65536 | uFP64 | 368.639 ms | 0.00e+00 | 0% | yes |
| Robertson | 65536 | uFP64 | 108.584 ms | 0.00e+00 | 0% | yes |
| E5 | 16384 | uFP64_native | 91.599 ms | 0.00e+00 | fallback | yes |
| Robertson | 16384 | uFP64_native | 33.357 ms | 0.00e+00 | fallback | yes |
| E5 | 65536 | uFP64_native | 368.406 ms | 0.00e+00 | fallback | yes |
| Robertson | 65536 | uFP64_native | 108.557 ms | 0.00e+00 | fallback | yes |
| E5 | 16384 | uFP64_DualPipe | 89.118 ms | 0.00e+00 | 34.4% | yes |
| Robertson | 16384 | uFP64_DualPipe | 35.140 ms | 0.00e+00 | 33.3% (1:2 warp split) | yes |
| E5 | 65536 | uFP64_DualPipe | 228.642 ms | 0.00e+00 | 67.2% | yes |
| Robertson | 65536 | uFP64_DualPipe | 73.565 ms | 0.00e+00 | 33.3% (1:2 warp split) | yes |
| E5 | 16384 | SoftFloat | 292.171 ms | 0.00e+00 | 0% | yes |
| Robertson | 16384 | SoftFloat | 105.891 ms | 0.00e+00 | 0% | yes |
| E5 | 65536 | SoftFloat | 889.388 ms | 0.00e+00 | 0% | yes |
| Robertson | 65536 | SoftFloat | 256.085 ms | 0.00e+00 | 0% | yes |
| E5 | 16384 | SoftFloat_Inline | 452.078 ms | 0.00e+00 | 0% | yes |
| Robertson | 16384 | SoftFloat_Inline | 151.336 ms | 0.00e+00 | 0% | yes |
| E5 | 65536 | SoftFloat_Inline | 1.664 s | 0.00e+00 | 0% | yes |
| Robertson | 65536 | SoftFloat_Inline | 566.295 ms | 0.00e+00 | 0% | yes |
| E5 | 16384 | uFP64_fast | 75.672 ms | 1.83e+05 | 0% | no |
| Robertson | 16384 | uFP64_fast | 25.765 ms | 3.45e-03 | 0% | no |
| E5 | 65536 | uFP64_fast | 293.411 ms | 1.96e+05 | 0% | no |
| Robertson | 65536 | uFP64_fast | 81.967 ms | 3.45e-03 | 0% | no |
| E5 | 16384 | DF64_48b | 22.756 ms | 4.33e+06 | 0% | no |
| Robertson | 16384 | DF64_48b | 9.615 ms | 3.68e-03 | 0% | no |
| E5 | 65536 | DF64_48b | 71.202 ms | 5.11e+06 | 0% | no |
| Robertson | 65536 | DF64_48b | 29.303 ms | 3.92e-03 | 0% | no |
| E5 | 16384 | CCCL_fp32mp2_mid | 17.290 ms | 5.93e+06 | 0% | no |
| Robertson | 16384 | CCCL_fp32mp2_mid | 7.335 ms | 3.77e-03 | 0% | no |
| E5 | 65536 | CCCL_fp32mp2_mid | 55.737 ms | 6.35e+06 | 0% | no |
| Robertson | 65536 | CCCL_fp32mp2_mid | 21.823 ms | 4.56e-03 | 0% | no |
| E5 | 16384 | CCCL_fp64emu_high | 237.856 ms | 0.00e+00 | 0% | yes |
| Robertson | 16384 | CCCL_fp64emu_high | 83.167 ms | 0.00e+00 | 0% | yes |
| E5 | 65536 | CCCL_fp64emu_high | 887.277 ms | 0.00e+00 | 0% | yes |
| Robertson | 65536 | CCCL_fp64emu_high | 259.799 ms | 0.00e+00 | 0% | yes |
| E5 | 16384 | CCCL_fp64emu_unp_mid | 97.131 ms | 1.83e+05 | 0% | no |
| Robertson | 16384 | CCCL_fp64emu_unp_mid | 34.495 ms | 3.45e-03 | 0% | no |
| E5 | 65536 | CCCL_fp64emu_unp_mid | 370.040 ms | 1.96e+05 | 0% | no |
| Robertson | 65536 | CCCL_fp64emu_unp_mid | 109.316 ms | 3.45e-03 | 0% | no |
| E5 | 16384 | CCCL_fp64emu_unp_high | 123.212 ms | 1.83e+05 | 0% | no |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 43.889 ms | 3.45e-03 | 0% | no |
| E5 | 65536 | CCCL_fp64emu_unp_high | 458.897 ms | 1.96e+05 | 0% | no |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 138.330 ms | 3.45e-03 | 0% | no |

### orient2d (from bench_orient2d)

| Input | TwoSum | Method | GPU Time | Wrong Signs | Verdict |
| --- | --- | --- | ---: | ---: | --- |
| NearCollinear | inline | `Native_FP64` | 1.891 ms | 0 | PASS |
| WideNearCollinear | inline | `Native_FP64` | 1.891 ms | 0 | PASS |
| NearCollinear | call | `Native_FP64` | 1.915 ms | 0 | PASS |
| WideNearCollinear | call | `Native_FP64` | 1.915 ms | 0 | PASS |
| NearCollinear | inline | `uFP64` | 2.179 ms | 0 | PASS |
| WideNearCollinear | inline | `uFP64` | 2.166 ms | 0 | PASS |
| NearCollinear | call | `uFP64` | 2.381 ms | 0 | PASS |
| WideNearCollinear | call | `uFP64` | 2.359 ms | 0 | PASS |
| NearCollinear | inline | `uFP64_native` | 2.070 ms | 0 | PASS |
| WideNearCollinear | inline | `uFP64_native` | 2.077 ms | 0 | PASS |
| NearCollinear | call | `uFP64_native` | 2.357 ms | 0 | PASS |
| WideNearCollinear | call | `uFP64_native` | 2.351 ms | 0 | PASS |
| NearCollinear | inline | `uFP64_DualPipe` | 1.644 ms | 0 | PASS |
| WideNearCollinear | inline | `uFP64_DualPipe` | 1.627 ms | 0 | PASS |
| NearCollinear | call | `uFP64_DualPipe` | 1.582 ms | 0 | PASS |
| WideNearCollinear | call | `uFP64_DualPipe` | 1.589 ms | 0 | PASS |
| NearCollinear | inline | `SoftFloat` | 3.365 ms | 0 | PASS |
| WideNearCollinear | inline | `SoftFloat` | 2.651 ms | 0 | PASS |
| NearCollinear | call | `SoftFloat` | 3.527 ms | 0 | PASS |
| WideNearCollinear | call | `SoftFloat` | 2.790 ms | 0 | PASS |
| NearCollinear | inline | `SoftFloat_Inline` | 6.802 ms | 0 | PASS |
| WideNearCollinear | inline | `SoftFloat_Inline` | 6.242 ms | 0 | PASS |
| NearCollinear | call | `SoftFloat_Inline` | 3.337 ms | 0 | PASS |
| WideNearCollinear | call | `SoftFloat_Inline` | 2.558 ms | 0 | PASS |
| NearCollinear | inline | `uFP64_fast` | 2.221 ms | 0 | PASS |
| WideNearCollinear | inline | `uFP64_fast` | 2.263 ms | 0 | PASS |
| NearCollinear | call | `uFP64_fast` | 2.481 ms | 0 | PASS |
| WideNearCollinear | call | `uFP64_fast` | 2.498 ms | 0 | PASS |
| NearCollinear | inline | `DF64_48b` | 556.548 us | 581475 | FAIL |
| WideNearCollinear | inline | `DF64_48b` | 544.066 us | 931956 | FAIL |
| NearCollinear | call | `DF64_48b` | 1.264 ms | 581475 | FAIL |
| WideNearCollinear | call | `DF64_48b` | 1.262 ms | 931956 | FAIL |
| NearCollinear | inline | `TF72_72b` | 1.311 ms | 99926 | FAIL |
| WideNearCollinear | inline | `TF72_72b` | 1.296 ms | 931956 | FAIL |
| NearCollinear | call | `TF72_72b` | 2.330 ms | 99926 | FAIL |
| WideNearCollinear | call | `TF72_72b` | 2.329 ms | 931956 | FAIL |
| NearCollinear | inline | `CCCL_fp32mp2_mid` | 332.638 us | 609265 | FAIL |
| WideNearCollinear | inline | `CCCL_fp32mp2_mid` | 325.534 us | 931956 | FAIL |
| NearCollinear | call | `CCCL_fp32mp2_mid` | 1.338 ms | 609265 | FAIL |
| WideNearCollinear | call | `CCCL_fp32mp2_mid` | 1.338 ms | 931956 | FAIL |
| NearCollinear | inline | `CCCL_fp32mp2_high` | 565.782 us | 636353 | FAIL |
| WideNearCollinear | inline | `CCCL_fp32mp2_high` | 569.523 us | 931956 | FAIL |
| NearCollinear | call | `CCCL_fp32mp2_high` | 1.350 ms | 636353 | FAIL |
| WideNearCollinear | call | `CCCL_fp32mp2_high` | 1.348 ms | 931956 | FAIL |
| NearCollinear | inline | `CCCL_fp64emu_mid` | 2.105 ms | 408 | FAIL |
| WideNearCollinear | inline | `CCCL_fp64emu_mid` | 2.078 ms | 442 | FAIL |
| NearCollinear | call | `CCCL_fp64emu_mid` | 2.357 ms | 408 | FAIL |
| WideNearCollinear | call | `CCCL_fp64emu_mid` | 2.307 ms | 442 | FAIL |
| NearCollinear | inline | `CCCL_fp64emu_high` | 3.989 ms | 2954 | FAIL |
| WideNearCollinear | inline | `CCCL_fp64emu_high` | 4.175 ms | 0 | PASS |
| NearCollinear | call | `CCCL_fp64emu_high` | 3.926 ms | 2954 | FAIL |
| WideNearCollinear | call | `CCCL_fp64emu_high` | 4.116 ms | 0 | PASS |
| NearCollinear | inline | `CCCL_fp64emu_unp_mid` | 1.843 ms | 34452 | FAIL |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_mid` | 1.828 ms | 204580 | FAIL |
| NearCollinear | call | `CCCL_fp64emu_unp_mid` | 4.619 ms | 34452 | FAIL |
| WideNearCollinear | call | `CCCL_fp64emu_unp_mid` | 4.616 ms | 204580 | FAIL |
| NearCollinear | inline | `CCCL_fp64emu_unp_high` | 2.452 ms | 137569 | FAIL |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_high` | 2.449 ms | 425368 | FAIL |
| NearCollinear | call | `CCCL_fp64emu_unp_high` | 4.643 ms | 137569 | FAIL |
| WideNearCollinear | call | `CCCL_fp64emu_unp_high` | 4.642 ms | 425368 | FAIL |
| NearCollinear | inline | `FP32_Expansion` | 2.484 ms | 0 | PASS |
| WideNearCollinear | inline | `FP32_Expansion` | 6.690 ms | 931956 | FAIL |
| NearCollinear | inline | `Int128_Bounded` | 100.651 us | 0 | PASS |
| WideNearCollinear | inline | `Int128_Bounded` | 100.624 us | 931956 | FAIL |

### Workloads bench_poly15 (from bench_workloads)

| Input | Method | GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| --- | --- | ---: | ---: | ---: | --- |
| Uniform | Native_FP64_Horner | 2.334 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | Native_FP64_Horner | 2.334 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | Native_FP64_Horner | 2.334 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | Native_FP64_Horner | 2.334 ms | 0.00e+00 | 0.00e+00 | PASS |
| Uniform | Native_FP64_PS | 2.543 ms | 7.06e-16 | 7.06e-16 | PASS |
| RandomOutliers_0.1% | Native_FP64_PS | 2.544 ms | 7.06e-16 | 7.06e-16 | PASS |
| RandomOutliers_1% | Native_FP64_PS | 2.543 ms | 7.06e-16 | 7.06e-16 | PASS |
| RandomOutliers_5% | Native_FP64_PS | 2.543 ms | 7.06e-16 | 7.06e-16 | PASS |
| Uniform | uFP64_Horner | 2.882 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_Horner | 2.894 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_Horner | 2.910 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_Horner | 2.925 ms | 0.00e+00 | 0.00e+00 | PASS |
| Uniform | uFP64_Horner_DualPipe | 1.545 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 1.545 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_Horner_DualPipe | 1.551 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_Horner_DualPipe | 1.560 ms | 0.00e+00 | 0.00e+00 | PASS |
| Uniform | TF72_Kouya26_72b | 2.895 ms | 1.09e-15 | 1.09e-15 | PASS |
| RandomOutliers_0.1% | TF72_Kouya26_72b | 2.894 ms | 1.09e-15 | 1.09e-15 | PASS |
| RandomOutliers_1% | TF72_Kouya26_72b | 2.895 ms | 1.09e-15 | 1.09e-15 | PASS |
| RandomOutliers_5% | TF72_Kouya26_72b | 2.897 ms | 1.09e-15 | 1.09e-15 | PASS |
| Uniform | DF64_Opt_48b | 1.480 ms | 9.18e-15 | 9.18e-15 | PASS |
| RandomOutliers_0.1% | DF64_Opt_48b | 1.470 ms | 9.18e-15 | 9.18e-15 | PASS |
| RandomOutliers_1% | DF64_Opt_48b | 1.470 ms | 9.18e-15 | 9.18e-15 | PASS |
| RandomOutliers_5% | DF64_Opt_48b | 1.470 ms | 9.18e-15 | 9.18e-15 | PASS |
| Uniform | CCCL_fp32mp2_mid | 769.809 us | 9.52e-15 | 9.52e-15 | PASS |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid | 769.296 us | 9.52e-15 | 9.52e-15 | PASS |
| RandomOutliers_1% | CCCL_fp32mp2_mid | 771.261 us | 9.52e-15 | 9.52e-15 | PASS |
| RandomOutliers_5% | CCCL_fp32mp2_mid | 771.014 us | 9.52e-15 | 9.52e-15 | PASS |
| Uniform | CCCL_fp64emu_unp_mid | 3.196 ms | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 3.196 ms | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_1% | CCCL_fp64emu_unp_mid | 3.197 ms | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_5% | CCCL_fp64emu_unp_mid | 3.195 ms | 9.24e-16 | 9.24e-16 | PASS |
| Uniform | CCCL_fp64emu_unp_high | 7.634 ms | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 7.643 ms | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_1% | CCCL_fp64emu_unp_high | 7.662 ms | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_5% | CCCL_fp64emu_unp_high | 7.693 ms | 9.24e-16 | 9.24e-16 | PASS |
| Uniform | BFP64_Horner_58b | 635.078 us | 9.82e-16 | 9.82e-16 | PASS |
| RandomOutliers_0.1% | BFP64_Horner_58b | 1.099 ms | 9.82e-16 | 9.82e-16 | PASS |
| RandomOutliers_1% | BFP64_Horner_58b | 2.508 ms | 9.82e-16 | 9.82e-16 | PASS |
| RandomOutliers_5% | BFP64_Horner_58b | 3.747 ms | 7.25e-16 | 7.25e-16 | PASS |
| Uniform | BFP64_PS_58b | 560.278 us | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_0.1% | BFP64_PS_58b | 1.036 ms | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_1% | BFP64_PS_58b | 2.472 ms | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_5% | BFP64_PS_58b | 3.742 ms | 8.70e-16 | 8.70e-16 | PASS |
| Uniform | BFP64_DualPipe | 503.935 us | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_0.1% | BFP64_DualPipe | 956.685 us | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_1% | BFP64_DualPipe | 2.196 ms | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_5% | BFP64_DualPipe | 3.214 ms | 8.70e-16 | 8.70e-16 | PASS |
| Uniform | TC_FP64_32lane | 1.298 ms | 1.06e-15 | 1.06e-15 | PASS |

### Workloads bench_stencil27 (from bench_workloads)

| Input | Method | GPU Time | Max Hybrid Err | Verdict |
| --- | --- | ---: | ---: | --- |
| Smooth | Native_FP64_ZStream | 1.878 ms | 0.00e+00 | PASS |
| RandomOutliers_0.1% | Native_FP64_ZStream | 1.876 ms | 0.00e+00 | PASS |
| RandomOutliers_1% | Native_FP64_ZStream | 1.876 ms | 0.00e+00 | PASS |
| RandomOutliers_5% | Native_FP64_ZStream | 1.876 ms | 0.00e+00 | PASS |
| Smooth | uFP64_ZStream | 3.223 ms | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_ZStream | 3.224 ms | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_ZStream | 3.223 ms | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_ZStream | 3.219 ms | 0.00e+00 | PASS |
| Smooth | uFP64_ZStream_DualPipe | 1.900 ms | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 1.900 ms | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_ZStream_DualPipe | 1.900 ms | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_ZStream_DualPipe | 1.900 ms | 0.00e+00 | PASS |
| Smooth | CCCL_fp64emu_unp_mid | 2.976 ms | 3.89e-16 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 2.982 ms | 8.73e-16 | PASS |
| RandomOutliers_1% | CCCL_fp64emu_unp_mid | 2.979 ms | 9.52e-16 | PASS |
| RandomOutliers_5% | CCCL_fp64emu_unp_mid | 2.975 ms | 1.10e-15 | PASS |
| Smooth | BFP64_ZStream_58b | 732.950 us | 1.67e-15 | PASS |
| RandomOutliers_0.1% | BFP64_ZStream_58b | 4.516 ms | 1.67e-15 | PASS |
| RandomOutliers_1% | BFP64_ZStream_58b | 4.900 ms | 0.00e+00 | PASS |
| RandomOutliers_5% | BFP64_ZStream_58b | 4.900 ms | 0.00e+00 | PASS |
| Smooth | BFP64_DualPipe | 675.694 us | 1.67e-15 | PASS |
| RandomOutliers_0.1% | BFP64_DualPipe | 3.902 ms | 1.67e-15 | PASS |
| RandomOutliers_1% | BFP64_DualPipe | 4.170 ms | 0.00e+00 | PASS |
| RandomOutliers_5% | BFP64_DualPipe | 4.172 ms | 0.00e+00 | PASS |
| Smooth | TC_FP64_ZStream | 891.703 us | 9.09e-16 | PASS |

### Workloads bench_nbody (from bench_workloads)

| Input | Method | GPU Time | Max Rel Err | Verdict |
| --- | --- | ---: | ---: | --- |
| Uniform | Native_FP64_Tiled | 23.036 ms | 0.00e+00 | PASS |
| RandomOutliers_0.1% | Native_FP64_Tiled | 23.033 ms | 0.00e+00 | PASS |
| RandomOutliers_1% | Native_FP64_Tiled | 23.033 ms | 0.00e+00 | PASS |
| RandomOutliers_5% | Native_FP64_Tiled | 23.033 ms | 0.00e+00 | PASS |
| Uniform | Native_FP64_Cubic | 17.265 ms | 3.27e-11 | PASS |
| RandomOutliers_0.1% | Native_FP64_Cubic | 17.266 ms | 1.46e-12 | PASS |
| RandomOutliers_1% | Native_FP64_Cubic | 17.266 ms | 1.50e-11 | PASS |
| RandomOutliers_5% | Native_FP64_Cubic | 17.266 ms | 9.68e-12 | PASS |
| Uniform | uFP64_SplitK | 16.568 ms | 3.29e-11 | PASS |
| RandomOutliers_0.1% | uFP64_SplitK | 16.866 ms | 1.80e-12 | PASS |
| RandomOutliers_1% | uFP64_SplitK | 16.992 ms | 1.55e-11 | PASS |
| RandomOutliers_5% | uFP64_SplitK | 17.088 ms | 9.83e-12 | PASS |
| Uniform | DF64_Opt_48b_Tiled | 4.191 ms | 7.21e-09 | FAIL |
| RandomOutliers_0.1% | DF64_Opt_48b_Tiled | 4.193 ms | 6.99e-09 | FAIL |
| RandomOutliers_1% | DF64_Opt_48b_Tiled | 4.195 ms | 1.64e-08 | FAIL |
| RandomOutliers_5% | DF64_Opt_48b_Tiled | 4.195 ms | 3.02e-08 | FAIL |
| Uniform | CCCL_fp32mp2_mid | 4.115 ms | 6.45e-10 | FAIL |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid | 4.119 ms | 9.80e-11 | FAIL |
| RandomOutliers_1% | CCCL_fp32mp2_mid | 4.121 ms | 8.78e-10 | FAIL |
| RandomOutliers_5% | CCCL_fp32mp2_mid | 4.123 ms | 2.21e-10 | FAIL |
| Uniform | CCCL_fp64emu_unp_mid | 30.846 ms | 1.09e-11 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 30.837 ms | 1.67e-12 | PASS |
| RandomOutliers_1% | CCCL_fp64emu_unp_mid | 30.838 ms | 1.98e-11 | PASS |
| RandomOutliers_5% | CCCL_fp64emu_unp_mid | 30.840 ms | 1.68e-11 | PASS |
| Uniform | BFP64_Cubic_58b | 3.659 ms | 4.10e-11 | PASS |
| RandomOutliers_0.1% | BFP64_Cubic_58b | 7.073 ms | 1.84e-12 | PASS |
| RandomOutliers_1% | BFP64_Cubic_58b | 15.142 ms | 4.38e-12 | PASS |
| RandomOutliers_5% | BFP64_Cubic_58b | 17.339 ms | 1.19e-11 | PASS |
| Uniform | BFP64_DualPipe | 3.693 ms | 1.59e-11 | PASS |
| RandomOutliers_0.1% | BFP64_DualPipe | 7.142 ms | 2.17e-12 | PASS |
| RandomOutliers_1% | BFP64_DualPipe | 15.446 ms | 3.43e-11 | PASS |
| RandomOutliers_5% | BFP64_DualPipe | 16.958 ms | 1.27e-11 | PASS |

### Workloads bench_fir64 (from bench_workloads)

| Input | Method | GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| --- | --- | ---: | ---: | ---: | --- |
| Smooth | Native_FP64 | 4.387 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | Native_FP64 | 4.385 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | Native_FP64 | 4.386 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | Native_FP64 | 4.385 ms | 0.00e+00 | 0.00e+00 | PASS |
| Smooth | uFP64 | 5.884 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64 | 5.932 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64 | 6.010 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64 | 6.205 ms | 0.00e+00 | 0.00e+00 | PASS |
| Smooth | uFP64_DualPipe | 3.281 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_DualPipe | 3.294 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_DualPipe | 3.336 ms | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_DualPipe | 3.434 ms | 0.00e+00 | 0.00e+00 | PASS |
| Smooth | TF72_Kouya26_72b | 58.193 ms | 4.06e-11 | 8.88e-16 | PASS |
| RandomOutliers_0.1% | TF72_Kouya26_72b | 58.191 ms | 4.06e-11 | 6.69e-14 | PASS |
| Smooth | CCCL_fp64emu_unp_mid | 6.200 ms | 4.05e-11 | 8.88e-16 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 6.252 ms | 4.05e-11 | 6.68e-14 | PASS |
| Smooth | BFP64_58b | 1.101 ms | 2.69e-09 | 1.11e-15 | PASS |
| RandomOutliers_0.1% | BFP64_58b | 6.759 ms | 2.69e-09 | 1.11e-15 | PASS |
| RandomOutliers_1% | BFP64_58b | 9.514 ms | 1.41e-13 | 5.55e-16 | PASS |
| Smooth | TC_FP64_MMA_S8 | 707.172 us | 4.52e-10 | 8.88e-16 | PASS |
| Smooth | Ozaki2_CRT_S8 | 746.879 us | 6.40e-11 | 8.88e-16 | PASS |
| Smooth | DualPipe_TC_Nat | 682.912 us | 4.52e-10 | 8.88e-16 | PASS |

### CCCL lib bench_cccl_lib_ops (from bench_cccl_lib)

| Op | GPU Time | Elem/s |
| --- | ---: | ---: |
| add | 2.911 ms | 100.864G |
| mul | 2.457 ms | 119.493G |
| fma | 5.875 ms | 49.971G |
| div | 1.131 ms | 64.906G |
| sqrt | 1.214 ms | 60.485G |
| rsqrt | 2.367 ms | 31.011G |

### CCCL lib bench_cccl_lib_minimd (from bench_cccl_lib)

| Workload | GPU Time |
| --- | ---: |
| LJ_32k | 97.677 ms |
| EAM_32k | 178.430 ms |

### CCCL lib bench_cccl_lib_npb_ep (from bench_cccl_lib)

| Class | GPU Time | Elem/s |
| --- | ---: | ---: |
| B | 467.349 ms | 4.595G |

### CCCL lib bench_cccl_lib_chaotic_ode (from bench_cccl_lib)

| GPU Time |
| ---: |
| 1.914 s |

### CCCL lib bench_cccl_lib_stiff_ode (from bench_cccl_lib)

| Problem | Cells | GPU Time |
| --- | ---: | ---: |
| E5 | 16384 | 240.235 ms |
| Robertson | 16384 | 88.720 ms |
| E5 | 65536 | 868.372 ms |
| Robertson | 65536 | 273.684 ms |

### CCCL lib bench_cccl_lib_orient2d (from bench_cccl_lib)

| Input | TwoSum | GPU Time | Elem/s | Wrong Signs | Verdict |
| --- | --- | ---: | ---: | ---: | --- |
| Random | inline | 4.441 ms | 236.117M | 0 | PASS |
| NearCollinear | inline | 4.448 ms | 235.766M | 2954 | FAIL |
| WideNearCollinear | inline | 4.658 ms | 225.125M | 0 | PASS |
| Random | call | 7.904 ms | 132.672M | 0 | PASS |
| NearCollinear | call | 7.907 ms | 132.615M | 2954 | FAIL |
| WideNearCollinear | call | 7.960 ms | 131.724M | 0 | PASS |

