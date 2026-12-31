# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96751 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.542732ms GPU, 1.559378ms CPU, 0.49s total GPU, 0.51s total wall, 316x 
Pass: Batch: 1.538126ms GPU, 0.52s total GPU, 0.52s total wall, 339x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 11.336351ms GPU, 11.354181ms CPU, 3.51s total GPU, 3.54s total wall, 310x 
Pass: Batch: 11.329860ms GPU, 3.51s total GPU, 3.51s total wall, 310x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 89.971604ms GPU, 89.990097ms CPU, 15.03s total GPU, 15.04s total wall, 167x 
Pass: Batch: 87.093459ms GPU, 14.54s total GPU, 14.54s total wall, 167x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492583ms GPU, 1.509828ms CPU, 0.55s total GPU, 0.58s total wall, 368x 
Pass: Batch: 1.487621ms GPU, 0.55s total GPU, 0.55s total wall, 368x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.961820ms GPU, 10.979155ms CPU, 3.49s total GPU, 3.51s total wall, 318x 
Pass: Batch: 10.956101ms GPU, 3.48s total GPU, 3.48s total wall, 318x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 87.017203ms GPU, 87.035463ms CPU, 15.05s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.010993ms GPU, 15.05s total GPU, 15.05s total wall, 173x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492415ms GPU, 1.509683ms CPU, 0.45s total GPU, 0.48s total wall, 302x 
Pass: Batch: 1.487781ms GPU, 0.52s total GPU, 0.52s total wall, 350x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.961822ms GPU, 10.979088ms CPU, 3.55s total GPU, 3.58s total wall, 324x 
Pass: Batch: 10.956108ms GPU, 3.55s total GPU, 3.55s total wall, 324x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 87.021053ms GPU, 87.039136ms CPU, 15.05s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.017860ms GPU, 15.05s total GPU, 15.05s total wall, 173x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492482ms GPU, 1.509587ms CPU, 0.45s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.487623ms GPU, 0.52s total GPU, 0.52s total wall, 350x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492460ms GPU, 1.509552ms CPU, 0.45s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.487534ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541332ms GPU, 1.564781ms CPU, 0.56s total GPU, 0.60s total wall, 364x 
Pass: Batch: 1.512569ms GPU, 0.55s total GPU, 0.55s total wall, 364x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.089595ms GPU, 11.112812ms CPU, 3.35s total GPU, 3.38s total wall, 302x 
Pass: Batch: 11.066056ms GPU, 3.34s total GPU, 3.34s total wall, 302x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.572389ms GPU, 87.596807ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.523116ms GPU, 15.05s total GPU, 15.05s total wall, 172x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541512ms GPU, 1.564845ms CPU, 0.48s total GPU, 0.51s total wall, 314x 
Pass: Batch: 1.512324ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.088909ms GPU, 11.112371ms CPU, 7.90s total GPU, 7.96s total wall, 712x 
Pass: Batch: 11.065519ms GPU, 7.88s total GPU, 7.88s total wall, 712x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.573468ms GPU, 87.598979ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.524811ms GPU, 15.05s total GPU, 15.05s total wall, 172x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541334ms GPU, 1.567115ms CPU, 0.46s total GPU, 0.49s total wall, 300x 
Pass: Batch: 1.512430ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.088950ms GPU, 11.112277ms CPU, 3.33s total GPU, 3.36s total wall, 300x 
Pass: Batch: 11.065112ms GPU, 3.32s total GPU, 3.32s total wall, 300x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.573626ms GPU, 87.597768ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.523828ms GPU, 15.05s total GPU, 15.05s total wall, 172x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541777ms GPU, 1.565103ms CPU, 0.55s total GPU, 0.58s total wall, 356x 
Pass: Batch: 1.512566ms GPU, 0.54s total GPU, 0.54s total wall, 356x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541921ms GPU, 1.565276ms CPU, 0.46s total GPU, 0.49s total wall, 300x 
Pass: Batch: 1.512572ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.458171ms GPU, 0.508109ms CPU, 0.16s total GPU, 0.20s total wall, 344x 
Pass: Batch: 0.421913ms GPU, 0.51s total GPU, 0.51s total wall, 1217x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.485255ms GPU, 1.535736ms CPU, 0.46s total GPU, 0.50s total wall, 310x 
Pass: Batch: 1.467444ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.053502ms GPU, 7.104676ms CPU, 2.27s total GPU, 2.31s total wall, 322x 
Pass: Batch: 7.037469ms GPU, 2.27s total GPU, 2.27s total wall, 322x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.495015ms GPU, 1.544899ms CPU, 0.66s total GPU, 0.71s total wall, 442x 
Pass: Batch: 1.461971ms GPU, 0.65s total GPU, 0.65s total wall, 442x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 11.102707ms GPU, 11.152966ms CPU, 3.53s total GPU, 3.57s total wall, 318x 
Pass: Batch: 11.035645ms GPU, 3.51s total GPU, 3.51s total wall, 318x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 87.392131ms GPU, 87.443742ms CPU, 15.03s total GPU, 15.05s total wall, 172x 
Pass: Batch: 87.301750ms GPU, 15.02s total GPU, 15.02s total wall, 172x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.494917ms GPU, 1.545035ms CPU, 0.46s total GPU, 0.49s total wall, 306x 
Pass: Batch: 1.461790ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 11.105783ms GPU, 11.156072ms CPU, 3.78s total GPU, 3.82s total wall, 340x 
Pass: Batch: 11.037539ms GPU, 3.75s total GPU, 3.75s total wall, 340x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 87.388374ms GPU, 87.441588ms CPU, 15.03s total GPU, 15.05s total wall, 172x 
Pass: Batch: 87.290066ms GPU, 15.01s total GPU, 15.01s total wall, 172x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.495008ms GPU, 1.544951ms CPU, 0.47s total GPU, 0.51s total wall, 314x 
Pass: Batch: 1.461862ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.494728ms GPU, 1.544524ms CPU, 0.51s total GPU, 0.56s total wall, 344x 
Pass: Batch: 1.462117ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.484681ms GPU, 0.540703ms CPU, 0.19s total GPU, 0.24s total wall, 392x 
Pass: Batch: 0.446748ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.549673ms GPU, 1.606580ms CPU, 0.47s total GPU, 0.51s total wall, 306x 
Pass: Batch: 1.527518ms GPU, 0.52s total GPU, 0.52s total wall, 342x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.573688ms GPU, 7.630620ms CPU, 3.01s total GPU, 3.07s total wall, 398x 
Pass: Batch: 7.554226ms GPU, 3.01s total GPU, 3.01s total wall, 398x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.485113ms GPU, 0.541010ms CPU, 0.14s total GPU, 0.18s total wall, 298x 
Pass: Batch: 0.446667ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.550498ms GPU, 1.607770ms CPU, 0.50s total GPU, 0.54s total wall, 320x 
Pass: Batch: 1.528850ms GPU, 0.52s total GPU, 0.52s total wall, 342x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.575289ms GPU, 7.631820ms CPU, 2.36s total GPU, 2.40s total wall, 312x 
Pass: Batch: 7.555315ms GPU, 2.36s total GPU, 2.36s total wall, 312x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.485205ms GPU, 0.541245ms CPU, 0.26s total GPU, 0.32s total wall, 526x 
Pass: Batch: 0.446722ms GPU, 0.52s total GPU, 0.52s total wall, 1157x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.551044ms GPU, 1.608084ms CPU, 0.47s total GPU, 0.51s total wall, 302x 
Pass: Batch: 1.528691ms GPU, 0.52s total GPU, 0.52s total wall, 342x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.575965ms GPU, 7.633297ms CPU, 2.44s total GPU, 2.48s total wall, 322x 
Pass: Batch: 7.555495ms GPU, 2.43s total GPU, 2.43s total wall, 322x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.523397ms GPU, 1.579371ms CPU, 0.54s total GPU, 0.58s total wall, 352x 
Pass: Batch: 1.486441ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.523471ms GPU, 1.579443ms CPU, 0.62s total GPU, 0.68s total wall, 410x 
Pass: Batch: 1.486511ms GPU, 0.61s total GPU, 0.61s total wall, 410x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196415ms GPU, 0.224527ms CPU, 0.08s total GPU, 0.12s total wall, 416x 
Pass: Batch: 0.162171ms GPU, 1.50s total GPU, 1.50s total wall, 9234x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.759746ms GPU, 0.789354ms CPU, 0.28s total GPU, 0.32s total wall, 372x 
Pass: Batch: 0.743154ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.204448ms GPU, 4.233795ms CPU, 1.76s total GPU, 1.81s total wall, 418x 
Pass: Batch: 4.195066ms GPU, 1.75s total GPU, 1.75s total wall, 418x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.195023ms GPU, 0.223384ms CPU, 0.07s total GPU, 0.10s total wall, 338x 
Pass: Batch: 0.160151ms GPU, 1.48s total GPU, 1.48s total wall, 9213x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.750884ms GPU, 0.780402ms CPU, 0.23s total GPU, 0.27s total wall, 312x 
Pass: Batch: 0.733311ms GPU, 0.52s total GPU, 0.52s total wall, 711x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.191994ms GPU, 4.220648ms CPU, 1.66s total GPU, 1.71s total wall, 396x 
Pass: Batch: 4.184894ms GPU, 1.66s total GPU, 1.66s total wall, 396x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196500ms GPU, 0.224302ms CPU, 0.07s total GPU, 0.11s total wall, 374x 
Pass: Batch: 0.162129ms GPU, 1.48s total GPU, 1.48s total wall, 9099x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.757022ms GPU, 0.786516ms CPU, 0.29s total GPU, 0.33s total wall, 382x 
Pass: Batch: 0.740246ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.206434ms GPU, 4.235318ms CPU, 1.40s total GPU, 1.44s total wall, 334x 
Pass: Batch: 4.198771ms GPU, 1.40s total GPU, 1.40s total wall, 334x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196775ms GPU, 0.224828ms CPU, 0.08s total GPU, 0.12s total wall, 390x 
Pass: Batch: 0.162405ms GPU, 1.48s total GPU, 1.48s total wall, 9090x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196562ms GPU, 0.224541ms CPU, 0.06s total GPU, 0.09s total wall, 316x 
Pass: Batch: 0.162474ms GPU, 1.48s total GPU, 1.48s total wall, 9090x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277441ms GPU, 0.310961ms CPU, 0.10s total GPU, 0.14s total wall, 368x 
Pass: Batch: 0.242977ms GPU, 0.51s total GPU, 0.51s total wall, 2089x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.032607ms GPU, 1.066325ms CPU, 0.32s total GPU, 0.36s total wall, 314x 
Pass: Batch: 1.011881ms GPU, 0.52s total GPU, 0.52s total wall, 514x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.453731ms GPU, 5.488275ms CPU, 1.75s total GPU, 1.78s total wall, 320x 
Pass: Batch: 5.440064ms GPU, 1.74s total GPU, 1.74s total wall, 320x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.278314ms GPU, 0.311534ms CPU, 0.09s total GPU, 0.12s total wall, 308x 
Pass: Batch: 0.243681ms GPU, 0.51s total GPU, 0.51s total wall, 2083x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031446ms GPU, 1.065668ms CPU, 0.56s total GPU, 0.62s total wall, 546x 
Pass: Batch: 1.009488ms GPU, 0.55s total GPU, 0.55s total wall, 546x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.451066ms GPU, 5.485632ms CPU, 1.92s total GPU, 1.96s total wall, 352x 
Pass: Batch: 5.436986ms GPU, 1.91s total GPU, 1.91s total wall, 352x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.278109ms GPU, 0.311499ms CPU, 0.13s total GPU, 0.18s total wall, 478x 
Pass: Batch: 0.243639ms GPU, 0.51s total GPU, 0.51s total wall, 2076x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.033420ms GPU, 1.067242ms CPU, 0.54s total GPU, 0.60s total wall, 524x 
Pass: Batch: 1.011352ms GPU, 0.53s total GPU, 0.53s total wall, 524x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.459863ms GPU, 5.494403ms CPU, 4.01s total GPU, 4.09s total wall, 734x 
Pass: Batch: 5.447911ms GPU, 4.00s total GPU, 4.00s total wall, 734x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277353ms GPU, 0.310630ms CPU, 0.11s total GPU, 0.15s total wall, 392x 
Pass: Batch: 0.242506ms GPU, 0.50s total GPU, 0.50s total wall, 2080x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.278566ms GPU, 0.311911ms CPU, 0.11s total GPU, 0.15s total wall, 390x 
Pass: Batch: 0.242647ms GPU, 0.50s total GPU, 0.50s total wall, 2081x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.400516ms GPU, 0.433929ms CPU, 0.19s total GPU, 0.25s total wall, 484x 
Pass: Batch: 0.365709ms GPU, 0.51s total GPU, 0.51s total wall, 1400x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.509295ms GPU, 1.543163ms CPU, 0.70s total GPU, 0.75s total wall, 464x 
Pass: Batch: 1.487792ms GPU, 0.69s total GPU, 0.69s total wall, 464x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.310137ms GPU, 7.343988ms CPU, 2.32s total GPU, 2.36s total wall, 318x 
Pass: Batch: 7.290835ms GPU, 2.32s total GPU, 2.32s total wall, 318x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.401124ms GPU, 0.434652ms CPU, 0.13s total GPU, 0.16s total wall, 318x 
Pass: Batch: 0.366342ms GPU, 0.51s total GPU, 0.51s total wall, 1403x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.510680ms GPU, 1.544505ms CPU, 0.69s total GPU, 0.73s total wall, 454x 
Pass: Batch: 1.489640ms GPU, 0.68s total GPU, 0.68s total wall, 454x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.308983ms GPU, 7.342990ms CPU, 4.41s total GPU, 4.48s total wall, 604x 
Pass: Batch: 7.290973ms GPU, 4.40s total GPU, 4.40s total wall, 604x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.400021ms GPU, 0.433371ms CPU, 0.17s total GPU, 0.22s total wall, 436x 
Pass: Batch: 0.365043ms GPU, 0.51s total GPU, 0.51s total wall, 1398x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.511254ms GPU, 1.544947ms CPU, 0.54s total GPU, 0.58s total wall, 358x 
Pass: Batch: 1.490543ms GPU, 0.53s total GPU, 0.53s total wall, 358x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.315061ms GPU, 7.348867ms CPU, 2.65s total GPU, 2.69s total wall, 362x 
Pass: Batch: 7.296449ms GPU, 2.64s total GPU, 2.64s total wall, 362x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.401380ms GPU, 0.434689ms CPU, 0.17s total GPU, 0.22s total wall, 428x 
Pass: Batch: 0.366515ms GPU, 0.51s total GPU, 0.51s total wall, 1401x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.401600ms GPU, 0.434903ms CPU, 0.12s total GPU, 0.15s total wall, 302x 
Pass: Batch: 0.366549ms GPU, 0.51s total GPU, 0.51s total wall, 1398x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223792ms GPU, 0.257780ms CPU, 0.07s total GPU, 0.10s total wall, 306x 
Pass: Batch: 0.187209ms GPU, 1.50s total GPU, 1.50s total wall, 8001x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.830367ms GPU, 0.865727ms CPU, 0.28s total GPU, 0.31s total wall, 334x 
Pass: Batch: 0.812526ms GPU, 0.52s total GPU, 0.52s total wall, 645x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.741914ms GPU, 4.776542ms CPU, 1.48s total GPU, 1.52s total wall, 312x 
Pass: Batch: 4.734517ms GPU, 1.48s total GPU, 1.48s total wall, 312x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.222983ms GPU, 0.256724ms CPU, 0.08s total GPU, 0.12s total wall, 372x 
Pass: Batch: 0.187193ms GPU, 0.50s total GPU, 0.50s total wall, 2689x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.830772ms GPU, 0.867207ms CPU, 0.28s total GPU, 0.32s total wall, 340x 
Pass: Batch: 0.812804ms GPU, 0.52s total GPU, 0.52s total wall, 641x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.744098ms GPU, 4.778349ms CPU, 1.58s total GPU, 1.62s total wall, 334x 
Pass: Batch: 4.737413ms GPU, 1.58s total GPU, 1.58s total wall, 334x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223002ms GPU, 0.257070ms CPU, 0.07s total GPU, 0.10s total wall, 302x 
Pass: Batch: 0.187200ms GPU, 0.50s total GPU, 0.50s total wall, 2677x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.831056ms GPU, 0.866647ms CPU, 0.36s total GPU, 0.40s total wall, 430x 
Pass: Batch: 0.813125ms GPU, 0.53s total GPU, 0.53s total wall, 646x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.743676ms GPU, 4.778374ms CPU, 2.07s total GPU, 2.12s total wall, 436x 
Pass: Batch: 4.737094ms GPU, 2.07s total GPU, 2.07s total wall, 436x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.222968ms GPU, 0.256837ms CPU, 0.07s total GPU, 0.10s total wall, 314x 
Pass: Batch: 0.187397ms GPU, 1.50s total GPU, 1.50s total wall, 7986x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223351ms GPU, 0.257129ms CPU, 0.09s total GPU, 0.14s total wall, 418x 
Pass: Batch: 0.187489ms GPU, 0.51s total GPU, 0.51s total wall, 2698x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.303707ms GPU, 0.343044ms CPU, 0.11s total GPU, 0.15s total wall, 354x 
Pass: Batch: 0.266195ms GPU, 0.51s total GPU, 0.51s total wall, 1923x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.103656ms GPU, 1.143457ms CPU, 0.35s total GPU, 0.39s total wall, 318x 
Pass: Batch: 1.082746ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.991329ms GPU, 6.031735ms CPU, 1.85s total GPU, 1.88s total wall, 308x 
Pass: Batch: 5.977324ms GPU, 1.84s total GPU, 1.84s total wall, 308x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.303544ms GPU, 0.343113ms CPU, 0.09s total GPU, 0.13s total wall, 304x 
Pass: Batch: 0.266219ms GPU, 0.51s total GPU, 0.51s total wall, 1925x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.103529ms GPU, 1.143350ms CPU, 0.36s total GPU, 0.39s total wall, 324x 
Pass: Batch: 1.082347ms GPU, 0.52s total GPU, 0.52s total wall, 483x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.991890ms GPU, 6.032340ms CPU, 1.86s total GPU, 1.89s total wall, 310x 
Pass: Batch: 5.977831ms GPU, 1.85s total GPU, 1.85s total wall, 310x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.303455ms GPU, 0.342785ms CPU, 0.17s total GPU, 0.24s total wall, 572x 
Pass: Batch: 0.266210ms GPU, 0.51s total GPU, 0.51s total wall, 1925x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.103227ms GPU, 1.143190ms CPU, 0.35s total GPU, 0.38s total wall, 314x 
Pass: Batch: 1.082468ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.992260ms GPU, 6.032660ms CPU, 3.36s total GPU, 3.42s total wall, 560x 
Pass: Batch: 5.979135ms GPU, 3.35s total GPU, 3.35s total wall, 560x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.304481ms GPU, 0.343959ms CPU, 0.09s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.266975ms GPU, 0.51s total GPU, 0.51s total wall, 1922x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.304557ms GPU, 0.343858ms CPU, 0.11s total GPU, 0.15s total wall, 352x 
Pass: Batch: 0.266979ms GPU, 0.51s total GPU, 0.51s total wall, 1911x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.426526ms GPU, 0.466093ms CPU, 0.19s total GPU, 0.24s total wall, 436x 
Pass: Batch: 0.389256ms GPU, 0.52s total GPU, 0.52s total wall, 1328x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.581673ms GPU, 1.621551ms CPU, 0.50s total GPU, 0.54s total wall, 316x 
Pass: Batch: 1.562645ms GPU, 0.52s total GPU, 0.52s total wall, 335x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.844851ms GPU, 7.884724ms CPU, 2.82s total GPU, 2.87s total wall, 360x 
Pass: Batch: 7.824472ms GPU, 2.82s total GPU, 2.82s total wall, 360x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.426193ms GPU, 0.465503ms CPU, 0.18s total GPU, 0.22s total wall, 412x 
Pass: Batch: 0.389185ms GPU, 0.52s total GPU, 0.52s total wall, 1332x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.581574ms GPU, 1.621470ms CPU, 0.50s total GPU, 0.54s total wall, 316x 
Pass: Batch: 1.562535ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.844985ms GPU, 7.884862ms CPU, 2.78s total GPU, 2.82s total wall, 354x 
Pass: Batch: 7.824589ms GPU, 2.77s total GPU, 2.77s total wall, 354x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.425952ms GPU, 0.465725ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.389176ms GPU, 0.52s total GPU, 0.52s total wall, 1330x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.581773ms GPU, 1.621619ms CPU, 0.52s total GPU, 0.55s total wall, 326x 
Pass: Batch: 1.562590ms GPU, 0.52s total GPU, 0.52s total wall, 335x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.844402ms GPU, 7.884407ms CPU, 2.67s total GPU, 2.71s total wall, 340x 
Pass: Batch: 7.823920ms GPU, 2.66s total GPU, 2.66s total wall, 340x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.426991ms GPU, 0.466510ms CPU, 0.55s total GPU, 0.70s total wall, 1294x 
Pass: Batch: 0.390060ms GPU, 0.52s total GPU, 0.52s total wall, 1323x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.428305ms GPU, 0.467641ms CPU, 0.13s total GPU, 0.16s total wall, 300x 
Pass: Batch: 0.391407ms GPU, 0.52s total GPU, 0.52s total wall, 1323x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.313053ms GPU, 1.329898ms CPU, 0.14s total GPU, 0.15s total wall, 108x 
Pass: Batch: 1.311536ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.569762ms GPU, 9.586905ms CPU, 7.66s total GPU, 7.73s total wall, 800x 
Pass: Batch: 9.566423ms GPU, 7.65s total GPU, 7.65s total wall, 800x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 76.164307ms GPU, 76.182304ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.162536ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.313200ms GPU, 1.330268ms CPU, 0.57s total GPU, 0.61s total wall, 434x 
Pass: Batch: 1.311366ms GPU, 0.57s total GPU, 0.57s total wall, 434x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.568574ms GPU, 9.585753ms CPU, 3.56s total GPU, 3.59s total wall, 372x 
Pass: Batch: 9.566415ms GPU, 3.56s total GPU, 3.56s total wall, 372x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 76.164610ms GPU, 76.183026ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.162307ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.313155ms GPU, 1.330030ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.311623ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.567094ms GPU, 9.584236ms CPU, 2.91s total GPU, 2.94s total wall, 304x 
Pass: Batch: 9.565450ms GPU, 2.91s total GPU, 2.91s total wall, 304x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 76.164082ms GPU, 76.182304ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.162572ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.313117ms GPU, 1.330030ms CPU, 0.20s total GPU, 0.21s total wall, 152x 
Pass: Batch: 1.311395ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.313164ms GPU, 1.330293ms CPU, 0.52s total GPU, 0.55s total wall, 394x 
Pass: Batch: 1.311500ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.585325ms GPU, 1.608625ms CPU, 0.67s total GPU, 0.71s total wall, 424x 
Pass: Batch: 1.558778ms GPU, 0.66s total GPU, 0.66s total wall, 424x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.038043ms GPU, 11.061562ms CPU, 3.38s total GPU, 3.41s total wall, 306x 
Pass: Batch: 11.011833ms GPU, 3.37s total GPU, 3.37s total wall, 306x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 86.741842ms GPU, 86.766365ms CPU, 15.01s total GPU, 15.02s total wall, 173x 
Pass: Batch: 87.006188ms GPU, 15.05s total GPU, 15.05s total wall, 173x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.582962ms GPU, 1.606270ms CPU, 0.47s total GPU, 0.50s total wall, 300x 
Pass: Batch: 1.556885ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.041306ms GPU, 11.064825ms CPU, 3.69s total GPU, 3.72s total wall, 334x 
Pass: Batch: 11.016319ms GPU, 3.68s total GPU, 3.68s total wall, 334x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 86.986785ms GPU, 87.012918ms CPU, 15.05s total GPU, 15.06s total wall, 173x 
Pass: Batch: 87.037209ms GPU, 15.06s total GPU, 15.06s total wall, 173x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.583364ms GPU, 1.606536ms CPU, 0.48s total GPU, 0.51s total wall, 302x 
Pass: Batch: 1.556991ms GPU, 0.52s total GPU, 0.52s total wall, 335x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.042006ms GPU, 11.065616ms CPU, 4.92s total GPU, 4.97s total wall, 446x 
Pass: Batch: 11.017832ms GPU, 4.91s total GPU, 4.91s total wall, 446x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 87.030682ms GPU, 87.055168ms CPU, 15.06s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.042531ms GPU, 15.06s total GPU, 15.06s total wall, 173x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.360910ms GPU, 8.384190ms CPU, 3.43s total GPU, 3.47s total wall, 410x 
Pass: Batch: 8.336080ms GPU, 3.42s total GPU, 3.42s total wall, 410x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 9.216349ms GPU, 9.239997ms CPU, 3.15s total GPU, 3.18s total wall, 342x 
Pass: Batch: 9.192222ms GPU, 3.14s total GPU, 3.14s total wall, 342x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.953331ms GPU, 0.978872ms CPU, 0.31s total GPU, 0.34s total wall, 326x 
Pass: Batch: 0.951201ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.237639ms GPU, 6.263355ms CPU, 2.20s total GPU, 2.22s total wall, 352x 
Pass: Batch: 6.281871ms GPU, 2.21s total GPU, 2.21s total wall, 352x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 47.938043ms GPU, 47.964458ms CPU, 15.00s total GPU, 15.03s total wall, 313x 
Pass: Batch: 48.023050ms GPU, 15.03s total GPU, 15.03s total wall, 313x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.954426ms GPU, 0.979817ms CPU, 0.29s total GPU, 0.32s total wall, 302x 
Pass: Batch: 0.952749ms GPU, 0.52s total GPU, 0.52s total wall, 542x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.267653ms GPU, 6.293395ms CPU, 2.27s total GPU, 2.30s total wall, 362x 
Pass: Batch: 6.310602ms GPU, 2.28s total GPU, 2.28s total wall, 362x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 48.052107ms GPU, 48.078439ms CPU, 14.99s total GPU, 15.02s total wall, 312x 
Pass: Batch: 48.076162ms GPU, 15.00s total GPU, 15.00s total wall, 312x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.954617ms GPU, 0.980051ms CPU, 0.35s total GPU, 0.39s total wall, 368x 
Pass: Batch: 0.952692ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.312977ms GPU, 6.338824ms CPU, 2.32s total GPU, 2.35s total wall, 368x 
Pass: Batch: 6.314377ms GPU, 2.32s total GPU, 2.32s total wall, 368x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 48.049671ms GPU, 48.075907ms CPU, 14.99s total GPU, 15.02s total wall, 312x 
Pass: Batch: 48.061122ms GPU, 15.00s total GPU, 15.00s total wall, 312x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.667276ms GPU, 4.692823ms CPU, 1.64s total GPU, 1.68s total wall, 352x 
Pass: Batch: 4.644283ms GPU, 1.63s total GPU, 1.63s total wall, 352x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 5.118866ms GPU, 5.145047ms CPU, 1.70s total GPU, 1.73s total wall, 332x 
Pass: Batch: 5.096705ms GPU, 1.69s total GPU, 1.69s total wall, 332x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.264181ms GPU, 0.276130ms CPU, 0.17s total GPU, 0.23s total wall, 628x 
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.047747ms GPU, 1.059353ms CPU, 0.81s total GPU, 0.86s total wall, 772x 
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 5.618879ms GPU, 5.631587ms CPU, 6.50s total GPU, 6.57s total wall, 1156x 
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.266637ms GPU, 0.278889ms CPU, 0.18s total GPU, 0.25s total wall, 666x 
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.055275ms GPU, 1.066382ms CPU, 0.73s total GPU, 0.78s total wall, 694x 
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 5.628620ms GPU, 5.641427ms CPU, 8.32s total GPU, 8.42s total wall, 1478x 
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.259577ms GPU, 0.271724ms CPU, 0.18s total GPU, 0.26s total wall, 710x 
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.044212ms GPU, 1.056388ms CPU, 0.75s total GPU, 0.80s total wall, 714x 
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 5.624288ms GPU, 5.636793ms CPU, 7.57s total GPU, 7.66s total wall, 1346x 
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 32.358803ms GPU, 32.371169ms CPU, 14.98s total GPU, 15.02s total wall, 463x 
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.719120ms GPU, 33.731756ms CPU, 14.97s total GPU, 15.01s total wall, 444x 
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.281780ms GPU, 0.293673ms CPU, 0.20s total GPU, 0.27s total wall, 694x 
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.070055ms GPU, 1.081827ms CPU, 0.80s total GPU, 0.85s total wall, 746x 
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 5.750317ms GPU, 5.763369ms CPU, 7.58s total GPU, 7.67s total wall, 1318x 
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.311400ms GPU, 0.322984ms CPU, 0.25s total GPU, 0.33s total wall, 802x 
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.096686ms GPU, 1.108611ms CPU, 0.81s total GPU, 0.86s total wall, 738x 
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 5.779857ms GPU, 5.793090ms CPU, 7.53s total GPU, 7.61s total wall, 1302x 
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.309553ms GPU, 0.321528ms CPU, 0.23s total GPU, 0.31s total wall, 752x 
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.095555ms GPU, 1.107288ms CPU, 0.99s total GPU, 1.05s total wall, 900x 
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 5.752434ms GPU, 5.764288ms CPU, 6.73s total GPU, 6.81s total wall, 1170x 
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.903030ms GPU, 37.914457ms CPU, 14.97s total GPU, 15.00s total wall, 395x 
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 39.393064ms GPU, 39.404269ms CPU, 14.97s total GPU, 15.00s total wall, 380x 
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.959636ms GPU, 10.976303ms CPU, 4.03s total GPU, 4.07s total wall, 368x 
Pass: Batch: 10.953773ms GPU, 4.03s total GPU, 4.03s total wall, 368x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.959945ms GPU, 10.976523ms CPU, 4.43s total GPU, 4.46s total wall, 404x 
Pass: Batch: 10.954194ms GPU, 4.43s total GPU, 4.43s total wall, 404x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.960797ms GPU, 10.977372ms CPU, 3.40s total GPU, 3.43s total wall, 310x 
Pass: Batch: 10.954385ms GPU, 3.40s total GPU, 3.40s total wall, 310x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.960261ms GPU, 10.976823ms CPU, 3.38s total GPU, 3.40s total wall, 308x 
Pass: Batch: 10.955134ms GPU, 3.37s total GPU, 3.37s total wall, 308x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.959964ms GPU, 10.976584ms CPU, 3.92s total GPU, 3.96s total wall, 358x 
Pass: Batch: 10.954778ms GPU, 3.92s total GPU, 3.92s total wall, 358x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.960295ms GPU, 10.977025ms CPU, 4.25s total GPU, 4.29s total wall, 388x 
Pass: Batch: 10.954667ms GPU, 4.25s total GPU, 4.25s total wall, 388x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 43.714674ms GPU, 43.731719ms CPU, 13.81s total GPU, 13.83s total wall, 316x 
Pass: Batch: 43.708329ms GPU, 13.81s total GPU, 13.81s total wall, 316x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.483405ms GPU, 1.533194ms CPU, 0.45s total GPU, 0.49s total wall, 304x 
Pass: Batch: 1.466593ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.484074ms GPU, 1.533755ms CPU, 0.45s total GPU, 0.48s total wall, 302x 
Pass: Batch: 1.466917ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.483318ms GPU, 1.533019ms CPU, 0.53s total GPU, 0.57s total wall, 358x 
Pass: Batch: 1.466977ms GPU, 0.53s total GPU, 0.53s total wall, 358x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.484664ms GPU, 1.534194ms CPU, 0.47s total GPU, 0.51s total wall, 316x 
Pass: Batch: 1.467721ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.094510ms GPU, 1.144124ms CPU, 0.39s total GPU, 0.43s total wall, 352x 
Pass: Batch: 1.078567ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.086245ms GPU, 1.135952ms CPU, 0.39s total GPU, 0.43s total wall, 356x 
Pass: Batch: 1.070817ms GPU, 0.52s total GPU, 0.52s total wall, 486x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.319188ms GPU, 5.368943ms CPU, 1.93s total GPU, 1.97s total wall, 362x 
Pass: Batch: 5.298991ms GPU, 1.92s total GPU, 1.92s total wall, 362x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.758602ms GPU, 0.787304ms CPU, 0.24s total GPU, 0.27s total wall, 312x 
Pass: Batch: 0.742889ms GPU, 0.52s total GPU, 0.52s total wall, 705x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.759609ms GPU, 0.789245ms CPU, 0.27s total GPU, 0.30s total wall, 350x 
Pass: Batch: 0.743322ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.760141ms GPU, 0.789786ms CPU, 0.27s total GPU, 0.31s total wall, 354x 
Pass: Batch: 0.743121ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.760274ms GPU, 0.789676ms CPU, 0.28s total GPU, 0.32s total wall, 366x 
Pass: Batch: 0.743875ms GPU, 0.52s total GPU, 0.52s total wall, 699x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.760587ms GPU, 0.790368ms CPU, 0.38s total GPU, 0.43s total wall, 502x 
Pass: Batch: 0.744005ms GPU, 0.52s total GPU, 0.52s total wall, 698x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.753152ms GPU, 0.782867ms CPU, 0.27s total GPU, 0.31s total wall, 364x 
Pass: Batch: 0.736298ms GPU, 0.52s total GPU, 0.52s total wall, 707x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.698529ms GPU, 2.727312ms CPU, 0.86s total GPU, 0.90s total wall, 320x 
Pass: Batch: 2.670214ms GPU, 0.85s total GPU, 0.85s total wall, 320x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.032196ms GPU, 1.065964ms CPU, 0.42s total GPU, 0.46s total wall, 406x 
Pass: Batch: 1.011305ms GPU, 0.52s total GPU, 0.52s total wall, 516x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.032396ms GPU, 1.066348ms CPU, 0.44s total GPU, 0.49s total wall, 428x 
Pass: Batch: 1.011139ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.032073ms GPU, 1.065888ms CPU, 0.40s total GPU, 0.44s total wall, 388x 
Pass: Batch: 1.011227ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.033652ms GPU, 1.067528ms CPU, 0.66s total GPU, 0.72s total wall, 634x 
Pass: Batch: 1.012812ms GPU, 0.64s total GPU, 0.64s total wall, 634x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.034238ms GPU, 1.068205ms CPU, 0.49s total GPU, 0.55s total wall, 478x 
Pass: Batch: 1.013610ms GPU, 0.52s total GPU, 0.52s total wall, 513x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.027861ms GPU, 1.061832ms CPU, 0.36s total GPU, 0.39s total wall, 346x 
Pass: Batch: 1.007290ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.721656ms GPU, 3.755782ms CPU, 1.79s total GPU, 1.84s total wall, 480x 
Pass: Batch: 3.700510ms GPU, 1.78s total GPU, 1.78s total wall, 480x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.042057ms GPU, 11.066380ms CPU, 3.71s total GPU, 3.74s total wall, 336x 
Pass: Batch: 11.016818ms GPU, 3.70s total GPU, 3.70s total wall, 336x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.082830ms GPU, 11.106995ms CPU, 6.34s total GPU, 6.39s total wall, 572x 
Pass: Batch: 11.059294ms GPU, 6.33s total GPU, 6.33s total wall, 572x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 11.199228ms GPU, 11.225656ms CPU, 4.99s total GPU, 5.04s total wall, 446x 
Pass: Batch: 11.175427ms GPU, 4.98s total GPU, 4.98s total wall, 446x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.265238ms GPU, 18.289601ms CPU, 8.00s total GPU, 8.04s total wall, 438x 
Pass: Batch: 18.239451ms GPU, 7.99s total GPU, 7.99s total wall, 438x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 40.332339ms GPU, 40.357132ms CPU, 14.28s total GPU, 14.31s total wall, 354x 
Pass: Batch: 40.307466ms GPU, 14.27s total GPU, 14.27s total wall, 354x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 51.175130ms GPU, 51.200048ms CPU, 14.99s total GPU, 15.02s total wall, 293x 
Pass: Batch: 51.149809ms GPU, 14.99s total GPU, 14.99s total wall, 293x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 44.341791ms GPU, 44.367329ms CPU, 14.99s total GPU, 15.01s total wall, 338x 
Pass: Batch: 44.404049ms GPU, 15.01s total GPU, 15.01s total wall, 338x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.261446ms GPU, 6.289174ms CPU, 2.23s total GPU, 2.26s total wall, 356x 
Pass: Batch: 6.307565ms GPU, 2.25s total GPU, 2.25s total wall, 356x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.240640ms GPU, 6.268057ms CPU, 2.16s total GPU, 2.19s total wall, 346x 
Pass: Batch: 6.282463ms GPU, 2.17s total GPU, 2.17s total wall, 346x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 6.307433ms GPU, 6.334939ms CPU, 2.43s total GPU, 2.47s total wall, 386x 
Pass: Batch: 6.298060ms GPU, 2.43s total GPU, 2.43s total wall, 386x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 7.927283ms GPU, 7.954754ms CPU, 2.92s total GPU, 2.95s total wall, 368x 
Pass: Batch: 7.886621ms GPU, 2.90s total GPU, 2.90s total wall, 368x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 10.981084ms GPU, 11.008599ms CPU, 3.98s total GPU, 4.00s total wall, 362x 
Pass: Batch: 10.935871ms GPU, 3.96s total GPU, 3.96s total wall, 362x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 11.637526ms GPU, 11.665135ms CPU, 4.33s total GPU, 4.36s total wall, 372x 
Pass: Batch: 11.593787ms GPU, 4.31s total GPU, 4.31s total wall, 372x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 25.455696ms GPU, 25.483547ms CPU, 12.93s total GPU, 12.97s total wall, 508x 
Pass: Batch: 25.484745ms GPU, 12.95s total GPU, 12.95s total wall, 508x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.263293ms GPU, 1.276083ms CPU, 1.04s total GPU, 1.09s total wall, 822x 
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.817478ms GPU, 3.830464ms CPU, 4.33s total GPU, 4.40s total wall, 1134x 
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 12.003076ms GPU, 12.016483ms CPU, 14.92s total GPU, 15.00s total wall, 1243x 
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.669498ms GPU, 1.682374ms CPU, 2.48s total GPU, 2.58s total wall, 1488x 
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.992288ms GPU, 3.005130ms CPU, 3.34s total GPU, 3.41s total wall, 1116x 
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.566713ms GPU, 5.579696ms CPU, 7.29s total GPU, 7.38s total wall, 1310x 
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.854071ms GPU, 3.867076ms CPU, 3.38s total GPU, 3.43s total wall, 876x 
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    316x |   1.559 ms | 0.07% |   1.543 ms | 0.06% |   1.392T |    339x |   1.538 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    310x |  11.354 ms | 0.02% |  11.336 ms | 0.01% |   1.515T |    310x |  11.330 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    167x |  89.990 ms | 0.00% |  89.972 ms | 0.00% |   1.528T |    167x |  87.093 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    368x |   1.510 ms | 0.07% |   1.493 ms | 0.06% |   1.439T |    368x |   1.488 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             4834829 |     9.29e-16 |    1.42e+00 |  17179869184 |    318x |  10.979 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    318x |  10.956 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    173x |  87.035 ms | 0.00% |  87.017 ms | 0.00% |   1.579T |    173x |  87.011 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.510 ms | 0.09% |   1.492 ms | 0.07% |   1.439T |    350x |   1.488 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    324x |  10.979 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    324x |  10.956 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.039 ms | 0.00% |  87.021 ms | 0.00% |   1.579T |    173x |  87.018 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    300x |   1.510 ms | 0.08% |   1.492 ms | 0.06% |   1.439T |    350x |   1.488 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    300x |   1.510 ms | 0.08% |   1.492 ms | 0.07% |   1.439T |    351x |   1.488 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    364x |   1.565 ms | 0.09% |   1.541 ms | 0.08% |   1.393T |    364x |   1.513 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    302x |  11.113 ms | 0.01% |  11.090 ms | 0.01% |   1.549T |    302x |  11.066 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    172x |  87.597 ms | 0.01% |  87.572 ms | 0.01% |   1.569T |    172x |  87.523 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    314x |   1.565 ms | 0.08% |   1.542 ms | 0.07% |   1.393T |    346x |   1.512 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             4834829 |     9.29e-16 |    1.42e+00 |  17179869184 |    712x |  11.112 ms | 0.01% |  11.089 ms | 0.01% |   1.549T |    712x |  11.066 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    172x |  87.599 ms | 0.01% |  87.573 ms | 0.01% |   1.569T |    172x |  87.525 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    300x |   1.567 ms | 2.71% |   1.541 ms | 0.07% |   1.393T |    346x |   1.512 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    300x |  11.112 ms | 0.01% |  11.089 ms | 0.01% |   1.549T |    300x |  11.065 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    172x |  87.598 ms | 0.01% |  87.574 ms | 0.01% |   1.569T |    172x |  87.524 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    356x |   1.565 ms | 0.08% |   1.542 ms | 0.07% |   1.393T |    356x |   1.513 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    300x |   1.565 ms | 0.10% |   1.542 ms | 0.07% |   1.393T |    346x |   1.513 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    344x | 508.109 us | 0.57% | 458.171 us | 0.33% |   4.687T |   1217x | 421.913 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    310x |   1.536 ms | 0.11% |   1.485 ms | 0.09% |  11.567T |    355x |   1.467 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    322x |   7.105 ms | 0.13% |   7.054 ms | 0.04% |  19.485T |    322x |   7.037 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1016574 |     5.92e-16 |    8.85e-01 |   2147483648 |    442x |   1.545 ms | 0.09% |   1.495 ms | 0.08% |   1.436T |    442x |   1.462 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5594309 |     1.31e-15 |    2.42e+00 |  17179869184 |    318x |  11.153 ms | 0.02% |  11.103 ms | 0.01% |   1.547T |    318x |  11.036 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.07e-15 |    2.67e+00 | 137438953472 |    172x |  87.444 ms | 0.01% |  87.392 ms | 0.01% |   1.573T |    172x |  87.302 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           243145439 |     5.92e-16 |    8.86e-01 |   2147483648 |    306x |   1.545 ms | 0.10% |   1.495 ms | 0.08% |   1.437T |    357x |   1.462 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             7101512 |     1.31e-15 |    2.34e+00 |  17179869184 |    340x |  11.156 ms | 0.02% |  11.106 ms | 0.02% |   1.547T |    340x |  11.038 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.07e-15 |    2.61e+00 | 137438953472 |    172x |  87.442 ms | 0.01% |  87.388 ms | 0.01% |   1.573T |    172x |  87.290 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  10 |     1.05e-16 |    5.67e+00 |   2147483648 |    314x |   1.545 ms | 0.08% |   1.495 ms | 0.07% |   1.436T |    357x |   1.462 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1257003 |     1.33e-16 |    2.48e+00 |   2147483648 |    344x |   1.545 ms | 0.08% |   1.495 ms | 0.07% |   1.437T |    357x |   1.462 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    392x | 540.703 us | 0.27% | 484.681 us | 0.25% |   4.431T |   1153x | 446.748 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    306x |   1.607 ms | 0.11% |   1.550 ms | 0.09% |  11.086T |    342x |   1.528 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    398x |   7.631 ms | 0.04% |   7.574 ms | 0.04% |  18.147T |    398x |   7.554 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    298x | 541.010 us | 0.25% | 485.113 us | 0.23% |   4.427T |   1153x | 446.667 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    320x |   1.608 ms | 0.12% |   1.550 ms | 0.09% |  11.080T |    342x |   1.529 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    312x |   7.632 ms | 0.04% |   7.575 ms | 0.04% |  18.143T |    312x |   7.555 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    526x | 541.245 us | 0.26% | 485.205 us | 0.24% |   4.426T |   1157x | 446.722 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    302x |   1.608 ms | 0.11% |   1.551 ms | 0.09% |  11.076T |    342x |   1.529 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    322x |   7.633 ms | 0.04% |   7.576 ms | 0.04% |  18.141T |    322x |   7.555 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  10 |     1.05e-16 |    5.67e+00 |   2147483648 |    352x |   1.579 ms | 0.10% |   1.523 ms | 0.10% |   1.410T |    352x |   1.486 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1257003 |     1.33e-16 |    2.48e+00 |   2147483648 |    410x |   1.579 ms | 0.11% |   1.523 ms | 0.10% |   1.410T |    410x |   1.487 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    416x | 224.527 us | 0.56% | 196.415 us | 0.42% |  10.933T |   9234x | 162.171 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    372x | 789.354 us | 0.20% | 759.746 us | 0.19% |  22.613T |    701x | 743.154 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    418x |   4.234 ms | 0.28% |   4.204 ms | 0.14% |  32.689T |    418x |   4.195 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    338x | 223.384 us | 0.50% | 195.023 us | 0.43% |  11.011T |   9213x | 160.151 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    312x | 780.402 us | 0.23% | 750.884 us | 0.23% |  22.880T |    711x | 733.311 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    396x |   4.221 ms | 0.05% |   4.192 ms | 0.05% |  32.786T |    396x |   4.185 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    374x | 224.302 us | 0.67% | 196.500 us | 0.40% |  10.929T |   9099x | 162.129 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    382x | 786.516 us | 0.21% | 757.022 us | 0.19% |  22.694T |    704x | 740.246 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    334x |   4.235 ms | 0.12% |   4.206 ms | 0.12% |  32.674T |    334x |   4.199 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    390x | 224.828 us | 0.52% | 196.775 us | 0.37% |  10.913T |   9090x | 162.405 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    316x | 224.541 us | 0.69% | 196.562 us | 0.39% |  10.925T |   9090x | 162.474 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    368x | 310.961 us | 0.53% | 277.441 us | 0.30% |   7.740T |   2089x | 242.977 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    314x |   1.066 ms | 0.14% |   1.033 ms | 0.13% |  16.637T |    514x |   1.012 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    320x |   5.488 ms | 0.07% |   5.454 ms | 0.06% |  25.201T |    320x |   5.440 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    308x | 311.534 us | 0.35% | 278.314 us | 0.33% |   7.716T |   2083x | 243.681 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    546x |   1.066 ms | 0.52% |   1.031 ms | 0.22% |  16.656T |    546x |   1.009 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    352x |   5.486 ms | 0.06% |   5.451 ms | 0.05% |  25.213T |    352x |   5.437 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    478x | 311.499 us | 0.62% | 278.109 us | 0.31% |   7.722T |   2076x | 243.639 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    524x |   1.067 ms | 0.21% |   1.033 ms | 0.21% |  16.624T |    524x |   1.011 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    734x |   5.494 ms | 0.05% |   5.460 ms | 0.05% |  25.173T |    734x |   5.448 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    392x | 310.630 us | 0.32% | 277.353 us | 0.28% |   7.743T |   2080x | 242.506 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    390x | 311.911 us | 0.38% | 278.566 us | 0.33% |   7.709T |   2081x | 242.647 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    484x | 433.929 us | 0.28% | 400.516 us | 0.22% |   5.362T |   1400x | 365.709 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    464x |   1.543 ms | 0.17% |   1.509 ms | 0.16% |  11.383T |    464x |   1.488 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    318x |   7.344 ms | 0.04% |   7.310 ms | 0.04% |  18.801T |    318x |   7.291 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    318x | 434.652 us | 0.28% | 401.124 us | 0.24% |   5.354T |   1403x | 366.342 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    454x |   1.545 ms | 0.15% |   1.511 ms | 0.15% |  11.372T |    454x |   1.490 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    604x |   7.343 ms | 0.04% |   7.309 ms | 0.04% |  18.804T |    604x |   7.291 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    436x | 433.371 us | 0.25% | 400.021 us | 0.20% |   5.368T |   1398x | 365.043 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    358x |   1.545 ms | 0.14% |   1.511 ms | 0.14% |  11.368T |    358x |   1.491 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    362x |   7.349 ms | 0.04% |   7.315 ms | 0.04% |  18.788T |    362x |   7.296 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    428x | 434.689 us | 0.30% | 401.380 us | 0.22% |   5.350T |   1401x | 366.515 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    302x | 434.903 us | 0.30% | 401.600 us | 0.22% |   5.347T |   1398x | 366.549 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    306x | 257.780 us | 0.55% | 223.792 us | 0.39% |   9.596T |   8001x | 187.209 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    334x | 865.727 us | 0.23% | 830.367 us | 0.23% |  20.689T |    645x | 812.526 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    312x |   4.777 ms | 0.07% |   4.742 ms | 0.07% |  28.984T |    312x |   4.735 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    372x | 256.724 us | 0.47% | 222.983 us | 0.41% |   9.631T |   2689x | 187.193 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    340x | 867.207 us | 1.11% | 830.772 us | 0.22% |  20.679T |    641x | 812.804 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    334x |   4.778 ms | 0.06% |   4.744 ms | 0.06% |  28.971T |    334x |   4.737 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    302x | 257.070 us | 0.49% | 223.002 us | 0.35% |   9.630T |   2677x | 187.200 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    430x | 866.647 us | 0.22% | 831.056 us | 0.22% |  20.672T |    646x | 813.125 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    436x |   4.778 ms | 0.07% |   4.744 ms | 0.06% |  28.973T |    436x |   4.737 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    314x | 256.837 us | 0.54% | 222.968 us | 0.42% |   9.631T |   7986x | 187.397 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    418x | 257.129 us | 0.55% | 223.351 us | 0.46% |   9.615T |   2698x | 187.489 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    354x | 343.044 us | 0.37% | 303.707 us | 0.31% |   7.071T |   1923x | 266.195 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    318x |   1.143 ms | 0.18% |   1.104 ms | 0.17% |  15.566T |    482x |   1.083 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    308x |   6.032 ms | 0.05% |   5.991 ms | 0.05% |  22.940T |    308x |   5.977 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    304x | 343.113 us | 0.68% | 303.544 us | 0.28% |   7.075T |   1925x | 266.219 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    324x |   1.143 ms | 0.18% |   1.104 ms | 0.16% |  15.568T |    483x |   1.082 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    310x |   6.032 ms | 0.05% |   5.992 ms | 0.05% |  22.937T |    310x |   5.978 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    572x | 342.785 us | 0.32% | 303.455 us | 0.27% |   7.077T |   1925x | 266.210 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    314x |   1.143 ms | 0.15% |   1.103 ms | 0.14% |  15.572T |    482x |   1.082 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    560x |   6.033 ms | 0.05% |   5.992 ms | 0.05% |  22.936T |    560x |   5.979 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    302x | 343.959 us | 0.34% | 304.481 us | 0.31% |   7.053T |   1922x | 266.975 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    352x | 343.858 us | 0.32% | 304.557 us | 0.33% |   7.051T |   1911x | 266.979 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    436x | 466.093 us | 0.49% | 426.526 us | 0.23% |   5.035T |   1328x | 389.256 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    316x |   1.622 ms | 0.11% |   1.582 ms | 0.11% |  10.862T |    335x |   1.563 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    360x |   7.885 ms | 0.04% |   7.845 ms | 0.04% |  17.520T |    360x |   7.824 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    412x | 465.503 us | 0.22% | 426.193 us | 0.19% |   5.039T |   1332x | 389.185 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    316x |   1.621 ms | 0.13% |   1.582 ms | 0.12% |  10.863T |    334x |   1.563 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    354x |   7.885 ms | 0.04% |   7.845 ms | 0.04% |  17.519T |    354x |   7.825 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |     10x | 465.725 us | 0.20% | 425.952 us | 0.00% |   5.042T |   1330x | 389.176 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    326x |   1.622 ms | 0.12% |   1.582 ms | 0.11% |  10.861T |    335x |   1.563 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    340x |   7.884 ms | 0.04% |   7.844 ms | 0.04% |  17.521T |    340x |   7.824 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |   1294x | 466.510 us | 0.30% | 426.991 us | 0.23% |   5.029T |   1323x | 390.060 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    300x | 467.641 us | 0.21% | 428.305 us | 0.18% |   5.014T |   1323x | 391.407 us |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    108x |   1.330 ms | 0.09% |   1.313 ms | 0.07% |   1.635T |    399x |   1.312 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    800x |   9.587 ms | 0.03% |   9.570 ms | 0.03% |   1.795T |    800x |   9.566 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    197x |  76.182 ms | 0.00% |  76.164 ms | 0.00% |   1.805T |    197x |  76.163 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    434x |   1.330 ms | 0.11% |   1.313 ms | 0.10% |   1.635T |    434x |   1.311 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    372x |   9.586 ms | 0.03% |   9.569 ms | 0.03% |   1.795T |    372x |   9.566 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    197x |  76.183 ms | 0.00% |  76.165 ms | 0.00% |   1.804T |    197x |  76.162 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.330 ms | 0.10% |   1.313 ms | 0.10% |   1.635T |    399x |   1.312 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    304x |   9.584 ms | 0.02% |   9.567 ms | 0.02% |   1.796T |    304x |   9.565 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    197x |  76.182 ms | 0.00% |  76.164 ms | 0.00% |   1.805T |    197x |  76.163 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    152x |   1.330 ms | 0.11% |   1.313 ms | 0.10% |   1.635T |    399x |   1.311 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    394x |   1.330 ms | 0.11% |   1.313 ms | 0.08% |   1.635T |    399x |   1.312 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    424x |   1.609 ms | 0.11% |   1.585 ms | 0.10% |   1.355T |    424x |   1.559 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    306x |  11.062 ms | 0.04% |  11.038 ms | 0.03% |   1.556T |    306x |  11.012 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  86.766 ms | 0.34% |  86.742 ms | 0.34% |   1.584T |    173x |  87.006 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    300x |   1.606 ms | 0.10% |   1.583 ms | 0.07% |   1.357T |    334x |   1.557 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    334x |  11.065 ms | 0.02% |  11.041 ms | 0.02% |   1.556T |    334x |  11.016 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    173x |  87.013 ms | 0.18% |  86.987 ms | 0.18% |   1.580T |    173x |  87.037 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.607 ms | 0.09% |   1.583 ms | 0.08% |   1.356T |    335x |   1.557 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    446x |  11.066 ms | 0.02% |  11.042 ms | 0.02% |   1.556T |    446x |  11.018 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.055 ms | 0.19% |  87.031 ms | 0.19% |   1.579T |    173x |  87.043 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    410x |   8.384 ms | 0.09% |   8.361 ms | 0.09% | 256.848G |    410x |   8.336 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    342x |   9.240 ms | 0.08% |   9.216 ms | 0.07% | 233.008G |    342x |   9.192 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    326x | 978.872 us | 0.33% | 953.331 us | 0.33% |   2.253T |    545x | 951.201 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    352x |   6.263 ms | 0.82% |   6.238 ms | 0.83% |   2.754T |    352x |   6.282 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    313x |  47.964 ms | 0.45% |  47.938 ms | 0.45% |   2.867T |    313x |  48.023 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x | 979.817 us | 0.34% | 954.426 us | 0.33% |   2.250T |    542x | 952.749 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    362x |   6.293 ms | 0.83% |   6.268 ms | 0.83% |   2.741T |    362x |   6.311 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    312x |  48.078 ms | 0.42% |  48.052 ms | 0.42% |   2.860T |    312x |  48.076 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    368x | 980.051 us | 0.34% | 954.617 us | 0.29% |   2.250T |    546x | 952.692 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    368x |   6.339 ms | 1.01% |   6.313 ms | 1.02% |   2.721T |    368x |   6.314 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    312x |  48.076 ms | 0.43% |  48.050 ms | 0.43% |   2.860T |    312x |  48.061 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    352x |   4.693 ms | 0.11% |   4.667 ms | 0.11% | 460.115G |    352x |   4.644 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    332x |   5.145 ms | 0.13% |   5.119 ms | 0.07% | 419.523G |    332x |   5.097 ms |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    628x | 276.130 us | 1.47% | 264.181 us | 1.61% |   8.129T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    772x |   1.059 ms | 0.45% |   1.048 ms | 0.46% |  16.397T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1156x |   5.632 ms | 0.32% |   5.619 ms | 0.32% |  24.460T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    666x | 278.889 us | 1.64% | 266.637 us | 1.74% |   8.054T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    694x |   1.066 ms | 0.59% |   1.055 ms | 0.59% |  16.280T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1478x |   5.641 ms | 0.32% |   5.629 ms | 0.32% |  24.418T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    710x | 271.724 us | 1.07% | 259.577 us | 1.16% |   8.273T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    714x |   1.056 ms | 0.49% |   1.044 ms | 0.48% |  16.452T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1346x |   5.637 ms | 0.32% |   5.624 ms | 0.32% |  24.437T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    463x |  32.371 ms | 0.05% |  32.359 ms | 0.05% |  66.365G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    444x |  33.732 ms | 0.04% |  33.719 ms | 0.04% |  63.687G |         |            |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    694x | 293.673 us | 0.79% | 281.780 us | 0.82% |   7.621T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    746x |   1.082 ms | 0.41% |   1.070 ms | 0.41% |  16.055T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1318x |   5.763 ms | 0.38% |   5.750 ms | 0.38% |  23.901T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    802x | 322.984 us | 1.44% | 311.400 us | 1.50% |   6.896T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    738x |   1.109 ms | 0.52% |   1.097 ms | 0.45% |  15.665T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1302x |   5.793 ms | 0.33% |   5.780 ms | 0.33% |  23.779T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    752x | 321.528 us | 1.13% | 309.553 us | 1.20% |   6.937T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    900x |   1.107 ms | 0.42% |   1.096 ms | 0.42% |  15.681T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1170x |   5.764 ms | 0.35% |   5.752 ms | 0.35% |  23.892T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    395x |  37.914 ms | 0.04% |  37.903 ms | 0.04% |  56.657G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    380x |  39.404 ms | 0.04% |  39.393 ms | 0.04% |  54.514G |         |            |

