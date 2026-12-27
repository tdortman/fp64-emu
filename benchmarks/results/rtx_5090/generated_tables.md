### DGEMM (N = 4096, from bench_dgemm.md)

| Method                    | Dist      |  GPU Time | ExactMatch |            ExactULP | ExactFrobErr | GradeARatio | KOrderExact |
| ------------------------- | --------- | --------: | ---------- | ------------------: | -----------: | ----------: | ----------- |
| `cuBLAS_Native_FP64`      | Uniform   | 80.482 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `cuBLAS_Native_FP64`      | WideRange | 80.756 ms | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |
| `cuBLAS_Native_FP64`      | DiagScale | 80.746 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `cuBLAS_Bal_Native_FP64`  | Uniform   | 81.268 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `cuBLAS_Bal_Native_FP64`  | WideRange | 81.266 ms | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |
| `cuBLAS_Bal_Native_FP64`  | DiagScale | 81.267 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `cuBLAS_FP64_Emu_Dynamic` | Uniform   |  7.326 ms | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |
| `cuBLAS_FP64_Emu_Dynamic` | WideRange | 80.864 ms | no         |          2570304580 |     2.08e-15 |    2.67e+00 | no          |
| `cuBLAS_FP64_Emu_Dynamic` | DiagScale | 80.868 ms | no         |            95100722 |     2.08e-15 |    2.61e+00 | no          |
| `cuBLAS_Bal_Emu_Dynamic`  | Uniform   |  7.840 ms | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |
| `cuBLAS_Bal_Emu_Dynamic`  | WideRange |  7.852 ms | no         |                  42 |     8.11e-17 |    6.59e-02 | no          |
| `cuBLAS_Bal_Emu_Dynamic`  | DiagScale |  7.867 ms | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |
| `cuBLAS_FP64_Emu_Fixed55` | Uniform   |  4.472 ms | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |
| `cuBLAS_FP64_Emu_Fixed55` | WideRange |  3.992 ms | no         | 9252964132471780675 |     9.84e-01 |    4.98e+14 | no          |
| `cuBLAS_FP64_Emu_Fixed55` | DiagScale |  4.314 ms | no         | 9256933786363036165 |     5.18e-01 |    2.57e+14 | no          |
| `cuBLAS_FP64_Emu_Fixed64` | Uniform   |  5.620 ms | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |
| `cuBLAS_FP64_Emu_Fixed64` | WideRange |  5.611 ms | no         | 9219256747677602438 |     2.21e-02 |    1.54e+13 | no          |
| `cuBLAS_FP64_Emu_Fixed64` | DiagScale |  5.654 ms | no         | 9232785140544260605 |     6.80e-02 |    3.88e+13 | no          |
| `cuBLAS_FP64_Emu_Fixed72` | Uniform   |  7.423 ms | no         |                   1 |     8.16e-17 |    6.59e-02 | no          |
| `cuBLAS_FP64_Emu_Fixed72` | WideRange |  7.439 ms | no         | 9141832146177546933 |     8.66e-05 |    5.82e+10 | no          |
| `cuBLAS_FP64_Emu_Fixed72` | DiagScale |  7.460 ms | no         | 9154834301217070435 |     2.66e-04 |    1.64e+11 | no          |
| `cuBLAS_Bal_Emu_Fixed55`  | Uniform   |  4.973 ms | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |
| `cuBLAS_Bal_Emu_Fixed55`  | WideRange |  4.975 ms | no         |              105009 |     8.11e-17 |    6.59e-02 | no          |
| `cuBLAS_Bal_Emu_Fixed55`  | DiagScale |  4.983 ms | no         |                   1 |     8.11e-17 |    6.60e-02 | no          |
| `Native_FP64`             | Uniform   | 70.813 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `Native_FP64`             | WideRange | 70.812 ms | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |
| `Native_FP64`             | DiagScale | 70.801 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `uFP64`                   | Uniform   | 92.300 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `uFP64`                   | WideRange | 92.935 ms | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |
| `uFP64`                   | DiagScale | 93.187 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `uFP64_Pure`              | Uniform   | 94.989 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `uFP64_Pure`              | WideRange | 95.088 ms | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |
| `uFP64_Pure`              | DiagScale | 95.003 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `DualPipe_BitExact`       | Uniform   | 54.461 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `DualPipe_BitExact`       | WideRange | 54.478 ms | no         |          2570304580 |     2.14e-15 |    2.67e+00 | yes         |
| `DualPipe_BitExact`       | DiagScale | 54.440 ms | no         |            95100722 |     2.14e-15 |    2.61e+00 | yes         |
| `GradeA_TC_uFP64`         | Uniform   |  6.239 ms | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |
| `GradeA_TC_uFP64`         | WideRange |  6.259 ms | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |
| `GradeA_TC_uFP64`         | DiagScale |  6.231 ms | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |
| `Exact_TC_uFP64`          | Uniform   |  6.379 ms | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |
| `Exact_TC_uFP64`          | WideRange |  6.401 ms | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |
| `Exact_TC_uFP64`          | DiagScale |  6.374 ms | yes        |                   0 |     0.00e+00 |    0.00e+00 | no          |

