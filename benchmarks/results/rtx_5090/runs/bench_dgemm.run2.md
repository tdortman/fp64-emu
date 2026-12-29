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
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.278019ms GPU, 0.288238ms CPU, 0.29s total GPU, 0.37s total wall, 1042x 
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.084126ms GPU, 1.093887ms CPU, 1.12s total GPU, 1.18s total wall, 1036x 
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 6.373927ms GPU, 6.383597ms CPU, 6.88s total GPU, 6.94s total wall, 1080x 
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.272492ms GPU, 0.282905ms CPU, 0.27s total GPU, 0.35s total wall, 992x 
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.082450ms GPU, 1.092580ms CPU, 1.08s total GPU, 1.13s total wall, 994x 
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 6.402919ms GPU, 6.412584ms CPU, 7.07s total GPU, 7.12s total wall, 1104x 
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.272529ms GPU, 0.282788ms CPU, 0.25s total GPU, 0.32s total wall, 912x 
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.069433ms GPU, 1.080215ms CPU, 1.15s total GPU, 1.21s total wall, 1074x 
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 6.366521ms GPU, 6.377119ms CPU, 7.49s total GPU, 7.55s total wall, 1176x 
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.654434ms GPU, 37.664207ms CPU, 14.99s total GPU, 15.01s total wall, 398x 
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 39.142493ms GPU, 39.152190ms CPU, 14.99s total GPU, 15.01s total wall, 383x 
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.259551ms GPU, 0.268692ms CPU, 0.17s total GPU, 0.21s total wall, 640x 
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.038084ms GPU, 1.047351ms CPU, 1.03s total GPU, 1.08s total wall, 990x 
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 6.154386ms GPU, 6.163641ms CPU, 5.69s total GPU, 5.73s total wall, 924x 
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.258329ms GPU, 0.267468ms CPU, 0.19s total GPU, 0.24s total wall, 722x 
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.038885ms GPU, 1.048041ms CPU, 0.96s total GPU, 1.01s total wall, 922x 
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 6.172354ms GPU, 6.181607ms CPU, 6.05s total GPU, 6.10s total wall, 980x 
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.257645ms GPU, 0.266737ms CPU, 0.15s total GPU, 0.19s total wall, 564x 
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.037101ms GPU, 1.046337ms CPU, 0.92s total GPU, 0.97s total wall, 888x 
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 6.153203ms GPU, 6.162487ms CPU, 6.10s total GPU, 6.16s total wall, 992x 
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 31.852012ms GPU, 31.861553ms CPU, 15.00s total GPU, 15.03s total wall, 471x 
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.151004ms GPU, 33.160474ms CPU, 14.98s total GPU, 15.01s total wall, 452x 
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.901717ms GPU, 0.925804ms CPU, 0.48s total GPU, 0.52s total wall, 536x 
Pass: Batch: 0.924564ms GPU, 0.51s total GPU, 0.52s total wall, 557x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.835262ms GPU, 6.861084ms CPU, 2.49s total GPU, 2.51s total wall, 364x 
Pass: Batch: 6.867201ms GPU, 2.50s total GPU, 2.50s total wall, 364x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 54.588313ms GPU, 54.613952ms CPU, 15.01s total GPU, 15.03s total wall, 275x 
Pass: Batch: 54.652949ms GPU, 15.03s total GPU, 15.03s total wall, 275x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.897943ms GPU, 0.923163ms CPU, 0.46s total GPU, 0.50s total wall, 508x 
Pass: Batch: 0.923608ms GPU, 0.51s total GPU, 0.51s total wall, 554x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.829753ms GPU, 6.854890ms CPU, 2.66s total GPU, 2.69s total wall, 390x 
Pass: Batch: 6.864121ms GPU, 2.68s total GPU, 2.68s total wall, 390x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 54.581790ms GPU, 54.607282ms CPU, 15.01s total GPU, 15.03s total wall, 275x 
Pass: Batch: 54.635128ms GPU, 15.02s total GPU, 15.02s total wall, 275x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.899613ms GPU, 0.924634ms CPU, 0.51s total GPU, 0.55s total wall, 566x 
Pass: Batch: 0.922871ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.821975ms GPU, 6.847121ms CPU, 2.40s total GPU, 2.43s total wall, 352x 
Pass: Batch: 6.853395ms GPU, 2.41s total GPU, 2.41s total wall, 352x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 54.502693ms GPU, 54.528796ms CPU, 14.99s total GPU, 15.01s total wall, 275x 
Pass: Batch: 54.589549ms GPU, 15.01s total GPU, 15.01s total wall, 275x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 3.932192ms GPU, 3.957333ms CPU, 1.49s total GPU, 1.52s total wall, 378x 
Pass: Batch: 3.915834ms GPU, 1.48s total GPU, 1.48s total wall, 378x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.316712ms GPU, 4.341953ms CPU, 1.42s total GPU, 1.45s total wall, 330x 
Pass: Batch: 4.301136ms GPU, 1.42s total GPU, 1.42s total wall, 330x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.650945ms GPU, 1.672733ms CPU, 0.78s total GPU, 0.81s total wall, 470x 
Pass: Batch: 1.645525ms GPU, 0.77s total GPU, 0.77s total wall, 470x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.880326ms GPU, 11.902669ms CPU, 3.68s total GPU, 3.70s total wall, 310x 
Pass: Batch: 11.877727ms GPU, 3.68s total GPU, 3.68s total wall, 310x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 93.251846ms GPU, 93.274996ms CPU, 15.01s total GPU, 15.02s total wall, 161x 
Pass: Batch: 93.230988ms GPU, 15.01s total GPU, 15.01s total wall, 161x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.650673ms GPU, 1.672729ms CPU, 0.90s total GPU, 0.94s total wall, 546x 
Pass: Batch: 1.644983ms GPU, 0.90s total GPU, 0.90s total wall, 546x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.876213ms GPU, 11.898445ms CPU, 3.75s total GPU, 3.77s total wall, 316x 
Pass: Batch: 11.873174ms GPU, 3.75s total GPU, 3.75s total wall, 316x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 93.253219ms GPU, 93.276110ms CPU, 15.01s total GPU, 15.02s total wall, 161x 
Pass: Batch: 93.303067ms GPU, 15.02s total GPU, 15.02s total wall, 161x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.649295ms GPU, 1.671342ms CPU, 0.87s total GPU, 0.91s total wall, 530x 
Pass: Batch: 1.643780ms GPU, 0.87s total GPU, 0.87s total wall, 530x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.868847ms GPU, 11.891162ms CPU, 3.70s total GPU, 3.72s total wall, 312x 
Pass: Batch: 11.867573ms GPU, 3.70s total GPU, 3.70s total wall, 312x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 93.132521ms GPU, 93.155409ms CPU, 14.99s total GPU, 15.00s total wall, 161x 
Pass: Batch: 93.140922ms GPU, 15.00s total GPU, 15.00s total wall, 161x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.073111ms GPU, 8.095112ms CPU, 3.50s total GPU, 3.54s total wall, 434x 
Pass: Batch: 8.058251ms GPU, 3.50s total GPU, 3.50s total wall, 434x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 8.900259ms GPU, 8.922177ms CPU, 5.96s total GPU, 6.01s total wall, 670x 
Pass: Batch: 8.884161ms GPU, 5.95s total GPU, 5.95s total wall, 670x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.286613ms GPU, 1.303093ms CPU, 0.12s total GPU, 0.13s total wall, 96x 
Pass: Batch: 1.284410ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.136476ms GPU, 9.153233ms CPU, 3.25s total GPU, 3.28s total wall, 356x 
Pass: Batch: 9.134989ms GPU, 3.25s total GPU, 3.25s total wall, 356x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.812184ms GPU, 70.829191ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.812294ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.285340ms GPU, 1.301773ms CPU, 0.28s total GPU, 0.29s total wall, 214x 
Pass: Batch: 1.284690ms GPU, 0.52s total GPU, 0.52s total wall, 407x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.136689ms GPU, 9.153216ms CPU, 3.60s total GPU, 3.63s total wall, 394x 
Pass: Batch: 9.136525ms GPU, 3.60s total GPU, 3.60s total wall, 394x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.812441ms GPU, 70.829395ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.814231ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.279739ms GPU, 1.296319ms CPU, 0.45s total GPU, 0.48s total wall, 354x 
Pass: Batch: 1.277914ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.090604ms GPU, 9.107256ms CPU, 3.91s total GPU, 3.94s total wall, 430x 
Pass: Batch: 9.089091ms GPU, 3.91s total GPU, 3.91s total wall, 430x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 70.455080ms GPU, 70.472165ms CPU, 15.01s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.452878ms GPU, 15.01s total GPU, 15.01s total wall, 213x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.279505ms GPU, 1.295970ms CPU, 0.40s total GPU, 0.42s total wall, 310x 
Pass: Batch: 1.278087ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.279844ms GPU, 1.296347ms CPU, 0.44s total GPU, 0.46s total wall, 342x 
Pass: Batch: 1.278127ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.375507ms GPU, 0.417722ms CPU, 0.11s total GPU, 0.14s total wall, 306x 
Pass: Batch: 0.359729ms GPU, 0.52s total GPU, 0.52s total wall, 1437x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.538463ms GPU, 1.580465ms CPU, 0.78s total GPU, 0.84s total wall, 508x 
Pass: Batch: 1.536462ms GPU, 0.78s total GPU, 0.78s total wall, 508x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.841708ms GPU, 7.883902ms CPU, 3.11s total GPU, 3.15s total wall, 396x 
Pass: Batch: 7.842847ms GPU, 3.11s total GPU, 3.11s total wall, 396x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376670ms GPU, 0.417751ms CPU, 0.34s total GPU, 0.42s total wall, 902x 
Pass: Batch: 0.360938ms GPU, 0.52s total GPU, 0.52s total wall, 1432x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.546551ms GPU, 1.588719ms CPU, 0.75s total GPU, 0.80s total wall, 486x 
Pass: Batch: 1.536923ms GPU, 0.75s total GPU, 0.75s total wall, 486x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.846473ms GPU, 7.888140ms CPU, 3.19s total GPU, 3.23s total wall, 406x 
Pass: Batch: 7.849447ms GPU, 3.19s total GPU, 3.19s total wall, 406x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376488ms GPU, 0.417318ms CPU, 0.13s total GPU, 0.16s total wall, 340x 
Pass: Batch: 0.361097ms GPU, 0.52s total GPU, 0.52s total wall, 1427x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.547082ms GPU, 1.589204ms CPU, 0.53s total GPU, 0.56s total wall, 340x 
Pass: Batch: 1.537216ms GPU, 0.52s total GPU, 0.52s total wall, 341x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.850705ms GPU, 7.892282ms CPU, 2.68s total GPU, 2.72s total wall, 342x 
Pass: Batch: 7.853257ms GPU, 2.69s total GPU, 2.69s total wall, 342x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376740ms GPU, 0.417752ms CPU, 0.22s total GPU, 0.28s total wall, 590x 
Pass: Batch: 0.361512ms GPU, 0.51s total GPU, 0.51s total wall, 1418x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.376504ms GPU, 0.417612ms CPU, 0.17s total GPU, 0.21s total wall, 444x 
Pass: Batch: 0.361577ms GPU, 0.52s total GPU, 0.52s total wall, 1429x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270687ms GPU, 0.311217ms CPU, 0.11s total GPU, 0.14s total wall, 394x 
Pass: Batch: 0.255777ms GPU, 0.51s total GPU, 0.51s total wall, 1997x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.086981ms GPU, 1.129163ms CPU, 0.37s total GPU, 0.40s total wall, 336x 
Pass: Batch: 1.074571ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.016887ms GPU, 6.058633ms CPU, 2.17s total GPU, 2.20s total wall, 360x 
Pass: Batch: 6.023580ms GPU, 2.17s total GPU, 2.17s total wall, 360x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271230ms GPU, 0.312297ms CPU, 0.10s total GPU, 0.13s total wall, 360x 
Pass: Batch: 0.255944ms GPU, 0.52s total GPU, 0.52s total wall, 2013x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.087519ms GPU, 1.130751ms CPU, 0.37s total GPU, 0.40s total wall, 336x 
Pass: Batch: 1.075144ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.022864ms GPU, 6.064331ms CPU, 2.85s total GPU, 2.90s total wall, 474x 
Pass: Batch: 6.041782ms GPU, 2.86s total GPU, 2.86s total wall, 474x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271287ms GPU, 0.312609ms CPU, 0.14s total GPU, 0.18s total wall, 502x 
Pass: Batch: 0.256083ms GPU, 0.51s total GPU, 0.51s total wall, 2006x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.087875ms GPU, 1.130091ms CPU, 0.37s total GPU, 0.40s total wall, 338x 
Pass: Batch: 1.075333ms GPU, 0.52s total GPU, 0.52s total wall, 486x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.025928ms GPU, 6.070255ms CPU, 1.96s total GPU, 2.00s total wall, 326x 
Pass: Batch: 6.047188ms GPU, 1.97s total GPU, 1.97s total wall, 326x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271661ms GPU, 0.312411ms CPU, 0.09s total GPU, 0.11s total wall, 314x 
Pass: Batch: 0.256481ms GPU, 0.51s total GPU, 0.51s total wall, 1988x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271588ms GPU, 0.312248ms CPU, 0.14s total GPU, 0.19s total wall, 516x 
Pass: Batch: 0.256340ms GPU, 0.51s total GPU, 0.51s total wall, 2007x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203776ms GPU, 0.241717ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.189640ms GPU, 0.51s total GPU, 0.51s total wall, 2694x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.837864ms GPU, 0.873876ms CPU, 0.34s total GPU, 0.37s total wall, 400x 
Pass: Batch: 0.826655ms GPU, 0.52s total GPU, 0.52s total wall, 628x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.896836ms GPU, 4.932418ms CPU, 1.90s total GPU, 1.94s total wall, 388x 
Pass: Batch: 4.952885ms GPU, 1.92s total GPU, 1.92s total wall, 388x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203201ms GPU, 0.238792ms CPU, 0.07s total GPU, 0.10s total wall, 354x 
Pass: Batch: 0.189309ms GPU, 0.51s total GPU, 0.51s total wall, 2689x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.838368ms GPU, 0.874803ms CPU, 0.31s total GPU, 0.34s total wall, 364x 
Pass: Batch: 0.827051ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.903698ms GPU, 4.939251ms CPU, 1.98s total GPU, 2.02s total wall, 404x 
Pass: Batch: 4.958822ms GPU, 2.00s total GPU, 2.00s total wall, 404x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203245ms GPU, 0.238535ms CPU, 0.06s total GPU, 0.09s total wall, 306x 
Pass: Batch: 0.189348ms GPU, 0.51s total GPU, 0.51s total wall, 2697x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.838324ms GPU, 0.874746ms CPU, 0.33s total GPU, 0.37s total wall, 396x 
Pass: Batch: 0.827101ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.909225ms GPU, 4.945136ms CPU, 2.14s total GPU, 2.18s total wall, 436x 
Pass: Batch: 4.962894ms GPU, 2.16s total GPU, 2.16s total wall, 436x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203434ms GPU, 0.239073ms CPU, 0.08s total GPU, 0.11s total wall, 370x 
Pass: Batch: 0.189334ms GPU, 0.51s total GPU, 0.51s total wall, 2684x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203509ms GPU, 0.239303ms CPU, 0.06s total GPU, 0.09s total wall, 318x 
Pass: Batch: 0.189091ms GPU, 0.51s total GPU, 0.51s total wall, 2690x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347894ms GPU, 0.382348ms CPU, 0.11s total GPU, 0.14s total wall, 330x 
Pass: Batch: 0.327268ms GPU, 0.51s total GPU, 0.51s total wall, 1561x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.459057ms GPU, 1.494926ms CPU, 0.49s total GPU, 0.52s total wall, 336x 
Pass: Batch: 1.451390ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.393561ms GPU, 7.429252ms CPU, 2.69s total GPU, 2.73s total wall, 364x 
Pass: Batch: 7.400220ms GPU, 2.69s total GPU, 2.69s total wall, 364x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348327ms GPU, 0.383415ms CPU, 0.11s total GPU, 0.14s total wall, 320x 
Pass: Batch: 0.327756ms GPU, 0.52s total GPU, 0.52s total wall, 1572x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.461727ms GPU, 1.497361ms CPU, 0.53s total GPU, 0.56s total wall, 360x 
Pass: Batch: 1.453690ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.404997ms GPU, 7.440779ms CPU, 2.84s total GPU, 2.88s total wall, 384x 
Pass: Batch: 7.410851ms GPU, 2.85s total GPU, 2.85s total wall, 384x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348222ms GPU, 0.383801ms CPU, 0.12s total GPU, 0.15s total wall, 338x 
Pass: Batch: 0.327593ms GPU, 0.51s total GPU, 0.51s total wall, 1560x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.463781ms GPU, 1.499560ms CPU, 0.85s total GPU, 0.90s total wall, 580x 
Pass: Batch: 1.455565ms GPU, 0.84s total GPU, 0.84s total wall, 580x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.423995ms GPU, 7.459457ms CPU, 3.24s total GPU, 3.28s total wall, 436x 
Pass: Batch: 7.432281ms GPU, 3.24s total GPU, 3.24s total wall, 436x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348662ms GPU, 0.383726ms CPU, 0.11s total GPU, 0.13s total wall, 304x 
Pass: Batch: 0.327641ms GPU, 0.51s total GPU, 0.51s total wall, 1562x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.348560ms GPU, 0.384007ms CPU, 0.11s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.327559ms GPU, 1.48s total GPU, 1.48s total wall, 4524x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243048ms GPU, 0.277232ms CPU, 0.10s total GPU, 0.13s total wall, 392x 
Pass: Batch: 0.221027ms GPU, 0.51s total GPU, 0.51s total wall, 2285x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.000290ms GPU, 1.035826ms CPU, 0.31s total GPU, 0.34s total wall, 310x 
Pass: Batch: 0.990454ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.594412ms GPU, 5.629906ms CPU, 2.46s total GPU, 2.50s total wall, 440x 
Pass: Batch: 5.642447ms GPU, 2.48s total GPU, 2.48s total wall, 440x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243345ms GPU, 0.278361ms CPU, 0.08s total GPU, 0.11s total wall, 322x 
Pass: Batch: 0.221365ms GPU, 0.50s total GPU, 0.50s total wall, 2271x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002293ms GPU, 1.038156ms CPU, 0.37s total GPU, 0.40s total wall, 368x 
Pass: Batch: 0.992672ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.571781ms GPU, 5.607032ms CPU, 2.52s total GPU, 2.56s total wall, 452x 
Pass: Batch: 5.615582ms GPU, 2.54s total GPU, 2.54s total wall, 452x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243229ms GPU, 0.277727ms CPU, 0.09s total GPU, 0.13s total wall, 388x 
Pass: Batch: 0.221310ms GPU, 0.50s total GPU, 0.50s total wall, 2273x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.004459ms GPU, 1.040381ms CPU, 0.33s total GPU, 0.36s total wall, 324x 
Pass: Batch: 0.994918ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.612520ms GPU, 5.648235ms CPU, 2.37s total GPU, 2.41s total wall, 422x 
Pass: Batch: 5.663868ms GPU, 2.39s total GPU, 2.39s total wall, 422x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243593ms GPU, 0.278088ms CPU, 0.09s total GPU, 0.13s total wall, 384x 
Pass: Batch: 0.221429ms GPU, 0.50s total GPU, 0.50s total wall, 2278x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243452ms GPU, 0.277711ms CPU, 0.09s total GPU, 0.13s total wall, 382x 
Pass: Batch: 0.221400ms GPU, 0.50s total GPU, 0.50s total wall, 2277x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174471ms GPU, 0.203721ms CPU, 0.06s total GPU, 0.09s total wall, 356x 
Pass: Batch: 0.155574ms GPU, 1.50s total GPU, 1.50s total wall, 9642x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.749156ms GPU, 0.779238ms CPU, 0.37s total GPU, 0.42s total wall, 498x 
Pass: Batch: 0.744777ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.484542ms GPU, 4.513999ms CPU, 1.78s total GPU, 1.82s total wall, 398x 
Pass: Batch: 4.540529ms GPU, 1.81s total GPU, 1.81s total wall, 398x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.172723ms GPU, 0.201957ms CPU, 0.06s total GPU, 0.09s total wall, 344x 
Pass: Batch: 0.152462ms GPU, 1.49s total GPU, 1.49s total wall, 9759x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.717432ms GPU, 0.747108ms CPU, 0.25s total GPU, 0.28s total wall, 350x 
Pass: Batch: 0.708984ms GPU, 0.52s total GPU, 0.52s total wall, 730x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.998128ms GPU, 4.027957ms CPU, 2.14s total GPU, 2.19s total wall, 536x 
Pass: Batch: 4.001416ms GPU, 2.14s total GPU, 2.14s total wall, 536x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174323ms GPU, 0.202842ms CPU, 0.05s total GPU, 0.08s total wall, 312x 
Pass: Batch: 0.155197ms GPU, 1.49s total GPU, 1.49s total wall, 9615x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.741473ms GPU, 0.771378ms CPU, 0.23s total GPU, 0.25s total wall, 304x 
Pass: Batch: 0.734015ms GPU, 0.52s total GPU, 0.52s total wall, 706x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.312457ms GPU, 4.341708ms CPU, 1.71s total GPU, 1.74s total wall, 396x 
Pass: Batch: 4.355395ms GPU, 1.72s total GPU, 1.72s total wall, 396x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174523ms GPU, 0.203748ms CPU, 0.05s total GPU, 0.08s total wall, 306x 
Pass: Batch: 0.155234ms GPU, 1.50s total GPU, 1.50s total wall, 9669x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174587ms GPU, 0.203245ms CPU, 0.07s total GPU, 0.10s total wall, 408x 
Pass: Batch: 0.154907ms GPU, 1.48s total GPU, 1.48s total wall, 9573x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437702ms GPU, 0.498152ms CPU, 0.16s total GPU, 0.20s total wall, 372x 
Pass: Batch: 0.426482ms GPU, 0.52s total GPU, 0.52s total wall, 1214x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.576145ms GPU, 1.636958ms CPU, 0.84s total GPU, 0.90s total wall, 534x 
Pass: Batch: 1.559383ms GPU, 0.83s total GPU, 0.83s total wall, 534x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.884535ms GPU, 7.945594ms CPU, 2.49s total GPU, 2.53s total wall, 316x 
Pass: Batch: 7.888378ms GPU, 2.49s total GPU, 2.49s total wall, 316x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437813ms GPU, 0.497360ms CPU, 0.16s total GPU, 0.20s total wall, 366x 
Pass: Batch: 0.426377ms GPU, 0.52s total GPU, 0.52s total wall, 1218x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.575647ms GPU, 1.637538ms CPU, 0.59s total GPU, 0.63s total wall, 372x 
Pass: Batch: 1.559010ms GPU, 0.58s total GPU, 0.58s total wall, 372x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.886274ms GPU, 7.947330ms CPU, 2.98s total GPU, 3.03s total wall, 378x 
Pass: Batch: 7.890540ms GPU, 2.98s total GPU, 2.98s total wall, 378x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437894ms GPU, 0.498196ms CPU, 0.17s total GPU, 0.21s total wall, 382x 
Pass: Batch: 0.426448ms GPU, 0.52s total GPU, 0.52s total wall, 1224x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.575469ms GPU, 1.636445ms CPU, 0.54s total GPU, 0.58s total wall, 342x 
Pass: Batch: 1.559247ms GPU, 0.53s total GPU, 0.53s total wall, 342x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.886058ms GPU, 7.947165ms CPU, 3.44s total GPU, 3.49s total wall, 436x 
Pass: Batch: 7.889272ms GPU, 3.44s total GPU, 3.44s total wall, 436x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.449259ms GPU, 1.509343ms CPU, 0.57s total GPU, 0.61s total wall, 390x 
Pass: Batch: 1.422412ms GPU, 0.55s total GPU, 0.55s total wall, 390x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441920ms GPU, 1.502501ms CPU, 0.47s total GPU, 0.51s total wall, 328x 
Pass: Batch: 1.415810ms GPU, 0.52s total GPU, 0.52s total wall, 370x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.410239ms GPU, 0.463457ms CPU, 0.17s total GPU, 0.22s total wall, 426x 
Pass: Batch: 0.386882ms GPU, 0.52s total GPU, 0.52s total wall, 1342x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.492998ms GPU, 1.547597ms CPU, 0.46s total GPU, 0.49s total wall, 306x 
Pass: Batch: 1.479750ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.375132ms GPU, 7.429088ms CPU, 2.79s total GPU, 2.83s total wall, 378x 
Pass: Batch: 7.377684ms GPU, 2.79s total GPU, 2.79s total wall, 378x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.422386ms GPU, 1.475904ms CPU, 0.44s total GPU, 0.47s total wall, 306x 
Pass: Batch: 1.399386ms GPU, 0.52s total GPU, 0.52s total wall, 371x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.284855ms GPU, 10.339222ms CPU, 3.35s total GPU, 3.39s total wall, 326x 
Pass: Batch: 10.241803ms GPU, 3.34s total GPU, 3.34s total wall, 326x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.173577ms GPU, 81.229510ms CPU, 15.02s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.108031ms GPU, 15.00s total GPU, 15.01s total wall, 185x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415343ms GPU, 1.468738ms CPU, 0.58s total GPU, 0.63s total wall, 412x 
Pass: Batch: 1.392936ms GPU, 0.57s total GPU, 0.57s total wall, 412x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.283862ms GPU, 10.338064ms CPU, 4.03s total GPU, 4.07s total wall, 392x 
Pass: Batch: 10.241194ms GPU, 4.01s total GPU, 4.01s total wall, 392x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.178259ms GPU, 81.233723ms CPU, 15.02s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.114622ms GPU, 15.01s total GPU, 15.01s total wall, 185x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415082ms GPU, 1.468746ms CPU, 0.49s total GPU, 0.53s total wall, 346x 
Pass: Batch: 1.393227ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415238ms GPU, 1.468837ms CPU, 0.48s total GPU, 0.52s total wall, 340x 
Pass: Batch: 1.393283ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.358216ms GPU, 1.383719ms CPU, 0.41s total GPU, 0.44s total wall, 304x 
Pass: Batch: 1.336407ms GPU, 0.52s total GPU, 0.52s total wall, 388x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.490210ms GPU, 10.514209ms CPU, 3.55s total GPU, 3.57s total wall, 338x 
Pass: Batch: 10.469658ms GPU, 3.54s total GPU, 3.54s total wall, 338x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.292825ms GPU, 81.317067ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.260770ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.352949ms GPU, 1.378112ms CPU, 0.59s total GPU, 0.62s total wall, 436x 
Pass: Batch: 1.330932ms GPU, 0.58s total GPU, 0.58s total wall, 436x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.449009ms GPU, 10.473524ms CPU, 3.49s total GPU, 3.52s total wall, 334x 
Pass: Batch: 10.427649ms GPU, 3.48s total GPU, 3.48s total wall, 334x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.282595ms GPU, 81.307226ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.250804ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353254ms GPU, 1.378662ms CPU, 0.45s total GPU, 0.47s total wall, 332x 
Pass: Batch: 1.331013ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.449908ms GPU, 10.474048ms CPU, 3.72s total GPU, 3.75s total wall, 356x 
Pass: Batch: 10.429155ms GPU, 3.71s total GPU, 3.71s total wall, 356x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.294314ms GPU, 81.319514ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.252327ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.352461ms GPU, 1.377022ms CPU, 0.63s total GPU, 0.67s total wall, 468x 
Pass: Batch: 1.330778ms GPU, 0.62s total GPU, 0.62s total wall, 468x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353305ms GPU, 1.378422ms CPU, 0.47s total GPU, 0.49s total wall, 346x 
Pass: Batch: 1.331044ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312395ms GPU, 1.331919ms CPU, 0.43s total GPU, 0.45s total wall, 326x 
Pass: Batch: 1.307658ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.320064ms GPU, 10.337299ms CPU, 5.53s total GPU, 5.57s total wall, 536x 
Pass: Batch: 10.317241ms GPU, 5.53s total GPU, 5.53s total wall, 536x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 80.780188ms GPU, 80.798548ms CPU, 15.03s total GPU, 15.04s total wall, 186x 
Pass: Batch: 80.765322ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312291ms GPU, 1.331705ms CPU, 0.44s total GPU, 0.46s total wall, 336x 
Pass: Batch: 1.307830ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.321291ms GPU, 10.338486ms CPU, 3.43s total GPU, 3.45s total wall, 332x 
Pass: Batch: 10.317102ms GPU, 3.43s total GPU, 3.43s total wall, 332x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 80.774997ms GPU, 80.793120ms CPU, 15.02s total GPU, 15.04s total wall, 186x 
Pass: Batch: 80.768335ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312546ms GPU, 1.331581ms CPU, 0.45s total GPU, 0.48s total wall, 346x 
Pass: Batch: 1.307826ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.321125ms GPU, 10.338175ms CPU, 3.14s total GPU, 3.16s total wall, 304x 
Pass: Batch: 10.316955ms GPU, 3.14s total GPU, 3.14s total wall, 304x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 80.777915ms GPU, 80.796232ms CPU, 15.02s total GPU, 15.04s total wall, 186x 
Pass: Batch: 80.776688ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312420ms GPU, 1.331777ms CPU, 0.55s total GPU, 0.58s total wall, 416x 
Pass: Batch: 1.307852ms GPU, 0.54s total GPU, 0.54s total wall, 416x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312549ms GPU, 1.331509ms CPU, 0.41s total GPU, 0.43s total wall, 314x 
Pass: Batch: 1.307897ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.280388ms GPU, 1.291442ms CPU, 1.29s total GPU, 1.34s total wall, 1006x 
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.741252ms GPU, 3.751768ms CPU, 4.47s total GPU, 4.53s total wall, 1194x 
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 11.578177ms GPU, 11.589026ms CPU, 14.94s total GPU, 15.01s total wall, 1290x 
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.639627ms GPU, 1.650315ms CPU, 1.59s total GPU, 1.64s total wall, 970x 
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.849358ms GPU, 2.860248ms CPU, 3.18s total GPU, 3.24s total wall, 1116x 
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.247653ms GPU, 5.259038ms CPU, 8.93s total GPU, 9.03s total wall, 1702x 
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.880887ms GPU, 3.892569ms CPU, 4.39s total GPU, 4.45s total wall, 1132x 
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.718234ms GPU, 6.743183ms CPU, 2.46s total GPU, 2.48s total wall, 366x 
Pass: Batch: 6.761032ms GPU, 2.47s total GPU, 2.47s total wall, 366x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.759498ms GPU, 6.784485ms CPU, 2.64s total GPU, 2.66s total wall, 390x 
Pass: Batch: 6.814829ms GPU, 2.66s total GPU, 2.66s total wall, 390x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 7.060258ms GPU, 7.085513ms CPU, 2.36s total GPU, 2.38s total wall, 334x 
Pass: Batch: 7.104148ms GPU, 2.37s total GPU, 2.37s total wall, 334x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 7.973154ms GPU, 7.998382ms CPU, 2.65s total GPU, 2.67s total wall, 332x 
Pass: Batch: 7.968390ms GPU, 2.65s total GPU, 2.65s total wall, 332x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 10.016102ms GPU, 10.041263ms CPU, 3.27s total GPU, 3.29s total wall, 326x 
Pass: Batch: 10.021053ms GPU, 3.27s total GPU, 3.27s total wall, 326x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 12.277834ms GPU, 12.303189ms CPU, 3.93s total GPU, 3.95s total wall, 320x 
Pass: Batch: 12.281630ms GPU, 3.93s total GPU, 3.93s total wall, 320x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 27.466447ms GPU, 27.491810ms CPU, 14.97s total GPU, 15.01s total wall, 545x 
Pass: Batch: 27.527295ms GPU, 15.00s total GPU, 15.00s total wall, 545x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.856378ms GPU, 11.878575ms CPU, 3.82s total GPU, 3.84s total wall, 322x 
Pass: Batch: 11.851392ms GPU, 3.82s total GPU, 3.82s total wall, 322x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.876130ms GPU, 11.898766ms CPU, 3.82s total GPU, 3.85s total wall, 322x 
Pass: Batch: 11.872795ms GPU, 3.82s total GPU, 3.82s total wall, 322x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 12.000522ms GPU, 12.022838ms CPU, 3.96s total GPU, 3.98s total wall, 330x 
Pass: Batch: 12.001805ms GPU, 3.96s total GPU, 3.96s total wall, 330x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.228219ms GPU, 18.250386ms CPU, 6.34s total GPU, 6.37s total wall, 348x 
Pass: Batch: 18.225398ms GPU, 6.34s total GPU, 6.34s total wall, 348x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 39.793120ms GPU, 39.815734ms CPU, 15.00s total GPU, 15.03s total wall, 377x 
Pass: Batch: 39.780919ms GPU, 15.00s total GPU, 15.00s total wall, 377x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 50.277338ms GPU, 50.300100ms CPU, 14.98s total GPU, 15.00s total wall, 298x 
Pass: Batch: 50.268573ms GPU, 14.98s total GPU, 14.98s total wall, 298x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 47.937751ms GPU, 47.960405ms CPU, 15.00s total GPU, 15.02s total wall, 313x 
Pass: Batch: 47.958001ms GPU, 15.01s total GPU, 15.01s total wall, 313x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.003360ms GPU, 1.039722ms CPU, 0.39s total GPU, 0.42s total wall, 384x 
Pass: Batch: 0.994166ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002785ms GPU, 1.038753ms CPU, 0.36s total GPU, 0.40s total wall, 362x 
Pass: Batch: 0.994055ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002434ms GPU, 1.038761ms CPU, 0.41s total GPU, 0.45s total wall, 408x 
Pass: Batch: 0.994198ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.004551ms GPU, 1.040659ms CPU, 0.31s total GPU, 0.34s total wall, 310x 
Pass: Batch: 0.996833ms GPU, 0.52s total GPU, 0.52s total wall, 519x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.006224ms GPU, 1.042098ms CPU, 0.40s total GPU, 0.44s total wall, 398x 
Pass: Batch: 0.997638ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.993199ms GPU, 1.029314ms CPU, 0.50s total GPU, 0.55s total wall, 506x 
Pass: Batch: 0.985158ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.744148ms GPU, 3.780037ms CPU, 1.36s total GPU, 1.39s total wall, 362x 
Pass: Batch: 3.734732ms GPU, 1.35s total GPU, 1.35s total wall, 362x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.749848ms GPU, 0.779801ms CPU, 0.23s total GPU, 0.26s total wall, 312x 
Pass: Batch: 0.746637ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.750159ms GPU, 0.780061ms CPU, 0.30s total GPU, 0.33s total wall, 398x 
Pass: Batch: 0.746837ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.750144ms GPU, 0.780093ms CPU, 0.30s total GPU, 0.33s total wall, 396x 
Pass: Batch: 0.747222ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.751169ms GPU, 0.781132ms CPU, 0.31s total GPU, 0.34s total wall, 410x 
Pass: Batch: 0.747194ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.750825ms GPU, 0.780603ms CPU, 0.36s total GPU, 0.40s total wall, 482x 
Pass: Batch: 0.746315ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.735846ms GPU, 0.765721ms CPU, 0.24s total GPU, 0.27s total wall, 332x 
Pass: Batch: 0.728414ms GPU, 0.52s total GPU, 0.52s total wall, 711x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.799002ms GPU, 2.828538ms CPU, 1.43s total GPU, 1.48s total wall, 512x 
Pass: Batch: 2.786860ms GPU, 1.43s total GPU, 1.43s total wall, 512x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.494951ms GPU, 1.549029ms CPU, 0.48s total GPU, 0.52s total wall, 322x 
Pass: Batch: 1.480550ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.494531ms GPU, 1.548662ms CPU, 0.47s total GPU, 0.50s total wall, 314x 
Pass: Batch: 1.480745ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.494443ms GPU, 1.548217ms CPU, 0.48s total GPU, 0.52s total wall, 324x 
Pass: Batch: 1.480305ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.495988ms GPU, 1.550007ms CPU, 0.69s total GPU, 0.73s total wall, 458x 
Pass: Batch: 1.482066ms GPU, 0.68s total GPU, 0.68s total wall, 458x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.122072ms GPU, 1.176672ms CPU, 0.37s total GPU, 0.41s total wall, 334x 
Pass: Batch: 1.108465ms GPU, 0.52s total GPU, 0.52s total wall, 470x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.103069ms GPU, 1.156148ms CPU, 0.37s total GPU, 0.41s total wall, 338x 
Pass: Batch: 1.089832ms GPU, 0.52s total GPU, 0.52s total wall, 478x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.442282ms GPU, 5.496290ms CPU, 1.76s total GPU, 1.80s total wall, 324x 
Pass: Batch: 5.426293ms GPU, 1.76s total GPU, 1.76s total wall, 324x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.383652ms GPU, 10.400732ms CPU, 6.42s total GPU, 6.46s total wall, 618x 
Pass: Batch: 10.358678ms GPU, 6.40s total GPU, 6.40s total wall, 618x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363136ms GPU, 10.380305ms CPU, 3.27s total GPU, 3.30s total wall, 316x 
Pass: Batch: 10.359552ms GPU, 3.27s total GPU, 3.27s total wall, 316x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363352ms GPU, 10.380547ms CPU, 3.27s total GPU, 3.30s total wall, 316x 
Pass: Batch: 10.359604ms GPU, 3.27s total GPU, 3.27s total wall, 316x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363928ms GPU, 10.381010ms CPU, 3.88s total GPU, 3.90s total wall, 374x 
Pass: Batch: 10.360219ms GPU, 3.87s total GPU, 3.87s total wall, 374x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363664ms GPU, 10.380789ms CPU, 3.36s total GPU, 3.38s total wall, 324x 
Pass: Batch: 10.359486ms GPU, 3.36s total GPU, 3.36s total wall, 324x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363867ms GPU, 10.380994ms CPU, 3.44s total GPU, 3.46s total wall, 332x 
Pass: Batch: 10.360163ms GPU, 3.44s total GPU, 3.44s total wall, 332x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 41.396593ms GPU, 41.413950ms CPU, 14.99s total GPU, 15.01s total wall, 362x 
Pass: Batch: 41.392908ms GPU, 14.98s total GPU, 14.98s total wall, 362x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1042x | 288.238 us | 6.15% | 278.019 us | 6.46% |   7.724T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1036x |   1.094 ms | 1.65% |   1.084 ms | 1.71% |  15.847T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1080x |   6.384 ms | 1.21% |   6.374 ms | 1.22% |  21.563T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    992x | 282.905 us | 5.44% | 272.492 us | 5.79% |   7.881T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    994x |   1.093 ms | 2.04% |   1.082 ms | 2.10% |  15.871T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1104x |   6.413 ms | 1.24% |   6.403 ms | 1.24% |  21.465T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    912x | 282.788 us | 5.31% | 272.529 us | 5.63% |   7.880T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1074x |   1.080 ms | 1.32% |   1.069 ms | 1.33% |  16.064T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1176x |   6.377 ms | 1.21% |   6.367 ms | 1.21% |  21.588T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    398x |  37.664 ms | 0.41% |  37.654 ms | 0.41% |  57.031G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    383x |  39.152 ms | 0.41% |  39.142 ms | 0.41% |  54.863G |         |            |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    640x | 268.692 us | 0.84% | 259.551 us | 0.80% |   8.274T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    990x |   1.047 ms | 1.24% |   1.038 ms | 1.25% |  16.550T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    924x |   6.164 ms | 1.39% |   6.154 ms | 1.39% |  22.332T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    722x | 267.468 us | 0.87% | 258.329 us | 0.84% |   8.313T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    922x |   1.048 ms | 1.25% |   1.039 ms | 1.26% |  16.537T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    980x |   6.182 ms | 1.39% |   6.172 ms | 1.39% |  22.267T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    564x | 266.737 us | 0.79% | 257.645 us | 0.75% |   8.335T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    888x |   1.046 ms | 1.24% |   1.037 ms | 1.25% |  16.565T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    992x |   6.162 ms | 1.34% |   6.153 ms | 1.35% |  22.336T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    471x |  31.862 ms | 0.29% |  31.852 ms | 0.29% |  67.421G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    452x |  33.160 ms | 0.28% |  33.151 ms | 0.28% |  64.779G |         |            |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    536x | 925.804 us | 1.47% | 901.717 us | 1.49% |   2.382T |    557x | 924.564 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    364x |   6.861 ms | 1.66% |   6.835 ms | 1.72% |   2.513T |    364x |   6.867 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    275x |  54.614 ms | 0.80% |  54.588 ms | 0.81% |   2.518T |    275x |  54.653 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    508x | 923.163 us | 1.41% | 897.943 us | 1.45% |   2.392T |    554x | 923.608 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    390x |   6.855 ms | 1.65% |   6.830 ms | 1.66% |   2.515T |    390x |   6.864 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    275x |  54.607 ms | 0.79% |  54.582 ms | 0.79% |   2.518T |    275x |  54.635 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    566x | 924.634 us | 1.46% | 899.613 us | 1.46% |   2.387T |    566x | 922.871 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    352x |   6.847 ms | 1.71% |   6.822 ms | 1.72% |   2.518T |    352x |   6.853 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    275x |  54.529 ms | 0.79% |  54.503 ms | 0.79% |   2.522T |    275x |  54.590 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    378x |   3.957 ms | 0.28% |   3.932 ms | 0.28% | 546.129G |    378x |   3.916 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    330x |   4.342 ms | 0.28% |   4.317 ms | 0.27% | 497.481G |    330x |   4.301 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    470x |   1.673 ms | 0.49% |   1.651 ms | 0.50% |   1.301T |    470x |   1.646 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    310x |  11.903 ms | 0.79% |  11.880 ms | 0.79% |   1.446T |    310x |  11.878 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    161x |  93.275 ms | 0.26% |  93.252 ms | 0.26% |   1.474T |    161x |  93.231 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    546x |   1.673 ms | 0.61% |   1.651 ms | 0.50% |   1.301T |    546x |   1.645 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    316x |  11.898 ms | 0.78% |  11.876 ms | 0.78% |   1.447T |    316x |  11.873 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    161x |  93.276 ms | 0.27% |  93.253 ms | 0.27% |   1.474T |    161x |  93.303 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    530x |   1.671 ms | 0.50% |   1.649 ms | 0.50% |   1.302T |    530x |   1.644 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    312x |  11.891 ms | 0.80% |  11.869 ms | 0.81% |   1.447T |    312x |  11.868 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    161x |  93.155 ms | 0.26% |  93.133 ms | 0.27% |   1.476T |    161x |  93.141 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    434x |   8.095 ms | 0.17% |   8.073 ms | 0.17% | 266.004G |    434x |   8.058 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    670x |   8.922 ms | 0.13% |   8.900 ms | 0.13% | 241.283G |    670x |   8.884 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |     96x |   1.303 ms | 0.21% |   1.287 ms | 0.15% |   1.669T |    408x |   1.284 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    356x |   9.153 ms | 0.02% |   9.136 ms | 0.02% |   1.880T |    356x |   9.135 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    212x |  70.829 ms | 0.01% |  70.812 ms | 0.01% |   1.941T |    212x |  70.812 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    214x |   1.302 ms | 0.17% |   1.285 ms | 0.17% |   1.671T |    407x |   1.285 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    394x |   9.153 ms | 0.08% |   9.137 ms | 0.08% |   1.880T |    394x |   9.137 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    212x |  70.829 ms | 0.04% |  70.812 ms | 0.04% |   1.941T |    212x |  70.814 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    354x |   1.296 ms | 0.13% |   1.280 ms | 0.09% |   1.678T |    409x |   1.278 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    430x |   9.107 ms | 0.03% |   9.091 ms | 0.02% |   1.890T |    430x |   9.089 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.472 ms | 0.01% |  70.455 ms | 0.01% |   1.951T |    213x |  70.453 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    310x |   1.296 ms | 0.13% |   1.280 ms | 0.09% |   1.678T |    410x |   1.278 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    342x |   1.296 ms | 0.12% |   1.280 ms | 0.08% |   1.678T |    410x |   1.278 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    306x | 417.722 us | 0.77% | 375.507 us | 0.26% |   5.719T |   1437x | 359.729 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    508x |   1.580 ms | 0.27% |   1.538 ms | 0.21% |  11.167T |    508x |   1.536 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    396x |   7.884 ms | 0.13% |   7.842 ms | 0.12% |  17.527T |    396x |   7.843 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    902x | 417.751 us | 0.68% | 376.670 us | 0.25% |   5.701T |   1432x | 360.938 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    486x |   1.589 ms | 0.24% |   1.547 ms | 0.16% |  11.109T |    486x |   1.537 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    406x |   7.888 ms | 0.11% |   7.846 ms | 0.10% |  17.516T |    406x |   7.849 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    340x | 417.318 us | 0.57% | 376.488 us | 0.23% |   5.704T |   1427x | 361.097 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    340x |   1.589 ms | 0.27% |   1.547 ms | 0.17% |  11.105T |    341x |   1.537 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    342x |   7.892 ms | 0.12% |   7.851 ms | 0.12% |  17.507T |    342x |   7.853 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    590x | 417.752 us | 0.73% | 376.740 us | 0.27% |   5.700T |   1418x | 361.512 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    444x | 417.612 us | 0.69% | 376.504 us | 0.28% |   5.704T |   1429x | 361.577 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    394x | 311.217 us | 0.91% | 270.687 us | 0.37% |   7.933T |   1997x | 255.777 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    336x |   1.129 ms | 0.26% |   1.087 ms | 0.18% |  15.805T |    485x |   1.075 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    360x |   6.059 ms | 0.16% |   6.017 ms | 0.15% |  22.842T |    360x |   6.024 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    360x | 312.297 us | 0.83% | 271.230 us | 0.27% |   7.918T |   2013x | 255.944 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    336x |   1.131 ms | 0.37% |   1.088 ms | 0.20% |  15.797T |    485x |   1.075 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    474x |   6.064 ms | 0.14% |   6.023 ms | 0.14% |  22.820T |    474x |   6.042 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    502x | 312.609 us | 0.96% | 271.287 us | 0.23% |   7.916T |   2006x | 256.083 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    338x |   1.130 ms | 0.27% |   1.088 ms | 0.18% |  15.792T |    486x |   1.075 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    326x |   6.070 ms | 0.78% |   6.026 ms | 0.14% |  22.808T |    326x |   6.047 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    314x | 312.411 us | 0.81% | 271.661 us | 0.27% |   7.905T |   1988x | 256.481 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    516x | 312.248 us | 0.97% | 271.588 us | 0.24% |   7.907T |   2007x | 256.340 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |     10x | 241.717 us | 0.70% | 203.776 us | 0.00% |  10.538T |   2694x | 189.640 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    400x | 873.876 us | 0.38% | 837.864 us | 0.23% |  20.504T |    628x | 826.655 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    388x |   4.932 ms | 0.74% |   4.897 ms | 0.75% |  28.067T |    388x |   4.953 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    354x | 238.792 us | 0.97% | 203.201 us | 0.46% |  10.568T |   2689x | 189.309 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    364x | 874.803 us | 0.35% | 838.368 us | 0.23% |  20.492T |    627x | 827.051 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    404x |   4.939 ms | 0.76% |   4.904 ms | 0.76% |  28.028T |    404x |   4.959 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    306x | 238.535 us | 1.16% | 203.245 us | 0.44% |  10.566T |   2697x | 189.348 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    396x | 874.746 us | 0.34% | 838.324 us | 0.21% |  20.493T |    627x | 827.101 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    436x |   4.945 ms | 0.77% |   4.909 ms | 0.78% |  27.996T |    436x |   4.963 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    370x | 239.073 us | 1.09% | 203.434 us | 0.38% |  10.556T |   2684x | 189.334 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    318x | 239.303 us | 1.14% | 203.509 us | 0.36% |  10.552T |   2690x | 189.091 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    330x | 382.348 us | 0.60% | 347.894 us | 0.24% |   6.173T |   1561x | 327.268 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    336x |   1.495 ms | 0.24% |   1.459 ms | 0.17% |  11.775T |    359x |   1.451 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    364x |   7.429 ms | 0.13% |   7.394 ms | 0.13% |  18.589T |    364x |   7.400 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    320x | 383.415 us | 0.66% | 348.327 us | 0.25% |   6.165T |   1572x | 327.756 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    360x |   1.497 ms | 0.24% |   1.462 ms | 0.17% |  11.753T |    360x |   1.454 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    384x |   7.441 ms | 0.15% |   7.405 ms | 0.15% |  18.560T |    384x |   7.411 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    338x | 383.801 us | 0.64% | 348.222 us | 0.24% |   6.167T |   1560x | 327.593 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    580x |   1.500 ms | 0.65% |   1.464 ms | 0.17% |  11.737T |    580x |   1.456 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    436x |   7.459 ms | 0.15% |   7.424 ms | 0.15% |  18.513T |    436x |   7.432 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    304x | 383.726 us | 0.61% | 348.662 us | 0.23% |   6.159T |   1562x | 327.641 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    302x | 384.007 us | 1.14% | 348.560 us | 0.22% |   6.161T |   4524x | 327.559 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    392x | 277.232 us | 0.95% | 243.048 us | 0.28% |   8.836T |   2285x | 221.027 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    310x |   1.036 ms | 0.27% |   1.000 ms | 0.17% |  17.175T |    525x | 990.454 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    440x |   5.630 ms | 0.46% |   5.594 ms | 0.46% |  24.567T |    440x |   5.642 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    322x | 278.361 us | 0.89% | 243.345 us | 0.32% |   8.825T |   2271x | 221.365 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    368x |   1.038 ms | 0.29% |   1.002 ms | 0.17% |  17.141T |    522x | 992.672 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    452x |   5.607 ms | 0.37% |   5.572 ms | 0.37% |  24.667T |    452x |   5.616 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    388x | 277.727 us | 0.95% | 243.229 us | 0.31% |   8.829T |   2273x | 221.310 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    324x |   1.040 ms | 0.29% |   1.004 ms | 0.17% |  17.104T |    522x | 994.918 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    422x |   5.648 ms | 0.45% |   5.613 ms | 0.45% |  24.488T |    422x |   5.664 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    384x | 278.088 us | 0.82% | 243.593 us | 0.35% |   8.816T |   2278x | 221.429 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    382x | 277.711 us | 0.80% | 243.452 us | 0.34% |   8.821T |   2277x | 221.400 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    356x | 203.721 us | 1.09% | 174.471 us | 0.38% |  12.309T |   9642x | 155.574 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    498x | 779.238 us | 0.34% | 749.156 us | 0.23% |  22.932T |    694x | 744.777 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    398x |   4.514 ms | 1.18% |   4.485 ms | 1.19% |  30.647T |    398x |   4.541 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    344x | 201.957 us | 3.23% | 172.723 us | 0.40% |  12.433T |   9759x | 152.462 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    350x | 747.108 us | 0.32% | 717.432 us | 0.20% |  23.946T |    730x | 708.984 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    536x |   4.028 ms | 0.29% |   3.998 ms | 0.19% |  34.376T |    536x |   4.001 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    312x | 202.842 us | 0.98% | 174.323 us | 0.38% |  12.319T |   9615x | 155.197 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    304x | 771.378 us | 0.32% | 741.473 us | 0.20% |  23.170T |    706x | 734.015 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    396x |   4.342 ms | 0.81% |   4.312 ms | 0.82% |  31.870T |    396x |   4.355 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    306x | 203.748 us | 1.00% | 174.523 us | 0.39% |  12.305T |   9669x | 155.234 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    408x | 203.245 us | 0.99% | 174.587 us | 0.37% |  12.300T |   9573x | 154.907 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    372x | 498.152 us | 0.95% | 437.702 us | 0.25% |   4.906T |   1214x | 426.482 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    534x |   1.637 ms | 0.28% |   1.576 ms | 0.13% |  10.900T |    534x |   1.559 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    316x |   7.946 ms | 0.11% |   7.885 ms | 0.10% |  17.431T |    316x |   7.888 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    366x | 497.360 us | 0.87% | 437.813 us | 0.24% |   4.905T |   1218x | 426.377 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    372x |   1.638 ms | 0.35% |   1.576 ms | 0.13% |  10.903T |    372x |   1.559 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    378x |   7.947 ms | 0.12% |   7.886 ms | 0.11% |  17.428T |    378x |   7.891 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    382x | 498.196 us | 0.81% | 437.894 us | 0.22% |   4.904T |   1224x | 426.448 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    342x |   1.636 ms | 0.38% |   1.575 ms | 0.13% |  10.905T |    342x |   1.559 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    436x |   7.947 ms | 0.12% |   7.886 ms | 0.11% |  17.428T |    436x |   7.889 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    390x |   1.509 ms | 0.32% |   1.449 ms | 0.09% |   1.482T |    390x |   1.422 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    328x |   1.503 ms | 0.32% |   1.442 ms | 0.09% |   1.489T |    370x |   1.416 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    426x | 463.457 us | 0.80% | 410.239 us | 0.29% |   5.235T |   1342x | 386.882 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    306x |   1.548 ms | 0.26% |   1.493 ms | 0.15% |  11.507T |    353x |   1.480 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    378x |   7.429 ms | 0.13% |   7.375 ms | 0.12% |  18.635T |    378x |   7.378 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             8095941 |     6.22e-16 |    9.63e-01 |   2147483648 |    306x |   1.476 ms | 0.28% |   1.422 ms | 0.10% |   1.510T |    371x |   1.399 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5359117 |     1.34e-15 |    2.51e+00 |  17179869184 |    326x |  10.339 ms | 0.04% |  10.285 ms | 0.01% |   1.670T |    326x |  10.242 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.08e-15 |    2.67e+00 | 137438953472 |    185x |  81.230 ms | 0.01% |  81.174 ms | 0.01% |   1.693T |    185x |  81.108 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           201202399 |     6.22e-16 |    9.21e-01 |   2147483648 |    412x |   1.469 ms | 0.26% |   1.415 ms | 0.11% |   1.517T |    412x |   1.393 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            60174102 |     1.34e-15 |    2.34e+00 |  17179869184 |    392x |  10.338 ms | 0.04% |  10.284 ms | 0.02% |   1.671T |    392x |  10.241 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.08e-15 |    2.61e+00 | 137438953472 |    185x |  81.234 ms | 0.01% |  81.178 ms | 0.01% |   1.693T |    185x |  81.115 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    346x |   1.469 ms | 0.29% |   1.415 ms | 0.18% |   1.518T |    373x |   1.393 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    340x |   1.469 ms | 0.27% |   1.415 ms | 0.16% |   1.517T |    374x |   1.393 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    304x |   1.384 ms | 0.19% |   1.358 ms | 0.14% |   1.581T |    388x |   1.336 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    338x |  10.514 ms | 0.06% |  10.490 ms | 0.06% |   1.638T |    338x |  10.470 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.317 ms | 0.01% |  81.293 ms | 0.01% |   1.691T |    185x |  81.261 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    436x |   1.378 ms | 0.16% |   1.353 ms | 0.09% |   1.587T |    436x |   1.331 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    334x |  10.474 ms | 0.10% |  10.449 ms | 0.03% |   1.644T |    334x |  10.428 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    185x |  81.307 ms | 0.01% |  81.283 ms | 0.01% |   1.691T |    185x |  81.251 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    332x |   1.379 ms | 0.15% |   1.353 ms | 0.10% |   1.587T |    394x |   1.331 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    356x |  10.474 ms | 0.03% |  10.450 ms | 0.03% |   1.644T |    356x |  10.429 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.320 ms | 0.01% |  81.294 ms | 0.01% |   1.691T |    185x |  81.252 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    468x |   1.377 ms | 0.16% |   1.352 ms | 0.09% |   1.588T |    468x |   1.331 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    346x |   1.378 ms | 0.16% |   1.353 ms | 0.10% |   1.587T |    393x |   1.331 ms |
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    326x |   1.332 ms | 0.18% |   1.312 ms | 0.09% |   1.636T |    398x |   1.308 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    536x |  10.337 ms | 0.02% |  10.320 ms | 0.02% |   1.665T |    536x |  10.317 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  80.799 ms | 0.01% |  80.780 ms | 0.01% |   1.701T |    186x |  80.765 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    336x |   1.332 ms | 0.14% |   1.312 ms | 0.09% |   1.636T |    399x |   1.308 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    332x |  10.338 ms | 0.02% |  10.321 ms | 0.02% |   1.665T |    332x |  10.317 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    186x |  80.793 ms | 0.01% |  80.775 ms | 0.01% |   1.702T |    186x |  80.768 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    346x |   1.332 ms | 0.14% |   1.313 ms | 0.09% |   1.636T |    398x |   1.308 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    304x |  10.338 ms | 0.02% |  10.321 ms | 0.02% |   1.665T |    304x |  10.317 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  80.796 ms | 0.01% |  80.778 ms | 0.01% |   1.701T |    186x |  80.777 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    416x |   1.332 ms | 0.14% |   1.312 ms | 0.08% |   1.636T |    416x |   1.308 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    314x |   1.332 ms | 0.13% |   1.313 ms | 0.09% |   1.636T |    399x |   1.308 ms |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 5090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1006x |   1.291 ms | 1.76% |   1.280 ms | 1.81% |  13.418T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1194x |   3.752 ms | 0.35% |   3.741 ms | 0.35% |   4.592T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1290x |  11.589 ms | 0.25% |  11.578 ms | 0.25% |   1.484T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |    970x |   1.650 ms | 0.41% |   1.640 ms | 0.40% |  10.478T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1116x |   2.860 ms | 0.37% |   2.849 ms | 0.36% |   6.029T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1702x |   5.259 ms | 0.81% |   5.248 ms | 0.83% |   3.274T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1132x |   3.893 ms | 0.59% |   3.881 ms | 0.59% |  17.707T |         |            |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    366x |   6.743 ms | 1.66% |   6.718 ms | 1.67% |   2.557T |    366x |   6.761 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    390x |   6.784 ms | 1.79% |   6.759 ms | 1.80% |   2.542T |    390x |   6.815 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    334x |   7.086 ms | 1.79% |   7.060 ms | 1.79% |   2.433T |    334x |   7.104 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    332x |   7.998 ms | 0.70% |   7.973 ms | 0.71% |   2.155T |    332x |   7.968 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    326x |  10.041 ms | 0.77% |  10.016 ms | 0.77% |   1.715T |    326x |  10.021 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    320x |  12.303 ms | 0.68% |  12.278 ms | 0.68% |   1.399T |    320x |  12.282 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    545x |  27.492 ms | 0.64% |  27.466 ms | 0.64% |   2.502T |    545x |  27.527 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    322x |  11.879 ms | 0.73% |  11.856 ms | 0.73% |   1.449T |    322x |  11.851 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    322x |  11.899 ms | 0.74% |  11.876 ms | 0.74% |   1.447T |    322x |  11.873 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    330x |  12.023 ms | 0.73% |  12.001 ms | 0.73% |   1.432T |    330x |  12.002 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    348x |  18.250 ms | 0.37% |  18.228 ms | 0.37% | 942.488G |    348x |  18.225 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    377x |  39.816 ms | 0.18% |  39.793 ms | 0.18% | 431.730G |    377x |  39.781 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    298x |  50.300 ms | 0.13% |  50.277 ms | 0.13% | 341.702G |    298x |  50.269 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    313x |  47.960 ms | 0.24% |  47.938 ms | 0.24% |   1.434T |    313x |  47.958 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    384x |   1.040 ms | 0.36% |   1.003 ms | 0.21% |  17.122T |    521x | 994.166 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    362x |   1.039 ms | 0.31% |   1.003 ms | 0.21% |  17.132T |    522x | 994.055 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    408x |   1.039 ms | 0.32% |   1.002 ms | 0.20% |  17.138T |    523x | 994.198 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    310x |   1.041 ms | 0.28% |   1.005 ms | 0.20% |  17.102T |    519x | 996.833 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    398x |   1.042 ms | 0.34% |   1.006 ms | 0.23% |  17.074T |    520x | 997.638 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    506x |   1.029 ms | 0.29% | 993.199 us | 0.19% |  17.298T |    527x | 985.158 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    362x |   3.780 ms | 0.19% |   3.744 ms | 0.18% |  18.354T |    362x |   3.735 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    312x | 779.801 us | 0.36% | 749.848 us | 0.25% |  22.911T |    695x | 746.637 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    398x | 780.061 us | 0.37% | 750.159 us | 0.25% |  22.902T |    693x | 746.837 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    396x | 780.093 us | 0.33% | 750.144 us | 0.24% |  22.902T |    694x | 747.222 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    410x | 781.132 us | 0.36% | 751.169 us | 0.25% |  22.871T |    694x | 747.194 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    482x | 780.603 us | 0.35% | 750.825 us | 0.26% |  22.881T |    695x | 746.315 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    332x | 765.721 us | 0.32% | 735.846 us | 0.22% |  23.347T |    711x | 728.414 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    512x |   2.829 ms | 0.43% |   2.799 ms | 0.20% |  24.551T |    512x |   2.787 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    322x |   1.549 ms | 0.30% |   1.495 ms | 0.15% |  11.492T |    353x |   1.481 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    314x |   1.549 ms | 0.95% |   1.495 ms | 0.14% |  11.495T |    352x |   1.481 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    324x |   1.548 ms | 0.48% |   1.494 ms | 0.15% |  11.496T |    352x |   1.480 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    458x |   1.550 ms | 0.28% |   1.496 ms | 0.14% |  11.484T |    458x |   1.482 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    334x |   1.177 ms | 0.40% |   1.122 ms | 0.19% |  15.311T |    470x |   1.108 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    338x |   1.156 ms | 0.38% |   1.103 ms | 0.14% |  15.575T |    478x |   1.090 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    324x |   5.496 ms | 0.15% |   5.442 ms | 0.09% |  12.627T |    324x |   5.426 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    618x |  10.401 ms | 0.25% |  10.384 ms | 0.25% |   1.655T |    618x |  10.359 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    316x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    316x |  10.360 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    316x |  10.381 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    316x |  10.360 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    374x |  10.381 ms | 0.02% |  10.364 ms | 0.01% |   1.658T |    374x |  10.360 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    324x |  10.381 ms | 0.02% |  10.364 ms | 0.01% |   1.658T |    324x |  10.359 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    332x |  10.381 ms | 0.02% |  10.364 ms | 0.01% |   1.658T |    332x |  10.360 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    362x |  41.414 ms | 0.01% |  41.397 ms | 0.01% |   1.660T |    362x |  41.393 ms |
