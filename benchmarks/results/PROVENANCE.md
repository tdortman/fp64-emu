# Benchmark provenance

All raw result files in this directory were collected in a single locked-clock session on 2026-12-22.

## Hardware and software environment

- **GPU:** NVIDIA GeForce RTX 5070 Ti (`sm_120`, 70 SMs, 16 GiB GDDR7, vBIOS `98.03.58.00.20`, power limit `250.00 W`)
- **Graphics clock:** locked with `sudo nvidia-smi -lgc 2400,2400` (`nvidia-smi --query-gpu=clocks.current.graphics` reported `2385 MHz` before the run and `2392 MHz` after the run; reset with `sudo nvidia-smi -rgc` on exit)
- **NVIDIA driver:** `620.85.02`
- **CUDA toolkit:** `13.5` (`nvcc V13.5.37`, build `cuda_13.5.r13.5/compiler.39125733_0`)
- **Host compiler:** `g++ (GCC) 16.2.0`
- **CCCL revision:** `486de1c44daf7d1a343cbbf0f5477e9bea8ad600` (`subprojects/cccl`)
- **Build configuration:** Meson release (`-Dbuildtype=release`, `-std=c++20 -gencode=arch=compute_120,code=sm_120`)

## Files and commands

| File | Command |
| ---- | ------- |
| `bench_ops_2400mhz.md` | `./build/benchmarks/bench-ops --stopping-criterion entropy --md benchmarks/results/bench_ops_2400mhz.md` |
| `bench_workloads_2400mhz.md` | `./build/benchmarks/bench-workloads --stopping-criterion entropy --md benchmarks/results/bench_workloads_2400mhz.md` |
| `bench_orient2d_2400mhz.md` | `./build/benchmarks/bench-orient2d --stopping-criterion entropy --md benchmarks/results/bench_orient2d_2400mhz.md` |
| `bench_npb_ep_2400mhz.md` | `./build/benchmarks/bench-npb-ep --stopping-criterion entropy --md benchmarks/results/bench_npb_ep_2400mhz.md` |

## Formal proof and differential verification environment

- **Lean toolchain:** `leanprover/lean4:v4.38.0-rc2` (`commit f0762daa887268d43a6198ba4c4eed7f8e3ad59b`)
- **IEEE-754 specification library:** `kim-em/lean-hardware-float` pinned at `c992de6c0d284a4b2f92db44bb7b18af6cf3260b` (`v4.38.0-rc2-patch1`)
- **Rebuild proofs & axiom audit:** `nix develop -c bash -c 'cd proofs && lake build && lake env lean Ufp64Proofs/Axioms.lean'`
- **GPU-vs-Lean vector verification:** `./build/tests/dump-ufp64-vectors | ./proofs/.lake/build/bin/ufp64-verify`
