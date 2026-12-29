# RTX 5090 benchmark provenance

All active logs in this directory (`runs/`, `env.txt`, `telemetry.log`, `bench_arch.txt`, and `generated_tables.md`) were captured from commit `344c7f147f50d8ae3beba5e99499fa44168bba70` (`0.6.2`, identical library and benchmark code to `HEAD`) on `monster3` with `REPEATS=3` and varied `Method` axis order (run 1 natural, run 2 reversed, run 3 seeded shuffle, recorded in `runs/order.txt`). `bench_cpu_native.md` is a retired archival log.

## Hardware and software environment

- **Host.** `monster3`, Linux `6.12.0-264.24.1.el10_3.x86_64_v2`, Intel Xeon w9-3595X (60 cores / 120 threads).
- **GPU.** NVIDIA GeForce RTX 5090, index `0`, 170 SMs, 32,607 MiB, UUID `GPU-b5a08977-77c0-ab9d-8b77-f79ab71667e7`, vBIOS `98.02.2E.00.AF`, 575.00 W power limit.
- **Driver and toolchain.** Driver `620.70.10`, CUDA 13.5 (`nvcc V13.5.79`, build `cuda_13.5.r13.5/compiler.39514324_0`), `g++` GCC 14.4.1 `20260724` (Red Hat `14.4.1-5`), Meson 1.13.1 release (`-Dbuildtype=release -Ddriver_library_dir=`, `-std=c++20 -gencode=arch=compute_120,code=sm_120`), CCCL `3.6.0` (`88352debe9e15ef71628bf2006661a01b882f61f`).

## Continuous telemetry summary (`telemetry.log`)

- **Window.** `2026-12-29T14:25:51Z` to `2026-12-29T18:34:22Z` (14,912 samples at 1 s cadence).
- **Observed ranges (unlocked clocks).** SM clock 195 to 2,917 MHz (busy median 2,857 MHz across 14,738 samples with utilization `>= 50%`), memory clock 405 to 14,001 MHz, temperature 30.94 to 79.25 C, power draw 14.99 to 589.61 W, utilization 0% to 100%.
- **Competing GPU jobs.** None. Every active process sample matched one of our benchmark binaries (`bench-dgemm`: 4,084, `bench-stiff-ode`: 3,484, `bench-ops`: 2,362, `bench-chaotic-ode`: 1,116, `bench-npb-ep`: 1,065, `bench-workloads`: 882, `bench-cccl-lib`: 686, `bench-minimd`: 591, `bench-orient2d`: 551, `bench-ipm`: 78).

## Secondary results and context

