Synthetic 3-Band Primal-Dual Interior-Point LP Stress Test (Mehrotra Predictor-Corrector)
Problem: m=4096 constraints, n=16384 variables (A = [A_0 | I_m], n0=12288), target mu <= 1.0e-10, true obj = -16.2909719060
Note: Total ms times the iterative solve loop (buffer setup, H2D copy, and warm-up excluded).

| Backend                 | Status      | Iters |   FinalMu | PrimalRes |   DualRes |  ObjRelErr |  DGEMM ms |  Total ms |  Speedup |
|-------------------------|-------------|-------|-----------|-----------|-----------|------------|-----------|-----------|----------|
| cuBLAS_Native_FP64      | CONVERGED   |    24 |  3.60e-12 |  9.46e-16 |  1.25e-16 |   2.52e-09 |   9011.83 |   9556.61 |    1.00x |
| cuBLAS_FP64_Emu_Dynamic | CONVERGED   |    24 |  3.60e-12 |  9.35e-16 |  1.25e-16 |   2.53e-09 |   5642.43 |   6181.16 |    1.55x |
| cuBLAS_FP64_Emu_Fixed55 | STALLED     |    39 |  2.83e-23 |  2.35e-01 |  1.26e-16 |   3.13e-05 |    751.81 |   1662.60 |        - |
| DualPipe_BitExact       | CONVERGED   |    24 |  3.60e-12 |  8.83e-16 |  1.27e-16 |   2.53e-09 |   5428.62 |   5965.83 |    1.60x |
| Exact_TC_uFP64          | CONVERGED   |    24 |  3.60e-12 |  9.15e-16 |  1.24e-16 |   2.52e-09 |    909.26 |   1450.19 |    6.59x |
