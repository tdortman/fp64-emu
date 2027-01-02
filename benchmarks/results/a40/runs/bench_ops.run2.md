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
Run:  [1/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.611928ms GPU, 2.636146ms CPU, 0.90s total GPU, 0.92s total wall, 346x 
Pass: Batch: 2.609273ms GPU, 0.90s total GPU, 0.90s total wall, 346x
Run:  [2/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.879836ms GPU, 1.904278ms CPU, 0.62s total GPU, 0.64s total wall, 332x 
Pass: Batch: 1.877186ms GPU, 0.62s total GPU, 0.62s total wall, 332x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.953664ms GPU, 3.979184ms CPU, 0.04s total GPU, 0.04s total wall, 10x 
Pass: Batch: 3.951833ms GPU, 0.52s total GPU, 0.52s total wall, 132x
Run:  [4/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 2.362051ms GPU, 2.386316ms CPU, 3.13s total GPU, 3.19s total wall, 1324x 
Pass: Batch: 2.359329ms GPU, 3.12s total GPU, 3.12s total wall, 1324x
Run:  [5/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.121583ms GPU, 0.145580ms CPU, 0.04s total GPU, 0.05s total wall, 300x 
Pass: Batch: 0.119092ms GPU, 1.49s total GPU, 1.49s total wall, 12534x
Run:  [6/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.798681ms GPU, 0.822745ms CPU, 0.31s total GPU, 0.33s total wall, 392x 
Pass: Batch: 0.802472ms GPU, 0.53s total GPU, 0.53s total wall, 655x
Run:  [7/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 4.121720ms GPU, 4.145913ms CPU, 1.65s total GPU, 1.67s total wall, 400x 
Pass: Batch: 4.111813ms GPU, 1.64s total GPU, 1.64s total wall, 400x
Run:  [8/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 3.401448ms GPU, 3.425924ms CPU, 1.16s total GPU, 1.17s total wall, 340x 
Pass: Batch: 3.399376ms GPU, 1.16s total GPU, 1.16s total wall, 340x
Run:  [9/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.573222ms GPU, 1.597381ms CPU, 1.60s total GPU, 1.65s total wall, 1018x 
Pass: Batch: 1.580989ms GPU, 1.61s total GPU, 1.61s total wall, 1018x
Run:  [10/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.560255ms GPU, 1.584458ms CPU, 0.77s total GPU, 0.79s total wall, 494x 
Pass: Batch: 1.569087ms GPU, 0.78s total GPU, 0.78s total wall, 494x
Run:  [11/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.907834ms GPU, 0.931901ms CPU, 0.58s total GPU, 0.60s total wall, 634x 
Pass: Batch: 0.901585ms GPU, 0.57s total GPU, 0.57s total wall, 634x
Run:  [12/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 1.204643ms GPU, 1.229490ms CPU, 0.34s total GPU, 0.36s total wall, 286x 
Pass: Batch: 1.202096ms GPU, 0.52s total GPU, 0.52s total wall, 435x
Run:  [13/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.414698ms GPU, 1.438681ms CPU, 0.45s total GPU, 0.47s total wall, 320x 
Pass: Batch: 1.435955ms GPU, 0.53s total GPU, 0.53s total wall, 370x
Run:  [14/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.359892ms GPU, 0.383854ms CPU, 0.12s total GPU, 0.13s total wall, 324x 
Pass: Batch: 0.357072ms GPU, 0.52s total GPU, 0.52s total wall, 1451x
Run:  [15/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.662295ms GPU, 0.685977ms CPU, 0.58s total GPU, 0.62s total wall, 882x 
Pass: Batch: 0.662716ms GPU, 0.58s total GPU, 0.58s total wall, 882x
Run:  [16/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 2.180628ms GPU, 2.204647ms CPU, 0.77s total GPU, 0.79s total wall, 354x 
Pass: Batch: 2.164985ms GPU, 0.77s total GPU, 0.77s total wall, 354x
Run:  [17/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.379328ms GPU, 1.404315ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.375270ms GPU, 0.52s total GPU, 0.52s total wall, 380x
Run:  [18/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.683008ms GPU, 0.706916ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.679923ms GPU, 0.52s total GPU, 0.52s total wall, 765x
Run:  [19/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.122299ms GPU, 3.146640ms CPU, 1.35s total GPU, 1.37s total wall, 432x 
Pass: Batch: 3.119682ms GPU, 1.35s total GPU, 1.35s total wall, 432x
Run:  [20/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.245720ms GPU, 1.269953ms CPU, 0.48s total GPU, 0.50s total wall, 386x 
Pass: Batch: 1.244727ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [21/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.602731ms GPU, 0.626737ms CPU, 0.23s total GPU, 0.24s total wall, 374x 
Pass: Batch: 0.595214ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [22/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.477079ms GPU, 0.501087ms CPU, 0.17s total GPU, 0.19s total wall, 360x 
Pass: Batch: 0.481917ms GPU, 0.53s total GPU, 0.53s total wall, 1091x
Run:  [23/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.692989ms GPU, 0.717035ms CPU, 0.24s total GPU, 0.25s total wall, 344x 
Pass: Batch: 0.693602ms GPU, 0.52s total GPU, 0.52s total wall, 754x
Run:  [24/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 3.459819ms GPU, 3.483975ms CPU, 1.37s total GPU, 1.39s total wall, 396x 
Pass: Batch: 3.451948ms GPU, 1.37s total GPU, 1.37s total wall, 396x
Run:  [25/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.903120ms GPU, 2.927263ms CPU, 1.78s total GPU, 1.81s total wall, 614x 
Pass: Batch: 2.911871ms GPU, 1.79s total GPU, 1.79s total wall, 614x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.359272ms GPU, 1.383989ms CPU, 0.29s total GPU, 0.29s total wall, 210x 
Pass: Batch: 1.356723ms GPU, 0.52s total GPU, 0.52s total wall, 386x
Run:  [27/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.344480ms GPU, 1.368591ms CPU, 0.86s total GPU, 0.89s total wall, 642x 
Pass: Batch: 1.345753ms GPU, 0.86s total GPU, 0.86s total wall, 642x
Run:  [28/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.567897ms GPU, 0.591826ms CPU, 0.17s total GPU, 0.18s total wall, 300x 
Pass: Batch: 0.561312ms GPU, 0.52s total GPU, 0.52s total wall, 919x
Run:  [29/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.672768ms GPU, 0.697052ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.670166ms GPU, 0.52s total GPU, 0.52s total wall, 777x
Run:  [30/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.439270ms GPU, 0.462982ms CPU, 0.17s total GPU, 0.19s total wall, 388x 
Pass: Batch: 0.446880ms GPU, 0.53s total GPU, 0.53s total wall, 1181x
Run:  [31/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.827014ms GPU, 0.850717ms CPU, 0.27s total GPU, 0.29s total wall, 328x 
Pass: Batch: 0.826497ms GPU, 0.52s total GPU, 0.52s total wall, 634x
Run:  [32/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.645867ms GPU, 1.670031ms CPU, 0.53s total GPU, 0.54s total wall, 322x 
Pass: Batch: 1.647336ms GPU, 0.53s total GPU, 0.53s total wall, 322x
Run:  [33/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.259624ms GPU, 0.283259ms CPU, 0.12s total GPU, 0.14s total wall, 458x 
Pass: Batch: 0.261785ms GPU, 0.53s total GPU, 0.53s total wall, 2023x
Run:  [34/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.260039ms GPU, 0.283960ms CPU, 0.10s total GPU, 0.12s total wall, 398x 
Pass: Batch: 0.256601ms GPU, 0.51s total GPU, 0.52s total wall, 2007x
Run:  [35/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 2.173889ms GPU, 2.197820ms CPU, 0.99s total GPU, 1.01s total wall, 456x 
Pass: Batch: 2.164985ms GPU, 0.99s total GPU, 0.99s total wall, 456x
Run:  [36/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 5.126406ms GPU, 5.150822ms CPU, 4.57s total GPU, 4.61s total wall, 892x 
Pass: Batch: 5.123988ms GPU, 4.57s total GPU, 4.57s total wall, 892x
Run:  [37/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 5.126369ms GPU, 5.150780ms CPU, 1.68s total GPU, 1.70s total wall, 328x 
Pass: Batch: 5.124021ms GPU, 1.68s total GPU, 1.68s total wall, 328x
Run:  [38/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 2.617344ms GPU, 2.642214ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 2.614850ms GPU, 0.52s total GPU, 0.52s total wall, 200x
Run:  [39/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 7.274295ms GPU, 7.298982ms CPU, 2.18s total GPU, 2.20s total wall, 300x 
Pass: Batch: 7.272004ms GPU, 2.18s total GPU, 2.18s total wall, 300x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 4.655600ms GPU, 4.680010ms CPU, 1.82s total GPU, 1.84s total wall, 392x 
Pass: Batch: 4.653218ms GPU, 1.82s total GPU, 1.82s total wall, 392x
Run:  [41/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.823116ms GPU, 0.847610ms CPU, 0.28s total GPU, 0.29s total wall, 336x 
Pass: Batch: 0.820705ms GPU, 0.52s total GPU, 0.52s total wall, 635x
Run:  [42/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.129285ms GPU, 0.152967ms CPU, 0.04s total GPU, 0.05s total wall, 314x 
Pass: Batch: 0.127003ms GPU, 0.50s total GPU, 0.50s total wall, 3953x
Run:  [43/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.235431ms GPU, 0.259522ms CPU, 0.08s total GPU, 0.09s total wall, 332x 
Pass: Batch: 0.232913ms GPU, 0.51s total GPU, 0.51s total wall, 2196x
Run:  [44/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.232716ms GPU, 0.256645ms CPU, 0.07s total GPU, 0.08s total wall, 306x 
Pass: Batch: 0.230211ms GPU, 0.51s total GPU, 0.51s total wall, 2205x
Run:  [45/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.951811ms GPU, 0.978118ms CPU, 0.29s total GPU, 0.30s total wall, 302x 
Pass: Batch: 0.948857ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [46/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.471040ms GPU, 0.495198ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.468359ms GPU, 0.52s total GPU, 0.52s total wall, 1107x
Run:  [47/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 1.305103ms GPU, 1.329278ms CPU, 0.62s total GPU, 0.64s total wall, 476x 
Pass: Batch: 1.316425ms GPU, 0.63s total GPU, 0.63s total wall, 476x
Run:  [48/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 5.473387ms GPU, 5.497641ms CPU, 2.04s total GPU, 2.05s total wall, 372x 
Pass: Batch: 5.463695ms GPU, 2.03s total GPU, 2.03s total wall, 372x
Run:  [49/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 2.588847ms GPU, 2.613127ms CPU, 1.52s total GPU, 1.54s total wall, 586x 
Pass: Batch: 2.586266ms GPU, 1.52s total GPU, 1.52s total wall, 586x
Run:  [50/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 2.571684ms GPU, 2.596084ms CPU, 0.80s total GPU, 0.81s total wall, 310x 
Pass: Batch: 2.569322ms GPU, 0.80s total GPU, 0.80s total wall, 310x
Run:  [51/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 1.424729ms GPU, 1.448954ms CPU, 0.52s total GPU, 0.53s total wall, 362x 
Pass: Batch: 1.422200ms GPU, 0.52s total GPU, 0.52s total wall, 368x
Run:  [52/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.865661ms GPU, 1.889887ms CPU, 0.60s total GPU, 0.62s total wall, 322x 
Pass: Batch: 1.863130ms GPU, 0.60s total GPU, 0.60s total wall, 322x
Run:  [53/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 2.414632ms GPU, 2.438677ms CPU, 0.75s total GPU, 0.76s total wall, 310x 
Pass: Batch: 2.437057ms GPU, 0.76s total GPU, 0.76s total wall, 310x
Run:  [54/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.459321ms GPU, 0.483431ms CPU, 0.23s total GPU, 0.25s total wall, 500x 
Pass: Batch: 0.460813ms GPU, 0.53s total GPU, 0.53s total wall, 1142x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.503833ms GPU, 0.527786ms CPU, 0.14s total GPU, 0.16s total wall, 284x 
Pass: Batch: 0.508719ms GPU, 0.53s total GPU, 0.53s total wall, 1036x
Run:  [56/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.340419ms GPU, 0.363972ms CPU, 0.15s total GPU, 0.17s total wall, 450x 
Pass: Batch: 0.343965ms GPU, 0.53s total GPU, 0.53s total wall, 1534x
Run:  [57/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.546028ms GPU, 0.570030ms CPU, 0.18s total GPU, 0.19s total wall, 330x 
Pass: Batch: 0.547886ms GPU, 0.52s total GPU, 0.52s total wall, 957x
Run:  [58/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.591975ms GPU, 0.615871ms CPU, 0.21s total GPU, 0.22s total wall, 348x 
Pass: Batch: 0.593905ms GPU, 0.52s total GPU, 0.52s total wall, 880x
Run:  [59/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 2.189136ms GPU, 2.213188ms CPU, 0.29s total GPU, 0.30s total wall, 134x 
Pass: Batch: 2.166886ms GPU, 0.52s total GPU, 0.52s total wall, 240x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.556146ms GPU, 1.580450ms CPU, 0.92s total GPU, 0.94s total wall, 588x 
Pass: Batch: 1.567653ms GPU, 0.92s total GPU, 0.92s total wall, 588x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.457440ms GPU, 1.481548ms CPU, 0.73s total GPU, 0.75s total wall, 502x 
Pass: Batch: 1.448517ms GPU, 0.73s total GPU, 0.73s total wall, 502x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.868031ms GPU, 2.892409ms CPU, 1.14s total GPU, 1.16s total wall, 398x 
Pass: Batch: 2.872361ms GPU, 1.14s total GPU, 1.14s total wall, 398x
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.700439ms GPU, 1.724653ms CPU, 0.64s total GPU, 0.66s total wall, 378x 
Pass: Batch: 1.711416ms GPU, 0.65s total GPU, 0.65s total wall, 378x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.662354ms GPU, 1.686814ms CPU, 0.71s total GPU, 0.73s total wall, 428x 
Pass: Batch: 1.651588ms GPU, 0.71s total GPU, 0.71s total wall, 428x
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 3.351352ms GPU, 3.375661ms CPU, 1.37s total GPU, 1.39s total wall, 410x 
Pass: Batch: 3.351839ms GPU, 1.37s total GPU, 1.37s total wall, 410x
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.458673ms GPU, 0.482832ms CPU, 0.01s total GPU, 0.01s total wall, 26x 
Pass: Batch: 0.474137ms GPU, 0.54s total GPU, 0.54s total wall, 1139x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.002161ms GPU, 0.023189ms CPU, 0.00s total GPU, 0.02s total wall, 516x 
Pass: Batch: 0.000045ms GPU, 0.50s total GPU, 0.50s total wall, 11083147x
Skip: N/A
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 2.486765ms GPU, 2.510735ms CPU, 0.79s total GPU, 0.80s total wall, 316x 
Pass: Batch: 2.484007ms GPU, 0.78s total GPU, 0.78s total wall, 316x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.648775ms GPU, 1.672823ms CPU, 0.57s total GPU, 0.59s total wall, 348x 
Pass: Batch: 1.646589ms GPU, 0.57s total GPU, 0.57s total wall, 348x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 1.292873ms GPU, 1.317014ms CPU, 0.40s total GPU, 0.41s total wall, 308x 
Pass: Batch: 1.290859ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.890289ms GPU, 0.914198ms CPU, 0.29s total GPU, 0.30s total wall, 324x 
Pass: Batch: 0.893081ms GPU, 0.53s total GPU, 0.53s total wall, 588x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.618496ms GPU, 0.643700ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.622972ms GPU, 0.53s total GPU, 0.53s total wall, 843x
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.476642ms GPU, 0.500375ms CPU, 0.16s total GPU, 0.18s total wall, 340x 
Pass: Batch: 0.469841ms GPU, 0.51s total GPU, 0.51s total wall, 1095x
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.885765ms GPU, 0.909885ms CPU, 0.36s total GPU, 0.38s total wall, 412x 
Pass: Batch: 0.891964ms GPU, 0.53s total GPU, 0.53s total wall, 594x
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.623616ms GPU, 0.647896ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.622706ms GPU, 0.52s total GPU, 0.52s total wall, 838x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.476872ms GPU, 0.500641ms CPU, 0.25s total GPU, 0.27s total wall, 516x 
Pass: Batch: 0.468882ms GPU, 0.51s total GPU, 0.51s total wall, 1098x
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.358969ms GPU, 0.382897ms CPU, 0.11s total GPU, 0.12s total wall, 304x 
Pass: Batch: 0.363282ms GPU, 0.53s total GPU, 0.53s total wall, 1451x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.696448ms GPU, 0.720461ms CPU, 0.47s total GPU, 0.50s total wall, 670x 
Pass: Batch: 0.689662ms GPU, 0.52s total GPU, 0.52s total wall, 755x
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.441081ms GPU, 0.465142ms CPU, 0.13s total GPU, 0.14s total wall, 288x 
Pass: Batch: 0.440434ms GPU, 0.52s total GPU, 0.52s total wall, 1181x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.449280ms GPU, 0.473290ms CPU, 0.20s total GPU, 0.23s total wall, 456x 
Pass: Batch: 0.442937ms GPU, 0.51s total GPU, 0.51s total wall, 1155x
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.142272ms GPU, 0.165621ms CPU, 0.04s total GPU, 0.06s total wall, 304x 
Pass: Batch: 0.147983ms GPU, 0.53s total GPU, 0.53s total wall, 3594x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.353918ms GPU, 0.377451ms CPU, 0.15s total GPU, 0.17s total wall, 432x 
Pass: Batch: 0.346193ms GPU, 0.51s total GPU, 0.51s total wall, 1485x
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.332074ms GPU, 0.355743ms CPU, 0.13s total GPU, 0.15s total wall, 402x 
Pass: Batch: 0.329440ms GPU, 0.52s total GPU, 0.52s total wall, 1567x
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.145354ms GPU, 0.168776ms CPU, 0.04s total GPU, 0.05s total wall, 264x 
Pass: Batch: 0.151174ms GPU, 0.51s total GPU, 0.51s total wall, 3381x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 4.060797ms GPU, 4.084910ms CPU, 1.53s total GPU, 1.55s total wall, 378x 
Pass: Batch: 4.046219ms GPU, 1.53s total GPU, 1.53s total wall, 378x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 4.060200ms GPU, 4.084335ms CPU, 1.25s total GPU, 1.26s total wall, 308x 
Pass: Batch: 4.057919ms GPU, 1.25s total GPU, 1.25s total wall, 308x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 2.619457ms GPU, 2.643461ms CPU, 0.54s total GPU, 0.55s total wall, 206x 
Pass: Batch: 2.617220ms GPU, 0.54s total GPU, 0.54s total wall, 206x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.176198ms GPU, 2.200347ms CPU, 0.65s total GPU, 0.67s total wall, 300x 
Pass: Batch: 2.172583ms GPU, 0.65s total GPU, 0.65s total wall, 300x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.168685ms GPU, 2.192689ms CPU, 0.80s total GPU, 0.82s total wall, 370x 
Pass: Batch: 2.172001ms GPU, 0.80s total GPU, 0.80s total wall, 370x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.259629ms GPU, 2.284011ms CPU, 0.71s total GPU, 0.72s total wall, 314x 
Pass: Batch: 2.263434ms GPU, 0.71s total GPU, 0.71s total wall, 314x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.266790ms GPU, 2.290982ms CPU, 1.64s total GPU, 1.67s total wall, 722x 
Pass: Batch: 2.281410ms GPU, 1.65s total GPU, 1.65s total wall, 722x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.051470ms GPU, 2.075648ms CPU, 1.01s total GPU, 1.04s total wall, 494x 
Pass: Batch: 2.044538ms GPU, 1.01s total GPU, 1.01s total wall, 494x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.068226ms GPU, 2.092361ms CPU, 1.09s total GPU, 1.12s total wall, 528x 
Pass: Batch: 2.065573ms GPU, 1.09s total GPU, 1.09s total wall, 528x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.253299ms GPU, 2.277505ms CPU, 0.71s total GPU, 0.73s total wall, 316x 
Pass: Batch: 2.250677ms GPU, 0.71s total GPU, 0.71s total wall, 316x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.110101ms GPU, 2.134123ms CPU, 0.64s total GPU, 0.65s total wall, 302x 
Pass: Batch: 2.126444ms GPU, 0.64s total GPU, 0.64s total wall, 302x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.743145ms GPU, 1.767479ms CPU, 0.54s total GPU, 0.55s total wall, 310x 
Pass: Batch: 1.757035ms GPU, 0.54s total GPU, 0.54s total wall, 310x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.735721ms GPU, 1.759743ms CPU, 0.66s total GPU, 0.67s total wall, 378x 
Pass: Batch: 1.740220ms GPU, 0.66s total GPU, 0.66s total wall, 378x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.798359ms GPU, 2.822409ms CPU, 1.37s total GPU, 1.39s total wall, 488x 
Pass: Batch: 2.803607ms GPU, 1.37s total GPU, 1.37s total wall, 488x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.615550ms GPU, 2.639845ms CPU, 0.83s total GPU, 0.85s total wall, 318x 
Pass: Batch: 2.622071ms GPU, 0.83s total GPU, 0.83s total wall, 318x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.900883ms GPU, 5.925322ms CPU, 2.68s total GPU, 2.70s total wall, 454x 
Pass: Batch: 5.903554ms GPU, 2.68s total GPU, 2.68s total wall, 454x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.059498ms GPU, 6.083726ms CPU, 2.81s total GPU, 2.83s total wall, 464x 
Pass: Batch: 6.064031ms GPU, 2.81s total GPU, 2.81s total wall, 464x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.258721ms GPU, 6.283283ms CPU, 4.71s total GPU, 4.74s total wall, 752x 
Pass: Batch: 6.259324ms GPU, 4.71s total GPU, 4.71s total wall, 752x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.209271ms GPU, 4.233308ms CPU, 1.27s total GPU, 1.28s total wall, 302x 
Pass: Batch: 4.206772ms GPU, 1.27s total GPU, 1.27s total wall, 302x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.541912ms GPU, 3.566222ms CPU, 1.23s total GPU, 1.24s total wall, 346x 
Pass: Batch: 3.539450ms GPU, 1.22s total GPU, 1.22s total wall, 346x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.234747ms GPU, 5.258906ms CPU, 1.89s total GPU, 1.91s total wall, 362x 
Pass: Batch: 5.231975ms GPU, 1.89s total GPU, 1.89s total wall, 362x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.287072ms GPU, 5.311532ms CPU, 1.80s total GPU, 1.81s total wall, 340x 
Pass: Batch: 5.284870ms GPU, 1.80s total GPU, 1.80s total wall, 340x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.224631ms GPU, 6.248860ms CPU, 3.77s total GPU, 3.80s total wall, 606x 
Pass: Batch: 6.230325ms GPU, 3.78s total GPU, 3.78s total wall, 606x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.821791ms GPU, 0.845886ms CPU, 0.41s total GPU, 0.43s total wall, 498x 
Pass: Batch: 0.826748ms GPU, 0.53s total GPU, 0.53s total wall, 638x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.527079ms GPU, 1.551035ms CPU, 0.71s total GPU, 0.74s total wall, 468x 
Pass: Batch: 1.536648ms GPU, 0.72s total GPU, 0.72s total wall, 468x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.701588ms GPU, 1.725869ms CPU, 0.76s total GPU, 0.78s total wall, 444x 
Pass: Batch: 1.700075ms GPU, 0.75s total GPU, 0.75s total wall, 444x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.349207ms GPU, 1.373492ms CPU, 0.73s total GPU, 0.75s total wall, 540x 
Pass: Batch: 1.357705ms GPU, 0.73s total GPU, 0.73s total wall, 540x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.541411ms GPU, 1.565431ms CPU, 0.87s total GPU, 0.89s total wall, 564x 
Pass: Batch: 1.543429ms GPU, 0.87s total GPU, 0.87s total wall, 564x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.444706ms GPU, 1.468970ms CPU, 0.68s total GPU, 0.70s total wall, 468x 
Pass: Batch: 1.445304ms GPU, 0.68s total GPU, 0.68s total wall, 468x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.674877ms GPU, 1.698904ms CPU, 0.74s total GPU, 0.76s total wall, 444x 
Pass: Batch: 1.675801ms GPU, 0.74s total GPU, 0.74s total wall, 444x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.765859ms GPU, 1.789824ms CPU, 0.88s total GPU, 0.91s total wall, 500x 
Pass: Batch: 1.770758ms GPU, 0.89s total GPU, 0.89s total wall, 500x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.000489ms GPU, 2.024571ms CPU, 0.86s total GPU, 0.88s total wall, 430x 
Pass: Batch: 2.000234ms GPU, 0.86s total GPU, 0.86s total wall, 430x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.248751ms GPU, 2.273030ms CPU, 0.05s total GPU, 0.05s total wall, 22x 
Pass: Batch: 2.246023ms GPU, 0.52s total GPU, 0.52s total wall, 233x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.573421ms GPU, 2.597719ms CPU, 0.92s total GPU, 0.94s total wall, 358x 
Pass: Batch: 2.570738ms GPU, 0.92s total GPU, 0.92s total wall, 358x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.321493ms GPU, 1.345658ms CPU, 0.38s total GPU, 0.40s total wall, 290x 
Pass: Batch: 1.333024ms GPU, 0.53s total GPU, 0.53s total wall, 397x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.309470ms GPU, 1.333813ms CPU, 0.76s total GPU, 0.79s total wall, 580x 
Pass: Batch: 1.311839ms GPU, 0.76s total GPU, 0.76s total wall, 580x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.343343ms GPU, 2.367347ms CPU, 1.42s total GPU, 1.45s total wall, 608x 
Pass: Batch: 2.350809ms GPU, 1.43s total GPU, 1.43s total wall, 608x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.859491ms GPU, 3.883588ms CPU, 2.56s total GPU, 2.59s total wall, 664x 
Pass: Batch: 3.863689ms GPU, 2.57s total GPU, 2.57s total wall, 664x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.338171ms GPU, 4.362362ms CPU, 2.88s total GPU, 2.91s total wall, 664x 
Pass: Batch: 4.339322ms GPU, 2.88s total GPU, 2.88s total wall, 664x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.911398ms GPU, 3.935580ms CPU, 2.44s total GPU, 2.47s total wall, 624x 
Pass: Batch: 3.912015ms GPU, 2.44s total GPU, 2.44s total wall, 624x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.400256ms GPU, 2.425175ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.399114ms GPU, 0.52s total GPU, 0.52s total wall, 218x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.543223ms GPU, 2.567391ms CPU, 1.74s total GPU, 1.78s total wall, 686x 
Pass: Batch: 2.552642ms GPU, 1.75s total GPU, 1.75s total wall, 686x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.202391ms GPU, 4.226524ms CPU, 2.17s total GPU, 2.19s total wall, 516x 
Pass: Batch: 4.206159ms GPU, 2.17s total GPU, 2.17s total wall, 516x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 15.515706ms GPU, 15.540420ms CPU, 6.86s total GPU, 6.88s total wall, 442x 
Pass: Batch: 15.512474ms GPU, 6.86s total GPU, 6.86s total wall, 442x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 18.079088ms GPU, 18.103596ms CPU, 13.09s total GPU, 13.12s total wall, 724x 
Pass: Batch: 18.080026ms GPU, 13.09s total GPU, 13.09s total wall, 724x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.366008ms GPU, 4.390374ms CPU, 1.34s total GPU, 1.35s total wall, 306x 
Pass: Batch: 4.363204ms GPU, 1.34s total GPU, 1.34s total wall, 306x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.665874ms GPU, 4.690025ms CPU, 2.17s total GPU, 2.20s total wall, 466x 
Pass: Batch: 4.671530ms GPU, 2.18s total GPU, 2.18s total wall, 466x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 12.757168ms GPU, 12.781708ms CPU, 4.01s total GPU, 4.02s total wall, 314x 
Pass: Batch: 12.745542ms GPU, 4.00s total GPU, 4.00s total wall, 314x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 7.754692ms GPU, 7.779180ms CPU, 3.95s total GPU, 3.98s total wall, 510x 
Pass: Batch: 7.751818ms GPU, 3.95s total GPU, 3.95s total wall, 510x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.331276ms GPU, 3.355556ms CPU, 2.11s total GPU, 2.14s total wall, 634x 
Pass: Batch: 3.337814ms GPU, 2.12s total GPU, 2.12s total wall, 634x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.793840ms GPU, 3.818048ms CPU, 1.80s total GPU, 1.82s total wall, 474x 
Pass: Batch: 3.803086ms GPU, 1.80s total GPU, 1.80s total wall, 474x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.333969ms GPU, 4.358223ms CPU, 3.42s total GPU, 3.46s total wall, 790x 
Pass: Batch: 4.342684ms GPU, 3.43s total GPU, 3.43s total wall, 790x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.725836ms GPU, 4.750125ms CPU, 1.73s total GPU, 1.75s total wall, 366x 
Pass: Batch: 4.725713ms GPU, 1.73s total GPU, 1.73s total wall, 366x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.942917ms GPU, 5.967202ms CPU, 1.83s total GPU, 1.84s total wall, 308x 
Pass: Batch: 5.955049ms GPU, 1.83s total GPU, 1.83s total wall, 308x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.969659ms GPU, 5.993957ms CPU, 3.58s total GPU, 3.61s total wall, 600x 
Pass: Batch: 5.970103ms GPU, 3.58s total GPU, 3.58s total wall, 600x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 38.446422ms GPU, 38.471516ms CPU, 14.61s total GPU, 14.63s total wall, 380x 
Pass: Batch: 38.441197ms GPU, 14.61s total GPU, 14.61s total wall, 380x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 23.014755ms GPU, 23.039638ms CPU, 11.55s total GPU, 11.58s total wall, 502x 
Pass: Batch: 23.037538ms GPU, 11.56s total GPU, 11.57s total wall, 502x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.377303ms GPU, 2.401421ms CPU, 1.07s total GPU, 1.09s total wall, 448x 
Pass: Batch: 2.366622ms GPU, 1.06s total GPU, 1.06s total wall, 448x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.362001ms GPU, 2.386221ms CPU, 0.80s total GPU, 0.82s total wall, 340x 
Pass: Batch: 2.369530ms GPU, 0.81s total GPU, 0.81s total wall, 340x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.433312ms GPU, 2.457712ms CPU, 0.92s total GPU, 0.94s total wall, 380x 
Pass: Batch: 2.438443ms GPU, 0.93s total GPU, 0.93s total wall, 380x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.116724ms GPU, 4.140975ms CPU, 1.26s total GPU, 1.27s total wall, 306x 
Pass: Batch: 4.105945ms GPU, 1.26s total GPU, 1.26s total wall, 306x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.240570ms GPU, 2.264862ms CPU, 0.79s total GPU, 0.80s total wall, 352x 
Pass: Batch: 2.237574ms GPU, 0.79s total GPU, 0.79s total wall, 352x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.250565ms GPU, 2.274986ms CPU, 0.68s total GPU, 0.69s total wall, 302x 
Pass: Batch: 2.247517ms GPU, 0.68s total GPU, 0.68s total wall, 302x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.430679ms GPU, 2.455049ms CPU, 0.74s total GPU, 0.75s total wall, 304x 
Pass: Batch: 2.427739ms GPU, 0.74s total GPU, 0.74s total wall, 304x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.934744ms GPU, 3.959027ms CPU, 1.19s total GPU, 1.20s total wall, 302x 
Pass: Batch: 3.932489ms GPU, 1.19s total GPU, 1.19s total wall, 302x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.107391ms GPU, 5.131709ms CPU, 2.52s total GPU, 2.55s total wall, 494x 
Pass: Batch: 5.103423ms GPU, 2.52s total GPU, 2.52s total wall, 494x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.035511ms GPU, 5.059800ms CPU, 1.69s total GPU, 1.71s total wall, 336x 
Pass: Batch: 5.031516ms GPU, 1.69s total GPU, 1.69s total wall, 336x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.776278ms GPU, 5.800478ms CPU, 2.17s total GPU, 2.19s total wall, 376x 
Pass: Batch: 5.772582ms GPU, 2.17s total GPU, 2.17s total wall, 376x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.381885ms GPU, 5.406257ms CPU, 1.72s total GPU, 1.74s total wall, 320x 
Pass: Batch: 5.378093ms GPU, 1.72s total GPU, 1.72s total wall, 320x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.110423ms GPU, 5.134823ms CPU, 14.87s total GPU, 15.00s total wall, 2910x 
Pass: Batch: 5.124428ms GPU, 14.91s total GPU, 14.91s total wall, 2910x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.106626ms GPU, 5.131070ms CPU, 2.80s total GPU, 2.82s total wall, 548x 
Pass: Batch: 5.120763ms GPU, 2.81s total GPU, 2.81s total wall, 548x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.426490ms GPU, 5.451115ms CPU, 2.50s total GPU, 2.52s total wall, 460x 
Pass: Batch: 5.444174ms GPU, 2.50s total GPU, 2.50s total wall, 460x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.418816ms GPU, 4.443018ms CPU, 1.61s total GPU, 1.62s total wall, 364x 
Pass: Batch: 4.408326ms GPU, 1.60s total GPU, 1.60s total wall, 364x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.058997ms GPU, 5.083404ms CPU, 1.60s total GPU, 1.61s total wall, 316x 
Pass: Batch: 5.057024ms GPU, 1.60s total GPU, 1.60s total wall, 316x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.165804ms GPU, 5.190004ms CPU, 1.61s total GPU, 1.63s total wall, 312x 
Pass: Batch: 5.163320ms GPU, 1.61s total GPU, 1.61s total wall, 312x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.720040ms GPU, 7.744419ms CPU, 2.36s total GPU, 2.38s total wall, 306x 
Pass: Batch: 7.717674ms GPU, 2.36s total GPU, 2.36s total wall, 306x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.933106ms GPU, 6.957413ms CPU, 2.12s total GPU, 2.14s total wall, 306x 
Pass: Batch: 6.930245ms GPU, 2.12s total GPU, 2.12s total wall, 306x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.915357ms GPU, 0.939582ms CPU, 0.48s total GPU, 0.51s total wall, 526x 
Pass: Batch: 0.914848ms GPU, 0.52s total GPU, 0.52s total wall, 571x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.637294ms GPU, 1.661553ms CPU, 0.82s total GPU, 0.84s total wall, 500x 
Pass: Batch: 1.634738ms GPU, 0.82s total GPU, 0.82s total wall, 500x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.796611ms GPU, 1.820753ms CPU, 0.63s total GPU, 0.64s total wall, 350x 
Pass: Batch: 1.792111ms GPU, 0.63s total GPU, 0.63s total wall, 350x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.324444ms GPU, 1.348808ms CPU, 0.67s total GPU, 0.69s total wall, 504x 
Pass: Batch: 1.329786ms GPU, 0.67s total GPU, 0.67s total wall, 504x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.810950ms GPU, 1.835097ms CPU, 0.94s total GPU, 0.97s total wall, 520x 
Pass: Batch: 1.804073ms GPU, 0.94s total GPU, 0.94s total wall, 520x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.887524ms GPU, 1.911930ms CPU, 0.83s total GPU, 0.85s total wall, 438x 
Pass: Batch: 1.885027ms GPU, 0.83s total GPU, 0.83s total wall, 438x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.310865ms GPU, 2.335232ms CPU, 0.71s total GPU, 0.73s total wall, 308x 
Pass: Batch: 2.308372ms GPU, 0.71s total GPU, 0.71s total wall, 308x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.214912ms GPU, 2.239325ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.212315ms GPU, 0.52s total GPU, 0.52s total wall, 237x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.628659ms GPU, 2.652853ms CPU, 0.80s total GPU, 0.81s total wall, 304x 
Pass: Batch: 2.626153ms GPU, 0.80s total GPU, 0.80s total wall, 304x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.247854ms GPU, 3.272034ms CPU, 1.05s total GPU, 1.06s total wall, 322x 
Pass: Batch: 3.245364ms GPU, 1.05s total GPU, 1.05s total wall, 322x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.574784ms GPU, 3.600039ms CPU, 0.04s total GPU, 0.04s total wall, 10x 
Pass: Batch: 3.572214ms GPU, 0.53s total GPU, 0.53s total wall, 147x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.818546ms GPU, 3.842716ms CPU, 1.89s total GPU, 1.91s total wall, 494x 
Pass: Batch: 3.815409ms GPU, 1.88s total GPU, 1.88s total wall, 494x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.732371ms GPU, 3.756860ms CPU, 1.16s total GPU, 1.17s total wall, 310x 
Pass: Batch: 3.730478ms GPU, 1.16s total GPU, 1.16s total wall, 310x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.564749ms GPU, 2.588843ms CPU, 0.93s total GPU, 0.94s total wall, 362x 
Pass: Batch: 2.561822ms GPU, 0.93s total GPU, 0.93s total wall, 362x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.947907ms GPU, 5.972411ms CPU, 2.18s total GPU, 2.19s total wall, 366x 
Pass: Batch: 5.944460ms GPU, 2.18s total GPU, 2.18s total wall, 366x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.471607ms GPU, 6.496016ms CPU, 1.99s total GPU, 2.01s total wall, 308x 
Pass: Batch: 6.468422ms GPU, 1.99s total GPU, 1.99s total wall, 308x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.840455ms GPU, 3.864659ms CPU, 1.18s total GPU, 1.20s total wall, 308x 
Pass: Batch: 3.837776ms GPU, 1.18s total GPU, 1.18s total wall, 308x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.427318ms GPU, 11.451722ms CPU, 3.54s total GPU, 3.56s total wall, 310x 
Pass: Batch: 11.425174ms GPU, 3.54s total GPU, 3.54s total wall, 310x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 13.681866ms GPU, 13.706366ms CPU, 4.16s total GPU, 4.17s total wall, 304x 
Pass: Batch: 13.680000ms GPU, 4.16s total GPU, 4.16s total wall, 304x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.414272ms GPU, 9.438846ms CPU, 3.31s total GPU, 3.33s total wall, 352x 
Pass: Batch: 9.410906ms GPU, 3.31s total GPU, 3.31s total wall, 352x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 49.935527ms GPU, 49.960994ms CPU, 15.03s total GPU, 15.04s total wall, 301x 
Pass: Batch: 49.931898ms GPU, 15.03s total GPU, 15.03s total wall, 301x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 49.791830ms GPU, 49.817292ms CPU, 14.99s total GPU, 15.00s total wall, 301x 
Pass: Batch: 49.785760ms GPU, 14.99s total GPU, 14.99s total wall, 301x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 22.382265ms GPU, 22.407041ms CPU, 13.25s total GPU, 13.28s total wall, 592x 
Pass: Batch: 22.374350ms GPU, 13.25s total GPU, 13.25s total wall, 592x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.229034ms GPU, 9.253353ms CPU, 3.06s total GPU, 3.08s total wall, 332x 
Pass: Batch: 9.244188ms GPU, 3.07s total GPU, 3.07s total wall, 332x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 23.983456ms GPU, 24.873641ms CPU, 7.67s total GPU, 8.02s total wall, 320x 
Pass: Batch: 23.980493ms GPU, 7.67s total GPU, 7.67s total wall, 320x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.041386ms GPU, 33.066276ms CPU, 15.00s total GPU, 15.02s total wall, 454x 
Pass: Batch: 33.035821ms GPU, 15.00s total GPU, 15.00s total wall, 454x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.919041ms GPU, 11.943795ms CPU, 6.84s total GPU, 6.87s total wall, 574x 
Pass: Batch: 11.916465ms GPU, 6.84s total GPU, 6.84s total wall, 574x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 12.256419ms GPU, 12.280899ms CPU, 4.46s total GPU, 4.48s total wall, 364x 
Pass: Batch: 12.254008ms GPU, 4.46s total GPU, 4.46s total wall, 364x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.014479ms GPU, 15.039236ms CPU, 5.65s total GPU, 5.66s total wall, 376x 
Pass: Batch: 15.010426ms GPU, 5.64s total GPU, 5.64s total wall, 376x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.214276ms GPU, 15.238985ms CPU, 5.02s total GPU, 5.04s total wall, 330x 
Pass: Batch: 15.210905ms GPU, 5.02s total GPU, 5.02s total wall, 330x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.846380ms GPU, 16.871158ms CPU, 7.78s total GPU, 7.80s total wall, 462x 
Pass: Batch: 16.843395ms GPU, 7.78s total GPU, 7.78s total wall, 462x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 17.110858ms GPU, 17.135674ms CPU, 5.95s total GPU, 5.97s total wall, 348x 
Pass: Batch: 17.107480ms GPU, 5.95s total GPU, 5.95s total wall, 348x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 78.237829ms GPU, 78.264061ms CPU, 15.02s total GPU, 15.03s total wall, 192x 
Pass: Batch: 78.193989ms GPU, 15.01s total GPU, 15.01s total wall, 192x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 41.289299ms GPU, 41.315041ms CPU, 14.99s total GPU, 15.01s total wall, 363x 
Pass: Batch: 41.294064ms GPU, 14.99s total GPU, 14.99s total wall, 363x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.001569ms GPU, 4.025949ms CPU, 2.07s total GPU, 2.10s total wall, 518x 
Pass: Batch: 4.011870ms GPU, 2.08s total GPU, 2.08s total wall, 518x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.184666ms GPU, 4.208944ms CPU, 2.06s total GPU, 2.08s total wall, 492x 
Pass: Batch: 4.194354ms GPU, 2.06s total GPU, 2.06s total wall, 492x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.279244ms GPU, 4.303821ms CPU, 2.01s total GPU, 2.03s total wall, 470x 
Pass: Batch: 4.286501ms GPU, 2.01s total GPU, 2.01s total wall, 470x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.950977ms GPU, 4.975311ms CPU, 2.89s total GPU, 2.92s total wall, 584x 
Pass: Batch: 4.965206ms GPU, 2.90s total GPU, 2.90s total wall, 584x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.813057ms GPU, 2.837347ms CPU, 1.12s total GPU, 1.14s total wall, 398x 
Pass: Batch: 2.821689ms GPU, 1.12s total GPU, 1.12s total wall, 398x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.982532ms GPU, 3.006880ms CPU, 1.02s total GPU, 1.04s total wall, 342x 
Pass: Batch: 2.990646ms GPU, 1.02s total GPU, 1.02s total wall, 342x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.938598ms GPU, 2.962950ms CPU, 0.94s total GPU, 0.96s total wall, 320x 
Pass: Batch: 2.947718ms GPU, 0.94s total GPU, 0.94s total wall, 320x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.218088ms GPU, 3.242499ms CPU, 1.06s total GPU, 1.08s total wall, 330x 
Pass: Batch: 3.224064ms GPU, 1.06s total GPU, 1.06s total wall, 330x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.138517ms GPU, 3.163091ms CPU, 1.35s total GPU, 1.37s total wall, 430x 
Pass: Batch: 3.145173ms GPU, 1.35s total GPU, 1.35s total wall, 430x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.802713ms GPU, 2.826833ms CPU, 1.47s total GPU, 1.49s total wall, 524x 
Pass: Batch: 2.813381ms GPU, 1.47s total GPU, 1.47s total wall, 524x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.768651ms GPU, 3.793090ms CPU, 1.62s total GPU, 1.64s total wall, 430x 
Pass: Batch: 3.774895ms GPU, 1.62s total GPU, 1.62s total wall, 430x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.180341ms GPU, 4.204824ms CPU, 1.42s total GPU, 1.44s total wall, 340x 
Pass: Batch: 4.182892ms GPU, 1.42s total GPU, 1.42s total wall, 340x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.905875ms GPU, 2.930210ms CPU, 1.52s total GPU, 1.54s total wall, 522x 
Pass: Batch: 2.911544ms GPU, 1.52s total GPU, 1.52s total wall, 522x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.398163ms GPU, 3.422386ms CPU, 1.65s total GPU, 1.67s total wall, 486x 
Pass: Batch: 3.403816ms GPU, 1.65s total GPU, 1.65s total wall, 486x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.493176ms GPU, 4.517762ms CPU, 2.17s total GPU, 2.19s total wall, 482x 
Pass: Batch: 4.494710ms GPU, 2.17s total GPU, 2.17s total wall, 482x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.620245ms GPU, 3.644509ms CPU, 1.59s total GPU, 1.61s total wall, 440x 
Pass: Batch: 3.623066ms GPU, 1.59s total GPU, 1.59s total wall, 440x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.944726ms GPU, 3.969075ms CPU, 1.85s total GPU, 1.87s total wall, 468x 
Pass: Batch: 3.950982ms GPU, 1.85s total GPU, 1.85s total wall, 468x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.750993ms GPU, 7.775324ms CPU, 2.81s total GPU, 2.82s total wall, 362x 
Pass: Batch: 7.760774ms GPU, 2.81s total GPU, 2.81s total wall, 362x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.031594ms GPU, 7.055832ms CPU, 3.07s total GPU, 3.09s total wall, 436x 
Pass: Batch: 7.037135ms GPU, 3.07s total GPU, 3.07s total wall, 436x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.511862ms GPU, 10.536508ms CPU, 8.89s total GPU, 8.93s total wall, 846x 
Pass: Batch: 10.517391ms GPU, 8.90s total GPU, 8.90s total wall, 846x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.083614ms GPU, 2.107734ms CPU, 1.01s total GPU, 1.03s total wall, 484x 
Pass: Batch: 2.088467ms GPU, 1.01s total GPU, 1.01s total wall, 484x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.012775ms GPU, 2.036750ms CPU, 0.70s total GPU, 0.72s total wall, 348x 
Pass: Batch: 2.018445ms GPU, 0.70s total GPU, 0.70s total wall, 348x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.308719ms GPU, 2.332725ms CPU, 1.28s total GPU, 1.30s total wall, 554x 
Pass: Batch: 2.317872ms GPU, 1.28s total GPU, 1.28s total wall, 554x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.939334ms GPU, 1.963963ms CPU, 0.90s total GPU, 0.92s total wall, 462x 
Pass: Batch: 1.945970ms GPU, 0.90s total GPU, 0.90s total wall, 462x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.146559ms GPU, 2.170654ms CPU, 0.79s total GPU, 0.81s total wall, 370x 
Pass: Batch: 2.149780ms GPU, 0.80s total GPU, 0.80s total wall, 370x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.146038ms GPU, 2.170334ms CPU, 1.05s total GPU, 1.07s total wall, 490x 
Pass: Batch: 2.150544ms GPU, 1.05s total GPU, 1.05s total wall, 490x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.488479ms GPU, 2.512502ms CPU, 0.92s total GPU, 0.93s total wall, 368x 
Pass: Batch: 2.490707ms GPU, 0.92s total GPU, 0.92s total wall, 368x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.410724ms GPU, 2.434932ms CPU, 1.51s total GPU, 1.54s total wall, 628x 
Pass: Batch: 2.419877ms GPU, 1.52s total GPU, 1.52s total wall, 628x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.773879ms GPU, 2.798030ms CPU, 1.22s total GPU, 1.24s total wall, 440x 
Pass: Batch: 2.774947ms GPU, 1.22s total GPU, 1.22s total wall, 440x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.513955ms GPU, 2.538012ms CPU, 1.04s total GPU, 1.05s total wall, 412x 
Pass: Batch: 2.506506ms GPU, 1.03s total GPU, 1.03s total wall, 412x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.829656ms GPU, 2.853827ms CPU, 1.22s total GPU, 1.24s total wall, 432x 
Pass: Batch: 2.832875ms GPU, 1.22s total GPU, 1.22s total wall, 432x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.035207ms GPU, 2.059677ms CPU, 1.45s total GPU, 1.48s total wall, 712x 
Pass: Batch: 2.047692ms GPU, 1.46s total GPU, 1.46s total wall, 712x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.631695ms GPU, 3.656384ms CPU, 1.22s total GPU, 1.24s total wall, 336x 
Pass: Batch: 3.643767ms GPU, 1.22s total GPU, 1.22s total wall, 336x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.247909ms GPU, 4.272481ms CPU, 2.22s total GPU, 2.24s total wall, 522x 
Pass: Batch: 4.256077ms GPU, 2.22s total GPU, 2.22s total wall, 522x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.421351ms GPU, 6.446160ms CPU, 3.57s total GPU, 3.60s total wall, 556x 
Pass: Batch: 6.424977ms GPU, 3.57s total GPU, 3.57s total wall, 556x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.372496ms GPU, 7.397333ms CPU, 2.68s total GPU, 2.70s total wall, 364x 
Pass: Batch: 7.379014ms GPU, 2.69s total GPU, 2.69s total wall, 364x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.102697ms GPU, 7.127438ms CPU, 3.96s total GPU, 3.99s total wall, 558x 
Pass: Batch: 7.100093ms GPU, 3.96s total GPU, 3.96s total wall, 558x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.561814ms GPU, 4.586462ms CPU, 3.03s total GPU, 3.06s total wall, 664x 
Pass: Batch: 4.576467ms GPU, 3.04s total GPU, 3.04s total wall, 664x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.956601ms GPU, 4.981311ms CPU, 2.85s total GPU, 2.87s total wall, 574x 
Pass: Batch: 4.968164ms GPU, 2.85s total GPU, 2.85s total wall, 574x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.003722ms GPU, 4.028248ms CPU, 2.46s total GPU, 2.49s total wall, 614x 
Pass: Batch: 4.009187ms GPU, 2.46s total GPU, 2.46s total wall, 614x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.896830ms GPU, 4.921248ms CPU, 1.53s total GPU, 1.54s total wall, 312x 
Pass: Batch: 4.907254ms GPU, 1.53s total GPU, 1.53s total wall, 312x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.864691ms GPU, 5.888738ms CPU, 2.39s total GPU, 2.41s total wall, 408x 
Pass: Batch: 5.850469ms GPU, 2.39s total GPU, 2.39s total wall, 408x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.136524ms GPU, 5.161221ms CPU, 2.66s total GPU, 2.68s total wall, 518x 
Pass: Batch: 5.153015ms GPU, 2.67s total GPU, 2.67s total wall, 518x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.479362ms GPU, 6.503710ms CPU, 2.84s total GPU, 2.86s total wall, 438x 
Pass: Batch: 6.470869ms GPU, 2.83s total GPU, 2.83s total wall, 438x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.635156ms GPU, 12.659851ms CPU, 5.71s total GPU, 5.73s total wall, 452x 
Pass: Batch: 12.635265ms GPU, 5.71s total GPU, 5.71s total wall, 452x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.699888ms GPU, 6.724417ms CPU, 3.63s total GPU, 3.66s total wall, 542x 
Pass: Batch: 6.709584ms GPU, 3.64s total GPU, 3.64s total wall, 542x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.448330ms GPU, 3.472774ms CPU, 1.11s total GPU, 1.13s total wall, 322x 
Pass: Batch: 3.448151ms GPU, 1.11s total GPU, 1.11s total wall, 322x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.907254ms GPU, 3.931521ms CPU, 2.35s total GPU, 2.38s total wall, 602x 
Pass: Batch: 3.909863ms GPU, 2.35s total GPU, 2.35s total wall, 602x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.485392ms GPU, 4.509814ms CPU, 1.93s total GPU, 1.95s total wall, 430x 
Pass: Batch: 4.490990ms GPU, 1.93s total GPU, 1.93s total wall, 430x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.924320ms GPU, 4.948806ms CPU, 3.24s total GPU, 3.27s total wall, 658x 
Pass: Batch: 4.928786ms GPU, 3.24s total GPU, 3.24s total wall, 658x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.344460ms GPU, 6.369149ms CPU, 3.39s total GPU, 3.41s total wall, 534x 
Pass: Batch: 6.352777ms GPU, 3.39s total GPU, 3.39s total wall, 534x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.537228ms GPU, 6.561815ms CPU, 3.88s total GPU, 3.91s total wall, 594x 
Pass: Batch: 6.533270ms GPU, 3.88s total GPU, 3.88s total wall, 594x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 38.593985ms GPU, 38.619490ms CPU, 13.82s total GPU, 13.83s total wall, 358x 
Pass: Batch: 38.591355ms GPU, 13.82s total GPU, 13.82s total wall, 358x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 23.589959ms GPU, 23.615286ms CPU, 11.51s total GPU, 11.54s total wall, 488x 
Pass: Batch: 23.601886ms GPU, 11.52s total GPU, 11.52s total wall, 488x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.190856ms GPU, 5.215491ms CPU, 2.18s total GPU, 2.20s total wall, 420x 
Pass: Batch: 5.179802ms GPU, 2.18s total GPU, 2.18s total wall, 420x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.352633ms GPU, 5.377329ms CPU, 2.63s total GPU, 2.66s total wall, 492x 
Pass: Batch: 5.361431ms GPU, 2.64s total GPU, 2.64s total wall, 492x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.556836ms GPU, 5.581490ms CPU, 2.57s total GPU, 2.59s total wall, 462x 
Pass: Batch: 5.566659ms GPU, 2.57s total GPU, 2.57s total wall, 462x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.934739ms GPU, 8.959488ms CPU, 3.48s total GPU, 3.50s total wall, 390x 
Pass: Batch: 8.933549ms GPU, 3.48s total GPU, 3.48s total wall, 390x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.065544ms GPU, 3.090173ms CPU, 0.93s total GPU, 0.94s total wall, 302x 
Pass: Batch: 3.062821ms GPU, 0.92s total GPU, 0.93s total wall, 302x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.235212ms GPU, 3.259705ms CPU, 1.29s total GPU, 1.31s total wall, 398x 
Pass: Batch: 3.242481ms GPU, 1.29s total GPU, 1.29s total wall, 398x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.136937ms GPU, 3.161346ms CPU, 1.96s total GPU, 1.99s total wall, 624x 
Pass: Batch: 3.141286ms GPU, 1.96s total GPU, 1.96s total wall, 624x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.894650ms GPU, 3.919079ms CPU, 1.54s total GPU, 1.56s total wall, 396x 
Pass: Batch: 3.887735ms GPU, 1.54s total GPU, 1.54s total wall, 396x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.622376ms GPU, 3.646887ms CPU, 1.40s total GPU, 1.42s total wall, 386x 
Pass: Batch: 3.619052ms GPU, 1.40s total GPU, 1.40s total wall, 386x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.512936ms GPU, 3.537479ms CPU, 1.45s total GPU, 1.47s total wall, 414x 
Pass: Batch: 3.509421ms GPU, 1.45s total GPU, 1.45s total wall, 414x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.537122ms GPU, 4.561811ms CPU, 2.66s total GPU, 2.69s total wall, 586x 
Pass: Batch: 4.543614ms GPU, 2.66s total GPU, 2.66s total wall, 586x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.063359ms GPU, 5.087927ms CPU, 2.49s total GPU, 2.51s total wall, 492x 
Pass: Batch: 5.060854ms GPU, 2.49s total GPU, 2.49s total wall, 492x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.453872ms GPU, 3.478293ms CPU, 1.55s total GPU, 1.58s total wall, 450x 
Pass: Batch: 3.451082ms GPU, 1.55s total GPU, 1.55s total wall, 450x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.450766ms GPU, 3.475285ms CPU, 1.21s total GPU, 1.22s total wall, 350x 
Pass: Batch: 3.447524ms GPU, 1.21s total GPU, 1.21s total wall, 350x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.873003ms GPU, 4.897490ms CPU, 2.60s total GPU, 2.63s total wall, 534x 
Pass: Batch: 4.872903ms GPU, 2.60s total GPU, 2.60s total wall, 534x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.210269ms GPU, 4.234984ms CPU, 1.62s total GPU, 1.63s total wall, 384x 
Pass: Batch: 4.208637ms GPU, 1.62s total GPU, 1.62s total wall, 384x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.493028ms GPU, 4.517534ms CPU, 1.82s total GPU, 1.83s total wall, 404x 
Pass: Batch: 4.490354ms GPU, 1.81s total GPU, 1.81s total wall, 404x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.035458ms GPU, 8.059991ms CPU, 2.84s total GPU, 2.86s total wall, 354x 
Pass: Batch: 8.032759ms GPU, 2.84s total GPU, 2.84s total wall, 354x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.721034ms GPU, 8.745610ms CPU, 3.30s total GPU, 3.31s total wall, 378x 
Pass: Batch: 8.718737ms GPU, 3.30s total GPU, 3.30s total wall, 378x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.312155ms GPU, 13.336902ms CPU, 9.05s total GPU, 9.08s total wall, 680x 
Pass: Batch: 13.307508ms GPU, 9.05s total GPU, 9.05s total wall, 680x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.300466ms GPU, 2.324796ms CPU, 0.89s total GPU, 0.91s total wall, 386x 
Pass: Batch: 2.299541ms GPU, 0.89s total GPU, 0.89s total wall, 386x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.093343ms GPU, 2.117664ms CPU, 1.50s total GPU, 1.54s total wall, 718x 
Pass: Batch: 2.097797ms GPU, 1.51s total GPU, 1.51s total wall, 718x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.392228ms GPU, 2.416487ms CPU, 1.03s total GPU, 1.05s total wall, 430x 
Pass: Batch: 2.399899ms GPU, 1.03s total GPU, 1.03s total wall, 430x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.102545ms GPU, 2.126852ms CPU, 1.00s total GPU, 1.02s total wall, 476x 
Pass: Batch: 2.095461ms GPU, 1.00s total GPU, 1.00s total wall, 476x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.414846ms GPU, 2.439185ms CPU, 1.18s total GPU, 1.20s total wall, 488x 
Pass: Batch: 2.412632ms GPU, 1.18s total GPU, 1.18s total wall, 488x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.450050ms GPU, 2.474383ms CPU, 0.81s total GPU, 0.82s total wall, 330x 
Pass: Batch: 2.447596ms GPU, 0.81s total GPU, 0.81s total wall, 330x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.795974ms GPU, 2.820272ms CPU, 1.08s total GPU, 1.10s total wall, 386x 
Pass: Batch: 2.793690ms GPU, 1.08s total GPU, 1.08s total wall, 386x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.721900ms GPU, 2.746216ms CPU, 0.82s total GPU, 0.84s total wall, 302x 
Pass: Batch: 2.719452ms GPU, 0.82s total GPU, 0.82s total wall, 302x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.088558ms GPU, 3.112859ms CPU, 1.40s total GPU, 1.42s total wall, 454x 
Pass: Batch: 3.086207ms GPU, 1.40s total GPU, 1.40s total wall, 454x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.481943ms GPU, 3.506354ms CPU, 1.05s total GPU, 1.07s total wall, 302x 
Pass: Batch: 3.479460ms GPU, 1.05s total GPU, 1.05s total wall, 302x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.804866ms GPU, 3.829404ms CPU, 1.87s total GPU, 1.89s total wall, 492x 
Pass: Batch: 3.802430ms GPU, 1.87s total GPU, 1.87s total wall, 492x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.461439ms GPU, 5.486030ms CPU, 2.06s total GPU, 2.08s total wall, 378x 
Pass: Batch: 5.458985ms GPU, 2.06s total GPU, 2.06s total wall, 378x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.005795ms GPU, 4.030291ms CPU, 1.23s total GPU, 1.25s total wall, 308x 
Pass: Batch: 4.003903ms GPU, 1.23s total GPU, 1.23s total wall, 308x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.155240ms GPU, 5.179887ms CPU, 2.15s total GPU, 2.17s total wall, 418x 
Pass: Batch: 5.153775ms GPU, 2.15s total GPU, 2.15s total wall, 418x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.200679ms GPU, 7.225209ms CPU, 2.74s total GPU, 2.75s total wall, 380x 
Pass: Batch: 7.210084ms GPU, 2.74s total GPU, 2.74s total wall, 380x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.979098ms GPU, 8.003796ms CPU, 3.53s total GPU, 3.55s total wall, 442x 
Pass: Batch: 7.982974ms GPU, 3.53s total GPU, 3.53s total wall, 442x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.478993ms GPU, 6.503673ms CPU, 4.32s total GPU, 4.35s total wall, 666x 
Pass: Batch: 6.482879ms GPU, 4.32s total GPU, 4.32s total wall, 666x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.289333ms GPU, 9.313988ms CPU, 4.24s total GPU, 4.26s total wall, 456x 
Pass: Batch: 9.292034ms GPU, 4.24s total GPU, 4.24s total wall, 456x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.120456ms GPU, 10.145171ms CPU, 5.02s total GPU, 5.04s total wall, 496x 
Pass: Batch: 10.117053ms GPU, 5.02s total GPU, 5.02s total wall, 496x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.005021ms GPU, 15.029882ms CPU, 6.51s total GPU, 6.53s total wall, 434x 
Pass: Batch: 15.001635ms GPU, 6.51s total GPU, 6.51s total wall, 434x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.229579ms GPU, 10.254261ms CPU, 3.93s total GPU, 3.95s total wall, 384x 
Pass: Batch: 10.227987ms GPU, 3.93s total GPU, 3.93s total wall, 384x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.401454ms GPU, 9.425903ms CPU, 2.88s total GPU, 2.89s total wall, 306x 
Pass: Batch: 9.424718ms GPU, 2.88s total GPU, 2.88s total wall, 306x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.746480ms GPU, 11.771165ms CPU, 6.08s total GPU, 6.11s total wall, 518x 
Pass: Batch: 11.745100ms GPU, 6.08s total GPU, 6.08s total wall, 518x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.581139ms GPU, 11.605839ms CPU, 5.28s total GPU, 5.30s total wall, 456x 
Pass: Batch: 11.580223ms GPU, 5.28s total GPU, 5.28s total wall, 456x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 30.139221ms GPU, 30.164402ms CPU, 14.98s total GPU, 15.00s total wall, 497x 
Pass: Batch: 30.132136ms GPU, 14.98s total GPU, 14.98s total wall, 497x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 36.694361ms GPU, 36.719798ms CPU, 15.01s total GPU, 15.03s total wall, 409x 
Pass: Batch: 36.684465ms GPU, 15.00s total GPU, 15.00s total wall, 409x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.670454ms GPU, 12.694898ms CPU, 5.22s total GPU, 5.24s total wall, 412x 
Pass: Batch: 12.668189ms GPU, 5.22s total GPU, 5.22s total wall, 412x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.934220ms GPU, 12.958635ms CPU, 3.98s total GPU, 4.00s total wall, 308x 
Pass: Batch: 12.931989ms GPU, 3.98s total GPU, 3.98s total wall, 308x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.018797ms GPU, 16.043669ms CPU, 8.14s total GPU, 8.16s total wall, 508x 
Pass: Batch: 16.015054ms GPU, 8.14s total GPU, 8.14s total wall, 508x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.732311ms GPU, 16.757066ms CPU, 13.02s total GPU, 13.05s total wall, 778x 
Pass: Batch: 16.731888ms GPU, 13.02s total GPU, 13.02s total wall, 778x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 21.668329ms GPU, 21.693414ms CPU, 14.97s total GPU, 15.01s total wall, 691x 
Pass: Batch: 21.668191ms GPU, 14.97s total GPU, 14.97s total wall, 691x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 18.357343ms GPU, 18.382238ms CPU, 11.93s total GPU, 11.96s total wall, 650x 
Pass: Batch: 18.352104ms GPU, 11.93s total GPU, 11.93s total wall, 650x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 107.314849ms GPU, 107.341787ms CPU, 15.02s total GPU, 15.03s total wall, 140x 
Pass: Batch: 107.262427ms GPU, 15.02s total GPU, 15.02s total wall, 140x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 56.119239ms GPU, 56.145004ms CPU, 15.04s total GPU, 15.05s total wall, 268x 
Pass: Batch: 56.092724ms GPU, 15.03s total GPU, 15.03s total wall, 268x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.962054ms GPU, 3.986919ms CPU, 1.99s total GPU, 2.01s total wall, 502x 
Pass: Batch: 3.973240ms GPU, 1.99s total GPU, 1.99s total wall, 502x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.156699ms GPU, 4.181366ms CPU, 1.90s total GPU, 1.92s total wall, 456x 
Pass: Batch: 4.162861ms GPU, 1.90s total GPU, 1.90s total wall, 456x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.257181ms GPU, 4.281948ms CPU, 2.07s total GPU, 2.09s total wall, 486x 
Pass: Batch: 4.266254ms GPU, 2.07s total GPU, 2.07s total wall, 486x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.925418ms GPU, 4.950247ms CPU, 2.47s total GPU, 2.50s total wall, 502x 
Pass: Batch: 4.940561ms GPU, 2.48s total GPU, 2.48s total wall, 502x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.861448ms GPU, 2.886044ms CPU, 1.39s total GPU, 1.41s total wall, 486x 
Pass: Batch: 2.874435ms GPU, 1.40s total GPU, 1.40s total wall, 486x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.971224ms GPU, 2.995752ms CPU, 1.38s total GPU, 1.40s total wall, 464x 
Pass: Batch: 2.984861ms GPU, 1.38s total GPU, 1.39s total wall, 464x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.939460ms GPU, 2.964028ms CPU, 1.87s total GPU, 1.90s total wall, 636x 
Pass: Batch: 2.947800ms GPU, 1.87s total GPU, 1.87s total wall, 636x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.196640ms GPU, 3.221073ms CPU, 2.28s total GPU, 2.31s total wall, 714x 
Pass: Batch: 3.201354ms GPU, 2.29s total GPU, 2.29s total wall, 714x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.131163ms GPU, 3.155740ms CPU, 1.87s total GPU, 1.90s total wall, 598x 
Pass: Batch: 3.135928ms GPU, 1.88s total GPU, 1.88s total wall, 598x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.798462ms GPU, 2.822995ms CPU, 1.16s total GPU, 1.18s total wall, 416x 
Pass: Batch: 2.809607ms GPU, 1.17s total GPU, 1.17s total wall, 416x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.761025ms GPU, 3.785782ms CPU, 1.84s total GPU, 1.87s total wall, 490x 
Pass: Batch: 3.769016ms GPU, 1.85s total GPU, 1.85s total wall, 490x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.161627ms GPU, 4.186330ms CPU, 2.75s total GPU, 2.79s total wall, 662x 
Pass: Batch: 4.177710ms GPU, 2.77s total GPU, 2.77s total wall, 662x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.919765ms GPU, 2.944564ms CPU, 1.66s total GPU, 1.69s total wall, 568x 
Pass: Batch: 2.926633ms GPU, 1.66s total GPU, 1.66s total wall, 568x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.421780ms GPU, 3.446462ms CPU, 1.80s total GPU, 1.82s total wall, 526x 
Pass: Batch: 3.431533ms GPU, 1.80s total GPU, 1.81s total wall, 526x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.503139ms GPU, 4.527881ms CPU, 2.57s total GPU, 2.59s total wall, 570x 
Pass: Batch: 4.510010ms GPU, 2.57s total GPU, 2.57s total wall, 570x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.662201ms GPU, 3.686839ms CPU, 1.87s total GPU, 1.89s total wall, 510x 
Pass: Batch: 3.663738ms GPU, 1.87s total GPU, 1.87s total wall, 510x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.936055ms GPU, 3.960704ms CPU, 1.87s total GPU, 1.89s total wall, 474x 
Pass: Batch: 3.940680ms GPU, 1.87s total GPU, 1.87s total wall, 474x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.654855ms GPU, 7.679222ms CPU, 4.96s total GPU, 4.99s total wall, 648x 
Pass: Batch: 7.665401ms GPU, 4.97s total GPU, 4.97s total wall, 648x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.041392ms GPU, 7.065931ms CPU, 3.90s total GPU, 3.93s total wall, 554x 
Pass: Batch: 7.043800ms GPU, 3.90s total GPU, 3.90s total wall, 554x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.577145ms GPU, 10.602308ms CPU, 8.02s total GPU, 8.05s total wall, 758x 
Pass: Batch: 10.589207ms GPU, 8.03s total GPU, 8.03s total wall, 758x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.078485ms GPU, 2.102803ms CPU, 1.48s total GPU, 1.51s total wall, 710x 
Pass: Batch: 2.081586ms GPU, 1.48s total GPU, 1.48s total wall, 710x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.016570ms GPU, 2.040761ms CPU, 1.04s total GPU, 1.07s total wall, 518x 
Pass: Batch: 2.019087ms GPU, 1.05s total GPU, 1.05s total wall, 518x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.301078ms GPU, 2.325269ms CPU, 1.28s total GPU, 1.31s total wall, 558x 
Pass: Batch: 2.309228ms GPU, 1.29s total GPU, 1.29s total wall, 558x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.937878ms GPU, 1.961909ms CPU, 0.93s total GPU, 0.96s total wall, 482x 
Pass: Batch: 1.941453ms GPU, 0.94s total GPU, 0.94s total wall, 482x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.170880ms GPU, 2.195174ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.177334ms GPU, 0.52s total GPU, 0.52s total wall, 241x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.166948ms GPU, 2.191139ms CPU, 0.93s total GPU, 0.95s total wall, 430x 
Pass: Batch: 2.166986ms GPU, 0.93s total GPU, 0.93s total wall, 430x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.496555ms GPU, 2.520708ms CPU, 1.00s total GPU, 1.02s total wall, 400x 
Pass: Batch: 2.494490ms GPU, 1.00s total GPU, 1.00s total wall, 400x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.411734ms GPU, 2.436041ms CPU, 1.27s total GPU, 1.29s total wall, 526x 
Pass: Batch: 2.414179ms GPU, 1.27s total GPU, 1.27s total wall, 526x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.776280ms GPU, 2.800577ms CPU, 1.16s total GPU, 1.18s total wall, 418x 
Pass: Batch: 2.778477ms GPU, 1.16s total GPU, 1.16s total wall, 418x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.546078ms GPU, 2.570363ms CPU, 1.17s total GPU, 1.19s total wall, 460x 
Pass: Batch: 2.538371ms GPU, 1.17s total GPU, 1.17s total wall, 460x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.854534ms GPU, 2.878707ms CPU, 1.02s total GPU, 1.04s total wall, 358x 
Pass: Batch: 2.859786ms GPU, 1.02s total GPU, 1.02s total wall, 358x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.048796ms GPU, 2.073395ms CPU, 0.72s total GPU, 0.73s total wall, 350x 
Pass: Batch: 2.060440ms GPU, 0.72s total GPU, 0.72s total wall, 350x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.621314ms GPU, 3.646015ms CPU, 1.20s total GPU, 1.22s total wall, 332x 
Pass: Batch: 3.632276ms GPU, 1.21s total GPU, 1.21s total wall, 332x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.231861ms GPU, 4.256444ms CPU, 4.12s total GPU, 4.17s total wall, 974x 
Pass: Batch: 4.241389ms GPU, 4.13s total GPU, 4.13s total wall, 974x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.426760ms GPU, 6.451712ms CPU, 3.20s total GPU, 3.22s total wall, 498x 
Pass: Batch: 6.432151ms GPU, 3.20s total GPU, 3.20s total wall, 498x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.369466ms GPU, 7.394299ms CPU, 3.17s total GPU, 3.19s total wall, 430x 
Pass: Batch: 7.379244ms GPU, 3.17s total GPU, 3.17s total wall, 430x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.126708ms GPU, 7.151478ms CPU, 4.06s total GPU, 4.09s total wall, 570x 
Pass: Batch: 7.132074ms GPU, 4.07s total GPU, 4.07s total wall, 570x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.561464ms GPU, 4.586220ms CPU, 2.00s total GPU, 2.02s total wall, 438x 
Pass: Batch: 4.568539ms GPU, 2.00s total GPU, 2.00s total wall, 438x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.970164ms GPU, 4.995105ms CPU, 2.82s total GPU, 2.85s total wall, 568x 
Pass: Batch: 4.979198ms GPU, 2.83s total GPU, 2.83s total wall, 568x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.965978ms GPU, 3.990581ms CPU, 2.01s total GPU, 2.03s total wall, 506x 
Pass: Batch: 3.977851ms GPU, 2.01s total GPU, 2.01s total wall, 506x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.919723ms GPU, 4.944517ms CPU, 2.18s total GPU, 2.21s total wall, 444x 
Pass: Batch: 4.923830ms GPU, 2.19s total GPU, 2.19s total wall, 444x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.829117ms GPU, 5.853459ms CPU, 2.38s total GPU, 2.40s total wall, 408x 
Pass: Batch: 5.815118ms GPU, 2.37s total GPU, 2.37s total wall, 408x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.163530ms GPU, 5.188331ms CPU, 2.53s total GPU, 2.55s total wall, 490x 
Pass: Batch: 5.178017ms GPU, 2.54s total GPU, 2.54s total wall, 490x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.439311ms GPU, 6.463744ms CPU, 2.34s total GPU, 2.36s total wall, 364x 
Pass: Batch: 6.430627ms GPU, 2.34s total GPU, 2.34s total wall, 364x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 12.628260ms GPU, 12.653049ms CPU, 6.34s total GPU, 6.36s total wall, 502x 
Pass: Batch: 12.628199ms GPU, 6.34s total GPU, 6.34s total wall, 502x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.687528ms GPU, 6.712198ms CPU, 3.36s total GPU, 3.38s total wall, 502x 
Pass: Batch: 6.692913ms GPU, 3.36s total GPU, 3.36s total wall, 502x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.445012ms GPU, 3.469523ms CPU, 1.07s total GPU, 1.09s total wall, 312x 
Pass: Batch: 3.449666ms GPU, 1.08s total GPU, 1.08s total wall, 312x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.911311ms GPU, 3.935770ms CPU, 1.77s total GPU, 1.79s total wall, 452x 
Pass: Batch: 3.914220ms GPU, 1.77s total GPU, 1.77s total wall, 452x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.489575ms GPU, 4.514091ms CPU, 3.67s total GPU, 3.71s total wall, 818x 
Pass: Batch: 4.499400ms GPU, 3.68s total GPU, 3.68s total wall, 818x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.944435ms GPU, 4.968906ms CPU, 1.87s total GPU, 1.89s total wall, 378x 
Pass: Batch: 4.954735ms GPU, 1.87s total GPU, 1.87s total wall, 378x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.340822ms GPU, 6.365538ms CPU, 2.73s total GPU, 2.75s total wall, 430x 
Pass: Batch: 6.351543ms GPU, 2.73s total GPU, 2.73s total wall, 430x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.537069ms GPU, 6.561824ms CPU, 2.37s total GPU, 2.38s total wall, 362x 
Pass: Batch: 6.534600ms GPU, 2.37s total GPU, 2.37s total wall, 362x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 38.547595ms GPU, 38.573028ms CPU, 12.49s total GPU, 12.50s total wall, 324x 
Pass: Batch: 38.544314ms GPU, 12.49s total GPU, 12.49s total wall, 324x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 23.711378ms GPU, 23.736659ms CPU, 14.99s total GPU, 15.02s total wall, 632x 
Pass: Batch: 23.727062ms GPU, 15.00s total GPU, 15.00s total wall, 632x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.182059ms GPU, 5.206791ms CPU, 2.04s total GPU, 2.06s total wall, 394x 
Pass: Batch: 5.171473ms GPU, 2.04s total GPU, 2.04s total wall, 394x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.385085ms GPU, 5.409761ms CPU, 2.32s total GPU, 2.34s total wall, 430x 
Pass: Batch: 5.382918ms GPU, 2.31s total GPU, 2.31s total wall, 430x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.579778ms GPU, 5.604449ms CPU, 2.32s total GPU, 2.34s total wall, 416x 
Pass: Batch: 5.576704ms GPU, 2.32s total GPU, 2.32s total wall, 416x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.912460ms GPU, 8.937286ms CPU, 3.97s total GPU, 4.00s total wall, 446x 
Pass: Batch: 8.910272ms GPU, 3.97s total GPU, 3.97s total wall, 446x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.088289ms GPU, 3.112579ms CPU, 0.93s total GPU, 0.95s total wall, 302x 
Pass: Batch: 3.085437ms GPU, 0.93s total GPU, 0.93s total wall, 302x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.259119ms GPU, 3.283623ms CPU, 1.79s total GPU, 1.81s total wall, 548x 
Pass: Batch: 3.264523ms GPU, 1.79s total GPU, 1.79s total wall, 548x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.149898ms GPU, 3.174325ms CPU, 1.83s total GPU, 1.86s total wall, 582x 
Pass: Batch: 3.150897ms GPU, 1.83s total GPU, 1.83s total wall, 582x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.892381ms GPU, 3.916893ms CPU, 1.60s total GPU, 1.62s total wall, 410x 
Pass: Batch: 3.883750ms GPU, 1.59s total GPU, 1.59s total wall, 410x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.637951ms GPU, 3.662486ms CPU, 1.43s total GPU, 1.44s total wall, 392x 
Pass: Batch: 3.636483ms GPU, 1.43s total GPU, 1.43s total wall, 392x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.511910ms GPU, 3.536488ms CPU, 1.24s total GPU, 1.25s total wall, 352x 
Pass: Batch: 3.507875ms GPU, 1.23s total GPU, 1.23s total wall, 352x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.543062ms GPU, 4.567717ms CPU, 2.54s total GPU, 2.56s total wall, 558x 
Pass: Batch: 4.551953ms GPU, 2.54s total GPU, 2.54s total wall, 558x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.052565ms GPU, 5.077070ms CPU, 2.22s total GPU, 2.24s total wall, 440x 
Pass: Batch: 5.058120ms GPU, 2.23s total GPU, 2.23s total wall, 440x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.470692ms GPU, 3.495503ms CPU, 1.32s total GPU, 1.34s total wall, 380x 
Pass: Batch: 3.467884ms GPU, 1.32s total GPU, 1.32s total wall, 380x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.433480ms GPU, 3.457923ms CPU, 1.36s total GPU, 1.38s total wall, 396x 
Pass: Batch: 3.430790ms GPU, 1.36s total GPU, 1.36s total wall, 396x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.858613ms GPU, 4.883454ms CPU, 2.33s total GPU, 2.35s total wall, 480x 
Pass: Batch: 4.860896ms GPU, 2.33s total GPU, 2.33s total wall, 480x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.216392ms GPU, 4.240983ms CPU, 1.67s total GPU, 1.69s total wall, 396x 
Pass: Batch: 4.208159ms GPU, 1.67s total GPU, 1.67s total wall, 396x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.513959ms GPU, 4.538507ms CPU, 2.28s total GPU, 2.30s total wall, 504x 
Pass: Batch: 4.510405ms GPU, 2.27s total GPU, 2.27s total wall, 504x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.057541ms GPU, 8.082061ms CPU, 2.88s total GPU, 2.90s total wall, 358x 
Pass: Batch: 8.055737ms GPU, 2.88s total GPU, 2.88s total wall, 358x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.731839ms GPU, 8.756338ms CPU, 3.18s total GPU, 3.20s total wall, 364x 
Pass: Batch: 8.729456ms GPU, 3.18s total GPU, 3.18s total wall, 364x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.331577ms GPU, 13.356448ms CPU, 9.04s total GPU, 9.07s total wall, 678x 
Pass: Batch: 13.327452ms GPU, 9.04s total GPU, 9.04s total wall, 678x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.283967ms GPU, 2.308222ms CPU, 1.11s total GPU, 1.13s total wall, 486x 
Pass: Batch: 2.290203ms GPU, 1.11s total GPU, 1.11s total wall, 486x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.081015ms GPU, 2.105496ms CPU, 1.28s total GPU, 1.31s total wall, 614x 
Pass: Batch: 2.084582ms GPU, 1.28s total GPU, 1.28s total wall, 614x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.383960ms GPU, 2.408165ms CPU, 1.25s total GPU, 1.28s total wall, 526x 
Pass: Batch: 2.388827ms GPU, 1.26s total GPU, 1.26s total wall, 526x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.111508ms GPU, 2.135631ms CPU, 1.00s total GPU, 1.02s total wall, 472x 
Pass: Batch: 2.103854ms GPU, 0.99s total GPU, 0.99s total wall, 472x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.422603ms GPU, 2.446832ms CPU, 0.74s total GPU, 0.75s total wall, 306x 
Pass: Batch: 2.420207ms GPU, 0.74s total GPU, 0.74s total wall, 306x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.443185ms GPU, 2.467365ms CPU, 0.76s total GPU, 0.77s total wall, 310x 
Pass: Batch: 2.440678ms GPU, 0.76s total GPU, 0.76s total wall, 310x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.788769ms GPU, 2.813031ms CPU, 0.90s total GPU, 0.91s total wall, 322x 
Pass: Batch: 2.786272ms GPU, 0.90s total GPU, 0.90s total wall, 322x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.728686ms GPU, 2.752877ms CPU, 0.83s total GPU, 0.85s total wall, 306x 
Pass: Batch: 2.726363ms GPU, 0.83s total GPU, 0.83s total wall, 306x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.101333ms GPU, 3.125511ms CPU, 1.02s total GPU, 1.04s total wall, 330x 
Pass: Batch: 3.098801ms GPU, 1.02s total GPU, 1.02s total wall, 330x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.456017ms GPU, 3.480426ms CPU, 1.42s total GPU, 1.44s total wall, 412x 
Pass: Batch: 3.453632ms GPU, 1.42s total GPU, 1.42s total wall, 412x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.773191ms GPU, 3.797413ms CPU, 1.18s total GPU, 1.19s total wall, 312x 
Pass: Batch: 3.770680ms GPU, 1.18s total GPU, 1.18s total wall, 312x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.449600ms GPU, 5.474231ms CPU, 2.18s total GPU, 2.20s total wall, 400x 
Pass: Batch: 5.447171ms GPU, 2.18s total GPU, 2.18s total wall, 400x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.002690ms GPU, 4.027257ms CPU, 1.39s total GPU, 1.41s total wall, 348x 
Pass: Batch: 4.000653ms GPU, 1.39s total GPU, 1.39s total wall, 348x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.133656ms GPU, 5.158263ms CPU, 2.06s total GPU, 2.08s total wall, 402x 
Pass: Batch: 5.131868ms GPU, 2.06s total GPU, 2.06s total wall, 402x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.203205ms GPU, 7.227981ms CPU, 2.33s total GPU, 2.35s total wall, 324x 
Pass: Batch: 7.209105ms GPU, 2.34s total GPU, 2.34s total wall, 324x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.983862ms GPU, 8.008548ms CPU, 3.69s total GPU, 3.71s total wall, 462x 
Pass: Batch: 7.989747ms GPU, 3.69s total GPU, 3.69s total wall, 462x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.485701ms GPU, 6.510371ms CPU, 4.15s total GPU, 4.18s total wall, 640x 
Pass: Batch: 6.487762ms GPU, 4.15s total GPU, 4.15s total wall, 640x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.317170ms GPU, 9.341894ms CPU, 5.27s total GPU, 5.30s total wall, 566x 
Pass: Batch: 9.322115ms GPU, 5.28s total GPU, 5.28s total wall, 566x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.118315ms GPU, 10.143072ms CPU, 6.05s total GPU, 6.08s total wall, 598x 
Pass: Batch: 10.121197ms GPU, 6.05s total GPU, 6.05s total wall, 598x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.953974ms GPU, 14.978779ms CPU, 7.87s total GPU, 7.89s total wall, 526x 
Pass: Batch: 14.953406ms GPU, 7.87s total GPU, 7.87s total wall, 526x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.236274ms GPU, 10.261005ms CPU, 3.62s total GPU, 3.64s total wall, 354x 
Pass: Batch: 10.233662ms GPU, 3.62s total GPU, 3.62s total wall, 354x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.433045ms GPU, 9.457565ms CPU, 2.94s total GPU, 2.96s total wall, 312x 
Pass: Batch: 9.431089ms GPU, 2.94s total GPU, 2.94s total wall, 312x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.747707ms GPU, 11.772662ms CPU, 5.33s total GPU, 5.36s total wall, 454x 
Pass: Batch: 11.744802ms GPU, 5.33s total GPU, 5.33s total wall, 454x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.627361ms GPU, 11.652038ms CPU, 4.42s total GPU, 4.44s total wall, 380x 
Pass: Batch: 11.623359ms GPU, 4.42s total GPU, 4.42s total wall, 380x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 30.128850ms GPU, 30.154014ms CPU, 15.00s total GPU, 15.03s total wall, 498x 
Pass: Batch: 30.117885ms GPU, 15.00s total GPU, 15.00s total wall, 498x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 36.629179ms GPU, 36.654590ms CPU, 14.98s total GPU, 15.00s total wall, 409x 
Pass: Batch: 36.618606ms GPU, 14.98s total GPU, 14.98s total wall, 409x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.699701ms GPU, 12.724319ms CPU, 5.38s total GPU, 5.40s total wall, 424x 
Pass: Batch: 12.697718ms GPU, 5.38s total GPU, 5.38s total wall, 424x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.934539ms GPU, 12.958847ms CPU, 4.09s total GPU, 4.10s total wall, 316x 
Pass: Batch: 12.932482ms GPU, 4.09s total GPU, 4.09s total wall, 316x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.966715ms GPU, 15.991612ms CPU, 7.12s total GPU, 7.14s total wall, 446x 
Pass: Batch: 15.962553ms GPU, 7.12s total GPU, 7.12s total wall, 446x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.720611ms GPU, 16.745541ms CPU, 11.37s total GPU, 11.40s total wall, 680x 
Pass: Batch: 16.717379ms GPU, 11.37s total GPU, 11.37s total wall, 680x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 21.554863ms GPU, 21.579880ms CPU, 14.98s total GPU, 15.01s total wall, 695x 
Pass: Batch: 21.549653ms GPU, 14.98s total GPU, 14.98s total wall, 695x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 18.259792ms GPU, 18.284645ms CPU, 11.87s total GPU, 11.90s total wall, 650x 
Pass: Batch: 18.256263ms GPU, 11.87s total GPU, 11.87s total wall, 650x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 107.122717ms GPU, 107.149922ms CPU, 15.00s total GPU, 15.00s total wall, 140x 
Pass: Batch: 107.063747ms GPU, 14.99s total GPU, 14.99s total wall, 140x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 55.775879ms GPU, 55.801751ms CPU, 15.00s total GPU, 15.02s total wall, 269x 
Pass: Batch: 55.740647ms GPU, 14.99s total GPU, 14.99s total wall, 269x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.150734ms GPU, 8.175246ms CPU, 3.03s total GPU, 3.05s total wall, 372x 
Pass: Batch: 8.147615ms GPU, 3.03s total GPU, 3.03s total wall, 372x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691854ms GPU, 8.716313ms CPU, 3.77s total GPU, 3.79s total wall, 434x 
Pass: Batch: 8.689541ms GPU, 3.77s total GPU, 3.77s total wall, 434x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691805ms GPU, 8.716251ms CPU, 2.87s total GPU, 2.88s total wall, 330x 
Pass: Batch: 8.689599ms GPU, 2.87s total GPU, 2.87s total wall, 330x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.082140ms GPU, 14.106713ms CPU, 4.70s total GPU, 4.72s total wall, 334x 
Pass: Batch: 14.080108ms GPU, 4.70s total GPU, 4.70s total wall, 334x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.311454ms GPU, 4.335805ms CPU, 1.13s total GPU, 1.14s total wall, 262x 
Pass: Batch: 4.309270ms GPU, 1.13s total GPU, 1.13s total wall, 262x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.578423ms GPU, 4.602701ms CPU, 1.38s total GPU, 1.40s total wall, 302x 
Pass: Batch: 4.576205ms GPU, 1.38s total GPU, 1.38s total wall, 302x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.847616ms GPU, 4.872059ms CPU, 0.05s total GPU, 0.05s total wall, 10x 
Pass: Batch: 4.845492ms GPU, 0.52s total GPU, 0.52s total wall, 108x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.310940ms GPU, 5.335390ms CPU, 1.65s total GPU, 1.66s total wall, 310x 
Pass: Batch: 5.308733ms GPU, 1.65s total GPU, 1.65s total wall, 310x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.942171ms GPU, 4.966560ms CPU, 1.50s total GPU, 1.52s total wall, 304x 
Pass: Batch: 4.939975ms GPU, 1.50s total GPU, 1.50s total wall, 304x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.930887ms GPU, 4.955181ms CPU, 1.67s total GPU, 1.68s total wall, 338x 
Pass: Batch: 4.928730ms GPU, 1.67s total GPU, 1.67s total wall, 338x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.941696ms GPU, 6.965918ms CPU, 0.07s total GPU, 0.07s total wall, 10x 
Pass: Batch: 6.939320ms GPU, 0.52s total GPU, 0.52s total wall, 75x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.671096ms GPU, 6.695473ms CPU, 2.45s total GPU, 2.47s total wall, 368x 
Pass: Batch: 6.668867ms GPU, 2.45s total GPU, 2.45s total wall, 368x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.961901ms GPU, 4.986219ms CPU, 1.73s total GPU, 1.74s total wall, 348x 
Pass: Batch: 4.959670ms GPU, 1.73s total GPU, 1.73s total wall, 348x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.479037ms GPU, 4.503281ms CPU, 2.18s total GPU, 2.20s total wall, 486x 
Pass: Batch: 4.476884ms GPU, 2.18s total GPU, 2.18s total wall, 486x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.178589ms GPU, 7.203026ms CPU, 2.66s total GPU, 2.67s total wall, 370x 
Pass: Batch: 7.176400ms GPU, 2.66s total GPU, 2.66s total wall, 370x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.691303ms GPU, 6.715628ms CPU, 2.19s total GPU, 2.21s total wall, 328x 
Pass: Batch: 6.689108ms GPU, 2.19s total GPU, 2.19s total wall, 328x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.046464ms GPU, 10.071427ms CPU, 0.10s total GPU, 0.10s total wall, 10x 
Pass: Batch: 10.044259ms GPU, 0.52s total GPU, 0.52s total wall, 52x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.342399ms GPU, 11.366888ms CPU, 3.88s total GPU, 3.89s total wall, 342x 
Pass: Batch: 11.340216ms GPU, 3.88s total GPU, 3.88s total wall, 342x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.554288ms GPU, 11.578751ms CPU, 3.67s total GPU, 3.69s total wall, 318x 
Pass: Batch: 11.552037ms GPU, 3.67s total GPU, 3.67s total wall, 318x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654777ms GPU, 22.679587ms CPU, 8.38s total GPU, 8.40s total wall, 370x 
Pass: Batch: 22.652571ms GPU, 8.38s total GPU, 8.38s total wall, 370x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654628ms GPU, 22.679301ms CPU, 8.93s total GPU, 8.94s total wall, 394x 
Pass: Batch: 22.652382ms GPU, 8.93s total GPU, 8.93s total wall, 394x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.127610ms GPU, 4.151805ms CPU, 1.30s total GPU, 1.31s total wall, 314x 
Pass: Batch: 4.125396ms GPU, 1.30s total GPU, 1.30s total wall, 314x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.410546ms GPU, 4.434727ms CPU, 1.37s total GPU, 1.38s total wall, 310x 
Pass: Batch: 4.408277ms GPU, 1.37s total GPU, 1.37s total wall, 310x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.987782ms GPU, 4.012131ms CPU, 1.38s total GPU, 1.40s total wall, 346x 
Pass: Batch: 3.985523ms GPU, 1.38s total GPU, 1.38s total wall, 346x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.158804ms GPU, 3.183077ms CPU, 0.97s total GPU, 0.99s total wall, 308x 
Pass: Batch: 3.156553ms GPU, 0.97s total GPU, 0.97s total wall, 308x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.857367ms GPU, 5.881625ms CPU, 1.85s total GPU, 1.87s total wall, 316x 
Pass: Batch: 5.855177ms GPU, 1.85s total GPU, 1.85s total wall, 316x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.194242ms GPU, 7.218573ms CPU, 2.16s total GPU, 2.17s total wall, 300x 
Pass: Batch: 7.192863ms GPU, 2.16s total GPU, 2.16s total wall, 300x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.884275ms GPU, 5.908593ms CPU, 2.14s total GPU, 2.16s total wall, 364x 
Pass: Batch: 5.882115ms GPU, 2.14s total GPU, 2.14s total wall, 364x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.222581ms GPU, 7.246970ms CPU, 2.95s total GPU, 2.97s total wall, 408x 
Pass: Batch: 7.220392ms GPU, 2.95s total GPU, 2.95s total wall, 408x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.297576ms GPU, 9.321996ms CPU, 3.18s total GPU, 3.20s total wall, 342x 
Pass: Batch: 9.295318ms GPU, 3.18s total GPU, 3.18s total wall, 342x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.755109ms GPU, 8.779692ms CPU, 2.75s total GPU, 2.76s total wall, 314x 
Pass: Batch: 8.752881ms GPU, 2.75s total GPU, 2.75s total wall, 314x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.656360ms GPU, 2.680534ms CPU, 0.83s total GPU, 0.85s total wall, 314x 
Pass: Batch: 2.654146ms GPU, 0.83s total GPU, 0.83s total wall, 314x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.830814ms GPU, 5.855134ms CPU, 1.96s total GPU, 1.97s total wall, 336x 
Pass: Batch: 5.828648ms GPU, 1.96s total GPU, 1.96s total wall, 336x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.025930ms GPU, 10.050460ms CPU, 3.25s total GPU, 3.26s total wall, 324x 
Pass: Batch: 10.023708ms GPU, 3.25s total GPU, 3.25s total wall, 324x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 17.452468ms GPU, 17.477302ms CPU, 7.05s total GPU, 7.07s total wall, 404x 
Pass: Batch: 17.450267ms GPU, 7.05s total GPU, 7.05s total wall, 404x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.235346ms GPU, 11.259937ms CPU, 5.21s total GPU, 5.23s total wall, 464x 
Pass: Batch: 11.233099ms GPU, 5.21s total GPU, 5.21s total wall, 464x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.232867ms GPU, 11.257418ms CPU, 4.43s total GPU, 4.44s total wall, 394x 
Pass: Batch: 11.230618ms GPU, 4.42s total GPU, 4.42s total wall, 394x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.200292ms GPU, 12.224696ms CPU, 3.76s total GPU, 3.77s total wall, 308x 
Pass: Batch: 12.198101ms GPU, 3.76s total GPU, 3.76s total wall, 308x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.565601ms GPU, 16.590149ms CPU, 5.00s total GPU, 5.02s total wall, 302x 
Pass: Batch: 16.563427ms GPU, 5.00s total GPU, 5.00s total wall, 302x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.001148ms GPU, 11.025584ms CPU, 3.92s total GPU, 3.93s total wall, 356x 
Pass: Batch: 10.998879ms GPU, 3.92s total GPU, 3.92s total wall, 356x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.248269ms GPU, 13.272755ms CPU, 4.19s total GPU, 4.20s total wall, 316x 
Pass: Batch: 13.246049ms GPU, 4.19s total GPU, 4.19s total wall, 316x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.040861ms GPU, 14.065245ms CPU, 5.70s total GPU, 5.72s total wall, 406x 
Pass: Batch: 14.038587ms GPU, 5.70s total GPU, 5.70s total wall, 406x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 19.514326ms GPU, 19.538987ms CPU, 6.24s total GPU, 6.26s total wall, 320x 
Pass: Batch: 19.512060ms GPU, 6.24s total GPU, 6.24s total wall, 320x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 15.124133ms GPU, 15.148610ms CPU, 4.60s total GPU, 4.61s total wall, 304x 
Pass: Batch: 15.121900ms GPU, 4.60s total GPU, 4.60s total wall, 304x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 18.659059ms GPU, 18.683790ms CPU, 5.82s total GPU, 5.84s total wall, 312x 
Pass: Batch: 18.656624ms GPU, 5.82s total GPU, 5.82s total wall, 312x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.656559ms GPU, 8.680988ms CPU, 2.63s total GPU, 2.65s total wall, 304x 
Pass: Batch: 8.654272ms GPU, 2.63s total GPU, 2.63s total wall, 304x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.385371ms GPU, 5.409699ms CPU, 1.78s total GPU, 1.79s total wall, 330x 
Pass: Batch: 5.383162ms GPU, 1.78s total GPU, 1.78s total wall, 330x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.608044ms GPU, 5.632353ms CPU, 1.69s total GPU, 1.71s total wall, 302x 
Pass: Batch: 5.605773ms GPU, 1.69s total GPU, 1.69s total wall, 302x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.653390ms GPU, 5.677643ms CPU, 2.33s total GPU, 2.35s total wall, 412x 
Pass: Batch: 5.651200ms GPU, 2.33s total GPU, 2.33s total wall, 412x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.918998ms GPU, 5.943320ms CPU, 1.81s total GPU, 1.82s total wall, 306x 
Pass: Batch: 5.916766ms GPU, 1.81s total GPU, 1.81s total wall, 306x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 18.067713ms GPU, 18.092329ms CPU, 5.46s total GPU, 5.47s total wall, 302x 
Pass: Batch: 18.065452ms GPU, 5.46s total GPU, 5.46s total wall, 302x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 19.582771ms GPU, 19.607415ms CPU, 5.87s total GPU, 5.89s total wall, 300x 
Pass: Batch: 19.580631ms GPU, 5.87s total GPU, 5.87s total wall, 300x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 76.751417ms GPU, 76.777320ms CPU, 15.04s total GPU, 15.05s total wall, 196x 
Pass: Batch: 76.748999ms GPU, 15.04s total GPU, 15.04s total wall, 196x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 43.035920ms GPU, 43.060944ms CPU, 14.89s total GPU, 14.91s total wall, 346x 
Pass: Batch: 43.033751ms GPU, 14.89s total GPU, 14.89s total wall, 346x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 8.442412ms GPU, 8.466988ms CPU, 2.55s total GPU, 2.56s total wall, 302x 
Pass: Batch: 8.440496ms GPU, 2.55s total GPU, 2.55s total wall, 302x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984467ms GPU, 9.008905ms CPU, 3.38s total GPU, 3.40s total wall, 376x 
Pass: Batch: 8.983239ms GPU, 3.38s total GPU, 3.38s total wall, 376x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984551ms GPU, 9.009144ms CPU, 3.65s total GPU, 3.67s total wall, 406x 
Pass: Batch: 8.983267ms GPU, 3.65s total GPU, 3.65s total wall, 406x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 14.405072ms GPU, 14.429747ms CPU, 4.32s total GPU, 4.34s total wall, 300x 
Pass: Batch: 14.403956ms GPU, 4.32s total GPU, 4.32s total wall, 300x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 4.591567ms GPU, 4.616026ms CPU, 1.35s total GPU, 1.36s total wall, 294x 
Pass: Batch: 4.590028ms GPU, 1.35s total GPU, 1.35s total wall, 294x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.858130ms GPU, 4.882621ms CPU, 1.49s total GPU, 1.50s total wall, 306x 
Pass: Batch: 4.856685ms GPU, 1.49s total GPU, 1.49s total wall, 306x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.127629ms GPU, 5.152059ms CPU, 1.54s total GPU, 1.55s total wall, 300x 
Pass: Batch: 5.126062ms GPU, 1.54s total GPU, 1.54s total wall, 300x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.143232ms GPU, 6.167720ms CPU, 1.84s total GPU, 1.86s total wall, 300x 
Pass: Batch: 6.141675ms GPU, 1.84s total GPU, 1.84s total wall, 300x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 5.282291ms GPU, 5.306708ms CPU, 1.70s total GPU, 1.72s total wall, 322x 
Pass: Batch: 5.280924ms GPU, 1.70s total GPU, 1.70s total wall, 322x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.283644ms GPU, 5.308210ms CPU, 1.68s total GPU, 1.69s total wall, 318x 
Pass: Batch: 5.282259ms GPU, 1.68s total GPU, 1.68s total wall, 318x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 9.093505ms GPU, 9.118065ms CPU, 3.22s total GPU, 3.24s total wall, 354x 
Pass: Batch: 9.092420ms GPU, 3.22s total GPU, 3.22s total wall, 354x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 6.952899ms GPU, 6.978000ms CPU, 2.35s total GPU, 2.37s total wall, 338x 
Pass: Batch: 6.951566ms GPU, 2.35s total GPU, 2.35s total wall, 338x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 5.225940ms GPU, 5.250490ms CPU, 1.57s total GPU, 1.58s total wall, 300x 
Pass: Batch: 5.224325ms GPU, 1.57s total GPU, 1.57s total wall, 300x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 4.757599ms GPU, 4.782021ms CPU, 1.44s total GPU, 1.45s total wall, 302x 
Pass: Batch: 4.756188ms GPU, 1.44s total GPU, 1.44s total wall, 302x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 7.460360ms GPU, 7.484896ms CPU, 1.91s total GPU, 1.92s total wall, 256x 
Pass: Batch: 7.458652ms GPU, 1.91s total GPU, 1.91s total wall, 256x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 7.986397ms GPU, 8.010914ms CPU, 2.95s total GPU, 2.97s total wall, 370x 
Pass: Batch: 7.985014ms GPU, 2.95s total GPU, 2.95s total wall, 370x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.340460ms GPU, 10.365146ms CPU, 4.92s total GPU, 4.94s total wall, 476x 
Pass: Batch: 10.339042ms GPU, 4.92s total GPU, 4.92s total wall, 476x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 11.637771ms GPU, 11.662472ms CPU, 5.66s total GPU, 5.68s total wall, 486x 
Pass: Batch: 11.636024ms GPU, 5.66s total GPU, 5.66s total wall, 486x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 12.441972ms GPU, 12.466754ms CPU, 4.38s total GPU, 4.40s total wall, 352x 
Pass: Batch: 12.440137ms GPU, 4.38s total GPU, 4.38s total wall, 352x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 22.946748ms GPU, 22.971650ms CPU, 8.40s total GPU, 8.42s total wall, 366x 
Pass: Batch: 22.945462ms GPU, 8.40s total GPU, 8.40s total wall, 366x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 23.222057ms GPU, 23.246955ms CPU, 10.36s total GPU, 10.38s total wall, 446x 
Pass: Batch: 23.220426ms GPU, 10.36s total GPU, 10.36s total wall, 446x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.421632ms GPU, 4.446280ms CPU, 0.04s total GPU, 0.04s total wall, 10x 
Pass: Batch: 4.419957ms GPU, 0.52s total GPU, 0.52s total wall, 118x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.704785ms GPU, 4.729101ms CPU, 1.68s total GPU, 1.70s total wall, 358x 
Pass: Batch: 4.703421ms GPU, 1.68s total GPU, 1.68s total wall, 358x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 4.272012ms GPU, 4.296517ms CPU, 0.94s total GPU, 0.95s total wall, 220x 
Pass: Batch: 4.270746ms GPU, 0.94s total GPU, 0.94s total wall, 220x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.450339ms GPU, 3.474968ms CPU, 1.09s total GPU, 1.10s total wall, 316x 
Pass: Batch: 3.448514ms GPU, 1.09s total GPU, 1.09s total wall, 316x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 6.145563ms GPU, 6.170166ms CPU, 1.84s total GPU, 1.86s total wall, 300x 
Pass: Batch: 6.143689ms GPU, 1.84s total GPU, 1.84s total wall, 300x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 7.483235ms GPU, 7.507932ms CPU, 2.29s total GPU, 2.30s total wall, 306x 
Pass: Batch: 7.481990ms GPU, 2.29s total GPU, 2.29s total wall, 306x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 6.171757ms GPU, 6.196250ms CPU, 0.58s total GPU, 0.58s total wall, 94x 
Pass: Batch: 6.170069ms GPU, 0.58s total GPU, 0.58s total wall, 94x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 7.508115ms GPU, 7.532774ms CPU, 2.40s total GPU, 2.42s total wall, 320x 
Pass: Batch: 7.506291ms GPU, 2.40s total GPU, 2.40s total wall, 320x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 9.572046ms GPU, 9.596798ms CPU, 2.91s total GPU, 2.92s total wall, 304x 
Pass: Batch: 9.570153ms GPU, 2.91s total GPU, 2.91s total wall, 304x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 9.029303ms GPU, 9.054014ms CPU, 7.01s total GPU, 7.04s total wall, 776x 
Pass: Batch: 9.027896ms GPU, 7.01s total GPU, 7.01s total wall, 776x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.752395ms GPU, 10.777316ms CPU, 3.87s total GPU, 3.89s total wall, 360x 
Pass: Batch: 10.750956ms GPU, 3.87s total GPU, 3.87s total wall, 360x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.116076ms GPU, 6.140663ms CPU, 1.83s total GPU, 1.85s total wall, 300x 
Pass: Batch: 6.114512ms GPU, 1.83s total GPU, 1.83s total wall, 300x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.330327ms GPU, 10.355050ms CPU, 4.09s total GPU, 4.11s total wall, 396x 
Pass: Batch: 10.328796ms GPU, 4.09s total GPU, 4.09s total wall, 396x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 17.756865ms GPU, 17.781870ms CPU, 7.71s total GPU, 7.73s total wall, 434x 
Pass: Batch: 17.755662ms GPU, 7.71s total GPU, 7.71s total wall, 434x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 17.204743ms GPU, 17.229608ms CPU, 6.88s total GPU, 6.90s total wall, 400x 
Pass: Batch: 17.203530ms GPU, 6.88s total GPU, 6.88s total wall, 400x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 11.525677ms GPU, 11.550521ms CPU, 3.96s total GPU, 3.98s total wall, 344x 
Pass: Batch: 11.523625ms GPU, 3.96s total GPU, 3.96s total wall, 344x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 12.484138ms GPU, 12.508955ms CPU, 3.97s total GPU, 3.98s total wall, 318x 
Pass: Batch: 12.482647ms GPU, 3.97s total GPU, 3.97s total wall, 318x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 16.856891ms GPU, 16.881955ms CPU, 9.44s total GPU, 9.47s total wall, 560x 
Pass: Batch: 16.855257ms GPU, 9.44s total GPU, 9.44s total wall, 560x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 20.241309ms GPU, 20.266363ms CPU, 7.37s total GPU, 7.38s total wall, 364x 
Pass: Batch: 20.239815ms GPU, 7.37s total GPU, 7.37s total wall, 364x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 13.536548ms GPU, 13.561363ms CPU, 8.88s total GPU, 8.91s total wall, 656x 
Pass: Batch: 13.534755ms GPU, 8.88s total GPU, 8.88s total wall, 656x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 14.328829ms GPU, 14.353801ms CPU, 4.50s total GPU, 4.51s total wall, 314x 
Pass: Batch: 14.327022ms GPU, 4.50s total GPU, 4.50s total wall, 314x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 19.801778ms GPU, 19.826919ms CPU, 6.49s total GPU, 6.51s total wall, 328x 
Pass: Batch: 19.800130ms GPU, 6.49s total GPU, 6.49s total wall, 328x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 15.410176ms GPU, 15.435448ms CPU, 0.15s total GPU, 0.15s total wall, 10x 
Pass: Batch: 15.408760ms GPU, 0.52s total GPU, 0.52s total wall, 34x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 45.181171ms GPU, 45.207017ms CPU, 13.74s total GPU, 13.75s total wall, 304x 
Pass: Batch: 45.179972ms GPU, 13.73s total GPU, 13.73s total wall, 304x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 76.780009ms GPU, 76.806555ms CPU, 15.05s total GPU, 15.06s total wall, 196x 
Pass: Batch: 76.779128ms GPU, 15.05s total GPU, 15.05s total wall, 196x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.364646ms GPU, 17.389647ms CPU, 5.24s total GPU, 5.26s total wall, 302x 
Pass: Batch: 17.363158ms GPU, 5.24s total GPU, 5.24s total wall, 302x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.602319ms GPU, 17.627270ms CPU, 8.24s total GPU, 8.26s total wall, 468x 
Pass: Batch: 17.600974ms GPU, 8.24s total GPU, 8.24s total wall, 468x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 26.805594ms GPU, 26.830891ms CPU, 8.74s total GPU, 8.75s total wall, 326x 
Pass: Batch: 26.804225ms GPU, 8.74s total GPU, 8.74s total wall, 326x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 27.339980ms GPU, 27.365360ms CPU, 10.83s total GPU, 10.85s total wall, 396x 
Pass: Batch: 27.338521ms GPU, 10.83s total GPU, 10.83s total wall, 396x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 36.785733ms GPU, 36.811270ms CPU, 11.48s total GPU, 11.49s total wall, 312x 
Pass: Batch: 36.786995ms GPU, 11.48s total GPU, 11.48s total wall, 312x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 41.979331ms GPU, 42.005136ms CPU, 14.78s total GPU, 14.79s total wall, 352x 
Pass: Batch: 41.978527ms GPU, 14.78s total GPU, 14.78s total wall, 352x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 123.343486ms GPU, 123.370749ms CPU, 15.05s total GPU, 15.05s total wall, 122x 
Pass: Batch: 123.342078ms GPU, 15.05s total GPU, 15.05s total wall, 122x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 84.636120ms GPU, 84.662774ms CPU, 15.07s total GPU, 15.07s total wall, 178x 
Pass: Batch: 84.645587ms GPU, 15.07s total GPU, 15.07s total wall, 178x
```

# Benchmark Results

## bench_add

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 528482304 |    346x |   2.636 ms | 0.10% |   2.612 ms | 0.02% | 202.334G |    346x |   2.609 ms | rel 4.54e-15 |
|  CCCL_fp64emu_unp_mid | 528482304 |    332x |   1.904 ms | 0.06% |   1.880 ms | 0.03% | 281.132G |    332x |   1.877 ms | rel 4.54e-15 |
|     CCCL_fp64emu_high | 528482304 |     10x |   3.979 ms | 0.03% |   3.954 ms | 0.00% | 133.669G |    132x |   3.952 ms |        0 ULP |
|      CCCL_fp64emu_mid | 528482304 |   1324x |   2.386 ms | 0.05% |   2.362 ms | 0.02% | 223.739G |   1324x |   2.359 ms | rel 4.11e-15 |
|             BFP64_58b | 528482304 |    300x | 145.580 us | 0.76% | 121.583 us | 0.38% |   4.347T |  12534x | 119.092 us |       finite |
|  uFP64_Exact_DualPipe | 396361728 |    392x | 822.745 us | 0.10% | 798.681 us | 0.05% | 496.270G |    655x | 802.472 us |       finite |
|          Mesa_float64 | 528482304 |    400x |   4.146 ms | 0.39% |   4.122 ms | 0.39% | 128.219G |    400x |   4.112 ms |        0 ULP |
|             SoftFloat | 528482304 |    340x |   3.426 ms | 0.10% |   3.401 ms | 0.10% | 155.370G |    340x |   3.399 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |   1018x |   1.597 ms | 0.57% |   1.573 ms | 0.59% | 335.924G |   1018x |   1.581 ms |        0 ULP |
|           uFP64_Exact | 528482304 |    494x |   1.584 ms | 0.46% |   1.560 ms | 0.46% | 338.715G |    494x |   1.569 ms |        0 ULP |
|        uFP64_DualPipe | 528482304 |    634x | 931.901 us | 0.45% | 907.834 us | 0.44% | 582.135G |    634x | 901.585 us |       finite |
|             uFP64_61b | 528482304 |    286x |   1.229 ms | 0.16% |   1.205 ms | 0.04% | 438.705G |    435x |   1.202 ms | rel 4.54e-15 |
|              TF72_72b | 528482304 |    320x |   1.439 ms | 0.88% |   1.415 ms | 0.89% | 373.566G |    370x |   1.436 ms | rel 4.54e-15 |
|      CCCL_fp32mp2_mid | 528482304 |    324x | 383.854 us | 1.33% | 359.892 us | 1.41% |   1.468T |   1451x | 357.072 us | rel 8.22e-15 |
|              DF64_48b | 528482304 |    882x | 685.977 us | 1.85% | 662.295 us | 1.91% | 797.956G |    882x | 662.716 us | rel 2.57e-14 |
|           Native_FP64 | 528482304 |    354x |   2.205 ms | 0.88% |   2.181 ms | 0.89% | 242.353G |    354x |   2.165 ms |        0 ULP |

## bench_mul

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 528482304 |     10x |   1.404 ms | 0.18% |   1.379 ms | 0.00% | 383.145G |    380x |   1.375 ms | rel 1.33e-15 |
|  CCCL_fp64emu_unp_mid | 528482304 |     10x | 706.916 us | 0.08% | 683.008 us | 0.00% | 773.757G |    765x | 679.923 us | rel 1.78e-15 |
|     CCCL_fp64emu_high | 528482304 |    432x |   3.147 ms | 0.04% |   3.122 ms | 0.02% | 169.261G |    432x |   3.120 ms |        0 ULP |
|      CCCL_fp64emu_mid | 528482304 |    386x |   1.270 ms | 0.16% |   1.246 ms | 0.14% | 424.238G |    421x |   1.245 ms | rel 3.09e-14 |
|        BFP64_DualPipe | 792723456 |    374x | 626.737 us | 0.27% | 602.731 us | 0.11% |   1.315T |    868x | 595.214 us |       finite |
|             BFP64_58b | 528482304 |    360x | 501.087 us | 0.38% | 477.079 us | 0.11% |   1.108T |   1091x | 481.917 us |       finite |
|  uFP64_Exact_DualPipe | 396361728 |    344x | 717.035 us | 0.29% | 692.989 us | 0.27% | 571.960G |    754x | 693.602 us |       finite |
|          Mesa_float64 | 528482304 |    396x |   3.484 ms | 0.37% |   3.460 ms | 0.37% | 152.749G |    396x |   3.452 ms |        0 ULP |
|             SoftFloat | 528482304 |    614x |   2.927 ms | 0.33% |   2.903 ms | 0.33% | 182.039G |    614x |   2.912 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    210x |   1.384 ms | 0.12% |   1.359 ms | 0.05% | 388.798G |    386x |   1.357 ms |        0 ULP |
|           uFP64_Exact | 528482304 |    642x |   1.369 ms | 0.64% |   1.344 ms | 0.64% | 393.076G |    642x |   1.346 ms |        0 ULP |
|        uFP64_DualPipe | 528482304 |    300x | 591.826 us | 0.16% | 567.897 us | 0.11% | 930.596G |    919x | 561.312 us |       finite |
|             uFP64_61b | 528482304 |     10x | 697.052 us | 0.12% | 672.768 us | 0.00% | 785.534G |    777x | 670.166 us | rel 2.22e-15 |
|         TF64_DualPipe | 346816512 |    388x | 462.982 us | 0.60% | 439.270 us | 0.62% | 789.530G |   1181x | 446.880 us |       finite |
|         TF64_Anchored | 528482304 |    328x | 850.717 us | 0.53% | 827.014 us | 0.53% | 639.024G |    634x | 826.497 us | rel 1.33e-15 |
|              TF72_72b | 528482304 |    322x |   1.670 ms | 1.20% |   1.646 ms | 1.21% | 321.097G |    322x |   1.647 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 528482304 |    458x | 283.259 us | 1.56% | 259.624 us | 1.66% |   2.036T |   2023x | 261.785 us | rel 1.18e-13 |
|              DF64_48b | 528482304 |    398x | 283.960 us | 1.22% | 260.039 us | 1.09% |   2.032T |   2007x | 256.601 us | rel 1.16e-13 |
|           Native_FP64 | 528482304 |    456x |   2.198 ms | 0.45% |   2.174 ms | 0.45% | 243.105G |    456x |   2.165 ms |        0 ULP |

## bench_fma

### [0] NVIDIA A40

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high_fma |  528482304 |    892x |   5.151 ms | 0.06% |   5.126 ms | 0.06% | 103.090G |    892x |   5.124 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  528482304 |    328x |   5.151 ms | 0.04% |   5.126 ms | 0.04% | 103.091G |    328x |   5.124 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_mad |  528482304 |     10x |   2.642 ms | 0.03% |   2.617 ms | 0.00% | 201.916G |    200x |   2.615 ms | rel 8.68e-16 |
|     CCCL_fp64emu_high_fma |  528482304 |    300x |   7.299 ms | 0.03% |   7.274 ms | 0.01% |  72.651G |    300x |   7.272 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad |  528482304 |    392x |   4.680 ms | 0.02% |   4.656 ms | 0.01% | 113.515G |    392x |   4.653 ms | rel 6.51e-16 |
|     TriPipe_TC_BFP_Native | 1321205760 |    336x | 847.610 us | 0.15% | 823.116 us | 0.06% |   1.605T |    635x | 820.705 us |       finite |
|           Ozaki2_DualPipe | 1085865984 |    314x | 152.967 us | 0.61% | 129.285 us | 0.35% |   8.399T |   3953x | 127.003 us |       finite |
|             Ozaki2_CRT_S8 | 2113929216 |    332x | 259.522 us | 0.93% | 235.431 us | 0.25% |   8.979T |   2196x | 232.913 us |       finite |
|            TC_FP64_MMA_S8 |  528482304 |    306x | 256.645 us | 0.96% | 232.716 us | 0.25% |   2.271T |   2205x | 230.211 us |       finite |
|            BFP64_DualPipe | 1189085184 |    302x | 978.118 us | 0.33% | 951.811 us | 0.06% |   1.249T |    550x | 948.857 us |       finite |
|        BFP64_SplitAcc_58b |  528482304 |     10x | 495.198 us | 0.14% | 471.040 us | 0.00% |   1.122T |   1107x | 468.359 us |       finite |
|      uFP64_Exact_DualPipe |  528482304 |    476x |   1.329 ms | 0.24% |   1.305 ms | 0.24% | 404.935G |    476x |   1.316 ms |       finite |
|                 SoftFloat |  528482304 |    372x |   5.498 ms | 0.33% |   5.473 ms | 0.33% |  96.555G |    372x |   5.464 ms |        0 ULP |
|        uFP64_Exact_Native |  528482304 |    586x |   2.613 ms | 0.05% |   2.589 ms | 0.03% | 204.138G |    586x |   2.586 ms |        0 ULP |
|               uFP64_Exact |  528482304 |    310x |   2.596 ms | 0.07% |   2.572 ms | 0.05% | 205.501G |    310x |   2.569 ms |        0 ULP |
|            uFP64_DualPipe |  660602880 |    362x |   1.449 ms | 0.09% |   1.425 ms | 0.05% | 463.669G |    368x |   1.422 ms |       finite |
|                 uFP64_61b |  528482304 |    322x |   1.890 ms | 0.06% |   1.866 ms | 0.03% | 283.268G |    322x |   1.863 ms | rel 1.08e-15 |
|          TF72_Kouya26_72b |  528482304 |    310x |   2.439 ms | 1.07% |   2.415 ms | 1.08% | 218.867G |    310x |   2.437 ms | rel 8.68e-16 |
|          CCCL_fp32mp2_low |  528482304 |    500x | 483.431 us | 0.87% | 459.321 us | 0.87% |   1.151T |   1142x | 460.813 us | rel 4.06e-13 |
|          CCCL_fp32mp2_mid |  528482304 |    284x | 527.786 us | 0.25% | 503.833 us | 0.22% |   1.049T |   1036x | 508.719 us | rel 6.01e-14 |
|             DF64_Lazy_48b |  528482304 |    450x | 363.972 us | 1.00% | 340.419 us | 0.98% |   1.552T |   1534x | 343.965 us | rel 1.15e-04 |
|              DF64_Opt_48b |  528482304 |    330x | 570.030 us | 0.35% | 546.028 us | 0.32% | 967.867G |    957x | 547.886 us | rel 8.89e-14 |
|          DF64_Kouya26_48b |  528482304 |    348x | 615.871 us | 1.49% | 591.975 us | 1.51% | 892.744G |    880x | 593.905 us | rel 6.59e-14 |
|               Native_FP64 |  528482304 |    134x |   2.213 ms | 0.50% |   2.189 ms | 0.50% | 241.411G |    240x |   2.167 ms |        0 ULP |

## bench_div_sqrt

### [0] NVIDIA A40

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div | CCCL_fp64emu_unp_mid | 132120576 |    588x |   1.580 ms | 0.49% |   1.556 ms | 0.49% |  84.902G |    588x |   1.568 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 132120576 |    502x |   1.482 ms | 0.59% |   1.457 ms | 0.59% |  90.653G |    502x |   1.449 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 132120576 |    398x |   2.892 ms | 0.52% |   2.868 ms | 0.53% |  46.067G |    398x |   2.872 ms | rel 1.76e-16 |
|   div |    CCCL_fp64emu_high | 132120576 |    378x |   1.725 ms | 0.34% |   1.700 ms | 0.34% |  77.698G |    378x |   1.711 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 132120576 |    428x |   1.687 ms | 0.65% |   1.662 ms | 0.66% |  79.478G |    428x |   1.652 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 132120576 |    410x |   3.376 ms | 0.44% |   3.351 ms | 0.45% |  39.423G |    410x |   3.352 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe |  78446592 |     26x | 482.832 us | 0.16% | 458.673 us | 0.06% | 171.029G |   1139x | 474.137 us |       finite |
|  sqrt |         Mesa_float64 | 132120576 |    316x |   2.511 ms | 0.14% |   2.487 ms | 0.13% |  53.130G |    316x |   2.484 ms |        0 ULP |
|   div |            SoftFloat | 132120576 |    348x |   1.673 ms | 0.21% |   1.649 ms | 0.20% |  80.133G |    348x |   1.647 ms |        0 ULP |
|  sqrt |            SoftFloat | 132120576 |    308x |   1.317 ms | 0.07% |   1.293 ms | 0.06% | 102.191G |    405x |   1.291 ms |        0 ULP |
|   div |   uFP64_Exact_Native | 132120576 |    324x | 914.198 us | 0.30% | 890.289 us | 0.29% | 148.402G |    588x | 893.081 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 132120576 |     10x | 643.700 us | 0.14% | 618.496 us | 0.00% | 213.616G |    843x | 622.972 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 132120576 |    340x | 500.375 us | 0.48% | 476.642 us | 0.48% | 277.190G |   1095x | 469.841 us |        0 ULP |
|   div |          uFP64_Exact | 132120576 |    412x | 909.885 us | 0.59% | 885.765 us | 0.59% | 149.160G |    594x | 891.964 us |        0 ULP |
|  sqrt |          uFP64_Exact | 132120576 |     10x | 647.896 us | 0.10% | 623.616 us | 0.00% | 211.862G |    838x | 622.706 us |        0 ULP |
| rsqrt |          uFP64_Exact | 132120576 |    516x | 500.641 us | 0.48% | 476.872 us | 0.39% | 277.056G |   1098x | 468.882 us |        0 ULP |
|   div |       uFP64_DualPipe |  74317824 |    304x | 382.897 us | 0.65% | 358.969 us | 0.21% | 207.031G |   1451x | 363.282 us |       finite |
|   div |      uFP64_Cubic_60b | 132120576 |    670x | 720.461 us | 0.57% | 696.448 us | 0.59% | 189.706G |    755x | 689.662 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 132120576 |    288x | 465.142 us | 0.47% | 441.081 us | 0.16% | 299.538G |   1181x | 440.434 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 132120576 |    456x | 473.290 us | 0.37% | 449.280 us | 0.13% | 294.072G |   1155x | 442.937 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 132120576 |    304x | 165.621 us | 0.51% | 142.272 us | 0.28% | 928.648G |   3594x | 147.983 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 132120576 |    432x | 377.451 us | 1.70% | 353.918 us | 1.75% | 373.309G |   1485x | 346.193 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 132120576 |    402x | 355.743 us | 0.22% | 332.074 us | 0.14% | 397.865G |   1567x | 329.440 us | rel 3.70e-15 |
|   div |         DF64_Opt_48b | 132120576 |    264x | 168.776 us | 0.37% | 145.354 us | 0.28% | 908.959G |   3381x | 151.174 us | rel 1.19e-13 |
|   div |          Native_FP64 | 132120576 |    378x |   4.085 ms | 0.86% |   4.061 ms | 0.86% |  32.536G |    378x |   4.046 ms |        0 ULP |
|  sqrt |          Native_FP64 | 132120576 |    308x |   4.084 ms | 0.04% |   4.060 ms | 0.01% |  32.540G |    308x |   4.058 ms |        0 ULP |
| rsqrt |          Native_FP64 | 132120576 |    206x |   2.643 ms | 0.06% |   2.619 ms | 0.01% |  50.438G |    206x |   2.617 ms |        0 ULP |

## bench_math

### [0] NVIDIA A40

|      Op       | Domain |       Method       |   Ops    | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|----------|---------|------------|--------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |         uFP64_Fast | 66060288 |    300x |   2.200 ms |  0.13% |   2.176 ms | 0.12% |  30.356G |    300x |   2.173 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 66060288 |    370x |   2.193 ms |  0.05% |   2.169 ms | 0.02% |  30.461G |    370x |   2.172 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 66060288 |    314x |   2.284 ms |  0.26% |   2.260 ms | 0.25% |  29.235G |    314x |   2.263 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 66060288 |    722x |   2.291 ms |  0.68% |   2.267 ms | 0.68% |  29.143G |    722x |   2.281 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 66060288 |    494x |   2.076 ms |  0.37% |   2.051 ms | 0.37% |  32.201G |    494x |   2.045 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 66060288 |    528x |   2.092 ms |  0.05% |   2.068 ms | 0.03% |  31.941G |    528x |   2.066 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 66060288 |    316x |   2.278 ms |  0.04% |   2.253 ms | 0.03% |  29.317G |    316x |   2.251 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 66060288 |    302x |   2.134 ms |  0.06% |   2.110 ms | 0.03% |  31.307G |    302x |   2.126 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 66060288 |    310x |   1.767 ms |  0.18% |   1.743 ms | 0.17% |  37.897G |    310x |   1.757 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 66060288 |    378x |   1.760 ms |  0.34% |   1.736 ms | 0.34% |  38.059G |    378x |   1.740 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 66060288 |    488x |   2.822 ms |  0.47% |   2.798 ms | 0.47% |  23.607G |    488x |   2.804 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 66060288 |    318x |   2.640 ms |  0.31% |   2.616 ms | 0.31% |  25.257G |    318x |   2.622 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 66060288 |    454x |   5.925 ms |  0.43% |   5.901 ms | 0.43% |  11.195G |    454x |   5.904 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 66060288 |    464x |   6.084 ms |  0.43% |   6.059 ms | 0.43% |  10.902G |    464x |   6.064 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 66060288 |    752x |   6.283 ms |  0.47% |   6.259 ms | 0.47% |  10.555G |    752x |   6.259 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 66060288 |    302x |   4.233 ms |  0.03% |   4.209 ms | 0.02% |  15.694G |    302x |   4.207 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 66060288 |    346x |   3.566 ms |  0.03% |   3.542 ms | 0.02% |  18.651G |    346x |   3.539 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 66060288 |    362x |   5.259 ms |  0.02% |   5.235 ms | 0.01% |  12.620G |    362x |   5.232 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 66060288 |    340x |   5.312 ms |  0.03% |   5.287 ms | 0.01% |  12.495G |    340x |   5.285 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 66060288 |    606x |   6.249 ms |  0.40% |   6.225 ms | 0.40% |  10.613G |    606x |   6.230 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 66060288 |    498x | 845.886 us |  0.45% | 821.791 us | 0.42% |  80.386G |    638x | 826.748 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 66060288 |    468x |   1.551 ms |  0.58% |   1.527 ms | 0.58% |  43.259G |    468x |   1.537 ms | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 66060288 |    444x |   1.726 ms |  0.39% |   1.702 ms | 0.38% |  38.823G |    444x |   1.700 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 66060288 |    540x |   1.373 ms |  0.44% |   1.349 ms | 0.44% |  48.962G |    540x |   1.358 ms | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 66060288 |    564x |   1.565 ms |  0.39% |   1.541 ms | 0.39% |  42.857G |    564x |   1.543 ms | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 66060288 |    468x |   1.469 ms |  0.43% |   1.445 ms | 0.40% |  45.726G |    468x |   1.445 ms | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 66060288 |    444x |   1.699 ms |  0.32% |   1.675 ms | 0.32% |  39.442G |    444x |   1.676 ms | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 66060288 |    500x |   1.790 ms |  0.08% |   1.766 ms | 0.05% |  37.410G |    500x |   1.771 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 66060288 |    430x |   2.025 ms |  0.36% |   2.000 ms | 0.36% |  33.022G |    430x |   2.000 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 66060288 |     22x |   2.273 ms |  0.05% |   2.249 ms | 0.01% |  29.376G |    233x |   2.246 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 66060288 |    358x |   2.598 ms |  0.06% |   2.573 ms | 0.02% |  25.670G |    358x |   2.571 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 66060288 |    290x |   1.346 ms |  0.10% |   1.321 ms | 0.04% |  49.989G |    397x |   1.333 ms | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 66060288 |    580x |   1.334 ms |  0.59% |   1.309 ms | 0.57% |  50.448G |    580x |   1.312 ms | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 66060288 |    608x |   2.367 ms |  0.59% |   2.343 ms | 0.59% |  28.191G |    608x |   2.351 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 66060288 |    664x |   3.884 ms |  0.48% |   3.859 ms | 0.48% |  17.116G |    664x |   3.864 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 66060288 |    664x |   4.362 ms |  0.65% |   4.338 ms | 0.65% |  15.228G |    664x |   4.339 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 66060288 |    624x |   3.936 ms |  0.42% |   3.911 ms | 0.42% |  16.889G |    624x |   3.912 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 66060288 |     10x |   2.425 ms |  0.06% |   2.400 ms | 0.00% |  27.522G |    218x |   2.399 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 66060288 |    686x |   2.567 ms |  0.63% |   2.543 ms | 0.64% |  25.975G |    686x |   2.553 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 66060288 |    516x |   4.227 ms |  0.61% |   4.202 ms | 0.61% |  15.720G |    516x |   4.206 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 66060288 |    442x |  15.540 ms |  0.43% |  15.516 ms | 0.43% |   4.258G |    442x |  15.512 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 66060288 |    724x |  18.104 ms |  0.44% |  18.079 ms | 0.44% |   3.654G |    724x |  18.080 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 66060288 |    306x |   4.390 ms |  0.41% |   4.366 ms | 0.41% |  15.131G |    306x |   4.363 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 66060288 |    466x |   4.690 ms |  0.73% |   4.666 ms | 0.74% |  14.158G |    466x |   4.672 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 66060288 |    314x |  12.782 ms |  0.25% |  12.757 ms | 0.25% |   5.178G |    314x |  12.746 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 66060288 |    510x |   7.779 ms |  0.02% |   7.755 ms | 0.01% |   8.519G |    510x |   7.752 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 66060288 |    634x |   3.356 ms |  0.47% |   3.331 ms | 0.48% |  19.830G |    634x |   3.338 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 66060288 |    474x |   3.818 ms |  0.53% |   3.794 ms | 0.54% |  17.413G |    474x |   3.803 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 66060288 |    790x |   4.358 ms |  0.78% |   4.334 ms | 0.78% |  15.242G |    790x |   4.343 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 66060288 |    366x |   4.750 ms |  0.22% |   4.726 ms | 0.22% |  13.979G |    366x |   4.726 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 66060288 |    308x |   5.967 ms |  0.04% |   5.943 ms | 0.04% |  11.116G |    308x |   5.955 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 66060288 |    600x |   5.994 ms |  0.46% |   5.970 ms | 0.46% |  11.066G |    600x |   5.970 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 66060288 |    380x |  38.472 ms |  0.10% |  38.446 ms | 0.10% |   1.718G |    380x |  38.441 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 66060288 |    502x |  23.040 ms |  0.52% |  23.015 ms | 0.52% |   2.870G |    502x |  23.038 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 66060288 |    448x |   2.401 ms |  1.01% |   2.377 ms | 1.02% |  27.788G |    448x |   2.367 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 66060288 |    340x |   2.386 ms |  0.91% |   2.362 ms | 0.91% |  27.968G |    340x |   2.370 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 66060288 |    380x |   2.458 ms |  0.82% |   2.433 ms | 0.83% |  27.148G |    380x |   2.438 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 66060288 |    306x |   4.141 ms |  0.42% |   4.117 ms | 0.42% |  16.047G |    306x |   4.106 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 66060288 |    352x |   2.265 ms |  0.06% |   2.241 ms | 0.02% |  29.484G |    352x |   2.238 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 66060288 |    302x |   2.275 ms |  0.07% |   2.251 ms | 0.03% |  29.353G |    302x |   2.248 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 66060288 |    304x |   2.455 ms |  0.05% |   2.431 ms | 0.03% |  27.178G |    304x |   2.428 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 66060288 |    302x |   3.959 ms |  0.05% |   3.935 ms | 0.04% |  16.789G |    302x |   3.932 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 66060288 |    494x |   5.132 ms |  0.04% |   5.107 ms | 0.04% |  12.934G |    494x |   5.103 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 66060288 |    336x |   5.060 ms |  0.04% |   5.036 ms | 0.03% |  13.119G |    336x |   5.032 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 66060288 |    376x |   5.800 ms |  0.02% |   5.776 ms | 0.02% |  11.436G |    376x |   5.773 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 66060288 |    320x |   5.406 ms |  0.04% |   5.382 ms | 0.03% |  12.275G |    320x |   5.378 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 66060288 |   2910x |   5.135 ms |  0.40% |   5.110 ms | 0.40% |  12.927G |   2910x |   5.124 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 66060288 |    548x |   5.131 ms |  0.41% |   5.107 ms | 0.41% |  12.936G |    548x |   5.121 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 66060288 |    460x |   5.451 ms |  0.44% |   5.426 ms | 0.44% |  12.174G |    460x |   5.444 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 66060288 |    364x |   4.443 ms |  0.43% |   4.419 ms | 0.43% |  14.950G |    364x |   4.408 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 66060288 |    316x |   5.083 ms |  0.07% |   5.059 ms | 0.07% |  13.058G |    316x |   5.057 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 66060288 |    312x |   5.190 ms |  0.02% |   5.166 ms | 0.01% |  12.788G |    312x |   5.163 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 66060288 |    306x |   7.744 ms |  0.01% |   7.720 ms | 0.01% |   8.557G |    306x |   7.718 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 66060288 |    306x |   6.957 ms |  0.02% |   6.933 ms | 0.01% |   9.528G |    306x |   6.930 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 66060288 |    526x | 939.582 us |  0.13% | 915.357 us | 0.05% |  72.169G |    571x | 914.848 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 66060288 |    500x |   1.662 ms |  0.41% |   1.637 ms | 0.40% |  40.347G |    500x |   1.635 ms | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 66060288 |    350x |   1.821 ms |  0.29% |   1.797 ms | 0.29% |  36.769G |    350x |   1.792 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 66060288 |    504x |   1.349 ms |  0.37% |   1.324 ms | 0.38% |  49.878G |    504x |   1.330 ms | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 66060288 |    520x |   1.835 ms |  0.39% |   1.811 ms | 0.39% |  36.478G |    520x |   1.804 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 66060288 |    438x |   1.912 ms |  0.08% |   1.888 ms | 0.02% |  34.998G |    438x |   1.885 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 66060288 |    308x |   2.335 ms |  0.05% |   2.311 ms | 0.02% |  28.587G |    308x |   2.308 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 66060288 |     10x |   2.239 ms |  0.04% |   2.215 ms | 0.00% |  29.825G |    237x |   2.212 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 66060288 |    304x |   2.653 ms |  0.04% |   2.629 ms | 0.02% |  25.131G |    304x |   2.626 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 66060288 |    322x |   3.272 ms |  0.04% |   3.248 ms | 0.02% |  20.340G |    322x |   3.245 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 66060288 |     10x |   3.600 ms |  0.04% |   3.575 ms | 0.00% |  18.480G |    147x |   3.572 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 66060288 |    494x |   3.843 ms |  0.25% |   3.819 ms | 0.25% |  17.300G |    494x |   3.815 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 66060288 |    310x |   3.757 ms |  0.10% |   3.732 ms | 0.09% |  17.699G |    310x |   3.730 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 66060288 |    362x |   2.589 ms |  0.28% |   2.565 ms | 0.28% |  25.757G |    362x |   2.562 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 66060288 |    366x |   5.972 ms |  0.03% |   5.948 ms | 0.01% |  11.106G |    366x |   5.944 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 66060288 |    308x |   6.496 ms |  0.02% |   6.472 ms | 0.01% |  10.208G |    308x |   6.468 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 66060288 |    308x |   3.865 ms |  0.03% |   3.840 ms | 0.02% |  17.201G |    308x |   3.838 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 66060288 |    310x |  11.452 ms |  0.01% |  11.427 ms | 0.01% |   5.781G |    310x |  11.425 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 66060288 |    304x |  13.706 ms |  0.02% |  13.682 ms | 0.02% |   4.828G |    304x |  13.680 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 66060288 |    352x |   9.439 ms |  0.10% |   9.414 ms | 0.10% |   7.017G |    352x |   9.411 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 66060288 |    301x |  49.961 ms |  0.11% |  49.936 ms | 0.11% |   1.323G |    301x |  49.932 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 66060288 |    301x |  49.817 ms |  0.10% |  49.792 ms | 0.10% |   1.327G |    301x |  49.786 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 66060288 |    592x |  22.407 ms |  0.17% |  22.382 ms | 0.17% |   2.951G |    592x |  22.374 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 66060288 |    332x |   9.253 ms |  0.01% |   9.229 ms | 0.01% |   7.158G |    332x |   9.244 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 66060288 |    320x |  24.874 ms | 62.20% |  23.983 ms | 0.02% |   2.754G |    320x |  23.980 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 66060288 |    454x |  33.066 ms |  0.09% |  33.041 ms | 0.09% |   1.999G |    454x |  33.036 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 66060288 |    574x |  11.944 ms |  0.01% |  11.919 ms | 0.01% |   5.542G |    574x |  11.916 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 66060288 |    364x |  12.281 ms |  0.01% |  12.256 ms | 0.01% |   5.390G |    364x |  12.254 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 66060288 |    376x |  15.039 ms |  0.04% |  15.014 ms | 0.04% |   4.400G |    376x |  15.010 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 66060288 |    330x |  15.239 ms |  0.03% |  15.214 ms | 0.03% |   4.342G |    330x |  15.211 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 66060288 |    462x |  16.871 ms |  0.03% |  16.846 ms | 0.03% |   3.921G |    462x |  16.843 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 66060288 |    348x |  17.136 ms |  0.03% |  17.111 ms | 0.03% |   3.861G |    348x |  17.107 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 66060288 |    192x |  78.264 ms |  0.25% |  78.238 ms | 0.25% | 844.352M |    192x |  78.194 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 66060288 |    363x |  41.315 ms |  0.41% |  41.289 ms | 0.41% |   1.600G |    363x |  41.294 ms | rel 4.70e-15 |              - |
|           log | Narrow | uFP64_Exact_Native | 66060288 |    518x |   4.026 ms |  1.04% |   4.002 ms | 1.05% |  16.509G |    518x |   4.012 ms | rel 1.54e-16 |  0.0008% (528) |
|          log2 | Narrow | uFP64_Exact_Native | 66060288 |    492x |   4.209 ms |  0.87% |   4.185 ms | 0.88% |  15.786G |    492x |   4.194 ms | rel 4.11e-16 |  0.0008% (518) |
|         log10 | Narrow | uFP64_Exact_Native | 66060288 |    470x |   4.304 ms |  0.60% |   4.279 ms | 0.60% |  15.437G |    470x |   4.287 ms | rel 3.50e-16 |  0.0007% (474) |
|         log1p | Narrow | uFP64_Exact_Native | 66060288 |    584x |   4.975 ms |  0.69% |   4.951 ms | 0.70% |  13.343G |    584x |   4.965 ms | rel 2.87e-16 |  0.0008% (507) |
|           exp | Narrow | uFP64_Exact_Native | 66060288 |    398x |   2.837 ms |  0.95% |   2.813 ms | 0.96% |  23.483G |    398x |   2.822 ms | rel 2.70e-16 |   0.0001% (74) |
|          exp2 | Narrow | uFP64_Exact_Native | 66060288 |    342x |   3.007 ms |  0.48% |   2.983 ms | 0.48% |  22.149G |    342x |   2.991 ms | rel 3.17e-16 |   0.0001% (62) |
|         exp10 | Narrow | uFP64_Exact_Native | 66060288 |    320x |   2.963 ms |  0.27% |   2.939 ms | 0.27% |  22.480G |    320x |   2.948 ms | rel 2.72e-16 |   0.0001% (36) |
|         expm1 | Narrow | uFP64_Exact_Native | 66060288 |    330x |   3.242 ms |  0.28% |   3.218 ms | 0.28% |  20.528G |    330x |   3.224 ms | rel 3.48e-16 |  0.0004% (264) |
|           sin | Narrow | uFP64_Exact_Native | 66060288 |    430x |   3.163 ms |  0.50% |   3.139 ms | 0.50% |  21.048G |    430x |   3.145 ms | rel 2.38e-16 |   0.0001% (87) |
|           cos | Narrow | uFP64_Exact_Native | 66060288 |    524x |   2.827 ms |  0.69% |   2.803 ms | 0.70% |  23.570G |    524x |   2.813 ms | rel 2.58e-16 |   0.0001% (72) |
|           tan | Narrow | uFP64_Exact_Native | 66060288 |    430x |   3.793 ms |  0.48% |   3.769 ms | 0.48% |  17.529G |    430x |   3.775 ms | rel 2.04e-16 |  0.0002% (133) |
|        sincos | Narrow | uFP64_Exact_Native | 66060288 |    340x |   4.205 ms |  0.52% |   4.180 ms | 0.52% |  15.803G |    340x |   4.183 ms | rel 1.67e-16 |  0.0002% (159) |
|         sinpi | Narrow | uFP64_Exact_Native | 66060288 |    522x |   2.930 ms |  0.81% |   2.906 ms | 0.82% |  22.733G |    522x |   2.912 ms | rel 2.49e-16 |  0.0002% (114) |
|         cospi | Narrow | uFP64_Exact_Native | 66060288 |    486x |   3.422 ms |  0.46% |   3.398 ms | 0.47% |  19.440G |    486x |   3.404 ms | rel 7.60e-13 |  0.0002% (124) |
|      sincospi | Narrow | uFP64_Exact_Native | 66060288 |    482x |   4.518 ms |  0.57% |   4.493 ms | 0.58% |  14.702G |    482x |   4.495 ms | rel 2.65e-16 |  0.0011% (748) |
|          atan | Narrow | uFP64_Exact_Native | 66060288 |    440x |   3.645 ms |  0.59% |   3.620 ms | 0.59% |  18.247G |    440x |   3.623 ms | rel 2.47e-16 |  0.0004% (259) |
|         atan2 | Narrow | uFP64_Exact_Native | 66060288 |    468x |   3.969 ms |  0.97% |   3.945 ms | 0.97% |  16.746G |    468x |   3.951 ms | rel 3.14e-16 |  0.0004% (239) |
|          asin | Narrow | uFP64_Exact_Native | 66060288 |    362x |   7.775 ms |  0.48% |   7.751 ms | 0.48% |   8.523G |    362x |   7.761 ms | rel 4.11e-16 |    0.0000% (6) |
|          acos | Narrow | uFP64_Exact_Native | 66060288 |    436x |   7.056 ms |  0.42% |   7.032 ms | 0.42% |   9.395G |    436x |   7.037 ms | rel 2.18e-16 |   0.0000% (19) |
|           pow | Narrow | uFP64_Exact_Native | 66060288 |    846x |  10.537 ms |  1.03% |  10.512 ms | 1.03% |   6.284G |    846x |  10.517 ms | rel 2.99e-16 | 0.0062% (4100) |
|          powi | Narrow | uFP64_Exact_Native | 66060288 |    484x |   2.108 ms |  0.78% |   2.084 ms | 0.79% |  31.705G |    484x |   2.088 ms | rel 3.70e-16 |   0.0000% (33) |
|          cbrt | Narrow | uFP64_Exact_Native | 66060288 |    348x |   2.037 ms |  0.41% |   2.013 ms | 0.40% |  32.821G |    348x |   2.018 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 66060288 |    554x |   2.333 ms |  0.42% |   2.309 ms | 0.42% |  28.613G |    554x |   2.318 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 66060288 |    462x |   1.964 ms |  0.42% |   1.939 ms | 0.40% |  34.063G |    462x |   1.946 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 66060288 |    370x |   2.171 ms |  0.48% |   2.147 ms | 0.49% |  30.775G |    370x |   2.150 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 66060288 |    490x |   2.170 ms |  0.10% |   2.146 ms | 0.10% |  30.782G |    490x |   2.151 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 66060288 |    368x |   2.513 ms |  0.33% |   2.488 ms | 0.33% |  26.546G |    368x |   2.491 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 66060288 |    628x |   2.435 ms |  0.57% |   2.411 ms | 0.58% |  27.403G |    628x |   2.420 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 66060288 |    440x |   2.798 ms |  0.42% |   2.774 ms | 0.41% |  23.815G |    440x |   2.775 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 66060288 |    412x |   2.538 ms |  0.36% |   2.514 ms | 0.36% |  26.277G |    412x |   2.507 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 66060288 |    432x |   2.854 ms |  0.04% |   2.830 ms | 0.02% |  23.346G |    432x |   2.833 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 66060288 |    712x |   2.060 ms |  0.72% |   2.035 ms | 0.73% |  32.459G |    712x |   2.048 ms | rel 4.19e-16 |  0.0002% (109) |
|          cosh | Narrow | uFP64_Exact_Native | 66060288 |    336x |   3.656 ms |  0.34% |   3.632 ms | 0.33% |  18.190G |    336x |   3.644 ms | rel 3.91e-16 |   0.0001% (57) |
|          tanh | Narrow | uFP64_Exact_Native | 66060288 |    522x |   4.272 ms |  0.45% |   4.248 ms | 0.45% |  15.551G |    522x |   4.256 ms | rel 2.49e-16 |  0.0002% (126) |
|         asinh | Narrow | uFP64_Exact_Native | 66060288 |    556x |   6.446 ms |  0.48% |   6.421 ms | 0.48% |  10.288G |    556x |   6.425 ms | rel 2.44e-16 |  0.0002% (122) |
|         acosh | Narrow | uFP64_Exact_Native | 66060288 |    364x |   7.397 ms |  0.09% |   7.372 ms | 0.09% |   8.960G |    364x |   7.379 ms | rel 3.55e-16 |  0.0002% (132) |
|         atanh | Narrow | uFP64_Exact_Native | 66060288 |    558x |   7.127 ms |  0.53% |   7.103 ms | 0.53% |   9.301G |    558x |   7.100 ms | rel 3.98e-16 |  0.0008% (521) |
|           erf | Narrow | uFP64_Exact_Native | 66060288 |    664x |   4.586 ms |  0.80% |   4.562 ms | 0.80% |  14.481G |    664x |   4.576 ms | rel 2.25e-16 |  0.0002% (129) |
|          erfc | Narrow | uFP64_Exact_Native | 66060288 |    574x |   4.981 ms |  0.88% |   4.957 ms | 0.88% |  13.328G |    574x |   4.968 ms | rel 2.34e-16 |  0.0015% (988) |
|         erfcx | Narrow | uFP64_Exact_Native | 66060288 |    614x |   4.028 ms |  0.35% |   4.004 ms | 0.35% |  16.500G |    614x |   4.009 ms | rel 3.57e-16 |   0.0000% (24) |
|        erfinv | Narrow | uFP64_Exact_Native | 66060288 |    312x |   4.921 ms |  0.48% |   4.897 ms | 0.48% |  13.490G |    312x |   4.907 ms | rel 4.54e-16 |    0.0000% (3) |
|       erfcinv | Narrow | uFP64_Exact_Native | 66060288 |    408x |   5.889 ms |  0.39% |   5.865 ms | 0.39% |  11.264G |    408x |   5.850 ms | rel 5.58e-16 |    0.0000% (2) |
|       normcdf | Narrow | uFP64_Exact_Native | 66060288 |    518x |   5.161 ms |  0.88% |   5.137 ms | 0.88% |  12.861G |    518x |   5.153 ms | rel 3.25e-16 |  0.0002% (122) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 66060288 |    438x |   6.504 ms |  0.51% |   6.479 ms | 0.51% |  10.195G |    438x |   6.471 ms | rel 1.09e-13 |    0.0000% (6) |
|        lgamma | Narrow | uFP64_Exact_Native | 66060288 |    452x |  12.660 ms |  0.37% |  12.635 ms | 0.37% |   5.228G |    452x |  12.635 ms | rel 3.87e-16 |   0.0001% (77) |
|        tgamma | Narrow | uFP64_Exact_Native | 66060288 |    542x |   6.724 ms |  0.63% |   6.700 ms | 0.63% |   9.860G |    542x |   6.710 ms | rel 3.40e-16 |   0.0001% (50) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 66060288 |    322x |   3.473 ms |  0.28% |   3.448 ms | 0.28% |  19.157G |    322x |   3.448 ms | rel 2.08e-16 |    0.0000% (3) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 66060288 |    602x |   3.932 ms |  0.42% |   3.907 ms | 0.42% |  16.907G |    602x |   3.910 ms | rel 4.30e-16 |    0.0000% (5) |
|            j0 | Narrow | uFP64_Exact_Native | 66060288 |    430x |   4.510 ms |  0.62% |   4.485 ms | 0.63% |  14.728G |    430x |   4.491 ms | rel 5.91e-16 |   0.0000% (18) |
|            j1 | Narrow | uFP64_Exact_Native | 66060288 |    658x |   4.949 ms |  0.71% |   4.924 ms | 0.71% |  13.415G |    658x |   4.929 ms | rel 2.29e-16 |   0.0001% (46) |
|            y0 | Narrow | uFP64_Exact_Native | 66060288 |    534x |   6.369 ms |  0.66% |   6.344 ms | 0.66% |  10.412G |    534x |   6.353 ms | rel 4.94e-16 |   0.0001% (82) |
|            y1 | Narrow | uFP64_Exact_Native | 66060288 |    594x |   6.562 ms |  0.26% |   6.537 ms | 0.26% |  10.105G |    594x |   6.533 ms | rel 5.40e-16 |  0.0002% (140) |
|            jn | Narrow | uFP64_Exact_Native | 66060288 |    358x |  38.619 ms |  0.01% |  38.594 ms | 0.01% |   1.712G |    358x |  38.591 ms | rel 4.24e-16 |    0.0000% (9) |
|            yn | Narrow | uFP64_Exact_Native | 66060288 |    488x |  23.615 ms |  0.37% |  23.590 ms | 0.37% |   2.800G |    488x |  23.602 ms | rel 7.72e-16 |   0.0001% (37) |
|           log |   Wide | uFP64_Exact_Native | 66060288 |    420x |   5.215 ms |  0.51% |   5.191 ms | 0.51% |  12.726G |    420x |   5.180 ms |        0 ULP |  0.0008% (525) |
|          log2 |   Wide | uFP64_Exact_Native | 66060288 |    492x |   5.377 ms |  0.31% |   5.353 ms | 0.31% |  12.342G |    492x |   5.361 ms | rel 2.50e-14 |  0.0006% (422) |
|         log10 |   Wide | uFP64_Exact_Native | 66060288 |    462x |   5.581 ms |  0.34% |   5.557 ms | 0.34% |  11.888G |    462x |   5.567 ms | rel 2.68e-14 |  0.0010% (669) |
|         log1p |   Wide | uFP64_Exact_Native | 66060288 |    390x |   8.959 ms |  0.13% |   8.935 ms | 0.13% |   7.394G |    390x |   8.934 ms |        0 ULP |  0.0006% (387) |
|           exp |   Wide | uFP64_Exact_Native | 66060288 |    302x |   3.090 ms |  0.16% |   3.066 ms | 0.15% |  21.549G |    302x |   3.063 ms | rel 1.98e-16 |   0.0000% (24) |
|          exp2 |   Wide | uFP64_Exact_Native | 66060288 |    398x |   3.260 ms |  0.45% |   3.235 ms | 0.45% |  20.419G |    398x |   3.242 ms | rel 2.03e-16 |   0.0001% (56) |
|         exp10 |   Wide | uFP64_Exact_Native | 66060288 |    624x |   3.161 ms |  0.48% |   3.137 ms | 0.49% |  21.059G |    624x |   3.141 ms | rel 3.90e-16 |   0.0000% (16) |
|         expm1 |   Wide | uFP64_Exact_Native | 66060288 |    396x |   3.919 ms |  0.38% |   3.895 ms | 0.38% |  16.962G |    396x |   3.888 ms | rel 1.98e-16 |  0.0003% (189) |
|           sin |   Wide | uFP64_Exact_Native | 66060288 |    386x |   3.647 ms |  0.39% |   3.622 ms | 0.39% |  18.237G |    386x |   3.619 ms | rel 1.32e-15 | 0.0021% (1395) |
|           cos |   Wide | uFP64_Exact_Native | 66060288 |    414x |   3.537 ms |  0.41% |   3.513 ms | 0.42% |  18.805G |    414x |   3.509 ms | rel 2.84e-16 | 0.0021% (1379) |
|           tan |   Wide | uFP64_Exact_Native | 66060288 |    586x |   4.562 ms |  0.57% |   4.537 ms | 0.58% |  14.560G |    586x |   4.544 ms | rel 2.93e-16 | 0.0035% (2294) |
|        sincos |   Wide | uFP64_Exact_Native | 66060288 |    492x |   5.088 ms |  0.47% |   5.063 ms | 0.47% |  13.047G |    492x |   5.061 ms | rel 3.56e-16 | 0.0042% (2774) |
|         sinpi |   Wide | uFP64_Exact_Native | 66060288 |    450x |   3.478 ms |  0.28% |   3.454 ms | 0.28% |  19.126G |    450x |   3.451 ms | rel 6.21e-16 |  0.0002% (104) |
|         cospi |   Wide | uFP64_Exact_Native | 66060288 |    350x |   3.475 ms |  0.22% |   3.451 ms | 0.22% |  19.144G |    350x |   3.448 ms | rel 4.34e-16 |  0.0002% (117) |
|      sincospi |   Wide | uFP64_Exact_Native | 66060288 |    534x |   4.897 ms |  0.52% |   4.873 ms | 0.52% |  13.556G |    534x |   4.873 ms | rel 1.82e-15 |  0.0012% (808) |
|          atan |   Wide | uFP64_Exact_Native | 66060288 |    384x |   4.235 ms |  0.26% |   4.210 ms | 0.26% |  15.690G |    384x |   4.209 ms | rel 8.48e-16 |  0.0002% (158) |
|         atan2 |   Wide | uFP64_Exact_Native | 66060288 |    404x |   4.518 ms |  0.30% |   4.493 ms | 0.30% |  14.703G |    404x |   4.490 ms | rel 6.53e-16 |  0.0003% (223) |
|          asin |   Wide | uFP64_Exact_Native | 66060288 |    354x |   8.060 ms |  0.13% |   8.035 ms | 0.13% |   8.221G |    354x |   8.033 ms | rel 2.03e-15 |   0.0000% (15) |
|          acos |   Wide | uFP64_Exact_Native | 66060288 |    378x |   8.746 ms |  0.06% |   8.721 ms | 0.06% |   7.575G |    378x |   8.719 ms | rel 2.86e-16 |   0.0000% (16) |
|           pow |   Wide | uFP64_Exact_Native | 66060288 |    680x |  13.337 ms |  0.51% |  13.312 ms | 0.51% |   4.962G |    680x |  13.308 ms | rel 3.90e-16 | 0.0063% (4161) |
|          powi |   Wide | uFP64_Exact_Native | 66060288 |    386x |   2.325 ms |  0.48% |   2.300 ms | 0.48% |  28.716G |    386x |   2.300 ms | rel 6.62e-13 |   0.0001% (48) |
|          cbrt |   Wide | uFP64_Exact_Native | 66060288 |    718x |   2.118 ms |  0.59% |   2.093 ms | 0.60% |  31.557G |    718x |   2.098 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 66060288 |    430x |   2.416 ms |  0.32% |   2.392 ms | 0.32% |  27.615G |    430x |   2.400 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 66060288 |    476x |   2.127 ms |  0.38% |   2.103 ms | 0.38% |  31.419G |    476x |   2.095 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 66060288 |    488x |   2.439 ms |  0.05% |   2.415 ms | 0.03% |  27.356G |    488x |   2.413 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 66060288 |    330x |   2.474 ms |  0.07% |   2.450 ms | 0.06% |  26.963G |    330x |   2.448 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 66060288 |    386x |   2.820 ms |  0.05% |   2.796 ms | 0.04% |  23.627G |    386x |   2.794 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 66060288 |    302x |   2.746 ms |  0.06% |   2.722 ms | 0.05% |  24.270G |    302x |   2.719 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 66060288 |    454x |   3.113 ms |  0.04% |   3.089 ms | 0.03% |  21.389G |    454x |   3.086 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 66060288 |    302x |   3.506 ms |  0.04% |   3.482 ms | 0.02% |  18.972G |    302x |   3.479 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 66060288 |    492x |   3.829 ms |  0.03% |   3.805 ms | 0.01% |  17.362G |    492x |   3.802 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 66060288 |    378x |   5.486 ms |  0.14% |   5.461 ms | 0.14% |  12.096G |    378x |   5.459 ms | rel 4.23e-16 |   0.0001% (87) |
|          cosh |   Wide | uFP64_Exact_Native | 66060288 |    308x |   4.030 ms |  0.06% |   4.006 ms | 0.06% |  16.491G |    308x |   4.004 ms | rel 2.10e-16 |   0.0001% (47) |
|          tanh |   Wide | uFP64_Exact_Native | 66060288 |    418x |   5.180 ms |  0.29% |   5.155 ms | 0.29% |  12.814G |    418x |   5.154 ms | rel 6.44e-16 |   0.0001% (88) |
|         asinh |   Wide | uFP64_Exact_Native | 66060288 |    380x |   7.225 ms |  0.30% |   7.201 ms | 0.30% |   9.174G |    380x |   7.210 ms | rel 3.42e-15 |   0.0001% (56) |
|         acosh |   Wide | uFP64_Exact_Native | 66060288 |    442x |   8.004 ms |  0.38% |   7.979 ms | 0.38% |   8.279G |    442x |   7.983 ms | rel 3.73e-16 |  0.0002% (103) |
|         atanh |   Wide | uFP64_Exact_Native | 66060288 |    666x |   6.504 ms |  0.61% |   6.479 ms | 0.61% |  10.196G |    666x |   6.483 ms | rel 3.15e-15 |  0.0007% (473) |
|           erf |   Wide | uFP64_Exact_Native | 66060288 |    456x |   9.314 ms |  0.64% |   9.289 ms | 0.65% |   7.111G |    456x |   9.292 ms | rel 6.02e-16 |  0.0006% (380) |
|          erfc |   Wide | uFP64_Exact_Native | 66060288 |    496x |  10.145 ms |  0.40% |  10.120 ms | 0.40% |   6.527G |    496x |  10.117 ms | rel 3.59e-16 | 0.0016% (1061) |
|         erfcx |   Wide | uFP64_Exact_Native | 66060288 |    434x |  15.030 ms |  0.15% |  15.005 ms | 0.15% |   4.403G |    434x |  15.002 ms | rel 3.49e-16 |   0.0001% (88) |
|        erfinv |   Wide | uFP64_Exact_Native | 66060288 |    384x |  10.254 ms |  0.12% |  10.230 ms | 0.12% |   6.458G |    384x |  10.228 ms | rel 7.62e-15 |    0.0000% (7) |
|       erfcinv |   Wide | uFP64_Exact_Native | 66060288 |    306x |   9.426 ms |  0.02% |   9.401 ms | 0.01% |   7.027G |    306x |   9.425 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 66060288 |    518x |  11.771 ms |  0.19% |  11.746 ms | 0.19% |   5.624G |    518x |  11.745 ms | rel 2.20e-16 |  0.0005% (334) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 66060288 |    456x |  11.606 ms |  0.27% |  11.581 ms | 0.27% |   5.704G |    456x |  11.580 ms | rel 1.39e-15 |    0.0000% (8) |
|        lgamma |   Wide | uFP64_Exact_Native | 66060288 |    497x |  30.164 ms |  0.28% |  30.139 ms | 0.28% |   2.192G |    497x |  30.132 ms | rel 4.29e-16 |  0.0002% (103) |
|        tgamma |   Wide | uFP64_Exact_Native | 66060288 |    409x |  36.720 ms |  0.28% |  36.694 ms | 0.28% |   1.800G |    409x |  36.684 ms | rel 3.42e-16 |  0.0002% (148) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 66060288 |    412x |  12.695 ms |  0.06% |  12.670 ms | 0.06% |   5.214G |    412x |  12.668 ms | rel 3.59e-16 |    0.0000% (8) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 66060288 |    308x |  12.959 ms |  0.01% |  12.934 ms | 0.01% |   5.107G |    308x |  12.932 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 66060288 |    508x |  16.044 ms |  0.13% |  16.019 ms | 0.13% |   4.124G |    508x |  16.015 ms | rel 1.15e-14 |  0.0005% (333) |
|            j1 |   Wide | uFP64_Exact_Native | 66060288 |    778x |  16.757 ms |  0.43% |  16.732 ms | 0.43% |   3.948G |    778x |  16.732 ms | rel 9.83e-13 |  0.0011% (736) |
|            y0 |   Wide | uFP64_Exact_Native | 66060288 |    691x |  21.693 ms |  0.48% |  21.668 ms | 0.48% |   3.049G |    691x |  21.668 ms | rel 2.01e-13 | 0.0022% (1425) |
|            y1 |   Wide | uFP64_Exact_Native | 66060288 |    650x |  18.382 ms |  0.28% |  18.357 ms | 0.28% |   3.599G |    650x |  18.352 ms | rel 1.41e-14 |  0.0006% (374) |
|            jn |   Wide | uFP64_Exact_Native | 66060288 |    140x | 107.342 ms |  0.13% | 107.315 ms | 0.13% | 615.575M |    140x | 107.262 ms | rel 4.62e-13 |  0.0006% (394) |
|            yn |   Wide | uFP64_Exact_Native | 66060288 |    268x |  56.145 ms |  0.16% |  56.119 ms | 0.16% |   1.177G |    268x |  56.093 ms | rel 6.55e-16 |  0.0003% (182) |
|           log | Narrow |        uFP64_Exact | 66060288 |    502x |   3.987 ms |  0.76% |   3.962 ms | 0.76% |  16.673G |    502x |   3.973 ms | rel 1.54e-16 |  0.0008% (528) |
|          log2 | Narrow |        uFP64_Exact | 66060288 |    456x |   4.181 ms |  0.91% |   4.157 ms | 0.92% |  15.892G |    456x |   4.163 ms | rel 4.11e-16 |  0.0008% (518) |
|         log10 | Narrow |        uFP64_Exact | 66060288 |    486x |   4.282 ms |  0.57% |   4.257 ms | 0.57% |  15.517G |    486x |   4.266 ms | rel 3.50e-16 |  0.0007% (474) |
|         log1p | Narrow |        uFP64_Exact | 66060288 |    502x |   4.950 ms |  0.66% |   4.925 ms | 0.66% |  13.412G |    502x |   4.941 ms | rel 2.87e-16 |  0.0008% (507) |
|           exp | Narrow |        uFP64_Exact | 66060288 |    486x |   2.886 ms |  0.43% |   2.861 ms | 0.43% |  23.086G |    486x |   2.874 ms | rel 2.70e-16 |   0.0001% (74) |
|          exp2 | Narrow |        uFP64_Exact | 66060288 |    464x |   2.996 ms |  0.23% |   2.971 ms | 0.23% |  22.233G |    464x |   2.985 ms | rel 3.17e-16 |   0.0001% (62) |
|         exp10 | Narrow |        uFP64_Exact | 66060288 |    636x |   2.964 ms |  0.43% |   2.939 ms | 0.44% |  22.474G |    636x |   2.948 ms | rel 2.72e-16 |   0.0001% (36) |
|         expm1 | Narrow |        uFP64_Exact | 66060288 |    714x |   3.221 ms |  0.54% |   3.197 ms | 0.55% |  20.666G |    714x |   3.201 ms | rel 3.48e-16 |  0.0004% (264) |
|           sin | Narrow |        uFP64_Exact | 66060288 |    598x |   3.156 ms |  0.44% |   3.131 ms | 0.44% |  21.098G |    598x |   3.136 ms | rel 2.38e-16 |   0.0001% (87) |
|           cos | Narrow |        uFP64_Exact | 66060288 |    416x |   2.823 ms |  0.67% |   2.798 ms | 0.67% |  23.606G |    416x |   2.810 ms | rel 2.58e-16 |   0.0001% (72) |
|           tan | Narrow |        uFP64_Exact | 66060288 |    490x |   3.786 ms |  0.53% |   3.761 ms | 0.53% |  17.564G |    490x |   3.769 ms | rel 2.04e-16 |  0.0002% (133) |
|        sincos | Narrow |        uFP64_Exact | 66060288 |    662x |   4.186 ms |  0.46% |   4.162 ms | 0.46% |  15.874G |    662x |   4.178 ms | rel 1.67e-16 |  0.0002% (159) |
|         sinpi | Narrow |        uFP64_Exact | 66060288 |    568x |   2.945 ms |  0.84% |   2.920 ms | 0.85% |  22.625G |    568x |   2.927 ms | rel 2.49e-16 |  0.0002% (114) |
|         cospi | Narrow |        uFP64_Exact | 66060288 |    526x |   3.446 ms |  0.45% |   3.422 ms | 0.45% |  19.306G |    526x |   3.432 ms | rel 7.60e-13 |  0.0002% (124) |
|      sincospi | Narrow |        uFP64_Exact | 66060288 |    570x |   4.528 ms |  0.69% |   4.503 ms | 0.70% |  14.670G |    570x |   4.510 ms | rel 2.65e-16 |  0.0011% (748) |
|          atan | Narrow |        uFP64_Exact | 66060288 |    510x |   3.687 ms |  0.75% |   3.662 ms | 0.76% |  18.038G |    510x |   3.664 ms | rel 2.47e-16 |  0.0004% (259) |
|         atan2 | Narrow |        uFP64_Exact | 66060288 |    474x |   3.961 ms |  1.10% |   3.936 ms | 1.11% |  16.783G |    474x |   3.941 ms | rel 3.14e-16 |  0.0004% (239) |
|          asin | Narrow |        uFP64_Exact | 66060288 |    648x |   7.679 ms |  0.42% |   7.655 ms | 0.42% |   8.630G |    648x |   7.665 ms | rel 4.11e-16 |    0.0000% (6) |
|          acos | Narrow |        uFP64_Exact | 66060288 |    554x |   7.066 ms |  0.49% |   7.041 ms | 0.49% |   9.382G |    554x |   7.044 ms | rel 2.18e-16 |   0.0000% (19) |
|           pow | Narrow |        uFP64_Exact | 66060288 |    758x |  10.602 ms |  1.05% |  10.577 ms | 1.05% |   6.246G |    758x |  10.589 ms | rel 2.99e-16 | 0.0062% (4100) |
|          powi | Narrow |        uFP64_Exact | 66060288 |    710x |   2.103 ms |  0.69% |   2.078 ms | 0.70% |  31.783G |    710x |   2.082 ms | rel 3.70e-16 |   0.0000% (33) |
|          cbrt | Narrow |        uFP64_Exact | 66060288 |    518x |   2.041 ms |  0.13% |   2.017 ms | 0.12% |  32.759G |    518x |   2.019 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 66060288 |    558x |   2.325 ms |  0.45% |   2.301 ms | 0.44% |  28.708G |    558x |   2.309 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 66060288 |    482x |   1.962 ms |  0.44% |   1.938 ms | 0.43% |  34.089G |    482x |   1.941 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 66060288 |     10x |   2.195 ms |  0.03% |   2.171 ms | 0.00% |  30.430G |    241x |   2.177 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 66060288 |    430x |   2.191 ms |  0.40% |   2.167 ms | 0.39% |  30.485G |    430x |   2.167 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 66060288 |    400x |   2.521 ms |  0.39% |   2.497 ms | 0.38% |  26.461G |    400x |   2.494 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 66060288 |    526x |   2.436 ms |  0.41% |   2.412 ms | 0.41% |  27.391G |    526x |   2.414 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 66060288 |    418x |   2.801 ms |  0.47% |   2.776 ms | 0.48% |  23.795G |    418x |   2.778 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 66060288 |    460x |   2.570 ms |  0.36% |   2.546 ms | 0.36% |  25.946G |    460x |   2.538 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 66060288 |    358x |   2.879 ms |  0.04% |   2.855 ms | 0.02% |  23.142G |    358x |   2.860 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 66060288 |    350x |   2.073 ms |  0.36% |   2.049 ms | 0.36% |  32.243G |    350x |   2.060 ms | rel 4.19e-16 |  0.0002% (109) |
|          cosh | Narrow |        uFP64_Exact | 66060288 |    332x |   3.646 ms |  0.51% |   3.621 ms | 0.51% |  18.242G |    332x |   3.632 ms | rel 3.91e-16 |   0.0001% (57) |
|          tanh | Narrow |        uFP64_Exact | 66060288 |    974x |   4.256 ms |  0.55% |   4.232 ms | 0.55% |  15.610G |    974x |   4.241 ms | rel 2.49e-16 |  0.0002% (126) |
|         asinh | Narrow |        uFP64_Exact | 66060288 |    498x |   6.452 ms |  0.41% |   6.427 ms | 0.41% |  10.279G |    498x |   6.432 ms | rel 2.44e-16 |  0.0002% (122) |
|         acosh | Narrow |        uFP64_Exact | 66060288 |    430x |   7.394 ms |  0.36% |   7.369 ms | 0.36% |   8.964G |    430x |   7.379 ms | rel 3.55e-16 |  0.0002% (132) |
|         atanh | Narrow |        uFP64_Exact | 66060288 |    570x |   7.151 ms |  0.54% |   7.127 ms | 0.54% |   9.269G |    570x |   7.132 ms | rel 3.98e-16 |  0.0008% (521) |
|           erf | Narrow |        uFP64_Exact | 66060288 |    438x |   4.586 ms |  0.70% |   4.561 ms | 0.70% |  14.482G |    438x |   4.569 ms | rel 2.25e-16 |  0.0002% (129) |
|          erfc | Narrow |        uFP64_Exact | 66060288 |    568x |   4.995 ms |  0.85% |   4.970 ms | 0.85% |  13.291G |    568x |   4.979 ms | rel 2.34e-16 |  0.0015% (988) |
|         erfcx | Narrow |        uFP64_Exact | 66060288 |    506x |   3.991 ms |  0.40% |   3.966 ms | 0.40% |  16.657G |    506x |   3.978 ms | rel 3.57e-16 |   0.0000% (24) |
|        erfinv | Narrow |        uFP64_Exact | 66060288 |    444x |   4.945 ms |  0.49% |   4.920 ms | 0.49% |  13.428G |    444x |   4.924 ms | rel 4.54e-16 |    0.0000% (3) |
|       erfcinv | Narrow |        uFP64_Exact | 66060288 |    408x |   5.853 ms |  0.41% |   5.829 ms | 0.41% |  11.333G |    408x |   5.815 ms | rel 5.58e-16 |    0.0000% (2) |
|       normcdf | Narrow |        uFP64_Exact | 66060288 |    490x |   5.188 ms |  0.74% |   5.164 ms | 0.75% |  12.794G |    490x |   5.178 ms | rel 3.25e-16 |  0.0002% (122) |
|    normcdfinv | Narrow |        uFP64_Exact | 66060288 |    364x |   6.464 ms |  0.69% |   6.439 ms | 0.69% |  10.259G |    364x |   6.431 ms | rel 1.09e-13 |    0.0000% (6) |
|        lgamma | Narrow |        uFP64_Exact | 66060288 |    502x |  12.653 ms |  0.32% |  12.628 ms | 0.32% |   5.231G |    502x |  12.628 ms | rel 3.87e-16 |   0.0001% (77) |
|        tgamma | Narrow |        uFP64_Exact | 66060288 |    502x |   6.712 ms |  0.56% |   6.688 ms | 0.56% |   9.878G |    502x |   6.693 ms | rel 3.40e-16 |   0.0001% (50) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 66060288 |    312x |   3.470 ms |  0.36% |   3.445 ms | 0.36% |  19.176G |    312x |   3.450 ms | rel 2.08e-16 |    0.0000% (3) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 66060288 |    452x |   3.936 ms |  0.39% |   3.911 ms | 0.39% |  16.890G |    452x |   3.914 ms | rel 4.30e-16 |    0.0000% (5) |
|            j0 | Narrow |        uFP64_Exact | 66060288 |    818x |   4.514 ms |  0.45% |   4.490 ms | 0.45% |  14.714G |    818x |   4.499 ms | rel 5.91e-16 |   0.0000% (18) |
|            j1 | Narrow |        uFP64_Exact | 66060288 |    378x |   4.969 ms |  0.43% |   4.944 ms | 0.44% |  13.361G |    378x |   4.955 ms | rel 2.29e-16 |   0.0001% (46) |
|            y0 | Narrow |        uFP64_Exact | 66060288 |    430x |   6.366 ms |  0.62% |   6.341 ms | 0.62% |  10.418G |    430x |   6.352 ms | rel 4.94e-16 |   0.0001% (82) |
|            y1 | Narrow |        uFP64_Exact | 66060288 |    362x |   6.562 ms |  0.33% |   6.537 ms | 0.33% |  10.105G |    362x |   6.535 ms | rel 5.40e-16 |  0.0002% (140) |
|            jn | Narrow |        uFP64_Exact | 66060288 |    324x |  38.573 ms |  0.02% |  38.548 ms | 0.02% |   1.714G |    324x |  38.544 ms | rel 4.24e-16 |    0.0000% (9) |
|            yn | Narrow |        uFP64_Exact | 66060288 |    632x |  23.737 ms |  0.41% |  23.711 ms | 0.41% |   2.786G |    632x |  23.727 ms | rel 7.72e-16 |   0.0001% (37) |
|           log |   Wide |        uFP64_Exact | 66060288 |    394x |   5.207 ms |  0.52% |   5.182 ms | 0.52% |  12.748G |    394x |   5.171 ms |        0 ULP |  0.0008% (525) |
|          log2 |   Wide |        uFP64_Exact | 66060288 |    430x |   5.410 ms |  0.30% |   5.385 ms | 0.30% |  12.267G |    430x |   5.383 ms | rel 2.50e-14 |  0.0006% (422) |
|         log10 |   Wide |        uFP64_Exact | 66060288 |    416x |   5.604 ms |  0.33% |   5.580 ms | 0.33% |  11.839G |    416x |   5.577 ms | rel 2.68e-14 |  0.0010% (669) |
|         log1p |   Wide |        uFP64_Exact | 66060288 |    446x |   8.937 ms |  0.13% |   8.912 ms | 0.13% |   7.412G |    446x |   8.910 ms |        0 ULP |  0.0006% (387) |
|           exp |   Wide |        uFP64_Exact | 66060288 |    302x |   3.113 ms |  0.17% |   3.088 ms | 0.17% |  21.391G |    302x |   3.085 ms | rel 1.98e-16 |   0.0000% (24) |
|          exp2 |   Wide |        uFP64_Exact | 66060288 |    548x |   3.284 ms |  0.39% |   3.259 ms | 0.39% |  20.269G |    548x |   3.265 ms | rel 2.03e-16 |   0.0001% (56) |
|         exp10 |   Wide |        uFP64_Exact | 66060288 |    582x |   3.174 ms |  0.35% |   3.150 ms | 0.35% |  20.972G |    582x |   3.151 ms | rel 3.90e-16 |   0.0000% (16) |
|         expm1 |   Wide |        uFP64_Exact | 66060288 |    410x |   3.917 ms |  0.40% |   3.892 ms | 0.40% |  16.972G |    410x |   3.884 ms | rel 1.98e-16 |  0.0003% (189) |
|           sin |   Wide |        uFP64_Exact | 66060288 |    392x |   3.662 ms |  0.36% |   3.638 ms | 0.36% |  18.159G |    392x |   3.636 ms | rel 1.32e-15 | 0.0021% (1395) |
|           cos |   Wide |        uFP64_Exact | 66060288 |    352x |   3.536 ms |  0.40% |   3.512 ms | 0.40% |  18.810G |    352x |   3.508 ms | rel 2.84e-16 | 0.0021% (1379) |
|           tan |   Wide |        uFP64_Exact | 66060288 |    558x |   4.568 ms |  0.54% |   4.543 ms | 0.54% |  14.541G |    558x |   4.552 ms | rel 2.93e-16 | 0.0035% (2294) |
|        sincos |   Wide |        uFP64_Exact | 66060288 |    440x |   5.077 ms |  0.57% |   5.053 ms | 0.58% |  13.075G |    440x |   5.058 ms | rel 3.56e-16 | 0.0042% (2774) |
|         sinpi |   Wide |        uFP64_Exact | 66060288 |    380x |   3.496 ms |  0.30% |   3.471 ms | 0.30% |  19.034G |    380x |   3.468 ms | rel 6.21e-16 |  0.0002% (104) |
|         cospi |   Wide |        uFP64_Exact | 66060288 |    396x |   3.458 ms |  0.20% |   3.433 ms | 0.20% |  19.240G |    396x |   3.431 ms | rel 4.34e-16 |  0.0002% (117) |
|      sincospi |   Wide |        uFP64_Exact | 66060288 |    480x |   4.883 ms |  0.48% |   4.859 ms | 0.48% |  13.597G |    480x |   4.861 ms | rel 1.82e-15 |  0.0012% (808) |
|          atan |   Wide |        uFP64_Exact | 66060288 |    396x |   4.241 ms |  0.42% |   4.216 ms | 0.42% |  15.667G |    396x |   4.208 ms | rel 8.48e-16 |  0.0002% (158) |
|         atan2 |   Wide |        uFP64_Exact | 66060288 |    504x |   4.539 ms |  0.31% |   4.514 ms | 0.31% |  14.635G |    504x |   4.510 ms | rel 6.53e-16 |  0.0003% (223) |
|          asin |   Wide |        uFP64_Exact | 66060288 |    358x |   8.082 ms |  0.08% |   8.058 ms | 0.08% |   8.199G |    358x |   8.056 ms | rel 2.03e-15 |   0.0000% (15) |
|          acos |   Wide |        uFP64_Exact | 66060288 |    364x |   8.756 ms |  0.06% |   8.732 ms | 0.06% |   7.565G |    364x |   8.729 ms | rel 2.86e-16 |   0.0000% (16) |
|           pow |   Wide |        uFP64_Exact | 66060288 |    678x |  13.356 ms |  0.52% |  13.332 ms | 0.52% |   4.955G |    678x |  13.327 ms | rel 3.90e-16 | 0.0063% (4161) |
|          powi |   Wide |        uFP64_Exact | 66060288 |    486x |   2.308 ms |  0.45% |   2.284 ms | 0.45% |  28.923G |    486x |   2.290 ms | rel 6.62e-13 |   0.0001% (48) |
|          cbrt |   Wide |        uFP64_Exact | 66060288 |    614x |   2.105 ms |  0.35% |   2.081 ms | 0.35% |  31.744G |    614x |   2.085 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 66060288 |    526x |   2.408 ms |  0.37% |   2.384 ms | 0.37% |  27.710G |    526x |   2.389 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 66060288 |    472x |   2.136 ms |  0.40% |   2.112 ms | 0.40% |  31.286G |    472x |   2.104 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 66060288 |    306x |   2.447 ms |  0.06% |   2.423 ms | 0.04% |  27.268G |    306x |   2.420 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 66060288 |    310x |   2.467 ms |  0.06% |   2.443 ms | 0.06% |  27.039G |    310x |   2.441 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 66060288 |    322x |   2.813 ms |  0.05% |   2.789 ms | 0.04% |  23.688G |    322x |   2.786 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 66060288 |    306x |   2.753 ms |  0.05% |   2.729 ms | 0.04% |  24.210G |    306x |   2.726 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 66060288 |    330x |   3.126 ms |  0.04% |   3.101 ms | 0.04% |  21.301G |    330x |   3.099 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 66060288 |    412x |   3.480 ms |  0.03% |   3.456 ms | 0.01% |  19.115G |    412x |   3.454 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 66060288 |    312x |   3.797 ms |  0.03% |   3.773 ms | 0.01% |  17.508G |    312x |   3.771 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 66060288 |    400x |   5.474 ms |  0.19% |   5.450 ms | 0.19% |  12.122G |    400x |   5.447 ms | rel 4.23e-16 |   0.0001% (87) |
|          cosh |   Wide |        uFP64_Exact | 66060288 |    348x |   4.027 ms |  0.06% |   4.003 ms | 0.05% |  16.504G |    348x |   4.001 ms | rel 2.10e-16 |   0.0001% (47) |
|          tanh |   Wide |        uFP64_Exact | 66060288 |    402x |   5.158 ms |  0.30% |   5.134 ms | 0.30% |  12.868G |    402x |   5.132 ms | rel 6.44e-16 |   0.0001% (88) |
|         asinh |   Wide |        uFP64_Exact | 66060288 |    324x |   7.228 ms |  0.32% |   7.203 ms | 0.32% |   9.171G |    324x |   7.209 ms | rel 3.42e-15 |   0.0001% (56) |
|         acosh |   Wide |        uFP64_Exact | 66060288 |    462x |   8.009 ms |  0.41% |   7.984 ms | 0.41% |   8.274G |    462x |   7.990 ms | rel 3.73e-16 |  0.0002% (103) |
|         atanh |   Wide |        uFP64_Exact | 66060288 |    640x |   6.510 ms |  0.56% |   6.486 ms | 0.56% |  10.186G |    640x |   6.488 ms | rel 3.15e-15 |  0.0007% (473) |
|           erf |   Wide |        uFP64_Exact | 66060288 |    566x |   9.342 ms |  0.64% |   9.317 ms | 0.64% |   7.090G |    566x |   9.322 ms | rel 6.02e-16 |  0.0006% (380) |
|          erfc |   Wide |        uFP64_Exact | 66060288 |    598x |  10.143 ms |  0.39% |  10.118 ms | 0.39% |   6.529G |    598x |  10.121 ms | rel 3.59e-16 | 0.0016% (1061) |
|         erfcx |   Wide |        uFP64_Exact | 66060288 |    526x |  14.979 ms |  0.19% |  14.954 ms | 0.19% |   4.418G |    526x |  14.953 ms | rel 3.49e-16 |   0.0001% (88) |
|        erfinv |   Wide |        uFP64_Exact | 66060288 |    354x |  10.261 ms |  0.22% |  10.236 ms | 0.22% |   6.454G |    354x |  10.234 ms | rel 7.62e-15 |    0.0000% (7) |
|       erfcinv |   Wide |        uFP64_Exact | 66060288 |    312x |   9.458 ms |  0.01% |   9.433 ms | 0.01% |   7.003G |    312x |   9.431 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 66060288 |    454x |  11.773 ms |  0.18% |  11.748 ms | 0.18% |   5.623G |    454x |  11.745 ms | rel 2.20e-16 |  0.0005% (334) |
|    normcdfinv |   Wide |        uFP64_Exact | 66060288 |    380x |  11.652 ms |  0.29% |  11.627 ms | 0.29% |   5.681G |    380x |  11.623 ms | rel 1.39e-15 |    0.0000% (8) |
|        lgamma |   Wide |        uFP64_Exact | 66060288 |    498x |  30.154 ms |  0.30% |  30.129 ms | 0.30% |   2.193G |    498x |  30.118 ms | rel 4.29e-16 |  0.0002% (103) |
|        tgamma |   Wide |        uFP64_Exact | 66060288 |    409x |  36.655 ms |  0.29% |  36.629 ms | 0.29% |   1.803G |    409x |  36.619 ms | rel 3.42e-16 |  0.0002% (148) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 66060288 |    424x |  12.724 ms |  0.11% |  12.700 ms | 0.11% |   5.202G |    424x |  12.698 ms | rel 3.59e-16 |    0.0000% (8) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 66060288 |    316x |  12.959 ms |  0.02% |  12.935 ms | 0.01% |   5.107G |    316x |  12.932 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 66060288 |    446x |  15.992 ms |  0.14% |  15.967 ms | 0.14% |   4.137G |    446x |  15.963 ms | rel 1.15e-14 |  0.0005% (333) |
|            j1 |   Wide |        uFP64_Exact | 66060288 |    680x |  16.746 ms |  0.39% |  16.721 ms | 0.39% |   3.951G |    680x |  16.717 ms | rel 9.83e-13 |  0.0011% (736) |
|            y0 |   Wide |        uFP64_Exact | 66060288 |    695x |  21.580 ms |  0.53% |  21.555 ms | 0.53% |   3.065G |    695x |  21.550 ms | rel 2.01e-13 | 0.0022% (1425) |
|            y1 |   Wide |        uFP64_Exact | 66060288 |    650x |  18.285 ms |  0.27% |  18.260 ms | 0.27% |   3.618G |    650x |  18.256 ms | rel 1.41e-14 |  0.0006% (374) |
|            jn |   Wide |        uFP64_Exact | 66060288 |    140x | 107.150 ms |  0.10% | 107.123 ms | 0.10% | 616.679M |    140x | 107.064 ms | rel 4.62e-13 |  0.0006% (394) |
|            yn |   Wide |        uFP64_Exact | 66060288 |    269x |  55.802 ms |  0.18% |  55.776 ms | 0.18% |   1.184G |    269x |  55.741 ms | rel 6.55e-16 |  0.0003% (182) |
|           log | Narrow |        Native_FP64 | 66060288 |    372x |   8.175 ms |  0.07% |   8.151 ms | 0.07% |   8.105G |    372x |   8.148 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 66060288 |    434x |   8.716 ms |  0.02% |   8.692 ms | 0.01% |   7.600G |    434x |   8.690 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 66060288 |    330x |   8.716 ms |  0.01% |   8.692 ms | 0.01% |   7.600G |    330x |   8.690 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 66060288 |    334x |  14.107 ms |  0.01% |  14.082 ms | 0.01% |   4.691G |    334x |  14.080 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 66060288 |    262x |   4.336 ms |  0.02% |   4.311 ms | 0.01% |  15.322G |    262x |   4.309 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 66060288 |    302x |   4.603 ms |  0.02% |   4.578 ms | 0.01% |  14.429G |    302x |   4.576 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 66060288 |     10x |   4.872 ms |  0.01% |   4.848 ms | 0.00% |  13.627G |    108x |   4.845 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 66060288 |    310x |   5.335 ms |  0.02% |   5.311 ms | 0.01% |  12.439G |    310x |   5.309 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 66060288 |    304x |   4.967 ms |  0.03% |   4.942 ms | 0.02% |  13.367G |    304x |   4.940 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 66060288 |    338x |   4.955 ms |  0.03% |   4.931 ms | 0.02% |  13.397G |    338x |   4.929 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 66060288 |     10x |   6.966 ms |  0.01% |   6.942 ms | 0.00% |   9.516G |     75x |   6.939 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 66060288 |    368x |   6.695 ms |  0.02% |   6.671 ms | 0.01% |   9.902G |    368x |   6.669 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 66060288 |    348x |   4.986 ms |  0.03% |   4.962 ms | 0.01% |  13.314G |    348x |   4.960 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 66060288 |    486x |   4.503 ms |  0.03% |   4.479 ms | 0.01% |  14.749G |    486x |   4.477 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 66060288 |    370x |   7.203 ms |  0.02% |   7.179 ms | 0.01% |   9.202G |    370x |   7.176 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 66060288 |    328x |   6.716 ms |  0.01% |   6.691 ms | 0.01% |   9.873G |    328x |   6.689 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 66060288 |     10x |  10.071 ms |  0.01% |  10.046 ms | 0.00% |   6.575G |     52x |  10.044 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 66060288 |    342x |  11.367 ms |  0.01% |  11.342 ms | 0.01% |   5.824G |    342x |  11.340 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 66060288 |    318x |  11.579 ms |  0.01% |  11.554 ms | 0.01% |   5.717G |    318x |  11.552 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 66060288 |    370x |  22.680 ms |  0.01% |  22.655 ms | 0.00% |   2.916G |    370x |  22.653 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 66060288 |    394x |  22.679 ms |  0.01% |  22.655 ms | 0.00% |   2.916G |    394x |  22.652 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 66060288 |    314x |   4.152 ms |  0.02% |   4.128 ms | 0.01% |  16.004G |    314x |   4.125 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 66060288 |    310x |   4.435 ms |  0.02% |   4.411 ms | 0.01% |  14.978G |    310x |   4.408 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 66060288 |    346x |   4.012 ms |  0.03% |   3.988 ms | 0.01% |  16.566G |    346x |   3.986 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 66060288 |    308x |   3.183 ms |  0.04% |   3.159 ms | 0.02% |  20.913G |    308x |   3.157 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 66060288 |    316x |   5.882 ms |  0.02% |   5.857 ms | 0.01% |  11.278G |    316x |   5.855 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 66060288 |    300x |   7.219 ms |  0.01% |   7.194 ms | 0.01% |   9.182G |    300x |   7.193 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 66060288 |    364x |   5.909 ms |  0.02% |   5.884 ms | 0.01% |  11.227G |    364x |   5.882 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 66060288 |    408x |   7.247 ms |  0.02% |   7.223 ms | 0.01% |   9.146G |    408x |   7.220 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 66060288 |    342x |   9.322 ms |  0.01% |   9.298 ms | 0.01% |   7.105G |    342x |   9.295 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 66060288 |    314x |   8.780 ms |  0.02% |   8.755 ms | 0.01% |   7.545G |    314x |   8.753 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 66060288 |    314x |   2.681 ms |  0.03% |   2.656 ms | 0.01% |  24.869G |    314x |   2.654 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 66060288 |    336x |   5.855 ms |  0.01% |   5.831 ms | 0.01% |  11.330G |    336x |   5.829 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 66060288 |    324x |  10.050 ms |  0.01% |  10.026 ms | 0.01% |   6.589G |    324x |  10.024 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 66060288 |    404x |  17.477 ms |  0.01% |  17.452 ms | 0.00% |   3.785G |    404x |  17.450 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 66060288 |    464x |  11.260 ms |  0.01% |  11.235 ms | 0.01% |   5.880G |    464x |  11.233 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 66060288 |    394x |  11.257 ms |  0.01% |  11.233 ms | 0.01% |   5.881G |    394x |  11.231 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 66060288 |    308x |  12.225 ms |  0.01% |  12.200 ms | 0.00% |   5.415G |    308x |  12.198 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 66060288 |    302x |  16.590 ms |  0.01% |  16.566 ms | 0.00% |   3.988G |    302x |  16.563 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 66060288 |    356x |  11.026 ms |  0.01% |  11.001 ms | 0.01% |   6.005G |    356x |  10.999 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 66060288 |    316x |  13.273 ms |  0.01% |  13.248 ms | 0.00% |   4.986G |    316x |  13.246 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 66060288 |    406x |  14.065 ms |  0.01% |  14.041 ms | 0.00% |   4.705G |    406x |  14.039 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 66060288 |    320x |  19.539 ms |  0.01% |  19.514 ms | 0.00% |   3.385G |    320x |  19.512 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 66060288 |    304x |  15.149 ms |  0.01% |  15.124 ms | 0.00% |   4.368G |    304x |  15.122 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 66060288 |    312x |  18.684 ms |  0.02% |  18.659 ms | 0.01% |   3.540G |    312x |  18.657 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 66060288 |    304x |   8.681 ms |  0.01% |   8.657 ms | 0.01% |   7.631G |    304x |   8.654 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 66060288 |    330x |   5.410 ms |  0.02% |   5.385 ms | 0.01% |  12.267G |    330x |   5.383 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 66060288 |    302x |   5.632 ms |  0.02% |   5.608 ms | 0.01% |  11.780G |    302x |   5.606 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 66060288 |    412x |   5.678 ms |  0.02% |   5.653 ms | 0.01% |  11.685G |    412x |   5.651 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 66060288 |    306x |   5.943 ms |  0.01% |   5.919 ms | 0.01% |  11.161G |    306x |   5.917 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 66060288 |    302x |  18.092 ms |  0.01% |  18.068 ms | 0.00% |   3.656G |    302x |  18.065 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 66060288 |    300x |  19.607 ms |  0.01% |  19.583 ms | 0.00% |   3.373G |    300x |  19.581 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 66060288 |    196x |  76.777 ms |  0.00% |  76.751 ms | 0.00% | 860.704M |    196x |  76.749 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 66060288 |    346x |  43.061 ms |  0.00% |  43.036 ms | 0.00% |   1.535G |    346x |  43.034 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 66060288 |    302x |   8.467 ms |  0.02% |   8.442 ms | 0.01% |   7.825G |    302x |   8.440 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 66060288 |    376x |   9.009 ms |  0.01% |   8.984 ms | 0.01% |   7.353G |    376x |   8.983 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 66060288 |    406x |   9.009 ms |  0.01% |   8.985 ms | 0.01% |   7.353G |    406x |   8.983 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 66060288 |    300x |  14.430 ms |  0.01% |  14.405 ms | 0.00% |   4.586G |    300x |  14.404 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 66060288 |    294x |   4.616 ms |  0.02% |   4.592 ms | 0.01% |  14.387G |    294x |   4.590 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 66060288 |    306x |   4.883 ms |  0.03% |   4.858 ms | 0.01% |  13.598G |    306x |   4.857 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 66060288 |    300x |   5.152 ms |  0.02% |   5.128 ms | 0.01% |  12.883G |    300x |   5.126 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 66060288 |    300x |   6.168 ms |  0.01% |   6.143 ms | 0.01% |  10.753G |    300x |   6.142 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 66060288 |    322x |   5.307 ms |  0.02% |   5.282 ms | 0.02% |  12.506G |    322x |   5.281 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 66060288 |    318x |   5.308 ms |  0.03% |   5.284 ms | 0.02% |  12.503G |    318x |   5.282 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 66060288 |    354x |   9.118 ms |  0.08% |   9.094 ms | 0.08% |   7.265G |    354x |   9.092 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 66060288 |    338x |   6.978 ms |  0.02% |   6.953 ms | 0.01% |   9.501G |    338x |   6.952 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 66060288 |    300x |   5.250 ms |  0.03% |   5.226 ms | 0.02% |  12.641G |    300x |   5.224 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 66060288 |    302x |   4.782 ms |  0.02% |   4.758 ms | 0.02% |  13.885G |    302x |   4.756 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 66060288 |    256x |   7.485 ms |  0.01% |   7.460 ms | 0.01% |   8.855G |    256x |   7.459 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 66060288 |    370x |   8.011 ms |  0.02% |   7.986 ms | 0.01% |   8.272G |    370x |   7.985 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 66060288 |    476x |  10.365 ms |  0.01% |  10.340 ms | 0.01% |   6.389G |    476x |  10.339 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 66060288 |    486x |  11.662 ms |  0.01% |  11.638 ms | 0.00% |   5.676G |    486x |  11.636 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 66060288 |    352x |  12.467 ms |  0.01% |  12.442 ms | 0.01% |   5.309G |    352x |  12.440 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 66060288 |    366x |  22.972 ms |  0.00% |  22.947 ms | 0.00% |   2.879G |    366x |  22.945 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 66060288 |    446x |  23.247 ms |  0.01% |  23.222 ms | 0.00% |   2.845G |    446x |  23.220 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 66060288 |     10x |   4.446 ms |  0.02% |   4.422 ms | 0.00% |  14.940G |    118x |   4.420 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 66060288 |    358x |   4.729 ms |  0.01% |   4.705 ms | 0.01% |  14.041G |    358x |   4.703 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 66060288 |    220x |   4.297 ms |  0.02% |   4.272 ms | 0.01% |  15.464G |    220x |   4.271 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 66060288 |    316x |   3.475 ms |  0.03% |   3.450 ms | 0.02% |  19.146G |    316x |   3.449 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 66060288 |    300x |   6.170 ms |  0.01% |   6.146 ms | 0.01% |  10.749G |    300x |   6.144 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 66060288 |    306x |   7.508 ms |  0.01% |   7.483 ms | 0.01% |   8.828G |    306x |   7.482 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 66060288 |     94x |   6.196 ms |  0.01% |   6.172 ms | 0.01% |  10.704G |     94x |   6.170 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 66060288 |    320x |   7.533 ms |  0.02% |   7.508 ms | 0.01% |   8.799G |    320x |   7.506 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 66060288 |    304x |   9.597 ms |  0.01% |   9.572 ms | 0.01% |   6.901G |    304x |   9.570 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 66060288 |    776x |   9.054 ms |  0.01% |   9.029 ms | 0.01% |   7.316G |    776x |   9.028 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 66060288 |    360x |  10.777 ms |  0.01% |  10.752 ms | 0.01% |   6.144G |    360x |  10.751 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 66060288 |    300x |   6.141 ms |  0.01% |   6.116 ms | 0.01% |  10.801G |    300x |   6.115 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 66060288 |    396x |  10.355 ms |  0.01% |  10.330 ms | 0.00% |   6.395G |    396x |  10.329 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 66060288 |    434x |  17.782 ms |  0.01% |  17.757 ms | 0.00% |   3.720G |    434x |  17.756 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 66060288 |    400x |  17.230 ms |  0.01% |  17.205 ms | 0.00% |   3.840G |    400x |  17.204 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 66060288 |    344x |  11.551 ms |  0.01% |  11.526 ms | 0.01% |   5.732G |    344x |  11.524 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 66060288 |    318x |  12.509 ms |  0.01% |  12.484 ms | 0.00% |   5.292G |    318x |  12.483 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 66060288 |    560x |  16.882 ms |  0.01% |  16.857 ms | 0.00% |   3.919G |    560x |  16.855 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 66060288 |    364x |  20.266 ms |  0.01% |  20.241 ms | 0.00% |   3.264G |    364x |  20.240 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 66060288 |    656x |  13.561 ms |  0.01% |  13.537 ms | 0.00% |   4.880G |    656x |  13.535 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 66060288 |    314x |  14.354 ms |  0.01% |  14.329 ms | 0.00% |   4.610G |    314x |  14.327 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 66060288 |    328x |  19.827 ms |  0.01% |  19.802 ms | 0.00% |   3.336G |    328x |  19.800 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 66060288 |     10x |  15.435 ms |  0.01% |  15.410 ms | 0.00% |   4.287G |     34x |  15.409 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 66060288 |    304x |  45.207 ms |  0.00% |  45.181 ms | 0.00% |   1.462G |    304x |  45.180 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 66060288 |    196x |  76.807 ms |  0.00% |  76.780 ms | 0.00% | 860.384M |    196x |  76.779 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 66060288 |    302x |  17.390 ms |  0.01% |  17.365 ms | 0.00% |   3.804G |    302x |  17.363 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 66060288 |    468x |  17.627 ms |  0.01% |  17.602 ms | 0.00% |   3.753G |    468x |  17.601 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 66060288 |    326x |  26.831 ms |  0.02% |  26.806 ms | 0.02% |   2.464G |    326x |  26.804 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 66060288 |    396x |  27.365 ms |  0.00% |  27.340 ms | 0.00% |   2.416G |    396x |  27.339 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 66060288 |    312x |  36.811 ms |  0.05% |  36.786 ms | 0.05% |   1.796G |    312x |  36.787 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 66060288 |    352x |  42.005 ms |  0.02% |  41.979 ms | 0.02% |   1.574G |    352x |  41.979 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 66060288 |    122x | 123.371 ms |  0.00% | 123.343 ms | 0.00% | 535.580M |    122x | 123.342 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 66060288 |    178x |  84.663 ms |  0.15% |  84.636 ms | 0.15% | 780.521M |    178x |  84.646 ms |        0 ULP |              - |
