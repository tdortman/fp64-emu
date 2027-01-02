### DGEMM (N = 4096, from bench_dgemm, median ± half-range over 3 runs)

| Method                    | Dist      |           GPU Time | ExactMatch |            ExactULP | ExactFrobErr | GradeARatio | KOrderExact | FallbackCells |
| ------------------------- | --------- | -----------------: | ---------- | ------------------: | -----------: | ----------: | ----------- | ------------: |
| `cuBLAS_Native_FP64`      | Uniform   | 87.028 ms (±1.477) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Native_FP64`      | WideRange | 87.022 ms (±0.004) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_Native_FP64`      | DiagScale | 87.021 ms (±0.003) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | Uniform   | 87.572 ms (±0.006) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | WideRange | 87.573 ms (±0.003) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | DiagScale | 87.574 ms (±0.004) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Uniform   |  7.051 ms (±0.013) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Dynamic` | WideRange | 87.392 ms (±0.015) | no         |          2570304580 |     2.07e-15 |    2.67e+00 | no          |             - |
| `cuBLAS_FP64_Emu_Dynamic` | DiagScale | 87.388 ms (±0.014) | no         |            95100722 |     2.07e-15 |    2.61e+00 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Uniform   |  7.568 ms (±0.004) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | WideRange |  7.568 ms (±0.005) | no         |                  42 |     8.11e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | DiagScale |  7.560 ms (±0.010) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Uniform   |  4.206 ms (±0.002) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | WideRange |  4.192 ms (±0.002) | no         | 9252964132471780675 |     9.84e-01 |    4.98e+14 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | DiagScale |  4.207 ms (±0.001) | no         | 9256933786363036165 |     5.18e-01 |    2.57e+14 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Uniform   |  5.457 ms (±0.005) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | WideRange |  5.455 ms (±0.003) | no         | 9219256747677602438 |     2.21e-02 |    1.54e+13 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | DiagScale |  5.462 ms (±0.003) | no         | 9232785140544260605 |     6.80e-02 |    3.88e+13 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Uniform   |  7.310 ms (±0.002) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | WideRange |  7.306 ms (±0.002) | no         | 9141832146177546933 |     8.66e-05 |    5.82e+10 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | DiagScale |  7.311 ms (±0.003) | no         | 9154834301217070435 |     2.66e-04 |    1.64e+11 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Uniform   |  4.742 ms (±0.002) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | WideRange |  4.744 ms (±0.002) | no         |              105009 |     8.11e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | DiagScale |  4.744 ms (±0.002) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Uniform   |  5.991 ms (±0.004) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | WideRange |  5.992 ms (±0.003) | no         |                   1 |     8.16e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | DiagScale |  5.992 ms (±0.003) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Uniform   |  7.845 ms (±0.002) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | WideRange |  7.845 ms (±0.002) | no         |                   1 |     8.16e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | DiagScale |  7.844 ms (±0.005) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `Native_FP64`             | Uniform   | 76.164 ms (±0.000) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `Native_FP64`             | WideRange | 76.164 ms (±0.001) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `Native_FP64`             | DiagScale | 76.164 ms (±0.000) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `uFP64`                   | Uniform   | 87.034 ms (±0.146) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `uFP64`                   | WideRange | 87.051 ms (±0.035) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `uFP64`                   | DiagScale | 87.069 ms (±0.102) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `DualPipe_BitExact`       | Uniform   | 47.938 ms (±0.471) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `DualPipe_BitExact`       | WideRange | 48.052 ms (±0.270) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `DualPipe_BitExact`       | DiagScale | 48.050 ms (±0.231) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `GradeA_TC_uFP64`         | Uniform   |  5.619 ms (±0.011) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `GradeA_TC_uFP64`         | WideRange |  5.629 ms (±0.012) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `GradeA_TC_uFP64`         | DiagScale |  5.624 ms (±0.013) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `Exact_TC_uFP64`          | Uniform   |  5.751 ms (±0.006) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |
| `Exact_TC_uFP64`          | WideRange |  5.784 ms (±0.004) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |
| `Exact_TC_uFP64`          | DiagScale |  5.763 ms (±0.010) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |

### DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm, median ± half-range over 3 runs)

| Method                    | Dist      |           GPU Time | ExactMatch |            ExactULP | GradeARatio | FallbackCells |
| ------------------------- | --------- | -----------------: | ---------- | ------------------: | ----------: | ------------: |
| `cuBLAS_Native_FP64`      | Demmel_2b |  1.492 ms (±0.001) | no         |                  32 |    1.90e+01 |             - |
| `cuBLAS_Native_FP64`      | Demmel_2c |  1.493 ms (±0.001) | no         |             2961475 |    4.14e+00 |             - |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2b |  1.542 ms (±0.000) | no         |                  32 |    1.90e+01 |             - |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2c |  1.542 ms (±0.000) | no         |             2961475 |    4.14e+00 |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2b |  1.495 ms (±0.004) | no         |                  10 |    5.67e+00 |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2c |  1.495 ms (±0.004) | no         |             1257003 |    2.48e+00 |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2b |  1.516 ms (±0.004) | no         |                  10 |    5.67e+00 |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2c |  1.515 ms (±0.004) | no         |             1257003 |    2.48e+00 |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2b |  196.78 us (±0.22) | no         |    2189185967831364 |    1.20e+15 |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2c |  196.78 us (±0.13) | no         | 9299460800117310732 |    4.47e+14 |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2b |  277.35 us (±0.18) | no         |      54512298329158 |    4.92e+13 |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2c |  278.36 us (±0.52) | no         | 9219611030913925198 |    6.02e+13 |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2b |  401.32 us (±0.13) | no         |        170113521696 |    1.36e+11 |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2c |  401.14 us (±0.31) | no         | 9138483877735346903 |    2.06e+11 |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2b |  223.72 us (±0.39) | no         |    2189185967831364 |    1.20e+15 |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2c |  223.55 us (±0.33) | no         | 9300941792904889573 |    4.60e+14 |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Demmel_2b |  304.53 us (±0.09) | no         |      54512298329158 |    4.92e+13 |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Demmel_2c |  304.70 us (±0.58) | no         | 9218261963072126006 |    6.01e+13 |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Demmel_2b |  428.40 us (±0.94) | no         |        170113521696 |    1.36e+11 |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Demmel_2c |  428.31 us (±0.31) | no         | 9137236582406117397 |    2.07e+11 |             - |
| `Native_FP64`             | Demmel_2b |  1.313 ms (±0.000) | no         |                  32 |    1.90e+01 |             - |
| `Native_FP64`             | Demmel_2c |  1.313 ms (±0.000) | no         |             2961475 |    4.14e+00 |             - |
| `uFP64`                   | Demmel_2b |  8.361 ms (±0.000) | no         |                  32 |    1.90e+01 |             - |
| `uFP64`                   | Demmel_2c |  9.216 ms (±0.001) | no         |             2961475 |    4.14e+00 |             - |
| `DualPipe_BitExact`       | Demmel_2b |  4.667 ms (±0.000) | no         |                  32 |    1.90e+01 |             - |
| `DualPipe_BitExact`       | Demmel_2c |  5.119 ms (±0.000) | no         |             2961475 |    4.14e+00 |             - |
| `GradeA_TC_uFP64`         | Demmel_2b | 32.353 ms (±0.009) | yes        |                   0 |    0.00e+00 |             - |
| `GradeA_TC_uFP64`         | Demmel_2c | 33.719 ms (±0.011) | yes        |                   0 |    0.00e+00 |             - |
| `Exact_TC_uFP64`          | Demmel_2b | 37.911 ms (±0.009) | yes        |                   0 |    0.00e+00 |             0 |
| `Exact_TC_uFP64`          | Demmel_2c | 39.397 ms (±0.011) | yes        |                   0 |    0.00e+00 |             0 |

### DGEMM outlier/band/K sweep (from bench_dgemm, median ± half-range over 3 runs)

| Case          | Method                    |           GPU Time | FallbackCells |
| ------------- | ------------------------- | -----------------: | ------------: |
| Outlier_0.1%  | `cuBLAS_Native_FP64`      | 10.960 ms (±0.004) |             - |
| Outlier_1%    | `cuBLAS_Native_FP64`      | 10.962 ms (±0.001) |             - |
| Outlier_5%    | `cuBLAS_Native_FP64`      | 10.962 ms (±0.000) |             - |
| Bands_2       | `cuBLAS_Native_FP64`      | 10.962 ms (±0.001) |             - |
| Bands_4       | `cuBLAS_Native_FP64`      | 10.961 ms (±0.001) |             - |
| Bands_8       | `cuBLAS_Native_FP64`      | 10.962 ms (±0.001) |             - |
| K8192_Uniform | `cuBLAS_Native_FP64`      | 43.720 ms (±0.003) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Dynamic` |  1.487 ms (±0.002) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Dynamic` |  1.487 ms (±0.002) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Dynamic` |  1.487 ms (±0.002) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Dynamic` |  1.488 ms (±0.002) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Dynamic` |  1.098 ms (±0.002) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Dynamic` |  1.091 ms (±0.002) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Dynamic` |  5.319 ms (±0.004) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Fixed55` |  759.02 us (±0.60) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Fixed55` |  759.61 us (±0.81) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Fixed55` |  760.14 us (±0.88) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Fixed55` |  760.27 us (±0.54) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Fixed55` |  760.59 us (±0.69) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Fixed55` |  753.15 us (±1.17) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed55` |  2.699 ms (±0.002) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Fixed64` |  1.032 ms (±0.001) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Fixed64` |  1.031 ms (±0.001) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Fixed64` |  1.032 ms (±0.001) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Fixed64` |  1.033 ms (±0.001) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Fixed64` |  1.034 ms (±0.001) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Fixed64` |  1.028 ms (±0.001) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed64` |  3.725 ms (±0.002) |             - |
| Outlier_0.1%  | `uFP64`                   | 11.046 ms (±0.003) |             - |
| Outlier_1%    | `uFP64`                   | 11.085 ms (±0.001) |             - |
| Outlier_5%    | `uFP64`                   | 11.200 ms (±0.000) |             - |
| Bands_2       | `uFP64`                   | 18.265 ms (±0.000) |             - |
| Bands_4       | `uFP64`                   | 40.335 ms (±0.002) |             - |
| Bands_8       | `uFP64`                   | 51.174 ms (±0.000) |             - |
| K8192_Uniform | `uFP64`                   | 44.339 ms (±0.002) |             - |
| Outlier_0.1%  | `DualPipe_BitExact`       |  6.233 ms (±0.021) |             - |
| Outlier_1%    | `DualPipe_BitExact`       |  6.217 ms (±0.017) |             - |
| Outlier_5%    | `DualPipe_BitExact`       |  6.281 ms (±0.015) |             - |
| Bands_2       | `DualPipe_BitExact`       |  7.927 ms (±0.001) |             - |
| Bands_4       | `DualPipe_BitExact`       | 10.981 ms (±0.000) |             - |
| Bands_8       | `DualPipe_BitExact`       | 11.637 ms (±0.001) |             - |
| K8192_Uniform | `DualPipe_BitExact`       | 25.425 ms (±0.025) |             - |
| Outlier_0.1%  | `Exact_TC_uFP64`          |  1.263 ms (±0.003) |             0 |
| Outlier_1%    | `Exact_TC_uFP64`          |  3.810 ms (±0.010) |             0 |
| Outlier_5%    | `Exact_TC_uFP64`          | 12.003 ms (±0.015) |             0 |
| Bands_2       | `Exact_TC_uFP64`          |  1.660 ms (±0.011) |             0 |
| Bands_4       | `Exact_TC_uFP64`          |  2.982 ms (±0.012) |             0 |
| Bands_8       | `Exact_TC_uFP64`          |  5.564 ms (±0.018) |             0 |
| K8192_Uniform | `Exact_TC_uFP64`          |  3.839 ms (±0.014) |             0 |

