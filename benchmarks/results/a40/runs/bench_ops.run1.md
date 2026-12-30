# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45219 MiB Free / 45490 MiB Total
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
Pass: Cold: 2.167335ms GPU, 2.195031ms CPU, 0.68s total GPU, 0.70s total wall, 316x 
Pass: Batch: 2.165001ms GPU, 0.68s total GPU, 0.68s total wall, 316x
Run:  [2/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.692567ms GPU, 0.720684ms CPU, 0.37s total GPU, 0.40s total wall, 530x 
Pass: Batch: 0.707842ms GPU, 0.52s total GPU, 0.52s total wall, 728x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.387944ms GPU, 0.415946ms CPU, 0.26s total GPU, 0.30s total wall, 672x 
Pass: Batch: 0.386111ms GPU, 0.51s total GPU, 0.51s total wall, 1324x
Run:  [4/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.524017ms GPU, 1.552321ms CPU, 0.89s total GPU, 0.92s total wall, 582x 
Pass: Batch: 1.531550ms GPU, 0.89s total GPU, 0.89s total wall, 582x
Run:  [5/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 1.251682ms GPU, 1.280099ms CPU, 0.43s total GPU, 0.44s total wall, 340x 
Pass: Batch: 1.253064ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [6/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.946899ms GPU, 0.975017ms CPU, 0.53s total GPU, 0.56s total wall, 562x 
Pass: Batch: 0.948660ms GPU, 0.53s total GPU, 0.53s total wall, 562x
Run:  [7/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.667477ms GPU, 1.695457ms CPU, 1.13s total GPU, 1.17s total wall, 678x 
Pass: Batch: 1.674315ms GPU, 1.14s total GPU, 1.14s total wall, 678x
Run:  [8/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.684530ms GPU, 1.712797ms CPU, 1.04s total GPU, 1.07s total wall, 616x 
Pass: Batch: 1.688313ms GPU, 1.04s total GPU, 1.04s total wall, 616x
Run:  [9/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 3.507709ms GPU, 3.535493ms CPU, 3.41s total GPU, 3.46s total wall, 972x 
Pass: Batch: 3.509426ms GPU, 3.41s total GPU, 3.41s total wall, 972x
Run:  [10/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 4.202018ms GPU, 4.229754ms CPU, 5.57s total GPU, 5.64s total wall, 1326x 
Pass: Batch: 4.205576ms GPU, 5.58s total GPU, 5.58s total wall, 1326x
Run:  [11/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.856320ms GPU, 0.884343ms CPU, 0.77s total GPU, 0.82s total wall, 896x 
Pass: Batch: 0.861828ms GPU, 0.77s total GPU, 0.77s total wall, 896x
Run:  [12/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.125485ms GPU, 0.153382ms CPU, 0.08s total GPU, 0.12s total wall, 668x 
Pass: Batch: 0.119537ms GPU, 1.48s total GPU, 1.48s total wall, 12357x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 2.465129ms GPU, 2.492664ms CPU, 1.61s total GPU, 1.64s total wall, 652x 
Pass: Batch: 2.471222ms GPU, 1.61s total GPU, 1.61s total wall, 652x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 4.124103ms GPU, 4.151753ms CPU, 3.70s total GPU, 3.74s total wall, 896x 
Pass: Batch: 4.130901ms GPU, 3.70s total GPU, 3.70s total wall, 896x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.928015ms GPU, 1.956082ms CPU, 1.34s total GPU, 1.38s total wall, 694x 
Pass: Batch: 1.927132ms GPU, 1.34s total GPU, 1.34s total wall, 694x
Run:  [16/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.690172ms GPU, 2.718037ms CPU, 1.71s total GPU, 1.74s total wall, 634x 
Pass: Batch: 2.691220ms GPU, 1.71s total GPU, 1.71s total wall, 634x
Run:  [17/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 2.174583ms GPU, 2.202179ms CPU, 1.04s total GPU, 1.06s total wall, 476x 
Pass: Batch: 2.164969ms GPU, 1.03s total GPU, 1.03s total wall, 476x
Run:  [18/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.266632ms GPU, 0.294161ms CPU, 0.15s total GPU, 0.18s total wall, 578x 
Pass: Batch: 0.273995ms GPU, 0.53s total GPU, 0.53s total wall, 1917x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.276239ms GPU, 0.304572ms CPU, 0.11s total GPU, 0.13s total wall, 382x 
Pass: Batch: 0.281872ms GPU, 0.51s total GPU, 0.51s total wall, 1817x
Run:  [20/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.760341ms GPU, 1.788444ms CPU, 2.00s total GPU, 2.06s total wall, 1138x 
Pass: Batch: 1.768718ms GPU, 2.01s total GPU, 2.01s total wall, 1138x
Run:  [21/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.881424ms GPU, 0.909295ms CPU, 0.49s total GPU, 0.52s total wall, 556x 
Pass: Batch: 0.887701ms GPU, 0.53s total GPU, 0.53s total wall, 593x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.473800ms GPU, 0.501529ms CPU, 0.32s total GPU, 0.35s total wall, 666x 
Pass: Batch: 0.476024ms GPU, 0.53s total GPU, 0.53s total wall, 1112x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.715532ms GPU, 0.743707ms CPU, 0.35s total GPU, 0.37s total wall, 486x 
Pass: Batch: 0.713333ms GPU, 0.52s total GPU, 0.52s total wall, 732x
Run:  [24/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.595224ms GPU, 0.623660ms CPU, 0.53s total GPU, 0.57s total wall, 886x 
Pass: Batch: 0.599719ms GPU, 0.53s total GPU, 0.53s total wall, 886x
Run:  [25/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.434198ms GPU, 1.462635ms CPU, 1.43s total GPU, 1.48s total wall, 996x 
Pass: Batch: 1.440870ms GPU, 1.44s total GPU, 1.44s total wall, 996x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.459534ms GPU, 1.487308ms CPU, 1.26s total GPU, 1.30s total wall, 862x 
Pass: Batch: 1.464766ms GPU, 1.26s total GPU, 1.26s total wall, 862x
Run:  [27/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 3.109365ms GPU, 3.137231ms CPU, 2.21s total GPU, 2.25s total wall, 712x 
Pass: Batch: 3.114257ms GPU, 2.22s total GPU, 2.22s total wall, 712x
Run:  [28/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 3.670653ms GPU, 3.698550ms CPU, 4.54s total GPU, 4.61s total wall, 1238x 
Pass: Batch: 3.671056ms GPU, 4.54s total GPU, 4.55s total wall, 1238x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.739751ms GPU, 0.768064ms CPU, 0.55s total GPU, 0.59s total wall, 738x 
Pass: Batch: 0.745046ms GPU, 0.55s total GPU, 0.55s total wall, 738x
Run:  [30/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.514801ms GPU, 0.542227ms CPU, 0.23s total GPU, 0.26s total wall, 452x 
Pass: Batch: 0.521191ms GPU, 0.52s total GPU, 0.52s total wall, 1007x
Run:  [31/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.614198ms GPU, 0.642246ms CPU, 0.28s total GPU, 0.31s total wall, 460x 
Pass: Batch: 0.610282ms GPU, 0.52s total GPU, 0.52s total wall, 847x
Run:  [32/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.331563ms GPU, 1.360518ms CPU, 0.89s total GPU, 0.93s total wall, 670x 
Pass: Batch: 1.336456ms GPU, 0.90s total GPU, 0.90s total wall, 670x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.283222ms GPU, 3.311697ms CPU, 1.46s total GPU, 1.48s total wall, 444x 
Pass: Batch: 3.287317ms GPU, 1.46s total GPU, 1.46s total wall, 444x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.729861ms GPU, 0.758376ms CPU, 0.27s total GPU, 0.29s total wall, 370x 
Pass: Batch: 0.739581ms GPU, 0.52s total GPU, 0.52s total wall, 703x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.469422ms GPU, 1.498763ms CPU, 0.57s total GPU, 0.59s total wall, 390x 
Pass: Batch: 1.479081ms GPU, 0.58s total GPU, 0.58s total wall, 390x
Run:  [36/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 2.177657ms GPU, 2.206182ms CPU, 1.10s total GPU, 1.13s total wall, 506x 
Pass: Batch: 2.165036ms GPU, 1.10s total GPU, 1.10s total wall, 506x
Run:  [37/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.620192ms GPU, 0.648235ms CPU, 0.39s total GPU, 0.42s total wall, 622x 
Pass: Batch: 0.636894ms GPU, 0.53s total GPU, 0.53s total wall, 825x
Run:  [38/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.581958ms GPU, 0.609553ms CPU, 0.51s total GPU, 0.56s total wall, 878x 
Pass: Batch: 0.585203ms GPU, 0.53s total GPU, 0.53s total wall, 901x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.365489ms GPU, 0.393292ms CPU, 0.20s total GPU, 0.22s total wall, 534x 
Pass: Batch: 0.369142ms GPU, 0.53s total GPU, 0.53s total wall, 1435x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.537436ms GPU, 0.565010ms CPU, 0.24s total GPU, 0.27s total wall, 454x 
Pass: Batch: 0.544394ms GPU, 0.52s total GPU, 0.52s total wall, 962x
Run:  [41/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.489255ms GPU, 0.517499ms CPU, 0.21s total GPU, 0.23s total wall, 430x 
Pass: Batch: 0.494562ms GPU, 0.53s total GPU, 0.53s total wall, 1071x
Run:  [42/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 2.605326ms GPU, 2.633763ms CPU, 1.49s total GPU, 1.52s total wall, 570x 
Pass: Batch: 2.615736ms GPU, 1.49s total GPU, 1.49s total wall, 570x
Run:  [43/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.957535ms GPU, 1.985281ms CPU, 0.65s total GPU, 0.67s total wall, 334x 
Pass: Batch: 1.975325ms GPU, 0.66s total GPU, 0.66s total wall, 334x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 1.517139ms GPU, 1.545352ms CPU, 0.76s total GPU, 0.78s total wall, 498x 
Pass: Batch: 1.524897ms GPU, 0.76s total GPU, 0.76s total wall, 498x
Run:  [45/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 2.742629ms GPU, 2.770614ms CPU, 1.55s total GPU, 1.58s total wall, 564x 
Pass: Batch: 2.758129ms GPU, 1.56s total GPU, 1.56s total wall, 564x
Run:  [46/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 2.753279ms GPU, 2.781396ms CPU, 1.28s total GPU, 1.31s total wall, 466x 
Pass: Batch: 2.758759ms GPU, 1.29s total GPU, 1.29s total wall, 466x
Run:  [47/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 5.719724ms GPU, 5.747727ms CPU, 5.94s total GPU, 5.99s total wall, 1038x 
Pass: Batch: 5.725793ms GPU, 5.94s total GPU, 5.94s total wall, 1038x
Run:  [48/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 1.403729ms GPU, 1.431983ms CPU, 0.93s total GPU, 0.97s total wall, 666x 
Pass: Batch: 1.406962ms GPU, 0.94s total GPU, 0.94s total wall, 666x
Run:  [49/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.495670ms GPU, 0.523446ms CPU, 0.19s total GPU, 0.21s total wall, 382x 
Pass: Batch: 0.495712ms GPU, 0.52s total GPU, 0.52s total wall, 1059x
Run:  [50/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 1.010977ms GPU, 1.039170ms CPU, 0.44s total GPU, 0.46s total wall, 434x 
Pass: Batch: 1.012681ms GPU, 0.52s total GPU, 0.52s total wall, 517x
Run:  [51/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.238827ms GPU, 0.266177ms CPU, 0.12s total GPU, 0.15s total wall, 516x 
Pass: Batch: 0.230915ms GPU, 0.51s total GPU, 0.51s total wall, 2195x
Run:  [52/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.235336ms GPU, 0.262595ms CPU, 0.08s total GPU, 0.10s total wall, 334x 
Pass: Batch: 0.234834ms GPU, 1.00s total GPU, 1.00s total wall, 4278x
Run:  [53/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.130909ms GPU, 0.158935ms CPU, 0.04s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.129009ms GPU, 0.50s total GPU, 0.50s total wall, 3891x
Run:  [54/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.846268ms GPU, 0.874100ms CPU, 0.31s total GPU, 0.33s total wall, 362x 
Pass: Batch: 0.852708ms GPU, 0.52s total GPU, 0.52s total wall, 612x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 4.876511ms GPU, 4.904594ms CPU, 2.37s total GPU, 2.40s total wall, 486x 
Pass: Batch: 4.884127ms GPU, 2.37s total GPU, 2.37s total wall, 486x
Run:  [56/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 7.633644ms GPU, 7.661718ms CPU, 4.20s total GPU, 4.23s total wall, 550x 
Pass: Batch: 7.644577ms GPU, 4.20s total GPU, 4.20s total wall, 550x
Run:  [57/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 2.751328ms GPU, 2.779590ms CPU, 1.12s total GPU, 1.14s total wall, 406x 
Pass: Batch: 2.751824ms GPU, 1.12s total GPU, 1.12s total wall, 406x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 5.403201ms GPU, 5.431515ms CPU, 3.54s total GPU, 3.58s total wall, 656x 
Pass: Batch: 5.402847ms GPU, 3.54s total GPU, 3.54s total wall, 656x
Run:  [59/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 5.404274ms GPU, 5.432327ms CPU, 3.17s total GPU, 3.20s total wall, 586x 
Pass: Batch: 5.402382ms GPU, 3.17s total GPU, 3.17s total wall, 586x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 4.058835ms GPU, 4.086508ms CPU, 1.60s total GPU, 1.62s total wall, 394x 
Pass: Batch: 4.046227ms GPU, 1.59s total GPU, 1.59s total wall, 394x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 4.060776ms GPU, 4.088226ms CPU, 1.92s total GPU, 1.94s total wall, 472x 
Pass: Batch: 4.057879ms GPU, 1.92s total GPU, 1.92s total wall, 472x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 2.619956ms GPU, 2.647365ms CPU, 1.12s total GPU, 1.14s total wall, 426x 
Pass: Batch: 2.617163ms GPU, 1.11s total GPU, 1.11s total wall, 426x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.154953ms GPU, 0.181782ms CPU, 0.09s total GPU, 0.12s total wall, 604x 
Pass: Batch: 0.156781ms GPU, 0.50s total GPU, 0.50s total wall, 3191x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.155328ms GPU, 0.182428ms CPU, 0.10s total GPU, 0.13s total wall, 632x 
Pass: Batch: 0.157765ms GPU, 0.53s total GPU, 0.53s total wall, 3334x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.363922ms GPU, 0.391312ms CPU, 0.16s total GPU, 0.18s total wall, 440x 
Pass: Batch: 0.360177ms GPU, 0.52s total GPU, 0.52s total wall, 1452x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.347953ms GPU, 0.375704ms CPU, 0.37s total GPU, 0.43s total wall, 1072x 
Pass: Batch: 0.346919ms GPU, 0.52s total GPU, 0.52s total wall, 1512x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.729028ms GPU, 0.756726ms CPU, 0.84s total GPU, 0.91s total wall, 1158x 
Pass: Batch: 0.735245ms GPU, 0.85s total GPU, 0.85s total wall, 1158x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.465649ms GPU, 0.493689ms CPU, 0.28s total GPU, 0.31s total wall, 598x 
Pass: Batch: 0.469751ms GPU, 0.52s total GPU, 0.52s total wall, 1115x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.471212ms GPU, 0.498563ms CPU, 0.20s total GPU, 0.23s total wall, 434x 
Pass: Batch: 0.473275ms GPU, 0.52s total GPU, 0.52s total wall, 1108x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.382137ms GPU, 0.409661ms CPU, 0.45s total GPU, 0.51s total wall, 1174x 
Pass: Batch: 0.387057ms GPU, 0.52s total GPU, 0.52s total wall, 1343x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.940360ms GPU, 0.972332ms CPU, 0.46s total GPU, 0.49s total wall, 486x 
Pass: Batch: 0.953488ms GPU, 0.53s total GPU, 0.53s total wall, 553x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.655219ms GPU, 0.682702ms CPU, 0.43s total GPU, 0.46s total wall, 656x 
Pass: Batch: 0.664707ms GPU, 0.53s total GPU, 0.53s total wall, 793x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.495411ms GPU, 0.523351ms CPU, 0.22s total GPU, 0.25s total wall, 452x 
Pass: Batch: 0.497711ms GPU, 0.53s total GPU, 0.53s total wall, 1059x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.946999ms GPU, 0.977546ms CPU, 0.58s total GPU, 0.62s total wall, 616x 
Pass: Batch: 0.955071ms GPU, 0.59s total GPU, 0.59s total wall, 616x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.654716ms GPU, 0.682313ms CPU, 0.30s total GPU, 0.32s total wall, 458x 
Pass: Batch: 0.663893ms GPU, 0.53s total GPU, 0.53s total wall, 800x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.497604ms GPU, 0.525455ms CPU, 0.20s total GPU, 0.22s total wall, 404x 
Pass: Batch: 0.497885ms GPU, 0.53s total GPU, 0.53s total wall, 1058x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.729063ms GPU, 1.756739ms CPU, 1.60s total GPU, 1.65s total wall, 928x 
Pass: Batch: 1.732141ms GPU, 1.61s total GPU, 1.61s total wall, 928x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 1.372935ms GPU, 1.400656ms CPU, 0.97s total GPU, 1.01s total wall, 710x 
Pass: Batch: 1.380003ms GPU, 0.98s total GPU, 0.98s total wall, 710x
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.002310ms GPU, 0.027024ms CPU, 0.00s total GPU, 0.02s total wall, 366x 
Pass: Batch: 0.000046ms GPU, 0.50s total GPU, 0.50s total wall, 10913654x
Skip: N/A
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 2.632845ms GPU, 2.660749ms CPU, 2.73s total GPU, 2.78s total wall, 1036x 
Pass: Batch: 2.646374ms GPU, 2.74s total GPU, 2.74s total wall, 1036x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.498909ms GPU, 0.526706ms CPU, 0.23s total GPU, 0.26s total wall, 470x 
Pass: Batch: 0.506812ms GPU, 0.53s total GPU, 0.53s total wall, 1041x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.813819ms GPU, 1.842339ms CPU, 0.72s total GPU, 0.74s total wall, 396x 
Pass: Batch: 1.822832ms GPU, 0.72s total GPU, 0.72s total wall, 396x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.758082ms GPU, 1.786352ms CPU, 0.96s total GPU, 0.99s total wall, 544x 
Pass: Batch: 1.763775ms GPU, 0.96s total GPU, 0.96s total wall, 544x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 3.570378ms GPU, 3.598630ms CPU, 4.06s total GPU, 4.12s total wall, 1136x 
Pass: Batch: 3.577686ms GPU, 4.06s total GPU, 4.06s total wall, 1136x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.671400ms GPU, 1.699767ms CPU, 0.83s total GPU, 0.86s total wall, 496x 
Pass: Batch: 1.673477ms GPU, 0.83s total GPU, 0.83s total wall, 496x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.542160ms GPU, 1.570340ms CPU, 1.53s total GPU, 1.58s total wall, 990x 
Pass: Batch: 1.544906ms GPU, 1.53s total GPU, 1.53s total wall, 990x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.063085ms GPU, 3.091180ms CPU, 2.33s total GPU, 2.37s total wall, 762x 
Pass: Batch: 3.065293ms GPU, 2.34s total GPU, 2.34s total wall, 762x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.163248ms GPU, 8.191452ms CPU, 3.04s total GPU, 3.06s total wall, 372x 
Pass: Batch: 8.147568ms GPU, 3.03s total GPU, 3.03s total wall, 372x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691827ms GPU, 8.719693ms CPU, 3.37s total GPU, 3.39s total wall, 388x 
Pass: Batch: 8.689537ms GPU, 3.37s total GPU, 3.37s total wall, 388x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.692827ms GPU, 8.720731ms CPU, 3.62s total GPU, 3.64s total wall, 416x 
Pass: Batch: 8.689531ms GPU, 3.61s total GPU, 3.61s total wall, 416x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.083182ms GPU, 14.111216ms CPU, 9.10s total GPU, 9.13s total wall, 646x 
Pass: Batch: 14.080187ms GPU, 9.10s total GPU, 9.10s total wall, 646x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.311796ms GPU, 4.339269ms CPU, 2.23s total GPU, 2.26s total wall, 518x 
Pass: Batch: 4.309137ms GPU, 2.23s total GPU, 2.23s total wall, 518x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.579353ms GPU, 4.606921ms CPU, 1.99s total GPU, 2.01s total wall, 434x 
Pass: Batch: 4.576083ms GPU, 1.99s total GPU, 1.99s total wall, 434x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.311806ms GPU, 5.339514ms CPU, 1.95s total GPU, 1.97s total wall, 368x 
Pass: Batch: 5.308647ms GPU, 1.95s total GPU, 1.95s total wall, 368x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.942112ms GPU, 4.973255ms CPU, 2.91s total GPU, 2.94s total wall, 588x 
Pass: Batch: 4.940232ms GPU, 2.90s total GPU, 2.90s total wall, 588x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.931255ms GPU, 4.959657ms CPU, 2.44s total GPU, 2.46s total wall, 494x 
Pass: Batch: 4.928655ms GPU, 2.43s total GPU, 2.43s total wall, 494x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.942334ms GPU, 6.972758ms CPU, 2.78s total GPU, 2.80s total wall, 400x 
Pass: Batch: 6.939340ms GPU, 2.78s total GPU, 2.78s total wall, 400x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.692457ms GPU, 6.721269ms CPU, 2.64s total GPU, 2.66s total wall, 394x 
Pass: Batch: 6.689051ms GPU, 2.64s total GPU, 2.64s total wall, 394x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.046538ms GPU, 10.074606ms CPU, 3.66s total GPU, 3.68s total wall, 364x 
Pass: Batch: 10.044671ms GPU, 3.66s total GPU, 3.66s total wall, 364x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.655264ms GPU, 22.683866ms CPU, 9.88s total GPU, 9.90s total wall, 436x 
Pass: Batch: 22.652475ms GPU, 9.88s total GPU, 9.88s total wall, 436x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.128219ms GPU, 4.155469ms CPU, 1.60s total GPU, 1.62s total wall, 388x 
Pass: Batch: 4.125359ms GPU, 1.60s total GPU, 1.60s total wall, 388x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.987929ms GPU, 4.015384ms CPU, 1.57s total GPU, 1.59s total wall, 394x 
Pass: Batch: 3.985471ms GPU, 1.57s total GPU, 1.57s total wall, 394x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.656400ms GPU, 2.683673ms CPU, 0.82s total GPU, 0.84s total wall, 310x 
Pass: Batch: 2.654055ms GPU, 0.82s total GPU, 0.82s total wall, 310x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.830866ms GPU, 5.858611ms CPU, 1.95s total GPU, 1.97s total wall, 334x 
Pass: Batch: 5.828544ms GPU, 1.95s total GPU, 1.95s total wall, 334x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.026907ms GPU, 10.055628ms CPU, 5.43s total GPU, 5.46s total wall, 542x 
Pass: Batch: 10.023677ms GPU, 5.43s total GPU, 5.43s total wall, 542x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.566240ms GPU, 16.594334ms CPU, 7.16s total GPU, 7.18s total wall, 432x 
Pass: Batch: 16.563342ms GPU, 7.16s total GPU, 7.16s total wall, 432x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 8.442805ms GPU, 8.474114ms CPU, 4.14s total GPU, 4.16s total wall, 490x 
Pass: Batch: 8.440374ms GPU, 4.14s total GPU, 4.14s total wall, 490x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984941ms GPU, 9.013384ms CPU, 4.22s total GPU, 4.25s total wall, 470x 
Pass: Batch: 8.983180ms GPU, 4.22s total GPU, 4.22s total wall, 470x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.985985ms GPU, 9.013786ms CPU, 4.19s total GPU, 4.21s total wall, 466x 
Pass: Batch: 8.983144ms GPU, 4.19s total GPU, 4.19s total wall, 466x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 14.405407ms GPU, 14.433481ms CPU, 7.81s total GPU, 7.84s total wall, 542x 
Pass: Batch: 14.403753ms GPU, 7.81s total GPU, 7.81s total wall, 542x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 4.591859ms GPU, 4.620198ms CPU, 1.83s total GPU, 1.85s total wall, 398x 
Pass: Batch: 4.590001ms GPU, 1.83s total GPU, 1.83s total wall, 398x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.858141ms GPU, 4.885813ms CPU, 1.54s total GPU, 1.55s total wall, 316x 
Pass: Batch: 4.856984ms GPU, 1.53s total GPU, 1.53s total wall, 316x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.144349ms GPU, 6.172285ms CPU, 2.31s total GPU, 2.33s total wall, 376x 
Pass: Batch: 6.141574ms GPU, 2.31s total GPU, 2.31s total wall, 376x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 5.283052ms GPU, 5.311147ms CPU, 2.87s total GPU, 2.90s total wall, 544x 
Pass: Batch: 5.280830ms GPU, 2.87s total GPU, 2.87s total wall, 544x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.283733ms GPU, 5.311121ms CPU, 3.28s total GPU, 3.31s total wall, 620x 
Pass: Batch: 5.282026ms GPU, 3.27s total GPU, 3.27s total wall, 620x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 9.093821ms GPU, 9.121743ms CPU, 7.06s total GPU, 7.10s total wall, 776x 
Pass: Batch: 9.091845ms GPU, 7.06s total GPU, 7.06s total wall, 776x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 7.986563ms GPU, 8.014354ms CPU, 3.00s total GPU, 3.02s total wall, 376x 
Pass: Batch: 7.984746ms GPU, 3.00s total GPU, 3.00s total wall, 376x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.340925ms GPU, 10.369245ms CPU, 4.98s total GPU, 5.01s total wall, 482x 
Pass: Batch: 10.338907ms GPU, 4.98s total GPU, 4.98s total wall, 482x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 22.947452ms GPU, 22.975954ms CPU, 10.74s total GPU, 10.76s total wall, 468x 
Pass: Batch: 22.945491ms GPU, 10.74s total GPU, 10.74s total wall, 468x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.422389ms GPU, 4.450371ms CPU, 1.71s total GPU, 1.73s total wall, 386x 
Pass: Batch: 4.419776ms GPU, 1.71s total GPU, 1.71s total wall, 386x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 4.273208ms GPU, 4.301030ms CPU, 1.55s total GPU, 1.57s total wall, 362x 
Pass: Batch: 4.270532ms GPU, 1.55s total GPU, 1.55s total wall, 362x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.752794ms GPU, 10.780857ms CPU, 4.62s total GPU, 4.65s total wall, 430x 
Pass: Batch: 10.750846ms GPU, 4.62s total GPU, 4.62s total wall, 430x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.116281ms GPU, 6.144527ms CPU, 2.61s total GPU, 2.63s total wall, 426x 
Pass: Batch: 6.114336ms GPU, 2.60s total GPU, 2.60s total wall, 426x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.330393ms GPU, 10.358464ms CPU, 3.97s total GPU, 3.99s total wall, 384x 
Pass: Batch: 10.328645ms GPU, 3.97s total GPU, 3.97s total wall, 384x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 16.857625ms GPU, 16.885708ms CPU, 5.80s total GPU, 5.82s total wall, 344x 
Pass: Batch: 16.855167ms GPU, 5.80s total GPU, 5.80s total wall, 344x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.259609ms GPU, 4.287632ms CPU, 6.20s total GPU, 6.28s total wall, 1456x 
Pass: Batch: 4.293557ms GPU, 6.25s total GPU, 6.25s total wall, 1456x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.576238ms GPU, 5.604128ms CPU, 5.24s total GPU, 5.29s total wall, 940x 
Pass: Batch: 5.584422ms GPU, 5.25s total GPU, 5.25s total wall, 940x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.841375ms GPU, 5.869283ms CPU, 6.66s total GPU, 6.72s total wall, 1140x 
Pass: Batch: 5.848590ms GPU, 6.67s total GPU, 6.67s total wall, 1140x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.284115ms GPU, 9.312249ms CPU, 14.11s total GPU, 14.19s total wall, 1520x 
Pass: Batch: 9.331442ms GPU, 14.18s total GPU, 14.18s total wall, 1520x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.000292ms GPU, 3.028211ms CPU, 4.40s total GPU, 4.48s total wall, 1468x 
Pass: Batch: 3.008086ms GPU, 4.42s total GPU, 4.42s total wall, 1468x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.192405ms GPU, 3.220763ms CPU, 4.58s total GPU, 4.65s total wall, 1434x 
Pass: Batch: 3.198131ms GPU, 4.59s total GPU, 4.59s total wall, 1434x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.863493ms GPU, 5.891879ms CPU, 9.23s total GPU, 9.31s total wall, 1574x 
Pass: Batch: 5.875121ms GPU, 9.25s total GPU, 9.25s total wall, 1574x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.618278ms GPU, 7.647108ms CPU, 12.13s total GPU, 12.22s total wall, 1592x 
Pass: Batch: 7.634412ms GPU, 12.15s total GPU, 12.15s total wall, 1592x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.879428ms GPU, 6.907801ms CPU, 10.48s total GPU, 10.57s total wall, 1524x 
Pass: Batch: 6.901035ms GPU, 10.52s total GPU, 10.52s total wall, 1524x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 18.066169ms GPU, 18.095408ms CPU, 14.96s total GPU, 15.00s total wall, 828x 
Pass: Batch: 18.078754ms GPU, 14.97s total GPU, 14.97s total wall, 828x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 12.256227ms GPU, 12.284848ms CPU, 14.94s total GPU, 15.01s total wall, 1219x 
Pass: Batch: 12.267329ms GPU, 14.95s total GPU, 14.95s total wall, 1219x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.284467ms GPU, 15.313247ms CPU, 14.95s total GPU, 15.00s total wall, 978x 
Pass: Batch: 15.290504ms GPU, 14.95s total GPU, 14.95s total wall, 978x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.741877ms GPU, 15.770387ms CPU, 14.95s total GPU, 15.01s total wall, 950x 
Pass: Batch: 15.742870ms GPU, 14.96s total GPU, 14.96s total wall, 950x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.045367ms GPU, 5.073603ms CPU, 7.10s total GPU, 7.18s total wall, 1408x 
Pass: Batch: 5.049776ms GPU, 7.11s total GPU, 7.11s total wall, 1408x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.652194ms GPU, 5.680461ms CPU, 5.67s total GPU, 5.73s total wall, 1004x 
Pass: Batch: 5.661976ms GPU, 5.68s total GPU, 5.68s total wall, 1004x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.795289ms GPU, 11.824081ms CPU, 14.93s total GPU, 15.00s total wall, 1266x 
Pass: Batch: 11.792745ms GPU, 14.93s total GPU, 14.93s total wall, 1266x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.044813ms GPU, 8.073303ms CPU, 11.28s total GPU, 11.35s total wall, 1402x 
Pass: Batch: 8.047976ms GPU, 11.28s total GPU, 11.28s total wall, 1402x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.404711ms GPU, 11.433352ms CPU, 14.94s total GPU, 15.01s total wall, 1310x 
Pass: Batch: 11.421963ms GPU, 14.96s total GPU, 14.96s total wall, 1310x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 16.393098ms GPU, 16.421551ms CPU, 14.97s total GPU, 15.01s total wall, 913x 
Pass: Batch: 16.392191ms GPU, 14.97s total GPU, 14.97s total wall, 913x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.020843ms GPU, 7.049141ms CPU, 8.16s total GPU, 8.22s total wall, 1162x 
Pass: Batch: 7.027539ms GPU, 8.17s total GPU, 8.17s total wall, 1162x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.146276ms GPU, 7.174473ms CPU, 8.79s total GPU, 8.86s total wall, 1230x 
Pass: Batch: 7.148291ms GPU, 8.79s total GPU, 8.79s total wall, 1230x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.458734ms GPU, 7.487033ms CPU, 9.50s total GPU, 9.57s total wall, 1274x 
Pass: Batch: 7.458650ms GPU, 9.50s total GPU, 9.50s total wall, 1274x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.826738ms GPU, 13.855211ms CPU, 14.95s total GPU, 15.00s total wall, 1081x 
Pass: Batch: 13.824594ms GPU, 14.94s total GPU, 14.94s total wall, 1081x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.073275ms GPU, 3.101764ms CPU, 3.05s total GPU, 3.10s total wall, 992x 
Pass: Batch: 3.078220ms GPU, 3.05s total GPU, 3.05s total wall, 992x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.335114ms GPU, 3.363289ms CPU, 4.24s total GPU, 4.31s total wall, 1270x 
Pass: Batch: 3.338849ms GPU, 4.24s total GPU, 4.24s total wall, 1270x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.008782ms GPU, 8.036883ms CPU, 12.65s total GPU, 12.74s total wall, 1580x 
Pass: Batch: 8.010398ms GPU, 12.66s total GPU, 12.66s total wall, 1580x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.280324ms GPU, 12.309120ms CPU, 14.95s total GPU, 15.01s total wall, 1217x 
Pass: Batch: 12.284186ms GPU, 14.95s total GPU, 14.95s total wall, 1217x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.108781ms GPU, 12.137415ms CPU, 14.94s total GPU, 15.01s total wall, 1234x 
Pass: Batch: 12.114551ms GPU, 14.95s total GPU, 14.95s total wall, 1234x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 27.528412ms GPU, 27.557337ms CPU, 14.98s total GPU, 15.01s total wall, 544x 
Pass: Batch: 27.537172ms GPU, 14.98s total GPU, 14.98s total wall, 544x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.859015ms GPU, 14.888013ms CPU, 14.95s total GPU, 15.00s total wall, 1006x 
Pass: Batch: 14.862082ms GPU, 14.95s total GPU, 14.95s total wall, 1006x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 23.109984ms GPU, 23.138511ms CPU, 14.98s total GPU, 15.01s total wall, 648x 
Pass: Batch: 23.102781ms GPU, 14.97s total GPU, 14.97s total wall, 648x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 17.937796ms GPU, 17.966757ms CPU, 14.96s total GPU, 15.01s total wall, 834x 
Pass: Batch: 17.930231ms GPU, 14.95s total GPU, 14.95s total wall, 834x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.128071ms GPU, 5.156286ms CPU, 6.66s total GPU, 6.73s total wall, 1298x 
Pass: Batch: 5.131714ms GPU, 6.66s total GPU, 6.66s total wall, 1298x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.772426ms GPU, 5.800948ms CPU, 6.11s total GPU, 6.17s total wall, 1058x 
Pass: Batch: 5.777082ms GPU, 6.11s total GPU, 6.11s total wall, 1058x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.966915ms GPU, 16.994925ms CPU, 14.96s total GPU, 15.01s total wall, 882x 
Pass: Batch: 16.981243ms GPU, 14.98s total GPU, 14.98s total wall, 882x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.255877ms GPU, 10.284524ms CPU, 14.21s total GPU, 14.29s total wall, 1386x 
Pass: Batch: 10.255208ms GPU, 14.21s total GPU, 14.21s total wall, 1386x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.722242ms GPU, 11.750710ms CPU, 14.93s total GPU, 15.00s total wall, 1274x 
Pass: Batch: 11.720169ms GPU, 14.93s total GPU, 14.93s total wall, 1274x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 62.174645ms GPU, 62.204539ms CPU, 15.05s total GPU, 15.06s total wall, 242x 
Pass: Batch: 62.119472ms GPU, 15.03s total GPU, 15.03s total wall, 242x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.457956ms GPU, 4.486328ms CPU, 6.86s total GPU, 6.94s total wall, 1538x 
Pass: Batch: 4.478506ms GPU, 6.89s total GPU, 6.89s total wall, 1538x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.803528ms GPU, 5.831938ms CPU, 6.80s total GPU, 6.86s total wall, 1172x 
Pass: Batch: 5.807817ms GPU, 6.81s total GPU, 6.81s total wall, 1172x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.947894ms GPU, 5.975806ms CPU, 6.71s total GPU, 6.77s total wall, 1128x 
Pass: Batch: 5.953045ms GPU, 6.72s total GPU, 6.72s total wall, 1128x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.987024ms GPU, 7.015256ms CPU, 11.39s total GPU, 11.48s total wall, 1630x 
Pass: Batch: 7.001310ms GPU, 11.41s total GPU, 11.41s total wall, 1630x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.038459ms GPU, 3.066598ms CPU, 4.23s total GPU, 4.30s total wall, 1392x 
Pass: Batch: 3.043200ms GPU, 4.24s total GPU, 4.24s total wall, 1392x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.222699ms GPU, 3.250945ms CPU, 3.98s total GPU, 4.04s total wall, 1234x 
Pass: Batch: 3.223982ms GPU, 3.98s total GPU, 3.98s total wall, 1234x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.898601ms GPU, 5.927090ms CPU, 8.93s total GPU, 9.01s total wall, 1514x 
Pass: Batch: 5.905913ms GPU, 8.94s total GPU, 8.94s total wall, 1514x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.712882ms GPU, 7.741549ms CPU, 13.64s total GPU, 13.73s total wall, 1768x 
Pass: Batch: 7.723434ms GPU, 13.66s total GPU, 13.66s total wall, 1768x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.648648ms GPU, 6.677211ms CPU, 10.07s total GPU, 10.15s total wall, 1514x 
Pass: Batch: 6.662518ms GPU, 10.09s total GPU, 10.09s total wall, 1514x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 17.832526ms GPU, 17.861638ms CPU, 14.96s total GPU, 15.01s total wall, 839x 
Pass: Batch: 17.855466ms GPU, 14.98s total GPU, 14.98s total wall, 839x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.300542ms GPU, 12.329826ms CPU, 14.95s total GPU, 15.01s total wall, 1215x 
Pass: Batch: 12.308357ms GPU, 14.95s total GPU, 14.95s total wall, 1215x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.318942ms GPU, 15.347606ms CPU, 14.95s total GPU, 15.00s total wall, 976x 
Pass: Batch: 15.323676ms GPU, 14.96s total GPU, 14.96s total wall, 976x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.760788ms GPU, 15.789250ms CPU, 14.96s total GPU, 15.01s total wall, 949x 
Pass: Batch: 15.762084ms GPU, 14.96s total GPU, 14.96s total wall, 949x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.073596ms GPU, 5.102042ms CPU, 6.65s total GPU, 6.72s total wall, 1310x 
Pass: Batch: 5.080022ms GPU, 6.65s total GPU, 6.65s total wall, 1310x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.662379ms GPU, 5.690804ms CPU, 6.98s total GPU, 7.04s total wall, 1232x 
Pass: Batch: 5.671546ms GPU, 6.99s total GPU, 6.99s total wall, 1232x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.793515ms GPU, 11.822099ms CPU, 14.94s total GPU, 15.01s total wall, 1267x 
Pass: Batch: 11.805067ms GPU, 14.96s total GPU, 14.96s total wall, 1267x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.017011ms GPU, 8.045383ms CPU, 11.30s total GPU, 11.38s total wall, 1410x 
Pass: Batch: 8.018446ms GPU, 11.31s total GPU, 11.31s total wall, 1410x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.432112ms GPU, 11.460958ms CPU, 14.93s total GPU, 15.00s total wall, 1306x 
Pass: Batch: 11.436961ms GPU, 14.94s total GPU, 14.94s total wall, 1306x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.377215ms GPU, 12.405838ms CPU, 14.94s total GPU, 15.00s total wall, 1207x 
Pass: Batch: 12.382915ms GPU, 14.95s total GPU, 14.95s total wall, 1207x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.026759ms GPU, 7.054870ms CPU, 7.77s total GPU, 7.83s total wall, 1106x 
Pass: Batch: 7.030180ms GPU, 7.78s total GPU, 7.78s total wall, 1106x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.088977ms GPU, 7.117015ms CPU, 7.57s total GPU, 7.63s total wall, 1068x 
Pass: Batch: 7.090155ms GPU, 7.57s total GPU, 7.57s total wall, 1068x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.425848ms GPU, 7.453951ms CPU, 10.01s total GPU, 10.08s total wall, 1348x 
Pass: Batch: 7.427208ms GPU, 10.01s total GPU, 10.01s total wall, 1348x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.870837ms GPU, 13.899091ms CPU, 14.95s total GPU, 15.01s total wall, 1078x 
Pass: Batch: 13.866035ms GPU, 14.95s total GPU, 14.95s total wall, 1078x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.073981ms GPU, 3.102061ms CPU, 3.44s total GPU, 3.50s total wall, 1118x 
Pass: Batch: 3.081745ms GPU, 3.45s total GPU, 3.45s total wall, 1118x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.334088ms GPU, 3.362261ms CPU, 4.58s total GPU, 4.66s total wall, 1374x 
Pass: Batch: 3.340959ms GPU, 4.59s total GPU, 4.59s total wall, 1374x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.996703ms GPU, 8.024900ms CPU, 11.98s total GPU, 12.06s total wall, 1498x 
Pass: Batch: 7.998961ms GPU, 11.98s total GPU, 11.98s total wall, 1498x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.288935ms GPU, 12.317696ms CPU, 14.94s total GPU, 15.01s total wall, 1216x 
Pass: Batch: 12.286565ms GPU, 14.94s total GPU, 14.94s total wall, 1216x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.130357ms GPU, 12.158664ms CPU, 14.94s total GPU, 15.01s total wall, 1232x 
Pass: Batch: 12.127354ms GPU, 14.94s total GPU, 14.94s total wall, 1232x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 27.368038ms GPU, 27.396971ms CPU, 14.97s total GPU, 15.00s total wall, 547x 
Pass: Batch: 27.366397ms GPU, 14.97s total GPU, 14.97s total wall, 547x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.829067ms GPU, 14.857889ms CPU, 14.95s total GPU, 15.00s total wall, 1008x 
Pass: Batch: 14.832864ms GPU, 14.95s total GPU, 14.95s total wall, 1008x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.801384ms GPU, 17.830095ms CPU, 14.97s total GPU, 15.02s total wall, 841x 
Pass: Batch: 17.811756ms GPU, 14.98s total GPU, 14.98s total wall, 841x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.851654ms GPU, 17.880000ms CPU, 14.96s total GPU, 15.00s total wall, 838x 
Pass: Batch: 17.850192ms GPU, 14.96s total GPU, 14.96s total wall, 838x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.119903ms GPU, 5.148089ms CPU, 6.28s total GPU, 6.34s total wall, 1226x 
Pass: Batch: 5.126583ms GPU, 6.29s total GPU, 6.29s total wall, 1226x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.760871ms GPU, 5.789229ms CPU, 5.74s total GPU, 5.79s total wall, 996x 
Pass: Batch: 5.768546ms GPU, 5.75s total GPU, 5.75s total wall, 996x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.946448ms GPU, 16.975009ms CPU, 14.96s total GPU, 15.01s total wall, 883x 
Pass: Batch: 16.939726ms GPU, 14.96s total GPU, 14.96s total wall, 883x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.252016ms GPU, 10.280266ms CPU, 14.93s total GPU, 15.01s total wall, 1456x 
Pass: Batch: 10.257527ms GPU, 14.93s total GPU, 14.94s total wall, 1456x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.675762ms GPU, 11.704498ms CPU, 14.93s total GPU, 15.00s total wall, 1279x 
Pass: Batch: 11.681956ms GPU, 14.94s total GPU, 14.94s total wall, 1279x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 61.874142ms GPU, 61.903458ms CPU, 15.04s total GPU, 15.05s total wall, 243x 
Pass: Batch: 61.865915ms GPU, 15.03s total GPU, 15.03s total wall, 243x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.314495ms GPU, 2.342332ms CPU, 1.25s total GPU, 1.27s total wall, 538x 
Pass: Batch: 2.324086ms GPU, 1.25s total GPU, 1.25s total wall, 538x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.317134ms GPU, 2.345128ms CPU, 1.29s total GPU, 1.32s total wall, 556x 
Pass: Batch: 2.327021ms GPU, 1.29s total GPU, 1.29s total wall, 556x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.411166ms GPU, 2.438892ms CPU, 1.52s total GPU, 1.55s total wall, 630x 
Pass: Batch: 2.423643ms GPU, 1.53s total GPU, 1.53s total wall, 630x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.423869ms GPU, 2.452356ms CPU, 1.43s total GPU, 1.47s total wall, 592x 
Pass: Batch: 2.428734ms GPU, 1.44s total GPU, 1.44s total wall, 592x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.175171ms GPU, 2.202911ms CPU, 1.69s total GPU, 1.73s total wall, 776x 
Pass: Batch: 2.180332ms GPU, 1.69s total GPU, 1.69s total wall, 776x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.187284ms GPU, 2.215247ms CPU, 1.57s total GPU, 1.61s total wall, 720x 
Pass: Batch: 2.194763ms GPU, 1.58s total GPU, 1.58s total wall, 720x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.253798ms GPU, 2.281747ms CPU, 1.63s total GPU, 1.67s total wall, 722x 
Pass: Batch: 2.262968ms GPU, 1.63s total GPU, 1.63s total wall, 722x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.861425ms GPU, 1.889157ms CPU, 1.17s total GPU, 1.20s total wall, 626x 
Pass: Batch: 1.869502ms GPU, 1.17s total GPU, 1.17s total wall, 626x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.848424ms GPU, 1.876582ms CPU, 1.14s total GPU, 1.18s total wall, 618x 
Pass: Batch: 1.854245ms GPU, 1.15s total GPU, 1.15s total wall, 618x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.986038ms GPU, 3.014146ms CPU, 1.79s total GPU, 1.82s total wall, 598x 
Pass: Batch: 2.992666ms GPU, 1.79s total GPU, 1.79s total wall, 598x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.364441ms GPU, 4.392113ms CPU, 3.23s total GPU, 3.27s total wall, 740x 
Pass: Batch: 4.366453ms GPU, 3.23s total GPU, 3.23s total wall, 740x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.738241ms GPU, 3.766046ms CPU, 1.95s total GPU, 1.98s total wall, 522x 
Pass: Batch: 3.743734ms GPU, 1.95s total GPU, 1.95s total wall, 522x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.631141ms GPU, 6.659561ms CPU, 4.75s total GPU, 4.79s total wall, 716x 
Pass: Batch: 6.646293ms GPU, 4.76s total GPU, 4.76s total wall, 716x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.628070ms GPU, 1.655907ms CPU, 1.36s total GPU, 1.40s total wall, 834x 
Pass: Batch: 1.635445ms GPU, 1.36s total GPU, 1.36s total wall, 834x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.442314ms GPU, 1.472336ms CPU, 0.57s total GPU, 0.59s total wall, 396x 
Pass: Batch: 1.446811ms GPU, 0.57s total GPU, 0.57s total wall, 396x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.417041ms GPU, 1.444936ms CPU, 1.32s total GPU, 1.36s total wall, 928x 
Pass: Batch: 1.422508ms GPU, 1.32s total GPU, 1.32s total wall, 928x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.391530ms GPU, 1.419625ms CPU, 0.90s total GPU, 0.93s total wall, 644x 
Pass: Batch: 1.397742ms GPU, 0.90s total GPU, 0.90s total wall, 644x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.502262ms GPU, 2.530192ms CPU, 1.54s total GPU, 1.57s total wall, 616x 
Pass: Batch: 2.502964ms GPU, 1.54s total GPU, 1.54s total wall, 616x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.714594ms GPU, 2.742494ms CPU, 1.79s total GPU, 1.83s total wall, 660x 
Pass: Batch: 2.714304ms GPU, 1.79s total GPU, 1.79s total wall, 660x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.518153ms GPU, 2.546204ms CPU, 1.87s total GPU, 1.91s total wall, 744x 
Pass: Batch: 2.515052ms GPU, 1.87s total GPU, 1.87s total wall, 744x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.515134ms GPU, 2.542998ms CPU, 1.45s total GPU, 1.48s total wall, 576x 
Pass: Batch: 2.517944ms GPU, 1.45s total GPU, 1.45s total wall, 576x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.588765ms GPU, 2.616898ms CPU, 1.42s total GPU, 1.45s total wall, 550x 
Pass: Batch: 2.601398ms GPU, 1.43s total GPU, 1.43s total wall, 550x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.253871ms GPU, 4.281564ms CPU, 1.74s total GPU, 1.77s total wall, 410x 
Pass: Batch: 4.256236ms GPU, 1.75s total GPU, 1.75s total wall, 410x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.377006ms GPU, 2.405173ms CPU, 1.90s total GPU, 1.94s total wall, 800x 
Pass: Batch: 2.385756ms GPU, 1.91s total GPU, 1.91s total wall, 800x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.378115ms GPU, 2.406272ms CPU, 1.42s total GPU, 1.45s total wall, 596x 
Pass: Batch: 2.385279ms GPU, 1.42s total GPU, 1.42s total wall, 596x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.042101ms GPU, 4.070352ms CPU, 1.75s total GPU, 1.77s total wall, 432x 
Pass: Batch: 4.036428ms GPU, 1.74s total GPU, 1.74s total wall, 432x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.336103ms GPU, 5.364059ms CPU, 4.83s total GPU, 4.88s total wall, 906x 
Pass: Batch: 5.338078ms GPU, 4.84s total GPU, 4.84s total wall, 906x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.251657ms GPU, 5.279778ms CPU, 3.68s total GPU, 3.71s total wall, 700x 
Pass: Batch: 5.258164ms GPU, 3.68s total GPU, 3.68s total wall, 700x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.091114ms GPU, 6.119193ms CPU, 2.98s total GPU, 3.01s total wall, 490x 
Pass: Batch: 6.098558ms GPU, 2.99s total GPU, 2.99s total wall, 490x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.602336ms GPU, 4.631267ms CPU, 3.20s total GPU, 3.24s total wall, 696x 
Pass: Batch: 4.606226ms GPU, 3.21s total GPU, 3.21s total wall, 696x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.283131ms GPU, 5.310921ms CPU, 3.17s total GPU, 3.20s total wall, 600x 
Pass: Batch: 5.285469ms GPU, 3.17s total GPU, 3.17s total wall, 600x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.325848ms GPU, 7.354099ms CPU, 3.84s total GPU, 3.87s total wall, 524x 
Pass: Batch: 7.324061ms GPU, 3.84s total GPU, 3.84s total wall, 524x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.741526ms GPU, 1.770399ms CPU, 0.95s total GPU, 0.98s total wall, 546x 
Pass: Batch: 1.746334ms GPU, 0.95s total GPU, 0.95s total wall, 546x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.416127ms GPU, 1.444106ms CPU, 0.85s total GPU, 0.88s total wall, 600x 
Pass: Batch: 1.419866ms GPU, 0.85s total GPU, 0.85s total wall, 600x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.915962ms GPU, 3.943961ms CPU, 3.16s total GPU, 3.20s total wall, 806x 
Pass: Batch: 3.915962ms GPU, 3.16s total GPU, 3.16s total wall, 806x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.820830ms GPU, 3.848668ms CPU, 2.77s total GPU, 2.80s total wall, 724x 
Pass: Batch: 3.822586ms GPU, 2.77s total GPU, 2.77s total wall, 724x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.721507ms GPU, 2.749259ms CPU, 3.07s total GPU, 3.13s total wall, 1128x 
Pass: Batch: 2.726255ms GPU, 3.08s total GPU, 3.08s total wall, 1128x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 14.047022ms GPU, 14.075600ms CPU, 10.56s total GPU, 10.60s total wall, 752x 
Pass: Batch: 14.042658ms GPU, 10.56s total GPU, 10.56s total wall, 752x
```

# Benchmark Results

## bench_add

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 528482304 |    316x |   2.195 ms | 0.12% |   2.167 ms | 0.01% | 243.840G |    316x |   2.165 ms |        0 ULP |
|              DF64_48b | 528482304 |    530x | 720.684 us | 2.12% | 692.567 us | 2.15% | 763.078G |    728x | 707.842 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 528482304 |    672x | 415.946 us | 3.67% | 387.944 us | 3.08% |   1.362T |   1324x | 386.111 us | rel 8.22e-15 |
|              TF72_72b | 528482304 |    582x |   1.552 ms | 1.03% |   1.524 ms | 0.99% | 346.769G |    582x |   1.532 ms | rel 4.54e-15 |
|             uFP64_61b | 528482304 |    340x |   1.280 ms | 1.42% |   1.252 ms | 1.18% | 422.218G |    418x |   1.253 ms | rel 4.54e-15 |
|        uFP64_DualPipe | 528482304 |    562x | 975.017 us | 1.01% | 946.899 us | 0.99% | 558.119G |    562x | 948.660 us |       finite |
|           uFP64_Exact | 528482304 |    678x |   1.695 ms | 0.54% |   1.667 ms | 0.53% | 316.935G |    678x |   1.674 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    616x |   1.713 ms | 0.76% |   1.685 ms | 0.62% | 313.727G |    616x |   1.688 ms |        0 ULP |
|             SoftFloat | 528482304 |    972x |   3.535 ms | 0.59% |   3.508 ms | 0.59% | 150.663G |    972x |   3.509 ms |        0 ULP |
|          Mesa_float64 | 528482304 |   1326x |   4.230 ms | 0.51% |   4.202 ms | 0.51% | 125.769G |   1326x |   4.206 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 396361728 |    896x | 884.343 us | 1.31% | 856.320 us | 1.26% | 462.866G |    896x | 861.828 us |       finite |
|             BFP64_58b | 528482304 |    668x | 153.382 us | 8.81% | 125.485 us | 7.61% |   4.212T |  12357x | 119.537 us |       finite |
|      CCCL_fp64emu_mid | 528482304 |    652x |   2.493 ms | 0.90% |   2.465 ms | 0.90% | 214.383G |    652x |   2.471 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 528482304 |    896x |   4.152 ms | 0.43% |   4.124 ms | 0.43% | 128.145G |    896x |   4.131 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 528482304 |    694x |   1.956 ms | 0.52% |   1.928 ms | 0.49% | 274.107G |    694x |   1.927 ms | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 528482304 |    634x |   2.718 ms | 0.41% |   2.690 ms | 0.41% | 196.449G |    634x |   2.691 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 528482304 |    476x |   2.202 ms | 0.65% |   2.175 ms | 0.64% | 243.027G |    476x |   2.165 ms |        0 ULP |
|              DF64_48b | 528482304 |    578x | 294.161 us | 2.34% | 266.632 us | 2.47% |   1.982T |   1917x | 273.995 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid | 528482304 |    382x | 304.572 us | 3.28% | 276.239 us | 3.51% |   1.913T |   1817x | 281.872 us | rel 1.18e-13 |
|              TF72_72b | 528482304 |   1138x |   1.788 ms | 1.45% |   1.760 ms | 1.46% | 300.216G |   1138x |   1.769 ms | rel 1.33e-15 |
|         TF64_Anchored | 528482304 |    556x | 909.295 us | 1.31% | 881.424 us | 1.30% | 599.578G |    593x | 887.701 us | rel 1.33e-15 |
|         TF64_DualPipe | 346816512 |    666x | 501.529 us | 1.30% | 473.800 us | 1.21% | 731.989G |   1112x | 476.024 us |       finite |
|             uFP64_61b | 528482304 |    486x | 743.707 us | 2.05% | 715.532 us | 1.62% | 738.586G |    732x | 713.333 us | rel 2.22e-15 |
|        uFP64_DualPipe | 528482304 |    886x | 623.660 us | 2.40% | 595.224 us | 1.69% | 887.872G |    886x | 599.719 us |       finite |
|           uFP64_Exact | 528482304 |    996x |   1.463 ms | 0.86% |   1.434 ms | 0.74% | 368.486G |    996x |   1.441 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    862x |   1.487 ms | 0.49% |   1.460 ms | 0.47% | 362.090G |    862x |   1.465 ms |        0 ULP |
|             SoftFloat | 528482304 |    712x |   3.137 ms | 0.45% |   3.109 ms | 0.45% | 169.965G |    712x |   3.114 ms |        0 ULP |
|          Mesa_float64 | 528482304 |   1238x |   3.699 ms | 0.53% |   3.671 ms | 0.52% | 143.975G |   1238x |   3.671 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 396361728 |    738x | 768.064 us | 1.43% | 739.751 us | 1.37% | 535.804G |    738x | 745.046 us |       finite |
|             BFP64_58b | 528482304 |    452x | 542.227 us | 1.93% | 514.801 us | 1.64% |   1.027T |   1007x | 521.191 us |       finite |
|        BFP64_DualPipe | 792723456 |    460x | 642.246 us | 2.29% | 614.198 us | 2.30% |   1.291T |    847x | 610.282 us |       finite |
|      CCCL_fp64emu_mid | 528482304 |    670x |   1.361 ms | 1.00% |   1.332 ms | 0.81% | 396.889G |    670x |   1.336 ms | rel 3.09e-14 |
|     CCCL_fp64emu_high | 528482304 |    444x |   3.312 ms | 0.50% |   3.283 ms | 0.50% | 160.965G |    444x |   3.287 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 528482304 |    370x | 758.376 us | 1.56% | 729.861 us | 0.83% | 724.086G |    703x | 739.581 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high | 528482304 |    390x |   1.499 ms | 1.08% |   1.469 ms | 0.75% | 359.653G |    390x |   1.479 ms | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA A40

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 |  528482304 |    506x |   2.206 ms | 1.18% |   2.178 ms | 1.07% | 242.684G |    506x |   2.165 ms |        0 ULP |
|          DF64_Kouya26_48b |  528482304 |    622x | 648.235 us | 2.77% | 620.192 us | 2.22% | 852.127G |    825x | 636.894 us | rel 6.59e-14 |
|              DF64_Opt_48b |  528482304 |    878x | 609.553 us | 1.32% | 581.958 us | 1.26% | 908.111G |    901x | 585.203 us | rel 8.89e-14 |
|             DF64_Lazy_48b |  528482304 |    534x | 393.292 us | 2.67% | 365.489 us | 2.73% |   1.446T |   1435x | 369.142 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid |  528482304 |    454x | 565.010 us | 1.83% | 537.436 us | 1.82% | 983.340G |    962x | 544.394 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low |  528482304 |    430x | 517.499 us | 1.41% | 489.255 us | 1.22% |   1.080T |   1071x | 494.562 us | rel 4.06e-13 |
|          TF72_Kouya26_72b |  528482304 |    570x |   2.634 ms | 0.79% |   2.605 ms | 0.75% | 202.847G |    570x |   2.616 ms | rel 8.68e-16 |
|                 uFP64_61b |  528482304 |    334x |   1.985 ms | 1.33% |   1.958 ms | 1.33% | 269.973G |    334x |   1.975 ms | rel 1.08e-15 |
|            uFP64_DualPipe |  660602880 |    498x |   1.545 ms | 0.76% |   1.517 ms | 0.72% | 435.427G |    498x |   1.525 ms |       finite |
|               uFP64_Exact |  528482304 |    564x |   2.771 ms | 0.45% |   2.743 ms | 0.44% | 192.692G |    564x |   2.758 ms |        0 ULP |
|        uFP64_Exact_Native |  528482304 |    466x |   2.781 ms | 0.43% |   2.753 ms | 0.42% | 191.947G |    466x |   2.759 ms |        0 ULP |
|                 SoftFloat |  528482304 |   1038x |   5.748 ms | 0.40% |   5.720 ms | 0.40% |  92.396G |   1038x |   5.726 ms |        0 ULP |
|      uFP64_Exact_DualPipe |  528482304 |    666x |   1.432 ms | 0.93% |   1.404 ms | 0.91% | 376.485G |    666x |   1.407 ms |       finite |
|        BFP64_SplitAcc_58b |  528482304 |    382x | 523.446 us | 2.51% | 495.670 us | 1.60% |   1.066T |   1059x | 495.712 us |       finite |
|            BFP64_DualPipe | 1189085184 |    434x |   1.039 ms | 1.66% |   1.011 ms | 1.03% |   1.176T |    517x |   1.013 ms |       finite |
|            TC_FP64_MMA_S8 |  528482304 |    516x | 266.177 us | 4.05% | 238.827 us | 4.43% |   2.213T |   2195x | 230.915 us |       finite |
|             Ozaki2_CRT_S8 | 2113929216 |    334x | 262.595 us | 0.83% | 235.336 us | 0.35% |   8.983T |   4278x | 234.834 us |       finite |
|           Ozaki2_DualPipe | 1085865984 |    308x | 158.935 us | 7.76% | 130.909 us | 4.70% |   8.295T |   3891x | 129.009 us |       finite |
|     TriPipe_TC_BFP_Native | 1321205760 |    362x | 874.100 us | 1.34% | 846.268 us | 1.36% |   1.561T |    612x | 852.708 us |       finite |
|      CCCL_fp64emu_mid_mad |  528482304 |    486x |   4.905 ms | 0.61% |   4.877 ms | 0.61% | 108.373G |    486x |   4.884 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma |  528482304 |    550x |   7.662 ms | 0.58% |   7.634 ms | 0.58% |  69.231G |    550x |   7.645 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad |  528482304 |    406x |   2.780 ms | 0.62% |   2.751 ms | 0.61% | 192.083G |    406x |   2.752 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  528482304 |    656x |   5.432 ms | 0.33% |   5.403 ms | 0.30% |  97.809G |    656x |   5.403 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  528482304 |    586x |   5.432 ms | 0.28% |   5.404 ms | 0.28% |  97.790G |    586x |   5.402 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA A40

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 132120576 |    394x |   4.087 ms | 0.65% |   4.059 ms | 0.64% |  32.551G |    394x |   4.046 ms |        0 ULP |
|  sqrt |          Native_FP64 | 132120576 |    472x |   4.088 ms | 0.18% |   4.061 ms | 0.17% |  32.536G |    472x |   4.058 ms |        0 ULP |
| rsqrt |          Native_FP64 | 132120576 |    426x |   2.647 ms | 0.29% |   2.620 ms | 0.28% |  50.429G |    426x |   2.617 ms |        0 ULP |
|   div |         DF64_Opt_48b | 132120576 |    604x | 181.782 us | 4.39% | 154.953 us | 5.05% | 852.650G |   3191x | 156.781 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 132120576 |    632x | 182.428 us | 5.64% | 155.328 us | 6.33% | 850.589G |   3334x | 157.765 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 132120576 |    440x | 391.312 us | 4.51% | 363.922 us | 3.75% | 363.046G |   1452x | 360.177 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 132120576 |   1072x | 375.704 us | 1.99% | 347.953 us | 1.99% | 379.708G |   1512x | 346.919 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 132120576 |   1158x | 756.726 us | 1.42% | 729.028 us | 1.45% | 181.228G |   1158x | 735.245 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 132120576 |    598x | 493.689 us | 1.38% | 465.649 us | 1.41% | 283.734G |   1115x | 469.751 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 132120576 |    434x | 498.563 us | 0.78% | 471.212 us | 0.64% | 280.384G |   1108x | 473.275 us |        0 ULP |
|   div |       uFP64_DualPipe |  74317824 |   1174x | 409.661 us | 1.78% | 382.137 us | 1.14% | 194.479G |   1343x | 387.057 us |       finite |
|   div |          uFP64_Exact | 132120576 |    486x | 972.332 us | 0.57% | 940.360 us | 0.53% | 140.500G |    553x | 953.488 us |        0 ULP |
|  sqrt |          uFP64_Exact | 132120576 |    656x | 682.702 us | 0.60% | 655.219 us | 0.50% | 201.643G |    793x | 664.707 us |        0 ULP |
| rsqrt |          uFP64_Exact | 132120576 |    452x | 523.351 us | 2.43% | 495.411 us | 1.62% | 266.689G |   1059x | 497.711 us |        0 ULP |
|   div |   uFP64_Exact_Native | 132120576 |    616x | 977.546 us | 0.90% | 946.999 us | 1.03% | 139.515G |    616x | 955.071 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 132120576 |    458x | 682.313 us | 0.82% | 654.716 us | 0.75% | 201.798G |    800x | 663.893 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 132120576 |    404x | 525.455 us | 2.32% | 497.604 us | 2.36% | 265.513G |   1058x | 497.885 us |        0 ULP |
|   div |            SoftFloat | 132120576 |    928x |   1.757 ms | 0.71% |   1.729 ms | 0.71% |  76.412G |    928x |   1.732 ms |        0 ULP |
|  sqrt |            SoftFloat | 132120576 |    710x |   1.401 ms | 0.87% |   1.373 ms | 0.88% |  96.232G |    710x |   1.380 ms |        0 ULP |
|  sqrt |         Mesa_float64 | 132120576 |   1036x |   2.661 ms | 1.25% |   2.633 ms | 1.26% |  50.182G |   1036x |   2.646 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe |  78446592 |    470x | 526.706 us | 1.05% | 498.909 us | 0.94% | 157.236G |   1041x | 506.812 us |       finite |
|   div |    CCCL_fp64emu_high | 132120576 |    396x |   1.842 ms | 0.37% |   1.814 ms | 0.29% |  72.841G |    396x |   1.823 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 132120576 |    544x |   1.786 ms | 0.68% |   1.758 ms | 0.49% |  75.150G |    544x |   1.764 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 132120576 |   1136x |   3.599 ms | 0.61% |   3.570 ms | 0.60% |  37.005G |   1136x |   3.578 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 132120576 |    496x |   1.700 ms | 0.92% |   1.671 ms | 0.78% |  79.048G |    496x |   1.673 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 132120576 |    990x |   1.570 ms | 1.00% |   1.542 ms | 0.90% |  85.672G |    990x |   1.545 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 132120576 |    762x |   3.091 ms | 0.42% |   3.063 ms | 0.41% |  43.133G |    762x |   3.065 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA A40

|  Op   | Domain |       Method       |   Ops    | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU |    Verify    |    SlowPath     |
|-------|--------|--------------------|----------|---------|-----------|-------|-----------|-------|---------|---------|-----------|--------------|-----------------|
|   log | Narrow |        Native_FP64 | 66060288 |    372x |  8.191 ms | 0.56% |  8.163 ms | 0.54% |  8.092G |    372x |  8.148 ms |        0 ULP |               - |
|  log2 | Narrow |        Native_FP64 | 66060288 |    388x |  8.720 ms | 0.03% |  8.692 ms | 0.01% |  7.600G |    388x |  8.690 ms |        0 ULP |               - |
| log10 | Narrow |        Native_FP64 | 66060288 |    416x |  8.721 ms | 0.08% |  8.693 ms | 0.07% |  7.599G |    416x |  8.690 ms |        0 ULP |               - |
| log1p | Narrow |        Native_FP64 | 66060288 |    646x | 14.111 ms | 0.08% | 14.083 ms | 0.07% |  4.691G |    646x | 14.080 ms |        0 ULP |               - |
|   exp | Narrow |        Native_FP64 | 66060288 |    518x |  4.339 ms | 0.18% |  4.312 ms | 0.18% | 15.321G |    518x |  4.309 ms |        0 ULP |               - |
|  exp2 | Narrow |        Native_FP64 | 66060288 |    434x |  4.607 ms | 0.26% |  4.579 ms | 0.25% | 14.426G |    434x |  4.576 ms |        0 ULP |               - |
| expm1 | Narrow |        Native_FP64 | 66060288 |    368x |  5.340 ms | 0.19% |  5.312 ms | 0.19% | 12.437G |    368x |  5.309 ms |        0 ULP |               - |
|   sin | Narrow |        Native_FP64 | 66060288 |    588x |  4.973 ms | 0.07% |  4.942 ms | 0.02% | 13.367G |    588x |  4.940 ms |        0 ULP |               - |
|   cos | Narrow |        Native_FP64 | 66060288 |    494x |  4.960 ms | 0.17% |  4.931 ms | 0.14% | 13.396G |    494x |  4.929 ms |        0 ULP |               - |
|   tan | Narrow |        Native_FP64 | 66060288 |    400x |  6.973 ms | 0.14% |  6.942 ms | 0.13% |  9.516G |    400x |  6.939 ms |        0 ULP |               - |
|  atan | Narrow |        Native_FP64 | 66060288 |    394x |  6.721 ms | 0.27% |  6.692 ms | 0.17% |  9.871G |    394x |  6.689 ms |        0 ULP |               - |
| atan2 | Narrow |        Native_FP64 | 66060288 |    364x | 10.075 ms | 0.03% | 10.047 ms | 0.00% |  6.575G |    364x | 10.045 ms |        0 ULP |               - |
|   pow | Narrow |        Native_FP64 | 66060288 |    436x | 22.684 ms | 0.06% | 22.655 ms | 0.04% |  2.916G |    436x | 22.652 ms |        0 ULP |               - |
|  cbrt | Narrow |        Native_FP64 | 66060288 |    388x |  4.155 ms | 0.16% |  4.128 ms | 0.15% | 16.002G |    388x |  4.125 ms |        0 ULP |               - |
| hypot | Narrow |        Native_FP64 | 66060288 |    394x |  4.015 ms | 0.09% |  3.988 ms | 0.06% | 16.565G |    394x |  3.985 ms |        0 ULP |               - |
|  sinh | Narrow |        Native_FP64 | 66060288 |    310x |  2.684 ms | 0.08% |  2.656 ms | 0.02% | 24.868G |    310x |  2.654 ms |        0 ULP |               - |
|  cosh | Narrow |        Native_FP64 | 66060288 |    334x |  5.859 ms | 0.04% |  5.831 ms | 0.00% | 11.329G |    334x |  5.829 ms |        0 ULP |               - |
|  tanh | Narrow |        Native_FP64 | 66060288 |    542x | 10.056 ms | 0.16% | 10.027 ms | 0.10% |  6.588G |    542x | 10.024 ms |        0 ULP |               - |
|  erfc | Narrow |        Native_FP64 | 66060288 |    432x | 16.594 ms | 0.05% | 16.566 ms | 0.04% |  3.988G |    432x | 16.563 ms |        0 ULP |               - |
|   log |   Wide |        Native_FP64 | 66060288 |    490x |  8.474 ms | 0.14% |  8.443 ms | 0.08% |  7.824G |    490x |  8.440 ms |        0 ULP |               - |
|  log2 |   Wide |        Native_FP64 | 66060288 |    470x |  9.013 ms | 0.12% |  8.985 ms | 0.07% |  7.352G |    470x |  8.983 ms |        0 ULP |               - |
| log10 |   Wide |        Native_FP64 | 66060288 |    466x |  9.014 ms | 0.16% |  8.986 ms | 0.16% |  7.351G |    466x |  8.983 ms |        0 ULP |               - |
| log1p |   Wide |        Native_FP64 | 66060288 |    542x | 14.433 ms | 0.03% | 14.405 ms | 0.03% |  4.586G |    542x | 14.404 ms |        0 ULP |               - |
|   exp |   Wide |        Native_FP64 | 66060288 |    398x |  4.620 ms | 0.25% |  4.592 ms | 0.13% | 14.386G |    398x |  4.590 ms |        0 ULP |               - |
|  exp2 |   Wide |        Native_FP64 | 66060288 |    316x |  4.886 ms | 0.04% |  4.858 ms | 0.00% | 13.598G |    316x |  4.857 ms |        0 ULP |               - |
| expm1 |   Wide |        Native_FP64 | 66060288 |    376x |  6.172 ms | 0.22% |  6.144 ms | 0.20% | 10.751G |    376x |  6.142 ms |        0 ULP |               - |
|   sin |   Wide |        Native_FP64 | 66060288 |    544x |  5.311 ms | 0.26% |  5.283 ms | 0.20% | 12.504G |    544x |  5.281 ms |        0 ULP |               - |
|   cos |   Wide |        Native_FP64 | 66060288 |    620x |  5.311 ms | 0.08% |  5.284 ms | 0.07% | 12.503G |    620x |  5.282 ms |        0 ULP |               - |
|   tan |   Wide |        Native_FP64 | 66060288 |    776x |  9.122 ms | 0.10% |  9.094 ms | 0.10% |  7.264G |    776x |  9.092 ms |        0 ULP |               - |
|  atan |   Wide |        Native_FP64 | 66060288 |    376x |  8.014 ms | 0.04% |  7.987 ms | 0.03% |  8.271G |    376x |  7.985 ms |        0 ULP |               - |
| atan2 |   Wide |        Native_FP64 | 66060288 |    482x | 10.369 ms | 0.11% | 10.341 ms | 0.08% |  6.388G |    482x | 10.339 ms |        0 ULP |               - |
|   pow |   Wide |        Native_FP64 | 66060288 |    468x | 22.976 ms | 0.06% | 22.947 ms | 0.05% |  2.879G |    468x | 22.945 ms |        0 ULP |               - |
|  cbrt |   Wide |        Native_FP64 | 66060288 |    386x |  4.450 ms | 0.24% |  4.422 ms | 0.23% | 14.938G |    386x |  4.420 ms |        0 ULP |               - |
| hypot |   Wide |        Native_FP64 | 66060288 |    362x |  4.301 ms | 0.26% |  4.273 ms | 0.25% | 15.459G |    362x |  4.271 ms |        0 ULP |               - |
|  sinh |   Wide |        Native_FP64 | 66060288 |    430x | 10.781 ms | 0.07% | 10.753 ms | 0.07% |  6.144G |    430x | 10.751 ms |        0 ULP |               - |
|  cosh |   Wide |        Native_FP64 | 66060288 |    426x |  6.145 ms | 0.16% |  6.116 ms | 0.06% | 10.801G |    426x |  6.114 ms |        0 ULP |               - |
|  tanh |   Wide |        Native_FP64 | 66060288 |    384x | 10.358 ms | 0.02% | 10.330 ms | 0.00% |  6.395G |    384x | 10.329 ms |        0 ULP |               - |
|  erfc |   Wide |        Native_FP64 | 66060288 |    344x | 16.886 ms | 0.06% | 16.858 ms | 0.06% |  3.919G |    344x | 16.855 ms |        0 ULP |               - |
|   log | Narrow |        uFP64_Exact | 66060288 |   1456x |  4.288 ms | 1.03% |  4.260 ms | 1.04% | 15.509G |   1456x |  4.294 ms | rel 1.54e-16 |   0.0008% (528) |
|  log2 | Narrow |        uFP64_Exact | 66060288 |    940x |  5.604 ms | 0.27% |  5.576 ms | 0.27% | 11.847G |    940x |  5.584 ms | rel 4.11e-16 |   0.0008% (518) |
| log10 | Narrow |        uFP64_Exact | 66060288 |   1140x |  5.869 ms | 0.23% |  5.841 ms | 0.22% | 11.309G |   1140x |  5.849 ms | rel 3.50e-16 |   0.0007% (474) |
| log1p | Narrow |        uFP64_Exact | 66060288 |   1520x |  9.312 ms | 0.47% |  9.284 ms | 0.47% |  7.115G |   1520x |  9.331 ms | rel 2.87e-16 |  0.0121% (7978) |
|   exp | Narrow |        uFP64_Exact | 66060288 |   1468x |  3.028 ms | 0.79% |  3.000 ms | 0.79% | 22.018G |   1468x |  3.008 ms | rel 2.70e-16 |   0.0008% (531) |
|  exp2 | Narrow |        uFP64_Exact | 66060288 |   1434x |  3.221 ms | 0.75% |  3.192 ms | 0.71% | 20.693G |   1434x |  3.198 ms | rel 3.17e-16 |   0.0008% (531) |
| expm1 | Narrow |        uFP64_Exact | 66060288 |   1574x |  5.892 ms | 0.68% |  5.863 ms | 0.67% | 11.266G |   1574x |  5.875 ms | rel 3.48e-16 |  0.0120% (7929) |
|   sin | Narrow |        uFP64_Exact | 66060288 |   1592x |  7.647 ms | 0.85% |  7.618 ms | 0.84% |  8.671G |   1592x |  7.634 ms | rel 2.38e-16 | 0.0487% (32159) |
|   cos | Narrow |        uFP64_Exact | 66060288 |   1524x |  6.908 ms | 0.69% |  6.879 ms | 0.69% |  9.603G |   1524x |  6.901 ms | rel 2.58e-16 | 0.0492% (32524) |
|   tan | Narrow |        uFP64_Exact | 66060288 |    828x | 18.095 ms | 0.70% | 18.066 ms | 0.70% |  3.657G |    828x | 18.079 ms | rel 2.04e-16 | 0.0972% (64201) |
|  atan | Narrow |        uFP64_Exact | 66060288 |   1219x | 12.285 ms | 0.62% | 12.256 ms | 0.62% |  5.390G |   1219x | 12.267 ms | rel 2.47e-16 |  0.0121% (8016) |
| atan2 | Narrow |        uFP64_Exact | 66060288 |    978x | 15.313 ms | 0.59% | 15.284 ms | 0.60% |  4.322G |    978x | 15.291 ms | rel 3.14e-16 |  0.0121% (7991) |
|   pow | Narrow |        uFP64_Exact | 66060288 |    950x | 15.770 ms | 0.43% | 15.742 ms | 0.42% |  4.196G |    950x | 15.743 ms | rel 2.99e-16 |  0.0062% (4103) |
|  cbrt | Narrow |        uFP64_Exact | 66060288 |   1408x |  5.074 ms | 0.53% |  5.045 ms | 0.53% | 13.093G |   1408x |  5.050 ms |        0 ULP |   0.0008% (518) |
| hypot | Narrow |        uFP64_Exact | 66060288 |   1004x |  5.680 ms | 0.38% |  5.652 ms | 0.38% | 11.688G |   1004x |  5.662 ms | rel 2.59e-16 |   0.0008% (534) |
|  sinh | Narrow |        uFP64_Exact | 66060288 |   1266x | 11.824 ms | 0.52% | 11.795 ms | 0.52% |  5.601G |   1266x | 11.793 ms | rel 4.19e-16 | 0.0487% (32146) |
|  cosh | Narrow |        uFP64_Exact | 66060288 |   1402x |  8.073 ms | 0.49% |  8.045 ms | 0.49% |  8.212G |   1402x |  8.048 ms | rel 3.91e-16 |   0.0015% (986) |
|  tanh | Narrow |        uFP64_Exact | 66060288 |   1310x | 11.433 ms | 0.66% | 11.405 ms | 0.66% |  5.792G |   1310x | 11.422 ms | rel 2.49e-16 | 0.0245% (16152) |
|  erfc | Narrow |        uFP64_Exact | 66060288 |    913x | 16.422 ms | 0.43% | 16.393 ms | 0.43% |  4.030G |    913x | 16.392 ms | rel 2.34e-16 |  0.0029% (1935) |
|   log |   Wide |        uFP64_Exact | 66060288 |   1162x |  7.049 ms | 0.37% |  7.021 ms | 0.36% |  9.409G |   1162x |  7.028 ms |        0 ULP |   0.0008% (525) |
|  log2 |   Wide |        uFP64_Exact | 66060288 |   1230x |  7.174 ms | 0.42% |  7.146 ms | 0.42% |  9.244G |   1230x |  7.148 ms | rel 2.50e-14 |   0.0006% (422) |
| log10 |   Wide |        uFP64_Exact | 66060288 |   1274x |  7.487 ms | 0.45% |  7.459 ms | 0.45% |  8.857G |   1274x |  7.459 ms | rel 2.68e-14 |   0.0010% (669) |
| log1p |   Wide |        uFP64_Exact | 66060288 |   1081x | 13.855 ms | 0.41% | 13.827 ms | 0.41% |  4.778G |   1081x | 13.825 ms |        0 ULP |  0.0119% (7873) |
|   exp |   Wide |        uFP64_Exact | 66060288 |    992x |  3.102 ms | 0.61% |  3.073 ms | 0.57% | 21.495G |    992x |  3.078 ms | rel 1.98e-16 |   0.0007% (475) |
|  exp2 |   Wide |        uFP64_Exact | 66060288 |   1270x |  3.363 ms | 0.64% |  3.335 ms | 0.63% | 19.808G |   1270x |  3.339 ms | rel 2.03e-16 |   0.0007% (475) |
| expm1 |   Wide |        uFP64_Exact | 66060288 |   1580x |  8.037 ms | 0.50% |  8.009 ms | 0.50% |  8.248G |   1580x |  8.010 ms | rel 1.98e-16 |  0.0060% (3987) |
|   sin |   Wide |        uFP64_Exact | 66060288 |   1217x | 12.309 ms | 0.55% | 12.280 ms | 0.55% |  5.379G |   1217x | 12.284 ms | rel 1.32e-15 | 0.0483% (31924) |
|   cos |   Wide |        uFP64_Exact | 66060288 |   1234x | 12.137 ms | 0.43% | 12.109 ms | 0.43% |  5.456G |   1234x | 12.115 ms | rel 2.84e-16 | 0.0498% (32891) |
|   tan |   Wide |        uFP64_Exact | 66060288 |    544x | 27.557 ms | 0.40% | 27.528 ms | 0.40% |  2.400G |    544x | 27.537 ms | rel 2.93e-16 | 0.0985% (65080) |
|  atan |   Wide |        uFP64_Exact | 66060288 |   1006x | 14.888 ms | 0.39% | 14.859 ms | 0.38% |  4.446G |   1006x | 14.862 ms | rel 8.48e-16 |  0.0123% (8096) |
| atan2 |   Wide |        uFP64_Exact | 66060288 |    648x | 23.139 ms | 0.44% | 23.110 ms | 0.44% |  2.859G |    648x | 23.103 ms | rel 6.53e-16 |  0.0120% (7912) |
|   pow |   Wide |        uFP64_Exact | 66060288 |    834x | 17.967 ms | 0.23% | 17.938 ms | 0.23% |  3.683G |    834x | 17.930 ms | rel 3.90e-16 |  0.0063% (4161) |
|  cbrt |   Wide |        uFP64_Exact | 66060288 |   1298x |  5.156 ms | 0.54% |  5.128 ms | 0.54% | 12.882G |   1298x |  5.132 ms |        0 ULP |   0.0008% (524) |
| hypot |   Wide |        uFP64_Exact | 66060288 |   1058x |  5.801 ms | 0.40% |  5.772 ms | 0.39% | 11.444G |   1058x |  5.777 ms | rel 2.24e-16 |   0.0007% (480) |
|  sinh |   Wide |        uFP64_Exact | 66060288 |    882x | 16.995 ms | 0.20% | 16.967 ms | 0.20% |  3.893G |    882x | 16.981 ms | rel 4.23e-16 | 0.0244% (16101) |
|  cosh |   Wide |        uFP64_Exact | 66060288 |   1386x | 10.285 ms | 0.35% | 10.256 ms | 0.33% |  6.441G |   1386x | 10.255 ms | rel 2.10e-16 |   0.0012% (813) |
|  tanh |   Wide |        uFP64_Exact | 66060288 |   1274x | 11.751 ms | 0.40% | 11.722 ms | 0.40% |  5.635G |   1274x | 11.720 ms | rel 6.44e-16 | 0.0239% (15788) |
|  erfc |   Wide |        uFP64_Exact | 66060288 |    242x | 62.205 ms | 0.36% | 62.175 ms | 0.36% |  1.062G |    242x | 62.119 ms | rel 3.59e-16 |  0.0032% (2095) |
|   log | Narrow | uFP64_Exact_Native | 66060288 |   1538x |  4.486 ms | 0.72% |  4.458 ms | 0.72% | 14.819G |   1538x |  4.479 ms | rel 1.54e-16 |   0.0008% (528) |
|  log2 | Narrow | uFP64_Exact_Native | 66060288 |   1172x |  5.832 ms | 0.51% |  5.804 ms | 0.49% | 11.383G |   1172x |  5.808 ms | rel 4.11e-16 |   0.0008% (518) |
| log10 | Narrow | uFP64_Exact_Native | 66060288 |   1128x |  5.976 ms | 0.42% |  5.948 ms | 0.42% | 11.106G |   1128x |  5.953 ms | rel 3.50e-16 |   0.0007% (474) |
| log1p | Narrow | uFP64_Exact_Native | 66060288 |   1630x |  7.015 ms | 0.73% |  6.987 ms | 0.73% |  9.455G |   1630x |  7.001 ms | rel 2.87e-16 |  0.0121% (7978) |
|   exp | Narrow | uFP64_Exact_Native | 66060288 |   1392x |  3.067 ms | 0.76% |  3.038 ms | 0.75% | 21.741G |   1392x |  3.043 ms | rel 2.70e-16 |   0.0008% (531) |
|  exp2 | Narrow | uFP64_Exact_Native | 66060288 |   1234x |  3.251 ms | 0.54% |  3.223 ms | 0.53% | 20.498G |   1234x |  3.224 ms | rel 3.17e-16 |   0.0008% (531) |
| expm1 | Narrow | uFP64_Exact_Native | 66060288 |   1514x |  5.927 ms | 0.68% |  5.899 ms | 0.68% | 11.199G |   1514x |  5.906 ms | rel 3.48e-16 |  0.0120% (7929) |
|   sin | Narrow | uFP64_Exact_Native | 66060288 |   1768x |  7.742 ms | 0.83% |  7.713 ms | 0.83% |  8.565G |   1768x |  7.723 ms | rel 2.38e-16 | 0.0487% (32159) |
|   cos | Narrow | uFP64_Exact_Native | 66060288 |   1514x |  6.677 ms | 0.78% |  6.649 ms | 0.78% |  9.936G |   1514x |  6.663 ms | rel 2.58e-16 | 0.0492% (32524) |
|   tan | Narrow | uFP64_Exact_Native | 66060288 |    839x | 17.862 ms | 0.69% | 17.833 ms | 0.69% |  3.704G |    839x | 17.855 ms | rel 2.04e-16 | 0.0972% (64201) |
|  atan | Narrow | uFP64_Exact_Native | 66060288 |   1215x | 12.330 ms | 0.59% | 12.301 ms | 0.58% |  5.371G |   1215x | 12.308 ms | rel 2.47e-16 |  0.0121% (8016) |
| atan2 | Narrow | uFP64_Exact_Native | 66060288 |    976x | 15.348 ms | 0.54% | 15.319 ms | 0.54% |  4.312G |    976x | 15.324 ms | rel 3.14e-16 |  0.0121% (7991) |
|   pow | Narrow | uFP64_Exact_Native | 66060288 |    949x | 15.789 ms | 0.41% | 15.761 ms | 0.41% |  4.191G |    949x | 15.762 ms | rel 2.99e-16 |  0.0062% (4103) |
|  cbrt | Narrow | uFP64_Exact_Native | 66060288 |   1310x |  5.102 ms | 0.57% |  5.074 ms | 0.57% | 13.020G |   1310x |  5.080 ms |        0 ULP |   0.0008% (518) |
| hypot | Narrow | uFP64_Exact_Native | 66060288 |   1232x |  5.691 ms | 0.44% |  5.662 ms | 0.42% | 11.667G |   1232x |  5.672 ms | rel 2.59e-16 |   0.0008% (534) |
|  sinh | Narrow | uFP64_Exact_Native | 66060288 |   1267x | 11.822 ms | 0.43% | 11.794 ms | 0.43% |  5.601G |   1267x | 11.805 ms | rel 4.19e-16 | 0.0487% (32146) |
|  cosh | Narrow | uFP64_Exact_Native | 66060288 |   1410x |  8.045 ms | 0.62% |  8.017 ms | 0.62% |  8.240G |   1410x |  8.018 ms | rel 3.91e-16 |   0.0015% (986) |
|  tanh | Narrow | uFP64_Exact_Native | 66060288 |   1306x | 11.461 ms | 0.66% | 11.432 ms | 0.66% |  5.778G |   1306x | 11.437 ms | rel 2.49e-16 | 0.0245% (16152) |
|  erfc | Narrow | uFP64_Exact_Native | 66060288 |   1207x | 12.406 ms | 0.66% | 12.377 ms | 0.66% |  5.337G |   1207x | 12.383 ms | rel 2.34e-16 |  0.0029% (1935) |
|   log |   Wide | uFP64_Exact_Native | 66060288 |   1106x |  7.055 ms | 0.40% |  7.027 ms | 0.39% |  9.401G |   1106x |  7.030 ms |        0 ULP |   0.0008% (525) |
|  log2 |   Wide | uFP64_Exact_Native | 66060288 |   1068x |  7.117 ms | 0.35% |  7.089 ms | 0.35% |  9.319G |   1068x |  7.090 ms | rel 2.50e-14 |   0.0006% (422) |
| log10 |   Wide | uFP64_Exact_Native | 66060288 |   1348x |  7.454 ms | 0.44% |  7.426 ms | 0.44% |  8.896G |   1348x |  7.427 ms | rel 2.68e-14 |   0.0010% (669) |
| log1p |   Wide | uFP64_Exact_Native | 66060288 |   1078x | 13.899 ms | 0.21% | 13.871 ms | 0.21% |  4.763G |   1078x | 13.866 ms |        0 ULP |  0.0119% (7873) |
|   exp |   Wide | uFP64_Exact_Native | 66060288 |   1118x |  3.102 ms | 0.56% |  3.074 ms | 0.56% | 21.490G |   1118x |  3.082 ms | rel 1.98e-16 |   0.0007% (475) |
|  exp2 |   Wide | uFP64_Exact_Native | 66060288 |   1374x |  3.362 ms | 0.63% |  3.334 ms | 0.61% | 19.814G |   1374x |  3.341 ms | rel 2.03e-16 |   0.0007% (475) |
| expm1 |   Wide | uFP64_Exact_Native | 66060288 |   1498x |  8.025 ms | 0.50% |  7.997 ms | 0.50% |  8.261G |   1498x |  7.999 ms | rel 1.98e-16 |  0.0060% (3987) |
|   sin |   Wide | uFP64_Exact_Native | 66060288 |   1216x | 12.318 ms | 0.57% | 12.289 ms | 0.57% |  5.376G |   1216x | 12.287 ms | rel 1.32e-15 | 0.0483% (31924) |
|   cos |   Wide | uFP64_Exact_Native | 66060288 |   1232x | 12.159 ms | 0.38% | 12.130 ms | 0.38% |  5.446G |   1232x | 12.127 ms | rel 2.84e-16 | 0.0498% (32891) |
|   tan |   Wide | uFP64_Exact_Native | 66060288 |    547x | 27.397 ms | 0.38% | 27.368 ms | 0.38% |  2.414G |    547x | 27.366 ms | rel 2.93e-16 | 0.0985% (65080) |
|  atan |   Wide | uFP64_Exact_Native | 66060288 |   1008x | 14.858 ms | 0.46% | 14.829 ms | 0.45% |  4.455G |   1008x | 14.833 ms | rel 8.48e-16 |  0.0123% (8096) |
| atan2 |   Wide | uFP64_Exact_Native | 66060288 |    841x | 17.830 ms | 0.54% | 17.801 ms | 0.54% |  3.711G |    841x | 17.812 ms | rel 6.53e-16 |  0.0120% (7912) |
|   pow |   Wide | uFP64_Exact_Native | 66060288 |    838x | 17.880 ms | 0.23% | 17.852 ms | 0.23% |  3.701G |    838x | 17.850 ms | rel 3.90e-16 |  0.0063% (4161) |
|  cbrt |   Wide | uFP64_Exact_Native | 66060288 |   1226x |  5.148 ms | 0.42% |  5.120 ms | 0.42% | 12.903G |   1226x |  5.127 ms |        0 ULP |   0.0008% (524) |
| hypot |   Wide | uFP64_Exact_Native | 66060288 |    996x |  5.789 ms | 0.33% |  5.761 ms | 0.33% | 11.467G |    996x |  5.769 ms | rel 2.24e-16 |   0.0007% (480) |
|  sinh |   Wide | uFP64_Exact_Native | 66060288 |    883x | 16.975 ms | 0.23% | 16.946 ms | 0.22% |  3.898G |    883x | 16.940 ms | rel 4.23e-16 | 0.0244% (16101) |
|  cosh |   Wide | uFP64_Exact_Native | 66060288 |   1456x | 10.280 ms | 0.43% | 10.252 ms | 0.43% |  6.444G |   1456x | 10.258 ms | rel 2.10e-16 |   0.0012% (813) |
|  tanh |   Wide | uFP64_Exact_Native | 66060288 |   1279x | 11.704 ms | 0.52% | 11.676 ms | 0.52% |  5.658G |   1279x | 11.682 ms | rel 6.44e-16 | 0.0239% (15788) |
|  erfc |   Wide | uFP64_Exact_Native | 66060288 |    243x | 61.903 ms | 0.32% | 61.874 ms | 0.32% |  1.068G |    243x | 61.866 ms | rel 3.59e-16 |  0.0032% (2095) |
|   log | Narrow |         uFP64_Fast | 66060288 |    538x |  2.342 ms | 0.92% |  2.314 ms | 0.93% | 28.542G |    538x |  2.324 ms | rel 5.82e-16 |               - |
|  log2 | Narrow |         uFP64_Fast | 66060288 |    556x |  2.345 ms | 0.64% |  2.317 ms | 0.62% | 28.509G |    556x |  2.327 ms | rel 4.39e-16 |               - |
| log10 | Narrow |         uFP64_Fast | 66060288 |    630x |  2.439 ms | 0.56% |  2.411 ms | 0.55% | 27.398G |    630x |  2.424 ms | rel 5.03e-16 |               - |
| log1p | Narrow |         uFP64_Fast | 66060288 |    592x |  2.452 ms | 0.62% |  2.424 ms | 0.52% | 27.254G |    592x |  2.429 ms | rel 4.24e-16 |               - |
|   exp | Narrow |         uFP64_Fast | 66060288 |    776x |  2.203 ms | 0.48% |  2.175 ms | 0.46% | 30.370G |    776x |  2.180 ms | rel 4.06e-16 |               - |
|  exp2 | Narrow |         uFP64_Fast | 66060288 |    720x |  2.215 ms | 0.55% |  2.187 ms | 0.44% | 30.202G |    720x |  2.195 ms | rel 4.76e-16 |               - |
| expm1 | Narrow |         uFP64_Fast | 66060288 |    722x |  2.282 ms | 0.74% |  2.254 ms | 0.68% | 29.311G |    722x |  2.263 ms | rel 3.54e-16 |               - |
|   sin | Narrow |         uFP64_Fast | 66060288 |    626x |  1.889 ms | 0.65% |  1.861 ms | 0.65% | 35.489G |    626x |  1.870 ms | rel 4.55e-16 |               - |
|   cos | Narrow |         uFP64_Fast | 66060288 |    618x |  1.877 ms | 0.73% |  1.848 ms | 0.58% | 35.739G |    618x |  1.854 ms | rel 3.85e-16 |               - |
|   tan | Narrow |         uFP64_Fast | 66060288 |    598x |  3.014 ms | 0.48% |  2.986 ms | 0.39% | 22.123G |    598x |  2.993 ms | rel 6.03e-16 |               - |
|  atan | Narrow |         uFP64_Fast | 66060288 |    740x |  4.392 ms | 0.55% |  4.364 ms | 0.55% | 15.136G |    740x |  4.366 ms | rel 4.92e-16 |               - |
| atan2 | Narrow |         uFP64_Fast | 66060288 |    522x |  3.766 ms | 0.59% |  3.738 ms | 0.59% | 17.671G |    522x |  3.744 ms | rel 4.69e-16 |               - |
|   pow | Narrow |         uFP64_Fast | 66060288 |    716x |  6.660 ms | 0.56% |  6.631 ms | 0.54% |  9.962G |    716x |  6.646 ms | rel 3.01e-16 |               - |
|  cbrt | Narrow |         uFP64_Fast | 66060288 |    834x |  1.656 ms | 0.68% |  1.628 ms | 0.67% | 40.576G |    834x |  1.635 ms | rel 4.31e-16 |               - |
| hypot | Narrow |         uFP64_Fast | 66060288 |    396x |  1.472 ms | 0.45% |  1.442 ms | 0.29% | 45.802G |    396x |  1.447 ms | rel 5.15e-16 |               - |
|  sinh | Narrow |         uFP64_Fast | 66060288 |    928x |  1.445 ms | 0.76% |  1.417 ms | 0.72% | 46.618G |    928x |  1.423 ms | rel 4.40e-16 |               - |
|  cosh | Narrow |         uFP64_Fast | 66060288 |    644x |  1.420 ms | 0.69% |  1.392 ms | 0.39% | 47.473G |    644x |  1.398 ms | rel 3.94e-16 |               - |
|  tanh | Narrow |         uFP64_Fast | 66060288 |    616x |  2.530 ms | 0.77% |  2.502 ms | 0.78% | 26.400G |    616x |  2.503 ms | rel 3.70e-16 |               - |
|  erfc | Narrow |         uFP64_Fast | 66060288 |    660x |  2.742 ms | 0.69% |  2.715 ms | 0.69% | 24.335G |    660x |  2.714 ms | rel 3.55e-16 |               - |
|   log |   Wide |         uFP64_Fast | 66060288 |    744x |  2.546 ms | 1.01% |  2.518 ms | 1.02% | 26.234G |    744x |  2.515 ms | rel 2.13e-14 |               - |
|  log2 |   Wide |         uFP64_Fast | 66060288 |    576x |  2.543 ms | 1.00% |  2.515 ms | 1.01% | 26.265G |    576x |  2.518 ms | rel 2.36e-14 |               - |
| log10 |   Wide |         uFP64_Fast | 66060288 |    550x |  2.617 ms | 0.84% |  2.589 ms | 0.84% | 25.518G |    550x |  2.601 ms | rel 2.22e-14 |               - |
| log1p |   Wide |         uFP64_Fast | 66060288 |    410x |  4.282 ms | 0.37% |  4.254 ms | 0.36% | 15.529G |    410x |  4.256 ms | rel 4.58e-15 |               - |
|   exp |   Wide |         uFP64_Fast | 66060288 |    800x |  2.405 ms | 0.69% |  2.377 ms | 0.63% | 27.791G |    800x |  2.386 ms | rel 1.69e-13 |               - |
|  exp2 |   Wide |         uFP64_Fast | 66060288 |    596x |  2.406 ms | 0.54% |  2.378 ms | 0.53% | 27.778G |    596x |  2.385 ms | rel 1.16e-13 |               - |
| expm1 |   Wide |         uFP64_Fast | 66060288 |    432x |  4.070 ms | 0.48% |  4.042 ms | 0.42% | 16.343G |    432x |  4.036 ms | rel 1.69e-13 |               - |
|   sin |   Wide |         uFP64_Fast | 66060288 |    906x |  5.364 ms | 0.54% |  5.336 ms | 0.54% | 12.380G |    906x |  5.338 ms | rel 1.15e-08 |               - |
|   cos |   Wide |         uFP64_Fast | 66060288 |    700x |  5.280 ms | 0.40% |  5.252 ms | 0.40% | 12.579G |    700x |  5.258 ms | rel 2.22e-09 |               - |
|   tan |   Wide |         uFP64_Fast | 66060288 |    490x |  6.119 ms | 0.27% |  6.091 ms | 0.27% | 10.845G |    490x |  6.099 ms | rel 6.86e-07 |               - |
|  atan |   Wide |         uFP64_Fast | 66060288 |    696x |  4.631 ms | 0.50% |  4.602 ms | 0.44% | 14.354G |    696x |  4.606 ms | rel 1.08e-15 |               - |
| atan2 |   Wide |         uFP64_Fast | 66060288 |    600x |  5.311 ms | 0.42% |  5.283 ms | 0.42% | 12.504G |    600x |  5.285 ms | rel 1.44e-15 |               - |
|   pow |   Wide |         uFP64_Fast | 66060288 |    524x |  7.354 ms | 0.45% |  7.326 ms | 0.44% |  9.017G |    524x |  7.324 ms | rel 5.84e-16 |               - |
|  cbrt |   Wide |         uFP64_Fast | 66060288 |    546x |  1.770 ms | 0.98% |  1.742 ms | 0.74% | 37.932G |    546x |  1.746 ms | rel 2.90e-15 |               - |
| hypot |   Wide |         uFP64_Fast | 66060288 |    600x |  1.444 ms | 0.67% |  1.416 ms | 0.65% | 46.649G |    600x |  1.420 ms | rel 4.49e-16 |               - |
|  sinh |   Wide |         uFP64_Fast | 66060288 |    806x |  3.944 ms | 0.59% |  3.916 ms | 0.58% | 16.869G |    806x |  3.916 ms | rel 1.73e-12 |               - |
|  cosh |   Wide |         uFP64_Fast | 66060288 |    724x |  3.849 ms | 0.49% |  3.821 ms | 0.49% | 17.290G |    724x |  3.823 ms | rel 1.08e-13 |               - |
|  tanh |   Wide |         uFP64_Fast | 66060288 |   1128x |  2.749 ms | 0.61% |  2.722 ms | 0.62% | 24.273G |   1128x |  2.726 ms | rel 1.29e-15 |               - |
|  erfc |   Wide |         uFP64_Fast | 66060288 |    752x | 14.076 ms | 0.11% | 14.047 ms | 0.10% |  4.703G |    752x | 14.043 ms | rel 3.59e-16 |               - |
