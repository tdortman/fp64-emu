### DGEMM (N = 4096, from bench_dgemm, median ± half-range over 3 runs)

| Method                    | Dist      |           GPU Time | ExactMatch |            ExactULP | ExactFrobErr | GradeARatio | KOrderExact | FallbackCells |
| ------------------------- | --------- | -----------------: | ---------- | ------------------: | -----------: | ----------: | ----------- | ------------: |
| `cuBLAS_Native_FP64`      | Uniform   | 80.774 ms (±0.303) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Native_FP64`      | WideRange | 80.779 ms (±0.270) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_Native_FP64`      | DiagScale | 80.777 ms (±0.059) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | Uniform   | 81.288 ms (±0.166) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | WideRange | 81.288 ms (±0.019) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | DiagScale | 81.286 ms (±0.026) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Uniform   |  7.357 ms (±0.046) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Dynamic` | WideRange | 81.167 ms (±0.159) | no         |          2570304580 |     2.08e-15 |    2.67e+00 | no          |             - |
| `cuBLAS_FP64_Emu_Dynamic` | DiagScale | 81.178 ms (±0.167) | no         |            95100722 |     2.08e-15 |    2.61e+00 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Uniform   |  7.885 ms (±0.050) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | WideRange |  7.886 ms (±0.044) | no         |                  42 |     8.11e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | DiagScale |  7.876 ms (±0.036) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Uniform   |  4.422 ms (±0.043) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | WideRange |  3.980 ms (±0.013) | no         | 9252964132471780675 |     9.84e-01 |    4.98e+14 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | DiagScale |  4.266 ms (±0.034) | no         | 9256933786363036165 |     5.18e-01 |    2.57e+14 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Uniform   |  5.599 ms (±0.046) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | WideRange |  5.577 ms (±0.042) | no         | 9219256747677602438 |     2.21e-02 |    1.54e+13 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | DiagScale |  5.621 ms (±0.036) | no         | 9232785140544260605 |     6.80e-02 |    3.88e+13 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Uniform   |  7.368 ms (±0.025) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | WideRange |  7.382 ms (±0.024) | no         | 9141832146177546933 |     8.66e-05 |    5.82e+10 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | DiagScale |  7.401 ms (±0.022) | no         | 9154834301217070435 |     2.66e-04 |    1.64e+11 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Uniform   |  4.899 ms (±0.030) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | WideRange |  4.908 ms (±0.025) | no         |              105009 |     8.11e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | DiagScale |  4.912 ms (±0.023) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Uniform   |  6.030 ms (±0.018) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | WideRange |  6.033 ms (±0.020) | no         |                   1 |     8.16e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | DiagScale |  6.035 ms (±0.018) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Uniform   |  7.841 ms (±0.046) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | WideRange |  7.847 ms (±0.040) | no         |                   1 |     8.16e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | DiagScale |  7.851 ms (±0.031) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `Native_FP64`             | Uniform   | 70.807 ms (±0.001) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `Native_FP64`             | WideRange | 70.809 ms (±0.004) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `Native_FP64`             | DiagScale | 70.446 ms (±0.001) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `uFP64`                   | Uniform   | 92.770 ms (±0.696) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `uFP64`                   | WideRange | 92.998 ms (±0.408) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `uFP64`                   | DiagScale | 92.965 ms (±0.133) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `DualPipe_BitExact`       | Uniform   | 54.476 ms (±0.607) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `DualPipe_BitExact`       | WideRange | 54.447 ms (±0.332) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `DualPipe_BitExact`       | DiagScale | 54.376 ms (±0.218) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `GradeA_TC_uFP64`         | Uniform   |  6.145 ms (±0.054) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `GradeA_TC_uFP64`         | WideRange |  6.156 ms (±0.042) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `GradeA_TC_uFP64`         | DiagScale |  6.133 ms (±0.029) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `Exact_TC_uFP64`          | Uniform   |  6.361 ms (±0.011) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |
| `Exact_TC_uFP64`          | WideRange |  6.384 ms (±0.011) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |
| `Exact_TC_uFP64`          | DiagScale |  6.359 ms (±0.013) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |

### DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm, median ± half-range over 3 runs)

| Method                    | Dist      |           GPU Time | ExactMatch |            ExactULP | GradeARatio | FallbackCells |
| ------------------------- | --------- | -----------------: | ---------- | ------------------: | ----------: | ------------: |
| `cuBLAS_Native_FP64`      | Demmel_2b |  1.313 ms (±0.001) | no         |                   7 |    4.89e+00 |             - |
| `cuBLAS_Native_FP64`      | Demmel_2c |  1.313 ms (±0.003) | no         |              575398 |    1.81e+00 |             - |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2b |  1.353 ms (±0.001) | no         |                   7 |    4.89e+00 |             - |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2c |  1.353 ms (±0.001) | no         |              575398 |    1.81e+00 |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2b |  1.414 ms (±0.003) | no         |                  11 |    6.34e+00 |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2c |  1.410 ms (±0.003) | no         |             1771590 |    2.47e+00 |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2b |  1.442 ms (±0.004) | no         |                  11 |    6.34e+00 |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2c |  1.441 ms (±0.000) | no         |             1771590 |    2.47e+00 |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2b |  174.63 us (±0.15) | no         |    2189185967831364 |    1.20e+15 |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2c |  174.66 us (±0.17) | no         | 9299460800117310732 |    4.47e+14 |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2b |  243.68 us (±0.15) | no         |      54512298329158 |    4.92e+13 |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2c |  243.86 us (±0.24) | no         | 9219611030913925198 |    6.02e+13 |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2b |  348.62 us (±0.52) | no         |        170113521696 |    1.36e+11 |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2c |  348.57 us (±0.62) | no         | 9138483877735346903 |    2.06e+11 |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2b |  202.57 us (±0.36) | no         |    2189185967831364 |    1.20e+15 |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2c |  202.89 us (±0.34) | no         | 9300941792904889573 |    4.60e+14 |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Demmel_2b |  271.61 us (±0.30) | no         |      54512298329158 |    4.92e+13 |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Demmel_2c |  271.40 us (±0.06) | no         | 9218261963072126006 |    6.01e+13 |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Demmel_2b |  376.21 us (±0.85) | no         |        170113521696 |    1.36e+11 |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Demmel_2c |  376.03 us (±0.86) | no         | 9137236582406117397 |    2.07e+11 |             - |
| `Native_FP64`             | Demmel_2b |  1.280 ms (±0.000) | no         |                  32 |    1.90e+01 |             - |
| `Native_FP64`             | Demmel_2c |  1.280 ms (±0.000) | no         |             2961475 |    4.14e+00 |             - |
| `uFP64`                   | Demmel_2b |  8.492 ms (±0.001) | no         |                  32 |    1.90e+01 |             - |
| `uFP64`                   | Demmel_2c |  9.310 ms (±0.002) | no         |             2961475 |    4.14e+00 |             - |
| `DualPipe_BitExact`       | Demmel_2b |  4.036 ms (±0.000) | no         |                  32 |    1.90e+01 |             - |
| `DualPipe_BitExact`       | Demmel_2c |  4.421 ms (±0.001) | no         |             2961475 |    4.14e+00 |             - |
| `GradeA_TC_uFP64`         | Demmel_2b | 31.973 ms (±0.089) | yes        |                   0 |    0.00e+00 |             - |
| `GradeA_TC_uFP64`         | Demmel_2c | 33.296 ms (±0.078) | yes        |                   0 |    0.00e+00 |             - |
| `Exact_TC_uFP64`          | Demmel_2b | 37.564 ms (±0.093) | yes        |                   0 |    0.00e+00 |             0 |
| `Exact_TC_uFP64`          | Demmel_2c | 39.061 ms (±0.064) | yes        |                   0 |    0.00e+00 |             0 |

### DGEMM outlier/band/K sweep (from bench_dgemm, median ± half-range over 3 runs)

| Case          | Method                    |           GPU Time | FallbackCells |
| ------------- | ------------------------- | -----------------: | ------------: |
| Outlier_0.1%  | `cuBLAS_Native_FP64`      | 10.415 ms (±0.015) |             - |
| Outlier_1%    | `cuBLAS_Native_FP64`      | 10.363 ms (±0.001) |             - |
| Outlier_5%    | `cuBLAS_Native_FP64`      | 10.362 ms (±0.001) |             - |
| Bands_2       | `cuBLAS_Native_FP64`      | 10.363 ms (±0.001) |             - |
| Bands_4       | `cuBLAS_Native_FP64`      | 10.363 ms (±0.000) |             - |
| Bands_8       | `cuBLAS_Native_FP64`      | 10.363 ms (±0.001) |             - |
| K8192_Uniform | `cuBLAS_Native_FP64`      | 41.394 ms (±0.003) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Dynamic` |  1.492 ms (±0.006) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Dynamic` |  1.492 ms (±0.006) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Dynamic` |  1.492 ms (±0.006) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Dynamic` |  1.494 ms (±0.005) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Dynamic` |  1.119 ms (±0.005) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Dynamic` |  1.100 ms (±0.004) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Dynamic` |  5.430 ms (±0.016) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Fixed55` |  746.34 us (±1.60) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Fixed55` |  746.24 us (±1.83) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Fixed55` |  746.33 us (±1.66) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Fixed55` |  747.33 us (±1.70) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Fixed55` |  747.38 us (±1.78) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Fixed55` |  734.04 us (±1.12) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed55` |  2.777 ms (±0.012) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Fixed64` |  997.69 us (±4.99) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Fixed64` |  997.45 us (±4.26) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Fixed64` |  997.33 us (±3.25) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Fixed64` |  1.000 ms (±0.003) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Fixed64` |  1.001 ms (±0.003) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Fixed64` |  989.47 us (±1.51) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed64` |  3.722 ms (±0.016) |             - |
| Outlier_0.1%  | `uFP64`                   | 11.826 ms (±0.043) |             - |
| Outlier_1%    | `uFP64`                   | 11.851 ms (±0.034) |             - |
| Outlier_5%    | `uFP64`                   | 11.987 ms (±0.028) |             - |
| Bands_2       | `uFP64`                   | 18.692 ms (±0.038) |             - |
| Bands_4       | `uFP64`                   | 40.689 ms (±0.050) |             - |
| Bands_8       | `uFP64`                   | 51.553 ms (±0.030) |             - |
| K8192_Uniform | `uFP64`                   | 47.884 ms (±0.040) |             - |
| Outlier_0.1%  | `DualPipe_BitExact`       |  6.772 ms (±0.064) |             - |
| Outlier_1%    | `DualPipe_BitExact`       |  6.877 ms (±0.067) |             - |
| Outlier_5%    | `DualPipe_BitExact`       |  7.122 ms (±0.054) |             - |
| Bands_2       | `DualPipe_BitExact`       |  8.164 ms (±0.029) |             - |
| Bands_4       | `DualPipe_BitExact`       | 11.877 ms (±0.053) |             - |
| Bands_8       | `DualPipe_BitExact`       | 12.680 ms (±0.038) |             - |
| K8192_Uniform | `DualPipe_BitExact`       | 27.702 ms (±0.115) |             - |
| Outlier_0.1%  | `Exact_TC_uFP64`          |  1.320 ms (±0.029) |             0 |
| Outlier_1%    | `Exact_TC_uFP64`          |  3.752 ms (±0.018) |             0 |
| Outlier_5%    | `Exact_TC_uFP64`          | 11.625 ms (±0.101) |             0 |
| Bands_2       | `Exact_TC_uFP64`          |  1.625 ms (±0.012) |             0 |
| Bands_4       | `Exact_TC_uFP64`          |  2.811 ms (±0.031) |             0 |
| Bands_8       | `Exact_TC_uFP64`          |  5.209 ms (±0.023) |             0 |
| K8192_Uniform | `Exact_TC_uFP64`          |  3.946 ms (±0.025) |             0 |

