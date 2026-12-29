### DGEMM (N = 4096, from bench_dgemm, median ± half-range over 3 runs)

| Method | Dist | GPU Time | ExactMatch | ExactULP | ExactFrobErr | GradeARatio | KOrderExact | FallbackCells |
| --- | --- | ---: | --- | ---: | ---: | ---: | --- | ---: |
| `cuBLAS_Native_FP64` | Uniform | 80.780 ms (±0.309) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `cuBLAS_Native_FP64` | WideRange | 80.775 ms (±0.133) | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `cuBLAS_Native_FP64` | DiagScale | 80.778 ms (±0.133) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `cuBLAS_Bal_Native_FP64` | Uniform | 81.284 ms (±0.015) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `cuBLAS_Bal_Native_FP64` | WideRange | 81.282 ms (±0.008) | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `cuBLAS_Bal_Native_FP64` | DiagScale | 81.290 ms (±0.018) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `cuBLAS_FP64_Emu_Dynamic` | Uniform | 7.356 ms (±0.045) | no | 1 | 8.11e-17 | 6.60e-02 | no | - |
| `cuBLAS_FP64_Emu_Dynamic` | WideRange | 81.174 ms (±0.169) | no | 2570304580 | 2.08e-15 | 2.67e+00 | no | - |
| `cuBLAS_FP64_Emu_Dynamic` | DiagScale | 81.178 ms (±0.174) | no | 95100722 | 2.08e-15 | 2.61e+00 | no | - |
| `cuBLAS_Bal_Emu_Dynamic` | Uniform | 7.885 ms (±0.049) | no | 1 | 8.11e-17 | 6.60e-02 | no | - |
| `cuBLAS_Bal_Emu_Dynamic` | WideRange | 7.886 ms (±0.045) | no | 42 | 8.11e-17 | 6.59e-02 | no | - |
| `cuBLAS_Bal_Emu_Dynamic` | DiagScale | 7.878 ms (±0.038) | no | 1 | 8.11e-17 | 6.60e-02 | no | - |
| `cuBLAS_FP64_Emu_Fixed55` | Uniform | 4.425 ms (±0.047) | no | 1 | 8.11e-17 | 6.60e-02 | no | - |
| `cuBLAS_FP64_Emu_Fixed55` | WideRange | 3.981 ms (±0.012) | no | 9252964132471780675 | 9.84e-01 | 4.98e+14 | no | - |
| `cuBLAS_FP64_Emu_Fixed55` | DiagScale | 4.264 ms (±0.033) | no | 9256933786363036165 | 5.18e-01 | 2.57e+14 | no | - |
| `cuBLAS_FP64_Emu_Fixed64` | Uniform | 5.594 ms (±0.054) | no | 1 | 8.16e-17 | 6.59e-02 | no | - |
| `cuBLAS_FP64_Emu_Fixed64` | WideRange | 5.572 ms (±0.038) | no | 9219256747677602438 | 2.21e-02 | 1.54e+13 | no | - |
| `cuBLAS_FP64_Emu_Fixed64` | DiagScale | 5.613 ms (±0.036) | no | 9232785140544260605 | 6.80e-02 | 3.88e+13 | no | - |
| `cuBLAS_FP64_Emu_Fixed72` | Uniform | 7.367 ms (±0.027) | no | 1 | 8.16e-17 | 6.59e-02 | no | - |
| `cuBLAS_FP64_Emu_Fixed72` | WideRange | 7.382 ms (±0.023) | no | 9141832146177546933 | 8.66e-05 | 5.82e+10 | no | - |
| `cuBLAS_FP64_Emu_Fixed72` | DiagScale | 7.402 ms (±0.022) | no | 9154834301217070435 | 2.66e-04 | 1.64e+11 | no | - |
| `cuBLAS_Bal_Emu_Fixed55` | Uniform | 4.897 ms (±0.028) | no | 1 | 8.11e-17 | 6.60e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed55` | WideRange | 4.904 ms (±0.027) | no | 105009 | 8.11e-17 | 6.59e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed55` | DiagScale | 4.909 ms (±0.021) | no | 1 | 8.11e-17 | 6.60e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed64` | Uniform | 6.028 ms (±0.015) | no | 1 | 8.16e-17 | 6.59e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed64` | WideRange | 6.033 ms (±0.013) | no | 1 | 8.16e-17 | 6.55e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed64` | DiagScale | 6.036 ms (±0.013) | no | 1 | 8.16e-17 | 6.59e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed72` | Uniform | 7.842 ms (±0.049) | no | 1 | 8.16e-17 | 6.59e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed72` | WideRange | 7.846 ms (±0.040) | no | 1 | 8.16e-17 | 6.55e-02 | no | - |
| `cuBLAS_Bal_Emu_Fixed72` | DiagScale | 7.851 ms (±0.034) | no | 1 | 8.16e-17 | 6.59e-02 | no | - |
| `Native_FP64` | Uniform | 70.809 ms (±0.002) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `Native_FP64` | WideRange | 70.812 ms (±0.016) | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `Native_FP64` | DiagScale | 70.451 ms (±0.008) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `uFP64` | Uniform | 92.815 ms (±0.567) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `uFP64` | WideRange | 93.011 ms (±0.288) | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `uFP64` | DiagScale | 93.039 ms (±0.127) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `DualPipe_BitExact` | Uniform | 54.550 ms (±0.676) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `DualPipe_BitExact` | WideRange | 54.582 ms (±0.340) | no | 2570304580 | 2.14e-15 | 2.67e+00 | yes | - |
| `DualPipe_BitExact` | DiagScale | 54.503 ms (±0.188) | no | 95100722 | 2.14e-15 | 2.61e+00 | yes | - |
| `GradeA_TC_uFP64` | Uniform | 6.150 ms (±0.062) | yes | 0 | 0.00e+00 | 0.00e+00 | no | - |
| `GradeA_TC_uFP64` | WideRange | 6.167 ms (±0.048) | yes | 0 | 0.00e+00 | 0.00e+00 | no | - |
| `GradeA_TC_uFP64` | DiagScale | 6.145 ms (±0.040) | yes | 0 | 0.00e+00 | 0.00e+00 | no | - |
| `Exact_TC_uFP64` | Uniform | 6.374 ms (±0.020) | yes | 0 | 0.00e+00 | 0.00e+00 | no | 0 |
| `Exact_TC_uFP64` | WideRange | 6.403 ms (±0.021) | yes | 0 | 0.00e+00 | 0.00e+00 | no | 0 |
| `Exact_TC_uFP64` | DiagScale | 6.367 ms (±0.016) | yes | 0 | 0.00e+00 | 0.00e+00 | no | 0 |

### DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm, median ± half-range over 3 runs)

| Method | Dist | GPU Time | ExactMatch | ExactULP | GradeARatio | FallbackCells |
| --- | --- | ---: | --- | ---: | ---: | ---: |
| `cuBLAS_Native_FP64` | Demmel_2b | 1.312 ms (±0.001) | no | 7 | 4.89e+00 | - |
| `cuBLAS_Native_FP64` | Demmel_2c | 1.313 ms (±0.003) | no | 575398 | 1.81e+00 | - |
| `cuBLAS_Bal_Native_FP64` | Demmel_2b | 1.353 ms (±0.001) | no | 7 | 4.89e+00 | - |
| `cuBLAS_Bal_Native_FP64` | Demmel_2c | 1.353 ms (±0.001) | no | 575398 | 1.81e+00 | - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2b | 1.410 ms (±0.003) | no | 11 | 6.34e+00 | - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2c | 1.410 ms (±0.003) | no | 1771590 | 2.47e+00 | - |
| `cuBLAS_Bal_Emu_Dynamic` | Demmel_2b | 1.442 ms (±0.004) | no | 11 | 6.34e+00 | - |
| `cuBLAS_Bal_Emu_Dynamic` | Demmel_2c | 1.441 ms (±0.000) | no | 1771590 | 2.47e+00 | - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2b | 174.52 us (±0.08) | no | 2189185967831364 | 1.20e+15 | - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2c | 174.50 us (±0.12) | no | 9299460800117310732 | 4.47e+14 | - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2b | 243.72 us (±0.11) | no | 54512298329158 | 4.92e+13 | - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2c | 243.84 us (±0.24) | no | 9219611030913925198 | 6.02e+13 | - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2b | 348.66 us (±0.47) | no | 170113521696 | 1.36e+11 | - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2c | 348.32 us (±0.59) | no | 9138483877735346903 | 2.06e+11 | - |
| `cuBLAS_Bal_Emu_Fixed55` | Demmel_2b | 202.78 us (±0.40) | no | 2189185967831364 | 1.20e+15 | - |
| `cuBLAS_Bal_Emu_Fixed55` | Demmel_2c | 202.77 us (±0.40) | no | 9300941792904889573 | 4.60e+14 | - |
| `cuBLAS_Bal_Emu_Fixed64` | Demmel_2b | 271.66 us (±0.34) | no | 54512298329158 | 4.92e+13 | - |
| `cuBLAS_Bal_Emu_Fixed64` | Demmel_2c | 271.47 us (±0.24) | no | 9218261963072126006 | 6.01e+13 | - |
| `cuBLAS_Bal_Emu_Fixed72` | Demmel_2b | 376.10 us (±0.90) | no | 170113521696 | 1.36e+11 | - |
| `cuBLAS_Bal_Emu_Fixed72` | Demmel_2c | 375.97 us (±0.97) | no | 9137236582406117397 | 2.07e+11 | - |
| `Native_FP64` | Demmel_2b | 1.280 ms (±0.001) | no | 32 | 1.90e+01 | - |
| `Native_FP64` | Demmel_2c | 1.280 ms (±0.000) | no | 2961475 | 4.14e+00 | - |
| `uFP64` | Demmel_2b | 8.072 ms (±0.002) | no | 32 | 1.90e+01 | - |
| `uFP64` | Demmel_2c | 8.898 ms (±0.002) | no | 2961475 | 4.14e+00 | - |
| `DualPipe_BitExact` | Demmel_2b | 3.931 ms (±0.000) | no | 32 | 1.90e+01 | - |
| `DualPipe_BitExact` | Demmel_2c | 4.315 ms (±0.001) | no | 2961475 | 4.14e+00 | - |
| `GradeA_TC_uFP64` | Demmel_2b | 31.852 ms (±0.091) | yes | 0 | 0.00e+00 | - |
| `GradeA_TC_uFP64` | Demmel_2c | 33.151 ms (±0.088) | yes | 0 | 0.00e+00 | - |
| `Exact_TC_uFP64` | Demmel_2b | 37.654 ms (±0.073) | yes | 0 | 0.00e+00 | 0 |
| `Exact_TC_uFP64` | Demmel_2c | 39.142 ms (±0.084) | yes | 0 | 0.00e+00 | 0 |

### DGEMM outlier/band/K sweep (from bench_dgemm, median ± half-range over 3 runs)

| Case | Method | GPU Time | FallbackCells |
| --- | --- | ---: | ---: |
| Outlier_0.1% | `cuBLAS_Native_FP64` | 10.415 ms (±0.016) | - |
| Outlier_1% | `cuBLAS_Native_FP64` | 10.362 ms (±0.000) | - |
| Outlier_5% | `cuBLAS_Native_FP64` | 10.363 ms (±0.000) | - |
| Bands_2 | `cuBLAS_Native_FP64` | 10.363 ms (±0.001) | - |
| Bands_4 | `cuBLAS_Native_FP64` | 10.363 ms (±0.001) | - |
| Bands_8 | `cuBLAS_Native_FP64` | 10.363 ms (±0.001) | - |
| K8192_Uniform | `cuBLAS_Native_FP64` | 41.392 ms (±0.003) | - |
| Outlier_0.1% | `cuBLAS_FP64_Emu_Dynamic` | 1.492 ms (±0.006) | - |
| Outlier_1% | `cuBLAS_FP64_Emu_Dynamic` | 1.492 ms (±0.006) | - |
| Outlier_5% | `cuBLAS_FP64_Emu_Dynamic` | 1.492 ms (±0.005) | - |
| Bands_2 | `cuBLAS_FP64_Emu_Dynamic` | 1.494 ms (±0.005) | - |
| Bands_4 | `cuBLAS_FP64_Emu_Dynamic` | 1.119 ms (±0.005) | - |
| Bands_8 | `cuBLAS_FP64_Emu_Dynamic` | 1.101 ms (±0.004) | - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Dynamic` | 5.430 ms (±0.017) | - |
| Outlier_0.1% | `cuBLAS_FP64_Emu_Fixed55` | 746.88 us (±1.60) | - |
| Outlier_1% | `cuBLAS_FP64_Emu_Fixed55` | 746.55 us (±1.84) | - |
| Outlier_5% | `cuBLAS_FP64_Emu_Fixed55` | 746.85 us (±1.85) | - |
| Bands_2 | `cuBLAS_FP64_Emu_Fixed55` | 747.34 us (±2.05) | - |
| Bands_4 | `cuBLAS_FP64_Emu_Fixed55` | 747.74 us (±1.61) | - |
| Bands_8 | `cuBLAS_FP64_Emu_Fixed55` | 734.25 us (±0.89) | - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed55` | 2.777 ms (±0.012) | - |
| Outlier_0.1% | `cuBLAS_FP64_Emu_Fixed64` | 998.18 us (±4.81) | - |
| Outlier_1% | `cuBLAS_FP64_Emu_Fixed64` | 997.45 us (±3.92) | - |
| Outlier_5% | `cuBLAS_FP64_Emu_Fixed64` | 997.33 us (±3.05) | - |
| Bands_2 | `cuBLAS_FP64_Emu_Fixed64` | 1.000 ms (±0.003) | - |
| Bands_4 | `cuBLAS_FP64_Emu_Fixed64` | 1.001 ms (±0.003) | - |
| Bands_8 | `cuBLAS_FP64_Emu_Fixed64` | 989.95 us (±2.42) | - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed64` | 3.722 ms (±0.015) | - |
| Outlier_0.1% | `uFP64` | 11.856 ms (±0.040) | - |
| Outlier_1% | `uFP64` | 11.876 ms (±0.033) | - |
| Outlier_5% | `uFP64` | 12.001 ms (±0.033) | - |
| Bands_2 | `uFP64` | 18.228 ms (±0.040) | - |
| Bands_4 | `uFP64` | 39.793 ms (±0.058) | - |
| Bands_8 | `uFP64` | 50.277 ms (±0.041) | - |
| K8192_Uniform | `uFP64` | 47.938 ms (±0.052) | - |
| Outlier_0.1% | `DualPipe_BitExact` | 6.777 ms (±0.061) | - |
| Outlier_1% | `DualPipe_BitExact` | 6.839 ms (±0.063) | - |
| Outlier_5% | `DualPipe_BitExact` | 7.114 ms (±0.047) | - |
| Bands_2 | `DualPipe_BitExact` | 8.001 ms (±0.026) | - |
| Bands_4 | `DualPipe_BitExact` | 10.054 ms (±0.035) | - |
| Bands_8 | `DualPipe_BitExact` | 12.320 ms (±0.037) | - |
| K8192_Uniform | `DualPipe_BitExact` | 27.649 ms (±0.138) | - |
| Outlier_0.1% | `Exact_TC_uFP64` | 1.338 ms (±0.030) | 0 |
| Outlier_1% | `Exact_TC_uFP64` | 3.765 ms (±0.022) | 0 |
| Outlier_5% | `Exact_TC_uFP64` | 11.735 ms (±0.152) | 0 |
| Bands_2 | `Exact_TC_uFP64` | 1.640 ms (±0.010) | 0 |
| Bands_4 | `Exact_TC_uFP64` | 2.849 ms (±0.003) | 0 |
| Bands_8 | `Exact_TC_uFP64` | 5.248 ms (±0.023) | 0 |
| K8192_Uniform | `Exact_TC_uFP64` | 3.943 ms (±0.036) | 0 |

