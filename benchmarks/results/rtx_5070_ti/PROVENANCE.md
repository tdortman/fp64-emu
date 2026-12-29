# Benchmark provenance

`bench_ops_2400mhz.md` and `bench_npb_ep_2400mhz.md` were refreshed at locked 2400 MHz on 2026-12-25 after the Q62/Q61 transcendental rewrite (`math.cuh`) and `Unpacked<U>::log` decoupling (`arithmetic_policies.cuh`), unlocking back to `180 MHz` afterward. Five other GPU result files (`bench_dgemm`, `bench_minimd`, `bench_chaotic_ode`, `bench_stiff_ode`, and `bench_orient2d`) come from locked-2400 MHz runs collected on 2026-12-24 (`15:15:23+01:00` to `16:15:05+01:00`, `2385 MHz` to `2392 MHz`). `bench_workloads_2400mhz.md` comes from the earlier locked-2400 MHz capture on the same day (`14:47:35+01:00` to `14:52:03+01:00`, `2385 MHz` to `2355 MHz`). `bench_cccl_lib_2400mhz.md` and `bench_cpu_native.md` remain from `2026-12-23`.

## Hardware and software environment

- **GPU:** NVIDIA GeForce RTX 5070 Ti (`sm_120`, 70 SMs, 16 GiB GDDR7, vBIOS `98.03.58.00.20`, power limit `250.00 W`)
- **Graphics clock:** locked with `sudo nvidia-smi -lgc 2400,2400`. Across the 7-benchmark refresh (`15:15:24` to `16:15:04`), active samples held `2385 MHz` to `2392 MHz`, `13801` to `14001 MHz` memory, `45.47 C` to `58.70 C`, and `109.57 W` to `175.76 W`, unlocking back to `180 MHz` idle after completion. The `bench_workloads_2400mhz.md` capture started at `2385 MHz` (`159.99 W`, `51.67 C`) and ended at `2355 MHz` (`187.38 W`, `56.39 C`).
- **NVIDIA driver:** `620.85.02`
- **CUDA toolkit:** `13.5` (`nvcc V13.5.37`, build `cuda_13.5.r13.5/compiler.39125733_0`)
- **Host CPU:** `AMD Ryzen 9 5900X 12-Core Processor` (24 OpenMP threads)
- **Host compiler:** `g++ (GCC) 16.2.0`
- **CCCL revision:** `88352debe9e15ef71628bf2006661a01b882f61f` (`3.7.0`, `cuda::` namespace, `subprojects/cccl`)
- **Build configuration:** Meson release (`-Dbuildtype=release`, `-std=c++20 -gencode=arch=compute_120,code=sm_120`)
- **CCCL library ABI build (`bench-cccl-lib`):** isolated static library (`benchmarks/cccl_fpemu_lib.cu`) and executable (`benchmarks/bench_cccl_lib.cu`) compiled with `-rdc=true` and `-D_CCCL_FPEMU_BUILD_LIB` / `-DCCCL_FPEMU_LIB=1` using the default ABI. Non-RDC targets remain unaffected.
- **Host CPU build (`bench-cpu-native`):** `-O3 -march=x86-64-v3 -fopenmp -fno-fast-math -ffp-contract=off` (Nix strips `-march=native` under `NIX_ENFORCE_NO_NATIVE`; `-march=x86-64-v3` emits hardware FMA, verified `0` `libm` `fma` calls and `196` `vfmadd` instructions via `objdump -d`).

## External exact baselines and upstream defects

