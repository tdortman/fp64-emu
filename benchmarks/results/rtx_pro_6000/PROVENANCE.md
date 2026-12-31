# RTX PRO 6000 Blackwell benchmark provenance

All logs in this directory (`runs/`, `env.txt`, `telemetry.log`, `bench_arch.txt`, `ablation_resources.md`, and `generated_tables.md`) were captured from the working tree on top of commit `a5ae6e5b27ea4f59113d7b61bf9b42caeb2ecdd8` (`--allow-dirty`, identical source to the subsequent commit series) on `monster4` with `REPEATS=3` and varied `Method` axis order (run 1 natural, run 2 reversed, run 3 seeded shuffle, recorded in `runs/order.txt`).

## Hardware and software environment

- **Host.** `monster4`, Linux `6.12.0-264.24.1.el10_3.x86_64_v2`, AMD EPYC 9455P (48 cores / 48 threads).
- **GPU.** NVIDIA RTX PRO 6000 Blackwell Server Edition (`sm_120`), index `3` (`CUDA_VISIBLE_DEVICES=3`), 188 SMs, 97,887 MiB ECC GDDR7, UUID `GPU-daf02957-6ecd-7670-12d9-092e4efec0c1`, vBIOS `98.02.67.00.0A`, 600.00 W power limit, 2,430 MHz max SM clock, 12,481 MHz max memory clock.
- **Driver and toolchain.** Driver `620.70.10`, CUDA 13.5 (`nvcc V13.5.79`, build `cuda_13.5.r13.5/compiler.39514324_0`), `g++` GCC 14.4.1 `20260724` (Red Hat `14.4.1-5`), Meson 1.13.1 release (`-Dbuildtype=release -Ddriver_library_dir= -Dgpu_archs=120`, `-std=c++20 -gencode=arch=compute_120,code=sm_120`), CCCL `3.6.0` (`88352debe9e15ef71628bf2006661a01b882f61f`).

## Continuous telemetry summary (`telemetry.log`)

- **Windows.** Two segments totaling 18,274 samples at 1 s cadence (18,063 active samples at `>= 50%` GPU utilisation):
  - Segment 1 (`2026-12-30T18:22:39Z` to `2026-12-30T23:18:06Z`, 17,728 total, 17,528 active) captured the full benchmark suite.
  - Segment 2 (`2026-12-31T17:14:14Z` to `2026-12-31T17:23:19Z`, 546 total, 535 active) refreshed `bench-nn-verify` with the VNN-COMP `mscn_2048d` workload.
- **Clocks, power, and temperature.** Across all 18,063 active samples, SM clock median was 2,422 MHz (p10 2,407 MHz, active range 2,085 to 2,430 MHz; overall 180 to 2,430 MHz), memory clock 405 to 12,481 MHz, active power median 304.2 W (active range 107.2 to 612.2 W; overall 34.70 to 612.21 W), and temperature 31.29 to 77.28 C (active median 60 C).
- **Isolation.** Zero foreign GPU processes on device `3` across all 18,274 samples.

## Notes and limits

- **Blackwell Server `sm_120` pipe mix (`bench_arch.txt`).** Per-SM rates match RTX 5090 (`IADD3` `70.0`, `IADD.64` `69.1`, `IMAD.WIDE` `35.0`, `IMAD` `70.0`, `DFMA` `1.8`, `MMA.S8` `0.27` warp-MMA/SM/clk at 897.3 TOP/s, and full-rate `MMA.FP8` at `0.27` warp-MMA/SM/clk and 890.5 TFLOP/s). With 188 SMs locked near 2,422 MHz under a 600 W server power envelope, it beats RTX 5090 on compute-heavy Tensor Core DGEMM (`5.75 ms` vs `6.36 ms`, 15.13x over `cuBLAS_Native_FP64`) and holds the tightest multi-run spreads across all four GPUs.
- **Sound neural network verification (`runs/bench_nn_verify.run{1..3}.md`).** Evaluates official VNN-COMP `nn4sys / mscn_2048d` (`MSCN_2048d_BaB2048`: `Exact_TC_uFP64_Intv` 26.136 ms vs `GPUPoly_Scalar_FP64` 618.081 ms, 23.65x, 2048/2048 verified, 0 violations; `MSCN_2048d_DeepPoly`: 43.185 ms, 19.32x, 3/8 verified) plus `IllCond_Soundness` (2.909 ms, 512/512 verified vs 0/512 for GPUPoly and Rump, and 230 false verifications for unsound cuBLAS).
- **Synthetic 3-band IPM LP (`runs/bench_ipm.run{1..3}.md`, `m = 4096, n = 16384`).** Stress test only, kept out of headline claims for the reasons noted in `../rtx_5090/PROVENANCE.md` (`Exact_TC_uFP64` 1,450.19 ms vs `cuBLAS_Native_FP64` 9,556.61 ms, 6.59x total; `cuBLAS_FP64_Emu_Fixed55` stalled at `PrimalRes = 2.35e-01`).
- **Transcendentals (`runs/bench_ops.run{1..3}.md`).** All 38 `Narrow` and `Wide` ops across all 4 methods finished with zero skips and zero non-finite outputs.
- **Zero-FP64 SASS check (`ablation_resources.md`).** `collect_ablation_resources.py --check-zero-fp64` verified 0 FP64 SASS opcodes in every `uFP64*` kernel on `sm_120`.

