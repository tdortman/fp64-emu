# Host CPU OpenMP Native FP64 Baseline

- CPU: `AMD Ryzen 9 5900X 12-Core Processor`
- OpenMP threads: `24`
- Compiler flags: `-O3 -march=x86-64-v3 -fopenmp -fno-fast-math -ffp-contract=off` (explicit `std::fma`)

| Benchmark | Workload | Median (ms) | Min (ms) | Max (ms) | Runs | Verification |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| miniMD | `LJ_32k` | 834.619 | 496.936 | 1023.588 | 5 | |dE/E0|=1.80e-03, T0=1.44, U0=-6.773368 |
| miniMD | `EAM_32k` | 1362.682 | 1011.627 | 1953.199 | 5 | |dE/E0|=5.54e-07, T0=600.00, U0=-3554526.541372 |
| NPB EP | `Class B` | 758.098 | 736.327 | 812.918 | 3 | rel_err=4.5e-13 |
| Burrau 3-body | `16384x35000` | 2156.522 | 2149.994 | 2420.974 | 3 | max|dE/E0|=4.55e-04, esc=(9054,4761,2569) |
| Stiff ODE | `Robertson` | 123.072 | 120.400 | 130.152 | 5 | converged=16384/16384, mean_steps=516.4 |
| Stiff ODE | `E5` | 386.551 | 383.580 | 391.082 | 5 | converged=16384/16384, mean_steps=983.8 |
| orient2d | `Random` | 7.906 | 6.451 | 11.040 | 5 | wrong=0 |
| orient2d | `NearCollinear` | 8.378 | 6.997 | 10.330 | 5 | wrong=0 |
| orient2d | `WideNearCollinear` | 9.243 | 6.647 | 9.936 | 5 | wrong=0 |