- **Berkeley SoftFloat 3e (`include/fp64_emu/detail/softfloat_f64.cuh`):** ported from `https://github.com/ucb-bar/berkeley-softfloat-3` commit `c7108fe3ed4138751b141840b1cc359af0f1d445` (BSD-3-Clause, license preserved in header). Configured for GPU execution: compile-time `softfloat_round_near_even`, no-op `softfloat_raiseFlags`, `SOFTFLOAT_FAST_INT64` via `__umul64hi` / `__clzll` / `__clz`, and `switch` lookup tables to avoid cross-TU `__constant__` collisions.
- **Mesa `float64.glsl` (`benchmarks/baselines/mesa_float64.cuh`):** ported from `https://gitlab.freedesktop.org/mesa/mesa/-/blob/main/src/compiler/glsl/float64.glsl` commit `bd5b39bee6a1b95ea93b472db203a04928d9e6e6` (BSD-3-Clause, license preserved in header). Only `__fadd64`, `__fsub64`, `__fneg64`, `__fmul64`, and `__fsqrt64` are ported because upstream has no IEEE-754 fused multiply-add or division. Differential fuzzing (`fuzz-ufp64 --target mesa`) caught three upstream RNE rounding bugs in `bd5b39be`, all patched locally in `mesa_float64.cuh` (after which 16-round fuzzing passes with `0` mismatches):
  - Line 428 (`__shift64ExtraRightJamming`): `z2 = mix(z2, a1, (count == 32));` drops `orig_a2 != 0u` from the sticky bit. Patched to preserve `orig_a2 != 0u` saved before `a2` is overwritten.
  - Line 535 (`__roundAndPackFloat64`): `increment = zFrac2 < 0u;` compares an unsigned `uint` against `0u`, so subnormals never round up. Patched to `static_cast<int>(zFrac2) < 0`.
  - Line 549 (`__roundAndPackFloat64`): `zFrac1 &= ~((zFrac2 + uint(zFrac2 == 0u)) & uint(roundNearestEven));` clears bit 0 on odd sticky words `>= 0x80000001u` and misses tie-to-even at `0x80000000u`. Patched to `zFrac1 &= ~static_cast<uint>(zFrac2 == 0x80000000u);`.
- **NVIDIA CCCL `fp64emu_high` (`88352de`):** `fuzz-ufp64 --target cccl` still reproduces `NVIDIA/cccl#13218` (62-binade `fma` cancellation), causing `2,954` wrong signs on `orient2d` `NearCollinear` in both inline and library modes.

## SASS verification

Inspected compiled `sm_120` cubins with `cuobjdump --dump-sass`:

- **Zero FP64 instructions anywhere** in `56/56` strictly-pure `ufp64_pure` kernels (`bench-dgemm` `1/1`, `bench-ops` `k_math_ufp64<ufp64_pure, ...>` `19/19` and `k_math_ufp64<ufp64_fast, ...>` `19/19` re-checked with `0` stack bytes across all `57` emulated math kernels after the Q62 rewrite, `bench-minimd` `11/11`, `bench-npb-ep` `1/1`, `bench-chaotic-ode` `1/1`, `bench-stiff-ode` `2/2`, `test-accuracy` `18/18`, `bench-orient2d` unfiltered/compact `3/3`).
- **Zero FP64 instructions inside loops** of the `6` scalar `bench-ops` `k_{add,mul,fma,div,sqrt,rsqrt}_ufp64<ufp64_pure>` kernels (`8` FP64 ops only in outer harness setup/reduction: `I2F.F64.U32` + `4 DFMA` + `3 DADD`). `k_orient2d_filtered_fused` emits `11` FP64 ops for its Stage A native FP64 filter before calling `ExactTag::eval`.
- **Out-of-line CCCL library calls** confirmed in `bench-cccl-lib`: every `CCCL_fp64emu_high_lib` kernel emits `CALL` instructions (`24` to `472` call sites per kernel).

## Files and commands