### Synthetic 3-band IPM LP (from bench_ipm, median ± half-range over 3 runs)

| Backend | Status | Iters | PrimalRes | DGEMM ms | Total ms | Speedup |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| `cuBLAS_Native_FP64` | CONVERGED | 24 | 9.24e-16 | 8391.58 (±0.22) | 8881.76 (±1.62) | 1.00x (±0.00) |
| `cuBLAS_FP64_Emu_Dynamic` | CONVERGED | 24 | 8.92e-16 | 5269.94 (±0.45) | 5747.88 (±1.21) | 1.55x (±0.00) |
| `cuBLAS_FP64_Emu_Fixed55` | STALLED | 39 | 1.82e-01 | 734.01 (±0.44) | 1541.11 (±0.61) | - |
| `DualPipe_BitExact` | CONVERGED | 24 | 8.95e-16 | 6730.99 (±6.73) | 7213.64 (±6.86) | 1.23x (±0.00) |
| `Exact_TC_uFP64` | CONVERGED | 24 | 9.01e-16 | 894.03 (±0.97) | 1372.71 (±1.07) | 6.47x (±0.00) |

### Scalar ops (Gop/s, from bench_ops, median ± half-range over 3 runs)

| Method | `add` | `mul` | `fma` | `div` | `sqrt` | `rsqrt` |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `Native_FP64` | 820 (±5) | 816 (±2) | 816 (±2) | 109 (±0) | 109 (±0) | 169 (±0) |
| `DF64_48b` | 2553 (±46) | 6674 (±66) | - | - | - | - |
| `CCCL_fp32mp2_mid` | 4458 (±130) | 6044 (±46) | 3282 (±18) | 2901 (±92) | 1304 (±6) | 1359 (±1) |
| `TF72_72b` | 1121 (±20) | 983 (±7) | - | - | - | - |
| `uFP64_61b` | 2208 (±49) | 2974 (±8) | 1254 (±10) | - | - | - |
| `uFP64_DualPipe` | 2836 (±14) | 3053 (±6) | 1830 (±8) | 768 (±3) | - | - |
| `uFP64_Exact` | 1233 (±9) | 1371 (±10) | 856 (±3) | 534 (±7) | 729 (±2) | 1003 (±1) |
| `uFP64_Exact_Native` | 1237 (±8) | 1375 (±10) | 849 (±6) | 537 (±1) | 729 (±2) | 1003 (±0) |
| `SoftFloat` | 508 (±5) | 556 (±4) | 308 (±1) | 248 (±0) | 342 (±1) | - |
| `Mesa_float64` | 491 (±1) | 534 (±3) | - | - | 189 (±0) | - |
| `uFP64_Exact_DualPipe` | 1834 (±28) | 2052 (±36) | 1475 (±4) | 578 (±0) | - | - |
| `BFP64_58b` | 26113 (±2) | 3388 (±18) | - | - | - | - |
| `CCCL_fp64emu_mid` | 955 (±6) | 1396 (±11) | - | - | - | - |
| `CCCL_fp64emu_high` | 542 (±4) | 571 (±4) | - | 229 (±0) | 258 (±0) | 123 (±0) |
| `CCCL_fp64emu_unp_mid` | 1180 (±10) | 2341 (±10) | - | 260 (±2) | 284 (±0) | 144 (±0) |
| `CCCL_fp64emu_unp_high` | 840 (±4) | 1224 (±7) | - | - | - | - |
| `TF64_Anchored` | - | 2036 (±12) | - | - | - | - |
| `TF64_DualPipe` | - | 2534 (±56) | - | - | - | - |
| `BFP64_DualPipe` | - | 4188 (±0) | 4966 (±42) | - | - | - |
| `DF64_Kouya26_48b` | - | - | 2892 (±48) | - | - | - |
| `DF64_Opt_48b` | - | - | 3109 (±12) | 2901 (±33) | - | - |
| `DF64_Lazy_48b` | - | - | 5024 (±122) | - | - | - |
| `CCCL_fp32mp2_low` | - | - | 3674 (±44) | - | - | - |
| `TF72_Kouya26_72b` | - | - | 671 (±6) | - | - | - |
| `BFP64_SplitAcc_58b` | - | - | 4426 (±14) | - | - | - |
| `TC_FP64_MMA_S8` | - | - | 7431 (±53) | - | - | - |
| `Ozaki2_CRT_S8` | - | - | 29422 (±210) | - | - | - |
| `Ozaki2_DualPipe` | - | - | 29001 (±0) | - | - | - |
| `TriPipe_TC_BFP_Native` | - | - | 6487 (±38) | - | - | - |
| `CCCL_fp64emu_mid_mad` | - | - | 446 (±4) | - | - | - |
| `CCCL_fp64emu_high_fma` | - | - | 254 (±2) | - | - | - |
| `CCCL_fp64emu_unp_mid_mad` | - | - | 799 (±4) | - | - | - |
| `CCCL_fp64emu_unp_mid_fma` | - | - | 337 (±2) | - | - | - |
| `CCCL_fp64emu_unp_high_fma` | - | - | 340 (±2) | - | - | - |
| `uFP64_Cubic_60b` | - | - | - | 720 (±2) | 981 (±0) | 1050 (±0) |

