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
Pass: Cold: 1.308466ms GPU, 1.326185ms CPU, 0.58s total GPU, 0.61s total wall, 440x 
Pass: Batch: 1.303715ms GPU, 0.57s total GPU, 0.57s total wall, 440x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.287431ms GPU, 10.304329ms CPU, 3.50s total GPU, 3.52s total wall, 340x 
Pass: Batch: 10.282837ms GPU, 3.50s total GPU, 3.50s total wall, 340x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 80.478305ms GPU, 80.496100ms CPU, 15.05s total GPU, 15.06s total wall, 187x 
Pass: Batch: 80.471719ms GPU, 15.05s total GPU, 15.05s total wall, 187x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.308554ms GPU, 1.326116ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.303254ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.287055ms GPU, 10.303536ms CPU, 3.21s total GPU, 3.23s total wall, 312x 
Pass: Batch: 10.280303ms GPU, 3.21s total GPU, 3.21s total wall, 312x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 80.547977ms GPU, 80.566605ms CPU, 15.06s total GPU, 15.07s total wall, 187x 
Pass: Batch: 80.452495ms GPU, 15.04s total GPU, 15.04s total wall, 187x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312677ms GPU, 1.331068ms CPU, 0.41s total GPU, 0.44s total wall, 316x 
Pass: Batch: 1.307743ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.319783ms GPU, 10.336542ms CPU, 3.47s total GPU, 3.49s total wall, 336x 
Pass: Batch: 10.315483ms GPU, 3.47s total GPU, 3.47s total wall, 336x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 80.749502ms GPU, 80.767816ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.745514ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312376ms GPU, 1.330388ms CPU, 0.68s total GPU, 0.72s total wall, 520x 
Pass: Batch: 1.307553ms GPU, 0.68s total GPU, 0.68s total wall, 520x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312397ms GPU, 1.330199ms CPU, 0.55s total GPU, 0.57s total wall, 416x 
Pass: Batch: 1.307660ms GPU, 0.54s total GPU, 0.54s total wall, 416x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353016ms GPU, 1.376994ms CPU, 0.53s total GPU, 0.56s total wall, 394x 
Pass: Batch: 1.330795ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.442625ms GPU, 10.464589ms CPU, 3.80s total GPU, 3.83s total wall, 364x 
Pass: Batch: 10.426379ms GPU, 3.80s total GPU, 3.80s total wall, 364x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.266544ms GPU, 81.288941ms CPU, 15.03s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.229589ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353235ms GPU, 1.377042ms CPU, 0.62s total GPU, 0.65s total wall, 458x 
Pass: Batch: 1.330435ms GPU, 0.61s total GPU, 0.61s total wall, 458x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.447545ms GPU, 10.469730ms CPU, 3.74s total GPU, 3.77s total wall, 358x 
Pass: Batch: 10.425161ms GPU, 3.73s total GPU, 3.73s total wall, 358x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.252417ms GPU, 81.274683ms CPU, 15.03s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.222475ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353420ms GPU, 1.377402ms CPU, 0.48s total GPU, 0.50s total wall, 354x 
Pass: Batch: 1.330476ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.446674ms GPU, 10.468715ms CPU, 4.18s total GPU, 4.21s total wall, 400x 
Pass: Batch: 10.424433ms GPU, 4.17s total GPU, 4.17s total wall, 400x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.247337ms GPU, 81.271231ms CPU, 15.03s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.223729ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353053ms GPU, 1.376442ms CPU, 0.52s total GPU, 0.55s total wall, 388x 
Pass: Batch: 1.330449ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.352994ms GPU, 1.376571ms CPU, 0.45s total GPU, 0.47s total wall, 330x 
Pass: Batch: 1.330446ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.407204ms GPU, 0.456387ms CPU, 0.14s total GPU, 0.18s total wall, 344x 
Pass: Batch: 0.388307ms GPU, 0.51s total GPU, 0.51s total wall, 1325x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.480217ms GPU, 1.530295ms CPU, 0.48s total GPU, 0.51s total wall, 324x 
Pass: Batch: 1.469265ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.286005ms GPU, 7.336189ms CPU, 3.72s total GPU, 3.77s total wall, 510x 
Pass: Batch: 7.290466ms GPU, 3.72s total GPU, 3.72s total wall, 510x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.408972ms GPU, 1.458160ms CPU, 0.45s total GPU, 0.48s total wall, 316x 
Pass: Batch: 1.387129ms GPU, 0.52s total GPU, 0.52s total wall, 377x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.240900ms GPU, 10.290718ms CPU, 3.38s total GPU, 3.41s total wall, 330x 
Pass: Batch: 10.200126ms GPU, 3.37s total GPU, 3.37s total wall, 330x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 80.851059ms GPU, 80.902206ms CPU, 15.04s total GPU, 15.06s total wall, 186x 
Pass: Batch: 80.783108ms GPU, 15.03s total GPU, 15.03s total wall, 186x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409605ms GPU, 1.458987ms CPU, 0.46s total GPU, 0.49s total wall, 326x 
Pass: Batch: 1.387278ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.242687ms GPU, 10.292285ms CPU, 5.65s total GPU, 5.71s total wall, 552x 
Pass: Batch: 10.200363ms GPU, 5.63s total GPU, 5.63s total wall, 552x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 80.846050ms GPU, 80.897229ms CPU, 15.04s total GPU, 15.06s total wall, 186x 
Pass: Batch: 80.771302ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409355ms GPU, 1.458669ms CPU, 0.50s total GPU, 0.54s total wall, 356x 
Pass: Batch: 1.387334ms GPU, 0.52s total GPU, 0.52s total wall, 375x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409165ms GPU, 1.458319ms CPU, 0.47s total GPU, 0.50s total wall, 332x 
Pass: Batch: 1.387190ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.433686ms GPU, 0.488575ms CPU, 0.20s total GPU, 0.25s total wall, 468x 
Pass: Batch: 0.422290ms GPU, 0.51s total GPU, 0.51s total wall, 1218x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.568194ms GPU, 1.624084ms CPU, 0.54s total GPU, 0.58s total wall, 346x 
Pass: Batch: 1.551342ms GPU, 0.54s total GPU, 0.54s total wall, 346x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.794957ms GPU, 7.850710ms CPU, 5.67s total GPU, 5.76s total wall, 728x 
Pass: Batch: 7.798316ms GPU, 5.68s total GPU, 5.68s total wall, 728x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.435479ms GPU, 0.490083ms CPU, 0.15s total GPU, 0.19s total wall, 342x 
Pass: Batch: 0.424129ms GPU, 0.52s total GPU, 0.52s total wall, 1223x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.568553ms GPU, 1.625057ms CPU, 0.52s total GPU, 0.56s total wall, 334x 
Pass: Batch: 1.552369ms GPU, 0.52s total GPU, 0.52s total wall, 338x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.803840ms GPU, 7.859724ms CPU, 2.86s total GPU, 2.90s total wall, 366x 
Pass: Batch: 7.806294ms GPU, 2.86s total GPU, 2.86s total wall, 366x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.434973ms GPU, 0.490765ms CPU, 0.19s total GPU, 0.24s total wall, 448x 
Pass: Batch: 0.424036ms GPU, 0.52s total GPU, 0.52s total wall, 1218x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.568567ms GPU, 1.624273ms CPU, 0.50s total GPU, 0.53s total wall, 316x 
Pass: Batch: 1.552205ms GPU, 0.52s total GPU, 0.52s total wall, 338x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.810430ms GPU, 7.865999ms CPU, 4.00s total GPU, 4.06s total wall, 512x 
Pass: Batch: 7.816152ms GPU, 4.00s total GPU, 4.00s total wall, 512x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441112ms GPU, 1.497636ms CPU, 0.65s total GPU, 0.70s total wall, 452x 
Pass: Batch: 1.415698ms GPU, 0.64s total GPU, 0.64s total wall, 452x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.440768ms GPU, 1.497971ms CPU, 0.01s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.415698ms GPU, 0.52s total GPU, 0.52s total wall, 369x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174636ms GPU, 0.201287ms CPU, 0.07s total GPU, 0.10s total wall, 374x 
Pass: Batch: 0.154688ms GPU, 1.49s total GPU, 1.49s total wall, 9636x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.744270ms GPU, 0.771938ms CPU, 0.45s total GPU, 0.51s total wall, 610x 
Pass: Batch: 0.736725ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.398840ms GPU, 4.426410ms CPU, 1.74s total GPU, 1.78s total wall, 396x 
Pass: Batch: 4.450314ms GPU, 1.76s total GPU, 1.76s total wall, 396x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.172491ms GPU, 0.198996ms CPU, 0.06s total GPU, 0.09s total wall, 366x 
Pass: Batch: 0.151816ms GPU, 1.48s total GPU, 1.48s total wall, 9765x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.714611ms GPU, 0.742092ms CPU, 0.24s total GPU, 0.27s total wall, 342x 
Pass: Batch: 0.707730ms GPU, 0.52s total GPU, 0.52s total wall, 737x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.973114ms GPU, 4.000615ms CPU, 1.50s total GPU, 1.54s total wall, 378x 
Pass: Batch: 3.975569ms GPU, 1.50s total GPU, 1.50s total wall, 378x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174355ms GPU, 0.200866ms CPU, 0.05s total GPU, 0.08s total wall, 314x 
Pass: Batch: 0.154544ms GPU, 0.50s total GPU, 0.50s total wall, 3245x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.739602ms GPU, 0.767242ms CPU, 0.30s total GPU, 0.33s total wall, 404x 
Pass: Batch: 0.731467ms GPU, 0.52s total GPU, 0.52s total wall, 708x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.249293ms GPU, 4.276879ms CPU, 1.70s total GPU, 1.74s total wall, 400x 
Pass: Batch: 4.288543ms GPU, 1.72s total GPU, 1.72s total wall, 400x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174397ms GPU, 0.201452ms CPU, 0.08s total GPU, 0.11s total wall, 432x 
Pass: Batch: 0.155284ms GPU, 0.50s total GPU, 0.50s total wall, 3220x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174338ms GPU, 0.202339ms CPU, 0.05s total GPU, 0.08s total wall, 314x 
Pass: Batch: 0.154849ms GPU, 0.50s total GPU, 0.50s total wall, 3260x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.242635ms GPU, 0.275088ms CPU, 0.08s total GPU, 0.11s total wall, 330x 
Pass: Batch: 0.221012ms GPU, 0.50s total GPU, 0.50s total wall, 2281x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.996869ms GPU, 1.030589ms CPU, 0.36s total GPU, 0.39s total wall, 360x 
Pass: Batch: 0.988129ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.532817ms GPU, 5.566194ms CPU, 3.55s total GPU, 3.61s total wall, 642x 
Pass: Batch: 5.576337ms GPU, 3.58s total GPU, 3.58s total wall, 642x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243619ms GPU, 0.276461ms CPU, 0.10s total GPU, 0.13s total wall, 392x 
Pass: Batch: 0.220983ms GPU, 0.50s total GPU, 0.50s total wall, 2263x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.999732ms GPU, 1.033568ms CPU, 0.37s total GPU, 0.40s total wall, 366x 
Pass: Batch: 0.990553ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.513423ms GPU, 5.546584ms CPU, 1.91s total GPU, 1.94s total wall, 346x 
Pass: Batch: 5.544993ms GPU, 1.92s total GPU, 1.92s total wall, 346x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243685ms GPU, 0.275865ms CPU, 0.08s total GPU, 0.11s total wall, 326x 
Pass: Batch: 0.221338ms GPU, 1.50s total GPU, 1.50s total wall, 6759x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.001724ms GPU, 1.035316ms CPU, 0.36s total GPU, 0.39s total wall, 358x 
Pass: Batch: 0.992416ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.564336ms GPU, 5.597634ms CPU, 2.79s total GPU, 2.84s total wall, 502x 
Pass: Batch: 5.611906ms GPU, 2.82s total GPU, 2.82s total wall, 502x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243903ms GPU, 0.276006ms CPU, 0.07s total GPU, 0.10s total wall, 304x 
Pass: Batch: 0.221399ms GPU, 0.50s total GPU, 0.50s total wall, 2277x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243863ms GPU, 0.276491ms CPU, 0.10s total GPU, 0.13s total wall, 410x 
Pass: Batch: 0.221440ms GPU, 0.50s total GPU, 0.50s total wall, 2264x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348300ms GPU, 0.380670ms CPU, 0.11s total GPU, 0.14s total wall, 320x 
Pass: Batch: 0.326849ms GPU, 0.51s total GPU, 0.51s total wall, 1569x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.457844ms GPU, 1.491314ms CPU, 0.57s total GPU, 0.61s total wall, 392x 
Pass: Batch: 1.450068ms GPU, 0.57s total GPU, 0.57s total wall, 392x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.367583ms GPU, 7.401417ms CPU, 2.40s total GPU, 2.43s total wall, 326x 
Pass: Batch: 7.371160ms GPU, 2.40s total GPU, 2.40s total wall, 326x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348669ms GPU, 0.381798ms CPU, 0.12s total GPU, 0.15s total wall, 336x 
Pass: Batch: 0.326932ms GPU, 0.51s total GPU, 0.51s total wall, 1556x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.460805ms GPU, 1.494060ms CPU, 0.58s total GPU, 0.62s total wall, 400x 
Pass: Batch: 1.452828ms GPU, 0.58s total GPU, 0.58s total wall, 400x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.381757ms GPU, 7.415451ms CPU, 2.88s total GPU, 2.92s total wall, 390x 
Pass: Batch: 7.385411ms GPU, 2.88s total GPU, 2.88s total wall, 390x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348645ms GPU, 0.380992ms CPU, 0.13s total GPU, 0.16s total wall, 370x 
Pass: Batch: 0.327755ms GPU, 0.51s total GPU, 0.51s total wall, 1564x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.462376ms GPU, 1.495460ms CPU, 0.48s total GPU, 0.51s total wall, 330x 
Pass: Batch: 1.454151ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.401403ms GPU, 7.434877ms CPU, 2.87s total GPU, 2.91s total wall, 388x 
Pass: Batch: 7.406370ms GPU, 2.87s total GPU, 2.87s total wall, 388x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348734ms GPU, 0.381583ms CPU, 0.12s total GPU, 0.15s total wall, 354x 
Pass: Batch: 0.327779ms GPU, 0.51s total GPU, 0.51s total wall, 1565x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348569ms GPU, 0.380742ms CPU, 0.13s total GPU, 0.16s total wall, 366x 
Pass: Batch: 0.327908ms GPU, 0.51s total GPU, 0.51s total wall, 1548x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202626ms GPU, 0.235463ms CPU, 0.08s total GPU, 0.12s total wall, 404x 
Pass: Batch: 0.189389ms GPU, 0.51s total GPU, 0.51s total wall, 2674x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.837878ms GPU, 0.872193ms CPU, 0.29s total GPU, 0.32s total wall, 342x 
Pass: Batch: 0.826616ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.890198ms GPU, 4.923634ms CPU, 2.09s total GPU, 2.13s total wall, 428x 
Pass: Batch: 4.942537ms GPU, 2.12s total GPU, 2.12s total wall, 428x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202875ms GPU, 0.235996ms CPU, 0.06s total GPU, 0.09s total wall, 310x 
Pass: Batch: 0.189770ms GPU, 0.51s total GPU, 0.51s total wall, 2682x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.838442ms GPU, 0.872227ms CPU, 0.29s total GPU, 0.32s total wall, 340x 
Pass: Batch: 0.827560ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.897832ms GPU, 4.931612ms CPU, 1.94s total GPU, 1.98s total wall, 396x 
Pass: Batch: 4.949496ms GPU, 1.96s total GPU, 1.96s total wall, 396x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202598ms GPU, 0.235537ms CPU, 0.06s total GPU, 0.09s total wall, 318x 
Pass: Batch: 0.189058ms GPU, 0.51s total GPU, 0.51s total wall, 2694x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.838708ms GPU, 0.872419ms CPU, 0.33s total GPU, 0.36s total wall, 390x 
Pass: Batch: 0.827623ms GPU, 0.52s total GPU, 0.52s total wall, 624x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.898949ms GPU, 4.932652ms CPU, 1.96s total GPU, 2.00s total wall, 400x 
Pass: Batch: 4.951234ms GPU, 1.98s total GPU, 1.98s total wall, 400x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202541ms GPU, 0.235379ms CPU, 0.07s total GPU, 0.10s total wall, 356x 
Pass: Batch: 0.189084ms GPU, 0.51s total GPU, 0.51s total wall, 2676x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202742ms GPU, 0.236300ms CPU, 0.06s total GPU, 0.09s total wall, 306x 
Pass: Batch: 0.189294ms GPU, 0.51s total GPU, 0.51s total wall, 2686x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270592ms GPU, 0.308536ms CPU, 0.13s total GPU, 0.17s total wall, 468x 
Pass: Batch: 0.257178ms GPU, 0.51s total GPU, 0.51s total wall, 1977x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.088745ms GPU, 1.128435ms CPU, 0.37s total GPU, 0.40s total wall, 336x 
Pass: Batch: 1.075716ms GPU, 0.52s total GPU, 0.52s total wall, 484x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.029842ms GPU, 6.068853ms CPU, 2.12s total GPU, 2.16s total wall, 352x 
Pass: Batch: 6.054729ms GPU, 2.13s total GPU, 2.13s total wall, 352x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270660ms GPU, 0.309332ms CPU, 0.09s total GPU, 0.12s total wall, 326x 
Pass: Batch: 0.257159ms GPU, 0.51s total GPU, 0.51s total wall, 1979x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.089350ms GPU, 1.128838ms CPU, 0.41s total GPU, 0.45s total wall, 376x 
Pass: Batch: 1.076360ms GPU, 0.52s total GPU, 0.52s total wall, 483x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.033063ms GPU, 6.072412ms CPU, 2.22s total GPU, 2.26s total wall, 368x 
Pass: Batch: 6.060079ms GPU, 2.23s total GPU, 2.23s total wall, 368x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270305ms GPU, 0.309054ms CPU, 0.10s total GPU, 0.13s total wall, 356x 
Pass: Batch: 0.257026ms GPU, 0.51s total GPU, 0.51s total wall, 1993x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.089507ms GPU, 1.129395ms CPU, 0.37s total GPU, 0.41s total wall, 342x 
Pass: Batch: 1.076317ms GPU, 0.52s total GPU, 0.52s total wall, 484x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.034525ms GPU, 6.074110ms CPU, 2.03s total GPU, 2.06s total wall, 336x 
Pass: Batch: 6.063698ms GPU, 2.04s total GPU, 2.04s total wall, 336x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271079ms GPU, 0.311156ms CPU, 0.09s total GPU, 0.12s total wall, 336x 
Pass: Batch: 0.257471ms GPU, 0.51s total GPU, 0.51s total wall, 1975x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271286ms GPU, 0.309438ms CPU, 0.08s total GPU, 0.11s total wall, 310x 
Pass: Batch: 0.257753ms GPU, 0.51s total GPU, 0.51s total wall, 1975x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376102ms GPU, 0.414498ms CPU, 0.13s total GPU, 0.16s total wall, 346x 
Pass: Batch: 0.361758ms GPU, 0.51s total GPU, 0.51s total wall, 1423x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.548324ms GPU, 1.587375ms CPU, 0.56s total GPU, 0.60s total wall, 364x 
Pass: Batch: 1.539092ms GPU, 0.56s total GPU, 0.56s total wall, 364x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.875598ms GPU, 7.914947ms CPU, 3.58s total GPU, 3.62s total wall, 454x 
Pass: Batch: 7.878492ms GPU, 3.58s total GPU, 3.58s total wall, 454x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376101ms GPU, 0.414951ms CPU, 0.17s total GPU, 0.21s total wall, 446x 
Pass: Batch: 0.361686ms GPU, 0.51s total GPU, 0.51s total wall, 1423x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.549049ms GPU, 1.588700ms CPU, 0.47s total GPU, 0.50s total wall, 304x 
Pass: Batch: 1.539307ms GPU, 0.52s total GPU, 0.52s total wall, 340x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.881308ms GPU, 7.920807ms CPU, 4.98s total GPU, 5.04s total wall, 632x 
Pass: Batch: 7.882444ms GPU, 4.98s total GPU, 4.98s total wall, 632x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.375870ms GPU, 0.413993ms CPU, 0.12s total GPU, 0.14s total wall, 306x 
Pass: Batch: 0.361551ms GPU, 0.52s total GPU, 0.52s total wall, 1428x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.549126ms GPU, 1.588281ms CPU, 0.60s total GPU, 0.64s total wall, 390x 
Pass: Batch: 1.539324ms GPU, 0.60s total GPU, 0.60s total wall, 390x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.880782ms GPU, 7.920482ms CPU, 3.44s total GPU, 3.48s total wall, 436x 
Pass: Batch: 7.883853ms GPU, 3.44s total GPU, 3.44s total wall, 436x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376209ms GPU, 0.414557ms CPU, 0.22s total GPU, 0.27s total wall, 574x 
Pass: Batch: 0.362037ms GPU, 0.52s total GPU, 0.52s total wall, 1430x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376029ms GPU, 0.415043ms CPU, 0.12s total GPU, 0.15s total wall, 320x 
Pass: Batch: 0.361914ms GPU, 0.52s total GPU, 0.52s total wall, 1424x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.285680ms GPU, 1.301234ms CPU, 0.39s total GPU, 0.41s total wall, 300x 
Pass: Batch: 1.284196ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.135938ms GPU, 9.151664ms CPU, 2.76s total GPU, 2.78s total wall, 302x 
Pass: Batch: 9.135348ms GPU, 2.76s total GPU, 2.76s total wall, 302x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.806635ms GPU, 70.822951ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.804552ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.279495ms GPU, 1.297819ms CPU, 0.39s total GPU, 0.41s total wall, 304x 
Pass: Batch: 1.277839ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.135320ms GPU, 9.151428ms CPU, 2.92s total GPU, 2.94s total wall, 320x 
Pass: Batch: 9.135254ms GPU, 2.92s total GPU, 2.92s total wall, 320x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.805688ms GPU, 70.821641ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.807951ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.279376ms GPU, 1.294822ms CPU, 0.39s total GPU, 0.41s total wall, 308x 
Pass: Batch: 1.277862ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.090144ms GPU, 9.106671ms CPU, 3.31s total GPU, 3.33s total wall, 364x 
Pass: Batch: 9.088930ms GPU, 3.31s total GPU, 3.31s total wall, 364x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 70.446109ms GPU, 70.462145ms CPU, 15.01s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.444971ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.279639ms GPU, 1.295040ms CPU, 0.39s total GPU, 0.41s total wall, 302x 
Pass: Batch: 1.277984ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.279724ms GPU, 1.295165ms CPU, 0.39s total GPU, 0.41s total wall, 304x 
Pass: Batch: 1.277955ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.616576ms GPU, 1.637036ms CPU, 0.52s total GPU, 0.55s total wall, 324x 
Pass: Batch: 1.614039ms GPU, 0.52s total GPU, 0.52s total wall, 325x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.720686ms GPU, 11.741535ms CPU, 4.29s total GPU, 4.31s total wall, 366x 
Pass: Batch: 11.731681ms GPU, 4.29s total GPU, 4.29s total wall, 366x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 91.894907ms GPU, 91.915921ms CPU, 15.07s total GPU, 15.08s total wall, 164x 
Warn: Current measurement timed out (15.03s) before accumulating min_samples (163 < 164)
Pass: Batch: 92.190114ms GPU, 15.03s total GPU, 15.03s total wall, 163x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.637070ms GPU, 1.657430ms CPU, 0.96s total GPU, 1.00s total wall, 588x 
Pass: Batch: 1.631800ms GPU, 0.96s total GPU, 0.96s total wall, 588x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.804773ms GPU, 11.825397ms CPU, 3.75s total GPU, 3.77s total wall, 318x 
Pass: Batch: 11.807568ms GPU, 3.75s total GPU, 3.75s total wall, 318x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 92.523674ms GPU, 92.544756ms CPU, 15.08s total GPU, 15.09s total wall, 163x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (162 < 163)
Pass: Batch: 92.837990ms GPU, 15.04s total GPU, 15.04s total wall, 162x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.640636ms GPU, 1.660767ms CPU, 0.84s total GPU, 0.88s total wall, 514x 
Pass: Batch: 1.635128ms GPU, 0.84s total GPU, 0.84s total wall, 514x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.822336ms GPU, 11.843039ms CPU, 3.76s total GPU, 3.78s total wall, 318x 
Pass: Batch: 11.817470ms GPU, 3.76s total GPU, 3.76s total wall, 318x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 92.745079ms GPU, 92.766433ms CPU, 15.02s total GPU, 15.03s total wall, 162x 
Pass: Batch: 92.897017ms GPU, 15.05s total GPU, 15.05s total wall, 162x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.491826ms GPU, 8.512109ms CPU, 3.35s total GPU, 3.37s total wall, 394x 
Pass: Batch: 8.477824ms GPU, 3.34s total GPU, 3.34s total wall, 394x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 9.309537ms GPU, 9.330158ms CPU, 3.20s total GPU, 3.23s total wall, 344x 
Pass: Batch: 9.298106ms GPU, 3.20s total GPU, 3.20s total wall, 344x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.898791ms GPU, 0.922964ms CPU, 0.51s total GPU, 0.56s total wall, 572x 
Pass: Batch: 0.920831ms GPU, 0.53s total GPU, 0.53s total wall, 572x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.817777ms GPU, 6.841700ms CPU, 2.67s total GPU, 2.70s total wall, 392x 
Pass: Batch: 6.849193ms GPU, 2.68s total GPU, 2.68s total wall, 392x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 54.482778ms GPU, 54.507781ms CPU, 14.98s total GPU, 15.00s total wall, 275x 
Pass: Batch: 54.586763ms GPU, 15.01s total GPU, 15.01s total wall, 275x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.898867ms GPU, 0.922635ms CPU, 0.45s total GPU, 0.48s total wall, 496x 
Pass: Batch: 0.922678ms GPU, 0.52s total GPU, 0.52s total wall, 560x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.833680ms GPU, 6.857985ms CPU, 2.71s total GPU, 2.73s total wall, 396x 
Pass: Batch: 6.864610ms GPU, 2.72s total GPU, 2.72s total wall, 396x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 54.603998ms GPU, 54.628331ms CPU, 15.02s total GPU, 15.03s total wall, 275x 
Pass: Batch: 54.677974ms GPU, 15.04s total GPU, 15.04s total wall, 275x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.898274ms GPU, 0.922027ms CPU, 0.46s total GPU, 0.50s total wall, 514x 
Pass: Batch: 0.922435ms GPU, 0.51s total GPU, 0.51s total wall, 556x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.831070ms GPU, 6.855009ms CPU, 2.80s total GPU, 2.83s total wall, 410x 
Pass: Batch: 6.865717ms GPU, 2.81s total GPU, 2.82s total wall, 410x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 54.575791ms GPU, 54.600234ms CPU, 15.01s total GPU, 15.03s total wall, 275x 
Pass: Batch: 54.678876ms GPU, 15.04s total GPU, 15.04s total wall, 275x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.035498ms GPU, 4.059038ms CPU, 1.41s total GPU, 1.44s total wall, 350x 
Pass: Batch: 4.019222ms GPU, 1.41s total GPU, 1.41s total wall, 350x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.421064ms GPU, 4.444999ms CPU, 1.39s total GPU, 1.41s total wall, 314x 
Pass: Batch: 4.406701ms GPU, 1.38s total GPU, 1.38s total wall, 314x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.251463ms GPU, 0.262429ms CPU, 0.17s total GPU, 0.22s total wall, 660x 
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.028524ms GPU, 1.039360ms CPU, 0.80s total GPU, 0.85s total wall, 780x 
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 6.153190ms GPU, 6.164289ms CPU, 5.60s total GPU, 5.65s total wall, 910x 
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.251429ms GPU, 0.262223ms CPU, 0.14s total GPU, 0.18s total wall, 538x 
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.030469ms GPU, 1.041355ms CPU, 0.86s total GPU, 0.91s total wall, 838x 
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 6.165450ms GPU, 6.176446ms CPU, 5.66s total GPU, 5.71s total wall, 918x 
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.259546ms GPU, 0.269898ms CPU, 0.15s total GPU, 0.20s total wall, 586x 
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.034592ms GPU, 1.044856ms CPU, 0.90s total GPU, 0.95s total wall, 870x 
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 6.144597ms GPU, 6.155562ms CPU, 5.68s total GPU, 5.73s total wall, 924x 
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 32.037803ms GPU, 32.048077ms CPU, 14.99s total GPU, 15.02s total wall, 468x 
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.324098ms GPU, 33.334422ms CPU, 15.00s total GPU, 15.02s total wall, 450x 
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.272414ms GPU, 0.283906ms CPU, 0.23s total GPU, 0.30s total wall, 840x 
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.070857ms GPU, 1.082252ms CPU, 1.13s total GPU, 1.19s total wall, 1058x 
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 6.363148ms GPU, 6.374492ms CPU, 6.24s total GPU, 6.29s total wall, 980x 
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.268001ms GPU, 0.279269ms CPU, 0.16s total GPU, 0.21s total wall, 596x 
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.071192ms GPU, 1.082442ms CPU, 1.04s total GPU, 1.09s total wall, 968x 
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 6.385507ms GPU, 6.396854ms CPU, 7.41s total GPU, 7.47s total wall, 1160x 
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.274024ms GPU, 0.285449ms CPU, 0.20s total GPU, 0.25s total wall, 720x 
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.068736ms GPU, 1.080141ms CPU, 1.05s total GPU, 1.11s total wall, 984x 
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 6.358928ms GPU, 6.369106ms CPU, 8.19s total GPU, 8.26s total wall, 1288x 
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.653264ms GPU, 37.662586ms CPU, 14.99s total GPU, 15.01s total wall, 398x 
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 39.076344ms GPU, 39.085722ms CPU, 15.01s total GPU, 15.03s total wall, 384x 
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.414605ms GPU, 10.429851ms CPU, 3.29s total GPU, 3.31s total wall, 316x 
Pass: Batch: 10.411209ms GPU, 3.29s total GPU, 3.29s total wall, 316x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.361357ms GPU, 10.376516ms CPU, 4.17s total GPU, 4.19s total wall, 402x 
Pass: Batch: 10.357376ms GPU, 4.16s total GPU, 4.16s total wall, 402x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.360995ms GPU, 10.376295ms CPU, 3.13s total GPU, 3.15s total wall, 302x 
Pass: Batch: 10.357679ms GPU, 3.13s total GPU, 3.13s total wall, 302x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.360945ms GPU, 10.376302ms CPU, 5.35s total GPU, 5.38s total wall, 516x 
Pass: Batch: 10.357585ms GPU, 5.34s total GPU, 5.34s total wall, 516x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.361602ms GPU, 10.376913ms CPU, 3.83s total GPU, 3.86s total wall, 370x 
Pass: Batch: 10.357596ms GPU, 3.83s total GPU, 3.83s total wall, 370x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.361357ms GPU, 10.376708ms CPU, 4.29s total GPU, 4.32s total wall, 414x 
Pass: Batch: 10.357775ms GPU, 4.29s total GPU, 4.29s total wall, 414x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 41.389325ms GPU, 41.404838ms CPU, 14.98s total GPU, 15.00s total wall, 362x 
Pass: Batch: 41.386116ms GPU, 14.98s total GPU, 14.98s total wall, 362x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.483284ms GPU, 1.532140ms CPU, 0.47s total GPU, 0.50s total wall, 316x 
Pass: Batch: 1.469457ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.484233ms GPU, 1.533134ms CPU, 0.57s total GPU, 0.61s total wall, 386x 
Pass: Batch: 1.469761ms GPU, 0.57s total GPU, 0.57s total wall, 386x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.484238ms GPU, 1.533275ms CPU, 0.57s total GPU, 0.61s total wall, 386x 
Pass: Batch: 1.470422ms GPU, 0.57s total GPU, 0.57s total wall, 386x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.486157ms GPU, 1.535507ms CPU, 0.45s total GPU, 0.48s total wall, 302x 
Pass: Batch: 1.472189ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.112779ms GPU, 1.161452ms CPU, 0.35s total GPU, 0.38s total wall, 312x 
Pass: Batch: 1.101466ms GPU, 0.52s total GPU, 0.52s total wall, 475x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.094656ms GPU, 1.143754ms CPU, 0.35s total GPU, 0.38s total wall, 320x 
Pass: Batch: 1.084869ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.410519ms GPU, 5.459753ms CPU, 3.54s total GPU, 3.61s total wall, 654x 
Pass: Batch: 5.396169ms GPU, 3.53s total GPU, 3.53s total wall, 654x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746259ms GPU, 0.773184ms CPU, 0.29s total GPU, 0.33s total wall, 392x 
Pass: Batch: 0.737415ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746236ms GPU, 0.774081ms CPU, 0.27s total GPU, 0.30s total wall, 362x 
Pass: Batch: 0.738298ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746327ms GPU, 0.774601ms CPU, 0.28s total GPU, 0.31s total wall, 372x 
Pass: Batch: 0.738314ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747331ms GPU, 0.775441ms CPU, 0.60s total GPU, 0.67s total wall, 804x 
Pass: Batch: 0.739477ms GPU, 0.59s total GPU, 0.59s total wall, 804x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747385ms GPU, 0.775618ms CPU, 0.27s total GPU, 0.30s total wall, 356x 
Pass: Batch: 0.738907ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.734040ms GPU, 0.762069ms CPU, 0.41s total GPU, 0.45s total wall, 554x 
Pass: Batch: 0.725369ms GPU, 0.52s total GPU, 0.52s total wall, 714x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.774831ms GPU, 2.802104ms CPU, 0.88s total GPU, 0.90s total wall, 316x 
Pass: Batch: 2.764709ms GPU, 0.87s total GPU, 0.87s total wall, 316x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.997694ms GPU, 1.031916ms CPU, 0.35s total GPU, 0.38s total wall, 348x 
Pass: Batch: 0.988637ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.997450ms GPU, 1.031788ms CPU, 0.34s total GPU, 0.37s total wall, 344x 
Pass: Batch: 0.988563ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.997326ms GPU, 1.031761ms CPU, 0.37s total GPU, 0.40s total wall, 370x 
Pass: Batch: 0.988628ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.000279ms GPU, 1.034392ms CPU, 0.33s total GPU, 0.36s total wall, 332x 
Pass: Batch: 0.991406ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.000710ms GPU, 1.034911ms CPU, 0.33s total GPU, 0.36s total wall, 328x 
Pass: Batch: 0.992090ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.989470ms GPU, 1.023716ms CPU, 0.33s total GPU, 0.36s total wall, 334x 
Pass: Batch: 0.980823ms GPU, 0.52s total GPU, 0.52s total wall, 532x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.721779ms GPU, 3.755523ms CPU, 1.64s total GPU, 1.68s total wall, 440x 
Pass: Batch: 3.711718ms GPU, 1.63s total GPU, 1.63s total wall, 440x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.767057ms GPU, 11.787859ms CPU, 4.28s total GPU, 4.31s total wall, 364x 
Pass: Batch: 11.783459ms GPU, 4.29s total GPU, 4.29s total wall, 364x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.810924ms GPU, 11.831964ms CPU, 4.18s total GPU, 4.20s total wall, 354x 
Pass: Batch: 11.816058ms GPU, 4.18s total GPU, 4.18s total wall, 354x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 11.957127ms GPU, 11.978079ms CPU, 4.18s total GPU, 4.21s total wall, 350x 
Pass: Batch: 11.961123ms GPU, 4.19s total GPU, 4.19s total wall, 350x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.656450ms GPU, 18.677445ms CPU, 12.72s total GPU, 12.77s total wall, 682x 
Pass: Batch: 18.663518ms GPU, 12.73s total GPU, 12.73s total wall, 682x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 40.642464ms GPU, 40.663710ms CPU, 15.00s total GPU, 15.02s total wall, 369x 
Pass: Batch: 40.634441ms GPU, 14.99s total GPU, 14.99s total wall, 369x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 51.513328ms GPU, 51.534599ms CPU, 14.99s total GPU, 15.01s total wall, 291x 
Pass: Batch: 51.506372ms GPU, 14.99s total GPU, 14.99s total wall, 291x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 47.873975ms GPU, 47.895304ms CPU, 14.98s total GPU, 15.00s total wall, 313x 
Pass: Batch: 47.905051ms GPU, 14.99s total GPU, 14.99s total wall, 313x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.836711ms GPU, 6.860888ms CPU, 2.65s total GPU, 2.68s total wall, 388x 
Pass: Batch: 6.866853ms GPU, 2.66s total GPU, 2.66s total wall, 388x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.920871ms GPU, 6.944959ms CPU, 2.53s total GPU, 2.56s total wall, 366x 
Pass: Batch: 6.951523ms GPU, 2.54s total GPU, 2.54s total wall, 366x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 7.164315ms GPU, 7.188412ms CPU, 2.41s total GPU, 2.43s total wall, 336x 
Pass: Batch: 7.202168ms GPU, 2.42s total GPU, 2.42s total wall, 336x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 8.187881ms GPU, 8.211984ms CPU, 2.73s total GPU, 2.76s total wall, 334x 
Pass: Batch: 8.179983ms GPU, 2.73s total GPU, 2.73s total wall, 334x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 11.906700ms GPU, 11.930900ms CPU, 4.69s total GPU, 4.72s total wall, 394x 
Pass: Batch: 11.932205ms GPU, 4.70s total GPU, 4.70s total wall, 394x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 12.705685ms GPU, 12.729670ms CPU, 4.22s total GPU, 4.24s total wall, 332x 
Pass: Batch: 12.702693ms GPU, 4.22s total GPU, 4.22s total wall, 332x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 27.757469ms GPU, 27.782004ms CPU, 14.99s total GPU, 15.02s total wall, 540x 
Pass: Batch: 27.780436ms GPU, 15.00s total GPU, 15.00s total wall, 540x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.327789ms GPU, 1.338893ms CPU, 1.34s total GPU, 1.39s total wall, 1008x 
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.759361ms GPU, 3.770533ms CPU, 3.86s total GPU, 3.91s total wall, 1026x 
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 11.719153ms GPU, 11.730433ms CPU, 14.93s total GPU, 15.00s total wall, 1274x 
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.624568ms GPU, 1.635612ms CPU, 1.50s total GPU, 1.55s total wall, 922x 
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.810933ms GPU, 2.822035ms CPU, 2.90s total GPU, 2.95s total wall, 1030x 
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.208697ms GPU, 5.220153ms CPU, 6.42s total GPU, 6.49s total wall, 1232x 
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.945552ms GPU, 3.957189ms CPU, 4.72s total GPU, 4.78s total wall, 1196x 
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    440x |   1.326 ms | 0.10% |   1.308 ms | 0.06% |   1.641T |    440x |   1.304 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    340x |  10.304 ms | 0.02% |  10.287 ms | 0.01% |   1.670T |    340x |  10.283 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    187x |  80.496 ms | 0.01% |  80.478 ms | 0.01% |   1.708T |    187x |  80.472 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    302x |   1.326 ms | 0.20% |   1.309 ms | 0.17% |   1.641T |    399x |   1.303 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    312x |  10.304 ms | 0.10% |  10.287 ms | 0.09% |   1.670T |    312x |  10.280 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    187x |  80.567 ms | 0.17% |  80.548 ms | 0.17% |   1.706T |    187x |  80.452 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    316x |   1.331 ms | 0.14% |   1.313 ms | 0.10% |   1.636T |    399x |   1.308 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    336x |  10.337 ms | 0.02% |  10.320 ms | 0.01% |   1.665T |    336x |  10.315 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  80.768 ms | 0.01% |  80.750 ms | 0.01% |   1.702T |    186x |  80.746 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    520x |   1.330 ms | 0.13% |   1.312 ms | 0.09% |   1.636T |    520x |   1.308 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    416x |   1.330 ms | 0.13% |   1.312 ms | 0.10% |   1.636T |    416x |   1.308 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    394x |   1.377 ms | 0.16% |   1.353 ms | 0.10% |   1.587T |    394x |   1.331 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    364x |  10.465 ms | 0.03% |  10.443 ms | 0.03% |   1.645T |    364x |  10.426 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.289 ms | 0.01% |  81.267 ms | 0.01% |   1.691T |    185x |  81.230 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    458x |   1.377 ms | 0.15% |   1.353 ms | 0.10% |   1.587T |    458x |   1.330 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    358x |  10.470 ms | 0.03% |  10.448 ms | 0.03% |   1.644T |    358x |  10.425 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    185x |  81.275 ms | 0.01% |  81.252 ms | 0.01% |   1.692T |    185x |  81.222 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    354x |   1.377 ms | 0.17% |   1.353 ms | 0.12% |   1.587T |    393x |   1.330 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    400x |  10.469 ms | 0.03% |  10.447 ms | 0.03% |   1.645T |    400x |  10.424 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.271 ms | 0.02% |  81.247 ms | 0.01% |   1.692T |    185x |  81.224 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    388x |   1.376 ms | 0.11% |   1.353 ms | 0.10% |   1.587T |    394x |   1.330 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    330x |   1.377 ms | 0.12% |   1.353 ms | 0.10% |   1.587T |    394x |   1.330 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    344x | 456.387 us | 0.63% | 407.204 us | 0.35% |   5.274T |   1325x | 388.307 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    324x |   1.530 ms | 0.22% |   1.480 ms | 0.14% |  11.606T |    356x |   1.469 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    510x |   7.336 ms | 0.10% |   7.286 ms | 0.10% |  18.863T |    510x |   7.290 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             8095941 |     6.22e-16 |    9.63e-01 |   2147483648 |    316x |   1.458 ms | 0.21% |   1.409 ms | 0.15% |   1.524T |    377x |   1.387 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5359117 |     1.34e-15 |    2.51e+00 |  17179869184 |    330x |  10.291 ms | 0.03% |  10.241 ms | 0.02% |   1.678T |    330x |  10.200 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.08e-15 |    2.67e+00 | 137438953472 |    186x |  80.902 ms | 0.01% |  80.851 ms | 0.01% |   1.700T |    186x |  80.783 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           201202399 |     6.22e-16 |    9.21e-01 |   2147483648 |    326x |   1.459 ms | 0.19% |   1.410 ms | 0.11% |   1.523T |    376x |   1.387 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            60174102 |     1.34e-15 |    2.34e+00 |  17179869184 |    552x |  10.292 ms | 0.03% |  10.243 ms | 0.02% |   1.677T |    552x |  10.200 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.08e-15 |    2.61e+00 | 137438953472 |    186x |  80.897 ms | 0.01% |  80.846 ms | 0.01% |   1.700T |    186x |  80.771 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    356x |   1.459 ms | 0.19% |   1.409 ms | 0.11% |   1.524T |    375x |   1.387 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    332x |   1.458 ms | 0.16% |   1.409 ms | 0.11% |   1.524T |    376x |   1.387 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    468x | 488.575 us | 0.50% | 433.686 us | 0.32% |   4.952T |   1218x | 422.290 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    346x |   1.624 ms | 0.21% |   1.568 ms | 0.15% |  10.955T |    346x |   1.551 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    728x |   7.851 ms | 0.08% |   7.795 ms | 0.07% |  17.632T |    728x |   7.798 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    342x | 490.083 us | 0.48% | 435.479 us | 0.31% |   4.931T |   1223x | 424.129 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    334x |   1.625 ms | 0.20% |   1.569 ms | 0.13% |  10.953T |    338x |   1.552 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    366x |   7.860 ms | 0.08% |   7.804 ms | 0.08% |  17.612T |    366x |   7.806 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    448x | 490.765 us | 0.60% | 434.973 us | 0.26% |   4.937T |   1218x | 424.036 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    316x |   1.624 ms | 0.19% |   1.569 ms | 0.13% |  10.953T |    338x |   1.552 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    512x |   7.866 ms | 0.11% |   7.810 ms | 0.11% |  17.597T |    512x |   7.816 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    452x |   1.498 ms | 0.28% |   1.441 ms | 0.06% |   1.490T |    452x |   1.416 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |     10x |   1.498 ms | 0.08% |   1.441 ms | 0.00% |   1.491T |    369x |   1.416 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    374x | 201.287 us | 0.72% | 174.636 us | 0.42% |  12.297T |   9636x | 154.688 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    610x | 771.938 us | 0.28% | 744.270 us | 0.23% |  23.083T |    703x | 736.725 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    396x |   4.426 ms | 1.00% |   4.399 ms | 1.01% |  31.244T |    396x |   4.450 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    366x | 198.996 us | 0.95% | 172.491 us | 0.44% |  12.450T |   9765x | 151.816 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    342x | 742.092 us | 0.23% | 714.611 us | 0.18% |  24.041T |    737x | 707.730 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    378x |   4.001 ms | 0.18% |   3.973 ms | 0.18% |  34.592T |    378x |   3.976 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    314x | 200.866 us | 0.67% | 174.355 us | 0.45% |  12.317T |   3245x | 154.544 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    404x | 767.242 us | 0.27% | 739.602 us | 0.23% |  23.229T |    708x | 731.467 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    400x |   4.277 ms | 0.51% |   4.249 ms | 0.52% |  32.344T |    400x |   4.289 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    432x | 201.452 us | 3.51% | 174.397 us | 0.37% |  12.314T |   3220x | 155.284 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    314x | 202.339 us | 0.65% | 174.338 us | 0.31% |  12.318T |   3260x | 154.849 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    330x | 275.088 us | 0.57% | 242.635 us | 0.33% |   8.851T |   2281x | 221.012 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    360x |   1.031 ms | 0.30% | 996.869 us | 0.20% |  17.234T |    526x | 988.129 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    642x |   5.566 ms | 0.29% |   5.533 ms | 0.29% |  24.841T |    642x |   5.576 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    392x | 276.461 us | 0.61% | 243.619 us | 0.36% |   8.815T |   2263x | 220.983 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    366x |   1.034 ms | 0.24% | 999.732 us | 0.21% |  17.184T |    525x | 990.553 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    346x |   5.547 ms | 0.16% |   5.513 ms | 0.16% |  24.928T |    346x |   5.545 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    326x | 275.865 us | 0.57% | 243.685 us | 0.36% |   8.813T |   6759x | 221.338 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    358x |   1.035 ms | 0.23% |   1.002 ms | 0.20% |  17.150T |    520x | 992.416 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    502x |   5.598 ms | 0.36% |   5.564 ms | 0.36% |  24.700T |    502x |   5.612 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    304x | 276.006 us | 0.59% | 243.903 us | 0.37% |   8.805T |   2277x | 221.399 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    410x | 276.491 us | 0.57% | 243.863 us | 0.33% |   8.806T |   2264x | 221.440 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    320x | 380.670 us | 0.43% | 348.300 us | 0.24% |   6.166T |   1569x | 326.849 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    392x |   1.491 ms | 0.18% |   1.458 ms | 0.15% |  11.784T |    392x |   1.450 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    326x |   7.401 ms | 0.21% |   7.368 ms | 0.12% |  18.655T |    326x |   7.371 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    336x | 381.798 us | 0.49% | 348.669 us | 0.22% |   6.159T |   1556x | 326.932 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    400x |   1.494 ms | 0.20% |   1.461 ms | 0.17% |  11.761T |    400x |   1.453 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    390x |   7.415 ms | 0.13% |   7.382 ms | 0.12% |  18.619T |    390x |   7.385 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    370x | 380.992 us | 0.37% | 348.645 us | 0.25% |   6.160T |   1564x | 327.755 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    330x |   1.495 ms | 0.19% |   1.462 ms | 0.17% |  11.748T |    359x |   1.454 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    388x |   7.435 ms | 0.12% |   7.401 ms | 0.12% |  18.569T |    388x |   7.406 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    354x | 381.583 us | 0.40% | 348.734 us | 0.21% |   6.158T |   1565x | 327.779 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    366x | 380.742 us | 0.40% | 348.569 us | 0.28% |   6.161T |   1548x | 327.908 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    404x | 235.463 us | 0.65% | 202.626 us | 0.50% |  10.598T |   2674x | 189.389 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    342x | 872.193 us | 0.25% | 837.878 us | 0.24% |  20.504T |    627x | 826.616 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    428x |   4.924 ms | 0.74% |   4.890 ms | 0.74% |  28.105T |    428x |   4.943 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    310x | 235.996 us | 0.74% | 202.875 us | 0.50% |  10.585T |   2682x | 189.770 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    340x | 872.227 us | 0.26% | 838.442 us | 0.24% |  20.490T |    627x | 827.560 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    396x |   4.932 ms | 0.78% |   4.898 ms | 0.77% |  28.061T |    396x |   4.949 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    318x | 235.537 us | 0.71% | 202.598 us | 0.50% |  10.600T |   2694x | 189.058 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    390x | 872.419 us | 0.24% | 838.708 us | 0.20% |  20.484T |    624x | 827.623 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    400x |   4.933 ms | 0.75% |   4.899 ms | 0.75% |  28.055T |    400x |   4.951 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    356x | 235.379 us | 0.68% | 202.541 us | 0.47% |  10.603T |   2676x | 189.084 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    306x | 236.300 us | 6.24% | 202.742 us | 0.50% |  10.592T |   2686x | 189.294 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    468x | 308.536 us | 0.64% | 270.592 us | 0.34% |   7.936T |   1977x | 257.178 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    336x |   1.128 ms | 0.22% |   1.089 ms | 0.17% |  15.780T |    484x |   1.076 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    352x |   6.069 ms | 0.17% |   6.030 ms | 0.17% |  22.793T |    352x |   6.055 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    326x | 309.332 us | 0.61% | 270.660 us | 0.35% |   7.934T |   1979x | 257.159 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    376x |   1.129 ms | 0.20% |   1.089 ms | 0.18% |  15.771T |    483x |   1.076 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    368x |   6.072 ms | 0.15% |   6.033 ms | 0.14% |  22.781T |    368x |   6.060 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    356x | 309.054 us | 2.06% | 270.305 us | 0.35% |   7.945T |   1993x | 257.026 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    342x |   1.129 ms | 0.93% |   1.090 ms | 0.16% |  15.768T |    484x |   1.076 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    336x |   6.074 ms | 0.17% |   6.035 ms | 0.17% |  22.775T |    336x |   6.064 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    336x | 311.156 us | 0.60% | 271.079 us | 0.31% |   7.922T |   1975x | 257.471 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    310x | 309.438 us | 0.53% | 271.286 us | 0.30% |   7.916T |   1975x | 257.753 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    346x | 414.498 us | 0.37% | 376.102 us | 0.20% |   5.710T |   1423x | 361.758 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    364x |   1.587 ms | 0.16% |   1.548 ms | 0.14% |  11.096T |    364x |   1.539 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    454x |   7.915 ms | 0.13% |   7.876 ms | 0.13% |  17.451T |    454x |   7.878 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    446x | 414.951 us | 0.40% | 376.101 us | 0.21% |   5.710T |   1423x | 361.686 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    304x |   1.589 ms | 0.17% |   1.549 ms | 0.13% |  11.091T |    340x |   1.539 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    632x |   7.921 ms | 0.14% |   7.881 ms | 0.13% |  17.439T |    632x |   7.882 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    306x | 413.993 us | 0.40% | 375.870 us | 0.21% |   5.713T |   1428x | 361.551 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    390x |   1.588 ms | 0.16% |   1.549 ms | 0.13% |  11.090T |    390x |   1.539 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    436x |   7.920 ms | 0.13% |   7.881 ms | 0.13% |  17.440T |    436x |   7.884 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    574x | 414.557 us | 0.40% | 376.209 us | 0.21% |   5.708T |   1430x | 362.037 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    320x | 415.043 us | 0.41% | 376.029 us | 0.20% |   5.711T |   1424x | 361.914 us |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    300x |   1.301 ms | 0.11% |   1.286 ms | 0.09% |   1.670T |    408x |   1.284 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    302x |   9.152 ms | 0.06% |   9.136 ms | 0.06% |   1.880T |    302x |   9.135 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    212x |  70.823 ms | 0.01% |  70.807 ms | 0.01% |   1.941T |    212x |  70.805 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    304x |   1.298 ms | 3.28% |   1.279 ms | 0.12% |   1.678T |    409x |   1.278 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    320x |   9.151 ms | 0.10% |   9.135 ms | 0.10% |   1.881T |    320x |   9.135 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    212x |  70.822 ms | 0.06% |  70.806 ms | 0.06% |   1.941T |    212x |  70.808 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    308x |   1.295 ms | 0.10% |   1.279 ms | 0.09% |   1.679T |    410x |   1.278 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    364x |   9.107 ms | 0.15% |   9.090 ms | 0.02% |   1.890T |    364x |   9.089 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.462 ms | 0.01% |  70.446 ms | 0.01% |   1.951T |    213x |  70.445 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    302x |   1.295 ms | 0.10% |   1.280 ms | 0.09% |   1.678T |    410x |   1.278 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    304x |   1.295 ms | 0.09% |   1.280 ms | 0.08% |   1.678T |    410x |   1.278 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    324x |   1.637 ms | 0.42% |   1.617 ms | 0.42% |   1.328T |    325x |   1.614 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    366x |  11.742 ms | 0.81% |  11.721 ms | 0.82% |   1.466T |    366x |  11.732 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    164x |  91.916 ms | 0.34% |  91.895 ms | 0.34% |   1.496T |    163x |  92.190 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    588x |   1.657 ms | 0.42% |   1.637 ms | 0.43% |   1.312T |    588x |   1.632 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    318x |  11.825 ms | 0.84% |  11.805 ms | 0.84% |   1.455T |    318x |  11.808 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    163x |  92.545 ms | 0.39% |  92.524 ms | 0.39% |   1.485T |    162x |  92.838 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    514x |   1.661 ms | 0.51% |   1.641 ms | 0.51% |   1.309T |    514x |   1.635 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    318x |  11.843 ms | 0.78% |  11.822 ms | 0.79% |   1.453T |    318x |  11.817 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    162x |  92.766 ms | 0.40% |  92.745 ms | 0.40% |   1.482T |    162x |  92.897 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    394x |   8.512 ms | 0.17% |   8.492 ms | 0.17% | 252.888G |    394x |   8.478 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    344x |   9.330 ms | 0.22% |   9.310 ms | 0.21% | 230.676G |    344x |   9.298 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    572x | 922.964 us | 1.30% | 898.791 us | 1.37% |   2.389T |    572x | 920.831 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    392x |   6.842 ms | 1.63% |   6.818 ms | 1.64% |   2.520T |    392x |   6.849 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    275x |  54.508 ms | 0.80% |  54.483 ms | 0.80% |   2.523T |    275x |  54.587 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    496x | 922.635 us | 1.39% | 898.867 us | 1.41% |   2.389T |    560x | 922.678 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    396x |   6.858 ms | 1.59% |   6.834 ms | 1.60% |   2.514T |    396x |   6.865 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    275x |  54.628 ms | 0.80% |  54.604 ms | 0.80% |   2.517T |    275x |  54.678 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    514x | 922.027 us | 1.40% | 898.274 us | 1.44% |   2.391T |    556x | 922.435 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    410x |   6.855 ms | 1.59% |   6.831 ms | 1.60% |   2.515T |    410x |   6.866 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    275x |  54.600 ms | 0.80% |  54.576 ms | 0.80% |   2.518T |    275x |  54.679 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    350x |   4.059 ms | 0.28% |   4.035 ms | 0.29% | 532.148G |    350x |   4.019 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    314x |   4.445 ms | 0.25% |   4.421 ms | 0.25% | 485.739G |    314x |   4.407 ms |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    660x | 262.429 us | 0.78% | 251.463 us | 0.76% |   8.540T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    780x |   1.039 ms | 1.46% |   1.029 ms | 1.46% |  16.703T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    910x |   6.164 ms | 1.44% |   6.153 ms | 1.44% |  22.336T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    538x | 262.223 us | 0.79% | 251.429 us | 0.73% |   8.541T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    838x |   1.041 ms | 1.43% |   1.030 ms | 1.44% |  16.672T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    918x |   6.176 ms | 1.42% |   6.165 ms | 1.42% |  22.292T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    586x | 269.898 us | 0.82% | 259.546 us | 0.85% |   8.274T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    870x |   1.045 ms | 1.47% |   1.035 ms | 1.49% |  16.605T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    924x |   6.156 ms | 1.39% |   6.145 ms | 1.39% |  22.367T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    468x |  32.048 ms | 0.31% |  32.038 ms | 0.31% |  67.030G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    450x |  33.334 ms | 0.27% |  33.324 ms | 0.27% |  64.442G |         |            |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    840x | 283.906 us | 1.85% | 272.414 us | 1.86% |   7.883T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1058x |   1.082 ms | 1.28% |   1.071 ms | 1.30% |  16.043T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    980x |   6.374 ms | 1.35% |   6.363 ms | 1.36% |  21.599T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    596x | 279.269 us | 1.52% | 268.001 us | 1.56% |   8.013T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    968x |   1.082 ms | 1.32% |   1.071 ms | 1.33% |  16.038T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1160x |   6.397 ms | 1.23% |   6.386 ms | 1.23% |  21.524T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    720x | 285.449 us | 1.81% | 274.024 us | 1.88% |   7.837T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    984x |   1.080 ms | 1.35% |   1.069 ms | 1.37% |  16.075T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1288x |   6.369 ms | 1.19% |   6.359 ms | 1.19% |  21.614T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    398x |  37.663 ms | 0.42% |  37.653 ms | 0.42% |  57.033G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    384x |  39.086 ms | 0.38% |  39.076 ms | 0.38% |  54.956G |         |            |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 5090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    316x |  10.430 ms | 0.01% |  10.415 ms | 0.01% |   1.650T |    316x |  10.411 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    402x |  10.377 ms | 0.01% |  10.361 ms | 0.01% |   1.658T |    402x |  10.357 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    302x |  10.376 ms | 0.01% |  10.361 ms | 0.01% |   1.658T |    302x |  10.358 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    516x |  10.376 ms | 0.04% |  10.361 ms | 0.01% |   1.658T |    516x |  10.358 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    370x |  10.377 ms | 0.01% |  10.362 ms | 0.01% |   1.658T |    370x |  10.358 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    414x |  10.377 ms | 0.01% |  10.361 ms | 0.01% |   1.658T |    414x |  10.358 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    362x |  41.405 ms | 0.01% |  41.389 ms | 0.01% |   1.660T |    362x |  41.386 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    316x |   1.532 ms | 0.19% |   1.483 ms | 0.14% |  11.582T |    356x |   1.469 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    386x |   1.533 ms | 0.18% |   1.484 ms | 0.14% |  11.575T |    386x |   1.470 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    386x |   1.533 ms | 0.19% |   1.484 ms | 0.15% |  11.575T |    386x |   1.470 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    302x |   1.536 ms | 0.19% |   1.486 ms | 0.15% |  11.560T |    355x |   1.472 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    312x |   1.161 ms | 0.24% |   1.113 ms | 0.18% |  15.439T |    475x |   1.101 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    320x |   1.144 ms | 0.22% |   1.095 ms | 0.14% |  15.694T |    481x |   1.085 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    654x |   5.460 ms | 0.17% |   5.411 ms | 0.15% |  12.701T |    654x |   5.396 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    392x | 773.184 us | 0.29% | 746.259 us | 0.25% |  23.021T |    703x | 737.415 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    362x | 774.081 us | 0.28% | 746.236 us | 0.24% |  23.022T |    703x | 738.298 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    372x | 774.601 us | 0.27% | 746.327 us | 0.25% |  23.019T |    702x | 738.314 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    804x | 775.441 us | 0.26% | 747.331 us | 0.23% |  22.988T |    804x | 739.477 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    356x | 775.618 us | 0.28% | 747.385 us | 0.24% |  22.987T |    701x | 738.907 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    554x | 762.069 us | 0.25% | 734.040 us | 0.21% |  23.405T |    714x | 725.369 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    316x |   2.802 ms | 0.19% |   2.775 ms | 0.20% |  24.765T |    316x |   2.765 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    348x |   1.032 ms | 0.23% | 997.694 us | 0.20% |  17.220T |    526x | 988.637 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    344x |   1.032 ms | 0.62% | 997.450 us | 0.19% |  17.224T |    524x | 988.563 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    370x |   1.032 ms | 0.25% | 997.326 us | 0.20% |  17.226T |    525x | 988.628 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    332x |   1.034 ms | 0.22% |   1.000 ms | 0.21% |  17.175T |    523x | 991.406 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    328x |   1.035 ms | 0.25% |   1.001 ms | 0.21% |  17.168T |    523x | 992.090 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    334x |   1.024 ms | 0.21% | 989.470 us | 0.18% |  17.363T |    532x | 980.823 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    440x |   3.756 ms | 0.18% |   3.722 ms | 0.15% |  18.464T |    440x |   3.712 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    364x |  11.788 ms | 0.82% |  11.767 ms | 0.82% |   1.460T |    364x |  11.783 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    354x |  11.832 ms | 0.76% |  11.811 ms | 0.76% |   1.455T |    354x |  11.816 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    350x |  11.978 ms | 0.73% |  11.957 ms | 0.74% |   1.437T |    350x |  11.961 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    682x |  18.677 ms | 1.18% |  18.656 ms | 1.18% | 920.854G |    682x |  18.664 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    369x |  40.664 ms | 0.19% |  40.642 ms | 0.19% | 422.707G |    369x |  40.634 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    291x |  51.535 ms | 0.13% |  51.513 ms | 0.13% | 333.503G |    291x |  51.506 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    313x |  47.895 ms | 0.24% |  47.874 ms | 0.24% |   1.435T |    313x |  47.905 ms |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    388x |   6.861 ms | 1.56% |   6.837 ms | 1.57% |   2.513T |    388x |   6.867 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    366x |   6.945 ms | 1.45% |   6.921 ms | 1.46% |   2.482T |    366x |   6.952 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    336x |   7.188 ms | 1.94% |   7.164 ms | 1.95% |   2.398T |    336x |   7.202 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    334x |   8.212 ms | 0.60% |   8.188 ms | 0.60% |   2.098T |    334x |   8.180 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    394x |  11.931 ms | 0.39% |  11.907 ms | 0.39% |   1.443T |    394x |  11.932 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    332x |  12.730 ms | 0.62% |  12.706 ms | 0.62% |   1.352T |    332x |  12.703 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    540x |  27.782 ms | 0.64% |  27.757 ms | 0.64% |   2.476T |    540x |  27.780 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1008x |   1.339 ms | 1.37% |   1.328 ms | 1.39% |  12.939T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1026x |   3.771 ms | 0.41% |   3.759 ms | 0.41% |   4.570T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1274x |  11.730 ms | 1.07% |  11.719 ms | 1.07% |   1.466T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |    922x |   1.636 ms | 0.41% |   1.625 ms | 0.40% |  10.575T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1030x |   2.822 ms | 0.28% |   2.811 ms | 0.27% |   6.112T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1232x |   5.220 ms | 0.59% |   5.209 ms | 0.59% |   3.298T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1196x |   3.957 ms | 0.63% |   3.946 ms | 0.63% |  17.417T |         |            |
