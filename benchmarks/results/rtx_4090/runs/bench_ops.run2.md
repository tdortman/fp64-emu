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
Run:  [1/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.652324ms GPU, 1.677803ms CPU, 0.54s total GPU, 0.58s total wall, 328x 
Pass: Batch: 1.652424ms GPU, 0.54s total GPU, 0.54s total wall, 328x
Run:  [2/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.189926ms GPU, 1.214364ms CPU, 0.55s total GPU, 0.60s total wall, 464x 
Pass: Batch: 1.188281ms GPU, 0.55s total GPU, 0.55s total wall, 464x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.424062ms GPU, 2.448985ms CPU, 0.88s total GPU, 0.92s total wall, 362x 
Pass: Batch: 2.427324ms GPU, 0.88s total GPU, 0.88s total wall, 362x
Run:  [4/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.481850ms GPU, 1.506169ms CPU, 0.55s total GPU, 0.59s total wall, 372x 
Pass: Batch: 1.480671ms GPU, 0.55s total GPU, 0.55s total wall, 372x
Run:  [5/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.077728ms GPU, 0.102532ms CPU, 0.03s total GPU, 0.07s total wall, 390x 
Pass: Batch: 0.075413ms GPU, 1.44s total GPU, 1.44s total wall, 19035x
Run:  [6/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.506983ms GPU, 0.531306ms CPU, 0.33s total GPU, 0.40s total wall, 656x 
Pass: Batch: 0.512277ms GPU, 0.53s total GPU, 0.53s total wall, 1025x
Run:  [7/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.665654ms GPU, 2.689989ms CPU, 0.92s total GPU, 0.96s total wall, 346x 
Pass: Batch: 2.659358ms GPU, 0.92s total GPU, 0.92s total wall, 346x
Run:  [8/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.185160ms GPU, 2.210585ms CPU, 1.01s total GPU, 1.06s total wall, 462x 
Pass: Batch: 2.183766ms GPU, 1.01s total GPU, 1.01s total wall, 462x
Run:  [9/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.003114ms GPU, 1.026944ms CPU, 0.40s total GPU, 0.44s total wall, 396x 
Pass: Batch: 1.010032ms GPU, 0.53s total GPU, 0.53s total wall, 521x
Run:  [10/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.996832ms GPU, 1.021150ms CPU, 0.66s total GPU, 0.74s total wall, 666x 
Pass: Batch: 1.003715ms GPU, 0.67s total GPU, 0.67s total wall, 666x
Run:  [11/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.586113ms GPU, 0.610066ms CPU, 0.35s total GPU, 0.42s total wall, 604x 
Pass: Batch: 0.584050ms GPU, 0.52s total GPU, 0.52s total wall, 895x
Run:  [12/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.778714ms GPU, 0.803131ms CPU, 0.43s total GPU, 0.49s total wall, 546x 
Pass: Batch: 0.775633ms GPU, 0.52s total GPU, 0.52s total wall, 671x
Run:  [13/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.893024ms GPU, 0.916747ms CPU, 0.37s total GPU, 0.42s total wall, 416x 
Pass: Batch: 0.924601ms GPU, 0.52s total GPU, 0.52s total wall, 565x
Run:  [14/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.233279ms GPU, 0.257531ms CPU, 0.15s total GPU, 0.21s total wall, 624x 
Pass: Batch: 0.229615ms GPU, 0.50s total GPU, 0.50s total wall, 2178x
Run:  [15/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.408187ms GPU, 0.432680ms CPU, 0.14s total GPU, 0.18s total wall, 354x 
Pass: Batch: 0.423020ms GPU, 0.54s total GPU, 0.54s total wall, 1278x
Run:  [16/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.368482ms GPU, 1.393535ms CPU, 0.51s total GPU, 0.55s total wall, 372x 
Pass: Batch: 1.360763ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [17/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.872706ms GPU, 0.902376ms CPU, 0.47s total GPU, 0.54s total wall, 538x 
Pass: Batch: 0.885435ms GPU, 0.53s total GPU, 0.53s total wall, 598x
Run:  [18/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.435614ms GPU, 0.459934ms CPU, 0.18s total GPU, 0.23s total wall, 422x 
Pass: Batch: 0.439390ms GPU, 0.53s total GPU, 0.53s total wall, 1200x
Run:  [19/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.994442ms GPU, 2.018100ms CPU, 0.66s total GPU, 0.69s total wall, 330x 
Pass: Batch: 1.988540ms GPU, 0.66s total GPU, 0.66s total wall, 330x
Run:  [20/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.800056ms GPU, 0.824350ms CPU, 0.34s total GPU, 0.39s total wall, 426x 
Pass: Batch: 0.809564ms GPU, 0.53s total GPU, 0.53s total wall, 653x
Run:  [21/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.381529ms GPU, 0.415917ms CPU, 0.20s total GPU, 0.26s total wall, 526x 
Pass: Batch: 0.377176ms GPU, 0.52s total GPU, 0.52s total wall, 1370x
Run:  [22/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.303396ms GPU, 0.329375ms CPU, 0.11s total GPU, 0.14s total wall, 350x 
Pass: Batch: 0.308063ms GPU, 0.53s total GPU, 0.53s total wall, 1713x
Run:  [23/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.441981ms GPU, 0.465665ms CPU, 0.30s total GPU, 0.37s total wall, 680x 
Pass: Batch: 0.443586ms GPU, 0.53s total GPU, 0.53s total wall, 1184x
Run:  [24/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.210133ms GPU, 2.235439ms CPU, 0.80s total GPU, 0.84s total wall, 362x 
Pass: Batch: 2.196169ms GPU, 0.80s total GPU, 0.80s total wall, 362x
Run:  [25/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.863174ms GPU, 1.891035ms CPU, 1.41s total GPU, 1.50s total wall, 758x 
Pass: Batch: 1.870995ms GPU, 1.42s total GPU, 1.42s total wall, 758x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.876964ms GPU, 0.909087ms CPU, 0.35s total GPU, 0.39s total wall, 394x 
Pass: Batch: 0.874664ms GPU, 0.52s total GPU, 0.52s total wall, 596x
Run:  [27/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.860812ms GPU, 0.894526ms CPU, 0.39s total GPU, 0.45s total wall, 456x 
Pass: Batch: 0.859023ms GPU, 0.52s total GPU, 0.52s total wall, 608x
Run:  [28/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.359570ms GPU, 0.384170ms CPU, 0.18s total GPU, 0.24s total wall, 504x 
Pass: Batch: 0.361234ms GPU, 0.53s total GPU, 0.53s total wall, 1456x
Run:  [29/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.430023ms GPU, 0.456095ms CPU, 0.22s total GPU, 0.27s total wall, 506x 
Pass: Batch: 0.430930ms GPU, 0.52s total GPU, 0.52s total wall, 1215x
Run:  [30/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.279633ms GPU, 0.303796ms CPU, 0.24s total GPU, 0.33s total wall, 846x 
Pass: Batch: 0.286889ms GPU, 0.54s total GPU, 0.54s total wall, 1869x
Run:  [31/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.532438ms GPU, 0.556878ms CPU, 0.20s total GPU, 0.24s total wall, 376x 
Pass: Batch: 0.532500ms GPU, 0.52s total GPU, 0.52s total wall, 984x
Run:  [32/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.044296ms GPU, 1.068825ms CPU, 0.97s total GPU, 1.08s total wall, 932x 
Pass: Batch: 1.058968ms GPU, 0.99s total GPU, 0.99s total wall, 932x
Run:  [33/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.166546ms GPU, 0.190663ms CPU, 0.10s total GPU, 0.16s total wall, 594x 
Pass: Batch: 0.167374ms GPU, 0.53s total GPU, 0.53s total wall, 3155x
Run:  [34/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.165236ms GPU, 0.188961ms CPU, 0.10s total GPU, 0.17s total wall, 604x 
Pass: Batch: 0.163962ms GPU, 0.51s total GPU, 0.51s total wall, 3134x
Run:  [35/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.368198ms GPU, 1.393021ms CPU, 0.50s total GPU, 0.54s total wall, 364x 
Pass: Batch: 1.360665ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [36/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.246873ms GPU, 3.272123ms CPU, 1.12s total GPU, 1.15s total wall, 344x 
Pass: Batch: 3.263929ms GPU, 1.12s total GPU, 1.12s total wall, 344x
Run:  [37/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.270900ms GPU, 3.295572ms CPU, 2.50s total GPU, 2.58s total wall, 764x 
Pass: Batch: 3.289485ms GPU, 2.51s total GPU, 2.51s total wall, 764x
Run:  [38/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.667842ms GPU, 1.691715ms CPU, 0.65s total GPU, 0.70s total wall, 392x 
Pass: Batch: 1.662626ms GPU, 0.65s total GPU, 0.65s total wall, 392x
Run:  [39/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.613959ms GPU, 4.638725ms CPU, 1.51s total GPU, 1.55s total wall, 328x 
Pass: Batch: 4.612196ms GPU, 1.51s total GPU, 1.51s total wall, 328x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.955173ms GPU, 2.980579ms CPU, 1.45s total GPU, 1.51s total wall, 492x 
Pass: Batch: 2.953447ms GPU, 1.45s total GPU, 1.45s total wall, 492x
Run:  [41/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.521853ms GPU, 0.546123ms CPU, 0.18s total GPU, 0.21s total wall, 336x 
Pass: Batch: 0.520115ms GPU, 0.52s total GPU, 0.52s total wall, 999x
Run:  [42/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.082244ms GPU, 0.105722ms CPU, 0.03s total GPU, 0.06s total wall, 318x 
Pass: Batch: 0.080237ms GPU, 1.46s total GPU, 1.46s total wall, 18159x
Run:  [43/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.148196ms GPU, 0.172197ms CPU, 0.05s total GPU, 0.08s total wall, 322x 
Pass: Batch: 0.146600ms GPU, 0.51s total GPU, 0.51s total wall, 3449x
Run:  [44/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.147344ms GPU, 0.171682ms CPU, 0.07s total GPU, 0.12s total wall, 452x 
Pass: Batch: 0.145349ms GPU, 0.50s total GPU, 0.50s total wall, 3453x
Run:  [45/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.605067ms GPU, 0.630685ms CPU, 0.37s total GPU, 0.43s total wall, 608x 
Pass: Batch: 0.605304ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [46/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.300255ms GPU, 0.324733ms CPU, 0.10s total GPU, 0.13s total wall, 322x 
Pass: Batch: 0.299060ms GPU, 0.52s total GPU, 0.52s total wall, 1730x
Run:  [47/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.827344ms GPU, 0.852778ms CPU, 0.32s total GPU, 0.36s total wall, 386x 
Pass: Batch: 0.842281ms GPU, 0.53s total GPU, 0.53s total wall, 632x
Run:  [48/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.539837ms GPU, 3.564555ms CPU, 1.17s total GPU, 1.20s total wall, 330x 
Pass: Batch: 3.531702ms GPU, 1.17s total GPU, 1.17s total wall, 330x
Run:  [49/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.676216ms GPU, 1.700700ms CPU, 0.66s total GPU, 0.71s total wall, 396x 
Pass: Batch: 1.677113ms GPU, 0.66s total GPU, 0.66s total wall, 396x
Run:  [50/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.660457ms GPU, 1.684870ms CPU, 0.75s total GPU, 0.80s total wall, 452x 
Pass: Batch: 1.658438ms GPU, 0.75s total GPU, 0.75s total wall, 452x
Run:  [51/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.924114ms GPU, 0.948740ms CPU, 0.29s total GPU, 0.33s total wall, 318x 
Pass: Batch: 0.922085ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [52/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.209196ms GPU, 1.234366ms CPU, 0.47s total GPU, 0.51s total wall, 390x 
Pass: Batch: 1.207296ms GPU, 0.52s total GPU, 0.52s total wall, 433x
Run:  [53/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.548770ms GPU, 1.573645ms CPU, 1.70s total GPU, 1.82s total wall, 1096x 
Pass: Batch: 1.568189ms GPU, 1.72s total GPU, 1.72s total wall, 1096x
Run:  [54/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.294361ms GPU, 0.321083ms CPU, 0.15s total GPU, 0.20s total wall, 504x 
Pass: Batch: 0.295975ms GPU, 0.53s total GPU, 0.53s total wall, 1791x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.317991ms GPU, 0.343181ms CPU, 0.18s total GPU, 0.25s total wall, 576x 
Pass: Batch: 0.325712ms GPU, 0.53s total GPU, 0.53s total wall, 1642x
Run:  [56/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.217057ms GPU, 0.242454ms CPU, 0.14s total GPU, 0.21s total wall, 628x 
Pass: Batch: 0.219784ms GPU, 0.53s total GPU, 0.53s total wall, 2402x
Run:  [57/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.340514ms GPU, 0.364462ms CPU, 0.19s total GPU, 0.25s total wall, 552x 
Pass: Batch: 0.347446ms GPU, 0.53s total GPU, 0.53s total wall, 1529x
Run:  [58/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.374218ms GPU, 0.401593ms CPU, 0.14s total GPU, 0.18s total wall, 362x 
Pass: Batch: 0.378490ms GPU, 0.53s total GPU, 0.53s total wall, 1412x
Run:  [59/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.370738ms GPU, 1.394644ms CPU, 0.47s total GPU, 0.50s total wall, 340x 
Pass: Batch: 1.361005ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.016037ms GPU, 1.040513ms CPU, 0.68s total GPU, 0.75s total wall, 668x 
Pass: Batch: 1.035370ms GPU, 0.69s total GPU, 0.69s total wall, 668x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.933856ms GPU, 0.957579ms CPU, 0.30s total GPU, 0.33s total wall, 316x 
Pass: Batch: 0.931456ms GPU, 0.52s total GPU, 0.52s total wall, 560x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.866593ms GPU, 1.895640ms CPU, 0.88s total GPU, 0.94s total wall, 472x 
Pass: Batch: 1.878630ms GPU, 0.89s total GPU, 0.89s total wall, 472x
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.113796ms GPU, 1.138271ms CPU, 0.75s total GPU, 0.82s total wall, 674x 
Pass: Batch: 1.125246ms GPU, 0.76s total GPU, 0.76s total wall, 674x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.064563ms GPU, 1.089397ms CPU, 0.35s total GPU, 0.39s total wall, 330x 
Pass: Batch: 1.062271ms GPU, 0.52s total GPU, 0.52s total wall, 492x
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.183132ms GPU, 2.207503ms CPU, 1.47s total GPU, 1.54s total wall, 672x 
Pass: Batch: 2.190214ms GPU, 1.47s total GPU, 1.47s total wall, 672x
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.299262ms GPU, 0.324158ms CPU, 0.10s total GPU, 0.14s total wall, 340x 
Pass: Batch: 0.310296ms GPU, 0.54s total GPU, 0.54s total wall, 1742x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.001565ms GPU, 0.022885ms CPU, 0.00s total GPU, 0.05s total wall, 430x 
Pass: Batch: 0.000048ms GPU, 1.44s total GPU, 1.44s total wall, 29769196x
Skip: N/A
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.589120ms GPU, 1.613070ms CPU, 0.70s total GPU, 0.75s total wall, 442x 
Pass: Batch: 1.606044ms GPU, 0.71s total GPU, 0.71s total wall, 442x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.070169ms GPU, 1.095654ms CPU, 0.42s total GPU, 0.46s total wall, 392x 
Pass: Batch: 1.065339ms GPU, 0.52s total GPU, 0.52s total wall, 489x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.826282ms GPU, 0.851555ms CPU, 0.36s total GPU, 0.40s total wall, 430x 
Pass: Batch: 0.837101ms GPU, 0.53s total GPU, 0.53s total wall, 633x
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.576758ms GPU, 0.601995ms CPU, 0.24s total GPU, 0.28s total wall, 408x 
Pass: Batch: 0.576236ms GPU, 0.52s total GPU, 0.52s total wall, 904x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.398103ms GPU, 0.422380ms CPU, 0.14s total GPU, 0.18s total wall, 358x 
Pass: Batch: 0.403451ms GPU, 0.53s total GPU, 0.53s total wall, 1311x
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.304901ms GPU, 0.328979ms CPU, 0.16s total GPU, 0.22s total wall, 540x 
Pass: Batch: 0.304866ms GPU, 0.52s total GPU, 0.52s total wall, 1713x
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.569905ms GPU, 0.594277ms CPU, 0.36s total GPU, 0.43s total wall, 628x 
Pass: Batch: 0.578501ms GPU, 0.53s total GPU, 0.53s total wall, 922x
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.397661ms GPU, 0.421449ms CPU, 0.23s total GPU, 0.29s total wall, 574x 
Pass: Batch: 0.399660ms GPU, 0.53s total GPU, 0.53s total wall, 1327x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.305762ms GPU, 0.330186ms CPU, 0.15s total GPU, 0.20s total wall, 484x 
Pass: Batch: 0.304848ms GPU, 0.52s total GPU, 0.52s total wall, 1713x
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.233746ms GPU, 0.258224ms CPU, 0.11s total GPU, 0.16s total wall, 480x 
Pass: Batch: 0.233684ms GPU, 0.52s total GPU, 0.52s total wall, 2225x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.450776ms GPU, 0.474975ms CPU, 0.27s total GPU, 0.33s total wall, 590x 
Pass: Batch: 0.450920ms GPU, 0.52s total GPU, 0.52s total wall, 1160x
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.285539ms GPU, 0.311135ms CPU, 0.19s total GPU, 0.27s total wall, 682x 
Pass: Batch: 0.286405ms GPU, 0.52s total GPU, 0.52s total wall, 1816x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.287936ms GPU, 0.313671ms CPU, 0.15s total GPU, 0.21s total wall, 532x 
Pass: Batch: 0.286592ms GPU, 0.52s total GPU, 0.52s total wall, 1810x
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.092001ms GPU, 0.115528ms CPU, 0.06s total GPU, 0.13s total wall, 626x 
Pass: Batch: 0.093800ms GPU, 0.51s total GPU, 0.51s total wall, 5466x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.224665ms GPU, 0.248592ms CPU, 0.15s total GPU, 0.23s total wall, 682x 
Pass: Batch: 0.220237ms GPU, 0.51s total GPU, 0.51s total wall, 2336x
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.213569ms GPU, 0.240408ms CPU, 0.06s total GPU, 0.10s total wall, 304x 
Pass: Batch: 0.212410ms GPU, 0.51s total GPU, 0.51s total wall, 2401x
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.094120ms GPU, 0.118088ms CPU, 0.03s total GPU, 0.07s total wall, 336x 
Pass: Batch: 0.096021ms GPU, 0.51s total GPU, 0.51s total wall, 5298x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.554431ms GPU, 2.579837ms CPU, 0.93s total GPU, 0.97s total wall, 364x 
Pass: Batch: 2.542285ms GPU, 0.93s total GPU, 0.93s total wall, 364x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.552548ms GPU, 2.578177ms CPU, 1.10s total GPU, 1.15s total wall, 432x 
Pass: Batch: 2.548674ms GPU, 1.10s total GPU, 1.10s total wall, 432x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.643021ms GPU, 1.666530ms CPU, 1.44s total GPU, 1.53s total wall, 876x 
Pass: Batch: 1.641416ms GPU, 1.44s total GPU, 1.44s total wall, 876x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.397342ms GPU, 1.421400ms CPU, 0.47s total GPU, 0.51s total wall, 338x 
Pass: Batch: 1.418185ms GPU, 0.53s total GPU, 0.53s total wall, 374x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.411807ms GPU, 1.436785ms CPU, 0.66s total GPU, 0.71s total wall, 468x 
Pass: Batch: 1.415798ms GPU, 0.66s total GPU, 0.66s total wall, 468x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.480198ms GPU, 1.504239ms CPU, 0.69s total GPU, 0.74s total wall, 466x 
Pass: Batch: 1.478342ms GPU, 0.69s total GPU, 0.69s total wall, 466x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.471787ms GPU, 1.496616ms CPU, 0.49s total GPU, 0.53s total wall, 332x 
Pass: Batch: 1.473962ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.330319ms GPU, 1.357137ms CPU, 0.42s total GPU, 0.45s total wall, 312x 
Pass: Batch: 1.327513ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.346368ms GPU, 1.370149ms CPU, 0.64s total GPU, 0.69s total wall, 474x 
Pass: Batch: 1.344663ms GPU, 0.64s total GPU, 0.64s total wall, 474x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.452584ms GPU, 1.477259ms CPU, 0.62s total GPU, 0.67s total wall, 428x 
Pass: Batch: 1.451235ms GPU, 0.62s total GPU, 0.62s total wall, 428x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.359600ms GPU, 1.384138ms CPU, 0.66s total GPU, 0.71s total wall, 482x 
Pass: Batch: 1.368587ms GPU, 0.66s total GPU, 0.66s total wall, 482x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.133744ms GPU, 1.160085ms CPU, 0.35s total GPU, 0.38s total wall, 306x 
Pass: Batch: 1.137097ms GPU, 0.53s total GPU, 0.53s total wall, 462x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.128199ms GPU, 1.153180ms CPU, 0.45s total GPU, 0.50s total wall, 400x 
Pass: Batch: 1.128307ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.813367ms GPU, 1.837302ms CPU, 0.60s total GPU, 0.64s total wall, 332x 
Pass: Batch: 1.823022ms GPU, 0.61s total GPU, 0.61s total wall, 332x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.694923ms GPU, 1.719207ms CPU, 0.84s total GPU, 0.89s total wall, 494x 
Pass: Batch: 1.698254ms GPU, 0.84s total GPU, 0.84s total wall, 494x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.831335ms GPU, 3.856853ms CPU, 2.06s total GPU, 2.11s total wall, 538x 
Pass: Batch: 3.843978ms GPU, 2.07s total GPU, 2.07s total wall, 538x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.934401ms GPU, 3.958967ms CPU, 2.53s total GPU, 2.59s total wall, 642x 
Pass: Batch: 3.954597ms GPU, 2.54s total GPU, 2.54s total wall, 642x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.071753ms GPU, 4.096064ms CPU, 2.03s total GPU, 2.08s total wall, 498x 
Pass: Batch: 4.084405ms GPU, 2.03s total GPU, 2.03s total wall, 498x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.731130ms GPU, 2.756692ms CPU, 1.20s total GPU, 1.24s total wall, 438x 
Pass: Batch: 2.728922ms GPU, 1.20s total GPU, 1.20s total wall, 438x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.312301ms GPU, 2.336497ms CPU, 1.37s total GPU, 1.44s total wall, 594x 
Pass: Batch: 2.310618ms GPU, 1.37s total GPU, 1.37s total wall, 594x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.420941ms GPU, 3.447559ms CPU, 1.55s total GPU, 1.60s total wall, 454x 
Pass: Batch: 3.419492ms GPU, 1.55s total GPU, 1.55s total wall, 454x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.459355ms GPU, 3.484884ms CPU, 1.24s total GPU, 1.28s total wall, 358x 
Pass: Batch: 3.463720ms GPU, 1.24s total GPU, 1.24s total wall, 358x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.057558ms GPU, 4.082563ms CPU, 1.89s total GPU, 1.94s total wall, 466x 
Pass: Batch: 4.069991ms GPU, 1.90s total GPU, 1.90s total wall, 466x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.527279ms GPU, 0.552359ms CPU, 0.18s total GPU, 0.22s total wall, 348x 
Pass: Batch: 0.535203ms GPU, 0.53s total GPU, 0.53s total wall, 990x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.996621ms GPU, 1.021225ms CPU, 0.53s total GPU, 0.59s total wall, 530x 
Pass: Batch: 0.996279ms GPU, 0.53s total GPU, 0.53s total wall, 530x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.112890ms GPU, 1.137241ms CPU, 0.38s total GPU, 0.42s total wall, 344x 
Pass: Batch: 1.110877ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.870449ms GPU, 0.911500ms CPU, 0.33s total GPU, 0.37s total wall, 376x 
Pass: Batch: 0.868630ms GPU, 0.52s total GPU, 0.52s total wall, 601x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.006751ms GPU, 1.031593ms CPU, 0.37s total GPU, 0.42s total wall, 372x 
Pass: Batch: 1.004457ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.937638ms GPU, 0.961851ms CPU, 0.43s total GPU, 0.48s total wall, 454x 
Pass: Batch: 0.935657ms GPU, 0.52s total GPU, 0.52s total wall, 558x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.089832ms GPU, 1.114179ms CPU, 0.46s total GPU, 0.51s total wall, 424x 
Pass: Batch: 1.087676ms GPU, 0.52s total GPU, 0.52s total wall, 480x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.153902ms GPU, 1.179097ms CPU, 0.50s total GPU, 0.55s total wall, 432x 
Pass: Batch: 1.151741ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.303058ms GPU, 1.329050ms CPU, 0.69s total GPU, 0.75s total wall, 528x 
Pass: Batch: 1.300724ms GPU, 0.69s total GPU, 0.69s total wall, 528x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.471967ms GPU, 1.497203ms CPU, 0.87s total GPU, 0.94s total wall, 592x 
Pass: Batch: 1.470123ms GPU, 0.87s total GPU, 0.87s total wall, 592x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.683356ms GPU, 1.708387ms CPU, 0.72s total GPU, 0.77s total wall, 428x 
Pass: Batch: 1.685822ms GPU, 0.72s total GPU, 0.72s total wall, 428x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.873330ms GPU, 0.899985ms CPU, 0.38s total GPU, 0.44s total wall, 440x 
Pass: Batch: 0.871518ms GPU, 0.52s total GPU, 0.52s total wall, 598x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.860526ms GPU, 0.895288ms CPU, 0.29s total GPU, 0.33s total wall, 336x 
Pass: Batch: 0.858421ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.525378ms GPU, 1.550836ms CPU, 0.81s total GPU, 0.86s total wall, 528x 
Pass: Batch: 1.523668ms GPU, 0.80s total GPU, 0.80s total wall, 528x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.502576ms GPU, 2.528834ms CPU, 1.04s total GPU, 1.08s total wall, 414x 
Pass: Batch: 2.513685ms GPU, 1.04s total GPU, 1.04s total wall, 414x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.821386ms GPU, 2.846654ms CPU, 1.31s total GPU, 1.36s total wall, 464x 
Pass: Batch: 2.819919ms GPU, 1.31s total GPU, 1.31s total wall, 464x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.544788ms GPU, 2.570467ms CPU, 0.83s total GPU, 0.87s total wall, 326x 
Pass: Batch: 2.549984ms GPU, 0.83s total GPU, 0.83s total wall, 326x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.578149ms GPU, 1.602220ms CPU, 0.75s total GPU, 0.80s total wall, 476x 
Pass: Batch: 1.583175ms GPU, 0.75s total GPU, 0.75s total wall, 476x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.672171ms GPU, 1.696341ms CPU, 0.75s total GPU, 0.80s total wall, 450x 
Pass: Batch: 1.670276ms GPU, 0.75s total GPU, 0.75s total wall, 450x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.752201ms GPU, 2.777436ms CPU, 1.07s total GPU, 1.11s total wall, 388x 
Pass: Batch: 2.750261ms GPU, 1.07s total GPU, 1.07s total wall, 388x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 10.195777ms GPU, 10.221644ms CPU, 3.12s total GPU, 3.15s total wall, 306x 
Pass: Batch: 10.197554ms GPU, 3.12s total GPU, 3.12s total wall, 306x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 11.814306ms GPU, 11.840015ms CPU, 4.23s total GPU, 4.27s total wall, 358x 
Pass: Batch: 11.815976ms GPU, 4.23s total GPU, 4.23s total wall, 358x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.843678ms GPU, 2.868419ms CPU, 1.05s total GPU, 1.09s total wall, 368x 
Pass: Batch: 2.845977ms GPU, 1.05s total GPU, 1.05s total wall, 368x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.991896ms GPU, 3.017092ms CPU, 1.33s total GPU, 1.38s total wall, 446x 
Pass: Batch: 3.019046ms GPU, 1.35s total GPU, 1.35s total wall, 446x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 8.325042ms GPU, 8.350520ms CPU, 3.63s total GPU, 3.68s total wall, 436x 
Pass: Batch: 8.298587ms GPU, 3.62s total GPU, 3.62s total wall, 436x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.108102ms GPU, 5.132085ms CPU, 1.62s total GPU, 1.66s total wall, 318x 
Pass: Batch: 5.108095ms GPU, 1.62s total GPU, 1.62s total wall, 318x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.126479ms GPU, 2.151193ms CPU, 0.76s total GPU, 0.80s total wall, 358x 
Pass: Batch: 2.151830ms GPU, 0.77s total GPU, 0.77s total wall, 358x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.429680ms GPU, 2.454232ms CPU, 0.78s total GPU, 0.82s total wall, 322x 
Pass: Batch: 2.445900ms GPU, 0.79s total GPU, 0.79s total wall, 322x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.765832ms GPU, 2.789871ms CPU, 0.91s total GPU, 0.94s total wall, 328x 
Pass: Batch: 2.797718ms GPU, 0.92s total GPU, 0.92s total wall, 328x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.032839ms GPU, 3.057898ms CPU, 0.99s total GPU, 1.02s total wall, 326x 
Pass: Batch: 3.047927ms GPU, 0.99s total GPU, 0.99s total wall, 326x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.821958ms GPU, 3.847641ms CPU, 1.61s total GPU, 1.65s total wall, 420x 
Pass: Batch: 3.819454ms GPU, 1.60s total GPU, 1.60s total wall, 420x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.837166ms GPU, 3.862655ms CPU, 1.24s total GPU, 1.28s total wall, 324x 
Pass: Batch: 3.836814ms GPU, 1.24s total GPU, 1.24s total wall, 324x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 24.927231ms GPU, 24.954023ms CPU, 11.37s total GPU, 11.41s total wall, 456x 
Pass: Batch: 24.926824ms GPU, 11.37s total GPU, 11.37s total wall, 456x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 14.691297ms GPU, 14.717020ms CPU, 7.87s total GPU, 7.93s total wall, 536x 
Pass: Batch: 14.719047ms GPU, 7.89s total GPU, 7.89s total wall, 536x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.603757ms GPU, 1.628100ms CPU, 0.66s total GPU, 0.70s total wall, 410x 
Pass: Batch: 1.601299ms GPU, 0.66s total GPU, 0.66s total wall, 410x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.597230ms GPU, 1.621309ms CPU, 1.08s total GPU, 1.15s total wall, 676x 
Pass: Batch: 1.587998ms GPU, 1.07s total GPU, 1.07s total wall, 676x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.652793ms GPU, 1.677261ms CPU, 0.66s total GPU, 0.70s total wall, 400x 
Pass: Batch: 1.647972ms GPU, 0.66s total GPU, 0.66s total wall, 400x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.685995ms GPU, 2.710019ms CPU, 1.14s total GPU, 1.18s total wall, 424x 
Pass: Batch: 2.682479ms GPU, 1.14s total GPU, 1.14s total wall, 424x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.446648ms GPU, 1.470641ms CPU, 0.60s total GPU, 0.65s total wall, 418x 
Pass: Batch: 1.442563ms GPU, 0.60s total GPU, 0.60s total wall, 418x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.454378ms GPU, 1.479495ms CPU, 0.48s total GPU, 0.51s total wall, 330x 
Pass: Batch: 1.450018ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.567820ms GPU, 1.593224ms CPU, 0.68s total GPU, 0.72s total wall, 434x 
Pass: Batch: 1.563473ms GPU, 0.68s total GPU, 0.68s total wall, 434x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.563203ms GPU, 2.587655ms CPU, 1.10s total GPU, 1.14s total wall, 428x 
Pass: Batch: 2.558433ms GPU, 1.10s total GPU, 1.10s total wall, 428x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.338291ms GPU, 3.363202ms CPU, 1.56s total GPU, 1.61s total wall, 468x 
Pass: Batch: 3.335395ms GPU, 1.56s total GPU, 1.56s total wall, 468x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.293484ms GPU, 3.319079ms CPU, 1.15s total GPU, 1.19s total wall, 350x 
Pass: Batch: 3.291031ms GPU, 1.15s total GPU, 1.15s total wall, 350x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.746581ms GPU, 3.771015ms CPU, 1.19s total GPU, 1.22s total wall, 318x 
Pass: Batch: 3.746539ms GPU, 1.19s total GPU, 1.19s total wall, 318x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.474521ms GPU, 3.499371ms CPU, 1.31s total GPU, 1.35s total wall, 378x 
Pass: Batch: 3.470983ms GPU, 1.31s total GPU, 1.31s total wall, 378x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.324602ms GPU, 3.349131ms CPU, 1.76s total GPU, 1.81s total wall, 528x 
Pass: Batch: 3.334138ms GPU, 1.76s total GPU, 1.76s total wall, 528x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.326426ms GPU, 3.351825ms CPU, 2.03s total GPU, 2.09s total wall, 610x 
Pass: Batch: 3.330694ms GPU, 2.03s total GPU, 2.03s total wall, 610x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.528474ms GPU, 3.553853ms CPU, 1.80s total GPU, 1.85s total wall, 510x 
Pass: Batch: 3.548758ms GPU, 1.81s total GPU, 1.81s total wall, 510x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.919810ms GPU, 2.944288ms CPU, 1.10s total GPU, 1.14s total wall, 378x 
Pass: Batch: 2.918663ms GPU, 1.10s total GPU, 1.10s total wall, 378x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.342602ms GPU, 3.368343ms CPU, 1.08s total GPU, 1.12s total wall, 324x 
Pass: Batch: 3.340933ms GPU, 1.08s total GPU, 1.08s total wall, 324x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.403485ms GPU, 3.427219ms CPU, 1.37s total GPU, 1.41s total wall, 402x 
Pass: Batch: 3.401440ms GPU, 1.37s total GPU, 1.37s total wall, 402x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.048993ms GPU, 5.074249ms CPU, 1.96s total GPU, 2.00s total wall, 388x 
Pass: Batch: 5.048185ms GPU, 1.96s total GPU, 1.96s total wall, 388x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.491585ms GPU, 4.516858ms CPU, 3.75s total GPU, 3.83s total wall, 834x 
Pass: Batch: 4.526039ms GPU, 3.77s total GPU, 3.77s total wall, 834x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.588143ms GPU, 0.613391ms CPU, 0.27s total GPU, 0.32s total wall, 458x 
Pass: Batch: 0.590528ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.069063ms GPU, 1.092955ms CPU, 0.53s total GPU, 0.58s total wall, 496x 
Pass: Batch: 1.066932ms GPU, 0.53s total GPU, 0.53s total wall, 496x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.174031ms GPU, 1.197515ms CPU, 0.42s total GPU, 0.45s total wall, 356x 
Pass: Batch: 1.172190ms GPU, 0.52s total GPU, 0.52s total wall, 445x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.851000ms GPU, 0.876193ms CPU, 0.38s total GPU, 0.42s total wall, 444x 
Pass: Batch: 0.851274ms GPU, 0.52s total GPU, 0.52s total wall, 614x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.180479ms GPU, 1.205525ms CPU, 0.55s total GPU, 0.60s total wall, 466x 
Pass: Batch: 1.178088ms GPU, 0.55s total GPU, 0.55s total wall, 466x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.226156ms GPU, 1.251883ms CPU, 0.47s total GPU, 0.51s total wall, 386x 
Pass: Batch: 1.224197ms GPU, 0.52s total GPU, 0.52s total wall, 426x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.500286ms GPU, 1.524368ms CPU, 0.64s total GPU, 0.68s total wall, 428x 
Pass: Batch: 1.498373ms GPU, 0.64s total GPU, 0.64s total wall, 428x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.439222ms GPU, 1.465187ms CPU, 0.90s total GPU, 0.96s total wall, 622x 
Pass: Batch: 1.437289ms GPU, 0.89s total GPU, 0.89s total wall, 622x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.709893ms GPU, 1.734287ms CPU, 0.71s total GPU, 0.75s total wall, 416x 
Pass: Batch: 1.708140ms GPU, 0.71s total GPU, 0.71s total wall, 416x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.115903ms GPU, 2.140462ms CPU, 0.67s total GPU, 0.70s total wall, 318x 
Pass: Batch: 2.113717ms GPU, 0.67s total GPU, 0.67s total wall, 318x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.317559ms GPU, 2.341762ms CPU, 0.75s total GPU, 0.78s total wall, 322x 
Pass: Batch: 2.315661ms GPU, 0.75s total GPU, 0.75s total wall, 322x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.523582ms GPU, 2.548388ms CPU, 1.21s total GPU, 1.25s total wall, 478x 
Pass: Batch: 2.517444ms GPU, 1.20s total GPU, 1.20s total wall, 478x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.427187ms GPU, 2.451638ms CPU, 0.86s total GPU, 0.89s total wall, 354x 
Pass: Batch: 2.411855ms GPU, 0.85s total GPU, 0.85s total wall, 354x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.692195ms GPU, 1.717461ms CPU, 0.72s total GPU, 0.77s total wall, 428x 
Pass: Batch: 1.692529ms GPU, 0.72s total GPU, 0.72s total wall, 428x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.864902ms GPU, 3.892953ms CPU, 1.62s total GPU, 1.67s total wall, 420x 
Pass: Batch: 3.861923ms GPU, 1.62s total GPU, 1.62s total wall, 420x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.183787ms GPU, 4.209582ms CPU, 2.29s total GPU, 2.35s total wall, 548x 
Pass: Batch: 4.179379ms GPU, 2.29s total GPU, 2.29s total wall, 548x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.490271ms GPU, 2.514548ms CPU, 0.91s total GPU, 0.94s total wall, 364x 
Pass: Batch: 2.489083ms GPU, 0.91s total GPU, 0.91s total wall, 364x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.544867ms GPU, 7.569934ms CPU, 4.45s total GPU, 4.51s total wall, 590x 
Pass: Batch: 7.542887ms GPU, 4.45s total GPU, 4.45s total wall, 590x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.050987ms GPU, 9.076612ms CPU, 3.93s total GPU, 3.97s total wall, 434x 
Pass: Batch: 9.050393ms GPU, 3.93s total GPU, 3.93s total wall, 434x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.252400ms GPU, 6.277483ms CPU, 3.78s total GPU, 3.84s total wall, 604x 
Pass: Batch: 6.238991ms GPU, 3.77s total GPU, 3.77s total wall, 604x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 32.160998ms GPU, 32.187069ms CPU, 14.95s total GPU, 15.00s total wall, 465x 
Pass: Batch: 32.158417ms GPU, 14.95s total GPU, 14.95s total wall, 465x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 31.950166ms GPU, 31.976942ms CPU, 14.95s total GPU, 15.00s total wall, 468x 
Pass: Batch: 31.945337ms GPU, 14.95s total GPU, 14.95s total wall, 468x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 14.513309ms GPU, 14.538307ms CPU, 8.82s total GPU, 8.88s total wall, 608x 
Pass: Batch: 14.506401ms GPU, 8.82s total GPU, 8.82s total wall, 608x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.968649ms GPU, 5.993242ms CPU, 2.10s total GPU, 2.14s total wall, 352x 
Pass: Batch: 5.981777ms GPU, 2.11s total GPU, 2.11s total wall, 352x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.536634ms GPU, 15.563123ms CPU, 5.44s total GPU, 5.47s total wall, 350x 
Pass: Batch: 15.528173ms GPU, 5.43s total GPU, 5.44s total wall, 350x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 21.256671ms GPU, 21.282852ms CPU, 10.42s total GPU, 10.46s total wall, 490x 
Pass: Batch: 21.250660ms GPU, 10.41s total GPU, 10.41s total wall, 490x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.659152ms GPU, 7.683568ms CPU, 3.12s total GPU, 3.17s total wall, 408x 
Pass: Batch: 7.675440ms GPU, 3.13s total GPU, 3.13s total wall, 408x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.835974ms GPU, 7.860687ms CPU, 2.43s total GPU, 2.46s total wall, 310x 
Pass: Batch: 7.853284ms GPU, 2.43s total GPU, 2.43s total wall, 310x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.642352ms GPU, 9.667880ms CPU, 3.80s total GPU, 3.84s total wall, 394x 
Pass: Batch: 9.657640ms GPU, 3.81s total GPU, 3.81s total wall, 394x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.761353ms GPU, 9.786247ms CPU, 5.49s total GPU, 5.54s total wall, 562x 
Pass: Batch: 9.782254ms GPU, 5.50s total GPU, 5.50s total wall, 562x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.753057ms GPU, 10.778561ms CPU, 4.67s total GPU, 4.71s total wall, 434x 
Pass: Batch: 10.751953ms GPU, 4.67s total GPU, 4.67s total wall, 434x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.959101ms GPU, 10.984428ms CPU, 4.67s total GPU, 4.71s total wall, 426x 
Pass: Batch: 10.956790ms GPU, 4.67s total GPU, 4.67s total wall, 426x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 50.295085ms GPU, 50.321824ms CPU, 14.99s total GPU, 15.02s total wall, 298x 
Pass: Batch: 50.278775ms GPU, 14.98s total GPU, 14.98s total wall, 298x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 25.896145ms GPU, 25.922373ms CPU, 14.97s total GPU, 15.02s total wall, 578x 
Pass: Batch: 25.900553ms GPU, 14.97s total GPU, 14.97s total wall, 578x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.554635ms GPU, 2.579648ms CPU, 1.59s total GPU, 1.64s total wall, 622x 
Pass: Batch: 2.574148ms GPU, 1.60s total GPU, 1.60s total wall, 622x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.663166ms GPU, 2.687822ms CPU, 1.62s total GPU, 1.67s total wall, 610x 
Pass: Batch: 2.668049ms GPU, 1.63s total GPU, 1.63s total wall, 610x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.725460ms GPU, 2.750342ms CPU, 1.67s total GPU, 1.72s total wall, 614x 
Pass: Batch: 2.741653ms GPU, 1.68s total GPU, 1.68s total wall, 614x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.154809ms GPU, 3.180059ms CPU, 2.04s total GPU, 2.09s total wall, 646x 
Pass: Batch: 3.164311ms GPU, 2.04s total GPU, 2.04s total wall, 646x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.809316ms GPU, 1.833295ms CPU, 0.76s total GPU, 0.80s total wall, 420x 
Pass: Batch: 1.821986ms GPU, 0.77s total GPU, 0.77s total wall, 420x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.916155ms GPU, 1.940286ms CPU, 0.84s total GPU, 0.88s total wall, 438x 
Pass: Batch: 1.928622ms GPU, 0.84s total GPU, 0.84s total wall, 438x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.882970ms GPU, 1.910419ms CPU, 1.37s total GPU, 1.45s total wall, 728x 
Pass: Batch: 1.899301ms GPU, 1.38s total GPU, 1.38s total wall, 728x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.073365ms GPU, 2.097975ms CPU, 0.93s total GPU, 0.97s total wall, 448x 
Pass: Batch: 2.078453ms GPU, 0.93s total GPU, 0.93s total wall, 448x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.036766ms GPU, 2.061191ms CPU, 1.12s total GPU, 1.17s total wall, 548x 
Pass: Batch: 2.036121ms GPU, 1.12s total GPU, 1.12s total wall, 548x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.813990ms GPU, 1.837938ms CPU, 0.88s total GPU, 0.93s total wall, 484x 
Pass: Batch: 1.825178ms GPU, 0.88s total GPU, 0.88s total wall, 484x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.428932ms GPU, 2.453880ms CPU, 1.15s total GPU, 1.20s total wall, 474x 
Pass: Batch: 2.427407ms GPU, 1.15s total GPU, 1.15s total wall, 474x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.680623ms GPU, 2.705410ms CPU, 1.36s total GPU, 1.41s total wall, 508x 
Pass: Batch: 2.702616ms GPU, 1.37s total GPU, 1.37s total wall, 508x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.875777ms GPU, 1.903814ms CPU, 0.86s total GPU, 0.90s total wall, 456x 
Pass: Batch: 1.890475ms GPU, 0.86s total GPU, 0.86s total wall, 456x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.196724ms GPU, 2.221641ms CPU, 1.20s total GPU, 1.26s total wall, 548x 
Pass: Batch: 2.195858ms GPU, 1.20s total GPU, 1.20s total wall, 548x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.877077ms GPU, 2.904871ms CPU, 1.52s total GPU, 1.56s total wall, 528x 
Pass: Batch: 2.892178ms GPU, 1.53s total GPU, 1.53s total wall, 528x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.392760ms GPU, 2.418150ms CPU, 0.98s total GPU, 1.01s total wall, 408x 
Pass: Batch: 2.390661ms GPU, 0.98s total GPU, 0.98s total wall, 408x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.536097ms GPU, 2.560949ms CPU, 1.43s total GPU, 1.47s total wall, 562x 
Pass: Batch: 2.526104ms GPU, 1.42s total GPU, 1.42s total wall, 562x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.040782ms GPU, 5.066587ms CPU, 1.59s total GPU, 1.63s total wall, 316x 
Pass: Batch: 5.043537ms GPU, 1.59s total GPU, 1.59s total wall, 316x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.525565ms GPU, 4.551159ms CPU, 2.28s total GPU, 2.33s total wall, 504x 
Pass: Batch: 4.523032ms GPU, 2.28s total GPU, 2.28s total wall, 504x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.516642ms GPU, 6.542350ms CPU, 5.00s total GPU, 5.07s total wall, 768x 
Pass: Batch: 6.527335ms GPU, 5.01s total GPU, 5.01s total wall, 768x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.376842ms GPU, 1.402463ms CPU, 0.83s total GPU, 0.89s total wall, 602x 
Pass: Batch: 1.387498ms GPU, 0.84s total GPU, 0.84s total wall, 602x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.315113ms GPU, 1.340913ms CPU, 0.54s total GPU, 0.59s total wall, 414x 
Pass: Batch: 1.313228ms GPU, 0.54s total GPU, 0.54s total wall, 414x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.509887ms GPU, 1.534518ms CPU, 0.58s total GPU, 0.62s total wall, 382x 
Pass: Batch: 1.507591ms GPU, 0.58s total GPU, 0.58s total wall, 382x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.246277ms GPU, 1.270432ms CPU, 0.47s total GPU, 0.51s total wall, 378x 
Pass: Batch: 1.256662ms GPU, 0.53s total GPU, 0.53s total wall, 422x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.369789ms GPU, 1.394511ms CPU, 0.78s total GPU, 0.84s total wall, 568x 
Pass: Batch: 1.379743ms GPU, 0.78s total GPU, 0.78s total wall, 568x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.377431ms GPU, 1.408149ms CPU, 0.42s total GPU, 0.46s total wall, 308x 
Pass: Batch: 1.381675ms GPU, 0.53s total GPU, 0.53s total wall, 380x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.596378ms GPU, 1.620282ms CPU, 0.59s total GPU, 0.63s total wall, 372x 
Pass: Batch: 1.592735ms GPU, 0.59s total GPU, 0.59s total wall, 372x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.544462ms GPU, 1.570833ms CPU, 0.72s total GPU, 0.77s total wall, 466x 
Pass: Batch: 1.557097ms GPU, 0.73s total GPU, 0.73s total wall, 466x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.779966ms GPU, 1.803814ms CPU, 0.96s total GPU, 1.02s total wall, 542x 
Pass: Batch: 1.794316ms GPU, 0.97s total GPU, 0.97s total wall, 542x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.620241ms GPU, 1.644747ms CPU, 0.63s total GPU, 0.67s total wall, 388x 
Pass: Batch: 1.616497ms GPU, 0.63s total GPU, 0.63s total wall, 388x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.829441ms GPU, 1.853733ms CPU, 1.02s total GPU, 1.08s total wall, 558x 
Pass: Batch: 1.831176ms GPU, 1.02s total GPU, 1.02s total wall, 558x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.308243ms GPU, 1.333472ms CPU, 1.16s total GPU, 1.24s total wall, 884x 
Pass: Batch: 1.312462ms GPU, 1.16s total GPU, 1.16s total wall, 884x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.300803ms GPU, 2.325626ms CPU, 1.03s total GPU, 1.07s total wall, 446x 
Pass: Batch: 2.325518ms GPU, 1.04s total GPU, 1.04s total wall, 446x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.740002ms GPU, 2.764493ms CPU, 0.98s total GPU, 1.01s total wall, 358x 
Pass: Batch: 2.746816ms GPU, 0.98s total GPU, 0.98s total wall, 358x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.138276ms GPU, 4.163260ms CPU, 1.56s total GPU, 1.59s total wall, 376x 
Pass: Batch: 4.144444ms GPU, 1.56s total GPU, 1.56s total wall, 376x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.760034ms GPU, 4.784867ms CPU, 2.51s total GPU, 2.56s total wall, 528x 
Pass: Batch: 4.768671ms GPU, 2.52s total GPU, 2.52s total wall, 528x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.562892ms GPU, 4.587537ms CPU, 2.24s total GPU, 2.27s total wall, 490x 
Pass: Batch: 4.563270ms GPU, 2.24s total GPU, 2.24s total wall, 490x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.912804ms GPU, 2.938323ms CPU, 1.54s total GPU, 1.58s total wall, 528x 
Pass: Batch: 2.926710ms GPU, 1.55s total GPU, 1.55s total wall, 528x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.095844ms GPU, 3.120445ms CPU, 2.34s total GPU, 2.40s total wall, 756x 
Pass: Batch: 3.108380ms GPU, 2.35s total GPU, 2.35s total wall, 756x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.493182ms GPU, 2.518020ms CPU, 1.66s total GPU, 1.73s total wall, 666x 
Pass: Batch: 2.504778ms GPU, 1.67s total GPU, 1.67s total wall, 666x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.887509ms GPU, 3.911809ms CPU, 1.25s total GPU, 1.29s total wall, 322x 
Pass: Batch: 3.872374ms GPU, 1.25s total GPU, 1.25s total wall, 322x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.546360ms GPU, 3.571567ms CPU, 1.28s total GPU, 1.32s total wall, 362x 
Pass: Batch: 3.561234ms GPU, 1.29s total GPU, 1.29s total wall, 362x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.295389ms GPU, 3.320319ms CPU, 2.48s total GPU, 2.55s total wall, 754x 
Pass: Batch: 3.314453ms GPU, 2.50s total GPU, 2.50s total wall, 754x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.826299ms GPU, 3.852282ms CPU, 1.80s total GPU, 1.85s total wall, 470x 
Pass: Batch: 3.825756ms GPU, 1.80s total GPU, 1.80s total wall, 470x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.252326ms GPU, 8.277076ms CPU, 5.07s total GPU, 5.12s total wall, 614x 
Pass: Batch: 8.245880ms GPU, 5.06s total GPU, 5.06s total wall, 614x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.317844ms GPU, 4.342792ms CPU, 1.87s total GPU, 1.91s total wall, 434x 
Pass: Batch: 4.317529ms GPU, 1.87s total GPU, 1.87s total wall, 434x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.210484ms GPU, 2.237091ms CPU, 1.51s total GPU, 1.59s total wall, 684x 
Pass: Batch: 2.228195ms GPU, 1.52s total GPU, 1.52s total wall, 684x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.502685ms GPU, 2.528101ms CPU, 1.05s total GPU, 1.10s total wall, 420x 
Pass: Batch: 2.513737ms GPU, 1.06s total GPU, 1.06s total wall, 420x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.896883ms GPU, 2.921180ms CPU, 1.50s total GPU, 1.56s total wall, 518x 
Pass: Batch: 2.912220ms GPU, 1.51s total GPU, 1.51s total wall, 518x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.161351ms GPU, 3.186475ms CPU, 1.71s total GPU, 1.77s total wall, 542x 
Pass: Batch: 3.173901ms GPU, 1.72s total GPU, 1.72s total wall, 542x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.109992ms GPU, 4.135619ms CPU, 1.73s total GPU, 1.77s total wall, 422x 
Pass: Batch: 4.106847ms GPU, 1.73s total GPU, 1.73s total wall, 422x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.251892ms GPU, 4.276799ms CPU, 2.02s total GPU, 2.05s total wall, 474x 
Pass: Batch: 4.248440ms GPU, 2.01s total GPU, 2.01s total wall, 474x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 25.037930ms GPU, 25.064710ms CPU, 9.46s total GPU, 9.50s total wall, 378x 
Pass: Batch: 25.037083ms GPU, 9.46s total GPU, 9.46s total wall, 378x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.172246ms GPU, 15.198805ms CPU, 8.59s total GPU, 8.64s total wall, 566x 
Pass: Batch: 15.216159ms GPU, 8.61s total GPU, 8.61s total wall, 566x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.385974ms GPU, 3.410745ms CPU, 2.31s total GPU, 2.37s total wall, 682x 
Pass: Batch: 3.373646ms GPU, 2.30s total GPU, 2.30s total wall, 682x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.536644ms GPU, 3.561666ms CPU, 2.16s total GPU, 2.21s total wall, 612x 
Pass: Batch: 3.531192ms GPU, 2.16s total GPU, 2.16s total wall, 612x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.649852ms GPU, 3.674694ms CPU, 2.30s total GPU, 2.35s total wall, 630x 
Pass: Batch: 3.645430ms GPU, 2.30s total GPU, 2.30s total wall, 630x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.725916ms GPU, 5.750326ms CPU, 3.87s total GPU, 3.93s total wall, 676x 
Pass: Batch: 5.720055ms GPU, 3.87s total GPU, 3.87s total wall, 676x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.936743ms GPU, 1.960668ms CPU, 0.93s total GPU, 0.98s total wall, 480x 
Pass: Batch: 1.936990ms GPU, 0.93s total GPU, 0.93s total wall, 480x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.084078ms GPU, 2.107897ms CPU, 1.05s total GPU, 1.10s total wall, 504x 
Pass: Batch: 2.092237ms GPU, 1.05s total GPU, 1.05s total wall, 504x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.043278ms GPU, 2.067300ms CPU, 0.84s total GPU, 0.88s total wall, 410x 
Pass: Batch: 2.052051ms GPU, 0.84s total GPU, 0.84s total wall, 410x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.489089ms GPU, 2.513115ms CPU, 1.23s total GPU, 1.27s total wall, 494x 
Pass: Batch: 2.482000ms GPU, 1.23s total GPU, 1.23s total wall, 494x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.361194ms GPU, 2.386103ms CPU, 1.06s total GPU, 1.10s total wall, 450x 
Pass: Batch: 2.370647ms GPU, 1.07s total GPU, 1.07s total wall, 450x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.303843ms GPU, 2.328655ms CPU, 1.46s total GPU, 1.51s total wall, 632x 
Pass: Batch: 2.299718ms GPU, 1.45s total GPU, 1.45s total wall, 632x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.943888ms GPU, 2.968665ms CPU, 1.32s total GPU, 1.36s total wall, 450x 
Pass: Batch: 2.938134ms GPU, 1.32s total GPU, 1.32s total wall, 450x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.295486ms GPU, 3.320198ms CPU, 2.27s total GPU, 2.33s total wall, 690x 
Pass: Batch: 3.290939ms GPU, 2.27s total GPU, 2.27s total wall, 690x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.234629ms GPU, 2.259170ms CPU, 1.04s total GPU, 1.09s total wall, 466x 
Pass: Batch: 2.231551ms GPU, 1.04s total GPU, 1.04s total wall, 466x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.277834ms GPU, 2.302761ms CPU, 1.21s total GPU, 1.26s total wall, 530x 
Pass: Batch: 2.274248ms GPU, 1.21s total GPU, 1.21s total wall, 530x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.127147ms GPU, 3.151958ms CPU, 1.58s total GPU, 1.62s total wall, 504x 
Pass: Batch: 3.122731ms GPU, 1.57s total GPU, 1.57s total wall, 504x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.729731ms GPU, 2.753951ms CPU, 1.81s total GPU, 1.87s total wall, 664x 
Pass: Batch: 2.727529ms GPU, 1.81s total GPU, 1.81s total wall, 664x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.887933ms GPU, 2.915788ms CPU, 1.21s total GPU, 1.25s total wall, 418x 
Pass: Batch: 2.869716ms GPU, 1.20s total GPU, 1.20s total wall, 418x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.206878ms GPU, 5.231610ms CPU, 1.88s total GPU, 1.92s total wall, 362x 
Pass: Batch: 5.205020ms GPU, 1.88s total GPU, 1.88s total wall, 362x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.661550ms GPU, 5.686260ms CPU, 2.06s total GPU, 2.10s total wall, 364x 
Pass: Batch: 5.658897ms GPU, 2.06s total GPU, 2.06s total wall, 364x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.447238ms GPU, 8.472216ms CPU, 5.59s total GPU, 5.64s total wall, 662x 
Pass: Batch: 8.440504ms GPU, 5.59s total GPU, 5.59s total wall, 662x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.475769ms GPU, 1.500451ms CPU, 0.63s total GPU, 0.67s total wall, 428x 
Pass: Batch: 1.476680ms GPU, 0.63s total GPU, 0.63s total wall, 428x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.347993ms GPU, 1.372434ms CPU, 0.47s total GPU, 0.50s total wall, 346x 
Pass: Batch: 1.354240ms GPU, 0.53s total GPU, 0.53s total wall, 388x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.547857ms GPU, 1.571883ms CPU, 1.01s total GPU, 1.08s total wall, 654x 
Pass: Batch: 1.555007ms GPU, 1.02s total GPU, 1.02s total wall, 654x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.352353ms GPU, 1.376176ms CPU, 0.42s total GPU, 0.45s total wall, 312x 
Pass: Batch: 1.349579ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.567368ms GPU, 1.591219ms CPU, 0.66s total GPU, 0.70s total wall, 422x 
Pass: Batch: 1.565774ms GPU, 0.66s total GPU, 0.66s total wall, 422x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.578799ms GPU, 1.603166ms CPU, 0.58s total GPU, 0.62s total wall, 370x 
Pass: Batch: 1.576866ms GPU, 0.58s total GPU, 0.58s total wall, 370x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.798895ms GPU, 1.822377ms CPU, 0.54s total GPU, 0.57s total wall, 302x 
Pass: Batch: 1.796825ms GPU, 0.54s total GPU, 0.54s total wall, 302x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.754494ms GPU, 1.777952ms CPU, 0.84s total GPU, 0.89s total wall, 478x 
Pass: Batch: 1.753101ms GPU, 0.84s total GPU, 0.84s total wall, 478x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.989324ms GPU, 2.013021ms CPU, 0.70s total GPU, 0.73s total wall, 350x 
Pass: Batch: 1.987810ms GPU, 0.70s total GPU, 0.70s total wall, 350x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.247379ms GPU, 2.271686ms CPU, 0.77s total GPU, 0.81s total wall, 344x 
Pass: Batch: 2.245664ms GPU, 0.77s total GPU, 0.77s total wall, 344x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.460121ms GPU, 2.484217ms CPU, 1.13s total GPU, 1.17s total wall, 458x 
Pass: Batch: 2.458329ms GPU, 1.13s total GPU, 1.13s total wall, 458x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.509397ms GPU, 3.535733ms CPU, 1.37s total GPU, 1.40s total wall, 390x 
Pass: Batch: 3.504170ms GPU, 1.37s total GPU, 1.37s total wall, 390x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.659654ms GPU, 2.684430ms CPU, 1.20s total GPU, 1.24s total wall, 450x 
Pass: Batch: 2.661660ms GPU, 1.20s total GPU, 1.20s total wall, 450x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.297947ms GPU, 3.322534ms CPU, 2.44s total GPU, 2.51s total wall, 740x 
Pass: Batch: 3.295162ms GPU, 2.44s total GPU, 2.44s total wall, 740x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.639802ms GPU, 4.664446ms CPU, 2.82s total GPU, 2.88s total wall, 608x 
Pass: Batch: 4.651722ms GPU, 2.83s total GPU, 2.83s total wall, 608x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.134978ms GPU, 5.159822ms CPU, 2.56s total GPU, 2.60s total wall, 498x 
Pass: Batch: 5.143126ms GPU, 2.56s total GPU, 2.56s total wall, 498x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.145326ms GPU, 4.170231ms CPU, 2.24s total GPU, 2.28s total wall, 540x 
Pass: Batch: 4.153587ms GPU, 2.24s total GPU, 2.24s total wall, 540x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.915623ms GPU, 5.940746ms CPU, 3.40s total GPU, 3.44s total wall, 574x 
Pass: Batch: 5.913452ms GPU, 3.39s total GPU, 3.39s total wall, 574x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.585104ms GPU, 6.610107ms CPU, 4.82s total GPU, 4.88s total wall, 732x 
Pass: Batch: 6.577134ms GPU, 4.81s total GPU, 4.81s total wall, 732x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.493487ms GPU, 9.519689ms CPU, 4.82s total GPU, 4.87s total wall, 508x 
Pass: Batch: 9.483847ms GPU, 4.82s total GPU, 4.82s total wall, 508x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.078694ms GPU, 7.106382ms CPU, 3.02s total GPU, 3.06s total wall, 426x 
Pass: Batch: 7.074874ms GPU, 3.01s total GPU, 3.01s total wall, 426x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.076572ms GPU, 6.101555ms CPU, 1.98s total GPU, 2.01s total wall, 326x 
Pass: Batch: 6.078684ms GPU, 1.98s total GPU, 1.98s total wall, 326x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.558284ms GPU, 7.583931ms CPU, 4.73s total GPU, 4.79s total wall, 626x 
Pass: Batch: 7.554298ms GPU, 4.73s total GPU, 4.73s total wall, 626x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.500431ms GPU, 7.526424ms CPU, 3.17s total GPU, 3.21s total wall, 422x 
Pass: Batch: 7.494263ms GPU, 3.16s total GPU, 3.16s total wall, 422x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 19.281726ms GPU, 19.307774ms CPU, 11.61s total GPU, 11.66s total wall, 602x 
Pass: Batch: 19.267188ms GPU, 11.60s total GPU, 11.60s total wall, 602x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 23.447335ms GPU, 23.474789ms CPU, 14.96s total GPU, 15.02s total wall, 638x 
Pass: Batch: 23.423312ms GPU, 14.94s total GPU, 14.94s total wall, 638x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.052304ms GPU, 8.077391ms CPU, 3.64s total GPU, 3.69s total wall, 452x 
Pass: Batch: 8.050074ms GPU, 3.64s total GPU, 3.64s total wall, 452x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.246382ms GPU, 8.272480ms CPU, 3.50s total GPU, 3.54s total wall, 424x 
Pass: Batch: 8.244166ms GPU, 3.50s total GPU, 3.50s total wall, 424x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.246161ms GPU, 10.271505ms CPU, 5.18s total GPU, 5.23s total wall, 506x 
Pass: Batch: 10.247621ms GPU, 5.19s total GPU, 5.19s total wall, 506x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.628654ms GPU, 10.654430ms CPU, 6.12s total GPU, 6.17s total wall, 576x 
Pass: Batch: 10.623155ms GPU, 6.12s total GPU, 6.12s total wall, 576x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.839528ms GPU, 13.865133ms CPU, 12.29s total GPU, 12.36s total wall, 888x 
Pass: Batch: 13.831013ms GPU, 12.28s total GPU, 12.28s total wall, 888x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.960478ms GPU, 11.985447ms CPU, 7.61s total GPU, 7.66s total wall, 636x 
Pass: Batch: 11.952796ms GPU, 7.60s total GPU, 7.60s total wall, 636x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 69.960352ms GPU, 69.986891ms CPU, 15.04s total GPU, 15.06s total wall, 215x 
Pass: Batch: 69.942132ms GPU, 15.04s total GPU, 15.04s total wall, 215x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 35.661843ms GPU, 35.688377ms CPU, 14.98s total GPU, 15.01s total wall, 420x 
Pass: Batch: 35.639445ms GPU, 14.97s total GPU, 14.97s total wall, 420x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.547599ms GPU, 2.572483ms CPU, 1.78s total GPU, 1.83s total wall, 698x 
Pass: Batch: 2.574810ms GPU, 1.80s total GPU, 1.80s total wall, 698x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.669667ms GPU, 2.694761ms CPU, 1.30s total GPU, 1.34s total wall, 488x 
Pass: Batch: 2.677023ms GPU, 1.31s total GPU, 1.31s total wall, 488x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.745092ms GPU, 2.770159ms CPU, 1.65s total GPU, 1.70s total wall, 602x 
Pass: Batch: 2.754318ms GPU, 1.66s total GPU, 1.66s total wall, 602x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.367497ms GPU, 3.392086ms CPU, 1.59s total GPU, 1.63s total wall, 472x 
Pass: Batch: 3.362184ms GPU, 1.59s total GPU, 1.59s total wall, 472x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.800448ms GPU, 1.824480ms CPU, 0.62s total GPU, 0.66s total wall, 346x 
Pass: Batch: 1.828376ms GPU, 0.63s total GPU, 0.63s total wall, 346x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.912982ms GPU, 1.937243ms CPU, 1.09s total GPU, 1.15s total wall, 570x 
Pass: Batch: 1.923329ms GPU, 1.10s total GPU, 1.10s total wall, 570x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.885568ms GPU, 1.912186ms CPU, 0.88s total GPU, 0.93s total wall, 466x 
Pass: Batch: 1.902829ms GPU, 0.89s total GPU, 0.89s total wall, 466x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.058314ms GPU, 2.082785ms CPU, 1.14s total GPU, 1.19s total wall, 554x 
Pass: Batch: 2.067709ms GPU, 1.15s total GPU, 1.15s total wall, 554x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.027146ms GPU, 2.051211ms CPU, 0.91s total GPU, 0.95s total wall, 448x 
Pass: Batch: 2.024569ms GPU, 0.91s total GPU, 0.91s total wall, 448x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.810993ms GPU, 1.835100ms CPU, 0.83s total GPU, 0.88s total wall, 460x 
Pass: Batch: 1.826199ms GPU, 0.84s total GPU, 0.84s total wall, 460x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.420464ms GPU, 2.444963ms CPU, 1.20s total GPU, 1.24s total wall, 494x 
Pass: Batch: 2.430267ms GPU, 1.20s total GPU, 1.20s total wall, 494x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.681304ms GPU, 2.706229ms CPU, 1.06s total GPU, 1.10s total wall, 396x 
Pass: Batch: 2.697635ms GPU, 1.07s total GPU, 1.07s total wall, 396x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.900342ms GPU, 1.927465ms CPU, 0.65s total GPU, 0.69s total wall, 344x 
Pass: Batch: 1.907167ms GPU, 0.66s total GPU, 0.66s total wall, 344x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.214318ms GPU, 2.239008ms CPU, 1.09s total GPU, 1.14s total wall, 494x 
Pass: Batch: 2.212381ms GPU, 1.09s total GPU, 1.09s total wall, 494x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.890761ms GPU, 2.919526ms CPU, 1.80s total GPU, 1.85s total wall, 622x 
Pass: Batch: 2.902925ms GPU, 1.81s total GPU, 1.81s total wall, 622x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.384279ms GPU, 2.408650ms CPU, 1.00s total GPU, 1.04s total wall, 420x 
Pass: Batch: 2.382241ms GPU, 1.00s total GPU, 1.00s total wall, 420x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.579114ms GPU, 2.603906ms CPU, 1.23s total GPU, 1.27s total wall, 478x 
Pass: Batch: 2.577836ms GPU, 1.23s total GPU, 1.23s total wall, 478x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.971417ms GPU, 4.995505ms CPU, 2.33s total GPU, 2.38s total wall, 468x 
Pass: Batch: 4.970264ms GPU, 2.33s total GPU, 2.33s total wall, 468x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.515930ms GPU, 4.540447ms CPU, 1.75s total GPU, 1.79s total wall, 388x 
Pass: Batch: 4.516511ms GPU, 1.75s total GPU, 1.75s total wall, 388x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.552529ms GPU, 6.577913ms CPU, 4.82s total GPU, 4.88s total wall, 736x 
Pass: Batch: 6.570301ms GPU, 4.84s total GPU, 4.84s total wall, 736x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.371266ms GPU, 1.396161ms CPU, 0.42s total GPU, 0.46s total wall, 308x 
Pass: Batch: 1.370570ms GPU, 0.52s total GPU, 0.52s total wall, 382x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.307439ms GPU, 1.331740ms CPU, 0.53s total GPU, 0.57s total wall, 404x 
Pass: Batch: 1.305874ms GPU, 0.53s total GPU, 0.53s total wall, 404x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.491045ms GPU, 1.515953ms CPU, 0.57s total GPU, 0.61s total wall, 382x 
Pass: Batch: 1.490407ms GPU, 0.57s total GPU, 0.57s total wall, 382x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.253241ms GPU, 1.277847ms CPU, 0.50s total GPU, 0.54s total wall, 396x 
Pass: Batch: 1.251392ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.393792ms GPU, 1.417636ms CPU, 0.57s total GPU, 0.61s total wall, 406x 
Pass: Batch: 1.391381ms GPU, 0.56s total GPU, 0.56s total wall, 406x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.399727ms GPU, 1.424532ms CPU, 0.56s total GPU, 0.60s total wall, 398x 
Pass: Batch: 1.397902ms GPU, 0.56s total GPU, 0.56s total wall, 398x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.610631ms GPU, 1.636426ms CPU, 0.65s total GPU, 0.69s total wall, 402x 
Pass: Batch: 1.608648ms GPU, 0.65s total GPU, 0.65s total wall, 402x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.546236ms GPU, 1.574225ms CPU, 0.56s total GPU, 0.60s total wall, 364x 
Pass: Batch: 1.544532ms GPU, 0.56s total GPU, 0.56s total wall, 364x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.785932ms GPU, 1.810067ms CPU, 0.85s total GPU, 0.90s total wall, 474x 
Pass: Batch: 1.783810ms GPU, 0.85s total GPU, 0.85s total wall, 474x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.661780ms GPU, 1.685703ms CPU, 0.51s total GPU, 0.54s total wall, 304x 
Pass: Batch: 1.659833ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.870087ms GPU, 1.906868ms CPU, 1.31s total GPU, 1.40s total wall, 702x 
Pass: Batch: 1.868179ms GPU, 1.31s total GPU, 1.31s total wall, 702x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.305612ms GPU, 1.331437ms CPU, 0.66s total GPU, 0.71s total wall, 504x 
Pass: Batch: 1.321246ms GPU, 0.67s total GPU, 0.67s total wall, 504x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.297973ms GPU, 2.323034ms CPU, 1.33s total GPU, 1.39s total wall, 578x 
Pass: Batch: 2.305864ms GPU, 1.33s total GPU, 1.33s total wall, 578x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.726210ms GPU, 2.751239ms CPU, 1.41s total GPU, 1.46s total wall, 518x 
Pass: Batch: 2.737628ms GPU, 1.42s total GPU, 1.42s total wall, 518x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.113858ms GPU, 4.139396ms CPU, 1.41s total GPU, 1.44s total wall, 342x 
Pass: Batch: 4.123459ms GPU, 1.41s total GPU, 1.41s total wall, 342x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.724405ms GPU, 4.750409ms CPU, 2.55s total GPU, 2.60s total wall, 540x 
Pass: Batch: 4.737987ms GPU, 2.56s total GPU, 2.56s total wall, 540x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.626499ms GPU, 4.651804ms CPU, 2.54s total GPU, 2.59s total wall, 550x 
Pass: Batch: 4.619359ms GPU, 2.54s total GPU, 2.54s total wall, 550x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.903390ms GPU, 2.930688ms CPU, 1.76s total GPU, 1.82s total wall, 606x 
Pass: Batch: 2.928772ms GPU, 1.77s total GPU, 1.77s total wall, 606x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.100544ms GPU, 3.125709ms CPU, 1.42s total GPU, 1.46s total wall, 458x 
Pass: Batch: 3.107630ms GPU, 1.42s total GPU, 1.42s total wall, 458x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.463564ms GPU, 2.488410ms CPU, 1.23s total GPU, 1.28s total wall, 500x 
Pass: Batch: 2.472155ms GPU, 1.24s total GPU, 1.24s total wall, 500x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.912748ms GPU, 3.937546ms CPU, 1.32s total GPU, 1.36s total wall, 338x 
Pass: Batch: 3.903424ms GPU, 1.32s total GPU, 1.32s total wall, 338x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.536185ms GPU, 3.561401ms CPU, 1.59s total GPU, 1.64s total wall, 450x 
Pass: Batch: 3.531933ms GPU, 1.59s total GPU, 1.59s total wall, 450x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.296247ms GPU, 3.321261ms CPU, 1.73s total GPU, 1.78s total wall, 526x 
Pass: Batch: 3.325783ms GPU, 1.75s total GPU, 1.75s total wall, 526x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.771453ms GPU, 3.797607ms CPU, 1.70s total GPU, 1.75s total wall, 452x 
Pass: Batch: 3.764532ms GPU, 1.70s total GPU, 1.70s total wall, 452x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.154581ms GPU, 8.180092ms CPU, 4.81s total GPU, 4.86s total wall, 590x 
Pass: Batch: 8.148011ms GPU, 4.81s total GPU, 4.81s total wall, 590x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.294306ms GPU, 4.319121ms CPU, 2.54s total GPU, 2.59s total wall, 592x 
Pass: Batch: 4.304522ms GPU, 2.55s total GPU, 2.55s total wall, 592x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.210145ms GPU, 2.235893ms CPU, 1.38s total GPU, 1.45s total wall, 624x 
Pass: Batch: 2.227655ms GPU, 1.39s total GPU, 1.39s total wall, 624x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.516063ms GPU, 2.539781ms CPU, 1.04s total GPU, 1.08s total wall, 412x 
Pass: Batch: 2.513117ms GPU, 1.04s total GPU, 1.04s total wall, 412x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.895896ms GPU, 2.919736ms CPU, 1.26s total GPU, 1.30s total wall, 434x 
Pass: Batch: 2.895473ms GPU, 1.26s total GPU, 1.26s total wall, 434x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.189924ms GPU, 3.215245ms CPU, 1.90s total GPU, 1.96s total wall, 596x 
Pass: Batch: 3.188923ms GPU, 1.90s total GPU, 1.90s total wall, 596x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.073004ms GPU, 4.098052ms CPU, 2.44s total GPU, 2.50s total wall, 600x 
Pass: Batch: 4.084550ms GPU, 2.45s total GPU, 2.45s total wall, 600x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.197751ms GPU, 4.221939ms CPU, 1.88s total GPU, 1.92s total wall, 448x 
Pass: Batch: 4.196002ms GPU, 1.88s total GPU, 1.88s total wall, 448x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 24.725772ms GPU, 24.751824ms CPU, 13.75s total GPU, 13.80s total wall, 556x 
Pass: Batch: 24.726028ms GPU, 13.75s total GPU, 13.75s total wall, 556x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.216891ms GPU, 15.242690ms CPU, 8.13s total GPU, 8.18s total wall, 534x 
Pass: Batch: 15.253800ms GPU, 8.15s total GPU, 8.15s total wall, 534x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.342798ms GPU, 3.367268ms CPU, 1.58s total GPU, 1.62s total wall, 474x 
Pass: Batch: 3.335857ms GPU, 1.58s total GPU, 1.58s total wall, 474x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.511537ms GPU, 3.536548ms CPU, 1.77s total GPU, 1.81s total wall, 504x 
Pass: Batch: 3.504581ms GPU, 1.77s total GPU, 1.77s total wall, 504x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.621428ms GPU, 3.646471ms CPU, 2.03s total GPU, 2.07s total wall, 560x 
Pass: Batch: 3.614819ms GPU, 2.02s total GPU, 2.02s total wall, 560x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.719383ms GPU, 5.744300ms CPU, 2.67s total GPU, 2.70s total wall, 466x 
Pass: Batch: 5.707420ms GPU, 2.66s total GPU, 2.66s total wall, 466x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.948388ms GPU, 1.973860ms CPU, 0.81s total GPU, 0.85s total wall, 414x 
Pass: Batch: 1.955996ms GPU, 0.81s total GPU, 0.81s total wall, 414x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.099326ms GPU, 2.124467ms CPU, 1.20s total GPU, 1.25s total wall, 570x 
Pass: Batch: 2.111213ms GPU, 1.20s total GPU, 1.20s total wall, 570x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.055493ms GPU, 2.080085ms CPU, 1.19s total GPU, 1.25s total wall, 580x 
Pass: Batch: 2.084306ms GPU, 1.21s total GPU, 1.21s total wall, 580x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.481535ms GPU, 2.505664ms CPU, 0.93s total GPU, 0.97s total wall, 376x 
Pass: Batch: 2.471884ms GPU, 0.93s total GPU, 0.93s total wall, 376x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.371303ms GPU, 2.396083ms CPU, 1.45s total GPU, 1.50s total wall, 610x 
Pass: Batch: 2.367669ms GPU, 1.44s total GPU, 1.44s total wall, 610x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.288595ms GPU, 2.313173ms CPU, 1.13s total GPU, 1.17s total wall, 494x 
Pass: Batch: 2.285394ms GPU, 1.13s total GPU, 1.13s total wall, 494x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.935048ms GPU, 2.959443ms CPU, 1.94s total GPU, 2.00s total wall, 662x 
Pass: Batch: 2.928940ms GPU, 1.94s total GPU, 1.94s total wall, 662x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.271198ms GPU, 3.295589ms CPU, 2.01s total GPU, 2.06s total wall, 614x 
Pass: Batch: 3.265994ms GPU, 2.01s total GPU, 2.01s total wall, 614x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.234593ms GPU, 2.259461ms CPU, 1.19s total GPU, 1.25s total wall, 534x 
Pass: Batch: 2.232320ms GPU, 1.19s total GPU, 1.19s total wall, 534x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.258867ms GPU, 2.283874ms CPU, 1.15s total GPU, 1.20s total wall, 510x 
Pass: Batch: 2.256117ms GPU, 1.15s total GPU, 1.15s total wall, 510x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.109245ms GPU, 3.133864ms CPU, 1.52s total GPU, 1.56s total wall, 488x 
Pass: Batch: 3.120153ms GPU, 1.52s total GPU, 1.52s total wall, 488x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.712277ms GPU, 2.736152ms CPU, 1.43s total GPU, 1.48s total wall, 528x 
Pass: Batch: 2.708858ms GPU, 1.43s total GPU, 1.43s total wall, 528x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.884437ms GPU, 2.911009ms CPU, 1.22s total GPU, 1.26s total wall, 424x 
Pass: Batch: 2.881688ms GPU, 1.22s total GPU, 1.22s total wall, 424x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.199926ms GPU, 5.224137ms CPU, 2.60s total GPU, 2.65s total wall, 500x 
Pass: Batch: 5.197289ms GPU, 2.60s total GPU, 2.60s total wall, 500x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.644987ms GPU, 5.669589ms CPU, 2.42s total GPU, 2.46s total wall, 428x 
Pass: Batch: 5.641884ms GPU, 2.41s total GPU, 2.41s total wall, 428x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.432298ms GPU, 8.457305ms CPU, 5.80s total GPU, 5.86s total wall, 688x 
Pass: Batch: 8.420434ms GPU, 5.79s total GPU, 5.79s total wall, 688x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.470870ms GPU, 1.495499ms CPU, 0.61s total GPU, 0.66s total wall, 418x 
Pass: Batch: 1.472889ms GPU, 0.62s total GPU, 0.62s total wall, 418x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.348805ms GPU, 1.373013ms CPU, 0.56s total GPU, 0.60s total wall, 414x 
Pass: Batch: 1.348113ms GPU, 0.56s total GPU, 0.56s total wall, 414x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.544117ms GPU, 1.569532ms CPU, 1.01s total GPU, 1.07s total wall, 652x 
Pass: Batch: 1.552632ms GPU, 1.01s total GPU, 1.01s total wall, 652x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.362374ms GPU, 1.387096ms CPU, 0.43s total GPU, 0.46s total wall, 314x 
Pass: Batch: 1.359584ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.577103ms GPU, 1.601760ms CPU, 0.60s total GPU, 0.64s total wall, 382x 
Pass: Batch: 1.575456ms GPU, 0.60s total GPU, 0.60s total wall, 382x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.579261ms GPU, 1.603837ms CPU, 0.74s total GPU, 0.79s total wall, 468x 
Pass: Batch: 1.566208ms GPU, 0.73s total GPU, 0.73s total wall, 468x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.798058ms GPU, 1.822797ms CPU, 0.57s total GPU, 0.60s total wall, 316x 
Pass: Batch: 1.775211ms GPU, 0.56s total GPU, 0.56s total wall, 316x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.741005ms GPU, 1.766357ms CPU, 0.60s total GPU, 0.64s total wall, 346x 
Pass: Batch: 1.757732ms GPU, 0.61s total GPU, 0.61s total wall, 346x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.001634ms GPU, 2.026561ms CPU, 0.63s total GPU, 0.67s total wall, 316x 
Pass: Batch: 1.999658ms GPU, 0.63s total GPU, 0.63s total wall, 316x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.266653ms GPU, 2.291198ms CPU, 0.94s total GPU, 0.98s total wall, 416x 
Pass: Batch: 2.264719ms GPU, 0.94s total GPU, 0.94s total wall, 416x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.475060ms GPU, 2.500020ms CPU, 1.24s total GPU, 1.29s total wall, 500x 
Pass: Batch: 2.472974ms GPU, 1.24s total GPU, 1.24s total wall, 500x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.495222ms GPU, 3.519788ms CPU, 2.17s total GPU, 2.22s total wall, 620x 
Pass: Batch: 3.490762ms GPU, 2.16s total GPU, 2.16s total wall, 620x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.659983ms GPU, 2.684677ms CPU, 1.36s total GPU, 1.41s total wall, 512x 
Pass: Batch: 2.670278ms GPU, 1.37s total GPU, 1.37s total wall, 512x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.289505ms GPU, 3.314144ms CPU, 1.49s total GPU, 1.53s total wall, 452x 
Pass: Batch: 3.286385ms GPU, 1.49s total GPU, 1.49s total wall, 452x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.629110ms GPU, 4.654222ms CPU, 2.68s total GPU, 2.73s total wall, 578x 
Pass: Batch: 4.655123ms GPU, 2.69s total GPU, 2.69s total wall, 578x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.148063ms GPU, 5.172657ms CPU, 3.08s total GPU, 3.13s total wall, 598x 
Pass: Batch: 5.154266ms GPU, 3.08s total GPU, 3.08s total wall, 598x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.152726ms GPU, 4.177536ms CPU, 2.43s total GPU, 2.48s total wall, 586x 
Pass: Batch: 4.146884ms GPU, 2.43s total GPU, 2.43s total wall, 586x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.931879ms GPU, 5.958359ms CPU, 4.79s total GPU, 4.87s total wall, 808x 
Pass: Batch: 5.899546ms GPU, 4.77s total GPU, 4.77s total wall, 808x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.548315ms GPU, 6.573567ms CPU, 5.89s total GPU, 5.97s total wall, 900x 
Pass: Batch: 6.543971ms GPU, 5.89s total GPU, 5.89s total wall, 900x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.444300ms GPU, 9.469481ms CPU, 5.35s total GPU, 5.40s total wall, 566x 
Pass: Batch: 9.440701ms GPU, 5.34s total GPU, 5.34s total wall, 566x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.082060ms GPU, 7.106028ms CPU, 2.42s total GPU, 2.46s total wall, 342x 
Pass: Batch: 7.078325ms GPU, 2.42s total GPU, 2.42s total wall, 342x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.097063ms GPU, 6.121906ms CPU, 2.01s total GPU, 2.05s total wall, 330x 
Pass: Batch: 6.099583ms GPU, 2.01s total GPU, 2.01s total wall, 330x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.563818ms GPU, 7.589428ms CPU, 3.96s total GPU, 4.01s total wall, 524x 
Pass: Batch: 7.557192ms GPU, 3.96s total GPU, 3.96s total wall, 524x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.515412ms GPU, 7.540598ms CPU, 3.16s total GPU, 3.20s total wall, 420x 
Pass: Batch: 7.508727ms GPU, 3.15s total GPU, 3.15s total wall, 420x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 19.304809ms GPU, 19.330980ms CPU, 12.78s total GPU, 12.84s total wall, 662x 
Pass: Batch: 19.291146ms GPU, 12.77s total GPU, 12.77s total wall, 662x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 23.430570ms GPU, 23.456167ms CPU, 14.95s total GPU, 15.00s total wall, 638x 
Pass: Batch: 23.411329ms GPU, 14.94s total GPU, 14.94s total wall, 638x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.069782ms GPU, 8.094445ms CPU, 3.18s total GPU, 3.22s total wall, 394x 
Pass: Batch: 8.069226ms GPU, 3.18s total GPU, 3.18s total wall, 394x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.249732ms GPU, 8.275325ms CPU, 3.09s total GPU, 3.12s total wall, 374x 
Pass: Batch: 8.248249ms GPU, 3.08s total GPU, 3.08s total wall, 374x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.206549ms GPU, 10.232148ms CPU, 5.08s total GPU, 5.13s total wall, 498x 
Pass: Batch: 10.214953ms GPU, 5.09s total GPU, 5.09s total wall, 498x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.625586ms GPU, 10.651264ms CPU, 7.71s total GPU, 7.78s total wall, 726x 
Pass: Batch: 10.616787ms GPU, 7.71s total GPU, 7.71s total wall, 726x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.717687ms GPU, 13.743689ms CPU, 9.60s total GPU, 9.66s total wall, 700x 
Pass: Batch: 13.707595ms GPU, 9.60s total GPU, 9.60s total wall, 700x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.894969ms GPU, 11.921474ms CPU, 8.09s total GPU, 8.15s total wall, 680x 
Pass: Batch: 11.892355ms GPU, 8.09s total GPU, 8.09s total wall, 680x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 69.968469ms GPU, 69.997374ms CPU, 15.04s total GPU, 15.06s total wall, 215x 
Pass: Batch: 69.917613ms GPU, 15.03s total GPU, 15.03s total wall, 215x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 35.324366ms GPU, 35.351738ms CPU, 14.98s total GPU, 15.02s total wall, 424x 
Pass: Batch: 35.295859ms GPU, 14.97s total GPU, 14.97s total wall, 424x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.113569ms GPU, 5.140108ms CPU, 1.83s total GPU, 1.87s total wall, 358x 
Pass: Batch: 5.108888ms GPU, 1.83s total GPU, 1.83s total wall, 358x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.450376ms GPU, 5.474909ms CPU, 2.21s total GPU, 2.26s total wall, 406x 
Pass: Batch: 5.448752ms GPU, 2.21s total GPU, 2.21s total wall, 406x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.450297ms GPU, 5.474928ms CPU, 1.70s total GPU, 1.73s total wall, 312x 
Pass: Batch: 5.448691ms GPU, 1.70s total GPU, 1.70s total wall, 312x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.830547ms GPU, 8.857161ms CPU, 2.90s total GPU, 2.93s total wall, 328x 
Pass: Batch: 8.828822ms GPU, 2.90s total GPU, 2.90s total wall, 328x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.704524ms GPU, 2.732398ms CPU, 1.13s total GPU, 1.18s total wall, 418x 
Pass: Batch: 2.702946ms GPU, 1.13s total GPU, 1.13s total wall, 418x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.871507ms GPU, 2.900305ms CPU, 1.03s total GPU, 1.08s total wall, 360x 
Pass: Batch: 2.869897ms GPU, 1.03s total GPU, 1.03s total wall, 360x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.040407ms GPU, 3.064469ms CPU, 1.00s total GPU, 1.04s total wall, 330x 
Pass: Batch: 3.038760ms GPU, 1.00s total GPU, 1.00s total wall, 330x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.330773ms GPU, 3.358644ms CPU, 1.05s total GPU, 1.08s total wall, 314x 
Pass: Batch: 3.329154ms GPU, 1.05s total GPU, 1.05s total wall, 314x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.097198ms GPU, 3.122272ms CPU, 1.05s total GPU, 1.08s total wall, 338x 
Pass: Batch: 3.095661ms GPU, 1.05s total GPU, 1.05s total wall, 338x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.090540ms GPU, 3.114383ms CPU, 1.29s total GPU, 1.33s total wall, 416x 
Pass: Batch: 3.088950ms GPU, 1.29s total GPU, 1.29s total wall, 416x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.339370ms GPU, 4.363766ms CPU, 1.83s total GPU, 1.88s total wall, 422x 
Pass: Batch: 4.335733ms GPU, 1.83s total GPU, 1.83s total wall, 422x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.172072ms GPU, 4.198117ms CPU, 2.07s total GPU, 2.12s total wall, 496x 
Pass: Batch: 4.170622ms GPU, 2.07s total GPU, 2.07s total wall, 496x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.102127ms GPU, 3.126392ms CPU, 1.25s total GPU, 1.29s total wall, 402x 
Pass: Batch: 3.100631ms GPU, 1.25s total GPU, 1.25s total wall, 402x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.799919ms GPU, 2.824051ms CPU, 0.93s total GPU, 0.97s total wall, 332x 
Pass: Batch: 2.798503ms GPU, 0.93s total GPU, 0.93s total wall, 332x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.490040ms GPU, 4.516129ms CPU, 1.66s total GPU, 1.70s total wall, 370x 
Pass: Batch: 4.488541ms GPU, 1.66s total GPU, 1.66s total wall, 370x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.184710ms GPU, 4.210506ms CPU, 1.64s total GPU, 1.68s total wall, 392x 
Pass: Batch: 4.183089ms GPU, 1.64s total GPU, 1.64s total wall, 392x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.281825ms GPU, 6.306591ms CPU, 1.97s total GPU, 2.01s total wall, 314x 
Pass: Batch: 6.280277ms GPU, 1.97s total GPU, 1.97s total wall, 314x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.091698ms GPU, 7.115428ms CPU, 2.98s total GPU, 3.02s total wall, 420x 
Pass: Batch: 7.090322ms GPU, 2.98s total GPU, 2.98s total wall, 420x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.225060ms GPU, 7.250053ms CPU, 2.63s total GPU, 2.67s total wall, 364x 
Pass: Batch: 7.223412ms GPU, 2.63s total GPU, 2.63s total wall, 364x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.164241ms GPU, 14.188843ms CPU, 6.01s total GPU, 6.05s total wall, 424x 
Pass: Batch: 14.162676ms GPU, 6.00s total GPU, 6.01s total wall, 424x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.164409ms GPU, 14.188725ms CPU, 4.96s total GPU, 5.00s total wall, 350x 
Pass: Batch: 14.162680ms GPU, 4.96s total GPU, 4.96s total wall, 350x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.580382ms GPU, 2.606779ms CPU, 1.17s total GPU, 1.22s total wall, 454x 
Pass: Batch: 2.578897ms GPU, 1.17s total GPU, 1.17s total wall, 454x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.756909ms GPU, 2.781874ms CPU, 0.88s total GPU, 0.91s total wall, 318x 
Pass: Batch: 2.755324ms GPU, 0.88s total GPU, 0.88s total wall, 318x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.491637ms GPU, 2.515829ms CPU, 0.96s total GPU, 1.00s total wall, 384x 
Pass: Batch: 2.490150ms GPU, 0.96s total GPU, 0.96s total wall, 384x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.975607ms GPU, 1.999125ms CPU, 0.68s total GPU, 0.72s total wall, 346x 
Pass: Batch: 1.974020ms GPU, 0.68s total GPU, 0.68s total wall, 346x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.663030ms GPU, 3.687674ms CPU, 1.47s total GPU, 1.52s total wall, 402x 
Pass: Batch: 3.661391ms GPU, 1.47s total GPU, 1.47s total wall, 402x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.499456ms GPU, 4.523849ms CPU, 0.04s total GPU, 0.05s total wall, 10x 
Pass: Batch: 4.497865ms GPU, 0.52s total GPU, 0.52s total wall, 116x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.676995ms GPU, 3.701980ms CPU, 1.38s total GPU, 1.42s total wall, 374x 
Pass: Batch: 3.675399ms GPU, 1.37s total GPU, 1.37s total wall, 374x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.514549ms GPU, 4.538924ms CPU, 2.09s total GPU, 2.14s total wall, 462x 
Pass: Batch: 4.512948ms GPU, 2.08s total GPU, 2.09s total wall, 462x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.809125ms GPU, 5.833274ms CPU, 3.01s total GPU, 3.06s total wall, 518x 
Pass: Batch: 5.807422ms GPU, 3.01s total GPU, 3.01s total wall, 518x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.471040ms GPU, 5.495008ms CPU, 1.86s total GPU, 1.90s total wall, 340x 
Pass: Batch: 5.469343ms GPU, 1.86s total GPU, 1.86s total wall, 340x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.661643ms GPU, 1.685066ms CPU, 0.60s total GPU, 0.64s total wall, 362x 
Pass: Batch: 1.660003ms GPU, 0.60s total GPU, 0.60s total wall, 362x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.646512ms GPU, 3.670702ms CPU, 1.20s total GPU, 1.23s total wall, 328x 
Pass: Batch: 3.645006ms GPU, 1.20s total GPU, 1.20s total wall, 328x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.267718ms GPU, 6.291090ms CPU, 2.57s total GPU, 2.61s total wall, 410x 
Pass: Batch: 6.266113ms GPU, 2.57s total GPU, 2.57s total wall, 410x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.911460ms GPU, 10.935925ms CPU, 5.13s total GPU, 5.18s total wall, 470x 
Pass: Batch: 10.910070ms GPU, 5.13s total GPU, 5.13s total wall, 470x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.024429ms GPU, 7.049389ms CPU, 2.36s total GPU, 2.40s total wall, 336x 
Pass: Batch: 7.022909ms GPU, 2.36s total GPU, 2.36s total wall, 336x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.021879ms GPU, 7.046062ms CPU, 2.86s total GPU, 2.91s total wall, 408x 
Pass: Batch: 7.020323ms GPU, 2.86s total GPU, 2.86s total wall, 408x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.627797ms GPU, 7.652376ms CPU, 3.48s total GPU, 3.53s total wall, 456x 
Pass: Batch: 7.626366ms GPU, 3.48s total GPU, 3.48s total wall, 456x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.358945ms GPU, 10.384262ms CPU, 4.12s total GPU, 4.17s total wall, 398x 
Pass: Batch: 10.357340ms GPU, 4.12s total GPU, 4.12s total wall, 398x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.880489ms GPU, 6.914548ms CPU, 5.89s total GPU, 5.99s total wall, 856x 
Pass: Batch: 6.878959ms GPU, 5.89s total GPU, 5.89s total wall, 856x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.284970ms GPU, 8.310296ms CPU, 3.61s total GPU, 3.66s total wall, 436x 
Pass: Batch: 8.283394ms GPU, 3.61s total GPU, 3.61s total wall, 436x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.778222ms GPU, 8.802938ms CPU, 3.74s total GPU, 3.79s total wall, 426x 
Pass: Batch: 8.776567ms GPU, 3.74s total GPU, 3.74s total wall, 426x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.201719ms GPU, 12.226646ms CPU, 7.00s total GPU, 7.07s total wall, 574x 
Pass: Batch: 12.200191ms GPU, 7.00s total GPU, 7.00s total wall, 574x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.457959ms GPU, 9.483918ms CPU, 4.86s total GPU, 4.92s total wall, 514x 
Pass: Batch: 9.456531ms GPU, 4.86s total GPU, 4.86s total wall, 514x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.665282ms GPU, 11.690614ms CPU, 6.49s total GPU, 6.55s total wall, 556x 
Pass: Batch: 11.663478ms GPU, 6.48s total GPU, 6.48s total wall, 556x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.412335ms GPU, 5.437307ms CPU, 2.62s total GPU, 2.67s total wall, 484x 
Pass: Batch: 5.410829ms GPU, 2.62s total GPU, 2.62s total wall, 484x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.366139ms GPU, 3.390545ms CPU, 1.16s total GPU, 1.20s total wall, 346x 
Pass: Batch: 3.364666ms GPU, 1.16s total GPU, 1.16s total wall, 346x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.507094ms GPU, 3.531056ms CPU, 1.75s total GPU, 1.81s total wall, 500x 
Pass: Batch: 3.505645ms GPU, 1.75s total GPU, 1.75s total wall, 500x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.698222ms GPU, 3.723202ms CPU, 1.18s total GPU, 1.21s total wall, 318x 
Pass: Batch: 3.696669ms GPU, 1.18s total GPU, 1.18s total wall, 318x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.697397ms GPU, 3.722829ms CPU, 1.52s total GPU, 1.57s total wall, 412x 
Pass: Batch: 3.695874ms GPU, 1.52s total GPU, 1.52s total wall, 412x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.466224ms GPU, 11.491768ms CPU, 3.46s total GPU, 3.50s total wall, 302x 
Pass: Batch: 11.464630ms GPU, 3.46s total GPU, 3.46s total wall, 302x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.245220ms GPU, 12.272719ms CPU, 3.89s total GPU, 3.93s total wall, 318x 
Pass: Batch: 12.243768ms GPU, 3.89s total GPU, 3.89s total wall, 318x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 48.498048ms GPU, 48.524008ms CPU, 14.99s total GPU, 15.02s total wall, 309x 
Pass: Batch: 48.496661ms GPU, 14.99s total GPU, 14.99s total wall, 309x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 27.260320ms GPU, 27.286101ms CPU, 11.23s total GPU, 11.28s total wall, 412x 
Pass: Batch: 27.258388ms GPU, 11.23s total GPU, 11.23s total wall, 412x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.279302ms GPU, 5.303735ms CPU, 1.88s total GPU, 1.91s total wall, 356x 
Pass: Batch: 5.277681ms GPU, 1.88s total GPU, 1.88s total wall, 356x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.618184ms GPU, 5.642130ms CPU, 2.03s total GPU, 2.07s total wall, 362x 
Pass: Batch: 5.616626ms GPU, 2.03s total GPU, 2.03s total wall, 362x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.618267ms GPU, 5.642558ms CPU, 2.40s total GPU, 2.45s total wall, 428x 
Pass: Batch: 5.616745ms GPU, 2.40s total GPU, 2.40s total wall, 428x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 9.006136ms GPU, 9.030570ms CPU, 3.46s total GPU, 3.50s total wall, 384x 
Pass: Batch: 9.004827ms GPU, 3.46s total GPU, 3.46s total wall, 384x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.871686ms GPU, 2.908862ms CPU, 1.38s total GPU, 1.43s total wall, 480x 
Pass: Batch: 2.870122ms GPU, 1.38s total GPU, 1.38s total wall, 480x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.038074ms GPU, 3.062506ms CPU, 1.04s total GPU, 1.07s total wall, 342x 
Pass: Batch: 3.036430ms GPU, 1.04s total GPU, 1.04s total wall, 342x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.206361ms GPU, 3.230258ms CPU, 1.10s total GPU, 1.14s total wall, 344x 
Pass: Batch: 3.204739ms GPU, 1.10s total GPU, 1.10s total wall, 344x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.842181ms GPU, 3.866438ms CPU, 1.19s total GPU, 1.22s total wall, 310x 
Pass: Batch: 3.840558ms GPU, 1.19s total GPU, 1.19s total wall, 310x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.300617ms GPU, 3.324953ms CPU, 1.78s total GPU, 1.84s total wall, 540x 
Pass: Batch: 3.298602ms GPU, 1.78s total GPU, 1.78s total wall, 540x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.301932ms GPU, 3.325983ms CPU, 1.79s total GPU, 1.84s total wall, 542x 
Pass: Batch: 3.299934ms GPU, 1.79s total GPU, 1.79s total wall, 542x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.764029ms GPU, 5.789593ms CPU, 2.13s total GPU, 2.17s total wall, 370x 
Pass: Batch: 5.762693ms GPU, 2.13s total GPU, 2.13s total wall, 370x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 4.348347ms GPU, 4.372494ms CPU, 1.49s total GPU, 1.52s total wall, 342x 
Pass: Batch: 4.346727ms GPU, 1.49s total GPU, 1.49s total wall, 342x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.269553ms GPU, 3.294338ms CPU, 1.29s total GPU, 1.33s total wall, 396x 
Pass: Batch: 3.266560ms GPU, 1.29s total GPU, 1.29s total wall, 396x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 2.974973ms GPU, 2.999327ms CPU, 1.14s total GPU, 1.17s total wall, 382x 
Pass: Batch: 2.972723ms GPU, 1.14s total GPU, 1.14s total wall, 382x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 4.665228ms GPU, 4.690109ms CPU, 1.78s total GPU, 1.82s total wall, 382x 
Pass: Batch: 4.663621ms GPU, 1.78s total GPU, 1.78s total wall, 382x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.992017ms GPU, 5.015515ms CPU, 2.11s total GPU, 2.15s total wall, 422x 
Pass: Batch: 4.990263ms GPU, 2.11s total GPU, 2.11s total wall, 422x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.463476ms GPU, 6.489331ms CPU, 2.34s total GPU, 2.38s total wall, 362x 
Pass: Batch: 6.461610ms GPU, 2.34s total GPU, 2.34s total wall, 362x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 7.279439ms GPU, 7.305208ms CPU, 2.55s total GPU, 2.58s total wall, 350x 
Pass: Batch: 7.277913ms GPU, 2.55s total GPU, 2.55s total wall, 350x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 7.779256ms GPU, 7.807905ms CPU, 4.22s total GPU, 4.27s total wall, 542x 
Pass: Batch: 7.777745ms GPU, 4.22s total GPU, 4.22s total wall, 542x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 14.346788ms GPU, 14.372958ms CPU, 5.77s total GPU, 5.81s total wall, 402x 
Pass: Batch: 14.345159ms GPU, 5.77s total GPU, 5.77s total wall, 402x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 14.518838ms GPU, 14.544919ms CPU, 6.10s total GPU, 6.14s total wall, 420x 
Pass: Batch: 14.517277ms GPU, 6.10s total GPU, 6.10s total wall, 420x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.765045ms GPU, 2.789269ms CPU, 0.97s total GPU, 1.00s total wall, 350x 
Pass: Batch: 2.763445ms GPU, 0.97s total GPU, 0.97s total wall, 350x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.941710ms GPU, 2.966099ms CPU, 1.28s total GPU, 1.32s total wall, 434x 
Pass: Batch: 2.940140ms GPU, 1.28s total GPU, 1.28s total wall, 434x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.667878ms GPU, 2.694461ms CPU, 1.08s total GPU, 1.12s total wall, 406x 
Pass: Batch: 2.666316ms GPU, 1.08s total GPU, 1.08s total wall, 406x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.157808ms GPU, 2.181927ms CPU, 0.72s total GPU, 0.75s total wall, 332x 
Pass: Batch: 2.156267ms GPU, 0.72s total GPU, 0.72s total wall, 332x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 3.843025ms GPU, 3.869098ms CPU, 1.54s total GPU, 1.59s total wall, 402x 
Pass: Batch: 3.841404ms GPU, 1.54s total GPU, 1.54s total wall, 402x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.678610ms GPU, 4.701813ms CPU, 1.82s total GPU, 1.85s total wall, 388x 
Pass: Batch: 4.677170ms GPU, 1.81s total GPU, 1.81s total wall, 388x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 3.856970ms GPU, 3.881788ms CPU, 1.45s total GPU, 1.49s total wall, 376x 
Pass: Batch: 3.855442ms GPU, 1.45s total GPU, 1.45s total wall, 376x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.694260ms GPU, 4.719358ms CPU, 1.67s total GPU, 1.71s total wall, 356x 
Pass: Batch: 4.692716ms GPU, 1.67s total GPU, 1.67s total wall, 356x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.981101ms GPU, 6.005444ms CPU, 2.42s total GPU, 2.46s total wall, 404x 
Pass: Batch: 5.979331ms GPU, 2.42s total GPU, 2.42s total wall, 404x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.642494ms GPU, 5.669742ms CPU, 2.19s total GPU, 2.23s total wall, 388x 
Pass: Batch: 5.640849ms GPU, 2.19s total GPU, 2.19s total wall, 388x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.723418ms GPU, 6.748736ms CPU, 2.03s total GPU, 2.06s total wall, 302x 
Pass: Batch: 6.721821ms GPU, 2.03s total GPU, 2.03s total wall, 302x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.825152ms GPU, 3.848799ms CPU, 1.32s total GPU, 1.36s total wall, 346x 
Pass: Batch: 3.823518ms GPU, 1.32s total GPU, 1.32s total wall, 346x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.457188ms GPU, 6.481476ms CPU, 2.82s total GPU, 2.86s total wall, 436x 
Pass: Batch: 6.455540ms GPU, 2.81s total GPU, 2.81s total wall, 436x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 11.102529ms GPU, 11.127488ms CPU, 4.02s total GPU, 4.06s total wall, 362x 
Pass: Batch: 11.100901ms GPU, 4.02s total GPU, 4.02s total wall, 362x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.757429ms GPU, 10.781851ms CPU, 5.08s total GPU, 5.12s total wall, 472x 
Pass: Batch: 10.755835ms GPU, 5.08s total GPU, 5.08s total wall, 472x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.206986ms GPU, 7.232192ms CPU, 2.39s total GPU, 2.43s total wall, 332x 
Pass: Batch: 7.205536ms GPU, 2.39s total GPU, 2.39s total wall, 332x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 7.807553ms GPU, 7.832823ms CPU, 3.37s total GPU, 3.42s total wall, 432x 
Pass: Batch: 7.805826ms GPU, 3.37s total GPU, 3.37s total wall, 432x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.541072ms GPU, 10.565518ms CPU, 3.54s total GPU, 3.57s total wall, 336x 
Pass: Batch: 10.539328ms GPU, 3.54s total GPU, 3.54s total wall, 336x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 12.660182ms GPU, 12.685152ms CPU, 4.96s total GPU, 5.00s total wall, 392x 
Pass: Batch: 12.658780ms GPU, 4.96s total GPU, 4.96s total wall, 392x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 8.465358ms GPU, 8.492060ms CPU, 3.61s total GPU, 3.65s total wall, 426x 
Pass: Batch: 8.463870ms GPU, 3.61s total GPU, 3.61s total wall, 426x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 8.958953ms GPU, 8.984339ms CPU, 4.55s total GPU, 4.60s total wall, 508x 
Pass: Batch: 8.957424ms GPU, 4.55s total GPU, 4.55s total wall, 508x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 12.382688ms GPU, 12.410666ms CPU, 6.34s total GPU, 6.39s total wall, 512x 
Pass: Batch: 12.381070ms GPU, 6.34s total GPU, 6.34s total wall, 512x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 9.637544ms GPU, 9.663098ms CPU, 5.07s total GPU, 5.12s total wall, 526x 
Pass: Batch: 9.635963ms GPU, 5.07s total GPU, 5.07s total wall, 526x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 28.251785ms GPU, 28.279389ms CPU, 9.78s total GPU, 9.81s total wall, 346x 
Pass: Batch: 28.249196ms GPU, 9.77s total GPU, 9.77s total wall, 346x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 47.994075ms GPU, 48.021497ms CPU, 14.97s total GPU, 15.01s total wall, 312x 
Pass: Batch: 47.988643ms GPU, 14.97s total GPU, 14.97s total wall, 312x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.864747ms GPU, 10.896241ms CPU, 3.65s total GPU, 3.69s total wall, 336x 
Pass: Batch: 10.863311ms GPU, 3.65s total GPU, 3.65s total wall, 336x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 11.004622ms GPU, 11.029998ms CPU, 4.82s total GPU, 4.86s total wall, 438x 
Pass: Batch: 11.003009ms GPU, 4.82s total GPU, 4.82s total wall, 438x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 16.913806ms GPU, 16.939545ms CPU, 7.24s total GPU, 7.28s total wall, 428x 
Pass: Batch: 16.911659ms GPU, 7.24s total GPU, 7.24s total wall, 428x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.090087ms GPU, 17.116148ms CPU, 9.16s total GPU, 9.21s total wall, 536x 
Pass: Batch: 17.091432ms GPU, 9.16s total GPU, 9.16s total wall, 536x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 23.118365ms GPU, 23.144883ms CPU, 13.55s total GPU, 13.61s total wall, 586x 
Pass: Batch: 23.114864ms GPU, 13.55s total GPU, 13.55s total wall, 586x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 26.193703ms GPU, 26.220661ms CPU, 9.53s total GPU, 9.57s total wall, 364x 
Pass: Batch: 26.192053ms GPU, 9.53s total GPU, 9.53s total wall, 364x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 77.755993ms GPU, 77.782979ms CPU, 15.01s total GPU, 15.03s total wall, 193x 
Pass: Batch: 77.755155ms GPU, 15.01s total GPU, 15.01s total wall, 193x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 52.966781ms GPU, 52.993106ms CPU, 14.99s total GPU, 15.02s total wall, 283x 
Pass: Batch: 52.962393ms GPU, 14.99s total GPU, 14.99s total wall, 283x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 805306368 |    328x |   1.678 ms | 0.44% |   1.652 ms | 0.19% | 487.378G |    328x |   1.652 ms | rel 4.54e-15 |
|  CCCL_fp64emu_unp_mid | 805306368 |    464x |   1.214 ms | 0.23% |   1.190 ms | 0.05% | 676.770G |    464x |   1.188 ms | rel 4.54e-15 |
|     CCCL_fp64emu_high | 805306368 |    362x |   2.449 ms | 0.20% |   2.424 ms | 0.03% | 332.214G |    362x |   2.427 ms |        0 ULP |
|      CCCL_fp64emu_mid | 805306368 |    372x |   1.506 ms | 0.26% |   1.482 ms | 0.06% | 543.447G |    372x |   1.481 ms | rel 4.11e-15 |
|             BFP64_58b | 805306368 |    390x | 102.532 us | 6.64% |  77.728 us | 0.49% |  10.361T |  19035x |  75.413 us |       finite |
|  uFP64_Exact_DualPipe | 603979776 |    656x | 531.306 us | 0.78% | 506.983 us | 0.21% |   1.191T |   1025x | 512.277 us |       finite |
|          Mesa_float64 | 805306368 |    346x |   2.690 ms | 0.59% |   2.666 ms | 0.58% | 302.105G |    346x |   2.659 ms |        0 ULP |
|             SoftFloat | 805306368 |    462x |   2.211 ms | 0.36% |   2.185 ms | 0.11% | 368.534G |    462x |   2.184 ms |        0 ULP |
|    uFP64_Exact_Native | 805306368 |    396x |   1.027 ms | 0.45% |   1.003 ms | 0.33% | 802.807G |    521x |   1.010 ms |        0 ULP |
|           uFP64_Exact | 805306368 |    666x |   1.021 ms | 0.61% | 996.832 us | 0.34% | 807.866G |    666x |   1.004 ms |        0 ULP |
|        uFP64_DualPipe | 805306368 |    604x | 610.066 us | 0.79% | 586.113 us | 0.63% |   1.374T |    895x | 584.050 us |       finite |
|             uFP64_61b | 805306368 |    546x | 803.131 us | 0.77% | 778.714 us | 0.30% |   1.034T |    671x | 775.633 us | rel 4.54e-15 |
|              TF72_72b | 805306368 |    416x | 916.747 us | 1.09% | 893.024 us | 1.11% | 901.774G |    565x | 924.601 us | rel 4.54e-15 |
|      CCCL_fp32mp2_mid | 805306368 |    624x | 257.531 us | 3.33% | 233.279 us | 2.67% |   3.452T |   2178x | 229.615 us | rel 8.22e-15 |
|              DF64_48b | 805306368 |    354x | 432.680 us | 1.65% | 408.187 us | 0.93% |   1.973T |   1278x | 423.020 us | rel 2.57e-14 |
|           Native_FP64 | 805306368 |    372x |   1.394 ms | 1.27% |   1.368 ms | 1.19% | 588.467G |    385x |   1.361 ms |        0 ULP |

## bench_mul

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high |  805306368 |    538x | 902.376 us | 1.08% | 872.706 us | 0.21% | 922.769G |    598x | 885.435 us | rel 1.33e-15 |
|  CCCL_fp64emu_unp_mid |  805306368 |    422x | 459.934 us | 1.61% | 435.614 us | 0.97% |   1.849T |   1200x | 439.390 us | rel 1.78e-15 |
|     CCCL_fp64emu_high |  805306368 |    330x |   2.018 ms | 0.62% |   1.994 ms | 0.59% | 403.775G |    330x |   1.989 ms |        0 ULP |
|      CCCL_fp64emu_mid |  805306368 |    426x | 824.350 us | 0.44% | 800.056 us | 0.06% |   1.007T |    653x | 809.564 us | rel 3.09e-14 |
|        BFP64_DualPipe | 1207959552 |    526x | 415.917 us | 3.11% | 381.529 us | 0.96% |   3.166T |   1370x | 377.176 us |       finite |
|             BFP64_58b |  805306368 |    350x | 329.375 us | 2.82% | 303.396 us | 0.16% |   2.654T |   1713x | 308.063 us |       finite |
|  uFP64_Exact_DualPipe |  603979776 |    680x | 465.665 us | 1.09% | 441.981 us | 0.86% |   1.367T |   1184x | 443.586 us |       finite |
|          Mesa_float64 |  805306368 |    362x |   2.235 ms | 0.68% |   2.210 ms | 0.61% | 364.370G |    362x |   2.196 ms |        0 ULP |
|             SoftFloat |  805306368 |    758x |   1.891 ms | 0.79% |   1.863 ms | 0.52% | 432.223G |    758x |   1.871 ms |        0 ULP |
|    uFP64_Exact_Native |  805306368 |    394x | 909.087 us | 0.94% | 876.964 us | 0.08% | 918.289G |    596x | 874.664 us |        0 ULP |
|           uFP64_Exact |  805306368 |    456x | 894.526 us | 1.65% | 860.812 us | 0.09% | 935.520G |    608x | 859.023 us |        0 ULP |
|        uFP64_DualPipe |  805306368 |    504x | 384.170 us | 1.89% | 359.570 us | 0.88% |   2.240T |   1456x | 361.234 us |       finite |
|             uFP64_61b |  805306368 |    506x | 456.095 us | 2.02% | 430.023 us | 1.05% |   1.873T |   1215x | 430.930 us | rel 2.22e-15 |
|         TF64_DualPipe |  528482304 |    846x | 303.796 us | 1.92% | 279.633 us | 0.65% |   1.890T |   1869x | 286.889 us |       finite |
|         TF64_Anchored |  805306368 |    376x | 556.878 us | 1.65% | 532.438 us | 1.05% |   1.512T |    984x | 532.500 us | rel 1.33e-15 |
|              TF72_72b |  805306368 |    932x |   1.069 ms | 1.34% |   1.044 ms | 1.27% | 771.148G |    932x |   1.059 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid |  805306368 |    594x | 190.663 us | 3.61% | 166.546 us | 2.68% |   4.835T |   3155x | 167.374 us | rel 1.18e-13 |
|              DF64_48b |  805306368 |    604x | 188.961 us | 2.48% | 165.236 us | 1.55% |   4.874T |   3134x | 163.962 us | rel 1.16e-13 |
|           Native_FP64 |  805306368 |    364x |   1.393 ms | 1.13% |   1.368 ms | 1.06% | 588.589G |    385x |   1.361 ms |        0 ULP |

## bench_fma

### [0] NVIDIA GeForce RTX 4090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high_fma |  805306368 |    344x |   3.272 ms | 0.24% |   3.247 ms | 0.14% | 248.025G |    344x |   3.264 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  805306368 |    764x |   3.296 ms | 0.73% |   3.271 ms | 0.72% | 246.203G |    764x |   3.289 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_mad |  805306368 |    392x |   1.692 ms | 0.54% |   1.668 ms | 0.50% | 482.843G |    392x |   1.663 ms | rel 8.68e-16 |
|     CCCL_fp64emu_high_fma |  805306368 |    328x |   4.639 ms | 0.12% |   4.614 ms | 0.03% | 174.537G |    328x |   4.612 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad |  805306368 |    492x |   2.981 ms | 0.32% |   2.955 ms | 0.03% | 272.507G |    492x |   2.953 ms | rel 6.51e-16 |
|     TriPipe_TC_BFP_Native | 2013265920 |    336x | 546.123 us | 0.86% | 521.853 us | 0.10% |   3.858T |    999x | 520.115 us |       finite |
|           Ozaki2_DualPipe | 1654652928 |    318x | 105.722 us | 2.32% |  82.244 us | 0.56% |  20.119T |  18159x |  80.237 us |       finite |
|             Ozaki2_CRT_S8 | 3221225472 |    322x | 172.197 us | 2.94% | 148.196 us | 0.29% |  21.736T |   3449x | 146.600 us |       finite |
|            TC_FP64_MMA_S8 |  805306368 |    452x | 171.682 us | 3.39% | 147.344 us | 0.23% |   5.465T |   3453x | 145.349 us |       finite |
|            BFP64_DualPipe | 1811939328 |    608x | 630.685 us | 1.29% | 605.067 us | 0.14% |   2.995T |    862x | 605.304 us |       finite |
|        BFP64_SplitAcc_58b |  805306368 |    322x | 324.733 us | 1.85% | 300.255 us | 0.19% |   2.682T |   1730x | 299.060 us |       finite |
|      uFP64_Exact_DualPipe |  805306368 |    386x | 852.778 us | 0.94% | 827.344 us | 0.09% | 973.363G |    632x | 842.281 us |       finite |
|                 SoftFloat |  805306368 |    330x |   3.565 ms | 0.73% |   3.540 ms | 0.71% | 227.498G |    330x |   3.532 ms |        0 ULP |
|        uFP64_Exact_Native |  805306368 |    396x |   1.701 ms | 0.50% |   1.676 ms | 0.40% | 480.431G |    396x |   1.677 ms |        0 ULP |
|               uFP64_Exact |  805306368 |    452x |   1.685 ms | 0.20% |   1.660 ms | 0.05% | 484.991G |    452x |   1.658 ms |        0 ULP |
|            uFP64_DualPipe | 1006632960 |    318x | 948.740 us | 0.60% | 924.114 us | 0.06% |   1.089T |    566x | 922.085 us |       finite |
|                 uFP64_61b |  805306368 |    390x |   1.234 ms | 0.56% |   1.209 ms | 0.05% | 665.985G |    433x |   1.207 ms | rel 1.08e-15 |
|          TF72_Kouya26_72b |  805306368 |   1096x |   1.574 ms | 1.57% |   1.549 ms | 1.56% | 519.965G |   1096x |   1.568 ms | rel 8.68e-16 |
|          CCCL_fp32mp2_low |  805306368 |    504x | 321.083 us | 3.47% | 294.361 us | 3.05% |   2.736T |   1791x | 295.975 us | rel 4.06e-13 |
|          CCCL_fp32mp2_mid |  805306368 |    576x | 343.181 us | 2.33% | 317.991 us | 1.20% |   2.532T |   1642x | 325.712 us | rel 6.01e-14 |
|             DF64_Lazy_48b |  805306368 |    628x | 242.454 us | 3.40% | 217.057 us | 1.51% |   3.710T |   2402x | 219.784 us | rel 1.15e-04 |
|              DF64_Opt_48b |  805306368 |    552x | 364.462 us | 1.95% | 340.514 us | 1.39% |   2.365T |   1529x | 347.446 us | rel 8.89e-14 |
|          DF64_Kouya26_48b |  805306368 |    362x | 401.593 us | 3.29% | 374.218 us | 1.56% |   2.152T |   1412x | 378.490 us | rel 6.59e-14 |
|               Native_FP64 |  805306368 |    340x |   1.395 ms | 1.26% |   1.371 ms | 1.24% | 587.498G |    384x |   1.361 ms |        0 ULP |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 4090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div | CCCL_fp64emu_unp_mid | 201326592 |    668x |   1.041 ms | 0.68% |   1.016 ms | 0.46% | 198.149G |    668x |   1.035 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 201326592 |    316x | 957.579 us | 0.30% | 933.856 us | 0.24% | 215.586G |    560x | 931.456 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 201326592 |    472x |   1.896 ms | 0.83% |   1.867 ms | 0.59% | 107.858G |    472x |   1.879 ms | rel 1.76e-16 |
|   div |    CCCL_fp64emu_high | 201326592 |    674x |   1.138 ms | 0.63% |   1.114 ms | 0.46% | 180.757G |    674x |   1.125 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 201326592 |    330x |   1.089 ms | 0.83% |   1.065 ms | 0.58% | 189.117G |    492x |   1.062 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 201326592 |    672x |   2.208 ms | 0.61% |   2.183 ms | 0.58% |  92.219G |    672x |   2.190 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 119537664 |    340x | 324.158 us | 2.24% | 299.262 us | 0.22% | 399.441G |   1742x | 310.296 us |       finite |
|  sqrt |         Mesa_float64 | 201326592 |    442x |   1.613 ms | 0.37% |   1.589 ms | 0.25% | 126.691G |    442x |   1.606 ms |        0 ULP |
|   div |            SoftFloat | 201326592 |    392x |   1.096 ms | 0.92% |   1.070 ms | 0.57% | 188.126G |    489x |   1.065 ms |        0 ULP |
|  sqrt |            SoftFloat | 201326592 |    430x | 851.555 us | 0.92% | 826.282 us | 0.08% | 243.654G |    633x | 837.101 us |        0 ULP |
|   div |   uFP64_Exact_Native | 201326592 |    408x | 601.995 us | 1.35% | 576.758 us | 0.09% | 349.066G |    904x | 576.236 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 201326592 |    358x | 422.380 us | 1.48% | 398.103 us | 0.66% | 505.714G |   1311x | 403.451 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 201326592 |    540x | 328.979 us | 1.68% | 304.901 us | 1.04% | 660.302G |   1713x | 304.866 us |        0 ULP |
|   div |          uFP64_Exact | 201326592 |    628x | 594.277 us | 1.32% | 569.905 us | 0.92% | 353.263G |    922x | 578.501 us |        0 ULP |
|  sqrt |          uFP64_Exact | 201326592 |    574x | 421.449 us | 1.65% | 397.661 us | 1.29% | 506.277G |   1327x | 399.660 us |        0 ULP |
| rsqrt |          uFP64_Exact | 201326592 |    484x | 330.186 us | 2.12% | 305.762 us | 1.39% | 658.443G |   1713x | 304.848 us |        0 ULP |
|   div |       uFP64_DualPipe | 113246208 |    480x | 258.224 us | 2.42% | 233.746 us | 0.92% | 484.485G |   2225x | 233.684 us |       finite |
|   div |      uFP64_Cubic_60b | 201326592 |    590x | 474.975 us | 1.47% | 450.776 us | 0.81% | 446.622G |   1160x | 450.920 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 201326592 |    682x | 311.135 us | 2.74% | 285.539 us | 0.68% | 705.075G |   1816x | 286.405 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 201326592 |    532x | 313.671 us | 2.66% | 287.936 us | 0.97% | 699.206G |   1810x | 286.592 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 201326592 |    626x | 115.528 us | 1.94% |  92.001 us | 0.94% |   2.188T |   5466x |  93.800 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 201326592 |    682x | 248.592 us | 2.76% | 224.665 us | 2.45% | 896.121G |   2336x | 220.237 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 201326592 |    304x | 240.408 us | 4.56% | 213.569 us | 0.23% | 942.676G |   2401x | 212.410 us | rel 3.70e-15 |
|   div |         DF64_Opt_48b | 201326592 |    336x | 118.088 us | 4.80% |  94.120 us | 0.53% |   2.139T |   5298x |  96.021 us | rel 1.19e-13 |
|   div |          Native_FP64 | 201326592 |    364x |   2.580 ms | 1.34% |   2.554 ms | 1.33% |  78.815G |    364x |   2.542 ms |        0 ULP |
|  sqrt |          Native_FP64 | 201326592 |    432x |   2.578 ms | 0.27% |   2.553 ms | 0.02% |  78.873G |    432x |   2.549 ms |        0 ULP |
| rsqrt |          Native_FP64 | 201326592 |    876x |   1.667 ms | 0.09% |   1.643 ms | 0.03% | 122.534G |    876x |   1.641 ms |        0 ULP |

## bench_math

### [0] NVIDIA GeForce RTX 4090

|      Op       | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |         uFP64_Fast | 100663296 |    338x |   1.421 ms | 0.33% |   1.397 ms | 0.16% |  72.039G |    374x |   1.418 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 100663296 |    468x |   1.437 ms | 0.71% |   1.412 ms | 0.42% |  71.301G |    468x |   1.416 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 100663296 |    466x |   1.504 ms | 0.31% |   1.480 ms | 0.07% |  68.007G |    466x |   1.478 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 100663296 |    332x |   1.497 ms | 0.43% |   1.472 ms | 0.04% |  68.395G |    356x |   1.474 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 100663296 |    312x |   1.357 ms | 0.82% |   1.330 ms | 0.25% |  75.669G |    393x |   1.328 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 100663296 |    474x |   1.370 ms | 0.14% |   1.346 ms | 0.06% |  74.767G |    474x |   1.345 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 100663296 |    428x |   1.477 ms | 0.58% |   1.453 ms | 0.32% |  69.299G |    428x |   1.451 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 100663296 |    482x |   1.384 ms | 0.38% |   1.360 ms | 0.06% |  74.039G |    482x |   1.369 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 100663296 |    306x |   1.160 ms | 0.89% |   1.134 ms | 0.16% |  88.788G |    462x |   1.137 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 100663296 |    400x |   1.153 ms | 0.61% |   1.128 ms | 0.26% |  89.225G |    464x |   1.128 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 100663296 |    332x |   1.837 ms | 0.27% |   1.813 ms | 0.23% |  55.512G |    332x |   1.823 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 100663296 |    494x |   1.719 ms | 0.77% |   1.695 ms | 0.74% |  59.391G |    494x |   1.698 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 100663296 |    538x |   3.857 ms | 0.57% |   3.831 ms | 0.51% |  26.274G |    538x |   3.844 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 100663296 |    642x |   3.959 ms | 0.20% |   3.934 ms | 0.15% |  25.585G |    642x |   3.955 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 100663296 |    498x |   4.096 ms | 0.31% |   4.072 ms | 0.29% |  24.722G |    498x |   4.084 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 100663296 |    438x |   2.757 ms | 0.29% |   2.731 ms | 0.12% |  36.858G |    438x |   2.729 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 100663296 |    594x |   2.336 ms | 0.15% |   2.312 ms | 0.03% |  43.534G |    594x |   2.311 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 100663296 |    454x |   3.448 ms | 0.26% |   3.421 ms | 0.02% |  29.426G |    454x |   3.419 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 100663296 |    358x |   3.485 ms | 0.24% |   3.459 ms | 0.12% |  29.099G |    358x |   3.464 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 100663296 |    466x |   4.083 ms | 0.70% |   4.058 ms | 0.69% |  24.809G |    466x |   4.070 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 100663296 |    348x | 552.359 us | 1.45% | 527.279 us | 0.69% | 190.911G |    990x | 535.203 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 100663296 |    530x |   1.021 ms | 0.96% | 996.621 us | 0.79% | 101.005G |    530x | 996.279 us | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 100663296 |    344x |   1.137 ms | 0.48% |   1.113 ms | 0.06% |  90.452G |    471x |   1.111 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 100663296 |    376x | 911.500 us | 1.24% | 870.449 us | 0.07% | 115.645G |    601x | 868.630 us | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 100663296 |    372x |   1.032 ms | 0.69% |   1.007 ms | 0.06% |  99.988G |    520x |   1.004 ms | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 100663296 |    454x | 961.851 us | 0.46% | 937.638 us | 0.06% | 107.358G |    558x | 935.657 us | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 100663296 |    424x |   1.114 ms | 0.31% |   1.090 ms | 0.06% |  92.366G |    480x |   1.088 ms | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 100663296 |    432x |   1.179 ms | 0.63% |   1.154 ms | 0.06% |  87.237G |    454x |   1.152 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 100663296 |    528x |   1.329 ms | 0.65% |   1.303 ms | 0.05% |  77.252G |    528x |   1.301 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 100663296 |    592x |   1.497 ms | 0.44% |   1.472 ms | 0.04% |  68.387G |    592x |   1.470 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 100663296 |    428x |   1.708 ms | 0.67% |   1.683 ms | 0.54% |  59.799G |    428x |   1.686 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 100663296 |    440x | 899.985 us | 0.81% | 873.330 us | 0.06% | 115.264G |    598x | 871.518 us | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 100663296 |    336x | 895.288 us | 1.73% | 860.526 us | 0.08% | 116.979G |    606x | 858.421 us | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 100663296 |    528x |   1.551 ms | 0.41% |   1.525 ms | 0.04% |  65.992G |    528x |   1.524 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 100663296 |    414x |   2.529 ms | 0.32% |   2.503 ms | 0.03% |  40.224G |    414x |   2.514 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 100663296 |    464x |   2.847 ms | 0.21% |   2.821 ms | 0.03% |  35.679G |    464x |   2.820 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 100663296 |    326x |   2.570 ms | 0.70% |   2.545 ms | 0.62% |  39.557G |    326x |   2.550 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 100663296 |    476x |   1.602 ms | 0.77% |   1.578 ms | 0.74% |  63.786G |    476x |   1.583 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 100663296 |    450x |   1.696 ms | 0.26% |   1.672 ms | 0.04% |  60.199G |    450x |   1.670 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 100663296 |    388x |   2.777 ms | 0.26% |   2.752 ms | 0.02% |  36.576G |    388x |   2.750 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 100663296 |    306x |  10.222 ms | 0.21% |  10.196 ms | 0.21% |   9.873G |    306x |  10.198 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 100663296 |    358x |  11.840 ms | 0.18% |  11.814 ms | 0.18% |   8.520G |    358x |  11.816 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 100663296 |    368x |   2.868 ms | 0.42% |   2.844 ms | 0.37% |  35.399G |    368x |   2.846 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 100663296 |    446x |   3.017 ms | 1.07% |   2.992 ms | 1.04% |  33.645G |    446x |   3.019 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 100663296 |    436x |   8.351 ms | 0.55% |   8.325 ms | 0.55% |  12.092G |    436x |   8.299 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 100663296 |    318x |   5.132 ms | 0.51% |   5.108 ms | 0.51% |  19.707G |    318x |   5.108 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 100663296 |    358x |   2.151 ms | 0.30% |   2.126 ms | 0.03% |  47.338G |    358x |   2.152 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 100663296 |    322x |   2.454 ms | 0.42% |   2.430 ms | 0.40% |  41.431G |    322x |   2.446 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 100663296 |    328x |   2.790 ms | 0.49% |   2.766 ms | 0.48% |  36.395G |    328x |   2.798 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 100663296 |    326x |   3.058 ms | 0.32% |   3.033 ms | 0.26% |  33.191G |    326x |   3.048 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 100663296 |    420x |   3.848 ms | 0.30% |   3.822 ms | 0.06% |  26.338G |    420x |   3.819 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 100663296 |    324x |   3.863 ms | 0.35% |   3.837 ms | 0.31% |  26.234G |    324x |   3.837 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 100663296 |    456x |  24.954 ms | 0.03% |  24.927 ms | 0.01% |   4.038G |    456x |  24.927 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 100663296 |    536x |  14.717 ms | 0.96% |  14.691 ms | 0.97% |   6.852G |    536x |  14.719 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 100663296 |    410x |   1.628 ms | 0.94% |   1.604 ms | 0.90% |  62.767G |    410x |   1.601 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 100663296 |    676x |   1.621 ms | 1.03% |   1.597 ms | 1.03% |  63.024G |    676x |   1.588 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 100663296 |    400x |   1.677 ms | 0.63% |   1.653 ms | 0.63% |  60.905G |    400x |   1.648 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 100663296 |    424x |   2.710 ms | 0.16% |   2.686 ms | 0.02% |  37.477G |    424x |   2.682 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 100663296 |    418x |   1.471 ms | 0.34% |   1.447 ms | 0.04% |  69.584G |    418x |   1.443 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 100663296 |    330x |   1.479 ms | 0.51% |   1.454 ms | 0.04% |  69.214G |    360x |   1.450 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 100663296 |    434x |   1.593 ms | 0.76% |   1.568 ms | 0.04% |  64.206G |    434x |   1.563 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 100663296 |    428x |   2.588 ms | 0.64% |   2.563 ms | 0.60% |  39.272G |    428x |   2.558 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 100663296 |    468x |   3.363 ms | 0.18% |   3.338 ms | 0.05% |  30.154G |    468x |   3.335 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 100663296 |    350x |   3.319 ms | 0.23% |   3.293 ms | 0.05% |  30.564G |    350x |   3.291 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 100663296 |    318x |   3.771 ms | 0.27% |   3.747 ms | 0.24% |  26.868G |    318x |   3.747 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 100663296 |    378x |   3.499 ms | 0.17% |   3.475 ms | 0.04% |  28.972G |    378x |   3.471 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 100663296 |    528x |   3.349 ms | 0.85% |   3.325 ms | 0.84% |  30.278G |    528x |   3.334 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 100663296 |    610x |   3.352 ms | 0.66% |   3.326 ms | 0.64% |  30.262G |    610x |   3.331 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 100663296 |    510x |   3.554 ms | 0.64% |   3.528 ms | 0.62% |  28.529G |    510x |   3.549 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 100663296 |    378x |   2.944 ms | 0.35% |   2.920 ms | 0.30% |  34.476G |    378x |   2.919 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 100663296 |    324x |   3.368 ms | 0.23% |   3.343 ms | 0.05% |  30.115G |    324x |   3.341 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 100663296 |    402x |   3.427 ms | 0.12% |   3.403 ms | 0.02% |  29.577G |    402x |   3.401 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 100663296 |    388x |   5.074 ms | 0.18% |   5.049 ms | 0.12% |  19.937G |    388x |   5.048 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 100663296 |    834x |   4.517 ms | 0.93% |   4.492 ms | 0.93% |  22.412G |    834x |   4.526 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 100663296 |    458x | 613.391 us | 1.40% | 588.143 us | 0.69% | 171.154G |    887x | 590.528 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 100663296 |    496x |   1.093 ms | 0.21% |   1.069 ms | 0.05% |  94.160G |    496x |   1.067 ms | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 100663296 |    356x |   1.198 ms | 0.07% |   1.174 ms | 0.05% |  85.742G |    445x |   1.172 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 100663296 |    444x | 876.193 us | 0.80% | 851.000 us | 0.07% | 118.288G |    614x | 851.274 us | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 100663296 |    466x |   1.206 ms | 0.65% |   1.180 ms | 0.23% |  85.273G |    466x |   1.178 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 100663296 |    386x |   1.252 ms | 0.66% |   1.226 ms | 0.05% |  82.097G |    426x |   1.224 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 100663296 |    428x |   1.524 ms | 0.20% |   1.500 ms | 0.04% |  67.096G |    428x |   1.498 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 100663296 |    622x |   1.465 ms | 0.57% |   1.439 ms | 0.04% |  69.943G |    622x |   1.437 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 100663296 |    416x |   1.734 ms | 0.26% |   1.710 ms | 0.04% |  58.871G |    416x |   1.708 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 100663296 |    318x |   2.140 ms | 0.20% |   2.116 ms | 0.03% |  47.575G |    318x |   2.114 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 100663296 |    322x |   2.342 ms | 0.30% |   2.318 ms | 0.24% |  43.435G |    322x |   2.316 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 100663296 |    478x |   2.548 ms | 0.64% |   2.524 ms | 0.57% |  39.889G |    478x |   2.517 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 100663296 |    354x |   2.452 ms | 0.78% |   2.427 ms | 0.77% |  41.473G |    354x |   2.412 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 100663296 |    428x |   1.717 ms | 0.59% |   1.692 ms | 0.37% |  59.487G |    428x |   1.693 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 100663296 |    420x |   3.893 ms | 0.30% |   3.865 ms | 0.02% |  26.045G |    420x |   3.862 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 100663296 |    548x |   4.210 ms | 0.22% |   4.184 ms | 0.12% |  24.060G |    548x |   4.179 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 100663296 |    364x |   2.515 ms | 0.31% |   2.490 ms | 0.25% |  40.423G |    364x |   2.489 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 100663296 |    590x |   7.570 ms | 0.13% |   7.545 ms | 0.11% |  13.342G |    590x |   7.543 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 100663296 |    434x |   9.077 ms | 0.08% |   9.051 ms | 0.03% |  11.122G |    434x |   9.050 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 100663296 |    604x |   6.277 ms | 0.90% |   6.252 ms | 0.89% |  16.100G |    604x |   6.239 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 100663296 |    465x |  32.187 ms | 0.10% |  32.161 ms | 0.10% |   3.130G |    465x |  32.158 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 100663296 |    468x |  31.977 ms | 0.08% |  31.950 ms | 0.08% |   3.151G |    468x |  31.945 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 100663296 |    608x |  14.538 ms | 0.13% |  14.513 ms | 0.13% |   6.936G |    608x |  14.506 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 100663296 |    352x |   5.993 ms | 0.51% |   5.969 ms | 0.51% |  16.865G |    352x |   5.982 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 100663296 |    350x |  15.563 ms | 0.15% |  15.537 ms | 0.15% |   6.479G |    350x |  15.528 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 100663296 |    490x |  21.283 ms | 0.10% |  21.257 ms | 0.09% |   4.736G |    490x |  21.251 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 100663296 |    408x |   7.684 ms | 0.41% |   7.659 ms | 0.41% |  13.143G |    408x |   7.675 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 100663296 |    310x |   7.861 ms | 0.11% |   7.836 ms | 0.09% |  12.846G |    310x |   7.853 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 100663296 |    394x |   9.668 ms | 0.36% |   9.642 ms | 0.35% |  10.440G |    394x |   9.658 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 100663296 |    562x |   9.786 ms | 0.40% |   9.761 ms | 0.40% |  10.312G |    562x |   9.782 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 100663296 |    434x |  10.779 ms | 0.08% |  10.753 ms | 0.04% |   9.361G |    434x |  10.752 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 100663296 |    426x |  10.984 ms | 0.09% |  10.959 ms | 0.06% |   9.185G |    426x |  10.957 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 100663296 |    298x |  50.322 ms | 0.17% |  50.295 ms | 0.17% |   2.001G |    298x |  50.279 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 100663296 |    578x |  25.922 ms | 0.62% |  25.896 ms | 0.62% |   3.887G |    578x |  25.901 ms | rel 4.70e-15 |              - |
|           log | Narrow | uFP64_Exact_Native | 100663296 |    622x |   2.580 ms | 0.89% |   2.555 ms | 0.88% |  39.404G |    622x |   2.574 ms | rel 1.54e-16 |  0.0008% (794) |
|          log2 | Narrow | uFP64_Exact_Native | 100663296 |    610x |   2.688 ms | 0.70% |   2.663 ms | 0.68% |  37.798G |    610x |   2.668 ms | rel 4.11e-16 |  0.0008% (770) |
|         log10 | Narrow | uFP64_Exact_Native | 100663296 |    614x |   2.750 ms | 0.59% |   2.725 ms | 0.57% |  36.934G |    614x |   2.742 ms | rel 3.50e-16 |  0.0007% (716) |
|         log1p | Narrow | uFP64_Exact_Native | 100663296 |    646x |   3.180 ms | 0.38% |   3.155 ms | 0.33% |  31.908G |    646x |   3.164 ms | rel 2.87e-16 |  0.0008% (807) |
|           exp | Narrow | uFP64_Exact_Native | 100663296 |    420x |   1.833 ms | 0.25% |   1.809 ms | 0.22% |  55.636G |    420x |   1.822 ms | rel 2.70e-16 |  0.0001% (105) |
|          exp2 | Narrow | uFP64_Exact_Native | 100663296 |    438x |   1.940 ms | 0.47% |   1.916 ms | 0.41% |  52.534G |    438x |   1.929 ms | rel 3.17e-16 |  0.0001% (100) |
|         exp10 | Narrow | uFP64_Exact_Native | 100663296 |    728x |   1.910 ms | 0.54% |   1.883 ms | 0.31% |  53.460G |    728x |   1.899 ms | rel 2.72e-16 |   0.0001% (55) |
|         expm1 | Narrow | uFP64_Exact_Native | 100663296 |    448x |   2.098 ms | 0.35% |   2.073 ms | 0.22% |  48.551G |    448x |   2.078 ms | rel 3.48e-16 |  0.0004% (391) |
|           sin | Narrow | uFP64_Exact_Native | 100663296 |    548x |   2.061 ms | 0.36% |   2.037 ms | 0.28% |  49.423G |    548x |   2.036 ms | rel 2.38e-16 |  0.0001% (140) |
|           cos | Narrow | uFP64_Exact_Native | 100663296 |    484x |   1.838 ms | 0.51% |   1.814 ms | 0.48% |  55.493G |    484x |   1.825 ms | rel 2.58e-16 |  0.0001% (108) |
|           tan | Narrow | uFP64_Exact_Native | 100663296 |    474x |   2.454 ms | 0.39% |   2.429 ms | 0.29% |  41.443G |    474x |   2.427 ms | rel 2.04e-16 |  0.0002% (194) |
|        sincos | Narrow | uFP64_Exact_Native | 100663296 |    508x |   2.705 ms | 0.42% |   2.681 ms | 0.37% |  37.552G |    508x |   2.703 ms | rel 1.67e-16 |  0.0002% (248) |
|         sinpi | Narrow | uFP64_Exact_Native | 100663296 |    456x |   1.904 ms | 0.86% |   1.876 ms | 0.57% |  53.665G |    456x |   1.890 ms | rel 2.49e-16 |  0.0002% (181) |
|         cospi | Narrow | uFP64_Exact_Native | 100663296 |    548x |   2.222 ms | 0.56% |   2.197 ms | 0.51% |  45.824G |    548x |   2.196 ms | rel 7.60e-13 |  0.0002% (192) |
|      sincospi | Narrow | uFP64_Exact_Native | 100663296 |    528x |   2.905 ms | 0.77% |   2.877 ms | 0.61% |  34.988G |    528x |   2.892 ms | rel 2.65e-16 | 0.0012% (1174) |
|          atan | Narrow | uFP64_Exact_Native | 100663296 |    408x |   2.418 ms | 0.50% |   2.393 ms | 0.41% |  42.070G |    408x |   2.391 ms | rel 2.47e-16 |  0.0004% (394) |
|         atan2 | Narrow | uFP64_Exact_Native | 100663296 |    562x |   2.561 ms | 0.85% |   2.536 ms | 0.82% |  39.692G |    562x |   2.526 ms | rel 3.14e-16 |  0.0004% (374) |
|          asin | Narrow | uFP64_Exact_Native | 100663296 |    316x |   5.067 ms | 0.31% |   5.041 ms | 0.28% |  19.970G |    316x |   5.044 ms | rel 4.11e-16 |    0.0000% (9) |
|          acos | Narrow | uFP64_Exact_Native | 100663296 |    504x |   4.551 ms | 0.23% |   4.526 ms | 0.18% |  22.243G |    504x |   4.523 ms | rel 2.18e-16 |   0.0000% (22) |
|           pow | Narrow | uFP64_Exact_Native | 100663296 |    768x |   6.542 ms | 0.80% |   6.517 ms | 0.80% |  15.447G |    768x |   6.527 ms | rel 2.99e-16 | 0.0062% (6198) |
|          powi | Narrow | uFP64_Exact_Native | 100663296 |    602x |   1.402 ms | 1.04% |   1.377 ms | 0.93% |  73.112G |    602x |   1.387 ms | rel 3.70e-16 |   0.0000% (50) |
|          cbrt | Narrow | uFP64_Exact_Native | 100663296 |    414x |   1.341 ms | 0.58% |   1.315 ms | 0.06% |  76.543G |    414x |   1.313 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 100663296 |    382x |   1.535 ms | 0.33% |   1.510 ms | 0.06% |  66.669G |    382x |   1.508 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 100663296 |    378x |   1.270 ms | 0.77% |   1.246 ms | 0.75% |  80.771G |    422x |   1.257 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 100663296 |    568x |   1.395 ms | 0.62% |   1.370 ms | 0.52% |  73.488G |    568x |   1.380 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 100663296 |    308x |   1.408 ms | 0.96% |   1.377 ms | 0.18% |  73.080G |    380x |   1.382 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 100663296 |    372x |   1.620 ms | 0.50% |   1.596 ms | 0.45% |  63.057G |    372x |   1.593 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 100663296 |    466x |   1.571 ms | 0.73% |   1.544 ms | 0.23% |  65.177G |    466x |   1.557 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 100663296 |    542x |   1.804 ms | 0.91% |   1.780 ms | 0.90% |  56.554G |    542x |   1.794 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 100663296 |    388x |   1.645 ms | 0.56% |   1.620 ms | 0.50% |  62.129G |    388x |   1.616 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 100663296 |    558x |   1.854 ms | 0.30% |   1.829 ms | 0.05% |  55.024G |    558x |   1.831 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 100663296 |    884x |   1.333 ms | 0.70% |   1.308 ms | 0.56% |  76.945G |    884x |   1.312 ms | rel 4.19e-16 |  0.0002% (181) |
|          cosh | Narrow | uFP64_Exact_Native | 100663296 |    446x |   2.326 ms | 0.42% |   2.301 ms | 0.35% |  43.751G |    446x |   2.326 ms | rel 3.91e-16 |   0.0001% (90) |
|          tanh | Narrow | uFP64_Exact_Native | 100663296 |    358x |   2.764 ms | 0.38% |   2.740 ms | 0.34% |  36.738G |    358x |   2.747 ms | rel 2.49e-16 |  0.0002% (202) |
|         asinh | Narrow | uFP64_Exact_Native | 100663296 |    376x |   4.163 ms | 0.51% |   4.138 ms | 0.51% |  24.325G |    376x |   4.144 ms | rel 2.44e-16 |  0.0002% (193) |
|         acosh | Narrow | uFP64_Exact_Native | 100663296 |    528x |   4.785 ms | 0.38% |   4.760 ms | 0.36% |  21.148G |    528x |   4.769 ms | rel 3.55e-16 |  0.0002% (189) |
|         atanh | Narrow | uFP64_Exact_Native | 100663296 |    490x |   4.588 ms | 0.61% |   4.563 ms | 0.59% |  22.061G |    490x |   4.563 ms | rel 3.98e-16 |  0.0008% (757) |
|           erf | Narrow | uFP64_Exact_Native | 100663296 |    528x |   2.938 ms | 0.57% |   2.913 ms | 0.59% |  34.559G |    528x |   2.927 ms | rel 2.25e-16 |  0.0002% (189) |
|          erfc | Narrow | uFP64_Exact_Native | 100663296 |    756x |   3.120 ms | 0.52% |   3.096 ms | 0.49% |  32.516G |    756x |   3.108 ms | rel 2.34e-16 | 0.0015% (1515) |
|         erfcx | Narrow | uFP64_Exact_Native | 100663296 |    666x |   2.518 ms | 0.50% |   2.493 ms | 0.45% |  40.375G |    666x |   2.505 ms | rel 3.57e-16 |   0.0000% (40) |
|        erfinv | Narrow | uFP64_Exact_Native | 100663296 |    322x |   3.912 ms | 0.84% |   3.888 ms | 0.83% |  25.894G |    322x |   3.872 ms | rel 4.54e-16 |    0.0000% (4) |
|       erfcinv | Narrow | uFP64_Exact_Native | 100663296 |    362x |   3.572 ms | 0.29% |   3.546 ms | 0.21% |  28.385G |    362x |   3.561 ms | rel 5.58e-16 |    0.0000% (3) |
|       normcdf | Narrow | uFP64_Exact_Native | 100663296 |    754x |   3.320 ms | 1.15% |   3.295 ms | 1.13% |  30.547G |    754x |   3.314 ms | rel 3.25e-16 |  0.0002% (181) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 100663296 |    470x |   3.852 ms | 0.70% |   3.826 ms | 0.70% |  26.308G |    470x |   3.826 ms | rel 1.09e-13 |    0.0000% (9) |
|        lgamma | Narrow | uFP64_Exact_Native | 100663296 |    614x |   8.277 ms | 0.21% |   8.252 ms | 0.21% |  12.198G |    614x |   8.246 ms | rel 3.87e-16 |  0.0001% (110) |
|        tgamma | Narrow | uFP64_Exact_Native | 100663296 |    434x |   4.343 ms | 0.47% |   4.318 ms | 0.44% |  23.313G |    434x |   4.318 ms | rel 3.40e-16 |   0.0001% (74) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 100663296 |    684x |   2.237 ms | 0.61% |   2.210 ms | 0.44% |  45.539G |    684x |   2.228 ms | rel 2.08e-16 |    0.0000% (6) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 100663296 |    420x |   2.528 ms | 0.38% |   2.503 ms | 0.26% |  40.222G |    420x |   2.514 ms | rel 4.30e-16 |    0.0000% (8) |
|            j0 | Narrow | uFP64_Exact_Native | 100663296 |    518x |   2.921 ms | 0.34% |   2.897 ms | 0.33% |  34.749G |    518x |   2.912 ms | rel 5.91e-16 |   0.0000% (26) |
|            j1 | Narrow | uFP64_Exact_Native | 100663296 |    542x |   3.186 ms | 0.44% |   3.161 ms | 0.41% |  31.842G |    542x |   3.174 ms | rel 2.29e-16 |   0.0001% (78) |
|            y0 | Narrow | uFP64_Exact_Native | 100663296 |    422x |   4.136 ms | 0.23% |   4.110 ms | 0.19% |  24.492G |    422x |   4.107 ms | rel 4.94e-16 |  0.0001% (115) |
|            y1 | Narrow | uFP64_Exact_Native | 100663296 |    474x |   4.277 ms | 0.24% |   4.252 ms | 0.23% |  23.675G |    474x |   4.248 ms | rel 5.40e-16 |  0.0002% (207) |
|            jn | Narrow | uFP64_Exact_Native | 100663296 |    378x |  25.065 ms | 0.03% |  25.038 ms | 0.01% |   4.020G |    378x |  25.037 ms | rel 4.24e-16 |   0.0000% (13) |
|            yn | Narrow | uFP64_Exact_Native | 100663296 |    566x |  15.199 ms | 0.68% |  15.172 ms | 0.68% |   6.635G |    566x |  15.216 ms | rel 7.72e-16 |   0.0001% (55) |
|           log |   Wide | uFP64_Exact_Native | 100663296 |    682x |   3.411 ms | 0.61% |   3.386 ms | 0.59% |  29.729G |    682x |   3.374 ms |        0 ULP |  0.0008% (804) |
|          log2 |   Wide | uFP64_Exact_Native | 100663296 |    612x |   3.562 ms | 0.72% |   3.537 ms | 0.70% |  28.463G |    612x |   3.531 ms | rel 2.50e-14 |  0.0006% (648) |
|         log10 |   Wide | uFP64_Exact_Native | 100663296 |    630x |   3.675 ms | 0.62% |   3.650 ms | 0.59% |  27.580G |    630x |   3.645 ms | rel 2.68e-14 | 0.0010% (1020) |
|         log1p |   Wide | uFP64_Exact_Native | 100663296 |    676x |   5.750 ms | 0.26% |   5.726 ms | 0.25% |  17.580G |    676x |   5.720 ms |        0 ULP |  0.0006% (588) |
|           exp |   Wide | uFP64_Exact_Native | 100663296 |    480x |   1.961 ms | 0.31% |   1.937 ms | 0.25% |  51.976G |    480x |   1.937 ms | rel 1.98e-16 |   0.0000% (36) |
|          exp2 |   Wide | uFP64_Exact_Native | 100663296 |    504x |   2.108 ms | 0.27% |   2.084 ms | 0.24% |  48.301G |    504x |   2.092 ms | rel 2.03e-16 |   0.0001% (84) |
|         exp10 |   Wide | uFP64_Exact_Native | 100663296 |    410x |   2.067 ms | 0.27% |   2.043 ms | 0.17% |  49.266G |    410x |   2.052 ms | rel 3.90e-16 |   0.0000% (24) |
|         expm1 |   Wide | uFP64_Exact_Native | 100663296 |    494x |   2.513 ms | 0.39% |   2.489 ms | 0.35% |  40.442G |    494x |   2.482 ms | rel 1.98e-16 |  0.0003% (288) |
|           sin |   Wide | uFP64_Exact_Native | 100663296 |    450x |   2.386 ms | 0.46% |   2.361 ms | 0.39% |  42.632G |    450x |   2.371 ms | rel 1.32e-15 | 0.0021% (2124) |
|           cos |   Wide | uFP64_Exact_Native | 100663296 |    632x |   2.329 ms | 0.51% |   2.304 ms | 0.40% |  43.694G |    632x |   2.300 ms | rel 2.84e-16 | 0.0021% (2100) |
|           tan |   Wide | uFP64_Exact_Native | 100663296 |    450x |   2.969 ms | 0.47% |   2.944 ms | 0.42% |  34.194G |    450x |   2.938 ms | rel 2.93e-16 | 0.0035% (3516) |
|        sincos |   Wide | uFP64_Exact_Native | 100663296 |    690x |   3.320 ms | 0.50% |   3.295 ms | 0.48% |  30.546G |    690x |   3.291 ms | rel 3.56e-16 | 0.0042% (4224) |
|         sinpi |   Wide | uFP64_Exact_Native | 100663296 |    466x |   2.259 ms | 0.29% |   2.235 ms | 0.20% |  45.047G |    466x |   2.232 ms | rel 6.21e-16 |  0.0002% (156) |
|         cospi |   Wide | uFP64_Exact_Native | 100663296 |    530x |   2.303 ms | 0.39% |   2.278 ms | 0.27% |  44.193G |    530x |   2.274 ms | rel 4.34e-16 |  0.0002% (180) |
|      sincospi |   Wide | uFP64_Exact_Native | 100663296 |    504x |   3.152 ms | 0.36% |   3.127 ms | 0.32% |  32.190G |    504x |   3.123 ms | rel 1.82e-15 | 0.0012% (1224) |
|          atan |   Wide | uFP64_Exact_Native | 100663296 |    664x |   2.754 ms | 0.43% |   2.730 ms | 0.39% |  36.877G |    664x |   2.728 ms | rel 8.48e-16 |  0.0002% (240) |
|         atan2 |   Wide | uFP64_Exact_Native | 100663296 |    418x |   2.916 ms | 0.53% |   2.888 ms | 0.40% |  34.857G |    418x |   2.870 ms | rel 6.53e-16 |  0.0003% (336) |
|          asin |   Wide | uFP64_Exact_Native | 100663296 |    362x |   5.232 ms | 0.11% |   5.207 ms | 0.06% |  19.333G |    362x |   5.205 ms | rel 2.03e-15 |   0.0000% (24) |
|          acos |   Wide | uFP64_Exact_Native | 100663296 |    364x |   5.686 ms | 0.10% |   5.662 ms | 0.04% |  17.780G |    364x |   5.659 ms | rel 2.86e-16 |   0.0000% (24) |
|           pow |   Wide | uFP64_Exact_Native | 100663296 |    662x |   8.472 ms | 0.44% |   8.447 ms | 0.44% |  11.917G |    662x |   8.441 ms | rel 3.90e-16 | 0.0063% (6348) |
|          powi |   Wide | uFP64_Exact_Native | 100663296 |    428x |   1.500 ms | 0.51% |   1.476 ms | 0.35% |  68.211G |    428x |   1.477 ms | rel 6.62e-13 |   0.0001% (72) |
|          cbrt |   Wide | uFP64_Exact_Native | 100663296 |    346x |   1.372 ms | 0.40% |   1.348 ms | 0.05% |  74.676G |    388x |   1.354 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 100663296 |    654x |   1.572 ms | 0.32% |   1.548 ms | 0.23% |  65.034G |    654x |   1.555 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 100663296 |    312x |   1.376 ms | 0.31% |   1.352 ms | 0.29% |  74.436G |    387x |   1.350 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 100663296 |    422x |   1.591 ms | 0.24% |   1.567 ms | 0.06% |  64.224G |    422x |   1.566 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 100663296 |    370x |   1.603 ms | 0.32% |   1.579 ms | 0.08% |  63.759G |    370x |   1.577 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 100663296 |    302x |   1.822 ms | 0.07% |   1.799 ms | 0.06% |  55.958G |    302x |   1.797 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 100663296 |    478x |   1.778 ms | 0.11% |   1.754 ms | 0.07% |  57.375G |    478x |   1.753 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 100663296 |    350x |   2.013 ms | 0.14% |   1.989 ms | 0.06% |  50.602G |    350x |   1.988 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 100663296 |    344x |   2.272 ms | 0.21% |   2.247 ms | 0.04% |  44.791G |    344x |   2.246 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 100663296 |    458x |   2.484 ms | 0.17% |   2.460 ms | 0.04% |  40.918G |    458x |   2.458 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 100663296 |    390x |   3.536 ms | 0.27% |   3.509 ms | 0.22% |  28.684G |    390x |   3.504 ms | rel 4.23e-16 |  0.0001% (132) |
|          cosh |   Wide | uFP64_Exact_Native | 100663296 |    450x |   2.684 ms | 0.48% |   2.660 ms | 0.43% |  37.848G |    450x |   2.662 ms | rel 2.10e-16 |   0.0001% (72) |
|          tanh |   Wide | uFP64_Exact_Native | 100663296 |    740x |   3.323 ms | 0.29% |   3.298 ms | 0.24% |  30.523G |    740x |   3.295 ms | rel 6.44e-16 |  0.0001% (132) |
|         asinh |   Wide | uFP64_Exact_Native | 100663296 |    608x |   4.664 ms | 0.92% |   4.640 ms | 0.91% |  21.696G |    608x |   4.652 ms | rel 3.42e-15 |   0.0001% (84) |
|         acosh |   Wide | uFP64_Exact_Native | 100663296 |    498x |   5.160 ms | 0.38% |   5.135 ms | 0.36% |  19.603G |    498x |   5.143 ms | rel 3.73e-16 |  0.0002% (156) |
|         atanh |   Wide | uFP64_Exact_Native | 100663296 |    540x |   4.170 ms | 0.37% |   4.145 ms | 0.33% |  24.284G |    540x |   4.154 ms | rel 3.15e-15 |  0.0007% (720) |
|           erf |   Wide | uFP64_Exact_Native | 100663296 |    574x |   5.941 ms | 0.44% |   5.916 ms | 0.43% |  17.017G |    574x |   5.913 ms | rel 6.02e-16 |  0.0006% (576) |
|          erfc |   Wide | uFP64_Exact_Native | 100663296 |    732x |   6.610 ms | 0.65% |   6.585 ms | 0.64% |  15.287G |    732x |   6.577 ms | rel 3.59e-16 | 0.0016% (1620) |
|         erfcx |   Wide | uFP64_Exact_Native | 100663296 |    508x |   9.520 ms | 0.15% |   9.493 ms | 0.14% |  10.603G |    508x |   9.484 ms | rel 3.49e-16 |  0.0001% (132) |
|        erfinv |   Wide | uFP64_Exact_Native | 100663296 |    426x |   7.106 ms | 0.13% |   7.079 ms | 0.02% |  14.221G |    426x |   7.075 ms | rel 7.62e-15 |   0.0000% (12) |
|       erfcinv |   Wide | uFP64_Exact_Native | 100663296 |    326x |   6.102 ms | 0.34% |   6.077 ms | 0.33% |  16.566G |    326x |   6.079 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 100663296 |    626x |   7.584 ms | 0.39% |   7.558 ms | 0.38% |  13.318G |    626x |   7.554 ms | rel 2.20e-16 |  0.0005% (504) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 100663296 |    422x |   7.526 ms | 0.10% |   7.500 ms | 0.08% |  13.421G |    422x |   7.494 ms | rel 1.39e-15 |   0.0000% (12) |
|        lgamma |   Wide | uFP64_Exact_Native | 100663296 |    602x |  19.308 ms | 0.24% |  19.282 ms | 0.24% |   5.221G |    602x |  19.267 ms | rel 4.29e-16 |  0.0002% (156) |
|        tgamma |   Wide | uFP64_Exact_Native | 100663296 |    638x |  23.475 ms | 0.20% |  23.447 ms | 0.19% |   4.293G |    638x |  23.423 ms | rel 3.42e-16 |  0.0002% (228) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 100663296 |    452x |   8.077 ms | 0.13% |   8.052 ms | 0.11% |  12.501G |    452x |   8.050 ms | rel 3.59e-16 |   0.0000% (12) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 100663296 |    424x |   8.272 ms | 0.09% |   8.246 ms | 0.01% |  12.207G |    424x |   8.244 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 100663296 |    506x |  10.272 ms | 0.39% |  10.246 ms | 0.38% |   9.824G |    506x |  10.248 ms | rel 1.15e-14 |  0.0005% (504) |
|            j1 |   Wide | uFP64_Exact_Native | 100663296 |    576x |  10.654 ms | 0.35% |  10.629 ms | 0.34% |   9.471G |    576x |  10.623 ms | rel 9.83e-13 | 0.0011% (1116) |
|            y0 |   Wide | uFP64_Exact_Native | 100663296 |    888x |  13.865 ms | 0.40% |  13.840 ms | 0.40% |   7.274G |    888x |  13.831 ms | rel 2.01e-13 | 0.0023% (2292) |
|            y1 |   Wide | uFP64_Exact_Native | 100663296 |    636x |  11.985 ms | 0.38% |  11.960 ms | 0.38% |   8.416G |    636x |  11.953 ms | rel 1.41e-14 |  0.0006% (576) |
|            jn |   Wide | uFP64_Exact_Native | 100663296 |    215x |  69.987 ms | 0.16% |  69.960 ms | 0.16% |   1.439G |    215x |  69.942 ms | rel 4.62e-13 |  0.0006% (600) |
|            yn |   Wide | uFP64_Exact_Native | 100663296 |    420x |  35.688 ms | 0.16% |  35.662 ms | 0.16% |   2.823G |    420x |  35.639 ms | rel 6.55e-16 |  0.0003% (276) |
|           log | Narrow |        uFP64_Exact | 100663296 |    698x |   2.572 ms | 1.17% |   2.548 ms | 1.17% |  39.513G |    698x |   2.575 ms | rel 1.54e-16 |  0.0008% (794) |
|          log2 | Narrow |        uFP64_Exact | 100663296 |    488x |   2.695 ms | 0.68% |   2.670 ms | 0.67% |  37.706G |    488x |   2.677 ms | rel 4.11e-16 |  0.0008% (770) |
|         log10 | Narrow |        uFP64_Exact | 100663296 |    602x |   2.770 ms | 0.64% |   2.745 ms | 0.61% |  36.670G |    602x |   2.754 ms | rel 3.50e-16 |  0.0007% (716) |
|         log1p | Narrow |        uFP64_Exact | 100663296 |    472x |   3.392 ms | 0.43% |   3.367 ms | 0.41% |  29.893G |    472x |   3.362 ms | rel 2.87e-16 |  0.0008% (807) |
|           exp | Narrow |        uFP64_Exact | 100663296 |    346x |   1.824 ms | 0.29% |   1.800 ms | 0.21% |  55.910G |    346x |   1.828 ms | rel 2.70e-16 |  0.0001% (105) |
|          exp2 | Narrow |        uFP64_Exact | 100663296 |    570x |   1.937 ms | 0.43% |   1.913 ms | 0.33% |  52.621G |    570x |   1.923 ms | rel 3.17e-16 |  0.0001% (100) |
|         exp10 | Narrow |        uFP64_Exact | 100663296 |    466x |   1.912 ms | 0.32% |   1.886 ms | 0.29% |  53.386G |    466x |   1.903 ms | rel 2.72e-16 |   0.0001% (55) |
|         expm1 | Narrow |        uFP64_Exact | 100663296 |    554x |   2.083 ms | 0.38% |   2.058 ms | 0.31% |  48.906G |    554x |   2.068 ms | rel 3.48e-16 |  0.0004% (391) |
|           sin | Narrow |        uFP64_Exact | 100663296 |    448x |   2.051 ms | 0.33% |   2.027 ms | 0.29% |  49.658G |    448x |   2.025 ms | rel 2.38e-16 |  0.0001% (140) |
|           cos | Narrow |        uFP64_Exact | 100663296 |    460x |   1.835 ms | 0.52% |   1.811 ms | 0.47% |  55.585G |    460x |   1.826 ms | rel 2.58e-16 |  0.0001% (108) |
|           tan | Narrow |        uFP64_Exact | 100663296 |    494x |   2.445 ms | 0.34% |   2.420 ms | 0.26% |  41.588G |    494x |   2.430 ms | rel 2.04e-16 |  0.0002% (194) |
|        sincos | Narrow |        uFP64_Exact | 100663296 |    396x |   2.706 ms | 0.40% |   2.681 ms | 0.28% |  37.543G |    396x |   2.698 ms | rel 1.67e-16 |  0.0002% (248) |
|         sinpi | Narrow |        uFP64_Exact | 100663296 |    344x |   1.927 ms | 0.57% |   1.900 ms | 0.64% |  52.971G |    344x |   1.907 ms | rel 2.49e-16 |  0.0002% (181) |
|         cospi | Narrow |        uFP64_Exact | 100663296 |    494x |   2.239 ms | 0.66% |   2.214 ms | 0.58% |  45.460G |    494x |   2.212 ms | rel 7.60e-13 |  0.0002% (192) |
|      sincospi | Narrow |        uFP64_Exact | 100663296 |    622x |   2.920 ms | 0.54% |   2.891 ms | 0.38% |  34.822G |    622x |   2.903 ms | rel 2.65e-16 | 0.0012% (1174) |
|          atan | Narrow |        uFP64_Exact | 100663296 |    420x |   2.409 ms | 0.48% |   2.384 ms | 0.45% |  42.220G |    420x |   2.382 ms | rel 2.47e-16 |  0.0004% (394) |
|         atan2 | Narrow |        uFP64_Exact | 100663296 |    478x |   2.604 ms | 0.46% |   2.579 ms | 0.42% |  39.030G |    478x |   2.578 ms | rel 3.14e-16 |  0.0004% (374) |
|          asin | Narrow |        uFP64_Exact | 100663296 |    468x |   4.996 ms | 0.07% |   4.971 ms | 0.04% |  20.248G |    468x |   4.970 ms | rel 4.11e-16 |    0.0000% (9) |
|          acos | Narrow |        uFP64_Exact | 100663296 |    388x |   4.540 ms | 0.21% |   4.516 ms | 0.18% |  22.291G |    388x |   4.517 ms | rel 2.18e-16 |   0.0000% (22) |
|           pow | Narrow |        uFP64_Exact | 100663296 |    736x |   6.578 ms | 0.80% |   6.553 ms | 0.80% |  15.363G |    736x |   6.570 ms | rel 2.99e-16 | 0.0062% (6198) |
|          powi | Narrow |        uFP64_Exact | 100663296 |    308x |   1.396 ms | 0.64% |   1.371 ms | 0.47% |  73.409G |    382x |   1.371 ms | rel 3.70e-16 |   0.0000% (50) |
|          cbrt | Narrow |        uFP64_Exact | 100663296 |    404x |   1.332 ms | 0.22% |   1.307 ms | 0.06% |  76.993G |    404x |   1.306 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 100663296 |    382x |   1.516 ms | 0.35% |   1.491 ms | 0.07% |  67.512G |    382x |   1.490 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 100663296 |    396x |   1.278 ms | 0.42% |   1.253 ms | 0.10% |  80.322G |    417x |   1.251 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 100663296 |    406x |   1.418 ms | 0.19% |   1.394 ms | 0.07% |  72.223G |    406x |   1.391 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 100663296 |    398x |   1.425 ms | 0.49% |   1.400 ms | 0.06% |  71.916G |    398x |   1.398 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 100663296 |    402x |   1.636 ms | 0.48% |   1.611 ms | 0.07% |  62.499G |    402x |   1.609 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 100663296 |    364x |   1.574 ms | 0.76% |   1.546 ms | 0.06% |  65.102G |    364x |   1.545 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 100663296 |    474x |   1.810 ms | 0.18% |   1.786 ms | 0.06% |  56.365G |    474x |   1.784 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 100663296 |    304x |   1.686 ms | 0.15% |   1.662 ms | 0.06% |  60.576G |    316x |   1.660 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 100663296 |    702x |   1.907 ms | 0.64% |   1.870 ms | 0.06% |  53.828G |    702x |   1.868 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 100663296 |    504x |   1.331 ms | 0.66% |   1.306 ms | 0.22% |  77.100G |    504x |   1.321 ms | rel 4.19e-16 |  0.0002% (181) |
|          cosh | Narrow |        uFP64_Exact | 100663296 |    578x |   2.323 ms | 0.52% |   2.298 ms | 0.45% |  43.805G |    578x |   2.306 ms | rel 3.91e-16 |   0.0001% (90) |
|          tanh | Narrow |        uFP64_Exact | 100663296 |    518x |   2.751 ms | 0.38% |   2.726 ms | 0.33% |  36.924G |    518x |   2.738 ms | rel 2.49e-16 |  0.0002% (202) |
|         asinh | Narrow |        uFP64_Exact | 100663296 |    342x |   4.139 ms | 0.34% |   4.114 ms | 0.33% |  24.469G |    342x |   4.123 ms | rel 2.44e-16 |  0.0002% (193) |
|         acosh | Narrow |        uFP64_Exact | 100663296 |    540x |   4.750 ms | 0.34% |   4.724 ms | 0.32% |  21.307G |    540x |   4.738 ms | rel 3.55e-16 |  0.0002% (189) |
|         atanh | Narrow |        uFP64_Exact | 100663296 |    550x |   4.652 ms | 0.46% |   4.626 ms | 0.43% |  21.758G |    550x |   4.619 ms | rel 3.98e-16 |  0.0008% (757) |
|           erf | Narrow |        uFP64_Exact | 100663296 |    606x |   2.931 ms | 0.91% |   2.903 ms | 0.90% |  34.671G |    606x |   2.929 ms | rel 2.25e-16 |  0.0002% (189) |
|          erfc | Narrow |        uFP64_Exact | 100663296 |    458x |   3.126 ms | 0.53% |   3.101 ms | 0.49% |  32.466G |    458x |   3.108 ms | rel 2.34e-16 | 0.0015% (1515) |
|         erfcx | Narrow |        uFP64_Exact | 100663296 |    500x |   2.488 ms | 0.45% |   2.464 ms | 0.39% |  40.861G |    500x |   2.472 ms | rel 3.57e-16 |   0.0000% (40) |
|        erfinv | Narrow |        uFP64_Exact | 100663296 |    338x |   3.938 ms | 0.62% |   3.913 ms | 0.61% |  25.727G |    338x |   3.903 ms | rel 4.54e-16 |    0.0000% (4) |
|       erfcinv | Narrow |        uFP64_Exact | 100663296 |    450x |   3.561 ms | 0.23% |   3.536 ms | 0.18% |  28.467G |    450x |   3.532 ms | rel 5.58e-16 |    0.0000% (3) |
|       normcdf | Narrow |        uFP64_Exact | 100663296 |    526x |   3.321 ms | 0.72% |   3.296 ms | 0.72% |  30.539G |    526x |   3.326 ms | rel 3.25e-16 |  0.0002% (181) |
|    normcdfinv | Narrow |        uFP64_Exact | 100663296 |    452x |   3.798 ms | 0.60% |   3.771 ms | 0.56% |  26.691G |    452x |   3.765 ms | rel 1.09e-13 |    0.0000% (9) |
|        lgamma | Narrow |        uFP64_Exact | 100663296 |    590x |   8.180 ms | 0.25% |   8.155 ms | 0.22% |  12.344G |    590x |   8.148 ms | rel 3.87e-16 |  0.0001% (110) |
|        tgamma | Narrow |        uFP64_Exact | 100663296 |    592x |   4.319 ms | 0.61% |   4.294 ms | 0.60% |  23.441G |    592x |   4.305 ms | rel 3.40e-16 |   0.0001% (74) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 100663296 |    624x |   2.236 ms | 0.57% |   2.210 ms | 0.43% |  45.546G |    624x |   2.228 ms | rel 2.08e-16 |    0.0000% (6) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 100663296 |    412x |   2.540 ms | 0.11% |   2.516 ms | 0.09% |  40.008G |    412x |   2.513 ms | rel 4.30e-16 |    0.0000% (8) |
|            j0 | Narrow |        uFP64_Exact | 100663296 |    434x |   2.920 ms | 0.23% |   2.896 ms | 0.15% |  34.761G |    434x |   2.895 ms | rel 5.91e-16 |   0.0000% (26) |
|            j1 | Narrow |        uFP64_Exact | 100663296 |    596x |   3.215 ms | 0.28% |   3.190 ms | 0.20% |  31.557G |    596x |   3.189 ms | rel 2.29e-16 |   0.0001% (78) |
|            y0 | Narrow |        uFP64_Exact | 100663296 |    600x |   4.098 ms | 0.57% |   4.073 ms | 0.55% |  24.715G |    600x |   4.085 ms | rel 4.94e-16 |  0.0001% (115) |
|            y1 | Narrow |        uFP64_Exact | 100663296 |    448x |   4.222 ms | 0.26% |   4.198 ms | 0.25% |  23.980G |    448x |   4.196 ms | rel 5.40e-16 |  0.0002% (207) |
|            jn | Narrow |        uFP64_Exact | 100663296 |    556x |  24.752 ms | 0.04% |  24.726 ms | 0.02% |   4.071G |    556x |  24.726 ms | rel 4.24e-16 |   0.0000% (13) |
|            yn | Narrow |        uFP64_Exact | 100663296 |    534x |  15.243 ms | 0.51% |  15.217 ms | 0.51% |   6.615G |    534x |  15.254 ms | rel 7.72e-16 |   0.0001% (55) |
|           log |   Wide |        uFP64_Exact | 100663296 |    474x |   3.367 ms | 0.67% |   3.343 ms | 0.64% |  30.113G |    474x |   3.336 ms |        0 ULP |  0.0008% (804) |
|          log2 |   Wide |        uFP64_Exact | 100663296 |    504x |   3.537 ms | 0.54% |   3.512 ms | 0.52% |  28.666G |    504x |   3.505 ms | rel 2.50e-14 |  0.0006% (648) |
|         log10 |   Wide |        uFP64_Exact | 100663296 |    560x |   3.646 ms | 0.63% |   3.621 ms | 0.62% |  27.797G |    560x |   3.615 ms | rel 2.68e-14 | 0.0010% (1020) |
|         log1p |   Wide |        uFP64_Exact | 100663296 |    466x |   5.744 ms | 0.29% |   5.719 ms | 0.28% |  17.600G |    466x |   5.707 ms |        0 ULP |  0.0006% (588) |
|           exp |   Wide |        uFP64_Exact | 100663296 |    414x |   1.974 ms | 0.52% |   1.948 ms | 0.20% |  51.665G |    414x |   1.956 ms | rel 1.98e-16 |   0.0000% (36) |
|          exp2 |   Wide |        uFP64_Exact | 100663296 |    570x |   2.124 ms | 0.41% |   2.099 ms | 0.26% |  47.950G |    570x |   2.111 ms | rel 2.03e-16 |   0.0001% (84) |
|         exp10 |   Wide |        uFP64_Exact | 100663296 |    580x |   2.080 ms | 0.41% |   2.055 ms | 0.33% |  48.973G |    580x |   2.084 ms | rel 3.90e-16 |   0.0000% (24) |
|         expm1 |   Wide |        uFP64_Exact | 100663296 |    376x |   2.506 ms | 0.88% |   2.482 ms | 0.85% |  40.565G |    376x |   2.472 ms | rel 1.98e-16 |  0.0003% (288) |
|           sin |   Wide |        uFP64_Exact | 100663296 |    610x |   2.396 ms | 0.49% |   2.371 ms | 0.41% |  42.451G |    610x |   2.368 ms | rel 1.32e-15 | 0.0021% (2124) |
|           cos |   Wide |        uFP64_Exact | 100663296 |    494x |   2.313 ms | 0.43% |   2.289 ms | 0.38% |  43.985G |    494x |   2.285 ms | rel 2.84e-16 | 0.0021% (2100) |
|           tan |   Wide |        uFP64_Exact | 100663296 |    662x |   2.959 ms | 0.46% |   2.935 ms | 0.42% |  34.297G |    662x |   2.929 ms | rel 2.93e-16 | 0.0035% (3516) |
|        sincos |   Wide |        uFP64_Exact | 100663296 |    614x |   3.296 ms | 0.49% |   3.271 ms | 0.47% |  30.773G |    614x |   3.266 ms | rel 3.56e-16 | 0.0042% (4224) |
|         sinpi |   Wide |        uFP64_Exact | 100663296 |    534x |   2.259 ms | 0.32% |   2.235 ms | 0.19% |  45.048G |    534x |   2.232 ms | rel 6.21e-16 |  0.0002% (156) |
|         cospi |   Wide |        uFP64_Exact | 100663296 |    510x |   2.284 ms | 0.34% |   2.259 ms | 0.26% |  44.564G |    510x |   2.256 ms | rel 4.34e-16 |  0.0002% (180) |
|      sincospi |   Wide |        uFP64_Exact | 100663296 |    488x |   3.134 ms | 0.49% |   3.109 ms | 0.48% |  32.375G |    488x |   3.120 ms | rel 1.82e-15 | 0.0012% (1224) |
|          atan |   Wide |        uFP64_Exact | 100663296 |    528x |   2.736 ms | 0.41% |   2.712 ms | 0.39% |  37.114G |    528x |   2.709 ms | rel 8.48e-16 |  0.0002% (240) |
|         atan2 |   Wide |        uFP64_Exact | 100663296 |    424x |   2.911 ms | 0.48% |   2.884 ms | 0.38% |  34.899G |    424x |   2.882 ms | rel 6.53e-16 |  0.0003% (336) |
|          asin |   Wide |        uFP64_Exact | 100663296 |    500x |   5.224 ms | 0.09% |   5.200 ms | 0.06% |  19.359G |    500x |   5.197 ms | rel 2.03e-15 |   0.0000% (24) |
|          acos |   Wide |        uFP64_Exact | 100663296 |    428x |   5.670 ms | 0.11% |   5.645 ms | 0.04% |  17.832G |    428x |   5.642 ms | rel 2.86e-16 |   0.0000% (24) |
|           pow |   Wide |        uFP64_Exact | 100663296 |    688x |   8.457 ms | 0.45% |   8.432 ms | 0.44% |  11.938G |    688x |   8.420 ms | rel 3.90e-16 | 0.0063% (6348) |
|          powi |   Wide |        uFP64_Exact | 100663296 |    418x |   1.495 ms | 0.75% |   1.471 ms | 0.64% |  68.438G |    418x |   1.473 ms | rel 6.62e-13 |   0.0001% (72) |
|          cbrt |   Wide |        uFP64_Exact | 100663296 |    414x |   1.373 ms | 0.23% |   1.349 ms | 0.04% |  74.631G |    414x |   1.348 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 100663296 |    652x |   1.570 ms | 0.60% |   1.544 ms | 0.37% |  65.192G |    652x |   1.553 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 100663296 |    314x |   1.387 ms | 0.57% |   1.362 ms | 0.24% |  73.888G |    384x |   1.360 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 100663296 |    382x |   1.602 ms | 0.32% |   1.577 ms | 0.05% |  63.828G |    382x |   1.575 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 100663296 |    468x |   1.604 ms | 0.31% |   1.579 ms | 0.07% |  63.741G |    468x |   1.566 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 100663296 |    316x |   1.823 ms | 0.57% |   1.798 ms | 0.22% |  55.984G |    316x |   1.775 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 100663296 |    346x |   1.766 ms | 0.31% |   1.741 ms | 0.06% |  57.819G |    346x |   1.758 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 100663296 |    316x |   2.027 ms | 0.30% |   2.002 ms | 0.04% |  50.291G |    316x |   2.000 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 100663296 |    416x |   2.291 ms | 0.21% |   2.267 ms | 0.02% |  44.411G |    416x |   2.265 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 100663296 |    500x |   2.500 ms | 0.24% |   2.475 ms | 0.02% |  40.671G |    500x |   2.473 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 100663296 |    620x |   3.520 ms | 0.31% |   3.495 ms | 0.27% |  28.800G |    620x |   3.491 ms | rel 4.23e-16 |  0.0001% (132) |
|          cosh |   Wide |        uFP64_Exact | 100663296 |    512x |   2.685 ms | 0.72% |   2.660 ms | 0.70% |  37.844G |    512x |   2.670 ms | rel 2.10e-16 |   0.0001% (72) |
|          tanh |   Wide |        uFP64_Exact | 100663296 |    452x |   3.314 ms | 0.30% |   3.290 ms | 0.24% |  30.601G |    452x |   3.286 ms | rel 6.44e-16 |  0.0001% (132) |
|         asinh |   Wide |        uFP64_Exact | 100663296 |    578x |   4.654 ms | 0.84% |   4.629 ms | 0.82% |  21.746G |    578x |   4.655 ms | rel 3.42e-15 |   0.0001% (84) |
|         acosh |   Wide |        uFP64_Exact | 100663296 |    598x |   5.173 ms | 0.34% |   5.148 ms | 0.33% |  19.554G |    598x |   5.154 ms | rel 3.73e-16 |  0.0002% (156) |
|         atanh |   Wide |        uFP64_Exact | 100663296 |    586x |   4.178 ms | 0.34% |   4.153 ms | 0.32% |  24.240G |    586x |   4.147 ms | rel 3.15e-15 |  0.0007% (720) |
|           erf |   Wide |        uFP64_Exact | 100663296 |    808x |   5.958 ms | 0.82% |   5.932 ms | 0.84% |  16.970G |    808x |   5.900 ms | rel 6.02e-16 |  0.0006% (576) |
|          erfc |   Wide |        uFP64_Exact | 100663296 |    900x |   6.574 ms | 0.65% |   6.548 ms | 0.65% |  15.372G |    900x |   6.544 ms | rel 3.59e-16 | 0.0016% (1620) |
|         erfcx |   Wide |        uFP64_Exact | 100663296 |    566x |   9.469 ms | 0.09% |   9.444 ms | 0.07% |  10.659G |    566x |   9.441 ms | rel 3.49e-16 |  0.0001% (132) |
|        erfinv |   Wide |        uFP64_Exact | 100663296 |    342x |   7.106 ms | 0.03% |   7.082 ms | 0.02% |  14.214G |    342x |   7.078 ms | rel 7.62e-15 |   0.0000% (12) |
|       erfcinv |   Wide |        uFP64_Exact | 100663296 |    330x |   6.122 ms | 0.36% |   6.097 ms | 0.35% |  16.510G |    330x |   6.100 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 100663296 |    524x |   7.589 ms | 0.42% |   7.564 ms | 0.41% |  13.309G |    524x |   7.557 ms | rel 2.20e-16 |  0.0005% (504) |
|    normcdfinv |   Wide |        uFP64_Exact | 100663296 |    420x |   7.541 ms | 0.11% |   7.515 ms | 0.08% |  13.394G |    420x |   7.509 ms | rel 1.39e-15 |   0.0000% (12) |
|        lgamma |   Wide |        uFP64_Exact | 100663296 |    662x |  19.331 ms | 0.24% |  19.305 ms | 0.24% |   5.214G |    662x |  19.291 ms | rel 4.29e-16 |  0.0002% (156) |
|        tgamma |   Wide |        uFP64_Exact | 100663296 |    638x |  23.456 ms | 0.15% |  23.431 ms | 0.15% |   4.296G |    638x |  23.411 ms | rel 3.42e-16 |  0.0002% (228) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 100663296 |    394x |   8.094 ms | 0.11% |   8.070 ms | 0.09% |  12.474G |    394x |   8.069 ms | rel 3.59e-16 |   0.0000% (12) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 100663296 |    374x |   8.275 ms | 0.07% |   8.250 ms | 0.02% |  12.202G |    374x |   8.248 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 100663296 |    498x |  10.232 ms | 0.38% |  10.207 ms | 0.37% |   9.863G |    498x |  10.215 ms | rel 1.15e-14 |  0.0005% (504) |
|            j1 |   Wide |        uFP64_Exact | 100663296 |    726x |  10.651 ms | 0.33% |  10.626 ms | 0.33% |   9.474G |    726x |  10.617 ms | rel 9.83e-13 | 0.0011% (1116) |
|            y0 |   Wide |        uFP64_Exact | 100663296 |    700x |  13.744 ms | 0.39% |  13.718 ms | 0.39% |   7.338G |    700x |  13.708 ms | rel 2.01e-13 | 0.0023% (2292) |
|            y1 |   Wide |        uFP64_Exact | 100663296 |    680x |  11.921 ms | 0.38% |  11.895 ms | 0.38% |   8.463G |    680x |  11.892 ms | rel 1.41e-14 |  0.0006% (576) |
|            jn |   Wide |        uFP64_Exact | 100663296 |    215x |  69.997 ms | 0.16% |  69.968 ms | 0.16% |   1.439G |    215x |  69.918 ms | rel 4.62e-13 |  0.0006% (600) |
|            yn |   Wide |        uFP64_Exact | 100663296 |    424x |  35.352 ms | 0.16% |  35.324 ms | 0.16% |   2.850G |    424x |  35.296 ms | rel 6.55e-16 |  0.0003% (276) |
|           log | Narrow |        Native_FP64 | 100663296 |    358x |   5.140 ms | 0.21% |   5.114 ms | 0.13% |  19.686G |    358x |   5.109 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 100663296 |    406x |   5.475 ms | 0.08% |   5.450 ms | 0.01% |  18.469G |    406x |   5.449 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 100663296 |    312x |   5.475 ms | 0.09% |   5.450 ms | 0.01% |  18.469G |    312x |   5.449 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 100663296 |    328x |   8.857 ms | 0.10% |   8.831 ms | 0.01% |  11.399G |    328x |   8.829 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 100663296 |    418x |   2.732 ms | 0.43% |   2.705 ms | 0.01% |  37.220G |    418x |   2.703 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 100663296 |    360x |   2.900 ms | 0.35% |   2.872 ms | 0.01% |  35.056G |    360x |   2.870 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 100663296 |    330x |   3.064 ms | 0.11% |   3.040 ms | 0.01% |  33.108G |    330x |   3.039 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 100663296 |    314x |   3.359 ms | 0.34% |   3.331 ms | 0.01% |  30.222G |    314x |   3.329 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 100663296 |    338x |   3.122 ms | 0.20% |   3.097 ms | 0.02% |  32.501G |    338x |   3.096 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 100663296 |    416x |   3.114 ms | 0.05% |   3.091 ms | 0.02% |  32.571G |    416x |   3.089 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 100663296 |    422x |   4.364 ms | 0.14% |   4.339 ms | 0.11% |  23.198G |    422x |   4.336 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 100663296 |    496x |   4.198 ms | 0.19% |   4.172 ms | 0.01% |  24.128G |    496x |   4.171 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 100663296 |    402x |   3.126 ms | 0.17% |   3.102 ms | 0.02% |  32.450G |    402x |   3.101 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 100663296 |    332x |   2.824 ms | 0.10% |   2.800 ms | 0.02% |  35.952G |    332x |   2.799 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 100663296 |    370x |   4.516 ms | 0.14% |   4.490 ms | 0.01% |  22.419G |    370x |   4.489 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 100663296 |    392x |   4.211 ms | 0.20% |   4.185 ms | 0.01% |  24.055G |    392x |   4.183 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 100663296 |    314x |   6.307 ms | 0.08% |   6.282 ms | 0.01% |  16.025G |    314x |   6.280 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 100663296 |    420x |   7.115 ms | 0.01% |   7.092 ms | 0.01% |  14.195G |    420x |   7.090 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 100663296 |    364x |   7.250 ms | 0.05% |   7.225 ms | 0.01% |  13.933G |    364x |   7.223 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 100663296 |    424x |  14.189 ms | 0.04% |  14.164 ms | 0.00% |   7.107G |    424x |  14.163 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 100663296 |    350x |  14.189 ms | 0.02% |  14.164 ms | 0.00% |   7.107G |    350x |  14.163 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 100663296 |    454x |   2.607 ms | 0.36% |   2.580 ms | 0.02% |  39.011G |    454x |   2.579 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 100663296 |    318x |   2.782 ms | 0.25% |   2.757 ms | 0.02% |  36.513G |    318x |   2.755 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 100663296 |    384x |   2.516 ms | 0.10% |   2.492 ms | 0.02% |  40.400G |    384x |   2.490 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 100663296 |    346x |   1.999 ms | 0.27% |   1.976 ms | 0.02% |  50.953G |    346x |   1.974 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 100663296 |    402x |   3.688 ms | 0.17% |   3.663 ms | 0.01% |  27.481G |    402x |   3.661 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 100663296 |     10x |   4.524 ms | 0.05% |   4.499 ms | 0.00% |  22.372G |    116x |   4.498 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 100663296 |    374x |   3.702 ms | 0.18% |   3.677 ms | 0.01% |  27.377G |    374x |   3.675 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 100663296 |    462x |   4.539 ms | 0.13% |   4.515 ms | 0.01% |  22.298G |    462x |   4.513 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 100663296 |    518x |   5.833 ms | 0.07% |   5.809 ms | 0.01% |  17.328G |    518x |   5.807 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 100663296 |    340x |   5.495 ms | 0.09% |   5.471 ms | 0.01% |  18.399G |    340x |   5.469 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 100663296 |    362x |   1.685 ms | 0.08% |   1.662 ms | 0.03% |  60.581G |    362x |   1.660 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 100663296 |    328x |   3.671 ms | 0.15% |   3.647 ms | 0.01% |  27.605G |    328x |   3.645 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 100663296 |    410x |   6.291 ms | 0.02% |   6.268 ms | 0.01% |  16.061G |    410x |   6.266 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 100663296 |    470x |  10.936 ms | 0.05% |  10.911 ms | 0.01% |   9.225G |    470x |  10.910 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 100663296 |    336x |   7.049 ms | 0.10% |   7.024 ms | 0.01% |  14.330G |    336x |   7.023 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 100663296 |    408x |   7.046 ms | 0.07% |   7.022 ms | 0.01% |  14.336G |    408x |   7.020 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 100663296 |    456x |   7.652 ms | 0.06% |   7.628 ms | 0.01% |  13.197G |    456x |   7.626 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 100663296 |    398x |  10.384 ms | 0.05% |  10.359 ms | 0.00% |   9.718G |    398x |  10.357 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 100663296 |    856x |   6.915 ms | 0.13% |   6.880 ms | 0.01% |  14.630G |    856x |   6.879 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 100663296 |    436x |   8.310 ms | 0.09% |   8.285 ms | 0.01% |  12.150G |    436x |   8.283 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 100663296 |    426x |   8.803 ms | 0.05% |   8.778 ms | 0.01% |  11.467G |    426x |   8.777 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 100663296 |    574x |  12.227 ms | 0.04% |  12.202 ms | 0.01% |   8.250G |    574x |  12.200 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 100663296 |    514x |   9.484 ms | 0.08% |   9.458 ms | 0.01% |  10.643G |    514x |   9.457 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 100663296 |    556x |  11.691 ms | 0.06% |  11.665 ms | 0.02% |   8.629G |    556x |  11.663 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 100663296 |    484x |   5.437 ms | 0.13% |   5.412 ms | 0.01% |  18.599G |    484x |   5.411 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 100663296 |    346x |   3.391 ms | 0.17% |   3.366 ms | 0.01% |  29.905G |    346x |   3.365 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 100663296 |    500x |   3.531 ms | 0.07% |   3.507 ms | 0.01% |  28.703G |    500x |   3.506 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 100663296 |    318x |   3.723 ms | 0.16% |   3.698 ms | 0.01% |  27.219G |    318x |   3.697 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 100663296 |    412x |   3.723 ms | 0.20% |   3.697 ms | 0.01% |  27.225G |    412x |   3.696 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 100663296 |    302x |  11.492 ms | 0.05% |  11.466 ms | 0.00% |   8.779G |    302x |  11.465 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 100663296 |    318x |  12.273 ms | 0.07% |  12.245 ms | 0.01% |   8.221G |    318x |  12.244 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 100663296 |    309x |  48.524 ms | 0.01% |  48.498 ms | 0.00% |   2.076G |    309x |  48.497 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 100663296 |    412x |  27.286 ms | 0.02% |  27.260 ms | 0.00% |   3.693G |    412x |  27.258 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 100663296 |    356x |   5.304 ms | 0.11% |   5.279 ms | 0.01% |  19.068G |    356x |   5.278 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 100663296 |    362x |   5.642 ms | 0.08% |   5.618 ms | 0.01% |  17.917G |    362x |   5.617 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 100663296 |    428x |   5.643 ms | 0.09% |   5.618 ms | 0.01% |  17.917G |    428x |   5.617 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 100663296 |    384x |   9.031 ms | 0.05% |   9.006 ms | 0.01% |  11.177G |    384x |   9.005 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 100663296 |    480x |   2.909 ms | 0.55% |   2.872 ms | 0.02% |  35.054G |    480x |   2.870 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 100663296 |    342x |   3.063 ms | 0.19% |   3.038 ms | 0.01% |  33.134G |    342x |   3.036 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 100663296 |    344x |   3.230 ms | 0.12% |   3.206 ms | 0.01% |  31.395G |    344x |   3.205 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 100663296 |    310x |   3.866 ms | 0.14% |   3.842 ms | 0.01% |  26.200G |    310x |   3.841 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 100663296 |    540x |   3.325 ms | 0.13% |   3.301 ms | 0.03% |  30.498G |    540x |   3.299 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 100663296 |    542x |   3.326 ms | 0.10% |   3.302 ms | 0.03% |  30.486G |    542x |   3.300 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 100663296 |    370x |   5.790 ms | 0.15% |   5.764 ms | 0.02% |  17.464G |    370x |   5.763 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 100663296 |    342x |   4.372 ms | 0.12% |   4.348 ms | 0.01% |  23.150G |    342x |   4.347 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 100663296 |    396x |   3.294 ms | 0.21% |   3.270 ms | 0.02% |  30.788G |    396x |   3.267 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 100663296 |    382x |   2.999 ms | 0.22% |   2.975 ms | 0.03% |  33.837G |    382x |   2.973 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 100663296 |    382x |   4.690 ms | 0.13% |   4.665 ms | 0.01% |  21.577G |    382x |   4.664 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 100663296 |    422x |   5.016 ms | 0.02% |   4.992 ms | 0.01% |  20.165G |    422x |   4.990 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 100663296 |    362x |   6.489 ms | 0.12% |   6.463 ms | 0.02% |  15.574G |    362x |   6.462 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 100663296 |    350x |   7.305 ms | 0.10% |   7.279 ms | 0.01% |  13.828G |    350x |   7.278 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 100663296 |    542x |   7.808 ms | 0.74% |   7.779 ms | 0.01% |  12.940G |    542x |   7.778 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 100663296 |    402x |  14.373 ms | 0.04% |  14.347 ms | 0.00% |   7.016G |    402x |  14.345 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 100663296 |    420x |  14.545 ms | 0.04% |  14.519 ms | 0.00% |   6.933G |    420x |  14.517 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 100663296 |    350x |   2.789 ms | 0.18% |   2.765 ms | 0.02% |  36.406G |    350x |   2.763 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 100663296 |    434x |   2.966 ms | 0.20% |   2.942 ms | 0.02% |  34.219G |    434x |   2.940 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 100663296 |    406x |   2.694 ms | 0.35% |   2.668 ms | 0.02% |  37.732G |    406x |   2.666 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 100663296 |    332x |   2.182 ms | 0.24% |   2.158 ms | 0.02% |  46.651G |    332x |   2.156 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 100663296 |    402x |   3.869 ms | 0.26% |   3.843 ms | 0.01% |  26.194G |    402x |   3.841 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 100663296 |    388x |   4.702 ms | 0.03% |   4.679 ms | 0.01% |  21.516G |    388x |   4.677 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 100663296 |    376x |   3.882 ms | 0.18% |   3.857 ms | 0.01% |  26.099G |    376x |   3.855 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 100663296 |    356x |   4.719 ms | 0.19% |   4.694 ms | 0.01% |  21.444G |    356x |   4.693 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 100663296 |    404x |   6.005 ms | 0.07% |   5.981 ms | 0.01% |  16.830G |    404x |   5.979 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 100663296 |    388x |   5.670 ms | 0.19% |   5.642 ms | 0.01% |  17.840G |    388x |   5.641 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 100663296 |    302x |   6.749 ms | 0.10% |   6.723 ms | 0.01% |  14.972G |    302x |   6.722 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 100663296 |    346x |   3.849 ms | 0.03% |   3.825 ms | 0.01% |  26.316G |    346x |   3.824 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 100663296 |    436x |   6.481 ms | 0.05% |   6.457 ms | 0.01% |  15.589G |    436x |   6.456 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 100663296 |    362x |  11.127 ms | 0.04% |  11.103 ms | 0.01% |   9.067G |    362x |  11.101 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 100663296 |    472x |  10.782 ms | 0.05% |  10.757 ms | 0.01% |   9.358G |    472x |  10.756 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 100663296 |    332x |   7.232 ms | 0.09% |   7.207 ms | 0.01% |  13.967G |    332x |   7.206 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 100663296 |    432x |   7.833 ms | 0.07% |   7.808 ms | 0.01% |  12.893G |    432x |   7.806 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 100663296 |    336x |  10.566 ms | 0.04% |  10.541 ms | 0.00% |   9.550G |    336x |  10.539 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 100663296 |    392x |  12.685 ms | 0.04% |  12.660 ms | 0.00% |   7.951G |    392x |  12.659 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 100663296 |    426x |   8.492 ms | 0.37% |   8.465 ms | 0.01% |  11.891G |    426x |   8.464 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 100663296 |    508x |   8.984 ms | 0.08% |   8.959 ms | 0.01% |  11.236G |    508x |   8.957 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 100663296 |    512x |  12.411 ms | 0.08% |  12.383 ms | 0.00% |   8.129G |    512x |  12.381 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 100663296 |    526x |   9.663 ms | 0.06% |   9.638 ms | 0.01% |  10.445G |    526x |   9.636 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 100663296 |    346x |  28.279 ms | 0.02% |  28.252 ms | 0.00% |   3.563G |    346x |  28.249 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 100663296 |    312x |  48.021 ms | 0.01% |  47.994 ms | 0.01% |   2.097G |    312x |  47.989 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 100663296 |    336x |  10.896 ms | 0.12% |  10.865 ms | 0.01% |   9.265G |    336x |  10.863 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 100663296 |    438x |  11.030 ms | 0.05% |  11.005 ms | 0.01% |   9.147G |    438x |  11.003 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 100663296 |    428x |  16.940 ms | 0.03% |  16.914 ms | 0.02% |   5.952G |    428x |  16.912 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 100663296 |    536x |  17.116 ms | 0.04% |  17.090 ms | 0.02% |   5.890G |    536x |  17.091 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 100663296 |    586x |  23.145 ms | 0.08% |  23.118 ms | 0.07% |   4.354G |    586x |  23.115 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 100663296 |    364x |  26.221 ms | 0.03% |  26.194 ms | 0.02% |   3.843G |    364x |  26.192 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 100663296 |    193x |  77.783 ms | 0.01% |  77.756 ms | 0.00% |   1.295G |    193x |  77.755 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 100663296 |    283x |  52.993 ms | 0.07% |  52.967 ms | 0.06% |   1.900G |    283x |  52.962 ms |        0 ULP |              - |
