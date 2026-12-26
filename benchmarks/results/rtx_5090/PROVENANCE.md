# RTX 5090 benchmark provenance

> **Audit status (2026-12-26):** The saved RTX 5090 `.md` files in this directory predate the integrity audit code fixes in `dgemm_tc.cuh`, `bench_dgemm.cu`, `bench_ipm.cu`, `bench_ops.cu`, `bench_stiff_ode.cu`, `bench_orient2d.cu`, and `bench_workloads.cu`, and span multiple capture dates (2026-12-23 to 2026-12-26) on uncommitted working trees. A single-revision re-run on `monster3` using `scripts/run_benchmarks_with_telemetry.sh` (which records one git commit hash and polls `nvidia-smi` every 1 s during execution) is scheduled once the audit commit lands.

## Telemetry scope of the 2026-12-26 capture

In the 2026-12-26 capture, `telemetry.log` recorded `nvidia-smi -i 0` samples before and after each GPU benchmark binary, not continuously during execution. All pre and post samples showed zero competing compute apps. GPU clocks were unlocked because clock locking is disabled on `monster3`.

## Retired CPU baseline (`bench_cpu_native.md`)

`bench_cpu_native.md` (2026-12-23, 120-thread Xeon w9-3595X) is retained only as an archival file and backs no claim in `README.md`. Its recorded `objdump -d` (`env.txt`) shows AVX-512 `zmm` code matching an 8-wide `omp simd` build, but the matching SIMD source is absent from the repository and git history (the current `benchmarks/bench_cpu_native.cpp` has no `omp simd`, hardcodes `x86-64-v3` in its printouts, includes `reset()` in miniMD timing, skips EP annulus counts, and showed 59.8 to 364.7 ms noise on miniMD LJ).

## Hardware and software environment (`monster3`)

- **Host.** `monster3`, Linux `6.12.0-264.24.1.el10_3.x86_64_v2`.
- **GPU.** NVIDIA GeForce RTX 5090, physical index 0, 170 SMs, 32,607 MiB, UUID `GPU-b5a08977-77c0-ab9d-8b77-f79ab71667e7`, vBIOS `98.02.2E.00.AF`, 575.00 W power limit.
- **Unlocked graphics clock.** Idle at 195 MHz graphics and 405 MHz memory at 30.36 C and 14.94 W, max 3105 MHz graphics and 14001 MHz memory. Observed active pre/post samples ranged from 1972 MHz to 2917 MHz graphics, 13801 to 14001 MHz memory, 404.42 W to 574.93 W, and 57.37 C to 78.55 C with zero competing compute apps on every sample. See `telemetry.log`.
- **NVIDIA driver.** `620.70.10`.
- **CUDA toolkit.** 13.5, `nvcc V13.5.79`, build `cuda_13.5.r13.5/compiler.39514324_0`.
- **Host compiler.** `g++` GCC 14.4.1 `20260724`, Red Hat `14.4.1-5`.
- **CCCL revision.** `88352debe9e15ef71628bf2006661a01b882f61f`, CCCL 3.7.0 under `subprojects/cccl`.
- **Build configuration.** Meson 1.9.1 release with `-Dbuildtype=release -Ddriver_library_dir=`, `-std=c++20 -gencode=arch=compute_120,code=sm_120`. All temp and cache directories stayed inside `~/fp64-emu/build/` via `~/fp64-emu/.envrc`.
- **CCCL library ABI build.** `bench-cccl-lib` builds an isolated `-rdc=true` static library `benchmarks/cccl_fpemu_lib.cu` and executable `benchmarks/bench_cccl_lib.cu` using the default ABI with `-D_CCCL_FPEMU_BUILD_LIB` and `-DCCCL_FPEMU_LIB=1`.

## Files in this capture

| File                   | Command                                                                                                         | Date       | Status                                                             | Contents                                                            |
| ---------------------- | --------------------------------------------------------------------------------------------------------------- | ---------- | ------------------------------------------------------------------ | ------------------------------------------------------------------- |
| `env.txt`              | `nvidia-smi`, `nvcc --version`, `g++ --version`, `lscpu`                                                        | 2026-12-23 | Archival                                                           | Host/GPU environment metadata                                       |
| `telemetry.log`        | `nvidia-smi -i 0` pre/post each GPU binary                                                                      | 2026-12-26 | Pre-audit                                                          | Pre/post clocks, power, temp, and compute apps                      |
| `bench_arch.txt`       | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-arch`                                                          | 2026-12-23 | Pre-audit                                                          | Raw pipe throughput and dual-pipe probes                            |
| `bench_ops.md`         | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-ops --devices 0 --stopping-criterion entropy --md ...`         | 2026-12-26 | Stale (`sqrt`/`rsqrt`/`BFP64 mul`/math `Wide`)                     | Scalar ops and narrow-domain transcendentals                        |
| `bench_dgemm.md`       | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-dgemm --devices 0 --stopping-criterion entropy --md ...`       | 2026-12-26 | Stale (`dgemm_tc`, Kulisch ref, balanced cuBLAS, Demmel `2b`/`2c`) | DGEMM methods across `Uniform`, `WideRange`, `DiagScale`            |
| `bench_ipm.md`         | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-ipm --m <1024..4096> --n0 <3072..12288>`                       | 2026-12-26 | Stale (`dgemm_tc`, `STALLED` speedup fix)                          | Synthetic 3-band IPM LP stress test                                 |
| `bench_minimd.md`      | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-minimd --devices 0 --stopping-criterion entropy --md ...`      | 2026-12-26 | Pre-audit                                                          | `miniMD` `LJ_32k` and `EAM_32k` Copper (`Cu_u6.eam`)                |
| `bench_npb_ep.md`      | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-npb-ep --devices 0 --stopping-criterion entropy --md ...`      | 2026-12-26 | Pre-audit                                                          | NPB EP class B                                                      |
| `bench_chaotic_ode.md` | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-chaotic-ode --devices 0 --stopping-criterion entropy --md ...` | 2026-12-26 | Pre-audit                                                          | Burrau 3-body Yoshida-4                                             |
| `bench_stiff_ode.md`   | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-stiff-ode --devices 0 --stopping-criterion entropy --md ...`   | 2026-12-26 | Stale (added `Max Tol Err` and `Native Share`)                     | Batched `RODAS5P` `Robertson` and `E5`                              |
| `bench_orient2d.md`    | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-orient2d --devices 0 --stopping-criterion entropy --md ...`    | 2026-12-26 | Stale (unified `TwoSum` in filtered bench)                         | `orient2d` `Random`, `NearCollinear`, `WideNearCollinear`, filtered |
| `bench_cccl_lib.md`    | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-cccl-lib --devices 0 --stopping-criterion entropy --md ...`    | 2026-12-23 | Pre-audit                                                          | Isolated `-rdc=true` default-ABI CCCL library mode                  |
| `bench_workloads.md`   | `CUDA_VISIBLE_DEVICES=0 ./build/benchmarks/bench-workloads --devices 0 --stopping-criterion entropy --md ...`   | 2026-12-26 | Stale (renamed `SparseOutliers`, added pure rel err)               | `poly15`, `stencil27`, `nbody`, `fir64`                             |
| `bench_cpu_native.md`  | `./build/benchmarks/bench-cpu-native --md ...`                                                                  | 2026-12-23 | Retired (no claim)                                                 | Archival Xeon capture; matching SIMD source lost                    |