### DGEMM Demmel 2b/2c (N = 1024, from bench_dgemm.md)

| Method                    | Dist      |   GPU Time | ExactMatch |            ExactULP | GradeARatio |
| ------------------------- | --------- | ---------: | ---------- | ------------------: | ----------: |
| `cuBLAS_Native_FP64`      | Demmel_2b |   1.312 ms | no         |                   7 |    4.89e+00 |
| `cuBLAS_Native_FP64`      | Demmel_2c |   1.313 ms | no         |              575398 |    1.81e+00 |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2b |   1.353 ms | no         |                   7 |    4.89e+00 |
| `cuBLAS_Bal_Native_FP64`  | Demmel_2c |   1.353 ms | no         |              575398 |    1.81e+00 |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2b |   1.409 ms | no         |                  11 |    6.34e+00 |
| `cuBLAS_FP64_Emu_Dynamic` | Demmel_2c |   1.409 ms | no         |             1771590 |    2.47e+00 |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2b |   1.441 ms | no         |                  11 |    6.34e+00 |
| `cuBLAS_Bal_Emu_Dynamic`  | Demmel_2c |   1.441 ms | no         |             1771590 |    2.47e+00 |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2b | 175.544 us | no         |    2189185967831364 |    1.20e+15 |
| `cuBLAS_FP64_Emu_Fixed55` | Demmel_2c | 175.283 us | no         | 9299460800117310732 |    4.47e+14 |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2b | 244.759 us | no         |      54512298329158 |    4.92e+13 |
| `cuBLAS_FP64_Emu_Fixed64` | Demmel_2c | 244.789 us | no         | 9219611030913925198 |    6.02e+13 |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2b | 349.406 us | no         |        170113521696 |    1.36e+11 |
| `cuBLAS_FP64_Emu_Fixed72` | Demmel_2c | 349.248 us | no         | 9138483877735346903 |    2.06e+11 |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2b | 202.582 us | no         |    2189185967831364 |    1.20e+15 |
| `cuBLAS_Bal_Emu_Fixed55`  | Demmel_2c | 202.876 us | no         | 9300941792904889573 |    4.60e+14 |
| `Native_FP64`             | Demmel_2b |   1.280 ms | no         |                  32 |    1.90e+01 |
| `Native_FP64`             | Demmel_2c |   1.280 ms | no         |             2961475 |    4.14e+00 |
| `uFP64`                   | Demmel_2b |   4.256 ms | no         |                  32 |    1.90e+01 |
| `uFP64`                   | Demmel_2c |   4.271 ms | no         |             2961475 |    4.14e+00 |
| `uFP64_Pure`              | Demmel_2b |   8.079 ms | no         |                  32 |    1.90e+01 |
| `uFP64_Pure`              | Demmel_2c |   8.907 ms | no         |             2961475 |    4.14e+00 |
| `DualPipe_BitExact`       | Demmel_2b |   2.200 ms | no         |                  32 |    1.90e+01 |
| `DualPipe_BitExact`       | Demmel_2c |   2.210 ms | no         |             2961475 |    4.14e+00 |
| `GradeA_TC_uFP64`         | Demmel_2b |  32.185 ms | yes        |                   0 |    0.00e+00 |
| `GradeA_TC_uFP64`         | Demmel_2c |  33.489 ms | yes        |                   0 |    0.00e+00 |
| `Exact_TC_uFP64`          | Demmel_2b |  33.827 ms | yes        |                   0 |    0.00e+00 |
| `Exact_TC_uFP64`          | Demmel_2c |  35.210 ms | yes        |                   0 |    0.00e+00 |