### Transcendentals vs Native_FP64 (from bench_ops, median ± half-range over 3 runs)

| Domain | Method | Ops | Min Speedup | Max Speedup |
| --- | --- | ---: | ---: | ---: |
| Narrow | `uFP64_Exact` | 19 | 0.15x (sinh) | 1.55x (exp) |
| Narrow | `uFP64_Exact_Native` | 19 | 0.15x (sinh) | 1.54x (exp) |
| Narrow | `uFP64_Fast` | 19 | 1.62x (atan) | 6.65x (erfc) |
| Wide | `uFP64_Exact` | 18 | 0.27x (erfc) | 1.58x (exp) |
| Wide | `uFP64_Exact_Native` | 18 | 0.27x (erfc) | 1.58x (exp) |
| Wide | `uFP64_Fast` | 18 | 1.17x (sin) | 4.40x (tanh) |

### Transcendentals per-op (uFP64_Exact vs Native_FP64, median ± half-range over 3 runs)

| Domain | Op | Native_FP64 | uFP64_Exact | Speedup | SlowPath |
| --- | --- | ---: | ---: | ---: | ---: |
| Narrow | `log` | 4.761 ms (±0.013) | 3.467 ms (±0.006) | 1.37x | 0.0008% (1075) |
| Narrow | `log2` | 5.063 ms (±0.014) | 3.556 ms (±0.001) | 1.42x | 0.0008% (1016) |
| Narrow | `log10` | 5.062 ms (±0.014) | 3.766 ms (±0.000) | 1.34x | 0.0007% (955) |
| Narrow | `log1p` | 8.299 ms (±0.003) | 5.755 ms (±0.029) | 1.44x | 0.0121% (16155) |
| Narrow | `exp` | 2.585 ms (±0.000) | 1.666 ms (±0.006) | 1.55x | 0.0008% (1029) |
| Narrow | `exp2` | 2.747 ms (±0.000) | 1.835 ms (±0.007) | 1.50x | 0.0008% (1042) |
| Narrow | `expm1` | 3.191 ms (±0.000) | 3.415 ms (±0.007) | 0.93x | 0.0122% (16273) |
| Narrow | `sin` | 3.146 ms (±0.000) | 4.434 ms (±0.009) | 0.71x | 0.0486% (65003) |
| Narrow | `cos` | 3.146 ms (±0.000) | 4.023 ms (±0.009) | 0.78x | 0.0491% (65640) |
| Narrow | `tan` | 4.324 ms (±0.001) | 9.875 ms (±0.020) | 0.44x | 0.0977% (130561) |
| Narrow | `atan` | 4.021 ms (±0.000) | 6.979 ms (±0.010) | 0.58x | 0.0122% (16298) |
| Narrow | `atan2` | 5.849 ms (±0.000) | 8.472 ms (±0.014) | 0.69x | 0.0122% (16304) |
| Narrow | `pow` | 13.435 ms (±0.001) | 9.954 ms (±0.021) | 1.35x | 0.0062% (8241) |
| Narrow | `cbrt` | 2.163 ms (±0.000) | 2.691 ms (±0.003) | 0.80x | 0.0008% (1025) |
| Narrow | `hypot` | 2.390 ms (±0.000) | 3.142 ms (±0.004) | 0.76x | 0.0008% (1094) |
| Narrow | `sinh` | 1.598 ms (±0.000) | 10.316 ms (±0.010) | 0.15x | 0.0487% (65152) |
| Narrow | `cosh` | 3.346 ms (±0.000) | 4.396 ms (±0.004) | 0.76x | 0.0015% (1999) |
| Narrow | `tanh` | 6.024 ms (±0.001) | 6.408 ms (±0.005) | 0.94x | 0.0244% (32557) |
| Narrow | `erfc` | 9.948 ms (±0.000) | 10.118 ms (±0.026) | 0.98x | 0.0030% (4041) |
| Wide | `log` | 4.917 ms (±0.000) | 4.287 ms (±0.022) | 1.15x | 0.0008% (1065) |
| Wide | `log2` | 5.236 ms (±0.000) | 4.451 ms (±0.023) | 1.18x | 0.0006% (860) |
| Wide | `log10` | 5.236 ms (±0.000) | 4.720 ms (±0.025) | 1.11x | 0.0010% (1354) |
| Wide | `log1p` | - | - | - | - |
| Wide | `exp` | 2.754 ms (±0.000) | 1.738 ms (±0.001) | 1.58x | 0.0007% (957) |
| Wide | `exp2` | 2.915 ms (±0.000) | 2.728 ms (±0.008) | 1.07x | 0.0007% (959) |
| Wide | `expm1` | 3.688 ms (±0.000) | 7.288 ms (±0.000) | 0.51x | 0.0060% (8076) |
| Wide | `sin` | 3.352 ms (±0.001) | 7.131 ms (±0.003) | 0.47x | 0.0484% (64666) |
| Wide | `cos` | 3.352 ms (±0.000) | 7.080 ms (±0.002) | 0.47x | 0.0498% (66536) |
| Wide | `tan` | 5.627 ms (±0.000) | 14.028 ms (±0.001) | 0.40x | 0.0985% (131647) |
| Wide | `atan` | 4.793 ms (±0.001) | 8.257 ms (±0.001) | 0.58x | 0.0123% (16380) |
| Wide | `atan2` | 6.027 ms (±0.000) | 15.095 ms (±0.026) | 0.40x | 0.0120% (15996) |
| Wide | `pow` | 13.608 ms (±0.000) | 12.001 ms (±0.002) | 1.13x | 0.0063% (8429) |
| Wide | `cbrt` | 2.339 ms (±0.000) | 2.761 ms (±0.001) | 0.85x | 0.0008% (1054) |
| Wide | `hypot` | 2.562 ms (±0.000) | 3.102 ms (±0.001) | 0.83x | 0.0007% (971) |
| Wide | `sinh` | 6.457 ms (±0.001) | 10.642 ms (±0.000) | 0.61x | 0.0244% (32593) |
| Wide | `cosh` | 3.517 ms (±0.000) | 8.460 ms (±0.000) | 0.42x | 0.0012% (1643) |
| Wide | `tanh` | 6.207 ms (±0.000) | 9.907 ms (±0.001) | 0.63x | 0.0239% (31925) |
| Wide | `erfc` | 10.123 ms (±0.000) | 37.427 ms (±0.053) | 0.27x | 0.0032% (4253) |

