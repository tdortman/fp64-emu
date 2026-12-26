# Host CPU OpenMP Native FP64 Baseline

- CPU: `Intel(R) Xeon(R) w9-3595X`
- OpenMP threads: `120` (SIMD width: `8`)
- Compiler flags: `-O3 -march=sapphirerapids -fopenmp -fno-fast-math -fno-math-errno -ffp-contract=off -mprefer-vector-width=512` (explicit `std::fma`)

| Benchmark | Workload | Median (ms) | Min (ms) | Max (ms) | Runs | Verification |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| miniMD | `LJ_32k` | 87.657 | 59.783 | 364.747 | 5 | |dE/E0|=1.80e-03, T0=1.44, U0=-6.773368 |
| miniMD | `EAM_32k` | 345.272 | 152.030 | 583.383 | 5 | |dE/E0|=5.54e-07, T0=600.00, U0=-3554526.541372 |
| NPB EP | `Class B` | 198.849 | 198.277 | 207.340 | 3 | rel_err=4.5e-13 |
| Burrau 3-body | `16384x35000` | 188.724 | 188.616 | 190.564 | 3 | max|dE/E0|=4.55e-04, esc=(9054,4761,2569) |
| Stiff ODE | `Robertson` | 26.079 | 26.052 | 33.792 | 5 | converged=16384/16384, mean_steps=516.4 |
| Stiff ODE | `E5` | 65.739 | 65.575 | 70.312 | 5 | converged=16384/16384, mean_steps=983.8 |
| orient2d | `Random` | 1.634 | 1.631 | 1.640 | 5 | wrong=0 |
| orient2d | `NearCollinear` | 1.635 | 1.628 | 1.646 | 5 | wrong=0 |
| orient2d | `WideNearCollinear` | 1.986 | 1.640 | 2.546 | 5 | wrong=0 |