### Synthetic 3-band IPM LP (from bench_ipm.md)

| Backend                   | Status    | Iters | PrimalRes | DGEMM ms | Total ms | Speedup |
| ------------------------- | --------- | ----: | --------: | -------: | -------: | ------: |
| `cuBLAS_Native_FP64`      | CONVERGED |    24 |  9.24e-16 |  8392.74 |  8881.04 |   1.00x |
| `cuBLAS_FP64_Emu_Dynamic` | CONVERGED |    24 |  8.92e-16 |  5272.51 |  5750.27 |   1.54x |
| `cuBLAS_FP64_Emu_Fixed55` | STALLED   |    39 |  1.82e-01 |   738.44 |  1550.64 |       - |
| `DualPipe_BitExact`       | CONVERGED |    24 |  8.95e-16 |  6843.51 |  7327.35 |   1.21x |
| `Exact_TC_uFP64`          | CONVERGED |    24 |  9.01e-16 |   886.00 |  1364.05 |   6.51x |

### Scalar ops (Gop/s, from bench_ops.md)

| Method                      | `add` | `mul` | `fma` | `div` | `sqrt` | `rsqrt` |
| --------------------------- | ----: | ----: | ----: | ----: | -----: | ------: |
| `Native_FP64`               |   817 |   816 |   815 |   109 |    109 |     169 |
| `DF64_48b`                  |  2525 |  6779 |     - |     - |      - |       - |
| `CCCL_fp32mp2_mid`          |  4442 |  5998 |  3247 |  2716 |   2835 |    3109 |
| `TF72_72b`                  |  1101 |   967 |     - |     - |      - |       - |
| `uFP64_61b`                 |  2198 |  2949 |  1239 |     - |      - |       - |
| `uFP64_DualPipe`            |  2792 |  3035 |  1805 |   781 |      - |       - |
| `uFP64_Exact`               |  1215 |  1353 |   837 |   539 |    759 |    1035 |
| `uFP64_Exact_Pure`          |  1211 |  1348 |   843 |   537 |    758 |    1035 |
| `SoftFloat`                 |   494 |   542 |   302 |   245 |    337 |       - |
| `Mesa_float64`              |   489 |   523 |     - |     - |    187 |       - |
| `uFP64_Exact_DualPipe`      |  1812 |  2033 |  1460 |   583 |      - |       - |
| `BFP64_58b`                 | 26112 |  3364 |     - |     - |      - |       - |
| `CCCL_fp64emu_mid`          |   935 |  1375 |     - |     - |      - |       - |
| `CCCL_fp64emu_high`         |   533 |   560 |     - |   226 |    255 |     120 |
| `CCCL_fp64emu_unp_mid`      |  1155 |  2321 |     - |   255 |    282 |     142 |
| `CCCL_fp64emu_unp_high`     |   816 |  1192 |     - |     - |      - |       - |
| `TF64_Anchored`             |     - |  1956 |     - |     - |      - |       - |
| `TF64_DualPipe`             |     - |  2498 |     - |     - |      - |       - |
| `BFP64_DualPipe`            |     - |  4166 |  4896 |     - |      - |       - |
| `DF64_Kouya26_48b`          |     - |     - |  2907 |     - |      - |       - |
| `DF64_Opt_48b`              |     - |     - |  3067 |  2967 |      - |       - |
| `DF64_Lazy_48b`             |     - |     - |  4979 |     - |      - |       - |
| `CCCL_fp32mp2_low`          |     - |     - |  3643 |     - |      - |       - |
| `TF72_Kouya26_72b`          |     - |     - |   661 |     - |      - |       - |
| `BFP64_SplitAcc_58b`        |     - |     - |  4424 |     - |      - |       - |
| `TC_FP64_MMA_S8`            |     - |     - |  7368 |     - |      - |       - |
| `Ozaki2_CRT_S8`             |     - |     - | 29842 |     - |      - |       - |
| `Ozaki2_DualPipe`           |     - |     - | 29001 |     - |      - |       - |
| `TriPipe_TC_BFP_Native`     |     - |     - |  6428 |     - |      - |       - |
| `CCCL_fp64emu_mid_mad`      |     - |     - |   438 |     - |      - |       - |
| `CCCL_fp64emu_high_fma`     |     - |     - |   250 |     - |      - |       - |
| `CCCL_fp64emu_unp_mid_mad`  |     - |     - |   789 |     - |      - |       - |
| `CCCL_fp64emu_unp_mid_fma`  |     - |     - |   331 |     - |      - |       - |
| `CCCL_fp64emu_unp_high_fma` |     - |     - |   332 |     - |      - |       - |
| `uFP64_Cubic_60b`           |     - |     - |     - |   736 |   1057 |    1083 |

