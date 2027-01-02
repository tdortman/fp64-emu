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
Run:  [1/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 2.169631ms GPU, 2.193543ms CPU, 0.67s total GPU, 0.69s total wall, 310x 
Pass: Batch: 2.165037ms GPU, 0.67s total GPU, 0.67s total wall, 310x
Run:  [2/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.642961ms GPU, 0.666965ms CPU, 0.39s total GPU, 0.41s total wall, 602x 
Pass: Batch: 0.644769ms GPU, 0.53s total GPU, 0.53s total wall, 819x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.363244ms GPU, 0.387110ms CPU, 0.12s total GPU, 0.14s total wall, 334x 
Pass: Batch: 0.357635ms GPU, 1.48s total GPU, 1.48s total wall, 4131x
Run:  [4/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.391475ms GPU, 1.415600ms CPU, 1.31s total GPU, 1.35s total wall, 938x 
Pass: Batch: 1.386713ms GPU, 1.30s total GPU, 1.30s total wall, 938x
Run:  [5/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 1.209421ms GPU, 1.233547ms CPU, 0.65s total GPU, 0.67s total wall, 534x 
Pass: Batch: 1.202109ms GPU, 0.64s total GPU, 0.64s total wall, 534x
Run:  [6/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.904266ms GPU, 0.928330ms CPU, 0.28s total GPU, 0.29s total wall, 306x 
Pass: Batch: 0.901625ms GPU, 0.52s total GPU, 0.52s total wall, 578x
Run:  [7/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.553107ms GPU, 1.577355ms CPU, 0.60s total GPU, 0.61s total wall, 384x 
Pass: Batch: 1.550445ms GPU, 0.60s total GPU, 0.60s total wall, 384x
Run:  [8/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.567708ms GPU, 1.591954ms CPU, 0.49s total GPU, 0.50s total wall, 312x 
Pass: Batch: 1.564979ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [9/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 3.401984ms GPU, 3.426075ms CPU, 1.08s total GPU, 1.09s total wall, 316x 
Pass: Batch: 3.399923ms GPU, 1.07s total GPU, 1.07s total wall, 316x
Run:  [10/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 4.114532ms GPU, 4.138894ms CPU, 1.56s total GPU, 1.58s total wall, 380x 
Pass: Batch: 4.112319ms GPU, 1.56s total GPU, 1.56s total wall, 380x
Run:  [11/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.798709ms GPU, 0.822639ms CPU, 0.23s total GPU, 0.25s total wall, 292x 
Pass: Batch: 0.795998ms GPU, 0.52s total GPU, 0.52s total wall, 656x
Run:  [12/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.121906ms GPU, 0.145973ms CPU, 0.09s total GPU, 0.12s total wall, 700x 
Pass: Batch: 0.119078ms GPU, 1.49s total GPU, 1.49s total wall, 12534x
Run:  [13/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 2.362391ms GPU, 2.386609ms CPU, 1.16s total GPU, 1.18s total wall, 492x 
Pass: Batch: 2.359309ms GPU, 1.16s total GPU, 1.16s total wall, 492x
Run:  [14/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.953821ms GPU, 3.979270ms CPU, 1.88s total GPU, 1.90s total wall, 476x 
Pass: Batch: 3.950921ms GPU, 1.88s total GPU, 1.88s total wall, 476x
Run:  [15/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.879990ms GPU, 1.904164ms CPU, 0.41s total GPU, 0.42s total wall, 220x 
Pass: Batch: 1.877234ms GPU, 0.52s total GPU, 0.52s total wall, 279x
Run:  [16/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.612457ms GPU, 2.636678ms CPU, 0.57s total GPU, 0.58s total wall, 220x 
Pass: Batch: 2.609343ms GPU, 0.57s total GPU, 0.57s total wall, 220x
Run:  [17/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 2.167228ms GPU, 2.191387ms CPU, 0.75s total GPU, 0.77s total wall, 346x 
Pass: Batch: 2.165008ms GPU, 0.75s total GPU, 0.75s total wall, 346x
Run:  [18/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.257040ms GPU, 0.280684ms CPU, 0.10s total GPU, 0.11s total wall, 376x 
Pass: Batch: 0.254293ms GPU, 0.51s total GPU, 0.51s total wall, 2015x
Run:  [19/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.253777ms GPU, 0.277588ms CPU, 0.08s total GPU, 0.09s total wall, 316x 
Pass: Batch: 0.254923ms GPU, 0.52s total GPU, 0.52s total wall, 2055x
Run:  [20/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.611507ms GPU, 1.635861ms CPU, 0.83s total GPU, 0.85s total wall, 514x 
Pass: Batch: 1.613027ms GPU, 0.83s total GPU, 0.83s total wall, 514x
Run:  [21/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.814205ms GPU, 0.838177ms CPU, 0.31s total GPU, 0.32s total wall, 376x 
Pass: Batch: 0.807701ms GPU, 0.53s total GPU, 0.53s total wall, 650x
Run:  [22/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.436661ms GPU, 0.460697ms CPU, 0.17s total GPU, 0.19s total wall, 398x 
Pass: Batch: 0.435932ms GPU, 0.52s total GPU, 0.52s total wall, 1195x
Run:  [23/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.676027ms GPU, 0.699969ms CPU, 0.50s total GPU, 0.54s total wall, 746x 
Pass: Batch: 0.670205ms GPU, 0.52s total GPU, 0.52s total wall, 777x
Run:  [24/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.563269ms GPU, 0.587404ms CPU, 0.18s total GPU, 0.20s total wall, 326x 
Pass: Batch: 0.560622ms GPU, 0.52s total GPU, 0.52s total wall, 927x
Run:  [25/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.333099ms GPU, 1.357184ms CPU, 0.43s total GPU, 0.45s total wall, 324x 
Pass: Batch: 1.330416ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.359166ms GPU, 1.383201ms CPU, 0.46s total GPU, 0.47s total wall, 338x 
Pass: Batch: 1.356406ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [27/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.898914ms GPU, 2.923130ms CPU, 1.28s total GPU, 1.30s total wall, 440x 
Pass: Batch: 2.896384ms GPU, 1.27s total GPU, 1.27s total wall, 440x
Run:  [28/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 3.453893ms GPU, 3.478194ms CPU, 1.20s total GPU, 1.21s total wall, 346x 
Pass: Batch: 3.452496ms GPU, 1.19s total GPU, 1.19s total wall, 346x
Run:  [29/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.686348ms GPU, 0.710180ms CPU, 0.27s total GPU, 0.29s total wall, 398x 
Pass: Batch: 0.683861ms GPU, 0.52s total GPU, 0.52s total wall, 761x
Run:  [30/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.477145ms GPU, 0.501010ms CPU, 0.19s total GPU, 0.20s total wall, 390x 
Pass: Batch: 0.474174ms GPU, 0.52s total GPU, 0.52s total wall, 1093x
Run:  [31/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.597396ms GPU, 0.621334ms CPU, 0.20s total GPU, 0.21s total wall, 332x 
Pass: Batch: 0.594835ms GPU, 0.52s total GPU, 0.52s total wall, 874x
Run:  [32/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.245534ms GPU, 1.269677ms CPU, 0.19s total GPU, 0.20s total wall, 152x 
Pass: Batch: 1.242858ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [33/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.122663ms GPU, 3.146711ms CPU, 1.43s total GPU, 1.45s total wall, 458x 
Pass: Batch: 3.120065ms GPU, 1.43s total GPU, 1.43s total wall, 458x
Run:  [34/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.683008ms GPU, 0.706993ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.680046ms GPU, 0.52s total GPU, 0.52s total wall, 764x
Run:  [35/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.378279ms GPU, 1.402327ms CPU, 0.45s total GPU, 0.47s total wall, 330x 
Pass: Batch: 1.375593ms GPU, 0.52s total GPU, 0.52s total wall, 380x
Run:  [36/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 2.167843ms GPU, 2.191964ms CPU, 0.64s total GPU, 0.65s total wall, 296x 
Pass: Batch: 2.165075ms GPU, 0.64s total GPU, 0.64s total wall, 296x
Run:  [37/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.574900ms GPU, 0.598730ms CPU, 0.23s total GPU, 0.25s total wall, 406x 
Pass: Batch: 0.580964ms GPU, 0.52s total GPU, 0.52s total wall, 898x
Run:  [38/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.536448ms GPU, 0.560311ms CPU, 0.17s total GPU, 0.18s total wall, 312x 
Pass: Batch: 0.539406ms GPU, 0.53s total GPU, 0.53s total wall, 975x
Run:  [39/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.338712ms GPU, 0.362546ms CPU, 0.05s total GPU, 0.06s total wall, 150x 
Pass: Batch: 0.338278ms GPU, 0.52s total GPU, 0.52s total wall, 1534x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.499712ms GPU, 0.523531ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.499300ms GPU, 0.52s total GPU, 0.52s total wall, 1046x
Run:  [41/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.453843ms GPU, 0.477742ms CPU, 0.15s total GPU, 0.16s total wall, 330x 
Pass: Batch: 0.451858ms GPU, 0.52s total GPU, 0.52s total wall, 1152x
Run:  [42/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 2.391637ms GPU, 2.416060ms CPU, 0.75s total GPU, 0.77s total wall, 314x 
Pass: Batch: 2.388982ms GPU, 0.75s total GPU, 0.75s total wall, 314x
Run:  [43/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.873997ms GPU, 1.898088ms CPU, 0.90s total GPU, 0.92s total wall, 480x 
Pass: Batch: 1.862995ms GPU, 0.89s total GPU, 0.89s total wall, 480x
Run:  [44/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 1.424848ms GPU, 1.449222ms CPU, 0.48s total GPU, 0.50s total wall, 338x 
Pass: Batch: 1.422222ms GPU, 0.52s total GPU, 0.52s total wall, 368x
Run:  [45/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 2.571728ms GPU, 2.595818ms CPU, 0.99s total GPU, 1.01s total wall, 386x 
Pass: Batch: 2.569516ms GPU, 0.99s total GPU, 0.99s total wall, 386x
Run:  [46/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 2.588822ms GPU, 2.612853ms CPU, 1.36s total GPU, 1.38s total wall, 524x 
Pass: Batch: 2.586278ms GPU, 1.36s total GPU, 1.36s total wall, 524x
Run:  [47/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 5.465998ms GPU, 5.490181ms CPU, 1.91s total GPU, 1.93s total wall, 350x 
Pass: Batch: 5.464166ms GPU, 1.91s total GPU, 1.91s total wall, 350x
Run:  [48/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 1.294548ms GPU, 1.318512ms CPU, 0.39s total GPU, 0.40s total wall, 300x 
Pass: Batch: 1.293246ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [49/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.475657ms GPU, 0.499533ms CPU, 0.15s total GPU, 0.17s total wall, 324x 
Pass: Batch: 0.469187ms GPU, 0.52s total GPU, 0.52s total wall, 1098x
Run:  [50/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.951622ms GPU, 0.976740ms CPU, 0.37s total GPU, 0.39s total wall, 386x 
Pass: Batch: 0.948820ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [51/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.233142ms GPU, 0.256857ms CPU, 0.09s total GPU, 0.10s total wall, 372x 
Pass: Batch: 0.230224ms GPU, 0.51s total GPU, 0.51s total wall, 2225x
Run:  [52/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.235699ms GPU, 0.259483ms CPU, 0.07s total GPU, 0.09s total wall, 304x 
Pass: Batch: 0.233002ms GPU, 0.51s total GPU, 0.51s total wall, 2196x
Run:  [53/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.129392ms GPU, 0.153197ms CPU, 0.04s total GPU, 0.05s total wall, 306x 
Pass: Batch: 0.126975ms GPU, 0.50s total GPU, 0.50s total wall, 3953x
Run:  [54/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.823185ms GPU, 0.847265ms CPU, 0.49s total GPU, 0.51s total wall, 590x 
Pass: Batch: 0.820662ms GPU, 0.52s total GPU, 0.52s total wall, 636x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 4.655095ms GPU, 4.679359ms CPU, 2.00s total GPU, 2.02s total wall, 430x 
Pass: Batch: 4.652508ms GPU, 2.00s total GPU, 2.00s total wall, 430x
Run:  [56/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 7.273737ms GPU, 7.298059ms CPU, 2.92s total GPU, 2.94s total wall, 402x 
Pass: Batch: 7.271223ms GPU, 2.92s total GPU, 2.92s total wall, 402x
Run:  [57/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 2.617472ms GPU, 2.641750ms CPU, 0.23s total GPU, 0.23s total wall, 88x 
Pass: Batch: 2.614646ms GPU, 0.52s total GPU, 0.52s total wall, 200x
Run:  [58/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 5.126114ms GPU, 5.150192ms CPU, 1.59s total GPU, 1.60s total wall, 310x 
Pass: Batch: 5.123799ms GPU, 1.59s total GPU, 1.59s total wall, 310x
Run:  [59/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 5.126258ms GPU, 5.150337ms CPU, 1.57s total GPU, 1.58s total wall, 306x 
Pass: Batch: 5.123895ms GPU, 1.57s total GPU, 1.57s total wall, 306x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 4.048474ms GPU, 4.072503ms CPU, 1.24s total GPU, 1.25s total wall, 306x 
Pass: Batch: 4.046259ms GPU, 1.24s total GPU, 1.24s total wall, 306x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 4.060569ms GPU, 4.084639ms CPU, 1.53s total GPU, 1.55s total wall, 378x 
Pass: Batch: 4.057898ms GPU, 1.53s total GPU, 1.53s total wall, 378x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 2.619904ms GPU, 2.643942ms CPU, 0.79s total GPU, 0.80s total wall, 300x 
Pass: Batch: 2.617208ms GPU, 0.79s total GPU, 0.79s total wall, 300x
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.145207ms GPU, 0.168841ms CPU, 0.04s total GPU, 0.05s total wall, 260x 
Pass: Batch: 0.147166ms GPU, 0.52s total GPU, 0.52s total wall, 3544x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.144404ms GPU, 0.168085ms CPU, 0.09s total GPU, 0.11s total wall, 600x 
Pass: Batch: 0.144411ms GPU, 0.52s total GPU, 0.52s total wall, 3569x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.353831ms GPU, 0.377884ms CPU, 0.16s total GPU, 0.18s total wall, 450x 
Pass: Batch: 0.346063ms GPU, 0.51s total GPU, 0.51s total wall, 1481x
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.332343ms GPU, 0.356094ms CPU, 0.14s total GPU, 0.16s total wall, 428x 
Pass: Batch: 0.329329ms GPU, 0.52s total GPU, 0.52s total wall, 1567x
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.692237ms GPU, 0.716184ms CPU, 0.21s total GPU, 0.22s total wall, 304x 
Pass: Batch: 0.689488ms GPU, 0.52s total GPU, 0.52s total wall, 755x
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.441118ms GPU, 0.464940ms CPU, 0.13s total GPU, 0.15s total wall, 304x 
Pass: Batch: 0.438091ms GPU, 0.52s total GPU, 0.52s total wall, 1184x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.445640ms GPU, 0.469488ms CPU, 0.15s total GPU, 0.16s total wall, 328x 
Pass: Batch: 0.442538ms GPU, 0.52s total GPU, 0.52s total wall, 1170x
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.358793ms GPU, 0.382796ms CPU, 0.15s total GPU, 0.17s total wall, 422x 
Pass: Batch: 0.356076ms GPU, 0.52s total GPU, 0.52s total wall, 1447x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.882460ms GPU, 0.906495ms CPU, 0.48s total GPU, 0.50s total wall, 544x 
Pass: Batch: 0.877765ms GPU, 0.52s total GPU, 0.52s total wall, 594x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.612730ms GPU, 0.636643ms CPU, 0.23s total GPU, 0.25s total wall, 382x 
Pass: Batch: 0.614747ms GPU, 0.52s total GPU, 0.52s total wall, 852x
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.475370ms GPU, 0.499157ms CPU, 0.17s total GPU, 0.18s total wall, 354x 
Pass: Batch: 0.469272ms GPU, 0.51s total GPU, 0.51s total wall, 1095x
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.875180ms GPU, 0.899015ms CPU, 0.30s total GPU, 0.32s total wall, 346x 
Pass: Batch: 0.883282ms GPU, 0.53s total GPU, 0.53s total wall, 598x
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.614615ms GPU, 0.638651ms CPU, 0.30s total GPU, 0.32s total wall, 480x 
Pass: Batch: 0.614563ms GPU, 0.52s total GPU, 0.52s total wall, 853x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.476107ms GPU, 0.500038ms CPU, 0.16s total GPU, 0.18s total wall, 346x 
Pass: Batch: 0.469307ms GPU, 0.52s total GPU, 0.52s total wall, 1098x
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.648622ms GPU, 1.672671ms CPU, 0.65s total GPU, 0.67s total wall, 396x 
Pass: Batch: 1.645961ms GPU, 0.65s total GPU, 0.65s total wall, 396x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 1.292624ms GPU, 1.316735ms CPU, 0.41s total GPU, 0.42s total wall, 314x 
Pass: Batch: 1.290275ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.002158ms GPU, 0.022672ms CPU, 0.00s total GPU, 0.01s total wall, 306x 
Pass: Batch: 0.000045ms GPU, 0.50s total GPU, 0.50s total wall, 11099280x
Skip: N/A
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 2.486914ms GPU, 2.511040ms CPU, 0.79s total GPU, 0.80s total wall, 316x 
Pass: Batch: 2.484273ms GPU, 0.79s total GPU, 0.79s total wall, 316x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.463643ms GPU, 0.487443ms CPU, 0.31s total GPU, 0.34s total wall, 674x 
Pass: Batch: 0.470013ms GPU, 0.53s total GPU, 0.53s total wall, 1117x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.691395ms GPU, 1.715528ms CPU, 0.53s total GPU, 0.55s total wall, 316x 
Pass: Batch: 1.693550ms GPU, 0.54s total GPU, 0.54s total wall, 316x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.658886ms GPU, 1.682894ms CPU, 0.82s total GPU, 0.84s total wall, 494x 
Pass: Batch: 1.651221ms GPU, 0.82s total GPU, 0.82s total wall, 494x
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 3.336716ms GPU, 3.360848ms CPU, 1.15s total GPU, 1.16s total wall, 344x 
Pass: Batch: 3.334403ms GPU, 1.15s total GPU, 1.15s total wall, 344x
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.547789ms GPU, 1.571817ms CPU, 0.49s total GPU, 0.50s total wall, 316x 
Pass: Batch: 1.561086ms GPU, 0.53s total GPU, 0.53s total wall, 339x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.463847ms GPU, 1.487947ms CPU, 0.23s total GPU, 0.24s total wall, 156x 
Pass: Batch: 1.449057ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.843027ms GPU, 2.867169ms CPU, 1.73s total GPU, 1.76s total wall, 610x 
Pass: Batch: 2.854610ms GPU, 1.74s total GPU, 1.74s total wall, 610x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.150687ms GPU, 8.174896ms CPU, 3.62s total GPU, 3.64s total wall, 444x 
Pass: Batch: 8.147648ms GPU, 3.62s total GPU, 3.62s total wall, 444x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691712ms GPU, 8.716613ms CPU, 0.09s total GPU, 0.09s total wall, 10x 
Pass: Batch: 8.689596ms GPU, 0.52s total GPU, 0.52s total wall, 60x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691783ms GPU, 8.716085ms CPU, 2.64s total GPU, 2.66s total wall, 304x 
Pass: Batch: 8.689549ms GPU, 2.64s total GPU, 2.64s total wall, 304x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.082342ms GPU, 14.106598ms CPU, 4.76s total GPU, 4.78s total wall, 338x 
Pass: Batch: 14.079924ms GPU, 4.76s total GPU, 4.76s total wall, 338x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.311552ms GPU, 4.335684ms CPU, 1.03s total GPU, 1.05s total wall, 240x 
Pass: Batch: 4.309325ms GPU, 1.03s total GPU, 1.03s total wall, 240x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.578589ms GPU, 4.602780ms CPU, 1.38s total GPU, 1.40s total wall, 302x 
Pass: Batch: 4.576232ms GPU, 1.38s total GPU, 1.38s total wall, 302x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.847910ms GPU, 4.872091ms CPU, 1.50s total GPU, 1.52s total wall, 310x 
Pass: Batch: 4.845522ms GPU, 1.50s total GPU, 1.50s total wall, 310x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.310990ms GPU, 5.335053ms CPU, 1.59s total GPU, 1.61s total wall, 300x 
Pass: Batch: 5.308743ms GPU, 1.59s total GPU, 1.59s total wall, 300x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.942153ms GPU, 4.966248ms CPU, 1.52s total GPU, 1.54s total wall, 308x 
Pass: Batch: 4.939902ms GPU, 1.52s total GPU, 1.52s total wall, 308x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.930910ms GPU, 4.955002ms CPU, 1.66s total GPU, 1.67s total wall, 336x 
Pass: Batch: 4.928737ms GPU, 1.66s total GPU, 1.66s total wall, 336x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.941484ms GPU, 6.965638ms CPU, 2.11s total GPU, 2.12s total wall, 304x 
Pass: Batch: 6.939335ms GPU, 2.11s total GPU, 2.11s total wall, 304x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.671011ms GPU, 6.695107ms CPU, 2.86s total GPU, 2.87s total wall, 428x 
Pass: Batch: 6.668884ms GPU, 2.85s total GPU, 2.85s total wall, 428x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.961876ms GPU, 4.985911ms CPU, 1.52s total GPU, 1.53s total wall, 306x 
Pass: Batch: 4.959644ms GPU, 1.52s total GPU, 1.52s total wall, 306x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.479126ms GPU, 4.503297ms CPU, 1.41s total GPU, 1.42s total wall, 314x 
Pass: Batch: 4.476944ms GPU, 1.41s total GPU, 1.41s total wall, 314x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.178649ms GPU, 7.202779ms CPU, 2.28s total GPU, 2.30s total wall, 318x 
Pass: Batch: 7.176372ms GPU, 2.28s total GPU, 2.28s total wall, 318x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.691458ms GPU, 6.715733ms CPU, 1.85s total GPU, 1.86s total wall, 276x 
Pass: Batch: 6.689172ms GPU, 1.85s total GPU, 1.85s total wall, 276x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.046447ms GPU, 10.070825ms CPU, 3.03s total GPU, 3.05s total wall, 302x 
Pass: Batch: 10.044203ms GPU, 3.03s total GPU, 3.03s total wall, 302x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.342374ms GPU, 11.366557ms CPU, 3.63s total GPU, 3.64s total wall, 320x 
Pass: Batch: 11.340150ms GPU, 3.63s total GPU, 3.63s total wall, 320x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.554332ms GPU, 11.578686ms CPU, 3.88s total GPU, 3.90s total wall, 336x 
Pass: Batch: 11.552088ms GPU, 3.88s total GPU, 3.88s total wall, 336x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654816ms GPU, 22.679381ms CPU, 6.98s total GPU, 6.99s total wall, 308x 
Pass: Batch: 22.652596ms GPU, 6.98s total GPU, 6.98s total wall, 308x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654648ms GPU, 22.679287ms CPU, 7.79s total GPU, 7.81s total wall, 344x 
Pass: Batch: 22.653122ms GPU, 7.79s total GPU, 7.79s total wall, 344x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.127744ms GPU, 4.152021ms CPU, 1.31s total GPU, 1.33s total wall, 318x 
Pass: Batch: 4.125503ms GPU, 1.31s total GPU, 1.31s total wall, 318x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.410528ms GPU, 4.434670ms CPU, 1.38s total GPU, 1.40s total wall, 314x 
Pass: Batch: 4.408326ms GPU, 1.38s total GPU, 1.38s total wall, 314x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.987899ms GPU, 4.011918ms CPU, 1.29s total GPU, 1.31s total wall, 324x 
Pass: Batch: 3.985740ms GPU, 1.29s total GPU, 1.29s total wall, 324x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.158945ms GPU, 3.182954ms CPU, 1.09s total GPU, 1.10s total wall, 344x 
Pass: Batch: 3.156721ms GPU, 1.09s total GPU, 1.09s total wall, 344x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.857603ms GPU, 5.881822ms CPU, 1.93s total GPU, 1.95s total wall, 330x 
Pass: Batch: 5.855359ms GPU, 1.93s total GPU, 1.93s total wall, 330x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.194446ms GPU, 7.218594ms CPU, 2.36s total GPU, 2.37s total wall, 328x 
Pass: Batch: 7.192195ms GPU, 2.36s total GPU, 2.36s total wall, 328x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.884516ms GPU, 5.908611ms CPU, 2.18s total GPU, 2.19s total wall, 370x 
Pass: Batch: 5.882227ms GPU, 2.18s total GPU, 2.18s total wall, 370x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.222654ms GPU, 7.246820ms CPU, 2.38s total GPU, 2.40s total wall, 330x 
Pass: Batch: 7.220419ms GPU, 2.38s total GPU, 2.38s total wall, 330x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.297685ms GPU, 9.321960ms CPU, 2.96s total GPU, 2.97s total wall, 318x 
Pass: Batch: 9.295389ms GPU, 2.96s total GPU, 2.96s total wall, 318x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.755150ms GPU, 8.779309ms CPU, 2.66s total GPU, 2.68s total wall, 304x 
Pass: Batch: 8.752909ms GPU, 2.66s total GPU, 2.66s total wall, 304x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.656462ms GPU, 2.680433ms CPU, 1.15s total GPU, 1.17s total wall, 432x 
Pass: Batch: 2.654196ms GPU, 1.15s total GPU, 1.15s total wall, 432x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.830870ms GPU, 5.854894ms CPU, 2.59s total GPU, 2.61s total wall, 444x 
Pass: Batch: 5.828656ms GPU, 2.59s total GPU, 2.59s total wall, 444x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.025881ms GPU, 10.050143ms CPU, 3.39s total GPU, 3.40s total wall, 338x 
Pass: Batch: 10.023676ms GPU, 3.39s total GPU, 3.39s total wall, 338x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 17.452518ms GPU, 17.477445ms CPU, 6.84s total GPU, 6.86s total wall, 392x 
Pass: Batch: 17.450321ms GPU, 6.84s total GPU, 6.84s total wall, 392x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.235333ms GPU, 11.259528ms CPU, 4.22s total GPU, 4.24s total wall, 376x 
Pass: Batch: 11.233147ms GPU, 4.22s total GPU, 4.22s total wall, 376x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.232889ms GPU, 11.257163ms CPU, 3.62s total GPU, 3.63s total wall, 322x 
Pass: Batch: 11.230679ms GPU, 3.62s total GPU, 3.62s total wall, 322x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.200393ms GPU, 12.224666ms CPU, 3.88s total GPU, 3.89s total wall, 318x 
Pass: Batch: 12.198155ms GPU, 3.88s total GPU, 3.88s total wall, 318x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.565659ms GPU, 16.589955ms CPU, 5.00s total GPU, 5.02s total wall, 302x 
Pass: Batch: 16.563396ms GPU, 5.00s total GPU, 5.00s total wall, 302x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.001128ms GPU, 11.025373ms CPU, 3.08s total GPU, 3.09s total wall, 280x 
Pass: Batch: 10.998883ms GPU, 3.08s total GPU, 3.08s total wall, 280x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.248301ms GPU, 13.272701ms CPU, 5.72s total GPU, 5.74s total wall, 432x 
Pass: Batch: 13.246064ms GPU, 5.72s total GPU, 5.72s total wall, 432x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.040817ms GPU, 14.065206ms CPU, 5.42s total GPU, 5.44s total wall, 386x 
Pass: Batch: 14.038613ms GPU, 5.42s total GPU, 5.42s total wall, 386x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 19.514317ms GPU, 19.538773ms CPU, 7.10s total GPU, 7.12s total wall, 364x 
Pass: Batch: 19.512115ms GPU, 7.10s total GPU, 7.10s total wall, 364x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 15.124199ms GPU, 15.148447ms CPU, 8.77s total GPU, 8.80s total wall, 580x 
Pass: Batch: 15.121932ms GPU, 8.77s total GPU, 8.77s total wall, 580x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 18.659179ms GPU, 18.683557ms CPU, 6.01s total GPU, 6.02s total wall, 322x 
Pass: Batch: 18.657000ms GPU, 6.01s total GPU, 6.01s total wall, 322x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.656574ms GPU, 8.680776ms CPU, 2.61s total GPU, 2.63s total wall, 302x 
Pass: Batch: 8.654377ms GPU, 2.61s total GPU, 2.61s total wall, 302x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.385603ms GPU, 5.409732ms CPU, 2.07s total GPU, 2.09s total wall, 384x 
Pass: Batch: 5.383312ms GPU, 2.07s total GPU, 2.07s total wall, 384x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.608249ms GPU, 5.632398ms CPU, 2.08s total GPU, 2.09s total wall, 370x 
Pass: Batch: 5.605988ms GPU, 2.07s total GPU, 2.07s total wall, 370x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.653577ms GPU, 5.677851ms CPU, 0.40s total GPU, 0.40s total wall, 70x 
Pass: Batch: 5.651335ms GPU, 0.53s total GPU, 0.53s total wall, 93x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.919084ms GPU, 5.943197ms CPU, 1.93s total GPU, 1.94s total wall, 326x 
Pass: Batch: 5.916870ms GPU, 1.93s total GPU, 1.93s total wall, 326x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 18.067688ms GPU, 18.092031ms CPU, 6.22s total GPU, 6.23s total wall, 344x 
Pass: Batch: 18.065488ms GPU, 6.21s total GPU, 6.21s total wall, 344x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 19.582807ms GPU, 19.607257ms CPU, 6.07s total GPU, 6.08s total wall, 310x 
Pass: Batch: 19.580664ms GPU, 6.07s total GPU, 6.07s total wall, 310x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 76.751506ms GPU, 76.777062ms CPU, 15.04s total GPU, 15.05s total wall, 196x 
Pass: Batch: 76.749113ms GPU, 15.04s total GPU, 15.04s total wall, 196x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 43.036193ms GPU, 43.061139ms CPU, 15.02s total GPU, 15.04s total wall, 349x 
Pass: Batch: 43.034042ms GPU, 15.02s total GPU, 15.02s total wall, 349x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 8.442434ms GPU, 8.466902ms CPU, 2.89s total GPU, 2.90s total wall, 342x 
Pass: Batch: 8.440640ms GPU, 2.89s total GPU, 2.89s total wall, 342x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984576ms GPU, 9.008938ms CPU, 3.52s total GPU, 3.54s total wall, 392x 
Pass: Batch: 8.983304ms GPU, 3.52s total GPU, 3.52s total wall, 392x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984607ms GPU, 9.008969ms CPU, 2.95s total GPU, 2.96s total wall, 328x 
Pass: Batch: 8.983324ms GPU, 2.95s total GPU, 2.95s total wall, 328x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 14.405126ms GPU, 14.429773ms CPU, 4.84s total GPU, 4.86s total wall, 336x 
Pass: Batch: 14.403956ms GPU, 4.84s total GPU, 4.84s total wall, 336x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 4.591700ms GPU, 4.615859ms CPU, 0.51s total GPU, 0.51s total wall, 110x 
Pass: Batch: 4.590206ms GPU, 0.52s total GPU, 0.52s total wall, 114x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.858380ms GPU, 4.882747ms CPU, 1.24s total GPU, 1.26s total wall, 256x 
Pass: Batch: 4.856812ms GPU, 1.24s total GPU, 1.24s total wall, 256x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.127806ms GPU, 5.152056ms CPU, 1.54s total GPU, 1.55s total wall, 300x 
Pass: Batch: 5.126284ms GPU, 1.54s total GPU, 1.54s total wall, 300x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.143239ms GPU, 6.167679ms CPU, 1.87s total GPU, 1.88s total wall, 304x 
Pass: Batch: 6.141730ms GPU, 1.87s total GPU, 1.87s total wall, 304x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 5.282290ms GPU, 5.306686ms CPU, 1.91s total GPU, 1.93s total wall, 362x 
Pass: Batch: 5.281000ms GPU, 1.91s total GPU, 1.91s total wall, 362x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.283678ms GPU, 5.307910ms CPU, 2.78s total GPU, 2.80s total wall, 526x 
Pass: Batch: 5.282335ms GPU, 2.78s total GPU, 2.78s total wall, 526x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 9.093687ms GPU, 9.118095ms CPU, 2.87s total GPU, 2.89s total wall, 316x 
Pass: Batch: 9.091558ms GPU, 2.87s total GPU, 2.87s total wall, 316x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 6.953019ms GPU, 6.977492ms CPU, 2.53s total GPU, 2.55s total wall, 364x 
Pass: Batch: 6.951582ms GPU, 2.53s total GPU, 2.53s total wall, 364x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 5.225845ms GPU, 5.250138ms CPU, 3.57s total GPU, 3.61s total wall, 684x 
Pass: Batch: 5.224328ms GPU, 3.57s total GPU, 3.57s total wall, 684x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 4.757557ms GPU, 4.781719ms CPU, 1.76s total GPU, 1.78s total wall, 370x 
Pass: Batch: 4.756148ms GPU, 1.76s total GPU, 1.76s total wall, 370x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 7.460357ms GPU, 7.484750ms CPU, 3.22s total GPU, 3.24s total wall, 432x 
Pass: Batch: 7.458740ms GPU, 3.22s total GPU, 3.22s total wall, 432x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 7.986414ms GPU, 8.010732ms CPU, 2.89s total GPU, 2.91s total wall, 362x 
Pass: Batch: 7.984892ms GPU, 2.89s total GPU, 2.89s total wall, 362x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.340454ms GPU, 10.364916ms CPU, 3.52s total GPU, 3.53s total wall, 340x 
Pass: Batch: 10.339042ms GPU, 3.52s total GPU, 3.52s total wall, 340x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 11.637877ms GPU, 11.662271ms CPU, 5.61s total GPU, 5.63s total wall, 482x 
Pass: Batch: 11.635978ms GPU, 5.61s total GPU, 5.61s total wall, 482x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 12.441888ms GPU, 12.466397ms CPU, 4.03s total GPU, 4.05s total wall, 324x 
Pass: Batch: 12.440187ms GPU, 4.03s total GPU, 4.03s total wall, 324x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 22.946815ms GPU, 22.971645ms CPU, 9.22s total GPU, 9.24s total wall, 402x 
Pass: Batch: 22.945552ms GPU, 9.22s total GPU, 9.22s total wall, 402x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 23.222069ms GPU, 23.246812ms CPU, 7.01s total GPU, 7.03s total wall, 302x 
Pass: Batch: 23.220411ms GPU, 7.01s total GPU, 7.01s total wall, 302x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.421574ms GPU, 4.445937ms CPU, 1.80s total GPU, 1.81s total wall, 406x 
Pass: Batch: 4.419930ms GPU, 1.79s total GPU, 1.79s total wall, 406x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.704803ms GPU, 4.729080ms CPU, 2.09s total GPU, 2.11s total wall, 444x 
Pass: Batch: 4.703373ms GPU, 2.09s total GPU, 2.09s total wall, 444x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 4.272107ms GPU, 4.296468ms CPU, 2.26s total GPU, 2.29s total wall, 530x 
Pass: Batch: 4.270721ms GPU, 2.26s total GPU, 2.26s total wall, 530x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.450330ms GPU, 3.474704ms CPU, 1.04s total GPU, 1.05s total wall, 300x 
Pass: Batch: 3.448477ms GPU, 1.03s total GPU, 1.03s total wall, 300x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 6.145595ms GPU, 6.169897ms CPU, 1.71s total GPU, 1.72s total wall, 278x 
Pass: Batch: 6.143727ms GPU, 1.71s total GPU, 1.71s total wall, 278x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 7.483220ms GPU, 7.507549ms CPU, 4.42s total GPU, 4.44s total wall, 590x 
Pass: Batch: 7.482012ms GPU, 4.41s total GPU, 4.41s total wall, 590x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 6.171737ms GPU, 6.196133ms CPU, 2.21s total GPU, 2.23s total wall, 358x 
Pass: Batch: 6.170118ms GPU, 2.21s total GPU, 2.21s total wall, 358x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 7.508237ms GPU, 7.532651ms CPU, 2.75s total GPU, 2.76s total wall, 366x 
Pass: Batch: 7.506270ms GPU, 2.75s total GPU, 2.75s total wall, 366x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 9.572186ms GPU, 9.596467ms CPU, 3.77s total GPU, 3.79s total wall, 394x 
Pass: Batch: 9.570218ms GPU, 3.77s total GPU, 3.77s total wall, 394x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 9.029262ms GPU, 9.053743ms CPU, 4.03s total GPU, 4.05s total wall, 446x 
Pass: Batch: 9.027999ms GPU, 4.03s total GPU, 4.03s total wall, 446x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.752403ms GPU, 10.776881ms CPU, 6.90s total GPU, 6.93s total wall, 642x 
Pass: Batch: 10.750952ms GPU, 6.90s total GPU, 6.90s total wall, 642x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.116103ms GPU, 6.140478ms CPU, 2.74s total GPU, 2.76s total wall, 448x 
Pass: Batch: 6.114530ms GPU, 2.74s total GPU, 2.74s total wall, 448x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.330298ms GPU, 10.354606ms CPU, 4.96s total GPU, 4.98s total wall, 480x 
Pass: Batch: 10.328759ms GPU, 4.96s total GPU, 4.96s total wall, 480x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 17.756959ms GPU, 17.781559ms CPU, 5.50s total GPU, 5.52s total wall, 310x 
Pass: Batch: 17.755674ms GPU, 5.50s total GPU, 5.50s total wall, 310x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 17.204762ms GPU, 17.229330ms CPU, 5.99s total GPU, 6.00s total wall, 348x 
Pass: Batch: 17.203485ms GPU, 5.99s total GPU, 5.99s total wall, 348x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 11.525714ms GPU, 11.550214ms CPU, 4.91s total GPU, 4.93s total wall, 426x 
Pass: Batch: 11.523617ms GPU, 4.91s total GPU, 4.91s total wall, 426x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 12.484210ms GPU, 12.508623ms CPU, 3.82s total GPU, 3.83s total wall, 306x 
Pass: Batch: 12.482711ms GPU, 3.82s total GPU, 3.82s total wall, 306x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 16.856913ms GPU, 16.881580ms CPU, 6.71s total GPU, 6.73s total wall, 398x 
Pass: Batch: 16.855355ms GPU, 6.71s total GPU, 6.71s total wall, 398x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 20.241352ms GPU, 20.266038ms CPU, 6.72s total GPU, 6.74s total wall, 332x 
Pass: Batch: 20.239853ms GPU, 6.72s total GPU, 6.72s total wall, 332x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 13.536577ms GPU, 13.561146ms CPU, 6.09s total GPU, 6.11s total wall, 450x 
Pass: Batch: 13.534865ms GPU, 6.09s total GPU, 6.09s total wall, 450x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 14.328832ms GPU, 14.353397ms CPU, 7.34s total GPU, 7.36s total wall, 512x 
Pass: Batch: 14.327036ms GPU, 7.34s total GPU, 7.34s total wall, 512x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 19.801793ms GPU, 19.826424ms CPU, 6.42s total GPU, 6.43s total wall, 324x 
Pass: Batch: 19.800197ms GPU, 6.42s total GPU, 6.42s total wall, 324x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 15.410541ms GPU, 15.435099ms CPU, 5.89s total GPU, 5.90s total wall, 382x 
Pass: Batch: 15.408701ms GPU, 5.89s total GPU, 5.89s total wall, 382x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 45.181336ms GPU, 45.206538ms CPU, 14.64s total GPU, 14.65s total wall, 324x 
Pass: Batch: 45.180131ms GPU, 14.64s total GPU, 14.64s total wall, 324x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 76.780187ms GPU, 76.806485ms CPU, 15.05s total GPU, 15.06s total wall, 196x 
Pass: Batch: 76.779131ms GPU, 15.05s total GPU, 15.05s total wall, 196x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.364748ms GPU, 17.389574ms CPU, 5.24s total GPU, 5.26s total wall, 302x 
Pass: Batch: 17.363266ms GPU, 5.24s total GPU, 5.24s total wall, 302x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.602393ms GPU, 17.627224ms CPU, 5.39s total GPU, 5.40s total wall, 306x 
Pass: Batch: 17.600993ms GPU, 5.39s total GPU, 5.39s total wall, 306x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 26.805378ms GPU, 26.830483ms CPU, 9.92s total GPU, 9.94s total wall, 370x 
Pass: Batch: 26.804216ms GPU, 9.92s total GPU, 9.92s total wall, 370x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 27.340074ms GPU, 27.364966ms CPU, 8.91s total GPU, 8.93s total wall, 326x 
Pass: Batch: 27.338617ms GPU, 8.91s total GPU, 8.91s total wall, 326x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 36.788783ms GPU, 36.814268ms CPU, 11.85s total GPU, 11.86s total wall, 322x 
Pass: Batch: 36.787193ms GPU, 11.85s total GPU, 11.85s total wall, 322x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 41.980789ms GPU, 42.006190ms CPU, 13.60s total GPU, 13.62s total wall, 324x 
Pass: Batch: 41.978326ms GPU, 13.60s total GPU, 13.60s total wall, 324x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 123.343755ms GPU, 123.370923ms CPU, 15.05s total GPU, 15.05s total wall, 122x 
Pass: Batch: 123.342087ms GPU, 15.05s total GPU, 15.05s total wall, 122x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 84.647631ms GPU, 84.674024ms CPU, 15.07s total GPU, 15.08s total wall, 178x 
Pass: Batch: 84.643100ms GPU, 15.07s total GPU, 15.07s total wall, 178x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.898040ms GPU, 3.922412ms CPU, 1.75s total GPU, 1.77s total wall, 450x 
Pass: Batch: 3.902621ms GPU, 1.76s total GPU, 1.76s total wall, 450x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.086814ms GPU, 4.111278ms CPU, 1.99s total GPU, 2.01s total wall, 486x 
Pass: Batch: 4.095444ms GPU, 1.99s total GPU, 1.99s total wall, 486x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.199413ms GPU, 4.223922ms CPU, 1.94s total GPU, 1.96s total wall, 462x 
Pass: Batch: 4.202831ms GPU, 1.94s total GPU, 1.94s total wall, 462x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.867759ms GPU, 4.892158ms CPU, 2.02s total GPU, 2.04s total wall, 416x 
Pass: Batch: 4.864564ms GPU, 2.02s total GPU, 2.02s total wall, 416x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.829913ms GPU, 2.854185ms CPU, 0.95s total GPU, 0.96s total wall, 334x 
Pass: Batch: 2.827899ms GPU, 0.94s total GPU, 0.94s total wall, 334x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.926139ms GPU, 2.950605ms CPU, 1.63s total GPU, 1.65s total wall, 556x 
Pass: Batch: 2.938836ms GPU, 1.63s total GPU, 1.63s total wall, 556x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.891016ms GPU, 2.915337ms CPU, 1.30s total GPU, 1.32s total wall, 450x 
Pass: Batch: 2.898914ms GPU, 1.30s total GPU, 1.30s total wall, 450x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.153994ms GPU, 3.178366ms CPU, 1.27s total GPU, 1.29s total wall, 404x 
Pass: Batch: 3.153758ms GPU, 1.27s total GPU, 1.27s total wall, 404x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.103475ms GPU, 3.127845ms CPU, 1.27s total GPU, 1.29s total wall, 408x 
Pass: Batch: 3.097587ms GPU, 1.26s total GPU, 1.26s total wall, 408x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.757714ms GPU, 2.782044ms CPU, 1.33s total GPU, 1.36s total wall, 484x 
Pass: Batch: 2.764159ms GPU, 1.34s total GPU, 1.34s total wall, 484x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.724307ms GPU, 3.748879ms CPU, 1.96s total GPU, 1.98s total wall, 526x 
Pass: Batch: 3.729667ms GPU, 1.96s total GPU, 1.96s total wall, 526x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.119642ms GPU, 4.144230ms CPU, 1.77s total GPU, 1.79s total wall, 430x 
Pass: Batch: 4.133914ms GPU, 1.78s total GPU, 1.78s total wall, 430x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.891005ms GPU, 2.915584ms CPU, 1.11s total GPU, 1.13s total wall, 384x 
Pass: Batch: 2.899747ms GPU, 1.11s total GPU, 1.11s total wall, 384x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.395243ms GPU, 3.419795ms CPU, 1.72s total GPU, 1.75s total wall, 508x 
Pass: Batch: 3.395564ms GPU, 1.72s total GPU, 1.73s total wall, 508x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.462913ms GPU, 4.487497ms CPU, 2.61s total GPU, 2.63s total wall, 584x 
Pass: Batch: 4.471859ms GPU, 2.61s total GPU, 2.61s total wall, 584x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.646451ms GPU, 3.670785ms CPU, 1.41s total GPU, 1.43s total wall, 386x 
Pass: Batch: 3.640591ms GPU, 1.41s total GPU, 1.41s total wall, 386x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.933604ms GPU, 3.958042ms CPU, 1.49s total GPU, 1.50s total wall, 378x 
Pass: Batch: 3.929074ms GPU, 1.49s total GPU, 1.49s total wall, 378x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.589283ms GPU, 7.613627ms CPU, 3.16s total GPU, 3.18s total wall, 416x 
Pass: Batch: 7.596598ms GPU, 3.16s total GPU, 3.16s total wall, 416x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.984124ms GPU, 7.008537ms CPU, 3.38s total GPU, 3.40s total wall, 484x 
Pass: Batch: 6.987958ms GPU, 3.38s total GPU, 3.38s total wall, 484x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.503570ms GPU, 10.528498ms CPU, 8.72s total GPU, 8.76s total wall, 830x 
Pass: Batch: 10.533887ms GPU, 8.74s total GPU, 8.74s total wall, 830x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.069485ms GPU, 2.093741ms CPU, 0.91s total GPU, 0.93s total wall, 440x 
Pass: Batch: 2.082788ms GPU, 0.92s total GPU, 0.92s total wall, 440x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.010610ms GPU, 2.034567ms CPU, 0.88s total GPU, 0.90s total wall, 440x 
Pass: Batch: 2.013628ms GPU, 0.89s total GPU, 0.89s total wall, 440x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.292500ms GPU, 2.316575ms CPU, 0.41s total GPU, 0.42s total wall, 178x 
Pass: Batch: 2.300602ms GPU, 0.53s total GPU, 0.53s total wall, 229x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.937358ms GPU, 1.961404ms CPU, 0.86s total GPU, 0.88s total wall, 446x 
Pass: Batch: 1.936141ms GPU, 0.86s total GPU, 0.86s total wall, 446x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.158183ms GPU, 2.182347ms CPU, 1.53s total GPU, 1.56s total wall, 708x 
Pass: Batch: 2.164578ms GPU, 1.53s total GPU, 1.53s total wall, 708x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.166847ms GPU, 2.191028ms CPU, 1.02s total GPU, 1.04s total wall, 472x 
Pass: Batch: 2.162467ms GPU, 1.02s total GPU, 1.02s total wall, 472x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.494819ms GPU, 2.518830ms CPU, 0.90s total GPU, 0.91s total wall, 360x 
Pass: Batch: 2.488636ms GPU, 0.90s total GPU, 0.90s total wall, 360x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.405353ms GPU, 2.429395ms CPU, 1.20s total GPU, 1.22s total wall, 498x 
Pass: Batch: 2.407706ms GPU, 1.20s total GPU, 1.20s total wall, 498x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.769418ms GPU, 2.793410ms CPU, 1.66s total GPU, 1.68s total wall, 598x 
Pass: Batch: 2.775155ms GPU, 1.66s total GPU, 1.66s total wall, 598x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.545337ms GPU, 2.569402ms CPU, 1.03s total GPU, 1.05s total wall, 404x 
Pass: Batch: 2.538473ms GPU, 1.03s total GPU, 1.03s total wall, 404x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.854785ms GPU, 2.879092ms CPU, 1.02s total GPU, 1.03s total wall, 356x 
Pass: Batch: 2.851990ms GPU, 1.02s total GPU, 1.02s total wall, 356x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.047275ms GPU, 2.071653ms CPU, 1.25s total GPU, 1.28s total wall, 610x 
Pass: Batch: 2.052059ms GPU, 1.25s total GPU, 1.25s total wall, 610x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.610965ms GPU, 3.635513ms CPU, 2.10s total GPU, 2.13s total wall, 582x 
Pass: Batch: 3.619004ms GPU, 2.11s total GPU, 2.11s total wall, 582x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.219425ms GPU, 4.244075ms CPU, 4.24s total GPU, 4.29s total wall, 1006x 
Pass: Batch: 4.229511ms GPU, 4.25s total GPU, 4.25s total wall, 1006x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.416203ms GPU, 6.441030ms CPU, 3.44s total GPU, 3.46s total wall, 536x 
Pass: Batch: 6.421852ms GPU, 3.44s total GPU, 3.44s total wall, 536x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.356902ms GPU, 7.381648ms CPU, 2.88s total GPU, 2.90s total wall, 392x 
Pass: Batch: 7.360967ms GPU, 2.89s total GPU, 2.89s total wall, 392x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.122001ms GPU, 7.146565ms CPU, 3.59s total GPU, 3.61s total wall, 504x 
Pass: Batch: 7.121371ms GPU, 3.59s total GPU, 3.59s total wall, 504x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.549241ms GPU, 4.573831ms CPU, 2.27s total GPU, 2.30s total wall, 500x 
Pass: Batch: 4.559745ms GPU, 2.28s total GPU, 2.28s total wall, 500x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.958718ms GPU, 4.983352ms CPU, 2.68s total GPU, 2.70s total wall, 540x 
Pass: Batch: 4.973092ms GPU, 2.69s total GPU, 2.69s total wall, 540x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.961093ms GPU, 3.985613ms CPU, 1.86s total GPU, 1.88s total wall, 470x 
Pass: Batch: 3.970227ms GPU, 1.87s total GPU, 1.87s total wall, 470x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.909679ms GPU, 4.933956ms CPU, 3.93s total GPU, 3.96s total wall, 800x 
Pass: Batch: 4.917152ms GPU, 3.93s total GPU, 3.93s total wall, 800x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.829771ms GPU, 5.853984ms CPU, 2.41s total GPU, 2.43s total wall, 414x 
Pass: Batch: 5.815138ms GPU, 2.41s total GPU, 2.41s total wall, 414x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.153447ms GPU, 5.178023ms CPU, 2.77s total GPU, 2.80s total wall, 538x 
Pass: Batch: 5.171796ms GPU, 2.78s total GPU, 2.78s total wall, 538x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.442771ms GPU, 6.466878ms CPU, 2.67s total GPU, 2.69s total wall, 414x 
Pass: Batch: 6.433023ms GPU, 2.66s total GPU, 2.66s total wall, 414x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 12.628630ms GPU, 12.653412ms CPU, 7.07s total GPU, 7.10s total wall, 560x 
Pass: Batch: 12.627635ms GPU, 7.07s total GPU, 7.07s total wall, 560x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.684192ms GPU, 6.708704ms CPU, 3.58s total GPU, 3.61s total wall, 536x 
Pass: Batch: 6.685499ms GPU, 3.58s total GPU, 3.58s total wall, 536x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.454418ms GPU, 3.478597ms CPU, 1.76s total GPU, 1.78s total wall, 510x 
Pass: Batch: 3.447547ms GPU, 1.76s total GPU, 1.76s total wall, 510x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.912301ms GPU, 3.936408ms CPU, 2.68s total GPU, 2.71s total wall, 684x 
Pass: Batch: 3.915270ms GPU, 2.68s total GPU, 2.68s total wall, 684x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.486428ms GPU, 4.510814ms CPU, 2.09s total GPU, 2.11s total wall, 466x 
Pass: Batch: 4.491884ms GPU, 2.09s total GPU, 2.09s total wall, 466x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.941507ms GPU, 4.966043ms CPU, 2.49s total GPU, 2.51s total wall, 504x 
Pass: Batch: 4.944171ms GPU, 2.49s total GPU, 2.49s total wall, 504x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.338300ms GPU, 6.362789ms CPU, 2.73s total GPU, 2.75s total wall, 430x 
Pass: Batch: 6.348671ms GPU, 2.73s total GPU, 2.73s total wall, 430x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.538522ms GPU, 6.563005ms CPU, 2.33s total GPU, 2.34s total wall, 356x 
Pass: Batch: 6.530744ms GPU, 2.32s total GPU, 2.33s total wall, 356x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 38.547459ms GPU, 38.572977ms CPU, 13.65s total GPU, 13.66s total wall, 354x 
Pass: Batch: 38.544767ms GPU, 13.64s total GPU, 13.65s total wall, 354x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 23.716403ms GPU, 23.741760ms CPU, 13.85s total GPU, 13.88s total wall, 584x 
Pass: Batch: 23.731106ms GPU, 13.86s total GPU, 13.86s total wall, 584x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.181569ms GPU, 5.206115ms CPU, 2.05s total GPU, 2.07s total wall, 396x 
Pass: Batch: 5.174176ms GPU, 2.05s total GPU, 2.05s total wall, 396x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.385458ms GPU, 5.409903ms CPU, 2.69s total GPU, 2.72s total wall, 500x 
Pass: Batch: 5.382320ms GPU, 2.69s total GPU, 2.69s total wall, 500x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.579382ms GPU, 5.603832ms CPU, 2.85s total GPU, 2.87s total wall, 510x 
Pass: Batch: 5.578091ms GPU, 2.84s total GPU, 2.84s total wall, 510x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.913321ms GPU, 8.937939ms CPU, 3.37s total GPU, 3.39s total wall, 378x 
Pass: Batch: 8.910591ms GPU, 3.37s total GPU, 3.37s total wall, 378x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.088071ms GPU, 3.112307ms CPU, 0.95s total GPU, 0.97s total wall, 308x 
Pass: Batch: 3.084850ms GPU, 0.95s total GPU, 0.95s total wall, 308x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.263199ms GPU, 3.287546ms CPU, 2.06s total GPU, 2.09s total wall, 630x 
Pass: Batch: 3.265729ms GPU, 2.06s total GPU, 2.06s total wall, 630x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.150331ms GPU, 3.174702ms CPU, 2.04s total GPU, 2.07s total wall, 646x 
Pass: Batch: 3.151073ms GPU, 2.04s total GPU, 2.04s total wall, 646x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.891162ms GPU, 3.915641ms CPU, 1.66s total GPU, 1.68s total wall, 426x 
Pass: Batch: 3.883469ms GPU, 1.65s total GPU, 1.65s total wall, 426x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.638573ms GPU, 3.662881ms CPU, 1.52s total GPU, 1.54s total wall, 418x 
Pass: Batch: 3.635132ms GPU, 1.52s total GPU, 1.52s total wall, 418x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.512205ms GPU, 3.536515ms CPU, 1.57s total GPU, 1.59s total wall, 446x 
Pass: Batch: 3.509018ms GPU, 1.57s total GPU, 1.57s total wall, 446x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.544910ms GPU, 4.569300ms CPU, 2.56s total GPU, 2.59s total wall, 564x 
Pass: Batch: 4.552484ms GPU, 2.57s total GPU, 2.57s total wall, 564x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.046254ms GPU, 5.070799ms CPU, 2.81s total GPU, 2.83s total wall, 556x 
Pass: Batch: 5.055573ms GPU, 2.81s total GPU, 2.81s total wall, 556x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.470544ms GPU, 3.494997ms CPU, 1.76s total GPU, 1.78s total wall, 506x 
Pass: Batch: 3.467853ms GPU, 1.75s total GPU, 1.75s total wall, 506x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.434477ms GPU, 3.458866ms CPU, 1.32s total GPU, 1.34s total wall, 384x 
Pass: Batch: 3.438507ms GPU, 1.32s total GPU, 1.32s total wall, 384x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.857921ms GPU, 4.882510ms CPU, 2.23s total GPU, 2.26s total wall, 460x 
Pass: Batch: 4.861674ms GPU, 2.24s total GPU, 2.24s total wall, 460x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.215647ms GPU, 4.240117ms CPU, 1.59s total GPU, 1.60s total wall, 376x 
Pass: Batch: 4.207856ms GPU, 1.58s total GPU, 1.58s total wall, 376x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.513057ms GPU, 4.537547ms CPU, 1.74s total GPU, 1.76s total wall, 386x 
Pass: Batch: 4.509433ms GPU, 1.74s total GPU, 1.74s total wall, 386x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.058375ms GPU, 8.082810ms CPU, 3.30s total GPU, 3.32s total wall, 410x 
Pass: Batch: 8.056595ms GPU, 3.30s total GPU, 3.30s total wall, 410x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.731927ms GPU, 8.756549ms CPU, 3.56s total GPU, 3.58s total wall, 408x 
Pass: Batch: 8.730034ms GPU, 3.56s total GPU, 3.56s total wall, 408x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.330398ms GPU, 13.355049ms CPU, 10.48s total GPU, 10.51s total wall, 786x 
Pass: Batch: 13.323593ms GPU, 10.47s total GPU, 10.47s total wall, 786x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.284279ms GPU, 2.308593ms CPU, 0.81s total GPU, 0.83s total wall, 356x 
Pass: Batch: 2.291404ms GPU, 0.82s total GPU, 0.82s total wall, 356x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.081506ms GPU, 2.105309ms CPU, 1.12s total GPU, 1.14s total wall, 538x 
Pass: Batch: 2.088202ms GPU, 1.12s total GPU, 1.12s total wall, 538x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.383464ms GPU, 2.407917ms CPU, 1.22s total GPU, 1.24s total wall, 512x 
Pass: Batch: 2.389666ms GPU, 1.22s total GPU, 1.22s total wall, 512x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.111982ms GPU, 2.135779ms CPU, 0.95s total GPU, 0.97s total wall, 450x 
Pass: Batch: 2.103974ms GPU, 0.95s total GPU, 0.95s total wall, 450x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.422547ms GPU, 2.446667ms CPU, 1.07s total GPU, 1.09s total wall, 440x 
Pass: Batch: 2.420224ms GPU, 1.06s total GPU, 1.06s total wall, 440x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.443248ms GPU, 2.466986ms CPU, 0.79s total GPU, 0.81s total wall, 324x 
Pass: Batch: 2.440982ms GPU, 0.79s total GPU, 0.79s total wall, 324x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.788754ms GPU, 2.812995ms CPU, 0.85s total GPU, 0.87s total wall, 306x 
Pass: Batch: 2.786244ms GPU, 0.85s total GPU, 0.85s total wall, 306x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.728676ms GPU, 2.752574ms CPU, 0.91s total GPU, 0.92s total wall, 332x 
Pass: Batch: 2.726474ms GPU, 0.91s total GPU, 0.91s total wall, 332x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.101306ms GPU, 3.125440ms CPU, 0.99s total GPU, 1.01s total wall, 320x 
Pass: Batch: 3.098989ms GPU, 0.99s total GPU, 0.99s total wall, 320x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.456308ms GPU, 3.480274ms CPU, 1.60s total GPU, 1.62s total wall, 462x 
Pass: Batch: 3.453834ms GPU, 1.60s total GPU, 1.60s total wall, 462x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.773591ms GPU, 3.797936ms CPU, 1.46s total GPU, 1.47s total wall, 386x 
Pass: Batch: 3.771095ms GPU, 1.46s total GPU, 1.46s total wall, 386x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.450652ms GPU, 5.475229ms CPU, 2.02s total GPU, 2.03s total wall, 370x 
Pass: Batch: 5.447010ms GPU, 2.02s total GPU, 2.02s total wall, 370x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.002869ms GPU, 4.027300ms CPU, 1.23s total GPU, 1.25s total wall, 308x 
Pass: Batch: 4.000515ms GPU, 1.23s total GPU, 1.23s total wall, 308x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.135835ms GPU, 5.160321ms CPU, 2.13s total GPU, 2.15s total wall, 414x 
Pass: Batch: 5.133532ms GPU, 2.13s total GPU, 2.13s total wall, 414x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.205646ms GPU, 7.230279ms CPU, 3.57s total GPU, 3.60s total wall, 496x 
Pass: Batch: 7.203275ms GPU, 3.57s total GPU, 3.57s total wall, 496x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.982446ms GPU, 8.007098ms CPU, 3.15s total GPU, 3.16s total wall, 394x 
Pass: Batch: 7.990360ms GPU, 3.15s total GPU, 3.15s total wall, 394x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.485985ms GPU, 6.510592ms CPU, 3.84s total GPU, 3.87s total wall, 592x 
Pass: Batch: 6.490786ms GPU, 3.84s total GPU, 3.84s total wall, 592x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.323726ms GPU, 9.348386ms CPU, 4.77s total GPU, 4.80s total wall, 512x 
Pass: Batch: 9.318668ms GPU, 4.77s total GPU, 4.77s total wall, 512x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.117851ms GPU, 10.142452ms CPU, 5.97s total GPU, 6.00s total wall, 590x 
Pass: Batch: 10.116376ms GPU, 5.97s total GPU, 5.97s total wall, 590x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.953817ms GPU, 14.978560ms CPU, 8.97s total GPU, 9.00s total wall, 600x 
Pass: Batch: 14.951364ms GPU, 8.97s total GPU, 8.97s total wall, 600x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.235106ms GPU, 10.259760ms CPU, 3.85s total GPU, 3.87s total wall, 376x 
Pass: Batch: 10.230809ms GPU, 3.85s total GPU, 3.85s total wall, 376x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.433979ms GPU, 9.458413ms CPU, 3.19s total GPU, 3.20s total wall, 338x 
Pass: Batch: 9.430873ms GPU, 3.19s total GPU, 3.19s total wall, 338x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.748842ms GPU, 11.773435ms CPU, 6.72s total GPU, 6.75s total wall, 572x 
Pass: Batch: 11.746850ms GPU, 6.72s total GPU, 6.72s total wall, 572x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.628231ms GPU, 11.652807ms CPU, 4.42s total GPU, 4.44s total wall, 380x 
Pass: Batch: 11.626016ms GPU, 4.42s total GPU, 4.42s total wall, 380x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 30.128543ms GPU, 30.153848ms CPU, 15.00s total GPU, 15.03s total wall, 498x 
Pass: Batch: 30.114340ms GPU, 15.00s total GPU, 15.00s total wall, 498x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 36.644218ms GPU, 36.669649ms CPU, 14.99s total GPU, 15.01s total wall, 409x 
Pass: Batch: 36.610300ms GPU, 14.97s total GPU, 14.97s total wall, 409x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.699302ms GPU, 12.723796ms CPU, 4.32s total GPU, 4.33s total wall, 340x 
Pass: Batch: 12.697795ms GPU, 4.32s total GPU, 4.32s total wall, 340x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.935000ms GPU, 12.959429ms CPU, 5.20s total GPU, 5.22s total wall, 402x 
Pass: Batch: 12.932827ms GPU, 5.20s total GPU, 5.20s total wall, 402x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.967865ms GPU, 15.992793ms CPU, 8.24s total GPU, 8.26s total wall, 516x 
Pass: Batch: 15.963477ms GPU, 8.24s total GPU, 8.24s total wall, 516x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.723434ms GPU, 16.748320ms CPU, 10.67s total GPU, 10.70s total wall, 638x 
Pass: Batch: 16.716722ms GPU, 10.67s total GPU, 10.67s total wall, 638x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 21.559261ms GPU, 21.584266ms CPU, 14.98s total GPU, 15.02s total wall, 695x 
Pass: Batch: 21.554894ms GPU, 14.98s total GPU, 14.98s total wall, 695x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 18.262035ms GPU, 18.286983ms CPU, 11.65s total GPU, 11.68s total wall, 638x 
Pass: Batch: 18.254463ms GPU, 11.65s total GPU, 11.65s total wall, 638x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 107.212705ms GPU, 107.240044ms CPU, 15.01s total GPU, 15.02s total wall, 140x 
Pass: Batch: 107.183998ms GPU, 15.01s total GPU, 15.01s total wall, 140x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 55.761570ms GPU, 55.787741ms CPU, 15.00s total GPU, 15.01s total wall, 269x 
Pass: Batch: 55.744429ms GPU, 15.00s total GPU, 15.00s total wall, 269x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.964256ms GPU, 3.988889ms CPU, 2.28s total GPU, 2.31s total wall, 576x 
Pass: Batch: 3.975049ms GPU, 2.29s total GPU, 2.29s total wall, 576x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.154510ms GPU, 4.179036ms CPU, 2.24s total GPU, 2.27s total wall, 540x 
Pass: Batch: 4.159824ms GPU, 2.25s total GPU, 2.25s total wall, 540x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.246850ms GPU, 4.271415ms CPU, 2.04s total GPU, 2.06s total wall, 480x 
Pass: Batch: 4.254127ms GPU, 2.04s total GPU, 2.04s total wall, 480x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.922565ms GPU, 4.947066ms CPU, 2.46s total GPU, 2.48s total wall, 500x 
Pass: Batch: 4.931547ms GPU, 2.47s total GPU, 2.47s total wall, 500x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.800699ms GPU, 2.825002ms CPU, 1.52s total GPU, 1.54s total wall, 542x 
Pass: Batch: 2.806291ms GPU, 1.52s total GPU, 1.52s total wall, 542x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.966220ms GPU, 2.990655ms CPU, 1.52s total GPU, 1.54s total wall, 512x 
Pass: Batch: 2.975106ms GPU, 1.52s total GPU, 1.52s total wall, 512x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.925711ms GPU, 2.950217ms CPU, 1.23s total GPU, 1.25s total wall, 422x 
Pass: Batch: 2.936172ms GPU, 1.24s total GPU, 1.24s total wall, 422x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.214241ms GPU, 3.238691ms CPU, 1.73s total GPU, 1.75s total wall, 538x 
Pass: Batch: 3.217271ms GPU, 1.73s total GPU, 1.73s total wall, 538x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.129319ms GPU, 3.153878ms CPU, 1.14s total GPU, 1.16s total wall, 364x 
Pass: Batch: 3.135637ms GPU, 1.14s total GPU, 1.14s total wall, 364x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.793319ms GPU, 2.817734ms CPU, 0.90s total GPU, 0.91s total wall, 322x 
Pass: Batch: 2.800780ms GPU, 0.90s total GPU, 0.90s total wall, 322x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.765323ms GPU, 3.789821ms CPU, 1.85s total GPU, 1.87s total wall, 490x 
Pass: Batch: 3.770769ms GPU, 1.85s total GPU, 1.85s total wall, 490x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.162309ms GPU, 4.186794ms CPU, 1.68s total GPU, 1.70s total wall, 404x 
Pass: Batch: 4.175730ms GPU, 1.69s total GPU, 1.69s total wall, 404x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.899412ms GPU, 2.923888ms CPU, 1.22s total GPU, 1.24s total wall, 422x 
Pass: Batch: 2.907366ms GPU, 1.23s total GPU, 1.23s total wall, 422x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.392128ms GPU, 3.416626ms CPU, 1.73s total GPU, 1.75s total wall, 510x 
Pass: Batch: 3.401467ms GPU, 1.73s total GPU, 1.73s total wall, 510x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.479785ms GPU, 4.504487ms CPU, 2.16s total GPU, 2.18s total wall, 482x 
Pass: Batch: 4.490752ms GPU, 2.16s total GPU, 2.16s total wall, 482x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.614115ms GPU, 3.638534ms CPU, 1.92s total GPU, 1.94s total wall, 530x 
Pass: Batch: 3.620593ms GPU, 1.92s total GPU, 1.92s total wall, 530x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.938908ms GPU, 3.963288ms CPU, 1.35s total GPU, 1.37s total wall, 344x 
Pass: Batch: 3.940900ms GPU, 1.36s total GPU, 1.36s total wall, 344x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.737566ms GPU, 7.761889ms CPU, 2.89s total GPU, 2.91s total wall, 374x 
Pass: Batch: 7.751267ms GPU, 2.90s total GPU, 2.90s total wall, 374x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.020021ms GPU, 7.044436ms CPU, 2.65s total GPU, 2.67s total wall, 378x 
Pass: Batch: 7.027528ms GPU, 2.66s total GPU, 2.66s total wall, 378x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.496781ms GPU, 10.521780ms CPU, 8.82s total GPU, 8.86s total wall, 840x 
Pass: Batch: 10.507311ms GPU, 8.83s total GPU, 8.83s total wall, 840x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.082152ms GPU, 2.106332ms CPU, 0.90s total GPU, 0.92s total wall, 430x 
Pass: Batch: 2.089579ms GPU, 0.90s total GPU, 0.90s total wall, 430x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.011862ms GPU, 2.035835ms CPU, 0.86s total GPU, 0.88s total wall, 426x 
Pass: Batch: 2.014011ms GPU, 0.86s total GPU, 0.86s total wall, 426x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.312601ms GPU, 2.336630ms CPU, 1.38s total GPU, 1.40s total wall, 596x 
Pass: Batch: 2.317154ms GPU, 1.38s total GPU, 1.38s total wall, 596x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.950720ms GPU, 1.974831ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.941173ms GPU, 0.52s total GPU, 0.52s total wall, 269x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.147338ms GPU, 2.171324ms CPU, 1.13s total GPU, 1.16s total wall, 528x 
Pass: Batch: 2.147572ms GPU, 1.13s total GPU, 1.13s total wall, 528x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.151252ms GPU, 2.175205ms CPU, 1.01s total GPU, 1.03s total wall, 470x 
Pass: Batch: 2.154873ms GPU, 1.01s total GPU, 1.01s total wall, 470x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.487830ms GPU, 2.511773ms CPU, 0.91s total GPU, 0.93s total wall, 366x 
Pass: Batch: 2.489808ms GPU, 0.91s total GPU, 0.91s total wall, 366x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.419463ms GPU, 2.443523ms CPU, 1.27s total GPU, 1.30s total wall, 526x 
Pass: Batch: 2.423170ms GPU, 1.27s total GPU, 1.27s total wall, 526x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.776311ms GPU, 2.800354ms CPU, 1.38s total GPU, 1.40s total wall, 498x 
Pass: Batch: 2.778893ms GPU, 1.38s total GPU, 1.38s total wall, 498x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.514184ms GPU, 2.538199ms CPU, 1.07s total GPU, 1.09s total wall, 426x 
Pass: Batch: 2.506911ms GPU, 1.07s total GPU, 1.07s total wall, 426x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.830245ms GPU, 2.854168ms CPU, 0.86s total GPU, 0.87s total wall, 304x 
Pass: Batch: 2.835867ms GPU, 0.86s total GPU, 0.86s total wall, 304x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.038204ms GPU, 2.062615ms CPU, 0.64s total GPU, 0.66s total wall, 316x 
Pass: Batch: 2.052135ms GPU, 0.65s total GPU, 0.65s total wall, 316x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.635578ms GPU, 3.660123ms CPU, 1.44s total GPU, 1.46s total wall, 396x 
Pass: Batch: 3.641820ms GPU, 1.44s total GPU, 1.44s total wall, 396x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.255786ms GPU, 4.280344ms CPU, 2.38s total GPU, 2.41s total wall, 560x 
Pass: Batch: 4.264753ms GPU, 2.39s total GPU, 2.39s total wall, 560x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.424084ms GPU, 6.448990ms CPU, 2.96s total GPU, 2.98s total wall, 460x 
Pass: Batch: 6.430949ms GPU, 2.96s total GPU, 2.96s total wall, 460x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.372858ms GPU, 7.397667ms CPU, 2.34s total GPU, 2.36s total wall, 318x 
Pass: Batch: 7.379830ms GPU, 2.35s total GPU, 2.35s total wall, 318x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.105158ms GPU, 7.129774ms CPU, 4.19s total GPU, 4.22s total wall, 590x 
Pass: Batch: 7.103601ms GPU, 4.19s total GPU, 4.19s total wall, 590x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.568834ms GPU, 4.593507ms CPU, 2.10s total GPU, 2.12s total wall, 460x 
Pass: Batch: 4.579662ms GPU, 2.11s total GPU, 2.11s total wall, 460x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.953897ms GPU, 4.978626ms CPU, 2.94s total GPU, 2.97s total wall, 594x 
Pass: Batch: 4.965671ms GPU, 2.95s total GPU, 2.95s total wall, 594x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.998377ms GPU, 4.022898ms CPU, 1.91s total GPU, 1.93s total wall, 478x 
Pass: Batch: 4.011079ms GPU, 1.92s total GPU, 1.92s total wall, 478x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.898429ms GPU, 4.922748ms CPU, 1.81s total GPU, 1.83s total wall, 370x 
Pass: Batch: 4.909244ms GPU, 1.82s total GPU, 1.82s total wall, 370x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.865546ms GPU, 5.889771ms CPU, 2.26s total GPU, 2.28s total wall, 386x 
Pass: Batch: 5.849210ms GPU, 2.26s total GPU, 2.26s total wall, 386x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.139331ms GPU, 5.164004ms CPU, 2.52s total GPU, 2.54s total wall, 490x 
Pass: Batch: 5.152787ms GPU, 2.52s total GPU, 2.52s total wall, 490x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.479207ms GPU, 6.503469ms CPU, 2.38s total GPU, 2.40s total wall, 368x 
Pass: Batch: 6.471190ms GPU, 2.38s total GPU, 2.38s total wall, 368x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.636064ms GPU, 12.660781ms CPU, 6.62s total GPU, 6.65s total wall, 524x 
Pass: Batch: 12.632908ms GPU, 6.62s total GPU, 6.62s total wall, 524x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.701869ms GPU, 6.726330ms CPU, 3.06s total GPU, 3.08s total wall, 456x 
Pass: Batch: 6.711217ms GPU, 3.06s total GPU, 3.06s total wall, 456x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.448627ms GPU, 3.472837ms CPU, 1.32s total GPU, 1.34s total wall, 384x 
Pass: Batch: 3.452651ms GPU, 1.33s total GPU, 1.33s total wall, 384x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.910218ms GPU, 3.934279ms CPU, 1.95s total GPU, 1.97s total wall, 498x 
Pass: Batch: 3.914164ms GPU, 1.95s total GPU, 1.95s total wall, 498x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.485630ms GPU, 4.510024ms CPU, 2.75s total GPU, 2.78s total wall, 614x 
Pass: Batch: 4.491476ms GPU, 2.76s total GPU, 2.76s total wall, 614x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.928477ms GPU, 4.952872ms CPU, 3.62s total GPU, 3.65s total wall, 734x 
Pass: Batch: 4.932247ms GPU, 3.62s total GPU, 3.62s total wall, 734x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.348856ms GPU, 6.373404ms CPU, 3.47s total GPU, 3.49s total wall, 546x 
Pass: Batch: 6.353059ms GPU, 3.47s total GPU, 3.47s total wall, 546x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.534869ms GPU, 6.559399ms CPU, 2.26s total GPU, 2.28s total wall, 346x 
Pass: Batch: 6.532504ms GPU, 2.26s total GPU, 2.26s total wall, 346x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 38.593965ms GPU, 38.619403ms CPU, 15.01s total GPU, 15.03s total wall, 389x 
Pass: Batch: 38.591389ms GPU, 15.01s total GPU, 15.01s total wall, 389x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 23.614275ms GPU, 23.640870ms CPU, 11.90s total GPU, 11.93s total wall, 504x 
Pass: Batch: 23.627870ms GPU, 11.91s total GPU, 11.91s total wall, 504x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.191549ms GPU, 5.216017ms CPU, 2.02s total GPU, 2.04s total wall, 390x 
Pass: Batch: 5.180552ms GPU, 2.02s total GPU, 2.02s total wall, 390x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.352845ms GPU, 5.377291ms CPU, 2.29s total GPU, 2.31s total wall, 428x 
Pass: Batch: 5.361963ms GPU, 2.29s total GPU, 2.29s total wall, 428x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.563110ms GPU, 5.587546ms CPU, 2.18s total GPU, 2.20s total wall, 392x 
Pass: Batch: 5.565534ms GPU, 2.18s total GPU, 2.18s total wall, 392x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.935095ms GPU, 8.959866ms CPU, 3.75s total GPU, 3.77s total wall, 420x 
Pass: Batch: 8.933366ms GPU, 3.75s total GPU, 3.75s total wall, 420x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.065226ms GPU, 3.089356ms CPU, 1.12s total GPU, 1.14s total wall, 366x 
Pass: Batch: 3.062040ms GPU, 1.12s total GPU, 1.12s total wall, 366x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.237083ms GPU, 3.261329ms CPU, 1.48s total GPU, 1.50s total wall, 458x 
Pass: Batch: 3.243721ms GPU, 1.49s total GPU, 1.49s total wall, 458x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.136598ms GPU, 3.160739ms CPU, 1.53s total GPU, 1.55s total wall, 488x 
Pass: Batch: 3.139565ms GPU, 1.53s total GPU, 1.53s total wall, 488x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.896635ms GPU, 3.921038ms CPU, 1.48s total GPU, 1.50s total wall, 380x 
Pass: Batch: 3.887546ms GPU, 1.48s total GPU, 1.48s total wall, 380x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.621390ms GPU, 3.645810ms CPU, 1.59s total GPU, 1.61s total wall, 438x 
Pass: Batch: 3.618391ms GPU, 1.58s total GPU, 1.58s total wall, 438x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.511477ms GPU, 3.535893ms CPU, 1.81s total GPU, 1.84s total wall, 516x 
Pass: Batch: 3.510252ms GPU, 1.81s total GPU, 1.81s total wall, 516x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.538081ms GPU, 4.562561ms CPU, 2.72s total GPU, 2.75s total wall, 600x 
Pass: Batch: 4.541467ms GPU, 2.72s total GPU, 2.72s total wall, 600x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.062799ms GPU, 5.087308ms CPU, 3.01s total GPU, 3.03s total wall, 594x 
Pass: Batch: 5.061565ms GPU, 3.01s total GPU, 3.01s total wall, 594x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.454558ms GPU, 3.478949ms CPU, 1.36s total GPU, 1.38s total wall, 394x 
Pass: Batch: 3.452057ms GPU, 1.36s total GPU, 1.36s total wall, 394x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.450218ms GPU, 3.474577ms CPU, 1.53s total GPU, 1.55s total wall, 444x 
Pass: Batch: 3.448276ms GPU, 1.53s total GPU, 1.53s total wall, 444x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.875107ms GPU, 4.899444ms CPU, 2.71s total GPU, 2.74s total wall, 556x 
Pass: Batch: 4.877113ms GPU, 2.71s total GPU, 2.71s total wall, 556x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.212968ms GPU, 4.237462ms CPU, 1.45s total GPU, 1.47s total wall, 344x 
Pass: Batch: 4.208298ms GPU, 1.45s total GPU, 1.45s total wall, 344x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.492446ms GPU, 4.516976ms CPU, 1.95s total GPU, 1.97s total wall, 434x 
Pass: Batch: 4.490589ms GPU, 1.95s total GPU, 1.95s total wall, 434x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.035837ms GPU, 8.060345ms CPU, 3.02s total GPU, 3.04s total wall, 376x 
Pass: Batch: 8.033846ms GPU, 3.02s total GPU, 3.02s total wall, 376x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.720635ms GPU, 8.745154ms CPU, 3.59s total GPU, 3.61s total wall, 412x 
Pass: Batch: 8.719082ms GPU, 3.59s total GPU, 3.59s total wall, 412x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.308720ms GPU, 13.333472ms CPU, 9.16s total GPU, 9.19s total wall, 688x 
Pass: Batch: 13.305995ms GPU, 9.15s total GPU, 9.15s total wall, 688x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.299644ms GPU, 2.323901ms CPU, 0.92s total GPU, 0.94s total wall, 402x 
Pass: Batch: 2.303529ms GPU, 0.93s total GPU, 0.93s total wall, 402x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.093563ms GPU, 2.117584ms CPU, 1.18s total GPU, 1.21s total wall, 564x 
Pass: Batch: 2.095760ms GPU, 1.18s total GPU, 1.18s total wall, 564x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.391275ms GPU, 2.415566ms CPU, 1.05s total GPU, 1.07s total wall, 440x 
Pass: Batch: 2.397936ms GPU, 1.06s total GPU, 1.06s total wall, 440x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.103174ms GPU, 2.127285ms CPU, 1.01s total GPU, 1.03s total wall, 478x 
Pass: Batch: 2.095522ms GPU, 1.00s total GPU, 1.00s total wall, 478x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.414724ms GPU, 2.438866ms CPU, 0.73s total GPU, 0.74s total wall, 302x 
Pass: Batch: 2.412395ms GPU, 0.73s total GPU, 0.73s total wall, 302x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.450092ms GPU, 2.474244ms CPU, 0.76s total GPU, 0.77s total wall, 310x 
Pass: Batch: 2.447651ms GPU, 0.76s total GPU, 0.76s total wall, 310x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.796174ms GPU, 2.820348ms CPU, 1.07s total GPU, 1.09s total wall, 382x 
Pass: Batch: 2.793879ms GPU, 1.07s total GPU, 1.07s total wall, 382x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.722022ms GPU, 2.746175ms CPU, 1.12s total GPU, 1.13s total wall, 410x 
Pass: Batch: 2.719734ms GPU, 1.12s total GPU, 1.12s total wall, 410x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.088670ms GPU, 3.112740ms CPU, 0.94s total GPU, 0.95s total wall, 304x 
Pass: Batch: 3.086309ms GPU, 0.94s total GPU, 0.94s total wall, 304x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.482150ms GPU, 3.506292ms CPU, 1.50s total GPU, 1.52s total wall, 432x 
Pass: Batch: 3.479668ms GPU, 1.50s total GPU, 1.50s total wall, 432x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.804809ms GPU, 3.828901ms CPU, 1.48s total GPU, 1.49s total wall, 388x 
Pass: Batch: 3.802239ms GPU, 1.48s total GPU, 1.48s total wall, 388x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.460839ms GPU, 5.485437ms CPU, 1.93s total GPU, 1.95s total wall, 354x 
Pass: Batch: 5.458553ms GPU, 1.93s total GPU, 1.93s total wall, 354x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.006068ms GPU, 4.030374ms CPU, 1.57s total GPU, 1.59s total wall, 392x 
Pass: Batch: 4.004336ms GPU, 1.57s total GPU, 1.57s total wall, 392x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.158425ms GPU, 5.182932ms CPU, 1.94s total GPU, 1.96s total wall, 376x 
Pass: Batch: 5.152923ms GPU, 1.94s total GPU, 1.94s total wall, 376x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.203216ms GPU, 7.227835ms CPU, 2.91s total GPU, 2.93s total wall, 404x 
Pass: Batch: 7.215575ms GPU, 2.92s total GPU, 2.92s total wall, 404x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.974940ms GPU, 7.999485ms CPU, 3.46s total GPU, 3.48s total wall, 434x 
Pass: Batch: 7.983531ms GPU, 3.46s total GPU, 3.46s total wall, 434x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.481322ms GPU, 6.505829ms CPU, 3.49s total GPU, 3.51s total wall, 538x 
Pass: Batch: 6.487710ms GPU, 3.49s total GPU, 3.49s total wall, 538x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.295089ms GPU, 9.319640ms CPU, 4.31s total GPU, 4.33s total wall, 464x 
Pass: Batch: 9.293751ms GPU, 4.31s total GPU, 4.31s total wall, 464x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.120162ms GPU, 10.144880ms CPU, 6.92s total GPU, 6.95s total wall, 684x 
Pass: Batch: 10.114562ms GPU, 6.92s total GPU, 6.92s total wall, 684x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.005533ms GPU, 15.030270ms CPU, 6.51s total GPU, 6.53s total wall, 434x 
Pass: Batch: 15.001012ms GPU, 6.51s total GPU, 6.51s total wall, 434x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.229307ms GPU, 10.253765ms CPU, 4.42s total GPU, 4.44s total wall, 432x 
Pass: Batch: 10.228873ms GPU, 4.42s total GPU, 4.42s total wall, 432x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.416553ms GPU, 9.440816ms CPU, 8.96s total GPU, 9.01s total wall, 952x 
Pass: Batch: 9.427065ms GPU, 8.97s total GPU, 8.97s total wall, 952x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.750675ms GPU, 11.775278ms CPU, 4.77s total GPU, 4.79s total wall, 406x 
Pass: Batch: 11.742944ms GPU, 4.77s total GPU, 4.77s total wall, 406x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.582137ms GPU, 11.606794ms CPU, 4.80s total GPU, 4.81s total wall, 414x 
Pass: Batch: 11.577799ms GPU, 4.79s total GPU, 4.79s total wall, 414x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 30.138434ms GPU, 30.163648ms CPU, 14.98s total GPU, 15.00s total wall, 497x 
Pass: Batch: 30.126366ms GPU, 14.97s total GPU, 14.97s total wall, 497x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 36.695441ms GPU, 36.720975ms CPU, 15.01s total GPU, 15.03s total wall, 409x 
Pass: Batch: 36.686492ms GPU, 15.00s total GPU, 15.00s total wall, 409x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.670292ms GPU, 12.694756ms CPU, 5.14s total GPU, 5.16s total wall, 406x 
Pass: Batch: 12.668093ms GPU, 5.14s total GPU, 5.14s total wall, 406x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.934423ms GPU, 12.958752ms CPU, 4.66s total GPU, 4.67s total wall, 360x 
Pass: Batch: 12.932344ms GPU, 4.66s total GPU, 4.66s total wall, 360x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.019306ms GPU, 16.044129ms CPU, 6.66s total GPU, 6.68s total wall, 416x 
Pass: Batch: 16.016468ms GPU, 6.66s total GPU, 6.66s total wall, 416x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.735213ms GPU, 16.759957ms CPU, 10.78s total GPU, 10.81s total wall, 644x 
Pass: Batch: 16.729482ms GPU, 10.77s total GPU, 10.77s total wall, 644x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 21.666803ms GPU, 21.691678ms CPU, 14.97s total GPU, 15.00s total wall, 691x 
Pass: Batch: 21.663323ms GPU, 14.97s total GPU, 14.97s total wall, 691x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 18.358935ms GPU, 18.383785ms CPU, 11.86s total GPU, 11.89s total wall, 646x 
Pass: Batch: 18.354541ms GPU, 11.86s total GPU, 11.86s total wall, 646x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 107.296600ms GPU, 107.323559ms CPU, 15.02s total GPU, 15.03s total wall, 140x 
Pass: Batch: 107.244670ms GPU, 15.01s total GPU, 15.01s total wall, 140x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 56.117462ms GPU, 56.143399ms CPU, 15.04s total GPU, 15.05s total wall, 268x 
Pass: Batch: 56.089095ms GPU, 15.03s total GPU, 15.03s total wall, 268x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.175671ms GPU, 2.199711ms CPU, 0.66s total GPU, 0.67s total wall, 302x 
Pass: Batch: 2.172680ms GPU, 0.66s total GPU, 0.66s total wall, 302x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.168936ms GPU, 2.193013ms CPU, 1.36s total GPU, 1.39s total wall, 628x 
Pass: Batch: 2.170435ms GPU, 1.36s total GPU, 1.36s total wall, 628x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.258145ms GPU, 2.282251ms CPU, 1.07s total GPU, 1.09s total wall, 474x 
Pass: Batch: 2.258946ms GPU, 1.07s total GPU, 1.07s total wall, 474x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.258240ms GPU, 2.282273ms CPU, 0.82s total GPU, 0.83s total wall, 362x 
Pass: Batch: 2.269888ms GPU, 0.82s total GPU, 0.82s total wall, 362x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.046909ms GPU, 2.070910ms CPU, 0.69s total GPU, 0.70s total wall, 336x 
Pass: Batch: 2.044166ms GPU, 0.69s total GPU, 0.69s total wall, 336x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.067904ms GPU, 2.092127ms CPU, 0.73s total GPU, 0.75s total wall, 354x 
Pass: Batch: 2.065177ms GPU, 0.73s total GPU, 0.73s total wall, 354x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.252840ms GPU, 2.276644ms CPU, 0.86s total GPU, 0.88s total wall, 382x 
Pass: Batch: 2.250170ms GPU, 0.86s total GPU, 0.86s total wall, 382x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.109627ms GPU, 2.133413ms CPU, 0.80s total GPU, 0.81s total wall, 378x 
Pass: Batch: 2.106975ms GPU, 0.80s total GPU, 0.80s total wall, 378x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.742404ms GPU, 1.766206ms CPU, 0.60s total GPU, 0.62s total wall, 346x 
Pass: Batch: 1.739814ms GPU, 0.60s total GPU, 0.60s total wall, 346x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.732605ms GPU, 1.756503ms CPU, 0.52s total GPU, 0.53s total wall, 300x 
Pass: Batch: 1.729881ms GPU, 0.52s total GPU, 0.52s total wall, 303x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.781124ms GPU, 2.805022ms CPU, 0.86s total GPU, 0.87s total wall, 308x 
Pass: Batch: 2.787670ms GPU, 0.86s total GPU, 0.86s total wall, 308x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.602265ms GPU, 2.626347ms CPU, 1.16s total GPU, 1.18s total wall, 444x 
Pass: Batch: 2.617385ms GPU, 1.16s total GPU, 1.16s total wall, 444x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.895234ms GPU, 5.919586ms CPU, 5.68s total GPU, 5.73s total wall, 964x 
Pass: Batch: 5.902283ms GPU, 5.69s total GPU, 5.69s total wall, 964x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.056720ms GPU, 6.080955ms CPU, 2.40s total GPU, 2.42s total wall, 396x 
Pass: Batch: 6.058206ms GPU, 2.40s total GPU, 2.40s total wall, 396x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.251054ms GPU, 6.275275ms CPU, 3.21s total GPU, 3.24s total wall, 514x 
Pass: Batch: 6.256899ms GPU, 3.22s total GPU, 3.22s total wall, 514x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.212046ms GPU, 4.236030ms CPU, 1.36s total GPU, 1.37s total wall, 322x 
Pass: Batch: 4.206834ms GPU, 1.35s total GPU, 1.35s total wall, 322x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.541949ms GPU, 3.565825ms CPU, 1.52s total GPU, 1.53s total wall, 428x 
Pass: Batch: 3.539372ms GPU, 1.51s total GPU, 1.51s total wall, 428x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.234395ms GPU, 5.258534ms CPU, 1.69s total GPU, 1.70s total wall, 322x 
Pass: Batch: 5.231858ms GPU, 1.68s total GPU, 1.68s total wall, 322x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.287122ms GPU, 5.311477ms CPU, 1.63s total GPU, 1.64s total wall, 308x 
Pass: Batch: 5.284718ms GPU, 1.63s total GPU, 1.63s total wall, 308x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.224788ms GPU, 6.248850ms CPU, 4.38s total GPU, 4.41s total wall, 704x 
Pass: Batch: 6.229731ms GPU, 4.39s total GPU, 4.39s total wall, 704x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.826368ms GPU, 0.850112ms CPU, 0.26s total GPU, 0.28s total wall, 318x 
Pass: Batch: 0.823615ms GPU, 0.52s total GPU, 0.52s total wall, 633x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.528417ms GPU, 1.552260ms CPU, 1.20s total GPU, 1.23s total wall, 782x 
Pass: Batch: 1.533767ms GPU, 1.20s total GPU, 1.20s total wall, 782x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.704330ms GPU, 1.728291ms CPU, 0.82s total GPU, 0.85s total wall, 484x 
Pass: Batch: 1.701215ms GPU, 0.82s total GPU, 0.82s total wall, 484x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.354752ms GPU, 1.380585ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.352066ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.542112ms GPU, 1.566167ms CPU, 0.79s total GPU, 0.81s total wall, 512x 
Pass: Batch: 1.543236ms GPU, 0.79s total GPU, 0.79s total wall, 512x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.440937ms GPU, 1.465009ms CPU, 0.73s total GPU, 0.75s total wall, 508x 
Pass: Batch: 1.444622ms GPU, 0.73s total GPU, 0.73s total wall, 508x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.686511ms GPU, 1.710756ms CPU, 0.10s total GPU, 0.10s total wall, 60x 
Pass: Batch: 1.675145ms GPU, 0.52s total GPU, 0.52s total wall, 311x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.770024ms GPU, 1.794115ms CPU, 1.05s total GPU, 1.08s total wall, 594x 
Pass: Batch: 1.770625ms GPU, 1.05s total GPU, 1.05s total wall, 594x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.996624ms GPU, 2.020737ms CPU, 0.60s total GPU, 0.62s total wall, 302x 
Pass: Batch: 2.003019ms GPU, 0.60s total GPU, 0.60s total wall, 302x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.248821ms GPU, 2.273045ms CPU, 0.76s total GPU, 0.78s total wall, 340x 
Pass: Batch: 2.246105ms GPU, 0.76s total GPU, 0.76s total wall, 340x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.573490ms GPU, 2.597418ms CPU, 0.86s total GPU, 0.87s total wall, 334x 
Pass: Batch: 2.570798ms GPU, 0.86s total GPU, 0.86s total wall, 334x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.328223ms GPU, 1.352301ms CPU, 0.57s total GPU, 0.59s total wall, 432x 
Pass: Batch: 1.331328ms GPU, 0.58s total GPU, 0.58s total wall, 432x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.315502ms GPU, 1.339734ms CPU, 0.15s total GPU, 0.15s total wall, 112x 
Pass: Batch: 1.309665ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.344123ms GPU, 2.368338ms CPU, 0.89s total GPU, 0.90s total wall, 378x 
Pass: Batch: 2.352962ms GPU, 0.89s total GPU, 0.89s total wall, 378x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.861072ms GPU, 3.884997ms CPU, 3.60s total GPU, 3.64s total wall, 932x 
Pass: Batch: 3.867891ms GPU, 3.60s total GPU, 3.60s total wall, 932x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.339927ms GPU, 4.363946ms CPU, 2.46s total GPU, 2.48s total wall, 566x 
Pass: Batch: 4.338688ms GPU, 2.46s total GPU, 2.46s total wall, 566x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.910677ms GPU, 3.934534ms CPU, 2.62s total GPU, 2.65s total wall, 670x 
Pass: Batch: 3.912614ms GPU, 2.62s total GPU, 2.62s total wall, 670x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.403774ms GPU, 2.427753ms CPU, 0.94s total GPU, 0.95s total wall, 390x 
Pass: Batch: 2.405450ms GPU, 0.94s total GPU, 0.94s total wall, 390x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.530304ms GPU, 2.554650ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 2.557660ms GPU, 0.53s total GPU, 0.53s total wall, 207x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.198177ms GPU, 4.222097ms CPU, 1.93s total GPU, 1.95s total wall, 460x 
Pass: Batch: 4.201499ms GPU, 1.93s total GPU, 1.93s total wall, 460x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 15.518384ms GPU, 15.542891ms CPU, 7.05s total GPU, 7.07s total wall, 454x 
Pass: Batch: 15.521219ms GPU, 7.05s total GPU, 7.05s total wall, 454x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 18.074206ms GPU, 18.098650ms CPU, 7.48s total GPU, 7.50s total wall, 414x 
Pass: Batch: 18.082274ms GPU, 7.49s total GPU, 7.49s total wall, 414x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.364888ms GPU, 4.388777ms CPU, 1.52s total GPU, 1.53s total wall, 348x 
Pass: Batch: 4.362423ms GPU, 1.52s total GPU, 1.52s total wall, 348x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.669455ms GPU, 4.693792ms CPU, 3.52s total GPU, 3.55s total wall, 754x 
Pass: Batch: 4.672656ms GPU, 3.52s total GPU, 3.52s total wall, 754x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 12.760283ms GPU, 12.784425ms CPU, 3.88s total GPU, 3.89s total wall, 304x 
Pass: Batch: 12.745559ms GPU, 3.87s total GPU, 3.87s total wall, 304x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 7.754392ms GPU, 7.778628ms CPU, 2.36s total GPU, 2.37s total wall, 304x 
Pass: Batch: 7.751933ms GPU, 2.36s total GPU, 2.36s total wall, 304x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.331151ms GPU, 3.355169ms CPU, 2.48s total GPU, 2.51s total wall, 744x 
Pass: Batch: 3.340580ms GPU, 2.49s total GPU, 2.49s total wall, 744x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.797711ms GPU, 3.821790ms CPU, 1.76s total GPU, 1.78s total wall, 464x 
Pass: Batch: 3.798897ms GPU, 1.76s total GPU, 1.76s total wall, 464x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.338817ms GPU, 4.362995ms CPU, 2.68s total GPU, 2.71s total wall, 618x 
Pass: Batch: 4.343448ms GPU, 2.68s total GPU, 2.68s total wall, 618x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.725035ms GPU, 4.749195ms CPU, 1.73s total GPU, 1.75s total wall, 366x 
Pass: Batch: 4.725077ms GPU, 1.73s total GPU, 1.73s total wall, 366x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.951666ms GPU, 5.975949ms CPU, 3.94s total GPU, 3.97s total wall, 662x 
Pass: Batch: 5.956753ms GPU, 3.94s total GPU, 3.94s total wall, 662x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.969856ms GPU, 5.994010ms CPU, 4.10s total GPU, 4.13s total wall, 686x 
Pass: Batch: 5.969980ms GPU, 4.10s total GPU, 4.10s total wall, 686x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 38.445997ms GPU, 38.471251ms CPU, 12.76s total GPU, 12.78s total wall, 332x 
Pass: Batch: 38.438225ms GPU, 12.76s total GPU, 12.76s total wall, 332x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 23.032422ms GPU, 23.057446ms CPU, 13.45s total GPU, 13.48s total wall, 584x 
Pass: Batch: 23.044981ms GPU, 13.46s total GPU, 13.46s total wall, 584x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.381248ms GPU, 2.405418ms CPU, 1.07s total GPU, 1.09s total wall, 448x 
Pass: Batch: 2.367042ms GPU, 1.06s total GPU, 1.06s total wall, 448x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.361244ms GPU, 2.385644ms CPU, 0.87s total GPU, 0.89s total wall, 368x 
Pass: Batch: 2.367997ms GPU, 0.87s total GPU, 0.87s total wall, 368x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.438472ms GPU, 2.462666ms CPU, 1.67s total GPU, 1.70s total wall, 686x 
Pass: Batch: 2.442601ms GPU, 1.68s total GPU, 1.68s total wall, 686x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.109322ms GPU, 4.133566ms CPU, 1.24s total GPU, 1.25s total wall, 302x 
Pass: Batch: 4.106172ms GPU, 1.24s total GPU, 1.24s total wall, 302x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.240219ms GPU, 2.264628ms CPU, 0.69s total GPU, 0.70s total wall, 308x 
Pass: Batch: 2.237330ms GPU, 0.69s total GPU, 0.69s total wall, 308x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.250210ms GPU, 2.274550ms CPU, 0.62s total GPU, 0.63s total wall, 274x 
Pass: Batch: 2.247374ms GPU, 0.62s total GPU, 0.62s total wall, 274x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.430460ms GPU, 2.454809ms CPU, 0.73s total GPU, 0.74s total wall, 300x 
Pass: Batch: 2.427443ms GPU, 0.73s total GPU, 0.73s total wall, 300x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.934822ms GPU, 3.959289ms CPU, 3.04s total GPU, 3.07s total wall, 772x 
Pass: Batch: 3.932380ms GPU, 3.04s total GPU, 3.04s total wall, 772x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.106764ms GPU, 5.130921ms CPU, 2.70s total GPU, 2.72s total wall, 528x 
Pass: Batch: 5.103857ms GPU, 2.69s total GPU, 2.69s total wall, 528x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.035005ms GPU, 5.059172ms CPU, 1.79s total GPU, 1.81s total wall, 356x 
Pass: Batch: 5.031988ms GPU, 1.79s total GPU, 1.79s total wall, 356x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.775716ms GPU, 5.799783ms CPU, 2.01s total GPU, 2.03s total wall, 348x 
Pass: Batch: 5.772459ms GPU, 2.01s total GPU, 2.01s total wall, 348x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.381366ms GPU, 5.405853ms CPU, 1.84s total GPU, 1.86s total wall, 342x 
Pass: Batch: 5.378560ms GPU, 1.84s total GPU, 1.84s total wall, 342x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.097076ms GPU, 5.121354ms CPU, 2.30s total GPU, 2.32s total wall, 452x 
Pass: Batch: 5.098709ms GPU, 2.30s total GPU, 2.30s total wall, 452x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.093234ms GPU, 5.117566ms CPU, 2.54s total GPU, 2.56s total wall, 498x 
Pass: Batch: 5.093913ms GPU, 2.54s total GPU, 2.54s total wall, 498x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.406083ms GPU, 5.430480ms CPU, 5.62s total GPU, 5.67s total wall, 1040x 
Pass: Batch: 5.417646ms GPU, 5.63s total GPU, 5.63s total wall, 1040x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.417307ms GPU, 4.441493ms CPU, 1.60s total GPU, 1.62s total wall, 362x 
Pass: Batch: 4.408357ms GPU, 1.60s total GPU, 1.60s total wall, 362x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.059177ms GPU, 5.083287ms CPU, 2.06s total GPU, 2.08s total wall, 408x 
Pass: Batch: 5.056959ms GPU, 2.06s total GPU, 2.06s total wall, 408x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.166080ms GPU, 5.190579ms CPU, 0.05s total GPU, 0.05s total wall, 10x 
Pass: Batch: 5.163413ms GPU, 0.52s total GPU, 0.52s total wall, 101x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.720133ms GPU, 7.744442ms CPU, 2.36s total GPU, 2.38s total wall, 306x 
Pass: Batch: 7.717978ms GPU, 2.36s total GPU, 2.36s total wall, 306x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.933225ms GPU, 6.957385ms CPU, 2.14s total GPU, 2.15s total wall, 308x 
Pass: Batch: 6.930266ms GPU, 2.13s total GPU, 2.13s total wall, 308x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.915399ms GPU, 0.939437ms CPU, 0.35s total GPU, 0.36s total wall, 380x 
Pass: Batch: 0.913903ms GPU, 0.52s total GPU, 0.52s total wall, 571x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.638018ms GPU, 1.662148ms CPU, 0.79s total GPU, 0.81s total wall, 482x 
Pass: Batch: 1.634873ms GPU, 0.79s total GPU, 0.79s total wall, 482x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.797218ms GPU, 1.821345ms CPU, 0.64s total GPU, 0.66s total wall, 356x 
Pass: Batch: 1.792196ms GPU, 0.64s total GPU, 0.64s total wall, 356x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.324938ms GPU, 1.349056ms CPU, 0.50s total GPU, 0.51s total wall, 374x 
Pass: Batch: 1.331182ms GPU, 0.53s total GPU, 0.53s total wall, 395x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.811087ms GPU, 1.835340ms CPU, 0.84s total GPU, 0.86s total wall, 466x 
Pass: Batch: 1.804139ms GPU, 0.84s total GPU, 0.84s total wall, 466x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.887657ms GPU, 1.911903ms CPU, 0.62s total GPU, 0.63s total wall, 328x 
Pass: Batch: 1.885168ms GPU, 0.62s total GPU, 0.62s total wall, 328x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.310963ms GPU, 2.335244ms CPU, 1.91s total GPU, 1.95s total wall, 826x 
Pass: Batch: 2.308534ms GPU, 1.91s total GPU, 1.91s total wall, 826x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.214912ms GPU, 2.239386ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.212591ms GPU, 0.52s total GPU, 0.52s total wall, 236x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.629064ms GPU, 2.653412ms CPU, 0.91s total GPU, 0.93s total wall, 346x 
Pass: Batch: 2.626539ms GPU, 0.91s total GPU, 0.91s total wall, 346x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.248174ms GPU, 3.272548ms CPU, 1.23s total GPU, 1.24s total wall, 378x 
Pass: Batch: 3.245644ms GPU, 1.23s total GPU, 1.23s total wall, 378x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.575120ms GPU, 3.599505ms CPU, 1.27s total GPU, 1.28s total wall, 354x 
Pass: Batch: 3.572496ms GPU, 1.26s total GPU, 1.26s total wall, 354x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.817903ms GPU, 3.842286ms CPU, 2.02s total GPU, 2.05s total wall, 530x 
Pass: Batch: 3.816773ms GPU, 2.02s total GPU, 2.02s total wall, 530x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.731180ms GPU, 3.755524ms CPU, 1.15s total GPU, 1.16s total wall, 308x 
Pass: Batch: 3.727460ms GPU, 1.15s total GPU, 1.15s total wall, 308x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.564143ms GPU, 2.588388ms CPU, 0.89s total GPU, 0.90s total wall, 346x 
Pass: Batch: 2.561832ms GPU, 0.89s total GPU, 0.89s total wall, 346x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.947726ms GPU, 5.972250ms CPU, 1.84s total GPU, 1.86s total wall, 310x 
Pass: Batch: 5.944680ms GPU, 1.84s total GPU, 1.84s total wall, 310x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.471334ms GPU, 6.495715ms CPU, 2.16s total GPU, 2.18s total wall, 334x 
Pass: Batch: 6.468461ms GPU, 2.16s total GPU, 2.16s total wall, 334x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.840851ms GPU, 3.864996ms CPU, 1.18s total GPU, 1.20s total wall, 308x 
Pass: Batch: 3.837919ms GPU, 1.18s total GPU, 1.18s total wall, 308x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.427347ms GPU, 11.451871ms CPU, 4.80s total GPU, 4.82s total wall, 420x 
Pass: Batch: 11.425410ms GPU, 4.80s total GPU, 4.80s total wall, 420x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 13.682192ms GPU, 13.706651ms CPU, 5.17s total GPU, 5.19s total wall, 378x 
Pass: Batch: 13.679897ms GPU, 5.17s total GPU, 5.17s total wall, 378x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.413769ms GPU, 9.438169ms CPU, 3.95s total GPU, 3.97s total wall, 420x 
Pass: Batch: 9.412055ms GPU, 3.95s total GPU, 3.95s total wall, 420x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 49.934227ms GPU, 49.959732ms CPU, 15.03s total GPU, 15.04s total wall, 301x 
Pass: Batch: 49.927386ms GPU, 15.03s total GPU, 15.03s total wall, 301x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 49.790564ms GPU, 49.816159ms CPU, 14.99s total GPU, 15.00s total wall, 301x 
Pass: Batch: 49.781312ms GPU, 14.98s total GPU, 14.98s total wall, 301x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 22.389888ms GPU, 22.414638ms CPU, 12.58s total GPU, 12.61s total wall, 562x 
Pass: Batch: 22.380987ms GPU, 12.58s total GPU, 12.58s total wall, 562x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.230458ms GPU, 9.254869ms CPU, 4.41s total GPU, 4.43s total wall, 478x 
Pass: Batch: 9.244169ms GPU, 4.42s total GPU, 4.42s total wall, 478x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 23.989999ms GPU, 24.014829ms CPU, 8.73s total GPU, 8.75s total wall, 364x 
Pass: Batch: 23.980727ms GPU, 8.73s total GPU, 8.73s total wall, 364x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.043314ms GPU, 33.068569ms CPU, 15.00s total GPU, 15.02s total wall, 454x 
Pass: Batch: 33.036404ms GPU, 15.00s total GPU, 15.00s total wall, 454x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.918970ms GPU, 11.943254ms CPU, 6.22s total GPU, 6.25s total wall, 522x 
Pass: Batch: 11.916684ms GPU, 6.22s total GPU, 6.22s total wall, 522x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 12.256435ms GPU, 12.280840ms CPU, 3.92s total GPU, 3.94s total wall, 320x 
Pass: Batch: 12.254185ms GPU, 3.92s total GPU, 3.92s total wall, 320x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.014308ms GPU, 15.039121ms CPU, 5.19s total GPU, 5.21s total wall, 346x 
Pass: Batch: 15.011216ms GPU, 5.19s total GPU, 5.19s total wall, 346x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.214689ms GPU, 15.239375ms CPU, 5.45s total GPU, 5.46s total wall, 358x 
Pass: Batch: 15.211043ms GPU, 5.45s total GPU, 5.45s total wall, 358x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.846128ms GPU, 16.870790ms CPU, 5.56s total GPU, 5.57s total wall, 330x 
Pass: Batch: 16.843193ms GPU, 5.56s total GPU, 5.56s total wall, 330x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 17.110689ms GPU, 17.135315ms CPU, 5.99s total GPU, 6.00s total wall, 350x 
Pass: Batch: 17.107277ms GPU, 5.99s total GPU, 5.99s total wall, 350x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 78.214864ms GPU, 78.241304ms CPU, 15.02s total GPU, 15.03s total wall, 192x 
Pass: Batch: 78.191333ms GPU, 15.01s total GPU, 15.01s total wall, 192x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 41.327577ms GPU, 41.353394ms CPU, 15.00s total GPU, 15.02s total wall, 363x 
Pass: Batch: 41.343499ms GPU, 15.01s total GPU, 15.01s total wall, 363x
```

# Benchmark Results

## bench_add

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 528482304 |    310x |   2.194 ms | 0.26% |   2.170 ms | 0.26% | 243.582G |    310x |   2.165 ms |        0 ULP |
|              DF64_48b | 528482304 |    602x | 666.965 us | 1.43% | 642.961 us | 1.46% | 821.950G |    819x | 644.769 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 528482304 |    334x | 387.110 us | 1.27% | 363.244 us | 1.34% |   1.455T |   4131x | 357.635 us | rel 8.22e-15 |
|              TF72_72b | 528482304 |    938x |   1.416 ms | 0.67% |   1.391 ms | 0.67% | 379.800G |    938x |   1.387 ms | rel 4.54e-15 |
|             uFP64_61b | 528482304 |    534x |   1.234 ms | 0.49% |   1.209 ms | 0.49% | 436.971G |    534x |   1.202 ms | rel 4.54e-15 |
|        uFP64_DualPipe | 528482304 |    306x | 928.330 us | 0.07% | 904.266 us | 0.05% | 584.433G |    578x | 901.625 us |       finite |
|           uFP64_Exact | 528482304 |    384x |   1.577 ms | 0.08% |   1.553 ms | 0.04% | 340.274G |    384x |   1.550 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    312x |   1.592 ms | 0.08% |   1.568 ms | 0.03% | 337.105G |    334x |   1.565 ms |        0 ULP |
|             SoftFloat | 528482304 |    316x |   3.426 ms | 0.10% |   3.402 ms | 0.09% | 155.345G |    316x |   3.400 ms |        0 ULP |
|          Mesa_float64 | 528482304 |    380x |   4.139 ms | 0.16% |   4.115 ms | 0.15% | 128.443G |    380x |   4.112 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 396361728 |    292x | 822.639 us | 0.10% | 798.709 us | 0.04% | 496.253G |    656x | 795.998 us |       finite |
|             BFP64_58b | 528482304 |    700x | 145.973 us | 1.82% | 121.906 us | 0.63% |   4.335T |  12534x | 119.078 us |       finite |
|      CCCL_fp64emu_mid | 528482304 |    492x |   2.387 ms | 0.05% |   2.362 ms | 0.02% | 223.707G |    492x |   2.359 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 528482304 |    476x |   3.979 ms | 0.04% |   3.954 ms | 0.01% | 133.664G |    476x |   3.951 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 528482304 |    220x |   1.904 ms | 0.05% |   1.880 ms | 0.02% | 281.109G |    279x |   1.877 ms | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 528482304 |    220x |   2.637 ms | 0.05% |   2.612 ms | 0.02% | 202.293G |    220x |   2.609 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 528482304 |    346x |   2.191 ms | 0.05% |   2.167 ms | 0.03% | 243.852G |    346x |   2.165 ms |        0 ULP |
|              DF64_48b | 528482304 |    376x | 280.684 us | 0.47% | 257.040 us | 0.46% |   2.056T |   2015x | 254.293 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid | 528482304 |    316x | 277.588 us | 1.39% | 253.777 us | 1.49% |   2.082T |   2055x | 254.923 us | rel 1.18e-13 |
|              TF72_72b | 528482304 |    514x |   1.636 ms | 1.19% |   1.612 ms | 1.21% | 327.943G |    514x |   1.613 ms | rel 1.33e-15 |
|         TF64_Anchored | 528482304 |    376x | 838.177 us | 0.64% | 814.205 us | 0.66% | 649.077G |    650x | 807.701 us | rel 1.33e-15 |
|         TF64_DualPipe | 346816512 |    398x | 460.697 us | 0.43% | 436.661 us | 0.15% | 794.246G |   1195x | 435.932 us |       finite |
|             uFP64_61b | 528482304 |    746x | 699.969 us | 0.45% | 676.027 us | 0.44% | 781.748G |    777x | 670.205 us | rel 2.22e-15 |
|        uFP64_DualPipe | 528482304 |    326x | 587.404 us | 0.29% | 563.269 us | 0.12% | 938.241G |    927x | 560.622 us |       finite |
|           uFP64_Exact | 528482304 |    324x |   1.357 ms | 0.06% |   1.333 ms | 0.03% | 396.431G |    393x |   1.330 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    338x |   1.383 ms | 0.09% |   1.359 ms | 0.04% | 388.828G |    385x |   1.356 ms |        0 ULP |
|             SoftFloat | 528482304 |    440x |   2.923 ms | 0.05% |   2.899 ms | 0.02% | 182.304G |    440x |   2.896 ms |        0 ULP |
|          Mesa_float64 | 528482304 |    346x |   3.478 ms | 0.10% |   3.454 ms | 0.09% | 153.011G |    346x |   3.452 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 396361728 |    398x | 710.180 us | 0.13% | 686.348 us | 0.09% | 577.494G |    761x | 683.861 us |       finite |
|             BFP64_58b | 528482304 |    390x | 501.010 us | 0.15% | 477.145 us | 0.08% |   1.108T |   1093x | 474.174 us |       finite |
|        BFP64_DualPipe | 792723456 |    332x | 621.334 us | 0.27% | 597.396 us | 0.11% |   1.327T |    874x | 594.835 us |       finite |
|      CCCL_fp64emu_mid | 528482304 |    152x |   1.270 ms | 0.13% |   1.246 ms | 0.05% | 424.302G |    420x |   1.243 ms | rel 3.09e-14 |
|     CCCL_fp64emu_high | 528482304 |    458x |   3.147 ms | 0.03% |   3.123 ms | 0.02% | 169.241G |    458x |   3.120 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 528482304 |     10x | 706.993 us | 0.11% | 683.008 us | 0.00% | 773.757G |    764x | 680.046 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high | 528482304 |    330x |   1.402 ms | 0.05% |   1.378 ms | 0.03% | 383.436G |    380x |   1.376 ms | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA A40

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 |  528482304 |    296x |   2.192 ms | 0.06% |   2.168 ms | 0.02% | 243.783G |    296x |   2.165 ms |        0 ULP |
|          DF64_Kouya26_48b |  528482304 |    406x | 598.730 us | 1.50% | 574.900 us | 1.56% | 919.259G |    898x | 580.964 us | rel 6.59e-14 |
|              DF64_Opt_48b |  528482304 |    312x | 560.311 us | 0.30% | 536.448 us | 0.28% | 985.151G |    975x | 539.406 us | rel 8.89e-14 |
|             DF64_Lazy_48b |  528482304 |    150x | 362.546 us | 0.23% | 338.712 us | 0.20% |   1.560T |   1534x | 338.278 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid |  528482304 |     10x | 523.531 us | 0.14% | 499.712 us | 0.00% |   1.058T |   1046x | 499.300 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low |  528482304 |    330x | 477.742 us | 0.51% | 453.843 us | 0.50% |   1.164T |   1152x | 451.858 us | rel 4.06e-13 |
|          TF72_Kouya26_72b |  528482304 |    314x |   2.416 ms | 0.56% |   2.392 ms | 0.56% | 220.971G |    314x |   2.389 ms | rel 8.68e-16 |
|                 uFP64_61b |  528482304 |    480x |   1.898 ms | 0.82% |   1.874 ms | 0.83% | 282.008G |    480x |   1.863 ms | rel 1.08e-15 |
|            uFP64_DualPipe |  660602880 |    338x |   1.449 ms | 0.09% |   1.425 ms | 0.04% | 463.631G |    368x |   1.422 ms |       finite |
|               uFP64_Exact |  528482304 |    386x |   2.596 ms | 0.06% |   2.572 ms | 0.05% | 205.497G |    386x |   2.570 ms |        0 ULP |
|        uFP64_Exact_Native |  528482304 |    524x |   2.613 ms | 0.05% |   2.589 ms | 0.03% | 204.140G |    524x |   2.586 ms |        0 ULP |
|                 SoftFloat |  528482304 |    350x |   5.490 ms | 0.10% |   5.466 ms | 0.10% |  96.685G |    350x |   5.464 ms |        0 ULP |
|      uFP64_Exact_DualPipe |  528482304 |    300x |   1.319 ms | 0.06% |   1.295 ms | 0.03% | 408.237G |    405x |   1.293 ms |       finite |
|        BFP64_SplitAcc_58b |  528482304 |    324x | 499.533 us | 0.14% | 475.657 us | 0.12% |   1.111T |   1098x | 469.187 us |       finite |
|            BFP64_DualPipe | 1189085184 |    386x | 976.740 us | 0.28% | 951.622 us | 0.08% |   1.250T |    550x | 948.820 us |       finite |
|            TC_FP64_MMA_S8 |  528482304 |    372x | 256.857 us | 0.25% | 233.142 us | 0.21% |   2.267T |   2225x | 230.224 us |       finite |
|             Ozaki2_CRT_S8 | 2113929216 |    304x | 259.483 us | 0.37% | 235.699 us | 0.17% |   8.969T |   2196x | 233.002 us |       finite |
|           Ozaki2_DualPipe | 1085865984 |    306x | 153.197 us | 0.74% | 129.392 us | 0.38% |   8.392T |   3953x | 126.975 us |       finite |
|     TriPipe_TC_BFP_Native | 1321205760 |    590x | 847.265 us | 0.17% | 823.185 us | 0.07% |   1.605T |    636x | 820.662 us |       finite |
|      CCCL_fp64emu_mid_mad |  528482304 |    430x |   4.679 ms | 0.02% |   4.655 ms | 0.01% | 113.528G |    430x |   4.653 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma |  528482304 |    402x |   7.298 ms | 0.02% |   7.274 ms | 0.01% |  72.656G |    402x |   7.271 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad |  528482304 |     88x |   2.642 ms | 0.04% |   2.617 ms | 0.02% | 201.906G |    200x |   2.615 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  528482304 |    310x |   5.150 ms | 0.04% |   5.126 ms | 0.04% | 103.096G |    310x |   5.124 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  528482304 |    306x |   5.150 ms | 0.04% |   5.126 ms | 0.04% | 103.093G |    306x |   5.124 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA A40

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 132120576 |    306x |   4.073 ms | 0.02% |   4.048 ms | 0.01% |  32.635G |    306x |   4.046 ms |        0 ULP |
|  sqrt |          Native_FP64 | 132120576 |    378x |   4.085 ms | 0.03% |   4.061 ms | 0.01% |  32.537G |    378x |   4.058 ms |        0 ULP |
| rsqrt |          Native_FP64 | 132120576 |    300x |   2.644 ms | 0.04% |   2.620 ms | 0.02% |  50.430G |    300x |   2.617 ms |        0 ULP |
|   div |         DF64_Opt_48b | 132120576 |    260x | 168.841 us | 0.44% | 145.207 us | 0.33% | 909.877G |   3544x | 147.166 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 132120576 |    600x | 168.085 us | 1.18% | 144.404 us | 1.18% | 914.934G |   3569x | 144.411 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 132120576 |    450x | 377.884 us | 1.26% | 353.831 us | 1.21% | 373.401G |   1481x | 346.063 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 132120576 |    428x | 356.094 us | 0.19% | 332.343 us | 0.15% | 397.543G |   1567x | 329.329 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 132120576 |    304x | 716.184 us | 0.11% | 692.237 us | 0.05% | 190.860G |    755x | 689.488 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 132120576 |    304x | 464.940 us | 0.16% | 441.118 us | 0.11% | 299.513G |   1184x | 438.091 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 132120576 |    328x | 469.488 us | 0.28% | 445.640 us | 0.13% | 296.474G |   1170x | 442.538 us |        0 ULP |
|   div |       uFP64_DualPipe |  74317824 |    422x | 382.796 us | 0.54% | 358.793 us | 0.16% | 207.133G |   1447x | 356.076 us |       finite |
|   div |          uFP64_Exact | 132120576 |    544x | 906.495 us | 0.66% | 882.460 us | 0.68% | 149.718G |    594x | 877.765 us |        0 ULP |
|  sqrt |          uFP64_Exact | 132120576 |    382x | 636.643 us | 0.21% | 612.730 us | 0.10% | 215.626G |    852x | 614.747 us |        0 ULP |
| rsqrt |          uFP64_Exact | 132120576 |    354x | 499.157 us | 0.14% | 475.370 us | 0.10% | 277.932G |   1095x | 469.272 us |        0 ULP |
|   div |   uFP64_Exact_Native | 132120576 |    346x | 899.015 us | 0.07% | 875.180 us | 0.06% | 150.964G |    598x | 883.282 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 132120576 |    480x | 638.651 us | 0.55% | 614.615 us | 0.50% | 214.965G |    853x | 614.563 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 132120576 |    346x | 500.038 us | 0.34% | 476.107 us | 0.33% | 277.502G |   1098x | 469.307 us |        0 ULP |
|   div |            SoftFloat | 132120576 |    396x |   1.673 ms | 0.20% |   1.649 ms | 0.19% |  80.140G |    396x |   1.646 ms |        0 ULP |
|  sqrt |            SoftFloat | 132120576 |    314x |   1.317 ms | 0.09% |   1.293 ms | 0.05% | 102.211G |    405x |   1.290 ms |        0 ULP |
|  sqrt |         Mesa_float64 | 132120576 |    316x |   2.511 ms | 0.14% |   2.487 ms | 0.14% |  53.126G |    316x |   2.484 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe |  78446592 |    674x | 487.443 us | 0.62% | 463.643 us | 0.63% | 169.196G |   1117x | 470.013 us |       finite |
|   div |    CCCL_fp64emu_high | 132120576 |    316x |   1.716 ms | 0.84% |   1.691 ms | 0.84% |  78.113G |    316x |   1.694 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 132120576 |    494x |   1.683 ms | 0.43% |   1.659 ms | 0.43% |  79.644G |    494x |   1.651 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 132120576 |    344x |   3.361 ms | 0.12% |   3.337 ms | 0.12% |  39.596G |    344x |   3.334 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 132120576 |    316x |   1.572 ms | 0.07% |   1.548 ms | 0.04% |  85.361G |    339x |   1.561 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 132120576 |    156x |   1.488 ms | 0.08% |   1.464 ms | 0.06% |  90.256G |    358x |   1.449 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 132120576 |    610x |   2.867 ms | 0.64% |   2.843 ms | 0.64% |  46.472G |    610x |   2.855 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA A40

|      Op       | Domain |       Method       |   Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |        Native_FP64 | 66060288 |    444x |   8.175 ms | 0.09% |   8.151 ms | 0.09% |   8.105G |    444x |   8.148 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 66060288 |     10x |   8.717 ms | 0.01% |   8.692 ms | 0.00% |   7.600G |     60x |   8.690 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 66060288 |    304x |   8.716 ms | 0.01% |   8.692 ms | 0.01% |   7.600G |    304x |   8.690 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 66060288 |    338x |  14.107 ms | 0.01% |  14.082 ms | 0.01% |   4.691G |    338x |  14.080 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 66060288 |    240x |   4.336 ms | 0.02% |   4.312 ms | 0.01% |  15.322G |    240x |   4.309 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 66060288 |    302x |   4.603 ms | 0.02% |   4.579 ms | 0.01% |  14.428G |    302x |   4.576 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 66060288 |    310x |   4.872 ms | 0.02% |   4.848 ms | 0.01% |  13.627G |    310x |   4.846 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 66060288 |    300x |   5.335 ms | 0.02% |   5.311 ms | 0.01% |  12.438G |    300x |   5.309 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 66060288 |    308x |   4.966 ms | 0.02% |   4.942 ms | 0.02% |  13.367G |    308x |   4.940 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 66060288 |    336x |   4.955 ms | 0.03% |   4.931 ms | 0.02% |  13.397G |    336x |   4.929 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 66060288 |    304x |   6.966 ms | 0.01% |   6.941 ms | 0.01% |   9.517G |    304x |   6.939 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 66060288 |    428x |   6.695 ms | 0.01% |   6.671 ms | 0.01% |   9.903G |    428x |   6.669 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 66060288 |    306x |   4.986 ms | 0.02% |   4.962 ms | 0.01% |  13.314G |    306x |   4.960 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 66060288 |    314x |   4.503 ms | 0.03% |   4.479 ms | 0.01% |  14.748G |    314x |   4.477 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 66060288 |    318x |   7.203 ms | 0.02% |   7.179 ms | 0.01% |   9.202G |    318x |   7.176 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 66060288 |    276x |   6.716 ms | 0.02% |   6.691 ms | 0.01% |   9.872G |    276x |   6.689 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 66060288 |    302x |  10.071 ms | 0.02% |  10.046 ms | 0.01% |   6.575G |    302x |  10.044 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 66060288 |    320x |  11.367 ms | 0.01% |  11.342 ms | 0.01% |   5.824G |    320x |  11.340 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 66060288 |    336x |  11.579 ms | 0.01% |  11.554 ms | 0.01% |   5.717G |    336x |  11.552 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 66060288 |    308x |  22.679 ms | 0.01% |  22.655 ms | 0.00% |   2.916G |    308x |  22.653 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 66060288 |    344x |  22.679 ms | 0.01% |  22.655 ms | 0.00% |   2.916G |    344x |  22.653 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 66060288 |    318x |   4.152 ms | 0.04% |   4.128 ms | 0.01% |  16.004G |    318x |   4.126 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 66060288 |    314x |   4.435 ms | 0.03% |   4.411 ms | 0.01% |  14.978G |    314x |   4.408 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 66060288 |    324x |   4.012 ms | 0.02% |   3.988 ms | 0.01% |  16.565G |    324x |   3.986 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 66060288 |    344x |   3.183 ms | 0.04% |   3.159 ms | 0.01% |  20.912G |    344x |   3.157 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 66060288 |    330x |   5.882 ms | 0.03% |   5.858 ms | 0.01% |  11.278G |    330x |   5.855 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 66060288 |    328x |   7.219 ms | 0.01% |   7.194 ms | 0.01% |   9.182G |    328x |   7.192 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 66060288 |    370x |   5.909 ms | 0.02% |   5.885 ms | 0.01% |  11.226G |    370x |   5.882 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 66060288 |    330x |   7.247 ms | 0.01% |   7.223 ms | 0.01% |   9.146G |    330x |   7.220 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 66060288 |    318x |   9.322 ms | 0.01% |   9.298 ms | 0.01% |   7.105G |    318x |   9.295 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 66060288 |    304x |   8.779 ms | 0.01% |   8.755 ms | 0.01% |   7.545G |    304x |   8.753 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 66060288 |    432x |   2.680 ms | 0.03% |   2.656 ms | 0.02% |  24.868G |    432x |   2.654 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 66060288 |    444x |   5.855 ms | 0.02% |   5.831 ms | 0.01% |  11.329G |    444x |   5.829 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 66060288 |    338x |  10.050 ms | 0.01% |  10.026 ms | 0.01% |   6.589G |    338x |  10.024 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 66060288 |    392x |  17.477 ms | 0.01% |  17.453 ms | 0.00% |   3.785G |    392x |  17.450 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 66060288 |    376x |  11.260 ms | 0.01% |  11.235 ms | 0.01% |   5.880G |    376x |  11.233 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 66060288 |    322x |  11.257 ms | 0.01% |  11.233 ms | 0.01% |   5.881G |    322x |  11.231 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 66060288 |    318x |  12.225 ms | 0.01% |  12.200 ms | 0.00% |   5.415G |    318x |  12.198 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 66060288 |    302x |  16.590 ms | 0.00% |  16.566 ms | 0.00% |   3.988G |    302x |  16.563 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 66060288 |    280x |  11.025 ms | 0.01% |  11.001 ms | 0.00% |   6.005G |    280x |  10.999 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 66060288 |    432x |  13.273 ms | 0.01% |  13.248 ms | 0.00% |   4.986G |    432x |  13.246 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 66060288 |    386x |  14.065 ms | 0.01% |  14.041 ms | 0.00% |   4.705G |    386x |  14.039 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 66060288 |    364x |  19.539 ms | 0.01% |  19.514 ms | 0.00% |   3.385G |    364x |  19.512 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 66060288 |    580x |  15.148 ms | 0.01% |  15.124 ms | 0.00% |   4.368G |    580x |  15.122 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 66060288 |    322x |  18.684 ms | 0.02% |  18.659 ms | 0.02% |   3.540G |    322x |  18.657 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 66060288 |    302x |   8.681 ms | 0.01% |   8.657 ms | 0.01% |   7.631G |    302x |   8.654 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 66060288 |    384x |   5.410 ms | 0.02% |   5.386 ms | 0.01% |  12.266G |    384x |   5.383 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 66060288 |    370x |   5.632 ms | 0.03% |   5.608 ms | 0.01% |  11.779G |    370x |   5.606 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 66060288 |     70x |   5.678 ms | 0.02% |   5.654 ms | 0.01% |  11.685G |     93x |   5.651 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 66060288 |    326x |   5.943 ms | 0.01% |   5.919 ms | 0.01% |  11.161G |    326x |   5.917 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 66060288 |    344x |  18.092 ms | 0.01% |  18.068 ms | 0.00% |   3.656G |    344x |  18.065 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 66060288 |    310x |  19.607 ms | 0.01% |  19.583 ms | 0.00% |   3.373G |    310x |  19.581 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 66060288 |    196x |  76.777 ms | 0.00% |  76.752 ms | 0.00% | 860.703M |    196x |  76.749 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 66060288 |    349x |  43.061 ms | 0.00% |  43.036 ms | 0.00% |   1.535G |    349x |  43.034 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 66060288 |    342x |   8.467 ms | 0.01% |   8.442 ms | 0.01% |   7.825G |    342x |   8.441 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 66060288 |    392x |   9.009 ms | 0.01% |   8.985 ms | 0.01% |   7.353G |    392x |   8.983 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 66060288 |    328x |   9.009 ms | 0.01% |   8.985 ms | 0.01% |   7.353G |    328x |   8.983 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 66060288 |    336x |  14.430 ms | 0.01% |  14.405 ms | 0.00% |   4.586G |    336x |  14.404 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 66060288 |    110x |   4.616 ms | 0.01% |   4.592 ms | 0.01% |  14.387G |    114x |   4.590 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 66060288 |    256x |   4.883 ms | 0.03% |   4.858 ms | 0.01% |  13.597G |    256x |   4.857 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 66060288 |    300x |   5.152 ms | 0.02% |   5.128 ms | 0.01% |  12.883G |    300x |   5.126 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 66060288 |    304x |   6.168 ms | 0.02% |   6.143 ms | 0.01% |  10.753G |    304x |   6.142 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 66060288 |    362x |   5.307 ms | 0.03% |   5.282 ms | 0.02% |  12.506G |    362x |   5.281 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 66060288 |    526x |   5.308 ms | 0.02% |   5.284 ms | 0.02% |  12.503G |    526x |   5.282 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 66060288 |    316x |   9.118 ms | 0.08% |   9.094 ms | 0.08% |   7.264G |    316x |   9.092 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 66060288 |    364x |   6.977 ms | 0.02% |   6.953 ms | 0.01% |   9.501G |    364x |   6.952 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 66060288 |    684x |   5.250 ms | 0.02% |   5.226 ms | 0.02% |  12.641G |    684x |   5.224 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 66060288 |    370x |   4.782 ms | 0.02% |   4.758 ms | 0.02% |  13.885G |    370x |   4.756 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 66060288 |    432x |   7.485 ms | 0.01% |   7.460 ms | 0.01% |   8.855G |    432x |   7.459 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 66060288 |    362x |   8.011 ms | 0.01% |   7.986 ms | 0.01% |   8.272G |    362x |   7.985 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 66060288 |    340x |  10.365 ms | 0.01% |  10.340 ms | 0.01% |   6.389G |    340x |  10.339 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 66060288 |    482x |  11.662 ms | 0.01% |  11.638 ms | 0.00% |   5.676G |    482x |  11.636 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 66060288 |    324x |  12.466 ms | 0.01% |  12.442 ms | 0.01% |   5.310G |    324x |  12.440 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 66060288 |    402x |  22.972 ms | 0.01% |  22.947 ms | 0.00% |   2.879G |    402x |  22.946 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 66060288 |    302x |  23.247 ms | 0.01% |  23.222 ms | 0.00% |   2.845G |    302x |  23.220 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 66060288 |    406x |   4.446 ms | 0.02% |   4.422 ms | 0.01% |  14.940G |    406x |   4.420 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 66060288 |    444x |   4.729 ms | 0.02% |   4.705 ms | 0.01% |  14.041G |    444x |   4.703 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 66060288 |    530x |   4.296 ms | 0.03% |   4.272 ms | 0.01% |  15.463G |    530x |   4.271 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 66060288 |    300x |   3.475 ms | 0.04% |   3.450 ms | 0.02% |  19.146G |    300x |   3.448 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 66060288 |    278x |   6.170 ms | 0.01% |   6.146 ms | 0.01% |  10.749G |    278x |   6.144 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 66060288 |    590x |   7.508 ms | 0.02% |   7.483 ms | 0.01% |   8.828G |    590x |   7.482 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 66060288 |    358x |   6.196 ms | 0.02% |   6.172 ms | 0.01% |  10.704G |    358x |   6.170 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 66060288 |    366x |   7.533 ms | 0.02% |   7.508 ms | 0.01% |   8.798G |    366x |   7.506 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 66060288 |    394x |   9.596 ms | 0.01% |   9.572 ms | 0.01% |   6.901G |    394x |   9.570 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 66060288 |    446x |   9.054 ms | 0.01% |   9.029 ms | 0.01% |   7.316G |    446x |   9.028 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 66060288 |    642x |  10.777 ms | 0.01% |  10.752 ms | 0.01% |   6.144G |    642x |  10.751 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 66060288 |    448x |   6.140 ms | 0.02% |   6.116 ms | 0.01% |  10.801G |    448x |   6.115 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 66060288 |    480x |  10.355 ms | 0.01% |  10.330 ms | 0.00% |   6.395G |    480x |  10.329 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 66060288 |    310x |  17.782 ms | 0.01% |  17.757 ms | 0.00% |   3.720G |    310x |  17.756 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 66060288 |    348x |  17.229 ms | 0.01% |  17.205 ms | 0.00% |   3.840G |    348x |  17.203 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 66060288 |    426x |  11.550 ms | 0.01% |  11.526 ms | 0.01% |   5.732G |    426x |  11.524 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 66060288 |    306x |  12.509 ms | 0.01% |  12.484 ms | 0.00% |   5.292G |    306x |  12.483 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 66060288 |    398x |  16.882 ms | 0.01% |  16.857 ms | 0.00% |   3.919G |    398x |  16.855 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 66060288 |    332x |  20.266 ms | 0.00% |  20.241 ms | 0.00% |   3.264G |    332x |  20.240 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 66060288 |    450x |  13.561 ms | 0.01% |  13.537 ms | 0.00% |   4.880G |    450x |  13.535 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 66060288 |    512x |  14.353 ms | 0.01% |  14.329 ms | 0.00% |   4.610G |    512x |  14.327 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 66060288 |    324x |  19.826 ms | 0.01% |  19.802 ms | 0.00% |   3.336G |    324x |  19.800 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 66060288 |    382x |  15.435 ms | 0.01% |  15.411 ms | 0.00% |   4.287G |    382x |  15.409 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 66060288 |    324x |  45.207 ms | 0.00% |  45.181 ms | 0.00% |   1.462G |    324x |  45.180 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 66060288 |    196x |  76.806 ms | 0.00% |  76.780 ms | 0.00% | 860.382M |    196x |  76.779 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 66060288 |    302x |  17.390 ms | 0.01% |  17.365 ms | 0.00% |   3.804G |    302x |  17.363 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 66060288 |    306x |  17.627 ms | 0.01% |  17.602 ms | 0.00% |   3.753G |    306x |  17.601 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 66060288 |    370x |  26.830 ms | 0.02% |  26.805 ms | 0.02% |   2.464G |    370x |  26.804 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 66060288 |    326x |  27.365 ms | 0.00% |  27.340 ms | 0.00% |   2.416G |    326x |  27.339 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 66060288 |    322x |  36.814 ms | 0.09% |  36.789 ms | 0.09% |   1.796G |    322x |  36.787 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 66060288 |    324x |  42.006 ms | 0.02% |  41.981 ms | 0.02% |   1.574G |    324x |  41.978 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 66060288 |    122x | 123.371 ms | 0.00% | 123.344 ms | 0.00% | 535.579M |    122x | 123.342 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 66060288 |    178x |  84.674 ms | 0.15% |  84.648 ms | 0.15% | 780.415M |    178x |  84.643 ms |        0 ULP |              - |
|           log | Narrow |        uFP64_Exact | 66060288 |    450x |   3.922 ms | 0.44% |   3.898 ms | 0.44% |  16.947G |    450x |   3.903 ms | rel 1.54e-16 |  0.0008% (528) |
|          log2 | Narrow |        uFP64_Exact | 66060288 |    486x |   4.111 ms | 0.86% |   4.087 ms | 0.87% |  16.164G |    486x |   4.095 ms | rel 4.11e-16 |  0.0008% (518) |
|         log10 | Narrow |        uFP64_Exact | 66060288 |    462x |   4.224 ms | 0.56% |   4.199 ms | 0.56% |  15.731G |    462x |   4.203 ms | rel 3.50e-16 |  0.0007% (474) |
|         log1p | Narrow |        uFP64_Exact | 66060288 |    416x |   4.892 ms | 0.61% |   4.868 ms | 0.61% |  13.571G |    416x |   4.865 ms | rel 2.87e-16 |  0.0008% (507) |
|           exp | Narrow |        uFP64_Exact | 66060288 |    334x |   2.854 ms | 0.15% |   2.830 ms | 0.14% |  23.344G |    334x |   2.828 ms | rel 2.70e-16 |   0.0001% (74) |
|          exp2 | Narrow |        uFP64_Exact | 66060288 |    556x |   2.951 ms | 0.41% |   2.926 ms | 0.41% |  22.576G |    556x |   2.939 ms | rel 3.17e-16 |   0.0001% (62) |
|         exp10 | Narrow |        uFP64_Exact | 66060288 |    450x |   2.915 ms | 0.42% |   2.891 ms | 0.42% |  22.850G |    450x |   2.899 ms | rel 2.72e-16 |   0.0001% (36) |
|         expm1 | Narrow |        uFP64_Exact | 66060288 |    404x |   3.178 ms | 0.39% |   3.154 ms | 0.39% |  20.945G |    404x |   3.154 ms | rel 3.48e-16 |  0.0004% (264) |
|           sin | Narrow |        uFP64_Exact | 66060288 |    408x |   3.128 ms | 0.40% |   3.103 ms | 0.40% |  21.286G |    408x |   3.098 ms | rel 2.38e-16 |   0.0001% (87) |
|           cos | Narrow |        uFP64_Exact | 66060288 |    484x |   2.782 ms | 0.70% |   2.758 ms | 0.71% |  23.955G |    484x |   2.764 ms | rel 2.58e-16 |   0.0001% (72) |
|           tan | Narrow |        uFP64_Exact | 66060288 |    526x |   3.749 ms | 0.50% |   3.724 ms | 0.50% |  17.738G |    526x |   3.730 ms | rel 2.04e-16 |  0.0002% (133) |
|        sincos | Narrow |        uFP64_Exact | 66060288 |    430x |   4.144 ms | 0.48% |   4.120 ms | 0.48% |  16.035G |    430x |   4.134 ms | rel 1.67e-16 |  0.0002% (159) |
|         sinpi | Narrow |        uFP64_Exact | 66060288 |    384x |   2.916 ms | 0.82% |   2.891 ms | 0.83% |  22.850G |    384x |   2.900 ms | rel 2.49e-16 |  0.0002% (114) |
|         cospi | Narrow |        uFP64_Exact | 66060288 |    508x |   3.420 ms | 0.48% |   3.395 ms | 0.48% |  19.457G |    508x |   3.396 ms | rel 7.60e-13 |  0.0002% (124) |
|      sincospi | Narrow |        uFP64_Exact | 66060288 |    584x |   4.487 ms | 0.54% |   4.463 ms | 0.54% |  14.802G |    584x |   4.472 ms | rel 2.65e-16 |  0.0011% (748) |
|          atan | Narrow |        uFP64_Exact | 66060288 |    386x |   3.671 ms | 0.71% |   3.646 ms | 0.71% |  18.116G |    386x |   3.641 ms | rel 2.47e-16 |  0.0004% (259) |
|         atan2 | Narrow |        uFP64_Exact | 66060288 |    378x |   3.958 ms | 1.08% |   3.934 ms | 1.08% |  16.794G |    378x |   3.929 ms | rel 3.14e-16 |  0.0004% (239) |
|          asin | Narrow |        uFP64_Exact | 66060288 |    416x |   7.614 ms | 0.40% |   7.589 ms | 0.40% |   8.704G |    416x |   7.597 ms | rel 4.11e-16 |    0.0000% (6) |
|          acos | Narrow |        uFP64_Exact | 66060288 |    484x |   7.009 ms | 0.42% |   6.984 ms | 0.42% |   9.459G |    484x |   6.988 ms | rel 2.18e-16 |   0.0000% (19) |
|           pow | Narrow |        uFP64_Exact | 66060288 |    830x |  10.528 ms | 1.08% |  10.504 ms | 1.08% |   6.289G |    830x |  10.534 ms | rel 2.99e-16 | 0.0062% (4100) |
|          powi | Narrow |        uFP64_Exact | 66060288 |    440x |   2.094 ms | 0.76% |   2.069 ms | 0.76% |  31.921G |    440x |   2.083 ms | rel 3.70e-16 |   0.0000% (33) |
|          cbrt | Narrow |        uFP64_Exact | 66060288 |    440x |   2.035 ms | 0.43% |   2.011 ms | 0.43% |  32.856G |    440x |   2.014 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 66060288 |    178x |   2.317 ms | 0.06% |   2.293 ms | 0.03% |  28.816G |    229x |   2.301 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 66060288 |    446x |   1.961 ms | 0.40% |   1.937 ms | 0.40% |  34.098G |    446x |   1.936 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 66060288 |    708x |   2.182 ms | 0.39% |   2.158 ms | 0.40% |  30.609G |    708x |   2.165 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 66060288 |    472x |   2.191 ms | 0.37% |   2.167 ms | 0.37% |  30.487G |    472x |   2.162 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 66060288 |    360x |   2.519 ms | 0.32% |   2.495 ms | 0.32% |  26.479G |    360x |   2.489 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 66060288 |    498x |   2.429 ms | 0.47% |   2.405 ms | 0.48% |  27.464G |    498x |   2.408 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 66060288 |    598x |   2.793 ms | 0.41% |   2.769 ms | 0.41% |  23.853G |    598x |   2.775 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 66060288 |    404x |   2.569 ms | 0.34% |   2.545 ms | 0.34% |  25.953G |    404x |   2.538 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 66060288 |    356x |   2.879 ms | 0.04% |   2.855 ms | 0.02% |  23.140G |    356x |   2.852 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 66060288 |    610x |   2.072 ms | 0.67% |   2.047 ms | 0.68% |  32.267G |    610x |   2.052 ms | rel 4.19e-16 |  0.0002% (109) |
|          cosh | Narrow |        uFP64_Exact | 66060288 |    582x |   3.636 ms | 0.38% |   3.611 ms | 0.38% |  18.294G |    582x |   3.619 ms | rel 3.91e-16 |   0.0001% (57) |
|          tanh | Narrow |        uFP64_Exact | 66060288 |   1006x |   4.244 ms | 0.50% |   4.219 ms | 0.50% |  15.656G |   1006x |   4.230 ms | rel 2.49e-16 |  0.0002% (126) |
|         asinh | Narrow |        uFP64_Exact | 66060288 |    536x |   6.441 ms | 0.50% |   6.416 ms | 0.51% |  10.296G |    536x |   6.422 ms | rel 2.44e-16 |  0.0002% (122) |
|         acosh | Narrow |        uFP64_Exact | 66060288 |    392x |   7.382 ms | 0.09% |   7.357 ms | 0.09% |   8.979G |    392x |   7.361 ms | rel 3.55e-16 |  0.0002% (132) |
|         atanh | Narrow |        uFP64_Exact | 66060288 |    504x |   7.147 ms | 0.53% |   7.122 ms | 0.53% |   9.276G |    504x |   7.121 ms | rel 3.98e-16 |  0.0008% (521) |
|           erf | Narrow |        uFP64_Exact | 66060288 |    500x |   4.574 ms | 0.78% |   4.549 ms | 0.78% |  14.521G |    500x |   4.560 ms | rel 2.25e-16 |  0.0002% (129) |
|          erfc | Narrow |        uFP64_Exact | 66060288 |    540x |   4.983 ms | 0.86% |   4.959 ms | 0.87% |  13.322G |    540x |   4.973 ms | rel 2.34e-16 |  0.0015% (988) |
|         erfcx | Narrow |        uFP64_Exact | 66060288 |    470x |   3.986 ms | 0.66% |   3.961 ms | 0.67% |  16.677G |    470x |   3.970 ms | rel 3.57e-16 |   0.0000% (24) |
|        erfinv | Narrow |        uFP64_Exact | 66060288 |    800x |   4.934 ms | 0.35% |   4.910 ms | 0.35% |  13.455G |    800x |   4.917 ms | rel 4.54e-16 |    0.0000% (3) |
|       erfcinv | Narrow |        uFP64_Exact | 66060288 |    414x |   5.854 ms | 0.42% |   5.830 ms | 0.42% |  11.332G |    414x |   5.815 ms | rel 5.58e-16 |    0.0000% (2) |
|       normcdf | Narrow |        uFP64_Exact | 66060288 |    538x |   5.178 ms | 0.85% |   5.153 ms | 0.85% |  12.819G |    538x |   5.172 ms | rel 3.25e-16 |  0.0002% (122) |
|    normcdfinv | Narrow |        uFP64_Exact | 66060288 |    414x |   6.467 ms | 0.62% |   6.443 ms | 0.62% |  10.253G |    414x |   6.433 ms | rel 1.09e-13 |    0.0000% (6) |
|        lgamma | Narrow |        uFP64_Exact | 66060288 |    560x |  12.653 ms | 0.30% |  12.629 ms | 0.30% |   5.231G |    560x |  12.628 ms | rel 3.87e-16 |   0.0001% (77) |
|        tgamma | Narrow |        uFP64_Exact | 66060288 |    536x |   6.709 ms | 0.59% |   6.684 ms | 0.59% |   9.883G |    536x |   6.685 ms | rel 3.40e-16 |   0.0001% (50) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 66060288 |    510x |   3.479 ms | 0.54% |   3.454 ms | 0.54% |  19.123G |    510x |   3.448 ms | rel 2.08e-16 |    0.0000% (3) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 66060288 |    684x |   3.936 ms | 0.40% |   3.912 ms | 0.40% |  16.885G |    684x |   3.915 ms | rel 4.30e-16 |    0.0000% (5) |
|            j0 | Narrow |        uFP64_Exact | 66060288 |    466x |   4.511 ms | 0.48% |   4.486 ms | 0.48% |  14.724G |    466x |   4.492 ms | rel 5.91e-16 |   0.0000% (18) |
|            j1 | Narrow |        uFP64_Exact | 66060288 |    504x |   4.966 ms | 0.63% |   4.942 ms | 0.64% |  13.368G |    504x |   4.944 ms | rel 2.29e-16 |   0.0001% (46) |
|            y0 | Narrow |        uFP64_Exact | 66060288 |    430x |   6.363 ms | 0.62% |   6.338 ms | 0.63% |  10.422G |    430x |   6.349 ms | rel 4.94e-16 |   0.0001% (82) |
|            y1 | Narrow |        uFP64_Exact | 66060288 |    356x |   6.563 ms | 0.31% |   6.539 ms | 0.31% |  10.103G |    356x |   6.531 ms | rel 5.40e-16 |  0.0002% (140) |
|            jn | Narrow |        uFP64_Exact | 66060288 |    354x |  38.573 ms | 0.02% |  38.547 ms | 0.02% |   1.714G |    354x |  38.545 ms | rel 4.24e-16 |    0.0000% (9) |
|            yn | Narrow |        uFP64_Exact | 66060288 |    584x |  23.742 ms | 0.43% |  23.716 ms | 0.43% |   2.785G |    584x |  23.731 ms | rel 7.72e-16 |   0.0001% (37) |
|           log |   Wide |        uFP64_Exact | 66060288 |    396x |   5.206 ms | 0.54% |   5.182 ms | 0.54% |  12.749G |    396x |   5.174 ms |        0 ULP |  0.0008% (525) |
|          log2 |   Wide |        uFP64_Exact | 66060288 |    500x |   5.410 ms | 0.30% |   5.385 ms | 0.30% |  12.266G |    500x |   5.382 ms | rel 2.50e-14 |  0.0006% (422) |
|         log10 |   Wide |        uFP64_Exact | 66060288 |    510x |   5.604 ms | 0.34% |   5.579 ms | 0.34% |  11.840G |    510x |   5.578 ms | rel 2.68e-14 |  0.0010% (669) |
|         log1p |   Wide |        uFP64_Exact | 66060288 |    378x |   8.938 ms | 0.13% |   8.913 ms | 0.13% |   7.411G |    378x |   8.911 ms |        0 ULP |  0.0006% (387) |
|           exp |   Wide |        uFP64_Exact | 66060288 |    308x |   3.112 ms | 0.17% |   3.088 ms | 0.17% |  21.392G |    308x |   3.085 ms | rel 1.98e-16 |   0.0000% (24) |
|          exp2 |   Wide |        uFP64_Exact | 66060288 |    630x |   3.288 ms | 0.45% |   3.263 ms | 0.45% |  20.244G |    630x |   3.266 ms | rel 2.03e-16 |   0.0001% (56) |
|         exp10 |   Wide |        uFP64_Exact | 66060288 |    646x |   3.175 ms | 0.55% |   3.150 ms | 0.55% |  20.969G |    646x |   3.151 ms | rel 3.90e-16 |   0.0000% (16) |
|         expm1 |   Wide |        uFP64_Exact | 66060288 |    426x |   3.916 ms | 0.37% |   3.891 ms | 0.37% |  16.977G |    426x |   3.883 ms | rel 1.98e-16 |  0.0003% (189) |
|           sin |   Wide |        uFP64_Exact | 66060288 |    418x |   3.663 ms | 0.39% |   3.639 ms | 0.39% |  18.156G |    418x |   3.635 ms | rel 1.32e-15 | 0.0021% (1395) |
|           cos |   Wide |        uFP64_Exact | 66060288 |    446x |   3.537 ms | 0.43% |   3.512 ms | 0.43% |  18.809G |    446x |   3.509 ms | rel 2.84e-16 | 0.0021% (1379) |
|           tan |   Wide |        uFP64_Exact | 66060288 |    564x |   4.569 ms | 0.58% |   4.545 ms | 0.58% |  14.535G |    564x |   4.552 ms | rel 2.93e-16 | 0.0035% (2294) |
|        sincos |   Wide |        uFP64_Exact | 66060288 |    556x |   5.071 ms | 0.45% |   5.046 ms | 0.46% |  13.091G |    556x |   5.056 ms | rel 3.56e-16 | 0.0042% (2774) |
|         sinpi |   Wide |        uFP64_Exact | 66060288 |    506x |   3.495 ms | 0.29% |   3.471 ms | 0.29% |  19.035G |    506x |   3.468 ms | rel 6.21e-16 |  0.0002% (104) |
|         cospi |   Wide |        uFP64_Exact | 66060288 |    384x |   3.459 ms | 0.21% |   3.434 ms | 0.21% |  19.234G |    384x |   3.439 ms | rel 4.34e-16 |  0.0002% (117) |
|      sincospi |   Wide |        uFP64_Exact | 66060288 |    460x |   4.883 ms | 0.57% |   4.858 ms | 0.57% |  13.598G |    460x |   4.862 ms | rel 1.82e-15 |  0.0012% (808) |
|          atan |   Wide |        uFP64_Exact | 66060288 |    376x |   4.240 ms | 0.38% |   4.216 ms | 0.38% |  15.670G |    376x |   4.208 ms | rel 8.48e-16 |  0.0002% (158) |
|         atan2 |   Wide |        uFP64_Exact | 66060288 |    386x |   4.538 ms | 0.29% |   4.513 ms | 0.29% |  14.638G |    386x |   4.509 ms | rel 6.53e-16 |  0.0003% (223) |
|          asin |   Wide |        uFP64_Exact | 66060288 |    410x |   8.083 ms | 0.10% |   8.058 ms | 0.10% |   8.198G |    410x |   8.057 ms | rel 2.03e-15 |   0.0000% (15) |
|          acos |   Wide |        uFP64_Exact | 66060288 |    408x |   8.757 ms | 0.06% |   8.732 ms | 0.06% |   7.565G |    408x |   8.730 ms | rel 2.86e-16 |   0.0000% (16) |
|           pow |   Wide |        uFP64_Exact | 66060288 |    786x |  13.355 ms | 0.53% |  13.330 ms | 0.53% |   4.956G |    786x |  13.324 ms | rel 3.90e-16 | 0.0063% (4161) |
|          powi |   Wide |        uFP64_Exact | 66060288 |    356x |   2.309 ms | 0.46% |   2.284 ms | 0.46% |  28.920G |    356x |   2.291 ms | rel 6.62e-13 |   0.0001% (48) |
|          cbrt |   Wide |        uFP64_Exact | 66060288 |    538x |   2.105 ms | 0.62% |   2.082 ms | 0.62% |  31.737G |    538x |   2.088 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 66060288 |    512x |   2.408 ms | 0.34% |   2.383 ms | 0.34% |  27.716G |    512x |   2.390 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 66060288 |    450x |   2.136 ms | 0.41% |   2.112 ms | 0.41% |  31.279G |    450x |   2.104 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 66060288 |    440x |   2.447 ms | 0.05% |   2.423 ms | 0.04% |  27.269G |    440x |   2.420 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 66060288 |    324x |   2.467 ms | 0.06% |   2.443 ms | 0.05% |  27.038G |    324x |   2.441 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 66060288 |    306x |   2.813 ms | 0.06% |   2.789 ms | 0.03% |  23.688G |    306x |   2.786 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 66060288 |    332x |   2.753 ms | 0.06% |   2.729 ms | 0.05% |  24.210G |    332x |   2.726 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 66060288 |    320x |   3.125 ms | 0.05% |   3.101 ms | 0.03% |  21.301G |    320x |   3.099 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 66060288 |    462x |   3.480 ms | 0.02% |   3.456 ms | 0.01% |  19.113G |    462x |   3.454 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 66060288 |    386x |   3.798 ms | 0.04% |   3.774 ms | 0.01% |  17.506G |    386x |   3.771 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 66060288 |    370x |   5.475 ms | 0.20% |   5.451 ms | 0.20% |  12.120G |    370x |   5.447 ms | rel 4.23e-16 |   0.0001% (87) |
|          cosh |   Wide |        uFP64_Exact | 66060288 |    308x |   4.027 ms | 0.05% |   4.003 ms | 0.05% |  16.503G |    308x |   4.001 ms | rel 2.10e-16 |   0.0001% (47) |
|          tanh |   Wide |        uFP64_Exact | 66060288 |    414x |   5.160 ms | 0.29% |   5.136 ms | 0.29% |  12.863G |    414x |   5.134 ms | rel 6.44e-16 |   0.0001% (88) |
|         asinh |   Wide |        uFP64_Exact | 66060288 |    496x |   7.230 ms | 0.31% |   7.206 ms | 0.31% |   9.168G |    496x |   7.203 ms | rel 3.42e-15 |   0.0001% (56) |
|         acosh |   Wide |        uFP64_Exact | 66060288 |    394x |   8.007 ms | 0.46% |   7.982 ms | 0.46% |   8.276G |    394x |   7.990 ms | rel 3.73e-16 |  0.0002% (103) |
|         atanh |   Wide |        uFP64_Exact | 66060288 |    592x |   6.511 ms | 0.58% |   6.486 ms | 0.58% |  10.185G |    592x |   6.491 ms | rel 3.15e-15 |  0.0007% (473) |
|           erf |   Wide |        uFP64_Exact | 66060288 |    512x |   9.348 ms | 0.63% |   9.324 ms | 0.63% |   7.085G |    512x |   9.319 ms | rel 6.02e-16 |  0.0006% (380) |
|          erfc |   Wide |        uFP64_Exact | 66060288 |    590x |  10.142 ms | 0.40% |  10.118 ms | 0.40% |   6.529G |    590x |  10.116 ms | rel 3.59e-16 | 0.0016% (1061) |
|         erfcx |   Wide |        uFP64_Exact | 66060288 |    600x |  14.979 ms | 0.19% |  14.954 ms | 0.19% |   4.418G |    600x |  14.951 ms | rel 3.49e-16 |   0.0001% (88) |
|        erfinv |   Wide |        uFP64_Exact | 66060288 |    376x |  10.260 ms | 0.15% |  10.235 ms | 0.15% |   6.454G |    376x |  10.231 ms | rel 7.62e-15 |    0.0000% (7) |
|       erfcinv |   Wide |        uFP64_Exact | 66060288 |    338x |   9.458 ms | 0.02% |   9.434 ms | 0.01% |   7.002G |    338x |   9.431 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 66060288 |    572x |  11.773 ms | 0.20% |  11.749 ms | 0.20% |   5.623G |    572x |  11.747 ms | rel 2.20e-16 |  0.0005% (334) |
|    normcdfinv |   Wide |        uFP64_Exact | 66060288 |    380x |  11.653 ms | 0.29% |  11.628 ms | 0.29% |   5.681G |    380x |  11.626 ms | rel 1.39e-15 |    0.0000% (8) |
|        lgamma |   Wide |        uFP64_Exact | 66060288 |    498x |  30.154 ms | 0.29% |  30.129 ms | 0.29% |   2.193G |    498x |  30.114 ms | rel 4.29e-16 |  0.0002% (103) |
|        tgamma |   Wide |        uFP64_Exact | 66060288 |    409x |  36.670 ms | 0.27% |  36.644 ms | 0.27% |   1.803G |    409x |  36.610 ms | rel 3.42e-16 |  0.0002% (148) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 66060288 |    340x |  12.724 ms | 0.11% |  12.699 ms | 0.11% |   5.202G |    340x |  12.698 ms | rel 3.59e-16 |    0.0000% (8) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 66060288 |    402x |  12.959 ms | 0.02% |  12.935 ms | 0.01% |   5.107G |    402x |  12.933 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 66060288 |    516x |  15.993 ms | 0.15% |  15.968 ms | 0.15% |   4.137G |    516x |  15.963 ms | rel 1.15e-14 |  0.0005% (333) |
|            j1 |   Wide |        uFP64_Exact | 66060288 |    638x |  16.748 ms | 0.40% |  16.723 ms | 0.40% |   3.950G |    638x |  16.717 ms | rel 9.83e-13 |  0.0011% (736) |
|            y0 |   Wide |        uFP64_Exact | 66060288 |    695x |  21.584 ms | 0.49% |  21.559 ms | 0.49% |   3.064G |    695x |  21.555 ms | rel 2.01e-13 | 0.0022% (1425) |
|            y1 |   Wide |        uFP64_Exact | 66060288 |    638x |  18.287 ms | 0.28% |  18.262 ms | 0.28% |   3.617G |    638x |  18.254 ms | rel 1.41e-14 |  0.0006% (374) |
|            jn |   Wide |        uFP64_Exact | 66060288 |    140x | 107.240 ms | 0.12% | 107.213 ms | 0.12% | 616.161M |    140x | 107.184 ms | rel 4.62e-13 |  0.0006% (394) |
|            yn |   Wide |        uFP64_Exact | 66060288 |    269x |  55.788 ms | 0.18% |  55.762 ms | 0.18% |   1.185G |    269x |  55.744 ms | rel 6.55e-16 |  0.0003% (182) |
|           log | Narrow | uFP64_Exact_Native | 66060288 |    576x |   3.989 ms | 0.90% |   3.964 ms | 0.91% |  16.664G |    576x |   3.975 ms | rel 1.54e-16 |  0.0008% (528) |
|          log2 | Narrow | uFP64_Exact_Native | 66060288 |    540x |   4.179 ms | 0.84% |   4.155 ms | 0.84% |  15.901G |    540x |   4.160 ms | rel 4.11e-16 |  0.0008% (518) |
|         log10 | Narrow | uFP64_Exact_Native | 66060288 |    480x |   4.271 ms | 0.55% |   4.247 ms | 0.55% |  15.555G |    480x |   4.254 ms | rel 3.50e-16 |  0.0007% (474) |
|         log1p | Narrow | uFP64_Exact_Native | 66060288 |    500x |   4.947 ms | 0.64% |   4.923 ms | 0.65% |  13.420G |    500x |   4.932 ms | rel 2.87e-16 |  0.0008% (507) |
|           exp | Narrow | uFP64_Exact_Native | 66060288 |    542x |   2.825 ms | 0.84% |   2.801 ms | 0.84% |  23.587G |    542x |   2.806 ms | rel 2.70e-16 |   0.0001% (74) |
|          exp2 | Narrow | uFP64_Exact_Native | 66060288 |    512x |   2.991 ms | 0.27% |   2.966 ms | 0.27% |  22.271G |    512x |   2.975 ms | rel 3.17e-16 |   0.0001% (62) |
|         exp10 | Narrow | uFP64_Exact_Native | 66060288 |    422x |   2.950 ms | 0.43% |   2.926 ms | 0.43% |  22.579G |    422x |   2.936 ms | rel 2.72e-16 |   0.0001% (36) |
|         expm1 | Narrow | uFP64_Exact_Native | 66060288 |    538x |   3.239 ms | 0.36% |   3.214 ms | 0.35% |  20.552G |    538x |   3.217 ms | rel 3.48e-16 |  0.0004% (264) |
|           sin | Narrow | uFP64_Exact_Native | 66060288 |    364x |   3.154 ms | 0.40% |   3.129 ms | 0.40% |  21.110G |    364x |   3.136 ms | rel 2.38e-16 |   0.0001% (87) |
|           cos | Narrow | uFP64_Exact_Native | 66060288 |    322x |   2.818 ms | 0.61% |   2.793 ms | 0.62% |  23.649G |    322x |   2.801 ms | rel 2.58e-16 |   0.0001% (72) |
|           tan | Narrow | uFP64_Exact_Native | 66060288 |    490x |   3.790 ms | 0.57% |   3.765 ms | 0.57% |  17.544G |    490x |   3.771 ms | rel 2.04e-16 |  0.0002% (133) |
|        sincos | Narrow | uFP64_Exact_Native | 66060288 |    404x |   4.187 ms | 0.45% |   4.162 ms | 0.46% |  15.871G |    404x |   4.176 ms | rel 1.67e-16 |  0.0002% (159) |
|         sinpi | Narrow | uFP64_Exact_Native | 66060288 |    422x |   2.924 ms | 0.93% |   2.899 ms | 0.93% |  22.784G |    422x |   2.907 ms | rel 2.49e-16 |  0.0002% (114) |
|         cospi | Narrow | uFP64_Exact_Native | 66060288 |    510x |   3.417 ms | 0.51% |   3.392 ms | 0.51% |  19.475G |    510x |   3.401 ms | rel 7.60e-13 |  0.0002% (124) |
|      sincospi | Narrow | uFP64_Exact_Native | 66060288 |    482x |   4.504 ms | 0.69% |   4.480 ms | 0.69% |  14.746G |    482x |   4.491 ms | rel 2.65e-16 |  0.0011% (748) |
|          atan | Narrow | uFP64_Exact_Native | 66060288 |    530x |   3.639 ms | 0.66% |   3.614 ms | 0.66% |  18.278G |    530x |   3.621 ms | rel 2.47e-16 |  0.0004% (259) |
|         atan2 | Narrow | uFP64_Exact_Native | 66060288 |    344x |   3.963 ms | 0.91% |   3.939 ms | 0.92% |  16.771G |    344x |   3.941 ms | rel 3.14e-16 |  0.0004% (239) |
|          asin | Narrow | uFP64_Exact_Native | 66060288 |    374x |   7.762 ms | 0.45% |   7.738 ms | 0.46% |   8.538G |    374x |   7.751 ms | rel 4.11e-16 |    0.0000% (6) |
|          acos | Narrow | uFP64_Exact_Native | 66060288 |    378x |   7.044 ms | 0.47% |   7.020 ms | 0.47% |   9.410G |    378x |   7.028 ms | rel 2.18e-16 |   0.0000% (19) |
|           pow | Narrow | uFP64_Exact_Native | 66060288 |    840x |  10.522 ms | 1.10% |  10.497 ms | 1.10% |   6.293G |    840x |  10.507 ms | rel 2.99e-16 | 0.0062% (4100) |
|          powi | Narrow | uFP64_Exact_Native | 66060288 |    430x |   2.106 ms | 0.77% |   2.082 ms | 0.78% |  31.727G |    430x |   2.090 ms | rel 3.70e-16 |   0.0000% (33) |
|          cbrt | Narrow | uFP64_Exact_Native | 66060288 |    426x |   2.036 ms | 0.31% |   2.012 ms | 0.31% |  32.835G |    426x |   2.014 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 66060288 |    596x |   2.337 ms | 0.44% |   2.313 ms | 0.45% |  28.565G |    596x |   2.317 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 66060288 |     10x |   1.975 ms | 0.03% |   1.951 ms | 0.00% |  33.865G |    269x |   1.941 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 66060288 |    528x |   2.171 ms | 0.39% |   2.147 ms | 0.39% |  30.764G |    528x |   2.148 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 66060288 |    470x |   2.175 ms | 0.38% |   2.151 ms | 0.38% |  30.708G |    470x |   2.155 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 66060288 |    366x |   2.512 ms | 0.29% |   2.488 ms | 0.30% |  26.553G |    366x |   2.490 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 66060288 |    526x |   2.444 ms | 0.42% |   2.419 ms | 0.42% |  27.304G |    526x |   2.423 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 66060288 |    498x |   2.800 ms | 0.41% |   2.776 ms | 0.41% |  23.794G |    498x |   2.779 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 66060288 |    426x |   2.538 ms | 0.36% |   2.514 ms | 0.36% |  26.275G |    426x |   2.507 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 66060288 |    304x |   2.854 ms | 0.04% |   2.830 ms | 0.02% |  23.341G |    304x |   2.836 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 66060288 |    316x |   2.063 ms | 0.43% |   2.038 ms | 0.44% |  32.411G |    316x |   2.052 ms | rel 4.19e-16 |  0.0002% (109) |
|          cosh | Narrow | uFP64_Exact_Native | 66060288 |    396x |   3.660 ms | 0.46% |   3.636 ms | 0.47% |  18.171G |    396x |   3.642 ms | rel 3.91e-16 |   0.0001% (57) |
|          tanh | Narrow | uFP64_Exact_Native | 66060288 |    560x |   4.280 ms | 0.50% |   4.256 ms | 0.50% |  15.522G |    560x |   4.265 ms | rel 2.49e-16 |  0.0002% (126) |
|         asinh | Narrow | uFP64_Exact_Native | 66060288 |    460x |   6.449 ms | 0.43% |   6.424 ms | 0.43% |  10.283G |    460x |   6.431 ms | rel 2.44e-16 |  0.0002% (122) |
|         acosh | Narrow | uFP64_Exact_Native | 66060288 |    318x |   7.398 ms | 0.16% |   7.373 ms | 0.16% |   8.960G |    318x |   7.380 ms | rel 3.55e-16 |  0.0002% (132) |
|         atanh | Narrow | uFP64_Exact_Native | 66060288 |    590x |   7.130 ms | 0.57% |   7.105 ms | 0.57% |   9.298G |    590x |   7.104 ms | rel 3.98e-16 |  0.0008% (521) |
|           erf | Narrow | uFP64_Exact_Native | 66060288 |    460x |   4.594 ms | 0.67% |   4.569 ms | 0.67% |  14.459G |    460x |   4.580 ms | rel 2.25e-16 |  0.0002% (129) |
|          erfc | Narrow | uFP64_Exact_Native | 66060288 |    594x |   4.979 ms | 0.84% |   4.954 ms | 0.85% |  13.335G |    594x |   4.966 ms | rel 2.34e-16 |  0.0015% (988) |
|         erfcx | Narrow | uFP64_Exact_Native | 66060288 |    478x |   4.023 ms | 0.48% |   3.998 ms | 0.49% |  16.522G |    478x |   4.011 ms | rel 3.57e-16 |   0.0000% (24) |
|        erfinv | Narrow | uFP64_Exact_Native | 66060288 |    370x |   4.923 ms | 0.49% |   4.898 ms | 0.49% |  13.486G |    370x |   4.909 ms | rel 4.54e-16 |    0.0000% (3) |
|       erfcinv | Narrow | uFP64_Exact_Native | 66060288 |    386x |   5.890 ms | 0.43% |   5.866 ms | 0.43% |  11.262G |    386x |   5.849 ms | rel 5.58e-16 |    0.0000% (2) |
|       normcdf | Narrow | uFP64_Exact_Native | 66060288 |    490x |   5.164 ms | 0.82% |   5.139 ms | 0.82% |  12.854G |    490x |   5.153 ms | rel 3.25e-16 |  0.0002% (122) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 66060288 |    368x |   6.503 ms | 0.53% |   6.479 ms | 0.53% |  10.196G |    368x |   6.471 ms | rel 1.09e-13 |    0.0000% (6) |
|        lgamma | Narrow | uFP64_Exact_Native | 66060288 |    524x |  12.661 ms | 0.37% |  12.636 ms | 0.37% |   5.228G |    524x |  12.633 ms | rel 3.87e-16 |   0.0001% (77) |
|        tgamma | Narrow | uFP64_Exact_Native | 66060288 |    456x |   6.726 ms | 0.53% |   6.702 ms | 0.53% |   9.857G |    456x |   6.711 ms | rel 3.40e-16 |   0.0001% (50) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 66060288 |    384x |   3.473 ms | 0.23% |   3.449 ms | 0.23% |  19.156G |    384x |   3.453 ms | rel 2.08e-16 |    0.0000% (3) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 66060288 |    498x |   3.934 ms | 0.33% |   3.910 ms | 0.33% |  16.894G |    498x |   3.914 ms | rel 4.30e-16 |    0.0000% (5) |
|            j0 | Narrow | uFP64_Exact_Native | 66060288 |    614x |   4.510 ms | 0.46% |   4.486 ms | 0.46% |  14.727G |    614x |   4.491 ms | rel 5.91e-16 |   0.0000% (18) |
|            j1 | Narrow | uFP64_Exact_Native | 66060288 |    734x |   4.953 ms | 0.46% |   4.928 ms | 0.46% |  13.404G |    734x |   4.932 ms | rel 2.29e-16 |   0.0001% (46) |
|            y0 | Narrow | uFP64_Exact_Native | 66060288 |    546x |   6.373 ms | 0.65% |   6.349 ms | 0.65% |  10.405G |    546x |   6.353 ms | rel 4.94e-16 |   0.0001% (82) |
|            y1 | Narrow | uFP64_Exact_Native | 66060288 |    346x |   6.559 ms | 0.20% |   6.535 ms | 0.20% |  10.109G |    346x |   6.533 ms | rel 5.40e-16 |  0.0002% (140) |
|            jn | Narrow | uFP64_Exact_Native | 66060288 |    389x |  38.619 ms | 0.01% |  38.594 ms | 0.01% |   1.712G |    389x |  38.591 ms | rel 4.24e-16 |    0.0000% (9) |
|            yn | Narrow | uFP64_Exact_Native | 66060288 |    504x |  23.641 ms | 0.39% |  23.614 ms | 0.37% |   2.797G |    504x |  23.628 ms | rel 7.72e-16 |   0.0001% (37) |
|           log |   Wide | uFP64_Exact_Native | 66060288 |    390x |   5.216 ms | 0.51% |   5.192 ms | 0.51% |  12.725G |    390x |   5.181 ms |        0 ULP |  0.0008% (525) |
|          log2 |   Wide | uFP64_Exact_Native | 66060288 |    428x |   5.377 ms | 0.31% |   5.353 ms | 0.31% |  12.341G |    428x |   5.362 ms | rel 2.50e-14 |  0.0006% (422) |
|         log10 |   Wide | uFP64_Exact_Native | 66060288 |    392x |   5.588 ms | 0.45% |   5.563 ms | 0.45% |  11.875G |    392x |   5.566 ms | rel 2.68e-14 |  0.0010% (669) |
|         log1p |   Wide | uFP64_Exact_Native | 66060288 |    420x |   8.960 ms | 0.13% |   8.935 ms | 0.13% |   7.393G |    420x |   8.933 ms |        0 ULP |  0.0006% (387) |
|           exp |   Wide | uFP64_Exact_Native | 66060288 |    366x |   3.089 ms | 0.15% |   3.065 ms | 0.15% |  21.552G |    366x |   3.062 ms | rel 1.98e-16 |   0.0000% (24) |
|          exp2 |   Wide | uFP64_Exact_Native | 66060288 |    458x |   3.261 ms | 0.47% |   3.237 ms | 0.47% |  20.407G |    458x |   3.244 ms | rel 2.03e-16 |   0.0001% (56) |
|         exp10 |   Wide | uFP64_Exact_Native | 66060288 |    488x |   3.161 ms | 0.30% |   3.137 ms | 0.30% |  21.061G |    488x |   3.140 ms | rel 3.90e-16 |   0.0000% (16) |
|         expm1 |   Wide | uFP64_Exact_Native | 66060288 |    380x |   3.921 ms | 0.38% |   3.897 ms | 0.38% |  16.953G |    380x |   3.888 ms | rel 1.98e-16 |  0.0003% (189) |
|           sin |   Wide | uFP64_Exact_Native | 66060288 |    438x |   3.646 ms | 0.36% |   3.621 ms | 0.36% |  18.242G |    438x |   3.618 ms | rel 1.32e-15 | 0.0021% (1395) |
|           cos |   Wide | uFP64_Exact_Native | 66060288 |    516x |   3.536 ms | 0.40% |   3.511 ms | 0.40% |  18.813G |    516x |   3.510 ms | rel 2.84e-16 | 0.0021% (1379) |
|           tan |   Wide | uFP64_Exact_Native | 66060288 |    600x |   4.563 ms | 0.60% |   4.538 ms | 0.60% |  14.557G |    600x |   4.541 ms | rel 2.93e-16 | 0.0035% (2294) |
|        sincos |   Wide | uFP64_Exact_Native | 66060288 |    594x |   5.087 ms | 0.49% |   5.063 ms | 0.49% |  13.048G |    594x |   5.062 ms | rel 3.56e-16 | 0.0042% (2774) |
|         sinpi |   Wide | uFP64_Exact_Native | 66060288 |    394x |   3.479 ms | 0.27% |   3.455 ms | 0.27% |  19.123G |    394x |   3.452 ms | rel 6.21e-16 |  0.0002% (104) |
|         cospi |   Wide | uFP64_Exact_Native | 66060288 |    444x |   3.475 ms | 0.21% |   3.450 ms | 0.21% |  19.147G |    444x |   3.448 ms | rel 4.34e-16 |  0.0002% (117) |
|      sincospi |   Wide | uFP64_Exact_Native | 66060288 |    556x |   4.899 ms | 0.53% |   4.875 ms | 0.53% |  13.551G |    556x |   4.877 ms | rel 1.82e-15 |  0.0012% (808) |
|          atan |   Wide | uFP64_Exact_Native | 66060288 |    344x |   4.237 ms | 0.31% |   4.213 ms | 0.32% |  15.680G |    344x |   4.208 ms | rel 8.48e-16 |  0.0002% (158) |
|         atan2 |   Wide | uFP64_Exact_Native | 66060288 |    434x |   4.517 ms | 0.28% |   4.492 ms | 0.28% |  14.705G |    434x |   4.491 ms | rel 6.53e-16 |  0.0003% (223) |
|          asin |   Wide | uFP64_Exact_Native | 66060288 |    376x |   8.060 ms | 0.13% |   8.036 ms | 0.13% |   8.221G |    376x |   8.034 ms | rel 2.03e-15 |   0.0000% (15) |
|          acos |   Wide | uFP64_Exact_Native | 66060288 |    412x |   8.745 ms | 0.06% |   8.721 ms | 0.06% |   7.575G |    412x |   8.719 ms | rel 2.86e-16 |   0.0000% (16) |
|           pow |   Wide | uFP64_Exact_Native | 66060288 |    688x |  13.333 ms | 0.54% |  13.309 ms | 0.54% |   4.964G |    688x |  13.306 ms | rel 3.90e-16 | 0.0063% (4161) |
|          powi |   Wide | uFP64_Exact_Native | 66060288 |    402x |   2.324 ms | 0.43% |   2.300 ms | 0.43% |  28.726G |    402x |   2.304 ms | rel 6.62e-13 |   0.0001% (48) |
|          cbrt |   Wide | uFP64_Exact_Native | 66060288 |    564x |   2.118 ms | 0.38% |   2.094 ms | 0.38% |  31.554G |    564x |   2.096 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 66060288 |    440x |   2.416 ms | 0.28% |   2.391 ms | 0.28% |  27.626G |    440x |   2.398 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 66060288 |    478x |   2.127 ms | 0.40% |   2.103 ms | 0.41% |  31.410G |    478x |   2.096 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 66060288 |    302x |   2.439 ms | 0.06% |   2.415 ms | 0.03% |  27.357G |    302x |   2.412 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 66060288 |    310x |   2.474 ms | 0.07% |   2.450 ms | 0.05% |  26.962G |    310x |   2.448 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 66060288 |    382x |   2.820 ms | 0.06% |   2.796 ms | 0.04% |  23.625G |    382x |   2.794 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 66060288 |    410x |   2.746 ms | 0.05% |   2.722 ms | 0.04% |  24.269G |    410x |   2.720 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 66060288 |    304x |   3.113 ms | 0.05% |   3.089 ms | 0.04% |  21.388G |    304x |   3.086 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 66060288 |    432x |   3.506 ms | 0.03% |   3.482 ms | 0.02% |  18.971G |    432x |   3.480 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 66060288 |    388x |   3.829 ms | 0.03% |   3.805 ms | 0.01% |  17.362G |    388x |   3.802 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 66060288 |    354x |   5.485 ms | 0.15% |   5.461 ms | 0.15% |  12.097G |    354x |   5.459 ms | rel 4.23e-16 |   0.0001% (87) |
|          cosh |   Wide | uFP64_Exact_Native | 66060288 |    392x |   4.030 ms | 0.05% |   4.006 ms | 0.05% |  16.490G |    392x |   4.004 ms | rel 2.10e-16 |   0.0001% (47) |
|          tanh |   Wide | uFP64_Exact_Native | 66060288 |    376x |   5.183 ms | 0.27% |   5.158 ms | 0.27% |  12.806G |    376x |   5.153 ms | rel 6.44e-16 |   0.0001% (88) |
|         asinh |   Wide | uFP64_Exact_Native | 66060288 |    404x |   7.228 ms | 0.34% |   7.203 ms | 0.35% |   9.171G |    404x |   7.216 ms | rel 3.42e-15 |   0.0001% (56) |
|         acosh |   Wide | uFP64_Exact_Native | 66060288 |    434x |   7.999 ms | 0.42% |   7.975 ms | 0.42% |   8.283G |    434x |   7.984 ms | rel 3.73e-16 |  0.0002% (103) |
|         atanh |   Wide | uFP64_Exact_Native | 66060288 |    538x |   6.506 ms | 0.56% |   6.481 ms | 0.57% |  10.192G |    538x |   6.488 ms | rel 3.15e-15 |  0.0007% (473) |
|           erf |   Wide | uFP64_Exact_Native | 66060288 |    464x |   9.320 ms | 0.65% |   9.295 ms | 0.65% |   7.107G |    464x |   9.294 ms | rel 6.02e-16 |  0.0006% (380) |
|          erfc |   Wide | uFP64_Exact_Native | 66060288 |    684x |  10.145 ms | 0.39% |  10.120 ms | 0.39% |   6.528G |    684x |  10.115 ms | rel 3.59e-16 | 0.0016% (1061) |
|         erfcx |   Wide | uFP64_Exact_Native | 66060288 |    434x |  15.030 ms | 0.14% |  15.006 ms | 0.14% |   4.402G |    434x |  15.001 ms | rel 3.49e-16 |   0.0001% (88) |
|        erfinv |   Wide | uFP64_Exact_Native | 66060288 |    432x |  10.254 ms | 0.07% |  10.229 ms | 0.07% |   6.458G |    432x |  10.229 ms | rel 7.62e-15 |    0.0000% (7) |
|       erfcinv |   Wide | uFP64_Exact_Native | 66060288 |    952x |   9.441 ms | 0.33% |   9.417 ms | 0.34% |   7.015G |    952x |   9.427 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 66060288 |    406x |  11.775 ms | 0.26% |  11.751 ms | 0.26% |   5.622G |    406x |  11.743 ms | rel 2.20e-16 |  0.0005% (334) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 66060288 |    414x |  11.607 ms | 0.28% |  11.582 ms | 0.28% |   5.704G |    414x |  11.578 ms | rel 1.39e-15 |    0.0000% (8) |
|        lgamma |   Wide | uFP64_Exact_Native | 66060288 |    497x |  30.164 ms | 0.27% |  30.138 ms | 0.27% |   2.192G |    497x |  30.126 ms | rel 4.29e-16 |  0.0002% (103) |
|        tgamma |   Wide | uFP64_Exact_Native | 66060288 |    409x |  36.721 ms | 0.28% |  36.695 ms | 0.28% |   1.800G |    409x |  36.686 ms | rel 3.42e-16 |  0.0002% (148) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 66060288 |    406x |  12.695 ms | 0.05% |  12.670 ms | 0.05% |   5.214G |    406x |  12.668 ms | rel 3.59e-16 |    0.0000% (8) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 66060288 |    360x |  12.959 ms | 0.01% |  12.934 ms | 0.01% |   5.107G |    360x |  12.932 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 66060288 |    416x |  16.044 ms | 0.13% |  16.019 ms | 0.13% |   4.124G |    416x |  16.016 ms | rel 1.15e-14 |  0.0005% (333) |
|            j1 |   Wide | uFP64_Exact_Native | 66060288 |    644x |  16.760 ms | 0.41% |  16.735 ms | 0.41% |   3.947G |    644x |  16.729 ms | rel 9.83e-13 |  0.0011% (736) |
|            y0 |   Wide | uFP64_Exact_Native | 66060288 |    691x |  21.692 ms | 0.51% |  21.667 ms | 0.51% |   3.049G |    691x |  21.663 ms | rel 2.01e-13 | 0.0022% (1425) |
|            y1 |   Wide | uFP64_Exact_Native | 66060288 |    646x |  18.384 ms | 0.27% |  18.359 ms | 0.27% |   3.598G |    646x |  18.355 ms | rel 1.41e-14 |  0.0006% (374) |
|            jn |   Wide | uFP64_Exact_Native | 66060288 |    140x | 107.324 ms | 0.11% | 107.297 ms | 0.11% | 615.679M |    140x | 107.245 ms | rel 4.62e-13 |  0.0006% (394) |
|            yn |   Wide | uFP64_Exact_Native | 66060288 |    268x |  56.143 ms | 0.18% |  56.117 ms | 0.18% |   1.177G |    268x |  56.089 ms | rel 6.55e-16 |  0.0003% (182) |
|           log | Narrow |         uFP64_Fast | 66060288 |    302x |   2.200 ms | 0.06% |   2.176 ms | 0.03% |  30.363G |    302x |   2.173 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 66060288 |    628x |   2.193 ms | 0.06% |   2.169 ms | 0.02% |  30.457G |    628x |   2.170 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 66060288 |    474x |   2.282 ms | 0.05% |   2.258 ms | 0.03% |  29.254G |    474x |   2.259 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 66060288 |    362x |   2.282 ms | 0.33% |   2.258 ms | 0.33% |  29.253G |    362x |   2.270 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 66060288 |    336x |   2.071 ms | 0.03% |   2.047 ms | 0.02% |  32.273G |    336x |   2.044 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 66060288 |    354x |   2.092 ms | 0.07% |   2.068 ms | 0.03% |  31.946G |    354x |   2.065 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 66060288 |    382x |   2.277 ms | 0.05% |   2.253 ms | 0.02% |  29.323G |    382x |   2.250 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 66060288 |    378x |   2.133 ms | 0.03% |   2.110 ms | 0.02% |  31.314G |    378x |   2.107 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 66060288 |    346x |   1.766 ms | 0.07% |   1.742 ms | 0.03% |  37.913G |    346x |   1.740 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 66060288 |    300x |   1.757 ms | 0.08% |   1.733 ms | 0.03% |  38.128G |    303x |   1.730 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 66060288 |    308x |   2.805 ms | 0.04% |   2.781 ms | 0.02% |  23.753G |    308x |   2.788 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 66060288 |    444x |   2.626 ms | 0.39% |   2.602 ms | 0.39% |  25.386G |    444x |   2.617 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 66060288 |    964x |   5.920 ms | 0.44% |   5.895 ms | 0.44% |  11.206G |    964x |   5.902 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 66060288 |    396x |   6.081 ms | 0.42% |   6.057 ms | 0.42% |  10.907G |    396x |   6.058 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 66060288 |    514x |   6.275 ms | 0.40% |   6.251 ms | 0.41% |  10.568G |    514x |   6.257 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 66060288 |    322x |   4.236 ms | 0.23% |   4.212 ms | 0.23% |  15.684G |    322x |   4.207 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 66060288 |    428x |   3.566 ms | 0.03% |   3.542 ms | 0.02% |  18.651G |    428x |   3.539 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 66060288 |    322x |   5.259 ms | 0.02% |   5.234 ms | 0.01% |  12.620G |    322x |   5.232 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 66060288 |    308x |   5.311 ms | 0.03% |   5.287 ms | 0.01% |  12.495G |    308x |   5.285 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 66060288 |    704x |   6.249 ms | 0.45% |   6.225 ms | 0.45% |  10.612G |    704x |   6.230 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 66060288 |    318x | 850.112 us | 0.14% | 826.368 us | 0.07% |  79.941G |    633x | 823.615 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 66060288 |    782x |   1.552 ms | 0.42% |   1.528 ms | 0.42% |  43.221G |    782x |   1.534 ms | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 66060288 |    484x |   1.728 ms | 0.57% |   1.704 ms | 0.57% |  38.760G |    484x |   1.701 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 66060288 |     10x |   1.381 ms | 0.09% |   1.355 ms | 0.00% |  48.762G |    387x |   1.352 ms | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 66060288 |    512x |   1.566 ms | 0.41% |   1.542 ms | 0.41% |  42.838G |    512x |   1.543 ms | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 66060288 |    508x |   1.465 ms | 0.09% |   1.441 ms | 0.04% |  45.845G |    508x |   1.445 ms | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 66060288 |     60x |   1.711 ms | 0.06% |   1.687 ms | 0.02% |  39.170G |    311x |   1.675 ms | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 66060288 |    594x |   1.794 ms | 0.38% |   1.770 ms | 0.38% |  37.322G |    594x |   1.771 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 66060288 |    302x |   2.021 ms | 0.05% |   1.997 ms | 0.02% |  33.086G |    302x |   2.003 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 66060288 |    340x |   2.273 ms | 0.06% |   2.249 ms | 0.03% |  29.376G |    340x |   2.246 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 66060288 |    334x |   2.597 ms | 0.03% |   2.573 ms | 0.02% |  25.670G |    334x |   2.571 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 66060288 |    432x |   1.352 ms | 0.43% |   1.328 ms | 0.44% |  49.736G |    432x |   1.331 ms | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 66060288 |    112x |   1.340 ms | 0.26% |   1.316 ms | 0.21% |  50.217G |    399x |   1.310 ms | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 66060288 |    378x |   2.368 ms | 0.37% |   2.344 ms | 0.37% |  28.181G |    378x |   2.353 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 66060288 |    932x |   3.885 ms | 0.47% |   3.861 ms | 0.47% |  17.109G |    932x |   3.868 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 66060288 |    566x |   4.364 ms | 0.46% |   4.340 ms | 0.46% |  15.222G |    566x |   4.339 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 66060288 |    670x |   3.935 ms | 0.42% |   3.911 ms | 0.42% |  16.892G |    670x |   3.913 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 66060288 |    390x |   2.428 ms | 0.33% |   2.404 ms | 0.33% |  27.482G |    390x |   2.405 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 66060288 |     10x |   2.555 ms | 0.04% |   2.530 ms | 0.00% |  26.108G |    207x |   2.558 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 66060288 |    460x |   4.222 ms | 0.43% |   4.198 ms | 0.43% |  15.735G |    460x |   4.201 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 66060288 |    454x |  15.543 ms | 0.42% |  15.518 ms | 0.43% |   4.257G |    454x |  15.521 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 66060288 |    414x |  18.099 ms | 0.44% |  18.074 ms | 0.44% |   3.655G |    414x |  18.082 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 66060288 |    348x |   4.389 ms | 0.33% |   4.365 ms | 0.33% |  15.134G |    348x |   4.362 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 66060288 |    754x |   4.694 ms | 0.53% |   4.669 ms | 0.53% |  14.147G |    754x |   4.673 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 66060288 |    304x |  12.784 ms | 0.39% |  12.760 ms | 0.39% |   5.177G |    304x |  12.746 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 66060288 |    304x |   7.779 ms | 0.02% |   7.754 ms | 0.01% |   8.519G |    304x |   7.752 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 66060288 |    744x |   3.355 ms | 0.39% |   3.331 ms | 0.39% |  19.831G |    744x |   3.341 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 66060288 |    464x |   3.822 ms | 0.40% |   3.798 ms | 0.40% |  17.395G |    464x |   3.799 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 66060288 |    618x |   4.363 ms | 0.41% |   4.339 ms | 0.41% |  15.225G |    618x |   4.343 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 66060288 |    366x |   4.749 ms | 0.26% |   4.725 ms | 0.26% |  13.981G |    366x |   4.725 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 66060288 |    662x |   5.976 ms | 0.36% |   5.952 ms | 0.36% |  11.099G |    662x |   5.957 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 66060288 |    686x |   5.994 ms | 0.21% |   5.970 ms | 0.21% |  11.066G |    686x |   5.970 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 66060288 |    332x |  38.471 ms | 0.12% |  38.446 ms | 0.12% |   1.718G |    332x |  38.438 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 66060288 |    584x |  23.057 ms | 0.45% |  23.032 ms | 0.45% |   2.868G |    584x |  23.045 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 66060288 |    448x |   2.405 ms | 1.13% |   2.381 ms | 1.14% |  27.742G |    448x |   2.367 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 66060288 |    368x |   2.386 ms | 0.89% |   2.361 ms | 0.91% |  27.977G |    368x |   2.368 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 66060288 |    686x |   2.463 ms | 0.92% |   2.438 ms | 0.93% |  27.091G |    686x |   2.443 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 66060288 |    302x |   4.134 ms | 0.13% |   4.109 ms | 0.13% |  16.076G |    302x |   4.106 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 66060288 |    308x |   2.265 ms | 0.06% |   2.240 ms | 0.02% |  29.488G |    308x |   2.237 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 66060288 |    274x |   2.275 ms | 0.05% |   2.250 ms | 0.02% |  29.357G |    274x |   2.247 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 66060288 |    300x |   2.455 ms | 0.06% |   2.430 ms | 0.02% |  27.180G |    300x |   2.427 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 66060288 |    772x |   3.959 ms | 0.04% |   3.935 ms | 0.03% |  16.789G |    772x |   3.932 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 66060288 |    528x |   5.131 ms | 0.04% |   5.107 ms | 0.04% |  12.936G |    528x |   5.104 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 66060288 |    356x |   5.059 ms | 0.03% |   5.035 ms | 0.03% |  13.120G |    356x |   5.032 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 66060288 |    348x |   5.800 ms | 0.03% |   5.776 ms | 0.02% |  11.438G |    348x |   5.772 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 66060288 |    342x |   5.406 ms | 0.04% |   5.381 ms | 0.03% |  12.276G |    342x |   5.379 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 66060288 |    452x |   5.121 ms | 0.55% |   5.097 ms | 0.56% |  12.960G |    452x |   5.099 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 66060288 |    498x |   5.118 ms | 0.27% |   5.093 ms | 0.27% |  12.970G |    498x |   5.094 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 66060288 |   1040x |   5.430 ms | 0.13% |   5.406 ms | 0.13% |  12.220G |   1040x |   5.418 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 66060288 |    362x |   4.441 ms | 0.35% |   4.417 ms | 0.35% |  14.955G |    362x |   4.408 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 66060288 |    408x |   5.083 ms | 0.06% |   5.059 ms | 0.06% |  13.058G |    408x |   5.057 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 66060288 |     10x |   5.191 ms | 0.02% |   5.166 ms | 0.00% |  12.787G |    101x |   5.163 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 66060288 |    306x |   7.744 ms | 0.02% |   7.720 ms | 0.01% |   8.557G |    306x |   7.718 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 66060288 |    308x |   6.957 ms | 0.02% |   6.933 ms | 0.01% |   9.528G |    308x |   6.930 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 66060288 |    380x | 939.437 us | 0.16% | 915.399 us | 0.06% |  72.166G |    571x | 913.903 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 66060288 |    482x |   1.662 ms | 0.43% |   1.638 ms | 0.42% |  40.329G |    482x |   1.635 ms | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 66060288 |    356x |   1.821 ms | 0.34% |   1.797 ms | 0.33% |  36.757G |    356x |   1.792 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 66060288 |    374x |   1.349 ms | 0.33% |   1.325 ms | 0.33% |  49.859G |    395x |   1.331 ms | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 66060288 |    466x |   1.835 ms | 0.39% |   1.811 ms | 0.39% |  36.475G |    466x |   1.804 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 66060288 |    328x |   1.912 ms | 0.06% |   1.888 ms | 0.03% |  34.996G |    328x |   1.885 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 66060288 |    826x |   2.335 ms | 0.05% |   2.311 ms | 0.02% |  28.586G |    826x |   2.309 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 66060288 |     10x |   2.239 ms | 0.03% |   2.215 ms | 0.00% |  29.825G |    236x |   2.213 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 66060288 |    346x |   2.653 ms | 0.05% |   2.629 ms | 0.02% |  25.127G |    346x |   2.627 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 66060288 |    378x |   3.273 ms | 0.03% |   3.248 ms | 0.02% |  20.338G |    378x |   3.246 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 66060288 |    354x |   3.600 ms | 0.03% |   3.575 ms | 0.01% |  18.478G |    354x |   3.572 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 66060288 |    530x |   3.842 ms | 0.26% |   3.818 ms | 0.26% |  17.303G |    530x |   3.817 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 66060288 |    308x |   3.756 ms | 0.07% |   3.731 ms | 0.06% |  17.705G |    308x |   3.727 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 66060288 |    346x |   2.588 ms | 0.28% |   2.564 ms | 0.29% |  25.763G |    346x |   2.562 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 66060288 |    310x |   5.972 ms | 0.02% |   5.948 ms | 0.01% |  11.107G |    310x |   5.945 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 66060288 |    334x |   6.496 ms | 0.02% |   6.471 ms | 0.01% |  10.208G |    334x |   6.468 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 66060288 |    308x |   3.865 ms | 0.03% |   3.841 ms | 0.02% |  17.199G |    308x |   3.838 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 66060288 |    420x |  11.452 ms | 0.01% |  11.427 ms | 0.01% |   5.781G |    420x |  11.425 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 66060288 |    378x |  13.707 ms | 0.02% |  13.682 ms | 0.02% |   4.828G |    378x |  13.680 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 66060288 |    420x |   9.438 ms | 0.11% |   9.414 ms | 0.11% |   7.017G |    420x |   9.412 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 66060288 |    301x |  49.960 ms | 0.11% |  49.934 ms | 0.11% |   1.323G |    301x |  49.927 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 66060288 |    301x |  49.816 ms | 0.11% |  49.791 ms | 0.11% |   1.327G |    301x |  49.781 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 66060288 |    562x |  22.415 ms | 0.18% |  22.390 ms | 0.18% |   2.950G |    562x |  22.381 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 66060288 |    478x |   9.255 ms | 0.02% |   9.230 ms | 0.01% |   7.157G |    478x |   9.244 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 66060288 |    364x |  24.015 ms | 0.15% |  23.990 ms | 0.15% |   2.754G |    364x |  23.981 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 66060288 |    454x |  33.069 ms | 0.09% |  33.043 ms | 0.09% |   1.999G |    454x |  33.036 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 66060288 |    522x |  11.943 ms | 0.01% |  11.919 ms | 0.01% |   5.542G |    522x |  11.917 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 66060288 |    320x |  12.281 ms | 0.01% |  12.256 ms | 0.01% |   5.390G |    320x |  12.254 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 66060288 |    346x |  15.039 ms | 0.04% |  15.014 ms | 0.04% |   4.400G |    346x |  15.011 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 66060288 |    358x |  15.239 ms | 0.03% |  15.215 ms | 0.03% |   4.342G |    358x |  15.211 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 66060288 |    330x |  16.871 ms | 0.03% |  16.846 ms | 0.03% |   3.921G |    330x |  16.843 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 66060288 |    350x |  17.135 ms | 0.03% |  17.111 ms | 0.03% |   3.861G |    350x |  17.107 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 66060288 |    192x |  78.241 ms | 0.25% |  78.215 ms | 0.25% | 844.600M |    192x |  78.191 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 66060288 |    363x |  41.353 ms | 0.30% |  41.328 ms | 0.30% |   1.598G |    363x |  41.343 ms | rel 4.70e-15 |              - |
