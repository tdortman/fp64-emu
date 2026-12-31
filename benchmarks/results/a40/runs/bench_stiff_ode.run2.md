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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 123.270698ms GPU, 123.297055ms CPU, 15.04s total GPU, 15.04s total wall, 122x 
Pass: Batch: 123.236086ms GPU, 15.03s total GPU, 15.04s total wall, 122x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 43.901934ms GPU, 43.926629ms CPU, 15.01s total GPU, 15.03s total wall, 342x 
Pass: Batch: 43.898908ms GPU, 15.01s total GPU, 15.01s total wall, 342x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 459.393425ms GPU, 459.425851ms CPU, 15.16s total GPU, 15.16s total wall, 33x 
Pass: Batch: 459.590439ms GPU, 15.17s total GPU, 15.17s total wall, 33x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 135.394839ms GPU, 135.421433ms CPU, 15.03s total GPU, 15.03s total wall, 111x 
Pass: Batch: 135.843009ms GPU, 15.08s total GPU, 15.08s total wall, 111x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 97.198093ms GPU, 97.223876ms CPU, 15.07s total GPU, 15.07s total wall, 155x 
Pass: Batch: 97.168532ms GPU, 15.06s total GPU, 15.06s total wall, 155x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 34.528952ms GPU, 34.553620ms CPU, 14.99s total GPU, 15.01s total wall, 434x 
Pass: Batch: 34.531021ms GPU, 14.99s total GPU, 14.99s total wall, 434x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 370.424907ms GPU, 370.455581ms CPU, 15.19s total GPU, 15.19s total wall, 41x 
Pass: Batch: 370.328068ms GPU, 15.18s total GPU, 15.18s total wall, 41x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 107.912501ms GPU, 107.938438ms CPU, 15.00s total GPU, 15.01s total wall, 139x 
Pass: Batch: 107.897187ms GPU, 15.00s total GPU, 15.00s total wall, 139x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 237.063184ms GPU, 237.091486ms CPU, 15.17s total GPU, 15.18s total wall, 64x 
Pass: Batch: 236.519516ms GPU, 15.14s total GPU, 15.14s total wall, 64x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 83.231642ms GPU, 83.257057ms CPU, 15.06s total GPU, 15.07s total wall, 181x 
Pass: Batch: 83.245269ms GPU, 15.07s total GPU, 15.07s total wall, 181x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 888.911994ms GPU, 888.950539ms CPU, 15.11s total GPU, 15.11s total wall, 17x 
Pass: Batch: 882.341165ms GPU, 15.00s total GPU, 15.00s total wall, 17x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 257.199974ms GPU, 257.228544ms CPU, 15.17s total GPU, 15.18s total wall, 59x 
Pass: Batch: 257.321029ms GPU, 15.18s total GPU, 15.18s total wall, 59x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 16.758142ms GPU, 16.781835ms CPU, 13.21s total GPU, 13.24s total wall, 788x 
Pass: Batch: 16.813031ms GPU, 13.25s total GPU, 13.25s total wall, 788x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.234881ms GPU, 7.258638ms CPU, 2.29s total GPU, 2.30s total wall, 316x 
Pass: Batch: 7.227298ms GPU, 2.28s total GPU, 2.28s total wall, 316x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 53.560741ms GPU, 53.585839ms CPU, 15.00s total GPU, 15.01s total wall, 280x 
Pass: Batch: 53.604485ms GPU, 15.01s total GPU, 15.01s total wall, 280x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 20.928336ms GPU, 20.952471ms CPU, 14.98s total GPU, 15.02s total wall, 716x 
Pass: Batch: 20.977847ms GPU, 15.02s total GPU, 15.02s total wall, 716x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 22.506373ms GPU, 22.530398ms CPU, 14.04s total GPU, 14.07s total wall, 624x 
Pass: Batch: 22.504709ms GPU, 14.04s total GPU, 14.04s total wall, 624x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 9.539920ms GPU, 9.563623ms CPU, 4.88s total GPU, 4.91s total wall, 512x 
Pass: Batch: 9.536860ms GPU, 4.88s total GPU, 4.88s total wall, 512x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 69.049579ms GPU, 69.074900ms CPU, 15.05s total GPU, 15.06s total wall, 218x 
Pass: Batch: 69.058128ms GPU, 15.05s total GPU, 15.05s total wall, 218x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 28.548476ms GPU, 28.572807ms CPU, 14.99s total GPU, 15.01s total wall, 525x 
Pass: Batch: 28.544748ms GPU, 14.99s total GPU, 14.99s total wall, 525x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 75.743103ms GPU, 75.768363ms CPU, 15.00s total GPU, 15.01s total wall, 198x 
Pass: Batch: 75.722431ms GPU, 14.99s total GPU, 14.99s total wall, 198x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 25.762557ms GPU, 25.786499ms CPU, 8.66s total GPU, 8.67s total wall, 336x 
Pass: Batch: 25.760287ms GPU, 8.66s total GPU, 8.66s total wall, 336x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 292.846866ms GPU, 292.876127ms CPU, 15.23s total GPU, 15.23s total wall, 52x 
Pass: Batch: 292.922218ms GPU, 15.23s total GPU, 15.23s total wall, 52x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 80.761283ms GPU, 80.786649ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.818948ms GPU, 15.03s total GPU, 15.03s total wall, 186x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 452.411451ms GPU, 452.443101ms CPU, 15.38s total GPU, 15.38s total wall, 34x 
Pass: Batch: 452.707669ms GPU, 15.39s total GPU, 15.39s total wall, 34x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 151.430739ms GPU, 151.457394ms CPU, 15.14s total GPU, 15.15s total wall, 100x 
Pass: Batch: 151.355832ms GPU, 15.14s total GPU, 15.14s total wall, 100x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.09s) before accumulating min_samples (9 < 10)
Pass: Cold: 1676.068427ms GPU, 1676.121169ms CPU, 15.08s total GPU, 15.09s total wall, 9x 
Warn: Current measurement timed out (15.06s) before accumulating min_samples (9 < 10)
Pass: Batch: 1673.026204ms GPU, 15.06s total GPU, 15.06s total wall, 9x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 567.071253ms GPU, 567.105257ms CPU, 15.31s total GPU, 15.31s total wall, 27x 
Pass: Batch: 566.883633ms GPU, 15.31s total GPU, 15.31s total wall, 27x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 292.192396ms GPU, 292.221453ms CPU, 15.19s total GPU, 15.20s total wall, 52x 
Pass: Batch: 292.185750ms GPU, 15.19s total GPU, 15.19s total wall, 52x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 105.894559ms GPU, 105.920325ms CPU, 15.04s total GPU, 15.04s total wall, 142x 
Pass: Batch: 105.891555ms GPU, 15.04s total GPU, 15.04s total wall, 142x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 889.820704ms GPU, 889.859238ms CPU, 15.13s total GPU, 15.13s total wall, 17x 
Pass: Batch: 889.754222ms GPU, 15.13s total GPU, 15.13s total wall, 17x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 255.383466ms GPU, 255.412225ms CPU, 15.07s total GPU, 15.07s total wall, 59x 
Pass: Batch: 255.377780ms GPU, 15.07s total GPU, 15.07s total wall, 59x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 89.163449ms GPU, 89.192204ms CPU, 15.07s total GPU, 15.08s total wall, 169x 
Pass: Batch: 89.131021ms GPU, 15.06s total GPU, 15.06s total wall, 169x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 35.182794ms GPU, 35.209018ms CPU, 14.99s total GPU, 15.01s total wall, 426x 
Pass: Batch: 35.193563ms GPU, 14.99s total GPU, 14.99s total wall, 426x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 228.716838ms GPU, 228.751068ms CPU, 15.10s total GPU, 15.10s total wall, 66x 
Pass: Batch: 230.338265ms GPU, 15.20s total GPU, 15.20s total wall, 66x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 72.476742ms GPU, 72.504098ms CPU, 15.00s total GPU, 15.01s total wall, 207x 
Pass: Batch: 72.650624ms GPU, 15.04s total GPU, 15.04s total wall, 207x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 91.440459ms GPU, 91.465951ms CPU, 15.00s total GPU, 15.00s total wall, 164x 
Pass: Batch: 91.444706ms GPU, 15.00s total GPU, 15.00s total wall, 164x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 33.382090ms GPU, 33.406283ms CPU, 14.99s total GPU, 15.01s total wall, 449x 
Pass: Batch: 33.368921ms GPU, 14.98s total GPU, 14.98s total wall, 449x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 369.656380ms GPU, 369.686945ms CPU, 15.16s total GPU, 15.16s total wall, 41x 
Pass: Batch: 369.135601ms GPU, 15.13s total GPU, 15.13s total wall, 41x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 106.635634ms GPU, 106.661449ms CPU, 15.04s total GPU, 15.04s total wall, 141x 
Pass: Batch: 106.609036ms GPU, 15.03s total GPU, 15.03s total wall, 141x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 93.293492ms GPU, 93.318970ms CPU, 15.02s total GPU, 15.03s total wall, 161x 
Pass: Batch: 93.257336ms GPU, 15.01s total GPU, 15.01s total wall, 161x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 33.489806ms GPU, 33.514171ms CPU, 15.00s total GPU, 15.02s total wall, 448x 
Pass: Batch: 33.464032ms GPU, 14.99s total GPU, 14.99s total wall, 448x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 368.958090ms GPU, 368.988478ms CPU, 15.13s total GPU, 15.13s total wall, 41x 
Pass: Batch: 369.000744ms GPU, 15.13s total GPU, 15.13s total wall, 41x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 107.219456ms GPU, 107.245544ms CPU, 15.01s total GPU, 15.02s total wall, 140x 
Pass: Batch: 107.287270ms GPU, 15.02s total GPU, 15.02s total wall, 140x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 90.730749ms GPU, 90.756476ms CPU, 15.06s total GPU, 15.07s total wall, 166x 
Pass: Batch: 90.710132ms GPU, 15.06s total GPU, 15.06s total wall, 166x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 34.321852ms GPU, 34.346222ms CPU, 13.52s total GPU, 13.54s total wall, 394x 
Pass: Batch: 34.319910ms GPU, 13.52s total GPU, 13.52s total wall, 394x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 337.209572ms GPU, 339.074128ms CPU, 15.17s total GPU, 15.26s total wall, 45x 
Pass: Batch: 337.303575ms GPU, 15.18s total GPU, 15.18s total wall, 45x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 131.072053ms GPU, 131.098281ms CPU, 15.07s total GPU, 15.08s total wall, 115x 
Pass: Batch: 130.912689ms GPU, 15.05s total GPU, 15.06s total wall, 115x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA A40

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    122x | 123.297 ms | 0.15% | 123.271 ms | 0.15% | 132.911K |    122x | 123.236 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    342x |  43.927 ms | 0.11% |  43.902 ms | 0.11% | 373.195K |    342x |  43.899 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |     33x | 459.426 ms | 0.18% | 459.393 ms | 0.18% | 142.658K |     33x | 459.590 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    111x | 135.421 ms | 0.32% | 135.395 ms | 0.32% | 484.036K |    111x | 135.843 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    155x |  97.224 ms | 0.18% |  97.198 ms | 0.18% | 168.563K |    155x |  97.169 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    434x |  34.554 ms | 0.23% |  34.529 ms | 0.23% | 474.500K |    434x |  34.531 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |     41x | 370.456 ms | 0.11% | 370.425 ms | 0.11% | 176.921K |     41x | 370.328 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    139x | 107.938 ms | 0.17% | 107.913 ms | 0.17% | 607.307K |    139x | 107.897 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |     64x | 237.091 ms | 0.71% | 237.063 ms | 0.71% |  69.112K |     64x | 236.520 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    181x |  83.257 ms | 0.17% |  83.232 ms | 0.17% | 196.848K |    181x |  83.245 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     17x | 888.951 ms | 0.68% | 888.912 ms | 0.68% |  73.726K |     17x | 882.341 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |     59x | 257.229 ms | 0.32% | 257.200 ms | 0.32% | 254.806K |     59x | 257.321 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    788x |  16.782 ms | 0.43% |  16.758 ms | 0.43% | 977.674K |    788x |  16.813 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    316x |   7.259 ms | 0.24% |   7.235 ms | 0.24% |   2.265M |    316x |   7.227 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    280x |  53.586 ms | 0.31% |  53.561 ms | 0.31% |   1.224M |    280x |  53.604 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    716x |  20.952 ms | 1.00% |  20.928 ms | 1.00% |   3.131M |    716x |  20.978 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    624x |  22.530 ms | 0.15% |  22.506 ms | 0.15% | 727.972K |    624x |  22.505 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    512x |   9.564 ms | 0.29% |   9.540 ms | 0.29% |   1.717M |    512x |   9.537 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    218x |  69.075 ms | 0.26% |  69.050 ms | 0.26% | 949.115K |    218x |  69.058 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    525x |  28.573 ms | 0.62% |  28.548 ms | 0.62% |   2.296M |    525x |  28.545 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    198x |  75.768 ms | 0.19% |  75.743 ms | 0.19% | 216.310K |    198x |  75.722 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    336x |  25.786 ms | 0.03% |  25.763 ms | 0.03% | 635.962K |    336x |  25.760 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |     52x | 292.876 ms | 0.99% | 292.847 ms | 0.99% | 223.789K |     52x | 292.922 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    186x |  80.787 ms | 0.29% |  80.761 ms | 0.29% | 811.478K |    186x |  80.819 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     34x | 452.443 ms | 0.25% | 452.411 ms | 0.25% |  36.215K |     34x | 452.708 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    100x | 151.457 ms | 0.01% | 151.431 ms | 0.01% | 108.195K |    100x | 151.356 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |      9x |    1.676 s | 0.95% |    1.676 s | 0.95% |  39.101K |      9x |    1.673 s | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     27x | 567.105 ms | 1.11% | 567.071 ms | 1.11% | 115.569K |     27x | 566.884 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     52x | 292.221 ms | 0.00% | 292.192 ms | 0.00% |  56.073K |     52x | 292.186 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    142x | 105.920 ms | 0.01% | 105.895 ms | 0.01% | 154.720K |    142x | 105.892 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     17x | 889.859 ms | 0.08% | 889.821 ms | 0.08% |  73.651K |     17x | 889.754 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |     59x | 255.412 ms | 0.05% | 255.383 ms | 0.05% | 256.618K |     59x | 255.378 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    169x |  89.192 ms | 0.02% |  89.163 ms | 0.02% | 183.752K |    169x |  89.131 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                  34.4% |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    426x |  35.209 ms | 0.59% |  35.183 ms | 0.59% | 465.682K |    426x |  35.194 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |     66x | 228.751 ms | 0.05% | 228.717 ms | 0.05% | 286.538K |     66x | 230.338 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  67.2% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    207x |  72.504 ms | 0.13% |  72.477 ms | 0.13% | 904.235K |    207x |  72.651 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |          uFP64_native | 16384 |    164x |  91.466 ms | 0.42% |  91.440 ms | 0.42% | 179.177K |    164x |  91.445 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    449x |  33.406 ms | 0.21% |  33.382 ms | 0.21% | 490.802K |    449x |  33.369 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |     41x | 369.687 ms | 0.72% | 369.656 ms | 0.72% | 177.289K |     41x | 369.136 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    141x | 106.661 ms | 0.33% | 106.636 ms | 0.33% | 614.579K |    141x | 106.609 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |                 uFP64 | 16384 |    161x |  93.319 ms | 0.49% |  93.293 ms | 0.49% | 175.618K |    161x |  93.257 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    448x |  33.514 ms | 0.22% |  33.490 ms | 0.22% | 489.223K |    448x |  33.464 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |     41x | 368.988 ms | 0.55% | 368.958 ms | 0.55% | 177.625K |     41x | 369.001 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    140x | 107.246 ms | 0.42% | 107.219 ms | 0.42% | 611.232K |    140x | 107.287 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    166x |  90.756 ms | 0.10% |  90.731 ms | 0.10% | 180.578K |    166x |  90.710 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    394x |  34.346 ms | 0.02% |  34.322 ms | 0.02% | 477.364K |    394x |  34.320 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |     45x | 339.074 ms | 3.63% | 337.210 ms | 0.04% | 194.348K |     45x | 337.304 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    115x | 131.098 ms | 1.29% | 131.072 ms | 1.29% | 500.000K |    115x | 130.913 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
