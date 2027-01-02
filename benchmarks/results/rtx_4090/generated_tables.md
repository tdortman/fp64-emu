### DGEMM (N = 4096, from bench_dgemm, median ± half-range over 3 runs)

| Method                    | Dist      |            GPU Time | ExactMatch |            ExactULP | ExactFrobErr | GradeARatio | KOrderExact | FallbackCells |
| ------------------------- | --------- | ------------------: | ---------- | ------------------: | -----------: | ----------: | ----------- | ------------: |
| `cuBLAS_Native_FP64`      | Uniform   | 110.309 ms (±0.218) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Native_FP64`      | WideRange | 110.079 ms (±0.017) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_Native_FP64`      | DiagScale | 110.081 ms (±0.009) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | Uniform   | 110.960 ms (±0.131) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | WideRange | 110.712 ms (±0.122) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | DiagScale | 110.955 ms (±0.129) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Uniform   |  10.935 ms (±0.008) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Dynamic` | WideRange | 112.810 ms (±0.169) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_FP64_Emu_Dynamic` | DiagScale | 112.805 ms (±0.000) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Uniform   |  11.795 ms (±0.017) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | WideRange |  11.791 ms (±0.006) | no         |                  42 |     8.11e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | DiagScale |  11.789 ms (±0.008) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Uniform   |   6.763 ms (±0.014) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | WideRange |   6.548 ms (±0.003) | no         | 9252964132471780675 |     9.84e-01 |    4.98e+14 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | DiagScale |   6.687 ms (±0.009) | no         | 9256933786363036165 |     5.18e-01 |    2.57e+14 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Uniform   |   8.452 ms (±0.002) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | WideRange |   8.448 ms (±0.002) | no         | 9219256747677602438 |     2.21e-02 |    1.54e+13 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | DiagScale |   8.448 ms (±0.004) | no         | 9232785140544260605 |     6.80e-02 |    3.88e+13 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Uniform   |  10.993 ms (±0.004) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | WideRange |  10.998 ms (±0.018) | no         | 9141832146177546933 |     8.66e-05 |    5.82e+10 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | DiagScale |  11.000 ms (±0.003) | no         | 9154834301217070435 |     2.66e-04 |    1.64e+11 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Uniform   |   7.663 ms (±0.004) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | WideRange |   7.660 ms (±0.002) | no         |              105009 |     8.11e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | DiagScale |   7.664 ms (±0.006) | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Uniform   |   9.352 ms (±0.005) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | WideRange |   9.327 ms (±0.013) | no         |                   1 |     8.16e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | DiagScale |   9.333 ms (±0.013) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Uniform   |  11.862 ms (±0.019) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | WideRange |  11.869 ms (±0.005) | no         |                   1 |     8.16e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | DiagScale |  11.869 ms (±0.005) | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |             - |
| `Native_FP64`             | Uniform   |  97.793 ms (±0.090) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `Native_FP64`             | WideRange |  97.771 ms (±0.174) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `Native_FP64`             | DiagScale |  97.789 ms (±0.171) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `uFP64`                   | Uniform   | 153.311 ms (±0.229) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `uFP64`                   | WideRange | 153.636 ms (±0.103) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `uFP64`                   | DiagScale | 153.115 ms (±0.394) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `DualPipe_BitExact`       | Uniform   |  70.530 ms (±0.174) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `DualPipe_BitExact`       | WideRange |  70.548 ms (±0.087) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `DualPipe_BitExact`       | DiagScale |  70.518 ms (±0.064) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `GradeA_TC_uFP64`         | Uniform   |   8.199 ms (±0.013) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `GradeA_TC_uFP64`         | WideRange |   8.206 ms (±0.022) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `GradeA_TC_uFP64`         | DiagScale |   8.207 ms (±0.021) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `Exact_TC_uFP64`          | Uniform   |   8.312 ms (±0.010) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |
| `Exact_TC_uFP64`          | WideRange |   8.321 ms (±0.006) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |
| `Exact_TC_uFP64`          | DiagScale |   8.287 ms (±0.019) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |

### DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm, median ± half-range over 3 runs)

| Method                    | Dist      |           GPU Time | ExactMatch |            ExactULP | GradeARatio | FallbackCells |
| ------------------------- | --------- | -----------------: | ---------- | ------------------: | ----------: | ------------: |
| `cuBLAS_Native_FP64`      | Demmel_2b |  1.727 ms (±0.001) | no         |                  32 |    1.90e+01 |             - |
| `cuBLAS_Native_FP64`      | Demmel_2c |  1.728 ms (±0.000) | no         |             2961475 |    4.14e+00 |             - |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2b |  1.780 ms (±0.001) | no         |                  32 |    1.90e+01 |             - |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2c |  1.780 ms (±0.001) | no         |             2961475 |    4.14e+00 |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2b |  1.887 ms (±0.000) | no         |                  14 |    8.31e+00 |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2c |  1.887 ms (±0.000) | no         |              772006 |    4.12e+00 |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2b |  1.920 ms (±0.001) | no         |                  14 |    8.31e+00 |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2c |  1.919 ms (±0.000) | no         |              772006 |    4.12e+00 |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2b |  228.47 us (±0.76) | no         |    2189185967831364 |    1.20e+15 |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2c |  228.54 us (±0.90) | no         | 9299460800117310732 |    4.47e+14 |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2b |  303.99 us (±1.22) | no         |      54512298329158 |    4.92e+13 |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2c |  304.18 us (±1.97) | no         | 9219611030913925198 |    6.02e+13 |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2b |  414.40 us (±0.20) | no         |        170113521696 |    1.36e+11 |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2c |  414.04 us (±0.44) | no         | 9138483877735346903 |    2.06e+11 |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2b |  257.11 us (±0.22) | no         |    2189185967831364 |    1.20e+15 |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2c |  256.67 us (±0.57) | no         | 9300941792904889573 |    4.60e+14 |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Demmel_2b |  330.41 us (±0.83) | no         |      54512298329158 |    4.92e+13 |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Demmel_2c |  330.33 us (±0.46) | no         | 9218261963072126006 |    6.01e+13 |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Demmel_2b |  440.90 us (±0.63) | no         |        170113521696 |    1.36e+11 |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Demmel_2c |  440.77 us (±0.91) | no         | 9137236582406117397 |    2.07e+11 |             - |
| `Native_FP64`             | Demmel_2b |  1.527 ms (±0.002) | no         |                  32 |    1.90e+01 |             - |
| `Native_FP64`             | Demmel_2c |  1.527 ms (±0.002) | no         |             2961475 |    4.14e+00 |             - |
| `uFP64`                   | Demmel_2b | 10.130 ms (±0.001) | no         |                  32 |    1.90e+01 |             - |
| `uFP64`                   | Demmel_2c | 11.167 ms (±0.002) | no         |             2961475 |    4.14e+00 |             - |
| `DualPipe_BitExact`       | Demmel_2b |  4.358 ms (±0.001) | no         |                  32 |    1.90e+01 |             - |
| `DualPipe_BitExact`       | Demmel_2c |  4.765 ms (±0.000) | no         |             2961475 |    4.14e+00 |             - |
| `GradeA_TC_uFP64`         | Demmel_2b | 41.998 ms (±0.021) | yes        |                   0 |    0.00e+00 |             - |
| `GradeA_TC_uFP64`         | Demmel_2c | 43.565 ms (±0.020) | yes        |                   0 |    0.00e+00 |             - |
| `Exact_TC_uFP64`          | Demmel_2b | 50.025 ms (±0.023) | yes        |                   0 |    0.00e+00 |             0 |
| `Exact_TC_uFP64`          | Demmel_2c | 51.696 ms (±0.086) | yes        |                   0 |    0.00e+00 |             0 |

### DGEMM outlier/band/K sweep (from bench_dgemm, median ± half-range over 3 runs)

