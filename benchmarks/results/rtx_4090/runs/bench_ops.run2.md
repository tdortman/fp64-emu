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
Run:  [1/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.648731ms GPU, 1.674216ms CPU, 0.58s total GPU, 0.62s total wall, 352x 
Pass: Batch: 1.652082ms GPU, 0.58s total GPU, 0.58s total wall, 352x
Run:  [2/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.189937ms GPU, 1.213953ms CPU, 0.42s total GPU, 0.46s total wall, 356x 
Pass: Batch: 1.188189ms GPU, 0.52s total GPU, 0.52s total wall, 440x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.422705ms GPU, 2.448372ms CPU, 1.21s total GPU, 1.27s total wall, 500x 
Pass: Batch: 2.421066ms GPU, 1.21s total GPU, 1.21s total wall, 500x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.478712ms GPU, 1.503285ms CPU, 0.51s total GPU, 0.54s total wall, 342x 
Pass: Batch: 1.476686ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.077356ms GPU, 0.102023ms CPU, 0.03s total GPU, 0.08s total wall, 424x 
Pass: Batch: 0.075473ms GPU, 1.47s total GPU, 1.47s total wall, 19509x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.506457ms GPU, 0.530937ms CPU, 0.27s total GPU, 0.33s total wall, 542x 
Pass: Batch: 0.510424ms GPU, 0.52s total GPU, 0.52s total wall, 1027x
Run:  [7/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.662812ms GPU, 2.688092ms CPU, 1.21s total GPU, 1.26s total wall, 456x 
Pass: Batch: 2.657199ms GPU, 1.21s total GPU, 1.21s total wall, 456x
Run:  [8/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.181050ms GPU, 2.206038ms CPU, 0.97s total GPU, 1.02s total wall, 446x 
Pass: Batch: 2.179579ms GPU, 0.97s total GPU, 0.97s total wall, 446x
Run:  [9/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.000585ms GPU, 1.025139ms CPU, 0.69s total GPU, 0.77s total wall, 694x 
Pass: Batch: 1.011413ms GPU, 0.70s total GPU, 0.70s total wall, 694x
Run:  [10/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.995810ms GPU, 1.020662ms CPU, 0.35s total GPU, 0.38s total wall, 348x 
Pass: Batch: 0.996802ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [11/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.585218ms GPU, 0.609598ms CPU, 0.28s total GPU, 0.33s total wall, 478x 
Pass: Batch: 0.580746ms GPU, 0.52s total GPU, 0.52s total wall, 895x
Run:  [12/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.776196ms GPU, 0.801976ms CPU, 0.26s total GPU, 0.30s total wall, 336x 
Pass: Batch: 0.774261ms GPU, 0.52s total GPU, 0.52s total wall, 674x
Run:  [13/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.887303ms GPU, 0.915175ms CPU, 0.39s total GPU, 0.44s total wall, 444x 
Pass: Batch: 0.926195ms GPU, 0.55s total GPU, 0.55s total wall, 589x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.232509ms GPU, 0.256470ms CPU, 0.15s total GPU, 0.21s total wall, 624x 
Pass: Batch: 0.230042ms GPU, 0.52s total GPU, 0.52s total wall, 2274x
Run:  [15/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.408295ms GPU, 0.432747ms CPU, 0.20s total GPU, 0.26s total wall, 502x 
Pass: Batch: 0.422528ms GPU, 0.54s total GPU, 0.54s total wall, 1275x
Run:  [16/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.368433ms GPU, 1.393027ms CPU, 0.50s total GPU, 0.53s total wall, 362x 
Pass: Batch: 1.360899ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [17/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.872653ms GPU, 0.905895ms CPU, 0.40s total GPU, 0.45s total wall, 456x 
Pass: Batch: 0.879731ms GPU, 0.53s total GPU, 0.53s total wall, 599x
Run:  [18/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.435128ms GPU, 0.459355ms CPU, 0.32s total GPU, 0.40s total wall, 738x 
Pass: Batch: 0.436412ms GPU, 0.52s total GPU, 0.52s total wall, 1201x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.987098ms GPU, 2.011567ms CPU, 1.22s total GPU, 1.29s total wall, 616x 
Pass: Batch: 1.982690ms GPU, 1.22s total GPU, 1.22s total wall, 616x
Run:  [20/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.797618ms GPU, 0.822655ms CPU, 0.32s total GPU, 0.36s total wall, 398x 
Pass: Batch: 0.808493ms GPU, 0.53s total GPU, 0.53s total wall, 654x
Run:  [21/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.381097ms GPU, 0.410676ms CPU, 0.18s total GPU, 0.24s total wall, 474x 
Pass: Batch: 0.377164ms GPU, 0.52s total GPU, 0.52s total wall, 1370x
Run:  [22/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.303261ms GPU, 0.328831ms CPU, 0.14s total GPU, 0.19s total wall, 470x 
Pass: Batch: 0.307586ms GPU, 0.52s total GPU, 0.52s total wall, 1697x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.441189ms GPU, 0.464938ms CPU, 0.31s total GPU, 0.39s total wall, 710x 
Pass: Batch: 0.442729ms GPU, 0.52s total GPU, 0.52s total wall, 1184x
Run:  [24/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.202853ms GPU, 2.227487ms CPU, 0.85s total GPU, 0.89s total wall, 386x 
Pass: Batch: 2.200452ms GPU, 0.85s total GPU, 0.85s total wall, 386x
Run:  [25/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.856265ms GPU, 1.884361ms CPU, 0.79s total GPU, 0.84s total wall, 426x 
Pass: Batch: 1.868355ms GPU, 0.80s total GPU, 0.80s total wall, 426x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.875877ms GPU, 0.903366ms CPU, 0.31s total GPU, 0.35s total wall, 352x 
Pass: Batch: 0.873972ms GPU, 0.52s total GPU, 0.52s total wall, 598x
Run:  [27/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.859311ms GPU, 0.898080ms CPU, 0.46s total GPU, 0.53s total wall, 538x 
Pass: Batch: 0.857100ms GPU, 0.52s total GPU, 0.52s total wall, 609x
Run:  [28/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.360214ms GPU, 0.385064ms CPU, 0.23s total GPU, 0.29s total wall, 626x 
Pass: Batch: 0.359409ms GPU, 0.52s total GPU, 0.52s total wall, 1448x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.430060ms GPU, 0.455100ms CPU, 0.26s total GPU, 0.32s total wall, 602x 
Pass: Batch: 0.430607ms GPU, 0.52s total GPU, 0.52s total wall, 1212x
Run:  [30/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.281160ms GPU, 0.305543ms CPU, 0.10s total GPU, 0.14s total wall, 356x 
Pass: Batch: 0.285977ms GPU, 0.53s total GPU, 0.53s total wall, 1842x
Run:  [31/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.526545ms GPU, 0.551200ms CPU, 0.41s total GPU, 0.50s total wall, 782x 
Pass: Batch: 0.532254ms GPU, 0.53s total GPU, 0.53s total wall, 999x
Run:  [32/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.042340ms GPU, 1.067011ms CPU, 0.72s total GPU, 0.79s total wall, 688x 
Pass: Batch: 1.059347ms GPU, 0.73s total GPU, 0.73s total wall, 688x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.166771ms GPU, 0.190573ms CPU, 0.06s total GPU, 0.10s total wall, 368x 
Pass: Batch: 0.166947ms GPU, 0.52s total GPU, 0.52s total wall, 3134x
Run:  [34/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.165548ms GPU, 0.189260ms CPU, 0.09s total GPU, 0.15s total wall, 556x 
Pass: Batch: 0.163921ms GPU, 0.52s total GPU, 0.52s total wall, 3172x
Run:  [35/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.367537ms GPU, 1.391850ms CPU, 0.49s total GPU, 0.53s total wall, 360x 
Pass: Batch: 1.360736ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.247469ms GPU, 3.272617ms CPU, 1.11s total GPU, 1.15s total wall, 342x 
Pass: Batch: 3.268626ms GPU, 1.12s total GPU, 1.12s total wall, 342x
Run:  [37/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.278959ms GPU, 3.303519ms CPU, 1.09s total GPU, 1.12s total wall, 332x 
Pass: Batch: 3.277371ms GPU, 1.09s total GPU, 1.09s total wall, 332x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.679630ms GPU, 1.705062ms CPU, 0.61s total GPU, 0.65s total wall, 364x 
Pass: Batch: 1.678052ms GPU, 0.61s total GPU, 0.61s total wall, 364x
Run:  [39/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.652979ms GPU, 4.677690ms CPU, 2.14s total GPU, 2.19s total wall, 460x 
Pass: Batch: 4.650752ms GPU, 2.14s total GPU, 2.14s total wall, 460x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.982491ms GPU, 3.006218ms CPU, 0.98s total GPU, 1.02s total wall, 330x 
Pass: Batch: 2.980917ms GPU, 0.98s total GPU, 0.98s total wall, 330x
Run:  [41/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.522929ms GPU, 0.547481ms CPU, 0.22s total GPU, 0.26s total wall, 418x 
Pass: Batch: 0.520091ms GPU, 0.52s total GPU, 0.52s total wall, 998x
Run:  [42/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.082219ms GPU, 0.105829ms CPU, 0.03s total GPU, 0.06s total wall, 306x 
Pass: Batch: 0.080309ms GPU, 1.47s total GPU, 1.47s total wall, 18300x
Run:  [43/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.148298ms GPU, 0.173317ms CPU, 0.07s total GPU, 0.13s total wall, 504x 
Pass: Batch: 0.146095ms GPU, 0.51s total GPU, 0.51s total wall, 3472x
Run:  [44/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.146571ms GPU, 0.171314ms CPU, 0.08s total GPU, 0.13s total wall, 514x 
Pass: Batch: 0.144887ms GPU, 0.51s total GPU, 0.51s total wall, 3496x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.604823ms GPU, 0.628938ms CPU, 0.34s total GPU, 0.41s total wall, 570x 
Pass: Batch: 0.605059ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [46/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.300876ms GPU, 0.324736ms CPU, 0.11s total GPU, 0.15s total wall, 358x 
Pass: Batch: 0.298968ms GPU, 0.52s total GPU, 0.52s total wall, 1724x
Run:  [47/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.826306ms GPU, 0.852658ms CPU, 0.28s total GPU, 0.31s total wall, 334x 
Pass: Batch: 0.840813ms GPU, 0.53s total GPU, 0.53s total wall, 632x
Run:  [48/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.533156ms GPU, 3.558009ms CPU, 1.30s total GPU, 1.34s total wall, 368x 
Pass: Batch: 3.525732ms GPU, 1.30s total GPU, 1.30s total wall, 368x
Run:  [49/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.669382ms GPU, 1.693963ms CPU, 0.63s total GPU, 0.67s total wall, 376x 
Pass: Batch: 1.670305ms GPU, 0.63s total GPU, 0.63s total wall, 376x
Run:  [50/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.653585ms GPU, 1.678379ms CPU, 0.66s total GPU, 0.71s total wall, 400x 
Pass: Batch: 1.651425ms GPU, 0.66s total GPU, 0.66s total wall, 400x
Run:  [51/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.920548ms GPU, 0.945581ms CPU, 0.46s total GPU, 0.51s total wall, 496x 
Pass: Batch: 0.918955ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.203921ms GPU, 1.228973ms CPU, 0.57s total GPU, 0.62s total wall, 470x 
Pass: Batch: 1.202239ms GPU, 0.57s total GPU, 0.57s total wall, 470x
Run:  [53/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.546749ms GPU, 1.571661ms CPU, 0.92s total GPU, 0.98s total wall, 594x 
Pass: Batch: 1.565144ms GPU, 0.93s total GPU, 0.93s total wall, 594x
Run:  [54/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.291142ms GPU, 0.317538ms CPU, 0.17s total GPU, 0.23s total wall, 580x 
Pass: Batch: 0.292809ms GPU, 0.53s total GPU, 0.53s total wall, 1815x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.319485ms GPU, 0.344353ms CPU, 0.18s total GPU, 0.24s total wall, 558x 
Pass: Batch: 0.325904ms GPU, 0.53s total GPU, 0.53s total wall, 1636x
Run:  [56/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.216705ms GPU, 0.245323ms CPU, 0.12s total GPU, 0.19s total wall, 572x 
Pass: Batch: 0.220253ms GPU, 0.53s total GPU, 0.53s total wall, 2401x
Run:  [57/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.339478ms GPU, 0.363103ms CPU, 0.20s total GPU, 0.27s total wall, 596x 
Pass: Batch: 0.347543ms GPU, 0.54s total GPU, 0.54s total wall, 1548x
Run:  [58/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.370385ms GPU, 0.395785ms CPU, 0.21s total GPU, 0.27s total wall, 564x 
Pass: Batch: 0.378078ms GPU, 0.55s total GPU, 0.55s total wall, 1447x
Run:  [59/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.370570ms GPU, 1.394403ms CPU, 0.50s total GPU, 0.54s total wall, 364x 
Pass: Batch: 1.360907ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.013419ms GPU, 1.037651ms CPU, 0.66s total GPU, 0.73s total wall, 654x 
Pass: Batch: 1.034999ms GPU, 0.68s total GPU, 0.68s total wall, 654x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.930465ms GPU, 0.955648ms CPU, 0.35s total GPU, 0.39s total wall, 372x 
Pass: Batch: 0.935048ms GPU, 0.53s total GPU, 0.53s total wall, 565x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.856509ms GPU, 1.886519ms CPU, 0.94s total GPU, 1.00s total wall, 508x 
Pass: Batch: 1.873176ms GPU, 0.95s total GPU, 0.95s total wall, 508x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.109182ms GPU, 1.133433ms CPU, 0.49s total GPU, 0.54s total wall, 442x 
Pass: Batch: 1.120744ms GPU, 0.53s total GPU, 0.53s total wall, 472x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.070839ms GPU, 1.096386ms CPU, 0.51s total GPU, 0.57s total wall, 480x 
Pass: Batch: 1.067703ms GPU, 0.52s total GPU, 0.52s total wall, 489x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.186385ms GPU, 2.212111ms CPU, 1.32s total GPU, 1.39s total wall, 604x 
Pass: Batch: 2.185084ms GPU, 1.32s total GPU, 1.32s total wall, 604x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.299575ms GPU, 0.324858ms CPU, 0.10s total GPU, 0.13s total wall, 318x 
Pass: Batch: 0.306338ms GPU, 0.53s total GPU, 0.53s total wall, 1735x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.001573ms GPU, 0.022668ms CPU, 0.00s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.000047ms GPU, 1.35s total GPU, 1.35s total wall, 28403686x
Skip: N/A
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.591768ms GPU, 1.615812ms CPU, 1.28s total GPU, 1.37s total wall, 806x 
Pass: Batch: 1.604299ms GPU, 1.29s total GPU, 1.29s total wall, 806x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.070958ms GPU, 1.095966ms CPU, 0.34s total GPU, 0.38s total wall, 318x 
Pass: Batch: 1.069249ms GPU, 0.52s total GPU, 0.52s total wall, 487x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.828801ms GPU, 0.853296ms CPU, 0.25s total GPU, 0.29s total wall, 304x 
Pass: Batch: 0.832523ms GPU, 0.52s total GPU, 0.52s total wall, 630x
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.571129ms GPU, 0.595948ms CPU, 0.37s total GPU, 0.45s total wall, 656x 
Pass: Batch: 0.581400ms GPU, 0.53s total GPU, 0.53s total wall, 919x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.394841ms GPU, 0.419028ms CPU, 0.28s total GPU, 0.36s total wall, 710x 
Pass: Batch: 0.398558ms GPU, 0.53s total GPU, 0.53s total wall, 1328x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.305259ms GPU, 0.329026ms CPU, 0.17s total GPU, 0.23s total wall, 566x 
Pass: Batch: 0.301996ms GPU, 0.52s total GPU, 0.52s total wall, 1718x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.568231ms GPU, 0.593020ms CPU, 0.19s total GPU, 0.23s total wall, 334x 
Pass: Batch: 0.579227ms GPU, 0.53s total GPU, 0.53s total wall, 919x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.394441ms GPU, 0.417928ms CPU, 0.16s total GPU, 0.20s total wall, 400x 
Pass: Batch: 0.400771ms GPU, 0.53s total GPU, 0.53s total wall, 1324x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.303851ms GPU, 0.328938ms CPU, 0.22s total GPU, 0.30s total wall, 718x 
Pass: Batch: 0.301221ms GPU, 0.52s total GPU, 0.52s total wall, 1724x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.233057ms GPU, 0.257629ms CPU, 0.07s total GPU, 0.11s total wall, 318x 
Pass: Batch: 0.235077ms GPU, 0.52s total GPU, 0.52s total wall, 2215x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.450742ms GPU, 0.474957ms CPU, 0.24s total GPU, 0.29s total wall, 522x 
Pass: Batch: 0.449626ms GPU, 0.52s total GPU, 0.52s total wall, 1165x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.285191ms GPU, 0.308947ms CPU, 0.20s total GPU, 0.27s total wall, 692x 
Pass: Batch: 0.285872ms GPU, 0.52s total GPU, 0.52s total wall, 1835x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.287167ms GPU, 0.312393ms CPU, 0.17s total GPU, 0.24s total wall, 604x 
Pass: Batch: 0.287502ms GPU, 0.52s total GPU, 0.52s total wall, 1822x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.093062ms GPU, 0.116238ms CPU, 0.04s total GPU, 0.08s total wall, 408x 
Pass: Batch: 0.093230ms GPU, 0.50s total GPU, 0.50s total wall, 5413x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.224224ms GPU, 0.250910ms CPU, 0.12s total GPU, 0.18s total wall, 550x 
Pass: Batch: 0.219858ms GPU, 0.51s total GPU, 0.51s total wall, 2325x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.212836ms GPU, 0.239653ms CPU, 0.09s total GPU, 0.14s total wall, 430x 
Pass: Batch: 0.212197ms GPU, 0.51s total GPU, 0.51s total wall, 2424x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.094834ms GPU, 0.118621ms CPU, 0.04s total GPU, 0.09s total wall, 450x 
Pass: Batch: 0.095137ms GPU, 0.51s total GPU, 0.51s total wall, 5353x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.555552ms GPU, 2.580005ms CPU, 0.92s total GPU, 0.96s total wall, 360x 
Pass: Batch: 2.542068ms GPU, 0.92s total GPU, 0.92s total wall, 360x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.552387ms GPU, 2.576307ms CPU, 0.81s total GPU, 0.85s total wall, 318x 
Pass: Batch: 2.550381ms GPU, 0.81s total GPU, 0.81s total wall, 318x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.642990ms GPU, 1.666334ms CPU, 0.70s total GPU, 0.75s total wall, 426x 
Pass: Batch: 1.641354ms GPU, 0.70s total GPU, 0.70s total wall, 426x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.407026ms GPU, 1.431444ms CPU, 1.49s total GPU, 1.60s total wall, 1058x 
Pass: Batch: 1.420061ms GPU, 1.50s total GPU, 1.50s total wall, 1058x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.410523ms GPU, 1.434949ms CPU, 0.59s total GPU, 0.63s total wall, 416x 
Pass: Batch: 1.412497ms GPU, 0.59s total GPU, 0.59s total wall, 416x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.472760ms GPU, 1.497806ms CPU, 0.46s total GPU, 0.50s total wall, 314x 
Pass: Batch: 1.473073ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.466226ms GPU, 1.490625ms CPU, 0.66s total GPU, 0.71s total wall, 452x 
Pass: Batch: 1.478568ms GPU, 0.67s total GPU, 0.67s total wall, 452x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.324031ms GPU, 1.348585ms CPU, 0.41s total GPU, 0.44s total wall, 310x 
Pass: Batch: 1.321821ms GPU, 0.52s total GPU, 0.52s total wall, 396x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.339039ms GPU, 1.363005ms CPU, 0.52s total GPU, 0.56s total wall, 386x 
Pass: Batch: 1.336781ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.361987ms GPU, 1.385774ms CPU, 0.52s total GPU, 0.56s total wall, 380x 
Pass: Batch: 1.362790ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.135584ms GPU, 1.161947ms CPU, 0.35s total GPU, 0.39s total wall, 312x 
Pass: Batch: 1.134752ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.129286ms GPU, 1.153349ms CPU, 0.62s total GPU, 0.68s total wall, 548x 
Pass: Batch: 1.128136ms GPU, 0.62s total GPU, 0.62s total wall, 548x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.805047ms GPU, 1.829491ms CPU, 0.76s total GPU, 0.81s total wall, 422x 
Pass: Batch: 1.817896ms GPU, 0.77s total GPU, 0.77s total wall, 422x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.717907ms GPU, 2.742343ms CPU, 1.43s total GPU, 1.49s total wall, 526x 
Pass: Batch: 2.706938ms GPU, 1.42s total GPU, 1.42s total wall, 526x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.310797ms GPU, 2.336158ms CPU, 1.04s total GPU, 1.08s total wall, 448x 
Pass: Batch: 2.313854ms GPU, 1.04s total GPU, 1.04s total wall, 448x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.018943ms GPU, 4.044294ms CPU, 1.74s total GPU, 1.79s total wall, 434x 
Pass: Batch: 4.020696ms GPU, 1.74s total GPU, 1.75s total wall, 434x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.991467ms GPU, 1.014972ms CPU, 0.34s total GPU, 0.38s total wall, 342x 
Pass: Batch: 0.992079ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.864956ms GPU, 0.891685ms CPU, 0.35s total GPU, 0.40s total wall, 402x 
Pass: Batch: 0.872104ms GPU, 0.53s total GPU, 0.53s total wall, 607x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.864309ms GPU, 0.890503ms CPU, 0.32s total GPU, 0.37s total wall, 368x 
Pass: Batch: 0.875769ms GPU, 0.53s total GPU, 0.53s total wall, 608x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.850092ms GPU, 0.875575ms CPU, 0.32s total GPU, 0.36s total wall, 376x 
Pass: Batch: 0.862171ms GPU, 0.53s total GPU, 0.53s total wall, 617x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.522478ms GPU, 1.547222ms CPU, 0.62s total GPU, 0.67s total wall, 410x 
Pass: Batch: 1.524229ms GPU, 0.62s total GPU, 0.63s total wall, 410x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.670790ms GPU, 1.694580ms CPU, 0.81s total GPU, 0.86s total wall, 486x 
Pass: Batch: 1.669152ms GPU, 0.81s total GPU, 0.81s total wall, 486x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.595961ms GPU, 1.620195ms CPU, 0.55s total GPU, 0.59s total wall, 346x 
Pass: Batch: 1.604800ms GPU, 0.56s total GPU, 0.56s total wall, 346x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.594459ms GPU, 1.618743ms CPU, 0.75s total GPU, 0.80s total wall, 470x 
Pass: Batch: 1.582491ms GPU, 0.74s total GPU, 0.74s total wall, 470x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.642535ms GPU, 1.666701ms CPU, 0.74s total GPU, 0.79s total wall, 452x 
Pass: Batch: 1.638067ms GPU, 0.74s total GPU, 0.74s total wall, 452x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.673564ms GPU, 2.697604ms CPU, 0.83s total GPU, 0.86s total wall, 312x 
Pass: Batch: 2.670467ms GPU, 0.83s total GPU, 0.83s total wall, 312x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.439546ms GPU, 1.465294ms CPU, 0.70s total GPU, 0.75s total wall, 488x 
Pass: Batch: 1.435493ms GPU, 0.70s total GPU, 0.70s total wall, 488x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.447454ms GPU, 1.471417ms CPU, 0.78s total GPU, 0.83s total wall, 536x 
Pass: Batch: 1.443378ms GPU, 0.77s total GPU, 0.77s total wall, 536x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.564476ms GPU, 2.589269ms CPU, 1.28s total GPU, 1.33s total wall, 500x 
Pass: Batch: 2.551202ms GPU, 1.28s total GPU, 1.28s total wall, 500x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.330735ms GPU, 3.357398ms CPU, 1.55s total GPU, 1.59s total wall, 464x 
Pass: Batch: 3.328060ms GPU, 1.54s total GPU, 1.54s total wall, 464x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.288379ms GPU, 3.312528ms CPU, 1.43s total GPU, 1.48s total wall, 436x 
Pass: Batch: 3.284806ms GPU, 1.43s total GPU, 1.43s total wall, 436x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.728579ms GPU, 3.754468ms CPU, 1.65s total GPU, 1.69s total wall, 442x 
Pass: Batch: 3.726211ms GPU, 1.65s total GPU, 1.65s total wall, 442x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.904225ms GPU, 2.927639ms CPU, 1.17s total GPU, 1.21s total wall, 402x 
Pass: Batch: 2.902900ms GPU, 1.17s total GPU, 1.17s total wall, 402x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.326722ms GPU, 3.352673ms CPU, 1.06s total GPU, 1.10s total wall, 320x 
Pass: Batch: 3.324416ms GPU, 1.06s total GPU, 1.06s total wall, 320x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.474096ms GPU, 4.498996ms CPU, 1.83s total GPU, 1.87s total wall, 408x 
Pass: Batch: 4.472566ms GPU, 1.82s total GPU, 1.82s total wall, 408x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.059253ms GPU, 1.083535ms CPU, 0.44s total GPU, 0.48s total wall, 418x 
Pass: Batch: 1.058926ms GPU, 0.52s total GPU, 0.52s total wall, 493x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.847496ms GPU, 0.872844ms CPU, 0.44s total GPU, 0.49s total wall, 516x 
Pass: Batch: 0.852236ms GPU, 0.52s total GPU, 0.53s total wall, 616x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.524263ms GPU, 2.549062ms CPU, 1.18s total GPU, 1.23s total wall, 468x 
Pass: Batch: 2.512592ms GPU, 1.18s total GPU, 1.18s total wall, 468x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.435006ms GPU, 2.459433ms CPU, 0.87s total GPU, 0.91s total wall, 358x 
Pass: Batch: 2.415670ms GPU, 0.86s total GPU, 0.86s total wall, 358x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.680893ms GPU, 1.704602ms CPU, 0.58s total GPU, 0.62s total wall, 346x 
Pass: Batch: 1.686252ms GPU, 0.58s total GPU, 0.58s total wall, 346x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.045359ms GPU, 9.072591ms CPU, 3.51s total GPU, 3.55s total wall, 388x 
Pass: Batch: 9.040806ms GPU, 3.51s total GPU, 3.51s total wall, 388x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.695110ms GPU, 2.719912ms CPU, 1.69s total GPU, 1.74s total wall, 626x 
Pass: Batch: 2.705837ms GPU, 1.69s total GPU, 1.69s total wall, 626x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.607346ms GPU, 3.632122ms CPU, 1.78s total GPU, 1.82s total wall, 494x 
Pass: Batch: 3.603269ms GPU, 1.78s total GPU, 1.78s total wall, 494x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.733057ms GPU, 3.757394ms CPU, 1.94s total GPU, 1.98s total wall, 520x 
Pass: Batch: 3.729174ms GPU, 1.94s total GPU, 1.94s total wall, 520x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.085325ms GPU, 4.110550ms CPU, 2.61s total GPU, 2.67s total wall, 640x 
Pass: Batch: 4.088359ms GPU, 2.62s total GPU, 2.62s total wall, 640x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.834047ms GPU, 1.858243ms CPU, 0.86s total GPU, 0.90s total wall, 470x 
Pass: Batch: 1.831019ms GPU, 0.86s total GPU, 0.86s total wall, 470x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.947016ms GPU, 1.971834ms CPU, 0.83s total GPU, 0.87s total wall, 428x 
Pass: Batch: 1.945521ms GPU, 0.83s total GPU, 0.83s total wall, 428x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.548456ms GPU, 3.573903ms CPU, 2.42s total GPU, 2.48s total wall, 682x 
Pass: Batch: 3.542216ms GPU, 2.42s total GPU, 2.42s total wall, 682x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.464135ms GPU, 4.489013ms CPU, 3.35s total GPU, 3.41s total wall, 750x 
Pass: Batch: 4.455144ms GPU, 3.34s total GPU, 3.34s total wall, 750x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.911802ms GPU, 3.938193ms CPU, 3.12s total GPU, 3.19s total wall, 798x 
Pass: Batch: 3.900864ms GPU, 3.11s total GPU, 3.11s total wall, 798x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.263047ms GPU, 10.288040ms CPU, 8.99s total GPU, 9.07s total wall, 876x 
Pass: Batch: 10.251447ms GPU, 8.98s total GPU, 8.98s total wall, 876x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.418518ms GPU, 7.443855ms CPU, 6.75s total GPU, 6.83s total wall, 910x 
Pass: Batch: 7.410765ms GPU, 6.74s total GPU, 6.74s total wall, 910x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.183130ms GPU, 9.208109ms CPU, 7.13s total GPU, 7.19s total wall, 776x 
Pass: Batch: 9.175218ms GPU, 7.12s total GPU, 7.12s total wall, 776x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.916719ms GPU, 9.944217ms CPU, 5.67s total GPU, 5.72s total wall, 572x 
Pass: Batch: 9.902314ms GPU, 5.66s total GPU, 5.66s total wall, 572x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.081604ms GPU, 3.106452ms CPU, 1.89s total GPU, 1.94s total wall, 612x 
Pass: Batch: 3.088080ms GPU, 1.89s total GPU, 1.89s total wall, 612x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.422901ms GPU, 3.447310ms CPU, 2.00s total GPU, 2.05s total wall, 584x 
Pass: Batch: 3.429770ms GPU, 2.00s total GPU, 2.00s total wall, 584x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.830657ms GPU, 6.855548ms CPU, 4.66s total GPU, 4.71s total wall, 682x 
Pass: Batch: 6.814047ms GPU, 4.65s total GPU, 4.65s total wall, 682x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.884001ms GPU, 4.910656ms CPU, 2.91s total GPU, 2.96s total wall, 596x 
Pass: Batch: 4.882721ms GPU, 2.91s total GPU, 2.91s total wall, 596x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.729035ms GPU, 6.753409ms CPU, 3.39s total GPU, 3.43s total wall, 504x 
Pass: Batch: 6.715459ms GPU, 3.38s total GPU, 3.38s total wall, 504x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.523435ms GPU, 7.548770ms CPU, 5.39s total GPU, 5.44s total wall, 716x 
Pass: Batch: 7.523430ms GPU, 5.39s total GPU, 5.39s total wall, 716x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.462072ms GPU, 4.486732ms CPU, 1.85s total GPU, 1.88s total wall, 414x 
Pass: Batch: 4.456886ms GPU, 1.85s total GPU, 1.85s total wall, 414x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.482738ms GPU, 4.506824ms CPU, 2.00s total GPU, 2.03s total wall, 446x 
Pass: Batch: 4.478974ms GPU, 2.00s total GPU, 2.00s total wall, 446x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.726684ms GPU, 4.751472ms CPU, 2.19s total GPU, 2.23s total wall, 464x 
Pass: Batch: 4.721463ms GPU, 2.19s total GPU, 2.19s total wall, 464x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.879815ms GPU, 8.905653ms CPU, 3.80s total GPU, 3.84s total wall, 428x 
Pass: Batch: 8.868737ms GPU, 3.80s total GPU, 3.80s total wall, 428x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.865815ms GPU, 1.890695ms CPU, 0.88s total GPU, 0.92s total wall, 470x 
Pass: Batch: 1.862992ms GPU, 0.88s total GPU, 0.88s total wall, 470x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.010706ms GPU, 2.035052ms CPU, 0.88s total GPU, 0.92s total wall, 438x 
Pass: Batch: 2.024111ms GPU, 0.89s total GPU, 0.89s total wall, 438x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.985907ms GPU, 5.010946ms CPU, 1.92s total GPU, 1.96s total wall, 386x 
Pass: Batch: 4.980762ms GPU, 1.92s total GPU, 1.92s total wall, 386x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.361373ms GPU, 7.385960ms CPU, 3.68s total GPU, 3.72s total wall, 500x 
Pass: Batch: 7.352351ms GPU, 3.68s total GPU, 3.68s total wall, 500x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.235217ms GPU, 7.260476ms CPU, 6.01s total GPU, 6.08s total wall, 830x 
Pass: Batch: 7.226472ms GPU, 6.00s total GPU, 6.00s total wall, 830x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.607561ms GPU, 16.632881ms CPU, 14.52s total GPU, 14.59s total wall, 874x 
Pass: Batch: 16.595748ms GPU, 14.50s total GPU, 14.51s total wall, 874x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.020679ms GPU, 9.046182ms CPU, 6.35s total GPU, 6.41s total wall, 704x 
Pass: Batch: 9.014621ms GPU, 6.35s total GPU, 6.35s total wall, 704x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.841596ms GPU, 10.866942ms CPU, 8.98s total GPU, 9.04s total wall, 828x 
Pass: Batch: 10.832737ms GPU, 8.97s total GPU, 8.97s total wall, 828x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.310781ms GPU, 11.336310ms CPU, 5.97s total GPU, 6.02s total wall, 528x 
Pass: Batch: 11.295713ms GPU, 5.96s total GPU, 5.96s total wall, 528x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.109615ms GPU, 3.135179ms CPU, 1.56s total GPU, 1.60s total wall, 502x 
Pass: Batch: 3.108548ms GPU, 1.56s total GPU, 1.56s total wall, 502x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.480236ms GPU, 3.504676ms CPU, 1.20s total GPU, 1.23s total wall, 346x 
Pass: Batch: 3.477365ms GPU, 1.20s total GPU, 1.20s total wall, 346x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.796802ms GPU, 10.822639ms CPU, 8.46s total GPU, 8.53s total wall, 784x 
Pass: Batch: 10.782491ms GPU, 8.45s total GPU, 8.45s total wall, 784x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.316414ms GPU, 6.342314ms CPU, 3.76s total GPU, 3.81s total wall, 596x 
Pass: Batch: 6.312448ms GPU, 3.76s total GPU, 3.76s total wall, 596x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.883685ms GPU, 6.909423ms CPU, 4.67s total GPU, 4.72s total wall, 678x 
Pass: Batch: 6.875157ms GPU, 4.66s total GPU, 4.66s total wall, 678x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 42.387043ms GPU, 42.411767ms CPU, 15.01s total GPU, 15.03s total wall, 354x 
Pass: Batch: 42.344841ms GPU, 14.99s total GPU, 14.99s total wall, 354x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.660330ms GPU, 2.685465ms CPU, 1.90s total GPU, 1.96s total wall, 714x 
Pass: Batch: 2.680263ms GPU, 1.91s total GPU, 1.91s total wall, 714x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.550728ms GPU, 3.574778ms CPU, 1.19s total GPU, 1.22s total wall, 336x 
Pass: Batch: 3.545130ms GPU, 1.19s total GPU, 1.19s total wall, 336x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.763681ms GPU, 3.788113ms CPU, 2.18s total GPU, 2.23s total wall, 580x 
Pass: Batch: 3.759399ms GPU, 2.18s total GPU, 2.18s total wall, 580x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.883285ms GPU, 5.910799ms CPU, 2.98s total GPU, 3.02s total wall, 506x 
Pass: Batch: 5.872636ms GPU, 2.97s total GPU, 2.97s total wall, 506x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.825138ms GPU, 1.849989ms CPU, 1.01s total GPU, 1.05s total wall, 552x 
Pass: Batch: 1.823928ms GPU, 1.01s total GPU, 1.01s total wall, 552x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.941311ms GPU, 1.965578ms CPU, 0.69s total GPU, 0.72s total wall, 356x 
Pass: Batch: 1.939974ms GPU, 0.69s total GPU, 0.69s total wall, 356x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.551544ms GPU, 3.577535ms CPU, 1.72s total GPU, 1.76s total wall, 484x 
Pass: Batch: 3.546201ms GPU, 1.72s total GPU, 1.72s total wall, 484x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.456357ms GPU, 4.480567ms CPU, 2.63s total GPU, 2.68s total wall, 590x 
Pass: Batch: 4.446484ms GPU, 2.62s total GPU, 2.62s total wall, 590x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.132154ms GPU, 4.156905ms CPU, 3.33s total GPU, 3.40s total wall, 806x 
Pass: Batch: 4.123129ms GPU, 3.32s total GPU, 3.32s total wall, 806x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.277080ms GPU, 10.302087ms CPU, 6.87s total GPU, 6.92s total wall, 668x 
Pass: Batch: 10.263693ms GPU, 6.86s total GPU, 6.86s total wall, 668x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.392693ms GPU, 7.417431ms CPU, 3.64s total GPU, 3.68s total wall, 492x 
Pass: Batch: 7.387338ms GPU, 3.63s total GPU, 3.63s total wall, 492x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.213896ms GPU, 9.238546ms CPU, 6.51s total GPU, 6.56s total wall, 706x 
Pass: Batch: 9.204916ms GPU, 6.50s total GPU, 6.50s total wall, 706x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.929497ms GPU, 9.954082ms CPU, 6.22s total GPU, 6.27s total wall, 626x 
Pass: Batch: 9.906845ms GPU, 6.20s total GPU, 6.20s total wall, 626x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.071252ms GPU, 3.095382ms CPU, 1.66s total GPU, 1.71s total wall, 542x 
Pass: Batch: 3.073277ms GPU, 1.67s total GPU, 1.67s total wall, 542x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.419684ms GPU, 3.443751ms CPU, 2.65s total GPU, 2.71s total wall, 774x 
Pass: Batch: 3.428828ms GPU, 2.65s total GPU, 2.65s total wall, 774x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.878066ms GPU, 6.903102ms CPU, 4.83s total GPU, 4.89s total wall, 702x 
Pass: Batch: 6.852786ms GPU, 4.81s total GPU, 4.81s total wall, 702x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.894302ms GPU, 4.923171ms CPU, 2.08s total GPU, 2.12s total wall, 426x 
Pass: Batch: 4.889925ms GPU, 2.08s total GPU, 2.08s total wall, 426x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.751663ms GPU, 6.776538ms CPU, 6.01s total GPU, 6.08s total wall, 890x 
Pass: Batch: 6.741877ms GPU, 6.00s total GPU, 6.00s total wall, 890x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.432325ms GPU, 10.457082ms CPU, 7.55s total GPU, 7.61s total wall, 724x 
Pass: Batch: 10.423720ms GPU, 7.55s total GPU, 7.55s total wall, 724x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.448481ms GPU, 4.472878ms CPU, 2.32s total GPU, 2.36s total wall, 522x 
Pass: Batch: 4.444554ms GPU, 2.32s total GPU, 2.32s total wall, 522x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.549969ms GPU, 4.574834ms CPU, 2.58s total GPU, 2.62s total wall, 566x 
Pass: Batch: 4.546379ms GPU, 2.57s total GPU, 2.57s total wall, 566x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.755504ms GPU, 4.779819ms CPU, 2.13s total GPU, 2.17s total wall, 448x 
Pass: Batch: 4.750530ms GPU, 2.13s total GPU, 2.13s total wall, 448x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.838907ms GPU, 8.863796ms CPU, 4.90s total GPU, 4.94s total wall, 554x 
Pass: Batch: 8.828771ms GPU, 4.89s total GPU, 4.89s total wall, 554x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.862398ms GPU, 1.886867ms CPU, 0.80s total GPU, 0.84s total wall, 430x 
Pass: Batch: 1.860715ms GPU, 0.80s total GPU, 0.80s total wall, 430x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.006470ms GPU, 2.030609ms CPU, 1.31s total GPU, 1.37s total wall, 654x 
Pass: Batch: 2.003730ms GPU, 1.31s total GPU, 1.31s total wall, 654x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.987228ms GPU, 5.011447ms CPU, 3.43s total GPU, 3.49s total wall, 688x 
Pass: Batch: 4.981112ms GPU, 3.43s total GPU, 3.43s total wall, 688x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.335087ms GPU, 7.359986ms CPU, 4.21s total GPU, 4.26s total wall, 574x 
Pass: Batch: 7.328586ms GPU, 4.21s total GPU, 4.21s total wall, 574x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.244313ms GPU, 7.269483ms CPU, 5.45s total GPU, 5.51s total wall, 752x 
Pass: Batch: 7.236794ms GPU, 5.44s total GPU, 5.44s total wall, 752x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.591235ms GPU, 16.616445ms CPU, 11.88s total GPU, 11.94s total wall, 716x 
Pass: Batch: 16.580973ms GPU, 11.87s total GPU, 11.87s total wall, 716x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.045382ms GPU, 9.070745ms CPU, 5.86s total GPU, 5.91s total wall, 648x 
Pass: Batch: 9.039667ms GPU, 5.86s total GPU, 5.86s total wall, 648x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.873738ms GPU, 14.899508ms CPU, 8.42s total GPU, 8.47s total wall, 566x 
Pass: Batch: 14.854714ms GPU, 8.41s total GPU, 8.41s total wall, 566x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.343904ms GPU, 11.368790ms CPU, 6.13s total GPU, 6.17s total wall, 540x 
Pass: Batch: 11.330899ms GPU, 6.12s total GPU, 6.12s total wall, 540x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.113964ms GPU, 3.138705ms CPU, 1.41s total GPU, 1.45s total wall, 454x 
Pass: Batch: 3.112674ms GPU, 1.41s total GPU, 1.41s total wall, 454x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.480704ms GPU, 3.505789ms CPU, 1.18s total GPU, 1.21s total wall, 340x 
Pass: Batch: 3.478022ms GPU, 1.18s total GPU, 1.18s total wall, 340x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.810610ms GPU, 10.835034ms CPU, 6.88s total GPU, 6.93s total wall, 636x 
Pass: Batch: 10.794249ms GPU, 6.87s total GPU, 6.87s total wall, 636x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.321869ms GPU, 6.346110ms CPU, 3.40s total GPU, 3.44s total wall, 538x 
Pass: Batch: 6.317631ms GPU, 3.40s total GPU, 3.40s total wall, 538x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.897036ms GPU, 6.922597ms CPU, 4.00s total GPU, 4.05s total wall, 580x 
Pass: Batch: 6.888614ms GPU, 4.00s total GPU, 4.00s total wall, 580x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 42.478681ms GPU, 42.504823ms CPU, 14.99s total GPU, 15.02s total wall, 353x 
Pass: Batch: 42.444238ms GPU, 14.98s total GPU, 14.98s total wall, 353x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.111203ms GPU, 5.135186ms CPU, 1.58s total GPU, 1.62s total wall, 310x 
Pass: Batch: 5.108845ms GPU, 1.58s total GPU, 1.58s total wall, 310x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.450300ms GPU, 5.473961ms CPU, 1.98s total GPU, 2.02s total wall, 364x 
Pass: Batch: 5.448687ms GPU, 1.98s total GPU, 1.98s total wall, 364x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.450284ms GPU, 5.473904ms CPU, 1.91s total GPU, 1.94s total wall, 350x 
Pass: Batch: 5.448675ms GPU, 1.91s total GPU, 1.91s total wall, 350x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.830491ms GPU, 8.855507ms CPU, 2.70s total GPU, 2.74s total wall, 306x 
Pass: Batch: 8.828841ms GPU, 2.70s total GPU, 2.70s total wall, 306x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.704375ms GPU, 2.728814ms CPU, 1.04s total GPU, 1.08s total wall, 384x 
Pass: Batch: 2.702744ms GPU, 1.04s total GPU, 1.04s total wall, 384x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.871241ms GPU, 2.901266ms CPU, 1.91s total GPU, 1.99s total wall, 664x 
Pass: Batch: 2.869623ms GPU, 1.91s total GPU, 1.91s total wall, 664x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.330603ms GPU, 3.357241ms CPU, 1.07s total GPU, 1.11s total wall, 322x 
Pass: Batch: 3.328957ms GPU, 1.07s total GPU, 1.07s total wall, 322x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.097235ms GPU, 3.121985ms CPU, 1.54s total GPU, 1.60s total wall, 498x 
Pass: Batch: 3.095607ms GPU, 1.54s total GPU, 1.54s total wall, 498x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.090510ms GPU, 3.116562ms CPU, 1.61s total GPU, 1.67s total wall, 522x 
Pass: Batch: 3.088963ms GPU, 1.61s total GPU, 1.61s total wall, 522x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.349198ms GPU, 4.373428ms CPU, 1.44s total GPU, 1.48s total wall, 332x 
Pass: Batch: 4.347614ms GPU, 1.44s total GPU, 1.44s total wall, 332x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.196058ms GPU, 4.220844ms CPU, 1.98s total GPU, 2.03s total wall, 472x 
Pass: Batch: 4.194469ms GPU, 1.98s total GPU, 1.98s total wall, 472x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.299217ms GPU, 6.323595ms CPU, 2.67s total GPU, 2.72s total wall, 424x 
Pass: Batch: 6.297631ms GPU, 2.67s total GPU, 2.67s total wall, 424x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.203106ms GPU, 14.227344ms CPU, 4.91s total GPU, 4.95s total wall, 346x 
Pass: Batch: 14.201463ms GPU, 4.91s total GPU, 4.91s total wall, 346x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.587795ms GPU, 2.611578ms CPU, 1.17s total GPU, 1.22s total wall, 454x 
Pass: Batch: 2.586166ms GPU, 1.17s total GPU, 1.17s total wall, 454x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.498741ms GPU, 2.523757ms CPU, 0.76s total GPU, 0.79s total wall, 304x 
Pass: Batch: 2.497131ms GPU, 0.76s total GPU, 0.76s total wall, 304x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.666172ms GPU, 1.691132ms CPU, 0.69s total GPU, 0.74s total wall, 416x 
Pass: Batch: 1.664606ms GPU, 0.69s total GPU, 0.69s total wall, 416x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.656529ms GPU, 3.682198ms CPU, 1.49s total GPU, 1.54s total wall, 408x 
Pass: Batch: 3.654899ms GPU, 1.49s total GPU, 1.49s total wall, 408x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.285311ms GPU, 6.310092ms CPU, 2.74s total GPU, 2.79s total wall, 436x 
Pass: Batch: 6.283683ms GPU, 2.74s total GPU, 2.74s total wall, 436x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.387186ms GPU, 10.411492ms CPU, 3.97s total GPU, 4.01s total wall, 382x 
Pass: Batch: 10.385595ms GPU, 3.97s total GPU, 3.97s total wall, 382x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.294092ms GPU, 5.318897ms CPU, 2.04s total GPU, 2.08s total wall, 386x 
Pass: Batch: 5.281235ms GPU, 2.04s total GPU, 2.04s total wall, 386x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.617829ms GPU, 5.642313ms CPU, 2.49s total GPU, 2.54s total wall, 444x 
Pass: Batch: 5.616405ms GPU, 2.49s total GPU, 2.49s total wall, 444x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.617920ms GPU, 5.642702ms CPU, 1.81s total GPU, 1.84s total wall, 322x 
Pass: Batch: 5.616398ms GPU, 1.81s total GPU, 1.81s total wall, 322x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 9.002474ms GPU, 9.026385ms CPU, 3.28s total GPU, 3.31s total wall, 364x 
Pass: Batch: 9.001525ms GPU, 3.28s total GPU, 3.28s total wall, 364x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.871464ms GPU, 2.903422ms CPU, 1.70s total GPU, 1.76s total wall, 592x 
Pass: Batch: 2.869909ms GPU, 1.70s total GPU, 1.70s total wall, 592x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.037809ms GPU, 3.061468ms CPU, 0.98s total GPU, 1.01s total wall, 322x 
Pass: Batch: 3.036259ms GPU, 0.98s total GPU, 0.98s total wall, 322x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.841892ms GPU, 3.866519ms CPU, 1.30s total GPU, 1.33s total wall, 338x 
Pass: Batch: 3.840418ms GPU, 1.30s total GPU, 1.30s total wall, 338x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.300178ms GPU, 3.323725ms CPU, 1.67s total GPU, 1.72s total wall, 506x 
Pass: Batch: 3.298415ms GPU, 1.67s total GPU, 1.67s total wall, 506x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.301461ms GPU, 3.327795ms CPU, 1.14s total GPU, 1.17s total wall, 344x 
Pass: Batch: 3.299727ms GPU, 1.14s total GPU, 1.14s total wall, 344x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.763809ms GPU, 5.788367ms CPU, 2.79s total GPU, 2.84s total wall, 484x 
Pass: Batch: 5.762187ms GPU, 2.79s total GPU, 2.79s total wall, 484x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.991807ms GPU, 5.016826ms CPU, 1.74s total GPU, 1.77s total wall, 348x 
Pass: Batch: 4.990185ms GPU, 1.74s total GPU, 1.74s total wall, 348x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.463187ms GPU, 6.487399ms CPU, 2.28s total GPU, 2.31s total wall, 352x 
Pass: Batch: 6.461589ms GPU, 2.27s total GPU, 2.27s total wall, 352x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 14.346049ms GPU, 14.370914ms CPU, 4.91s total GPU, 4.94s total wall, 342x 
Pass: Batch: 14.344336ms GPU, 4.91s total GPU, 4.91s total wall, 342x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.765026ms GPU, 2.789831ms CPU, 0.92s total GPU, 0.95s total wall, 332x 
Pass: Batch: 2.763400ms GPU, 0.92s total GPU, 0.92s total wall, 332x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.667735ms GPU, 2.692096ms CPU, 1.08s total GPU, 1.12s total wall, 404x 
Pass: Batch: 2.666199ms GPU, 1.08s total GPU, 1.08s total wall, 404x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.722984ms GPU, 6.746314ms CPU, 2.46s total GPU, 2.50s total wall, 366x 
Pass: Batch: 6.721483ms GPU, 2.46s total GPU, 2.46s total wall, 366x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.824871ms GPU, 3.849981ms CPU, 1.45s total GPU, 1.49s total wall, 380x 
Pass: Batch: 3.823274ms GPU, 1.45s total GPU, 1.45s total wall, 380x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.455699ms GPU, 6.481183ms CPU, 3.73s total GPU, 3.79s total wall, 578x 
Pass: Batch: 6.454392ms GPU, 3.73s total GPU, 3.73s total wall, 578x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.540492ms GPU, 10.564654ms CPU, 4.36s total GPU, 4.40s total wall, 414x 
Pass: Batch: 10.538974ms GPU, 4.36s total GPU, 4.36s total wall, 414x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 805306368 |    352x |   1.674 ms | 0.66% |   1.649 ms | 0.20% | 488.440G |    352x |   1.652 ms | rel 4.54e-15 |
|  CCCL_fp64emu_unp_mid | 805306368 |    356x |   1.214 ms | 0.16% |   1.190 ms | 0.05% | 676.764G |    440x |   1.188 ms | rel 4.54e-15 |
|     CCCL_fp64emu_high | 805306368 |    500x |   2.448 ms | 0.26% |   2.423 ms | 0.03% | 332.400G |    500x |   2.421 ms |        0 ULP |
|      CCCL_fp64emu_mid | 805306368 |    342x |   1.503 ms | 0.33% |   1.479 ms | 0.04% | 544.600G |    354x |   1.477 ms | rel 4.11e-15 |
|             BFP64_58b | 805306368 |    424x | 102.023 us | 5.94% |  77.356 us | 0.61% |  10.410T |  19509x |  75.473 us |       finite |
|  uFP64_Exact_DualPipe | 603979776 |    542x | 530.937 us | 0.72% | 506.457 us | 0.15% |   1.193T |   1027x | 510.424 us |       finite |
|          Mesa_float64 | 805306368 |    456x |   2.688 ms | 0.52% |   2.663 ms | 0.47% | 302.427G |    456x |   2.657 ms |        0 ULP |
|             SoftFloat | 805306368 |    446x |   2.206 ms | 0.29% |   2.181 ms | 0.11% | 369.229G |    446x |   2.180 ms |        0 ULP |
|    uFP64_Exact_Native | 805306368 |    694x |   1.025 ms | 0.64% |   1.001 ms | 0.47% | 804.836G |    694x |   1.011 ms |        0 ULP |
|           uFP64_Exact | 805306368 |    348x |   1.021 ms | 0.73% | 995.810 us | 0.45% | 808.695G |    525x | 996.802 us |        0 ULP |
|        uFP64_DualPipe | 805306368 |    478x | 609.598 us | 0.99% | 585.218 us | 0.76% |   1.376T |    895x | 580.746 us |       finite |
|             uFP64_61b | 805306368 |    336x | 801.976 us | 0.85% | 776.196 us | 0.14% |   1.038T |    674x | 774.261 us | rel 4.54e-15 |
|              TF72_72b | 805306368 |    444x | 915.175 us | 0.96% | 887.303 us | 0.93% | 907.589G |    589x | 926.195 us | rel 4.54e-15 |
|      CCCL_fp32mp2_mid | 805306368 |    624x | 256.470 us | 3.19% | 232.509 us | 2.52% |   3.464T |   2274x | 230.042 us | rel 8.22e-15 |
|              DF64_48b | 805306368 |    502x | 432.747 us | 1.68% | 408.295 us | 0.84% |   1.972T |   1275x | 422.528 us | rel 2.57e-14 |
|           Native_FP64 | 805306368 |    362x |   1.393 ms | 1.35% |   1.368 ms | 1.22% | 588.488G |    385x |   1.361 ms |        0 ULP |

## bench_mul

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high |  805306368 |    456x | 905.895 us | 1.13% | 872.653 us | 0.24% | 922.826G |    599x | 879.731 us | rel 1.33e-15 |
|  CCCL_fp64emu_unp_mid |  805306368 |    738x | 459.355 us | 1.17% | 435.128 us | 0.60% |   1.851T |   1201x | 436.412 us | rel 1.78e-15 |
|     CCCL_fp64emu_high |  805306368 |    616x |   2.012 ms | 0.50% |   1.987 ms | 0.42% | 405.268G |    616x |   1.983 ms |        0 ULP |
|      CCCL_fp64emu_mid |  805306368 |    398x | 822.655 us | 0.81% | 797.618 us | 0.07% |   1.010T |    654x | 808.493 us | rel 3.09e-14 |
|        BFP64_DualPipe | 1207959552 |    474x | 410.676 us | 2.75% | 381.097 us | 0.90% |   3.170T |   1370x | 377.164 us |       finite |
|             BFP64_58b |  805306368 |    470x | 328.831 us | 3.01% | 303.261 us | 0.16% |   2.655T |   1697x | 307.586 us |       finite |
|  uFP64_Exact_DualPipe |  603979776 |    710x | 464.938 us | 1.08% | 441.189 us | 0.71% |   1.369T |   1184x | 442.729 us |       finite |
|          Mesa_float64 |  805306368 |    386x |   2.227 ms | 0.72% |   2.203 ms | 0.68% | 365.574G |    386x |   2.200 ms |        0 ULP |
|             SoftFloat |  805306368 |    426x |   1.884 ms | 0.73% |   1.856 ms | 0.33% | 433.832G |    426x |   1.868 ms |        0 ULP |
|    uFP64_Exact_Native |  805306368 |    352x | 903.366 us | 0.80% | 875.877 us | 0.07% | 919.428G |    598x | 873.972 us |        0 ULP |
|           uFP64_Exact |  805306368 |    538x | 898.080 us | 1.89% | 859.311 us | 0.08% | 937.154G |    609x | 857.100 us |        0 ULP |
|        uFP64_DualPipe |  805306368 |    626x | 385.064 us | 2.04% | 360.214 us | 0.67% |   2.236T |   1448x | 359.409 us |       finite |
|             uFP64_61b |  805306368 |    602x | 455.100 us | 1.64% | 430.060 us | 0.58% |   1.873T |   1212x | 430.607 us | rel 2.22e-15 |
|         TF64_DualPipe |  528482304 |    356x | 305.543 us | 1.95% | 281.160 us | 0.18% |   1.880T |   1842x | 285.977 us |       finite |
|         TF64_Anchored |  805306368 |    782x | 551.200 us | 1.42% | 526.545 us | 0.93% |   1.529T |    999x | 532.254 us | rel 1.33e-15 |
|              TF72_72b |  805306368 |    688x |   1.067 ms | 1.21% |   1.042 ms | 1.13% | 772.595G |    688x |   1.059 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid |  805306368 |    368x | 190.573 us | 2.94% | 166.771 us | 2.30% |   4.829T |   3134x | 166.947 us | rel 1.18e-13 |
|              DF64_48b |  805306368 |    556x | 189.260 us | 2.43% | 165.548 us | 1.96% |   4.864T |   3172x | 163.921 us | rel 1.16e-13 |
|           Native_FP64 |  805306368 |    360x |   1.392 ms | 1.06% |   1.368 ms | 0.99% | 588.874G |    385x |   1.361 ms |        0 ULP |

## bench_fma

### [0] NVIDIA GeForce RTX 4090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high_fma |  805306368 |    342x |   3.273 ms | 0.22% |   3.247 ms | 0.14% | 247.980G |    342x |   3.269 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  805306368 |    332x |   3.304 ms | 0.14% |   3.279 ms | 0.05% | 245.598G |    332x |   3.277 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_mad |  805306368 |    364x |   1.705 ms | 0.42% |   1.680 ms | 0.03% | 479.455G |    364x |   1.678 ms | rel 8.68e-16 |
|     CCCL_fp64emu_high_fma |  805306368 |    460x |   4.678 ms | 0.10% |   4.653 ms | 0.02% | 173.073G |    460x |   4.651 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad |  805306368 |    330x |   3.006 ms | 0.03% |   2.982 ms | 0.02% | 270.011G |    330x |   2.981 ms | rel 6.51e-16 |
|     TriPipe_TC_BFP_Native | 2013265920 |    418x | 547.481 us | 0.94% | 522.929 us | 0.40% |   3.850T |    998x | 520.091 us |       finite |
|           Ozaki2_DualPipe | 1654652928 |    306x | 105.829 us | 3.03% |  82.219 us | 0.56% |  20.125T |  18300x |  80.309 us |       finite |
|             Ozaki2_CRT_S8 | 3221225472 |    504x | 173.317 us | 3.48% | 148.298 us | 0.29% |  21.721T |   3472x | 146.095 us |       finite |
|            TC_FP64_MMA_S8 |  805306368 |    514x | 171.314 us | 3.53% | 146.571 us | 0.27% |   5.494T |   3496x | 144.887 us |       finite |
|            BFP64_DualPipe | 1811939328 |    570x | 628.938 us | 0.49% | 604.823 us | 0.20% |   2.996T |    863x | 605.059 us |       finite |
|        BFP64_SplitAcc_58b |  805306368 |    358x | 324.736 us | 0.80% | 300.876 us | 0.13% |   2.677T |   1724x | 298.968 us |       finite |
|      uFP64_Exact_DualPipe |  805306368 |    334x | 852.658 us | 0.98% | 826.306 us | 0.07% | 974.586G |    632x | 840.813 us |       finite |
|                 SoftFloat |  805306368 |    368x |   3.558 ms | 0.67% |   3.533 ms | 0.66% | 227.928G |    368x |   3.526 ms |        0 ULP |
|        uFP64_Exact_Native |  805306368 |    376x |   1.694 ms | 0.39% |   1.669 ms | 0.30% | 482.398G |    376x |   1.670 ms |        0 ULP |
|               uFP64_Exact |  805306368 |    400x |   1.678 ms | 0.29% |   1.654 ms | 0.06% | 487.006G |    400x |   1.651 ms |        0 ULP |
|            uFP64_DualPipe | 1006632960 |    496x | 945.581 us | 0.86% | 920.548 us | 0.07% |   1.094T |    569x | 918.955 us |       finite |
|                 uFP64_61b |  805306368 |    470x |   1.229 ms | 0.50% |   1.204 ms | 0.05% | 668.903G |    470x |   1.202 ms | rel 1.08e-15 |
|          TF72_Kouya26_72b |  805306368 |    594x |   1.572 ms | 1.66% |   1.547 ms | 1.69% | 520.645G |    594x |   1.565 ms | rel 8.68e-16 |
|          CCCL_fp32mp2_low |  805306368 |    580x | 317.538 us | 3.55% | 291.142 us | 2.48% |   2.766T |   1815x | 292.809 us | rel 4.06e-13 |
|          CCCL_fp32mp2_mid |  805306368 |    558x | 344.353 us | 2.25% | 319.485 us | 1.38% |   2.521T |   1636x | 325.904 us | rel 6.01e-14 |
|             DF64_Lazy_48b |  805306368 |    572x | 245.323 us | 4.83% | 216.705 us | 1.32% |   3.716T |   2401x | 220.253 us | rel 1.15e-04 |
|              DF64_Opt_48b |  805306368 |    596x | 363.103 us | 1.69% | 339.478 us | 1.50% |   2.372T |   1548x | 347.543 us | rel 8.89e-14 |
|          DF64_Kouya26_48b |  805306368 |    564x | 395.785 us | 2.66% | 370.385 us | 1.81% |   2.174T |   1447x | 378.078 us | rel 6.59e-14 |
|               Native_FP64 |  805306368 |    364x |   1.394 ms | 1.29% |   1.371 ms | 1.27% | 587.570G |    385x |   1.361 ms |        0 ULP |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 4090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div | CCCL_fp64emu_unp_mid | 201326592 |    654x |   1.038 ms | 0.56% |   1.013 ms | 0.31% | 198.661G |    654x |   1.035 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 201326592 |    372x | 955.648 us | 1.19% | 930.465 us | 0.87% | 216.372G |    565x | 935.048 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 201326592 |    508x |   1.887 ms | 0.75% |   1.857 ms | 0.06% | 108.444G |    508x |   1.873 ms | rel 1.76e-16 |
|   div |    CCCL_fp64emu_high | 201326592 |    442x |   1.133 ms | 0.48% |   1.109 ms | 0.26% | 181.509G |    472x |   1.121 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 201326592 |    480x |   1.096 ms | 0.74% |   1.071 ms | 0.41% | 188.008G |    489x |   1.068 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 201326592 |    604x |   2.212 ms | 0.60% |   2.186 ms | 0.49% |  92.082G |    604x |   2.185 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 119537664 |    318x | 324.858 us | 2.53% | 299.575 us | 0.17% | 399.024G |   1735x | 306.338 us |       finite |
|  sqrt |         Mesa_float64 | 201326592 |    806x |   1.616 ms | 0.40% |   1.592 ms | 0.29% | 126.480G |    806x |   1.604 ms |        0 ULP |
|   div |            SoftFloat | 201326592 |    318x |   1.096 ms | 0.58% |   1.071 ms | 0.20% | 187.987G |    487x |   1.069 ms |        0 ULP |
|  sqrt |            SoftFloat | 201326592 |    304x | 853.296 us | 0.72% | 828.801 us | 0.08% | 242.913G |    630x | 832.523 us |        0 ULP |
|   div |   uFP64_Exact_Native | 201326592 |    656x | 595.948 us | 1.41% | 571.129 us | 0.93% | 352.506G |    919x | 581.400 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 201326592 |    710x | 419.028 us | 1.47% | 394.841 us | 1.13% | 509.892G |   1328x | 398.558 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 201326592 |    566x | 329.026 us | 1.84% | 305.259 us | 1.45% | 659.528G |   1718x | 301.996 us |        0 ULP |
|   div |          uFP64_Exact | 201326592 |    334x | 593.020 us | 1.09% | 568.231 us | 0.09% | 354.304G |    919x | 579.227 us |        0 ULP |
|  sqrt |          uFP64_Exact | 201326592 |    400x | 417.928 us | 1.19% | 394.441 us | 0.76% | 510.410G |   1324x | 400.771 us |        0 ULP |
| rsqrt |          uFP64_Exact | 201326592 |    718x | 328.938 us | 2.43% | 303.851 us | 1.00% | 662.584G |   1724x | 301.221 us |        0 ULP |
|   div |       uFP64_DualPipe | 113246208 |    318x | 257.629 us | 2.55% | 233.057 us | 0.22% | 485.916G |   2215x | 235.077 us |       finite |
|   div |      uFP64_Cubic_60b | 201326592 |    522x | 474.957 us | 1.81% | 450.742 us | 1.28% | 446.656G |   1165x | 449.626 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 201326592 |    692x | 308.947 us | 1.65% | 285.191 us | 0.78% | 705.935G |   1835x | 285.872 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 201326592 |    604x | 312.393 us | 2.36% | 287.167 us | 1.06% | 701.079G |   1822x | 287.502 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 201326592 |    408x | 116.238 us | 1.06% |  93.062 us | 0.49% |   2.163T |   5413x |  93.230 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 201326592 |    550x | 250.910 us | 3.51% | 224.224 us | 2.29% | 897.882G |   2325x | 219.858 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 201326592 |    430x | 239.653 us | 4.74% | 212.836 us | 0.21% | 945.925G |   2424x | 212.197 us | rel 3.70e-15 |
|   div |         DF64_Opt_48b | 201326592 |    450x | 118.621 us | 4.51% |  94.834 us | 0.51% |   2.123T |   5353x |  95.137 us | rel 1.19e-13 |
|   div |          Native_FP64 | 201326592 |    360x |   2.580 ms | 1.34% |   2.556 ms | 1.33% |  78.780G |    360x |   2.542 ms |        0 ULP |
|  sqrt |          Native_FP64 | 201326592 |    318x |   2.576 ms | 0.16% |   2.552 ms | 0.02% |  78.878G |    318x |   2.550 ms |        0 ULP |
| rsqrt |          Native_FP64 | 201326592 |    426x |   1.666 ms | 0.07% |   1.643 ms | 0.03% | 122.537G |    426x |   1.641 ms |        0 ULP |

## bench_math

### [0] NVIDIA GeForce RTX 4090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|-----------------|
|   log | Narrow |         uFP64_Fast | 100663296 |   1058x |   1.431 ms | 0.81% |   1.407 ms | 0.70% |  71.543G |   1058x |   1.420 ms | rel 5.82e-16 |               - |
|  log2 | Narrow |         uFP64_Fast | 100663296 |    416x |   1.435 ms | 0.36% |   1.411 ms | 0.05% |  71.366G |    416x |   1.412 ms | rel 4.39e-16 |               - |
| log10 | Narrow |         uFP64_Fast | 100663296 |    314x |   1.498 ms | 0.44% |   1.473 ms | 0.07% |  68.350G |    356x |   1.473 ms | rel 5.03e-16 |               - |
| log1p | Narrow |         uFP64_Fast | 100663296 |    452x |   1.491 ms | 0.43% |   1.466 ms | 0.22% |  68.655G |    452x |   1.479 ms | rel 4.24e-16 |               - |
|   exp | Narrow |         uFP64_Fast | 100663296 |    310x |   1.349 ms | 0.48% |   1.324 ms | 0.24% |  76.028G |    396x |   1.322 ms | rel 4.06e-16 |               - |
|  exp2 | Narrow |         uFP64_Fast | 100663296 |    386x |   1.363 ms | 0.33% |   1.339 ms | 0.05% |  75.176G |    391x |   1.337 ms | rel 4.76e-16 |               - |
| expm1 | Narrow |         uFP64_Fast | 100663296 |    380x |   1.386 ms | 0.25% |   1.362 ms | 0.04% |  73.909G |    385x |   1.363 ms | rel 3.54e-16 |               - |
|   sin | Narrow |         uFP64_Fast | 100663296 |    312x |   1.162 ms | 0.78% |   1.136 ms | 0.17% |  88.644G |    462x |   1.135 ms | rel 4.55e-16 |               - |
|   cos | Narrow |         uFP64_Fast | 100663296 |    548x |   1.153 ms | 0.44% |   1.129 ms | 0.13% |  89.139G |    548x |   1.128 ms | rel 3.85e-16 |               - |
|   tan | Narrow |         uFP64_Fast | 100663296 |    422x |   1.829 ms | 0.36% |   1.805 ms | 0.23% |  55.768G |    422x |   1.818 ms | rel 6.03e-16 |               - |
|  atan | Narrow |         uFP64_Fast | 100663296 |    526x |   2.742 ms | 0.50% |   2.718 ms | 0.46% |  37.037G |    526x |   2.707 ms | rel 4.92e-16 |               - |
| atan2 | Narrow |         uFP64_Fast | 100663296 |    448x |   2.336 ms | 0.52% |   2.311 ms | 0.39% |  43.562G |    448x |   2.314 ms | rel 4.69e-16 |               - |
|   pow | Narrow |         uFP64_Fast | 100663296 |    434x |   4.044 ms | 0.27% |   4.019 ms | 0.02% |  25.047G |    434x |   4.021 ms | rel 3.01e-16 |               - |
|  cbrt | Narrow |         uFP64_Fast | 100663296 |    342x |   1.015 ms | 0.15% | 991.467 us | 0.07% | 101.530G |    528x | 992.079 us | rel 4.31e-16 |               - |
| hypot | Narrow |         uFP64_Fast | 100663296 |    402x | 891.685 us | 1.47% | 864.956 us | 0.80% | 116.380G |    607x | 872.104 us | rel 5.15e-16 |               - |
|  sinh | Narrow |         uFP64_Fast | 100663296 |    368x | 890.503 us | 1.23% | 864.309 us | 0.79% | 116.467G |    608x | 875.769 us | rel 4.40e-16 |               - |
|  cosh | Narrow |         uFP64_Fast | 100663296 |    376x | 875.575 us | 1.25% | 850.092 us | 0.96% | 118.415G |    617x | 862.171 us | rel 3.94e-16 |               - |
|  tanh | Narrow |         uFP64_Fast | 100663296 |    410x |   1.547 ms | 0.83% |   1.522 ms | 0.78% |  66.118G |    410x |   1.524 ms | rel 3.70e-16 |               - |
|  erfc | Narrow |         uFP64_Fast | 100663296 |    486x |   1.695 ms | 0.14% |   1.671 ms | 0.05% |  60.249G |    486x |   1.669 ms | rel 3.55e-16 |               - |
|   log |   Wide |         uFP64_Fast | 100663296 |    346x |   1.620 ms | 0.78% |   1.596 ms | 0.74% |  63.074G |    346x |   1.605 ms | rel 2.13e-14 |               - |
|  log2 |   Wide |         uFP64_Fast | 100663296 |    470x |   1.619 ms | 1.01% |   1.594 ms | 0.94% |  63.133G |    470x |   1.582 ms | rel 2.36e-14 |               - |
| log10 |   Wide |         uFP64_Fast | 100663296 |    452x |   1.667 ms | 0.77% |   1.643 ms | 0.73% |  61.285G |    452x |   1.638 ms | rel 2.22e-14 |               - |
| log1p |   Wide |         uFP64_Fast | 100663296 |    312x |   2.698 ms | 0.18% |   2.674 ms | 0.02% |  37.651G |    312x |   2.670 ms | rel 4.58e-15 |               - |
|   exp |   Wide |         uFP64_Fast | 100663296 |    488x |   1.465 ms | 0.61% |   1.440 ms | 0.05% |  69.927G |    488x |   1.435 ms | rel 1.69e-13 |               - |
|  exp2 |   Wide |         uFP64_Fast | 100663296 |    536x |   1.471 ms | 0.36% |   1.447 ms | 0.04% |  69.545G |    536x |   1.443 ms | rel 1.16e-13 |               - |
| expm1 |   Wide |         uFP64_Fast | 100663296 |    500x |   2.589 ms | 0.52% |   2.564 ms | 0.42% |  39.253G |    500x |   2.551 ms | rel 1.69e-13 |               - |
|   sin |   Wide |         uFP64_Fast | 100663296 |    464x |   3.357 ms | 1.61% |   3.331 ms | 0.04% |  30.223G |    464x |   3.328 ms | rel 1.15e-08 |               - |
|   cos |   Wide |         uFP64_Fast | 100663296 |    436x |   3.313 ms | 0.13% |   3.288 ms | 0.03% |  30.612G |    436x |   3.285 ms | rel 2.22e-09 |               - |
|   tan |   Wide |         uFP64_Fast | 100663296 |    442x |   3.754 ms | 0.25% |   3.729 ms | 0.10% |  26.998G |    442x |   3.726 ms | rel 6.86e-07 |               - |
|  atan |   Wide |         uFP64_Fast | 100663296 |    402x |   2.928 ms | 0.25% |   2.904 ms | 0.25% |  34.661G |    402x |   2.903 ms | rel 1.08e-15 |               - |
| atan2 |   Wide |         uFP64_Fast | 100663296 |    320x |   3.353 ms | 0.29% |   3.327 ms | 0.04% |  30.259G |    320x |   3.324 ms | rel 1.44e-15 |               - |
|   pow |   Wide |         uFP64_Fast | 100663296 |    408x |   4.499 ms | 0.31% |   4.474 ms | 0.28% |  22.499G |    408x |   4.473 ms | rel 5.84e-16 |               - |
|  cbrt |   Wide |         uFP64_Fast | 100663296 |    418x |   1.084 ms | 0.54% |   1.059 ms | 0.22% |  95.032G |    493x |   1.059 ms | rel 2.90e-15 |               - |
| hypot |   Wide |         uFP64_Fast | 100663296 |    516x | 872.844 us | 0.99% | 847.496 us | 0.33% | 118.777G |    616x | 852.236 us | rel 4.49e-16 |               - |
|  sinh |   Wide |         uFP64_Fast | 100663296 |    468x |   2.549 ms | 0.67% |   2.524 ms | 0.63% |  39.878G |    468x |   2.513 ms | rel 1.73e-12 |               - |
|  cosh |   Wide |         uFP64_Fast | 100663296 |    358x |   2.459 ms | 0.72% |   2.435 ms | 0.70% |  41.340G |    358x |   2.416 ms | rel 1.08e-13 |               - |
|  tanh |   Wide |         uFP64_Fast | 100663296 |    346x |   1.705 ms | 0.31% |   1.681 ms | 0.22% |  59.887G |    346x |   1.686 ms | rel 1.29e-15 |               - |
|  erfc |   Wide |         uFP64_Fast | 100663296 |    388x |   9.073 ms | 0.23% |   9.045 ms | 0.22% |  11.129G |    388x |   9.041 ms | rel 3.59e-16 |               - |
|   log | Narrow | uFP64_Exact_Native | 100663296 |    626x |   2.720 ms | 0.56% |   2.695 ms | 0.52% |  37.350G |    626x |   2.706 ms | rel 1.54e-16 |   0.0008% (794) |
|  log2 | Narrow | uFP64_Exact_Native | 100663296 |    494x |   3.632 ms | 0.20% |   3.607 ms | 0.16% |  27.905G |    494x |   3.603 ms | rel 4.11e-16 |   0.0008% (770) |
| log10 | Narrow | uFP64_Exact_Native | 100663296 |    520x |   3.757 ms | 0.11% |   3.733 ms | 0.09% |  26.965G |    520x |   3.729 ms | rel 3.50e-16 |   0.0007% (716) |
| log1p | Narrow | uFP64_Exact_Native | 100663296 |    640x |   4.111 ms | 0.44% |   4.085 ms | 0.41% |  24.640G |    640x |   4.088 ms | rel 2.87e-16 | 0.0121% (12173) |
|   exp | Narrow | uFP64_Exact_Native | 100663296 |    470x |   1.858 ms | 0.40% |   1.834 ms | 0.29% |  54.886G |    470x |   1.831 ms | rel 2.70e-16 |   0.0008% (786) |
|  exp2 | Narrow | uFP64_Exact_Native | 100663296 |    428x |   1.972 ms | 0.43% |   1.947 ms | 0.31% |  51.701G |    428x |   1.946 ms | rel 3.17e-16 |   0.0008% (782) |
| expm1 | Narrow | uFP64_Exact_Native | 100663296 |    682x |   3.574 ms | 0.38% |   3.548 ms | 0.33% |  28.368G |    682x |   3.542 ms | rel 3.48e-16 | 0.0121% (12183) |
|   sin | Narrow | uFP64_Exact_Native | 100663296 |    750x |   4.489 ms | 0.49% |   4.464 ms | 0.48% |  22.549G |    750x |   4.455 ms | rel 2.38e-16 | 0.0485% (48844) |
|   cos | Narrow | uFP64_Exact_Native | 100663296 |    798x |   3.938 ms | 0.50% |   3.912 ms | 0.52% |  25.733G |    798x |   3.901 ms | rel 2.58e-16 | 0.0491% (49422) |
|   tan | Narrow | uFP64_Exact_Native | 100663296 |    876x |  10.288 ms | 0.41% |  10.263 ms | 0.41% |   9.808G |    876x |  10.251 ms | rel 2.04e-16 | 0.0973% (97933) |
|  atan | Narrow | uFP64_Exact_Native | 100663296 |    910x |   7.444 ms | 0.39% |   7.419 ms | 0.39% |  13.569G |    910x |   7.411 ms | rel 2.47e-16 | 0.0122% (12301) |
| atan2 | Narrow | uFP64_Exact_Native | 100663296 |    776x |   9.208 ms | 0.30% |   9.183 ms | 0.29% |  10.962G |    776x |   9.175 ms | rel 3.14e-16 | 0.0121% (12204) |
|   pow | Narrow | uFP64_Exact_Native | 100663296 |    572x |   9.944 ms | 0.16% |   9.917 ms | 0.18% |  10.151G |    572x |   9.902 ms | rel 2.99e-16 |  0.0062% (6198) |
|  cbrt | Narrow | uFP64_Exact_Native | 100663296 |    612x |   3.106 ms | 0.47% |   3.082 ms | 0.43% |  32.666G |    612x |   3.088 ms |        0 ULP |   0.0008% (785) |
| hypot | Narrow | uFP64_Exact_Native | 100663296 |    584x |   3.447 ms | 0.23% |   3.423 ms | 0.17% |  29.409G |    584x |   3.430 ms | rel 2.59e-16 |   0.0008% (823) |
|  sinh | Narrow | uFP64_Exact_Native | 100663296 |    682x |   6.856 ms | 0.33% |   6.831 ms | 0.31% |  14.737G |    682x |   6.814 ms | rel 4.19e-16 | 0.0487% (49001) |
|  cosh | Narrow | uFP64_Exact_Native | 100663296 |    596x |   4.911 ms | 0.38% |   4.884 ms | 0.33% |  20.611G |    596x |   4.883 ms | rel 3.91e-16 |  0.0015% (1505) |
|  tanh | Narrow | uFP64_Exact_Native | 100663296 |    504x |   6.753 ms | 0.40% |   6.729 ms | 0.39% |  14.960G |    504x |   6.715 ms | rel 2.49e-16 | 0.0243% (24478) |
|  erfc | Narrow | uFP64_Exact_Native | 100663296 |    716x |   7.549 ms | 0.35% |   7.523 ms | 0.35% |  13.380G |    716x |   7.523 ms | rel 2.34e-16 |  0.0030% (3019) |
|   log |   Wide | uFP64_Exact_Native | 100663296 |    414x |   4.487 ms | 0.22% |   4.462 ms | 0.20% |  22.560G |    414x |   4.457 ms |        0 ULP |   0.0008% (804) |
|  log2 |   Wide | uFP64_Exact_Native | 100663296 |    446x |   4.507 ms | 0.10% |   4.483 ms | 0.08% |  22.456G |    446x |   4.479 ms | rel 2.50e-14 |   0.0006% (648) |
| log10 |   Wide | uFP64_Exact_Native | 100663296 |    464x |   4.751 ms | 0.17% |   4.727 ms | 0.09% |  21.297G |    464x |   4.721 ms | rel 2.68e-14 |  0.0010% (1020) |
| log1p |   Wide | uFP64_Exact_Native | 100663296 |    428x |   8.906 ms | 0.17% |   8.880 ms | 0.15% |  11.336G |    428x |   8.869 ms |        0 ULP | 0.0119% (12000) |
|   exp |   Wide | uFP64_Exact_Native | 100663296 |    470x |   1.891 ms | 0.48% |   1.866 ms | 0.33% |  53.951G |    470x |   1.863 ms | rel 1.98e-16 |   0.0007% (720) |
|  exp2 |   Wide | uFP64_Exact_Native | 100663296 |    438x |   2.035 ms | 0.51% |   2.011 ms | 0.45% |  50.064G |    438x |   2.024 ms | rel 2.03e-16 |   0.0007% (720) |
| expm1 |   Wide | uFP64_Exact_Native | 100663296 |    386x |   5.011 ms | 0.33% |   4.986 ms | 0.31% |  20.190G |    386x |   4.981 ms | rel 1.98e-16 |  0.0060% (6084) |
|   sin |   Wide | uFP64_Exact_Native | 100663296 |    500x |   7.386 ms | 0.32% |   7.361 ms | 0.32% |  13.675G |    500x |   7.352 ms | rel 1.32e-15 | 0.0484% (48696) |
|   cos |   Wide | uFP64_Exact_Native | 100663296 |    830x |   7.260 ms | 0.33% |   7.235 ms | 0.31% |  13.913G |    830x |   7.226 ms | rel 2.84e-16 | 0.0498% (50100) |
|   tan |   Wide | uFP64_Exact_Native | 100663296 |    874x |  16.633 ms | 0.23% |  16.608 ms | 0.23% |   6.061G |    874x |  16.596 ms | rel 2.93e-16 | 0.0984% (99072) |
|  atan |   Wide | uFP64_Exact_Native | 100663296 |    704x |   9.046 ms | 0.29% |   9.021 ms | 0.28% |  11.159G |    704x |   9.015 ms | rel 8.48e-16 | 0.0123% (12336) |
| atan2 |   Wide | uFP64_Exact_Native | 100663296 |    828x |  10.867 ms | 0.30% |  10.842 ms | 0.30% |   9.285G |    828x |  10.833 ms | rel 6.53e-16 | 0.0120% (12036) |
|   pow |   Wide | uFP64_Exact_Native | 100663296 |    528x |  11.336 ms | 0.17% |  11.311 ms | 0.16% |   8.900G |    528x |  11.296 ms | rel 3.90e-16 |  0.0063% (6348) |
|  cbrt |   Wide | uFP64_Exact_Native | 100663296 |    502x |   3.135 ms | 0.35% |   3.110 ms | 0.21% |  32.372G |    502x |   3.109 ms |        0 ULP |   0.0008% (792) |
| hypot |   Wide | uFP64_Exact_Native | 100663296 |    346x |   3.505 ms | 0.18% |   3.480 ms | 0.09% |  28.924G |    346x |   3.477 ms | rel 2.24e-16 |   0.0007% (732) |
|  sinh |   Wide | uFP64_Exact_Native | 100663296 |    784x |  10.823 ms | 0.14% |  10.797 ms | 0.12% |   9.323G |    784x |  10.782 ms | rel 4.23e-16 | 0.0244% (24540) |
|  cosh |   Wide | uFP64_Exact_Native | 100663296 |    596x |   6.342 ms | 0.21% |   6.316 ms | 0.13% |  15.937G |    596x |   6.312 ms | rel 2.10e-16 |  0.0012% (1236) |
|  tanh |   Wide | uFP64_Exact_Native | 100663296 |    678x |   6.909 ms | 0.32% |   6.884 ms | 0.30% |  14.623G |    678x |   6.875 ms | rel 6.44e-16 | 0.0239% (24024) |
|  erfc |   Wide | uFP64_Exact_Native | 100663296 |    354x |  42.412 ms | 0.26% |  42.387 ms | 0.26% |   2.375G |    354x |  42.345 ms | rel 3.59e-16 |  0.0032% (3204) |
|   log | Narrow |        uFP64_Exact | 100663296 |    714x |   2.685 ms | 0.88% |   2.660 ms | 0.86% |  37.839G |    714x |   2.680 ms | rel 1.54e-16 |   0.0008% (794) |
|  log2 | Narrow |        uFP64_Exact | 100663296 |    336x |   3.575 ms | 0.31% |   3.551 ms | 0.29% |  28.350G |    336x |   3.545 ms | rel 4.11e-16 |   0.0008% (770) |
| log10 | Narrow |        uFP64_Exact | 100663296 |    580x |   3.788 ms | 0.16% |   3.764 ms | 0.10% |  26.746G |    580x |   3.759 ms | rel 3.50e-16 |   0.0007% (716) |
| log1p | Narrow |        uFP64_Exact | 100663296 |    506x |   5.911 ms | 0.25% |   5.883 ms | 0.17% |  17.110G |    506x |   5.873 ms | rel 2.87e-16 | 0.0121% (12173) |
|   exp | Narrow |        uFP64_Exact | 100663296 |    552x |   1.850 ms | 0.45% |   1.825 ms | 0.30% |  55.154G |    552x |   1.824 ms | rel 2.70e-16 |   0.0008% (786) |
|  exp2 | Narrow |        uFP64_Exact | 100663296 |    356x |   1.966 ms | 0.42% |   1.941 ms | 0.31% |  51.853G |    356x |   1.940 ms | rel 3.17e-16 |   0.0008% (782) |
| expm1 | Narrow |        uFP64_Exact | 100663296 |    484x |   3.578 ms | 0.65% |   3.552 ms | 0.32% |  28.344G |    484x |   3.546 ms | rel 3.48e-16 | 0.0121% (12183) |
|   sin | Narrow |        uFP64_Exact | 100663296 |    590x |   4.481 ms | 0.50% |   4.456 ms | 0.49% |  22.589G |    590x |   4.446 ms | rel 2.38e-16 | 0.0485% (48844) |
|   cos | Narrow |        uFP64_Exact | 100663296 |    806x |   4.157 ms | 0.52% |   4.132 ms | 0.50% |  24.361G |    806x |   4.123 ms | rel 2.58e-16 | 0.0491% (49422) |
|   tan | Narrow |        uFP64_Exact | 100663296 |    668x |  10.302 ms | 0.41% |  10.277 ms | 0.40% |   9.795G |    668x |  10.264 ms | rel 2.04e-16 | 0.0973% (97933) |
|  atan | Narrow |        uFP64_Exact | 100663296 |    492x |   7.417 ms | 0.40% |   7.393 ms | 0.39% |  13.617G |    492x |   7.387 ms | rel 2.47e-16 | 0.0122% (12301) |
| atan2 | Narrow |        uFP64_Exact | 100663296 |    706x |   9.239 ms | 0.30% |   9.214 ms | 0.30% |  10.925G |    706x |   9.205 ms | rel 3.14e-16 | 0.0121% (12204) |
|   pow | Narrow |        uFP64_Exact | 100663296 |    626x |   9.954 ms | 0.20% |   9.929 ms | 0.20% |  10.138G |    626x |   9.907 ms | rel 2.99e-16 |  0.0062% (6198) |
|  cbrt | Narrow |        uFP64_Exact | 100663296 |    542x |   3.095 ms | 0.36% |   3.071 ms | 0.34% |  32.776G |    542x |   3.073 ms |        0 ULP |   0.0008% (785) |
| hypot | Narrow |        uFP64_Exact | 100663296 |    774x |   3.444 ms | 0.36% |   3.420 ms | 0.34% |  29.436G |    774x |   3.429 ms | rel 2.59e-16 |   0.0008% (823) |
|  sinh | Narrow |        uFP64_Exact | 100663296 |    702x |   6.903 ms | 0.38% |   6.878 ms | 0.36% |  14.635G |    702x |   6.853 ms | rel 4.19e-16 | 0.0487% (49001) |
|  cosh | Narrow |        uFP64_Exact | 100663296 |    426x |   4.923 ms | 0.34% |   4.894 ms | 0.22% |  20.567G |    426x |   4.890 ms | rel 3.91e-16 |  0.0015% (1505) |
|  tanh | Narrow |        uFP64_Exact | 100663296 |    890x |   6.777 ms | 0.38% |   6.752 ms | 0.37% |  14.909G |    890x |   6.742 ms | rel 2.49e-16 | 0.0243% (24478) |
|  erfc | Narrow |        uFP64_Exact | 100663296 |    724x |  10.457 ms | 0.13% |  10.432 ms | 0.12% |   9.649G |    724x |  10.424 ms | rel 2.34e-16 |  0.0030% (3019) |
|   log |   Wide |        uFP64_Exact | 100663296 |    522x |   4.473 ms | 0.13% |   4.448 ms | 0.07% |  22.629G |    522x |   4.445 ms |        0 ULP |   0.0008% (804) |
|  log2 |   Wide |        uFP64_Exact | 100663296 |    566x |   4.575 ms | 0.15% |   4.550 ms | 0.07% |  22.124G |    566x |   4.546 ms | rel 2.50e-14 |   0.0006% (648) |
| log10 |   Wide |        uFP64_Exact | 100663296 |    448x |   4.780 ms | 0.11% |   4.756 ms | 0.09% |  21.168G |    448x |   4.751 ms | rel 2.68e-14 |  0.0010% (1020) |
| log1p |   Wide |        uFP64_Exact | 100663296 |    554x |   8.864 ms | 0.16% |   8.839 ms | 0.15% |  11.389G |    554x |   8.829 ms |        0 ULP | 0.0119% (12000) |
|   exp |   Wide |        uFP64_Exact | 100663296 |    430x |   1.887 ms | 0.42% |   1.862 ms | 0.30% |  54.050G |    430x |   1.861 ms | rel 1.98e-16 |   0.0007% (720) |
|  exp2 |   Wide |        uFP64_Exact | 100663296 |    654x |   2.031 ms | 0.51% |   2.006 ms | 0.45% |  50.169G |    654x |   2.004 ms | rel 2.03e-16 |   0.0007% (720) |
| expm1 |   Wide |        uFP64_Exact | 100663296 |    688x |   5.011 ms | 0.31% |   4.987 ms | 0.29% |  20.184G |    688x |   4.981 ms | rel 1.98e-16 |  0.0060% (6084) |
|   sin |   Wide |        uFP64_Exact | 100663296 |    574x |   7.360 ms | 0.35% |   7.335 ms | 0.34% |  13.724G |    574x |   7.329 ms | rel 1.32e-15 | 0.0484% (48696) |
|   cos |   Wide |        uFP64_Exact | 100663296 |    752x |   7.269 ms | 0.33% |   7.244 ms | 0.32% |  13.895G |    752x |   7.237 ms | rel 2.84e-16 | 0.0498% (50100) |
|   tan |   Wide |        uFP64_Exact | 100663296 |    716x |  16.616 ms | 0.24% |  16.591 ms | 0.24% |   6.067G |    716x |  16.581 ms | rel 2.93e-16 | 0.0984% (99072) |
|  atan |   Wide |        uFP64_Exact | 100663296 |    648x |   9.071 ms | 0.29% |   9.045 ms | 0.28% |  11.129G |    648x |   9.040 ms | rel 8.48e-16 | 0.0123% (12336) |
| atan2 |   Wide |        uFP64_Exact | 100663296 |    566x |  14.900 ms | 0.17% |  14.874 ms | 0.16% |   6.768G |    566x |  14.855 ms | rel 6.53e-16 | 0.0120% (12036) |
|   pow |   Wide |        uFP64_Exact | 100663296 |    540x |  11.369 ms | 0.16% |  11.344 ms | 0.16% |   8.874G |    540x |  11.331 ms | rel 3.90e-16 |  0.0063% (6348) |
|  cbrt |   Wide |        uFP64_Exact | 100663296 |    454x |   3.139 ms | 0.30% |   3.114 ms | 0.21% |  32.326G |    454x |   3.113 ms |        0 ULP |   0.0008% (792) |
| hypot |   Wide |        uFP64_Exact | 100663296 |    340x |   3.506 ms | 0.29% |   3.481 ms | 0.08% |  28.920G |    340x |   3.478 ms | rel 2.24e-16 |   0.0007% (732) |
|  sinh |   Wide |        uFP64_Exact | 100663296 |    636x |  10.835 ms | 0.13% |  10.811 ms | 0.12% |   9.312G |    636x |  10.794 ms | rel 4.23e-16 | 0.0244% (24540) |
|  cosh |   Wide |        uFP64_Exact | 100663296 |    538x |   6.346 ms | 0.18% |   6.322 ms | 0.16% |  15.923G |    538x |   6.318 ms | rel 2.10e-16 |  0.0012% (1236) |
|  tanh |   Wide |        uFP64_Exact | 100663296 |    580x |   6.923 ms | 0.32% |   6.897 ms | 0.31% |  14.595G |    580x |   6.889 ms | rel 6.44e-16 | 0.0239% (24024) |
|  erfc |   Wide |        uFP64_Exact | 100663296 |    353x |  42.505 ms | 0.29% |  42.479 ms | 0.29% |   2.370G |    353x |  42.444 ms | rel 3.59e-16 |  0.0032% (3204) |
|   log | Narrow |        Native_FP64 | 100663296 |    310x |   5.135 ms | 0.10% |   5.111 ms | 0.06% |  19.695G |    310x |   5.109 ms |        0 ULP |               - |
|  log2 | Narrow |        Native_FP64 | 100663296 |    364x |   5.474 ms | 0.08% |   5.450 ms | 0.01% |  18.469G |    364x |   5.449 ms |        0 ULP |               - |
| log10 | Narrow |        Native_FP64 | 100663296 |    350x |   5.474 ms | 0.06% |   5.450 ms | 0.01% |  18.469G |    350x |   5.449 ms |        0 ULP |               - |
| log1p | Narrow |        Native_FP64 | 100663296 |    306x |   8.856 ms | 0.08% |   8.830 ms | 0.01% |  11.400G |    306x |   8.829 ms |        0 ULP |               - |
|   exp | Narrow |        Native_FP64 | 100663296 |    384x |   2.729 ms | 0.23% |   2.704 ms | 0.01% |  37.222G |    384x |   2.703 ms |        0 ULP |               - |
|  exp2 | Narrow |        Native_FP64 | 100663296 |    664x |   2.901 ms | 0.38% |   2.871 ms | 0.01% |  35.059G |    664x |   2.870 ms |        0 ULP |               - |
| expm1 | Narrow |        Native_FP64 | 100663296 |    322x |   3.357 ms | 0.29% |   3.331 ms | 0.01% |  30.224G |    322x |   3.329 ms |        0 ULP |               - |
|   sin | Narrow |        Native_FP64 | 100663296 |    498x |   3.122 ms | 0.19% |   3.097 ms | 0.02% |  32.501G |    498x |   3.096 ms |        0 ULP |               - |
|   cos | Narrow |        Native_FP64 | 100663296 |    522x |   3.117 ms | 0.20% |   3.091 ms | 0.02% |  32.572G |    522x |   3.089 ms |        0 ULP |               - |
|   tan | Narrow |        Native_FP64 | 100663296 |    332x |   4.373 ms | 0.10% |   4.349 ms | 0.01% |  23.145G |    332x |   4.348 ms |        0 ULP |               - |
|  atan | Narrow |        Native_FP64 | 100663296 |    472x |   4.221 ms | 0.17% |   4.196 ms | 0.01% |  23.990G |    472x |   4.194 ms |        0 ULP |               - |
| atan2 | Narrow |        Native_FP64 | 100663296 |    424x |   6.324 ms | 0.08% |   6.299 ms | 0.01% |  15.980G |    424x |   6.298 ms |        0 ULP |               - |
|   pow | Narrow |        Native_FP64 | 100663296 |    346x |  14.227 ms | 0.03% |  14.203 ms | 0.00% |   7.087G |    346x |  14.201 ms |        0 ULP |               - |
|  cbrt | Narrow |        Native_FP64 | 100663296 |    454x |   2.612 ms | 0.18% |   2.588 ms | 0.01% |  38.899G |    454x |   2.586 ms |        0 ULP |               - |
| hypot | Narrow |        Native_FP64 | 100663296 |    304x |   2.524 ms | 0.27% |   2.499 ms | 0.02% |  40.286G |    304x |   2.497 ms |        0 ULP |               - |
|  sinh | Narrow |        Native_FP64 | 100663296 |    416x |   1.691 ms | 0.45% |   1.666 ms | 0.02% |  60.416G |    416x |   1.665 ms |        0 ULP |               - |
|  cosh | Narrow |        Native_FP64 | 100663296 |    408x |   3.682 ms | 0.24% |   3.657 ms | 0.01% |  27.530G |    408x |   3.655 ms |        0 ULP |               - |
|  tanh | Narrow |        Native_FP64 | 100663296 |    436x |   6.310 ms | 0.09% |   6.285 ms | 0.01% |  16.016G |    436x |   6.284 ms |        0 ULP |               - |
|  erfc | Narrow |        Native_FP64 | 100663296 |    382x |  10.411 ms | 0.03% |  10.387 ms | 0.00% |   9.691G |    382x |  10.386 ms |        0 ULP |               - |
|   log |   Wide |        Native_FP64 | 100663296 |    386x |   5.319 ms | 0.12% |   5.294 ms | 0.01% |  19.014G |    386x |   5.281 ms |        0 ULP |               - |
|  log2 |   Wide |        Native_FP64 | 100663296 |    444x |   5.642 ms | 0.06% |   5.618 ms | 0.01% |  17.919G |    444x |   5.616 ms |        0 ULP |               - |
| log10 |   Wide |        Native_FP64 | 100663296 |    322x |   5.643 ms | 0.09% |   5.618 ms | 0.01% |  17.918G |    322x |   5.616 ms |        0 ULP |               - |
| log1p |   Wide |        Native_FP64 | 100663296 |    364x |   9.026 ms | 0.02% |   9.002 ms | 0.01% |  11.182G |    364x |   9.002 ms |        0 ULP |               - |
|   exp |   Wide |        Native_FP64 | 100663296 |    592x |   2.903 ms | 0.50% |   2.871 ms | 0.01% |  35.056G |    592x |   2.870 ms |        0 ULP |               - |
|  exp2 |   Wide |        Native_FP64 | 100663296 |    322x |   3.061 ms | 0.09% |   3.038 ms | 0.02% |  33.137G |    322x |   3.036 ms |        0 ULP |               - |
| expm1 |   Wide |        Native_FP64 | 100663296 |    338x |   3.867 ms | 0.15% |   3.842 ms | 0.01% |  26.201G |    338x |   3.840 ms |        0 ULP |               - |
|   sin |   Wide |        Native_FP64 | 100663296 |    506x |   3.324 ms | 0.09% |   3.300 ms | 0.03% |  30.502G |    506x |   3.298 ms |        0 ULP |               - |
|   cos |   Wide |        Native_FP64 | 100663296 |    344x |   3.328 ms | 0.24% |   3.301 ms | 0.03% |  30.491G |    344x |   3.300 ms |        0 ULP |               - |
|   tan |   Wide |        Native_FP64 | 100663296 |    484x |   5.788 ms | 0.11% |   5.764 ms | 0.02% |  17.465G |    484x |   5.762 ms |        0 ULP |               - |
|  atan |   Wide |        Native_FP64 | 100663296 |    348x |   5.017 ms | 0.13% |   4.992 ms | 0.01% |  20.166G |    348x |   4.990 ms |        0 ULP |               - |
| atan2 |   Wide |        Native_FP64 | 100663296 |    352x |   6.487 ms | 0.08% |   6.463 ms | 0.02% |  15.575G |    352x |   6.462 ms |        0 ULP |               - |
|   pow |   Wide |        Native_FP64 | 100663296 |    342x |  14.371 ms | 0.05% |  14.346 ms | 0.01% |   7.017G |    342x |  14.344 ms |        0 ULP |               - |
|  cbrt |   Wide |        Native_FP64 | 100663296 |    332x |   2.790 ms | 0.26% |   2.765 ms | 0.02% |  36.406G |    332x |   2.763 ms |        0 ULP |               - |
| hypot |   Wide |        Native_FP64 | 100663296 |    404x |   2.692 ms | 0.19% |   2.668 ms | 0.02% |  37.734G |    404x |   2.666 ms |        0 ULP |               - |
|  sinh |   Wide |        Native_FP64 | 100663296 |    366x |   6.746 ms | 0.03% |   6.723 ms | 0.01% |  14.973G |    366x |   6.721 ms |        0 ULP |               - |
|  cosh |   Wide |        Native_FP64 | 100663296 |    380x |   3.850 ms | 0.18% |   3.825 ms | 0.01% |  26.318G |    380x |   3.823 ms |        0 ULP |               - |
|  tanh |   Wide |        Native_FP64 | 100663296 |    578x |   6.481 ms | 0.12% |   6.456 ms | 0.01% |  15.593G |    578x |   6.454 ms |        0 ULP |               - |
|  erfc |   Wide |        Native_FP64 | 100663296 |    414x |  10.565 ms | 0.04% |  10.540 ms | 0.00% |   9.550G |    414x |  10.539 ms |        0 ULP |               - |
