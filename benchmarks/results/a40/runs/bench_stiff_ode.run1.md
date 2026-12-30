# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45219 MiB Free / 45490 MiB Total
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
Pass: Cold: 90.712827ms GPU, 90.744108ms CPU, 15.06s total GPU, 15.07s total wall, 166x 
Pass: Batch: 90.709643ms GPU, 15.06s total GPU, 15.06s total wall, 166x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 34.322453ms GPU, 34.352758ms CPU, 15.00s total GPU, 15.02s total wall, 437x 
Pass: Batch: 34.321013ms GPU, 15.00s total GPU, 15.00s total wall, 437x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 337.250298ms GPU, 337.294161ms CPU, 15.18s total GPU, 15.18s total wall, 45x 
Pass: Batch: 337.229498ms GPU, 15.18s total GPU, 15.18s total wall, 45x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 131.059694ms GPU, 131.092226ms CPU, 15.07s total GPU, 15.08s total wall, 115x 
Pass: Batch: 131.060939ms GPU, 15.07s total GPU, 15.07s total wall, 115x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 93.457855ms GPU, 93.488808ms CPU, 15.05s total GPU, 15.06s total wall, 161x 
Pass: Batch: 93.359461ms GPU, 15.03s total GPU, 15.03s total wall, 161x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 33.475000ms GPU, 33.504180ms CPU, 15.00s total GPU, 15.02s total wall, 448x 
Pass: Batch: 33.458884ms GPU, 14.99s total GPU, 14.99s total wall, 448x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 368.639059ms GPU, 368.677429ms CPU, 15.11s total GPU, 15.12s total wall, 41x 
Pass: Batch: 368.780422ms GPU, 15.12s total GPU, 15.12s total wall, 41x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 108.583802ms GPU, 108.615769ms CPU, 15.09s total GPU, 15.10s total wall, 139x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (138 < 139)
Pass: Batch: 108.801489ms GPU, 15.01s total GPU, 15.01s total wall, 138x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 91.598900ms GPU, 91.630026ms CPU, 15.02s total GPU, 15.03s total wall, 164x 
Pass: Batch: 91.544963ms GPU, 15.01s total GPU, 15.01s total wall, 164x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 33.356511ms GPU, 33.385854ms CPU, 14.98s total GPU, 15.00s total wall, 449x 
Pass: Batch: 33.338024ms GPU, 14.97s total GPU, 14.97s total wall, 449x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 368.406135ms GPU, 368.445081ms CPU, 15.10s total GPU, 15.11s total wall, 41x 
Pass: Batch: 368.682167ms GPU, 15.12s total GPU, 15.12s total wall, 41x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 108.557240ms GPU, 108.589517ms CPU, 15.09s total GPU, 15.10s total wall, 139x 
Pass: Batch: 108.551376ms GPU, 15.09s total GPU, 15.09s total wall, 139x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 89.117562ms GPU, 89.152827ms CPU, 15.06s total GPU, 15.07s total wall, 169x 
Pass: Batch: 89.078608ms GPU, 15.05s total GPU, 15.05s total wall, 169x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 35.140404ms GPU, 35.172318ms CPU, 15.00s total GPU, 15.03s total wall, 427x 
Pass: Batch: 35.168509ms GPU, 15.02s total GPU, 15.02s total wall, 427x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 228.641948ms GPU, 228.683828ms CPU, 15.09s total GPU, 15.10s total wall, 66x 
Pass: Batch: 228.845881ms GPU, 15.10s total GPU, 15.10s total wall, 66x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.565222ms GPU, 73.599404ms CPU, 15.01s total GPU, 15.02s total wall, 204x 
Pass: Batch: 73.773326ms GPU, 15.05s total GPU, 15.05s total wall, 204x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 292.170975ms GPU, 292.208497ms CPU, 15.19s total GPU, 15.20s total wall, 52x 
Pass: Batch: 292.167618ms GPU, 15.19s total GPU, 15.19s total wall, 52x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 105.891359ms GPU, 105.923318ms CPU, 15.04s total GPU, 15.05s total wall, 142x 
Pass: Batch: 105.887906ms GPU, 15.04s total GPU, 15.04s total wall, 142x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 889.387979ms GPU, 889.446163ms CPU, 15.12s total GPU, 15.12s total wall, 17x 
Pass: Batch: 889.588321ms GPU, 15.12s total GPU, 15.12s total wall, 17x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 256.085364ms GPU, 256.122116ms CPU, 15.11s total GPU, 15.11s total wall, 59x 
Pass: Batch: 257.527348ms GPU, 15.19s total GPU, 15.19s total wall, 59x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 452.078117ms GPU, 452.117335ms CPU, 15.37s total GPU, 15.37s total wall, 34x 
Pass: Batch: 451.597426ms GPU, 15.35s total GPU, 15.35s total wall, 34x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 151.336050ms GPU, 151.368903ms CPU, 15.13s total GPU, 15.14s total wall, 100x 
Pass: Batch: 151.270031ms GPU, 15.13s total GPU, 15.13s total wall, 100x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 1664.127014ms GPU, 1664.207749ms CPU, 16.64s total GPU, 16.64s total wall, 10x 
Pass: Batch: 1665.220313ms GPU, 16.65s total GPU, 16.65s total wall, 10x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 566.295392ms GPU, 566.339030ms CPU, 15.29s total GPU, 15.29s total wall, 27x 
Pass: Batch: 565.300971ms GPU, 15.26s total GPU, 15.26s total wall, 27x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 75.672360ms GPU, 75.702733ms CPU, 15.06s total GPU, 15.07s total wall, 199x 
Pass: Batch: 75.658421ms GPU, 15.06s total GPU, 15.06s total wall, 199x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 25.764796ms GPU, 25.793779ms CPU, 14.97s total GPU, 15.00s total wall, 581x 
Pass: Batch: 25.760720ms GPU, 14.97s total GPU, 14.97s total wall, 581x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 293.411432ms GPU, 293.449124ms CPU, 15.26s total GPU, 15.26s total wall, 52x 
Pass: Batch: 292.206390ms GPU, 15.19s total GPU, 15.20s total wall, 52x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 81.966973ms GPU, 81.998271ms CPU, 15.00s total GPU, 15.01s total wall, 183x 
Pass: Batch: 82.082932ms GPU, 15.02s total GPU, 15.02s total wall, 183x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 22.756453ms GPU, 22.785176ms CPU, 14.97s total GPU, 15.01s total wall, 658x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (657 < 658)
Pass: Batch: 22.847419ms GPU, 15.01s total GPU, 15.01s total wall, 657x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 9.614546ms GPU, 9.642567ms CPU, 14.11s total GPU, 14.19s total wall, 1468x 
Pass: Batch: 9.618485ms GPU, 14.12s total GPU, 14.12s total wall, 1468x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 71.202248ms GPU, 71.234097ms CPU, 15.02s total GPU, 15.04s total wall, 211x 
Pass: Batch: 71.215141ms GPU, 15.03s total GPU, 15.03s total wall, 211x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 29.302755ms GPU, 29.332459ms CPU, 14.97s total GPU, 15.00s total wall, 511x 
Pass: Batch: 29.323160ms GPU, 14.98s total GPU, 14.98s total wall, 511x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 17.290250ms GPU, 17.318658ms CPU, 14.96s total GPU, 15.00s total wall, 865x 
Pass: Batch: 17.280243ms GPU, 14.95s total GPU, 14.95s total wall, 865x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.335194ms GPU, 7.363366ms CPU, 4.89s total GPU, 4.92s total wall, 666x 
Pass: Batch: 7.336498ms GPU, 4.89s total GPU, 4.89s total wall, 666x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 55.736951ms GPU, 55.767518ms CPU, 14.99s total GPU, 15.01s total wall, 269x 
Pass: Batch: 55.757880ms GPU, 15.00s total GPU, 15.00s total wall, 269x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 21.823127ms GPU, 21.852614ms CPU, 14.97s total GPU, 15.01s total wall, 686x 
Pass: Batch: 21.823947ms GPU, 14.97s total GPU, 14.97s total wall, 686x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 237.856449ms GPU, 237.891051ms CPU, 15.22s total GPU, 15.23s total wall, 64x 
Pass: Batch: 237.461317ms GPU, 15.20s total GPU, 15.20s total wall, 64x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 83.167262ms GPU, 83.197861ms CPU, 15.05s total GPU, 15.06s total wall, 181x 
Pass: Batch: 83.181684ms GPU, 15.06s total GPU, 15.06s total wall, 181x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 887.276557ms GPU, 887.322831ms CPU, 15.08s total GPU, 15.09s total wall, 17x 
Pass: Batch: 887.211598ms GPU, 15.08s total GPU, 15.08s total wall, 17x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 259.798737ms GPU, 259.833716ms CPU, 15.07s total GPU, 15.07s total wall, 58x 
Pass: Batch: 259.767768ms GPU, 15.07s total GPU, 15.07s total wall, 58x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 97.130766ms GPU, 97.163208ms CPU, 15.06s total GPU, 15.06s total wall, 155x 
Pass: Batch: 97.086459ms GPU, 15.05s total GPU, 15.05s total wall, 155x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 34.494600ms GPU, 34.523535ms CPU, 15.01s total GPU, 15.03s total wall, 435x 
Pass: Batch: 34.497907ms GPU, 15.01s total GPU, 15.01s total wall, 435x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 370.039932ms GPU, 370.075818ms CPU, 15.17s total GPU, 15.17s total wall, 41x 
Pass: Batch: 369.846460ms GPU, 15.16s total GPU, 15.16s total wall, 41x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 109.315801ms GPU, 109.346928ms CPU, 15.09s total GPU, 15.09s total wall, 138x 
Warn: Current measurement timed out (15.03s) before accumulating min_samples (137 < 138)
Pass: Batch: 109.684298ms GPU, 15.03s total GPU, 15.03s total wall, 137x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 123.211603ms GPU, 123.242981ms CPU, 15.03s total GPU, 15.04s total wall, 122x 
Pass: Batch: 123.169564ms GPU, 15.03s total GPU, 15.03s total wall, 122x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 43.888603ms GPU, 43.918670ms CPU, 15.01s total GPU, 15.03s total wall, 342x 
Pass: Batch: 43.887845ms GPU, 15.01s total GPU, 15.01s total wall, 342x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 458.896981ms GPU, 458.934978ms CPU, 15.14s total GPU, 15.15s total wall, 33x 
Pass: Batch: 458.924639ms GPU, 15.14s total GPU, 15.14s total wall, 33x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 138.330295ms GPU, 138.361868ms CPU, 15.08s total GPU, 15.08s total wall, 109x 
Pass: Batch: 138.317488ms GPU, 15.08s total GPU, 15.08s total wall, 109x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA A40

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |           Native_FP64 | 16384 |    166x |  90.744 ms | 0.02% |  90.713 ms | 0.01% | 180.614K |    166x |  90.710 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    437x |  34.353 ms | 0.03% |  34.322 ms | 0.03% | 477.355K |    437x |  34.321 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |     45x | 337.294 ms | 0.04% | 337.250 ms | 0.04% | 194.325K |     45x | 337.229 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    115x | 131.092 ms | 1.30% | 131.060 ms | 1.30% | 500.047K |    115x | 131.061 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |                 uFP64 | 16384 |    161x |  93.489 ms | 0.48% |  93.458 ms | 0.48% | 175.309K |    161x |  93.359 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    448x |  33.504 ms | 0.24% |  33.475 ms | 0.24% | 489.440K |    448x |  33.459 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |     41x | 368.677 ms | 0.61% | 368.639 ms | 0.61% | 177.778K |     41x | 368.780 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    139x | 108.616 ms | 0.41% | 108.584 ms | 0.41% | 603.552K |    138x | 108.801 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    164x |  91.630 ms | 0.50% |  91.599 ms | 0.50% | 178.867K |    164x |  91.545 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    449x |  33.386 ms | 0.21% |  33.357 ms | 0.21% | 491.178K |    449x |  33.338 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |     41x | 368.445 ms | 0.67% | 368.406 ms | 0.67% | 177.891K |     41x | 368.682 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    139x | 108.590 ms | 0.32% | 108.557 ms | 0.32% | 603.700K |    139x | 108.551 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    169x |  89.153 ms | 0.09% |  89.118 ms | 0.09% | 183.847K |    169x |  89.079 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                  34.4% |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    427x |  35.172 ms | 0.57% |  35.140 ms | 0.57% | 466.244K |    427x |  35.169 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |     66x | 228.684 ms | 0.05% | 228.642 ms | 0.05% | 286.632K |     66x | 228.846 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  67.2% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    204x |  73.599 ms | 0.30% |  73.565 ms | 0.30% | 890.856K |    204x |  73.773 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |             SoftFloat | 16384 |     52x | 292.208 ms | 0.00% | 292.171 ms | 0.00% |  56.077K |     52x | 292.168 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    142x | 105.923 ms | 0.02% | 105.891 ms | 0.02% | 154.725K |    142x | 105.888 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     17x | 889.446 ms | 0.06% | 889.388 ms | 0.06% |  73.687K |     17x | 889.588 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |     59x | 256.122 ms | 0.41% | 256.085 ms | 0.41% | 255.915K |     59x | 257.527 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     34x | 452.117 ms | 0.32% | 452.078 ms | 0.32% |  36.242K |     34x | 451.597 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    100x | 151.369 ms | 0.01% | 151.336 ms | 0.01% | 108.262K |    100x | 151.270 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     10x |    1.664 s | 0.97% |    1.664 s | 0.97% |  39.382K |     10x |    1.665 s | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     27x | 566.339 ms | 1.10% | 566.295 ms | 1.10% | 115.728K |     27x | 565.301 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    199x |  75.703 ms | 0.15% |  75.672 ms | 0.15% | 216.512K |    199x |  75.658 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    581x |  25.794 ms | 0.05% |  25.765 ms | 0.04% | 635.906K |    581x |  25.761 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |     52x | 293.449 ms | 1.08% | 293.411 ms | 1.08% | 223.359K |     52x | 292.206 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    183x |  81.998 ms | 0.27% |  81.967 ms | 0.27% | 799.542K |    183x |  82.083 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    658x |  22.785 ms | 0.59% |  22.756 ms | 0.60% | 719.972K |    657x |  22.847 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |   1468x |   9.643 ms | 0.34% |   9.615 ms | 0.33% |   1.704M |   1468x |   9.618 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    211x |  71.234 ms | 0.21% |  71.202 ms | 0.21% | 920.420K |    211x |  71.215 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    511x |  29.332 ms | 0.67% |  29.303 ms | 0.67% |   2.237M |    511x |  29.323 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    865x |  17.319 ms | 0.32% |  17.290 ms | 0.32% | 947.586K |    865x |  17.280 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    666x |   7.363 ms | 0.46% |   7.335 ms | 0.46% |   2.234M |    666x |   7.336 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    269x |  55.768 ms | 0.24% |  55.737 ms | 0.24% |   1.176M |    269x |  55.758 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    686x |  21.853 ms | 0.51% |  21.823 ms | 0.51% |   3.003M |    686x |  21.824 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |     64x | 237.891 ms | 1.02% | 237.856 ms | 1.02% |  68.882K |     64x | 237.461 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    181x |  83.198 ms | 0.12% |  83.167 ms | 0.12% | 197.001K |    181x |  83.182 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     17x | 887.323 ms | 0.58% | 887.277 ms | 0.58% |  73.862K |     17x | 887.212 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |     58x | 259.834 ms | 0.36% | 259.799 ms | 0.36% | 252.257K |     58x | 259.768 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    155x |  97.163 ms | 0.21% |  97.131 ms | 0.21% | 168.680K |    155x |  97.086 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    435x |  34.524 ms | 0.22% |  34.495 ms | 0.22% | 474.973K |    435x |  34.498 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |     41x | 370.076 ms | 0.12% | 370.040 ms | 0.12% | 177.105K |     41x | 369.846 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    138x | 109.347 ms | 0.35% | 109.316 ms | 0.35% | 599.511K |    137x | 109.684 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    122x | 123.243 ms | 0.18% | 123.212 ms | 0.18% | 132.974K |    122x | 123.170 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    342x |  43.919 ms | 0.12% |  43.889 ms | 0.12% | 373.309K |    342x |  43.888 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |     33x | 458.935 ms | 0.15% | 458.897 ms | 0.15% | 142.812K |     33x | 458.925 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    109x | 138.362 ms | 0.23% | 138.330 ms | 0.23% | 473.765K |    109x | 138.317 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