| Case          | Method                    |           GPU Time | FallbackCells |
| ------------- | ------------------------- | -----------------: | ------------: |
| Outlier_0.1%  | `cuBLAS_Native_FP64`      | 13.834 ms (±0.008) |             - |
| Outlier_1%    | `cuBLAS_Native_FP64`      | 13.774 ms (±0.026) |             - |
| Outlier_5%    | `cuBLAS_Native_FP64`      | 13.774 ms (±0.001) |             - |
| Bands_2       | `cuBLAS_Native_FP64`      | 13.775 ms (±0.000) |             - |
| Bands_4       | `cuBLAS_Native_FP64`      | 13.776 ms (±0.001) |             - |
| Bands_8       | `cuBLAS_Native_FP64`      | 13.776 ms (±0.000) |             - |
| K8192_Uniform | `cuBLAS_Native_FP64`      | 55.033 ms (±0.005) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Dynamic` |  2.094 ms (±0.001) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Dynamic` |  2.093 ms (±0.002) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Dynamic` |  2.092 ms (±0.001) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Dynamic` |  2.092 ms (±0.001) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Dynamic` |  1.608 ms (±0.001) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Dynamic` |  1.601 ms (±0.001) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Dynamic` |  7.861 ms (±0.006) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Fixed55` |  1.160 ms (±0.001) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Fixed55` |  1.160 ms (±0.001) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Fixed55` |  1.160 ms (±0.001) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Fixed55` |  1.161 ms (±0.001) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Fixed55` |  1.161 ms (±0.001) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Fixed55` |  1.151 ms (±0.001) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed55` |  4.281 ms (±0.005) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Fixed64` |  1.493 ms (±0.001) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Fixed64` |  1.493 ms (±0.001) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Fixed64` |  1.492 ms (±0.001) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Fixed64` |  1.492 ms (±0.001) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Fixed64` |  1.492 ms (±0.001) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Fixed64` |  1.482 ms (±0.001) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed64` |  5.546 ms (±0.008) |             - |
| Outlier_0.1%  | `uFP64`                   | 19.174 ms (±0.043) |             - |
| Outlier_1%    | `uFP64`                   | 19.230 ms (±0.037) |             - |
| Outlier_5%    | `uFP64`                   | 19.386 ms (±0.033) |             - |
| Bands_2       | `uFP64`                   | 28.144 ms (±0.084) |             - |
| Bands_4       | `uFP64`                   | 55.975 ms (±0.188) |             - |
| Bands_8       | `uFP64`                   | 69.869 ms (±0.233) |             - |
| K8192_Uniform | `uFP64`                   | 77.085 ms (±0.189) |             - |
| Outlier_0.1%  | `DualPipe_BitExact`       |  9.479 ms (±0.011) |             - |
| Outlier_1%    | `DualPipe_BitExact`       |  9.032 ms (±0.005) |             - |
| Outlier_5%    | `DualPipe_BitExact`       |  9.088 ms (±0.004) |             - |
| Bands_2       | `DualPipe_BitExact`       | 10.868 ms (±0.021) |             - |
| Bands_4       | `DualPipe_BitExact`       | 14.606 ms (±0.006) |             - |
| Bands_8       | `DualPipe_BitExact`       | 13.215 ms (±0.002) |             - |
| K8192_Uniform | `DualPipe_BitExact`       | 38.257 ms (±0.014) |             - |
| Outlier_0.1%  | `Exact_TC_uFP64`          |  1.854 ms (±0.005) |             0 |
| Outlier_1%    | `Exact_TC_uFP64`          |  5.125 ms (±0.016) |             0 |
| Outlier_5%    | `Exact_TC_uFP64`          | 16.226 ms (±0.045) |             0 |
| Bands_2       | `Exact_TC_uFP64`          |  2.661 ms (±0.012) |             0 |
| Bands_4       | `Exact_TC_uFP64`          |  4.736 ms (±0.005) |             0 |
| Bands_8       | `Exact_TC_uFP64`          |  8.799 ms (±0.008) |             0 |
| K8192_Uniform | `Exact_TC_uFP64`          |  5.579 ms (±0.075) |             0 |

### Synthetic 3-band IPM LP (from bench_ipm, median ± half-range over 3 runs)

| Backend                   | Status    | Iters | PrimalRes |         DGEMM ms |         Total ms |       Speedup |
| ------------------------- | --------- | ----: | --------: | ---------------: | ---------------: | ------------: |
| `cuBLAS_Native_FP64`      | CONVERGED |    24 |  9.33e-16 | 11410.72 (±0.56) | 11972.60 (±6.45) | 1.00x (±0.00) |
| `cuBLAS_FP64_Emu_Dynamic` | CONVERGED |    24 |  8.68e-16 |  7368.87 (±0.56) |  7925.14 (±0.82) | 1.51x (±0.00) |
| `cuBLAS_FP64_Emu_Fixed55` | STALLED   |    39 |  2.48e-01 |  1265.23 (±0.38) |  2203.46 (±0.20) |             - |
| `DualPipe_BitExact`       | CONVERGED |    24 |  9.33e-16 |  7737.03 (±3.48) |  8318.44 (±4.41) | 1.44x (±0.00) |
| `Exact_TC_uFP64`          | CONVERGED |    24 |  9.30e-16 |  1386.86 (±2.41) |  1953.89 (±4.29) | 6.13x (±0.01) |

### Scalar ops (Gop/s, from bench_ops, median ± half-range over 3 runs)

| Method                      |       `add` |      `mul` |       `fma` |      `div` |   `sqrt` |  `rsqrt` |
| --------------------------- | ----------: | ---------: | ----------: | ---------: | -------: | -------: |
| `Native_FP64`               |   588 (±25) |   590 (±1) |    588 (±1) |    79 (±0) |  79 (±0) | 122 (±0) |
| `DF64_48b`                  |  1973 (±20) | 4911 (±44) |           - |          - |        - |        - |
| `CCCL_fp32mp2_mid`          |  3481 (±16) | 4856 (±22) |   2532 (±7) | 2176 (±12) | 894 (±2) | 950 (±4) |
| `TF72_72b`                  |    902 (±9) |   772 (±1) |           - |          - |        - |        - |
| `uFP64_61b`                 |   1030 (±4) |  1873 (±5) |    670 (±4) |          - |        - |        - |
| `uFP64_DualPipe`            |   1380 (±4) |  2239 (±4) |   1089 (±7) |   484 (±3) |        - |        - |
| `uFP64_Exact`               |    813 (±5) |   937 (±4) |    488 (±3) |   353 (±4) | 507 (±1) | 661 (±2) |
| `uFP64_Exact_Native`        |    803 (±4) |   919 (±6) |    483 (±2) |   349 (±1) | 506 (±1) | 660 (±1) |
| `SoftFloat`                 |    368 (±1) |   432 (±2) |    228 (±0) |   187 (±0) | 243 (±1) |        - |
| `Mesa_float64`              |    303 (±0) |   364 (±2) |           - |          - | 127 (±0) |        - |
| `uFP64_Exact_DualPipe`      |   1191 (±2) | 1378 (±12) |    969 (±3) |   400 (±0) |        - |        - |
| `BFP64_58b`                 | 10361 (±48) | 2625 (±19) |           - |          - |        - |        - |
| `CCCL_fp64emu_mid`          |    545 (±1) |  1008 (±1) |           - |          - |        - |        - |
| `CCCL_fp64emu_high`         |    332 (±0) |   404 (±0) |           - |   181 (±1) | 188 (±0) |  92 (±0) |
| `CCCL_fp64emu_unp_mid`      |    677 (±1) |  1849 (±7) |           - |   196 (±1) | 214 (±1) | 108 (±0) |
| `CCCL_fp64emu_unp_high`     |    487 (±1) |   920 (±4) |           - |          - |        - |        - |
| `TF64_Anchored`             |           - | 1527 (±10) |           - |          - |        - |        - |
| `TF64_DualPipe`             |           - | 1890 (±14) |           - |          - |        - |        - |
| `BFP64_DualPipe`            |           - | 3166 (±10) |  2973 (±16) |          - |        - |        - |
| `DF64_Kouya26_48b`          |           - |          - |  2204 (±31) |          - |        - |        - |
| `DF64_Opt_48b`              |           - |          - |  2365 (±16) | 2139 (±24) |        - |        - |
| `DF64_Lazy_48b`             |           - |          - |   3718 (±6) |          - |        - |        - |
| `CCCL_fp32mp2_low`          |           - |          - |  2757 (±25) |          - |        - |        - |
| `TF72_Kouya26_72b`          |           - |          - |    520 (±7) |          - |        - |        - |
| `BFP64_SplitAcc_58b`        |           - |          - |  2677 (±13) |          - |        - |        - |
| `TC_FP64_MMA_S8`            |           - |          - |  5465 (±18) |          - |        - |        - |
| `Ozaki2_CRT_S8`             |           - |          - | 21724 (±16) |          - |        - |        - |
| `Ozaki2_DualPipe`           |           - |          - | 20119 (±34) |          - |        - |        - |
| `TriPipe_TC_BFP_Native`     |           - |          - |  3858 (±11) |          - |        - |        - |
| `CCCL_fp64emu_mid_mad`      |           - |          - |    272 (±0) |          - |        - |        - |
| `CCCL_fp64emu_high_fma`     |           - |          - |    174 (±0) |          - |        - |        - |
| `CCCL_fp64emu_unp_mid_mad`  |           - |          - |    483 (±2) |          - |        - |        - |
| `CCCL_fp64emu_unp_mid_fma`  |           - |          - |    247 (±1) |          - |        - |        - |
| `CCCL_fp64emu_unp_high_fma` |           - |          - |    247 (±1) |          - |        - |        - |
| `uFP64_Cubic_60b`           |           - |          - |           - |   448 (±1) | 706 (±1) | 699 (±2) |

### Transcendentals vs Native_FP64 (from bench_ops, median ± half-range over 3 runs)

| Domain | Method               | Ops |    Min Speedup |   Max Speedup |
| ------ | -------------------- | --: | -------------: | ------------: |
| Narrow | `uFP64_Exact`        |  54 |     1.17x (j1) | 10.34x (powi) |
| Narrow | `uFP64_Exact_Native` |  54 |     1.17x (j1) | 10.29x (powi) |
| Narrow | `uFP64_Fast`         |  54 |  0.71x (cospi) | 26.82x (powi) |
| Wide   | `uFP64_Exact`        |  54 |     1.11x (jn) |  9.88x (powi) |
| Wide   | `uFP64_Exact_Native` |  54 |     1.11x (jn) |  9.84x (powi) |
| Wide   | `uFP64_Fast`         |  54 | 0.26x (erfinv) | 24.69x (powi) |

### Transcendentals per-op (uFP64_Exact vs Native_FP64, median ± half-range over 3 runs)

| Domain | Op              |        Native_FP64 |        uFP64_Exact | Speedup |       SlowPath |
| ------ | --------------- | -----------------: | -----------------: | ------: | -------------: |
| Narrow | `log`           |  5.126 ms (±0.007) |  2.544 ms (±0.004) |   2.01x |  0.0008% (794) |
| Narrow | `log2`          |  5.464 ms (±0.007) |  2.658 ms (±0.010) |   2.06x |  0.0008% (770) |
| Narrow | `log10`         |  5.464 ms (±0.007) |  2.744 ms (±0.004) |   1.99x |  0.0007% (716) |
| Narrow | `log1p`         |  8.832 ms (±0.011) |  3.343 ms (±0.013) |   2.64x |  0.0008% (807) |
| Narrow | `exp`           |  2.705 ms (±0.003) |  1.806 ms (±0.008) |   1.50x |  0.0001% (105) |
| Narrow | `exp2`          |  2.872 ms (±0.004) |  1.913 ms (±0.003) |   1.50x |  0.0001% (100) |
| Narrow | `exp10`         |  3.040 ms (±0.004) |  1.884 ms (±0.003) |   1.61x |   0.0001% (55) |
| Narrow | `expm1`         |  3.331 ms (±0.004) |  2.058 ms (±0.005) |   1.62x |  0.0004% (391) |
| Narrow | `sin`           |  3.097 ms (±0.004) |  2.027 ms (±0.001) |   1.53x |  0.0001% (140) |
| Narrow | `cos`           |  3.091 ms (±0.003) |  1.813 ms (±0.002) |   1.70x |  0.0001% (108) |
| Narrow | `tan`           |  4.339 ms (±0.005) |  2.420 ms (±0.003) |   1.79x |  0.0002% (194) |
| Narrow | `sincos`        |  4.172 ms (±0.006) |  2.682 ms (±0.002) |   1.56x |  0.0002% (248) |
| Narrow | `sinpi`         |  3.102 ms (±0.005) |  1.895 ms (±0.003) |   1.64x |  0.0002% (181) |
| Narrow | `cospi`         |  2.800 ms (±0.004) |  2.214 ms (±0.004) |   1.26x |  0.0002% (192) |
| Narrow | `sincospi`      |  4.490 ms (±0.006) |  2.889 ms (±0.006) |   1.55x | 0.0012% (1174) |
| Narrow | `atan`          |  4.185 ms (±0.006) |  2.376 ms (±0.009) |   1.76x |  0.0004% (394) |
| Narrow | `atan2`         |  6.282 ms (±0.009) |  2.574 ms (±0.009) |   2.44x |  0.0004% (374) |
| Narrow | `asin`          |  7.092 ms (±0.010) |  4.962 ms (±0.007) |   1.43x |    0.0000% (9) |
| Narrow | `acos`          |  7.225 ms (±0.010) |  4.517 ms (±0.002) |   1.60x |   0.0000% (22) |
| Narrow | `pow`           | 14.164 ms (±0.019) |  6.564 ms (±0.007) |   2.16x | 0.0062% (6198) |
| Narrow | `powi`          | 14.164 ms (±0.020) |  1.370 ms (±0.002) |  10.34x |   0.0000% (50) |
| Narrow | `cbrt`          |  2.580 ms (±0.004) |  1.305 ms (±0.003) |   1.98x |    0.0000% (0) |
| Narrow | `rcbrt`         |  2.757 ms (±0.004) |  1.491 ms (±0.001) |   1.85x |    0.0000% (0) |
| Narrow | `hypot`         |  2.492 ms (±0.004) |  1.251 ms (±0.004) |   1.99x |    0.0000% (0) |
| Narrow | `rhypot`        |  1.976 ms (±0.003) |  1.392 ms (±0.004) |   1.42x |    0.0000% (0) |
| Narrow | `norm3d`        |  3.663 ms (±0.005) |  1.396 ms (±0.006) |   2.62x |    0.0000% (0) |
| Narrow | `norm4d`        |  4.499 ms (±0.006) |  1.607 ms (±0.006) |   2.80x |    0.0000% (0) |
| Narrow | `rnorm3d`       |  3.677 ms (±0.006) |  1.543 ms (±0.004) |   2.38x |    0.0000% (0) |
| Narrow | `rnorm4d`       |  4.515 ms (±0.007) |  1.785 ms (±0.005) |   2.53x |    0.0000% (0) |
| Narrow | `norm`          |  5.809 ms (±0.008) |  1.659 ms (±0.006) |   3.50x |    0.0000% (0) |
| Narrow | `rnorm`         |  5.471 ms (±0.008) |  1.868 ms (±0.008) |   2.93x |    0.0000% (0) |
| Narrow | `sinh`          |  1.662 ms (±0.002) |  1.306 ms (±0.005) |   1.27x |  0.0002% (181) |
| Narrow | `cosh`          |  3.647 ms (±0.006) |  2.296 ms (±0.002) |   1.59x |   0.0001% (90) |
| Narrow | `tanh`          |  6.268 ms (±0.009) |  2.726 ms (±0.005) |   2.30x |  0.0002% (202) |
| Narrow | `asinh`         | 10.911 ms (±0.016) |  4.135 ms (±0.011) |   2.64x |  0.0002% (193) |
| Narrow | `acosh`         |  7.024 ms (±0.010) |  4.748 ms (±0.014) |   1.48x |  0.0002% (189) |
| Narrow | `atanh`         |  7.022 ms (±0.010) |  4.619 ms (±0.018) |   1.52x |  0.0008% (757) |
| Narrow | `erf`           |  7.628 ms (±0.010) |  2.903 ms (±0.008) |   2.63x |  0.0002% (189) |
| Narrow | `erfc`          | 10.359 ms (±0.014) |  3.101 ms (±0.006) |   3.34x | 0.0015% (1515) |
| Narrow | `erfcx`         |  6.881 ms (±0.010) |  2.465 ms (±0.004) |   2.79x |   0.0000% (40) |
| Narrow | `erfinv`        |  8.285 ms (±0.011) |  3.913 ms (±0.006) |   2.12x |    0.0000% (4) |
| Narrow | `erfcinv`       |  8.778 ms (±0.012) |  3.545 ms (±0.008) |   2.48x |    0.0000% (3) |
| Narrow | `normcdf`       | 12.202 ms (±0.000) |  3.298 ms (±0.012) |   3.70x |  0.0002% (181) |
| Narrow | `normcdfinv`    |  9.458 ms (±0.000) |  3.784 ms (±0.008) |   2.50x |    0.0000% (9) |
| Narrow | `lgamma`        | 11.665 ms (±0.000) |  8.176 ms (±0.020) |   1.43x |  0.0001% (110) |
| Narrow | `tgamma`        |  5.412 ms (±0.000) |  4.294 ms (±0.005) |   1.26x |   0.0001% (74) |
| Narrow | `cyl_bessel_i0` |  3.366 ms (±0.000) |  2.215 ms (±0.006) |   1.52x |    0.0000% (6) |
| Narrow | `cyl_bessel_i1` |  3.507 ms (±0.000) |  2.516 ms (±0.004) |   1.39x |    0.0000% (8) |
| Narrow | `j0`            |  3.698 ms (±0.000) |  2.896 ms (±0.002) |   1.28x |   0.0000% (26) |
| Narrow | `j1`            |  3.697 ms (±0.000) |  3.166 ms (±0.012) |   1.17x |   0.0001% (78) |
| Narrow | `y0`            | 11.466 ms (±0.000) |  4.083 ms (±0.013) |   2.81x |  0.0001% (115) |
| Narrow | `y1`            | 12.245 ms (±0.000) |  4.216 ms (±0.019) |   2.90x |  0.0002% (207) |
| Narrow | `jn`            | 48.498 ms (±0.001) | 24.849 ms (±0.110) |   1.95x |   0.0000% (13) |
| Narrow | `yn`            | 27.260 ms (±0.001) | 15.217 ms (±0.006) |   1.79x |   0.0001% (55) |
| Wide   | `log`           |  5.279 ms (±0.000) |  3.357 ms (±0.015) |   1.57x |  0.0008% (804) |
| Wide   | `log2`          |  5.618 ms (±0.000) |  3.525 ms (±0.015) |   1.59x |  0.0006% (648) |
| Wide   | `log10`         |  5.618 ms (±0.000) |  3.636 ms (±0.018) |   1.55x | 0.0010% (1020) |
| Wide   | `log1p`         |  9.006 ms (±0.000) |  5.721 ms (±0.006) |   1.57x |  0.0006% (588) |
| Wide   | `exp`           |  2.872 ms (±0.000) |  1.962 ms (±0.008) |   1.46x |   0.0000% (36) |
| Wide   | `exp2`          |  3.038 ms (±0.000) |  2.116 ms (±0.009) |   1.44x |   0.0001% (84) |
| Wide   | `exp10`         |  3.206 ms (±0.000) |  2.066 ms (±0.005) |   1.55x |   0.0000% (24) |
| Wide   | `expm1`         |  3.842 ms (±0.000) |  2.483 ms (±0.003) |   1.55x |  0.0003% (288) |
| Wide   | `sin`           |  3.301 ms (±0.001) |  2.371 ms (±0.003) |   1.39x | 0.0021% (2124) |
| Wide   | `cos`           |  3.302 ms (±0.000) |  2.299 ms (±0.010) |   1.44x | 0.0021% (2100) |
| Wide   | `tan`           |  5.764 ms (±0.000) |  2.949 ms (±0.014) |   1.95x | 0.0035% (3516) |
| Wide   | `sincos`        |  4.348 ms (±0.000) |  3.286 ms (±0.015) |   1.32x | 0.0042% (4224) |
| Wide   | `sinpi`         |  3.270 ms (±0.000) |  2.245 ms (±0.010) |   1.46x |  0.0002% (156) |
| Wide   | `cospi`         |  2.975 ms (±0.000) |  2.270 ms (±0.010) |   1.31x |  0.0002% (180) |
| Wide   | `sincospi`      |  4.665 ms (±0.000) |  3.114 ms (±0.010) |   1.50x | 0.0012% (1224) |
| Wide   | `atan`          |  4.992 ms (±0.000) |  2.720 ms (±0.006) |   1.84x |  0.0002% (240) |
| Wide   | `atan2`         |  6.463 ms (±0.000) |  2.884 ms (±0.009) |   2.24x |  0.0003% (336) |
| Wide   | `asin`          |  7.279 ms (±0.001) |  5.223 ms (±0.020) |   1.39x |   0.0000% (24) |
| Wide   | `acos`          |  7.779 ms (±0.001) |  5.650 ms (±0.013) |   1.38x |   0.0000% (24) |
| Wide   | `pow`           | 14.347 ms (±0.000) |  8.441 ms (±0.013) |   1.70x | 0.0063% (6348) |
| Wide   | `powi`          | 14.519 ms (±0.000) |  1.469 ms (±0.002) |   9.88x |   0.0001% (72) |
| Wide   | `cbrt`          |  2.765 ms (±0.004) |  1.349 ms (±0.001) |   2.05x |    0.0000% (0) |
| Wide   | `rcbrt`         |  2.942 ms (±0.004) |  1.545 ms (±0.000) |   1.90x |    0.0000% (0) |
| Wide   | `hypot`         |  2.668 ms (±0.003) |  1.362 ms (±0.003) |   1.96x |    0.0000% (0) |
| Wide   | `rhypot`        |  2.158 ms (±0.003) |  1.577 ms (±0.004) |   1.37x |    0.0000% (0) |
| Wide   | `norm3d`        |  3.843 ms (±0.006) |  1.575 ms (±0.004) |   2.44x |    0.0000% (0) |
| Wide   | `norm4d`        |  4.679 ms (±0.006) |  1.793 ms (±0.008) |   2.61x |    0.0000% (0) |
| Wide   | `rnorm3d`       |  3.857 ms (±0.005) |  1.746 ms (±0.008) |   2.21x |    0.0000% (0) |
| Wide   | `rnorm4d`       |  4.694 ms (±0.007) |  1.997 ms (±0.006) |   2.35x |    0.0000% (0) |
| Wide   | `norm`          |  5.981 ms (±0.009) |  2.267 ms (±0.008) |   2.64x |    0.0000% (0) |
| Wide   | `rnorm`         |  5.642 ms (±0.008) |  2.475 ms (±0.008) |   2.28x |    0.0000% (0) |
| Wide   | `sinh`          |  6.723 ms (±0.010) |  3.498 ms (±0.002) |   1.92x |  0.0001% (132) |
| Wide   | `cosh`          |  3.825 ms (±0.005) |  2.659 ms (±0.005) |   1.44x |   0.0001% (72) |
| Wide   | `tanh`          |  6.457 ms (±0.009) |  3.281 ms (±0.013) |   1.97x |  0.0001% (132) |
| Wide   | `asinh`         | 11.103 ms (±0.016) |  4.629 ms (±0.006) |   2.40x |   0.0001% (84) |
| Wide   | `acosh`         | 10.757 ms (±0.015) |  5.151 ms (±0.002) |   2.09x |  0.0002% (156) |
| Wide   | `atanh`         |  7.207 ms (±0.010) |  4.153 ms (±0.003) |   1.74x |  0.0007% (720) |
| Wide   | `erf`           |  7.808 ms (±0.011) |  5.936 ms (±0.007) |   1.32x |  0.0006% (576) |
| Wide   | `erfc`          | 10.541 ms (±0.014) |  6.560 ms (±0.026) |   1.61x | 0.0016% (1620) |
| Wide   | `erfcx`         | 12.660 ms (±0.018) |  9.445 ms (±0.006) |   1.34x |  0.0001% (132) |
| Wide   | `erfinv`        |  8.465 ms (±0.012) |  7.082 ms (±0.009) |   1.20x |   0.0000% (12) |
| Wide   | `erfcinv`       |  8.959 ms (±0.013) |  6.097 ms (±0.020) |   1.47x |    0.0000% (0) |
| Wide   | `normcdf`       | 12.383 ms (±0.017) |  7.576 ms (±0.013) |   1.63x |  0.0005% (504) |
| Wide   | `normcdfinv`    |  9.638 ms (±0.013) |  7.519 ms (±0.006) |   1.28x |   0.0000% (12) |
| Wide   | `lgamma`        | 28.252 ms (±0.039) | 19.305 ms (±0.009) |   1.46x |  0.0002% (156) |
| Wide   | `tgamma`        | 48.001 ms (±0.073) | 23.429 ms (±0.001) |   2.05x |  0.0002% (228) |
| Wide   | `cyl_bessel_i0` | 10.865 ms (±0.015) |  8.071 ms (±0.000) |   1.35x |   0.0000% (12) |
| Wide   | `cyl_bessel_i1` | 11.005 ms (±0.015) |  8.250 ms (±0.000) |   1.33x |    0.0000% (0) |
| Wide   | `j0`            | 16.914 ms (±0.033) | 10.207 ms (±0.003) |   1.66x |  0.0005% (504) |
| Wide   | `j1`            | 17.090 ms (±0.029) | 10.633 ms (±0.010) |   1.61x | 0.0011% (1116) |
| Wide   | `y0`            | 23.118 ms (±0.058) | 13.718 ms (±0.003) |   1.69x | 0.0023% (2292) |
| Wide   | `y1`            | 26.194 ms (±0.063) | 11.898 ms (±0.002) |   2.20x |  0.0006% (576) |
| Wide   | `jn`            | 77.756 ms (±0.110) | 69.968 ms (±0.011) |   1.11x |  0.0006% (600) |
| Wide   | `yn`            | 52.969 ms (±0.131) | 35.338 ms (±0.008) |   1.50x |  0.0003% (276) |

### miniMD (from bench_minimd, median ± half-range over 3 runs)

| Workload | Method                |           GPU Time | Pos RMSD | Bit-Exact |
| -------- | --------------------- | -----------------: | -------: | --------- |
| LJ_32k   | Native_FP64           | 19.389 ms (±0.039) | 0.00e+00 | yes       |
| EAM_32k  | Native_FP64           | 32.904 ms (±0.062) | 0.00e+00 | yes       |
| LJ_32k   | uFP64                 | 13.643 ms (±0.006) | 0.00e+00 | yes       |
| EAM_32k  | uFP64                 | 24.927 ms (±0.008) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_native          | 13.556 ms (±0.007) | 0.00e+00 | yes       |
| EAM_32k  | uFP64_native          | 24.809 ms (±0.005) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_DualPipe        | 11.577 ms (±0.117) | 0.00e+00 | yes       |
| EAM_32k  | uFP64_DualPipe        | 21.838 ms (±0.032) | 0.00e+00 | yes       |
| LJ_32k   | SoftFloat             | 38.095 ms (±0.096) | 0.00e+00 | yes       |
| EAM_32k  | SoftFloat             | 66.606 ms (±0.168) | 0.00e+00 | yes       |
| LJ_32k   | SoftFloat_Inline      | 45.619 ms (±0.067) | 0.00e+00 | yes       |
| EAM_32k  | SoftFloat_Inline      | 83.295 ms (±0.157) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_fast            | 17.248 ms (±0.029) | 1.20e-14 | no        |
| EAM_32k  | uFP64_fast            | 31.239 ms (±0.037) | 7.24e-15 | no        |
| LJ_32k   | DF64_48b              | 12.136 ms (±0.000) | 7.80e-13 | no        |
| EAM_32k  | DF64_48b              | 35.128 ms (±0.001) | 8.04e-13 | no        |
| LJ_32k   | CCCL_fp32mp2_mid      |  4.941 ms (±0.015) | 7.88e-13 | no        |
| EAM_32k  | CCCL_fp32mp2_mid      | 10.010 ms (±0.011) | 8.13e-13 | no        |
| LJ_32k   | CCCL_fp64emu_high     | 31.313 ms (±0.077) | 0.00e+00 | yes       |
| EAM_32k  | CCCL_fp64emu_high     | 61.195 ms (±0.041) | 0.00e+00 | yes       |
| LJ_32k   | CCCL_fp64emu_unp_mid  | 21.428 ms (±0.008) | 9.26e-15 | no        |
| EAM_32k  | CCCL_fp64emu_unp_mid  | 45.565 ms (±0.026) | 2.35e-15 | no        |
| LJ_32k   | CCCL_fp64emu_unp_high | 23.684 ms (±0.052) | 9.27e-15 | no        |
| EAM_32k  | CCCL_fp64emu_unp_high | 48.150 ms (±0.015) | 2.35e-15 | no        |

### NPB EP (from bench_npb_ep, median ± half-range over 3 runs)

| Class | Method                  |            GPU Time | Sum Err | Bit-Exact |
| ----- | ----------------------- | ------------------: | ------: | --------- |
| B     | Native_FP64_libm        | 100.950 ms (±0.260) | 4.5e-13 | no        |
| B     | Native_FP64             |  95.771 ms (±0.247) | 4.5e-13 | yes       |
| B     | uFP64                   |  53.796 ms (±0.134) | 4.5e-13 | yes       |
| B     | uFP64_native            |  53.881 ms (±0.049) | 4.5e-13 | yes       |
| B     | uFP64_DualPipe          |  42.650 ms (±0.101) | 4.5e-13 | yes       |
| B     | SoftFloat               | 176.053 ms (±0.361) | 4.5e-13 | yes       |
| B     | SoftFloat_Inline        | 183.981 ms (±0.288) | 4.5e-13 | yes       |
| B     | uFP64_fast              |  48.327 ms (±0.238) | 7.1e-13 | no        |
| B     | DF64_48b                |  10.789 ms (±0.042) | 4.8e-13 | no        |
| B     | DF64_48b_fdlibm         |  14.023 ms (±0.024) | 5.2e-13 | no        |
| B     | CCCL_fp32mp2_mid        |   8.247 ms (±0.022) | 4.8e-13 | no        |
| B     | CCCL_fp32mp2_mid_fdlibm |  12.889 ms (±0.009) | 5.0e-13 | no        |
| B     | CCCL_fp64emu_high       | 143.062 ms (±0.214) | 4.5e-13 | yes       |
| B     | CCCL_fp64emu_unp_mid    |  61.979 ms (±0.062) | 5.5e-13 | no        |
| B     | CCCL_fp64emu_unp_high   |  96.718 ms (±0.277) | 4.6e-13 | no        |

### Burrau ODE (from bench_chaotic_ode, median ± half-range over 3 runs)

| Method                |             GPU Time | Bit-Exact |
| --------------------- | -------------------: | --------- |
| Native_FP64           |  307.075 ms (±0.049) | yes       |
| uFP64                 |  256.951 ms (±0.347) | yes       |
| uFP64_native          |  257.492 ms (±0.297) | yes       |
| uFP64_DualPipe        |  157.040 ms (±0.382) | yes       |
| SoftFloat             | 1090.000 ms (±1.000) | yes       |
| SoftFloat_Inline      | 1041.000 ms (±0.500) | yes       |
| uFP64_fast            |  215.176 ms (±0.213) | no        |
| DF64_48b              |   56.220 ms (±0.114) | no        |
| CCCL_fp32mp2_mid      |   55.116 ms (±0.175) | no        |
| CCCL_fp64emu_high     |  786.695 ms (±0.177) | yes       |
| CCCL_fp64emu_unp_mid  |  496.653 ms (±0.089) | no        |
| CCCL_fp64emu_unp_high |  523.185 ms (±0.210) | no        |

### Stiff ODE (from bench_stiff_ode, median ± half-range over 3 runs)

| Problem   | Cells | Method                |            GPU Time | Max Tol Err |           Native Share | Bit-Exact |
| --------- | ----: | --------------------- | ------------------: | ----------: | ---------------------: | --------- |
| E5        | 16384 | Native_FP64           |  32.797 ms (±0.050) |    0.00e+00 |                   100% | yes       |
| Robertson | 16384 | Native_FP64           |  12.416 ms (±0.026) |    0.00e+00 |                   100% | yes       |
| E5        | 65536 | Native_FP64           | 129.893 ms (±0.252) |    0.00e+00 |                   100% | yes       |
| Robertson | 65536 | Native_FP64           |  49.072 ms (±0.084) |    0.00e+00 |                   100% | yes       |
| E5        | 16384 | uFP64                 |  60.112 ms (±0.124) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | uFP64                 |  22.459 ms (±0.035) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | uFP64                 | 130.038 ms (±0.079) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | uFP64                 |  46.435 ms (±0.012) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | uFP64_native          |  60.306 ms (±0.064) |    0.00e+00 |               fallback | yes       |
| Robertson | 16384 | uFP64_native          |  22.111 ms (±0.011) |    0.00e+00 |               fallback | yes       |
| E5        | 65536 | uFP64_native          | 130.280 ms (±0.031) |    0.00e+00 |               fallback | yes       |
| Robertson | 65536 | uFP64_native          |  46.100 ms (±0.011) |    0.00e+00 |               fallback | yes       |
| E5        | 16384 | uFP64_DualPipe        |  32.796 ms (±0.004) |    0.00e+00 |     100% (native-only) | yes       |
| Robertson | 16384 | uFP64_DualPipe        |  12.396 ms (±0.026) |    0.00e+00 |     100% (native-only) | yes       |
| E5        | 65536 | uFP64_DualPipe        | 100.365 ms (±0.083) |    0.00e+00 |                  75.0% | yes       |
| Robertson | 65536 | uFP64_DualPipe        |  25.398 ms (±0.004) |    0.00e+00 | 33.3% (1:2 warp split) | yes       |
| E5        | 16384 | SoftFloat             | 163.932 ms (±0.425) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | SoftFloat             |  59.944 ms (±0.109) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | SoftFloat             | 366.851 ms (±0.148) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | SoftFloat             |  91.970 ms (±0.025) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | SoftFloat_Inline      | 304.170 ms (±0.103) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | SoftFloat_Inline      | 105.673 ms (±0.139) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | SoftFloat_Inline      | 613.255 ms (±1.428) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | SoftFloat_Inline      | 209.067 ms (±0.559) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | uFP64_fast            |  48.249 ms (±0.064) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | uFP64_fast            |  13.836 ms (±0.015) |    3.48e-03 |                     0% | no        |
| E5        | 65536 | uFP64_fast            | 105.595 ms (±0.161) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | uFP64_fast            |  32.617 ms (±0.035) |    3.48e-03 |                     0% | no        |
| E5        | 16384 | DF64_48b              |  10.930 ms (±0.013) |    4.33e+06 |                     0% | no        |
| Robertson | 16384 | DF64_48b              |   4.695 ms (±0.006) |    3.68e-03 |                     0% | no        |
| E5        | 65536 | DF64_48b              |  29.436 ms (±0.034) |    5.11e+06 |                     0% | no        |
| Robertson | 65536 | DF64_48b              |  10.474 ms (±0.008) |    3.92e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp32mp2_mid      |   8.174 ms (±0.015) |    5.79e+06 |                     0% | no        |
| Robertson | 16384 | CCCL_fp32mp2_mid      |   3.580 ms (±0.000) |    3.77e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp32mp2_mid      |  22.231 ms (±0.016) |    6.37e+06 |                     0% | no        |
| Robertson | 65536 | CCCL_fp32mp2_mid      |   7.864 ms (±0.010) |    4.56e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp64emu_high     | 130.618 ms (±0.058) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | CCCL_fp64emu_high     |  49.260 ms (±0.009) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | CCCL_fp64emu_high     | 304.527 ms (±0.254) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | CCCL_fp64emu_high     | 113.004 ms (±0.156) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | CCCL_fp64emu_unp_mid  |  59.589 ms (±0.159) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | CCCL_fp64emu_unp_mid  |  20.735 ms (±0.068) |    3.48e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp64emu_unp_mid  | 177.876 ms (±0.239) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | CCCL_fp64emu_unp_mid  |  43.215 ms (±0.051) |    3.48e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp64emu_unp_high |  69.316 ms (±0.044) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | CCCL_fp64emu_unp_high |  24.930 ms (±0.033) |    3.48e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp64emu_unp_high | 219.501 ms (±0.068) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | CCCL_fp64emu_unp_high |  56.717 ms (±0.043) |    3.48e-03 |                     0% | no        |

### orient2d (from bench_orient2d, median ± half-range over 3 runs)

| Input             | TwoSum | Method                  |          GPU Time | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------------- | ----------------: | ----------: | ------- |
| NearCollinear     | inline | `Native_FP64`           | 779.46 us (±0.62) |           0 | PASS    |
| WideNearCollinear | inline | `Native_FP64`           | 779.18 us (±0.54) |           0 | PASS    |
| NearCollinear     | call   | `Native_FP64`           | 800.96 us (±1.33) |           0 | PASS    |
| WideNearCollinear | call   | `Native_FP64`           | 800.82 us (±1.37) |           0 | PASS    |
| NearCollinear     | inline | `uFP64`                 | 955.81 us (±0.45) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64`                 | 949.63 us (±0.41) |           0 | PASS    |
| NearCollinear     | call   | `uFP64`                 | 893.66 us (±5.60) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64`                 | 887.12 us (±5.27) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_native`          | 901.73 us (±0.83) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_native`          | 899.76 us (±0.59) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_native`          | 875.01 us (±4.48) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_native`          | 877.80 us (±0.30) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_DualPipe`        | 796.06 us (±1.50) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_DualPipe`        | 791.74 us (±1.56) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_DualPipe`        | 701.53 us (±1.10) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_DualPipe`        | 698.65 us (±3.22) |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat`             | 1.370 ms (±0.001) |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat`             | 1.096 ms (±0.001) |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat`             | 1.358 ms (±0.002) |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat`             | 1.086 ms (±0.001) |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat_Inline`      | 3.227 ms (±0.000) |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat_Inline`      | 2.947 ms (±0.002) |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat_Inline`      | 1.338 ms (±0.000) |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat_Inline`      | 1.039 ms (±0.000) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_fast`            | 908.19 us (±0.65) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_fast`            | 921.86 us (±0.81) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_fast`            | 940.16 us (±5.10) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_fast`            | 948.83 us (±4.23) |           0 | PASS    |
| NearCollinear     | inline | `DF64_48b`              | 225.73 us (±0.16) |      581475 | FAIL    |
| WideNearCollinear | inline | `DF64_48b`              | 223.95 us (±0.02) |      931956 | FAIL    |
| NearCollinear     | call   | `DF64_48b`              | 558.83 us (±1.95) |      581475 | FAIL    |
| WideNearCollinear | call   | `DF64_48b`              | 559.00 us (±2.16) |      931956 | FAIL    |
| NearCollinear     | inline | `TF72_72b`              | 558.37 us (±1.09) |       99926 | FAIL    |
| WideNearCollinear | inline | `TF72_72b`              | 558.12 us (±0.89) |      931956 | FAIL    |
| NearCollinear     | call   | `TF72_72b`              | 808.56 us (±3.09) |       99926 | FAIL    |
| WideNearCollinear | call   | `TF72_72b`              | 808.45 us (±3.02) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_mid`      | 135.83 us (±0.27) |      609265 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_mid`      | 133.57 us (±0.21) |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_mid`      | 550.64 us (±2.75) |      609265 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_mid`      | 550.81 us (±2.77) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_high`     | 232.25 us (±1.21) |      636353 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_high`     | 237.09 us (±1.69) |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_high`     | 558.37 us (±2.90) |      636353 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_high`     | 558.27 us (±2.79) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_mid`      | 871.03 us (±0.56) |         408 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_mid`      | 872.83 us (±0.55) |         442 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_mid`      | 913.97 us (±2.02) |         408 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_mid`      | 911.00 us (±0.70) |         442 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_high`     | 1.688 ms (±0.036) |        2954 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_high`     | 1.790 ms (±0.044) |           0 | PASS    |
| NearCollinear     | call   | `CCCL_fp64emu_high`     | 1.530 ms (±0.002) |        2954 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_high`     | 1.635 ms (±0.002) |           0 | PASS    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_mid`  | 793.11 us (±0.37) |       34452 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_mid`  | 792.01 us (±0.74) |      204580 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_mid`  | 1.186 ms (±0.004) |       34452 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_mid`  | 1.186 ms (±0.004) |      204580 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_high` | 1.021 ms (±0.023) |      137569 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_high` | 1.021 ms (±0.023) |      425368 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_high` | 1.179 ms (±0.005) |      137569 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_high` | 1.180 ms (±0.004) |      425368 | FAIL    |
| NearCollinear     | inline | `FP32_Expansion`        | 605.16 us (±1.44) |           0 | PASS    |
| WideNearCollinear | inline | `FP32_Expansion`        | 1.595 ms (±0.000) |      931956 | FAIL    |
| NearCollinear     | inline | `Int128_Bounded`        |  80.51 us (±0.01) |           0 | PASS    |
| WideNearCollinear | inline | `Int128_Bounded`        |  80.51 us (±0.01) |      931956 | FAIL    |

