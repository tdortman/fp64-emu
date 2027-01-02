### DGEMM (N = 4096, from bench_dgemm, median ± half-range over 3 runs)

| Method                    | Dist      |            GPU Time | ExactMatch |            ExactULP | ExactFrobErr | GradeARatio | KOrderExact | FallbackCells |
| ------------------------- | --------- | ------------------: | ---------- | ------------------: | -----------: | ----------: | ----------- | ------------: |
| `cuBLAS_Native_FP64`      | Uniform   | 275.082 ms (±0.003) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Native_FP64`      | WideRange | 275.082 ms (±0.002) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_Native_FP64`      | DiagScale | 275.081 ms (±0.002) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | Uniform   | 276.520 ms (±0.002) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | WideRange | 276.520 ms (±0.002) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `cuBLAS_Bal_Native_FP64`  | DiagScale | 276.520 ms (±0.001) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Uniform   |  31.747 ms (±0.231) | no         |               37345 |     9.37e-17 |    6.61e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Dynamic` | WideRange | 275.501 ms (±0.004) | no         |          2570304580 |     2.11e-15 |    2.67e+00 | no          |             - |
| `cuBLAS_FP64_Emu_Dynamic` | DiagScale | 275.492 ms (±0.004) | no         |            95100722 |     2.11e-15 |    2.61e+00 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Uniform   |  33.033 ms (±0.287) | no         |               37345 |     9.37e-17 |    6.61e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | WideRange |  33.077 ms (±0.107) | no         |             1114405 |     9.38e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | DiagScale |  33.083 ms (±0.040) | no         |               37345 |     9.37e-17 |    6.61e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Uniform   |  23.805 ms (±0.074) | no         |            11769132 |     1.59e-16 |    1.26e-01 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | WideRange |  21.637 ms (±0.053) | no         | 9249198475532416415 |     9.91e-01 |    4.98e+14 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed55` | DiagScale |  21.267 ms (±0.035) | no         | 9254943493541249018 |     1.00e+00 |    4.99e+14 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Uniform   |  37.186 ms (±0.147) | no         |                  73 |     9.37e-17 |    6.61e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | WideRange |  33.691 ms (±0.059) | no         | 9162780337528738594 |     4.92e-04 |    3.45e+11 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed64` | DiagScale |  33.347 ms (±0.028) | no         | 9204539240587868441 |     5.62e-03 |    6.22e+12 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Uniform   |  46.982 ms (±0.299) | no         |                   2 |     9.37e-17 |    6.61e-02 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | WideRange |  41.247 ms (±0.089) | no         | 9088082522102842549 |     2.35e-06 |    1.60e+09 | no          |             - |
| `cuBLAS_FP64_Emu_Fixed72` | DiagScale |  40.950 ms (±0.023) | no         | 9130991244812550455 |     2.99e-05 |    3.64e+10 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Uniform   |  25.393 ms (±0.018) | no         |            11769132 |     1.59e-16 |    1.26e-01 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | WideRange |  25.391 ms (±0.032) | no         |           338848549 |     1.59e-16 |    1.25e-01 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | DiagScale |  25.392 ms (±0.030) | no         |            11769132 |     1.59e-16 |    1.26e-01 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Uniform   |  38.498 ms (±0.131) | no         |                  73 |     9.37e-17 |    6.61e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | WideRange |  38.587 ms (±0.025) | no         |                3485 |     9.38e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | DiagScale |  38.498 ms (±0.126) | no         |                  73 |     9.37e-17 |    6.61e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Uniform   |  50.128 ms (±0.471) | no         |                   2 |     9.37e-17 |    6.61e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | WideRange |  50.218 ms (±0.340) | no         |                  13 |     9.38e-17 |    6.55e-02 | no          |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | DiagScale |  50.554 ms (±0.179) | no         |                   2 |     9.37e-17 |    6.61e-02 | no          |             - |
| `Native_FP64`             | Uniform   | 237.381 ms (±0.001) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `Native_FP64`             | WideRange | 237.380 ms (±0.002) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `Native_FP64`             | DiagScale | 237.378 ms (±0.001) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `uFP64`                   | Uniform   | 376.901 ms (±1.014) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `uFP64`                   | WideRange | 376.949 ms (±0.581) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `uFP64`                   | DiagScale | 377.029 ms (±0.942) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `DualPipe_BitExact`       | Uniform   | 175.697 ms (±1.288) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `DualPipe_BitExact`       | WideRange | 175.586 ms (±0.448) | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |             - |
| `DualPipe_BitExact`       | DiagScale | 175.524 ms (±0.311) | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |             - |
| `GradeA_TC_uFP64`         | Uniform   |  19.958 ms (±0.002) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `GradeA_TC_uFP64`         | WideRange |  19.971 ms (±0.016) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `GradeA_TC_uFP64`         | DiagScale |  19.952 ms (±0.016) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             - |
| `Exact_TC_uFP64`          | Uniform   |  20.917 ms (±0.019) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |
| `Exact_TC_uFP64`          | WideRange |  21.008 ms (±0.020) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |
| `Exact_TC_uFP64`          | DiagScale |  20.927 ms (±0.020) | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |             0 |

### DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm, median ± half-range over 3 runs)

| Method                    | Dist      |            GPU Time | ExactMatch |            ExactULP | GradeARatio | FallbackCells |
| ------------------------- | --------- | ------------------: | ---------- | ------------------: | ----------: | ------------: |
| `cuBLAS_Native_FP64`      | Demmel_2b |   4.931 ms (±0.003) | no         |                  32 |    1.90e+01 |             - |
| `cuBLAS_Native_FP64`      | Demmel_2c |   4.931 ms (±0.004) | no         |             2961475 |    4.14e+00 |             - |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2b |   5.022 ms (±0.000) | no         |                  32 |    1.90e+01 |             - |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2c |   5.022 ms (±0.000) | no         |             2961475 |    4.14e+00 |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2b |   4.421 ms (±0.001) | no         |                  23 |    1.18e+01 |             - |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2c |   4.421 ms (±0.000) | no         |             2033734 |    4.14e+00 |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2b |   4.521 ms (±0.001) | no         |                  23 |    1.18e+01 |             - |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2c |   4.514 ms (±0.002) | no         |             2033734 |    4.14e+00 |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2b |   599.51 us (±0.57) | no         | 4670591805976312309 |    4.50e+15 |             - |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2c |   595.41 us (±0.26) | no         | 9336356184969730189 |    8.71e+14 |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2b |   823.63 us (±1.74) | no         |       5119746296291 |    4.33e+12 |             - |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2c |   827.61 us (±1.28) | no         | 9175385416707686023 |    5.05e+12 |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2b |   959.63 us (±0.23) | no         |         31875524035 |    1.89e+10 |             - |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2c |   966.54 us (±0.68) | no         |    1542156532184018 |    2.72e+10 |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2b |   698.47 us (±0.56) | no         | 4670591805976312309 |    4.50e+15 |             - |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2c |   693.73 us (±0.30) | no         | 9332609867851462695 |    8.69e+14 |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Demmel_2b |   921.80 us (±0.79) | no         |       5119746296291 |    4.33e+12 |             - |
| `cuBLAS_Bal_Emu_Fixed64`  | Demmel_2c |   921.67 us (±1.02) | no         | 9179523262238978462 |    5.89e+12 |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Demmel_2b |   1.060 ms (±0.001) | no         |         31875524035 |    1.89e+10 |             - |
| `cuBLAS_Bal_Emu_Fixed72`  | Demmel_2c |   1.059 ms (±0.001) | no         |    1579539927528402 |    3.23e+10 |             - |
| `Native_FP64`             | Demmel_2b |   3.950 ms (±0.000) | no         |                  32 |    1.90e+01 |             - |
| `Native_FP64`             | Demmel_2c |   3.950 ms (±0.000) | no         |             2961475 |    4.14e+00 |             - |
| `uFP64`                   | Demmel_2b |  26.180 ms (±0.001) | no         |                  32 |    1.90e+01 |             - |
| `uFP64`                   | Demmel_2c |  28.624 ms (±0.008) | no         |             2961475 |    4.14e+00 |             - |
| `DualPipe_BitExact`       | Demmel_2b |   7.157 ms (±0.009) | no         |                  32 |    1.90e+01 |             - |
| `DualPipe_BitExact`       | Demmel_2c |   7.790 ms (±0.010) | no         |             2961475 |    4.14e+00 |             - |
| `GradeA_TC_uFP64`         | Demmel_2b | 103.467 ms (±0.080) | yes        |                   0 |    0.00e+00 |             - |
| `GradeA_TC_uFP64`         | Demmel_2c | 107.378 ms (±0.011) | yes        |                   0 |    0.00e+00 |             - |
| `Exact_TC_uFP64`          | Demmel_2b | 122.597 ms (±0.265) | yes        |                   0 |    0.00e+00 |             0 |
| `Exact_TC_uFP64`          | Demmel_2c | 127.010 ms (±0.318) | yes        |                   0 |    0.00e+00 |             0 |

### DGEMM outlier/band/K sweep (from bench_dgemm, median ± half-range over 3 runs)

| Case          | Method                    |            GPU Time | FallbackCells |
| ------------- | ------------------------- | ------------------: | ------------: |
| Outlier_0.1%  | `cuBLAS_Native_FP64`      |  35.111 ms (±0.002) |             - |
| Outlier_1%    | `cuBLAS_Native_FP64`      |  35.105 ms (±0.000) |             - |
| Outlier_5%    | `cuBLAS_Native_FP64`      |  35.106 ms (±0.001) |             - |
| Bands_2       | `cuBLAS_Native_FP64`      |  35.105 ms (±0.001) |             - |
| Bands_4       | `cuBLAS_Native_FP64`      |  35.105 ms (±0.001) |             - |
| Bands_8       | `cuBLAS_Native_FP64`      |  35.105 ms (±0.001) |             - |
| K8192_Uniform | `cuBLAS_Native_FP64`      | 140.333 ms (±0.001) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Dynamic` |   5.074 ms (±0.063) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Dynamic` |   5.077 ms (±0.042) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Dynamic` |   5.073 ms (±0.032) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Dynamic` |   5.993 ms (±0.028) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Dynamic` |  34.683 ms (±0.008) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Dynamic` |  34.658 ms (±0.001) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Dynamic` |  22.349 ms (±0.629) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Fixed55` |   3.882 ms (±0.012) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Fixed55` |   3.881 ms (±0.012) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Fixed55` |   3.883 ms (±0.010) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Fixed55` |   3.819 ms (±0.012) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Fixed55` |   3.715 ms (±0.010) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Fixed55` |   3.620 ms (±0.010) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed55` |  18.352 ms (±0.488) |             - |
| Outlier_0.1%  | `cuBLAS_FP64_Emu_Fixed64` |   5.757 ms (±0.080) |             - |
| Outlier_1%    | `cuBLAS_FP64_Emu_Fixed64` |   5.761 ms (±0.062) |             - |
| Outlier_5%    | `cuBLAS_FP64_Emu_Fixed64` |   5.759 ms (±0.045) |             - |
| Bands_2       | `cuBLAS_FP64_Emu_Fixed64` |   5.694 ms (±0.032) |             - |
| Bands_4       | `cuBLAS_FP64_Emu_Fixed64` |   5.562 ms (±0.029) |             - |
| Bands_8       | `cuBLAS_FP64_Emu_Fixed64` |   5.385 ms (±0.025) |             - |
| K8192_Uniform | `cuBLAS_FP64_Emu_Fixed64` |  29.410 ms (±1.335) |             - |
| Outlier_0.1%  | `uFP64`                   |  47.395 ms (±0.041) |             - |
| Outlier_1%    | `uFP64`                   |  47.545 ms (±0.050) |             - |
| Outlier_5%    | `uFP64`                   |  47.953 ms (±0.050) |             - |
| Bands_2       | `uFP64`                   |  67.645 ms (±0.060) |             - |
| Bands_4       | `uFP64`                   | 138.168 ms (±0.115) |             - |
| Bands_8       | `uFP64`                   | 172.132 ms (±0.147) |             - |
| K8192_Uniform | `uFP64`                   | 189.434 ms (±0.258) |             - |
| Outlier_0.1%  | `DualPipe_BitExact`       |  22.700 ms (±0.089) |             - |
| Outlier_1%    | `DualPipe_BitExact`       |  22.800 ms (±0.032) |             - |
| Outlier_5%    | `DualPipe_BitExact`       |  23.030 ms (±0.018) |             - |
| Bands_2       | `DualPipe_BitExact`       |  26.082 ms (±0.015) |             - |
| Bands_4       | `DualPipe_BitExact`       |  30.046 ms (±0.011) |             - |
| Bands_8       | `DualPipe_BitExact`       |  36.500 ms (±0.032) |             - |
| K8192_Uniform | `DualPipe_BitExact`       |  90.808 ms (±0.075) |             - |
| Outlier_0.1%  | `Exact_TC_uFP64`          |   4.424 ms (±0.048) |             0 |
| Outlier_1%    | `Exact_TC_uFP64`          |  12.165 ms (±0.102) |             0 |
| Outlier_5%    | `Exact_TC_uFP64`          |  39.707 ms (±0.223) |             0 |
| Bands_2       | `Exact_TC_uFP64`          |   5.740 ms (±0.016) |             0 |
| Bands_4       | `Exact_TC_uFP64`          |   9.607 ms (±0.026) |             0 |
| Bands_8       | `Exact_TC_uFP64`          |  17.131 ms (±0.044) |             0 |
| K8192_Uniform | `Exact_TC_uFP64`          |  12.677 ms (±0.018) |             0 |

### Synthetic 3-band IPM LP (from bench_ipm, median ± half-range over 3 runs)

| Backend                   | Status    | Iters | PrimalRes |          DGEMM ms |          Total ms |       Speedup |
| ------------------------- | --------- | ----: | --------: | ----------------: | ----------------: | ------------: |
| `cuBLAS_Native_FP64`      | CONVERGED |    24 |  9.02e-16 |  28452.36 (±1.07) |  29421.33 (±2.62) | 1.00x (±0.00) |
| `cuBLAS_FP64_Emu_Dynamic` | CONVERGED |    24 |  9.28e-16 | 24935.65 (±13.79) | 25899.62 (±15.05) | 1.14x (±0.01) |
| `cuBLAS_FP64_Emu_Fixed55` | CONVERGED |    24 |  8.78e-16 |  4750.38 (±98.17) |  5724.76 (±96.80) | 5.14x (±0.08) |
| `DualPipe_BitExact`       | CONVERGED |    24 |  9.02e-16 | 19844.99 (±18.41) | 20840.59 (±19.12) | 1.41x (±0.00) |
| `Exact_TC_uFP64`          | CONVERGED |    24 |  8.99e-16 |   3024.72 (±3.83) |   4046.36 (±4.86) | 7.27x (±0.00) |

### Scalar ops (Gop/s, from bench_ops, median ± half-range over 3 runs)

| Method                      |     `add` |      `mul` |      `fma` |     `div` |   `sqrt` |  `rsqrt` |
| --------------------------- | --------: | ---------: | ---------: | --------: | -------: | -------: |
| `Native_FP64`               |  244 (±1) |   244 (±0) |   243 (±1) |   33 (±0) |  32 (±0) |  50 (±0) |
| `DF64_48b`                  | 812 (±12) | 2056 (±14) |          - |         - |        - |        - |
| `CCCL_fp32mp2_mid`          | 1468 (±7) | 2055 (±23) | 1058 (±14) |  929 (±8) | 373 (±0) | 398 (±0) |
| `TF72_72b`                  |  380 (±5) |   327 (±3) |          - |         - |        - |        - |
| `uFP64_61b`                 |  437 (±1) |   785 (±2) |   283 (±1) |         - |        - |        - |
| `uFP64_DualPipe`            |  584 (±1) |   938 (±4) |   464 (±1) |  207 (±0) |        - |        - |
| `uFP64_Exact`               |  340 (±1) |   395 (±2) |   206 (±0) |  150 (±1) | 216 (±2) | 278 (±0) |
| `uFP64_Exact_Native`        |  337 (±1) |   389 (±0) |   204 (±0) |  151 (±1) | 215 (±1) | 277 (±0) |
| `SoftFloat`                 |  155 (±0) |   182 (±0) |    97 (±0) |   80 (±0) | 102 (±0) |        - |
| `Mesa_float64`              |  128 (±0) |   153 (±0) |          - |         - |  53 (±0) |        - |
| `uFP64_Exact_DualPipe`      |  496 (±0) |   577 (±3) |   408 (±2) |  169 (±1) |        - |        - |
| `BFP64_58b`                 | 4340 (±6) |  1108 (±5) |          - |         - |        - |        - |
| `CCCL_fp64emu_mid`          |  224 (±0) |   424 (±0) |          - |         - |        - |        - |
| `CCCL_fp64emu_high`         |  134 (±0) |   169 (±0) |          - |   78 (±0) |  80 (±0) |  40 (±0) |
| `CCCL_fp64emu_unp_mid`      |  281 (±0) |   774 (±0) |          - |   85 (±0) |  91 (±0) |  46 (±0) |
| `CCCL_fp64emu_unp_high`     |  202 (±0) |   383 (±0) |          - |         - |        - |        - |
| `TF64_Anchored`             |         - |   649 (±9) |          - |         - |        - |        - |
| `TF64_DualPipe`             |         - |   794 (±6) |          - |         - |        - |        - |
| `BFP64_DualPipe`            |         - |  1327 (±6) |  1250 (±0) |         - |        - |        - |
| `DF64_Kouya26_48b`          |         - |          - |  912 (±13) |         - |        - |        - |
| `DF64_Opt_48b`              |         - |          - |  985 (±10) | 909 (±13) |        - |        - |
| `DF64_Lazy_48b`             |         - |          - |  1560 (±4) |         - |        - |        - |
| `CCCL_fp32mp2_low`          |         - |          - | 1164 (±14) |         - |        - |        - |
| `TF72_Kouya26_72b`          |         - |          - |   221 (±2) |         - |        - |        - |
| `BFP64_SplitAcc_58b`        |         - |          - |  1122 (±6) |         - |        - |        - |
| `TC_FP64_MMA_S8`            |         - |          - |  2271 (±2) |         - |        - |        - |
| `Ozaki2_CRT_S8`             |         - |          - |  8979 (±8) |         - |        - |        - |
| `Ozaki2_DualPipe`           |         - |          - |  8399 (±4) |         - |        - |        - |
| `TriPipe_TC_BFP_Native`     |         - |          - |  1605 (±0) |         - |        - |        - |
| `CCCL_fp64emu_mid_mad`      |         - |          - |   114 (±0) |         - |        - |        - |
| `CCCL_fp64emu_high_fma`     |         - |          - |    73 (±0) |         - |        - |        - |
| `CCCL_fp64emu_unp_mid_mad`  |         - |          - |   202 (±0) |         - |        - |        - |
| `CCCL_fp64emu_unp_mid_fma`  |         - |          - |   103 (±0) |         - |        - |        - |
| `CCCL_fp64emu_unp_high_fma` |         - |          - |   103 (±0) |         - |        - |        - |
| `uFP64_Cubic_60b`           |         - |          - |          - |  191 (±1) | 300 (±0) | 296 (±1) |

### Transcendentals vs Native_FP64 (from bench_ops, median ± half-range over 3 runs)

| Domain | Method               | Ops |    Min Speedup |   Max Speedup |
| ------ | -------------------- | --: | -------------: | ------------: |
| Narrow | `uFP64_Exact`        |  54 |     1.20x (j1) | 10.95x (powi) |
| Narrow | `uFP64_Exact_Native` |  54 |     1.20x (j1) | 10.87x (powi) |
| Narrow | `uFP64_Fast`         |  54 |  0.74x (cospi) | 27.57x (powi) |
| Wide   | `uFP64_Exact`        |  54 |     1.15x (jn) | 10.17x (powi) |
| Wide   | `uFP64_Exact_Native` |  54 |     1.15x (jn) | 10.10x (powi) |
| Wide   | `uFP64_Fast`         |  54 | 0.27x (erfinv) | 25.37x (powi) |

### Transcendentals per-op (uFP64_Exact vs Native_FP64, median ± half-range over 3 runs)

| Domain | Op              |         Native_FP64 |         uFP64_Exact | Speedup |       SlowPath |
| ------ | --------------- | ------------------: | ------------------: | ------: | -------------: |
| Narrow | `log`           |   8.151 ms (±0.000) |   3.898 ms (±0.032) |   2.09x |  0.0008% (528) |
| Narrow | `log2`          |   8.692 ms (±0.000) |   4.087 ms (±0.036) |   2.13x |  0.0008% (518) |
| Narrow | `log10`         |   8.692 ms (±0.000) |   4.199 ms (±0.029) |   2.07x |  0.0007% (474) |
| Narrow | `log1p`         |  14.082 ms (±0.000) |   4.868 ms (±0.032) |   2.89x |  0.0008% (507) |
| Narrow | `exp`           |   4.311 ms (±0.001) |   2.830 ms (±0.016) |   1.52x |   0.0001% (74) |
| Narrow | `exp2`          |   4.578 ms (±0.000) |   2.928 ms (±0.022) |   1.56x |   0.0001% (62) |
| Narrow | `exp10`         |   4.848 ms (±0.000) |   2.894 ms (±0.024) |   1.68x |   0.0001% (36) |
| Narrow | `expm1`         |   5.311 ms (±0.000) |   3.154 ms (±0.022) |   1.68x |  0.0004% (264) |
| Narrow | `sin`           |   4.942 ms (±0.000) |   3.104 ms (±0.014) |   1.59x |   0.0001% (87) |
| Narrow | `cos`           |   4.931 ms (±0.000) |   2.759 ms (±0.020) |   1.79x |   0.0001% (72) |
| Narrow | `tan`           |   6.942 ms (±0.001) |   3.724 ms (±0.023) |   1.86x |  0.0002% (133) |
| Narrow | `sincos`        |   6.671 ms (±0.000) |   4.120 ms (±0.028) |   1.62x |  0.0002% (159) |
| Narrow | `sinpi`         |   4.962 ms (±0.000) |   2.891 ms (±0.015) |   1.72x |  0.0002% (114) |
| Narrow | `cospi`         |   4.479 ms (±0.000) |   3.395 ms (±0.014) |   1.32x |  0.0002% (124) |
| Narrow | `sincospi`      |   7.179 ms (±0.000) |   4.463 ms (±0.021) |   1.61x |  0.0011% (748) |
| Narrow | `atan`          |   6.691 ms (±0.000) |   3.648 ms (±0.008) |   1.83x |  0.0004% (259) |
| Narrow | `atan2`         |  10.046 ms (±0.000) |   3.934 ms (±0.002) |   2.55x |  0.0004% (239) |
| Narrow | `asin`          |  11.342 ms (±0.000) |   7.589 ms (±0.033) |   1.49x |    0.0000% (6) |
| Narrow | `acos`          |  11.554 ms (±0.000) |   6.986 ms (±0.029) |   1.65x |   0.0000% (19) |
| Narrow | `pow`           |  22.655 ms (±0.000) |  10.504 ms (±0.041) |   2.16x | 0.0062% (4100) |
| Narrow | `powi`          |  22.655 ms (±0.000) |   2.069 ms (±0.007) |  10.95x |   0.0000% (33) |
| Narrow | `cbrt`          |   4.128 ms (±0.000) |   2.011 ms (±0.006) |   2.05x |    0.0000% (0) |
| Narrow | `rcbrt`         |   4.411 ms (±0.000) |   2.293 ms (±0.006) |   1.92x |    0.0000% (0) |
| Narrow | `hypot`         |   3.988 ms (±0.000) |   1.937 ms (±0.001) |   2.06x |    0.0000% (0) |
| Narrow | `rhypot`        |   3.159 ms (±0.000) |   2.158 ms (±0.009) |   1.46x |    0.0000% (0) |
| Narrow | `norm3d`        |   5.858 ms (±0.000) |   2.167 ms (±0.002) |   2.70x |    0.0000% (0) |
| Narrow | `norm4d`        |   7.194 ms (±0.000) |   2.495 ms (±0.003) |   2.88x |    0.0000% (0) |
| Narrow | `rnorm3d`       |   5.884 ms (±0.000) |   2.405 ms (±0.004) |   2.45x |    0.0000% (0) |
| Narrow | `rnorm4d`       |   7.223 ms (±0.000) |   2.770 ms (±0.003) |   2.61x |    0.0000% (0) |
| Narrow | `norm`          |   9.298 ms (±0.000) |   2.545 ms (±0.001) |   3.65x |    0.0000% (0) |
| Narrow | `rnorm`         |   8.755 ms (±0.000) |   2.855 ms (±0.000) |   3.07x |    0.0000% (0) |
| Narrow | `sinh`          |   2.656 ms (±0.000) |   2.049 ms (±0.001) |   1.30x |  0.0002% (109) |
| Narrow | `cosh`          |   5.831 ms (±0.000) |   3.614 ms (±0.005) |   1.61x |   0.0001% (57) |
| Narrow | `tanh`          |  10.026 ms (±0.000) |   4.229 ms (±0.006) |   2.37x |  0.0002% (126) |
| Narrow | `asinh`         |  17.452 ms (±0.000) |   6.423 ms (±0.005) |   2.72x |  0.0002% (122) |
| Narrow | `acosh`         |  11.235 ms (±0.000) |   7.357 ms (±0.007) |   1.53x |  0.0002% (132) |
| Narrow | `atanh`         |  11.233 ms (±0.000) |   7.122 ms (±0.010) |   1.58x |  0.0008% (521) |
| Narrow | `erf`           |  12.200 ms (±0.000) |   4.554 ms (±0.006) |   2.68x |  0.0002% (129) |
| Narrow | `erfc`          |  16.566 ms (±0.000) |   4.960 ms (±0.006) |   3.34x |  0.0015% (988) |
| Narrow | `erfcx`         |  11.001 ms (±0.000) |   3.964 ms (±0.003) |   2.78x |   0.0000% (24) |
| Narrow | `erfinv`        |  13.248 ms (±0.000) |   4.910 ms (±0.009) |   2.70x |    0.0000% (3) |
| Narrow | `erfcinv`       |  14.041 ms (±0.000) |   5.830 ms (±0.001) |   2.41x |    0.0000% (2) |
| Narrow | `normcdf`       |  19.514 ms (±0.000) |   5.162 ms (±0.006) |   3.78x |  0.0002% (122) |
| Narrow | `normcdfinv`    |  15.124 ms (±0.000) |   6.439 ms (±0.002) |   2.35x |    0.0000% (6) |
| Narrow | `lgamma`        |  18.659 ms (±0.000) |  12.629 ms (±0.001) |   1.48x |   0.0001% (77) |
| Narrow | `tgamma`        |   8.657 ms (±0.000) |   6.684 ms (±0.004) |   1.30x |   0.0001% (50) |
| Narrow | `cyl_bessel_i0` |   5.385 ms (±0.001) |   3.454 ms (±0.005) |   1.56x |    0.0000% (3) |
| Narrow | `cyl_bessel_i1` |   5.608 ms (±0.000) |   3.912 ms (±0.002) |   1.43x |    0.0000% (5) |
| Narrow | `j0`            |   5.653 ms (±0.001) |   4.490 ms (±0.004) |   1.26x |   0.0000% (18) |
| Narrow | `j1`            |   5.919 ms (±0.000) |   4.944 ms (±0.002) |   1.20x |   0.0001% (46) |
| Narrow | `y0`            |  18.068 ms (±0.000) |   6.338 ms (±0.003) |   2.85x |   0.0001% (82) |
| Narrow | `y1`            |  19.583 ms (±0.000) |   6.537 ms (±0.003) |   3.00x |  0.0002% (140) |
| Narrow | `jn`            |  76.751 ms (±0.000) |  38.547 ms (±0.001) |   1.99x |    0.0000% (9) |
| Narrow | `yn`            |  43.036 ms (±0.000) |  23.711 ms (±0.016) |   1.82x |   0.0001% (37) |
| Wide   | `log`           |   8.442 ms (±0.000) |   5.182 ms (±0.001) |   1.63x |  0.0008% (525) |
| Wide   | `log2`          |   8.985 ms (±0.000) |   5.385 ms (±0.001) |   1.67x |  0.0006% (422) |
| Wide   | `log10`         |   8.985 ms (±0.000) |   5.579 ms (±0.001) |   1.61x |  0.0010% (669) |
| Wide   | `log1p`         |  14.405 ms (±0.000) |   8.912 ms (±0.000) |   1.62x |  0.0006% (387) |
| Wide   | `exp`           |   4.592 ms (±0.000) |   3.088 ms (±0.000) |   1.49x |   0.0000% (24) |
| Wide   | `exp2`          |   4.858 ms (±0.000) |   3.259 ms (±0.002) |   1.49x |   0.0001% (56) |
| Wide   | `exp10`         |   5.128 ms (±0.000) |   3.150 ms (±0.000) |   1.63x |   0.0000% (16) |
| Wide   | `expm1`         |   6.143 ms (±0.000) |   3.892 ms (±0.000) |   1.58x |  0.0003% (189) |
| Wide   | `sin`           |   5.282 ms (±0.000) |   3.639 ms (±0.000) |   1.45x | 0.0021% (1395) |
| Wide   | `cos`           |   5.284 ms (±0.000) |   3.512 ms (±0.000) |   1.50x | 0.0021% (1379) |
| Wide   | `tan`           |   9.094 ms (±0.000) |   4.543 ms (±0.001) |   2.00x | 0.0035% (2294) |
| Wide   | `sincos`        |   6.953 ms (±0.000) |   5.048 ms (±0.003) |   1.38x | 0.0042% (2774) |
| Wide   | `sinpi`         |   5.226 ms (±0.000) |   3.471 ms (±0.000) |   1.51x |  0.0002% (104) |
| Wide   | `cospi`         |   4.758 ms (±0.000) |   3.434 ms (±0.001) |   1.39x |  0.0002% (117) |
| Wide   | `sincospi`      |   7.460 ms (±0.000) |   4.858 ms (±0.001) |   1.54x |  0.0012% (808) |
| Wide   | `atan`          |   7.986 ms (±0.000) |   4.216 ms (±0.000) |   1.89x |  0.0002% (158) |
| Wide   | `atan2`         |  10.340 ms (±0.000) |   4.513 ms (±0.002) |   2.29x |  0.0003% (223) |
| Wide   | `asin`          |  11.638 ms (±0.000) |   8.058 ms (±0.000) |   1.44x |   0.0000% (15) |
| Wide   | `acos`          |  12.442 ms (±0.000) |   8.732 ms (±0.000) |   1.42x |   0.0000% (16) |
| Wide   | `pow`           |  22.947 ms (±0.000) |  13.330 ms (±0.001) |   1.72x | 0.0063% (4161) |
| Wide   | `powi`          |  23.222 ms (±0.000) |   2.284 ms (±0.000) |  10.17x |   0.0001% (48) |
| Wide   | `cbrt`          |   4.422 ms (±0.000) |   2.081 ms (±0.001) |   2.12x |    0.0000% (0) |
| Wide   | `rcbrt`         |   4.705 ms (±0.000) |   2.383 ms (±0.000) |   1.97x |    0.0000% (0) |
| Wide   | `hypot`         |   4.272 ms (±0.000) |   2.112 ms (±0.000) |   2.02x |    0.0000% (0) |
| Wide   | `rhypot`        |   3.450 ms (±0.000) |   2.423 ms (±0.000) |   1.42x |    0.0000% (0) |
| Wide   | `norm3d`        |   6.146 ms (±0.000) |   2.443 ms (±0.000) |   2.52x |    0.0000% (0) |
| Wide   | `norm4d`        |   7.483 ms (±0.000) |   2.789 ms (±0.000) |   2.68x |    0.0000% (0) |
| Wide   | `rnorm3d`       |   6.172 ms (±0.000) |   2.729 ms (±0.000) |   2.26x |    0.0000% (0) |
| Wide   | `rnorm4d`       |   7.508 ms (±0.000) |   3.101 ms (±0.000) |   2.42x |    0.0000% (0) |
| Wide   | `norm`          |   9.572 ms (±0.000) |   3.456 ms (±0.000) |   2.77x |    0.0000% (0) |
| Wide   | `rnorm`         |   9.029 ms (±0.000) |   3.773 ms (±0.000) |   2.39x |    0.0000% (0) |
| Wide   | `sinh`          |  10.752 ms (±0.000) |   5.451 ms (±0.000) |   1.97x |   0.0001% (87) |
| Wide   | `cosh`          |   6.116 ms (±0.000) |   4.003 ms (±0.000) |   1.53x |   0.0001% (47) |
| Wide   | `tanh`          |  10.330 ms (±0.000) |   5.135 ms (±0.001) |   2.01x |   0.0001% (88) |
| Wide   | `asinh`         |  17.757 ms (±0.000) |   7.206 ms (±0.007) |   2.46x |   0.0001% (56) |
| Wide   | `acosh`         |  17.205 ms (±0.000) |   7.984 ms (±0.002) |   2.15x |  0.0002% (103) |
| Wide   | `atanh`         |  11.526 ms (±0.000) |   6.486 ms (±0.002) |   1.78x |  0.0007% (473) |
| Wide   | `erf`           |  12.484 ms (±0.000) |   9.323 ms (±0.003) |   1.34x |  0.0006% (380) |
| Wide   | `erfc`          |  16.857 ms (±0.000) |  10.118 ms (±0.000) |   1.67x | 0.0016% (1061) |
| Wide   | `erfcx`         |  20.241 ms (±0.000) |  14.954 ms (±0.000) |   1.35x |   0.0001% (88) |
| Wide   | `erfinv`        |  13.537 ms (±0.000) |  10.235 ms (±0.001) |   1.32x |    0.0000% (7) |
| Wide   | `erfcinv`       |  14.329 ms (±0.000) |   9.434 ms (±0.000) |   1.52x |    0.0000% (0) |
| Wide   | `normcdf`       |  19.802 ms (±0.000) |  11.748 ms (±0.001) |   1.69x |  0.0005% (334) |
| Wide   | `normcdfinv`    |  15.410 ms (±0.000) |  11.628 ms (±0.002) |   1.33x |    0.0000% (8) |
| Wide   | `lgamma`        |  45.181 ms (±0.000) |  30.129 ms (±0.000) |   1.50x |  0.0002% (103) |
| Wide   | `tgamma`        |  76.780 ms (±0.000) |  36.636 ms (±0.008) |   2.10x |  0.0002% (148) |
| Wide   | `cyl_bessel_i0` |  17.365 ms (±0.000) |  12.700 ms (±0.000) |   1.37x |    0.0000% (8) |
| Wide   | `cyl_bessel_i1` |  17.602 ms (±0.000) |  12.935 ms (±0.001) |   1.36x |    0.0000% (0) |
| Wide   | `j0`            |  26.806 ms (±0.001) |  15.967 ms (±0.001) |   1.68x |  0.0005% (333) |
| Wide   | `j1`            |  27.340 ms (±0.000) |  16.721 ms (±0.002) |   1.64x |  0.0011% (736) |
| Wide   | `y0`            |  36.787 ms (±0.002) |  21.555 ms (±0.006) |   1.71x | 0.0022% (1425) |
| Wide   | `y1`            |  41.979 ms (±0.001) |  18.260 ms (±0.002) |   2.30x |  0.0006% (374) |
| Wide   | `jn`            | 123.344 ms (±0.000) | 107.208 ms (±0.045) |   1.15x |  0.0006% (394) |
| Wide   | `yn`            |  84.636 ms (±0.010) |  55.762 ms (±0.009) |   1.52x |  0.0003% (182) |

### miniMD (from bench_minimd, median ± half-range over 3 runs)

| Workload | Method                |            GPU Time | Pos RMSD | Bit-Exact |
| -------- | --------------------- | ------------------: | -------: | --------- |
| LJ_32k   | Native_FP64           |  45.677 ms (±0.008) | 0.00e+00 | yes       |
| EAM_32k  | Native_FP64           |  77.932 ms (±0.016) | 0.00e+00 | yes       |
| LJ_32k   | uFP64                 |  31.595 ms (±0.246) | 0.00e+00 | yes       |
| EAM_32k  | uFP64                 |  58.612 ms (±0.270) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_native          |  31.498 ms (±0.071) | 0.00e+00 | yes       |
| EAM_32k  | uFP64_native          |  58.334 ms (±0.054) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_DualPipe        |  28.360 ms (±0.338) | 0.00e+00 | yes       |
| EAM_32k  | uFP64_DualPipe        |  49.295 ms (±0.066) | 0.00e+00 | yes       |
| LJ_32k   | SoftFloat             |  85.944 ms (±0.103) | 0.00e+00 | yes       |
| EAM_32k  | SoftFloat             | 141.399 ms (±0.037) | 0.00e+00 | yes       |
| LJ_32k   | SoftFloat_Inline      |  96.470 ms (±0.012) | 0.00e+00 | yes       |
| EAM_32k  | SoftFloat_Inline      | 173.907 ms (±0.151) | 0.00e+00 | yes       |
| LJ_32k   | uFP64_fast            |  38.483 ms (±0.210) | 1.20e-14 | no        |
| EAM_32k  | uFP64_fast            |  70.974 ms (±0.152) | 7.18e-15 | no        |
| LJ_32k   | DF64_48b              |  28.561 ms (±0.004) | 7.80e-13 | no        |
| EAM_32k  | DF64_48b              |  83.367 ms (±0.022) | 8.04e-13 | no        |
| LJ_32k   | CCCL_fp32mp2_mid      |  11.416 ms (±0.072) | 7.88e-13 | no        |
| EAM_32k  | CCCL_fp32mp2_mid      |  23.360 ms (±0.092) | 8.14e-13 | no        |
| LJ_32k   | CCCL_fp64emu_high     |  72.298 ms (±0.212) | 0.00e+00 | yes       |
| EAM_32k  | CCCL_fp64emu_high     | 142.687 ms (±0.142) | 0.00e+00 | yes       |
| LJ_32k   | CCCL_fp64emu_unp_mid  |  48.476 ms (±0.254) | 9.19e-15 | no        |
| EAM_32k  | CCCL_fp64emu_unp_mid  | 104.848 ms (±0.300) | 2.32e-15 | no        |
| LJ_32k   | CCCL_fp64emu_unp_high |  53.784 ms (±0.011) | 9.21e-15 | no        |
| EAM_32k  | CCCL_fp64emu_unp_high | 111.080 ms (±0.056) | 2.32e-15 | no        |

### NPB EP (from bench_npb_ep, median ± half-range over 3 runs)

| Class | Method                  |            GPU Time | Sum Err | Bit-Exact |
| ----- | ----------------------- | ------------------: | ------: | --------- |
| B     | Native_FP64_libm        | 251.552 ms (±0.003) | 4.5e-13 | no        |
| B     | Native_FP64             | 238.259 ms (±0.006) | 4.5e-13 | yes       |
| B     | uFP64                   | 132.750 ms (±1.206) | 4.5e-13 | yes       |
| B     | uFP64_native            | 134.202 ms (±0.309) | 4.5e-13 | yes       |
| B     | uFP64_DualPipe          | 101.814 ms (±0.693) | 4.5e-13 | yes       |
| B     | SoftFloat               | 430.057 ms (±0.452) | 4.5e-13 | yes       |
| B     | SoftFloat_Inline        | 414.995 ms (±0.094) | 4.5e-13 | yes       |
| B     | uFP64_fast              | 118.240 ms (±0.137) | 7.1e-13 | no        |
| B     | DF64_48b                |  26.842 ms (±0.261) | 4.8e-13 | no        |
| B     | DF64_48b_fdlibm         |  34.846 ms (±0.087) | 5.2e-13 | no        |
| B     | CCCL_fp32mp2_mid        |  20.450 ms (±0.023) | 4.8e-13 | no        |
| B     | CCCL_fp32mp2_mid_fdlibm |  32.116 ms (±0.040) | 5.0e-13 | no        |
| B     | CCCL_fp64emu_high       | 355.134 ms (±0.121) | 4.5e-13 | yes       |
| B     | CCCL_fp64emu_unp_mid    | 152.711 ms (±0.109) | 5.5e-13 | no        |
| B     | CCCL_fp64emu_unp_high   | 238.234 ms (±0.514) | 4.6e-13 | no        |

### Burrau ODE (from bench_chaotic_ode, median ± half-range over 3 runs)

| Method                |             GPU Time | Bit-Exact |
| --------------------- | -------------------: | --------- |
| Native_FP64           |  614.465 ms (±0.045) | yes       |
| uFP64                 |  514.108 ms (±3.236) | yes       |
| uFP64_native          |  515.448 ms (±0.723) | yes       |
| uFP64_DualPipe        |  418.300 ms (±0.113) | yes       |
| SoftFloat             | 2008.000 ms (±0.500) | yes       |
| SoftFloat_Inline      | 1917.000 ms (±0.500) | yes       |
| uFP64_fast            |  429.347 ms (±0.792) | no        |
| DF64_48b              |  113.277 ms (±0.070) | no        |
| CCCL_fp32mp2_mid      |  111.239 ms (±0.251) | no        |
| CCCL_fp64emu_high     | 1532.000 ms (±1.000) | yes       |
| CCCL_fp64emu_unp_mid  |  973.303 ms (±5.000) | no        |
| CCCL_fp64emu_unp_high | 1025.000 ms (±5.500) | no        |

### Stiff ODE (from bench_stiff_ode, median ± half-range over 3 runs)

| Problem   | Cells | Method                |             GPU Time | Max Tol Err |           Native Share | Bit-Exact |
| --------- | ----: | --------------------- | -------------------: | ----------: | ---------------------: | --------- |
| E5        | 16384 | Native_FP64           |   90.731 ms (±0.011) |    0.00e+00 |                   100% | yes       |
| Robertson | 16384 | Native_FP64           |   34.322 ms (±0.001) |    0.00e+00 |                   100% | yes       |
| E5        | 65536 | Native_FP64           |  337.210 ms (±0.022) |    0.00e+00 |                   100% | yes       |
| Robertson | 65536 | Native_FP64           |  131.072 ms (±0.183) |    0.00e+00 |                   100% | yes       |
| E5        | 16384 | uFP64                 |   93.289 ms (±0.052) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | uFP64                 |   33.490 ms (±0.005) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | uFP64                 |  368.987 ms (±0.097) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | uFP64                 |  106.698 ms (±0.323) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | uFP64_native          |   91.440 ms (±0.029) |    0.00e+00 |               fallback | yes       |
| Robertson | 16384 | uFP64_native          |   33.377 ms (±0.003) |    0.00e+00 |               fallback | yes       |
| E5        | 65536 | uFP64_native          |  369.236 ms (±0.670) |    0.00e+00 |               fallback | yes       |
| Robertson | 65536 | uFP64_native          |  106.404 ms (±0.215) |    0.00e+00 |               fallback | yes       |
| E5        | 16384 | uFP64_DualPipe        |   89.163 ms (±0.019) |    0.00e+00 |                  34.4% | yes       |
| Robertson | 16384 | uFP64_DualPipe        |   35.170 ms (±0.008) |    0.00e+00 | 33.3% (1:2 warp split) | yes       |
| E5        | 65536 | uFP64_DualPipe        |  228.717 ms (±0.029) |    0.00e+00 |                  67.2% | yes       |
| Robertson | 65536 | uFP64_DualPipe        |   72.477 ms (±0.040) |    0.00e+00 | 33.3% (1:2 warp split) | yes       |
| E5        | 16384 | SoftFloat             |  292.178 ms (±0.007) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | SoftFloat             |  105.894 ms (±0.001) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | SoftFloat             |  889.926 ms (±0.108) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | SoftFloat             |  255.326 ms (±0.049) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | SoftFloat_Inline      |  452.293 ms (±0.125) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | SoftFloat_Inline      |  151.442 ms (±0.075) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | SoftFloat_Inline      | 1671.000 ms (±4.000) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | SoftFloat_Inline      |  567.071 ms (±0.948) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | uFP64_fast            |   75.743 ms (±0.038) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | uFP64_fast            |   25.767 ms (±0.002) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | uFP64_fast            |  292.847 ms (±0.751) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | uFP64_fast            |   80.473 ms (±0.170) |    3.45e-03 |                     0% | no        |
| E5        | 16384 | DF64_48b              |   22.317 ms (±0.096) |    4.33e+06 |                     0% | no        |
| Robertson | 16384 | DF64_48b              |    9.537 ms (±0.001) |    3.68e-03 |                     0% | no        |
| E5        | 65536 | DF64_48b              |   68.853 ms (±0.208) |    5.11e+06 |                     0% | no        |
| Robertson | 65536 | DF64_48b              |   28.523 ms (±0.053) |    3.92e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp32mp2_mid      |   16.758 ms (±0.041) |    5.93e+06 |                     0% | no        |
| Robertson | 16384 | CCCL_fp32mp2_mid      |    7.237 ms (±0.002) |    3.77e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp32mp2_mid      |   53.561 ms (±0.104) |    6.35e+06 |                     0% | no        |
| Robertson | 65536 | CCCL_fp32mp2_mid      |   20.958 ms (±0.029) |    4.56e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp64emu_high     |  237.147 ms (±0.162) |    0.00e+00 |                     0% | yes       |
| Robertson | 16384 | CCCL_fp64emu_high     |   83.217 ms (±0.015) |    0.00e+00 |                     0% | yes       |
| E5        | 65536 | CCCL_fp64emu_high     |  888.724 ms (±0.725) |    0.00e+00 |                     0% | yes       |
| Robertson | 65536 | CCCL_fp64emu_high     |  257.277 ms (±0.170) |    0.00e+00 |                     0% | yes       |
| E5        | 16384 | CCCL_fp64emu_unp_mid  |   97.254 ms (±0.034) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | CCCL_fp64emu_unp_mid  |   34.512 ms (±0.016) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp64emu_unp_mid  |  370.505 ms (±0.113) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | CCCL_fp64emu_unp_mid  |  107.897 ms (±0.011) |    3.45e-03 |                     0% | no        |
| E5        | 16384 | CCCL_fp64emu_unp_high |  123.271 ms (±0.035) |    1.83e+05 |                     0% | no        |
| Robertson | 16384 | CCCL_fp64emu_unp_high |   43.900 ms (±0.008) |    3.45e-03 |                     0% | no        |
| E5        | 65536 | CCCL_fp64emu_unp_high |  459.393 ms (±0.133) |    1.96e+05 |                     0% | no        |
| Robertson | 65536 | CCCL_fp64emu_unp_high |  135.395 ms (±0.212) |    3.45e-03 |                     0% | no        |

### orient2d (from bench_orient2d, median ± half-range over 3 runs)

| Input             | TwoSum | Method                  |          GPU Time | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------------- | ----------------: | ----------: | ------- |
| NearCollinear     | inline | `Native_FP64`           | 1.890 ms (±0.001) |           0 | PASS    |
| WideNearCollinear | inline | `Native_FP64`           | 1.891 ms (±0.000) |           0 | PASS    |
| NearCollinear     | call   | `Native_FP64`           | 1.915 ms (±0.000) |           0 | PASS    |
| WideNearCollinear | call   | `Native_FP64`           | 1.915 ms (±0.000) |           0 | PASS    |
| NearCollinear     | inline | `uFP64`                 | 2.138 ms (±0.022) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64`                 | 2.125 ms (±0.021) |           0 | PASS    |
| NearCollinear     | call   | `uFP64`                 | 2.306 ms (±0.038) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64`                 | 2.287 ms (±0.038) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_native`          | 2.015 ms (±0.033) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_native`          | 2.021 ms (±0.032) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_native`          | 2.406 ms (±0.052) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_native`          | 2.403 ms (±0.054) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_DualPipe`        | 1.650 ms (±0.003) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_DualPipe`        | 1.635 ms (±0.004) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_DualPipe`        | 1.575 ms (±0.004) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_DualPipe`        | 1.577 ms (±0.006) |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat`             | 3.277 ms (±0.051) |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat`             | 2.602 ms (±0.026) |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat`             | 3.398 ms (±0.067) |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat`             | 2.693 ms (±0.050) |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat_Inline`      | 6.819 ms (±0.009) |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat_Inline`      | 6.256 ms (±0.010) |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat_Inline`      | 3.243 ms (±0.049) |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat_Inline`      | 2.478 ms (±0.040) |           0 | PASS    |
| NearCollinear     | inline | `uFP64_fast`            | 2.171 ms (±0.026) |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_fast`            | 2.202 ms (±0.031) |           0 | PASS    |
| NearCollinear     | call   | `uFP64_fast`            | 2.404 ms (±0.040) |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_fast`            | 2.423 ms (±0.041) |           0 | PASS    |
| NearCollinear     | inline | `DF64_48b`              | 542.74 us (±7.42) |      581475 | FAIL    |
| WideNearCollinear | inline | `DF64_48b`              | 530.13 us (±7.20) |      931956 | FAIL    |
| NearCollinear     | call   | `DF64_48b`              | 1.264 ms (±0.031) |      581475 | FAIL    |
| WideNearCollinear | call   | `DF64_48b`              | 1.262 ms (±0.030) |      931956 | FAIL    |
| NearCollinear     | inline | `TF72_72b`              | 1.272 ms (±0.021) |       99926 | FAIL    |
| WideNearCollinear | inline | `TF72_72b`              | 1.263 ms (±0.019) |      931956 | FAIL    |
| NearCollinear     | call   | `TF72_72b`              | 2.330 ms (±0.035) |       99926 | FAIL    |
| WideNearCollinear | call   | `TF72_72b`              | 2.329 ms (±0.035) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_mid`      | 319.99 us (±6.69) |      609265 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_mid`      | 313.90 us (±6.03) |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_mid`      | 1.399 ms (±0.030) |      609265 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_mid`      | 1.399 ms (±0.030) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_high`     | 550.43 us (±8.32) |      636353 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_high`     | 555.21 us (±7.59) |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_high`     | 1.350 ms (±0.033) |      636353 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_high`     | 1.348 ms (±0.033) |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_mid`      | 2.044 ms (±0.030) |         408 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_mid`      | 2.054 ms (±0.014) |         442 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_mid`      | 2.269 ms (±0.047) |         408 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_mid`      | 2.226 ms (±0.043) |         442 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_high`     | 3.934 ms (±0.028) |        2954 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_high`     | 4.146 ms (±0.015) |           0 | PASS    |
| NearCollinear     | call   | `CCCL_fp64emu_high`     | 3.784 ms (±0.084) |        2954 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_high`     | 3.977 ms (±0.084) |           0 | PASS    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_mid`  | 1.815 ms (±0.014) |       34452 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_mid`  | 1.814 ms (±0.008) |      204580 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_mid`  | 4.562 ms (±0.028) |       34452 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_mid`  | 4.561 ms (±0.027) |      204580 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_high` | 2.421 ms (±0.016) |      137569 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_high` | 2.422 ms (±0.014) |      425368 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_high` | 4.589 ms (±0.053) |      137569 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_high` | 4.590 ms (±0.052) |      425368 | FAIL    |
| NearCollinear     | inline | `FP32_Expansion`        | 2.473 ms (±0.006) |           0 | PASS    |
| WideNearCollinear | inline | `FP32_Expansion`        | 6.628 ms (±0.031) |      931956 | FAIL    |
| NearCollinear     | inline | `Int128_Bounded`        | 100.67 us (±0.02) |           0 | PASS    |
| WideNearCollinear | inline | `Int128_Bounded`        | 100.65 us (±0.02) |      931956 | FAIL    |