### Synthetic 3-band IPM LP (from bench_ipm, median ± half-range over 3 runs)

| Backend                   | Status    | Iters | PrimalRes |         DGEMM ms |         Total ms |       Speedup |
| ------------------------- | --------- | ----: | --------: | ---------------: | ---------------: | ------------: |
| `cuBLAS_Native_FP64`      | CONVERGED |    24 |  9.24e-16 |  8390.59 (±0.57) |  8875.94 (±1.97) | 1.00x (±0.00) |
| `cuBLAS_FP64_Emu_Dynamic` | CONVERGED |    24 |  8.92e-16 |  5269.30 (±0.39) |  5744.09 (±0.59) | 1.55x (±0.01) |
| `cuBLAS_FP64_Emu_Fixed55` | STALLED   |    39 |  1.82e-01 |   733.73 (±0.71) |  1535.96 (±0.56) |             - |
| `DualPipe_BitExact`       | CONVERGED |    24 |  8.95e-16 | 5776.14 (±11.58) | 6254.67 (±11.64) | 1.42x (±0.00) |
| `Exact_TC_uFP64`          | CONVERGED |    24 |  9.01e-16 |   905.69 (±7.94) | 1386.65 (±10.34) | 6.40x (±0.05) |

### Scalar ops (Gop/s, from bench_ops, median ± half-range over 3 runs)

| Method                      |      `add` |       `mul` |        `fma` |      `div` |    `sqrt` |   `rsqrt` |
| --------------------------- | ---------: | ----------: | -----------: | ---------: | --------: | --------: |
| `Native_FP64`               |   820 (±5) |    816 (±2) |     816 (±1) |   109 (±0) |  109 (±0) |  169 (±0) |
| `DF64_48b`                  | 2553 (±46) |  6677 (±81) |            - |          - |         - |         - |
| `CCCL_fp32mp2_mid`          | 4501 (±21) | 5972 (±154) |   3273 (±15) | 2900 (±92) | 1302 (±2) | 1359 (±0) |
| `TF72_72b`                  | 1122 (±19) |    983 (±6) |            - |          - |         - |         - |
| `uFP64_61b`                 | 2245 (±26) |  2979 (±56) |   1253 (±10) |          - |         - |         - |
| `uFP64_DualPipe`            | 2836 (±14) |  3064 (±16) |    1829 (±6) |   766 (±2) |         - |         - |
| `uFP64_Exact`               |  1233 (±8) |  1370 (±10) |     858 (±3) |   534 (±8) |  729 (±2) | 1003 (±0) |
| `uFP64_Exact_Native`        |  1237 (±8) |  1374 (±10) |     848 (±6) |   537 (±1) |  729 (±2) | 1003 (±0) |
| `SoftFloat`                 |   508 (±4) |    556 (±4) |     307 (±1) |   248 (±0) |  342 (±1) |         - |
| `Mesa_float64`              |   490 (±1) |    533 (±2) |            - |          - |  189 (±0) |         - |
| `uFP64_Exact_DualPipe`      | 1830 (±29) |  2051 (±36) |    1477 (±5) |   578 (±0) |         - |         - |
| `BFP64_58b`                 | 26112 (±0) |  3388 (±10) |            - |          - |         - |         - |
| `CCCL_fp64emu_mid`          |   955 (±6) |   1395 (±8) |            - |          - |         - |         - |
| `CCCL_fp64emu_high`         |   542 (±3) |    570 (±4) |            - |   229 (±0) |  258 (±0) |  123 (±0) |
| `CCCL_fp64emu_unp_mid`      | 1178 (±10) |   2348 (±4) |            - |   260 (±2) |  285 (±0) |  144 (±0) |
| `CCCL_fp64emu_unp_high`     |   840 (±4) |   1223 (±8) |            - |          - |         - |         - |
| `TF64_Anchored`             |          - |  2037 (±12) |            - |          - |         - |         - |
| `TF64_DualPipe`             |          - |  2531 (±54) |            - |          - |         - |         - |
| `BFP64_DualPipe`            |          - |   4188 (±0) |   4937 (±75) |          - |         - |         - |
| `DF64_Kouya26_48b`          |          - |           - |   2889 (±49) |          - |         - |         - |
| `DF64_Opt_48b`              |          - |           - |   3108 (±15) | 2901 (±34) |         - |         - |
| `DF64_Lazy_48b`             |          - |           - |   5018 (±99) |          - |         - |         - |
| `CCCL_fp32mp2_low`          |          - |           - |   3674 (±16) |          - |         - |         - |
| `TF72_Kouya26_72b`          |          - |           - |     670 (±6) |          - |         - |         - |
| `BFP64_SplitAcc_58b`        |          - |           - |    4426 (±0) |          - |         - |         - |
| `TC_FP64_MMA_S8`            |          - |           - |   7431 (±45) |          - |         - |         - |
| `Ozaki2_CRT_S8`             |          - |           - | 29422 (±210) |          - |         - |         - |
| `Ozaki2_DualPipe`           |          - |           - |   29001 (±0) |          - |         - |         - |
| `TriPipe_TC_BFP_Native`     |          - |           - |   6504 (±40) |          - |         - |         - |
| `CCCL_fp64emu_mid_mad`      |          - |           - |     446 (±3) |          - |         - |         - |
| `CCCL_fp64emu_high_fma`     |          - |           - |     254 (±2) |          - |         - |         - |
| `CCCL_fp64emu_unp_mid_mad`  |          - |           - |     798 (±3) |          - |         - |         - |
| `CCCL_fp64emu_unp_mid_fma`  |          - |           - |     337 (±2) |          - |         - |         - |
| `CCCL_fp64emu_unp_high_fma` |          - |           - |     339 (±2) |          - |         - |         - |
| `uFP64_Cubic_60b`           |          - |           - |            - |   720 (±2) |  981 (±2) | 1051 (±0) |

### Transcendentals vs Native_FP64 (from bench_ops, median ± half-range over 3 runs)

| Domain | Method               | Ops |  Min Speedup |  Max Speedup |
| ------ | -------------------- | --: | -----------: | -----------: |
| Narrow | `uFP64_Exact`        |  19 | 0.15x (sinh) |  1.55x (exp) |
| Narrow | `uFP64_Exact_Native` |  19 | 0.15x (sinh) |  1.54x (exp) |
| Narrow | `uFP64_Fast`         |  19 | 1.62x (atan) | 6.65x (erfc) |
| Wide   | `uFP64_Exact`        |  19 | 0.27x (erfc) |  1.58x (exp) |
| Wide   | `uFP64_Exact_Native` |  19 | 0.27x (erfc) |  1.58x (exp) |
| Wide   | `uFP64_Fast`         |  19 |  1.17x (sin) | 4.39x (tanh) |

### Transcendentals per-op (uFP64_Exact vs Native_FP64, median ± half-range over 3 runs)

