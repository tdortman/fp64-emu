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
Run:  [1/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.317014ms GPU, 1.335300ms CPU, 0.43s total GPU, 0.45s total wall, 324x 
Pass: Batch: 1.313246ms GPU, 0.52s total GPU, 0.52s total wall, 396x
Run:  [2/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363152ms GPU, 10.380612ms CPU, 7.25s total GPU, 7.30s total wall, 700x 
Pass: Batch: 10.359191ms GPU, 7.25s total GPU, 7.25s total wall, 700x
Run:  [3/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 81.085727ms GPU, 81.104004ms CPU, 15.00s total GPU, 15.01s total wall, 185x 
Pass: Batch: 81.077640ms GPU, 15.00s total GPU, 15.00s total wall, 185x
Run:  [4/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.318150ms GPU, 1.337461ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.313009ms GPU, 0.51s total GPU, 0.51s total wall, 391x
Run:  [5/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362788ms GPU, 10.379958ms CPU, 4.73s total GPU, 4.75s total wall, 456x 
Pass: Batch: 10.358755ms GPU, 4.72s total GPU, 4.72s total wall, 456x
Run:  [6/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 81.015310ms GPU, 81.033916ms CPU, 15.07s total GPU, 15.08s total wall, 186x 
Pass: Batch: 80.747549ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [7/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.314847ms GPU, 1.333579ms CPU, 0.83s total GPU, 0.87s total wall, 630x 
Pass: Batch: 1.307588ms GPU, 0.82s total GPU, 0.82s total wall, 630x
Run:  [8/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362456ms GPU, 10.379739ms CPU, 3.27s total GPU, 3.29s total wall, 316x 
Pass: Batch: 10.315296ms GPU, 3.26s total GPU, 3.26s total wall, 316x
Run:  [9/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 81.014305ms GPU, 81.032143ms CPU, 15.07s total GPU, 15.08s total wall, 186x 
Pass: Batch: 80.742972ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [10/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.313584ms GPU, 1.332514ms CPU, 0.58s total GPU, 0.61s total wall, 438x 
Pass: Batch: 1.307473ms GPU, 0.57s total GPU, 0.57s total wall, 438x
Run:  [11/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.318912ms GPU, 1.339249ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.308117ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [14/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.352926ms GPU, 1.377796ms CPU, 0.47s total GPU, 0.49s total wall, 346x 
Pass: Batch: 1.330696ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [17/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.442309ms GPU, 10.465735ms CPU, 3.22s total GPU, 3.24s total wall, 308x 
Pass: Batch: 10.427495ms GPU, 3.21s total GPU, 3.21s total wall, 308x
Run:  [18/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.283819ms GPU, 81.308400ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.245374ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [19/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353555ms GPU, 1.378611ms CPU, 0.45s total GPU, 0.47s total wall, 332x 
Pass: Batch: 1.330739ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [20/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.451131ms GPU, 10.474902ms CPU, 4.35s total GPU, 4.38s total wall, 416x 
Pass: Batch: 10.428687ms GPU, 4.34s total GPU, 4.34s total wall, 416x
Run:  [21/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.281709ms GPU, 81.306511ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.250939ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [22/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353548ms GPU, 1.378442ms CPU, 0.44s total GPU, 0.46s total wall, 322x 
Pass: Batch: 1.330950ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [23/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.450448ms GPU, 10.473996ms CPU, 3.74s total GPU, 3.77s total wall, 358x 
Pass: Batch: 10.427304ms GPU, 3.73s total GPU, 3.73s total wall, 358x
Run:  [24/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.289801ms GPU, 81.314198ms CPU, 15.04s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.243197ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [25/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353774ms GPU, 1.378919ms CPU, 0.41s total GPU, 0.43s total wall, 300x 
Pass: Batch: 1.330974ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [26/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353591ms GPU, 1.378765ms CPU, 0.74s total GPU, 0.78s total wall, 546x 
Pass: Batch: 1.331080ms GPU, 0.73s total GPU, 0.73s total wall, 546x
Run:  [29/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.373946ms GPU, 0.414751ms CPU, 0.16s total GPU, 0.20s total wall, 436x 
Pass: Batch: 0.360359ms GPU, 0.51s total GPU, 0.51s total wall, 1427x
Run:  [32/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.534043ms GPU, 1.576338ms CPU, 0.54s total GPU, 0.58s total wall, 350x 
Pass: Batch: 1.530927ms GPU, 0.54s total GPU, 0.54s total wall, 350x
Run:  [33/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.782124ms GPU, 7.823902ms CPU, 2.77s total GPU, 2.81s total wall, 356x 
Pass: Batch: 7.786493ms GPU, 2.77s total GPU, 2.77s total wall, 356x
Run:  [34/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.374637ms GPU, 0.415862ms CPU, 0.12s total GPU, 0.15s total wall, 314x 
Pass: Batch: 0.360070ms GPU, 0.52s total GPU, 0.52s total wall, 1435x
Run:  [35/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.541304ms GPU, 1.583948ms CPU, 0.50s total GPU, 0.53s total wall, 322x 
Pass: Batch: 1.531230ms GPU, 0.52s total GPU, 0.52s total wall, 342x
Run:  [36/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.800754ms GPU, 7.842653ms CPU, 4.54s total GPU, 4.60s total wall, 582x 
Pass: Batch: 7.811537ms GPU, 4.55s total GPU, 4.55s total wall, 582x
Run:  [37/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.374647ms GPU, 0.415894ms CPU, 0.13s total GPU, 0.16s total wall, 352x 
Pass: Batch: 0.360105ms GPU, 0.52s total GPU, 0.52s total wall, 1438x
Run:  [38/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 1.542187ms GPU, 1.584033ms CPU, 0.48s total GPU, 0.51s total wall, 310x 
Pass: Batch: 1.531744ms GPU, 0.52s total GPU, 0.52s total wall, 340x
Run:  [39/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 7.818605ms GPU, 7.860333ms CPU, 3.00s total GPU, 3.04s total wall, 384x 
Pass: Batch: 7.821725ms GPU, 3.00s total GPU, 3.00s total wall, 384x
Run:  [40/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.374930ms GPU, 0.416487ms CPU, 0.19s total GPU, 0.23s total wall, 500x 
Pass: Batch: 0.360532ms GPU, 0.52s total GPU, 0.52s total wall, 1434x
Run:  [41/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Pass: Cold: 0.374568ms GPU, 0.416129ms CPU, 0.11s total GPU, 0.14s total wall, 306x 
Pass: Batch: 0.360432ms GPU, 0.50s total GPU, 0.50s total wall, 1394x
Run:  [44/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347208ms GPU, 0.381583ms CPU, 0.11s total GPU, 0.13s total wall, 308x 
Pass: Batch: 0.325944ms GPU, 0.51s total GPU, 0.51s total wall, 1568x
Run:  [47/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.452019ms GPU, 1.487455ms CPU, 0.56s total GPU, 0.60s total wall, 388x 
Pass: Batch: 1.447274ms GPU, 0.56s total GPU, 0.56s total wall, 388x
Run:  [48/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.339898ms GPU, 7.376673ms CPU, 2.47s total GPU, 2.50s total wall, 336x 
Pass: Batch: 7.345222ms GPU, 2.47s total GPU, 2.47s total wall, 336x
Run:  [49/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347340ms GPU, 0.382646ms CPU, 0.12s total GPU, 0.14s total wall, 332x 
Pass: Batch: 0.326119ms GPU, 0.51s total GPU, 0.51s total wall, 1567x
Run:  [50/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.457974ms GPU, 1.493500ms CPU, 0.80s total GPU, 0.85s total wall, 548x 
Pass: Batch: 1.451219ms GPU, 0.80s total GPU, 0.80s total wall, 548x
Run:  [51/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.358502ms GPU, 7.393857ms CPU, 2.59s total GPU, 2.62s total wall, 352x 
Pass: Batch: 7.360814ms GPU, 2.59s total GPU, 2.59s total wall, 352x
Run:  [52/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347405ms GPU, 0.381328ms CPU, 0.14s total GPU, 0.17s total wall, 390x 
Pass: Batch: 0.326132ms GPU, 0.51s total GPU, 0.51s total wall, 1565x
Run:  [53/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.460707ms GPU, 1.496153ms CPU, 0.58s total GPU, 0.62s total wall, 398x 
Pass: Batch: 1.452686ms GPU, 0.58s total GPU, 0.58s total wall, 398x
Run:  [54/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.380014ms GPU, 7.415303ms CPU, 2.98s total GPU, 3.02s total wall, 404x 
Pass: Batch: 7.382807ms GPU, 2.98s total GPU, 2.98s total wall, 404x
Run:  [55/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347797ms GPU, 0.382758ms CPU, 0.11s total GPU, 0.14s total wall, 314x 
Pass: Batch: 0.328081ms GPU, 0.51s total GPU, 0.51s total wall, 1558x
Run:  [56/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.347375ms GPU, 0.381769ms CPU, 0.13s total GPU, 0.17s total wall, 382x 
Pass: Batch: 0.327512ms GPU, 0.51s total GPU, 0.51s total wall, 1572x
Run:  [59/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.260994ms GPU, 0.271322ms CPU, 0.21s total GPU, 0.27s total wall, 794x 
Run:  [62/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.014428ms GPU, 1.025338ms CPU, 0.89s total GPU, 0.95s total wall, 882x 
Run:  [63/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 6.029156ms GPU, 6.040311ms CPU, 6.37s total GPU, 6.43s total wall, 1056x 
Run:  [64/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.260824ms GPU, 0.271392ms CPU, 0.18s total GPU, 0.23s total wall, 674x 
Run:  [65/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.021332ms GPU, 1.032317ms CPU, 1.11s total GPU, 1.18s total wall, 1090x 
Run:  [66/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 6.075171ms GPU, 6.086372ms CPU, 9.39s total GPU, 9.48s total wall, 1546x 
Run:  [67/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.260099ms GPU, 0.271075ms CPU, 0.14s total GPU, 0.18s total wall, 530x 
Run:  [68/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.022794ms GPU, 1.033625ms CPU, 1.08s total GPU, 1.14s total wall, 1058x 
Run:  [69/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 6.072044ms GPU, 6.082550ms CPU, 6.72s total GPU, 6.78s total wall, 1106x 
Run:  [70/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 31.743576ms GPU, 31.753948ms CPU, 14.98s total GPU, 15.01s total wall, 472x 
Run:  [71/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.047047ms GPU, 33.057413ms CPU, 15.00s total GPU, 15.03s total wall, 454x 
Run:  [74/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.644267ms GPU, 1.666022ms CPU, 0.80s total GPU, 0.83s total wall, 484x 
Pass: Batch: 1.639702ms GPU, 0.79s total GPU, 0.79s total wall, 484x
Run:  [77/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.847183ms GPU, 11.869268ms CPU, 3.79s total GPU, 3.81s total wall, 320x 
Pass: Batch: 11.848423ms GPU, 3.79s total GPU, 3.79s total wall, 320x
Run:  [78/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 92.814699ms GPU, 92.837637ms CPU, 15.04s total GPU, 15.05s total wall, 162x 
Pass: Batch: 92.944870ms GPU, 15.06s total GPU, 15.06s total wall, 162x
Run:  [79/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.647647ms GPU, 1.669368ms CPU, 0.92s total GPU, 0.96s total wall, 558x 
Pass: Batch: 1.642181ms GPU, 0.92s total GPU, 0.92s total wall, 558x
Run:  [80/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.861884ms GPU, 11.884159ms CPU, 3.72s total GPU, 3.75s total wall, 314x 
Pass: Batch: 11.858492ms GPU, 3.72s total GPU, 3.72s total wall, 314x
Run:  [81/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 93.011364ms GPU, 93.034171ms CPU, 15.07s total GPU, 15.08s total wall, 162x 
Pass: Batch: 93.093778ms GPU, 15.08s total GPU, 15.08s total wall, 162x
Run:  [82/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.647523ms GPU, 1.669355ms CPU, 0.83s total GPU, 0.87s total wall, 504x 
Pass: Batch: 1.643098ms GPU, 0.83s total GPU, 0.83s total wall, 504x
Run:  [83/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.864022ms GPU, 11.886195ms CPU, 3.75s total GPU, 3.77s total wall, 316x 
Pass: Batch: 11.861927ms GPU, 3.75s total GPU, 3.75s total wall, 316x
Run:  [84/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 93.038506ms GPU, 93.061450ms CPU, 15.07s total GPU, 15.08s total wall, 162x 
Pass: Batch: 93.092894ms GPU, 15.08s total GPU, 15.08s total wall, 162x
Run:  [85/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 8.071911ms GPU, 8.093782ms CPU, 2.70s total GPU, 2.72s total wall, 334x 
Pass: Batch: 8.057860ms GPU, 2.69s total GPU, 2.69s total wall, 334x
Run:  [86/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 8.897898ms GPU, 8.919818ms CPU, 3.10s total GPU, 3.12s total wall, 348x 
Pass: Batch: 8.882792ms GPU, 3.09s total GPU, 3.09s total wall, 348x
Run:  [89/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.286056ms GPU, 1.302431ms CPU, 0.39s total GPU, 0.41s total wall, 302x 
Pass: Batch: 1.284249ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [92/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.135787ms GPU, 9.152401ms CPU, 3.11s total GPU, 3.13s total wall, 340x 
Pass: Batch: 9.134490ms GPU, 3.11s total GPU, 3.11s total wall, 340x
Run:  [93/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.808778ms GPU, 70.825817ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.812658ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [94/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.285330ms GPU, 1.301766ms CPU, 0.41s total GPU, 0.44s total wall, 322x 
Pass: Batch: 1.284613ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [95/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.135671ms GPU, 9.152430ms CPU, 3.51s total GPU, 3.53s total wall, 384x 
Pass: Batch: 9.134992ms GPU, 3.51s total GPU, 3.51s total wall, 384x
Run:  [96/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.816749ms GPU, 70.833713ms CPU, 15.01s total GPU, 15.03s total wall, 212x 
Pass: Batch: 70.817855ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [97/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.279642ms GPU, 1.295922ms CPU, 0.42s total GPU, 0.44s total wall, 326x 
Pass: Batch: 1.277957ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [98/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.089973ms GPU, 9.106589ms CPU, 2.98s total GPU, 3.00s total wall, 328x 
Pass: Batch: 9.089149ms GPU, 2.98s total GPU, 2.98s total wall, 328x
Run:  [99/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 70.450710ms GPU, 70.468079ms CPU, 15.01s total GPU, 15.02s total wall, 213x 
Pass: Batch: 70.445117ms GPU, 15.00s total GPU, 15.00s total wall, 213x
Run:  [100/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.279426ms GPU, 1.295920ms CPU, 0.56s total GPU, 0.59s total wall, 436x 
Pass: Batch: 1.277811ms GPU, 0.56s total GPU, 0.56s total wall, 436x
Run:  [101/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.279644ms GPU, 1.295919ms CPU, 0.43s total GPU, 0.45s total wall, 334x 
Pass: Batch: 1.277917ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [104/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174002ms GPU, 0.203289ms CPU, 0.06s total GPU, 0.09s total wall, 352x 
Pass: Batch: 0.155392ms GPU, 0.50s total GPU, 0.50s total wall, 3226x
Run:  [107/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746098ms GPU, 0.775732ms CPU, 0.27s total GPU, 0.31s total wall, 368x 
Pass: Batch: 0.737808ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [108/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.424545ms GPU, 4.453990ms CPU, 1.94s total GPU, 1.98s total wall, 438x 
Pass: Batch: 4.476512ms GPU, 1.96s total GPU, 1.96s total wall, 438x
Run:  [109/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.172686ms GPU, 0.201749ms CPU, 0.07s total GPU, 0.10s total wall, 384x 
Pass: Batch: 0.152602ms GPU, 1.48s total GPU, 1.48s total wall, 9690x
Run:  [110/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.716503ms GPU, 0.745932ms CPU, 0.33s total GPU, 0.37s total wall, 466x 
Pass: Batch: 0.708355ms GPU, 0.52s total GPU, 0.52s total wall, 732x
Run:  [111/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.980975ms GPU, 4.010435ms CPU, 1.45s total GPU, 1.48s total wall, 364x 
Pass: Batch: 3.980336ms GPU, 1.45s total GPU, 1.45s total wall, 364x
Run:  [112/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174415ms GPU, 0.202578ms CPU, 0.05s total GPU, 0.08s total wall, 306x 
Pass: Batch: 0.154803ms GPU, 0.50s total GPU, 0.50s total wall, 3233x
Run:  [113/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.740574ms GPU, 0.770134ms CPU, 0.27s total GPU, 0.31s total wall, 370x 
Pass: Batch: 0.731749ms GPU, 0.52s total GPU, 0.52s total wall, 707x
Run:  [114/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.263946ms GPU, 4.293353ms CPU, 1.78s total GPU, 1.82s total wall, 418x 
Pass: Batch: 4.305842ms GPU, 1.80s total GPU, 1.80s total wall, 418x
Run:  [115/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174594ms GPU, 0.203316ms CPU, 0.07s total GPU, 0.10s total wall, 386x 
Pass: Batch: 0.154946ms GPU, 0.50s total GPU, 0.50s total wall, 3234x
Run:  [116/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.174504ms GPU, 0.202927ms CPU, 0.06s total GPU, 0.09s total wall, 346x 
Pass: Batch: 0.155231ms GPU, 1.49s total GPU, 1.49s total wall, 9594x
Run:  [119/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.409107ms GPU, 0.462497ms CPU, 0.14s total GPU, 0.18s total wall, 348x 
Pass: Batch: 0.386585ms GPU, 0.52s total GPU, 0.52s total wall, 1334x
Run:  [122/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.491683ms GPU, 1.545219ms CPU, 0.55s total GPU, 0.58s total wall, 366x 
Pass: Batch: 1.478029ms GPU, 0.54s total GPU, 0.54s total wall, 366x
Run:  [123/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.355549ms GPU, 7.409434ms CPU, 2.63s total GPU, 2.67s total wall, 358x 
Pass: Batch: 7.357231ms GPU, 2.63s total GPU, 2.63s total wall, 358x
Run:  [124/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415121ms GPU, 1.468444ms CPU, 0.43s total GPU, 0.46s total wall, 304x 
Pass: Batch: 1.392618ms GPU, 0.52s total GPU, 0.52s total wall, 375x
Run:  [125/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.283497ms GPU, 10.337601ms CPU, 4.61s total GPU, 4.65s total wall, 448x 
Pass: Batch: 10.240631ms GPU, 4.59s total GPU, 4.59s total wall, 448x
Run:  [126/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.174634ms GPU, 81.230103ms CPU, 15.02s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.115416ms GPU, 15.01s total GPU, 15.01s total wall, 185x
Run:  [127/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.415470ms GPU, 1.468492ms CPU, 0.50s total GPU, 0.54s total wall, 356x 
Pass: Batch: 1.393152ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [128/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.283993ms GPU, 10.337575ms CPU, 3.50s total GPU, 3.53s total wall, 340x 
Pass: Batch: 10.241677ms GPU, 3.48s total GPU, 3.48s total wall, 340x
Run:  [129/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 81.189948ms GPU, 81.245132ms CPU, 15.02s total GPU, 15.04s total wall, 185x 
Pass: Batch: 81.125740ms GPU, 15.01s total GPU, 15.01s total wall, 185x
Run:  [130/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409664ms GPU, 1.463502ms CPU, 0.53s total GPU, 0.57s total wall, 376x 
Pass: Batch: 1.387741ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [131/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.409763ms GPU, 1.463241ms CPU, 0.61s total GPU, 0.66s total wall, 434x 
Pass: Batch: 1.387652ms GPU, 0.60s total GPU, 0.60s total wall, 434x
Run:  [134/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.875629ms GPU, 0.900502ms CPU, 0.46s total GPU, 0.50s total wall, 528x 
Pass: Batch: 0.896133ms GPU, 0.52s total GPU, 0.52s total wall, 579x
Run:  [137/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 6.630023ms GPU, 6.655305ms CPU, 2.51s total GPU, 2.53s total wall, 378x 
Pass: Batch: 6.686207ms GPU, 2.53s total GPU, 2.53s total wall, 378x
Run:  [138/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 53.236060ms GPU, 53.261938ms CPU, 15.01s total GPU, 15.03s total wall, 282x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (280 < 282)
Pass: Batch: 53.592905ms GPU, 15.01s total GPU, 15.01s total wall, 280x
Run:  [139/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.890492ms GPU, 0.915254ms CPU, 0.44s total GPU, 0.48s total wall, 498x 
Pass: Batch: 0.911386ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [140/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.747016ms GPU, 6.771944ms CPU, 2.55s total GPU, 2.58s total wall, 378x 
Pass: Batch: 6.785028ms GPU, 2.56s total GPU, 2.56s total wall, 378x
Run:  [141/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 53.911733ms GPU, 53.937483ms CPU, 14.99s total GPU, 15.01s total wall, 278x 
Pass: Batch: 54.133912ms GPU, 15.05s total GPU, 15.05s total wall, 278x
Run:  [142/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.894274ms GPU, 0.919173ms CPU, 0.48s total GPU, 0.52s total wall, 540x 
Pass: Batch: 0.916084ms GPU, 0.51s total GPU, 0.51s total wall, 561x
Run:  [143/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.780223ms GPU, 6.805385ms CPU, 2.33s total GPU, 2.36s total wall, 344x 
Pass: Batch: 6.814531ms GPU, 2.34s total GPU, 2.34s total wall, 344x
Run:  [144/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 54.170923ms GPU, 54.196321ms CPU, 15.01s total GPU, 15.02s total wall, 277x 
Pass: Batch: 54.317972ms GPU, 15.05s total GPU, 15.05s total wall, 277x
Run:  [145/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 3.931022ms GPU, 3.955983ms CPU, 1.28s total GPU, 1.31s total wall, 326x 
Pass: Batch: 3.914816ms GPU, 1.28s total GPU, 1.28s total wall, 326x
Run:  [146/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 4.315307ms GPU, 4.340261ms CPU, 1.67s total GPU, 1.70s total wall, 388x 
Pass: Batch: 4.300096ms GPU, 1.67s total GPU, 1.67s total wall, 388x
Run:  [149/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243383ms GPU, 0.278414ms CPU, 0.08s total GPU, 0.11s total wall, 326x 
Pass: Batch: 0.221685ms GPU, 0.50s total GPU, 0.50s total wall, 2270x
Run:  [152/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.000171ms GPU, 1.036095ms CPU, 0.45s total GPU, 0.49s total wall, 448x 
Pass: Batch: 0.992836ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [153/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.621536ms GPU, 5.657000ms CPU, 2.41s total GPU, 2.45s total wall, 428x 
Pass: Batch: 5.663596ms GPU, 2.42s total GPU, 2.42s total wall, 428x
Run:  [154/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243437ms GPU, 0.277988ms CPU, 0.08s total GPU, 0.11s total wall, 326x 
Pass: Batch: 0.221658ms GPU, 0.50s total GPU, 0.50s total wall, 2264x
Run:  [155/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002062ms GPU, 1.038090ms CPU, 0.36s total GPU, 0.39s total wall, 358x 
Pass: Batch: 0.994847ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [156/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.585608ms GPU, 5.621204ms CPU, 2.57s total GPU, 2.61s total wall, 460x 
Pass: Batch: 5.632659ms GPU, 2.59s total GPU, 2.59s total wall, 460x
Run:  [157/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243645ms GPU, 0.278355ms CPU, 0.08s total GPU, 0.10s total wall, 314x 
Pass: Batch: 0.221821ms GPU, 0.50s total GPU, 0.50s total wall, 2276x
Run:  [158/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.004313ms GPU, 1.040595ms CPU, 0.38s total GPU, 0.41s total wall, 376x 
Pass: Batch: 0.995765ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [159/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.631361ms GPU, 5.666936ms CPU, 2.62s total GPU, 2.67s total wall, 466x 
Pass: Batch: 5.674652ms GPU, 2.64s total GPU, 2.64s total wall, 466x
Run:  [160/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243715ms GPU, 0.279302ms CPU, 0.08s total GPU, 0.11s total wall, 318x 
Pass: Batch: 0.221940ms GPU, 1.49s total GPU, 1.49s total wall, 6711x
Run:  [161/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243931ms GPU, 0.278831ms CPU, 0.08s total GPU, 0.11s total wall, 332x 
Pass: Batch: 0.222112ms GPU, 0.50s total GPU, 0.50s total wall, 2262x
Run:  [164/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270608ms GPU, 0.312252ms CPU, 0.09s total GPU, 0.12s total wall, 332x 
Pass: Batch: 0.256479ms GPU, 0.51s total GPU, 0.51s total wall, 1991x
Run:  [167/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.089939ms GPU, 1.132442ms CPU, 0.36s total GPU, 0.40s total wall, 334x 
Pass: Batch: 1.077151ms GPU, 0.52s total GPU, 0.52s total wall, 484x
Run:  [168/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.048382ms GPU, 6.090329ms CPU, 2.10s total GPU, 2.14s total wall, 348x 
Pass: Batch: 6.090105ms GPU, 2.12s total GPU, 2.12s total wall, 348x
Run:  [169/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270792ms GPU, 0.311741ms CPU, 0.09s total GPU, 0.12s total wall, 316x 
Pass: Batch: 0.256615ms GPU, 0.51s total GPU, 0.51s total wall, 1976x
Run:  [170/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.089966ms GPU, 1.131937ms CPU, 0.39s total GPU, 0.43s total wall, 362x 
Pass: Batch: 1.076979ms GPU, 0.52s total GPU, 0.52s total wall, 483x
Run:  [171/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.048397ms GPU, 6.090991ms CPU, 1.97s total GPU, 2.01s total wall, 326x 
Pass: Batch: 6.087227ms GPU, 1.98s total GPU, 1.98s total wall, 326x
Run:  [172/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.270679ms GPU, 0.311333ms CPU, 0.09s total GPU, 0.13s total wall, 348x 
Pass: Batch: 0.256433ms GPU, 0.51s total GPU, 0.51s total wall, 1985x
Run:  [173/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 1.089532ms GPU, 1.132284ms CPU, 0.54s total GPU, 0.59s total wall, 498x 
Pass: Batch: 1.076705ms GPU, 0.54s total GPU, 0.54s total wall, 498x
Run:  [174/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 6.052012ms GPU, 6.094418ms CPU, 3.79s total GPU, 3.85s total wall, 626x 
Pass: Batch: 6.093633ms GPU, 3.81s total GPU, 3.81s total wall, 626x
Run:  [175/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271657ms GPU, 0.313413ms CPU, 0.09s total GPU, 0.12s total wall, 318x 
Pass: Batch: 0.257276ms GPU, 0.51s total GPU, 0.51s total wall, 1975x
Run:  [176/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Pass: Cold: 0.271471ms GPU, 0.312705ms CPU, 0.11s total GPU, 0.15s total wall, 410x 
Pass: Batch: 0.257090ms GPU, 0.51s total GPU, 0.51s total wall, 1979x
Run:  [179/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.268591ms GPU, 0.280328ms CPU, 0.24s total GPU, 0.31s total wall, 902x 
Run:  [182/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.064338ms GPU, 1.076069ms CPU, 1.14s total GPU, 1.20s total wall, 1070x 
Run:  [183/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 6.341709ms GPU, 6.352780ms CPU, 7.38s total GPU, 7.44s total wall, 1164x 
Run:  [184/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.267603ms GPU, 0.279353ms CPU, 0.21s total GPU, 0.27s total wall, 770x 
Run:  [185/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.071834ms GPU, 1.083257ms CPU, 1.05s total GPU, 1.10s total wall, 978x 
Run:  [186/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 6.362515ms GPU, 6.374210ms CPU, 6.74s total GPU, 6.80s total wall, 1060x 
Run:  [187/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.274977ms GPU, 0.286394ms CPU, 0.15s total GPU, 0.19s total wall, 548x 
Run:  [188/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.070671ms GPU, 1.082113ms CPU, 1.10s total GPU, 1.16s total wall, 1030x 
Run:  [189/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 6.341562ms GPU, 6.353221ms CPU, 7.55s total GPU, 7.61s total wall, 1190x 
Run:  [190/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 37.769019ms GPU, 37.779825ms CPU, 14.99s total GPU, 15.02s total wall, 397x 
Run:  [191/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 39.242016ms GPU, 39.252898ms CPU, 14.99s total GPU, 15.01s total wall, 382x 
Run:  [194/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203263ms GPU, 0.238774ms CPU, 0.07s total GPU, 0.10s total wall, 330x 
Pass: Batch: 0.189799ms GPU, 0.51s total GPU, 0.51s total wall, 2683x
Run:  [197/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.841672ms GPU, 0.878317ms CPU, 0.30s total GPU, 0.33s total wall, 354x 
Pass: Batch: 0.831614ms GPU, 0.52s total GPU, 0.52s total wall, 625x
Run:  [198/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.939916ms GPU, 4.976752ms CPU, 1.86s total GPU, 1.90s total wall, 376x 
Pass: Batch: 4.993588ms GPU, 1.88s total GPU, 1.88s total wall, 376x
Run:  [199/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202505ms GPU, 0.238564ms CPU, 0.08s total GPU, 0.12s total wall, 418x 
Pass: Batch: 0.189362ms GPU, 0.51s total GPU, 0.51s total wall, 2685x
Run:  [200/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.841594ms GPU, 0.878449ms CPU, 0.39s total GPU, 0.44s total wall, 464x 
Pass: Batch: 0.832072ms GPU, 0.52s total GPU, 0.52s total wall, 623x
Run:  [201/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.943902ms GPU, 4.980259ms CPU, 1.95s total GPU, 1.99s total wall, 394x 
Pass: Batch: 4.990890ms GPU, 1.97s total GPU, 1.97s total wall, 394x
Run:  [202/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203154ms GPU, 0.239388ms CPU, 0.06s total GPU, 0.09s total wall, 312x 
Pass: Batch: 0.189892ms GPU, 0.51s total GPU, 0.51s total wall, 2664x
Run:  [203/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.841318ms GPU, 0.877847ms CPU, 0.30s total GPU, 0.34s total wall, 362x 
Pass: Batch: 0.831680ms GPU, 0.52s total GPU, 0.52s total wall, 624x
Run:  [204/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.934685ms GPU, 4.970855ms CPU, 1.90s total GPU, 1.94s total wall, 386x 
Pass: Batch: 4.989623ms GPU, 1.93s total GPU, 1.93s total wall, 386x
Run:  [205/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202780ms GPU, 0.238407ms CPU, 0.07s total GPU, 0.10s total wall, 356x 
Pass: Batch: 0.189017ms GPU, 0.51s total GPU, 0.51s total wall, 2682x
Run:  [206/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202772ms GPU, 0.238706ms CPU, 0.06s total GPU, 0.09s total wall, 320x 
Pass: Batch: 0.189602ms GPU, 0.50s total GPU, 0.50s total wall, 2660x
Run:  [209/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [211/274] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437248ms GPU, 0.497925ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.425956ms GPU, 0.51s total GPU, 0.51s total wall, 1208x
Run:  [212/274] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.577293ms GPU, 1.639149ms CPU, 0.48s total GPU, 0.51s total wall, 304x 
Pass: Batch: 1.560276ms GPU, 0.52s total GPU, 0.52s total wall, 335x
Run:  [213/274] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.892023ms GPU, 7.953100ms CPU, 3.49s total GPU, 3.54s total wall, 442x 
Pass: Batch: 7.894553ms GPU, 3.49s total GPU, 3.49s total wall, 442x
Run:  [214/274] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437299ms GPU, 0.498557ms CPU, 0.17s total GPU, 0.22s total wall, 400x 
Pass: Batch: 0.426114ms GPU, 0.52s total GPU, 0.52s total wall, 1213x
Run:  [215/274] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.577436ms GPU, 1.638548ms CPU, 0.52s total GPU, 0.55s total wall, 328x 
Pass: Batch: 1.559866ms GPU, 0.52s total GPU, 0.52s total wall, 336x
Run:  [216/274] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.889872ms GPU, 7.951162ms CPU, 2.87s total GPU, 2.92s total wall, 364x 
Pass: Batch: 7.891557ms GPU, 2.87s total GPU, 2.87s total wall, 364x
Run:  [217/274] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.437202ms GPU, 0.498708ms CPU, 0.14s total GPU, 0.18s total wall, 326x 
Pass: Batch: 0.426044ms GPU, 0.52s total GPU, 0.52s total wall, 1211x
Run:  [218/274] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.576768ms GPU, 1.638162ms CPU, 0.56s total GPU, 0.60s total wall, 352x 
Pass: Batch: 1.560052ms GPU, 0.55s total GPU, 0.55s total wall, 352x
Run:  [219/274] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.877814ms GPU, 7.938138ms CPU, 4.21s total GPU, 4.27s total wall, 534x 
Pass: Batch: 7.877473ms GPU, 4.21s total GPU, 4.21s total wall, 534x
Run:  [220/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441613ms GPU, 1.501228ms CPU, 0.51s total GPU, 0.55s total wall, 354x 
Pass: Batch: 1.418429ms GPU, 0.52s total GPU, 0.52s total wall, 369x
Run:  [221/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [222/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [223/274] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441087ms GPU, 1.500793ms CPU, 0.50s total GPU, 0.53s total wall, 344x 
Pass: Batch: 1.418473ms GPU, 0.52s total GPU, 0.52s total wall, 369x
Run:  [224/274] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [225/274] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [226/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=DualPipe_BitExact]
Pass: Cold: 6.776552ms GPU, 6.800880ms CPU, 2.51s total GPU, 2.53s total wall, 370x 
Pass: Batch: 6.820445ms GPU, 2.52s total GPU, 2.52s total wall, 370x
Run:  [227/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=DualPipe_BitExact]
Pass: Cold: 6.838822ms GPU, 6.863272ms CPU, 2.74s total GPU, 2.76s total wall, 400x 
Pass: Batch: 6.884960ms GPU, 2.75s total GPU, 2.75s total wall, 400x
Run:  [228/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=DualPipe_BitExact]
Pass: Cold: 7.113599ms GPU, 7.137959ms CPU, 2.36s total GPU, 2.38s total wall, 332x 
Pass: Batch: 7.156808ms GPU, 2.38s total GPU, 2.38s total wall, 332x
Run:  [229/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=DualPipe_BitExact]
Pass: Cold: 8.000585ms GPU, 8.025243ms CPU, 2.62s total GPU, 2.65s total wall, 328x 
Pass: Batch: 7.997959ms GPU, 2.62s total GPU, 2.62s total wall, 328x
Run:  [230/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=DualPipe_BitExact]
Pass: Cold: 10.054425ms GPU, 10.079705ms CPU, 3.24s total GPU, 3.26s total wall, 322x 
Pass: Batch: 10.058060ms GPU, 3.24s total GPU, 3.24s total wall, 322x
Run:  [231/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=DualPipe_BitExact]
Pass: Cold: 12.319506ms GPU, 12.344086ms CPU, 4.02s total GPU, 4.04s total wall, 326x 
Pass: Batch: 12.321630ms GPU, 4.02s total GPU, 4.02s total wall, 326x
Run:  [232/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=DualPipe_BitExact]
Pass: Cold: 27.648633ms GPU, 27.673222ms CPU, 14.99s total GPU, 15.02s total wall, 542x 
Pass: Batch: 27.684513ms GPU, 15.01s total GPU, 15.01s total wall, 542x
Run:  [233/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=Exact_TC_uFP64]
Pass: Cold: 1.338141ms GPU, 1.347721ms CPU, 1.19s total GPU, 1.24s total wall, 892x 
Run:  [234/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=Exact_TC_uFP64]
Pass: Cold: 3.784612ms GPU, 3.794356ms CPU, 5.89s total GPU, 5.97s total wall, 1556x 
Run:  [235/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=Exact_TC_uFP64]
Pass: Cold: 11.882812ms GPU, 11.893338ms CPU, 14.94s total GPU, 15.00s total wall, 1257x 
Run:  [236/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=Exact_TC_uFP64]
Pass: Cold: 1.629873ms GPU, 1.639991ms CPU, 1.69s total GPU, 1.74s total wall, 1036x 
Run:  [237/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=Exact_TC_uFP64]
Pass: Cold: 2.844451ms GPU, 2.854125ms CPU, 3.12s total GPU, 3.18s total wall, 1098x 
Run:  [238/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=Exact_TC_uFP64]
Pass: Cold: 5.240577ms GPU, 5.251003ms CPU, 7.25s total GPU, 7.33s total wall, 1384x 
Run:  [239/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=Exact_TC_uFP64]
Pass: Cold: 3.942542ms GPU, 3.953208ms CPU, 4.82s total GPU, 4.88s total wall, 1222x 
Run:  [240/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=uFP64]
Pass: Cold: 11.879642ms GPU, 11.901994ms CPU, 3.73s total GPU, 3.75s total wall, 314x 
Pass: Batch: 11.875082ms GPU, 3.73s total GPU, 3.73s total wall, 314x
Run:  [241/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=uFP64]
Pass: Cold: 11.901813ms GPU, 11.923994ms CPU, 4.09s total GPU, 4.12s total wall, 344x 
Pass: Batch: 11.894851ms GPU, 4.09s total GPU, 4.09s total wall, 344x
Run:  [242/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=uFP64]
Pass: Cold: 12.028445ms GPU, 12.050641ms CPU, 3.87s total GPU, 3.89s total wall, 322x 
Pass: Batch: 12.024836ms GPU, 3.87s total GPU, 3.87s total wall, 322x
Run:  [243/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=uFP64]
Pass: Cold: 18.265387ms GPU, 18.287944ms CPU, 7.67s total GPU, 7.70s total wall, 420x 
Pass: Batch: 18.253941ms GPU, 7.67s total GPU, 7.67s total wall, 420x
Run:  [244/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=uFP64]
Pass: Cold: 39.837629ms GPU, 39.860317ms CPU, 14.98s total GPU, 15.00s total wall, 376x 
Pass: Batch: 39.827428ms GPU, 14.98s total GPU, 14.98s total wall, 376x
Run:  [245/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=uFP64]
Pass: Cold: 50.315574ms GPU, 50.338388ms CPU, 14.99s total GPU, 15.01s total wall, 298x 
Pass: Batch: 50.302847ms GPU, 14.99s total GPU, 14.99s total wall, 298x
Run:  [246/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=uFP64]
Pass: Cold: 48.022122ms GPU, 48.044741ms CPU, 14.98s total GPU, 15.00s total wall, 312x 
Pass: Batch: 48.009295ms GPU, 14.98s total GPU, 14.98s total wall, 312x
Run:  [247/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.415522ms GPU, 10.432652ms CPU, 3.85s total GPU, 3.88s total wall, 370x 
Pass: Batch: 10.407258ms GPU, 3.85s total GPU, 3.85s total wall, 370x
Run:  [248/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362135ms GPU, 10.379333ms CPU, 3.65s total GPU, 3.67s total wall, 352x 
Pass: Batch: 10.358351ms GPU, 3.65s total GPU, 3.65s total wall, 352x
Run:  [249/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362603ms GPU, 10.379887ms CPU, 3.21s total GPU, 3.23s total wall, 310x 
Pass: Batch: 10.358962ms GPU, 3.21s total GPU, 3.21s total wall, 310x
Run:  [250/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363362ms GPU, 10.380546ms CPU, 3.21s total GPU, 3.23s total wall, 310x 
Pass: Batch: 10.359051ms GPU, 3.21s total GPU, 3.21s total wall, 310x
Run:  [251/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.363165ms GPU, 10.380305ms CPU, 3.32s total GPU, 3.34s total wall, 320x 
Pass: Batch: 10.358944ms GPU, 3.31s total GPU, 3.31s total wall, 320x
Run:  [252/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_Native_FP64]
Pass: Cold: 10.362965ms GPU, 10.380229ms CPU, 3.38s total GPU, 3.40s total wall, 326x 
Pass: Batch: 10.358731ms GPU, 3.38s total GPU, 3.38s total wall, 326x
Run:  [253/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 41.391752ms GPU, 41.409354ms CPU, 13.99s total GPU, 14.01s total wall, 338x 
Pass: Batch: 41.387690ms GPU, 13.99s total GPU, 13.99s total wall, 338x
Run:  [254/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.993382ms GPU, 1.029094ms CPU, 0.37s total GPU, 0.41s total wall, 374x 
Pass: Batch: 0.986783ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [255/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.995160ms GPU, 1.031167ms CPU, 0.50s total GPU, 0.55s total wall, 506x 
Pass: Batch: 0.987403ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [256/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.995908ms GPU, 1.031844ms CPU, 0.36s total GPU, 0.40s total wall, 364x 
Pass: Batch: 0.987653ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [257/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.998908ms GPU, 1.035161ms CPU, 0.44s total GPU, 0.48s total wall, 436x 
Pass: Batch: 0.990415ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [258/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.999860ms GPU, 1.035924ms CPU, 0.42s total GPU, 0.45s total wall, 416x 
Pass: Batch: 0.991398ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [259/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.988355ms GPU, 1.024287ms CPU, 0.45s total GPU, 0.49s total wall, 452x 
Pass: Batch: 0.980387ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [260/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 3.715182ms GPU, 3.750831ms CPU, 1.49s total GPU, 1.52s total wall, 400x 
Pass: Batch: 3.705769ms GPU, 1.48s total GPU, 1.48s total wall, 400x
Run:  [261/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746884ms GPU, 0.776809ms CPU, 0.27s total GPU, 0.30s total wall, 356x 
Pass: Batch: 0.738570ms GPU, 0.52s total GPU, 0.52s total wall, 700x
Run:  [262/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746552ms GPU, 0.776396ms CPU, 0.25s total GPU, 0.28s total wall, 330x 
Pass: Batch: 0.738972ms GPU, 0.52s total GPU, 0.52s total wall, 698x
Run:  [263/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.746854ms GPU, 0.776430ms CPU, 0.28s total GPU, 0.31s total wall, 374x 
Pass: Batch: 0.738691ms GPU, 0.51s total GPU, 0.51s total wall, 696x
Run:  [264/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747344ms GPU, 0.777076ms CPU, 0.29s total GPU, 0.33s total wall, 390x 
Pass: Batch: 0.739613ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [265/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.747736ms GPU, 0.779096ms CPU, 0.36s total GPU, 0.40s total wall, 476x 
Pass: Batch: 0.739160ms GPU, 0.51s total GPU, 0.51s total wall, 695x
Run:  [266/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.734248ms GPU, 0.764064ms CPU, 0.30s total GPU, 0.33s total wall, 404x 
Pass: Batch: 0.725476ms GPU, 0.51s total GPU, 0.51s total wall, 709x
Run:  [267/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 2.777433ms GPU, 2.806508ms CPU, 1.01s total GPU, 1.04s total wall, 364x 
Pass: Batch: 2.767118ms GPU, 1.01s total GPU, 1.01s total wall, 364x
Run:  [268/274] bench_dgemm_sweep [Device=0 Case=Outlier_0.1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.492200ms GPU, 1.546452ms CPU, 0.47s total GPU, 0.51s total wall, 318x 
Pass: Batch: 1.478688ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [269/274] bench_dgemm_sweep [Device=0 Case=Outlier_1% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.492068ms GPU, 1.546412ms CPU, 0.58s total GPU, 0.62s total wall, 388x 
Pass: Batch: 1.478775ms GPU, 0.57s total GPU, 0.57s total wall, 388x
Run:  [270/274] bench_dgemm_sweep [Device=0 Case=Outlier_5% Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.492048ms GPU, 1.546002ms CPU, 0.54s total GPU, 0.58s total wall, 360x 
Pass: Batch: 1.478289ms GPU, 0.53s total GPU, 0.53s total wall, 360x
Run:  [271/274] bench_dgemm_sweep [Device=0 Case=Bands_2 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.493632ms GPU, 1.547808ms CPU, 0.49s total GPU, 0.53s total wall, 330x 
Pass: Batch: 1.480260ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [272/274] bench_dgemm_sweep [Device=0 Case=Bands_4 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.119354ms GPU, 1.173573ms CPU, 0.39s total GPU, 0.43s total wall, 352x 
Pass: Batch: 1.106195ms GPU, 0.52s total GPU, 0.52s total wall, 473x
Run:  [273/274] bench_dgemm_sweep [Device=0 Case=Bands_8 Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.100568ms GPU, 1.154726ms CPU, 0.40s total GPU, 0.44s total wall, 362x 
Pass: Batch: 1.087616ms GPU, 0.52s total GPU, 0.52s total wall, 479x
Run:  [274/274] bench_dgemm_sweep [Device=0 Case=K8192_Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 5.430186ms GPU, 5.484425ms CPU, 1.82s total GPU, 1.86s total wall, 336x 
Pass: Batch: 5.416012ms GPU, 1.82s total GPU, 1.82s total wall, 336x
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | FallbackCells | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|---------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    324x |   1.335 ms | 0.17% |   1.317 ms | 0.15% |   1.631T |    396x |   1.313 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    700x |  10.381 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    700x |  10.359 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.104 ms | 0.01% |  81.086 ms | 0.01% |   1.695T |    185x |  81.078 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    302x |   1.337 ms | 0.22% |   1.318 ms | 0.19% |   1.629T |    391x |   1.313 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    456x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    456x |  10.359 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    186x |  81.034 ms | 0.16% |  81.015 ms | 0.16% |   1.696T |    186x |  80.748 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    630x |   1.334 ms | 0.25% |   1.315 ms | 0.22% |   1.633T |    630x |   1.308 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    316x |  10.380 ms | 0.04% |  10.362 ms | 0.01% |   1.658T |    316x |  10.315 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  81.032 ms | 0.15% |  81.014 ms | 0.15% |   1.696T |    186x |  80.743 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    438x |   1.333 ms | 0.26% |   1.314 ms | 0.19% |   1.635T |    438x |   1.307 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |     10x |   1.339 ms | 0.10% |   1.319 ms | 0.00% |   1.628T |    397x |   1.308 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    346x |   1.378 ms | 0.17% |   1.353 ms | 0.10% |   1.587T |    394x |   1.331 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    308x |  10.466 ms | 0.03% |  10.442 ms | 0.03% |   1.645T |    308x |  10.427 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.308 ms | 0.01% |  81.284 ms | 0.01% |   1.691T |    185x |  81.245 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    332x |   1.379 ms | 0.16% |   1.354 ms | 0.11% |   1.587T |    393x |   1.331 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    416x |  10.475 ms | 0.04% |  10.451 ms | 0.03% |   1.644T |    416x |  10.429 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    185x |  81.307 ms | 0.01% |  81.282 ms | 0.01% |   1.691T |    185x |  81.251 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    322x |   1.378 ms | 0.16% |   1.354 ms | 0.10% |   1.587T |    394x |   1.331 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    358x |  10.474 ms | 0.03% |  10.450 ms | 0.03% |   1.644T |    358x |  10.427 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.314 ms | 0.01% |  81.290 ms | 0.01% |   1.691T |    185x |  81.243 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    300x |   1.379 ms | 0.17% |   1.354 ms | 0.12% |   1.586T |    394x |   1.331 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |             - |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    546x |   1.379 ms | 0.17% |   1.354 ms | 0.10% |   1.587T |    546x |   1.331 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    436x | 414.751 us | 0.59% | 373.946 us | 0.24% |   5.743T |   1427x | 360.359 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    350x |   1.576 ms | 0.25% |   1.534 ms | 0.13% |  11.199T |    350x |   1.531 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    356x |   7.824 ms | 0.10% |   7.782 ms | 0.09% |  17.661T |    356x |   7.786 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    314x | 415.862 us | 0.72% | 374.637 us | 0.24% |   5.732T |   1435x | 360.070 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    322x |   1.584 ms | 0.25% |   1.541 ms | 0.13% |  11.146T |    342x |   1.531 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    582x |   7.843 ms | 0.16% |   7.801 ms | 0.15% |  17.619T |    582x |   7.812 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    352x | 415.894 us | 0.75% | 374.647 us | 0.20% |   5.732T |   1438x | 360.105 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    310x |   1.584 ms | 0.23% |   1.542 ms | 0.13% |  11.140T |    340x |   1.532 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    384x |   7.860 ms | 0.14% |   7.819 ms | 0.14% |  17.578T |    384x |   7.822 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    500x | 416.487 us | 0.70% | 374.930 us | 0.26% |   5.728T |   1434x | 360.532 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed72 |             - |          no |         no | 9137236582406117397 |     8.01e-17 |    2.07e+11 |   2147483648 |    306x | 416.129 us | 0.73% | 374.568 us | 0.25% |   5.733T |   1394x | 360.432 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    308x | 381.583 us | 0.75% | 347.208 us | 0.20% |   6.185T |   1568x | 325.944 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    388x |   1.487 ms | 0.22% |   1.452 ms | 0.13% |  11.832T |    388x |   1.447 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    336x |   7.377 ms | 0.34% |   7.340 ms | 0.13% |  18.725T |    336x |   7.345 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    332x | 382.646 us | 0.69% | 347.340 us | 0.21% |   6.183T |   1567x | 326.119 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    548x |   1.494 ms | 0.26% |   1.458 ms | 0.21% |  11.783T |    548x |   1.451 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    352x |   7.394 ms | 0.14% |   7.359 ms | 0.13% |  18.678T |    352x |   7.361 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    390x | 381.328 us | 0.56% | 347.405 us | 0.21% |   6.181T |   1565x | 326.132 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    398x |   1.496 ms | 0.23% |   1.461 ms | 0.18% |  11.761T |    398x |   1.453 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    404x |   7.415 ms | 0.13% |   7.380 ms | 0.13% |  18.623T |    404x |   7.383 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    314x | 382.758 us | 0.71% | 347.797 us | 0.29% |   6.175T |   1558x | 328.081 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |             - |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    382x | 381.769 us | 0.55% | 347.375 us | 0.21% |   6.182T |   1572x | 327.512 us |
| 1024 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    794x | 271.322 us | 1.13% | 260.994 us | 1.23% |   8.228T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    882x |   1.025 ms | 1.16% |   1.014 ms | 1.17% |  16.936T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1056x |   6.040 ms | 1.27% |   6.029 ms | 1.27% |  22.796T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    674x | 271.392 us | 1.16% | 260.824 us | 1.27% |   8.233T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1090x |   1.032 ms | 1.27% |   1.021 ms | 1.29% |  16.821T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1546x |   6.086 ms | 1.11% |   6.075 ms | 1.11% |  22.623T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    530x | 271.075 us | 1.02% | 260.099 us | 1.13% |   8.256T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1058x |   1.034 ms | 1.19% |   1.023 ms | 1.21% |  16.797T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1106x |   6.083 ms | 1.28% |   6.072 ms | 1.28% |  22.635T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    472x |  31.754 ms | 0.30% |  31.744 ms | 0.30% |  67.651G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |             - |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    454x |  33.057 ms | 0.26% |  33.047 ms | 0.26% |  64.983G |         |            |
| 1024 |   Uniform |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    484x |   1.666 ms | 0.44% |   1.644 ms | 0.44% |   1.306T |    484x |   1.640 ms |
| 2048 |   Uniform |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    320x |  11.869 ms | 0.81% |  11.847 ms | 0.82% |   1.450T |    320x |  11.848 ms |
| 4096 |   Uniform |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    162x |  92.838 ms | 0.25% |  92.815 ms | 0.25% |   1.481T |    162x |  92.945 ms |
| 1024 | WideRange |                   uFP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    558x |   1.669 ms | 0.43% |   1.648 ms | 0.42% |   1.303T |    558x |   1.642 ms |
| 2048 | WideRange |                   uFP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    314x |  11.884 ms | 0.78% |  11.862 ms | 0.78% |   1.448T |    314x |  11.858 ms |
| 4096 | WideRange |                   uFP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    162x |  93.034 ms | 0.25% |  93.011 ms | 0.25% |   1.478T |    162x |  93.094 ms |
| 1024 | DiagScale |                   uFP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    504x |   1.669 ms | 0.51% |   1.648 ms | 0.51% |   1.303T |    504x |   1.643 ms |
| 2048 | DiagScale |                   uFP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    316x |  11.886 ms | 0.77% |  11.864 ms | 0.77% |   1.448T |    316x |  11.862 ms |
| 4096 | DiagScale |                   uFP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    162x |  93.061 ms | 0.26% |  93.039 ms | 0.26% |   1.477T |    162x |  93.093 ms |
| 1024 | Demmel_2b |                   uFP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    334x |   8.094 ms | 0.13% |   8.072 ms | 0.13% | 266.044G |    334x |   8.058 ms |
| 1024 | Demmel_2c |                   uFP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    348x |   8.920 ms | 0.13% |   8.898 ms | 0.13% | 241.347G |    348x |   8.883 ms |
| 1024 |   Uniform |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    302x |   1.302 ms | 0.12% |   1.286 ms | 0.08% |   1.670T |    408x |   1.284 ms |
| 2048 |   Uniform |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    340x |   9.152 ms | 0.02% |   9.136 ms | 0.02% |   1.881T |    340x |   9.134 ms |
| 4096 |   Uniform |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    212x |  70.826 ms | 0.01% |  70.809 ms | 0.01% |   1.941T |    212x |  70.813 ms |
| 1024 | WideRange |             Native_FP64 |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    322x |   1.302 ms | 0.20% |   1.285 ms | 0.19% |   1.671T |    408x |   1.285 ms |
| 2048 | WideRange |             Native_FP64 |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    384x |   9.152 ms | 0.08% |   9.136 ms | 0.08% |   1.881T |    384x |   9.135 ms |
| 4096 | WideRange |             Native_FP64 |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    212x |  70.834 ms | 0.04% |  70.817 ms | 0.04% |   1.941T |    212x |  70.818 ms |
| 1024 | DiagScale |             Native_FP64 |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    326x |   1.296 ms | 0.13% |   1.280 ms | 0.09% |   1.678T |    410x |   1.278 ms |
| 2048 | DiagScale |             Native_FP64 |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    328x |   9.107 ms | 0.02% |   9.090 ms | 0.02% |   1.890T |    328x |   9.089 ms |
| 4096 | DiagScale |             Native_FP64 |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    213x |  70.468 ms | 0.01% |  70.451 ms | 0.01% |   1.951T |    213x |  70.445 ms |
| 1024 | Demmel_2b |             Native_FP64 |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    436x |   1.296 ms | 0.13% |   1.279 ms | 0.09% |   1.678T |    436x |   1.278 ms |
| 1024 | Demmel_2c |             Native_FP64 |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    334x |   1.296 ms | 0.11% |   1.280 ms | 0.09% |   1.678T |    410x |   1.278 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    352x | 203.289 us | 1.02% | 174.002 us | 0.31% |  12.342T |   3226x | 155.392 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    368x | 775.732 us | 0.35% | 746.098 us | 0.26% |  23.026T |    702x | 737.808 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    438x |   4.454 ms | 1.03% |   4.425 ms | 1.04% |  31.063T |    438x |   4.477 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    384x | 201.749 us | 0.91% | 172.686 us | 0.45% |  12.436T |   9690x | 152.602 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    466x | 745.932 us | 0.33% | 716.503 us | 0.25% |  23.977T |    732x | 708.355 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    364x |   4.010 ms | 0.12% |   3.981 ms | 0.12% |  34.524T |    364x |   3.980 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    306x | 202.578 us | 0.57% | 174.415 us | 0.40% |  12.312T |   3233x | 154.803 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    370x | 770.134 us | 0.34% | 740.574 us | 0.22% |  23.198T |    707x | 731.749 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    418x |   4.293 ms | 0.57% |   4.264 ms | 0.57% |  32.233T |    418x |   4.306 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    386x | 203.316 us | 0.79% | 174.594 us | 0.43% |  12.300T |   3234x | 154.946 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |             - |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    346x | 202.927 us | 1.00% | 174.504 us | 0.43% |  12.306T |   9594x | 155.231 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    348x | 462.497 us | 0.86% | 409.107 us | 0.32% |   5.249T |   1334x | 386.585 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    366x |   1.545 ms | 0.32% |   1.492 ms | 0.18% |  11.517T |    366x |   1.478 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    358x |   7.409 ms | 0.12% |   7.356 ms | 0.11% |  18.685T |    358x |   7.357 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             8095941 |     6.22e-16 |    9.63e-01 |   2147483648 |    304x |   1.468 ms | 0.27% |   1.415 ms | 0.15% |   1.518T |    375x |   1.393 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             5359117 |     1.34e-15 |    2.51e+00 |  17179869184 |    448x |  10.338 ms | 0.04% |  10.283 ms | 0.01% |   1.671T |    448x |  10.241 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |          2570304580 |     2.08e-15 |    2.67e+00 | 137438953472 |    185x |  81.230 ms | 0.01% |  81.175 ms | 0.01% |   1.693T |    185x |  81.115 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |           201202399 |     6.22e-16 |    9.21e-01 |   2147483648 |    356x |   1.468 ms | 0.24% |   1.415 ms | 0.10% |   1.517T |    374x |   1.393 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            60174102 |     1.34e-15 |    2.34e+00 |  17179869184 |    340x |  10.338 ms | 0.07% |  10.284 ms | 0.05% |   1.671T |    340x |  10.242 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |            95100722 |     2.08e-15 |    2.61e+00 | 137438953472 |    185x |  81.245 ms | 0.01% |  81.190 ms | 0.01% |   1.693T |    185x |  81.126 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    376x |   1.464 ms | 0.90% |   1.410 ms | 0.10% |   1.523T |    376x |   1.388 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    434x |   1.463 ms | 0.27% |   1.410 ms | 0.10% |   1.523T |    434x |   1.388 ms |
| 1024 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    528x | 900.502 us | 1.04% | 875.629 us | 1.05% |   2.453T |    579x | 896.133 us |
| 2048 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    378x |   6.655 ms | 1.58% |   6.630 ms | 1.58% |   2.591T |    378x |   6.686 ms |
| 4096 |   Uniform |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    282x |  53.262 ms | 0.82% |  53.236 ms | 0.82% |   2.582T |    280x |  53.593 ms |
| 1024 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    498x | 915.254 us | 1.17% | 890.492 us | 1.22% |   2.412T |    567x | 911.386 us |
| 2048 | WideRange |       DualPipe_BitExact |             - |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    378x |   6.772 ms | 1.68% |   6.747 ms | 1.69% |   2.546T |    378x |   6.785 ms |
| 4096 | WideRange |       DualPipe_BitExact |             - |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    278x |  53.937 ms | 0.79% |  53.912 ms | 0.79% |   2.549T |    278x |  54.134 ms |
| 1024 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    540x | 919.173 us | 1.37% | 894.274 us | 1.40% |   2.401T |    561x | 916.084 us |
| 2048 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    344x |   6.805 ms | 1.75% |   6.780 ms | 1.76% |   2.534T |    344x |   6.815 ms |
| 4096 | DiagScale |       DualPipe_BitExact |             - |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    277x |  54.196 ms | 0.81% |  54.171 ms | 0.81% |   2.537T |    277x |  54.318 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |             - |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    326x |   3.956 ms | 0.32% |   3.931 ms | 0.31% | 546.291G |    326x |   3.915 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |             - |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    388x |   4.340 ms | 0.25% |   4.315 ms | 0.25% | 497.643G |    388x |   4.300 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    326x | 278.414 us | 0.87% | 243.383 us | 0.35% |   8.823T |   2270x | 221.685 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    448x |   1.036 ms | 0.32% |   1.000 ms | 0.18% |  17.177T |    523x | 992.836 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    428x |   5.657 ms | 0.52% |   5.622 ms | 0.53% |  24.449T |    428x |   5.664 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    326x | 277.988 us | 0.95% | 243.437 us | 0.33% |   8.822T |   2264x | 221.658 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    358x |   1.038 ms | 0.29% |   1.002 ms | 0.17% |  17.145T |    522x | 994.847 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    460x |   5.621 ms | 0.40% |   5.586 ms | 0.40% |  24.606T |    460x |   5.633 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    314x | 278.355 us | 0.89% | 243.645 us | 0.34% |   8.814T |   2276x | 221.821 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    376x |   1.041 ms | 0.30% |   1.004 ms | 0.19% |  17.106T |    522x | 995.765 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    466x |   5.667 ms | 0.50% |   5.631 ms | 0.50% |  24.406T |    466x |   5.675 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    318x | 279.302 us | 0.86% | 243.715 us | 0.33% |   8.811T |   6711x | 221.940 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |             - |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    332x | 278.831 us | 0.73% | 243.931 us | 0.35% |   8.804T |   2262x | 222.112 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    332x | 312.252 us | 1.26% | 270.608 us | 0.37% |   7.936T |   1991x | 256.479 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    334x |   1.132 ms | 0.27% |   1.090 ms | 0.15% |  15.762T |    484x |   1.077 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    348x |   6.090 ms | 0.15% |   6.048 ms | 0.15% |  22.723T |    348x |   6.090 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.15e-17 |    1.36e-01 |   2147483648 |    316x | 311.741 us | 0.93% | 270.792 us | 0.32% |   7.930T |   1976x | 256.615 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.31e-01 |  17179869184 |    362x |   1.132 ms | 0.25% |   1.090 ms | 0.16% |  15.762T |    483x |   1.077 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.55e-02 | 137438953472 |    326x |   6.091 ms | 0.16% |   6.048 ms | 0.16% |  22.723T |    326x |   6.087 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    348x | 311.333 us | 0.93% | 270.679 us | 0.36% |   7.934T |   1985x | 256.433 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    498x |   1.132 ms | 0.42% |   1.090 ms | 0.16% |  15.768T |    498x |   1.077 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    626x |   6.094 ms | 0.16% |   6.052 ms | 0.16% |  22.710T |    626x |   6.094 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    318x | 313.413 us | 0.92% | 271.657 us | 0.27% |   7.905T |   1975x | 257.276 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed64 |             - |          no |         no | 9218261963072126006 |     8.02e-17 |    6.01e+13 |   2147483648 |    410x | 312.705 us | 0.77% | 271.471 us | 0.26% |   7.911T |   1979x | 257.090 us |
| 1024 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    902x | 280.328 us | 1.53% | 268.591 us | 1.57% |   7.995T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1070x |   1.076 ms | 1.22% |   1.064 ms | 1.23% |  16.141T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1164x |   6.353 ms | 1.29% |   6.342 ms | 1.29% |  21.672T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    770x | 279.353 us | 1.28% | 267.603 us | 1.32% |   8.025T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    978x |   1.083 ms | 1.38% |   1.072 ms | 1.41% |  16.028T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1060x |   6.374 ms | 1.30% |   6.363 ms | 1.30% |  21.601T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    548x | 286.394 us | 0.89% | 274.977 us | 0.86% |   7.810T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1030x |   1.082 ms | 1.16% |   1.071 ms | 1.18% |  16.046T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1190x |   6.353 ms | 1.24% |   6.342 ms | 1.25% |  21.673T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    397x |  37.780 ms | 0.55% |  37.769 ms | 0.55% |  56.858G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |             0 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    382x |  39.253 ms | 0.52% |  39.242 ms | 0.52% |  54.724G |         |            |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    330x | 238.774 us | 1.08% | 203.263 us | 0.48% |  10.565T |   2683x | 189.799 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    354x | 878.317 us | 0.36% | 841.672 us | 0.23% |  20.412T |    625x | 831.614 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    376x |   4.977 ms | 0.86% |   4.940 ms | 0.87% |  27.822T |    376x |   4.994 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    418x | 238.564 us | 1.83% | 202.505 us | 0.49% |  10.605T |   2685x | 189.362 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    464x | 878.449 us | 1.39% | 841.594 us | 0.25% |  20.413T |    623x | 832.072 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    394x |   4.980 ms | 0.87% |   4.944 ms | 0.87% |  27.800T |    394x |   4.991 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    312x | 239.388 us | 1.04% | 203.154 us | 0.45% |  10.571T |   2664x | 189.892 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    362x | 877.847 us | 0.34% | 841.318 us | 0.22% |  20.420T |    624x | 831.680 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    386x |   4.971 ms | 0.83% |   4.935 ms | 0.83% |  27.852T |    386x |   4.990 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    356x | 238.407 us | 1.02% | 202.780 us | 0.50% |  10.590T |   2682x | 189.017 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |             - |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    320x | 238.706 us | 0.97% | 202.772 us | 0.51% |  10.591T |   2660x | 189.602 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |     10x | 497.925 us | 0.32% | 437.248 us | 0.00% |   4.911T |   1208x | 425.956 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    304x |   1.639 ms | 0.27% |   1.577 ms | 0.13% |  10.892T |    335x |   1.560 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    442x |   7.953 ms | 0.13% |   7.892 ms | 0.11% |  17.415T |    442x |   7.895 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    400x | 498.557 us | 0.91% | 437.299 us | 0.12% |   4.911T |   1213x | 426.114 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    328x |   1.639 ms | 0.29% |   1.577 ms | 0.13% |  10.891T |    336x |   1.560 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    364x |   7.951 ms | 0.11% |   7.890 ms | 0.11% |  17.420T |    364x |   7.892 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    326x | 498.708 us | 0.81% | 437.202 us | 0.20% |   4.912T |   1211x | 426.044 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    352x |   1.638 ms | 0.29% |   1.577 ms | 0.14% |  10.896T |    352x |   1.560 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    534x |   7.938 ms | 0.12% |   7.878 ms | 0.11% |  17.446T |    534x |   7.877 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    354x |   1.501 ms | 0.29% |   1.442 ms | 0.08% |   1.490T |    369x |   1.418 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |             - |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    344x |   1.501 ms | 0.34% |   1.441 ms | 0.18% |   1.490T |    369x |   1.418 ms |

## bench_dgemm_sweep

### [0] NVIDIA GeForce RTX 5090

|     Case      |         Method          | FallbackCells |    FLOPs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------|-------------------------|---------------|-------------|---------|------------|-------|------------|-------|----------|---------|------------|
|  Outlier_0.1% |       DualPipe_BitExact |             - | 17179869184 |    370x |   6.801 ms | 1.76% |   6.777 ms | 1.77% |   2.535T |    370x |   6.820 ms |
|    Outlier_1% |       DualPipe_BitExact |             - | 17179869184 |    400x |   6.863 ms | 1.77% |   6.839 ms | 1.78% |   2.512T |    400x |   6.885 ms |
|    Outlier_5% |       DualPipe_BitExact |             - | 17179869184 |    332x |   7.138 ms | 1.89% |   7.114 ms | 1.90% |   2.415T |    332x |   7.157 ms |
|       Bands_2 |       DualPipe_BitExact |             - | 17179869184 |    328x |   8.025 ms | 0.67% |   8.001 ms | 0.68% |   2.147T |    328x |   7.998 ms |
|       Bands_4 |       DualPipe_BitExact |             - | 17179869184 |    322x |  10.080 ms | 0.79% |  10.054 ms | 0.79% |   1.709T |    322x |  10.058 ms |
|       Bands_8 |       DualPipe_BitExact |             - | 17179869184 |    326x |  12.344 ms | 0.67% |  12.320 ms | 0.67% |   1.395T |    326x |  12.322 ms |
| K8192_Uniform |       DualPipe_BitExact |             - | 68719476736 |    542x |  27.673 ms | 0.66% |  27.649 ms | 0.67% |   2.485T |    542x |  27.685 ms |
|  Outlier_0.1% |          Exact_TC_uFP64 |             0 | 17179869184 |    892x |   1.348 ms | 1.07% |   1.338 ms | 1.07% |  12.839T |         |            |
|    Outlier_1% |          Exact_TC_uFP64 |             0 | 17179869184 |   1556x |   3.794 ms | 0.75% |   3.785 ms | 0.76% |   4.539T |         |            |
|    Outlier_5% |          Exact_TC_uFP64 |             0 | 17179869184 |   1257x |  11.893 ms | 1.21% |  11.883 ms | 1.21% |   1.446T |         |            |
|       Bands_2 |          Exact_TC_uFP64 |             0 | 17179869184 |   1036x |   1.640 ms | 1.19% |   1.630 ms | 1.23% |  10.541T |         |            |
|       Bands_4 |          Exact_TC_uFP64 |             0 | 17179869184 |   1098x |   2.854 ms | 0.29% |   2.844 ms | 0.29% |   6.040T |         |            |
|       Bands_8 |          Exact_TC_uFP64 |             0 | 17179869184 |   1384x |   5.251 ms | 0.82% |   5.241 ms | 0.83% |   3.278T |         |            |
| K8192_Uniform |          Exact_TC_uFP64 |             0 | 68719476736 |   1222x |   3.953 ms | 0.68% |   3.943 ms | 0.67% |  17.430T |         |            |
|  Outlier_0.1% |                   uFP64 |             - | 17179869184 |    314x |  11.902 ms | 0.74% |  11.880 ms | 0.74% |   1.446T |    314x |  11.875 ms |
|    Outlier_1% |                   uFP64 |             - | 17179869184 |    344x |  11.924 ms | 0.70% |  11.902 ms | 0.70% |   1.443T |    344x |  11.895 ms |
|    Outlier_5% |                   uFP64 |             - | 17179869184 |    322x |  12.051 ms | 0.71% |  12.028 ms | 0.71% |   1.428T |    322x |  12.025 ms |
|       Bands_2 |                   uFP64 |             - | 17179869184 |    420x |  18.288 ms | 0.35% |  18.265 ms | 0.35% | 940.570G |    420x |  18.254 ms |
|       Bands_4 |                   uFP64 |             - | 17179869184 |    376x |  39.860 ms | 0.18% |  39.838 ms | 0.19% | 431.247G |    376x |  39.827 ms |
|       Bands_8 |                   uFP64 |             - | 17179869184 |    298x |  50.338 ms | 0.13% |  50.316 ms | 0.13% | 341.442G |    298x |  50.303 ms |
| K8192_Uniform |                   uFP64 |             - | 68719476736 |    312x |  48.045 ms | 0.24% |  48.022 ms | 0.24% |   1.431T |    312x |  48.009 ms |
|  Outlier_0.1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    370x |  10.433 ms | 0.02% |  10.416 ms | 0.01% |   1.649T |    370x |  10.407 ms |
|    Outlier_1% |      cuBLAS_Native_FP64 |             - | 17179869184 |    352x |  10.379 ms | 0.01% |  10.362 ms | 0.01% |   1.658T |    352x |  10.358 ms |
|    Outlier_5% |      cuBLAS_Native_FP64 |             - | 17179869184 |    310x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    310x |  10.359 ms |
|       Bands_2 |      cuBLAS_Native_FP64 |             - | 17179869184 |    310x |  10.381 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    310x |  10.359 ms |
|       Bands_4 |      cuBLAS_Native_FP64 |             - | 17179869184 |    320x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    320x |  10.359 ms |
|       Bands_8 |      cuBLAS_Native_FP64 |             - | 17179869184 |    326x |  10.380 ms | 0.02% |  10.363 ms | 0.01% |   1.658T |    326x |  10.359 ms |
| K8192_Uniform |      cuBLAS_Native_FP64 |             - | 68719476736 |    338x |  41.409 ms | 0.01% |  41.392 ms | 0.01% |   1.660T |    338x |  41.388 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    374x |   1.029 ms | 0.29% | 993.382 us | 0.19% |  17.294T |    528x | 986.783 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    506x |   1.031 ms | 0.30% | 995.160 us | 0.21% |  17.263T |    525x | 987.403 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    364x |   1.032 ms | 0.27% | 995.908 us | 0.19% |  17.250T |    527x | 987.653 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    436x |   1.035 ms | 0.30% | 998.908 us | 0.22% |  17.199T |    524x | 990.415 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    416x |   1.036 ms | 0.32% | 999.860 us | 0.22% |  17.182T |    523x | 991.398 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed64 |             - | 17179869184 |    452x |   1.024 ms | 0.31% | 988.355 us | 0.21% |  17.382T |    530x | 980.387 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed64 |             - | 68719476736 |    400x |   3.751 ms | 0.18% |   3.715 ms | 0.17% |  18.497T |    400x |   3.706 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    356x | 776.809 us | 0.32% | 746.884 us | 0.24% |  23.002T |    700x | 738.570 us |
|    Outlier_1% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    330x | 776.396 us | 0.34% | 746.552 us | 0.25% |  23.012T |    698x | 738.972 us |
|    Outlier_5% | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    374x | 776.430 us | 0.32% | 746.854 us | 0.24% |  23.003T |    696x | 738.691 us |
|       Bands_2 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    390x | 777.076 us | 0.35% | 747.344 us | 0.26% |  22.988T |    701x | 739.613 us |
|       Bands_4 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    476x | 779.096 us | 4.89% | 747.736 us | 0.24% |  22.976T |    695x | 739.160 us |
|       Bands_8 | cuBLAS_FP64_Emu_Fixed55 |             - | 17179869184 |    404x | 764.064 us | 0.31% | 734.248 us | 0.22% |  23.398T |    709x | 725.476 us |
| K8192_Uniform | cuBLAS_FP64_Emu_Fixed55 |             - | 68719476736 |    364x |   2.807 ms | 0.21% |   2.777 ms | 0.20% |  24.742T |    364x |   2.767 ms |
|  Outlier_0.1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    318x |   1.546 ms | 0.29% |   1.492 ms | 0.17% |  11.513T |    353x |   1.479 ms |
|    Outlier_1% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    388x |   1.546 ms | 0.28% |   1.492 ms | 0.18% |  11.514T |    388x |   1.479 ms |
|    Outlier_5% | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    360x |   1.546 ms | 0.29% |   1.492 ms | 0.17% |  11.514T |    360x |   1.478 ms |
|       Bands_2 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    330x |   1.548 ms | 0.33% |   1.494 ms | 0.20% |  11.502T |    353x |   1.480 ms |
|       Bands_4 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    352x |   1.174 ms | 0.42% |   1.119 ms | 0.22% |  15.348T |    473x |   1.106 ms |
|       Bands_8 | cuBLAS_FP64_Emu_Dynamic |             - | 17179869184 |    362x |   1.155 ms | 0.34% |   1.101 ms | 0.19% |  15.610T |    479x |   1.088 ms |
| K8192_Uniform | cuBLAS_FP64_Emu_Dynamic |             - | 68719476736 |    336x |   5.484 ms | 0.14% |   5.430 ms | 0.13% |  12.655T |    336x |   5.416 ms |