### Workloads bench_poly15 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method                |           GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ------------------- | --------------------- | -----------------: | ----------: | -------------: | ------- |
| Uniform             | Native_FP64_Horner    |  2.334 ms (±0.003) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Horner    |  2.334 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_Horner    |  2.333 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_Horner    |  2.333 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | Native_FP64_PS        |  2.549 ms (±0.006) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_0.1% | Native_FP64_PS        |  2.542 ms (±0.001) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_1%   | Native_FP64_PS        |  2.542 ms (±0.000) |    7.06e-16 |       7.06e-16 | PASS    |
| RandomOutliers_5%   | Native_FP64_PS        |  2.543 ms (±0.001) |    7.06e-16 |       7.06e-16 | PASS    |
| Uniform             | uFP64_Horner          |  2.797 ms (±0.023) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_Horner          |  2.814 ms (±0.010) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_Horner          |  2.819 ms (±0.010) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_Horner          |  2.830 ms (±0.015) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | uFP64_Horner_DualPipe |  1.503 ms (±0.006) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe |  1.502 ms (±0.001) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_Horner_DualPipe |  1.505 ms (±0.002) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_Horner_DualPipe |  1.511 ms (±0.002) |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform             | TF72_Kouya26_72b      |  2.788 ms (±0.008) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_0.1% | TF72_Kouya26_72b      |  2.790 ms (±0.012) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_1%   | TF72_Kouya26_72b      |  2.793 ms (±0.008) |    1.09e-15 |       1.09e-15 | PASS    |
| RandomOutliers_5%   | TF72_Kouya26_72b      |  2.788 ms (±0.010) |    1.09e-15 |       1.09e-15 | PASS    |
| Uniform             | DF64_Opt_48b          |  1.476 ms (±0.003) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_0.1% | DF64_Opt_48b          |  1.469 ms (±0.000) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_1%   | DF64_Opt_48b          |  1.469 ms (±0.000) |    9.18e-15 |       9.18e-15 | PASS    |
| RandomOutliers_5%   | DF64_Opt_48b          |  1.469 ms (±0.000) |    9.18e-15 |       9.18e-15 | PASS    |
| Uniform             | CCCL_fp32mp2_mid      | 743.80 us (±23.01) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid      |  746.83 us (±8.52) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_1%   | CCCL_fp32mp2_mid      |  746.64 us (±6.62) |    9.52e-15 |       9.52e-15 | PASS    |
| RandomOutliers_5%   | CCCL_fp32mp2_mid      |  746.84 us (±5.25) |    9.52e-15 |       9.52e-15 | PASS    |
| Uniform             | CCCL_fp64emu_unp_mid  |  3.099 ms (±0.004) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid  |  3.100 ms (±0.013) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid  |  3.099 ms (±0.004) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid  |  3.099 ms (±0.003) |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform             | CCCL_fp64emu_unp_high |  7.395 ms (±0.012) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high |  7.403 ms (±0.009) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_high |  7.420 ms (±0.006) |    9.24e-16 |       9.24e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_high |  7.454 ms (±0.006) |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform             | BFP64_Horner_58b      |  614.81 us (±1.58) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_0.1% | BFP64_Horner_58b      |  1.081 ms (±0.000) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_1%   | BFP64_Horner_58b      |  2.432 ms (±0.002) |    9.82e-16 |       9.82e-16 | PASS    |
| RandomOutliers_5%   | BFP64_Horner_58b      |  3.623 ms (±0.002) |    7.25e-16 |       7.25e-16 | PASS    |
| Uniform             | BFP64_PS_58b          |  540.71 us (±0.86) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_PS_58b          |  1.012 ms (±0.001) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_1%   | BFP64_PS_58b          |  2.398 ms (±0.002) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_5%   | BFP64_PS_58b          |  3.618 ms (±0.004) |    8.70e-16 |       8.70e-16 | PASS    |
| Uniform             | BFP64_DualPipe        |  486.86 us (±5.95) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe        |  934.46 us (±1.58) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe        |  2.128 ms (±0.005) |    1.06e-15 |       1.06e-15 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe        |  3.102 ms (±0.010) |    8.70e-16 |       8.70e-16 | PASS    |
| Uniform             | TC_FP64_32lane        |  1.245 ms (±0.010) |    1.06e-15 |       1.06e-15 | PASS    |