### Workloads bench_poly15 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method                |          GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ------------------- | --------------------- | ----------------: | ----------: | -------------: | ------- |
| Uniform             | Native_FP64_Horner    | 959.94 us (±1.69) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Horner    | 957.99 us (±0.06) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_Horner    | 957.98 us (±0.01) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_Horner    | 957.92 us (±0.07) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | Native_FP64_PS        | 1.048 ms (±0.004) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_0.1% | Native_FP64_PS        | 1.043 ms (±0.002) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_1%   | Native_FP64_PS        | 1.043 ms (±0.001) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_5%   | Native_FP64_PS        | 1.043 ms (±0.002) |    7.06e-16 |       7.06e-16 | PASS    |
| Uniform             | uFP64_Horner          | 1.129 ms (±0.007) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_Horner          | 1.133 ms (±0.003) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_Horner          | 1.136 ms (±0.001) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_Horner          | 1.140 ms (±0.003) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | uFP64_Horner_DualPipe | 614.71 us (±4.73) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 615.61 us (±4.57) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_Horner_DualPipe | 617.75 us (±3.38) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_Horner_DualPipe | 619.93 us (±3.35) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | TF72_Kouya26_72b      | 1.135 ms (±0.009) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_0.1% | TF72_Kouya26_72b      | 1.134 ms (±0.005) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_1%   | TF72_Kouya26_72b      | 1.131 ms (±0.007) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_5%   | TF72_Kouya26_72b      | 1.138 ms (±0.007) |    1.09e-15 |       1.09e-15 | PASS    |
| Uniform             | DF64_Opt_48b          | 608.61 us (±5.47) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_0.1% | DF64_Opt_48b          | 604.89 us (±0.80) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_1%   | DF64_Opt_48b          | 604.81 us (±1.03) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_5%   | DF64_Opt_48b          | 604.61 us (±1.10) |    9.18e-15 |       9.18e-15 | PASS    |
| Uniform             | CCCL_fp32mp2_mid      | 298.24 us (±1.45) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid      | 299.23 us (±2.83) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_1%   | CCCL_fp32mp2_mid      | 298.90 us (±0.31) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_5%   | CCCL_fp32mp2_mid      | 298.86 us (±0.46) |    9.52e-15 |       9.52e-15 | PASS    |
| Uniform             | CCCL_fp64emu_unp_mid  | 1.272 ms (±0.005) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid  | 1.271 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid  | 1.271 ms (±0.001) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid  | 1.271 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform             | CCCL_fp64emu_unp_high | 3.030 ms (±0.002) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 3.031 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_high | 3.039 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_high | 3.053 ms (±0.000) |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform             | BFP64_Horner_58b      | 247.31 us (±0.40) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_0.1% | BFP64_Horner_58b      | 501.28 us (±1.32) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_1%   | BFP64_Horner_58b      | 1.077 ms (±0.001) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_5%   | BFP64_Horner_58b      | 1.467 ms (±0.002) |    7.25e-16 |       7.25e-16 | PASS    |
| Uniform             | BFP64_PS_58b          | 216.66 us (±0.63) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_PS_58b          | 476.01 us (±0.68) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_1%   | BFP64_PS_58b          | 1.064 ms (±0.001) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_5%   | BFP64_PS_58b          | 1.467 ms (±0.002) |    8.70e-16 |       8.70e-16 | PASS    |
| Uniform             | BFP64_DualPipe        | 196.48 us (±1.09) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe        | 443.63 us (±1.63) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe        | 955.57 us (±1.15) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe        | 1.288 ms (±0.000) |    8.70e-16 |       8.70e-16 | PASS    |
| Uniform             | TC_FP64_32lane        | 493.05 us (±2.12) |    1.06e-15 |       1.06e-15 | PASS    |

