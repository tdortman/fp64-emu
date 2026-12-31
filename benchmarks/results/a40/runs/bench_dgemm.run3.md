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
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 4.930068ms GPU, 4.958487ms CPU, 1.70s total GPU, 1.71s total wall, 344x 
Pass: Batch: 4.922020ms GPU, 1.69s total GPU, 1.69s total wall, 344x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 35.109149ms GPU, 35.139049ms CPU, 10.60s total GPU, 10.62s total wall, 302x 
Pass: Batch: 35.102954ms GPU, 10.60s total GPU, 10.60s total wall, 302x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 275.079652ms GPU, 275.116856ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.080558ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 4.930721ms GPU, 4.959135ms CPU, 1.79s total GPU, 1.81s total wall, 364x 
Pass: Batch: 4.921954ms GPU, 1.79s total GPU, 1.79s total wall, 364x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 35.109611ms GPU, 35.139145ms CPU, 10.53s total GPU, 10.55s total wall, 300x 
Pass: Batch: 35.103293ms GPU, 10.53s total GPU, 10.53s total wall, 300x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 275.079838ms GPU, 275.117064ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.079265ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 4.931291ms GPU, 4.959672ms CPU, 1.62s total GPU, 1.63s total wall, 328x 
Pass: Batch: 4.922118ms GPU, 1.61s total GPU, 1.61s total wall, 328x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 35.109223ms GPU, 35.138838ms CPU, 10.53s total GPU, 10.55s total wall, 300x 
Pass: Batch: 35.103111ms GPU, 10.53s total GPU, 10.53s total wall, 300x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 275.080437ms GPU, 275.117546ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.080175ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 4.930800ms GPU, 4.958741ms CPU, 1.78s total GPU, 1.80s total wall, 362x 
Pass: Batch: 4.922099ms GPU, 1.78s total GPU, 1.78s total wall, 362x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 4.932861ms GPU, 4.961500ms CPU, 1.74s total GPU, 1.75s total wall, 352x 
Pass: Batch: 4.922185ms GPU, 1.73s total GPU, 1.73s total wall, 352x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021999ms GPU, 5.059216ms CPU, 1.60s total GPU, 1.61s total wall, 318x 
Pass: Batch: 5.017574ms GPU, 1.60s total GPU, 1.60s total wall, 318x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.464774ms GPU, 35.502969ms CPU, 10.92s total GPU, 10.94s total wall, 308x 
Pass: Batch: 35.457518ms GPU, 10.92s total GPU, 10.92s total wall, 308x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.519619ms GPU, 276.567051ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.514220ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021689ms GPU, 5.058789ms CPU, 1.51s total GPU, 1.52s total wall, 300x 
Pass: Batch: 5.017225ms GPU, 1.51s total GPU, 1.51s total wall, 300x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.463836ms GPU, 35.502047ms CPU, 10.99s total GPU, 11.01s total wall, 310x 
Pass: Batch: 35.456799ms GPU, 10.99s total GPU, 10.99s total wall, 310x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.520066ms GPU, 276.567056ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.513637ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021735ms GPU, 5.058945ms CPU, 1.60s total GPU, 1.61s total wall, 318x 
Pass: Batch: 5.017278ms GPU, 1.60s total GPU, 1.60s total wall, 318x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.463925ms GPU, 35.501966ms CPU, 14.26s total GPU, 14.28s total wall, 402x 
Pass: Batch: 35.456956ms GPU, 14.25s total GPU, 14.25s total wall, 402x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.519397ms GPU, 276.566119ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.513646ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021969ms GPU, 5.058906ms CPU, 2.39s total GPU, 2.42s total wall, 476x 
Pass: Batch: 5.017471ms GPU, 2.39s total GPU, 2.39s total wall, 476x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021738ms GPU, 5.058155ms CPU, 1.73s total GPU, 1.75s total wall, 344x 
Pass: Batch: 5.017154ms GPU, 1.73s total GPU, 1.73s total wall, 344x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.052958ms GPU, 1.103557ms CPU, 0.60s total GPU, 0.64s total wall, 570x 
Pass: Batch: 1.075098ms GPU, 0.61s total GPU, 0.61s total wall, 570x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 6.977368ms GPU, 7.029318ms CPU, 3.31s total GPU, 3.34s total wall, 474x 
Pass: Batch: 7.006435ms GPU, 3.32s total GPU, 3.32s total wall, 474x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 50.127982ms GPU, 50.182149ms CPU, 14.99s total GPU, 15.01s total wall, 299x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (296 < 299)
Pass: Batch: 50.696764ms GPU, 15.01s total GPU, 15.01s total wall, 296x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.077939ms GPU, 1.128711ms CPU, 0.44s total GPU, 0.47s total wall, 412x 
Pass: Batch: 1.093810ms GPU, 0.53s total GPU, 0.53s total wall, 484x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.100469ms GPU, 7.152319ms CPU, 3.81s total GPU, 3.84s total wall, 536x 
Pass: Batch: 7.125151ms GPU, 3.82s total GPU, 3.82s total wall, 536x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Warn: GPU throttled below threshold (1289.51 MHz / 1740.00 MHz) (74% < 75%) on sample 124. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.70 MHz / 1740.00 MHz) (75% < 75%) on sample 142. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 50.613497ms GPU, 50.668347ms CPU, 14.78s total GPU, 15.01s total wall, 292x 
Pass: Batch: 50.573706ms GPU, 14.77s total GPU, 14.77s total wall, 292x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.077675ms GPU, 1.128144ms CPU, 0.34s total GPU, 0.36s total wall, 312x 
Pass: Batch: 1.095867ms GPU, 0.53s total GPU, 0.53s total wall, 483x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.140329ms GPU, 7.191861ms CPU, 4.10s total GPU, 4.14s total wall, 574x 
Pass: Batch: 7.170539ms GPU, 4.12s total GPU, 4.12s total wall, 574x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 50.554149ms GPU, 50.608546ms CPU, 15.01s total GPU, 15.04s total wall, 297x 
Warn: Current measurement timed out (15.05s) before accumulating min_samples (291 < 297)
Pass: Batch: 51.704391ms GPU, 15.05s total GPU, 15.05s total wall, 291x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.057898ms GPU, 1.108799ms CPU, 0.43s total GPU, 0.46s total wall, 406x 
Pass: Batch: 1.070407ms GPU, 0.53s total GPU, 0.53s total wall, 492x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.058830ms GPU, 1.108941ms CPU, 0.38s total GPU, 0.40s total wall, 358x 
Pass: Batch: 1.074957ms GPU, 0.53s total GPU, 0.53s total wall, 492x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.992563ms GPU, 1.034527ms CPU, 0.35s total GPU, 0.37s total wall, 354x 
Pass: Batch: 1.004841ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.835734ms GPU, 6.878213ms CPU, 4.42s total GPU, 4.46s total wall, 646x 
Pass: Batch: 6.848082ms GPU, 4.42s total GPU, 4.42s total wall, 646x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 46.981958ms GPU, 47.027817ms CPU, 15.03s total GPU, 15.06s total wall, 320x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (317 < 320)
Pass: Batch: 47.352777ms GPU, 15.01s total GPU, 15.01s total wall, 317x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.957510ms GPU, 0.999082ms CPU, 0.31s total GPU, 0.33s total wall, 320x 
Pass: Batch: 0.959520ms GPU, 0.52s total GPU, 0.52s total wall, 540x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.433241ms GPU, 6.475628ms CPU, 3.59s total GPU, 3.62s total wall, 558x 
Pass: Batch: 6.448673ms GPU, 3.60s total GPU, 3.60s total wall, 558x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 41.203144ms GPU, 41.247876ms CPU, 15.00s total GPU, 15.02s total wall, 364x 
Pass: Batch: 41.094338ms GPU, 14.96s total GPU, 14.96s total wall, 364x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.954292ms GPU, 0.995986ms CPU, 0.31s total GPU, 0.33s total wall, 324x 
Pass: Batch: 0.957937ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.396262ms GPU, 6.438638ms CPU, 2.60s total GPU, 2.62s total wall, 406x 
Pass: Batch: 6.406086ms GPU, 2.60s total GPU, 2.60s total wall, 406x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 40.956869ms GPU, 41.001748ms CPU, 14.99s total GPU, 15.01s total wall, 366x 
Pass: Batch: 40.773336ms GPU, 14.92s total GPU, 14.92s total wall, 366x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.959536ms GPU, 1.000570ms CPU, 0.31s total GPU, 0.33s total wall, 322x 
Pass: Batch: 0.973264ms GPU, 0.52s total GPU, 0.52s total wall, 538x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.966373ms GPU, 1.008046ms CPU, 0.35s total GPU, 0.37s total wall, 358x 
Pass: Batch: 0.977296ms GPU, 0.52s total GPU, 0.52s total wall, 533x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.775718ms GPU, 0.792436ms CPU, 0.72s total GPU, 0.75s total wall, 928x 
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 3.584967ms GPU, 3.602207ms CPU, 3.79s total GPU, 3.83s total wall, 1056x 
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 19.957998ms GPU, 19.975811ms CPU, 14.99s total GPU, 15.02s total wall, 751x 
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.776561ms GPU, 0.793373ms CPU, 0.63s total GPU, 0.66s total wall, 816x 
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 3.587586ms GPU, 3.604625ms CPU, 4.02s total GPU, 4.06s total wall, 1120x 
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 19.960109ms GPU, 19.977933ms CPU, 14.97s total GPU, 15.00s total wall, 750x 
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.776222ms GPU, 0.793117ms CPU, 0.78s total GPU, 0.82s total wall, 1010x 
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 3.587330ms GPU, 3.604453ms CPU, 3.82s total GPU, 3.86s total wall, 1064x 
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 19.951873ms GPU, 19.969502ms CPU, 14.98s total GPU, 15.01s total wall, 751x 
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 103.467460ms GPU, 103.484326ms CPU, 15.00s total GPU, 15.01s total wall, 145x 
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 107.366114ms GPU, 107.382846ms CPU, 15.03s total GPU, 15.04s total wall, 140x 
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 6.380955ms GPU, 6.417037ms CPU, 2.86s total GPU, 2.88s total wall, 448x 
Pass: Batch: 6.382574ms GPU, 2.86s total GPU, 2.86s total wall, 448x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 47.572712ms GPU, 47.610988ms CPU, 14.99s total GPU, 15.00s total wall, 315x 
Pass: Batch: 47.584350ms GPU, 14.99s total GPU, 14.99s total wall, 315x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 376.900684ms GPU, 376.949117ms CPU, 15.08s total GPU, 15.08s total wall, 40x 
Pass: Batch: 377.182141ms GPU, 15.09s total GPU, 15.09s total wall, 40x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 6.353009ms GPU, 6.389606ms CPU, 4.85s total GPU, 4.89s total wall, 764x 
Pass: Batch: 6.356719ms GPU, 4.86s total GPU, 4.86s total wall, 764x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 47.352599ms GPU, 47.390980ms CPU, 15.01s total GPU, 15.03s total wall, 317x 
Pass: Batch: 47.375058ms GPU, 15.02s total GPU, 15.02s total wall, 317x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 376.865023ms GPU, 376.913053ms CPU, 15.07s total GPU, 15.08s total wall, 40x 
Pass: Batch: 376.862000ms GPU, 15.07s total GPU, 15.07s total wall, 40x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 6.344594ms GPU, 6.381158ms CPU, 3.67s total GPU, 3.70s total wall, 578x 
Pass: Batch: 6.348464ms GPU, 3.67s total GPU, 3.67s total wall, 578x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 47.302885ms GPU, 47.341497ms CPU, 15.00s total GPU, 15.01s total wall, 317x 
Pass: Batch: 47.322512ms GPU, 15.00s total GPU, 15.00s total wall, 317x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 376.258484ms GPU, 376.306841ms CPU, 15.05s total GPU, 15.05s total wall, 40x 
Pass: Batch: 376.573466ms GPU, 15.06s total GPU, 15.06s total wall, 40x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 26.179420ms GPU, 26.216414ms CPU, 9.63s total GPU, 9.65s total wall, 368x 
Pass: Batch: 26.172955ms GPU, 9.63s total GPU, 9.63s total wall, 368x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 28.623753ms GPU, 28.661073ms CPU, 10.13s total GPU, 10.15s total wall, 354x 
Pass: Batch: 28.627777ms GPU, 10.13s total GPU, 10.13s total wall, 354x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 3.955120ms GPU, 3.980818ms CPU, 1.42s total GPU, 1.43s total wall, 358x 
Pass: Batch: 3.947440ms GPU, 1.41s total GPU, 1.41s total wall, 358x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 29.690643ms GPU, 29.717346ms CPU, 3.98s total GPU, 3.98s total wall, 134x 
Pass: Batch: 29.688626ms GPU, 3.98s total GPU, 3.98s total wall, 134x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 237.380578ms GPU, 237.411930ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.378586ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 3.949888ms GPU, 3.975645ms CPU, 1.68s total GPU, 1.70s total wall, 426x 
Pass: Batch: 3.947638ms GPU, 1.68s total GPU, 1.68s total wall, 426x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 29.689447ms GPU, 29.715919ms CPU, 11.46s total GPU, 11.48s total wall, 386x 
Pass: Batch: 29.687096ms GPU, 11.46s total GPU, 11.46s total wall, 386x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 237.380752ms GPU, 237.411931ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.377350ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 3.949830ms GPU, 3.975706ms CPU, 1.39s total GPU, 1.41s total wall, 352x 
Pass: Batch: 3.947575ms GPU, 1.39s total GPU, 1.39s total wall, 352x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 29.688794ms GPU, 29.715422ms CPU, 11.46s total GPU, 11.48s total wall, 386x 
Pass: Batch: 29.686593ms GPU, 11.46s total GPU, 11.46s total wall, 386x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 237.380240ms GPU, 237.411337ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.377324ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 3.949843ms GPU, 3.975511ms CPU, 1.45s total GPU, 1.47s total wall, 368x 
Pass: Batch: 3.947573ms GPU, 1.45s total GPU, 1.45s total wall, 368x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 3.949827ms GPU, 3.975823ms CPU, 1.49s total GPU, 1.50s total wall, 376x 
Pass: Batch: 3.947623ms GPU, 1.48s total GPU, 1.48s total wall, 376x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.597127ms GPU, 0.638696ms CPU, 0.20s total GPU, 0.23s total wall, 342x 
Pass: Batch: 0.606502ms GPU, 0.52s total GPU, 0.52s total wall, 852x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.813362ms GPU, 3.855917ms CPU, 1.96s total GPU, 1.99s total wall, 514x 
Pass: Batch: 3.836555ms GPU, 1.97s total GPU, 1.97s total wall, 514x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Warn: GPU throttled below threshold (1289.91 MHz / 1740.00 MHz) (74% < 75%) on sample 37. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 23.790522ms GPU, 23.835036ms CPU, 14.87s total GPU, 15.00s total wall, 625x 
Pass: Batch: 23.962265ms GPU, 14.98s total GPU, 14.98s total wall, 625x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.607507ms GPU, 0.649206ms CPU, 0.22s total GPU, 0.24s total wall, 354x 
Pass: Batch: 0.599507ms GPU, 0.51s total GPU, 0.51s total wall, 845x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.589485ms GPU, 3.631175ms CPU, 2.37s total GPU, 2.41s total wall, 660x 
Pass: Batch: 3.605689ms GPU, 2.38s total GPU, 2.38s total wall, 660x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 21.540614ms GPU, 21.584136ms CPU, 14.97s total GPU, 15.02s total wall, 695x 
Pass: Batch: 21.592621ms GPU, 15.01s total GPU, 15.01s total wall, 695x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.605997ms GPU, 0.647341ms CPU, 0.20s total GPU, 0.22s total wall, 330x 
Pass: Batch: 0.598672ms GPU, 0.51s total GPU, 0.51s total wall, 846x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.562092ms GPU, 3.603853ms CPU, 1.35s total GPU, 1.37s total wall, 378x 
Pass: Batch: 3.566107ms GPU, 1.35s total GPU, 1.35s total wall, 378x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 21.207426ms GPU, 21.250788ms CPU, 14.97s total GPU, 15.02s total wall, 706x 
Pass: Batch: 21.238130ms GPU, 14.99s total GPU, 14.99s total wall, 706x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.600485ms GPU, 0.641537ms CPU, 0.18s total GPU, 0.20s total wall, 302x 
Pass: Batch: 0.594404ms GPU, 0.51s total GPU, 0.51s total wall, 850x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.595265ms GPU, 0.636072ms CPU, 0.18s total GPU, 0.20s total wall, 310x 
Pass: Batch: 0.594057ms GPU, 0.51s total GPU, 0.51s total wall, 852x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.799684ms GPU, 0.852432ms CPU, 0.28s total GPU, 0.31s total wall, 356x 
Pass: Batch: 0.814266ms GPU, 0.52s total GPU, 0.52s total wall, 640x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.070825ms GPU, 5.125962ms CPU, 1.80s total GPU, 1.82s total wall, 354x 
Pass: Batch: 5.089916ms GPU, 1.80s total GPU, 1.80s total wall, 354x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 31.749999ms GPU, 31.807156ms CPU, 14.99s total GPU, 15.02s total wall, 472x 
Pass: Batch: 31.803583ms GPU, 15.01s total GPU, 15.01s total wall, 472x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.428512ms GPU, 4.482134ms CPU, 2.41s total GPU, 2.45s total wall, 544x 
Pass: Batch: 4.422731ms GPU, 2.41s total GPU, 2.41s total wall, 544x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.671755ms GPU, 34.727801ms CPU, 14.01s total GPU, 14.04s total wall, 404x 
Pass: Batch: 34.657807ms GPU, 14.00s total GPU, 14.00s total wall, 404x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 275.492978ms GPU, 275.558504ms CPU, 15.15s total GPU, 15.16s total wall, 55x 
Pass: Batch: 275.490278ms GPU, 15.15s total GPU, 15.15s total wall, 55x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.420439ms GPU, 4.473672ms CPU, 2.42s total GPU, 2.46s total wall, 548x 
Pass: Batch: 4.419500ms GPU, 2.42s total GPU, 2.42s total wall, 548x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.658454ms GPU, 34.714326ms CPU, 11.37s total GPU, 11.39s total wall, 328x 
Pass: Batch: 34.658370ms GPU, 11.37s total GPU, 11.37s total wall, 328x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 275.486627ms GPU, 275.552050ms CPU, 15.15s total GPU, 15.16s total wall, 55x 
Pass: Batch: 275.490504ms GPU, 15.15s total GPU, 15.15s total wall, 55x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.420498ms GPU, 4.473573ms CPU, 3.82s total GPU, 3.88s total wall, 864x 
Pass: Batch: 4.419539ms GPU, 3.82s total GPU, 3.82s total wall, 864x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.421155ms GPU, 4.474529ms CPU, 1.43s total GPU, 1.46s total wall, 324x 
Pass: Batch: 4.420478ms GPU, 1.43s total GPU, 1.43s total wall, 324x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 3.182926ms GPU, 3.223576ms CPU, 1.80s total GPU, 1.83s total wall, 564x 
Pass: Batch: 3.215879ms GPU, 1.81s total GPU, 1.81s total wall, 564x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 22.181298ms GPU, 22.223886ms CPU, 9.27s total GPU, 9.30s total wall, 418x 
Pass: Batch: 22.342976ms GPU, 9.34s total GPU, 9.34s total wall, 418x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 173.455054ms GPU, 173.503631ms CPU, 15.09s total GPU, 15.10s total wall, 87x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (86 < 87)
Pass: Batch: 174.607274ms GPU, 15.02s total GPU, 15.02s total wall, 86x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 3.278964ms GPU, 3.320325ms CPU, 1.82s total GPU, 1.86s total wall, 556x 
Pass: Batch: 3.295094ms GPU, 1.83s total GPU, 1.83s total wall, 556x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 22.609086ms GPU, 22.651830ms CPU, 12.89s total GPU, 12.92s total wall, 570x 
Pass: Batch: 22.658306ms GPU, 12.92s total GPU, 12.92s total wall, 570x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 175.023140ms GPU, 175.071792ms CPU, 15.05s total GPU, 15.06s total wall, 86x 
Pass: Batch: 175.223152ms GPU, 15.07s total GPU, 15.07s total wall, 86x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 3.286732ms GPU, 3.327989ms CPU, 1.87s total GPU, 1.90s total wall, 568x 
Pass: Batch: 3.301237ms GPU, 1.88s total GPU, 1.88s total wall, 568x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 22.670947ms GPU, 22.713637ms CPU, 9.79s total GPU, 9.82s total wall, 432x 
Pass: Batch: 22.681758ms GPU, 9.80s total GPU, 9.80s total wall, 432x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 175.190158ms GPU, 175.238879ms CPU, 15.07s total GPU, 15.07s total wall, 86x 
Pass: Batch: 175.418545ms GPU, 15.09s total GPU, 15.09s total wall, 86x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 7.156537ms GPU, 7.197182ms CPU, 4.35s total GPU, 4.39s total wall, 608x 
Pass: Batch: 7.171639ms GPU, 4.36s total GPU, 4.36s total wall, 608x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 7.789703ms GPU, 7.830795ms CPU, 4.30s total GPU, 4.33s total wall, 552x 
Pass: Batch: 7.795545ms GPU, 4.30s total GPU, 4.30s total wall, 552x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.853215ms GPU, 0.895131ms CPU, 0.31s total GPU, 0.33s total wall, 362x 
Pass: Batch: 0.867396ms GPU, 0.52s total GPU, 0.52s total wall, 601x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.770364ms GPU, 5.812954ms CPU, 2.38s total GPU, 2.40s total wall, 412x 
Pass: Batch: 5.784867ms GPU, 2.38s total GPU, 2.38s total wall, 412x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Warn: GPU throttled below threshold (1284.43 MHz / 1740.00 MHz) (74% < 75%) on sample 23. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 37.186422ms GPU, 37.231633ms CPU, 14.91s total GPU, 15.03s total wall, 401x 
Pass: Batch: 37.188896ms GPU, 14.91s total GPU, 14.91s total wall, 401x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.826465ms GPU, 0.868495ms CPU, 0.27s total GPU, 0.29s total wall, 328x 
Pass: Batch: 0.819687ms GPU, 0.51s total GPU, 0.51s total wall, 626x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.377250ms GPU, 5.419280ms CPU, 1.77s total GPU, 1.79s total wall, 330x 
Pass: Batch: 5.380726ms GPU, 1.78s total GPU, 1.78s total wall, 330x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 33.655838ms GPU, 33.700225ms CPU, 14.98s total GPU, 15.01s total wall, 445x 
Pass: Batch: 33.668783ms GPU, 14.98s total GPU, 14.98s total wall, 445x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.823057ms GPU, 0.864639ms CPU, 0.26s total GPU, 0.28s total wall, 316x 
Pass: Batch: 0.819121ms GPU, 0.51s total GPU, 0.51s total wall, 626x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.343624ms GPU, 5.385531ms CPU, 3.23s total GPU, 3.26s total wall, 604x 
Pass: Batch: 5.355108ms GPU, 3.23s total GPU, 3.23s total wall, 604x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 33.347365ms GPU, 33.391771ms CPU, 14.97s total GPU, 15.00s total wall, 449x 
Pass: Batch: 33.372553ms GPU, 14.98s total GPU, 14.98s total wall, 449x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.822223ms GPU, 0.863784ms CPU, 0.26s total GPU, 0.28s total wall, 314x 
Pass: Batch: 0.832249ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.826585ms GPU, 0.867682ms CPU, 0.37s total GPU, 0.40s total wall, 448x 
Pass: Batch: 0.836875ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.948503ms GPU, 0.999276ms CPU, 0.37s total GPU, 0.39s total wall, 386x 
Pass: Batch: 0.961313ms GPU, 0.53s total GPU, 0.53s total wall, 550x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.088780ms GPU, 6.140319ms CPU, 3.26s total GPU, 3.30s total wall, 536x 
Pass: Batch: 6.106775ms GPU, 3.27s total GPU, 3.27s total wall, 536x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 38.714117ms GPU, 38.768360ms CPU, 14.98s total GPU, 15.01s total wall, 387x 
Pass: Batch: 38.713401ms GPU, 14.98s total GPU, 14.98s total wall, 387x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.947050ms GPU, 0.997660ms CPU, 0.50s total GPU, 0.54s total wall, 532x 
Pass: Batch: 0.964937ms GPU, 0.53s total GPU, 0.53s total wall, 547x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.093715ms GPU, 6.145339ms CPU, 2.57s total GPU, 2.60s total wall, 422x 
Pass: Batch: 6.112600ms GPU, 2.58s total GPU, 2.58s total wall, 422x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Warn: GPU throttled below threshold (1264.25 MHz / 1740.00 MHz) (73% < 75%) on sample 22. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.49 MHz / 1740.00 MHz) (75% < 75%) on sample 45. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 38.586920ms GPU, 38.641467ms CPU, 14.82s total GPU, 15.04s total wall, 384x 
Pass: Batch: 38.605219ms GPU, 14.82s total GPU, 14.82s total wall, 384x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.945917ms GPU, 0.996434ms CPU, 0.57s total GPU, 0.61s total wall, 602x 
Pass: Batch: 0.965950ms GPU, 0.58s total GPU, 0.58s total wall, 602x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.086599ms GPU, 6.138139ms CPU, 2.71s total GPU, 2.75s total wall, 446x 
Pass: Batch: 6.107242ms GPU, 2.72s total GPU, 2.72s total wall, 446x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 38.682423ms GPU, 38.736832ms CPU, 15.01s total GPU, 15.04s total wall, 388x 
Pass: Batch: 38.649676ms GPU, 15.00s total GPU, 15.00s total wall, 388x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.921798ms GPU, 0.972579ms CPU, 0.29s total GPU, 0.32s total wall, 320x 
Pass: Batch: 0.926379ms GPU, 0.52s total GPU, 0.52s total wall, 564x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.922053ms GPU, 0.972942ms CPU, 0.35s total GPU, 0.38s total wall, 378x 
Pass: Batch: 0.932483ms GPU, 0.53s total GPU, 0.53s total wall, 565x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.801353ms GPU, 0.817930ms CPU, 0.73s total GPU, 0.77s total wall, 916x 
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.675889ms GPU, 3.693375ms CPU, 3.13s total GPU, 3.16s total wall, 852x 
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 20.917283ms GPU, 20.935471ms CPU, 14.98s total GPU, 15.01s total wall, 716x 
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.803485ms GPU, 0.820367ms CPU, 0.71s total GPU, 0.75s total wall, 888x 
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 3.680427ms GPU, 3.697796ms CPU, 3.95s total GPU, 3.99s total wall, 1074x 
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 20.999436ms GPU, 21.017636ms CPU, 14.97s total GPU, 15.00s total wall, 713x 
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.802969ms GPU, 0.819777ms CPU, 0.71s total GPU, 0.74s total wall, 878x 
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 3.675390ms GPU, 3.692963ms CPU, 3.48s total GPU, 3.52s total wall, 948x 
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 20.924435ms GPU, 20.942517ms CPU, 14.98s total GPU, 15.01s total wall, 716x 
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 122.533260ms GPU, 122.552354ms CPU, 15.07s total GPU, 15.08s total wall, 123x 
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 126.956969ms GPU, 126.976424ms CPU, 15.11s total GPU, 15.11s total wall, 119x 
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.703859ms GPU, 0.754522ms CPU, 0.24s total GPU, 0.26s total wall, 340x 
Pass: Batch: 0.713521ms GPU, 0.53s total GPU, 0.53s total wall, 736x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.224765ms GPU, 4.275845ms CPU, 3.07s total GPU, 3.12s total wall, 726x 
Pass: Batch: 4.239841ms GPU, 3.08s total GPU, 3.08s total wall, 726x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.367708ms GPU, 25.421331ms CPU, 14.97s total GPU, 15.01s total wall, 590x 
Pass: Batch: 25.395056ms GPU, 14.98s total GPU, 14.98s total wall, 590x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.706004ms GPU, 0.756434ms CPU, 0.23s total GPU, 0.25s total wall, 326x 
Pass: Batch: 0.711227ms GPU, 0.52s total GPU, 0.52s total wall, 735x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.220628ms GPU, 4.271565ms CPU, 2.14s total GPU, 2.17s total wall, 506x 
Pass: Batch: 4.238449ms GPU, 2.14s total GPU, 2.14s total wall, 506x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.338785ms GPU, 25.392070ms CPU, 14.98s total GPU, 15.02s total wall, 591x 
Pass: Batch: 25.377701ms GPU, 15.00s total GPU, 15.00s total wall, 591x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.704137ms GPU, 0.754504ms CPU, 0.23s total GPU, 0.25s total wall, 320x 
Pass: Batch: 0.710185ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.217454ms GPU, 4.268530ms CPU, 2.17s total GPU, 2.20s total wall, 514x 
Pass: Batch: 4.236702ms GPU, 2.18s total GPU, 2.18s total wall, 514x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.343030ms GPU, 25.396309ms CPU, 14.98s total GPU, 15.02s total wall, 591x 
Pass: Batch: 25.381998ms GPU, 15.00s total GPU, 15.00s total wall, 591x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.699205ms GPU, 0.749086ms CPU, 0.22s total GPU, 0.24s total wall, 318x 
Pass: Batch: 0.692798ms GPU, 0.52s total GPU, 0.52s total wall, 748x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.693275ms GPU, 0.743110ms CPU, 0.22s total GPU, 0.24s total wall, 312x 
Pass: Batch: 0.692862ms GPU, 0.51s total GPU, 0.51s total wall, 743x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.887531ms GPU, 0.948685ms CPU, 0.31s total GPU, 0.34s total wall, 354x 
Pass: Batch: 0.903058ms GPU, 0.53s total GPU, 0.53s total wall, 586x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.405789ms GPU, 5.469420ms CPU, 2.91s total GPU, 2.95s total wall, 538x 
Pass: Batch: 5.425350ms GPU, 2.92s total GPU, 2.92s total wall, 538x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.033171ms GPU, 33.099327ms CPU, 14.96s total GPU, 15.00s total wall, 453x 
Pass: Batch: 33.074301ms GPU, 14.98s total GPU, 14.98s total wall, 453x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.893010ms GPU, 0.954364ms CPU, 0.41s total GPU, 0.45s total wall, 458x 
Pass: Batch: 0.905902ms GPU, 0.53s total GPU, 0.53s total wall, 581x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.406369ms GPU, 5.469891ms CPU, 2.16s total GPU, 2.20s total wall, 400x 
Pass: Batch: 5.426737ms GPU, 2.17s total GPU, 2.17s total wall, 400x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.076534ms GPU, 33.142572ms CPU, 14.98s total GPU, 15.02s total wall, 453x 
Pass: Batch: 33.109319ms GPU, 15.00s total GPU, 15.00s total wall, 453x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.893328ms GPU, 0.954661ms CPU, 0.29s total GPU, 0.32s total wall, 330x 
Pass: Batch: 0.904178ms GPU, 0.53s total GPU, 0.53s total wall, 581x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.403479ms GPU, 5.467431ms CPU, 2.52s total GPU, 2.56s total wall, 466x 
Pass: Batch: 5.422394ms GPU, 2.53s total GPU, 2.53s total wall, 466x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.082651ms GPU, 33.148683ms CPU, 14.99s total GPU, 15.03s total wall, 453x 
Pass: Batch: 33.145572ms GPU, 15.01s total GPU, 15.02s total wall, 453x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 4.520717ms GPU, 4.582291ms CPU, 1.74s total GPU, 1.77s total wall, 384x 
Pass: Batch: 4.514176ms GPU, 1.73s total GPU, 1.73s total wall, 384x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 4.515810ms GPU, 4.577428ms CPU, 2.28s total GPU, 2.32s total wall, 504x 
Pass: Batch: 4.513953ms GPU, 2.28s total GPU, 2.28s total wall, 504x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 22.561582ms GPU, 22.606012ms CPU, 8.80s total GPU, 8.82s total wall, 390x 
Pass: Batch: 22.681864ms GPU, 8.85s total GPU, 8.85s total wall, 390x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 22.767714ms GPU, 22.812370ms CPU, 11.61s total GPU, 11.64s total wall, 510x 
Pass: Batch: 22.806255ms GPU, 11.63s total GPU, 11.63s total wall, 510x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 23.010894ms GPU, 23.055454ms CPU, 14.22s total GPU, 14.26s total wall, 618x 
Pass: Batch: 23.041404ms GPU, 14.24s total GPU, 14.24s total wall, 618x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 26.076078ms GPU, 26.120467ms CPU, 14.97s total GPU, 15.00s total wall, 574x 
Pass: Batch: 26.091299ms GPU, 14.98s total GPU, 14.98s total wall, 574x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 30.045876ms GPU, 30.090512ms CPU, 13.16s total GPU, 13.19s total wall, 438x 
Pass: Batch: 30.039408ms GPU, 13.16s total GPU, 13.16s total wall, 438x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 36.474887ms GPU, 36.519969ms CPU, 14.99s total GPU, 15.02s total wall, 411x 
Pass: Batch: 36.478926ms GPU, 14.99s total GPU, 14.99s total wall, 411x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 90.772757ms GPU, 90.819795ms CPU, 15.07s total GPU, 15.08s total wall, 166x 
Pass: Batch: 90.805921ms GPU, 15.07s total GPU, 15.07s total wall, 166x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 4.424299ms GPU, 4.441782ms CPU, 5.27s total GPU, 5.32s total wall, 1192x 
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 12.165016ms GPU, 12.182670ms CPU, 14.96s total GPU, 15.01s total wall, 1230x 
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 39.707392ms GPU, 39.725362ms CPU, 15.01s total GPU, 15.02s total wall, 378x 
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 5.728056ms GPU, 5.745646ms CPU, 6.46s total GPU, 6.50s total wall, 1128x 
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 9.605692ms GPU, 9.623067ms CPU, 14.95s total GPU, 15.01s total wall, 1556x 
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 17.130740ms GPU, 17.148150ms CPU, 14.97s total GPU, 15.01s total wall, 874x 
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 12.676836ms GPU, 12.694503ms CPU, 14.96s total GPU, 15.00s total wall, 1180x 
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 47.316982ms GPU, 47.357132ms CPU, 15.00s total GPU, 15.02s total wall, 317x 
Pass: Batch: 47.344931ms GPU, 15.01s total GPU, 15.01s total wall, 317x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 47.475339ms GPU, 47.515145ms CPU, 15.00s total GPU, 15.02s total wall, 316x 
Pass: Batch: 47.464254ms GPU, 15.00s total GPU, 15.00s total wall, 316x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 47.903548ms GPU, 47.943756ms CPU, 14.99s total GPU, 15.01s total wall, 313x 
Pass: Batch: 47.920201ms GPU, 15.00s total GPU, 15.00s total wall, 313x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 67.577879ms GPU, 67.618475ms CPU, 15.00s total GPU, 15.02s total wall, 222x 
Pass: Batch: 67.595173ms GPU, 15.01s total GPU, 15.01s total wall, 222x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 138.050213ms GPU, 138.093201ms CPU, 15.05s total GPU, 15.05s total wall, 109x 
Pass: Batch: 138.042651ms GPU, 15.05s total GPU, 15.05s total wall, 109x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 171.905944ms GPU, 171.950051ms CPU, 15.13s total GPU, 15.13s total wall, 88x 
Pass: Batch: 171.894837ms GPU, 15.13s total GPU, 15.13s total wall, 88x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 189.181696ms GPU, 189.226396ms CPU, 15.13s total GPU, 15.14s total wall, 80x 
Pass: Batch: 189.246917ms GPU, 15.14s total GPU, 15.14s total wall, 80x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.111126ms GPU, 35.140716ms CPU, 11.10s total GPU, 11.11s total wall, 316x 
Pass: Batch: 35.103265ms GPU, 11.09s total GPU, 11.09s total wall, 316x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105075ms GPU, 35.134699ms CPU, 14.95s total GPU, 14.97s total wall, 426x 
Pass: Batch: 35.103194ms GPU, 14.95s total GPU, 14.95s total wall, 426x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105575ms GPU, 35.135266ms CPU, 11.09s total GPU, 11.11s total wall, 316x 
Pass: Batch: 35.103300ms GPU, 11.09s total GPU, 11.09s total wall, 316x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105492ms GPU, 35.134996ms CPU, 11.87s total GPU, 11.88s total wall, 338x 
Pass: Batch: 35.103292ms GPU, 11.86s total GPU, 11.87s total wall, 338x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105404ms GPU, 35.134973ms CPU, 12.78s total GPU, 12.80s total wall, 364x 
Pass: Batch: 35.103015ms GPU, 12.78s total GPU, 12.78s total wall, 364x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105257ms GPU, 35.135042ms CPU, 14.99s total GPU, 15.01s total wall, 427x 
Pass: Batch: 35.103303ms GPU, 14.99s total GPU, 14.99s total wall, 427x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 140.332615ms GPU, 140.365249ms CPU, 15.02s total GPU, 15.02s total wall, 107x 
Pass: Batch: 140.330478ms GPU, 15.02s total GPU, 15.02s total wall, 107x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.600579ms GPU, 5.642758ms CPU, 3.67s total GPU, 3.71s total wall, 656x 
Pass: Batch: 5.648108ms GPU, 3.71s total GPU, 3.71s total wall, 656x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.642581ms GPU, 5.684686ms CPU, 3.31s total GPU, 3.34s total wall, 586x 
Pass: Batch: 5.664010ms GPU, 3.32s total GPU, 3.32s total wall, 586x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.672435ms GPU, 5.714590ms CPU, 3.52s total GPU, 3.56s total wall, 620x 
Pass: Batch: 5.704519ms GPU, 3.54s total GPU, 3.54s total wall, 620x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.631255ms GPU, 5.673457ms CPU, 2.70s total GPU, 2.73s total wall, 480x 
Pass: Batch: 5.662496ms GPU, 2.72s total GPU, 2.72s total wall, 480x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.503815ms GPU, 5.546212ms CPU, 2.28s total GPU, 2.30s total wall, 414x 
Pass: Batch: 5.518766ms GPU, 2.28s total GPU, 2.28s total wall, 414x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.337981ms GPU, 5.379666ms CPU, 2.41s total GPU, 2.44s total wall, 452x 
Pass: Batch: 5.349773ms GPU, 2.42s total GPU, 2.42s total wall, 452x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 26.888242ms GPU, 26.931980ms CPU, 14.98s total GPU, 15.01s total wall, 557x 
Pass: Batch: 26.627121ms GPU, 14.83s total GPU, 14.83s total wall, 557x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.882136ms GPU, 3.924324ms CPU, 3.33s total GPU, 3.38s total wall, 858x 
Pass: Batch: 3.899404ms GPU, 3.35s total GPU, 3.35s total wall, 858x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.881311ms GPU, 3.923159ms CPU, 2.12s total GPU, 2.15s total wall, 546x 
Pass: Batch: 3.898962ms GPU, 2.13s total GPU, 2.13s total wall, 546x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.883351ms GPU, 3.925470ms CPU, 2.17s total GPU, 2.20s total wall, 558x 
Pass: Batch: 3.896946ms GPU, 2.17s total GPU, 2.17s total wall, 558x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.818844ms GPU, 3.861209ms CPU, 2.29s total GPU, 2.33s total wall, 600x 
Pass: Batch: 3.833921ms GPU, 2.30s total GPU, 2.30s total wall, 600x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.714992ms GPU, 3.756901ms CPU, 1.70s total GPU, 1.73s total wall, 458x 
Pass: Batch: 3.727081ms GPU, 1.71s total GPU, 1.71s total wall, 458x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.619983ms GPU, 3.661699ms CPU, 2.78s total GPU, 2.83s total wall, 768x 
Pass: Batch: 3.627140ms GPU, 2.79s total GPU, 2.79s total wall, 768x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 18.023045ms GPU, 18.066783ms CPU, 14.96s total GPU, 15.01s total wall, 830x 
Pass: Batch: 17.755955ms GPU, 14.74s total GPU, 14.74s total wall, 830x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.073599ms GPU, 5.128031ms CPU, 2.09s total GPU, 2.12s total wall, 412x 
Pass: Batch: 5.091626ms GPU, 2.10s total GPU, 2.10s total wall, 412x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.076550ms GPU, 5.131132ms CPU, 2.95s total GPU, 3.00s total wall, 582x 
Pass: Batch: 5.095616ms GPU, 2.97s total GPU, 2.97s total wall, 582x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.072677ms GPU, 5.127337ms CPU, 1.92s total GPU, 1.95s total wall, 378x 
Pass: Batch: 5.095169ms GPU, 1.93s total GPU, 1.93s total wall, 378x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.993403ms GPU, 6.048185ms CPU, 3.30s total GPU, 3.34s total wall, 550x 
Pass: Batch: 6.015421ms GPU, 3.31s total GPU, 3.31s total wall, 550x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.682838ms GPU, 34.738426ms CPU, 13.53s total GPU, 13.56s total wall, 390x 
Pass: Batch: 34.657534ms GPU, 13.52s total GPU, 13.52s total wall, 390x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.658529ms GPU, 34.714565ms CPU, 10.54s total GPU, 10.56s total wall, 304x 
Pass: Batch: 34.658141ms GPU, 10.54s total GPU, 10.54s total wall, 304x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 22.085298ms GPU, 22.140886ms CPU, 14.95s total GPU, 15.00s total wall, 677x 
Pass: Batch: 22.250661ms GPU, 15.06s total GPU, 15.06s total wall, 677x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA A40

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise  |  GPU Time  | Noise  |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|--------|------------|--------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    344x |   4.958 ms |  0.30% |   4.930 ms |  0.30% | 435.589G |    344x |   4.922 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    302x |  35.139 ms |  0.10% |  35.109 ms |  0.10% | 489.327G |    302x |  35.103 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 275.117 ms |  0.00% | 275.080 ms |  0.00% | 499.633G |     55x | 275.081 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    364x |   4.959 ms |  0.31% |   4.931 ms |  0.31% | 435.531G |    364x |   4.922 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    300x |  35.139 ms |  0.10% |  35.110 ms |  0.10% | 489.321G |    300x |  35.103 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     55x | 275.117 ms |  0.00% | 275.080 ms |  0.00% | 499.633G |     55x | 275.079 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    328x |   4.960 ms |  0.33% |   4.931 ms |  0.33% | 435.481G |    328x |   4.922 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    300x |  35.139 ms |  0.09% |  35.109 ms |  0.09% | 489.326G |    300x |  35.103 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 275.118 ms |  0.00% | 275.080 ms |  0.00% | 499.632G |     55x | 275.080 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    362x |   4.959 ms |  0.31% |   4.931 ms |  0.31% | 435.524G |    362x |   4.922 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    352x |   4.961 ms |  0.42% |   4.933 ms |  0.42% | 435.342G |    352x |   4.922 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    318x |   5.059 ms |  0.02% |   5.022 ms |  0.02% | 427.615G |    318x |   5.018 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    308x |  35.503 ms |  0.00% |  35.465 ms |  0.00% | 484.421G |    308x |  35.458 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 276.567 ms |  0.00% | 276.520 ms |  0.00% | 497.031G |     55x | 276.514 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    300x |   5.059 ms |  0.03% |   5.022 ms |  0.02% | 427.642G |    300x |   5.017 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    310x |  35.502 ms |  0.01% |  35.464 ms |  0.00% | 484.433G |    310x |  35.457 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     55x | 276.567 ms |  0.00% | 276.520 ms |  0.00% | 497.031G |     55x | 276.514 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    318x |   5.059 ms |  0.02% |   5.022 ms |  0.02% | 427.638G |    318x |   5.017 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    402x |  35.502 ms |  0.00% |  35.464 ms |  0.00% | 484.432G |    402x |  35.457 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 276.566 ms |  0.00% | 276.519 ms |  0.00% | 497.032G |     55x | 276.514 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    476x |   5.059 ms |  0.02% |   5.022 ms |  0.02% | 427.618G |    476x |   5.017 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    344x |   5.058 ms |  0.03% |   5.022 ms |  0.02% | 427.638G |    344x |   5.017 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    570x |   1.104 ms |  0.33% |   1.053 ms |  0.32% |   2.039T |    570x |   1.075 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    474x |   7.029 ms |  0.67% |   6.977 ms |  0.68% |   2.462T |    474x |   7.006 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    299x |  50.182 ms | 19.96% |  50.128 ms | 19.98% |   2.742T |    296x |  50.697 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.40e-17 |    1.36e-01 |   2147483648 |    412x |   1.129 ms |  0.44% |   1.078 ms |  0.42% |   1.992T |    484x |   1.094 ms |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.38e-17 |    1.30e-01 |  17179869184 |    536x |   7.152 ms |  0.73% |   7.100 ms |  0.74% |   2.420T |    536x |   7.125 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                  13 |     9.38e-17 |    6.55e-02 | 137438953472 |    292x |  50.668 ms | 20.12% |  50.613 ms | 20.15% |   2.715T |    292x |  50.574 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    312x |   1.128 ms |  0.42% |   1.078 ms |  0.44% |   1.993T |    483x |   1.096 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    574x |   7.192 ms |  0.86% |   7.140 ms |  0.86% |   2.406T |    574x |   7.171 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    297x |  50.609 ms | 19.73% |  50.554 ms | 19.75% |   2.719T |    291x |  51.704 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |         31875524035 |     9.23e-17 |    1.89e+10 |   2147483648 |    406x |   1.109 ms |  0.38% |   1.058 ms |  0.36% |   2.030T |    492x |   1.070 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |    1579539927528402 |     9.10e-17 |    3.23e+10 |   2147483648 |    358x |   1.109 ms |  0.28% |   1.059 ms |  0.29% |   2.028T |    492x |   1.075 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    354x |   1.035 ms |  1.03% | 992.563 us |  1.06% |   2.164T |    520x |   1.005 ms |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    646x |   6.878 ms |  1.14% |   6.836 ms |  1.14% |   2.513T |    646x |   6.848 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    320x |  47.028 ms | 13.88% |  46.982 ms | 13.89% |   2.925T |    317x |  47.353 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |    8145168867099390 |     2.43e-06 |    2.91e+09 |   2147483648 |    320x | 999.082 us |  0.86% | 957.510 us |  0.86% |   2.243T |    540x | 959.520 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9053868338561628364 |     2.32e-06 |    2.32e+09 |  17179869184 |    558x |   6.476 ms |  0.81% |   6.433 ms |  0.82% |   2.670T |    558x |   6.449 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9088082522102842549 |     2.35e-06 |    1.60e+09 | 137438953472 |    364x |  41.248 ms |  4.46% |  41.203 ms |  4.47% |   3.336T |    364x |  41.094 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9107669666095369933 |     2.27e-05 |    5.79e+10 |   2147483648 |    324x | 995.986 us |  0.63% | 954.292 us |  0.62% |   2.250T |    546x | 957.937 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9119883997669450902 |     2.51e-05 |    4.78e+10 |  17179869184 |    406x |   6.439 ms |  0.51% |   6.396 ms |  0.51% |   2.686T |    406x |   6.406 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9130991244812550455 |     2.99e-05 |    3.64e+10 | 137438953472 |    366x |  41.002 ms |  5.26% |  40.957 ms |  5.26% |   3.356T |    366x |  40.773 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |         31875524035 |     9.23e-17 |    1.89e+10 |   2147483648 |    322x |   1.001 ms |  0.28% | 959.536 us |  0.29% |   2.238T |    538x | 973.264 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |    1542156532184018 |     9.15e-17 |    2.72e+10 |   2147483648 |    358x |   1.008 ms |  0.53% | 966.373 us |  0.56% |   2.222T |    533x | 977.296 us |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    928x | 792.436 us |  0.58% | 775.718 us |  0.59% |   2.768T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1056x |   3.602 ms |  0.35% |   3.585 ms |  0.35% |   4.792T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    751x |  19.976 ms |  0.36% |  19.958 ms |  0.36% |   6.886T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    816x | 793.373 us |  0.64% | 776.561 us |  0.64% |   2.765T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1120x |   3.605 ms |  0.33% |   3.588 ms |  0.33% |   4.789T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    750x |  19.978 ms |  0.33% |  19.960 ms |  0.33% |   6.886T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1010x | 793.117 us |  0.61% | 776.222 us |  0.61% |   2.767T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1064x |   3.604 ms |  0.35% |   3.587 ms |  0.35% |   4.789T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    751x |  19.970 ms |  0.34% |  19.952 ms |  0.34% |   6.889T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    145x | 103.484 ms |  0.34% | 103.467 ms |  0.34% |  20.755G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    140x | 107.383 ms |  0.17% | 107.366 ms |  0.17% |  20.002G |         |            |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    448x |   6.417 ms |  0.79% |   6.381 ms |  0.80% | 336.546G |    448x |   6.383 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    315x |  47.611 ms |  0.57% |  47.573 ms |  0.57% | 361.129G |    315x |  47.584 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     40x | 376.949 ms |  0.35% | 376.901 ms |  0.35% | 364.656G |     40x | 377.182 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    764x |   6.390 ms |  0.60% |   6.353 ms |  0.60% | 338.026G |    764x |   6.357 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    317x |  47.391 ms |  0.52% |  47.353 ms |  0.52% | 362.807G |    317x |  47.375 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     40x | 376.913 ms |  0.33% | 376.865 ms |  0.33% | 364.690G |     40x | 376.862 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    578x |   6.381 ms |  0.61% |   6.345 ms |  0.61% | 338.475G |    578x |   6.348 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    317x |  47.341 ms |  0.52% |  47.303 ms |  0.52% | 363.189G |    317x |  47.323 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     40x | 376.307 ms |  0.23% | 376.258 ms |  0.23% | 365.278G |     40x | 376.573 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    368x |  26.216 ms |  0.03% |  26.179 ms |  0.03% |  82.029G |    368x |  26.173 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    354x |  28.661 ms |  0.60% |  28.624 ms |  0.60% |  75.025G |    354x |  28.628 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    358x |   3.981 ms |  0.32% |   3.955 ms |  0.32% | 542.963G |    358x |   3.947 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    134x |  29.717 ms |  0.03% |  29.691 ms |  0.03% | 578.629G |    134x |  29.689 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     64x | 237.412 ms |  0.00% | 237.381 ms |  0.00% | 578.981G |     64x | 237.379 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    426x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.682G |    426x |   3.948 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    386x |  29.716 ms |  0.00% |  29.689 ms |  0.00% | 578.652G |    386x |  29.687 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     64x | 237.412 ms |  0.00% | 237.381 ms |  0.00% | 578.981G |     64x | 237.377 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    352x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.690G |    352x |   3.948 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    386x |  29.715 ms |  0.00% |  29.689 ms |  0.00% | 578.665G |    386x |  29.687 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     64x | 237.411 ms |  0.00% | 237.380 ms |  0.00% | 578.982G |     64x | 237.377 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    368x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.688G |    368x |   3.948 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    376x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.691G |    376x |   3.948 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    342x | 638.696 us |  0.24% | 597.127 us |  0.19% |   3.596T |    852x | 606.502 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    514x |   3.856 ms |  0.69% |   3.813 ms |  0.69% |   4.505T |    514x |   3.837 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    625x |  23.835 ms |  1.14% |  23.791 ms |  1.14% |   5.777T |    625x |  23.962 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9235352923149792215 |     9.94e-01 |    9.15e+14 |   2147483648 |    354x | 649.206 us |  1.05% | 607.507 us |  1.08% |   3.535T |    845x | 599.507 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9242092863729014487 |     9.92e-01 |    6.78e+14 |  17179869184 |    660x |   3.631 ms |  0.77% |   3.589 ms |  0.78% |   4.786T |    660x |   3.606 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9249198475532416415 |     9.91e-01 |    4.98e+14 | 137438953472 |    695x |  21.584 ms |  0.69% |  21.541 ms |  0.69% |   6.380T |    695x |  21.593 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9245970485898545071 |     1.00e+00 |    9.25e+14 |   2147483648 |    330x | 647.341 us |  0.48% | 605.997 us |  0.42% |   3.544T |    846x | 598.672 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9250259193034211573 |     1.00e+00 |    6.82e+14 |  17179869184 |    378x |   3.604 ms |  0.25% |   3.562 ms |  0.25% |   4.823T |    378x |   3.566 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9254943493541249018 |     1.00e+00 |    4.99e+14 | 137438953472 |    706x |  21.251 ms |  0.58% |  21.207 ms |  0.58% |   6.481T |    706x |  21.238 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 4670591805976312309 |     5.97e-16 |    4.50e+15 |   2147483648 |    302x | 641.537 us |  0.26% | 600.485 us |  0.23% |   3.576T |    850x | 594.404 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9336356184969730189 |     1.19e-15 |    8.71e+14 |   2147483648 |    310x | 636.072 us |  0.24% | 595.265 us |  0.20% |   3.608T |    852x | 594.057 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    356x | 852.432 us |  0.58% | 799.684 us |  0.63% |   2.685T |    640x | 814.266 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    354x |   5.126 ms |  0.68% |   5.071 ms |  0.69% |   3.388T |    354x |   5.090 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    472x |  31.807 ms |  0.92% |  31.750 ms |  0.92% |   4.329T |    472x |  31.804 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5212357 |     8.13e-16 |    1.66e+00 |   2147483648 |    544x |   4.482 ms |  0.37% |   4.429 ms |  0.37% | 484.922G |    544x |   4.423 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             6080309 |     1.43e-15 |    2.66e+00 |  17179869184 |    404x |  34.728 ms |  0.04% |  34.672 ms |  0.04% | 495.500G |    404x |  34.658 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.11e-15 |    2.67e+00 | 137438953472 |     55x | 275.559 ms |  0.00% | 275.493 ms |  0.00% | 498.884G |     55x | 275.490 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           184425183 |     8.12e-16 |    1.69e+00 |   2147483648 |    548x |   4.474 ms |  0.03% |   4.420 ms |  0.02% | 485.808G |    548x |   4.419 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             7511056 |     1.43e-15 |    2.79e+00 |  17179869184 |    328x |  34.714 ms |  0.00% |  34.658 ms |  0.00% | 495.691G |    328x |  34.658 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.11e-15 |    2.61e+00 | 137438953472 |     55x | 275.552 ms |  0.00% | 275.487 ms |  0.00% | 498.895G |     55x | 275.491 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  23 |     1.30e-16 |    1.18e+01 |   2147483648 |    864x |   4.474 ms |  0.03% |   4.420 ms |  0.02% | 485.801G |    864x |   4.420 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             2033734 |     1.50e-16 |    4.14e+00 |   2147483648 |    324x |   4.475 ms |  0.04% |   4.421 ms |  0.02% | 485.729G |    324x |   4.420 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    564x |   3.224 ms |  1.10% |   3.183 ms |  1.12% | 674.689G |    564x |   3.216 ms |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    418x |  22.224 ms |  0.76% |  22.181 ms |  0.76% | 774.520G |    418x |  22.343 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     87x | 173.504 ms |  0.60% | 173.455 ms |  0.60% | 792.361G |     86x | 174.607 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    556x |   3.320 ms |  1.04% |   3.279 ms |  1.06% | 654.927G |    556x |   3.295 ms |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    570x |  22.652 ms |  0.61% |  22.609 ms |  0.61% | 759.866G |    570x |  22.658 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     86x | 175.072 ms |  0.54% | 175.023 ms |  0.54% | 785.262G |     86x | 175.223 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    568x |   3.328 ms |  1.32% |   3.287 ms |  1.33% | 653.380G |    568x |   3.301 ms |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    432x |  22.714 ms |  0.60% |  22.671 ms |  0.60% | 757.792G |    432x |  22.682 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     86x | 175.239 ms |  0.53% | 175.190 ms |  0.53% | 784.513G |     86x | 175.419 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    608x |   7.197 ms |  0.51% |   7.157 ms |  0.51% | 300.073G |    608x |   7.172 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    552x |   7.831 ms |  0.48% |   7.790 ms |  0.49% | 275.682G |    552x |   7.796 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    362x | 895.131 us |  1.04% | 853.215 us |  1.10% |   2.517T |    601x | 867.396 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    412x |   5.813 ms |  0.78% |   5.770 ms |  0.79% |   2.977T |    412x |   5.785 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    401x |  37.232 ms |  2.73% |  37.186 ms |  2.74% |   3.696T |    401x |  37.189 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9150797933144386324 |     5.07e-04 |    5.89e+11 |   2147483648 |    328x | 868.495 us |  1.43% | 826.465 us |  1.46% |   2.598T |    626x | 819.687 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9159151901915098489 |     4.86e-04 |    4.65e+11 |  17179869184 |    330x |   5.419 ms |  0.36% |   5.377 ms |  0.36% |   3.195T |    330x |   5.381 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9162780337528738594 |     4.92e-04 |    3.45e+11 | 137438953472 |    445x |  33.700 ms |  0.53% |  33.656 ms |  0.53% |   4.084T |    445x |  33.669 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9192135281175610957 |     4.32e-03 |    1.16e+13 |   2147483648 |    316x | 864.639 us |  0.52% | 823.057 us |  0.52% |   2.609T |    626x | 819.121 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9198476247518247123 |     4.76e-03 |    9.01e+12 |  17179869184 |    604x |   5.386 ms |  0.51% |   5.344 ms |  0.51% |   3.215T |    604x |   5.355 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9204539240587868441 |     5.62e-03 |    6.22e+12 | 137438953472 |    449x |  33.392 ms |  0.69% |  33.347 ms |  0.69% |   4.121T |    449x |  33.373 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |       5119746296291 |     9.23e-17 |    4.33e+12 |   2147483648 |    314x | 863.784 us |  0.22% | 822.223 us |  0.19% |   2.612T |    619x | 832.249 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9175385416707686023 |     9.15e-17 |    5.05e+12 |   2147483648 |    448x | 867.682 us |  0.31% | 826.585 us |  0.33% |   2.598T |    617x | 836.875 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    386x | 999.276 us |  0.70% | 948.503 us |  0.74% |   2.264T |    550x | 961.313 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    536x |   6.140 ms |  0.63% |   6.089 ms |  0.63% |   2.822T |    536x |   6.107 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    387x |  38.768 ms |  5.77% |  38.714 ms |  5.77% |   3.550T |    387x |  38.713 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   4 |     9.40e-17 |    1.36e-01 |   2147483648 |    532x | 997.660 us |  0.48% | 947.050 us |  0.49% |   2.268T |    547x | 964.937 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   9 |     9.38e-17 |    1.30e-01 |  17179869184 |    422x |   6.145 ms |  0.75% |   6.094 ms |  0.75% |   2.819T |    422x |   6.113 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                3485 |     9.38e-17 |    6.55e-02 | 137438953472 |    384x |  38.641 ms |  4.08% |  38.587 ms |  4.09% |   3.562T |    384x |  38.605 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    602x | 996.434 us |  0.55% | 945.917 us |  0.56% |   2.270T |    602x | 965.950 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    446x |   6.138 ms |  0.65% |   6.087 ms |  0.66% |   2.823T |    446x |   6.107 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    388x |  38.737 ms |  4.10% |  38.682 ms |  4.11% |   3.553T |    388x |  38.650 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |       5119746296291 |     9.23e-17 |    4.33e+12 |   2147483648 |    320x | 972.579 us |  0.20% | 921.798 us |  0.16% |   2.330T |    564x | 926.379 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9179523262238978462 |     9.10e-17 |    5.89e+12 |   2147483648 |    378x | 972.942 us |  0.21% | 922.053 us |  0.17% |   2.329T |    565x | 932.483 us |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    916x | 817.930 us |  0.60% | 801.353 us |  0.60% |   2.680T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    852x |   3.693 ms |  0.39% |   3.676 ms |  0.39% |   4.674T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    716x |  20.935 ms |  1.44% |  20.917 ms |  1.44% |   6.571T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    888x | 820.367 us |  0.61% | 803.485 us |  0.60% |   2.673T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1074x |   3.698 ms |  0.40% |   3.680 ms |  0.40% |   4.668T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    713x |  21.018 ms |  1.53% |  20.999 ms |  1.53% |   6.545T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    878x | 819.777 us |  0.63% | 802.969 us |  0.62% |   2.674T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    948x |   3.693 ms |  0.38% |   3.675 ms |  0.38% |   4.674T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    716x |  20.943 ms |  1.46% |  20.924 ms |  1.47% |   6.568T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    123x | 122.552 ms |  0.18% | 122.533 ms |  0.18% |  17.526G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    119x | 126.976 ms |  0.19% | 126.957 ms |  0.19% |  16.915G |         |            |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    340x | 754.522 us |  0.35% | 703.859 us |  0.30% |   3.051T |    736x | 713.521 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    726x |   4.276 ms |  0.60% |   4.225 ms |  0.61% |   4.066T |    726x |   4.240 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    590x |  25.421 ms |  0.96% |  25.368 ms |  0.96% |   5.418T |    590x |  25.395 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             1227579 |     1.59e-16 |    1.92e-01 |   2147483648 |    326x | 756.434 us |  0.83% | 706.004 us |  0.80% |   3.042T |    735x | 711.227 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             1317433 |     1.59e-16 |    1.31e-01 |  17179869184 |    506x |   4.272 ms |  0.55% |   4.221 ms |  0.56% |   4.070T |    506x |   4.238 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |           338848549 |     1.59e-16 |    1.25e-01 | 137438953472 |    591x |  25.392 ms |  0.96% |  25.339 ms |  0.96% |   5.424T |    591x |  25.378 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    320x | 754.504 us |  0.57% | 704.137 us |  0.55% |   3.050T |    739x | 710.185 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    514x |   4.269 ms |  0.59% |   4.217 ms |  0.60% |   4.074T |    514x |   4.237 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    591x |  25.396 ms |  0.95% |  25.343 ms |  0.95% |   5.423T |    591x |  25.382 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 4670591805976312309 |     5.97e-16 |    4.50e+15 |   2147483648 |    318x | 749.086 us |  0.56% | 699.205 us |  0.56% |   3.071T |    748x | 692.798 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9332609867851462695 |     1.48e-15 |    8.69e+14 |   2147483648 |    312x | 743.110 us |  0.21% | 693.275 us |  0.19% |   3.098T |    743x | 692.862 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    354x | 948.685 us |  0.39% | 887.531 us |  0.41% |   2.420T |    586x | 903.058 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    538x |   5.469 ms |  0.57% |   5.406 ms |  0.58% |   3.178T |    538x |   5.425 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    453x |  33.099 ms |  1.05% |  33.033 ms |  1.05% |   4.161T |    453x |  33.074 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                1023 |     9.40e-17 |    1.36e-01 |   2147483648 |    458x | 954.364 us |  0.50% | 893.010 us |  0.51% |   2.405T |    581x | 905.902 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                1761 |     9.38e-17 |    1.30e-01 |  17179869184 |    400x |   5.470 ms |  0.54% |   5.406 ms |  0.55% |   3.178T |    400x |   5.427 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1114405 |     9.38e-17 |    6.55e-02 | 137438953472 |    453x |  33.143 ms |  1.09% |  33.077 ms |  1.09% |   4.155T |    453x |  33.109 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    330x | 954.661 us |  0.70% | 893.328 us |  0.70% |   2.404T |    581x | 904.178 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    466x |   5.467 ms |  0.58% |   5.403 ms |  0.59% |   3.179T |    466x |   5.422 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    453x |  33.149 ms |  1.14% |  33.083 ms |  1.14% |   4.154T |    453x |  33.146 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  23 |     1.30e-16 |    1.18e+01 |   2147483648 |    384x |   4.582 ms |  0.32% |   4.521 ms |  0.32% | 475.032G |    384x |   4.514 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             2033734 |     1.50e-16 |    4.14e+00 |   2147483648 |    504x |   4.577 ms |  0.04% |   4.516 ms |  0.02% | 475.548G |    504x |   4.514 ms |