### Workloads bench_stencil27 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method                 |          GPU Time | Max Hybrid Err | Verdict |
| ------------------- | ---------------------- | ----------------: | -------------: | ------- |
| Smooth              | Native_FP64_ZStream    | 1.878 ms (±0.001) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_ZStream    | 1.876 ms (±0.000) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_ZStream    | 1.876 ms (±0.000) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_ZStream    | 1.875 ms (±0.000) |       0.00e+00 | PASS    |
| Smooth              | uFP64_ZStream          | 3.092 ms (±0.002) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_ZStream          | 3.094 ms (±0.001) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_ZStream          | 3.096 ms (±0.006) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_ZStream          | 3.087 ms (±0.008) |       0.00e+00 | PASS    |
| Smooth              | uFP64_ZStream_DualPipe | 1.815 ms (±0.002) |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 1.815 ms (±0.001) |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_ZStream_DualPipe | 1.816 ms (±0.007) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_ZStream_DualPipe | 1.815 ms (±0.008) |       0.00e+00 | PASS    |
| Smooth              | CCCL_fp64emu_unp_mid   | 2.844 ms (±0.008) |       3.89e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid   | 2.845 ms (±0.004) |       8.73e-16 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid   | 2.848 ms (±0.002) |       9.52e-16 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid   | 2.849 ms (±0.007) |       1.10e-15 | PASS    |
| Smooth              | BFP64_ZStream_58b      | 705.96 us (±3.83) |       1.67e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_ZStream_58b      | 4.321 ms (±0.006) |       1.67e-15 | PASS    |
| RandomOutliers_1%   | BFP64_ZStream_58b      | 4.700 ms (±0.008) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | BFP64_ZStream_58b      | 4.702 ms (±0.007) |       0.00e+00 | PASS    |
| Smooth              | BFP64_DualPipe         | 655.81 us (±7.37) |       1.67e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe         | 3.742 ms (±0.020) |       1.67e-15 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe         | 4.010 ms (±0.020) |       0.00e+00 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe         | 4.010 ms (±0.013) |       0.00e+00 | PASS    |
| Smooth              | TC_FP64_ZStream        | 854.35 us (±7.11) |       9.09e-16 | PASS    |