### Workloads bench_stencil27 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method                 |          GPU Time | Max Hybrid Err | Verdict |
| ------------------- | ---------------------- | ----------------: | -------------: | ------- |
| Smooth              | Native_FP64_ZStream    | 777.79 us (±0.57) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_ZStream    | 776.58 us (±0.19) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_ZStream    | 776.59 us (±0.88) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_ZStream    | 776.67 us (±0.22) |       0.00e+00 | PASS    |
| Smooth              | uFP64_ZStream          | 1.191 ms (±0.001) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_ZStream          | 1.193 ms (±0.000) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_ZStream          | 1.192 ms (±0.000) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_ZStream          | 1.188 ms (±0.001) |       0.00e+00 | PASS    |
| Smooth              | uFP64_ZStream_DualPipe | 720.46 us (±0.81) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 721.46 us (±1.03) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_ZStream_DualPipe | 721.54 us (±1.08) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_ZStream_DualPipe | 721.00 us (±0.89) |       0.00e+00 | PASS    |
| Smooth              | CCCL_fp64emu_unp_mid   | 1.122 ms (±0.004) |       3.89e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid   | 1.120 ms (±0.002) |       8.73e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid   | 1.120 ms (±0.002) |       9.52e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid   | 1.117 ms (±0.002) |       1.10e-15 | PASS    |
| Smooth              | BFP64_ZStream_58b      | 339.35 us (±0.28) |       1.67e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_ZStream_58b      | 1.702 ms (±0.013) |       1.67e-15 | PASS    |
| RandomOutliers_1%   | BFP64_ZStream_58b      | 1.802 ms (±0.020) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | BFP64_ZStream_58b      | 1.839 ms (±0.022) |       0.00e+00 | PASS    |
| Smooth              | BFP64_DualPipe         | 387.57 us (±0.54) |       1.67e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe         | 1.547 ms (±0.004) |       1.67e-15 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe         | 1.676 ms (±0.010) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe         | 1.659 ms (±0.004) |       0.00e+00 | PASS    |
| Smooth              | TC_FP64_ZStream        | 362.82 us (±0.43) |       9.09e-16 | PASS    |

