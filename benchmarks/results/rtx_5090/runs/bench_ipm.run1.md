Synthetic 3-Band Primal-Dual Interior-Point LP Stress Test (Mehrotra Predictor-Corrector)
Problem: m=4096 constraints, n=16384 variables (A = [A_0 | I_m], n0=12288), target mu <= 1.0e-10, true obj = -16.2909719060
Note: Total ms times the iterative solve loop (buffer setup, H2D copy, and warm-up excluded).

| Backend                 | Status      | Iters |   FinalMu | PrimalRes |   DualRes |  ObjRelErr |  DGEMM ms |  Total ms |  Speedup |
|-------------------------|-------------|-------|-----------|-----------|-----------|------------|-----------|-----------|----------|
| cuBLAS_Native_FP64      | CONVERGED   |    24 |  3.60e-12 |  9.24e-16 |  1.14e-16 |   2.52e-09 |   8389.76 |   8875.30 |    1.00x |
| cuBLAS_FP64_Emu_Dynamic | CONVERGED   |    24 |  3.60e-12 |  8.92e-16 |  1.14e-16 |   2.52e-09 |   5269.96 |   5744.78 |    1.54x |
| cuBLAS_FP64_Emu_Fixed55 | STALLED     |    39 |  1.39e-23 |  1.82e-01 |  1.14e-16 |   3.52e-05 |    734.73 |   1536.81 |        - |
| DualPipe_BitExact       | CONVERGED   |    24 |  3.60e-12 |  8.95e-16 |  1.15e-16 |   2.52e-09 |   5792.31 |   6271.45 |    1.42x |
| Exact_TC_uFP64          | CONVERGED   |    24 |  3.60e-12 |  9.01e-16 |  1.16e-16 |   2.52e-09 |    907.03 |   1388.05 |    6.39x |