### Workloads bench_nbody (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method               |           GPU Time | Max Rel Err | Verdict |
| ------------------- | -------------------- | -----------------: | ----------: | ------- |
| Uniform             | Native_FP64_Tiled    | 23.046 ms (±0.008) |    0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Tiled    | 23.033 ms (±0.000) |    0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64_Tiled    | 23.034 ms (±0.000) |    0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64_Tiled    | 23.033 ms (±0.000) |    0.00e+00 | PASS    |
| Uniform             | Native_FP64_Cubic    | 17.266 ms (±0.008) |    3.27e-11 | PASS    |
| RandomOutliers_0.1% | Native_FP64_Cubic    | 17.266 ms (±0.000) |    1.46e-12 | PASS    |
| RandomOutliers_1%   | Native_FP64_Cubic    | 17.266 ms (±0.000) |    1.44e-11 | PASS    |
| RandomOutliers_5%   | Native_FP64_Cubic    | 17.266 ms (±0.000) |    9.68e-12 | PASS    |
| Uniform             | uFP64_SplitK         | 16.628 ms (±0.244) |    3.29e-11 | PASS    |
| RandomOutliers_0.1% | uFP64_SplitK         | 16.637 ms (±0.155) |    1.80e-12 | PASS    |
| RandomOutliers_1%   | uFP64_SplitK         | 16.645 ms (±0.107) |    1.55e-11 | PASS    |
| RandomOutliers_5%   | uFP64_SplitK         | 16.662 ms (±0.089) |    9.83e-12 | PASS    |
| Uniform             | DF64_Opt_48b_Tiled   |  4.067 ms (±0.021) |    7.21e-09 | FAIL    |
| RandomOutliers_0.1% | DF64_Opt_48b_Tiled   |  4.067 ms (±0.019) |    6.99e-09 | FAIL    |
| RandomOutliers_1%   | DF64_Opt_48b_Tiled   |  4.072 ms (±0.018) |    1.64e-08 | FAIL    |
| RandomOutliers_5%   | DF64_Opt_48b_Tiled   |  4.072 ms (±0.020) |    3.02e-08 | FAIL    |
| Uniform             | CCCL_fp32mp2_mid     |  3.959 ms (±0.050) |    6.45e-10 | FAIL    |
| RandomOutliers_0.1% | CCCL_fp32mp2_mid     |  3.956 ms (±0.034) |    9.80e-11 | FAIL    |
| RandomOutliers_1%   | CCCL_fp32mp2_mid     |  3.957 ms (±0.031) |    8.78e-10 | FAIL    |
| RandomOutliers_5%   | CCCL_fp32mp2_mid     |  3.968 ms (±0.029) |    2.21e-10 | FAIL    |
| Uniform             | CCCL_fp64emu_unp_mid | 30.840 ms (±0.003) |    1.09e-11 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 30.830 ms (±0.002) |    1.67e-12 | PASS    |
| RandomOutliers_1%   | CCCL_fp64emu_unp_mid | 30.829 ms (±0.001) |    1.98e-11 | PASS    |
| RandomOutliers_5%   | CCCL_fp64emu_unp_mid | 30.828 ms (±0.001) |    1.68e-11 | PASS    |
| Uniform             | BFP64_Cubic_58b      |  3.540 ms (±0.033) |    4.10e-11 | PASS    |
| RandomOutliers_0.1% | BFP64_Cubic_58b      |  6.898 ms (±0.035) |    1.84e-12 | PASS    |
| RandomOutliers_1%   | BFP64_Cubic_58b      | 14.713 ms (±0.071) |    4.46e-12 | PASS    |
| RandomOutliers_5%   | BFP64_Cubic_58b      | 16.843 ms (±0.070) |    1.19e-11 | PASS    |
| Uniform             | BFP64_DualPipe       |  3.581 ms (±0.026) |    1.59e-11 | PASS    |
| RandomOutliers_0.1% | BFP64_DualPipe       |  6.934 ms (±0.019) |    2.17e-12 | PASS    |
| RandomOutliers_1%   | BFP64_DualPipe       | 15.031 ms (±0.014) |    3.38e-11 | PASS    |
| RandomOutliers_5%   | BFP64_DualPipe       | 16.469 ms (±0.023) |    1.27e-11 | PASS    |

