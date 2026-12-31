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
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.270004ms GPU, 0.279563ms CPU, 0.16s total GPU, 0.21s total wall, 596x 
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.076351ms GPU, 1.085907ms CPU, 1.30s total GPU, 1.37s total wall, 1210x 
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 6.360587ms GPU, 6.370673ms CPU, 6.54s total GPU, 6.59s total wall, 1028x 
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.270658ms GPU, 0.279982ms CPU, 0.15s total GPU, 0.19s total wall, 550x 
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.073981ms GPU, 1.083796ms CPU, 0.96s total GPU, 1.01s total wall, 894x 
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 6.383951ms GPU, 6.394252ms CPU, 6.75s total GPU, 6.81s total wall, 1058x 
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.269996ms GPU, 0.279300ms CPU, 0.18s total GPU, 0.23s total wall, 652x 
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.083808ms GPU, 1.093099ms CPU, 0.90s total GPU, 0.94s total wall, 826x 
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 6.371435ms GPU, 6.380766ms CPU, 7.07s total GPU, 7.13s total wall, 1110x 
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.466148ms GPU, 37.475426ms CPU, 14.99s total GPU, 15.01s total wall, 400x 
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 39.061430ms GPU, 39.070976ms CPU, 15.00s total GPU, 15.02s total wall, 384x 
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.248274ms GPU, 0.258040ms CPU, 0.14s total GPU, 0.19s total wall, 574x 
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.029263ms GPU, 1.039164ms CPU, 0.95s total GPU, 1.00s total wall, 924x 
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 6.145164ms GPU, 6.155152ms CPU, 5.92s total GPU, 5.97s total wall, 964x 
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.248071ms GPU, 0.257931ms CPU, 0.15s total GPU, 0.19s total wall, 588x 
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.030991ms GPU, 1.040734ms CPU, 1.01s total GPU, 1.07s total wall, 982x 
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 6.156062ms GPU, 6.166076ms CPU, 5.93s total GPU, 5.99s total wall, 964x 
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.249105ms GPU, 0.258858ms CPU, 0.17s total GPU, 0.22s total wall, 674x 
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.035681ms GPU, 1.044647ms CPU, 0.90s total GPU, 0.95s total wall, 872x 
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 6.133167ms GPU, 6.142851ms CPU, 5.26s total GPU, 5.31s total wall, 858x 
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 31.973186ms GPU, 31.982406ms CPU, 15.00s total GPU, 15.02s total wall, 469x 
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.295716ms GPU, 33.304883ms CPU, 14.98s total GPU, 15.01s total wall, 450x 
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.899801ms GPU, 0.923274ms CPU, 0.48s total GPU, 0.52s total wall, 538x 
Pass: Batch: 0.920790ms GPU, 0.51s total GPU, 0.51s total wall, 557x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.816156ms GPU, 6.839634ms CPU, 2.51s total GPU, 2.53s total wall, 368x 
Pass: Batch: 6.847467ms GPU, 2.52s total GPU, 2.52s total wall, 368x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 54.476035ms GPU, 54.500666ms CPU, 15.04s total GPU, 15.05s total wall, 276x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (275 < 276)
Pass: Batch: 54.565141ms GPU, 15.01s total GPU, 15.01s total wall, 275x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.897932ms GPU, 0.922165ms CPU, 0.45s total GPU, 0.49s total wall, 504x 
Pass: Batch: 0.922241ms GPU, 0.51s total GPU, 0.51s total wall, 556x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.819230ms GPU, 6.844214ms CPU, 2.44s total GPU, 2.47s total wall, 358x 
Pass: Batch: 6.852941ms GPU, 2.45s total GPU, 2.45s total wall, 358x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 54.446681ms GPU, 54.471437ms CPU, 15.03s total GPU, 15.05s total wall, 276x 
Pass: Batch: 54.505717ms GPU, 15.04s total GPU, 15.04s total wall, 276x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.898474ms GPU, 0.922433ms CPU, 0.50s total GPU, 0.55s total wall, 560x 
Pass: Batch: 0.921204ms GPU, 0.52s total GPU, 0.52s total wall, 560x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.809614ms GPU, 6.834106ms CPU, 2.38s total GPU, 2.41s total wall, 350x 
Pass: Batch: 6.846094ms GPU, 2.40s total GPU, 2.40s total wall, 350x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 54.375846ms GPU, 54.400353ms CPU, 15.01s total GPU, 15.03s total wall, 276x 
Pass: Batch: 54.464180ms GPU, 15.03s total GPU, 15.03s total wall, 276x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.036368ms GPU, 4.060252ms CPU, 1.49s total GPU, 1.52s total wall, 370x 
Pass: Batch: 4.018866ms GPU, 1.49s total GPU, 1.49s total wall, 370x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.422963ms GPU, 4.446679ms CPU, 1.54s total GPU, 1.57s total wall, 348x 
Pass: Batch: 4.406538ms GPU, 1.53s total GPU, 1.53s total wall, 348x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.643750ms GPU, 1.664244ms CPU, 0.79s total GPU, 0.82s total wall, 480x 
Pass: Batch: 1.637622ms GPU, 0.79s total GPU, 0.79s total wall, 480x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.842342ms GPU, 11.863296ms CPU, 3.79s total GPU, 3.81s total wall, 320x 
Pass: Batch: 11.840667ms GPU, 3.79s total GPU, 3.79s total wall, 320x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 93.286611ms GPU, 93.308185ms CPU, 15.02s total GPU, 15.03s total wall, 161x 
Pass: Batch: 93.328736ms GPU, 15.03s total GPU, 15.03s total wall, 161x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.644033ms GPU, 1.664308ms CPU, 0.85s total GPU, 0.89s total wall, 516x 
Pass: Batch: 1.638528ms GPU, 0.85s total GPU, 0.85s total wall, 516x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.848032ms GPU, 11.868799ms CPU, 3.79s total GPU, 3.81s total wall, 320x 
Pass: Batch: 11.848897ms GPU, 3.79s total GPU, 3.79s total wall, 320x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 93.340947ms GPU, 93.362496ms CPU, 15.03s total GPU, 15.04s total wall, 161x 
Pass: Batch: 93.377168ms GPU, 15.03s total GPU, 15.03s total wall, 161x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.642560ms GPU, 1.663156ms CPU, 0.77s total GPU, 0.81s total wall, 470x 
Pass: Batch: 1.636878ms GPU, 0.77s total GPU, 0.77s total wall, 470x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.836147ms GPU, 11.856916ms CPU, 3.79s total GPU, 3.81s total wall, 320x 
Pass: Batch: 11.832695ms GPU, 3.79s total GPU, 3.79s total wall, 320x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 92.965252ms GPU, 92.986914ms CPU, 15.06s total GPU, 15.07s total wall, 162x 
Pass: Batch: 93.065984ms GPU, 15.08s total GPU, 15.08s total wall, 162x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.492463ms GPU, 8.513323ms CPU, 3.02s total GPU, 3.05s total wall, 356x 
Pass: Batch: 8.477403ms GPU, 3.02s total GPU, 3.02s total wall, 356x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 9.312084ms GPU, 9.332940ms CPU, 2.96s total GPU, 2.98s total wall, 318x 
Pass: Batch: 9.297738ms GPU, 2.96s total GPU, 2.96s total wall, 318x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.286393ms GPU, 1.301865ms CPU, 0.28s total GPU, 0.29s total wall, 214x 
Pass: Batch: 1.284324ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.136576ms GPU, 9.152333ms CPU, 2.92s total GPU, 2.94s total wall, 320x 
Pass: Batch: 9.135180ms GPU, 2.92s total GPU, 2.92s total wall, 320x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.809397ms GPU, 70.825475ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.809267ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.285787ms GPU, 1.301462ms CPU, 0.39s total GPU, 0.41s total wall, 306x 
Pass: Batch: 1.284377ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.136561ms GPU, 9.152588ms CPU, 2.80s total GPU, 2.82s total wall, 306x 
Pass: Batch: 9.135098ms GPU, 2.80s total GPU, 2.80s total wall, 306x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.813726ms GPU, 70.829912ms CPU, 15.01s total GPU, 15.03s total wall, 212x 
Pass: Batch: 70.811228ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.280000ms GPU, 1.296758ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.277827ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.089903ms GPU, 9.105628ms CPU, 3.65s total GPU, 3.68s total wall, 402x 
Pass: Batch: 9.088137ms GPU, 3.65s total GPU, 3.65s total wall, 402x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 70.445773ms GPU, 70.461805ms CPU, 15.00s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.444619ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.279549ms GPU, 1.294969ms CPU, 0.59s total GPU, 0.62s total wall, 458x 
Pass: Batch: 1.277773ms GPU, 0.59s total GPU, 0.59s total wall, 458x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.279798ms GPU, 1.295399ms CPU, 0.39s total GPU, 0.41s total wall, 304x 
Pass: Batch: 1.277882ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.375392ms GPU, 0.413950ms CPU, 0.16s total GPU, 0.19s total wall, 414x 
Pass: Batch: 0.360038ms GPU, 0.52s total GPU, 0.52s total wall, 1438x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.535491ms GPU, 1.575052ms CPU, 0.51s total GPU, 0.55s total wall, 334x 
Pass: Batch: 1.536337ms GPU, 0.52s total GPU, 0.52s total wall, 340x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.840531ms GPU, 7.879992ms CPU, 3.09s total GPU, 3.13s total wall, 394x 
Pass: Batch: 7.844820ms GPU, 3.09s total GPU, 3.09s total wall, 394x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.375501ms GPU, 0.416189ms CPU, 0.20s total GPU, 0.25s total wall, 526x 
Pass: Batch: 0.360257ms GPU, 0.51s total GPU, 0.51s total wall, 1429x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.546580ms GPU, 1.586678ms CPU, 0.67s total GPU, 0.72s total wall, 436x 
Pass: Batch: 1.536784ms GPU, 0.67s total GPU, 0.67s total wall, 436x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.846554ms GPU, 7.885717ms CPU, 3.69s total GPU, 3.74s total wall, 470x 
Pass: Batch: 7.849555ms GPU, 3.69s total GPU, 3.69s total wall, 470x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376429ms GPU, 0.415579ms CPU, 0.12s total GPU, 0.15s total wall, 314x 
Pass: Batch: 0.361601ms GPU, 0.52s total GPU, 0.52s total wall, 1434x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.546761ms GPU, 1.586901ms CPU, 0.50s total GPU, 0.53s total wall, 324x 
Pass: Batch: 1.536794ms GPU, 0.52s total GPU, 0.52s total wall, 339x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.850568ms GPU, 7.889876ms CPU, 2.90s total GPU, 2.94s total wall, 370x 
Pass: Batch: 7.852873ms GPU, 2.91s total GPU, 2.91s total wall, 370x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376593ms GPU, 0.414988ms CPU, 0.22s total GPU, 0.27s total wall, 574x 
Pass: Batch: 0.361949ms GPU, 0.52s total GPU, 0.52s total wall, 1431x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376607ms GPU, 0.415170ms CPU, 0.20s total GPU, 0.24s total wall, 520x 
Pass: Batch: 0.361990ms GPU, 0.52s total GPU, 0.52s total wall, 1430x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270552ms GPU, 0.309476ms CPU, 0.09s total GPU, 0.11s total wall, 316x 
Pass: Batch: 0.255402ms GPU, 0.51s total GPU, 0.51s total wall, 1993x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.087041ms GPU, 1.127292ms CPU, 0.37s total GPU, 0.41s total wall, 344x 
Pass: Batch: 1.074317ms GPU, 0.52s total GPU, 0.52s total wall, 486x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.014993ms GPU, 6.054315ms CPU, 2.13s total GPU, 2.17s total wall, 354x 
Pass: Batch: 6.025016ms GPU, 2.13s total GPU, 2.13s total wall, 354x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270978ms GPU, 0.309329ms CPU, 0.09s total GPU, 0.12s total wall, 334x 
Pass: Batch: 0.255551ms GPU, 0.51s total GPU, 0.51s total wall, 2001x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.087396ms GPU, 1.127218ms CPU, 0.39s total GPU, 0.42s total wall, 358x 
Pass: Batch: 1.074804ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.021483ms GPU, 6.061070ms CPU, 2.29s total GPU, 2.33s total wall, 380x 
Pass: Batch: 6.038763ms GPU, 2.29s total GPU, 2.29s total wall, 380x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271233ms GPU, 0.309684ms CPU, 0.09s total GPU, 0.12s total wall, 328x 
Pass: Batch: 0.255852ms GPU, 0.51s total GPU, 0.51s total wall, 1984x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.087516ms GPU, 1.127330ms CPU, 0.35s total GPU, 0.39s total wall, 326x 
Pass: Batch: 1.075160ms GPU, 0.52s total GPU, 0.52s total wall, 486x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.027233ms GPU, 6.066691ms CPU, 2.44s total GPU, 2.48s total wall, 404x 
Pass: Batch: 6.048514ms GPU, 2.44s total GPU, 2.44s total wall, 404x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271610ms GPU, 0.310441ms CPU, 0.08s total GPU, 0.11s total wall, 308x 
Pass: Batch: 0.256224ms GPU, 0.51s total GPU, 0.51s total wall, 1991x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271401ms GPU, 0.309807ms CPU, 0.08s total GPU, 0.11s total wall, 300x 
Pass: Batch: 0.256104ms GPU, 0.51s total GPU, 0.51s total wall, 1994x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203539ms GPU, 0.236864ms CPU, 0.08s total GPU, 0.12s total wall, 400x 
Pass: Batch: 0.189516ms GPU, 0.51s total GPU, 0.51s total wall, 2690x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.837283ms GPU, 0.871572ms CPU, 0.30s total GPU, 0.33s total wall, 354x 
Pass: Batch: 0.825837ms GPU, 0.52s total GPU, 0.52s total wall, 631x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.899076ms GPU, 4.932915ms CPU, 1.89s total GPU, 1.93s total wall, 386x 
Pass: Batch: 4.952372ms GPU, 1.91s total GPU, 1.91s total wall, 386x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203483ms GPU, 0.236704ms CPU, 0.06s total GPU, 0.09s total wall, 318x 
Pass: Batch: 0.189318ms GPU, 0.51s total GPU, 0.51s total wall, 2687x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.837555ms GPU, 0.871972ms CPU, 0.32s total GPU, 0.35s total wall, 378x 
Pass: Batch: 0.826799ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.908050ms GPU, 4.942312ms CPU, 1.90s total GPU, 1.94s total wall, 388x 
Pass: Batch: 4.959332ms GPU, 1.92s total GPU, 1.92s total wall, 388x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203362ms GPU, 0.237760ms CPU, 0.06s total GPU, 0.09s total wall, 302x 
Pass: Batch: 0.189314ms GPU, 0.51s total GPU, 0.51s total wall, 2692x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.837685ms GPU, 0.872204ms CPU, 0.32s total GPU, 0.36s total wall, 384x 
Pass: Batch: 0.826813ms GPU, 0.52s total GPU, 0.52s total wall, 626x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.911624ms GPU, 4.945454ms CPU, 1.95s total GPU, 1.98s total wall, 396x 
Pass: Batch: 4.963020ms GPU, 1.97s total GPU, 1.97s total wall, 396x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203261ms GPU, 0.236483ms CPU, 0.06s total GPU, 0.09s total wall, 300x 
Pass: Batch: 0.189080ms GPU, 0.51s total GPU, 0.51s total wall, 2675x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203416ms GPU, 0.236912ms CPU, 0.08s total GPU, 0.11s total wall, 388x 
Pass: Batch: 0.188924ms GPU, 0.51s total GPU, 0.51s total wall, 2698x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348141ms GPU, 0.381237ms CPU, 0.11s total GPU, 0.14s total wall, 328x 
Pass: Batch: 0.327288ms GPU, 0.51s total GPU, 0.51s total wall, 1566x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.459065ms GPU, 1.492464ms CPU, 0.49s total GPU, 0.52s total wall, 334x 
Pass: Batch: 1.450834ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.394866ms GPU, 7.428443ms CPU, 2.88s total GPU, 2.92s total wall, 390x 
Pass: Batch: 7.398600ms GPU, 2.89s total GPU, 2.89s total wall, 390x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348170ms GPU, 0.382651ms CPU, 0.13s total GPU, 0.17s total wall, 382x 
Pass: Batch: 0.327638ms GPU, 0.51s total GPU, 0.51s total wall, 1567x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.461734ms GPU, 1.495243ms CPU, 0.49s total GPU, 0.53s total wall, 338x 
Pass: Batch: 1.453529ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.407711ms GPU, 7.441582ms CPU, 2.56s total GPU, 2.60s total wall, 346x 
Pass: Batch: 7.414894ms GPU, 2.57s total GPU, 2.57s total wall, 346x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348524ms GPU, 0.381388ms CPU, 0.11s total GPU, 0.13s total wall, 304x 
Pass: Batch: 0.327506ms GPU, 0.51s total GPU, 0.51s total wall, 1564x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.463805ms GPU, 1.497397ms CPU, 0.49s total GPU, 0.52s total wall, 336x 
Pass: Batch: 1.455629ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.427089ms GPU, 7.460619ms CPU, 3.45s total GPU, 3.49s total wall, 464x 
Pass: Batch: 7.431762ms GPU, 3.45s total GPU, 3.45s total wall, 464x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348617ms GPU, 0.381336ms CPU, 0.11s total GPU, 0.13s total wall, 304x 
Pass: Batch: 0.327555ms GPU, 0.51s total GPU, 0.51s total wall, 1568x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348665ms GPU, 0.381821ms CPU, 0.11s total GPU, 0.13s total wall, 310x 
Pass: Batch: 0.327647ms GPU, 0.51s total GPU, 0.51s total wall, 1561x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243125ms GPU, 0.275570ms CPU, 0.08s total GPU, 0.10s total wall, 312x 
Pass: Batch: 0.221241ms GPU, 0.51s total GPU, 0.51s total wall, 2298x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.999998ms GPU, 1.034579ms CPU, 0.33s total GPU, 0.36s total wall, 332x 
Pass: Batch: 0.990605ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.598606ms GPU, 5.631829ms CPU, 2.33s total GPU, 2.37s total wall, 416x 
Pass: Batch: 5.645359ms GPU, 2.35s total GPU, 2.35s total wall, 416x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243451ms GPU, 0.276049ms CPU, 0.08s total GPU, 0.11s total wall, 336x 
Pass: Batch: 0.221476ms GPU, 0.50s total GPU, 0.51s total wall, 2280x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002030ms GPU, 1.035425ms CPU, 0.40s total GPU, 0.44s total wall, 398x 
Pass: Batch: 0.992458ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.577342ms GPU, 5.611283ms CPU, 2.44s total GPU, 2.48s total wall, 438x 
Pass: Batch: 5.619663ms GPU, 2.46s total GPU, 2.46s total wall, 438x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243397ms GPU, 0.275771ms CPU, 0.07s total GPU, 0.10s total wall, 302x 
Pass: Batch: 0.221434ms GPU, 0.51s total GPU, 0.51s total wall, 2292x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.004197ms GPU, 1.037467ms CPU, 0.36s total GPU, 0.39s total wall, 356x 
Pass: Batch: 0.994703ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.621275ms GPU, 5.654748ms CPU, 2.37s total GPU, 2.41s total wall, 422x 
Pass: Batch: 5.665253ms GPU, 2.39s total GPU, 2.39s total wall, 422x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243682ms GPU, 0.279957ms CPU, 0.08s total GPU, 0.10s total wall, 312x 
Pass: Batch: 0.221596ms GPU, 0.50s total GPU, 0.50s total wall, 2269x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243392ms GPU, 0.275977ms CPU, 0.10s total GPU, 0.13s total wall, 410x 
Pass: Batch: 0.221601ms GPU, 0.50s total GPU, 0.50s total wall, 2268x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174533ms GPU, 0.201775ms CPU, 0.07s total GPU, 0.10s total wall, 374x 
Pass: Batch: 0.155325ms GPU, 1.49s total GPU, 1.49s total wall, 9615x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.748375ms GPU, 0.776700ms CPU, 0.28s total GPU, 0.31s total wall, 376x 
Pass: Batch: 0.744619ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.486346ms GPU, 4.513882ms CPU, 1.71s total GPU, 1.75s total wall, 382x 
Pass: Batch: 4.542094ms GPU, 1.74s total GPU, 1.74s total wall, 382x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.172831ms GPU, 0.200103ms CPU, 0.06s total GPU, 0.08s total wall, 334x 
Pass: Batch: 0.152206ms GPU, 1.50s total GPU, 1.50s total wall, 9849x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.717521ms GPU, 0.745338ms CPU, 0.22s total GPU, 0.24s total wall, 304x 
Pass: Batch: 0.708948ms GPU, 0.52s total GPU, 0.52s total wall, 735x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.999303ms GPU, 4.026886ms CPU, 2.02s total GPU, 2.07s total wall, 506x 
Pass: Batch: 4.002650ms GPU, 2.03s total GPU, 2.03s total wall, 506x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174406ms GPU, 0.201216ms CPU, 0.05s total GPU, 0.08s total wall, 312x 
Pass: Batch: 0.154914ms GPU, 1.50s total GPU, 1.50s total wall, 9654x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.741505ms GPU, 0.769942ms CPU, 0.30s total GPU, 0.33s total wall, 402x 
Pass: Batch: 0.734252ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.316152ms GPU, 4.343795ms CPU, 1.75s total GPU, 1.79s total wall, 406x 
Pass: Batch: 4.360132ms GPU, 1.77s total GPU, 1.77s total wall, 406x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174630ms GPU, 0.201820ms CPU, 0.06s total GPU, 0.08s total wall, 318x 
Pass: Batch: 0.154956ms GPU, 1.49s total GPU, 1.49s total wall, 9633x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174665ms GPU, 0.201474ms CPU, 0.06s total GPU, 0.09s total wall, 368x 
Pass: Batch: 0.154627ms GPU, 0.50s total GPU, 0.50s total wall, 3251x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437674ms GPU, 0.493012ms CPU, 0.27s total GPU, 0.34s total wall, 626x 
Pass: Batch: 0.426063ms GPU, 0.52s total GPU, 0.52s total wall, 1214x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.576210ms GPU, 1.632025ms CPU, 0.52s total GPU, 0.55s total wall, 328x 
Pass: Batch: 1.558915ms GPU, 0.52s total GPU, 0.52s total wall, 336x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.885274ms GPU, 7.941670ms CPU, 2.76s total GPU, 2.80s total wall, 350x 
Pass: Batch: 7.888563ms GPU, 2.76s total GPU, 2.76s total wall, 350x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437589ms GPU, 0.492519ms CPU, 0.13s total GPU, 0.16s total wall, 300x 
Pass: Batch: 0.426175ms GPU, 0.52s total GPU, 0.52s total wall, 1219x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.575584ms GPU, 1.631486ms CPU, 0.54s total GPU, 0.57s total wall, 340x 
Pass: Batch: 1.559109ms GPU, 0.53s total GPU, 0.53s total wall, 340x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.886413ms GPU, 7.942855ms CPU, 3.86s total GPU, 3.92s total wall, 490x 
Pass: Batch: 7.889519ms GPU, 3.87s total GPU, 3.87s total wall, 490x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437657ms GPU, 0.492740ms CPU, 0.12s total GPU, 0.15s total wall, 278x 
Pass: Batch: 0.426173ms GPU, 0.52s total GPU, 0.52s total wall, 1214x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.575718ms GPU, 1.632167ms CPU, 0.75s total GPU, 0.80s total wall, 474x 
Pass: Batch: 1.558742ms GPU, 0.74s total GPU, 0.74s total wall, 474x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.880722ms GPU, 7.937384ms CPU, 2.68s total GPU, 2.72s total wall, 340x 
Pass: Batch: 7.885643ms GPU, 2.68s total GPU, 2.68s total wall, 340x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.449094ms GPU, 1.504391ms CPU, 0.60s total GPU, 0.64s total wall, 412x 
Pass: Batch: 1.422331ms GPU, 0.59s total GPU, 0.59s total wall, 412x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.440928ms GPU, 1.496936ms CPU, 0.05s total GPU, 0.06s total wall, 38x 
Pass: Batch: 1.421882ms GPU, 0.53s total GPU, 0.53s total wall, 370x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.410452ms GPU, 0.460738ms CPU, 0.13s total GPU, 0.16s total wall, 316x 
Pass: Batch: 0.387008ms GPU, 0.52s total GPU, 0.52s total wall, 1336x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.493249ms GPU, 1.544048ms CPU, 0.47s total GPU, 0.51s total wall, 318x 
Pass: Batch: 1.480112ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.376774ms GPU, 7.426673ms CPU, 3.23s total GPU, 3.28s total wall, 438x 
Pass: Batch: 7.381600ms GPU, 3.23s total GPU, 3.23s total wall, 438x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.422386ms GPU, 1.472028ms CPU, 0.44s total GPU, 0.47s total wall, 312x 
Pass: Batch: 1.399345ms GPU, 0.52s total GPU, 0.52s total wall, 372x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.331970ms GPU, 10.381962ms CPU, 3.18s total GPU, 3.21s total wall, 308x 
Pass: Batch: 10.241503ms GPU, 3.15s total GPU, 3.15s total wall, 308x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.169137ms GPU, 81.220126ms CPU, 15.02s total GPU, 15.03s total wall, 185x 
Pass: Batch: 81.105958ms GPU, 15.00s total GPU, 15.00s total wall, 185x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415444ms GPU, 1.464758ms CPU, 0.56s total GPU, 0.60s total wall, 398x 
Pass: Batch: 1.392905ms GPU, 0.55s total GPU, 0.55s total wall, 398x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.284175ms GPU, 10.334606ms CPU, 3.76s total GPU, 3.80s total wall, 366x 
Pass: Batch: 10.241276ms GPU, 3.75s total GPU, 3.75s total wall, 366x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.177617ms GPU, 81.228813ms CPU, 15.02s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.112523ms GPU, 15.01s total GPU, 15.01s total wall, 185x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415165ms GPU, 1.464773ms CPU, 0.44s total GPU, 0.47s total wall, 310x 
Pass: Batch: 1.392938ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415184ms GPU, 1.464268ms CPU, 0.44s total GPU, 0.47s total wall, 310x 
Pass: Batch: 1.392997ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.358487ms GPU, 1.382080ms CPU, 0.41s total GPU, 0.43s total wall, 302x 
Pass: Batch: 1.336330ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.489971ms GPU, 10.512011ms CPU, 3.36s total GPU, 3.38s total wall, 320x 
Pass: Batch: 10.469737ms GPU, 3.35s total GPU, 3.35s total wall, 320x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.598463ms GPU, 81.621184ms CPU, 15.01s total GPU, 15.03s total wall, 184x 
Pass: Batch: 81.568088ms GPU, 15.01s total GPU, 15.01s total wall, 184x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353150ms GPU, 1.376643ms CPU, 0.44s total GPU, 0.46s total wall, 324x 
Pass: Batch: 1.330779ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.449085ms GPU, 10.471154ms CPU, 3.45s total GPU, 3.47s total wall, 330x 
Pass: Batch: 10.428574ms GPU, 3.44s total GPU, 3.44s total wall, 330x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.288279ms GPU, 81.310853ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.256239ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353150ms GPU, 1.377352ms CPU, 0.48s total GPU, 0.50s total wall, 352x 
Pass: Batch: 1.330903ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.448198ms GPU, 10.470502ms CPU, 3.28s total GPU, 3.30s total wall, 314x 
Pass: Batch: 10.428276ms GPU, 3.27s total GPU, 3.27s total wall, 314x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.286067ms GPU, 81.308813ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.246164ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.352508ms GPU, 1.376121ms CPU, 0.74s total GPU, 0.78s total wall, 548x 
Pass: Batch: 1.330879ms GPU, 0.73s total GPU, 0.73s total wall, 548x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353312ms GPU, 1.376676ms CPU, 0.44s total GPU, 0.46s total wall, 322x 
Pass: Batch: 1.330989ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312240ms GPU, 1.330005ms CPU, 0.46s total GPU, 0.49s total wall, 354x 
Pass: Batch: 1.307615ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.319544ms GPU, 10.335549ms CPU, 3.67s total GPU, 3.70s total wall, 356x 
Pass: Batch: 10.315448ms GPU, 3.67s total GPU, 3.67s total wall, 356x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 80.773654ms GPU, 80.790112ms CPU, 15.02s total GPU, 15.04s total wall, 186x 
Pass: Batch: 80.762787ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312350ms GPU, 1.330663ms CPU, 0.63s total GPU, 0.67s total wall, 482x 
Pass: Batch: 1.307714ms GPU, 0.63s total GPU, 0.63s total wall, 482x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.320861ms GPU, 10.336931ms CPU, 4.36s total GPU, 4.38s total wall, 422x 
Pass: Batch: 10.316824ms GPU, 4.35s total GPU, 4.35s total wall, 422x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 80.778889ms GPU, 80.795240ms CPU, 15.02s total GPU, 15.04s total wall, 186x 
Pass: Batch: 80.768295ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312517ms GPU, 1.330596ms CPU, 0.46s total GPU, 0.49s total wall, 354x 
Pass: Batch: 1.307864ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.321553ms GPU, 10.337723ms CPU, 5.14s total GPU, 5.17s total wall, 498x 
Pass: Batch: 10.317326ms GPU, 5.14s total GPU, 5.14s total wall, 498x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 80.777320ms GPU, 80.793753ms CPU, 15.02s total GPU, 15.04s total wall, 186x 
Pass: Batch: 80.775546ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312639ms GPU, 1.330455ms CPU, 0.53s total GPU, 0.56s total wall, 404x 
Pass: Batch: 1.307980ms GPU, 0.53s total GPU, 0.53s total wall, 404x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312511ms GPU, 1.330283ms CPU, 0.45s total GPU, 0.47s total wall, 340x 
Pass: Batch: 1.307810ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.269777ms GPU, 1.280990ms CPU, 1.35s total GPU, 1.40s total wall, 1062x 
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.723293ms GPU, 3.733702ms CPU, 4.39s total GPU, 4.45s total wall, 1178x 
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 11.515592ms GPU, 11.526102ms CPU, 14.94s total GPU, 15.00s total wall, 1297x 
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.637158ms GPU, 1.647492ms CPU, 1.44s total GPU, 1.49s total wall, 880x 
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.841887ms GPU, 2.852412ms CPU, 3.23s total GPU, 3.29s total wall, 1136x 
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.228597ms GPU, 5.239707ms CPU, 6.82s total GPU, 6.89s total wall, 1304x 
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.898098ms GPU, 3.908429ms CPU, 4.93s total GPU, 5.00s total wall, 1266x 
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.708985ms GPU, 6.733041ms CPU, 2.46s total GPU, 2.48s total wall, 366x 
Pass: Batch: 6.747031ms GPU, 2.47s total GPU, 2.47s total wall, 366x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.788401ms GPU, 6.812292ms CPU, 2.53s total GPU, 2.55s total wall, 372x 
Pass: Batch: 6.834298ms GPU, 2.54s total GPU, 2.54s total wall, 372x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 7.055873ms GPU, 7.080165ms CPU, 2.34s total GPU, 2.37s total wall, 332x 
Pass: Batch: 7.097743ms GPU, 2.36s total GPU, 2.36s total wall, 332x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 8.130434ms GPU, 8.154189ms CPU, 2.83s total GPU, 2.85s total wall, 348x 
Pass: Batch: 8.125776ms GPU, 2.83s total GPU, 2.83s total wall, 348x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 11.801923ms GPU, 11.826016ms CPU, 4.79s total GPU, 4.82s total wall, 406x 
Pass: Batch: 11.861470ms GPU, 4.82s total GPU, 4.82s total wall, 406x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 12.630329ms GPU, 12.654297ms CPU, 4.27s total GPU, 4.29s total wall, 338x 
Pass: Batch: 12.635546ms GPU, 4.27s total GPU, 4.27s total wall, 338x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 27.527598ms GPU, 27.551809ms CPU, 14.98s total GPU, 15.01s total wall, 544x 
Pass: Batch: 27.597267ms GPU, 15.01s total GPU, 15.01s total wall, 544x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.826221ms GPU, 11.847586ms CPU, 3.78s total GPU, 3.81s total wall, 320x 
Pass: Batch: 11.823412ms GPU, 3.78s total GPU, 3.78s total wall, 320x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.850602ms GPU, 11.872037ms CPU, 3.91s total GPU, 3.93s total wall, 330x 
Pass: Batch: 11.845962ms GPU, 3.91s total GPU, 3.91s total wall, 330x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 11.987477ms GPU, 12.008919ms CPU, 3.86s total GPU, 3.88s total wall, 322x 
Pass: Batch: 11.986213ms GPU, 3.86s total GPU, 3.86s total wall, 322x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.691524ms GPU, 18.713042ms CPU, 12.41s total GPU, 12.46s total wall, 664x 
Pass: Batch: 18.698976ms GPU, 12.42s total GPU, 12.42s total wall, 664x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 40.689448ms GPU, 40.711395ms CPU, 15.01s total GPU, 15.04s total wall, 369x 
Pass: Batch: 40.683819ms GPU, 15.01s total GPU, 15.01s total wall, 369x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 51.552571ms GPU, 51.574335ms CPU, 15.00s total GPU, 15.02s total wall, 291x 
Pass: Batch: 51.538550ms GPU, 15.00s total GPU, 15.00s total wall, 291x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 47.884149ms GPU, 47.905779ms CPU, 14.99s total GPU, 15.01s total wall, 313x 
Pass: Batch: 47.878465ms GPU, 14.99s total GPU, 14.99s total wall, 313x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.003192ms GPU, 1.037721ms CPU, 0.39s total GPU, 0.43s total wall, 390x 
Pass: Batch: 0.994002ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002173ms GPU, 1.036736ms CPU, 0.49s total GPU, 0.53s total wall, 486x 
Pass: Batch: 0.993987ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002268ms GPU, 1.037578ms CPU, 0.49s total GPU, 0.54s total wall, 490x 
Pass: Batch: 0.993974ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.005163ms GPU, 1.039388ms CPU, 0.44s total GPU, 0.48s total wall, 438x 
Pass: Batch: 0.996572ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.005153ms GPU, 1.039673ms CPU, 0.38s total GPU, 0.41s total wall, 378x 
Pass: Batch: 0.997252ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.991651ms GPU, 1.026714ms CPU, 0.31s total GPU, 0.34s total wall, 310x 
Pass: Batch: 0.984114ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.744951ms GPU, 3.779212ms CPU, 1.36s total GPU, 1.40s total wall, 364x 
Pass: Batch: 3.734925ms GPU, 1.36s total GPU, 1.36s total wall, 364x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.749467ms GPU, 0.778484ms CPU, 0.30s total GPU, 0.33s total wall, 396x 
Pass: Batch: 0.746549ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.749691ms GPU, 0.778169ms CPU, 0.28s total GPU, 0.31s total wall, 372x 
Pass: Batch: 0.746672ms GPU, 0.52s total GPU, 0.52s total wall, 698x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.749560ms GPU, 0.778241ms CPU, 0.27s total GPU, 0.30s total wall, 360x 
Pass: Batch: 0.747297ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.750455ms GPU, 0.779781ms CPU, 0.35s total GPU, 0.39s total wall, 460x 
Pass: Batch: 0.747466ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.750613ms GPU, 0.779186ms CPU, 0.38s total GPU, 0.42s total wall, 506x 
Pass: Batch: 0.746931ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.736080ms GPU, 0.764609ms CPU, 0.25s total GPU, 0.28s total wall, 338x 
Pass: Batch: 0.728371ms GPU, 0.52s total GPU, 0.52s total wall, 711x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.798497ms GPU, 2.826432ms CPU, 1.00s total GPU, 1.03s total wall, 358x 
Pass: Batch: 2.787869ms GPU, 1.00s total GPU, 1.00s total wall, 358x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.495023ms GPU, 1.547115ms CPU, 0.47s total GPU, 0.50s total wall, 312x 
Pass: Batch: 1.480713ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.494854ms GPU, 1.547089ms CPU, 0.49s total GPU, 0.53s total wall, 330x 
Pass: Batch: 1.481058ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.494637ms GPU, 1.545550ms CPU, 0.52s total GPU, 0.55s total wall, 346x 
Pass: Batch: 1.480582ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.496334ms GPU, 1.547782ms CPU, 0.58s total GPU, 0.62s total wall, 386x 
Pass: Batch: 1.482293ms GPU, 0.57s total GPU, 0.57s total wall, 386x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.122017ms GPU, 1.173628ms CPU, 0.38s total GPU, 0.42s total wall, 340x 
Pass: Batch: 1.108248ms GPU, 0.52s total GPU, 0.52s total wall, 472x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.103261ms GPU, 1.155644ms CPU, 0.37s total GPU, 0.40s total wall, 332x 
Pass: Batch: 1.089493ms GPU, 0.52s total GPU, 0.52s total wall, 479x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.443273ms GPU, 5.494416ms CPU, 1.70s total GPU, 1.73s total wall, 312x 
Pass: Batch: 5.426986ms GPU, 1.69s total GPU, 1.69s total wall, 312x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.383790ms GPU, 10.400136ms CPU, 6.79s total GPU, 6.83s total wall, 654x 
Pass: Batch: 10.358703ms GPU, 6.77s total GPU, 6.77s total wall, 654x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362689ms GPU, 10.379256ms CPU, 3.27s total GPU, 3.30s total wall, 316x 
Pass: Batch: 10.359179ms GPU, 3.27s total GPU, 3.27s total wall, 316x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363232ms GPU, 10.379869ms CPU, 3.32s total GPU, 3.34s total wall, 320x 
Pass: Batch: 10.359398ms GPU, 3.32s total GPU, 3.32s total wall, 320x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363179ms GPU, 10.379830ms CPU, 4.15s total GPU, 4.17s total wall, 400x 
Pass: Batch: 10.358733ms GPU, 4.14s total GPU, 4.14s total wall, 400x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362533ms GPU, 10.379116ms CPU, 3.15s total GPU, 3.17s total wall, 304x 
Pass: Batch: 10.358919ms GPU, 3.15s total GPU, 3.15s total wall, 304x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363302ms GPU, 10.379852ms CPU, 3.42s total GPU, 3.44s total wall, 330x 
Pass: Batch: 10.359240ms GPU, 3.42s total GPU, 3.42s total wall, 330x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 41.395282ms GPU, 41.411723ms CPU, 14.99s total GPU, 15.01s total wall, 362x 
Pass: Batch: 41.389593ms GPU, 14.98s total GPU, 14.98s total wall, 362x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    596x | 279.563 us | 1.03% | 270.004 us | 0.80% |   7.954T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1210x |   1.086 ms | 1.60% |   1.076 ms | 1.64% |  15.961T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1028x |   6.371 ms | 1.24% |   6.361 ms | 1.24% |  21.608T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    550x | 279.982 us | 0.76% | 270.658 us | 0.72% |   7.934T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    894x |   1.084 ms | 1.25% |   1.074 ms | 1.28% |  15.996T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1058x |   6.394 ms | 1.28% |   6.384 ms | 1.28% |  21.529T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    652x | 279.300 us | 0.66% | 269.996 us | 0.65% |   7.954T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    826x |   1.093 ms | 1.52% |   1.084 ms | 1.54% |  15.851T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1110x |   6.381 ms | 1.20% |   6.371 ms | 1.21% |  21.571T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    400x |  37.475 ms | 0.35% |  37.466 ms | 0.35% |  57.318G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    384x |  39.071 ms | 0.39% |  39.061 ms | 0.39% |  54.977G |         |            |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    574x | 258.040 us | 1.28% | 248.274 us | 1.34% |   8.650T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    924x |   1.039 ms | 1.46% |   1.029 ms | 1.48% |  16.691T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    964x |   6.155 ms | 1.40% |   6.145 ms | 1.40% |  22.365T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    588x | 257.931 us | 1.57% | 248.071 us | 1.65% |   8.657T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    982x |   1.041 ms | 1.52% |   1.031 ms | 1.53% |  16.663T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    964x |   6.166 ms | 1.41% |   6.156 ms | 1.41% |  22.326T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    674x | 258.858 us | 0.98% | 249.105 us | 1.01% |   8.621T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    872x |   1.045 ms | 1.29% |   1.036 ms | 1.31% |  16.588T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    858x |   6.143 ms | 1.42% |   6.133 ms | 1.42% |  22.409T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    469x |  31.982 ms | 0.36% |  31.973 ms | 0.36% |  67.165G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    450x |  33.305 ms | 0.27% |  33.296 ms | 0.28% |  64.497G |         |            |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    538x | 923.274 us | 1.78% | 899.801 us | 1.37% |   2.387T |    557x | 920.790 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    368x |   6.840 ms | 1.66% |   6.816 ms | 1.67% |   2.520T |    368x |   6.847 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    276x |  54.501 ms | 0.80% |  54.476 ms | 0.80% |   2.523T |    275x |  54.565 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    504x | 922.165 us | 1.31% | 897.932 us | 1.37% |   2.392T |    556x | 922.241 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    358x |   6.844 ms | 1.67% |   6.819 ms | 1.66% |   2.519T |    358x |   6.853 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    276x |  54.471 ms | 0.78% |  54.447 ms | 0.78% |   2.524T |    276x |  54.506 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    560x | 922.433 us | 1.33% | 898.474 us | 1.40% |   2.390T |    560x | 921.204 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    350x |   6.834 ms | 1.69% |   6.810 ms | 1.70% |   2.523T |    350x |   6.846 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    276x |  54.400 ms | 0.78% |  54.376 ms | 0.78% |   2.528T |    276x |  54.464 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    370x |   4.060 ms | 0.26% |   4.036 ms | 0.27% | 532.034G |    370x |   4.019 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    348x |   4.447 ms | 0.20% |   4.423 ms | 0.20% | 485.531G |    348x |   4.407 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    480x |   1.664 ms | 0.43% |   1.644 ms | 0.43% |   1.306T |    480x |   1.638 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    320x |  11.863 ms | 0.74% |  11.842 ms | 0.75% |   1.451T |    320x |  11.841 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    161x |  93.308 ms | 0.59% |  93.287 ms | 0.59% |   1.473T |    161x |  93.329 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    516x |   1.664 ms | 0.50% |   1.644 ms | 0.50% |   1.306T |    516x |   1.639 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    320x |  11.869 ms | 0.74% |  11.848 ms | 0.74% |   1.450T |    320x |  11.849 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    161x |  93.362 ms | 0.59% |  93.341 ms | 0.59% |   1.472T |    161x |  93.377 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    470x |   1.663 ms | 0.43% |   1.643 ms | 0.44% |   1.307T |    470x |   1.637 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    320x |  11.857 ms | 0.76% |  11.836 ms | 0.76% |   1.451T |    320x |  11.833 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    162x |  92.987 ms | 0.48% |  92.965 ms | 0.48% |   1.478T |    162x |  93.066 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    356x |   8.513 ms | 0.15% |   8.492 ms | 0.15% | 252.869G |    356x |   8.477 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    318x |   9.333 ms | 0.16% |   9.312 ms | 0.16% | 230.613G |    318x |   9.298 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    214x |   1.302 ms | 0.11% |   1.286 ms | 0.09% |   1.669T |    408x |   1.284 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    320x |   9.152 ms | 0.02% |   9.137 ms | 0.02% |   1.880T |    320x |   9.135 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    212x |  70.825 ms | 0.01% |  70.809 ms | 0.01% |   1.941T |    212x |  70.809 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    306x |   1.301 ms | 0.13% |   1.286 ms | 0.13% |   1.670T |    408x |   1.284 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    306x |   9.153 ms | 0.08% |   9.137 ms | 0.08% |   1.880T |    306x |   9.135 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    212x |  70.830 ms | 0.05% |  70.814 ms | 0.05% |   1.941T |    212x |  70.811 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |     10x |   1.297 ms | 0.17% |   1.280 ms | 0.00% |   1.678T |    410x |   1.278 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    402x |   9.106 ms | 0.02% |   9.090 ms | 0.02% |   1.890T |    402x |   9.088 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.462 ms | 0.01% |  70.446 ms | 0.01% |   1.951T |    213x |  70.445 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    458x |   1.295 ms | 0.10% |   1.280 ms | 0.09% |   1.678T |    458x |   1.278 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    304x |   1.295 ms | 0.09% |   1.280 ms | 0.08% |   1.678T |    410x |   1.278 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    414x | 413.950 us | 0.42% | 375.392 us | 0.25% |   5.721T |   1438x | 360.038 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    334x |   1.575 ms | 0.20% |   1.535 ms | 0.18% |  11.189T |    340x |   1.536 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    394x |   7.880 ms | 0.13% |   7.841 ms | 0.11% |  17.529T |    394x |   7.845 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    526x | 416.189 us | 1.14% | 375.501 us | 0.25% |   5.719T |   1429x | 360.257 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    436x |   1.587 ms | 0.48% |   1.547 ms | 0.14% |  11.108T |    436x |   1.537 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    470x |   7.886 ms | 0.11% |   7.847 ms | 0.11% |  17.516T |    470x |   7.850 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    314x | 415.579 us | 0.39% | 376.429 us | 0.22% |   5.705T |   1434x | 361.601 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    324x |   1.587 ms | 0.32% |   1.547 ms | 0.15% |  11.107T |    339x |   1.537 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    370x |   7.890 ms | 0.10% |   7.851 ms | 0.10% |  17.507T |    370x |   7.853 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    574x | 414.988 us | 0.44% | 376.593 us | 0.26% |   5.702T |   1431x | 361.949 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    520x | 415.170 us | 0.45% | 376.607 us | 0.31% |   5.702T |   1430x | 361.990 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    316x | 309.476 us | 0.56% | 270.552 us | 0.35% |   7.937T |   1993x | 255.402 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    344x |   1.127 ms | 0.22% |   1.087 ms | 0.19% |  15.804T |    486x |   1.074 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    354x |   6.054 ms | 0.13% |   6.015 ms | 0.13% |  22.849T |    354x |   6.025 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    334x | 309.329 us | 0.56% | 270.978 us | 0.31% |   7.925T |   2001x | 255.551 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    358x |   1.127 ms | 0.22% |   1.087 ms | 0.17% |  15.799T |    485x |   1.075 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    380x |   6.061 ms | 0.14% |   6.021 ms | 0.14% |  22.825T |    380x |   6.039 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    328x | 309.684 us | 0.48% | 271.233 us | 0.22% |   7.917T |   1984x | 255.852 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    326x |   1.127 ms | 0.23% |   1.088 ms | 0.18% |  15.797T |    486x |   1.075 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    404x |   6.067 ms | 0.14% |   6.027 ms | 0.14% |  22.803T |    404x |   6.049 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    308x | 310.441 us | 0.57% | 271.610 us | 0.26% |   7.906T |   1991x | 256.224 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    300x | 309.807 us | 0.51% | 271.401 us | 0.18% |   7.913T |   1994x | 256.104 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    400x | 236.864 us | 0.61% | 203.539 us | 0.35% |  10.551T |   2690x | 189.516 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    354x | 871.572 us | 0.24% | 837.283 us | 0.22% |  20.519T |    631x | 825.837 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    386x |   4.933 ms | 0.78% |   4.899 ms | 0.79% |  28.054T |    386x |   4.952 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    318x | 236.704 us | 0.68% | 203.483 us | 0.36% |  10.554T |   2687x | 189.318 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    378x | 871.972 us | 0.25% | 837.555 us | 0.21% |  20.512T |    627x | 826.799 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    388x |   4.942 ms | 0.80% |   4.908 ms | 0.81% |  28.003T |    388x |   4.959 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    302x | 237.760 us | 1.26% | 203.362 us | 0.41% |  10.560T |   2692x | 189.314 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    384x | 872.204 us | 0.25% | 837.685 us | 0.21% |  20.509T |    626x | 826.813 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    396x |   4.945 ms | 0.82% |   4.912 ms | 0.82% |  27.982T |    396x |   4.963 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    300x | 236.483 us | 0.70% | 203.261 us | 0.44% |  10.565T |   2675x | 189.080 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    388x | 236.912 us | 0.69% | 203.416 us | 0.38% |  10.557T |   2698x | 188.924 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    328x | 381.237 us | 0.43% | 348.141 us | 0.25% |   6.168T |   1566x | 327.288 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    334x |   1.492 ms | 0.17% |   1.459 ms | 0.16% |  11.775T |    360x |   1.451 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    390x |   7.428 ms | 0.14% |   7.395 ms | 0.14% |  18.586T |    390x |   7.399 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    382x | 382.651 us | 0.83% | 348.170 us | 0.25% |   6.168T |   1567x | 327.638 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    338x |   1.495 ms | 0.20% |   1.462 ms | 0.19% |  11.753T |    359x |   1.454 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    346x |   7.442 ms | 0.15% |   7.408 ms | 0.15% |  18.553T |    346x |   7.415 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    304x | 381.388 us | 0.71% | 348.524 us | 0.24% |   6.162T |   1564x | 327.506 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    336x |   1.497 ms | 0.19% |   1.464 ms | 0.16% |  11.736T |    359x |   1.456 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    464x |   7.461 ms | 0.16% |   7.427 ms | 0.16% |  18.505T |    464x |   7.432 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    304x | 381.336 us | 0.40% | 348.617 us | 0.23% |   6.160T |   1568x | 327.555 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    310x | 381.821 us | 0.40% | 348.665 us | 0.22% |   6.159T |   1561x | 327.647 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    312x | 275.570 us | 0.56% | 243.125 us | 0.31% |   8.833T |   2298x | 221.241 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    332x |   1.035 ms | 1.12% | 999.998 us | 0.19% |  17.180T |    524x | 990.605 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    416x |   5.632 ms | 0.50% |   5.599 ms | 0.50% |  24.549T |    416x |   5.645 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    336x | 276.049 us | 0.59% | 243.451 us | 0.33% |   8.821T |   2280x | 221.476 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    398x |   1.035 ms | 0.20% |   1.002 ms | 0.17% |  17.145T |    526x | 992.458 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    438x |   5.611 ms | 0.42% |   5.577 ms | 0.38% |  24.642T |    438x |   5.620 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    302x | 275.771 us | 0.56% | 243.397 us | 0.33% |   8.823T |   2292x | 221.434 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    356x |   1.037 ms | 0.21% |   1.004 ms | 0.18% |  17.108T |    523x | 994.703 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    422x |   5.655 ms | 0.49% |   5.621 ms | 0.50% |  24.450T |    422x |   5.665 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    312x | 279.957 us | 1.25% | 243.682 us | 0.32% |   8.813T |   2269x | 221.596 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    410x | 275.977 us | 0.57% | 243.392 us | 0.32% |   8.823T |   2268x | 221.601 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    374x | 201.775 us | 0.68% | 174.533 us | 0.36% |  12.304T |   9615x | 155.325 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    376x | 776.700 us | 0.25% | 748.375 us | 0.22% |  22.956T |    701x | 744.619 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    382x |   4.514 ms | 1.19% |   4.486 ms | 1.19% |  30.635T |    382x |   4.542 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    334x | 200.103 us | 0.82% | 172.831 us | 0.38% |  12.425T |   9849x | 152.206 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    304x | 745.338 us | 0.23% | 717.521 us | 0.18% |  23.943T |    735x | 708.948 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    506x |   4.027 ms | 0.19% |   3.999 ms | 0.20% |  34.366T |    506x |   4.003 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    312x | 201.216 us | 0.69% | 174.406 us | 0.36% |  12.313T |   9654x | 154.914 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    402x | 769.942 us | 0.23% | 741.505 us | 0.19% |  23.169T |    703x | 734.252 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    406x |   4.344 ms | 0.84% |   4.316 ms | 0.85% |  31.843T |    406x |   4.360 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    318x | 201.820 us | 0.69% | 174.630 us | 0.41% |  12.297T |   9633x | 154.956 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    368x | 201.474 us | 0.77% | 174.665 us | 0.38% |  12.295T |   3251x | 154.627 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    626x | 493.012 us | 0.71% | 437.674 us | 0.22% |   4.907T |   1214x | 426.063 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    328x |   1.632 ms | 0.17% |   1.576 ms | 0.13% |  10.899T |    336x |   1.559 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    350x |   7.942 ms | 0.10% |   7.885 ms | 0.10% |  17.430T |    350x |   7.889 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    300x | 492.519 us | 0.43% | 437.589 us | 0.20% |   4.908T |   1219x | 426.175 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    340x |   1.631 ms | 0.17% |   1.576 ms | 0.13% |  10.904T |    340x |   1.559 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    490x |   7.943 ms | 0.10% |   7.886 ms | 0.09% |  17.427T |    490x |   7.890 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    278x | 492.740 us | 0.42% | 437.657 us | 0.20% |   4.907T |   1214x | 426.173 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    474x |   1.632 ms | 0.29% |   1.576 ms | 0.14% |  10.903T |    474x |   1.559 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    340x |   7.937 ms | 0.09% |   7.881 ms | 0.09% |  17.440T |    340x |   7.886 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    412x |   1.504 ms | 0.15% |   1.449 ms | 0.09% |   1.482T |    412x |   1.422 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |     38x |   1.497 ms | 0.15% |   1.441 ms | 0.04% |   1.490T |    370x |   1.422 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    316x | 460.738 us | 0.44% | 410.452 us | 0.26% |   5.232T |   1336x | 387.008 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    318x |   1.544 ms | 0.20% |   1.493 ms | 0.16% |  11.505T |    353x |   1.480 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    438x |   7.427 ms | 0.12% |   7.377 ms | 0.11% |  18.631T |    438x |   7.382 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             8095941 |     6.22e-16 |    9.63e-01 |   2147483648 |    312x |   1.472 ms | 0.16% |   1.422 ms | 0.10% |   1.510T |    372x |   1.399 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5359117 |     1.34e-15 |    2.51e+00 |  17179869184 |    308x |  10.382 ms | 0.15% |  10.332 ms | 0.15% |   1.663T |    308x |  10.242 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.08e-15 |    2.67e+00 | 137438953472 |    185x |  81.220 ms | 0.01% |  81.169 ms | 0.01% |   1.693T |    185x |  81.106 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           201202399 |     6.22e-16 |    9.21e-01 |   2147483648 |    398x |   1.465 ms | 0.38% |   1.415 ms | 0.10% |   1.517T |    398x |   1.393 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            60174102 |     1.34e-15 |    2.34e+00 |  17179869184 |    366x |  10.335 ms | 0.05% |  10.284 ms | 0.02% |   1.671T |    366x |  10.241 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.08e-15 |    2.61e+00 | 137438953472 |    185x |  81.229 ms | 0.01% |  81.178 ms | 0.00% |   1.693T |    185x |  81.113 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    310x |   1.465 ms | 0.19% |   1.415 ms | 0.15% |   1.517T |    374x |   1.393 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    310x |   1.464 ms | 0.18% |   1.415 ms | 0.15% |   1.517T |    373x |   1.393 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    302x |   1.382 ms | 0.11% |   1.358 ms | 0.08% |   1.581T |    392x |   1.336 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    320x |  10.512 ms | 0.06% |  10.490 ms | 0.06% |   1.638T |    320x |  10.470 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    184x |  81.621 ms | 0.03% |  81.598 ms | 0.03% |   1.684T |    184x |  81.568 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    324x |   1.377 ms | 0.12% |   1.353 ms | 0.11% |   1.587T |    394x |   1.331 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    330x |  10.471 ms | 0.03% |  10.449 ms | 0.03% |   1.644T |    330x |  10.429 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    185x |  81.311 ms | 0.01% |  81.288 ms | 0.01% |   1.691T |    185x |  81.256 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    352x |   1.377 ms | 0.15% |   1.353 ms | 0.10% |   1.587T |    393x |   1.331 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    314x |  10.471 ms | 0.03% |  10.448 ms | 0.03% |   1.644T |    314x |  10.428 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.309 ms | 0.01% |  81.286 ms | 0.01% |   1.691T |    185x |  81.246 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    548x |   1.376 ms | 0.74% |   1.353 ms | 0.10% |   1.588T |    548x |   1.331 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    322x |   1.377 ms | 0.12% |   1.353 ms | 0.10% |   1.587T |    393x |   1.331 ms |
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    354x |   1.330 ms | 0.11% |   1.312 ms | 0.09% |   1.637T |    399x |   1.308 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    356x |  10.336 ms | 0.02% |  10.320 ms | 0.02% |   1.665T |    356x |  10.315 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  80.790 ms | 0.01% |  80.774 ms | 0.01% |   1.702T |    186x |  80.763 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    482x |   1.331 ms | 0.57% |   1.312 ms | 0.08% |   1.636T |    482x |   1.308 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    422x |  10.337 ms | 0.02% |  10.321 ms | 0.02% |   1.665T |    422x |  10.317 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    186x |  80.795 ms | 0.01% |  80.779 ms | 0.01% |   1.701T |    186x |  80.768 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    354x |   1.331 ms | 0.62% |   1.313 ms | 0.09% |   1.636T |    399x |   1.308 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    498x |  10.338 ms | 0.02% |  10.322 ms | 0.02% |   1.664T |    498x |  10.317 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  80.794 ms | 0.01% |  80.777 ms | 0.01% |   1.701T |    186x |  80.776 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    404x |   1.330 ms | 0.10% |   1.313 ms | 0.08% |   1.636T |    404x |   1.308 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    340x |   1.330 ms | 0.11% |   1.313 ms | 0.09% |   1.636T |    399x |   1.308 ms |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 5090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1062x |   1.281 ms | 1.26% |   1.270 ms | 1.26% |  13.530T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1178x |   3.734 ms | 0.72% |   3.723 ms | 0.73% |   4.614T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1297x |  11.526 ms | 0.32% |  11.516 ms | 0.32% |   1.492T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |    880x |   1.647 ms | 0.34% |   1.637 ms | 0.34% |  10.494T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1136x |   2.852 ms | 0.29% |   2.842 ms | 0.28% |   6.045T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1304x |   5.240 ms | 0.80% |   5.229 ms | 0.81% |   3.286T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1266x |   3.908 ms | 0.55% |   3.898 ms | 0.55% |  17.629T |         |            |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    366x |   6.733 ms | 1.61% |   6.709 ms | 1.62% |   2.561T |    366x |   6.747 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    372x |   6.812 ms | 1.41% |   6.788 ms | 1.41% |   2.531T |    372x |   6.834 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    332x |   7.080 ms | 1.86% |   7.056 ms | 1.87% |   2.435T |    332x |   7.098 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    348x |   8.154 ms | 0.63% |   8.130 ms | 0.64% |   2.113T |    348x |   8.126 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    406x |  11.826 ms | 0.36% |  11.802 ms | 0.36% |   1.456T |    406x |  11.861 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    338x |  12.654 ms | 0.60% |  12.630 ms | 0.60% |   1.360T |    338x |  12.636 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    544x |  27.552 ms | 0.68% |  27.528 ms | 0.68% |   2.496T |    544x |  27.597 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    320x |  11.848 ms | 0.75% |  11.826 ms | 0.75% |   1.453T |    320x |  11.823 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    330x |  11.872 ms | 0.72% |  11.851 ms | 0.73% |   1.450T |    330x |  11.846 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    322x |  12.009 ms | 0.75% |  11.987 ms | 0.75% |   1.433T |    322x |  11.986 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    664x |  18.713 ms | 1.16% |  18.692 ms | 1.16% | 919.126G |    664x |  18.699 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    369x |  40.711 ms | 0.17% |  40.689 ms | 0.17% | 422.219G |    369x |  40.684 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    291x |  51.574 ms | 0.13% |  51.553 ms | 0.13% | 333.250G |    291x |  51.539 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    313x |  47.906 ms | 0.24% |  47.884 ms | 0.24% |   1.435T |    313x |  47.878 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    390x |   1.038 ms | 0.57% |   1.003 ms | 0.20% |  17.125T |    523x | 994.002 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    486x |   1.037 ms | 0.25% |   1.002 ms | 0.21% |  17.143T |    524x | 993.987 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    490x |   1.038 ms | 0.34% |   1.002 ms | 0.20% |  17.141T |    522x | 993.974 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    438x |   1.039 ms | 0.24% |   1.005 ms | 0.20% |  17.092T |    521x | 996.572 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    378x |   1.040 ms | 0.24% |   1.005 ms | 0.20% |  17.092T |    521x | 997.252 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    310x |   1.027 ms | 0.22% | 991.651 us | 0.15% |  17.325T |    530x | 984.114 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    364x |   3.779 ms | 0.17% |   3.745 ms | 0.17% |  18.350T |    364x |   3.735 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    396x | 778.484 us | 0.78% | 749.467 us | 0.25% |  22.923T |    695x | 746.549 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    372x | 778.169 us | 0.28% | 749.691 us | 0.26% |  22.916T |    698x | 746.672 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    360x | 778.241 us | 0.34% | 749.560 us | 0.24% |  22.920T |    694x | 747.297 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    460x | 779.781 us | 0.31% | 750.455 us | 0.24% |  22.893T |    696x | 747.466 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    506x | 779.186 us | 0.26% | 750.613 us | 0.25% |  22.888T |    694x | 746.931 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    338x | 764.609 us | 0.26% | 736.080 us | 0.23% |  23.340T |    711x | 728.371 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    358x |   2.826 ms | 0.20% |   2.798 ms | 0.20% |  24.556T |    358x |   2.788 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    312x |   1.547 ms | 0.19% |   1.495 ms | 0.14% |  11.491T |    353x |   1.481 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    330x |   1.547 ms | 0.20% |   1.495 ms | 0.14% |  11.493T |    353x |   1.481 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    346x |   1.546 ms | 0.19% |   1.495 ms | 0.14% |  11.494T |    352x |   1.481 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    386x |   1.548 ms | 0.19% |   1.496 ms | 0.15% |  11.481T |    386x |   1.482 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    340x |   1.174 ms | 0.25% |   1.122 ms | 0.20% |  15.312T |    472x |   1.108 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    332x |   1.156 ms | 0.22% |   1.103 ms | 0.14% |  15.572T |    479x |   1.089 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    312x |   5.494 ms | 0.11% |   5.443 ms | 0.11% |  12.625T |    312x |   5.427 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    654x |  10.400 ms | 0.25% |  10.384 ms | 0.25% |   1.654T |    654x |  10.359 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    316x |  10.379 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    316x |  10.359 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    320x |  10.380 ms | 0.04% |  10.363 ms | 0.01% |   1.658T |    320x |  10.359 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    400x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    400x |  10.359 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    304x |  10.379 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    304x |  10.359 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    330x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    330x |  10.359 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    362x |  41.412 ms | 0.01% |  41.395 ms | 0.01% |   1.660T |    362x |  41.390 ms |