### Synthetic 3-band IPM LP (from bench_ipm, median ± half-range over 3 runs)

| Backend                   | Status    | Iters | PrimalRes |        DGEMM ms |        Total ms |       Speedup |
| ------------------------- | --------- | ----: | --------: | --------------: | --------------: | ------------: |
| `cuBLAS_Native_FP64`      | CONVERGED |    24 |  9.46e-16 | 9011.84 (±0.02) | 9556.61 (±1.26) | 1.00x (±0.00) |
| `cuBLAS_FP64_Emu_Dynamic` | CONVERGED |    24 |  9.35e-16 | 5642.43 (±0.22) | 6181.16 (±0.40) | 1.55x (±0.00) |
| `cuBLAS_FP64_Emu_Fixed55` | STALLED   |    39 |  2.35e-01 |  751.81 (±0.02) | 1662.60 (±0.32) |             - |
| `DualPipe_BitExact`       | CONVERGED |    24 |  8.83e-16 | 5445.51 (±9.39) | 5982.80 (±9.43) | 1.60x (±0.00) |
| `Exact_TC_uFP64`          | CONVERGED |    24 |  9.15e-16 |  909.26 (±1.17) | 1450.19 (±1.38) | 6.59x (±0.00) |

### Scalar ops (Gop/s, from bench_ops, median ± half-range over 3 runs)

| Method                      |      `add` |     `mul` |       `fma` |     `div` |    `sqrt` |   `rsqrt` |
| --------------------------- | ---------: | --------: | ----------: | --------: | --------: | --------: |
| `Native_FP64`               |  761 (±19) |  761 (±0) |    761 (±0) |  102 (±0) |  102 (±0) |  157 (±0) |
| `DF64_48b`                  | 2523 (±14) | 6538 (±2) |           - |         - |         - |         - |
| `CCCL_fp32mp2_mid`          |  4407 (±0) | 5949 (±6) |   3280 (±2) | 2790 (±2) | 1289 (±2) | 1329 (±1) |
| `TF72_72b`                  |  1137 (±0) | 1014 (±0) |           - |         - |         - |         - |
| `uFP64_61b`                 |  2232 (±2) | 2920 (±2) |   1270 (±0) |         - |         - |         - |
| `uFP64_DualPipe`            |  2866 (±3) | 2949 (±2) |   1858 (±0) |  766 (±0) |         - |         - |
| `uFP64_Exact`               |  1250 (±0) | 1378 (±0) |    885 (±0) |  537 (±0) |  728 (±0) |  982 (±0) |
| `uFP64_Exact_Native`        |  1249 (±0) | 1383 (±0) |    873 (±0) |  540 (±0) |  727 (±0) |  982 (±1) |
| `SoftFloat`                 |   492 (±0) |  554 (±0) |    298 (±0) |  242 (±0) |  337 (±0) |         - |
| `Mesa_float64`              |   466 (±0) |  519 (±0) |           - |         - |  183 (±0) |         - |
| `uFP64_Exact_DualPipe`      |  1814 (±2) | 2061 (±0) |   1492 (±0) |  581 (±0) |         - |         - |
| `BFP64_58b`                 | 25111 (±2) | 3319 (±2) |           - |         - |         - |         - |
| `CCCL_fp64emu_mid`          |   941 (±0) | 1362 (±2) |           - |         - |         - |         - |
| `CCCL_fp64emu_high`         |   552 (±0) |  572 (±0) |           - |  228 (±0) |  254 (±0) |  122 (±0) |
| `CCCL_fp64emu_unp_mid`      |  1175 (±0) | 2280 (±0) |           - |  256 (±0) |  276 (±0) |  142 (±0) |
| `CCCL_fp64emu_unp_high`     |   822 (±0) | 1196 (±0) |           - |         - |         - |         - |
| `TF64_Anchored`             |          - | 2043 (±0) |           - |         - |         - |         - |
| `TF64_DualPipe`             |          - | 2543 (±1) |           - |         - |         - |         - |
| `BFP64_DualPipe`            |          - | 4029 (±0) |   4792 (±1) |         - |         - |         - |
| `DF64_Kouya26_48b`          |          - |         - |   2911 (±2) |         - |         - |         - |
| `DF64_Opt_48b`              |          - |         - |   3117 (±2) | 2777 (±2) |         - |         - |
| `DF64_Lazy_48b`             |          - |         - |   4994 (±4) |         - |         - |         - |
| `CCCL_fp32mp2_low`          |          - |         - |   3670 (±2) |         - |         - |         - |
| `TF72_Kouya26_72b`          |          - |         - |    705 (±0) |         - |         - |         - |
| `BFP64_SplitAcc_58b`        |          - |         - |   4277 (±0) |         - |         - |         - |
| `TC_FP64_MMA_S8`            |          - |         - |   7043 (±4) |         - |         - |         - |
| `Ozaki2_CRT_S8`             |          - |         - | 28112 (±12) |         - |         - |         - |
| `Ozaki2_DualPipe`           |          - |         - | 27633 (±18) |         - |         - |         - |
| `TriPipe_TC_BFP_Native`     |          - |         - |   6250 (±0) |         - |         - |         - |
| `CCCL_fp64emu_mid_mad`      |          - |         - |    454 (±0) |         - |         - |         - |
| `CCCL_fp64emu_high_fma`     |          - |         - |    256 (±0) |         - |         - |         - |
| `CCCL_fp64emu_unp_mid_mad`  |          - |         - |    812 (±0) |         - |         - |         - |
| `CCCL_fp64emu_unp_mid_fma`  |          - |         - |    338 (±0) |         - |         - |         - |
| `CCCL_fp64emu_unp_high_fma` |          - |         - |    338 (±0) |         - |         - |         - |
| `uFP64_Cubic_60b`           |          - |         - |           - |  711 (±0) |  969 (±0) | 1031 (±0) |

### Transcendentals vs Native_FP64 (from bench_ops, median ± half-range over 3 runs)

