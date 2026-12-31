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
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.386861ms GPU, 0.400791ms CPU, 0.35s total GPU, 0.41s total wall, 902x 
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.624972ms GPU, 1.639720ms CPU, 1.94s total GPU, 2.02s total wall, 1194x 
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 8.294149ms GPU, 8.309959ms CPU, 12.49s total GPU, 12.59s total wall, 1506x 
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.388816ms GPU, 0.403152ms CPU, 0.39s total GPU, 0.46s total wall, 994x 
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.645343ms GPU, 1.660626ms CPU, 1.79s total GPU, 1.86s total wall, 1090x 
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 8.317087ms GPU, 8.333294ms CPU, 12.64s total GPU, 12.74s total wall, 1520x 
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.391375ms GPU, 0.406310ms CPU, 0.36s total GPU, 0.43s total wall, 924x 
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.619848ms GPU, 1.634799ms CPU, 1.79s total GPU, 1.86s total wall, 1106x 
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 8.324559ms GPU, 8.340162ms CPU, 12.94s total GPU, 13.04s total wall, 1554x 
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 50.036929ms GPU, 50.055081ms CPU, 15.01s total GPU, 15.04s total wall, 300x 
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 51.693597ms GPU, 51.710994ms CPU, 14.99s total GPU, 15.01s total wall, 290x 
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.365721ms GPU, 0.379778ms CPU, 0.31s total GPU, 0.37s total wall, 842x 
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.595043ms GPU, 1.610440ms CPU, 1.53s total GPU, 1.59s total wall, 960x 
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 8.184693ms GPU, 8.200293ms CPU, 12.72s total GPU, 12.82s total wall, 1554x 
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.367612ms GPU, 0.381854ms CPU, 0.30s total GPU, 0.35s total wall, 804x 
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.588927ms GPU, 1.603746ms CPU, 1.43s total GPU, 1.49s total wall, 902x 
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 8.205924ms GPU, 8.220737ms CPU, 12.75s total GPU, 12.85s total wall, 1554x 
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.367066ms GPU, 0.381248ms CPU, 0.28s total GPU, 0.33s total wall, 758x 
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.591555ms GPU, 1.605851ms CPU, 1.95s total GPU, 2.03s total wall, 1226x 
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 8.186151ms GPU, 8.201646ms CPU, 12.34s total GPU, 12.44s total wall, 1508x 
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 41.997907ms GPU, 42.010928ms CPU, 14.99s total GPU, 15.02s total wall, 357x 
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 43.565003ms GPU, 43.577797ms CPU, 14.99s total GPU, 15.01s total wall, 344x 
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 1.353502ms GPU, 1.395006ms CPU, 0.53s total GPU, 0.57s total wall, 388x 
Pass: Batch: 1.362850ms GPU, 0.53s total GPU, 0.53s total wall, 392x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 9.489056ms GPU, 9.533537ms CPU, 4.14s total GPU, 4.18s total wall, 436x 
Pass: Batch: 9.533367ms GPU, 4.16s total GPU, 4.16s total wall, 436x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 70.547804ms GPU, 70.595429ms CPU, 15.03s total GPU, 15.05s total wall, 213x 
Pass: Batch: 70.672722ms GPU, 15.05s total GPU, 15.05s total wall, 213x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 1.369803ms GPU, 1.411783ms CPU, 1.17s total GPU, 1.27s total wall, 856x 
Pass: Batch: 1.357028ms GPU, 1.16s total GPU, 1.16s total wall, 856x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 9.488822ms GPU, 9.532857ms CPU, 4.44s total GPU, 4.48s total wall, 468x 
Pass: Batch: 9.510028ms GPU, 4.45s total GPU, 4.45s total wall, 468x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 70.582841ms GPU, 70.630771ms CPU, 15.03s total GPU, 15.05s total wall, 213x 
Pass: Batch: 70.661326ms GPU, 15.05s total GPU, 15.05s total wall, 213x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 1.365780ms GPU, 1.408448ms CPU, 1.16s total GPU, 1.26s total wall, 850x 
Pass: Batch: 1.353241ms GPU, 1.15s total GPU, 1.15s total wall, 850x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 9.496806ms GPU, 9.541468ms CPU, 5.00s total GPU, 5.04s total wall, 526x 
Pass: Batch: 9.527078ms GPU, 5.01s total GPU, 5.01s total wall, 526x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 70.583115ms GPU, 70.634953ms CPU, 15.03s total GPU, 15.06s total wall, 213x 
Pass: Batch: 70.640344ms GPU, 15.05s total GPU, 15.05s total wall, 213x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.359525ms GPU, 4.402949ms CPU, 2.23s total GPU, 2.29s total wall, 512x 
Pass: Batch: 4.319108ms GPU, 2.21s total GPU, 2.21s total wall, 512x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.764982ms GPU, 4.806177ms CPU, 1.51s total GPU, 1.54s total wall, 316x 
Pass: Batch: 4.725867ms GPU, 1.49s total GPU, 1.49s total wall, 316x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 2.459556ms GPU, 2.495448ms CPU, 1.70s total GPU, 1.77s total wall, 692x 
Pass: Batch: 2.452061ms GPU, 1.70s total GPU, 1.70s total wall, 692x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 19.184549ms GPU, 19.223583ms CPU, 14.94s total GPU, 15.01s total wall, 779x 
Pass: Batch: 19.178885ms GPU, 14.94s total GPU, 14.94s total wall, 779x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 153.723885ms GPU, 153.769789ms CPU, 15.06s total GPU, 15.07s total wall, 98x 
Pass: Batch: 153.770734ms GPU, 15.07s total GPU, 15.07s total wall, 98x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 2.463552ms GPU, 2.499954ms CPU, 1.46s total GPU, 1.52s total wall, 594x 
Pass: Batch: 2.455766ms GPU, 1.46s total GPU, 1.46s total wall, 594x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 19.225209ms GPU, 19.264340ms CPU, 12.03s total GPU, 12.09s total wall, 626x 
Pass: Batch: 19.225685ms GPU, 12.04s total GPU, 12.04s total wall, 626x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 153.635939ms GPU, 153.682816ms CPU, 15.06s total GPU, 15.07s total wall, 98x 
Pass: Batch: 153.808152ms GPU, 15.07s total GPU, 15.07s total wall, 98x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 2.457458ms GPU, 2.494277ms CPU, 1.71s total GPU, 1.78s total wall, 694x 
Pass: Batch: 2.448002ms GPU, 1.70s total GPU, 1.70s total wall, 694x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 19.214935ms GPU, 19.255414ms CPU, 9.42s total GPU, 9.46s total wall, 490x 
Pass: Batch: 19.222290ms GPU, 9.42s total GPU, 9.42s total wall, 490x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 153.720271ms GPU, 153.764274ms CPU, 15.06s total GPU, 15.07s total wall, 98x 
Pass: Batch: 153.742043ms GPU, 15.07s total GPU, 15.07s total wall, 98x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 10.129854ms GPU, 10.167288ms CPU, 3.73s total GPU, 3.77s total wall, 368x 
Pass: Batch: 10.087730ms GPU, 3.71s total GPU, 3.71s total wall, 368x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 11.168651ms GPU, 11.205430ms CPU, 4.58s total GPU, 4.62s total wall, 410x 
Pass: Batch: 11.126344ms GPU, 4.56s total GPU, 4.56s total wall, 410x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.531215ms GPU, 1.558210ms CPU, 0.54s total GPU, 0.57s total wall, 350x 
Pass: Batch: 1.527650ms GPU, 0.53s total GPU, 0.53s total wall, 350x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 12.145124ms GPU, 12.173696ms CPU, 5.13s total GPU, 5.16s total wall, 422x 
Pass: Batch: 12.142672ms GPU, 5.12s total GPU, 5.12s total wall, 422x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 97.792133ms GPU, 97.823946ms CPU, 15.06s total GPU, 15.07s total wall, 154x 
Pass: Batch: 97.791001ms GPU, 15.06s total GPU, 15.06s total wall, 154x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.526963ms GPU, 1.554881ms CPU, 0.58s total GPU, 0.62s total wall, 380x 
Pass: Batch: 1.524051ms GPU, 0.58s total GPU, 0.58s total wall, 380x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 12.110717ms GPU, 12.138101ms CPU, 4.24s total GPU, 4.27s total wall, 350x 
Pass: Batch: 12.108233ms GPU, 4.24s total GPU, 4.24s total wall, 350x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 97.445968ms GPU, 97.480278ms CPU, 15.01s total GPU, 15.02s total wall, 154x 
Pass: Batch: 97.440426ms GPU, 15.01s total GPU, 15.01s total wall, 154x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.522607ms GPU, 1.548847ms CPU, 0.49s total GPU, 0.52s total wall, 324x 
Pass: Batch: 1.519774ms GPU, 0.52s total GPU, 0.52s total wall, 344x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 12.110997ms GPU, 12.139862ms CPU, 9.86s total GPU, 9.92s total wall, 814x 
Pass: Batch: 12.108618ms GPU, 9.86s total GPU, 9.86s total wall, 814x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 97.448748ms GPU, 97.478916ms CPU, 15.01s total GPU, 15.02s total wall, 154x 
Pass: Batch: 97.440532ms GPU, 15.01s total GPU, 15.01s total wall, 154x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.522399ms GPU, 1.548906ms CPU, 0.48s total GPU, 0.51s total wall, 318x 
Pass: Batch: 1.519607ms GPU, 0.52s total GPU, 0.52s total wall, 344x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.522544ms GPU, 1.549041ms CPU, 0.66s total GPU, 0.70s total wall, 436x 
Pass: Batch: 1.519644ms GPU, 0.66s total GPU, 0.66s total wall, 436x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.438175ms GPU, 0.515505ms CPU, 0.13s total GPU, 0.18s total wall, 308x 
Pass: Batch: 0.417547ms GPU, 0.52s total GPU, 0.52s total wall, 1248x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.214530ms GPU, 2.291927ms CPU, 0.99s total GPU, 1.06s total wall, 446x 
Pass: Batch: 2.203480ms GPU, 0.98s total GPU, 0.98s total wall, 446x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.849319ms GPU, 11.929617ms CPU, 11.78s total GPU, 11.94s total wall, 994x 
Pass: Batch: 11.854070ms GPU, 11.78s total GPU, 11.78s total wall, 994x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.439625ms GPU, 0.517344ms CPU, 0.24s total GPU, 0.32s total wall, 536x 
Pass: Batch: 0.418539ms GPU, 0.52s total GPU, 0.52s total wall, 1238x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.216504ms GPU, 2.296610ms CPU, 0.87s total GPU, 0.93s total wall, 392x 
Pass: Batch: 2.205336ms GPU, 0.86s total GPU, 0.86s total wall, 392x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.862951ms GPU, 11.941298ms CPU, 8.45s total GPU, 8.56s total wall, 712x 
Pass: Batch: 11.864462ms GPU, 8.45s total GPU, 8.45s total wall, 712x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.440218ms GPU, 0.518508ms CPU, 0.20s total GPU, 0.27s total wall, 458x 
Pass: Batch: 0.418499ms GPU, 0.52s total GPU, 0.52s total wall, 1239x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 2.217143ms GPU, 2.299394ms CPU, 0.78s total GPU, 0.84s total wall, 352x 
Pass: Batch: 2.205786ms GPU, 0.78s total GPU, 0.78s total wall, 352x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 11.868605ms GPU, 11.947029ms CPU, 7.79s total GPU, 7.89s total wall, 656x 
Pass: Batch: 11.847705ms GPU, 7.77s total GPU, 7.77s total wall, 656x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.439808ms GPU, 0.516834ms CPU, 0.18s total GPU, 0.24s total wall, 412x 
Pass: Batch: 0.418536ms GPU, 0.52s total GPU, 0.52s total wall, 1238x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.439451ms GPU, 0.516930ms CPU, 0.16s total GPU, 0.21s total wall, 358x 
Pass: Batch: 0.418341ms GPU, 0.52s total GPU, 0.52s total wall, 1241x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.328971ms GPU, 0.407238ms CPU, 0.16s total GPU, 0.23s total wall, 474x 
Pass: Batch: 0.307628ms GPU, 0.52s total GPU, 0.52s total wall, 1679x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.657223ms GPU, 1.734946ms CPU, 0.87s total GPU, 0.95s total wall, 526x 
Pass: Batch: 1.646033ms GPU, 0.87s total GPU, 0.87s total wall, 526x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.342318ms GPU, 9.421737ms CPU, 9.60s total GPU, 9.77s total wall, 1028x 
Pass: Batch: 9.320746ms GPU, 9.58s total GPU, 9.58s total wall, 1028x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.330150ms GPU, 0.409728ms CPU, 0.13s total GPU, 0.19s total wall, 398x 
Pass: Batch: 0.308278ms GPU, 0.52s total GPU, 0.52s total wall, 1675x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.658590ms GPU, 1.736370ms CPU, 0.78s total GPU, 0.85s total wall, 472x 
Pass: Batch: 1.644670ms GPU, 0.78s total GPU, 0.78s total wall, 472x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.326648ms GPU, 9.406412ms CPU, 6.27s total GPU, 6.37s total wall, 672x 
Pass: Batch: 9.325691ms GPU, 6.27s total GPU, 6.27s total wall, 672x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.329938ms GPU, 0.409672ms CPU, 0.13s total GPU, 0.19s total wall, 406x 
Pass: Batch: 0.308477ms GPU, 0.52s total GPU, 0.52s total wall, 1673x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.658445ms GPU, 1.735535ms CPU, 0.57s total GPU, 0.63s total wall, 346x 
Pass: Batch: 1.644828ms GPU, 0.57s total GPU, 0.57s total wall, 346x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 9.355796ms GPU, 9.434673ms CPU, 10.55s total GPU, 10.73s total wall, 1128x 
Pass: Batch: 9.346251ms GPU, 10.54s total GPU, 10.54s total wall, 1128x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.329524ms GPU, 0.409247ms CPU, 0.26s total GPU, 0.39s total wall, 804x 
Pass: Batch: 0.309014ms GPU, 0.52s total GPU, 0.52s total wall, 1679x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.329661ms GPU, 0.409371ms CPU, 0.19s total GPU, 0.27s total wall, 570x 
Pass: Batch: 0.308815ms GPU, 0.52s total GPU, 0.52s total wall, 1685x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.255956ms GPU, 0.326022ms CPU, 0.12s total GPU, 0.19s total wall, 482x 
Pass: Batch: 0.235731ms GPU, 0.52s total GPU, 0.52s total wall, 2187x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.328355ms GPU, 1.396476ms CPU, 0.56s total GPU, 0.62s total wall, 420x 
Pass: Batch: 1.309662ms GPU, 0.55s total GPU, 0.55s total wall, 420x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.665833ms GPU, 7.734772ms CPU, 6.33s total GPU, 6.46s total wall, 826x 
Pass: Batch: 7.654115ms GPU, 6.32s total GPU, 6.32s total wall, 826x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.256087ms GPU, 0.324399ms CPU, 0.08s total GPU, 0.13s total wall, 326x 
Pass: Batch: 0.235638ms GPU, 0.51s total GPU, 0.51s total wall, 2177x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.329427ms GPU, 1.397450ms CPU, 0.76s total GPU, 0.83s total wall, 568x 
Pass: Batch: 1.310633ms GPU, 0.74s total GPU, 0.74s total wall, 568x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.660182ms GPU, 7.728617ms CPU, 4.50s total GPU, 4.59s total wall, 588x 
Pass: Batch: 7.652618ms GPU, 4.50s total GPU, 4.50s total wall, 588x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.256530ms GPU, 0.324545ms CPU, 0.08s total GPU, 0.13s total wall, 322x 
Pass: Batch: 0.236323ms GPU, 0.51s total GPU, 0.51s total wall, 2177x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 1.329446ms GPU, 1.397916ms CPU, 0.58s total GPU, 0.64s total wall, 436x 
Pass: Batch: 1.311112ms GPU, 0.57s total GPU, 0.57s total wall, 436x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 7.663599ms GPU, 7.732643ms CPU, 5.41s total GPU, 5.52s total wall, 706x 
Pass: Batch: 7.653093ms GPU, 5.40s total GPU, 5.40s total wall, 706x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.257107ms GPU, 0.325329ms CPU, 0.12s total GPU, 0.18s total wall, 454x 
Pass: Batch: 0.236878ms GPU, 0.51s total GPU, 0.51s total wall, 2170x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.256177ms GPU, 0.323902ms CPU, 0.12s total GPU, 0.19s total wall, 486x 
Pass: Batch: 0.236574ms GPU, 0.52s total GPU, 0.52s total wall, 2179x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.416158ms GPU, 0.481931ms CPU, 0.14s total GPU, 0.19s total wall, 346x 
Pass: Batch: 0.377621ms GPU, 0.51s total GPU, 0.51s total wall, 1349x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.052995ms GPU, 2.121606ms CPU, 1.29s total GPU, 1.38s total wall, 630x 
Pass: Batch: 2.042664ms GPU, 1.29s total GPU, 1.29s total wall, 630x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 10.993000ms GPU, 11.060351ms CPU, 9.89s total GPU, 10.02s total wall, 900x 
Pass: Batch: 10.983556ms GPU, 9.89s total GPU, 9.89s total wall, 900x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.416317ms GPU, 0.483409ms CPU, 0.16s total GPU, 0.21s total wall, 388x 
Pass: Batch: 0.377784ms GPU, 0.51s total GPU, 0.51s total wall, 1349x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.053312ms GPU, 2.122225ms CPU, 1.26s total GPU, 1.35s total wall, 614x 
Pass: Batch: 2.042878ms GPU, 1.25s total GPU, 1.25s total wall, 614x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 10.998457ms GPU, 11.066192ms CPU, 8.42s total GPU, 8.54s total wall, 766x 
Pass: Batch: 10.994042ms GPU, 8.42s total GPU, 8.42s total wall, 766x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.416105ms GPU, 0.483253ms CPU, 0.14s total GPU, 0.19s total wall, 342x 
Pass: Batch: 0.377478ms GPU, 0.51s total GPU, 0.51s total wall, 1352x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 2.053633ms GPU, 2.123260ms CPU, 1.11s total GPU, 1.19s total wall, 540x 
Pass: Batch: 2.043449ms GPU, 1.10s total GPU, 1.10s total wall, 540x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 10.999737ms GPU, 11.066949ms CPU, 6.51s total GPU, 6.60s total wall, 592x 
Pass: Batch: 10.991230ms GPU, 6.51s total GPU, 6.51s total wall, 592x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.414471ms GPU, 0.479939ms CPU, 0.18s total GPU, 0.24s total wall, 430x 
Pass: Batch: 0.375637ms GPU, 0.51s total GPU, 0.51s total wall, 1356x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.414590ms GPU, 0.480195ms CPU, 0.18s total GPU, 0.24s total wall, 440x 
Pass: Batch: 0.375663ms GPU, 0.51s total GPU, 0.51s total wall, 1359x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.303870ms GPU, 0.371871ms CPU, 0.13s total GPU, 0.18s total wall, 412x 
Pass: Batch: 0.264573ms GPU, 0.50s total GPU, 0.50s total wall, 1896x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.492096ms GPU, 1.558609ms CPU, 1.00s total GPU, 1.09s total wall, 668x 
Pass: Batch: 1.481337ms GPU, 0.99s total GPU, 0.99s total wall, 668x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.451738ms GPU, 8.520310ms CPU, 6.03s total GPU, 6.14s total wall, 714x 
Pass: Batch: 8.442898ms GPU, 6.03s total GPU, 6.03s total wall, 714x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.304403ms GPU, 0.372361ms CPU, 0.13s total GPU, 0.19s total wall, 440x 
Pass: Batch: 0.264794ms GPU, 0.50s total GPU, 0.50s total wall, 1896x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491325ms GPU, 1.557840ms CPU, 0.54s total GPU, 0.59s total wall, 360x 
Pass: Batch: 1.478485ms GPU, 0.53s total GPU, 0.53s total wall, 360x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.450451ms GPU, 8.518920ms CPU, 7.72s total GPU, 7.86s total wall, 914x 
Pass: Batch: 8.440432ms GPU, 7.71s total GPU, 7.71s total wall, 914x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.304459ms GPU, 0.371472ms CPU, 0.19s total GPU, 0.28s total wall, 640x 
Pass: Batch: 0.265299ms GPU, 0.50s total GPU, 0.50s total wall, 1903x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491758ms GPU, 1.557907ms CPU, 0.70s total GPU, 0.77s total wall, 472x 
Pass: Batch: 1.479899ms GPU, 0.70s total GPU, 0.70s total wall, 472x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 8.452014ms GPU, 8.519792ms CPU, 3.96s total GPU, 4.02s total wall, 468x 
Pass: Batch: 8.450488ms GPU, 3.95s total GPU, 3.96s total wall, 468x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.304384ms GPU, 0.371392ms CPU, 0.12s total GPU, 0.18s total wall, 404x 
Pass: Batch: 0.265864ms GPU, 0.50s total GPU, 0.50s total wall, 1896x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.305577ms GPU, 0.373965ms CPU, 0.11s total GPU, 0.16s total wall, 358x 
Pass: Batch: 0.266738ms GPU, 0.50s total GPU, 0.50s total wall, 1882x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.230945ms GPU, 0.286405ms CPU, 0.08s total GPU, 0.12s total wall, 350x 
Pass: Batch: 0.194141ms GPU, 1.50s total GPU, 1.50s total wall, 7707x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.163197ms GPU, 1.217454ms CPU, 0.54s total GPU, 0.59s total wall, 460x 
Pass: Batch: 1.146838ms GPU, 0.53s total GPU, 0.53s total wall, 460x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.777512ms GPU, 6.834375ms CPU, 5.27s total GPU, 5.38s total wall, 778x 
Pass: Batch: 6.781226ms GPU, 5.28s total GPU, 5.28s total wall, 778x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.229694ms GPU, 0.286117ms CPU, 0.09s total GPU, 0.14s total wall, 404x 
Pass: Batch: 0.192202ms GPU, 1.49s total GPU, 1.49s total wall, 7755x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.150316ms GPU, 1.204280ms CPU, 0.56s total GPU, 0.62s total wall, 486x 
Pass: Batch: 1.132751ms GPU, 0.55s total GPU, 0.55s total wall, 486x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.551279ms GPU, 6.608142ms CPU, 2.59s total GPU, 2.65s total wall, 396x 
Pass: Batch: 6.542569ms GPU, 2.59s total GPU, 2.59s total wall, 396x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.230005ms GPU, 0.286379ms CPU, 0.12s total GPU, 0.18s total wall, 516x 
Pass: Batch: 0.192735ms GPU, 1.49s total GPU, 1.49s total wall, 7707x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.154344ms GPU, 1.210215ms CPU, 0.39s total GPU, 0.43s total wall, 334x 
Pass: Batch: 1.137074ms GPU, 0.52s total GPU, 0.52s total wall, 458x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 6.698716ms GPU, 6.756579ms CPU, 2.93s total GPU, 2.99s total wall, 438x 
Pass: Batch: 6.707415ms GPU, 2.94s total GPU, 2.94s total wall, 438x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.229974ms GPU, 0.286616ms CPU, 0.11s total GPU, 0.18s total wall, 498x 
Pass: Batch: 0.193012ms GPU, 1.49s total GPU, 1.49s total wall, 7707x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.230061ms GPU, 0.287011ms CPU, 0.08s total GPU, 0.12s total wall, 344x 
Pass: Batch: 0.193000ms GPU, 1.49s total GPU, 1.49s total wall, 7707x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.506705ms GPU, 0.616700ms CPU, 0.17s total GPU, 0.23s total wall, 340x 
Pass: Batch: 0.487997ms GPU, 0.52s total GPU, 0.52s total wall, 1061x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.239251ms GPU, 2.347851ms CPU, 0.94s total GPU, 1.01s total wall, 418x 
Pass: Batch: 2.221228ms GPU, 0.93s total GPU, 0.93s total wall, 418x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.797606ms GPU, 11.914590ms CPU, 9.25s total GPU, 9.41s total wall, 784x 
Pass: Batch: 11.788634ms GPU, 9.24s total GPU, 9.24s total wall, 784x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.507620ms GPU, 0.618471ms CPU, 0.22s total GPU, 0.30s total wall, 434x 
Pass: Batch: 0.488278ms GPU, 0.52s total GPU, 0.52s total wall, 1064x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.239601ms GPU, 2.348954ms CPU, 1.44s total GPU, 1.56s total wall, 644x 
Pass: Batch: 2.221746ms GPU, 1.43s total GPU, 1.43s total wall, 644x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.800959ms GPU, 11.916790ms CPU, 9.28s total GPU, 9.43s total wall, 786x 
Pass: Batch: 11.786790ms GPU, 9.26s total GPU, 9.26s total wall, 786x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.507551ms GPU, 0.618384ms CPU, 0.25s total GPU, 0.34s total wall, 494x 
Pass: Batch: 0.487797ms GPU, 0.52s total GPU, 0.52s total wall, 1064x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 2.239189ms GPU, 2.348107ms CPU, 0.82s total GPU, 0.89s total wall, 368x 
Pass: Batch: 2.221084ms GPU, 0.82s total GPU, 0.82s total wall, 368x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 11.795374ms GPU, 11.908795ms CPU, 7.95s total GPU, 8.08s total wall, 674x 
Pass: Batch: 11.787803ms GPU, 7.94s total GPU, 7.95s total wall, 674x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.919657ms GPU, 2.031407ms CPU, 1.06s total GPU, 1.15s total wall, 550x 
Pass: Batch: 1.884959ms GPU, 1.04s total GPU, 1.04s total wall, 550x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.919067ms GPU, 2.031044ms CPU, 0.76s total GPU, 0.83s total wall, 396x 
Pass: Batch: 1.884602ms GPU, 0.75s total GPU, 0.75s total wall, 396x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.483325ms GPU, 0.584539ms CPU, 0.24s total GPU, 0.33s total wall, 502x 
Pass: Batch: 0.445062ms GPU, 0.51s total GPU, 0.51s total wall, 1139x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.089605ms GPU, 2.185242ms CPU, 1.21s total GPU, 1.31s total wall, 580x 
Pass: Batch: 2.075786ms GPU, 1.20s total GPU, 1.20s total wall, 580x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.941458ms GPU, 11.041086ms CPU, 6.94s total GPU, 7.05s total wall, 634x 
Pass: Batch: 10.932340ms GPU, 6.93s total GPU, 6.93s total wall, 634x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.897252ms GPU, 1.995467ms CPU, 0.61s total GPU, 0.66s total wall, 322x 
Pass: Batch: 1.857997ms GPU, 0.60s total GPU, 0.60s total wall, 322x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 14.384023ms GPU, 14.483773ms CPU, 8.72s total GPU, 8.81s total wall, 606x 
Pass: Batch: 14.316635ms GPU, 8.68s total GPU, 8.68s total wall, 606x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 113.147102ms GPU, 113.253627ms CPU, 15.05s total GPU, 15.07s total wall, 133x 
Pass: Batch: 113.078633ms GPU, 15.04s total GPU, 15.04s total wall, 133x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.894813ms GPU, 1.992829ms CPU, 0.60s total GPU, 0.66s total wall, 318x 
Pass: Batch: 1.855378ms GPU, 0.59s total GPU, 0.59s total wall, 318x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 14.336685ms GPU, 14.437186ms CPU, 5.28s total GPU, 5.34s total wall, 368x 
Pass: Batch: 14.269065ms GPU, 5.25s total GPU, 5.25s total wall, 368x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 112.805103ms GPU, 112.925874ms CPU, 15.00s total GPU, 15.03s total wall, 133x 
Pass: Batch: 112.737874ms GPU, 14.99s total GPU, 14.99s total wall, 133x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.887475ms GPU, 1.986387ms CPU, 0.63s total GPU, 0.69s total wall, 336x 
Pass: Batch: 1.848110ms GPU, 0.62s total GPU, 0.62s total wall, 336x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.888037ms GPU, 1.987061ms CPU, 0.72s total GPU, 0.79s total wall, 382x 
Pass: Batch: 1.849054ms GPU, 0.71s total GPU, 0.71s total wall, 382x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.780398ms GPU, 1.818029ms CPU, 0.81s total GPU, 0.86s total wall, 456x 
Pass: Batch: 1.750202ms GPU, 0.80s total GPU, 0.80s total wall, 456x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.992369ms GPU, 14.032538ms CPU, 4.98s total GPU, 5.02s total wall, 356x 
Pass: Batch: 13.963923ms GPU, 4.97s total GPU, 4.97s total wall, 356x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.960093ms GPU, 111.006791ms CPU, 15.09s total GPU, 15.10s total wall, 136x 
Pass: Batch: 110.914339ms GPU, 15.08s total GPU, 15.08s total wall, 136x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.780113ms GPU, 1.817717ms CPU, 0.63s total GPU, 0.67s total wall, 354x 
Pass: Batch: 1.749816ms GPU, 0.62s total GPU, 0.62s total wall, 354x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.991298ms GPU, 14.031889ms CPU, 7.92s total GPU, 7.98s total wall, 566x 
Pass: Batch: 13.963095ms GPU, 7.90s total GPU, 7.90s total wall, 566x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.955676ms GPU, 111.000059ms CPU, 15.09s total GPU, 15.10s total wall, 136x 
Pass: Batch: 110.914016ms GPU, 15.08s total GPU, 15.08s total wall, 136x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.780316ms GPU, 1.817595ms CPU, 0.83s total GPU, 0.88s total wall, 468x 
Pass: Batch: 1.750233ms GPU, 0.82s total GPU, 0.82s total wall, 468x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 13.991425ms GPU, 14.031843ms CPU, 7.30s total GPU, 7.36s total wall, 522x 
Pass: Batch: 13.962735ms GPU, 7.29s total GPU, 7.29s total wall, 522x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 110.955011ms GPU, 111.000134ms CPU, 15.09s total GPU, 15.10s total wall, 136x 
Pass: Batch: 110.913566ms GPU, 15.08s total GPU, 15.08s total wall, 136x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.780468ms GPU, 1.817566ms CPU, 0.93s total GPU, 0.98s total wall, 520x 
Pass: Batch: 1.750116ms GPU, 0.91s total GPU, 0.91s total wall, 520x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.780366ms GPU, 1.817792ms CPU, 0.64s total GPU, 0.68s total wall, 358x 
Pass: Batch: 1.750236ms GPU, 0.63s total GPU, 0.63s total wall, 358x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.726719ms GPU, 1.754150ms CPU, 0.64s total GPU, 0.67s total wall, 370x 
Pass: Batch: 1.723414ms GPU, 0.64s total GPU, 0.64s total wall, 370x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 13.775252ms GPU, 13.802770ms CPU, 5.26s total GPU, 5.29s total wall, 382x 
Pass: Batch: 13.772910ms GPU, 5.26s total GPU, 5.26s total wall, 382x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 110.065586ms GPU, 110.099438ms CPU, 15.08s total GPU, 15.09s total wall, 137x 
Pass: Batch: 110.062777ms GPU, 15.08s total GPU, 15.08s total wall, 137x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.727012ms GPU, 1.754439ms CPU, 1.03s total GPU, 1.08s total wall, 594x 
Pass: Batch: 1.723575ms GPU, 1.02s total GPU, 1.02s total wall, 594x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 13.769303ms GPU, 13.799413ms CPU, 6.31s total GPU, 6.35s total wall, 458x 
Pass: Batch: 13.768132ms GPU, 6.31s total GPU, 6.31s total wall, 458x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 110.050892ms GPU, 110.086405ms CPU, 15.08s total GPU, 15.09s total wall, 137x 
Pass: Batch: 110.064875ms GPU, 15.08s total GPU, 15.08s total wall, 137x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.726930ms GPU, 1.754510ms CPU, 0.56s total GPU, 0.59s total wall, 322x 
Pass: Batch: 1.723042ms GPU, 0.55s total GPU, 0.55s total wall, 322x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 13.774702ms GPU, 13.802632ms CPU, 8.54s total GPU, 8.59s total wall, 620x 
Pass: Batch: 13.774049ms GPU, 8.54s total GPU, 8.54s total wall, 620x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 110.064671ms GPU, 110.099117ms CPU, 15.08s total GPU, 15.09s total wall, 137x 
Pass: Batch: 110.065860ms GPU, 15.08s total GPU, 15.08s total wall, 137x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.726407ms GPU, 1.754047ms CPU, 0.81s total GPU, 0.85s total wall, 468x 
Pass: Batch: 1.722943ms GPU, 0.81s total GPU, 0.81s total wall, 468x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.726519ms GPU, 1.754130ms CPU, 0.68s total GPU, 0.71s total wall, 392x 
Pass: Batch: 1.722820ms GPU, 0.68s total GPU, 0.68s total wall, 392x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.846746ms GPU, 1.861873ms CPU, 2.25s total GPU, 2.33s total wall, 1218x 
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 5.138690ms GPU, 5.154097ms CPU, 7.58s total GPU, 7.68s total wall, 1476x 
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 16.157598ms GPU, 16.173622ms CPU, 14.95s total GPU, 15.01s total wall, 925x 
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 2.676143ms GPU, 2.691110ms CPU, 4.00s total GPU, 4.10s total wall, 1494x 
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 4.730510ms GPU, 4.746348ms CPU, 6.67s total GPU, 6.76s total wall, 1410x 
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 8.787958ms GPU, 8.803590ms CPU, 11.90s total GPU, 11.99s total wall, 1354x 
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 5.638127ms GPU, 5.653954ms CPU, 9.97s total GPU, 10.09s total wall, 1768x 
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 9.479080ms GPU, 9.523308ms CPU, 5.35s total GPU, 5.40s total wall, 564x 
Pass: Batch: 9.502863ms GPU, 5.36s total GPU, 5.36s total wall, 564x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 9.031742ms GPU, 9.075971ms CPU, 5.04s total GPU, 5.09s total wall, 558x 
Pass: Batch: 9.035003ms GPU, 5.04s total GPU, 5.04s total wall, 558x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 9.088024ms GPU, 9.131993ms CPU, 5.40s total GPU, 5.45s total wall, 594x 
Pass: Batch: 9.105174ms GPU, 5.41s total GPU, 5.41s total wall, 594x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 10.847167ms GPU, 10.893085ms CPU, 7.05s total GPU, 7.11s total wall, 650x 
Pass: Batch: 10.860152ms GPU, 7.06s total GPU, 7.06s total wall, 650x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 14.614890ms GPU, 14.661979ms CPU, 11.31s total GPU, 11.39s total wall, 774x 
Pass: Batch: 14.604503ms GPU, 11.30s total GPU, 11.30s total wall, 774x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 13.217957ms GPU, 13.262559ms CPU, 8.67s total GPU, 8.73s total wall, 656x 
Pass: Batch: 13.213663ms GPU, 8.67s total GPU, 8.67s total wall, 656x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 38.257017ms GPU, 38.305568ms CPU, 15.00s total GPU, 15.04s total wall, 392x 
Pass: Batch: 38.281596ms GPU, 15.01s total GPU, 15.01s total wall, 392x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 19.244456ms GPU, 19.283450ms CPU, 9.66s total GPU, 9.71s total wall, 502x 
Pass: Batch: 19.242388ms GPU, 9.66s total GPU, 9.66s total wall, 502x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 19.229769ms GPU, 19.270703ms CPU, 11.61s total GPU, 11.67s total wall, 604x 
Pass: Batch: 19.228151ms GPU, 11.61s total GPU, 11.61s total wall, 604x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 19.416406ms GPU, 19.456680ms CPU, 9.09s total GPU, 9.13s total wall, 468x 
Pass: Batch: 19.423431ms GPU, 9.09s total GPU, 9.09s total wall, 468x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 28.143783ms GPU, 28.185908ms CPU, 14.97s total GPU, 15.02s total wall, 532x 
Pass: Batch: 28.097074ms GPU, 14.95s total GPU, 14.95s total wall, 532x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 55.975405ms GPU, 56.016252ms CPU, 15.00s total GPU, 15.03s total wall, 268x 
Pass: Batch: 55.938927ms GPU, 14.99s total GPU, 14.99s total wall, 268x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 69.948784ms GPU, 69.987259ms CPU, 15.04s total GPU, 15.06s total wall, 215x 
Pass: Batch: 69.932382ms GPU, 15.04s total GPU, 15.04s total wall, 215x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 77.127310ms GPU, 77.170425ms CPU, 15.04s total GPU, 15.06s total wall, 195x 
Pass: Batch: 77.187582ms GPU, 15.05s total GPU, 15.05s total wall, 195x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.494386ms GPU, 1.560211ms CPU, 0.56s total GPU, 0.61s total wall, 374x 
Pass: Batch: 1.482514ms GPU, 0.55s total GPU, 0.55s total wall, 374x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.494025ms GPU, 1.560027ms CPU, 0.74s total GPU, 0.80s total wall, 492x 
Pass: Batch: 1.481813ms GPU, 0.73s total GPU, 0.73s total wall, 492x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491460ms GPU, 1.555851ms CPU, 0.89s total GPU, 0.98s total wall, 600x 
Pass: Batch: 1.479117ms GPU, 0.89s total GPU, 0.89s total wall, 600x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491511ms GPU, 1.556789ms CPU, 0.59s total GPU, 0.64s total wall, 394x 
Pass: Batch: 1.478882ms GPU, 0.58s total GPU, 0.58s total wall, 394x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.491782ms GPU, 1.557051ms CPU, 0.66s total GPU, 0.72s total wall, 444x 
Pass: Batch: 1.479195ms GPU, 0.66s total GPU, 0.66s total wall, 444x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.482048ms GPU, 1.550305ms CPU, 0.55s total GPU, 0.60s total wall, 368x 
Pass: Batch: 1.469270ms GPU, 0.54s total GPU, 0.54s total wall, 368x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.553648ms GPU, 5.621042ms CPU, 4.18s total GPU, 4.28s total wall, 752x 
Pass: Batch: 5.542649ms GPU, 4.17s total GPU, 4.17s total wall, 752x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.162265ms GPU, 1.216546ms CPU, 0.40s total GPU, 0.45s total wall, 346x 
Pass: Batch: 1.145503ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.161318ms GPU, 1.215189ms CPU, 0.39s total GPU, 0.43s total wall, 338x 
Pass: Batch: 1.144471ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.161671ms GPU, 1.215226ms CPU, 0.41s total GPU, 0.46s total wall, 354x 
Pass: Batch: 1.144956ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.161874ms GPU, 1.216347ms CPU, 0.40s total GPU, 0.45s total wall, 348x 
Pass: Batch: 1.145174ms GPU, 0.52s total GPU, 0.52s total wall, 455x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.161645ms GPU, 1.215520ms CPU, 0.43s total GPU, 0.48s total wall, 372x 
Pass: Batch: 1.145513ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 1.151341ms GPU, 1.206585ms CPU, 0.44s total GPU, 0.49s total wall, 386x 
Pass: Batch: 1.133642ms GPU, 0.52s total GPU, 0.52s total wall, 459x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.289595ms GPU, 4.347303ms CPU, 3.22s total GPU, 3.31s total wall, 750x 
Pass: Batch: 4.266756ms GPU, 3.20s total GPU, 3.20s total wall, 750x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.092629ms GPU, 2.188408ms CPU, 1.03s total GPU, 1.11s total wall, 492x 
Pass: Batch: 2.076424ms GPU, 1.02s total GPU, 1.02s total wall, 492x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.092521ms GPU, 2.189753ms CPU, 1.23s total GPU, 1.32s total wall, 586x 
Pass: Batch: 2.076412ms GPU, 1.22s total GPU, 1.22s total wall, 586x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.092059ms GPU, 2.189488ms CPU, 1.04s total GPU, 1.13s total wall, 498x 
Pass: Batch: 2.076279ms GPU, 1.03s total GPU, 1.03s total wall, 498x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 2.091831ms GPU, 2.188831ms CPU, 0.67s total GPU, 0.73s total wall, 322x 
Pass: Batch: 2.075909ms GPU, 0.67s total GPU, 0.67s total wall, 322x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.608601ms GPU, 1.707124ms CPU, 0.72s total GPU, 0.79s total wall, 446x 
Pass: Batch: 1.592600ms GPU, 0.71s total GPU, 0.71s total wall, 446x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.600621ms GPU, 1.697476ms CPU, 0.63s total GPU, 0.69s total wall, 392x 
Pass: Batch: 1.583951ms GPU, 0.62s total GPU, 0.62s total wall, 392x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.864225ms GPU, 7.963066ms CPU, 5.79s total GPU, 5.91s total wall, 736x 
Pass: Batch: 7.848157ms GPU, 5.78s total GPU, 5.78s total wall, 736x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.822478ms GPU, 13.851610ms CPU, 5.03s total GPU, 5.06s total wall, 364x 
Pass: Batch: 13.819319ms GPU, 5.03s total GPU, 5.03s total wall, 364x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.771978ms GPU, 13.800888ms CPU, 5.81s total GPU, 5.85s total wall, 422x 
Pass: Batch: 13.772128ms GPU, 5.81s total GPU, 5.81s total wall, 422x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 13.773265ms GPU, 13.803139ms CPU, 8.35s total GPU, 8.40s total wall, 606x 
Pass: Batch: 13.774243ms GPU, 8.35s total GPU, 8.35s total wall, 606x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.774716ms GPU, 13.804109ms CPU, 7.22s total GPU, 7.26s total wall, 524x 
Pass: Batch: 13.775034ms GPU, 7.22s total GPU, 7.22s total wall, 524x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.776027ms GPU, 13.806795ms CPU, 6.50s total GPU, 6.54s total wall, 472x 
Pass: Batch: 13.775670ms GPU, 6.50s total GPU, 6.50s total wall, 472x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 13.776130ms GPU, 13.806371ms CPU, 4.71s total GPU, 4.74s total wall, 342x 
Pass: Batch: 13.775731ms GPU, 4.71s total GPU, 4.71s total wall, 342x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 55.026312ms GPU, 55.055052ms CPU, 15.02s total GPU, 15.04s total wall, 273x 
Pass: Batch: 55.022677ms GPU, 15.02s total GPU, 15.02s total wall, 273x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 4090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    902x | 400.791 us | 2.33% | 386.861 us | 2.38% |   5.551T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1194x |   1.640 ms | 3.04% |   1.625 ms | 3.04% |  10.572T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1506x |   8.310 ms | 0.68% |   8.294 ms | 0.68% |  16.571T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    994x | 403.152 us | 2.84% | 388.816 us | 2.81% |   5.523T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1090x |   1.661 ms | 5.55% |   1.645 ms | 5.59% |  10.442T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1520x |   8.333 ms | 0.83% |   8.317 ms | 0.83% |  16.525T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    924x | 406.310 us | 3.30% | 391.375 us | 3.23% |   5.487T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1106x |   1.635 ms | 0.97% |   1.620 ms | 0.96% |  10.606T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1554x |   8.340 ms | 1.01% |   8.325 ms | 1.01% |  16.510T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    300x |  50.055 ms | 0.29% |  50.037 ms | 0.29% |  42.918G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    290x |  51.711 ms | 0.17% |  51.694 ms | 0.17% |  41.543G |         |            |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    842x | 379.778 us | 3.48% | 365.721 us | 3.57% |   5.872T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    960x |   1.610 ms | 0.79% |   1.595 ms | 0.70% |  10.771T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1554x |   8.200 ms | 0.78% |   8.185 ms | 0.78% |  16.792T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    804x | 381.854 us | 2.44% | 367.612 us | 2.46% |   5.842T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    902x |   1.604 ms | 0.58% |   1.589 ms | 0.48% |  10.812T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1554x |   8.221 ms | 0.64% |   8.206 ms | 0.64% |  16.749T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    758x | 381.248 us | 2.78% | 367.066 us | 2.78% |   5.850T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1226x |   1.606 ms | 0.67% |   1.592 ms | 0.64% |  10.794T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1508x |   8.202 ms | 0.75% |   8.186 ms | 0.75% |  16.789T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    357x |  42.011 ms | 0.29% |  41.998 ms | 0.29% |  51.133G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    344x |  43.578 ms | 0.21% |  43.565 ms | 0.21% |  49.294G |         |            |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    388x |   1.395 ms | 0.64% |   1.354 ms | 0.52% |   1.587T |    392x |   1.363 ms |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    436x |   9.534 ms | 1.57% |   9.489 ms | 1.58% |   1.810T |    436x |   9.533 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.595 ms | 0.96% |  70.548 ms | 0.96% |   1.948T |    213x |  70.673 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    856x |   1.412 ms | 1.17% |   1.370 ms | 1.13% |   1.568T |    856x |   1.357 ms |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    468x |   9.533 ms | 1.41% |   9.489 ms | 1.42% |   1.811T |    468x |   9.510 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    213x |  70.631 ms | 0.94% |  70.583 ms | 0.94% |   1.947T |    213x |  70.661 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    850x |   1.408 ms | 1.29% |   1.366 ms | 1.15% |   1.572T |    850x |   1.353 ms |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    526x |   9.541 ms | 1.34% |   9.497 ms | 1.34% |   1.809T |    526x |   9.527 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.635 ms | 0.95% |  70.583 ms | 0.95% |   1.947T |    213x |  70.640 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    512x |   4.403 ms | 0.22% |   4.360 ms | 0.12% | 492.596G |    512x |   4.319 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    316x |   4.806 ms | 0.12% |   4.765 ms | 0.11% | 450.680G |    316x |   4.726 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    692x |   2.495 ms | 0.96% |   2.460 ms | 0.95% | 873.118G |    692x |   2.452 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    779x |  19.224 ms | 0.61% |  19.185 ms | 0.61% | 895.505G |    779x |  19.179 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     98x | 153.770 ms | 0.63% | 153.724 ms | 0.63% | 894.064G |     98x | 153.771 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    594x |   2.500 ms | 0.86% |   2.464 ms | 0.84% | 871.702G |    594x |   2.456 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    626x |  19.264 ms | 0.86% |  19.225 ms | 0.86% | 893.612G |    626x |  19.226 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |     98x | 153.683 ms | 0.61% | 153.636 ms | 0.61% | 894.576G |     98x | 153.808 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    694x |   2.494 ms | 0.74% |   2.457 ms | 0.74% | 873.864G |    694x |   2.448 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    490x |  19.255 ms | 0.87% |  19.215 ms | 0.88% | 894.089G |    490x |  19.222 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |     98x | 153.764 ms | 0.62% | 153.720 ms | 0.62% | 894.085G |     98x | 153.742 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    368x |  10.167 ms | 0.09% |  10.130 ms | 0.07% | 211.996G |    368x |  10.088 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    410x |  11.205 ms | 0.08% |  11.169 ms | 0.07% | 192.278G |    410x |  11.126 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    350x |   1.558 ms | 0.31% |   1.531 ms | 0.16% |   1.402T |    350x |   1.528 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    422x |  12.174 ms | 0.05% |  12.145 ms | 0.03% |   1.415T |    422x |  12.143 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    154x |  97.824 ms | 0.02% |  97.792 ms | 0.02% |   1.405T |    154x |  97.791 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    380x |   1.555 ms | 0.46% |   1.527 ms | 0.03% |   1.406T |    380x |   1.524 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    350x |  12.138 ms | 0.01% |  12.111 ms | 0.01% |   1.419T |    350x |  12.108 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    154x |  97.480 ms | 0.02% |  97.446 ms | 0.01% |   1.410T |    154x |  97.440 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    324x |   1.549 ms | 0.07% |   1.523 ms | 0.03% |   1.410T |    344x |   1.520 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    814x |  12.140 ms | 0.05% |  12.111 ms | 0.01% |   1.419T |    814x |  12.109 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    154x |  97.479 ms | 0.01% |  97.449 ms | 0.01% |   1.410T |    154x |  97.441 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    318x |   1.549 ms | 0.20% |   1.522 ms | 0.03% |   1.411T |    344x |   1.520 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    436x |   1.549 ms | 0.19% |   1.523 ms | 0.05% |   1.410T |    436x |   1.520 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    308x | 515.505 us | 2.05% | 438.175 us | 0.19% |   4.901T |   1248x | 417.547 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    446x |   2.292 ms | 0.44% |   2.215 ms | 0.14% |   7.758T |    446x |   2.203 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    994x |  11.930 ms | 0.43% |  11.849 ms | 0.43% |  11.599T |    994x |  11.854 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    536x | 517.344 us | 2.30% | 439.625 us | 0.19% |   4.885T |   1238x | 418.539 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    392x |   2.297 ms | 0.53% |   2.217 ms | 0.11% |   7.751T |    392x |   2.205 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    712x |  11.941 ms | 0.46% |  11.863 ms | 0.45% |  11.586T |    712x |  11.864 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    458x | 518.508 us | 2.25% | 440.218 us | 0.27% |   4.878T |   1239x | 418.499 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    352x |   2.299 ms | 1.60% |   2.217 ms | 0.12% |   7.749T |    352x |   2.206 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    656x |  11.947 ms | 0.48% |  11.869 ms | 0.48% |  11.580T |    656x |  11.848 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    412x | 516.834 us | 2.00% | 439.808 us | 0.22% |   4.883T |   1238x | 418.536 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    358x | 516.930 us | 1.97% | 439.451 us | 0.18% |   4.887T |   1241x | 418.341 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    474x | 407.238 us | 3.04% | 328.971 us | 0.26% |   6.528T |   1679x | 307.628 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    526x |   1.735 ms | 0.63% |   1.657 ms | 0.14% |  10.367T |    526x |   1.646 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |   1028x |   9.422 ms | 0.59% |   9.342 ms | 0.59% |  14.711T |   1028x |   9.321 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    398x | 409.728 us | 3.05% | 330.150 us | 0.34% |   6.505T |   1675x | 308.278 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    472x |   1.736 ms | 0.54% |   1.659 ms | 0.14% |  10.358T |    472x |   1.645 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    672x |   9.406 ms | 0.43% |   9.327 ms | 0.42% |  14.736T |    672x |   9.326 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    406x | 409.672 us | 3.18% | 329.938 us | 0.29% |   6.509T |   1673x | 308.477 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    346x |   1.736 ms | 0.51% |   1.658 ms | 0.14% |  10.359T |    346x |   1.645 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |   1128x |   9.435 ms | 0.62% |   9.356 ms | 0.62% |  14.690T |   1128x |   9.346 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    804x | 409.247 us | 3.50% | 329.524 us | 0.28% |   6.517T |   1679x | 309.014 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    570x | 409.371 us | 3.16% | 329.661 us | 0.31% |   6.514T |   1685x | 308.815 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    482x | 326.022 us | 3.87% | 255.956 us | 0.32% |   8.390T |   2187x | 235.731 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    420x |   1.396 ms | 0.74% |   1.328 ms | 0.17% |  12.933T |    420x |   1.310 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    826x |   7.735 ms | 0.54% |   7.666 ms | 0.53% |  17.929T |    826x |   7.654 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    326x | 324.399 us | 3.70% | 256.087 us | 0.36% |   8.386T |   2177x | 235.638 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    568x |   1.397 ms | 0.73% |   1.329 ms | 0.18% |  12.923T |    568x |   1.311 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    588x |   7.729 ms | 0.46% |   7.660 ms | 0.45% |  17.942T |    588x |   7.653 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    322x | 324.545 us | 3.78% | 256.530 us | 0.32% |   8.371T |   2177x | 236.323 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    436x |   1.398 ms | 0.88% |   1.329 ms | 0.18% |  12.923T |    436x |   1.311 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    706x |   7.733 ms | 0.45% |   7.664 ms | 0.44% |  17.934T |    706x |   7.653 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    454x | 325.329 us | 3.49% | 257.107 us | 0.33% |   8.352T |   2170x | 236.878 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    486x | 323.902 us | 3.56% | 256.177 us | 0.34% |   8.383T |   2179x | 236.574 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    346x | 481.931 us | 2.08% | 416.158 us | 0.24% |   5.160T |   1349x | 377.621 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    630x |   2.122 ms | 0.61% |   2.053 ms | 0.11% |   8.368T |    630x |   2.043 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    900x |  11.060 ms | 0.41% |  10.993 ms | 0.40% |  12.502T |    900x |  10.984 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    388x | 483.409 us | 2.18% | 416.317 us | 0.25% |   5.158T |   1349x | 377.784 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    614x |   2.122 ms | 0.61% |   2.053 ms | 0.11% |   8.367T |    614x |   2.043 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    766x |  11.066 ms | 0.44% |  10.998 ms | 0.43% |  12.496T |    766x |  10.994 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    342x | 483.253 us | 2.36% | 416.105 us | 0.23% |   5.161T |   1352x | 377.478 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    540x |   2.123 ms | 0.63% |   2.054 ms | 0.11% |   8.366T |    540x |   2.043 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    592x |  11.067 ms | 0.48% |  11.000 ms | 0.47% |  12.495T |    592x |  10.991 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    430x | 479.939 us | 1.79% | 414.471 us | 0.27% |   5.181T |   1356x | 375.637 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    440x | 480.195 us | 1.81% | 414.590 us | 0.25% |   5.180T |   1359x | 375.663 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    412x | 371.871 us | 3.20% | 303.870 us | 0.35% |   7.067T |   1896x | 264.573 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    668x |   1.559 ms | 0.62% |   1.492 ms | 0.19% |  11.514T |    668x |   1.481 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    714x |   8.520 ms | 0.40% |   8.452 ms | 0.38% |  16.262T |    714x |   8.443 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    440x | 372.361 us | 3.37% | 304.403 us | 0.40% |   7.055T |   1896x | 264.794 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    360x |   1.558 ms | 0.59% |   1.491 ms | 0.15% |  11.520T |    360x |   1.478 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    914x |   8.519 ms | 0.39% |   8.450 ms | 0.38% |  16.264T |    914x |   8.440 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    640x | 371.472 us | 3.17% | 304.459 us | 0.36% |   7.053T |   1903x | 265.299 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    472x |   1.558 ms | 0.63% |   1.492 ms | 0.15% |  11.517T |    472x |   1.480 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    468x |   8.520 ms | 0.30% |   8.452 ms | 0.28% |  16.261T |    468x |   8.450 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    404x | 371.392 us | 3.10% | 304.384 us | 0.38% |   7.055T |   1896x | 265.864 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    358x | 373.965 us | 3.51% | 305.577 us | 0.32% |   7.028T |   1882x | 266.738 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    350x | 286.405 us | 3.06% | 230.945 us | 0.40% |   9.299T |   7707x | 194.141 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    460x |   1.217 ms | 0.44% |   1.163 ms | 0.19% |  14.770T |    460x |   1.147 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    778x |   6.834 ms | 0.19% |   6.778 ms | 0.15% |  20.279T |    778x |   6.781 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    404x | 286.117 us | 4.01% | 229.694 us | 0.44% |   9.349T |   7755x | 192.202 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    486x |   1.204 ms | 0.37% |   1.150 ms | 0.15% |  14.935T |    486x |   1.133 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    396x |   6.608 ms | 0.14% |   6.551 ms | 0.05% |  20.979T |    396x |   6.543 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    516x | 286.379 us | 3.54% | 230.005 us | 0.40% |   9.337T |   7707x | 192.735 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    334x |   1.210 ms | 0.74% |   1.154 ms | 0.18% |  14.883T |    458x |   1.137 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    438x |   6.757 ms | 0.23% |   6.699 ms | 0.19% |  20.517T |    438x |   6.707 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    498x | 286.616 us | 3.75% | 229.974 us | 0.39% |   9.338T |   7707x | 193.012 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    344x | 287.011 us | 4.19% | 230.061 us | 0.43% |   9.334T |   7707x | 193.000 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    340x | 616.700 us | 1.78% | 506.705 us | 0.17% |   4.238T |   1061x | 487.997 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    418x |   2.348 ms | 0.47% |   2.239 ms | 0.11% |   7.672T |    418x |   2.221 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    784x |  11.915 ms | 0.32% |  11.798 ms | 0.29% |  11.650T |    784x |  11.789 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    434x | 618.471 us | 2.16% | 507.620 us | 0.25% |   4.230T |   1064x | 488.278 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    644x |   2.349 ms | 0.54% |   2.240 ms | 0.10% |   7.671T |    644x |   2.222 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    786x |  11.917 ms | 0.38% |  11.801 ms | 0.36% |  11.646T |    786x |  11.787 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    494x | 618.384 us | 1.61% | 507.551 us | 0.25% |   4.231T |   1064x | 487.797 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    368x |   2.348 ms | 0.48% |   2.239 ms | 0.10% |   7.672T |    368x |   2.221 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    674x |  11.909 ms | 0.41% |  11.795 ms | 0.39% |  11.652T |    674x |  11.788 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  14 |     1.18e-16 |    8.31e+00 |   2147483648 |    550x |   2.031 ms | 0.76% |   1.920 ms | 0.06% |   1.119T |    550x |   1.885 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |              772006 |     1.43e-16 |    4.12e+00 |   2147483648 |    396x |   2.031 ms | 0.74% |   1.919 ms | 0.03% |   1.119T |    396x |   1.885 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    502x | 584.539 us | 2.60% | 483.325 us | 0.23% |   4.443T |   1139x | 445.062 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    580x |   2.185 ms | 0.40% |   2.090 ms | 0.09% |   8.222T |    580x |   2.076 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    634x |  11.041 ms | 0.44% |  10.941 ms | 0.42% |  12.561T |    634x |  10.932 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1018053 |     7.59e-16 |    1.24e+00 |   2147483648 |    322x |   1.995 ms | 0.54% |   1.897 ms | 0.11% |   1.132T |    322x |   1.858 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    606x |  14.484 ms | 0.08% |  14.384 ms | 0.01% |   1.194T |    606x |  14.317 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    133x | 113.254 ms | 0.01% | 113.147 ms | 0.00% |   1.215T |    133x | 113.079 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            84010273 |     7.58e-16 |    1.24e+00 |   2147483648 |    318x |   1.993 ms | 0.47% |   1.895 ms | 0.04% |   1.133T |    318x |   1.855 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    368x |  14.437 ms | 0.06% |  14.337 ms | 0.01% |   1.198T |    368x |  14.269 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    133x | 112.926 ms | 0.02% | 112.805 ms | 0.00% |   1.218T |    133x | 112.738 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  14 |     1.18e-16 |    8.31e+00 |   2147483648 |    336x |   1.986 ms | 0.45% |   1.887 ms | 0.04% |   1.138T |    336x |   1.848 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |              772006 |     1.43e-16 |    4.12e+00 |   2147483648 |    382x |   1.987 ms | 0.43% |   1.888 ms | 0.04% |   1.137T |    382x |   1.849 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    456x |   1.818 ms | 0.16% |   1.780 ms | 0.05% |   1.206T |    456x |   1.750 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    356x |  14.033 ms | 0.01% |  13.992 ms | 0.01% |   1.228T |    356x |  13.964 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    136x | 111.007 ms | 0.01% | 110.960 ms | 0.00% |   1.239T |    136x | 110.914 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    354x |   1.818 ms | 0.24% |   1.780 ms | 0.05% |   1.206T |    354x |   1.750 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    566x |  14.032 ms | 0.03% |  13.991 ms | 0.01% |   1.228T |    566x |  13.963 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    136x | 111.000 ms | 0.01% | 110.956 ms | 0.00% |   1.239T |    136x | 110.914 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    468x |   1.818 ms | 0.07% |   1.780 ms | 0.05% |   1.206T |    468x |   1.750 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    522x |  14.032 ms | 0.04% |  13.991 ms | 0.01% |   1.228T |    522x |  13.963 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    136x | 111.000 ms | 0.01% | 110.955 ms | 0.00% |   1.239T |    136x | 110.914 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    520x |   1.818 ms | 0.14% |   1.780 ms | 0.05% |   1.206T |    520x |   1.750 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    358x |   1.818 ms | 0.23% |   1.780 ms | 0.05% |   1.206T |    358x |   1.750 ms |
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    370x |   1.754 ms | 0.34% |   1.727 ms | 0.03% |   1.244T |    370x |   1.723 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    382x |  13.803 ms | 0.01% |  13.775 ms | 0.01% |   1.247T |    382x |  13.773 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    137x | 110.099 ms | 0.01% | 110.066 ms | 0.00% |   1.249T |    137x | 110.063 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    594x |   1.754 ms | 0.36% |   1.727 ms | 0.03% |   1.243T |    594x |   1.724 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    458x |  13.799 ms | 0.06% |  13.769 ms | 0.02% |   1.248T |    458x |  13.768 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    137x | 110.086 ms | 0.01% | 110.051 ms | 0.01% |   1.249T |    137x | 110.065 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    322x |   1.755 ms | 0.42% |   1.727 ms | 0.04% |   1.244T |    322x |   1.723 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    620x |  13.803 ms | 0.03% |  13.775 ms | 0.01% |   1.247T |    620x |  13.774 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    137x | 110.099 ms | 0.01% | 110.065 ms | 0.00% |   1.249T |    137x | 110.066 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    468x |   1.754 ms | 0.39% |   1.726 ms | 0.03% |   1.244T |    468x |   1.723 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    392x |   1.754 ms | 0.41% |   1.727 ms | 0.03% |   1.244T |    392x |   1.723 ms |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 4090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU |
|---------------|-------------------------|---------------|-------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1218x |  1.862 ms | 1.34% |  1.847 ms | 1.31% |   9.303T |         |           |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1476x |  5.154 ms | 2.53% |  5.139 ms | 2.54% |   3.343T |         |           |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |    925x | 16.174 ms | 0.32% | 16.158 ms | 0.32% |   1.063T |         |           |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1494x |  2.691 ms | 0.90% |  2.676 ms | 0.90% |   6.420T |         |           |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1410x |  4.746 ms | 0.55% |  4.731 ms | 0.55% |   3.632T |         |           |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1354x |  8.804 ms | 0.43% |  8.788 ms | 0.43% |   1.955T |         |           |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1768x |  5.654 ms | 3.80% |  5.638 ms | 3.81% |  12.188T |         |           |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    564x |  9.523 ms | 1.41% |  9.479 ms | 1.42% |   1.812T |    564x |  9.503 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    558x |  9.076 ms | 1.97% |  9.032 ms | 1.98% |   1.902T |    558x |  9.035 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    594x |  9.132 ms | 1.29% |  9.088 ms | 1.30% |   1.890T |    594x |  9.105 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    650x | 10.893 ms | 1.02% | 10.847 ms | 1.03% |   1.584T |    650x | 10.860 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    774x | 14.662 ms | 0.88% | 14.615 ms | 0.88% |   1.176T |    774x | 14.605 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    656x | 13.263 ms | 0.96% | 13.218 ms | 0.96% |   1.300T |    656x | 13.214 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    392x | 38.306 ms | 0.99% | 38.257 ms | 0.99% |   1.796T |    392x | 38.282 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    502x | 19.283 ms | 0.86% | 19.244 ms | 0.87% | 892.718G |    502x | 19.242 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    604x | 19.271 ms | 0.67% | 19.230 ms | 0.66% | 893.400G |    604x | 19.228 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    468x | 19.457 ms | 0.93% | 19.416 ms | 0.93% | 884.812G |    468x | 19.423 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    532x | 28.186 ms | 0.13% | 28.144 ms | 0.12% | 610.432G |    532x | 28.097 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    268x | 56.016 ms | 0.16% | 55.975 ms | 0.16% | 306.918G |    268x | 55.939 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    215x | 69.987 ms | 0.27% | 69.949 ms | 0.27% | 245.606G |    215x | 69.932 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    195x | 77.170 ms | 0.67% | 77.127 ms | 0.67% | 890.988G |    195x | 77.188 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    374x |  1.560 ms | 0.64% |  1.494 ms | 0.17% |  11.496T |    374x |  1.483 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    492x |  1.560 ms | 0.63% |  1.494 ms | 0.17% |  11.499T |    492x |  1.482 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    600x |  1.556 ms | 0.48% |  1.491 ms | 0.16% |  11.519T |    600x |  1.479 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    394x |  1.557 ms | 0.57% |  1.492 ms | 0.14% |  11.518T |    394x |  1.479 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    444x |  1.557 ms | 0.83% |  1.492 ms | 0.16% |  11.516T |    444x |  1.479 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    368x |  1.550 ms | 0.82% |  1.482 ms | 0.14% |  11.592T |    368x |  1.469 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    752x |  5.621 ms | 0.37% |  5.554 ms | 0.35% |  12.374T |    752x |  5.543 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    346x |  1.217 ms | 0.55% |  1.162 ms | 0.18% |  14.781T |    456x |  1.146 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    338x |  1.215 ms | 0.47% |  1.161 ms | 0.20% |  14.793T |    454x |  1.144 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    354x |  1.215 ms | 0.36% |  1.162 ms | 0.19% |  14.789T |    456x |  1.145 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    348x |  1.216 ms | 0.49% |  1.162 ms | 0.21% |  14.786T |    455x |  1.145 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    372x |  1.216 ms | 0.31% |  1.162 ms | 0.20% |  14.789T |    454x |  1.146 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    386x |  1.207 ms | 0.62% |  1.151 ms | 0.16% |  14.922T |    459x |  1.134 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    750x |  4.347 ms | 0.49% |  4.290 ms | 0.44% |  16.020T |    750x |  4.267 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    492x |  2.188 ms | 0.45% |  2.093 ms | 0.10% |   8.210T |    492x |  2.076 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    586x |  2.190 ms | 0.49% |  2.093 ms | 0.09% |   8.210T |    586x |  2.076 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    498x |  2.189 ms | 0.48% |  2.092 ms | 0.09% |   8.212T |    498x |  2.076 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    322x |  2.189 ms | 0.48% |  2.092 ms | 0.09% |   8.213T |    322x |  2.076 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    446x |  1.707 ms | 0.75% |  1.609 ms | 0.13% |  10.680T |    446x |  1.593 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    392x |  1.697 ms | 0.58% |  1.601 ms | 0.11% |  10.733T |    392x |  1.584 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    736x |  7.963 ms | 0.25% |  7.864 ms | 0.22% |   8.738T |    736x |  7.848 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    364x | 13.852 ms | 0.03% | 13.822 ms | 0.00% |   1.243T |    364x | 13.819 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    422x | 13.801 ms | 0.04% | 13.772 ms | 0.01% |   1.247T |    422x | 13.772 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    606x | 13.803 ms | 0.06% | 13.773 ms | 0.01% |   1.247T |    606x | 13.774 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    524x | 13.804 ms | 0.04% | 13.775 ms | 0.01% |   1.247T |    524x | 13.775 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    472x | 13.807 ms | 0.06% | 13.776 ms | 0.01% |   1.247T |    472x | 13.776 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    342x | 13.806 ms | 0.06% | 13.776 ms | 0.01% |   1.247T |    342x | 13.776 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    273x | 55.055 ms | 0.01% | 55.026 ms | 0.00% |   1.249T |    273x | 55.023 ms |
