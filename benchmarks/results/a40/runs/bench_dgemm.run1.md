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
Pass: Cold: 4.924128ms GPU, 4.952383ms CPU, 1.87s total GPU, 1.89s total wall, 380x 
Pass: Batch: 4.922260ms GPU, 1.87s total GPU, 1.87s total wall, 380x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 35.110183ms GPU, 35.139785ms CPU, 10.60s total GPU, 10.62s total wall, 302x 
Pass: Batch: 35.104438ms GPU, 10.60s total GPU, 10.60s total wall, 302x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 275.086062ms GPU, 275.124029ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.084226ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 4.931291ms GPU, 4.959782ms CPU, 1.57s total GPU, 1.58s total wall, 318x 
Pass: Batch: 4.922046ms GPU, 1.57s total GPU, 1.57s total wall, 318x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 35.112831ms GPU, 35.142376ms CPU, 6.39s total GPU, 6.40s total wall, 182x 
Pass: Batch: 35.103806ms GPU, 6.39s total GPU, 6.39s total wall, 182x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 275.082370ms GPU, 275.119367ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.083623ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 4.930511ms GPU, 4.958920ms CPU, 1.75s total GPU, 1.76s total wall, 354x 
Pass: Batch: 4.922128ms GPU, 1.74s total GPU, 1.74s total wall, 354x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 35.110891ms GPU, 35.140438ms CPU, 6.95s total GPU, 6.96s total wall, 198x 
Pass: Batch: 35.103827ms GPU, 6.95s total GPU, 6.95s total wall, 198x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 275.080898ms GPU, 275.117425ms CPU, 15.13s total GPU, 15.13s total wall, 55x 
Pass: Batch: 275.082808ms GPU, 15.13s total GPU, 15.13s total wall, 55x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 4.930663ms GPU, 4.958391ms CPU, 1.78s total GPU, 1.79s total wall, 360x 
Pass: Batch: 4.922109ms GPU, 1.77s total GPU, 1.77s total wall, 360x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 4.930810ms GPU, 4.959283ms CPU, 1.78s total GPU, 1.79s total wall, 360x 
Pass: Batch: 4.922166ms GPU, 1.77s total GPU, 1.77s total wall, 360x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021852ms GPU, 5.059082ms CPU, 1.65s total GPU, 1.67s total wall, 328x 
Pass: Batch: 5.017213ms GPU, 1.65s total GPU, 1.65s total wall, 328x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.464558ms GPU, 35.502814ms CPU, 14.11s total GPU, 14.14s total wall, 398x 
Pass: Batch: 35.457517ms GPU, 14.11s total GPU, 14.11s total wall, 398x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.523395ms GPU, 276.569438ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.516049ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.022015ms GPU, 5.059139ms CPU, 1.79s total GPU, 1.81s total wall, 356x 
Pass: Batch: 5.017577ms GPU, 1.79s total GPU, 1.79s total wall, 356x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.464881ms GPU, 35.503240ms CPU, 11.14s total GPU, 11.15s total wall, 314x 
Pass: Batch: 35.457894ms GPU, 11.13s total GPU, 11.13s total wall, 314x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.523061ms GPU, 276.569144ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.516840ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021855ms GPU, 5.059067ms CPU, 1.98s total GPU, 2.00s total wall, 394x 
Pass: Batch: 5.017392ms GPU, 1.98s total GPU, 1.98s total wall, 394x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 35.464689ms GPU, 35.502856ms CPU, 15.00s total GPU, 15.02s total wall, 423x 
Pass: Batch: 35.457548ms GPU, 15.00s total GPU, 15.00s total wall, 423x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 276.522353ms GPU, 276.569168ms CPU, 15.21s total GPU, 15.21s total wall, 55x 
Pass: Batch: 276.515015ms GPU, 15.21s total GPU, 15.21s total wall, 55x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021899ms GPU, 5.058863ms CPU, 2.16s total GPU, 2.18s total wall, 430x 
Pass: Batch: 5.017493ms GPU, 2.16s total GPU, 2.16s total wall, 430x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 5.021910ms GPU, 5.058476ms CPU, 1.64s total GPU, 1.65s total wall, 326x 
Pass: Batch: 5.017321ms GPU, 1.64s total GPU, 1.64s total wall, 326x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.784772ms GPU, 0.837780ms CPU, 0.24s total GPU, 0.26s total wall, 306x 
Pass: Batch: 0.790265ms GPU, 0.52s total GPU, 0.52s total wall, 657x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.950731ms GPU, 5.005674ms CPU, 2.23s total GPU, 2.26s total wall, 450x 
Pass: Batch: 4.994030ms GPU, 2.25s total GPU, 2.25s total wall, 450x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 31.288431ms GPU, 31.345228ms CPU, 14.99s total GPU, 15.02s total wall, 479x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (477 < 479)
Pass: Batch: 31.522289ms GPU, 15.04s total GPU, 15.04s total wall, 477x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.429731ms GPU, 4.483078ms CPU, 1.75s total GPU, 1.78s total wall, 396x 
Pass: Batch: 4.421492ms GPU, 1.75s total GPU, 1.75s total wall, 396x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.659635ms GPU, 34.715456ms CPU, 10.40s total GPU, 10.42s total wall, 300x 
Pass: Batch: 34.657701ms GPU, 10.40s total GPU, 10.40s total wall, 300x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 275.500849ms GPU, 275.566763ms CPU, 15.15s total GPU, 15.16s total wall, 55x 
Pass: Batch: 275.496169ms GPU, 15.15s total GPU, 15.15s total wall, 55x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.420453ms GPU, 4.474230ms CPU, 1.42s total GPU, 1.45s total wall, 322x 
Pass: Batch: 4.419683ms GPU, 1.42s total GPU, 1.42s total wall, 322x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.659309ms GPU, 34.715248ms CPU, 11.58s total GPU, 11.60s total wall, 334x 
Pass: Batch: 34.658919ms GPU, 11.58s total GPU, 11.58s total wall, 334x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 275.491913ms GPU, 275.557872ms CPU, 15.15s total GPU, 15.16s total wall, 55x 
Pass: Batch: 275.492270ms GPU, 15.15s total GPU, 15.15s total wall, 55x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.420838ms GPU, 4.474714ms CPU, 1.93s total GPU, 1.96s total wall, 436x 
Pass: Batch: 4.420258ms GPU, 1.93s total GPU, 1.93s total wall, 436x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.420656ms GPU, 4.474371ms CPU, 1.51s total GPU, 1.54s total wall, 342x 
Pass: Batch: 4.419539ms GPU, 1.51s total GPU, 1.51s total wall, 342x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.876554ms GPU, 0.938542ms CPU, 0.27s total GPU, 0.30s total wall, 310x 
Pass: Batch: 0.879264ms GPU, 0.52s total GPU, 0.52s total wall, 593x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.282548ms GPU, 5.346312ms CPU, 2.28s total GPU, 2.32s total wall, 432x 
Pass: Batch: 5.309250ms GPU, 2.29s total GPU, 2.29s total wall, 432x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 32.515538ms GPU, 32.581982ms CPU, 14.99s total GPU, 15.03s total wall, 461x 
Warn: Current measurement timed out (15.07s) before accumulating min_samples (460 < 461)
Pass: Batch: 32.765884ms GPU, 15.07s total GPU, 15.07s total wall, 460x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.888225ms GPU, 0.949920ms CPU, 0.28s total GPU, 0.30s total wall, 314x 
Pass: Batch: 0.896911ms GPU, 0.53s total GPU, 0.53s total wall, 587x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.377026ms GPU, 5.441298ms CPU, 2.36s total GPU, 2.39s total wall, 438x 
Pass: Batch: 5.395456ms GPU, 2.36s total GPU, 2.36s total wall, 438x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 32.890641ms GPU, 32.957167ms CPU, 14.97s total GPU, 15.01s total wall, 455x 
Pass: Batch: 32.995289ms GPU, 15.01s total GPU, 15.01s total wall, 455x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.892824ms GPU, 0.954187ms CPU, 0.28s total GPU, 0.31s total wall, 316x 
Pass: Batch: 0.901856ms GPU, 0.53s total GPU, 0.53s total wall, 584x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 5.409813ms GPU, 5.473854ms CPU, 2.88s total GPU, 2.92s total wall, 532x 
Pass: Batch: 5.426940ms GPU, 2.89s total GPU, 2.89s total wall, 532x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 33.026552ms GPU, 33.093166ms CPU, 14.96s total GPU, 15.00s total wall, 453x 
Pass: Batch: 33.085445ms GPU, 14.99s total GPU, 14.99s total wall, 453x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 4.521195ms GPU, 4.583202ms CPU, 1.64s total GPU, 1.67s total wall, 362x 
Pass: Batch: 4.511798ms GPU, 1.63s total GPU, 1.63s total wall, 362x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 4.513404ms GPU, 4.576114ms CPU, 1.60s total GPU, 1.63s total wall, 354x 
Pass: Batch: 4.512409ms GPU, 1.60s total GPU, 1.60s total wall, 354x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.601233ms GPU, 0.642722ms CPU, 0.27s total GPU, 0.30s total wall, 446x 
Pass: Batch: 0.612367ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.860637ms GPU, 3.902789ms CPU, 1.30s total GPU, 1.33s total wall, 338x 
Pass: Batch: 3.876191ms GPU, 1.31s total GPU, 1.31s total wall, 338x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Warn: GPU throttled below threshold (1300.42 MHz / 1740.00 MHz) (75% < 75%) on sample 36. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1300.26 MHz / 1740.00 MHz) (75% < 75%) on sample 72. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1261.11 MHz / 1740.00 MHz) (72% < 75%) on sample 108. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.16 MHz / 1740.00 MHz) (75% < 75%) on sample 144. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1289.93 MHz / 1740.00 MHz) (74% < 75%) on sample 181. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1259.22 MHz / 1740.00 MHz) (72% < 75%) on sample 217. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1286.01 MHz / 1740.00 MHz) (74% < 75%) on sample 253. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1271.51 MHz / 1740.00 MHz) (73% < 75%) on sample 289. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1279.50 MHz / 1740.00 MHz) (74% < 75%) on sample 325. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.55 MHz / 1740.00 MHz) (75% < 75%) on sample 362. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1261.53 MHz / 1740.00 MHz) (73% < 75%) on sample 398. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1252.46 MHz / 1740.00 MHz) (72% < 75%) on sample 434. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1249.22 MHz / 1740.00 MHz) (72% < 75%) on sample 470. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1263.87 MHz / 1740.00 MHz) (73% < 75%) on sample 506. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1266.01 MHz / 1740.00 MHz) (73% < 75%) on sample 542. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 23.804939ms GPU, 23.850137ms CPU, 13.78s total GPU, 15.01s total wall, 579x 
Pass: Batch: 24.149543ms GPU, 13.98s total GPU, 13.98s total wall, 579x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.605002ms GPU, 0.646445ms CPU, 0.20s total GPU, 0.22s total wall, 332x 
Pass: Batch: 0.598396ms GPU, 1.49s total GPU, 1.49s total wall, 2490x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.606581ms GPU, 3.648601ms CPU, 1.47s total GPU, 1.50s total wall, 408x 
Pass: Batch: 3.615124ms GPU, 1.47s total GPU, 1.48s total wall, 408x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 21.637413ms GPU, 21.681009ms CPU, 14.97s total GPU, 15.02s total wall, 692x 
Pass: Batch: 21.679275ms GPU, 15.00s total GPU, 15.00s total wall, 692x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.604815ms GPU, 0.646365ms CPU, 0.19s total GPU, 0.21s total wall, 316x 
Pass: Batch: 0.598818ms GPU, 0.51s total GPU, 0.51s total wall, 845x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.573933ms GPU, 3.615868ms CPU, 2.60s total GPU, 2.65s total wall, 728x 
Pass: Batch: 3.585150ms GPU, 2.61s total GPU, 2.61s total wall, 728x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 21.267206ms GPU, 21.310646ms CPU, 14.97s total GPU, 15.02s total wall, 704x 
Pass: Batch: 21.299693ms GPU, 14.99s total GPU, 15.00s total wall, 704x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.599515ms GPU, 0.640925ms CPU, 0.18s total GPU, 0.20s total wall, 302x 
Pass: Batch: 0.594489ms GPU, 0.50s total GPU, 0.50s total wall, 848x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.595409ms GPU, 0.636785ms CPU, 0.18s total GPU, 0.20s total wall, 306x 
Pass: Batch: 0.597848ms GPU, 0.51s total GPU, 0.51s total wall, 859x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.854048ms GPU, 0.896143ms CPU, 0.49s total GPU, 0.52s total wall, 572x 
Pass: Batch: 0.870685ms GPU, 0.52s total GPU, 0.52s total wall, 601x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.781201ms GPU, 5.824231ms CPU, 2.03s total GPU, 2.06s total wall, 352x 
Pass: Batch: 5.798068ms GPU, 2.04s total GPU, 2.04s total wall, 352x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Warn: GPU throttled below threshold (1251.16 MHz / 1740.00 MHz) (72% < 75%) on sample 23. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1299.12 MHz / 1740.00 MHz) (75% < 75%) on sample 46. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1286.65 MHz / 1740.00 MHz) (74% < 75%) on sample 70. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1283.01 MHz / 1740.00 MHz) (74% < 75%) on sample 94. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.15 MHz / 1740.00 MHz) (75% < 75%) on sample 118. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1301.09 MHz / 1740.00 MHz) (75% < 75%) on sample 142. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1283.34 MHz / 1740.00 MHz) (74% < 75%) on sample 166. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1294.53 MHz / 1740.00 MHz) (74% < 75%) on sample 190. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1304.13 MHz / 1740.00 MHz) (75% < 75%) on sample 214. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1298.15 MHz / 1740.00 MHz) (75% < 75%) on sample 238. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1284.65 MHz / 1740.00 MHz) (74% < 75%) on sample 262. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1302.61 MHz / 1740.00 MHz) (75% < 75%) on sample 285. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 36.899222ms GPU, 36.945174ms CPU, 13.87s total GPU, 15.01s total wall, 376x 
Pass: Batch: 37.196368ms GPU, 13.99s total GPU, 13.99s total wall, 376x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.823922ms GPU, 0.865625ms CPU, 0.27s total GPU, 0.29s total wall, 332x 
Pass: Batch: 0.819844ms GPU, 0.51s total GPU, 0.51s total wall, 623x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.377275ms GPU, 5.419813ms CPU, 2.81s total GPU, 2.84s total wall, 522x 
Pass: Batch: 5.388722ms GPU, 2.81s total GPU, 2.81s total wall, 522x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 33.691310ms GPU, 33.735407ms CPU, 14.99s total GPU, 15.02s total wall, 445x 
Pass: Batch: 33.703630ms GPU, 15.00s total GPU, 15.00s total wall, 445x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.821966ms GPU, 0.863731ms CPU, 0.25s total GPU, 0.27s total wall, 308x 
Pass: Batch: 0.819336ms GPU, 0.51s total GPU, 0.51s total wall, 627x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.341282ms GPU, 5.383846ms CPU, 2.79s total GPU, 2.82s total wall, 522x 
Pass: Batch: 5.343038ms GPU, 2.79s total GPU, 2.79s total wall, 522x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 33.328540ms GPU, 33.372578ms CPU, 15.00s total GPU, 15.03s total wall, 450x 
Pass: Batch: 33.344817ms GPU, 15.01s total GPU, 15.01s total wall, 450x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.823631ms GPU, 0.865745ms CPU, 0.26s total GPU, 0.28s total wall, 318x 
Pass: Batch: 0.833126ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.827610ms GPU, 0.869480ms CPU, 0.34s total GPU, 0.36s total wall, 408x 
Pass: Batch: 0.833906ms GPU, 0.52s total GPU, 0.52s total wall, 620x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.991229ms GPU, 1.033143ms CPU, 0.34s total GPU, 0.36s total wall, 338x 
Pass: Batch: 1.009146ms GPU, 0.52s total GPU, 0.52s total wall, 518x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.843892ms GPU, 6.886956ms CPU, 3.04s total GPU, 3.07s total wall, 444x 
Pass: Batch: 6.859705ms GPU, 3.05s total GPU, 3.05s total wall, 444x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Warn: GPU throttled below threshold (1287.15 MHz / 1740.00 MHz) (74% < 75%) on sample 18. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1280.33 MHz / 1740.00 MHz) (74% < 75%) on sample 37. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1292.59 MHz / 1740.00 MHz) (74% < 75%) on sample 56. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1295.37 MHz / 1740.00 MHz) (74% < 75%) on sample 74. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1275.58 MHz / 1740.00 MHz) (73% < 75%) on sample 93. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1297.29 MHz / 1740.00 MHz) (75% < 75%) on sample 112. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1278.80 MHz / 1740.00 MHz) (73% < 75%) on sample 131. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1285.78 MHz / 1740.00 MHz) (74% < 75%) on sample 191. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1285.92 MHz / 1740.00 MHz) (74% < 75%) on sample 210. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 46.399207ms GPU, 46.445934ms CPU, 14.06s total GPU, 15.03s total wall, 303x 
Pass: Batch: 45.987990ms GPU, 13.93s total GPU, 13.93s total wall, 303x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.958059ms GPU, 0.999806ms CPU, 0.31s total GPU, 0.33s total wall, 324x 
Pass: Batch: 0.959505ms GPU, 0.52s total GPU, 0.52s total wall, 542x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.440712ms GPU, 6.483392ms CPU, 3.65s total GPU, 3.68s total wall, 566x 
Pass: Batch: 6.455036ms GPU, 3.65s total GPU, 3.65s total wall, 566x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 41.382391ms GPU, 41.427204ms CPU, 14.98s total GPU, 15.00s total wall, 362x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (360 < 362)
Pass: Batch: 41.703297ms GPU, 15.01s total GPU, 15.01s total wall, 360x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.955650ms GPU, 0.997199ms CPU, 0.30s total GPU, 0.32s total wall, 318x 
Pass: Batch: 0.958789ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 6.401263ms GPU, 6.443799ms CPU, 3.16s total GPU, 3.19s total wall, 494x 
Pass: Batch: 6.413704ms GPU, 3.17s total GPU, 3.17s total wall, 494x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 40.950448ms GPU, 40.995288ms CPU, 14.99s total GPU, 15.01s total wall, 366x 
Pass: Batch: 40.870672ms GPU, 14.96s total GPU, 14.96s total wall, 366x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.959994ms GPU, 1.001458ms CPU, 0.35s total GPU, 0.37s total wall, 360x 
Pass: Batch: 0.975050ms GPU, 0.52s total GPU, 0.52s total wall, 537x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.966544ms GPU, 1.008195ms CPU, 0.34s total GPU, 0.37s total wall, 356x 
Pass: Batch: 0.976682ms GPU, 0.52s total GPU, 0.52s total wall, 532x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.703532ms GPU, 0.754223ms CPU, 0.23s total GPU, 0.25s total wall, 326x 
Pass: Batch: 0.712976ms GPU, 0.53s total GPU, 0.53s total wall, 738x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.224657ms GPU, 4.276217ms CPU, 2.36s total GPU, 2.40s total wall, 558x 
Pass: Batch: 4.241469ms GPU, 2.37s total GPU, 2.37s total wall, 558x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.393275ms GPU, 25.447265ms CPU, 14.96s total GPU, 15.00s total wall, 589x 
Pass: Batch: 25.430250ms GPU, 14.98s total GPU, 14.98s total wall, 589x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.705347ms GPU, 0.755995ms CPU, 0.22s total GPU, 0.24s total wall, 314x 
Pass: Batch: 0.712992ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.224966ms GPU, 4.276536ms CPU, 3.13s total GPU, 3.18s total wall, 740x 
Pass: Batch: 4.240167ms GPU, 3.14s total GPU, 3.14s total wall, 740x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.391373ms GPU, 25.444940ms CPU, 14.98s total GPU, 15.03s total wall, 590x 
Pass: Batch: 25.437787ms GPU, 15.01s total GPU, 15.01s total wall, 590x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.706028ms GPU, 0.757072ms CPU, 0.22s total GPU, 0.25s total wall, 316x 
Pass: Batch: 0.712824ms GPU, 0.53s total GPU, 0.53s total wall, 740x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.224588ms GPU, 4.275988ms CPU, 2.97s total GPU, 3.02s total wall, 702x 
Pass: Batch: 4.245374ms GPU, 2.98s total GPU, 2.98s total wall, 702x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 25.391794ms GPU, 25.445459ms CPU, 14.96s total GPU, 15.00s total wall, 589x 
Pass: Batch: 25.439196ms GPU, 14.98s total GPU, 14.98s total wall, 589x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.698469ms GPU, 0.748930ms CPU, 0.23s total GPU, 0.26s total wall, 334x 
Pass: Batch: 0.693060ms GPU, 0.52s total GPU, 0.52s total wall, 745x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.693729ms GPU, 0.744238ms CPU, 0.23s total GPU, 0.25s total wall, 326x 
Pass: Batch: 0.693494ms GPU, 0.52s total GPU, 0.52s total wall, 750x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.945378ms GPU, 0.996608ms CPU, 0.35s total GPU, 0.38s total wall, 372x 
Pass: Batch: 0.958354ms GPU, 0.53s total GPU, 0.53s total wall, 549x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.091722ms GPU, 6.143573ms CPU, 3.58s total GPU, 3.62s total wall, 588x 
Pass: Batch: 6.111711ms GPU, 3.59s total GPU, 3.59s total wall, 588x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 38.497664ms GPU, 38.551894ms CPU, 14.98s total GPU, 15.01s total wall, 389x 
Pass: Batch: 38.554643ms GPU, 15.00s total GPU, 15.00s total wall, 389x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.944635ms GPU, 0.995985ms CPU, 0.34s total GPU, 0.37s total wall, 364x 
Pass: Batch: 0.958974ms GPU, 0.53s total GPU, 0.53s total wall, 550x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.095628ms GPU, 6.147383ms CPU, 2.68s total GPU, 2.71s total wall, 440x 
Pass: Batch: 6.118798ms GPU, 2.69s total GPU, 2.69s total wall, 440x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 38.632387ms GPU, 38.686660ms CPU, 14.99s total GPU, 15.02s total wall, 388x 
Pass: Batch: 38.584563ms GPU, 14.97s total GPU, 14.97s total wall, 388x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.948506ms GPU, 0.999511ms CPU, 0.55s total GPU, 0.59s total wall, 578x 
Pass: Batch: 0.961641ms GPU, 0.56s total GPU, 0.56s total wall, 578x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.090620ms GPU, 6.142935ms CPU, 2.41s total GPU, 2.44s total wall, 396x 
Pass: Batch: 6.111804ms GPU, 2.42s total GPU, 2.42s total wall, 396x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Warn: GPU throttled below threshold (1304.98 MHz / 1740.00 MHz) (75% < 75%) on sample 22. Discarding previous trial and pausing for 0.050s.
Warn: GPU throttled below threshold (1296.96 MHz / 1740.00 MHz) (75% < 75%) on sample 45. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 38.497745ms GPU, 38.551977ms CPU, 14.82s total GPU, 15.04s total wall, 385x 
Pass: Batch: 38.522400ms GPU, 14.83s total GPU, 14.83s total wall, 385x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.920679ms GPU, 0.971797ms CPU, 0.29s total GPU, 0.32s total wall, 320x 
Pass: Batch: 0.925150ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.920020ms GPU, 0.971140ms CPU, 0.28s total GPU, 0.30s total wall, 302x 
Pass: Batch: 0.929895ms GPU, 0.53s total GPU, 0.53s total wall, 567x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.083224ms GPU, 1.134392ms CPU, 0.36s total GPU, 0.39s total wall, 336x 
Pass: Batch: 1.105270ms GPU, 0.53s total GPU, 0.53s total wall, 479x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.170666ms GPU, 7.222680ms CPU, 3.66s total GPU, 3.69s total wall, 510x 
Pass: Batch: 7.194373ms GPU, 3.67s total GPU, 3.67s total wall, 510x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 50.208980ms GPU, 50.264203ms CPU, 15.01s total GPU, 15.04s total wall, 299x 
Pass: Batch: 50.383803ms GPU, 15.06s total GPU, 15.07s total wall, 299x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.086267ms GPU, 1.137554ms CPU, 0.40s total GPU, 0.42s total wall, 364x 
Pass: Batch: 1.105268ms GPU, 0.53s total GPU, 0.53s total wall, 479x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.168953ms GPU, 7.221301ms CPU, 3.41s total GPU, 3.45s total wall, 476x 
Pass: Batch: 7.188732ms GPU, 3.42s total GPU, 3.42s total wall, 476x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 50.218388ms GPU, 50.273252ms CPU, 15.02s total GPU, 15.04s total wall, 299x 
Pass: Batch: 49.956151ms GPU, 14.94s total GPU, 14.94s total wall, 299x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.085691ms GPU, 1.136807ms CPU, 0.35s total GPU, 0.37s total wall, 322x 
Pass: Batch: 1.100843ms GPU, 0.52s total GPU, 0.52s total wall, 473x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.170201ms GPU, 7.222071ms CPU, 3.27s total GPU, 3.30s total wall, 456x 
Pass: Batch: 7.187764ms GPU, 3.28s total GPU, 3.28s total wall, 456x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Warn: GPU throttled below threshold (1290.84 MHz / 1740.00 MHz) (74% < 75%) on sample 42. Discarding previous trial and pausing for 0.050s.
Pass: Cold: 50.872072ms GPU, 50.927380ms CPU, 14.91s total GPU, 15.05s total wall, 293x 
Pass: Batch: 49.344814ms GPU, 14.46s total GPU, 14.46s total wall, 293x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.060602ms GPU, 1.111409ms CPU, 0.34s total GPU, 0.37s total wall, 324x 
Pass: Batch: 1.067938ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.058864ms GPU, 1.110356ms CPU, 0.38s total GPU, 0.41s total wall, 360x 
Pass: Batch: 1.077288ms GPU, 0.53s total GPU, 0.53s total wall, 489x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 3.959093ms GPU, 3.985149ms CPU, 1.20s total GPU, 1.21s total wall, 302x 
Pass: Batch: 3.947496ms GPU, 1.19s total GPU, 1.19s total wall, 302x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 29.690715ms GPU, 29.717175ms CPU, 10.75s total GPU, 10.76s total wall, 362x 
Pass: Batch: 29.686908ms GPU, 10.75s total GPU, 10.75s total wall, 362x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 237.381393ms GPU, 237.412369ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.378966ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 3.949958ms GPU, 3.975821ms CPU, 1.19s total GPU, 1.21s total wall, 302x 
Pass: Batch: 3.947656ms GPU, 1.19s total GPU, 1.19s total wall, 302x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 29.689340ms GPU, 29.715606ms CPU, 9.56s total GPU, 9.57s total wall, 322x 
Pass: Batch: 29.687202ms GPU, 9.56s total GPU, 9.56s total wall, 322x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 237.379761ms GPU, 237.410623ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.376638ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 3.949828ms GPU, 3.975652ms CPU, 1.51s total GPU, 1.53s total wall, 382x 
Pass: Batch: 3.947587ms GPU, 1.51s total GPU, 1.51s total wall, 382x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 29.688763ms GPU, 29.715097ms CPU, 9.74s total GPU, 9.75s total wall, 328x 
Pass: Batch: 29.686364ms GPU, 9.74s total GPU, 9.74s total wall, 328x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 237.378242ms GPU, 237.409279ms CPU, 15.19s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.376299ms GPU, 15.19s total GPU, 15.19s total wall, 64x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 3.949759ms GPU, 3.975590ms CPU, 1.18s total GPU, 1.20s total wall, 300x 
Pass: Batch: 3.947540ms GPU, 1.18s total GPU, 1.18s total wall, 300x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 3.949816ms GPU, 3.975236ms CPU, 1.22s total GPU, 1.24s total wall, 310x 
Pass: Batch: 3.947527ms GPU, 1.22s total GPU, 1.22s total wall, 310x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 6.215915ms GPU, 6.252202ms CPU, 2.57s total GPU, 2.60s total wall, 414x 
Pass: Batch: 6.257602ms GPU, 2.59s total GPU, 2.59s total wall, 414x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 46.774001ms GPU, 46.812103ms CPU, 15.01s total GPU, 15.03s total wall, 321x 
Pass: Batch: 47.156720ms GPU, 15.14s total GPU, 15.14s total wall, 321x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 376.118119ms GPU, 376.165651ms CPU, 15.04s total GPU, 15.05s total wall, 40x 
Pass: Batch: 376.375597ms GPU, 15.06s total GPU, 15.06s total wall, 40x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 6.348034ms GPU, 6.384411ms CPU, 5.70s total GPU, 5.75s total wall, 898x 
Pass: Batch: 6.359436ms GPU, 5.71s total GPU, 5.71s total wall, 898x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 47.335105ms GPU, 47.373447ms CPU, 14.30s total GPU, 14.31s total wall, 302x 
Pass: Batch: 47.331367ms GPU, 14.29s total GPU, 14.29s total wall, 302x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 376.948865ms GPU, 376.996528ms CPU, 15.08s total GPU, 15.08s total wall, 40x 
Pass: Batch: 377.212090ms GPU, 15.09s total GPU, 15.09s total wall, 40x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 6.356373ms GPU, 6.392783ms CPU, 4.81s total GPU, 4.85s total wall, 756x 
Pass: Batch: 6.368452ms GPU, 4.81s total GPU, 4.81s total wall, 756x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 47.340042ms GPU, 47.378455ms CPU, 14.30s total GPU, 14.31s total wall, 302x 
Pass: Batch: 47.382984ms GPU, 14.31s total GPU, 14.31s total wall, 302x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 377.028890ms GPU, 377.076416ms CPU, 15.08s total GPU, 15.08s total wall, 40x 
Pass: Batch: 377.205183ms GPU, 15.09s total GPU, 15.09s total wall, 40x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 26.179655ms GPU, 26.216452ms CPU, 10.58s total GPU, 10.60s total wall, 404x 
Pass: Batch: 26.172492ms GPU, 10.57s total GPU, 10.57s total wall, 404x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 28.617232ms GPU, 28.654172ms CPU, 10.87s total GPU, 10.90s total wall, 380x 
Pass: Batch: 28.647333ms GPU, 10.89s total GPU, 10.89s total wall, 380x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 3.296065ms GPU, 3.337135ms CPU, 1.86s total GPU, 1.89s total wall, 564x 
Pass: Batch: 3.312097ms GPU, 1.87s total GPU, 1.87s total wall, 564x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 22.714170ms GPU, 22.756977ms CPU, 12.36s total GPU, 12.39s total wall, 544x 
Pass: Batch: 22.737139ms GPU, 12.37s total GPU, 12.37s total wall, 544x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 175.696872ms GPU, 175.745543ms CPU, 15.11s total GPU, 15.12s total wall, 86x 
Pass: Batch: 175.705613ms GPU, 15.11s total GPU, 15.11s total wall, 86x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 3.295782ms GPU, 3.336775ms CPU, 1.87s total GPU, 1.90s total wall, 566x 
Pass: Batch: 3.307750ms GPU, 1.87s total GPU, 1.87s total wall, 566x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 22.718687ms GPU, 22.761406ms CPU, 12.95s total GPU, 12.98s total wall, 570x 
Pass: Batch: 22.739033ms GPU, 12.96s total GPU, 12.96s total wall, 570x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 175.585614ms GPU, 175.634334ms CPU, 15.10s total GPU, 15.11s total wall, 86x 
Pass: Batch: 175.723797ms GPU, 15.11s total GPU, 15.11s total wall, 86x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 3.298990ms GPU, 3.339994ms CPU, 2.08s total GPU, 2.12s total wall, 630x 
Pass: Batch: 3.308034ms GPU, 2.08s total GPU, 2.08s total wall, 630x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 22.712893ms GPU, 22.755578ms CPU, 11.36s total GPU, 11.39s total wall, 500x 
Pass: Batch: 22.732795ms GPU, 11.37s total GPU, 11.37s total wall, 500x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 175.524173ms GPU, 175.572893ms CPU, 15.10s total GPU, 15.10s total wall, 86x 
Pass: Batch: 175.673233ms GPU, 15.11s total GPU, 15.11s total wall, 86x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 7.147653ms GPU, 7.188395ms CPU, 3.92s total GPU, 3.95s total wall, 548x 
Pass: Batch: 7.156893ms GPU, 3.92s total GPU, 3.92s total wall, 548x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 7.770567ms GPU, 7.811504ms CPU, 3.51s total GPU, 3.54s total wall, 452x 
Pass: Batch: 7.781865ms GPU, 3.52s total GPU, 3.52s total wall, 452x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.774999ms GPU, 0.791853ms CPU, 0.67s total GPU, 0.71s total wall, 870x 
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 3.583846ms GPU, 3.600997ms CPU, 3.83s total GPU, 3.87s total wall, 1068x 
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 19.958581ms GPU, 19.976199ms CPU, 14.99s total GPU, 15.02s total wall, 751x 
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.777455ms GPU, 0.794258ms CPU, 0.68s total GPU, 0.71s total wall, 870x 
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 3.586788ms GPU, 3.604020ms CPU, 3.76s total GPU, 3.80s total wall, 1048x 
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 19.971352ms GPU, 19.989317ms CPU, 14.98s total GPU, 15.01s total wall, 750x 
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.775641ms GPU, 0.792198ms CPU, 0.73s total GPU, 0.77s total wall, 942x 
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 3.586619ms GPU, 3.603765ms CPU, 3.91s total GPU, 3.95s total wall, 1090x 
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 19.982489ms GPU, 20.000365ms CPU, 14.99s total GPU, 15.02s total wall, 750x 
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 103.352846ms GPU, 103.369344ms CPU, 15.09s total GPU, 15.09s total wall, 146x 
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 107.389052ms GPU, 107.405312ms CPU, 15.03s total GPU, 15.04s total wall, 140x 
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.804794ms GPU, 0.821901ms CPU, 0.67s total GPU, 0.70s total wall, 830x 
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.675699ms GPU, 3.693331ms CPU, 4.37s total GPU, 4.41s total wall, 1188x 
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 20.889931ms GPU, 20.907956ms CPU, 14.98s total GPU, 15.01s total wall, 717x 
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.802856ms GPU, 0.819695ms CPU, 0.70s total GPU, 0.74s total wall, 876x 
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 3.694956ms GPU, 3.713184ms CPU, 6.04s total GPU, 6.10s total wall, 1634x 
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 21.007947ms GPU, 21.027534ms CPU, 14.98s total GPU, 15.01s total wall, 713x 
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.826924ms GPU, 0.844846ms CPU, 1.14s total GPU, 1.20s total wall, 1382x 
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 3.691631ms GPU, 3.710217ms CPU, 4.17s total GPU, 4.22s total wall, 1130x 
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 20.927381ms GPU, 20.947065ms CPU, 14.98s total GPU, 15.01s total wall, 716x 
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 122.596820ms GPU, 122.617728ms CPU, 15.08s total GPU, 15.08s total wall, 123x 
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 127.009744ms GPU, 127.030379ms CPU, 15.11s total GPU, 15.12s total wall, 119x 
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.110915ms GPU, 35.140555ms CPU, 11.80s total GPU, 11.81s total wall, 336x 
Pass: Batch: 35.103203ms GPU, 11.79s total GPU, 11.79s total wall, 336x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105217ms GPU, 35.134642ms CPU, 14.25s total GPU, 14.27s total wall, 406x 
Pass: Batch: 35.103258ms GPU, 14.25s total GPU, 14.25s total wall, 406x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105724ms GPU, 35.135226ms CPU, 10.67s total GPU, 10.69s total wall, 304x 
Pass: Batch: 35.103596ms GPU, 10.67s total GPU, 10.67s total wall, 304x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105865ms GPU, 35.135303ms CPU, 14.99s total GPU, 15.01s total wall, 427x 
Pass: Batch: 35.103737ms GPU, 14.99s total GPU, 14.99s total wall, 427x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.106140ms GPU, 35.135519ms CPU, 14.89s total GPU, 14.90s total wall, 424x 
Pass: Batch: 35.103571ms GPU, 14.88s total GPU, 14.88s total wall, 424x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 35.105887ms GPU, 35.135228ms CPU, 13.34s total GPU, 13.36s total wall, 380x 
Pass: Batch: 35.103546ms GPU, 13.34s total GPU, 13.34s total wall, 380x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 140.333522ms GPU, 140.367181ms CPU, 15.02s total GPU, 15.02s total wall, 107x 
Pass: Batch: 140.330916ms GPU, 15.02s total GPU, 15.02s total wall, 107x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.953249ms GPU, 5.008166ms CPU, 5.63s total GPU, 5.71s total wall, 1136x 
Pass: Batch: 4.994884ms GPU, 5.67s total GPU, 5.67s total wall, 1136x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.995364ms GPU, 5.050209ms CPU, 2.33s total GPU, 2.36s total wall, 466x 
Pass: Batch: 5.015745ms GPU, 2.34s total GPU, 2.34s total wall, 466x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.017199ms GPU, 5.071772ms CPU, 2.60s total GPU, 2.64s total wall, 518x 
Pass: Batch: 5.031076ms GPU, 2.61s total GPU, 2.61s total wall, 518x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.936882ms GPU, 5.992239ms CPU, 3.47s total GPU, 3.51s total wall, 584x 
Pass: Batch: 5.965323ms GPU, 3.48s total GPU, 3.48s total wall, 584x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.670822ms GPU, 34.727271ms CPU, 10.82s total GPU, 10.84s total wall, 312x 
Pass: Batch: 34.657607ms GPU, 10.81s total GPU, 10.81s total wall, 312x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 34.657280ms GPU, 34.713113ms CPU, 11.64s total GPU, 11.67s total wall, 336x 
Pass: Batch: 34.656541ms GPU, 11.64s total GPU, 11.64s total wall, 336x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 23.342780ms GPU, 23.398705ms CPU, 14.96s total GPU, 15.01s total wall, 641x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (632 < 641)
Pass: Batch: 23.764785ms GPU, 15.02s total GPU, 15.02s total wall, 632x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.861990ms GPU, 3.904448ms CPU, 2.43s total GPU, 2.46s total wall, 628x 
Pass: Batch: 3.881500ms GPU, 2.44s total GPU, 2.44s total wall, 628x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.863500ms GPU, 3.906011ms CPU, 1.23s total GPU, 1.25s total wall, 318x 
Pass: Batch: 3.875953ms GPU, 1.23s total GPU, 1.23s total wall, 318x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.863555ms GPU, 3.906315ms CPU, 1.21s total GPU, 1.23s total wall, 314x 
Pass: Batch: 3.875970ms GPU, 1.22s total GPU, 1.22s total wall, 314x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.800216ms GPU, 3.842796ms CPU, 1.44s total GPU, 1.46s total wall, 378x 
Pass: Batch: 3.817998ms GPU, 1.44s total GPU, 1.44s total wall, 378x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.702664ms GPU, 3.744941ms CPU, 2.18s total GPU, 2.22s total wall, 590x 
Pass: Batch: 3.723493ms GPU, 2.20s total GPU, 2.20s total wall, 590x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.605611ms GPU, 3.647756ms CPU, 1.24s total GPU, 1.26s total wall, 344x 
Pass: Batch: 3.628467ms GPU, 1.25s total GPU, 1.25s total wall, 344x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 18.998141ms GPU, 19.041962ms CPU, 14.97s total GPU, 15.02s total wall, 788x 
Pass: Batch: 18.942475ms GPU, 14.93s total GPU, 14.93s total wall, 788x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.757274ms GPU, 5.799917ms CPU, 3.24s total GPU, 3.27s total wall, 562x 
Pass: Batch: 5.773028ms GPU, 3.24s total GPU, 3.24s total wall, 562x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.760600ms GPU, 5.803788ms CPU, 3.21s total GPU, 3.25s total wall, 558x 
Pass: Batch: 5.777755ms GPU, 3.22s total GPU, 3.22s total wall, 558x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.762295ms GPU, 5.805104ms CPU, 3.25s total GPU, 3.29s total wall, 564x 
Pass: Batch: 5.775427ms GPU, 3.26s total GPU, 3.26s total wall, 564x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.694624ms GPU, 5.736899ms CPU, 2.52s total GPU, 2.54s total wall, 442x 
Pass: Batch: 5.712884ms GPU, 2.53s total GPU, 2.53s total wall, 442x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.562233ms GPU, 5.604845ms CPU, 2.10s total GPU, 2.13s total wall, 378x 
Pass: Batch: 5.571180ms GPU, 2.11s total GPU, 2.11s total wall, 378x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.387990ms GPU, 5.430471ms CPU, 2.11s total GPU, 2.14s total wall, 392x 
Pass: Batch: 5.403421ms GPU, 2.12s total GPU, 2.12s total wall, 392x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 29.410055ms GPU, 29.454479ms CPU, 15.00s total GPU, 15.03s total wall, 510x 
Warn: Current measurement timed out (15.33s) before accumulating min_samples (509 < 510)
Pass: Batch: 30.119532ms GPU, 15.33s total GPU, 15.33s total wall, 509x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 47.398579ms GPU, 47.439623ms CPU, 15.03s total GPU, 15.04s total wall, 317x 
Pass: Batch: 47.437982ms GPU, 15.04s total GPU, 15.04s total wall, 317x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 47.575681ms GPU, 47.616717ms CPU, 14.99s total GPU, 15.01s total wall, 315x 
Pass: Batch: 47.578275ms GPU, 14.99s total GPU, 14.99s total wall, 315x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 48.004858ms GPU, 48.045716ms CPU, 15.03s total GPU, 15.04s total wall, 313x 
Pass: Batch: 48.006874ms GPU, 15.03s total GPU, 15.03s total wall, 313x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 67.697710ms GPU, 67.739182ms CPU, 15.03s total GPU, 15.04s total wall, 222x 
Pass: Batch: 67.711608ms GPU, 15.03s total GPU, 15.03s total wall, 222x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 138.280856ms GPU, 138.325265ms CPU, 15.07s total GPU, 15.08s total wall, 109x 
Pass: Batch: 138.245805ms GPU, 15.07s total GPU, 15.07s total wall, 109x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 172.199051ms GPU, 172.243714ms CPU, 15.15s total GPU, 15.16s total wall, 88x 
Pass: Batch: 172.213491ms GPU, 15.15s total GPU, 15.16s total wall, 88x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 189.696856ms GPU, 189.743555ms CPU, 15.18s total GPU, 15.18s total wall, 80x 
Pass: Batch: 189.706672ms GPU, 15.18s total GPU, 15.18s total wall, 80x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 22.740878ms GPU, 22.786210ms CPU, 14.87s total GPU, 14.91s total wall, 654x 
Pass: Batch: 22.756557ms GPU, 14.88s total GPU, 14.88s total wall, 654x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 22.833425ms GPU, 22.878491ms CPU, 11.55s total GPU, 11.59s total wall, 506x 
Pass: Batch: 22.848762ms GPU, 11.56s total GPU, 11.56s total wall, 506x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 23.047857ms GPU, 23.093325ms CPU, 13.32s total GPU, 13.36s total wall, 578x 
Pass: Batch: 23.066152ms GPU, 13.33s total GPU, 13.33s total wall, 578x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 26.106819ms GPU, 26.152166ms CPU, 14.99s total GPU, 15.02s total wall, 574x 
Pass: Batch: 26.114413ms GPU, 14.99s total GPU, 14.99s total wall, 574x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 30.052787ms GPU, 30.097969ms CPU, 15.00s total GPU, 15.03s total wall, 499x 
Pass: Batch: 30.058613ms GPU, 15.00s total GPU, 15.00s total wall, 499x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 36.538948ms GPU, 36.585033ms CPU, 14.98s total GPU, 15.01s total wall, 410x 
Pass: Batch: 36.549015ms GPU, 14.99s total GPU, 14.99s total wall, 410x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 90.921966ms GPU, 90.970980ms CPU, 15.00s total GPU, 15.01s total wall, 165x 
Pass: Batch: 90.940515ms GPU, 15.01s total GPU, 15.01s total wall, 165x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 4.455691ms GPU, 4.474554ms CPU, 6.12s total GPU, 6.18s total wall, 1374x 
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 12.210141ms GPU, 12.228974ms CPU, 14.96s total GPU, 15.00s total wall, 1225x 
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 39.887468ms GPU, 39.907063ms CPU, 15.00s total GPU, 15.01s total wall, 376x 
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 5.760301ms GPU, 5.779079ms CPU, 7.64s total GPU, 7.69s total wall, 1326x 
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 9.657401ms GPU, 9.676446ms CPU, 14.94s total GPU, 15.00s total wall, 1547x 
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 17.170564ms GPU, 17.189129ms CPU, 14.97s total GPU, 15.01s total wall, 872x 
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 12.690688ms GPU, 12.709888ms CPU, 14.96s total GPU, 15.01s total wall, 1179x 
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA A40

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise  |  GPU Time  | Noise  |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|--------|------------|--------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    380x |   4.952 ms |  0.02% |   4.924 ms |  0.01% | 436.115G |    380x |   4.922 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    302x |  35.140 ms |  0.09% |  35.110 ms |  0.09% | 489.313G |    302x |  35.104 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 275.124 ms |  0.00% | 275.086 ms |  0.00% | 499.622G |     55x | 275.084 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    318x |   4.960 ms |  0.33% |   4.931 ms |  0.33% | 435.481G |    318x |   4.922 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    182x |  35.142 ms |  0.12% |  35.113 ms |  0.12% | 489.276G |    182x |  35.104 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     55x | 275.119 ms |  0.00% | 275.082 ms |  0.00% | 499.628G |     55x | 275.084 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    354x |   4.959 ms |  0.31% |   4.931 ms |  0.31% | 435.550G |    354x |   4.922 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    198x |  35.140 ms |  0.11% |  35.111 ms |  0.11% | 489.303G |    198x |  35.104 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 275.117 ms |  0.00% | 275.081 ms |  0.00% | 499.631G |     55x | 275.083 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    360x |   4.958 ms |  0.31% |   4.931 ms |  0.31% | 435.537G |    360x |   4.922 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    360x |   4.959 ms |  0.31% |   4.931 ms |  0.31% | 435.523G |    360x |   4.922 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    328x |   5.059 ms |  0.03% |   5.022 ms |  0.02% | 427.628G |    328x |   5.017 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    398x |  35.503 ms |  0.00% |  35.465 ms |  0.00% | 484.424G |    398x |  35.458 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 276.569 ms |  0.00% | 276.523 ms |  0.00% | 497.025G |     55x | 276.516 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    356x |   5.059 ms |  0.02% |   5.022 ms |  0.02% | 427.614G |    356x |   5.018 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    314x |  35.503 ms |  0.00% |  35.465 ms |  0.00% | 484.419G |    314x |  35.458 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     55x | 276.569 ms |  0.00% | 276.523 ms |  0.00% | 497.025G |     55x | 276.517 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    394x |   5.059 ms |  0.03% |   5.022 ms |  0.02% | 427.628G |    394x |   5.017 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    423x |  35.503 ms |  0.00% |  35.465 ms |  0.00% | 484.422G |    423x |  35.458 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     55x | 276.569 ms |  0.00% | 276.522 ms |  0.00% | 497.027G |     55x | 276.515 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    430x |   5.059 ms |  0.02% |   5.022 ms |  0.02% | 427.624G |    430x |   5.017 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    326x |   5.058 ms |  0.02% |   5.022 ms |  0.02% | 427.623G |    326x |   5.017 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    306x | 837.780 us |  0.20% | 784.772 us |  0.15% |   2.736T |    657x | 790.265 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    450x |   5.006 ms |  0.42% |   4.951 ms |  0.43% |   3.470T |    450x |   4.994 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    479x |  31.345 ms |  0.88% |  31.288 ms |  0.88% |   4.393T |    477x |  31.522 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5212357 |     8.13e-16 |    1.66e+00 |   2147483648 |    396x |   4.483 ms |  0.38% |   4.430 ms |  0.38% | 484.789G |    396x |   4.421 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             6080309 |     1.43e-15 |    2.66e+00 |  17179869184 |    300x |  34.715 ms |  0.03% |  34.660 ms |  0.03% | 495.674G |    300x |  34.658 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.11e-15 |    2.67e+00 | 137438953472 |     55x | 275.567 ms |  0.00% | 275.501 ms |  0.00% | 498.869G |     55x | 275.496 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           184425183 |     8.12e-16 |    1.69e+00 |   2147483648 |    322x |   4.474 ms |  0.04% |   4.420 ms |  0.01% | 485.806G |    322x |   4.420 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             7511056 |     1.43e-15 |    2.79e+00 |  17179869184 |    334x |  34.715 ms |  0.01% |  34.659 ms |  0.00% | 495.678G |    334x |  34.659 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.11e-15 |    2.61e+00 | 137438953472 |     55x | 275.558 ms |  0.00% | 275.492 ms |  0.00% | 498.886G |     55x | 275.492 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  23 |     1.30e-16 |    1.18e+01 |   2147483648 |    436x |   4.475 ms |  0.03% |   4.421 ms |  0.01% | 485.764G |    436x |   4.420 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             2033734 |     1.50e-16 |    4.14e+00 |   2147483648 |    342x |   4.474 ms |  0.03% |   4.421 ms |  0.02% | 485.784G |    342x |   4.420 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    310x | 938.542 us |  0.23% | 876.554 us |  0.14% |   2.450T |    593x | 879.264 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    432x |   5.346 ms |  0.42% |   5.283 ms |  0.43% |   3.252T |    432x |   5.309 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    461x |  32.582 ms |  0.94% |  32.516 ms |  0.94% |   4.227T |    460x |  32.766 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                1023 |     9.40e-17 |    1.36e-01 |   2147483648 |    314x | 949.920 us |  0.58% | 888.225 us |  0.55% |   2.418T |    587x | 896.911 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                1761 |     9.38e-17 |    1.30e-01 |  17179869184 |    438x |   5.441 ms |  0.57% |   5.377 ms |  0.58% |   3.195T |    438x |   5.395 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1114405 |     9.38e-17 |    6.55e-02 | 137438953472 |    455x |  32.957 ms |  0.99% |  32.891 ms |  0.99% |   4.179T |    455x |  32.995 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              244831 |     9.39e-17 |    1.36e-01 |   2147483648 |    316x | 954.187 us |  0.95% | 892.824 us |  0.99% |   2.405T |    584x | 901.856 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                7555 |     9.37e-17 |    1.27e-01 |  17179869184 |    532x |   5.474 ms |  0.49% |   5.410 ms |  0.50% |   3.176T |    532x |   5.427 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |               37345 |     9.37e-17 |    6.61e-02 | 137438953472 |    453x |  33.093 ms |  0.94% |  33.027 ms |  0.94% |   4.161T |    453x |  33.085 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  23 |     1.30e-16 |    1.18e+01 |   2147483648 |    362x |   4.583 ms |  0.42% |   4.521 ms |  0.42% | 474.981G |    362x |   4.512 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             2033734 |     1.50e-16 |    4.14e+00 |   2147483648 |    354x |   4.576 ms |  0.03% |   4.513 ms |  0.02% | 475.801G |    354x |   4.512 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    446x | 642.722 us |  0.37% | 601.233 us |  0.33% |   3.572T |    846x | 612.367 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    338x |   3.903 ms |  0.65% |   3.861 ms |  0.66% |   4.450T |    338x |   3.876 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    579x |  23.850 ms |  1.99% |  23.805 ms |  2.01% |   5.774T |    579x |  24.150 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9235352923149792215 |     9.94e-01 |    9.15e+14 |   2147483648 |    332x | 646.445 us |  0.33% | 605.002 us |  0.31% |   3.550T |   2490x | 598.396 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9242092863729014487 |     9.92e-01 |    6.78e+14 |  17179869184 |    408x |   3.649 ms |  0.40% |   3.607 ms |  0.40% |   4.763T |    408x |   3.615 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9249198475532416415 |     9.91e-01 |    4.98e+14 | 137438953472 |    692x |  21.681 ms |  0.74% |  21.637 ms |  0.75% |   6.352T |    692x |  21.679 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9245970485898545071 |     1.00e+00 |    9.25e+14 |   2147483648 |    316x | 646.365 us |  0.53% | 604.815 us |  0.51% |   3.551T |    845x | 598.818 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9250259193034211573 |     1.00e+00 |    6.82e+14 |  17179869184 |    728x |   3.616 ms |  0.38% |   3.574 ms |  0.38% |   4.807T |    728x |   3.585 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9254943493541249018 |     1.00e+00 |    4.99e+14 | 137438953472 |    704x |  21.311 ms |  0.69% |  21.267 ms |  0.69% |   6.462T |    704x |  21.300 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 4670591805976312309 |     5.97e-16 |    4.50e+15 |   2147483648 |    302x | 640.925 us |  0.26% | 599.515 us |  0.21% |   3.582T |    848x | 594.489 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9336356184969730189 |     1.19e-15 |    8.71e+14 |   2147483648 |    306x | 636.785 us |  0.30% | 595.409 us |  0.21% |   3.607T |    859x | 597.848 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    572x | 896.143 us |  0.95% | 854.048 us |  1.00% |   2.514T |    601x | 870.685 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    352x |   5.824 ms |  0.70% |   5.781 ms |  0.70% |   2.972T |    352x |   5.798 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    376x |  36.945 ms |  2.53% |  36.899 ms |  2.54% |   3.725T |    376x |  37.196 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9150797933144386324 |     5.07e-04 |    5.89e+11 |   2147483648 |    332x | 865.625 us |  0.67% | 823.922 us |  0.67% |   2.606T |    623x | 819.844 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9159151901915098489 |     4.86e-04 |    4.65e+11 |  17179869184 |    522x |   5.420 ms |  0.50% |   5.377 ms |  0.51% |   3.195T |    522x |   5.389 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9162780337528738594 |     4.92e-04 |    3.45e+11 | 137438953472 |    445x |  33.735 ms |  0.58% |  33.691 ms |  0.58% |   4.079T |    445x |  33.704 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9192135281175610957 |     4.32e-03 |    1.16e+13 |   2147483648 |    308x | 863.731 us |  0.41% | 821.966 us |  0.41% |   2.613T |    627x | 819.336 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9198476247518247123 |     4.76e-03 |    9.01e+12 |  17179869184 |    522x |   5.384 ms |  0.51% |   5.341 ms |  0.51% |   3.216T |    522x |   5.343 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9204539240587868441 |     5.62e-03 |    6.22e+12 | 137438953472 |    450x |  33.373 ms |  0.54% |  33.329 ms |  0.54% |   4.124T |    450x |  33.345 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |       5119746296291 |     9.23e-17 |    4.33e+12 |   2147483648 |    318x | 865.745 us |  0.32% | 823.631 us |  0.27% |   2.607T |    627x | 833.126 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9175385416707686023 |     9.15e-17 |    5.05e+12 |   2147483648 |    408x | 869.480 us |  0.36% | 827.610 us |  0.37% |   2.595T |    620x | 833.906 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    338x |   1.033 ms |  1.02% | 991.229 us |  1.06% |   2.166T |    518x |   1.009 ms |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    444x |   6.887 ms |  0.93% |   6.844 ms |  0.94% |   2.510T |    444x |   6.860 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    303x |  46.446 ms | 13.00% |  46.399 ms | 13.02% |   2.962T |    303x |  45.988 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |    8145168867099390 |     2.43e-06 |    2.91e+09 |   2147483648 |    324x | 999.806 us |  1.30% | 958.059 us |  1.33% |   2.241T |    542x | 959.505 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9053868338561628364 |     2.32e-06 |    2.32e+09 |  17179869184 |    566x |   6.483 ms |  0.85% |   6.441 ms |  0.86% |   2.667T |    566x |   6.455 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9088082522102842549 |     2.35e-06 |    1.60e+09 | 137438953472 |    362x |  41.427 ms |  5.34% |  41.382 ms |  5.35% |   3.321T |    360x |  41.703 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9107669666095369933 |     2.27e-05 |    5.79e+10 |   2147483648 |    318x | 997.199 us |  0.62% | 955.650 us |  0.59% |   2.247T |    545x | 958.789 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9119883997669450902 |     2.51e-05 |    4.78e+10 |  17179869184 |    494x |   6.444 ms |  0.48% |   6.401 ms |  0.49% |   2.684T |    494x |   6.414 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9130991244812550455 |     2.99e-05 |    3.64e+10 | 137438953472 |    366x |  40.995 ms |  4.70% |  40.950 ms |  4.71% |   3.356T |    366x |  40.871 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |         31875524035 |     9.23e-17 |    1.89e+10 |   2147483648 |    360x |   1.001 ms |  0.32% | 959.994 us |  0.34% |   2.237T |    537x | 975.050 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |    1542156532184018 |     9.15e-17 |    2.72e+10 |   2147483648 |    356x |   1.008 ms |  0.54% | 966.544 us |  0.56% |   2.222T |    532x | 976.682 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    326x | 754.223 us |  0.33% | 703.532 us |  0.30% |   3.052T |    738x | 712.976 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    558x |   4.276 ms |  0.63% |   4.225 ms |  0.64% |   4.067T |    558x |   4.241 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    589x |  25.447 ms |  1.02% |  25.393 ms |  1.02% |   5.412T |    589x |  25.430 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             1227579 |     1.59e-16 |    1.92e-01 |   2147483648 |    314x | 755.995 us |  0.55% | 705.347 us |  0.49% |   3.045T |    736x | 712.992 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             1317433 |     1.59e-16 |    1.31e-01 |  17179869184 |    740x |   4.277 ms |  0.59% |   4.225 ms |  0.60% |   4.066T |    740x |   4.240 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |           338848549 |     1.59e-16 |    1.25e-01 | 137438953472 |    590x |  25.445 ms |  1.03% |  25.391 ms |  1.03% |   5.413T |    590x |  25.438 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            48863967 |     1.59e-16 |    1.37e-01 |   2147483648 |    316x | 757.072 us |  0.71% | 706.028 us |  0.71% |   3.042T |    740x | 712.824 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |             2772758 |     1.59e-16 |    1.31e-01 |  17179869184 |    702x |   4.276 ms |  0.54% |   4.225 ms |  0.55% |   4.067T |    702x |   4.245 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |            11769132 |     1.59e-16 |    1.26e-01 | 137438953472 |    589x |  25.445 ms |  0.97% |  25.392 ms |  0.97% |   5.413T |    589x |  25.439 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 4670591805976312309 |     5.97e-16 |    4.50e+15 |   2147483648 |    334x | 748.930 us |  0.60% | 698.469 us |  0.58% |   3.075T |    745x | 693.060 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9332609867851462695 |     1.48e-15 |    8.69e+14 |   2147483648 |    326x | 744.238 us |  0.23% | 693.729 us |  0.18% |   3.096T |    750x | 693.494 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    372x | 996.608 us |  0.81% | 945.378 us |  0.88% |   2.272T |    549x | 958.354 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    588x |   6.144 ms |  0.71% |   6.092 ms |  0.72% |   2.820T |    588x |   6.112 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    389x |  38.552 ms |  2.14% |  38.498 ms |  2.14% |   3.570T |    389x |  38.555 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   4 |     9.40e-17 |    1.36e-01 |   2147483648 |    364x | 995.985 us |  0.40% | 944.635 us |  0.40% |   2.273T |    550x | 958.974 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   9 |     9.38e-17 |    1.30e-01 |  17179869184 |    440x |   6.147 ms |  0.81% |   6.096 ms |  0.81% |   2.818T |    440x |   6.119 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                3485 |     9.38e-17 |    6.55e-02 | 137438953472 |    388x |  38.687 ms |  3.81% |  38.632 ms |  3.82% |   3.558T |    388x |  38.585 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                1551 |     9.39e-17 |    1.36e-01 |   2147483648 |    578x | 999.511 us |  0.57% | 948.506 us |  0.56% |   2.264T |    578x | 961.641 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  16 |     9.37e-17 |    1.27e-01 |  17179869184 |    396x |   6.143 ms |  0.76% |   6.091 ms |  0.77% |   2.821T |    396x |   6.112 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                  73 |     9.37e-17 |    6.61e-02 | 137438953472 |    385x |  38.552 ms |  3.74% |  38.498 ms |  3.75% |   3.570T |    385x |  38.522 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |       5119746296291 |     9.23e-17 |    4.33e+12 |   2147483648 |    320x | 971.797 us |  0.43% | 920.679 us |  0.40% |   2.333T |    566x | 925.150 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9179523262238978462 |     9.10e-17 |    5.89e+12 |   2147483648 |    302x | 971.140 us |  0.22% | 920.020 us |  0.16% |   2.334T |    567x | 929.895 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    336x |   1.134 ms |  0.68% |   1.083 ms |  0.72% |   1.982T |    479x |   1.105 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    510x |   7.223 ms |  0.69% |   7.171 ms |  0.69% |   2.396T |    510x |   7.194 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    299x |  50.264 ms | 17.36% |  50.209 ms | 17.38% |   2.737T |    299x |  50.384 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.40e-17 |    1.36e-01 |   2147483648 |    364x |   1.138 ms |  0.45% |   1.086 ms |  0.42% |   1.977T |    479x |   1.105 ms |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.38e-17 |    1.30e-01 |  17179869184 |    476x |   7.221 ms |  0.72% |   7.169 ms |  0.72% |   2.396T |    476x |   7.189 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                  13 |     9.38e-17 |    6.55e-02 | 137438953472 |    299x |  50.273 ms | 18.32% |  50.218 ms | 18.34% |   2.737T |    299x |  49.956 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.39e-17 |    1.36e-01 |   2147483648 |    322x |   1.137 ms |  0.47% |   1.086 ms |  0.46% |   1.978T |    473x |   1.101 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    1.27e-01 |  17179869184 |    456x |   7.222 ms |  0.74% |   7.170 ms |  0.75% |   2.396T |    456x |   7.188 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   2 |     9.37e-17 |    6.61e-02 | 137438953472 |    293x |  50.927 ms | 19.66% |  50.872 ms | 19.68% |   2.702T |    293x |  49.345 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |         31875524035 |     9.23e-17 |    1.89e+10 |   2147483648 |    324x |   1.111 ms |  0.38% |   1.061 ms |  0.37% |   2.025T |    490x |   1.068 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |    1579539927528402 |     9.10e-17 |    3.23e+10 |   2147483648 |    360x |   1.110 ms |  0.35% |   1.059 ms |  0.31% |   2.028T |    489x |   1.077 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   3.985 ms |  0.44% |   3.959 ms |  0.44% | 542.418G |    302x |   3.947 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    362x |  29.717 ms |  0.03% |  29.691 ms |  0.03% | 578.628G |    362x |  29.687 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     64x | 237.412 ms |  0.00% | 237.381 ms |  0.00% | 578.979G |     64x | 237.379 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.673G |    302x |   3.948 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    322x |  29.716 ms |  0.00% |  29.689 ms |  0.00% | 578.654G |    322x |  29.687 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     64x | 237.411 ms |  0.00% | 237.380 ms |  0.00% | 578.983G |     64x | 237.377 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    382x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.690G |    382x |   3.948 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    328x |  29.715 ms |  0.00% |  29.689 ms |  0.00% | 578.666G |    328x |  29.686 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     64x | 237.409 ms |  0.00% | 237.378 ms |  0.00% | 578.987G |     64x | 237.376 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    300x |   3.976 ms |  0.02% |   3.950 ms |  0.01% | 543.700G |    300x |   3.948 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    310x |   3.975 ms |  0.02% |   3.950 ms |  0.01% | 543.692G |    310x |   3.948 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    414x |   6.252 ms |  0.65% |   6.216 ms |  0.66% | 345.482G |    414x |   6.258 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    321x |  46.812 ms |  0.42% |  46.774 ms |  0.42% | 367.295G |    321x |  47.157 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     40x | 376.166 ms |  0.31% | 376.118 ms |  0.31% | 365.414G |     40x | 376.376 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    898x |   6.384 ms |  0.52% |   6.348 ms |  0.53% | 338.291G |    898x |   6.359 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    302x |  47.373 ms |  0.23% |  47.335 ms |  0.23% | 362.941G |    302x |  47.331 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     40x | 376.997 ms |  0.26% | 376.949 ms |  0.26% | 364.609G |     40x | 377.212 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    756x |   6.393 ms |  0.63% |   6.356 ms |  0.63% | 337.847G |    756x |   6.368 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    302x |  47.378 ms |  0.20% |  47.340 ms |  0.20% | 362.904G |    302x |  47.383 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     40x | 377.076 ms |  0.29% | 377.029 ms |  0.29% | 364.532G |     40x | 377.205 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    404x |  26.216 ms |  0.04% |  26.180 ms |  0.04% |  82.029G |    404x |  26.172 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    380x |  28.654 ms |  0.47% |  28.617 ms |  0.47% |  75.042G |    380x |  28.647 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    564x |   3.337 ms |  1.35% |   3.296 ms |  1.37% | 651.529G |    564x |   3.312 ms |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    544x |  22.757 ms |  0.84% |  22.714 ms |  0.85% | 756.350G |    544x |  22.737 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     86x | 175.746 ms |  0.54% | 175.697 ms |  0.54% | 782.250G |     86x | 175.706 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    566x |   3.337 ms |  1.22% |   3.296 ms |  1.24% | 651.585G |    566x |   3.308 ms |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    570x |  22.761 ms |  0.87% |  22.719 ms |  0.87% | 756.200G |    570x |  22.739 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     86x | 175.634 ms |  0.61% | 175.586 ms |  0.61% | 782.746G |     86x | 175.724 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    630x |   3.340 ms |  1.62% |   3.299 ms |  1.64% | 650.952G |    630x |   3.308 ms |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    500x |  22.756 ms |  0.81% |  22.713 ms |  0.81% | 756.393G |    500x |  22.733 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     86x | 175.573 ms |  0.51% | 175.524 ms |  0.52% | 783.020G |     86x | 175.673 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    548x |   7.188 ms |  0.56% |   7.148 ms |  0.56% | 300.446G |    548x |   7.157 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    452x |   7.812 ms |  0.27% |   7.771 ms |  0.27% | 276.361G |    452x |   7.782 ms |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    870x | 791.853 us |  0.63% | 774.999 us |  0.63% |   2.771T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1068x |   3.601 ms |  0.31% |   3.584 ms |  0.31% |   4.794T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    751x |  19.976 ms |  0.40% |  19.959 ms |  0.40% |   6.886T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    870x | 794.258 us |  0.62% | 777.455 us |  0.62% |   2.762T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1048x |   3.604 ms |  0.32% |   3.587 ms |  0.32% |   4.790T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    750x |  19.989 ms |  0.57% |  19.971 ms |  0.57% |   6.882T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    942x | 792.198 us |  0.57% | 775.641 us |  0.58% |   2.769T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1090x |   3.604 ms |  0.41% |   3.587 ms |  0.41% |   4.790T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    750x |  20.000 ms |  0.62% |  19.982 ms |  0.62% |   6.878T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    146x | 103.369 ms |  0.36% | 103.353 ms |  0.36% |  20.778G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    140x | 107.405 ms |  0.16% | 107.389 ms |  0.16% |  19.997G |         |            |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    830x | 821.901 us |  0.62% | 804.794 us |  0.61% |   2.668T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1188x |   3.693 ms |  0.47% |   3.676 ms |  0.47% |   4.674T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    717x |  20.908 ms |  1.40% |  20.890 ms |  1.40% |   6.579T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    876x | 819.695 us |  0.62% | 802.856 us |  0.62% |   2.675T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1634x |   3.713 ms |  0.73% |   3.695 ms |  0.72% |   4.650T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    713x |  21.028 ms |  1.52% |  21.008 ms |  1.52% |   6.542T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1382x | 844.846 us |  1.89% | 826.924 us |  1.93% |   2.597T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1130x |   3.710 ms |  0.59% |   3.692 ms |  0.59% |   4.654T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    716x |  20.947 ms |  1.44% |  20.927 ms |  1.44% |   6.567T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    123x | 122.618 ms |  0.17% | 122.597 ms |  0.17% |  17.517G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    119x | 127.030 ms |  0.17% | 127.010 ms |  0.17% |  16.908G |         |            |

