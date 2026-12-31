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
Run:  [1/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.170247ms GPU, 2.195340ms CPU, 1.09s total GPU, 1.14s total wall, 500x 
Pass: Batch: 2.171091ms GPU, 1.09s total GPU, 1.09s total wall, 500x
Run:  [2/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.505611ms GPU, 0.530423ms CPU, 0.28s total GPU, 0.34s total wall, 556x 
Pass: Batch: 0.506928ms GPU, 0.52s total GPU, 0.52s total wall, 1032x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.189384ms GPU, 1.214558ms CPU, 0.42s total GPU, 0.46s total wall, 356x 
Pass: Batch: 1.185971ms GPU, 0.52s total GPU, 0.52s total wall, 441x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.476024ms GPU, 1.500096ms CPU, 0.56s total GPU, 0.60s total wall, 378x 
Pass: Batch: 1.474194ms GPU, 0.56s total GPU, 0.56s total wall, 378x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.077294ms GPU, 0.102590ms CPU, 0.03s total GPU, 0.07s total wall, 398x 
Pass: Batch: 0.075181ms GPU, 1.45s total GPU, 1.45s total wall, 19272x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.982049ms GPU, 1.005930ms CPU, 0.40s total GPU, 0.44s total wall, 404x 
Pass: Batch: 0.989488ms GPU, 0.53s total GPU, 0.53s total wall, 533x
Run:  [7/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.231824ms GPU, 0.255985ms CPU, 0.13s total GPU, 0.18s total wall, 542x 
Pass: Batch: 0.229007ms GPU, 0.50s total GPU, 0.50s total wall, 2187x
Run:  [8/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.358755ms GPU, 1.383655ms CPU, 0.92s total GPU, 0.99s total wall, 676x 
Pass: Batch: 1.354033ms GPU, 0.92s total GPU, 0.92s total wall, 676x
Run:  [9/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.878004ms GPU, 0.903238ms CPU, 0.34s total GPU, 0.39s total wall, 388x 
Pass: Batch: 0.895091ms GPU, 0.53s total GPU, 0.53s total wall, 595x
Run:  [10/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.413398ms GPU, 0.437652ms CPU, 0.27s total GPU, 0.34s total wall, 644x 
Pass: Batch: 0.413658ms GPU, 0.52s total GPU, 0.52s total wall, 1269x
Run:  [11/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.779457ms GPU, 0.804649ms CPU, 0.32s total GPU, 0.37s total wall, 410x 
Pass: Batch: 0.774844ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [12/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.582506ms GPU, 0.606973ms CPU, 0.24s total GPU, 0.28s total wall, 410x 
Pass: Batch: 0.580873ms GPU, 0.52s total GPU, 0.52s total wall, 895x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.654259ms GPU, 1.678041ms CPU, 0.61s total GPU, 0.65s total wall, 368x 
Pass: Batch: 1.652822ms GPU, 0.61s total GPU, 0.61s total wall, 368x
Run:  [14/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.994795ms GPU, 1.019061ms CPU, 0.32s total GPU, 0.35s total wall, 318x 
Pass: Batch: 1.000343ms GPU, 0.53s total GPU, 0.53s total wall, 525x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.424810ms GPU, 2.450529ms CPU, 0.77s total GPU, 0.81s total wall, 318x 
Pass: Batch: 2.420366ms GPU, 0.77s total GPU, 0.77s total wall, 318x
Run:  [16/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.659137ms GPU, 2.684258ms CPU, 1.40s total GPU, 1.46s total wall, 528x 
Pass: Batch: 2.657641ms GPU, 1.40s total GPU, 1.40s total wall, 528x
Run:  [17/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.435258ms GPU, 0.460919ms CPU, 0.15s total GPU, 0.18s total wall, 336x 
Pass: Batch: 0.436643ms GPU, 0.52s total GPU, 0.52s total wall, 1198x
Run:  [18/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.521005ms GPU, 0.545661ms CPU, 0.24s total GPU, 0.29s total wall, 460x 
Pass: Batch: 0.531313ms GPU, 0.53s total GPU, 0.53s total wall, 994x
Run:  [19/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.847179ms GPU, 0.872482ms CPU, 0.28s total GPU, 0.31s total wall, 328x 
Pass: Batch: 0.857706ms GPU, 0.53s total GPU, 0.53s total wall, 620x
Run:  [20/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.842953ms GPU, 1.867776ms CPU, 0.58s total GPU, 0.61s total wall, 314x 
Pass: Batch: 1.860292ms GPU, 0.58s total GPU, 0.58s total wall, 314x
Run:  [21/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.363055ms GPU, 1.388457ms CPU, 0.53s total GPU, 0.58s total wall, 392x 
Pass: Batch: 1.359916ms GPU, 0.53s total GPU, 0.53s total wall, 392x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.276214ms GPU, 0.301184ms CPU, 0.15s total GPU, 0.21s total wall, 546x 
Pass: Batch: 0.280422ms GPU, 0.53s total GPU, 0.53s total wall, 1882x
Run:  [23/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.037979ms GPU, 1.062637ms CPU, 0.46s total GPU, 0.51s total wall, 446x 
Pass: Batch: 1.042516ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [24/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.166403ms GPU, 0.190595ms CPU, 0.10s total GPU, 0.17s total wall, 612x 
Pass: Batch: 0.166139ms GPU, 0.52s total GPU, 0.52s total wall, 3153x
Run:  [25/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.308131ms GPU, 0.333201ms CPU, 0.15s total GPU, 0.21s total wall, 490x 
Pass: Batch: 0.308427ms GPU, 0.53s total GPU, 0.53s total wall, 1707x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.358600ms GPU, 0.383026ms CPU, 0.20s total GPU, 0.26s total wall, 562x 
Pass: Batch: 0.355163ms GPU, 0.52s total GPU, 0.52s total wall, 1451x
Run:  [27/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.984306ms GPU, 2.008087ms CPU, 1.04s total GPU, 1.09s total wall, 522x 
Pass: Batch: 1.982224ms GPU, 1.03s total GPU, 1.03s total wall, 522x
Run:  [28/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.873528ms GPU, 0.908382ms CPU, 0.29s total GPU, 0.33s total wall, 330x 
Pass: Batch: 0.874811ms GPU, 0.52s total GPU, 0.52s total wall, 599x
Run:  [29/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.195320ms GPU, 2.220001ms CPU, 1.13s total GPU, 1.19s total wall, 516x 
Pass: Batch: 2.195815ms GPU, 1.13s total GPU, 1.13s total wall, 516x
Run:  [30/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.862092ms GPU, 0.895287ms CPU, 0.38s total GPU, 0.44s total wall, 442x 
Pass: Batch: 0.871081ms GPU, 0.53s total GPU, 0.53s total wall, 606x
Run:  [31/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.163342ms GPU, 0.186775ms CPU, 0.07s total GPU, 0.11s total wall, 406x 
Pass: Batch: 0.163770ms GPU, 0.52s total GPU, 0.52s total wall, 3192x
Run:  [32/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.428400ms GPU, 0.453598ms CPU, 0.21s total GPU, 0.27s total wall, 494x 
Pass: Batch: 0.428219ms GPU, 0.52s total GPU, 0.52s total wall, 1220x
Run:  [33/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.380084ms GPU, 0.407283ms CPU, 0.20s total GPU, 0.26s total wall, 528x 
Pass: Batch: 0.377175ms GPU, 0.52s total GPU, 0.52s total wall, 1371x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.797819ms GPU, 0.823169ms CPU, 0.30s total GPU, 0.35s total wall, 380x 
Pass: Batch: 0.803140ms GPU, 0.53s total GPU, 0.53s total wall, 655x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.434931ms GPU, 0.458981ms CPU, 0.22s total GPU, 0.27s total wall, 496x 
Pass: Batch: 0.435275ms GPU, 0.52s total GPU, 0.52s total wall, 1200x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.314972ms GPU, 0.340008ms CPU, 0.17s total GPU, 0.23s total wall, 544x 
Pass: Batch: 0.324223ms GPU, 0.53s total GPU, 0.53s total wall, 1648x
Run:  [37/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.916103ms GPU, 0.940742ms CPU, 0.34s total GPU, 0.38s total wall, 372x 
Pass: Batch: 0.916942ms GPU, 0.52s total GPU, 0.52s total wall, 572x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.286856ms GPU, 0.311972ms CPU, 0.23s total GPU, 0.32s total wall, 792x 
Pass: Batch: 0.292999ms GPU, 0.53s total GPU, 0.53s total wall, 1809x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.217269ms GPU, 0.243633ms CPU, 0.12s total GPU, 0.18s total wall, 558x 
Pass: Batch: 0.218323ms GPU, 0.52s total GPU, 0.52s total wall, 2403x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.255527ms GPU, 3.280189ms CPU, 1.07s total GPU, 1.11s total wall, 330x 
Pass: Batch: 3.247470ms GPU, 1.07s total GPU, 1.07s total wall, 330x
Run:  [41/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.637585ms GPU, 1.663015ms CPU, 0.57s total GPU, 0.61s total wall, 350x 
Pass: Batch: 1.651288ms GPU, 0.58s total GPU, 0.58s total wall, 350x
Run:  [42/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.607496ms GPU, 0.631265ms CPU, 0.31s total GPU, 0.37s total wall, 512x 
Pass: Batch: 0.607201ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [43/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.523430ms GPU, 0.547690ms CPU, 0.25s total GPU, 0.30s total wall, 478x 
Pass: Batch: 0.520068ms GPU, 0.52s total GPU, 0.52s total wall, 999x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.654888ms GPU, 1.678959ms CPU, 0.58s total GPU, 0.62s total wall, 352x 
Pass: Batch: 1.658938ms GPU, 0.58s total GPU, 0.58s total wall, 352x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.300954ms GPU, 0.326091ms CPU, 0.19s total GPU, 0.25s total wall, 618x 
Pass: Batch: 0.297687ms GPU, 0.52s total GPU, 0.52s total wall, 1736x
Run:  [46/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.082237ms GPU, 0.105897ms CPU, 0.04s total GPU, 0.08s total wall, 426x 
Pass: Batch: 0.080177ms GPU, 1.46s total GPU, 1.46s total wall, 18180x
Run:  [47/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.509757ms GPU, 1.534664ms CPU, 0.52s total GPU, 0.56s total wall, 346x 
Pass: Batch: 1.567478ms GPU, 0.54s total GPU, 0.54s total wall, 346x
Run:  [48/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.259937ms GPU, 3.284633ms CPU, 1.10s total GPU, 1.14s total wall, 338x 
Pass: Batch: 3.253861ms GPU, 1.10s total GPU, 1.10s total wall, 338x
Run:  [49/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.524594ms GPU, 3.549914ms CPU, 1.80s total GPU, 1.85s total wall, 510x 
Pass: Batch: 3.519836ms GPU, 1.80s total GPU, 1.80s total wall, 510x
Run:  [50/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.364414ms GPU, 0.388982ms CPU, 0.12s total GPU, 0.15s total wall, 316x 
Pass: Batch: 0.373293ms GPU, 0.53s total GPU, 0.53s total wall, 1415x
Run:  [51/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.671690ms GPU, 1.695653ms CPU, 0.59s total GPU, 0.62s total wall, 350x 
Pass: Batch: 1.662757ms GPU, 0.58s total GPU, 0.58s total wall, 350x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.192798ms GPU, 1.216314ms CPU, 0.57s total GPU, 0.62s total wall, 480x 
Pass: Batch: 1.190966ms GPU, 0.57s total GPU, 0.57s total wall, 480x
Run:  [53/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.827720ms GPU, 0.853158ms CPU, 0.43s total GPU, 0.49s total wall, 518x 
Pass: Batch: 0.842563ms GPU, 0.53s total GPU, 0.53s total wall, 630x
Run:  [54/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.366294ms GPU, 1.391960ms CPU, 0.48s total GPU, 0.52s total wall, 354x 
Pass: Batch: 1.360875ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.953036ms GPU, 2.979161ms CPU, 1.21s total GPU, 1.26s total wall, 410x 
Pass: Batch: 2.954183ms GPU, 1.21s total GPU, 1.21s total wall, 410x
Run:  [56/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.148408ms GPU, 0.173013ms CPU, 0.07s total GPU, 0.12s total wall, 452x 
Pass: Batch: 0.146102ms GPU, 0.50s total GPU, 0.50s total wall, 3444x
Run:  [57/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.146585ms GPU, 0.170799ms CPU, 0.05s total GPU, 0.08s total wall, 312x 
Pass: Batch: 0.144909ms GPU, 0.50s total GPU, 0.50s total wall, 3476x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.611174ms GPU, 4.636867ms CPU, 1.56s total GPU, 1.60s total wall, 338x 
Pass: Batch: 4.610766ms GPU, 1.56s total GPU, 1.56s total wall, 338x
Run:  [59/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.335337ms GPU, 0.358773ms CPU, 0.15s total GPU, 0.19s total wall, 436x 
Pass: Batch: 0.345332ms GPU, 0.53s total GPU, 0.53s total wall, 1544x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.075583ms GPU, 1.100769ms CPU, 0.38s total GPU, 0.42s total wall, 352x 
Pass: Batch: 1.065536ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.826077ms GPU, 0.850581ms CPU, 0.28s total GPU, 0.32s total wall, 338x 
Pass: Batch: 0.829367ms GPU, 0.52s total GPU, 0.53s total wall, 633x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.447952ms GPU, 0.471529ms CPU, 0.16s total GPU, 0.19s total wall, 348x 
Pass: Batch: 0.448045ms GPU, 0.52s total GPU, 0.52s total wall, 1165x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.285185ms GPU, 0.309090ms CPU, 0.16s total GPU, 0.22s total wall, 560x 
Pass: Batch: 0.284818ms GPU, 0.52s total GPU, 0.52s total wall, 1829x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.286871ms GPU, 0.312327ms CPU, 0.17s total GPU, 0.23s total wall, 590x 
Pass: Batch: 0.284082ms GPU, 0.52s total GPU, 0.52s total wall, 1816x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.091450ms GPU, 0.116042ms CPU, 0.03s total GPU, 0.06s total wall, 320x 
Pass: Batch: 0.095041ms GPU, 0.52s total GPU, 0.52s total wall, 5467x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.224763ms GPU, 0.249257ms CPU, 0.10s total GPU, 0.14s total wall, 430x 
Pass: Batch: 0.219138ms GPU, 0.51s total GPU, 0.51s total wall, 2346x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.211959ms GPU, 0.236312ms CPU, 0.07s total GPU, 0.10s total wall, 314x 
Pass: Batch: 0.211169ms GPU, 0.51s total GPU, 0.51s total wall, 2424x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.110502ms GPU, 1.135459ms CPU, 0.70s total GPU, 0.77s total wall, 630x 
Pass: Batch: 1.122746ms GPU, 0.71s total GPU, 0.71s total wall, 630x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.065118ms GPU, 1.089630ms CPU, 0.37s total GPU, 0.40s total wall, 344x 
Pass: Batch: 1.060559ms GPU, 0.52s total GPU, 0.52s total wall, 493x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.178361ms GPU, 2.202820ms CPU, 1.18s total GPU, 1.24s total wall, 542x 
Pass: Batch: 2.186920ms GPU, 1.19s total GPU, 1.19s total wall, 542x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.298695ms GPU, 0.323142ms CPU, 0.12s total GPU, 0.17s total wall, 406x 
Pass: Batch: 0.307639ms GPU, 0.54s total GPU, 0.54s total wall, 1742x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.094626ms GPU, 0.118800ms CPU, 0.05s total GPU, 0.10s total wall, 484x 
Pass: Batch: 0.095899ms GPU, 0.51s total GPU, 0.51s total wall, 5366x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.001575ms GPU, 0.023541ms CPU, 0.00s total GPU, 0.04s total wall, 366x 
Pass: Batch: 0.000047ms GPU, 1.41s total GPU, 1.41s total wall, 29970517x
Skip: N/A
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.589965ms GPU, 1.613944ms CPU, 0.76s total GPU, 0.82s total wall, 480x 
Pass: Batch: 1.603006ms GPU, 0.77s total GPU, 0.77s total wall, 480x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.232848ms GPU, 0.257311ms CPU, 0.08s total GPU, 0.11s total wall, 334x 
Pass: Batch: 0.234459ms GPU, 0.52s total GPU, 0.52s total wall, 2215x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.023231ms GPU, 1.047813ms CPU, 0.70s total GPU, 0.77s total wall, 682x 
Pass: Batch: 1.033690ms GPU, 0.70s total GPU, 0.71s total wall, 682x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.932141ms GPU, 0.957254ms CPU, 0.32s total GPU, 0.36s total wall, 348x 
Pass: Batch: 0.929592ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.864701ms GPU, 1.897244ms CPU, 0.85s total GPU, 0.91s total wall, 458x 
Pass: Batch: 1.874497ms GPU, 0.86s total GPU, 0.86s total wall, 458x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.547898ms GPU, 2.572670ms CPU, 0.97s total GPU, 1.01s total wall, 380x 
Pass: Batch: 2.542131ms GPU, 0.97s total GPU, 0.97s total wall, 380x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.552374ms GPU, 2.576965ms CPU, 0.91s total GPU, 0.95s total wall, 358x 
Pass: Batch: 2.546142ms GPU, 0.91s total GPU, 0.91s total wall, 358x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.642910ms GPU, 1.666473ms CPU, 0.50s total GPU, 0.53s total wall, 302x 
Pass: Batch: 1.641363ms GPU, 0.52s total GPU, 0.52s total wall, 319x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.560953ms GPU, 0.584466ms CPU, 0.26s total GPU, 0.31s total wall, 468x 
Pass: Batch: 0.566878ms GPU, 0.53s total GPU, 0.53s total wall, 931x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.397359ms GPU, 0.421129ms CPU, 0.15s total GPU, 0.20s total wall, 390x 
Pass: Batch: 0.402981ms GPU, 0.53s total GPU, 0.53s total wall, 1311x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.303275ms GPU, 0.327376ms CPU, 0.17s total GPU, 0.22s total wall, 546x 
Pass: Batch: 0.301666ms GPU, 0.52s total GPU, 0.52s total wall, 1718x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.570873ms GPU, 0.596207ms CPU, 0.21s total GPU, 0.25s total wall, 372x 
Pass: Batch: 0.581279ms GPU, 0.53s total GPU, 0.53s total wall, 913x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.394278ms GPU, 0.417874ms CPU, 0.16s total GPU, 0.21s total wall, 418x 
Pass: Batch: 0.400877ms GPU, 0.53s total GPU, 0.53s total wall, 1324x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.303978ms GPU, 0.328031ms CPU, 0.15s total GPU, 0.21s total wall, 506x 
Pass: Batch: 0.302501ms GPU, 0.52s total GPU, 0.52s total wall, 1718x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.127716ms GPU, 5.152557ms CPU, 1.63s total GPU, 1.67s total wall, 318x 
Pass: Batch: 5.121131ms GPU, 1.63s total GPU, 1.63s total wall, 318x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.463665ms GPU, 5.487474ms CPU, 1.65s total GPU, 1.68s total wall, 302x 
Pass: Batch: 5.462426ms GPU, 1.65s total GPU, 1.65s total wall, 302x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.463885ms GPU, 5.488544ms CPU, 1.95s total GPU, 1.98s total wall, 356x 
Pass: Batch: 5.462502ms GPU, 1.94s total GPU, 1.94s total wall, 356x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.823907ms GPU, 8.849149ms CPU, 5.44s total GPU, 5.50s total wall, 616x 
Pass: Batch: 8.802856ms GPU, 5.42s total GPU, 5.42s total wall, 616x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.696382ms GPU, 2.720770ms CPU, 1.00s total GPU, 1.04s total wall, 370x 
Pass: Batch: 2.694999ms GPU, 1.00s total GPU, 1.00s total wall, 370x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.862912ms GPU, 2.898427ms CPU, 1.75s total GPU, 1.83s total wall, 612x 
Pass: Batch: 2.861444ms GPU, 1.75s total GPU, 1.75s total wall, 612x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.320946ms GPU, 3.344297ms CPU, 1.34s total GPU, 1.38s total wall, 402x 
Pass: Batch: 3.319408ms GPU, 1.33s total GPU, 1.33s total wall, 402x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.087441ms GPU, 3.112493ms CPU, 1.12s total GPU, 1.16s total wall, 364x 
Pass: Batch: 3.086060ms GPU, 1.12s total GPU, 1.12s total wall, 364x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.080679ms GPU, 3.106146ms CPU, 1.30s total GPU, 1.35s total wall, 422x 
Pass: Batch: 3.079311ms GPU, 1.30s total GPU, 1.30s total wall, 422x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.336975ms GPU, 4.360660ms CPU, 1.56s total GPU, 1.60s total wall, 360x 
Pass: Batch: 4.335553ms GPU, 1.56s total GPU, 1.56s total wall, 360x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.184417ms GPU, 4.210200ms CPU, 1.60s total GPU, 1.64s total wall, 382x 
Pass: Batch: 4.182935ms GPU, 1.60s total GPU, 1.60s total wall, 382x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.281484ms GPU, 6.306341ms CPU, 2.05s total GPU, 2.08s total wall, 326x 
Pass: Batch: 6.279988ms GPU, 2.05s total GPU, 2.05s total wall, 326x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.163603ms GPU, 14.190725ms CPU, 5.44s total GPU, 5.48s total wall, 384x 
Pass: Batch: 14.162314ms GPU, 5.44s total GPU, 5.44s total wall, 384x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.580428ms GPU, 2.607598ms CPU, 1.10s total GPU, 1.15s total wall, 426x 
Pass: Batch: 2.578764ms GPU, 1.10s total GPU, 1.10s total wall, 426x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.491509ms GPU, 2.516465ms CPU, 1.06s total GPU, 1.11s total wall, 426x 
Pass: Batch: 2.489897ms GPU, 1.06s total GPU, 1.06s total wall, 426x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.661418ms GPU, 1.685411ms CPU, 0.54s total GPU, 0.57s total wall, 324x 
Pass: Batch: 1.659879ms GPU, 0.54s total GPU, 0.54s total wall, 324x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.646401ms GPU, 3.670863ms CPU, 1.54s total GPU, 1.58s total wall, 422x 
Pass: Batch: 3.644979ms GPU, 1.54s total GPU, 1.54s total wall, 422x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.267617ms GPU, 6.291458ms CPU, 1.97s total GPU, 2.00s total wall, 314x 
Pass: Batch: 6.265856ms GPU, 1.97s total GPU, 1.97s total wall, 314x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.358702ms GPU, 10.383614ms CPU, 3.34s total GPU, 3.37s total wall, 322x 
Pass: Batch: 10.357200ms GPU, 3.34s total GPU, 3.34s total wall, 322x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.279202ms GPU, 5.303253ms CPU, 2.02s total GPU, 2.05s total wall, 382x 
Pass: Batch: 5.277637ms GPU, 2.02s total GPU, 2.02s total wall, 382x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.618154ms GPU, 5.642073ms CPU, 2.45s total GPU, 2.49s total wall, 436x 
Pass: Batch: 5.616539ms GPU, 2.45s total GPU, 2.45s total wall, 436x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.618218ms GPU, 5.642249ms CPU, 2.13s total GPU, 2.17s total wall, 380x 
Pass: Batch: 5.616554ms GPU, 2.13s total GPU, 2.13s total wall, 380x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 9.003509ms GPU, 9.027177ms CPU, 3.08s total GPU, 3.11s total wall, 342x 
Pass: Batch: 9.001699ms GPU, 3.08s total GPU, 3.08s total wall, 342x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.871487ms GPU, 2.908087ms CPU, 1.01s total GPU, 1.05s total wall, 350x 
Pass: Batch: 2.869994ms GPU, 1.00s total GPU, 1.00s total wall, 350x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.037886ms GPU, 3.062143ms CPU, 1.11s total GPU, 1.15s total wall, 366x 
Pass: Batch: 3.036342ms GPU, 1.11s total GPU, 1.11s total wall, 366x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.842045ms GPU, 3.866661ms CPU, 1.26s total GPU, 1.29s total wall, 328x 
Pass: Batch: 3.840484ms GPU, 1.26s total GPU, 1.26s total wall, 328x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.300376ms GPU, 3.324246ms CPU, 1.32s total GPU, 1.36s total wall, 400x 
Pass: Batch: 3.298524ms GPU, 1.32s total GPU, 1.32s total wall, 400x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.301561ms GPU, 3.327462ms CPU, 1.53s total GPU, 1.57s total wall, 462x 
Pass: Batch: 3.299778ms GPU, 1.52s total GPU, 1.52s total wall, 462x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.763927ms GPU, 5.788758ms CPU, 3.27s total GPU, 3.33s total wall, 568x 
Pass: Batch: 5.762423ms GPU, 3.27s total GPU, 3.27s total wall, 568x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.991825ms GPU, 5.017275ms CPU, 1.79s total GPU, 1.82s total wall, 358x 
Pass: Batch: 4.990301ms GPU, 1.79s total GPU, 1.79s total wall, 358x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.463167ms GPU, 6.487591ms CPU, 2.46s total GPU, 2.49s total wall, 380x 
Pass: Batch: 6.461682ms GPU, 2.46s total GPU, 2.46s total wall, 380x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 14.346123ms GPU, 14.370281ms CPU, 4.42s total GPU, 4.45s total wall, 308x 
Pass: Batch: 14.344854ms GPU, 4.42s total GPU, 4.42s total wall, 308x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.765068ms GPU, 2.790461ms CPU, 0.84s total GPU, 0.87s total wall, 304x 
Pass: Batch: 2.763429ms GPU, 0.84s total GPU, 0.84s total wall, 304x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.667746ms GPU, 2.692678ms CPU, 0.81s total GPU, 0.84s total wall, 302x 
Pass: Batch: 2.666255ms GPU, 0.81s total GPU, 0.81s total wall, 302x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.722978ms GPU, 6.746743ms CPU, 3.64s total GPU, 3.70s total wall, 542x 
Pass: Batch: 6.721538ms GPU, 3.64s total GPU, 3.64s total wall, 542x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.824972ms GPU, 3.849596ms CPU, 1.32s total GPU, 1.35s total wall, 344x 
Pass: Batch: 3.823307ms GPU, 1.32s total GPU, 1.32s total wall, 344x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.456400ms GPU, 6.481748ms CPU, 3.58s total GPU, 3.63s total wall, 554x 
Pass: Batch: 6.454910ms GPU, 3.58s total GPU, 3.58s total wall, 554x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.540775ms GPU, 10.565155ms CPU, 3.75s total GPU, 3.79s total wall, 356x 
Pass: Batch: 10.539183ms GPU, 3.75s total GPU, 3.75s total wall, 356x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.651351ms GPU, 2.675932ms CPU, 1.94s total GPU, 1.99s total wall, 730x 
Pass: Batch: 2.674803ms GPU, 1.95s total GPU, 1.95s total wall, 730x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.540361ms GPU, 3.565277ms CPU, 1.66s total GPU, 1.70s total wall, 470x 
Pass: Batch: 3.536807ms GPU, 1.66s total GPU, 1.66s total wall, 470x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.755493ms GPU, 3.779191ms CPU, 1.83s total GPU, 1.86s total wall, 486x 
Pass: Batch: 3.751639ms GPU, 1.82s total GPU, 1.82s total wall, 486x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.881814ms GPU, 5.908431ms CPU, 4.15s total GPU, 4.21s total wall, 706x 
Pass: Batch: 5.872203ms GPU, 4.15s total GPU, 4.15s total wall, 706x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.824210ms GPU, 1.849076ms CPU, 0.92s total GPU, 0.96s total wall, 502x 
Pass: Batch: 1.823611ms GPU, 0.92s total GPU, 0.92s total wall, 502x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.940940ms GPU, 1.965575ms CPU, 1.03s total GPU, 1.08s total wall, 532x 
Pass: Batch: 1.940132ms GPU, 1.03s total GPU, 1.03s total wall, 532x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.551484ms GPU, 3.576106ms CPU, 2.44s total GPU, 2.49s total wall, 686x 
Pass: Batch: 3.546266ms GPU, 2.43s total GPU, 2.43s total wall, 686x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.456871ms GPU, 4.481705ms CPU, 3.13s total GPU, 3.19s total wall, 702x 
Pass: Batch: 4.447705ms GPU, 3.12s total GPU, 3.12s total wall, 702x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.131293ms GPU, 4.155842ms CPU, 2.16s total GPU, 2.21s total wall, 524x 
Pass: Batch: 4.122679ms GPU, 2.16s total GPU, 2.16s total wall, 524x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.275300ms GPU, 10.300248ms CPU, 8.61s total GPU, 8.68s total wall, 838x 
Pass: Batch: 10.263315ms GPU, 8.60s total GPU, 8.60s total wall, 838x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.393441ms GPU, 7.418194ms CPU, 4.85s total GPU, 4.90s total wall, 656x 
Pass: Batch: 7.388972ms GPU, 4.85s total GPU, 4.85s total wall, 656x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.212354ms GPU, 9.237568ms CPU, 5.45s total GPU, 5.50s total wall, 592x 
Pass: Batch: 9.203487ms GPU, 5.45s total GPU, 5.45s total wall, 592x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.940603ms GPU, 9.965615ms CPU, 6.54s total GPU, 6.59s total wall, 658x 
Pass: Batch: 9.925556ms GPU, 6.53s total GPU, 6.53s total wall, 658x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.070191ms GPU, 3.094901ms CPU, 2.16s total GPU, 2.21s total wall, 702x 
Pass: Batch: 3.073475ms GPU, 2.16s total GPU, 2.16s total wall, 702x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.421131ms GPU, 3.445127ms CPU, 2.22s total GPU, 2.27s total wall, 648x 
Pass: Batch: 3.426748ms GPU, 2.22s total GPU, 2.22s total wall, 648x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.869539ms GPU, 6.894407ms CPU, 3.71s total GPU, 3.75s total wall, 540x 
Pass: Batch: 6.852323ms GPU, 3.70s total GPU, 3.70s total wall, 540x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.878169ms GPU, 4.903678ms CPU, 3.09s total GPU, 3.14s total wall, 634x 
Pass: Batch: 4.875440ms GPU, 3.09s total GPU, 3.09s total wall, 634x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.726167ms GPU, 6.750833ms CPU, 4.09s total GPU, 4.14s total wall, 608x 
Pass: Batch: 6.716861ms GPU, 4.08s total GPU, 4.08s total wall, 608x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.431195ms GPU, 10.455639ms CPU, 8.18s total GPU, 8.24s total wall, 784x 
Pass: Batch: 10.423855ms GPU, 8.17s total GPU, 8.17s total wall, 784x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.448638ms GPU, 4.472761ms CPU, 1.47s total GPU, 1.49s total wall, 330x 
Pass: Batch: 4.444681ms GPU, 1.47s total GPU, 1.47s total wall, 330x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.550238ms GPU, 4.575286ms CPU, 2.38s total GPU, 2.43s total wall, 524x 
Pass: Batch: 4.546830ms GPU, 2.38s total GPU, 2.38s total wall, 524x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.756272ms GPU, 4.780747ms CPU, 2.05s total GPU, 2.08s total wall, 430x 
Pass: Batch: 4.750686ms GPU, 2.04s total GPU, 2.04s total wall, 430x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.811338ms GPU, 8.837125ms CPU, 3.98s total GPU, 4.02s total wall, 452x 
Pass: Batch: 8.801348ms GPU, 3.98s total GPU, 3.98s total wall, 452x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.861883ms GPU, 1.886898ms CPU, 0.79s total GPU, 0.83s total wall, 424x 
Pass: Batch: 1.860463ms GPU, 0.79s total GPU, 0.79s total wall, 424x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.007117ms GPU, 2.031622ms CPU, 0.87s total GPU, 0.91s total wall, 434x 
Pass: Batch: 2.009119ms GPU, 0.87s total GPU, 0.87s total wall, 434x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.988848ms GPU, 5.014324ms CPU, 3.12s total GPU, 3.17s total wall, 626x 
Pass: Batch: 4.980980ms GPU, 3.12s total GPU, 3.12s total wall, 626x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.335231ms GPU, 7.360583ms CPU, 5.85s total GPU, 5.92s total wall, 798x 
Pass: Batch: 7.328344ms GPU, 5.85s total GPU, 5.85s total wall, 798x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.242042ms GPU, 7.268028ms CPU, 5.50s total GPU, 5.57s total wall, 760x 
Pass: Batch: 7.237238ms GPU, 5.50s total GPU, 5.50s total wall, 760x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.589630ms GPU, 16.615694ms CPU, 13.67s total GPU, 13.74s total wall, 824x 
Pass: Batch: 16.579288ms GPU, 13.66s total GPU, 13.66s total wall, 824x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.045416ms GPU, 9.070405ms CPU, 7.09s total GPU, 7.16s total wall, 784x 
Pass: Batch: 9.040336ms GPU, 7.09s total GPU, 7.09s total wall, 784x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.879892ms GPU, 14.905771ms CPU, 12.71s total GPU, 12.78s total wall, 854x 
Pass: Batch: 14.853337ms GPU, 12.68s total GPU, 12.68s total wall, 854x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.343530ms GPU, 11.368929ms CPU, 8.98s total GPU, 9.05s total wall, 792x 
Pass: Batch: 11.328911ms GPU, 8.97s total GPU, 8.97s total wall, 792x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.114137ms GPU, 3.139086ms CPU, 1.73s total GPU, 1.78s total wall, 556x 
Pass: Batch: 3.112866ms GPU, 1.73s total GPU, 1.73s total wall, 556x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.480174ms GPU, 3.505104ms CPU, 1.44s total GPU, 1.48s total wall, 414x 
Pass: Batch: 3.478085ms GPU, 1.44s total GPU, 1.44s total wall, 414x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.810236ms GPU, 10.835102ms CPU, 7.98s total GPU, 8.04s total wall, 738x 
Pass: Batch: 10.795102ms GPU, 7.97s total GPU, 7.97s total wall, 738x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.321638ms GPU, 6.346320ms CPU, 3.27s total GPU, 3.32s total wall, 518x 
Pass: Batch: 6.317827ms GPU, 3.27s total GPU, 3.27s total wall, 518x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.897986ms GPU, 6.924118ms CPU, 4.30s total GPU, 4.36s total wall, 624x 
Pass: Batch: 6.889498ms GPU, 4.30s total GPU, 4.30s total wall, 624x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 42.397041ms GPU, 42.424434ms CPU, 15.01s total GPU, 15.04s total wall, 354x 
Pass: Batch: 42.376025ms GPU, 15.00s total GPU, 15.00s total wall, 354x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.397347ms GPU, 1.421595ms CPU, 0.58s total GPU, 0.63s total wall, 418x 
Pass: Batch: 1.416435ms GPU, 0.59s total GPU, 0.59s total wall, 418x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.405563ms GPU, 1.430046ms CPU, 0.47s total GPU, 0.50s total wall, 332x 
Pass: Batch: 1.407396ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.468549ms GPU, 1.493477ms CPU, 0.83s total GPU, 0.89s total wall, 566x 
Pass: Batch: 1.473469ms GPU, 0.83s total GPU, 0.83s total wall, 566x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.462358ms GPU, 1.487212ms CPU, 1.12s total GPU, 1.20s total wall, 766x 
Pass: Batch: 1.477009ms GPU, 1.13s total GPU, 1.13s total wall, 766x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.322500ms GPU, 1.346227ms CPU, 0.42s total GPU, 0.45s total wall, 316x 
Pass: Batch: 1.319214ms GPU, 0.52s total GPU, 0.52s total wall, 396x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.337046ms GPU, 1.360525ms CPU, 0.49s total GPU, 0.53s total wall, 370x 
Pass: Batch: 1.334964ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.359641ms GPU, 1.385048ms CPU, 0.61s total GPU, 0.66s total wall, 448x 
Pass: Batch: 1.366407ms GPU, 0.61s total GPU, 0.61s total wall, 448x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.135637ms GPU, 1.161730ms CPU, 0.53s total GPU, 0.59s total wall, 470x 
Pass: Batch: 1.135132ms GPU, 0.53s total GPU, 0.53s total wall, 470x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.128363ms GPU, 1.152444ms CPU, 0.51s total GPU, 0.56s total wall, 454x 
Pass: Batch: 1.126548ms GPU, 0.52s total GPU, 0.52s total wall, 465x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.810423ms GPU, 1.834933ms CPU, 0.77s total GPU, 0.82s total wall, 428x 
Pass: Batch: 1.816215ms GPU, 0.78s total GPU, 0.78s total wall, 428x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.717204ms GPU, 2.741723ms CPU, 1.20s total GPU, 1.25s total wall, 442x 
Pass: Batch: 2.710945ms GPU, 1.20s total GPU, 1.20s total wall, 442x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.298227ms GPU, 2.323163ms CPU, 1.20s total GPU, 1.26s total wall, 524x 
Pass: Batch: 2.309025ms GPU, 1.21s total GPU, 1.21s total wall, 524x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.016015ms GPU, 4.040856ms CPU, 2.33s total GPU, 2.39s total wall, 580x 
Pass: Batch: 4.027556ms GPU, 2.34s total GPU, 2.34s total wall, 580x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.989688ms GPU, 1.014850ms CPU, 0.30s total GPU, 0.33s total wall, 300x 
Pass: Batch: 0.995391ms GPU, 0.53s total GPU, 0.53s total wall, 529x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.863809ms GPU, 0.896650ms CPU, 0.30s total GPU, 0.34s total wall, 344x 
Pass: Batch: 0.870065ms GPU, 0.53s total GPU, 0.53s total wall, 605x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.867244ms GPU, 0.891976ms CPU, 0.29s total GPU, 0.34s total wall, 340x 
Pass: Batch: 0.867209ms GPU, 0.52s total GPU, 0.52s total wall, 604x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.853979ms GPU, 0.880840ms CPU, 0.30s total GPU, 0.34s total wall, 348x 
Pass: Batch: 0.852967ms GPU, 0.52s total GPU, 0.52s total wall, 614x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.512448ms GPU, 1.537841ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.529089ms GPU, 0.53s total GPU, 0.53s total wall, 347x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.654326ms GPU, 1.679095ms CPU, 0.54s total GPU, 0.57s total wall, 324x 
Pass: Batch: 1.658321ms GPU, 0.54s total GPU, 0.54s total wall, 324x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.605382ms GPU, 1.629960ms CPU, 0.51s total GPU, 0.54s total wall, 320x 
Pass: Batch: 1.602130ms GPU, 0.52s total GPU, 0.52s total wall, 326x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.597646ms GPU, 1.622288ms CPU, 0.83s total GPU, 0.88s total wall, 520x 
Pass: Batch: 1.586158ms GPU, 0.82s total GPU, 0.82s total wall, 520x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.651036ms GPU, 1.675816ms CPU, 0.54s total GPU, 0.57s total wall, 326x 
Pass: Batch: 1.646887ms GPU, 0.54s total GPU, 0.54s total wall, 326x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.674679ms GPU, 2.698682ms CPU, 1.05s total GPU, 1.09s total wall, 394x 
Pass: Batch: 2.670049ms GPU, 1.05s total GPU, 1.05s total wall, 394x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.442258ms GPU, 1.466668ms CPU, 0.69s total GPU, 0.73s total wall, 476x 
Pass: Batch: 1.439071ms GPU, 0.68s total GPU, 0.69s total wall, 476x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.450911ms GPU, 1.475816ms CPU, 0.52s total GPU, 0.56s total wall, 360x 
Pass: Batch: 1.446458ms GPU, 0.52s total GPU, 0.52s total wall, 361x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.566994ms GPU, 2.591541ms CPU, 1.19s total GPU, 1.23s total wall, 462x 
Pass: Batch: 2.563675ms GPU, 1.18s total GPU, 1.18s total wall, 462x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.337257ms GPU, 3.362512ms CPU, 1.54s total GPU, 1.59s total wall, 462x 
Pass: Batch: 3.334761ms GPU, 1.54s total GPU, 1.54s total wall, 462x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.292153ms GPU, 3.316681ms CPU, 1.28s total GPU, 1.32s total wall, 390x 
Pass: Batch: 3.288665ms GPU, 1.28s total GPU, 1.28s total wall, 390x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.733053ms GPU, 3.757051ms CPU, 1.34s total GPU, 1.38s total wall, 360x 
Pass: Batch: 3.733276ms GPU, 1.34s total GPU, 1.34s total wall, 360x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.909484ms GPU, 2.933575ms CPU, 1.09s total GPU, 1.13s total wall, 376x 
Pass: Batch: 2.907362ms GPU, 1.09s total GPU, 1.09s total wall, 376x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.332895ms GPU, 3.357531ms CPU, 1.29s total GPU, 1.32s total wall, 386x 
Pass: Batch: 3.330581ms GPU, 1.29s total GPU, 1.29s total wall, 386x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.477208ms GPU, 4.501372ms CPU, 1.76s total GPU, 1.80s total wall, 394x 
Pass: Batch: 4.475540ms GPU, 1.76s total GPU, 1.76s total wall, 394x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.059935ms GPU, 1.084409ms CPU, 0.47s total GPU, 0.52s total wall, 448x 
Pass: Batch: 1.060094ms GPU, 0.52s total GPU, 0.52s total wall, 492x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.850236ms GPU, 0.874760ms CPU, 0.55s total GPU, 0.61s total wall, 642x 
Pass: Batch: 0.852547ms GPU, 0.55s total GPU, 0.55s total wall, 642x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.525499ms GPU, 2.550223ms CPU, 1.18s total GPU, 1.22s total wall, 466x 
Pass: Batch: 2.515708ms GPU, 1.17s total GPU, 1.17s total wall, 466x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.432494ms GPU, 2.456734ms CPU, 1.35s total GPU, 1.40s total wall, 554x 
Pass: Batch: 2.413614ms GPU, 1.34s total GPU, 1.34s total wall, 554x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.687075ms GPU, 1.711194ms CPU, 1.07s total GPU, 1.13s total wall, 634x 
Pass: Batch: 1.686803ms GPU, 1.07s total GPU, 1.07s total wall, 634x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.050799ms GPU, 9.076363ms CPU, 2.93s total GPU, 2.96s total wall, 324x 
Pass: Batch: 9.048993ms GPU, 2.93s total GPU, 2.93s total wall, 324x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.696460ms GPU, 2.721026ms CPU, 1.39s total GPU, 1.43s total wall, 514x 
Pass: Batch: 2.706263ms GPU, 1.39s total GPU, 1.39s total wall, 514x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.621308ms GPU, 3.646502ms CPU, 1.22s total GPU, 1.24s total wall, 336x 
Pass: Batch: 3.614299ms GPU, 1.21s total GPU, 1.21s total wall, 336x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.744655ms GPU, 3.768888ms CPU, 1.50s total GPU, 1.53s total wall, 400x 
Pass: Batch: 3.740539ms GPU, 1.50s total GPU, 1.50s total wall, 400x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.092922ms GPU, 4.117714ms CPU, 2.10s total GPU, 2.14s total wall, 512x 
Pass: Batch: 4.083770ms GPU, 2.09s total GPU, 2.09s total wall, 512x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.840634ms GPU, 1.864699ms CPU, 0.78s total GPU, 0.82s total wall, 424x 
Pass: Batch: 1.839962ms GPU, 0.78s total GPU, 0.78s total wall, 424x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.956815ms GPU, 1.981578ms CPU, 0.82s total GPU, 0.85s total wall, 418x 
Pass: Batch: 1.953924ms GPU, 0.82s total GPU, 0.82s total wall, 418x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.544745ms GPU, 3.569262ms CPU, 1.56s total GPU, 1.60s total wall, 440x 
Pass: Batch: 3.535292ms GPU, 1.56s total GPU, 1.56s total wall, 440x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.469340ms GPU, 4.494039ms CPU, 3.54s total GPU, 3.61s total wall, 792x 
Pass: Batch: 4.461089ms GPU, 3.53s total GPU, 3.53s total wall, 792x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.916383ms GPU, 3.939954ms CPU, 2.49s total GPU, 2.54s total wall, 636x 
Pass: Batch: 3.903382ms GPU, 2.48s total GPU, 2.48s total wall, 636x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.276287ms GPU, 10.301146ms CPU, 9.56s total GPU, 9.64s total wall, 930x 
Pass: Batch: 10.264489ms GPU, 9.55s total GPU, 9.55s total wall, 930x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.426564ms GPU, 7.451326ms CPU, 4.68s total GPU, 4.73s total wall, 630x 
Pass: Batch: 7.418729ms GPU, 4.67s total GPU, 4.67s total wall, 630x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.197975ms GPU, 9.222791ms CPU, 8.04s total GPU, 8.11s total wall, 874x 
Pass: Batch: 9.189773ms GPU, 8.03s total GPU, 8.03s total wall, 874x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.919386ms GPU, 9.945535ms CPU, 6.59s total GPU, 6.64s total wall, 664x 
Pass: Batch: 9.905590ms GPU, 6.58s total GPU, 6.58s total wall, 664x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.086083ms GPU, 3.110915ms CPU, 2.28s total GPU, 2.34s total wall, 738x 
Pass: Batch: 3.096036ms GPU, 2.28s total GPU, 2.28s total wall, 738x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.429316ms GPU, 3.453833ms CPU, 2.02s total GPU, 2.07s total wall, 590x 
Pass: Batch: 3.435766ms GPU, 2.03s total GPU, 2.03s total wall, 590x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.841160ms GPU, 6.866264ms CPU, 4.86s total GPU, 4.91s total wall, 710x 
Pass: Batch: 6.823330ms GPU, 4.84s total GPU, 4.84s total wall, 710x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.876589ms GPU, 4.902965ms CPU, 2.09s total GPU, 2.12s total wall, 428x 
Pass: Batch: 4.875003ms GPU, 2.09s total GPU, 2.09s total wall, 428x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.743801ms GPU, 6.769354ms CPU, 4.99s total GPU, 5.05s total wall, 740x 
Pass: Batch: 6.724912ms GPU, 4.98s total GPU, 4.98s total wall, 740x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.515923ms GPU, 7.541494ms CPU, 4.28s total GPU, 4.33s total wall, 570x 
Pass: Batch: 7.511329ms GPU, 4.28s total GPU, 4.28s total wall, 570x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.464860ms GPU, 4.489741ms CPU, 1.91s total GPU, 1.95s total wall, 428x 
Pass: Batch: 4.459561ms GPU, 1.91s total GPU, 1.91s total wall, 428x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.485082ms GPU, 4.509326ms CPU, 2.66s total GPU, 2.71s total wall, 594x 
Pass: Batch: 4.481422ms GPU, 2.66s total GPU, 2.66s total wall, 594x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.718132ms GPU, 4.744554ms CPU, 1.70s total GPU, 1.73s total wall, 360x 
Pass: Batch: 4.712109ms GPU, 1.70s total GPU, 1.70s total wall, 360x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.869348ms GPU, 8.894920ms CPU, 8.57s total GPU, 8.65s total wall, 966x 
Pass: Batch: 8.840119ms GPU, 8.54s total GPU, 8.54s total wall, 966x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.864965ms GPU, 1.890172ms CPU, 0.84s total GPU, 0.87s total wall, 448x 
Pass: Batch: 1.862445ms GPU, 0.83s total GPU, 0.83s total wall, 448x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.010825ms GPU, 2.035443ms CPU, 1.21s total GPU, 1.26s total wall, 604x 
Pass: Batch: 2.007940ms GPU, 1.21s total GPU, 1.21s total wall, 604x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.985765ms GPU, 5.010344ms CPU, 2.94s total GPU, 2.99s total wall, 590x 
Pass: Batch: 4.979075ms GPU, 2.94s total GPU, 2.94s total wall, 590x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.361633ms GPU, 7.386587ms CPU, 5.15s total GPU, 5.21s total wall, 700x 
Pass: Batch: 7.353210ms GPU, 5.15s total GPU, 5.15s total wall, 700x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.235968ms GPU, 7.260914ms CPU, 4.21s total GPU, 4.26s total wall, 582x 
Pass: Batch: 7.225488ms GPU, 4.21s total GPU, 4.21s total wall, 582x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.606237ms GPU, 16.631377ms CPU, 11.09s total GPU, 11.15s total wall, 668x 
Pass: Batch: 16.595569ms GPU, 11.09s total GPU, 11.09s total wall, 668x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.019606ms GPU, 9.044149ms CPU, 5.81s total GPU, 5.86s total wall, 644x 
Pass: Batch: 9.012995ms GPU, 5.80s total GPU, 5.80s total wall, 644x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.840201ms GPU, 10.865324ms CPU, 6.76s total GPU, 6.81s total wall, 624x 
Pass: Batch: 10.833728ms GPU, 6.76s total GPU, 6.76s total wall, 624x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.319837ms GPU, 11.344740ms CPU, 6.91s total GPU, 6.95s total wall, 610x 
Pass: Batch: 11.296201ms GPU, 6.89s total GPU, 6.89s total wall, 610x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.109908ms GPU, 3.134209ms CPU, 1.40s total GPU, 1.44s total wall, 450x 
Pass: Batch: 3.111378ms GPU, 1.40s total GPU, 1.40s total wall, 450x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.499176ms GPU, 3.522850ms CPU, 1.39s total GPU, 1.43s total wall, 398x 
Pass: Batch: 3.497454ms GPU, 1.39s total GPU, 1.39s total wall, 398x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.797113ms GPU, 10.822191ms CPU, 5.81s total GPU, 5.85s total wall, 538x 
Pass: Batch: 10.780857ms GPU, 5.80s total GPU, 5.80s total wall, 538x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.316546ms GPU, 6.341570ms CPU, 5.09s total GPU, 5.16s total wall, 806x 
Pass: Batch: 6.312480ms GPU, 5.09s total GPU, 5.09s total wall, 806x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.882783ms GPU, 6.908260ms CPU, 4.86s total GPU, 4.92s total wall, 706x 
Pass: Batch: 6.875348ms GPU, 4.85s total GPU, 4.85s total wall, 706x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 42.314534ms GPU, 42.340303ms CPU, 14.98s total GPU, 15.01s total wall, 354x 
Pass: Batch: 42.269708ms GPU, 14.96s total GPU, 14.96s total wall, 354x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|             SoftFloat | 805306368 |    500x |   2.195 ms | 0.39% |   2.170 ms | 0.22% | 371.067G |    500x |   2.171 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 603979776 |    556x | 530.423 us | 1.12% | 505.611 us | 0.12% |   1.195T |   1032x | 506.928 us |       finite |
|  CCCL_fp64emu_unp_mid | 805306368 |    356x |   1.215 ms | 0.67% |   1.189 ms | 0.52% | 677.078G |    441x |   1.186 ms | rel 4.54e-15 |
|      CCCL_fp64emu_mid | 805306368 |    378x |   1.500 ms | 0.19% |   1.476 ms | 0.03% | 545.591G |    378x |   1.474 ms | rel 4.11e-15 |
|             BFP64_58b | 805306368 |    398x | 102.590 us | 9.28% |  77.294 us | 0.65% |  10.419T |  19272x |  75.181 us |       finite |
|           uFP64_Exact | 805306368 |    404x |   1.006 ms | 0.31% | 982.049 us | 0.15% | 820.026G |    533x | 989.488 us |        0 ULP |
|      CCCL_fp32mp2_mid | 805306368 |    542x | 255.985 us | 3.22% | 231.824 us | 2.25% |   3.474T |   2187x | 229.007 us | rel 8.22e-15 |
|           Native_FP64 | 805306368 |    676x |   1.384 ms | 0.57% |   1.359 ms | 0.33% | 592.680G |    676x |   1.354 ms |        0 ULP |
|              TF72_72b | 805306368 |    388x | 903.238 us | 1.06% | 878.004 us | 0.88% | 917.202G |    595x | 895.091 us | rel 4.54e-15 |
|              DF64_48b | 805306368 |    644x | 437.652 us | 1.50% | 413.398 us | 1.16% |   1.948T |   1269x | 413.658 us | rel 2.57e-14 |
|             uFP64_61b | 805306368 |    410x | 804.649 us | 1.28% | 779.457 us | 0.85% |   1.033T |    673x | 774.844 us | rel 4.54e-15 |
|        uFP64_DualPipe | 805306368 |    410x | 606.973 us | 0.70% | 582.506 us | 0.08% |   1.382T |    895x | 580.873 us |       finite |
| CCCL_fp64emu_unp_high | 805306368 |    368x |   1.678 ms | 0.19% |   1.654 ms | 0.03% | 486.808G |    368x |   1.653 ms | rel 4.54e-15 |
|    uFP64_Exact_Native | 805306368 |    318x |   1.019 ms | 0.54% | 994.795 us | 0.06% | 809.520G |    525x |   1.000 ms |        0 ULP |
|     CCCL_fp64emu_high | 805306368 |    318x |   2.451 ms | 0.50% |   2.425 ms | 0.38% | 332.111G |    318x |   2.420 ms |        0 ULP |
|          Mesa_float64 | 805306368 |    528x |   2.684 ms | 0.26% |   2.659 ms | 0.14% | 302.845G |    528x |   2.658 ms |        0 ULP |

## bench_mul

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|  uFP64_Exact_DualPipe |  603979776 |    336x | 460.919 us | 1.91% | 435.258 us | 0.12% |   1.388T |   1198x | 436.643 us |       finite |
|         TF64_Anchored |  805306368 |    460x | 545.661 us | 1.58% | 521.005 us | 0.82% |   1.546T |    994x | 531.313 us | rel 1.33e-15 |
|           uFP64_Exact |  805306368 |    328x | 872.482 us | 1.30% | 847.179 us | 0.66% | 950.574G |    620x | 857.706 us |        0 ULP |
|             SoftFloat |  805306368 |    314x |   1.868 ms | 0.42% |   1.843 ms | 0.23% | 436.965G |    314x |   1.860 ms |        0 ULP |
|           Native_FP64 |  805306368 |    392x |   1.388 ms | 0.65% |   1.363 ms | 0.35% | 590.810G |    392x |   1.360 ms |        0 ULP |
|         TF64_DualPipe |  528482304 |    546x | 301.184 us | 2.12% | 276.214 us | 0.24% |   1.913T |   1882x | 280.422 us |       finite |
|              TF72_72b |  805306368 |    446x |   1.063 ms | 1.70% |   1.038 ms | 1.69% | 775.841G |    502x |   1.043 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid |  805306368 |    612x | 190.595 us | 3.52% | 166.403 us | 2.58% |   4.840T |   3153x | 166.139 us | rel 1.18e-13 |
|             BFP64_58b |  805306368 |    490x | 333.201 us | 2.89% | 308.131 us | 2.34% |   2.614T |   1707x | 308.427 us |       finite |
|        uFP64_DualPipe |  805306368 |    562x | 383.026 us | 1.89% | 358.600 us | 0.86% |   2.246T |   1451x | 355.163 us |       finite |
|     CCCL_fp64emu_high |  805306368 |    522x |   2.008 ms | 0.18% |   1.984 ms | 0.04% | 405.838G |    522x |   1.982 ms |        0 ULP |
| CCCL_fp64emu_unp_high |  805306368 |    330x | 908.382 us | 1.15% | 873.528 us | 0.06% | 921.901G |    599x | 874.811 us | rel 1.33e-15 |
|          Mesa_float64 |  805306368 |    516x |   2.220 ms | 0.46% |   2.195 ms | 0.38% | 366.829G |    516x |   2.196 ms |        0 ULP |
|    uFP64_Exact_Native |  805306368 |    442x | 895.287 us | 1.67% | 862.092 us | 0.15% | 934.130G |    606x | 871.081 us |        0 ULP |
|              DF64_48b |  805306368 |    406x | 186.775 us | 1.21% | 163.342 us | 0.64% |   4.930T |   3192x | 163.770 us | rel 1.16e-13 |
|             uFP64_61b |  805306368 |    494x | 453.598 us | 1.85% | 428.400 us | 0.68% |   1.880T |   1220x | 428.219 us | rel 2.22e-15 |
|        BFP64_DualPipe | 1207959552 |    528x | 407.283 us | 2.42% | 380.084 us | 0.61% |   3.178T |   1371x | 377.175 us |       finite |
|      CCCL_fp64emu_mid |  805306368 |    380x | 823.169 us | 0.82% | 797.819 us | 0.07% |   1.009T |    655x | 803.140 us | rel 3.09e-14 |
|  CCCL_fp64emu_unp_mid |  805306368 |    496x | 458.981 us | 1.09% | 434.931 us | 0.59% |   1.852T |   1200x | 435.275 us | rel 1.78e-15 |

## bench_fma

### [0] NVIDIA GeForce RTX 4090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|          CCCL_fp32mp2_mid |  805306368 |    544x | 340.008 us | 2.25% | 314.972 us | 0.30% |   2.557T |   1648x | 324.223 us | rel 6.01e-14 |
|            uFP64_DualPipe | 1006632960 |    372x | 940.742 us | 1.37% | 916.103 us | 1.21% |   1.099T |    572x | 916.942 us |       finite |
|          CCCL_fp32mp2_low |  805306368 |    792x | 311.972 us | 2.32% | 286.856 us | 0.50% |   2.807T |   1809x | 292.999 us | rel 4.06e-13 |
|             DF64_Lazy_48b |  805306368 |    558x | 243.633 us | 4.00% | 217.269 us | 1.95% |   3.706T |   2403x | 218.323 us | rel 1.15e-04 |
|  CCCL_fp64emu_unp_mid_fma |  805306368 |    330x |   3.280 ms | 0.68% |   3.256 ms | 0.64% | 247.366G |    330x |   3.247 ms | rel 8.68e-16 |
|               uFP64_Exact |  805306368 |    350x |   1.663 ms | 0.42% |   1.638 ms | 0.05% | 491.765G |    350x |   1.651 ms |        0 ULP |
|            BFP64_DualPipe | 1811939328 |    512x | 631.265 us | 0.90% | 607.496 us | 0.54% |   2.983T |    862x | 607.201 us |       finite |
|     TriPipe_TC_BFP_Native | 2013265920 |    478x | 547.690 us | 0.87% | 523.430 us | 0.45% |   3.846T |    999x | 520.068 us |       finite |
|        uFP64_Exact_Native |  805306368 |    352x |   1.679 ms | 0.29% |   1.655 ms | 0.05% | 486.623G |    352x |   1.659 ms |        0 ULP |
|        BFP64_SplitAcc_58b |  805306368 |    618x | 326.091 us | 2.24% | 300.954 us | 0.64% |   2.676T |   1736x | 297.687 us |       finite |
|           Ozaki2_DualPipe | 1654652928 |    426x | 105.897 us | 2.76% |  82.237 us | 0.54% |  20.120T |  18180x |  80.177 us |       finite |
|          TF72_Kouya26_72b |  805306368 |    346x |   1.535 ms | 0.84% |   1.510 ms | 0.75% | 533.401G |    346x |   1.567 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  805306368 |    338x |   3.285 ms | 1.25% |   3.260 ms | 1.24% | 247.031G |    338x |   3.254 ms | rel 8.68e-16 |
|                 SoftFloat |  805306368 |    510x |   3.550 ms | 0.23% |   3.525 ms | 0.17% | 228.482G |    510x |   3.520 ms |        0 ULP |
|          DF64_Kouya26_48b |  805306368 |    316x | 388.982 us | 2.12% | 364.414 us | 1.49% |   2.210T |   1415x | 373.293 us | rel 6.59e-14 |
|  CCCL_fp64emu_unp_mid_mad |  805306368 |    350x |   1.696 ms | 1.20% |   1.672 ms | 1.20% | 481.732G |    350x |   1.663 ms | rel 8.68e-16 |
|                 uFP64_61b |  805306368 |    480x |   1.216 ms | 0.15% |   1.193 ms | 0.06% | 675.141G |    480x |   1.191 ms | rel 1.08e-15 |
|      uFP64_Exact_DualPipe |  805306368 |    518x | 853.158 us | 0.97% | 827.720 us | 0.40% | 972.921G |    630x | 842.563 us |       finite |
|               Native_FP64 |  805306368 |    354x |   1.392 ms | 0.95% |   1.366 ms | 0.64% | 589.409G |    385x |   1.361 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad |  805306368 |    410x |   2.979 ms | 0.40% |   2.953 ms | 0.17% | 272.705G |    410x |   2.954 ms | rel 6.51e-16 |
|             Ozaki2_CRT_S8 | 3221225472 |    452x | 173.013 us | 3.78% | 148.408 us | 0.25% |  21.705T |   3444x | 146.102 us |       finite |
|            TC_FP64_MMA_S8 |  805306368 |    312x | 170.799 us | 3.74% | 146.585 us | 0.28% |   5.494T |   3476x | 144.909 us |       finite |
|     CCCL_fp64emu_high_fma |  805306368 |    338x |   4.637 ms | 0.20% |   4.611 ms | 0.11% | 174.642G |    338x |   4.611 ms |        0 ULP |
|              DF64_Opt_48b |  805306368 |    436x | 358.773 us | 0.80% | 335.337 us | 0.51% |   2.401T |   1544x | 345.332 us | rel 8.89e-14 |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 4090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |            SoftFloat | 201326592 |    352x |   1.101 ms | 1.79% |   1.076 ms | 1.62% | 187.179G |    490x |   1.066 ms |        0 ULP |
|  sqrt |            SoftFloat | 201326592 |    338x | 850.581 us | 0.63% | 826.077 us | 0.08% | 243.714G |    633x | 829.367 us |        0 ULP |
|   div |      uFP64_Cubic_60b | 201326592 |    348x | 471.529 us | 0.83% | 447.952 us | 0.54% | 449.438G |   1165x | 448.045 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 201326592 |    560x | 309.090 us | 1.55% | 285.185 us | 0.90% | 705.950G |   1829x | 284.818 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 201326592 |    590x | 312.327 us | 2.72% | 286.871 us | 0.76% | 701.801G |   1816x | 284.082 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 201326592 |    320x | 116.042 us | 3.88% |  91.450 us | 0.52% |   2.202T |   5467x |  95.041 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 201326592 |    430x | 249.257 us | 3.06% | 224.763 us | 2.72% | 895.730G |   2346x | 219.138 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 201326592 |    314x | 236.312 us | 2.73% | 211.959 us | 0.22% | 949.837G |   2424x | 211.169 us | rel 3.70e-15 |
|   div |    CCCL_fp64emu_high | 201326592 |    630x |   1.135 ms | 0.84% |   1.111 ms | 0.58% | 181.293G |    630x |   1.123 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 201326592 |    344x |   1.090 ms | 0.76% |   1.065 ms | 0.59% | 189.018G |    493x |   1.061 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 201326592 |    542x |   2.203 ms | 0.58% |   2.178 ms | 0.54% |  92.421G |    542x |   2.187 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 119537664 |    406x | 323.142 us | 1.88% | 298.695 us | 0.28% | 400.200G |   1742x | 307.639 us |       finite |
|   div |         DF64_Opt_48b | 201326592 |    484x | 118.800 us | 4.86% |  94.626 us | 1.71% |   2.128T |   5366x |  95.899 us | rel 1.19e-13 |
|  sqrt |         Mesa_float64 | 201326592 |    480x |   1.614 ms | 0.23% |   1.590 ms | 0.19% | 126.623G |    480x |   1.603 ms |        0 ULP |
|   div |       uFP64_DualPipe | 113246208 |    334x | 257.311 us | 2.35% | 232.848 us | 0.33% | 486.353G |   2215x | 234.459 us |       finite |
|   div | CCCL_fp64emu_unp_mid | 201326592 |    682x |   1.048 ms | 0.83% |   1.023 ms | 0.60% | 196.756G |    682x |   1.034 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 201326592 |    348x | 957.254 us | 0.90% | 932.141 us | 0.41% | 215.983G |    562x | 929.592 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 201326592 |    458x |   1.897 ms | 0.82% |   1.865 ms | 0.46% | 107.967G |    458x |   1.874 ms | rel 1.76e-16 |
|   div |          Native_FP64 | 201326592 |    380x |   2.573 ms | 0.54% |   2.548 ms | 0.51% |  79.017G |    380x |   2.542 ms |        0 ULP |
|  sqrt |          Native_FP64 | 201326592 |    358x |   2.577 ms | 0.21% |   2.552 ms | 0.02% |  78.878G |    358x |   2.546 ms |        0 ULP |
| rsqrt |          Native_FP64 | 201326592 |    302x |   1.666 ms | 0.13% |   1.643 ms | 0.03% | 122.543G |    319x |   1.641 ms |        0 ULP |
|   div |          uFP64_Exact | 201326592 |    468x | 584.466 us | 0.54% | 560.953 us | 0.21% | 358.901G |    931x | 566.878 us |        0 ULP |
|  sqrt |          uFP64_Exact | 201326592 |    390x | 421.129 us | 1.10% | 397.359 us | 0.72% | 506.661G |   1311x | 402.981 us |        0 ULP |
| rsqrt |          uFP64_Exact | 201326592 |    546x | 327.376 us | 1.85% | 303.275 us | 0.72% | 663.842G |   1718x | 301.666 us |        0 ULP |
|   div |   uFP64_Exact_Native | 201326592 |    372x | 596.207 us | 1.34% | 570.873 us | 0.09% | 352.664G |    913x | 581.279 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 201326592 |    418x | 417.874 us | 1.04% | 394.278 us | 0.77% | 510.621G |   1324x | 400.877 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 201326592 |    506x | 328.031 us | 2.09% | 303.978 us | 1.24% | 662.306G |   1718x | 302.501 us |        0 ULP |

## bench_math

### [0] NVIDIA GeForce RTX 4090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|-----------------|
|   log | Narrow |        Native_FP64 | 100663296 |    318x |   5.153 ms | 0.44% |   5.128 ms | 0.44% |  19.631G |    318x |   5.121 ms |        0 ULP |               - |
|  log2 | Narrow |        Native_FP64 | 100663296 |    302x |   5.487 ms | 0.02% |   5.464 ms | 0.01% |  18.424G |    302x |   5.462 ms |        0 ULP |               - |
| log10 | Narrow |        Native_FP64 | 100663296 |    356x |   5.489 ms | 0.07% |   5.464 ms | 0.01% |  18.423G |    356x |   5.463 ms |        0 ULP |               - |
| log1p | Narrow |        Native_FP64 | 100663296 |    616x |   8.849 ms | 0.29% |   8.824 ms | 0.26% |  11.408G |    616x |   8.803 ms |        0 ULP |               - |
|   exp | Narrow |        Native_FP64 | 100663296 |    370x |   2.721 ms | 0.22% |   2.696 ms | 0.02% |  37.333G |    370x |   2.695 ms |        0 ULP |               - |
|  exp2 | Narrow |        Native_FP64 | 100663296 |    612x |   2.898 ms | 0.53% |   2.863 ms | 0.02% |  35.161G |    612x |   2.861 ms |        0 ULP |               - |
| expm1 | Narrow |        Native_FP64 | 100663296 |    402x |   3.344 ms | 0.02% |   3.321 ms | 0.01% |  30.312G |    402x |   3.319 ms |        0 ULP |               - |
|   sin | Narrow |        Native_FP64 | 100663296 |    364x |   3.112 ms | 0.22% |   3.087 ms | 0.03% |  32.604G |    364x |   3.086 ms |        0 ULP |               - |
|   cos | Narrow |        Native_FP64 | 100663296 |    422x |   3.106 ms | 0.26% |   3.081 ms | 0.02% |  32.676G |    422x |   3.079 ms |        0 ULP |               - |
|   tan | Narrow |        Native_FP64 | 100663296 |    360x |   4.361 ms | 0.04% |   4.337 ms | 0.01% |  23.210G |    360x |   4.336 ms |        0 ULP |               - |
|  atan | Narrow |        Native_FP64 | 100663296 |    382x |   4.210 ms | 0.18% |   4.184 ms | 0.02% |  24.057G |    382x |   4.183 ms |        0 ULP |               - |
| atan2 | Narrow |        Native_FP64 | 100663296 |    326x |   6.306 ms | 0.09% |   6.281 ms | 0.01% |  16.025G |    326x |   6.280 ms |        0 ULP |               - |
|   pow | Narrow |        Native_FP64 | 100663296 |    384x |  14.191 ms | 0.07% |  14.164 ms | 0.00% |   7.107G |    384x |  14.162 ms |        0 ULP |               - |
|  cbrt | Narrow |        Native_FP64 | 100663296 |    426x |   2.608 ms | 0.39% |   2.580 ms | 0.02% |  39.010G |    426x |   2.579 ms |        0 ULP |               - |
| hypot | Narrow |        Native_FP64 | 100663296 |    426x |   2.516 ms | 0.24% |   2.492 ms | 0.02% |  40.403G |    426x |   2.490 ms |        0 ULP |               - |
|  sinh | Narrow |        Native_FP64 | 100663296 |    324x |   1.685 ms | 0.15% |   1.661 ms | 0.03% |  60.589G |    324x |   1.660 ms |        0 ULP |               - |
|  cosh | Narrow |        Native_FP64 | 100663296 |    422x |   3.671 ms | 0.14% |   3.646 ms | 0.01% |  27.606G |    422x |   3.645 ms |        0 ULP |               - |
|  tanh | Narrow |        Native_FP64 | 100663296 |    314x |   6.291 ms | 0.03% |   6.268 ms | 0.01% |  16.061G |    314x |   6.266 ms |        0 ULP |               - |
|  erfc | Narrow |        Native_FP64 | 100663296 |    322x |  10.384 ms | 0.06% |  10.359 ms | 0.01% |   9.718G |    322x |  10.357 ms |        0 ULP |               - |
|   log |   Wide |        Native_FP64 | 100663296 |    382x |   5.303 ms | 0.07% |   5.279 ms | 0.01% |  19.068G |    382x |   5.278 ms |        0 ULP |               - |
|  log2 |   Wide |        Native_FP64 | 100663296 |    436x |   5.642 ms | 0.03% |   5.618 ms | 0.01% |  17.918G |    436x |   5.617 ms |        0 ULP |               - |
| log10 |   Wide |        Native_FP64 | 100663296 |    380x |   5.642 ms | 0.08% |   5.618 ms | 0.01% |  17.917G |    380x |   5.617 ms |        0 ULP |               - |
| log1p |   Wide |        Native_FP64 | 100663296 |    342x |   9.027 ms | 0.01% |   9.004 ms | 0.01% |  11.180G |    342x |   9.002 ms |        0 ULP |               - |
|   exp |   Wide |        Native_FP64 | 100663296 |    350x |   2.908 ms | 0.60% |   2.871 ms | 0.01% |  35.056G |    350x |   2.870 ms |        0 ULP |               - |
|  exp2 |   Wide |        Native_FP64 | 100663296 |    366x |   3.062 ms | 0.16% |   3.038 ms | 0.02% |  33.136G |    366x |   3.036 ms |        0 ULP |               - |
| expm1 |   Wide |        Native_FP64 | 100663296 |    328x |   3.867 ms | 0.14% |   3.842 ms | 0.01% |  26.200G |    328x |   3.840 ms |        0 ULP |               - |
|   sin |   Wide |        Native_FP64 | 100663296 |    400x |   3.324 ms | 0.11% |   3.300 ms | 0.03% |  30.501G |    400x |   3.299 ms |        0 ULP |               - |
|   cos |   Wide |        Native_FP64 | 100663296 |    462x |   3.327 ms | 0.19% |   3.302 ms | 0.03% |  30.490G |    462x |   3.300 ms |        0 ULP |               - |
|   tan |   Wide |        Native_FP64 | 100663296 |    568x |   5.789 ms | 0.11% |   5.764 ms | 0.02% |  17.464G |    568x |   5.762 ms |        0 ULP |               - |
|  atan |   Wide |        Native_FP64 | 100663296 |    358x |   5.017 ms | 0.16% |   4.992 ms | 0.01% |  20.166G |    358x |   4.990 ms |        0 ULP |               - |
| atan2 |   Wide |        Native_FP64 | 100663296 |    380x |   6.488 ms | 0.08% |   6.463 ms | 0.02% |  15.575G |    380x |   6.462 ms |        0 ULP |               - |
|   pow |   Wide |        Native_FP64 | 100663296 |    308x |  14.370 ms | 0.01% |  14.346 ms | 0.00% |   7.017G |    308x |  14.345 ms |        0 ULP |               - |
|  cbrt |   Wide |        Native_FP64 | 100663296 |    304x |   2.790 ms | 0.28% |   2.765 ms | 0.02% |  36.405G |    304x |   2.763 ms |        0 ULP |               - |
| hypot |   Wide |        Native_FP64 | 100663296 |    302x |   2.693 ms | 0.22% |   2.668 ms | 0.02% |  37.733G |    302x |   2.666 ms |        0 ULP |               - |
|  sinh |   Wide |        Native_FP64 | 100663296 |    542x |   6.747 ms | 0.05% |   6.723 ms | 0.01% |  14.973G |    542x |   6.722 ms |        0 ULP |               - |
|  cosh |   Wide |        Native_FP64 | 100663296 |    344x |   3.850 ms | 0.14% |   3.825 ms | 0.01% |  26.317G |    344x |   3.823 ms |        0 ULP |               - |
|  tanh |   Wide |        Native_FP64 | 100663296 |    554x |   6.482 ms | 0.13% |   6.456 ms | 0.01% |  15.591G |    554x |   6.455 ms |        0 ULP |               - |
|  erfc |   Wide |        Native_FP64 | 100663296 |    356x |  10.565 ms | 0.03% |  10.541 ms | 0.00% |   9.550G |    356x |  10.539 ms |        0 ULP |               - |
|   log | Narrow |        uFP64_Exact | 100663296 |    730x |   2.676 ms | 0.76% |   2.651 ms | 0.74% |  37.967G |    730x |   2.675 ms | rel 1.54e-16 |   0.0008% (794) |
|  log2 | Narrow |        uFP64_Exact | 100663296 |    470x |   3.565 ms | 0.20% |   3.540 ms | 0.10% |  28.433G |    470x |   3.537 ms | rel 4.11e-16 |   0.0008% (770) |
| log10 | Narrow |        uFP64_Exact | 100663296 |    486x |   3.779 ms | 0.10% |   3.755 ms | 0.08% |  26.804G |    486x |   3.752 ms | rel 3.50e-16 |   0.0007% (716) |
| log1p | Narrow |        uFP64_Exact | 100663296 |    706x |   5.908 ms | 0.22% |   5.882 ms | 0.15% |  17.114G |    706x |   5.872 ms | rel 2.87e-16 | 0.0121% (12173) |
|   exp | Narrow |        uFP64_Exact | 100663296 |    502x |   1.849 ms | 0.47% |   1.824 ms | 0.30% |  55.182G |    502x |   1.824 ms | rel 2.70e-16 |   0.0008% (786) |
|  exp2 | Narrow |        uFP64_Exact | 100663296 |    532x |   1.966 ms | 0.45% |   1.941 ms | 0.31% |  51.863G |    532x |   1.940 ms | rel 3.17e-16 |   0.0008% (782) |
| expm1 | Narrow |        uFP64_Exact | 100663296 |    686x |   3.576 ms | 0.33% |   3.551 ms | 0.31% |  28.344G |    686x |   3.546 ms | rel 3.48e-16 | 0.0121% (12183) |
|   sin | Narrow |        uFP64_Exact | 100663296 |    702x |   4.482 ms | 0.48% |   4.457 ms | 0.47% |  22.586G |    702x |   4.448 ms | rel 2.38e-16 | 0.0485% (48844) |
|   cos | Narrow |        uFP64_Exact | 100663296 |    524x |   4.156 ms | 0.51% |   4.131 ms | 0.49% |  24.366G |    524x |   4.123 ms | rel 2.58e-16 | 0.0491% (49422) |
|   tan | Narrow |        uFP64_Exact | 100663296 |    838x |  10.300 ms | 0.40% |  10.275 ms | 0.39% |   9.797G |    838x |  10.263 ms | rel 2.04e-16 | 0.0973% (97933) |
|  atan | Narrow |        uFP64_Exact | 100663296 |    656x |   7.418 ms | 0.40% |   7.393 ms | 0.38% |  13.615G |    656x |   7.389 ms | rel 2.47e-16 | 0.0122% (12301) |
| atan2 | Narrow |        uFP64_Exact | 100663296 |    592x |   9.238 ms | 0.30% |   9.212 ms | 0.30% |  10.927G |    592x |   9.203 ms | rel 3.14e-16 | 0.0121% (12204) |
|   pow | Narrow |        uFP64_Exact | 100663296 |    658x |   9.966 ms | 0.17% |   9.941 ms | 0.17% |  10.126G |    658x |   9.926 ms | rel 2.99e-16 |  0.0062% (6198) |
|  cbrt | Narrow |        uFP64_Exact | 100663296 |    702x |   3.095 ms | 0.38% |   3.070 ms | 0.34% |  32.787G |    702x |   3.073 ms |        0 ULP |   0.0008% (785) |
| hypot | Narrow |        uFP64_Exact | 100663296 |    648x |   3.445 ms | 0.35% |   3.421 ms | 0.33% |  29.424G |    648x |   3.427 ms | rel 2.59e-16 |   0.0008% (823) |
|  sinh | Narrow |        uFP64_Exact | 100663296 |    540x |   6.894 ms | 0.33% |   6.870 ms | 0.32% |  14.654G |    540x |   6.852 ms | rel 4.19e-16 | 0.0487% (49001) |
|  cosh | Narrow |        uFP64_Exact | 100663296 |    634x |   4.904 ms | 0.26% |   4.878 ms | 0.22% |  20.635G |    634x |   4.875 ms | rel 3.91e-16 |  0.0015% (1505) |
|  tanh | Narrow |        uFP64_Exact | 100663296 |    608x |   6.751 ms | 0.35% |   6.726 ms | 0.35% |  14.966G |    608x |   6.717 ms | rel 2.49e-16 | 0.0243% (24478) |
|  erfc | Narrow |        uFP64_Exact | 100663296 |    784x |  10.456 ms | 0.11% |  10.431 ms | 0.10% |   9.650G |    784x |  10.424 ms | rel 2.34e-16 |  0.0030% (3019) |
|   log |   Wide |        uFP64_Exact | 100663296 |    330x |   4.473 ms | 0.12% |   4.449 ms | 0.07% |  22.628G |    330x |   4.445 ms |        0 ULP |   0.0008% (804) |
|  log2 |   Wide |        uFP64_Exact | 100663296 |    524x |   4.575 ms | 0.15% |   4.550 ms | 0.07% |  22.123G |    524x |   4.547 ms | rel 2.50e-14 |   0.0006% (648) |
| log10 |   Wide |        uFP64_Exact | 100663296 |    430x |   4.781 ms | 0.15% |   4.756 ms | 0.09% |  21.164G |    430x |   4.751 ms | rel 2.68e-14 |  0.0010% (1020) |
| log1p |   Wide |        uFP64_Exact | 100663296 |    452x |   8.837 ms | 0.18% |   8.811 ms | 0.17% |  11.424G |    452x |   8.801 ms |        0 ULP | 0.0119% (12000) |
|   exp |   Wide |        uFP64_Exact | 100663296 |    424x |   1.887 ms | 0.48% |   1.862 ms | 0.37% |  54.065G |    424x |   1.860 ms | rel 1.98e-16 |   0.0007% (720) |
|  exp2 |   Wide |        uFP64_Exact | 100663296 |    434x |   2.032 ms | 0.52% |   2.007 ms | 0.45% |  50.153G |    434x |   2.009 ms | rel 2.03e-16 |   0.0007% (720) |
| expm1 |   Wide |        uFP64_Exact | 100663296 |    626x |   5.014 ms | 0.33% |   4.989 ms | 0.29% |  20.178G |    626x |   4.981 ms | rel 1.98e-16 |  0.0060% (6084) |
|   sin |   Wide |        uFP64_Exact | 100663296 |    798x |   7.361 ms | 0.35% |   7.335 ms | 0.34% |  13.723G |    798x |   7.328 ms | rel 1.32e-15 | 0.0484% (48696) |
|   cos |   Wide |        uFP64_Exact | 100663296 |    760x |   7.268 ms | 0.31% |   7.242 ms | 0.30% |  13.900G |    760x |   7.237 ms | rel 2.84e-16 | 0.0498% (50100) |
|   tan |   Wide |        uFP64_Exact | 100663296 |    824x |  16.616 ms | 0.23% |  16.590 ms | 0.23% |   6.068G |    824x |  16.579 ms | rel 2.93e-16 | 0.0984% (99072) |
|  atan |   Wide |        uFP64_Exact | 100663296 |    784x |   9.070 ms | 0.30% |   9.045 ms | 0.29% |  11.129G |    784x |   9.040 ms | rel 8.48e-16 | 0.0123% (12336) |
| atan2 |   Wide |        uFP64_Exact | 100663296 |    854x |  14.906 ms | 0.19% |  14.880 ms | 0.18% |   6.765G |    854x |  14.853 ms | rel 6.53e-16 | 0.0120% (12036) |
|   pow |   Wide |        uFP64_Exact | 100663296 |    792x |  11.369 ms | 0.16% |  11.344 ms | 0.15% |   8.874G |    792x |  11.329 ms | rel 3.90e-16 |  0.0063% (6348) |
|  cbrt |   Wide |        uFP64_Exact | 100663296 |    556x |   3.139 ms | 0.30% |   3.114 ms | 0.19% |  32.325G |    556x |   3.113 ms |        0 ULP |   0.0008% (792) |
| hypot |   Wide |        uFP64_Exact | 100663296 |    414x |   3.505 ms | 0.21% |   3.480 ms | 0.09% |  28.925G |    414x |   3.478 ms | rel 2.24e-16 |   0.0007% (732) |
|  sinh |   Wide |        uFP64_Exact | 100663296 |    738x |  10.835 ms | 0.14% |  10.810 ms | 0.13% |   9.312G |    738x |  10.795 ms | rel 4.23e-16 | 0.0244% (24540) |
|  cosh |   Wide |        uFP64_Exact | 100663296 |    518x |   6.346 ms | 0.15% |   6.322 ms | 0.14% |  15.924G |    518x |   6.318 ms | rel 2.10e-16 |  0.0012% (1236) |
|  tanh |   Wide |        uFP64_Exact | 100663296 |    624x |   6.924 ms | 0.32% |   6.898 ms | 0.30% |  14.593G |    624x |   6.889 ms | rel 6.44e-16 | 0.0239% (24024) |
|  erfc |   Wide |        uFP64_Exact | 100663296 |    354x |  42.424 ms | 0.26% |  42.397 ms | 0.26% |   2.374G |    354x |  42.376 ms | rel 3.59e-16 |  0.0032% (3204) |
|   log | Narrow |         uFP64_Fast | 100663296 |    418x |   1.422 ms | 0.34% |   1.397 ms | 0.10% |  72.039G |    418x |   1.416 ms | rel 5.82e-16 |               - |
|  log2 | Narrow |         uFP64_Fast | 100663296 |    332x |   1.430 ms | 0.41% |   1.406 ms | 0.23% |  71.618G |    373x |   1.407 ms | rel 4.39e-16 |               - |
| log10 | Narrow |         uFP64_Fast | 100663296 |    566x |   1.493 ms | 0.53% |   1.469 ms | 0.28% |  68.546G |    566x |   1.473 ms | rel 5.03e-16 |               - |
| log1p | Narrow |         uFP64_Fast | 100663296 |    766x |   1.487 ms | 0.58% |   1.462 ms | 0.36% |  68.836G |    766x |   1.477 ms | rel 4.24e-16 |               - |
|   exp | Narrow |         uFP64_Fast | 100663296 |    316x |   1.346 ms | 0.38% |   1.323 ms | 0.34% |  76.116G |    396x |   1.319 ms | rel 4.06e-16 |               - |
|  exp2 | Narrow |         uFP64_Fast | 100663296 |    370x |   1.361 ms | 0.12% |   1.337 ms | 0.06% |  75.288G |    392x |   1.335 ms | rel 4.76e-16 |               - |
| expm1 | Narrow |         uFP64_Fast | 100663296 |    448x |   1.385 ms | 0.57% |   1.360 ms | 0.03% |  74.037G |    448x |   1.366 ms | rel 3.54e-16 |               - |
|   sin | Narrow |         uFP64_Fast | 100663296 |    470x |   1.162 ms | 0.80% |   1.136 ms | 0.35% |  88.640G |    470x |   1.135 ms | rel 4.55e-16 |               - |
|   cos | Narrow |         uFP64_Fast | 100663296 |    454x |   1.152 ms | 0.47% |   1.128 ms | 0.20% |  89.212G |    465x |   1.127 ms | rel 3.85e-16 |               - |
|   tan | Narrow |         uFP64_Fast | 100663296 |    428x |   1.835 ms | 0.40% |   1.810 ms | 0.27% |  55.602G |    428x |   1.816 ms | rel 6.03e-16 |               - |
|  atan | Narrow |         uFP64_Fast | 100663296 |    442x |   2.742 ms | 0.44% |   2.717 ms | 0.36% |  37.047G |    442x |   2.711 ms | rel 4.92e-16 |               - |
| atan2 | Narrow |         uFP64_Fast | 100663296 |    524x |   2.323 ms | 0.29% |   2.298 ms | 0.05% |  43.800G |    524x |   2.309 ms | rel 4.69e-16 |               - |
|   pow | Narrow |         uFP64_Fast | 100663296 |    580x |   4.041 ms | 0.26% |   4.016 ms | 0.20% |  25.065G |    580x |   4.028 ms | rel 3.01e-16 |               - |
|  cbrt | Narrow |         uFP64_Fast | 100663296 |    300x |   1.015 ms | 0.77% | 989.688 us | 0.09% | 101.712G |    529x | 995.391 us | rel 4.31e-16 |               - |
| hypot | Narrow |         uFP64_Fast | 100663296 |    344x | 896.650 us | 1.61% | 863.809 us | 0.29% | 116.534G |    605x | 870.065 us | rel 5.15e-16 |               - |
|  sinh | Narrow |         uFP64_Fast | 100663296 |    340x | 891.976 us | 0.77% | 867.244 us | 0.38% | 116.073G |    604x | 867.209 us | rel 4.40e-16 |               - |
|  cosh | Narrow |         uFP64_Fast | 100663296 |    348x | 880.840 us | 1.18% | 853.979 us | 0.27% | 117.876G |    614x | 852.967 us | rel 3.94e-16 |               - |
|  tanh | Narrow |         uFP64_Fast | 100663296 |     10x |   1.538 ms | 0.25% |   1.512 ms | 0.00% |  66.557G |    347x |   1.529 ms | rel 3.70e-16 |               - |
|  erfc | Narrow |         uFP64_Fast | 100663296 |    324x |   1.679 ms | 0.45% |   1.654 ms | 0.27% |  60.849G |    324x |   1.658 ms | rel 3.55e-16 |               - |
|   log |   Wide |         uFP64_Fast | 100663296 |    320x |   1.630 ms | 0.69% |   1.605 ms | 0.60% |  62.704G |    326x |   1.602 ms | rel 2.13e-14 |               - |
|  log2 |   Wide |         uFP64_Fast | 100663296 |    520x |   1.622 ms | 1.05% |   1.598 ms | 1.01% |  63.007G |    520x |   1.586 ms | rel 2.36e-14 |               - |
| log10 |   Wide |         uFP64_Fast | 100663296 |    326x |   1.676 ms | 0.75% |   1.651 ms | 0.69% |  60.970G |    326x |   1.647 ms | rel 2.22e-14 |               - |
| log1p |   Wide |         uFP64_Fast | 100663296 |    394x |   2.699 ms | 0.23% |   2.675 ms | 0.18% |  37.636G |    394x |   2.670 ms | rel 4.58e-15 |               - |
|   exp |   Wide |         uFP64_Fast | 100663296 |    476x |   1.467 ms | 0.37% |   1.442 ms | 0.14% |  69.796G |    476x |   1.439 ms | rel 1.69e-13 |               - |
|  exp2 |   Wide |         uFP64_Fast | 100663296 |    360x |   1.476 ms | 0.44% |   1.451 ms | 0.05% |  69.379G |    361x |   1.446 ms | rel 1.16e-13 |               - |
| expm1 |   Wide |         uFP64_Fast | 100663296 |    462x |   2.592 ms | 0.48% |   2.567 ms | 0.45% |  39.214G |    462x |   2.564 ms | rel 1.69e-13 |               - |
|   sin |   Wide |         uFP64_Fast | 100663296 |    462x |   3.363 ms | 0.22% |   3.337 ms | 0.05% |  30.163G |    462x |   3.335 ms | rel 1.15e-08 |               - |
|   cos |   Wide |         uFP64_Fast | 100663296 |    390x |   3.317 ms | 0.14% |   3.292 ms | 0.04% |  30.577G |    390x |   3.289 ms | rel 2.22e-09 |               - |
|   tan |   Wide |         uFP64_Fast | 100663296 |    360x |   3.757 ms | 0.18% |   3.733 ms | 0.17% |  26.965G |    360x |   3.733 ms | rel 6.86e-07 |               - |
|  atan |   Wide |         uFP64_Fast | 100663296 |    376x |   2.934 ms | 0.30% |   2.909 ms | 0.25% |  34.598G |    376x |   2.907 ms | rel 1.08e-15 |               - |
| atan2 |   Wide |         uFP64_Fast | 100663296 |    386x |   3.358 ms | 0.18% |   3.333 ms | 0.06% |  30.203G |    386x |   3.331 ms | rel 1.44e-15 |               - |
|   pow |   Wide |         uFP64_Fast | 100663296 |    394x |   4.501 ms | 0.58% |   4.477 ms | 0.57% |  22.483G |    394x |   4.476 ms | rel 5.84e-16 |               - |
|  cbrt |   Wide |         uFP64_Fast | 100663296 |    448x |   1.084 ms | 0.57% |   1.060 ms | 0.06% |  94.971G |    492x |   1.060 ms | rel 2.90e-15 |               - |
| hypot |   Wide |         uFP64_Fast | 100663296 |    642x | 874.760 us | 0.70% | 850.236 us | 0.38% | 118.394G |    642x | 852.547 us | rel 4.49e-16 |               - |
|  sinh |   Wide |         uFP64_Fast | 100663296 |    466x |   2.550 ms | 0.77% |   2.525 ms | 0.74% |  39.859G |    466x |   2.516 ms | rel 1.73e-12 |               - |
|  cosh |   Wide |         uFP64_Fast | 100663296 |    554x |   2.457 ms | 0.79% |   2.432 ms | 0.79% |  41.383G |    554x |   2.414 ms | rel 1.08e-13 |               - |
|  tanh |   Wide |         uFP64_Fast | 100663296 |    634x |   1.711 ms | 0.40% |   1.687 ms | 0.28% |  59.667G |    634x |   1.687 ms | rel 1.29e-15 |               - |
|  erfc |   Wide |         uFP64_Fast | 100663296 |    324x |   9.076 ms | 0.11% |   9.051 ms | 0.09% |  11.122G |    324x |   9.049 ms | rel 3.59e-16 |               - |
|   log | Narrow | uFP64_Exact_Native | 100663296 |    514x |   2.721 ms | 0.56% |   2.696 ms | 0.52% |  37.332G |    514x |   2.706 ms | rel 1.54e-16 |   0.0008% (794) |
|  log2 | Narrow | uFP64_Exact_Native | 100663296 |    336x |   3.647 ms | 0.35% |   3.621 ms | 0.31% |  27.797G |    336x |   3.614 ms | rel 4.11e-16 |   0.0008% (770) |
| log10 | Narrow | uFP64_Exact_Native | 100663296 |    400x |   3.769 ms | 0.14% |   3.745 ms | 0.09% |  26.882G |    400x |   3.741 ms | rel 3.50e-16 |   0.0007% (716) |
| log1p | Narrow | uFP64_Exact_Native | 100663296 |    512x |   4.118 ms | 0.43% |   4.093 ms | 0.41% |  24.594G |    512x |   4.084 ms | rel 2.87e-16 | 0.0121% (12173) |
|   exp | Narrow | uFP64_Exact_Native | 100663296 |    424x |   1.865 ms | 0.44% |   1.841 ms | 0.38% |  54.689G |    424x |   1.840 ms | rel 2.70e-16 |   0.0008% (786) |
|  exp2 | Narrow | uFP64_Exact_Native | 100663296 |    418x |   1.982 ms | 0.50% |   1.957 ms | 0.30% |  51.442G |    418x |   1.954 ms | rel 3.17e-16 |   0.0008% (782) |
| expm1 | Narrow | uFP64_Exact_Native | 100663296 |    440x |   3.569 ms | 0.43% |   3.545 ms | 0.41% |  28.398G |    440x |   3.535 ms | rel 3.48e-16 | 0.0121% (12183) |
|   sin | Narrow | uFP64_Exact_Native | 100663296 |    792x |   4.494 ms | 0.48% |   4.469 ms | 0.47% |  22.523G |    792x |   4.461 ms | rel 2.38e-16 | 0.0485% (48844) |
|   cos | Narrow | uFP64_Exact_Native | 100663296 |    636x |   3.940 ms | 0.51% |   3.916 ms | 0.52% |  25.703G |    636x |   3.903 ms | rel 2.58e-16 | 0.0491% (49422) |
|   tan | Narrow | uFP64_Exact_Native | 100663296 |    930x |  10.301 ms | 0.41% |  10.276 ms | 0.41% |   9.796G |    930x |  10.264 ms | rel 2.04e-16 | 0.0973% (97933) |
|  atan | Narrow | uFP64_Exact_Native | 100663296 |    630x |   7.451 ms | 0.41% |   7.427 ms | 0.40% |  13.554G |    630x |   7.419 ms | rel 2.47e-16 | 0.0122% (12301) |
| atan2 | Narrow | uFP64_Exact_Native | 100663296 |    874x |   9.223 ms | 0.31% |   9.198 ms | 0.31% |  10.944G |    874x |   9.190 ms | rel 3.14e-16 | 0.0121% (12204) |
|   pow | Narrow | uFP64_Exact_Native | 100663296 |    664x |   9.946 ms | 0.17% |   9.919 ms | 0.18% |  10.148G |    664x |   9.906 ms | rel 2.99e-16 |  0.0062% (6198) |
|  cbrt | Narrow | uFP64_Exact_Native | 100663296 |    738x |   3.111 ms | 0.57% |   3.086 ms | 0.54% |  32.618G |    738x |   3.096 ms |        0 ULP |   0.0008% (785) |
| hypot | Narrow | uFP64_Exact_Native | 100663296 |    590x |   3.454 ms | 0.23% |   3.429 ms | 0.17% |  29.354G |    590x |   3.436 ms | rel 2.59e-16 |   0.0008% (823) |
|  sinh | Narrow | uFP64_Exact_Native | 100663296 |    710x |   6.866 ms | 0.36% |   6.841 ms | 0.34% |  14.714G |    710x |   6.823 ms | rel 4.19e-16 | 0.0487% (49001) |
|  cosh | Narrow | uFP64_Exact_Native | 100663296 |    428x |   4.903 ms | 0.34% |   4.877 ms | 0.28% |  20.642G |    428x |   4.875 ms | rel 3.91e-16 |  0.0015% (1505) |
|  tanh | Narrow | uFP64_Exact_Native | 100663296 |    740x |   6.769 ms | 0.44% |   6.744 ms | 0.44% |  14.927G |    740x |   6.725 ms | rel 2.49e-16 | 0.0243% (24478) |
|  erfc | Narrow | uFP64_Exact_Native | 100663296 |    570x |   7.541 ms | 0.30% |   7.516 ms | 0.29% |  13.393G |    570x |   7.511 ms | rel 2.34e-16 |  0.0030% (3019) |
|   log |   Wide | uFP64_Exact_Native | 100663296 |    428x |   4.490 ms | 0.24% |   4.465 ms | 0.18% |  22.546G |    428x |   4.460 ms |        0 ULP |   0.0008% (804) |
|  log2 |   Wide | uFP64_Exact_Native | 100663296 |    594x |   4.509 ms | 0.12% |   4.485 ms | 0.08% |  22.444G |    594x |   4.481 ms | rel 2.50e-14 |   0.0006% (648) |
| log10 |   Wide | uFP64_Exact_Native | 100663296 |    360x |   4.745 ms | 0.26% |   4.718 ms | 0.11% |  21.335G |    360x |   4.712 ms | rel 2.68e-14 |  0.0010% (1020) |
| log1p |   Wide | uFP64_Exact_Native | 100663296 |    966x |   8.895 ms | 0.22% |   8.869 ms | 0.20% |  11.350G |    966x |   8.840 ms |        0 ULP | 0.0119% (12000) |
|   exp |   Wide | uFP64_Exact_Native | 100663296 |    448x |   1.890 ms | 0.50% |   1.865 ms | 0.34% |  53.976G |    448x |   1.862 ms | rel 1.98e-16 |   0.0007% (720) |
|  exp2 |   Wide | uFP64_Exact_Native | 100663296 |    604x |   2.035 ms | 0.57% |   2.011 ms | 0.48% |  50.061G |    604x |   2.008 ms | rel 2.03e-16 |   0.0007% (720) |
| expm1 |   Wide | uFP64_Exact_Native | 100663296 |    590x |   5.010 ms | 0.32% |   4.986 ms | 0.30% |  20.190G |    590x |   4.979 ms | rel 1.98e-16 |  0.0060% (6084) |
|   sin |   Wide | uFP64_Exact_Native | 100663296 |    700x |   7.387 ms | 0.33% |   7.362 ms | 0.33% |  13.674G |    700x |   7.353 ms | rel 1.32e-15 | 0.0484% (48696) |
|   cos |   Wide | uFP64_Exact_Native | 100663296 |    582x |   7.261 ms | 0.32% |   7.236 ms | 0.31% |  13.912G |    582x |   7.225 ms | rel 2.84e-16 | 0.0498% (50100) |
|   tan |   Wide | uFP64_Exact_Native | 100663296 |    668x |  16.631 ms | 0.22% |  16.606 ms | 0.22% |   6.062G |    668x |  16.596 ms | rel 2.93e-16 | 0.0984% (99072) |
|  atan |   Wide | uFP64_Exact_Native | 100663296 |    644x |   9.044 ms | 0.30% |   9.020 ms | 0.29% |  11.160G |    644x |   9.013 ms | rel 8.48e-16 | 0.0123% (12336) |
| atan2 |   Wide | uFP64_Exact_Native | 100663296 |    624x |  10.865 ms | 0.30% |  10.840 ms | 0.30% |   9.286G |    624x |  10.834 ms | rel 6.53e-16 | 0.0120% (12036) |
|   pow |   Wide | uFP64_Exact_Native | 100663296 |    610x |  11.345 ms | 0.19% |  11.320 ms | 0.18% |   8.893G |    610x |  11.296 ms | rel 3.90e-16 |  0.0063% (6348) |
|  cbrt |   Wide | uFP64_Exact_Native | 100663296 |    450x |   3.134 ms | 0.29% |   3.110 ms | 0.22% |  32.369G |    450x |   3.111 ms |        0 ULP |   0.0008% (792) |
| hypot |   Wide | uFP64_Exact_Native | 100663296 |    398x |   3.523 ms | 0.13% |   3.499 ms | 0.10% |  28.768G |    398x |   3.497 ms | rel 2.24e-16 |   0.0007% (732) |
|  sinh |   Wide | uFP64_Exact_Native | 100663296 |    538x |  10.822 ms | 0.15% |  10.797 ms | 0.14% |   9.323G |    538x |  10.781 ms | rel 4.23e-16 | 0.0244% (24540) |
|  cosh |   Wide | uFP64_Exact_Native | 100663296 |    806x |   6.342 ms | 0.17% |   6.317 ms | 0.14% |  15.936G |    806x |   6.312 ms | rel 2.10e-16 |  0.0012% (1236) |
|  tanh |   Wide | uFP64_Exact_Native | 100663296 |    706x |   6.908 ms | 0.33% |   6.883 ms | 0.32% |  14.625G |    706x |   6.875 ms | rel 6.44e-16 | 0.0239% (24024) |
|  erfc |   Wide | uFP64_Exact_Native | 100663296 |    354x |  42.340 ms | 0.28% |  42.315 ms | 0.28% |   2.379G |    354x |  42.270 ms | rel 3.59e-16 |  0.0032% (3204) |
