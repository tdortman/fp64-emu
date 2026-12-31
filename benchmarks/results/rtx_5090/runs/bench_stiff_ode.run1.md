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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 31.342598ms GPU, 31.356633ms CPU, 11.10s total GPU, 11.12s total wall, 354x 
Pass: Batch: 31.335987ms GPU, 11.09s total GPU, 11.09s total wall, 354x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.802226ms GPU, 11.815940ms CPU, 4.79s total GPU, 4.82s total wall, 406x 
Pass: Batch: 11.806107ms GPU, 4.79s total GPU, 4.79s total wall, 406x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 103.425511ms GPU, 103.439870ms CPU, 15.00s total GPU, 15.01s total wall, 145x 
Pass: Batch: 103.454980ms GPU, 15.00s total GPU, 15.00s total wall, 145x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 38.876752ms GPU, 38.892548ms CPU, 13.45s total GPU, 13.48s total wall, 346x 
Pass: Batch: 38.871305ms GPU, 13.45s total GPU, 13.45s total wall, 346x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 53.283157ms GPU, 53.297996ms CPU, 15.03s total GPU, 15.05s total wall, 282x 
Pass: Batch: 53.250204ms GPU, 15.02s total GPU, 15.02s total wall, 282x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 19.220824ms GPU, 19.236238ms CPU, 6.57s total GPU, 6.60s total wall, 342x 
Pass: Batch: 19.205675ms GPU, 6.57s total GPU, 6.57s total wall, 342x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 111.516464ms GPU, 111.532153ms CPU, 15.05s total GPU, 15.06s total wall, 135x 
Pass: Batch: 111.532811ms GPU, 15.06s total GPU, 15.06s total wall, 135x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 41.165185ms GPU, 41.180105ms CPU, 14.98s total GPU, 15.01s total wall, 364x 
Pass: Batch: 41.214021ms GPU, 15.00s total GPU, 15.00s total wall, 364x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 53.590418ms GPU, 53.605621ms CPU, 15.01s total GPU, 15.03s total wall, 280x 
Pass: Batch: 53.562396ms GPU, 15.00s total GPU, 15.00s total wall, 280x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 19.999382ms GPU, 20.014383ms CPU, 8.60s total GPU, 8.63s total wall, 430x 
Pass: Batch: 19.983133ms GPU, 8.59s total GPU, 8.59s total wall, 430x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 112.698215ms GPU, 112.713467ms CPU, 15.10s total GPU, 15.11s total wall, 134x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (133 < 134)
Pass: Batch: 112.808116ms GPU, 15.00s total GPU, 15.00s total wall, 133x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 41.909125ms GPU, 41.924165ms CPU, 15.00s total GPU, 15.03s total wall, 358x 
Pass: Batch: 41.956204ms GPU, 15.02s total GPU, 15.02s total wall, 358x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.550049ms GPU, 31.565109ms CPU, 14.89s total GPU, 14.93s total wall, 472x 
Pass: Batch: 31.550608ms GPU, 14.89s total GPU, 14.89s total wall, 472x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.890386ms GPU, 11.905071ms CPU, 5.09s total GPU, 5.12s total wall, 428x 
Pass: Batch: 11.887943ms GPU, 5.09s total GPU, 5.09s total wall, 428x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.056758ms GPU, 73.075375ms CPU, 15.05s total GPU, 15.07s total wall, 206x 
Pass: Batch: 73.141759ms GPU, 15.07s total GPU, 15.07s total wall, 206x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 39.935776ms GPU, 39.952570ms CPU, 14.98s total GPU, 15.00s total wall, 375x 
Pass: Batch: 39.937660ms GPU, 14.98s total GPU, 14.98s total wall, 375x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 164.939291ms GPU, 164.955453ms CPU, 15.01s total GPU, 15.02s total wall, 91x 
Pass: Batch: 164.933628ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.533814ms GPU, 59.548994ms CPU, 15.00s total GPU, 15.02s total wall, 252x 
Pass: Batch: 59.527633ms GPU, 15.00s total GPU, 15.00s total wall, 252x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 368.687328ms GPU, 368.704350ms CPU, 15.12s total GPU, 15.12s total wall, 41x 
Pass: Batch: 369.127569ms GPU, 15.13s total GPU, 15.13s total wall, 41x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.406443ms GPU, 90.421784ms CPU, 15.01s total GPU, 15.02s total wall, 166x 
Pass: Batch: 90.386285ms GPU, 15.00s total GPU, 15.00s total wall, 166x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 271.513362ms GPU, 271.529783ms CPU, 15.20s total GPU, 15.21s total wall, 56x 
Pass: Batch: 271.312702ms GPU, 15.19s total GPU, 15.19s total wall, 56x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 92.935155ms GPU, 92.950414ms CPU, 15.06s total GPU, 15.07s total wall, 162x 
Pass: Batch: 92.847449ms GPU, 15.04s total GPU, 15.04s total wall, 162x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 530.865611ms GPU, 530.882720ms CPU, 15.40s total GPU, 15.40s total wall, 29x 
Pass: Batch: 531.461640ms GPU, 15.41s total GPU, 15.41s total wall, 29x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 184.137367ms GPU, 184.153272ms CPU, 15.10s total GPU, 15.11s total wall, 82x 
Pass: Batch: 184.013119ms GPU, 15.09s total GPU, 15.09s total wall, 82x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 36.479709ms GPU, 36.494747ms CPU, 12.69s total GPU, 12.72s total wall, 348x 
Pass: Batch: 36.475272ms GPU, 12.69s total GPU, 12.69s total wall, 348x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 12.127668ms GPU, 12.142390ms CPU, 4.61s total GPU, 4.64s total wall, 380x 
Pass: Batch: 12.125238ms GPU, 4.61s total GPU, 4.61s total wall, 380x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 78.543850ms GPU, 78.559415ms CPU, 15.00s total GPU, 15.02s total wall, 191x 
Pass: Batch: 78.654590ms GPU, 15.02s total GPU, 15.02s total wall, 191x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.632358ms GPU, 26.647292ms CPU, 14.97s total GPU, 15.01s total wall, 562x 
Pass: Batch: 26.671647ms GPU, 14.99s total GPU, 14.99s total wall, 562x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.471448ms GPU, 10.486109ms CPU, 5.38s total GPU, 5.42s total wall, 514x 
Pass: Batch: 10.454921ms GPU, 5.37s total GPU, 5.37s total wall, 514x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.790296ms GPU, 4.804927ms CPU, 2.23s total GPU, 2.27s total wall, 466x 
Pass: Batch: 4.790114ms GPU, 2.23s total GPU, 2.23s total wall, 466x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.026592ms GPU, 23.041495ms CPU, 14.97s total GPU, 15.02s total wall, 650x 
Pass: Batch: 23.076466ms GPU, 15.00s total GPU, 15.00s total wall, 650x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.458700ms GPU, 9.473659ms CPU, 3.93s total GPU, 3.97s total wall, 416x 
Pass: Batch: 9.464918ms GPU, 3.94s total GPU, 3.94s total wall, 416x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.576909ms GPU, 8.591705ms CPU, 2.69s total GPU, 2.72s total wall, 314x 
Pass: Batch: 8.570949ms GPU, 2.69s total GPU, 2.69s total wall, 314x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.045888ms GPU, 4.060908ms CPU, 1.36s total GPU, 1.39s total wall, 336x 
Pass: Batch: 4.042341ms GPU, 1.36s total GPU, 1.36s total wall, 336x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 18.950804ms GPU, 18.965690ms CPU, 7.62s total GPU, 7.65s total wall, 402x 
Pass: Batch: 18.967453ms GPU, 7.62s total GPU, 7.62s total wall, 402x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.741292ms GPU, 7.756299ms CPU, 3.22s total GPU, 3.25s total wall, 416x 
Pass: Batch: 7.748084ms GPU, 3.22s total GPU, 3.22s total wall, 416x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.234267ms GPU, 106.249707ms CPU, 15.09s total GPU, 15.10s total wall, 142x 
Pass: Batch: 106.244025ms GPU, 15.09s total GPU, 15.09s total wall, 142x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.428096ms GPU, 37.442922ms CPU, 14.75s total GPU, 14.78s total wall, 394x 
Pass: Batch: 37.387528ms GPU, 14.73s total GPU, 14.73s total wall, 394x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 237.053505ms GPU, 237.069438ms CPU, 15.17s total GPU, 15.18s total wall, 64x 
Pass: Batch: 236.861830ms GPU, 15.16s total GPU, 15.16s total wall, 64x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.080996ms GPU, 85.096277ms CPU, 15.06s total GPU, 15.07s total wall, 177x 
Pass: Batch: 84.949024ms GPU, 15.04s total GPU, 15.04s total wall, 177x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.462318ms GPU, 45.477262ms CPU, 15.00s total GPU, 15.03s total wall, 330x 
Pass: Batch: 45.395290ms GPU, 14.98s total GPU, 14.98s total wall, 330x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.321540ms GPU, 18.336403ms CPU, 5.79s total GPU, 5.81s total wall, 316x 
Pass: Batch: 18.309480ms GPU, 5.79s total GPU, 5.79s total wall, 316x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.335202ms GPU, 98.350524ms CPU, 15.05s total GPU, 15.06s total wall, 153x 
Pass: Batch: 98.404897ms GPU, 15.06s total GPU, 15.06s total wall, 153x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.286428ms GPU, 39.301415ms CPU, 15.01s total GPU, 15.04s total wall, 382x 
Pass: Batch: 39.290929ms GPU, 15.01s total GPU, 15.01s total wall, 382x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.512500ms GPU, 55.527681ms CPU, 14.99s total GPU, 15.01s total wall, 270x 
Pass: Batch: 55.479880ms GPU, 14.98s total GPU, 14.98s total wall, 270x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.846155ms GPU, 21.860248ms CPU, 7.03s total GPU, 7.06s total wall, 322x 
Pass: Batch: 21.791471ms GPU, 7.02s total GPU, 7.02s total wall, 322x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.221122ms GPU, 128.235649ms CPU, 15.00s total GPU, 15.01s total wall, 117x 
Pass: Batch: 128.315714ms GPU, 15.01s total GPU, 15.01s total wall, 117x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.580903ms GPU, 48.595254ms CPU, 15.01s total GPU, 15.03s total wall, 309x 
Pass: Batch: 48.600842ms GPU, 15.02s total GPU, 15.02s total wall, 309x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |           Native_FP64 | 16384 |    354x |  31.357 ms | 0.06% |  31.343 ms | 0.06% | 522.739K |    354x |  31.336 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    406x |  11.816 ms | 0.12% |  11.802 ms | 0.12% |   1.388M |    406x |  11.806 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    145x | 103.440 ms | 0.01% | 103.426 ms | 0.01% | 633.654K |    145x | 103.455 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    346x |  38.893 ms | 0.02% |  38.877 ms | 0.01% |   1.686M |    346x |  38.871 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |                 uFP64 | 16384 |    282x |  53.298 ms | 0.01% |  53.283 ms | 0.01% | 307.489K |    282x |  53.250 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    342x |  19.236 ms | 0.01% |  19.221 ms | 0.01% | 852.409K |    342x |  19.206 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    135x | 111.532 ms | 0.25% | 111.516 ms | 0.25% | 587.680K |    135x | 111.533 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    364x |  41.180 ms | 0.41% |  41.165 ms | 0.41% |   1.592M |    364x |  41.214 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    280x |  53.606 ms | 0.01% |  53.590 ms | 0.01% | 305.726K |    280x |  53.562 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    430x |  20.014 ms | 0.01% |  19.999 ms | 0.01% | 819.225K |    430x |  19.983 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    134x | 112.713 ms | 0.21% | 112.698 ms | 0.21% | 581.518K |    133x | 112.808 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    358x |  41.924 ms | 0.39% |  41.909 ms | 0.39% |   1.564M |    358x |  41.956 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    472x |  31.565 ms | 0.04% |  31.550 ms | 0.04% | 519.302K |    472x |  31.551 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    428x |  11.905 ms | 0.13% |  11.890 ms | 0.13% |   1.378M |    428x |  11.888 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    206x |  73.075 ms | 0.05% |  73.057 ms | 0.05% | 897.056K |    206x |  73.142 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  66.8% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    375x |  39.953 ms | 0.40% |  39.936 ms | 0.40% |   1.641M |    375x |  39.938 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 164.955 ms | 0.01% | 164.939 ms | 0.01% |  99.334K |     91x | 164.934 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.549 ms | 0.01% |  59.534 ms | 0.00% | 275.205K |    252x |  59.528 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 368.704 ms | 0.11% | 368.687 ms | 0.11% | 177.755K |     41x | 369.128 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.422 ms | 0.28% |  90.406 ms | 0.28% | 724.904K |    166x |  90.386 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     56x | 271.530 ms | 0.56% | 271.513 ms | 0.56% |  60.343K |     56x | 271.313 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    162x |  92.950 ms | 0.05% |  92.935 ms | 0.05% | 176.295K |    162x |  92.847 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     29x | 530.883 ms | 2.87% | 530.866 ms | 2.87% | 123.451K |     29x | 531.462 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     82x | 184.153 ms | 0.33% | 184.137 ms | 0.33% | 355.908K |     82x | 184.013 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    348x |  36.495 ms | 0.01% |  36.480 ms | 0.01% | 449.126K |    348x |  36.475 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    380x |  12.142 ms | 0.01% |  12.128 ms | 0.01% |   1.351M |    380x |  12.125 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    191x |  78.559 ms | 0.17% |  78.544 ms | 0.17% | 834.387K |    191x |  78.655 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    562x |  26.647 ms | 0.41% |  26.632 ms | 0.41% |   2.461M |    562x |  26.672 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    514x |  10.486 ms | 0.18% |  10.471 ms | 0.18% |   1.565M |    514x |  10.455 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    466x |   4.805 ms | 0.29% |   4.790 ms | 0.30% |   3.420M |    466x |   4.790 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    650x |  23.041 ms | 0.29% |  23.027 ms | 0.29% |   2.846M |    650x |  23.076 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    416x |   9.474 ms | 0.13% |   9.459 ms | 0.13% |   6.929M |    416x |   9.465 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    314x |   8.592 ms | 0.19% |   8.577 ms | 0.19% |   1.910M |    314x |   8.571 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    336x |   4.061 ms | 0.04% |   4.046 ms | 0.03% |   4.050M |    336x |   4.042 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    402x |  18.966 ms | 0.34% |  18.951 ms | 0.34% |   3.458M |    402x |  18.967 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    416x |   7.756 ms | 0.12% |   7.741 ms | 0.12% |   8.466M |    416x |   7.748 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    142x | 106.250 ms | 0.47% | 106.234 ms | 0.47% | 154.225K |    142x | 106.244 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    394x |  37.443 ms | 0.01% |  37.428 ms | 0.01% | 437.746K |    394x |  37.388 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 237.069 ms | 0.37% | 237.054 ms | 0.37% | 276.461K |     64x | 236.862 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    177x |  85.096 ms | 0.28% |  85.081 ms | 0.28% | 770.278K |    177x |  84.949 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    330x |  45.477 ms | 0.16% |  45.462 ms | 0.16% | 360.386K |    330x |  45.395 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    316x |  18.336 ms | 0.01% |  18.322 ms | 0.01% | 894.248K |    316x |  18.309 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    153x |  98.351 ms | 0.41% |  98.335 ms | 0.41% | 666.455K |    153x |  98.405 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    382x |  39.301 ms | 0.40% |  39.286 ms | 0.40% |   1.668M |    382x |  39.291 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    270x |  55.528 ms | 0.01% |  55.513 ms | 0.01% | 295.141K |    270x |  55.480 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    322x |  21.860 ms | 0.02% |  21.846 ms | 0.02% | 749.972K |    322x |  21.791 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.236 ms | 0.39% | 128.221 ms | 0.39% | 511.117K |    117x | 128.316 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    309x |  48.595 ms | 0.32% |  48.581 ms | 0.32% |   1.349M |    309x |  48.601 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