### miniMD (from bench_minimd, median ± half-range over 3 runs)

| Workload | Method | GPU Time | Pos RMSD | Bit-Exact |
| --- | --- | ---: | ---: | --- |
| LJ_32k | Native_FP64 | 14.051 ms (±0.035) | 0.00e+00 | yes |
| EAM_32k | Native_FP64 | 23.808 ms (±0.060) | 0.00e+00 | yes |
| LJ_32k | uFP64 | 9.052 ms (±0.027) | 0.00e+00 | yes |
| EAM_32k | uFP64 | 16.444 ms (±0.078) | 0.00e+00 | yes |
| LJ_32k | uFP64_native | 8.873 ms (±0.019) | 0.00e+00 | yes |
| EAM_32k | uFP64_native | 15.920 ms (±0.038) | 0.00e+00 | yes |
| LJ_32k | uFP64_DualPipe | 7.413 ms (±0.036) | 0.00e+00 | yes |
| EAM_32k | uFP64_DualPipe | 13.206 ms (±0.056) | 0.00e+00 | yes |
| LJ_32k | SoftFloat | 27.620 ms (±0.074) | 0.00e+00 | yes |
| EAM_32k | SoftFloat | 43.341 ms (±0.002) | 0.00e+00 | yes |
| LJ_32k | SoftFloat_Inline | 29.605 ms (±0.047) | 0.00e+00 | yes |
| EAM_32k | SoftFloat_Inline | 49.158 ms (±0.093) | 0.00e+00 | yes |
| LJ_32k | uFP64_fast | 10.320 ms (±0.024) | 1.20e-14 | no |
| EAM_32k | uFP64_fast | 18.754 ms (±0.017) | 7.18e-15 | no |
| LJ_32k | DF64_48b | 7.728 ms (±0.002) | 7.80e-13 | no |
| EAM_32k | DF64_48b | 23.916 ms (±0.001) | 8.04e-13 | no |
| LJ_32k | CCCL_fp32mp2_mid | 3.961 ms (±0.023) | 7.88e-13 | no |
| EAM_32k | CCCL_fp32mp2_mid | 7.838 ms (±0.002) | 8.14e-13 | no |
| LJ_32k | CCCL_fp64emu_high | 21.142 ms (±0.007) | 0.00e+00 | yes |
| EAM_32k | CCCL_fp64emu_high | 40.529 ms (±0.009) | 0.00e+00 | yes |
| LJ_32k | CCCL_fp64emu_unp_mid | 14.106 ms (±0.012) | 9.19e-15 | no |
| EAM_32k | CCCL_fp64emu_unp_mid | 30.754 ms (±0.015) | 2.32e-15 | no |
| LJ_32k | CCCL_fp64emu_unp_high | 15.763 ms (±0.003) | 9.21e-15 | no |
| EAM_32k | CCCL_fp64emu_unp_high | 32.445 ms (±0.006) | 2.32e-15 | no |

### NPB EP (from bench_npb_ep, median ± half-range over 3 runs)

| Class | Method | GPU Time | Sum Err | Bit-Exact |
| --- | --- | ---: | ---: | --- |
| B | Native_FP64_libm | 77.211 ms (±0.119) | 4.5e-13 | no |
| B | Native_FP64 | 74.457 ms (±0.119) | 4.5e-13 | yes |
| B | uFP64 | 35.893 ms (±0.166) | 4.5e-13 | yes |
| B | uFP64_native | 36.028 ms (±0.059) | 4.5e-13 | yes |
| B | uFP64_DualPipe | 29.517 ms (±0.080) | 4.5e-13 | yes |
| B | SoftFloat | 133.950 ms (±0.017) | 4.5e-13 | yes |
| B | SoftFloat_Inline | 138.072 ms (±0.035) | 4.5e-13 | yes |
| B | uFP64_fast | 29.198 ms (±0.042) | 7.1e-13 | no |
| B | DF64_48b | 8.567 ms (±0.054) | 4.8e-13 | no |
| B | DF64_48b_fdlibm | 11.320 ms (±0.022) | 5.2e-13 | no |
| B | CCCL_fp32mp2_mid | 6.263 ms (±0.017) | 4.8e-13 | no |
| B | CCCL_fp32mp2_mid_fdlibm | 9.986 ms (±0.013) | 5.0e-13 | no |
| B | CCCL_fp64emu_high | 103.259 ms (±0.012) | 4.5e-13 | yes |
| B | CCCL_fp64emu_unp_mid | 43.687 ms (±0.034) | 5.5e-13 | no |
| B | CCCL_fp64emu_unp_high | 70.160 ms (±0.154) | 4.6e-13 | no |

### Burrau ODE (from bench_chaotic_ode, median ± half-range over 3 runs)

