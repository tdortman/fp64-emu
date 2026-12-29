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
Pass: Cold: 1.308075ms GPU, 1.326357ms CPU, 0.41s total GPU, 0.43s total wall, 310x 
Pass: Batch: 1.303529ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.286296ms GPU, 10.304169ms CPU, 3.50s total GPU, 3.52s total wall, 340x 
Pass: Batch: 10.281912ms GPU, 3.50s total GPU, 3.50s total wall, 340x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 80.468510ms GPU, 80.486651ms CPU, 15.05s total GPU, 15.06s total wall, 187x 
Pass: Batch: 80.458363ms GPU, 15.05s total GPU, 15.05s total wall, 187x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.309427ms GPU, 1.328691ms CPU, 0.46s total GPU, 0.49s total wall, 354x 
Pass: Batch: 1.303007ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.286551ms GPU, 10.303694ms CPU, 3.31s total GPU, 3.33s total wall, 322x 
Pass: Batch: 10.279202ms GPU, 3.31s total GPU, 3.31s total wall, 322x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 80.748356ms GPU, 80.767735ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.745302ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312422ms GPU, 1.331488ms CPU, 0.46s total GPU, 0.49s total wall, 352x 
Pass: Batch: 1.307517ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.317818ms GPU, 10.334949ms CPU, 3.86s total GPU, 3.88s total wall, 374x 
Pass: Batch: 10.313848ms GPU, 3.86s total GPU, 3.86s total wall, 374x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 80.749321ms GPU, 80.767514ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.747041ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312107ms GPU, 1.331592ms CPU, 0.50s total GPU, 0.53s total wall, 380x 
Pass: Batch: 1.307348ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312140ms GPU, 1.331247ms CPU, 0.44s total GPU, 0.46s total wall, 334x 
Pass: Batch: 1.307262ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.352782ms GPU, 1.378355ms CPU, 0.45s total GPU, 0.47s total wall, 330x 
Pass: Batch: 1.330410ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.440356ms GPU, 10.464360ms CPU, 3.86s total GPU, 3.89s total wall, 370x 
Pass: Batch: 10.424638ms GPU, 3.86s total GPU, 3.86s total wall, 370x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.263544ms GPU, 81.288631ms CPU, 15.03s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.236004ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353081ms GPU, 1.378445ms CPU, 0.42s total GPU, 0.44s total wall, 310x 
Pass: Batch: 1.330390ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.447408ms GPU, 10.471229ms CPU, 3.55s total GPU, 3.58s total wall, 340x 
Pass: Batch: 10.424483ms GPU, 3.54s total GPU, 3.54s total wall, 340x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.266594ms GPU, 81.291739ms CPU, 15.03s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.226758ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.352756ms GPU, 1.378140ms CPU, 0.50s total GPU, 0.52s total wall, 366x 
Pass: Batch: 1.330330ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.446666ms GPU, 10.470349ms CPU, 3.55s total GPU, 3.58s total wall, 340x 
Pass: Batch: 10.423890ms GPU, 3.54s total GPU, 3.54s total wall, 340x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.257211ms GPU, 81.281797ms CPU, 15.03s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.228757ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353185ms GPU, 1.378677ms CPU, 0.47s total GPU, 0.49s total wall, 344x 
Pass: Batch: 1.330332ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.352999ms GPU, 1.378433ms CPU, 0.44s total GPU, 0.46s total wall, 324x 
Pass: Batch: 1.330363ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.407336ms GPU, 0.460891ms CPU, 0.21s total GPU, 0.27s total wall, 526x 
Pass: Batch: 0.388283ms GPU, 0.51s total GPU, 0.51s total wall, 1315x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.480417ms GPU, 1.534814ms CPU, 0.48s total GPU, 0.51s total wall, 322x 
Pass: Batch: 1.468807ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.284835ms GPU, 7.339000ms CPU, 2.56s total GPU, 2.61s total wall, 352x 
Pass: Batch: 7.290170ms GPU, 2.57s total GPU, 2.57s total wall, 352x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409798ms GPU, 1.463537ms CPU, 0.55s total GPU, 0.59s total wall, 388x 
Pass: Batch: 1.386918ms GPU, 0.54s total GPU, 0.54s total wall, 388x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.243297ms GPU, 10.297238ms CPU, 5.74s total GPU, 5.80s total wall, 560x 
Pass: Batch: 10.200587ms GPU, 5.71s total GPU, 5.71s total wall, 560x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 80.838336ms GPU, 80.894609ms CPU, 15.04s total GPU, 15.06s total wall, 186x 
Pass: Batch: 80.770837ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409238ms GPU, 1.462408ms CPU, 0.44s total GPU, 0.47s total wall, 312x 
Pass: Batch: 1.386921ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.242582ms GPU, 10.296544ms CPU, 3.11s total GPU, 3.15s total wall, 304x 
Pass: Batch: 10.201546ms GPU, 3.10s total GPU, 3.10s total wall, 304x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 80.841634ms GPU, 80.897119ms CPU, 15.04s total GPU, 15.06s total wall, 186x 
Pass: Batch: 80.775494ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409312ms GPU, 1.463112ms CPU, 0.52s total GPU, 0.56s total wall, 370x 
Pass: Batch: 1.387174ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409140ms GPU, 1.463167ms CPU, 0.47s total GPU, 0.51s total wall, 334x 
Pass: Batch: 1.387125ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.434475ms GPU, 0.494854ms CPU, 0.15s total GPU, 0.19s total wall, 354x 
Pass: Batch: 0.422883ms GPU, 0.52s total GPU, 0.52s total wall, 1224x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.567910ms GPU, 1.628677ms CPU, 0.54s total GPU, 0.58s total wall, 344x 
Pass: Batch: 1.551262ms GPU, 0.53s total GPU, 0.53s total wall, 344x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.794866ms GPU, 7.856539ms CPU, 3.52s total GPU, 3.58s total wall, 452x 
Pass: Batch: 7.796510ms GPU, 3.52s total GPU, 3.52s total wall, 452x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.435103ms GPU, 0.495086ms CPU, 0.17s total GPU, 0.22s total wall, 396x 
Pass: Batch: 0.423843ms GPU, 0.52s total GPU, 0.52s total wall, 1219x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.568733ms GPU, 1.629781ms CPU, 0.52s total GPU, 0.56s total wall, 332x 
Pass: Batch: 1.552048ms GPU, 0.52s total GPU, 0.52s total wall, 338x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.800486ms GPU, 7.861680ms CPU, 2.59s total GPU, 2.63s total wall, 332x 
Pass: Batch: 7.803358ms GPU, 2.59s total GPU, 2.59s total wall, 332x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.435309ms GPU, 0.495683ms CPU, 0.14s total GPU, 0.17s total wall, 312x 
Pass: Batch: 0.423788ms GPU, 0.51s total GPU, 0.52s total wall, 1215x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.568539ms GPU, 1.629180ms CPU, 0.53s total GPU, 0.57s total wall, 336x 
Pass: Batch: 1.552284ms GPU, 0.52s total GPU, 0.52s total wall, 337x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.809595ms GPU, 7.870507ms CPU, 6.28s total GPU, 6.38s total wall, 804x 
Pass: Batch: 7.818170ms GPU, 6.29s total GPU, 6.29s total wall, 804x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441149ms GPU, 1.501008ms CPU, 0.64s total GPU, 0.69s total wall, 442x 
Pass: Batch: 1.415724ms GPU, 0.63s total GPU, 0.63s total wall, 442x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441186ms GPU, 1.501440ms CPU, 0.91s total GPU, 0.98s total wall, 634x 
Pass: Batch: 1.415790ms GPU, 0.90s total GPU, 0.90s total wall, 634x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174553ms GPU, 0.207869ms CPU, 0.06s total GPU, 0.08s total wall, 322x 
Pass: Batch: 0.154620ms GPU, 0.50s total GPU, 0.50s total wall, 3238x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.744179ms GPU, 0.774164ms CPU, 0.23s total GPU, 0.26s total wall, 308x 
Pass: Batch: 0.736516ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.390697ms GPU, 4.420294ms CPU, 1.71s total GPU, 1.75s total wall, 390x 
Pass: Batch: 4.445712ms GPU, 1.73s total GPU, 1.73s total wall, 390x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.172325ms GPU, 0.200770ms CPU, 0.08s total GPU, 0.12s total wall, 474x 
Pass: Batch: 0.151796ms GPU, 1.49s total GPU, 1.49s total wall, 9834x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.714653ms GPU, 0.744491ms CPU, 0.23s total GPU, 0.26s total wall, 322x 
Pass: Batch: 0.705515ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.973596ms GPU, 4.003087ms CPU, 1.45s total GPU, 1.48s total wall, 364x 
Pass: Batch: 3.974937ms GPU, 1.45s total GPU, 1.45s total wall, 364x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174273ms GPU, 0.203414ms CPU, 0.06s total GPU, 0.08s total wall, 318x 
Pass: Batch: 0.154714ms GPU, 1.49s total GPU, 1.49s total wall, 9642x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.739797ms GPU, 0.770073ms CPU, 0.32s total GPU, 0.35s total wall, 428x 
Pass: Batch: 0.731394ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.246006ms GPU, 4.275485ms CPU, 1.63s total GPU, 1.67s total wall, 384x 
Pass: Batch: 4.284448ms GPU, 1.65s total GPU, 1.65s total wall, 384x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174441ms GPU, 0.203387ms CPU, 0.07s total GPU, 0.10s total wall, 376x 
Pass: Batch: 0.155245ms GPU, 1.49s total GPU, 1.49s total wall, 9606x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174338ms GPU, 0.203506ms CPU, 0.07s total GPU, 0.10s total wall, 386x 
Pass: Batch: 0.154757ms GPU, 0.50s total GPU, 0.50s total wall, 3261x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.242475ms GPU, 0.277656ms CPU, 0.08s total GPU, 0.11s total wall, 332x 
Pass: Batch: 0.220857ms GPU, 0.50s total GPU, 0.50s total wall, 2286x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.997015ms GPU, 1.033290ms CPU, 0.34s total GPU, 0.38s total wall, 346x 
Pass: Batch: 0.988236ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.513317ms GPU, 5.549445ms CPU, 1.73s total GPU, 1.76s total wall, 314x 
Pass: Batch: 5.562195ms GPU, 1.75s total GPU, 1.75s total wall, 314x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243614ms GPU, 0.278595ms CPU, 0.08s total GPU, 0.11s total wall, 342x 
Pass: Batch: 0.220976ms GPU, 1.49s total GPU, 1.49s total wall, 6756x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.999312ms GPU, 1.035169ms CPU, 0.39s total GPU, 0.43s total wall, 394x 
Pass: Batch: 0.990589ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.509839ms GPU, 5.545379ms CPU, 2.24s total GPU, 2.28s total wall, 406x 
Pass: Batch: 5.540819ms GPU, 2.25s total GPU, 2.25s total wall, 406x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243708ms GPU, 0.278323ms CPU, 0.07s total GPU, 0.10s total wall, 304x 
Pass: Batch: 0.221252ms GPU, 0.50s total GPU, 0.50s total wall, 2260x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.001812ms GPU, 1.037828ms CPU, 0.40s total GPU, 0.44s total wall, 402x 
Pass: Batch: 0.992755ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.559085ms GPU, 5.594803ms CPU, 3.18s total GPU, 3.24s total wall, 572x 
Pass: Batch: 5.604155ms GPU, 3.21s total GPU, 3.21s total wall, 572x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243806ms GPU, 0.278752ms CPU, 0.10s total GPU, 0.13s total wall, 398x 
Pass: Batch: 0.221348ms GPU, 0.50s total GPU, 0.50s total wall, 2260x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243835ms GPU, 0.279514ms CPU, 0.08s total GPU, 0.10s total wall, 314x 
Pass: Batch: 0.221457ms GPU, 1.49s total GPU, 1.49s total wall, 6726x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348011ms GPU, 0.382828ms CPU, 0.12s total GPU, 0.15s total wall, 356x 
Pass: Batch: 0.326869ms GPU, 0.51s total GPU, 0.51s total wall, 1563x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.457995ms GPU, 1.493530ms CPU, 0.47s total GPU, 0.50s total wall, 322x 
Pass: Batch: 1.450140ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.367413ms GPU, 7.403166ms CPU, 2.55s total GPU, 2.58s total wall, 346x 
Pass: Batch: 7.369530ms GPU, 2.55s total GPU, 2.55s total wall, 346x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348507ms GPU, 0.383775ms CPU, 0.11s total GPU, 0.14s total wall, 310x 
Pass: Batch: 0.326894ms GPU, 0.51s total GPU, 0.51s total wall, 1553x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.461010ms GPU, 1.496490ms CPU, 0.50s total GPU, 0.53s total wall, 340x 
Pass: Batch: 1.452922ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.382430ms GPU, 7.418095ms CPU, 2.85s total GPU, 2.89s total wall, 386x 
Pass: Batch: 7.384693ms GPU, 2.85s total GPU, 2.85s total wall, 386x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348510ms GPU, 0.384033ms CPU, 0.11s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.327608ms GPU, 0.51s total GPU, 0.51s total wall, 1557x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.462437ms GPU, 1.498064ms CPU, 0.47s total GPU, 0.50s total wall, 324x 
Pass: Batch: 1.454234ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.401887ms GPU, 7.437505ms CPU, 3.26s total GPU, 3.30s total wall, 440x 
Pass: Batch: 7.404718ms GPU, 3.26s total GPU, 3.26s total wall, 440x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348731ms GPU, 0.384261ms CPU, 0.16s total GPU, 0.20s total wall, 468x 
Pass: Batch: 0.327661ms GPU, 0.51s total GPU, 0.51s total wall, 1556x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348319ms GPU, 0.383042ms CPU, 0.15s total GPU, 0.19s total wall, 444x 
Pass: Batch: 0.327776ms GPU, 0.51s total GPU, 0.51s total wall, 1542x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202617ms GPU, 0.238874ms CPU, 0.07s total GPU, 0.10s total wall, 336x 
Pass: Batch: 0.189397ms GPU, 0.50s total GPU, 0.50s total wall, 2664x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.837948ms GPU, 0.874074ms CPU, 0.29s total GPU, 0.32s total wall, 342x 
Pass: Batch: 0.826750ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.884019ms GPU, 4.920457ms CPU, 2.00s total GPU, 2.04s total wall, 410x 
Pass: Batch: 4.936612ms GPU, 2.02s total GPU, 2.02s total wall, 410x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202952ms GPU, 0.238671ms CPU, 0.07s total GPU, 0.10s total wall, 330x 
Pass: Batch: 0.189716ms GPU, 0.51s total GPU, 0.51s total wall, 2663x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.838655ms GPU, 0.876199ms CPU, 0.28s total GPU, 0.31s total wall, 332x 
Pass: Batch: 0.827218ms GPU, 0.52s total GPU, 0.52s total wall, 625x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.889786ms GPU, 4.925724ms CPU, 1.92s total GPU, 1.96s total wall, 392x 
Pass: Batch: 4.944771ms GPU, 1.94s total GPU, 1.94s total wall, 392x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202436ms GPU, 0.239556ms CPU, 0.09s total GPU, 0.13s total wall, 430x 
Pass: Batch: 0.189031ms GPU, 0.50s total GPU, 0.50s total wall, 2652x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.838862ms GPU, 0.875322ms CPU, 0.40s total GPU, 0.45s total wall, 482x 
Pass: Batch: 0.827449ms GPU, 0.52s total GPU, 0.52s total wall, 629x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.892379ms GPU, 4.928694ms CPU, 1.81s total GPU, 1.85s total wall, 370x 
Pass: Batch: 4.948796ms GPU, 1.83s total GPU, 1.83s total wall, 370x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202643ms GPU, 0.238352ms CPU, 0.08s total GPU, 0.11s total wall, 382x 
Pass: Batch: 0.189178ms GPU, 0.50s total GPU, 0.50s total wall, 2669x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202710ms GPU, 0.238805ms CPU, 0.06s total GPU, 0.09s total wall, 302x 
Pass: Batch: 0.189263ms GPU, 0.50s total GPU, 0.50s total wall, 2666x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270552ms GPU, 0.312177ms CPU, 0.11s total GPU, 0.14s total wall, 394x 
Pass: Batch: 0.257121ms GPU, 0.51s total GPU, 0.51s total wall, 1994x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.088320ms GPU, 1.130908ms CPU, 0.37s total GPU, 0.40s total wall, 336x 
Pass: Batch: 1.075680ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.028157ms GPU, 6.070049ms CPU, 2.36s total GPU, 2.40s total wall, 392x 
Pass: Batch: 6.055105ms GPU, 2.37s total GPU, 2.37s total wall, 392x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270786ms GPU, 0.311968ms CPU, 0.09s total GPU, 0.12s total wall, 320x 
Pass: Batch: 0.257333ms GPU, 0.51s total GPU, 0.51s total wall, 1984x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.088792ms GPU, 1.131268ms CPU, 0.35s total GPU, 0.39s total wall, 326x 
Pass: Batch: 1.076292ms GPU, 0.52s total GPU, 0.52s total wall, 484x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.032697ms GPU, 6.075033ms CPU, 2.36s total GPU, 2.41s total wall, 392x 
Pass: Batch: 6.058929ms GPU, 2.38s total GPU, 2.38s total wall, 392x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270173ms GPU, 0.311067ms CPU, 0.09s total GPU, 0.12s total wall, 330x 
Pass: Batch: 0.256732ms GPU, 0.51s total GPU, 0.51s total wall, 1986x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.089246ms GPU, 1.132063ms CPU, 0.33s total GPU, 0.36s total wall, 304x 
Pass: Batch: 1.076275ms GPU, 0.52s total GPU, 0.52s total wall, 483x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.036022ms GPU, 6.078971ms CPU, 2.39s total GPU, 2.43s total wall, 396x 
Pass: Batch: 6.066584ms GPU, 2.40s total GPU, 2.40s total wall, 396x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270988ms GPU, 0.312022ms CPU, 0.10s total GPU, 0.14s total wall, 372x 
Pass: Batch: 0.257425ms GPU, 0.51s total GPU, 0.51s total wall, 1985x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271107ms GPU, 0.311767ms CPU, 0.10s total GPU, 0.13s total wall, 366x 
Pass: Batch: 0.257720ms GPU, 0.51s total GPU, 0.51s total wall, 1989x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376152ms GPU, 0.417627ms CPU, 0.12s total GPU, 0.14s total wall, 308x 
Pass: Batch: 0.361677ms GPU, 0.52s total GPU, 0.52s total wall, 1428x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.548614ms GPU, 1.590980ms CPU, 0.59s total GPU, 0.62s total wall, 378x 
Pass: Batch: 1.539213ms GPU, 0.58s total GPU, 0.58s total wall, 378x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.879594ms GPU, 7.922089ms CPU, 6.45s total GPU, 6.53s total wall, 818x 
Pass: Batch: 7.881646ms GPU, 6.45s total GPU, 6.45s total wall, 818x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.375974ms GPU, 0.417326ms CPU, 0.12s total GPU, 0.15s total wall, 312x 
Pass: Batch: 0.361611ms GPU, 0.52s total GPU, 0.52s total wall, 1427x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.549327ms GPU, 1.591656ms CPU, 0.48s total GPU, 0.52s total wall, 312x 
Pass: Batch: 1.539488ms GPU, 0.52s total GPU, 0.52s total wall, 340x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.881805ms GPU, 7.924095ms CPU, 3.66s total GPU, 3.71s total wall, 464x 
Pass: Batch: 7.882604ms GPU, 3.66s total GPU, 3.66s total wall, 464x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.375890ms GPU, 0.417671ms CPU, 0.12s total GPU, 0.15s total wall, 312x 
Pass: Batch: 0.361582ms GPU, 0.52s total GPU, 0.52s total wall, 1427x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.549300ms GPU, 1.591772ms CPU, 0.65s total GPU, 0.70s total wall, 422x 
Pass: Batch: 1.539395ms GPU, 0.65s total GPU, 0.65s total wall, 422x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.886107ms GPU, 7.928521ms CPU, 6.15s total GPU, 6.23s total wall, 780x 
Pass: Batch: 7.889015ms GPU, 6.15s total GPU, 6.15s total wall, 780x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376095ms GPU, 0.417540ms CPU, 0.12s total GPU, 0.14s total wall, 306x 
Pass: Batch: 0.361977ms GPU, 0.50s total GPU, 0.51s total wall, 1395x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.375968ms GPU, 0.417532ms CPU, 0.29s total GPU, 0.37s total wall, 778x 
Pass: Batch: 0.361872ms GPU, 0.52s total GPU, 0.52s total wall, 1434x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.285648ms GPU, 1.301916ms CPU, 0.48s total GPU, 0.50s total wall, 370x 
Pass: Batch: 1.284224ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.136018ms GPU, 9.152514ms CPU, 3.82s total GPU, 3.85s total wall, 418x 
Pass: Batch: 9.134683ms GPU, 3.82s total GPU, 3.82s total wall, 418x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.806876ms GPU, 70.823840ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.807539ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.283856ms GPU, 1.300062ms CPU, 0.64s total GPU, 0.67s total wall, 496x 
Pass: Batch: 1.284371ms GPU, 0.64s total GPU, 0.64s total wall, 496x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.131440ms GPU, 9.148097ms CPU, 3.07s total GPU, 3.09s total wall, 336x 
Pass: Batch: 9.135464ms GPU, 3.07s total GPU, 3.07s total wall, 336x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.784749ms GPU, 70.801701ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.801910ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.279187ms GPU, 1.295396ms CPU, 0.40s total GPU, 0.42s total wall, 310x 
Pass: Batch: 1.277677ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.088704ms GPU, 9.105321ms CPU, 3.89s total GPU, 3.92s total wall, 428x 
Pass: Batch: 9.087337ms GPU, 3.89s total GPU, 3.89s total wall, 428x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 70.438917ms GPU, 70.456314ms CPU, 15.00s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.442630ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.279517ms GPU, 1.295835ms CPU, 0.42s total GPU, 0.44s total wall, 326x 
Pass: Batch: 1.277750ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.279550ms GPU, 1.295935ms CPU, 0.42s total GPU, 0.44s total wall, 328x 
Pass: Batch: 1.277792ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.621861ms GPU, 1.643864ms CPU, 0.55s total GPU, 0.58s total wall, 340x 
Pass: Batch: 1.619864ms GPU, 0.55s total GPU, 0.55s total wall, 340x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.744905ms GPU, 11.766990ms CPU, 3.95s total GPU, 3.97s total wall, 336x 
Pass: Batch: 11.762802ms GPU, 3.95s total GPU, 3.95s total wall, 336x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 92.118339ms GPU, 92.141079ms CPU, 15.02s total GPU, 15.03s total wall, 163x 
Pass: Batch: 92.417852ms GPU, 15.06s total GPU, 15.06s total wall, 163x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.642312ms GPU, 1.664118ms CPU, 0.92s total GPU, 0.96s total wall, 558x 
Pass: Batch: 1.637613ms GPU, 0.91s total GPU, 0.91s total wall, 558x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.838400ms GPU, 11.860591ms CPU, 3.74s total GPU, 3.76s total wall, 316x 
Pass: Batch: 11.835967ms GPU, 3.74s total GPU, 3.74s total wall, 316x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 92.675826ms GPU, 92.698641ms CPU, 15.01s total GPU, 15.02s total wall, 162x 
Pass: Batch: 92.833824ms GPU, 15.04s total GPU, 15.04s total wall, 162x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.645217ms GPU, 1.667231ms CPU, 0.88s total GPU, 0.92s total wall, 536x 
Pass: Batch: 1.641154ms GPU, 0.88s total GPU, 0.88s total wall, 536x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.855237ms GPU, 11.877599ms CPU, 3.72s total GPU, 3.74s total wall, 314x 
Pass: Batch: 11.852948ms GPU, 3.72s total GPU, 3.72s total wall, 314x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 92.879375ms GPU, 92.902606ms CPU, 15.05s total GPU, 15.06s total wall, 162x 
Pass: Batch: 92.987110ms GPU, 15.06s total GPU, 15.06s total wall, 162x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.068774ms GPU, 8.090715ms CPU, 2.55s total GPU, 2.57s total wall, 316x 
Pass: Batch: 8.056503ms GPU, 2.55s total GPU, 2.55s total wall, 316x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 8.896649ms GPU, 8.918684ms CPU, 2.85s total GPU, 2.87s total wall, 320x 
Pass: Batch: 8.882571ms GPU, 2.84s total GPU, 2.84s total wall, 320x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.899422ms GPU, 0.924623ms CPU, 0.50s total GPU, 0.55s total wall, 560x 
Pass: Batch: 0.922296ms GPU, 0.52s total GPU, 0.52s total wall, 560x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.818658ms GPU, 6.844042ms CPU, 2.37s total GPU, 2.40s total wall, 348x 
Pass: Batch: 6.851756ms GPU, 2.38s total GPU, 2.38s total wall, 348x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 54.550411ms GPU, 54.576547ms CPU, 15.00s total GPU, 15.02s total wall, 275x 
Pass: Batch: 54.646197ms GPU, 15.03s total GPU, 15.03s total wall, 275x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.900620ms GPU, 0.925714ms CPU, 0.50s total GPU, 0.54s total wall, 552x 
Pass: Batch: 0.924517ms GPU, 0.52s total GPU, 0.52s total wall, 560x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.834504ms GPU, 6.859873ms CPU, 2.46s total GPU, 2.49s total wall, 360x 
Pass: Batch: 6.868063ms GPU, 2.47s total GPU, 2.47s total wall, 360x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 54.591446ms GPU, 54.617190ms CPU, 15.01s total GPU, 15.03s total wall, 275x 
Pass: Batch: 54.646508ms GPU, 15.03s total GPU, 15.03s total wall, 275x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.899315ms GPU, 0.926058ms CPU, 0.47s total GPU, 0.51s total wall, 526x 
Pass: Batch: 0.923735ms GPU, 0.52s total GPU, 0.52s total wall, 559x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.825916ms GPU, 6.850916ms CPU, 2.39s total GPU, 2.41s total wall, 350x 
Pass: Batch: 6.863765ms GPU, 2.40s total GPU, 2.40s total wall, 350x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 54.546159ms GPU, 54.571628ms CPU, 15.00s total GPU, 15.02s total wall, 275x 
Pass: Batch: 54.617028ms GPU, 15.02s total GPU, 15.02s total wall, 275x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 3.931118ms GPU, 3.955904ms CPU, 1.27s total GPU, 1.29s total wall, 322x 
Pass: Batch: 3.914292ms GPU, 1.26s total GPU, 1.26s total wall, 322x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.314667ms GPU, 4.339409ms CPU, 1.46s total GPU, 1.48s total wall, 338x 
Pass: Batch: 4.300304ms GPU, 1.45s total GPU, 1.45s total wall, 338x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.260042ms GPU, 0.270721ms CPU, 0.18s total GPU, 0.23s total wall, 676x 
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.034371ms GPU, 1.045378ms CPU, 0.97s total GPU, 1.03s total wall, 938x 
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 6.149611ms GPU, 6.160917ms CPU, 6.72s total GPU, 6.78s total wall, 1092x 
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.255123ms GPU, 0.266194ms CPU, 0.23s total GPU, 0.30s total wall, 896x 
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.031677ms GPU, 1.042883ms CPU, 0.92s total GPU, 0.97s total wall, 890x 
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 6.167134ms GPU, 6.178510ms CPU, 5.86s total GPU, 5.91s total wall, 950x 
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.258824ms GPU, 0.269969ms CPU, 0.21s total GPU, 0.27s total wall, 796x 
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.030837ms GPU, 1.041944ms CPU, 0.97s total GPU, 1.03s total wall, 942x 
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 6.145404ms GPU, 6.156751ms CPU, 5.46s total GPU, 5.51s total wall, 888x 
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 31.924870ms GPU, 31.935254ms CPU, 14.97s total GPU, 15.00s total wall, 469x 
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.224062ms GPU, 33.234509ms CPU, 14.98s total GPU, 15.01s total wall, 451x 
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.302381ms GPU, 0.313007ms CPU, 0.24s total GPU, 0.30s total wall, 786x 
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.089730ms GPU, 1.100406ms CPU, 1.00s total GPU, 1.06s total wall, 922x 
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 6.382096ms GPU, 6.392771ms CPU, 7.51s total GPU, 7.57s total wall, 1176x 
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.304624ms GPU, 0.315238ms CPU, 0.25s total GPU, 0.31s total wall, 818x 
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.092842ms GPU, 1.103412ms CPU, 1.06s total GPU, 1.12s total wall, 974x 
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 6.404539ms GPU, 6.415102ms CPU, 7.19s total GPU, 7.25s total wall, 1122x 
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.301681ms GPU, 0.312377ms CPU, 0.23s total GPU, 0.29s total wall, 774x 
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.089352ms GPU, 1.099940ms CPU, 1.00s total GPU, 1.05s total wall, 918x 
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 6.373724ms GPU, 6.383201ms CPU, 7.74s total GPU, 7.80s total wall, 1214x 
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.623428ms GPU, 37.632940ms CPU, 15.01s total GPU, 15.04s total wall, 399x 
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 39.074344ms GPU, 39.083956ms CPU, 15.00s total GPU, 15.03s total wall, 384x 
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.414786ms GPU, 10.430762ms CPU, 5.17s total GPU, 5.20s total wall, 496x 
Pass: Batch: 10.397225ms GPU, 5.16s total GPU, 5.16s total wall, 496x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.361772ms GPU, 10.377606ms CPU, 3.13s total GPU, 3.15s total wall, 302x 
Pass: Batch: 10.357678ms GPU, 3.13s total GPU, 3.13s total wall, 302x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.361806ms GPU, 10.377760ms CPU, 4.06s total GPU, 4.09s total wall, 392x 
Pass: Batch: 10.358298ms GPU, 4.06s total GPU, 4.06s total wall, 392x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.361819ms GPU, 10.377943ms CPU, 5.68s total GPU, 5.71s total wall, 548x 
Pass: Batch: 10.358646ms GPU, 5.68s total GPU, 5.68s total wall, 548x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362110ms GPU, 10.378126ms CPU, 3.48s total GPU, 3.50s total wall, 336x 
Pass: Batch: 10.358433ms GPU, 3.48s total GPU, 3.48s total wall, 336x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362022ms GPU, 10.378044ms CPU, 3.52s total GPU, 3.54s total wall, 340x 
Pass: Batch: 10.358441ms GPU, 3.52s total GPU, 3.52s total wall, 340x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 41.390352ms GPU, 41.406456ms CPU, 14.98s total GPU, 15.00s total wall, 362x 
Pass: Batch: 41.385520ms GPU, 14.98s total GPU, 14.98s total wall, 362x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.483027ms GPU, 1.535894ms CPU, 0.49s total GPU, 0.52s total wall, 328x 
Pass: Batch: 1.469466ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.483952ms GPU, 1.536452ms CPU, 0.45s total GPU, 0.48s total wall, 304x 
Pass: Batch: 1.469382ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.484006ms GPU, 1.537031ms CPU, 0.74s total GPU, 0.80s total wall, 502x 
Pass: Batch: 1.470399ms GPU, 0.74s total GPU, 0.74s total wall, 502x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.486007ms GPU, 1.538404ms CPU, 0.56s total GPU, 0.60s total wall, 380x 
Pass: Batch: 1.471806ms GPU, 0.56s total GPU, 0.56s total wall, 380x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.113058ms GPU, 1.165429ms CPU, 0.38s total GPU, 0.42s total wall, 340x 
Pass: Batch: 1.102688ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.094988ms GPU, 1.147785ms CPU, 0.59s total GPU, 0.65s total wall, 542x 
Pass: Batch: 1.085187ms GPU, 0.59s total GPU, 0.59s total wall, 542x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.408649ms GPU, 5.461216ms CPU, 3.16s total GPU, 3.22s total wall, 584x 
Pass: Batch: 5.396322ms GPU, 3.15s total GPU, 3.15s total wall, 584x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746656ms GPU, 0.775416ms CPU, 0.32s total GPU, 0.36s total wall, 426x 
Pass: Batch: 0.737555ms GPU, 0.52s total GPU, 0.52s total wall, 700x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746470ms GPU, 0.776133ms CPU, 0.31s total GPU, 0.35s total wall, 420x 
Pass: Batch: 0.738431ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746441ms GPU, 0.775934ms CPU, 0.24s total GPU, 0.27s total wall, 326x 
Pass: Batch: 0.738460ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747078ms GPU, 0.776386ms CPU, 0.33s total GPU, 0.36s total wall, 436x 
Pass: Batch: 0.738831ms GPU, 0.52s total GPU, 0.52s total wall, 698x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747613ms GPU, 0.777243ms CPU, 0.28s total GPU, 0.31s total wall, 376x 
Pass: Batch: 0.738765ms GPU, 0.52s total GPU, 0.52s total wall, 699x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.734057ms GPU, 0.763523ms CPU, 0.30s total GPU, 0.33s total wall, 406x 
Pass: Batch: 0.725317ms GPU, 0.52s total GPU, 0.52s total wall, 715x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.775008ms GPU, 2.804048ms CPU, 1.22s total GPU, 1.25s total wall, 438x 
Pass: Batch: 2.765191ms GPU, 1.21s total GPU, 1.21s total wall, 438x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.998180ms GPU, 1.034377ms CPU, 0.41s total GPU, 0.45s total wall, 414x 
Pass: Batch: 0.988827ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.997447ms GPU, 1.033035ms CPU, 0.34s total GPU, 0.37s total wall, 338x 
Pass: Batch: 0.988867ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.997326ms GPU, 1.033243ms CPU, 0.32s total GPU, 0.35s total wall, 324x 
Pass: Batch: 0.988671ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.000130ms GPU, 1.036056ms CPU, 0.45s total GPU, 0.50s total wall, 454x 
Pass: Batch: 0.991379ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.001174ms GPU, 1.036641ms CPU, 0.44s total GPU, 0.48s total wall, 436x 
Pass: Batch: 0.992191ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.989946ms GPU, 1.026115ms CPU, 0.32s total GPU, 0.36s total wall, 328x 
Pass: Batch: 0.980835ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.721917ms GPU, 3.757465ms CPU, 1.19s total GPU, 1.22s total wall, 320x 
Pass: Batch: 3.711802ms GPU, 1.19s total GPU, 1.19s total wall, 320x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.800795ms GPU, 11.823053ms CPU, 4.93s total GPU, 4.96s total wall, 418x 
Pass: Batch: 11.812473ms GPU, 4.94s total GPU, 4.94s total wall, 418x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.836153ms GPU, 11.858441ms CPU, 3.83s total GPU, 3.86s total wall, 324x 
Pass: Batch: 11.842053ms GPU, 3.84s total GPU, 3.84s total wall, 324x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 11.962160ms GPU, 11.984325ms CPU, 3.83s total GPU, 3.85s total wall, 320x 
Pass: Batch: 11.968510ms GPU, 3.83s total GPU, 3.83s total wall, 320x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.183980ms GPU, 18.206331ms CPU, 6.87s total GPU, 6.90s total wall, 378x 
Pass: Batch: 18.184710ms GPU, 6.87s total GPU, 6.87s total wall, 378x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 39.721621ms GPU, 39.744181ms CPU, 14.98s total GPU, 15.00s total wall, 377x 
Pass: Batch: 39.729223ms GPU, 14.98s total GPU, 14.98s total wall, 377x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 50.234909ms GPU, 50.257362ms CPU, 15.02s total GPU, 15.04s total wall, 299x 
Pass: Batch: 50.238647ms GPU, 15.02s total GPU, 15.02s total wall, 299x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 47.917212ms GPU, 47.939731ms CPU, 15.00s total GPU, 15.02s total wall, 313x 
Pass: Batch: 47.929047ms GPU, 15.00s total GPU, 15.00s total wall, 313x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.838850ms GPU, 6.863803ms CPU, 2.69s total GPU, 2.72s total wall, 394x 
Pass: Batch: 6.862628ms GPU, 2.70s total GPU, 2.70s total wall, 394x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.884815ms GPU, 6.909738ms CPU, 2.95s total GPU, 2.98s total wall, 428x 
Pass: Batch: 6.929478ms GPU, 2.97s total GPU, 2.97s total wall, 428x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 7.153550ms GPU, 7.178696ms CPU, 2.39s total GPU, 2.41s total wall, 334x 
Pass: Batch: 7.196373ms GPU, 2.40s total GPU, 2.40s total wall, 334x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 8.024620ms GPU, 8.049742ms CPU, 2.70s total GPU, 2.72s total wall, 336x 
Pass: Batch: 8.017516ms GPU, 2.69s total GPU, 2.69s total wall, 336x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 10.087152ms GPU, 10.112157ms CPU, 3.41s total GPU, 3.43s total wall, 338x 
Pass: Batch: 10.085922ms GPU, 3.41s total GPU, 3.41s total wall, 338x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 12.351898ms GPU, 12.376985ms CPU, 4.00s total GPU, 4.02s total wall, 324x 
Pass: Batch: 12.352011ms GPU, 4.00s total GPU, 4.00s total wall, 324x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 27.742827ms GPU, 27.768029ms CPU, 14.98s total GPU, 15.02s total wall, 540x 
Pass: Batch: 27.747221ms GPU, 14.98s total GPU, 14.98s total wall, 540x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.339929ms GPU, 1.350576ms CPU, 1.35s total GPU, 1.40s total wall, 1006x 
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.764739ms GPU, 3.775951ms CPU, 4.50s total GPU, 4.57s total wall, 1196x 
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 11.735483ms GPU, 11.746274ms CPU, 13.64s total GPU, 13.70s total wall, 1162x 
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.648520ms GPU, 1.659108ms CPU, 1.50s total GPU, 1.55s total wall, 912x 
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.849669ms GPU, 2.860312ms CPU, 3.11s total GPU, 3.17s total wall, 1092x 
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.287267ms GPU, 5.297933ms CPU, 6.54s total GPU, 6.60s total wall, 1236x 
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.951672ms GPU, 3.963254ms CPU, 5.31s total GPU, 5.38s total wall, 1344x 
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    310x |   1.326 ms | 0.13% |   1.308 ms | 0.08% |   1.642T |    400x |   1.304 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    340x |  10.304 ms | 0.03% |  10.286 ms | 0.01% |   1.670T |    340x |  10.282 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    187x |  80.487 ms | 0.01% |  80.469 ms | 0.01% |   1.708T |    187x |  80.458 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    354x |   1.329 ms | 0.35% |   1.309 ms | 0.33% |   1.640T |    400x |   1.303 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    322x |  10.304 ms | 0.10% |  10.287 ms | 0.10% |   1.670T |    322x |  10.279 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    186x |  80.768 ms | 0.01% |  80.748 ms | 0.01% |   1.702T |    186x |  80.745 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    352x |   1.331 ms | 0.14% |   1.312 ms | 0.09% |   1.636T |    399x |   1.308 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    374x |  10.335 ms | 0.02% |  10.318 ms | 0.02% |   1.665T |    374x |  10.314 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  80.768 ms | 0.01% |  80.749 ms | 0.01% |   1.702T |    186x |  80.747 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    380x |   1.332 ms | 0.16% |   1.312 ms | 0.09% |   1.637T |    399x |   1.307 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    334x |   1.331 ms | 0.16% |   1.312 ms | 0.09% |   1.637T |    398x |   1.307 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    330x |   1.378 ms | 0.16% |   1.353 ms | 0.09% |   1.587T |    394x |   1.330 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    370x |  10.464 ms | 0.03% |  10.440 ms | 0.03% |   1.646T |    370x |  10.425 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.289 ms | 0.01% |  81.264 ms | 0.01% |   1.691T |    185x |  81.236 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    310x |   1.378 ms | 0.16% |   1.353 ms | 0.11% |   1.587T |    393x |   1.330 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    340x |  10.471 ms | 0.03% |  10.447 ms | 0.03% |   1.644T |    340x |  10.424 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    185x |  81.292 ms | 0.01% |  81.267 ms | 0.01% |   1.691T |    185x |  81.227 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    366x |   1.378 ms | 0.18% |   1.353 ms | 0.09% |   1.587T |    393x |   1.330 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    340x |  10.470 ms | 0.03% |  10.447 ms | 0.03% |   1.645T |    340x |  10.424 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.282 ms | 0.01% |  81.257 ms | 0.01% |   1.691T |    185x |  81.229 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    344x |   1.379 ms | 0.17% |   1.353 ms | 0.12% |   1.587T |    394x |   1.330 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    324x |   1.378 ms | 0.16% |   1.353 ms | 0.11% |   1.587T |    394x |   1.330 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    526x | 460.891 us | 0.84% | 407.336 us | 0.36% |   5.272T |   1315x | 388.283 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    322x |   1.535 ms | 0.29% |   1.480 ms | 0.14% |  11.605T |    356x |   1.469 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    352x |   7.339 ms | 0.11% |   7.285 ms | 0.10% |  18.866T |    352x |   7.290 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             8095941 |     6.22e-16 |    9.63e-01 |   2147483648 |    388x |   1.464 ms | 0.32% |   1.410 ms | 0.19% |   1.523T |    388x |   1.387 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5359117 |     1.34e-15 |    2.51e+00 |  17179869184 |    560x |  10.297 ms | 0.04% |  10.243 ms | 0.02% |   1.677T |    560x |  10.201 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.08e-15 |    2.67e+00 | 137438953472 |    186x |  80.895 ms | 0.01% |  80.838 ms | 0.01% |   1.700T |    186x |  80.771 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           201202399 |     6.22e-16 |    9.21e-01 |   2147483648 |    312x |   1.462 ms | 0.25% |   1.409 ms | 0.11% |   1.524T |    376x |   1.387 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            60174102 |     1.34e-15 |    2.34e+00 |  17179869184 |    304x |  10.297 ms | 0.04% |  10.243 ms | 0.02% |   1.677T |    304x |  10.202 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.08e-15 |    2.61e+00 | 137438953472 |    186x |  80.897 ms | 0.01% |  80.842 ms | 0.01% |   1.700T |    186x |  80.775 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    370x |   1.463 ms | 0.27% |   1.409 ms | 0.11% |   1.524T |    376x |   1.387 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    334x |   1.463 ms | 0.58% |   1.409 ms | 0.11% |   1.524T |    376x |   1.387 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    354x | 494.854 us | 0.97% | 434.475 us | 0.28% |   4.943T |   1224x | 422.883 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    344x |   1.629 ms | 0.30% |   1.568 ms | 0.15% |  10.957T |    344x |   1.551 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    452x |   7.857 ms | 0.11% |   7.795 ms | 0.08% |  17.632T |    452x |   7.797 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    396x | 495.086 us | 0.82% | 435.103 us | 0.23% |   4.936T |   1219x | 423.843 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    332x |   1.630 ms | 0.30% |   1.569 ms | 0.14% |  10.951T |    338x |   1.552 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    332x |   7.862 ms | 0.10% |   7.800 ms | 0.07% |  17.619T |    332x |   7.803 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    312x | 495.683 us | 0.93% | 435.309 us | 0.26% |   4.933T |   1215x | 423.788 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    336x |   1.629 ms | 0.29% |   1.569 ms | 0.14% |  10.953T |    337x |   1.552 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    804x |   7.871 ms | 0.12% |   7.810 ms | 0.11% |  17.599T |    804x |   7.818 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    442x |   1.501 ms | 0.28% |   1.441 ms | 0.06% |   1.490T |    442x |   1.416 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    634x |   1.501 ms | 0.28% |   1.441 ms | 0.06% |   1.490T |    634x |   1.416 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    322x | 207.869 us | 1.48% | 174.553 us | 0.37% |  12.303T |   3238x | 154.620 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    308x | 774.164 us | 0.33% | 744.179 us | 0.21% |  23.086T |    704x | 736.516 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    390x |   4.420 ms | 1.00% |   4.391 ms | 1.01% |  31.302T |    390x |   4.446 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    474x | 200.770 us | 1.00% | 172.325 us | 0.36% |  12.462T |   9834x | 151.796 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    322x | 744.491 us | 0.33% | 714.653 us | 0.21% |  24.039T |    736x | 705.515 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    364x |   4.003 ms | 0.17% |   3.974 ms | 0.17% |  34.588T |    364x |   3.975 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    318x | 203.414 us | 1.09% | 174.273 us | 0.45% |  12.323T |   9642x | 154.714 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    428x | 770.073 us | 1.61% | 739.797 us | 0.24% |  23.222T |    710x | 731.394 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    384x |   4.275 ms | 0.48% |   4.246 ms | 0.49% |  32.369T |    384x |   4.284 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    376x | 203.387 us | 0.96% | 174.441 us | 0.38% |  12.311T |   9606x | 155.245 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    386x | 203.506 us | 1.25% | 174.338 us | 0.34% |  12.318T |   3261x | 154.757 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    332x | 277.656 us | 0.86% | 242.475 us | 0.30% |   8.857T |   2286x | 220.857 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    346x |   1.033 ms | 0.38% | 997.015 us | 0.20% |  17.231T |    525x | 988.236 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    314x |   5.549 ms | 0.16% |   5.513 ms | 0.15% |  24.929T |    314x |   5.562 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    342x | 278.595 us | 0.90% | 243.614 us | 0.35% |   8.815T |   6756x | 220.976 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    394x |   1.035 ms | 0.34% | 999.312 us | 0.19% |  17.192T |    524x | 990.589 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    406x |   5.545 ms | 0.17% |   5.510 ms | 0.16% |  24.944T |    406x |   5.541 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    304x | 278.323 us | 0.96% | 243.708 us | 0.35% |   8.812T |   2260x | 221.252 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    402x |   1.038 ms | 0.32% |   1.002 ms | 0.22% |  17.149T |    525x | 992.755 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    572x |   5.595 ms | 0.31% |   5.559 ms | 0.31% |  24.723T |    572x |   5.604 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    398x | 278.752 us | 0.83% | 243.806 us | 0.35% |   8.808T |   2260x | 221.348 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    314x | 279.514 us | 0.90% | 243.835 us | 0.35% |   8.807T |   6726x | 221.457 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    356x | 382.828 us | 0.65% | 348.011 us | 0.28% |   6.171T |   1563x | 326.869 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    322x |   1.494 ms | 0.20% |   1.458 ms | 0.15% |  11.783T |    360x |   1.450 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    346x |   7.403 ms | 0.13% |   7.367 ms | 0.12% |  18.655T |    346x |   7.370 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    310x | 383.775 us | 0.66% | 348.507 us | 0.23% |   6.162T |   1553x | 326.894 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    340x |   1.496 ms | 0.25% |   1.461 ms | 0.16% |  11.759T |    359x |   1.453 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    386x |   7.418 ms | 0.13% |   7.382 ms | 0.13% |  18.617T |    386x |   7.385 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    302x | 384.033 us | 2.69% | 348.510 us | 0.23% |   6.162T |   1557x | 327.608 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    324x |   1.498 ms | 0.22% |   1.462 ms | 0.16% |  11.747T |    358x |   1.454 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    440x |   7.438 ms | 0.14% |   7.402 ms | 0.13% |  18.568T |    440x |   7.405 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    468x | 384.261 us | 2.76% | 348.731 us | 0.22% |   6.158T |   1556x | 327.661 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    444x | 383.042 us | 0.64% | 348.319 us | 0.28% |   6.165T |   1542x | 327.776 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    336x | 238.874 us | 1.01% | 202.617 us | 0.50% |  10.599T |   2664x | 189.397 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    342x | 874.074 us | 0.34% | 837.948 us | 0.23% |  20.502T |    627x | 826.750 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    410x |   4.920 ms | 0.72% |   4.884 ms | 0.74% |  28.141T |    410x |   4.937 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    330x | 238.671 us | 1.10% | 202.952 us | 0.48% |  10.581T |   2663x | 189.716 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    332x | 876.199 us | 0.42% | 838.655 us | 0.23% |  20.485T |    625x | 827.218 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    392x |   4.926 ms | 0.73% |   4.890 ms | 0.74% |  28.107T |    392x |   4.945 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    430x | 239.556 us | 2.40% | 202.436 us | 0.49% |  10.608T |   2652x | 189.031 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    482x | 875.322 us | 0.34% | 838.862 us | 0.23% |  20.480T |    629x | 827.449 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    370x |   4.929 ms | 0.76% |   4.892 ms | 0.77% |  28.092T |    370x |   4.949 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    382x | 238.352 us | 0.89% | 202.643 us | 0.46% |  10.597T |   2669x | 189.178 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    302x | 238.805 us | 0.93% | 202.710 us | 0.45% |  10.594T |   2666x | 189.263 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    394x | 312.177 us | 0.91% | 270.552 us | 0.35% |   7.937T |   1994x | 257.121 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    336x |   1.131 ms | 0.30% |   1.088 ms | 0.17% |  15.786T |    485x |   1.076 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    392x |   6.070 ms | 0.17% |   6.028 ms | 0.17% |  22.799T |    392x |   6.055 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    320x | 311.968 us | 0.84% | 270.786 us | 0.33% |   7.931T |   1984x | 257.333 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    326x |   1.131 ms | 0.28% |   1.089 ms | 0.18% |  15.779T |    484x |   1.076 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    392x |   6.075 ms | 0.16% |   6.033 ms | 0.16% |  22.782T |    392x |   6.059 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    330x | 311.067 us | 0.80% | 270.173 us | 0.34% |   7.949T |   1986x | 256.732 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    304x |   1.132 ms | 0.29% |   1.089 ms | 0.15% |  15.772T |    483x |   1.076 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    396x |   6.079 ms | 0.24% |   6.036 ms | 0.16% |  22.770T |    396x |   6.067 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    372x | 312.022 us | 0.95% | 270.988 us | 0.34% |   7.925T |   1985x | 257.425 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    366x | 311.767 us | 0.79% | 271.107 us | 0.31% |   7.921T |   1989x | 257.720 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    308x | 417.627 us | 0.80% | 376.152 us | 0.19% |   5.709T |   1428x | 361.677 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    378x |   1.591 ms | 0.23% |   1.549 ms | 0.14% |  11.094T |    378x |   1.539 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    818x |   7.922 ms | 0.15% |   7.880 ms | 0.15% |  17.442T |    818x |   7.882 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    312x | 417.326 us | 0.69% | 375.974 us | 0.21% |   5.712T |   1427x | 361.611 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    312x |   1.592 ms | 0.23% |   1.549 ms | 0.14% |  11.089T |    340x |   1.539 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    464x |   7.924 ms | 0.14% |   7.882 ms | 0.14% |  17.437T |    464x |   7.883 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    312x | 417.671 us | 0.74% | 375.890 us | 0.21% |   5.713T |   1427x | 361.582 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    422x |   1.592 ms | 0.22% |   1.549 ms | 0.14% |  11.089T |    422x |   1.539 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    780x |   7.929 ms | 0.15% |   7.886 ms | 0.15% |  17.428T |    780x |   7.889 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    306x | 417.540 us | 0.69% | 376.095 us | 0.19% |   5.710T |   1395x | 361.977 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    778x | 417.532 us | 0.65% | 375.968 us | 0.20% |   5.712T |   1434x | 361.872 us |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    370x |   1.302 ms | 0.12% |   1.286 ms | 0.08% |   1.670T |    408x |   1.284 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    418x |   9.153 ms | 0.04% |   9.136 ms | 0.04% |   1.880T |    418x |   9.135 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    212x |  70.824 ms | 0.01% |  70.807 ms | 0.01% |   1.941T |    212x |  70.808 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    496x |   1.300 ms | 0.27% |   1.284 ms | 0.27% |   1.673T |    496x |   1.284 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    336x |   9.148 ms | 0.17% |   9.131 ms | 0.17% |   1.881T |    336x |   9.135 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    212x |  70.802 ms | 0.13% |  70.785 ms | 0.13% |   1.942T |    212x |  70.802 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    310x |   1.295 ms | 0.12% |   1.279 ms | 0.09% |   1.679T |    410x |   1.278 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    428x |   9.105 ms | 0.03% |   9.089 ms | 0.02% |   1.890T |    428x |   9.087 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.456 ms | 0.01% |  70.439 ms | 0.01% |   1.951T |    213x |  70.443 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    326x |   1.296 ms | 0.12% |   1.280 ms | 0.09% |   1.678T |    410x |   1.278 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    328x |   1.296 ms | 0.14% |   1.280 ms | 0.10% |   1.678T |    410x |   1.278 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    340x |   1.644 ms | 0.45% |   1.622 ms | 0.46% |   1.324T |    340x |   1.620 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    336x |  11.767 ms | 0.85% |  11.745 ms | 0.85% |   1.463T |    336x |  11.763 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    163x |  92.141 ms | 0.30% |  92.118 ms | 0.30% |   1.492T |    163x |  92.418 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    558x |   1.664 ms | 0.41% |   1.642 ms | 0.40% |   1.308T |    558x |   1.638 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    316x |  11.861 ms | 0.83% |  11.838 ms | 0.84% |   1.451T |    316x |  11.836 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    162x |  92.699 ms | 0.25% |  92.676 ms | 0.25% |   1.483T |    162x |  92.834 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    536x |   1.667 ms | 0.48% |   1.645 ms | 0.49% |   1.305T |    536x |   1.641 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    314x |  11.878 ms | 0.82% |  11.855 ms | 0.82% |   1.449T |    314x |  11.853 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    162x |  92.903 ms | 0.26% |  92.879 ms | 0.26% |   1.480T |    162x |  92.987 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    316x |   8.091 ms | 0.23% |   8.069 ms | 0.23% | 266.147G |    316x |   8.057 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    320x |   8.919 ms | 0.16% |   8.897 ms | 0.16% | 241.381G |    320x |   8.883 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    560x | 924.623 us | 1.35% | 899.422 us | 1.38% |   2.388T |    560x | 922.296 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    348x |   6.844 ms | 1.71% |   6.819 ms | 1.72% |   2.520T |    348x |   6.852 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    275x |  54.577 ms | 0.80% |  54.550 ms | 0.80% |   2.519T |    275x |  54.646 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    552x | 925.714 us | 1.46% | 900.620 us | 1.50% |   2.384T |    560x | 924.517 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    360x |   6.860 ms | 1.72% |   6.835 ms | 1.73% |   2.514T |    360x |   6.868 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    275x |  54.617 ms | 0.80% |  54.591 ms | 0.80% |   2.518T |    275x |  54.647 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    526x | 926.058 us | 3.80% | 899.315 us | 1.48% |   2.388T |    559x | 923.735 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    350x |   6.851 ms | 1.73% |   6.826 ms | 1.74% |   2.517T |    350x |   6.864 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    275x |  54.572 ms | 0.79% |  54.546 ms | 0.79% |   2.520T |    275x |  54.617 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    322x |   3.956 ms | 0.24% |   3.931 ms | 0.24% | 546.278G |    322x |   3.914 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    338x |   4.339 ms | 0.24% |   4.315 ms | 0.24% | 497.717G |    338x |   4.300 ms |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    676x | 270.721 us | 1.24% | 260.042 us | 1.40% |   8.258T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    938x |   1.045 ms | 1.33% |   1.034 ms | 1.35% |  16.609T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1092x |   6.161 ms | 1.30% |   6.150 ms | 1.30% |  22.349T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    896x | 266.194 us | 1.83% | 255.123 us | 1.93% |   8.417T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    890x |   1.043 ms | 1.44% |   1.032 ms | 1.45% |  16.652T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    950x |   6.179 ms | 1.41% |   6.167 ms | 1.41% |  22.286T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    796x | 269.969 us | 1.91% | 258.824 us | 2.02% |   8.297T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    942x |   1.042 ms | 1.42% |   1.031 ms | 1.43% |  16.666T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    888x |   6.157 ms | 1.43% |   6.145 ms | 1.43% |  22.365T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    469x |  31.935 ms | 0.35% |  31.925 ms | 0.35% |  67.267G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    451x |  33.235 ms | 0.33% |  33.224 ms | 0.33% |  64.636G |         |            |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    786x | 313.007 us | 1.50% | 302.381 us | 1.57% |   7.102T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    922x |   1.100 ms | 0.98% |   1.090 ms | 0.99% |  15.765T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1176x |   6.393 ms | 1.22% |   6.382 ms | 1.22% |  21.535T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    818x | 315.238 us | 1.28% | 304.624 us | 1.33% |   7.050T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    974x |   1.103 ms | 0.98% |   1.093 ms | 0.99% |  15.720T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1122x |   6.415 ms | 1.23% |   6.405 ms | 1.24% |  21.460T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    774x | 312.377 us | 1.29% | 301.681 us | 1.34% |   7.118T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    918x |   1.100 ms | 0.96% |   1.089 ms | 0.97% |  15.771T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1214x |   6.383 ms | 1.19% |   6.374 ms | 1.19% |  21.563T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    399x |  37.633 ms | 0.41% |  37.623 ms | 0.41% |  57.078G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    384x |  39.084 ms | 0.42% |  39.074 ms | 0.42% |  54.959G |         |            |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 5090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    496x |  10.431 ms | 0.02% |  10.415 ms | 0.01% |   1.650T |    496x |  10.397 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    302x |  10.378 ms | 0.02% |  10.362 ms | 0.01% |   1.658T |    302x |  10.358 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    392x |  10.378 ms | 0.02% |  10.362 ms | 0.01% |   1.658T |    392x |  10.358 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    548x |  10.378 ms | 0.04% |  10.362 ms | 0.01% |   1.658T |    548x |  10.359 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    336x |  10.378 ms | 0.02% |  10.362 ms | 0.01% |   1.658T |    336x |  10.358 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    340x |  10.378 ms | 0.02% |  10.362 ms | 0.01% |   1.658T |    340x |  10.358 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    362x |  41.406 ms | 0.01% |  41.390 ms | 0.01% |   1.660T |    362x |  41.386 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    328x |   1.536 ms | 0.30% |   1.483 ms | 0.15% |  11.584T |    356x |   1.469 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    304x |   1.536 ms | 0.28% |   1.484 ms | 0.14% |  11.577T |    356x |   1.469 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    502x |   1.537 ms | 0.76% |   1.484 ms | 0.14% |  11.577T |    502x |   1.470 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    380x |   1.538 ms | 0.26% |   1.486 ms | 0.14% |  11.561T |    380x |   1.472 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    340x |   1.165 ms | 0.38% |   1.113 ms | 0.19% |  15.435T |    474x |   1.103 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    542x |   1.148 ms | 0.63% |   1.095 ms | 0.16% |  15.690T |    542x |   1.085 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    584x |   5.461 ms | 0.17% |   5.409 ms | 0.15% |  12.705T |    584x |   5.396 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    426x | 775.416 us | 0.36% | 746.656 us | 0.26% |  23.009T |    700x | 737.555 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    420x | 776.133 us | 0.40% | 746.470 us | 0.24% |  23.015T |    701x | 738.431 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    326x | 775.934 us | 0.30% | 746.441 us | 0.23% |  23.016T |    701x | 738.460 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    436x | 776.386 us | 0.35% | 747.078 us | 0.25% |  22.996T |    698x | 738.831 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    376x | 777.243 us | 0.33% | 747.613 us | 0.25% |  22.980T |    699x | 738.765 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    406x | 763.523 us | 0.34% | 734.057 us | 0.23% |  23.404T |    715x | 725.317 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    438x |   2.804 ms | 0.20% |   2.775 ms | 0.19% |  24.764T |    438x |   2.765 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    414x |   1.034 ms | 0.31% | 998.180 us | 0.20% |  17.211T |    525x | 988.827 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    338x |   1.033 ms | 0.30% | 997.447 us | 0.19% |  17.224T |    526x | 988.867 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    324x |   1.033 ms | 0.29% | 997.326 us | 0.20% |  17.226T |    527x | 988.671 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    454x |   1.036 ms | 0.26% |   1.000 ms | 0.20% |  17.178T |    524x | 991.379 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    436x |   1.037 ms | 0.31% |   1.001 ms | 0.20% |  17.160T |    524x | 992.191 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    328x |   1.026 ms | 0.58% | 989.946 us | 0.18% |  17.354T |    529x | 980.835 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    320x |   3.757 ms | 0.16% |   3.722 ms | 0.15% |  18.463T |    320x |   3.712 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    418x |  11.823 ms | 0.75% |  11.801 ms | 0.76% |   1.456T |    418x |  11.812 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    324x |  11.858 ms | 0.78% |  11.836 ms | 0.78% |   1.451T |    324x |  11.842 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    320x |  11.984 ms | 0.77% |  11.962 ms | 0.77% |   1.436T |    320x |  11.969 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    378x |  18.206 ms | 0.36% |  18.184 ms | 0.36% | 944.780G |    378x |  18.185 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    377x |  39.744 ms | 0.19% |  39.722 ms | 0.19% | 432.507G |    377x |  39.729 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    299x |  50.257 ms | 0.14% |  50.235 ms | 0.14% | 341.991G |    299x |  50.239 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    313x |  47.940 ms | 0.23% |  47.917 ms | 0.23% |   1.434T |    313x |  47.929 ms |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    394x |   6.864 ms | 1.58% |   6.839 ms | 1.59% |   2.512T |    394x |   6.863 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    428x |   6.910 ms | 1.63% |   6.885 ms | 1.64% |   2.495T |    428x |   6.929 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    334x |   7.179 ms | 1.87% |   7.154 ms | 1.87% |   2.402T |    334x |   7.196 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    336x |   8.050 ms | 0.61% |   8.025 ms | 0.62% |   2.141T |    336x |   8.018 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    338x |  10.112 ms | 0.74% |  10.087 ms | 0.74% |   1.703T |    338x |  10.086 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    324x |  12.377 ms | 0.65% |  12.352 ms | 0.65% |   1.391T |    324x |  12.352 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    540x |  27.768 ms | 0.67% |  27.743 ms | 0.67% |   2.477T |    540x |  27.747 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1006x |   1.351 ms | 1.08% |   1.340 ms | 1.09% |  12.821T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1196x |   3.776 ms | 0.49% |   3.765 ms | 0.49% |   4.563T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1162x |  11.746 ms | 0.29% |  11.735 ms | 0.29% |   1.464T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |    912x |   1.659 ms | 0.35% |   1.649 ms | 0.34% |  10.421T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1092x |   2.860 ms | 0.32% |   2.850 ms | 0.32% |   6.029T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1236x |   5.298 ms | 0.32% |   5.287 ms | 0.32% |   3.249T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1344x |   3.963 ms | 0.58% |   3.952 ms | 0.58% |  17.390T |         |            |