### Workloads bench_nbody (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method               |           GPU Time | Max Rel Err | Verdict |
| ------------------- | -------------------- | -----------------: | ----------: | ------- |
| Uniform             | Native_FP64_Tiled    |  7.260 ms (±0.011) |    0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Tiled    |  7.243 ms (±0.008) |    0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_Tiled    |  7.243 ms (±0.009) |    0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_Tiled    |  7.243 ms (±0.019) |    0.00e+00 | PASS    |
| Uniform             | Native_FP64_Cubic    |  6.835 ms (±0.020) |    2.91e-11 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Cubic    |  6.833 ms (±0.009) |    2.31e-12 | PASS    |
| RandomOutliers_1%   | Native_FP64_Cubic    |  6.834 ms (±0.009) |    1.33e-11 | PASS    |
| RandomOutliers_5%   | Native_FP64_Cubic    |  6.834 ms (±0.009) |    9.50e-12 | PASS    |
| Uniform             | uFP64_SplitK         |  6.679 ms (±0.039) |    3.16e-11 | PASS    |
| RandomOutliers_0.1% | uFP64_SplitK         |  6.685 ms (±0.034) |    2.01e-12 | PASS    |
| RandomOutliers_1%   | uFP64_SplitK         |  6.693 ms (±0.033) |    1.39e-11 | PASS    |
| RandomOutliers_5%   | uFP64_SplitK         |  6.695 ms (±0.034) |    1.03e-11 | PASS    |
| Uniform             | DF64_Opt_48b_Tiled   |  1.708 ms (±0.004) |    7.21e-09 | FAIL    |
| RandomOutliers_0.1% | DF64_Opt_48b_Tiled   |  1.707 ms (±0.002) |    6.99e-09 | FAIL    |
| RandomOutliers_1%   | DF64_Opt_48b_Tiled   |  1.708 ms (±0.004) |    1.64e-08 | FAIL    |
| RandomOutliers_5%   | DF64_Opt_48b_Tiled   |  1.708 ms (±0.013) |    3.02e-08 | FAIL    |
| Uniform             | CCCL_fp32mp2_mid     |  1.488 ms (±0.016) |    5.56e-10 | FAIL    |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid     |  1.500 ms (±0.004) |    1.06e-10 | FAIL    |
| RandomOutliers_1%   | CCCL_fp32mp2_mid     |  1.499 ms (±0.004) |    9.66e-10 | FAIL    |
| RandomOutliers_5%   | CCCL_fp32mp2_mid     |  1.503 ms (±0.003) |    2.29e-10 | FAIL    |
| Uniform             | CCCL_fp64emu_unp_mid | 14.923 ms (±0.002) |    8.37e-12 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 14.917 ms (±0.000) |    1.84e-12 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid | 14.917 ms (±0.000) |    1.89e-11 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid | 14.917 ms (±0.021) |    1.64e-11 | PASS    |
| Uniform             | BFP64_Cubic_58b      |  1.392 ms (±0.010) |    3.95e-11 | PASS    |
| RandomOutliers_0.1% | BFP64_Cubic_58b      |  3.200 ms (±0.004) |    2.57e-12 | PASS    |
| RandomOutliers_1%   | BFP64_Cubic_58b      |  6.333 ms (±0.001) |    4.36e-12 | PASS    |
| RandomOutliers_5%   | BFP64_Cubic_58b      |  6.780 ms (±0.022) |    1.28e-11 | PASS    |
| Uniform             | BFP64_DualPipe       |  1.495 ms (±0.006) |    1.30e-11 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe       |  3.153 ms (±0.002) |    2.25e-12 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe       |  6.462 ms (±0.002) |    3.01e-11 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe       |  6.994 ms (±0.010) |    1.29e-11 | PASS    |

