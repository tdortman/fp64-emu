# RTX 5090 benchmark provenance

All logs in this directory except the retired archival `bench_cpu_native.md` were captured in a single clean run from commit `281dd668f6115573849495a66448fe929e51c2f5` (`0.5.0`) on `monster3` using `scripts/run_benchmarks_with_telemetry.sh`.

## Hardware and software environment

- **Host.** `monster3`, Linux `6.12.0-264.24.1.el10_3.x86_64_v2`, Intel Xeon w9-3595X (60 cores / 120 threads).
- **GPU.** NVIDIA GeForce RTX 5090, index `0`, 170 SMs, 32,607 MiB, UUID `GPU-b5a08977-77c0-ab9d-8b77-f79ab71667e7`, vBIOS `98.02.2E.00.AF`, 575.00 W power limit.
- **Driver and toolchain.** Driver `620.70.10`, CUDA 13.5 (`nvcc V13.5.79`, build `cuda_13.5.r13.5/compiler.39514324_0`), `g++` GCC 14.4.1 `20260724` (Red Hat `14.4.1-5`), Meson 1.9.1 release (`-Dbuildtype=release -Ddriver_library_dir=`, `-std=c++20 -gencode=arch=compute_120,code=sm_120`), CCCL 3.7.0 (`88352debe9e15ef71628bf2006661a01b882f61f`).
- **Multi-GPU test (`monster4`).** All 8/8 GPU tests and `check_pure_sass.py` (0 FP64 SASS across 77 pure functions via `/usr/bin/uv`) passed on `monster4`, with `test-multi-gpu` verifying explicit-device execution and preserved mismatched caller devices across all 4 `NVIDIA RTX PRO 6000 Blackwell Server Edition` GPUs (devices 0, 1, 2, 3) in 975 ms.

## Continuous telemetry summary (`telemetry.log`)

- **Window.** `2026-12-26T22:35:04Z` to `2026-12-26T23:40:11Z` (3,770 samples at 1 s cadence).
- **Observed ranges (unlocked clocks).** SM clock 195 to 2917 MHz, memory clock 405 to 14001 MHz, temperature 30.36 to 79.46 C, power draw 15.18 to 587.48 W, utilization 0% to 100%.
- **Competing GPU jobs.** None. Every active process sample matched one of our benchmark binaries (`bench-dgemm`: 1,046, `bench-stiff-ode`: 988, `bench-ops`: 372, `bench-chaotic-ode`: 328, `bench-npb-ep`: 318, `bench-cccl-lib`: 219, `bench-minimd`: 160, `bench-orient2d`: 160, `bench-workloads`: 151, `bench-ipm`: 25).

## Secondary results and context

- **Synthetic 3-band IPM LP stress test (`bench_ipm.md`, `m = 4096, n = 16384`).** Computes `M = A (A D^2)^T` through full GEMM on a constructed 3-band LP (`A = [A_0 | I_m]`) without folding `I_m` into the diagonal; `Total ms` excludes buffer setup, H2D copy, and warm-up. Results: `cuBLAS_Native_FP64` 8881.04 ms (1.00x, 24 iters, CONVERGED), `cuBLAS_FP64_Emu_Dynamic` 5750.27 ms (1.54x, CONVERGED), `cuBLAS_FP64_Emu_Fixed55` 1550.64 ms (STALLED, 39 iters, `PrimalRes = 1.82e-01`, no speedup printed), `DualPipe_BitExact` 7327.35 ms (1.21x, CONVERGED), `Exact_TC_uFP64` 1364.05 ms (6.51x, DGEMM 886.00 ms, CONVERGED, `PrimalRes = 9.01e-16`).
- **Approximate emulator deviations (`miniMD`, Burrau, stiff `E5`).** On `miniMD`, approximate methods differ from native FP64 by position RMSD `<= 8.14e-13` with matching printed energy drift (`CCCL_fp32mp2_mid` runs `LJ_32k` in 3.97 ms and `EAM_32k` in 7.87 ms). On chaotic Burrau, native FP64 is not exact ground truth, so trajectory flips measure chaotic sensitivity rather than error. On stiff `E5`, `DF64_48b` converges on only 8,435/16,384 and 33,712/65,536 cells (`Max Tol Err = 5.11e+06`).
- **Workloads (`bench_workloads.md`).** Hard-input best times relative to native: `poly15 SparseOutliers` 353.59 us (`BFP64_PS_58b`, 2.02x vs `Native_FP64_Horner` 713.67 us), `stencil27 MixedScale` 572.29 us (`BFP64_ZStream_58b`, 1.03x vs 588.96 us; hybrid `uFP64_ZStream_DualPipe` 507.24 us, 1.16x), `nbody SparseOutliers` 2.29 ms (`BFP64_Cubic_58b`, 2.38x vs `Native_FP64_Cubic` 5.45 ms, faster than `Native_FP64_Tiled` 6.94 ms), `fir64 MixedScale` 515.24 us (`BFP64_58b`, 2.54x vs 1.31 ms). `TC-FP64` has no runtime range check and is skipped on hard inputs.
- **Retired CPU baseline (`bench_cpu_native.md`).** Kept as an archival 2026-12-23 Xeon w9-3595X capture backing no claim in `README.md`. Its matching AVX-512 `omp simd` source is absent from the repository history, and `benchmarks/bench_cpu_native.cpp` has no `omp simd`, hardcodes `x86-64-v3` in printouts, and includes `reset()` in miniMD timing.

## Files

| File                   | Source command                                                                | Status             |
| ---------------------- | ----------------------------------------------------------------------------- | ------------------ |
| `env.txt`              | `scripts/run_benchmarks_with_telemetry.sh`                                    | `281dd668`         |
| `telemetry.log`        | `nvidia-smi -i 0` (1 s cadence, 3,770 samples)                                | `281dd668`         |
| `generated_tables.md`  | `./scripts/generate_tables.py benchmarks/results/rtx_5090`                    | `281dd668`         |
| `bench_arch.txt`       | `./build/benchmarks/bench-arch`                                               | `281dd668`         |
| `bench_dgemm.md`       | `bench-dgemm` (`Demmel_2b`/`2c` at `N = 1024`)                                | `281dd668`         |
| `bench_ops.md`         | `bench-ops` (unified `sqrt`/`rsqrt`, fixed `BFP64 mul`, `Narrow`/`Wide` math) | `281dd668`         |
| `bench_minimd.md`      | `bench-minimd` (`LJ_32k`, `EAM_32k` Copper)                                   | `281dd668`         |
| `bench_npb_ep.md`      | `bench-npb-ep` (class B)                                                      | `281dd668`         |
| `bench_chaotic_ode.md` | `bench-chaotic-ode` (Burrau 3-body Yoshida-4)                                 | `281dd668`         |
| `bench_stiff_ode.md`   | `bench-stiff-ode` (`Max Tol Err`, `Native Share`)                             | `281dd668`         |
| `bench_orient2d.md`    | `bench-orient2d` (unified `Inline = false` filtered bench)                    | `281dd668`         |
| `bench_workloads.md`   | `bench-workloads` (`SparseOutliers`, `Max Rel Err`)                           | `281dd668`         |
| `bench_cccl_lib.md`    | `bench-cccl-lib` (`-rdc=true` default-ABI library mode)                       | `281dd668`         |
| `bench_ipm.md`         | `bench-ipm --m 4096 --n 16384`                                                | `281dd668`         |
| `bench_cpu_native.md`  | `bench-cpu-native` (2026-12-23)                                               | Retired / archival |