| Method | GPU Time | Bit-Exact |
| --- | ---: | --- |
| Native_FP64 | 227.375 ms (±0.518) | yes |
| uFP64 | 170.041 ms (±0.148) | yes |
| uFP64_native | 170.427 ms (±0.029) | yes |
| uFP64_DualPipe | 145.019 ms (±0.163) | yes |
| SoftFloat | 841.902 ms (±0.262) | yes |
| SoftFloat_Inline | 748.484 ms (±1.121) | yes |
| uFP64_fast | 136.100 ms (±0.055) | no |
| DF64_48b | 40.731 ms (±0.078) | no |
| CCCL_fp32mp2_mid | 39.831 ms (±0.117) | no |
| CCCL_fp64emu_high | 512.531 ms (±0.142) | yes |
| CCCL_fp64emu_unp_mid | 342.404 ms (±0.315) | no |
| CCCL_fp64emu_unp_high | 371.725 ms (±0.197) | no |

### Stiff ODE (from bench_stiff_ode, median ± half-range over 3 runs)

| Problem | Cells | Method | GPU Time | Max Tol Err | Native Share | Bit-Exact |
| --- | ---: | --- | ---: | ---: | ---: | --- |
| E5 | 16384 | Native_FP64 | 31.557 ms (±0.002) | 0.00e+00 | 100% | yes |
| Robertson | 16384 | Native_FP64 | 11.887 ms (±0.003) | 0.00e+00 | 100% | yes |
| E5 | 65536 | Native_FP64 | 104.184 ms (±0.005) | 0.00e+00 | 100% | yes |
| Robertson | 65536 | Native_FP64 | 39.013 ms (±0.002) | 0.00e+00 | 100% | yes |
| E5 | 16384 | uFP64 | 53.564 ms (±0.047) | 0.00e+00 | 0% | yes |
| Robertson | 16384 | uFP64 | 19.275 ms (±0.003) | 0.00e+00 | 0% | yes |
| E5 | 65536 | uFP64 | 112.294 ms (±0.231) | 0.00e+00 | 0% | yes |
| Robertson | 65536 | uFP64 | 41.317 ms (±0.037) | 0.00e+00 | 0% | yes |
| E5 | 16384 | uFP64_native | 53.810 ms (±0.133) | 0.00e+00 | fallback | yes |
| Robertson | 16384 | uFP64_native | 19.995 ms (±0.014) | 0.00e+00 | fallback | yes |
| E5 | 65536 | uFP64_native | 112.454 ms (±0.247) | 0.00e+00 | fallback | yes |
| Robertson | 65536 | uFP64_native | 41.977 ms (±0.015) | 0.00e+00 | fallback | yes |
| E5 | 16384 | uFP64_DualPipe | 31.558 ms (±0.002) | 0.00e+00 | 100% (native-only) | yes |
| Robertson | 16384 | uFP64_DualPipe | 11.892 ms (±0.001) | 0.00e+00 | 100% (native-only) | yes |
| E5 | 65536 | uFP64_DualPipe | 73.151 ms (±0.056) | 0.00e+00 | 66.8% | yes |
| Robertson | 65536 | uFP64_DualPipe | 39.915 ms (±0.011) | 0.00e+00 | 33.3% (1:2 warp split) | yes |
| E5 | 16384 | SoftFloat | 165.003 ms (±0.031) | 0.00e+00 | 0% | yes |
| Robertson | 16384 | SoftFloat | 59.547 ms (±0.002) | 0.00e+00 | 0% | yes |
| E5 | 65536 | SoftFloat | 369.150 ms (±0.207) | 0.00e+00 | 0% | yes |
| Robertson | 65536 | SoftFloat | 90.441 ms (±0.014) | 0.00e+00 | 0% | yes |
| E5 | 16384 | SoftFloat_Inline | 271.883 ms (±0.289) | 0.00e+00 | 0% | yes |
| Robertson | 16384 | SoftFloat_Inline | 93.000 ms (±0.065) | 0.00e+00 | 0% | yes |
| E5 | 65536 | SoftFloat_Inline | 528.676 ms (±4.459) | 0.00e+00 | 0% | yes |
| Robertson | 65536 | SoftFloat_Inline | 184.091 ms (±0.363) | 0.00e+00 | 0% | yes |
| E5 | 16384 | uFP64_fast | 36.566 ms (±0.108) | 1.83e+05 | 0% | no |
| Robertson | 16384 | uFP64_fast | 12.134 ms (±0.002) | 3.45e-03 | 0% | no |
| E5 | 65536 | uFP64_fast | 78.890 ms (±0.124) | 1.96e+05 | 0% | no |
| Robertson | 65536 | uFP64_fast | 26.685 ms (±0.015) | 3.45e-03 | 0% | no |
| E5 | 16384 | DF64_48b | 10.476 ms (±0.007) | 4.33e+06 | 0% | no |
| Robertson | 16384 | DF64_48b | 4.792 ms (±0.006) | 3.68e-03 | 0% | no |
| E5 | 65536 | DF64_48b | 23.031 ms (±0.018) | 5.11e+06 | 0% | no |
| Robertson | 65536 | DF64_48b | 9.463 ms (±0.001) | 3.92e-03 | 0% | no |
| E5 | 16384 | CCCL_fp32mp2_mid | 8.579 ms (±0.002) | 5.93e+06 | 0% | no |
| Robertson | 16384 | CCCL_fp32mp2_mid | 4.047 ms (±0.000) | 3.77e-03 | 0% | no |
| E5 | 65536 | CCCL_fp32mp2_mid | 18.909 ms (±0.023) | 6.35e+06 | 0% | no |
| Robertson | 65536 | CCCL_fp32mp2_mid | 7.736 ms (±0.005) | 4.56e-03 | 0% | no |
| E5 | 16384 | CCCL_fp64emu_high | 106.604 ms (±0.297) | 0.00e+00 | 0% | yes |
| Robertson | 16384 | CCCL_fp64emu_high | 37.456 ms (±0.059) | 0.00e+00 | 0% | yes |
| E5 | 65536 | CCCL_fp64emu_high | 237.212 ms (±0.327) | 0.00e+00 | 0% | yes |
| Robertson | 65536 | CCCL_fp64emu_high | 85.158 ms (±0.062) | 0.00e+00 | 0% | yes |
| E5 | 16384 | CCCL_fp64emu_unp_mid | 45.461 ms (±0.140) | 1.83e+05 | 0% | no |
| Robertson | 16384 | CCCL_fp64emu_unp_mid | 18.366 ms (±0.036) | 3.45e-03 | 0% | no |
| E5 | 65536 | CCCL_fp64emu_unp_mid | 98.432 ms (±0.048) | 1.96e+05 | 0% | no |
| Robertson | 65536 | CCCL_fp64emu_unp_mid | 39.342 ms (±0.017) | 3.45e-03 | 0% | no |
| E5 | 16384 | CCCL_fp64emu_unp_high | 55.410 ms (±0.175) | 1.83e+05 | 0% | no |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 21.768 ms (±0.076) | 3.45e-03 | 0% | no |
| E5 | 65536 | CCCL_fp64emu_unp_high | 128.386 ms (±0.118) | 1.96e+05 | 0% | no |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 48.638 ms (±0.022) | 3.45e-03 | 0% | no |

### orient2d (from bench_orient2d, median ± half-range over 3 runs)