| File                           | Command                                                                                                                              | Date       | Contents                                                                                                                                                                              |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ---------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `bench_ops_2400mhz.md`         | `./build/benchmarks/bench-ops --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_ops_2400mhz.md`                 | 2026-12-25 | Scalar throughput (`add`, `mul`, `fma`, `div`, `sqrt`, `rsqrt`) and `bench_math` (19 transcendentals)                                                                                 |
| `bench_dgemm_2400mhz.md`       | `./build/benchmarks/bench-dgemm --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_dgemm_2400mhz.md`             | 2026-12-24 | Bit-exact `32x32` `dual_pipe` DGEMM vs `cuBLAS_Native_FP64` and `cuBLAS_FP64_Emu_{Dynamic,Fixed55}` on `Uniform` and `WideRange`                                                      |
| `bench_minimd_2400mhz.md`      | `./build/benchmarks/bench-minimd --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_minimd_2400mhz.md`           | 2026-12-24 | Single-GPU Mantevo `miniMD` port on `LJ_32k` and `EAM_32k` Copper (`Cu_u6.eam`), 32,000 atoms, 100 steps, including `uFP64_pure`, `uFP64_DualPipe` (`launch_split`), and `SoftFloat`  |
| `bench_npb_ep_2400mhz.md`      | `./build/benchmarks/bench-npb-ep --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_npb_ep_2400mhz.md`           | 2026-12-25 | NPB EP class B comparing tuned `df64_log_fast` and CCCL `log` against matched `fdlibm_log`, including `uFP64_pure`, `uFP64_DualPipe`, and `SoftFloat`                                 |
| `bench_chaotic_ode_2400mhz.md` | `./build/benchmarks/bench-chaotic-ode --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_chaotic_ode_2400mhz.md` | 2026-12-24 | Burrau Pythagorean 3-body Yoshida-4 across 16,384 trajectories for 35,000 steps (`T = 70.0`, `dt = 0.002`, `eps^2 = 0.01`), including `uFP64_pure`, `uFP64_DualPipe` (`launch_split`) |
| `bench_stiff_ode_2400mhz.md`   | `./build/benchmarks/bench-stiff-ode --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_stiff_ode_2400mhz.md`     | 2026-12-24 | Batched 8-stage `RODAS5P` stiff ODE solver across 16,384 and 65,536 cells on Hairer-Wanner `E5` and `Robertson`, including `uFP64_pure`, `uFP64_DualPipe`, and `SoftFloat`            |
| `bench_orient2d_2400mhz.md`    | `./build/benchmarks/bench-orient2d --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_orient2d_2400mhz.md`       | 2026-12-24 | Unfiltered `Random`, `NearCollinear`, and `WideNearCollinear` plus Stage A filtered `compact` and `fused` curves (`0%` to `100%`), including `uFP64_pure` and `SoftFloat`             |
| `bench_cccl_lib_2400mhz.md`    | `./build/benchmarks/bench-cccl-lib --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_cccl_lib_2400mhz.md`       | 2026-12-23 | Isolated `-rdc=true` CCCL `fp64emu_high` library ABI mode (`CCCL_FPEMU_LIB=1`, default ABI) across single ops and all 5 bit-exact applications                                        |
| `bench_cpu_native.md`          | `./build/benchmarks/bench-cpu-native --md benchmarks/results/rtx_5070_ti/bench_cpu_native.md`                                        | 2026-12-23 | Host CPU OpenMP native FP64 baseline (`Ryzen 9 5900X`, 24 threads, `-O3 -march=x86-64-v3 -fopenmp -fno-fast-math -ffp-contract=off`) across all 5 bit-exact applications              |
| `bench_workloads_2400mhz.md`   | `./build/benchmarks/bench-workloads --stopping-criterion entropy --md benchmarks/results/rtx_5070_ti/bench_workloads_2400mhz.md`     | 2026-12-24 | `poly15`, `stencil27`, `nbody`, and `fir64` (`2385 MHz` to `2355 MHz` capture) with runtime `BFP64` checks and `ufp64` fallback                                                       |

## Formal proof and differential verification environment

- **Lean toolchain:** `leanprover/lean4:v4.38.0-rc2` (`commit f0762daa887268d43a6198ba4c4eed7f8e3ad59b`)
- **IEEE-754 specification library:** `kim-em/lean-hardware-float` pinned at `c992de6c0d284a4b2f92db44bb7b18af6cf3260b` (`v4.38.0-rc2-patch1`)
- **Modules:** `Ptx`, `Spec`, `Mul`, `Add`, `Fma`, `PureFma`, `DivSqrt`, `Sqrt`, `Chain`, `Cmp`, `Round`, `Cvt`, and `Directed` (`13` modules, `100` audited theorems including `33` validity lemmas and `ufp64PureFmaShipped`; `81` of `100` depend on Lean's native `bv_decide` axioms, `0` `sorry`, `0` custom axioms)
- **Rebuild proofs, audit axioms, and verify GPU vectors:** `nix develop -c ./proofs/verify.sh` (`26,520` vectors verified, `5,356` live `sm_120` MUFU seeds checked, `256` unpacked chains checked)

Note: Post-optimization RTX 5090 captures live in `benchmarks/results/rtx_5090/`. The locked-2400 MHz RTX 5070 Ti files above remain untouched because locking clocks requires interactive `sudo` authentication.