### Transcendentals vs Native_FP64 (from bench_ops.md)

| Domain | Method             | Ops |  Min Speedup |   Max Speedup |
| ------ | ------------------ | --: | -----------: | ------------: |
| Narrow | `uFP64_Exact`      |  19 | 1.70x (tanh) |  7.44x (erfc) |
| Narrow | `uFP64_Exact_Pure` |  19 | 1.69x (tanh) |  7.37x (erfc) |
| Wide   | `uFP64_Exact`      |  19 |  1.04x (sin) | 3.96x (log1p) |
| Wide   | `uFP64_Exact_Pure` |  19 |  1.04x (sin) | 3.39x (log1p) |

### NPB EP (from bench_npb_ep.md)

| Method                  |   GPU Time |
| ----------------------- | ---------: |
| Native_FP64_libm        |  77.505 ms |
| Native_FP64             |  74.348 ms |
| uFP64                   |  36.088 ms |
| uFP64_pure              |  36.350 ms |
| uFP64_DualPipe          |  29.701 ms |
| SoftFloat               | 134.826 ms |
| uFP64_fast              |  29.578 ms |
| DF64_48b                |   8.672 ms |
| DF64_48b_fdlibm         |  11.469 ms |
| CCCL_fp32mp2_mid        |   6.345 ms |
| CCCL_fp32mp2_mid_fdlibm |  10.106 ms |
| CCCL_fp64emu_high       | 104.214 ms |
| CCCL_fp64emu_unp_mid    |  44.386 ms |
| CCCL_fp64emu_unp_high   |  70.842 ms |

### Stiff ODE (from bench_stiff_ode.md)