| Input | TwoSum | Method | GPU Time | Wrong Signs | Verdict |
| --- | --- | --- | ---: | ---: | --- |
| NearCollinear | inline | `Native_FP64` | 581.73 us (±1.10) | 0 | PASS |
| WideNearCollinear | inline | `Native_FP64` | 581.63 us (±1.10) | 0 | PASS |
| NearCollinear | call | `Native_FP64` | 600.21 us (±0.02) | 0 | PASS |
| WideNearCollinear | call | `Native_FP64` | 600.12 us (±0.07) | 0 | PASS |
| NearCollinear | inline | `uFP64` | 668.14 us (±1.19) | 0 | PASS |
| WideNearCollinear | inline | `uFP64` | 697.75 us (±0.47) | 0 | PASS |
| NearCollinear | call | `uFP64` | 618.69 us (±6.11) | 0 | PASS |
| WideNearCollinear | call | `uFP64` | 616.57 us (±5.94) | 0 | PASS |
| NearCollinear | inline | `uFP64_native` | 615.43 us (±3.27) | 0 | PASS |
| WideNearCollinear | inline | `uFP64_native` | 620.47 us (±2.85) | 0 | PASS |
| NearCollinear | call | `uFP64_native` | 611.91 us (±7.30) | 0 | PASS |
| WideNearCollinear | call | `uFP64_native` | 609.55 us (±7.04) | 0 | PASS |
| NearCollinear | inline | `uFP64_DualPipe` | 529.29 us (±1.29) | 0 | PASS |
| WideNearCollinear | inline | `uFP64_DualPipe` | 557.75 us (±1.54) | 0 | PASS |
| NearCollinear | call | `uFP64_DualPipe` | 500.54 us (±1.37) | 0 | PASS |
| WideNearCollinear | call | `uFP64_DualPipe` | 497.74 us (±1.44) | 0 | PASS |
| NearCollinear | inline | `SoftFloat` | 1.137 ms (±0.001) | 0 | PASS |
| WideNearCollinear | inline | `SoftFloat` | 926.90 us (±4.09) | 0 | PASS |
| NearCollinear | call | `SoftFloat` | 1.056 ms (±0.002) | 0 | PASS |
| WideNearCollinear | call | `SoftFloat` | 863.34 us (±1.22) | 0 | PASS |
| NearCollinear | inline | `SoftFloat_Inline` | 1.530 ms (±0.001) | 0 | PASS |
| WideNearCollinear | inline | `SoftFloat_Inline` | 1.473 ms (±0.000) | 0 | PASS |
| NearCollinear | call | `SoftFloat_Inline` | 1.005 ms (±0.000) | 0 | PASS |
| WideNearCollinear | call | `SoftFloat_Inline` | 766.60 us (±3.30) | 0 | PASS |
| NearCollinear | inline | `uFP64_fast` | 503.12 us (±0.67) | 0 | PASS |
| WideNearCollinear | inline | `uFP64_fast` | 503.71 us (±4.98) | 0 | PASS |
| NearCollinear | call | `uFP64_fast` | 618.09 us (±4.38) | 0 | PASS |
| WideNearCollinear | call | `uFP64_fast` | 616.81 us (±4.13) | 0 | PASS |
| NearCollinear | inline | `DF64_48b` | 170.44 us (±0.07) | 581475 | FAIL |
| WideNearCollinear | inline | `DF64_48b` | 168.03 us (±0.00) | 931956 | FAIL |
| NearCollinear | call | `DF64_48b` | 380.75 us (±2.04) | 581475 | FAIL |
| WideNearCollinear | call | `DF64_48b` | 379.01 us (±2.02) | 931956 | FAIL |
| NearCollinear | inline | `TF72_72b` | 419.06 us (±1.91) | 99926 | FAIL |
| WideNearCollinear | inline | `TF72_72b` | 416.42 us (±2.57) | 931956 | FAIL |
| NearCollinear | call | `TF72_72b` | 571.30 us (±3.92) | 99926 | FAIL |
| WideNearCollinear | call | `TF72_72b` | 561.46 us (±3.89) | 931956 | FAIL |
| NearCollinear | inline | `CCCL_fp32mp2_mid` | 98.84 us (±0.09) | 609265 | FAIL |
| WideNearCollinear | inline | `CCCL_fp32mp2_mid` | 98.30 us (±0.00) | 931956 | FAIL |
| NearCollinear | call | `CCCL_fp32mp2_mid` | 379.58 us (±1.46) | 609265 | FAIL |
| WideNearCollinear | call | `CCCL_fp32mp2_mid` | 379.26 us (±1.49) | 931956 | FAIL |
| NearCollinear | inline | `CCCL_fp32mp2_high` | 174.16 us (±0.04) | 636353 | FAIL |
| WideNearCollinear | inline | `CCCL_fp32mp2_high` | 174.75 us (±0.08) | 931956 | FAIL |
| NearCollinear | call | `CCCL_fp32mp2_high` | 380.75 us (±1.47) | 636353 | FAIL |
| WideNearCollinear | call | `CCCL_fp32mp2_high` | 379.50 us (±1.39) | 931956 | FAIL |
| NearCollinear | inline | `CCCL_fp64emu_mid` | 532.57 us (±0.60) | 408 | FAIL |
| WideNearCollinear | inline | `CCCL_fp64emu_mid` | 529.61 us (±0.41) | 442 | FAIL |
| NearCollinear | call | `CCCL_fp64emu_mid` | 550.33 us (±1.26) | 408 | FAIL |
| WideNearCollinear | call | `CCCL_fp64emu_mid` | 538.28 us (±1.55) | 442 | FAIL |
| NearCollinear | inline | `CCCL_fp64emu_high` | 1.015 ms (±0.005) | 2954 | FAIL |
| WideNearCollinear | inline | `CCCL_fp64emu_high` | 1.065 ms (±0.005) | 0 | PASS |
| NearCollinear | call | `CCCL_fp64emu_high` | 991.39 us (±1.19) | 2954 | FAIL |
| WideNearCollinear | call | `CCCL_fp64emu_high` | 1.043 ms (±0.000) | 0 | PASS |
| NearCollinear | inline | `CCCL_fp64emu_unp_mid` | 450.37 us (±1.97) | 34452 | FAIL |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_mid` | 448.27 us (±1.38) | 204580 | FAIL |
| NearCollinear | call | `CCCL_fp64emu_unp_mid` | 805.08 us (±5.67) | 34452 | FAIL |
| WideNearCollinear | call | `CCCL_fp64emu_unp_mid` | 802.95 us (±6.30) | 204580 | FAIL |
| NearCollinear | inline | `CCCL_fp64emu_unp_high` | 614.43 us (±1.34) | 137569 | FAIL |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_high` | 614.15 us (±1.02) | 425368 | FAIL |
| NearCollinear | call | `CCCL_fp64emu_unp_high` | 820.36 us (±5.05) | 137569 | FAIL |
| WideNearCollinear | call | `CCCL_fp64emu_unp_high` | 815.93 us (±5.20) | 425368 | FAIL |
| NearCollinear | inline | `FP32_Expansion` | 385.37 us (±0.24) | 0 | PASS |
| WideNearCollinear | inline | `FP32_Expansion` | 1.315 ms (±0.000) | 931956 | FAIL |
| NearCollinear | inline | `Int128_Bounded` | 41.21 us (±0.03) | 0 | PASS |
| WideNearCollinear | inline | `Int128_Bounded` | 41.26 us (±0.03) | 931956 | FAIL |

### Workloads bench_poly15 (from bench_workloads, median ± half-range over 3 runs)