| Domain | Op      |        Native_FP64 |        uFP64_Exact | Speedup |         SlowPath |
| ------ | ------- | -----------------: | -----------------: | ------: | ---------------: |
| Narrow | `log`   |  4.761 ms (±0.013) |  3.465 ms (±0.005) |   1.37x |   0.0008% (1075) |
| Narrow | `log2`  |  5.088 ms (±0.013) |  3.555 ms (±0.002) |   1.43x |   0.0008% (1016) |
| Narrow | `log10` |  5.062 ms (±0.014) |  3.766 ms (±0.001) |   1.34x |    0.0007% (955) |
| Narrow | `log1p` |  8.299 ms (±0.000) |  5.759 ms (±0.028) |   1.44x |  0.0121% (16155) |
| Narrow | `exp`   |  2.585 ms (±0.000) |  1.667 ms (±0.005) |   1.55x |   0.0008% (1029) |
| Narrow | `exp2`  |  2.747 ms (±0.000) |  1.836 ms (±0.007) |   1.50x |   0.0008% (1042) |
| Narrow | `expm1` |  3.191 ms (±0.000) |  3.413 ms (±0.008) |   0.93x |  0.0122% (16273) |
| Narrow | `sin`   |  3.146 ms (±0.000) |  4.434 ms (±0.028) |   0.71x |  0.0486% (65003) |
| Narrow | `cos`   |  3.146 ms (±0.000) |  4.031 ms (±0.019) |   0.78x |  0.0491% (65640) |
| Narrow | `tan`   |  4.324 ms (±0.001) |  9.874 ms (±0.031) |   0.44x | 0.0977% (130561) |
| Narrow | `atan`  |  4.021 ms (±0.000) |  6.978 ms (±0.011) |   0.58x |  0.0122% (16298) |
| Narrow | `atan2` |  5.849 ms (±0.001) |  8.469 ms (±0.012) |   0.69x |  0.0122% (16304) |
| Narrow | `pow`   | 13.434 ms (±0.001) |  9.951 ms (±0.023) |   1.35x |   0.0062% (8241) |
| Narrow | `cbrt`  |  2.163 ms (±0.000) |  2.692 ms (±0.003) |   0.80x |   0.0008% (1025) |
| Narrow | `hypot` |  2.390 ms (±0.000) |  3.141 ms (±0.003) |   0.76x |   0.0008% (1094) |
| Narrow | `sinh`  |  1.598 ms (±0.000) | 10.313 ms (±0.004) |   0.15x |  0.0487% (65152) |
| Narrow | `cosh`  |  3.346 ms (±0.000) |  4.397 ms (±0.005) |   0.76x |   0.0015% (1999) |
| Narrow | `tanh`  |  6.024 ms (±0.001) |  6.409 ms (±0.005) |   0.94x |  0.0244% (32557) |
| Narrow | `erfc`  |  9.949 ms (±0.001) | 10.074 ms (±0.024) |   0.99x |   0.0030% (4041) |
| Wide   | `log`   |  4.916 ms (±0.000) |  4.233 ms (±0.030) |   1.16x |   0.0008% (1065) |
| Wide   | `log2`  |  5.237 ms (±0.001) |  4.451 ms (±0.001) |   1.18x |    0.0006% (860) |
| Wide   | `log10` |  5.237 ms (±0.001) |  4.720 ms (±0.000) |   1.11x |   0.0010% (1354) |
| Wide   | `log1p` |  8.494 ms (±0.001) |  8.447 ms (±0.003) |   1.01x |  0.0119% (15936) |
| Wide   | `exp`   |  2.753 ms (±0.000) |  1.739 ms (±0.000) |   1.58x |    0.0007% (957) |
| Wide   | `exp2`  |  2.915 ms (±0.000) |  2.719 ms (±0.006) |   1.07x |    0.0007% (959) |
| Wide   | `expm1` |  3.688 ms (±0.000) |  7.286 ms (±0.001) |   0.51x |   0.0060% (8076) |
| Wide   | `sin`   |  3.353 ms (±0.001) |  7.133 ms (±0.002) |   0.47x |  0.0484% (64666) |
| Wide   | `cos`   |  3.352 ms (±0.000) |  7.083 ms (±0.001) |   0.47x |  0.0498% (66536) |
| Wide   | `tan`   |  5.627 ms (±0.001) | 14.031 ms (±0.006) |   0.40x | 0.0985% (131647) |
| Wide   | `atan`  |  4.793 ms (±0.000) |  8.262 ms (±0.003) |   0.58x |  0.0123% (16380) |
| Wide   | `atan2` |  6.027 ms (±0.000) | 15.095 ms (±0.006) |   0.40x |  0.0120% (15996) |
| Wide   | `pow`   | 13.610 ms (±0.002) | 12.000 ms (±0.001) |   1.13x |   0.0063% (8429) |
| Wide   | `cbrt`  |  2.339 ms (±0.000) |  2.761 ms (±0.002) |   0.85x |   0.0008% (1054) |
| Wide   | `hypot` |  2.562 ms (±0.000) |  3.102 ms (±0.001) |   0.83x |    0.0007% (971) |
| Wide   | `sinh`  |  6.458 ms (±0.001) | 10.641 ms (±0.001) |   0.61x |  0.0244% (32593) |
| Wide   | `cosh`  |  3.517 ms (±0.000) |  8.459 ms (±0.000) |   0.42x |   0.0012% (1643) |
| Wide   | `tanh`  |  6.208 ms (±0.001) |  9.907 ms (±0.002) |   0.63x |  0.0239% (31925) |
| Wide   | `erfc`  | 10.124 ms (±0.001) | 37.455 ms (±0.007) |   0.27x |   0.0032% (4253) |

### miniMD (from bench_minimd, median ± half-range over 3 runs)

| Workload | Method                |           GPU Time | Pos RMSD | Bit-Exact |
| -------- | --------------------- | -----------------: | -------: | --------- |
| LJ_32k   | Native_FP64           | 14.051 ms (±0.035) | 0.00e+00 | yes       |
| EAM_32k  | Native_FP64           | 23.799 ms (±0.059) | 0.00e+00 | yes       |
| LJ_32k   | uFP64                 |  9.068 ms (±0.036) | 0.00e+00 | yes       |
| EAM_32k  | uFP64                 | 16.460 ms (±0.042) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_native          |  8.876 ms (±0.002) | 0.00e+00 | yes       |
| EAM_32k  | uFP64_native          | 15.939 ms (±0.020) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_DualPipe        |  7.398 ms (±0.058) | 0.00e+00 | yes       |
| EAM_32k  | uFP64_DualPipe        | 13.188 ms (±0.025) | 0.00e+00 | yes       |
| LJ_32k   | SoftFloat             | 27.398 ms (±0.120) | 0.00e+00 | yes       |
| EAM_32k  | SoftFloat             | 43.338 ms (±0.005) | 0.00e+00 | yes       |
| LJ_32k   | SoftFloat_Inline      | 29.583 ms (±0.017) | 0.00e+00 | yes       |
| EAM_32k  | SoftFloat_Inline      | 49.124 ms (±0.021) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_fast            | 10.318 ms (±0.022) | 1.20e-14 | no        |
| EAM_32k  | uFP64_fast            | 18.742 ms (±0.008) | 7.18e-15 | no        |
| LJ_32k   | DF64_48b              |  7.727 ms (±0.002) | 7.80e-13 | no        |
| EAM_32k  | DF64_48b              | 23.920 ms (±0.002) | 8.04e-13 | no        |
| LJ_32k   | CCCL_fp32mp2_mid      |  3.958 ms (±0.008) | 7.88e-13 | no        |
| EAM_32k  | CCCL_fp32mp2_mid      |  7.835 ms (±0.003) | 8.14e-13 | no        |
| LJ_32k   | CCCL_fp64emu_high     | 21.140 ms (±0.003) | 0.00e+00 | yes       |
| EAM_32k  | CCCL_fp64emu_high     | 40.530 ms (±0.007) | 0.00e+00 | yes       |
| LJ_32k   | CCCL_fp64emu_unp_mid  | 14.106 ms (±0.013) | 9.19e-15 | no        |
| EAM_32k  | CCCL_fp64emu_unp_mid  | 30.726 ms (±0.028) | 2.32e-15 | no        |
| LJ_32k   | CCCL_fp64emu_unp_high | 15.763 ms (±0.003) | 9.21e-15 | no        |
| EAM_32k  | CCCL_fp64emu_unp_high | 32.418 ms (±0.017) | 2.32e-15 | no        |

### NPB EP (from bench_npb_ep, median ± half-range over 3 runs)

| Class | Method                  |            GPU Time | Sum Err | Bit-Exact |
| ----- | ----------------------- | ------------------: | ------: | --------- |
| B     | Native_FP64_libm        |  77.187 ms (±0.114) | 4.5e-13 | no        |
| B     | Native_FP64             |  74.470 ms (±0.157) | 4.5e-13 | yes       |
| B     | uFP64                   |  35.861 ms (±0.159) | 4.5e-13 | yes       |
| B     | uFP64_native            |  36.026 ms (±0.053) | 4.5e-13 | yes       |
| B     | uFP64_DualPipe          |  29.521 ms (±0.082) | 4.5e-13 | yes       |
| B     | SoftFloat               | 133.935 ms (±0.019) | 4.5e-13 | yes       |
| B     | SoftFloat_Inline        | 137.967 ms (±0.126) | 4.5e-13 | yes       |
| B     | uFP64_fast              |  29.213 ms (±0.049) | 7.1e-13 | no        |
| B     | DF64_48b                |   8.572 ms (±0.054) | 4.8e-13 | no        |
| B     | DF64_48b_fdlibm         |  11.331 ms (±0.021) | 5.2e-13 | no        |
| B     | CCCL_fp32mp2_mid        |   6.272 ms (±0.017) | 4.8e-13 | no        |
| B     | CCCL_fp32mp2_mid_fdlibm |   9.993 ms (±0.010) | 5.0e-13 | no        |
| B     | CCCL_fp64emu_high       | 103.298 ms (±0.041) | 4.5e-13 | yes       |
| B     | CCCL_fp64emu_unp_mid    |  43.707 ms (±0.047) | 5.5e-13 | no        |
| B     | CCCL_fp64emu_unp_high   |  70.204 ms (±0.172) | 4.6e-13 | no        |

### Burrau ODE (from bench_chaotic_ode, median ± half-range over 3 runs)