| Problem   | Cells | Method                |   GPU Time | Max Tol Err |           Native Share |
| --------- | ----: | --------------------- | ---------: | ----------: | ---------------------: |
| E5        | 16384 | Native_FP64           |  31.669 ms |    0.00e+00 |                   100% |
| Robertson | 16384 | Native_FP64           |  11.888 ms |    0.00e+00 |                   100% |
| E5        | 65536 | Native_FP64           | 104.198 ms |    0.00e+00 |                   100% |
| Robertson | 65536 | Native_FP64           |  39.021 ms |    0.00e+00 |                   100% |
| E5        | 16384 | uFP64                 |  54.022 ms |    0.00e+00 |               fallback |
| Robertson | 16384 | uFP64                 |  19.752 ms |    0.00e+00 |               fallback |
| E5        | 65536 | uFP64                 | 113.292 ms |    0.00e+00 |               fallback |
| Robertson | 65536 | uFP64                 |  41.663 ms |    0.00e+00 |               fallback |
| E5        | 16384 | uFP64_pure            |  53.561 ms |    0.00e+00 |                     0% |
| Robertson | 16384 | uFP64_pure            |  19.367 ms |    0.00e+00 |                     0% |
| E5        | 65536 | uFP64_pure            | 112.400 ms |    0.00e+00 |                     0% |
| Robertson | 65536 | uFP64_pure            |  41.360 ms |    0.00e+00 |                     0% |
| E5        | 16384 | uFP64_DualPipe        |  31.565 ms |    0.00e+00 |     100% (native-only) |
| Robertson | 16384 | uFP64_DualPipe        |  11.895 ms |    0.00e+00 |     100% (native-only) |
| E5        | 65536 | uFP64_DualPipe        |  73.426 ms |    0.00e+00 |                  66.8% |
| Robertson | 65536 | uFP64_DualPipe        |  21.514 ms |    0.00e+00 | 33.3% (1:2 warp split) |
| E5        | 16384 | SoftFloat             | 165.157 ms |    0.00e+00 |                     0% |
| Robertson | 16384 | SoftFloat             |  59.553 ms |    0.00e+00 |                     0% |
| E5        | 65536 | SoftFloat             | 370.108 ms |    0.00e+00 |                     0% |
| Robertson | 65536 | SoftFloat             |  90.759 ms |    0.00e+00 |                     0% |
| E5        | 16384 | uFP64_fast            |  36.069 ms |    1.83e+05 |                     0% |
| Robertson | 16384 | uFP64_fast            |  12.064 ms |    3.45e-03 |                     0% |
| E5        | 65536 | uFP64_fast            |  78.310 ms |    1.96e+05 |                     0% |
| Robertson | 65536 | uFP64_fast            |  26.593 ms |    3.45e-03 |                     0% |
| E5        | 16384 | DF64_48b              |  10.483 ms |    4.33e+06 |                     0% |
| Robertson | 16384 | DF64_48b              |   4.793 ms |    3.68e-03 |                     0% |
| E5        | 65536 | DF64_48b              |  23.214 ms |    5.11e+06 |                     0% |
| Robertson | 65536 | DF64_48b              |   9.515 ms |    3.92e-03 |                     0% |
| E5        | 16384 | CCCL_fp32mp2_mid      |   8.591 ms |    5.93e+06 |                     0% |
| Robertson | 16384 | CCCL_fp32mp2_mid      |   4.047 ms |    3.77e-03 |                     0% |
| E5        | 65536 | CCCL_fp32mp2_mid      |  19.145 ms |    6.35e+06 |                     0% |
| Robertson | 65536 | CCCL_fp32mp2_mid      |   7.787 ms |    4.56e-03 |                     0% |
| E5        | 16384 | CCCL_fp64emu_high     | 106.645 ms |    0.00e+00 |                     0% |
| Robertson | 16384 | CCCL_fp64emu_high     |  37.478 ms |    0.00e+00 |                     0% |
| E5        | 65536 | CCCL_fp64emu_high     | 237.739 ms |    0.00e+00 |                     0% |
| Robertson | 65536 | CCCL_fp64emu_high     |  85.317 ms |    0.00e+00 |                     0% |
| E5        | 16384 | CCCL_fp64emu_unp_mid  |  45.418 ms |    1.83e+05 |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_mid  |  18.394 ms |    3.45e-03 |                     0% |
| E5        | 65536 | CCCL_fp64emu_unp_mid  |  98.830 ms |    1.96e+05 |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_mid  |  39.349 ms |    3.45e-03 |                     0% |
| E5        | 16384 | CCCL_fp64emu_unp_high |  55.478 ms |    1.83e+05 |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high |  21.886 ms |    3.45e-03 |                     0% |
| E5        | 65536 | CCCL_fp64emu_unp_high | 128.600 ms |    1.96e+05 |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high |  48.900 ms |    3.45e-03 |                     0% |

### orient2d (from bench_orient2d.md)

