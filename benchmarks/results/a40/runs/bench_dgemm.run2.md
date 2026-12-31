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
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.801213ms GPU, 0.817976ms CPU, 0.72s total GPU, 0.76s total wall, 902x 
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.670205ms GPU, 3.687704ms CPU, 3.95s total GPU, 3.99s total wall, 1076x 
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 20.928363ms GPU, 20.946487ms CPU, 14.98s total GPU, 15.01s total wall, 716x 
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.803531ms GPU, 0.820311ms CPU, 0.92s total GPU, 0.96s total wall, 1144x 
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 3.675732ms GPU, 3.693239ms CPU, 4.32s total GPU, 4.37s total wall, 1176x 
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 21.039277ms GPU, 21.058820ms CPU, 14.98s total GPU, 15.01s total wall, 712x 
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.810512ms GPU, 0.828260ms CPU, 0.89s total GPU, 0.94s total wall, 1102x 
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 3.696329ms GPU, 3.715047ms CPU, 5.20s total GPU, 5.26s total wall, 1408x 
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 20.963870ms GPU, 20.983383ms CPU, 14.99s total GPU, 15.02s total wall, 715x 
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 123.064426ms GPU, 123.084859ms CPU, 15.01s total GPU, 15.02s total wall, 122x 
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 127.592474ms GPU, 127.612653ms CPU, 15.06s total GPU, 15.06s total wall, 118x 
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.790486ms GPU, 0.808141ms CPU, 0.69s total GPU, 0.73s total wall, 878x 
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 3.587427ms GPU, 3.605599ms CPU, 4.43s total GPU, 4.48s total wall, 1236x 
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 19.954062ms GPU, 19.972754ms CPU, 14.99s total GPU, 15.02s total wall, 751x 
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.790072ms GPU, 0.807539ms CPU, 0.66s total GPU, 0.69s total wall, 832x 
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 3.590630ms GPU, 3.608942ms CPU, 4.11s total GPU, 4.16s total wall, 1146x 
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 19.993291ms GPU, 20.012190ms CPU, 14.97s total GPU, 15.01s total wall, 749x 
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.789210ms GPU, 0.806786ms CPU, 0.67s total GPU, 0.70s total wall, 850x 
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 3.589552ms GPU, 3.607655ms CPU, 4.14s total GPU, 4.19s total wall, 1154x 
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 19.949652ms GPU, 19.968478ms CPU, 14.98s total GPU, 15.01s total wall, 751x 
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 103.513357ms GPU, 103.530343ms CPU, 15.01s total GPU, 15.01s total wall, 145x 
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 107.378132ms GPU, 107.394837ms CPU, 15.03s total GPU, 15.04s total wall, 140x 
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 3.312182ms GPU, 3.353421ms CPU, 1.89s total GPU, 1.93s total wall, 572x 
Pass: Batch: 3.317309ms GPU, 1.90s total GPU, 1.90s total wall, 572x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 22.763338ms GPU, 22.805897ms CPU, 7.83s total GPU, 7.85s total wall, 344x 
Pass: Batch: 22.787920ms GPU, 7.84s total GPU, 7.84s total wall, 344x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 176.032327ms GPU, 176.081928ms CPU, 15.14s total GPU, 15.14s total wall, 86x 
Pass: Batch: 176.141635ms GPU, 15.15s total GPU, 15.15s total wall, 86x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 3.307897ms GPU, 3.349308ms CPU, 1.84s total GPU, 1.87s total wall, 556x 
Pass: Batch: 3.319007ms GPU, 1.85s total GPU, 1.85s total wall, 556x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 22.742490ms GPU, 22.784964ms CPU, 7.37s total GPU, 7.39s total wall, 324x 
Pass: Batch: 22.772107ms GPU, 7.38s total GPU, 7.38s total wall, 324x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 175.920234ms GPU, 175.969040ms CPU, 15.13s total GPU, 15.14s total wall, 86x 
Pass: Batch: 176.119315ms GPU, 15.15s total GPU, 15.15s total wall, 86x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 3.303005ms GPU, 3.344107ms CPU, 1.86s total GPU, 1.89s total wall, 562x 
Pass: Batch: 3.317172ms GPU, 1.86s total GPU, 1.86s total wall, 562x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 22.746553ms GPU, 22.789369ms CPU, 9.92s total GPU, 9.94s total wall, 436x 
Pass: Batch: 22.767856ms GPU, 9.93s total GPU, 9.93s total wall, 436x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 175.812489ms GPU, 175.861623ms CPU, 15.12s total GPU, 15.13s total wall, 86x 
Pass: Batch: 175.986678ms GPU, 15.13s total GPU, 15.14s total wall, 86x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 7.166382ms GPU, 7.207306ms CPU, 2.34s total GPU, 2.36s total wall, 326x 
Pass: Batch: 7.171914ms GPU, 2.34s total GPU, 2.34s total wall, 326x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 7.792337ms GPU, 7.833199ms CPU, 4.13s total GPU, 4.16s total wall, 530x 
Pass: Batch: 7.800173ms GPU, 4.13s total GPU, 4.13s total wall, 530x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 6.374084ms GPU, 6.410431ms CPU, 3.57s total GPU, 3.60s total wall, 560x 
Pass: Batch: 6.379491ms GPU, 3.57s total GPU, 3.57s total wall, 560x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 47.445462ms GPU, 47.484088ms CPU, 14.99s total GPU, 15.01s total wall, 316x 
Pass: Batch: 47.473838ms GPU, 15.00s total GPU, 15.00s total wall, 316x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 378.147279ms GPU, 378.196099ms CPU, 15.13s total GPU, 15.13s total wall, 40x 
Pass: Batch: 378.398653ms GPU, 15.14s total GPU, 15.14s total wall, 40x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 6.376518ms GPU, 6.412786ms CPU, 3.94s total GPU, 3.97s total wall, 618x 
Pass: Batch: 6.380652ms GPU, 3.94s total GPU, 3.94s total wall, 618x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 47.448894ms GPU, 47.487399ms CPU, 14.99s total GPU, 15.01s total wall, 316x 
Pass: Batch: 47.470533ms GPU, 15.00s total GPU, 15.00s total wall, 316x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 378.025959ms GPU, 378.074677ms CPU, 15.12s total GPU, 15.12s total wall, 40x 
Pass: Batch: 378.636220ms GPU, 15.15s total GPU, 15.15s total wall, 40x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 6.373974ms GPU, 6.410284ms CPU, 4.91s total GPU, 4.95s total wall, 770x 
Pass: Batch: 6.379323ms GPU, 4.91s total GPU, 4.91s total wall, 770x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 47.427701ms GPU, 47.466152ms CPU, 14.99s total GPU, 15.01s total wall, 316x 
Pass: Batch: 47.444581ms GPU, 14.99s total GPU, 14.99s total wall, 316x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 378.142821ms GPU, 378.191648ms CPU, 15.13s total GPU, 15.13s total wall, 40x 
Pass: Batch: 378.219395ms GPU, 15.13s total GPU, 15.13s total wall, 40x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 26.179816ms GPU, 26.216977ms CPU, 11.20s total GPU, 11.23s total wall, 428x 
Pass: Batch: 26.172794ms GPU, 11.20s total GPU, 11.20s total wall, 428x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 28.633392ms GPU, 28.670643ms CPU, 10.42s total GPU, 10.44s total wall, 364x 
Pass: Batch: 28.626401ms GPU, 10.42s total GPU, 10.42s total wall, 364x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 3.955070ms GPU, 3.981161ms CPU, 1.43s total GPU, 1.45s total wall, 362x 
Pass: Batch: 3.947520ms GPU, 1.43s total GPU, 1.43s total wall, 362x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 29.688256ms GPU, 29.715030ms CPU, 10.15s total GPU, 10.17s total wall, 342x 
Pass: Batch: 29.685909ms GPU, 10.15s total GPU, 10.15s total wall, 342x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 237.380433ms GPU, 237.412240ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.378821ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 3.949927ms GPU, 3.975855ms CPU, 1.18s total GPU, 1.20s total wall, 300x 
Pass: Batch: 3.947650ms GPU, 1.18s total GPU, 1.18s total wall, 300x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 29.689604ms GPU, 29.716409ms CPU, 14.99s total GPU, 15.02s total wall, 505x 
Pass: Batch: 29.687063ms GPU, 14.99s total GPU, 14.99s total wall, 505x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 237.378098ms GPU, 237.410047ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.376087ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 3.949679ms GPU, 3.975707ms CPU, 1.67s total GPU, 1.69s total wall, 424x 
Pass: Batch: 3.947467ms GPU, 1.67s total GPU, 1.67s total wall, 424x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 29.688477ms GPU, 29.715371ms CPU, 10.39s total GPU, 10.41s total wall, 350x 
Pass: Batch: 29.686093ms GPU, 10.39s total GPU, 10.39s total wall, 350x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 237.377425ms GPU, 237.409600ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.375870ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 3.950171ms GPU, 3.976285ms CPU, 0.88s total GPU, 0.89s total wall, 224x 
Pass: Batch: 3.947493ms GPU, 0.88s total GPU, 0.88s total wall, 224x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 3.949645ms GPU, 3.975413ms CPU, 1.42s total GPU, 1.44s total wall, 360x 
Pass: Batch: 3.947415ms GPU, 1.42s total GPU, 1.42s total wall, 360x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.063995ms GPU, 1.114940ms CPU, 0.54s total GPU, 0.57s total wall, 506x 
Pass: Batch: 1.085151ms GPU, 0.55s total GPU, 0.55s total wall, 506x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.036173ms GPU, 7.088313ms CPU, 3.48s total GPU, 3.51s total wall, 494x 
Pass: Batch: 7.084753ms GPU, 3.50s total GPU, 3.50s total wall, 494x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 49.266890ms GPU, 49.322267ms CPU, 14.98s total GPU, 15.00s total wall, 304x 
Pass: Batch: 49.042766ms GPU, 14.91s total GPU, 14.91s total wall, 304x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.082481ms GPU, 1.133713ms CPU, 0.47s total GPU, 0.50s total wall, 436x 
Pass: Batch: 1.102369ms GPU, 0.53s total GPU, 0.53s total wall, 479x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.139190ms GPU, 7.191360ms CPU, 3.17s total GPU, 3.20s total wall, 444x 
Pass: Batch: 7.162670ms GPU, 3.18s total GPU, 3.18s total wall, 444x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 49.933967ms GPU, 49.989450ms CPU, 14.98s total GPU, 15.00s total wall, 300x 
Pass: Batch: 50.658402ms GPU, 15.20s total GPU, 15.20s total wall, 300x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.085774ms GPU, 1.136659ms CPU, 0.44s total GPU, 0.47s total wall, 402x 
Pass: Batch: 1.101843ms GPU, 0.53s total GPU, 0.53s total wall, 480x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.165302ms GPU, 7.217346ms CPU, 3.61s total GPU, 3.65s total wall, 504x 
Pass: Batch: 7.186202ms GPU, 3.62s total GPU, 3.62s total wall, 504x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 50.514317ms GPU, 50.569970ms CPU, 15.00s total GPU, 15.03s total wall, 297x 
Pass: Batch: 50.574502ms GPU, 15.02s total GPU, 15.02s total wall, 297x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.060212ms GPU, 1.111000ms CPU, 0.41s total GPU, 0.44s total wall, 390x 
Pass: Batch: 1.068719ms GPU, 0.52s total GPU, 0.52s total wall, 489x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.060808ms GPU, 1.111755ms CPU, 0.39s total GPU, 0.41s total wall, 366x 
Pass: Batch: 1.074640ms GPU, 0.53s total GPU, 0.53s total wall, 490x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.945798ms GPU, 0.996873ms CPU, 0.43s total GPU, 0.46s total wall, 452x 
Pass: Batch: 0.961920ms GPU, 0.53s total GPU, 0.53s total wall, 547x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.091378ms GPU, 6.143064ms CPU, 2.68s total GPU, 2.71s total wall, 440x 
Pass: Batch: 6.115405ms GPU, 2.69s total GPU, 2.69s total wall, 440x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Warn: GPU throttled below threshold (1303.75 MHz / 1740.00 MHz) (75% < 75%) on sample 22. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.15 MHz / 1740.00 MHz) (74% < 75%) on sample 45. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.91 MHz / 1740.00 MHz) (75% < 75%) on sample 68. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 38.451479ms GPU, 38.506740ms CPU, 14.69s total GPU, 15.01s total wall, 382x 
Pass: Batch: 38.532616ms GPU, 14.72s total GPU, 14.72s total wall, 382x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.947829ms GPU, 0.998789ms CPU, 0.44s total GPU, 0.47s total wall, 462x 
Pass: Batch: 0.962921ms GPU, 0.53s total GPU, 0.53s total wall, 550x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.096446ms GPU, 6.148245ms CPU, 3.34s total GPU, 3.38s total wall, 548x 
Pass: Batch: 6.113441ms GPU, 3.35s total GPU, 3.35s total wall, 548x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 38.580516ms GPU, 38.635510ms CPU, 15.01s total GPU, 15.04s total wall, 389x 
Pass: Batch: 38.514656ms GPU, 14.98s total GPU, 14.98s total wall, 389x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.948406ms GPU, 0.999240ms CPU, 0.35s total GPU, 0.38s total wall, 370x 
Pass: Batch: 0.957040ms GPU, 0.52s total GPU, 0.52s total wall, 548x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.093239ms GPU, 6.144976ms CPU, 3.69s total GPU, 3.74s total wall, 606x 
Pass: Batch: 6.115032ms GPU, 3.71s total GPU, 3.71s total wall, 606x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 38.429636ms GPU, 38.484390ms CPU, 14.99s total GPU, 15.02s total wall, 390x 
Pass: Batch: 38.588196ms GPU, 15.05s total GPU, 15.05s total wall, 390x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.922264ms GPU, 0.973179ms CPU, 0.29s total GPU, 0.31s total wall, 310x 
Pass: Batch: 0.926533ms GPU, 0.52s total GPU, 0.52s total wall, 565x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.921666ms GPU, 0.972460ms CPU, 0.29s total GPU, 0.31s total wall, 312x 
Pass: Batch: 0.931268ms GPU, 0.53s total GPU, 0.53s total wall, 564x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.702759ms GPU, 0.753524ms CPU, 0.28s total GPU, 0.30s total wall, 392x 
Pass: Batch: 0.713627ms GPU, 0.53s total GPU, 0.53s total wall, 740x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.230471ms GPU, 4.282132ms CPU, 2.60s total GPU, 2.64s total wall, 614x 
Pass: Batch: 4.250007ms GPU, 2.61s total GPU, 2.61s total wall, 614x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.403580ms GPU, 25.457457ms CPU, 14.96s total GPU, 15.01s total wall, 589x 
Pass: Batch: 25.448651ms GPU, 14.99s total GPU, 14.99s total wall, 589x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.706167ms GPU, 0.756785ms CPU, 0.23s total GPU, 0.25s total wall, 326x 
Pass: Batch: 0.714013ms GPU, 0.53s total GPU, 0.53s total wall, 737x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.221253ms GPU, 4.272851ms CPU, 1.57s total GPU, 1.60s total wall, 372x 
Pass: Batch: 4.242140ms GPU, 1.58s total GPU, 1.58s total wall, 372x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.403277ms GPU, 25.457158ms CPU, 14.96s total GPU, 15.01s total wall, 589x 
Pass: Batch: 25.452493ms GPU, 14.99s total GPU, 14.99s total wall, 589x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.703997ms GPU, 0.755006ms CPU, 0.22s total GPU, 0.25s total wall, 318x 
Pass: Batch: 0.714387ms GPU, 0.53s total GPU, 0.53s total wall, 741x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.226985ms GPU, 4.278526ms CPU, 1.45s total GPU, 1.47s total wall, 342x 
Pass: Batch: 4.237084ms GPU, 1.45s total GPU, 1.45s total wall, 342x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.402283ms GPU, 25.455864ms CPU, 14.96s total GPU, 15.01s total wall, 589x 
Pass: Batch: 25.446022ms GPU, 14.99s total GPU, 14.99s total wall, 589x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.698090ms GPU, 0.748434ms CPU, 0.22s total GPU, 0.25s total wall, 320x 
Pass: Batch: 0.693023ms GPU, 0.52s total GPU, 0.52s total wall, 747x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.693881ms GPU, 0.744246ms CPU, 0.23s total GPU, 0.26s total wall, 338x 
Pass: Batch: 0.693167ms GPU, 0.52s total GPU, 0.52s total wall, 750x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.991131ms GPU, 1.033024ms CPU, 0.34s total GPU, 0.36s total wall, 346x 
Pass: Batch: 1.009721ms GPU, 0.52s total GPU, 0.52s total wall, 519x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.841675ms GPU, 6.884562ms CPU, 3.49s total GPU, 3.52s total wall, 510x 
Pass: Batch: 6.852865ms GPU, 3.49s total GPU, 3.50s total wall, 510x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Warn: GPU throttled below threshold (1286.81 MHz / 1740.00 MHz) (74% < 75%) on sample 62. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 46.996570ms GPU, 47.042259ms CPU, 14.90s total GPU, 15.02s total wall, 317x 
Pass: Batch: 46.393363ms GPU, 14.71s total GPU, 14.71s total wall, 317x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.955459ms GPU, 0.996966ms CPU, 0.29s total GPU, 0.31s total wall, 304x 
Pass: Batch: 0.959597ms GPU, 0.51s total GPU, 0.51s total wall, 534x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.426627ms GPU, 6.469027ms CPU, 2.29s total GPU, 2.31s total wall, 356x 
Pass: Batch: 6.435547ms GPU, 2.29s total GPU, 2.29s total wall, 356x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 41.247401ms GPU, 41.292022ms CPU, 15.01s total GPU, 15.04s total wall, 364x 
Pass: Batch: 41.021334ms GPU, 14.93s total GPU, 14.93s total wall, 364x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.954711ms GPU, 0.996187ms CPU, 0.30s total GPU, 0.32s total wall, 314x 
Pass: Batch: 0.958301ms GPU, 0.52s total GPU, 0.52s total wall, 541x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.405701ms GPU, 6.448066ms CPU, 2.87s total GPU, 2.90s total wall, 448x 
Pass: Batch: 6.419346ms GPU, 2.88s total GPU, 2.88s total wall, 448x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 40.911576ms GPU, 40.956220ms CPU, 15.01s total GPU, 15.04s total wall, 367x 
Pass: Batch: 40.928889ms GPU, 15.02s total GPU, 15.02s total wall, 367x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.959629ms GPU, 1.001161ms CPU, 0.36s total GPU, 0.38s total wall, 372x 
Pass: Batch: 0.976419ms GPU, 0.52s total GPU, 0.52s total wall, 537x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.967731ms GPU, 1.009451ms CPU, 0.35s total GPU, 0.37s total wall, 364x 
Pass: Batch: 0.977400ms GPU, 0.52s total GPU, 0.52s total wall, 532x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.854353ms GPU, 0.896045ms CPU, 0.31s total GPU, 0.33s total wall, 358x 
Pass: Batch: 0.863353ms GPU, 0.52s total GPU, 0.52s total wall, 599x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.765233ms GPU, 5.807854ms CPU, 2.56s total GPU, 2.59s total wall, 444x 
Pass: Batch: 5.780132ms GPU, 2.57s total GPU, 2.57s total wall, 444x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Warn: GPU throttled below threshold (1285.28 MHz / 1740.00 MHz) (74% < 75%) on sample 23. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1292.26 MHz / 1740.00 MHz) (74% < 75%) on sample 46. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 37.193378ms GPU, 37.239002ms CPU, 14.80s total GPU, 15.03s total wall, 398x 
Pass: Batch: 37.304245ms GPU, 14.85s total GPU, 14.85s total wall, 398x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.825647ms GPU, 0.866897ms CPU, 0.28s total GPU, 0.31s total wall, 344x 
Pass: Batch: 0.822880ms GPU, 0.51s total GPU, 0.51s total wall, 625x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.379815ms GPU, 5.421916ms CPU, 2.12s total GPU, 2.14s total wall, 394x 
Pass: Batch: 5.390159ms GPU, 2.12s total GPU, 2.12s total wall, 394x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 33.773603ms GPU, 33.818301ms CPU, 15.00s total GPU, 15.02s total wall, 444x 
Pass: Batch: 33.795919ms GPU, 15.01s total GPU, 15.01s total wall, 444x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.822108ms GPU, 0.863359ms CPU, 0.26s total GPU, 0.28s total wall, 312x 
Pass: Batch: 0.819195ms GPU, 0.51s total GPU, 0.51s total wall, 627x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.345261ms GPU, 5.387340ms CPU, 2.60s total GPU, 2.63s total wall, 486x 
Pass: Batch: 5.360267ms GPU, 2.61s total GPU, 2.61s total wall, 486x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 33.385025ms GPU, 33.429367ms CPU, 14.99s total GPU, 15.02s total wall, 449x 
Pass: Batch: 33.410894ms GPU, 15.00s total GPU, 15.00s total wall, 449x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.825693ms GPU, 0.867003ms CPU, 0.47s total GPU, 0.50s total wall, 564x 
Pass: Batch: 0.834449ms GPU, 0.51s total GPU, 0.51s total wall, 617x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.829139ms GPU, 0.870455ms CPU, 0.33s total GPU, 0.35s total wall, 394x 
Pass: Batch: 0.833651ms GPU, 0.51s total GPU, 0.51s total wall, 616x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.611506ms GPU, 0.653004ms CPU, 0.25s total GPU, 0.27s total wall, 408x 
Pass: Batch: 0.621149ms GPU, 0.52s total GPU, 0.52s total wall, 834x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.894421ms GPU, 3.936986ms CPU, 1.31s total GPU, 1.33s total wall, 336x 
Pass: Batch: 3.917086ms GPU, 1.32s total GPU, 1.32s total wall, 336x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Warn: GPU throttled below threshold (1284.25 MHz / 1740.00 MHz) (74% < 75%) on sample 37. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1289.67 MHz / 1740.00 MHz) (74% < 75%) on sample 74. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1255.84 MHz / 1740.00 MHz) (72% < 75%) on sample 110. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1247.23 MHz / 1740.00 MHz) (72% < 75%) on sample 146. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1259.32 MHz / 1740.00 MHz) (72% < 75%) on sample 182. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.52 MHz / 1740.00 MHz) (75% < 75%) on sample 218. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.42 MHz / 1740.00 MHz) (75% < 75%) on sample 255. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1239.84 MHz / 1740.00 MHz) (71% < 75%) on sample 291. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1246.07 MHz / 1740.00 MHz) (72% < 75%) on sample 327. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1282.12 MHz / 1740.00 MHz) (74% < 75%) on sample 363. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.25 MHz / 1740.00 MHz) (75% < 75%) on sample 400. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1258.34 MHz / 1740.00 MHz) (72% < 75%) on sample 436. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1285.31 MHz / 1740.00 MHz) (74% < 75%) on sample 472. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.22 MHz / 1740.00 MHz) (74% < 75%) on sample 508. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.00 MHz / 1740.00 MHz) (74% < 75%) on sample 545. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 23.939367ms GPU, 23.984493ms CPU, 13.79s total GPU, 15.02s total wall, 576x 
Pass: Batch: 24.238373ms GPU, 13.96s total GPU, 13.96s total wall, 576x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.608565ms GPU, 0.650079ms CPU, 0.22s total GPU, 0.24s total wall, 364x 
Pass: Batch: 0.599216ms GPU, 0.51s total GPU, 0.51s total wall, 848x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.612361ms GPU, 3.653929ms CPU, 1.58s total GPU, 1.61s total wall, 438x 
Pass: Batch: 3.617689ms GPU, 1.58s total GPU, 1.58s total wall, 438x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 21.646729ms GPU, 21.690060ms CPU, 14.96s total GPU, 15.00s total wall, 691x 
Pass: Batch: 21.672262ms GPU, 14.98s total GPU, 14.98s total wall, 691x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.604287ms GPU, 0.645786ms CPU, 0.20s total GPU, 0.22s total wall, 330x 
Pass: Batch: 0.598751ms GPU, 0.51s total GPU, 0.51s total wall, 846x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.575480ms GPU, 3.617102ms CPU, 2.03s total GPU, 2.07s total wall, 568x 
Pass: Batch: 3.585029ms GPU, 2.04s total GPU, 2.04s total wall, 568x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 21.278469ms GPU, 21.321623ms CPU, 14.96s total GPU, 15.00s total wall, 703x 
Pass: Batch: 21.296049ms GPU, 14.97s total GPU, 14.97s total wall, 703x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.599351ms GPU, 0.640714ms CPU, 0.26s total GPU, 0.29s total wall, 442x 
Pass: Batch: 0.594383ms GPU, 0.51s total GPU, 0.51s total wall, 858x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.595789ms GPU, 0.636773ms CPU, 0.19s total GPU, 0.21s total wall, 320x 
Pass: Batch: 0.597411ms GPU, 0.51s total GPU, 0.51s total wall, 849x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.892304ms GPU, 0.954436ms CPU, 0.34s total GPU, 0.37s total wall, 376x 
Pass: Batch: 0.904989ms GPU, 0.53s total GPU, 0.53s total wall, 583x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.415784ms GPU, 5.480343ms CPU, 1.93s total GPU, 1.96s total wall, 356x 
Pass: Batch: 5.433174ms GPU, 1.93s total GPU, 1.93s total wall, 356x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.089705ms GPU, 33.156187ms CPU, 14.99s total GPU, 15.03s total wall, 453x 
Pass: Batch: 33.133725ms GPU, 15.01s total GPU, 15.01s total wall, 453x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.890332ms GPU, 0.952290ms CPU, 0.28s total GPU, 0.31s total wall, 316x 
Pass: Batch: 0.904306ms GPU, 0.53s total GPU, 0.53s total wall, 585x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.415351ms GPU, 5.479731ms CPU, 1.97s total GPU, 2.00s total wall, 364x 
Pass: Batch: 5.431397ms GPU, 1.98s total GPU, 1.98s total wall, 364x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.103718ms GPU, 33.170858ms CPU, 14.96s total GPU, 15.00s total wall, 452x 
Pass: Batch: 33.140345ms GPU, 14.98s total GPU, 14.98s total wall, 452x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.893491ms GPU, 0.955642ms CPU, 0.34s total GPU, 0.37s total wall, 384x 
Pass: Batch: 0.905000ms GPU, 0.53s total GPU, 0.53s total wall, 584x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.413513ms GPU, 5.478198ms CPU, 1.89s total GPU, 1.92s total wall, 350x 
Pass: Batch: 5.431548ms GPU, 1.90s total GPU, 1.90s total wall, 350x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.105979ms GPU, 33.172968ms CPU, 14.96s total GPU, 15.00s total wall, 452x 
Pass: Batch: 33.148993ms GPU, 14.98s total GPU, 14.98s total wall, 452x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 4.519885ms GPU, 4.582246ms CPU, 1.72s total GPU, 1.75s total wall, 380x 
Pass: Batch: 4.512415ms GPU, 1.71s total GPU, 1.71s total wall, 380x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 4.513550ms GPU, 4.576255ms CPU, 1.35s total GPU, 1.38s total wall, 300x 
Pass: Batch: 4.512365ms GPU, 1.35s total GPU, 1.35s total wall, 300x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.794568ms GPU, 0.847337ms CPU, 0.47s total GPU, 0.51s total wall, 586x 
Pass: Batch: 0.811062ms GPU, 0.52s total GPU, 0.52s total wall, 642x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.052862ms GPU, 5.107746ms CPU, 2.44s total GPU, 2.47s total wall, 482x 
Pass: Batch: 5.079945ms GPU, 2.45s total GPU, 2.45s total wall, 482x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 31.747345ms GPU, 31.804638ms CPU, 14.98s total GPU, 15.02s total wall, 472x 
Pass: Batch: 31.832255ms GPU, 15.02s total GPU, 15.03s total wall, 472x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.428913ms GPU, 4.482071ms CPU, 1.52s total GPU, 1.55s total wall, 344x 
Pass: Batch: 4.420391ms GPU, 1.52s total GPU, 1.52s total wall, 344x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.659000ms GPU, 34.715441ms CPU, 10.40s total GPU, 10.42s total wall, 300x 
Pass: Batch: 34.659050ms GPU, 10.40s total GPU, 10.40s total wall, 300x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 275.500516ms GPU, 275.567712ms CPU, 15.15s total GPU, 15.16s total wall, 55x 
Pass: Batch: 275.496373ms GPU, 15.15s total GPU, 15.15s total wall, 55x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.420358ms GPU, 4.473755ms CPU, 1.92s total GPU, 1.95s total wall, 434x 
Pass: Batch: 4.419372ms GPU, 1.92s total GPU, 1.92s total wall, 434x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.658844ms GPU, 34.715439ms CPU, 11.23s total GPU, 11.25s total wall, 324x 
Pass: Batch: 34.658541ms GPU, 11.23s total GPU, 11.23s total wall, 324x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 275.496141ms GPU, 275.563249ms CPU, 15.15s total GPU, 15.16s total wall, 55x 
Pass: Batch: 275.493202ms GPU, 15.15s total GPU, 15.15s total wall, 55x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.420546ms GPU, 4.473959ms CPU, 1.34s total GPU, 1.36s total wall, 302x 
Pass: Batch: 4.419489ms GPU, 1.33s total GPU, 1.33s total wall, 302x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.420659ms GPU, 4.473798ms CPU, 1.79s total GPU, 1.82s total wall, 404x 
Pass: Batch: 4.419586ms GPU, 1.79s total GPU, 1.79s total wall, 404x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.022158ms GPU, 5.059260ms CPU, 1.56s total GPU, 1.57s total wall, 310x 
Pass: Batch: 5.017610ms GPU, 1.56s total GPU, 1.56s total wall, 310x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.464223ms GPU, 35.503191ms CPU, 11.85s total GPU, 11.86s total wall, 334x 
Pass: Batch: 35.457357ms GPU, 11.84s total GPU, 11.84s total wall, 334x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.519788ms GPU, 276.567295ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.511897ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.022115ms GPU, 5.059312ms CPU, 2.14s total GPU, 2.16s total wall, 426x 
Pass: Batch: 5.017655ms GPU, 2.14s total GPU, 2.14s total wall, 426x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.464075ms GPU, 35.502731ms CPU, 10.78s total GPU, 10.80s total wall, 304x 
Pass: Batch: 35.457155ms GPU, 10.78s total GPU, 10.78s total wall, 304x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.520234ms GPU, 276.567608ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.511969ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.022075ms GPU, 5.059075ms CPU, 1.93s total GPU, 1.95s total wall, 384x 
Pass: Batch: 5.017544ms GPU, 1.93s total GPU, 1.93s total wall, 384x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.464402ms GPU, 35.502865ms CPU, 10.92s total GPU, 10.94s total wall, 308x 
Pass: Batch: 35.457061ms GPU, 10.92s total GPU, 10.92s total wall, 308x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.520270ms GPU, 276.567386ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.512146ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021916ms GPU, 5.059017ms CPU, 1.59s total GPU, 1.60s total wall, 316x 
Pass: Batch: 5.017652ms GPU, 1.59s total GPU, 1.59s total wall, 316x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021805ms GPU, 5.058871ms CPU, 1.70s total GPU, 1.72s total wall, 338x 
Pass: Batch: 5.017400ms GPU, 1.70s total GPU, 1.70s total wall, 338x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 4.923856ms GPU, 4.952410ms CPU, 1.48s total GPU, 1.49s total wall, 300x 
Pass: Batch: 4.922016ms GPU, 1.48s total GPU, 1.48s total wall, 300x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105034ms GPU, 35.134840ms CPU, 10.53s total GPU, 10.55s total wall, 300x 
Pass: Batch: 35.103082ms GPU, 10.53s total GPU, 10.53s total wall, 300x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 275.081921ms GPU, 275.119186ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.080604ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 4.924009ms GPU, 4.952534ms CPU, 1.73s total GPU, 1.75s total wall, 352x 
Pass: Batch: 4.922092ms GPU, 1.73s total GPU, 1.73s total wall, 352x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105415ms GPU, 35.135178ms CPU, 10.95s total GPU, 10.97s total wall, 312x 
Pass: Batch: 35.103128ms GPU, 10.95s total GPU, 10.95s total wall, 312x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 275.083037ms GPU, 275.120479ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.080999ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 4.924010ms GPU, 4.952373ms CPU, 2.24s total GPU, 2.26s total wall, 454x 
Pass: Batch: 4.922120ms GPU, 2.23s total GPU, 2.23s total wall, 454x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105362ms GPU, 35.135006ms CPU, 10.95s total GPU, 10.97s total wall, 312x 
Pass: Batch: 35.103304ms GPU, 10.95s total GPU, 10.95s total wall, 312x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 275.082739ms GPU, 275.120475ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.081123ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 4.924253ms GPU, 4.952704ms CPU, 2.23s total GPU, 2.25s total wall, 452x 
Pass: Batch: 4.922155ms GPU, 2.22s total GPU, 2.22s total wall, 452x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 4.924228ms GPU, 4.952543ms CPU, 3.22s total GPU, 3.25s total wall, 654x 
Pass: Batch: 4.922153ms GPU, 3.22s total GPU, 3.22s total wall, 654x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 4.360536ms GPU, 4.378894ms CPU, 6.42s total GPU, 6.48s total wall, 1472x 
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 12.005905ms GPU, 12.024200ms CPU, 14.96s total GPU, 15.00s total wall, 1246x 
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 39.441578ms GPU, 39.460723ms CPU, 14.99s total GPU, 15.00s total wall, 380x 
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 5.740386ms GPU, 5.758729ms CPU, 8.85s total GPU, 8.91s total wall, 1542x 
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 9.606839ms GPU, 9.625146ms CPU, 14.94s total GPU, 15.00s total wall, 1555x 
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 17.082679ms GPU, 17.101427ms CPU, 14.98s total GPU, 15.02s total wall, 877x 
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 12.655796ms GPU, 12.674540ms CPU, 14.96s total GPU, 15.01s total wall, 1182x 
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 22.700172ms GPU, 22.744736ms CPU, 10.76s total GPU, 10.79s total wall, 474x 
Pass: Batch: 22.732957ms GPU, 10.78s total GPU, 10.78s total wall, 474x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 22.799926ms GPU, 22.844599ms CPU, 14.98s total GPU, 15.02s total wall, 657x 
Pass: Batch: 22.832812ms GPU, 15.00s total GPU, 15.00s total wall, 657x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 23.030060ms GPU, 23.074592ms CPU, 13.68s total GPU, 13.72s total wall, 594x 
Pass: Batch: 23.040705ms GPU, 13.69s total GPU, 13.69s total wall, 594x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 26.082056ms GPU, 26.126651ms CPU, 14.97s total GPU, 15.01s total wall, 574x 
Pass: Batch: 26.089130ms GPU, 14.98s total GPU, 14.98s total wall, 574x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 30.029522ms GPU, 30.074244ms CPU, 14.98s total GPU, 15.02s total wall, 499x 
Pass: Batch: 30.026722ms GPU, 14.98s total GPU, 14.98s total wall, 499x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 36.500206ms GPU, 36.545252ms CPU, 15.00s total GPU, 15.03s total wall, 411x 
Pass: Batch: 36.515069ms GPU, 15.01s total GPU, 15.01s total wall, 411x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 90.808499ms GPU, 90.856918ms CPU, 15.07s total GPU, 15.09s total wall, 166x 
Pass: Batch: 90.848731ms GPU, 15.08s total GPU, 15.08s total wall, 166x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 47.395184ms GPU, 47.435876ms CPU, 15.02s total GPU, 15.04s total wall, 317x 
Pass: Batch: 47.404424ms GPU, 15.03s total GPU, 15.03s total wall, 317x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 47.545049ms GPU, 47.585520ms CPU, 15.02s total GPU, 15.04s total wall, 316x 
Pass: Batch: 47.549242ms GPU, 15.03s total GPU, 15.03s total wall, 316x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 47.952935ms GPU, 47.993526ms CPU, 15.01s total GPU, 15.03s total wall, 313x 
Pass: Batch: 47.950769ms GPU, 15.01s total GPU, 15.01s total wall, 313x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 67.645472ms GPU, 67.686542ms CPU, 15.02s total GPU, 15.03s total wall, 222x 
Pass: Batch: 67.655497ms GPU, 15.02s total GPU, 15.02s total wall, 222x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 138.167859ms GPU, 138.211479ms CPU, 15.06s total GPU, 15.07s total wall, 109x 
Pass: Batch: 138.175930ms GPU, 15.06s total GPU, 15.06s total wall, 109x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 172.132119ms GPU, 172.176432ms CPU, 15.15s total GPU, 15.15s total wall, 88x 
Pass: Batch: 172.113777ms GPU, 15.15s total GPU, 15.15s total wall, 88x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 189.433997ms GPU, 189.479384ms CPU, 15.15s total GPU, 15.16s total wall, 80x 
Pass: Batch: 189.480175ms GPU, 15.16s total GPU, 15.16s total wall, 80x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.761078ms GPU, 5.803479ms CPU, 2.42s total GPU, 2.45s total wall, 420x 
Pass: Batch: 5.775065ms GPU, 2.43s total GPU, 2.43s total wall, 420x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.768153ms GPU, 5.810663ms CPU, 3.35s total GPU, 3.38s total wall, 580x 
Pass: Batch: 5.783626ms GPU, 3.35s total GPU, 3.35s total wall, 580x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.759165ms GPU, 5.801693ms CPU, 3.24s total GPU, 3.27s total wall, 562x 
Pass: Batch: 5.775640ms GPU, 3.25s total GPU, 3.25s total wall, 562x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.694410ms GPU, 5.737017ms CPU, 2.69s total GPU, 2.72s total wall, 472x 
Pass: Batch: 5.712634ms GPU, 2.70s total GPU, 2.70s total wall, 472x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.561676ms GPU, 5.603860ms CPU, 2.57s total GPU, 2.60s total wall, 462x 
Pass: Batch: 5.570425ms GPU, 2.57s total GPU, 2.57s total wall, 462x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.385074ms GPU, 5.427347ms CPU, 2.18s total GPU, 2.20s total wall, 404x 
Pass: Batch: 5.396647ms GPU, 2.18s total GPU, 2.18s total wall, 404x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 29.558107ms GPU, 29.601991ms CPU, 14.99s total GPU, 15.02s total wall, 507x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (506 < 507)
Pass: Batch: 29.712970ms GPU, 15.03s total GPU, 15.04s total wall, 506x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.887207ms GPU, 3.929261ms CPU, 1.58s total GPU, 1.60s total wall, 406x 
Pass: Batch: 3.904941ms GPU, 1.59s total GPU, 1.59s total wall, 406x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.888675ms GPU, 3.930902ms CPU, 1.58s total GPU, 1.60s total wall, 406x 
Pass: Batch: 3.897738ms GPU, 1.58s total GPU, 1.58s total wall, 406x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.885284ms GPU, 3.927426ms CPU, 1.36s total GPU, 1.38s total wall, 350x 
Pass: Batch: 3.901466ms GPU, 1.37s total GPU, 1.37s total wall, 350x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.823186ms GPU, 3.865313ms CPU, 1.97s total GPU, 2.00s total wall, 514x 
Pass: Batch: 3.835402ms GPU, 1.97s total GPU, 1.97s total wall, 514x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.722674ms GPU, 3.764879ms CPU, 1.81s total GPU, 1.84s total wall, 486x 
Pass: Batch: 3.736993ms GPU, 1.82s total GPU, 1.82s total wall, 486x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.627156ms GPU, 3.668908ms CPU, 1.89s total GPU, 1.92s total wall, 520x 
Pass: Batch: 3.635645ms GPU, 1.89s total GPU, 1.89s total wall, 520x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 18.352412ms GPU, 18.395705ms CPU, 14.96s total GPU, 15.01s total wall, 815x 
Pass: Batch: 18.672741ms GPU, 15.22s total GPU, 15.22s total wall, 815x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.079620ms GPU, 5.134757ms CPU, 2.66s total GPU, 2.70s total wall, 524x 
Pass: Batch: 5.098480ms GPU, 2.67s total GPU, 2.67s total wall, 524x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.080082ms GPU, 5.135096ms CPU, 1.99s total GPU, 2.02s total wall, 392x 
Pass: Batch: 5.097404ms GPU, 2.00s total GPU, 2.00s total wall, 392x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.080551ms GPU, 5.135671ms CPU, 2.97s total GPU, 3.01s total wall, 584x 
Pass: Batch: 5.096669ms GPU, 2.98s total GPU, 2.98s total wall, 584x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.993775ms GPU, 6.049021ms CPU, 3.28s total GPU, 3.33s total wall, 548x 
Pass: Batch: 6.013709ms GPU, 3.30s total GPU, 3.30s total wall, 548x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.686928ms GPU, 34.742991ms CPU, 13.39s total GPU, 13.42s total wall, 386x 
Pass: Batch: 34.657278ms GPU, 13.38s total GPU, 13.38s total wall, 386x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.658067ms GPU, 34.714323ms CPU, 10.67s total GPU, 10.70s total wall, 308x 
Pass: Batch: 34.656883ms GPU, 10.67s total GPU, 10.67s total wall, 308x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 22.349097ms GPU, 22.405539ms CPU, 14.97s total GPU, 15.02s total wall, 670x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (661 < 670)
Pass: Batch: 22.703530ms GPU, 15.01s total GPU, 15.01s total wall, 661x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.114567ms GPU, 35.144313ms CPU, 7.09s total GPU, 7.10s total wall, 202x 
Pass: Batch: 35.102536ms GPU, 7.09s total GPU, 7.09s total wall, 202x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.104495ms GPU, 35.133954ms CPU, 11.58s total GPU, 11.60s total wall, 330x 
Pass: Batch: 35.102383ms GPU, 11.58s total GPU, 11.58s total wall, 330x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.104683ms GPU, 35.133998ms CPU, 14.99s total GPU, 15.01s total wall, 427x 
Pass: Batch: 35.102750ms GPU, 14.99s total GPU, 14.99s total wall, 427x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105100ms GPU, 35.134642ms CPU, 12.99s total GPU, 13.01s total wall, 370x 
Pass: Batch: 35.103049ms GPU, 12.99s total GPU, 12.99s total wall, 370x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105042ms GPU, 35.134784ms CPU, 4.84s total GPU, 4.85s total wall, 138x 
Pass: Batch: 35.102950ms GPU, 4.84s total GPU, 4.84s total wall, 138x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105108ms GPU, 35.134635ms CPU, 14.99s total GPU, 15.01s total wall, 427x 
Pass: Batch: 35.103250ms GPU, 14.99s total GPU, 14.99s total wall, 427x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 140.332978ms GPU, 140.366080ms CPU, 15.02s total GPU, 15.02s total wall, 107x 
Pass: Batch: 140.330733ms GPU, 15.02s total GPU, 15.02s total wall, 107x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA A40

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise  |  GPU Time  | Noise  |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|--------|------------|--------|----------|---------|------------|
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    902x | 817.976 us |  0.64% | 801.213 us |  0.62% |   2.680T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1076x |   3.688 ms |  0.70% |   3.670 ms |  0.70% |   4.681T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    716x |  20.946 ms |  1.40% |  20.928 ms |  1.40% |   6.567T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1144x | 820.311 us |  0.68% | 803.531 us |  0.67% |   2.673T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1176x |   3.693 ms |  0.54% |   3.676 ms |  0.54% |   4.674T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    712x |  21.059 ms |  1.54% |  21.039 ms |  1.55% |   6.532T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1102x | 828.260 us |  1.25% | 810.512 us |  1.25% |   2.650T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1408x |   3.715 ms |  0.70% |   3.696 ms |  0.70% |   4.648T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    715x |  20.983 ms |  1.40% |  20.964 ms |  1.40% |   6.556T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    122x | 123.085 ms |  0.29% | 123.064 ms |  0.29% |  17.450G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    118x | 127.613 ms |  0.23% | 127.592 ms |  0.23% |  16.831G |         |            |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    878x | 808.141 us |  0.56% | 790.486 us |  0.57% |   2.717T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1236x |   3.606 ms |  0.56% |   3.587 ms |  0.56% |   4.789T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    751x |  19.973 ms |  0.51% |  19.954 ms |  0.51% |   6.888T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    832x | 807.539 us |  0.58% | 790.072 us |  0.59% |   2.718T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1146x |   3.609 ms |  0.52% |   3.591 ms |  0.52% |   4.785T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    749x |  20.012 ms |  0.74% |  19.993 ms |  0.74% |   6.874T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    850x | 806.786 us |  0.57% | 789.210 us |  0.57% |   2.721T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1154x |   3.608 ms |  0.46% |   3.590 ms |  0.46% |   4.786T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    751x |  19.968 ms |  0.39% |  19.950 ms |  0.39% |   6.889T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    145x | 103.530 ms |  0.25% | 103.513 ms |  0.25% |  20.746G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    140x | 107.395 ms |  0.20% | 107.378 ms |  0.20% |  19.999G |         |            |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    572x |   3.353 ms |  1.31% |   3.312 ms |  1.33% | 648.359G |    572x |   3.317 ms |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    344x |  22.806 ms |  0.73% |  22.763 ms |  0.73% | 754.717G |    344x |  22.788 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     86x | 176.082 ms |  0.37% | 176.032 ms |  0.37% | 780.760G |     86x | 176.142 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    556x |   3.349 ms |  1.19% |   3.308 ms |  1.21% | 649.199G |    556x |   3.319 ms |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    324x |  22.785 ms |  0.63% |  22.742 ms |  0.63% | 755.408G |    324x |  22.772 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     86x | 175.969 ms |  0.52% | 175.920 ms |  0.52% | 781.257G |     86x | 176.119 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    562x |   3.344 ms |  1.48% |   3.303 ms |  1.50% | 650.161G |    562x |   3.317 ms |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    436x |  22.789 ms |  0.87% |  22.747 ms |  0.87% | 755.274G |    436x |  22.768 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     86x | 175.862 ms |  0.56% | 175.812 ms |  0.56% | 781.736G |     86x | 175.987 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    326x |   7.207 ms |  0.37% |   7.166 ms |  0.38% | 299.661G |    326x |   7.172 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    530x |   7.833 ms |  0.58% |   7.792 ms |  0.59% | 275.589G |    530x |   7.800 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    560x |   6.410 ms |  1.09% |   6.374 ms |  1.10% | 336.909G |    560x |   6.379 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    316x |  47.484 ms |  0.41% |  47.445 ms |  0.41% | 362.097G |    316x |  47.474 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     40x | 378.196 ms |  0.32% | 378.147 ms |  0.32% | 363.454G |     40x | 378.399 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    618x |   6.413 ms |  1.04% |   6.377 ms |  1.04% | 336.780G |    618x |   6.381 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    316x |  47.487 ms |  0.42% |  47.449 ms |  0.42% | 362.071G |    316x |  47.471 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     40x | 378.075 ms |  0.33% | 378.026 ms |  0.34% | 363.570G |     40x | 378.636 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    770x |   6.410 ms |  0.97% |   6.374 ms |  0.97% | 336.914G |    770x |   6.379 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    316x |  47.466 ms |  0.38% |  47.428 ms |  0.38% | 362.233G |    316x |  47.445 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     40x | 378.192 ms |  0.37% | 378.143 ms |  0.37% | 363.458G |     40x | 378.219 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    428x |  26.217 ms |  0.04% |  26.180 ms |  0.04% |  82.028G |    428x |  26.173 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    364x |  28.671 ms |  0.75% |  28.633 ms |  0.75% |  74.999G |    364x |  28.626 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    362x |   3.981 ms |  0.31% |   3.955 ms |  0.31% | 542.970G |    362x |   3.948 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    342x |  29.715 ms |  0.00% |  29.688 ms |  0.00% | 578.676G |    342x |  29.686 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     64x | 237.412 ms |  0.00% | 237.380 ms |  0.00% | 578.982G |     64x | 237.379 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    300x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.677G |    300x |   3.948 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    505x |  29.716 ms |  0.00% |  29.690 ms |  0.00% | 578.649G |    505x |  29.687 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     64x | 237.410 ms |  0.00% | 237.378 ms |  0.00% | 578.988G |     64x | 237.376 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    424x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.711G |    424x |   3.947 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    350x |  29.715 ms |  0.00% |  29.688 ms |  0.00% | 578.671G |    350x |  29.686 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     64x | 237.410 ms |  0.00% | 237.377 ms |  0.00% | 578.989G |     64x | 237.376 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    224x |   3.976 ms |  0.04% |   3.950 ms |  0.04% | 543.643G |    224x |   3.947 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    360x |   3.975 ms |  0.02% |   3.950 ms |  0.01% | 543.716G |    360x |   3.947 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    506x |   1.115 ms |  0.51% |   1.064 ms |  0.51% |   2.018T |    506x |   1.085 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    494x |   7.088 ms |  0.65% |   7.036 ms |  0.66% |   2.442T |    494x |   7.085 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    304x |  49.322 ms | 17.89% |  49.267 ms | 17.91% |   2.790T |    304x |  49.043 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.40e-17 |    1.36e-01 |   2147483648 |    436x |   1.134 ms |  0.58% |   1.082 ms |  0.59% |   1.984T |    479x |   1.102 ms |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.38e-17 |    1.30e-01 |  17179869184 |    444x |   7.191 ms |  0.80% |   7.139 ms |  0.81% |   2.406T |    444x |   7.163 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                  13 |     9.38e-17 |    6.55e-02 | 137438953472 |    300x |  49.989 ms | 17.56% |  49.934 ms | 17.58% |   2.752T |    300x |  50.658 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    402x |   1.137 ms |  0.48% |   1.086 ms |  0.49% |   1.978T |    480x |   1.102 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    504x |   7.217 ms |  0.87% |   7.165 ms |  0.88% |   2.398T |    504x |   7.186 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    297x |  50.570 ms | 18.72% |  50.514 ms | 18.74% |   2.721T |    297x |  50.575 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |         31875524035 |     9.23e-17 |    1.89e+10 |   2147483648 |    390x |   1.111 ms |  0.34% |   1.060 ms |  0.34% |   2.026T |    489x |   1.069 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |    1579539927528402 |     9.10e-17 |    3.23e+10 |   2147483648 |    366x |   1.112 ms |  0.30% |   1.061 ms |  0.32% |   2.024T |    490x |   1.075 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    452x | 996.873 us |  0.64% | 945.798 us |  0.67% |   2.271T |    547x | 961.920 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    440x |   6.143 ms |  1.02% |   6.091 ms |  1.03% |   2.820T |    440x |   6.115 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    382x |  38.507 ms |  2.01% |  38.451 ms |  2.02% |   3.574T |    382x |  38.533 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   4 |     9.40e-17 |    1.36e-01 |   2147483648 |    462x | 998.789 us |  0.52% | 947.829 us |  0.52% |   2.266T |    550x | 962.921 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   9 |     9.38e-17 |    1.30e-01 |  17179869184 |    548x |   6.148 ms |  0.67% |   6.096 ms |  0.67% |   2.818T |    548x |   6.113 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                3485 |     9.38e-17 |    6.55e-02 | 137438953472 |    389x |  38.636 ms |  3.66% |  38.581 ms |  3.67% |   3.562T |    389x |  38.515 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    370x | 999.240 us |  0.58% | 948.406 us |  0.59% |   2.264T |    548x | 957.040 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    606x |   6.145 ms |  0.81% |   6.093 ms |  0.81% |   2.819T |    606x |   6.115 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    390x |  38.484 ms |  0.86% |  38.430 ms |  0.86% |   3.576T |    390x |  38.588 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |       5119746296291 |     9.23e-17 |    4.33e+12 |   2147483648 |    310x | 973.179 us |  0.48% | 922.264 us |  0.47% |   2.328T |    565x | 926.533 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9179523262238978462 |     9.10e-17 |    5.89e+12 |   2147483648 |    312x | 972.460 us |  0.19% | 921.666 us |  0.17% |   2.330T |    564x | 931.268 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    392x | 753.524 us |  0.32% | 702.759 us |  0.32% |   3.056T |    740x | 713.627 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    614x |   4.282 ms |  0.72% |   4.230 ms |  0.73% |   4.061T |    614x |   4.250 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    589x |  25.457 ms |  1.03% |  25.404 ms |  1.04% |   5.410T |    589x |  25.449 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             1227579 |     1.59e-16 |    1.92e-01 |   2147483648 |    326x | 756.785 us |  0.72% | 706.167 us |  0.72% |   3.041T |    737x | 714.013 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             1317433 |     1.59e-16 |    1.31e-01 |  17179869184 |    372x |   4.273 ms |  0.65% |   4.221 ms |  0.66% |   4.070T |    372x |   4.242 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |           338848549 |     1.59e-16 |    1.25e-01 | 137438953472 |    589x |  25.457 ms |  1.04% |  25.403 ms |  1.04% |   5.410T |    589x |  25.452 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    318x | 755.006 us |  0.37% | 703.997 us |  0.28% |   3.050T |    741x | 714.387 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    342x |   4.279 ms |  0.61% |   4.227 ms |  0.62% |   4.064T |    342x |   4.237 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    589x |  25.456 ms |  1.04% |  25.402 ms |  1.05% |   5.410T |    589x |  25.446 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 4670591805976312309 |     5.97e-16 |    4.50e+15 |   2147483648 |    320x | 748.434 us |  0.41% | 698.090 us |  0.39% |   3.076T |    747x | 693.023 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9332609867851462695 |     1.48e-15 |    8.69e+14 |   2147483648 |    338x | 744.246 us |  0.22% | 693.881 us |  0.20% |   3.095T |    750x | 693.167 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    346x |   1.033 ms |  1.14% | 991.131 us |  1.19% |   2.167T |    519x |   1.010 ms |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    510x |   6.885 ms |  0.93% |   6.842 ms |  0.94% |   2.511T |    510x |   6.853 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    317x |  47.042 ms | 13.87% |  46.997 ms | 13.88% |   2.924T |    317x |  46.393 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |    8145168867099390 |     2.43e-06 |    2.91e+09 |   2147483648 |    304x | 996.966 us |  0.34% | 955.459 us |  0.32% |   2.248T |    534x | 959.597 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9053868338561628364 |     2.32e-06 |    2.32e+09 |  17179869184 |    356x |   6.469 ms |  0.49% |   6.427 ms |  0.50% |   2.673T |    356x |   6.436 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9088082522102842549 |     2.35e-06 |    1.60e+09 | 137438953472 |    364x |  41.292 ms |  4.87% |  41.247 ms |  4.87% |   3.332T |    364x |  41.021 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9107669666095369933 |     2.27e-05 |    5.79e+10 |   2147483648 |    314x | 996.187 us |  0.72% | 954.711 us |  0.71% |   2.249T |    541x | 958.301 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9119883997669450902 |     2.51e-05 |    4.78e+10 |  17179869184 |    448x |   6.448 ms |  0.60% |   6.406 ms |  0.60% |   2.682T |    448x |   6.419 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9130991244812550455 |     2.99e-05 |    3.64e+10 | 137438953472 |    367x |  40.956 ms |  3.04% |  40.912 ms |  3.04% |   3.359T |    367x |  40.929 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |         31875524035 |     9.23e-17 |    1.89e+10 |   2147483648 |    372x |   1.001 ms |  0.35% | 959.629 us |  0.34% |   2.238T |    537x | 976.419 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |    1542156532184018 |     9.15e-17 |    2.72e+10 |   2147483648 |    364x |   1.009 ms |  0.53% | 967.731 us |  0.54% |   2.219T |    532x | 977.400 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    358x | 896.045 us |  0.94% | 854.353 us |  0.98% |   2.514T |    599x | 863.353 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    444x |   5.808 ms |  1.11% |   5.765 ms |  1.12% |   2.980T |    444x |   5.780 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    398x |  37.239 ms |  1.21% |  37.193 ms |  1.22% |   3.695T |    398x |  37.304 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9150797933144386324 |     5.07e-04 |    5.89e+11 |   2147483648 |    344x | 866.897 us |  1.21% | 825.647 us |  1.24% |   2.601T |    625x | 822.880 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9159151901915098489 |     4.86e-04 |    4.65e+11 |  17179869184 |    394x |   5.422 ms |  0.36% |   5.380 ms |  0.37% |   3.193T |    394x |   5.390 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9162780337528738594 |     4.92e-04 |    3.45e+11 | 137438953472 |    444x |  33.818 ms |  0.67% |  33.774 ms |  0.67% |   4.069T |    444x |  33.796 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9192135281175610957 |     4.32e-03 |    1.16e+13 |   2147483648 |    312x | 863.359 us |  0.56% | 822.108 us |  0.55% |   2.612T |    627x | 819.195 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9198476247518247123 |     4.76e-03 |    9.01e+12 |  17179869184 |    486x |   5.387 ms |  0.57% |   5.345 ms |  0.58% |   3.214T |    486x |   5.360 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9204539240587868441 |     5.62e-03 |    6.22e+12 | 137438953472 |    449x |  33.429 ms |  0.59% |  33.385 ms |  0.59% |   4.117T |    449x |  33.411 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |       5119746296291 |     9.23e-17 |    4.33e+12 |   2147483648 |    564x | 867.003 us |  0.42% | 825.693 us |  0.42% |   2.601T |    617x | 834.449 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9175385416707686023 |     9.15e-17 |    5.05e+12 |   2147483648 |    394x | 870.455 us |  0.36% | 829.139 us |  0.38% |   2.590T |    616x | 833.651 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    408x | 653.004 us |  0.61% | 611.506 us |  0.64% |   3.512T |    834x | 621.149 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    336x |   3.937 ms |  0.74% |   3.894 ms |  0.75% |   4.411T |    336x |   3.917 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    576x |  23.984 ms |  2.08% |  23.939 ms |  2.10% |   5.741T |    576x |  24.238 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9235352923149792215 |     9.94e-01 |    9.15e+14 |   2147483648 |    364x | 650.079 us |  1.62% | 608.565 us |  1.66% |   3.529T |    848x | 599.216 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9242092863729014487 |     9.92e-01 |    6.78e+14 |  17179869184 |    438x |   3.654 ms |  0.41% |   3.612 ms |  0.42% |   4.756T |    438x |   3.618 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9249198475532416415 |     9.91e-01 |    4.98e+14 | 137438953472 |    691x |  21.690 ms |  0.65% |  21.647 ms |  0.65% |   6.349T |    691x |  21.672 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9245970485898545071 |     1.00e+00 |    9.25e+14 |   2147483648 |    330x | 645.786 us |  0.38% | 604.287 us |  0.34% |   3.554T |    846x | 598.751 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9250259193034211573 |     1.00e+00 |    6.82e+14 |  17179869184 |    568x |   3.617 ms |  0.54% |   3.575 ms |  0.55% |   4.805T |    568x |   3.585 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9254943493541249018 |     1.00e+00 |    4.99e+14 | 137438953472 |    703x |  21.322 ms |  0.72% |  21.278 ms |  0.72% |   6.459T |    703x |  21.296 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 4670591805976312309 |     5.97e-16 |    4.50e+15 |   2147483648 |    442x | 640.714 us |  0.28% | 599.351 us |  0.26% |   3.583T |    858x | 594.383 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9336356184969730189 |     1.19e-15 |    8.71e+14 |   2147483648 |    320x | 636.773 us |  0.26% | 595.789 us |  0.21% |   3.604T |    849x | 597.411 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    376x | 954.436 us |  0.39% | 892.304 us |  0.41% |   2.407T |    583x | 904.989 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    356x |   5.480 ms |  0.56% |   5.416 ms |  0.57% |   3.172T |    356x |   5.433 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    453x |  33.156 ms |  0.98% |  33.090 ms |  0.98% |   4.154T |    453x |  33.134 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                1023 |     9.40e-17 |    1.36e-01 |   2147483648 |    316x | 952.290 us |  0.25% | 890.332 us |  0.25% |   2.412T |    585x | 904.306 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                1761 |     9.38e-17 |    1.30e-01 |  17179869184 |    364x |   5.480 ms |  0.59% |   5.415 ms |  0.60% |   3.172T |    364x |   5.431 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1114405 |     9.38e-17 |    6.55e-02 | 137438953472 |    452x |  33.171 ms |  0.99% |  33.104 ms |  0.99% |   4.152T |    452x |  33.140 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    384x | 955.642 us |  0.38% | 893.491 us |  0.37% |   2.403T |    584x | 905.000 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    350x |   5.478 ms |  0.59% |   5.414 ms |  0.60% |   3.174T |    350x |   5.432 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    452x |  33.173 ms |  0.97% |  33.106 ms |  0.97% |   4.151T |    452x |  33.149 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  23 |     1.30e-16 |    1.18e+01 |   2147483648 |    380x |   4.582 ms |  0.31% |   4.520 ms |  0.31% | 475.119G |    380x |   4.512 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             2033734 |     1.50e-16 |    4.14e+00 |   2147483648 |    300x |   4.576 ms |  0.04% |   4.514 ms |  0.02% | 475.786G |    300x |   4.512 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    586x | 847.337 us |  0.48% | 794.568 us |  0.51% |   2.703T |    642x | 811.062 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    482x |   5.108 ms |  0.61% |   5.053 ms |  0.62% |   3.400T |    482x |   5.080 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    472x |  31.805 ms |  0.89% |  31.747 ms |  0.89% |   4.329T |    472x |  31.832 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5212357 |     8.13e-16 |    1.66e+00 |   2147483648 |    344x |   4.482 ms |  0.42% |   4.429 ms |  0.42% | 484.878G |    344x |   4.420 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             6080309 |     1.43e-15 |    2.66e+00 |  17179869184 |    300x |  34.715 ms |  0.02% |  34.659 ms |  0.02% | 495.683G |    300x |  34.659 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.11e-15 |    2.67e+00 | 137438953472 |     55x | 275.568 ms |  0.00% | 275.501 ms |  0.00% | 498.870G |     55x | 275.496 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           184425183 |     8.12e-16 |    1.69e+00 |   2147483648 |    434x |   4.474 ms |  0.03% |   4.420 ms |  0.01% | 485.817G |    434x |   4.419 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             7511056 |     1.43e-15 |    2.79e+00 |  17179869184 |    324x |  34.715 ms |  0.01% |  34.659 ms |  0.00% | 495.685G |    324x |  34.659 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.11e-15 |    2.61e+00 | 137438953472 |     55x | 275.563 ms |  0.00% | 275.496 ms |  0.00% | 498.878G |     55x | 275.493 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  23 |     1.30e-16 |    1.18e+01 |   2147483648 |    302x |   4.474 ms |  0.03% |   4.421 ms |  0.01% | 485.796G |    302x |   4.419 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             2033734 |     1.50e-16 |    4.14e+00 |   2147483648 |    404x |   4.474 ms |  0.03% |   4.421 ms |  0.02% | 485.784G |    404x |   4.420 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    310x |   5.059 ms |  0.02% |   5.022 ms |  0.02% | 427.602G |    310x |   5.018 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    334x |  35.503 ms |  0.00% |  35.464 ms |  0.00% | 484.428G |    334x |  35.457 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 276.567 ms |  0.00% | 276.520 ms |  0.00% | 497.031G |     55x | 276.512 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    426x |   5.059 ms |  0.03% |   5.022 ms |  0.02% | 427.605G |    426x |   5.018 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    304x |  35.503 ms |  0.00% |  35.464 ms |  0.00% | 484.430G |    304x |  35.457 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     55x | 276.568 ms |  0.00% | 276.520 ms |  0.00% | 497.030G |     55x | 276.512 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    384x |   5.059 ms |  0.03% |   5.022 ms |  0.02% | 427.609G |    384x |   5.018 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    308x |  35.503 ms |  0.00% |  35.464 ms |  0.00% | 484.426G |    308x |  35.457 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 276.567 ms |  0.00% | 276.520 ms |  0.00% | 497.030G |     55x | 276.512 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    316x |   5.059 ms |  0.02% |   5.022 ms |  0.01% | 427.622G |    316x |   5.018 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    338x |   5.059 ms |  0.02% |   5.022 ms |  0.01% | 427.632G |    338x |   5.017 ms |
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    300x |   4.952 ms |  0.02% |   4.924 ms |  0.01% | 436.139G |    300x |   4.922 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    300x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.385G |    300x |  35.103 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 275.119 ms |  0.00% | 275.082 ms |  0.00% | 499.629G |     55x | 275.081 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    352x |   4.953 ms |  0.02% |   4.924 ms |  0.01% | 436.125G |    352x |   4.922 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    312x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.379G |    312x |  35.103 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     55x | 275.120 ms |  0.00% | 275.083 ms |  0.00% | 499.627G |     55x | 275.081 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    454x |   4.952 ms |  0.02% |   4.924 ms |  0.01% | 436.125G |    454x |   4.922 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    312x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.380G |    312x |  35.103 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 275.120 ms |  0.00% | 275.083 ms |  0.00% | 499.628G |     55x | 275.081 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    452x |   4.953 ms |  0.02% |   4.924 ms |  0.01% | 436.103G |    452x |   4.922 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    654x |   4.953 ms |  0.02% |   4.924 ms |  0.01% | 436.106G |    654x |   4.922 ms |