- **Synthetic 3-band IPM LP stress test (`runs/bench_ipm.run{1..3}.md`, `m = 4096, n = 16384`).** Stress test only (kept out of headline results). Limits: it is a single synthetic LP with one seed (`A = [A_0 | I_m]`) that pushes the identity block `I_m` through full GEMM instead of folding it into the diagonal, cuBLAS emulation receives no column/row balancing, and `gemm_exact_tc` takes a symmetric shortcut when both trailing-update inputs alias the same pointer (`launch.cuh`), while cuBLAS runs full GEMM. `Total ms` excludes buffer setup, H2D copy, and warm-up. Median results over 3 runs: `cuBLAS_Native_FP64` 8,881.76 ms (1.00x, 24 iters, CONVERGED), `cuBLAS_FP64_Emu_Dynamic` 5,747.88 ms (1.55x, CONVERGED), `cuBLAS_FP64_Emu_Fixed55` 1,541.11 ms (STALLED, 39 iters, `PrimalRes = 1.82e-01`, no speedup printed), `DualPipe_BitExact` 7,213.64 ms (1.23x, CONVERGED), `Exact_TC_uFP64` 1,372.71 ms (6.47x, DGEMM 894.03 ms, CONVERGED, `PrimalRes = 9.01e-16`).
- **SoftFloat out-of-line vs inline (`SoftFloat` vs `SoftFloat_Inline`).** Out-of-line SoftFloat is faster on `miniMD` (`LJ_32k` 27.62 vs 29.61 ms, `EAM_32k` 43.34 vs 49.16 ms), NPB EP (133.95 vs 138.07 ms), stiff ODE (`E5` 16k 165.00 vs 271.88 ms, `Robertson` 16k 59.55 vs 93.00 ms, `E5` 65k 369.15 vs 528.68 ms, `Robertson` 65k 90.44 vs 184.09 ms), and `orient2d` `inline` (`NearCollinear` 1.137 vs 1.530 ms, `WideNearCollinear` 0.927 vs 1.473 ms). `SoftFloat_Inline` is faster on Burrau (748.48 vs 841.90 ms) and `orient2d` `call` (`NearCollinear` 1.005 vs 1.056 ms, `WideNearCollinear` 0.767 vs 0.863 ms). `README.md` reports the faster variant per row.
- **Approximate emulator deviations (`miniMD`, Burrau, stiff `E5`).** On `miniMD`, approximate methods differ from native FP64 by position RMSD `<= 8.14e-13` with matching printed energy drift (`CCCL_fp32mp2_mid` runs `LJ_32k` in 3.96 ms and `EAM_32k` in 7.84 ms). On chaotic Burrau, native FP64 is not exact ground truth, so trajectory flips (14.4% for `CCCL_fp32mp2_mid`, 14.2% for `DF64_48b`, 8.4% for `uFP64_fast`) measure chaotic sensitivity rather than absolute error. On stiff `E5`, `DF64_48b` converges on only 8,435/16,384 and 33,712/65,536 cells (`Max Tol Err = 5.11e+06`), and `CCCL_fp32mp2_mid` reaches `Max Tol Err = 6.35e+06`.
- **Random-position outlier workloads (`runs/bench_workloads.run{1..3}.md`).** Outliers sit at random positions across `0.1%`, `1%`, and `5%` densities rather than tile-aligned offsets. `BFP64` slows sharply even at `0.1%` random outliers: `stencil27` jumps from 256.2 us (`Smooth`) to 1.222 ms at `0.1%` and 1.323 ms at `5%` (slower than bit-exact `uFP64_ZStream` at 898.5 to 903.6 us and `uFP64_ZStream_DualPipe` at 607.4 to 608.5 us); `fir64` jumps from 274.5 us to 1.643 ms at `0.1%` and 2.319 ms at `1%` (slower than `uFP64` at 1.462 to 1.526 ms and `uFP64_DualPipe` at 868.1 to 903.3 us); `poly15` (`BFP64_PS_58b`) moves from 147.3 us to 309.9 / 658.5 / 907.8 us at `0.1%` / `1%` / `5%` (vs `uFP64_Horner` 687.5 to 696.6 us and `uFP64_Horner_DualPipe` 406.4 to 409.7 us). `TC-FP64` has no runtime range check and runs on `Uniform`/`Smooth` only.
- **Transcendental `Wide log1p` note (`runs/bench_ops.run{1..3}.md`).** All 4 methods (including `Native_FP64`) hit a non-finite output on `Wide log1p` because `benchmarks/detail/ops/math_kernels.cuh` iteratively scaled `-0.9999` by `1.00001` to `1.00002` across 32 iterations, pushing inputs below `-1.0`; `Wide` summaries therefore cover the 18 valid ops, while `Narrow` covers all 19.
- **Retired CPU baseline (`bench_cpu_native.md`).** Kept as an archival 2026-12-23 Xeon w9-3595X capture backing no claim in `README.md`. Its matching AVX-512 `omp simd` source is absent from the repository history, and `benchmarks/bench_cpu_native.cpp` has no `omp simd`, hardcodes `x86-64-v3` in printouts, and includes `reset()` in miniMD timing.

## Files

| File | Source command | Status |
| --- | --- | --- |
| `env.txt` | `REPEATS=3 ./scripts/run_benchmarks_with_telemetry.sh benchmarks/results/rtx_5090` | `344c7f1` |
| `telemetry.log` | `nvidia-smi -i 0` (1 s cadence, 14,912 samples) | `344c7f1` |
| `generated_tables.md` | `./scripts/generate_tables.py --markdown benchmarks/results/rtx_5090` | `344c7f1` |
| `bench_arch.txt` | `./build/benchmarks/bench-arch` | `344c7f1` |
| `runs/order.txt` | Recorded `Method` axis order per binary and repeat | `344c7f1` |
| `runs/bench_dgemm.run{1..3}.md` | `bench-dgemm` (`N = 1024..4096`, `Demmel_2b`/`2c`, `bench_dgemm_sweep`) | `344c7f1` |
| `runs/bench_ops.run{1..3}.md` | `bench-ops` (scalar ops + 19 `Narrow` / 18 `Wide` RNE math ops with `SlowPath`) | `344c7f1` |
| `runs/bench_minimd.run{1..3}.md` | `bench-minimd` (`LJ_32k`, `EAM_32k` Copper, `SoftFloat` + `SoftFloat_Inline`) | `344c7f1` |
| `runs/bench_npb_ep.run{1..3}.md` | `bench-npb-ep` (class B, annulus + sum bit-exact checks) | `344c7f1` |
| `runs/bench_chaotic_ode.run{1..3}.md` | `bench-chaotic-ode` (Burrau 3-body Yoshida-4) | `344c7f1` |
| `runs/bench_stiff_ode.run{1..3}.md` | `bench-stiff-ode` (`E5`, `Robertson`, 16k and 65k cells) | `344c7f1` |
| `runs/bench_orient2d.run{1..3}.md` | `bench-orient2d` (`inline` and `call` TwoSum builds) | `344c7f1` |
| `runs/bench_workloads.run{1..3}.md` | `bench-workloads` (`RandomOutliers` 0.1%, 1%, 5% sweeps) | `344c7f1` |
| `runs/bench_cccl_lib.run{1..3}.md` | `bench-cccl-lib` (`-rdc=true` default-ABI library mode) | `344c7f1` |
| `runs/bench_ipm.run{1..3}.md` | `bench-ipm --m 4096 --n 16384` | `344c7f1` |
| `bench_cpu_native.md` | `bench-cpu-native` (2026-12-23) | Retired / archival |