| Input             | TwoSum | Method                  |   GPU Time | Wrong Signs | Verdict |
| ----------------- | ------ | ----------------------- | ---------: | ----------: | ------- |
| NearCollinear     | inline | `Native_FP64`           | 581.706 us |           0 | PASS    |
| WideNearCollinear | inline | `Native_FP64`           | 581.724 us |           0 | PASS    |
| NearCollinear     | call   | `Native_FP64`           | 600.209 us |           0 | PASS    |
| WideNearCollinear | call   | `Native_FP64`           | 600.188 us |           0 | PASS    |
| NearCollinear     | inline | `uFP64`                 | 618.215 us |           0 | PASS    |
| WideNearCollinear | inline | `uFP64`                 | 622.957 us |           0 | PASS    |
| NearCollinear     | call   | `uFP64`                 | 616.610 us |           0 | PASS    |
| WideNearCollinear | call   | `uFP64`                 | 615.480 us |           0 | PASS    |
| NearCollinear     | inline | `uFP64_pure`            | 669.963 us |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_pure`            | 698.414 us |           0 | PASS    |
| NearCollinear     | call   | `uFP64_pure`            | 621.077 us |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_pure`            | 622.580 us |           0 | PASS    |
| NearCollinear     | inline | `uFP64_DualPipe`        | 466.340 us |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_DualPipe`        | 470.157 us |           0 | PASS    |
| NearCollinear     | call   | `uFP64_DualPipe`        | 500.675 us |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_DualPipe`        | 496.115 us |           0 | PASS    |
| NearCollinear     | inline | `SoftFloat`             |   1.137 ms |           0 | PASS    |
| WideNearCollinear | inline | `SoftFloat`             | 927.923 us |           0 | PASS    |
| NearCollinear     | call   | `SoftFloat`             |   1.060 ms |           0 | PASS    |
| WideNearCollinear | call   | `SoftFloat`             | 866.009 us |           0 | PASS    |
| NearCollinear     | inline | `uFP64_fast`            | 507.477 us |           0 | PASS    |
| WideNearCollinear | inline | `uFP64_fast`            | 500.789 us |           0 | PASS    |
| NearCollinear     | call   | `uFP64_fast`            | 616.538 us |           0 | PASS    |
| WideNearCollinear | call   | `uFP64_fast`            | 614.404 us |           0 | PASS    |
| NearCollinear     | inline | `DF64_48b`              | 171.377 us |      581475 | FAIL    |
| WideNearCollinear | inline | `DF64_48b`              | 168.077 us |      931956 | FAIL    |
| NearCollinear     | call   | `DF64_48b`              | 383.526 us |      581475 | FAIL    |
| WideNearCollinear | call   | `DF64_48b`              | 379.287 us |      931956 | FAIL    |
| NearCollinear     | inline | `TF72_72b`              | 421.838 us |       99926 | FAIL    |
| WideNearCollinear | inline | `TF72_72b`              | 419.783 us |      931956 | FAIL    |
| NearCollinear     | call   | `TF72_72b`              | 576.146 us |       99926 | FAIL    |
| WideNearCollinear | call   | `TF72_72b`              | 566.042 us |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_mid`      |  99.255 us |      609265 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_mid`      |  98.304 us |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_mid`      | 376.974 us |      609265 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_mid`      | 376.779 us |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp32mp2_high`     | 172.920 us |      636353 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp32mp2_high`     | 175.044 us |      931956 | FAIL    |
| NearCollinear     | call   | `CCCL_fp32mp2_high`     | 381.359 us |      636353 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp32mp2_high`     | 379.636 us |      931956 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_mid`      | 536.766 us |         408 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_mid`      | 533.104 us |         442 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_mid`      | 559.759 us |         408 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_mid`      | 544.768 us |         442 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_high`     |   1.025 ms |        2954 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_high`     |   1.075 ms |           0 | PASS    |
| NearCollinear     | call   | `CCCL_fp64emu_high`     |   1.006 ms |        2954 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_high`     |   1.052 ms |           0 | PASS    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_mid`  | 451.820 us |       34452 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_mid`  | 449.048 us |      204580 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_mid`  | 801.746 us |       34452 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_mid`  | 792.335 us |      204580 | FAIL    |
| NearCollinear     | inline | `CCCL_fp64emu_unp_high` | 621.900 us |      137569 | FAIL    |
| WideNearCollinear | inline | `CCCL_fp64emu_unp_high` | 621.532 us |      425368 | FAIL    |
| NearCollinear     | call   | `CCCL_fp64emu_unp_high` | 825.910 us |      137569 | FAIL    |
| WideNearCollinear | call   | `CCCL_fp64emu_unp_high` | 823.712 us |      425368 | FAIL    |
| NearCollinear     | inline | `FP32_Expansion`        | 387.031 us |           0 | PASS    |
| WideNearCollinear | inline | `FP32_Expansion`        |   1.316 ms |      931956 | FAIL    |
| NearCollinear     | inline | `Int128_Bounded`        |  41.222 us |           0 | PASS    |
| WideNearCollinear | inline | `Int128_Bounded`        |  41.192 us |      931956 | FAIL    |

### Workloads bench_poly15 (from bench_workloads.md)

