# Devices

## [0] `NVIDIA GeForce RTX 5070 Ti`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 70
* SM Default Clock Rate: 2452 MHz
* Global Memory: 15592 MiB Free / 15901 MiB Total
* Global Memory Bus Peak: 896 GB/sec (256-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 49152 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/36] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 4.010111ms GPU, 4.042096ms CPU, 1.72s total GPU, 1.76s total wall, 428x 
Pass: Batch: 4.006766ms GPU, 1.71s total GPU, 1.72s total wall, 428x
Run:  [2/36] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 30.048944ms GPU, 30.111921ms CPU, 14.00s total GPU, 14.07s total wall, 466x 
Pass: Batch: 30.046517ms GPU, 14.00s total GPU, 14.00s total wall, 466x
Run:  [3/36] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 236.141663ms GPU, 236.221377ms CPU, 15.11s total GPU, 15.12s total wall, 64x 
Pass: Batch: 236.196686ms GPU, 15.12s total GPU, 15.12s total wall, 64x
Run:  [4/36] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 4.012893ms GPU, 4.038156ms CPU, 2.09s total GPU, 2.14s total wall, 522x 
Pass: Batch: 4.010382ms GPU, 2.09s total GPU, 2.09s total wall, 522x
Run:  [5/36] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 30.073374ms GPU, 30.143969ms CPU, 12.39s total GPU, 12.45s total wall, 412x 
Pass: Batch: 30.068422ms GPU, 12.39s total GPU, 12.39s total wall, 412x
Run:  [6/36] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 236.240065ms GPU, 236.309659ms CPU, 15.12s total GPU, 15.13s total wall, 64x 
Pass: Batch: 236.155410ms GPU, 15.11s total GPU, 15.11s total wall, 64x
Run:  [7/36] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.833063ms GPU, 0.905789ms CPU, 0.28s total GPU, 0.32s total wall, 338x 
Pass: Batch: 0.825789ms GPU, 0.51s total GPU, 0.51s total wall, 621x
Run:  [8/36] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 3.495823ms GPU, 3.580126ms CPU, 1.27s total GPU, 1.32s total wall, 362x 
Pass: Batch: 3.493492ms GPU, 1.26s total GPU, 1.27s total wall, 362x
Run:  [9/36] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 17.353445ms GPU, 17.449304ms CPU, 6.73s total GPU, 6.80s total wall, 388x 
Pass: Batch: 17.346917ms GPU, 6.73s total GPU, 6.73s total wall, 388x
Run:  [10/36] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 4.155808ms GPU, 4.280171ms CPU, 1.37s total GPU, 1.43s total wall, 330x 
Pass: Batch: 4.124182ms GPU, 1.36s total GPU, 1.36s total wall, 330x
Run:  [11/36] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 29.841822ms GPU, 29.951259ms CPU, 10.33s total GPU, 10.38s total wall, 346x 
Pass: Batch: 29.808985ms GPU, 10.31s total GPU, 10.31s total wall, 346x
Run:  [12/36] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 236.694416ms GPU, 236.898964ms CPU, 15.15s total GPU, 15.17s total wall, 64x 
Pass: Batch: 236.641729ms GPU, 15.15s total GPU, 15.15s total wall, 64x
Run:  [13/36] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.377748ms GPU, 0.412623ms CPU, 0.13s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.369995ms GPU, 0.51s total GPU, 0.51s total wall, 1369x
Run:  [14/36] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.871609ms GPU, 1.908234ms CPU, 0.64s total GPU, 0.67s total wall, 340x 
Pass: Batch: 1.868574ms GPU, 0.64s total GPU, 0.64s total wall, 340x
Run:  [15/36] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 10.631742ms GPU, 10.687727ms CPU, 4.53s total GPU, 4.58s total wall, 426x 
Pass: Batch: 10.622847ms GPU, 4.53s total GPU, 4.53s total wall, 426x
Run:  [16/36] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.376428ms GPU, 0.420386ms CPU, 0.13s total GPU, 0.17s total wall, 358x 
Pass: Batch: 0.367946ms GPU, 0.51s total GPU, 0.51s total wall, 1389x
Run:  [17/36] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.868799ms GPU, 1.912751ms CPU, 0.69s total GPU, 0.73s total wall, 370x 
Pass: Batch: 1.866276ms GPU, 0.69s total GPU, 0.69s total wall, 370x
Run:  [18/36] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 10.628033ms GPU, 10.690243ms CPU, 3.42s total GPU, 3.47s total wall, 322x 
Pass: Batch: 10.617956ms GPU, 3.42s total GPU, 3.42s total wall, 322x
Run:  [19/36] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 3.333205ms GPU, 3.354969ms CPU, 1.18s total GPU, 1.21s total wall, 354x 
Pass: Batch: 3.326476ms GPU, 1.18s total GPU, 1.18s total wall, 354x
Run:  [20/36] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 26.052444ms GPU, 26.089565ms CPU, 11.93s total GPU, 11.98s total wall, 458x 
Pass: Batch: 26.039719ms GPU, 11.93s total GPU, 11.93s total wall, 458x
Run:  [21/36] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 207.215700ms GPU, 207.266052ms CPU, 15.13s total GPU, 15.14s total wall, 73x 
Pass: Batch: 207.216741ms GPU, 15.13s total GPU, 15.13s total wall, 73x
Run:  [22/36] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 3.336012ms GPU, 3.365880ms CPU, 1.27s total GPU, 1.30s total wall, 380x 
Pass: Batch: 3.326747ms GPU, 1.26s total GPU, 1.26s total wall, 380x
Run:  [23/36] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 26.052701ms GPU, 26.088376ms CPU, 13.65s total GPU, 13.71s total wall, 524x 
Pass: Batch: 26.043224ms GPU, 13.65s total GPU, 13.65s total wall, 524x
Run:  [24/36] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 207.227147ms GPU, 207.281687ms CPU, 15.13s total GPU, 15.14s total wall, 73x 
Pass: Batch: 207.214296ms GPU, 15.13s total GPU, 15.13s total wall, 73x
Run:  [25/36] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 4.596018ms GPU, 4.641699ms CPU, 1.54s total GPU, 1.57s total wall, 334x 
Pass: Batch: 4.590230ms GPU, 1.53s total GPU, 1.53s total wall, 334x
Run:  [26/36] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 34.837191ms GPU, 34.903994ms CPU, 12.54s total GPU, 12.60s total wall, 360x 
Pass: Batch: 34.862557ms GPU, 12.55s total GPU, 12.55s total wall, 360x
Run:  [27/36] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 278.277745ms GPU, 278.338392ms CPU, 15.03s total GPU, 15.03s total wall, 54x 
Pass: Batch: 278.255729ms GPU, 15.03s total GPU, 15.03s total wall, 54x
Run:  [28/36] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 4.595691ms GPU, 4.617034ms CPU, 1.54s total GPU, 1.57s total wall, 336x 
Pass: Batch: 4.589925ms GPU, 1.54s total GPU, 1.54s total wall, 336x
Run:  [29/36] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 34.835456ms GPU, 34.893940ms CPU, 11.43s total GPU, 11.47s total wall, 328x 
Pass: Batch: 34.859476ms GPU, 11.43s total GPU, 11.43s total wall, 328x
Run:  [30/36] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 278.312636ms GPU, 278.366933ms CPU, 15.03s total GPU, 15.04s total wall, 54x 
Pass: Batch: 278.269822ms GPU, 15.03s total GPU, 15.03s total wall, 54x
Run:  [31/36] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 2.368519ms GPU, 2.396950ms CPU, 0.90s total GPU, 0.93s total wall, 378x 
Pass: Batch: 2.346480ms GPU, 0.89s total GPU, 0.89s total wall, 378x
Run:  [32/36] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 17.507315ms GPU, 17.540528ms CPU, 8.16s total GPU, 8.20s total wall, 466x 
Pass: Batch: 17.485910ms GPU, 8.15s total GPU, 8.15s total wall, 466x
Run:  [33/36] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 134.576612ms GPU, 134.635397ms CPU, 15.07s total GPU, 15.09s total wall, 112x 
Pass: Batch: 134.581893ms GPU, 15.07s total GPU, 15.07s total wall, 112x
Run:  [34/36] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 2.368723ms GPU, 2.395060ms CPU, 1.12s total GPU, 1.16s total wall, 472x 
Pass: Batch: 2.345047ms GPU, 1.11s total GPU, 1.11s total wall, 472x
Run:  [35/36] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 17.506577ms GPU, 17.569437ms CPU, 7.49s total GPU, 7.55s total wall, 428x 
Pass: Batch: 17.484092ms GPU, 7.48s total GPU, 7.48s total wall, 428x
Run:  [36/36] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 134.586414ms GPU, 134.664727ms CPU, 15.07s total GPU, 15.09s total wall, 112x 
Pass: Batch: 134.604230ms GPU, 15.08s total GPU, 15.08s total wall, 112x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5070 Ti

