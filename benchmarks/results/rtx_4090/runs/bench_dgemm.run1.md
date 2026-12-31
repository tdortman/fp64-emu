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
Pass: Cold: 1.735846ms GPU, 1.761837ms CPU, 0.67s total GPU, 0.71s total wall, 386x 
Pass: Batch: 1.732592ms GPU, 0.67s total GPU, 0.67s total wall, 386x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 13.842315ms GPU, 13.869399ms CPU, 6.31s total GPU, 6.35s total wall, 456x 
Pass: Batch: 13.842187ms GPU, 6.31s total GPU, 6.31s total wall, 456x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 110.501255ms GPU, 110.533704ms CPU, 15.03s total GPU, 15.04s total wall, 136x 
Pass: Batch: 110.423805ms GPU, 15.02s total GPU, 15.02s total wall, 136x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.732982ms GPU, 1.760315ms CPU, 0.57s total GPU, 0.60s total wall, 328x 
Pass: Batch: 1.729699ms GPU, 0.57s total GPU, 0.57s total wall, 328x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 13.841047ms GPU, 13.868312ms CPU, 4.43s total GPU, 4.46s total wall, 320x 
Pass: Batch: 13.838902ms GPU, 4.43s total GPU, 4.43s total wall, 320x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 110.078759ms GPU, 110.111790ms CPU, 15.08s total GPU, 15.09s total wall, 137x 
Pass: Batch: 110.088266ms GPU, 15.08s total GPU, 15.08s total wall, 137x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.727427ms GPU, 1.754373ms CPU, 0.63s total GPU, 0.67s total wall, 366x 
Pass: Batch: 1.723244ms GPU, 0.63s total GPU, 0.63s total wall, 366x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 13.778826ms GPU, 13.807955ms CPU, 4.68s total GPU, 4.72s total wall, 340x 
Pass: Batch: 13.775646ms GPU, 4.68s total GPU, 4.68s total wall, 340x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 110.082505ms GPU, 110.117127ms CPU, 15.08s total GPU, 15.09s total wall, 137x 
Pass: Batch: 110.086711ms GPU, 15.08s total GPU, 15.08s total wall, 137x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.726636ms GPU, 1.756081ms CPU, 0.73s total GPU, 0.77s total wall, 420x 
Pass: Batch: 1.723521ms GPU, 0.72s total GPU, 0.72s total wall, 420x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.727547ms GPU, 1.756318ms CPU, 0.73s total GPU, 0.78s total wall, 424x 
Pass: Batch: 1.723264ms GPU, 0.73s total GPU, 0.73s total wall, 424x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.779238ms GPU, 1.817093ms CPU, 0.72s total GPU, 0.76s total wall, 402x 
Pass: Batch: 1.750207ms GPU, 0.70s total GPU, 0.70s total wall, 402x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.993693ms GPU, 14.033354ms CPU, 5.09s total GPU, 5.13s total wall, 364x 
Pass: Batch: 13.966679ms GPU, 5.08s total GPU, 5.08s total wall, 364x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.711216ms GPU, 110.755777ms CPU, 15.06s total GPU, 15.07s total wall, 136x 
Pass: Batch: 110.668222ms GPU, 15.05s total GPU, 15.05s total wall, 136x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.777517ms GPU, 1.818927ms CPU, 0.76s total GPU, 0.81s total wall, 428x 
Pass: Batch: 1.747379ms GPU, 0.75s total GPU, 0.75s total wall, 428x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.964234ms GPU, 14.004467ms CPU, 4.97s total GPU, 5.01s total wall, 356x 
Pass: Batch: 13.937641ms GPU, 4.96s total GPU, 4.96s total wall, 356x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.711823ms GPU, 110.756521ms CPU, 15.06s total GPU, 15.07s total wall, 136x 
Pass: Batch: 110.668828ms GPU, 15.05s total GPU, 15.05s total wall, 136x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.777746ms GPU, 1.818103ms CPU, 0.57s total GPU, 0.60s total wall, 320x 
Pass: Batch: 1.747350ms GPU, 0.56s total GPU, 0.56s total wall, 320x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.964510ms GPU, 14.005604ms CPU, 4.47s total GPU, 4.50s total wall, 320x 
Pass: Batch: 13.937997ms GPU, 4.46s total GPU, 4.46s total wall, 320x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.713188ms GPU, 110.761142ms CPU, 15.06s total GPU, 15.07s total wall, 136x 
Pass: Batch: 110.667982ms GPU, 15.05s total GPU, 15.05s total wall, 136x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.777684ms GPU, 1.819492ms CPU, 0.59s total GPU, 0.62s total wall, 330x 
Pass: Batch: 1.747437ms GPU, 0.58s total GPU, 0.58s total wall, 330x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.777586ms GPU, 1.818874ms CPU, 0.67s total GPU, 0.71s total wall, 378x 
Pass: Batch: 1.747499ms GPU, 0.66s total GPU, 0.66s total wall, 378x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.479596ms GPU, 0.578747ms CPU, 0.21s total GPU, 0.29s total wall, 446x 
Pass: Batch: 0.441123ms GPU, 0.51s total GPU, 0.51s total wall, 1152x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.093912ms GPU, 2.189702ms CPU, 1.26s total GPU, 1.36s total wall, 602x 
Pass: Batch: 2.080606ms GPU, 1.25s total GPU, 1.25s total wall, 602x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.926168ms GPU, 11.024075ms CPU, 9.48s total GPU, 9.64s total wall, 868x 
Pass: Batch: 10.936382ms GPU, 9.49s total GPU, 9.49s total wall, 868x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.894044ms GPU, 1.992038ms CPU, 0.59s total GPU, 0.65s total wall, 314x 
Pass: Batch: 1.855619ms GPU, 0.58s total GPU, 0.58s total wall, 314x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 14.338935ms GPU, 14.437276ms CPU, 5.39s total GPU, 5.45s total wall, 376x 
Pass: Batch: 14.271771ms GPU, 5.37s total GPU, 5.37s total wall, 376x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 112.810355ms GPU, 112.923418ms CPU, 15.00s total GPU, 15.03s total wall, 133x 
Pass: Batch: 112.745687ms GPU, 15.00s total GPU, 15.00s total wall, 133x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.886738ms GPU, 1.983921ms CPU, 0.97s total GPU, 1.06s total wall, 516x 
Pass: Batch: 1.848512ms GPU, 0.95s total GPU, 0.95s total wall, 516x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 14.341292ms GPU, 14.436260ms CPU, 6.48s total GPU, 6.55s total wall, 452x 
Pass: Batch: 14.272893ms GPU, 6.45s total GPU, 6.45s total wall, 452x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 112.804625ms GPU, 112.928085ms CPU, 15.00s total GPU, 15.03s total wall, 133x 
Pass: Batch: 112.736897ms GPU, 14.99s total GPU, 14.99s total wall, 133x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.887171ms GPU, 1.985140ms CPU, 0.77s total GPU, 0.84s total wall, 408x 
Pass: Batch: 1.848799ms GPU, 0.75s total GPU, 0.75s total wall, 408x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.886813ms GPU, 1.984581ms CPU, 0.81s total GPU, 0.88s total wall, 428x 
Pass: Batch: 1.848796ms GPU, 0.79s total GPU, 0.79s total wall, 428x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.504242ms GPU, 0.614526ms CPU, 0.20s total GPU, 0.27s total wall, 392x 
Pass: Batch: 0.486146ms GPU, 1.47s total GPU, 1.47s total wall, 3033x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.235301ms GPU, 2.343649ms CPU, 0.83s total GPU, 0.90s total wall, 372x 
Pass: Batch: 2.222435ms GPU, 0.83s total GPU, 0.83s total wall, 372x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.763632ms GPU, 11.875705ms CPU, 6.92s total GPU, 7.03s total wall, 588x 
Pass: Batch: 11.767165ms GPU, 6.92s total GPU, 6.92s total wall, 588x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.507214ms GPU, 0.616354ms CPU, 0.18s total GPU, 0.25s total wall, 364x 
Pass: Batch: 0.488195ms GPU, 0.52s total GPU, 0.52s total wall, 1066x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.235747ms GPU, 2.344162ms CPU, 1.00s total GPU, 1.08s total wall, 448x 
Pass: Batch: 2.217058ms GPU, 0.99s total GPU, 0.99s total wall, 448x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.787648ms GPU, 11.902085ms CPU, 8.46s total GPU, 8.60s total wall, 718x 
Pass: Batch: 11.780504ms GPU, 8.46s total GPU, 8.46s total wall, 718x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.506861ms GPU, 0.615986ms CPU, 0.17s total GPU, 0.23s total wall, 338x 
Pass: Batch: 0.487861ms GPU, 0.52s total GPU, 0.52s total wall, 1066x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.237874ms GPU, 2.346182ms CPU, 1.39s total GPU, 1.50s total wall, 622x 
Pass: Batch: 2.219118ms GPU, 1.38s total GPU, 1.38s total wall, 622x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.778767ms GPU, 11.892509ms CPU, 9.71s total GPU, 9.87s total wall, 824x 
Pass: Batch: 11.782487ms GPU, 9.71s total GPU, 9.71s total wall, 824x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.920081ms GPU, 2.031507ms CPU, 0.66s total GPU, 0.73s total wall, 346x 
Pass: Batch: 1.884847ms GPU, 0.65s total GPU, 0.65s total wall, 346x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.919475ms GPU, 2.029690ms CPU, 0.85s total GPU, 0.93s total wall, 442x 
Pass: Batch: 1.884883ms GPU, 0.83s total GPU, 0.83s total wall, 442x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.229286ms GPU, 0.285436ms CPU, 0.09s total GPU, 0.14s total wall, 380x 
Pass: Batch: 0.192079ms GPU, 1.50s total GPU, 1.50s total wall, 7788x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.160705ms GPU, 1.214651ms CPU, 0.48s total GPU, 0.53s total wall, 416x 
Pass: Batch: 1.143017ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.762545ms GPU, 6.819043ms CPU, 3.31s total GPU, 3.38s total wall, 490x 
Pass: Batch: 6.764051ms GPU, 3.31s total GPU, 3.31s total wall, 490x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.227597ms GPU, 0.282774ms CPU, 0.10s total GPU, 0.16s total wall, 446x 
Pass: Batch: 0.190992ms GPU, 1.49s total GPU, 1.49s total wall, 7785x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.151130ms GPU, 1.205407ms CPU, 0.40s total GPU, 0.44s total wall, 348x 
Pass: Batch: 1.132130ms GPU, 0.52s total GPU, 0.52s total wall, 460x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.548097ms GPU, 6.605135ms CPU, 2.82s total GPU, 2.87s total wall, 430x 
Pass: Batch: 6.548604ms GPU, 2.82s total GPU, 2.82s total wall, 430x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.228872ms GPU, 0.284201ms CPU, 0.09s total GPU, 0.14s total wall, 384x 
Pass: Batch: 0.192705ms GPU, 1.49s total GPU, 1.49s total wall, 7707x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.154491ms GPU, 1.210253ms CPU, 0.61s total GPU, 0.67s total wall, 526x 
Pass: Batch: 1.136408ms GPU, 0.60s total GPU, 0.60s total wall, 526x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.687438ms GPU, 6.744049ms CPU, 3.08s total GPU, 3.14s total wall, 460x 
Pass: Batch: 6.693669ms GPU, 3.08s total GPU, 3.08s total wall, 460x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.228451ms GPU, 0.283915ms CPU, 0.08s total GPU, 0.12s total wall, 332x 
Pass: Batch: 0.192268ms GPU, 1.48s total GPU, 1.48s total wall, 7707x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.228258ms GPU, 0.283383ms CPU, 0.09s total GPU, 0.14s total wall, 392x 
Pass: Batch: 0.192300ms GPU, 1.50s total GPU, 1.50s total wall, 7776x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.303113ms GPU, 0.368215ms CPU, 0.17s total GPU, 0.25s total wall, 562x 
Pass: Batch: 0.265060ms GPU, 0.50s total GPU, 0.50s total wall, 1896x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.492476ms GPU, 1.558489ms CPU, 0.80s total GPU, 0.87s total wall, 534x 
Pass: Batch: 1.478401ms GPU, 0.79s total GPU, 0.79s total wall, 534x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.450682ms GPU, 8.517389ms CPU, 5.92s total GPU, 6.02s total wall, 700x 
Pass: Batch: 8.435611ms GPU, 5.90s total GPU, 5.91s total wall, 700x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.303090ms GPU, 0.368268ms CPU, 0.13s total GPU, 0.19s total wall, 428x 
Pass: Batch: 0.264742ms GPU, 0.51s total GPU, 0.51s total wall, 1909x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.492561ms GPU, 1.557402ms CPU, 0.61s total GPU, 0.67s total wall, 412x 
Pass: Batch: 1.478271ms GPU, 0.61s total GPU, 0.61s total wall, 412x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.445141ms GPU, 8.511788ms CPU, 4.64s total GPU, 4.73s total wall, 550x 
Pass: Batch: 8.437542ms GPU, 4.64s total GPU, 4.64s total wall, 550x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.303372ms GPU, 0.368592ms CPU, 0.12s total GPU, 0.18s total wall, 412x 
Pass: Batch: 0.264810ms GPU, 0.50s total GPU, 0.50s total wall, 1903x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.493121ms GPU, 1.557988ms CPU, 0.62s total GPU, 0.68s total wall, 414x 
Pass: Batch: 1.478919ms GPU, 0.61s total GPU, 0.61s total wall, 414x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.444161ms GPU, 8.511148ms CPU, 4.26s total GPU, 4.33s total wall, 504x 
Pass: Batch: 8.442724ms GPU, 4.26s total GPU, 4.26s total wall, 504x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.303992ms GPU, 0.371507ms CPU, 0.10s total GPU, 0.15s total wall, 330x 
Pass: Batch: 0.266000ms GPU, 0.50s total GPU, 0.50s total wall, 1896x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.304176ms GPU, 0.371689ms CPU, 0.10s total GPU, 0.14s total wall, 320x 
Pass: Batch: 0.266008ms GPU, 0.50s total GPU, 0.50s total wall, 1890x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.415283ms GPU, 0.480185ms CPU, 0.22s total GPU, 0.29s total wall, 520x 
Pass: Batch: 0.377189ms GPU, 0.51s total GPU, 0.51s total wall, 1352x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.053995ms GPU, 2.121030ms CPU, 1.24s total GPU, 1.33s total wall, 604x 
Pass: Batch: 2.043416ms GPU, 1.23s total GPU, 1.23s total wall, 604x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 10.986828ms GPU, 11.053759ms CPU, 11.05s total GPU, 11.20s total wall, 1006x 
Pass: Batch: 10.978135ms GPU, 11.04s total GPU, 11.04s total wall, 1006x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.413883ms GPU, 0.479239ms CPU, 0.19s total GPU, 0.25s total wall, 456x 
Pass: Batch: 0.375359ms GPU, 0.51s total GPU, 0.51s total wall, 1356x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.054555ms GPU, 2.122993ms CPU, 1.29s total GPU, 1.38s total wall, 628x 
Pass: Batch: 2.043291ms GPU, 1.28s total GPU, 1.28s total wall, 628x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 10.993542ms GPU, 11.060885ms CPU, 8.22s total GPU, 8.33s total wall, 748x 
Pass: Batch: 10.979985ms GPU, 8.21s total GPU, 8.21s total wall, 748x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.414406ms GPU, 0.479792ms CPU, 0.15s total GPU, 0.20s total wall, 360x 
Pass: Batch: 0.375430ms GPU, 0.51s total GPU, 0.51s total wall, 1356x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.055221ms GPU, 2.123011ms CPU, 0.83s total GPU, 0.89s total wall, 406x 
Pass: Batch: 2.043838ms GPU, 0.83s total GPU, 0.83s total wall, 406x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 10.992520ms GPU, 11.059608ms CPU, 7.26s total GPU, 7.35s total wall, 660x 
Pass: Batch: 10.986915ms GPU, 7.25s total GPU, 7.25s total wall, 660x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.414069ms GPU, 0.478932ms CPU, 0.18s total GPU, 0.24s total wall, 436x 
Pass: Batch: 0.375348ms GPU, 0.51s total GPU, 0.51s total wall, 1352x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.413707ms GPU, 0.478315ms CPU, 0.18s total GPU, 0.24s total wall, 438x 
Pass: Batch: 0.375347ms GPU, 0.51s total GPU, 0.51s total wall, 1359x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.256931ms GPU, 0.323956ms CPU, 0.11s total GPU, 0.17s total wall, 428x 
Pass: Batch: 0.235100ms GPU, 0.51s total GPU, 0.51s total wall, 2188x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.328007ms GPU, 1.396493ms CPU, 0.58s total GPU, 0.64s total wall, 436x 
Pass: Batch: 1.310525ms GPU, 0.57s total GPU, 0.57s total wall, 436x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.659060ms GPU, 7.727061ms CPU, 5.59s total GPU, 5.70s total wall, 730x 
Pass: Batch: 7.650969ms GPU, 5.59s total GPU, 5.59s total wall, 730x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.257999ms GPU, 0.325908ms CPU, 0.12s total GPU, 0.19s total wall, 482x 
Pass: Batch: 0.236149ms GPU, 0.52s total GPU, 0.52s total wall, 2196x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.328882ms GPU, 1.396373ms CPU, 0.50s total GPU, 0.55s total wall, 376x 
Pass: Batch: 1.310158ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.658090ms GPU, 7.725341ms CPU, 4.66s total GPU, 4.75s total wall, 608x 
Pass: Batch: 7.648030ms GPU, 4.65s total GPU, 4.65s total wall, 608x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.257061ms GPU, 0.324372ms CPU, 0.10s total GPU, 0.16s total wall, 406x 
Pass: Batch: 0.235067ms GPU, 0.52s total GPU, 0.52s total wall, 2196x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.328438ms GPU, 1.396394ms CPU, 0.48s total GPU, 0.53s total wall, 360x 
Pass: Batch: 1.309440ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.659276ms GPU, 7.727645ms CPU, 6.91s total GPU, 7.04s total wall, 902x 
Pass: Batch: 7.650638ms GPU, 6.90s total GPU, 6.90s total wall, 902x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.257524ms GPU, 0.325179ms CPU, 0.09s total GPU, 0.14s total wall, 358x 
Pass: Batch: 0.235613ms GPU, 0.51s total GPU, 0.51s total wall, 2179x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.257324ms GPU, 0.324869ms CPU, 0.12s total GPU, 0.19s total wall, 484x 
Pass: Batch: 0.235599ms GPU, 0.51s total GPU, 0.51s total wall, 2177x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.330456ms GPU, 0.409286ms CPU, 0.12s total GPU, 0.17s total wall, 352x 
Pass: Batch: 0.309050ms GPU, 0.52s total GPU, 0.52s total wall, 1669x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.660935ms GPU, 1.738176ms CPU, 1.29s total GPU, 1.41s total wall, 778x 
Pass: Batch: 1.646801ms GPU, 1.28s total GPU, 1.28s total wall, 778x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.351808ms GPU, 9.428992ms CPU, 7.11s total GPU, 7.23s total wall, 760x 
Pass: Batch: 9.344342ms GPU, 7.10s total GPU, 7.10s total wall, 760x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.331078ms GPU, 0.408920ms CPU, 0.16s total GPU, 0.23s total wall, 484x 
Pass: Batch: 0.309365ms GPU, 0.52s total GPU, 0.52s total wall, 1674x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.659546ms GPU, 1.735908ms CPU, 0.61s total GPU, 0.67s total wall, 370x 
Pass: Batch: 1.645233ms GPU, 0.61s total GPU, 0.61s total wall, 370x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.324121ms GPU, 9.403925ms CPU, 5.73s total GPU, 5.82s total wall, 614x 
Pass: Batch: 9.321198ms GPU, 5.72s total GPU, 5.72s total wall, 614x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.330468ms GPU, 0.409154ms CPU, 0.20s total GPU, 0.30s total wall, 620x 
Pass: Batch: 0.309096ms GPU, 0.52s total GPU, 0.52s total wall, 1679x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.660430ms GPU, 1.737662ms CPU, 0.65s total GPU, 0.71s total wall, 390x 
Pass: Batch: 1.646652ms GPU, 0.64s total GPU, 0.64s total wall, 390x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.333039ms GPU, 9.411801ms CPU, 5.34s total GPU, 5.43s total wall, 572x 
Pass: Batch: 9.320596ms GPU, 5.33s total GPU, 5.33s total wall, 572x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.330411ms GPU, 0.409557ms CPU, 0.17s total GPU, 0.25s total wall, 518x 
Pass: Batch: 0.309196ms GPU, 0.52s total GPU, 0.52s total wall, 1679x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.330335ms GPU, 0.409274ms CPU, 0.11s total GPU, 0.15s total wall, 318x 
Pass: Batch: 0.309110ms GPU, 1.49s total GPU, 1.49s total wall, 4833x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.440566ms GPU, 0.517116ms CPU, 0.17s total GPU, 0.23s total wall, 392x 
Pass: Batch: 0.419122ms GPU, 0.52s total GPU, 0.52s total wall, 1238x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.218790ms GPU, 2.298603ms CPU, 0.70s total GPU, 0.75s total wall, 316x 
Pass: Batch: 2.207605ms GPU, 0.70s total GPU, 0.70s total wall, 316x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.862462ms GPU, 11.940589ms CPU, 6.29s total GPU, 6.37s total wall, 530x 
Pass: Batch: 11.849529ms GPU, 6.28s total GPU, 6.28s total wall, 530x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.440825ms GPU, 0.517244ms CPU, 0.20s total GPU, 0.27s total wall, 452x 
Pass: Batch: 0.418866ms GPU, 0.52s total GPU, 0.52s total wall, 1241x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.219584ms GPU, 2.298375ms CPU, 0.73s total GPU, 0.78s total wall, 330x 
Pass: Batch: 2.207676ms GPU, 0.73s total GPU, 0.73s total wall, 330x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.869321ms GPU, 11.947070ms CPU, 9.78s total GPU, 9.91s total wall, 824x 
Pass: Batch: 11.849251ms GPU, 9.76s total GPU, 9.76s total wall, 824x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.441352ms GPU, 0.518584ms CPU, 0.19s total GPU, 0.25s total wall, 430x 
Pass: Batch: 0.419619ms GPU, 0.52s total GPU, 0.52s total wall, 1241x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.219459ms GPU, 2.298801ms CPU, 1.53s total GPU, 1.64s total wall, 690x 
Pass: Batch: 2.207538ms GPU, 1.52s total GPU, 1.52s total wall, 690x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.859930ms GPU, 11.936486ms CPU, 8.99s total GPU, 9.11s total wall, 758x 
Pass: Batch: 11.849951ms GPU, 8.98s total GPU, 8.98s total wall, 758x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.441075ms GPU, 0.517338ms CPU, 0.19s total GPU, 0.26s total wall, 436x 
Pass: Batch: 0.419426ms GPU, 0.52s total GPU, 0.52s total wall, 1238x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.441271ms GPU, 0.517580ms CPU, 0.17s total GPU, 0.22s total wall, 374x 
Pass: Batch: 0.419842ms GPU, 0.52s total GPU, 0.52s total wall, 1241x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.530021ms GPU, 1.556799ms CPU, 0.47s total GPU, 0.49s total wall, 304x 
Pass: Batch: 1.527371ms GPU, 0.52s total GPU, 0.52s total wall, 342x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 12.172151ms GPU, 12.199297ms CPU, 6.94s total GPU, 6.98s total wall, 570x 
Pass: Batch: 12.170107ms GPU, 6.94s total GPU, 6.94s total wall, 570x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 97.793065ms GPU, 97.827241ms CPU, 15.06s total GPU, 15.07s total wall, 154x 
Pass: Batch: 97.791108ms GPU, 15.06s total GPU, 15.06s total wall, 154x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.526958ms GPU, 1.555138ms CPU, 0.64s total GPU, 0.68s total wall, 416x 
Pass: Batch: 1.524258ms GPU, 0.63s total GPU, 0.63s total wall, 416x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 12.145925ms GPU, 12.174348ms CPU, 4.35s total GPU, 4.38s total wall, 358x 
Pass: Batch: 12.143161ms GPU, 4.35s total GPU, 4.35s total wall, 358x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 97.793078ms GPU, 97.826401ms CPU, 15.06s total GPU, 15.07s total wall, 154x 
Pass: Batch: 97.790936ms GPU, 15.06s total GPU, 15.06s total wall, 154x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.526976ms GPU, 1.553723ms CPU, 0.63s total GPU, 0.67s total wall, 410x 
Pass: Batch: 1.524173ms GPU, 0.62s total GPU, 0.63s total wall, 410x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 12.144806ms GPU, 12.173661ms CPU, 7.55s total GPU, 7.60s total wall, 622x 
Pass: Batch: 12.142707ms GPU, 7.55s total GPU, 7.55s total wall, 622x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 97.790430ms GPU, 97.820563ms CPU, 15.06s total GPU, 15.07s total wall, 154x 
Pass: Batch: 97.790776ms GPU, 15.06s total GPU, 15.06s total wall, 154x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.527050ms GPU, 1.554498ms CPU, 0.46s total GPU, 0.49s total wall, 302x 
Pass: Batch: 1.524223ms GPU, 0.52s total GPU, 0.52s total wall, 343x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.527021ms GPU, 1.554096ms CPU, 0.47s total GPU, 0.50s total wall, 306x 
Pass: Batch: 1.524210ms GPU, 0.52s total GPU, 0.52s total wall, 343x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 2.416554ms GPU, 2.453085ms CPU, 0.89s total GPU, 0.93s total wall, 370x 
Pass: Batch: 2.425889ms GPU, 0.90s total GPU, 0.90s total wall, 370x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 19.071284ms GPU, 19.110378ms CPU, 8.47s total GPU, 8.51s total wall, 444x 
Pass: Batch: 19.054599ms GPU, 8.46s total GPU, 8.46s total wall, 444x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 153.311489ms GPU, 153.355541ms CPU, 15.02s total GPU, 15.03s total wall, 98x 
Pass: Batch: 153.501674ms GPU, 15.04s total GPU, 15.04s total wall, 98x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 2.455271ms GPU, 2.492389ms CPU, 1.69s total GPU, 1.77s total wall, 690x 
Pass: Batch: 2.447139ms GPU, 1.69s total GPU, 1.69s total wall, 690x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 19.207727ms GPU, 19.247331ms CPU, 13.94s total GPU, 14.01s total wall, 726x 
Pass: Batch: 19.203515ms GPU, 13.94s total GPU, 13.94s total wall, 726x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 153.513974ms GPU, 153.562079ms CPU, 15.04s total GPU, 15.05s total wall, 98x 
Pass: Batch: 153.607874ms GPU, 15.05s total GPU, 15.05s total wall, 98x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 2.463577ms GPU, 2.499698ms CPU, 1.35s total GPU, 1.41s total wall, 550x 
Pass: Batch: 2.446217ms GPU, 1.35s total GPU, 1.35s total wall, 550x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 19.201502ms GPU, 19.240391ms CPU, 11.75s total GPU, 11.81s total wall, 612x 
Pass: Batch: 19.201292ms GPU, 11.75s total GPU, 11.75s total wall, 612x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 152.933103ms GPU, 152.980677ms CPU, 15.14s total GPU, 15.15s total wall, 99x 
Pass: Batch: 153.008263ms GPU, 15.15s total GPU, 15.15s total wall, 99x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 10.129644ms GPU, 10.167494ms CPU, 3.55s total GPU, 3.58s total wall, 350x 
Pass: Batch: 10.087851ms GPU, 3.53s total GPU, 3.53s total wall, 350x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 11.166995ms GPU, 11.203477ms CPU, 4.18s total GPU, 4.22s total wall, 374x 
Pass: Batch: 11.126006ms GPU, 4.16s total GPU, 4.16s total wall, 374x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 1.349069ms GPU, 1.389806ms CPU, 0.51s total GPU, 0.55s total wall, 376x 
Pass: Batch: 1.354166ms GPU, 0.53s total GPU, 0.53s total wall, 395x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 9.480075ms GPU, 9.523914ms CPU, 5.02s total GPU, 5.07s total wall, 530x 
Pass: Batch: 9.503810ms GPU, 5.04s total GPU, 5.04s total wall, 530x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 70.529571ms GPU, 70.577776ms CPU, 15.02s total GPU, 15.04s total wall, 213x 
Pass: Batch: 70.590587ms GPU, 15.04s total GPU, 15.04s total wall, 213x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 1.367614ms GPU, 1.411590ms CPU, 0.85s total GPU, 0.92s total wall, 624x 
Pass: Batch: 1.355218ms GPU, 0.85s total GPU, 0.85s total wall, 624x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 9.486524ms GPU, 9.530495ms CPU, 5.20s total GPU, 5.25s total wall, 548x 
Pass: Batch: 9.508569ms GPU, 5.21s total GPU, 5.21s total wall, 548x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 70.548423ms GPU, 70.598860ms CPU, 15.03s total GPU, 15.05s total wall, 213x 
Pass: Batch: 70.616288ms GPU, 15.04s total GPU, 15.04s total wall, 213x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 1.368293ms GPU, 1.411622ms CPU, 1.19s total GPU, 1.29s total wall, 870x 
Pass: Batch: 1.355798ms GPU, 1.18s total GPU, 1.18s total wall, 870x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 9.482818ms GPU, 9.526527ms CPU, 4.36s total GPU, 4.41s total wall, 460x 
Pass: Batch: 9.505781ms GPU, 4.37s total GPU, 4.37s total wall, 460x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 70.518427ms GPU, 70.566917ms CPU, 15.02s total GPU, 15.04s total wall, 213x 
Pass: Batch: 70.583002ms GPU, 15.03s total GPU, 15.03s total wall, 213x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.358464ms GPU, 4.400553ms CPU, 1.39s total GPU, 1.42s total wall, 318x 
Pass: Batch: 4.319103ms GPU, 1.37s total GPU, 1.37s total wall, 318x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.764923ms GPU, 4.806019ms CPU, 1.82s total GPU, 1.86s total wall, 382x 
Pass: Batch: 4.725562ms GPU, 1.81s total GPU, 1.81s total wall, 382x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.361833ms GPU, 0.376498ms CPU, 0.28s total GPU, 0.33s total wall, 768x 
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.587044ms GPU, 1.601586ms CPU, 1.47s total GPU, 1.53s total wall, 924x 
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 8.198902ms GPU, 8.214355ms CPU, 13.20s total GPU, 13.31s total wall, 1610x 
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.369670ms GPU, 0.384118ms CPU, 0.42s total GPU, 0.51s total wall, 1138x 
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.592996ms GPU, 1.607696ms CPU, 1.68s total GPU, 1.75s total wall, 1054x 
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 8.180464ms GPU, 8.195603ms CPU, 12.94s total GPU, 13.05s total wall, 1582x 
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.361474ms GPU, 0.375959ms CPU, 0.28s total GPU, 0.34s total wall, 774x 
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.585184ms GPU, 1.599438ms CPU, 1.42s total GPU, 1.48s total wall, 896x 
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 8.207470ms GPU, 8.223101ms CPU, 12.00s total GPU, 12.10s total wall, 1462x 
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 42.033359ms GPU, 42.047113ms CPU, 15.01s total GPU, 15.03s total wall, 357x 
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 43.587035ms GPU, 43.600506ms CPU, 14.99s total GPU, 15.02s total wall, 344x 
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.399394ms GPU, 0.414075ms CPU, 0.52s total GPU, 0.61s total wall, 1294x 
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.610175ms GPU, 1.624758ms CPU, 1.59s total GPU, 1.66s total wall, 990x 
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 8.315286ms GPU, 8.331361ms CPU, 13.09s total GPU, 13.20s total wall, 1574x 
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.395944ms GPU, 0.410774ms CPU, 0.48s total GPU, 0.57s total wall, 1216x 
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.618890ms GPU, 1.633929ms CPU, 1.75s total GPU, 1.82s total wall, 1080x 
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 8.321460ms GPU, 8.337675ms CPU, 12.70s total GPU, 12.80s total wall, 1526x 
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.388321ms GPU, 0.403520ms CPU, 0.44s total GPU, 0.52s total wall, 1128x 
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.617242ms GPU, 1.632355ms CPU, 1.83s total GPU, 1.91s total wall, 1134x 
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 8.286944ms GPU, 8.302629ms CPU, 12.71s total GPU, 12.82s total wall, 1534x 
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 49.990914ms GPU, 50.008079ms CPU, 15.00s total GPU, 15.02s total wall, 300x 
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 51.865639ms GPU, 51.883204ms CPU, 14.99s total GPU, 15.01s total wall, 289x 
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.833796ms GPU, 13.862604ms CPU, 12.09s total GPU, 12.16s total wall, 874x 
Pass: Batch: 13.819539ms GPU, 12.08s total GPU, 12.08s total wall, 874x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.822967ms GPU, 13.852451ms CPU, 5.75s total GPU, 5.79s total wall, 416x 
Pass: Batch: 13.819516ms GPU, 5.75s total GPU, 5.75s total wall, 416x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.774448ms GPU, 13.803555ms CPU, 7.14s total GPU, 7.18s total wall, 518x 
Pass: Batch: 13.774869ms GPU, 7.14s total GPU, 7.14s total wall, 518x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.775448ms GPU, 13.804476ms CPU, 6.94s total GPU, 6.99s total wall, 504x 
Pass: Batch: 13.774359ms GPU, 6.94s total GPU, 6.94s total wall, 504x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.775151ms GPU, 13.803462ms CPU, 5.92s total GPU, 5.96s total wall, 430x 
Pass: Batch: 13.774089ms GPU, 5.92s total GPU, 5.92s total wall, 430x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.775743ms GPU, 13.806382ms CPU, 5.81s total GPU, 5.85s total wall, 422x 
Pass: Batch: 13.774953ms GPU, 5.81s total GPU, 5.81s total wall, 422x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 55.033369ms GPU, 55.067717ms CPU, 15.02s total GPU, 15.05s total wall, 273x 
Pass: Batch: 55.030337ms GPU, 15.02s total GPU, 15.02s total wall, 273x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.094895ms GPU, 2.191955ms CPU, 1.07s total GPU, 1.15s total wall, 510x 
Pass: Batch: 2.080533ms GPU, 1.06s total GPU, 1.06s total wall, 510x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.097366ms GPU, 2.195027ms CPU, 1.20s total GPU, 1.30s total wall, 574x 
Pass: Batch: 2.077150ms GPU, 1.19s total GPU, 1.19s total wall, 574x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.090668ms GPU, 2.186291ms CPU, 0.93s total GPU, 1.00s total wall, 444x 
Pass: Batch: 2.074077ms GPU, 0.92s total GPU, 0.92s total wall, 444x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.090939ms GPU, 2.186469ms CPU, 0.74s total GPU, 0.80s total wall, 356x 
Pass: Batch: 2.075636ms GPU, 0.74s total GPU, 0.74s total wall, 356x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.605784ms GPU, 1.702603ms CPU, 0.64s total GPU, 0.71s total wall, 400x 
Pass: Batch: 1.589778ms GPU, 0.64s total GPU, 0.64s total wall, 400x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.599386ms GPU, 1.695755ms CPU, 0.63s total GPU, 0.70s total wall, 396x 
Pass: Batch: 1.582778ms GPU, 0.63s total GPU, 0.63s total wall, 396x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.851779ms GPU, 7.950495ms CPU, 4.76s total GPU, 4.86s total wall, 606x 
Pass: Batch: 7.836510ms GPU, 4.75s total GPU, 4.75s total wall, 606x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.159774ms GPU, 1.214232ms CPU, 0.46s total GPU, 0.51s total wall, 396x 
Pass: Batch: 1.142264ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.160382ms GPU, 1.214721ms CPU, 0.56s total GPU, 0.62s total wall, 480x 
Pass: Batch: 1.142274ms GPU, 0.55s total GPU, 0.55s total wall, 480x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.160280ms GPU, 1.215008ms CPU, 0.44s total GPU, 0.49s total wall, 380x 
Pass: Batch: 1.142119ms GPU, 0.52s total GPU, 0.52s total wall, 457x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.160521ms GPU, 1.215022ms CPU, 0.66s total GPU, 0.73s total wall, 568x 
Pass: Batch: 1.142620ms GPU, 0.65s total GPU, 0.65s total wall, 568x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.160621ms GPU, 1.214858ms CPU, 0.74s total GPU, 0.82s total wall, 634x 
Pass: Batch: 1.142778ms GPU, 0.72s total GPU, 0.72s total wall, 634x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.151733ms GPU, 1.207887ms CPU, 0.42s total GPU, 0.47s total wall, 368x 
Pass: Batch: 1.132827ms GPU, 0.52s total GPU, 0.52s total wall, 459x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.281377ms GPU, 4.338217ms CPU, 2.22s total GPU, 2.28s total wall, 518x 
Pass: Batch: 4.264506ms GPU, 2.21s total GPU, 2.21s total wall, 518x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491697ms GPU, 1.556198ms CPU, 0.56s total GPU, 0.61s total wall, 376x 
Pass: Batch: 1.477738ms GPU, 0.56s total GPU, 0.56s total wall, 376x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491735ms GPU, 1.556217ms CPU, 0.57s total GPU, 0.62s total wall, 382x 
Pass: Batch: 1.477536ms GPU, 0.56s total GPU, 0.56s total wall, 382x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491745ms GPU, 1.556545ms CPU, 0.51s total GPU, 0.55s total wall, 340x 
Pass: Batch: 1.477519ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491505ms GPU, 1.555773ms CPU, 0.50s total GPU, 0.55s total wall, 338x 
Pass: Batch: 1.477343ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491776ms GPU, 1.556417ms CPU, 0.59s total GPU, 0.64s total wall, 394x 
Pass: Batch: 1.477822ms GPU, 0.58s total GPU, 0.58s total wall, 394x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.484115ms GPU, 1.552389ms CPU, 0.64s total GPU, 0.70s total wall, 428x 
Pass: Batch: 1.469449ms GPU, 0.63s total GPU, 0.63s total wall, 428x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.546000ms GPU, 5.613004ms CPU, 4.50s total GPU, 4.62s total wall, 812x 
Pass: Batch: 5.535366ms GPU, 4.49s total GPU, 4.49s total wall, 812x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 19.173852ms GPU, 19.214340ms CPU, 11.54s total GPU, 11.60s total wall, 602x 
Pass: Batch: 19.201091ms GPU, 11.56s total GPU, 11.56s total wall, 602x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 19.201983ms GPU, 19.242486ms CPU, 8.99s total GPU, 9.03s total wall, 468x 
Pass: Batch: 19.194465ms GPU, 8.98s total GPU, 8.98s total wall, 468x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 19.385789ms GPU, 19.426267ms CPU, 9.03s total GPU, 9.08s total wall, 466x 
Pass: Batch: 19.388228ms GPU, 9.03s total GPU, 9.04s total wall, 466x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 28.033269ms GPU, 28.074296ms CPU, 14.97s total GPU, 15.02s total wall, 534x 
Pass: Batch: 28.019713ms GPU, 14.96s total GPU, 14.96s total wall, 534x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 56.118027ms GPU, 56.160398ms CPU, 14.98s total GPU, 15.01s total wall, 267x 
Pass: Batch: 56.132633ms GPU, 14.99s total GPU, 14.99s total wall, 267x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 69.868844ms GPU, 69.913224ms CPU, 15.02s total GPU, 15.04s total wall, 215x 
Pass: Batch: 69.673511ms GPU, 14.98s total GPU, 14.98s total wall, 215x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 76.748189ms GPU, 76.794932ms CPU, 15.04s total GPU, 15.06s total wall, 196x 
Pass: Batch: 76.730163ms GPU, 15.04s total GPU, 15.04s total wall, 196x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 9.486690ms GPU, 9.531448ms CPU, 5.01s total GPU, 5.06s total wall, 528x 
Pass: Batch: 9.522686ms GPU, 5.03s total GPU, 5.03s total wall, 528x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 9.041188ms GPU, 9.087247ms CPU, 5.19s total GPU, 5.25s total wall, 574x 
Pass: Batch: 9.039221ms GPU, 5.19s total GPU, 5.19s total wall, 574x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 9.081843ms GPU, 9.126422ms CPU, 4.63s total GPU, 4.68s total wall, 510x 
Pass: Batch: 9.106599ms GPU, 4.64s total GPU, 4.64s total wall, 510x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 10.887740ms GPU, 10.933020ms CPU, 7.47s total GPU, 7.53s total wall, 686x 
Pass: Batch: 10.906101ms GPU, 7.48s total GPU, 7.48s total wall, 686x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 14.603596ms GPU, 14.650769ms CPU, 9.87s total GPU, 9.94s total wall, 676x 
Pass: Batch: 14.602096ms GPU, 9.87s total GPU, 9.87s total wall, 676x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 13.215499ms GPU, 13.261056ms CPU, 8.11s total GPU, 8.17s total wall, 614x 
Pass: Batch: 13.208182ms GPU, 8.11s total GPU, 8.11s total wall, 614x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 38.243073ms GPU, 38.293394ms CPU, 14.99s total GPU, 15.03s total wall, 392x 
Pass: Batch: 38.281586ms GPU, 15.01s total GPU, 15.01s total wall, 392x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.854128ms GPU, 1.869336ms CPU, 2.13s total GPU, 2.21s total wall, 1148x 
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 5.124832ms GPU, 5.140178ms CPU, 8.08s total GPU, 8.18s total wall, 1576x 
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 16.226370ms GPU, 16.242752ms CPU, 14.94s total GPU, 15.00s total wall, 921x 
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 2.661420ms GPU, 2.676918ms CPU, 3.19s total GPU, 3.27s total wall, 1198x 
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 4.735937ms GPU, 4.751472ms CPU, 7.48s total GPU, 7.59s total wall, 1580x 
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 8.805466ms GPU, 8.821099ms CPU, 13.68s total GPU, 13.79s total wall, 1554x 
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 5.578776ms GPU, 5.594377ms CPU, 8.33s total GPU, 8.43s total wall, 1494x 
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 4090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    386x |   1.762 ms | 0.15% |   1.736 ms | 0.03% |   1.237T |    386x |   1.733 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    456x |  13.869 ms | 0.04% |  13.842 ms | 0.04% |   1.241T |    456x |  13.842 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    136x | 110.534 ms | 0.09% | 110.501 ms | 0.08% |   1.244T |    136x | 110.424 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    328x |   1.760 ms | 0.34% |   1.733 ms | 0.03% |   1.239T |    328x |   1.730 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    320x |  13.868 ms | 0.02% |  13.841 ms | 0.01% |   1.241T |    320x |  13.839 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    137x | 110.112 ms | 0.01% | 110.079 ms | 0.01% |   1.249T |    137x | 110.088 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    366x |   1.754 ms | 0.29% |   1.727 ms | 0.15% |   1.243T |    366x |   1.723 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    340x |  13.808 ms | 0.10% |  13.779 ms | 0.08% |   1.247T |    340x |  13.776 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    137x | 110.117 ms | 0.01% | 110.083 ms | 0.00% |   1.249T |    137x | 110.087 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    420x |   1.756 ms | 0.51% |   1.727 ms | 0.03% |   1.244T |    420x |   1.724 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    424x |   1.756 ms | 0.50% |   1.728 ms | 0.15% |   1.243T |    424x |   1.723 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    402x |   1.817 ms | 0.28% |   1.779 ms | 0.05% |   1.207T |    402x |   1.750 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    364x |  14.033 ms | 0.06% |  13.994 ms | 0.01% |   1.228T |    364x |  13.967 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    136x | 110.756 ms | 0.01% | 110.711 ms | 0.00% |   1.241T |    136x | 110.668 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    428x |   1.819 ms | 0.63% |   1.778 ms | 0.05% |   1.208T |    428x |   1.747 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    356x |  14.004 ms | 0.08% |  13.964 ms | 0.01% |   1.230T |    356x |  13.938 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    136x | 110.757 ms | 0.01% | 110.712 ms | 0.00% |   1.241T |    136x | 110.669 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    320x |   1.818 ms | 0.54% |   1.778 ms | 0.04% |   1.208T |    320x |   1.747 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    320x |  14.006 ms | 0.09% |  13.965 ms | 0.01% |   1.230T |    320x |  13.938 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    136x | 110.761 ms | 0.01% | 110.713 ms | 0.00% |   1.241T |    136x | 110.668 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    330x |   1.819 ms | 0.67% |   1.778 ms | 0.04% |   1.208T |    330x |   1.747 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    378x |   1.819 ms | 0.58% |   1.778 ms | 0.05% |   1.208T |    378x |   1.747 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    446x | 578.747 us | 2.42% | 479.596 us | 0.17% |   4.478T |   1152x | 441.123 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    602x |   2.190 ms | 0.47% |   2.094 ms | 0.17% |   8.205T |    602x |   2.081 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    868x |  11.024 ms | 0.37% |  10.926 ms | 0.36% |  12.579T |    868x |  10.936 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1018053 |     7.59e-16 |    1.24e+00 |   2147483648 |    314x |   1.992 ms | 0.47% |   1.894 ms | 0.05% |   1.134T |    314x |   1.856 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    376x |  14.437 ms | 0.08% |  14.339 ms | 0.01% |   1.198T |    376x |  14.272 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    133x | 112.923 ms | 0.01% | 112.810 ms | 0.00% |   1.218T |    133x | 112.746 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            84010273 |     7.58e-16 |    1.24e+00 |   2147483648 |    516x |   1.984 ms | 0.50% |   1.887 ms | 0.04% |   1.138T |    516x |   1.849 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    452x |  14.436 ms | 0.04% |  14.341 ms | 0.01% |   1.198T |    452x |  14.273 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    133x | 112.928 ms | 0.02% | 112.805 ms | 0.00% |   1.218T |    133x | 112.737 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  14 |     1.18e-16 |    8.31e+00 |   2147483648 |    408x |   1.985 ms | 0.48% |   1.887 ms | 0.04% |   1.138T |    408x |   1.849 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |              772006 |     1.43e-16 |    4.12e+00 |   2147483648 |    428x |   1.985 ms | 0.57% |   1.887 ms | 0.04% |   1.138T |    428x |   1.849 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    392x | 614.526 us | 2.01% | 504.242 us | 0.15% |   4.259T |   3033x | 486.146 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    372x |   2.344 ms | 0.45% |   2.235 ms | 0.11% |   7.686T |    372x |   2.222 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    588x |  11.876 ms | 0.32% |  11.764 ms | 0.30% |  11.683T |    588x |  11.767 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    364x | 616.354 us | 1.90% | 507.214 us | 0.15% |   4.234T |   1066x | 488.195 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    448x |   2.344 ms | 0.51% |   2.236 ms | 0.10% |   7.684T |    448x |   2.217 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    718x |  11.902 ms | 0.38% |  11.788 ms | 0.36% |  11.660T |    718x |  11.781 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    338x | 615.986 us | 1.67% | 506.861 us | 0.15% |   4.237T |   1066x | 487.861 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    622x |   2.346 ms | 0.50% |   2.238 ms | 0.10% |   7.677T |    622x |   2.219 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    824x |  11.893 ms | 0.36% |  11.779 ms | 0.34% |  11.668T |    824x |  11.782 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  14 |     1.18e-16 |    8.31e+00 |   2147483648 |    346x |   2.032 ms | 0.87% |   1.920 ms | 0.11% |   1.118T |    346x |   1.885 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              772006 |     1.43e-16 |    4.12e+00 |   2147483648 |    442x |   2.030 ms | 0.72% |   1.919 ms | 0.03% |   1.119T |    442x |   1.885 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    380x | 285.436 us | 3.68% | 229.286 us | 0.40% |   9.366T |   7788x | 192.079 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    416x |   1.215 ms | 0.41% |   1.161 ms | 0.17% |  14.801T |    456x |   1.143 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    490x |   6.819 ms | 0.25% |   6.763 ms | 0.21% |  20.324T |    490x |   6.764 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    446x | 282.774 us | 3.18% | 227.597 us | 0.41% |   9.435T |   7785x | 190.992 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    348x |   1.205 ms | 0.47% |   1.151 ms | 0.14% |  14.924T |    460x |   1.132 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    430x |   6.605 ms | 0.14% |   6.548 ms | 0.06% |  20.989T |    430x |   6.549 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    384x | 284.201 us | 3.28% | 228.872 us | 0.33% |   9.383T |   7707x | 192.705 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    526x |   1.210 ms | 0.76% |   1.154 ms | 0.18% |  14.881T |    526x |   1.136 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    460x |   6.744 ms | 0.20% |   6.687 ms | 0.17% |  20.552T |    460x |   6.694 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    332x | 283.915 us | 3.16% | 228.451 us | 0.33% |   9.400T |   7707x | 192.268 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    392x | 283.383 us | 3.55% | 228.258 us | 0.34% |   9.408T |   7776x | 192.300 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    562x | 368.215 us | 2.59% | 303.113 us | 0.37% |   7.085T |   1896x | 265.060 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    534x |   1.558 ms | 0.59% |   1.492 ms | 0.14% |  11.511T |    534x |   1.478 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    700x |   8.517 ms | 0.45% |   8.451 ms | 0.44% |  16.264T |    700x |   8.436 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    428x | 368.268 us | 2.66% | 303.090 us | 0.33% |   7.085T |   1909x | 264.742 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    412x |   1.557 ms | 0.54% |   1.493 ms | 0.14% |  11.510T |    412x |   1.478 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    550x |   8.512 ms | 0.39% |   8.445 ms | 0.38% |  16.274T |    550x |   8.438 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    412x | 368.592 us | 2.69% | 303.372 us | 0.41% |   7.079T |   1903x | 264.810 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    414x |   1.558 ms | 0.57% |   1.493 ms | 0.15% |  11.506T |    414x |   1.479 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    504x |   8.511 ms | 0.31% |   8.444 ms | 0.28% |  16.276T |    504x |   8.443 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    330x | 371.507 us | 3.38% | 303.992 us | 0.34% |   7.064T |   1896x | 266.000 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    320x | 371.689 us | 3.51% | 304.176 us | 0.31% |   7.060T |   1890x | 266.008 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    520x | 480.185 us | 2.30% | 415.283 us | 0.23% |   5.171T |   1352x | 377.189 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    604x |   2.121 ms | 0.55% |   2.054 ms | 0.10% |   8.364T |    604x |   2.043 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |   1006x |  11.054 ms | 0.39% |  10.987 ms | 0.38% |  12.509T |   1006x |  10.978 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    456x | 479.239 us | 2.14% | 413.883 us | 0.28% |   5.189T |   1356x | 375.359 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    628x |   2.123 ms | 0.61% |   2.055 ms | 0.10% |   8.362T |    628x |   2.043 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    748x |  11.061 ms | 0.40% |  10.994 ms | 0.39% |  12.502T |    748x |  10.980 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    360x | 479.792 us | 2.07% | 414.406 us | 0.32% |   5.182T |   1356x | 375.430 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    406x |   2.123 ms | 0.65% |   2.055 ms | 0.11% |   8.359T |    406x |   2.044 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    660x |  11.060 ms | 0.39% |  10.993 ms | 0.39% |  12.503T |    660x |  10.987 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    436x | 478.932 us | 1.87% | 414.069 us | 0.31% |   5.186T |   1352x | 375.348 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    438x | 478.315 us | 1.66% | 413.707 us | 0.24% |   5.191T |   1359x | 375.347 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    428x | 323.956 us | 3.30% | 256.931 us | 0.34% |   8.358T |   2188x | 235.100 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    436x |   1.396 ms | 0.92% |   1.328 ms | 0.16% |  12.937T |    436x |   1.311 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    730x |   7.727 ms | 0.48% |   7.659 ms | 0.47% |  17.945T |    730x |   7.651 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    482x | 325.908 us | 3.66% | 257.999 us | 0.30% |   8.324T |   2196x | 236.149 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    376x |   1.396 ms | 0.75% |   1.329 ms | 0.18% |  12.928T |    399x |   1.310 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    608x |   7.725 ms | 0.49% |   7.658 ms | 0.49% |  17.947T |    608x |   7.648 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    406x | 324.372 us | 3.49% | 257.061 us | 0.30% |   8.354T |   2196x | 235.067 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    360x |   1.396 ms | 0.79% |   1.328 ms | 0.17% |  12.932T |    400x |   1.309 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    902x |   7.728 ms | 0.46% |   7.659 ms | 0.44% |  17.944T |    902x |   7.651 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    358x | 325.179 us | 3.45% | 257.524 us | 0.41% |   8.339T |   2179x | 235.613 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    484x | 324.869 us | 3.60% | 257.324 us | 0.32% |   8.345T |   2177x | 235.599 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    352x | 409.286 us | 3.09% | 330.456 us | 0.28% |   6.499T |   1669x | 309.050 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    778x |   1.738 ms | 0.56% |   1.661 ms | 0.16% |  10.343T |    778x |   1.647 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    760x |   9.429 ms | 0.61% |   9.352 ms | 0.60% |  14.697T |    760x |   9.344 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    484x | 408.920 us | 3.05% | 331.078 us | 0.31% |   6.486T |   1674x | 309.365 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    370x |   1.736 ms | 0.53% |   1.660 ms | 0.14% |  10.352T |    370x |   1.645 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    614x |   9.404 ms | 0.42% |   9.324 ms | 0.41% |  14.740T |    614x |   9.321 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    620x | 409.154 us | 3.32% | 330.468 us | 0.31% |   6.498T |   1679x | 309.096 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    390x |   1.738 ms | 0.62% |   1.660 ms | 0.15% |  10.347T |    390x |   1.647 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    572x |   9.412 ms | 0.47% |   9.333 ms | 0.46% |  14.726T |    572x |   9.321 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    518x | 409.557 us | 3.87% | 330.411 us | 0.29% |   6.499T |   1679x | 309.196 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    318x | 409.274 us | 3.46% | 330.335 us | 0.33% |   6.501T |   4833x | 309.110 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    392x | 517.116 us | 2.03% | 440.566 us | 0.21% |   4.874T |   1238x | 419.122 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    316x |   2.299 ms | 0.56% |   2.219 ms | 0.10% |   7.743T |    316x |   2.208 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    530x |  11.941 ms | 0.39% |  11.862 ms | 0.39% |  11.586T |    530x |  11.850 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    452x | 517.244 us | 1.99% | 440.825 us | 0.28% |   4.872T |   1241x | 418.866 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    330x |   2.298 ms | 0.51% |   2.220 ms | 0.11% |   7.740T |    330x |   2.208 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    824x |  11.947 ms | 0.45% |  11.869 ms | 0.45% |  11.579T |    824x |  11.849 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    430x | 518.584 us | 2.20% | 441.352 us | 0.28% |   4.866T |   1241x | 419.619 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    690x |   2.299 ms | 0.54% |   2.219 ms | 0.10% |   7.741T |    690x |   2.208 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    758x |  11.936 ms | 0.36% |  11.860 ms | 0.36% |  11.589T |    758x |  11.850 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    436x | 517.338 us | 1.89% | 441.075 us | 0.22% |   4.869T |   1238x | 419.426 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    374x | 517.580 us | 1.83% | 441.271 us | 0.21% |   4.867T |   1241x | 419.842 us |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    304x |   1.557 ms | 0.23% |   1.530 ms | 0.03% |   1.404T |    342x |   1.527 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    570x |  12.199 ms | 0.02% |  12.172 ms | 0.00% |   1.411T |    570x |  12.170 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    154x |  97.827 ms | 0.01% |  97.793 ms | 0.00% |   1.405T |    154x |  97.791 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    416x |   1.555 ms | 0.50% |   1.527 ms | 0.03% |   1.406T |    416x |   1.524 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    358x |  12.174 ms | 0.06% |  12.146 ms | 0.01% |   1.414T |    358x |  12.143 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    154x |  97.826 ms | 0.01% |  97.793 ms | 0.00% |   1.405T |    154x |  97.791 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    410x |   1.554 ms | 0.28% |   1.527 ms | 0.06% |   1.406T |    410x |   1.524 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    622x |  12.174 ms | 0.07% |  12.145 ms | 0.01% |   1.415T |    622x |  12.143 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    154x |  97.821 ms | 0.03% |  97.790 ms | 0.03% |   1.405T |    154x |  97.791 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    302x |   1.554 ms | 0.46% |   1.527 ms | 0.03% |   1.406T |    343x |   1.524 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    306x |   1.554 ms | 0.41% |   1.527 ms | 0.03% |   1.406T |    343x |   1.524 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    370x |   2.453 ms | 0.73% |   2.417 ms | 0.74% | 888.655G |    370x |   2.426 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    444x |  19.110 ms | 0.84% |  19.071 ms | 0.84% | 900.824G |    444x |  19.055 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     98x | 153.356 ms | 0.70% | 153.311 ms | 0.70% | 896.469G |     98x | 153.502 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    690x |   2.492 ms | 0.88% |   2.455 ms | 0.88% | 874.642G |    690x |   2.447 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    726x |  19.247 ms | 0.83% |  19.208 ms | 0.83% | 894.425G |    726x |  19.204 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     98x | 153.562 ms | 0.68% | 153.514 ms | 0.68% | 895.286G |     98x | 153.608 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    550x |   2.500 ms | 0.99% |   2.464 ms | 0.99% | 871.693G |    550x |   2.446 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    612x |  19.240 ms | 0.85% |  19.202 ms | 0.85% | 894.715G |    612x |  19.201 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     99x | 152.981 ms | 0.55% | 152.933 ms | 0.55% | 898.687G |     99x | 153.008 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    350x |  10.167 ms | 0.10% |  10.130 ms | 0.06% | 212.000G |    350x |  10.088 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    374x |  11.203 ms | 0.08% |  11.167 ms | 0.07% | 192.306G |    374x |  11.126 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    376x |   1.390 ms | 0.51% |   1.349 ms | 0.41% |   1.592T |    395x |   1.354 ms |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    530x |   9.524 ms | 1.36% |   9.480 ms | 1.37% |   1.812T |    530x |   9.504 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.578 ms | 0.98% |  70.530 ms | 0.98% |   1.949T |    213x |  70.591 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    624x |   1.412 ms | 1.48% |   1.368 ms | 1.25% |   1.570T |    624x |   1.355 ms |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    548x |   9.530 ms | 1.30% |   9.487 ms | 1.30% |   1.811T |    548x |   9.509 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    213x |  70.599 ms | 0.99% |  70.548 ms | 0.99% |   1.948T |    213x |  70.616 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    870x |   1.412 ms | 1.31% |   1.368 ms | 1.08% |   1.569T |    870x |   1.356 ms |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    460x |   9.527 ms | 1.39% |   9.483 ms | 1.40% |   1.812T |    460x |   9.506 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.567 ms | 0.95% |  70.518 ms | 0.95% |   1.949T |    213x |  70.583 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    318x |   4.401 ms | 0.21% |   4.358 ms | 0.14% | 492.716G |    318x |   4.319 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    382x |   4.806 ms | 0.14% |   4.765 ms | 0.11% | 450.686G |    382x |   4.726 ms |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    768x | 376.498 us | 2.73% | 361.833 us | 2.59% |   5.935T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    924x |   1.602 ms | 0.59% |   1.587 ms | 0.56% |  10.825T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1610x |   8.214 ms | 1.10% |   8.199 ms | 1.10% |  16.763T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1138x | 384.118 us | 3.20% | 369.670 us | 3.23% |   5.809T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1054x |   1.608 ms | 0.69% |   1.593 ms | 0.67% |  10.785T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1582x |   8.196 ms | 0.53% |   8.180 ms | 0.53% |  16.801T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    774x | 375.959 us | 2.44% | 361.474 us | 2.21% |   5.941T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    896x |   1.599 ms | 0.55% |   1.585 ms | 0.52% |  10.838T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1462x |   8.223 ms | 1.32% |   8.207 ms | 1.33% |  16.746T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    357x |  42.047 ms | 0.30% |  42.033 ms | 0.30% |  51.090G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    344x |  43.601 ms | 0.33% |  43.587 ms | 0.33% |  49.269G |         |            |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1294x | 414.075 us | 4.60% | 399.394 us | 4.69% |   5.377T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    990x |   1.625 ms | 0.64% |   1.610 ms | 0.60% |  10.670T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1574x |   8.331 ms | 0.85% |   8.315 ms | 0.85% |  16.528T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1216x | 410.774 us | 4.20% | 395.944 us | 4.15% |   5.424T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1080x |   1.634 ms | 1.04% |   1.619 ms | 1.00% |  10.612T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1526x |   8.338 ms | 1.02% |   8.321 ms | 1.02% |  16.516T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1128x | 403.520 us | 3.38% | 388.321 us | 3.31% |   5.530T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1134x |   1.632 ms | 1.05% |   1.617 ms | 1.00% |  10.623T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1534x |   8.303 ms | 0.89% |   8.287 ms | 0.89% |  16.585T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    300x |  50.008 ms | 0.29% |  49.991 ms | 0.29% |  42.957G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    289x |  51.883 ms | 0.18% |  51.866 ms | 0.18% |  41.405G |         |            |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 4090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU |
|---------------|-------------------------|---------------|-------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    874x | 13.863 ms | 0.07% | 13.834 ms | 0.06% |   1.242T |    874x | 13.820 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    416x | 13.852 ms | 0.04% | 13.823 ms | 0.00% |   1.243T |    416x | 13.820 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    518x | 13.804 ms | 0.04% | 13.774 ms | 0.01% |   1.247T |    518x | 13.775 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    504x | 13.804 ms | 0.04% | 13.775 ms | 0.01% |   1.247T |    504x | 13.774 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    430x | 13.803 ms | 0.04% | 13.775 ms | 0.01% |   1.247T |    430x | 13.774 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    422x | 13.806 ms | 0.05% | 13.776 ms | 0.01% |   1.247T |    422x | 13.775 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    273x | 55.068 ms | 0.02% | 55.033 ms | 0.00% |   1.249T |    273x | 55.030 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    510x |  2.192 ms | 0.52% |  2.095 ms | 0.17% |   8.201T |    510x |  2.081 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    574x |  2.195 ms | 0.53% |  2.097 ms | 0.08% |   8.191T |    574x |  2.077 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    444x |  2.186 ms | 0.43% |  2.091 ms | 0.09% |   8.217T |    444x |  2.074 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    356x |  2.186 ms | 0.46% |  2.091 ms | 0.14% |   8.216T |    356x |  2.076 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    400x |  1.703 ms | 0.66% |  1.606 ms | 0.15% |  10.699T |    400x |  1.590 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    396x |  1.696 ms | 0.63% |  1.599 ms | 0.15% |  10.742T |    396x |  1.583 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    606x |  7.950 ms | 0.22% |  7.852 ms | 0.15% |   8.752T |    606x |  7.837 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    396x |  1.214 ms | 0.50% |  1.160 ms | 0.17% |  14.813T |    453x |  1.142 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    480x |  1.215 ms | 0.49% |  1.160 ms | 0.16% |  14.805T |    480x |  1.142 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    380x |  1.215 ms | 0.56% |  1.160 ms | 0.17% |  14.807T |    457x |  1.142 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    568x |  1.215 ms | 0.48% |  1.161 ms | 0.17% |  14.804T |    568x |  1.143 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    634x |  1.215 ms | 0.47% |  1.161 ms | 0.17% |  14.802T |    634x |  1.143 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    368x |  1.208 ms | 0.79% |  1.152 ms | 0.17% |  14.917T |    459x |  1.133 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    518x |  4.338 ms | 0.41% |  4.281 ms | 0.37% |  16.051T |    518x |  4.265 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    376x |  1.556 ms | 0.50% |  1.492 ms | 0.14% |  11.517T |    376x |  1.478 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    382x |  1.556 ms | 0.45% |  1.492 ms | 0.14% |  11.517T |    382x |  1.478 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    340x |  1.557 ms | 0.60% |  1.492 ms | 0.15% |  11.517T |    354x |  1.478 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    338x |  1.556 ms | 0.54% |  1.492 ms | 0.13% |  11.518T |    354x |  1.477 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    394x |  1.556 ms | 0.60% |  1.492 ms | 0.15% |  11.516T |    394x |  1.478 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    428x |  1.552 ms | 0.89% |  1.484 ms | 0.14% |  11.576T |    428x |  1.469 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    812x |  5.613 ms | 0.32% |  5.546 ms | 0.27% |  12.391T |    812x |  5.535 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    602x | 19.214 ms | 0.85% | 19.174 ms | 0.85% | 896.005G |    602x | 19.201 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    468x | 19.242 ms | 0.90% | 19.202 ms | 0.90% | 894.692G |    468x | 19.194 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    466x | 19.426 ms | 0.82% | 19.386 ms | 0.82% | 886.209G |    466x | 19.388 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    534x | 28.074 ms | 0.29% | 28.033 ms | 0.29% | 612.839G |    534x | 28.020 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    267x | 56.160 ms | 0.48% | 56.118 ms | 0.48% | 306.138G |    267x | 56.133 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    215x | 69.913 ms | 0.45% | 69.869 ms | 0.45% | 245.887G |    215x | 69.674 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    196x | 76.795 ms | 0.54% | 76.748 ms | 0.54% | 895.389G |    196x | 76.730 ms |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    528x |  9.531 ms | 1.41% |  9.487 ms | 1.42% |   1.811T |    528x |  9.523 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    574x |  9.087 ms | 1.79% |  9.041 ms | 1.80% |   1.900T |    574x |  9.039 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    510x |  9.126 ms | 1.42% |  9.082 ms | 1.43% |   1.892T |    510x |  9.107 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    686x | 10.933 ms | 1.07% | 10.888 ms | 1.07% |   1.578T |    686x | 10.906 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    676x | 14.651 ms | 0.84% | 14.604 ms | 0.84% |   1.176T |    676x | 14.602 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    614x | 13.261 ms | 0.98% | 13.215 ms | 0.98% |   1.300T |    614x | 13.208 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    392x | 38.293 ms | 1.04% | 38.243 ms | 1.04% |   1.797T |    392x | 38.282 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1148x |  1.869 ms | 2.16% |  1.854 ms | 2.17% |   9.266T |         |           |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1576x |  5.140 ms | 1.84% |  5.125 ms | 1.85% |   3.352T |         |           |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |    921x | 16.243 ms | 0.52% | 16.226 ms | 0.52% |   1.059T |         |           |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1198x |  2.677 ms | 1.02% |  2.661 ms | 1.01% |   6.455T |         |           |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1580x |  4.751 ms | 0.94% |  4.736 ms | 0.94% |   3.628T |         |           |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1554x |  8.821 ms | 0.52% |  8.805 ms | 0.52% |   1.951T |         |           |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1494x |  5.594 ms | 2.85% |  5.579 ms | 2.86% |  12.318T |         |           |
