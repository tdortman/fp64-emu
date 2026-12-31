# RTX 5090 benchmark provenance

All active logs in this directory (`runs/`, `env.txt`, `telemetry.log`, `bench_arch.txt`, `ablation_resources.md`, and `generated_tables.md`) were captured from the working tree on top of commit `a5ae6e5b27ea4f59113d7b61bf9b42caeb2ecdd8` (`--allow-dirty`, identical source to the subsequent commit series) on `monster3` with `REPEATS=3` and varied `Method` axis order (run 1 natural, run 2 reversed, run 3 seeded shuffle, recorded in `runs/order.txt`). `bench_cpu_native.md` is a retired archival log.

## Hardware and software environment

- **Host.** `monster3`, Linux `6.12.0-264.24.1.el10_3.x86_64_v2`, Intel Xeon w9-3595X (60 cores / 120 threads).
- **GPU.** NVIDIA GeForce RTX 5090 (`sm_120`), index `0`, 170 SMs, 32,607 MiB, UUID `GPU-b5a08977-77c0-ab9d-8b77-f79ab71667e7`, vBIOS `98.02.2E.00.AF`, 575.00 W power limit, 3,105 MHz max SM clock, 14,001 MHz max memory clock.
- **Driver and toolchain.** Driver `620.70.10`, CUDA 13.5 (`nvcc V13.5.79`, build `cuda_13.5.r13.5/compiler.39514324_0`), `g++` GCC 14.4.1 `20260724` (Red Hat `14.4.1-5`), Meson 1.13.1 release (`-Dbuildtype=release -Ddriver_library_dir= -Dgpu_archs=120`, `-std=c++20 -gencode=arch=compute_120,code=sm_120`), CCCL `3.6.0` (`88352debe9e15ef71628bf2006661a01b882f61f`).

## Continuous telemetry summary (`telemetry.log`)

- **Windows.** Three segments totaling 21,428 samples at 1 s cadence (21,234 active samples at `>= 50%` GPU utilisation):
  - Segment 1 (`2026-12-30T18:49:49Z` to `2026-12-30T23:37:58Z`, 17,290 total, 17,117 active) ran the main suite. Telemetry flagged two brief co-tenants (`./replay` for 46 s during `bench-stiff-ode` and `./shared` for 40 s during `bench-ipm`, plus 1 idle sample).
  - Segment 2 (`2026-12-31T17:04:43Z` to `2026-12-31T17:13:47Z`, 545 total, 532 active, zero foreign processes) captured the VNN-COMP `bench-nn-verify` suite.
  - Segment 3 (`2026-12-31T17:38:51Z` to `2026-12-31T18:38:43Z`, 3,593 total, 3,585 active, zero foreign processes) re-ran `bench-stiff-ode` and `bench-ipm` cleanly, replacing the contaminated Segment 1 files so every active log in `runs/` was recorded with zero competing GPU processes.
- **Clocks, power, and temperature.** Across all 21,234 active samples, SM clock median was 2,865 MHz (p10 2,700 MHz, active range 1,860 to 2,917 MHz; overall 195 to 2,917 MHz), memory clock 405 to 14,001 MHz, active power median 399.3 W (active range 63.3 to 589.1 W; overall 13.63 to 589.11 W), and temperature 30.04 to 79.16 C (active median 66 C).

## Secondary results and context

- **Blackwell `sm_120` pipe mix (`bench_arch.txt`).** `IADD3` (`69.9` inst/SM/clk), `IADD.64` (`69.4`), and `IMAD.WIDE` (`35.3`) run at full rate relative to Ampere/Ada (`33.2`/`33.1`/`26.5`), lifting scalar `ufp64` speedups across applications while `MMA.S8` reaches `0.27` warp-MMA/SM/clk (1,008.0 TOP/s) and `DFMA` stays at `1.9` inst/SM/clk.
- **Sound neural network verification (`runs/bench_nn_verify.run{1..3}.md`).** Evaluates official VNN-COMP `nn4sys / mscn_2048d` (`MSCN_2048d_BaB2048`: `Exact_TC_uFP64_Intv` 24.925 ms vs `GPUPoly_Scalar_FP64` 586.196 ms, 23.52x, 2048/2048 verified, 0 violations; `MSCN_2048d_DeepPoly`: 42.426 ms, 18.85x, 3/8 verified) plus `IllCond_Soundness` (2.686 ms, 512/512 verified vs 0/512 for GPUPoly and Rump, and 213 false verifications for unsound cuBLAS).
- **Synthetic 3-band IPM LP stress test (`runs/bench_ipm.run{1..3}.md`, `m = 4096, n = 16384`).** Stress test only (kept out of headline results). Limits: it is a single synthetic LP with one seed (`A = [A_0 | I_m]`) that pushes the identity block `I_m` through full GEMM instead of folding it into the diagonal, cuBLAS emulation receives no column/row balancing, and `gemm_exact_tc` takes a symmetric shortcut when both trailing-update inputs alias the same pointer (`launch.cuh`), while cuBLAS runs full GEMM. `Total ms` excludes buffer setup, H2D copy, and warm-up. Median results over 3 clean runs: `cuBLAS_Native_FP64` 8,875.94 ms (1.00x, 24 iters, CONVERGED), `cuBLAS_FP64_Emu_Dynamic` 5,744.09 ms (1.55x, CONVERGED), `cuBLAS_FP64_Emu_Fixed55` 1,535.96 ms (STALLED, 39 iters, `PrimalRes = 1.82e-01`, no speedup printed), `DualPipe_BitExact` 6,254.67 ms (1.42x, CONVERGED), `Exact_TC_uFP64` 1,386.65 ms (6.40x, DGEMM 905.69 ms, CONVERGED, `PrimalRes = 9.01e-16`).
- **Transcendentals (`runs/bench_ops.run{1..3}.md`).** All 38 `Narrow` and `Wide` ops across all 4 methods finished with zero skips and zero non-finite outputs (`Wide log1p` was fixed prior to this capture).
- **Zero-FP64 SASS check (`ablation_resources.md`).** `collect_ablation_resources.py --check-zero-fp64` verified 0 FP64 SASS opcodes in every `uFP64*` kernel on `sm_120`.
- **Retired CPU baseline (`bench_cpu_native.md`).** Kept as an archival 2026-12-23 Xeon w9-3595X capture backing no claim in `README.md`. Its matching AVX-512 `omp simd` source is absent from the repository history, and `benchmarks/bench_cpu_native.cpp` has no `omp simd`, hardcodes `x86-64-v3` in printouts, and includes `reset()` in miniMD timing.

