# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45221 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 90.711028ms GPU, 90.736678ms CPU, 15.06s total GPU, 15.07s total wall, 166x 
Pass: Batch: 90.711275ms GPU, 15.06s total GPU, 15.06s total wall, 166x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 34.321359ms GPU, 34.345962ms CPU, 11.53s total GPU, 11.55s total wall, 336x 
Pass: Batch: 34.320018ms GPU, 11.53s total GPU, 11.53s total wall, 336x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 337.241542ms GPU, 337.272185ms CPU, 15.18s total GPU, 15.18s total wall, 45x 
Pass: Batch: 337.203790ms GPU, 15.17s total GPU, 15.17s total wall, 45x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 131.427773ms GPU, 131.454057ms CPU, 15.11s total GPU, 15.12s total wall, 115x 
Pass: Batch: 131.209834ms GPU, 15.09s total GPU, 15.09s total wall, 115x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 93.189527ms GPU, 93.215261ms CPU, 15.00s total GPU, 15.01s total wall, 161x 
Pass: Batch: 93.171520ms GPU, 15.00s total GPU, 15.00s total wall, 161x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 33.501006ms GPU, 33.525631ms CPU, 15.01s total GPU, 15.03s total wall, 448x 
Pass: Batch: 33.488667ms GPU, 15.00s total GPU, 15.00s total wall, 448x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 369.153122ms GPU, 369.184002ms CPU, 15.14s total GPU, 15.14s total wall, 41x 
Pass: Batch: 369.488016ms GPU, 15.15s total GPU, 15.15s total wall, 41x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 106.697655ms GPU, 106.723741ms CPU, 15.04s total GPU, 15.05s total wall, 141x 
Pass: Batch: 106.755996ms GPU, 15.05s total GPU, 15.05s total wall, 141x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 91.491190ms GPU, 91.516918ms CPU, 15.00s total GPU, 15.01s total wall, 164x 
Pass: Batch: 91.380526ms GPU, 14.99s total GPU, 14.99s total wall, 164x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 33.376482ms GPU, 33.401051ms CPU, 14.99s total GPU, 15.01s total wall, 449x 
Pass: Batch: 33.364613ms GPU, 14.98s total GPU, 14.98s total wall, 449x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 369.235794ms GPU, 369.266542ms CPU, 15.14s total GPU, 15.14s total wall, 41x 
Pass: Batch: 368.921528ms GPU, 15.13s total GPU, 15.13s total wall, 41x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 106.207355ms GPU, 106.233409ms CPU, 15.08s total GPU, 15.09s total wall, 142x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (141 < 142)
Pass: Batch: 106.408516ms GPU, 15.00s total GPU, 15.00s total wall, 141x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 89.145859ms GPU, 89.175209ms CPU, 15.07s total GPU, 15.07s total wall, 169x 
Pass: Batch: 89.109548ms GPU, 15.06s total GPU, 15.06s total wall, 169x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 35.167143ms GPU, 35.193399ms CPU, 14.98s total GPU, 15.00s total wall, 426x 
Pass: Batch: 35.184053ms GPU, 14.99s total GPU, 14.99s total wall, 426x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 228.694821ms GPU, 228.729438ms CPU, 15.09s total GPU, 15.10s total wall, 66x 
Pass: Batch: 229.485020ms GPU, 15.15s total GPU, 15.15s total wall, 66x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 72.417567ms GPU, 72.444749ms CPU, 14.99s total GPU, 15.00s total wall, 207x 
Pass: Batch: 72.521742ms GPU, 15.01s total GPU, 15.01s total wall, 207x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 292.178195ms GPU, 292.207357ms CPU, 15.19s total GPU, 15.20s total wall, 52x 
Pass: Batch: 292.171333ms GPU, 15.19s total GPU, 15.19s total wall, 52x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 105.894004ms GPU, 105.919542ms CPU, 15.04s total GPU, 15.04s total wall, 142x 
Pass: Batch: 105.891396ms GPU, 15.04s total GPU, 15.04s total wall, 142x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 890.037608ms GPU, 890.075558ms CPU, 15.13s total GPU, 15.13s total wall, 17x 
Pass: Batch: 889.971486ms GPU, 15.13s total GPU, 15.13s total wall, 17x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 255.326087ms GPU, 255.354190ms CPU, 15.06s total GPU, 15.07s total wall, 59x 
Pass: Batch: 255.305605ms GPU, 15.06s total GPU, 15.06s total wall, 59x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 452.292789ms GPU, 452.324358ms CPU, 15.38s total GPU, 15.38s total wall, 34x 
Pass: Batch: 451.384359ms GPU, 15.35s total GPU, 15.35s total wall, 34x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 151.441818ms GPU, 151.468491ms CPU, 15.14s total GPU, 15.15s total wall, 100x 
Pass: Batch: 151.370653ms GPU, 15.14s total GPU, 15.14s total wall, 100x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.01s) before accumulating min_samples (9 < 10)
Pass: Cold: 1667.747043ms GPU, 1667.799398ms CPU, 15.01s total GPU, 15.01s total wall, 9x 
Pass: Batch: 1665.619165ms GPU, 16.66s total GPU, 16.66s total wall, 10x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 566.157197ms GPU, 566.191044ms CPU, 15.29s total GPU, 15.29s total wall, 27x 
Pass: Batch: 568.140636ms GPU, 15.34s total GPU, 15.34s total wall, 27x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 75.721433ms GPU, 75.747012ms CPU, 14.99s total GPU, 15.00s total wall, 198x 
Pass: Batch: 75.711560ms GPU, 14.99s total GPU, 14.99s total wall, 198x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 25.766885ms GPU, 25.791271ms CPU, 8.86s total GPU, 8.88s total wall, 344x 
Pass: Batch: 25.762807ms GPU, 8.86s total GPU, 8.86s total wall, 344x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 292.506507ms GPU, 292.535844ms CPU, 15.21s total GPU, 15.21s total wall, 52x 
Pass: Batch: 293.512537ms GPU, 15.26s total GPU, 15.26s total wall, 52x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 80.419994ms GPU, 80.445421ms CPU, 15.04s total GPU, 15.05s total wall, 187x 
Pass: Batch: 80.467237ms GPU, 15.05s total GPU, 15.05s total wall, 187x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 22.316878ms GPU, 22.341096ms CPU, 11.16s total GPU, 11.18s total wall, 500x 
Pass: Batch: 22.310139ms GPU, 11.16s total GPU, 11.16s total wall, 500x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 9.536550ms GPU, 9.560623ms CPU, 5.11s total GPU, 5.14s total wall, 536x 
Pass: Batch: 9.537169ms GPU, 5.11s total GPU, 5.11s total wall, 536x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 68.853041ms GPU, 68.878686ms CPU, 15.01s total GPU, 15.02s total wall, 218x 
Pass: Batch: 68.919654ms GPU, 15.02s total GPU, 15.02s total wall, 218x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 28.441855ms GPU, 28.466380ms CPU, 14.99s total GPU, 15.01s total wall, 527x 
Pass: Batch: 28.449882ms GPU, 14.99s total GPU, 14.99s total wall, 527x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 16.839622ms GPU, 16.863776ms CPU, 8.82s total GPU, 8.85s total wall, 524x 
Pass: Batch: 16.840066ms GPU, 8.82s total GPU, 8.82s total wall, 524x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.238058ms GPU, 7.261920ms CPU, 2.40s total GPU, 2.42s total wall, 332x 
Pass: Batch: 7.227654ms GPU, 2.40s total GPU, 2.40s total wall, 332x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 53.738111ms GPU, 53.763512ms CPU, 14.99s total GPU, 15.01s total wall, 279x 
Pass: Batch: 53.744466ms GPU, 14.99s total GPU, 14.99s total wall, 279x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 20.985890ms GPU, 21.010495ms CPU, 14.98s total GPU, 15.02s total wall, 714x 
Pass: Batch: 20.987908ms GPU, 14.99s total GPU, 14.99s total wall, 714x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 237.146575ms GPU, 237.175030ms CPU, 15.18s total GPU, 15.18s total wall, 64x 
Pass: Batch: 236.741377ms GPU, 15.15s total GPU, 15.15s total wall, 64x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 83.201839ms GPU, 83.227478ms CPU, 15.06s total GPU, 15.07s total wall, 181x 
Pass: Batch: 83.218712ms GPU, 15.06s total GPU, 15.06s total wall, 181x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 887.462550ms GPU, 887.501403ms CPU, 15.09s total GPU, 15.09s total wall, 17x 
Pass: Batch: 886.394976ms GPU, 15.07s total GPU, 15.07s total wall, 17x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 257.539698ms GPU, 257.568498ms CPU, 15.19s total GPU, 15.20s total wall, 59x 
Pass: Batch: 257.111331ms GPU, 15.17s total GPU, 15.17s total wall, 59x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 97.253620ms GPU, 97.279469ms CPU, 15.07s total GPU, 15.08s total wall, 155x 
Pass: Batch: 97.194384ms GPU, 15.07s total GPU, 15.07s total wall, 155x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 34.496719ms GPU, 34.521223ms CPU, 15.01s total GPU, 15.03s total wall, 435x 
Pass: Batch: 34.500491ms GPU, 15.01s total GPU, 15.01s total wall, 435x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 370.505377ms GPU, 370.535598ms CPU, 15.19s total GPU, 15.19s total wall, 41x 
Pass: Batch: 370.570772ms GPU, 15.19s total GPU, 15.19s total wall, 41x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 107.892235ms GPU, 107.918185ms CPU, 15.00s total GPU, 15.00s total wall, 139x 
Pass: Batch: 107.897676ms GPU, 15.00s total GPU, 15.00s total wall, 139x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 123.312069ms GPU, 123.338317ms CPU, 15.04s total GPU, 15.05s total wall, 122x 
Pass: Batch: 123.264886ms GPU, 15.04s total GPU, 15.04s total wall, 122x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 43.886589ms GPU, 43.911332ms CPU, 15.01s total GPU, 15.02s total wall, 342x 
Pass: Batch: 43.880949ms GPU, 15.01s total GPU, 15.01s total wall, 342x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 459.458129ms GPU, 459.489967ms CPU, 15.16s total GPU, 15.16s total wall, 33x 
Pass: Batch: 459.352191ms GPU, 15.16s total GPU, 15.16s total wall, 33x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 135.199209ms GPU, 135.225670ms CPU, 15.01s total GPU, 15.01s total wall, 111x 
Pass: Batch: 135.607957ms GPU, 15.05s total GPU, 15.05s total wall, 111x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA A40

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |           Native_FP64 | 16384 |    166x |  90.737 ms | 0.01% |  90.711 ms | 0.01% | 180.618K |    166x |  90.711 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    336x |  34.346 ms | 0.02% |  34.321 ms | 0.02% | 477.370K |    336x |  34.320 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |     45x | 337.272 ms | 0.05% | 337.242 ms | 0.05% | 194.330K |     45x | 337.204 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    115x | 131.454 ms | 0.98% | 131.428 ms | 0.98% | 498.647K |    115x | 131.210 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |                 uFP64 | 16384 |    161x |  93.215 ms | 0.45% |  93.190 ms | 0.45% | 175.814K |    161x |  93.172 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    448x |  33.526 ms | 0.22% |  33.501 ms | 0.22% | 489.060K |    448x |  33.489 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |     41x | 369.184 ms | 0.57% | 369.153 ms | 0.57% | 177.531K |     41x | 369.488 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    141x | 106.724 ms | 0.40% | 106.698 ms | 0.40% | 614.222K |    141x | 106.756 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    164x |  91.517 ms | 0.44% |  91.491 ms | 0.44% | 179.077K |    164x |  91.381 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    449x |  33.401 ms | 0.23% |  33.376 ms | 0.23% | 490.885K |    449x |  33.365 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |     41x | 369.267 ms | 0.71% | 369.236 ms | 0.71% | 177.491K |     41x | 368.922 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    142x | 106.233 ms | 0.36% | 106.207 ms | 0.36% | 617.057K |    141x | 106.409 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    169x |  89.175 ms | 0.08% |  89.146 ms | 0.08% | 183.789K |    169x |  89.110 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                  34.4% |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    426x |  35.193 ms | 0.62% |  35.167 ms | 0.62% | 465.889K |    426x |  35.184 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |     66x | 228.729 ms | 0.04% | 228.695 ms | 0.04% | 286.565K |     66x | 229.485 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  67.2% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    207x |  72.445 ms | 0.12% |  72.418 ms | 0.12% | 904.974K |    207x |  72.522 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |             SoftFloat | 16384 |     52x | 292.207 ms | 0.01% | 292.178 ms | 0.01% |  56.075K |     52x | 292.171 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    142x | 105.920 ms | 0.01% | 105.894 ms | 0.01% | 154.721K |    142x | 105.891 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     17x | 890.076 ms | 0.08% | 890.038 ms | 0.08% |  73.633K |     17x | 889.971 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |     59x | 255.354 ms | 0.04% | 255.326 ms | 0.04% | 256.676K |     59x | 255.306 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     34x | 452.324 ms | 0.34% | 452.293 ms | 0.34% |  36.224K |     34x | 451.384 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    100x | 151.468 ms | 0.01% | 151.442 ms | 0.01% | 108.187K |    100x | 151.371 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |      9x |    1.668 s | 1.28% |    1.668 s | 1.28% |  39.296K |     10x |    1.666 s | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     27x | 566.191 ms | 0.79% | 566.157 ms | 0.79% | 115.756K |     27x | 568.141 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    198x |  75.747 ms | 0.15% |  75.721 ms | 0.15% | 216.372K |    198x |  75.712 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    344x |  25.791 ms | 0.02% |  25.767 ms | 0.02% | 635.855K |    344x |  25.763 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |     52x | 292.536 ms | 1.07% | 292.507 ms | 1.07% | 224.050K |     52x | 293.513 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    187x |  80.445 ms | 0.19% |  80.420 ms | 0.19% | 814.922K |    187x |  80.467 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    500x |  22.341 ms | 0.20% |  22.317 ms | 0.21% | 734.153K |    500x |  22.310 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    536x |   9.561 ms | 0.23% |   9.537 ms | 0.23% |   1.718M |    536x |   9.537 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    218x |  68.879 ms | 0.32% |  68.853 ms | 0.32% | 951.824K |    218x |  68.920 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    527x |  28.466 ms | 0.61% |  28.442 ms | 0.61% |   2.304M |    527x |  28.450 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    524x |  16.864 ms | 0.21% |  16.840 ms | 0.21% | 972.943K |    524x |  16.840 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    332x |   7.262 ms | 0.28% |   7.238 ms | 0.28% |   2.264M |    332x |   7.228 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    279x |  53.764 ms | 0.27% |  53.738 ms | 0.27% |   1.220M |    279x |  53.744 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    714x |  21.010 ms | 1.19% |  20.986 ms | 1.19% |   3.123M |    714x |  20.988 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |     64x | 237.175 ms | 0.82% | 237.147 ms | 0.82% |  69.088K |     64x | 236.741 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    181x |  83.227 ms | 0.21% |  83.202 ms | 0.21% | 196.919K |    181x |  83.219 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     17x | 887.501 ms | 0.78% | 887.463 ms | 0.78% |  73.846K |     17x | 886.395 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |     59x | 257.568 ms | 0.32% | 257.540 ms | 0.32% | 254.470K |     59x | 257.111 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    155x |  97.279 ms | 0.17% |  97.254 ms | 0.17% | 168.467K |    155x |  97.194 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    435x |  34.521 ms | 0.23% |  34.497 ms | 0.23% | 474.944K |    435x |  34.500 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |     41x | 370.536 ms | 0.12% | 370.505 ms | 0.12% | 176.883K |     41x | 370.571 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    139x | 107.918 ms | 0.16% | 107.892 ms | 0.16% | 607.421K |    139x | 107.898 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    122x | 123.338 ms | 0.14% | 123.312 ms | 0.14% | 132.866K |    122x | 123.265 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    342x |  43.911 ms | 0.11% |  43.887 ms | 0.11% | 373.326K |    342x |  43.881 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |     33x | 459.490 ms | 0.19% | 459.458 ms | 0.19% | 142.638K |     33x | 459.352 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    111x | 135.226 ms | 0.19% | 135.199 ms | 0.19% | 484.737K |    111x | 135.608 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