### Workloads bench_fir64 (from bench_workloads, median ± half-range over 3 runs)

| Input               | Method               |           GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ------------------- | -------------------- | -----------------: | ----------: | -------------: | ------- |
| Smooth              | Native_FP64          |  4.388 ms (±0.001) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | Native_FP64          |  4.386 ms (±0.000) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | Native_FP64          |  4.386 ms (±0.001) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | Native_FP64          |  4.386 ms (±0.001) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | uFP64                |  5.587 ms (±0.010) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64                |  5.685 ms (±0.019) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64                |  5.780 ms (±0.006) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64                |  5.975 ms (±0.006) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | uFP64_DualPipe       |  3.069 ms (±0.036) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_0.1% | uFP64_DualPipe       |  3.090 ms (±0.036) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_1%   | uFP64_DualPipe       |  3.152 ms (±0.034) |    0.00e+00 |       0.00e+00 | PASS    |
| RandomOutliers_5%   | uFP64_DualPipe       |  3.256 ms (±0.027) |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth              | TF72_Kouya26_72b     | 58.193 ms (±0.001) |    4.06e-11 |       8.88e-16 | PASS    |
| RandomOutliers_0.1% | TF72_Kouya26_72b     | 58.192 ms (±0.000) |    4.06e-11 |       6.69e-14 | PASS    |
| Smooth              | CCCL_fp64emu_unp_mid |  6.136 ms (±0.039) |    4.05e-11 |       8.88e-16 | PASS    |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |  6.131 ms (±0.040) |    4.05e-11 |       6.68e-14 | PASS    |
| Smooth              | BFP64_58b            |  1.076 ms (±0.011) |    2.69e-09 |       1.11e-15 | PASS    |
| RandomOutliers_0.1% | BFP64_58b            |  6.554 ms (±0.040) |    2.69e-09 |       1.11e-15 | PASS    |
| RandomOutliers_1%   | BFP64_58b            |  9.232 ms (±0.038) |    1.41e-13 |       5.55e-16 | PASS    |
| Smooth              | TC_FP64_MMA_S8       |  673.27 us (±7.42) |    4.52e-10 |       8.88e-16 | PASS    |
| Smooth              | Ozaki2_CRT_S8        |  717.62 us (±9.61) |    6.40e-11 |       8.88e-16 | PASS    |
| Smooth              | DualPipe_TC_Nat      | 655.63 us (±10.81) |    4.52e-10 |       8.88e-16 | PASS    |