## Files

| File                                  | Source command                                                                                                | Status             |
| ------------------------------------- | ------------------------------------------------------------------------------------------------------------- | ------------------ |
| `env.txt`                             | `REPEATS=3 scripts/run_benchmarks_with_telemetry.py --build-dir build-sm120 benchmarks/results/rtx_5090`      | `a5ae6e5`+         |
| `telemetry.log`                       | `nvidia-smi -i 0` (1 s cadence, 21,428 samples)                                                               | `a5ae6e5`+         |
| `generated_tables.md`                 | `scripts/generate_tables.py --markdown benchmarks/results/rtx_5090`                                           | `a5ae6e5`+         |
| `bench_arch.txt`                      | `build-sm120/benchmarks/bench-arch`                                                                           | `a5ae6e5`+         |
| `ablation_resources.md`               | `scripts/collect_ablation_resources.py --arch sm_120 --check-zero-fp64 build-sm120/benchmarks/bench-ablation` | `a5ae6e5`+         |
| `runs/order.txt`                      | Recorded `Method` axis order per binary and repeat                                                            | `a5ae6e5`+         |
| `runs/bench_dgemm.run{1..3}.md`       | `bench-dgemm` (`N = 1024..4096`, Demmel `2b`/`2c`, outlier/band/K sweep)                                      | `a5ae6e5`+         |
| `runs/bench_ops.run{1..3}.md`         | `bench-ops` (scalar ops and 19 transcendentals, `Narrow` and `Wide`)                                          | `a5ae6e5`+         |
| `runs/bench_minimd.run{1..3}.md`      | `bench-minimd` (`LJ_32k`, `EAM_32k` Copper, `SoftFloat` + `SoftFloat_Inline`)                                 | `a5ae6e5`+         |
| `runs/bench_npb_ep.run{1..3}.md`      | `bench-npb-ep` (Class B, annulus + sum bit-exact checks)                                                      | `a5ae6e5`+         |
| `runs/bench_chaotic_ode.run{1..3}.md` | `bench-chaotic-ode` (Burrau 3-body Yoshida-4)                                                                 | `a5ae6e5`+         |
| `runs/bench_stiff_ode.run{1..3}.md`   | `bench-stiff-ode` (`E5`, `Robertson`, 16k and 65k cells)                                                      | `a5ae6e5`+         |
| `runs/bench_orient2d.run{1..3}.md`    | `bench-orient2d` (`inline` and `call` TwoSum builds)                                                          | `a5ae6e5`+         |
| `runs/bench_workloads.run{1..3}.md`   | `bench-workloads` (`RandomOutliers` 0.1%, 1%, 5% sweeps)                                                      | `a5ae6e5`+         |
| `runs/bench_cccl_lib.run{1..3}.md`    | `bench-cccl-lib` (`-rdc=true` default-ABI library mode)                                                       | `a5ae6e5`+         |
| `runs/bench_ablation.run{1..3}.md`    | `bench-ablation` (unpacked vs packed vs AoS layout and register pressure)                                     | `a5ae6e5`+         |
| `runs/bench_nn_verify.run{1..3}.md`   | `bench-nn-verify` (VNN-COMP `mscn_2048d` BaB/DeepPoly and `IllCond_Soundness`)                                | `a5ae6e5`+         |
| `runs/bench_ipm.run{1..3}.md`         | `bench-ipm --m 4096 --n 16384`                                                                                | `a5ae6e5`+         |
| `bench_cpu_native.md`                 | `bench-cpu-native` (2026-12-23)                                                                               | Retired / archival |
