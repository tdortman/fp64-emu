Synthetic 3-Band Primal-Dual Interior-Point LP Stress Test (Mehrotra Predictor-Corrector)
Problem: m=4096 constraints, n=16384 variables (A = [A_0 | I_m], n0=12288), target mu <= 1.0e-10, true obj = -16.2909719060
Note: Total ms times the iterative solve loop (buffer setup, H2D copy, and warm-up excluded).

| Backend                 | Status      | Iters |   FinalMu | PrimalRes |   DualRes |  ObjRelErr |  DGEMM ms |  Total ms |  Speedup |
|-------------------------|-------------|-------|-----------|-----------|-----------|------------|-----------|-----------|----------|
| cuBLAS_Native_FP64      | CONVERGED   |    24 |  3.60e-12 |  9.02e-16 |  2.06e-16 |   2.52e-09 |  28452.12 |  29422.15 |    1.00x |
| cuBLAS_FP64_Emu_Dynamic | CONVERGED   |    24 |  3.60e-12 |  9.28e-16 |  2.06e-16 |   2.52e-09 |  24935.65 |  25899.62 |    1.14x |
| cuBLAS_FP64_Emu_Fixed55 | CONVERGED   |    24 |  3.60e-12 |  8.78e-16 |  2.06e-16 |   2.52e-09 |   4862.15 |   5831.22 |    5.05x |
| DualPipe_BitExact       | CONVERGED   |    24 |  3.60e-12 |  9.02e-16 |  2.06e-16 |   2.52e-09 |  19872.86 |  20870.72 |    1.41x |
| Exact_TC_uFP64          | CONVERGED   |    24 |  3.60e-12 |  8.99e-16 |  2.05e-16 |   2.52e-09 |   3031.51 |   4054.81 |    7.26x |