## bench_dgemm_sweep

### [0] NVIDIA A40

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise  |  GPU Time  | Noise  |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|--------|------------|--------|----------|---------|------------|
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    336x |  35.141 ms |  0.10% |  35.111 ms |  0.10% | 489.303G |    336x |  35.103 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    406x |  35.135 ms |  0.00% |  35.105 ms |  0.00% | 489.382G |    406x |  35.103 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    304x |  35.135 ms |  0.00% |  35.106 ms |  0.00% | 489.375G |    304x |  35.104 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    427x |  35.135 ms |  0.00% |  35.106 ms |  0.00% | 489.373G |    427x |  35.104 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    424x |  35.136 ms |  0.00% |  35.106 ms |  0.00% | 489.369G |    424x |  35.104 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    380x |  35.135 ms |  0.00% |  35.106 ms |  0.00% | 489.373G |    380x |  35.104 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    107x | 140.367 ms |  0.00% | 140.334 ms |  0.00% | 489.687G |    107x | 140.331 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |   1136x |   5.008 ms |  0.65% |   4.953 ms |  0.65% |   3.468T |   1136x |   4.995 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    466x |   5.050 ms |  0.61% |   4.995 ms |  0.62% |   3.439T |    466x |   5.016 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    518x |   5.072 ms |  0.79% |   5.017 ms |  0.80% |   3.424T |    518x |   5.031 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    584x |   5.992 ms |  0.78% |   5.937 ms |  0.78% |   2.894T |    584x |   5.965 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    312x |  34.727 ms |  0.12% |  34.671 ms |  0.12% | 495.514G |    312x |  34.658 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    336x |  34.713 ms |  0.01% |  34.657 ms |  0.00% | 495.707G |    336x |  34.657 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    641x |  23.399 ms | 22.06% |  23.343 ms | 22.11% |   2.944T |    632x |  23.765 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    628x |   3.904 ms |  0.75% |   3.862 ms |  0.76% |   4.448T |    628x |   3.881 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    318x |   3.906 ms |  0.65% |   3.864 ms |  0.66% |   4.447T |    318x |   3.876 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    314x |   3.906 ms |  0.65% |   3.864 ms |  0.66% |   4.447T |    314x |   3.876 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    378x |   3.843 ms |  0.62% |   3.800 ms |  0.62% |   4.521T |    378x |   3.818 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    590x |   3.745 ms |  0.52% |   3.703 ms |  0.53% |   4.640T |    590x |   3.723 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    344x |   3.648 ms |  0.42% |   3.606 ms |  0.43% |   4.765T |    344x |   3.628 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    788x |  19.042 ms | 18.92% |  18.998 ms | 18.97% |   3.617T |    788x |  18.942 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    562x |   5.800 ms |  0.78% |   5.757 ms |  0.78% |   2.984T |    562x |   5.773 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    558x |   5.804 ms |  0.76% |   5.761 ms |  0.77% |   2.982T |    558x |   5.778 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    564x |   5.805 ms |  0.80% |   5.762 ms |  0.80% |   2.981T |    564x |   5.775 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    442x |   5.737 ms |  0.64% |   5.695 ms |  0.64% |   3.017T |    442x |   5.713 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    378x |   5.605 ms |  0.52% |   5.562 ms |  0.52% |   3.089T |    378x |   5.571 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    392x |   5.430 ms |  0.45% |   5.388 ms |  0.46% |   3.189T |    392x |   5.403 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    510x |  29.454 ms | 23.59% |  29.410 ms | 23.63% |   2.337T |    509x |  30.120 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    317x |  47.440 ms |  0.39% |  47.399 ms |  0.39% | 362.455G |    317x |  47.438 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    315x |  47.617 ms |  0.35% |  47.576 ms |  0.35% | 361.106G |    315x |  47.578 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    313x |  48.046 ms |  0.31% |  48.005 ms |  0.31% | 357.878G |    313x |  48.007 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    222x |  67.739 ms |  0.52% |  67.698 ms |  0.52% | 253.773G |    222x |  67.712 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    109x | 138.325 ms |  0.26% | 138.281 ms |  0.26% | 124.239G |    109x | 138.246 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |     88x | 172.244 ms |  0.31% | 172.199 ms |  0.31% |  99.768G |     88x | 172.213 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |     80x | 189.744 ms |  0.27% | 189.697 ms |  0.27% | 362.259G |     80x | 189.707 ms |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    654x |  22.786 ms |  0.73% |  22.741 ms |  0.73% | 755.462G |    654x |  22.757 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    506x |  22.878 ms |  0.76% |  22.833 ms |  0.76% | 752.400G |    506x |  22.849 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    578x |  23.093 ms |  0.64% |  23.048 ms |  0.64% | 745.400G |    578x |  23.066 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    574x |  26.152 ms |  0.49% |  26.107 ms |  0.49% | 658.061G |    574x |  26.114 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    499x |  30.098 ms |  0.34% |  30.053 ms |  0.34% | 571.656G |    499x |  30.059 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    410x |  36.585 ms |  0.45% |  36.539 ms |  0.45% | 470.180G |    410x |  36.549 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    165x |  90.971 ms |  0.51% |  90.922 ms |  0.51% | 755.807G |    165x |  90.941 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1374x |   4.475 ms |  0.73% |   4.456 ms |  0.73% |   3.856T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1225x |  12.229 ms |  0.69% |  12.210 ms |  0.70% |   1.407T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |    376x |  39.907 ms |  0.40% |  39.887 ms |  0.40% | 430.708G |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1326x |   5.779 ms |  0.48% |   5.760 ms |  0.48% |   2.982T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1547x |   9.676 ms |  0.56% |   9.657 ms |  0.56% |   1.779T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |    872x |  17.189 ms |  0.37% |  17.171 ms |  0.37% |   1.001T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1179x |  12.710 ms |  0.53% |  12.691 ms |  0.54% |   5.415T |         |            |