### CCCL lib bench_cccl_lib_ops (from bench_cccl_lib, median ± half-range over 3 runs)

| Op    |          GPU Time |         Elem/s |
| ----- | ----------------: | -------------: |
| add   | 2.895 ms (±0.000) | 101.4 G (±0.0) |
| mul   | 2.408 ms (±0.000) | 121.9 G (±0.0) |
| fma   | 5.773 ms (±0.002) |  50.9 G (±0.0) |
| div   | 1.101 ms (±0.005) |  66.6 G (±0.3) |
| sqrt  | 1.191 ms (±0.003) |  61.6 G (±0.2) |
| rsqrt | 2.307 ms (±0.002) |  31.8 G (±0.0) |

### CCCL lib bench_cccl_lib_minimd (from bench_cccl_lib, median ± half-range over 3 runs)

| Workload |            GPU Time |
| -------- | ------------------: |
| LJ_32k   |  95.441 ms (±0.009) |
| EAM_32k  | 174.123 ms (±0.178) |

### CCCL lib bench_cccl_lib_npb_ep (from bench_cccl_lib, median ± half-range over 3 runs)

| Class |            GPU Time |       Elem/s |
| ----- | ------------------: | -----------: |
| B     | 456.451 ms (±0.119) | 4.7 G (±0.0) |