### Workloads bench_fir64 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method               |           GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ------------------- | -------------------- | -----------------: | ----------: | -------------: | ------- |
| Smooth              | Native_FP64          |  1.808 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64          |  1.801 ms (±0.004) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64          |  1.802 ms (±0.003) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64          |  1.802 ms (±0.004) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | uFP64                |  2.258 ms (±0.006) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64                |  2.272 ms (±0.007) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64                |  2.296 ms (±0.019) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64                |  2.408 ms (±0.011) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | uFP64_DualPipe       |  1.235 ms (±0.006) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_DualPipe       |  1.243 ms (±0.002) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_DualPipe       |  1.258 ms (±0.003) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_DualPipe       |  1.296 ms (±0.002) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | TF72_Kouya26_72b     | 23.976 ms (±0.013) |    5.11e-11 |       7.77e-16 | PASS    |
| RandomOutliers_0.1% | TF72_Kouya26_72b     | 23.848 ms (±0.000) |    5.11e-11 |       6.69e-14 | PASS    |
| Smooth              | CCCL_fp64emu_unp_mid |  2.508 ms (±0.008) |    5.10e-11 |       7.77e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |  2.506 ms (±0.018) |    5.10e-11 |       6.68e-14 | PASS    |
| Smooth              | BFP64_58b            |  436.57 us (±1.98) |    2.73e-09 |       1.11e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_58b            |  2.677 ms (±0.005) |    2.73e-09 |       1.11e-15 | PASS    |
| RandomOutliers_1%   | BFP64_58b            |  3.743 ms (±0.006) |    1.36e-13 |       5.55e-16 | PASS    |
| Smooth              | TC_FP64_MMA_S8       |  301.58 us (±0.16) |    4.08e-10 |       8.88e-16 | PASS    |
| Smooth              | Ozaki2_CRT_S8        |  314.20 us (±1.19) |    1.01e-10 |       8.88e-16 | PASS    |
| Smooth              | DualPipe_TC_Nat      |  304.85 us (±0.09) |    4.08e-10 |       8.88e-16 | PASS    |

### CCCL lib bench_cccl_lib_ops (from bench_cccl_lib, median ± half-range over 3 runs)

| Op    |          GPU Time |         Elem/s |
| ----- | ----------------: | -------------: |
| add   | 1.185 ms (±0.001) | 247.8 G (±0.1) |
| mul   | 1.043 ms (±0.000) | 281.5 G (±0.0) |
| fma   | 2.378 ms (±0.000) | 123.5 G (±0.0) |
| div   | 461.83 us (±0.03) | 158.9 G (±0.0) |
| sqrt  | 495.35 us (±0.26) | 148.2 G (±0.1) |
| rsqrt | 956.42 us (±0.83) |  76.7 G (±0.1) |

### CCCL lib bench_cccl_lib_minimd (from bench_cccl_lib, median ± half-range over 3 runs)

| Workload |           GPU Time |
| -------- | -----------------: |
| LJ_32k   | 42.091 ms (±0.003) |
| EAM_32k  | 76.003 ms (±0.012) |

### CCCL lib bench_cccl_lib_npb_ep (from bench_cccl_lib, median ± half-range over 3 runs)

| Class |            GPU Time |        Elem/s |
| ----- | ------------------: | ------------: |
| B     | 185.378 ms (±0.242) | 11.6 G (±0.0) |

### CCCL lib bench_cccl_lib_chaotic_ode (from bench_cccl_lib, median ± half-range over 3 runs)

|            GPU Time |
| ------------------: |
| 930.662 ms (±0.052) |

### CCCL lib bench_cccl_lib_stiff_ode (from bench_cccl_lib, median ± half-range over 3 runs)

| Problem   | Cells |            GPU Time |
| --------- | ----: | ------------------: |
| E5        | 16384 | 121.668 ms (±0.018) |
| Robertson | 16384 |  45.505 ms (±0.003) |
| E5        | 65536 | 308.973 ms (±0.168) |
| Robertson | 65536 | 109.821 ms (±0.146) |

