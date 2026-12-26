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
Run:  [1/72] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.311777ms GPU, 1.329991ms CPU, 0.52s total GPU, 0.55s total wall, 400x 
Pass: Batch: 1.307563ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [2/72] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.320290ms GPU, 10.336578ms CPU, 5.18s total GPU, 5.21s total wall, 502x 
Pass: Batch: 10.317509ms GPU, 5.18s total GPU, 5.18s total wall, 502x
Run:  [3/72] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 80.766806ms GPU, 80.785271ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.761584ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [4/72] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312768ms GPU, 1.332640ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.307758ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [5/72] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.321994ms GPU, 10.339297ms CPU, 3.57s total GPU, 3.59s total wall, 346x 
Pass: Batch: 10.317351ms GPU, 3.57s total GPU, 3.57s total wall, 346x
Run:  [6/72] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 80.763496ms GPU, 80.781693ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.754838ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [7/72] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312467ms GPU, 1.331546ms CPU, 0.50s total GPU, 0.53s total wall, 382x 
Pass: Batch: 1.307598ms GPU, 0.51s total GPU, 0.51s total wall, 392x
Run:  [8/72] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.320605ms GPU, 10.337796ms CPU, 4.17s total GPU, 4.20s total wall, 404x 
Pass: Batch: 10.316904ms GPU, 4.17s total GPU, 4.17s total wall, 404x
Run:  [9/72] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 80.762384ms GPU, 80.779978ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.753963ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [10/72] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.408133ms GPU, 0.462655ms CPU, 0.15s total GPU, 0.19s total wall, 370x 
Pass: Batch: 0.388755ms GPU, 0.51s total GPU, 0.51s total wall, 1320x
Run:  [11/72] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.484249ms GPU, 1.538227ms CPU, 0.59s total GPU, 0.63s total wall, 398x 
Pass: Batch: 1.472774ms GPU, 0.59s total GPU, 0.59s total wall, 398x
Run:  [12/72] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.316819ms GPU, 7.373427ms CPU, 2.65s total GPU, 2.69s total wall, 362x 
Pass: Batch: 7.321536ms GPU, 2.65s total GPU, 2.65s total wall, 362x
Run:  [13/72] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.411432ms GPU, 1.465479ms CPU, 0.64s total GPU, 0.68s total wall, 450x 
Pass: Batch: 1.387342ms GPU, 0.62s total GPU, 0.62s total wall, 450x
Run:  [14/72] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.244339ms GPU, 10.298595ms CPU, 4.69s total GPU, 4.74s total wall, 458x 
Pass: Batch: 10.201784ms GPU, 4.67s total GPU, 4.67s total wall, 458x
Run:  [15/72] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 80.868227ms GPU, 80.925718ms CPU, 15.04s total GPU, 15.06s total wall, 186x 
Pass: Batch: 80.805705ms GPU, 15.03s total GPU, 15.03s total wall, 186x
Run:  [16/72] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.410174ms GPU, 1.464201ms CPU, 0.49s total GPU, 0.53s total wall, 348x 
Pass: Batch: 1.387490ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [17/72] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.244505ms GPU, 10.298894ms CPU, 3.63s total GPU, 3.66s total wall, 354x 
Pass: Batch: 10.202693ms GPU, 3.61s total GPU, 3.61s total wall, 354x
Run:  [18/72] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 80.862851ms GPU, 80.920926ms CPU, 15.04s total GPU, 15.06s total wall, 186x 
Pass: Batch: 80.796563ms GPU, 15.03s total GPU, 15.03s total wall, 186x
Run:  [19/72] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174274ms GPU, 0.202881ms CPU, 0.09s total GPU, 0.14s total wall, 538x 
Pass: Batch: 0.154305ms GPU, 1.50s total GPU, 1.50s total wall, 9714x
Run:  [20/72] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747173ms GPU, 0.777448ms CPU, 0.24s total GPU, 0.27s total wall, 322x 
Pass: Batch: 0.736756ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [21/72] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.417895ms GPU, 4.449422ms CPU, 1.67s total GPU, 1.71s total wall, 378x 
Pass: Batch: 4.472681ms GPU, 1.69s total GPU, 1.69s total wall, 378x
Run:  [22/72] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.172691ms GPU, 0.200694ms CPU, 0.06s total GPU, 0.08s total wall, 326x 
Pass: Batch: 0.151626ms GPU, 1.46s total GPU, 1.46s total wall, 9648x
Run:  [23/72] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.716765ms GPU, 0.746220ms CPU, 0.23s total GPU, 0.26s total wall, 318x 
Pass: Batch: 0.706090ms GPU, 0.52s total GPU, 0.52s total wall, 732x
Run:  [24/72] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.972492ms GPU, 4.003975ms CPU, 1.58s total GPU, 1.62s total wall, 398x 
Pass: Batch: 3.970623ms GPU, 1.58s total GPU, 1.58s total wall, 398x
Run:  [25/72] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174202ms GPU, 0.203039ms CPU, 0.06s total GPU, 0.09s total wall, 364x 
Pass: Batch: 0.153319ms GPU, 1.46s total GPU, 1.46s total wall, 9546x
Run:  [26/72] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.741053ms GPU, 0.770683ms CPU, 0.32s total GPU, 0.36s total wall, 432x 
Pass: Batch: 0.729783ms GPU, 0.52s total GPU, 0.52s total wall, 709x
Run:  [27/72] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.277944ms GPU, 4.309237ms CPU, 1.63s total GPU, 1.67s total wall, 382x 
Pass: Batch: 4.320260ms GPU, 1.65s total GPU, 1.65s total wall, 382x
Run:  [28/72] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.279475ms GPU, 1.295757ms CPU, 0.39s total GPU, 0.41s total wall, 302x 
Pass: Batch: 1.277737ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [29/72] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.088404ms GPU, 9.104779ms CPU, 3.71s total GPU, 3.73s total wall, 408x 
Pass: Batch: 9.086640ms GPU, 3.71s total GPU, 3.71s total wall, 408x
Run:  [30/72] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.434382ms GPU, 70.451214ms CPU, 15.00s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.437710ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [31/72] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.279587ms GPU, 1.295813ms CPU, 0.39s total GPU, 0.42s total wall, 308x 
Pass: Batch: 1.277784ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [32/72] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.089370ms GPU, 9.105805ms CPU, 2.91s total GPU, 2.93s total wall, 320x 
Pass: Batch: 9.086816ms GPU, 2.91s total GPU, 2.91s total wall, 320x
Run:  [33/72] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.435777ms GPU, 70.452695ms CPU, 15.00s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.438516ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [34/72] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.279447ms GPU, 1.295591ms CPU, 0.38s total GPU, 0.40s total wall, 300x 
Pass: Batch: 1.277772ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [35/72] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.089027ms GPU, 9.105423ms CPU, 2.98s total GPU, 3.00s total wall, 328x 
Pass: Batch: 9.087582ms GPU, 2.98s total GPU, 2.98s total wall, 328x
Run:  [36/72] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 70.441446ms GPU, 70.458330ms CPU, 15.00s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.439669ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [37/72] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.619841ms GPU, 1.641343ms CPU, 0.82s total GPU, 0.85s total wall, 504x 
Pass: Batch: 1.616052ms GPU, 0.81s total GPU, 0.81s total wall, 504x
Run:  [38/72] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.690282ms GPU, 11.712143ms CPU, 3.72s total GPU, 3.74s total wall, 318x 
Pass: Batch: 11.696860ms GPU, 3.72s total GPU, 3.72s total wall, 318x
Run:  [39/72] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 92.036356ms GPU, 92.059309ms CPU, 15.00s total GPU, 15.01s total wall, 163x 
Pass: Batch: 92.369601ms GPU, 15.06s total GPU, 15.06s total wall, 163x
Run:  [40/72] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.635669ms GPU, 1.657548ms CPU, 0.85s total GPU, 0.89s total wall, 522x 
Pass: Batch: 1.628406ms GPU, 0.85s total GPU, 0.85s total wall, 522x
Run:  [41/72] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.764605ms GPU, 11.786627ms CPU, 3.74s total GPU, 3.76s total wall, 318x 
Pass: Batch: 11.767909ms GPU, 3.74s total GPU, 3.74s total wall, 318x
Run:  [42/72] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 92.699044ms GPU, 92.721794ms CPU, 15.02s total GPU, 15.03s total wall, 162x 
Pass: Batch: 92.952318ms GPU, 15.06s total GPU, 15.06s total wall, 162x
Run:  [43/72] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.638042ms GPU, 1.659734ms CPU, 0.75s total GPU, 0.78s total wall, 458x 
Pass: Batch: 1.630835ms GPU, 0.75s total GPU, 0.75s total wall, 458x
Run:  [44/72] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.792404ms GPU, 11.814255ms CPU, 3.87s total GPU, 3.89s total wall, 328x 
Pass: Batch: 11.797471ms GPU, 3.87s total GPU, 3.87s total wall, 328x
Run:  [45/72] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 92.989758ms GPU, 93.012427ms CPU, 15.06s total GPU, 15.07s total wall, 162x 
Pass: Batch: 93.130655ms GPU, 15.09s total GPU, 15.09s total wall, 162x
Run:  [46/72] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 1.663713ms GPU, 1.685379ms CPU, 0.82s total GPU, 0.85s total wall, 492x 
Pass: Batch: 1.656002ms GPU, 0.81s total GPU, 0.81s total wall, 492x
Run:  [47/72] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 11.980348ms GPU, 12.002475ms CPU, 4.10s total GPU, 4.12s total wall, 342x 
Pass: Batch: 11.988607ms GPU, 4.10s total GPU, 4.10s total wall, 342x
Run:  [48/72] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 94.730863ms GPU, 94.753338ms CPU, 15.06s total GPU, 15.07s total wall, 159x 
Pass: Batch: 94.815135ms GPU, 15.08s total GPU, 15.08s total wall, 159x
Run:  [49/72] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 1.663125ms GPU, 1.684713ms CPU, 0.72s total GPU, 0.75s total wall, 434x 
Pass: Batch: 1.657612ms GPU, 0.72s total GPU, 0.72s total wall, 434x
Run:  [50/72] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 11.989652ms GPU, 12.011679ms CPU, 3.98s total GPU, 4.00s total wall, 332x 
Pass: Batch: 12.001713ms GPU, 3.98s total GPU, 3.98s total wall, 332x
Run:  [51/72] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 94.827950ms GPU, 94.850470ms CPU, 15.08s total GPU, 15.09s total wall, 159x 
Pass: Batch: 94.902467ms GPU, 15.09s total GPU, 15.09s total wall, 159x
Run:  [52/72] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64_Pure]
Pass: Cold: 1.662956ms GPU, 1.684927ms CPU, 0.73s total GPU, 0.76s total wall, 436x 
Pass: Batch: 1.656882ms GPU, 0.72s total GPU, 0.72s total wall, 436x
Run:  [53/72] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64_Pure]
Pass: Cold: 11.990605ms GPU, 12.012527ms CPU, 3.98s total GPU, 4.00s total wall, 332x 
Pass: Batch: 11.997691ms GPU, 3.98s total GPU, 3.98s total wall, 332x
Run:  [54/72] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64_Pure]
Pass: Cold: 94.741985ms GPU, 94.764633ms CPU, 15.06s total GPU, 15.07s total wall, 159x 
Pass: Batch: 94.807868ms GPU, 15.07s total GPU, 15.07s total wall, 159x
Run:  [55/72] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.904353ms GPU, 0.929329ms CPU, 0.48s total GPU, 0.52s total wall, 526x 
Pass: Batch: 0.929084ms GPU, 0.52s total GPU, 0.52s total wall, 555x
Run:  [56/72] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.984963ms GPU, 7.010143ms CPU, 2.39s total GPU, 2.41s total wall, 342x 
Pass: Batch: 7.040972ms GPU, 2.41s total GPU, 2.41s total wall, 342x
Run:  [57/72] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 54.466214ms GPU, 54.492009ms CPU, 15.03s total GPU, 15.05s total wall, 276x 
Pass: Batch: 54.501191ms GPU, 15.04s total GPU, 15.04s total wall, 276x
Run:  [58/72] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.904278ms GPU, 0.929226ms CPU, 0.49s total GPU, 0.53s total wall, 538x 
Pass: Batch: 0.928778ms GPU, 0.51s total GPU, 0.51s total wall, 554x
Run:  [59/72] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.986408ms GPU, 7.011645ms CPU, 2.45s total GPU, 2.47s total wall, 350x 
Pass: Batch: 7.041824ms GPU, 2.46s total GPU, 2.46s total wall, 350x
Run:  [60/72] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 54.423496ms GPU, 54.449249ms CPU, 15.02s total GPU, 15.04s total wall, 276x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (275 < 276)
Pass: Batch: 54.574545ms GPU, 15.01s total GPU, 15.01s total wall, 275x
Run:  [61/72] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.903670ms GPU, 0.928299ms CPU, 0.46s total GPU, 0.49s total wall, 504x 
Pass: Batch: 0.928892ms GPU, 0.51s total GPU, 0.51s total wall, 553x
Run:  [62/72] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.980826ms GPU, 7.006055ms CPU, 2.64s total GPU, 2.66s total wall, 378x 
Pass: Batch: 7.037064ms GPU, 2.66s total GPU, 2.66s total wall, 378x
Run:  [63/72] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 54.434385ms GPU, 54.459828ms CPU, 15.02s total GPU, 15.04s total wall, 276x 
Pass: Batch: 54.496511ms GPU, 15.04s total GPU, 15.04s total wall, 276x
Run:  [64/72] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.257968ms GPU, 0.269098ms CPU, 0.16s total GPU, 0.20s total wall, 608x 
Run:  [65/72] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.045701ms GPU, 1.057186ms CPU, 1.08s total GPU, 1.14s total wall, 1034x 
Run:  [66/72] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 6.225404ms GPU, 6.237046ms CPU, 6.57s total GPU, 6.63s total wall, 1056x 
Run:  [67/72] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.256913ms GPU, 0.268359ms CPU, 0.17s total GPU, 0.23s total wall, 678x 
Run:  [68/72] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.050889ms GPU, 1.062368ms CPU, 1.11s total GPU, 1.17s total wall, 1052x 
Run:  [69/72] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 6.237117ms GPU, 6.248650ms CPU, 6.34s total GPU, 6.39s total wall, 1016x 
Run:  [70/72] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.258895ms GPU, 0.269791ms CPU, 0.15s total GPU, 0.19s total wall, 562x 
Run:  [71/72] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.048693ms GPU, 1.060197ms CPU, 1.03s total GPU, 1.08s total wall, 980x 
Run:  [72/72] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 6.227365ms GPU, 6.239099ms CPU, 7.32s total GPU, 7.39s total wall, 1176x 
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|-------------|------------|---------------------|--------------|--------------|---------|------------|-------|------------|-------|---------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |          no |         no |            17346010 |     5.42e-16 |   2147483648 |    400x |   1.330 ms | 0.14% |   1.312 ms | 0.10% |  1.637T |    400x |   1.308 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    502x |  10.337 ms | 0.02% |  10.320 ms | 0.02% |  1.665T |    502x |  10.318 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    186x |  80.785 ms | 0.01% |  80.767 ms | 0.01% |  1.702T |    186x |  80.762 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |          no |         no |             1472315 |     5.42e-16 |   2147483648 |     10x |   1.333 ms | 0.13% |   1.313 ms | 0.00% |  1.636T |    399x |   1.308 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |         yes |         no |             5594309 |     1.51e-15 |  17179869184 |    346x |  10.339 ms | 0.02% |  10.322 ms | 0.02% |  1.664T |    346x |  10.317 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |         yes |         no |          2570304580 |     2.14e-15 | 137438953472 |    186x |  80.782 ms | 0.01% |  80.763 ms | 0.01% |  1.702T |    186x |  80.755 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |          no |         no |            17346010 |     5.42e-16 |   2147483648 |    382x |   1.332 ms | 0.15% |   1.312 ms | 0.11% |  1.636T |    392x |   1.308 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    404x |  10.338 ms | 0.02% |  10.321 ms | 0.02% |  1.665T |    404x |  10.317 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    186x |  80.780 ms | 0.01% |  80.762 ms | 0.01% |  1.702T |    186x |  80.754 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |          no |         no |                   1 |     8.11e-17 |   2147483648 |    370x | 462.655 us | 1.59% | 408.133 us | 0.38% |  5.262T |   1320x | 388.755 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |          no |         no |                   1 |     8.14e-17 |  17179869184 |    398x |   1.538 ms | 0.30% |   1.484 ms | 0.16% | 11.575T |    398x |   1.473 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |          no |         no |                   1 |     8.11e-17 | 137438953472 |    362x |   7.373 ms | 0.11% |   7.317 ms | 0.09% | 18.784T |    362x |   7.322 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |          no |         no |             8095941 |     6.22e-16 |   2147483648 |    450x |   1.465 ms | 0.35% |   1.411 ms | 0.21% |  1.521T |    450x |   1.387 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |          no |         no |             5359117 |     1.34e-15 |  17179869184 |    458x |  10.299 ms | 0.04% |  10.244 ms | 0.02% |  1.677T |    458x |  10.202 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |          no |         no |          2570304580 |     2.08e-15 | 137438953472 |    186x |  80.926 ms | 0.01% |  80.868 ms | 0.01% |  1.700T |    186x |  80.806 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |          no |         no |           201202399 |     6.22e-16 |   2147483648 |    348x |   1.464 ms | 0.27% |   1.410 ms | 0.11% |  1.523T |    376x |   1.387 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |          no |         no |            60174102 |     1.34e-15 |  17179869184 |    354x |  10.299 ms | 0.06% |  10.245 ms | 0.02% |  1.677T |    354x |  10.203 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |          no |         no |            95100722 |     2.08e-15 | 137438953472 |    186x |  80.921 ms | 0.01% |  80.863 ms | 0.01% |  1.700T |    186x |  80.797 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |          no |         no |                   1 |     8.11e-17 |   2147483648 |    538x | 202.881 us | 1.00% | 174.274 us | 0.42% | 12.322T |   9714x | 154.305 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |          no |         no |                   1 |     8.14e-17 |  17179869184 |    322x | 777.448 us | 0.36% | 747.173 us | 0.23% | 22.993T |    703x | 736.756 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |          no |         no |                   1 |     8.11e-17 | 137438953472 |    378x |   4.449 ms | 1.06% |   4.418 ms | 1.07% | 31.110T |    378x |   4.473 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9243411288377933196 |     9.84e-01 |   2147483648 |    326x | 200.694 us | 0.66% | 172.691 us | 0.43% | 12.435T |   9648x | 151.626 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9248276354413888817 |     9.85e-01 |  17179869184 |    318x | 746.220 us | 0.32% | 716.765 us | 0.21% | 23.969T |    732x | 706.090 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9252964132471780675 |     9.84e-01 | 137438953472 |    398x |   4.004 ms | 0.10% |   3.972 ms | 0.09% | 34.598T |    398x |   3.971 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9246187972787185227 |     5.18e-01 |   2147483648 |    364x | 203.039 us | 1.01% | 174.202 us | 0.46% | 12.328T |   9546x | 153.319 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9252289866639139094 |     5.18e-01 |  17179869184 |    432x | 770.683 us | 0.34% | 741.053 us | 0.21% | 23.183T |    709x | 729.783 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9256933786363036165 |     5.18e-01 | 137438953472 |    382x |   4.309 ms | 0.70% |   4.278 ms | 0.70% | 32.127T |    382x |   4.320 ms |
| 1024 |   Uniform |             Native_FP64 |         yes |         no |           125136847 |     1.07e-15 |   2147483648 |    302x |   1.296 ms | 0.16% |   1.279 ms | 0.12% |  1.678T |    410x |   1.278 ms |
| 2048 |   Uniform |             Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    408x |   9.105 ms | 0.03% |   9.088 ms | 0.02% |  1.890T |    408x |   9.087 ms |
| 4096 |   Uniform |             Native_FP64 |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    213x |  70.451 ms | 0.01% |  70.434 ms | 0.01% |  1.951T |    213x |  70.438 ms |
| 1024 | WideRange |             Native_FP64 |         yes |         no |             1976839 |     1.07e-15 |   2147483648 |    308x |   1.296 ms | 0.12% |   1.280 ms | 0.09% |  1.678T |    409x |   1.278 ms |
| 2048 | WideRange |             Native_FP64 |         yes |         no |             5594309 |     1.51e-15 |  17179869184 |    320x |   9.106 ms | 0.03% |   9.089 ms | 0.02% |  1.890T |    320x |   9.087 ms |
| 4096 | WideRange |             Native_FP64 |         yes |         no |          2570304580 |     2.14e-15 | 137438953472 |    213x |  70.453 ms | 0.01% |  70.436 ms | 0.01% |  1.951T |    213x |  70.439 ms |
| 1024 | DiagScale |             Native_FP64 |         yes |         no |           125136847 |     1.07e-15 |   2147483648 |    300x |   1.296 ms | 0.13% |   1.279 ms | 0.09% |  1.678T |    410x |   1.278 ms |
| 2048 | DiagScale |             Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    328x |   9.105 ms | 0.03% |   9.089 ms | 0.02% |  1.890T |    328x |   9.088 ms |
| 4096 | DiagScale |             Native_FP64 |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    213x |  70.458 ms | 0.01% |  70.441 ms | 0.01% |  1.951T |    213x |  70.440 ms |
| 1024 |   Uniform |                   uFP64 |         yes |         no |           125136847 |     1.07e-15 |   2147483648 |    504x |   1.641 ms | 0.55% |   1.620 ms | 0.55% |  1.326T |    504x |   1.616 ms |
| 2048 |   Uniform |                   uFP64 |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    318x |  11.712 ms | 0.78% |  11.690 ms | 0.78% |  1.470T |    318x |  11.697 ms |
| 4096 |   Uniform |                   uFP64 |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    163x |  92.059 ms | 0.34% |  92.036 ms | 0.34% |  1.493T |    163x |  92.370 ms |
| 1024 | WideRange |                   uFP64 |         yes |         no |             1976839 |     1.07e-15 |   2147483648 |    522x |   1.658 ms | 0.55% |   1.636 ms | 0.46% |  1.313T |    522x |   1.628 ms |
| 2048 | WideRange |                   uFP64 |         yes |         no |             5594309 |     1.51e-15 |  17179869184 |    318x |  11.787 ms | 0.76% |  11.765 ms | 0.76% |  1.460T |    318x |  11.768 ms |
| 4096 | WideRange |                   uFP64 |         yes |         no |          2570304580 |     2.14e-15 | 137438953472 |    162x |  92.722 ms | 0.33% |  92.699 ms | 0.33% |  1.483T |    162x |  92.952 ms |
| 1024 | DiagScale |                   uFP64 |         yes |         no |           125136847 |     1.07e-15 |   2147483648 |    458x |   1.660 ms | 0.45% |   1.638 ms | 0.46% |  1.311T |    458x |   1.631 ms |
| 2048 | DiagScale |                   uFP64 |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    328x |  11.814 ms | 0.76% |  11.792 ms | 0.77% |  1.457T |    328x |  11.797 ms |
| 4096 | DiagScale |                   uFP64 |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    162x |  93.012 ms | 0.34% |  92.990 ms | 0.34% |  1.478T |    162x |  93.131 ms |
| 1024 |   Uniform |              uFP64_Pure |         yes |         no |           125136847 |     1.07e-15 |   2147483648 |    492x |   1.685 ms | 0.49% |   1.664 ms | 0.49% |  1.291T |    492x |   1.656 ms |
| 2048 |   Uniform |              uFP64_Pure |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    342x |  12.002 ms | 0.74% |  11.980 ms | 0.75% |  1.434T |    342x |  11.989 ms |
| 4096 |   Uniform |              uFP64_Pure |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    159x |  94.753 ms | 0.33% |  94.731 ms | 0.33% |  1.451T |    159x |  94.815 ms |
| 1024 | WideRange |              uFP64_Pure |         yes |         no |             1976839 |     1.07e-15 |   2147483648 |    434x |   1.685 ms | 0.58% |   1.663 ms | 0.59% |  1.291T |    434x |   1.658 ms |
| 2048 | WideRange |              uFP64_Pure |         yes |         no |             5594309 |     1.51e-15 |  17179869184 |    332x |  12.012 ms | 0.76% |  11.990 ms | 0.77% |  1.433T |    332x |  12.002 ms |
| 4096 | WideRange |              uFP64_Pure |         yes |         no |          2570304580 |     2.14e-15 | 137438953472 |    159x |  94.850 ms | 0.33% |  94.828 ms | 0.33% |  1.449T |    159x |  94.902 ms |
| 1024 | DiagScale |              uFP64_Pure |         yes |         no |           125136847 |     1.07e-15 |   2147483648 |    436x |   1.685 ms | 0.63% |   1.663 ms | 0.54% |  1.291T |    436x |   1.657 ms |
| 2048 | DiagScale |              uFP64_Pure |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    332x |  12.013 ms | 0.76% |  11.991 ms | 0.77% |  1.433T |    332x |  11.998 ms |
| 4096 | DiagScale |              uFP64_Pure |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    159x |  94.765 ms | 0.33% |  94.742 ms | 0.33% |  1.451T |    159x |  94.808 ms |
| 1024 |   Uniform |       DualPipe_BitExact |         yes |         no |           125136847 |     1.07e-15 |   2147483648 |    526x | 929.329 us | 1.54% | 904.353 us | 1.58% |  2.375T |    555x | 929.084 us |
| 2048 |   Uniform |       DualPipe_BitExact |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    342x |   7.010 ms | 1.94% |   6.985 ms | 1.94% |  2.460T |    342x |   7.041 ms |
| 4096 |   Uniform |       DualPipe_BitExact |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    276x |  54.492 ms | 1.01% |  54.466 ms | 1.01% |  2.523T |    276x |  54.501 ms |
| 1024 | WideRange |       DualPipe_BitExact |         yes |         no |             1976839 |     1.07e-15 |   2147483648 |    538x | 929.226 us | 1.54% | 904.278 us | 1.57% |  2.375T |    554x | 928.778 us |
| 2048 | WideRange |       DualPipe_BitExact |         yes |         no |             5594309 |     1.51e-15 |  17179869184 |    350x |   7.012 ms | 1.90% |   6.986 ms | 1.91% |  2.459T |    350x |   7.042 ms |
| 4096 | WideRange |       DualPipe_BitExact |         yes |         no |          2570304580 |     2.14e-15 | 137438953472 |    276x |  54.449 ms | 0.99% |  54.423 ms | 0.99% |  2.525T |    275x |  54.575 ms |
| 1024 | DiagScale |       DualPipe_BitExact |         yes |         no |           125136847 |     1.07e-15 |   2147483648 |    504x | 928.299 us | 1.58% | 903.670 us | 1.61% |  2.376T |    553x | 928.892 us |
| 2048 | DiagScale |       DualPipe_BitExact |         yes |         no |             7101512 |     1.51e-15 |  17179869184 |    378x |   7.006 ms | 1.81% |   6.981 ms | 1.82% |  2.461T |    378x |   7.037 ms |
| 4096 | DiagScale |       DualPipe_BitExact |         yes |         no |            95100722 |     2.14e-15 | 137438953472 |    276x |  54.460 ms | 0.99% |  54.434 ms | 0.99% |  2.525T |    276x |  54.497 ms |
| 1024 |   Uniform |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |   2147483648 |    608x | 269.098 us | 1.32% | 257.968 us | 1.48% |  8.325T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |  17179869184 |   1034x |   1.057 ms | 1.56% |   1.046 ms | 1.57% | 16.429T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 | 137438953472 |   1056x |   6.237 ms | 1.37% |   6.225 ms | 1.37% | 22.077T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |   2147483648 |    678x | 268.359 us | 2.06% | 256.913 us | 2.17% |  8.359T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |  17179869184 |   1052x |   1.062 ms | 1.60% |   1.051 ms | 1.61% | 16.348T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 | 137438953472 |   1016x |   6.249 ms | 1.39% |   6.237 ms | 1.39% | 22.036T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |   2147483648 |    562x | 269.791 us | 1.16% | 258.895 us | 1.27% |  8.295T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |  17179869184 |    980x |   1.060 ms | 1.45% |   1.049 ms | 1.45% | 16.382T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 | 137438953472 |   1176x |   6.239 ms | 1.30% |   6.227 ms | 1.31% | 22.070T |         |            |