| Domain | Method               | Ops |     Min Speedup |   Max Speedup |
| ------ | -------------------- | --: | --------------: | ------------: |
| Narrow | `uFP64_Exact`        |  54 |  1.27x (tgamma) | 11.07x (powi) |
| Narrow | `uFP64_Exact_Native` |  54 |  1.27x (tgamma) | 11.09x (powi) |
| Narrow | `uFP64_Fast`         |  54 | 0.82x (erfcinv) | 32.04x (powi) |
| Wide   | `uFP64_Exact`        |  54 |      1.26x (jn) | 10.02x (powi) |
| Wide   | `uFP64_Exact_Native` |  54 |      1.26x (jn) | 10.02x (powi) |
| Wide   | `uFP64_Fast`         |  54 |  0.29x (erfinv) | 30.07x (powi) |

### Transcendentals per-op (uFP64_Exact vs Native_FP64, median ± half-range over 3 runs)

| Domain | Op              |        Native_FP64 |        uFP64_Exact | Speedup |       SlowPath |
| ------ | --------------- | -----------------: | -----------------: | ------: | -------------: |
| Narrow | `log`           |  5.651 ms (±0.000) |  2.709 ms (±0.001) |   2.09x | 0.0008% (1195) |
| Narrow | `log2`          |  6.041 ms (±0.000) |  2.837 ms (±0.001) |   2.13x | 0.0008% (1119) |
| Narrow | `log10`         |  6.041 ms (±0.000) |  2.913 ms (±0.000) |   2.07x | 0.0007% (1057) |
| Narrow | `log1p`         |  9.905 ms (±0.001) |  3.314 ms (±0.000) |   2.99x | 0.0008% (1159) |
| Narrow | `exp`           |  3.084 ms (±0.000) |  1.835 ms (±0.001) |   1.68x |  0.0001% (151) |
| Narrow | `exp2`          |  3.277 ms (±0.000) |  1.949 ms (±0.000) |   1.68x |  0.0001% (142) |
| Narrow | `exp10`         |  3.469 ms (±0.000) |  1.916 ms (±0.001) |   1.81x |   0.0001% (75) |
| Narrow | `expm1`         |  3.807 ms (±0.000) |  2.085 ms (±0.000) |   1.83x |  0.0004% (604) |
| Narrow | `sin`           |  3.753 ms (±0.000) |  1.915 ms (±0.000) |   1.96x |  0.0001% (206) |
| Narrow | `cos`           |  3.753 ms (±0.000) |  1.832 ms (±0.000) |   2.05x |  0.0001% (155) |
| Narrow | `tan`           |  5.161 ms (±0.000) |  2.540 ms (±0.000) |   2.03x |  0.0002% (280) |
| Narrow | `sincos`        |  4.962 ms (±0.001) |  2.694 ms (±0.000) |   1.84x |  0.0002% (361) |
| Narrow | `sinpi`         |  3.579 ms (±0.000) |  1.953 ms (±0.001) |   1.83x |  0.0002% (253) |
| Narrow | `cospi`         |  3.214 ms (±0.000) |  2.040 ms (±0.000) |   1.58x |  0.0002% (274) |
| Narrow | `sincospi`      |  5.157 ms (±0.000) |  2.873 ms (±0.000) |   1.79x | 0.0011% (1687) |
| Narrow | `atan`          |  4.798 ms (±0.000) |  2.443 ms (±0.001) |   1.96x |  0.0004% (569) |
| Narrow | `atan2`         |  6.980 ms (±0.000) |  2.564 ms (±0.001) |   2.72x |  0.0004% (569) |
| Narrow | `asin`          |  8.129 ms (±0.000) |  4.937 ms (±0.000) |   1.65x |   0.0000% (20) |
| Narrow | `acos`          |  8.886 ms (±0.000) |  4.550 ms (±0.000) |   1.95x |   0.0000% (36) |
| Narrow | `pow`           | 16.035 ms (±0.001) |  7.026 ms (±0.002) |   2.28x | 0.0061% (9088) |
| Narrow | `powi`          | 16.232 ms (±0.001) |  1.466 ms (±0.000) |  11.07x |   0.0001% (74) |
| Narrow | `cbrt`          |  2.580 ms (±0.000) |  1.229 ms (±0.000) |   2.10x |    0.0000% (0) |
| Narrow | `rcbrt`         |  3.148 ms (±0.000) |  1.510 ms (±0.000) |   2.08x |    0.0000% (0) |
| Narrow | `hypot`         |  2.852 ms (±0.000) |  1.197 ms (±0.001) |   2.38x |    0.0000% (0) |
| Narrow | `rhypot`        |  2.264 ms (±0.000) |  1.538 ms (±0.000) |   1.47x |    0.0000% (0) |
| Narrow | `norm3d`        |  4.196 ms (±0.000) |  1.393 ms (±0.000) |   3.01x |    0.0000% (0) |
| Narrow | `norm4d`        |  4.957 ms (±0.000) |  1.571 ms (±0.000) |   3.16x |    0.0000% (0) |
| Narrow | `rnorm3d`       |  4.219 ms (±0.000) |  1.706 ms (±0.000) |   2.47x |    0.0000% (0) |
| Narrow | `rnorm4d`       |  4.981 ms (±0.000) |  1.851 ms (±0.000) |   2.69x |    0.0000% (0) |
| Narrow | `norm`          |  5.859 ms (±0.001) |  1.458 ms (±0.000) |   4.02x |    0.0000% (0) |
| Narrow | `rnorm`         |  5.468 ms (±0.000) |  1.660 ms (±0.000) |   3.29x |    0.0000% (0) |
| Narrow | `sinh`          |  1.906 ms (±0.000) |  1.496 ms (±0.000) |   1.27x |  0.0002% (281) |
| Narrow | `cosh`          |  3.992 ms (±0.000) |  2.431 ms (±0.000) |   1.64x |  0.0001% (129) |
| Narrow | `tanh`          |  7.189 ms (±0.001) |  2.803 ms (±0.000) |   2.56x |  0.0002% (278) |
| Narrow | `asinh`         | 12.317 ms (±0.001) |  4.126 ms (±0.001) |   2.99x |  0.0002% (292) |
| Narrow | `acosh`         |  7.857 ms (±0.000) |  4.740 ms (±0.000) |   1.66x |  0.0002% (266) |
| Narrow | `atanh`         |  7.859 ms (±0.000) |  4.387 ms (±0.002) |   1.79x | 0.0007% (1098) |
| Narrow | `erf`           |  8.741 ms (±0.001) |  3.011 ms (±0.001) |   2.90x |  0.0002% (279) |
| Narrow | `erfc`          | 11.874 ms (±0.001) |  3.206 ms (±0.000) |   3.70x | 0.0015% (2245) |
| Narrow | `erfcx`         |  7.886 ms (±0.001) |  2.628 ms (±0.001) |   3.00x |   0.0000% (59) |
| Narrow | `erfinv`        |  9.493 ms (±0.000) |  4.213 ms (±0.001) |   2.25x |    0.0000% (6) |
| Narrow | `erfcinv`       | 10.065 ms (±0.001) |  4.428 ms (±0.001) |   2.27x |    0.0000% (7) |
| Narrow | `normcdf`       | 13.981 ms (±0.001) |  3.421 ms (±0.002) |   4.09x |  0.0002% (265) |
| Narrow | `normcdfinv`    | 10.837 ms (±0.001) |  4.395 ms (±0.000) |   2.47x |   0.0000% (13) |
| Narrow | `lgamma`        | 13.372 ms (±0.000) |  8.736 ms (±0.002) |   1.53x |  0.0001% (160) |
| Narrow | `tgamma`        |  6.009 ms (±0.000) |  4.730 ms (±0.000) |   1.27x |  0.0001% (113) |
| Narrow | `cyl_bessel_i0` |  3.852 ms (±0.001) |  2.201 ms (±0.000) |   1.75x |    0.0000% (9) |
| Narrow | `cyl_bessel_i1` |  4.028 ms (±0.001) |  2.453 ms (±0.000) |   1.64x |    0.0000% (9) |
| Narrow | `j0`            |  4.247 ms (±0.001) |  2.757 ms (±0.000) |   1.54x |   0.0000% (34) |
| Narrow | `j1`            |  4.245 ms (±0.001) |  3.212 ms (±0.000) |   1.32x |  0.0001% (112) |
| Narrow | `y0`            | 12.969 ms (±0.001) |  4.014 ms (±0.001) |   3.23x |  0.0001% (145) |
| Narrow | `y1`            | 13.450 ms (±0.001) |  4.100 ms (±0.000) |   3.28x |  0.0002% (330) |
| Narrow | `jn`            | 55.229 ms (±0.003) | 26.158 ms (±0.001) |   2.11x |   0.0000% (18) |
| Narrow | `yn`            | 29.868 ms (±0.000) | 15.626 ms (±0.002) |   1.91x |   0.0000% (73) |
| Wide   | `log`           |  5.869 ms (±0.000) |  3.662 ms (±0.002) |   1.60x | 0.0008% (1176) |
| Wide   | `log2`          |  6.250 ms (±0.001) |  3.898 ms (±0.002) |   1.60x |  0.0006% (953) |
| Wide   | `log10`         |  6.250 ms (±0.000) |  3.975 ms (±0.000) |   1.57x | 0.0010% (1499) |
| Wide   | `log1p`         | 10.138 ms (±0.000) |  5.978 ms (±0.001) |   1.70x |  0.0006% (863) |
| Wide   | `exp`           |  3.287 ms (±0.000) |  2.094 ms (±0.000) |   1.57x |   0.0000% (54) |
| Wide   | `exp2`          |  3.479 ms (±0.000) |  2.231 ms (±0.000) |   1.56x |  0.0001% (124) |
| Wide   | `exp10`         |  3.668 ms (±0.000) |  2.179 ms (±0.000) |   1.68x |   0.0000% (36) |
| Wide   | `expm1`         |  4.401 ms (±0.001) |  2.583 ms (±0.000) |   1.70x |  0.0003% (426) |
| Wide   | `sin`           |  4.000 ms (±0.000) |  2.266 ms (±0.000) |   1.77x | 0.0021% (3102) |
| Wide   | `cos`           |  3.999 ms (±0.000) |  2.227 ms (±0.000) |   1.80x | 0.0021% (3064) |
| Wide   | `tan`           |  6.717 ms (±0.000) |  3.151 ms (±0.000) |   2.13x | 0.0035% (5126) |
| Wide   | `sincos`        |  5.164 ms (±0.001) |  3.361 ms (±0.001) |   1.54x | 0.0042% (6166) |
| Wide   | `sinpi`         |  3.762 ms (±0.000) |  2.238 ms (±0.000) |   1.68x |  0.0002% (230) |
| Wide   | `cospi`         |  3.387 ms (±0.000) |  2.235 ms (±0.000) |   1.52x |  0.0002% (263) |
| Wide   | `sincospi`      |  5.358 ms (±0.000) |  3.291 ms (±0.000) |   1.63x | 0.0012% (1795) |
| Wide   | `atan`          |  5.721 ms (±0.001) |  2.941 ms (±0.000) |   1.95x |  0.0002% (352) |
| Wide   | `atan2`         |  7.194 ms (±0.000) |  3.108 ms (±0.000) |   2.31x |  0.0003% (493) |
| Wide   | `asin`          |  8.346 ms (±0.000) |  5.439 ms (±0.001) |   1.53x |   0.0000% (35) |
| Wide   | `acos`          |  9.117 ms (±0.000) |  5.960 ms (±0.000) |   1.53x |   0.0000% (36) |
| Wide   | `pow`           | 16.243 ms (±0.001) |  8.746 ms (±0.001) |   1.86x | 0.0063% (9324) |
| Wide   | `powi`          | 16.438 ms (±0.000) |  1.640 ms (±0.001) |  10.02x |  0.0001% (105) |
| Wide   | `cbrt`          |  2.791 ms (±0.000) |  1.303 ms (±0.000) |   2.14x |    0.0000% (0) |
| Wide   | `rcbrt`         |  3.361 ms (±0.000) |  1.590 ms (±0.000) |   2.11x |    0.0000% (0) |
| Wide   | `hypot`         |  3.057 ms (±0.000) |  1.459 ms (±0.000) |   2.10x |    0.0000% (0) |
| Wide   | `rhypot`        |  2.474 ms (±0.001) |  1.741 ms (±0.000) |   1.42x |    0.0000% (0) |
| Wide   | `norm3d`        |  4.403 ms (±0.000) |  1.678 ms (±0.000) |   2.62x |    0.0000% (0) |
| Wide   | `norm4d`        |  5.164 ms (±0.000) |  1.881 ms (±0.000) |   2.75x |    0.0000% (0) |
| Wide   | `rnorm3d`       |  4.414 ms (±0.000) |  1.985 ms (±0.000) |   2.22x |    0.0000% (0) |
| Wide   | `rnorm4d`       |  5.178 ms (±0.001) |  2.181 ms (±0.000) |   2.37x |    0.0000% (0) |
| Wide   | `norm`          |  6.060 ms (±0.001) |  1.923 ms (±0.000) |   3.15x |    0.0000% (0) |
| Wide   | `rnorm`         |  5.672 ms (±0.001) |  2.131 ms (±0.000) |   2.66x |    0.0000% (0) |
| Wide   | `sinh`          |  7.708 ms (±0.000) |  3.767 ms (±0.000) |   2.05x |  0.0001% (195) |
| Wide   | `cosh`          |  4.197 ms (±0.001) |  2.767 ms (±0.000) |   1.52x |  0.0001% (104) |
| Wide   | `tanh`          |  7.409 ms (±0.001) |  3.515 ms (±0.000) |   2.11x |  0.0001% (195) |
| Wide   | `asinh`         | 12.533 ms (±0.001) |  4.899 ms (±0.001) |   2.56x |  0.0001% (124) |
| Wide   | `acosh`         | 12.136 ms (±0.001) |  5.489 ms (±0.001) |   2.21x |  0.0002% (230) |
| Wide   | `atanh`         |  8.073 ms (±0.000) |  4.461 ms (±0.000) |   1.81x | 0.0007% (1057) |
| Wide   | `erf`           |  8.945 ms (±0.000) |  6.601 ms (±0.002) |   1.36x |  0.0006% (858) |
| Wide   | `erfc`          | 12.081 ms (±0.000) |  7.133 ms (±0.001) |   1.69x | 0.0016% (2383) |
| Wide   | `erfcx`         | 14.504 ms (±0.001) |  9.533 ms (±0.001) |   1.52x |  0.0001% (194) |
| Wide   | `erfinv`        |  9.700 ms (±0.000) |  7.263 ms (±0.001) |   1.34x |   0.0000% (17) |
| Wide   | `erfcinv`       | 10.277 ms (±0.001) |  6.498 ms (±0.000) |   1.58x |    0.0000% (0) |
| Wide   | `normcdf`       | 14.189 ms (±0.000) |  8.201 ms (±0.000) |   1.73x |  0.0005% (719) |
| Wide   | `normcdfinv`    | 11.043 ms (±0.000) |  8.468 ms (±0.002) |   1.30x |   0.0000% (18) |
| Wide   | `lgamma`        | 32.008 ms (±0.001) | 21.121 ms (±0.003) |   1.52x |  0.0002% (228) |
| Wide   | `tgamma`        | 54.045 ms (±0.002) | 25.854 ms (±0.002) |   2.09x |  0.0002% (332) |
| Wide   | `cyl_bessel_i0` | 12.468 ms (±0.000) |  8.900 ms (±0.000) |   1.40x |   0.0000% (18) |
| Wide   | `cyl_bessel_i1` | 12.607 ms (±0.000) |  8.995 ms (±0.000) |   1.40x |    0.0000% (0) |
| Wide   | `j0`            | 19.668 ms (±0.001) | 10.872 ms (±0.002) |   1.81x |  0.0005% (740) |
| Wide   | `j1`            | 19.862 ms (±0.001) | 11.471 ms (±0.002) |   1.73x | 0.0011% (1605) |
| Wide   | `y0`            | 27.169 ms (±0.000) | 14.795 ms (±0.002) |   1.84x | 0.0022% (3269) |
| Wide   | `y1`            | 29.667 ms (±0.001) | 12.565 ms (±0.001) |   2.36x |  0.0006% (838) |
| Wide   | `jn`            | 90.539 ms (±0.001) | 71.630 ms (±0.012) |   1.26x |  0.0006% (882) |
| Wide   | `yn`            | 60.698 ms (±0.002) | 39.356 ms (±0.008) |   1.54x |  0.0003% (405) |