| Input          | Method                |   GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| -------------- | --------------------- | ---------: | ----------: | -------------: | ------- |
| Uniform        | Native_FP64_Horner    | 710.656 us |    0.00e+00 |       0.00e+00 | PASS    |
| SparseOutliers | Native_FP64_Horner    | 713.666 us |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform        | Native_FP64_PS        | 758.288 us |    7.06e-16 |       7.06e-16 | PASS    |
| SparseOutliers | Native_FP64_PS        | 759.808 us |    7.06e-16 |       7.06e-16 | PASS    |
| Uniform        | uFP64_Horner          | 700.971 us |    0.00e+00 |       0.00e+00 | PASS    |
| SparseOutliers | uFP64_Horner          | 708.236 us |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform        | uFP64_Horner_DualPipe | 398.347 us |    0.00e+00 |       0.00e+00 | PASS    |
| SparseOutliers | uFP64_Horner_DualPipe | 399.380 us |    0.00e+00 |       0.00e+00 | PASS    |
| Uniform        | TF72_Kouya26_72b      | 907.364 us |    1.09e-15 |       1.09e-15 | PASS    |
| SparseOutliers | TF72_Kouya26_72b      | 909.871 us |    1.09e-15 |       1.09e-15 | PASS    |
| Uniform        | DF64_Opt_48b          | 456.064 us |    9.18e-15 |       9.18e-15 | PASS    |
| SparseOutliers | DF64_Opt_48b          | 454.875 us |    9.18e-15 |       9.18e-15 | PASS    |
| Uniform        | CCCL_fp32mp2_mid      | 267.990 us |    9.52e-15 |       9.52e-15 | PASS    |
| SparseOutliers | CCCL_fp32mp2_mid      | 271.380 us |    9.52e-15 |       9.52e-15 | PASS    |
| Uniform        | CCCL_fp64emu_unp_mid  | 844.483 us |    9.24e-16 |       9.24e-16 | PASS    |
| SparseOutliers | CCCL_fp64emu_unp_mid  | 843.795 us |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform        | CCCL_fp64emu_unp_high |   2.176 ms |    9.24e-16 |       9.24e-16 | PASS    |
| SparseOutliers | CCCL_fp64emu_unp_high |   2.177 ms |    9.24e-16 |       9.24e-16 | PASS    |
| Uniform        | BFP64_Horner_58b      | 188.548 us |    9.82e-16 |       9.82e-16 | PASS    |
| SparseOutliers | BFP64_Horner_58b      | 391.861 us |    9.82e-16 |       9.82e-16 | PASS    |
| Uniform        | BFP64_PS_58b          | 149.504 us |    1.06e-15 |       1.06e-15 | PASS    |
| SparseOutliers | BFP64_PS_58b          | 353.594 us |    1.06e-15 |       1.06e-15 | PASS    |
| Uniform        | BFP64_DualPipe        | 133.120 us |    1.06e-15 |       1.06e-15 | PASS    |
| SparseOutliers | BFP64_DualPipe        | 384.566 us |    1.06e-15 |       1.06e-15 | PASS    |
| Uniform        | TC_FP64_32lane        | 402.327 us |    1.06e-15 |       1.06e-15 | PASS    |

### Workloads bench_stencil27 (from bench_workloads.md)

| Input      | Method                 |   GPU Time | Max Hybrid Err | Verdict |
| ---------- | ---------------------- | ---------: | -------------: | ------- |
| Smooth     | Native_FP64_ZStream    | 589.727 us |       0.00e+00 | PASS    |
| MixedScale | Native_FP64_ZStream    | 588.960 us |       0.00e+00 | PASS    |
| Smooth     | uFP64_ZStream          | 809.568 us |       0.00e+00 | PASS    |
| MixedScale | uFP64_ZStream          | 812.161 us |       0.00e+00 | PASS    |
| Smooth     | uFP64_ZStream_DualPipe | 506.637 us |       0.00e+00 | PASS    |
| MixedScale | uFP64_ZStream_DualPipe | 507.239 us |       0.00e+00 | PASS    |
| Smooth     | CCCL_fp64emu_unp_mid   | 807.426 us |       3.89e-16 | PASS    |
| MixedScale | CCCL_fp64emu_unp_mid   | 807.707 us |       6.29e-16 | PASS    |
| Smooth     | BFP64_ZStream_58b      | 256.165 us |       1.67e-15 | PASS    |
| MixedScale | BFP64_ZStream_58b      | 572.285 us |       1.67e-15 | PASS    |
| Smooth     | BFP64_DualPipe         | 266.578 us |       1.67e-15 | PASS    |
| MixedScale | BFP64_DualPipe         | 756.560 us |       1.67e-15 | PASS    |
| Smooth     | TC_FP64_ZStream        | 267.271 us |       9.09e-16 | PASS    |