|  N   |   Dist    |         Method          | BitExact |       MaxULP        | FrobRelErr |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|----------|---------------------|------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 |   2147483648 |    428x |   4.042 ms | 0.94% |   4.010 ms | 0.04% | 535.517G |    428x |   4.007 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    466x |  30.112 ms | 0.06% |  30.049 ms | 0.04% | 571.730G |    466x |  30.047 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 | 137438953472 |     64x | 236.221 ms | 0.02% | 236.142 ms | 0.02% | 582.019G |     64x | 236.197 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 |   2147483648 |    522x |   4.038 ms | 0.20% |   4.013 ms | 0.05% | 535.146G |    522x |   4.010 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    412x |  30.144 ms | 0.08% |  30.073 ms | 0.03% | 571.265G |    412x |  30.068 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 | 137438953472 |     64x | 236.310 ms | 0.04% | 236.240 ms | 0.04% | 581.777G |     64x | 236.155 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |       no |           125136847 |   1.07e-15 |   2147483648 |    338x | 905.789 us | 2.91% | 833.063 us | 0.18% |   2.578T |    621x | 825.789 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |       no |             7101512 |   1.51e-15 |  17179869184 |    362x |   3.580 ms | 1.00% |   3.496 ms | 0.08% |   4.914T |    362x |   3.493 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |       no |            95100722 |   2.14e-15 | 137438953472 |    388x |  17.449 ms | 0.22% |  17.353 ms | 0.06% |   7.920T |    388x |  17.347 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |      yes |                   0 |   0.00e+00 |   2147483648 |    330x |   4.280 ms | 3.55% |   4.156 ms | 0.06% | 516.743G |    330x |   4.124 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |       no |             1815604 |   6.62e-16 |  17179869184 |    346x |  29.951 ms | 0.09% |  29.842 ms | 0.04% | 575.698G |    346x |  29.809 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |       no |             3842700 |   4.70e-16 | 137438953472 |     64x | 236.899 ms | 0.03% | 236.694 ms | 0.02% | 580.660G |     64x | 236.642 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |       no |           125136847 |   1.07e-15 |   2147483648 |    332x | 412.623 us | 0.79% | 377.748 us | 0.29% |   5.685T |   1369x | 369.995 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |       no |             7101512 |   1.51e-15 |  17179869184 |    340x |   1.908 ms | 0.24% |   1.872 ms | 0.15% |   9.179T |    340x |   1.869 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |       no |            95100722 |   2.14e-15 | 137438953472 |    426x |  10.688 ms | 0.17% |  10.632 ms | 0.10% |  12.927T |    426x |  10.623 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |       no | 9243411288377933175 |   9.84e-01 |   2147483648 |    358x | 420.386 us | 4.42% | 376.428 us | 0.31% |   5.705T |   1389x | 367.946 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |       no | 9248276354413888830 |   9.85e-01 |  17179869184 |    370x |   1.913 ms | 0.49% |   1.869 ms | 0.17% |   9.193T |    370x |   1.866 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |       no | 9252964132471780678 |   9.84e-01 | 137438953472 |    322x |  10.690 ms | 0.12% |  10.628 ms | 0.03% |  12.932T |    322x |  10.618 ms |
| 1024 |   Uniform |             Native_FP64 |      yes |                   0 |   0.00e+00 |   2147483648 |    354x |   3.355 ms | 0.84% |   3.333 ms | 0.67% | 644.270G |    354x |   3.326 ms |
| 2048 |   Uniform |             Native_FP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    458x |  26.090 ms | 0.12% |  26.052 ms | 0.11% | 659.434G |    458x |  26.040 ms |
| 4096 |   Uniform |             Native_FP64 |      yes |                   0 |   0.00e+00 | 137438953472 |     73x | 207.266 ms | 0.02% | 207.216 ms | 0.02% | 663.265G |     73x | 207.217 ms |
| 1024 | WideRange |             Native_FP64 |      yes |                   0 |   0.00e+00 |   2147483648 |    380x |   3.366 ms | 1.69% |   3.336 ms | 0.89% | 643.728G |    380x |   3.327 ms |
| 2048 | WideRange |             Native_FP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    524x |  26.088 ms | 0.11% |  26.053 ms | 0.10% | 659.428G |    524x |  26.043 ms |
| 4096 | WideRange |             Native_FP64 |      yes |                   0 |   0.00e+00 | 137438953472 |     73x | 207.282 ms | 0.02% | 207.227 ms | 0.02% | 663.229G |     73x | 207.214 ms |
| 1024 |   Uniform |              uFP64_Pure |      yes |                   0 |   0.00e+00 |   2147483648 |    334x |   4.642 ms | 3.18% |   4.596 ms | 0.07% | 467.249G |    334x |   4.590 ms |
| 2048 |   Uniform |              uFP64_Pure |      yes |                   0 |   0.00e+00 |  17179869184 |    360x |  34.904 ms | 0.08% |  34.837 ms | 0.05% | 493.147G |    360x |  34.863 ms |
| 4096 |   Uniform |              uFP64_Pure |      yes |                   0 |   0.00e+00 | 137438953472 |     54x | 278.338 ms | 0.10% | 278.278 ms | 0.10% | 493.891G |     54x | 278.256 ms |
| 1024 | WideRange |              uFP64_Pure |      yes |                   0 |   0.00e+00 |   2147483648 |    336x |   4.617 ms | 0.20% |   4.596 ms | 0.07% | 467.282G |    336x |   4.590 ms |
| 2048 | WideRange |              uFP64_Pure |      yes |                   0 |   0.00e+00 |  17179869184 |    328x |  34.894 ms | 0.08% |  34.835 ms | 0.04% | 493.172G |    328x |  34.859 ms |
| 4096 | WideRange |              uFP64_Pure |      yes |                   0 |   0.00e+00 | 137438953472 |     54x | 278.367 ms | 0.11% | 278.313 ms | 0.11% | 493.829G |     54x | 278.270 ms |
| 1024 |   Uniform |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 |   2147483648 |    378x |   2.397 ms | 1.21% |   2.369 ms | 0.65% | 906.678G |    378x |   2.346 ms |
| 2048 |   Uniform |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 |  17179869184 |    466x |  17.541 ms | 0.25% |  17.507 ms | 0.14% | 981.297G |    466x |  17.486 ms |
| 4096 |   Uniform |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 | 137438953472 |    112x | 134.635 ms | 0.09% | 134.577 ms | 0.09% |   1.021T |    112x | 134.582 ms |
| 1024 | WideRange |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 |   2147483648 |    472x |   2.395 ms | 0.71% |   2.369 ms | 0.66% | 906.600G |    472x |   2.345 ms |
| 2048 | WideRange |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 |  17179869184 |    428x |  17.569 ms | 0.17% |  17.507 ms | 0.14% | 981.338G |    428x |  17.484 ms |
| 4096 | WideRange |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 | 137438953472 |    112x | 134.665 ms | 0.09% | 134.586 ms | 0.08% |   1.021T |    112x | 134.604 ms |