| Input | Method | GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| --- | --- | ---: | ---: | ---: | --- |
| Uniform | Native_FP64_Horner | 710.66 us (±2.10) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | Native_FP64_Horner | 710.66 us (±0.11) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | Native_FP64_Horner | 710.66 us (±0.06) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | Native_FP64_Horner | 710.66 us (±0.04) | 0.00e+00 | 0.00e+00 | PASS |
| Uniform | Native_FP64_PS | 756.62 us (±2.36) | 7.06e-16 | 7.06e-16 | PASS |
| RandomOutliers_0.1% | Native_FP64_PS | 755.71 us (±1.73) | 7.06e-16 | 7.06e-16 | PASS |
| RandomOutliers_1% | Native_FP64_PS | 755.10 us (±0.37) | 7.06e-16 | 7.06e-16 | PASS |
| RandomOutliers_5% | Native_FP64_PS | 754.94 us (±0.13) | 7.06e-16 | 7.06e-16 | PASS |
| Uniform | uFP64_Horner | 687.50 us (±4.71) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_Horner | 691.57 us (±1.96) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_Horner | 694.55 us (±0.31) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_Horner | 696.56 us (±1.09) | 0.00e+00 | 0.00e+00 | PASS |
| Uniform | uFP64_Horner_DualPipe | 409.71 us (±8.19) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 406.35 us (±0.69) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_Horner_DualPipe | 406.91 us (±0.88) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_Horner_DualPipe | 407.04 us (±0.58) | 0.00e+00 | 0.00e+00 | PASS |
| Uniform | TF72_Kouya26_72b | 894.30 us (±4.48) | 1.09e-15 | 1.09e-15 | PASS |
| RandomOutliers_0.1% | TF72_Kouya26_72b | 895.96 us (±3.45) | 1.09e-15 | 1.09e-15 | PASS |
| RandomOutliers_1% | TF72_Kouya26_72b | 897.06 us (±3.22) | 1.09e-15 | 1.09e-15 | PASS |
| RandomOutliers_5% | TF72_Kouya26_72b | 895.76 us (±3.15) | 1.09e-15 | 1.09e-15 | PASS |
| Uniform | DF64_Opt_48b | 455.40 us (±0.28) | 9.18e-15 | 9.18e-15 | PASS |
| RandomOutliers_0.1% | DF64_Opt_48b | 454.79 us (±1.09) | 9.18e-15 | 9.18e-15 | PASS |
| RandomOutliers_1% | DF64_Opt_48b | 456.70 us (±0.92) | 9.18e-15 | 9.18e-15 | PASS |
| RandomOutliers_5% | DF64_Opt_48b | 454.78 us (±1.13) | 9.18e-15 | 9.18e-15 | PASS |
| Uniform | CCCL_fp32mp2_mid | 266.64 us (±2.26) | 9.52e-15 | 9.52e-15 | PASS |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid | 267.48 us (±0.66) | 9.52e-15 | 9.52e-15 | PASS |
| RandomOutliers_1% | CCCL_fp32mp2_mid | 267.78 us (±0.88) | 9.52e-15 | 9.52e-15 | PASS |
| RandomOutliers_5% | CCCL_fp32mp2_mid | 266.94 us (±1.30) | 9.52e-15 | 9.52e-15 | PASS |
| Uniform | CCCL_fp64emu_unp_mid | 828.73 us (±2.29) | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 828.59 us (±1.28) | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_1% | CCCL_fp64emu_unp_mid | 829.02 us (±1.32) | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_5% | CCCL_fp64emu_unp_mid | 830.40 us (±1.75) | 9.24e-16 | 9.24e-16 | PASS |
| Uniform | CCCL_fp64emu_unp_high | 2.145 ms (±0.004) | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 2.146 ms (±0.004) | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_1% | CCCL_fp64emu_unp_high | 2.153 ms (±0.005) | 9.24e-16 | 9.24e-16 | PASS |
| RandomOutliers_5% | CCCL_fp64emu_unp_high | 2.159 ms (±0.004) | 9.24e-16 | 9.24e-16 | PASS |
| Uniform | BFP64_Horner_58b | 185.98 us (±1.04) | 9.82e-16 | 9.82e-16 | PASS |
| RandomOutliers_0.1% | BFP64_Horner_58b | 346.95 us (±0.84) | 9.82e-16 | 9.82e-16 | PASS |
| RandomOutliers_1% | BFP64_Horner_58b | 677.95 us (±1.92) | 9.82e-16 | 9.82e-16 | PASS |
| RandomOutliers_5% | BFP64_Horner_58b | 910.93 us (±2.36) | 7.25e-16 | 7.25e-16 | PASS |
| Uniform | BFP64_PS_58b | 147.33 us (±0.43) | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_0.1% | BFP64_PS_58b | 309.93 us (±0.25) | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_1% | BFP64_PS_58b | 658.54 us (±2.31) | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_5% | BFP64_PS_58b | 907.79 us (±0.98) | 8.70e-16 | 8.70e-16 | PASS |
| Uniform | BFP64_DualPipe | 133.12 us (±1.38) | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_0.1% | BFP64_DualPipe | 302.52 us (±0.78) | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_1% | BFP64_DualPipe | 596.41 us (±2.78) | 1.06e-15 | 1.06e-15 | PASS |
| RandomOutliers_5% | BFP64_DualPipe | 787.57 us (±4.73) | 8.70e-16 | 8.70e-16 | PASS |
| Uniform | TC_FP64_32lane | 398.76 us (±2.16) | 1.06e-15 | 1.06e-15 | PASS |

### Workloads bench_stencil27 (from bench_workloads, median ± half-range over 3 runs)

| Input | Method | GPU Time | Max Hybrid Err | Verdict |
| --- | --- | ---: | ---: | --- |
| Smooth | Native_FP64_ZStream | 589.61 us (±0.27) | 0.00e+00 | PASS |
| RandomOutliers_0.1% | Native_FP64_ZStream | 589.50 us (±0.16) | 0.00e+00 | PASS |
| RandomOutliers_1% | Native_FP64_ZStream | 589.45 us (±0.24) | 0.00e+00 | PASS |
| RandomOutliers_5% | Native_FP64_ZStream | 589.23 us (±0.31) | 0.00e+00 | PASS |
| Smooth | uFP64_ZStream | 902.86 us (±0.89) | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_ZStream | 903.57 us (±1.91) | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_ZStream | 900.29 us (±2.69) | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_ZStream | 898.54 us (±1.25) | 0.00e+00 | PASS |
| Smooth | uFP64_ZStream_DualPipe | 608.47 us (±0.92) | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 607.48 us (±1.13) | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_ZStream_DualPipe | 607.41 us (±0.23) | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_ZStream_DualPipe | 607.71 us (±0.49) | 0.00e+00 | PASS |
| Smooth | CCCL_fp64emu_unp_mid | 791.85 us (±2.58) | 3.89e-16 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 791.80 us (±2.59) | 8.73e-16 | PASS |
| RandomOutliers_1% | CCCL_fp64emu_unp_mid | 791.99 us (±2.32) | 9.52e-16 | PASS |
| RandomOutliers_5% | CCCL_fp64emu_unp_mid | 790.79 us (±1.77) | 1.10e-15 | PASS |
| Smooth | BFP64_ZStream_58b | 256.22 us (±0.07) | 1.67e-15 | PASS |
| RandomOutliers_0.1% | BFP64_ZStream_58b | 1.222 ms (±0.003) | 1.67e-15 | PASS |
| RandomOutliers_1% | BFP64_ZStream_58b | 1.322 ms (±0.001) | 0.00e+00 | PASS |
| RandomOutliers_5% | BFP64_ZStream_58b | 1.323 ms (±0.002) | 0.00e+00 | PASS |
| Smooth | BFP64_DualPipe | 262.86 us (±0.06) | 1.67e-15 | PASS |
| RandomOutliers_0.1% | BFP64_DualPipe | 1.229 ms (±0.001) | 1.67e-15 | PASS |
| RandomOutliers_1% | BFP64_DualPipe | 1.228 ms (±0.004) | 0.00e+00 | PASS |
| RandomOutliers_5% | BFP64_DualPipe | 1.227 ms (±0.006) | 0.00e+00 | PASS |
| Smooth | TC_FP64_ZStream | 265.90 us (±1.70) | 9.09e-16 | PASS |

### Workloads bench_nbody (from bench_workloads, median ± half-range over 3 runs)

