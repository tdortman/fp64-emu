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
Pass: Cold: 1.492403ms GPU, 1.508771ms CPU, 0.54s total GPU, 0.57s total wall, 360x 
Pass: Batch: 1.487855ms GPU, 0.54s total GPU, 0.54s total wall, 360x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.963500ms GPU, 10.980867ms CPU, 3.57s total GPU, 3.60s total wall, 326x 
Pass: Batch: 10.958044ms GPU, 3.57s total GPU, 3.57s total wall, 326x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 87.027979ms GPU, 87.046194ms CPU, 15.06s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.024872ms GPU, 15.06s total GPU, 15.06s total wall, 173x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492617ms GPU, 1.509580ms CPU, 0.45s total GPU, 0.48s total wall, 302x 
Pass: Batch: 1.487773ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.962770ms GPU, 10.980353ms CPU, 3.92s total GPU, 3.96s total wall, 358x 
Pass: Batch: 10.956428ms GPU, 3.92s total GPU, 3.92s total wall, 358x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 87.023847ms GPU, 87.043473ms CPU, 15.06s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.015881ms GPU, 15.05s total GPU, 15.05s total wall, 173x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492607ms GPU, 1.509887ms CPU, 0.30s total GPU, 0.31s total wall, 198x 
Pass: Batch: 1.487662ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.963615ms GPU, 10.980785ms CPU, 3.38s total GPU, 3.40s total wall, 308x 
Pass: Batch: 10.958326ms GPU, 3.38s total GPU, 3.38s total wall, 308x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 87.024628ms GPU, 87.043633ms CPU, 15.06s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.019926ms GPU, 15.05s total GPU, 15.05s total wall, 173x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492419ms GPU, 1.509594ms CPU, 0.45s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.487781ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.492622ms GPU, 1.509616ms CPU, 0.45s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.487621ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541300ms GPU, 1.564606ms CPU, 0.47s total GPU, 0.50s total wall, 304x 
Pass: Batch: 1.512714ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.090178ms GPU, 11.113354ms CPU, 3.44s total GPU, 3.47s total wall, 310x 
Pass: Batch: 11.065981ms GPU, 3.43s total GPU, 3.43s total wall, 310x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.583678ms GPU, 87.607999ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.535603ms GPU, 15.06s total GPU, 15.06s total wall, 172x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541680ms GPU, 1.564982ms CPU, 0.51s total GPU, 0.55s total wall, 334x 
Pass: Batch: 1.512510ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.090508ms GPU, 11.114290ms CPU, 8.54s total GPU, 8.61s total wall, 770x 
Pass: Batch: 11.066649ms GPU, 8.52s total GPU, 8.52s total wall, 770x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.579326ms GPU, 87.604234ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.530346ms GPU, 15.06s total GPU, 15.06s total wall, 172x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541724ms GPU, 1.565065ms CPU, 0.47s total GPU, 0.49s total wall, 302x 
Pass: Batch: 1.512578ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 11.089904ms GPU, 11.113269ms CPU, 6.52s total GPU, 6.58s total wall, 588x 
Pass: Batch: 11.066303ms GPU, 6.51s total GPU, 6.51s total wall, 588x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 87.581350ms GPU, 87.605515ms CPU, 15.06s total GPU, 15.08s total wall, 172x 
Pass: Batch: 87.535596ms GPU, 15.06s total GPU, 15.06s total wall, 172x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541769ms GPU, 1.565071ms CPU, 0.53s total GPU, 0.56s total wall, 344x 
Pass: Batch: 1.512498ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.541869ms GPU, 1.565227ms CPU, 0.46s total GPU, 0.49s total wall, 300x 
Pass: Batch: 1.512418ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.427956ms GPU, 0.467457ms CPU, 0.14s total GPU, 0.17s total wall, 320x 
Pass: Batch: 0.390378ms GPU, 0.52s total GPU, 0.52s total wall, 1327x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.582786ms GPU, 1.622516ms CPU, 0.48s total GPU, 0.51s total wall, 302x 
Pass: Batch: 1.564200ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.843798ms GPU, 7.883596ms CPU, 2.70s total GPU, 2.74s total wall, 344x 
Pass: Batch: 7.822982ms GPU, 2.69s total GPU, 2.69s total wall, 344x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.427496ms GPU, 0.466840ms CPU, 0.13s total GPU, 0.16s total wall, 302x 
Pass: Batch: 0.390403ms GPU, 0.52s total GPU, 0.52s total wall, 1326x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.583482ms GPU, 1.623250ms CPU, 0.55s total GPU, 0.59s total wall, 346x 
Pass: Batch: 1.564823ms GPU, 0.54s total GPU, 0.54s total wall, 346x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.846135ms GPU, 7.886025ms CPU, 2.79s total GPU, 2.83s total wall, 356x 
Pass: Batch: 7.825583ms GPU, 2.79s total GPU, 2.79s total wall, 356x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.427761ms GPU, 0.467098ms CPU, 0.13s total GPU, 0.17s total wall, 312x 
Pass: Batch: 0.390404ms GPU, 0.52s total GPU, 0.52s total wall, 1326x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.584184ms GPU, 1.624040ms CPU, 0.55s total GPU, 0.59s total wall, 350x 
Pass: Batch: 1.565664ms GPU, 0.55s total GPU, 0.55s total wall, 350x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.848070ms GPU, 7.887846ms CPU, 2.83s total GPU, 2.87s total wall, 360x 
Pass: Batch: 7.826787ms GPU, 2.82s total GPU, 2.82s total wall, 360x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.428403ms GPU, 0.467782ms CPU, 0.20s total GPU, 0.25s total wall, 458x 
Pass: Batch: 0.391344ms GPU, 0.52s total GPU, 0.52s total wall, 1322x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.428315ms GPU, 0.467868ms CPU, 0.13s total GPU, 0.16s total wall, 302x 
Pass: Batch: 0.391272ms GPU, 0.52s total GPU, 0.52s total wall, 1319x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.400192ms GPU, 0.433513ms CPU, 0.15s total GPU, 0.19s total wall, 380x 
Pass: Batch: 0.365580ms GPU, 0.51s total GPU, 0.51s total wall, 1402x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.511288ms GPU, 1.544950ms CPU, 0.50s total GPU, 0.53s total wall, 330x 
Pass: Batch: 1.491254ms GPU, 0.52s total GPU, 0.52s total wall, 350x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.311277ms GPU, 7.345106ms CPU, 3.80s total GPU, 3.86s total wall, 520x 
Pass: Batch: 7.285529ms GPU, 3.79s total GPU, 3.79s total wall, 520x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.400947ms GPU, 0.434273ms CPU, 0.12s total GPU, 0.16s total wall, 310x 
Pass: Batch: 0.366248ms GPU, 0.52s total GPU, 0.52s total wall, 1408x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.512850ms GPU, 1.546692ms CPU, 0.49s total GPU, 0.53s total wall, 326x 
Pass: Batch: 1.492427ms GPU, 0.52s total GPU, 0.52s total wall, 350x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.305131ms GPU, 7.338931ms CPU, 2.37s total GPU, 2.40s total wall, 324x 
Pass: Batch: 7.285263ms GPU, 2.36s total GPU, 2.36s total wall, 324x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.400895ms GPU, 0.434262ms CPU, 0.13s total GPU, 0.17s total wall, 326x 
Pass: Batch: 0.366267ms GPU, 0.52s total GPU, 0.52s total wall, 1407x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.514307ms GPU, 1.548071ms CPU, 0.53s total GPU, 0.57s total wall, 350x 
Pass: Batch: 1.493518ms GPU, 0.52s total GPU, 0.52s total wall, 350x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.310615ms GPU, 7.344408ms CPU, 2.43s total GPU, 2.46s total wall, 332x 
Pass: Batch: 7.290460ms GPU, 2.42s total GPU, 2.42s total wall, 332x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.401113ms GPU, 0.434426ms CPU, 0.13s total GPU, 0.17s total wall, 328x 
Pass: Batch: 0.366435ms GPU, 0.51s total GPU, 0.51s total wall, 1398x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.400979ms GPU, 0.434370ms CPU, 0.14s total GPU, 0.17s total wall, 342x 
Pass: Batch: 0.366485ms GPU, 0.51s total GPU, 0.51s total wall, 1397x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.266163ms GPU, 0.278673ms CPU, 0.18s total GPU, 0.25s total wall, 666x 
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.046631ms GPU, 1.058397ms CPU, 0.76s total GPU, 0.81s total wall, 722x 
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 5.595908ms GPU, 5.608671ms CPU, 6.51s total GPU, 6.59s total wall, 1164x 
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.267018ms GPU, 0.279475ms CPU, 0.17s total GPU, 0.23s total wall, 632x 
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.054546ms GPU, 1.065791ms CPU, 0.94s total GPU, 1.00s total wall, 888x 
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 5.610307ms GPU, 5.623165ms CPU, 6.13s total GPU, 6.20s total wall, 1092x 
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.258694ms GPU, 0.271241ms CPU, 0.18s total GPU, 0.25s total wall, 698x 
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.044060ms GPU, 1.056275ms CPU, 0.80s total GPU, 0.86s total wall, 770x 
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 5.609191ms GPU, 5.621896ms CPU, 6.84s total GPU, 6.92s total wall, 1220x 
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 32.352553ms GPU, 32.365081ms CPU, 14.98s total GPU, 15.02s total wall, 463x 
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.721156ms GPU, 33.733530ms CPU, 14.97s total GPU, 15.01s total wall, 444x 
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.582774ms GPU, 1.606223ms CPU, 0.64s total GPU, 0.68s total wall, 404x 
Pass: Batch: 1.556222ms GPU, 0.63s total GPU, 0.63s total wall, 404x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.041954ms GPU, 11.065911ms CPU, 3.64s total GPU, 3.67s total wall, 330x 
Pass: Batch: 11.016606ms GPU, 3.64s total GPU, 3.64s total wall, 330x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 87.033504ms GPU, 87.059041ms CPU, 15.06s total GPU, 15.07s total wall, 173x 
Pass: Batch: 87.120239ms GPU, 15.07s total GPU, 15.07s total wall, 173x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.583601ms GPU, 1.606855ms CPU, 0.48s total GPU, 0.51s total wall, 302x 
Pass: Batch: 1.557158ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.041647ms GPU, 11.065263ms CPU, 3.89s total GPU, 3.92s total wall, 352x 
Pass: Batch: 11.018282ms GPU, 3.88s total GPU, 3.88s total wall, 352x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 87.050787ms GPU, 87.074882ms CPU, 15.06s total GPU, 15.07s total wall, 173x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (172 < 173)
Pass: Batch: 87.312091ms GPU, 15.02s total GPU, 15.02s total wall, 172x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.583437ms GPU, 1.606830ms CPU, 0.55s total GPU, 0.59s total wall, 350x 
Pass: Batch: 1.556973ms GPU, 0.54s total GPU, 0.54s total wall, 350x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.041789ms GPU, 11.065399ms CPU, 3.58s total GPU, 3.61s total wall, 324x 
Pass: Batch: 11.018229ms GPU, 3.57s total GPU, 3.57s total wall, 324x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 87.235724ms GPU, 87.259836ms CPU, 15.00s total GPU, 15.02s total wall, 172x 
Pass: Batch: 87.055364ms GPU, 14.97s total GPU, 14.97s total wall, 172x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.361064ms GPU, 8.384529ms CPU, 3.26s total GPU, 3.30s total wall, 390x 
Pass: Batch: 8.335185ms GPU, 3.25s total GPU, 3.25s total wall, 390x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 9.216759ms GPU, 9.240080ms CPU, 3.65s total GPU, 3.69s total wall, 396x 
Pass: Batch: 9.191751ms GPU, 3.64s total GPU, 3.64s total wall, 396x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.310919ms GPU, 1.328050ms CPU, 0.43s total GPU, 0.46s total wall, 326x 
Pass: Batch: 1.308554ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.570809ms GPU, 9.588112ms CPU, 5.26s total GPU, 5.31s total wall, 550x 
Pass: Batch: 9.568571ms GPU, 5.26s total GPU, 5.26s total wall, 550x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 76.163705ms GPU, 76.181334ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.162127ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.313400ms GPU, 1.330341ms CPU, 0.55s total GPU, 0.59s total wall, 418x 
Pass: Batch: 1.311487ms GPU, 0.55s total GPU, 0.55s total wall, 418x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.566545ms GPU, 9.583776ms CPU, 4.59s total GPU, 4.63s total wall, 480x 
Pass: Batch: 9.564926ms GPU, 4.59s total GPU, 4.59s total wall, 480x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 76.163565ms GPU, 76.181213ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.161895ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.313375ms GPU, 1.330517ms CPU, 0.54s total GPU, 0.57s total wall, 410x 
Pass: Batch: 1.311322ms GPU, 0.54s total GPU, 0.54s total wall, 410x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.566179ms GPU, 9.583671ms CPU, 4.55s total GPU, 4.60s total wall, 476x 
Pass: Batch: 9.565558ms GPU, 4.55s total GPU, 4.55s total wall, 476x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 76.163918ms GPU, 76.181861ms CPU, 15.00s total GPU, 15.02s total wall, 197x 
Pass: Batch: 76.161856ms GPU, 15.00s total GPU, 15.00s total wall, 197x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.313361ms GPU, 1.330548ms CPU, 0.40s total GPU, 0.43s total wall, 304x 
Pass: Batch: 1.311417ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.313395ms GPU, 1.330313ms CPU, 0.41s total GPU, 0.43s total wall, 310x 
Pass: Batch: 1.311538ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196244ms GPU, 0.224595ms CPU, 0.08s total GPU, 0.12s total wall, 404x 
Pass: Batch: 0.162139ms GPU, 1.49s total GPU, 1.49s total wall, 9186x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.758491ms GPU, 0.788180ms CPU, 0.24s total GPU, 0.27s total wall, 318x 
Pass: Batch: 0.743098ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.205719ms GPU, 4.234595ms CPU, 1.73s total GPU, 1.78s total wall, 412x 
Pass: Batch: 4.195375ms GPU, 1.73s total GPU, 1.73s total wall, 412x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.194746ms GPU, 0.222888ms CPU, 0.07s total GPU, 0.10s total wall, 342x 
Pass: Batch: 0.160117ms GPU, 1.47s total GPU, 1.47s total wall, 9204x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.750458ms GPU, 0.779950ms CPU, 0.25s total GPU, 0.29s total wall, 338x 
Pass: Batch: 0.733164ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.192022ms GPU, 4.220957ms CPU, 1.34s total GPU, 1.38s total wall, 320x 
Pass: Batch: 4.185232ms GPU, 1.34s total GPU, 1.34s total wall, 320x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196711ms GPU, 0.224929ms CPU, 0.06s total GPU, 0.10s total wall, 330x 
Pass: Batch: 0.162118ms GPU, 1.50s total GPU, 1.50s total wall, 9252x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.756803ms GPU, 0.786425ms CPU, 0.26s total GPU, 0.30s total wall, 344x 
Pass: Batch: 0.740171ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.207489ms GPU, 4.236491ms CPU, 1.51s total GPU, 1.55s total wall, 358x 
Pass: Batch: 4.198863ms GPU, 1.50s total GPU, 1.50s total wall, 358x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196778ms GPU, 0.224995ms CPU, 0.06s total GPU, 0.09s total wall, 314x 
Pass: Batch: 0.162389ms GPU, 1.49s total GPU, 1.49s total wall, 9177x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.196828ms GPU, 0.224834ms CPU, 0.07s total GPU, 0.10s total wall, 334x 
Pass: Batch: 0.162457ms GPU, 1.48s total GPU, 1.48s total wall, 9108x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.457249ms GPU, 0.507549ms CPU, 0.14s total GPU, 0.18s total wall, 302x 
Pass: Batch: 0.421873ms GPU, 0.51s total GPU, 0.51s total wall, 1218x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.488538ms GPU, 1.539892ms CPU, 0.63s total GPU, 0.68s total wall, 424x 
Pass: Batch: 1.469157ms GPU, 0.62s total GPU, 0.62s total wall, 424x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.050513ms GPU, 7.101364ms CPU, 3.00s total GPU, 3.06s total wall, 426x 
Pass: Batch: 7.025628ms GPU, 2.99s total GPU, 2.99s total wall, 426x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.496145ms GPU, 1.546170ms CPU, 0.76s total GPU, 0.82s total wall, 508x 
Pass: Batch: 1.462468ms GPU, 0.74s total GPU, 0.74s total wall, 508x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 11.104618ms GPU, 11.155291ms CPU, 5.24s total GPU, 5.30s total wall, 472x 
Pass: Batch: 11.035936ms GPU, 5.21s total GPU, 5.21s total wall, 472x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 87.412331ms GPU, 87.464727ms CPU, 15.03s total GPU, 15.05s total wall, 172x 
Pass: Batch: 87.317197ms GPU, 15.02s total GPU, 15.02s total wall, 172x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.495731ms GPU, 1.546212ms CPU, 0.51s total GPU, 0.55s total wall, 342x 
Pass: Batch: 1.462022ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 11.103750ms GPU, 11.154729ms CPU, 3.78s total GPU, 3.82s total wall, 340x 
Pass: Batch: 11.034949ms GPU, 3.75s total GPU, 3.75s total wall, 340x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 87.403551ms GPU, 87.456245ms CPU, 15.03s total GPU, 15.05s total wall, 172x 
Pass: Batch: 87.305627ms GPU, 15.02s total GPU, 15.02s total wall, 172x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.495651ms GPU, 1.546153ms CPU, 0.46s total GPU, 0.50s total wall, 308x 
Pass: Batch: 1.461925ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.495589ms GPU, 1.545926ms CPU, 0.46s total GPU, 0.49s total wall, 306x 
Pass: Batch: 1.462091ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.954016ms GPU, 0.979770ms CPU, 0.37s total GPU, 0.40s total wall, 384x 
Pass: Batch: 0.951641ms GPU, 0.52s total GPU, 0.52s total wall, 544x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.160668ms GPU, 6.186561ms CPU, 2.49s total GPU, 2.52s total wall, 404x 
Pass: Batch: 6.193807ms GPU, 2.50s total GPU, 2.50s total wall, 404x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 47.412290ms GPU, 47.439993ms CPU, 14.98s total GPU, 15.01s total wall, 316x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (315 < 316)
Pass: Batch: 47.741355ms GPU, 15.04s total GPU, 15.04s total wall, 315x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.954041ms GPU, 0.979826ms CPU, 0.41s total GPU, 0.45s total wall, 426x 
Pass: Batch: 0.951543ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.248605ms GPU, 6.274552ms CPU, 2.45s total GPU, 2.48s total wall, 392x 
Pass: Batch: 6.281056ms GPU, 2.46s total GPU, 2.46s total wall, 392x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 47.941242ms GPU, 47.967926ms CPU, 15.01s total GPU, 15.03s total wall, 313x 
Pass: Batch: 48.010807ms GPU, 15.03s total GPU, 15.03s total wall, 313x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.954852ms GPU, 0.980670ms CPU, 0.31s total GPU, 0.34s total wall, 324x 
Pass: Batch: 0.952523ms GPU, 0.52s total GPU, 0.52s total wall, 542x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.263822ms GPU, 6.289972ms CPU, 2.31s total GPU, 2.33s total wall, 368x 
Pass: Batch: 6.304557ms GPU, 2.32s total GPU, 2.32s total wall, 368x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 48.023691ms GPU, 48.050205ms CPU, 14.98s total GPU, 15.01s total wall, 312x 
Pass: Batch: 48.023210ms GPU, 14.98s total GPU, 14.98s total wall, 312x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 4.667313ms GPU, 4.692912ms CPU, 1.71s total GPU, 1.74s total wall, 366x 
Pass: Batch: 4.644423ms GPU, 1.70s total GPU, 1.70s total wall, 366x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 5.118812ms GPU, 5.144602ms CPU, 1.75s total GPU, 1.78s total wall, 342x 
Pass: Batch: 5.096880ms GPU, 1.74s total GPU, 1.74s total wall, 342x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.276771ms GPU, 0.310338ms CPU, 0.10s total GPU, 0.14s total wall, 354x 
Pass: Batch: 0.241781ms GPU, 0.50s total GPU, 0.50s total wall, 2071x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.030492ms GPU, 1.064783ms CPU, 0.39s total GPU, 0.43s total wall, 378x 
Pass: Batch: 1.009753ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.463567ms GPU, 5.498494ms CPU, 1.70s total GPU, 1.74s total wall, 312x 
Pass: Batch: 5.450306ms GPU, 1.70s total GPU, 1.70s total wall, 312x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277335ms GPU, 0.310876ms CPU, 0.09s total GPU, 0.13s total wall, 328x 
Pass: Batch: 0.242402ms GPU, 0.51s total GPU, 0.51s total wall, 2089x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031325ms GPU, 1.065430ms CPU, 0.33s total GPU, 0.36s total wall, 318x 
Pass: Batch: 1.010480ms GPU, 0.52s total GPU, 0.52s total wall, 513x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.456443ms GPU, 5.491367ms CPU, 1.94s total GPU, 1.98s total wall, 356x 
Pass: Batch: 5.443328ms GPU, 1.94s total GPU, 1.94s total wall, 356x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277312ms GPU, 0.310921ms CPU, 0.10s total GPU, 0.14s total wall, 352x 
Pass: Batch: 0.242351ms GPU, 0.51s total GPU, 0.51s total wall, 2092x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.033107ms GPU, 1.066762ms CPU, 0.32s total GPU, 0.36s total wall, 314x 
Pass: Batch: 1.012316ms GPU, 0.52s total GPU, 0.52s total wall, 512x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.466917ms GPU, 5.501395ms CPU, 2.80s total GPU, 2.86s total wall, 512x 
Pass: Batch: 5.453870ms GPU, 2.79s total GPU, 2.79s total wall, 512x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277478ms GPU, 0.310770ms CPU, 0.08s total GPU, 0.12s total wall, 304x 
Pass: Batch: 0.242501ms GPU, 0.51s total GPU, 0.51s total wall, 2090x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.277531ms GPU, 0.310845ms CPU, 0.09s total GPU, 0.13s total wall, 336x 
Pass: Batch: 0.242570ms GPU, 0.50s total GPU, 0.50s total wall, 2077x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.303510ms GPU, 0.342863ms CPU, 0.10s total GPU, 0.14s total wall, 328x 
Pass: Batch: 0.266230ms GPU, 0.51s total GPU, 0.51s total wall, 1916x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.104066ms GPU, 1.143988ms CPU, 0.36s total GPU, 0.39s total wall, 322x 
Pass: Batch: 1.082823ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.993589ms GPU, 6.034038ms CPU, 1.87s total GPU, 1.91s total wall, 312x 
Pass: Batch: 5.979379ms GPU, 1.87s total GPU, 1.87s total wall, 312x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.303558ms GPU, 0.342885ms CPU, 0.19s total GPU, 0.26s total wall, 618x 
Pass: Batch: 0.266259ms GPU, 0.51s total GPU, 0.51s total wall, 1919x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.104157ms GPU, 1.143911ms CPU, 0.34s total GPU, 0.38s total wall, 312x 
Pass: Batch: 1.083445ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.994140ms GPU, 6.034566ms CPU, 2.07s total GPU, 2.12s total wall, 346x 
Pass: Batch: 5.980104ms GPU, 2.07s total GPU, 2.07s total wall, 346x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.303584ms GPU, 0.342973ms CPU, 0.09s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.266237ms GPU, 0.51s total GPU, 0.51s total wall, 1920x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.104344ms GPU, 1.144168ms CPU, 0.34s total GPU, 0.38s total wall, 310x 
Pass: Batch: 1.083364ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 5.994451ms GPU, 6.034894ms CPU, 2.04s total GPU, 2.08s total wall, 340x 
Pass: Batch: 5.980142ms GPU, 2.03s total GPU, 2.03s total wall, 340x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.304526ms GPU, 0.343889ms CPU, 0.12s total GPU, 0.17s total wall, 404x 
Pass: Batch: 0.266988ms GPU, 0.51s total GPU, 0.51s total wall, 1914x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.304703ms GPU, 0.344058ms CPU, 0.10s total GPU, 0.13s total wall, 322x 
Pass: Batch: 0.267060ms GPU, 0.51s total GPU, 0.51s total wall, 1923x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.284161ms GPU, 0.295637ms CPU, 0.17s total GPU, 0.23s total wall, 582x 
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.071821ms GPU, 1.083572ms CPU, 0.72s total GPU, 0.76s total wall, 668x 
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 5.751326ms GPU, 5.764434ms CPU, 7.53s total GPU, 7.62s total wall, 1310x 
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.295737ms GPU, 0.307381ms CPU, 0.39s total GPU, 0.52s total wall, 1302x 
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.095402ms GPU, 1.107323ms CPU, 0.70s total GPU, 0.75s total wall, 640x 
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 5.783557ms GPU, 5.796956ms CPU, 6.54s total GPU, 6.61s total wall, 1130x 
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.305231ms GPU, 0.317131ms CPU, 0.23s total GPU, 0.31s total wall, 742x 
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.094374ms GPU, 1.106227ms CPU, 0.83s total GPU, 0.88s total wall, 756x 
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 5.762557ms GPU, 5.775694ms CPU, 7.76s total GPU, 7.85s total wall, 1346x 
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.911312ms GPU, 37.924076ms CPU, 14.97s total GPU, 15.01s total wall, 395x 
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 39.415315ms GPU, 39.428559ms CPU, 14.98s total GPU, 15.01s total wall, 380x 
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223215ms GPU, 0.257330ms CPU, 0.08s total GPU, 0.12s total wall, 374x 
Pass: Batch: 0.187178ms GPU, 0.50s total GPU, 0.50s total wall, 2686x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.831163ms GPU, 0.867179ms CPU, 0.40s total GPU, 0.45s total wall, 478x 
Pass: Batch: 0.813642ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.744543ms GPU, 4.779413ms CPU, 2.58s total GPU, 2.65s total wall, 544x 
Pass: Batch: 4.737860ms GPU, 2.58s total GPU, 2.58s total wall, 544x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223578ms GPU, 0.257339ms CPU, 0.12s total GPU, 0.18s total wall, 554x 
Pass: Batch: 0.187195ms GPU, 0.50s total GPU, 0.50s total wall, 2690x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.831408ms GPU, 0.867051ms CPU, 0.27s total GPU, 0.30s total wall, 322x 
Pass: Batch: 0.813796ms GPU, 0.52s total GPU, 0.52s total wall, 642x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.746913ms GPU, 4.781347ms CPU, 3.06s total GPU, 3.13s total wall, 644x 
Pass: Batch: 4.740700ms GPU, 3.05s total GPU, 3.05s total wall, 644x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223233ms GPU, 0.257576ms CPU, 0.09s total GPU, 0.13s total wall, 386x 
Pass: Batch: 0.187203ms GPU, 0.51s total GPU, 0.51s total wall, 2702x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.831189ms GPU, 0.866977ms CPU, 0.27s total GPU, 0.30s total wall, 324x 
Pass: Batch: 0.813860ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.746248ms GPU, 4.780861ms CPU, 1.57s total GPU, 1.61s total wall, 330x 
Pass: Batch: 4.739152ms GPU, 1.56s total GPU, 1.56s total wall, 330x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223724ms GPU, 0.257929ms CPU, 0.07s total GPU, 0.10s total wall, 306x 
Pass: Batch: 0.187366ms GPU, 0.50s total GPU, 0.50s total wall, 2680x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.223547ms GPU, 0.257768ms CPU, 0.07s total GPU, 0.10s total wall, 316x 
Pass: Batch: 0.187476ms GPU, 0.51s total GPU, 0.51s total wall, 2697x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.484058ms GPU, 0.540375ms CPU, 0.18s total GPU, 0.23s total wall, 376x 
Pass: Batch: 0.445766ms GPU, 0.51s total GPU, 0.51s total wall, 1155x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.549241ms GPU, 1.606379ms CPU, 0.49s total GPU, 0.53s total wall, 318x 
Pass: Batch: 1.526473ms GPU, 0.52s total GPU, 0.52s total wall, 342x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.567972ms GPU, 7.626103ms CPU, 2.42s total GPU, 2.46s total wall, 320x 
Pass: Batch: 7.547043ms GPU, 2.42s total GPU, 2.42s total wall, 320x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.484037ms GPU, 0.540457ms CPU, 0.16s total GPU, 0.20s total wall, 332x 
Pass: Batch: 0.445768ms GPU, 0.52s total GPU, 0.52s total wall, 1158x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.549820ms GPU, 1.606904ms CPU, 0.52s total GPU, 0.56s total wall, 336x 
Pass: Batch: 1.526934ms GPU, 0.52s total GPU, 0.52s total wall, 342x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.567899ms GPU, 7.625385ms CPU, 2.86s total GPU, 2.91s total wall, 378x 
Pass: Batch: 7.546523ms GPU, 2.85s total GPU, 2.85s total wall, 378x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.485053ms GPU, 0.541397ms CPU, 0.16s total GPU, 0.21s total wall, 340x 
Pass: Batch: 0.446710ms GPU, 0.51s total GPU, 0.51s total wall, 1150x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.549483ms GPU, 1.606698ms CPU, 0.61s total GPU, 0.66s total wall, 394x 
Pass: Batch: 1.526464ms GPU, 0.60s total GPU, 0.60s total wall, 394x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.555196ms GPU, 7.611266ms CPU, 2.51s total GPU, 2.55s total wall, 332x 
Pass: Batch: 7.533691ms GPU, 2.50s total GPU, 2.50s total wall, 332x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.514636ms GPU, 1.570305ms CPU, 0.53s total GPU, 0.57s total wall, 348x 
Pass: Batch: 1.481995ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.514516ms GPU, 1.570082ms CPU, 0.48s total GPU, 0.52s total wall, 314x 
Pass: Batch: 1.482001ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.219670ms GPU, 6.245822ms CPU, 2.08s total GPU, 2.10s total wall, 334x 
Pass: Batch: 6.259820ms GPU, 2.09s total GPU, 2.09s total wall, 334x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.216965ms GPU, 6.242794ms CPU, 2.33s total GPU, 2.36s total wall, 374x 
Pass: Batch: 6.260611ms GPU, 2.34s total GPU, 2.34s total wall, 374x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 6.280649ms GPU, 6.306762ms CPU, 2.29s total GPU, 2.32s total wall, 364x 
Pass: Batch: 6.269525ms GPU, 2.28s total GPU, 2.28s total wall, 364x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 7.927825ms GPU, 7.953970ms CPU, 2.89s total GPU, 2.91s total wall, 364x 
Pass: Batch: 7.887271ms GPU, 2.87s total GPU, 2.87s total wall, 364x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 10.980301ms GPU, 11.006039ms CPU, 4.19s total GPU, 4.22s total wall, 382x 
Pass: Batch: 10.935093ms GPU, 4.18s total GPU, 4.18s total wall, 382x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 11.636727ms GPU, 11.662719ms CPU, 5.49s total GPU, 5.53s total wall, 472x 
Pass: Batch: 11.593720ms GPU, 5.47s total GPU, 5.47s total wall, 472x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 25.425354ms GPU, 25.451750ms CPU, 14.98s total GPU, 15.02s total wall, 589x 
Pass: Batch: 25.480418ms GPU, 15.01s total GPU, 15.01s total wall, 589x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.255910ms GPU, 1.267159ms CPU, 0.88s total GPU, 0.93s total wall, 704x 
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.798271ms GPU, 3.810715ms CPU, 3.78s total GPU, 3.84s total wall, 994x 
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 11.992460ms GPU, 12.004357ms CPU, 13.94s total GPU, 14.01s total wall, 1162x 
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.646803ms GPU, 1.657937ms CPU, 1.56s total GPU, 1.62s total wall, 948x 
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.982148ms GPU, 2.993434ms CPU, 3.42s total GPU, 3.50s total wall, 1148x 
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.564148ms GPU, 5.575660ms CPU, 6.10s total GPU, 6.17s total wall, 1096x 
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.839477ms GPU, 3.850859ms CPU, 3.36s total GPU, 3.41s total wall, 874x 
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.047001ms GPU, 11.071558ms CPU, 5.06s total GPU, 5.10s total wall, 458x 
Pass: Batch: 11.022614ms GPU, 5.05s total GPU, 5.05s total wall, 458x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.084776ms GPU, 11.109431ms CPU, 4.26s total GPU, 4.29s total wall, 384x 
Pass: Batch: 11.060535ms GPU, 4.25s total GPU, 4.25s total wall, 384x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 11.199743ms GPU, 11.223934ms CPU, 3.63s total GPU, 3.66s total wall, 324x 
Pass: Batch: 11.175485ms GPU, 3.62s total GPU, 3.62s total wall, 324x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.266268ms GPU, 18.290574ms CPU, 9.21s total GPU, 9.25s total wall, 504x 
Pass: Batch: 18.243657ms GPU, 9.19s total GPU, 9.19s total wall, 504x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 40.334529ms GPU, 40.360050ms CPU, 14.96s total GPU, 15.00s total wall, 371x 
Pass: Batch: 40.307241ms GPU, 14.95s total GPU, 14.95s total wall, 371x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 51.174249ms GPU, 51.199127ms CPU, 14.99s total GPU, 15.02s total wall, 293x 
Pass: Batch: 51.149534ms GPU, 14.99s total GPU, 14.99s total wall, 293x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 44.338883ms GPU, 44.363825ms CPU, 14.99s total GPU, 15.01s total wall, 338x 
Pass: Batch: 44.420446ms GPU, 15.01s total GPU, 15.01s total wall, 338x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.952526ms GPU, 10.969781ms CPU, 7.05s total GPU, 7.11s total wall, 644x 
Pass: Batch: 10.956607ms GPU, 7.06s total GPU, 7.06s total wall, 644x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.962473ms GPU, 10.979832ms CPU, 3.49s total GPU, 3.51s total wall, 318x 
Pass: Batch: 10.955615ms GPU, 3.48s total GPU, 3.48s total wall, 318x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.961720ms GPU, 10.979056ms CPU, 3.49s total GPU, 3.51s total wall, 318x 
Pass: Batch: 10.956413ms GPU, 3.48s total GPU, 3.48s total wall, 318x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.961802ms GPU, 10.979115ms CPU, 3.64s total GPU, 3.67s total wall, 332x 
Pass: Batch: 10.956106ms GPU, 3.64s total GPU, 3.64s total wall, 332x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.961648ms GPU, 10.978931ms CPU, 3.92s total GPU, 3.96s total wall, 358x 
Pass: Batch: 10.956122ms GPU, 3.92s total GPU, 3.92s total wall, 358x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.962093ms GPU, 10.979412ms CPU, 3.31s total GPU, 3.34s total wall, 302x 
Pass: Batch: 10.956783ms GPU, 3.31s total GPU, 3.31s total wall, 302x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 43.720286ms GPU, 43.738082ms CPU, 15.00s total GPU, 15.02s total wall, 343x 
Pass: Batch: 43.717003ms GPU, 14.99s total GPU, 14.99s total wall, 343x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031535ms GPU, 1.065266ms CPU, 0.33s total GPU, 0.36s total wall, 316x 
Pass: Batch: 1.010881ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031318ms GPU, 1.065020ms CPU, 0.32s total GPU, 0.35s total wall, 310x 
Pass: Batch: 1.010636ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.031581ms GPU, 1.065423ms CPU, 0.33s total GPU, 0.36s total wall, 316x 
Pass: Batch: 1.010980ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.033021ms GPU, 1.066744ms CPU, 0.33s total GPU, 0.36s total wall, 316x 
Pass: Batch: 1.012397ms GPU, 0.52s total GPU, 0.52s total wall, 514x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.033940ms GPU, 1.067657ms CPU, 0.38s total GPU, 0.42s total wall, 368x 
Pass: Batch: 1.013120ms GPU, 0.52s total GPU, 0.52s total wall, 515x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.027966ms GPU, 1.061613ms CPU, 0.42s total GPU, 0.46s total wall, 406x 
Pass: Batch: 1.007082ms GPU, 0.52s total GPU, 0.52s total wall, 514x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.724862ms GPU, 3.758509ms CPU, 1.25s total GPU, 1.29s total wall, 336x 
Pass: Batch: 3.706042ms GPU, 1.25s total GPU, 1.25s total wall, 336x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.759797ms GPU, 0.789197ms CPU, 0.24s total GPU, 0.27s total wall, 310x 
Pass: Batch: 0.743444ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.760032ms GPU, 0.789590ms CPU, 0.58s total GPU, 0.66s total wall, 758x 
Pass: Batch: 0.743439ms GPU, 0.56s total GPU, 0.56s total wall, 758x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.760405ms GPU, 0.789978ms CPU, 0.26s total GPU, 0.30s total wall, 342x 
Pass: Batch: 0.743516ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.760497ms GPU, 0.790285ms CPU, 0.29s total GPU, 0.33s total wall, 380x 
Pass: Batch: 0.744034ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.760699ms GPU, 0.790346ms CPU, 0.28s total GPU, 0.32s total wall, 364x 
Pass: Batch: 0.744160ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.753423ms GPU, 0.783106ms CPU, 0.26s total GPU, 0.29s total wall, 342x 
Pass: Batch: 0.736217ms GPU, 0.52s total GPU, 0.52s total wall, 709x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.697753ms GPU, 2.726453ms CPU, 1.80s total GPU, 1.86s total wall, 666x 
Pass: Batch: 2.669926ms GPU, 1.78s total GPU, 1.78s total wall, 666x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.487908ms GPU, 1.538303ms CPU, 0.50s total GPU, 0.54s total wall, 338x 
Pass: Batch: 1.469596ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.487193ms GPU, 1.537549ms CPU, 0.48s total GPU, 0.52s total wall, 320x 
Pass: Batch: 1.469051ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.488030ms GPU, 1.538779ms CPU, 0.54s total GPU, 0.58s total wall, 360x 
Pass: Batch: 1.469397ms GPU, 0.53s total GPU, 0.53s total wall, 360x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.488304ms GPU, 1.538745ms CPU, 0.48s total GPU, 0.52s total wall, 320x 
Pass: Batch: 1.470516ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.098893ms GPU, 1.149525ms CPU, 0.56s total GPU, 0.62s total wall, 508x 
Pass: Batch: 1.080733ms GPU, 0.55s total GPU, 0.55s total wall, 508x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.091213ms GPU, 1.141658ms CPU, 0.47s total GPU, 0.53s total wall, 434x 
Pass: Batch: 1.072687ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.325004ms GPU, 5.375462ms CPU, 2.09s total GPU, 2.14s total wall, 392x 
Pass: Batch: 5.305381ms GPU, 2.08s total GPU, 2.08s total wall, 392x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    360x |   1.509 ms | 0.07% |   1.492 ms | 0.06% |   1.439T |    360x |   1.488 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    326x |  10.981 ms | 0.01% |  10.964 ms | 0.01% |   1.567T |    326x |  10.958 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.046 ms | 0.01% |  87.028 ms | 0.01% |   1.579T |    173x |  87.025 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.510 ms | 0.08% |   1.493 ms | 0.07% |   1.439T |    351x |   1.488 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             4834829 |     9.29e-16 |    1.42e+00 |  17179869184 |    358x |  10.980 ms | 0.04% |  10.963 ms | 0.01% |   1.567T |    358x |  10.956 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    173x |  87.043 ms | 0.01% |  87.024 ms | 0.01% |   1.579T |    173x |  87.016 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    198x |   1.510 ms | 0.09% |   1.493 ms | 0.07% |   1.439T |    351x |   1.488 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    308x |  10.981 ms | 0.01% |  10.964 ms | 0.01% |   1.567T |    308x |  10.958 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.044 ms | 0.01% |  87.025 ms | 0.01% |   1.579T |    173x |  87.020 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    300x |   1.510 ms | 0.09% |   1.492 ms | 0.08% |   1.439T |    351x |   1.488 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    300x |   1.510 ms | 0.10% |   1.493 ms | 0.07% |   1.439T |    351x |   1.488 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    304x |   1.565 ms | 0.08% |   1.541 ms | 0.07% |   1.393T |    346x |   1.513 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    310x |  11.113 ms | 0.01% |  11.090 ms | 0.01% |   1.549T |    310x |  11.066 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    172x |  87.608 ms | 0.01% |  87.584 ms | 0.01% |   1.569T |    172x |  87.536 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    334x |   1.565 ms | 0.08% |   1.542 ms | 0.07% |   1.393T |    346x |   1.513 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             4834829 |     9.29e-16 |    1.42e+00 |  17179869184 |    770x |  11.114 ms | 0.04% |  11.091 ms | 0.01% |   1.549T |    770x |  11.067 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    172x |  87.604 ms | 0.01% |  87.579 ms | 0.01% |   1.569T |    172x |  87.530 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.565 ms | 0.11% |   1.542 ms | 0.06% |   1.393T |    346x |   1.513 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            19517674 |     9.29e-16 |    1.37e+00 |  17179869184 |    588x |  11.113 ms | 0.01% |  11.090 ms | 0.01% |   1.549T |    588x |  11.066 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    172x |  87.606 ms | 0.00% |  87.581 ms | 0.00% |   1.569T |    172x |  87.536 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    344x |   1.565 ms | 0.09% |   1.542 ms | 0.08% |   1.393T |    346x |   1.512 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    300x |   1.565 ms | 0.08% |   1.542 ms | 0.07% |   1.393T |    346x |   1.512 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    320x | 467.457 us | 0.32% | 427.956 us | 0.28% |   5.018T |   1327x | 390.378 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    302x |   1.623 ms | 0.09% |   1.583 ms | 0.09% |  10.854T |    334x |   1.564 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    344x |   7.884 ms | 0.04% |   7.844 ms | 0.04% |  17.522T |    344x |   7.823 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    302x | 466.840 us | 0.23% | 427.496 us | 0.21% |   5.023T |   1326x | 390.403 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    346x |   1.623 ms | 0.10% |   1.583 ms | 0.09% |  10.849T |    346x |   1.565 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    356x |   7.886 ms | 0.04% |   7.846 ms | 0.04% |  17.517T |    356x |   7.826 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    312x | 467.098 us | 0.19% | 427.761 us | 0.17% |   5.020T |   1326x | 390.404 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    350x |   1.624 ms | 0.13% |   1.584 ms | 0.09% |  10.845T |    350x |   1.566 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    360x |   7.888 ms | 0.04% |   7.848 ms | 0.04% |  17.512T |    360x |   7.827 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    458x | 467.782 us | 0.24% | 428.403 us | 0.20% |   5.013T |   1322x | 391.344 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    302x | 467.868 us | 0.69% | 428.315 us | 0.20% |   5.014T |   1319x | 391.272 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    380x | 433.513 us | 0.34% | 400.192 us | 0.20% |   5.366T |   1402x | 365.580 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    330x |   1.545 ms | 0.11% |   1.511 ms | 0.10% |  11.368T |    350x |   1.491 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    520x |   7.345 ms | 0.12% |   7.311 ms | 0.12% |  18.798T |    520x |   7.286 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    310x | 434.273 us | 0.26% | 400.947 us | 0.25% |   5.356T |   1408x | 366.248 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    326x |   1.547 ms | 0.11% |   1.513 ms | 0.10% |  11.356T |    350x |   1.492 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    324x |   7.339 ms | 0.06% |   7.305 ms | 0.06% |  18.814T |    324x |   7.285 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    326x | 434.262 us | 0.26% | 400.895 us | 0.23% |   5.357T |   1407x | 366.267 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    350x |   1.548 ms | 0.10% |   1.514 ms | 0.10% |  11.345T |    350x |   1.494 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    332x |   7.344 ms | 0.06% |   7.311 ms | 0.06% |  18.800T |    332x |   7.290 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    328x | 434.426 us | 0.29% | 401.113 us | 0.24% |   5.354T |   1398x | 366.435 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    342x | 434.370 us | 0.43% | 400.979 us | 0.21% |   5.356T |   1397x | 366.485 us |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    666x | 278.673 us | 1.56% | 266.163 us | 1.68% |   8.068T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    722x |   1.058 ms | 0.48% |   1.047 ms | 0.47% |  16.414T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1164x |   5.609 ms | 0.33% |   5.596 ms | 0.33% |  24.561T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    632x | 279.475 us | 1.53% | 267.018 us | 1.62% |   8.042T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    888x |   1.066 ms | 0.49% |   1.055 ms | 0.49% |  16.291T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1092x |   5.623 ms | 0.32% |   5.610 ms | 0.32% |  24.498T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    698x | 271.241 us | 1.06% | 258.694 us | 1.17% |   8.301T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    770x |   1.056 ms | 0.48% |   1.044 ms | 0.48% |  16.455T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1220x |   5.622 ms | 0.31% |   5.609 ms | 0.31% |  24.502T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    463x |  32.365 ms | 0.03% |  32.353 ms | 0.03% |  66.378G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    444x |  33.734 ms | 0.04% |  33.721 ms | 0.04% |  63.684G |         |            |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    404x |   1.606 ms | 0.08% |   1.583 ms | 0.08% |   1.357T |    404x |   1.556 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    330x |  11.066 ms | 0.04% |  11.042 ms | 0.03% |   1.556T |    330x |  11.017 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    173x |  87.059 ms | 0.27% |  87.034 ms | 0.27% |   1.579T |    173x |  87.120 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.607 ms | 0.08% |   1.584 ms | 0.07% |   1.356T |    334x |   1.557 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    352x |  11.065 ms | 0.02% |  11.042 ms | 0.02% |   1.556T |    352x |  11.018 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    173x |  87.075 ms | 0.19% |  87.051 ms | 0.19% |   1.579T |    172x |  87.312 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    350x |   1.607 ms | 0.09% |   1.583 ms | 0.08% |   1.356T |    350x |   1.557 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    324x |  11.065 ms | 0.02% |  11.042 ms | 0.02% |   1.556T |    324x |  11.018 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    172x |  87.260 ms | 0.46% |  87.236 ms | 0.46% |   1.575T |    172x |  87.055 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    390x |   8.385 ms | 0.08% |   8.361 ms | 0.08% | 256.843G |    390x |   8.335 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    396x |   9.240 ms | 0.07% |   9.217 ms | 0.07% | 232.998G |    396x |   9.192 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    326x |   1.328 ms | 0.10% |   1.311 ms | 0.09% |   1.638T |    400x |   1.309 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    550x |   9.588 ms | 0.04% |   9.571 ms | 0.04% |   1.795T |    550x |   9.569 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    197x |  76.181 ms | 0.00% |  76.164 ms | 0.00% |   1.805T |    197x |  76.162 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    418x |   1.330 ms | 0.11% |   1.313 ms | 0.11% |   1.635T |    418x |   1.311 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    480x |   9.584 ms | 0.03% |   9.567 ms | 0.02% |   1.796T |    480x |   9.565 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    197x |  76.181 ms | 0.00% |  76.164 ms | 0.00% |   1.805T |    197x |  76.162 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    410x |   1.331 ms | 0.13% |   1.313 ms | 0.13% |   1.635T |    410x |   1.311 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    476x |   9.584 ms | 0.03% |   9.566 ms | 0.03% |   1.796T |    476x |   9.566 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    197x |  76.182 ms | 0.00% |  76.164 ms | 0.00% |   1.805T |    197x |  76.162 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    304x |   1.331 ms | 0.13% |   1.313 ms | 0.12% |   1.635T |    398x |   1.311 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    310x |   1.330 ms | 0.10% |   1.313 ms | 0.09% |   1.635T |    398x |   1.312 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    404x | 224.595 us | 0.69% | 196.244 us | 0.41% |  10.943T |   9186x | 162.139 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    318x | 788.180 us | 0.21% | 758.491 us | 0.20% |  22.650T |    703x | 743.098 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    412x |   4.235 ms | 0.15% |   4.206 ms | 0.15% |  32.679T |    412x |   4.195 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    342x | 222.888 us | 0.53% | 194.746 us | 0.40% |  11.027T |   9204x | 160.117 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    338x | 779.950 us | 0.23% | 750.458 us | 0.23% |  22.893T |    710x | 733.164 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    320x |   4.221 ms | 0.05% |   4.192 ms | 0.05% |  32.786T |    320x |   4.185 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    330x | 224.929 us | 0.58% | 196.711 us | 0.45% |  10.917T |   9252x | 162.118 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    344x | 786.425 us | 0.20% | 756.803 us | 0.20% |  22.701T |    703x | 740.171 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    358x |   4.236 ms | 0.14% |   4.207 ms | 0.14% |  32.665T |    358x |   4.199 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    314x | 224.995 us | 0.51% | 196.778 us | 0.41% |  10.913T |   9177x | 162.389 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    334x | 224.834 us | 0.56% | 196.828 us | 0.40% |  10.910T |   9108x | 162.457 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    302x | 507.549 us | 0.26% | 457.249 us | 0.19% |   4.697T |   1218x | 421.873 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    424x |   1.540 ms | 0.14% |   1.489 ms | 0.10% |  11.541T |    424x |   1.469 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    426x |   7.101 ms | 0.12% |   7.051 ms | 0.12% |  19.493T |    426x |   7.026 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1016574 |     5.92e-16 |    8.85e-01 |   2147483648 |    508x |   1.546 ms | 0.08% |   1.496 ms | 0.07% |   1.435T |    508x |   1.462 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5594309 |     1.31e-15 |    2.42e+00 |  17179869184 |    472x |  11.155 ms | 0.02% |  11.105 ms | 0.01% |   1.547T |    472x |  11.036 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.07e-15 |    2.67e+00 | 137438953472 |    172x |  87.465 ms | 0.01% |  87.412 ms | 0.01% |   1.572T |    172x |  87.317 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           243145439 |     5.92e-16 |    8.86e-01 |   2147483648 |    342x |   1.546 ms | 0.09% |   1.496 ms | 0.07% |   1.436T |    356x |   1.462 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             7101512 |     1.31e-15 |    2.34e+00 |  17179869184 |    340x |  11.155 ms | 0.02% |  11.104 ms | 0.02% |   1.547T |    340x |  11.035 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.07e-15 |    2.61e+00 | 137438953472 |    172x |  87.456 ms | 0.01% |  87.404 ms | 0.01% |   1.572T |    172x |  87.306 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  10 |     1.05e-16 |    5.67e+00 |   2147483648 |    308x |   1.546 ms | 0.10% |   1.496 ms | 0.07% |   1.436T |    357x |   1.462 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1257003 |     1.33e-16 |    2.48e+00 |   2147483648 |    306x |   1.546 ms | 0.09% |   1.496 ms | 0.07% |   1.436T |    356x |   1.462 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    384x | 979.770 us | 0.34% | 954.016 us | 0.30% |   2.251T |    544x | 951.641 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    404x |   6.187 ms | 0.66% |   6.161 ms | 0.67% |   2.789T |    404x |   6.194 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    316x |  47.440 ms | 0.50% |  47.412 ms | 0.50% |   2.899T |    315x |  47.741 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    426x | 979.826 us | 0.33% | 954.041 us | 0.31% |   2.251T |    545x | 951.543 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    392x |   6.275 ms | 0.78% |   6.249 ms | 0.78% |   2.749T |    392x |   6.281 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    313x |  47.968 ms | 0.43% |  47.941 ms | 0.43% |   2.867T |    313x |  48.011 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    324x | 980.670 us | 0.34% | 954.852 us | 0.33% |   2.249T |    542x | 952.523 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    368x |   6.290 ms | 0.84% |   6.264 ms | 0.84% |   2.743T |    368x |   6.305 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    312x |  48.050 ms | 0.42% |  48.024 ms | 0.42% |   2.862T |    312x |  48.023 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    366x |   4.693 ms | 0.10% |   4.667 ms | 0.10% | 460.111G |    366x |   4.644 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    342x |   5.145 ms | 0.08% |   5.119 ms | 0.08% | 419.528G |    342x |   5.097 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    354x | 310.338 us | 0.44% | 276.771 us | 0.33% |   7.759T |   2071x | 241.781 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    378x |   1.065 ms | 0.53% |   1.030 ms | 0.15% |  16.672T |    515x |   1.010 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    312x |   5.498 ms | 0.06% |   5.464 ms | 0.06% |  25.156T |    312x |   5.450 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    328x | 310.876 us | 0.35% | 277.335 us | 0.30% |   7.743T |   2089x | 242.402 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    318x |   1.065 ms | 0.17% |   1.031 ms | 0.15% |  16.658T |    513x |   1.010 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    356x |   5.491 ms | 0.06% |   5.456 ms | 0.05% |  25.188T |    356x |   5.443 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    352x | 310.921 us | 0.38% | 277.312 us | 0.30% |   7.744T |   2092x | 242.351 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    314x |   1.067 ms | 0.15% |   1.033 ms | 0.14% |  16.629T |    512x |   1.012 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    512x |   5.501 ms | 0.06% |   5.467 ms | 0.06% |  25.140T |    512x |   5.454 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    304x | 310.770 us | 0.34% | 277.478 us | 0.29% |   7.739T |   2090x | 242.501 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    336x | 310.845 us | 0.34% | 277.531 us | 0.30% |   7.738T |   2077x | 242.570 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    328x | 342.863 us | 0.30% | 303.510 us | 0.27% |   7.076T |   1916x | 266.230 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    322x |   1.144 ms | 0.18% |   1.104 ms | 0.16% |  15.561T |    482x |   1.083 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    312x |   6.034 ms | 0.05% |   5.994 ms | 0.05% |  22.931T |    312x |   5.979 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    618x | 342.885 us | 0.55% | 303.558 us | 0.30% |   7.074T |   1919x | 266.259 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    312x |   1.144 ms | 0.15% |   1.104 ms | 0.14% |  15.559T |    482x |   1.083 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    346x |   6.035 ms | 0.05% |   5.994 ms | 0.05% |  22.929T |    346x |   5.980 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    302x | 342.973 us | 0.43% | 303.584 us | 0.30% |   7.074T |   1920x | 266.237 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    310x |   1.144 ms | 0.14% |   1.104 ms | 0.13% |  15.557T |    482x |   1.083 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    340x |   6.035 ms | 0.06% |   5.994 ms | 0.05% |  22.928T |    340x |   5.980 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    404x | 343.889 us | 0.72% | 304.526 us | 0.30% |   7.052T |   1914x | 266.988 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    322x | 344.058 us | 0.41% | 304.703 us | 0.32% |   7.048T |   1923x | 267.060 us |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    582x | 295.637 us | 0.74% | 284.161 us | 0.79% |   7.557T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    668x |   1.084 ms | 0.37% |   1.072 ms | 0.37% |  16.029T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1310x |   5.764 ms | 0.33% |   5.751 ms | 0.33% |  23.897T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |   1302x | 307.381 us | 4.42% | 295.737 us | 4.55% |   7.261T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    640x |   1.107 ms | 0.31% |   1.095 ms | 0.30% |  15.684T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1130x |   5.797 ms | 0.31% |   5.784 ms | 0.31% |  23.764T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    742x | 317.131 us | 1.01% | 305.231 us | 1.06% |   7.036T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    756x |   1.106 ms | 0.40% |   1.094 ms | 0.40% |  15.698T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1346x |   5.776 ms | 0.29% |   5.763 ms | 0.29% |  23.850T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    395x |  37.924 ms | 0.03% |  37.911 ms | 0.03% |  56.645G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    380x |  39.429 ms | 0.04% |  39.415 ms | 0.04% |  54.483G |         |            |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    374x | 257.330 us | 0.55% | 223.215 us | 0.38% |   9.621T |   2686x | 187.178 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    478x | 867.179 us | 0.25% | 831.163 us | 0.21% |  20.670T |    643x | 813.642 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    544x |   4.779 ms | 0.06% |   4.745 ms | 0.06% |  28.968T |    544x |   4.738 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    554x | 257.339 us | 0.49% | 223.578 us | 0.37% |   9.605T |   2690x | 187.195 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    322x | 867.051 us | 0.23% | 831.408 us | 0.20% |  20.664T |    642x | 813.796 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    644x |   4.781 ms | 0.07% |   4.747 ms | 0.07% |  28.953T |    644x |   4.741 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    386x | 257.576 us | 0.51% | 223.233 us | 0.40% |   9.620T |   2702x | 187.203 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    324x | 866.977 us | 0.23% | 831.189 us | 0.22% |  20.669T |    643x | 813.860 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    330x |   4.781 ms | 0.07% |   4.746 ms | 0.07% |  28.957T |    330x |   4.739 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    306x | 257.929 us | 0.50% | 223.724 us | 0.41% |   9.599T |   2680x | 187.366 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    316x | 257.768 us | 0.52% | 223.547 us | 0.41% |   9.606T |   2697x | 187.476 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    376x | 540.375 us | 0.34% | 484.058 us | 0.23% |   4.436T |   1155x | 445.766 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    318x |   1.606 ms | 0.12% |   1.549 ms | 0.10% |  11.089T |    342x |   1.526 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    320x |   7.626 ms | 0.13% |   7.568 ms | 0.04% |  18.161T |    320x |   7.547 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    332x | 540.457 us | 0.54% | 484.037 us | 0.23% |   4.437T |   1158x | 445.768 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    336x |   1.607 ms | 0.15% |   1.550 ms | 0.13% |  11.085T |    342x |   1.527 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    378x |   7.625 ms | 0.05% |   7.568 ms | 0.04% |  18.161T |    378x |   7.547 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    340x | 541.397 us | 0.37% | 485.053 us | 0.24% |   4.427T |   1150x | 446.710 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    394x |   1.607 ms | 0.15% |   1.549 ms | 0.13% |  11.087T |    394x |   1.526 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    332x |   7.611 ms | 0.04% |   7.555 ms | 0.04% |  18.191T |    332x |   7.534 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  10 |     1.05e-16 |    5.67e+00 |   2147483648 |    348x |   1.570 ms | 0.08% |   1.515 ms | 0.07% |   1.418T |    353x |   1.482 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1257003 |     1.33e-16 |    2.48e+00 |   2147483648 |    314x |   1.570 ms | 0.08% |   1.515 ms | 0.07% |   1.418T |    352x |   1.482 ms |