## bench_dgemm_sweep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    368x |  10.976 ms | 0.01% |  10.960 ms | 0.01% |   1.568T |    368x |  10.954 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    404x |  10.977 ms | 0.01% |  10.960 ms | 0.01% |   1.568T |    404x |  10.954 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    310x |  10.977 ms | 0.01% |  10.961 ms | 0.01% |   1.567T |    310x |  10.954 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    308x |  10.977 ms | 0.01% |  10.960 ms | 0.01% |   1.567T |    308x |  10.955 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    358x |  10.977 ms | 0.01% |  10.960 ms | 0.01% |   1.568T |    358x |  10.955 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    388x |  10.977 ms | 0.01% |  10.960 ms | 0.01% |   1.567T |    388x |  10.955 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    316x |  43.732 ms | 0.01% |  43.715 ms | 0.01% |   1.572T |    316x |  43.708 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    304x |   1.533 ms | 0.11% |   1.483 ms | 0.10% |  11.581T |    355x |   1.467 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    302x |   1.534 ms | 0.10% |   1.484 ms | 0.09% |  11.576T |    356x |   1.467 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    358x |   1.533 ms | 0.10% |   1.483 ms | 0.10% |  11.582T |    358x |   1.467 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    316x |   1.534 ms | 0.10% |   1.485 ms | 0.10% |  11.572T |    355x |   1.468 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    352x |   1.144 ms | 0.16% |   1.095 ms | 0.15% |  15.696T |    482x |   1.079 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    356x |   1.136 ms | 0.16% |   1.086 ms | 0.16% |  15.816T |    486x |   1.071 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    362x |   5.369 ms | 0.04% |   5.319 ms | 0.04% |  12.919T |    362x |   5.299 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    312x | 787.304 us | 0.22% | 758.602 us | 0.20% |  22.647T |    705x | 742.889 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    350x | 789.245 us | 0.24% | 759.609 us | 0.20% |  22.617T |    702x | 743.322 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    354x | 789.786 us | 0.21% | 760.141 us | 0.21% |  22.601T |    702x | 743.121 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    366x | 789.676 us | 0.20% | 760.274 us | 0.20% |  22.597T |    699x | 743.875 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    502x | 790.368 us | 0.19% | 760.587 us | 0.20% |  22.588T |    698x | 744.005 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    364x | 782.867 us | 0.19% | 753.152 us | 0.19% |  22.811T |    707x | 736.298 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    320x |   2.727 ms | 0.09% |   2.699 ms | 0.09% |  25.466T |    320x |   2.670 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    406x |   1.066 ms | 0.15% |   1.032 ms | 0.14% |  16.644T |    516x |   1.011 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    428x |   1.066 ms | 0.15% |   1.032 ms | 0.13% |  16.641T |    515x |   1.011 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    388x |   1.066 ms | 0.14% |   1.032 ms | 0.13% |  16.646T |    515x |   1.011 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    634x |   1.068 ms | 0.14% |   1.034 ms | 0.13% |  16.621T |    634x |   1.013 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    478x |   1.068 ms | 0.14% |   1.034 ms | 0.13% |  16.611T |    513x |   1.014 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    346x |   1.062 ms | 0.15% |   1.028 ms | 0.14% |  16.714T |    515x |   1.007 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    480x |   3.756 ms | 0.12% |   3.722 ms | 0.12% |  18.465T |    480x |   3.701 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    336x |  11.066 ms | 0.02% |  11.042 ms | 0.01% |   1.556T |    336x |  11.017 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    572x |  11.107 ms | 0.03% |  11.083 ms | 0.03% |   1.550T |    572x |  11.059 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    446x |  11.226 ms | 0.41% |  11.199 ms | 0.03% |   1.534T |    446x |  11.175 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    438x |  18.290 ms | 0.09% |  18.265 ms | 0.09% | 940.577G |    438x |  18.239 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    354x |  40.357 ms | 0.02% |  40.332 ms | 0.02% | 425.958G |    354x |  40.307 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    293x |  51.200 ms | 0.01% |  51.175 ms | 0.01% | 335.707G |    293x |  51.150 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    338x |  44.367 ms | 0.24% |  44.342 ms | 0.24% |   1.550T |    338x |  44.404 ms |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    356x |   6.289 ms | 0.80% |   6.261 ms | 0.80% |   2.744T |    356x |   6.308 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    346x |   6.268 ms | 0.68% |   6.241 ms | 0.69% |   2.753T |    346x |   6.282 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    386x |   6.335 ms | 0.51% |   6.307 ms | 0.51% |   2.724T |    386x |   6.298 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    368x |   7.955 ms | 0.12% |   7.927 ms | 0.12% |   2.167T |    368x |   7.887 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    362x |  11.009 ms | 0.05% |  10.981 ms | 0.05% |   1.564T |    362x |  10.936 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    372x |  11.665 ms | 0.05% |  11.638 ms | 0.05% |   1.476T |    372x |  11.594 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    508x |  25.484 ms | 0.40% |  25.456 ms | 0.40% |   2.700T |    508x |  25.485 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |    822x |   1.276 ms | 0.39% |   1.263 ms | 0.38% |  13.599T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1134x |   3.830 ms | 0.45% |   3.817 ms | 0.45% |   4.500T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1243x |  12.016 ms | 0.14% |  12.003 ms | 0.14% |   1.431T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1488x |   1.682 ms | 0.98% |   1.669 ms | 0.98% |  10.290T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1116x |   3.005 ms | 0.66% |   2.992 ms | 0.66% |   5.741T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1310x |   5.580 ms | 0.44% |   5.567 ms | 0.44% |   3.086T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |    876x |   3.867 ms | 0.14% |   3.854 ms | 0.13% |  17.830T |         |            |