| Input | Method | GPU Time | Max Rel Err | Verdict |
| --- | --- | ---: | ---: | --- |
| Uniform | Native_FP64_Tiled | 6.950 ms (±0.018) | 0.00e+00 | PASS |
| RandomOutliers_0.1% | Native_FP64_Tiled | 6.937 ms (±0.000) | 0.00e+00 | PASS |
| RandomOutliers_1% | Native_FP64_Tiled | 6.938 ms (±0.000) | 0.00e+00 | PASS |
| RandomOutliers_5% | Native_FP64_Tiled | 6.937 ms (±0.000) | 0.00e+00 | PASS |
| Uniform | Native_FP64_Cubic | 5.454 ms (±0.005) | 3.31e-11 | PASS |
| RandomOutliers_0.1% | Native_FP64_Cubic | 5.452 ms (±0.001) | 1.46e-12 | PASS |
| RandomOutliers_1% | Native_FP64_Cubic | 5.453 ms (±0.001) | 1.50e-11 | PASS |
| RandomOutliers_5% | Native_FP64_Cubic | 5.453 ms (±0.001) | 9.68e-12 | PASS |
| Uniform | uFP64_SplitK | 4.426 ms (±0.026) | 3.29e-11 | PASS |
| RandomOutliers_0.1% | uFP64_SplitK | 4.440 ms (±0.020) | 1.80e-12 | PASS |
| RandomOutliers_1% | uFP64_SplitK | 4.444 ms (±0.014) | 1.61e-11 | PASS |
| RandomOutliers_5% | uFP64_SplitK | 4.452 ms (±0.014) | 9.83e-12 | PASS |
| Uniform | DF64_Opt_48b_Tiled | 1.655 ms (±0.004) | 7.21e-09 | FAIL |
| RandomOutliers_0.1% | DF64_Opt_48b_Tiled | 1.655 ms (±0.003) | 6.99e-09 | FAIL |
| RandomOutliers_1% | DF64_Opt_48b_Tiled | 1.655 ms (±0.003) | 1.64e-08 | FAIL |
| RandomOutliers_5% | DF64_Opt_48b_Tiled | 1.655 ms (±0.003) | 3.02e-08 | FAIL |
| Uniform | CCCL_fp32mp2_mid | 2.228 ms (±0.001) | 6.45e-10 | FAIL |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid | 2.228 ms (±0.000) | 9.80e-11 | FAIL |
| RandomOutliers_1% | CCCL_fp32mp2_mid | 2.228 ms (±0.000) | 8.78e-10 | FAIL |
| RandomOutliers_5% | CCCL_fp32mp2_mid | 2.228 ms (±0.000) | 2.21e-10 | FAIL |
| Uniform | CCCL_fp64emu_unp_mid | 15.842 ms (±0.001) | 1.09e-11 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 15.841 ms (±0.042) | 1.67e-12 | PASS |
| RandomOutliers_1% | CCCL_fp64emu_unp_mid | 15.759 ms (±0.042) | 1.98e-11 | PASS |
| RandomOutliers_5% | CCCL_fp64emu_unp_mid | 15.759 ms (±0.041) | 1.68e-11 | PASS |
| Uniform | BFP64_Cubic_58b | 1.102 ms (±0.005) | 4.10e-11 | PASS |
| RandomOutliers_0.1% | BFP64_Cubic_58b | 2.371 ms (±0.009) | 1.82e-12 | PASS |
| RandomOutliers_1% | BFP64_Cubic_58b | 4.099 ms (±0.013) | 4.35e-12 | PASS |
| RandomOutliers_5% | BFP64_Cubic_58b | 4.604 ms (±0.010) | 1.16e-11 | PASS |
| Uniform | BFP64_DualPipe | 1.161 ms (±0.004) | 1.59e-11 | PASS |
| RandomOutliers_0.1% | BFP64_DualPipe | 2.320 ms (±0.004) | 2.19e-12 | PASS |
| RandomOutliers_1% | BFP64_DualPipe | 4.155 ms (±0.003) | 3.43e-11 | PASS |
| RandomOutliers_5% | BFP64_DualPipe | 4.561 ms (±0.002) | 1.44e-11 | PASS |

### Workloads bench_fir64 (from bench_workloads, median ± half-range over 3 runs)

| Input | Method | GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| --- | --- | ---: | ---: | ---: | --- |
| Smooth | Native_FP64 | 1.303 ms (±0.004) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | Native_FP64 | 1.303 ms (±0.003) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | Native_FP64 | 1.303 ms (±0.003) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | Native_FP64 | 1.303 ms (±0.000) | 0.00e+00 | 0.00e+00 | PASS |
| Smooth | uFP64 | 1.456 ms (±0.006) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64 | 1.462 ms (±0.006) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64 | 1.480 ms (±0.003) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64 | 1.526 ms (±0.005) | 0.00e+00 | 0.00e+00 | PASS |
| Smooth | uFP64_DualPipe | 859.88 us (±8.22) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_0.1% | uFP64_DualPipe | 868.07 us (±6.78) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_1% | uFP64_DualPipe | 878.40 us (±5.40) | 0.00e+00 | 0.00e+00 | PASS |
| RandomOutliers_5% | uFP64_DualPipe | 903.32 us (±6.81) | 0.00e+00 | 0.00e+00 | PASS |
| Smooth | TF72_Kouya26_72b | 17.272 ms (±0.001) | 4.06e-11 | 8.88e-16 | PASS |
| RandomOutliers_0.1% | TF72_Kouya26_72b | 17.274 ms (±0.001) | 4.06e-11 | 6.69e-14 | PASS |
| Smooth | CCCL_fp64emu_unp_mid | 1.616 ms (±0.005) | 4.05e-11 | 8.88e-16 | PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1.618 ms (±0.002) | 4.05e-11 | 6.68e-14 | PASS |
| Smooth | BFP64_58b | 274.52 us (±4.49) | 2.69e-09 | 1.11e-15 | PASS |
| RandomOutliers_0.1% | BFP64_58b | 1.643 ms (±0.001) | 2.69e-09 | 1.11e-15 | PASS |
| RandomOutliers_1% | BFP64_58b | 2.319 ms (±0.002) | 1.41e-13 | 5.55e-16 | PASS |
| Smooth | TC_FP64_MMA_S8 | 206.38 us (±0.37) | 4.52e-10 | 8.88e-16 | PASS |
| Smooth | Ozaki2_CRT_S8 | 218.17 us (±0.40) | 6.40e-11 | 8.88e-16 | PASS |
| Smooth | DualPipe_TC_Nat | 211.33 us (±0.46) | 4.52e-10 | 8.88e-16 | PASS |

### CCCL lib bench_cccl_lib_ops (from bench_cccl_lib, median ± half-range over 3 runs)

| Op | GPU Time | Elem/s |
| --- | ---: | ---: |
| add | 726.51 us (±0.49) | 404.1 G (±0.3) |
| mul | 758.08 us (±1.60) | 387.3 G (±0.8) |
| fma | 1.672 ms (±0.006) | 175.6 G (±0.6) |
| div | 374.66 us (±0.69) | 195.9 G (±0.4) |
| sqrt | 344.10 us (±0.05) | 213.3 G (±0.0) |
| rsqrt | 714.75 us (±0.21) | 102.7 G (±0.0) |

### CCCL lib bench_cccl_lib_minimd (from bench_cccl_lib, median ± half-range over 3 runs)

| Workload | GPU Time |
| --- | ---: |
| LJ_32k | 30.807 ms (±0.049) |
| EAM_32k | 53.636 ms (±0.040) |

### CCCL lib bench_cccl_lib_npb_ep (from bench_cccl_lib, median ± half-range over 3 runs)

| Class | GPU Time | Elem/s |
| --- | ---: | ---: |
| B | 135.548 ms (±0.084) | 15.8 G (±0.0) |

### CCCL lib bench_cccl_lib_chaotic_ode (from bench_cccl_lib, median ± half-range over 3 runs)

| GPU Time |
| ---: |
| 641.714 ms (±0.098) |

### CCCL lib bench_cccl_lib_stiff_ode (from bench_cccl_lib, median ± half-range over 3 runs)

| Problem | Cells | GPU Time |
| --- | ---: | ---: |
| E5 | 16384 | 115.922 ms (±0.011) |
| Robertson | 16384 | 43.271 ms (±0.005) |
| E5 | 65536 | 278.746 ms (±0.070) |
| Robertson | 65536 | 102.101 ms (±0.015) |

### CCCL lib bench_cccl_lib_orient2d (from bench_cccl_lib, median ± half-range over 3 runs)

| Input | TwoSum | GPU Time | Elem/s | Wrong Signs | Verdict |
| --- | --- | ---: | ---: | ---: | --- |
| Random | inline | 1.111 ms (±0.001) | 0.9 G (±0.0) | 0 | PASS |
| NearCollinear | inline | 1.114 ms (±0.001) | 0.9 G (±0.0) | 2954 | FAIL |
| WideNearCollinear | inline | 1.180 ms (±0.002) | 0.9 G (±0.0) | 0 | PASS |
| Random | call | 1.716 ms (±0.000) | 0.6 G (±0.0) | 0 | PASS |
| NearCollinear | call | 1.716 ms (±0.001) | 0.6 G (±0.0) | 2954 | FAIL |
| WideNearCollinear | call | 1.703 ms (±0.001) | 0.6 G (±0.0) | 0 | PASS |

