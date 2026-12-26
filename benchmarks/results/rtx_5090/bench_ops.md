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
Run:  [1/171] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.291333ms GPU, 1.305184ms CPU, 0.50s total GPU, 0.53s total wall, 388x 
Pass: Batch: 1.290298ms GPU, 0.52s total GPU, 0.52s total wall, 406x
Run:  [2/171] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.408378ms GPU, 0.422420ms CPU, 0.16s total GPU, 0.19s total wall, 386x 
Pass: Batch: 0.415148ms GPU, 0.53s total GPU, 0.53s total wall, 1267x
Run:  [3/171] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.234156ms GPU, 0.247976ms CPU, 0.10s total GPU, 0.13s total wall, 422x 
Pass: Batch: 0.228948ms GPU, 0.51s total GPU, 0.51s total wall, 2224x
Run:  [4/171] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.926950ms GPU, 0.941061ms CPU, 0.38s total GPU, 0.41s total wall, 408x 
Pass: Batch: 0.936552ms GPU, 0.52s total GPU, 0.52s total wall, 560x
Run:  [5/171] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.464165ms GPU, 0.478314ms CPU, 0.15s total GPU, 0.17s total wall, 318x 
Pass: Batch: 0.469108ms GPU, 0.53s total GPU, 0.53s total wall, 1124x
Run:  [6/171] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.370672ms GPU, 0.384714ms CPU, 0.19s total GPU, 0.23s total wall, 506x 
Pass: Batch: 0.373160ms GPU, 0.52s total GPU, 0.52s total wall, 1398x
Run:  [7/171] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.854275ms GPU, 0.868161ms CPU, 0.45s total GPU, 0.49s total wall, 530x 
Pass: Batch: 0.856329ms GPU, 0.52s total GPU, 0.52s total wall, 607x
Run:  [8/171] bench_add [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 0.847249ms GPU, 0.860780ms CPU, 0.34s total GPU, 0.37s total wall, 404x 
Pass: Batch: 0.849172ms GPU, 0.52s total GPU, 0.52s total wall, 609x
Run:  [9/171] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.087539ms GPU, 2.101103ms CPU, 0.68s total GPU, 0.71s total wall, 326x 
Pass: Batch: 2.083809ms GPU, 0.68s total GPU, 0.68s total wall, 326x
Run:  [10/171] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.159718ms GPU, 2.173218ms CPU, 0.97s total GPU, 1.01s total wall, 450x 
Pass: Batch: 2.159345ms GPU, 0.97s total GPU, 0.97s total wall, 450x
Run:  [11/171] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.411829ms GPU, 0.425020ms CPU, 0.01s total GPU, 0.02s total wall, 34x 
Pass: Batch: 0.420057ms GPU, 0.53s total GPU, 0.53s total wall, 1256x
Run:  [12/171] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040960ms GPU, 0.054624ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.038446ms GPU, 1.45s total GPU, 1.45s total wall, 37665x
Run:  [13/171] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.097022ms GPU, 1.110389ms CPU, 0.41s total GPU, 0.44s total wall, 374x 
Pass: Batch: 1.097588ms GPU, 0.52s total GPU, 0.52s total wall, 475x
Run:  [14/171] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.918755ms GPU, 1.932265ms CPU, 0.61s total GPU, 0.63s total wall, 316x 
Pass: Batch: 1.924517ms GPU, 0.61s total GPU, 0.61s total wall, 316x
Run:  [15/171] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.886606ms GPU, 0.900043ms CPU, 0.35s total GPU, 0.38s total wall, 390x 
Pass: Batch: 0.888449ms GPU, 0.52s total GPU, 0.52s total wall, 586x
Run:  [16/171] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.257260ms GPU, 1.272670ms CPU, 0.44s total GPU, 0.46s total wall, 348x 
Pass: Batch: 1.258370ms GPU, 0.52s total GPU, 0.52s total wall, 414x
Run:  [17/171] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.298089ms GPU, 1.311523ms CPU, 0.40s total GPU, 0.42s total wall, 306x 
Pass: Batch: 1.293891ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [18/171] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.155813ms GPU, 0.169824ms CPU, 0.03s total GPU, 0.04s total wall, 186x 
Pass: Batch: 0.155015ms GPU, 0.51s total GPU, 0.51s total wall, 3309x
Run:  [19/171] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.176128ms GPU, 0.189641ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.173268ms GPU, 0.51s total GPU, 0.51s total wall, 2928x
Run:  [20/171] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.062895ms GPU, 1.076310ms CPU, 0.50s total GPU, 0.53s total wall, 466x 
Pass: Batch: 1.067892ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [21/171] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.513664ms GPU, 0.527181ms CPU, 0.18s total GPU, 0.21s total wall, 352x 
Pass: Batch: 0.520484ms GPU, 0.52s total GPU, 0.52s total wall, 1004x
Run:  [22/171] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.272875ms GPU, 0.286387ms CPU, 0.15s total GPU, 0.19s total wall, 540x 
Pass: Batch: 0.275624ms GPU, 0.52s total GPU, 0.52s total wall, 1901x
Run:  [23/171] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.378414ms GPU, 0.391869ms CPU, 0.19s total GPU, 0.23s total wall, 510x 
Pass: Batch: 0.377406ms GPU, 0.52s total GPU, 0.52s total wall, 1378x
Run:  [24/171] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.348587ms GPU, 0.362304ms CPU, 0.04s total GPU, 0.05s total wall, 120x 
Pass: Batch: 0.343110ms GPU, 0.51s total GPU, 0.51s total wall, 1490x
Run:  [25/171] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.835540ms GPU, 0.848951ms CPU, 0.43s total GPU, 0.47s total wall, 512x 
Pass: Batch: 0.838127ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [26/171] bench_mul [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 0.835846ms GPU, 0.849258ms CPU, 0.33s total GPU, 0.36s total wall, 398x 
Pass: Batch: 0.837827ms GPU, 0.52s total GPU, 0.52s total wall, 621x
Run:  [27/171] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.890039ms GPU, 1.903463ms CPU, 0.61s total GPU, 0.64s total wall, 324x 
Pass: Batch: 1.892826ms GPU, 0.61s total GPU, 0.61s total wall, 324x
Run:  [28/171] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 1.977188ms GPU, 1.990677ms CPU, 0.68s total GPU, 0.70s total wall, 342x 
Pass: Batch: 1.977473ms GPU, 0.68s total GPU, 0.68s total wall, 342x
Run:  [29/171] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.420556ms GPU, 0.433909ms CPU, 0.18s total GPU, 0.22s total wall, 434x 
Pass: Batch: 0.424739ms GPU, 0.52s total GPU, 0.52s total wall, 1224x
Run:  [30/171] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.301816ms GPU, 0.315305ms CPU, 0.09s total GPU, 0.11s total wall, 302x 
Pass: Batch: 0.298701ms GPU, 0.52s total GPU, 0.52s total wall, 1729x
Run:  [31/171] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.376205ms GPU, 0.389554ms CPU, 0.21s total GPU, 0.25s total wall, 556x 
Pass: Batch: 0.372328ms GPU, 0.52s total GPU, 0.52s total wall, 1385x
Run:  [32/171] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.747075ms GPU, 0.760593ms CPU, 0.57s total GPU, 0.62s total wall, 758x 
Pass: Batch: 0.755604ms GPU, 0.57s total GPU, 0.57s total wall, 758x
Run:  [33/171] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.830998ms GPU, 1.844610ms CPU, 0.56s total GPU, 0.58s total wall, 304x 
Pass: Batch: 1.834183ms GPU, 0.56s total GPU, 0.56s total wall, 304x
Run:  [34/171] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.452608ms GPU, 0.466650ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.447542ms GPU, 0.51s total GPU, 0.51s total wall, 1148x
Run:  [35/171] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.870493ms GPU, 0.884241ms CPU, 0.02s total GPU, 0.02s total wall, 22x 
Pass: Batch: 0.867295ms GPU, 0.52s total GPU, 0.52s total wall, 596x
Run:  [36/171] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.298787ms GPU, 1.312306ms CPU, 0.46s total GPU, 0.49s total wall, 358x 
Pass: Batch: 1.294108ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [37/171] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.354304ms GPU, 0.367517ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.363051ms GPU, 0.53s total GPU, 0.53s total wall, 1462x
Run:  [38/171] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.338603ms GPU, 0.352797ms CPU, 0.14s total GPU, 0.17s total wall, 402x 
Pass: Batch: 0.340022ms GPU, 0.52s total GPU, 0.52s total wall, 1539x
Run:  [39/171] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.210240ms GPU, 0.223853ms CPU, 0.09s total GPU, 0.12s total wall, 432x 
Pass: Batch: 0.211120ms GPU, 0.52s total GPU, 0.52s total wall, 2473x
Run:  [40/171] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.322048ms GPU, 0.335553ms CPU, 0.12s total GPU, 0.15s total wall, 374x 
Pass: Batch: 0.320370ms GPU, 0.52s total GPU, 0.52s total wall, 1621x
Run:  [41/171] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.287176ms GPU, 0.301007ms CPU, 0.11s total GPU, 0.14s total wall, 398x 
Pass: Batch: 0.289610ms GPU, 0.52s total GPU, 0.52s total wall, 1791x
Run:  [42/171] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.566039ms GPU, 1.579578ms CPU, 0.59s total GPU, 0.62s total wall, 376x 
Pass: Batch: 1.581691ms GPU, 0.59s total GPU, 0.59s total wall, 376x
Run:  [43/171] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.892013ms GPU, 0.905476ms CPU, 0.59s total GPU, 0.64s total wall, 656x 
Pass: Batch: 0.906803ms GPU, 0.59s total GPU, 0.59s total wall, 656x
Run:  [44/171] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.733624ms GPU, 0.747160ms CPU, 0.29s total GPU, 0.32s total wall, 392x 
Pass: Batch: 0.738767ms GPU, 0.52s total GPU, 0.52s total wall, 706x
Run:  [45/171] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.321632ms GPU, 1.335205ms CPU, 0.65s total GPU, 0.68s total wall, 490x 
Pass: Batch: 1.327955ms GPU, 0.65s total GPU, 0.65s total wall, 490x
Run:  [46/171] bench_fma [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 1.323391ms GPU, 1.337052ms CPU, 0.48s total GPU, 0.50s total wall, 360x 
Pass: Batch: 1.327890ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [47/171] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.452430ms GPU, 3.465916ms CPU, 1.17s total GPU, 1.20s total wall, 340x 
Pass: Batch: 3.455072ms GPU, 1.17s total GPU, 1.17s total wall, 340x
Run:  [48/171] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.717791ms GPU, 0.731347ms CPU, 0.33s total GPU, 0.36s total wall, 458x 
Pass: Batch: 0.726392ms GPU, 0.52s total GPU, 0.52s total wall, 719x
Run:  [49/171] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.239616ms GPU, 0.252905ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.234147ms GPU, 0.51s total GPU, 0.51s total wall, 2168x
Run:  [50/171] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.477184ms GPU, 0.490613ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.476281ms GPU, 0.52s total GPU, 0.52s total wall, 1092x
Run:  [51/171] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.143360ms GPU, 0.156803ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.139383ms GPU, 0.51s total GPU, 0.51s total wall, 3629x
Run:  [52/171] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.141768ms GPU, 0.155631ms CPU, 0.06s total GPU, 0.09s total wall, 408x 
Pass: Batch: 0.139457ms GPU, 0.51s total GPU, 0.51s total wall, 3638x
Run:  [53/171] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.073728ms GPU, 0.087303ms CPU, 0.01s total GPU, 0.02s total wall, 156x 
Pass: Batch: 0.072245ms GPU, 0.50s total GPU, 0.50s total wall, 6975x
Run:  [54/171] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.408180ms GPU, 0.421922ms CPU, 0.12s total GPU, 0.15s total wall, 300x 
Pass: Batch: 0.404384ms GPU, 0.52s total GPU, 0.52s total wall, 1280x
Run:  [55/171] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.354346ms GPU, 2.367979ms CPU, 0.92s total GPU, 0.95s total wall, 390x 
Pass: Batch: 2.377633ms GPU, 0.93s total GPU, 0.93s total wall, 390x
Run:  [56/171] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.127952ms GPU, 4.141830ms CPU, 1.30s total GPU, 1.32s total wall, 314x 
Pass: Batch: 4.132691ms GPU, 1.30s total GPU, 1.30s total wall, 314x
Run:  [57/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.315191ms GPU, 1.328729ms CPU, 0.50s total GPU, 0.53s total wall, 378x 
Pass: Batch: 1.320898ms GPU, 0.52s total GPU, 0.52s total wall, 395x
Run:  [58/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.118152ms GPU, 3.131772ms CPU, 1.00s total GPU, 1.03s total wall, 322x 
Pass: Batch: 3.121845ms GPU, 1.01s total GPU, 1.01s total wall, 322x
Run:  [59/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.118930ms GPU, 3.132447ms CPU, 0.99s total GPU, 1.02s total wall, 318x 
Pass: Batch: 3.122894ms GPU, 0.99s total GPU, 0.99s total wall, 318x
Run:  [60/171] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.431581ms GPU, 2.445149ms CPU, 0.74s total GPU, 0.76s total wall, 304x 
Pass: Batch: 2.426809ms GPU, 0.74s total GPU, 0.74s total wall, 304x
Run:  [61/171] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.438556ms GPU, 2.452061ms CPU, 0.73s total GPU, 0.75s total wall, 300x 
Pass: Batch: 2.435942ms GPU, 0.73s total GPU, 0.73s total wall, 300x
Run:  [62/171] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.908930ms GPU, 1.922407ms CPU, 0.20s total GPU, 0.21s total wall, 106x 
Pass: Batch: 1.906710ms GPU, 0.52s total GPU, 0.52s total wall, 275x
Run:  [63/171] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.090112ms GPU, 0.103433ms CPU, 0.03s total GPU, 0.05s total wall, 320x 
Pass: Batch: 0.093486ms GPU, 0.53s total GPU, 0.53s total wall, 5659x
Run:  [64/171] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/171] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.092033ms GPU, 0.105551ms CPU, 0.07s total GPU, 0.12s total wall, 718x 
Pass: Batch: 0.094150ms GPU, 0.53s total GPU, 0.53s total wall, 5623x
Run:  [67/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.091942ms GPU, 0.105364ms CPU, 0.05s total GPU, 0.10s total wall, 584x 
Pass: Batch: 0.089174ms GPU, 0.51s total GPU, 0.51s total wall, 5760x
Run:  [68/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.140323ms GPU, 0.154046ms CPU, 0.09s total GPU, 0.14s total wall, 638x 
Pass: Batch: 0.139966ms GPU, 0.51s total GPU, 0.51s total wall, 3677x
Run:  [69/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.360030ms GPU, 0.373611ms CPU, 0.17s total GPU, 0.21s total wall, 470x 
Pass: Batch: 0.364494ms GPU, 0.52s total GPU, 0.52s total wall, 1427x
Run:  [70/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.250076ms GPU, 0.263480ms CPU, 0.02s total GPU, 0.03s total wall, 84x 
Pass: Batch: 0.250553ms GPU, 0.51s total GPU, 0.51s total wall, 2045x
Run:  [71/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.244143ms GPU, 0.257275ms CPU, 0.02s total GPU, 0.02s total wall, 62x 
Pass: Batch: 0.244557ms GPU, 0.51s total GPU, 0.51s total wall, 2096x
Run:  [72/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.187334ms GPU, 0.201191ms CPU, 0.12s total GPU, 0.16s total wall, 620x 
Pass: Batch: 0.192278ms GPU, 0.53s total GPU, 0.53s total wall, 2763x
Run:  [73/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.489997ms GPU, 0.503561ms CPU, 0.28s total GPU, 0.32s total wall, 572x 
Pass: Batch: 0.495063ms GPU, 0.52s total GPU, 0.52s total wall, 1045x
Run:  [76/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.344862ms GPU, 0.358306ms CPU, 0.17s total GPU, 0.21s total wall, 500x 
Pass: Batch: 0.347581ms GPU, 0.52s total GPU, 0.52s total wall, 1502x
Run:  [77/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.256093ms GPU, 0.269350ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.255083ms GPU, 0.51s total GPU, 0.51s total wall, 2014x
Run:  [78/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Pure]
Pass: Cold: 0.493551ms GPU, 0.507183ms CPU, 0.23s total GPU, 0.26s total wall, 462x 
Pass: Batch: 0.498518ms GPU, 0.52s total GPU, 0.52s total wall, 1049x
Run:  [79/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.346426ms GPU, 0.359596ms CPU, 0.02s total GPU, 0.03s total wall, 72x 
Pass: Batch: 0.348657ms GPU, 0.52s total GPU, 0.52s total wall, 1487x
Run:  [80/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.256072ms GPU, 0.269702ms CPU, 0.01s total GPU, 0.02s total wall, 58x 
Pass: Batch: 0.255028ms GPU, 0.51s total GPU, 0.51s total wall, 2007x
Run:  [81/171] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.070184ms GPU, 1.083683ms CPU, 0.40s total GPU, 0.43s total wall, 372x 
Pass: Batch: 1.068468ms GPU, 0.52s total GPU, 0.52s total wall, 489x
Run:  [82/171] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.772739ms GPU, 0.786178ms CPU, 0.31s total GPU, 0.34s total wall, 398x 
Pass: Batch: 0.773665ms GPU, 0.52s total GPU, 0.52s total wall, 671x
Run:  [83/171] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/171] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000989ms GPU, 0.013752ms CPU, 0.00s total GPU, 0.02s total wall, 322x 
Pass: Batch: 0.000040ms GPU, 1.39s total GPU, 1.39s total wall, 34783413x
Skip: N/A
Run:  [85/171] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.399617ms GPU, 1.413104ms CPU, 0.60s total GPU, 0.63s total wall, 428x 
Pass: Batch: 1.413412ms GPU, 0.60s total GPU, 0.60s total wall, 428x
Run:  [86/171] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.272416ms GPU, 0.285765ms CPU, 0.04s total GPU, 0.05s total wall, 134x 
Pass: Batch: 0.277256ms GPU, 0.52s total GPU, 0.52s total wall, 1890x
Run:  [88/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.151826ms GPU, 1.165462ms CPU, 0.41s total GPU, 0.44s total wall, 356x 
Pass: Batch: 1.153706ms GPU, 0.52s total GPU, 0.52s total wall, 452x
Run:  [91/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.025239ms GPU, 1.038664ms CPU, 0.36s total GPU, 0.39s total wall, 350x 
Pass: Batch: 1.025018ms GPU, 0.52s total GPU, 0.52s total wall, 509x
Run:  [92/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.155217ms GPU, 2.168661ms CPU, 0.73s total GPU, 0.75s total wall, 338x 
Pass: Batch: 2.158910ms GPU, 0.73s total GPU, 0.73s total wall, 338x
Run:  [93/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.020499ms GPU, 1.034109ms CPU, 0.38s total GPU, 0.41s total wall, 372x 
Pass: Batch: 1.021428ms GPU, 0.52s total GPU, 0.52s total wall, 508x
Run:  [94/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.929994ms GPU, 0.943507ms CPU, 0.48s total GPU, 0.52s total wall, 516x 
Pass: Batch: 0.929520ms GPU, 0.52s total GPU, 0.52s total wall, 561x
Run:  [95/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.833232ms GPU, 1.846727ms CPU, 0.58s total GPU, 0.60s total wall, 316x 
Pass: Batch: 1.834755ms GPU, 0.58s total GPU, 0.58s total wall, 316x
Run:  [96/171] bench_math [Device=0 Op=log Method=Native_FP64]
Pass: Cold: 4.748102ms GPU, 4.761632ms CPU, 1.18s total GPU, 1.20s total wall, 248x 
Pass: Batch: 4.742962ms GPU, 1.18s total GPU, 1.18s total wall, 248x
Run:  [97/171] bench_math [Device=0 Op=log2 Method=Native_FP64]
Pass: Cold: 5.069248ms GPU, 5.082614ms CPU, 1.97s total GPU, 2.00s total wall, 388x 
Pass: Batch: 5.066488ms GPU, 1.97s total GPU, 1.97s total wall, 388x
Run:  [98/171] bench_math [Device=0 Op=log10 Method=Native_FP64]
Pass: Cold: 5.068598ms GPU, 5.082206ms CPU, 1.64s total GPU, 1.67s total wall, 324x 
Pass: Batch: 5.066360ms GPU, 1.64s total GPU, 1.64s total wall, 324x
Run:  [99/171] bench_math [Device=0 Op=log1p Method=Native_FP64]
Pass: Cold: 3.601630ms GPU, 3.615217ms CPU, 1.35s total GPU, 1.38s total wall, 374x 
Pass: Batch: 3.599042ms GPU, 1.35s total GPU, 1.35s total wall, 374x
Run:  [100/171] bench_math [Device=0 Op=exp Method=Native_FP64]
Pass: Cold: 2.592626ms GPU, 2.606249ms CPU, 0.85s total GPU, 0.88s total wall, 328x 
Pass: Batch: 2.589893ms GPU, 0.85s total GPU, 0.85s total wall, 328x
Run:  [101/171] bench_math [Device=0 Op=exp2 Method=Native_FP64]
Pass: Cold: 2.754085ms GPU, 2.767506ms CPU, 1.13s total GPU, 1.16s total wall, 410x 
Pass: Batch: 2.751491ms GPU, 1.13s total GPU, 1.13s total wall, 410x
Run:  [102/171] bench_math [Device=0 Op=expm1 Method=Native_FP64]
Pass: Cold: 3.198661ms GPU, 3.212296ms CPU, 1.31s total GPU, 1.34s total wall, 408x 
Pass: Batch: 3.196140ms GPU, 1.30s total GPU, 1.30s total wall, 408x
Run:  [103/171] bench_math [Device=0 Op=sin Method=Native_FP64]
Pass: Cold: 3.182473ms GPU, 3.196038ms CPU, 1.05s total GPU, 1.08s total wall, 330x 
Pass: Batch: 3.179824ms GPU, 1.05s total GPU, 1.05s total wall, 330x
Run:  [104/171] bench_math [Device=0 Op=cos Method=Native_FP64]
Pass: Cold: 3.181443ms GPU, 3.195218ms CPU, 0.99s total GPU, 1.01s total wall, 310x 
Pass: Batch: 3.179077ms GPU, 0.99s total GPU, 0.99s total wall, 310x
Run:  [105/171] bench_math [Device=0 Op=tan Method=Native_FP64]
Pass: Cold: 4.326266ms GPU, 4.339658ms CPU, 1.31s total GPU, 1.33s total wall, 302x 
Pass: Batch: 4.323531ms GPU, 1.31s total GPU, 1.31s total wall, 302x
Run:  [106/171] bench_math [Device=0 Op=atan Method=Native_FP64]
Pass: Cold: 4.027858ms GPU, 4.041383ms CPU, 1.73s total GPU, 1.76s total wall, 430x 
Pass: Batch: 4.025415ms GPU, 1.73s total GPU, 1.73s total wall, 430x
Run:  [107/171] bench_math [Device=0 Op=atan2 Method=Native_FP64]
Pass: Cold: 5.855851ms GPU, 5.869354ms CPU, 1.82s total GPU, 1.84s total wall, 310x 
Pass: Batch: 5.853610ms GPU, 1.81s total GPU, 1.81s total wall, 310x
Run:  [108/171] bench_math [Device=0 Op=pow Method=Native_FP64]
Pass: Cold: 13.440721ms GPU, 13.456097ms CPU, 4.09s total GPU, 4.11s total wall, 304x 
Pass: Batch: 13.438798ms GPU, 4.09s total GPU, 4.09s total wall, 304x
Run:  [109/171] bench_math [Device=0 Op=cbrt Method=Native_FP64]
Pass: Cold: 2.170786ms GPU, 2.184098ms CPU, 0.86s total GPU, 0.89s total wall, 398x 
Pass: Batch: 2.168184ms GPU, 0.86s total GPU, 0.86s total wall, 398x
Run:  [110/171] bench_math [Device=0 Op=hypot Method=Native_FP64]
Pass: Cold: 2.398190ms GPU, 2.411653ms CPU, 0.82s total GPU, 0.85s total wall, 344x 
Pass: Batch: 2.395553ms GPU, 0.82s total GPU, 0.82s total wall, 344x
Run:  [111/171] bench_math [Device=0 Op=sinh Method=Native_FP64]
Pass: Cold: 1.606149ms GPU, 1.619653ms CPU, 0.53s total GPU, 0.55s total wall, 328x 
Pass: Batch: 1.603778ms GPU, 0.53s total GPU, 0.53s total wall, 328x
Run:  [112/171] bench_math [Device=0 Op=cosh Method=Native_FP64]
Pass: Cold: 3.352791ms GPU, 3.366244ms CPU, 1.17s total GPU, 1.19s total wall, 348x 
Pass: Batch: 3.350313ms GPU, 1.17s total GPU, 1.17s total wall, 348x
Run:  [113/171] bench_math [Device=0 Op=tanh Method=Native_FP64]
Pass: Cold: 2.439018ms GPU, 2.452429ms CPU, 0.74s total GPU, 0.76s total wall, 302x 
Pass: Batch: 2.436425ms GPU, 0.74s total GPU, 0.74s total wall, 302x
Run:  [114/171] bench_math [Device=0 Op=erfc Method=Native_FP64]
Pass: Cold: 9.951581ms GPU, 9.965317ms CPU, 3.70s total GPU, 3.73s total wall, 372x 
Pass: Batch: 9.948928ms GPU, 3.70s total GPU, 3.70s total wall, 372x
Run:  [115/171] bench_math [Device=0 Op=log Method=uFP64_Exact]
Pass: Cold: 1.245486ms GPU, 1.259123ms CPU, 0.59s total GPU, 0.63s total wall, 474x 
Pass: Batch: 1.264340ms GPU, 0.60s total GPU, 0.60s total wall, 474x
Run:  [116/171] bench_math [Device=0 Op=log2 Method=uFP64_Exact]
Pass: Cold: 1.253966ms GPU, 1.267421ms CPU, 0.44s total GPU, 0.47s total wall, 354x 
Pass: Batch: 1.256453ms GPU, 0.52s total GPU, 0.52s total wall, 413x
Run:  [117/171] bench_math [Device=0 Op=log10 Method=uFP64_Exact]
Pass: Cold: 1.271664ms GPU, 1.285079ms CPU, 0.43s total GPU, 0.46s total wall, 340x 
Pass: Batch: 1.273653ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [118/171] bench_math [Device=0 Op=log1p Method=uFP64_Exact]
Pass: Cold: 1.176711ms GPU, 1.190210ms CPU, 0.41s total GPU, 0.43s total wall, 346x 
Pass: Batch: 1.178800ms GPU, 0.52s total GPU, 0.52s total wall, 442x
Run:  [119/171] bench_math [Device=0 Op=exp Method=uFP64_Exact]
Pass: Cold: 1.028248ms GPU, 1.041719ms CPU, 0.40s total GPU, 0.43s total wall, 386x 
Pass: Batch: 1.027570ms GPU, 0.52s total GPU, 0.52s total wall, 508x
Run:  [120/171] bench_math [Device=0 Op=exp2 Method=uFP64_Exact]
Pass: Cold: 1.027388ms GPU, 1.040931ms CPU, 0.56s total GPU, 0.60s total wall, 544x 
Pass: Batch: 1.027245ms GPU, 0.56s total GPU, 0.56s total wall, 544x
Run:  [121/171] bench_math [Device=0 Op=expm1 Method=uFP64_Exact]
Pass: Cold: 1.047215ms GPU, 1.060623ms CPU, 0.37s total GPU, 0.40s total wall, 354x 
Pass: Batch: 1.048756ms GPU, 0.52s total GPU, 0.52s total wall, 496x
Run:  [122/171] bench_math [Device=0 Op=sin Method=uFP64_Exact]
Pass: Cold: 1.101404ms GPU, 1.114931ms CPU, 0.48s total GPU, 0.51s total wall, 436x 
Pass: Batch: 1.101022ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [123/171] bench_math [Device=0 Op=cos Method=uFP64_Exact]
Pass: Cold: 1.091668ms GPU, 1.105183ms CPU, 0.40s total GPU, 0.43s total wall, 366x 
Pass: Batch: 1.090742ms GPU, 0.52s total GPU, 0.52s total wall, 478x
Run:  [124/171] bench_math [Device=0 Op=tan Method=uFP64_Exact]
Pass: Cold: 1.714144ms GPU, 1.727760ms CPU, 0.54s total GPU, 0.57s total wall, 316x 
Pass: Batch: 1.716823ms GPU, 0.54s total GPU, 0.54s total wall, 316x
Run:  [125/171] bench_math [Device=0 Op=atan Method=uFP64_Exact]
Pass: Cold: 1.581454ms GPU, 1.595057ms CPU, 0.53s total GPU, 0.55s total wall, 334x 
Pass: Batch: 1.584658ms GPU, 0.53s total GPU, 0.53s total wall, 334x
Run:  [126/171] bench_math [Device=0 Op=atan2 Method=uFP64_Exact]
Pass: Cold: 1.270661ms GPU, 1.284248ms CPU, 0.44s total GPU, 0.47s total wall, 350x 
Pass: Batch: 1.272824ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [127/171] bench_math [Device=0 Op=pow Method=uFP64_Exact]
Pass: Cold: 2.756324ms GPU, 2.769738ms CPU, 0.88s total GPU, 0.90s total wall, 318x 
Pass: Batch: 2.762762ms GPU, 0.88s total GPU, 0.88s total wall, 318x
Run:  [128/171] bench_math [Device=0 Op=cbrt Method=uFP64_Exact]
Pass: Cold: 0.937867ms GPU, 0.951271ms CPU, 0.36s total GPU, 0.39s total wall, 384x 
Pass: Batch: 0.938967ms GPU, 0.52s total GPU, 0.52s total wall, 553x
Run:  [129/171] bench_math [Device=0 Op=hypot Method=uFP64_Exact]
Pass: Cold: 0.778240ms GPU, 0.791583ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.774782ms GPU, 0.51s total GPU, 0.51s total wall, 664x
Run:  [130/171] bench_math [Device=0 Op=sinh Method=uFP64_Exact]
Pass: Cold: 0.896900ms GPU, 0.910384ms CPU, 0.48s total GPU, 0.52s total wall, 530x 
Pass: Batch: 0.898678ms GPU, 0.52s total GPU, 0.52s total wall, 580x
Run:  [131/171] bench_math [Device=0 Op=cosh Method=uFP64_Exact]
Pass: Cold: 0.907130ms GPU, 0.920538ms CPU, 0.36s total GPU, 0.39s total wall, 400x 
Pass: Batch: 0.906336ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [132/171] bench_math [Device=0 Op=tanh Method=uFP64_Exact]
Pass: Cold: 1.349854ms GPU, 1.363423ms CPU, 0.46s total GPU, 0.49s total wall, 342x 
Pass: Batch: 1.351363ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [133/171] bench_math [Device=0 Op=erfc Method=uFP64_Exact]
Pass: Cold: 1.191638ms GPU, 1.205145ms CPU, 0.39s total GPU, 0.42s total wall, 330x 
Pass: Batch: 1.194442ms GPU, 0.52s total GPU, 0.52s total wall, 436x
Run:  [134/171] bench_math [Device=0 Op=log Method=uFP64_Exact_Pure]
Pass: Cold: 1.285623ms GPU, 1.299238ms CPU, 0.43s total GPU, 0.46s total wall, 338x 
Pass: Batch: 1.288709ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [135/171] bench_math [Device=0 Op=log2 Method=uFP64_Exact_Pure]
Pass: Cold: 1.271976ms GPU, 1.285456ms CPU, 0.43s total GPU, 0.46s total wall, 338x 
Pass: Batch: 1.275292ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [136/171] bench_math [Device=0 Op=log10 Method=uFP64_Exact_Pure]
Pass: Cold: 1.297295ms GPU, 1.310728ms CPU, 0.45s total GPU, 0.47s total wall, 344x 
Pass: Batch: 1.299668ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [137/171] bench_math [Device=0 Op=log1p Method=uFP64_Exact_Pure]
Pass: Cold: 1.194802ms GPU, 1.208150ms CPU, 0.43s total GPU, 0.45s total wall, 358x 
Pass: Batch: 1.197096ms GPU, 0.52s total GPU, 0.52s total wall, 436x
Run:  [138/171] bench_math [Device=0 Op=exp Method=uFP64_Exact_Pure]
Pass: Cold: 1.046366ms GPU, 1.059882ms CPU, 0.41s total GPU, 0.44s total wall, 392x 
Pass: Batch: 1.050322ms GPU, 0.52s total GPU, 0.52s total wall, 498x
Run:  [139/171] bench_math [Device=0 Op=exp2 Method=uFP64_Exact_Pure]
Pass: Cold: 1.050076ms GPU, 1.063599ms CPU, 0.40s total GPU, 0.43s total wall, 380x 
Pass: Batch: 1.050220ms GPU, 0.52s total GPU, 0.52s total wall, 497x
Run:  [140/171] bench_math [Device=0 Op=expm1 Method=uFP64_Exact_Pure]
Pass: Cold: 1.068698ms GPU, 1.082168ms CPU, 0.39s total GPU, 0.42s total wall, 366x 
Pass: Batch: 1.069039ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [141/171] bench_math [Device=0 Op=sin Method=uFP64_Exact_Pure]
Pass: Cold: 1.101059ms GPU, 1.114428ms CPU, 0.42s total GPU, 0.45s total wall, 380x 
Pass: Batch: 1.101643ms GPU, 0.52s total GPU, 0.52s total wall, 475x
Run:  [142/171] bench_math [Device=0 Op=cos Method=uFP64_Exact_Pure]
Pass: Cold: 1.112031ms GPU, 1.125475ms CPU, 0.42s total GPU, 0.44s total wall, 374x 
Pass: Batch: 1.112466ms GPU, 0.52s total GPU, 0.52s total wall, 469x
Run:  [143/171] bench_math [Device=0 Op=tan Method=uFP64_Exact_Pure]
Pass: Cold: 1.708114ms GPU, 1.721554ms CPU, 0.54s total GPU, 0.57s total wall, 318x 
Pass: Batch: 1.709539ms GPU, 0.54s total GPU, 0.54s total wall, 318x
Run:  [144/171] bench_math [Device=0 Op=atan Method=uFP64_Exact_Pure]
Pass: Cold: 1.595412ms GPU, 1.609061ms CPU, 0.49s total GPU, 0.52s total wall, 310x 
Pass: Batch: 1.598411ms GPU, 0.52s total GPU, 0.52s total wall, 327x
Run:  [145/171] bench_math [Device=0 Op=atan2 Method=uFP64_Exact_Pure]
Pass: Cold: 1.289179ms GPU, 1.302792ms CPU, 0.43s total GPU, 0.45s total wall, 332x 
Pass: Batch: 1.290245ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [146/171] bench_math [Device=0 Op=pow Method=uFP64_Exact_Pure]
Pass: Cold: 2.822019ms GPU, 2.835538ms CPU, 0.87s total GPU, 0.90s total wall, 310x 
Pass: Batch: 2.828694ms GPU, 0.88s total GPU, 0.88s total wall, 310x
Run:  [147/171] bench_math [Device=0 Op=cbrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.958464ms GPU, 0.974119ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.954398ms GPU, 0.51s total GPU, 0.51s total wall, 539x
Run:  [148/171] bench_math [Device=0 Op=hypot Method=uFP64_Exact_Pure]
Pass: Cold: 0.781041ms GPU, 0.794539ms CPU, 0.34s total GPU, 0.38s total wall, 438x 
Pass: Batch: 0.781584ms GPU, 0.51s total GPU, 0.51s total wall, 655x
Run:  [149/171] bench_math [Device=0 Op=sinh Method=uFP64_Exact_Pure]
Pass: Cold: 0.919552ms GPU, 0.935412ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.916068ms GPU, 0.51s total GPU, 0.51s total wall, 562x
Run:  [150/171] bench_math [Device=0 Op=cosh Method=uFP64_Exact_Pure]
Pass: Cold: 0.925904ms GPU, 0.939402ms CPU, 0.37s total GPU, 0.40s total wall, 404x 
Pass: Batch: 0.925921ms GPU, 0.52s total GPU, 0.52s total wall, 561x
Run:  [151/171] bench_math [Device=0 Op=tanh Method=uFP64_Exact_Pure]
Pass: Cold: 1.367728ms GPU, 1.381200ms CPU, 0.50s total GPU, 0.53s total wall, 366x 
Pass: Batch: 1.368260ms GPU, 0.52s total GPU, 0.52s total wall, 381x
Run:  [152/171] bench_math [Device=0 Op=erfc Method=uFP64_Exact_Pure]
Pass: Cold: 1.207895ms GPU, 1.221414ms CPU, 0.41s total GPU, 0.43s total wall, 338x 
Pass: Batch: 1.209595ms GPU, 0.52s total GPU, 0.52s total wall, 429x
Run:  [153/171] bench_math [Device=0 Op=log Method=uFP64_Fast]
Pass: Cold: 1.160640ms GPU, 1.174249ms CPU, 0.43s total GPU, 0.46s total wall, 370x 
Pass: Batch: 1.165712ms GPU, 0.52s total GPU, 0.52s total wall, 448x
Run:  [154/171] bench_math [Device=0 Op=log2 Method=uFP64_Fast]
Pass: Cold: 1.148231ms GPU, 1.161800ms CPU, 0.36s total GPU, 0.38s total wall, 314x 
Pass: Batch: 1.153339ms GPU, 0.52s total GPU, 0.52s total wall, 452x
Run:  [155/171] bench_math [Device=0 Op=log10 Method=uFP64_Fast]
Pass: Cold: 1.188443ms GPU, 1.201901ms CPU, 0.43s total GPU, 0.46s total wall, 360x 
Pass: Batch: 1.193757ms GPU, 0.52s total GPU, 0.52s total wall, 437x
Run:  [156/171] bench_math [Device=0 Op=log1p Method=uFP64_Fast]
Pass: Cold: 1.131197ms GPU, 1.144914ms CPU, 0.39s total GPU, 0.41s total wall, 342x 
Pass: Batch: 1.134298ms GPU, 0.52s total GPU, 0.52s total wall, 459x
Run:  [157/171] bench_math [Device=0 Op=exp Method=uFP64_Fast]
Pass: Cold: 1.014784ms GPU, 1.028293ms CPU, 0.40s total GPU, 0.43s total wall, 396x 
Pass: Batch: 1.015095ms GPU, 0.52s total GPU, 0.52s total wall, 514x
Run:  [158/171] bench_math [Device=0 Op=exp2 Method=uFP64_Fast]
Pass: Cold: 1.003566ms GPU, 1.017086ms CPU, 0.40s total GPU, 0.43s total wall, 400x 
Pass: Batch: 1.003951ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [159/171] bench_math [Device=0 Op=expm1 Method=uFP64_Fast]
Pass: Cold: 1.013234ms GPU, 1.026829ms CPU, 0.36s total GPU, 0.39s total wall, 358x 
Pass: Batch: 1.014385ms GPU, 0.52s total GPU, 0.52s total wall, 513x
Run:  [160/171] bench_math [Device=0 Op=sin Method=uFP64_Fast]
Pass: Cold: 0.922624ms GPU, 0.936135ms CPU, 0.37s total GPU, 0.41s total wall, 406x 
Pass: Batch: 0.923333ms GPU, 0.52s total GPU, 0.52s total wall, 563x
Run:  [161/171] bench_math [Device=0 Op=cos Method=uFP64_Fast]
Pass: Cold: 0.903994ms GPU, 0.917584ms CPU, 0.32s total GPU, 0.35s total wall, 352x 
Pass: Batch: 0.904504ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [162/171] bench_math [Device=0 Op=tan Method=uFP64_Fast]
Pass: Cold: 1.531185ms GPU, 1.544844ms CPU, 0.49s total GPU, 0.52s total wall, 322x 
Pass: Batch: 1.534933ms GPU, 0.52s total GPU, 0.52s total wall, 340x
Run:  [163/171] bench_math [Device=0 Op=atan Method=uFP64_Fast]
Pass: Cold: 1.424548ms GPU, 1.438037ms CPU, 0.48s total GPU, 0.50s total wall, 336x 
Pass: Batch: 1.429782ms GPU, 0.52s total GPU, 0.52s total wall, 365x
Run:  [164/171] bench_math [Device=0 Op=atan2 Method=uFP64_Fast]
Pass: Cold: 1.122017ms GPU, 1.135503ms CPU, 0.39s total GPU, 0.42s total wall, 350x 
Pass: Batch: 1.125474ms GPU, 0.52s total GPU, 0.52s total wall, 461x
Run:  [165/171] bench_math [Device=0 Op=pow Method=uFP64_Fast]
Pass: Cold: 2.663533ms GPU, 2.676960ms CPU, 0.85s total GPU, 0.88s total wall, 320x 
Pass: Batch: 2.669053ms GPU, 0.85s total GPU, 0.85s total wall, 320x
Run:  [166/171] bench_math [Device=0 Op=cbrt Method=uFP64_Fast]
Pass: Cold: 0.795428ms GPU, 0.808788ms CPU, 0.33s total GPU, 0.36s total wall, 410x 
Pass: Batch: 0.796790ms GPU, 0.52s total GPU, 0.52s total wall, 650x
Run:  [167/171] bench_math [Device=0 Op=hypot Method=uFP64_Fast]
Pass: Cold: 0.748874ms GPU, 0.762472ms CPU, 0.32s total GPU, 0.35s total wall, 422x 
Pass: Batch: 0.748993ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [168/171] bench_math [Device=0 Op=sinh Method=uFP64_Fast]
Pass: Cold: 0.701998ms GPU, 0.715426ms CPU, 0.29s total GPU, 0.33s total wall, 418x 
Pass: Batch: 0.706179ms GPU, 0.51s total GPU, 0.51s total wall, 723x
Run:  [169/171] bench_math [Device=0 Op=cosh Method=uFP64_Fast]
Pass: Cold: 0.730470ms GPU, 0.743868ms CPU, 0.33s total GPU, 0.37s total wall, 458x 
Pass: Batch: 0.732024ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [170/171] bench_math [Device=0 Op=tanh Method=uFP64_Fast]
Pass: Cold: 1.189045ms GPU, 1.202631ms CPU, 0.39s total GPU, 0.42s total wall, 330x 
Pass: Batch: 1.192048ms GPU, 0.52s total GPU, 0.52s total wall, 437x
Run:  [171/171] bench_math [Device=0 Op=erfc Method=uFP64_Fast]
Pass: Cold: 1.164433ms GPU, 1.177952ms CPU, 0.38s total GPU, 0.40s total wall, 326x 
Pass: Batch: 1.167961ms GPU, 0.52s total GPU, 0.52s total wall, 445x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 1069547520 |    388x |   1.305 ms | 0.21% |   1.291 ms | 0.19% | 828.251G |    406x |   1.290 ms |
|              DF64_48b | 1069547520 |    386x | 422.420 us | 0.85% | 408.378 us | 0.61% |   2.619T |   1267x | 415.148 us |
|      CCCL_fp32mp2_mid | 1069547520 |    422x | 247.976 us | 1.48% | 234.156 us | 1.51% |   4.568T |   2224x | 228.948 us |
|              TF72_72b | 1069547520 |    408x | 941.061 us | 0.95% | 926.950 us | 0.95% |   1.154T |    560x | 936.552 us |
|             uFP64_61b | 1069547520 |    318x | 478.314 us | 1.50% | 464.165 us | 1.47% |   2.304T |   1124x | 469.108 us |
|        uFP64_DualPipe | 1069547520 |    506x | 384.714 us | 0.65% | 370.672 us | 0.53% |   2.885T |   1398x | 373.160 us |
|           uFP64_Exact | 1069547520 |    530x | 868.161 us | 0.41% | 854.275 us | 0.38% |   1.252T |    607x | 856.329 us |
|      uFP64_Exact_Pure | 1069547520 |    404x | 860.780 us | 0.39% | 847.249 us | 0.36% |   1.262T |    609x | 849.172 us |
|             SoftFloat | 1069547520 |    326x |   2.101 ms | 0.32% |   2.088 ms | 0.31% | 512.349G |    326x |   2.084 ms |
|          Mesa_float64 | 1069547520 |    450x |   2.173 ms | 0.28% |   2.160 ms | 0.28% | 495.226G |    450x |   2.159 ms |
|  uFP64_Exact_DualPipe |  802160640 |     34x | 425.020 us | 0.29% | 411.829 us | 0.14% |   1.948T |   1256x | 420.057 us |
|             BFP64_58b | 1069547520 |     10x |  54.624 us | 1.66% |  40.960 us | 0.00% |  26.112T |  37665x |  38.446 us |
|      CCCL_fp64emu_mid | 1069547520 |    374x |   1.110 ms | 0.24% |   1.097 ms | 0.23% | 974.956G |    475x |   1.098 ms |
|     CCCL_fp64emu_high | 1069547520 |    316x |   1.932 ms | 0.16% |   1.919 ms | 0.14% | 557.417G |    316x |   1.925 ms |
|  CCCL_fp64emu_unp_mid | 1069547520 |    390x | 900.043 us | 0.31% | 886.606 us | 0.27% |   1.206T |    586x | 888.449 us |
| CCCL_fp64emu_unp_high | 1069547520 |    348x |   1.273 ms | 2.61% |   1.257 ms | 0.22% | 850.697G |    414x |   1.258 ms |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 1069547520 |    306x |   1.312 ms | 0.40% |   1.298 ms | 0.39% | 823.940G |    405x |   1.294 ms |
|              DF64_48b | 1069547520 |    186x | 169.824 us | 2.78% | 155.813 us | 0.36% |   6.864T |   3309x | 155.015 us |
|      CCCL_fp32mp2_mid | 1069547520 |     10x | 189.641 us | 0.46% | 176.128 us | 0.00% |   6.073T |   2928x | 173.268 us |
|              TF72_72b | 1069547520 |    466x |   1.076 ms | 0.45% |   1.063 ms | 0.44% |   1.006T |    490x |   1.068 ms |
|         TF64_Anchored | 1069547520 |    352x | 527.181 us | 1.21% | 513.664 us | 1.21% |   2.082T |   1004x | 520.484 us |
|         TF64_DualPipe |  701890560 |    540x | 286.387 us | 1.41% | 272.875 us | 1.47% |   2.572T |   1901x | 275.624 us |
|             uFP64_61b | 1069547520 |    510x | 391.869 us | 0.72% | 378.414 us | 0.69% |   2.826T |   1378x | 377.406 us |
|        uFP64_DualPipe | 1069547520 |    120x | 362.304 us | 0.34% | 348.587 us | 0.25% |   3.068T |   1490x | 343.110 us |
|           uFP64_Exact | 1069547520 |    512x | 848.951 us | 0.35% | 835.540 us | 0.33% |   1.280T |    619x | 838.127 us |
|      uFP64_Exact_Pure | 1069547520 |    398x | 849.258 us | 0.35% | 835.846 us | 0.33% |   1.280T |    621x | 837.827 us |
|             SoftFloat | 1069547520 |    324x |   1.903 ms | 0.21% |   1.890 ms | 0.20% | 565.887G |    324x |   1.893 ms |
|          Mesa_float64 | 1069547520 |    342x |   1.991 ms | 0.31% |   1.977 ms | 0.31% | 540.944G |    342x |   1.977 ms |
|  uFP64_Exact_DualPipe |  802160640 |    434x | 433.909 us | 0.38% | 420.556 us | 0.27% |   1.907T |   1224x | 424.739 us |
|             BFP64_58b | 1069547520 |    302x | 315.305 us | 0.44% | 301.816 us | 0.33% |   3.544T |   1729x | 298.701 us |
|        BFP64_DualPipe | 1604321280 |    556x | 389.554 us | 0.36% | 376.205 us | 0.25% |   4.264T |   1385x | 372.328 us |
|      CCCL_fp64emu_mid | 1069547520 |    758x | 760.593 us | 0.35% | 747.075 us | 0.32% |   1.432T |    758x | 755.604 us |
|     CCCL_fp64emu_high | 1069547520 |    304x |   1.845 ms | 0.22% |   1.831 ms | 0.18% | 584.134G |    304x |   1.834 ms |
|  CCCL_fp64emu_unp_mid | 1069547520 |     10x | 466.650 us | 0.29% | 452.608 us | 0.00% |   2.363T |   1148x | 447.542 us |
| CCCL_fp64emu_unp_high | 1069547520 |     22x | 884.241 us | 0.13% | 870.493 us | 0.05% |   1.229T |    596x | 867.295 us |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|               Native_FP64 | 1069547520 |    358x |   1.312 ms | 0.36% |   1.299 ms | 0.35% | 823.497G |    405x |   1.294 ms |
|          DF64_Kouya26_48b | 1069547520 |     10x | 367.517 us | 0.17% | 354.304 us | 0.00% |   3.019T |   1462x | 363.051 us |
|              DF64_Opt_48b | 1069547520 |    402x | 352.797 us | 4.30% | 338.603 us | 1.93% |   3.159T |   1539x | 340.022 us |
|             DF64_Lazy_48b | 1069547520 |    432x | 223.853 us | 1.24% | 210.240 us | 1.16% |   5.087T |   2473x | 211.120 us |
|          CCCL_fp32mp2_mid | 1069547520 |    374x | 335.553 us | 2.49% | 322.048 us | 2.56% |   3.321T |   1621x | 320.370 us |
|          CCCL_fp32mp2_low | 1069547520 |    398x | 301.007 us | 0.70% | 287.176 us | 0.54% |   3.724T |   1791x | 289.610 us |
|          TF72_Kouya26_72b | 1069547520 |    376x |   1.580 ms | 0.31% |   1.566 ms | 0.30% | 682.963G |    376x |   1.582 ms |
|                 uFP64_61b | 1069547520 |    656x | 905.476 us | 1.45% | 892.013 us | 1.47% |   1.199T |    656x | 906.803 us |
|            uFP64_DualPipe | 1336934400 |    392x | 747.160 us | 0.22% | 733.624 us | 0.17% |   1.822T |    706x | 738.767 us |
|               uFP64_Exact | 1069547520 |    490x |   1.335 ms | 0.26% |   1.322 ms | 0.23% | 809.263G |    490x |   1.328 ms |
|          uFP64_Exact_Pure | 1069547520 |    360x |   1.337 ms | 0.24% |   1.323 ms | 0.22% | 808.187G |    392x |   1.328 ms |
|                 SoftFloat | 1069547520 |    340x |   3.466 ms | 0.21% |   3.452 ms | 0.21% | 309.796G |    340x |   3.455 ms |
|      uFP64_Exact_DualPipe | 1069547520 |    458x | 731.347 us | 0.28% | 717.791 us | 0.23% |   1.490T |    719x | 726.392 us |
|        BFP64_SplitAcc_58b | 1069547520 |     10x | 252.905 us | 0.23% | 239.616 us | 0.00% |   4.464T |   2168x | 234.147 us |
|            BFP64_DualPipe | 2406481920 |     10x | 490.613 us | 0.13% | 477.184 us | 0.00% |   5.043T |   1092x | 476.281 us |
|            TC_FP64_MMA_S8 | 1069547520 |     10x | 156.803 us | 0.37% | 143.360 us | 0.00% |   7.461T |   3629x | 139.383 us |
|             Ozaki2_CRT_S8 | 4278190080 |    408x | 155.631 us | 3.81% | 141.768 us | 0.60% |  30.177T |   3638x | 139.457 us |
|           Ozaki2_DualPipe | 2197585920 |    156x |  87.303 us | 1.25% |  73.728 us | 0.00% |  29.807T |   6975x |  72.245 us |
|     TriPipe_TC_BFP_Native | 2673868800 |    300x | 421.922 us | 0.38% | 408.180 us | 0.23% |   6.551T |   1280x | 404.384 us |
|      CCCL_fp64emu_mid_mad | 1069547520 |    390x |   2.368 ms | 1.16% |   2.354 ms | 1.16% | 454.287G |    390x |   2.378 ms |
|     CCCL_fp64emu_high_fma | 1069547520 |    314x |   4.142 ms | 0.18% |   4.128 ms | 0.07% | 259.099G |    314x |   4.133 ms |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    378x |   1.329 ms | 0.20% |   1.315 ms | 0.17% | 813.226G |    395x |   1.321 ms |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    322x |   3.132 ms | 0.11% |   3.118 ms | 0.10% | 343.007G |    322x |   3.122 ms |
| CCCL_fp64emu_unp_high_fma | 1069547520 |    318x |   3.132 ms | 0.10% |   3.119 ms | 0.09% | 342.921G |    318x |   3.123 ms |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   div |          Native_FP64 | 267386880 |    304x |   2.445 ms | 0.34% |   2.432 ms | 0.34% | 109.964G |    304x |   2.427 ms |
|  sqrt |          Native_FP64 | 267386880 |    300x |   2.452 ms | 0.06% |   2.439 ms | 0.03% | 109.650G |    300x |   2.436 ms |
| rsqrt |          Native_FP64 | 267386880 |    106x |   1.922 ms | 0.06% |   1.909 ms | 0.03% | 140.072G |    275x |   1.907 ms |
|   div |         DF64_Opt_48b | 267386880 |    320x | 103.433 us | 0.84% |  90.112 us | 0.03% |   2.967T |   5659x |  93.486 us |
|   div |     CCCL_fp32mp2_mid | 267386880 |    718x | 105.551 us | 2.06% |  92.033 us | 2.22% |   2.905T |   5623x |  94.150 us |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    584x | 105.364 us | 4.52% |  91.942 us | 5.17% |   2.908T |   5760x |  89.174 us |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |    638x | 154.046 us | 1.31% | 140.323 us | 0.74% |   1.906T |   3677x | 139.966 us |
|   div |      uFP64_Cubic_60b | 267386880 |    470x | 373.611 us | 0.61% | 360.030 us | 0.47% | 742.679G |   1427x | 364.494 us |
|  sqrt |      uFP64_Cubic_60b | 267386880 |     84x | 263.480 us | 0.59% | 250.076 us | 0.29% |   1.069T |   2045x | 250.553 us |
| rsqrt |      uFP64_Cubic_60b | 267386880 |     62x | 257.275 us | 0.41% | 244.143 us | 0.34% |   1.095T |   2096x | 244.557 us |
|   div |       uFP64_DualPipe | 150405120 |    620x | 201.191 us | 1.81% | 187.334 us | 0.55% | 802.870G |   2763x | 192.278 us |
|   div |          uFP64_Exact | 267386880 |    572x | 503.561 us | 0.39% | 489.997 us | 0.31% | 545.691G |   1045x | 495.063 us |
|  sqrt |          uFP64_Exact | 267386880 |    500x | 358.306 us | 0.42% | 344.862 us | 0.36% | 775.344G |   1502x | 347.581 us |
| rsqrt |          uFP64_Exact | 267386880 |     22x | 269.350 us | 0.29% | 256.093 us | 0.17% |   1.044T |   2014x | 255.083 us |
|   div |     uFP64_Exact_Pure | 267386880 |    462x | 507.183 us | 0.38% | 493.551 us | 0.32% | 541.761G |   1049x | 498.518 us |
|  sqrt |     uFP64_Exact_Pure | 267386880 |     72x | 359.596 us | 0.34% | 346.426 us | 0.24% | 771.845G |   1487x | 348.657 us |
| rsqrt |     uFP64_Exact_Pure | 267386880 |     58x | 269.702 us | 0.76% | 256.072 us | 0.15% |   1.044T |   2007x | 255.028 us |
|   div |            SoftFloat | 267386880 |    372x |   1.084 ms | 0.41% |   1.070 ms | 0.39% | 249.851G |    489x |   1.068 ms |
|  sqrt |            SoftFloat | 267386880 |    398x | 786.178 us | 0.31% | 772.739 us | 0.27% | 346.025G |    671x | 773.665 us |
|  sqrt |         Mesa_float64 | 267386880 |    428x |   1.413 ms | 0.89% |   1.400 ms | 0.90% | 191.043G |    428x |   1.413 ms |
|   div | uFP64_Exact_DualPipe | 158760960 |    134x | 285.765 us | 0.30% | 272.416 us | 0.09% | 582.788G |   1890x | 277.256 us |
|   div |    CCCL_fp64emu_high | 267386880 |    356x |   1.165 ms | 0.31% |   1.152 ms | 0.28% | 232.142G |    452x |   1.154 ms |
|  sqrt |    CCCL_fp64emu_high | 267386880 |    350x |   1.039 ms | 0.24% |   1.025 ms | 0.23% | 260.804G |    509x |   1.025 ms |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    338x |   2.169 ms | 0.18% |   2.155 ms | 0.18% | 124.065G |    338x |   2.159 ms |
|   div | CCCL_fp64emu_unp_mid | 267386880 |    372x |   1.034 ms | 0.30% |   1.020 ms | 0.27% | 262.016G |    508x |   1.021 ms |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    516x | 943.507 us | 0.36% | 929.994 us | 0.35% | 287.514G |    561x | 929.520 us |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    316x |   1.847 ms | 0.18% |   1.833 ms | 0.17% | 145.855G |    316x |   1.835 ms |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   |      Method      |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   log |      Native_FP64 | 133693440 |    248x |   4.762 ms | 0.26% |   4.748 ms | 0.26% |  28.157G |    248x |   4.743 ms |
|  log2 |      Native_FP64 | 133693440 |    388x |   5.083 ms | 0.02% |   5.069 ms | 0.02% |  26.373G |    388x |   5.066 ms |
| log10 |      Native_FP64 | 133693440 |    324x |   5.082 ms | 0.03% |   5.069 ms | 0.02% |  26.377G |    324x |   5.066 ms |
| log1p |      Native_FP64 | 133693440 |    374x |   3.615 ms | 0.04% |   3.602 ms | 0.02% |  37.120G |    374x |   3.599 ms |
|   exp |      Native_FP64 | 133693440 |    328x |   2.606 ms | 0.05% |   2.593 ms | 0.02% |  51.567G |    328x |   2.590 ms |
|  exp2 |      Native_FP64 | 133693440 |    410x |   2.768 ms | 0.04% |   2.754 ms | 0.03% |  48.544G |    410x |   2.751 ms |
| expm1 |      Native_FP64 | 133693440 |    408x |   3.212 ms | 0.04% |   3.199 ms | 0.02% |  41.797G |    408x |   3.196 ms |
|   sin |      Native_FP64 | 133693440 |    330x |   3.196 ms | 0.04% |   3.182 ms | 0.03% |  42.009G |    330x |   3.180 ms |
|   cos |      Native_FP64 | 133693440 |    310x |   3.195 ms | 0.11% |   3.181 ms | 0.03% |  42.023G |    310x |   3.179 ms |
|   tan |      Native_FP64 | 133693440 |    302x |   4.340 ms | 0.02% |   4.326 ms | 0.01% |  30.903G |    302x |   4.324 ms |
|  atan |      Native_FP64 | 133693440 |    430x |   4.041 ms | 0.03% |   4.028 ms | 0.02% |  33.192G |    430x |   4.025 ms |
| atan2 |      Native_FP64 | 133693440 |    310x |   5.869 ms | 0.02% |   5.856 ms | 0.01% |  22.831G |    310x |   5.854 ms |
|   pow |      Native_FP64 | 133693440 |    304x |  13.456 ms | 0.22% |  13.441 ms | 0.01% |   9.947G |    304x |  13.439 ms |
|  cbrt |      Native_FP64 | 133693440 |    398x |   2.184 ms | 0.05% |   2.171 ms | 0.03% |  61.588G |    398x |   2.168 ms |
| hypot |      Native_FP64 | 133693440 |    344x |   2.412 ms | 0.05% |   2.398 ms | 0.03% |  55.748G |    344x |   2.396 ms |
|  sinh |      Native_FP64 | 133693440 |    328x |   1.620 ms | 0.08% |   1.606 ms | 0.06% |  83.238G |    328x |   1.604 ms |
|  cosh |      Native_FP64 | 133693440 |    348x |   3.366 ms | 0.03% |   3.353 ms | 0.02% |  39.875G |    348x |   3.350 ms |
|  tanh |      Native_FP64 | 133693440 |    302x |   2.452 ms | 0.05% |   2.439 ms | 0.03% |  54.814G |    302x |   2.436 ms |
|  erfc |      Native_FP64 | 133693440 |    372x |   9.965 ms | 0.03% |   9.952 ms | 0.01% |  13.434G |    372x |   9.949 ms |
|   log |      uFP64_Exact | 133693440 |    474x |   1.259 ms | 1.13% |   1.245 ms | 1.12% | 107.342G |    474x |   1.264 ms |
|  log2 |      uFP64_Exact | 133693440 |    354x |   1.267 ms | 0.28% |   1.254 ms | 0.26% | 106.616G |    413x |   1.256 ms |
| log10 |      uFP64_Exact | 133693440 |    340x |   1.285 ms | 0.26% |   1.272 ms | 0.24% | 105.133G |    409x |   1.274 ms |
| log1p |      uFP64_Exact | 133693440 |    346x |   1.190 ms | 0.29% |   1.177 ms | 0.26% | 113.616G |    442x |   1.179 ms |
|   exp |      uFP64_Exact | 133693440 |    386x |   1.042 ms | 0.26% |   1.028 ms | 0.25% | 130.021G |    508x |   1.028 ms |
|  exp2 |      uFP64_Exact | 133693440 |    544x |   1.041 ms | 0.26% |   1.027 ms | 0.24% | 130.129G |    544x |   1.027 ms |
| expm1 |      uFP64_Exact | 133693440 |    354x |   1.061 ms | 0.31% |   1.047 ms | 0.31% | 127.666G |    496x |   1.049 ms |
|   sin |      uFP64_Exact | 133693440 |    436x |   1.115 ms | 0.25% |   1.101 ms | 0.23% | 121.385G |    474x |   1.101 ms |
|   cos |      uFP64_Exact | 133693440 |    366x |   1.105 ms | 0.25% |   1.092 ms | 0.22% | 122.467G |    478x |   1.091 ms |
|   tan |      uFP64_Exact | 133693440 |    316x |   1.728 ms | 0.20% |   1.714 ms | 0.18% |  77.994G |    316x |   1.717 ms |
|  atan |      uFP64_Exact | 133693440 |    334x |   1.595 ms | 0.21% |   1.581 ms | 0.19% |  84.538G |    334x |   1.585 ms |
| atan2 |      uFP64_Exact | 133693440 |    350x |   1.284 ms | 0.26% |   1.271 ms | 0.24% | 105.216G |    410x |   1.273 ms |
|   pow |      uFP64_Exact | 133693440 |    318x |   2.770 ms | 0.15% |   2.756 ms | 0.14% |  48.504G |    318x |   2.763 ms |
|  cbrt |      uFP64_Exact | 133693440 |    384x | 951.271 us | 0.29% | 937.867 us | 0.27% | 142.551G |    553x | 938.967 us |
| hypot |      uFP64_Exact | 133693440 |     10x | 791.583 us | 0.06% | 778.240 us | 0.00% | 171.789G |    664x | 774.782 us |
|  sinh |      uFP64_Exact | 133693440 |    530x | 910.384 us | 0.28% | 896.900 us | 0.26% | 149.062G |    580x | 898.678 us |
|  cosh |      uFP64_Exact | 133693440 |    400x | 920.538 us | 0.27% | 907.130 us | 0.24% | 147.381G |    575x | 906.336 us |
|  tanh |      uFP64_Exact | 133693440 |    342x |   1.363 ms | 0.26% |   1.350 ms | 0.25% |  99.043G |    387x |   1.351 ms |
|  erfc |      uFP64_Exact | 133693440 |    330x |   1.205 ms | 0.24% |   1.192 ms | 0.22% | 112.193G |    436x |   1.194 ms |
|   log | uFP64_Exact_Pure | 133693440 |    338x |   1.299 ms | 0.24% |   1.286 ms | 0.21% | 103.991G |    404x |   1.289 ms |
|  log2 | uFP64_Exact_Pure | 133693440 |    338x |   1.285 ms | 0.25% |   1.272 ms | 0.23% | 105.107G |    408x |   1.275 ms |
| log10 | uFP64_Exact_Pure | 133693440 |    344x |   1.311 ms | 0.24% |   1.297 ms | 0.23% | 103.056G |    401x |   1.300 ms |
| log1p | uFP64_Exact_Pure | 133693440 |    358x |   1.208 ms | 0.27% |   1.195 ms | 0.26% | 111.896G |    436x |   1.197 ms |
|   exp | uFP64_Exact_Pure | 133693440 |    392x |   1.060 ms | 0.26% |   1.046 ms | 0.23% | 127.769G |    498x |   1.050 ms |
|  exp2 | uFP64_Exact_Pure | 133693440 |    380x |   1.064 ms | 0.29% |   1.050 ms | 0.26% | 127.318G |    497x |   1.050 ms |
| expm1 | uFP64_Exact_Pure | 133693440 |    366x |   1.082 ms | 0.25% |   1.069 ms | 0.22% | 125.099G |    485x |   1.069 ms |
|   sin | uFP64_Exact_Pure | 133693440 |    380x |   1.114 ms | 0.25% |   1.101 ms | 0.24% | 121.423G |    475x |   1.102 ms |
|   cos | uFP64_Exact_Pure | 133693440 |    374x |   1.125 ms | 0.26% |   1.112 ms | 0.24% | 120.225G |    469x |   1.112 ms |
|   tan | uFP64_Exact_Pure | 133693440 |    318x |   1.722 ms | 0.14% |   1.708 ms | 0.13% |  78.270G |    318x |   1.710 ms |
|  atan | uFP64_Exact_Pure | 133693440 |    310x |   1.609 ms | 0.20% |   1.595 ms | 0.18% |  83.799G |    327x |   1.598 ms |
| atan2 | uFP64_Exact_Pure | 133693440 |    332x |   1.303 ms | 0.22% |   1.289 ms | 0.17% | 103.704G |    404x |   1.290 ms |
|   pow | uFP64_Exact_Pure | 133693440 |    310x |   2.836 ms | 0.13% |   2.822 ms | 0.12% |  47.375G |    310x |   2.829 ms |
|  cbrt | uFP64_Exact_Pure | 133693440 |     10x | 974.119 us | 0.06% | 958.464 us | 0.00% | 139.487G |    539x | 954.398 us |
| hypot | uFP64_Exact_Pure | 133693440 |    438x | 794.539 us | 0.31% | 781.041 us | 0.27% | 171.173G |    655x | 781.584 us |
|  sinh | uFP64_Exact_Pure | 133693440 |     10x | 935.412 us | 0.10% | 919.552 us | 0.00% | 145.390G |    562x | 916.068 us |
|  cosh | uFP64_Exact_Pure | 133693440 |    404x | 939.402 us | 0.28% | 925.904 us | 0.26% | 144.392G |    561x | 925.921 us |
|  tanh | uFP64_Exact_Pure | 133693440 |    366x |   1.381 ms | 0.21% |   1.368 ms | 0.19% |  97.749G |    381x |   1.368 ms |
|  erfc | uFP64_Exact_Pure | 133693440 |    338x |   1.221 ms | 0.21% |   1.208 ms | 0.17% | 110.683G |    429x |   1.210 ms |
|   log |       uFP64_Fast | 133693440 |    370x |   1.174 ms | 0.35% |   1.161 ms | 0.19% | 115.189G |    448x |   1.166 ms |
|  log2 |       uFP64_Fast | 133693440 |    314x |   1.162 ms | 0.19% |   1.148 ms | 0.15% | 116.434G |    452x |   1.153 ms |
| log10 |       uFP64_Fast | 133693440 |    360x |   1.202 ms | 0.26% |   1.188 ms | 0.23% | 112.495G |    437x |   1.194 ms |
| log1p |       uFP64_Fast | 133693440 |    342x |   1.145 ms | 0.31% |   1.131 ms | 0.28% | 118.188G |    459x |   1.134 ms |
|   exp |       uFP64_Fast | 133693440 |    396x |   1.028 ms | 0.29% |   1.015 ms | 0.26% | 131.746G |    514x |   1.015 ms |
|  exp2 |       uFP64_Fast | 133693440 |    400x |   1.017 ms | 0.27% |   1.004 ms | 0.25% | 133.218G |    520x |   1.004 ms |
| expm1 |       uFP64_Fast | 133693440 |    358x |   1.027 ms | 0.25% |   1.013 ms | 0.23% | 131.947G |    513x |   1.014 ms |
|   sin |       uFP64_Fast | 133693440 |    406x | 936.135 us | 0.27% | 922.624 us | 0.23% | 144.906G |    563x | 923.333 us |
|   cos |       uFP64_Fast | 133693440 |    352x | 917.584 us | 0.25% | 903.994 us | 0.21% | 147.892G |    575x | 904.504 us |
|   tan |       uFP64_Fast | 133693440 |    322x |   1.545 ms | 0.21% |   1.531 ms | 0.19% |  87.314G |    340x |   1.535 ms |
|  atan |       uFP64_Fast | 133693440 |    336x |   1.438 ms | 0.25% |   1.425 ms | 0.23% |  93.850G |    365x |   1.430 ms |
| atan2 |       uFP64_Fast | 133693440 |    350x |   1.136 ms | 0.25% |   1.122 ms | 0.21% | 119.155G |    461x |   1.125 ms |
|   pow |       uFP64_Fast | 133693440 |    320x |   2.677 ms | 0.14% |   2.664 ms | 0.13% |  50.194G |    320x |   2.669 ms |
|  cbrt |       uFP64_Fast | 133693440 |    410x | 808.788 us | 0.24% | 795.428 us | 0.21% | 168.077G |    650x | 796.790 us |
| hypot |       uFP64_Fast | 133693440 |    422x | 762.472 us | 0.62% | 748.874 us | 0.29% | 178.526G |    695x | 748.993 us |
|  sinh |       uFP64_Fast | 133693440 |    418x | 715.426 us | 0.32% | 701.998 us | 0.27% | 190.447G |    723x | 706.179 us |
|  cosh |       uFP64_Fast | 133693440 |    458x | 743.868 us | 0.27% | 730.470 us | 0.21% | 183.024G |    710x | 732.024 us |
|  tanh |       uFP64_Fast | 133693440 |    330x |   1.203 ms | 0.30% |   1.189 ms | 0.27% | 112.438G |    437x |   1.192 ms |
|  erfc |       uFP64_Fast | 133693440 |    326x |   1.178 ms | 0.22% |   1.164 ms | 0.20% | 114.814G |    445x |   1.168 ms |
