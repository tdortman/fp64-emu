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
Run:  [1/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 2.167263ms GPU, 2.190519ms CPU, 0.80s total GPU, 0.81s total wall, 368x 
Pass: Batch: 2.164998ms GPU, 0.80s total GPU, 0.80s total wall, 368x
Run:  [2/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.661905ms GPU, 0.685732ms CPU, 0.25s total GPU, 0.27s total wall, 378x 
Pass: Batch: 0.673170ms GPU, 0.53s total GPU, 0.53s total wall, 793x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.364129ms GPU, 0.387691ms CPU, 0.13s total GPU, 0.15s total wall, 360x 
Pass: Batch: 0.368241ms GPU, 0.53s total GPU, 0.53s total wall, 1439x
Run:  [4/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.460094ms GPU, 1.484215ms CPU, 0.77s total GPU, 0.79s total wall, 526x 
Pass: Batch: 1.464485ms GPU, 0.77s total GPU, 0.77s total wall, 526x
Run:  [5/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 1.217358ms GPU, 1.241114ms CPU, 0.41s total GPU, 0.42s total wall, 334x 
Pass: Batch: 1.201945ms GPU, 0.52s total GPU, 0.52s total wall, 435x
Run:  [6/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.903874ms GPU, 0.927654ms CPU, 0.27s total GPU, 0.29s total wall, 302x 
Pass: Batch: 0.908905ms GPU, 0.53s total GPU, 0.53s total wall, 579x
Run:  [7/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.608687ms GPU, 1.632698ms CPU, 0.67s total GPU, 0.69s total wall, 416x 
Pass: Batch: 1.609411ms GPU, 0.67s total GPU, 0.67s total wall, 416x
Run:  [8/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.605777ms GPU, 1.629734ms CPU, 0.50s total GPU, 0.51s total wall, 312x 
Pass: Batch: 1.623678ms GPU, 0.53s total GPU, 0.53s total wall, 326x
Run:  [9/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 3.409817ms GPU, 3.433645ms CPU, 1.43s total GPU, 1.44s total wall, 418x 
Pass: Batch: 3.399330ms GPU, 1.42s total GPU, 1.42s total wall, 418x
Run:  [10/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 4.113617ms GPU, 4.137428ms CPU, 1.92s total GPU, 1.94s total wall, 466x 
Pass: Batch: 4.111988ms GPU, 1.92s total GPU, 1.92s total wall, 466x
Run:  [11/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.816414ms GPU, 0.840172ms CPU, 0.28s total GPU, 0.30s total wall, 344x 
Pass: Batch: 0.824749ms GPU, 0.53s total GPU, 0.53s total wall, 637x
Run:  [12/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.122676ms GPU, 0.146110ms CPU, 0.04s total GPU, 0.06s total wall, 340x 
Pass: Batch: 0.119167ms GPU, 1.48s total GPU, 1.48s total wall, 12435x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 2.362221ms GPU, 2.386008ms CPU, 0.57s total GPU, 0.58s total wall, 242x 
Pass: Batch: 2.375011ms GPU, 0.57s total GPU, 0.57s total wall, 242x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.984640ms GPU, 4.008499ms CPU, 2.17s total GPU, 2.19s total wall, 544x 
Pass: Batch: 3.990008ms GPU, 2.17s total GPU, 2.17s total wall, 544x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.881135ms GPU, 1.904847ms CPU, 0.61s total GPU, 0.63s total wall, 326x 
Pass: Batch: 1.878591ms GPU, 0.61s total GPU, 0.61s total wall, 326x
Run:  [16/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.612035ms GPU, 2.635811ms CPU, 0.75s total GPU, 0.76s total wall, 286x 
Pass: Batch: 2.609266ms GPU, 0.75s total GPU, 0.75s total wall, 286x
Run:  [17/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 2.168385ms GPU, 2.192042ms CPU, 1.13s total GPU, 1.15s total wall, 520x 
Pass: Batch: 2.166652ms GPU, 1.13s total GPU, 1.13s total wall, 520x
Run:  [18/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.257806ms GPU, 0.281225ms CPU, 0.12s total GPU, 0.14s total wall, 478x 
Pass: Batch: 0.262762ms GPU, 0.53s total GPU, 0.53s total wall, 1999x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.263168ms GPU, 0.287081ms CPU, 0.08s total GPU, 0.09s total wall, 306x 
Pass: Batch: 0.269806ms GPU, 0.52s total GPU, 0.52s total wall, 1910x
Run:  [20/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.675333ms GPU, 1.699518ms CPU, 0.52s total GPU, 0.53s total wall, 310x 
Pass: Batch: 1.701554ms GPU, 0.53s total GPU, 0.53s total wall, 313x
Run:  [21/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.849078ms GPU, 0.873112ms CPU, 0.35s total GPU, 0.37s total wall, 416x 
Pass: Batch: 0.849800ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.455266ms GPU, 0.479037ms CPU, 0.20s total GPU, 0.22s total wall, 448x 
Pass: Batch: 0.460334ms GPU, 0.53s total GPU, 0.53s total wall, 1142x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.689434ms GPU, 0.713198ms CPU, 0.26s total GPU, 0.28s total wall, 378x 
Pass: Batch: 0.688081ms GPU, 0.53s total GPU, 0.53s total wall, 763x
Run:  [24/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.576278ms GPU, 0.600092ms CPU, 0.21s total GPU, 0.23s total wall, 372x 
Pass: Batch: 0.578296ms GPU, 0.52s total GPU, 0.52s total wall, 901x
Run:  [25/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.384282ms GPU, 1.408411ms CPU, 0.80s total GPU, 0.83s total wall, 580x 
Pass: Batch: 1.389623ms GPU, 0.81s total GPU, 0.81s total wall, 580x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.403660ms GPU, 1.427549ms CPU, 0.45s total GPU, 0.46s total wall, 318x 
Pass: Batch: 1.411749ms GPU, 0.53s total GPU, 0.53s total wall, 372x
Run:  [27/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.997766ms GPU, 3.021818ms CPU, 0.97s total GPU, 0.99s total wall, 324x 
Pass: Batch: 3.002716ms GPU, 0.97s total GPU, 0.97s total wall, 324x
Run:  [28/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 3.543432ms GPU, 3.567283ms CPU, 1.15s total GPU, 1.16s total wall, 324x 
Pass: Batch: 3.546393ms GPU, 1.15s total GPU, 1.15s total wall, 324x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.713060ms GPU, 0.736884ms CPU, 0.39s total GPU, 0.41s total wall, 544x 
Pass: Batch: 0.718446ms GPU, 0.52s total GPU, 0.52s total wall, 729x
Run:  [30/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.494319ms GPU, 0.518118ms CPU, 0.30s total GPU, 0.33s total wall, 606x 
Pass: Batch: 0.501285ms GPU, 0.53s total GPU, 0.53s total wall, 1057x
Run:  [31/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.605201ms GPU, 0.628789ms CPU, 0.22s total GPU, 0.23s total wall, 358x 
Pass: Batch: 0.595636ms GPU, 0.52s total GPU, 0.52s total wall, 866x
Run:  [32/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.282695ms GPU, 1.306609ms CPU, 0.43s total GPU, 0.44s total wall, 332x 
Pass: Batch: 1.294099ms GPU, 0.53s total GPU, 0.53s total wall, 410x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.170374ms GPU, 3.194266ms CPU, 2.55s total GPU, 2.58s total wall, 804x 
Pass: Batch: 3.173668ms GPU, 2.55s total GPU, 2.55s total wall, 804x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.698148ms GPU, 0.721916ms CPU, 0.26s total GPU, 0.28s total wall, 372x 
Pass: Batch: 0.708119ms GPU, 0.53s total GPU, 0.53s total wall, 745x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.418938ms GPU, 1.442847ms CPU, 0.45s total GPU, 0.46s total wall, 314x 
Pass: Batch: 1.418381ms GPU, 0.52s total GPU, 0.52s total wall, 370x
Run:  [36/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 2.173228ms GPU, 2.196978ms CPU, 1.31s total GPU, 1.33s total wall, 602x 
Pass: Batch: 2.166898ms GPU, 1.30s total GPU, 1.30s total wall, 602x
Run:  [37/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.595412ms GPU, 0.619173ms CPU, 0.29s total GPU, 0.31s total wall, 484x 
Pass: Batch: 0.604654ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [38/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.563229ms GPU, 0.587074ms CPU, 0.28s total GPU, 0.30s total wall, 490x 
Pass: Batch: 0.562001ms GPU, 0.52s total GPU, 0.52s total wall, 934x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.348452ms GPU, 0.372719ms CPU, 0.11s total GPU, 0.13s total wall, 330x 
Pass: Batch: 0.355218ms GPU, 0.53s total GPU, 0.53s total wall, 1494x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.515932ms GPU, 0.539946ms CPU, 0.20s total GPU, 0.22s total wall, 386x 
Pass: Batch: 0.522762ms GPU, 0.53s total GPU, 0.53s total wall, 1007x
Run:  [41/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.474333ms GPU, 0.498339ms CPU, 0.28s total GPU, 0.30s total wall, 584x 
Pass: Batch: 0.473231ms GPU, 0.51s total GPU, 0.51s total wall, 1088x
Run:  [42/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 2.506210ms GPU, 2.530574ms CPU, 0.76s total GPU, 0.78s total wall, 304x 
Pass: Batch: 2.487448ms GPU, 0.76s total GPU, 0.76s total wall, 304x
Run:  [43/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.896830ms GPU, 1.920714ms CPU, 1.50s total GPU, 1.54s total wall, 792x 
Pass: Batch: 1.896642ms GPU, 1.50s total GPU, 1.50s total wall, 792x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 1.469106ms GPU, 1.493110ms CPU, 0.46s total GPU, 0.47s total wall, 310x 
Pass: Batch: 1.470350ms GPU, 0.53s total GPU, 0.53s total wall, 358x
Run:  [45/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 2.655774ms GPU, 2.679792ms CPU, 1.48s total GPU, 1.51s total wall, 558x 
Pass: Batch: 2.659611ms GPU, 1.48s total GPU, 1.48s total wall, 558x
Run:  [46/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 2.663186ms GPU, 2.687109ms CPU, 1.20s total GPU, 1.22s total wall, 452x 
Pass: Batch: 2.668429ms GPU, 1.21s total GPU, 1.21s total wall, 452x
Run:  [47/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 5.532316ms GPU, 5.556311ms CPU, 2.29s total GPU, 2.31s total wall, 414x 
Pass: Batch: 5.535833ms GPU, 2.29s total GPU, 2.29s total wall, 414x
Run:  [48/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 1.356554ms GPU, 1.380649ms CPU, 0.42s total GPU, 0.44s total wall, 312x 
Pass: Batch: 1.358104ms GPU, 0.53s total GPU, 0.53s total wall, 387x
Run:  [49/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.477838ms GPU, 0.501486ms CPU, 0.18s total GPU, 0.20s total wall, 384x 
Pass: Batch: 0.477533ms GPU, 0.52s total GPU, 0.52s total wall, 1098x
Run:  [50/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.978333ms GPU, 1.002287ms CPU, 0.50s total GPU, 0.53s total wall, 514x 
Pass: Batch: 0.978944ms GPU, 0.52s total GPU, 0.52s total wall, 535x
Run:  [51/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.235788ms GPU, 0.259400ms CPU, 0.10s total GPU, 0.12s total wall, 436x 
Pass: Batch: 0.231019ms GPU, 0.50s total GPU, 0.50s total wall, 2177x
Run:  [52/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.235033ms GPU, 0.258503ms CPU, 0.05s total GPU, 0.06s total wall, 214x 
Pass: Batch: 0.232832ms GPU, 0.51s total GPU, 0.51s total wall, 2196x
Run:  [53/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.129123ms GPU, 0.152650ms CPU, 0.01s total GPU, 0.02s total wall, 94x 
Pass: Batch: 0.126885ms GPU, 0.50s total GPU, 0.50s total wall, 3953x
Run:  [54/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.822942ms GPU, 0.846609ms CPU, 0.29s total GPU, 0.30s total wall, 350x 
Pass: Batch: 0.820624ms GPU, 0.52s total GPU, 0.52s total wall, 629x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 4.712143ms GPU, 4.736051ms CPU, 2.52s total GPU, 2.54s total wall, 534x 
Pass: Batch: 4.715911ms GPU, 2.52s total GPU, 2.52s total wall, 534x
Run:  [56/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 7.382111ms GPU, 7.406171ms CPU, 2.63s total GPU, 2.64s total wall, 356x 
Pass: Batch: 7.391795ms GPU, 2.63s total GPU, 2.63s total wall, 356x
Run:  [57/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 2.653010ms GPU, 2.676815ms CPU, 0.95s total GPU, 0.97s total wall, 358x 
Pass: Batch: 2.654245ms GPU, 0.95s total GPU, 0.95s total wall, 358x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 5.223715ms GPU, 5.247662ms CPU, 2.44s total GPU, 2.47s total wall, 468x 
Pass: Batch: 5.229023ms GPU, 2.45s total GPU, 2.45s total wall, 468x
Run:  [59/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 5.228765ms GPU, 5.252650ms CPU, 14.88s total GPU, 15.00s total wall, 2845x 
Pass: Batch: 5.235619ms GPU, 14.90s total GPU, 14.90s total wall, 2845x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 4.057656ms GPU, 4.081496ms CPU, 1.33s total GPU, 1.35s total wall, 328x 
Pass: Batch: 4.049314ms GPU, 1.33s total GPU, 1.33s total wall, 328x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 4.063901ms GPU, 4.087706ms CPU, 2.07s total GPU, 2.10s total wall, 510x 
Pass: Batch: 4.061630ms GPU, 2.07s total GPU, 2.07s total wall, 510x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 2.619837ms GPU, 2.643550ms CPU, 0.79s total GPU, 0.80s total wall, 300x 
Pass: Batch: 2.617231ms GPU, 0.79s total GPU, 0.79s total wall, 300x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.147481ms GPU, 0.170816ms CPU, 0.05s total GPU, 0.07s total wall, 372x 
Pass: Batch: 0.152298ms GPU, 0.53s total GPU, 0.53s total wall, 3449x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.148794ms GPU, 0.172480ms CPU, 0.10s total GPU, 0.12s total wall, 640x 
Pass: Batch: 0.151216ms GPU, 0.53s total GPU, 0.53s total wall, 3496x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376832ms GPU, 0.401359ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.351973ms GPU, 1.46s total GPU, 1.46s total wall, 4143x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.335118ms GPU, 0.358633ms CPU, 0.11s total GPU, 0.13s total wall, 338x 
Pass: Batch: 0.338116ms GPU, 0.52s total GPU, 0.52s total wall, 1552x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.704554ms GPU, 0.728288ms CPU, 0.22s total GPU, 0.24s total wall, 316x 
Pass: Batch: 0.711306ms GPU, 0.53s total GPU, 0.53s total wall, 742x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.450336ms GPU, 0.474053ms CPU, 0.32s total GPU, 0.35s total wall, 704x 
Pass: Batch: 0.455836ms GPU, 0.53s total GPU, 0.53s total wall, 1152x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.453437ms GPU, 0.477125ms CPU, 0.14s total GPU, 0.15s total wall, 310x 
Pass: Batch: 0.456667ms GPU, 0.52s total GPU, 0.52s total wall, 1149x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.372065ms GPU, 0.395867ms CPU, 0.27s total GPU, 0.30s total wall, 720x 
Pass: Batch: 0.373595ms GPU, 0.52s total GPU, 0.52s total wall, 1381x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.911866ms GPU, 0.935941ms CPU, 0.30s total GPU, 0.32s total wall, 330x 
Pass: Batch: 0.922417ms GPU, 0.53s total GPU, 0.53s total wall, 574x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.640000ms GPU, 0.664304ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.637673ms GPU, 0.52s total GPU, 0.52s total wall, 817x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.482561ms GPU, 0.506263ms CPU, 0.18s total GPU, 0.19s total wall, 366x 
Pass: Batch: 0.483325ms GPU, 0.52s total GPU, 0.52s total wall, 1086x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.917476ms GPU, 0.941490ms CPU, 0.53s total GPU, 0.55s total wall, 576x 
Pass: Batch: 0.918756ms GPU, 0.53s total GPU, 0.53s total wall, 576x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.640000ms GPU, 0.664758ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.642577ms GPU, 0.52s total GPU, 0.53s total wall, 817x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.481413ms GPU, 0.505047ms CPU, 0.15s total GPU, 0.17s total wall, 316x 
Pass: Batch: 0.480811ms GPU, 0.52s total GPU, 0.52s total wall, 1088x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.675782ms GPU, 1.699695ms CPU, 1.13s total GPU, 1.16s total wall, 676x 
Pass: Batch: 1.680331ms GPU, 1.14s total GPU, 1.14s total wall, 676x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 1.334203ms GPU, 1.358212ms CPU, 0.42s total GPU, 0.43s total wall, 314x 
Pass: Batch: 1.335234ms GPU, 0.53s total GPU, 0.53s total wall, 395x
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.002048ms GPU, 0.024198ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.000045ms GPU, 0.50s total GPU, 0.50s total wall, 11027586x
Skip: N/A
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 2.551219ms GPU, 2.575075ms CPU, 1.76s total GPU, 1.79s total wall, 688x 
Pass: Batch: 2.567487ms GPU, 1.77s total GPU, 1.77s total wall, 688x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.479516ms GPU, 0.503396ms CPU, 0.19s total GPU, 0.21s total wall, 398x 
Pass: Batch: 0.488109ms GPU, 0.53s total GPU, 0.53s total wall, 1079x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.761729ms GPU, 1.785824ms CPU, 0.68s total GPU, 0.70s total wall, 388x 
Pass: Batch: 1.765933ms GPU, 0.69s total GPU, 0.69s total wall, 388x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.698880ms GPU, 1.722825ms CPU, 0.30s total GPU, 0.31s total wall, 176x 
Pass: Batch: 1.708655ms GPU, 0.53s total GPU, 0.53s total wall, 309x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 3.457038ms GPU, 3.481089ms CPU, 1.71s total GPU, 1.74s total wall, 496x 
Pass: Batch: 3.463341ms GPU, 1.72s total GPU, 1.72s total wall, 496x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.615401ms GPU, 1.639441ms CPU, 0.49s total GPU, 0.50s total wall, 304x 
Pass: Batch: 1.621403ms GPU, 0.52s total GPU, 0.52s total wall, 321x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.492580ms GPU, 1.516507ms CPU, 0.54s total GPU, 0.55s total wall, 360x 
Pass: Batch: 1.497455ms GPU, 0.54s total GPU, 0.54s total wall, 360x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.964553ms GPU, 2.988640ms CPU, 1.25s total GPU, 1.27s total wall, 422x 
Pass: Batch: 2.968969ms GPU, 1.25s total GPU, 1.25s total wall, 422x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.163660ms GPU, 8.187491ms CPU, 2.47s total GPU, 2.48s total wall, 302x 
Pass: Batch: 8.148989ms GPU, 2.46s total GPU, 2.46s total wall, 302x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691554ms GPU, 8.715364ms CPU, 2.69s total GPU, 2.71s total wall, 310x 
Pass: Batch: 8.689555ms GPU, 2.69s total GPU, 2.69s total wall, 310x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691586ms GPU, 8.715472ms CPU, 4.02s total GPU, 4.04s total wall, 462x 
Pass: Batch: 8.689569ms GPU, 4.01s total GPU, 4.01s total wall, 462x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.081970ms GPU, 14.105801ms CPU, 4.42s total GPU, 4.44s total wall, 314x 
Pass: Batch: 14.080055ms GPU, 4.42s total GPU, 4.42s total wall, 314x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.311318ms GPU, 4.335071ms CPU, 1.34s total GPU, 1.35s total wall, 310x 
Pass: Batch: 4.309246ms GPU, 1.34s total GPU, 1.34s total wall, 310x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.578415ms GPU, 4.602174ms CPU, 1.87s total GPU, 1.89s total wall, 408x 
Pass: Batch: 4.576173ms GPU, 1.87s total GPU, 1.87s total wall, 408x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.310792ms GPU, 5.334560ms CPU, 1.77s total GPU, 1.79s total wall, 334x 
Pass: Batch: 5.308741ms GPU, 1.77s total GPU, 1.77s total wall, 334x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.941917ms GPU, 4.965665ms CPU, 1.75s total GPU, 1.77s total wall, 354x 
Pass: Batch: 4.939973ms GPU, 1.75s total GPU, 1.75s total wall, 354x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.930837ms GPU, 4.954476ms CPU, 1.61s total GPU, 1.62s total wall, 326x 
Pass: Batch: 4.928726ms GPU, 1.61s total GPU, 1.61s total wall, 326x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.941402ms GPU, 6.965247ms CPU, 3.60s total GPU, 3.62s total wall, 518x 
Pass: Batch: 6.939373ms GPU, 3.59s total GPU, 3.59s total wall, 518x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.691166ms GPU, 6.714896ms CPU, 2.11s total GPU, 2.13s total wall, 316x 
Pass: Batch: 6.689134ms GPU, 2.11s total GPU, 2.11s total wall, 316x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.046221ms GPU, 10.070098ms CPU, 3.64s total GPU, 3.65s total wall, 362x 
Pass: Batch: 10.044227ms GPU, 3.64s total GPU, 3.64s total wall, 362x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654587ms GPU, 22.678633ms CPU, 6.98s total GPU, 6.99s total wall, 308x 
Pass: Batch: 22.652499ms GPU, 6.98s total GPU, 6.98s total wall, 308x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.127540ms GPU, 4.151219ms CPU, 1.40s total GPU, 1.42s total wall, 340x 
Pass: Batch: 4.125428ms GPU, 1.40s total GPU, 1.40s total wall, 340x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.987629ms GPU, 4.011423ms CPU, 1.70s total GPU, 1.72s total wall, 426x 
Pass: Batch: 3.985521ms GPU, 1.70s total GPU, 1.70s total wall, 426x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.656181ms GPU, 2.679816ms CPU, 1.13s total GPU, 1.14s total wall, 424x 
Pass: Batch: 2.654116ms GPU, 1.13s total GPU, 1.13s total wall, 424x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.830653ms GPU, 5.854487ms CPU, 1.82s total GPU, 1.83s total wall, 312x 
Pass: Batch: 5.828585ms GPU, 1.82s total GPU, 1.82s total wall, 312x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.025682ms GPU, 10.049541ms CPU, 4.05s total GPU, 4.07s total wall, 404x 
Pass: Batch: 10.023751ms GPU, 4.05s total GPU, 4.05s total wall, 404x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.565431ms GPU, 16.589418ms CPU, 5.57s total GPU, 5.58s total wall, 336x 
Pass: Batch: 16.563364ms GPU, 5.57s total GPU, 5.57s total wall, 336x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 8.442261ms GPU, 8.466204ms CPU, 3.39s total GPU, 3.41s total wall, 402x 
Pass: Batch: 8.440539ms GPU, 3.39s total GPU, 3.39s total wall, 402x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984302ms GPU, 9.008264ms CPU, 2.95s total GPU, 2.96s total wall, 328x 
Pass: Batch: 8.983190ms GPU, 2.95s total GPU, 2.95s total wall, 328x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984366ms GPU, 9.008389ms CPU, 3.50s total GPU, 3.52s total wall, 390x 
Pass: Batch: 8.983192ms GPU, 3.50s total GPU, 3.50s total wall, 390x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 14.404898ms GPU, 14.428969ms CPU, 4.32s total GPU, 4.33s total wall, 300x 
Pass: Batch: 14.403826ms GPU, 4.32s total GPU, 4.32s total wall, 300x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 4.591399ms GPU, 4.615356ms CPU, 1.74s total GPU, 1.75s total wall, 378x 
Pass: Batch: 4.590074ms GPU, 1.74s total GPU, 1.74s total wall, 378x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.857856ms GPU, 4.881973ms CPU, 0.05s total GPU, 0.05s total wall, 10x 
Pass: Batch: 4.856595ms GPU, 0.52s total GPU, 0.52s total wall, 108x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.143070ms GPU, 6.167114ms CPU, 0.66s total GPU, 0.67s total wall, 108x 
Pass: Batch: 6.141724ms GPU, 0.66s total GPU, 0.66s total wall, 108x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 5.282051ms GPU, 5.306053ms CPU, 1.88s total GPU, 1.90s total wall, 356x 
Pass: Batch: 5.280897ms GPU, 1.88s total GPU, 1.88s total wall, 356x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.283466ms GPU, 5.307416ms CPU, 1.61s total GPU, 1.62s total wall, 304x 
Pass: Batch: 5.282253ms GPU, 1.61s total GPU, 1.61s total wall, 304x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 9.093274ms GPU, 9.117339ms CPU, 3.02s total GPU, 3.03s total wall, 332x 
Pass: Batch: 9.091547ms GPU, 3.02s total GPU, 3.02s total wall, 332x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 7.986246ms GPU, 8.010318ms CPU, 3.40s total GPU, 3.42s total wall, 426x 
Pass: Batch: 7.984895ms GPU, 3.40s total GPU, 3.40s total wall, 426x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.340242ms GPU, 10.364348ms CPU, 3.85s total GPU, 3.86s total wall, 372x 
Pass: Batch: 10.338959ms GPU, 3.85s total GPU, 3.85s total wall, 372x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 22.946554ms GPU, 22.970842ms CPU, 7.39s total GPU, 7.40s total wall, 322x 
Pass: Batch: 22.945493ms GPU, 7.39s total GPU, 7.39s total wall, 322x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.421379ms GPU, 4.445207ms CPU, 1.36s total GPU, 1.38s total wall, 308x 
Pass: Batch: 4.419906ms GPU, 1.36s total GPU, 1.36s total wall, 308x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 4.271886ms GPU, 4.295820ms CPU, 1.36s total GPU, 1.37s total wall, 318x 
Pass: Batch: 4.270685ms GPU, 1.36s total GPU, 1.36s total wall, 318x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.752147ms GPU, 10.776285ms CPU, 3.74s total GPU, 3.76s total wall, 348x 
Pass: Batch: 10.750911ms GPU, 3.74s total GPU, 3.74s total wall, 348x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.115871ms GPU, 6.139787ms CPU, 1.85s total GPU, 1.86s total wall, 302x 
Pass: Batch: 6.114555ms GPU, 1.85s total GPU, 1.85s total wall, 302x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.330108ms GPU, 10.354189ms CPU, 4.55s total GPU, 4.56s total wall, 440x 
Pass: Batch: 10.328774ms GPU, 4.54s total GPU, 4.54s total wall, 440x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 16.856668ms GPU, 16.880869ms CPU, 5.09s total GPU, 5.10s total wall, 302x 
Pass: Batch: 16.855308ms GPU, 5.09s total GPU, 5.09s total wall, 302x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.166547ms GPU, 4.190707ms CPU, 2.08s total GPU, 2.11s total wall, 500x 
Pass: Batch: 4.195559ms GPU, 2.10s total GPU, 2.10s total wall, 500x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.579509ms GPU, 5.603484ms CPU, 2.08s total GPU, 2.09s total wall, 372x 
Pass: Batch: 5.571562ms GPU, 2.07s total GPU, 2.07s total wall, 372x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.840485ms GPU, 5.864480ms CPU, 3.08s total GPU, 3.11s total wall, 528x 
Pass: Batch: 5.839061ms GPU, 3.08s total GPU, 3.08s total wall, 528x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.241304ms GPU, 9.265348ms CPU, 4.21s total GPU, 4.23s total wall, 456x 
Pass: Batch: 9.239689ms GPU, 4.21s total GPU, 4.21s total wall, 456x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.900792ms GPU, 2.924865ms CPU, 1.81s total GPU, 1.84s total wall, 624x 
Pass: Batch: 2.912315ms GPU, 1.82s total GPU, 1.82s total wall, 624x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.090094ms GPU, 3.114150ms CPU, 1.67s total GPU, 1.70s total wall, 542x 
Pass: Batch: 3.099750ms GPU, 1.68s total GPU, 1.68s total wall, 542x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.676120ms GPU, 5.700239ms CPU, 2.92s total GPU, 2.94s total wall, 514x 
Pass: Batch: 5.684339ms GPU, 2.92s total GPU, 2.92s total wall, 514x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.351296ms GPU, 7.375673ms CPU, 4.97s total GPU, 5.00s total wall, 676x 
Pass: Batch: 7.367415ms GPU, 4.98s total GPU, 4.98s total wall, 676x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.641774ms GPU, 6.666080ms CPU, 4.13s total GPU, 4.16s total wall, 622x 
Pass: Batch: 6.660692ms GPU, 4.14s total GPU, 4.14s total wall, 622x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 17.425851ms GPU, 17.450489ms CPU, 14.64s total GPU, 14.68s total wall, 840x 
Pass: Batch: 17.457233ms GPU, 14.66s total GPU, 14.66s total wall, 840x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.880134ms GPU, 11.904595ms CPU, 8.03s total GPU, 8.06s total wall, 676x 
Pass: Batch: 11.890049ms GPU, 8.04s total GPU, 8.04s total wall, 676x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 14.814597ms GPU, 14.839082ms CPU, 10.25s total GPU, 10.28s total wall, 692x 
Pass: Batch: 14.820931ms GPU, 10.26s total GPU, 10.26s total wall, 692x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.643839ms GPU, 15.668091ms CPU, 7.48s total GPU, 7.50s total wall, 478x 
Pass: Batch: 15.638783ms GPU, 7.48s total GPU, 7.48s total wall, 478x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.877942ms GPU, 4.902225ms CPU, 2.54s total GPU, 2.56s total wall, 520x 
Pass: Batch: 4.887627ms GPU, 2.54s total GPU, 2.54s total wall, 520x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.476297ms GPU, 5.500573ms CPU, 2.42s total GPU, 2.44s total wall, 442x 
Pass: Batch: 5.481224ms GPU, 2.42s total GPU, 2.42s total wall, 442x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.346236ms GPU, 11.370908ms CPU, 6.65s total GPU, 6.68s total wall, 586x 
Pass: Batch: 11.360669ms GPU, 6.66s total GPU, 6.66s total wall, 586x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.791685ms GPU, 7.816042ms CPU, 5.11s total GPU, 5.14s total wall, 656x 
Pass: Batch: 7.799449ms GPU, 5.12s total GPU, 5.12s total wall, 656x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.006177ms GPU, 11.030873ms CPU, 7.02s total GPU, 7.05s total wall, 638x 
Pass: Batch: 11.005825ms GPU, 7.02s total GPU, 7.02s total wall, 638x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 16.352474ms GPU, 16.376713ms CPU, 7.23s total GPU, 7.25s total wall, 442x 
Pass: Batch: 16.345106ms GPU, 7.22s total GPU, 7.22s total wall, 442x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.952001ms GPU, 6.976113ms CPU, 2.41s total GPU, 2.42s total wall, 346x 
Pass: Batch: 6.949506ms GPU, 2.40s total GPU, 2.40s total wall, 346x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.044971ms GPU, 7.069055ms CPU, 2.56s total GPU, 2.58s total wall, 364x 
Pass: Batch: 7.042796ms GPU, 2.56s total GPU, 2.56s total wall, 364x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.354770ms GPU, 7.378960ms CPU, 2.53s total GPU, 2.55s total wall, 344x 
Pass: Batch: 7.352808ms GPU, 2.53s total GPU, 2.53s total wall, 344x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.793731ms GPU, 13.817987ms CPU, 6.51s total GPU, 6.53s total wall, 472x 
Pass: Batch: 13.793116ms GPU, 6.51s total GPU, 6.51s total wall, 472x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.961635ms GPU, 2.985800ms CPU, 1.74s total GPU, 1.76s total wall, 586x 
Pass: Batch: 2.969810ms GPU, 1.74s total GPU, 1.74s total wall, 586x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.219352ms GPU, 3.243546ms CPU, 2.21s total GPU, 2.25s total wall, 688x 
Pass: Batch: 3.225602ms GPU, 2.22s total GPU, 2.22s total wall, 688x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.832859ms GPU, 7.857002ms CPU, 3.78s total GPU, 3.80s total wall, 482x 
Pass: Batch: 7.825225ms GPU, 3.77s total GPU, 3.77s total wall, 482x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.834807ms GPU, 11.859276ms CPU, 6.79s total GPU, 6.82s total wall, 574x 
Pass: Batch: 11.839018ms GPU, 6.80s total GPU, 6.80s total wall, 574x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.667975ms GPU, 11.692491ms CPU, 7.19s total GPU, 7.22s total wall, 616x 
Pass: Batch: 11.678842ms GPU, 7.19s total GPU, 7.19s total wall, 616x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 26.585716ms GPU, 26.610350ms CPU, 14.99s total GPU, 15.02s total wall, 564x 
Pass: Batch: 26.582153ms GPU, 14.99s total GPU, 14.99s total wall, 564x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.393657ms GPU, 14.417973ms CPU, 11.26s total GPU, 11.29s total wall, 782x 
Pass: Batch: 14.407745ms GPU, 11.27s total GPU, 11.27s total wall, 782x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 23.039440ms GPU, 23.063929ms CPU, 13.13s total GPU, 13.16s total wall, 570x 
Pass: Batch: 23.036074ms GPU, 13.13s total GPU, 13.13s total wall, 570x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 17.932019ms GPU, 17.956261ms CPU, 9.47s total GPU, 9.49s total wall, 528x 
Pass: Batch: 17.933421ms GPU, 9.47s total GPU, 9.47s total wall, 528x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.947282ms GPU, 4.971540ms CPU, 3.48s total GPU, 3.52s total wall, 704x 
Pass: Batch: 4.961901ms GPU, 3.49s total GPU, 3.49s total wall, 704x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.584909ms GPU, 5.609127ms CPU, 2.18s total GPU, 2.20s total wall, 390x 
Pass: Batch: 5.590520ms GPU, 2.18s total GPU, 2.18s total wall, 390x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.963628ms GPU, 16.987846ms CPU, 8.72s total GPU, 8.74s total wall, 514x 
Pass: Batch: 16.958924ms GPU, 8.72s total GPU, 8.72s total wall, 514x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.998532ms GPU, 10.022808ms CPU, 4.44s total GPU, 4.46s total wall, 444x 
Pass: Batch: 9.997211ms GPU, 4.44s total GPU, 4.44s total wall, 444x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.297329ms GPU, 11.321883ms CPU, 5.85s total GPU, 5.88s total wall, 518x 
Pass: Batch: 11.299394ms GPU, 5.85s total GPU, 5.85s total wall, 518x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 62.305412ms GPU, 62.330594ms CPU, 15.02s total GPU, 15.03s total wall, 241x 
Pass: Batch: 62.276869ms GPU, 15.01s total GPU, 15.01s total wall, 241x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.287375ms GPU, 4.311703ms CPU, 2.38s total GPU, 2.40s total wall, 554x 
Pass: Batch: 4.304879ms GPU, 2.38s total GPU, 2.38s total wall, 554x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.677709ms GPU, 5.701790ms CPU, 2.15s total GPU, 2.16s total wall, 378x 
Pass: Batch: 5.668983ms GPU, 2.14s total GPU, 2.14s total wall, 378x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.808585ms GPU, 5.832673ms CPU, 2.38s total GPU, 2.40s total wall, 410x 
Pass: Batch: 5.806507ms GPU, 2.38s total GPU, 2.38s total wall, 410x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.727392ms GPU, 6.751905ms CPU, 4.35s total GPU, 4.37s total wall, 646x 
Pass: Batch: 6.738808ms GPU, 4.35s total GPU, 4.35s total wall, 646x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.938319ms GPU, 2.962469ms CPU, 1.55s total GPU, 1.57s total wall, 526x 
Pass: Batch: 2.947862ms GPU, 1.55s total GPU, 1.55s total wall, 526x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.120196ms GPU, 3.144479ms CPU, 1.97s total GPU, 2.00s total wall, 632x 
Pass: Batch: 3.124739ms GPU, 1.97s total GPU, 1.97s total wall, 632x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.701532ms GPU, 5.725831ms CPU, 2.65s total GPU, 2.67s total wall, 464x 
Pass: Batch: 5.707196ms GPU, 2.65s total GPU, 2.65s total wall, 464x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.419498ms GPU, 7.444015ms CPU, 5.02s total GPU, 5.05s total wall, 676x 
Pass: Batch: 7.426853ms GPU, 5.02s total GPU, 5.02s total wall, 676x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.429372ms GPU, 6.453824ms CPU, 3.60s total GPU, 3.63s total wall, 560x 
Pass: Batch: 6.429824ms GPU, 3.60s total GPU, 3.60s total wall, 560x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 17.240131ms GPU, 17.264952ms CPU, 13.38s total GPU, 13.41s total wall, 776x 
Pass: Batch: 17.261371ms GPU, 13.39s total GPU, 13.39s total wall, 776x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.916194ms GPU, 11.940590ms CPU, 8.65s total GPU, 8.68s total wall, 726x 
Pass: Batch: 11.924896ms GPU, 8.66s total GPU, 8.66s total wall, 726x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 14.841319ms GPU, 14.865834ms CPU, 10.21s total GPU, 10.24s total wall, 688x 
Pass: Batch: 14.852277ms GPU, 10.22s total GPU, 10.22s total wall, 688x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.654178ms GPU, 15.678423ms CPU, 8.52s total GPU, 8.54s total wall, 544x 
Pass: Batch: 15.647789ms GPU, 8.51s total GPU, 8.51s total wall, 544x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.906862ms GPU, 4.931197ms CPU, 2.41s total GPU, 2.44s total wall, 492x 
Pass: Batch: 4.914018ms GPU, 2.42s total GPU, 2.42s total wall, 492x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.483586ms GPU, 5.507901ms CPU, 2.28s total GPU, 2.30s total wall, 416x 
Pass: Batch: 5.491870ms GPU, 2.28s total GPU, 2.28s total wall, 416x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.357049ms GPU, 11.381723ms CPU, 6.72s total GPU, 6.75s total wall, 592x 
Pass: Batch: 11.351334ms GPU, 6.72s total GPU, 6.72s total wall, 592x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.763584ms GPU, 7.787835ms CPU, 4.47s total GPU, 4.50s total wall, 576x 
Pass: Batch: 7.776208ms GPU, 4.48s total GPU, 4.48s total wall, 576x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.029793ms GPU, 11.054436ms CPU, 7.26s total GPU, 7.29s total wall, 658x 
Pass: Batch: 11.035640ms GPU, 7.26s total GPU, 7.26s total wall, 658x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.000944ms GPU, 12.025326ms CPU, 7.90s total GPU, 7.93s total wall, 658x 
Pass: Batch: 12.005651ms GPU, 7.90s total GPU, 7.90s total wall, 658x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.961651ms GPU, 6.985615ms CPU, 2.62s total GPU, 2.63s total wall, 376x 
Pass: Batch: 6.953058ms GPU, 2.61s total GPU, 2.61s total wall, 376x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.975449ms GPU, 6.999582ms CPU, 3.07s total GPU, 3.09s total wall, 440x 
Pass: Batch: 6.974501ms GPU, 3.07s total GPU, 3.07s total wall, 440x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.319129ms GPU, 7.343227ms CPU, 2.53s total GPU, 2.55s total wall, 346x 
Pass: Batch: 7.316338ms GPU, 2.53s total GPU, 2.53s total wall, 346x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.866482ms GPU, 13.890783ms CPU, 6.99s total GPU, 7.01s total wall, 504x 
Pass: Batch: 13.866709ms GPU, 6.99s total GPU, 6.99s total wall, 504x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.969340ms GPU, 2.993437ms CPU, 1.81s total GPU, 1.84s total wall, 610x 
Pass: Batch: 2.981906ms GPU, 1.82s total GPU, 1.82s total wall, 610x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.226297ms GPU, 3.250521ms CPU, 1.21s total GPU, 1.23s total wall, 376x 
Pass: Batch: 3.232515ms GPU, 1.22s total GPU, 1.22s total wall, 376x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.824553ms GPU, 7.848803ms CPU, 2.85s total GPU, 2.86s total wall, 364x 
Pass: Batch: 7.813924ms GPU, 2.84s total GPU, 2.84s total wall, 364x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.863549ms GPU, 11.888064ms CPU, 7.33s total GPU, 7.36s total wall, 618x 
Pass: Batch: 11.872102ms GPU, 7.34s total GPU, 7.34s total wall, 618x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.713002ms GPU, 11.737483ms CPU, 8.25s total GPU, 8.28s total wall, 704x 
Pass: Batch: 11.721721ms GPU, 8.25s total GPU, 8.25s total wall, 704x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 26.483468ms GPU, 26.508027ms CPU, 14.99s total GPU, 15.02s total wall, 566x 
Pass: Batch: 26.496083ms GPU, 15.00s total GPU, 15.00s total wall, 566x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.420101ms GPU, 14.444449ms CPU, 8.80s total GPU, 8.82s total wall, 610x 
Pass: Batch: 14.452196ms GPU, 8.82s total GPU, 8.82s total wall, 610x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.350149ms GPU, 17.374555ms CPU, 13.46s total GPU, 13.50s total wall, 776x 
Pass: Batch: 17.354980ms GPU, 13.47s total GPU, 13.47s total wall, 776x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.849218ms GPU, 17.873575ms CPU, 10.78s total GPU, 10.81s total wall, 604x 
Pass: Batch: 17.845131ms GPU, 10.78s total GPU, 10.78s total wall, 604x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.947943ms GPU, 4.972153ms CPU, 1.84s total GPU, 1.86s total wall, 372x 
Pass: Batch: 4.955730ms GPU, 1.84s total GPU, 1.84s total wall, 372x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.578242ms GPU, 5.602454ms CPU, 2.72s total GPU, 2.74s total wall, 488x 
Pass: Batch: 5.585571ms GPU, 2.73s total GPU, 2.73s total wall, 488x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.941459ms GPU, 16.965866ms CPU, 7.96s total GPU, 7.98s total wall, 470x 
Pass: Batch: 16.939807ms GPU, 7.96s total GPU, 7.96s total wall, 470x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.010600ms GPU, 10.034880ms CPU, 4.20s total GPU, 4.22s total wall, 420x 
Pass: Batch: 10.009066ms GPU, 4.20s total GPU, 4.20s total wall, 420x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.264952ms GPU, 11.289561ms CPU, 6.74s total GPU, 6.76s total wall, 598x 
Pass: Batch: 11.269134ms GPU, 6.74s total GPU, 6.74s total wall, 598x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 61.856945ms GPU, 61.882214ms CPU, 15.03s total GPU, 15.04s total wall, 243x 
Pass: Batch: 61.857731ms GPU, 15.03s total GPU, 15.03s total wall, 243x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.226786ms GPU, 2.250646ms CPU, 0.68s total GPU, 0.69s total wall, 304x 
Pass: Batch: 2.235328ms GPU, 0.68s total GPU, 0.68s total wall, 304x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.225021ms GPU, 2.249038ms CPU, 0.68s total GPU, 0.69s total wall, 304x 
Pass: Batch: 2.238131ms GPU, 0.68s total GPU, 0.68s total wall, 304x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.333957ms GPU, 2.358002ms CPU, 1.12s total GPU, 1.15s total wall, 482x 
Pass: Batch: 2.340346ms GPU, 1.13s total GPU, 1.13s total wall, 482x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.343330ms GPU, 2.367442ms CPU, 1.07s total GPU, 1.09s total wall, 456x 
Pass: Batch: 2.349285ms GPU, 1.07s total GPU, 1.07s total wall, 456x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.101608ms GPU, 2.125528ms CPU, 0.40s total GPU, 0.40s total wall, 188x 
Pass: Batch: 2.113758ms GPU, 0.53s total GPU, 0.53s total wall, 249x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.120915ms GPU, 2.144876ms CPU, 0.98s total GPU, 1.00s total wall, 462x 
Pass: Batch: 2.123155ms GPU, 0.98s total GPU, 0.98s total wall, 462x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.181168ms GPU, 2.205190ms CPU, 0.66s total GPU, 0.67s total wall, 302x 
Pass: Batch: 2.192347ms GPU, 0.66s total GPU, 0.66s total wall, 302x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.803034ms GPU, 1.827045ms CPU, 1.18s total GPU, 1.21s total wall, 654x 
Pass: Batch: 1.806511ms GPU, 1.18s total GPU, 1.18s total wall, 654x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.793706ms GPU, 1.817769ms CPU, 0.66s total GPU, 0.68s total wall, 368x 
Pass: Batch: 1.790141ms GPU, 0.66s total GPU, 0.66s total wall, 368x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.889617ms GPU, 2.913632ms CPU, 1.20s total GPU, 1.22s total wall, 416x 
Pass: Batch: 2.894188ms GPU, 1.20s total GPU, 1.20s total wall, 416x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.240106ms GPU, 4.264000ms CPU, 1.59s total GPU, 1.61s total wall, 376x 
Pass: Batch: 4.241019ms GPU, 1.59s total GPU, 1.59s total wall, 376x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.624388ms GPU, 3.648322ms CPU, 1.23s total GPU, 1.24s total wall, 338x 
Pass: Batch: 3.626966ms GPU, 1.23s total GPU, 1.23s total wall, 338x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.424221ms GPU, 6.448317ms CPU, 1.93s total GPU, 1.94s total wall, 300x 
Pass: Batch: 6.423648ms GPU, 1.93s total GPU, 1.93s total wall, 300x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.575699ms GPU, 1.599771ms CPU, 0.63s total GPU, 0.65s total wall, 402x 
Pass: Batch: 1.582961ms GPU, 0.64s total GPU, 0.64s total wall, 402x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.402880ms GPU, 1.427415ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.397957ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.371270ms GPU, 1.395320ms CPU, 0.63s total GPU, 0.65s total wall, 460x 
Pass: Batch: 1.376203ms GPU, 0.63s total GPU, 0.63s total wall, 460x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.361920ms GPU, 1.386792ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.349127ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.422910ms GPU, 2.446961ms CPU, 1.34s total GPU, 1.36s total wall, 552x 
Pass: Batch: 2.422270ms GPU, 1.34s total GPU, 1.34s total wall, 552x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.622073ms GPU, 2.646224ms CPU, 1.26s total GPU, 1.29s total wall, 482x 
Pass: Batch: 2.628279ms GPU, 1.27s total GPU, 1.27s total wall, 482x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.435972ms GPU, 2.460100ms CPU, 0.89s total GPU, 0.90s total wall, 364x 
Pass: Batch: 2.436563ms GPU, 0.89s total GPU, 0.89s total wall, 364x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.439923ms GPU, 2.464028ms CPU, 1.57s total GPU, 1.60s total wall, 642x 
Pass: Batch: 2.443234ms GPU, 1.57s total GPU, 1.57s total wall, 642x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.515118ms GPU, 2.539336ms CPU, 1.39s total GPU, 1.41s total wall, 552x 
Pass: Batch: 2.517994ms GPU, 1.39s total GPU, 1.39s total wall, 552x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.138703ms GPU, 4.162650ms CPU, 1.51s total GPU, 1.53s total wall, 366x 
Pass: Batch: 4.138099ms GPU, 1.51s total GPU, 1.51s total wall, 366x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.302982ms GPU, 2.327110ms CPU, 1.20s total GPU, 1.22s total wall, 520x 
Pass: Batch: 2.309746ms GPU, 1.20s total GPU, 1.20s total wall, 520x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.306903ms GPU, 2.330987ms CPU, 0.70s total GPU, 0.71s total wall, 304x 
Pass: Batch: 2.313176ms GPU, 0.70s total GPU, 0.70s total wall, 304x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.942351ms GPU, 3.966398ms CPU, 1.49s total GPU, 1.51s total wall, 378x 
Pass: Batch: 3.932309ms GPU, 1.49s total GPU, 1.49s total wall, 378x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.190840ms GPU, 5.214864ms CPU, 1.64s total GPU, 1.65s total wall, 316x 
Pass: Batch: 5.191758ms GPU, 1.64s total GPU, 1.64s total wall, 316x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.121816ms GPU, 5.145863ms CPU, 1.58s total GPU, 1.59s total wall, 308x 
Pass: Batch: 5.118411ms GPU, 1.58s total GPU, 1.58s total wall, 308x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.934958ms GPU, 5.959027ms CPU, 4.45s total GPU, 4.48s total wall, 750x 
Pass: Batch: 5.938617ms GPU, 4.45s total GPU, 4.45s total wall, 750x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.488083ms GPU, 4.512222ms CPU, 1.39s total GPU, 1.41s total wall, 310x 
Pass: Batch: 4.483852ms GPU, 1.39s total GPU, 1.39s total wall, 310x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.145134ms GPU, 5.169125ms CPU, 1.59s total GPU, 1.61s total wall, 310x 
Pass: Batch: 5.144272ms GPU, 1.59s total GPU, 1.59s total wall, 310x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.126718ms GPU, 7.150953ms CPU, 2.45s total GPU, 2.47s total wall, 344x 
Pass: Batch: 7.136313ms GPU, 2.45s total GPU, 2.45s total wall, 344x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.688731ms GPU, 1.712790ms CPU, 0.52s total GPU, 0.54s total wall, 310x 
Pass: Batch: 1.701039ms GPU, 0.53s total GPU, 0.53s total wall, 310x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.371952ms GPU, 1.396134ms CPU, 0.38s total GPU, 0.39s total wall, 276x 
Pass: Batch: 1.381043ms GPU, 0.53s total GPU, 0.53s total wall, 381x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.835749ms GPU, 3.859664ms CPU, 1.57s total GPU, 1.59s total wall, 410x 
Pass: Batch: 3.827238ms GPU, 1.57s total GPU, 1.57s total wall, 410x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.737612ms GPU, 3.761595ms CPU, 1.34s total GPU, 1.35s total wall, 358x 
Pass: Batch: 3.734722ms GPU, 1.34s total GPU, 1.34s total wall, 358x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.652775ms GPU, 2.676895ms CPU, 1.30s total GPU, 1.32s total wall, 490x 
Pass: Batch: 2.653015ms GPU, 1.30s total GPU, 1.30s total wall, 490x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 13.745320ms GPU, 13.769557ms CPU, 6.30s total GPU, 6.32s total wall, 458x 
Pass: Batch: 13.752837ms GPU, 6.30s total GPU, 6.30s total wall, 458x
```

# Benchmark Results

## bench_add

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 528482304 |    368x |   2.191 ms | 0.04% |   2.167 ms | 0.03% | 243.848G |    368x |   2.165 ms |        0 ULP |
|              DF64_48b | 528482304 |    378x | 685.732 us | 1.60% | 661.905 us | 1.66% | 798.426G |    793x | 673.170 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 528482304 |    360x | 387.691 us | 1.47% | 364.129 us | 1.55% |   1.451T |   1439x | 368.241 us | rel 8.22e-15 |
|              TF72_72b | 528482304 |    526x |   1.484 ms | 1.56% |   1.460 ms | 1.58% | 361.951G |    526x |   1.464 ms | rel 4.54e-15 |
|             uFP64_61b | 528482304 |    334x |   1.241 ms | 1.28% |   1.217 ms | 1.29% | 434.122G |    435x |   1.202 ms | rel 4.54e-15 |
|        uFP64_DualPipe | 528482304 |    302x | 927.654 us | 0.09% | 903.874 us | 0.06% | 584.686G |    579x | 908.905 us |       finite |
|           uFP64_Exact | 528482304 |    416x |   1.633 ms | 1.18% |   1.609 ms | 1.19% | 328.518G |    416x |   1.609 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    312x |   1.630 ms | 0.46% |   1.606 ms | 0.47% | 329.113G |    326x |   1.624 ms |        0 ULP |
|             SoftFloat | 528482304 |    418x |   3.434 ms | 0.56% |   3.410 ms | 0.56% | 154.988G |    418x |   3.399 ms |        0 ULP |
|          Mesa_float64 | 528482304 |    466x |   4.137 ms | 0.14% |   4.114 ms | 0.14% | 128.471G |    466x |   4.112 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 396361728 |    344x | 840.172 us | 0.77% | 816.414 us | 0.78% | 485.491G |    637x | 824.749 us |       finite |
|             BFP64_58b | 528482304 |    340x | 146.110 us | 0.52% | 122.676 us | 0.48% |   4.308T |  12435x | 119.167 us |       finite |
|      CCCL_fp64emu_mid | 528482304 |    242x |   2.386 ms | 0.03% |   2.362 ms | 0.02% | 223.723G |    242x |   2.375 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 528482304 |    544x |   4.008 ms | 0.27% |   3.985 ms | 0.27% | 132.630G |    544x |   3.990 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 528482304 |    326x |   1.905 ms | 0.25% |   1.881 ms | 0.25% | 280.938G |    326x |   1.879 ms | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 528482304 |    286x |   2.636 ms | 0.11% |   2.612 ms | 0.11% | 202.326G |    286x |   2.609 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 528482304 |    520x |   2.192 ms | 0.08% |   2.168 ms | 0.08% | 243.722G |    520x |   2.167 ms |        0 ULP |
|              DF64_48b | 528482304 |    478x | 281.225 us | 0.50% | 257.806 us | 0.49% |   2.050T |   1999x | 262.762 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid | 528482304 |    306x | 287.081 us | 1.34% | 263.168 us | 1.44% |   2.008T |   1910x | 269.806 us | rel 1.18e-13 |
|              TF72_72b | 528482304 |    310x |   1.700 ms | 0.99% |   1.675 ms | 1.00% | 315.449G |    313x |   1.702 ms | rel 1.33e-15 |
|         TF64_Anchored | 528482304 |    416x | 873.112 us | 0.66% | 849.078 us | 0.66% | 622.419G |    617x | 849.800 us | rel 1.33e-15 |
|         TF64_DualPipe | 346816512 |    448x | 479.037 us | 0.45% | 455.266 us | 0.45% | 761.788G |   1142x | 460.334 us |       finite |
|             uFP64_61b | 528482304 |    378x | 713.198 us | 1.23% | 689.434 us | 1.25% | 766.545G |    763x | 688.081 us | rel 2.22e-15 |
|        uFP64_DualPipe | 528482304 |    372x | 600.092 us | 0.39% | 576.278 us | 0.38% | 917.062G |    901x | 578.296 us |       finite |
|           uFP64_Exact | 528482304 |    580x |   1.408 ms | 0.50% |   1.384 ms | 0.51% | 381.774G |    580x |   1.390 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    318x |   1.428 ms | 0.53% |   1.404 ms | 0.53% | 376.503G |    372x |   1.412 ms |        0 ULP |
|             SoftFloat | 528482304 |    324x |   3.022 ms | 0.35% |   2.998 ms | 0.35% | 176.292G |    324x |   3.003 ms |        0 ULP |
|          Mesa_float64 | 528482304 |    324x |   3.567 ms | 0.27% |   3.543 ms | 0.27% | 149.144G |    324x |   3.546 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 396361728 |    544x | 736.884 us | 0.73% | 713.060 us | 0.74% | 555.860G |    729x | 718.446 us |       finite |
|             BFP64_58b | 528482304 |    606x | 518.118 us | 0.47% | 494.319 us | 0.48% |   1.069T |   1057x | 501.285 us |       finite |
|        BFP64_DualPipe | 792723456 |    358x | 628.789 us | 0.90% | 605.201 us | 0.92% |   1.310T |    866x | 595.636 us |       finite |
|      CCCL_fp64emu_mid | 528482304 |    332x |   1.307 ms | 0.94% |   1.283 ms | 0.96% | 412.009G |    410x |   1.294 ms | rel 3.09e-14 |
|     CCCL_fp64emu_high | 528482304 |    804x |   3.194 ms | 0.56% |   3.170 ms | 0.57% | 166.694G |    804x |   3.174 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 528482304 |    372x | 721.916 us | 0.66% | 698.148 us | 0.67% | 756.977G |    745x | 708.119 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high | 528482304 |    314x |   1.443 ms | 0.68% |   1.419 ms | 0.69% | 372.449G |    370x |   1.418 ms | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA A40

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 |  528482304 |    602x |   2.197 ms | 0.48% |   2.173 ms | 0.48% | 243.179G |    602x |   2.167 ms |        0 ULP |
|          DF64_Kouya26_48b |  528482304 |    484x | 619.173 us | 1.74% | 595.412 us | 1.79% | 887.591G |    860x | 604.654 us | rel 6.59e-14 |
|              DF64_Opt_48b |  528482304 |    490x | 587.074 us | 0.72% | 563.229 us | 0.75% | 938.308G |    934x | 562.001 us | rel 8.89e-14 |
|             DF64_Lazy_48b |  528482304 |    330x | 372.719 us | 0.86% | 348.452 us | 0.85% |   1.517T |   1494x | 355.218 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid |  528482304 |    386x | 539.946 us | 0.72% | 515.932 us | 0.73% |   1.024T |   1007x | 522.762 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low |  528482304 |    584x | 498.339 us | 0.53% | 474.333 us | 0.52% |   1.114T |   1088x | 473.231 us | rel 4.06e-13 |
|          TF72_Kouya26_72b |  528482304 |    304x |   2.531 ms | 0.65% |   2.506 ms | 0.64% | 210.869G |    304x |   2.487 ms | rel 8.68e-16 |
|                 uFP64_61b |  528482304 |    792x |   1.921 ms | 0.77% |   1.897 ms | 0.78% | 278.613G |    792x |   1.897 ms | rel 1.08e-15 |
|            uFP64_DualPipe |  660602880 |    310x |   1.493 ms | 0.69% |   1.469 ms | 0.70% | 449.663G |    358x |   1.470 ms |       finite |
|               uFP64_Exact |  528482304 |    558x |   2.680 ms | 0.44% |   2.656 ms | 0.44% | 198.994G |    558x |   2.660 ms |        0 ULP |
|        uFP64_Exact_Native |  528482304 |    452x |   2.687 ms | 0.44% |   2.663 ms | 0.45% | 198.440G |    452x |   2.668 ms |        0 ULP |
|                 SoftFloat |  528482304 |    414x |   5.556 ms | 0.49% |   5.532 ms | 0.49% |  95.526G |    414x |   5.536 ms |        0 ULP |
|      uFP64_Exact_DualPipe |  528482304 |    312x |   1.381 ms | 1.04% |   1.357 ms | 1.05% | 389.577G |    387x |   1.358 ms |       finite |
|        BFP64_SplitAcc_58b |  528482304 |    384x | 501.486 us | 1.11% | 477.838 us | 1.12% |   1.106T |   1098x | 477.533 us |       finite |
|            BFP64_DualPipe | 1189085184 |    514x |   1.002 ms | 0.61% | 978.333 us | 0.62% |   1.215T |    535x | 978.944 us |       finite |
|            TC_FP64_MMA_S8 |  528482304 |    436x | 259.400 us | 0.88% | 235.788 us | 0.90% |   2.241T |   2177x | 231.019 us |       finite |
|             Ozaki2_CRT_S8 | 2113929216 |    214x | 258.503 us | 0.22% | 235.033 us | 0.22% |   8.994T |   2196x | 232.832 us |       finite |
|           Ozaki2_DualPipe | 1085865984 |     94x | 152.650 us | 0.46% | 129.123 us | 0.23% |   8.410T |   3953x | 126.885 us |       finite |
|     TriPipe_TC_BFP_Native | 1321205760 |    350x | 846.609 us | 0.08% | 822.942 us | 0.07% |   1.605T |    629x | 820.624 us |       finite |
|      CCCL_fp64emu_mid_mad |  528482304 |    534x |   4.736 ms | 0.45% |   4.712 ms | 0.45% | 112.153G |    534x |   4.716 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma |  528482304 |    356x |   7.406 ms | 0.39% |   7.382 ms | 0.39% |  71.590G |    356x |   7.392 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad |  528482304 |    358x |   2.677 ms | 0.41% |   2.653 ms | 0.41% | 199.201G |    358x |   2.654 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  528482304 |    468x |   5.248 ms | 0.37% |   5.224 ms | 0.37% | 101.170G |    468x |   5.229 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  528482304 |   2845x |   5.253 ms | 0.40% |   5.229 ms | 0.40% | 101.072G |   2845x |   5.236 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA A40

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 132120576 |    328x |   4.081 ms | 0.44% |   4.058 ms | 0.44% |  32.561G |    328x |   4.049 ms |        0 ULP |
|  sqrt |          Native_FP64 | 132120576 |    510x |   4.088 ms | 0.11% |   4.064 ms | 0.11% |  32.511G |    510x |   4.062 ms |        0 ULP |
| rsqrt |          Native_FP64 | 132120576 |    300x |   2.644 ms | 0.06% |   2.620 ms | 0.06% |  50.431G |    300x |   2.617 ms |        0 ULP |
|   div |         DF64_Opt_48b | 132120576 |    372x | 170.816 us | 0.44% | 147.481 us | 0.31% | 895.847G |   3449x | 152.298 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 132120576 |    640x | 172.480 us | 1.58% | 148.794 us | 1.75% | 887.945G |   3496x | 151.216 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 132120576 |     10x | 401.359 us | 0.35% | 376.832 us | 0.00% | 350.609G |   4143x | 351.973 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 132120576 |    338x | 358.633 us | 0.36% | 335.118 us | 0.31% | 394.251G |   1552x | 338.116 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 132120576 |    316x | 728.288 us | 0.24% | 704.554 us | 0.24% | 187.524G |    742x | 711.306 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 132120576 |    704x | 474.053 us | 0.47% | 450.336 us | 0.46% | 293.382G |   1152x | 455.836 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 132120576 |    310x | 477.125 us | 0.42% | 453.437 us | 0.40% | 291.376G |   1149x | 456.667 us |        0 ULP |
|   div |       uFP64_DualPipe |  74317824 |    720x | 395.867 us | 0.63% | 372.065 us | 0.65% | 199.744G |   1381x | 373.595 us |       finite |
|   div |          uFP64_Exact | 132120576 |    330x | 935.941 us | 0.07% | 911.866 us | 0.06% | 144.890G |    574x | 922.417 us |        0 ULP |
|  sqrt |          uFP64_Exact | 132120576 |     10x | 664.304 us | 0.12% | 640.000 us | 0.00% | 206.438G |    817x | 637.673 us |        0 ULP |
| rsqrt |          uFP64_Exact | 132120576 |    366x | 506.263 us | 1.29% | 482.561 us | 1.32% | 273.790G |   1086x | 483.325 us |        0 ULP |
|   div |   uFP64_Exact_Native | 132120576 |    576x | 941.490 us | 0.65% | 917.476 us | 0.66% | 144.004G |    576x | 918.756 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 132120576 |     10x | 664.758 us | 0.15% | 640.000 us | 0.00% | 206.438G |    817x | 642.577 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 132120576 |    316x | 505.047 us | 1.05% | 481.413 us | 1.07% | 274.443G |   1088x | 480.811 us |        0 ULP |
|   div |            SoftFloat | 132120576 |    676x |   1.700 ms | 0.61% |   1.676 ms | 0.61% |  78.841G |    676x |   1.680 ms |        0 ULP |
|  sqrt |            SoftFloat | 132120576 |    314x |   1.358 ms | 0.50% |   1.334 ms | 0.50% |  99.026G |    395x |   1.335 ms |        0 ULP |
|  sqrt |         Mesa_float64 | 132120576 |    688x |   2.575 ms | 0.76% |   2.551 ms | 0.76% |  51.787G |    688x |   2.567 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe |  78446592 |    398x | 503.396 us | 0.98% | 479.516 us | 1.01% | 163.596G |   1079x | 488.109 us |       finite |
|   div |    CCCL_fp64emu_high | 132120576 |    388x |   1.786 ms | 0.81% |   1.762 ms | 0.82% |  74.995G |    388x |   1.766 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 132120576 |    176x |   1.723 ms | 0.46% |   1.699 ms | 0.46% |  77.769G |    309x |   1.709 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 132120576 |    496x |   3.481 ms | 0.30% |   3.457 ms | 0.30% |  38.218G |    496x |   3.463 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 132120576 |    304x |   1.639 ms | 0.56% |   1.615 ms | 0.56% |  81.788G |    321x |   1.621 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 132120576 |    360x |   1.517 ms | 0.43% |   1.493 ms | 0.43% |  88.518G |    360x |   1.497 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 132120576 |    422x |   2.989 ms | 0.41% |   2.965 ms | 0.41% |  44.567G |    422x |   2.969 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA A40

|  Op   | Domain |       Method       |   Ops    | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU |    Verify    |    SlowPath     |
|-------|--------|--------------------|----------|---------|-----------|-------|-----------|-------|---------|---------|-----------|--------------|-----------------|
|   log | Narrow |        Native_FP64 | 66060288 |    302x |  8.187 ms | 0.50% |  8.164 ms | 0.50% |  8.092G |    302x |  8.149 ms |        0 ULP |               - |
|  log2 | Narrow |        Native_FP64 | 66060288 |    310x |  8.715 ms | 0.01% |  8.692 ms | 0.01% |  7.601G |    310x |  8.690 ms |        0 ULP |               - |
| log10 | Narrow |        Native_FP64 | 66060288 |    462x |  8.715 ms | 0.01% |  8.692 ms | 0.01% |  7.600G |    462x |  8.690 ms |        0 ULP |               - |
| log1p | Narrow |        Native_FP64 | 66060288 |    314x | 14.106 ms | 0.01% | 14.082 ms | 0.01% |  4.691G |    314x | 14.080 ms |        0 ULP |               - |
|   exp | Narrow |        Native_FP64 | 66060288 |    310x |  4.335 ms | 0.01% |  4.311 ms | 0.01% | 15.323G |    310x |  4.309 ms |        0 ULP |               - |
|  exp2 | Narrow |        Native_FP64 | 66060288 |    408x |  4.602 ms | 0.02% |  4.578 ms | 0.01% | 14.429G |    408x |  4.576 ms |        0 ULP |               - |
| expm1 | Narrow |        Native_FP64 | 66060288 |    334x |  5.335 ms | 0.01% |  5.311 ms | 0.01% | 12.439G |    334x |  5.309 ms |        0 ULP |               - |
|   sin | Narrow |        Native_FP64 | 66060288 |    354x |  4.966 ms | 0.02% |  4.942 ms | 0.02% | 13.367G |    354x |  4.940 ms |        0 ULP |               - |
|   cos | Narrow |        Native_FP64 | 66060288 |    326x |  4.954 ms | 0.02% |  4.931 ms | 0.02% | 13.397G |    326x |  4.929 ms |        0 ULP |               - |
|   tan | Narrow |        Native_FP64 | 66060288 |    518x |  6.965 ms | 0.01% |  6.941 ms | 0.01% |  9.517G |    518x |  6.939 ms |        0 ULP |               - |
|  atan | Narrow |        Native_FP64 | 66060288 |    316x |  6.715 ms | 0.01% |  6.691 ms | 0.01% |  9.873G |    316x |  6.689 ms |        0 ULP |               - |
| atan2 | Narrow |        Native_FP64 | 66060288 |    362x | 10.070 ms | 0.01% | 10.046 ms | 0.01% |  6.576G |    362x | 10.044 ms |        0 ULP |               - |
|   pow | Narrow |        Native_FP64 | 66060288 |    308x | 22.679 ms | 0.00% | 22.655 ms | 0.00% |  2.916G |    308x | 22.652 ms |        0 ULP |               - |
|  cbrt | Narrow |        Native_FP64 | 66060288 |    340x |  4.151 ms | 0.01% |  4.128 ms | 0.01% | 16.005G |    340x |  4.125 ms |        0 ULP |               - |
| hypot | Narrow |        Native_FP64 | 66060288 |    426x |  4.011 ms | 0.03% |  3.988 ms | 0.01% | 16.566G |    426x |  3.986 ms |        0 ULP |               - |
|  sinh | Narrow |        Native_FP64 | 66060288 |    424x |  2.680 ms | 0.02% |  2.656 ms | 0.01% | 24.870G |    424x |  2.654 ms |        0 ULP |               - |
|  cosh | Narrow |        Native_FP64 | 66060288 |    312x |  5.854 ms | 0.02% |  5.831 ms | 0.01% | 11.330G |    312x |  5.829 ms |        0 ULP |               - |
|  tanh | Narrow |        Native_FP64 | 66060288 |    404x | 10.050 ms | 0.01% | 10.026 ms | 0.01% |  6.589G |    404x | 10.024 ms |        0 ULP |               - |
|  erfc | Narrow |        Native_FP64 | 66060288 |    336x | 16.589 ms | 0.01% | 16.565 ms | 0.00% |  3.988G |    336x | 16.563 ms |        0 ULP |               - |
|   log |   Wide |        Native_FP64 | 66060288 |    402x |  8.466 ms | 0.01% |  8.442 ms | 0.01% |  7.825G |    402x |  8.441 ms |        0 ULP |               - |
|  log2 |   Wide |        Native_FP64 | 66060288 |    328x |  9.008 ms | 0.01% |  8.984 ms | 0.01% |  7.353G |    328x |  8.983 ms |        0 ULP |               - |
| log10 |   Wide |        Native_FP64 | 66060288 |    390x |  9.008 ms | 0.01% |  8.984 ms | 0.01% |  7.353G |    390x |  8.983 ms |        0 ULP |               - |
| log1p |   Wide |        Native_FP64 | 66060288 |    300x | 14.429 ms | 0.01% | 14.405 ms | 0.00% |  4.586G |    300x | 14.404 ms |        0 ULP |               - |
|   exp |   Wide |        Native_FP64 | 66060288 |    378x |  4.615 ms | 0.02% |  4.591 ms | 0.01% | 14.388G |    378x |  4.590 ms |        0 ULP |               - |
|  exp2 |   Wide |        Native_FP64 | 66060288 |     10x |  4.882 ms | 0.01% |  4.858 ms | 0.00% | 13.599G |    108x |  4.857 ms |        0 ULP |               - |
| expm1 |   Wide |        Native_FP64 | 66060288 |    108x |  6.167 ms | 0.01% |  6.143 ms | 0.01% | 10.754G |    108x |  6.142 ms |        0 ULP |               - |
|   sin |   Wide |        Native_FP64 | 66060288 |    356x |  5.306 ms | 0.02% |  5.282 ms | 0.02% | 12.507G |    356x |  5.281 ms |        0 ULP |               - |
|   cos |   Wide |        Native_FP64 | 66060288 |    304x |  5.307 ms | 0.02% |  5.283 ms | 0.02% | 12.503G |    304x |  5.282 ms |        0 ULP |               - |
|   tan |   Wide |        Native_FP64 | 66060288 |    332x |  9.117 ms | 0.08% |  9.093 ms | 0.08% |  7.265G |    332x |  9.092 ms |        0 ULP |               - |
|  atan |   Wide |        Native_FP64 | 66060288 |    426x |  8.010 ms | 0.01% |  7.986 ms | 0.01% |  8.272G |    426x |  7.985 ms |        0 ULP |               - |
| atan2 |   Wide |        Native_FP64 | 66060288 |    372x | 10.364 ms | 0.01% | 10.340 ms | 0.01% |  6.389G |    372x | 10.339 ms |        0 ULP |               - |
|   pow |   Wide |        Native_FP64 | 66060288 |    322x | 22.971 ms | 0.00% | 22.947 ms | 0.00% |  2.879G |    322x | 22.945 ms |        0 ULP |               - |
|  cbrt |   Wide |        Native_FP64 | 66060288 |    308x |  4.445 ms | 0.02% |  4.421 ms | 0.01% | 14.941G |    308x |  4.420 ms |        0 ULP |               - |
| hypot |   Wide |        Native_FP64 | 66060288 |    318x |  4.296 ms | 0.02% |  4.272 ms | 0.01% | 15.464G |    318x |  4.271 ms |        0 ULP |               - |
|  sinh |   Wide |        Native_FP64 | 66060288 |    348x | 10.776 ms | 0.01% | 10.752 ms | 0.00% |  6.144G |    348x | 10.751 ms |        0 ULP |               - |
|  cosh |   Wide |        Native_FP64 | 66060288 |    302x |  6.140 ms | 0.01% |  6.116 ms | 0.01% | 10.801G |    302x |  6.115 ms |        0 ULP |               - |
|  tanh |   Wide |        Native_FP64 | 66060288 |    440x | 10.354 ms | 0.01% | 10.330 ms | 0.00% |  6.395G |    440x | 10.329 ms |        0 ULP |               - |
|  erfc |   Wide |        Native_FP64 | 66060288 |    302x | 16.881 ms | 0.00% | 16.857 ms | 0.00% |  3.919G |    302x | 16.855 ms |        0 ULP |               - |
|   log | Narrow |        uFP64_Exact | 66060288 |    500x |  4.191 ms | 0.71% |  4.167 ms | 0.71% | 15.855G |    500x |  4.196 ms | rel 1.54e-16 |   0.0008% (528) |
|  log2 | Narrow |        uFP64_Exact | 66060288 |    372x |  5.603 ms | 0.31% |  5.580 ms | 0.31% | 11.840G |    372x |  5.572 ms | rel 4.11e-16 |   0.0008% (518) |
| log10 | Narrow |        uFP64_Exact | 66060288 |    528x |  5.864 ms | 0.14% |  5.840 ms | 0.14% | 11.311G |    528x |  5.839 ms | rel 3.50e-16 |   0.0007% (474) |
| log1p | Narrow |        uFP64_Exact | 66060288 |    456x |  9.265 ms | 0.20% |  9.241 ms | 0.20% |  7.148G |    456x |  9.240 ms | rel 2.87e-16 |  0.0121% (7978) |
|   exp | Narrow |        uFP64_Exact | 66060288 |    624x |  2.925 ms | 0.78% |  2.901 ms | 0.78% | 22.773G |    624x |  2.912 ms | rel 2.70e-16 |   0.0008% (531) |
|  exp2 | Narrow |        uFP64_Exact | 66060288 |    542x |  3.114 ms | 0.49% |  3.090 ms | 0.50% | 21.378G |    542x |  3.100 ms | rel 3.17e-16 |   0.0008% (531) |
| expm1 | Narrow |        uFP64_Exact | 66060288 |    514x |  5.700 ms | 0.63% |  5.676 ms | 0.63% | 11.638G |    514x |  5.684 ms | rel 3.48e-16 |  0.0120% (7929) |
|   sin | Narrow |        uFP64_Exact | 66060288 |    676x |  7.376 ms | 0.82% |  7.351 ms | 0.82% |  8.986G |    676x |  7.367 ms | rel 2.38e-16 | 0.0487% (32159) |
|   cos | Narrow |        uFP64_Exact | 66060288 |    622x |  6.666 ms | 0.70% |  6.642 ms | 0.71% |  9.946G |    622x |  6.661 ms | rel 2.58e-16 | 0.0492% (32524) |
|   tan | Narrow |        uFP64_Exact | 66060288 |    840x | 17.450 ms | 0.62% | 17.426 ms | 0.62% |  3.791G |    840x | 17.457 ms | rel 2.04e-16 | 0.0972% (64201) |
|  atan | Narrow |        uFP64_Exact | 66060288 |    676x | 11.905 ms | 0.55% | 11.880 ms | 0.55% |  5.561G |    676x | 11.890 ms | rel 2.47e-16 |  0.0121% (8016) |
| atan2 | Narrow |        uFP64_Exact | 66060288 |    692x | 14.839 ms | 0.49% | 14.815 ms | 0.49% |  4.459G |    692x | 14.821 ms | rel 3.14e-16 |  0.0121% (7991) |
|   pow | Narrow |        uFP64_Exact | 66060288 |    478x | 15.668 ms | 0.23% | 15.644 ms | 0.23% |  4.223G |    478x | 15.639 ms | rel 2.99e-16 |  0.0062% (4103) |
|  cbrt | Narrow |        uFP64_Exact | 66060288 |    520x |  4.902 ms | 0.67% |  4.878 ms | 0.67% | 13.543G |    520x |  4.888 ms |        0 ULP |   0.0008% (518) |
| hypot | Narrow |        uFP64_Exact | 66060288 |    442x |  5.501 ms | 0.48% |  5.476 ms | 0.48% | 12.063G |    442x |  5.481 ms | rel 2.59e-16 |   0.0008% (534) |
|  sinh | Narrow |        uFP64_Exact | 66060288 |    586x | 11.371 ms | 0.50% | 11.346 ms | 0.50% |  5.822G |    586x | 11.361 ms | rel 4.19e-16 | 0.0487% (32146) |
|  cosh | Narrow |        uFP64_Exact | 66060288 |    656x |  7.816 ms | 0.55% |  7.792 ms | 0.55% |  8.478G |    656x |  7.799 ms | rel 3.91e-16 |   0.0015% (986) |
|  tanh | Narrow |        uFP64_Exact | 66060288 |    638x | 11.031 ms | 0.65% | 11.006 ms | 0.65% |  6.002G |    638x | 11.006 ms | rel 2.49e-16 | 0.0245% (16152) |
|  erfc | Narrow |        uFP64_Exact | 66060288 |    442x | 16.377 ms | 0.21% | 16.352 ms | 0.21% |  4.040G |    442x | 16.345 ms | rel 2.34e-16 |  0.0029% (1935) |
|   log |   Wide |        uFP64_Exact | 66060288 |    346x |  6.976 ms | 0.12% |  6.952 ms | 0.12% |  9.502G |    346x |  6.950 ms |        0 ULP |   0.0008% (525) |
|  log2 |   Wide |        uFP64_Exact | 66060288 |    364x |  7.069 ms | 0.10% |  7.045 ms | 0.10% |  9.377G |    364x |  7.043 ms | rel 2.50e-14 |   0.0006% (422) |
| log10 |   Wide |        uFP64_Exact | 66060288 |    344x |  7.379 ms | 0.10% |  7.355 ms | 0.10% |  8.982G |    344x |  7.353 ms | rel 2.68e-14 |   0.0010% (669) |
| log1p |   Wide |        uFP64_Exact | 66060288 |    472x | 13.818 ms | 0.16% | 13.794 ms | 0.16% |  4.789G |    472x | 13.793 ms |        0 ULP |  0.0119% (7873) |
|   exp |   Wide |        uFP64_Exact | 66060288 |    586x |  2.986 ms | 0.65% |  2.962 ms | 0.65% | 22.305G |    586x |  2.970 ms | rel 1.98e-16 |   0.0007% (475) |
|  exp2 |   Wide |        uFP64_Exact | 66060288 |    688x |  3.244 ms | 0.93% |  3.219 ms | 0.94% | 20.520G |    688x |  3.226 ms | rel 2.03e-16 |   0.0007% (475) |
| expm1 |   Wide |        uFP64_Exact | 66060288 |    482x |  7.857 ms | 0.32% |  7.833 ms | 0.31% |  8.434G |    482x |  7.825 ms | rel 1.98e-16 |  0.0060% (3987) |
|   sin |   Wide |        uFP64_Exact | 66060288 |    574x | 11.859 ms | 0.55% | 11.835 ms | 0.55% |  5.582G |    574x | 11.839 ms | rel 1.32e-15 | 0.0483% (31924) |
|   cos |   Wide |        uFP64_Exact | 66060288 |    616x | 11.692 ms | 0.38% | 11.668 ms | 0.38% |  5.662G |    616x | 11.679 ms | rel 2.84e-16 | 0.0498% (32891) |
|   tan |   Wide |        uFP64_Exact | 66060288 |    564x | 26.610 ms | 0.30% | 26.586 ms | 0.30% |  2.485G |    564x | 26.582 ms | rel 2.93e-16 | 0.0985% (65080) |
|  atan |   Wide |        uFP64_Exact | 66060288 |    782x | 14.418 ms | 0.56% | 14.394 ms | 0.56% |  4.590G |    782x | 14.408 ms | rel 8.48e-16 |  0.0123% (8096) |
| atan2 |   Wide |        uFP64_Exact | 66060288 |    570x | 23.064 ms | 0.19% | 23.039 ms | 0.19% |  2.867G |    570x | 23.036 ms | rel 6.53e-16 |  0.0120% (7912) |
|   pow |   Wide |        uFP64_Exact | 66060288 |    528x | 17.956 ms | 0.19% | 17.932 ms | 0.19% |  3.684G |    528x | 17.933 ms | rel 3.90e-16 |  0.0063% (4161) |
|  cbrt |   Wide |        uFP64_Exact | 66060288 |    704x |  4.972 ms | 0.53% |  4.947 ms | 0.54% | 13.353G |    704x |  4.962 ms |        0 ULP |   0.0008% (524) |
| hypot |   Wide |        uFP64_Exact | 66060288 |    390x |  5.609 ms | 0.45% |  5.585 ms | 0.45% | 11.828G |    390x |  5.591 ms | rel 2.24e-16 |   0.0007% (480) |
|  sinh |   Wide |        uFP64_Exact | 66060288 |    514x | 16.988 ms | 0.22% | 16.964 ms | 0.22% |  3.894G |    514x | 16.959 ms | rel 4.23e-16 | 0.0244% (16101) |
|  cosh |   Wide |        uFP64_Exact | 66060288 |    444x | 10.023 ms | 0.17% |  9.999 ms | 0.17% |  6.607G |    444x |  9.997 ms | rel 2.10e-16 |   0.0012% (813) |
|  tanh |   Wide |        uFP64_Exact | 66060288 |    518x | 11.322 ms | 0.55% | 11.297 ms | 0.55% |  5.847G |    518x | 11.299 ms | rel 6.44e-16 | 0.0239% (15788) |
|  erfc |   Wide |        uFP64_Exact | 66060288 |    241x | 62.331 ms | 0.34% | 62.305 ms | 0.34% |  1.060G |    241x | 62.277 ms | rel 3.59e-16 |  0.0032% (2095) |
|   log | Narrow | uFP64_Exact_Native | 66060288 |    554x |  4.312 ms | 0.76% |  4.287 ms | 0.76% | 15.408G |    554x |  4.305 ms | rel 1.54e-16 |   0.0008% (528) |
|  log2 | Narrow | uFP64_Exact_Native | 66060288 |    378x |  5.702 ms | 0.37% |  5.678 ms | 0.38% | 11.635G |    378x |  5.669 ms | rel 4.11e-16 |   0.0008% (518) |
| log10 | Narrow | uFP64_Exact_Native | 66060288 |    410x |  5.833 ms | 0.14% |  5.809 ms | 0.14% | 11.373G |    410x |  5.807 ms | rel 3.50e-16 |   0.0007% (474) |
| log1p | Narrow | uFP64_Exact_Native | 66060288 |    646x |  6.752 ms | 0.78% |  6.727 ms | 0.78% |  9.820G |    646x |  6.739 ms | rel 2.87e-16 |  0.0121% (7978) |
|   exp | Narrow | uFP64_Exact_Native | 66060288 |    526x |  2.962 ms | 0.71% |  2.938 ms | 0.72% | 22.482G |    526x |  2.948 ms | rel 2.70e-16 |   0.0008% (531) |
|  exp2 | Narrow | uFP64_Exact_Native | 66060288 |    632x |  3.144 ms | 0.59% |  3.120 ms | 0.60% | 21.172G |    632x |  3.125 ms | rel 3.17e-16 |   0.0008% (531) |
| expm1 | Narrow | uFP64_Exact_Native | 66060288 |    464x |  5.726 ms | 0.71% |  5.702 ms | 0.71% | 11.586G |    464x |  5.707 ms | rel 3.48e-16 |  0.0120% (7929) |
|   sin | Narrow | uFP64_Exact_Native | 66060288 |    676x |  7.444 ms | 0.83% |  7.419 ms | 0.83% |  8.904G |    676x |  7.427 ms | rel 2.38e-16 | 0.0487% (32159) |
|   cos | Narrow | uFP64_Exact_Native | 66060288 |    560x |  6.454 ms | 0.67% |  6.429 ms | 0.67% | 10.275G |    560x |  6.430 ms | rel 2.58e-16 | 0.0492% (32524) |
|   tan | Narrow | uFP64_Exact_Native | 66060288 |    776x | 17.265 ms | 0.69% | 17.240 ms | 0.69% |  3.832G |    776x | 17.261 ms | rel 2.04e-16 | 0.0972% (64201) |
|  atan | Narrow | uFP64_Exact_Native | 66060288 |    726x | 11.941 ms | 0.58% | 11.916 ms | 0.58% |  5.544G |    726x | 11.925 ms | rel 2.47e-16 |  0.0121% (8016) |
| atan2 | Narrow | uFP64_Exact_Native | 66060288 |    688x | 14.866 ms | 0.50% | 14.841 ms | 0.50% |  4.451G |    688x | 14.852 ms | rel 3.14e-16 |  0.0121% (7991) |
|   pow | Narrow | uFP64_Exact_Native | 66060288 |    544x | 15.678 ms | 0.26% | 15.654 ms | 0.26% |  4.220G |    544x | 15.648 ms | rel 2.99e-16 |  0.0062% (4103) |
|  cbrt | Narrow | uFP64_Exact_Native | 66060288 |    492x |  4.931 ms | 0.71% |  4.907 ms | 0.71% | 13.463G |    492x |  4.914 ms |        0 ULP |   0.0008% (518) |
| hypot | Narrow | uFP64_Exact_Native | 66060288 |    416x |  5.508 ms | 0.48% |  5.484 ms | 0.49% | 12.047G |    416x |  5.492 ms | rel 2.59e-16 |   0.0008% (534) |
|  sinh | Narrow | uFP64_Exact_Native | 66060288 |    592x | 11.382 ms | 0.43% | 11.357 ms | 0.43% |  5.817G |    592x | 11.351 ms | rel 4.19e-16 | 0.0487% (32146) |
|  cosh | Narrow | uFP64_Exact_Native | 66060288 |    576x |  7.788 ms | 0.61% |  7.764 ms | 0.61% |  8.509G |    576x |  7.776 ms | rel 3.91e-16 |   0.0015% (986) |
|  tanh | Narrow | uFP64_Exact_Native | 66060288 |    658x | 11.054 ms | 0.62% | 11.030 ms | 0.62% |  5.989G |    658x | 11.036 ms | rel 2.49e-16 | 0.0245% (16152) |
|  erfc | Narrow | uFP64_Exact_Native | 66060288 |    658x | 12.025 ms | 0.51% | 12.001 ms | 0.51% |  5.505G |    658x | 12.006 ms | rel 2.34e-16 |  0.0029% (1935) |
|   log |   Wide | uFP64_Exact_Native | 66060288 |    376x |  6.986 ms | 0.30% |  6.962 ms | 0.30% |  9.489G |    376x |  6.953 ms |        0 ULP |   0.0008% (525) |
|  log2 |   Wide | uFP64_Exact_Native | 66060288 |    440x |  7.000 ms | 0.11% |  6.975 ms | 0.11% |  9.470G |    440x |  6.975 ms | rel 2.50e-14 |   0.0006% (422) |
| log10 |   Wide | uFP64_Exact_Native | 66060288 |    346x |  7.343 ms | 0.10% |  7.319 ms | 0.10% |  9.026G |    346x |  7.316 ms | rel 2.68e-14 |   0.0010% (669) |
| log1p |   Wide | uFP64_Exact_Native | 66060288 |    504x | 13.891 ms | 0.15% | 13.866 ms | 0.15% |  4.764G |    504x | 13.867 ms |        0 ULP |  0.0119% (7873) |
|   exp |   Wide | uFP64_Exact_Native | 66060288 |    610x |  2.993 ms | 0.63% |  2.969 ms | 0.64% | 22.247G |    610x |  2.982 ms | rel 1.98e-16 |   0.0007% (475) |
|  exp2 |   Wide | uFP64_Exact_Native | 66060288 |    376x |  3.251 ms | 0.53% |  3.226 ms | 0.54% | 20.476G |    376x |  3.233 ms | rel 2.03e-16 |   0.0007% (475) |
| expm1 |   Wide | uFP64_Exact_Native | 66060288 |    364x |  7.849 ms | 0.39% |  7.825 ms | 0.39% |  8.443G |    364x |  7.814 ms | rel 1.98e-16 |  0.0060% (3987) |
|   sin |   Wide | uFP64_Exact_Native | 66060288 |    618x | 11.888 ms | 0.52% | 11.864 ms | 0.52% |  5.568G |    618x | 11.872 ms | rel 1.32e-15 | 0.0483% (31924) |
|   cos |   Wide | uFP64_Exact_Native | 66060288 |    704x | 11.737 ms | 0.52% | 11.713 ms | 0.52% |  5.640G |    704x | 11.722 ms | rel 2.84e-16 | 0.0498% (32891) |
|   tan |   Wide | uFP64_Exact_Native | 66060288 |    566x | 26.508 ms | 0.47% | 26.483 ms | 0.48% |  2.494G |    566x | 26.496 ms | rel 2.93e-16 | 0.0985% (65080) |
|  atan |   Wide | uFP64_Exact_Native | 66060288 |    610x | 14.444 ms | 0.52% | 14.420 ms | 0.52% |  4.581G |    610x | 14.452 ms | rel 8.48e-16 |  0.0123% (8096) |
| atan2 |   Wide | uFP64_Exact_Native | 66060288 |    776x | 17.375 ms | 0.51% | 17.350 ms | 0.51% |  3.807G |    776x | 17.355 ms | rel 6.53e-16 |  0.0120% (7912) |
|   pow |   Wide | uFP64_Exact_Native | 66060288 |    604x | 17.874 ms | 0.24% | 17.849 ms | 0.24% |  3.701G |    604x | 17.845 ms | rel 3.90e-16 |  0.0063% (4161) |
|  cbrt |   Wide | uFP64_Exact_Native | 66060288 |    372x |  4.972 ms | 0.76% |  4.948 ms | 0.76% | 13.351G |    372x |  4.956 ms |        0 ULP |   0.0008% (524) |
| hypot |   Wide | uFP64_Exact_Native | 66060288 |    488x |  5.602 ms | 0.68% |  5.578 ms | 0.68% | 11.842G |    488x |  5.586 ms | rel 2.24e-16 |   0.0007% (480) |
|  sinh |   Wide | uFP64_Exact_Native | 66060288 |    470x | 16.966 ms | 0.18% | 16.941 ms | 0.18% |  3.899G |    470x | 16.940 ms | rel 4.23e-16 | 0.0244% (16101) |
|  cosh |   Wide | uFP64_Exact_Native | 66060288 |    420x | 10.035 ms | 0.18% | 10.011 ms | 0.18% |  6.599G |    420x | 10.009 ms | rel 2.10e-16 |   0.0012% (813) |
|  tanh |   Wide | uFP64_Exact_Native | 66060288 |    598x | 11.290 ms | 0.48% | 11.265 ms | 0.48% |  5.864G |    598x | 11.269 ms | rel 6.44e-16 | 0.0239% (15788) |
|  erfc |   Wide | uFP64_Exact_Native | 66060288 |    243x | 61.882 ms | 0.34% | 61.857 ms | 0.34% |  1.068G |    243x | 61.858 ms | rel 3.59e-16 |  0.0032% (2095) |
|   log | Narrow |         uFP64_Fast | 66060288 |    304x |  2.251 ms | 0.57% |  2.227 ms | 0.58% | 29.666G |    304x |  2.235 ms | rel 5.82e-16 |               - |
|  log2 | Narrow |         uFP64_Fast | 66060288 |    304x |  2.249 ms | 0.24% |  2.225 ms | 0.24% | 29.690G |    304x |  2.238 ms | rel 4.39e-16 |               - |
| log10 | Narrow |         uFP64_Fast | 66060288 |    482x |  2.358 ms | 0.41% |  2.334 ms | 0.41% | 28.304G |    482x |  2.340 ms | rel 5.03e-16 |               - |
| log1p | Narrow |         uFP64_Fast | 66060288 |    456x |  2.367 ms | 0.55% |  2.343 ms | 0.56% | 28.191G |    456x |  2.349 ms | rel 4.24e-16 |               - |
|   exp | Narrow |         uFP64_Fast | 66060288 |    188x |  2.126 ms | 0.28% |  2.102 ms | 0.28% | 31.433G |    249x |  2.114 ms | rel 4.06e-16 |               - |
|  exp2 | Narrow |         uFP64_Fast | 66060288 |    462x |  2.145 ms | 0.40% |  2.121 ms | 0.40% | 31.147G |    462x |  2.123 ms | rel 4.76e-16 |               - |
| expm1 | Narrow |         uFP64_Fast | 66060288 |    302x |  2.205 ms | 0.38% |  2.181 ms | 0.38% | 30.287G |    302x |  2.192 ms | rel 3.54e-16 |               - |
|   sin | Narrow |         uFP64_Fast | 66060288 |    654x |  1.827 ms | 0.53% |  1.803 ms | 0.53% | 36.638G |    654x |  1.807 ms | rel 4.55e-16 |               - |
|   cos | Narrow |         uFP64_Fast | 66060288 |    368x |  1.818 ms | 0.51% |  1.794 ms | 0.52% | 36.829G |    368x |  1.790 ms | rel 3.85e-16 |               - |
|   tan | Narrow |         uFP64_Fast | 66060288 |    416x |  2.914 ms | 0.51% |  2.890 ms | 0.52% | 22.861G |    416x |  2.894 ms | rel 6.03e-16 |               - |
|  atan | Narrow |         uFP64_Fast | 66060288 |    376x |  4.264 ms | 0.46% |  4.240 ms | 0.46% | 15.580G |    376x |  4.241 ms | rel 4.92e-16 |               - |
| atan2 | Narrow |         uFP64_Fast | 66060288 |    338x |  3.648 ms | 0.47% |  3.624 ms | 0.47% | 18.227G |    338x |  3.627 ms | rel 4.69e-16 |               - |
|   pow | Narrow |         uFP64_Fast | 66060288 |    300x |  6.448 ms | 0.33% |  6.424 ms | 0.33% | 10.283G |    300x |  6.424 ms | rel 3.01e-16 |               - |
|  cbrt | Narrow |         uFP64_Fast | 66060288 |    402x |  1.600 ms | 0.52% |  1.576 ms | 0.53% | 41.924G |    402x |  1.583 ms | rel 4.31e-16 |               - |
| hypot | Narrow |         uFP64_Fast | 66060288 |     10x |  1.427 ms | 0.05% |  1.403 ms | 0.00% | 47.089G |    374x |  1.398 ms | rel 5.15e-16 |               - |
|  sinh | Narrow |         uFP64_Fast | 66060288 |    460x |  1.395 ms | 0.40% |  1.371 ms | 0.40% | 48.175G |    460x |  1.376 ms | rel 4.40e-16 |               - |
|  cosh | Narrow |         uFP64_Fast | 66060288 |     10x |  1.387 ms | 0.13% |  1.362 ms | 0.00% | 48.505G |    385x |  1.349 ms | rel 3.94e-16 |               - |
|  tanh | Narrow |         uFP64_Fast | 66060288 |    552x |  2.447 ms | 0.45% |  2.423 ms | 0.45% | 27.265G |    552x |  2.422 ms | rel 3.70e-16 |               - |
|  erfc | Narrow |         uFP64_Fast | 66060288 |    482x |  2.646 ms | 0.41% |  2.622 ms | 0.42% | 25.194G |    482x |  2.628 ms | rel 3.55e-16 |               - |
|   log |   Wide |         uFP64_Fast | 66060288 |    364x |  2.460 ms | 1.02% |  2.436 ms | 1.03% | 27.119G |    364x |  2.437 ms | rel 2.13e-14 |               - |
|  log2 |   Wide |         uFP64_Fast | 66060288 |    642x |  2.464 ms | 1.05% |  2.440 ms | 1.07% | 27.075G |    642x |  2.443 ms | rel 2.36e-14 |               - |
| log10 |   Wide |         uFP64_Fast | 66060288 |    552x |  2.539 ms | 0.96% |  2.515 ms | 0.96% | 26.265G |    552x |  2.518 ms | rel 2.22e-14 |               - |
| log1p |   Wide |         uFP64_Fast | 66060288 |    366x |  4.163 ms | 0.41% |  4.139 ms | 0.42% | 15.962G |    366x |  4.138 ms | rel 4.58e-15 |               - |
|   exp |   Wide |         uFP64_Fast | 66060288 |    520x |  2.327 ms | 0.51% |  2.303 ms | 0.51% | 28.685G |    520x |  2.310 ms | rel 1.69e-13 |               - |
|  exp2 |   Wide |         uFP64_Fast | 66060288 |    304x |  2.331 ms | 0.40% |  2.307 ms | 0.40% | 28.636G |    304x |  2.313 ms | rel 1.16e-13 |               - |
| expm1 |   Wide |         uFP64_Fast | 66060288 |    378x |  3.966 ms | 0.43% |  3.942 ms | 0.43% | 16.757G |    378x |  3.932 ms | rel 1.69e-13 |               - |
|   sin |   Wide |         uFP64_Fast | 66060288 |    316x |  5.215 ms | 0.34% |  5.191 ms | 0.34% | 12.726G |    316x |  5.192 ms | rel 1.15e-08 |               - |
|   cos |   Wide |         uFP64_Fast | 66060288 |    308x |  5.146 ms | 0.18% |  5.122 ms | 0.18% | 12.898G |    308x |  5.118 ms | rel 2.22e-09 |               - |
|   tan |   Wide |         uFP64_Fast | 66060288 |    750x |  5.959 ms | 0.34% |  5.935 ms | 0.34% | 11.131G |    750x |  5.939 ms | rel 6.86e-07 |               - |
|  atan |   Wide |         uFP64_Fast | 66060288 |    310x |  4.512 ms | 0.11% |  4.488 ms | 0.10% | 14.719G |    310x |  4.484 ms | rel 1.08e-15 |               - |
| atan2 |   Wide |         uFP64_Fast | 66060288 |    310x |  5.169 ms | 0.17% |  5.145 ms | 0.17% | 12.839G |    310x |  5.144 ms | rel 1.44e-15 |               - |
|   pow |   Wide |         uFP64_Fast | 66060288 |    344x |  7.151 ms | 0.41% |  7.127 ms | 0.41% |  9.269G |    344x |  7.136 ms | rel 5.84e-16 |               - |
|  cbrt |   Wide |         uFP64_Fast | 66060288 |    310x |  1.713 ms | 0.40% |  1.689 ms | 0.40% | 39.118G |    310x |  1.701 ms | rel 2.90e-15 |               - |
| hypot |   Wide |         uFP64_Fast | 66060288 |    276x |  1.396 ms | 0.46% |  1.372 ms | 0.46% | 48.151G |    381x |  1.381 ms | rel 4.49e-16 |               - |
|  sinh |   Wide |         uFP64_Fast | 66060288 |    410x |  3.860 ms | 0.78% |  3.836 ms | 0.78% | 17.222G |    410x |  3.827 ms | rel 1.73e-12 |               - |
|  cosh |   Wide |         uFP64_Fast | 66060288 |    358x |  3.762 ms | 0.35% |  3.738 ms | 0.35% | 17.674G |    358x |  3.735 ms | rel 1.08e-13 |               - |
|  tanh |   Wide |         uFP64_Fast | 66060288 |    490x |  2.677 ms | 0.85% |  2.653 ms | 0.86% | 24.902G |    490x |  2.653 ms | rel 1.29e-15 |               - |
|  erfc |   Wide |         uFP64_Fast | 66060288 |    458x | 13.770 ms | 0.44% | 13.745 ms | 0.44% |  4.806G |    458x | 13.753 ms | rel 3.59e-16 |               - |