### CCCL lib bench_cccl_lib_chaotic_ode (from bench_cccl_lib, median ± half-range over 3 runs)

|             GPU Time |
| -------------------: |
| 1881.000 ms (±0.500) |

### CCCL lib bench_cccl_lib_stiff_ode (from bench_cccl_lib, median ± half-range over 3 runs)

| Problem   | Cells |            GPU Time |
| --------- | ----: | ------------------: |
| E5        | 16384 | 240.229 ms (±0.002) |
| Robertson | 16384 |  88.712 ms (±0.000) |
| E5        | 65536 | 868.558 ms (±0.053) |
| Robertson | 65536 | 270.704 ms (±0.020) |

### CCCL lib bench_cccl_lib_orient2d (from bench_cccl_lib, median ± half-range over 3 runs)

| Input             | TwoSum |          GPU Time |       Elem/s | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------: | -----------: | ----------: | ------- |
| Random            | inline | 4.372 ms (±0.000) | 0.2 G (±0.0) |           0 | PASS    |
| NearCollinear     | inline | 4.374 ms (±0.000) | 0.2 G (±0.0) |        2954 | FAIL    |
| WideNearCollinear | inline | 4.629 ms (±0.000) | 0.2 G (±0.0) |           0 | PASS    |
| Random            | call   | 7.809 ms (±0.001) | 0.1 G (±0.0) |           0 | PASS    |
| NearCollinear     | call   | 7.813 ms (±0.002) | 0.1 G (±0.0) |        2954 | FAIL    |
| WideNearCollinear | call   | 7.871 ms (±0.003) | 0.1 G (±0.0) |           0 | PASS    |

### Ablation ablation_minimd (from bench_ablation, median ± half-range over 3 runs)

| Workload | Method              |            GPU Time | vs uFP64 |       Exact | Bit-Exact |
| -------- | ------------------- | ------------------: | -------: | ----------: | --------- |
| LJ_32k   | `Native_FP64`       |  45.690 ms (±0.015) |    1.46x | 32000/32000 | yes       |
| EAM_32k  | `Native_FP64`       |  77.921 ms (±0.012) |    1.33x | 32000/32000 | yes       |
| LJ_32k   | `uFP64`             |  31.272 ms (±0.258) |    1.00x | 32000/32000 | yes       |
| EAM_32k  | `uFP64`             |  58.406 ms (±0.263) |    1.00x | 32000/32000 | yes       |
| LJ_32k   | `uFP64_Packed`      |  71.593 ms (±0.026) |    2.29x | 32000/32000 | yes       |
| EAM_32k  | `uFP64_Packed`      | 128.266 ms (±0.025) |    2.20x | 32000/32000 | yes       |
| LJ_32k   | `CCCL_fp64emu_high` |  72.146 ms (±0.164) |    2.31x | 32000/32000 | yes       |
| EAM_32k  | `CCCL_fp64emu_high` | 142.243 ms (±0.292) |    2.44x | 32000/32000 | yes       |
| LJ_32k   | `SoftFloat`         |  85.586 ms (±0.157) |    2.74x | 32000/32000 | yes       |
| EAM_32k  | `SoftFloat`         | 141.022 ms (±0.332) |    2.41x | 32000/32000 | yes       |

### Ablation ablation_burrau (from bench_ablation, median ± half-range over 3 runs)

| Method              |             GPU Time | vs uFP64 |       Exact | Bit-Exact |
| ------------------- | -------------------: | -------: | ----------: | --------- |
| `Native_FP64`       |  614.704 ms (±0.085) |    1.19x | 16384/16384 | yes       |
| `uFP64`             |  514.888 ms (±2.128) |    1.00x | 16384/16384 | yes       |
| `uFP64_Packed`      | 1118.000 ms (±0.000) |    2.17x | 16384/16384 | yes       |
| `CCCL_fp64emu_high` | 1531.000 ms (±5.000) |    2.97x | 16384/16384 | yes       |
| `SoftFloat_Inline`  | 1918.000 ms (±0.500) |    3.73x | 16384/16384 | yes       |

### Ablation ablation_npb_ep (from bench_ablation, median ± half-range over 3 runs)

| Method              |            GPU Time | vs uFP64 | Sum Err | Bit-Exact |
| ------------------- | ------------------: | -------: | ------: | --------- |
| `Native_FP64`       | 238.311 ms (±0.021) |    1.77x | 4.5e-13 | yes       |
| `uFP64`             | 134.762 ms (±0.799) |    1.00x | 4.5e-13 | yes       |
| `uFP64_Packed`      | 268.444 ms (±1.484) |    1.99x | 4.5e-13 | yes       |
| `CCCL_fp64emu_high` | 354.479 ms (±1.235) |    2.63x | 4.5e-13 | yes       |
| `SoftFloat`         | 429.299 ms (±3.222) |    3.19x | 4.5e-13 | yes       |

### Ablation ablation_stiff_ode (from bench_ablation, median ± half-range over 3 runs)

| Problem   | Method              |             GPU Time | vs uFP64 |       Exact | Bit-Exact |
| --------- | ------------------- | -------------------: | -------: | ----------: | --------- |
| Robertson | `Native_FP64`       |  130.863 ms (±0.213) |    1.23x | 65536/65536 | yes       |
| E5        | `Native_FP64`       |  337.236 ms (±0.020) |    0.91x | 65536/65536 | yes       |
| Robertson | `uFP64`             |  106.787 ms (±0.321) |    1.00x | 65536/65536 | yes       |
| E5        | `uFP64`             |  369.303 ms (±0.250) |    1.00x | 65536/65536 | yes       |
| Robertson | `uFP64_AoS`         |  108.112 ms (±0.048) |    1.01x | 65536/65536 | yes       |
| E5        | `uFP64_AoS`         |  366.998 ms (±0.069) |    0.99x | 65536/65536 | yes       |
| Robertson | `uFP64_Packed`      |  366.280 ms (±1.163) |    3.43x | 65536/65536 | yes       |
| E5        | `uFP64_Packed`      | 1204.000 ms (±2.000) |    3.26x | 65536/65536 | yes       |
| Robertson | `CCCL_fp64emu_high` |  257.325 ms (±0.107) |    2.41x | 65536/65536 | yes       |
| E5        | `CCCL_fp64emu_high` |  886.839 ms (±1.700) |    2.40x | 65536/65536 | yes       |
| Robertson | `SoftFloat`         |  255.302 ms (±0.014) |    2.39x | 65536/65536 | yes       |
| E5        | `SoftFloat`         |  890.073 ms (±0.203) |    2.41x | 65536/65536 | yes       |

### Ablation ablation_orient2d (from bench_ablation, median ± half-range over 3 runs)

| Method              |          GPU Time | vs uFP64 | Wrong | Bit-Exact |
| ------------------- | ----------------: | -------: | ----: | --------- |
| `Native_FP64`       | 1.891 ms (±0.001) |    0.89x |     0 | yes       |
| `uFP64`             | 2.124 ms (±0.000) |    1.00x |     0 | yes       |
| `uFP64_Packed`      | 5.359 ms (±0.023) |    2.52x |     0 | yes       |
| `CCCL_fp64emu_high` | 3.936 ms (±0.002) |    1.85x |  2954 | no        |
| `SoftFloat`         | 3.263 ms (±0.001) |    1.54x |     0 | yes       |

### Ablation kernel resources (from ablation_resources.md)

