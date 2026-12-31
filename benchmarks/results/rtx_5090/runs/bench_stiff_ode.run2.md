# Devices

## [0] `NVIDIA GeForce RTX 5090`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 170
* SM Default Clock Rate: 2422 MHz
* Global Memory: 31663 MiB Free / 32171 MiB Total
* Global Memory Bus Peak: 1792 GB/sec (512-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 98304 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.392097ms GPU, 55.406206ms CPU, 15.01s total GPU, 15.03s total wall, 271x 
Pass: Batch: 55.378015ms GPU, 15.01s total GPU, 15.01s total wall, 271x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.902310ms GPU, 21.916502ms CPU, 8.85s total GPU, 8.88s total wall, 404x 
Pass: Batch: 21.825451ms GPU, 8.82s total GPU, 8.82s total wall, 404x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.156856ms GPU, 128.171764ms CPU, 14.99s total GPU, 15.00s total wall, 117x 
Pass: Batch: 128.039466ms GPU, 14.98s total GPU, 14.98s total wall, 117x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.533401ms GPU, 48.549221ms CPU, 15.00s total GPU, 15.02s total wall, 309x 
Pass: Batch: 48.583574ms GPU, 15.01s total GPU, 15.01s total wall, 309x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.508323ms GPU, 45.523489ms CPU, 15.02s total GPU, 15.04s total wall, 330x 
Pass: Batch: 45.411997ms GPU, 14.99s total GPU, 14.99s total wall, 330x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.389421ms GPU, 18.405030ms CPU, 5.77s total GPU, 5.80s total wall, 314x 
Pass: Batch: 18.376642ms GPU, 5.77s total GPU, 5.77s total wall, 314x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.378264ms GPU, 98.393989ms CPU, 15.05s total GPU, 15.06s total wall, 153x 
Pass: Batch: 98.413001ms GPU, 15.06s total GPU, 15.06s total wall, 153x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.332885ms GPU, 39.347970ms CPU, 14.99s total GPU, 15.01s total wall, 381x 
Pass: Batch: 39.302065ms GPU, 14.97s total GPU, 14.97s total wall, 381x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.591421ms GPU, 106.606858ms CPU, 15.03s total GPU, 15.04s total wall, 141x 
Pass: Batch: 106.008824ms GPU, 14.95s total GPU, 14.95s total wall, 141x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.457023ms GPU, 37.472032ms CPU, 13.86s total GPU, 13.89s total wall, 370x 
Pass: Batch: 37.452070ms GPU, 13.86s total GPU, 13.86s total wall, 370x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 237.354864ms GPU, 237.371248ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.389753ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.092266ms GPU, 85.107639ms CPU, 15.06s total GPU, 15.07s total wall, 177x 
Pass: Batch: 85.004828ms GPU, 15.05s total GPU, 15.05s total wall, 177x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.575664ms GPU, 8.590560ms CPU, 3.04s total GPU, 3.06s total wall, 354x 
Pass: Batch: 8.572505ms GPU, 3.03s total GPU, 3.03s total wall, 354x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.045564ms GPU, 4.060331ms CPU, 1.22s total GPU, 1.24s total wall, 302x 
Pass: Batch: 4.042447ms GPU, 1.22s total GPU, 1.22s total wall, 302x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 18.911744ms GPU, 18.926725ms CPU, 12.56s total GPU, 12.61s total wall, 664x 
Pass: Batch: 18.950393ms GPU, 12.58s total GPU, 12.58s total wall, 664x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.735830ms GPU, 7.750555ms CPU, 3.06s total GPU, 3.09s total wall, 396x 
Pass: Batch: 7.744776ms GPU, 3.07s total GPU, 3.07s total wall, 396x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.471947ms GPU, 10.486857ms CPU, 4.02s total GPU, 4.05s total wall, 384x 
Pass: Batch: 10.457307ms GPU, 4.02s total GPU, 4.02s total wall, 384x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.790019ms GPU, 4.804742ms CPU, 1.77s total GPU, 1.80s total wall, 370x 
Pass: Batch: 4.788921ms GPU, 1.77s total GPU, 1.77s total wall, 370x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.070329ms GPU, 23.085203ms CPU, 11.30s total GPU, 11.34s total wall, 490x 
Pass: Batch: 23.100362ms GPU, 11.32s total GPU, 11.32s total wall, 490x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.470251ms GPU, 9.485050ms CPU, 3.98s total GPU, 4.01s total wall, 420x 
Pass: Batch: 9.476854ms GPU, 3.98s total GPU, 3.98s total wall, 420x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 36.707704ms GPU, 36.722653ms CPU, 14.98s total GPU, 15.01s total wall, 408x 
Pass: Batch: 36.618373ms GPU, 14.94s total GPU, 14.94s total wall, 408x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 12.130008ms GPU, 12.144903ms CPU, 4.90s total GPU, 4.93s total wall, 404x 
Pass: Batch: 12.126356ms GPU, 4.90s total GPU, 4.90s total wall, 404x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 78.749551ms GPU, 78.764755ms CPU, 15.04s total GPU, 15.06s total wall, 191x 
Pass: Batch: 78.721897ms GPU, 15.04s total GPU, 15.04s total wall, 191x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.693688ms GPU, 26.708827ms CPU, 14.98s total GPU, 15.02s total wall, 561x 
Pass: Batch: 26.673348ms GPU, 14.96s total GPU, 14.96s total wall, 561x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 272.020496ms GPU, 272.036535ms CPU, 15.23s total GPU, 15.24s total wall, 56x 
Pass: Batch: 272.232990ms GPU, 15.25s total GPU, 15.25s total wall, 56x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 92.895909ms GPU, 92.911449ms CPU, 15.05s total GPU, 15.06s total wall, 162x 
Pass: Batch: 92.839444ms GPU, 15.04s total GPU, 15.04s total wall, 162x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 528.563590ms GPU, 528.580801ms CPU, 15.33s total GPU, 15.33s total wall, 29x 
Pass: Batch: 523.355654ms GPU, 15.18s total GPU, 15.18s total wall, 29x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 184.249269ms GPU, 184.265064ms CPU, 15.11s total GPU, 15.11s total wall, 82x 
Pass: Batch: 184.169478ms GPU, 15.10s total GPU, 15.10s total wall, 82x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 164.975154ms GPU, 164.990827ms CPU, 15.01s total GPU, 15.02s total wall, 91x 
Pass: Batch: 164.974584ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.543170ms GPU, 59.558176ms CPU, 15.00s total GPU, 15.02s total wall, 252x 
Pass: Batch: 59.543539ms GPU, 15.00s total GPU, 15.01s total wall, 252x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 368.546567ms GPU, 368.563070ms CPU, 15.11s total GPU, 15.11s total wall, 41x 
Pass: Batch: 368.672978ms GPU, 15.12s total GPU, 15.12s total wall, 41x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.372127ms GPU, 90.387558ms CPU, 15.00s total GPU, 15.01s total wall, 166x 
Pass: Batch: 90.389758ms GPU, 15.00s total GPU, 15.00s total wall, 166x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.554829ms GPU, 31.569882ms CPU, 14.99s total GPU, 15.03s total wall, 475x 
Pass: Batch: 31.556629ms GPU, 14.99s total GPU, 14.99s total wall, 475x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.890760ms GPU, 11.905590ms CPU, 5.42s total GPU, 5.46s total wall, 456x 
Pass: Batch: 11.889664ms GPU, 5.42s total GPU, 5.42s total wall, 456x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.082915ms GPU, 73.100428ms CPU, 15.06s total GPU, 15.07s total wall, 206x 
Pass: Batch: 73.159959ms GPU, 15.07s total GPU, 15.07s total wall, 206x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 39.993819ms GPU, 40.009929ms CPU, 15.00s total GPU, 15.03s total wall, 375x 
Pass: Batch: 39.971252ms GPU, 14.99s total GPU, 14.99s total wall, 375x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 53.651148ms GPU, 53.666266ms CPU, 15.02s total GPU, 15.04s total wall, 280x 
Pass: Batch: 53.625970ms GPU, 15.02s total GPU, 15.02s total wall, 280x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 19.958374ms GPU, 19.973288ms CPU, 6.63s total GPU, 6.65s total wall, 332x 
Pass: Batch: 19.942067ms GPU, 6.62s total GPU, 6.62s total wall, 332x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 112.375357ms GPU, 112.390863ms CPU, 15.06s total GPU, 15.07s total wall, 134x 
Pass: Batch: 112.445572ms GPU, 15.07s total GPU, 15.07s total wall, 134x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 41.904607ms GPU, 41.919650ms CPU, 15.00s total GPU, 15.03s total wall, 358x 
Pass: Batch: 41.898955ms GPU, 15.00s total GPU, 15.00s total wall, 358x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 53.546185ms GPU, 53.561163ms CPU, 14.99s total GPU, 15.01s total wall, 280x 
Pass: Batch: 53.513060ms GPU, 14.98s total GPU, 14.98s total wall, 280x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 19.282387ms GPU, 19.297103ms CPU, 9.29s total GPU, 9.33s total wall, 482x 
Pass: Batch: 19.267271ms GPU, 9.29s total GPU, 9.29s total wall, 482x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 112.481196ms GPU, 112.496677ms CPU, 15.07s total GPU, 15.08s total wall, 134x 
Pass: Batch: 112.465331ms GPU, 15.07s total GPU, 15.07s total wall, 134x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 41.335167ms GPU, 41.350092ms CPU, 15.00s total GPU, 15.03s total wall, 363x 
Pass: Batch: 41.333821ms GPU, 15.00s total GPU, 15.00s total wall, 363x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 31.557037ms GPU, 31.572460ms CPU, 14.99s total GPU, 15.03s total wall, 475x 
Pass: Batch: 31.556319ms GPU, 14.99s total GPU, 14.99s total wall, 475x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.887840ms GPU, 11.902616ms CPU, 5.47s total GPU, 5.50s total wall, 460x 
Pass: Batch: 11.890461ms GPU, 5.47s total GPU, 5.47s total wall, 460x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 104.174435ms GPU, 104.189857ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.172922ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 39.012664ms GPU, 39.027674ms CPU, 14.98s total GPU, 15.01s total wall, 384x 
Pass: Batch: 39.009120ms GPU, 14.98s total GPU, 14.98s total wall, 384x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    271x |  55.406 ms | 0.02% |  55.392 ms | 0.02% | 295.782K |    271x |  55.378 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    404x |  21.917 ms | 0.02% |  21.902 ms | 0.02% | 748.049K |    404x |  21.825 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.172 ms | 0.38% | 128.157 ms | 0.38% | 511.373K |    117x | 128.039 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    309x |  48.549 ms | 0.35% |  48.533 ms | 0.35% |   1.350M |    309x |  48.584 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    330x |  45.523 ms | 0.02% |  45.508 ms | 0.02% | 360.022K |    330x |  45.412 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    314x |  18.405 ms | 0.01% |  18.389 ms | 0.01% | 890.947K |    314x |  18.377 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    153x |  98.394 ms | 0.40% |  98.378 ms | 0.40% | 666.163K |    153x |  98.413 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    381x |  39.348 ms | 0.37% |  39.333 ms | 0.37% |   1.666M |    381x |  39.302 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    141x | 106.607 ms | 1.58% | 106.591 ms | 1.58% | 153.708K |    141x | 106.009 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    370x |  37.472 ms | 0.01% |  37.457 ms | 0.01% | 437.408K |    370x |  37.452 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 237.371 ms | 0.48% | 237.355 ms | 0.48% | 276.110K |     64x | 237.390 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    177x |  85.108 ms | 0.27% |  85.092 ms | 0.27% | 770.176K |    177x |  85.005 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    354x |   8.591 ms | 0.04% |   8.576 ms | 0.04% |   1.911M |    354x |   8.573 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    302x |   4.060 ms | 0.04% |   4.046 ms | 0.03% |   4.050M |    302x |   4.042 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    664x |  18.927 ms | 0.34% |  18.912 ms | 0.34% |   3.465M |    664x |  18.950 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    396x |   7.751 ms | 0.07% |   7.736 ms | 0.07% |   8.472M |    396x |   7.745 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    384x |  10.487 ms | 0.21% |  10.472 ms | 0.21% |   1.565M |    384x |  10.457 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    370x |   4.805 ms | 0.29% |   4.790 ms | 0.29% |   3.420M |    370x |   4.789 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    490x |  23.085 ms | 0.25% |  23.070 ms | 0.25% |   2.841M |    490x |  23.100 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    420x |   9.485 ms | 0.10% |   9.470 ms | 0.10% |   6.920M |    420x |   9.477 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    408x |  36.723 ms | 0.02% |  36.708 ms | 0.02% | 446.337K |    408x |  36.618 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    404x |  12.145 ms | 0.01% |  12.130 ms | 0.01% |   1.351M |    404x |  12.126 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    191x |  78.765 ms | 0.14% |  78.750 ms | 0.14% | 832.208K |    191x |  78.722 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    561x |  26.709 ms | 0.48% |  26.694 ms | 0.48% |   2.455M |    561x |  26.673 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     56x | 272.037 ms | 0.04% | 272.020 ms | 0.04% |  60.231K |     56x | 272.233 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    162x |  92.911 ms | 0.01% |  92.896 ms | 0.01% | 176.369K |    162x |  92.839 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     29x | 528.581 ms | 2.99% | 528.564 ms | 2.99% | 123.989K |     29x | 523.356 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     82x | 184.265 ms | 0.44% | 184.249 ms | 0.44% | 355.692K |     82x | 184.169 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 164.991 ms | 0.00% | 164.975 ms | 0.00% |  99.312K |     91x | 164.975 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.558 ms | 0.01% |  59.543 ms | 0.01% | 275.162K |    252x |  59.544 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 368.563 ms | 0.16% | 368.547 ms | 0.16% | 177.823K |     41x | 368.673 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.388 ms | 0.27% |  90.372 ms | 0.27% | 725.179K |    166x |  90.390 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    475x |  31.570 ms | 0.04% |  31.555 ms | 0.04% | 519.223K |    475x |  31.557 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    456x |  11.906 ms | 0.11% |  11.891 ms | 0.11% |   1.378M |    456x |  11.890 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    206x |  73.100 ms | 0.05% |  73.083 ms | 0.05% | 896.735K |    206x |  73.160 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  66.8% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    375x |  40.010 ms | 0.55% |  39.994 ms | 0.55% |   1.639M |    375x |  39.971 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |          uFP64_native | 16384 |    280x |  53.666 ms | 0.01% |  53.651 ms | 0.01% | 305.380K |    280x |  53.626 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    332x |  19.973 ms | 0.01% |  19.958 ms | 0.01% | 820.909K |    332x |  19.942 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    134x | 112.391 ms | 0.16% | 112.375 ms | 0.16% | 583.188K |    134x | 112.446 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    358x |  41.920 ms | 0.37% |  41.905 ms | 0.37% |   1.564M |    358x |  41.899 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |                 uFP64 | 16384 |    280x |  53.561 ms | 0.04% |  53.546 ms | 0.04% | 305.979K |    280x |  53.513 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    482x |  19.297 ms | 0.01% |  19.282 ms | 0.01% | 849.687K |    482x |  19.267 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    134x | 112.497 ms | 0.19% | 112.481 ms | 0.19% | 582.640K |    134x | 112.465 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    363x |  41.350 ms | 0.37% |  41.335 ms | 0.37% |   1.585M |    363x |  41.334 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    475x |  31.572 ms | 0.04% |  31.557 ms | 0.04% | 519.187K |    475x |  31.556 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    460x |  11.903 ms | 0.11% |  11.888 ms | 0.11% |   1.378M |    460x |  11.890 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    144x | 104.190 ms | 0.01% | 104.174 ms | 0.01% | 629.099K |    144x | 104.173 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    384x |  39.028 ms | 0.02% |  39.013 ms | 0.01% |   1.680M |    384x |  39.009 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