### miniMD (from bench_minimd, median ± half-range over 3 runs)

| Workload | Method                |           GPU Time | Pos RMSD | Bit-Exact |
| -------- | --------------------- | -----------------: | -------: | --------- |
| LJ_32k   | Native_FP64           | 15.637 ms (±0.002) | 0.00e+00 | yes       |
| EAM_32k  | Native_FP64           | 26.457 ms (±0.002) | 0.00e+00 | yes       |
| LJ_32k   | uFP64                 | 10.487 ms (±0.045) | 0.00e+00 | yes       |
| EAM_32k  | uFP64                 | 18.657 ms (±0.070) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_native          | 10.316 ms (±0.033) | 0.00e+00 | yes       |
| EAM_32k  | uFP64_native          | 18.240 ms (±0.058) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_DualPipe        |  8.341 ms (±0.024) | 0.00e+00 | yes       |
| EAM_32k  | uFP64_DualPipe        | 14.877 ms (±0.008) | 0.00e+00 | yes       |
| LJ_32k   | SoftFloat             | 31.983 ms (±0.002) | 0.00e+00 | yes       |
| EAM_32k  | SoftFloat             | 50.238 ms (±0.010) | 0.00e+00 | yes       |
| LJ_32k   | SoftFloat_Inline      | 34.238 ms (±0.008) | 0.00e+00 | yes       |
| EAM_32k  | SoftFloat_Inline      | 56.495 ms (±0.030) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_fast            | 12.104 ms (±0.001) | 1.20e-14 | no        |
| EAM_32k  | uFP64_fast            | 21.751 ms (±0.014) | 7.18e-15 | no        |
| LJ_32k   | DF64_48b              |  8.669 ms (±0.000) | 7.80e-13 | no        |
| EAM_32k  | DF64_48b              | 26.712 ms (±0.001) | 8.04e-13 | no        |
| LJ_32k   | CCCL_fp32mp2_mid      |  4.572 ms (±0.011) | 7.88e-13 | no        |
| EAM_32k  | CCCL_fp32mp2_mid      |  8.928 ms (±0.026) | 8.14e-13 | no        |
| LJ_32k   | CCCL_fp64emu_high     | 24.569 ms (±0.049) | 0.00e+00 | yes       |
| EAM_32k  | CCCL_fp64emu_high     | 46.836 ms (±0.084) | 0.00e+00 | yes       |
| LJ_32k   | CCCL_fp64emu_unp_mid  | 16.483 ms (±0.003) | 9.19e-15 | no        |
| EAM_32k  | CCCL_fp64emu_unp_mid  | 35.715 ms (±0.010) | 2.32e-15 | no        |
| LJ_32k   | CCCL_fp64emu_unp_high | 18.435 ms (±0.040) | 9.21e-15 | no        |
| EAM_32k  | CCCL_fp64emu_unp_high | 37.527 ms (±0.079) | 2.32e-15 | no        |

