# RTX 4090 benchmark provenance

All logs in this directory (`runs/`, `env.txt`, `telemetry.log`, `bench_arch.txt`, `ablation_resources.md`, and `generated_tables.md`) were captured from the working tree on top of commit `a5ae6e5b27ea4f59113d7b61bf9b42caeb2ecdd8` (`--allow-dirty`, identical source to the subsequent commit series) on `monster1` with `REPEATS=3` and varied `Method` axis order (run 1 natural, run 2 reversed, run 3 seeded shuffle, recorded in `runs/order.txt`).

## Hardware and software environment

- **Host.** `monster1`, Linux `6.12.0-264.24.1.el10_3.x86_64`, AMD Ryzen Threadripper 3990X (64 cores / 128 threads).
- **GPU.** NVIDIA GeForce RTX 4090 (`sm_89`), index `0`, 128 SMs, 24,564 MiB, UUID `GPU-3aba70b9-d5f5-2d1f-a30b-39a642601454`, vBIOS `95.02.18.00.C1`, 450.00 W power limit, 3,120 MHz max SM clock, 10,501 MHz max memory clock.
- **Driver and toolchain.** Driver `620.70.10`, CUDA 13.5 (`nvcc V13.5.79`, build `cuda_13.5.r13.5/compiler.39514324_0`), `g++` GCC 14.4.1 `20260724` (Red Hat `14.4.1-5`), Meson 1.13.1 release (`-Dbuildtype=release -Ddriver_library_dir= -Dgpu_archs=89`, `-std=c++20 -gencode=arch=compute_89,code=sm_89`), CCCL `3.6.0` (`88352debe9e15ef71628bf2006661a01b882f61f`).

## Continuous telemetry summary (`telemetry.log`)

- **Windows.** Two segments totaling 21,519 samples at 1 s cadence (21,297 active samples at `>= 50%` GPU utilisation):
  - Segment 1 (`2026-12-30T18:30:25Z` to `2026-12-31T00:19:44Z`, 20,960 total, 20,752 active) captured the full benchmark suite.
  - Segment 2 (`2026-12-31T17:01:29Z` to `2026-12-31T17:10:47Z`, 559 total, 545 active) refreshed `bench-nn-verify` with the VNN-COMP `mscn_2048d` workload.
- **Clocks, power, and temperature.** Across all 21,297 active samples, SM clock median was 2,760 MHz (p10 2,655 MHz, active range 2,250 to 2,790 MHz; overall 210 to 2,790 MHz), memory clock 405 to 10,501 MHz, active power median 348.2 W (active range 93.9 to 473.6 W; overall 22.52 to 473.60 W), and temperature 42.07 to 77.47 C (active median 65 C).
- **Isolation.** Zero foreign GPU processes on device `0` across all 21,519 samples.

## Notes and limits

- **Ada `sm_89` pipe mix (`bench_arch.txt`).** `MMA.S8` (`0.29` warp-MMA/SM/clk, 723.7 TOP/s), `DFMA` (`1.9` inst/SM/clk), `IMAD` (`66.8`), `LOP3` (`71.9`), `SHF.R` (`72.0`), and `MUFU.RCP64H`/`RSQ64H` (`18.3`) maintain full throughput, while `IADD3` (`33.2`), `IADD.64` (`33.1`), and `IMAD.WIDE` (`26.5`) match Ampere `sm_86` rather than Blackwell `sm_120`. Scalar `ufp64` speedups therefore track A40 closely, while INT8 Tensor Core DGEMM reaches 13.27x over `cuBLAS_Native_FP64`.
- **Sound neural network verification (`runs/bench_nn_verify.run{1..3}.md`).** Evaluates official VNN-COMP `nn4sys / mscn_2048d` (`MSCN_2048d_BaB2048`: `Exact_TC_uFP64_Intv` 40.311 ms vs `GPUPoly_Scalar_FP64` 756.139 ms, 18.76x, 2048/2048 verified, 0 violations; `MSCN_2048d_DeepPoly`: 69.666 ms, 14.37x, 3/8 verified) plus `IllCond_Soundness` (4.418 ms, 512/512 verified vs 0/512 for GPUPoly and Rump, and 227 false verifications for unsound cuBLAS).
- **Synthetic 3-band IPM LP (`runs/bench_ipm.run{1..3}.md`, `m = 4096, n = 16384`).** Stress test only, kept out of headline claims for the reasons noted in `../rtx_5090/PROVENANCE.md` (`Exact_TC_uFP64` 1,953.89 ms vs `cuBLAS_Native_FP64` 11,972.60 ms, 6.13x total; `cuBLAS_FP64_Emu_Fixed55` stalled at `PrimalRes = 2.48e-01`).
- **Transcendentals (`runs/bench_ops.run{1..3}.md`).** All 38 `Narrow` and `Wide` ops across all 4 methods finished with zero skips and zero non-finite outputs.
- **Zero-FP64 SASS check (`ablation_resources.md`).** `collect_ablation_resources.py --check-zero-fp64` verified 0 FP64 SASS opcodes in every `uFP64*` kernel on `sm_89`.