### CCCL lib bench_cccl_lib_orient2d (from bench_cccl_lib, median ± half-range over 3 runs)

| Input             | TwoSum |          GPU Time |       Elem/s | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------: | -----------: | ----------: | ------- |
| Random            | inline | 1.812 ms (±0.001) | 0.6 G (±0.0) |           0 | PASS    |
| NearCollinear     | inline | 1.814 ms (±0.002) | 0.6 G (±0.0) |        2954 | FAIL    |
| WideNearCollinear | inline | 1.918 ms (±0.003) | 0.5 G (±0.0) |           0 | PASS    |
| Random            | call   | 2.179 ms (±0.010) | 0.5 G (±0.0) |           0 | PASS    |
| NearCollinear     | call   | 2.188 ms (±0.003) | 0.5 G (±0.0) |        2954 | FAIL    |
| WideNearCollinear | call   | 2.177 ms (±0.002) | 0.5 G (±0.0) |           0 | PASS    |

### Ablation ablation_minimd (from bench_ablation, median ± half-range over 3 runs)

| Workload | Method              |           GPU Time | vs uFP64 |       Exact | Bit-Exact |
| -------- | ------------------- | -----------------: | -------: | ----------: | --------- |
| LJ_32k   | `Native_FP64`       | 19.319 ms (±0.053) |    1.42x | 32000/32000 | yes       |
| EAM_32k  | `Native_FP64`       | 32.786 ms (±0.045) |    1.32x | 32000/32000 | yes       |
| LJ_32k   | `uFP64`             | 13.634 ms (±0.032) |    1.00x | 32000/32000 | yes       |
| EAM_32k  | `uFP64`             | 24.920 ms (±0.014) |    1.00x | 32000/32000 | yes       |
| LJ_32k   | `uFP64_Packed`      | 31.495 ms (±0.021) |    2.31x | 32000/32000 | yes       |
| EAM_32k  | `uFP64_Packed`      | 55.633 ms (±0.030) |    2.23x | 32000/32000 | yes       |
| LJ_32k   | `CCCL_fp64emu_high` | 31.296 ms (±0.019) |    2.30x | 32000/32000 | yes       |
| EAM_32k  | `CCCL_fp64emu_high` | 61.146 ms (±0.034) |    2.45x | 32000/32000 | yes       |
| LJ_32k   | `SoftFloat`         | 38.063 ms (±0.043) |    2.79x | 32000/32000 | yes       |
| EAM_32k  | `SoftFloat`         | 66.563 ms (±0.025) |    2.67x | 32000/32000 | yes       |

### Ablation ablation_burrau (from bench_ablation, median ± half-range over 3 runs)

| Method              |             GPU Time | vs uFP64 |       Exact | Bit-Exact |
| ------------------- | -------------------: | -------: | ----------: | --------- |
| `Native_FP64`       |  307.093 ms (±0.044) |    1.19x | 16384/16384 | yes       |
| `uFP64`             |  257.093 ms (±0.433) |    1.00x | 16384/16384 | yes       |
| `uFP64_Packed`      |  509.253 ms (±0.166) |    1.98x | 16384/16384 | yes       |
| `CCCL_fp64emu_high` |  786.645 ms (±0.099) |    3.06x | 16384/16384 | yes       |
| `SoftFloat_Inline`  | 1040.000 ms (±0.000) |    4.05x | 16384/16384 | yes       |

### Ablation ablation_npb_ep (from bench_ablation, median ± half-range over 3 runs)

| Method              |            GPU Time | vs uFP64 | Sum Err | Bit-Exact |
| ------------------- | ------------------: | -------: | ------: | --------- |
| `Native_FP64`       |  95.644 ms (±0.112) |    1.77x | 4.5e-13 | yes       |
| `uFP64`             |  54.045 ms (±0.166) |    1.00x | 4.5e-13 | yes       |
| `uFP64_Packed`      | 107.820 ms (±0.276) |    2.00x | 4.5e-13 | yes       |
| `CCCL_fp64emu_high` | 142.799 ms (±0.523) |    2.64x | 4.5e-13 | yes       |
| `SoftFloat`         | 176.175 ms (±0.269) |    3.26x | 4.5e-13 | yes       |

### Ablation ablation_stiff_ode (from bench_ablation, median ± half-range over 3 runs)

| Problem   | Method              |            GPU Time | vs uFP64 |       Exact | Bit-Exact |
| --------- | ------------------- | ------------------: | -------: | ----------: | --------- |
| Robertson | `Native_FP64`       |  49.276 ms (±0.040) |    1.06x | 65536/65536 | yes       |
| E5        | `Native_FP64`       | 130.391 ms (±0.166) |    1.00x | 65536/65536 | yes       |
| Robertson | `uFP64`             |  46.458 ms (±0.078) |    1.00x | 65536/65536 | yes       |
| E5        | `uFP64`             | 130.536 ms (±0.288) |    1.00x | 65536/65536 | yes       |
| Robertson | `uFP64_AoS`         |  45.575 ms (±0.079) |    0.98x | 65536/65536 | yes       |
| E5        | `uFP64_AoS`         | 176.884 ms (±0.045) |    1.36x | 65536/65536 | yes       |
| Robertson | `uFP64_Packed`      | 132.868 ms (±0.063) |    2.86x | 65536/65536 | yes       |
| E5        | `uFP64_Packed`      | 461.952 ms (±1.062) |    3.54x | 65536/65536 | yes       |
| Robertson | `CCCL_fp64emu_high` | 113.133 ms (±0.017) |    2.44x | 65536/65536 | yes       |
| E5        | `CCCL_fp64emu_high` | 304.625 ms (±0.190) |    2.33x | 65536/65536 | yes       |
| Robertson | `SoftFloat`         |  91.952 ms (±0.058) |    1.98x | 65536/65536 | yes       |
| E5        | `SoftFloat`         | 376.965 ms (±3.996) |    2.89x | 65536/65536 | yes       |

### Ablation ablation_orient2d (from bench_ablation, median ± half-range over 3 runs)

| Method              |          GPU Time | vs uFP64 | Wrong | Bit-Exact |
| ------------------- | ----------------: | -------: | ----: | --------- |
| `Native_FP64`       | 779.61 us (±0.26) |    0.82x |     0 | yes       |
| `uFP64`             | 953.77 us (±1.19) |    1.00x |     0 | yes       |
| `uFP64_Packed`      | 2.225 ms (±0.003) |    2.33x |     0 | yes       |
| `CCCL_fp64emu_high` | 1.688 ms (±0.001) |    1.77x |  2954 | no        |
| `SoftFloat`         | 1.366 ms (±0.003) |    1.43x |     0 | yes       |

### Ablation kernel resources (from ablation_resources.md)