### NPB EP (from bench_npb_ep, median ± half-range over 3 runs)

| Class | Method                  |            GPU Time | Sum Err | Bit-Exact |
| ----- | ----------------------- | ------------------: | ------: | --------- |
| B     | Native_FP64_libm        |  78.094 ms (±0.011) | 4.5e-13 | no        |
| B     | Native_FP64             |  75.227 ms (±0.010) | 4.5e-13 | yes       |
| B     | uFP64                   |  34.358 ms (±0.003) | 4.5e-13 | yes       |
| B     | uFP64_native            |  34.376 ms (±0.002) | 4.5e-13 | yes       |
| B     | uFP64_DualPipe          |  29.372 ms (±0.003) | 4.5e-13 | yes       |
| B     | SoftFloat               | 132.819 ms (±0.001) | 4.5e-13 | yes       |
| B     | SoftFloat_Inline        | 144.713 ms (±0.063) | 4.5e-13 | yes       |
| B     | uFP64_fast              |  27.743 ms (±0.001) | 7.1e-13 | no        |
| B     | DF64_48b                |   7.862 ms (±0.001) | 4.8e-13 | no        |
| B     | DF64_48b_fdlibm         |  10.346 ms (±0.000) | 5.2e-13 | no        |
| B     | CCCL_fp32mp2_mid        |   5.729 ms (±0.000) | 4.8e-13 | no        |
| B     | CCCL_fp32mp2_mid_fdlibm |   9.131 ms (±0.000) | 5.0e-13 | no        |
| B     | CCCL_fp64emu_high       | 100.309 ms (±0.002) | 4.5e-13 | yes       |
| B     | CCCL_fp64emu_unp_mid    |  41.554 ms (±0.003) | 5.5e-13 | no        |
| B     | CCCL_fp64emu_unp_high   |  67.762 ms (±0.001) | 4.6e-13 | no        |

### Burrau ODE (from bench_chaotic_ode, median ± half-range over 3 runs)

| Method                |            GPU Time | Bit-Exact |
| --------------------- | ------------------: | --------- |
| Native_FP64           | 270.908 ms (±0.060) | yes       |
| uFP64                 | 198.134 ms (±0.066) | yes       |
| uFP64_native          | 199.120 ms (±0.084) | yes       |
| uFP64_DualPipe        | 168.302 ms (±0.153) | yes       |
| SoftFloat             | 998.513 ms (±0.053) | yes       |
| SoftFloat_Inline      | 885.875 ms (±0.067) | yes       |
| uFP64_fast            | 158.826 ms (±0.002) | no        |
| DF64_48b              |  45.223 ms (±0.003) | no        |
| CCCL_fp32mp2_mid      |  44.328 ms (±0.012) | no        |
| CCCL_fp64emu_high     | 598.976 ms (±0.246) | yes       |
| CCCL_fp64emu_unp_mid  | 400.552 ms (±0.101) | no        |
| CCCL_fp64emu_unp_high | 434.829 ms (±0.132) | no        |

### Stiff ODE (from bench_stiff_ode, median ± half-range over 3 runs)

| Problem   | Cells | Method                |            GPU Time | Max Tol Err |           Native Share | Bit-Exact |
| --------- | ----: | --------------------- | ------------------: | ----------: | ---------------------: | --------- |
| E5        | 16384 | Native_FP64           |  30.075 ms (±0.006) |    0.00e+00 |                   100% | yes       |
| Robertson | 16384 | Native_FP64           |  11.506 ms (±0.002) |    0.00e+00 |                   100% | yes       |
| E5        | 65536 | Native_FP64           | 102.990 ms (±0.025) |    0.00e+00 |                   100% | yes       |
| Robertson | 65536 | Native_FP64           |  38.605 ms (±0.009) |    0.00e+00 |                   100% | yes       |
| E5        | 16384 | uFP64                 |  62.724 ms (±0.067) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | uFP64                 |  22.752 ms (±0.002) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | uFP64                 | 130.596 ms (±0.099) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | uFP64                 |  27.884 ms (±0.003) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | uFP64_native          |  63.047 ms (±0.018) |    0.00e+00 |               fallback | yes       |
| Robertson | 16384 | uFP64_native          |  23.534 ms (±0.014) |    0.00e+00 |               fallback | yes       |
| E5        | 65536 | uFP64_native          | 130.935 ms (±0.131) |    0.00e+00 |               fallback | yes       |
| Robertson | 65536 | uFP64_native          |  27.940 ms (±0.003) |    0.00e+00 |               fallback | yes       |
| E5        | 16384 | uFP64_DualPipe        |  30.073 ms (±0.005) |    0.00e+00 |     100% (native-only) | yes       |
| Robertson | 16384 | uFP64_DualPipe        |  11.507 ms (±0.000) |    0.00e+00 |     100% (native-only) | yes       |
| E5        | 65536 | uFP64_DualPipe        |  78.717 ms (±0.009) |    0.00e+00 |                  63.3% | yes       |
| Robertson | 65536 | uFP64_DualPipe        |  46.256 ms (±0.037) |    0.00e+00 | 33.3% (1:2 warp split) | yes       |
| E5        | 16384 | SoftFloat             | 197.150 ms (±0.021) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | SoftFloat             |  70.792 ms (±0.004) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | SoftFloat             | 261.895 ms (±0.038) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | SoftFloat             |  93.917 ms (±0.010) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | SoftFloat_Inline      | 313.366 ms (±0.032) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | SoftFloat_Inline      | 107.756 ms (±0.098) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | SoftFloat_Inline      | 607.170 ms (±1.074) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | SoftFloat_Inline      | 213.528 ms (±5.615) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | uFP64_fast            |  43.092 ms (±0.037) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | uFP64_fast            |  14.527 ms (±0.000) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | uFP64_fast            |  92.530 ms (±0.078) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | uFP64_fast            |  19.013 ms (±0.002) |    3.45e-03 |                     0% | no        |
| E5        | 16384 | DF64_48b              |  12.345 ms (±0.001) |    4.33e+06 |                     0% | no        |
| Robertson | 16384 | DF64_48b              |   5.691 ms (±0.002) |    3.68e-03 |                     0% | no        |
| E5        | 65536 | DF64_48b              |  20.921 ms (±0.001) |    5.11e+06 |                     0% | no        |
| Robertson | 65536 | DF64_48b              |   8.858 ms (±0.000) |    3.92e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp32mp2_mid      |  10.167 ms (±0.000) |    5.93e+06 |                     0% | no        |
| Robertson | 16384 | CCCL_fp32mp2_mid      |   4.798 ms (±0.001) |    3.77e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp32mp2_mid      |  16.606 ms (±0.002) |    6.35e+06 |                     0% | no        |
| Robertson | 65536 | CCCL_fp32mp2_mid      |   6.910 ms (±0.001) |    4.56e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp64emu_high     | 126.648 ms (±0.346) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | CCCL_fp64emu_high     |  43.971 ms (±0.048) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | CCCL_fp64emu_high     | 279.515 ms (±0.293) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | CCCL_fp64emu_high     |  99.442 ms (±0.019) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | CCCL_fp64emu_unp_mid  |  53.311 ms (±0.042) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | CCCL_fp64emu_unp_mid  |  21.527 ms (±0.042) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp64emu_unp_mid  | 115.863 ms (±0.036) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | CCCL_fp64emu_unp_mid  |  43.034 ms (±0.020) |    3.45e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp64emu_unp_high |  64.832 ms (±0.075) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | CCCL_fp64emu_unp_high |  25.506 ms (±0.013) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp64emu_unp_high | 148.366 ms (±0.046) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | CCCL_fp64emu_unp_high |  56.734 ms (±0.019) |    3.45e-03 |                     0% | no        |