| Workload                            | Policy              | Block | Regs | Stack (B) | Local (B) | SMEM (B) | CMEM[0] (B) | SASS Insn | FP64 Opc | Theo Occ (warps) |
| ----------------------------------- | ------------------- | ----: | ---: | --------: | --------: | -------: | ----------: | --------: | -------: | ---------------: |
| Burrau_Yoshida4                     | `uFP64`             |   128 |   92 |         0 |         0 |        0 |         376 |      8222 |        0 |      20/48 (42%) |
| Burrau_Yoshida4                     | `uFP64_Packed`      |   128 |  102 |         0 |         0 |        0 |         376 |     14247 |        0 |      16/48 (33%) |
| NPB_EP_B                            | `uFP64`             |   256 |   66 |         0 |         0 |        0 |         360 |      4975 |        0 |      24/48 (50%) |
| NPB_EP_B                            | `uFP64_Packed`      |   256 |   69 |         0 |         0 |        0 |         360 |      7943 |        0 |      24/48 (50%) |
| NPB_EP_B                            | `SoftFloat`         |   256 |   59 |         0 |         0 |        0 |         360 |      3036 |        0 |      32/48 (67%) |
| miniMD_k_build_neighbors[gs=0]      | `Native_FP64`       |    64 |   40 |         0 |         0 |        0 |         500 |       405 |       48 |      32/48 (67%) |
| miniMD_k_build_neighbors[gs=0]      | `uFP64`             |    64 |   87 |         0 |         0 |        0 |         500 |      3710 |        0 |      22/48 (46%) |
| miniMD_k_build_neighbors[gs=0]      | `uFP64_Packed`      |    64 |  107 |         0 |         0 |        0 |         500 |      5129 |        0 |      18/48 (38%) |
| miniMD_k_build_neighbors[gs=0]      | `CCCL_fp64emu_high` |    64 |   62 |         0 |         0 |        0 |         500 |      1695 |        0 |      32/48 (67%) |
| miniMD_k_build_neighbors[gs=0]      | `SoftFloat`         |    64 |   58 |         0 |         0 |        0 |         500 |      2268 |        0 |      32/48 (67%) |
| miniMD_k_build_neighbors[gs=1]      | `Native_FP64`       |    64 |   46 |         0 |         0 |        0 |         500 |       416 |       48 |      32/48 (67%) |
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
| miniMD_k_force_eam_force[ev=0,gs=1] | `Native_FP64`       |    64 |   64 |         0 |         0 |        0 |         508 |       373 |       92 |      32/48 (67%) |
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
| miniMD_k_force_eam_force[ev=1]      | `SoftFloat`         |    64 |   72 |         0 |         0 |        0 |         508 |      3354 |        0 |      28/48 (58%) |
| miniMD_k_force_eam_rho[ev=0,gs=1]   | `Native_FP64`       |    64 |   37 |         0 |         0 |        0 |         504 |       471 |      119 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=0,gs=1]   | `uFP64`             |    64 |   80 |        32 |         0 |        0 |         504 |      5306 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `Native_FP64`       |    64 |   35 |         0 |         0 |        0 |         504 |       461 |      119 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=0]        | `uFP64`             |    64 |   80 |         0 |         0 |        0 |         504 |      5242 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `uFP64_Packed`      |    64 |   80 |         0 |         0 |        0 |         504 |      8099 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=0]        | `CCCL_fp64emu_high` |    64 |   47 |         0 |         0 |        0 |         504 |      4412 |        2 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=0]        | `SoftFloat`         |    64 |   52 |         0 |         0 |        0 |         504 |      2712 |        0 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=1,gs=1]   | `Native_FP64`       |    64 |   37 |         0 |         0 |        0 |         504 |       481 |      122 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=1,gs=1]   | `uFP64`             |    64 |   80 |        32 |         0 |        0 |         504 |      5742 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `Native_FP64`       |    64 |   35 |         0 |         0 |        0 |         504 |       471 |      122 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=1]        | `uFP64`             |    64 |   80 |         0 |         0 |        0 |         504 |      5671 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `uFP64_Packed`      |    64 |   80 |         0 |         0 |        0 |         504 |      8736 |        0 |      24/48 (50%) |
| miniMD_k_force_eam_rho[ev=1]        | `CCCL_fp64emu_high` |    64 |   48 |         0 |         0 |        0 |         504 |      5172 |        2 |      32/48 (67%) |
| miniMD_k_force_eam_rho[ev=1]        | `SoftFloat`         |    64 |   52 |         0 |         0 |        0 |         504 |      2734 |        0 |      32/48 (67%) |
| miniMD_k_force_lj[ev=0,gs=1]        | `Native_FP64`       |    64 |   40 |         0 |         0 |        0 |         504 |       440 |      124 |      32/48 (67%) |
| miniMD_k_force_lj[ev=0,gs=1]        | `uFP64`             |    64 |   80 |        48 |         0 |        0 |         504 |      5709 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `Native_FP64`       |    64 |   38 |         0 |         0 |        0 |         504 |       436 |      124 |      32/48 (67%) |
| miniMD_k_force_lj[ev=0]             | `uFP64`             |    64 |   80 |         8 |         0 |        0 |         504 |      5706 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `uFP64_Packed`      |    64 |   80 |       104 |         0 |        0 |         504 |      8759 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=0]             | `SoftFloat`         |    64 |   56 |         0 |         0 |        0 |         504 |      2748 |        0 |      32/48 (67%) |
| miniMD_k_force_lj[ev=1,gs=1]        | `Native_FP64`       |    64 |   48 |         0 |         0 |        0 |         504 |       543 |      149 |      32/48 (67%) |
| miniMD_k_force_lj[ev=1,gs=1]        | `uFP64`             |    64 |   80 |       112 |         0 |        0 |         504 |      6646 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `Native_FP64`       |    64 |   44 |         0 |         0 |        0 |         504 |       535 |      149 |      32/48 (67%) |
| miniMD_k_force_lj[ev=1]             | `uFP64`             |    64 |   80 |        48 |         0 |        0 |         504 |      6686 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `uFP64_Packed`      |    64 |   80 |       152 |         0 |        0 |         504 |     10695 |        0 |      24/48 (50%) |
| miniMD_k_force_lj[ev=1]             | `SoftFloat`         |    64 |   62 |         0 |         0 |        0 |         504 |      2903 |        0 |      32/48 (67%) |
| miniMD_k_initial_integrate          | `Native_FP64`       |   256 |   40 |         0 |         0 |        0 |         480 |        68 |       18 |     48/48 (100%) |
| miniMD_k_initial_integrate          | `uFP64`             |   256 |   62 |         0 |         0 |        0 |         480 |      3788 |        0 |      32/48 (67%) |
| miniMD_k_initial_integrate          | `uFP64_Packed`      |   256 |   48 |         0 |         0 |        0 |         480 |      4776 |        0 |      40/48 (83%) |
| miniMD_k_initial_integrate          | `CCCL_fp64emu_high` |   256 |   48 |         0 |         0 |        0 |         480 |      2488 |        0 |      40/48 (83%) |
| miniMD_k_initial_integrate          | `SoftFloat`         |   256 |   48 |         0 |         0 |        0 |         480 |      1945 |        0 |      40/48 (83%) |
| orient2d_inline                     | `Native_FP64`       |   256 |   36 |         0 |         0 |        0 |         372 |       513 |      441 |     48/48 (100%) |
| orient2d_inline                     | `uFP64`             |   256 |   78 |         0 |         0 |        0 |         372 |     31686 |        0 |      24/48 (50%) |
| orient2d_inline                     | `uFP64_Packed`      |   256 |   78 |         0 |         0 |        0 |         372 |     75510 |        0 |      24/48 (50%) |
| orient2d_inline                     | `CCCL_fp64emu_high` |   256 |   91 |         0 |         0 |        0 |         372 |     44117 |        0 |      16/48 (33%) |
| orient2d_inline                     | `SoftFloat`         |   256 |   60 |         0 |         0 |        0 |         372 |      4764 |        0 |      32/48 (67%) |

### Sound Neural Network Verification (from bench_nn_verify, median ± half-range over 3 runs)

| Workload            | Method                |             GPU Time | vs GPUPoly | vs Rump | vs Unsound |           Verified | FalseVerif | SoundViol |     MeanGap |
| ------------------- | --------------------- | -------------------: | ---------: | ------: | ---------: | -----------------: | ---------: | --------: | ----------: |
| MSCN_2048d_BaB2048  | `Exact_TC_uFP64_Intv` |   84.421 ms (±0.078) |     22.48x |  17.69x |     11.84x | 2048/2048 (100.0%) |          0 |         0 |  0.00018941 |
| MSCN_2048d_DeepPoly | `Exact_TC_uFP64_Intv` |  124.879 ms (±0.882) |     18.99x |  13.92x |      9.39x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `Exact_TC_uFP64_Intv` |    9.841 ms (±0.077) |     16.56x |  20.60x |     13.14x |   512/512 (100.0%) |          0 |         0 |  5.5955e-15 |
| MSCN_2048d_BaB2048  | `GPUPoly_Scalar_FP64` | 1898.000 ms (±0.000) |      1.00x |   0.79x |      0.53x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `GPUPoly_Scalar_FP64` | 2372.000 ms (±0.000) |      1.00x |   0.73x |      0.49x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `GPUPoly_Scalar_FP64` |  162.958 ms (±0.010) |      1.00x |   1.24x |      0.79x |       0/512 (0.0%) |          0 |         0 |    0.010805 |
| MSCN_2048d_BaB2048  | `Rump_cuBLAS_FP64`    | 1493.000 ms (±0.000) |      1.27x |   1.00x |      0.67x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `Rump_cuBLAS_FP64`    | 1738.000 ms (±0.000) |      1.36x |   1.00x |      0.67x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `Rump_cuBLAS_FP64`    |  202.714 ms (±0.001) |      0.80x |   1.00x |      0.64x |       0/512 (0.0%) |          0 |         0 |      3.5608 |
| MSCN_2048d_BaB2048  | `cuBLAS_FP64_Unsound` |  999.770 ms (±0.004) |      1.90x |   1.49x |      1.00x | 2048/2048 (100.0%) |          0 |         0 |   0.0001894 |
| MSCN_2048d_DeepPoly | `cuBLAS_FP64_Unsound` | 1172.000 ms (±0.000) |      2.02x |   1.48x |      1.00x |        3/8 (37.5%) |          0 |         0 |     0.11819 |
| IllCond_Soundness   | `cuBLAS_FP64_Unsound` |  129.341 ms (±0.001) |      1.26x |   1.57x |      1.00x |    506/512 (98.8%) |        227 |       499 | -6.5727e-08 |