## Files

| File                                  | Source command                                                                                                | Status     |
| ------------------------------------- | ------------------------------------------------------------------------------------------------------------- | ---------- |
| `env.txt`                             | `REPEATS=3 scripts/run_benchmarks_with_telemetry.py --build-dir build-sm120 benchmarks/results/rtx_pro_6000`  | `a5ae6e5`+ |
| `telemetry.log`                       | `nvidia-smi -i 3` (1 s cadence, 18,274 samples)                                                               | `a5ae6e5`+ |
| `generated_tables.md`                 | `scripts/generate_tables.py --markdown benchmarks/results/rtx_pro_6000`                                       | `a5ae6e5`+ |
| `bench_arch.txt`                      | `build-sm120/benchmarks/bench-arch`                                                                           | `a5ae6e5`+ |
| `ablation_resources.md`               | `scripts/collect_ablation_resources.py --arch sm_120 --check-zero-fp64 build-sm120/benchmarks/bench-ablation` | `a5ae6e5`+ |
| `runs/order.txt`                      | Recorded `Method` axis order per binary and repeat                                                            | `a5ae6e5`+ |
| `runs/bench_dgemm.run{1..3}.md`       | `bench-dgemm` (`N = 1024..4096`, Demmel `2b`/`2c`, outlier/band/K sweep)                                      | `a5ae6e5`+ |
| `runs/bench_ops.run{1..3}.md`         | `bench-ops` (scalar ops and 19 transcendentals, `Narrow` and `Wide`)                                          | `a5ae6e5`+ |
| `runs/bench_minimd.run{1..3}.md`      | `bench-minimd` (`LJ_32k`, `EAM_32k`)                                                                          | `a5ae6e5`+ |
| `runs/bench_npb_ep.run{1..3}.md`      | `bench-npb-ep` (Class B)                                                                                      | `a5ae6e5`+ |
| `runs/bench_chaotic_ode.run{1..3}.md` | `bench-chaotic-ode` (Burrau 3-body)                                                                           | `a5ae6e5`+ |
| `runs/bench_stiff_ode.run{1..3}.md`   | `bench-stiff-ode` (`E5`, `Robertson`, 16k and 65k cells)                                                      | `a5ae6e5`+ |
| `runs/bench_orient2d.run{1..3}.md`    | `bench-orient2d` (`NearCollinear`, `WideNearCollinear`)                                                       | `a5ae6e5`+ |
| `runs/bench_workloads.run{1..3}.md`   | `bench-workloads` (`RandomOutliers` 0.1%, 1%, 5% sweeps)                                                      | `a5ae6e5`+ |
| `runs/bench_cccl_lib.run{1..3}.md`    | `bench-cccl-lib` (`-rdc=true` default-ABI library mode)                                                       | `a5ae6e5`+ |
| `runs/bench_ablation.run{1..3}.md`    | `bench-ablation` (unpacked vs packed vs AoS layout and register pressure)                                     | `a5ae6e5`+ |
| `runs/bench_nn_verify.run{1..3}.md`   | `bench-nn-verify` (VNN-COMP `mscn_2048d` BaB/DeepPoly and `IllCond_Soundness`)                                | `a5ae6e5`+ |
| `runs/bench_ipm.run{1..3}.md`         | `bench-ipm --m 4096 --n 16384`                                                                                | `a5ae6e5`+ |