### orient2d (from bench_orient2d, median ± half-range over 3 runs)

| Input             | TwoSum | Method                  |          GPU Time | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------------- | ----------------: | ----------: | ------- |
| NearCollinear     | inline | `Native_FP64`           | 613.30 us (±0.02) |           0 | PASS    |
| WideNearCollinear | inline | `Native_FP64`           | 613.30 us (±0.15) |           0 | PASS    |
| NearCollinear     | call   | `Native_FP64`           | 633.13 us (±0.34) |           0 | PASS    |
| WideNearCollinear | call   | `Native_FP64`           | 633.16 us (±0.28) |           0 | PASS    |
| NearCollinear     | inline | `uFP64`                 | 719.04 us (±8.19) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64`                 | 711.98 us (±8.70) |           0 | PASS    |
| NearCollinear     | call   | `uFP64`                 | 573.55 us (±2.09) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64`                 | 568.63 us (±2.06) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_native`          | 647.63 us (±0.39) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_native`          | 651.92 us (±0.37) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_native`          | 559.35 us (±1.66) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_native`          | 563.58 us (±1.66) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_DualPipe`        | 550.69 us (±0.42) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_DualPipe`        | 546.92 us (±0.19) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_DualPipe`        | 436.94 us (±1.31) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_DualPipe`        | 435.45 us (±1.36) |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat`             | 1.175 ms (±0.000) |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat`             | 963.18 us (±0.01) |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat`             | 1.072 ms (±0.001) |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat`             | 885.04 us (±0.56) |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat_Inline`      | 1.613 ms (±0.001) |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat_Inline`      | 1.513 ms (±0.004) |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat_Inline`      | 1.037 ms (±0.001) |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat_Inline`      | 802.63 us (±1.71) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_fast`            | 524.49 us (±0.16) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_fast`            | 529.22 us (±0.24) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_fast`            | 510.33 us (±3.07) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_fast`            | 513.78 us (±1.82) |           0 | PASS    |
| NearCollinear     | inline | `DF64_48b`              | 172.03 us (±0.07) |      581475 | FAIL    |
| WideNearCollinear | inline | `DF64_48b`              | 171.34 us (±0.28) |      931956 | FAIL    |
| NearCollinear     | call   | `DF64_48b`              | 333.90 us (±2.09) |      581475 | FAIL    |
| WideNearCollinear | call   | `DF64_48b`              | 333.11 us (±1.95) |      931956 | FAIL    |
| NearCollinear     | inline | `TF72_72b`              | 451.22 us (±0.43) |       99926 | FAIL    |
| WideNearCollinear | inline | `TF72_72b`              | 451.42 us (±0.28) |      931956 | FAIL    |
| NearCollinear     | call   | `TF72_72b`              | 484.34 us (±4.54) |       99926 | FAIL    |
| WideNearCollinear | call   | `TF72_72b`              | 483.35 us (±4.47) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_mid`      | 104.45 us (±0.00) |      609265 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_mid`      | 102.86 us (±0.07) |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_mid`      | 333.96 us (±1.95) |      609265 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_mid`      | 333.81 us (±2.03) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_high`     | 180.85 us (±0.68) |      636353 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_high`     | 185.50 us (±0.02) |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_high`     | 333.71 us (±2.10) |      636353 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_high`     | 333.24 us (±2.08) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_mid`      | 560.55 us (±2.53) |         408 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_mid`      | 563.27 us (±2.61) |         442 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_mid`      | 537.39 us (±0.26) |         408 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_mid`      | 538.81 us (±0.27) |         442 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_high`     | 1.107 ms (±0.003) |        2954 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_high`     | 1.161 ms (±0.002) |           0 | PASS    |
| NearCollinear     | call   | `CCCL_fp64emu_high`     | 974.90 us (±0.19) |        2954 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_high`     | 1.047 ms (±0.000) |           0 | PASS    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_mid`  | 461.41 us (±0.23) |       34452 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_mid`  | 462.24 us (±0.18) |      204580 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_mid`  | 686.16 us (±5.64) |       34452 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_mid`  | 685.43 us (±5.41) |      204580 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_high` | 644.72 us (±0.74) |      137569 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_high` | 644.94 us (±0.75) |      425368 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_high` | 681.00 us (±5.47) |      137569 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_high` | 680.59 us (±5.56) |      425368 | FAIL    |
| NearCollinear     | inline | `FP32_Expansion`        | 361.93 us (±0.18) |           0 | PASS    |
| WideNearCollinear | inline | `FP32_Expansion`        | 1.250 ms (±0.000) |      931956 | FAIL    |
| NearCollinear     | inline | `Int128_Bounded`        |  55.02 us (±0.18) |           0 | PASS    |
| WideNearCollinear | inline | `Int128_Bounded`        |  55.13 us (±0.14) |      931956 | FAIL    |

### Workloads bench_poly15 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method                |          GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ------------------- | --------------------- | ----------------: | ----------: | -------------: | ------- |
| Uniform             | Native_FP64_Horner    | 747.80 us (±0.21) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Horner    | 747.80 us (±0.04) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_Horner    | 747.80 us (±0.01) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_Horner    | 747.85 us (±0.01) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | Native_FP64_PS        | 794.66 us (±1.10) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_0.1% | Native_FP64_PS        | 794.73 us (±0.07) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_1%   | Native_FP64_PS        | 794.76 us (±0.08) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_5%   | Native_FP64_PS        | 794.80 us (±0.15) |    7.06e-16 |       7.06e-16 | PASS    |
| Uniform             | uFP64_Horner          | 679.22 us (±0.71) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_Horner          | 679.70 us (±0.48) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_Horner          | 681.95 us (±0.31) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_Horner          | 684.30 us (±0.19) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | uFP64_Horner_DualPipe | 391.67 us (±0.48) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 391.60 us (±0.12) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_Horner_DualPipe | 391.17 us (±0.02) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_Horner_DualPipe | 391.30 us (±0.03) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | TF72_Kouya26_72b      | 866.66 us (±0.78) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_0.1% | TF72_Kouya26_72b      | 867.90 us (±0.78) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_1%   | TF72_Kouya26_72b      | 866.63 us (±0.49) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_5%   | TF72_Kouya26_72b      | 866.54 us (±0.93) |    1.09e-15 |       1.09e-15 | PASS    |
| Uniform             | DF64_Opt_48b          | 475.14 us (±0.08) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_0.1% | DF64_Opt_48b          | 475.14 us (±0.16) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_1%   | DF64_Opt_48b          | 475.38 us (±0.15) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_5%   | DF64_Opt_48b          | 475.34 us (±0.13) |    9.18e-15 |       9.18e-15 | PASS    |
| Uniform             | CCCL_fp32mp2_mid      | 268.63 us (±0.46) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid      | 268.45 us (±0.71) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_1%   | CCCL_fp32mp2_mid      | 268.29 us (±0.70) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_5%   | CCCL_fp32mp2_mid      | 268.35 us (±0.61) |    9.52e-15 |       9.52e-15 | PASS    |
| Uniform             | CCCL_fp64emu_unp_mid  | 821.02 us (±0.12) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid  | 820.98 us (±0.01) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid  | 821.07 us (±0.11) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid  | 821.25 us (±1.19) |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform             | CCCL_fp64emu_unp_high | 2.142 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 2.143 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_high | 2.149 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_high | 2.158 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform             | BFP64_Horner_58b      | 182.45 us (±0.09) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_0.1% | BFP64_Horner_58b      | 373.16 us (±0.56) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_1%   | BFP64_Horner_58b      | 730.59 us (±0.36) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_5%   | BFP64_Horner_58b      | 892.12 us (±0.15) |    7.25e-16 |       7.25e-16 | PASS    |
| Uniform             | BFP64_PS_58b          | 146.22 us (±0.72) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_PS_58b          | 337.49 us (±0.60) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_1%   | BFP64_PS_58b          | 707.51 us (±1.27) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_5%   | BFP64_PS_58b          | 892.19 us (±0.20) |    8.70e-16 |       8.70e-16 | PASS    |
| Uniform             | BFP64_DualPipe        | 138.91 us (±0.69) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe        | 335.77 us (±0.21) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe        | 653.02 us (±1.39) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe        | 810.07 us (±0.08) |    8.70e-16 |       8.70e-16 | PASS    |
| Uniform             | TC_FP64_32lane        | 385.75 us (±0.77) |    1.06e-15 |       1.06e-15 | PASS    |

### Workloads bench_stencil27 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method                 |          GPU Time | Max Hybrid Err | Verdict |
| ------------------- | ---------------------- | ----------------: | -------------: | ------- |
| Smooth              | Native_FP64_ZStream    | 618.69 us (±0.17) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_ZStream    | 618.97 us (±0.05) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_ZStream    | 618.97 us (±0.06) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_ZStream    | 618.94 us (±0.05) |       0.00e+00 | PASS    |
| Smooth              | uFP64_ZStream          | 780.50 us (±0.21) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_ZStream          | 780.58 us (±0.11) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_ZStream          | 780.31 us (±0.21) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_ZStream          | 777.95 us (±0.14) |       0.00e+00 | PASS    |
| Smooth              | uFP64_ZStream_DualPipe | 524.22 us (±0.34) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 524.12 us (±0.35) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_ZStream_DualPipe | 524.13 us (±0.19) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_ZStream_DualPipe | 521.54 us (±0.23) |       0.00e+00 | PASS    |
| Smooth              | CCCL_fp64emu_unp_mid   | 719.10 us (±0.45) |       3.89e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid   | 719.05 us (±0.17) |       8.73e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid   | 718.84 us (±0.33) |       9.52e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid   | 718.74 us (±0.22) |       1.10e-15 | PASS    |
| Smooth              | BFP64_ZStream_58b      | 266.48 us (±0.32) |       1.67e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_ZStream_58b      | 1.224 ms (±0.000) |       1.67e-15 | PASS    |
| RandomOutliers_1%   | BFP64_ZStream_58b      | 1.311 ms (±0.000) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | BFP64_ZStream_58b      | 1.311 ms (±0.000) |       0.00e+00 | PASS    |
| Smooth              | BFP64_DualPipe         | 266.96 us (±0.06) |       1.67e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe         | 1.337 ms (±0.000) |       1.67e-15 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe         | 1.350 ms (±0.000) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe         | 1.351 ms (±0.000) |       0.00e+00 | PASS    |
| Smooth              | TC_FP64_ZStream        | 270.91 us (±0.11) |       9.09e-16 | PASS    |

### Workloads bench_nbody (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method               |           GPU Time | Max Rel Err | Verdict |
| ------------------- | -------------------- | -----------------: | ----------: | ------- |
| Uniform             | Native_FP64_Tiled    |  8.297 ms (±0.001) |    0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Tiled    |  8.296 ms (±0.001) |    0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_Tiled    |  8.296 ms (±0.000) |    0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_Tiled    |  8.296 ms (±0.000) |    0.00e+00 | PASS    |
| Uniform             | Native_FP64_Cubic    |  5.870 ms (±0.001) |    3.34e-11 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Cubic    |  5.869 ms (±0.001) |    1.39e-12 | PASS    |
| RandomOutliers_1%   | Native_FP64_Cubic    |  5.869 ms (±0.001) |    1.50e-11 | PASS    |
| RandomOutliers_5%   | Native_FP64_Cubic    |  5.870 ms (±0.001) |    9.64e-12 | PASS    |
| Uniform             | uFP64_SplitK         |  4.517 ms (±0.001) |    3.29e-11 | PASS    |
| RandomOutliers_0.1% | uFP64_SplitK         |  4.517 ms (±0.000) |    1.80e-12 | PASS    |
| RandomOutliers_1%   | uFP64_SplitK         |  4.518 ms (±0.000) |    1.67e-11 | PASS    |
| RandomOutliers_5%   | uFP64_SplitK         |  4.526 ms (±0.001) |    9.87e-12 | PASS    |
| Uniform             | DF64_Opt_48b_Tiled   |  1.937 ms (±0.001) |    7.21e-09 | FAIL    |
| RandomOutliers_0.1% | DF64_Opt_48b_Tiled   |  1.938 ms (±0.001) |    6.99e-09 | FAIL    |
| RandomOutliers_1%   | DF64_Opt_48b_Tiled   |  1.937 ms (±0.001) |    1.64e-08 | FAIL    |
| RandomOutliers_5%   | DF64_Opt_48b_Tiled   |  1.937 ms (±0.001) |    3.02e-08 | FAIL    |
| Uniform             | CCCL_fp32mp2_mid     |  2.641 ms (±0.000) |    6.45e-10 | FAIL    |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid     |  2.641 ms (±0.000) |    9.80e-11 | FAIL    |
| RandomOutliers_1%   | CCCL_fp32mp2_mid     |  2.641 ms (±0.000) |    8.78e-10 | FAIL    |
| RandomOutliers_5%   | CCCL_fp32mp2_mid     |  2.641 ms (±0.000) |    2.21e-10 | FAIL    |
| Uniform             | CCCL_fp64emu_unp_mid | 18.814 ms (±0.001) |    1.09e-11 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 18.814 ms (±0.001) |    1.67e-12 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid | 18.813 ms (±0.000) |    1.98e-11 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid | 18.813 ms (±0.002) |    1.68e-11 | PASS    |
| Uniform             | BFP64_Cubic_58b      |  1.134 ms (±0.001) |    4.10e-11 | PASS    |
| RandomOutliers_0.1% | BFP64_Cubic_58b      |  2.576 ms (±0.004) |    1.79e-12 | PASS    |
| RandomOutliers_1%   | BFP64_Cubic_58b      |  4.333 ms (±0.005) |    4.42e-12 | PASS    |
| RandomOutliers_5%   | BFP64_Cubic_58b      |  4.673 ms (±0.000) |    1.20e-11 | PASS    |
| Uniform             | BFP64_DualPipe       |  1.183 ms (±0.000) |    1.61e-11 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe       |  2.518 ms (±0.001) |    1.99e-12 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe       |  4.411 ms (±0.003) |    3.33e-11 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe       |  4.570 ms (±0.002) |    1.41e-11 | PASS    |

### Workloads bench_fir64 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method               |           GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ------------------- | -------------------- | -----------------: | ----------: | -------------: | ------- |
| Smooth              | Native_FP64          |  1.408 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64          |  1.408 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64          |  1.408 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64          |  1.408 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | uFP64                |  1.284 ms (±0.001) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64                |  1.291 ms (±0.003) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64                |  1.312 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64                |  1.374 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | uFP64_DualPipe       |  746.27 us (±4.30) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_DualPipe       |  750.73 us (±4.34) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_DualPipe       |  761.34 us (±2.47) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_DualPipe       |  794.54 us (±1.80) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | TF72_Kouya26_72b     | 18.659 ms (±0.001) |    4.06e-11 |       8.88e-16 | PASS    |
| RandomOutliers_0.1% | TF72_Kouya26_72b     | 18.660 ms (±0.001) |    4.06e-11 |       6.69e-14 | PASS    |
| Smooth              | CCCL_fp64emu_unp_mid |  1.523 ms (±0.001) |    4.05e-11 |       8.88e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |  1.524 ms (±0.004) |    4.05e-11 |       6.68e-14 | PASS    |
| Smooth              | BFP64_58b            |  287.08 us (±0.11) |    2.69e-09 |       1.11e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_58b            |  1.637 ms (±0.001) |    2.69e-09 |       1.11e-15 | PASS    |
| RandomOutliers_1%   | BFP64_58b            |  2.326 ms (±0.000) |    1.41e-13 |       5.55e-16 | PASS    |
| Smooth              | TC_FP64_MMA_S8       |  211.52 us (±0.21) |    4.52e-10 |       8.88e-16 | PASS    |
| Smooth              | Ozaki2_CRT_S8        |  218.87 us (±0.10) |    6.40e-11 |       8.88e-16 | PASS    |
| Smooth              | DualPipe_TC_Nat      |  220.43 us (±0.13) |    4.52e-10 |       8.88e-16 | PASS    |

### CCCL lib bench_cccl_lib_ops (from bench_cccl_lib, median ± half-range over 3 runs)

| Op    |          GPU Time |         Elem/s |
| ----- | ----------------: | -------------: |
| add   | 731.59 us (±0.22) | 401.3 G (±0.1) |
| mul   | 756.29 us (±0.03) | 388.2 G (±0.0) |
| fma   | 1.668 ms (±0.000) | 176.0 G (±0.0) |
| div   | 373.67 us (±0.10) | 196.4 G (±0.1) |
| sqrt  | 344.91 us (±0.10) | 212.8 G (±0.1) |
| rsqrt | 717.75 us (±0.07) | 102.3 G (±0.0) |

### CCCL lib bench_cccl_lib_minimd (from bench_cccl_lib, median ± half-range over 3 runs)

| Workload |           GPU Time |
| -------- | -----------------: |
| LJ_32k   | 35.259 ms (±0.012) |
| EAM_32k  | 61.898 ms (±0.100) |

### CCCL lib bench_cccl_lib_npb_ep (from bench_cccl_lib, median ± half-range over 3 runs)

| Class |            GPU Time |        Elem/s |
| ----- | ------------------: | ------------: |
| B     | 131.780 ms (±0.002) | 16.3 G (±0.0) |

### CCCL lib bench_cccl_lib_chaotic_ode (from bench_cccl_lib, median ± half-range over 3 runs)

|            GPU Time |
| ------------------: |
| 750.361 ms (±0.005) |

### CCCL lib bench_cccl_lib_stiff_ode (from bench_cccl_lib, median ± half-range over 3 runs)

| Problem   | Cells |            GPU Time |
| --------- | ----: | ------------------: |
| E5        | 16384 | 137.664 ms (±0.004) |
| Robertson | 16384 |  51.646 ms (±0.005) |
| E5        | 65536 | 326.470 ms (±0.285) |
| Robertson | 65536 |  75.867 ms (±0.003) |

### CCCL lib bench_cccl_lib_orient2d (from bench_cccl_lib, median ± half-range over 3 runs)

| Input             | TwoSum |          GPU Time |       Elem/s | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------: | -----------: | ----------: | ------- |
| Random            | inline | 1.135 ms (±0.000) | 0.9 G (±0.0) |           0 | PASS    |
| NearCollinear     | inline | 1.137 ms (±0.000) | 0.9 G (±0.0) |        2954 | FAIL    |
| WideNearCollinear | inline | 1.211 ms (±0.000) | 0.9 G (±0.0) |           0 | PASS    |
| Random            | call   | 1.449 ms (±0.000) | 0.7 G (±0.0) |           0 | PASS    |
| NearCollinear     | call   | 1.449 ms (±0.000) | 0.7 G (±0.0) |        2954 | FAIL    |
| WideNearCollinear | call   | 1.454 ms (±0.000) | 0.7 G (±0.0) |           0 | PASS    |

### Ablation ablation_minimd (from bench_ablation, median ± half-range over 3 runs)

| Workload | Method              |           GPU Time | vs uFP64 |       Exact | Bit-Exact |
| -------- | ------------------- | -----------------: | -------: | ----------: | --------- |
| LJ_32k   | `Native_FP64`       | 15.638 ms (±0.002) |    1.49x | 32000/32000 | yes       |
| EAM_32k  | `Native_FP64`       | 26.458 ms (±0.002) |    1.41x | 32000/32000 | yes       |
| LJ_32k   | `uFP64`             | 10.480 ms (±0.043) |    1.00x | 32000/32000 | yes       |
| EAM_32k  | `uFP64`             | 18.776 ms (±0.061) |    1.00x | 32000/32000 | yes       |
| LJ_32k   | `uFP64_Packed`      | 22.274 ms (±0.045) |    2.13x | 32000/32000 | yes       |
| EAM_32k  | `uFP64_Packed`      | 38.481 ms (±0.076) |    2.05x | 32000/32000 | yes       |
| LJ_32k   | `CCCL_fp64emu_high` | 24.573 ms (±0.002) |    2.34x | 32000/32000 | yes       |
| EAM_32k  | `CCCL_fp64emu_high` | 46.950 ms (±0.088) |    2.50x | 32000/32000 | yes       |
| LJ_32k   | `SoftFloat`         | 31.986 ms (±0.020) |    3.05x | 32000/32000 | yes       |
| EAM_32k  | `SoftFloat`         | 50.258 ms (±0.002) |    2.68x | 32000/32000 | yes       |

### Ablation ablation_burrau (from bench_ablation, median ± half-range over 3 runs)

| Method              |            GPU Time | vs uFP64 |       Exact | Bit-Exact |
| ------------------- | ------------------: | -------: | ----------: | --------- |
| `Native_FP64`       | 270.938 ms (±0.025) |    1.37x | 16384/16384 | yes       |
| `uFP64`             | 198.160 ms (±0.053) |    1.00x | 16384/16384 | yes       |
| `uFP64_Packed`      | 375.290 ms (±0.014) |    1.89x | 16384/16384 | yes       |
| `CCCL_fp64emu_high` | 599.459 ms (±0.381) |    3.03x | 16384/16384 | yes       |
| `SoftFloat_Inline`  | 885.888 ms (±0.138) |    4.47x | 16384/16384 | yes       |

### Ablation ablation_npb_ep (from bench_ablation, median ± half-range over 3 runs)

| Method              |            GPU Time | vs uFP64 | Sum Err | Bit-Exact |
| ------------------- | ------------------: | -------: | ------: | --------- |
| `Native_FP64`       |  75.220 ms (±0.008) |    2.19x | 4.5e-13 | yes       |
| `uFP64`             |  34.358 ms (±0.000) |    1.00x | 4.5e-13 | yes       |
| `uFP64_Packed`      |  79.427 ms (±0.027) |    2.31x | 4.5e-13 | yes       |
| `CCCL_fp64emu_high` | 100.311 ms (±0.002) |    2.92x | 4.5e-13 | yes       |
| `SoftFloat`         | 132.820 ms (±0.041) |    3.87x | 4.5e-13 | yes       |

### Ablation ablation_stiff_ode (from bench_ablation, median ± half-range over 3 runs)

| Problem   | Method              |            GPU Time | vs uFP64 |       Exact | Bit-Exact |
| --------- | ------------------- | ------------------: | -------: | ----------: | --------- |
| Robertson | `Native_FP64`       |  38.626 ms (±0.007) |    1.39x | 65536/65536 | yes       |
| E5        | `Native_FP64`       | 103.016 ms (±0.009) |    0.79x | 65536/65536 | yes       |
| Robertson | `uFP64`             |  27.887 ms (±0.007) |    1.00x | 65536/65536 | yes       |
| E5        | `uFP64`             | 130.580 ms (±0.075) |    1.00x | 65536/65536 | yes       |
| Robertson | `uFP64_AoS`         |  45.281 ms (±0.006) |    1.62x | 65536/65536 | yes       |
| E5        | `uFP64_AoS`         | 128.176 ms (±0.035) |    0.98x | 65536/65536 | yes       |
| Robertson | `uFP64_Packed`      | 119.700 ms (±0.627) |    4.29x | 65536/65536 | yes       |
| E5        | `uFP64_Packed`      | 394.980 ms (±7.635) |    3.02x | 65536/65536 | yes       |
| Robertson | `CCCL_fp64emu_high` |  99.441 ms (±0.123) |    3.57x | 65536/65536 | yes       |
| E5        | `CCCL_fp64emu_high` | 278.070 ms (±1.121) |    2.13x | 65536/65536 | yes       |
| Robertson | `SoftFloat`         |  93.916 ms (±0.002) |    3.37x | 65536/65536 | yes       |
| E5        | `SoftFloat`         | 261.941 ms (±0.021) |    2.01x | 65536/65536 | yes       |

### Ablation ablation_orient2d (from bench_ablation, median ± half-range over 3 runs)

| Method              |           GPU Time | vs uFP64 | Wrong | Bit-Exact |
| ------------------- | -----------------: | -------: | ----: | --------- |
| `Native_FP64`       |  613.80 us (±0.12) |    0.93x |     0 | yes       |
| `uFP64`             | 658.53 us (±39.31) |    1.00x |     0 | yes       |
| `uFP64_Packed`      |  1.678 ms (±0.120) |    2.55x |     0 | yes       |
| `CCCL_fp64emu_high` |  1.055 ms (±0.053) |    1.60x |  2954 | no        |
| `SoftFloat`         |  1.176 ms (±0.000) |    1.79x |     0 | yes       |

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

| Workload            | Method                |            GPU Time | vs GPUPoly | vs Rump | vs Unsound |           Verified | FalseVerif | SoundViol |     MeanGap |
| ------------------- | --------------------- | ------------------: | ---------: | ------: | ---------: | -----------------: | ---------: | --------: | ----------: |
| MSCN_2048d_BaB2048  | `Exact_TC_uFP64_Intv` |  26.136 ms (±0.138) |     23.65x |  18.13x |     12.14x | 2048/2048 (100.0%) |          0 |         0 |  0.00018941 |
| MSCN_2048d_DeepPoly | `Exact_TC_uFP64_Intv` |  43.185 ms (±0.918) |     19.32x |  12.50x |      8.43x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `Exact_TC_uFP64_Intv` |   2.909 ms (±0.076) |     17.25x |  20.91x |     13.33x |   512/512 (100.0%) |          0 |         0 |  5.5955e-15 |
| MSCN_2048d_BaB2048  | `GPUPoly_Scalar_FP64` | 618.081 ms (±0.006) |      1.00x |   0.77x |      0.51x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `GPUPoly_Scalar_FP64` | 834.316 ms (±0.005) |      1.00x |   0.65x |      0.44x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `GPUPoly_Scalar_FP64` |  50.186 ms (±0.001) |      1.00x |   1.21x |      0.77x |       0/512 (0.0%) |          0 |         0 |    0.010805 |
| MSCN_2048d_BaB2048  | `Rump_cuBLAS_FP64`    | 473.769 ms (±0.011) |      1.30x |   1.00x |      0.67x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `Rump_cuBLAS_FP64`    | 540.013 ms (±0.024) |      1.54x |   1.00x |      0.67x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `Rump_cuBLAS_FP64`    |  60.815 ms (±0.001) |      0.83x |   1.00x |      0.64x |       0/512 (0.0%) |          0 |         0 |      3.5608 |
| MSCN_2048d_BaB2048  | `cuBLAS_FP64_Unsound` | 317.197 ms (±0.004) |      1.95x |   1.49x |      1.00x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `cuBLAS_FP64_Unsound` | 363.927 ms (±0.022) |      2.29x |   1.48x |      1.00x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `cuBLAS_FP64_Unsound` |  38.773 ms (±0.002) |      1.29x |   1.57x |      1.00x |   516/512 (100.8%) |        230 |       525 | -2.7175e-07 |
