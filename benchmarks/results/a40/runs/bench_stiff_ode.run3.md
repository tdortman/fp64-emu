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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 93.289033ms GPU, 93.314934ms CPU, 15.02s total GPU, 15.03s total wall, 161x 
Pass: Batch: 93.168753ms GPU, 15.00s total GPU, 15.00s total wall, 161x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 33.489561ms GPU, 33.514235ms CPU, 15.00s total GPU, 15.02s total wall, 448x 
Pass: Batch: 33.472177ms GPU, 15.00s total GPU, 15.00s total wall, 448x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 368.987060ms GPU, 369.018467ms CPU, 15.13s total GPU, 15.13s total wall, 41x 
Pass: Batch: 369.040935ms GPU, 15.13s total GPU, 15.13s total wall, 41x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 106.572822ms GPU, 106.599073ms CPU, 15.03s total GPU, 15.03s total wall, 141x 
Pass: Batch: 106.607098ms GPU, 15.03s total GPU, 15.03s total wall, 141x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 452.161777ms GPU, 452.193871ms CPU, 15.37s total GPU, 15.38s total wall, 34x 
Pass: Batch: 452.352500ms GPU, 15.38s total GPU, 15.38s total wall, 34x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 151.579927ms GPU, 151.607367ms CPU, 15.01s total GPU, 15.01s total wall, 99x 
Pass: Batch: 151.528691ms GPU, 15.00s total GPU, 15.00s total wall, 99x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.04s) before accumulating min_samples (9 < 10)
Pass: Cold: 1671.347995ms GPU, 1671.401369ms CPU, 15.04s total GPU, 15.04s total wall, 9x 
Pass: Batch: 1664.112390ms GPU, 16.64s total GPU, 16.64s total wall, 10x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 568.053266ms GPU, 568.087184ms CPU, 15.34s total GPU, 15.34s total wall, 27x 
Pass: Batch: 568.418520ms GPU, 15.35s total GPU, 15.35s total wall, 27x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 75.796723ms GPU, 75.821985ms CPU, 15.01s total GPU, 15.02s total wall, 198x 
Pass: Batch: 75.791424ms GPU, 15.01s total GPU, 15.01s total wall, 198x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 25.766510ms GPU, 25.790704ms CPU, 8.66s total GPU, 8.67s total wall, 336x 
Pass: Batch: 25.762814ms GPU, 8.66s total GPU, 8.66s total wall, 336x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 294.008970ms GPU, 294.038048ms CPU, 15.29s total GPU, 15.29s total wall, 52x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (51 < 52)
Pass: Batch: 294.138581ms GPU, 15.00s total GPU, 15.00s total wall, 51x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 80.472973ms GPU, 80.498449ms CPU, 15.05s total GPU, 15.06s total wall, 187x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (186 < 187)
Pass: Batch: 80.699183ms GPU, 15.01s total GPU, 15.01s total wall, 186x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 90.733414ms GPU, 90.759096ms CPU, 15.06s total GPU, 15.07s total wall, 166x 
Pass: Batch: 90.710573ms GPU, 15.06s total GPU, 15.06s total wall, 166x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 34.322209ms GPU, 34.346542ms CPU, 13.87s total GPU, 13.88s total wall, 404x 
Pass: Batch: 34.320230ms GPU, 13.87s total GPU, 13.87s total wall, 404x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 337.198535ms GPU, 337.228219ms CPU, 15.17s total GPU, 15.18s total wall, 45x 
Pass: Batch: 337.212494ms GPU, 15.17s total GPU, 15.17s total wall, 45x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 131.062348ms GPU, 131.088507ms CPU, 15.07s total GPU, 15.08s total wall, 115x 
Pass: Batch: 131.216487ms GPU, 15.09s total GPU, 15.09s total wall, 115x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 97.265314ms GPU, 97.291014ms CPU, 15.08s total GPU, 15.08s total wall, 155x 
Pass: Batch: 97.220007ms GPU, 15.07s total GPU, 15.07s total wall, 155x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 34.511980ms GPU, 34.536411ms CPU, 15.01s total GPU, 15.03s total wall, 435x 
Pass: Batch: 34.500554ms GPU, 15.01s total GPU, 15.01s total wall, 435x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 370.650560ms GPU, 370.680961ms CPU, 15.20s total GPU, 15.20s total wall, 41x 
Pass: Batch: 370.700284ms GPU, 15.20s total GPU, 15.20s total wall, 41x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 107.896935ms GPU, 107.922923ms CPU, 15.00s total GPU, 15.00s total wall, 139x 
Pass: Batch: 107.923423ms GPU, 15.00s total GPU, 15.00s total wall, 139x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 89.182572ms GPU, 89.211688ms CPU, 15.07s total GPU, 15.08s total wall, 169x 
Pass: Batch: 89.156613ms GPU, 15.07s total GPU, 15.07s total wall, 169x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 35.169806ms GPU, 35.196646ms CPU, 14.98s total GPU, 15.00s total wall, 426x 
Pass: Batch: 35.179907ms GPU, 14.99s total GPU, 14.99s total wall, 426x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 228.751748ms GPU, 228.786605ms CPU, 15.10s total GPU, 15.10s total wall, 66x 
Warn: Current measurement timed out (15.91s) before accumulating min_samples (65 < 66)
Pass: Batch: 244.841402ms GPU, 15.91s total GPU, 15.91s total wall, 65x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 72.499111ms GPU, 72.526936ms CPU, 15.01s total GPU, 15.02s total wall, 207x 
Pass: Batch: 72.513676ms GPU, 15.01s total GPU, 15.01s total wall, 207x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 237.386960ms GPU, 237.415762ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 236.987297ms GPU, 15.17s total GPU, 15.17s total wall, 64x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 83.216916ms GPU, 83.242742ms CPU, 15.06s total GPU, 15.07s total wall, 181x 
Pass: Batch: 83.216499ms GPU, 15.06s total GPU, 15.06s total wall, 181x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 888.723755ms GPU, 888.762628ms CPU, 15.11s total GPU, 15.11s total wall, 17x 
Pass: Batch: 887.586954ms GPU, 15.09s total GPU, 15.09s total wall, 17x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 257.277345ms GPU, 257.306165ms CPU, 15.18s total GPU, 15.18s total wall, 59x 
Pass: Batch: 257.253028ms GPU, 15.18s total GPU, 15.18s total wall, 59x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 16.757439ms GPU, 16.781650ms CPU, 12.57s total GPU, 12.60s total wall, 750x 
Pass: Batch: 16.809669ms GPU, 12.61s total GPU, 12.61s total wall, 750x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.237185ms GPU, 7.261196ms CPU, 2.39s total GPU, 2.40s total wall, 330x 
Pass: Batch: 7.227438ms GPU, 2.39s total GPU, 2.39s total wall, 330x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 53.529918ms GPU, 53.555416ms CPU, 14.99s total GPU, 15.00s total wall, 280x 
Pass: Batch: 53.583481ms GPU, 15.00s total GPU, 15.00s total wall, 280x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 20.958201ms GPU, 20.982704ms CPU, 14.99s total GPU, 15.02s total wall, 715x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (714 < 715)
Pass: Batch: 21.028103ms GPU, 15.01s total GPU, 15.01s total wall, 714x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 91.432242ms GPU, 91.458005ms CPU, 14.99s total GPU, 15.00s total wall, 164x 
Pass: Batch: 91.338431ms GPU, 14.98s total GPU, 14.98s total wall, 164x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 33.376897ms GPU, 33.401533ms CPU, 14.99s total GPU, 15.01s total wall, 449x 
Pass: Batch: 33.370680ms GPU, 14.98s total GPU, 14.98s total wall, 449x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 368.316341ms GPU, 368.347067ms CPU, 15.10s total GPU, 15.10s total wall, 41x 
Pass: Batch: 368.934998ms GPU, 15.13s total GPU, 15.13s total wall, 41x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 106.403542ms GPU, 106.429659ms CPU, 15.00s total GPU, 15.01s total wall, 141x 
Pass: Batch: 106.696827ms GPU, 15.04s total GPU, 15.04s total wall, 141x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 123.240800ms GPU, 123.267378ms CPU, 15.04s total GPU, 15.04s total wall, 122x 
Pass: Batch: 123.241474ms GPU, 15.04s total GPU, 15.04s total wall, 122x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 43.899667ms GPU, 43.924468ms CPU, 15.01s total GPU, 15.03s total wall, 342x 
Pass: Batch: 43.895640ms GPU, 15.01s total GPU, 15.01s total wall, 342x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 459.192505ms GPU, 459.224743ms CPU, 15.15s total GPU, 15.16s total wall, 33x 
Pass: Batch: 458.987826ms GPU, 15.15s total GPU, 15.15s total wall, 33x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 135.622038ms GPU, 135.648759ms CPU, 15.05s total GPU, 15.06s total wall, 111x 
Pass: Batch: 135.823464ms GPU, 15.08s total GPU, 15.08s total wall, 111x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 292.177312ms GPU, 292.206740ms CPU, 15.19s total GPU, 15.20s total wall, 52x 
Pass: Batch: 292.181837ms GPU, 15.19s total GPU, 15.19s total wall, 52x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 105.893268ms GPU, 105.919282ms CPU, 15.04s total GPU, 15.04s total wall, 142x 
Pass: Batch: 105.885300ms GPU, 15.04s total GPU, 15.04s total wall, 142x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 889.925939ms GPU, 889.965275ms CPU, 15.13s total GPU, 15.13s total wall, 17x 
Pass: Batch: 890.064047ms GPU, 15.13s total GPU, 15.13s total wall, 17x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 255.284571ms GPU, 255.313225ms CPU, 15.06s total GPU, 15.06s total wall, 59x 
Pass: Batch: 255.300635ms GPU, 15.06s total GPU, 15.06s total wall, 59x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 22.313516ms GPU, 22.337753ms CPU, 11.96s total GPU, 11.98s total wall, 536x 
Pass: Batch: 22.310244ms GPU, 11.96s total GPU, 11.96s total wall, 536x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 9.536835ms GPU, 9.560929ms CPU, 4.83s total GPU, 4.85s total wall, 506x 
Pass: Batch: 9.536490ms GPU, 4.83s total GPU, 4.83s total wall, 506x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 68.633647ms GPU, 68.659217ms CPU, 15.03s total GPU, 15.04s total wall, 219x 
Pass: Batch: 68.746132ms GPU, 15.06s total GPU, 15.06s total wall, 219x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 28.523226ms GPU, 28.547775ms CPU, 15.00s total GPU, 15.03s total wall, 526x 
Pass: Batch: 28.543263ms GPU, 15.01s total GPU, 15.01s total wall, 526x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA A40

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |                 uFP64 | 16384 |    161x |  93.315 ms | 0.46% |  93.289 ms | 0.46% | 175.626K |    161x |  93.169 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    448x |  33.514 ms | 0.23% |  33.490 ms | 0.23% | 489.227K |    448x |  33.472 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |     41x | 369.018 ms | 0.53% | 368.987 ms | 0.53% | 177.611K |     41x | 369.041 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    141x | 106.599 ms | 0.37% | 106.573 ms | 0.37% | 614.941K |    141x | 106.607 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     34x | 452.194 ms | 0.32% | 452.162 ms | 0.32% |  36.235K |     34x | 452.352 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |     99x | 151.607 ms | 0.01% | 151.580 ms | 0.01% | 108.088K |     99x | 151.529 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |      9x |    1.671 s | 0.46% |    1.671 s | 0.46% |  39.211K |     10x |    1.664 s | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     27x | 568.087 ms | 1.14% | 568.053 ms | 1.14% | 115.369K |     27x | 568.419 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    198x |  75.822 ms | 0.15% |  75.797 ms | 0.15% | 216.157K |    198x |  75.791 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    336x |  25.791 ms | 0.03% |  25.767 ms | 0.03% | 635.864K |    336x |  25.763 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |     52x | 294.038 ms | 1.03% | 294.009 ms | 1.03% | 222.905K |     51x | 294.139 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    187x |  80.498 ms | 0.24% |  80.473 ms | 0.24% | 814.385K |    186x |  80.699 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    166x |  90.759 ms | 0.10% |  90.733 ms | 0.10% | 180.573K |    166x |  90.711 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    404x |  34.347 ms | 0.02% |  34.322 ms | 0.02% | 477.359K |    404x |  34.320 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |     45x | 337.228 ms | 0.05% | 337.199 ms | 0.05% | 194.354K |     45x | 337.212 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    115x | 131.089 ms | 1.29% | 131.062 ms | 1.29% | 500.037K |    115x | 131.216 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    155x |  97.291 ms | 0.20% |  97.265 ms | 0.20% | 168.446K |    155x |  97.220 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    435x |  34.536 ms | 0.23% |  34.512 ms | 0.23% | 474.734K |    435x |  34.501 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |     41x | 370.681 ms | 0.13% | 370.651 ms | 0.13% | 176.813K |     41x | 370.700 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    139x | 107.923 ms | 0.17% | 107.897 ms | 0.18% | 607.394K |    139x | 107.923 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    169x |  89.212 ms | 0.02% |  89.183 ms | 0.02% | 183.713K |    169x |  89.157 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                  34.4% |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    426x |  35.197 ms | 0.65% |  35.170 ms | 0.65% | 465.854K |    426x |  35.180 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |     66x | 228.787 ms | 0.05% | 228.752 ms | 0.05% | 286.494K |     65x | 244.841 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  67.2% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    207x |  72.527 ms | 0.12% |  72.499 ms | 0.13% | 903.956K |    207x |  72.514 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |     64x | 237.416 ms | 0.94% | 237.387 ms | 0.94% |  69.018K |     64x | 236.987 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    181x |  83.243 ms | 0.21% |  83.217 ms | 0.21% | 196.883K |    181x |  83.216 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     17x | 888.763 ms | 0.49% | 888.724 ms | 0.49% |  73.742K |     17x | 887.587 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |     59x | 257.306 ms | 0.33% | 257.277 ms | 0.33% | 254.729K |     59x | 257.253 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    750x |  16.782 ms | 0.43% |  16.757 ms | 0.43% | 977.715K |    750x |  16.810 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    330x |   7.261 ms | 0.28% |   7.237 ms | 0.28% |   2.264M |    330x |   7.227 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    280x |  53.555 ms | 0.29% |  53.530 ms | 0.29% |   1.224M |    280x |  53.583 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    715x |  20.983 ms | 1.10% |  20.958 ms | 1.11% |   3.127M |    714x |  21.028 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    164x |  91.458 ms | 0.48% |  91.432 ms | 0.48% | 179.193K |    164x |  91.338 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    449x |  33.402 ms | 0.21% |  33.377 ms | 0.22% | 490.878K |    449x |  33.371 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |     41x | 368.347 ms | 0.54% | 368.316 ms | 0.54% | 177.934K |     41x | 368.935 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    141x | 106.430 ms | 0.40% | 106.404 ms | 0.40% | 615.919K |    141x | 106.697 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    122x | 123.267 ms | 0.16% | 123.241 ms | 0.16% | 132.943K |    122x | 123.241 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    342x |  43.924 ms | 0.11% |  43.900 ms | 0.11% | 373.215K |    342x |  43.896 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |     33x | 459.225 ms | 0.15% | 459.193 ms | 0.15% | 142.720K |     33x | 458.988 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    111x | 135.649 ms | 0.37% | 135.622 ms | 0.37% | 483.225K |    111x | 135.823 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     52x | 292.207 ms | 0.01% | 292.177 ms | 0.01% |  56.076K |     52x | 292.182 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    142x | 105.919 ms | 0.01% | 105.893 ms | 0.01% | 154.722K |    142x | 105.885 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     17x | 889.965 ms | 0.07% | 889.926 ms | 0.07% |  73.642K |     17x | 890.064 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |     59x | 255.313 ms | 0.04% | 255.285 ms | 0.04% | 256.717K |     59x | 255.301 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    536x |  22.338 ms | 0.16% |  22.314 ms | 0.16% | 734.263K |    536x |  22.310 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    506x |   9.561 ms | 0.24% |   9.537 ms | 0.24% |   1.718M |    506x |   9.536 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    219x |  68.659 ms | 0.30% |  68.634 ms | 0.30% | 954.867K |    219x |  68.746 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    526x |  28.548 ms | 0.64% |  28.523 ms | 0.64% |   2.298M |    526x |  28.543 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
