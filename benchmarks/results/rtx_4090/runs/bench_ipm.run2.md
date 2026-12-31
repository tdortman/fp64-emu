Synthetic 3-Band Primal-Dual Interior-Point LP Stress Test (Mehrotra Predictor-Corrector)
Problem: m=4096 constraints, n=16384 variables (A = [A_0 | I_m], n0=12288), target mu <= 1.0e-10, true obj = -16.2909719060
Note: Total ms times the iterative solve loop (buffer setup, H2D copy, and warm-up excluded).

| Backend                 | Status      | Iters |   FinalMu | PrimalRes |   DualRes |  ObjRelErr |  DGEMM ms |  Total ms |  Speedup |
|-------------------------|-------------|-------|-----------|-----------|-----------|------------|-----------|-----------|----------|
| cuBLAS_Native_FP64      | CONVERGED   |    24 |  3.60e-12 |  9.33e-16 |  2.03e-16 |   2.52e-09 |  11410.72 |  11970.83 |    1.00x |
| cuBLAS_FP64_Emu_Dynamic | CONVERGED   |    24 |  3.60e-12 |  8.68e-16 |  2.02e-16 |   2.52e-09 |   7367.94 |   7924.26 |    1.51x |
| cuBLAS_FP64_Emu_Fixed55 | STALLED     |    39 |  1.05e-22 |  2.48e-01 |  2.04e-16 |   1.29e-05 |   1265.81 |   2203.19 |        - |
| DualPipe_BitExact       | CONVERGED   |    24 |  3.60e-12 |  9.33e-16 |  2.03e-16 |   2.52e-09 |   7737.03 |   8318.44 |    1.44x |
| Exact_TC_uFP64          | CONVERGED   |    24 |  3.60e-12 |  9.30e-16 |  2.03e-16 |   2.52e-09 |   1391.06 |   1957.84 |    6.11x |
