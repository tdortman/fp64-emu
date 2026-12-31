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
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.317334ms GPU, 1.334510ms CPU, 0.42s total GPU, 0.44s total wall, 316x 
Pass: Batch: 1.313201ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363413ms GPU, 10.379870ms CPU, 3.96s total GPU, 3.98s total wall, 382x 
Pass: Batch: 10.358993ms GPU, 3.96s total GPU, 3.96s total wall, 382x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 81.084230ms GPU, 81.101338ms CPU, 15.00s total GPU, 15.01s total wall, 185x 
Pass: Batch: 81.081216ms GPU, 15.00s total GPU, 15.00s total wall, 185x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.318272ms GPU, 1.336476ms CPU, 0.54s total GPU, 0.57s total wall, 408x 
Pass: Batch: 1.313167ms GPU, 0.54s total GPU, 0.54s total wall, 408x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363313ms GPU, 10.379196ms CPU, 5.12s total GPU, 5.15s total wall, 494x 
Pass: Batch: 10.359075ms GPU, 5.12s total GPU, 5.12s total wall, 494x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 81.086934ms GPU, 81.103787ms CPU, 15.00s total GPU, 15.01s total wall, 185x 
Pass: Batch: 80.971958ms GPU, 14.98s total GPU, 14.98s total wall, 185x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.317892ms GPU, 1.335791ms CPU, 0.42s total GPU, 0.44s total wall, 320x 
Pass: Batch: 1.312794ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363087ms GPU, 10.379150ms CPU, 3.34s total GPU, 3.36s total wall, 322x 
Pass: Batch: 10.358848ms GPU, 3.34s total GPU, 3.34s total wall, 322x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 80.867729ms GPU, 80.884059ms CPU, 15.04s total GPU, 15.05s total wall, 186x 
Pass: Batch: 80.755988ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.313513ms GPU, 1.331515ms CPU, 0.53s total GPU, 0.55s total wall, 400x 
Pass: Batch: 1.307804ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.318912ms GPU, 1.336708ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.308682ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353300ms GPU, 1.377020ms CPU, 0.60s total GPU, 0.63s total wall, 442x 
Pass: Batch: 1.330843ms GPU, 0.59s total GPU, 0.59s total wall, 442x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.443986ms GPU, 10.465843ms CPU, 4.05s total GPU, 4.08s total wall, 388x 
Pass: Batch: 10.428983ms GPU, 4.05s total GPU, 4.05s total wall, 388x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.287976ms GPU, 81.310679ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.256903ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353458ms GPU, 1.376981ms CPU, 0.45s total GPU, 0.47s total wall, 330x 
Pass: Batch: 1.330913ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.451019ms GPU, 10.473015ms CPU, 4.22s total GPU, 4.25s total wall, 404x 
Pass: Batch: 10.428800ms GPU, 4.21s total GPU, 4.21s total wall, 404x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.289620ms GPU, 81.312164ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.258720ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353539ms GPU, 1.377023ms CPU, 0.49s total GPU, 0.51s total wall, 360x 
Pass: Batch: 1.331023ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.451973ms GPU, 10.473805ms CPU, 3.66s total GPU, 3.68s total wall, 350x 
Pass: Batch: 10.429730ms GPU, 3.65s total GPU, 3.65s total wall, 350x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.299689ms GPU, 81.322141ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.259863ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353644ms GPU, 1.377244ms CPU, 0.49s total GPU, 0.52s total wall, 362x 
Pass: Batch: 1.331021ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353852ms GPU, 1.377281ms CPU, 0.43s total GPU, 0.45s total wall, 316x 
Pass: Batch: 1.331148ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.373891ms GPU, 0.412441ms CPU, 0.12s total GPU, 0.15s total wall, 326x 
Pass: Batch: 0.360056ms GPU, 0.52s total GPU, 0.52s total wall, 1437x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.533825ms GPU, 1.574040ms CPU, 0.54s total GPU, 0.58s total wall, 354x 
Pass: Batch: 1.530845ms GPU, 0.54s total GPU, 0.54s total wall, 354x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.784541ms GPU, 7.823762ms CPU, 3.07s total GPU, 3.11s total wall, 394x 
Pass: Batch: 7.788417ms GPU, 3.07s total GPU, 3.07s total wall, 394x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.374610ms GPU, 0.413336ms CPU, 0.13s total GPU, 0.16s total wall, 346x 
Pass: Batch: 0.360221ms GPU, 0.52s total GPU, 0.52s total wall, 1437x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.541128ms GPU, 1.580568ms CPU, 0.62s total GPU, 0.66s total wall, 402x 
Pass: Batch: 1.531181ms GPU, 0.62s total GPU, 0.62s total wall, 402x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.801750ms GPU, 7.841114ms CPU, 5.12s total GPU, 5.18s total wall, 656x 
Pass: Batch: 7.816159ms GPU, 5.13s total GPU, 5.13s total wall, 656x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.374665ms GPU, 0.413253ms CPU, 0.16s total GPU, 0.19s total wall, 414x 
Pass: Batch: 0.360135ms GPU, 0.52s total GPU, 0.52s total wall, 1435x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.541995ms GPU, 1.581642ms CPU, 0.70s total GPU, 0.74s total wall, 452x 
Pass: Batch: 1.531748ms GPU, 0.69s total GPU, 0.69s total wall, 452x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.819270ms GPU, 7.858516ms CPU, 2.55s total GPU, 2.58s total wall, 326x 
Pass: Batch: 7.823279ms GPU, 2.55s total GPU, 2.55s total wall, 326x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.374901ms GPU, 0.413227ms CPU, 0.12s total GPU, 0.15s total wall, 328x 
Pass: Batch: 0.360565ms GPU, 0.52s total GPU, 0.52s total wall, 1433x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.374890ms GPU, 0.412980ms CPU, 0.12s total GPU, 0.14s total wall, 308x 
Pass: Batch: 0.360622ms GPU, 0.52s total GPU, 0.52s total wall, 1429x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347275ms GPU, 0.379925ms CPU, 0.11s total GPU, 0.13s total wall, 308x 
Pass: Batch: 0.325910ms GPU, 0.51s total GPU, 0.51s total wall, 1568x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.452122ms GPU, 1.485549ms CPU, 0.46s total GPU, 0.49s total wall, 320x 
Pass: Batch: 1.445857ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.345186ms GPU, 7.378633ms CPU, 2.45s total GPU, 2.49s total wall, 334x 
Pass: Batch: 7.347105ms GPU, 2.45s total GPU, 2.45s total wall, 334x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347216ms GPU, 0.379592ms CPU, 0.20s total GPU, 0.25s total wall, 584x 
Pass: Batch: 0.326118ms GPU, 0.51s total GPU, 0.51s total wall, 1568x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.458245ms GPU, 1.491982ms CPU, 0.67s total GPU, 0.72s total wall, 462x 
Pass: Batch: 1.451358ms GPU, 0.67s total GPU, 0.67s total wall, 462x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.359640ms GPU, 7.392813ms CPU, 2.47s total GPU, 2.50s total wall, 336x 
Pass: Batch: 7.362633ms GPU, 2.47s total GPU, 2.47s total wall, 336x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347221ms GPU, 0.379811ms CPU, 0.11s total GPU, 0.14s total wall, 320x 
Pass: Batch: 0.326032ms GPU, 0.51s total GPU, 0.51s total wall, 1570x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.460529ms GPU, 1.494264ms CPU, 0.60s total GPU, 0.64s total wall, 414x 
Pass: Batch: 1.453016ms GPU, 0.60s total GPU, 0.60s total wall, 414x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.383285ms GPU, 7.416467ms CPU, 3.91s total GPU, 3.96s total wall, 530x 
Pass: Batch: 7.387399ms GPU, 3.92s total GPU, 3.92s total wall, 530x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347691ms GPU, 0.379740ms CPU, 0.11s total GPU, 0.13s total wall, 310x 
Pass: Batch: 0.327978ms GPU, 0.51s total GPU, 0.51s total wall, 1563x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347429ms GPU, 0.381763ms CPU, 0.20s total GPU, 0.26s total wall, 588x 
Pass: Batch: 0.327519ms GPU, 0.51s total GPU, 0.51s total wall, 1556x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.251395ms GPU, 0.262247ms CPU, 0.15s total GPU, 0.20s total wall, 600x 
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.012915ms GPU, 1.023794ms CPU, 1.00s total GPU, 1.06s total wall, 986x 
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 6.044533ms GPU, 6.055509ms CPU, 7.16s total GPU, 7.22s total wall, 1184x 
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.255242ms GPU, 0.266213ms CPU, 0.20s total GPU, 0.26s total wall, 770x 
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.019002ms GPU, 1.029968ms CPU, 1.00s total GPU, 1.06s total wall, 982x 
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 6.080417ms GPU, 6.091304ms CPU, 6.85s total GPU, 6.91s total wall, 1126x 
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.251762ms GPU, 0.262649ms CPU, 0.14s total GPU, 0.19s total wall, 570x 
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.025936ms GPU, 1.036257ms CPU, 1.17s total GPU, 1.23s total wall, 1136x 
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 6.085599ms GPU, 6.095656ms CPU, 7.00s total GPU, 7.06s total wall, 1150x 
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 31.859105ms GPU, 31.868973ms CPU, 14.97s total GPU, 15.00s total wall, 470x 
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.168943ms GPU, 33.178842ms CPU, 14.99s total GPU, 15.02s total wall, 452x 
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.639506ms GPU, 1.660136ms CPU, 0.91s total GPU, 0.96s total wall, 558x 
Pass: Batch: 1.634171ms GPU, 0.91s total GPU, 0.91s total wall, 558x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.818391ms GPU, 11.838927ms CPU, 3.71s total GPU, 3.73s total wall, 314x 
Pass: Batch: 11.817532ms GPU, 3.71s total GPU, 3.71s total wall, 314x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 92.770199ms GPU, 92.791346ms CPU, 15.03s total GPU, 15.04s total wall, 162x 
Pass: Batch: 92.875202ms GPU, 15.05s total GPU, 15.05s total wall, 162x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.641929ms GPU, 1.662178ms CPU, 0.85s total GPU, 0.89s total wall, 518x 
Pass: Batch: 1.636023ms GPU, 0.85s total GPU, 0.85s total wall, 518x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.829190ms GPU, 11.850080ms CPU, 3.74s total GPU, 3.76s total wall, 316x 
Pass: Batch: 11.829567ms GPU, 3.74s total GPU, 3.74s total wall, 316x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 92.998367ms GPU, 93.019893ms CPU, 15.07s total GPU, 15.08s total wall, 162x 
Pass: Batch: 93.094044ms GPU, 15.08s total GPU, 15.08s total wall, 162x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.641309ms GPU, 1.661791ms CPU, 0.87s total GPU, 0.90s total wall, 528x 
Pass: Batch: 1.636031ms GPU, 0.86s total GPU, 0.86s total wall, 528x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.830402ms GPU, 11.851103ms CPU, 3.76s total GPU, 3.78s total wall, 318x 
Pass: Batch: 11.827143ms GPU, 3.76s total GPU, 3.76s total wall, 318x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 93.011964ms GPU, 93.034568ms CPU, 15.07s total GPU, 15.08s total wall, 162x 
Pass: Batch: 93.044062ms GPU, 15.07s total GPU, 15.07s total wall, 162x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.490457ms GPU, 8.511077ms CPU, 3.06s total GPU, 3.08s total wall, 360x 
Pass: Batch: 8.476005ms GPU, 3.05s total GPU, 3.05s total wall, 360x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 9.308773ms GPU, 9.329445ms CPU, 3.48s total GPU, 3.51s total wall, 374x 
Pass: Batch: 9.296530ms GPU, 3.48s total GPU, 3.48s total wall, 374x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.286251ms GPU, 1.302002ms CPU, 0.22s total GPU, 0.23s total wall, 172x 
Pass: Batch: 1.284108ms GPU, 0.53s total GPU, 0.53s total wall, 409x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.136052ms GPU, 9.151846ms CPU, 3.91s total GPU, 3.94s total wall, 428x 
Pass: Batch: 9.134673ms GPU, 3.91s total GPU, 3.91s total wall, 428x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.806938ms GPU, 70.823074ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.805565ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.285563ms GPU, 1.301116ms CPU, 0.40s total GPU, 0.42s total wall, 310x 
Pass: Batch: 1.284480ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.135635ms GPU, 9.151566ms CPU, 2.83s total GPU, 2.85s total wall, 310x 
Pass: Batch: 9.135379ms GPU, 2.83s total GPU, 2.83s total wall, 310x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.808832ms GPU, 70.825053ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.812289ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.279508ms GPU, 1.295260ms CPU, 0.39s total GPU, 0.41s total wall, 304x 
Pass: Batch: 1.277767ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.089704ms GPU, 9.105477ms CPU, 3.60s total GPU, 3.62s total wall, 396x 
Pass: Batch: 9.087871ms GPU, 3.60s total GPU, 3.60s total wall, 396x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 70.444787ms GPU, 70.460915ms CPU, 15.00s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.446495ms GPU, 15.01s total GPU, 15.01s total wall, 213x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.279527ms GPU, 1.295040ms CPU, 0.43s total GPU, 0.45s total wall, 338x 
Pass: Batch: 1.277855ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.279528ms GPU, 1.295225ms CPU, 0.40s total GPU, 0.42s total wall, 310x 
Pass: Batch: 1.277832ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174089ms GPU, 0.201286ms CPU, 0.05s total GPU, 0.08s total wall, 308x 
Pass: Batch: 0.155370ms GPU, 0.50s total GPU, 0.50s total wall, 3237x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.745758ms GPU, 0.773569ms CPU, 0.27s total GPU, 0.30s total wall, 356x 
Pass: Batch: 0.737686ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.422030ms GPU, 4.450018ms CPU, 1.66s total GPU, 1.70s total wall, 376x 
Pass: Batch: 4.473869ms GPU, 1.68s total GPU, 1.68s total wall, 376x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.172533ms GPU, 0.199950ms CPU, 0.07s total GPU, 0.10s total wall, 382x 
Pass: Batch: 0.152650ms GPU, 1.50s total GPU, 1.50s total wall, 9813x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.716671ms GPU, 0.744916ms CPU, 0.29s total GPU, 0.33s total wall, 406x 
Pass: Batch: 0.708365ms GPU, 0.52s total GPU, 0.52s total wall, 734x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.980364ms GPU, 4.008385ms CPU, 1.34s total GPU, 1.37s total wall, 336x 
Pass: Batch: 3.980297ms GPU, 1.34s total GPU, 1.34s total wall, 336x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174371ms GPU, 0.201320ms CPU, 0.08s total GPU, 0.11s total wall, 438x 
Pass: Batch: 0.154847ms GPU, 0.50s total GPU, 0.50s total wall, 3229x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.740244ms GPU, 0.767953ms CPU, 0.27s total GPU, 0.30s total wall, 360x 
Pass: Batch: 0.731623ms GPU, 0.52s total GPU, 0.52s total wall, 709x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.265741ms GPU, 4.293489ms CPU, 1.77s total GPU, 1.81s total wall, 416x 
Pass: Batch: 4.308903ms GPU, 1.79s total GPU, 1.79s total wall, 416x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174706ms GPU, 0.201773ms CPU, 0.09s total GPU, 0.13s total wall, 496x 
Pass: Batch: 0.155007ms GPU, 0.50s total GPU, 0.50s total wall, 3226x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174679ms GPU, 0.201576ms CPU, 0.06s total GPU, 0.08s total wall, 324x 
Pass: Batch: 0.155211ms GPU, 1.49s total GPU, 1.49s total wall, 9582x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.409169ms GPU, 0.459445ms CPU, 0.13s total GPU, 0.16s total wall, 310x 
Pass: Batch: 0.386343ms GPU, 0.51s total GPU, 0.51s total wall, 1320x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.492024ms GPU, 1.542483ms CPU, 0.49s total GPU, 0.52s total wall, 328x 
Pass: Batch: 1.478196ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.357340ms GPU, 7.407383ms CPU, 3.18s total GPU, 3.23s total wall, 432x 
Pass: Batch: 7.359820ms GPU, 3.18s total GPU, 3.18s total wall, 432x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.414621ms GPU, 1.465637ms CPU, 0.45s total GPU, 0.48s total wall, 318x 
Pass: Batch: 1.392158ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.283039ms GPU, 10.333511ms CPU, 3.37s total GPU, 3.41s total wall, 328x 
Pass: Batch: 10.239754ms GPU, 3.36s total GPU, 3.36s total wall, 328x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.167238ms GPU, 81.219219ms CPU, 15.02s total GPU, 15.03s total wall, 185x 
Pass: Batch: 81.104600ms GPU, 15.00s total GPU, 15.00s total wall, 185x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415267ms GPU, 1.464945ms CPU, 0.48s total GPU, 0.52s total wall, 342x 
Pass: Batch: 1.392829ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.283667ms GPU, 10.333988ms CPU, 3.15s total GPU, 3.18s total wall, 306x 
Pass: Batch: 10.240662ms GPU, 3.13s total GPU, 3.13s total wall, 306x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.180036ms GPU, 81.231001ms CPU, 15.02s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.115450ms GPU, 15.01s total GPU, 15.01s total wall, 185x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.414276ms GPU, 1.463441ms CPU, 0.53s total GPU, 0.57s total wall, 374x 
Pass: Batch: 1.393001ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409724ms GPU, 1.458631ms CPU, 0.45s total GPU, 0.48s total wall, 316x 
Pass: Batch: 1.387272ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.876498ms GPU, 0.900294ms CPU, 0.44s total GPU, 0.48s total wall, 502x 
Pass: Batch: 0.895066ms GPU, 0.51s total GPU, 0.51s total wall, 574x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.635309ms GPU, 6.659416ms CPU, 3.24s total GPU, 3.27s total wall, 488x 
Pass: Batch: 6.693738ms GPU, 3.27s total GPU, 3.27s total wall, 488x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 53.269171ms GPU, 53.294845ms CPU, 15.02s total GPU, 15.04s total wall, 282x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (280 < 282)
Pass: Batch: 53.625180ms GPU, 15.02s total GPU, 15.02s total wall, 280x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.891394ms GPU, 0.915226ms CPU, 0.49s total GPU, 0.53s total wall, 550x 
Pass: Batch: 0.910483ms GPU, 0.51s total GPU, 0.51s total wall, 565x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.752069ms GPU, 6.776392ms CPU, 2.65s total GPU, 2.67s total wall, 392x 
Pass: Batch: 6.784633ms GPU, 2.66s total GPU, 2.66s total wall, 392x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 53.938508ms GPU, 53.963193ms CPU, 14.99s total GPU, 15.01s total wall, 278x 
Pass: Batch: 54.094052ms GPU, 15.04s total GPU, 15.04s total wall, 278x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.896181ms GPU, 0.920151ms CPU, 0.55s total GPU, 0.59s total wall, 612x 
Pass: Batch: 0.916297ms GPU, 0.56s total GPU, 0.56s total wall, 612x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.779181ms GPU, 6.803250ms CPU, 2.51s total GPU, 2.53s total wall, 370x 
Pass: Batch: 6.819166ms GPU, 2.52s total GPU, 2.52s total wall, 370x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 54.138521ms GPU, 54.163048ms CPU, 15.00s total GPU, 15.01s total wall, 277x 
Pass: Batch: 54.307610ms GPU, 15.04s total GPU, 15.04s total wall, 277x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.035749ms GPU, 4.059439ms CPU, 1.66s total GPU, 1.69s total wall, 412x 
Pass: Batch: 4.018100ms GPU, 1.66s total GPU, 1.66s total wall, 412x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.421248ms GPU, 4.445082ms CPU, 1.79s total GPU, 1.82s total wall, 404x 
Pass: Batch: 4.405335ms GPU, 1.78s total GPU, 1.78s total wall, 404x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243355ms GPU, 0.275774ms CPU, 0.07s total GPU, 0.10s total wall, 300x 
Pass: Batch: 0.221773ms GPU, 0.50s total GPU, 0.50s total wall, 2275x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.000025ms GPU, 1.033913ms CPU, 0.31s total GPU, 0.34s total wall, 310x 
Pass: Batch: 0.992740ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.624794ms GPU, 5.658469ms CPU, 2.27s total GPU, 2.31s total wall, 404x 
Pass: Batch: 5.670093ms GPU, 2.29s total GPU, 2.29s total wall, 404x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243296ms GPU, 0.276071ms CPU, 0.08s total GPU, 0.10s total wall, 316x 
Pass: Batch: 0.221577ms GPU, 0.50s total GPU, 0.50s total wall, 2271x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002225ms GPU, 1.036189ms CPU, 0.34s total GPU, 0.37s total wall, 340x 
Pass: Batch: 0.994543ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.595676ms GPU, 5.629173ms CPU, 2.45s total GPU, 2.49s total wall, 438x 
Pass: Batch: 5.638102ms GPU, 2.47s total GPU, 2.47s total wall, 438x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243530ms GPU, 0.275877ms CPU, 0.10s total GPU, 0.13s total wall, 394x 
Pass: Batch: 0.221836ms GPU, 0.50s total GPU, 0.50s total wall, 2271x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.004320ms GPU, 1.038263ms CPU, 0.36s total GPU, 0.39s total wall, 356x 
Pass: Batch: 0.997039ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.637105ms GPU, 5.670787ms CPU, 2.54s total GPU, 2.58s total wall, 450x 
Pass: Batch: 5.679216ms GPU, 2.56s total GPU, 2.56s total wall, 450x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243598ms GPU, 0.276429ms CPU, 0.08s total GPU, 0.11s total wall, 332x 
Pass: Batch: 0.221955ms GPU, 0.50s total GPU, 0.50s total wall, 2263x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243872ms GPU, 0.276324ms CPU, 0.15s total GPU, 0.20s total wall, 612x 
Pass: Batch: 0.222122ms GPU, 0.50s total GPU, 0.50s total wall, 2258x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270870ms GPU, 0.309702ms CPU, 0.09s total GPU, 0.12s total wall, 332x 
Pass: Batch: 0.256648ms GPU, 0.51s total GPU, 0.51s total wall, 1989x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.090138ms GPU, 1.130263ms CPU, 0.34s total GPU, 0.37s total wall, 308x 
Pass: Batch: 1.077085ms GPU, 0.52s total GPU, 0.52s total wall, 483x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.052012ms GPU, 6.091220ms CPU, 2.08s total GPU, 2.12s total wall, 344x 
Pass: Batch: 6.096577ms GPU, 2.10s total GPU, 2.10s total wall, 344x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270664ms GPU, 0.309866ms CPU, 0.10s total GPU, 0.14s total wall, 378x 
Pass: Batch: 0.256671ms GPU, 0.51s total GPU, 0.51s total wall, 1994x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.089883ms GPU, 1.129925ms CPU, 0.36s total GPU, 0.39s total wall, 330x 
Pass: Batch: 1.078589ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.061104ms GPU, 6.100542ms CPU, 3.53s total GPU, 3.59s total wall, 582x 
Pass: Batch: 6.100489ms GPU, 3.55s total GPU, 3.55s total wall, 582x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270584ms GPU, 0.309237ms CPU, 0.09s total GPU, 0.13s total wall, 348x 
Pass: Batch: 0.256697ms GPU, 0.51s total GPU, 0.51s total wall, 1982x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.089359ms GPU, 1.129127ms CPU, 0.41s total GPU, 0.44s total wall, 374x 
Pass: Batch: 1.078027ms GPU, 0.52s total GPU, 0.52s total wall, 484x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.062001ms GPU, 6.101520ms CPU, 3.38s total GPU, 3.44s total wall, 558x 
Pass: Batch: 6.103258ms GPU, 3.41s total GPU, 3.41s total wall, 558x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271676ms GPU, 0.310142ms CPU, 0.12s total GPU, 0.16s total wall, 432x 
Pass: Batch: 0.257298ms GPU, 0.51s total GPU, 0.51s total wall, 1990x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271407ms GPU, 0.310342ms CPU, 0.10s total GPU, 0.13s total wall, 364x 
Pass: Batch: 0.257227ms GPU, 0.51s total GPU, 0.51s total wall, 1979x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.267688ms GPU, 0.279053ms CPU, 0.24s total GPU, 0.31s total wall, 896x 
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.063169ms GPU, 1.074544ms CPU, 1.06s total GPU, 1.12s total wall, 998x 
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 6.341126ms GPU, 6.352349ms CPU, 7.60s total GPU, 7.66s total wall, 1198x 
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.272265ms GPU, 0.283551ms CPU, 0.29s total GPU, 0.38s total wall, 1072x 
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.066382ms GPU, 1.077803ms CPU, 0.93s total GPU, 0.98s total wall, 876x 
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 6.364156ms GPU, 6.375657ms CPU, 7.42s total GPU, 7.48s total wall, 1166x 
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.266569ms GPU, 0.277891ms CPU, 0.18s total GPU, 0.23s total wall, 660x 
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.063553ms GPU, 1.075173ms CPU, 0.84s total GPU, 0.89s total wall, 790x 
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 6.345001ms GPU, 6.356321ms CPU, 7.47s total GPU, 7.54s total wall, 1178x 
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.563818ms GPU, 37.574350ms CPU, 14.99s total GPU, 15.01s total wall, 399x 
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 38.948351ms GPU, 38.958888ms CPU, 15.00s total GPU, 15.02s total wall, 385x 
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203243ms GPU, 0.237357ms CPU, 0.08s total GPU, 0.11s total wall, 384x 
Pass: Batch: 0.189834ms GPU, 0.51s total GPU, 0.51s total wall, 2680x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.840775ms GPU, 0.875120ms CPU, 0.26s total GPU, 0.29s total wall, 314x 
Pass: Batch: 0.831878ms GPU, 0.52s total GPU, 0.52s total wall, 623x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.950071ms GPU, 4.984153ms CPU, 1.95s total GPU, 1.99s total wall, 394x 
Pass: Batch: 5.000995ms GPU, 1.97s total GPU, 1.97s total wall, 394x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202677ms GPU, 0.236113ms CPU, 0.08s total GPU, 0.11s total wall, 386x 
Pass: Batch: 0.189320ms GPU, 0.51s total GPU, 0.51s total wall, 2696x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.841208ms GPU, 0.875868ms CPU, 0.37s total GPU, 0.41s total wall, 438x 
Pass: Batch: 0.831724ms GPU, 0.52s total GPU, 0.52s total wall, 625x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.947765ms GPU, 4.983428ms CPU, 1.90s total GPU, 1.94s total wall, 384x 
Pass: Batch: 4.999808ms GPU, 1.92s total GPU, 1.92s total wall, 384x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203086ms GPU, 0.236139ms CPU, 0.07s total GPU, 0.10s total wall, 346x 
Pass: Batch: 0.189753ms GPU, 0.51s total GPU, 0.51s total wall, 2686x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.840582ms GPU, 0.875134ms CPU, 0.31s total GPU, 0.35s total wall, 372x 
Pass: Batch: 0.831756ms GPU, 0.52s total GPU, 0.52s total wall, 624x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.945002ms GPU, 4.978917ms CPU, 1.88s total GPU, 1.92s total wall, 380x 
Pass: Batch: 4.994691ms GPU, 1.90s total GPU, 1.90s total wall, 380x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202573ms GPU, 0.235787ms CPU, 0.07s total GPU, 0.10s total wall, 358x 
Pass: Batch: 0.188987ms GPU, 0.50s total GPU, 0.50s total wall, 2661x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202894ms GPU, 0.236715ms CPU, 0.07s total GPU, 0.10s total wall, 348x 
Pass: Batch: 0.189552ms GPU, 0.51s total GPU, 0.51s total wall, 2679x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437203ms GPU, 0.493158ms CPU, 0.14s total GPU, 0.17s total wall, 314x 
Pass: Batch: 0.426178ms GPU, 0.51s total GPU, 0.51s total wall, 1208x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.576971ms GPU, 1.633763ms CPU, 0.73s total GPU, 0.78s total wall, 464x 
Pass: Batch: 1.560137ms GPU, 0.72s total GPU, 0.72s total wall, 464x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.894379ms GPU, 7.951187ms CPU, 2.78s total GPU, 2.82s total wall, 352x 
Pass: Batch: 7.895168ms GPU, 2.78s total GPU, 2.78s total wall, 352x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437248ms GPU, 0.497285ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.426195ms GPU, 0.51s total GPU, 0.51s total wall, 1208x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.577463ms GPU, 1.634797ms CPU, 0.57s total GPU, 0.61s total wall, 364x 
Pass: Batch: 1.560047ms GPU, 0.57s total GPU, 0.57s total wall, 364x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.891660ms GPU, 7.949229ms CPU, 2.89s total GPU, 2.93s total wall, 366x 
Pass: Batch: 7.892928ms GPU, 2.89s total GPU, 2.89s total wall, 366x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437248ms GPU, 0.493883ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.426060ms GPU, 0.51s total GPU, 0.51s total wall, 1205x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.576265ms GPU, 1.632694ms CPU, 0.51s total GPU, 0.55s total wall, 326x 
Pass: Batch: 1.559729ms GPU, 0.52s total GPU, 0.52s total wall, 335x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.876409ms GPU, 7.932172ms CPU, 2.47s total GPU, 2.51s total wall, 314x 
Pass: Batch: 7.878728ms GPU, 2.47s total GPU, 2.47s total wall, 314x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441790ms GPU, 1.497014ms CPU, 0.47s total GPU, 0.50s total wall, 324x 
Pass: Batch: 1.418438ms GPU, 0.52s total GPU, 0.52s total wall, 368x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441126ms GPU, 1.496746ms CPU, 0.55s total GPU, 0.59s total wall, 382x 
Pass: Batch: 1.418591ms GPU, 0.54s total GPU, 0.54s total wall, 382x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.772438ms GPU, 6.795680ms CPU, 2.64s total GPU, 2.67s total wall, 390x 
Pass: Batch: 6.818403ms GPU, 2.66s total GPU, 2.66s total wall, 390x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.877275ms GPU, 6.900353ms CPU, 2.72s total GPU, 2.75s total wall, 396x 
Pass: Batch: 6.912368ms GPU, 2.74s total GPU, 2.74s total wall, 396x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 7.122486ms GPU, 7.145735ms CPU, 2.38s total GPU, 2.40s total wall, 334x 
Pass: Batch: 7.161829ms GPU, 2.39s total GPU, 2.39s total wall, 334x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 8.163877ms GPU, 8.186885ms CPU, 2.81s total GPU, 2.83s total wall, 344x 
Pass: Batch: 8.158763ms GPU, 2.81s total GPU, 2.81s total wall, 344x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 11.877031ms GPU, 11.900503ms CPU, 4.37s total GPU, 4.40s total wall, 368x 
Pass: Batch: 11.916306ms GPU, 4.39s total GPU, 4.39s total wall, 368x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 12.680058ms GPU, 12.703103ms CPU, 4.31s total GPU, 4.33s total wall, 340x 
Pass: Batch: 12.675272ms GPU, 4.31s total GPU, 4.31s total wall, 340x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 27.702469ms GPU, 27.726163ms CPU, 14.99s total GPU, 15.02s total wall, 541x 
Pass: Batch: 27.737151ms GPU, 15.01s total GPU, 15.01s total wall, 541x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.320305ms GPU, 1.330722ms CPU, 1.02s total GPU, 1.07s total wall, 776x 
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.752237ms GPU, 3.762349ms CPU, 4.11s total GPU, 4.17s total wall, 1096x 
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 11.625215ms GPU, 11.635620ms CPU, 13.97s total GPU, 14.04s total wall, 1202x 
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.612063ms GPU, 1.622518ms CPU, 1.50s total GPU, 1.55s total wall, 932x 
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.779856ms GPU, 2.790426ms CPU, 2.64s total GPU, 2.69s total wall, 950x 
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.182354ms GPU, 5.192888ms CPU, 6.25s total GPU, 6.32s total wall, 1206x 
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.948061ms GPU, 3.958505ms CPU, 4.63s total GPU, 4.69s total wall, 1172x 
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.851607ms GPU, 11.873305ms CPU, 3.77s total GPU, 3.79s total wall, 318x 
Pass: Batch: 11.848966ms GPU, 3.77s total GPU, 3.77s total wall, 318x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.878033ms GPU, 11.899595ms CPU, 4.70s total GPU, 4.73s total wall, 396x 
Pass: Batch: 11.867187ms GPU, 4.70s total GPU, 4.70s total wall, 396x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 12.012901ms GPU, 12.034547ms CPU, 4.11s total GPU, 4.13s total wall, 342x 
Pass: Batch: 12.010578ms GPU, 4.11s total GPU, 4.11s total wall, 342x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.730764ms GPU, 18.752495ms CPU, 14.12s total GPU, 14.17s total wall, 754x 
Pass: Batch: 18.731365ms GPU, 14.12s total GPU, 14.12s total wall, 754x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 40.743193ms GPU, 40.765212ms CPU, 14.99s total GPU, 15.02s total wall, 368x 
Pass: Batch: 40.723232ms GPU, 14.99s total GPU, 14.99s total wall, 368x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 51.574174ms GPU, 51.596025ms CPU, 15.01s total GPU, 15.03s total wall, 291x 
Pass: Batch: 51.551739ms GPU, 15.00s total GPU, 15.00s total wall, 291x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 47.953248ms GPU, 47.975205ms CPU, 15.01s total GPU, 15.03s total wall, 313x 
Pass: Batch: 47.939296ms GPU, 15.00s total GPU, 15.01s total wall, 313x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.415342ms GPU, 10.432110ms CPU, 3.62s total GPU, 3.65s total wall, 348x 
Pass: Batch: 10.412076ms GPU, 3.62s total GPU, 3.62s total wall, 348x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362818ms GPU, 10.379599ms CPU, 3.32s total GPU, 3.34s total wall, 320x 
Pass: Batch: 10.358365ms GPU, 3.31s total GPU, 3.31s total wall, 320x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362035ms GPU, 10.378760ms CPU, 3.38s total GPU, 3.40s total wall, 326x 
Pass: Batch: 10.358680ms GPU, 3.38s total GPU, 3.38s total wall, 326x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363222ms GPU, 10.380006ms CPU, 3.81s total GPU, 3.84s total wall, 368x 
Pass: Batch: 10.359262ms GPU, 3.81s total GPU, 3.81s total wall, 368x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363066ms GPU, 10.379693ms CPU, 5.87s total GPU, 5.90s total wall, 566x 
Pass: Batch: 10.358726ms GPU, 5.86s total GPU, 5.86s total wall, 566x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362694ms GPU, 10.379470ms CPU, 3.36s total GPU, 3.38s total wall, 324x 
Pass: Batch: 10.359246ms GPU, 3.36s total GPU, 3.36s total wall, 324x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 41.393902ms GPU, 41.410700ms CPU, 14.98s total GPU, 15.01s total wall, 362x 
Pass: Batch: 41.387255ms GPU, 14.98s total GPU, 14.98s total wall, 362x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.993026ms GPU, 1.028008ms CPU, 0.33s total GPU, 0.36s total wall, 334x 
Pass: Batch: 0.986430ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.993478ms GPU, 1.028767ms CPU, 0.32s total GPU, 0.35s total wall, 322x 
Pass: Batch: 0.986865ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.995501ms GPU, 1.030685ms CPU, 0.46s total GPU, 0.50s total wall, 462x 
Pass: Batch: 0.987650ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.998298ms GPU, 1.032947ms CPU, 0.49s total GPU, 0.54s total wall, 492x 
Pass: Batch: 0.990132ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.999378ms GPU, 1.034945ms CPU, 0.40s total GPU, 0.44s total wall, 400x 
Pass: Batch: 0.991089ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.988629ms GPU, 1.023640ms CPU, 0.39s total GPU, 0.43s total wall, 398x 
Pass: Batch: 0.980194ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.713969ms GPU, 3.748545ms CPU, 1.24s total GPU, 1.27s total wall, 334x 
Pass: Batch: 3.703998ms GPU, 1.24s total GPU, 1.24s total wall, 334x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746336ms GPU, 0.775339ms CPU, 0.30s total GPU, 0.33s total wall, 400x 
Pass: Batch: 0.738161ms GPU, 0.52s total GPU, 0.52s total wall, 700x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746027ms GPU, 0.774829ms CPU, 0.25s total GPU, 0.28s total wall, 340x 
Pass: Batch: 0.738383ms GPU, 0.51s total GPU, 0.51s total wall, 697x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746233ms GPU, 0.775103ms CPU, 0.28s total GPU, 0.31s total wall, 374x 
Pass: Batch: 0.738360ms GPU, 0.52s total GPU, 0.52s total wall, 699x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747052ms GPU, 0.775962ms CPU, 0.30s total GPU, 0.33s total wall, 398x 
Pass: Batch: 0.739350ms GPU, 0.52s total GPU, 0.52s total wall, 697x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747056ms GPU, 0.776052ms CPU, 0.27s total GPU, 0.30s total wall, 360x 
Pass: Batch: 0.738816ms GPU, 0.52s total GPU, 0.52s total wall, 700x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.733842ms GPU, 0.762747ms CPU, 0.27s total GPU, 0.31s total wall, 372x 
Pass: Batch: 0.725201ms GPU, 0.52s total GPU, 0.52s total wall, 714x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.776560ms GPU, 2.804668ms CPU, 1.39s total GPU, 1.43s total wall, 502x 
Pass: Batch: 2.766356ms GPU, 1.39s total GPU, 1.39s total wall, 502x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.492464ms GPU, 1.544644ms CPU, 0.48s total GPU, 0.51s total wall, 322x 
Pass: Batch: 1.478279ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.492339ms GPU, 1.543674ms CPU, 0.51s total GPU, 0.55s total wall, 342x 
Pass: Batch: 1.478978ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.492168ms GPU, 1.544076ms CPU, 0.53s total GPU, 0.57s total wall, 358x 
Pass: Batch: 1.478373ms GPU, 0.53s total GPU, 0.53s total wall, 358x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.493866ms GPU, 1.545665ms CPU, 0.57s total GPU, 0.61s total wall, 384x 
Pass: Batch: 1.480685ms GPU, 0.57s total GPU, 0.57s total wall, 384x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.119217ms GPU, 1.171600ms CPU, 0.40s total GPU, 0.44s total wall, 356x 
Pass: Batch: 1.106508ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.100159ms GPU, 1.152330ms CPU, 0.38s total GPU, 0.42s total wall, 348x 
Pass: Batch: 1.087704ms GPU, 0.52s total GPU, 0.52s total wall, 479x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.430330ms GPU, 5.482711ms CPU, 1.84s total GPU, 1.87s total wall, 338x 
Pass: Batch: 5.416448ms GPU, 1.83s total GPU, 1.83s total wall, 338x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    316x |   1.335 ms | 0.09% |   1.317 ms | 0.07% |   1.630T |    397x |   1.313 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    382x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    382x |  10.359 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.101 ms | 0.00% |  81.084 ms | 0.00% |   1.695T |    185x |  81.081 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    408x |   1.336 ms | 0.20% |   1.318 ms | 0.16% |   1.629T |    408x |   1.313 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    494x |  10.379 ms | 0.01% |  10.363 ms | 0.01% |   1.658T |    494x |  10.359 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    185x |  81.104 ms | 0.01% |  81.087 ms | 0.01% |   1.695T |    185x |  80.972 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    320x |   1.336 ms | 0.11% |   1.318 ms | 0.09% |   1.629T |    397x |   1.313 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    322x |  10.379 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    322x |  10.359 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  80.884 ms | 0.18% |  80.868 ms | 0.18% |   1.700T |    186x |  80.756 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    400x |   1.332 ms | 0.22% |   1.314 ms | 0.20% |   1.635T |    400x |   1.308 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |     10x |   1.337 ms | 0.09% |   1.319 ms | 0.00% |   1.628T |    398x |   1.309 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    442x |   1.377 ms | 0.15% |   1.353 ms | 0.11% |   1.587T |    442x |   1.331 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    388x |  10.466 ms | 0.03% |  10.444 ms | 0.03% |   1.645T |    388x |  10.429 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.311 ms | 0.01% |  81.288 ms | 0.01% |   1.691T |    185x |  81.257 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    330x |   1.377 ms | 0.12% |   1.353 ms | 0.10% |   1.587T |    393x |   1.331 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    404x |  10.473 ms | 0.03% |  10.451 ms | 0.03% |   1.644T |    404x |  10.429 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    185x |  81.312 ms | 0.01% |  81.290 ms | 0.01% |   1.691T |    185x |  81.259 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    360x |   1.377 ms | 0.12% |   1.354 ms | 0.10% |   1.587T |    394x |   1.331 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    350x |  10.474 ms | 0.03% |  10.452 ms | 0.03% |   1.644T |    350x |  10.430 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.322 ms | 0.01% |  81.300 ms | 0.01% |   1.691T |    185x |  81.260 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    362x |   1.377 ms | 0.11% |   1.354 ms | 0.10% |   1.586T |    394x |   1.331 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    316x |   1.377 ms | 0.12% |   1.354 ms | 0.10% |   1.586T |    393x |   1.331 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    326x | 412.441 us | 0.41% | 373.891 us | 0.22% |   5.744T |   1437x | 360.056 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    354x |   1.574 ms | 0.20% |   1.534 ms | 0.13% |  11.201T |    354x |   1.531 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    394x |   7.824 ms | 0.09% |   7.785 ms | 0.09% |  17.655T |    394x |   7.788 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    346x | 413.336 us | 0.45% | 374.610 us | 0.24% |   5.733T |   1437x | 360.221 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    402x |   1.581 ms | 0.15% |   1.541 ms | 0.12% |  11.148T |    402x |   1.531 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    656x |   7.841 ms | 0.15% |   7.802 ms | 0.15% |  17.616T |    656x |   7.816 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    414x | 413.253 us | 0.41% | 374.665 us | 0.22% |   5.732T |   1435x | 360.135 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    452x |   1.582 ms | 0.16% |   1.542 ms | 0.13% |  11.141T |    452x |   1.532 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    326x |   7.859 ms | 0.14% |   7.819 ms | 0.14% |  17.577T |    326x |   7.823 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    328x | 413.227 us | 0.42% | 374.901 us | 0.26% |   5.728T |   1433x | 360.565 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    308x | 412.980 us | 0.40% | 374.890 us | 0.26% |   5.728T |   1429x | 360.622 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    308x | 379.925 us | 0.36% | 347.275 us | 0.20% |   6.184T |   1568x | 325.910 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    320x |   1.486 ms | 0.16% |   1.452 ms | 0.14% |  11.831T |    362x |   1.446 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    334x |   7.379 ms | 0.14% |   7.345 ms | 0.14% |  18.711T |    334x |   7.347 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    584x | 379.592 us | 0.42% | 347.216 us | 0.20% |   6.185T |   1568x | 326.118 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    462x |   1.492 ms | 0.24% |   1.458 ms | 0.21% |  11.781T |    462x |   1.451 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    336x |   7.393 ms | 0.13% |   7.360 ms | 0.13% |  18.675T |    336x |   7.363 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    320x | 379.811 us | 0.40% | 347.221 us | 0.19% |   6.185T |   1570x | 326.032 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    414x |   1.494 ms | 0.26% |   1.461 ms | 0.20% |  11.763T |    414x |   1.453 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    530x |   7.416 ms | 0.12% |   7.383 ms | 0.12% |  18.615T |    530x |   7.387 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    310x | 379.740 us | 0.40% | 347.691 us | 0.26% |   6.176T |   1563x | 327.978 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    588x | 381.763 us | 0.71% | 347.429 us | 0.21% |   6.181T |   1556x | 327.519 us |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    600x | 262.247 us | 1.08% | 251.395 us | 1.06% |   8.542T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    986x |   1.024 ms | 1.17% |   1.013 ms | 1.18% |  16.961T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1184x |   6.056 ms | 1.26% |   6.045 ms | 1.26% |  22.738T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    770x | 266.213 us | 1.48% | 255.242 us | 1.53% |   8.414T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    982x |   1.030 ms | 1.16% |   1.019 ms | 1.16% |  16.860T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1126x |   6.091 ms | 1.26% |   6.080 ms | 1.27% |  22.604T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    570x | 262.649 us | 0.75% | 251.762 us | 0.77% |   8.530T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1136x |   1.036 ms | 1.48% |   1.026 ms | 1.53% |  16.746T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1150x |   6.096 ms | 1.23% |   6.086 ms | 1.23% |  22.584T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    470x |  31.869 ms | 0.29% |  31.859 ms | 0.29% |  67.406G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    452x |  33.179 ms | 0.26% |  33.169 ms | 0.26% |  64.744G |         |            |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    558x |   1.660 ms | 0.45% |   1.640 ms | 0.45% |   1.310T |    558x |   1.634 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    314x |  11.839 ms | 0.80% |  11.818 ms | 0.80% |   1.454T |    314x |  11.818 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    162x |  92.791 ms | 0.48% |  92.770 ms | 0.48% |   1.481T |    162x |  92.875 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    518x |   1.662 ms | 0.44% |   1.642 ms | 0.44% |   1.308T |    518x |   1.636 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    316x |  11.850 ms | 0.78% |  11.829 ms | 0.78% |   1.452T |    316x |  11.830 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    162x |  93.020 ms | 0.48% |  92.998 ms | 0.48% |   1.478T |    162x |  93.094 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    528x |   1.662 ms | 0.47% |   1.641 ms | 0.48% |   1.308T |    528x |   1.636 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    318x |  11.851 ms | 0.77% |  11.830 ms | 0.78% |   1.452T |    318x |  11.827 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    162x |  93.035 ms | 0.53% |  93.012 ms | 0.53% |   1.478T |    162x |  93.044 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    360x |   8.511 ms | 0.15% |   8.490 ms | 0.16% | 252.929G |    360x |   8.476 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    374x |   9.329 ms | 0.18% |   9.309 ms | 0.18% | 230.695G |    374x |   9.297 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    172x |   1.302 ms | 0.13% |   1.286 ms | 0.10% |   1.670T |    409x |   1.284 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    428x |   9.152 ms | 0.02% |   9.136 ms | 0.02% |   1.880T |    428x |   9.135 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    212x |  70.823 ms | 0.01% |  70.807 ms | 0.01% |   1.941T |    212x |  70.806 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    310x |   1.301 ms | 0.14% |   1.286 ms | 0.14% |   1.670T |    408x |   1.284 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    310x |   9.152 ms | 0.08% |   9.136 ms | 0.08% |   1.881T |    310x |   9.135 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    212x |  70.825 ms | 0.04% |  70.809 ms | 0.04% |   1.941T |    212x |  70.812 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    304x |   1.295 ms | 0.12% |   1.280 ms | 0.09% |   1.678T |    410x |   1.278 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    396x |   9.105 ms | 0.02% |   9.090 ms | 0.02% |   1.890T |    396x |   9.088 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.461 ms | 0.01% |  70.445 ms | 0.01% |   1.951T |    213x |  70.446 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    338x |   1.295 ms | 0.10% |   1.280 ms | 0.09% |   1.678T |    410x |   1.278 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    310x |   1.295 ms | 0.22% |   1.280 ms | 0.09% |   1.678T |    410x |   1.278 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    308x | 201.286 us | 0.72% | 174.089 us | 0.33% |  12.336T |   3237x | 155.370 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    356x | 773.569 us | 0.27% | 745.758 us | 0.23% |  23.037T |    703x | 737.686 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    376x |   4.450 ms | 1.04% |   4.422 ms | 1.05% |  31.081T |    376x |   4.474 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    382x | 199.950 us | 0.74% | 172.533 us | 0.43% |  12.447T |   9813x | 152.650 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    406x | 744.916 us | 0.34% | 716.671 us | 0.25% |  23.972T |    734x | 708.365 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    336x |   4.008 ms | 0.11% |   3.980 ms | 0.13% |  34.529T |    336x |   3.980 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    438x | 201.320 us | 0.69% | 174.371 us | 0.37% |  12.316T |   3229x | 154.847 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    360x | 767.953 us | 0.25% | 740.244 us | 0.21% |  23.208T |    709x | 731.623 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    416x |   4.293 ms | 0.58% |   4.266 ms | 0.58% |  32.219T |    416x |   4.309 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    496x | 201.773 us | 0.62% | 174.706 us | 0.45% |  12.292T |   3226x | 155.007 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    324x | 201.576 us | 0.72% | 174.679 us | 0.44% |  12.294T |   9582x | 155.211 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    310x | 459.445 us | 0.82% | 409.169 us | 0.30% |   5.248T |   1320x | 386.343 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    328x |   1.542 ms | 0.19% |   1.492 ms | 0.17% |  11.514T |    354x |   1.478 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    432x |   7.407 ms | 0.11% |   7.357 ms | 0.11% |  18.681T |    432x |   7.360 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             8095941 |     6.22e-16 |    9.63e-01 |   2147483648 |    318x |   1.466 ms | 0.27% |   1.415 ms | 0.09% |   1.518T |    374x |   1.392 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5359117 |     1.34e-15 |    2.51e+00 |  17179869184 |    328x |  10.334 ms | 0.03% |  10.283 ms | 0.01% |   1.671T |    328x |  10.240 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.08e-15 |    2.67e+00 | 137438953472 |    185x |  81.219 ms | 0.01% |  81.167 ms | 0.01% |   1.693T |    185x |  81.105 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           201202399 |     6.22e-16 |    9.21e-01 |   2147483648 |    342x |   1.465 ms | 0.19% |   1.415 ms | 0.10% |   1.517T |    374x |   1.393 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            60174102 |     1.34e-15 |    2.34e+00 |  17179869184 |    306x |  10.334 ms | 0.03% |  10.284 ms | 0.02% |   1.671T |    306x |  10.241 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.08e-15 |    2.61e+00 | 137438953472 |    185x |  81.231 ms | 0.01% |  81.180 ms | 0.01% |   1.693T |    185x |  81.115 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    374x |   1.463 ms | 0.23% |   1.414 ms | 0.19% |   1.518T |    374x |   1.393 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    316x |   1.459 ms | 0.16% |   1.410 ms | 0.10% |   1.523T |    376x |   1.387 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    502x | 900.294 us | 1.19% | 876.498 us | 1.22% |   2.450T |    574x | 895.066 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    488x |   6.659 ms | 1.39% |   6.635 ms | 1.39% |   2.589T |    488x |   6.694 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    282x |  53.295 ms | 0.82% |  53.269 ms | 0.82% |   2.580T |    280x |  53.625 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    550x | 915.226 us | 1.13% | 891.394 us | 1.17% |   2.409T |    565x | 910.483 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    392x |   6.776 ms | 1.63% |   6.752 ms | 1.64% |   2.544T |    392x |   6.785 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    278x |  53.963 ms | 0.80% |  53.939 ms | 0.80% |   2.548T |    278x |  54.094 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    612x | 920.151 us | 1.21% | 896.181 us | 1.26% |   2.396T |    612x | 916.297 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    370x |   6.803 ms | 1.65% |   6.779 ms | 1.66% |   2.534T |    370x |   6.819 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    277x |  54.163 ms | 0.79% |  54.139 ms | 0.79% |   2.539T |    277x |  54.308 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    412x |   4.059 ms | 0.24% |   4.036 ms | 0.24% | 532.115G |    412x |   4.018 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    404x |   4.445 ms | 0.20% |   4.421 ms | 0.20% | 485.719G |    404x |   4.405 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    300x | 275.774 us | 0.55% | 243.355 us | 0.31% |   8.824T |   2275x | 221.773 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    310x |   1.034 ms | 0.21% |   1.000 ms | 0.18% |  17.179T |    523x | 992.740 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    404x |   5.658 ms | 0.54% |   5.625 ms | 0.55% |  24.434T |    404x |   5.670 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    316x | 276.071 us | 0.58% | 243.296 us | 0.31% |   8.827T |   2271x | 221.577 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    340x |   1.036 ms | 0.21% |   1.002 ms | 0.19% |  17.142T |    523x | 994.543 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    438x |   5.629 ms | 0.45% |   5.596 ms | 0.45% |  24.562T |    438x |   5.638 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    394x | 275.877 us | 0.56% | 243.530 us | 0.34% |   8.818T |   2271x | 221.836 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    356x |   1.038 ms | 0.21% |   1.004 ms | 0.18% |  17.106T |    520x | 997.039 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    450x |   5.671 ms | 0.51% |   5.637 ms | 0.51% |  24.381T |    450x |   5.679 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    332x | 276.429 us | 0.57% | 243.598 us | 0.34% |   8.816T |   2263x | 221.955 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    612x | 276.324 us | 0.54% | 243.872 us | 0.35% |   8.806T |   2258x | 222.122 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    332x | 309.702 us | 2.06% | 270.870 us | 0.33% |   7.928T |   1989x | 256.648 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    308x |   1.130 ms | 0.18% |   1.090 ms | 0.15% |  15.759T |    483x |   1.077 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    344x |   6.091 ms | 0.19% |   6.052 ms | 0.19% |  22.710T |    344x |   6.097 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    378x | 309.866 us | 0.63% | 270.664 us | 0.34% |   7.934T |   1994x | 256.671 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    330x |   1.130 ms | 0.21% |   1.090 ms | 0.16% |  15.763T |    485x |   1.079 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    582x |   6.101 ms | 0.21% |   6.061 ms | 0.22% |  22.676T |    582x |   6.100 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    348x | 309.237 us | 0.56% | 270.584 us | 0.35% |   7.936T |   1982x | 256.697 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    374x |   1.129 ms | 0.23% |   1.089 ms | 0.14% |  15.771T |    484x |   1.078 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    558x |   6.102 ms | 0.23% |   6.062 ms | 0.23% |  22.672T |    558x |   6.103 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    432x | 310.142 us | 0.54% | 271.676 us | 0.28% |   7.905T |   1990x | 257.298 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    364x | 310.342 us | 0.50% | 271.407 us | 0.23% |   7.912T |   1979x | 257.227 us |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    896x | 279.053 us | 3.28% | 267.688 us | 3.04% |   8.022T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    998x |   1.075 ms | 1.30% |   1.063 ms | 1.31% |  16.159T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1198x |   6.352 ms | 1.23% |   6.341 ms | 1.24% |  21.674T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1072x | 283.551 us | 3.58% | 272.265 us | 3.69% |   7.887T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    876x |   1.078 ms | 1.30% |   1.066 ms | 1.31% |  16.110T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1166x |   6.376 ms | 1.25% |   6.364 ms | 1.25% |  21.596T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    660x | 277.891 us | 1.45% | 266.569 us | 1.49% |   8.056T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    790x |   1.075 ms | 1.29% |   1.064 ms | 1.31% |  16.153T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1178x |   6.356 ms | 1.23% |   6.345 ms | 1.23% |  21.661T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    399x |  37.574 ms | 0.46% |  37.564 ms | 0.46% |  57.169G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    385x |  38.959 ms | 0.45% |  38.948 ms | 0.45% |  55.137G |         |            |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    384x | 237.357 us | 0.79% | 203.243 us | 0.45% |  10.566T |   2680x | 189.834 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    314x | 875.120 us | 0.26% | 840.775 us | 0.23% |  20.433T |    623x | 831.878 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    394x |   4.984 ms | 0.87% |   4.950 ms | 0.88% |  27.765T |    394x |   5.001 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    386x | 236.113 us | 0.72% | 202.677 us | 0.50% |  10.596T |   2696x | 189.320 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    438x | 875.868 us | 0.27% | 841.208 us | 0.23% |  20.423T |    625x | 831.724 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    384x |   4.983 ms | 1.09% |   4.948 ms | 0.89% |  27.778T |    384x |   5.000 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    346x | 236.139 us | 0.68% | 203.086 us | 0.46% |  10.574T |   2686x | 189.753 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    372x | 875.134 us | 0.28% | 840.582 us | 0.22% |  20.438T |    624x | 831.756 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    380x |   4.979 ms | 0.88% |   4.945 ms | 0.88% |  27.794T |    380x |   4.995 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    358x | 235.787 us | 0.71% | 202.573 us | 0.45% |  10.601T |   2661x | 188.987 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    348x | 236.715 us | 0.65% | 202.894 us | 0.51% |  10.584T |   2679x | 189.552 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    314x | 493.158 us | 0.43% | 437.203 us | 0.18% |   4.912T |   1208x | 426.178 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    464x |   1.634 ms | 0.19% |   1.577 ms | 0.14% |  10.894T |    464x |   1.560 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    352x |   7.951 ms | 0.12% |   7.894 ms | 0.12% |  17.410T |    352x |   7.895 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |     10x | 497.285 us | 0.68% | 437.248 us | 0.00% |   4.911T |   1208x | 426.195 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    364x |   1.635 ms | 0.19% |   1.577 ms | 0.14% |  10.891T |    364x |   1.560 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    366x |   7.949 ms | 0.12% |   7.892 ms | 0.11% |  17.416T |    366x |   7.893 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |     10x | 493.883 us | 0.44% | 437.248 us | 0.00% |   4.911T |   1205x | 426.060 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    326x |   1.633 ms | 0.17% |   1.576 ms | 0.13% |  10.899T |    335x |   1.560 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    314x |   7.932 ms | 0.10% |   7.876 ms | 0.10% |  17.449T |    314x |   7.879 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    324x |   1.497 ms | 0.15% |   1.442 ms | 0.08% |   1.489T |    368x |   1.418 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    382x |   1.497 ms | 0.23% |   1.441 ms | 0.20% |   1.490T |    382x |   1.419 ms |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 5090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    390x |   6.796 ms | 1.70% |   6.772 ms | 1.71% |   2.537T |    390x |   6.818 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    396x |   6.900 ms | 1.47% |   6.877 ms | 1.48% |   2.498T |    396x |   6.912 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    334x |   7.146 ms | 1.92% |   7.122 ms | 1.93% |   2.412T |    334x |   7.162 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    344x |   8.187 ms | 0.63% |   8.164 ms | 0.64% |   2.104T |    344x |   8.159 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    368x |  11.901 ms | 0.41% |  11.877 ms | 0.41% |   1.446T |    368x |  11.916 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    340x |  12.703 ms | 0.63% |  12.680 ms | 0.63% |   1.355T |    340x |  12.675 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    541x |  27.726 ms | 0.67% |  27.702 ms | 0.67% |   2.481T |    541x |  27.737 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |    776x |   1.331 ms | 1.62% |   1.320 ms | 1.63% |  13.012T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1096x |   3.762 ms | 0.34% |   3.752 ms | 0.34% |   4.579T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1202x |  11.636 ms | 0.35% |  11.625 ms | 0.35% |   1.478T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |    932x |   1.623 ms | 0.43% |   1.612 ms | 0.43% |  10.657T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |    950x |   2.790 ms | 0.29% |   2.780 ms | 0.29% |   6.180T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1206x |   5.193 ms | 0.23% |   5.182 ms | 0.23% |   3.315T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1172x |   3.959 ms | 0.66% |   3.948 ms | 0.66% |  17.406T |         |            |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    318x |  11.873 ms | 0.73% |  11.852 ms | 0.73% |   1.450T |    318x |  11.849 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    396x |  11.900 ms | 0.65% |  11.878 ms | 0.66% |   1.446T |    396x |  11.867 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    342x |  12.035 ms | 0.68% |  12.013 ms | 0.69% |   1.430T |    342x |  12.011 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    754x |  18.752 ms | 1.17% |  18.731 ms | 1.17% | 917.201G |    754x |  18.731 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    368x |  40.765 ms | 0.18% |  40.743 ms | 0.18% | 421.662G |    368x |  40.723 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    291x |  51.596 ms | 0.13% |  51.574 ms | 0.13% | 333.110G |    291x |  51.552 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    313x |  47.975 ms | 0.26% |  47.953 ms | 0.26% |   1.433T |    313x |  47.939 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    348x |  10.432 ms | 0.01% |  10.415 ms | 0.01% |   1.649T |    348x |  10.412 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    320x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    320x |  10.358 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    326x |  10.379 ms | 0.02% |  10.362 ms | 0.01% |   1.658T |    326x |  10.359 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    368x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    368x |  10.359 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    566x |  10.380 ms | 0.01% |  10.363 ms | 0.01% |   1.658T |    566x |  10.359 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    324x |  10.379 ms | 0.01% |  10.363 ms | 0.01% |   1.658T |    324x |  10.359 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    362x |  41.411 ms | 0.01% |  41.394 ms | 0.01% |   1.660T |    362x |  41.387 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    334x |   1.028 ms | 0.22% | 993.026 us | 0.18% |  17.301T |    528x | 986.430 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    322x |   1.029 ms | 0.22% | 993.478 us | 0.17% |  17.293T |    529x | 986.865 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    462x |   1.031 ms | 0.22% | 995.501 us | 0.21% |  17.258T |    526x | 987.650 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    492x |   1.033 ms | 0.24% | 998.298 us | 0.22% |  17.209T |    526x | 990.132 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    400x |   1.035 ms | 0.36% | 999.378 us | 0.21% |  17.191T |    524x | 991.089 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    398x |   1.024 ms | 0.55% | 988.629 us | 0.19% |  17.377T |    530x | 980.194 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    334x |   3.749 ms | 0.18% |   3.714 ms | 0.18% |  18.503T |    334x |   3.704 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    400x | 775.339 us | 0.82% | 746.336 us | 0.23% |  23.019T |    700x | 738.161 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    340x | 774.829 us | 0.45% | 746.027 us | 0.25% |  23.028T |    697x | 738.383 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    374x | 775.103 us | 0.26% | 746.233 us | 0.24% |  23.022T |    699x | 738.360 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    398x | 775.962 us | 0.27% | 747.052 us | 0.25% |  22.997T |    697x | 739.350 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    360x | 776.052 us | 0.28% | 747.056 us | 0.24% |  22.997T |    700x | 738.816 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    372x | 762.747 us | 0.23% | 733.842 us | 0.20% |  23.411T |    714x | 725.201 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    502x |   2.805 ms | 0.17% |   2.777 ms | 0.17% |  24.750T |    502x |   2.766 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    322x |   1.545 ms | 0.23% |   1.492 ms | 0.16% |  11.511T |    353x |   1.478 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    342x |   1.544 ms | 0.20% |   1.492 ms | 0.16% |  11.512T |    353x |   1.479 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    358x |   1.544 ms | 0.19% |   1.492 ms | 0.15% |  11.513T |    358x |   1.478 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    384x |   1.546 ms | 0.22% |   1.494 ms | 0.19% |  11.500T |    384x |   1.481 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    356x |   1.172 ms | 0.25% |   1.119 ms | 0.21% |  15.350T |    474x |   1.107 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    348x |   1.152 ms | 0.29% |   1.100 ms | 0.20% |  15.616T |    479x |   1.088 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    338x |   5.483 ms | 0.28% |   5.430 ms | 0.14% |  12.655T |    338x |   5.416 ms |
