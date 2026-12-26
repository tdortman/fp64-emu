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
Run:  [1/42] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.317038ms GPU, 1.335167ms CPU, 0.51s total GPU, 0.53s total wall, 386x 
Pass: Batch: 1.312616ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [2/42] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.358683ms GPU, 10.375132ms CPU, 3.67s total GPU, 3.69s total wall, 354x 
Pass: Batch: 10.355356ms GPU, 3.67s total GPU, 3.67s total wall, 354x
Run:  [3/42] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 81.069155ms GPU, 81.086238ms CPU, 15.00s total GPU, 15.01s total wall, 185x 
Pass: Batch: 81.064157ms GPU, 15.00s total GPU, 15.00s total wall, 185x
Run:  [4/42] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.317034ms GPU, 1.335299ms CPU, 0.52s total GPU, 0.54s total wall, 392x 
Pass: Batch: 1.312866ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [5/42] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.360264ms GPU, 10.376475ms CPU, 3.83s total GPU, 3.86s total wall, 370x 
Pass: Batch: 10.356467ms GPU, 3.83s total GPU, 3.83s total wall, 370x
Run:  [6/42] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 81.066397ms GPU, 81.083463ms CPU, 15.00s total GPU, 15.01s total wall, 185x 
Pass: Batch: 80.962837ms GPU, 14.98s total GPU, 14.98s total wall, 185x
Run:  [7/42] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.404407ms GPU, 0.457053ms CPU, 0.14s total GPU, 0.18s total wall, 352x 
Pass: Batch: 0.388181ms GPU, 0.51s total GPU, 0.51s total wall, 1326x
Run:  [8/42] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.484371ms GPU, 1.537025ms CPU, 0.61s total GPU, 0.65s total wall, 412x 
Pass: Batch: 1.470347ms GPU, 0.61s total GPU, 0.61s total wall, 412x
Run:  [9/42] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.307951ms GPU, 7.362818ms CPU, 3.73s total GPU, 3.79s total wall, 510x 
Pass: Batch: 7.319981ms GPU, 3.73s total GPU, 3.73s total wall, 510x
Run:  [10/42] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.413963ms GPU, 1.467498ms CPU, 0.37s total GPU, 0.40s total wall, 260x 
Pass: Batch: 1.392036ms GPU, 0.52s total GPU, 0.52s total wall, 375x
Run:  [11/42] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.280468ms GPU, 10.333047ms CPU, 3.66s total GPU, 3.70s total wall, 356x 
Pass: Batch: 10.237785ms GPU, 3.64s total GPU, 3.64s total wall, 356x
Run:  [12/42] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.166825ms GPU, 81.222543ms CPU, 15.02s total GPU, 15.03s total wall, 185x 
Pass: Batch: 81.059984ms GPU, 15.00s total GPU, 15.00s total wall, 185x
Run:  [13/42] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.173357ms GPU, 0.201713ms CPU, 0.05s total GPU, 0.08s total wall, 304x 
Pass: Batch: 0.154830ms GPU, 0.50s total GPU, 0.50s total wall, 3260x
Run:  [14/42] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.743501ms GPU, 0.772090ms CPU, 0.27s total GPU, 0.30s total wall, 358x 
Pass: Batch: 0.734895ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [15/42] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.381353ms GPU, 4.411940ms CPU, 1.68s total GPU, 1.72s total wall, 384x 
Pass: Batch: 4.437119ms GPU, 1.70s total GPU, 1.70s total wall, 384x
Run:  [16/42] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.171571ms GPU, 0.199118ms CPU, 0.07s total GPU, 0.11s total wall, 418x 
Pass: Batch: 0.152425ms GPU, 0.50s total GPU, 0.50s total wall, 3296x
Run:  [17/42] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.714731ms GPU, 0.743390ms CPU, 0.24s total GPU, 0.27s total wall, 336x 
Pass: Batch: 0.705597ms GPU, 0.52s total GPU, 0.52s total wall, 740x
Run:  [18/42] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.970765ms GPU, 4.001063ms CPU, 1.56s total GPU, 1.59s total wall, 392x 
Pass: Batch: 3.973116ms GPU, 1.56s total GPU, 1.56s total wall, 392x
Run:  [19/42] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.278936ms GPU, 1.294793ms CPU, 0.38s total GPU, 0.40s total wall, 300x 
Pass: Batch: 1.277540ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [20/42] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.086960ms GPU, 9.103084ms CPU, 2.80s total GPU, 2.82s total wall, 308x 
Pass: Batch: 9.085835ms GPU, 2.80s total GPU, 2.80s total wall, 308x
Run:  [21/42] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.429449ms GPU, 70.445979ms CPU, 15.00s total GPU, 15.01s total wall, 213x 
Pass: Batch: 70.428260ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [22/42] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.279206ms GPU, 1.295058ms CPU, 0.40s total GPU, 0.42s total wall, 312x 
Pass: Batch: 1.277697ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [23/42] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.088207ms GPU, 9.104518ms CPU, 3.89s total GPU, 3.92s total wall, 428x 
Pass: Batch: 9.086567ms GPU, 3.89s total GPU, 3.89s total wall, 428x
Run:  [24/42] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.424507ms GPU, 70.441074ms CPU, 15.00s total GPU, 15.01s total wall, 213x 
Pass: Batch: 70.424340ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [25/42] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.853472ms GPU, 1.869506ms CPU, 0.60s total GPU, 0.62s total wall, 322x 
Pass: Batch: 1.857651ms GPU, 0.60s total GPU, 0.60s total wall, 322x
Run:  [26/42] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 13.258734ms GPU, 13.275174ms CPU, 4.51s total GPU, 4.53s total wall, 340x 
Pass: Batch: 13.283160ms GPU, 4.52s total GPU, 4.52s total wall, 340x
Run:  [27/42] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 102.580920ms GPU, 102.597554ms CPU, 15.08s total GPU, 15.09s total wall, 147x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (146 < 147)
Pass: Batch: 102.796426ms GPU, 15.01s total GPU, 15.01s total wall, 146x
Run:  [28/42] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.869467ms GPU, 1.885413ms CPU, 0.57s total GPU, 0.59s total wall, 304x 
Pass: Batch: 1.869824ms GPU, 0.57s total GPU, 0.57s total wall, 304x
Run:  [29/42] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 13.362289ms GPU, 13.378701ms CPU, 5.10s total GPU, 5.13s total wall, 382x 
Pass: Batch: 13.351078ms GPU, 5.10s total GPU, 5.10s total wall, 382x
Run:  [30/42] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 102.982459ms GPU, 102.999172ms CPU, 15.04s total GPU, 15.04s total wall, 146x 
Pass: Batch: 103.087274ms GPU, 15.05s total GPU, 15.05s total wall, 146x
Run:  [31/42] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 1.946808ms GPU, 1.963191ms CPU, 0.56s total GPU, 0.58s total wall, 290x 
Pass: Batch: 1.945664ms GPU, 0.56s total GPU, 0.56s total wall, 290x
Run:  [32/42] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 13.789179ms GPU, 13.805480ms CPU, 4.83s total GPU, 4.85s total wall, 350x 
Pass: Batch: 13.790135ms GPU, 4.83s total GPU, 4.83s total wall, 350x
Run:  [33/42] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 106.256968ms GPU, 106.273811ms CPU, 15.09s total GPU, 15.10s total wall, 142x 
Pass: Batch: 106.363626ms GPU, 15.10s total GPU, 15.10s total wall, 142x
Run:  [34/42] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 1.952449ms GPU, 1.968389ms CPU, 1.10s total GPU, 1.14s total wall, 564x 
Pass: Batch: 1.951283ms GPU, 1.10s total GPU, 1.10s total wall, 564x
Run:  [35/42] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 13.807176ms GPU, 13.823476ms CPU, 4.69s total GPU, 4.72s total wall, 340x 
Pass: Batch: 13.812149ms GPU, 4.70s total GPU, 4.70s total wall, 340x
Run:  [36/42] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 106.471432ms GPU, 106.488264ms CPU, 15.01s total GPU, 15.02s total wall, 141x 
Pass: Batch: 106.509585ms GPU, 15.02s total GPU, 15.02s total wall, 141x
Run:  [37/42] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.949344ms GPU, 0.970441ms CPU, 0.44s total GPU, 0.48s total wall, 468x 
Pass: Batch: 0.952872ms GPU, 0.52s total GPU, 0.52s total wall, 542x
Run:  [38/42] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 7.208887ms GPU, 7.228843ms CPU, 2.32s total GPU, 2.34s total wall, 322x 
Pass: Batch: 7.228972ms GPU, 2.33s total GPU, 2.33s total wall, 322x
Run:  [39/42] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 53.816489ms GPU, 53.837108ms CPU, 15.01s total GPU, 15.03s total wall, 279x 
Pass: Batch: 53.885602ms GPU, 15.03s total GPU, 15.03s total wall, 279x
Run:  [40/42] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.950525ms GPU, 0.969983ms CPU, 0.52s total GPU, 0.55s total wall, 542x 
Pass: Batch: 0.954296ms GPU, 0.52s total GPU, 0.52s total wall, 543x
Run:  [41/42] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 7.211938ms GPU, 7.232306ms CPU, 2.37s total GPU, 2.39s total wall, 328x 
Pass: Batch: 7.231347ms GPU, 2.37s total GPU, 2.37s total wall, 328x
Run:  [42/42] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 53.833644ms GPU, 53.853904ms CPU, 15.02s total GPU, 15.04s total wall, 279x 
Pass: Batch: 53.906593ms GPU, 15.04s total GPU, 15.04s total wall, 279x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | BitExact |       MaxULP        | FrobRelErr |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|----------|---------------------|------------|--------------|---------|------------|-------|------------|-------|---------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |       no |           112678128 |   1.17e-15 |   2147483648 |    386x |   1.335 ms | 0.11% |   1.317 ms | 0.05% |  1.631T |    397x |   1.313 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    354x |  10.375 ms | 0.02% |  10.359 ms | 0.01% |  1.658T |    354x |  10.355 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 | 137438953472 |    185x |  81.086 ms | 0.00% |  81.069 ms | 0.00% |  1.695T |    185x |  81.064 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |       no |             3449154 |   1.17e-15 |   2147483648 |    392x |   1.335 ms | 0.12% |   1.317 ms | 0.05% |  1.631T |    397x |   1.313 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    370x |  10.376 ms | 0.02% |  10.360 ms | 0.01% |  1.658T |    370x |  10.356 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |      yes |                   0 |   0.00e+00 | 137438953472 |    185x |  81.083 ms | 0.00% |  81.066 ms | 0.00% |  1.695T |    185x |  80.963 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |       no |           125136847 |   1.07e-15 |   2147483648 |    352x | 457.053 us | 0.95% | 404.407 us | 0.33% |  5.310T |   1326x | 388.181 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |       no |             7101512 |   1.51e-15 |  17179869184 |    412x |   1.537 ms | 0.72% |   1.484 ms | 0.14% | 11.574T |    412x |   1.470 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |       no |            95100722 |   2.14e-15 | 137438953472 |    510x |   7.363 ms | 0.14% |   7.308 ms | 0.13% | 18.807T |    510x |   7.320 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |       no |             6119102 |   1.12e-15 |   2147483648 |    260x |   1.467 ms | 0.35% |   1.414 ms | 0.10% |  1.519T |    375x |   1.392 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |       no |             5889946 |   9.92e-16 |  17179869184 |    356x |  10.333 ms | 0.04% |  10.280 ms | 0.01% |  1.671T |    356x |  10.238 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |       no |            48167586 |   7.35e-16 | 137438953472 |    185x |  81.223 ms | 0.02% |  81.167 ms | 0.01% |  1.693T |    185x |  81.060 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |       no |           125136847 |   1.07e-15 |   2147483648 |    304x | 201.713 us | 0.89% | 173.357 us | 0.41% | 12.388T |   3260x | 154.830 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |       no |             7101512 |   1.51e-15 |  17179869184 |    358x | 772.090 us | 0.33% | 743.501 us | 0.23% | 23.107T |    702x | 734.895 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |       no |            95100722 |   2.14e-15 | 137438953472 |    384x |   4.412 ms | 0.96% |   4.381 ms | 0.97% | 31.369T |    384x |   4.437 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |       no | 9243411288377933175 |   9.84e-01 |   2147483648 |    418x | 199.118 us | 0.89% | 171.571 us | 0.43% | 12.517T |   3296x | 152.425 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |       no | 9248276354413888830 |   9.85e-01 |  17179869184 |    336x | 743.390 us | 0.33% | 714.731 us | 0.20% | 24.037T |    740x | 705.597 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |       no | 9252964132471780678 |   9.84e-01 | 137438953472 |    392x |   4.001 ms | 0.17% |   3.971 ms | 0.17% | 34.613T |    392x |   3.973 ms |
| 1024 |   Uniform |             Native_FP64 |      yes |                   0 |   0.00e+00 |   2147483648 |    300x |   1.295 ms | 0.14% |   1.279 ms | 0.12% |  1.679T |    410x |   1.278 ms |
| 2048 |   Uniform |             Native_FP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    308x |   9.103 ms | 0.02% |   9.087 ms | 0.02% |  1.891T |    308x |   9.086 ms |
| 4096 |   Uniform |             Native_FP64 |      yes |                   0 |   0.00e+00 | 137438953472 |    213x |  70.446 ms | 0.01% |  70.429 ms | 0.01% |  1.951T |    213x |  70.428 ms |
| 1024 | WideRange |             Native_FP64 |      yes |                   0 |   0.00e+00 |   2147483648 |    312x |   1.295 ms | 0.12% |   1.279 ms | 0.09% |  1.679T |    410x |   1.278 ms |
| 2048 | WideRange |             Native_FP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    428x |   9.105 ms | 0.02% |   9.088 ms | 0.02% |  1.890T |    428x |   9.087 ms |
| 4096 | WideRange |             Native_FP64 |      yes |                   0 |   0.00e+00 | 137438953472 |    213x |  70.441 ms | 0.01% |  70.425 ms | 0.01% |  1.952T |    213x |  70.424 ms |
| 1024 |   Uniform |                   uFP64 |      yes |                   0 |   0.00e+00 |   2147483648 |    322x |   1.870 ms | 0.36% |   1.853 ms | 0.37% |  1.159T |    322x |   1.858 ms |
| 2048 |   Uniform |                   uFP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    340x |  13.275 ms | 0.63% |  13.259 ms | 0.63% |  1.296T |    340x |  13.283 ms |
| 4096 |   Uniform |                   uFP64 |      yes |                   0 |   0.00e+00 | 137438953472 |    147x | 102.598 ms | 0.19% | 102.581 ms | 0.19% |  1.340T |    146x | 102.796 ms |
| 1024 | WideRange |                   uFP64 |      yes |                   0 |   0.00e+00 |   2147483648 |    304x |   1.885 ms | 0.26% |   1.869 ms | 0.27% |  1.149T |    304x |   1.870 ms |
| 2048 | WideRange |                   uFP64 |      yes |                   0 |   0.00e+00 |  17179869184 |    382x |  13.379 ms | 0.60% |  13.362 ms | 0.60% |  1.286T |    382x |  13.351 ms |
| 4096 | WideRange |                   uFP64 |      yes |                   0 |   0.00e+00 | 137438953472 |    146x | 102.999 ms | 0.16% | 102.982 ms | 0.16% |  1.335T |    146x | 103.087 ms |
| 1024 |   Uniform |              uFP64_Pure |      yes |                   0 |   0.00e+00 |   2147483648 |    290x |   1.963 ms | 0.27% |   1.947 ms | 0.25% |  1.103T |    290x |   1.946 ms |
| 2048 |   Uniform |              uFP64_Pure |      yes |                   0 |   0.00e+00 |  17179869184 |    350x |  13.805 ms | 0.65% |  13.789 ms | 0.65% |  1.246T |    350x |  13.790 ms |
| 4096 |   Uniform |              uFP64_Pure |      yes |                   0 |   0.00e+00 | 137438953472 |    142x | 106.274 ms | 0.15% | 106.257 ms | 0.15% |  1.293T |    142x | 106.364 ms |
| 1024 | WideRange |              uFP64_Pure |      yes |                   0 |   0.00e+00 |   2147483648 |    564x |   1.968 ms | 0.22% |   1.952 ms | 0.21% |  1.100T |    564x |   1.951 ms |
| 2048 | WideRange |              uFP64_Pure |      yes |                   0 |   0.00e+00 |  17179869184 |    340x |  13.823 ms | 0.62% |  13.807 ms | 0.63% |  1.244T |    340x |  13.812 ms |
| 4096 | WideRange |              uFP64_Pure |      yes |                   0 |   0.00e+00 | 137438953472 |    141x | 106.488 ms | 0.16% | 106.471 ms | 0.16% |  1.291T |    141x | 106.510 ms |
| 1024 |   Uniform |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 |   2147483648 |    468x | 970.441 us | 2.46% | 949.344 us | 0.54% |  2.262T |    542x | 952.872 us |
| 2048 |   Uniform |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 |  17179869184 |    322x |   7.229 ms | 0.70% |   7.209 ms | 0.70% |  2.383T |    322x |   7.229 ms |
| 4096 |   Uniform |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 | 137438953472 |    279x |  53.837 ms | 0.57% |  53.816 ms | 0.57% |  2.554T |    279x |  53.886 ms |
| 1024 | WideRange |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 |   2147483648 |    542x | 969.983 us | 0.53% | 950.525 us | 0.54% |  2.259T |    543x | 954.296 us |
| 2048 | WideRange |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 |  17179869184 |    328x |   7.232 ms | 0.73% |   7.212 ms | 0.73% |  2.382T |    328x |   7.231 ms |
| 4096 | WideRange |       DualPipe_BitExact |      yes |                   0 |   0.00e+00 | 137438953472 |    279x |  53.854 ms | 0.58% |  53.834 ms | 0.58% |  2.553T |    279x |  53.907 ms |
