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
Pass: Cold: 55.409591ms GPU, 55.424057ms CPU, 15.02s total GPU, 15.04s total wall, 271x 
Pass: Batch: 55.392020ms GPU, 15.01s total GPU, 15.01s total wall, 271x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.903192ms GPU, 21.917565ms CPU, 7.58s total GPU, 7.61s total wall, 346x 
Pass: Batch: 21.870743ms GPU, 7.57s total GPU, 7.57s total wall, 346x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.386406ms GPU, 128.401818ms CPU, 15.02s total GPU, 15.03s total wall, 117x 
Pass: Batch: 128.340295ms GPU, 15.02s total GPU, 15.02s total wall, 117x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.611255ms GPU, 48.627292ms CPU, 15.02s total GPU, 15.04s total wall, 309x 
Pass: Batch: 48.583679ms GPU, 15.01s total GPU, 15.01s total wall, 309x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.515375ms GPU, 45.531003ms CPU, 14.97s total GPU, 15.00s total wall, 329x 
Pass: Batch: 45.487546ms GPU, 14.97s total GPU, 14.97s total wall, 329x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.394437ms GPU, 18.410254ms CPU, 6.84s total GPU, 6.87s total wall, 372x 
Pass: Batch: 18.379198ms GPU, 6.84s total GPU, 6.84s total wall, 372x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.431886ms GPU, 98.448170ms CPU, 15.06s total GPU, 15.07s total wall, 153x 
Pass: Batch: 98.477117ms GPU, 15.07s total GPU, 15.07s total wall, 153x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.341931ms GPU, 39.357386ms CPU, 14.99s total GPU, 15.02s total wall, 381x 
Pass: Batch: 39.375215ms GPU, 15.00s total GPU, 15.00s total wall, 381x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.603658ms GPU, 106.619413ms CPU, 15.03s total GPU, 15.04s total wall, 141x 
Pass: Batch: 106.138412ms GPU, 14.97s total GPU, 14.97s total wall, 141x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.455687ms GPU, 37.471159ms CPU, 13.11s total GPU, 13.14s total wall, 350x 
Pass: Batch: 37.453125ms GPU, 13.11s total GPU, 13.11s total wall, 350x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 237.515488ms GPU, 237.531561ms CPU, 15.20s total GPU, 15.21s total wall, 64x 
Pass: Batch: 237.539550ms GPU, 15.20s total GPU, 15.20s total wall, 64x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.157545ms GPU, 85.173293ms CPU, 14.99s total GPU, 15.00s total wall, 176x 
Pass: Batch: 85.060648ms GPU, 14.97s total GPU, 14.97s total wall, 176x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.577189ms GPU, 8.592356ms CPU, 2.88s total GPU, 2.91s total wall, 336x 
Pass: Batch: 8.573565ms GPU, 2.88s total GPU, 2.88s total wall, 336x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.045936ms GPU, 4.061072ms CPU, 1.33s total GPU, 1.35s total wall, 328x 
Pass: Batch: 4.042490ms GPU, 1.33s total GPU, 1.33s total wall, 328x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 18.908231ms GPU, 18.923418ms CPU, 10.36s total GPU, 10.40s total wall, 548x 
Pass: Batch: 18.943761ms GPU, 10.38s total GPU, 10.38s total wall, 548x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.734724ms GPU, 7.749920ms CPU, 3.05s total GPU, 3.08s total wall, 394x 
Pass: Batch: 7.742945ms GPU, 3.05s total GPU, 3.05s total wall, 394x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.476009ms GPU, 10.491200ms CPU, 5.05s total GPU, 5.09s total wall, 482x 
Pass: Batch: 10.459865ms GPU, 5.04s total GPU, 5.04s total wall, 482x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.790666ms GPU, 4.805996ms CPU, 2.09s total GPU, 2.12s total wall, 436x 
Pass: Batch: 4.791972ms GPU, 2.09s total GPU, 2.09s total wall, 436x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.065382ms GPU, 23.080733ms CPU, 8.76s total GPU, 8.79s total wall, 380x 
Pass: Batch: 23.099809ms GPU, 8.78s total GPU, 8.78s total wall, 380x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.465144ms GPU, 9.480575ms CPU, 4.26s total GPU, 4.29s total wall, 450x 
Pass: Batch: 9.471766ms GPU, 4.26s total GPU, 4.26s total wall, 450x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 36.701123ms GPU, 36.716535ms CPU, 14.97s total GPU, 15.01s total wall, 408x 
Pass: Batch: 36.622266ms GPU, 14.94s total GPU, 14.94s total wall, 408x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 12.131435ms GPU, 12.147022ms CPU, 5.58s total GPU, 5.62s total wall, 460x 
Pass: Batch: 12.128538ms GPU, 5.58s total GPU, 5.58s total wall, 460x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 78.891795ms GPU, 78.907426ms CPU, 14.99s total GPU, 15.00s total wall, 190x 
Pass: Batch: 78.741569ms GPU, 14.96s total GPU, 14.96s total wall, 190x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.706371ms GPU, 26.721872ms CPU, 14.98s total GPU, 15.02s total wall, 561x 
Pass: Batch: 26.702372ms GPU, 14.98s total GPU, 14.98s total wall, 561x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 272.315885ms GPU, 272.332463ms CPU, 15.25s total GPU, 15.25s total wall, 56x 
Pass: Batch: 272.147289ms GPU, 15.24s total GPU, 15.24s total wall, 56x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 93.000033ms GPU, 93.015811ms CPU, 15.07s total GPU, 15.08s total wall, 162x 
Pass: Batch: 92.858734ms GPU, 15.04s total GPU, 15.04s total wall, 162x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 528.675626ms GPU, 528.693665ms CPU, 15.33s total GPU, 15.33s total wall, 29x 
Pass: Batch: 525.406252ms GPU, 15.24s total GPU, 15.24s total wall, 29x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 184.354840ms GPU, 184.371130ms CPU, 15.12s total GPU, 15.12s total wall, 82x 
Pass: Batch: 184.112783ms GPU, 15.10s total GPU, 15.10s total wall, 82x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 165.002532ms GPU, 165.018309ms CPU, 15.02s total GPU, 15.02s total wall, 91x 
Pass: Batch: 164.995194ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.546446ms GPU, 59.561869ms CPU, 15.01s total GPU, 15.03s total wall, 252x 
Pass: Batch: 59.543120ms GPU, 15.00s total GPU, 15.00s total wall, 252x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 368.788782ms GPU, 368.805408ms CPU, 15.12s total GPU, 15.12s total wall, 41x 
Pass: Batch: 369.291276ms GPU, 15.14s total GPU, 15.14s total wall, 41x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.440963ms GPU, 90.456513ms CPU, 15.01s total GPU, 15.03s total wall, 166x 
Pass: Batch: 90.479303ms GPU, 15.02s total GPU, 15.02s total wall, 166x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.558238ms GPU, 31.573447ms CPU, 14.99s total GPU, 15.03s total wall, 475x 
Pass: Batch: 31.559513ms GPU, 14.99s total GPU, 14.99s total wall, 475x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.891127ms GPU, 11.906370ms CPU, 5.30s total GPU, 5.34s total wall, 446x 
Pass: Batch: 11.891526ms GPU, 5.30s total GPU, 5.30s total wall, 446x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.096260ms GPU, 73.114337ms CPU, 14.98s total GPU, 15.00s total wall, 205x 
Pass: Batch: 73.203425ms GPU, 15.01s total GPU, 15.01s total wall, 205x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 39.906028ms GPU, 39.922613ms CPU, 15.00s total GPU, 15.03s total wall, 376x 
Pass: Batch: 39.922675ms GPU, 15.01s total GPU, 15.01s total wall, 376x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 53.648691ms GPU, 53.664444ms CPU, 15.02s total GPU, 15.04s total wall, 280x 
Pass: Batch: 53.621999ms GPU, 15.01s total GPU, 15.01s total wall, 280x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 19.994772ms GPU, 20.010089ms CPU, 6.28s total GPU, 6.30s total wall, 314x 
Pass: Batch: 19.977412ms GPU, 6.27s total GPU, 6.27s total wall, 314x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 112.429659ms GPU, 112.445555ms CPU, 15.07s total GPU, 15.08s total wall, 134x 
Pass: Batch: 112.458430ms GPU, 15.07s total GPU, 15.07s total wall, 134x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 41.973590ms GPU, 41.989069ms CPU, 14.98s total GPU, 15.01s total wall, 357x 
Pass: Batch: 41.991624ms GPU, 14.99s total GPU, 14.99s total wall, 357x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 53.564061ms GPU, 53.579316ms CPU, 15.00s total GPU, 15.02s total wall, 280x 
Pass: Batch: 53.533583ms GPU, 14.99s total GPU, 14.99s total wall, 280x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 19.275048ms GPU, 19.290444ms CPU, 6.13s total GPU, 6.15s total wall, 318x 
Pass: Batch: 19.260291ms GPU, 6.12s total GPU, 6.12s total wall, 318x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 112.672836ms GPU, 112.688644ms CPU, 15.10s total GPU, 15.11s total wall, 134x 
Pass: Batch: 112.677618ms GPU, 15.10s total GPU, 15.10s total wall, 134x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 41.389939ms GPU, 41.405358ms CPU, 14.98s total GPU, 15.01s total wall, 362x 
Pass: Batch: 41.372933ms GPU, 14.98s total GPU, 14.98s total wall, 362x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 31.556931ms GPU, 31.572729ms CPU, 14.99s total GPU, 15.03s total wall, 475x 
Pass: Batch: 31.556355ms GPU, 14.99s total GPU, 14.99s total wall, 475x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.887348ms GPU, 11.902516ms CPU, 4.90s total GPU, 4.93s total wall, 412x 
Pass: Batch: 11.890800ms GPU, 4.90s total GPU, 4.90s total wall, 412x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 104.184021ms GPU, 104.199684ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.181183ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 39.009536ms GPU, 39.024898ms CPU, 14.98s total GPU, 15.01s total wall, 384x 
Pass: Batch: 39.005333ms GPU, 14.98s total GPU, 14.98s total wall, 384x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    271x |  55.424 ms | 0.01% |  55.410 ms | 0.01% | 295.689K |    271x |  55.392 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    346x |  21.918 ms | 0.01% |  21.903 ms | 0.01% | 748.019K |    346x |  21.871 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.402 ms | 0.36% | 128.386 ms | 0.36% | 510.459K |    117x | 128.340 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    309x |  48.627 ms | 0.36% |  48.611 ms | 0.36% |   1.348M |    309x |  48.584 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    329x |  45.531 ms | 0.02% |  45.515 ms | 0.02% | 359.966K |    329x |  45.488 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    372x |  18.410 ms | 0.07% |  18.394 ms | 0.07% | 890.704K |    372x |  18.379 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    153x |  98.448 ms | 0.35% |  98.432 ms | 0.35% | 665.801K |    153x |  98.477 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    381x |  39.357 ms | 0.38% |  39.342 ms | 0.39% |   1.666M |    381x |  39.375 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    141x | 106.619 ms | 1.61% | 106.604 ms | 1.61% | 153.691K |    141x | 106.138 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    350x |  37.471 ms | 0.01% |  37.456 ms | 0.01% | 437.424K |    350x |  37.453 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 237.532 ms | 0.52% | 237.515 ms | 0.52% | 275.923K |     64x | 237.540 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    176x |  85.173 ms | 0.24% |  85.158 ms | 0.24% | 769.585K |    176x |  85.061 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    336x |   8.592 ms | 0.04% |   8.577 ms | 0.04% |   1.910M |    336x |   8.574 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    328x |   4.061 ms | 0.05% |   4.046 ms | 0.03% |   4.049M |    328x |   4.042 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    548x |  18.923 ms | 0.32% |  18.908 ms | 0.32% |   3.466M |    548x |  18.944 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    394x |   7.750 ms | 0.08% |   7.735 ms | 0.08% |   8.473M |    394x |   7.743 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    482x |  10.491 ms | 0.18% |  10.476 ms | 0.18% |   1.564M |    482x |  10.460 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    436x |   4.806 ms | 0.30% |   4.791 ms | 0.30% |   3.420M |    436x |   4.792 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    380x |  23.081 ms | 0.26% |  23.065 ms | 0.27% |   2.841M |    380x |  23.100 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    450x |   9.481 ms | 0.10% |   9.465 ms | 0.09% |   6.924M |    450x |   9.472 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    408x |  36.717 ms | 0.02% |  36.701 ms | 0.02% | 446.417K |    408x |  36.622 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    460x |  12.147 ms | 0.06% |  12.131 ms | 0.01% |   1.351M |    460x |  12.129 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    190x |  78.907 ms | 0.23% |  78.892 ms | 0.23% | 830.707K |    190x |  78.742 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    561x |  26.722 ms | 0.51% |  26.706 ms | 0.51% |   2.454M |    561x |  26.702 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     56x | 272.332 ms | 0.47% | 272.316 ms | 0.46% |  60.165K |     56x | 272.147 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    162x |  93.016 ms | 0.01% |  93.000 ms | 0.01% | 176.172K |    162x |  92.859 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     29x | 528.694 ms | 2.95% | 528.676 ms | 2.95% | 123.963K |     29x | 525.406 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     82x | 184.371 ms | 0.41% | 184.355 ms | 0.41% | 355.488K |     82x | 184.113 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 165.018 ms | 0.00% | 165.003 ms | 0.00% |  99.295K |     91x | 164.995 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.562 ms | 0.01% |  59.546 ms | 0.01% | 275.147K |    252x |  59.543 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 368.805 ms | 0.10% | 368.789 ms | 0.10% | 177.706K |     41x | 369.291 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.457 ms | 0.24% |  90.441 ms | 0.24% | 724.627K |    166x |  90.479 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    475x |  31.573 ms | 0.04% |  31.558 ms | 0.04% | 519.167K |    475x |  31.560 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    446x |  11.906 ms | 0.11% |  11.891 ms | 0.11% |   1.378M |    446x |  11.892 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    205x |  73.114 ms | 0.05% |  73.096 ms | 0.05% | 896.571K |    205x |  73.203 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  66.8% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    376x |  39.923 ms | 0.40% |  39.906 ms | 0.40% |   1.642M |    376x |  39.923 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |          uFP64_native | 16384 |    280x |  53.664 ms | 0.01% |  53.649 ms | 0.01% | 305.394K |    280x |  53.622 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    314x |  20.010 ms | 0.01% |  19.995 ms | 0.01% | 819.414K |    314x |  19.977 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    134x | 112.446 ms | 0.18% | 112.430 ms | 0.18% | 582.907K |    134x | 112.458 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    357x |  41.989 ms | 0.40% |  41.974 ms | 0.40% |   1.561M |    357x |  41.992 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |                 uFP64 | 16384 |    280x |  53.579 ms | 0.03% |  53.564 ms | 0.03% | 305.877K |    280x |  53.534 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    318x |  19.290 ms | 0.02% |  19.275 ms | 0.01% | 850.011K |    318x |  19.260 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    134x | 112.689 ms | 0.15% | 112.673 ms | 0.15% | 581.649K |    134x | 112.678 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    362x |  41.405 ms | 0.40% |  41.390 ms | 0.40% |   1.583M |    362x |  41.373 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    475x |  31.573 ms | 0.05% |  31.557 ms | 0.05% | 519.189K |    475x |  31.556 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    412x |  11.903 ms | 0.11% |  11.887 ms | 0.11% |   1.378M |    412x |  11.891 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    144x | 104.200 ms | 0.01% | 104.184 ms | 0.01% | 629.041K |    144x | 104.181 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    384x |  39.025 ms | 0.01% |  39.010 ms | 0.01% |   1.680M |    384x |  39.005 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