## bench_dgemm_sweep

### [0] NVIDIA A40

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise  |  GPU Time  | Noise  |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|--------|------------|--------|----------|---------|------------|
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1472x |   4.379 ms |  0.69% |   4.361 ms |  0.69% |   3.940T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1246x |  12.024 ms |  0.61% |  12.006 ms |  0.61% |   1.431T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |    380x |  39.461 ms |  0.49% |  39.442 ms |  0.49% | 435.578G |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1542x |   5.759 ms |  0.51% |   5.740 ms |  0.51% |   2.993T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1555x |   9.625 ms |  0.56% |   9.607 ms |  0.56% |   1.788T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |    877x |  17.101 ms |  0.35% |  17.083 ms |  0.35% |   1.006T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1182x |  12.675 ms |  0.56% |  12.656 ms |  0.56% |   5.430T |         |            |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    474x |  22.745 ms |  0.74% |  22.700 ms |  0.75% | 756.817G |    474x |  22.733 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    657x |  22.845 ms |  0.74% |  22.800 ms |  0.74% | 753.505G |    657x |  22.833 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    594x |  23.075 ms |  0.62% |  23.030 ms |  0.62% | 745.976G |    594x |  23.041 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    574x |  26.127 ms |  0.47% |  26.082 ms |  0.48% | 658.685G |    574x |  26.089 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    499x |  30.074 ms |  0.20% |  30.030 ms |  0.20% | 572.099G |    499x |  30.027 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    411x |  36.545 ms |  0.45% |  36.500 ms |  0.45% | 470.679G |    411x |  36.515 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    166x |  90.857 ms |  0.43% |  90.808 ms |  0.43% | 756.752G |    166x |  90.849 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    317x |  47.436 ms |  0.31% |  47.395 ms |  0.31% | 362.481G |    317x |  47.404 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    316x |  47.586 ms |  0.31% |  47.545 ms |  0.31% | 361.339G |    316x |  47.549 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    313x |  47.994 ms |  0.13% |  47.953 ms |  0.13% | 358.265G |    313x |  47.951 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    222x |  67.687 ms |  0.47% |  67.645 ms |  0.47% | 253.969G |    222x |  67.655 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    109x | 138.211 ms |  0.23% | 138.168 ms |  0.24% | 124.341G |    109x | 138.176 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |     88x | 172.176 ms |  0.39% | 172.132 ms |  0.40% |  99.806G |     88x | 172.114 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |     80x | 189.479 ms |  0.24% | 189.434 ms |  0.24% | 362.762G |     80x | 189.480 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    420x |   5.803 ms |  0.75% |   5.761 ms |  0.75% |   2.982T |    420x |   5.775 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    580x |   5.811 ms |  1.14% |   5.768 ms |  1.15% |   2.978T |    580x |   5.784 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    562x |   5.802 ms |  0.73% |   5.759 ms |  0.74% |   2.983T |    562x |   5.776 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    472x |   5.737 ms |  0.65% |   5.694 ms |  0.65% |   3.017T |    472x |   5.713 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    462x |   5.604 ms |  0.50% |   5.562 ms |  0.50% |   3.089T |    462x |   5.570 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    404x |   5.427 ms |  0.51% |   5.385 ms |  0.52% |   3.190T |    404x |   5.397 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    507x |  29.602 ms | 23.09% |  29.558 ms | 23.12% |   2.325T |    506x |  29.713 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    406x |   3.929 ms |  0.70% |   3.887 ms |  0.71% |   4.420T |    406x |   3.905 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    406x |   3.931 ms |  0.90% |   3.889 ms |  0.91% |   4.418T |    406x |   3.898 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    350x |   3.927 ms |  0.76% |   3.885 ms |  0.77% |   4.422T |    350x |   3.901 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    514x |   3.865 ms |  0.70% |   3.823 ms |  0.71% |   4.494T |    514x |   3.835 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    486x |   3.765 ms |  0.65% |   3.723 ms |  0.65% |   4.615T |    486x |   3.737 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    520x |   3.669 ms |  0.54% |   3.627 ms |  0.54% |   4.736T |    520x |   3.636 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    815x |  18.396 ms | 20.19% |  18.352 ms | 20.24% |   3.744T |    815x |  18.673 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    524x |   5.135 ms |  0.63% |   5.080 ms |  0.64% |   3.382T |    524x |   5.098 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    392x |   5.135 ms |  0.63% |   5.080 ms |  0.64% |   3.382T |    392x |   5.097 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    584x |   5.136 ms |  0.55% |   5.081 ms |  0.56% |   3.381T |    584x |   5.097 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    548x |   6.049 ms |  0.56% |   5.994 ms |  0.57% |   2.866T |    548x |   6.014 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    386x |  34.743 ms |  0.10% |  34.687 ms |  0.10% | 495.284G |    386x |  34.657 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    308x |  34.714 ms |  0.01% |  34.658 ms |  0.00% | 495.696G |    308x |  34.657 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    670x |  22.406 ms | 21.62% |  22.349 ms | 21.67% |   3.075T |    661x |  22.704 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    202x |  35.144 ms |  0.14% |  35.115 ms |  0.14% | 489.252G |    202x |  35.103 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    330x |  35.134 ms |  0.00% |  35.104 ms |  0.00% | 489.392G |    330x |  35.102 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    427x |  35.134 ms |  0.00% |  35.105 ms |  0.00% | 489.390G |    427x |  35.103 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    370x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.384G |    370x |  35.103 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    138x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.385G |    138x |  35.103 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    427x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.384G |    427x |  35.103 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    107x | 140.366 ms |  0.00% | 140.333 ms |  0.00% | 489.689G |    107x | 140.331 ms |