## bench_dgemm_sweep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    334x |   6.246 ms | 0.78% |   6.220 ms | 0.79% |   2.762T |    334x |   6.260 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    374x |   6.243 ms | 0.65% |   6.217 ms | 0.65% |   2.763T |    374x |   6.261 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    364x |   6.307 ms | 0.47% |   6.281 ms | 0.48% |   2.735T |    364x |   6.270 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    364x |   7.954 ms | 0.13% |   7.928 ms | 0.13% |   2.167T |    364x |   7.887 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    382x |  11.006 ms | 0.05% |  10.980 ms | 0.05% |   1.565T |    382x |  10.935 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    472x |  11.663 ms | 0.05% |  11.637 ms | 0.04% |   1.476T |    472x |  11.594 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    589x |  25.452 ms | 0.39% |  25.425 ms | 0.39% |   2.703T |    589x |  25.480 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |    704x |   1.267 ms | 0.19% |   1.256 ms | 0.19% |  13.679T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |    994x |   3.811 ms | 0.31% |   3.798 ms | 0.31% |   4.523T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1162x |  12.004 ms | 0.09% |  11.992 ms | 0.09% |   1.433T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |    948x |   1.658 ms | 0.34% |   1.647 ms | 0.34% |  10.432T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1148x |   2.993 ms | 0.73% |   2.982 ms | 0.73% |   5.761T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1096x |   5.576 ms | 0.14% |   5.564 ms | 0.14% |   3.088T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |    874x |   3.851 ms | 0.15% |   3.839 ms | 0.15% |  17.898T |         |            |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    458x |  11.072 ms | 0.02% |  11.047 ms | 0.02% |   1.555T |    458x |  11.023 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    384x |  11.109 ms | 0.06% |  11.085 ms | 0.02% |   1.550T |    384x |  11.061 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    324x |  11.224 ms | 0.02% |  11.200 ms | 0.02% |   1.534T |    324x |  11.175 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    504x |  18.291 ms | 0.09% |  18.266 ms | 0.09% | 940.524G |    504x |  18.244 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    371x |  40.360 ms | 0.03% |  40.335 ms | 0.03% | 425.935G |    371x |  40.307 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    293x |  51.199 ms | 0.01% |  51.174 ms | 0.01% | 335.713G |    293x |  51.150 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    338x |  44.364 ms | 0.22% |  44.339 ms | 0.22% |   1.550T |    338x |  44.420 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    644x |  10.970 ms | 0.10% |  10.953 ms | 0.10% |   1.569T |    644x |  10.957 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    318x |  10.980 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    318x |  10.956 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    318x |  10.979 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    318x |  10.956 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    332x |  10.979 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    332x |  10.956 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    358x |  10.979 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    358x |  10.956 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    302x |  10.979 ms | 0.01% |  10.962 ms | 0.01% |   1.567T |    302x |  10.957 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    343x |  43.738 ms | 0.01% |  43.720 ms | 0.01% |   1.572T |    343x |  43.717 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    316x |   1.065 ms | 0.17% |   1.032 ms | 0.13% |  16.655T |    515x |   1.011 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    310x |   1.065 ms | 0.17% |   1.031 ms | 0.13% |  16.658T |    515x |   1.011 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    316x |   1.065 ms | 0.17% |   1.032 ms | 0.14% |  16.654T |    515x |   1.011 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    316x |   1.067 ms | 0.14% |   1.033 ms | 0.12% |  16.631T |    514x |   1.012 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    368x |   1.068 ms | 0.14% |   1.034 ms | 0.13% |  16.616T |    515x |   1.013 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    406x |   1.062 ms | 0.15% |   1.028 ms | 0.14% |  16.712T |    514x |   1.007 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    336x |   3.759 ms | 0.06% |   3.725 ms | 0.05% |  18.449T |    336x |   3.706 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    310x | 789.197 us | 0.23% | 759.797 us | 0.22% |  22.611T |    704x | 743.444 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    758x | 789.590 us | 0.20% | 760.032 us | 0.19% |  22.604T |    758x | 743.439 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    342x | 789.978 us | 0.27% | 760.405 us | 0.20% |  22.593T |    703x | 743.516 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    380x | 790.285 us | 0.24% | 760.497 us | 0.20% |  22.590T |    703x | 744.034 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    364x | 790.346 us | 0.21% | 760.699 us | 0.20% |  22.584T |    701x | 744.160 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    342x | 783.106 us | 0.20% | 753.423 us | 0.20% |  22.802T |    709x | 736.217 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    666x |   2.726 ms | 0.12% |   2.698 ms | 0.11% |  25.473T |    666x |   2.670 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    338x |   1.538 ms | 0.10% |   1.488 ms | 0.09% |  11.546T |    355x |   1.470 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    320x |   1.538 ms | 0.12% |   1.487 ms | 0.10% |  11.552T |    355x |   1.469 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    360x |   1.539 ms | 0.12% |   1.488 ms | 0.10% |  11.545T |    360x |   1.469 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    320x |   1.539 ms | 0.10% |   1.488 ms | 0.09% |  11.543T |    354x |   1.471 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    508x |   1.150 ms | 0.16% |   1.099 ms | 0.14% |  15.634T |    508x |   1.081 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    434x |   1.142 ms | 0.18% |   1.091 ms | 0.15% |  15.744T |    485x |   1.073 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    392x |   5.375 ms | 0.05% |   5.325 ms | 0.04% |  12.905T |    392x |   5.305 ms |