## bench_dgemm_sweep

### [0] NVIDIA A40

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise  |  GPU Time  | Noise  |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|--------|------------|--------|----------|---------|------------|
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    390x |  22.606 ms |  0.81% |  22.562 ms |  0.82% | 761.466G |    390x |  22.682 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    510x |  22.812 ms |  0.62% |  22.768 ms |  0.62% | 754.572G |    510x |  22.806 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    618x |  23.055 ms |  0.54% |  23.011 ms |  0.55% | 746.597G |    618x |  23.041 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    574x |  26.120 ms |  0.55% |  26.076 ms |  0.55% | 658.836G |    574x |  26.091 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    438x |  30.091 ms |  0.42% |  30.046 ms |  0.42% | 571.788G |    438x |  30.039 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    411x |  36.520 ms |  0.46% |  36.475 ms |  0.46% | 471.005G |    411x |  36.479 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    166x |  90.820 ms |  0.43% |  90.773 ms |  0.43% | 757.050G |    166x |  90.806 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1192x |   4.442 ms |  0.59% |   4.424 ms |  0.59% |   3.883T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1230x |  12.183 ms |  0.82% |  12.165 ms |  0.82% |   1.412T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |    378x |  39.725 ms |  0.46% |  39.707 ms |  0.46% | 432.662G |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1128x |   5.746 ms |  0.33% |   5.728 ms |  0.33% |   2.999T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1556x |   9.623 ms |  0.50% |   9.606 ms |  0.50% |   1.789T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |    874x |  17.148 ms |  0.25% |  17.131 ms |  0.25% |   1.003T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1180x |  12.695 ms |  0.88% |  12.677 ms |  0.88% |   5.421T |         |            |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    317x |  47.357 ms |  0.41% |  47.317 ms |  0.41% | 363.080G |    317x |  47.345 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    316x |  47.515 ms |  0.43% |  47.475 ms |  0.43% | 361.869G |    316x |  47.464 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    313x |  47.944 ms |  0.50% |  47.904 ms |  0.50% | 358.635G |    313x |  47.920 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    222x |  67.618 ms |  0.48% |  67.578 ms |  0.48% | 254.223G |    222x |  67.595 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    109x | 138.093 ms |  0.53% | 138.050 ms |  0.53% | 124.447G |    109x | 138.043 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |     88x | 171.950 ms |  0.57% | 171.906 ms |  0.57% |  99.938G |     88x | 171.895 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |     80x | 189.226 ms |  0.50% | 189.182 ms |  0.50% | 363.246G |     80x | 189.247 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    316x |  35.141 ms |  0.09% |  35.111 ms |  0.09% | 489.300G |    316x |  35.103 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    426x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.384G |    426x |  35.103 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    316x |  35.135 ms |  0.00% |  35.106 ms |  0.00% | 489.377G |    316x |  35.103 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    338x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.378G |    338x |  35.103 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    364x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.380G |    364x |  35.103 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    427x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.382G |    427x |  35.103 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    107x | 140.365 ms |  0.00% | 140.333 ms |  0.00% | 489.690G |    107x | 140.330 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    656x |   5.643 ms |  0.66% |   5.601 ms |  0.66% |   3.068T |    656x |   5.648 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    586x |   5.685 ms |  0.68% |   5.643 ms |  0.68% |   3.045T |    586x |   5.664 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    620x |   5.715 ms |  0.93% |   5.672 ms |  0.94% |   3.029T |    620x |   5.705 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    480x |   5.673 ms |  0.72% |   5.631 ms |  0.73% |   3.051T |    480x |   5.662 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    414x |   5.546 ms |  0.62% |   5.504 ms |  0.63% |   3.121T |    414x |   5.519 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    452x |   5.380 ms |  0.40% |   5.338 ms |  0.40% |   3.218T |    452x |   5.350 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    557x |  26.932 ms | 24.30% |  26.888 ms | 24.34% |   2.556T |    557x |  26.627 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    858x |   3.924 ms |  0.85% |   3.882 ms |  0.86% |   4.425T |    858x |   3.899 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    546x |   3.923 ms |  0.92% |   3.881 ms |  0.93% |   4.426T |    546x |   3.899 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    558x |   3.925 ms |  1.04% |   3.883 ms |  1.05% |   4.424T |    558x |   3.897 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    600x |   3.861 ms |  0.83% |   3.819 ms |  0.85% |   4.499T |    600x |   3.834 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    458x |   3.757 ms |  0.60% |   3.715 ms |  0.61% |   4.624T |    458x |   3.727 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    768x |   3.662 ms |  0.53% |   3.620 ms |  0.54% |   4.746T |    768x |   3.627 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    830x |  18.067 ms | 20.77% |  18.023 ms | 20.82% |   3.813T |    830x |  17.756 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    412x |   5.128 ms |  0.66% |   5.074 ms |  0.67% |   3.386T |    412x |   5.092 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    582x |   5.131 ms |  0.61% |   5.077 ms |  0.62% |   3.384T |    582x |   5.096 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    378x |   5.127 ms |  0.66% |   5.073 ms |  0.67% |   3.387T |    378x |   5.095 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    550x |   6.048 ms |  0.76% |   5.993 ms |  0.77% |   2.866T |    550x |   6.015 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    390x |  34.738 ms |  0.10% |  34.683 ms |  0.10% | 495.342G |    390x |  34.658 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    304x |  34.715 ms |  0.01% |  34.659 ms |  0.00% | 495.690G |    304x |  34.658 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    677x |  22.141 ms | 21.11% |  22.085 ms | 21.17% |   3.112T |    677x |  22.251 ms |
