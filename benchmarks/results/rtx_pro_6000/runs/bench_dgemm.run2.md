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
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.277807ms GPU, 0.288500ms CPU, 0.19s total GPU, 0.26s total wall, 694x 
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.064849ms GPU, 1.075981ms CPU, 0.80s total GPU, 0.85s total wall, 748x 
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 5.762209ms GPU, 5.774151ms CPU, 7.59s total GPU, 7.68s total wall, 1318x 
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.278495ms GPU, 0.289045ms CPU, 0.19s total GPU, 0.27s total wall, 698x 
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.066953ms GPU, 1.077690ms CPU, 1.02s total GPU, 1.09s total wall, 958x 
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 5.789279ms GPU, 5.801100ms CPU, 6.59s total GPU, 6.66s total wall, 1138x 
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.303549ms GPU, 0.314267ms CPU, 0.24s total GPU, 0.32s total wall, 796x 
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.088494ms GPU, 1.099658ms CPU, 0.94s total GPU, 1.01s total wall, 866x 
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 5.773091ms GPU, 5.784902ms CPU, 6.90s total GPU, 6.98s total wall, 1196x 
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.920907ms GPU, 37.932589ms CPU, 14.98s total GPU, 15.01s total wall, 395x 
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 39.397321ms GPU, 39.408815ms CPU, 14.97s total GPU, 15.00s total wall, 380x 
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.254709ms GPU, 0.266339ms CPU, 0.15s total GPU, 0.20s total wall, 572x 
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.042582ms GPU, 1.053572ms CPU, 0.95s total GPU, 1.01s total wall, 908x 
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 5.618594ms GPU, 5.630388ms CPU, 6.10s total GPU, 6.17s total wall, 1086x 
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.256132ms GPU, 0.267334ms CPU, 0.15s total GPU, 0.20s total wall, 570x 
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.037761ms GPU, 1.049393ms CPU, 0.72s total GPU, 0.77s total wall, 692x 
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 5.634023ms GPU, 5.645770ms CPU, 6.28s total GPU, 6.35s total wall, 1114x 
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.258168ms GPU, 0.269437ms CPU, 0.16s total GPU, 0.22s total wall, 616x 
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.040922ms GPU, 1.051305ms CPU, 0.76s total GPU, 0.81s total wall, 728x 
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 5.634142ms GPU, 5.645936ms CPU, 5.48s total GPU, 5.54s total wall, 972x 
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 32.340064ms GPU, 32.351244ms CPU, 14.97s total GPU, 15.01s total wall, 463x 
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.698637ms GPU, 33.709586ms CPU, 15.00s total GPU, 15.03s total wall, 445x 
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.953136ms GPU, 0.977990ms CPU, 0.31s total GPU, 0.34s total wall, 326x 
Pass: Batch: 0.950885ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.264267ms GPU, 6.289357ms CPU, 3.24s total GPU, 3.29s total wall, 518x 
Pass: Batch: 6.277611ms GPU, 3.25s total GPU, 3.25s total wall, 518x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 48.353955ms GPU, 48.380532ms CPU, 14.99s total GPU, 15.01s total wall, 310x 
Pass: Batch: 48.450951ms GPU, 15.02s total GPU, 15.02s total wall, 310x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.954164ms GPU, 0.980128ms CPU, 0.29s total GPU, 0.32s total wall, 304x 
Pass: Batch: 0.952456ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.268493ms GPU, 6.294401ms CPU, 2.26s total GPU, 2.29s total wall, 360x 
Pass: Batch: 6.303102ms GPU, 2.27s total GPU, 2.27s total wall, 360x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 48.481790ms GPU, 48.508187ms CPU, 14.98s total GPU, 15.01s total wall, 309x 
Pass: Batch: 48.497072ms GPU, 14.99s total GPU, 14.99s total wall, 309x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.954461ms GPU, 0.980173ms CPU, 0.29s total GPU, 0.32s total wall, 304x 
Pass: Batch: 0.952718ms GPU, 0.52s total GPU, 0.52s total wall, 544x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.267029ms GPU, 6.293096ms CPU, 2.19s total GPU, 2.22s total wall, 350x 
Pass: Batch: 6.304948ms GPU, 2.21s total GPU, 2.21s total wall, 350x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 48.485896ms GPU, 48.512705ms CPU, 14.98s total GPU, 15.01s total wall, 309x 
Pass: Batch: 49.228872ms GPU, 15.21s total GPU, 15.21s total wall, 309x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.665910ms GPU, 4.691407ms CPU, 1.56s total GPU, 1.59s total wall, 334x 
Pass: Batch: 4.643997ms GPU, 1.55s total GPU, 1.55s total wall, 334x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 5.117667ms GPU, 5.143090ms CPU, 2.00s total GPU, 2.03s total wall, 390x 
Pass: Batch: 5.095890ms GPU, 1.99s total GPU, 1.99s total wall, 390x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.580809ms GPU, 1.603517ms CPU, 0.76s total GPU, 0.80s total wall, 480x 
Pass: Batch: 1.556218ms GPU, 0.75s total GPU, 0.75s total wall, 480x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.042396ms GPU, 11.066433ms CPU, 3.49s total GPU, 3.52s total wall, 316x 
Pass: Batch: 11.016391ms GPU, 3.48s total GPU, 3.48s total wall, 316x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 87.033642ms GPU, 87.058611ms CPU, 15.06s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.072197ms GPU, 15.06s total GPU, 15.06s total wall, 173x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.583370ms GPU, 1.607005ms CPU, 0.48s total GPU, 0.51s total wall, 306x 
Pass: Batch: 1.557009ms GPU, 0.52s total GPU, 0.52s total wall, 335x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.041910ms GPU, 11.066000ms CPU, 3.60s total GPU, 3.63s total wall, 326x 
Pass: Batch: 11.020864ms GPU, 3.59s total GPU, 3.59s total wall, 326x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 87.056955ms GPU, 87.082072ms CPU, 15.06s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.078030ms GPU, 15.06s total GPU, 15.06s total wall, 173x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.583423ms GPU, 1.607287ms CPU, 0.73s total GPU, 0.78s total wall, 462x 
Pass: Batch: 1.557057ms GPU, 0.72s total GPU, 0.72s total wall, 462x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.041875ms GPU, 11.065989ms CPU, 3.91s total GPU, 3.94s total wall, 354x 
Pass: Batch: 11.039418ms GPU, 3.91s total GPU, 3.91s total wall, 354x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 87.069403ms GPU, 87.094399ms CPU, 15.06s total GPU, 15.08s total wall, 173x 
Pass: Batch: 87.075333ms GPU, 15.06s total GPU, 15.06s total wall, 173x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.360739ms GPU, 8.385041ms CPU, 3.18s total GPU, 3.21s total wall, 380x 
Pass: Batch: 8.335681ms GPU, 3.17s total GPU, 3.17s total wall, 380x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 9.216420ms GPU, 9.240530ms CPU, 3.83s total GPU, 3.87s total wall, 416x 
Pass: Batch: 9.192235ms GPU, 3.82s total GPU, 3.82s total wall, 416x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.310613ms GPU, 1.328144ms CPU, 0.46s total GPU, 0.49s total wall, 352x 
Pass: Batch: 1.308593ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.542154ms GPU, 9.559809ms CPU, 3.09s total GPU, 3.12s total wall, 324x 
Pass: Batch: 9.569343ms GPU, 3.10s total GPU, 3.10s total wall, 324x
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 76.163695ms GPU, 76.182032ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.161886ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.313250ms GPU, 1.330703ms CPU, 0.44s total GPU, 0.47s total wall, 338x 
Pass: Batch: 1.311439ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.567678ms GPU, 9.585503ms CPU, 5.72s total GPU, 5.78s total wall, 598x 
Pass: Batch: 9.565218ms GPU, 5.72s total GPU, 5.72s total wall, 598x
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 76.163678ms GPU, 76.182367ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.162016ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.313224ms GPU, 1.330825ms CPU, 0.54s total GPU, 0.58s total wall, 412x 
Pass: Batch: 1.311458ms GPU, 0.54s total GPU, 0.54s total wall, 412x
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.566155ms GPU, 9.583777ms CPU, 3.67s total GPU, 3.71s total wall, 384x 
Pass: Batch: 9.564877ms GPU, 3.67s total GPU, 3.67s total wall, 384x
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 76.164073ms GPU, 76.182757ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.162016ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.313021ms GPU, 1.330262ms CPU, 0.48s total GPU, 0.51s total wall, 362x 
Pass: Batch: 1.311321ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.313091ms GPU, 1.330385ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.311433ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.427872ms GPU, 0.467740ms CPU, 0.14s total GPU, 0.17s total wall, 318x 
Pass: Batch: 0.390310ms GPU, 0.52s total GPU, 0.52s total wall, 1323x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.584292ms GPU, 1.624620ms CPU, 0.50s total GPU, 0.53s total wall, 314x 
Pass: Batch: 1.565668ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.848646ms GPU, 7.889142ms CPU, 3.86s total GPU, 3.92s total wall, 492x 
Pass: Batch: 7.824725ms GPU, 3.85s total GPU, 3.85s total wall, 492x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.428000ms GPU, 0.468701ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.390358ms GPU, 0.52s total GPU, 0.52s total wall, 1328x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.585000ms GPU, 1.625489ms CPU, 0.55s total GPU, 0.59s total wall, 346x 
Pass: Batch: 1.566054ms GPU, 0.54s total GPU, 0.54s total wall, 346x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.842944ms GPU, 7.883614ms CPU, 3.89s total GPU, 3.95s total wall, 496x 
Pass: Batch: 7.814897ms GPU, 3.88s total GPU, 3.88s total wall, 496x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.427874ms GPU, 0.468011ms CPU, 0.14s total GPU, 0.17s total wall, 322x 
Pass: Batch: 0.390364ms GPU, 0.52s total GPU, 0.52s total wall, 1329x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.585347ms GPU, 1.626002ms CPU, 0.62s total GPU, 0.67s total wall, 394x 
Pass: Batch: 1.566429ms GPU, 0.62s total GPU, 0.62s total wall, 394x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.838391ms GPU, 7.879045ms CPU, 2.74s total GPU, 2.78s total wall, 350x 
Pass: Batch: 7.816502ms GPU, 2.74s total GPU, 2.74s total wall, 350x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.428865ms GPU, 0.468834ms CPU, 0.14s total GPU, 0.18s total wall, 332x 
Pass: Batch: 0.391202ms GPU, 0.51s total GPU, 0.51s total wall, 1312x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.428929ms GPU, 0.469077ms CPU, 0.13s total GPU, 0.17s total wall, 312x 
Pass: Batch: 0.391322ms GPU, 0.51s total GPU, 0.52s total wall, 1316x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.304925ms GPU, 0.344882ms CPU, 0.11s total GPU, 0.15s total wall, 362x 
Pass: Batch: 0.267438ms GPU, 0.51s total GPU, 0.51s total wall, 1908x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.105930ms GPU, 1.146484ms CPU, 0.36s total GPU, 0.40s total wall, 326x 
Pass: Batch: 1.082104ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.985523ms GPU, 6.026392ms CPU, 1.95s total GPU, 1.99s total wall, 326x 
Pass: Batch: 5.971270ms GPU, 1.95s total GPU, 1.95s total wall, 326x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.304004ms GPU, 0.343953ms CPU, 0.16s total GPU, 0.23s total wall, 540x 
Pass: Batch: 0.267488ms GPU, 0.52s total GPU, 0.52s total wall, 1927x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.103463ms GPU, 1.143917ms CPU, 0.43s total GPU, 0.48s total wall, 394x 
Pass: Batch: 1.082174ms GPU, 0.52s total GPU, 0.52s total wall, 480x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.987116ms GPU, 6.027959ms CPU, 2.45s total GPU, 2.50s total wall, 410x 
Pass: Batch: 5.973456ms GPU, 2.45s total GPU, 2.45s total wall, 410x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.303708ms GPU, 0.343665ms CPU, 0.09s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.266200ms GPU, 0.52s total GPU, 0.52s total wall, 1937x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.103162ms GPU, 1.143570ms CPU, 0.39s total GPU, 0.43s total wall, 352x 
Pass: Batch: 1.082058ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.988054ms GPU, 6.028947ms CPU, 2.02s total GPU, 2.06s total wall, 338x 
Pass: Batch: 5.974089ms GPU, 2.02s total GPU, 2.02s total wall, 338x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.304666ms GPU, 0.344730ms CPU, 0.12s total GPU, 0.16s total wall, 378x 
Pass: Batch: 0.266967ms GPU, 0.51s total GPU, 0.51s total wall, 1908x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.305721ms GPU, 0.345772ms CPU, 0.11s total GPU, 0.15s total wall, 352x 
Pass: Batch: 0.267222ms GPU, 0.51s total GPU, 0.51s total wall, 1910x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.224365ms GPU, 0.259242ms CPU, 0.07s total GPU, 0.11s total wall, 328x 
Pass: Batch: 0.186076ms GPU, 0.50s total GPU, 0.50s total wall, 2708x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.830617ms GPU, 0.866661ms CPU, 0.58s total GPU, 0.66s total wall, 702x 
Pass: Batch: 0.813050ms GPU, 0.57s total GPU, 0.57s total wall, 702x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.740609ms GPU, 4.775924ms CPU, 1.51s total GPU, 1.55s total wall, 318x 
Pass: Batch: 4.733784ms GPU, 1.51s total GPU, 1.51s total wall, 318x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223695ms GPU, 0.258384ms CPU, 0.08s total GPU, 0.12s total wall, 360x 
Pass: Batch: 0.186076ms GPU, 0.51s total GPU, 0.51s total wall, 2719x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.830748ms GPU, 0.866778ms CPU, 0.29s total GPU, 0.33s total wall, 352x 
Pass: Batch: 0.813687ms GPU, 0.52s total GPU, 0.52s total wall, 641x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.742482ms GPU, 4.777309ms CPU, 1.88s total GPU, 1.93s total wall, 396x 
Pass: Batch: 4.736093ms GPU, 1.88s total GPU, 1.88s total wall, 396x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223713ms GPU, 0.258434ms CPU, 0.14s total GPU, 0.21s total wall, 616x 
Pass: Batch: 0.186065ms GPU, 0.50s total GPU, 0.51s total wall, 2714x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.830917ms GPU, 0.867414ms CPU, 0.27s total GPU, 0.30s total wall, 322x 
Pass: Batch: 0.813756ms GPU, 0.52s total GPU, 0.52s total wall, 645x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.741738ms GPU, 4.777607ms CPU, 1.56s total GPU, 1.61s total wall, 330x 
Pass: Batch: 4.735683ms GPU, 1.56s total GPU, 1.56s total wall, 330x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223751ms GPU, 0.258564ms CPU, 0.13s total GPU, 0.19s total wall, 582x 
Pass: Batch: 0.186196ms GPU, 0.50s total GPU, 0.50s total wall, 2692x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.224007ms GPU, 0.258755ms CPU, 0.07s total GPU, 0.10s total wall, 308x 
Pass: Batch: 0.186302ms GPU, 0.50s total GPU, 0.50s total wall, 2706x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.400317ms GPU, 0.434298ms CPU, 0.19s total GPU, 0.24s total wall, 476x 
Pass: Batch: 0.365699ms GPU, 0.51s total GPU, 0.51s total wall, 1404x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.507857ms GPU, 1.542093ms CPU, 0.50s total GPU, 0.53s total wall, 330x 
Pass: Batch: 1.486329ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.307591ms GPU, 7.341934ms CPU, 2.62s total GPU, 2.66s total wall, 358x 
Pass: Batch: 7.288612ms GPU, 2.61s total GPU, 2.61s total wall, 358x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.399842ms GPU, 0.433709ms CPU, 0.18s total GPU, 0.23s total wall, 452x 
Pass: Batch: 0.365002ms GPU, 0.51s total GPU, 0.51s total wall, 1405x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.509023ms GPU, 1.543421ms CPU, 0.55s total GPU, 0.59s total wall, 362x 
Pass: Batch: 1.487371ms GPU, 0.54s total GPU, 0.54s total wall, 362x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.306194ms GPU, 7.341861ms CPU, 3.11s total GPU, 3.16s total wall, 426x 
Pass: Batch: 7.287183ms GPU, 3.10s total GPU, 3.10s total wall, 426x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.399953ms GPU, 0.433964ms CPU, 0.23s total GPU, 0.29s total wall, 570x 
Pass: Batch: 0.365020ms GPU, 0.51s total GPU, 0.51s total wall, 1403x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.510036ms GPU, 1.544486ms CPU, 0.53s total GPU, 0.57s total wall, 352x 
Pass: Batch: 1.488326ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.310035ms GPU, 7.344439ms CPU, 2.41s total GPU, 2.45s total wall, 330x 
Pass: Batch: 7.291308ms GPU, 2.41s total GPU, 2.41s total wall, 330x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.401315ms GPU, 0.435319ms CPU, 0.15s total GPU, 0.19s total wall, 366x 
Pass: Batch: 0.366498ms GPU, 0.51s total GPU, 0.51s total wall, 1400x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.401142ms GPU, 0.435075ms CPU, 0.12s total GPU, 0.15s total wall, 302x 
Pass: Batch: 0.366508ms GPU, 0.51s total GPU, 0.51s total wall, 1395x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277523ms GPU, 0.311462ms CPU, 0.11s total GPU, 0.15s total wall, 390x 
Pass: Batch: 0.243019ms GPU, 0.51s total GPU, 0.51s total wall, 2087x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.030974ms GPU, 1.065482ms CPU, 0.37s total GPU, 0.41s total wall, 360x 
Pass: Batch: 1.009129ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.457371ms GPU, 5.492352ms CPU, 2.46s total GPU, 2.51s total wall, 450x 
Pass: Batch: 5.446499ms GPU, 2.45s total GPU, 2.45s total wall, 450x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277011ms GPU, 0.311039ms CPU, 0.12s total GPU, 0.17s total wall, 434x 
Pass: Batch: 0.242388ms GPU, 0.51s total GPU, 0.51s total wall, 2084x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031541ms GPU, 1.065855ms CPU, 0.33s total GPU, 0.37s total wall, 324x 
Pass: Batch: 1.010404ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.454546ms GPU, 5.489589ms CPU, 1.67s total GPU, 1.70s total wall, 306x 
Pass: Batch: 5.441653ms GPU, 1.67s total GPU, 1.67s total wall, 306x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277215ms GPU, 0.311179ms CPU, 0.12s total GPU, 0.17s total wall, 432x 
Pass: Batch: 0.242349ms GPU, 0.50s total GPU, 0.50s total wall, 2082x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.033403ms GPU, 1.067734ms CPU, 0.34s total GPU, 0.37s total wall, 326x 
Pass: Batch: 1.011993ms GPU, 0.52s total GPU, 0.52s total wall, 513x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.462216ms GPU, 5.497114ms CPU, 1.87s total GPU, 1.91s total wall, 342x 
Pass: Batch: 5.450758ms GPU, 1.86s total GPU, 1.86s total wall, 342x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277110ms GPU, 0.311147ms CPU, 0.08s total GPU, 0.12s total wall, 306x 
Pass: Batch: 0.242500ms GPU, 0.50s total GPU, 0.50s total wall, 2074x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.278357ms GPU, 0.312310ms CPU, 0.08s total GPU, 0.12s total wall, 304x 
Pass: Batch: 0.242596ms GPU, 0.50s total GPU, 0.50s total wall, 2075x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196326ms GPU, 0.225011ms CPU, 0.06s total GPU, 0.09s total wall, 312x 
Pass: Batch: 0.161489ms GPU, 1.48s total GPU, 1.48s total wall, 9165x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.758142ms GPU, 0.788205ms CPU, 0.27s total GPU, 0.30s total wall, 352x 
Pass: Batch: 0.741528ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.209324ms GPU, 4.238494ms CPU, 1.39s total GPU, 1.43s total wall, 330x 
Pass: Batch: 4.205348ms GPU, 1.39s total GPU, 1.39s total wall, 330x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.194144ms GPU, 0.222672ms CPU, 0.08s total GPU, 0.12s total wall, 404x 
Pass: Batch: 0.159443ms GPU, 1.49s total GPU, 1.49s total wall, 9330x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.748873ms GPU, 0.779020ms CPU, 0.28s total GPU, 0.32s total wall, 376x 
Pass: Batch: 0.731274ms GPU, 0.52s total GPU, 0.52s total wall, 712x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.189328ms GPU, 4.218471ms CPU, 1.31s total GPU, 1.34s total wall, 312x 
Pass: Batch: 4.183115ms GPU, 1.31s total GPU, 1.31s total wall, 312x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.195842ms GPU, 0.224452ms CPU, 0.08s total GPU, 0.12s total wall, 386x 
Pass: Batch: 0.161325ms GPU, 1.48s total GPU, 1.48s total wall, 9159x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.754602ms GPU, 0.784458ms CPU, 0.25s total GPU, 0.29s total wall, 334x 
Pass: Batch: 0.737749ms GPU, 0.52s total GPU, 0.52s total wall, 705x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.207618ms GPU, 4.236796ms CPU, 1.47s total GPU, 1.51s total wall, 350x 
Pass: Batch: 4.201770ms GPU, 1.47s total GPU, 1.47s total wall, 350x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196335ms GPU, 0.224933ms CPU, 0.07s total GPU, 0.11s total wall, 362x 
Pass: Batch: 0.161628ms GPU, 1.48s total GPU, 1.48s total wall, 9147x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196780ms GPU, 0.225301ms CPU, 0.07s total GPU, 0.10s total wall, 338x 
Pass: Batch: 0.161727ms GPU, 1.46s total GPU, 1.46s total wall, 9039x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.484351ms GPU, 0.541537ms CPU, 0.15s total GPU, 0.19s total wall, 304x 
Pass: Batch: 0.447292ms GPU, 0.52s total GPU, 0.52s total wall, 1155x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.550607ms GPU, 1.608853ms CPU, 0.48s total GPU, 0.52s total wall, 312x 
Pass: Batch: 1.524685ms GPU, 0.52s total GPU, 0.52s total wall, 341x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.564717ms GPU, 7.622674ms CPU, 2.38s total GPU, 2.42s total wall, 314x 
Pass: Batch: 7.543602ms GPU, 2.37s total GPU, 2.37s total wall, 314x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.483629ms GPU, 0.540430ms CPU, 0.18s total GPU, 0.23s total wall, 370x 
Pass: Batch: 0.447335ms GPU, 0.52s total GPU, 0.52s total wall, 1159x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.551793ms GPU, 1.609744ms CPU, 0.54s total GPU, 0.59s total wall, 350x 
Pass: Batch: 1.526228ms GPU, 0.53s total GPU, 0.53s total wall, 350x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.564860ms GPU, 7.622436ms CPU, 2.39s total GPU, 2.43s total wall, 316x 
Pass: Batch: 7.544173ms GPU, 2.38s total GPU, 2.38s total wall, 316x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.484256ms GPU, 0.541047ms CPU, 0.17s total GPU, 0.21s total wall, 344x 
Pass: Batch: 0.447339ms GPU, 0.52s total GPU, 0.52s total wall, 1158x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.551530ms GPU, 1.609101ms CPU, 1.44s total GPU, 1.56s total wall, 928x 
Pass: Batch: 1.529526ms GPU, 1.42s total GPU, 1.42s total wall, 928x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.559603ms GPU, 7.615998ms CPU, 2.43s total GPU, 2.48s total wall, 322x 
Pass: Batch: 7.538389ms GPU, 2.43s total GPU, 2.43s total wall, 322x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.516102ms GPU, 1.572234ms CPU, 0.55s total GPU, 0.59s total wall, 362x 
Pass: Batch: 1.483651ms GPU, 0.54s total GPU, 0.54s total wall, 362x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.514397ms GPU, 1.570394ms CPU, 0.49s total GPU, 0.53s total wall, 322x 
Pass: Batch: 1.481778ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.447526ms GPU, 0.497348ms CPU, 0.14s total GPU, 0.18s total wall, 324x 
Pass: Batch: 0.416760ms GPU, 0.51s total GPU, 0.51s total wall, 1234x
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.477549ms GPU, 1.527712ms CPU, 0.45s total GPU, 0.48s total wall, 302x 
Pass: Batch: 1.459108ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.028380ms GPU, 7.078372ms CPU, 2.39s total GPU, 2.43s total wall, 340x 
Pass: Batch: 7.010702ms GPU, 2.38s total GPU, 2.38s total wall, 340x
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.487038ms GPU, 1.536945ms CPU, 0.66s total GPU, 0.72s total wall, 446x 
Pass: Batch: 1.458146ms GPU, 0.65s total GPU, 0.65s total wall, 446x
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 11.092551ms GPU, 11.142634ms CPU, 4.77s total GPU, 4.82s total wall, 430x 
Pass: Batch: 11.026192ms GPU, 4.74s total GPU, 4.74s total wall, 430x
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 87.383028ms GPU, 87.434157ms CPU, 15.03s total GPU, 15.05s total wall, 172x 
Pass: Batch: 87.280067ms GPU, 15.01s total GPU, 15.01s total wall, 172x
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.486914ms GPU, 1.536622ms CPU, 0.57s total GPU, 0.62s total wall, 386x 
Pass: Batch: 1.457797ms GPU, 0.56s total GPU, 0.56s total wall, 386x
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 11.093795ms GPU, 11.143883ms CPU, 4.53s total GPU, 4.58s total wall, 408x 
Pass: Batch: 11.027150ms GPU, 4.50s total GPU, 4.50s total wall, 408x
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 87.376211ms GPU, 87.427386ms CPU, 15.03s total GPU, 15.05s total wall, 172x 
Pass: Batch: 87.278380ms GPU, 15.01s total GPU, 15.01s total wall, 172x
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.486961ms GPU, 1.536902ms CPU, 0.46s total GPU, 0.50s total wall, 308x 
Pass: Batch: 1.457899ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.487340ms GPU, 1.537124ms CPU, 0.51s total GPU, 0.56s total wall, 346x 
Pass: Batch: 1.457999ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.537002ms GPU, 1.559979ms CPU, 0.46s total GPU, 0.49s total wall, 300x 
Pass: Batch: 1.511862ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.086707ms GPU, 11.109694ms CPU, 4.04s total GPU, 4.07s total wall, 364x 
Pass: Batch: 11.064430ms GPU, 4.03s total GPU, 4.03s total wall, 364x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.571980ms GPU, 87.596456ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.522269ms GPU, 15.05s total GPU, 15.05s total wall, 172x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541564ms GPU, 1.565504ms CPU, 0.47s total GPU, 0.49s total wall, 302x 
Pass: Batch: 1.512513ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.089169ms GPU, 11.112779ms CPU, 5.03s total GPU, 5.08s total wall, 454x 
Pass: Batch: 11.065118ms GPU, 5.02s total GPU, 5.02s total wall, 454x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.572137ms GPU, 87.598254ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.523948ms GPU, 15.05s total GPU, 15.05s total wall, 172x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541777ms GPU, 1.565513ms CPU, 0.47s total GPU, 0.49s total wall, 302x 
Pass: Batch: 1.512791ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.089598ms GPU, 11.113206ms CPU, 6.12s total GPU, 6.17s total wall, 552x 
Pass: Batch: 11.065643ms GPU, 6.11s total GPU, 6.11s total wall, 552x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.573712ms GPU, 87.597821ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.524916ms GPU, 15.05s total GPU, 15.05s total wall, 172x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541918ms GPU, 1.565810ms CPU, 0.46s total GPU, 0.49s total wall, 300x 
Pass: Batch: 1.512714ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541768ms GPU, 1.565616ms CPU, 0.47s total GPU, 0.49s total wall, 302x 
Pass: Batch: 1.512685ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492579ms GPU, 1.510170ms CPU, 0.53s total GPU, 0.56s total wall, 354x 
Pass: Batch: 1.487716ms GPU, 0.53s total GPU, 0.53s total wall, 354x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.962223ms GPU, 10.979993ms CPU, 3.33s total GPU, 3.36s total wall, 304x 
Pass: Batch: 10.956123ms GPU, 3.33s total GPU, 3.33s total wall, 304x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 87.018029ms GPU, 87.036374ms CPU, 15.05s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.014061ms GPU, 15.05s total GPU, 15.05s total wall, 173x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492674ms GPU, 1.510029ms CPU, 0.51s total GPU, 0.54s total wall, 344x 
Pass: Batch: 1.487828ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.962312ms GPU, 10.980022ms CPU, 3.38s total GPU, 3.40s total wall, 308x 
Pass: Batch: 10.956574ms GPU, 3.37s total GPU, 3.37s total wall, 308x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 87.022030ms GPU, 87.041704ms CPU, 15.05s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.017128ms GPU, 15.05s total GPU, 15.05s total wall, 173x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492612ms GPU, 1.510082ms CPU, 0.58s total GPU, 0.61s total wall, 388x 
Pass: Batch: 1.487687ms GPU, 0.58s total GPU, 0.58s total wall, 388x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.962495ms GPU, 10.980274ms CPU, 9.21s total GPU, 9.28s total wall, 840x 
Pass: Batch: 10.956450ms GPU, 9.20s total GPU, 9.20s total wall, 840x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 87.020463ms GPU, 87.039931ms CPU, 15.05s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.013259ms GPU, 15.05s total GPU, 15.05s total wall, 173x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492742ms GPU, 1.510127ms CPU, 0.47s total GPU, 0.49s total wall, 312x 
Pass: Batch: 1.487887ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492734ms GPU, 1.510234ms CPU, 0.70s total GPU, 0.74s total wall, 466x 
Pass: Batch: 1.487810ms GPU, 0.69s total GPU, 0.69s total wall, 466x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.262522ms GPU, 1.275889ms CPU, 1.01s total GPU, 1.06s total wall, 798x 
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.810327ms GPU, 3.825016ms CPU, 3.80s total GPU, 3.86s total wall, 996x 
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 12.022768ms GPU, 12.036227ms CPU, 14.92s total GPU, 15.01s total wall, 1241x 
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.660472ms GPU, 1.673877ms CPU, 1.65s total GPU, 1.71s total wall, 992x 
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.968313ms GPU, 2.981357ms CPU, 2.45s total GPU, 2.51s total wall, 826x 
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.530598ms GPU, 5.543889ms CPU, 5.84s total GPU, 5.91s total wall, 1056x 
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.825955ms GPU, 3.839043ms CPU, 4.61s total GPU, 4.69s total wall, 1204x 
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.233200ms GPU, 6.261541ms CPU, 2.74s total GPU, 2.78s total wall, 440x 
Pass: Batch: 6.247113ms GPU, 2.75s total GPU, 2.75s total wall, 440x
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.206289ms GPU, 6.234401ms CPU, 3.56s total GPU, 3.61s total wall, 574x 
Pass: Batch: 6.245889ms GPU, 3.59s total GPU, 3.59s total wall, 574x
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 6.278012ms GPU, 6.306201ms CPU, 2.41s total GPU, 2.44s total wall, 384x 
Pass: Batch: 6.269788ms GPU, 2.41s total GPU, 2.41s total wall, 384x
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 7.926701ms GPU, 7.955130ms CPU, 2.92s total GPU, 2.95s total wall, 368x 
Pass: Batch: 7.886638ms GPU, 2.90s total GPU, 2.90s total wall, 368x
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 10.980803ms GPU, 11.008967ms CPU, 3.76s total GPU, 3.78s total wall, 342x 
Pass: Batch: 10.937189ms GPU, 3.74s total GPU, 3.74s total wall, 342x
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 11.636424ms GPU, 11.664649ms CPU, 5.10s total GPU, 5.13s total wall, 438x 
Pass: Batch: 11.593236ms GPU, 5.08s total GPU, 5.08s total wall, 438x
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 25.405990ms GPU, 25.434183ms CPU, 14.96s total GPU, 15.01s total wall, 589x 
Pass: Batch: 25.470319ms GPU, 15.00s total GPU, 15.00s total wall, 589x
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.046141ms GPU, 11.071364ms CPU, 4.26s total GPU, 4.30s total wall, 386x 
Pass: Batch: 11.025820ms GPU, 4.26s total GPU, 4.26s total wall, 386x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.084635ms GPU, 11.110428ms CPU, 4.48s total GPU, 4.52s total wall, 404x 
Pass: Batch: 11.063094ms GPU, 4.47s total GPU, 4.47s total wall, 404x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 11.200035ms GPU, 11.225272ms CPU, 4.46s total GPU, 4.50s total wall, 398x 
Pass: Batch: 11.174728ms GPU, 4.45s total GPU, 4.45s total wall, 398x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.265323ms GPU, 18.290825ms CPU, 8.18s total GPU, 8.23s total wall, 448x 
Pass: Batch: 18.239395ms GPU, 8.17s total GPU, 8.17s total wall, 448x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 40.335011ms GPU, 40.360786ms CPU, 14.96s total GPU, 15.00s total wall, 371x 
Pass: Batch: 40.308339ms GPU, 14.95s total GPU, 14.95s total wall, 371x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 51.174282ms GPU, 51.200916ms CPU, 14.99s total GPU, 15.02s total wall, 293x 
Pass: Batch: 51.149958ms GPU, 14.99s total GPU, 14.99s total wall, 293x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 44.338365ms GPU, 44.364762ms CPU, 14.99s total GPU, 15.01s total wall, 338x 
Pass: Batch: 44.360483ms GPU, 14.99s total GPU, 14.99s total wall, 338x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031420ms GPU, 1.065911ms CPU, 0.36s total GPU, 0.40s total wall, 352x 
Pass: Batch: 1.010139ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031060ms GPU, 1.065715ms CPU, 0.40s total GPU, 0.44s total wall, 386x 
Pass: Batch: 1.009909ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031031ms GPU, 1.065712ms CPU, 0.32s total GPU, 0.35s total wall, 310x 
Pass: Batch: 1.009843ms GPU, 0.52s total GPU, 0.52s total wall, 516x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.032490ms GPU, 1.066930ms CPU, 0.34s total GPU, 0.37s total wall, 328x 
Pass: Batch: 1.010843ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.033304ms GPU, 1.067749ms CPU, 0.31s total GPU, 0.35s total wall, 304x 
Pass: Batch: 1.011778ms GPU, 0.52s total GPU, 0.52s total wall, 514x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.026662ms GPU, 1.061083ms CPU, 0.41s total GPU, 0.45s total wall, 396x 
Pass: Batch: 1.005279ms GPU, 0.52s total GPU, 0.52s total wall, 518x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.726102ms GPU, 3.760603ms CPU, 1.25s total GPU, 1.29s total wall, 336x 
Pass: Batch: 3.706770ms GPU, 1.25s total GPU, 1.25s total wall, 336x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.759021ms GPU, 0.789062ms CPU, 0.25s total GPU, 0.28s total wall, 328x 
Pass: Batch: 0.742179ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.758404ms GPU, 0.788496ms CPU, 0.24s total GPU, 0.27s total wall, 312x 
Pass: Batch: 0.741973ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.758649ms GPU, 0.788752ms CPU, 0.27s total GPU, 0.31s total wall, 356x 
Pass: Batch: 0.741871ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.759418ms GPU, 0.789574ms CPU, 0.42s total GPU, 0.48s total wall, 556x 
Pass: Batch: 0.742615ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.759326ms GPU, 0.789351ms CPU, 0.45s total GPU, 0.52s total wall, 598x 
Pass: Batch: 0.742913ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.751076ms GPU, 0.781339ms CPU, 0.25s total GPU, 0.28s total wall, 328x 
Pass: Batch: 0.734286ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.701310ms GPU, 2.730544ms CPU, 0.95s total GPU, 0.99s total wall, 352x 
Pass: Batch: 2.676995ms GPU, 0.94s total GPU, 0.94s total wall, 352x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.486981ms GPU, 1.538616ms CPU, 0.45s total GPU, 0.49s total wall, 304x 
Pass: Batch: 1.467539ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.487093ms GPU, 1.538920ms CPU, 0.46s total GPU, 0.50s total wall, 308x 
Pass: Batch: 1.468168ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.487481ms GPU, 1.539110ms CPU, 0.46s total GPU, 0.50s total wall, 312x 
Pass: Batch: 1.468237ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.488510ms GPU, 1.540223ms CPU, 0.48s total GPU, 0.52s total wall, 324x 
Pass: Batch: 1.468761ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.098448ms GPU, 1.150078ms CPU, 0.61s total GPU, 0.68s total wall, 556x 
Pass: Batch: 1.080165ms GPU, 0.60s total GPU, 0.60s total wall, 556x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.090682ms GPU, 1.142596ms CPU, 0.38s total GPU, 0.42s total wall, 348x 
Pass: Batch: 1.071327ms GPU, 0.52s total GPU, 0.52s total wall, 486x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.318270ms GPU, 5.369757ms CPU, 1.67s total GPU, 1.71s total wall, 314x 
Pass: Batch: 5.297801ms GPU, 1.66s total GPU, 1.66s total wall, 314x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.960389ms GPU, 10.978226ms CPU, 4.08s total GPU, 4.11s total wall, 372x 
Pass: Batch: 10.955523ms GPU, 4.08s total GPU, 4.08s total wall, 372x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.962419ms GPU, 10.980518ms CPU, 3.49s total GPU, 3.51s total wall, 318x 
Pass: Batch: 10.955235ms GPU, 3.48s total GPU, 3.48s total wall, 318x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.961667ms GPU, 10.979446ms CPU, 3.90s total GPU, 3.93s total wall, 356x 
Pass: Batch: 10.956823ms GPU, 3.90s total GPU, 3.90s total wall, 356x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.961931ms GPU, 10.979678ms CPU, 4.17s total GPU, 4.20s total wall, 380x 
Pass: Batch: 10.956382ms GPU, 4.16s total GPU, 4.16s total wall, 380x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.961265ms GPU, 10.978883ms CPU, 3.40s total GPU, 3.43s total wall, 310x 
Pass: Batch: 10.955753ms GPU, 3.40s total GPU, 3.40s total wall, 310x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.962010ms GPU, 10.979727ms CPU, 3.35s total GPU, 3.38s total wall, 306x 
Pass: Batch: 10.956174ms GPU, 3.35s total GPU, 3.35s total wall, 306x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 43.721462ms GPU, 43.739381ms CPU, 15.00s total GPU, 15.02s total wall, 343x 
Pass: Batch: 43.715769ms GPU, 14.99s total GPU, 14.99s total wall, 343x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    694x | 288.500 us | 1.48% | 277.807 us | 1.53% |   7.730T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    748x |   1.076 ms | 0.63% |   1.065 ms | 0.63% |  16.134T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1318x |   5.774 ms | 0.32% |   5.762 ms | 0.32% |  23.852T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    698x | 289.045 us | 1.41% | 278.495 us | 1.43% |   7.711T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    958x |   1.078 ms | 0.44% |   1.067 ms | 0.43% |  16.102T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1138x |   5.801 ms | 0.33% |   5.789 ms | 0.33% |  23.740T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    796x | 314.267 us | 1.28% | 303.549 us | 1.30% |   7.075T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    866x |   1.100 ms | 0.39% |   1.088 ms | 0.39% |  15.783T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1196x |   5.785 ms | 0.34% |   5.773 ms | 0.34% |  23.807T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    395x |  37.933 ms | 0.04% |  37.921 ms | 0.04% |  56.631G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    380x |  39.409 ms | 0.04% |  39.397 ms | 0.04% |  54.508G |         |            |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    572x | 266.339 us | 1.41% | 254.709 us | 1.42% |   8.431T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    908x |   1.054 ms | 0.54% |   1.043 ms | 0.58% |  16.478T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1086x |   5.630 ms | 0.31% |   5.619 ms | 0.32% |  24.461T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    570x | 267.334 us | 1.22% | 256.132 us | 1.24% |   8.384T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    692x |   1.049 ms | 0.34% |   1.038 ms | 0.33% |  16.555T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1114x |   5.646 ms | 0.31% |   5.634 ms | 0.31% |  24.394T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    616x | 269.437 us | 1.40% | 258.168 us | 1.41% |   8.318T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    728x |   1.051 ms | 0.30% |   1.041 ms | 0.28% |  16.504T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    972x |   5.646 ms | 0.63% |   5.634 ms | 0.63% |  24.394T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    463x |  32.351 ms | 0.04% |  32.340 ms | 0.04% |  66.403G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    445x |  33.710 ms | 0.05% |  33.699 ms | 0.05% |  63.726G |         |            |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    326x | 977.990 us | 0.31% | 953.136 us | 0.30% |   2.253T |    545x | 950.885 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    518x |   6.289 ms | 0.75% |   6.264 ms | 0.75% |   2.743T |    518x |   6.278 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    310x |  48.381 ms | 0.60% |  48.354 ms | 0.60% |   2.842T |    310x |  48.451 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    304x | 980.128 us | 0.32% | 954.164 us | 0.29% |   2.251T |    546x | 952.456 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    360x |   6.294 ms | 0.85% |   6.268 ms | 0.86% |   2.741T |    360x |   6.303 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    309x |  48.508 ms | 0.56% |  48.482 ms | 0.56% |   2.835T |    309x |  48.497 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    304x | 980.173 us | 0.35% | 954.461 us | 0.33% |   2.250T |    544x | 952.718 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    350x |   6.293 ms | 0.87% |   6.267 ms | 0.87% |   2.741T |    350x |   6.305 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    309x |  48.513 ms | 0.58% |  48.486 ms | 0.58% |   2.835T |    309x |  49.229 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    334x |   4.691 ms | 0.10% |   4.666 ms | 0.10% | 460.250G |    334x |   4.644 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    390x |   5.143 ms | 0.09% |   5.118 ms | 0.08% | 419.622G |    390x |   5.096 ms |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    480x |   1.604 ms | 0.10% |   1.581 ms | 0.07% |   1.358T |    480x |   1.556 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    316x |  11.066 ms | 0.02% |  11.042 ms | 0.02% |   1.556T |    316x |  11.016 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.059 ms | 0.20% |  87.034 ms | 0.20% |   1.579T |    173x |  87.072 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    306x |   1.607 ms | 0.08% |   1.583 ms | 0.08% |   1.356T |    335x |   1.557 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    326x |  11.066 ms | 0.02% |  11.042 ms | 0.02% |   1.556T |    326x |  11.021 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    173x |  87.082 ms | 0.20% |  87.057 ms | 0.20% |   1.579T |    173x |  87.078 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    462x |   1.607 ms | 0.08% |   1.583 ms | 0.07% |   1.356T |    462x |   1.557 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    354x |  11.066 ms | 0.02% |  11.042 ms | 0.02% |   1.556T |    354x |  11.039 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.094 ms | 0.21% |  87.069 ms | 0.21% |   1.578T |    173x |  87.075 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    380x |   8.385 ms | 0.09% |   8.361 ms | 0.08% | 256.853G |    380x |   8.336 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    416x |   9.241 ms | 0.07% |   9.216 ms | 0.07% | 233.006G |    416x |   9.192 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    352x |   1.328 ms | 0.11% |   1.311 ms | 0.07% |   1.639T |    400x |   1.309 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    324x |   9.560 ms | 0.12% |   9.542 ms | 0.12% |   1.800T |    324x |   9.569 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    197x |  76.182 ms | 0.00% |  76.164 ms | 0.00% |   1.805T |    197x |  76.162 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    338x |   1.331 ms | 0.09% |   1.313 ms | 0.08% |   1.635T |    399x |   1.311 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    598x |   9.586 ms | 0.04% |   9.568 ms | 0.02% |   1.796T |    598x |   9.565 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    197x |  76.182 ms | 0.00% |  76.164 ms | 0.00% |   1.805T |    197x |  76.162 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    412x |   1.331 ms | 0.11% |   1.313 ms | 0.10% |   1.635T |    412x |   1.311 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    384x |   9.584 ms | 0.02% |   9.566 ms | 0.02% |   1.796T |    384x |   9.565 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    197x |  76.183 ms | 0.01% |  76.164 ms | 0.00% |   1.805T |    197x |  76.162 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    362x |   1.330 ms | 0.10% |   1.313 ms | 0.10% |   1.636T |    399x |   1.311 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    302x |   1.330 ms | 0.10% |   1.313 ms | 0.09% |   1.635T |    399x |   1.311 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    318x | 467.740 us | 0.22% | 427.872 us | 0.17% |   5.019T |   1323x | 390.310 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    314x |   1.625 ms | 0.10% |   1.584 ms | 0.10% |  10.844T |    334x |   1.566 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    492x |   7.889 ms | 0.04% |   7.849 ms | 0.04% |  17.511T |    492x |   7.825 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |     10x | 468.701 us | 0.17% | 428.000 us | 0.00% |   5.017T |   1328x | 390.358 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    346x |   1.625 ms | 0.11% |   1.585 ms | 0.09% |  10.839T |    346x |   1.566 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    496x |   7.884 ms | 0.11% |   7.843 ms | 0.11% |  17.524T |    496x |   7.815 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    322x | 468.011 us | 0.27% | 427.874 us | 0.16% |   5.019T |   1329x | 390.364 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    394x |   1.626 ms | 0.10% |   1.585 ms | 0.09% |  10.837T |    394x |   1.566 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    350x |   7.879 ms | 0.06% |   7.838 ms | 0.06% |  17.534T |    350x |   7.817 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    332x | 468.834 us | 0.27% | 428.865 us | 0.24% |   5.007T |   1312x | 391.202 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    312x | 469.077 us | 0.68% | 428.929 us | 0.24% |   5.007T |   1316x | 391.322 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    362x | 344.882 us | 0.30% | 304.925 us | 0.24% |   7.043T |   1908x | 267.438 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    326x |   1.146 ms | 0.14% |   1.106 ms | 0.13% |  15.534T |    482x |   1.082 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    326x |   6.026 ms | 0.06% |   5.986 ms | 0.06% |  22.962T |    326x |   5.971 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    540x | 343.953 us | 0.66% | 304.004 us | 0.34% |   7.064T |   1927x | 267.488 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    394x |   1.144 ms | 0.18% |   1.103 ms | 0.18% |  15.569T |    480x |   1.082 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    410x |   6.028 ms | 0.05% |   5.987 ms | 0.05% |  22.956T |    410x |   5.973 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    302x | 343.665 us | 0.34% | 303.708 us | 0.31% |   7.071T |   1937x | 266.200 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    352x |   1.144 ms | 0.18% |   1.103 ms | 0.17% |  15.573T |    482x |   1.082 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    338x |   6.029 ms | 0.05% |   5.988 ms | 0.05% |  22.952T |    338x |   5.974 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    378x | 344.730 us | 0.43% | 304.666 us | 0.28% |   7.049T |   1908x | 266.967 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    352x | 345.772 us | 0.40% | 305.721 us | 0.30% |   7.024T |   1910x | 267.222 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    328x | 259.242 us | 0.47% | 224.365 us | 0.34% |   9.571T |   2708x | 186.076 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    702x | 866.661 us | 0.22% | 830.617 us | 0.21% |  20.683T |    702x | 813.050 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    318x |   4.776 ms | 0.07% |   4.741 ms | 0.07% |  28.992T |    318x |   4.734 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    360x | 258.384 us | 0.51% | 223.695 us | 0.40% |   9.600T |   2719x | 186.076 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    352x | 866.778 us | 0.25% | 830.748 us | 0.23% |  20.680T |    641x | 813.687 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    396x |   4.777 ms | 0.06% |   4.742 ms | 0.06% |  28.980T |    396x |   4.736 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    616x | 258.434 us | 0.48% | 223.713 us | 0.37% |   9.599T |   2714x | 186.065 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    322x | 867.414 us | 0.29% | 830.917 us | 0.22% |  20.676T |    645x | 813.756 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    330x |   4.778 ms | 0.16% |   4.742 ms | 0.06% |  28.985T |    330x |   4.736 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    582x | 258.564 us | 0.46% | 223.751 us | 0.36% |   9.598T |   2692x | 186.196 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    308x | 258.755 us | 0.48% | 224.007 us | 0.37% |   9.587T |   2706x | 186.302 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    476x | 434.298 us | 0.29% | 400.317 us | 0.21% |   5.364T |   1404x | 365.699 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    330x |   1.542 ms | 0.13% |   1.508 ms | 0.12% |  11.394T |    351x |   1.486 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    358x |   7.342 ms | 0.04% |   7.308 ms | 0.04% |  18.808T |    358x |   7.289 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    452x | 433.709 us | 0.51% | 399.842 us | 0.22% |   5.371T |   1405x | 365.002 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    362x |   1.543 ms | 0.14% |   1.509 ms | 0.13% |  11.385T |    362x |   1.487 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    426x |   7.342 ms | 0.14% |   7.306 ms | 0.04% |  18.811T |    426x |   7.287 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    570x | 433.964 us | 0.30% | 399.953 us | 0.22% |   5.369T |   1403x | 365.020 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    352x |   1.544 ms | 0.16% |   1.510 ms | 0.13% |  11.377T |    352x |   1.488 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    330x |   7.344 ms | 0.04% |   7.310 ms | 0.04% |  18.801T |    330x |   7.291 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    366x | 435.319 us | 0.30% | 401.315 us | 0.22% |   5.351T |   1400x | 366.498 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    302x | 435.075 us | 0.26% | 401.142 us | 0.22% |   5.353T |   1395x | 366.508 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    390x | 311.462 us | 0.33% | 277.523 us | 0.27% |   7.738T |   2087x | 243.019 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    360x |   1.065 ms | 0.21% |   1.031 ms | 0.19% |  16.664T |    515x |   1.009 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    450x |   5.492 ms | 0.05% |   5.457 ms | 0.05% |  25.184T |    450x |   5.446 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    434x | 311.039 us | 0.51% | 277.011 us | 0.32% |   7.752T |   2084x | 242.388 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    324x |   1.066 ms | 0.16% |   1.032 ms | 0.15% |  16.655T |    515x |   1.010 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    306x |   5.490 ms | 0.05% |   5.455 ms | 0.05% |  25.197T |    306x |   5.442 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    432x | 311.179 us | 0.33% | 277.215 us | 0.29% |   7.747T |   2082x | 242.349 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    326x |   1.068 ms | 0.16% |   1.033 ms | 0.15% |  16.625T |    513x |   1.012 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    342x |   5.497 ms | 0.05% |   5.462 ms | 0.05% |  25.162T |    342x |   5.451 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    306x | 311.147 us | 0.37% | 277.110 us | 0.30% |   7.750T |   2074x | 242.500 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    304x | 312.310 us | 0.35% | 278.357 us | 0.31% |   7.715T |   2075x | 242.596 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    312x | 225.011 us | 0.61% | 196.326 us | 0.50% |  10.938T |   9165x | 161.489 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    352x | 788.205 us | 0.23% | 758.142 us | 0.22% |  22.660T |    701x | 741.528 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    330x |   4.238 ms | 0.07% |   4.209 ms | 0.06% |  32.651T |    330x |   4.205 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    404x | 222.672 us | 0.54% | 194.144 us | 0.43% |  11.061T |   9330x | 159.443 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    376x | 779.020 us | 0.24% | 748.873 us | 0.23% |  22.941T |    712x | 731.274 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    312x |   4.218 ms | 0.06% |   4.189 ms | 0.06% |  32.807T |    312x |   4.183 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    386x | 224.452 us | 0.71% | 195.842 us | 0.51% |  10.965T |   9159x | 161.325 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    334x | 784.458 us | 0.22% | 754.602 us | 0.22% |  22.767T |    705x | 737.749 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    350x |   4.237 ms | 0.08% |   4.208 ms | 0.08% |  32.664T |    350x |   4.202 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    362x | 224.933 us | 0.62% | 196.335 us | 0.51% |  10.938T |   9147x | 161.628 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    338x | 225.301 us | 0.61% | 196.780 us | 0.43% |  10.913T |   9039x | 161.727 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    304x | 541.537 us | 0.54% | 484.351 us | 0.19% |   4.434T |   1155x | 447.292 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    312x |   1.609 ms | 0.12% |   1.551 ms | 0.10% |  11.079T |    341x |   1.525 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    314x |   7.623 ms | 0.05% |   7.565 ms | 0.05% |  18.168T |    314x |   7.544 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    370x | 540.430 us | 0.27% | 483.629 us | 0.24% |   4.440T |   1159x | 447.335 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    350x |   1.610 ms | 0.10% |   1.552 ms | 0.10% |  11.071T |    350x |   1.526 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    316x |   7.622 ms | 0.06% |   7.565 ms | 0.05% |  18.168T |    316x |   7.544 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    344x | 541.047 us | 0.22% | 484.256 us | 0.16% |   4.435T |   1158x | 447.339 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    928x |   1.609 ms | 0.11% |   1.552 ms | 0.09% |  11.073T |    928x |   1.530 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    322x |   7.616 ms | 0.06% |   7.560 ms | 0.05% |  18.181T |    322x |   7.538 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  10 |     1.05e-16 |    5.67e+00 |   2147483648 |    362x |   1.572 ms | 0.10% |   1.516 ms | 0.08% |   1.416T |    362x |   1.484 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1257003 |     1.33e-16 |    2.48e+00 |   2147483648 |    322x |   1.570 ms | 0.10% |   1.514 ms | 0.09% |   1.418T |    352x |   1.482 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    324x | 497.348 us | 0.30% | 447.526 us | 0.30% |   4.799T |   1234x | 416.760 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    302x |   1.528 ms | 0.11% |   1.478 ms | 0.10% |  11.627T |    357x |   1.459 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    340x |   7.078 ms | 0.08% |   7.028 ms | 0.08% |  19.555T |    340x |   7.011 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1016574 |     5.92e-16 |    8.85e-01 |   2147483648 |    446x |   1.537 ms | 0.08% |   1.487 ms | 0.07% |   1.444T |    446x |   1.458 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5594309 |     1.31e-15 |    2.42e+00 |  17179869184 |    430x |  11.143 ms | 0.02% |  11.093 ms | 0.02% |   1.549T |    430x |  11.026 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.07e-15 |    2.67e+00 | 137438953472 |    172x |  87.434 ms | 0.01% |  87.383 ms | 0.01% |   1.573T |    172x |  87.280 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           243145439 |     5.92e-16 |    8.86e-01 |   2147483648 |    386x |   1.537 ms | 0.09% |   1.487 ms | 0.08% |   1.444T |    386x |   1.458 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             7101512 |     1.31e-15 |    2.34e+00 |  17179869184 |    408x |  11.144 ms | 0.02% |  11.094 ms | 0.02% |   1.549T |    408x |  11.027 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.07e-15 |    2.61e+00 | 137438953472 |    172x |  87.427 ms | 0.01% |  87.376 ms | 0.01% |   1.573T |    172x |  87.278 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  10 |     1.05e-16 |    5.67e+00 |   2147483648 |    308x |   1.537 ms | 0.09% |   1.487 ms | 0.08% |   1.444T |    358x |   1.458 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1257003 |     1.33e-16 |    2.48e+00 |   2147483648 |    346x |   1.537 ms | 0.09% |   1.487 ms | 0.08% |   1.444T |    358x |   1.458 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    300x |   1.560 ms | 0.08% |   1.537 ms | 0.08% |   1.397T |    346x |   1.512 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    364x |  11.110 ms | 0.01% |  11.087 ms | 0.01% |   1.550T |    364x |  11.064 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    172x |  87.596 ms | 0.00% |  87.572 ms | 0.00% |   1.569T |    172x |  87.522 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.566 ms | 0.08% |   1.542 ms | 0.07% |   1.393T |    346x |   1.513 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             4834829 |     9.29e-16 |    1.42e+00 |  17179869184 |    454x |  11.113 ms | 0.01% |  11.089 ms | 0.01% |   1.549T |    454x |  11.065 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    172x |  87.598 ms | 0.01% |  87.572 ms | 0.01% |   1.569T |    172x |  87.524 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.566 ms | 0.08% |   1.542 ms | 0.07% |   1.393T |    346x |   1.513 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    552x |  11.113 ms | 0.01% |  11.090 ms | 0.01% |   1.549T |    552x |  11.066 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    172x |  87.598 ms | 0.00% |  87.574 ms | 0.00% |   1.569T |    172x |  87.525 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    300x |   1.566 ms | 0.11% |   1.542 ms | 0.07% |   1.393T |    346x |   1.513 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    302x |   1.566 ms | 0.08% |   1.542 ms | 0.07% |   1.393T |    346x |   1.513 ms |
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    354x |   1.510 ms | 0.08% |   1.493 ms | 0.06% |   1.439T |    354x |   1.488 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    304x |  10.980 ms | 0.02% |  10.962 ms | 0.01% |   1.567T |    304x |  10.956 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.036 ms | 0.01% |  87.018 ms | 0.01% |   1.579T |    173x |  87.014 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    344x |   1.510 ms | 0.08% |   1.493 ms | 0.07% |   1.439T |    351x |   1.488 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             4834829 |     9.29e-16 |    1.42e+00 |  17179869184 |    308x |  10.980 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    308x |  10.957 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    173x |  87.042 ms | 0.01% |  87.022 ms | 0.00% |   1.579T |    173x |  87.017 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    388x |   1.510 ms | 0.07% |   1.493 ms | 0.07% |   1.439T |    388x |   1.488 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    840x |  10.980 ms | 0.03% |  10.962 ms | 0.01% |   1.567T |    840x |  10.956 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.040 ms | 0.01% |  87.020 ms | 0.00% |   1.579T |    173x |  87.013 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    312x |   1.510 ms | 0.09% |   1.493 ms | 0.07% |   1.439T |    351x |   1.488 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    466x |   1.510 ms | 0.10% |   1.493 ms | 0.07% |   1.439T |    466x |   1.488 ms |