| Method                |            GPU Time | Bit-Exact |
| --------------------- | ------------------: | --------- |
| Native_FP64           | 227.369 ms (±0.534) | yes       |
| uFP64                 | 169.604 ms (±0.166) | yes       |
| uFP64_native          | 170.416 ms (±0.010) | yes       |
| uFP64_DualPipe        | 143.822 ms (±0.155) | yes       |
| SoftFloat             | 841.795 ms (±0.114) | yes       |
| SoftFloat_Inline      | 748.646 ms (±1.742) | yes       |
| uFP64_fast            | 136.088 ms (±0.081) | no        |
| DF64_48b              |  40.738 ms (±0.079) | no        |
| CCCL_fp32mp2_mid      |  39.856 ms (±0.127) | no        |
| CCCL_fp64emu_high     | 512.580 ms (±0.091) | yes       |
| CCCL_fp64emu_unp_mid  | 342.408 ms (±0.268) | no        |
| CCCL_fp64emu_unp_high | 371.715 ms (±0.204) | no        |

### Stiff ODE (from bench_stiff_ode, median ± half-range over 3 runs)

| Problem   | Cells | Method                |            GPU Time | Max Tol Err |           Native Share | Bit-Exact |
| --------- | ----: | --------------------- | ------------------: | ----------: | ---------------------: | --------- |
| E5        | 16384 | Native_FP64           |  31.554 ms (±0.107) |    0.00e+00 |                   100% | yes       |
| Robertson | 16384 | Native_FP64           |  11.888 ms (±0.045) |    0.00e+00 |                   100% | yes       |
| E5        | 65536 | Native_FP64           | 104.167 ms (±0.374) |    0.00e+00 |                   100% | yes       |
| Robertson | 65536 | Native_FP64           |  39.013 ms (±0.069) |    0.00e+00 |                   100% | yes       |
| E5        | 16384 | uFP64                 |  53.533 ms (±0.131) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | uFP64                 |  19.281 ms (±0.030) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | uFP64                 | 112.089 ms (±0.482) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | uFP64                 |  41.309 ms (±0.085) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | uFP64_native          |  53.651 ms (±0.153) |    0.00e+00 |               fallback | yes       |
| Robertson | 16384 | uFP64_native          |  19.958 ms (±0.021) |    0.00e+00 |               fallback | yes       |
| E5        | 65536 | uFP64_native          | 112.466 ms (±0.161) |    0.00e+00 |               fallback | yes       |
| Robertson | 65536 | uFP64_native          |  41.905 ms (±0.003) |    0.00e+00 |               fallback | yes       |
| E5        | 16384 | uFP64_DualPipe        |  31.555 ms (±0.003) |    0.00e+00 |     100% (native-only) | yes       |
| Robertson | 16384 | uFP64_DualPipe        |  11.890 ms (±0.000) |    0.00e+00 |     100% (native-only) | yes       |
| E5        | 65536 | uFP64_DualPipe        |  73.083 ms (±0.052) |    0.00e+00 |                  66.8% | yes       |
| Robertson | 65536 | uFP64_DualPipe        |  39.965 ms (±0.029) |    0.00e+00 | 33.3% (1:2 warp split) | yes       |
| E5        | 16384 | SoftFloat             | 164.975 ms (±0.028) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | SoftFloat             |  59.534 ms (±0.006) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | SoftFloat             | 368.687 ms (±0.195) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | SoftFloat             |  90.372 ms (±0.030) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | SoftFloat_Inline      | 271.742 ms (±0.254) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | SoftFloat_Inline      |  92.935 ms (±0.124) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | SoftFloat_Inline      | 528.564 ms (±1.907) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | SoftFloat_Inline      | 184.137 ms (±0.395) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | uFP64_fast            |  36.572 ms (±0.114) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | uFP64_fast            |  12.130 ms (±0.002) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | uFP64_fast            |  78.750 ms (±0.216) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | uFP64_fast            |  26.658 ms (±0.031) |    3.45e-03 |                     0% | no        |
| E5        | 16384 | DF64_48b              |  10.471 ms (±0.006) |    4.33e+06 |                     0% | no        |
| Robertson | 16384 | DF64_48b              |   4.790 ms (±0.006) |    3.68e-03 |                     0% | no        |
| E5        | 65536 | DF64_48b              |  23.027 ms (±0.027) |    5.11e+06 |                     0% | no        |
| Robertson | 65536 | DF64_48b              |   9.459 ms (±0.006) |    3.92e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp32mp2_mid      |   8.576 ms (±0.000) |    5.93e+06 |                     0% | no        |
| Robertson | 16384 | CCCL_fp32mp2_mid      |   4.046 ms (±0.000) |    3.77e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp32mp2_mid      |  18.912 ms (±0.023) |    6.35e+06 |                     0% | no        |
| Robertson | 65536 | CCCL_fp32mp2_mid      |   7.736 ms (±0.003) |    4.56e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp64emu_high     | 106.347 ms (±0.178) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | CCCL_fp64emu_high     |  37.428 ms (±0.021) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | CCCL_fp64emu_high     | 237.054 ms (±0.361) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | CCCL_fp64emu_high     |  85.092 ms (±0.044) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | CCCL_fp64emu_unp_mid  |  45.462 ms (±0.139) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | CCCL_fp64emu_unp_mid  |  18.362 ms (±0.034) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp64emu_unp_mid  |  98.335 ms (±0.035) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | CCCL_fp64emu_unp_mid  |  39.329 ms (±0.023) |    3.45e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp64emu_unp_high |  55.392 ms (±0.087) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | CCCL_fp64emu_unp_high |  21.846 ms (±0.075) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp64emu_unp_high | 128.186 ms (±0.032) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | CCCL_fp64emu_unp_high |  48.568 ms (±0.024) |    3.45e-03 |                     0% | no        |

### orient2d (from bench_orient2d, median ± half-range over 3 runs)

