# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45219 MiB Free / 45490 MiB Total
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
Pass: Cold: 4.929205ms GPU, 4.966782ms CPU, 1.73s total GPU, 1.75s total wall, 350x 
Pass: Batch: 4.921255ms GPU, 1.72s total GPU, 1.72s total wall, 350x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 35.107668ms GPU, 35.153220ms CPU, 13.27s total GPU, 13.30s total wall, 378x 
Pass: Batch: 35.101213ms GPU, 13.27s total GPU, 13.27s total wall, 378x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 275.079240ms GPU, 275.160004ms CPU, 15.13s total GPU, 15.14s total wall, 55x 
Pass: Batch: 275.077477ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 4.931244ms GPU, 4.969335ms CPU, 1.86s total GPU, 1.89s total wall, 378x 
Pass: Batch: 4.921255ms GPU, 1.86s total GPU, 1.86s total wall, 378x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 35.107650ms GPU, 35.155611ms CPU, 12.92s total GPU, 12.95s total wall, 368x 
Pass: Batch: 35.101621ms GPU, 12.92s total GPU, 12.92s total wall, 368x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 275.078827ms GPU, 275.156241ms CPU, 15.13s total GPU, 15.14s total wall, 55x 
Pass: Batch: 275.077115ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 4.930856ms GPU, 4.968425ms CPU, 1.83s total GPU, 1.86s total wall, 372x 
Pass: Batch: 4.921274ms GPU, 1.83s total GPU, 1.83s total wall, 372x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 35.108551ms GPU, 35.156282ms CPU, 13.41s total GPU, 13.44s total wall, 382x 
Pass: Batch: 35.101585ms GPU, 13.41s total GPU, 13.41s total wall, 382x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 275.081757ms GPU, 275.124507ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.077161ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 4.930784ms GPU, 4.963586ms CPU, 1.95s total GPU, 1.97s total wall, 396x 
Pass: Batch: 4.921258ms GPU, 1.95s total GPU, 1.95s total wall, 396x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 4.932633ms GPU, 4.966413ms CPU, 1.76s total GPU, 1.78s total wall, 356x 
Pass: Batch: 4.921427ms GPU, 1.75s total GPU, 1.75s total wall, 356x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.022548ms GPU, 5.065009ms CPU, 2.31s total GPU, 2.34s total wall, 460x 
Pass: Batch: 5.017214ms GPU, 2.31s total GPU, 2.31s total wall, 460x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.463797ms GPU, 35.508100ms CPU, 15.00s total GPU, 15.03s total wall, 423x 
Pass: Batch: 35.456168ms GPU, 15.00s total GPU, 15.00s total wall, 423x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.523123ms GPU, 276.576111ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.510220ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.022924ms GPU, 5.069535ms CPU, 2.56s total GPU, 2.60s total wall, 510x 
Pass: Batch: 5.017988ms GPU, 2.56s total GPU, 2.56s total wall, 510x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.462459ms GPU, 35.516527ms CPU, 15.00s total GPU, 15.03s total wall, 423x 
Pass: Batch: 35.457642ms GPU, 15.00s total GPU, 15.00s total wall, 423x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.517288ms GPU, 276.602274ms CPU, 15.21s total GPU, 15.22s total wall, 55x 
Pass: Batch: 276.510423ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.022120ms GPU, 5.068093ms CPU, 2.31s total GPU, 2.34s total wall, 460x 
Pass: Batch: 5.017771ms GPU, 2.31s total GPU, 2.31s total wall, 460x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.463615ms GPU, 35.516185ms CPU, 15.00s total GPU, 15.03s total wall, 423x 
Pass: Batch: 35.456850ms GPU, 15.00s total GPU, 15.00s total wall, 423x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.517527ms GPU, 276.581088ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.511691ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.022589ms GPU, 5.064753ms CPU, 2.47s total GPU, 2.50s total wall, 492x 
Pass: Batch: 5.017377ms GPU, 2.47s total GPU, 2.47s total wall, 492x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021783ms GPU, 5.064097ms CPU, 2.46s total GPU, 2.49s total wall, 490x 
Pass: Batch: 5.016887ms GPU, 2.46s total GPU, 2.46s total wall, 490x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.796136ms GPU, 0.854504ms CPU, 0.53s total GPU, 0.59s total wall, 666x 
Pass: Batch: 0.809922ms GPU, 0.54s total GPU, 0.54s total wall, 666x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.069007ms GPU, 5.131336ms CPU, 6.87s total GPU, 6.99s total wall, 1356x 
Pass: Batch: 5.108334ms GPU, 6.93s total GPU, 6.93s total wall, 1356x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 31.992889ms GPU, 32.062313ms CPU, 14.97s total GPU, 15.02s total wall, 468x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (464 < 468)
Pass: Batch: 32.407465ms GPU, 15.04s total GPU, 15.04s total wall, 464x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.431690ms GPU, 4.492452ms CPU, 1.93s total GPU, 1.97s total wall, 436x 
Pass: Batch: 4.421020ms GPU, 1.93s total GPU, 1.93s total wall, 436x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.658587ms GPU, 34.725513ms CPU, 14.97s total GPU, 15.01s total wall, 432x 
Pass: Batch: 34.658696ms GPU, 14.97s total GPU, 14.97s total wall, 432x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 275.482159ms GPU, 275.569695ms CPU, 15.15s total GPU, 15.16s total wall, 55x 
Pass: Batch: 275.481251ms GPU, 15.15s total GPU, 15.15s total wall, 55x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.421595ms GPU, 4.482327ms CPU, 2.03s total GPU, 2.07s total wall, 458x 
Pass: Batch: 4.421557ms GPU, 2.03s total GPU, 2.03s total wall, 458x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.660771ms GPU, 34.726866ms CPU, 14.97s total GPU, 15.01s total wall, 432x 
Pass: Batch: 34.659362ms GPU, 14.97s total GPU, 14.97s total wall, 432x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 275.480768ms GPU, 275.574740ms CPU, 15.15s total GPU, 15.16s total wall, 55x 
Pass: Batch: 275.483412ms GPU, 15.15s total GPU, 15.15s total wall, 55x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.422435ms GPU, 4.482156ms CPU, 2.09s total GPU, 2.13s total wall, 472x 
Pass: Batch: 4.420491ms GPU, 2.09s total GPU, 2.09s total wall, 472x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.421993ms GPU, 4.481132ms CPU, 2.14s total GPU, 2.18s total wall, 484x 
Pass: Batch: 4.420342ms GPU, 2.14s total GPU, 2.14s total wall, 484x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.884790ms GPU, 0.954184ms CPU, 0.58s total GPU, 0.64s total wall, 652x 
Pass: Batch: 0.898283ms GPU, 0.59s total GPU, 0.59s total wall, 652x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.399017ms GPU, 5.475451ms CPU, 7.88s total GPU, 8.03s total wall, 1460x 
Pass: Batch: 5.439259ms GPU, 7.94s total GPU, 7.94s total wall, 1460x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.393860ms GPU, 33.484959ms CPU, 14.96s total GPU, 15.01s total wall, 448x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (447 < 448)
Pass: Batch: 33.646136ms GPU, 15.04s total GPU, 15.04s total wall, 447x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.906473ms GPU, 0.975288ms CPU, 0.60s total GPU, 0.66s total wall, 662x 
Pass: Batch: 0.921321ms GPU, 0.61s total GPU, 0.61s total wall, 662x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.496790ms GPU, 5.569627ms CPU, 6.79s total GPU, 6.92s total wall, 1236x 
Pass: Batch: 5.527558ms GPU, 6.83s total GPU, 6.83s total wall, 1236x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.903140ms GPU, 33.978911ms CPU, 14.99s total GPU, 15.03s total wall, 442x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (441 < 442)
Pass: Batch: 34.029433ms GPU, 15.01s total GPU, 15.01s total wall, 441x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.915536ms GPU, 0.983182ms CPU, 0.51s total GPU, 0.56s total wall, 556x 
Pass: Batch: 0.926202ms GPU, 0.53s total GPU, 0.53s total wall, 569x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.548960ms GPU, 5.620405ms CPU, 6.24s total GPU, 6.35s total wall, 1124x 
Pass: Batch: 5.564153ms GPU, 6.25s total GPU, 6.25s total wall, 1124x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 34.094076ms GPU, 34.173021ms CPU, 14.97s total GPU, 15.01s total wall, 439x 
Pass: Batch: 34.197388ms GPU, 15.01s total GPU, 15.01s total wall, 439x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 4.519926ms GPU, 4.589203ms CPU, 1.97s total GPU, 2.01s total wall, 436x 
Pass: Batch: 4.512376ms GPU, 1.97s total GPU, 1.97s total wall, 436x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 4.514327ms GPU, 4.583414ms CPU, 2.08s total GPU, 2.12s total wall, 460x 
Pass: Batch: 4.512731ms GPU, 2.08s total GPU, 2.08s total wall, 460x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.617294ms GPU, 0.663730ms CPU, 0.33s total GPU, 0.37s total wall, 536x 
Pass: Batch: 0.629332ms GPU, 0.51s total GPU, 0.51s total wall, 814x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.984243ms GPU, 4.036021ms CPU, 4.22s total GPU, 4.31s total wall, 1060x 
Pass: Batch: 3.997247ms GPU, 4.24s total GPU, 4.24s total wall, 1060x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Warn: GPU throttled below threshold (1186.21 MHz / 1740.00 MHz) (68% < 75%) on sample 34. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1216.55 MHz / 1740.00 MHz) (70% < 75%) on sample 69. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1222.72 MHz / 1740.00 MHz) (70% < 75%) on sample 104. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1254.48 MHz / 1740.00 MHz) (72% < 75%) on sample 139. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1289.07 MHz / 1740.00 MHz) (74% < 75%) on sample 174. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1240.36 MHz / 1740.00 MHz) (71% < 75%) on sample 209. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1235.52 MHz / 1740.00 MHz) (71% < 75%) on sample 244. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1198.35 MHz / 1740.00 MHz) (69% < 75%) on sample 279. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1301.22 MHz / 1740.00 MHz) (75% < 75%) on sample 313. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1207.67 MHz / 1740.00 MHz) (69% < 75%) on sample 348. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.40 MHz / 1740.00 MHz) (75% < 75%) on sample 382. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1217.43 MHz / 1740.00 MHz) (70% < 75%) on sample 417. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1219.07 MHz / 1740.00 MHz) (70% < 75%) on sample 452. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1284.53 MHz / 1740.00 MHz) (74% < 75%) on sample 486. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1276.59 MHz / 1740.00 MHz) (73% < 75%) on sample 520. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.55 MHz / 1740.00 MHz) (75% < 75%) on sample 554. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 24.579121ms GPU, 24.634404ms CPU, 13.72s total GPU, 15.02s total wall, 558x 
Pass: Batch: 24.963553ms GPU, 13.93s total GPU, 13.93s total wall, 558x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.605365ms GPU, 0.651233ms CPU, 0.56s total GPU, 0.62s total wall, 924x 
Pass: Batch: 0.606270ms GPU, 0.56s total GPU, 0.56s total wall, 924x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.697438ms GPU, 3.748962ms CPU, 3.65s total GPU, 3.73s total wall, 988x 
Pass: Batch: 3.710628ms GPU, 3.67s total GPU, 3.67s total wall, 988x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 22.273127ms GPU, 22.329960ms CPU, 14.95s total GPU, 15.00s total wall, 671x 
Pass: Batch: 22.332530ms GPU, 14.99s total GPU, 14.99s total wall, 671x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.606096ms GPU, 0.652517ms CPU, 0.29s total GPU, 0.33s total wall, 482x 
Pass: Batch: 0.602513ms GPU, 0.51s total GPU, 0.51s total wall, 847x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.667948ms GPU, 3.719553ms CPU, 2.99s total GPU, 3.06s total wall, 816x 
Pass: Batch: 3.680214ms GPU, 3.00s total GPU, 3.00s total wall, 816x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 21.957717ms GPU, 22.011449ms CPU, 14.95s total GPU, 15.01s total wall, 681x 
Pass: Batch: 21.997319ms GPU, 14.98s total GPU, 14.98s total wall, 681x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.604438ms GPU, 0.650540ms CPU, 0.40s total GPU, 0.45s total wall, 670x 
Pass: Batch: 0.613474ms GPU, 0.51s total GPU, 0.51s total wall, 836x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.606501ms GPU, 0.652733ms CPU, 0.30s total GPU, 0.33s total wall, 492x 
Pass: Batch: 0.612458ms GPU, 0.51s total GPU, 0.51s total wall, 839x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.880208ms GPU, 0.926666ms CPU, 0.46s total GPU, 0.49s total wall, 518x 
Pass: Batch: 0.899312ms GPU, 0.52s total GPU, 0.52s total wall, 577x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.959786ms GPU, 6.011769ms CPU, 8.01s total GPU, 8.11s total wall, 1344x 
Pass: Batch: 5.977184ms GPU, 8.03s total GPU, 8.03s total wall, 1344x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Warn: GPU throttled below threshold (1301.41 MHz / 1740.00 MHz) (75% < 75%) on sample 2. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.52 MHz / 1740.00 MHz) (75% < 75%) on sample 13. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1290.89 MHz / 1740.00 MHz) (74% < 75%) on sample 15. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.59 MHz / 1740.00 MHz) (75% < 75%) on sample 26. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1295.31 MHz / 1740.00 MHz) (74% < 75%) on sample 35. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.14 MHz / 1740.00 MHz) (74% < 75%) on sample 38. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1215.94 MHz / 1740.00 MHz) (70% < 75%) on sample 60. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1289.48 MHz / 1740.00 MHz) (74% < 75%) on sample 69. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1207.66 MHz / 1740.00 MHz) (69% < 75%) on sample 91. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1277.74 MHz / 1740.00 MHz) (73% < 75%) on sample 112. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1292.74 MHz / 1740.00 MHz) (74% < 75%) on sample 114. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.83 MHz / 1740.00 MHz) (75% < 75%) on sample 135. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1227.30 MHz / 1740.00 MHz) (71% < 75%) on sample 157. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1285.44 MHz / 1740.00 MHz) (74% < 75%) on sample 171. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.57 MHz / 1740.00 MHz) (74% < 75%) on sample 176. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1223.78 MHz / 1740.00 MHz) (70% < 75%) on sample 198. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.46 MHz / 1740.00 MHz) (75% < 75%) on sample 200. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1232.33 MHz / 1740.00 MHz) (71% < 75%) on sample 222. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.09 MHz / 1740.00 MHz) (74% < 75%) on sample 231. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.04 MHz / 1740.00 MHz) (74% < 75%) on sample 237. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.97 MHz / 1740.00 MHz) (75% < 75%) on sample 253. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1183.26 MHz / 1740.00 MHz) (68% < 75%) on sample 275. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.17 MHz / 1740.00 MHz) (75% < 75%) on sample 293. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.03 MHz / 1740.00 MHz) (75% < 75%) on sample 302. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.45 MHz / 1740.00 MHz) (75% < 75%) on sample 319. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1279.25 MHz / 1740.00 MHz) (74% < 75%) on sample 323. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 38.682337ms GPU, 38.741494ms CPU, 12.57s total GPU, 15.03s total wall, 325x 
Pass: Batch: 39.311626ms GPU, 12.78s total GPU, 12.78s total wall, 325x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.840122ms GPU, 0.886865ms CPU, 0.51s total GPU, 0.55s total wall, 608x 
Pass: Batch: 0.850445ms GPU, 0.52s total GPU, 0.52s total wall, 608x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.554478ms GPU, 5.606999ms CPU, 6.35s total GPU, 6.44s total wall, 1144x 
Pass: Batch: 5.572667ms GPU, 6.38s total GPU, 6.38s total wall, 1144x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 35.046982ms GPU, 35.104043ms CPU, 14.97s total GPU, 15.00s total wall, 427x 
Pass: Batch: 35.064884ms GPU, 14.97s total GPU, 14.97s total wall, 427x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.836527ms GPU, 0.883248ms CPU, 0.46s total GPU, 0.50s total wall, 550x 
Pass: Batch: 0.845551ms GPU, 0.52s total GPU, 0.52s total wall, 613x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.519095ms GPU, 5.571964ms CPU, 6.42s total GPU, 6.52s total wall, 1164x 
Pass: Batch: 5.530506ms GPU, 6.44s total GPU, 6.44s total wall, 1164x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 34.746803ms GPU, 34.803112ms CPU, 14.98s total GPU, 15.01s total wall, 431x 
Pass: Batch: 34.724188ms GPU, 14.97s total GPU, 14.97s total wall, 431x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.849893ms GPU, 0.898863ms CPU, 0.49s total GPU, 0.54s total wall, 580x 
Pass: Batch: 0.859938ms GPU, 0.51s total GPU, 0.51s total wall, 597x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.848597ms GPU, 0.895550ms CPU, 0.50s total GPU, 0.54s total wall, 584x 
Pass: Batch: 0.870208ms GPU, 0.52s total GPU, 0.52s total wall, 602x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.028069ms GPU, 1.077291ms CPU, 0.62s total GPU, 0.67s total wall, 604x 
Pass: Batch: 1.048356ms GPU, 0.63s total GPU, 0.63s total wall, 604x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.096330ms GPU, 7.147126ms CPU, 10.25s total GPU, 10.36s total wall, 1444x 
Pass: Batch: 7.113992ms GPU, 10.27s total GPU, 10.27s total wall, 1444x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Warn: GPU throttled below threshold (1303.05 MHz / 1740.00 MHz) (75% < 75%) on sample 24. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1297.69 MHz / 1740.00 MHz) (75% < 75%) on sample 42. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1295.62 MHz / 1740.00 MHz) (74% < 75%) on sample 45. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1297.31 MHz / 1740.00 MHz) (75% < 75%) on sample 54. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.78 MHz / 1740.00 MHz) (75% < 75%) on sample 66. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1290.89 MHz / 1740.00 MHz) (74% < 75%) on sample 68. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.87 MHz / 1740.00 MHz) (75% < 75%) on sample 73. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1291.11 MHz / 1740.00 MHz) (74% < 75%) on sample 111. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.84 MHz / 1740.00 MHz) (75% < 75%) on sample 117. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.60 MHz / 1740.00 MHz) (75% < 75%) on sample 125. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.21 MHz / 1740.00 MHz) (74% < 75%) on sample 136. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1284.35 MHz / 1740.00 MHz) (74% < 75%) on sample 139. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1291.65 MHz / 1740.00 MHz) (74% < 75%) on sample 167. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1299.80 MHz / 1740.00 MHz) (75% < 75%) on sample 172. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1290.38 MHz / 1740.00 MHz) (74% < 75%) on sample 188. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1292.62 MHz / 1740.00 MHz) (74% < 75%) on sample 191. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1291.61 MHz / 1740.00 MHz) (74% < 75%) on sample 202. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1252.24 MHz / 1740.00 MHz) (72% < 75%) on sample 219. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 59.172801ms GPU, 59.233202ms CPU, 13.14s total GPU, 15.01s total wall, 222x 
Pass: Batch: 57.792229ms GPU, 12.83s total GPU, 12.83s total wall, 222x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.977994ms GPU, 1.025547ms CPU, 0.50s total GPU, 0.54s total wall, 514x 
Pass: Batch: 0.994259ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.635324ms GPU, 6.686139ms CPU, 9.85s total GPU, 9.96s total wall, 1484x 
Pass: Batch: 6.666190ms GPU, 9.89s total GPU, 9.89s total wall, 1484x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 47.719762ms GPU, 47.776610ms CPU, 14.98s total GPU, 15.01s total wall, 314x 
Pass: Batch: 47.779870ms GPU, 15.00s total GPU, 15.00s total wall, 314x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.978556ms GPU, 1.027988ms CPU, 0.64s total GPU, 0.69s total wall, 652x 
Pass: Batch: 0.990212ms GPU, 0.65s total GPU, 0.65s total wall, 652x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.605473ms GPU, 6.659209ms CPU, 9.34s total GPU, 9.45s total wall, 1414x 
Pass: Batch: 6.662561ms GPU, 9.42s total GPU, 9.42s total wall, 1414x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 44.506637ms GPU, 44.574057ms CPU, 15.00s total GPU, 15.03s total wall, 337x 
Pass: Batch: 45.160602ms GPU, 15.22s total GPU, 15.22s total wall, 337x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.990944ms GPU, 1.038660ms CPU, 0.51s total GPU, 0.54s total wall, 512x 
Pass: Batch: 1.011756ms GPU, 0.52s total GPU, 0.52s total wall, 516x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.000688ms GPU, 1.048296ms CPU, 0.61s total GPU, 0.66s total wall, 612x 
Pass: Batch: 1.016775ms GPU, 0.62s total GPU, 0.62s total wall, 612x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.725519ms GPU, 0.782092ms CPU, 0.56s total GPU, 0.62s total wall, 766x 
Pass: Batch: 0.738451ms GPU, 0.57s total GPU, 0.57s total wall, 766x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.364977ms GPU, 4.425449ms CPU, 4.55s total GPU, 4.64s total wall, 1042x 
Pass: Batch: 4.381072ms GPU, 4.57s total GPU, 4.57s total wall, 1042x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Warn: GPU throttled below threshold (1259.10 MHz / 1740.00 MHz) (72% < 75%) on sample 32. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1226.72 MHz / 1740.00 MHz) (71% < 75%) on sample 65. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1215.40 MHz / 1740.00 MHz) (70% < 75%) on sample 98. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1230.04 MHz / 1740.00 MHz) (71% < 75%) on sample 131. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.21 MHz / 1740.00 MHz) (75% < 75%) on sample 164. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.02 MHz / 1740.00 MHz) (74% < 75%) on sample 197. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1269.95 MHz / 1740.00 MHz) (73% < 75%) on sample 230. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1216.77 MHz / 1740.00 MHz) (70% < 75%) on sample 263. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1223.68 MHz / 1740.00 MHz) (70% < 75%) on sample 296. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.02 MHz / 1740.00 MHz) (75% < 75%) on sample 328. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1194.41 MHz / 1740.00 MHz) (69% < 75%) on sample 361. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1237.99 MHz / 1740.00 MHz) (71% < 75%) on sample 394. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1269.57 MHz / 1740.00 MHz) (73% < 75%) on sample 427. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1284.61 MHz / 1740.00 MHz) (74% < 75%) on sample 460. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1242.28 MHz / 1740.00 MHz) (71% < 75%) on sample 493. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1242.71 MHz / 1740.00 MHz) (71% < 75%) on sample 526. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 26.050734ms GPU, 26.112791ms CPU, 13.70s total GPU, 15.04s total wall, 526x 
Pass: Batch: 26.348787ms GPU, 13.86s total GPU, 13.86s total wall, 526x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.726215ms GPU, 0.782230ms CPU, 0.53s total GPU, 0.59s total wall, 732x 
Pass: Batch: 0.739396ms GPU, 0.54s total GPU, 0.54s total wall, 732x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.367896ms GPU, 4.426803ms CPU, 3.97s total GPU, 4.05s total wall, 910x 
Pass: Batch: 4.384490ms GPU, 3.99s total GPU, 3.99s total wall, 910x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Warn: GPU throttled below threshold (1186.83 MHz / 1740.00 MHz) (68% < 75%) on sample 33. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1297.72 MHz / 1740.00 MHz) (75% < 75%) on sample 66. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1282.98 MHz / 1740.00 MHz) (74% < 75%) on sample 99. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1235.92 MHz / 1740.00 MHz) (71% < 75%) on sample 132. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1217.53 MHz / 1740.00 MHz) (70% < 75%) on sample 165. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1229.99 MHz / 1740.00 MHz) (71% < 75%) on sample 198. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1261.10 MHz / 1740.00 MHz) (72% < 75%) on sample 231. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1299.92 MHz / 1740.00 MHz) (75% < 75%) on sample 264. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1286.18 MHz / 1740.00 MHz) (74% < 75%) on sample 297. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1276.34 MHz / 1740.00 MHz) (73% < 75%) on sample 330. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1247.51 MHz / 1740.00 MHz) (72% < 75%) on sample 363. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1211.83 MHz / 1740.00 MHz) (70% < 75%) on sample 396. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1216.66 MHz / 1740.00 MHz) (70% < 75%) on sample 429. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1254.12 MHz / 1740.00 MHz) (72% < 75%) on sample 462. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1284.46 MHz / 1740.00 MHz) (74% < 75%) on sample 495. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 26.043274ms GPU, 26.105982ms CPU, 13.75s total GPU, 15.00s total wall, 528x 
Pass: Batch: 26.342250ms GPU, 13.91s total GPU, 13.91s total wall, 528x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.727175ms GPU, 0.783374ms CPU, 0.39s total GPU, 0.43s total wall, 536x 
Pass: Batch: 0.735578ms GPU, 0.53s total GPU, 0.53s total wall, 718x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.367062ms GPU, 4.425402ms CPU, 3.92s total GPU, 4.00s total wall, 898x 
Pass: Batch: 4.383636ms GPU, 3.94s total GPU, 3.94s total wall, 898x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Warn: GPU throttled below threshold (1291.41 MHz / 1740.00 MHz) (74% < 75%) on sample 34. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1269.59 MHz / 1740.00 MHz) (73% < 75%) on sample 67. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1277.79 MHz / 1740.00 MHz) (73% < 75%) on sample 100. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1271.04 MHz / 1740.00 MHz) (73% < 75%) on sample 133. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1258.85 MHz / 1740.00 MHz) (72% < 75%) on sample 166. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1257.69 MHz / 1740.00 MHz) (72% < 75%) on sample 199. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1203.97 MHz / 1740.00 MHz) (69% < 75%) on sample 232. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1245.11 MHz / 1740.00 MHz) (72% < 75%) on sample 265. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1260.77 MHz / 1740.00 MHz) (72% < 75%) on sample 298. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1262.41 MHz / 1740.00 MHz) (73% < 75%) on sample 331. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.61 MHz / 1740.00 MHz) (75% < 75%) on sample 364. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1256.64 MHz / 1740.00 MHz) (72% < 75%) on sample 397. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1253.85 MHz / 1740.00 MHz) (72% < 75%) on sample 430. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1209.62 MHz / 1740.00 MHz) (70% < 75%) on sample 463. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.82 MHz / 1740.00 MHz) (75% < 75%) on sample 495. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1226.69 MHz / 1740.00 MHz) (70% < 75%) on sample 528. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 26.038661ms GPU, 26.100793ms CPU, 13.75s total GPU, 15.08s total wall, 528x 
Pass: Batch: 26.333672ms GPU, 13.90s total GPU, 13.90s total wall, 528x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.702729ms GPU, 0.757693ms CPU, 0.64s total GPU, 0.71s total wall, 910x 
Pass: Batch: 0.710907ms GPU, 0.65s total GPU, 0.65s total wall, 910x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.704855ms GPU, 0.760966ms CPU, 0.55s total GPU, 0.61s total wall, 774x 
Pass: Batch: 0.714631ms GPU, 0.55s total GPU, 0.55s total wall, 774x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.978002ms GPU, 1.036338ms CPU, 1.10s total GPU, 1.20s total wall, 1126x 
Pass: Batch: 0.991861ms GPU, 1.12s total GPU, 1.12s total wall, 1126x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.298756ms GPU, 6.358304ms CPU, 8.65s total GPU, 8.77s total wall, 1374x 
Pass: Batch: 6.315754ms GPU, 8.68s total GPU, 8.68s total wall, 1374x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Warn: GPU throttled below threshold (1289.42 MHz / 1740.00 MHz) (74% < 75%) on sample 10. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.50 MHz / 1740.00 MHz) (75% < 75%) on sample 31. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.42 MHz / 1740.00 MHz) (74% < 75%) on sample 33. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.77 MHz / 1740.00 MHz) (75% < 75%) on sample 35. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1297.74 MHz / 1740.00 MHz) (75% < 75%) on sample 57. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1216.81 MHz / 1740.00 MHz) (70% < 75%) on sample 77. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1266.39 MHz / 1740.00 MHz) (73% < 75%) on sample 99. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1283.56 MHz / 1740.00 MHz) (74% < 75%) on sample 121. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1288.76 MHz / 1740.00 MHz) (74% < 75%) on sample 142. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.94 MHz / 1740.00 MHz) (75% < 75%) on sample 144. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1236.14 MHz / 1740.00 MHz) (71% < 75%) on sample 165. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1272.08 MHz / 1740.00 MHz) (73% < 75%) on sample 187. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.97 MHz / 1740.00 MHz) (75% < 75%) on sample 190. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1239.20 MHz / 1740.00 MHz) (71% < 75%) on sample 212. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1254.67 MHz / 1740.00 MHz) (72% < 75%) on sample 233. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.65 MHz / 1740.00 MHz) (75% < 75%) on sample 254. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.85 MHz / 1740.00 MHz) (75% < 75%) on sample 274. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.02 MHz / 1740.00 MHz) (75% < 75%) on sample 287. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1213.73 MHz / 1740.00 MHz) (70% < 75%) on sample 309. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 40.387330ms GPU, 40.452861ms CPU, 13.17s total GPU, 15.03s total wall, 326x 
Pass: Batch: 40.794096ms GPU, 13.30s total GPU, 13.30s total wall, 326x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.973651ms GPU, 1.030276ms CPU, 0.59s total GPU, 0.64s total wall, 608x 
Pass: Batch: 0.997057ms GPU, 0.61s total GPU, 0.61s total wall, 608x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.295216ms GPU, 6.355044ms CPU, 7.97s total GPU, 8.08s total wall, 1266x 
Pass: Batch: 6.311531ms GPU, 7.99s total GPU, 7.99s total wall, 1266x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Warn: GPU throttled below threshold (1251.61 MHz / 1740.00 MHz) (72% < 75%) on sample 21. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1217.69 MHz / 1740.00 MHz) (70% < 75%) on sample 42. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.24 MHz / 1740.00 MHz) (75% < 75%) on sample 63. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1239.11 MHz / 1740.00 MHz) (71% < 75%) on sample 84. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1256.16 MHz / 1740.00 MHz) (72% < 75%) on sample 106. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.34 MHz / 1740.00 MHz) (75% < 75%) on sample 116. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1299.00 MHz / 1740.00 MHz) (75% < 75%) on sample 160. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1292.12 MHz / 1740.00 MHz) (74% < 75%) on sample 182. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1265.55 MHz / 1740.00 MHz) (73% < 75%) on sample 203. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1282.55 MHz / 1740.00 MHz) (74% < 75%) on sample 224. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1253.30 MHz / 1740.00 MHz) (72% < 75%) on sample 245. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1184.11 MHz / 1740.00 MHz) (68% < 75%) on sample 266. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1230.30 MHz / 1740.00 MHz) (71% < 75%) on sample 287. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1254.30 MHz / 1740.00 MHz) (72% < 75%) on sample 308. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1274.83 MHz / 1740.00 MHz) (73% < 75%) on sample 329. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 40.562712ms GPU, 40.628692ms CPU, 13.51s total GPU, 15.01s total wall, 333x 
Pass: Batch: 40.928220ms GPU, 13.63s total GPU, 13.63s total wall, 333x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.973035ms GPU, 1.029819ms CPU, 0.60s total GPU, 0.65s total wall, 612x 
Pass: Batch: 0.997051ms GPU, 0.61s total GPU, 0.61s total wall, 612x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.299660ms GPU, 6.359162ms CPU, 7.90s total GPU, 8.01s total wall, 1254x 
Pass: Batch: 6.318223ms GPU, 7.92s total GPU, 7.92s total wall, 1254x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Warn: GPU throttled below threshold (1301.59 MHz / 1740.00 MHz) (75% < 75%) on sample 19. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.39 MHz / 1740.00 MHz) (74% < 75%) on sample 21. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.68 MHz / 1740.00 MHz) (75% < 75%) on sample 38. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1281.95 MHz / 1740.00 MHz) (74% < 75%) on sample 55. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1228.44 MHz / 1740.00 MHz) (71% < 75%) on sample 76. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1209.79 MHz / 1740.00 MHz) (70% < 75%) on sample 97. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.09 MHz / 1740.00 MHz) (75% < 75%) on sample 99. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1293.19 MHz / 1740.00 MHz) (74% < 75%) on sample 104. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1270.70 MHz / 1740.00 MHz) (73% < 75%) on sample 125. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1284.27 MHz / 1740.00 MHz) (74% < 75%) on sample 146. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1297.51 MHz / 1740.00 MHz) (75% < 75%) on sample 149. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1251.89 MHz / 1740.00 MHz) (72% < 75%) on sample 171. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1295.42 MHz / 1740.00 MHz) (74% < 75%) on sample 174. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1283.61 MHz / 1740.00 MHz) (74% < 75%) on sample 196. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1266.55 MHz / 1740.00 MHz) (73% < 75%) on sample 217. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.28 MHz / 1740.00 MHz) (75% < 75%) on sample 222. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1203.54 MHz / 1740.00 MHz) (69% < 75%) on sample 243. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1285.12 MHz / 1740.00 MHz) (74% < 75%) on sample 271. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.51 MHz / 1740.00 MHz) (75% < 75%) on sample 273. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1239.62 MHz / 1740.00 MHz) (71% < 75%) on sample 294. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.12 MHz / 1740.00 MHz) (75% < 75%) on sample 301. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 40.520280ms GPU, 40.587789ms CPU, 12.97s total GPU, 15.02s total wall, 320x 
Pass: Batch: 40.927757ms GPU, 13.10s total GPU, 13.10s total wall, 320x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.943060ms GPU, 1.000760ms CPU, 0.54s total GPU, 0.58s total wall, 568x 
Pass: Batch: 0.961125ms GPU, 0.55s total GPU, 0.55s total wall, 568x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.946494ms GPU, 1.004193ms CPU, 0.49s total GPU, 0.53s total wall, 514x 
Pass: Batch: 0.962271ms GPU, 0.53s total GPU, 0.53s total wall, 549x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.121162ms GPU, 1.178627ms CPU, 0.60s total GPU, 0.64s total wall, 534x 
Pass: Batch: 1.142010ms GPU, 0.61s total GPU, 0.61s total wall, 534x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.409808ms GPU, 7.469552ms CPU, 9.81s total GPU, 9.92s total wall, 1324x 
Pass: Batch: 7.429482ms GPU, 9.84s total GPU, 9.84s total wall, 1324x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Warn: GPU throttled below threshold (1301.86 MHz / 1740.00 MHz) (75% < 75%) on sample 27. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1286.46 MHz / 1740.00 MHz) (74% < 75%) on sample 41. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.62 MHz / 1740.00 MHz) (75% < 75%) on sample 72. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1275.17 MHz / 1740.00 MHz) (73% < 75%) on sample 88. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.44 MHz / 1740.00 MHz) (75% < 75%) on sample 126. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1285.00 MHz / 1740.00 MHz) (74% < 75%) on sample 132. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.79 MHz / 1740.00 MHz) (75% < 75%) on sample 142. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.58 MHz / 1740.00 MHz) (75% < 75%) on sample 160. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1280.65 MHz / 1740.00 MHz) (74% < 75%) on sample 182. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1239.87 MHz / 1740.00 MHz) (71% < 75%) on sample 199. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1286.12 MHz / 1740.00 MHz) (74% < 75%) on sample 213. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.82 MHz / 1740.00 MHz) (75% < 75%) on sample 223. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 61.827885ms GPU, 61.896688ms CPU, 13.79s total GPU, 15.05s total wall, 223x 
Pass: Batch: 62.508648ms GPU, 13.94s total GPU, 13.94s total wall, 223x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.124932ms GPU, 1.183478ms CPU, 1.17s total GPU, 1.26s total wall, 1044x 
Pass: Batch: 1.139305ms GPU, 1.19s total GPU, 1.19s total wall, 1044x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.422284ms GPU, 7.482115ms CPU, 9.75s total GPU, 9.87s total wall, 1314x 
Pass: Batch: 7.443071ms GPU, 9.78s total GPU, 9.78s total wall, 1314x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Warn: GPU throttled below threshold (1271.26 MHz / 1740.00 MHz) (73% < 75%) on sample 42. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1301.47 MHz / 1740.00 MHz) (75% < 75%) on sample 54. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.49 MHz / 1740.00 MHz) (75% < 75%) on sample 70. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.25 MHz / 1740.00 MHz) (75% < 75%) on sample 90. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.02 MHz / 1740.00 MHz) (74% < 75%) on sample 105. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1297.34 MHz / 1740.00 MHz) (75% < 75%) on sample 119. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1303.13 MHz / 1740.00 MHz) (75% < 75%) on sample 127. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.40 MHz / 1740.00 MHz) (74% < 75%) on sample 132. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.87 MHz / 1740.00 MHz) (75% < 75%) on sample 140. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1279.04 MHz / 1740.00 MHz) (74% < 75%) on sample 185. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1289.92 MHz / 1740.00 MHz) (74% < 75%) on sample 209. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 62.641468ms GPU, 62.709517ms CPU, 13.84s total GPU, 15.03s total wall, 221x 
Pass: Batch: 62.059575ms GPU, 13.72s total GPU, 13.72s total wall, 221x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.121634ms GPU, 1.179373ms CPU, 0.67s total GPU, 0.72s total wall, 598x 
Pass: Batch: 1.141127ms GPU, 0.68s total GPU, 0.68s total wall, 598x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.408444ms GPU, 7.469726ms CPU, 9.29s total GPU, 9.40s total wall, 1254x 
Pass: Batch: 7.429977ms GPU, 9.32s total GPU, 9.32s total wall, 1254x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Warn: GPU throttled below threshold (1301.29 MHz / 1740.00 MHz) (75% < 75%) on sample 4. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1292.59 MHz / 1740.00 MHz) (74% < 75%) on sample 40. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.94 MHz / 1740.00 MHz) (75% < 75%) on sample 47. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1297.05 MHz / 1740.00 MHz) (75% < 75%) on sample 62. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1295.45 MHz / 1740.00 MHz) (74% < 75%) on sample 91. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1301.51 MHz / 1740.00 MHz) (75% < 75%) on sample 110. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1293.23 MHz / 1740.00 MHz) (74% < 75%) on sample 127. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.77 MHz / 1740.00 MHz) (75% < 75%) on sample 176. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.46 MHz / 1740.00 MHz) (74% < 75%) on sample 178. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.65 MHz / 1740.00 MHz) (75% < 75%) on sample 181. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1273.71 MHz / 1740.00 MHz) (73% < 75%) on sample 204. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1266.91 MHz / 1740.00 MHz) (73% < 75%) on sample 219. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 60.137934ms GPU, 60.204735ms CPU, 13.77s total GPU, 15.04s total wall, 229x 
Pass: Batch: 60.751392ms GPU, 13.91s total GPU, 13.91s total wall, 229x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.084227ms GPU, 1.141238ms CPU, 0.64s total GPU, 0.69s total wall, 590x 
Pass: Batch: 1.110707ms GPU, 0.66s total GPU, 0.66s total wall, 590x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.092801ms GPU, 1.149013ms CPU, 0.68s total GPU, 0.73s total wall, 618x 
Pass: Batch: 1.111744ms GPU, 0.69s total GPU, 0.69s total wall, 618x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 3.956825ms GPU, 3.986363ms CPU, 1.64s total GPU, 1.66s total wall, 414x 
Pass: Batch: 3.948100ms GPU, 1.63s total GPU, 1.63s total wall, 414x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 29.690767ms GPU, 29.721766ms CPU, 14.99s total GPU, 15.02s total wall, 505x 
Pass: Batch: 29.687214ms GPU, 14.99s total GPU, 14.99s total wall, 505x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 237.381445ms GPU, 237.426330ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.377606ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 3.950092ms GPU, 3.980554ms CPU, 1.53s total GPU, 1.55s total wall, 388x 
Pass: Batch: 3.947744ms GPU, 1.53s total GPU, 1.53s total wall, 388x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 29.689423ms GPU, 29.720722ms CPU, 12.35s total GPU, 12.37s total wall, 416x 
Pass: Batch: 29.686734ms GPU, 12.35s total GPU, 12.35s total wall, 416x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 237.379361ms GPU, 237.418091ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.378710ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 3.950191ms GPU, 3.979600ms CPU, 1.52s total GPU, 1.54s total wall, 384x 
Pass: Batch: 3.948274ms GPU, 1.52s total GPU, 1.52s total wall, 384x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 29.689429ms GPU, 29.721117ms CPU, 12.47s total GPU, 12.49s total wall, 420x 
Pass: Batch: 29.687815ms GPU, 12.47s total GPU, 12.47s total wall, 420x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 237.378273ms GPU, 237.416882ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.377992ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 3.949898ms GPU, 3.979619ms CPU, 1.44s total GPU, 1.46s total wall, 364x 
Pass: Batch: 3.948115ms GPU, 1.44s total GPU, 1.44s total wall, 364x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 3.950815ms GPU, 3.980521ms CPU, 1.37s total GPU, 1.38s total wall, 346x 
Pass: Batch: 3.947939ms GPU, 1.37s total GPU, 1.37s total wall, 346x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 6.377994ms GPU, 6.419318ms CPU, 4.11s total GPU, 4.15s total wall, 644x 
Pass: Batch: 6.406381ms GPU, 4.13s total GPU, 4.13s total wall, 644x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 47.853599ms GPU, 47.897543ms CPU, 15.03s total GPU, 15.05s total wall, 314x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (312 < 314)
Pass: Batch: 48.151688ms GPU, 15.02s total GPU, 15.02s total wall, 312x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 385.056704ms GPU, 385.118522ms CPU, 15.02s total GPU, 15.02s total wall, 39x 
Pass: Batch: 385.930128ms GPU, 15.05s total GPU, 15.05s total wall, 39x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 6.530393ms GPU, 6.572086ms CPU, 5.93s total GPU, 5.99s total wall, 908x 
Pass: Batch: 6.542507ms GPU, 5.94s total GPU, 5.94s total wall, 908x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 48.650249ms GPU, 48.694483ms CPU, 14.98s total GPU, 15.01s total wall, 308x 
Pass: Batch: 48.670667ms GPU, 14.99s total GPU, 14.99s total wall, 308x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 388.178391ms GPU, 388.257363ms CPU, 15.14s total GPU, 15.14s total wall, 39x 
Pass: Batch: 388.556251ms GPU, 15.15s total GPU, 15.15s total wall, 39x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 6.552215ms GPU, 6.593398ms CPU, 4.77s total GPU, 4.82s total wall, 728x 
Pass: Batch: 6.566115ms GPU, 4.78s total GPU, 4.78s total wall, 728x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 48.743282ms GPU, 48.787594ms CPU, 15.01s total GPU, 15.03s total wall, 308x 
Pass: Batch: 48.787362ms GPU, 15.03s total GPU, 15.03s total wall, 308x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 388.656379ms GPU, 388.716535ms CPU, 15.16s total GPU, 15.16s total wall, 39x 
Pass: Batch: 388.804400ms GPU, 15.16s total GPU, 15.16s total wall, 39x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 26.912828ms GPU, 26.955111ms CPU, 14.99s total GPU, 15.03s total wall, 557x 
Pass: Batch: 26.917367ms GPU, 14.99s total GPU, 14.99s total wall, 557x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 29.401528ms GPU, 29.443726ms CPU, 14.99s total GPU, 15.03s total wall, 510x 
Pass: Batch: 29.411151ms GPU, 15.00s total GPU, 15.00s total wall, 510x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 3.402193ms GPU, 3.448847ms CPU, 1.93s total GPU, 1.97s total wall, 568x 
Pass: Batch: 3.414976ms GPU, 1.94s total GPU, 1.94s total wall, 568x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 23.480613ms GPU, 23.529628ms CPU, 14.96s total GPU, 15.00s total wall, 637x 
Pass: Batch: 23.516178ms GPU, 14.98s total GPU, 14.98s total wall, 637x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 181.754775ms GPU, 181.810477ms CPU, 15.09s total GPU, 15.09s total wall, 83x 
Pass: Batch: 181.776581ms GPU, 15.09s total GPU, 15.09s total wall, 83x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 3.401302ms GPU, 3.448468ms CPU, 1.86s total GPU, 1.90s total wall, 548x 
Pass: Batch: 3.419589ms GPU, 1.87s total GPU, 1.87s total wall, 548x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 23.488434ms GPU, 23.537920ms CPU, 14.96s total GPU, 15.01s total wall, 637x 
Pass: Batch: 23.513193ms GPU, 14.98s total GPU, 14.98s total wall, 637x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 181.643994ms GPU, 181.699655ms CPU, 15.08s total GPU, 15.08s total wall, 83x 
Pass: Batch: 181.804405ms GPU, 15.09s total GPU, 15.09s total wall, 83x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 3.401956ms GPU, 3.448987ms CPU, 2.64s total GPU, 2.69s total wall, 776x 
Pass: Batch: 3.418095ms GPU, 2.65s total GPU, 2.65s total wall, 776x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 23.487150ms GPU, 23.536012ms CPU, 14.96s total GPU, 15.01s total wall, 637x 
Pass: Batch: 23.519906ms GPU, 14.98s total GPU, 14.98s total wall, 637x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 181.723007ms GPU, 181.778908ms CPU, 15.08s total GPU, 15.09s total wall, 83x 
Pass: Batch: 181.897181ms GPU, 15.10s total GPU, 15.10s total wall, 83x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 7.366120ms GPU, 7.412719ms CPU, 8.31s total GPU, 8.39s total wall, 1128x 
Pass: Batch: 7.367972ms GPU, 8.31s total GPU, 8.31s total wall, 1128x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 8.008980ms GPU, 8.056010ms CPU, 10.65s total GPU, 10.74s total wall, 1330x 
Pass: Batch: 8.015802ms GPU, 10.66s total GPU, 10.66s total wall, 1330x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.816072ms GPU, 0.836236ms CPU, 0.89s total GPU, 0.94s total wall, 1094x 
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 3.675674ms GPU, 3.696428ms CPU, 3.87s total GPU, 3.92s total wall, 1052x 
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 20.661180ms GPU, 20.683014ms CPU, 14.98s total GPU, 15.01s total wall, 725x 
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.815440ms GPU, 0.835429ms CPU, 0.90s total GPU, 0.95s total wall, 1104x 
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 3.674667ms GPU, 3.695505ms CPU, 4.88s total GPU, 4.94s total wall, 1328x 
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 20.709603ms GPU, 20.731204ms CPU, 14.97s total GPU, 15.01s total wall, 723x 
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.815282ms GPU, 0.835582ms CPU, 1.02s total GPU, 1.08s total wall, 1252x 
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 3.674214ms GPU, 3.695115ms CPU, 4.57s total GPU, 4.63s total wall, 1244x 
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 20.667797ms GPU, 20.689411ms CPU, 14.98s total GPU, 15.02s total wall, 725x 
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 106.270160ms GPU, 106.289743ms CPU, 15.09s total GPU, 15.10s total wall, 142x 
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 110.322646ms GPU, 110.341922ms CPU, 15.00s total GPU, 15.01s total wall, 136x 
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.858258ms GPU, 0.878922ms CPU, 1.08s total GPU, 1.14s total wall, 1258x 
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.807958ms GPU, 3.829499ms CPU, 6.18s total GPU, 6.25s total wall, 1622x 
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 21.560147ms GPU, 21.581794ms CPU, 14.98s total GPU, 15.02s total wall, 695x 
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.859541ms GPU, 0.879984ms CPU, 1.06s total GPU, 1.12s total wall, 1238x 
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 3.811747ms GPU, 3.833387ms CPU, 5.66s total GPU, 5.73s total wall, 1486x 
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 21.655323ms GPU, 21.676872ms CPU, 14.99s total GPU, 15.02s total wall, 692x 
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.857282ms GPU, 0.877879ms CPU, 1.05s total GPU, 1.11s total wall, 1226x 
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 3.806379ms GPU, 3.827519ms CPU, 4.94s total GPU, 5.00s total wall, 1298x 
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 21.555461ms GPU, 21.577144ms CPU, 14.98s total GPU, 15.01s total wall, 695x 
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 126.452230ms GPU, 126.475286ms CPU, 15.05s total GPU, 15.05s total wall, 119x 
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 131.043734ms GPU, 131.066367ms CPU, 15.07s total GPU, 15.08s total wall, 115x 
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.107526ms GPU, 35.142216ms CPU, 14.25s total GPU, 14.28s total wall, 406x 
Pass: Batch: 35.101660ms GPU, 14.25s total GPU, 14.25s total wall, 406x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.104036ms GPU, 35.138462ms CPU, 14.99s total GPU, 15.01s total wall, 427x 
Pass: Batch: 35.101636ms GPU, 14.99s total GPU, 14.99s total wall, 427x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.104638ms GPU, 35.139458ms CPU, 14.60s total GPU, 14.63s total wall, 416x 
Pass: Batch: 35.101821ms GPU, 14.60s total GPU, 14.60s total wall, 416x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.103681ms GPU, 35.138172ms CPU, 14.74s total GPU, 14.77s total wall, 420x 
Pass: Batch: 35.101448ms GPU, 14.74s total GPU, 14.74s total wall, 420x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.103631ms GPU, 35.138045ms CPU, 14.46s total GPU, 14.49s total wall, 412x 
Pass: Batch: 35.101639ms GPU, 14.46s total GPU, 14.46s total wall, 412x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.103685ms GPU, 35.138176ms CPU, 13.13s total GPU, 13.15s total wall, 374x 
Pass: Batch: 35.101350ms GPU, 13.13s total GPU, 13.13s total wall, 374x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 140.329778ms GPU, 140.367414ms CPU, 15.02s total GPU, 15.02s total wall, 107x 
Pass: Batch: 140.326663ms GPU, 15.01s total GPU, 15.02s total wall, 107x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.056107ms GPU, 5.119259ms CPU, 6.58s total GPU, 6.70s total wall, 1302x 
Pass: Batch: 5.098702ms GPU, 6.64s total GPU, 6.64s total wall, 1302x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.101744ms GPU, 5.164722ms CPU, 6.37s total GPU, 6.48s total wall, 1248x 
Pass: Batch: 5.137340ms GPU, 6.41s total GPU, 6.41s total wall, 1248x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.136228ms GPU, 5.198997ms CPU, 6.20s total GPU, 6.31s total wall, 1208x 
Pass: Batch: 5.169399ms GPU, 6.24s total GPU, 6.24s total wall, 1208x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 6.090238ms GPU, 6.153696ms CPU, 7.88s total GPU, 8.00s total wall, 1294x 
Pass: Batch: 6.122935ms GPU, 7.92s total GPU, 7.92s total wall, 1294x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.664014ms GPU, 34.728265ms CPU, 14.97s total GPU, 15.01s total wall, 432x 
Pass: Batch: 34.657809ms GPU, 14.97s total GPU, 14.97s total wall, 432x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.658852ms GPU, 34.723813ms CPU, 14.97s total GPU, 15.01s total wall, 432x 
Pass: Batch: 34.657804ms GPU, 14.97s total GPU, 14.97s total wall, 432x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 26.060172ms GPU, 26.123806ms CPU, 14.96s total GPU, 15.01s total wall, 574x 
Pass: Batch: 27.373125ms GPU, 15.71s total GPU, 15.71s total wall, 574x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.936918ms GPU, 3.985150ms CPU, 4.47s total GPU, 4.56s total wall, 1136x 
Pass: Batch: 3.974550ms GPU, 4.52s total GPU, 4.52s total wall, 1136x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.961090ms GPU, 4.009842ms CPU, 5.28s total GPU, 5.37s total wall, 1332x 
Pass: Batch: 3.981245ms GPU, 5.30s total GPU, 5.30s total wall, 1332x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.971849ms GPU, 4.020066ms CPU, 4.30s total GPU, 4.38s total wall, 1082x 
Pass: Batch: 3.983122ms GPU, 4.31s total GPU, 4.31s total wall, 1082x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.919510ms GPU, 3.972236ms CPU, 3.46s total GPU, 3.53s total wall, 884x 
Pass: Batch: 3.922634ms GPU, 3.47s total GPU, 3.47s total wall, 884x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.804381ms GPU, 3.853211ms CPU, 4.41s total GPU, 4.50s total wall, 1160x 
Pass: Batch: 3.820049ms GPU, 4.43s total GPU, 4.43s total wall, 1160x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.697329ms GPU, 3.745955ms CPU, 3.93s total GPU, 4.00s total wall, 1062x 
Pass: Batch: 3.713581ms GPU, 3.94s total GPU, 3.94s total wall, 1062x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 18.928021ms GPU, 18.978057ms CPU, 14.95s total GPU, 15.01s total wall, 790x 
Pass: Batch: 19.282683ms GPU, 15.23s total GPU, 15.23s total wall, 790x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.931717ms GPU, 5.980270ms CPU, 7.06s total GPU, 7.15s total wall, 1190x 
Pass: Batch: 5.952719ms GPU, 7.08s total GPU, 7.08s total wall, 1190x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.940446ms GPU, 5.989472ms CPU, 8.55s total GPU, 8.66s total wall, 1440x 
Pass: Batch: 5.970109ms GPU, 8.60s total GPU, 8.60s total wall, 1440x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.960137ms GPU, 6.008874ms CPU, 7.75s total GPU, 7.84s total wall, 1300x 
Pass: Batch: 5.978150ms GPU, 7.77s total GPU, 7.77s total wall, 1300x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.904078ms GPU, 5.953438ms CPU, 6.81s total GPU, 6.90s total wall, 1154x 
Pass: Batch: 5.916539ms GPU, 6.83s total GPU, 6.83s total wall, 1154x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.751593ms GPU, 5.799744ms CPU, 6.94s total GPU, 7.02s total wall, 1206x 
Pass: Batch: 5.774412ms GPU, 6.96s total GPU, 6.96s total wall, 1206x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.565430ms GPU, 5.613994ms CPU, 7.34s total GPU, 7.43s total wall, 1318x 
Pass: Batch: 5.584755ms GPU, 7.36s total GPU, 7.36s total wall, 1318x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 35.667090ms GPU, 35.718060ms CPU, 14.98s total GPU, 15.01s total wall, 420x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (416 < 420)
Pass: Batch: 36.116583ms GPU, 15.02s total GPU, 15.02s total wall, 416x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 48.821709ms GPU, 48.867604ms CPU, 14.99s total GPU, 15.01s total wall, 307x 
Pass: Batch: 48.884965ms GPU, 15.01s total GPU, 15.01s total wall, 307x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 49.040543ms GPU, 49.086050ms CPU, 15.01s total GPU, 15.03s total wall, 306x 
Pass: Batch: 49.073275ms GPU, 15.02s total GPU, 15.02s total wall, 306x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 49.493804ms GPU, 49.540027ms CPU, 15.00s total GPU, 15.02s total wall, 303x 
Pass: Batch: 49.523047ms GPU, 15.01s total GPU, 15.01s total wall, 303x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 69.854548ms GPU, 69.901324ms CPU, 15.02s total GPU, 15.03s total wall, 215x 
Pass: Batch: 69.872030ms GPU, 15.02s total GPU, 15.02s total wall, 215x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 142.770958ms GPU, 142.821874ms CPU, 15.13s total GPU, 15.14s total wall, 106x 
Pass: Batch: 142.778517ms GPU, 15.13s total GPU, 15.13s total wall, 106x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 177.771975ms GPU, 177.822334ms CPU, 15.11s total GPU, 15.12s total wall, 85x 
Pass: Batch: 177.793154ms GPU, 15.11s total GPU, 15.11s total wall, 85x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 195.671682ms GPU, 195.723371ms CPU, 15.07s total GPU, 15.07s total wall, 77x 
Pass: Batch: 195.855129ms GPU, 15.08s total GPU, 15.08s total wall, 77x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 23.511090ms GPU, 23.562557ms CPU, 14.95s total GPU, 15.00s total wall, 636x 
Pass: Batch: 23.532801ms GPU, 14.97s total GPU, 14.97s total wall, 636x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 23.620237ms GPU, 23.672582ms CPU, 14.98s total GPU, 15.02s total wall, 634x 
Pass: Batch: 23.642249ms GPU, 14.99s total GPU, 14.99s total wall, 634x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 23.820888ms GPU, 23.872551ms CPU, 14.96s total GPU, 15.01s total wall, 628x 
Pass: Batch: 23.849308ms GPU, 14.98s total GPU, 14.98s total wall, 628x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 26.944156ms GPU, 26.995850ms CPU, 14.98s total GPU, 15.02s total wall, 556x 
Pass: Batch: 26.952036ms GPU, 14.99s total GPU, 14.99s total wall, 556x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 31.052356ms GPU, 31.103368ms CPU, 14.97s total GPU, 15.00s total wall, 482x 
Pass: Batch: 31.061064ms GPU, 14.97s total GPU, 14.97s total wall, 482x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 37.703586ms GPU, 37.755028ms CPU, 15.01s total GPU, 15.04s total wall, 398x 
Pass: Batch: 37.712022ms GPU, 15.01s total GPU, 15.01s total wall, 398x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 94.103403ms GPU, 94.158023ms CPU, 15.06s total GPU, 15.07s total wall, 160x 
Pass: Batch: 94.144132ms GPU, 15.06s total GPU, 15.06s total wall, 160x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 4.607513ms GPU, 4.628848ms CPU, 6.52s total GPU, 6.59s total wall, 1416x 
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 12.644585ms GPU, 12.665763ms CPU, 14.96s total GPU, 15.01s total wall, 1183x 
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 41.050275ms GPU, 41.072142ms CPU, 15.02s total GPU, 15.04s total wall, 366x 
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 5.901551ms GPU, 5.922957ms CPU, 7.92s total GPU, 7.98s total wall, 1342x 
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 9.764933ms GPU, 9.786377ms CPU, 14.93s total GPU, 15.00s total wall, 1529x 
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 17.321801ms GPU, 17.343369ms CPU, 14.97s total GPU, 15.01s total wall, 864x 
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 13.055388ms GPU, 13.077390ms CPU, 14.95s total GPU, 15.00s total wall, 1145x 
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA A40

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise  |  GPU Time  | Noise  |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|--------|------------|--------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    350x |   4.967 ms |  0.29% |   4.929 ms |  0.30% | 435.665G |    350x |   4.921 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    378x |  35.153 ms |  0.09% |  35.108 ms |  0.09% | 489.348G |    378x |  35.101 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 275.160 ms |  0.01% | 275.079 ms |  0.00% | 499.634G |     55x | 275.077 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    378x |   4.969 ms |  0.37% |   4.931 ms |  0.39% | 435.485G |    378x |   4.921 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    368x |  35.156 ms |  0.09% |  35.108 ms |  0.10% | 489.348G |    368x |  35.102 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     55x | 275.156 ms |  0.01% | 275.079 ms |  0.00% | 499.635G |     55x | 275.077 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    372x |   4.968 ms |  0.31% |   4.931 ms |  0.33% | 435.519G |    372x |   4.921 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    382x |  35.156 ms |  0.10% |  35.109 ms |  0.10% | 489.336G |    382x |  35.102 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 275.125 ms |  0.00% | 275.082 ms |  0.00% | 499.629G |     55x | 275.077 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    396x |   4.964 ms |  0.36% |   4.931 ms |  0.35% | 435.526G |    396x |   4.921 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    356x |   4.966 ms |  0.43% |   4.933 ms |  0.42% | 435.363G |    356x |   4.921 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    460x |   5.065 ms |  0.18% |   5.023 ms |  0.15% | 427.569G |    460x |   5.017 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    423x |  35.508 ms |  0.06% |  35.464 ms |  0.04% | 484.434G |    423x |  35.456 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 276.576 ms |  0.01% | 276.523 ms |  0.01% | 497.025G |     55x | 276.510 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    510x |   5.070 ms |  0.30% |   5.023 ms |  0.23% | 427.537G |    510x |   5.018 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    423x |  35.517 ms |  0.02% |  35.462 ms |  0.01% | 484.452G |    423x |  35.458 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     55x | 276.602 ms |  0.01% | 276.517 ms |  0.00% | 497.036G |     55x | 276.510 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    460x |   5.068 ms |  0.13% |   5.022 ms |  0.08% | 427.605G |    460x |   5.018 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    423x |  35.516 ms |  0.05% |  35.464 ms |  0.04% | 484.436G |    423x |  35.457 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 276.581 ms |  0.00% | 276.518 ms |  0.00% | 497.035G |     55x | 276.512 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    492x |   5.065 ms |  0.22% |   5.023 ms |  0.21% | 427.565G |    492x |   5.017 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    490x |   5.064 ms |  0.06% |   5.022 ms |  0.02% | 427.634G |    490x |   5.017 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    666x | 854.504 us |  1.70% | 796.136 us |  1.74% |   2.697T |    666x | 809.922 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |   1356x |   5.131 ms |  0.55% |   5.069 ms |  0.52% |   3.389T |   1356x |   5.108 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    468x |  32.062 ms |  1.14% |  31.993 ms |  1.14% |   4.296T |    464x |  32.407 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5212357 |     8.13e-16 |    1.66e+00 |   2147483648 |    436x |   4.492 ms |  0.65% |   4.432 ms |  0.66% | 484.574G |    436x |   4.421 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             6080309 |     1.43e-15 |    2.66e+00 |  17179869184 |    432x |  34.726 ms |  0.04% |  34.659 ms |  0.02% | 495.689G |    432x |  34.659 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.11e-15 |    2.67e+00 | 137438953472 |     55x | 275.570 ms |  0.01% | 275.482 ms |  0.00% | 498.903G |     55x | 275.481 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           184425183 |     8.12e-16 |    1.69e+00 |   2147483648 |    458x |   4.482 ms |  0.20% |   4.422 ms |  0.05% | 485.681G |    458x |   4.422 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             7511056 |     1.43e-15 |    2.79e+00 |  17179869184 |    432x |  34.727 ms |  0.06% |  34.661 ms |  0.04% | 495.657G |    432x |  34.659 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.11e-15 |    2.61e+00 | 137438953472 |     55x | 275.575 ms |  0.01% | 275.481 ms |  0.00% | 498.906G |     55x | 275.483 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  23 |     1.30e-16 |    1.18e+01 |   2147483648 |    472x |   4.482 ms |  0.31% |   4.422 ms |  0.25% | 485.589G |    472x |   4.420 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             2033734 |     1.50e-16 |    4.14e+00 |   2147483648 |    484x |   4.481 ms |  0.19% |   4.422 ms |  0.18% | 485.637G |    484x |   4.420 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    652x | 954.184 us |  1.23% | 884.790 us |  1.21% |   2.427T |    652x | 898.283 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |   1460x |   5.475 ms |  0.47% |   5.399 ms |  0.41% |   3.182T |   1460x |   5.439 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    448x |  33.485 ms |  3.88% |  33.394 ms |  3.89% |   4.116T |    447x |  33.646 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                1023 |     9.40e-17 |    1.36e-01 |   2147483648 |    662x | 975.288 us |  2.34% | 906.473 us |  2.34% |   2.369T |    662x | 921.321 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                1761 |     9.38e-17 |    1.30e-01 |  17179869184 |   1236x |   5.570 ms |  0.52% |   5.497 ms |  0.50% |   3.125T |   1236x |   5.528 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1114405 |     9.38e-17 |    6.55e-02 | 137438953472 |    442x |  33.979 ms |  1.48% |  33.903 ms |  1.48% |   4.054T |    441x |  34.029 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    556x | 983.182 us |  1.86% | 915.536 us |  1.98% |   2.346T |    569x | 926.202 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |   1124x |   5.620 ms |  0.40% |   5.549 ms |  0.39% |   3.096T |   1124x |   5.564 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    439x |  34.173 ms |  1.20% |  34.094 ms |  1.20% |   4.031T |    439x |  34.197 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  23 |     1.30e-16 |    1.18e+01 |   2147483648 |    436x |   4.589 ms |  0.46% |   4.520 ms |  0.43% | 475.115G |    436x |   4.512 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             2033734 |     1.50e-16 |    4.14e+00 |   2147483648 |    460x |   4.583 ms |  0.33% |   4.514 ms |  0.28% | 475.704G |    460x |   4.513 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    536x | 663.730 us |  2.53% | 617.294 us |  2.32% |   3.479T |    814x | 629.332 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |   1060x |   4.036 ms |  0.60% |   3.984 ms |  0.56% |   4.312T |   1060x |   3.997 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    558x |  24.634 ms |  1.92% |  24.579 ms |  1.95% |   5.592T |    558x |  24.964 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9235352923149792215 |     9.94e-01 |    9.15e+14 |   2147483648 |    924x | 651.233 us |  1.88% | 605.365 us |  1.95% |   3.547T |    924x | 606.270 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9242092863729014487 |     9.92e-01 |    6.78e+14 |  17179869184 |    988x |   3.749 ms |  0.60% |   3.697 ms |  0.54% |   4.646T |    988x |   3.711 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9249198475532416415 |     9.91e-01 |    4.98e+14 | 137438953472 |    671x |  22.330 ms |  0.75% |  22.273 ms |  0.75% |   6.171T |    671x |  22.333 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9245970485898545071 |     1.00e+00 |    9.25e+14 |   2147483648 |    482x | 652.517 us |  1.48% | 606.096 us |  1.53% |   3.543T |    847x | 602.513 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9250259193034211573 |     1.00e+00 |    6.82e+14 |  17179869184 |    816x |   3.720 ms |  0.49% |   3.668 ms |  0.46% |   4.684T |    816x |   3.680 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9254943493541249018 |     1.00e+00 |    4.99e+14 | 137438953472 |    681x |  22.011 ms |  0.63% |  21.958 ms |  0.63% |   6.259T |    681x |  21.997 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 4670591805976312309 |     5.97e-16 |    4.50e+15 |   2147483648 |    670x | 650.540 us |  1.97% | 604.438 us |  2.06% |   3.553T |    836x | 613.474 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9336356184969730189 |     1.19e-15 |    8.71e+14 |   2147483648 |    492x | 652.733 us |  1.44% | 606.501 us |  1.47% |   3.541T |    839x | 612.458 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    518x | 926.666 us |  1.72% | 880.208 us |  1.75% |   2.440T |    577x | 899.312 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |   1344x |   6.012 ms |  0.53% |   5.960 ms |  0.50% |   2.883T |   1344x |   5.977 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    325x |  38.741 ms |  5.41% |  38.682 ms |  5.43% |   3.553T |    325x |  39.312 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9150797933144386324 |     5.07e-04 |    5.89e+11 |   2147483648 |    608x | 886.865 us |  1.62% | 840.122 us |  1.45% |   2.556T |    608x | 850.445 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9159151901915098489 |     4.86e-04 |    4.65e+11 |  17179869184 |   1144x |   5.607 ms |  0.71% |   5.554 ms |  0.72% |   3.093T |   1144x |   5.573 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9162780337528738594 |     4.92e-04 |    3.45e+11 | 137438953472 |    427x |  35.104 ms |  1.21% |  35.047 ms |  1.22% |   3.922T |    427x |  35.065 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9192135281175610957 |     4.32e-03 |    1.16e+13 |   2147483648 |    550x | 883.248 us |  2.64% | 836.527 us |  1.79% |   2.567T |    613x | 845.551 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9198476247518247123 |     4.76e-03 |    9.01e+12 |  17179869184 |   1164x |   5.572 ms |  0.55% |   5.519 ms |  0.54% |   3.113T |   1164x |   5.531 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9204539240587868441 |     5.62e-03 |    6.22e+12 | 137438953472 |    431x |  34.803 ms |  1.97% |  34.747 ms |  1.97% |   3.955T |    431x |  34.724 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |       5119746296291 |     9.23e-17 |    4.33e+12 |   2147483648 |    580x | 898.863 us |  2.24% | 849.893 us |  1.47% |   2.527T |    597x | 859.938 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9175385416707686023 |     9.15e-17 |    5.05e+12 |   2147483648 |    584x | 895.550 us |  1.58% | 848.597 us |  1.33% |   2.531T |    602x | 870.208 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    604x |   1.077 ms |  1.44% |   1.028 ms |  1.16% |   2.089T |    604x |   1.048 ms |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |   1444x |   7.147 ms |  0.71% |   7.096 ms |  0.69% |   2.421T |   1444x |   7.114 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    222x |  59.233 ms | 21.62% |  59.173 ms | 21.64% |   2.323T |    222x |  57.792 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |    8145168867099390 |     2.43e-06 |    2.91e+09 |   2147483648 |    514x |   1.026 ms |  1.50% | 977.994 us |  0.71% |   2.196T |    522x | 994.259 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9053868338561628364 |     2.32e-06 |    2.32e+09 |  17179869184 |   1484x |   6.686 ms |  0.78% |   6.635 ms |  0.78% |   2.589T |   1484x |   6.666 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9088082522102842549 |     2.35e-06 |    1.60e+09 | 137438953472 |    314x |  47.777 ms | 17.88% |  47.720 ms | 17.90% |   2.880T |    314x |  47.780 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9107669666095369933 |     2.27e-05 |    5.79e+10 |   2147483648 |    652x |   1.028 ms |  0.90% | 978.556 us |  0.74% |   2.195T |    652x | 990.212 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9119883997669450902 |     2.51e-05 |    4.78e+10 |  17179869184 |   1414x |   6.659 ms |  0.62% |   6.605 ms |  0.60% |   2.601T |   1414x |   6.663 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9130991244812550455 |     2.99e-05 |    3.64e+10 | 137438953472 |    337x |  44.574 ms | 12.83% |  44.507 ms | 12.85% |   3.088T |    337x |  45.161 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |         31875524035 |     9.23e-17 |    1.89e+10 |   2147483648 |    512x |   1.039 ms |  1.16% | 990.944 us |  1.16% |   2.167T |    516x |   1.012 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |    1542156532184018 |     9.15e-17 |    2.72e+10 |   2147483648 |    612x |   1.048 ms |  2.04% |   1.001 ms |  1.65% |   2.146T |    612x |   1.017 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    766x | 782.092 us |  1.56% | 725.519 us |  1.59% |   2.960T |    766x | 738.451 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |   1042x |   4.425 ms |  0.57% |   4.365 ms |  0.50% |   3.936T |   1042x |   4.381 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    526x |  26.113 ms |  1.72% |  26.051 ms |  1.75% |   5.276T |    526x |  26.349 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             1227579 |     1.59e-16 |    1.92e-01 |   2147483648 |    732x | 782.230 us |  0.98% | 726.215 us |  0.95% |   2.957T |    732x | 739.396 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             1317433 |     1.59e-16 |    1.31e-01 |  17179869184 |    910x |   4.427 ms |  0.52% |   4.368 ms |  0.51% |   3.933T |    910x |   4.384 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |           338848549 |     1.59e-16 |    1.25e-01 | 137438953472 |    528x |  26.106 ms |  1.75% |  26.043 ms |  1.77% |   5.277T |    528x |  26.342 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    536x | 783.374 us |  2.20% | 727.175 us |  2.29% |   2.953T |    718x | 735.578 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    898x |   4.425 ms |  0.50% |   4.367 ms |  0.50% |   3.934T |    898x |   4.384 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    528x |  26.101 ms |  1.75% |  26.039 ms |  1.77% |   5.278T |    528x |  26.334 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 4670591805976312309 |     5.97e-16 |    4.50e+15 |   2147483648 |    910x | 757.693 us |  1.55% | 702.729 us |  1.35% |   3.056T |    910x | 710.907 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9332609867851462695 |     1.48e-15 |    8.69e+14 |   2147483648 |    774x | 760.966 us |  1.73% | 704.855 us |  1.52% |   3.047T |    774x | 714.631 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |   1126x |   1.036 ms |  1.76% | 978.002 us |  1.72% |   2.196T |   1126x | 991.861 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |   1374x |   6.358 ms |  0.53% |   6.299 ms |  0.51% |   2.728T |   1374x |   6.316 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    326x |  40.453 ms |  8.71% |  40.387 ms |  8.73% |   3.403T |    326x |  40.794 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   4 |     9.40e-17 |    1.36e-01 |   2147483648 |    608x |   1.030 ms |  1.14% | 973.651 us |  1.12% |   2.206T |    608x | 997.057 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   9 |     9.38e-17 |    1.30e-01 |  17179869184 |   1266x |   6.355 ms |  0.54% |   6.295 ms |  0.51% |   2.729T |   1266x |   6.312 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                3485 |     9.38e-17 |    6.55e-02 | 137438953472 |    333x |  40.629 ms |  8.81% |  40.563 ms |  8.83% |   3.388T |    333x |  40.928 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    612x |   1.030 ms |  0.95% | 973.035 us |  0.91% |   2.207T |    612x | 997.051 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |   1254x |   6.359 ms |  0.60% |   6.300 ms |  0.59% |   2.727T |   1254x |   6.318 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    320x |  40.588 ms |  8.96% |  40.520 ms |  8.97% |   3.392T |    320x |  40.928 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |       5119746296291 |     9.23e-17 |    4.33e+12 |   2147483648 |    568x |   1.001 ms |  1.25% | 943.060 us |  0.99% |   2.277T |    568x | 961.125 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9179523262238978462 |     9.10e-17 |    5.89e+12 |   2147483648 |    514x |   1.004 ms |  1.71% | 946.494 us |  1.35% |   2.269T |    549x | 962.271 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    534x |   1.179 ms |  1.46% |   1.121 ms |  1.25% |   1.915T |    534x |   1.142 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |   1324x |   7.470 ms |  0.53% |   7.410 ms |  0.53% |   2.319T |   1324x |   7.429 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    223x |  61.897 ms | 21.88% |  61.828 ms | 21.90% |   2.223T |    223x |  62.509 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.40e-17 |    1.36e-01 |   2147483648 |   1044x |   1.183 ms |  1.37% |   1.125 ms |  1.34% |   1.909T |   1044x |   1.139 ms |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.38e-17 |    1.30e-01 |  17179869184 |   1314x |   7.482 ms |  0.56% |   7.422 ms |  0.55% |   2.315T |   1314x |   7.443 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                  13 |     9.38e-17 |    6.55e-02 | 137438953472 |    221x |  62.710 ms | 20.52% |  62.641 ms | 20.55% |   2.194T |    221x |  62.060 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    598x |   1.179 ms |  1.60% |   1.122 ms |  1.33% |   1.915T |    598x |   1.141 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |   1254x |   7.470 ms |  0.52% |   7.408 ms |  0.52% |   2.319T |   1254x |   7.430 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    229x |  60.205 ms | 21.82% |  60.138 ms | 21.84% |   2.285T |    229x |  60.751 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |         31875524035 |     9.23e-17 |    1.89e+10 |   2147483648 |    590x |   1.141 ms |  1.30% |   1.084 ms |  1.16% |   1.981T |    590x |   1.111 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |    1579539927528402 |     9.10e-17 |    3.23e+10 |   2147483648 |    618x |   1.149 ms |  1.36% |   1.093 ms |  1.24% |   1.965T |    618x |   1.112 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    414x |   3.986 ms |  0.40% |   3.957 ms |  0.40% | 542.729G |    414x |   3.948 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    505x |  29.722 ms |  0.01% |  29.691 ms |  0.00% | 578.627G |    505x |  29.687 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     64x | 237.426 ms |  0.00% | 237.381 ms |  0.00% | 578.979G |     64x | 237.378 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    388x |   3.981 ms |  0.37% |   3.950 ms |  0.11% | 543.654G |    388x |   3.948 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    416x |  29.721 ms |  0.02% |  29.689 ms |  0.01% | 578.653G |    416x |  29.687 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     64x | 237.418 ms |  0.00% | 237.379 ms |  0.00% | 578.984G |     64x | 237.379 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    384x |   3.980 ms |  0.17% |   3.950 ms |  0.17% | 543.641G |    384x |   3.948 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    420x |  29.721 ms |  0.05% |  29.689 ms |  0.03% | 578.653G |    420x |  29.688 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     64x | 237.417 ms |  0.00% | 237.378 ms |  0.00% | 578.987G |     64x | 237.378 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    364x |   3.980 ms |  0.05% |   3.950 ms |  0.02% | 543.681G |    364x |   3.948 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    346x |   3.981 ms |  0.29% |   3.951 ms |  0.29% | 543.555G |    346x |   3.948 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    644x |   6.419 ms |  0.82% |   6.378 ms |  0.81% | 336.702G |    644x |   6.406 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    314x |  47.898 ms |  0.58% |  47.854 ms |  0.58% | 359.009G |    312x |  48.152 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     39x | 385.119 ms |  0.59% | 385.057 ms |  0.59% | 356.932G |     39x | 385.930 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    908x |   6.572 ms |  0.75% |   6.530 ms |  0.74% | 328.844G |    908x |   6.543 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    308x |  48.694 ms |  0.47% |  48.650 ms |  0.47% | 353.130G |    308x |  48.671 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     39x | 388.257 ms |  0.34% | 388.178 ms |  0.34% | 354.061G |     39x | 388.556 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    728x |   6.593 ms |  0.78% |   6.552 ms |  0.78% | 327.749G |    728x |   6.566 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    308x |  48.788 ms |  0.35% |  48.743 ms |  0.35% | 352.456G |    308x |  48.787 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     39x | 388.717 ms |  0.38% | 388.656 ms |  0.38% | 353.626G |     39x | 388.804 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    557x |  26.955 ms |  0.49% |  26.913 ms |  0.49% |  79.794G |    557x |  26.917 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    510x |  29.444 ms |  0.86% |  29.402 ms |  0.86% |  73.040G |    510x |  29.411 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    568x |   3.449 ms |  0.94% |   3.402 ms |  0.94% | 631.206G |    568x |   3.415 ms |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    637x |  23.530 ms |  0.62% |  23.481 ms |  0.62% | 731.662G |    637x |  23.516 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     83x | 181.810 ms |  0.30% | 181.755 ms |  0.30% | 756.178G |     83x | 181.777 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    548x |   3.448 ms |  1.02% |   3.401 ms |  1.02% | 631.371G |    548x |   3.420 ms |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    637x |  23.538 ms |  0.66% |  23.488 ms |  0.67% | 731.418G |    637x |  23.513 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     83x | 181.700 ms |  0.58% | 181.644 ms |  0.58% | 756.639G |     83x | 181.804 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    776x |   3.449 ms |  0.84% |   3.402 ms |  0.84% | 631.250G |    776x |   3.418 ms |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    637x |  23.536 ms |  0.66% |  23.487 ms |  0.67% | 731.458G |    637x |  23.520 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     83x | 181.779 ms |  0.53% | 181.723 ms |  0.53% | 756.310G |     83x | 181.897 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |   1128x |   7.413 ms |  0.45% |   7.366 ms |  0.45% | 291.535G |   1128x |   7.368 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |   1330x |   8.056 ms |  0.54% |   8.009 ms |  0.53% | 268.134G |   1330x |   8.016 ms |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1094x | 836.236 us |  2.36% | 816.072 us |  2.28% |   2.631T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1052x |   3.696 ms |  0.75% |   3.676 ms |  0.75% |   4.674T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    725x |  20.683 ms |  1.41% |  20.661 ms |  1.41% |   6.652T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1104x | 835.429 us |  2.31% | 815.440 us |  2.33% |   2.634T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1328x |   3.696 ms |  0.73% |   3.675 ms |  0.72% |   4.675T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    723x |  20.731 ms |  1.40% |  20.710 ms |  1.40% |   6.636T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1252x | 835.582 us |  2.25% | 815.282 us |  2.18% |   2.634T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1244x |   3.695 ms |  0.76% |   3.674 ms |  0.76% |   4.676T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    725x |  20.689 ms |  1.39% |  20.668 ms |  1.39% |   6.650T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    142x | 106.290 ms |  0.21% | 106.270 ms |  0.21% |  20.208G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    136x | 110.342 ms |  0.24% | 110.323 ms |  0.24% |  19.465G |         |            |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1258x | 878.922 us |  2.91% | 858.258 us |  2.80% |   2.502T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1622x |   3.829 ms |  0.96% |   3.808 ms |  0.95% |   4.512T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    695x |  21.582 ms |  1.49% |  21.560 ms |  1.50% |   6.375T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1238x | 879.984 us |  2.71% | 859.541 us |  2.75% |   2.498T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1486x |   3.833 ms |  1.05% |   3.812 ms |  1.03% |   4.507T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    692x |  21.677 ms |  1.50% |  21.655 ms |  1.50% |   6.347T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1226x | 877.879 us |  2.51% | 857.282 us |  2.51% |   2.505T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1298x |   3.828 ms |  0.87% |   3.806 ms |  0.87% |   4.513T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    695x |  21.577 ms |  1.42% |  21.555 ms |  1.42% |   6.376T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    119x | 126.475 ms |  0.31% | 126.452 ms |  0.31% |  16.983G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    115x | 131.066 ms |  0.33% | 131.044 ms |  0.33% |  16.388G |         |            |