## Files

| File                                  | Source command                                                                                              | Status     |
| ------------------------------------- | ----------------------------------------------------------------------------------------------------------- | ---------- |
| `env.txt`                             | `REPEATS=3 scripts/run_benchmarks_with_telemetry.py --build-dir build-sm89 benchmarks/results/rtx_4090`     | `a5ae6e5`+ |
| `telemetry.log`                       | `nvidia-smi -i 0` (1 s cadence, 21,519 samples)                                                             | `a5ae6e5`+ |
| `generated_tables.md`                 | `scripts/generate_tables.py --markdown benchmarks/results/rtx_4090`                                         | `a5ae6e5`+ |
| `bench_arch.txt`                      | `build-sm89/benchmarks/bench-arch`                                                                          | `a5ae6e5`+ |
| `ablation_resources.md`               | `scripts/collect_ablation_resources.py --arch sm_89 --check-zero-fp64 build-sm89/benchmarks/bench-ablation` | `a5ae6e5`+ |
| `runs/order.txt`                      | Recorded `Method` axis order per binary and repeat                                                          | `a5ae6e5`+ |
| `runs/bench_dgemm.run{1..3}.md`       | `bench-dgemm` (`N = 1024..4096`, Demmel `2b`/`2c`, outlier/band/K sweep)                                    | `a5ae6e5`+ |
| `runs/bench_ops.run{1..3}.md`         | `bench-ops` (scalar ops and 19 transcendentals, `Narrow` and `Wide`)                                        | `a5ae6e5`+ |
| `runs/bench_minimd.run{1..3}.md`      | `bench-minimd` (`LJ_32k`, `EAM_32k`)                                                                        | `a5ae6e5`+ |
| `runs/bench_npb_ep.run{1..3}.md`      | `bench-npb-ep` (Class B)                                                                                    | `a5ae6e5`+ |
| `runs/bench_chaotic_ode.run{1..3}.md` | `bench-chaotic-ode` (Burrau 3-body)                                                                         | `a5ae6e5`+ |
| `runs/bench_stiff_ode.run{1..3}.md`   | `bench-stiff-ode` (`E5`, `Robertson`, 16k and 65k cells)                                                    | `a5ae6e5`+ |
| `runs/bench_orient2d.run{1..3}.md`    | `bench-orient2d` (`NearCollinear`, `WideNearCollinear`)                                                     | `a5ae6e5`+ |
| `runs/bench_workloads.run{1..3}.md`   | `bench-workloads` (`RandomOutliers` 0.1%, 1%, 5% sweeps)                                                    | `a5ae6e5`+ |
| `runs/bench_cccl_lib.run{1..3}.md`    | `bench-cccl-lib` (`-rdc=true` default-ABI library mode)                                                     | `a5ae6e5`+ |
| `runs/bench_ablation.run{1..3}.md`    | `bench-ablation` (unpacked vs packed vs AoS layout and register pressure)                                   | `a5ae6e5`+ |
| `runs/bench_nn_verify.run{1..3}.md`   | `bench-nn-verify` (VNN-COMP `mscn_2048d` BaB/DeepPoly and `IllCond_Soundness`)                              | `a5ae6e5`+ |
| `runs/bench_ipm.run{1..3}.md`         | `bench-ipm --m 4096 --n 16384`                                                                              | `a5ae6e5`+ |
