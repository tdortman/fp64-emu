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
Pass: Cold: 31.669032ms GPU, 31.682928ms CPU, 14.98s total GPU, 15.02s total wall, 473x 
Pass: Batch: 31.560452ms GPU, 14.93s total GPU, 14.93s total wall, 473x
Run:  [2/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.887881ms GPU, 11.902088ms CPU, 5.09s total GPU, 5.12s total wall, 428x 
Pass: Batch: 11.892429ms GPU, 5.09s total GPU, 5.09s total wall, 428x
Run:  [3/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 104.197967ms GPU, 104.212750ms CPU, 15.00s total GPU, 15.02s total wall, 144x 
Pass: Batch: 104.190820ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [4/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 39.021141ms GPU, 39.036798ms CPU, 12.72s total GPU, 12.75s total wall, 326x 
Pass: Batch: 39.016081ms GPU, 12.72s total GPU, 12.72s total wall, 326x
Run:  [5/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 54.021584ms GPU, 54.036887ms CPU, 15.02s total GPU, 15.04s total wall, 278x 
Pass: Batch: 53.996360ms GPU, 15.01s total GPU, 15.01s total wall, 278x
Run:  [6/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 19.751690ms GPU, 19.767156ms CPU, 7.66s total GPU, 7.69s total wall, 388x 
Pass: Batch: 19.736328ms GPU, 7.66s total GPU, 7.66s total wall, 388x
Run:  [7/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 113.291849ms GPU, 113.307887ms CPU, 15.07s total GPU, 15.08s total wall, 133x 
Pass: Batch: 113.354229ms GPU, 15.08s total GPU, 15.08s total wall, 133x
Run:  [8/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 41.663402ms GPU, 41.678675ms CPU, 15.00s total GPU, 15.03s total wall, 360x 
Pass: Batch: 41.695949ms GPU, 15.01s total GPU, 15.01s total wall, 360x
Run:  [9/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_pure]
Pass: Cold: 53.560681ms GPU, 53.575980ms CPU, 15.00s total GPU, 15.02s total wall, 280x 
Pass: Batch: 53.424144ms GPU, 14.96s total GPU, 14.96s total wall, 280x
Run:  [10/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_pure]
Pass: Cold: 19.366815ms GPU, 19.381835ms CPU, 6.89s total GPU, 6.92s total wall, 356x 
Pass: Batch: 19.354158ms GPU, 6.89s total GPU, 6.89s total wall, 356x
Run:  [11/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_pure]
Pass: Cold: 112.399619ms GPU, 112.415380ms CPU, 15.06s total GPU, 15.07s total wall, 134x 
Pass: Batch: 112.221988ms GPU, 15.04s total GPU, 15.04s total wall, 134x
Run:  [12/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_pure]
Pass: Cold: 41.359772ms GPU, 41.375078ms CPU, 15.01s total GPU, 15.04s total wall, 363x 
Pass: Batch: 41.354872ms GPU, 15.01s total GPU, 15.01s total wall, 363x
Run:  [13/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.565086ms GPU, 31.580181ms CPU, 14.20s total GPU, 14.24s total wall, 450x 
Pass: Batch: 31.562190ms GPU, 14.20s total GPU, 14.20s total wall, 450x
Run:  [14/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.894546ms GPU, 11.909796ms CPU, 4.62s total GPU, 4.65s total wall, 388x 
Pass: Batch: 11.893686ms GPU, 4.61s total GPU, 4.61s total wall, 388x
Run:  [15/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.426490ms GPU, 73.444937ms CPU, 15.05s total GPU, 15.07s total wall, 205x 
Pass: Batch: 73.473246ms GPU, 15.06s total GPU, 15.06s total wall, 205x
Run:  [16/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 21.513647ms GPU, 21.530110ms CPU, 9.47s total GPU, 9.50s total wall, 440x 
Pass: Batch: 21.527709ms GPU, 9.47s total GPU, 9.47s total wall, 440x
Run:  [17/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 165.156560ms GPU, 165.172393ms CPU, 15.03s total GPU, 15.04s total wall, 91x 
Pass: Batch: 164.995792ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [18/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.553064ms GPU, 59.568446ms CPU, 15.01s total GPU, 15.03s total wall, 252x 
Pass: Batch: 59.552396ms GPU, 15.01s total GPU, 15.01s total wall, 252x
Run:  [19/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 370.107516ms GPU, 370.124359ms CPU, 15.17s total GPU, 15.18s total wall, 41x 
Pass: Batch: 370.183568ms GPU, 15.18s total GPU, 15.18s total wall, 41x
Run:  [20/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.759168ms GPU, 90.774646ms CPU, 15.07s total GPU, 15.08s total wall, 166x 
Pass: Batch: 90.738124ms GPU, 15.06s total GPU, 15.06s total wall, 166x
Run:  [21/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 36.069485ms GPU, 36.084703ms CPU, 14.50s total GPU, 14.53s total wall, 402x 
Pass: Batch: 35.918713ms GPU, 14.44s total GPU, 14.44s total wall, 402x
Run:  [22/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 12.064328ms GPU, 12.079556ms CPU, 4.08s total GPU, 4.10s total wall, 338x 
Pass: Batch: 12.061172ms GPU, 4.08s total GPU, 4.08s total wall, 338x
Run:  [23/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 78.309744ms GPU, 78.325377ms CPU, 15.04s total GPU, 15.05s total wall, 192x 
Pass: Batch: 78.279273ms GPU, 15.03s total GPU, 15.03s total wall, 192x
Run:  [24/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.592634ms GPU, 26.607768ms CPU, 14.97s total GPU, 15.01s total wall, 563x 
Pass: Batch: 26.594586ms GPU, 14.97s total GPU, 14.97s total wall, 563x
Run:  [25/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.482835ms GPU, 10.497892ms CPU, 5.12s total GPU, 5.15s total wall, 488x 
Pass: Batch: 10.466167ms GPU, 5.11s total GPU, 5.11s total wall, 488x
Run:  [26/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.793441ms GPU, 4.808330ms CPU, 2.01s total GPU, 2.05s total wall, 420x 
Pass: Batch: 4.794712ms GPU, 2.01s total GPU, 2.01s total wall, 420x
Run:  [27/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.214321ms GPU, 23.229388ms CPU, 11.14s total GPU, 11.18s total wall, 480x 
Pass: Batch: 23.245326ms GPU, 11.16s total GPU, 11.16s total wall, 480x
Run:  [28/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.514644ms GPU, 9.529757ms CPU, 3.43s total GPU, 3.45s total wall, 360x 
Pass: Batch: 9.521675ms GPU, 3.43s total GPU, 3.43s total wall, 360x
Run:  [29/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.591184ms GPU, 8.606174ms CPU, 3.04s total GPU, 3.07s total wall, 354x 
Pass: Batch: 8.579364ms GPU, 3.04s total GPU, 3.04s total wall, 354x
Run:  [30/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.047433ms GPU, 4.062330ms CPU, 1.86s total GPU, 1.90s total wall, 460x 
Pass: Batch: 4.044382ms GPU, 1.86s total GPU, 1.86s total wall, 460x
Run:  [31/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 19.145364ms GPU, 19.160535ms CPU, 8.39s total GPU, 8.42s total wall, 438x 
Pass: Batch: 19.166732ms GPU, 8.40s total GPU, 8.40s total wall, 438x
Run:  [32/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.786786ms GPU, 7.801809ms CPU, 2.69s total GPU, 2.72s total wall, 346x 
Pass: Batch: 7.794096ms GPU, 2.70s total GPU, 2.70s total wall, 346x
Run:  [33/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.644916ms GPU, 106.660348ms CPU, 15.04s total GPU, 15.05s total wall, 141x 
Pass: Batch: 106.561933ms GPU, 15.03s total GPU, 15.03s total wall, 141x
Run:  [34/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.477714ms GPU, 37.493039ms CPU, 14.99s total GPU, 15.02s total wall, 400x 
Pass: Batch: 37.399802ms GPU, 14.96s total GPU, 14.96s total wall, 400x
Run:  [35/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 237.739313ms GPU, 237.755358ms CPU, 15.22s total GPU, 15.22s total wall, 64x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (63 < 64)
Pass: Batch: 238.163470ms GPU, 15.00s total GPU, 15.00s total wall, 63x
Run:  [36/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.317126ms GPU, 85.332731ms CPU, 15.02s total GPU, 15.03s total wall, 176x 
Pass: Batch: 85.346726ms GPU, 15.02s total GPU, 15.02s total wall, 176x
Run:  [37/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.418250ms GPU, 45.433689ms CPU, 14.99s total GPU, 15.01s total wall, 330x 
Pass: Batch: 45.390909ms GPU, 14.98s total GPU, 14.98s total wall, 330x
Run:  [38/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.393610ms GPU, 18.408762ms CPU, 6.95s total GPU, 6.98s total wall, 378x 
Pass: Batch: 18.370660ms GPU, 6.94s total GPU, 6.94s total wall, 378x
Run:  [39/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.829844ms GPU, 98.845520ms CPU, 15.02s total GPU, 15.03s total wall, 152x 
Pass: Batch: 98.967812ms GPU, 15.04s total GPU, 15.04s total wall, 152x
Run:  [40/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.349068ms GPU, 39.364407ms CPU, 14.99s total GPU, 15.02s total wall, 381x 
Pass: Batch: 39.383770ms GPU, 15.01s total GPU, 15.01s total wall, 381x
Run:  [41/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.477822ms GPU, 55.493112ms CPU, 15.03s total GPU, 15.06s total wall, 271x 
Pass: Batch: 55.453637ms GPU, 15.03s total GPU, 15.03s total wall, 271x
Run:  [42/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.885701ms GPU, 21.900754ms CPU, 8.49s total GPU, 8.52s total wall, 388x 
Pass: Batch: 21.880035ms GPU, 8.49s total GPU, 8.49s total wall, 388x
Run:  [43/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.600196ms GPU, 128.615787ms CPU, 15.05s total GPU, 15.05s total wall, 117x 
Pass: Batch: 128.640958ms GPU, 15.05s total GPU, 15.05s total wall, 117x
Run:  [44/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.899796ms GPU, 48.915278ms CPU, 15.01s total GPU, 15.04s total wall, 307x 
Pass: Batch: 48.876080ms GPU, 15.00s total GPU, 15.01s total wall, 307x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |           Native_FP64 | 16384 |    473x |  31.683 ms | 0.24% |  31.669 ms | 0.24% | 517.351K |    473x |  31.560 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    428x |  11.902 ms | 0.12% |  11.888 ms | 0.12% |   1.378M |    428x |  11.892 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    144x | 104.213 ms | 0.01% | 104.198 ms | 0.01% | 628.957K |    144x | 104.191 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    326x |  39.037 ms | 0.01% |  39.021 ms | 0.01% |   1.679M |    326x |  39.016 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |                 uFP64 | 16384 |    278x |  54.037 ms | 0.01% |  54.022 ms | 0.01% | 303.286K |    278x |  53.996 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |                 uFP64 | 16384 |    388x |  19.767 ms | 0.01% |  19.752 ms | 0.01% | 829.499K |    388x |  19.736 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |                 uFP64 | 65536 |    133x | 113.308 ms | 0.25% | 113.292 ms | 0.25% | 578.471K |    133x | 113.354 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |                 uFP64 | 65536 |    360x |  41.679 ms | 0.39% |  41.663 ms | 0.39% |   1.573M |    360x |  41.696 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |            uFP64_pure | 16384 |    280x |  53.576 ms | 0.21% |  53.561 ms | 0.21% | 305.896K |    280x |  53.424 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |            uFP64_pure | 16384 |    356x |  19.382 ms | 0.02% |  19.367 ms | 0.02% | 845.983K |    356x |  19.354 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |            uFP64_pure | 65536 |    134x | 112.415 ms | 0.25% | 112.400 ms | 0.25% | 583.062K |    134x | 112.222 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |            uFP64_pure | 65536 |    363x |  41.375 ms | 0.40% |  41.360 ms | 0.40% |   1.585M |    363x |  41.355 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    450x |  31.580 ms | 0.08% |  31.565 ms | 0.08% | 519.055K |    450x |  31.562 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    388x |  11.910 ms | 0.12% |  11.895 ms | 0.12% |   1.377M |    388x |  11.894 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    205x |  73.445 ms | 0.09% |  73.426 ms | 0.09% | 892.539K |    205x |  73.473 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  66.8% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    440x |  21.530 ms | 0.09% |  21.514 ms | 0.09% |   3.046M |    440x |  21.528 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 165.172 ms | 0.20% | 165.157 ms | 0.20% |  99.203K |     91x | 164.996 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.568 ms | 0.01% |  59.553 ms | 0.01% | 275.116K |    252x |  59.552 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 370.124 ms | 0.07% | 370.108 ms | 0.07% | 177.073K |     41x | 370.184 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.775 ms | 0.13% |  90.759 ms | 0.13% | 722.087K |    166x |  90.738 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    402x |  36.085 ms | 0.13% |  36.069 ms | 0.13% | 454.234K |    402x |  35.919 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    338x |  12.080 ms | 0.01% |  12.064 ms | 0.01% |   1.358M |    338x |  12.061 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    192x |  78.325 ms | 0.16% |  78.310 ms | 0.16% | 836.882K |    192x |  78.279 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    563x |  26.608 ms | 0.45% |  26.593 ms | 0.45% |   2.464M |    563x |  26.595 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    488x |  10.498 ms | 0.18% |  10.483 ms | 0.18% |   1.563M |    488x |  10.466 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    420x |   4.808 ms | 0.28% |   4.793 ms | 0.28% |   3.418M |    420x |   4.795 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    480x |  23.229 ms | 0.18% |  23.214 ms | 0.18% |   2.823M |    480x |  23.245 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    360x |   9.530 ms | 0.10% |   9.515 ms | 0.10% |   6.888M |    360x |   9.522 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    354x |   8.606 ms | 0.28% |   8.591 ms | 0.28% |   1.907M |    354x |   8.579 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    460x |   4.062 ms | 0.05% |   4.047 ms | 0.04% |   4.048M |    460x |   4.044 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    438x |  19.161 ms | 0.16% |  19.145 ms | 0.16% |   3.423M |    438x |  19.167 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    346x |   7.802 ms | 0.08% |   7.787 ms | 0.08% |   8.416M |    346x |   7.794 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    141x | 106.660 ms | 1.65% | 106.645 ms | 1.65% | 153.631K |    141x | 106.562 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    400x |  37.493 ms | 0.20% |  37.478 ms | 0.20% | 437.166K |    400x |  37.400 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 237.755 ms | 0.37% | 237.739 ms | 0.37% | 275.663K |     63x | 238.163 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    176x |  85.333 ms | 0.31% |  85.317 ms | 0.31% | 768.146K |    176x |  85.347 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    330x |  45.434 ms | 0.01% |  45.418 ms | 0.01% | 360.736K |    330x |  45.391 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    378x |  18.409 ms | 0.14% |  18.394 ms | 0.14% | 890.744K |    378x |  18.371 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    152x |  98.846 ms | 0.59% |  98.830 ms | 0.59% | 663.120K |    152x |  98.968 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    381x |  39.364 ms | 0.33% |  39.349 ms | 0.33% |   1.666M |    381x |  39.384 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    271x |  55.493 ms | 0.03% |  55.478 ms | 0.03% | 295.325K |    271x |  55.454 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    388x |  21.901 ms | 0.01% |  21.886 ms | 0.01% | 748.617K |    388x |  21.880 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.616 ms | 0.26% | 128.600 ms | 0.26% | 509.610K |    117x | 128.641 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    307x |  48.915 ms | 0.29% |  48.900 ms | 0.29% |   1.340M |    307x |  48.876 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
