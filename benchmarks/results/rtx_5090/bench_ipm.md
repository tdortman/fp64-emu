# Flagship DGEMM Workload: Mehrotra Primal-Dual Interior-Point LP (RTX 5090)

Primal-Dual Interior-Point LP Benchmark (Mehrotra Predictor-Corrector)
Problem: m=1024 constraints, n=4096 variables (A = [A_0 | I_m], n0=3072), target mu <= 1.0e-10, true obj = 11.0361935240

| Backend                 | Status      | Iters |   FinalMu | PrimalRes |   DualRes |  ObjRelErr |  DGEMM ms |  Total ms |  Speedup |
|-------------------------|-------------|-------|-----------|-----------|-----------|------------|-----------|-----------|----------|
| cuBLAS_Native_FP64      | CONVERGED   |    23 |  1.66e-12 |  6.72e-16 |  1.49e-16 |   5.69e-10 |    129.58 |    228.53 |    1.00x |
| cuBLAS_FP64_Emu_Dynamic | CONVERGED   |    23 |  1.66e-12 |  6.76e-16 |  1.57e-16 |   5.70e-10 |     92.68 |    184.65 |    1.24x |
| cuBLAS_FP64_Emu_Fixed55 | STALLED     |    39 |  2.72e-23 |  9.69e-05 |  1.50e-16 |   8.58e-07 |     27.40 |    188.70 |    1.21x |
| DualPipe_BitExact       | CONVERGED   |    23 |  1.66e-12 |  6.94e-16 |  1.48e-16 |   5.69e-10 |    132.33 |    224.75 |    1.02x |
| GradeA_TC_uFP64         | CONVERGED   |    23 |  1.66e-12 |  6.57e-16 |  1.47e-16 |   5.70e-10 |     43.14 |    136.55 |    1.67x |

Primal-Dual Interior-Point LP Benchmark (Mehrotra Predictor-Corrector)
Problem: m=2048 constraints, n=8192 variables (A = [A_0 | I_m], n0=6144), target mu <= 1.0e-10, true obj = 0.6121185183

| Backend                 | Status      | Iters |   FinalMu | PrimalRes |   DualRes |  ObjRelErr |  DGEMM ms |  Total ms |  Speedup |
|-------------------------|-------------|-------|-----------|-----------|-----------|------------|-----------|-----------|----------|
| cuBLAS_Native_FP64      | CONVERGED   |    22 |  9.94e-11 |  6.95e-16 |  1.55e-16 |   2.70e-07 |    976.31 |   1172.34 |    1.00x |
| cuBLAS_FP64_Emu_Dynamic | CONVERGED   |    22 |  9.94e-11 |  7.02e-16 |  1.56e-16 |   2.70e-07 |    606.38 |    794.15 |    1.48x |
| cuBLAS_FP64_Emu_Fixed55 | STALLED     |    39 |  4.97e-20 |  2.22e-01 |  1.53e-16 |   1.10e-05 |    126.87 |    458.98 |    2.55x |
| DualPipe_BitExact       | CONVERGED   |    22 |  9.94e-11 |  7.07e-16 |  1.55e-16 |   2.70e-07 |    792.00 |    982.24 |    1.19x |
| GradeA_TC_uFP64         | CONVERGED   |    22 |  9.94e-11 |  7.03e-16 |  1.56e-16 |   2.70e-07 |    154.37 |    338.62 |    3.46x |

Primal-Dual Interior-Point LP Benchmark (Mehrotra Predictor-Corrector)
Problem: m=3072 constraints, n=12288 variables (A = [A_0 | I_m], n0=9216), target mu <= 1.0e-10, true obj = 1.2821240970

| Backend                 | Status      | Iters |   FinalMu | PrimalRes |   DualRes |  ObjRelErr |  DGEMM ms |  Total ms |  Speedup |
|-------------------------|-------------|-------|-----------|-----------|-----------|------------|-----------|-----------|----------|
| cuBLAS_Native_FP64      | CONVERGED   |    23 |  2.32e-11 |  1.06e-15 |  1.18e-16 |   1.98e-07 |   3421.10 |   3748.27 |    1.00x |
| cuBLAS_FP64_Emu_Dynamic | CONVERGED   |    23 |  2.32e-11 |  1.05e-15 |  1.17e-16 |   1.98e-07 |   2101.47 |   2416.24 |    1.55x |
| cuBLAS_FP64_Emu_Fixed55 | STALLED     |    39 |  2.75e-19 |  2.14e-01 |  1.16e-16 |   1.86e-04 |    341.09 |    892.38 |    4.20x |
| DualPipe_BitExact       | CONVERGED   |    23 |  2.32e-11 |  1.03e-15 |  1.18e-16 |   1.98e-07 |   2662.79 |   2982.60 |    1.26x |
| GradeA_TC_uFP64         | CONVERGED   |    23 |  2.32e-11 |  1.13e-15 |  1.18e-16 |   1.98e-07 |    402.19 |    716.45 |    5.23x |

Primal-Dual Interior-Point LP Benchmark (Mehrotra Predictor-Corrector)
Problem: m=4096 constraints, n=16384 variables (A = [A_0 | I_m], n0=12288), target mu <= 1.0e-10, true obj = -16.2909719060

| Backend                 | Status      | Iters |   FinalMu | PrimalRes |   DualRes |  ObjRelErr |  DGEMM ms |  Total ms |  Speedup |
|-------------------------|-------------|-------|-----------|-----------|-----------|------------|-----------|-----------|----------|
| cuBLAS_Native_FP64      | CONVERGED   |    24 |  3.60e-12 |  9.24e-16 |  1.14e-16 |   2.52e-09 |   8330.50 |   8819.02 |    1.00x |
| cuBLAS_FP64_Emu_Dynamic | CONVERGED   |    24 |  3.60e-12 |  8.92e-16 |  1.14e-16 |   2.52e-09 |   5233.13 |   5710.01 |    1.54x |
| cuBLAS_FP64_Emu_Fixed55 | STALLED     |    39 |  1.39e-23 |  1.82e-01 |  1.14e-16 |   3.52e-05 |    729.79 |   1535.52 |    5.74x |
| DualPipe_BitExact       | CONVERGED   |    24 |  3.60e-12 |  8.95e-16 |  1.15e-16 |   2.52e-09 |   6668.09 |   7149.29 |    1.23x |
| GradeA_TC_uFP64         | CONVERGED   |    24 |  3.60e-12 |  9.01e-16 |  1.16e-16 |   2.52e-09 |    855.29 |   1333.09 |    6.62x |

