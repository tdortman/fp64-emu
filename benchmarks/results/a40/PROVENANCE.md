# NVIDIA A40 benchmark provenance

All logs in this directory (`runs/`, `env.txt`, `telemetry.log`, `bench_arch.txt`, `ablation_resources.md`, and `generated_tables.md`) were captured from the working tree on top of commit `a5ae6e5b27ea4f59113d7b61bf9b42caeb2ecdd8` (`--allow-dirty`, identical source to the subsequent commit series) on MOGON-NHR node `gpu0301` (`a40` partition) with `REPEATS=3` and varied `Method` axis order (run 1 natural, run 2 reversed, run 3 seeded shuffle, recorded in `runs/order.txt`).

## Hardware and software environment

- **Host.** `gpu0301`, Linux `4.18.0-553.100.1.el8_10.x86_64`, dual-socket AMD EPYC 7713 (128 cores / 128 threads).
- **GPU.** NVIDIA A40 (`sm_86`), index `0`, 84 SMs, 46,068 MiB, UUID `GPU-6311ecce-5a8d-62dc-2f76-81f42b06c459`, vBIOS `94.02.5C.00.03`, 300.00 W power limit, 1,740 MHz max SM clock, 7,251 MHz max memory clock.
- **Driver and toolchain.** Driver `590.48.01`, CUDA 13.3 (`nvcc V13.3.33`, build `cuda_13.3.r13.3/compiler.37862127_0`), `g++` GCC 13.3.0, Meson 1.12.0 release (`-Dbuildtype=release -Ddriver_library_dir=/usr/lib64 -Dgpu_archs=86`, `-std=c++20 -gencode=arch=compute_86,code=sm_86`), CCCL `3.6.0` (`88352debe9e15ef71628bf2006661a01b882f61f`).

## Continuous telemetry summary (`telemetry.log`)

- **Windows.** Two Slurm segments on `gpu0301` totaling 28,631 samples at 1 s cadence (28,417 active samples at `>= 50%` GPU utilisation):
  - Segment 1 (`2026-12-30T18:46:10Z` to `2026-12-31T00:37:59Z`, 21,110 total, 20,965 active) hit the 6 h Slurm wall-time limit during `bench-orient2d`.
  - Segment 2 (`2026-12-31T02:07:37Z` to `2026-12-31T04:12:57Z`, 7,521 total, 7,452 active) resumed with `--resume` and completed the remaining suites.
- **Clocks, power, and temperature.** Across all 28,417 active samples, SM clock median was 1,725 MHz (p10 1,545 MHz, active range 1,230 to 1,740 MHz; overall 210 to 1,740 MHz), memory clock 405 to 7,251 MHz, active power median 285.6 W (active range 86.5 to 322.9 W; overall 22.27 to 322.88 W), and temperature 42.0 to 85.0 C (active median 80 C).
- **Isolation.** Zero foreign GPU processes on device `0` across all 28,631 samples.

## Notes and limits

- **Ampere `sm_86` pipe mix (`bench_arch.txt`).** `MMA.S8` (`0.26` warp-MMA/SM/clk, 298.7 TOP/s), `DFMA` (`1.8` inst/SM/clk), `IMAD` (`66.9`), `LOP3` (`65.7`), `SHF.R` (`65.7`), and `MUFU.RCP64H`/`RSQ64H` (`16.7`) hold the same ratio to native FP64 on A40 as on Blackwell `sm_120`. `IADD3` (`33.4`) and `IADD.64` (`33.2`) run at half rate relative to `sm_120` (`69.9`/`69.4`), and `IMAD.WIDE` runs at `26.6` vs `35.0` to `35.3`, which lowers pure-integer scalar `ufp64` ratios by roughly 10% to 25% while INT8 Tensor Core DGEMM keeps a 13.15x speedup over `cuBLAS_Native_FP64`.
- **`bench_orient2d.run1.md` capture window.** Run 1 came from the prior Dec 30 A40 capture while runs 2 and 3 ran in Segment 2 on Dec 31 (`Native_FP64` 1.891 / 1.905 / 1.897 ms and `uFP64` 2.174 / 2.149 / 2.137 ms, consistent within 1%).
- **Sound neural network verification (`runs/bench_nn_verify.run{1..3}.md`).** Evaluates official VNN-COMP `nn4sys / mscn_2048d` (`MSCN_2048d_BaB2048`: `Exact_TC_uFP64_Intv` 84.421 ms vs `GPUPoly_Scalar_FP64` 1,898.0 ms, 22.48x, 2048/2048 verified, 0 violations; `MSCN_2048d_DeepPoly`: 124.879 ms, 18.99x, 3/8 verified) plus `IllCond_Soundness` (9.841 ms, 512/512 verified vs 0/512 for GPUPoly and Rump, and 227 false verifications for unsound cuBLAS).
- **Synthetic 3-band IPM LP (`runs/bench_ipm.run{1..3}.md`, `m = 4096, n = 16384`).** Stress test only, kept out of headline claims for the reasons noted in `../rtx_5090/PROVENANCE.md` (`Exact_TC_uFP64` 4,046.36 ms vs `cuBLAS_Native_FP64` 29,421.33 ms, 7.27x total; `cuBLAS_FP64_Emu_Fixed55` converged on A40 in 5,724.76 ms).
- **Transcendentals (`runs/bench_ops.run{1..3}.md`).** All 38 `Narrow` and `Wide` ops across all 4 methods finished with zero skips and zero non-finite outputs.
- **Zero-FP64 SASS check (`ablation_resources.md`).** `collect_ablation_resources.py --check-zero-fp64` verified 0 FP64 SASS opcodes in every `uFP64*` kernel on `sm_86`.

## Files

| File                                  | Source command                                                                                              | Status     |
| ------------------------------------- | ----------------------------------------------------------------------------------------------------------- | ---------- |
| `env.txt`                             | `REPEATS=3 scripts/run_benchmarks_with_telemetry.py --build-dir build-sm86 benchmarks/results/a40`          | `a5ae6e5`+ |
| `telemetry.log`                       | `nvidia-smi -i 0` (1 s cadence, 28,631 samples)                                                             | `a5ae6e5`+ |
| `generated_tables.md`                 | `scripts/generate_tables.py --markdown benchmarks/results/a40`                                              | `a5ae6e5`+ |
| `bench_arch.txt`                      | `build-sm86/benchmarks/bench-arch`                                                                          | `a5ae6e5`+ |
| `ablation_resources.md`               | `scripts/collect_ablation_resources.py --arch sm_86 --check-zero-fp64 build-sm86/benchmarks/bench-ablation` | `a5ae6e5`+ |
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