### Workloads bench_nbody (from bench_workloads.md)

| Input          | Method               |  GPU Time | Max Rel Err | Verdict |
| -------------- | -------------------- | --------: | ----------: | ------- |
| Uniform        | Native_FP64_Tiled    |  6.975 ms |    0.00e+00 | PASS    |
| SparseOutliers | Native_FP64_Tiled    |  6.938 ms |    0.00e+00 | PASS    |
| Uniform        | Native_FP64_Cubic    |  5.453 ms |    3.31e-11 | PASS    |
| SparseOutliers | Native_FP64_Cubic    |  5.453 ms |    3.08e-12 | PASS    |
| Uniform        | uFP64_SplitK         |  4.449 ms |    3.29e-11 | PASS    |
| SparseOutliers | uFP64_SplitK         |  4.476 ms |    2.90e-12 | PASS    |
| Uniform        | DF64_Opt_48b_Tiled   |  1.657 ms |    7.21e-09 | FAIL    |
| SparseOutliers | DF64_Opt_48b_Tiled   |  1.655 ms |    7.96e-09 | FAIL    |
| Uniform        | CCCL_fp32mp2_mid     |  2.235 ms |    6.45e-10 | FAIL    |
| SparseOutliers | CCCL_fp32mp2_mid     |  2.228 ms |    1.33e-10 | FAIL    |
| Uniform        | CCCL_fp64emu_unp_mid | 15.844 ms |    1.09e-11 | PASS    |
| SparseOutliers | CCCL_fp64emu_unp_mid | 15.843 ms |    4.23e-12 | PASS    |
| Uniform        | BFP64_Cubic_58b      |  1.107 ms |    4.10e-11 | PASS    |
| SparseOutliers | BFP64_Cubic_58b      |  2.290 ms |    1.03e-11 | PASS    |
| Uniform        | BFP64_DualPipe       |  1.170 ms |    1.54e-11 | PASS    |
| SparseOutliers | BFP64_DualPipe       |  2.250 ms |    9.67e-12 | PASS    |

### Workloads bench_fir64 (from bench_workloads.md)

| Input      | Method               |   GPU Time | Max Rel Err | Max Hybrid Err | Verdict |
| ---------- | -------------------- | ---------: | ----------: | -------------: | ------- |
| Smooth     | Native_FP64          |   1.309 ms |    0.00e+00 |       0.00e+00 | PASS    |
| MixedScale | Native_FP64          |   1.308 ms |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth     | uFP64                |   1.428 ms |    0.00e+00 |       0.00e+00 | PASS    |
| MixedScale | uFP64                |   1.432 ms |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth     | uFP64_DualPipe       | 856.124 us |    0.00e+00 |       0.00e+00 | PASS    |
| MixedScale | uFP64_DualPipe       | 857.987 us |    0.00e+00 |       0.00e+00 | PASS    |
| Smooth     | TF72_Kouya26_72b     |  17.313 ms |    4.06e-11 |       8.88e-16 | PASS    |
| MixedScale | TF72_Kouya26_72b     |  17.275 ms |    4.06e-11 |       1.71e-15 | PASS    |
| Smooth     | CCCL_fp64emu_unp_mid |   1.641 ms |    4.05e-11 |       8.88e-16 | PASS    |
| MixedScale | CCCL_fp64emu_unp_mid |   1.646 ms |    4.05e-11 |       1.71e-15 | PASS    |
| Smooth     | BFP64_58b            | 286.821 us |    2.69e-09 |       1.11e-15 | PASS    |
| MixedScale | BFP64_58b            | 515.242 us |    2.69e-09 |       1.11e-15 | PASS    |
| Smooth     | TC_FP64_MMA_S8       | 208.607 us |    4.52e-10 |       8.88e-16 | PASS    |
| Smooth     | Ozaki2_CRT_S8        | 236.080 us |    6.40e-11 |       8.88e-16 | PASS    |
| Smooth     | DualPipe_TC_Nat      | 222.795 us |    4.52e-10 |       8.88e-16 | PASS    |