| Input             | TwoSum | Method                  |          GPU Time | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------------- | ----------------: | ----------: | ------- |
| NearCollinear     | inline | `Native_FP64`           | 581.71 us (±1.15) |           0 | PASS    |
| WideNearCollinear | inline | `Native_FP64`           | 581.63 us (±1.12) |           0 | PASS    |
| NearCollinear     | call   | `Native_FP64`           | 600.25 us (±0.02) |           0 | PASS    |
| WideNearCollinear | call   | `Native_FP64`           | 600.04 us (±0.07) |           0 | PASS    |
| NearCollinear     | inline | `uFP64`                 | 670.08 us (±0.94) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64`                 | 664.22 us (±1.11) |           0 | PASS    |
| NearCollinear     | call   | `uFP64`                 | 618.26 us (±5.98) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64`                 | 614.53 us (±5.60) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_native`          | 614.47 us (±3.49) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_native`          | 619.60 us (±2.82) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_native`          | 612.52 us (±6.97) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_native`          | 610.04 us (±7.15) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_DualPipe`        | 530.56 us (±1.28) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_DualPipe`        | 527.12 us (±1.41) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_DualPipe`        | 500.65 us (±1.29) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_DualPipe`        | 495.41 us (±1.23) |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat`             | 1.137 ms (±0.001) |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat`             | 926.63 us (±4.28) |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat`             | 1.055 ms (±0.003) |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat`             | 862.19 us (±1.67) |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat_Inline`      | 1.532 ms (±0.001) |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat_Inline`      | 1.472 ms (±0.001) |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat_Inline`      | 1.004 ms (±0.000) |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat_Inline`      | 772.84 us (±3.73) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_fast`            | 503.78 us (±0.31) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_fast`            | 504.05 us (±4.10) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_fast`            | 618.81 us (±4.45) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_fast`            | 617.27 us (±4.36) |           0 | PASS    |
| NearCollinear     | inline | `DF64_48b`              | 170.42 us (±0.08) |      581475 | FAIL    |
| WideNearCollinear | inline | `DF64_48b`              | 167.98 us (±0.05) |      931956 | FAIL    |
| NearCollinear     | call   | `DF64_48b`              | 380.73 us (±2.14) |      581475 | FAIL    |
| WideNearCollinear | call   | `DF64_48b`              | 379.08 us (±2.00) |      931956 | FAIL    |
| NearCollinear     | inline | `TF72_72b`              | 420.85 us (±2.60) |       99926 | FAIL    |
| WideNearCollinear | inline | `TF72_72b`              | 417.34 us (±2.43) |      931956 | FAIL    |
| NearCollinear     | call   | `TF72_72b`              | 571.38 us (±3.89) |       99926 | FAIL    |
| WideNearCollinear | call   | `TF72_72b`              | 561.87 us (±3.94) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_mid`      |  98.93 us (±0.16) |      609265 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_mid`      |  98.30 us (±0.00) |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_mid`      | 379.51 us (±1.43) |      609265 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_mid`      | 379.33 us (±1.42) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_high`     | 172.58 us (±0.85) |      636353 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_high`     | 175.56 us (±0.82) |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_high`     | 380.79 us (±1.46) |      636353 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_high`     | 379.44 us (±1.37) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_mid`      | 532.83 us (±0.33) |         408 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_mid`      | 529.40 us (±0.25) |         442 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_mid`      | 553.51 us (±2.47) |         408 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_mid`      | 535.40 us (±1.79) |         442 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_high`     | 1.016 ms (±0.006) |        2954 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_high`     | 1.065 ms (±0.005) |           0 | PASS    |
| NearCollinear     | call   | `CCCL_fp64emu_high`     | 991.43 us (±1.36) |        2954 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_high`     | 1.043 ms (±0.000) |           0 | PASS    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_mid`  | 450.15 us (±1.53) |       34452 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_mid`  | 448.04 us (±1.33) |      204580 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_mid`  | 805.53 us (±5.50) |       34452 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_mid`  | 802.95 us (±6.23) |      204580 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_high` | 614.31 us (±1.35) |      137569 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_high` | 616.01 us (±2.03) |      425368 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_high` | 820.82 us (±5.05) |      137569 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_high` | 816.12 us (±5.30) |      425368 | FAIL    |
| NearCollinear     | inline | `FP32_Expansion`        | 385.32 us (±0.17) |           0 | PASS    |
| WideNearCollinear | inline | `FP32_Expansion`        | 1.315 ms (±0.001) |      931956 | FAIL    |
| NearCollinear     | inline | `Int128_Bounded`        |  41.22 us (±0.04) |           0 | PASS    |
| WideNearCollinear | inline | `Int128_Bounded`        |  41.07 us (±0.14) |      931956 | FAIL    |

### Workloads bench_poly15 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method                |          GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ------------------- | --------------------- | ----------------: | ----------: | -------------: | ------- |
| Uniform             | Native_FP64_Horner    | 710.71 us (±2.28) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Horner    | 710.58 us (±0.04) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_Horner    | 710.66 us (±0.03) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_Horner    | 710.66 us (±0.05) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | Native_FP64_PS        | 759.99 us (±8.56) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_0.1% | Native_FP64_PS        | 754.93 us (±1.84) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_1%   | Native_FP64_PS        | 755.71 us (±0.29) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_5%   | Native_FP64_PS        | 754.92 us (±0.07) |    7.06e-16 |       7.06e-16 | PASS    |
| Uniform             | uFP64_Horner          | 685.24 us (±5.86) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_Horner          | 688.92 us (±1.58) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_Horner          | 691.81 us (±1.32) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_Horner          | 695.92 us (±1.20) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | uFP64_Horner_DualPipe | 409.61 us (±3.04) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 405.94 us (±1.41) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_Horner_DualPipe | 407.57 us (±1.14) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_Horner_DualPipe | 407.19 us (±0.87) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | TF72_Kouya26_72b      | 893.92 us (±3.64) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_0.1% | TF72_Kouya26_72b      | 895.98 us (±2.75) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_1%   | TF72_Kouya26_72b      | 896.14 us (±3.06) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_5%   | TF72_Kouya26_72b      | 896.13 us (±2.93) |    1.09e-15 |       1.09e-15 | PASS    |
| Uniform             | DF64_Opt_48b          | 462.85 us (±3.86) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_0.1% | DF64_Opt_48b          | 456.70 us (±1.07) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_1%   | DF64_Opt_48b          | 456.70 us (±0.96) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_5%   | DF64_Opt_48b          | 456.70 us (±0.00) |    9.18e-15 |       9.18e-15 | PASS    |
| Uniform             | CCCL_fp32mp2_mid      | 266.66 us (±2.04) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid      | 267.56 us (±0.87) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_1%   | CCCL_fp32mp2_mid      | 266.33 us (±0.83) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_5%   | CCCL_fp32mp2_mid      | 267.71 us (±0.73) |    9.52e-15 |       9.52e-15 | PASS    |
| Uniform             | CCCL_fp64emu_unp_mid  | 829.66 us (±2.43) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid  | 828.63 us (±0.40) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid  | 828.77 us (±1.50) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid  | 829.34 us (±0.78) |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform             | CCCL_fp64emu_unp_high | 2.146 ms (±0.006) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 2.147 ms (±0.005) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_high | 2.152 ms (±0.004) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_high | 2.162 ms (±0.005) |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform             | BFP64_Horner_58b      | 187.19 us (±1.38) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_0.1% | BFP64_Horner_58b      | 346.89 us (±0.33) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_1%   | BFP64_Horner_58b      | 680.44 us (±1.35) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_5%   | BFP64_Horner_58b      | 911.71 us (±0.77) |    7.25e-16 |       7.25e-16 | PASS    |
| Uniform             | BFP64_PS_58b          | 147.45 us (±1.50) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_PS_58b          | 310.27 us (±0.61) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_1%   | BFP64_PS_58b          | 659.56 us (±1.57) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_5%   | BFP64_PS_58b          | 908.93 us (±3.92) |    8.70e-16 |       8.70e-16 | PASS    |
| Uniform             | BFP64_DualPipe        | 133.12 us (±1.47) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe        | 304.76 us (±0.56) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe        | 602.34 us (±0.95) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe        | 795.13 us (±4.99) |    8.70e-16 |       8.70e-16 | PASS    |
| Uniform             | TC_FP64_32lane        | 398.36 us (±2.68) |    1.06e-15 |       1.06e-15 | PASS    |

### Workloads bench_stencil27 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method                 |          GPU Time | Max Hybrid Err | Verdict |
| ------------------- | ---------------------- | ----------------: | -------------: | ------- |
| Smooth              | Native_FP64_ZStream    | 589.52 us (±0.37) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_ZStream    | 589.32 us (±0.21) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_ZStream    | 589.43 us (±0.15) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_ZStream    | 589.28 us (±0.36) |       0.00e+00 | PASS    |
| Smooth              | uFP64_ZStream          | 822.62 us (±0.55) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_ZStream          | 823.63 us (±1.18) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_ZStream          | 825.43 us (±1.73) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_ZStream          | 820.41 us (±2.00) |       0.00e+00 | PASS    |
| Smooth              | uFP64_ZStream_DualPipe | 555.66 us (±1.17) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 555.13 us (±0.83) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_ZStream_DualPipe | 556.48 us (±0.53) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_ZStream_DualPipe | 555.84 us (±1.20) |       0.00e+00 | PASS    |
| Smooth              | CCCL_fp64emu_unp_mid   | 790.29 us (±3.18) |       3.89e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid   | 791.38 us (±2.46) |       8.73e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid   | 790.61 us (±2.36) |       9.52e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid   | 790.05 us (±2.68) |       1.10e-15 | PASS    |
| Smooth              | BFP64_ZStream_58b      | 256.11 us (±0.04) |       1.67e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_ZStream_58b      | 1.226 ms (±0.003) |       1.67e-15 | PASS    |
| RandomOutliers_1%   | BFP64_ZStream_58b      | 1.329 ms (±0.003) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | BFP64_ZStream_58b      | 1.327 ms (±0.002) |       0.00e+00 | PASS    |
| Smooth              | BFP64_DualPipe         | 262.85 us (±0.10) |       1.67e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe         | 1.225 ms (±0.001) |       1.67e-15 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe         | 1.223 ms (±0.003) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe         | 1.224 ms (±0.005) |       0.00e+00 | PASS    |
| Smooth              | TC_FP64_ZStream        | 269.93 us (±2.40) |       9.09e-16 | PASS    |

### Workloads bench_nbody (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method               |           GPU Time | Max Rel Err | Verdict |
| ------------------- | -------------------- | -----------------: | ----------: | ------- |
| Uniform             | Native_FP64_Tiled    |  6.953 ms (±0.018) |    0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Tiled    |  6.937 ms (±0.005) |    0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_Tiled    |  6.937 ms (±0.000) |    0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_Tiled    |  6.937 ms (±0.000) |    0.00e+00 | PASS    |
| Uniform             | Native_FP64_Cubic    |  5.452 ms (±0.005) |    3.31e-11 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Cubic    |  5.452 ms (±0.001) |    1.46e-12 | PASS    |
| RandomOutliers_1%   | Native_FP64_Cubic    |  5.452 ms (±0.001) |    1.50e-11 | PASS    |
| RandomOutliers_5%   | Native_FP64_Cubic    |  5.452 ms (±0.001) |    9.68e-12 | PASS    |
| Uniform             | uFP64_SplitK         |  4.417 ms (±0.022) |    3.29e-11 | PASS    |
| RandomOutliers_0.1% | uFP64_SplitK         |  4.430 ms (±0.018) |    1.80e-12 | PASS    |
| RandomOutliers_1%   | uFP64_SplitK         |  4.433 ms (±0.013) |    1.55e-11 | PASS    |
| RandomOutliers_5%   | uFP64_SplitK         |  4.439 ms (±0.012) |    9.83e-12 | PASS    |
| Uniform             | DF64_Opt_48b_Tiled   |  1.662 ms (±0.006) |    7.21e-09 | FAIL    |
| RandomOutliers_0.1% | DF64_Opt_48b_Tiled   |  1.654 ms (±0.004) |    6.99e-09 | FAIL    |
| RandomOutliers_1%   | DF64_Opt_48b_Tiled   |  1.655 ms (±0.003) |    1.64e-08 | FAIL    |
| RandomOutliers_5%   | DF64_Opt_48b_Tiled   |  1.655 ms (±0.003) |    3.02e-08 | FAIL    |
| Uniform             | CCCL_fp32mp2_mid     |  2.227 ms (±0.001) |    6.45e-10 | FAIL    |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid     |  2.228 ms (±0.000) |    9.80e-11 | FAIL    |
| RandomOutliers_1%   | CCCL_fp32mp2_mid     |  2.228 ms (±0.000) |    8.78e-10 | FAIL    |
| RandomOutliers_5%   | CCCL_fp32mp2_mid     |  2.228 ms (±0.000) |    2.21e-10 | FAIL    |
| Uniform             | CCCL_fp64emu_unp_mid | 15.841 ms (±0.001) |    1.09e-11 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 15.840 ms (±0.002) |    1.67e-12 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid | 15.759 ms (±0.042) |    1.98e-11 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid | 15.758 ms (±0.041) |    1.68e-11 | PASS    |
| Uniform             | BFP64_Cubic_58b      |  1.100 ms (±0.006) |    4.10e-11 | PASS    |
| RandomOutliers_0.1% | BFP64_Cubic_58b      |  2.368 ms (±0.004) |    1.77e-12 | PASS    |
| RandomOutliers_1%   | BFP64_Cubic_58b      |  4.089 ms (±0.013) |    4.48e-12 | PASS    |
| RandomOutliers_5%   | BFP64_Cubic_58b      |  4.594 ms (±0.012) |    1.23e-11 | PASS    |
| Uniform             | BFP64_DualPipe       |  1.164 ms (±0.003) |    1.59e-11 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe       |  2.328 ms (±0.013) |    2.12e-12 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe       |  4.168 ms (±0.004) |    3.49e-11 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe       |  4.569 ms (±0.002) |    1.30e-11 | PASS    |

### Workloads bench_fir64 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method               |           GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ------------------- | -------------------- | -----------------: | ----------: | -------------: | ------- |
| Smooth              | Native_FP64          |  1.303 ms (±0.004) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64          |  1.303 ms (±0.003) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64          |  1.303 ms (±0.002) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64          |  1.303 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | uFP64                |  1.366 ms (±0.005) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64                |  1.369 ms (±0.004) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64                |  1.393 ms (±0.005) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64                |  1.443 ms (±0.005) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | uFP64_DualPipe       |  821.99 us (±6.39) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_DualPipe       |  829.37 us (±6.08) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_DualPipe       |  842.85 us (±5.45) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_DualPipe       |  862.44 us (±4.78) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | TF72_Kouya26_72b     | 17.271 ms (±0.001) |    4.06e-11 |       8.88e-16 | PASS    |
| RandomOutliers_0.1% | TF72_Kouya26_72b     | 17.273 ms (±0.001) |    4.06e-11 |       6.69e-14 | PASS    |
| Smooth              | CCCL_fp64emu_unp_mid |  1.616 ms (±0.006) |    4.05e-11 |       8.88e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |  1.616 ms (±0.003) |    4.05e-11 |       6.68e-14 | PASS    |
| Smooth              | BFP64_58b            |  283.34 us (±4.64) |    2.69e-09 |       1.11e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_58b            |  1.643 ms (±0.001) |    2.69e-09 |       1.11e-15 | PASS    |
| RandomOutliers_1%   | BFP64_58b            |  2.319 ms (±0.003) |    1.41e-13 |       5.55e-16 | PASS    |
| Smooth              | TC_FP64_MMA_S8       |  206.24 us (±5.31) |    4.52e-10 |       8.88e-16 | PASS    |
| Smooth              | Ozaki2_CRT_S8        |  231.51 us (±7.13) |    6.40e-11 |       8.88e-16 | PASS    |
| Smooth              | DualPipe_TC_Nat      |  211.10 us (±0.44) |    4.52e-10 |       8.88e-16 | PASS    |

### CCCL lib bench_cccl_lib_ops (from bench_cccl_lib, median ± half-range over 3 runs)

| Op    |          GPU Time |         Elem/s |
| ----- | ----------------: | -------------: |
| add   | 726.83 us (±1.11) | 403.9 G (±0.6) |
| mul   | 757.99 us (±1.75) | 387.3 G (±0.9) |
| fma   | 1.672 ms (±0.006) | 175.6 G (±0.6) |
| div   | 374.55 us (±1.79) | 196.0 G (±0.9) |
| sqrt  | 344.06 us (±0.94) | 213.3 G (±0.6) |
| rsqrt | 714.96 us (±1.73) | 102.7 G (±0.2) |

### CCCL lib bench_cccl_lib_minimd (from bench_cccl_lib, median ± half-range over 3 runs)

| Workload |           GPU Time |
| -------- | -----------------: |
| LJ_32k   | 30.781 ms (±0.056) |
| EAM_32k  | 53.587 ms (±0.051) |

### CCCL lib bench_cccl_lib_npb_ep (from bench_cccl_lib, median ± half-range over 3 runs)

| Class |            GPU Time |        Elem/s |
| ----- | ------------------: | ------------: |
| B     | 135.587 ms (±0.111) | 15.8 G (±0.0) |

### CCCL lib bench_cccl_lib_chaotic_ode (from bench_cccl_lib, median ± half-range over 3 runs)

|            GPU Time |
| ------------------: |
| 641.768 ms (±0.057) |

### CCCL lib bench_cccl_lib_stiff_ode (from bench_cccl_lib, median ± half-range over 3 runs)

| Problem   | Cells |            GPU Time |
| --------- | ----: | ------------------: |
| E5        | 16384 | 115.932 ms (±0.001) |
| Robertson | 16384 |  43.273 ms (±0.001) |
| E5        | 65536 | 278.695 ms (±0.041) |
| Robertson | 65536 | 102.099 ms (±0.024) |

### CCCL lib bench_cccl_lib_orient2d (from bench_cccl_lib, median ± half-range over 3 runs)

| Input             | TwoSum |          GPU Time |       Elem/s | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------: | -----------: | ----------: | ------- |
| Random            | inline | 1.113 ms (±0.001) | 0.9 G (±0.0) |           0 | PASS    |
| NearCollinear     | inline | 1.115 ms (±0.006) | 0.9 G (±0.0) |        2954 | FAIL    |
| WideNearCollinear | inline | 1.176 ms (±0.002) | 0.9 G (±0.0) |           0 | PASS    |
| Random            | call   | 1.714 ms (±0.001) | 0.6 G (±0.0) |           0 | PASS    |
| NearCollinear     | call   | 1.714 ms (±0.001) | 0.6 G (±0.0) |        2954 | FAIL    |
| WideNearCollinear | call   | 1.702 ms (±0.000) | 0.6 G (±0.0) |           0 | PASS    |

### Ablation ablation_minimd (from bench_ablation, median ± half-range over 3 runs)

| Workload | Method              |           GPU Time | vs uFP64 |       Exact | Bit-Exact |
| -------- | ------------------- | -----------------: | -------: | ----------: | --------- |
| LJ_32k   | `Native_FP64`       | 13.982 ms (±0.036) |    1.55x | 32000/32000 | yes       |
| EAM_32k  | `Native_FP64`       | 23.762 ms (±0.059) |    1.45x | 32000/32000 | yes       |
| LJ_32k   | `uFP64`             |  9.025 ms (±0.029) |    1.00x | 32000/32000 | yes       |
| EAM_32k  | `uFP64`             | 16.382 ms (±0.096) |    1.00x | 32000/32000 | yes       |
| LJ_32k   | `uFP64_Packed`      | 19.440 ms (±0.027) |    2.15x | 32000/32000 | yes       |
| EAM_32k  | `uFP64_Packed`      | 33.683 ms (±0.015) |    2.06x | 32000/32000 | yes       |
| LJ_32k   | `CCCL_fp64emu_high` | 21.136 ms (±0.053) |    2.34x | 32000/32000 | yes       |
| EAM_32k  | `CCCL_fp64emu_high` | 40.516 ms (±0.030) |    2.47x | 32000/32000 | yes       |
| LJ_32k   | `SoftFloat`         | 27.515 ms (±0.021) |    3.05x | 32000/32000 | yes       |
| EAM_32k  | `SoftFloat`         | 43.349 ms (±0.038) |    2.65x | 32000/32000 | yes       |

### Ablation ablation_burrau (from bench_ablation, median ± half-range over 3 runs)

| Method              |            GPU Time | vs uFP64 |       Exact | Bit-Exact |
| ------------------- | ------------------: | -------: | ----------: | --------- |
| `Native_FP64`       | 227.263 ms (±0.112) |    1.34x | 16384/16384 | yes       |
| `uFP64`             | 169.599 ms (±0.152) |    1.00x | 16384/16384 | yes       |
| `uFP64_Packed`      | 321.457 ms (±0.582) |    1.90x | 16384/16384 | yes       |
| `CCCL_fp64emu_high` | 512.327 ms (±0.060) |    3.02x | 16384/16384 | yes       |
| `SoftFloat_Inline`  | 747.383 ms (±0.570) |    4.41x | 16384/16384 | yes       |

### Ablation ablation_npb_ep (from bench_ablation, median ± half-range over 3 runs)

| Method              |            GPU Time | vs uFP64 | Sum Err | Bit-Exact |
| ------------------- | ------------------: | -------: | ------: | --------- |
| `Native_FP64`       |  74.465 ms (±0.123) |    2.07x | 4.5e-13 | yes       |
| `uFP64`             |  36.058 ms (±0.128) |    1.00x | 4.5e-13 | yes       |
| `uFP64_Packed`      |  79.733 ms (±0.053) |    2.21x | 4.5e-13 | yes       |
| `CCCL_fp64emu_high` | 103.229 ms (±0.044) |    2.86x | 4.5e-13 | yes       |
| `SoftFloat`         | 133.999 ms (±0.058) |    3.72x | 4.5e-13 | yes       |

### Ablation ablation_stiff_ode (from bench_ablation, median ± half-range over 3 runs)

| Problem   | Method              |            GPU Time | vs uFP64 |       Exact | Bit-Exact |
| --------- | ------------------- | ------------------: | -------: | ----------: | --------- |
| Robertson | `Native_FP64`       |  39.149 ms (±0.104) |    0.95x | 65536/65536 | yes       |
| E5        | `Native_FP64`       | 104.175 ms (±0.005) |    0.93x | 65536/65536 | yes       |
| Robertson | `uFP64`             |  41.328 ms (±0.014) |    1.00x | 65536/65536 | yes       |
| E5        | `uFP64`             | 112.505 ms (±0.168) |    1.00x | 65536/65536 | yes       |
| Robertson | `uFP64_AoS`         |  40.279 ms (±0.029) |    0.97x | 65536/65536 | yes       |
| E5        | `uFP64_AoS`         | 106.669 ms (±0.055) |    0.95x | 65536/65536 | yes       |
| Robertson | `uFP64_Packed`      | 102.381 ms (±0.051) |    2.48x | 65536/65536 | yes       |
| E5        | `uFP64_Packed`      | 331.139 ms (±0.419) |    2.94x | 65536/65536 | yes       |
| Robertson | `CCCL_fp64emu_high` |  85.232 ms (±0.017) |    2.06x | 65536/65536 | yes       |
| E5        | `CCCL_fp64emu_high` | 237.646 ms (±0.140) |    2.11x | 65536/65536 | yes       |
| Robertson | `SoftFloat`         |  90.532 ms (±0.011) |    2.19x | 65536/65536 | yes       |
| E5        | `SoftFloat`         | 369.683 ms (±0.152) |    3.29x | 65536/65536 | yes       |

### Ablation ablation_orient2d (from bench_ablation, median ± half-range over 3 runs)

| Method              |          GPU Time | vs uFP64 | Wrong | Bit-Exact |
| ------------------- | ----------------: | -------: | ----: | --------- |
| `Native_FP64`       | 583.38 us (±1.95) |    0.87x |     0 | yes       |
| `uFP64`             | 669.53 us (±2.11) |    1.00x |     0 | yes       |
| `uFP64_Packed`      | 1.540 ms (±0.005) |    2.30x |     0 | yes       |
| `CCCL_fp64emu_high` | 1.001 ms (±0.001) |    1.50x |  2954 | no        |
| `SoftFloat`         | 1.130 ms (±0.002) |    1.69x |     0 | yes       |

### Ablation kernel resources (from ablation_resources.md)

| Workload                            | Policy              | Block | Regs | Stack (B) | Local (B) | SMEM (B) | CMEM[0] (B) | SASS Insn | FP64 Opc | Theo Occ (warps) |
| ----------------------------------- | ------------------- | ----: | ---: | --------: | --------: | -------: | ----------: | --------: | -------: | ---------------: |
| Burrau_Yoshida4                     | `Native_FP64`       |   128 |   48 |         0 |         0 |        0 |         920 |       573 |      147 |      40/48 (83%) |
| Burrau_Yoshida4                     | `uFP64`             |   128 |   84 |         0 |         0 |        0 |         920 |      7678 |        0 |      20/48 (42%) |
| Burrau_Yoshida4                     | `uFP64_Packed`      |   128 |  112 |         0 |         0 |        0 |         920 |     12957 |        0 |      16/48 (33%) |
| Burrau_Yoshida4                     | `CCCL_fp64emu_high` |   128 |   98 |         0 |         0 |        0 |         920 |      9578 |        0 |      16/48 (33%) |
| Burrau_Yoshida4                     | `SoftFloat_Inline`  |   128 |   72 |         0 |         0 |        0 |         920 |     18304 |        0 |      28/48 (58%) |
| NPB_EP_B                            | `Native_FP64`       |   256 |   50 |         0 |         0 |        0 |         904 |       504 |      134 |      32/48 (67%) |
| NPB_EP_B                            | `uFP64`             |   256 |   80 |         0 |         0 |        0 |         904 |      4529 |        0 |      24/48 (50%) |
| NPB_EP_B                            | `uFP64_Packed`      |   256 |   86 |         0 |         0 |        0 |         904 |      7279 |        0 |      16/48 (33%) |
| NPB_EP_B                            | `CCCL_fp64emu_high` |   256 |   86 |         0 |         0 |        0 |         904 |      4489 |        0 |      16/48 (33%) |
| NPB_EP_B                            | `SoftFloat`         |   256 |   60 |         0 |         0 |        0 |         904 |      2625 |        0 |      32/48 (67%) |
| StiffODE_E5                         | `Native_FP64`       |    32 |  122 |         0 |         0 |     7168 |         916 |      1257 |      434 |      14/48 (29%) |
| StiffODE_E5                         | `uFP64`             |    32 |  242 |         0 |         0 |    10240 |         916 |     15335 |        0 |       8/48 (17%) |
| StiffODE_E5                         | `uFP64_AoS`         |    32 |  244 |         0 |         0 |    13312 |         916 |     15275 |        0 |       7/48 (15%) |
| StiffODE_E5                         | `uFP64_Packed`      |    32 |  255 |        16 |         0 |     7168 |         916 |     35841 |        0 |       8/48 (17%) |
| StiffODE_E5                         | `CCCL_fp64emu_high` |    32 |  255 |        32 |         0 |     7168 |         916 |     25057 |        9 |       8/48 (17%) |
| StiffODE_E5                         | `SoftFloat`         |    32 |  140 |         0 |         0 |     7168 |         916 |      4388 |        0 |      14/48 (29%) |
| StiffODE_Robertson                  | `Native_FP64`       |    32 |   95 |         0 |         0 |     5632 |         916 |       982 |      341 |      18/48 (38%) |
| StiffODE_Robertson                  | `uFP64`             |    32 |  166 |         0 |         0 |     7936 |         916 |     11625 |        0 |      12/48 (25%) |
| StiffODE_Robertson                  | `uFP64_AoS`         |    32 |  166 |         0 |         0 |    10240 |         916 |     11604 |        0 |      10/48 (21%) |
| StiffODE_Robertson                  | `uFP64_Packed`      |    32 |  254 |         0 |         0 |     5632 |         916 |     25724 |        0 |       8/48 (17%) |
| StiffODE_Robertson                  | `CCCL_fp64emu_high` |    32 |  240 |         0 |         0 |     5632 |         916 |     18572 |        7 |       8/48 (17%) |
| StiffODE_Robertson                  | `SoftFloat`         |    32 |  110 |         0 |         0 |     5632 |         916 |      3715 |        0 |      18/48 (38%) |
| miniMD_k_build_neighbors[gs=0]      | `Native_FP64`       |    64 |   44 |         0 |         0 |        0 |        1044 |       495 |       48 |      42/48 (88%) |
| miniMD_k_build_neighbors[gs=0]      | `uFP64`             |    64 |   68 |         0 |         0 |        0 |        1044 |      3332 |        0 |      28/48 (58%) |
| miniMD_k_build_neighbors[gs=0]      | `uFP64_Packed`      |    64 |   80 |         0 |         0 |        0 |        1044 |      4518 |        0 |      24/48 (50%) |
| miniMD_k_build_neighbors[gs=0]      | `CCCL_fp64emu_high` |    64 |   64 |         0 |         0 |        0 |        1044 |      1581 |        4 |      32/48 (67%) |
| miniMD_k_build_neighbors[gs=0]      | `SoftFloat`         |    64 |   68 |         0 |         0 |        0 |        1044 |      2039 |        7 |      28/48 (58%) |
| miniMD_k_build_neighbors[gs=1]      | `Native_FP64`       |    64 |   44 |         0 |         0 |        0 |        1044 |       488 |       48 |      42/48 (88%) |
| miniMD_k_build_neighbors[gs=1]      | `uFP64`             |    64 |  101 |         0 |         0 |        0 |        1044 |      3414 |        0 |      18/48 (38%) |
| miniMD_k_compute_bin_id             | `Native_FP64`       |   256 |   15 |         0 |         0 |        0 |         980 |        49 |        6 |     48/48 (100%) |
| miniMD_k_compute_bin_id             | `uFP64`             |   256 |   32 |         0 |         0 |        0 |         980 |       792 |        0 |     48/48 (100%) |
| miniMD_k_compute_bin_id             | `uFP64_Packed`      |   256 |   30 |         0 |         0 |        0 |         980 |      1063 |        0 |     48/48 (100%) |
| miniMD_k_compute_bin_id             | `CCCL_fp64emu_high` |   256 |   26 |         0 |         0 |        0 |         980 |       546 |        6 |     48/48 (100%) |
| miniMD_k_compute_bin_id             | `SoftFloat`         |   256 |   30 |         0 |         0 |        0 |         980 |       321 |        0 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `Native_FP64`       |   256 |   16 |         0 |         0 |        0 |         944 |        27 |        4 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `uFP64`             |   256 |   40 |         0 |         0 |        0 |         944 |      1723 |        0 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `uFP64_Packed`      |   256 |   38 |         0 |         0 |        0 |         944 |      2020 |        0 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `CCCL_fp64emu_high` |   256 |   33 |         0 |         0 |        0 |         944 |       680 |        1 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `SoftFloat`         |   256 |   34 |         0 |         0 |        0 |         944 |       748 |        0 |     48/48 (100%) |
| miniMD_k_final_integrate            | `Native_FP64`       |   256 |   20 |         0 |         0 |        0 |         960 |        35 |        3 |     48/48 (100%) |
| miniMD_k_final_integrate            | `uFP64`             |   256 |   36 |         0 |         0 |        0 |         960 |      1594 |        0 |     48/48 (100%) |
| miniMD_k_final_integrate            | `uFP64_Packed`      |   256 |   38 |         0 |         0 |        0 |         960 |      1667 |        0 |     48/48 (100%) |
| miniMD_k_final_integrate            | `CCCL_fp64emu_high` |   256 |   37 |         0 |         0 |        0 |         960 |       836 |        0 |     48/48 (100%) |
| miniMD_k_final_integrate            | `SoftFloat`         |   256 |   34 |         0 |         0 |        0 |         960 |       541 |        0 |     48/48 (100%) |
| miniMD_k_force_eam_force[ev=0,gs=1] | `Native_FP64`       |    64 |   70 |         0 |         0 |        0 |        1052 |       414 |       92 |      28/48 (58%) |
| miniMD_k_force_eam_force[ev=0,gs=1] | `uFP64`             |    64 |   80 |       120 |         0 |        0 |        1052 |      6787 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=0]      | `Native_FP64`       |    64 |   70 |         0 |         0 |        0 |        1052 |       409 |       92 |      28/48 (58%) |
| miniMD_k_force_eam_force[ev=0]      | `uFP64`             |    64 |   80 |        88 |         0 |        0 |        1052 |      6650 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=0]      | `uFP64_Packed`      |    64 |   80 |       192 |         0 |        0 |        1052 |     10651 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=0]      | `CCCL_fp64emu_high` |    64 |   80 |        24 |         0 |        0 |        1052 |      6573 |        5 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=0]      | `SoftFloat`         |    64 |   80 |        16 |         0 |        0 |        1052 |      2963 |        8 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=1,gs=1] | `Native_FP64`       |    64 |   72 |         0 |         0 |        0 |        1052 |       514 |      104 |      28/48 (58%) |
| miniMD_k_force_eam_force[ev=1,gs=1] | `uFP64`             |    64 |   80 |       168 |         0 |        0 |        1052 |      7643 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=1]      | `Native_FP64`       |    64 |   72 |         0 |         0 |        0 |        1052 |       508 |      104 |      28/48 (58%) |
| miniMD_k_force_eam_force[ev=1]      | `uFP64`             |    64 |   80 |       120 |         0 |        0 |        1052 |      7519 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=1]      | `uFP64_Packed`      |    64 |   80 |       240 |         0 |        0 |        1052 |     12144 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=1]      | `CCCL_fp64emu_high` |    64 |   80 |        64 |         0 |        0 |        1052 |      7851 |        5 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=1]      | `SoftFloat`         |    64 |   80 |        48 |         0 |        0 |        1052 |      3118 |        8 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0,gs=1]   | `Native_FP64`       |    64 |   40 |         0 |         0 |        0 |        1048 |       259 |       55 |     48/48 (100%) |
| miniMD_k_force_eam_rho[ev=0,gs=1]   | `uFP64`             |    64 |   80 |        56 |         0 |        0 |        1048 |      4986 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `Native_FP64`       |    64 |   43 |         0 |         0 |        0 |        1048 |       460 |      119 |      42/48 (88%) |
| miniMD_k_force_eam_rho[ev=0]        | `uFP64`             |    64 |   80 |         0 |         0 |        0 |        1048 |      4791 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `uFP64_Packed`      |    64 |   80 |        88 |         0 |        0 |        1048 |      7555 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `CCCL_fp64emu_high` |    64 |   64 |         0 |         0 |        0 |        1048 |      4177 |        6 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=0]        | `SoftFloat`         |    64 |   76 |         0 |         0 |        0 |        1048 |      2390 |        7 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1,gs=1]   | `Native_FP64`       |    64 |   40 |         0 |         0 |        0 |        1048 |       269 |       58 |     48/48 (100%) |
| miniMD_k_force_eam_rho[ev=1,gs=1]   | `uFP64`             |    64 |   80 |        56 |         0 |        0 |        1048 |      5425 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `Native_FP64`       |    64 |   46 |         0 |         0 |        0 |        1048 |       474 |      122 |      42/48 (88%) |
| miniMD_k_force_eam_rho[ev=1]        | `uFP64`             |    64 |   80 |         0 |         0 |        0 |        1048 |      5212 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `uFP64_Packed`      |    64 |   80 |        88 |         0 |        0 |        1048 |      8196 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `CCCL_fp64emu_high` |    64 |   64 |         0 |         0 |        0 |        1048 |      4940 |        6 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=1]        | `SoftFloat`         |    64 |   76 |         0 |         0 |        0 |        1048 |      2409 |        7 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0,gs=1]        | `Native_FP64`       |    64 |   42 |         0 |         0 |        0 |        1048 |       326 |       60 |      42/48 (88%) |
| miniMD_k_force_lj[ev=0,gs=1]        | `uFP64`             |    64 |   80 |        96 |         0 |        0 |        1048 |      5443 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `Native_FP64`       |    64 |   44 |         0 |         0 |        0 |        1048 |       487 |      124 |      42/48 (88%) |
| miniMD_k_force_lj[ev=0]             | `uFP64`             |    64 |   80 |        40 |         0 |        0 |        1048 |      5275 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `uFP64_Packed`      |    64 |   80 |       136 |         0 |        0 |        1048 |      8188 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `CCCL_fp64emu_high` |    64 |   80 |         0 |         0 |        0 |        1048 |      3978 |        6 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `SoftFloat`         |    64 |   80 |         0 |         0 |        0 |        1048 |      2554 |        7 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1,gs=1]        | `Native_FP64`       |    64 |   48 |         0 |         0 |        0 |        1048 |       430 |       75 |      42/48 (88%) |
| miniMD_k_force_lj[ev=1,gs=1]        | `uFP64`             |    64 |   80 |       160 |         0 |        0 |        1048 |      6413 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `Native_FP64`       |    64 |   50 |         0 |         0 |        0 |        1048 |       612 |      149 |      36/48 (75%) |
| miniMD_k_force_lj[ev=1]             | `uFP64`             |    64 |   80 |        96 |         0 |        0 |        1048 |      6291 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `uFP64_Packed`      |    64 |   80 |       192 |         0 |        0 |        1048 |     10110 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `CCCL_fp64emu_high` |    64 |   80 |         8 |         0 |        0 |        1048 |      5516 |        6 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `SoftFloat`         |    64 |   80 |        24 |         0 |        0 |        1048 |      2785 |        7 |      24/48 (50%) |
| miniMD_k_initial_integrate          | `Native_FP64`       |   256 |   34 |         0 |         0 |        0 |        1024 |        82 |       18 |     48/48 (100%) |
| miniMD_k_initial_integrate          | `uFP64`             |   256 |   48 |         0 |         0 |        0 |        1024 |      3427 |        0 |      40/48 (83%) |
| miniMD_k_initial_integrate          | `uFP64_Packed`      |   256 |   50 |         0 |         0 |        0 |        1024 |      4364 |        0 |      32/48 (67%) |
| miniMD_k_initial_integrate          | `CCCL_fp64emu_high` |   256 |   54 |         0 |         0 |        0 |        1024 |      2412 |        3 |      32/48 (67%) |
| miniMD_k_initial_integrate          | `SoftFloat`         |   256 |   54 |         0 |         0 |        0 |        1024 |      1749 |        3 |      32/48 (67%) |
| orient2d_inline                     | `Native_FP64`       |   256 |   38 |         0 |         0 |        0 |         916 |       533 |      441 |     48/48 (100%) |
| orient2d_inline                     | `uFP64`             |   256 |   86 |         0 |         0 |        0 |         916 |     29620 |        0 |      16/48 (33%) |
| orient2d_inline                     | `uFP64_Packed`      |   256 |   84 |         0 |         0 |        0 |         916 |     69164 |        0 |      16/48 (33%) |
| orient2d_inline                     | `CCCL_fp64emu_high` |   256 |  102 |         0 |         0 |        0 |         916 |     41270 |        0 |      16/48 (33%) |
| orient2d_inline                     | `SoftFloat`         |   256 |   66 |         0 |         0 |        0 |         916 |      4461 |        0 |      24/48 (50%) |

### Sound Neural Network Verification (from bench_nn_verify, median ± half-range over 3 runs)

| Workload            | Method                |            GPU Time | vs GPUPoly | vs Rump | vs Unsound |           Verified | FalseVerif | SoundViol |    MeanGap |
| ------------------- | --------------------- | ------------------: | ---------: | ------: | ---------: | -----------------: | ---------: | --------: | ---------: |
| MSCN_2048d_BaB2048  | `Exact_TC_uFP64_Intv` |  24.925 ms (±0.194) |     23.52x |  17.59x |     11.78x | 2048/2048 (100.0%) |          0 |         0 | 0.00018941 |
| MSCN_2048d_DeepPoly | `Exact_TC_uFP64_Intv` |  42.426 ms (±0.462) |     18.85x |  11.86x |      8.00x |        3/8 (37.5%) |          0 |         0 |    0.11819 |
| IllCond_Soundness   | `Exact_TC_uFP64_Intv` |   2.686 ms (±0.054) |     20.64x |  21.31x |     13.58x |   512/512 (100.0%) |          0 |         0 | 5.5955e-15 |
| MSCN_2048d_BaB2048  | `GPUPoly_Scalar_FP64` | 586.196 ms (±1.135) |      1.00x |   0.75x |      0.50x | 2048/2048 (100.0%) |          0 |         0 |  0.0001894 |
| MSCN_2048d_DeepPoly | `GPUPoly_Scalar_FP64` | 799.886 ms (±1.572) |      1.00x |   0.63x |      0.42x |        3/8 (37.5%) |          0 |         0 |    0.11819 |
| IllCond_Soundness   | `GPUPoly_Scalar_FP64` |  55.435 ms (±0.003) |      1.00x |   1.03x |      0.66x |       0/512 (0.0%) |          0 |         0 |   0.010805 |
| MSCN_2048d_BaB2048  | `Rump_cuBLAS_FP64`    | 438.318 ms (±0.904) |      1.34x |   1.00x |      0.67x | 2048/2048 (100.0%) |          0 |         0 |  0.0001894 |
| MSCN_2048d_DeepPoly | `Rump_cuBLAS_FP64`    | 503.044 ms (±1.016) |      1.59x |   1.00x |      0.68x |        3/8 (37.5%) |          0 |         0 |    0.11819 |
| IllCond_Soundness   | `Rump_cuBLAS_FP64`    |  57.234 ms (±0.007) |      0.97x |   1.00x |      0.64x |       0/512 (0.0%) |          0 |         0 |     3.5608 |
| MSCN_2048d_BaB2048  | `cuBLAS_FP64_Unsound` | 293.605 ms (±0.037) |      2.00x |   1.49x |      1.00x | 2048/2048 (100.0%) |          0 |         0 |  0.0001894 |
| MSCN_2048d_DeepPoly | `cuBLAS_FP64_Unsound` | 339.576 ms (±0.019) |      2.36x |   1.48x |      1.00x |        3/8 (37.5%) |          0 |         0 |    0.11819 |
| IllCond_Soundness   | `cuBLAS_FP64_Unsound` |  36.482 ms (±0.002) |      1.52x |   1.57x |      1.00x |    504/512 (98.4%) |        213 |       511 | 4.0449e-08 |