## bench_dgemm_sweep

### [0] NVIDIA A40

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise  |  GPU Time  | Noise  |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|--------|------------|--------|----------|---------|------------|
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    406x |  35.142 ms |  0.10% |  35.108 ms |  0.10% | 489.350G |    406x |  35.102 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    427x |  35.138 ms |  0.03% |  35.104 ms |  0.02% | 489.399G |    427x |  35.102 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    416x |  35.139 ms |  0.04% |  35.105 ms |  0.03% | 489.390G |    416x |  35.102 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    420x |  35.138 ms |  0.01% |  35.104 ms |  0.00% | 489.404G |    420x |  35.101 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    412x |  35.138 ms |  0.01% |  35.104 ms |  0.00% | 489.404G |    412x |  35.102 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    374x |  35.138 ms |  0.01% |  35.104 ms |  0.00% | 489.404G |    374x |  35.101 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    107x | 140.367 ms |  0.00% | 140.330 ms |  0.00% | 489.700G |    107x | 140.327 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |   1302x |   5.119 ms |  0.53% |   5.056 ms |  0.51% |   3.398T |   1302x |   5.099 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |   1248x |   5.165 ms |  0.50% |   5.102 ms |  0.49% |   3.367T |   1248x |   5.137 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |   1208x |   5.199 ms |  0.54% |   5.136 ms |  0.52% |   3.345T |   1208x |   5.169 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |   1294x |   6.154 ms |  0.64% |   6.090 ms |  0.62% |   2.821T |   1294x |   6.123 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    432x |  34.728 ms |  0.11% |  34.664 ms |  0.10% | 495.611G |    432x |  34.658 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    432x |  34.724 ms |  0.03% |  34.659 ms |  0.02% | 495.685G |    432x |  34.658 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    574x |  26.124 ms | 19.80% |  26.060 ms | 19.85% |   2.637T |    574x |  27.373 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |   1136x |   3.985 ms |  0.53% |   3.937 ms |  0.53% |   4.364T |   1136x |   3.975 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |   1332x |   4.010 ms |  0.65% |   3.961 ms |  0.63% |   4.337T |   1332x |   3.981 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |   1082x |   4.020 ms |  0.54% |   3.972 ms |  0.53% |   4.325T |   1082x |   3.983 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    884x |   3.972 ms |  0.44% |   3.920 ms |  0.43% |   4.383T |    884x |   3.923 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |   1160x |   3.853 ms |  0.58% |   3.804 ms |  0.56% |   4.516T |   1160x |   3.820 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |   1062x |   3.746 ms |  0.53% |   3.697 ms |  0.44% |   4.647T |   1062x |   3.714 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    790x |  18.978 ms | 18.50% |  18.928 ms | 18.55% |   3.631T |    790x |  19.283 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |   1190x |   5.980 ms |  0.60% |   5.932 ms |  0.60% |   2.896T |   1190x |   5.953 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |   1440x |   5.989 ms |  0.61% |   5.940 ms |  0.61% |   2.892T |   1440x |   5.970 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |   1300x |   6.009 ms |  0.47% |   5.960 ms |  0.46% |   2.882T |   1300x |   5.978 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |   1154x |   5.953 ms |  0.48% |   5.904 ms |  0.47% |   2.910T |   1154x |   5.917 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |   1206x |   5.800 ms |  0.57% |   5.752 ms |  0.58% |   2.987T |   1206x |   5.774 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |   1318x |   5.614 ms |  0.64% |   5.565 ms |  0.64% |   3.087T |   1318x |   5.585 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    420x |  35.718 ms | 12.40% |  35.667 ms | 12.42% |   1.927T |    416x |  36.117 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    307x |  48.868 ms |  0.44% |  48.822 ms |  0.44% | 351.890G |    307x |  48.885 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    306x |  49.086 ms |  0.47% |  49.041 ms |  0.47% | 350.320G |    306x |  49.073 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    303x |  49.540 ms |  0.49% |  49.494 ms |  0.49% | 347.112G |    303x |  49.523 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    215x |  69.901 ms |  0.49% |  69.855 ms |  0.49% | 245.938G |    215x |  69.872 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    106x | 142.822 ms |  0.42% | 142.771 ms |  0.42% | 120.332G |    106x | 142.779 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |     85x | 177.822 ms |  0.42% | 177.772 ms |  0.42% |  96.640G |     85x | 177.793 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |     77x | 195.723 ms |  0.57% | 195.672 ms |  0.57% | 351.198G |     77x | 195.855 ms |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    636x |  23.563 ms |  0.62% |  23.511 ms |  0.62% | 730.713G |    636x |  23.533 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    634x |  23.673 ms |  0.63% |  23.620 ms |  0.63% | 727.337G |    634x |  23.642 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    628x |  23.873 ms |  0.70% |  23.821 ms |  0.71% | 721.210G |    628x |  23.849 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    556x |  26.996 ms |  0.46% |  26.944 ms |  0.46% | 637.610G |    556x |  26.952 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    482x |  31.103 ms |  0.61% |  31.052 ms |  0.61% | 553.255G |    482x |  31.061 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    398x |  37.755 ms |  0.62% |  37.704 ms |  0.62% | 455.656G |    398x |  37.712 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    160x |  94.158 ms |  0.66% |  94.103 ms |  0.66% | 730.255G |    160x |  94.144 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1416x |   4.629 ms |  0.84% |   4.608 ms |  0.84% |   3.729T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1183x |  12.666 ms |  0.79% |  12.645 ms |  0.80% |   1.359T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |    366x |  41.072 ms |  0.48% |  41.050 ms |  0.48% | 418.508G |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1342x |   5.923 ms |  0.59% |   5.902 ms |  0.59% |   2.911T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1529x |   9.786 ms |  0.62% |   9.765 ms |  0.62% |   1.759T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |    864x |  17.343 ms |  0.36% |  17.322 ms |  0.36% | 991.806G |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1145x |  13.077 ms |  0.69% |  13.055 ms |  0.68% |   5.264T |         |            |
