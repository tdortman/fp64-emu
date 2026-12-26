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
Run:  [1/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 31.678242ms GPU, 31.692177ms CPU, 14.98s total GPU, 15.02s total wall, 473x 
Pass: Batch: 31.560780ms GPU, 14.93s total GPU, 14.93s total wall, 473x
Run:  [2/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.888554ms GPU, 11.902984ms CPU, 4.47s total GPU, 4.50s total wall, 376x 
Pass: Batch: 11.891426ms GPU, 4.47s total GPU, 4.47s total wall, 376x
Run:  [3/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 104.189014ms GPU, 104.204008ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.185146ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [4/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 39.023079ms GPU, 39.039488ms CPU, 12.88s total GPU, 12.90s total wall, 330x 
Pass: Batch: 39.018118ms GPU, 12.88s total GPU, 12.88s total wall, 330x
Run:  [5/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 54.018685ms GPU, 54.034029ms CPU, 15.02s total GPU, 15.04s total wall, 278x 
Pass: Batch: 53.996418ms GPU, 15.01s total GPU, 15.01s total wall, 278x
Run:  [6/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 19.750991ms GPU, 19.766444ms CPU, 6.12s total GPU, 6.15s total wall, 310x 
Pass: Batch: 19.735737ms GPU, 6.12s total GPU, 6.12s total wall, 310x
Run:  [7/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 113.306270ms GPU, 113.322693ms CPU, 15.07s total GPU, 15.08s total wall, 133x 
Pass: Batch: 113.359317ms GPU, 15.08s total GPU, 15.08s total wall, 133x
Run:  [8/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 41.650233ms GPU, 41.665724ms CPU, 14.99s total GPU, 15.02s total wall, 360x 
Pass: Batch: 41.695953ms GPU, 15.01s total GPU, 15.01s total wall, 360x
Run:  [9/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_pure]
Pass: Cold: 53.494407ms GPU, 53.510458ms CPU, 14.98s total GPU, 15.00s total wall, 280x 
Pass: Batch: 53.423957ms GPU, 14.96s total GPU, 14.96s total wall, 280x
Run:  [10/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_pure]
Pass: Cold: 19.365169ms GPU, 19.380439ms CPU, 6.82s total GPU, 6.84s total wall, 352x 
Pass: Batch: 19.353484ms GPU, 6.81s total GPU, 6.81s total wall, 352x
Run:  [11/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_pure]
Pass: Cold: 112.414957ms GPU, 112.430615ms CPU, 15.06s total GPU, 15.07s total wall, 134x 
Pass: Batch: 112.276325ms GPU, 15.05s total GPU, 15.05s total wall, 134x
Run:  [12/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_pure]
Pass: Cold: 41.340090ms GPU, 41.355429ms CPU, 15.01s total GPU, 15.03s total wall, 363x 
Pass: Batch: 41.375244ms GPU, 15.02s total GPU, 15.02s total wall, 363x
Run:  [13/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.564124ms GPU, 31.579567ms CPU, 11.05s total GPU, 11.07s total wall, 350x 
Pass: Batch: 31.560904ms GPU, 11.05s total GPU, 11.05s total wall, 350x
Run:  [14/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.892375ms GPU, 11.907486ms CPU, 5.30s total GPU, 5.34s total wall, 446x 
Pass: Batch: 11.892885ms GPU, 5.30s total GPU, 5.30s total wall, 446x
Run:  [15/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.400425ms GPU, 73.418505ms CPU, 15.05s total GPU, 15.06s total wall, 205x 
Pass: Batch: 73.455930ms GPU, 15.06s total GPU, 15.06s total wall, 205x
Run:  [16/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 21.512439ms GPU, 21.528842ms CPU, 8.05s total GPU, 8.07s total wall, 374x 
Pass: Batch: 21.517449ms GPU, 8.05s total GPU, 8.05s total wall, 374x
Run:  [17/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 165.038395ms GPU, 165.054068ms CPU, 15.02s total GPU, 15.03s total wall, 91x 
Pass: Batch: 164.996200ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [18/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.547493ms GPU, 59.562875ms CPU, 15.01s total GPU, 15.03s total wall, 252x 
Pass: Batch: 59.548750ms GPU, 15.01s total GPU, 15.01s total wall, 252x
Run:  [19/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 370.228950ms GPU, 370.245688ms CPU, 15.18s total GPU, 15.18s total wall, 41x 
Pass: Batch: 370.131063ms GPU, 15.18s total GPU, 15.18s total wall, 41x
Run:  [20/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.723365ms GPU, 90.739013ms CPU, 15.06s total GPU, 15.07s total wall, 166x 
Pass: Batch: 90.745124ms GPU, 15.06s total GPU, 15.06s total wall, 166x
Run:  [21/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 35.978348ms GPU, 35.993662ms CPU, 15.00s total GPU, 15.03s total wall, 417x 
Pass: Batch: 35.916194ms GPU, 14.98s total GPU, 14.98s total wall, 417x
Run:  [22/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 12.061607ms GPU, 12.076959ms CPU, 4.10s total GPU, 4.13s total wall, 340x 
Pass: Batch: 12.058067ms GPU, 4.10s total GPU, 4.10s total wall, 340x
Run:  [23/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 78.325728ms GPU, 78.341402ms CPU, 15.04s total GPU, 15.05s total wall, 192x 
Pass: Batch: 78.321551ms GPU, 15.04s total GPU, 15.04s total wall, 192x
Run:  [24/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.572392ms GPU, 26.587657ms CPU, 14.96s total GPU, 15.00s total wall, 563x 
Pass: Batch: 26.603218ms GPU, 14.98s total GPU, 14.98s total wall, 563x
Run:  [25/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.477880ms GPU, 10.493226ms CPU, 5.03s total GPU, 5.07s total wall, 480x 
Pass: Batch: 10.463001ms GPU, 5.02s total GPU, 5.02s total wall, 480x
Run:  [26/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.796126ms GPU, 4.811079ms CPU, 1.89s total GPU, 1.92s total wall, 394x 
Pass: Batch: 4.793765ms GPU, 1.89s total GPU, 1.89s total wall, 394x
Run:  [27/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.199421ms GPU, 23.214653ms CPU, 10.11s total GPU, 10.15s total wall, 436x 
Pass: Batch: 23.228631ms GPU, 10.13s total GPU, 10.13s total wall, 436x
Run:  [28/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.509679ms GPU, 9.524974ms CPU, 5.69s total GPU, 5.73s total wall, 598x 
Pass: Batch: 9.517393ms GPU, 5.69s total GPU, 5.69s total wall, 598x
Run:  [29/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.581707ms GPU, 8.596739ms CPU, 4.08s total GPU, 4.12s total wall, 476x 
Pass: Batch: 8.575583ms GPU, 4.08s total GPU, 4.08s total wall, 476x
Run:  [30/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.046626ms GPU, 4.061661ms CPU, 1.51s total GPU, 1.53s total wall, 372x 
Pass: Batch: 4.043553ms GPU, 1.50s total GPU, 1.50s total wall, 372x
Run:  [31/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 19.126065ms GPU, 19.141273ms CPU, 10.40s total GPU, 10.45s total wall, 544x 
Pass: Batch: 19.155132ms GPU, 10.42s total GPU, 10.42s total wall, 544x
Run:  [32/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.783027ms GPU, 7.798094ms CPU, 3.04s total GPU, 3.07s total wall, 390x 
Pass: Batch: 7.791046ms GPU, 3.04s total GPU, 3.04s total wall, 390x
Run:  [33/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.662316ms GPU, 106.677955ms CPU, 15.04s total GPU, 15.05s total wall, 141x 
Pass: Batch: 106.409686ms GPU, 15.00s total GPU, 15.00s total wall, 141x
Run:  [34/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.472713ms GPU, 37.488310ms CPU, 14.99s total GPU, 15.02s total wall, 400x 
Pass: Batch: 37.396663ms GPU, 14.96s total GPU, 14.96s total wall, 400x
Run:  [35/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 237.997104ms GPU, 238.013292ms CPU, 15.23s total GPU, 15.24s total wall, 64x 
Pass: Batch: 238.013103ms GPU, 15.23s total GPU, 15.23s total wall, 64x
Run:  [36/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.329384ms GPU, 85.345083ms CPU, 15.02s total GPU, 15.03s total wall, 176x 
Pass: Batch: 85.295391ms GPU, 15.01s total GPU, 15.01s total wall, 176x
Run:  [37/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.413382ms GPU, 45.428908ms CPU, 14.99s total GPU, 15.01s total wall, 330x 
Pass: Batch: 45.387913ms GPU, 14.98s total GPU, 14.98s total wall, 330x
Run:  [38/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.383234ms GPU, 18.398413ms CPU, 7.02s total GPU, 7.05s total wall, 382x 
Pass: Batch: 18.369335ms GPU, 7.02s total GPU, 7.02s total wall, 382x
Run:  [39/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.887377ms GPU, 98.902900ms CPU, 15.03s total GPU, 15.04s total wall, 152x 
Pass: Batch: 98.964255ms GPU, 15.04s total GPU, 15.04s total wall, 152x
Run:  [40/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.366282ms GPU, 39.381705ms CPU, 15.00s total GPU, 15.03s total wall, 381x 
Pass: Batch: 39.351818ms GPU, 14.99s total GPU, 14.99s total wall, 381x
Run:  [41/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.470390ms GPU, 55.486087ms CPU, 15.03s total GPU, 15.05s total wall, 271x 
Pass: Batch: 55.451350ms GPU, 15.03s total GPU, 15.03s total wall, 271x
Run:  [42/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.883273ms GPU, 21.898451ms CPU, 8.10s total GPU, 8.13s total wall, 370x 
Pass: Batch: 21.880181ms GPU, 8.10s total GPU, 8.10s total wall, 370x
Run:  [43/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.620509ms GPU, 128.636604ms CPU, 15.05s total GPU, 15.06s total wall, 117x 
Pass: Batch: 128.637470ms GPU, 15.05s total GPU, 15.05s total wall, 117x
Run:  [44/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.771772ms GPU, 48.787066ms CPU, 15.02s total GPU, 15.04s total wall, 308x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (307 < 308)
Pass: Batch: 48.872448ms GPU, 15.00s total GPU, 15.00s total wall, 307x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Bit-Exact |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-----------|
|        E5 | 16384 |           Native_FP64 | 16384 |    473x |  31.692 ms | 0.23% |  31.678 ms | 0.23% | 517.200K |    473x |  31.561 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |           Native_FP64 | 16384 |    376x |  11.903 ms | 0.10% |  11.889 ms | 0.10% |   1.378M |    376x |  11.891 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |           Native_FP64 | 65536 |    144x | 104.204 ms | 0.02% | 104.189 ms | 0.02% | 629.011K |    144x | 104.185 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |           Native_FP64 | 65536 |    330x |  39.039 ms | 0.02% |  39.023 ms | 0.01% |   1.679M |    330x |  39.018 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |                 uFP64 | 16384 |    278x |  54.034 ms | 0.01% |  54.019 ms | 0.01% | 303.302K |    278x |  53.996 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |                 uFP64 | 16384 |    310x |  19.766 ms | 0.01% |  19.751 ms | 0.01% | 829.528K |    310x |  19.736 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |                 uFP64 | 65536 |    133x | 113.323 ms | 0.25% | 113.306 ms | 0.25% | 578.397K |    133x | 113.359 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |                 uFP64 | 65536 |    360x |  41.666 ms | 0.38% |  41.650 ms | 0.38% |   1.573M |    360x |  41.696 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |            uFP64_pure | 16384 |    280x |  53.510 ms | 0.16% |  53.494 ms | 0.16% | 306.275K |    280x |  53.424 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |            uFP64_pure | 16384 |    352x |  19.380 ms | 0.02% |  19.365 ms | 0.02% | 846.055K |    352x |  19.353 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |            uFP64_pure | 65536 |    134x | 112.431 ms | 0.24% | 112.415 ms | 0.24% | 582.983K |    134x | 112.276 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |            uFP64_pure | 65536 |    363x |  41.355 ms | 0.41% |  41.340 ms | 0.41% |   1.585M |    363x |  41.375 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    350x |  31.580 ms | 0.06% |  31.564 ms | 0.06% | 519.070K |    350x |  31.561 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    446x |  11.907 ms | 0.11% |  11.892 ms | 0.11% |   1.378M |    446x |  11.893 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    205x |  73.419 ms | 0.10% |  73.400 ms | 0.10% | 892.856K |    205x |  73.456 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    374x |  21.529 ms | 0.10% |  21.512 ms | 0.10% |   3.046M |    374x |  21.517 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 165.054 ms | 0.12% | 165.038 ms | 0.12% |  99.274K |     91x | 164.996 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.563 ms | 0.01% |  59.547 ms | 0.01% | 275.142K |    252x |  59.549 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 370.246 ms | 0.04% | 370.229 ms | 0.04% | 177.015K |     41x | 370.131 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.739 ms | 0.11% |  90.723 ms | 0.11% | 722.372K |    166x |  90.745 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |            uFP64_fast | 16384 |    417x |  35.994 ms | 0.22% |  35.978 ms | 0.22% | 455.385K |    417x |  35.916 ms | 16384/16384 |      993.1 |    1.30e+09 |        no |
| Robertson | 16384 |            uFP64_fast | 16384 |    340x |  12.077 ms | 0.02% |  12.062 ms | 0.01% |   1.358M |    340x |  12.058 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 |            uFP64_fast | 65536 |    192x |  78.341 ms | 0.16% |  78.326 ms | 0.16% | 836.711K |    192x |  78.322 ms | 65536/65536 |      993.0 |    1.37e+09 |        no |
| Robertson | 65536 |            uFP64_fast | 65536 |    563x |  26.588 ms | 0.40% |  26.572 ms | 0.40% |   2.466M |    563x |  26.603 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
|        E5 | 16384 |              DF64_48b | 16384 |    480x |  10.493 ms | 0.18% |  10.478 ms | 0.18% |   1.564M |    480x |  10.463 ms |  8435/16384 |      968.0 |    4.33e+12 |        no |
| Robertson | 16384 |              DF64_48b | 16384 |    394x |   4.811 ms | 0.27% |   4.796 ms | 0.27% |   3.416M |    394x |   4.794 ms | 16384/16384 |      516.4 |    1.50e-06 |        no |
|        E5 | 65536 |              DF64_48b | 65536 |    436x |  23.215 ms | 0.17% |  23.199 ms | 0.17% |   2.825M |    436x |  23.229 ms | 33712/65536 |      967.9 |    5.11e+12 |        no |
| Robertson | 65536 |              DF64_48b | 65536 |    598x |   9.525 ms | 0.09% |   9.510 ms | 0.09% |   6.892M |    598x |   9.517 ms | 65536/65536 |      516.4 |    2.41e-06 |        no |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    476x |   8.597 ms | 0.21% |   8.582 ms | 0.21% |   1.909M |    476x |   8.576 ms | 16384/16384 |      967.7 |    5.67e+12 |        no |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    372x |   4.062 ms | 0.05% |   4.047 ms | 0.04% |   4.049M |    372x |   4.044 ms | 16384/16384 |      516.4 |    1.54e-06 |        no |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    544x |  19.141 ms | 0.16% |  19.126 ms | 0.16% |   3.427M |    544x |  19.155 ms | 65536/65536 |      967.5 |    5.67e+12 |        no |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    390x |   7.798 ms | 0.07% |   7.783 ms | 0.07% |   8.420M |    390x |   7.791 ms | 65536/65536 |      516.4 |    1.54e-06 |        no |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    141x | 106.678 ms | 1.71% | 106.662 ms | 1.71% | 153.606K |    141x | 106.410 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    400x |  37.488 ms | 0.20% |  37.473 ms | 0.20% | 437.225K |    400x |  37.397 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 238.013 ms | 0.41% | 237.997 ms | 0.41% | 275.365K |     64x | 238.013 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    176x |  85.345 ms | 0.28% |  85.329 ms | 0.29% | 768.036K |    176x |  85.295 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    330x |  45.429 ms | 0.01% |  45.413 ms | 0.01% | 360.775K |    330x |  45.388 ms | 16384/16384 |      992.9 |    1.05e+09 |        no |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    382x |  18.398 ms | 0.05% |  18.383 ms | 0.05% | 891.247K |    382x |  18.369 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    152x |  98.903 ms | 0.61% |  98.887 ms | 0.61% | 662.734K |    152x |  98.964 ms | 65536/65536 |      992.8 |    1.12e+09 |        no |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    381x |  39.382 ms | 0.40% |  39.366 ms | 0.40% |   1.665M |    381x |  39.352 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    271x |  55.486 ms | 0.02% |  55.470 ms | 0.01% | 295.365K |    271x |  55.451 ms | 16384/16384 |      992.9 |    6.93e+08 |        no |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    370x |  21.898 ms | 0.01% |  21.883 ms | 0.01% | 748.700K |    370x |  21.880 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.637 ms | 0.31% | 128.621 ms | 0.31% | 509.530K |    117x | 128.637 ms | 65536/65536 |      992.8 |    7.65e+08 |        no |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    308x |  48.787 ms | 0.26% |  48.772 ms | 0.26% |   1.344M |    307x |  48.872 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