| Workload                            | Policy              | Block | Regs | Stack (B) | Local (B) | SMEM (B) | CMEM[0] (B) | SASS Insn | FP64 Opc | Theo Occ (warps) |
| ----------------------------------- | ------------------- | ----: | ---: | --------: | --------: | -------: | ----------: | --------: | -------: | ---------------: |
| Burrau_Yoshida4                     | `uFP64`             |   128 |   92 |         0 |         0 |        0 |         376 |      8222 |        0 |      20/48 (42%) |
| Burrau_Yoshida4                     | `uFP64_Packed`      |   128 |  102 |         0 |         0 |        0 |         376 |     14247 |        0 |      16/48 (33%) |
| NPB_EP_B                            | `uFP64`             |   256 |   66 |         0 |         0 |        0 |         360 |      4975 |        0 |      24/48 (50%) |
| NPB_EP_B                            | `uFP64_Packed`      |   256 |   69 |         0 |         0 |        0 |         360 |      7943 |        0 |      24/48 (50%) |
| NPB_EP_B                            | `SoftFloat`         |   256 |   59 |         0 |         0 |        0 |         360 |      3036 |        0 |      32/48 (67%) |
| miniMD_k_build_neighbors[gs=0]      | `Native_FP64`       |    64 |   40 |         0 |         0 |        0 |         500 |       404 |       48 |     48/48 (100%) |
| miniMD_k_build_neighbors[gs=0]      | `uFP64`             |    64 |   87 |         0 |         0 |        0 |         500 |      3711 |        0 |      22/48 (46%) |
| miniMD_k_build_neighbors[gs=0]      | `uFP64_Packed`      |    64 |  107 |         0 |         0 |        0 |         500 |      5129 |        0 |      18/48 (38%) |
| miniMD_k_build_neighbors[gs=0]      | `CCCL_fp64emu_high` |    64 |   56 |         0 |         0 |        0 |         500 |      1709 |        0 |      36/48 (75%) |
| miniMD_k_build_neighbors[gs=0]      | `SoftFloat`         |    64 |   60 |         0 |         0 |        0 |         500 |      2441 |        0 |      32/48 (67%) |
| miniMD_k_build_neighbors[gs=1]      | `Native_FP64`       |    64 |   46 |         0 |         0 |        0 |         500 |       415 |       48 |      42/48 (88%) |
| miniMD_k_build_neighbors[gs=1]      | `uFP64`             |    64 |   90 |         0 |         0 |        0 |         500 |      3766 |        0 |      20/48 (42%) |
| miniMD_k_compute_bin_id             | `Native_FP64`       |   256 |   16 |         0 |         0 |        0 |         436 |        49 |        6 |     48/48 (100%) |
| miniMD_k_compute_bin_id             | `uFP64`             |   256 |   32 |         0 |         0 |        0 |         436 |       822 |        0 |     48/48 (100%) |
| miniMD_k_compute_bin_id             | `uFP64_Packed`      |   256 |   30 |         0 |         0 |        0 |         436 |      1125 |        0 |     48/48 (100%) |
| miniMD_k_compute_bin_id             | `CCCL_fp64emu_high` |   256 |   24 |         0 |         0 |        0 |         436 |       518 |        3 |     48/48 (100%) |
| miniMD_k_compute_bin_id             | `SoftFloat`         |   256 |   30 |         0 |         0 |        0 |         436 |       338 |        0 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `Native_FP64`       |   256 |   14 |         0 |         0 |        0 |         400 |        21 |        4 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `uFP64`             |   256 |   34 |         0 |         0 |        0 |         400 |      1929 |        0 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `uFP64_Packed`      |   256 |   31 |         0 |         0 |        0 |         400 |      2222 |        0 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `CCCL_fp64emu_high` |   256 |   32 |         0 |         0 |        0 |         400 |       737 |        0 |     48/48 (100%) |
| miniMD_k_compute_ke                 | `SoftFloat`         |   256 |   30 |         0 |         0 |        0 |         400 |       879 |        0 |     48/48 (100%) |
| miniMD_k_final_integrate            | `Native_FP64`       |   256 |   20 |         0 |         0 |        0 |         416 |        27 |        3 |     48/48 (100%) |
| miniMD_k_final_integrate            | `uFP64`             |   256 |   35 |         0 |         0 |        0 |         416 |      1804 |        0 |     48/48 (100%) |
| miniMD_k_final_integrate            | `uFP64_Packed`      |   256 |   36 |         0 |         0 |        0 |         416 |      1872 |        0 |     48/48 (100%) |
| miniMD_k_final_integrate            | `CCCL_fp64emu_high` |   256 |   32 |         0 |         0 |        0 |         416 |       836 |        0 |     48/48 (100%) |
| miniMD_k_final_integrate            | `SoftFloat`         |   256 |   34 |         0 |         0 |        0 |         416 |       675 |        0 |     48/48 (100%) |
| miniMD_k_force_eam_force[ev=0,gs=1] | `Native_FP64`       |    64 |   63 |         0 |         0 |        0 |         508 |       373 |       92 |      32/48 (67%) |
| miniMD_k_force_eam_force[ev=0,gs=1] | `uFP64`             |    64 |   80 |       104 |         0 |        0 |         508 |      7020 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=0]      | `Native_FP64`       |    64 |   63 |         0 |         0 |        0 |         508 |       362 |       92 |      32/48 (67%) |
| miniMD_k_force_eam_force[ev=0]      | `uFP64`             |    64 |   80 |        32 |         0 |        0 |         508 |      6997 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=0]      | `uFP64_Packed`      |    64 |   80 |       160 |         0 |        0 |         508 |     11283 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=0]      | `SoftFloat`         |    64 |   70 |         0 |         0 |        0 |         508 |      3228 |        0 |      28/48 (58%) |
| miniMD_k_force_eam_force[ev=1,gs=1] | `Native_FP64`       |    64 |   69 |         0 |         0 |        0 |         508 |       449 |      107 |      28/48 (58%) |
| miniMD_k_force_eam_force[ev=1,gs=1] | `uFP64`             |    64 |   80 |       128 |         0 |        0 |         508 |      7919 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=1]      | `Native_FP64`       |    64 |   64 |         0 |         0 |        0 |         508 |       442 |      107 |      32/48 (67%) |
| miniMD_k_force_eam_force[ev=1]      | `uFP64`             |    64 |   80 |        72 |         0 |        0 |         508 |      7937 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=1]      | `uFP64_Packed`      |    64 |   80 |       184 |         0 |        0 |         508 |     12884 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_force[ev=1]      | `SoftFloat`         |    64 |   72 |         0 |         0 |        0 |         508 |      3346 |        0 |      28/48 (58%) |
| miniMD_k_force_eam_rho[ev=0,gs=1]   | `Native_FP64`       |    64 |   37 |         0 |         0 |        0 |         504 |       471 |      119 |     48/48 (100%) |
| miniMD_k_force_eam_rho[ev=0,gs=1]   | `uFP64`             |    64 |   80 |        32 |         0 |        0 |         504 |      5306 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `Native_FP64`       |    64 |   35 |         0 |         0 |        0 |         504 |       461 |      119 |     48/48 (100%) |
| miniMD_k_force_eam_rho[ev=0]        | `uFP64`             |    64 |   80 |         0 |         0 |        0 |         504 |      5242 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `uFP64_Packed`      |    64 |   80 |         0 |         0 |        0 |         504 |      8099 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `CCCL_fp64emu_high` |    64 |   62 |         0 |         0 |        0 |         504 |      4417 |        2 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=0]        | `SoftFloat`         |    64 |   52 |         0 |         0 |        0 |         504 |      2711 |        0 |      36/48 (75%) |
| miniMD_k_force_eam_rho[ev=1,gs=1]   | `Native_FP64`       |    64 |   37 |         0 |         0 |        0 |         504 |       480 |      122 |     48/48 (100%) |
| miniMD_k_force_eam_rho[ev=1,gs=1]   | `uFP64`             |    64 |   80 |        32 |         0 |        0 |         504 |      5742 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `Native_FP64`       |    64 |   35 |         0 |         0 |        0 |         504 |       471 |      122 |     48/48 (100%) |
| miniMD_k_force_eam_rho[ev=1]        | `uFP64`             |    64 |   80 |         0 |         0 |        0 |         504 |      5671 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `uFP64_Packed`      |    64 |   80 |         0 |         0 |        0 |         504 |      8736 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `CCCL_fp64emu_high` |    64 |   62 |         0 |         0 |        0 |         504 |      5192 |        2 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=1]        | `SoftFloat`         |    64 |   54 |         0 |         0 |        0 |         504 |      2735 |        0 |      36/48 (75%) |
| miniMD_k_force_lj[ev=0,gs=1]        | `Native_FP64`       |    64 |   40 |         0 |         0 |        0 |         504 |       440 |      124 |     48/48 (100%) |
| miniMD_k_force_lj[ev=0,gs=1]        | `uFP64`             |    64 |   80 |        48 |         0 |        0 |         504 |      5709 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `Native_FP64`       |    64 |   38 |         0 |         0 |        0 |         504 |       436 |      124 |     48/48 (100%) |
| miniMD_k_force_lj[ev=0]             | `uFP64`             |    64 |   80 |         8 |         0 |        0 |         504 |      5706 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `uFP64_Packed`      |    64 |   80 |       104 |         0 |        0 |         504 |      8759 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `SoftFloat`         |    64 |   64 |         0 |         0 |        0 |         504 |      3055 |        0 |      32/48 (67%) |
| miniMD_k_force_lj[ev=1,gs=1]        | `Native_FP64`       |    64 |   48 |         0 |         0 |        0 |         504 |       543 |      149 |      42/48 (88%) |
| miniMD_k_force_lj[ev=1,gs=1]        | `uFP64`             |    64 |   80 |       112 |         0 |        0 |         504 |      6646 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `Native_FP64`       |    64 |   44 |         0 |         0 |        0 |         504 |       535 |      149 |      42/48 (88%) |
| miniMD_k_force_lj[ev=1]             | `uFP64`             |    64 |   80 |        48 |         0 |        0 |         504 |      6686 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `uFP64_Packed`      |    64 |   80 |       152 |         0 |        0 |         504 |     10695 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `SoftFloat`         |    64 |   62 |         0 |         0 |        0 |         504 |      2903 |        0 |      32/48 (67%) |
| miniMD_k_initial_integrate          | `Native_FP64`       |   256 |   40 |         0 |         0 |        0 |         480 |        68 |       18 |     48/48 (100%) |
| miniMD_k_initial_integrate          | `uFP64`             |   256 |   62 |         0 |         0 |        0 |         480 |      3788 |        0 |      32/48 (67%) |
| miniMD_k_initial_integrate          | `uFP64_Packed`      |   256 |   48 |         0 |         0 |        0 |         480 |      4776 |        0 |      40/48 (83%) |
| miniMD_k_initial_integrate          | `CCCL_fp64emu_high` |   256 |   48 |         0 |         0 |        0 |         480 |      2492 |        0 |      40/48 (83%) |
| miniMD_k_initial_integrate          | `SoftFloat`         |   256 |   48 |         0 |         0 |        0 |         480 |      1945 |        0 |      40/48 (83%) |
| orient2d_inline                     | `Native_FP64`       |   256 |   36 |         0 |         0 |        0 |         372 |       513 |      441 |     48/48 (100%) |
| orient2d_inline                     | `uFP64`             |   256 |   78 |         0 |         0 |        0 |         372 |     31686 |        0 |      24/48 (50%) |
| orient2d_inline                     | `uFP64_Packed`      |   256 |   78 |         0 |         0 |        0 |         372 |     75510 |        0 |      24/48 (50%) |
| orient2d_inline                     | `CCCL_fp64emu_high` |   256 |   99 |         0 |         0 |        0 |         372 |     43796 |        0 |      16/48 (33%) |
| orient2d_inline                     | `SoftFloat`         |   256 |   60 |         0 |         0 |        0 |         372 |      4764 |        0 |      32/48 (67%) |

### Sound Neural Network Verification (from bench_nn_verify, median ± half-range over 3 runs)

| Workload            | Method                |             GPU Time | vs GPUPoly | vs Rump | vs Unsound |           Verified | FalseVerif | SoundViol |     MeanGap |
| ------------------- | --------------------- | -------------------: | ---------: | ------: | ---------: | -----------------: | ---------: | --------: | ----------: |
| MSCN_2048d_BaB2048  | `Exact_TC_uFP64_Intv` |   40.311 ms (±0.071) |     18.76x |  14.72x |      9.87x | 2048/2048 (100.0%) |          0 |         0 |  0.00018941 |
| MSCN_2048d_DeepPoly | `Exact_TC_uFP64_Intv` |   69.666 ms (±0.143) |     14.37x |   9.94x |      6.73x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `Exact_TC_uFP64_Intv` |    4.418 ms (±0.053) |     13.16x |  17.28x |     11.00x |   512/512 (100.0%) |          0 |         0 |  5.5955e-15 |
| MSCN_2048d_BaB2048  | `GPUPoly_Scalar_FP64` |  756.139 ms (±0.169) |      1.00x |   0.78x |      0.53x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `GPUPoly_Scalar_FP64` | 1001.000 ms (±0.000) |      1.00x |   0.69x |      0.47x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `GPUPoly_Scalar_FP64` |   58.130 ms (±0.001) |      1.00x |   1.31x |      0.84x |       0/512 (0.0%) |          0 |         0 |    0.010805 |
| MSCN_2048d_BaB2048  | `Rump_cuBLAS_FP64`    |  593.463 ms (±0.925) |      1.27x |   1.00x |      0.67x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `Rump_cuBLAS_FP64`    |  692.277 ms (±0.022) |      1.45x |   1.00x |      0.68x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `Rump_cuBLAS_FP64`    |   76.348 ms (±0.003) |      0.76x |   1.00x |      0.64x |       0/512 (0.0%) |          0 |         0 |      3.5608 |
| MSCN_2048d_BaB2048  | `cuBLAS_FP64_Unsound` |  398.070 ms (±0.006) |      1.90x |   1.49x |      1.00x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `cuBLAS_FP64_Unsound` |  468.666 ms (±0.016) |      2.14x |   1.48x |      1.00x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `cuBLAS_FP64_Unsound` |   48.617 ms (±0.002) |      1.20x |   1.57x |      1.00x |    506/512 (98.8%) |        227 |       499 | -6.5727e-08 |