## bench_dgemm_sweep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |    798x |   1.276 ms | 0.41% |   1.263 ms | 0.40% |  13.608T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |    996x |   3.825 ms | 0.37% |   3.810 ms | 0.37% |   4.509T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1241x |  12.036 ms | 0.15% |  12.023 ms | 0.15% |   1.429T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |    992x |   1.674 ms | 0.37% |   1.660 ms | 0.36% |  10.346T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |    826x |   2.981 ms | 0.19% |   2.968 ms | 0.19% |   5.788T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1056x |   5.544 ms | 0.17% |   5.531 ms | 0.17% |   3.106T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1204x |   3.839 ms | 0.42% |   3.826 ms | 0.42% |  17.961T |         |            |
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    440x |   6.262 ms | 0.77% |   6.233 ms | 0.76% |   2.756T |    440x |   6.247 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    574x |   6.234 ms | 0.48% |   6.206 ms | 0.48% |   2.768T |    574x |   6.246 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    384x |   6.306 ms | 0.41% |   6.278 ms | 0.42% |   2.737T |    384x |   6.270 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    368x |   7.955 ms | 0.12% |   7.927 ms | 0.12% |   2.167T |    368x |   7.887 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    342x |  11.009 ms | 0.06% |  10.981 ms | 0.06% |   1.565T |    342x |  10.937 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    438x |  11.665 ms | 0.05% |  11.636 ms | 0.05% |   1.476T |    438x |  11.593 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    589x |  25.434 ms | 0.40% |  25.406 ms | 0.40% |   2.705T |    589x |  25.470 ms |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    386x |  11.071 ms | 0.02% |  11.046 ms | 0.02% |   1.555T |    386x |  11.026 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    404x |  11.110 ms | 0.04% |  11.085 ms | 0.02% |   1.550T |    404x |  11.063 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    398x |  11.225 ms | 0.03% |  11.200 ms | 0.03% |   1.534T |    398x |  11.175 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    448x |  18.291 ms | 0.08% |  18.265 ms | 0.08% | 940.573G |    448x |  18.239 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    371x |  40.361 ms | 0.03% |  40.335 ms | 0.03% | 425.929G |    371x |  40.308 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    293x |  51.201 ms | 0.02% |  51.174 ms | 0.01% | 335.713G |    293x |  51.150 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    338x |  44.365 ms | 0.17% |  44.338 ms | 0.17% |   1.550T |    338x |  44.360 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    352x |   1.066 ms | 0.15% |   1.031 ms | 0.14% |  16.657T |    515x |   1.010 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    386x |   1.066 ms | 0.15% |   1.031 ms | 0.13% |  16.662T |    515x |   1.010 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    310x |   1.066 ms | 0.15% |   1.031 ms | 0.13% |  16.663T |    516x |   1.010 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    328x |   1.067 ms | 0.15% |   1.032 ms | 0.14% |  16.639T |    515x |   1.011 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    304x |   1.068 ms | 0.16% |   1.033 ms | 0.14% |  16.626T |    514x |   1.012 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    396x |   1.061 ms | 0.14% |   1.027 ms | 0.12% |  16.734T |    518x |   1.005 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    336x |   3.761 ms | 0.07% |   3.726 ms | 0.06% |  18.443T |    336x |   3.707 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    328x | 789.062 us | 0.24% | 759.021 us | 0.24% |  22.634T |    703x | 742.179 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    312x | 788.496 us | 0.26% | 758.404 us | 0.26% |  22.653T |    702x | 741.973 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    356x | 788.752 us | 0.27% | 758.649 us | 0.23% |  22.645T |    703x | 741.871 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    556x | 789.574 us | 0.23% | 759.418 us | 0.23% |  22.622T |    704x | 742.615 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    598x | 789.351 us | 0.22% | 759.326 us | 0.22% |  22.625T |    701x | 742.913 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    328x | 781.339 us | 0.23% | 751.076 us | 0.22% |  22.874T |    710x | 734.286 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    352x |   2.731 ms | 0.09% |   2.701 ms | 0.09% |  25.439T |    352x |   2.677 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    304x |   1.539 ms | 0.13% |   1.487 ms | 0.12% |  11.554T |    355x |   1.468 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    308x |   1.539 ms | 0.13% |   1.487 ms | 0.11% |  11.553T |    355x |   1.468 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    312x |   1.539 ms | 0.13% |   1.487 ms | 0.12% |  11.550T |    355x |   1.468 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    324x |   1.540 ms | 0.15% |   1.489 ms | 0.12% |  11.542T |    356x |   1.469 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    556x |   1.150 ms | 0.20% |   1.098 ms | 0.19% |  15.640T |    556x |   1.080 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    348x |   1.143 ms | 0.23% |   1.091 ms | 0.21% |  15.751T |    486x |   1.071 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    314x |   5.370 ms | 0.06% |   5.318 ms | 0.05% |  12.921T |    314x |   5.298 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    372x |  10.978 ms | 0.01% |  10.960 ms | 0.01% |   1.567T |    372x |  10.956 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    318x |  10.981 ms | 0.04% |  10.962 ms | 0.01% |   1.567T |    318x |  10.955 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    356x |  10.979 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    356x |  10.957 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    380x |  10.980 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    380x |  10.956 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    310x |  10.979 ms | 0.01% |  10.961 ms | 0.01% |   1.567T |    310x |  10.956 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    306x |  10.980 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    306x |  10.956 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    343x |  43.739 ms | 0.01% |  43.721 ms | 0.01% |   1.572T |    343x |  43.716 ms |
