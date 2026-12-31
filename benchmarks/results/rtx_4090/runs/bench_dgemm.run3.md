# Devices

## [0] `NVIDIA GeForce RTX 4090`
* SM Version: 890 (PTX Version: 890)
* Number of SMs: 128
* SM Default Clock Rate: 2535 MHz
* Global Memory: 23726 MiB Free / 24125 MiB Total
* Global Memory Bus Peak: 1008 GB/sec (384-bit DDR @10501MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 73728 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.726837ms GPU, 1.752968ms CPU, 0.53s total GPU, 0.56s total wall, 308x 
Pass: Batch: 1.722891ms GPU, 0.53s total GPU, 0.53s total wall, 308x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 13.776463ms GPU, 13.804116ms CPU, 4.68s total GPU, 4.71s total wall, 340x 
Pass: Batch: 13.775706ms GPU, 4.68s total GPU, 4.68s total wall, 340x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 110.308804ms GPU, 110.341028ms CPU, 15.00s total GPU, 15.01s total wall, 136x 
Pass: Batch: 110.075548ms GPU, 14.97s total GPU, 14.97s total wall, 136x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.727843ms GPU, 1.755994ms CPU, 0.57s total GPU, 0.60s total wall, 328x 
Pass: Batch: 1.723142ms GPU, 0.57s total GPU, 0.57s total wall, 328x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 13.775769ms GPU, 13.804547ms CPU, 4.49s total GPU, 4.52s total wall, 326x 
Pass: Batch: 13.774662ms GPU, 4.49s total GPU, 4.49s total wall, 326x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 110.083943ms GPU, 110.117871ms CPU, 15.08s total GPU, 15.09s total wall, 137x 
Pass: Batch: 110.088816ms GPU, 15.08s total GPU, 15.08s total wall, 137x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.727307ms GPU, 1.754743ms CPU, 0.68s total GPU, 0.72s total wall, 392x 
Pass: Batch: 1.723154ms GPU, 0.68s total GPU, 0.68s total wall, 392x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 13.776087ms GPU, 13.805085ms CPU, 6.56s total GPU, 6.60s total wall, 476x 
Pass: Batch: 13.775838ms GPU, 6.56s total GPU, 6.56s total wall, 476x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 110.081093ms GPU, 110.114699ms CPU, 15.08s total GPU, 15.09s total wall, 137x 
Pass: Batch: 110.076417ms GPU, 15.08s total GPU, 15.08s total wall, 137x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.727934ms GPU, 1.754486ms CPU, 0.55s total GPU, 0.58s total wall, 318x 
Pass: Batch: 1.723460ms GPU, 0.55s total GPU, 0.55s total wall, 318x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.727880ms GPU, 1.755604ms CPU, 0.57s total GPU, 0.61s total wall, 332x 
Pass: Batch: 1.723367ms GPU, 0.57s total GPU, 0.57s total wall, 332x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.779379ms GPU, 1.818005ms CPU, 0.81s total GPU, 0.86s total wall, 454x 
Pass: Batch: 1.750273ms GPU, 0.79s total GPU, 0.79s total wall, 454x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.993827ms GPU, 14.033719ms CPU, 5.79s total GPU, 5.84s total wall, 414x 
Pass: Batch: 13.967697ms GPU, 5.78s total GPU, 5.78s total wall, 414x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.973120ms GPU, 111.022536ms CPU, 15.09s total GPU, 15.11s total wall, 136x 
Pass: Batch: 110.929921ms GPU, 15.09s total GPU, 15.09s total wall, 136x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.780411ms GPU, 1.817376ms CPU, 0.69s total GPU, 0.73s total wall, 388x 
Pass: Batch: 1.750251ms GPU, 0.68s total GPU, 0.68s total wall, 388x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.993260ms GPU, 14.032947ms CPU, 6.91s total GPU, 6.97s total wall, 494x 
Pass: Batch: 13.966875ms GPU, 6.90s total GPU, 6.90s total wall, 494x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.711894ms GPU, 110.759252ms CPU, 15.06s total GPU, 15.07s total wall, 136x 
Pass: Batch: 110.667933ms GPU, 15.05s total GPU, 15.05s total wall, 136x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.777780ms GPU, 1.818420ms CPU, 0.57s total GPU, 0.60s total wall, 320x 
Pass: Batch: 1.747325ms GPU, 0.56s total GPU, 0.56s total wall, 320x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.964302ms GPU, 14.004863ms CPU, 8.80s total GPU, 8.86s total wall, 630x 
Pass: Batch: 13.937908ms GPU, 8.78s total GPU, 8.78s total wall, 630x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.969845ms GPU, 111.015759ms CPU, 15.09s total GPU, 15.11s total wall, 136x 
Pass: Batch: 110.924400ms GPU, 15.09s total GPU, 15.09s total wall, 136x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.780893ms GPU, 1.817749ms CPU, 0.71s total GPU, 0.76s total wall, 400x 
Pass: Batch: 1.750536ms GPU, 0.70s total GPU, 0.70s total wall, 400x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.780800ms GPU, 1.818133ms CPU, 0.95s total GPU, 1.01s total wall, 532x 
Pass: Batch: 1.750669ms GPU, 0.93s total GPU, 0.93s total wall, 532x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.438588ms GPU, 0.514839ms CPU, 0.17s total GPU, 0.22s total wall, 380x 
Pass: Batch: 0.418679ms GPU, 0.52s total GPU, 0.52s total wall, 1245x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.223462ms GPU, 2.299153ms CPU, 1.47s total GPU, 1.57s total wall, 662x 
Pass: Batch: 2.213288ms GPU, 1.47s total GPU, 1.47s total wall, 662x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.887745ms GPU, 11.964419ms CPU, 9.37s total GPU, 9.49s total wall, 788x 
Pass: Batch: 11.860376ms GPU, 9.35s total GPU, 9.35s total wall, 788x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.440628ms GPU, 0.516983ms CPU, 0.21s total GPU, 0.28s total wall, 480x 
Pass: Batch: 0.418805ms GPU, 0.52s total GPU, 0.52s total wall, 1241x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.218037ms GPU, 2.296723ms CPU, 0.95s total GPU, 1.02s total wall, 430x 
Pass: Batch: 2.206501ms GPU, 0.95s total GPU, 0.95s total wall, 430x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.872909ms GPU, 11.950106ms CPU, 6.70s total GPU, 6.78s total wall, 564x 
Pass: Batch: 11.857849ms GPU, 6.69s total GPU, 6.69s total wall, 564x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.440439ms GPU, 0.516381ms CPU, 0.21s total GPU, 0.27s total wall, 466x 
Pass: Batch: 0.418661ms GPU, 0.52s total GPU, 0.52s total wall, 1238x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.218730ms GPU, 2.298592ms CPU, 1.20s total GPU, 1.28s total wall, 540x 
Pass: Batch: 2.207044ms GPU, 1.19s total GPU, 1.19s total wall, 540x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.870093ms GPU, 11.948811ms CPU, 9.28s total GPU, 9.41s total wall, 782x 
Pass: Batch: 11.860006ms GPU, 9.27s total GPU, 9.27s total wall, 782x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.440901ms GPU, 0.517463ms CPU, 0.25s total GPU, 0.34s total wall, 576x 
Pass: Batch: 0.419446ms GPU, 0.52s total GPU, 0.52s total wall, 1241x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.440766ms GPU, 0.517102ms CPU, 0.22s total GPU, 0.29s total wall, 490x 
Pass: Batch: 0.419463ms GPU, 0.52s total GPU, 0.52s total wall, 1238x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.413908ms GPU, 0.477671ms CPU, 0.16s total GPU, 0.21s total wall, 388x 
Pass: Batch: 0.375580ms GPU, 0.51s total GPU, 0.51s total wall, 1352x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.053377ms GPU, 2.120971ms CPU, 1.03s total GPU, 1.10s total wall, 502x 
Pass: Batch: 2.043289ms GPU, 1.03s total GPU, 1.03s total wall, 502x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 10.994981ms GPU, 11.063886ms CPU, 9.32s total GPU, 9.45s total wall, 848x 
Pass: Batch: 10.992412ms GPU, 9.32s total GPU, 9.32s total wall, 848x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.416101ms GPU, 0.481447ms CPU, 0.14s total GPU, 0.19s total wall, 336x 
Pass: Batch: 0.377779ms GPU, 0.51s total GPU, 0.51s total wall, 1352x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.054740ms GPU, 2.121732ms CPU, 1.33s total GPU, 1.42s total wall, 646x 
Pass: Batch: 2.043679ms GPU, 1.32s total GPU, 1.32s total wall, 646x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 11.030176ms GPU, 11.098962ms CPU, 10.85s total GPU, 11.00s total wall, 984x 
Pass: Batch: 10.994706ms GPU, 10.82s total GPU, 10.82s total wall, 984x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.414488ms GPU, 0.479025ms CPU, 0.20s total GPU, 0.26s total wall, 472x 
Pass: Batch: 0.375803ms GPU, 0.51s total GPU, 0.51s total wall, 1359x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.054631ms GPU, 2.122878ms CPU, 0.67s total GPU, 0.72s total wall, 328x 
Pass: Batch: 2.043754ms GPU, 0.67s total GPU, 0.67s total wall, 328x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 10.999843ms GPU, 11.068306ms CPU, 6.07s total GPU, 6.15s total wall, 552x 
Pass: Batch: 10.993503ms GPU, 6.07s total GPU, 6.07s total wall, 552x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.414397ms GPU, 0.479657ms CPU, 0.19s total GPU, 0.25s total wall, 454x 
Pass: Batch: 0.375755ms GPU, 0.51s total GPU, 0.51s total wall, 1359x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.414038ms GPU, 0.478828ms CPU, 0.13s total GPU, 0.17s total wall, 312x 
Pass: Batch: 0.375581ms GPU, 0.51s total GPU, 0.51s total wall, 1349x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.361328ms GPU, 0.375683ms CPU, 0.29s total GPU, 0.35s total wall, 806x 
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.595286ms GPU, 1.609639ms CPU, 1.94s total GPU, 2.02s total wall, 1216x 
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 8.211470ms GPU, 8.227230ms CPU, 12.53s total GPU, 12.64s total wall, 1526x 
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.373101ms GPU, 0.388225ms CPU, 0.39s total GPU, 0.47s total wall, 1054x 
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.586228ms GPU, 1.600743ms CPU, 1.45s total GPU, 1.51s total wall, 914x 
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 8.223569ms GPU, 8.239673ms CPU, 13.22s total GPU, 13.33s total wall, 1608x 
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.365989ms GPU, 0.380987ms CPU, 0.33s total GPU, 0.39s total wall, 892x 
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.598014ms GPU, 1.612430ms CPU, 1.69s total GPU, 1.76s total wall, 1058x 
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 8.226729ms GPU, 8.242307ms CPU, 11.85s total GPU, 11.94s total wall, 1440x 
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 41.989649ms GPU, 42.003029ms CPU, 14.99s total GPU, 15.02s total wall, 357x 
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 43.548121ms GPU, 43.562401ms CPU, 14.98s total GPU, 15.01s total wall, 344x 
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 2.462705ms GPU, 2.499303ms CPU, 1.63s total GPU, 1.70s total wall, 662x 
Pass: Batch: 2.445360ms GPU, 1.62s total GPU, 1.62s total wall, 662x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 19.222583ms GPU, 19.262924ms CPU, 10.11s total GPU, 10.16s total wall, 526x 
Pass: Batch: 19.229700ms GPU, 10.11s total GPU, 10.12s total wall, 526x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 153.265671ms GPU, 153.319040ms CPU, 15.02s total GPU, 15.03s total wall, 98x 
Pass: Batch: 153.253762ms GPU, 15.02s total GPU, 15.02s total wall, 98x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 2.463132ms GPU, 2.499817ms CPU, 1.65s total GPU, 1.72s total wall, 670x 
Pass: Batch: 2.449414ms GPU, 1.64s total GPU, 1.64s total wall, 670x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 19.225215ms GPU, 19.265718ms CPU, 10.00s total GPU, 10.04s total wall, 520x 
Pass: Batch: 19.232412ms GPU, 10.00s total GPU, 10.00s total wall, 520x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 153.720686ms GPU, 153.769142ms CPU, 15.06s total GPU, 15.07s total wall, 98x 
Pass: Batch: 153.808028ms GPU, 15.07s total GPU, 15.07s total wall, 98x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 2.448963ms GPU, 2.485342ms CPU, 0.95s total GPU, 0.99s total wall, 388x 
Pass: Batch: 2.445848ms GPU, 0.95s total GPU, 0.95s total wall, 388x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 19.221125ms GPU, 19.260371ms CPU, 11.23s total GPU, 11.28s total wall, 584x 
Pass: Batch: 19.210353ms GPU, 11.22s total GPU, 11.22s total wall, 584x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 153.114979ms GPU, 153.163607ms CPU, 15.01s total GPU, 15.02s total wall, 98x 
Pass: Batch: 153.152534ms GPU, 15.01s total GPU, 15.01s total wall, 98x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 10.129330ms GPU, 10.169230ms CPU, 3.97s total GPU, 4.01s total wall, 392x 
Pass: Batch: 10.087487ms GPU, 3.95s total GPU, 3.95s total wall, 392x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 11.165982ms GPU, 11.203378ms CPU, 3.55s total GPU, 3.58s total wall, 318x 
Pass: Batch: 11.123889ms GPU, 3.54s total GPU, 3.54s total wall, 318x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.531345ms GPU, 1.558163ms CPU, 0.55s total GPU, 0.59s total wall, 362x 
Pass: Batch: 1.527743ms GPU, 0.55s total GPU, 0.55s total wall, 362x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 12.171066ms GPU, 12.198336ms CPU, 4.02s total GPU, 4.04s total wall, 330x 
Pass: Batch: 12.169117ms GPU, 4.02s total GPU, 4.02s total wall, 330x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 97.973266ms GPU, 98.005914ms CPU, 14.99s total GPU, 15.00s total wall, 153x 
Pass: Batch: 97.970428ms GPU, 14.99s total GPU, 14.99s total wall, 153x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.530085ms GPU, 1.556578ms CPU, 0.51s total GPU, 0.55s total wall, 336x 
Pass: Batch: 1.527260ms GPU, 0.52s total GPU, 0.52s total wall, 342x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 12.140875ms GPU, 12.171426ms CPU, 5.03s total GPU, 5.06s total wall, 414x 
Pass: Batch: 12.142381ms GPU, 5.03s total GPU, 5.03s total wall, 414x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 97.770945ms GPU, 97.791617ms CPU, 15.06s total GPU, 15.07s total wall, 154x 
Pass: Batch: 97.790624ms GPU, 15.06s total GPU, 15.06s total wall, 154x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.526951ms GPU, 1.554540ms CPU, 0.93s total GPU, 0.99s total wall, 610x 
Pass: Batch: 1.524122ms GPU, 0.93s total GPU, 0.93s total wall, 610x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 12.142149ms GPU, 12.171495ms CPU, 4.35s total GPU, 4.38s total wall, 358x 
Pass: Batch: 12.142615ms GPU, 4.35s total GPU, 4.35s total wall, 358x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 97.788561ms GPU, 97.819726ms CPU, 15.06s total GPU, 15.07s total wall, 154x 
Pass: Batch: 97.791029ms GPU, 15.06s total GPU, 15.06s total wall, 154x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.526883ms GPU, 1.554550ms CPU, 0.55s total GPU, 0.58s total wall, 360x 
Pass: Batch: 1.524102ms GPU, 0.55s total GPU, 0.55s total wall, 360x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.526923ms GPU, 1.555172ms CPU, 0.81s total GPU, 0.86s total wall, 528x 
Pass: Batch: 1.524137ms GPU, 0.80s total GPU, 0.80s total wall, 528x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.227507ms GPU, 0.281988ms CPU, 0.09s total GPU, 0.14s total wall, 396x 
Pass: Batch: 0.192082ms GPU, 1.48s total GPU, 1.48s total wall, 7707x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.158047ms GPU, 1.216250ms CPU, 0.64s total GPU, 0.71s total wall, 552x 
Pass: Batch: 1.141979ms GPU, 0.63s total GPU, 0.63s total wall, 552x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.749854ms GPU, 6.806704ms CPU, 4.21s total GPU, 4.30s total wall, 624x 
Pass: Batch: 6.755899ms GPU, 4.22s total GPU, 4.22s total wall, 624x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.227635ms GPU, 0.283057ms CPU, 0.08s total GPU, 0.13s total wall, 358x 
Pass: Batch: 0.191340ms GPU, 1.48s total GPU, 1.48s total wall, 7746x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.149475ms GPU, 1.203738ms CPU, 0.45s total GPU, 0.49s total wall, 388x 
Pass: Batch: 1.131974ms GPU, 0.52s total GPU, 0.52s total wall, 460x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.545194ms GPU, 6.602073ms CPU, 3.39s total GPU, 3.46s total wall, 518x 
Pass: Batch: 6.540972ms GPU, 3.39s total GPU, 3.39s total wall, 518x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.227709ms GPU, 0.283253ms CPU, 0.09s total GPU, 0.15s total wall, 416x 
Pass: Batch: 0.191802ms GPU, 1.49s total GPU, 1.49s total wall, 7746x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.152526ms GPU, 1.208573ms CPU, 0.37s total GPU, 0.41s total wall, 318x 
Pass: Batch: 1.135981ms GPU, 0.52s total GPU, 0.52s total wall, 458x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.680638ms GPU, 6.737385ms CPU, 2.99s total GPU, 3.05s total wall, 448x 
Pass: Batch: 6.685861ms GPU, 3.00s total GPU, 3.00s total wall, 448x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.228470ms GPU, 0.284427ms CPU, 0.09s total GPU, 0.14s total wall, 388x 
Pass: Batch: 0.192753ms GPU, 1.49s total GPU, 1.49s total wall, 7707x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.228539ms GPU, 0.283666ms CPU, 0.10s total GPU, 0.16s total wall, 458x 
Pass: Batch: 0.192567ms GPU, 1.48s total GPU, 1.48s total wall, 7671x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.483191ms GPU, 0.585016ms CPU, 0.18s total GPU, 0.24s total wall, 364x 
Pass: Batch: 0.443562ms GPU, 0.51s total GPU, 0.51s total wall, 1142x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.093815ms GPU, 2.191143ms CPU, 0.93s total GPU, 1.01s total wall, 446x 
Pass: Batch: 2.077400ms GPU, 0.93s total GPU, 0.93s total wall, 446x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.934798ms GPU, 11.034202ms CPU, 10.52s total GPU, 10.69s total wall, 962x 
Pass: Batch: 10.934414ms GPU, 10.52s total GPU, 10.52s total wall, 962x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.895281ms GPU, 1.993605ms CPU, 0.86s total GPU, 0.94s total wall, 454x 
Pass: Batch: 1.856264ms GPU, 0.84s total GPU, 0.84s total wall, 454x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 14.385977ms GPU, 14.485347ms CPU, 6.73s total GPU, 6.81s total wall, 468x 
Pass: Batch: 14.307503ms GPU, 6.70s total GPU, 6.70s total wall, 468x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 112.810359ms GPU, 112.920741ms CPU, 15.00s total GPU, 15.03s total wall, 133x 
Pass: Batch: 112.745135ms GPU, 15.00s total GPU, 15.00s total wall, 133x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.887432ms GPU, 1.985642ms CPU, 0.85s total GPU, 0.92s total wall, 448x 
Pass: Batch: 1.848469ms GPU, 0.83s total GPU, 0.83s total wall, 448x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 14.340201ms GPU, 14.438452ms CPU, 8.12s total GPU, 8.21s total wall, 566x 
Pass: Batch: 14.271533ms GPU, 8.08s total GPU, 8.08s total wall, 566x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 112.806244ms GPU, 112.932967ms CPU, 15.00s total GPU, 15.03s total wall, 133x 
Pass: Batch: 112.741319ms GPU, 14.99s total GPU, 15.00s total wall, 133x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.887275ms GPU, 1.985403ms CPU, 0.96s total GPU, 1.04s total wall, 508x 
Pass: Batch: 1.848387ms GPU, 0.94s total GPU, 0.94s total wall, 508x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.887206ms GPU, 1.985582ms CPU, 0.61s total GPU, 0.67s total wall, 324x 
Pass: Batch: 1.848437ms GPU, 0.60s total GPU, 0.60s total wall, 324x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 1.333928ms GPU, 1.376727ms CPU, 0.45s total GPU, 0.49s total wall, 338x 
Pass: Batch: 1.326349ms GPU, 0.53s total GPU, 0.53s total wall, 400x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 9.397079ms GPU, 9.442039ms CPU, 5.75s total GPU, 5.81s total wall, 612x 
Pass: Batch: 9.420233ms GPU, 5.77s total GPU, 5.77s total wall, 612x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 70.200098ms GPU, 70.251560ms CPU, 15.02s total GPU, 15.04s total wall, 214x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (213 < 214)
Pass: Batch: 70.425787ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 1.348514ms GPU, 1.391386ms CPU, 0.63s total GPU, 0.68s total wall, 464x 
Pass: Batch: 1.358908ms GPU, 0.63s total GPU, 0.63s total wall, 464x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 9.466716ms GPU, 9.511191ms CPU, 5.15s total GPU, 5.20s total wall, 544x 
Pass: Batch: 9.494795ms GPU, 5.17s total GPU, 5.17s total wall, 544x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 70.408677ms GPU, 70.462590ms CPU, 15.00s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.533464ms GPU, 15.02s total GPU, 15.02s total wall, 213x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 1.365412ms GPU, 1.410273ms CPU, 1.14s total GPU, 1.24s total wall, 838x 
Pass: Batch: 1.356100ms GPU, 1.14s total GPU, 1.14s total wall, 838x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 9.475655ms GPU, 9.521791ms CPU, 5.67s total GPU, 5.72s total wall, 598x 
Pass: Batch: 9.504578ms GPU, 5.68s total GPU, 5.68s total wall, 598x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 70.455081ms GPU, 70.511996ms CPU, 15.01s total GPU, 15.03s total wall, 213x 
Pass: Batch: 70.566797ms GPU, 15.03s total GPU, 15.03s total wall, 213x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.357883ms GPU, 4.401916ms CPU, 1.43s total GPU, 1.47s total wall, 328x 
Pass: Batch: 4.319401ms GPU, 1.42s total GPU, 1.42s total wall, 328x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.764216ms GPU, 4.806600ms CPU, 1.63s total GPU, 1.67s total wall, 342x 
Pass: Batch: 4.725194ms GPU, 1.62s total GPU, 1.62s total wall, 342x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.303787ms GPU, 0.373128ms CPU, 0.09s total GPU, 0.14s total wall, 308x 
Pass: Batch: 0.265057ms GPU, 0.50s total GPU, 0.50s total wall, 1890x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.492938ms GPU, 1.559918ms CPU, 0.53s total GPU, 0.58s total wall, 354x 
Pass: Batch: 1.478931ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.454397ms GPU, 8.521426ms CPU, 6.02s total GPU, 6.12s total wall, 712x 
Pass: Batch: 8.445541ms GPU, 6.01s total GPU, 6.01s total wall, 712x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.301872ms GPU, 0.368053ms CPU, 0.11s total GPU, 0.15s total wall, 350x 
Pass: Batch: 0.264732ms GPU, 0.50s total GPU, 0.50s total wall, 1896x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.492641ms GPU, 1.559242ms CPU, 0.66s total GPU, 0.72s total wall, 442x 
Pass: Batch: 1.478542ms GPU, 0.65s total GPU, 0.65s total wall, 442x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.447529ms GPU, 8.518235ms CPU, 4.60s total GPU, 4.68s total wall, 544x 
Pass: Batch: 8.440322ms GPU, 4.59s total GPU, 4.59s total wall, 544x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.302160ms GPU, 0.369166ms CPU, 0.17s total GPU, 0.25s total wall, 558x 
Pass: Batch: 0.264815ms GPU, 0.50s total GPU, 0.50s total wall, 1889x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.493114ms GPU, 1.559246ms CPU, 0.51s total GPU, 0.56s total wall, 342x 
Pass: Batch: 1.478891ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.447570ms GPU, 8.515446ms CPU, 4.49s total GPU, 4.57s total wall, 532x 
Pass: Batch: 8.442595ms GPU, 4.49s total GPU, 4.49s total wall, 532x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.301952ms GPU, 0.368632ms CPU, 0.11s total GPU, 0.16s total wall, 366x 
Pass: Batch: 0.265623ms GPU, 0.50s total GPU, 0.50s total wall, 1896x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.301638ms GPU, 0.368397ms CPU, 0.11s total GPU, 0.15s total wall, 352x 
Pass: Batch: 0.265081ms GPU, 0.50s total GPU, 0.50s total wall, 1897x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.331134ms GPU, 0.411335ms CPU, 0.15s total GPU, 0.21s total wall, 440x 
Pass: Batch: 0.309590ms GPU, 0.52s total GPU, 0.52s total wall, 1674x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.657307ms GPU, 1.735535ms CPU, 0.63s total GPU, 0.68s total wall, 378x 
Pass: Batch: 1.643344ms GPU, 0.62s total GPU, 0.62s total wall, 378x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.352565ms GPU, 9.432579ms CPU, 8.21s total GPU, 8.35s total wall, 878x 
Pass: Batch: 9.347362ms GPU, 8.21s total GPU, 8.21s total wall, 878x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.330983ms GPU, 0.410083ms CPU, 0.14s total GPU, 0.21s total wall, 436x 
Pass: Batch: 0.309538ms GPU, 0.52s total GPU, 0.52s total wall, 1668x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.658291ms GPU, 1.735942ms CPU, 0.80s total GPU, 0.87s total wall, 482x 
Pass: Batch: 1.644572ms GPU, 0.79s total GPU, 0.79s total wall, 482x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.349192ms GPU, 9.430736ms CPU, 9.18s total GPU, 9.34s total wall, 982x 
Pass: Batch: 9.348289ms GPU, 9.18s total GPU, 9.18s total wall, 982x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.331535ms GPU, 0.416802ms CPU, 0.12s total GPU, 0.17s total wall, 352x 
Pass: Batch: 0.309967ms GPU, 0.52s total GPU, 0.52s total wall, 1668x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.658053ms GPU, 1.737235ms CPU, 0.74s total GPU, 0.81s total wall, 446x 
Pass: Batch: 1.644181ms GPU, 0.73s total GPU, 0.73s total wall, 446x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.330820ms GPU, 9.413108ms CPU, 6.96s total GPU, 7.08s total wall, 746x 
Pass: Batch: 9.323446ms GPU, 6.96s total GPU, 6.96s total wall, 746x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.331181ms GPU, 0.411807ms CPU, 0.14s total GPU, 0.21s total wall, 432x 
Pass: Batch: 0.309877ms GPU, 0.52s total GPU, 0.52s total wall, 1674x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.330584ms GPU, 0.410296ms CPU, 0.18s total GPU, 0.26s total wall, 538x 
Pass: Batch: 0.309285ms GPU, 0.52s total GPU, 0.52s total wall, 1674x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.382941ms GPU, 0.397046ms CPU, 0.31s total GPU, 0.37s total wall, 816x 
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.626638ms GPU, 1.642026ms CPU, 1.96s total GPU, 2.04s total wall, 1202x 
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 8.312027ms GPU, 8.328825ms CPU, 13.30s total GPU, 13.41s total wall, 1600x 
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.396025ms GPU, 0.410984ms CPU, 0.40s total GPU, 0.48s total wall, 1020x 
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.623393ms GPU, 1.638507ms CPU, 2.18s total GPU, 2.27s total wall, 1342x 
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 8.330187ms GPU, 8.346355ms CPU, 13.34s total GPU, 13.46s total wall, 1602x 
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.392654ms GPU, 0.407688ms CPU, 0.51s total GPU, 0.60s total wall, 1296x 
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.629868ms GPU, 1.645142ms CPU, 2.11s total GPU, 2.20s total wall, 1296x 
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 8.286486ms GPU, 8.302988ms CPU, 12.60s total GPU, 12.70s total wall, 1520x 
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 50.024558ms GPU, 50.042426ms CPU, 15.01s total GPU, 15.03s total wall, 300x 
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 51.695719ms GPU, 51.713123ms CPU, 14.99s total GPU, 15.02s total wall, 290x 
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.258470ms GPU, 0.326448ms CPU, 0.14s total GPU, 0.21s total wall, 528x 
Pass: Batch: 0.237226ms GPU, 0.52s total GPU, 0.52s total wall, 2177x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.327191ms GPU, 1.395754ms CPU, 0.50s total GPU, 0.55s total wall, 376x 
Pass: Batch: 1.310533ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.663407ms GPU, 7.732924ms CPU, 5.10s total GPU, 5.20s total wall, 666x 
Pass: Batch: 7.653943ms GPU, 5.10s total GPU, 5.10s total wall, 666x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.258047ms GPU, 0.326743ms CPU, 0.13s total GPU, 0.20s total wall, 492x 
Pass: Batch: 0.236043ms GPU, 0.52s total GPU, 0.52s total wall, 2187x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.326213ms GPU, 1.394972ms CPU, 0.58s total GPU, 0.64s total wall, 434x 
Pass: Batch: 1.309222ms GPU, 0.57s total GPU, 0.57s total wall, 434x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.662285ms GPU, 7.733005ms CPU, 4.97s total GPU, 5.06s total wall, 648x 
Pass: Batch: 7.654889ms GPU, 4.96s total GPU, 4.96s total wall, 648x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.258142ms GPU, 0.326965ms CPU, 0.10s total GPU, 0.15s total wall, 376x 
Pass: Batch: 0.237167ms GPU, 0.51s total GPU, 0.51s total wall, 2168x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.326952ms GPU, 1.394784ms CPU, 0.48s total GPU, 0.53s total wall, 360x 
Pass: Batch: 1.310258ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.669874ms GPU, 7.738125ms CPU, 6.57s total GPU, 6.69s total wall, 856x 
Pass: Batch: 7.653176ms GPU, 6.55s total GPU, 6.55s total wall, 856x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.257078ms GPU, 0.324135ms CPU, 0.18s total GPU, 0.28s total wall, 712x 
Pass: Batch: 0.236641ms GPU, 0.52s total GPU, 0.52s total wall, 2196x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.256671ms GPU, 0.323658ms CPU, 0.11s total GPU, 0.16s total wall, 410x 
Pass: Batch: 0.236192ms GPU, 0.52s total GPU, 0.52s total wall, 2196x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.509207ms GPU, 0.618275ms CPU, 0.24s total GPU, 0.33s total wall, 478x 
Pass: Batch: 0.490201ms GPU, 0.52s total GPU, 0.52s total wall, 1061x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.239095ms GPU, 2.347146ms CPU, 1.08s total GPU, 1.17s total wall, 484x 
Pass: Batch: 2.220480ms GPU, 1.07s total GPU, 1.08s total wall, 484x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.794916ms GPU, 11.913711ms CPU, 9.27s total GPU, 9.43s total wall, 786x 
Pass: Batch: 11.787577ms GPU, 9.27s total GPU, 9.27s total wall, 786x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.506641ms GPU, 0.616256ms CPU, 0.19s total GPU, 0.26s total wall, 372x 
Pass: Batch: 0.487691ms GPU, 0.52s total GPU, 0.52s total wall, 1068x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.239028ms GPU, 2.347655ms CPU, 0.82s total GPU, 0.88s total wall, 364x 
Pass: Batch: 2.220690ms GPU, 0.81s total GPU, 0.81s total wall, 364x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.790525ms GPU, 11.905260ms CPU, 6.74s total GPU, 6.86s total wall, 572x 
Pass: Batch: 11.781165ms GPU, 6.74s total GPU, 6.74s total wall, 572x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.507337ms GPU, 0.617035ms CPU, 0.21s total GPU, 0.29s total wall, 420x 
Pass: Batch: 0.487637ms GPU, 0.52s total GPU, 0.52s total wall, 1068x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.239158ms GPU, 2.348192ms CPU, 0.95s total GPU, 1.03s total wall, 426x 
Pass: Batch: 2.221111ms GPU, 0.95s total GPU, 0.95s total wall, 426x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.789265ms GPU, 11.910149ms CPU, 10.80s total GPU, 10.99s total wall, 916x 
Pass: Batch: 11.782725ms GPU, 10.79s total GPU, 10.79s total wall, 916x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.920918ms GPU, 2.031826ms CPU, 0.60s total GPU, 0.66s total wall, 312x 
Pass: Batch: 1.886648ms GPU, 0.59s total GPU, 0.59s total wall, 312x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.919420ms GPU, 2.031525ms CPU, 0.63s total GPU, 0.69s total wall, 330x 
Pass: Batch: 1.884818ms GPU, 0.62s total GPU, 0.62s total wall, 330x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 9.465647ms GPU, 9.510217ms CPU, 5.40s total GPU, 5.45s total wall, 570x 
Pass: Batch: 9.499229ms GPU, 5.41s total GPU, 5.41s total wall, 570x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 9.030541ms GPU, 9.074775ms CPU, 5.26s total GPU, 5.31s total wall, 582x 
Pass: Batch: 9.044301ms GPU, 5.26s total GPU, 5.26s total wall, 582x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 9.091017ms GPU, 9.135630ms CPU, 5.42s total GPU, 5.48s total wall, 596x 
Pass: Batch: 9.117811ms GPU, 5.43s total GPU, 5.43s total wall, 596x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 10.868200ms GPU, 10.912954ms CPU, 8.30s total GPU, 8.38s total wall, 764x 
Pass: Batch: 10.886130ms GPU, 8.32s total GPU, 8.32s total wall, 764x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 14.605516ms GPU, 14.648838ms CPU, 11.33s total GPU, 11.41s total wall, 776x 
Pass: Batch: 14.608476ms GPU, 11.34s total GPU, 11.34s total wall, 776x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 13.215074ms GPU, 13.260530ms CPU, 8.40s total GPU, 8.47s total wall, 636x 
Pass: Batch: 13.210114ms GPU, 8.40s total GPU, 8.40s total wall, 636x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 38.272208ms GPU, 38.319657ms CPU, 14.96s total GPU, 15.00s total wall, 391x 
Pass: Batch: 38.277885ms GPU, 14.97s total GPU, 14.97s total wall, 391x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.856208ms GPU, 1.871517ms CPU, 2.23s total GPU, 2.32s total wall, 1204x 
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 5.108144ms GPU, 5.123308ms CPU, 7.70s total GPU, 7.80s total wall, 1508x 
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 16.247636ms GPU, 16.263236ms CPU, 14.95s total GPU, 15.01s total wall, 920x 
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 2.652088ms GPU, 2.667804ms CPU, 3.54s total GPU, 3.63s total wall, 1336x 
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 4.741257ms GPU, 4.756618ms CPU, 6.20s total GPU, 6.29s total wall, 1308x 
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 8.799483ms GPU, 8.815166ms CPU, 14.71s total GPU, 14.82s total wall, 1672x 
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 5.486650ms GPU, 5.502170ms CPU, 6.30s total GPU, 6.38s total wall, 1148x 
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 19.157778ms GPU, 19.196433ms CPU, 11.46s total GPU, 11.51s total wall, 598x 
Pass: Batch: 19.143876ms GPU, 11.45s total GPU, 11.45s total wall, 598x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 19.276174ms GPU, 19.315541ms CPU, 10.72s total GPU, 10.77s total wall, 556x 
Pass: Batch: 19.271383ms GPU, 10.71s total GPU, 10.72s total wall, 556x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 19.349821ms GPU, 19.388335ms CPU, 10.64s total GPU, 10.69s total wall, 550x 
Pass: Batch: 19.332837ms GPU, 10.63s total GPU, 10.63s total wall, 550x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 28.201024ms GPU, 28.241264ms CPU, 14.97s total GPU, 15.02s total wall, 531x 
Pass: Batch: 28.156325ms GPU, 14.95s total GPU, 14.95s total wall, 531x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 55.742521ms GPU, 55.786856ms CPU, 14.99s total GPU, 15.02s total wall, 269x 
Pass: Batch: 55.728275ms GPU, 14.99s total GPU, 14.99s total wall, 269x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 69.483171ms GPU, 69.526841ms CPU, 15.01s total GPU, 15.03s total wall, 216x 
Pass: Batch: 69.440839ms GPU, 15.00s total GPU, 15.00s total wall, 216x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 77.085430ms GPU, 77.132379ms CPU, 15.03s total GPU, 15.05s total wall, 195x 
Pass: Batch: 77.147935ms GPU, 15.04s total GPU, 15.04s total wall, 195x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.837142ms GPU, 13.865573ms CPU, 7.39s total GPU, 7.43s total wall, 534x 
Pass: Batch: 13.837502ms GPU, 7.39s total GPU, 7.39s total wall, 534x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.774120ms GPU, 13.803702ms CPU, 8.02s total GPU, 8.07s total wall, 582x 
Pass: Batch: 13.774352ms GPU, 8.02s total GPU, 8.02s total wall, 582x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.775289ms GPU, 13.805322ms CPU, 7.30s total GPU, 7.35s total wall, 530x 
Pass: Batch: 13.775630ms GPU, 7.30s total GPU, 7.30s total wall, 530x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.776310ms GPU, 13.804158ms CPU, 6.64s total GPU, 6.68s total wall, 482x 
Pass: Batch: 13.775481ms GPU, 6.64s total GPU, 6.64s total wall, 482x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.776761ms GPU, 13.805370ms CPU, 5.90s total GPU, 5.93s total wall, 428x 
Pass: Batch: 13.776547ms GPU, 5.90s total GPU, 5.90s total wall, 428x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.776960ms GPU, 13.805694ms CPU, 6.42s total GPU, 6.46s total wall, 466x 
Pass: Batch: 13.776449ms GPU, 6.42s total GPU, 6.42s total wall, 466x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 55.035598ms GPU, 55.068122ms CPU, 15.02s total GPU, 15.05s total wall, 273x 
Pass: Batch: 55.032288ms GPU, 15.02s total GPU, 15.02s total wall, 273x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.492864ms GPU, 1.558918ms CPU, 0.76s total GPU, 0.84s total wall, 512x 
Pass: Batch: 1.479760ms GPU, 0.76s total GPU, 0.76s total wall, 512x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.493445ms GPU, 1.559526ms CPU, 0.50s total GPU, 0.55s total wall, 336x 
Pass: Batch: 1.479349ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.493926ms GPU, 1.560065ms CPU, 0.52s total GPU, 0.57s total wall, 348x 
Pass: Batch: 1.474832ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.488910ms GPU, 1.554207ms CPU, 0.63s total GPU, 0.69s total wall, 426x 
Pass: Batch: 1.475841ms GPU, 0.63s total GPU, 0.63s total wall, 426x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.490040ms GPU, 1.555438ms CPU, 0.94s total GPU, 1.03s total wall, 630x 
Pass: Batch: 1.476244ms GPU, 0.93s total GPU, 0.93s total wall, 630x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.481790ms GPU, 1.549478ms CPU, 0.55s total GPU, 0.60s total wall, 370x 
Pass: Batch: 1.467173ms GPU, 0.54s total GPU, 0.54s total wall, 370x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.538109ms GPU, 5.604518ms CPU, 3.72s total GPU, 3.82s total wall, 672x 
Pass: Batch: 5.526874ms GPU, 3.71s total GPU, 3.71s total wall, 672x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.158943ms GPU, 1.215433ms CPU, 0.66s total GPU, 0.73s total wall, 566x 
Pass: Batch: 1.142618ms GPU, 0.65s total GPU, 0.65s total wall, 566x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.159102ms GPU, 1.214727ms CPU, 0.60s total GPU, 0.67s total wall, 518x 
Pass: Batch: 1.142760ms GPU, 0.59s total GPU, 0.59s total wall, 518x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.159176ms GPU, 1.215049ms CPU, 0.64s total GPU, 0.71s total wall, 550x 
Pass: Batch: 1.142736ms GPU, 0.63s total GPU, 0.63s total wall, 550x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.158745ms GPU, 1.215592ms CPU, 0.44s total GPU, 0.48s total wall, 376x 
Pass: Batch: 1.142683ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.159079ms GPU, 1.215951ms CPU, 0.60s total GPU, 0.66s total wall, 516x 
Pass: Batch: 1.142772ms GPU, 0.59s total GPU, 0.59s total wall, 516x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.150450ms GPU, 1.203823ms CPU, 0.88s total GPU, 0.97s total wall, 762x 
Pass: Batch: 1.133053ms GPU, 0.86s total GPU, 0.86s total wall, 762x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.280890ms GPU, 4.336375ms CPU, 3.37s total GPU, 3.47s total wall, 788x 
Pass: Batch: 4.264600ms GPU, 3.36s total GPU, 3.36s total wall, 788x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.094008ms GPU, 2.190257ms CPU, 0.72s total GPU, 0.78s total wall, 344x 
Pass: Batch: 2.077836ms GPU, 0.71s total GPU, 0.72s total wall, 344x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.093446ms GPU, 2.189595ms CPU, 0.92s total GPU, 0.99s total wall, 438x 
Pass: Batch: 2.077207ms GPU, 0.91s total GPU, 0.91s total wall, 438x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.093826ms GPU, 2.190389ms CPU, 1.07s total GPU, 1.16s total wall, 512x 
Pass: Batch: 2.077216ms GPU, 1.06s total GPU, 1.06s total wall, 512x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.093451ms GPU, 2.188791ms CPU, 0.77s total GPU, 0.83s total wall, 368x 
Pass: Batch: 2.077406ms GPU, 0.76s total GPU, 0.76s total wall, 368x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.607884ms GPU, 1.705271ms CPU, 0.76s total GPU, 0.83s total wall, 470x 
Pass: Batch: 1.591385ms GPU, 0.75s total GPU, 0.75s total wall, 470x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.601307ms GPU, 1.697748ms CPU, 0.64s total GPU, 0.71s total wall, 400x 
Pass: Batch: 1.583995ms GPU, 0.63s total GPU, 0.63s total wall, 400x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.860613ms GPU, 7.956087ms CPU, 3.32s total GPU, 3.39s total wall, 422x 
Pass: Batch: 7.844139ms GPU, 3.31s total GPU, 3.31s total wall, 422x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 4090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    308x |   1.753 ms | 0.25% |   1.727 ms | 0.11% |   1.244T |    308x |   1.723 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    340x |  13.804 ms | 0.04% |  13.776 ms | 0.03% |   1.247T |    340x |  13.776 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    136x | 110.341 ms | 0.23% | 110.309 ms | 0.23% |   1.246T |    136x | 110.076 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    328x |   1.756 ms | 0.49% |   1.728 ms | 0.17% |   1.243T |    328x |   1.723 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    326x |  13.805 ms | 0.02% |  13.776 ms | 0.01% |   1.247T |    326x |  13.775 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    137x | 110.118 ms | 0.01% | 110.084 ms | 0.01% |   1.248T |    137x | 110.089 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    392x |   1.755 ms | 0.35% |   1.727 ms | 0.12% |   1.243T |    392x |   1.723 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    476x |  13.805 ms | 0.02% |  13.776 ms | 0.01% |   1.247T |    476x |  13.776 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    137x | 110.115 ms | 0.01% | 110.081 ms | 0.01% |   1.249T |    137x | 110.076 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    318x |   1.754 ms | 0.27% |   1.728 ms | 0.17% |   1.243T |    318x |   1.723 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    332x |   1.756 ms | 0.33% |   1.728 ms | 0.17% |   1.243T |    332x |   1.723 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    454x |   1.818 ms | 0.39% |   1.779 ms | 0.05% |   1.207T |    454x |   1.750 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    414x |  14.034 ms | 0.02% |  13.994 ms | 0.01% |   1.228T |    414x |  13.968 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    136x | 111.023 ms | 0.01% | 110.973 ms | 0.00% |   1.238T |    136x | 110.930 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    388x |   1.817 ms | 0.22% |   1.780 ms | 0.05% |   1.206T |    388x |   1.750 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    494x |  14.033 ms | 0.05% |  13.993 ms | 0.01% |   1.228T |    494x |  13.967 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    136x | 110.759 ms | 0.01% | 110.712 ms | 0.00% |   1.241T |    136x | 110.668 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    320x |   1.818 ms | 0.57% |   1.778 ms | 0.05% |   1.208T |    320x |   1.747 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    630x |  14.005 ms | 0.08% |  13.964 ms | 0.01% |   1.230T |    630x |  13.938 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    136x | 111.016 ms | 0.01% | 110.970 ms | 0.00% |   1.239T |    136x | 110.924 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    400x |   1.818 ms | 0.18% |   1.781 ms | 0.05% |   1.206T |    400x |   1.751 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    532x |   1.818 ms | 0.27% |   1.781 ms | 0.05% |   1.206T |    532x |   1.751 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    380x | 514.839 us | 2.16% | 438.588 us | 0.25% |   4.896T |   1245x | 418.679 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    662x |   2.299 ms | 0.33% |   2.223 ms | 0.12% |   7.727T |    662x |   2.213 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    788x |  11.964 ms | 0.46% |  11.888 ms | 0.46% |  11.561T |    788x |  11.860 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    480x | 516.983 us | 1.93% | 440.628 us | 0.30% |   4.874T |   1241x | 418.805 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    430x |   2.297 ms | 0.54% |   2.218 ms | 0.11% |   7.746T |    430x |   2.207 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    564x |  11.950 ms | 0.43% |  11.873 ms | 0.43% |  11.576T |    564x |  11.858 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    466x | 516.381 us | 1.97% | 440.439 us | 0.30% |   4.876T |   1238x | 418.661 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    540x |   2.299 ms | 0.54% |   2.219 ms | 0.11% |   7.743T |    540x |   2.207 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    782x |  11.949 ms | 0.41% |  11.870 ms | 0.40% |  11.579T |    782x |  11.860 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    576x | 517.463 us | 2.01% | 440.901 us | 0.25% |   4.871T |   1241x | 419.446 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    490x | 517.102 us | 1.91% | 440.766 us | 0.24% |   4.872T |   1238x | 419.463 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    388x | 477.671 us | 2.05% | 413.908 us | 0.26% |   5.188T |   1352x | 375.580 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    502x |   2.121 ms | 0.58% |   2.053 ms | 0.10% |   8.367T |    502x |   2.043 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    848x |  11.064 ms | 0.40% |  10.995 ms | 0.40% |  12.500T |    848x |  10.992 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    336x | 481.447 us | 1.96% | 416.101 us | 0.25% |   5.161T |   1352x | 377.779 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    646x |   2.122 ms | 0.51% |   2.055 ms | 0.11% |   8.361T |    646x |   2.044 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    984x |  11.099 ms | 0.58% |  11.030 ms | 0.58% |  12.460T |    984x |  10.995 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    472x | 479.025 us | 1.75% | 414.488 us | 0.34% |   5.181T |   1359x | 375.803 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    328x |   2.123 ms | 0.62% |   2.055 ms | 0.11% |   8.362T |    328x |   2.044 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    552x |  11.068 ms | 0.40% |  11.000 ms | 0.40% |  12.495T |    552x |  10.994 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    454x | 479.657 us | 2.02% | 414.397 us | 0.30% |   5.182T |   1359x | 375.755 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    312x | 478.828 us | 2.34% | 414.038 us | 0.23% |   5.187T |   1349x | 375.581 us |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    806x | 375.683 us | 2.70% | 361.328 us | 2.69% |   5.943T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1216x |   1.610 ms | 0.91% |   1.595 ms | 0.91% |  10.769T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1526x |   8.227 ms | 0.77% |   8.211 ms | 0.77% |  16.737T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1054x | 388.225 us | 3.48% | 373.101 us | 3.39% |   5.756T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    914x |   1.601 ms | 0.54% |   1.586 ms | 0.49% |  10.831T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1608x |   8.240 ms | 0.64% |   8.224 ms | 0.64% |  16.713T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    892x | 380.987 us | 3.02% | 365.989 us | 2.91% |   5.868T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1058x |   1.612 ms | 0.65% |   1.598 ms | 0.65% |  10.751T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1440x |   8.242 ms | 1.30% |   8.227 ms | 1.30% |  16.706T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    357x |  42.003 ms | 0.23% |  41.990 ms | 0.23% |  51.143G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    344x |  43.562 ms | 0.28% |  43.548 ms | 0.28% |  49.313G |         |            |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    662x |   2.499 ms | 0.78% |   2.463 ms | 0.76% | 872.002G |    662x |   2.445 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    526x |  19.263 ms | 0.86% |  19.223 ms | 0.86% | 893.734G |    526x |  19.230 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     98x | 153.319 ms | 0.51% | 153.266 ms | 0.52% | 896.737G |     98x | 153.254 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    670x |   2.500 ms | 0.84% |   2.463 ms | 0.83% | 871.851G |    670x |   2.449 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    520x |  19.266 ms | 0.90% |  19.225 ms | 0.90% | 893.611G |    520x |  19.232 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     98x | 153.769 ms | 0.66% | 153.721 ms | 0.66% | 894.082G |     98x | 153.808 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    388x |   2.485 ms | 0.74% |   2.449 ms | 0.75% | 876.895G |    388x |   2.446 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    584x |  19.260 ms | 0.77% |  19.221 ms | 0.78% | 893.801G |    584x |  19.210 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     98x | 153.164 ms | 0.52% | 153.115 ms | 0.52% | 897.619G |     98x | 153.153 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    392x |  10.169 ms | 0.12% |  10.129 ms | 0.07% | 212.006G |    392x |  10.087 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    318x |  11.203 ms | 0.08% |  11.166 ms | 0.07% | 192.324G |    318x |  11.124 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    362x |   1.558 ms | 0.32% |   1.531 ms | 0.17% |   1.402T |    362x |   1.528 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    330x |  12.198 ms | 0.01% |  12.171 ms | 0.01% |   1.412T |    330x |  12.169 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    153x |  98.006 ms | 0.04% |  97.973 ms | 0.04% |   1.403T |    153x |  97.970 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    336x |   1.557 ms | 0.16% |   1.530 ms | 0.03% |   1.404T |    342x |   1.527 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    414x |  12.171 ms | 0.12% |  12.141 ms | 0.09% |   1.415T |    414x |  12.142 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    154x |  97.792 ms | 0.09% |  97.771 ms | 0.09% |   1.406T |    154x |  97.791 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    610x |   1.555 ms | 0.40% |   1.527 ms | 0.03% |   1.406T |    610x |   1.524 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    358x |  12.171 ms | 0.10% |  12.142 ms | 0.08% |   1.415T |    358x |  12.143 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    154x |  97.820 ms | 0.04% |  97.789 ms | 0.04% |   1.405T |    154x |  97.791 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    360x |   1.555 ms | 0.44% |   1.527 ms | 0.03% |   1.406T |    360x |   1.524 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    528x |   1.555 ms | 0.47% |   1.527 ms | 0.03% |   1.406T |    528x |   1.524 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    396x | 281.988 us | 2.48% | 227.507 us | 0.35% |   9.439T |   7707x | 192.082 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    552x |   1.216 ms | 0.94% |   1.158 ms | 0.17% |  14.835T |    552x |   1.142 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    624x |   6.807 ms | 0.20% |   6.750 ms | 0.18% |  20.362T |    624x |   6.756 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    358x | 283.057 us | 2.90% | 227.635 us | 0.40% |   9.434T |   7746x | 191.340 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    388x |   1.204 ms | 0.30% |   1.149 ms | 0.16% |  14.946T |    460x |   1.132 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    518x |   6.602 ms | 0.15% |   6.545 ms | 0.07% |  20.998T |    518x |   6.541 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    416x | 283.253 us | 3.40% | 227.709 us | 0.35% |   9.431T |   7746x | 191.802 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    318x |   1.209 ms | 0.91% |   1.153 ms | 0.14% |  14.906T |    458x |   1.136 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    448x |   6.737 ms | 0.21% |   6.681 ms | 0.18% |  20.573T |    448x |   6.686 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    388x | 284.427 us | 3.30% | 228.470 us | 0.39% |   9.399T |   7707x | 192.753 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    458x | 283.666 us | 3.04% | 228.539 us | 0.38% |   9.397T |   7671x | 192.567 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    364x | 585.016 us | 2.43% | 483.191 us | 0.18% |   4.444T |   1142x | 443.562 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    446x |   2.191 ms | 0.46% |   2.094 ms | 0.08% |   8.205T |    446x |   2.077 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    962x |  11.034 ms | 0.42% |  10.935 ms | 0.40% |  12.569T |    962x |  10.934 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1018053 |     7.59e-16 |    1.24e+00 |   2147483648 |    454x |   1.994 ms | 0.48% |   1.895 ms | 0.06% |   1.133T |    454x |   1.856 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    468x |  14.485 ms | 0.08% |  14.386 ms | 0.01% |   1.194T |    468x |  14.308 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    133x | 112.921 ms | 0.01% | 112.810 ms | 0.00% |   1.218T |    133x | 112.745 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            84010273 |     7.58e-16 |    1.24e+00 |   2147483648 |    448x |   1.986 ms | 0.56% |   1.887 ms | 0.04% |   1.138T |    448x |   1.848 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    566x |  14.438 ms | 0.06% |  14.340 ms | 0.01% |   1.198T |    566x |  14.272 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    133x | 112.933 ms | 0.02% | 112.806 ms | 0.00% |   1.218T |    133x | 112.741 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  14 |     1.18e-16 |    8.31e+00 |   2147483648 |    508x |   1.985 ms | 0.46% |   1.887 ms | 0.04% |   1.138T |    508x |   1.848 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |              772006 |     1.43e-16 |    4.12e+00 |   2147483648 |    324x |   1.986 ms | 0.47% |   1.887 ms | 0.04% |   1.138T |    324x |   1.848 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    338x |   1.377 ms | 0.69% |   1.334 ms | 0.42% |   1.610T |    400x |   1.326 ms |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    612x |   9.442 ms | 1.17% |   9.397 ms | 1.17% |   1.828T |    612x |   9.420 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    214x |  70.252 ms | 1.05% |  70.200 ms | 1.05% |   1.958T |    213x |  70.426 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    464x |   1.391 ms | 0.57% |   1.349 ms | 0.38% |   1.592T |    464x |   1.359 ms |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    544x |   9.511 ms | 1.40% |   9.467 ms | 1.41% |   1.815T |    544x |   9.495 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    213x |  70.463 ms | 1.01% |  70.409 ms | 1.01% |   1.952T |    213x |  70.533 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    838x |   1.410 ms | 1.36% |   1.365 ms | 1.14% |   1.573T |    838x |   1.356 ms |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    598x |   9.522 ms | 1.34% |   9.476 ms | 1.35% |   1.813T |    598x |   9.505 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.512 ms | 0.98% |  70.455 ms | 0.98% |   1.951T |    213x |  70.567 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    328x |   4.402 ms | 0.25% |   4.358 ms | 0.15% | 492.781G |    328x |   4.319 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    342x |   4.807 ms | 0.13% |   4.764 ms | 0.10% | 450.753G |    342x |   4.725 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    308x | 373.128 us | 3.03% | 303.787 us | 0.37% |   7.069T |   1890x | 265.057 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    354x |   1.560 ms | 0.67% |   1.493 ms | 0.14% |  11.507T |    354x |   1.479 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    712x |   8.521 ms | 0.44% |   8.454 ms | 0.43% |  16.257T |    712x |   8.446 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    350x | 368.053 us | 2.62% | 301.872 us | 0.33% |   7.114T |   1896x | 264.732 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    442x |   1.559 ms | 0.61% |   1.493 ms | 0.13% |  11.510T |    442x |   1.479 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    544x |   8.518 ms | 0.38% |   8.448 ms | 0.36% |  16.270T |    544x |   8.440 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    558x | 369.166 us | 3.52% | 302.160 us | 0.36% |   7.107T |   1889x | 264.815 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    342x |   1.559 ms | 0.55% |   1.493 ms | 0.15% |  11.506T |    353x |   1.479 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    532x |   8.515 ms | 0.29% |   8.448 ms | 0.26% |  16.270T |    532x |   8.443 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    366x | 368.632 us | 2.90% | 301.952 us | 0.37% |   7.112T |   1896x | 265.623 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    352x | 368.397 us | 3.61% | 301.638 us | 0.31% |   7.119T |   1897x | 265.081 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    440x | 411.335 us | 3.42% | 331.134 us | 0.28% |   6.485T |   1674x | 309.590 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    378x |   1.736 ms | 0.53% |   1.657 ms | 0.15% |  10.366T |    378x |   1.643 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    878x |   9.433 ms | 0.61% |   9.353 ms | 0.61% |  14.695T |    878x |   9.347 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    436x | 410.083 us | 2.98% | 330.983 us | 0.26% |   6.488T |   1668x | 309.538 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    482x |   1.736 ms | 0.53% |   1.658 ms | 0.15% |  10.360T |    482x |   1.645 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    982x |   9.431 ms | 0.58% |   9.349 ms | 0.58% |  14.701T |    982x |   9.348 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    352x | 416.802 us | 3.89% | 331.535 us | 0.28% |   6.477T |   1668x | 309.967 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    446x |   1.737 ms | 0.65% |   1.658 ms | 0.14% |  10.361T |    446x |   1.644 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    746x |   9.413 ms | 0.46% |   9.331 ms | 0.45% |  14.730T |    746x |   9.323 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    432x | 411.807 us | 3.46% | 331.181 us | 0.31% |   6.484T |   1674x | 309.877 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    538x | 410.296 us | 3.20% | 330.584 us | 0.29% |   6.496T |   1674x | 309.285 us |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    816x | 397.046 us | 3.95% | 382.941 us | 4.05% |   5.608T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1202x |   1.642 ms | 1.27% |   1.627 ms | 1.22% |  10.562T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1600x |   8.329 ms | 0.83% |   8.312 ms | 0.83% |  16.535T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1020x | 410.984 us | 3.55% | 396.025 us | 3.54% |   5.423T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1342x |   1.639 ms | 1.08% |   1.623 ms | 1.06% |  10.583T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1602x |   8.346 ms | 0.85% |   8.330 ms | 0.85% |  16.499T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1296x | 407.688 us | 4.09% | 392.654 us | 4.07% |   5.469T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1296x |   1.645 ms | 1.18% |   1.630 ms | 1.15% |  10.541T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1520x |   8.303 ms | 0.67% |   8.286 ms | 0.67% |  16.586T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    300x |  50.042 ms | 0.28% |  50.025 ms | 0.27% |  42.929G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    290x |  51.713 ms | 0.18% |  51.696 ms | 0.18% |  41.541G |         |            |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    528x | 326.448 us | 3.64% | 258.470 us | 0.35% |   8.308T |   2177x | 237.226 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    376x |   1.396 ms | 0.77% |   1.327 ms | 0.18% |  12.945T |    399x |   1.311 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    666x |   7.733 ms | 0.50% |   7.663 ms | 0.48% |  17.934T |    666x |   7.654 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    492x | 326.743 us | 3.59% | 258.047 us | 0.59% |   8.322T |   2187x | 236.043 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    434x |   1.395 ms | 0.78% |   1.326 ms | 0.17% |  12.954T |    434x |   1.309 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    648x |   7.733 ms | 0.47% |   7.662 ms | 0.45% |  17.937T |    648x |   7.655 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    376x | 326.965 us | 3.75% | 258.142 us | 0.33% |   8.319T |   2168x | 237.167 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    360x |   1.395 ms | 0.70% |   1.327 ms | 0.19% |  12.947T |    399x |   1.310 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    856x |   7.738 ms | 0.58% |   7.670 ms | 0.57% |  17.919T |    856x |   7.653 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    712x | 324.135 us | 3.24% | 257.078 us | 0.36% |   8.353T |   2196x | 236.641 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    410x | 323.658 us | 3.30% | 256.671 us | 0.31% |   8.367T |   2196x | 236.192 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    478x | 618.275 us | 1.51% | 509.207 us | 0.15% |   4.217T |   1061x | 490.201 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    484x |   2.347 ms | 0.48% |   2.239 ms | 0.10% |   7.673T |    484x |   2.220 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    786x |  11.914 ms | 0.41% |  11.795 ms | 0.38% |  11.652T |    786x |  11.788 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    372x | 616.256 us | 1.72% | 506.641 us | 0.15% |   4.239T |   1068x | 487.691 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    364x |   2.348 ms | 0.68% |   2.239 ms | 0.11% |   7.673T |    364x |   2.221 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    572x |  11.905 ms | 0.41% |  11.791 ms | 0.39% |  11.657T |    572x |  11.781 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    420x | 617.035 us | 1.72% | 507.337 us | 0.26% |   4.233T |   1068x | 487.637 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    426x |   2.348 ms | 0.46% |   2.239 ms | 0.10% |   7.672T |    426x |   2.221 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    916x |  11.910 ms | 0.32% |  11.789 ms | 0.28% |  11.658T |    916x |  11.783 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  14 |     1.18e-16 |    8.31e+00 |   2147483648 |    312x |   2.032 ms | 0.73% |   1.921 ms | 0.05% |   1.118T |    312x |   1.887 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              772006 |     1.43e-16 |    4.12e+00 |   2147483648 |    330x |   2.032 ms | 0.84% |   1.919 ms | 0.04% |   1.119T |    330x |   1.885 ms |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 4090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU |
|---------------|-------------------------|---------------|-------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    570x |  9.510 ms | 1.42% |  9.466 ms | 1.43% |   1.815T |    570x |  9.499 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    582x |  9.075 ms | 1.66% |  9.031 ms | 1.66% |   1.902T |    582x |  9.044 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    596x |  9.136 ms | 1.21% |  9.091 ms | 1.22% |   1.890T |    596x |  9.118 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    764x | 10.913 ms | 0.97% | 10.868 ms | 0.98% |   1.581T |    764x | 10.886 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    776x | 14.649 ms | 0.75% | 14.606 ms | 0.75% |   1.176T |    776x | 14.608 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    636x | 13.261 ms | 0.89% | 13.215 ms | 0.89% |   1.300T |    636x | 13.210 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    391x | 38.320 ms | 1.06% | 38.272 ms | 1.06% |   1.796T |    391x | 38.278 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1204x |  1.872 ms | 1.00% |  1.856 ms | 0.98% |   9.255T |         |           |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1508x |  5.123 ms | 0.70% |  5.108 ms | 0.69% |   3.363T |         |           |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |    920x | 16.263 ms | 0.57% | 16.248 ms | 0.57% |   1.057T |         |           |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1336x |  2.668 ms | 0.55% |  2.652 ms | 0.50% |   6.478T |         |           |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1308x |  4.757 ms | 0.52% |  4.741 ms | 0.52% |   3.623T |         |           |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1672x |  8.815 ms | 0.47% |  8.799 ms | 0.47% |   1.952T |         |           |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1148x |  5.502 ms | 0.72% |  5.487 ms | 0.71% |  12.525T |         |           |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    598x | 19.196 ms | 0.67% | 19.158 ms | 0.67% | 896.757G |    598x | 19.144 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    556x | 19.316 ms | 0.76% | 19.276 ms | 0.76% | 891.249G |    556x | 19.271 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    550x | 19.388 ms | 0.72% | 19.350 ms | 0.73% | 887.857G |    550x | 19.333 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    531x | 28.241 ms | 0.17% | 28.201 ms | 0.16% | 609.193G |    531x | 28.156 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    269x | 55.787 ms | 0.17% | 55.743 ms | 0.17% | 308.200G |    269x | 55.728 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    216x | 69.527 ms | 0.12% | 69.483 ms | 0.12% | 247.252G |    216x | 69.441 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    195x | 77.132 ms | 0.68% | 77.085 ms | 0.68% | 891.472G |    195x | 77.148 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    534x | 13.866 ms | 0.04% | 13.837 ms | 0.02% |   1.242T |    534x | 13.838 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    582x | 13.804 ms | 0.04% | 13.774 ms | 0.01% |   1.247T |    582x | 13.774 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    530x | 13.805 ms | 0.06% | 13.775 ms | 0.01% |   1.247T |    530x | 13.776 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    482x | 13.804 ms | 0.03% | 13.776 ms | 0.01% |   1.247T |    482x | 13.775 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    428x | 13.805 ms | 0.05% | 13.777 ms | 0.01% |   1.247T |    428x | 13.777 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    466x | 13.806 ms | 0.05% | 13.777 ms | 0.01% |   1.247T |    466x | 13.776 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    273x | 55.068 ms | 0.01% | 55.036 ms | 0.00% |   1.249T |    273x | 55.032 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    512x |  1.559 ms | 0.63% |  1.493 ms | 0.18% |  11.508T |    512x |  1.480 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    336x |  1.560 ms | 0.69% |  1.493 ms | 0.16% |  11.504T |    353x |  1.479 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    348x |  1.560 ms | 0.65% |  1.494 ms | 0.15% |  11.500T |    354x |  1.475 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    426x |  1.554 ms | 0.46% |  1.489 ms | 0.18% |  11.539T |    426x |  1.476 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    630x |  1.555 ms | 0.51% |  1.490 ms | 0.17% |  11.530T |    630x |  1.476 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    370x |  1.549 ms | 0.74% |  1.482 ms | 0.15% |  11.594T |    370x |  1.467 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    672x |  5.605 ms | 0.31% |  5.538 ms | 0.27% |  12.408T |    672x |  5.527 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    566x |  1.215 ms | 0.86% |  1.159 ms | 0.16% |  14.824T |    566x |  1.143 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    518x |  1.215 ms | 0.74% |  1.159 ms | 0.18% |  14.822T |    518x |  1.143 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    550x |  1.215 ms | 0.81% |  1.159 ms | 0.17% |  14.821T |    550x |  1.143 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    376x |  1.216 ms | 0.92% |  1.159 ms | 0.18% |  14.826T |    456x |  1.143 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    516x |  1.216 ms | 0.98% |  1.159 ms | 0.17% |  14.822T |    516x |  1.143 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    762x |  1.204 ms | 0.43% |  1.150 ms | 0.14% |  14.933T |    762x |  1.133 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    788x |  4.336 ms | 0.39% |  4.281 ms | 0.35% |  16.053T |    788x |  4.265 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    344x |  2.190 ms | 0.53% |  2.094 ms | 0.09% |   8.204T |    344x |  2.078 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    438x |  2.190 ms | 0.46% |  2.093 ms | 0.08% |   8.207T |    438x |  2.077 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    512x |  2.190 ms | 0.51% |  2.094 ms | 0.09% |   8.205T |    512x |  2.077 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    368x |  2.189 ms | 0.48% |  2.093 ms | 0.10% |   8.206T |    368x |  2.077 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    470x |  1.705 ms | 0.70% |  1.608 ms | 0.12% |  10.685T |    470x |  1.591 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    400x |  1.698 ms | 0.70% |  1.601 ms | 0.10% |  10.729T |    400x |  1.584 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    422x |  7.956 ms | 0.23% |  7.861 ms | 0.19% |   8.742T |    422x |  7.844 ms |
