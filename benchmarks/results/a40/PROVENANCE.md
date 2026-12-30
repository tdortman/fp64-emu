# NVIDIA A40 benchmark provenance

All logs in this directory (`runs/`, `env.txt`, `telemetry.log`, `bench_arch.txt`, and `generated_tables.md`) were captured from commit `2c977ac8a8559e16a480046b89abed0aa251af9e` (`0.7.0`) on MOGON-NHR node `gpu0302` (`a40` partition) with `REPEATS=1`.

## Hardware and software environment

- **Host.** `gpu0302`, Linux `4.18.0-553.184.1.el8_10.x86_64`, dual-socket AMD EPYC 7713 (128 cores / 128 threads).
- **GPU.** NVIDIA A40 (`sm_86`), index `0`, 84 SMs, 46,068 MiB, UUID `GPU-5808a172-ac7e-d3f3-48d2-7f5727b953c6`, vBIOS `94.02.5C.00.03`, 300.00 W power limit, 1,740 MHz max SM clock.
- **Driver and toolchain.** Driver `595.112.07`, CUDA 13.3 (`nvcc V13.3.33`, build `cuda_13.3.r13.3/compiler.37862127_0`), `g++` GCC 13.3.0, Meson 1.12.0 release (`-Dbuildtype=release -Ddriver_library_dir=/usr/lib64 -Dgpu_archs=86`, `-std=c++20 -gencode=arch=compute_86,code=sm_86`), CCCL `3.6.0` (`88352debe9e15ef71628bf2006661a01b882f61f`).

## Continuous telemetry summary (`telemetry.log`)

- **Window.** `2026-12-29T21:57:59Z` to `2026-12-30T01:02:19Z` (11,049 samples at 1 s cadence; 10,965 active samples at `>= 50%` GPU utilisation).
- **Clocks and power.** Active SM clock median 1,665 MHz (p10 1,500 MHz, min 1,215 MHz, max 1,740 MHz) against the 300 W power limit; active power median 297.7 W (min 78.7 W, max 313.9 W); temperature 44 to 87 °C (median 84 °C).
- **Isolation.** Zero competing GPU processes on device `0` across all 11,049 samples.

## Notes and limits

- **Single repeat (`REPEATS=1`).** Each benchmark ran once, so `generated_tables.md` reports single-run cold GPU medians from NVBench without multi-run half-ranges.
- **Ampere `sm_86` vs Blackwell `sm_120` pipe mix (`bench_arch.txt`).** `MMA.S8` (`0.26` vs `0.27` warp-MMA/SM/clk), `DFMA` (`1.8` vs `1.8`), `IMAD` (`66.9` vs `70.6`), `LOP3` (`65.7` vs `69.2`), `SHF.R` (`65.7` vs `70.3`), and `MUFU.RCP64H`/`RSQ64H` (`16.7` vs `17.6`) hold the same ratio to native FP64 on A40 as on RTX 5090. `IADD3` and `IADD.64` run at half rate on `sm_86` (`33.2` vs `69.0` inst/SM/clk) and `IMAD.WIDE` runs at `0.76x` (`26.6` vs `35.1`), which lowers pure-integer scalar `ufp64` ratios by roughly 10% to 25% while INT8 Tensor Core DGEMM keeps its full 12.8x speedup over `cuBLAS_Native_FP64`.
- **Synthetic 3-band IPM LP (`runs/bench_ipm.run1.md`, `m = 4096, n = 16384`).** Stress test only, kept out of headline claims for the same reasons noted in `../rtx_5090/PROVENANCE.md` (`Exact_TC_uFP64` 4,138.11 ms vs `cuBLAS_Native_FP64` 29,451.26 ms, 7.12x total, 9.23x DGEMM).
- **Transcendentals (`runs/bench_ops.run1.md`).** All 38 `Narrow` and `Wide` ops across all 4 methods (`Native_FP64`, `uFP64_Exact`, `uFP64_Exact_Native`, `uFP64_Fast`) finished with zero skips and zero non-finite outputs.

## Files

| File | Source command | Status |
| --- | --- | --- |
| `env.txt` | `BUILD_DIR=build-sm86 REPEATS=1 ./scripts/run_benchmarks_with_telemetry.py benchmarks/results/a40` | `2c977ac` |
| `telemetry.log` | `nvidia-smi -i 0` (1 s cadence, 11,049 samples) | `2c977ac` |
| `generated_tables.md` | `./scripts/generate_tables.py --markdown benchmarks/results/a40` | `2c977ac` |
| `bench_arch.txt` | `./build-sm86/benchmarks/bench-arch` | `2c977ac` |
| `runs/order.txt` | Recorded `Method` axis order per binary | `2c977ac` |
| `runs/bench_dgemm.run1.md` | `bench-dgemm` (`N = 4096`, Demmel `2b`/`2c`, outlier/band/K sweep) | `2c977ac` |
| `runs/bench_ops.run1.md` | `bench-ops` (scalar ops and 19 transcendentals, `Narrow` and `Wide`) | `2c977ac` |
| `runs/bench_minimd.run1.md` | `bench-minimd` (`LJ_32k`, `EAM_32k`) | `2c977ac` |
| `runs/bench_npb_ep.run1.md` | `bench-npb-ep` (Class B) | `2c977ac` |
| `runs/bench_chaotic_ode.run1.md` | `bench-chaotic-ode` (Burrau 3-body) | `2c977ac` |
| `runs/bench_stiff_ode.run1.md` | `bench-stiff-ode` (`E5`, `Robertson`, 16k and 65k cells) | `2c977ac` |
| `runs/bench_orient2d.run1.md` | `bench-orient2d` (`NearCollinear`, `WideNearCollinear`) | `2c977ac` |
| `runs/bench_workloads.run1.md` | `bench-workloads` (`RandomOutliers` 0.1%, 1%, 5% sweeps) | `2c977ac` |
| `runs/bench_cccl_lib.run1.md` | `bench-cccl-lib` (`-rdc=true` default-ABI library mode) | `2c977ac` |
| `runs/bench_ipm.run1.md` | `bench-ipm --m 4096 --n 16384` | `2c977ac` |
