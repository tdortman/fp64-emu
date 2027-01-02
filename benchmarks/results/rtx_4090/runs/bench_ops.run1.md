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
Run:  [1/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.491968ms GPU, 1.519633ms CPU, 0.01s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.375474ms GPU, 1.45s total GPU, 1.45s total wall, 1053x
Run:  [2/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.402021ms GPU, 0.425998ms CPU, 0.20s total GPU, 0.25s total wall, 494x 
Pass: Batch: 0.410053ms GPU, 0.53s total GPU, 0.53s total wall, 1291x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.231312ms GPU, 0.255211ms CPU, 0.12s total GPU, 0.18s total wall, 534x 
Pass: Batch: 0.231507ms GPU, 0.52s total GPU, 0.52s total wall, 2264x
Run:  [4/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.901847ms GPU, 0.926648ms CPU, 0.56s total GPU, 0.62s total wall, 616x 
Pass: Batch: 0.919296ms GPU, 0.57s total GPU, 0.57s total wall, 616x
Run:  [5/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.782053ms GPU, 0.806516ms CPU, 0.51s total GPU, 0.59s total wall, 656x 
Pass: Batch: 0.775354ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [6/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.583151ms GPU, 0.607220ms CPU, 0.19s total GPU, 0.22s total wall, 320x 
Pass: Batch: 0.583131ms GPU, 0.52s total GPU, 0.52s total wall, 893x
Run:  [7/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.990159ms GPU, 1.013708ms CPU, 0.38s total GPU, 0.43s total wall, 388x 
Pass: Batch: 1.006306ms GPU, 0.53s total GPU, 0.53s total wall, 529x
Run:  [8/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.006799ms GPU, 1.030562ms CPU, 0.41s total GPU, 0.46s total wall, 410x 
Pass: Batch: 1.014560ms GPU, 0.53s total GPU, 0.53s total wall, 522x
Run:  [9/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.190270ms GPU, 2.215054ms CPU, 0.78s total GPU, 0.82s total wall, 356x 
Pass: Batch: 2.179806ms GPU, 0.78s total GPU, 0.78s total wall, 356x
Run:  [10/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.657979ms GPU, 2.683310ms CPU, 1.77s total GPU, 1.84s total wall, 666x 
Pass: Batch: 2.656221ms GPU, 1.77s total GPU, 1.77s total wall, 666x
Run:  [11/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.508393ms GPU, 0.532448ms CPU, 0.37s total GPU, 0.45s total wall, 730x 
Pass: Batch: 0.515205ms GPU, 0.53s total GPU, 0.53s total wall, 1021x
Run:  [12/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.078433ms GPU, 0.102843ms CPU, 0.05s total GPU, 0.12s total wall, 642x 
Pass: Batch: 0.075397ms GPU, 1.45s total GPU, 1.45s total wall, 19272x
Run:  [13/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.478530ms GPU, 1.503332ms CPU, 0.79s total GPU, 0.84s total wall, 532x 
Pass: Batch: 1.477682ms GPU, 0.79s total GPU, 0.79s total wall, 532x
Run:  [14/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.423881ms GPU, 2.448818ms CPU, 1.27s total GPU, 1.33s total wall, 524x 
Pass: Batch: 2.422604ms GPU, 1.27s total GPU, 1.27s total wall, 524x
Run:  [15/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.190013ms GPU, 1.214176ms CPU, 0.46s total GPU, 0.51s total wall, 390x 
Pass: Batch: 1.188189ms GPU, 0.52s total GPU, 0.52s total wall, 440x
Run:  [16/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.653847ms GPU, 1.677808ms CPU, 0.58s total GPU, 0.61s total wall, 348x 
Pass: Batch: 1.652104ms GPU, 0.57s total GPU, 0.57s total wall, 348x
Run:  [17/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.362979ms GPU, 1.388093ms CPU, 0.51s total GPU, 0.55s total wall, 376x 
Pass: Batch: 1.360468ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [18/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.162304ms GPU, 0.186727ms CPU, 0.07s total GPU, 0.12s total wall, 428x 
Pass: Batch: 0.162969ms GPU, 0.52s total GPU, 0.52s total wall, 3172x
Run:  [19/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.165065ms GPU, 0.188549ms CPU, 0.12s total GPU, 0.20s total wall, 730x 
Pass: Batch: 0.167777ms GPU, 0.53s total GPU, 0.53s total wall, 3175x
Run:  [20/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.042940ms GPU, 1.067523ms CPU, 0.53s total GPU, 0.59s total wall, 512x 
Pass: Batch: 1.051860ms GPU, 0.54s total GPU, 0.54s total wall, 512x
Run:  [21/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.527233ms GPU, 0.551659ms CPU, 0.20s total GPU, 0.24s total wall, 382x 
Pass: Batch: 0.533931ms GPU, 0.53s total GPU, 0.53s total wall, 996x
Run:  [22/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.280866ms GPU, 0.304951ms CPU, 0.16s total GPU, 0.22s total wall, 566x 
Pass: Batch: 0.287570ms GPU, 0.53s total GPU, 0.53s total wall, 1850x
Run:  [23/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.432375ms GPU, 0.457249ms CPU, 0.23s total GPU, 0.28s total wall, 524x 
Pass: Batch: 0.431472ms GPU, 0.53s total GPU, 0.53s total wall, 1220x
Run:  [24/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.359727ms GPU, 0.383918ms CPU, 0.18s total GPU, 0.23s total wall, 488x 
Pass: Batch: 0.359770ms GPU, 0.52s total GPU, 0.52s total wall, 1447x
Run:  [25/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.859125ms GPU, 0.892472ms CPU, 0.33s total GPU, 0.37s total wall, 382x 
Pass: Batch: 0.856980ms GPU, 0.52s total GPU, 0.52s total wall, 609x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.875886ms GPU, 0.903301ms CPU, 0.28s total GPU, 0.31s total wall, 314x 
Pass: Batch: 0.874100ms GPU, 0.52s total GPU, 0.52s total wall, 597x
Run:  [27/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.869767ms GPU, 1.901817ms CPU, 0.89s total GPU, 0.94s total wall, 474x 
Pass: Batch: 1.867648ms GPU, 0.89s total GPU, 0.89s total wall, 474x
Run:  [28/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.225652ms GPU, 2.249520ms CPU, 0.95s total GPU, 1.00s total wall, 428x 
Pass: Batch: 2.224027ms GPU, 0.95s total GPU, 0.95s total wall, 428x
Run:  [29/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.438164ms GPU, 0.461833ms CPU, 0.22s total GPU, 0.28s total wall, 508x 
Pass: Batch: 0.443138ms GPU, 0.53s total GPU, 0.53s total wall, 1195x
Run:  [30/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.306807ms GPU, 0.332596ms CPU, 0.21s total GPU, 0.29s total wall, 700x 
Pass: Batch: 0.309970ms GPU, 0.53s total GPU, 0.53s total wall, 1701x
Run:  [31/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.382449ms GPU, 0.411829ms CPU, 0.19s total GPU, 0.25s total wall, 500x 
Pass: Batch: 0.377685ms GPU, 0.52s total GPU, 0.52s total wall, 1370x
Run:  [32/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.798921ms GPU, 0.824167ms CPU, 0.26s total GPU, 0.30s total wall, 328x 
Pass: Batch: 0.810681ms GPU, 0.53s total GPU, 0.53s total wall, 654x
Run:  [33/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.992613ms GPU, 2.017659ms CPU, 0.67s total GPU, 0.71s total wall, 336x 
Pass: Batch: 1.987575ms GPU, 0.67s total GPU, 0.67s total wall, 336x
Run:  [34/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.433873ms GPU, 0.459978ms CPU, 0.20s total GPU, 0.24s total wall, 450x 
Pass: Batch: 0.440861ms GPU, 0.53s total GPU, 0.53s total wall, 1200x
Run:  [35/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.881336ms GPU, 0.910203ms CPU, 0.38s total GPU, 0.43s total wall, 428x 
Pass: Batch: 0.889679ms GPU, 0.53s total GPU, 0.53s total wall, 597x
Run:  [36/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.369248ms GPU, 1.394859ms CPU, 0.52s total GPU, 0.56s total wall, 380x 
Pass: Batch: 1.361000ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [37/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.363804ms GPU, 0.388231ms CPU, 0.20s total GPU, 0.26s total wall, 550x 
Pass: Batch: 0.371922ms GPU, 0.54s total GPU, 0.54s total wall, 1456x
Run:  [38/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.341182ms GPU, 0.365394ms CPU, 0.13s total GPU, 0.17s total wall, 388x 
Pass: Batch: 0.350639ms GPU, 0.53s total GPU, 0.53s total wall, 1520x
Run:  [39/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.216571ms GPU, 0.243036ms CPU, 0.12s total GPU, 0.19s total wall, 572x 
Pass: Batch: 0.219144ms GPU, 0.53s total GPU, 0.53s total wall, 2413x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.318205ms GPU, 0.343369ms CPU, 0.20s total GPU, 0.27s total wall, 632x 
Pass: Batch: 0.324771ms GPU, 0.53s total GPU, 0.53s total wall, 1637x
Run:  [41/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.292100ms GPU, 0.317083ms CPU, 0.11s total GPU, 0.15s total wall, 386x 
Pass: Batch: 0.296611ms GPU, 0.53s total GPU, 0.53s total wall, 1778x
Run:  [42/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.551768ms GPU, 1.577060ms CPU, 0.88s total GPU, 0.95s total wall, 568x 
Pass: Batch: 1.570318ms GPU, 0.89s total GPU, 0.89s total wall, 568x
Run:  [43/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.202417ms GPU, 1.227170ms CPU, 0.55s total GPU, 0.60s total wall, 454x 
Pass: Batch: 1.194431ms GPU, 0.54s total GPU, 0.54s total wall, 454x
Run:  [44/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.914123ms GPU, 0.938850ms CPU, 0.44s total GPU, 0.49s total wall, 482x 
Pass: Batch: 0.925780ms GPU, 0.53s total GPU, 0.53s total wall, 573x
Run:  [45/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.650995ms GPU, 1.675023ms CPU, 0.74s total GPU, 0.78s total wall, 446x 
Pass: Batch: 1.667387ms GPU, 0.74s total GPU, 0.74s total wall, 446x
Run:  [46/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.667122ms GPU, 1.691671ms CPU, 0.58s total GPU, 0.62s total wall, 348x 
Pass: Batch: 1.677680ms GPU, 0.58s total GPU, 0.58s total wall, 348x
Run:  [47/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.535373ms GPU, 3.560148ms CPU, 1.47s total GPU, 1.52s total wall, 416x 
Pass: Batch: 3.531375ms GPU, 1.47s total GPU, 1.47s total wall, 416x
Run:  [48/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.832046ms GPU, 0.857271ms CPU, 0.32s total GPU, 0.36s total wall, 384x 
Pass: Batch: 0.841310ms GPU, 0.53s total GPU, 0.53s total wall, 627x
Run:  [49/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.303171ms GPU, 0.327369ms CPU, 0.16s total GPU, 0.22s total wall, 532x 
Pass: Batch: 0.299800ms GPU, 0.52s total GPU, 0.52s total wall, 1724x
Run:  [50/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.611700ms GPU, 0.637719ms CPU, 0.20s total GPU, 0.24s total wall, 330x 
Pass: Batch: 0.610122ms GPU, 0.52s total GPU, 0.52s total wall, 853x
Run:  [51/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.148058ms GPU, 0.172269ms CPU, 0.08s total GPU, 0.15s total wall, 572x 
Pass: Batch: 0.145339ms GPU, 0.50s total GPU, 0.50s total wall, 3472x
Run:  [52/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.148277ms GPU, 0.172510ms CPU, 0.07s total GPU, 0.12s total wall, 456x 
Pass: Batch: 0.146596ms GPU, 0.51s total GPU, 0.51s total wall, 3449x
Run:  [53/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.082088ms GPU, 0.105833ms CPU, 0.03s total GPU, 0.07s total wall, 368x 
Pass: Batch: 0.080219ms GPU, 1.46s total GPU, 1.46s total wall, 18171x
Run:  [54/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.520855ms GPU, 0.545328ms CPU, 0.16s total GPU, 0.20s total wall, 316x 
Pass: Batch: 0.519124ms GPU, 0.52s total GPU, 0.52s total wall, 1003x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.960160ms GPU, 2.985094ms CPU, 1.22s total GPU, 1.26s total wall, 412x 
Pass: Batch: 2.960327ms GPU, 1.22s total GPU, 1.22s total wall, 412x
Run:  [56/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.623636ms GPU, 4.648472ms CPU, 1.66s total GPU, 1.69s total wall, 358x 
Pass: Batch: 4.621981ms GPU, 1.65s total GPU, 1.65s total wall, 358x
Run:  [57/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.667695ms GPU, 1.691620ms CPU, 1.08s total GPU, 1.16s total wall, 650x 
Pass: Batch: 1.666253ms GPU, 1.08s total GPU, 1.08s total wall, 650x
Run:  [58/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.253509ms GPU, 3.278528ms CPU, 1.56s total GPU, 1.61s total wall, 480x 
Pass: Batch: 3.267544ms GPU, 1.57s total GPU, 1.57s total wall, 480x
Run:  [59/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.260114ms GPU, 3.285352ms CPU, 1.26s total GPU, 1.30s total wall, 386x 
Pass: Batch: 3.261270ms GPU, 1.26s total GPU, 1.26s total wall, 386x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.549086ms GPU, 2.574120ms CPU, 0.90s total GPU, 0.94s total wall, 354x 
Pass: Batch: 2.542120ms GPU, 0.90s total GPU, 0.90s total wall, 354x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.552408ms GPU, 2.578391ms CPU, 0.89s total GPU, 0.93s total wall, 348x 
Pass: Batch: 2.551128ms GPU, 0.89s total GPU, 0.89s total wall, 348x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.646903ms GPU, 1.671617ms CPU, 0.73s total GPU, 0.78s total wall, 444x 
Pass: Batch: 1.645568ms GPU, 0.73s total GPU, 0.73s total wall, 444x
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.092507ms GPU, 0.116195ms CPU, 0.04s total GPU, 0.08s total wall, 386x 
Pass: Batch: 0.094243ms GPU, 0.51s total GPU, 0.51s total wall, 5412x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.093094ms GPU, 0.116935ms CPU, 0.06s total GPU, 0.13s total wall, 634x 
Pass: Batch: 0.094409ms GPU, 0.52s total GPU, 0.52s total wall, 5526x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.225637ms GPU, 0.249709ms CPU, 0.13s total GPU, 0.20s total wall, 588x 
Pass: Batch: 0.219111ms GPU, 0.51s total GPU, 0.51s total wall, 2328x
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.212038ms GPU, 0.238507ms CPU, 0.07s total GPU, 0.11s total wall, 330x 
Pass: Batch: 0.211417ms GPU, 0.52s total GPU, 0.52s total wall, 2436x
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.449502ms GPU, 0.473278ms CPU, 0.23s total GPU, 0.28s total wall, 502x 
Pass: Batch: 0.449949ms GPU, 0.53s total GPU, 0.53s total wall, 1168x
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.285184ms GPU, 0.309113ms CPU, 0.20s total GPU, 0.28s total wall, 696x 
Pass: Batch: 0.285622ms GPU, 0.52s total GPU, 0.52s total wall, 1829x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.288219ms GPU, 0.313009ms CPU, 0.18s total GPU, 0.25s total wall, 634x 
Pass: Batch: 0.287147ms GPU, 0.52s total GPU, 0.52s total wall, 1821x
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.236544ms GPU, 0.264319ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.234801ms GPU, 0.51s total GPU, 0.51s total wall, 2177x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.574360ms GPU, 0.598354ms CPU, 0.26s total GPU, 0.31s total wall, 454x 
Pass: Batch: 0.576611ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.397430ms GPU, 0.421281ms CPU, 0.14s total GPU, 0.17s total wall, 342x 
Pass: Batch: 0.403336ms GPU, 0.53s total GPU, 0.53s total wall, 1308x
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.304588ms GPU, 0.328760ms CPU, 0.14s total GPU, 0.19s total wall, 464x 
Pass: Batch: 0.303896ms GPU, 0.52s total GPU, 0.52s total wall, 1696x
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.576701ms GPU, 0.602103ms CPU, 0.22s total GPU, 0.26s total wall, 374x 
Pass: Batch: 0.575334ms GPU, 0.52s total GPU, 0.52s total wall, 906x
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.397610ms GPU, 0.421621ms CPU, 0.14s total GPU, 0.17s total wall, 346x 
Pass: Batch: 0.403540ms GPU, 0.53s total GPU, 0.53s total wall, 1311x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.304859ms GPU, 0.328805ms CPU, 0.17s total GPU, 0.24s total wall, 574x 
Pass: Batch: 0.301672ms GPU, 0.52s total GPU, 0.52s total wall, 1713x
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.075802ms GPU, 1.099995ms CPU, 0.43s total GPU, 0.47s total wall, 396x 
Pass: Batch: 1.074447ms GPU, 0.52s total GPU, 0.52s total wall, 487x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.832849ms GPU, 0.856880ms CPU, 0.30s total GPU, 0.34s total wall, 362x 
Pass: Batch: 0.831013ms GPU, 0.52s total GPU, 0.52s total wall, 628x
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.001559ms GPU, 0.023174ms CPU, 0.00s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.000047ms GPU, 1.46s total GPU, 1.46s total wall, 31251070x
Skip: N/A
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.588231ms GPU, 1.612549ms CPU, 0.65s total GPU, 0.70s total wall, 410x 
Pass: Batch: 1.603689ms GPU, 0.66s total GPU, 0.66s total wall, 410x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.299002ms GPU, 0.324150ms CPU, 0.13s total GPU, 0.18s total wall, 446x 
Pass: Batch: 0.305449ms GPU, 0.53s total GPU, 0.53s total wall, 1724x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.116101ms GPU, 1.140388ms CPU, 0.36s total GPU, 0.40s total wall, 326x 
Pass: Batch: 1.115425ms GPU, 0.53s total GPU, 0.53s total wall, 474x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.069311ms GPU, 1.095321ms CPU, 0.34s total GPU, 0.38s total wall, 322x 
Pass: Batch: 1.065388ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.181696ms GPU, 2.206631ms CPU, 1.36s total GPU, 1.42s total wall, 622x 
Pass: Batch: 2.180959ms GPU, 1.36s total GPU, 1.36s total wall, 622x
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.025594ms GPU, 1.050119ms CPU, 0.36s total GPU, 0.40s total wall, 350x 
Pass: Batch: 1.027749ms GPU, 0.53s total GPU, 0.53s total wall, 511x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.938799ms GPU, 0.963145ms CPU, 0.30s total GPU, 0.34s total wall, 324x 
Pass: Batch: 0.935485ms GPU, 0.52s total GPU, 0.52s total wall, 558x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.858242ms GPU, 1.888320ms CPU, 1.41s total GPU, 1.50s total wall, 760x 
Pass: Batch: 1.876215ms GPU, 1.43s total GPU, 1.43s total wall, 760x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.126125ms GPU, 5.151520ms CPU, 2.13s total GPU, 2.18s total wall, 416x 
Pass: Batch: 5.120999ms GPU, 2.13s total GPU, 2.13s total wall, 416x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.463790ms GPU, 5.488087ms CPU, 2.39s total GPU, 2.44s total wall, 438x 
Pass: Batch: 5.462554ms GPU, 2.39s total GPU, 2.39s total wall, 438x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.464144ms GPU, 5.488206ms CPU, 2.05s total GPU, 2.10s total wall, 376x 
Pass: Batch: 5.462713ms GPU, 2.05s total GPU, 2.05s total wall, 376x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.832116ms GPU, 8.859439ms CPU, 2.77s total GPU, 2.81s total wall, 314x 
Pass: Batch: 8.828860ms GPU, 2.77s total GPU, 2.77s total wall, 314x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.704601ms GPU, 2.731037ms CPU, 0.90s total GPU, 0.93s total wall, 332x 
Pass: Batch: 2.702953ms GPU, 0.90s total GPU, 0.90s total wall, 332x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.871486ms GPU, 2.901750ms CPU, 1.33s total GPU, 1.38s total wall, 462x 
Pass: Batch: 2.869806ms GPU, 1.33s total GPU, 1.33s total wall, 462x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.040405ms GPU, 3.065175ms CPU, 1.17s total GPU, 1.22s total wall, 386x 
Pass: Batch: 3.038810ms GPU, 1.17s total GPU, 1.17s total wall, 386x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.330800ms GPU, 3.359485ms CPU, 1.02s total GPU, 1.05s total wall, 306x 
Pass: Batch: 3.329145ms GPU, 1.02s total GPU, 1.02s total wall, 306x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.097246ms GPU, 3.122503ms CPU, 1.66s total GPU, 1.72s total wall, 536x 
Pass: Batch: 3.095689ms GPU, 1.66s total GPU, 1.66s total wall, 536x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.090600ms GPU, 3.115308ms CPU, 1.47s total GPU, 1.52s total wall, 476x 
Pass: Batch: 3.088971ms GPU, 1.47s total GPU, 1.47s total wall, 476x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.349295ms GPU, 4.373572ms CPU, 1.70s total GPU, 1.74s total wall, 390x 
Pass: Batch: 4.347707ms GPU, 1.70s total GPU, 1.70s total wall, 390x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.183816ms GPU, 4.209846ms CPU, 2.17s total GPU, 2.22s total wall, 518x 
Pass: Batch: 4.182208ms GPU, 2.17s total GPU, 2.17s total wall, 518x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.111356ms GPU, 3.137458ms CPU, 0.97s total GPU, 1.01s total wall, 312x 
Pass: Batch: 3.109675ms GPU, 0.97s total GPU, 0.97s total wall, 312x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.808285ms GPU, 2.833222ms CPU, 1.06s total GPU, 1.10s total wall, 376x 
Pass: Batch: 2.806639ms GPU, 1.06s total GPU, 1.06s total wall, 376x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.502635ms GPU, 4.528049ms CPU, 1.63s total GPU, 1.67s total wall, 362x 
Pass: Batch: 4.501034ms GPU, 1.63s total GPU, 1.63s total wall, 362x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.196245ms GPU, 4.220989ms CPU, 1.85s total GPU, 1.90s total wall, 442x 
Pass: Batch: 4.194707ms GPU, 1.85s total GPU, 1.85s total wall, 442x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.299359ms GPU, 6.325011ms CPU, 1.94s total GPU, 1.97s total wall, 308x 
Pass: Batch: 6.297720ms GPU, 1.94s total GPU, 1.94s total wall, 308x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.111481ms GPU, 7.138388ms CPU, 2.15s total GPU, 2.18s total wall, 302x 
Pass: Batch: 7.109913ms GPU, 2.15s total GPU, 2.15s total wall, 302x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.245088ms GPU, 7.271434ms CPU, 2.20s total GPU, 2.24s total wall, 304x 
Pass: Batch: 7.243500ms GPU, 2.20s total GPU, 2.20s total wall, 304x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.203494ms GPU, 14.229175ms CPU, 5.88s total GPU, 5.93s total wall, 414x 
Pass: Batch: 14.202022ms GPU, 5.88s total GPU, 5.88s total wall, 414x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.203613ms GPU, 14.229356ms CPU, 7.67s total GPU, 7.73s total wall, 540x 
Pass: Batch: 14.202082ms GPU, 7.67s total GPU, 7.67s total wall, 540x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.587917ms GPU, 2.611706ms CPU, 1.11s total GPU, 1.15s total wall, 428x 
Pass: Batch: 2.586327ms GPU, 1.11s total GPU, 1.11s total wall, 428x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.765116ms GPU, 2.788819ms CPU, 1.02s total GPU, 1.06s total wall, 368x 
Pass: Batch: 2.763398ms GPU, 1.02s total GPU, 1.02s total wall, 368x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.498993ms GPU, 2.524493ms CPU, 0.92s total GPU, 0.96s total wall, 368x 
Pass: Batch: 2.497416ms GPU, 0.92s total GPU, 0.92s total wall, 368x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.981269ms GPU, 2.005190ms CPU, 0.75s total GPU, 0.79s total wall, 378x 
Pass: Batch: 1.979676ms GPU, 0.75s total GPU, 0.75s total wall, 378x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.673498ms GPU, 3.698237ms CPU, 1.18s total GPU, 1.22s total wall, 322x 
Pass: Batch: 3.671880ms GPU, 1.18s total GPU, 1.18s total wall, 322x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.512220ms GPU, 4.536842ms CPU, 1.45s total GPU, 1.49s total wall, 322x 
Pass: Batch: 4.510669ms GPU, 1.45s total GPU, 1.45s total wall, 322x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.687587ms GPU, 3.714525ms CPU, 1.25s total GPU, 1.28s total wall, 338x 
Pass: Batch: 3.685991ms GPU, 1.25s total GPU, 1.25s total wall, 338x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.527621ms GPU, 4.551984ms CPU, 1.68s total GPU, 1.72s total wall, 370x 
Pass: Batch: 4.525955ms GPU, 1.67s total GPU, 1.67s total wall, 370x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.826032ms GPU, 5.850937ms CPU, 2.32s total GPU, 2.36s total wall, 398x 
Pass: Batch: 5.824450ms GPU, 2.32s total GPU, 2.32s total wall, 398x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.487012ms GPU, 5.512675ms CPU, 2.12s total GPU, 2.16s total wall, 386x 
Pass: Batch: 5.485382ms GPU, 2.12s total GPU, 2.12s total wall, 386x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.666316ms GPU, 1.691410ms CPU, 0.65s total GPU, 0.69s total wall, 388x 
Pass: Batch: 1.664773ms GPU, 0.65s total GPU, 0.65s total wall, 388x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.656691ms GPU, 3.681905ms CPU, 1.60s total GPU, 1.65s total wall, 438x 
Pass: Batch: 3.655075ms GPU, 1.60s total GPU, 1.60s total wall, 438x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.285345ms GPU, 6.310740ms CPU, 2.04s total GPU, 2.07s total wall, 324x 
Pass: Batch: 6.283773ms GPU, 2.04s total GPU, 2.04s total wall, 324x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.941508ms GPU, 10.966035ms CPU, 4.92s total GPU, 4.97s total wall, 450x 
Pass: Batch: 10.939913ms GPU, 4.92s total GPU, 4.92s total wall, 450x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.043966ms GPU, 7.069134ms CPU, 3.23s total GPU, 3.28s total wall, 458x 
Pass: Batch: 7.042298ms GPU, 3.23s total GPU, 3.23s total wall, 458x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.041286ms GPU, 7.066509ms CPU, 2.25s total GPU, 2.29s total wall, 320x 
Pass: Batch: 7.039767ms GPU, 2.25s total GPU, 2.25s total wall, 320x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.648882ms GPU, 7.673934ms CPU, 3.58s total GPU, 3.63s total wall, 468x 
Pass: Batch: 7.647383ms GPU, 3.58s total GPU, 3.58s total wall, 468x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.387654ms GPU, 10.419894ms CPU, 4.92s total GPU, 4.98s total wall, 474x 
Pass: Batch: 10.385842ms GPU, 4.92s total GPU, 4.92s total wall, 474x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.899524ms GPU, 6.923437ms CPU, 3.35s total GPU, 3.41s total wall, 486x 
Pass: Batch: 6.897971ms GPU, 3.35s total GPU, 3.35s total wall, 486x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.308022ms GPU, 8.332791ms CPU, 3.79s total GPU, 3.84s total wall, 456x 
Pass: Batch: 8.306299ms GPU, 3.79s total GPU, 3.79s total wall, 456x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.802496ms GPU, 8.826651ms CPU, 3.75s total GPU, 3.80s total wall, 426x 
Pass: Batch: 8.800780ms GPU, 3.75s total GPU, 3.75s total wall, 426x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.201666ms GPU, 12.226212ms CPU, 4.12s total GPU, 4.16s total wall, 338x 
Pass: Batch: 12.199627ms GPU, 4.12s total GPU, 4.12s total wall, 338x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.457525ms GPU, 9.482603ms CPU, 3.25s total GPU, 3.29s total wall, 344x 
Pass: Batch: 9.456039ms GPU, 3.25s total GPU, 3.25s total wall, 344x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.664516ms GPU, 11.689620ms CPU, 3.94s total GPU, 3.98s total wall, 338x 
Pass: Batch: 11.663084ms GPU, 3.94s total GPU, 3.94s total wall, 338x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.412009ms GPU, 5.436914ms CPU, 2.21s total GPU, 2.25s total wall, 408x 
Pass: Batch: 5.410460ms GPU, 2.21s total GPU, 2.21s total wall, 408x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.365888ms GPU, 3.393962ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 3.364280ms GPU, 0.52s total GPU, 0.52s total wall, 156x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.506844ms GPU, 3.531246ms CPU, 1.73s total GPU, 1.78s total wall, 492x 
Pass: Batch: 3.505281ms GPU, 1.72s total GPU, 1.72s total wall, 492x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.697825ms GPU, 3.722377ms CPU, 1.92s total GPU, 1.98s total wall, 520x 
Pass: Batch: 3.696295ms GPU, 1.92s total GPU, 1.92s total wall, 520x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.697072ms GPU, 3.721799ms CPU, 1.35s total GPU, 1.39s total wall, 364x 
Pass: Batch: 3.695582ms GPU, 1.35s total GPU, 1.35s total wall, 364x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.465728ms GPU, 11.495851ms CPU, 0.11s total GPU, 0.12s total wall, 10x 
Pass: Batch: 11.464385ms GPU, 0.52s total GPU, 0.52s total wall, 45x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.244529ms GPU, 12.270351ms CPU, 5.27s total GPU, 5.31s total wall, 430x 
Pass: Batch: 12.243004ms GPU, 5.26s total GPU, 5.26s total wall, 430x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 48.496455ms GPU, 48.522053ms CPU, 14.99s total GPU, 15.02s total wall, 309x 
Pass: Batch: 48.495239ms GPU, 14.99s total GPU, 14.99s total wall, 309x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 27.258715ms GPU, 27.284039ms CPU, 10.19s total GPU, 10.23s total wall, 374x 
Pass: Batch: 27.257319ms GPU, 10.19s total GPU, 10.19s total wall, 374x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.278981ms GPU, 5.302959ms CPU, 2.26s total GPU, 2.30s total wall, 428x 
Pass: Batch: 5.277435ms GPU, 2.26s total GPU, 2.26s total wall, 428x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.617945ms GPU, 5.642158ms CPU, 3.39s total GPU, 3.45s total wall, 604x 
Pass: Batch: 5.616374ms GPU, 3.39s total GPU, 3.39s total wall, 604x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.617940ms GPU, 5.642080ms CPU, 2.03s total GPU, 2.07s total wall, 362x 
Pass: Batch: 5.616420ms GPU, 2.03s total GPU, 2.03s total wall, 362x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 9.005142ms GPU, 9.029633ms CPU, 3.28s total GPU, 3.31s total wall, 364x 
Pass: Batch: 9.003312ms GPU, 3.28s total GPU, 3.28s total wall, 364x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.871446ms GPU, 2.902851ms CPU, 0.95s total GPU, 0.99s total wall, 330x 
Pass: Batch: 2.869899ms GPU, 0.95s total GPU, 0.95s total wall, 330x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.037808ms GPU, 3.061817ms CPU, 1.08s total GPU, 1.11s total wall, 354x 
Pass: Batch: 3.036270ms GPU, 1.07s total GPU, 1.07s total wall, 354x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.206129ms GPU, 3.230366ms CPU, 0.98s total GPU, 1.01s total wall, 306x 
Pass: Batch: 3.204595ms GPU, 0.98s total GPU, 0.98s total wall, 306x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.841952ms GPU, 3.866475ms CPU, 1.47s total GPU, 1.50s total wall, 382x 
Pass: Batch: 3.840397ms GPU, 1.47s total GPU, 1.47s total wall, 382x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.300286ms GPU, 3.324993ms CPU, 1.37s total GPU, 1.41s total wall, 416x 
Pass: Batch: 3.298437ms GPU, 1.37s total GPU, 1.37s total wall, 416x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.301613ms GPU, 3.325786ms CPU, 1.47s total GPU, 1.52s total wall, 446x 
Pass: Batch: 3.299762ms GPU, 1.47s total GPU, 1.47s total wall, 446x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.763867ms GPU, 5.789075ms CPU, 2.17s total GPU, 2.20s total wall, 376x 
Pass: Batch: 5.762334ms GPU, 2.17s total GPU, 2.17s total wall, 376x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 4.347940ms GPU, 4.371743ms CPU, 1.81s total GPU, 1.85s total wall, 416x 
Pass: Batch: 4.346390ms GPU, 1.81s total GPU, 1.81s total wall, 416x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.269289ms GPU, 3.293411ms CPU, 1.57s total GPU, 1.62s total wall, 480x 
Pass: Batch: 3.266417ms GPU, 1.57s total GPU, 1.57s total wall, 480x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 2.974542ms GPU, 2.998204ms CPU, 1.02s total GPU, 1.06s total wall, 344x 
Pass: Batch: 2.972443ms GPU, 1.02s total GPU, 1.02s total wall, 344x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 4.664877ms GPU, 4.691059ms CPU, 1.95s total GPU, 1.99s total wall, 418x 
Pass: Batch: 4.663296ms GPU, 1.95s total GPU, 1.95s total wall, 418x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.991730ms GPU, 5.016932ms CPU, 1.68s total GPU, 1.71s total wall, 336x 
Pass: Batch: 4.990175ms GPU, 1.68s total GPU, 1.68s total wall, 336x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.463257ms GPU, 6.488982ms CPU, 3.55s total GPU, 3.61s total wall, 550x 
Pass: Batch: 6.461712ms GPU, 3.55s total GPU, 3.55s total wall, 550x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 7.279244ms GPU, 7.303048ms CPU, 2.31s total GPU, 2.35s total wall, 318x 
Pass: Batch: 7.277787ms GPU, 2.31s total GPU, 2.31s total wall, 318x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 7.779471ms GPU, 7.803148ms CPU, 3.81s total GPU, 3.86s total wall, 490x 
Pass: Batch: 7.777733ms GPU, 3.81s total GPU, 3.81s total wall, 490x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 14.346471ms GPU, 14.370956ms CPU, 5.08s total GPU, 5.11s total wall, 354x 
Pass: Batch: 14.344791ms GPU, 5.08s total GPU, 5.08s total wall, 354x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 14.518366ms GPU, 14.542715ms CPU, 5.95s total GPU, 5.99s total wall, 410x 
Pass: Batch: 14.546400ms GPU, 5.96s total GPU, 5.96s total wall, 410x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.772968ms GPU, 2.796895ms CPU, 1.20s total GPU, 1.25s total wall, 434x 
Pass: Batch: 2.771289ms GPU, 1.20s total GPU, 1.20s total wall, 434x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.950333ms GPU, 2.975110ms CPU, 1.24s total GPU, 1.28s total wall, 420x 
Pass: Batch: 2.948635ms GPU, 1.24s total GPU, 1.24s total wall, 420x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.675407ms GPU, 2.699733ms CPU, 0.86s total GPU, 0.89s total wall, 322x 
Pass: Batch: 2.673702ms GPU, 0.86s total GPU, 0.86s total wall, 322x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.164002ms GPU, 2.189182ms CPU, 0.65s total GPU, 0.68s total wall, 302x 
Pass: Batch: 2.162339ms GPU, 0.65s total GPU, 0.65s total wall, 302x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 3.853914ms GPU, 3.879498ms CPU, 1.24s total GPU, 1.27s total wall, 322x 
Pass: Batch: 3.852276ms GPU, 1.24s total GPU, 1.24s total wall, 322x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.692174ms GPU, 4.717135ms CPU, 1.52s total GPU, 1.55s total wall, 324x 
Pass: Batch: 4.690530ms GPU, 1.52s total GPU, 1.52s total wall, 324x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 3.867960ms GPU, 3.898651ms CPU, 1.29s total GPU, 1.33s total wall, 334x 
Pass: Batch: 3.866327ms GPU, 1.29s total GPU, 1.29s total wall, 334x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.708069ms GPU, 4.732975ms CPU, 1.56s total GPU, 1.60s total wall, 332x 
Pass: Batch: 4.706402ms GPU, 1.56s total GPU, 1.56s total wall, 332x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.998245ms GPU, 6.023148ms CPU, 2.82s total GPU, 2.87s total wall, 470x 
Pass: Batch: 5.996581ms GPU, 2.82s total GPU, 2.82s total wall, 470x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.658594ms GPU, 5.683516ms CPU, 2.12s total GPU, 2.15s total wall, 374x 
Pass: Batch: 5.656943ms GPU, 2.12s total GPU, 2.12s total wall, 374x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.741930ms GPU, 6.766645ms CPU, 2.71s total GPU, 2.75s total wall, 402x 
Pass: Batch: 6.740304ms GPU, 2.71s total GPU, 2.71s total wall, 402x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.835779ms GPU, 3.861183ms CPU, 1.47s total GPU, 1.50s total wall, 382x 
Pass: Batch: 3.834097ms GPU, 1.46s total GPU, 1.46s total wall, 382x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.475450ms GPU, 6.499277ms CPU, 2.81s total GPU, 2.85s total wall, 434x 
Pass: Batch: 6.473768ms GPU, 2.81s total GPU, 2.81s total wall, 434x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 11.133513ms GPU, 11.158185ms CPU, 4.36s total GPU, 4.40s total wall, 392x 
Pass: Batch: 11.131901ms GPU, 4.36s total GPU, 4.36s total wall, 392x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.787286ms GPU, 10.815720ms CPU, 5.16s total GPU, 5.20s total wall, 478x 
Pass: Batch: 10.785627ms GPU, 5.16s total GPU, 5.16s total wall, 478x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.227204ms GPU, 7.255465ms CPU, 3.99s total GPU, 4.05s total wall, 552x 
Pass: Batch: 7.225548ms GPU, 3.99s total GPU, 3.99s total wall, 552x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 7.829041ms GPU, 7.854219ms CPU, 4.07s total GPU, 4.12s total wall, 520x 
Pass: Batch: 7.827280ms GPU, 4.07s total GPU, 4.07s total wall, 520x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.569885ms GPU, 10.594435ms CPU, 3.34s total GPU, 3.37s total wall, 316x 
Pass: Batch: 10.568198ms GPU, 3.34s total GPU, 3.34s total wall, 316x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 12.695487ms GPU, 12.723006ms CPU, 4.80s total GPU, 4.84s total wall, 378x 
Pass: Batch: 12.693699ms GPU, 4.80s total GPU, 4.80s total wall, 378x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 8.488641ms GPU, 8.514366ms CPU, 3.38s total GPU, 3.42s total wall, 398x 
Pass: Batch: 8.486963ms GPU, 3.38s total GPU, 3.38s total wall, 398x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 8.983642ms GPU, 9.010016ms CPU, 4.20s total GPU, 4.25s total wall, 468x 
Pass: Batch: 8.981928ms GPU, 4.20s total GPU, 4.20s total wall, 468x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 12.416636ms GPU, 12.442272ms CPU, 4.47s total GPU, 4.51s total wall, 360x 
Pass: Batch: 12.414985ms GPU, 4.47s total GPU, 4.47s total wall, 360x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 9.664213ms GPU, 9.690833ms CPU, 5.62s total GPU, 5.68s total wall, 582x 
Pass: Batch: 9.662538ms GPU, 5.62s total GPU, 5.62s total wall, 582x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 28.329902ms GPU, 28.356729ms CPU, 8.73s total GPU, 8.76s total wall, 308x 
Pass: Batch: 28.328388ms GPU, 8.73s total GPU, 8.73s total wall, 308x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 48.141480ms GPU, 48.170112ms CPU, 14.97s total GPU, 15.00s total wall, 311x 
Pass: Batch: 48.139852ms GPU, 14.97s total GPU, 14.97s total wall, 311x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.895366ms GPU, 10.926592ms CPU, 3.92s total GPU, 3.96s total wall, 360x 
Pass: Batch: 10.893688ms GPU, 3.92s total GPU, 3.92s total wall, 360x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 11.036166ms GPU, 11.061018ms CPU, 3.86s total GPU, 3.90s total wall, 350x 
Pass: Batch: 11.034495ms GPU, 3.86s total GPU, 3.86s total wall, 350x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 16.978053ms GPU, 17.003548ms CPU, 6.35s total GPU, 6.39s total wall, 374x 
Pass: Batch: 16.976308ms GPU, 6.35s total GPU, 6.35s total wall, 374x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.143489ms GPU, 17.169331ms CPU, 6.27s total GPU, 6.31s total wall, 366x 
Pass: Batch: 17.141780ms GPU, 6.27s total GPU, 6.27s total wall, 366x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 23.233159ms GPU, 23.258202ms CPU, 8.22s total GPU, 8.26s total wall, 354x 
Pass: Batch: 23.231329ms GPU, 8.22s total GPU, 8.22s total wall, 354x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 26.320449ms GPU, 26.345217ms CPU, 14.95s total GPU, 15.00s total wall, 568x 
Pass: Batch: 26.318745ms GPU, 14.95s total GPU, 14.95s total wall, 568x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 77.975452ms GPU, 78.003100ms CPU, 15.05s total GPU, 15.07s total wall, 193x 
Pass: Batch: 77.973318ms GPU, 15.05s total GPU, 15.05s total wall, 193x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 53.228681ms GPU, 53.255717ms CPU, 15.01s total GPU, 15.04s total wall, 282x 
Pass: Batch: 53.222774ms GPU, 15.01s total GPU, 15.01s total wall, 282x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.544490ms GPU, 2.569228ms CPU, 2.14s total GPU, 2.21s total wall, 842x 
Pass: Batch: 2.564696ms GPU, 2.16s total GPU, 2.16s total wall, 842x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.658202ms GPU, 2.682869ms CPU, 1.62s total GPU, 1.66s total wall, 608x 
Pass: Batch: 2.667279ms GPU, 1.62s total GPU, 1.62s total wall, 608x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.744220ms GPU, 2.769013ms CPU, 1.79s total GPU, 1.84s total wall, 652x 
Pass: Batch: 2.744037ms GPU, 1.79s total GPU, 1.79s total wall, 652x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.342730ms GPU, 3.367532ms CPU, 2.02s total GPU, 2.07s total wall, 604x 
Pass: Batch: 3.344910ms GPU, 2.02s total GPU, 2.02s total wall, 604x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.815656ms GPU, 1.840188ms CPU, 0.74s total GPU, 0.79s total wall, 410x 
Pass: Batch: 1.818849ms GPU, 0.75s total GPU, 0.75s total wall, 410x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.913792ms GPU, 1.938068ms CPU, 1.24s total GPU, 1.31s total wall, 650x 
Pass: Batch: 1.919907ms GPU, 1.25s total GPU, 1.25s total wall, 650x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.884332ms GPU, 1.912910ms CPU, 0.92s total GPU, 0.97s total wall, 486x 
Pass: Batch: 1.895644ms GPU, 0.92s total GPU, 0.92s total wall, 486x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.053377ms GPU, 2.078865ms CPU, 0.83s total GPU, 0.87s total wall, 406x 
Pass: Batch: 2.067204ms GPU, 0.84s total GPU, 0.84s total wall, 406x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.026737ms GPU, 2.050979ms CPU, 0.98s total GPU, 1.03s total wall, 484x 
Pass: Batch: 2.025677ms GPU, 0.98s total GPU, 0.98s total wall, 484x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.812793ms GPU, 1.837172ms CPU, 1.35s total GPU, 1.43s total wall, 746x 
Pass: Batch: 1.822888ms GPU, 1.36s total GPU, 1.36s total wall, 746x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.420046ms GPU, 2.444680ms CPU, 1.16s total GPU, 1.21s total wall, 480x 
Pass: Batch: 2.429077ms GPU, 1.17s total GPU, 1.17s total wall, 480x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.681996ms GPU, 2.707305ms CPU, 1.10s total GPU, 1.14s total wall, 410x 
Pass: Batch: 2.682620ms GPU, 1.10s total GPU, 1.10s total wall, 410x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.893592ms GPU, 1.924867ms CPU, 1.13s total GPU, 1.20s total wall, 598x 
Pass: Batch: 1.903248ms GPU, 1.14s total GPU, 1.14s total wall, 598x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.205556ms GPU, 2.230220ms CPU, 0.93s total GPU, 0.97s total wall, 422x 
Pass: Batch: 2.210500ms GPU, 0.93s total GPU, 0.93s total wall, 422x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.879225ms GPU, 2.905259ms CPU, 1.30s total GPU, 1.34s total wall, 452x 
Pass: Batch: 2.879504ms GPU, 1.30s total GPU, 1.30s total wall, 452x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.376240ms GPU, 2.401190ms CPU, 1.23s total GPU, 1.27s total wall, 516x 
Pass: Batch: 2.374672ms GPU, 1.23s total GPU, 1.23s total wall, 516x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.573684ms GPU, 2.601175ms CPU, 1.38s total GPU, 1.42s total wall, 536x 
Pass: Batch: 2.571812ms GPU, 1.38s total GPU, 1.38s total wall, 536x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.957130ms GPU, 4.981838ms CPU, 1.54s total GPU, 1.57s total wall, 310x 
Pass: Batch: 4.957752ms GPU, 1.54s total GPU, 1.54s total wall, 310x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.517175ms GPU, 4.541461ms CPU, 2.20s total GPU, 2.25s total wall, 486x 
Pass: Batch: 4.533060ms GPU, 2.20s total GPU, 2.20s total wall, 486x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.563656ms GPU, 6.588709ms CPU, 5.33s total GPU, 5.39s total wall, 812x 
Pass: Batch: 6.565173ms GPU, 5.33s total GPU, 5.33s total wall, 812x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.369672ms GPU, 1.394886ms CPU, 0.43s total GPU, 0.47s total wall, 316x 
Pass: Batch: 1.369871ms GPU, 0.52s total GPU, 0.52s total wall, 382x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.305274ms GPU, 1.330970ms CPU, 0.40s total GPU, 0.44s total wall, 310x 
Pass: Batch: 1.303700ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.490813ms GPU, 1.516142ms CPU, 0.67s total GPU, 0.72s total wall, 450x 
Pass: Batch: 1.495454ms GPU, 0.67s total GPU, 0.67s total wall, 450x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.250965ms GPU, 1.275063ms CPU, 0.40s total GPU, 0.43s total wall, 318x 
Pass: Batch: 1.247933ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.392395ms GPU, 1.416657ms CPU, 0.62s total GPU, 0.67s total wall, 446x 
Pass: Batch: 1.390424ms GPU, 0.62s total GPU, 0.62s total wall, 446x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.396185ms GPU, 1.419946ms CPU, 0.66s total GPU, 0.71s total wall, 472x 
Pass: Batch: 1.393883ms GPU, 0.66s total GPU, 0.66s total wall, 472x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.607224ms GPU, 1.630785ms CPU, 0.67s total GPU, 0.71s total wall, 416x 
Pass: Batch: 1.605608ms GPU, 0.67s total GPU, 0.67s total wall, 416x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.543437ms GPU, 1.568396ms CPU, 0.74s total GPU, 0.79s total wall, 480x 
Pass: Batch: 1.544499ms GPU, 0.74s total GPU, 0.74s total wall, 480x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.784666ms GPU, 1.808896ms CPU, 0.61s total GPU, 0.65s total wall, 342x 
Pass: Batch: 1.782185ms GPU, 0.61s total GPU, 0.61s total wall, 342x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.659452ms GPU, 1.684417ms CPU, 0.70s total GPU, 0.75s total wall, 422x 
Pass: Batch: 1.657647ms GPU, 0.70s total GPU, 0.70s total wall, 422x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.867815ms GPU, 1.898102ms CPU, 0.69s total GPU, 0.74s total wall, 372x 
Pass: Batch: 1.865808ms GPU, 0.69s total GPU, 0.69s total wall, 372x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.305210ms GPU, 1.330051ms CPU, 0.56s total GPU, 0.59s total wall, 426x 
Pass: Batch: 1.326186ms GPU, 0.56s total GPU, 0.57s total wall, 426x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.295396ms GPU, 2.320288ms CPU, 1.41s total GPU, 1.47s total wall, 614x 
Pass: Batch: 2.312812ms GPU, 1.42s total GPU, 1.42s total wall, 614x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.731544ms GPU, 2.756310ms CPU, 1.39s total GPU, 1.43s total wall, 508x 
Pass: Batch: 2.736636ms GPU, 1.39s total GPU, 1.39s total wall, 508x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.135373ms GPU, 4.159760ms CPU, 1.79s total GPU, 1.82s total wall, 432x 
Pass: Batch: 4.137631ms GPU, 1.79s total GPU, 1.79s total wall, 432x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.752677ms GPU, 4.777435ms CPU, 2.87s total GPU, 2.92s total wall, 604x 
Pass: Batch: 4.751345ms GPU, 2.87s total GPU, 2.87s total wall, 604x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.619428ms GPU, 4.644118ms CPU, 2.61s total GPU, 2.65s total wall, 564x 
Pass: Batch: 4.612904ms GPU, 2.60s total GPU, 2.60s total wall, 564x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.917565ms GPU, 2.942296ms CPU, 2.26s total GPU, 2.33s total wall, 774x 
Pass: Batch: 2.931375ms GPU, 2.27s total GPU, 2.27s total wall, 774x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.103731ms GPU, 3.128961ms CPU, 1.87s total GPU, 1.92s total wall, 604x 
Pass: Batch: 3.109637ms GPU, 1.88s total GPU, 1.88s total wall, 604x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.471609ms GPU, 2.495987ms CPU, 0.87s total GPU, 0.91s total wall, 354x 
Pass: Batch: 2.483591ms GPU, 0.88s total GPU, 0.88s total wall, 354x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.907145ms GPU, 3.931190ms CPU, 1.70s total GPU, 1.74s total wall, 434x 
Pass: Batch: 3.917397ms GPU, 1.70s total GPU, 1.70s total wall, 434x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.550622ms GPU, 3.578294ms CPU, 1.39s total GPU, 1.44s total wall, 392x 
Pass: Batch: 3.547225ms GPU, 1.39s total GPU, 1.39s total wall, 392x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.319371ms GPU, 3.344085ms CPU, 2.76s total GPU, 2.83s total wall, 832x 
Pass: Batch: 3.327457ms GPU, 2.77s total GPU, 2.77s total wall, 832x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.786615ms GPU, 3.810510ms CPU, 1.28s total GPU, 1.31s total wall, 338x 
Pass: Batch: 3.783862ms GPU, 1.28s total GPU, 1.28s total wall, 338x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.194591ms GPU, 8.219358ms CPU, 5.51s total GPU, 5.56s total wall, 672x 
Pass: Batch: 8.190280ms GPU, 5.50s total GPU, 5.50s total wall, 672x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.292055ms GPU, 4.316623ms CPU, 2.23s total GPU, 2.28s total wall, 520x 
Pass: Batch: 4.311410ms GPU, 2.24s total GPU, 2.24s total wall, 520x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.215195ms GPU, 2.240454ms CPU, 1.47s total GPU, 1.54s total wall, 662x 
Pass: Batch: 2.229203ms GPU, 1.48s total GPU, 1.48s total wall, 662x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.509022ms GPU, 2.533862ms CPU, 0.79s total GPU, 0.83s total wall, 316x 
Pass: Batch: 2.519107ms GPU, 0.80s total GPU, 0.80s total wall, 316x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.892582ms GPU, 2.919751ms CPU, 1.69s total GPU, 1.75s total wall, 584x 
Pass: Batch: 2.904437ms GPU, 1.70s total GPU, 1.70s total wall, 584x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.166437ms GPU, 3.191264ms CPU, 2.39s total GPU, 2.46s total wall, 754x 
Pass: Batch: 3.183571ms GPU, 2.40s total GPU, 2.40s total wall, 754x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.083205ms GPU, 4.108212ms CPU, 1.45s total GPU, 1.48s total wall, 354x 
Pass: Batch: 4.079194ms GPU, 1.44s total GPU, 1.44s total wall, 354x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.216464ms GPU, 4.241107ms CPU, 1.64s total GPU, 1.67s total wall, 388x 
Pass: Batch: 4.214373ms GPU, 1.64s total GPU, 1.64s total wall, 388x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 24.849098ms GPU, 24.875358ms CPU, 10.39s total GPU, 10.43s total wall, 418x 
Pass: Batch: 24.848224ms GPU, 10.39s total GPU, 10.39s total wall, 418x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.226499ms GPU, 15.252363ms CPU, 7.34s total GPU, 7.38s total wall, 482x 
Pass: Batch: 15.269180ms GPU, 7.36s total GPU, 7.36s total wall, 482x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.356927ms GPU, 3.381886ms CPU, 2.42s total GPU, 2.48s total wall, 722x 
Pass: Batch: 3.350384ms GPU, 2.42s total GPU, 2.42s total wall, 722x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.525086ms GPU, 3.549742ms CPU, 2.62s total GPU, 2.67s total wall, 742x 
Pass: Batch: 3.520969ms GPU, 2.61s total GPU, 2.61s total wall, 742x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.636051ms GPU, 3.662795ms CPU, 2.12s total GPU, 2.17s total wall, 584x 
Pass: Batch: 3.632647ms GPU, 2.12s total GPU, 2.12s total wall, 584x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.731427ms GPU, 5.756935ms CPU, 3.34s total GPU, 3.38s total wall, 582x 
Pass: Batch: 5.724871ms GPU, 3.33s total GPU, 3.33s total wall, 582x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.963483ms GPU, 1.988012ms CPU, 0.88s total GPU, 0.92s total wall, 448x 
Pass: Batch: 1.963767ms GPU, 0.88s total GPU, 0.88s total wall, 448x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.116139ms GPU, 2.140633ms CPU, 0.98s total GPU, 1.02s total wall, 462x 
Pass: Batch: 2.114050ms GPU, 0.98s total GPU, 0.98s total wall, 462x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.066311ms GPU, 2.092101ms CPU, 1.03s total GPU, 1.08s total wall, 500x 
Pass: Batch: 2.063788ms GPU, 1.03s total GPU, 1.03s total wall, 500x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.487798ms GPU, 2.511423ms CPU, 0.98s total GPU, 1.01s total wall, 394x 
Pass: Batch: 2.480388ms GPU, 0.98s total GPU, 0.98s total wall, 394x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.368088ms GPU, 2.393081ms CPU, 1.10s total GPU, 1.14s total wall, 466x 
Pass: Batch: 2.385863ms GPU, 1.11s total GPU, 1.11s total wall, 466x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.309934ms GPU, 2.335013ms CPU, 1.38s total GPU, 1.43s total wall, 598x 
Pass: Batch: 2.306449ms GPU, 1.38s total GPU, 1.38s total wall, 598x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.962460ms GPU, 2.987025ms CPU, 1.77s total GPU, 1.82s total wall, 598x 
Pass: Batch: 2.948800ms GPU, 1.76s total GPU, 1.76s total wall, 598x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.300953ms GPU, 3.325356ms CPU, 2.21s total GPU, 2.27s total wall, 670x 
Pass: Batch: 3.295903ms GPU, 2.21s total GPU, 2.21s total wall, 670x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.254720ms GPU, 2.279722ms CPU, 1.36s total GPU, 1.41s total wall, 602x 
Pass: Batch: 2.251970ms GPU, 1.36s total GPU, 1.36s total wall, 602x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.280144ms GPU, 2.305595ms CPU, 0.91s total GPU, 0.94s total wall, 398x 
Pass: Batch: 2.276401ms GPU, 0.91s total GPU, 0.91s total wall, 398x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.128990ms GPU, 3.153727ms CPU, 2.07s total GPU, 2.13s total wall, 662x 
Pass: Batch: 3.123978ms GPU, 2.07s total GPU, 2.07s total wall, 662x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.719922ms GPU, 2.744826ms CPU, 1.99s total GPU, 2.05s total wall, 732x 
Pass: Batch: 2.703664ms GPU, 1.98s total GPU, 1.98s total wall, 732x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.880026ms GPU, 2.905953ms CPU, 1.65s total GPU, 1.70s total wall, 574x 
Pass: Batch: 2.875929ms GPU, 1.65s total GPU, 1.65s total wall, 574x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.239919ms GPU, 5.264672ms CPU, 2.13s total GPU, 2.17s total wall, 406x 
Pass: Batch: 5.247513ms GPU, 2.13s total GPU, 2.13s total wall, 406x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.649700ms GPU, 5.674636ms CPU, 2.23s total GPU, 2.26s total wall, 394x 
Pass: Batch: 5.633637ms GPU, 2.22s total GPU, 2.22s total wall, 394x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.458825ms GPU, 8.483903ms CPU, 5.58s total GPU, 5.63s total wall, 660x 
Pass: Batch: 8.450248ms GPU, 5.58s total GPU, 5.58s total wall, 660x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.469098ms GPU, 1.492853ms CPU, 0.63s total GPU, 0.68s total wall, 432x 
Pass: Batch: 1.473249ms GPU, 0.64s total GPU, 0.64s total wall, 432x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.348781ms GPU, 1.373459ms CPU, 0.63s total GPU, 0.68s total wall, 468x 
Pass: Batch: 1.351175ms GPU, 0.63s total GPU, 0.63s total wall, 468x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.545035ms GPU, 1.569895ms CPU, 0.93s total GPU, 0.99s total wall, 600x 
Pass: Batch: 1.551561ms GPU, 0.93s total GPU, 0.93s total wall, 600x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.364261ms GPU, 1.389030ms CPU, 0.41s total GPU, 0.45s total wall, 304x 
Pass: Batch: 1.361797ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.580209ms GPU, 1.604994ms CPU, 0.63s total GPU, 0.67s total wall, 400x 
Pass: Batch: 1.570442ms GPU, 0.63s total GPU, 0.63s total wall, 400x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.570345ms GPU, 1.594268ms CPU, 0.73s total GPU, 0.78s total wall, 466x 
Pass: Batch: 1.563131ms GPU, 0.73s total GPU, 0.73s total wall, 466x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.782337ms GPU, 1.810004ms CPU, 0.74s total GPU, 0.78s total wall, 414x 
Pass: Batch: 1.780498ms GPU, 0.74s total GPU, 0.74s total wall, 414x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.746100ms GPU, 1.769985ms CPU, 0.59s total GPU, 0.62s total wall, 336x 
Pass: Batch: 1.760905ms GPU, 0.59s total GPU, 0.59s total wall, 336x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.990148ms GPU, 2.014105ms CPU, 0.88s total GPU, 0.92s total wall, 440x 
Pass: Batch: 1.985464ms GPU, 0.87s total GPU, 0.87s total wall, 440x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.276661ms GPU, 2.300995ms CPU, 0.94s total GPU, 0.98s total wall, 414x 
Pass: Batch: 2.274682ms GPU, 0.94s total GPU, 0.94s total wall, 414x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.486078ms GPU, 2.509937ms CPU, 0.87s total GPU, 0.90s total wall, 350x 
Pass: Batch: 2.484385ms GPU, 0.87s total GPU, 0.87s total wall, 350x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.498419ms GPU, 3.522816ms CPU, 1.39s total GPU, 1.43s total wall, 398x 
Pass: Batch: 3.491650ms GPU, 1.39s total GPU, 1.39s total wall, 398x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.650594ms GPU, 2.675253ms CPU, 1.31s total GPU, 1.36s total wall, 496x 
Pass: Batch: 2.649515ms GPU, 1.31s total GPU, 1.31s total wall, 496x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.263980ms GPU, 3.288959ms CPU, 2.09s total GPU, 2.15s total wall, 640x 
Pass: Batch: 3.260992ms GPU, 2.09s total GPU, 2.09s total wall, 640x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.629334ms GPU, 4.655263ms CPU, 1.90s total GPU, 1.93s total wall, 410x 
Pass: Batch: 4.631977ms GPU, 1.90s total GPU, 1.90s total wall, 410x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.152338ms GPU, 5.177950ms CPU, 3.13s total GPU, 3.19s total wall, 608x 
Pass: Batch: 5.149609ms GPU, 3.13s total GPU, 3.13s total wall, 608x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.155733ms GPU, 4.180761ms CPU, 2.54s total GPU, 2.59s total wall, 612x 
Pass: Batch: 4.162062ms GPU, 2.55s total GPU, 2.55s total wall, 612x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.936289ms GPU, 5.960481ms CPU, 3.97s total GPU, 4.02s total wall, 668x 
Pass: Batch: 5.932749ms GPU, 3.96s total GPU, 3.96s total wall, 668x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.600700ms GPU, 6.625471ms CPU, 4.29s total GPU, 4.34s total wall, 650x 
Pass: Batch: 6.600279ms GPU, 4.29s total GPU, 4.29s total wall, 650x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.445151ms GPU, 9.469903ms CPU, 3.95s total GPU, 3.98s total wall, 418x 
Pass: Batch: 9.440428ms GPU, 3.95s total GPU, 3.95s total wall, 418x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.100172ms GPU, 7.125897ms CPU, 3.24s total GPU, 3.28s total wall, 456x 
Pass: Batch: 7.103158ms GPU, 3.24s total GPU, 3.24s total wall, 456x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.060834ms GPU, 6.086037ms CPU, 3.27s total GPU, 3.33s total wall, 540x 
Pass: Batch: 6.142460ms GPU, 3.32s total GPU, 3.32s total wall, 540x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.588602ms GPU, 7.613538ms CPU, 5.39s total GPU, 5.45s total wall, 710x 
Pass: Batch: 7.582962ms GPU, 5.38s total GPU, 5.38s total wall, 710x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.518856ms GPU, 7.544428ms CPU, 4.45s total GPU, 4.51s total wall, 592x 
Pass: Batch: 7.510542ms GPU, 4.45s total GPU, 4.45s total wall, 592x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 19.302766ms GPU, 19.328112ms CPU, 14.94s total GPU, 15.00s total wall, 774x 
Pass: Batch: 19.288355ms GPU, 14.93s total GPU, 14.93s total wall, 774x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 23.429299ms GPU, 23.454312ms CPU, 14.97s total GPU, 15.02s total wall, 639x 
Pass: Batch: 23.404144ms GPU, 14.96s total GPU, 14.96s total wall, 639x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.071303ms GPU, 8.096179ms CPU, 3.78s total GPU, 3.82s total wall, 468x 
Pass: Batch: 8.069164ms GPU, 3.78s total GPU, 3.78s total wall, 468x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.249952ms GPU, 8.275474ms CPU, 2.97s total GPU, 3.01s total wall, 360x 
Pass: Batch: 8.248451ms GPU, 2.97s total GPU, 2.97s total wall, 360x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.204198ms GPU, 10.229310ms CPU, 5.16s total GPU, 5.21s total wall, 506x 
Pass: Batch: 10.270520ms GPU, 5.20s total GPU, 5.20s total wall, 506x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.633028ms GPU, 10.658022ms CPU, 7.15s total GPU, 7.20s total wall, 672x 
Pass: Batch: 10.617396ms GPU, 7.13s total GPU, 7.14s total wall, 672x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.715985ms GPU, 13.740935ms CPU, 9.96s total GPU, 10.02s total wall, 726x 
Pass: Batch: 13.703117ms GPU, 9.95s total GPU, 9.95s total wall, 726x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.898151ms GPU, 11.923853ms CPU, 7.28s total GPU, 7.33s total wall, 612x 
Pass: Batch: 11.890405ms GPU, 7.28s total GPU, 7.28s total wall, 612x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 69.958622ms GPU, 69.983845ms CPU, 15.04s total GPU, 15.06s total wall, 215x 
Pass: Batch: 69.925674ms GPU, 15.03s total GPU, 15.03s total wall, 215x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 35.340162ms GPU, 35.365980ms CPU, 14.98s total GPU, 15.02s total wall, 424x 
Pass: Batch: 35.311497ms GPU, 14.97s total GPU, 14.97s total wall, 424x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.550666ms GPU, 2.575423ms CPU, 1.97s total GPU, 2.03s total wall, 772x 
Pass: Batch: 2.565701ms GPU, 1.98s total GPU, 1.98s total wall, 772x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.661590ms GPU, 2.686145ms CPU, 1.33s total GPU, 1.36s total wall, 498x 
Pass: Batch: 2.660247ms GPU, 1.32s total GPU, 1.32s total wall, 498x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.723375ms GPU, 2.749741ms CPU, 1.77s total GPU, 1.82s total wall, 650x 
Pass: Batch: 2.732809ms GPU, 1.78s total GPU, 1.78s total wall, 650x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.154528ms GPU, 3.179521ms CPU, 2.43s total GPU, 2.49s total wall, 770x 
Pass: Batch: 3.164055ms GPU, 2.44s total GPU, 2.44s total wall, 770x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.814647ms GPU, 1.838676ms CPU, 0.67s total GPU, 0.71s total wall, 370x 
Pass: Batch: 1.824402ms GPU, 0.68s total GPU, 0.68s total wall, 370x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.917191ms GPU, 1.941914ms CPU, 0.97s total GPU, 1.02s total wall, 508x 
Pass: Batch: 1.925477ms GPU, 0.98s total GPU, 0.98s total wall, 508x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.882387ms GPU, 1.911914ms CPU, 1.04s total GPU, 1.10s total wall, 552x 
Pass: Batch: 1.898804ms GPU, 1.05s total GPU, 1.05s total wall, 552x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.068751ms GPU, 2.094063ms CPU, 1.34s total GPU, 1.40s total wall, 650x 
Pass: Batch: 2.081910ms GPU, 1.35s total GPU, 1.35s total wall, 650x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.028773ms GPU, 2.052894ms CPU, 0.78s total GPU, 0.82s total wall, 386x 
Pass: Batch: 2.025552ms GPU, 0.78s total GPU, 0.78s total wall, 386x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.813014ms GPU, 1.837842ms CPU, 0.85s total GPU, 0.90s total wall, 470x 
Pass: Batch: 1.823147ms GPU, 0.86s total GPU, 0.86s total wall, 470x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.420002ms GPU, 2.444744ms CPU, 0.81s total GPU, 0.84s total wall, 334x 
Pass: Batch: 2.429710ms GPU, 0.81s total GPU, 0.81s total wall, 334x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.687605ms GPU, 2.712204ms CPU, 1.55s total GPU, 1.60s total wall, 576x 
Pass: Batch: 2.698702ms GPU, 1.55s total GPU, 1.55s total wall, 576x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.879683ms GPU, 1.907397ms CPU, 0.65s total GPU, 0.68s total wall, 344x 
Pass: Batch: 1.887360ms GPU, 0.65s total GPU, 0.65s total wall, 344x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.189811ms GPU, 2.214277ms CPU, 1.02s total GPU, 1.06s total wall, 464x 
Pass: Batch: 2.194388ms GPU, 1.02s total GPU, 1.02s total wall, 464x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.879512ms GPU, 2.906061ms CPU, 1.60s total GPU, 1.64s total wall, 554x 
Pass: Batch: 2.895033ms GPU, 1.60s total GPU, 1.60s total wall, 554x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.381371ms GPU, 2.405769ms CPU, 0.87s total GPU, 0.90s total wall, 364x 
Pass: Batch: 2.378721ms GPU, 0.87s total GPU, 0.87s total wall, 364x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.546692ms GPU, 2.571678ms CPU, 1.12s total GPU, 1.16s total wall, 440x 
Pass: Batch: 2.546004ms GPU, 1.12s total GPU, 1.12s total wall, 440x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.027638ms GPU, 5.053099ms CPU, 2.08s total GPU, 2.13s total wall, 414x 
Pass: Batch: 5.026952ms GPU, 2.08s total GPU, 2.08s total wall, 414x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.507878ms GPU, 4.533796ms CPU, 1.78s total GPU, 1.82s total wall, 394x 
Pass: Batch: 4.510219ms GPU, 1.78s total GPU, 1.78s total wall, 394x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.515407ms GPU, 6.540172ms CPU, 5.10s total GPU, 5.16s total wall, 782x 
Pass: Batch: 6.519786ms GPU, 5.10s total GPU, 5.10s total wall, 782x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.373707ms GPU, 1.399362ms CPU, 0.51s total GPU, 0.55s total wall, 370x 
Pass: Batch: 1.373464ms GPU, 0.52s total GPU, 0.52s total wall, 381x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.304117ms GPU, 1.330840ms CPU, 0.86s total GPU, 0.93s total wall, 658x 
Pass: Batch: 1.302956ms GPU, 0.86s total GPU, 0.86s total wall, 658x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.498067ms GPU, 1.523010ms CPU, 0.72s total GPU, 0.77s total wall, 478x 
Pass: Batch: 1.498943ms GPU, 0.72s total GPU, 0.72s total wall, 478x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.254246ms GPU, 1.278706ms CPU, 0.41s total GPU, 0.44s total wall, 324x 
Pass: Batch: 1.251500ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.377508ms GPU, 1.406203ms CPU, 0.59s total GPU, 0.64s total wall, 426x 
Pass: Batch: 1.375975ms GPU, 0.59s total GPU, 0.59s total wall, 426x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.387886ms GPU, 1.413056ms CPU, 0.54s total GPU, 0.58s total wall, 386x 
Pass: Batch: 1.386239ms GPU, 0.54s total GPU, 0.54s total wall, 386x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.606857ms GPU, 1.630322ms CPU, 0.84s total GPU, 0.89s total wall, 522x 
Pass: Batch: 1.605006ms GPU, 0.84s total GPU, 0.84s total wall, 522x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.550486ms GPU, 1.577235ms CPU, 0.55s total GPU, 0.59s total wall, 356x 
Pass: Batch: 1.549061ms GPU, 0.55s total GPU, 0.55s total wall, 356x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.784421ms GPU, 1.808679ms CPU, 0.79s total GPU, 0.84s total wall, 442x 
Pass: Batch: 1.781750ms GPU, 0.79s total GPU, 0.79s total wall, 442x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.630661ms GPU, 1.655320ms CPU, 0.56s total GPU, 0.59s total wall, 342x 
Pass: Batch: 1.628447ms GPU, 0.56s total GPU, 0.56s total wall, 342x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.843991ms GPU, 1.869041ms CPU, 0.74s total GPU, 0.79s total wall, 402x 
Pass: Batch: 1.842204ms GPU, 0.74s total GPU, 0.74s total wall, 402x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.299069ms GPU, 1.323101ms CPU, 0.56s total GPU, 0.60s total wall, 430x 
Pass: Batch: 1.316240ms GPU, 0.57s total GPU, 0.57s total wall, 430x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.308780ms GPU, 2.333317ms CPU, 1.49s total GPU, 1.55s total wall, 644x 
Pass: Batch: 2.316713ms GPU, 1.49s total GPU, 1.49s total wall, 644x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.744410ms GPU, 2.769453ms CPU, 1.29s total GPU, 1.33s total wall, 470x 
Pass: Batch: 2.755364ms GPU, 1.30s total GPU, 1.30s total wall, 470x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.123218ms GPU, 4.147953ms CPU, 2.03s total GPU, 2.07s total wall, 492x 
Pass: Batch: 4.137451ms GPU, 2.04s total GPU, 2.04s total wall, 492x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.742983ms GPU, 4.767857ms CPU, 2.73s total GPU, 2.78s total wall, 576x 
Pass: Batch: 4.754130ms GPU, 2.74s total GPU, 2.74s total wall, 576x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.601265ms GPU, 4.625881ms CPU, 4.49s total GPU, 4.57s total wall, 976x 
Pass: Batch: 4.595347ms GPU, 4.49s total GPU, 4.49s total wall, 976x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.917924ms GPU, 2.944796ms CPU, 2.12s total GPU, 2.18s total wall, 726x 
Pass: Batch: 2.937127ms GPU, 2.13s total GPU, 2.13s total wall, 726x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.100113ms GPU, 3.125039ms CPU, 1.82s total GPU, 1.87s total wall, 588x 
Pass: Batch: 3.103441ms GPU, 1.82s total GPU, 1.82s total wall, 588x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.488478ms GPU, 2.512871ms CPU, 1.31s total GPU, 1.36s total wall, 526x 
Pass: Batch: 2.498395ms GPU, 1.31s total GPU, 1.31s total wall, 526x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.879496ms GPU, 3.909473ms CPU, 1.53s total GPU, 1.57s total wall, 394x 
Pass: Batch: 3.866643ms GPU, 1.52s total GPU, 1.52s total wall, 394x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.541234ms GPU, 3.566818ms CPU, 1.57s total GPU, 1.62s total wall, 444x 
Pass: Batch: 3.557983ms GPU, 1.58s total GPU, 1.58s total wall, 444x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.285856ms GPU, 3.310543ms CPU, 2.08s total GPU, 2.14s total wall, 634x 
Pass: Batch: 3.306897ms GPU, 2.10s total GPU, 2.10s total wall, 634x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.814474ms GPU, 3.839568ms CPU, 1.72s total GPU, 1.76s total wall, 450x 
Pass: Batch: 3.823872ms GPU, 1.72s total GPU, 1.72s total wall, 450x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.236369ms GPU, 8.264445ms CPU, 4.56s total GPU, 4.61s total wall, 554x 
Pass: Batch: 8.230335ms GPU, 4.56s total GPU, 4.56s total wall, 554x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.311918ms GPU, 4.337090ms CPU, 2.54s total GPU, 2.59s total wall, 588x 
Pass: Batch: 4.307985ms GPU, 2.53s total GPU, 2.53s total wall, 588x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.208811ms GPU, 2.233543ms CPU, 1.42s total GPU, 1.49s total wall, 642x 
Pass: Batch: 2.227234ms GPU, 1.43s total GPU, 1.43s total wall, 642x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.504383ms GPU, 2.528801ms CPU, 1.64s total GPU, 1.71s total wall, 656x 
Pass: Batch: 2.516536ms GPU, 1.65s total GPU, 1.65s total wall, 656x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.900210ms GPU, 2.926385ms CPU, 1.79s total GPU, 1.86s total wall, 618x 
Pass: Batch: 2.910402ms GPU, 1.80s total GPU, 1.80s total wall, 618x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.166936ms GPU, 3.191905ms CPU, 2.22s total GPU, 2.29s total wall, 700x 
Pass: Batch: 3.178654ms GPU, 2.23s total GPU, 2.23s total wall, 700x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.101868ms GPU, 4.126615ms CPU, 1.47s total GPU, 1.50s total wall, 358x 
Pass: Batch: 4.099018ms GPU, 1.47s total GPU, 1.47s total wall, 358x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.244387ms GPU, 4.271449ms CPU, 1.54s total GPU, 1.58s total wall, 364x 
Pass: Batch: 4.241329ms GPU, 1.54s total GPU, 1.54s total wall, 364x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 24.981698ms GPU, 25.007366ms CPU, 10.54s total GPU, 10.58s total wall, 422x 
Pass: Batch: 24.981261ms GPU, 10.54s total GPU, 10.54s total wall, 422x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.154507ms GPU, 15.180140ms CPU, 7.49s total GPU, 7.53s total wall, 494x 
Pass: Batch: 15.191878ms GPU, 7.50s total GPU, 7.50s total wall, 494x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.377671ms GPU, 3.402500ms CPU, 1.47s total GPU, 1.50s total wall, 434x 
Pass: Batch: 3.372844ms GPU, 1.46s total GPU, 1.46s total wall, 434x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.528122ms GPU, 3.552347ms CPU, 1.91s total GPU, 1.95s total wall, 542x 
Pass: Batch: 3.525830ms GPU, 1.91s total GPU, 1.91s total wall, 542x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.643248ms GPU, 3.668085ms CPU, 2.51s total GPU, 2.56s total wall, 688x 
Pass: Batch: 3.638341ms GPU, 2.50s total GPU, 2.50s total wall, 688x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.708942ms GPU, 5.734427ms CPU, 2.14s total GPU, 2.17s total wall, 374x 
Pass: Batch: 5.701473ms GPU, 2.13s total GPU, 2.13s total wall, 374x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.940117ms GPU, 1.964901ms CPU, 0.71s total GPU, 0.75s total wall, 366x 
Pass: Batch: 1.941031ms GPU, 0.71s total GPU, 0.71s total wall, 366x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.089770ms GPU, 2.114707ms CPU, 0.70s total GPU, 0.73s total wall, 334x 
Pass: Batch: 2.087495ms GPU, 0.70s total GPU, 0.70s total wall, 334x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.047632ms GPU, 2.073018ms CPU, 1.15s total GPU, 1.21s total wall, 564x 
Pass: Batch: 2.048316ms GPU, 1.16s total GPU, 1.16s total wall, 564x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.480945ms GPU, 2.505478ms CPU, 0.94s total GPU, 0.97s total wall, 378x 
Pass: Batch: 2.473234ms GPU, 0.93s total GPU, 0.93s total wall, 378x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.352849ms GPU, 2.377741ms CPU, 1.20s total GPU, 1.24s total wall, 510x 
Pass: Batch: 2.375817ms GPU, 1.21s total GPU, 1.21s total wall, 510x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.311295ms GPU, 2.336279ms CPU, 1.28s total GPU, 1.32s total wall, 552x 
Pass: Batch: 2.307693ms GPU, 1.27s total GPU, 1.27s total wall, 552x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.953287ms GPU, 2.978261ms CPU, 1.78s total GPU, 1.83s total wall, 602x 
Pass: Batch: 2.947643ms GPU, 1.77s total GPU, 1.77s total wall, 602x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.304711ms GPU, 3.329667ms CPU, 2.51s total GPU, 2.57s total wall, 760x 
Pass: Batch: 3.298965ms GPU, 2.51s total GPU, 2.51s total wall, 760x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.240481ms GPU, 2.265126ms CPU, 1.02s total GPU, 1.06s total wall, 456x 
Pass: Batch: 2.237364ms GPU, 1.02s total GPU, 1.02s total wall, 456x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.284537ms GPU, 2.309007ms CPU, 1.12s total GPU, 1.16s total wall, 490x 
Pass: Batch: 2.281875ms GPU, 1.12s total GPU, 1.12s total wall, 490x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.136404ms GPU, 3.161845ms CPU, 1.51s total GPU, 1.55s total wall, 480x 
Pass: Batch: 3.131834ms GPU, 1.50s total GPU, 1.50s total wall, 480x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.719082ms GPU, 2.744031ms CPU, 1.91s total GPU, 1.98s total wall, 704x 
Pass: Batch: 2.699492ms GPU, 1.90s total GPU, 1.90s total wall, 704x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.858070ms GPU, 2.883402ms CPU, 1.42s total GPU, 1.46s total wall, 496x 
Pass: Batch: 2.855955ms GPU, 1.42s total GPU, 1.42s total wall, 496x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.230748ms GPU, 5.256287ms CPU, 1.90s total GPU, 1.94s total wall, 364x 
Pass: Batch: 5.228038ms GPU, 1.90s total GPU, 1.90s total wall, 364x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.637170ms GPU, 5.662643ms CPU, 4.10s total GPU, 4.18s total wall, 728x 
Pass: Batch: 5.607676ms GPU, 4.08s total GPU, 4.08s total wall, 728x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.422740ms GPU, 8.448090ms CPU, 6.08s total GPU, 6.14s total wall, 722x 
Pass: Batch: 8.410837ms GPU, 6.07s total GPU, 6.07s total wall, 722x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.478033ms GPU, 1.502896ms CPU, 0.64s total GPU, 0.68s total wall, 434x 
Pass: Batch: 1.481068ms GPU, 0.64s total GPU, 0.64s total wall, 434x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.349785ms GPU, 1.373894ms CPU, 0.44s total GPU, 0.47s total wall, 324x 
Pass: Batch: 1.349698ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.548166ms GPU, 1.573127ms CPU, 0.98s total GPU, 1.05s total wall, 634x 
Pass: Batch: 1.557917ms GPU, 0.99s total GPU, 0.99s total wall, 634x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.356342ms GPU, 1.380552ms CPU, 0.41s total GPU, 0.44s total wall, 304x 
Pass: Batch: 1.353786ms GPU, 0.52s total GPU, 0.52s total wall, 386x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.571361ms GPU, 1.596044ms CPU, 0.66s total GPU, 0.70s total wall, 418x 
Pass: Batch: 1.569787ms GPU, 0.66s total GPU, 0.66s total wall, 418x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.570106ms GPU, 1.595176ms CPU, 0.75s total GPU, 0.80s total wall, 476x 
Pass: Batch: 1.562777ms GPU, 0.74s total GPU, 0.74s total wall, 476x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.782650ms GPU, 1.811335ms CPU, 0.69s total GPU, 0.73s total wall, 386x 
Pass: Batch: 1.780741ms GPU, 0.69s total GPU, 0.69s total wall, 386x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.737132ms GPU, 1.762477ms CPU, 0.57s total GPU, 0.60s total wall, 326x 
Pass: Batch: 1.753873ms GPU, 0.57s total GPU, 0.57s total wall, 326x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.993561ms GPU, 2.017895ms CPU, 0.61s total GPU, 0.64s total wall, 304x 
Pass: Batch: 1.991534ms GPU, 0.61s total GPU, 0.61s total wall, 304x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.251114ms GPU, 2.276023ms CPU, 0.90s total GPU, 0.94s total wall, 402x 
Pass: Batch: 2.249040ms GPU, 0.90s total GPU, 0.90s total wall, 402x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.463575ms GPU, 2.488817ms CPU, 0.83s total GPU, 0.87s total wall, 338x 
Pass: Batch: 2.461496ms GPU, 0.83s total GPU, 0.83s total wall, 338x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.499004ms GPU, 3.523522ms CPU, 1.18s total GPU, 1.21s total wall, 336x 
Pass: Batch: 3.493208ms GPU, 1.17s total GPU, 1.17s total wall, 336x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.656252ms GPU, 2.680920ms CPU, 1.23s total GPU, 1.27s total wall, 462x 
Pass: Batch: 2.659357ms GPU, 1.23s total GPU, 1.23s total wall, 462x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.296005ms GPU, 3.320331ms CPU, 1.91s total GPU, 1.96s total wall, 580x 
Pass: Batch: 3.293417ms GPU, 1.91s total GPU, 1.91s total wall, 580x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.636397ms GPU, 4.661348ms CPU, 2.22s total GPU, 2.26s total wall, 478x 
Pass: Batch: 4.647332ms GPU, 2.22s total GPU, 2.22s total wall, 478x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.132677ms GPU, 5.157748ms CPU, 3.22s total GPU, 3.28s total wall, 628x 
Pass: Batch: 5.139299ms GPU, 3.23s total GPU, 3.23s total wall, 628x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.143081ms GPU, 4.167398ms CPU, 2.92s total GPU, 2.97s total wall, 704x 
Pass: Batch: 4.145214ms GPU, 2.92s total GPU, 2.92s total wall, 704x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.914221ms GPU, 5.939440ms CPU, 3.99s total GPU, 4.04s total wall, 674x 
Pass: Batch: 5.910255ms GPU, 3.98s total GPU, 3.98s total wall, 674x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.563009ms GPU, 6.587765ms CPU, 5.59s total GPU, 5.66s total wall, 852x 
Pass: Batch: 6.557097ms GPU, 5.59s total GPU, 5.59s total wall, 852x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.487566ms GPU, 9.512319ms CPU, 5.07s total GPU, 5.11s total wall, 534x 
Pass: Batch: 9.483695ms GPU, 5.06s total GPU, 5.06s total wall, 534x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.078644ms GPU, 7.104035ms CPU, 2.24s total GPU, 2.27s total wall, 316x 
Pass: Batch: 7.074988ms GPU, 2.24s total GPU, 2.24s total wall, 316x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.076130ms GPU, 6.100167ms CPU, 1.94s total GPU, 1.98s total wall, 320x 
Pass: Batch: 6.077975ms GPU, 1.94s total GPU, 1.95s total wall, 320x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.561719ms GPU, 7.587120ms CPU, 4.82s total GPU, 4.88s total wall, 638x 
Pass: Batch: 7.554533ms GPU, 4.82s total GPU, 4.82s total wall, 638x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.501385ms GPU, 7.525494ms CPU, 2.76s total GPU, 2.80s total wall, 368x 
Pass: Batch: 7.495708ms GPU, 2.76s total GPU, 2.76s total wall, 368x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 19.280780ms GPU, 19.306559ms CPU, 14.94s total GPU, 15.01s total wall, 775x 
Pass: Batch: 19.265533ms GPU, 14.93s total GPU, 14.93s total wall, 775x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 23.449311ms GPU, 23.475130ms CPU, 14.30s total GPU, 14.35s total wall, 610x 
Pass: Batch: 23.425852ms GPU, 14.29s total GPU, 14.29s total wall, 610x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.052249ms GPU, 8.076821ms CPU, 4.40s total GPU, 4.45s total wall, 546x 
Pass: Batch: 8.051461ms GPU, 4.40s total GPU, 4.40s total wall, 546x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.246151ms GPU, 8.271203ms CPU, 2.80s total GPU, 2.84s total wall, 340x 
Pass: Batch: 8.244522ms GPU, 2.80s total GPU, 2.80s total wall, 340x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.249052ms GPU, 10.273566ms CPU, 7.36s total GPU, 7.42s total wall, 718x 
Pass: Batch: 10.307554ms GPU, 7.40s total GPU, 7.40s total wall, 718x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.631497ms GPU, 10.656191ms CPU, 6.55s total GPU, 6.60s total wall, 616x 
Pass: Batch: 10.623342ms GPU, 6.54s total GPU, 6.54s total wall, 616x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.839858ms GPU, 13.865275ms CPU, 14.70s total GPU, 14.79s total wall, 1062x 
Pass: Batch: 13.828746ms GPU, 14.69s total GPU, 14.69s total wall, 1062x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.960566ms GPU, 11.985144ms CPU, 8.09s total GPU, 8.14s total wall, 676x 
Pass: Batch: 11.952690ms GPU, 8.08s total GPU, 8.08s total wall, 676x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 70.056384ms GPU, 70.084004ms CPU, 14.99s total GPU, 15.01s total wall, 214x 
Pass: Batch: 70.007224ms GPU, 14.98s total GPU, 14.98s total wall, 214x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 35.673272ms GPU, 35.699673ms CPU, 14.98s total GPU, 15.02s total wall, 420x 
Pass: Batch: 35.652689ms GPU, 14.97s total GPU, 14.97s total wall, 420x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.406987ms GPU, 1.431741ms CPU, 0.79s total GPU, 0.85s total wall, 564x 
Pass: Batch: 1.418505ms GPU, 0.80s total GPU, 0.80s total wall, 564x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.410105ms GPU, 1.434707ms CPU, 0.88s total GPU, 0.94s total wall, 622x 
Pass: Batch: 1.419052ms GPU, 0.88s total GPU, 0.88s total wall, 622x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.470807ms GPU, 1.496019ms CPU, 0.81s total GPU, 0.87s total wall, 550x 
Pass: Batch: 1.479408ms GPU, 0.81s total GPU, 0.81s total wall, 550x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.467669ms GPU, 1.491860ms CPU, 1.02s total GPU, 1.09s total wall, 692x 
Pass: Batch: 1.481408ms GPU, 1.03s total GPU, 1.03s total wall, 692x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.320976ms GPU, 1.346259ms CPU, 0.45s total GPU, 0.49s total wall, 344x 
Pass: Batch: 1.319647ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.335433ms GPU, 1.358729ms CPU, 0.41s total GPU, 0.44s total wall, 308x 
Pass: Batch: 1.333820ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.450864ms GPU, 1.474971ms CPU, 0.58s total GPU, 0.63s total wall, 402x 
Pass: Batch: 1.449316ms GPU, 0.58s total GPU, 0.58s total wall, 402x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.360224ms GPU, 1.384410ms CPU, 0.72s total GPU, 0.77s total wall, 526x 
Pass: Batch: 1.368506ms GPU, 0.72s total GPU, 0.72s total wall, 526x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.133691ms GPU, 1.158901ms CPU, 0.54s total GPU, 0.59s total wall, 478x 
Pass: Batch: 1.136670ms GPU, 0.54s total GPU, 0.54s total wall, 478x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.127819ms GPU, 1.152125ms CPU, 0.57s total GPU, 0.62s total wall, 504x 
Pass: Batch: 1.127332ms GPU, 0.57s total GPU, 0.57s total wall, 504x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.804233ms GPU, 1.830096ms CPU, 1.36s total GPU, 1.44s total wall, 752x 
Pass: Batch: 1.812871ms GPU, 1.36s total GPU, 1.36s total wall, 752x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.683522ms GPU, 1.708362ms CPU, 0.59s total GPU, 0.63s total wall, 352x 
Pass: Batch: 1.695418ms GPU, 0.60s total GPU, 0.60s total wall, 352x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.827807ms GPU, 3.851903ms CPU, 1.86s total GPU, 1.91s total wall, 486x 
Pass: Batch: 3.836702ms GPU, 1.86s total GPU, 1.86s total wall, 486x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.930136ms GPU, 3.954849ms CPU, 1.82s total GPU, 1.87s total wall, 464x 
Pass: Batch: 3.935902ms GPU, 1.83s total GPU, 1.83s total wall, 464x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.060498ms GPU, 4.084805ms CPU, 2.88s total GPU, 2.95s total wall, 710x 
Pass: Batch: 4.072323ms GPU, 2.89s total GPU, 2.89s total wall, 710x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.726583ms GPU, 2.750037ms CPU, 1.02s total GPU, 1.06s total wall, 374x 
Pass: Batch: 2.712242ms GPU, 1.01s total GPU, 1.01s total wall, 374x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.299917ms GPU, 2.324951ms CPU, 1.27s total GPU, 1.33s total wall, 552x 
Pass: Batch: 2.297771ms GPU, 1.27s total GPU, 1.27s total wall, 552x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.404775ms GPU, 3.429186ms CPU, 1.31s total GPU, 1.35s total wall, 384x 
Pass: Batch: 3.402627ms GPU, 1.31s total GPU, 1.31s total wall, 384x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.458628ms GPU, 3.483791ms CPU, 1.77s total GPU, 1.83s total wall, 512x 
Pass: Batch: 3.456618ms GPU, 1.77s total GPU, 1.77s total wall, 512x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.054151ms GPU, 4.079166ms CPU, 1.99s total GPU, 2.05s total wall, 492x 
Pass: Batch: 4.069582ms GPU, 2.00s total GPU, 2.00s total wall, 492x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.528179ms GPU, 0.553470ms CPU, 0.25s total GPU, 0.30s total wall, 464x 
Pass: Batch: 0.533064ms GPU, 0.53s total GPU, 0.53s total wall, 992x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.992122ms GPU, 1.016130ms CPU, 0.55s total GPU, 0.61s total wall, 552x 
Pass: Batch: 1.001248ms GPU, 0.55s total GPU, 0.55s total wall, 552x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.105663ms GPU, 1.130259ms CPU, 0.38s total GPU, 0.41s total wall, 340x 
Pass: Batch: 1.101958ms GPU, 0.52s total GPU, 0.52s total wall, 475x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.864548ms GPU, 0.890849ms CPU, 0.35s total GPU, 0.40s total wall, 406x 
Pass: Batch: 0.869479ms GPU, 0.53s total GPU, 0.53s total wall, 606x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.000276ms GPU, 1.025335ms CPU, 0.34s total GPU, 0.38s total wall, 342x 
Pass: Batch: 1.006906ms GPU, 0.53s total GPU, 0.53s total wall, 525x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.932732ms GPU, 0.957022ms CPU, 0.33s total GPU, 0.37s total wall, 354x 
Pass: Batch: 0.939247ms GPU, 0.53s total GPU, 0.53s total wall, 562x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.082268ms GPU, 1.107008ms CPU, 0.40s total GPU, 0.44s total wall, 368x 
Pass: Batch: 1.093997ms GPU, 0.53s total GPU, 0.53s total wall, 486x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.148450ms GPU, 1.172229ms CPU, 0.41s total GPU, 0.45s total wall, 356x 
Pass: Batch: 1.156457ms GPU, 0.53s total GPU, 0.53s total wall, 457x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.293213ms GPU, 1.317050ms CPU, 0.46s total GPU, 0.50s total wall, 356x 
Pass: Batch: 1.307507ms GPU, 0.53s total GPU, 0.53s total wall, 406x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.460082ms GPU, 1.485518ms CPU, 0.52s total GPU, 0.56s total wall, 354x 
Pass: Batch: 1.471072ms GPU, 0.53s total GPU, 0.53s total wall, 360x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.673976ms GPU, 1.697822ms CPU, 0.61s total GPU, 0.65s total wall, 362x 
Pass: Batch: 1.691294ms GPU, 0.61s total GPU, 0.61s total wall, 362x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.864652ms GPU, 0.895770ms CPU, 0.53s total GPU, 0.60s total wall, 610x 
Pass: Batch: 0.874985ms GPU, 0.53s total GPU, 0.53s total wall, 610x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.854578ms GPU, 0.881572ms CPU, 0.35s total GPU, 0.39s total wall, 404x 
Pass: Batch: 0.863265ms GPU, 0.53s total GPU, 0.53s total wall, 615x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.515573ms GPU, 1.539685ms CPU, 0.54s total GPU, 0.58s total wall, 358x 
Pass: Batch: 1.532822ms GPU, 0.55s total GPU, 0.55s total wall, 358x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.527736ms GPU, 2.551772ms CPU, 0.98s total GPU, 1.02s total wall, 386x 
Pass: Batch: 2.526055ms GPU, 0.98s total GPU, 0.98s total wall, 386x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.812461ms GPU, 2.837274ms CPU, 2.05s total GPU, 2.13s total wall, 730x 
Pass: Batch: 2.822638ms GPU, 2.06s total GPU, 2.06s total wall, 730x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.526813ms GPU, 2.551366ms CPU, 1.26s total GPU, 1.31s total wall, 498x 
Pass: Batch: 2.538914ms GPU, 1.26s total GPU, 1.26s total wall, 498x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.567151ms GPU, 1.591889ms CPU, 0.61s total GPU, 0.66s total wall, 392x 
Pass: Batch: 1.578154ms GPU, 0.62s total GPU, 0.62s total wall, 392x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.659411ms GPU, 1.683793ms CPU, 0.63s total GPU, 0.67s total wall, 380x 
Pass: Batch: 1.677336ms GPU, 0.64s total GPU, 0.64s total wall, 380x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.753539ms GPU, 2.779502ms CPU, 1.71s total GPU, 1.78s total wall, 620x 
Pass: Batch: 2.755321ms GPU, 1.71s total GPU, 1.71s total wall, 620x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 10.262352ms GPU, 10.288696ms CPU, 7.16s total GPU, 7.24s total wall, 698x 
Pass: Batch: 10.255759ms GPU, 7.16s total GPU, 7.16s total wall, 698x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 11.890460ms GPU, 11.917122ms CPU, 6.56s total GPU, 6.62s total wall, 552x 
Pass: Batch: 11.890802ms GPU, 6.56s total GPU, 6.56s total wall, 552x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.829706ms GPU, 2.854118ms CPU, 2.16s total GPU, 2.24s total wall, 762x 
Pass: Batch: 2.868366ms GPU, 2.19s total GPU, 2.19s total wall, 762x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.995829ms GPU, 3.020811ms CPU, 2.12s total GPU, 2.19s total wall, 706x 
Pass: Batch: 3.017174ms GPU, 2.13s total GPU, 2.13s total wall, 706x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 8.310406ms GPU, 8.337250ms CPU, 2.53s total GPU, 2.56s total wall, 304x 
Pass: Batch: 8.302952ms GPU, 2.52s total GPU, 2.52s total wall, 304x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.106968ms GPU, 5.131318ms CPU, 1.89s total GPU, 1.93s total wall, 370x 
Pass: Batch: 5.115254ms GPU, 1.89s total GPU, 1.89s total wall, 370x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.131447ms GPU, 2.156739ms CPU, 1.55s total GPU, 1.63s total wall, 726x 
Pass: Batch: 2.149256ms GPU, 1.56s total GPU, 1.56s total wall, 726x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.431255ms GPU, 2.455568ms CPU, 0.87s total GPU, 0.91s total wall, 358x 
Pass: Batch: 2.446133ms GPU, 0.88s total GPU, 0.88s total wall, 358x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.786034ms GPU, 2.811068ms CPU, 1.40s total GPU, 1.45s total wall, 502x 
Pass: Batch: 2.800524ms GPU, 1.41s total GPU, 1.41s total wall, 502x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.030148ms GPU, 3.055590ms CPU, 1.27s total GPU, 1.32s total wall, 420x 
Pass: Batch: 3.041826ms GPU, 1.28s total GPU, 1.28s total wall, 420x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.822079ms GPU, 3.847171ms CPU, 1.21s total GPU, 1.24s total wall, 316x 
Pass: Batch: 3.819605ms GPU, 1.21s total GPU, 1.21s total wall, 316x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.852877ms GPU, 3.879577ms CPU, 1.52s total GPU, 1.56s total wall, 394x 
Pass: Batch: 3.850430ms GPU, 1.52s total GPU, 1.52s total wall, 394x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 24.668517ms GPU, 24.695719ms CPU, 10.71s total GPU, 10.75s total wall, 434x 
Pass: Batch: 24.641060ms GPU, 10.69s total GPU, 10.69s total wall, 434x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 14.691438ms GPU, 14.716611ms CPU, 9.28s total GPU, 9.35s total wall, 632x 
Pass: Batch: 14.698627ms GPU, 9.29s total GPU, 9.29s total wall, 632x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.604372ms GPU, 1.628261ms CPU, 0.49s total GPU, 0.52s total wall, 306x 
Pass: Batch: 1.597612ms GPU, 0.52s total GPU, 0.52s total wall, 327x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.599183ms GPU, 1.623393ms CPU, 0.71s total GPU, 0.76s total wall, 446x 
Pass: Batch: 1.599157ms GPU, 0.71s total GPU, 0.71s total wall, 446x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.650491ms GPU, 1.674459ms CPU, 0.71s total GPU, 0.75s total wall, 428x 
Pass: Batch: 1.661488ms GPU, 0.71s total GPU, 0.71s total wall, 428x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.671797ms GPU, 2.696413ms CPU, 0.95s total GPU, 0.98s total wall, 354x 
Pass: Batch: 2.663427ms GPU, 0.94s total GPU, 0.94s total wall, 354x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.447037ms GPU, 1.470412ms CPU, 0.54s total GPU, 0.57s total wall, 372x 
Pass: Batch: 1.444071ms GPU, 0.54s total GPU, 0.54s total wall, 372x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.457337ms GPU, 1.480885ms CPU, 0.63s total GPU, 0.68s total wall, 434x 
Pass: Batch: 1.453183ms GPU, 0.63s total GPU, 0.63s total wall, 434x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.570799ms GPU, 1.594110ms CPU, 0.58s total GPU, 0.61s total wall, 368x 
Pass: Batch: 1.566856ms GPU, 0.58s total GPU, 0.58s total wall, 368x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.566687ms GPU, 2.591010ms CPU, 0.92s total GPU, 0.96s total wall, 360x 
Pass: Batch: 2.551344ms GPU, 0.92s total GPU, 0.92s total wall, 360x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.330967ms GPU, 3.354986ms CPU, 2.01s total GPU, 2.07s total wall, 604x 
Pass: Batch: 3.327968ms GPU, 2.01s total GPU, 2.01s total wall, 604x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.288669ms GPU, 3.313331ms CPU, 1.12s total GPU, 1.16s total wall, 342x 
Pass: Batch: 3.285288ms GPU, 1.12s total GPU, 1.12s total wall, 342x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.729117ms GPU, 3.756044ms CPU, 1.18s total GPU, 1.21s total wall, 316x 
Pass: Batch: 3.726109ms GPU, 1.18s total GPU, 1.18s total wall, 316x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.457993ms GPU, 3.481782ms CPU, 1.24s total GPU, 1.28s total wall, 360x 
Pass: Batch: 3.454129ms GPU, 1.24s total GPU, 1.24s total wall, 360x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.323928ms GPU, 3.348662ms CPU, 2.11s total GPU, 2.17s total wall, 634x 
Pass: Batch: 3.329332ms GPU, 2.11s total GPU, 2.11s total wall, 634x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.314171ms GPU, 3.338881ms CPU, 2.20s total GPU, 2.26s total wall, 664x 
Pass: Batch: 3.323748ms GPU, 2.21s total GPU, 2.21s total wall, 664x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.523124ms GPU, 3.548033ms CPU, 2.54s total GPU, 2.61s total wall, 722x 
Pass: Batch: 3.539504ms GPU, 2.56s total GPU, 2.56s total wall, 722x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.905741ms GPU, 2.929211ms CPU, 1.70s total GPU, 1.75s total wall, 584x 
Pass: Batch: 2.903201ms GPU, 1.70s total GPU, 1.70s total wall, 584x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.327119ms GPU, 3.352452ms CPU, 1.82s total GPU, 1.88s total wall, 548x 
Pass: Batch: 3.325151ms GPU, 1.82s total GPU, 1.82s total wall, 548x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.387564ms GPU, 3.418264ms CPU, 1.77s total GPU, 1.82s total wall, 522x 
Pass: Batch: 3.385901ms GPU, 1.77s total GPU, 1.77s total wall, 522x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.040233ms GPU, 5.065841ms CPU, 1.92s total GPU, 1.95s total wall, 380x 
Pass: Batch: 5.038619ms GPU, 1.91s total GPU, 1.91s total wall, 380x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.473282ms GPU, 4.498271ms CPU, 1.65s total GPU, 1.68s total wall, 368x 
Pass: Batch: 4.471697ms GPU, 1.65s total GPU, 1.65s total wall, 368x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.586614ms GPU, 0.611211ms CPU, 0.22s total GPU, 0.26s total wall, 372x 
Pass: Batch: 0.595403ms GPU, 0.52s total GPU, 0.52s total wall, 881x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.061862ms GPU, 1.085805ms CPU, 0.39s total GPU, 0.43s total wall, 368x 
Pass: Batch: 1.070917ms GPU, 0.53s total GPU, 0.53s total wall, 493x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.165265ms GPU, 1.190160ms CPU, 0.47s total GPU, 0.51s total wall, 402x 
Pass: Batch: 1.175267ms GPU, 0.53s total GPU, 0.53s total wall, 450x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.848276ms GPU, 0.873254ms CPU, 0.50s total GPU, 0.56s total wall, 594x 
Pass: Batch: 0.855397ms GPU, 0.53s total GPU, 0.53s total wall, 619x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.173384ms GPU, 1.197609ms CPU, 0.65s total GPU, 0.70s total wall, 554x 
Pass: Batch: 1.184053ms GPU, 0.66s total GPU, 0.66s total wall, 554x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.217569ms GPU, 1.241367ms CPU, 0.46s total GPU, 0.49s total wall, 374x 
Pass: Batch: 1.226973ms GPU, 0.53s total GPU, 0.53s total wall, 431x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.488146ms GPU, 1.512926ms CPU, 0.57s total GPU, 0.61s total wall, 382x 
Pass: Batch: 1.499447ms GPU, 0.57s total GPU, 0.57s total wall, 382x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.431791ms GPU, 1.456645ms CPU, 0.82s total GPU, 0.88s total wall, 574x 
Pass: Batch: 1.444853ms GPU, 0.83s total GPU, 0.83s total wall, 574x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.698427ms GPU, 1.723052ms CPU, 0.61s total GPU, 0.64s total wall, 358x 
Pass: Batch: 1.707417ms GPU, 0.61s total GPU, 0.61s total wall, 358x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.095915ms GPU, 2.120252ms CPU, 0.71s total GPU, 0.75s total wall, 340x 
Pass: Batch: 2.109353ms GPU, 0.72s total GPU, 0.72s total wall, 340x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.312941ms GPU, 2.337047ms CPU, 0.90s total GPU, 0.94s total wall, 388x 
Pass: Batch: 2.338096ms GPU, 0.91s total GPU, 0.91s total wall, 388x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.522991ms GPU, 2.547074ms CPU, 1.08s total GPU, 1.12s total wall, 428x 
Pass: Batch: 2.512767ms GPU, 1.08s total GPU, 1.08s total wall, 428x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.436441ms GPU, 2.460897ms CPU, 0.99s total GPU, 1.03s total wall, 406x 
Pass: Batch: 2.413503ms GPU, 0.98s total GPU, 0.98s total wall, 406x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.687326ms GPU, 1.711460ms CPU, 0.88s total GPU, 0.93s total wall, 522x 
Pass: Batch: 1.687467ms GPU, 0.88s total GPU, 0.88s total wall, 522x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.855673ms GPU, 3.881540ms CPU, 1.64s total GPU, 1.69s total wall, 426x 
Pass: Batch: 3.853836ms GPU, 1.64s total GPU, 1.64s total wall, 426x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.200993ms GPU, 4.224809ms CPU, 1.47s total GPU, 1.50s total wall, 350x 
Pass: Batch: 4.199591ms GPU, 1.47s total GPU, 1.47s total wall, 350x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.483347ms GPU, 2.507910ms CPU, 0.89s total GPU, 0.93s total wall, 360x 
Pass: Batch: 2.485971ms GPU, 0.89s total GPU, 0.90s total wall, 360x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.537702ms GPU, 7.562926ms CPU, 2.64s total GPU, 2.67s total wall, 350x 
Pass: Batch: 7.533597ms GPU, 2.64s total GPU, 2.64s total wall, 350x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.042066ms GPU, 9.067918ms CPU, 4.36s total GPU, 4.41s total wall, 482x 
Pass: Batch: 9.040562ms GPU, 4.36s total GPU, 4.36s total wall, 482x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.253480ms GPU, 6.278077ms CPU, 3.68s total GPU, 3.74s total wall, 588x 
Pass: Batch: 6.238884ms GPU, 3.67s total GPU, 3.67s total wall, 588x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 32.167165ms GPU, 32.193085ms CPU, 14.96s total GPU, 15.00s total wall, 465x 
Pass: Batch: 32.163146ms GPU, 14.96s total GPU, 14.96s total wall, 465x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 31.951175ms GPU, 31.978192ms CPU, 14.95s total GPU, 15.00s total wall, 468x 
Pass: Batch: 31.949300ms GPU, 14.95s total GPU, 14.95s total wall, 468x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 14.495505ms GPU, 14.520985ms CPU, 11.16s total GPU, 11.24s total wall, 770x 
Pass: Batch: 14.475113ms GPU, 11.15s total GPU, 11.15s total wall, 770x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.968626ms GPU, 5.993677ms CPU, 4.39s total GPU, 4.47s total wall, 736x 
Pass: Batch: 5.984951ms GPU, 4.40s total GPU, 4.41s total wall, 736x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.536333ms GPU, 15.563073ms CPU, 5.31s total GPU, 5.35s total wall, 342x 
Pass: Batch: 15.527118ms GPU, 5.31s total GPU, 5.31s total wall, 342x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 21.270131ms GPU, 21.295710ms CPU, 12.04s total GPU, 12.09s total wall, 566x 
Pass: Batch: 21.248446ms GPU, 12.03s total GPU, 12.03s total wall, 566x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.629275ms GPU, 7.654815ms CPU, 3.78s total GPU, 3.83s total wall, 496x 
Pass: Batch: 7.718458ms GPU, 3.83s total GPU, 3.83s total wall, 496x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.940987ms GPU, 7.966264ms CPU, 2.51s total GPU, 2.54s total wall, 316x 
Pass: Batch: 7.939426ms GPU, 2.51s total GPU, 2.51s total wall, 316x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.719938ms GPU, 9.744139ms CPU, 3.87s total GPU, 3.91s total wall, 398x 
Pass: Batch: 9.716109ms GPU, 3.87s total GPU, 3.87s total wall, 398x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.842328ms GPU, 9.868267ms CPU, 3.35s total GPU, 3.38s total wall, 340x 
Pass: Batch: 9.767351ms GPU, 3.32s total GPU, 3.32s total wall, 340x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.832711ms GPU, 10.857813ms CPU, 6.98s total GPU, 7.04s total wall, 644x 
Pass: Batch: 10.828539ms GPU, 6.97s total GPU, 6.97s total wall, 644x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.067183ms GPU, 11.092434ms CPU, 5.49s total GPU, 5.54s total wall, 496x 
Pass: Batch: 11.059342ms GPU, 5.49s total GPU, 5.49s total wall, 496x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 50.344675ms GPU, 50.373084ms CPU, 15.00s total GPU, 15.03s total wall, 298x 
Pass: Batch: 50.314400ms GPU, 14.99s total GPU, 14.99s total wall, 298x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 25.975662ms GPU, 26.001286ms CPU, 14.96s total GPU, 15.01s total wall, 576x 
Pass: Batch: 25.976111ms GPU, 14.96s total GPU, 14.96s total wall, 576x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 805306368 |     10x |   1.520 ms | 0.63% |   1.492 ms | 0.00% | 539.761G |   1053x |   1.375 ms |        0 ULP |
|              DF64_48b | 805306368 |    494x | 425.998 us | 1.58% | 402.021 us | 1.02% |   2.003T |   1291x | 410.053 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 805306368 |    534x | 255.211 us | 2.56% | 231.312 us | 1.99% |   3.481T |   2264x | 231.507 us | rel 8.22e-15 |
|              TF72_72b | 805306368 |    616x | 926.648 us | 1.65% | 901.847 us | 1.61% | 892.952G |    616x | 919.296 us | rel 4.54e-15 |
|             uFP64_61b | 805306368 |    656x | 806.516 us | 1.33% | 782.053 us | 1.17% |   1.030T |    673x | 775.354 us | rel 4.54e-15 |
|        uFP64_DualPipe | 805306368 |    320x | 607.220 us | 0.49% | 583.151 us | 0.10% |   1.381T |    893x | 583.131 us |       finite |
|           uFP64_Exact | 805306368 |    388x |   1.014 ms | 0.35% | 990.159 us | 0.06% | 813.310G |    529x |   1.006 ms |        0 ULP |
|    uFP64_Exact_Native | 805306368 |    410x |   1.031 ms | 0.86% |   1.007 ms | 0.80% | 799.868G |    522x |   1.015 ms |        0 ULP |
|             SoftFloat | 805306368 |    356x |   2.215 ms | 0.82% |   2.190 ms | 0.79% | 367.674G |    356x |   2.180 ms |        0 ULP |
|          Mesa_float64 | 805306368 |    666x |   2.683 ms | 0.32% |   2.658 ms | 0.14% | 302.977G |    666x |   2.656 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 603979776 |    730x | 532.448 us | 0.92% | 508.393 us | 0.30% |   1.188T |   1021x | 515.205 us |       finite |
|             BFP64_58b | 805306368 |    642x | 102.843 us | 6.06% |  78.433 us | 1.38% |  10.267T |  19272x |  75.397 us |       finite |
|      CCCL_fp64emu_mid | 805306368 |    532x |   1.503 ms | 0.44% |   1.479 ms | 0.08% | 544.667G |    532x |   1.478 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 805306368 |    524x |   2.449 ms | 0.23% |   2.424 ms | 0.03% | 332.238G |    524x |   2.423 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 805306368 |    390x |   1.214 ms | 0.37% |   1.190 ms | 0.05% | 676.721G |    440x |   1.188 ms | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 805306368 |    348x |   1.678 ms | 0.20% |   1.654 ms | 0.04% | 486.929G |    348x |   1.652 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 |  805306368 |    376x |   1.388 ms | 0.53% |   1.363 ms | 0.22% | 590.843G |    385x |   1.360 ms |        0 ULP |
|              DF64_48b |  805306368 |    428x | 186.727 us | 2.99% | 162.304 us | 0.55% |   4.962T |   3172x | 162.969 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid |  805306368 |    730x | 188.549 us | 2.02% | 165.065 us | 1.82% |   4.879T |   3175x | 167.777 us | rel 1.18e-13 |
|              TF72_72b |  805306368 |    512x |   1.068 ms | 1.51% |   1.043 ms | 1.44% | 772.150G |    512x |   1.052 ms | rel 1.33e-15 |
|         TF64_Anchored |  805306368 |    382x | 551.659 us | 1.62% | 527.233 us | 1.16% |   1.527T |    996x | 533.931 us | rel 1.33e-15 |
|         TF64_DualPipe |  528482304 |    566x | 304.951 us | 1.68% | 280.866 us | 0.99% |   1.882T |   1850x | 287.570 us |       finite |
|             uFP64_61b |  805306368 |    524x | 457.249 us | 1.96% | 432.375 us | 1.57% |   1.863T |   1220x | 431.472 us | rel 2.22e-15 |
|        uFP64_DualPipe |  805306368 |    488x | 383.918 us | 1.71% | 359.727 us | 0.86% |   2.239T |   1447x | 359.770 us |       finite |
|           uFP64_Exact |  805306368 |    382x | 892.472 us | 1.76% | 859.125 us | 0.07% | 937.357G |    609x | 856.980 us |        0 ULP |
|    uFP64_Exact_Native |  805306368 |    314x | 903.301 us | 0.81% | 875.886 us | 0.07% | 919.420G |    597x | 874.100 us |        0 ULP |
|             SoftFloat |  805306368 |    474x |   1.902 ms | 0.94% |   1.870 ms | 0.04% | 430.699G |    474x |   1.868 ms |        0 ULP |
|          Mesa_float64 |  805306368 |    428x |   2.250 ms | 0.10% |   2.226 ms | 0.08% | 361.829G |    428x |   2.224 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  603979776 |    508x | 461.833 us | 0.93% | 438.164 us | 0.71% |   1.378T |   1195x | 443.138 us |       finite |
|             BFP64_58b |  805306368 |    700x | 332.596 us | 2.58% | 306.807 us | 1.22% |   2.625T |   1701x | 309.970 us |       finite |
|        BFP64_DualPipe | 1207959552 |    500x | 411.829 us | 2.72% | 382.449 us | 1.51% |   3.158T |   1370x | 377.685 us |       finite |
|      CCCL_fp64emu_mid |  805306368 |    328x | 824.167 us | 0.73% | 798.921 us | 0.09% |   1.008T |    654x | 810.681 us | rel 3.09e-14 |
|     CCCL_fp64emu_high |  805306368 |    336x |   2.018 ms | 0.62% |   1.993 ms | 0.56% | 404.146G |    336x |   1.988 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid |  805306368 |    450x | 459.978 us | 1.93% | 433.873 us | 0.13% |   1.856T |   1200x | 440.861 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high |  805306368 |    428x | 910.203 us | 0.93% | 881.336 us | 0.81% | 913.734G |    597x | 889.679 us | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA GeForce RTX 4090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 |  805306368 |    380x |   1.395 ms | 1.21% |   1.369 ms | 1.12% | 588.138G |    385x |   1.361 ms |        0 ULP |
|          DF64_Kouya26_48b |  805306368 |    550x | 388.231 us | 1.91% | 363.804 us | 1.48% |   2.214T |   1456x | 371.922 us | rel 6.59e-14 |
|              DF64_Opt_48b |  805306368 |    388x | 365.394 us | 1.16% | 341.182 us | 0.63% |   2.360T |   1520x | 350.639 us | rel 8.89e-14 |
|             DF64_Lazy_48b |  805306368 |    572x | 243.036 us | 4.06% | 216.571 us | 1.18% |   3.718T |   2413x | 219.144 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid |  805306368 |    632x | 343.369 us | 2.95% | 318.205 us | 1.36% |   2.531T |   1637x | 324.771 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low |  805306368 |    386x | 317.083 us | 1.57% | 292.100 us | 0.97% |   2.757T |   1778x | 296.611 us | rel 4.06e-13 |
|          TF72_Kouya26_72b |  805306368 |    568x |   1.577 ms | 0.59% |   1.552 ms | 0.46% | 518.960G |    568x |   1.570 ms | rel 8.68e-16 |
|                 uFP64_61b |  805306368 |    454x |   1.227 ms | 1.46% |   1.202 ms | 1.43% | 669.740G |    454x |   1.194 ms | rel 1.08e-15 |
|            uFP64_DualPipe | 1006632960 |    482x | 938.850 us | 0.63% | 914.123 us | 0.07% |   1.101T |    573x | 925.780 us |       finite |
|               uFP64_Exact |  805306368 |    446x |   1.675 ms | 0.90% |   1.651 ms | 0.85% | 487.770G |    446x |   1.667 ms |        0 ULP |
|        uFP64_Exact_Native |  805306368 |    348x |   1.692 ms | 0.64% |   1.667 ms | 0.55% | 483.052G |    348x |   1.678 ms |        0 ULP |
|                 SoftFloat |  805306368 |    416x |   3.560 ms | 0.42% |   3.535 ms | 0.40% | 227.785G |    416x |   3.531 ms |        0 ULP |
|      uFP64_Exact_DualPipe |  805306368 |    384x | 857.271 us | 0.96% | 832.046 us | 0.41% | 967.863G |    627x | 841.310 us |       finite |
|        BFP64_SplitAcc_58b |  805306368 |    532x | 327.369 us | 1.76% | 303.171 us | 1.12% |   2.656T |   1724x | 299.800 us |       finite |
|            BFP64_DualPipe | 1811939328 |    330x | 637.719 us | 1.36% | 611.700 us | 0.09% |   2.962T |    853x | 610.122 us |       finite |
|            TC_FP64_MMA_S8 |  805306368 |    572x | 172.269 us | 3.20% | 148.058 us | 0.60% |   5.439T |   3472x | 145.339 us |       finite |
|             Ozaki2_CRT_S8 | 3221225472 |    456x | 172.510 us | 3.39% | 148.277 us | 0.29% |  21.724T |   3449x | 146.596 us |       finite |
|           Ozaki2_DualPipe | 1654652928 |    368x | 105.833 us | 3.00% |  82.088 us | 0.45% |  20.157T |  18171x |  80.219 us |       finite |
|     TriPipe_TC_BFP_Native | 2013265920 |    316x | 545.328 us | 1.01% | 520.855 us | 0.09% |   3.865T |   1003x | 519.124 us |       finite |
|      CCCL_fp64emu_mid_mad |  805306368 |    412x |   2.985 ms | 0.27% |   2.960 ms | 0.16% | 272.048G |    412x |   2.960 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma |  805306368 |    358x |   4.648 ms | 0.13% |   4.624 ms | 0.03% | 174.172G |    358x |   4.622 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad |  805306368 |    650x |   1.692 ms | 0.18% |   1.668 ms | 0.06% | 482.886G |    650x |   1.666 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  805306368 |    480x |   3.279 ms | 0.18% |   3.254 ms | 0.06% | 247.519G |    480x |   3.268 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  805306368 |    386x |   3.285 ms | 0.50% |   3.260 ms | 0.47% | 247.018G |    386x |   3.261 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 4090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 201326592 |    354x |   2.574 ms | 0.64% |   2.549 ms | 0.60% |  78.980G |    354x |   2.542 ms |        0 ULP |
|  sqrt |          Native_FP64 | 201326592 |    348x |   2.578 ms | 0.37% |   2.552 ms | 0.02% |  78.877G |    348x |   2.551 ms |        0 ULP |
| rsqrt |          Native_FP64 | 201326592 |    444x |   1.672 ms | 0.39% |   1.647 ms | 0.03% | 122.246G |    444x |   1.646 ms |        0 ULP |
|   div |         DF64_Opt_48b | 201326592 |    386x | 116.195 us | 2.39% |  92.507 us | 0.69% |   2.176T |   5412x |  94.243 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 201326592 |    634x | 116.935 us | 4.44% |  93.094 us | 2.46% |   2.163T |   5526x |  94.409 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 201326592 |    588x | 249.709 us | 2.86% | 225.637 us | 2.70% | 892.257G |   2328x | 219.111 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 201326592 |    330x | 238.507 us | 4.32% | 212.038 us | 0.20% | 949.486G |   2436x | 211.417 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 201326592 |    502x | 473.278 us | 1.08% | 449.502 us | 0.69% | 447.888G |   1168x | 449.949 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 201326592 |    696x | 309.113 us | 1.38% | 285.184 us | 0.66% | 705.954G |   1829x | 285.622 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 201326592 |    634x | 313.009 us | 2.51% | 288.219 us | 1.26% | 698.519G |   1821x | 287.147 us |        0 ULP |
|   div |       uFP64_DualPipe | 113246208 |     10x | 264.319 us | 4.89% | 236.544 us | 0.00% | 478.753G |   2177x | 234.801 us |       finite |
|   div |          uFP64_Exact | 201326592 |    454x | 598.354 us | 0.73% | 574.360 us | 0.27% | 350.523G |    909x | 576.611 us |        0 ULP |
|  sqrt |          uFP64_Exact | 201326592 |    342x | 421.281 us | 0.92% | 397.430 us | 0.37% | 506.571G |   1308x | 403.336 us |        0 ULP |
| rsqrt |          uFP64_Exact | 201326592 |    464x | 328.760 us | 1.81% | 304.588 us | 1.30% | 660.981G |   1696x | 303.896 us |        0 ULP |
|   div |   uFP64_Exact_Native | 201326592 |    374x | 602.103 us | 1.29% | 576.701 us | 0.09% | 349.100G |    906x | 575.334 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 201326592 |    346x | 421.621 us | 1.15% | 397.610 us | 0.46% | 506.342G |   1311x | 403.540 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 201326592 |    574x | 328.805 us | 1.90% | 304.859 us | 1.14% | 660.393G |   1713x | 301.672 us |        0 ULP |
|   div |            SoftFloat | 201326592 |    396x |   1.100 ms | 0.44% |   1.076 ms | 0.18% | 187.141G |    487x |   1.074 ms |        0 ULP |
|  sqrt |            SoftFloat | 201326592 |    362x | 856.880 us | 0.49% | 832.849 us | 0.07% | 241.732G |    628x | 831.013 us |        0 ULP |
|  sqrt |         Mesa_float64 | 201326592 |    410x |   1.613 ms | 0.39% |   1.588 ms | 0.27% | 126.762G |    410x |   1.604 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 119537664 |    446x | 324.150 us | 2.57% | 299.002 us | 0.17% | 399.789G |   1724x | 305.449 us |       finite |
|   div |    CCCL_fp64emu_high | 201326592 |    326x |   1.140 ms | 1.02% |   1.116 ms | 0.94% | 180.384G |    474x |   1.115 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 201326592 |    322x |   1.095 ms | 0.95% |   1.069 ms | 0.54% | 188.277G |    490x |   1.065 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 201326592 |    622x |   2.207 ms | 0.49% |   2.182 ms | 0.40% |  92.280G |    622x |   2.181 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 201326592 |    350x |   1.050 ms | 0.40% |   1.026 ms | 0.05% | 196.302G |    511x |   1.028 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 201326592 |    324x | 963.145 us | 0.65% | 938.799 us | 0.45% | 214.451G |    558x | 935.485 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 201326592 |    760x |   1.888 ms | 0.84% |   1.858 ms | 0.37% | 108.342G |    760x |   1.876 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA GeForce RTX 4090

|      Op       | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |        Native_FP64 | 100663296 |    416x |   5.152 ms | 0.40% |   5.126 ms | 0.40% |  19.637G |    416x |   5.121 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 100663296 |    438x |   5.488 ms | 0.05% |   5.464 ms | 0.01% |  18.424G |    438x |   5.463 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 100663296 |    376x |   5.488 ms | 0.03% |   5.464 ms | 0.01% |  18.423G |    376x |   5.463 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 100663296 |    314x |   8.859 ms | 0.13% |   8.832 ms | 0.06% |  11.397G |    314x |   8.829 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 100663296 |    332x |   2.731 ms | 0.32% |   2.705 ms | 0.01% |  37.219G |    332x |   2.703 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 100663296 |    462x |   2.902 ms | 0.40% |   2.871 ms | 0.02% |  35.056G |    462x |   2.870 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 100663296 |    386x |   3.065 ms | 0.16% |   3.040 ms | 0.01% |  33.109G |    386x |   3.039 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 100663296 |    306x |   3.359 ms | 0.35% |   3.331 ms | 0.02% |  30.222G |    306x |   3.329 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 100663296 |    536x |   3.123 ms | 0.27% |   3.097 ms | 0.02% |  32.501G |    536x |   3.096 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 100663296 |    476x |   3.115 ms | 0.12% |   3.091 ms | 0.02% |  32.571G |    476x |   3.089 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 100663296 |    390x |   4.374 ms | 0.12% |   4.349 ms | 0.01% |  23.145G |    390x |   4.348 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 100663296 |    518x |   4.210 ms | 0.20% |   4.184 ms | 0.01% |  24.060G |    518x |   4.182 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 100663296 |    312x |   3.137 ms | 0.33% |   3.111 ms | 0.02% |  32.354G |    312x |   3.110 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 100663296 |    376x |   2.833 ms | 0.18% |   2.808 ms | 0.02% |  35.845G |    376x |   2.807 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 100663296 |    362x |   4.528 ms | 0.16% |   4.503 ms | 0.01% |  22.357G |    362x |   4.501 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 100663296 |    442x |   4.221 ms | 0.13% |   4.196 ms | 0.01% |  23.989G |    442x |   4.195 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 100663296 |    308x |   6.325 ms | 0.12% |   6.299 ms | 0.01% |  15.980G |    308x |   6.298 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 100663296 |    302x |   7.138 ms | 0.13% |   7.111 ms | 0.01% |  14.155G |    302x |   7.110 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 100663296 |    304x |   7.271 ms | 0.11% |   7.245 ms | 0.01% |  13.894G |    304x |   7.243 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 100663296 |    414x |  14.229 ms | 0.04% |  14.203 ms | 0.00% |   7.087G |    414x |  14.202 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 100663296 |    540x |  14.229 ms | 0.05% |  14.204 ms | 0.00% |   7.087G |    540x |  14.202 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 100663296 |    428x |   2.612 ms | 0.13% |   2.588 ms | 0.02% |  38.897G |    428x |   2.586 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 100663296 |    368x |   2.789 ms | 0.11% |   2.765 ms | 0.02% |  36.405G |    368x |   2.763 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 100663296 |    368x |   2.524 ms | 0.30% |   2.499 ms | 0.02% |  40.282G |    368x |   2.497 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 100663296 |    378x |   2.005 ms | 0.19% |   1.981 ms | 0.02% |  50.807G |    378x |   1.980 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 100663296 |    322x |   3.698 ms | 0.16% |   3.673 ms | 0.01% |  27.403G |    322x |   3.672 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 100663296 |    322x |   4.537 ms | 0.11% |   4.512 ms | 0.01% |  22.309G |    322x |   4.511 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 100663296 |    338x |   3.715 ms | 0.26% |   3.688 ms | 0.01% |  27.298G |    338x |   3.686 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 100663296 |    370x |   4.552 ms | 0.06% |   4.528 ms | 0.01% |  22.233G |    370x |   4.526 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 100663296 |    398x |   5.851 ms | 0.08% |   5.826 ms | 0.01% |  17.278G |    398x |   5.824 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 100663296 |    386x |   5.513 ms | 0.15% |   5.487 ms | 0.01% |  18.346G |    386x |   5.485 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 100663296 |    388x |   1.691 ms | 0.47% |   1.666 ms | 0.03% |  60.411G |    388x |   1.665 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 100663296 |    438x |   3.682 ms | 0.19% |   3.657 ms | 0.01% |  27.529G |    438x |   3.655 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 100663296 |    324x |   6.311 ms | 0.13% |   6.285 ms | 0.01% |  16.016G |    324x |   6.284 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 100663296 |    450x |  10.966 ms | 0.05% |  10.942 ms | 0.00% |   9.200G |    450x |  10.940 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 100663296 |    458x |   7.069 ms | 0.09% |   7.044 ms | 0.01% |  14.291G |    458x |   7.042 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 100663296 |    320x |   7.067 ms | 0.10% |   7.041 ms | 0.01% |  14.296G |    320x |   7.040 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 100663296 |    468x |   7.674 ms | 0.09% |   7.649 ms | 0.01% |  13.161G |    468x |   7.647 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 100663296 |    474x |  10.420 ms | 0.65% |  10.388 ms | 0.00% |   9.691G |    474x |  10.386 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 100663296 |    486x |   6.923 ms | 0.04% |   6.900 ms | 0.01% |  14.590G |    486x |   6.898 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 100663296 |    456x |   8.333 ms | 0.05% |   8.308 ms | 0.01% |  12.116G |    456x |   8.306 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 100663296 |    426x |   8.827 ms | 0.04% |   8.802 ms | 0.01% |  11.436G |    426x |   8.801 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 100663296 |    338x |  12.226 ms | 0.04% |  12.202 ms | 0.03% |   8.250G |    338x |  12.200 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 100663296 |    344x |   9.483 ms | 0.06% |   9.458 ms | 0.01% |  10.644G |    344x |   9.456 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 100663296 |    338x |  11.690 ms | 0.05% |  11.665 ms | 0.02% |   8.630G |    338x |  11.663 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 100663296 |    408x |   5.437 ms | 0.11% |   5.412 ms | 0.01% |  18.600G |    408x |   5.410 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 100663296 |     10x |   3.394 ms | 0.33% |   3.366 ms | 0.00% |  29.907G |    156x |   3.364 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 100663296 |    492x |   3.531 ms | 0.11% |   3.507 ms | 0.01% |  28.705G |    492x |   3.505 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 100663296 |    520x |   3.722 ms | 0.16% |   3.698 ms | 0.01% |  27.222G |    520x |   3.696 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 100663296 |    364x |   3.722 ms | 0.14% |   3.697 ms | 0.01% |  27.228G |    364x |   3.696 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 100663296 |     10x |  11.496 ms | 0.10% |  11.466 ms | 0.00% |   8.779G |     45x |  11.464 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 100663296 |    430x |  12.270 ms | 0.06% |  12.245 ms | 0.00% |   8.221G |    430x |  12.243 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 100663296 |    309x |  48.522 ms | 0.01% |  48.496 ms | 0.00% |   2.076G |    309x |  48.495 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 100663296 |    374x |  27.284 ms | 0.01% |  27.259 ms | 0.00% |   3.693G |    374x |  27.257 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 100663296 |    428x |   5.303 ms | 0.09% |   5.279 ms | 0.01% |  19.069G |    428x |   5.277 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 100663296 |    604x |   5.642 ms | 0.04% |   5.618 ms | 0.01% |  17.918G |    604x |   5.616 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 100663296 |    362x |   5.642 ms | 0.03% |   5.618 ms | 0.01% |  17.918G |    362x |   5.616 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 100663296 |    364x |   9.030 ms | 0.05% |   9.005 ms | 0.01% |  11.178G |    364x |   9.003 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 100663296 |    330x |   2.903 ms | 0.49% |   2.871 ms | 0.01% |  35.057G |    330x |   2.870 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 100663296 |    354x |   3.062 ms | 0.13% |   3.038 ms | 0.02% |  33.137G |    354x |   3.036 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 100663296 |    306x |   3.230 ms | 0.14% |   3.206 ms | 0.01% |  31.397G |    306x |   3.205 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 100663296 |    382x |   3.866 ms | 0.13% |   3.842 ms | 0.01% |  26.201G |    382x |   3.840 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 100663296 |    416x |   3.325 ms | 0.16% |   3.300 ms | 0.02% |  30.501G |    416x |   3.298 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 100663296 |    446x |   3.326 ms | 0.11% |   3.302 ms | 0.03% |  30.489G |    446x |   3.300 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 100663296 |    376x |   5.789 ms | 0.13% |   5.764 ms | 0.02% |  17.465G |    376x |   5.762 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 100663296 |    416x |   4.372 ms | 0.05% |   4.348 ms | 0.01% |  23.152G |    416x |   4.346 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 100663296 |    480x |   3.293 ms | 0.14% |   3.269 ms | 0.02% |  30.791G |    480x |   3.266 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 100663296 |    344x |   2.998 ms | 0.13% |   2.975 ms | 0.03% |  33.842G |    344x |   2.972 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 100663296 |    418x |   4.691 ms | 0.18% |   4.665 ms | 0.01% |  21.579G |    418x |   4.663 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 100663296 |    336x |   5.017 ms | 0.14% |   4.992 ms | 0.01% |  20.166G |    336x |   4.990 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 100663296 |    550x |   6.489 ms | 0.09% |   6.463 ms | 0.02% |  15.575G |    550x |   6.462 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 100663296 |    318x |   7.303 ms | 0.01% |   7.279 ms | 0.01% |  13.829G |    318x |   7.278 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 100663296 |    490x |   7.803 ms | 0.03% |   7.779 ms | 0.01% |  12.940G |    490x |   7.778 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 100663296 |    354x |  14.371 ms | 0.03% |  14.346 ms | 0.00% |   7.017G |    354x |  14.345 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 100663296 |    410x |  14.543 ms | 0.02% |  14.518 ms | 0.00% |   6.934G |    410x |  14.546 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 100663296 |    434x |   2.797 ms | 0.14% |   2.773 ms | 0.01% |  36.302G |    434x |   2.771 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 100663296 |    420x |   2.975 ms | 0.24% |   2.950 ms | 0.02% |  34.119G |    420x |   2.949 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 100663296 |    322x |   2.700 ms | 0.23% |   2.675 ms | 0.02% |  37.625G |    322x |   2.674 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 100663296 |    302x |   2.189 ms | 0.43% |   2.164 ms | 0.02% |  46.517G |    302x |   2.162 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 100663296 |    322x |   3.879 ms | 0.20% |   3.854 ms | 0.01% |  26.120G |    322x |   3.852 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 100663296 |    324x |   4.717 ms | 0.13% |   4.692 ms | 0.01% |  21.453G |    324x |   4.691 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 100663296 |    334x |   3.899 ms | 0.36% |   3.868 ms | 0.01% |  26.025G |    334x |   3.866 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 100663296 |    332x |   4.733 ms | 0.12% |   4.708 ms | 0.01% |  21.381G |    332x |   4.706 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 100663296 |    470x |   6.023 ms | 0.10% |   5.998 ms | 0.01% |  16.782G |    470x |   5.997 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 100663296 |    374x |   5.684 ms | 0.10% |   5.659 ms | 0.01% |  17.789G |    374x |   5.657 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 100663296 |    402x |   6.767 ms | 0.07% |   6.742 ms | 0.01% |  14.931G |    402x |   6.740 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 100663296 |    382x |   3.861 ms | 0.22% |   3.836 ms | 0.01% |  26.243G |    382x |   3.834 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 100663296 |    434x |   6.499 ms | 0.03% |   6.475 ms | 0.01% |  15.545G |    434x |   6.474 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 100663296 |    392x |  11.158 ms | 0.02% |  11.134 ms | 0.00% |   9.041G |    392x |  11.132 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 100663296 |    478x |  10.816 ms | 0.09% |  10.787 ms | 0.00% |   9.332G |    478x |  10.786 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 100663296 |    552x |   7.255 ms | 0.15% |   7.227 ms | 0.01% |  13.928G |    552x |   7.226 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 100663296 |    520x |   7.854 ms | 0.08% |   7.829 ms | 0.01% |  12.858G |    520x |   7.827 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 100663296 |    316x |  10.594 ms | 0.01% |  10.570 ms | 0.00% |   9.524G |    316x |  10.568 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 100663296 |    378x |  12.723 ms | 0.07% |  12.695 ms | 0.00% |   7.929G |    378x |  12.694 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 100663296 |    398x |   8.514 ms | 0.08% |   8.489 ms | 0.01% |  11.859G |    398x |   8.487 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 100663296 |    468x |   9.010 ms | 0.10% |   8.984 ms | 0.00% |  11.205G |    468x |   8.982 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 100663296 |    360x |  12.442 ms | 0.04% |  12.417 ms | 0.00% |   8.107G |    360x |  12.415 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 100663296 |    582x |   9.691 ms | 0.08% |   9.664 ms | 0.01% |  10.416G |    582x |   9.663 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 100663296 |    308x |  28.357 ms | 0.02% |  28.330 ms | 0.00% |   3.553G |    308x |  28.328 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 100663296 |    311x |  48.170 ms | 0.02% |  48.141 ms | 0.00% |   2.091G |    311x |  48.140 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 100663296 |    360x |  10.927 ms | 0.07% |  10.895 ms | 0.00% |   9.239G |    360x |  10.894 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 100663296 |    350x |  11.061 ms | 0.04% |  11.036 ms | 0.00% |   9.121G |    350x |  11.034 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 100663296 |    374x |  17.004 ms | 0.05% |  16.978 ms | 0.01% |   5.929G |    374x |  16.976 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 100663296 |    366x |  17.169 ms | 0.04% |  17.143 ms | 0.00% |   5.872G |    366x |  17.142 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 100663296 |    354x |  23.258 ms | 0.02% |  23.233 ms | 0.01% |   4.333G |    354x |  23.231 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 100663296 |    568x |  26.345 ms | 0.01% |  26.320 ms | 0.00% |   3.825G |    568x |  26.319 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 100663296 |    193x |  78.003 ms | 0.01% |  77.975 ms | 0.00% |   1.291G |    193x |  77.973 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 100663296 |    282x |  53.256 ms | 0.05% |  53.229 ms | 0.05% |   1.891G |    282x |  53.223 ms |        0 ULP |              - |
|           log | Narrow |        uFP64_Exact | 100663296 |    842x |   2.569 ms | 1.25% |   2.544 ms | 1.23% |  39.561G |    842x |   2.565 ms | rel 1.54e-16 |  0.0008% (794) |
|          log2 | Narrow |        uFP64_Exact | 100663296 |    608x |   2.683 ms | 0.83% |   2.658 ms | 0.82% |  37.869G |    608x |   2.667 ms | rel 4.11e-16 |  0.0008% (770) |
|         log10 | Narrow |        uFP64_Exact | 100663296 |    652x |   2.769 ms | 0.63% |   2.744 ms | 0.61% |  36.682G |    652x |   2.744 ms | rel 3.50e-16 |  0.0007% (716) |
|         log1p | Narrow |        uFP64_Exact | 100663296 |    604x |   3.368 ms | 0.51% |   3.343 ms | 0.49% |  30.114G |    604x |   3.345 ms | rel 2.87e-16 |  0.0008% (807) |
|           exp | Narrow |        uFP64_Exact | 100663296 |    410x |   1.840 ms | 0.57% |   1.816 ms | 0.51% |  55.442G |    410x |   1.819 ms | rel 2.70e-16 |  0.0001% (105) |
|          exp2 | Narrow |        uFP64_Exact | 100663296 |    650x |   1.938 ms | 0.37% |   1.914 ms | 0.27% |  52.599G |    650x |   1.920 ms | rel 3.17e-16 |  0.0001% (100) |
|         exp10 | Narrow |        uFP64_Exact | 100663296 |    486x |   1.913 ms | 0.50% |   1.884 ms | 0.25% |  53.421G |    486x |   1.896 ms | rel 2.72e-16 |   0.0001% (55) |
|         expm1 | Narrow |        uFP64_Exact | 100663296 |    406x |   2.079 ms | 0.44% |   2.053 ms | 0.23% |  49.023G |    406x |   2.067 ms | rel 3.48e-16 |  0.0004% (391) |
|           sin | Narrow |        uFP64_Exact | 100663296 |    484x |   2.051 ms | 0.37% |   2.027 ms | 0.30% |  49.668G |    484x |   2.026 ms | rel 2.38e-16 |  0.0001% (140) |
|           cos | Narrow |        uFP64_Exact | 100663296 |    746x |   1.837 ms | 0.63% |   1.813 ms | 0.58% |  55.529G |    746x |   1.823 ms | rel 2.58e-16 |  0.0001% (108) |
|           tan | Narrow |        uFP64_Exact | 100663296 |    480x |   2.445 ms | 0.35% |   2.420 ms | 0.25% |  41.596G |    480x |   2.429 ms | rel 2.04e-16 |  0.0002% (194) |
|        sincos | Narrow |        uFP64_Exact | 100663296 |    410x |   2.707 ms | 0.37% |   2.682 ms | 0.27% |  37.533G |    410x |   2.683 ms | rel 1.67e-16 |  0.0002% (248) |
|         sinpi | Narrow |        uFP64_Exact | 100663296 |    598x |   1.925 ms | 0.70% |   1.894 ms | 0.66% |  53.160G |    598x |   1.903 ms | rel 2.49e-16 |  0.0002% (181) |
|         cospi | Narrow |        uFP64_Exact | 100663296 |    422x |   2.230 ms | 0.65% |   2.206 ms | 0.62% |  45.641G |    422x |   2.211 ms | rel 7.60e-13 |  0.0002% (192) |
|      sincospi | Narrow |        uFP64_Exact | 100663296 |    452x |   2.905 ms | 0.43% |   2.879 ms | 0.29% |  34.962G |    452x |   2.880 ms | rel 2.65e-16 | 0.0012% (1174) |
|          atan | Narrow |        uFP64_Exact | 100663296 |    516x |   2.401 ms | 0.51% |   2.376 ms | 0.41% |  42.362G |    516x |   2.375 ms | rel 2.47e-16 |  0.0004% (394) |
|         atan2 | Narrow |        uFP64_Exact | 100663296 |    536x |   2.601 ms | 0.50% |   2.574 ms | 0.26% |  39.113G |    536x |   2.572 ms | rel 3.14e-16 |  0.0004% (374) |
|          asin | Narrow |        uFP64_Exact | 100663296 |    310x |   4.982 ms | 0.10% |   4.957 ms | 0.03% |  20.307G |    310x |   4.958 ms | rel 4.11e-16 |    0.0000% (9) |
|          acos | Narrow |        uFP64_Exact | 100663296 |    486x |   4.541 ms | 0.36% |   4.517 ms | 0.35% |  22.285G |    486x |   4.533 ms | rel 2.18e-16 |   0.0000% (22) |
|           pow | Narrow |        uFP64_Exact | 100663296 |    812x |   6.589 ms | 0.85% |   6.564 ms | 0.85% |  15.336G |    812x |   6.565 ms | rel 2.99e-16 | 0.0062% (6198) |
|          powi | Narrow |        uFP64_Exact | 100663296 |    316x |   1.395 ms | 0.76% |   1.370 ms | 0.43% |  73.494G |    382x |   1.370 ms | rel 3.70e-16 |   0.0000% (50) |
|          cbrt | Narrow |        uFP64_Exact | 100663296 |    310x |   1.331 ms | 0.56% |   1.305 ms | 0.06% |  77.120G |    401x |   1.304 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 100663296 |    450x |   1.516 ms | 0.47% |   1.491 ms | 0.23% |  67.522G |    450x |   1.495 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 100663296 |    318x |   1.275 ms | 0.47% |   1.251 ms | 0.21% |  80.469G |    418x |   1.248 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 100663296 |    446x |   1.417 ms | 0.36% |   1.392 ms | 0.04% |  72.295G |    446x |   1.390 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 100663296 |    472x |   1.420 ms | 0.25% |   1.396 ms | 0.05% |  72.099G |    472x |   1.394 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 100663296 |    416x |   1.631 ms | 0.06% |   1.607 ms | 0.05% |  62.632G |    416x |   1.606 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 100663296 |    480x |   1.568 ms | 0.53% |   1.543 ms | 0.05% |  65.220G |    480x |   1.544 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 100663296 |    342x |   1.809 ms | 0.27% |   1.785 ms | 0.17% |  56.405G |    342x |   1.782 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 100663296 |    422x |   1.684 ms | 0.29% |   1.659 ms | 0.04% |  60.661G |    422x |   1.658 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 100663296 |    372x |   1.898 ms | 0.75% |   1.868 ms | 0.04% |  53.894G |    372x |   1.866 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 100663296 |    426x |   1.330 ms | 0.52% |   1.305 ms | 0.21% |  77.124G |    426x |   1.326 ms | rel 4.19e-16 |  0.0002% (181) |
|          cosh | Narrow |        uFP64_Exact | 100663296 |    614x |   2.320 ms | 0.51% |   2.295 ms | 0.43% |  43.854G |    614x |   2.313 ms | rel 3.91e-16 |   0.0001% (90) |
|          tanh | Narrow |        uFP64_Exact | 100663296 |    508x |   2.756 ms | 0.40% |   2.732 ms | 0.36% |  36.852G |    508x |   2.737 ms | rel 2.49e-16 |  0.0002% (202) |
|         asinh | Narrow |        uFP64_Exact | 100663296 |    432x |   4.160 ms | 0.45% |   4.135 ms | 0.45% |  24.342G |    432x |   4.138 ms | rel 2.44e-16 |  0.0002% (193) |
|         acosh | Narrow |        uFP64_Exact | 100663296 |    604x |   4.777 ms | 0.33% |   4.753 ms | 0.33% |  21.180G |    604x |   4.751 ms | rel 3.55e-16 |  0.0002% (189) |
|         atanh | Narrow |        uFP64_Exact | 100663296 |    564x |   4.644 ms | 0.39% |   4.619 ms | 0.37% |  21.791G |    564x |   4.613 ms | rel 3.98e-16 |  0.0008% (757) |
|           erf | Narrow |        uFP64_Exact | 100663296 |    774x |   2.942 ms | 0.98% |   2.918 ms | 1.00% |  34.502G |    774x |   2.931 ms | rel 2.25e-16 |  0.0002% (189) |
|          erfc | Narrow |        uFP64_Exact | 100663296 |    604x |   3.129 ms | 0.57% |   3.104 ms | 0.55% |  32.433G |    604x |   3.110 ms | rel 2.34e-16 | 0.0015% (1515) |
|         erfcx | Narrow |        uFP64_Exact | 100663296 |    354x |   2.496 ms | 0.48% |   2.472 ms | 0.46% |  40.728G |    354x |   2.484 ms | rel 3.57e-16 |   0.0000% (40) |
|        erfinv | Narrow |        uFP64_Exact | 100663296 |    434x |   3.931 ms | 0.69% |   3.907 ms | 0.68% |  25.764G |    434x |   3.917 ms | rel 4.54e-16 |    0.0000% (4) |
|       erfcinv | Narrow |        uFP64_Exact | 100663296 |    392x |   3.578 ms | 0.48% |   3.551 ms | 0.40% |  28.351G |    392x |   3.547 ms | rel 5.58e-16 |    0.0000% (3) |
|       normcdf | Narrow |        uFP64_Exact | 100663296 |    832x |   3.344 ms | 1.16% |   3.319 ms | 1.16% |  30.326G |    832x |   3.327 ms | rel 3.25e-16 |  0.0002% (181) |
|    normcdfinv | Narrow |        uFP64_Exact | 100663296 |    338x |   3.811 ms | 0.23% |   3.787 ms | 0.21% |  26.584G |    338x |   3.784 ms | rel 1.09e-13 |    0.0000% (9) |
|        lgamma | Narrow |        uFP64_Exact | 100663296 |    672x |   8.219 ms | 0.23% |   8.195 ms | 0.22% |  12.284G |    672x |   8.190 ms | rel 3.87e-16 |  0.0001% (110) |
|        tgamma | Narrow |        uFP64_Exact | 100663296 |    520x |   4.317 ms | 0.42% |   4.292 ms | 0.39% |  23.453G |    520x |   4.311 ms | rel 3.40e-16 |   0.0001% (74) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 100663296 |    662x |   2.240 ms | 0.44% |   2.215 ms | 0.31% |  45.442G |    662x |   2.229 ms | rel 2.08e-16 |    0.0000% (6) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 100663296 |    316x |   2.534 ms | 0.32% |   2.509 ms | 0.25% |  40.121G |    316x |   2.519 ms | rel 4.30e-16 |    0.0000% (8) |
|            j0 | Narrow |        uFP64_Exact | 100663296 |    584x |   2.920 ms | 0.37% |   2.893 ms | 0.37% |  34.800G |    584x |   2.904 ms | rel 5.91e-16 |   0.0000% (26) |
|            j1 | Narrow |        uFP64_Exact | 100663296 |    754x |   3.191 ms | 0.57% |   3.166 ms | 0.55% |  31.791G |    754x |   3.184 ms | rel 2.29e-16 |   0.0001% (78) |
|            y0 | Narrow |        uFP64_Exact | 100663296 |    354x |   4.108 ms | 0.37% |   4.083 ms | 0.37% |  24.653G |    354x |   4.079 ms | rel 4.94e-16 |  0.0001% (115) |
|            y1 | Narrow |        uFP64_Exact | 100663296 |    388x |   4.241 ms | 0.27% |   4.216 ms | 0.24% |  23.874G |    388x |   4.214 ms | rel 5.40e-16 |  0.0002% (207) |
|            jn | Narrow |        uFP64_Exact | 100663296 |    418x |  24.875 ms | 0.03% |  24.849 ms | 0.02% |   4.051G |    418x |  24.848 ms | rel 4.24e-16 |   0.0000% (13) |
|            yn | Narrow |        uFP64_Exact | 100663296 |    482x |  15.252 ms | 0.65% |  15.226 ms | 0.65% |   6.611G |    482x |  15.269 ms | rel 7.72e-16 |   0.0001% (55) |
|           log |   Wide |        uFP64_Exact | 100663296 |    722x |   3.382 ms | 0.65% |   3.357 ms | 0.62% |  29.987G |    722x |   3.350 ms |        0 ULP |  0.0008% (804) |
|          log2 |   Wide |        uFP64_Exact | 100663296 |    742x |   3.550 ms | 0.54% |   3.525 ms | 0.54% |  28.556G |    742x |   3.521 ms | rel 2.50e-14 |  0.0006% (648) |
|         log10 |   Wide |        uFP64_Exact | 100663296 |    584x |   3.663 ms | 1.27% |   3.636 ms | 0.57% |  27.685G |    584x |   3.633 ms | rel 2.68e-14 | 0.0010% (1020) |
|         log1p |   Wide |        uFP64_Exact | 100663296 |    582x |   5.757 ms | 0.24% |   5.731 ms | 0.21% |  17.563G |    582x |   5.725 ms |        0 ULP |  0.0006% (588) |
|           exp |   Wide |        uFP64_Exact | 100663296 |    448x |   1.988 ms | 0.47% |   1.963 ms | 0.43% |  51.268G |    448x |   1.964 ms | rel 1.98e-16 |   0.0000% (36) |
|          exp2 |   Wide |        uFP64_Exact | 100663296 |    462x |   2.141 ms | 0.30% |   2.116 ms | 0.23% |  47.569G |    462x |   2.114 ms | rel 2.03e-16 |   0.0001% (84) |
|         exp10 |   Wide |        uFP64_Exact | 100663296 |    500x |   2.092 ms | 0.31% |   2.066 ms | 0.09% |  48.716G |    500x |   2.064 ms | rel 3.90e-16 |   0.0000% (24) |
|         expm1 |   Wide |        uFP64_Exact | 100663296 |    394x |   2.511 ms | 0.43% |   2.488 ms | 0.43% |  40.463G |    394x |   2.480 ms | rel 1.98e-16 |  0.0003% (288) |
|           sin |   Wide |        uFP64_Exact | 100663296 |    466x |   2.393 ms | 0.47% |   2.368 ms | 0.39% |  42.508G |    466x |   2.386 ms | rel 1.32e-15 | 0.0021% (2124) |
|           cos |   Wide |        uFP64_Exact | 100663296 |    598x |   2.335 ms | 0.48% |   2.310 ms | 0.38% |  43.578G |    598x |   2.306 ms | rel 2.84e-16 | 0.0021% (2100) |
|           tan |   Wide |        uFP64_Exact | 100663296 |    598x |   2.987 ms | 0.48% |   2.962 ms | 0.43% |  33.980G |    598x |   2.949 ms | rel 2.93e-16 | 0.0035% (3516) |
|        sincos |   Wide |        uFP64_Exact | 100663296 |    670x |   3.325 ms | 0.47% |   3.301 ms | 0.46% |  30.495G |    670x |   3.296 ms | rel 3.56e-16 | 0.0042% (4224) |
|         sinpi |   Wide |        uFP64_Exact | 100663296 |    602x |   2.280 ms | 0.33% |   2.255 ms | 0.19% |  44.646G |    602x |   2.252 ms | rel 6.21e-16 |  0.0002% (156) |
|         cospi |   Wide |        uFP64_Exact | 100663296 |    398x |   2.306 ms | 0.41% |   2.280 ms | 0.26% |  44.148G |    398x |   2.276 ms | rel 4.34e-16 |  0.0002% (180) |
|      sincospi |   Wide |        uFP64_Exact | 100663296 |    662x |   3.154 ms | 0.38% |   3.129 ms | 0.33% |  32.171G |    662x |   3.124 ms | rel 1.82e-15 | 0.0012% (1224) |
|          atan |   Wide |        uFP64_Exact | 100663296 |    732x |   2.745 ms | 0.74% |   2.720 ms | 0.70% |  37.010G |    732x |   2.704 ms | rel 8.48e-16 |  0.0002% (240) |
|         atan2 |   Wide |        uFP64_Exact | 100663296 |    574x |   2.906 ms | 0.48% |   2.880 ms | 0.38% |  34.952G |    574x |   2.876 ms | rel 6.53e-16 |  0.0003% (336) |
|          asin |   Wide |        uFP64_Exact | 100663296 |    406x |   5.265 ms | 0.46% |   5.240 ms | 0.44% |  19.211G |    406x |   5.248 ms | rel 2.03e-15 |   0.0000% (24) |
|          acos |   Wide |        uFP64_Exact | 100663296 |    394x |   5.675 ms | 0.48% |   5.650 ms | 0.46% |  17.817G |    394x |   5.634 ms | rel 2.86e-16 |   0.0000% (24) |
|           pow |   Wide |        uFP64_Exact | 100663296 |    660x |   8.484 ms | 0.41% |   8.459 ms | 0.41% |  11.900G |    660x |   8.450 ms | rel 3.90e-16 | 0.0063% (6348) |
|          powi |   Wide |        uFP64_Exact | 100663296 |    432x |   1.493 ms | 0.61% |   1.469 ms | 0.61% |  68.520G |    432x |   1.473 ms | rel 6.62e-13 |   0.0001% (72) |
|          cbrt |   Wide |        uFP64_Exact | 100663296 |    468x |   1.373 ms | 0.42% |   1.349 ms | 0.04% |  74.633G |    468x |   1.351 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 100663296 |    600x |   1.570 ms | 0.45% |   1.545 ms | 0.18% |  65.153G |    600x |   1.552 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 100663296 |    304x |   1.389 ms | 0.53% |   1.364 ms | 0.21% |  73.786G |    384x |   1.362 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 100663296 |    400x |   1.605 ms | 0.40% |   1.580 ms | 0.05% |  63.703G |    400x |   1.570 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 100663296 |    466x |   1.594 ms | 0.60% |   1.570 ms | 0.51% |  64.103G |    466x |   1.563 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 100663296 |    414x |   1.810 ms | 0.58% |   1.782 ms | 0.05% |  56.478G |    414x |   1.780 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 100663296 |    336x |   1.770 ms | 0.22% |   1.746 ms | 0.06% |  57.650G |    336x |   1.761 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 100663296 |    440x |   2.014 ms | 0.60% |   1.990 ms | 0.60% |  50.581G |    440x |   1.985 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 100663296 |    414x |   2.301 ms | 0.19% |   2.277 ms | 0.03% |  44.215G |    414x |   2.275 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 100663296 |    350x |   2.510 ms | 0.04% |   2.486 ms | 0.03% |  40.491G |    350x |   2.484 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 100663296 |    398x |   3.523 ms | 0.46% |   3.498 ms | 0.45% |  28.774G |    398x |   3.492 ms | rel 4.23e-16 |  0.0001% (132) |
|          cosh |   Wide |        uFP64_Exact | 100663296 |    496x |   2.675 ms | 0.39% |   2.651 ms | 0.37% |  37.978G |    496x |   2.650 ms | rel 2.10e-16 |   0.0001% (72) |
|          tanh |   Wide |        uFP64_Exact | 100663296 |    640x |   3.289 ms | 0.30% |   3.264 ms | 0.26% |  30.841G |    640x |   3.261 ms | rel 6.44e-16 |  0.0001% (132) |
|         asinh |   Wide |        uFP64_Exact | 100663296 |    410x |   4.655 ms | 0.54% |   4.629 ms | 0.51% |  21.745G |    410x |   4.632 ms | rel 3.42e-15 |   0.0001% (84) |
|         acosh |   Wide |        uFP64_Exact | 100663296 |    608x |   5.178 ms | 0.23% |   5.152 ms | 0.19% |  19.537G |    608x |   5.150 ms | rel 3.73e-16 |  0.0002% (156) |
|         atanh |   Wide |        uFP64_Exact | 100663296 |    612x |   4.181 ms | 0.57% |   4.156 ms | 0.55% |  24.223G |    612x |   4.162 ms | rel 3.15e-15 |  0.0007% (720) |
|           erf |   Wide |        uFP64_Exact | 100663296 |    668x |   5.960 ms | 0.48% |   5.936 ms | 0.47% |  16.957G |    668x |   5.933 ms | rel 6.02e-16 |  0.0006% (576) |
|          erfc |   Wide |        uFP64_Exact | 100663296 |    650x |   6.625 ms | 0.63% |   6.601 ms | 0.63% |  15.250G |    650x |   6.600 ms | rel 3.59e-16 | 0.0016% (1620) |
|         erfcx |   Wide |        uFP64_Exact | 100663296 |    418x |   9.470 ms | 0.13% |   9.445 ms | 0.12% |  10.658G |    418x |   9.440 ms | rel 3.49e-16 |  0.0001% (132) |
|        erfinv |   Wide |        uFP64_Exact | 100663296 |    456x |   7.126 ms | 0.19% |   7.100 ms | 0.16% |  14.178G |    456x |   7.103 ms | rel 7.62e-15 |   0.0000% (12) |
|       erfcinv |   Wide |        uFP64_Exact | 100663296 |    540x |   6.086 ms | 0.43% |   6.061 ms | 0.42% |  16.609G |    540x |   6.142 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 100663296 |    710x |   7.614 ms | 0.39% |   7.589 ms | 0.39% |  13.265G |    710x |   7.583 ms | rel 2.20e-16 |  0.0005% (504) |
|    normcdfinv |   Wide |        uFP64_Exact | 100663296 |    592x |   7.544 ms | 0.15% |   7.519 ms | 0.13% |  13.388G |    592x |   7.511 ms | rel 1.39e-15 |   0.0000% (12) |
|        lgamma |   Wide |        uFP64_Exact | 100663296 |    774x |  19.328 ms | 0.25% |  19.303 ms | 0.25% |   5.215G |    774x |  19.288 ms | rel 4.29e-16 |  0.0002% (156) |
|        tgamma |   Wide |        uFP64_Exact | 100663296 |    639x |  23.454 ms | 0.15% |  23.429 ms | 0.15% |   4.296G |    639x |  23.404 ms | rel 3.42e-16 |  0.0002% (228) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 100663296 |    468x |   8.096 ms | 0.11% |   8.071 ms | 0.10% |  12.472G |    468x |   8.069 ms | rel 3.59e-16 |   0.0000% (12) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 100663296 |    360x |   8.275 ms | 0.09% |   8.250 ms | 0.02% |  12.202G |    360x |   8.248 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 100663296 |    506x |  10.229 ms | 0.40% |  10.204 ms | 0.40% |   9.865G |    506x |  10.271 ms | rel 1.15e-14 |  0.0005% (504) |
|            j1 |   Wide |        uFP64_Exact | 100663296 |    672x |  10.658 ms | 0.47% |  10.633 ms | 0.47% |   9.467G |    672x |  10.617 ms | rel 9.83e-13 | 0.0011% (1116) |
|            y0 |   Wide |        uFP64_Exact | 100663296 |    726x |  13.741 ms | 0.45% |  13.716 ms | 0.45% |   7.339G |    726x |  13.703 ms | rel 2.01e-13 | 0.0023% (2292) |
|            y1 |   Wide |        uFP64_Exact | 100663296 |    612x |  11.924 ms | 0.41% |  11.898 ms | 0.41% |   8.460G |    612x |  11.890 ms | rel 1.41e-14 |  0.0006% (576) |
|            jn |   Wide |        uFP64_Exact | 100663296 |    215x |  69.984 ms | 0.15% |  69.959 ms | 0.15% |   1.439G |    215x |  69.926 ms | rel 4.62e-13 |  0.0006% (600) |
|            yn |   Wide |        uFP64_Exact | 100663296 |    424x |  35.366 ms | 0.17% |  35.340 ms | 0.17% |   2.848G |    424x |  35.311 ms | rel 6.55e-16 |  0.0003% (276) |
|           log | Narrow | uFP64_Exact_Native | 100663296 |    772x |   2.575 ms | 1.25% |   2.551 ms | 1.25% |  39.465G |    772x |   2.566 ms | rel 1.54e-16 |  0.0008% (794) |
|          log2 | Narrow | uFP64_Exact_Native | 100663296 |    498x |   2.686 ms | 0.76% |   2.662 ms | 0.75% |  37.821G |    498x |   2.660 ms | rel 4.11e-16 |  0.0008% (770) |
|         log10 | Narrow | uFP64_Exact_Native | 100663296 |    650x |   2.750 ms | 1.62% |   2.723 ms | 0.63% |  36.963G |    650x |   2.733 ms | rel 3.50e-16 |  0.0007% (716) |
|         log1p | Narrow | uFP64_Exact_Native | 100663296 |    770x |   3.180 ms | 0.42% |   3.155 ms | 0.36% |  31.911G |    770x |   3.164 ms | rel 2.87e-16 |  0.0008% (807) |
|           exp | Narrow | uFP64_Exact_Native | 100663296 |    370x |   1.839 ms | 0.36% |   1.815 ms | 0.33% |  55.473G |    370x |   1.824 ms | rel 2.70e-16 |  0.0001% (105) |
|          exp2 | Narrow | uFP64_Exact_Native | 100663296 |    508x |   1.942 ms | 0.41% |   1.917 ms | 0.30% |  52.506G |    508x |   1.925 ms | rel 3.17e-16 |  0.0001% (100) |
|         exp10 | Narrow | uFP64_Exact_Native | 100663296 |    552x |   1.912 ms | 0.62% |   1.882 ms | 0.40% |  53.476G |    552x |   1.899 ms | rel 2.72e-16 |   0.0001% (55) |
|         expm1 | Narrow | uFP64_Exact_Native | 100663296 |    650x |   2.094 ms | 0.48% |   2.069 ms | 0.35% |  48.659G |    650x |   2.082 ms | rel 3.48e-16 |  0.0004% (391) |
|           sin | Narrow | uFP64_Exact_Native | 100663296 |    386x |   2.053 ms | 0.34% |   2.029 ms | 0.31% |  49.618G |    386x |   2.026 ms | rel 2.38e-16 |  0.0001% (140) |
|           cos | Narrow | uFP64_Exact_Native | 100663296 |    470x |   1.838 ms | 0.64% |   1.813 ms | 0.56% |  55.523G |    470x |   1.823 ms | rel 2.58e-16 |  0.0001% (108) |
|           tan | Narrow | uFP64_Exact_Native | 100663296 |    334x |   2.445 ms | 0.39% |   2.420 ms | 0.30% |  41.596G |    334x |   2.430 ms | rel 2.04e-16 |  0.0002% (194) |
|        sincos | Narrow | uFP64_Exact_Native | 100663296 |    576x |   2.712 ms | 0.37% |   2.688 ms | 0.32% |  37.455G |    576x |   2.699 ms | rel 1.67e-16 |  0.0002% (248) |
|         sinpi | Narrow | uFP64_Exact_Native | 100663296 |    344x |   1.907 ms | 0.84% |   1.880 ms | 0.60% |  53.553G |    344x |   1.887 ms | rel 2.49e-16 |  0.0002% (181) |
|         cospi | Narrow | uFP64_Exact_Native | 100663296 |    464x |   2.214 ms | 0.58% |   2.190 ms | 0.57% |  45.969G |    464x |   2.194 ms | rel 7.60e-13 |  0.0002% (192) |
|      sincospi | Narrow | uFP64_Exact_Native | 100663296 |    554x |   2.906 ms | 0.55% |   2.880 ms | 0.44% |  34.958G |    554x |   2.895 ms | rel 2.65e-16 | 0.0012% (1174) |
|          atan | Narrow | uFP64_Exact_Native | 100663296 |    364x |   2.406 ms | 0.53% |   2.381 ms | 0.51% |  42.271G |    364x |   2.379 ms | rel 2.47e-16 |  0.0004% (394) |
|         atan2 | Narrow | uFP64_Exact_Native | 100663296 |    440x |   2.572 ms | 0.59% |   2.547 ms | 0.54% |  39.527G |    440x |   2.546 ms | rel 3.14e-16 |  0.0004% (374) |
|          asin | Narrow | uFP64_Exact_Native | 100663296 |    414x |   5.053 ms | 0.13% |   5.028 ms | 0.04% |  20.022G |    414x |   5.027 ms | rel 4.11e-16 |    0.0000% (9) |
|          acos | Narrow | uFP64_Exact_Native | 100663296 |    394x |   4.534 ms | 0.26% |   4.508 ms | 0.18% |  22.331G |    394x |   4.510 ms | rel 2.18e-16 |   0.0000% (22) |
|           pow | Narrow | uFP64_Exact_Native | 100663296 |    782x |   6.540 ms | 0.84% |   6.515 ms | 0.84% |  15.450G |    782x |   6.520 ms | rel 2.99e-16 | 0.0062% (6198) |
|          powi | Narrow | uFP64_Exact_Native | 100663296 |    370x |   1.399 ms | 0.75% |   1.374 ms | 0.48% |  73.279G |    381x |   1.373 ms | rel 3.70e-16 |   0.0000% (50) |
|          cbrt | Narrow | uFP64_Exact_Native | 100663296 |    658x |   1.331 ms | 0.80% |   1.304 ms | 0.07% |  77.189G |    658x |   1.303 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 100663296 |    478x |   1.523 ms | 0.45% |   1.498 ms | 0.10% |  67.195G |    478x |   1.499 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 100663296 |    324x |   1.279 ms | 0.42% |   1.254 ms | 0.21% |  80.258G |    417x |   1.251 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 100663296 |    426x |   1.406 ms | 0.85% |   1.378 ms | 0.06% |  73.076G |    426x |   1.376 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 100663296 |    386x |   1.413 ms | 0.32% |   1.388 ms | 0.10% |  72.530G |    386x |   1.386 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 100663296 |    522x |   1.630 ms | 0.12% |   1.607 ms | 0.06% |  62.646G |    522x |   1.605 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 100663296 |    356x |   1.577 ms | 0.60% |   1.550 ms | 0.06% |  64.924G |    356x |   1.549 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 100663296 |    442x |   1.809 ms | 0.26% |   1.784 ms | 0.06% |  56.412G |    442x |   1.782 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 100663296 |    342x |   1.655 ms | 0.35% |   1.631 ms | 0.06% |  61.732G |    342x |   1.628 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 100663296 |    402x |   1.869 ms | 0.34% |   1.844 ms | 0.05% |  54.590G |    402x |   1.842 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 100663296 |    430x |   1.323 ms | 0.38% |   1.299 ms | 0.22% |  77.489G |    430x |   1.316 ms | rel 4.19e-16 |  0.0002% (181) |
|          cosh | Narrow | uFP64_Exact_Native | 100663296 |    644x |   2.333 ms | 0.39% |   2.309 ms | 0.33% |  43.600G |    644x |   2.317 ms | rel 3.91e-16 |   0.0001% (90) |
|          tanh | Narrow | uFP64_Exact_Native | 100663296 |    470x |   2.769 ms | 0.34% |   2.744 ms | 0.27% |  36.679G |    470x |   2.755 ms | rel 2.49e-16 |  0.0002% (202) |
|         asinh | Narrow | uFP64_Exact_Native | 100663296 |    492x |   4.148 ms | 0.39% |   4.123 ms | 0.37% |  24.414G |    492x |   4.137 ms | rel 2.44e-16 |  0.0002% (193) |
|         acosh | Narrow | uFP64_Exact_Native | 100663296 |    576x |   4.768 ms | 0.35% |   4.743 ms | 0.33% |  21.224G |    576x |   4.754 ms | rel 3.55e-16 |  0.0002% (189) |
|         atanh | Narrow | uFP64_Exact_Native | 100663296 |    976x |   4.626 ms | 0.39% |   4.601 ms | 0.37% |  21.877G |    976x |   4.595 ms | rel 3.98e-16 |  0.0008% (757) |
|           erf | Narrow | uFP64_Exact_Native | 100663296 |    726x |   2.945 ms | 0.88% |   2.918 ms | 0.89% |  34.498G |    726x |   2.937 ms | rel 2.25e-16 |  0.0002% (189) |
|          erfc | Narrow | uFP64_Exact_Native | 100663296 |    588x |   3.125 ms | 0.52% |   3.100 ms | 0.48% |  32.471G |    588x |   3.103 ms | rel 2.34e-16 | 0.0015% (1515) |
|         erfcx | Narrow | uFP64_Exact_Native | 100663296 |    526x |   2.513 ms | 0.45% |   2.488 ms | 0.41% |  40.452G |    526x |   2.498 ms | rel 3.57e-16 |   0.0000% (40) |
|        erfinv | Narrow | uFP64_Exact_Native | 100663296 |    394x |   3.909 ms | 0.74% |   3.879 ms | 0.73% |  25.948G |    394x |   3.867 ms | rel 4.54e-16 |    0.0000% (4) |
|       erfcinv | Narrow | uFP64_Exact_Native | 100663296 |    444x |   3.567 ms | 0.25% |   3.541 ms | 0.15% |  28.426G |    444x |   3.558 ms | rel 5.58e-16 |    0.0000% (3) |
|       normcdf | Narrow | uFP64_Exact_Native | 100663296 |    634x |   3.311 ms | 0.81% |   3.286 ms | 0.79% |  30.635G |    634x |   3.307 ms | rel 3.25e-16 |  0.0002% (181) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 100663296 |    450x |   3.840 ms | 0.85% |   3.814 ms | 0.85% |  26.390G |    450x |   3.824 ms | rel 1.09e-13 |    0.0000% (9) |
|        lgamma | Narrow | uFP64_Exact_Native | 100663296 |    554x |   8.264 ms | 0.50% |   8.236 ms | 0.20% |  12.222G |    554x |   8.230 ms | rel 3.87e-16 |  0.0001% (110) |
|        tgamma | Narrow | uFP64_Exact_Native | 100663296 |    588x |   4.337 ms | 0.37% |   4.312 ms | 0.34% |  23.345G |    588x |   4.308 ms | rel 3.40e-16 |   0.0001% (74) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 100663296 |    642x |   2.234 ms | 0.54% |   2.209 ms | 0.49% |  45.574G |    642x |   2.227 ms | rel 2.08e-16 |    0.0000% (6) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 100663296 |    656x |   2.529 ms | 0.41% |   2.504 ms | 0.36% |  40.195G |    656x |   2.517 ms | rel 4.30e-16 |    0.0000% (8) |
|            j0 | Narrow | uFP64_Exact_Native | 100663296 |    618x |   2.926 ms | 0.35% |   2.900 ms | 0.40% |  34.709G |    618x |   2.910 ms | rel 5.91e-16 |   0.0000% (26) |
|            j1 | Narrow | uFP64_Exact_Native | 100663296 |    700x |   3.192 ms | 0.38% |   3.167 ms | 0.32% |  31.786G |    700x |   3.179 ms | rel 2.29e-16 |   0.0001% (78) |
|            y0 | Narrow | uFP64_Exact_Native | 100663296 |    358x |   4.127 ms | 0.24% |   4.102 ms | 0.20% |  24.541G |    358x |   4.099 ms | rel 4.94e-16 |  0.0001% (115) |
|            y1 | Narrow | uFP64_Exact_Native | 100663296 |    364x |   4.271 ms | 0.31% |   4.244 ms | 0.23% |  23.717G |    364x |   4.241 ms | rel 5.40e-16 |  0.0002% (207) |
|            jn | Narrow | uFP64_Exact_Native | 100663296 |    422x |  25.007 ms | 0.02% |  24.982 ms | 0.01% |   4.029G |    422x |  24.981 ms | rel 4.24e-16 |   0.0000% (13) |
|            yn | Narrow | uFP64_Exact_Native | 100663296 |    494x |  15.180 ms | 0.72% |  15.155 ms | 0.71% |   6.642G |    494x |  15.192 ms | rel 7.72e-16 |   0.0001% (55) |
|           log |   Wide | uFP64_Exact_Native | 100663296 |    434x |   3.403 ms | 0.57% |   3.378 ms | 0.54% |  29.803G |    434x |   3.373 ms |        0 ULP |  0.0008% (804) |
|          log2 |   Wide | uFP64_Exact_Native | 100663296 |    542x |   3.552 ms | 0.67% |   3.528 ms | 0.67% |  28.532G |    542x |   3.526 ms | rel 2.50e-14 |  0.0006% (648) |
|         log10 |   Wide | uFP64_Exact_Native | 100663296 |    688x |   3.668 ms | 0.63% |   3.643 ms | 0.62% |  27.630G |    688x |   3.638 ms | rel 2.68e-14 | 0.0010% (1020) |
|         log1p |   Wide | uFP64_Exact_Native | 100663296 |    374x |   5.734 ms | 0.34% |   5.709 ms | 0.32% |  17.633G |    374x |   5.701 ms |        0 ULP |  0.0006% (588) |
|           exp |   Wide | uFP64_Exact_Native | 100663296 |    366x |   1.965 ms | 0.57% |   1.940 ms | 0.49% |  51.885G |    366x |   1.941 ms | rel 1.98e-16 |   0.0000% (36) |
|          exp2 |   Wide | uFP64_Exact_Native | 100663296 |    334x |   2.115 ms | 0.32% |   2.090 ms | 0.20% |  48.170G |    334x |   2.087 ms | rel 2.03e-16 |   0.0001% (84) |
|         exp10 |   Wide | uFP64_Exact_Native | 100663296 |    564x |   2.073 ms | 0.34% |   2.048 ms | 0.10% |  49.161G |    564x |   2.048 ms | rel 3.90e-16 |   0.0000% (24) |
|         expm1 |   Wide | uFP64_Exact_Native | 100663296 |    378x |   2.505 ms | 0.53% |   2.481 ms | 0.50% |  40.575G |    378x |   2.473 ms | rel 1.98e-16 |  0.0003% (288) |
|           sin |   Wide | uFP64_Exact_Native | 100663296 |    510x |   2.378 ms | 0.47% |   2.353 ms | 0.40% |  42.784G |    510x |   2.376 ms | rel 1.32e-15 | 0.0021% (2124) |
|           cos |   Wide | uFP64_Exact_Native | 100663296 |    552x |   2.336 ms | 0.48% |   2.311 ms | 0.38% |  43.553G |    552x |   2.308 ms | rel 2.84e-16 | 0.0021% (2100) |
|           tan |   Wide | uFP64_Exact_Native | 100663296 |    602x |   2.978 ms | 0.48% |   2.953 ms | 0.42% |  34.085G |    602x |   2.948 ms | rel 2.93e-16 | 0.0035% (3516) |
|        sincos |   Wide | uFP64_Exact_Native | 100663296 |    760x |   3.330 ms | 0.49% |   3.305 ms | 0.47% |  30.461G |    760x |   3.299 ms | rel 3.56e-16 | 0.0042% (4224) |
|         sinpi |   Wide | uFP64_Exact_Native | 100663296 |    456x |   2.265 ms | 0.25% |   2.240 ms | 0.21% |  44.929G |    456x |   2.237 ms | rel 6.21e-16 |  0.0002% (156) |
|         cospi |   Wide | uFP64_Exact_Native | 100663296 |    490x |   2.309 ms | 0.33% |   2.285 ms | 0.26% |  44.063G |    490x |   2.282 ms | rel 4.34e-16 |  0.0002% (180) |
|      sincospi |   Wide | uFP64_Exact_Native | 100663296 |    480x |   3.162 ms | 0.37% |   3.136 ms | 0.31% |  32.095G |    480x |   3.132 ms | rel 1.82e-15 | 0.0012% (1224) |
|          atan |   Wide | uFP64_Exact_Native | 100663296 |    704x |   2.744 ms | 0.79% |   2.719 ms | 0.77% |  37.021G |    704x |   2.699 ms | rel 8.48e-16 |  0.0002% (240) |
|         atan2 |   Wide | uFP64_Exact_Native | 100663296 |    496x |   2.883 ms | 0.44% |   2.858 ms | 0.38% |  35.221G |    496x |   2.856 ms | rel 6.53e-16 |  0.0003% (336) |
|          asin |   Wide | uFP64_Exact_Native | 100663296 |    364x |   5.256 ms | 0.09% |   5.231 ms | 0.03% |  19.245G |    364x |   5.228 ms | rel 2.03e-15 |   0.0000% (24) |
|          acos |   Wide | uFP64_Exact_Native | 100663296 |    728x |   5.663 ms | 0.66% |   5.637 ms | 0.66% |  17.857G |    728x |   5.608 ms | rel 2.86e-16 |   0.0000% (24) |
|           pow |   Wide | uFP64_Exact_Native | 100663296 |    722x |   8.448 ms | 0.42% |   8.423 ms | 0.42% |  11.951G |    722x |   8.411 ms | rel 3.90e-16 | 0.0063% (6348) |
|          powi |   Wide | uFP64_Exact_Native | 100663296 |    434x |   1.503 ms | 0.72% |   1.478 ms | 0.62% |  68.106G |    434x |   1.481 ms | rel 6.62e-13 |   0.0001% (72) |
|          cbrt |   Wide | uFP64_Exact_Native | 100663296 |    324x |   1.374 ms | 0.25% |   1.350 ms | 0.04% |  74.577G |    387x |   1.350 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 100663296 |    634x |   1.573 ms | 0.54% |   1.548 ms | 0.36% |  65.021G |    634x |   1.558 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 100663296 |    304x |   1.381 ms | 0.37% |   1.356 ms | 0.18% |  74.217G |    386x |   1.354 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 100663296 |    418x |   1.596 ms | 0.39% |   1.571 ms | 0.04% |  64.061G |    418x |   1.570 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 100663296 |    476x |   1.595 ms | 0.68% |   1.570 ms | 0.56% |  64.112G |    476x |   1.563 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 100663296 |    386x |   1.811 ms | 0.63% |   1.783 ms | 0.06% |  56.468G |    386x |   1.781 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 100663296 |    326x |   1.762 ms | 0.45% |   1.737 ms | 0.06% |  57.948G |    326x |   1.754 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 100663296 |    304x |   2.018 ms | 0.29% |   1.994 ms | 0.05% |  50.494G |    304x |   1.992 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 100663296 |    402x |   2.276 ms | 0.31% |   2.251 ms | 0.02% |  44.717G |    402x |   2.249 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 100663296 |    338x |   2.489 ms | 0.32% |   2.464 ms | 0.02% |  40.861G |    338x |   2.461 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 100663296 |    336x |   3.524 ms | 0.40% |   3.499 ms | 0.35% |  28.769G |    336x |   3.493 ms | rel 4.23e-16 |  0.0001% (132) |
|          cosh |   Wide | uFP64_Exact_Native | 100663296 |    462x |   2.681 ms | 0.56% |   2.656 ms | 0.52% |  37.897G |    462x |   2.659 ms | rel 2.10e-16 |   0.0001% (72) |
|          tanh |   Wide | uFP64_Exact_Native | 100663296 |    580x |   3.320 ms | 0.27% |   3.296 ms | 0.24% |  30.541G |    580x |   3.293 ms | rel 6.44e-16 |  0.0001% (132) |
|         asinh |   Wide | uFP64_Exact_Native | 100663296 |    478x |   4.661 ms | 1.02% |   4.636 ms | 1.01% |  21.712G |    478x |   4.647 ms | rel 3.42e-15 |   0.0001% (84) |
|         acosh |   Wide | uFP64_Exact_Native | 100663296 |    628x |   5.158 ms | 0.40% |   5.133 ms | 0.38% |  19.612G |    628x |   5.139 ms | rel 3.73e-16 |  0.0002% (156) |
|         atanh |   Wide | uFP64_Exact_Native | 100663296 |    704x |   4.167 ms | 0.35% |   4.143 ms | 0.34% |  24.297G |    704x |   4.145 ms | rel 3.15e-15 |  0.0007% (720) |
|           erf |   Wide | uFP64_Exact_Native | 100663296 |    674x |   5.939 ms | 0.43% |   5.914 ms | 0.44% |  17.021G |    674x |   5.910 ms | rel 6.02e-16 |  0.0006% (576) |
|          erfc |   Wide | uFP64_Exact_Native | 100663296 |    852x |   6.588 ms | 0.66% |   6.563 ms | 0.66% |  15.338G |    852x |   6.557 ms | rel 3.59e-16 | 0.0016% (1620) |
|         erfcx |   Wide | uFP64_Exact_Native | 100663296 |    534x |   9.512 ms | 0.10% |   9.488 ms | 0.08% |  10.610G |    534x |   9.484 ms | rel 3.49e-16 |  0.0001% (132) |
|        erfinv |   Wide | uFP64_Exact_Native | 100663296 |    316x |   7.104 ms | 0.10% |   7.079 ms | 0.02% |  14.221G |    316x |   7.075 ms | rel 7.62e-15 |   0.0000% (12) |
|       erfcinv |   Wide | uFP64_Exact_Native | 100663296 |    320x |   6.100 ms | 0.34% |   6.076 ms | 0.34% |  16.567G |    320x |   6.078 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 100663296 |    638x |   7.587 ms | 0.41% |   7.562 ms | 0.40% |  13.312G |    638x |   7.555 ms | rel 2.20e-16 |  0.0005% (504) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 100663296 |    368x |   7.525 ms | 0.08% |   7.501 ms | 0.08% |  13.419G |    368x |   7.496 ms | rel 1.39e-15 |   0.0000% (12) |
|        lgamma |   Wide | uFP64_Exact_Native | 100663296 |    775x |  19.307 ms | 0.25% |  19.281 ms | 0.25% |   5.221G |    775x |  19.266 ms | rel 4.29e-16 |  0.0002% (156) |
|        tgamma |   Wide | uFP64_Exact_Native | 100663296 |    610x |  23.475 ms | 0.20% |  23.449 ms | 0.19% |   4.293G |    610x |  23.426 ms | rel 3.42e-16 |  0.0002% (228) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 100663296 |    546x |   8.077 ms | 0.12% |   8.052 ms | 0.10% |  12.501G |    546x |   8.051 ms | rel 3.59e-16 |   0.0000% (12) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 100663296 |    340x |   8.271 ms | 0.08% |   8.246 ms | 0.01% |  12.207G |    340x |   8.245 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 100663296 |    718x |  10.274 ms | 0.35% |  10.249 ms | 0.35% |   9.822G |    718x |  10.308 ms | rel 1.15e-14 |  0.0005% (504) |
|            j1 |   Wide | uFP64_Exact_Native | 100663296 |    616x |  10.656 ms | 0.32% |  10.631 ms | 0.32% |   9.468G |    616x |  10.623 ms | rel 9.83e-13 | 0.0011% (1116) |
|            y0 |   Wide | uFP64_Exact_Native | 100663296 |   1062x |  13.865 ms | 0.39% |  13.840 ms | 0.39% |   7.273G |   1062x |  13.829 ms | rel 2.01e-13 | 0.0023% (2292) |
|            y1 |   Wide | uFP64_Exact_Native | 100663296 |    676x |  11.985 ms | 0.39% |  11.961 ms | 0.39% |   8.416G |    676x |  11.953 ms | rel 1.41e-14 |  0.0006% (576) |
|            jn |   Wide | uFP64_Exact_Native | 100663296 |    214x |  70.084 ms | 0.13% |  70.056 ms | 0.13% |   1.437G |    214x |  70.007 ms | rel 4.62e-13 |  0.0006% (600) |
|            yn |   Wide | uFP64_Exact_Native | 100663296 |    420x |  35.700 ms | 0.16% |  35.673 ms | 0.16% |   2.822G |    420x |  35.653 ms | rel 6.55e-16 |  0.0003% (276) |
|           log | Narrow |         uFP64_Fast | 100663296 |    564x |   1.432 ms | 0.59% |   1.407 ms | 0.39% |  71.545G |    564x |   1.419 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 100663296 |    622x |   1.435 ms | 0.52% |   1.410 ms | 0.32% |  71.387G |    622x |   1.419 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 100663296 |    550x |   1.496 ms | 0.58% |   1.471 ms | 0.29% |  68.441G |    550x |   1.479 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 100663296 |    692x |   1.492 ms | 0.49% |   1.468 ms | 0.34% |  68.587G |    692x |   1.481 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 100663296 |    344x |   1.346 ms | 0.50% |   1.321 ms | 0.34% |  76.204G |    397x |   1.320 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 100663296 |    308x |   1.359 ms | 0.13% |   1.335 ms | 0.11% |  75.379G |    392x |   1.334 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 100663296 |    402x |   1.475 ms | 0.33% |   1.451 ms | 0.06% |  69.382G |    402x |   1.449 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 100663296 |    526x |   1.384 ms | 0.40% |   1.360 ms | 0.23% |  74.005G |    526x |   1.369 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 100663296 |    478x |   1.159 ms | 0.72% |   1.134 ms | 0.34% |  88.793G |    478x |   1.137 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 100663296 |    504x |   1.152 ms | 0.57% |   1.128 ms | 0.33% |  89.255G |    504x |   1.127 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 100663296 |    752x |   1.830 ms | 1.31% |   1.804 ms | 0.21% |  55.793G |    752x |   1.813 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 100663296 |    352x |   1.708 ms | 0.41% |   1.684 ms | 0.10% |  59.793G |    352x |   1.695 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 100663296 |    486x |   3.852 ms | 0.23% |   3.828 ms | 0.20% |  26.298G |    486x |   3.837 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 100663296 |    464x |   3.955 ms | 0.18% |   3.930 ms | 0.11% |  25.613G |    464x |   3.936 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 100663296 |    710x |   4.085 ms | 0.23% |   4.060 ms | 0.19% |  24.791G |    710x |   4.072 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 100663296 |    374x |   2.750 ms | 0.11% |   2.727 ms | 0.08% |  36.919G |    374x |   2.712 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 100663296 |    552x |   2.325 ms | 0.29% |   2.300 ms | 0.03% |  43.768G |    552x |   2.298 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 100663296 |    384x |   3.429 ms | 0.16% |   3.405 ms | 0.02% |  29.565G |    384x |   3.403 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 100663296 |    512x |   3.484 ms | 0.21% |   3.459 ms | 0.02% |  29.105G |    512x |   3.457 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 100663296 |    492x |   4.079 ms | 0.82% |   4.054 ms | 0.81% |  24.830G |    492x |   4.070 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 100663296 |    464x | 553.470 us | 1.55% | 528.179 us | 0.97% | 190.586G |    992x | 533.064 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 100663296 |    552x |   1.016 ms | 1.06% | 992.122 us | 0.95% | 101.463G |    552x |   1.001 ms | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 100663296 |    340x |   1.130 ms | 0.77% |   1.106 ms | 0.61% |  91.043G |    475x |   1.102 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 100663296 |    406x | 890.849 us | 1.02% | 864.548 us | 0.22% | 116.435G |    606x | 869.479 us | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 100663296 |    342x |   1.025 ms | 0.82% |   1.000 ms | 0.37% | 100.636G |    525x |   1.007 ms | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 100663296 |    354x | 957.022 us | 0.88% | 932.732 us | 0.68% | 107.923G |    562x | 939.247 us | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 100663296 |    368x |   1.107 ms | 1.04% |   1.082 ms | 0.81% |  93.011G |    486x |   1.094 ms | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 100663296 |    356x |   1.172 ms | 0.80% |   1.148 ms | 0.72% |  87.651G |    457x |   1.156 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 100663296 |    356x |   1.317 ms | 0.88% |   1.293 ms | 0.75% |  77.840G |    406x |   1.308 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 100663296 |    354x |   1.486 ms | 0.96% |   1.460 ms | 0.76% |  68.944G |    360x |   1.471 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 100663296 |    362x |   1.698 ms | 0.72% |   1.674 ms | 0.68% |  60.134G |    362x |   1.691 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 100663296 |    610x | 895.770 us | 1.62% | 864.652 us | 0.58% | 116.421G |    610x | 874.985 us | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 100663296 |    404x | 881.572 us | 1.43% | 854.578 us | 0.72% | 117.793G |    615x | 863.265 us | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 100663296 |    358x |   1.540 ms | 0.71% |   1.516 ms | 0.64% |  66.419G |    358x |   1.533 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 100663296 |    386x |   2.552 ms | 0.06% |   2.528 ms | 0.04% |  39.824G |    386x |   2.526 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 100663296 |    730x |   2.837 ms | 0.59% |   2.812 ms | 0.56% |  35.792G |    730x |   2.823 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 100663296 |    498x |   2.551 ms | 0.28% |   2.527 ms | 0.21% |  39.838G |    498x |   2.539 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 100663296 |    392x |   1.592 ms | 0.36% |   1.567 ms | 0.06% |  64.233G |    392x |   1.578 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 100663296 |    380x |   1.684 ms | 0.82% |   1.659 ms | 0.75% |  60.662G |    380x |   1.677 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 100663296 |    620x |   2.780 ms | 0.80% |   2.754 ms | 0.73% |  36.558G |    620x |   2.755 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 100663296 |    698x |  10.289 ms | 0.08% |  10.262 ms | 0.02% |   9.809G |    698x |  10.256 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 100663296 |    552x |  11.917 ms | 0.03% |  11.890 ms | 0.02% |   8.466G |    552x |  11.891 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 100663296 |    762x |   2.854 ms | 0.44% |   2.830 ms | 0.41% |  35.574G |    762x |   2.868 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 100663296 |    706x |   3.021 ms | 1.10% |   2.996 ms | 1.09% |  33.601G |    706x |   3.017 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 100663296 |    304x |   8.337 ms | 0.45% |   8.310 ms | 0.43% |  12.113G |    304x |   8.303 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 100663296 |    370x |   5.131 ms | 0.53% |   5.107 ms | 0.53% |  19.711G |    370x |   5.115 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 100663296 |    726x |   2.157 ms | 0.47% |   2.131 ms | 0.28% |  47.228G |    726x |   2.149 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 100663296 |    358x |   2.456 ms | 0.30% |   2.431 ms | 0.26% |  41.404G |    358x |   2.446 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 100663296 |    502x |   2.811 ms | 0.32% |   2.786 ms | 0.24% |  36.131G |    502x |   2.801 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 100663296 |    420x |   3.056 ms | 0.32% |   3.030 ms | 0.21% |  33.221G |    420x |   3.042 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 100663296 |    316x |   3.847 ms | 0.15% |   3.822 ms | 0.06% |  26.337G |    316x |   3.820 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 100663296 |    394x |   3.880 ms | 0.25% |   3.853 ms | 0.03% |  26.127G |    394x |   3.850 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 100663296 |    434x |  24.696 ms | 0.40% |  24.669 ms | 0.40% |   4.081G |    434x |  24.641 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 100663296 |    632x |  14.717 ms | 0.32% |  14.691 ms | 0.31% |   6.852G |    632x |  14.699 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 100663296 |    306x |   1.628 ms | 0.90% |   1.604 ms | 0.89% |  62.743G |    327x |   1.598 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 100663296 |    446x |   1.623 ms | 0.88% |   1.599 ms | 0.85% |  62.947G |    446x |   1.599 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 100663296 |    428x |   1.674 ms | 0.99% |   1.650 ms | 0.95% |  60.990G |    428x |   1.661 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 100663296 |    354x |   2.696 ms | 0.63% |   2.672 ms | 0.59% |  37.676G |    354x |   2.663 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 100663296 |    372x |   1.470 ms | 0.28% |   1.447 ms | 0.29% |  69.565G |    372x |   1.444 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 100663296 |    434x |   1.481 ms | 0.17% |   1.457 ms | 0.05% |  69.073G |    434x |   1.453 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 100663296 |    368x |   1.594 ms | 0.07% |   1.571 ms | 0.05% |  64.084G |    368x |   1.567 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 100663296 |    360x |   2.591 ms | 0.52% |   2.567 ms | 0.47% |  39.219G |    360x |   2.551 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 100663296 |    604x |   3.355 ms | 0.07% |   3.331 ms | 0.04% |  30.220G |    604x |   3.328 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 100663296 |    342x |   3.313 ms | 0.19% |   3.289 ms | 0.02% |  30.609G |    342x |   3.285 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 100663296 |    316x |   3.756 ms | 0.29% |   3.729 ms | 0.09% |  26.994G |    316x |   3.726 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 100663296 |    360x |   3.482 ms | 0.04% |   3.458 ms | 0.04% |  29.110G |    360x |   3.454 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 100663296 |    634x |   3.349 ms | 0.66% |   3.324 ms | 0.65% |  30.284G |    634x |   3.329 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 100663296 |    664x |   3.339 ms | 0.64% |   3.314 ms | 0.63% |  30.374G |    664x |   3.324 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 100663296 |    722x |   3.548 ms | 0.61% |   3.523 ms | 0.60% |  28.572G |    722x |   3.540 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 100663296 |    584x |   2.929 ms | 0.37% |   2.906 ms | 0.36% |  34.643G |    584x |   2.903 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 100663296 |    548x |   3.352 ms | 0.23% |   3.327 ms | 0.05% |  30.255G |    548x |   3.325 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 100663296 |    522x |   3.418 ms | 0.38% |   3.388 ms | 0.02% |  29.716G |    522x |   3.386 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 100663296 |    380x |   5.066 ms | 0.16% |   5.040 ms | 0.07% |  19.972G |    380x |   5.039 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 100663296 |    368x |   4.498 ms | 0.34% |   4.473 ms | 0.32% |  22.503G |    368x |   4.472 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 100663296 |    372x | 611.211 us | 0.92% | 586.614 us | 0.08% | 171.601G |    881x | 595.403 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 100663296 |    368x |   1.086 ms | 0.97% |   1.062 ms | 0.86% |  94.799G |    493x |   1.071 ms | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 100663296 |    402x |   1.190 ms | 1.00% |   1.165 ms | 0.76% |  86.387G |    450x |   1.175 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 100663296 |    594x | 873.254 us | 1.25% | 848.276 us | 0.93% | 118.668G |    619x | 855.397 us | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 100663296 |    554x |   1.198 ms | 0.87% |   1.173 ms | 0.79% |  85.789G |    554x |   1.184 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 100663296 |    374x |   1.241 ms | 0.97% |   1.218 ms | 0.91% |  82.676G |    431x |   1.227 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 100663296 |    382x |   1.513 ms | 0.70% |   1.488 ms | 0.63% |  67.643G |    382x |   1.499 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 100663296 |    574x |   1.457 ms | 0.99% |   1.432 ms | 0.80% |  70.306G |    574x |   1.445 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 100663296 |    358x |   1.723 ms | 0.72% |   1.698 ms | 0.63% |  59.269G |    358x |   1.707 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 100663296 |    340x |   2.120 ms | 0.60% |   2.096 ms | 0.55% |  48.028G |    340x |   2.109 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 100663296 |    388x |   2.337 ms | 0.66% |   2.313 ms | 0.65% |  43.522G |    388x |   2.338 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 100663296 |    428x |   2.547 ms | 0.77% |   2.523 ms | 0.76% |  39.898G |    428x |   2.513 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 100663296 |    406x |   2.461 ms | 0.73% |   2.436 ms | 0.69% |  41.316G |    406x |   2.414 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 100663296 |    522x |   1.711 ms | 0.41% |   1.687 ms | 0.30% |  59.658G |    522x |   1.687 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 100663296 |    426x |   3.882 ms | 0.22% |   3.856 ms | 0.03% |  26.108G |    426x |   3.854 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 100663296 |    350x |   4.225 ms | 0.05% |   4.201 ms | 0.03% |  23.962G |    350x |   4.200 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 100663296 |    360x |   2.508 ms | 0.15% |   2.483 ms | 0.05% |  40.535G |    360x |   2.486 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 100663296 |    350x |   7.563 ms | 0.15% |   7.538 ms | 0.13% |  13.355G |    350x |   7.534 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 100663296 |    482x |   9.068 ms | 0.07% |   9.042 ms | 0.02% |  11.133G |    482x |   9.041 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 100663296 |    588x |   6.278 ms | 0.89% |   6.253 ms | 0.89% |  16.097G |    588x |   6.239 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 100663296 |    465x |  32.193 ms | 0.10% |  32.167 ms | 0.10% |   3.129G |    465x |  32.163 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 100663296 |    468x |  31.978 ms | 0.09% |  31.951 ms | 0.09% |   3.151G |    468x |  31.949 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 100663296 |    770x |  14.521 ms | 0.17% |  14.496 ms | 0.16% |   6.944G |    770x |  14.475 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 100663296 |    736x |   5.994 ms | 0.62% |   5.969 ms | 0.62% |  16.865G |    736x |   5.985 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 100663296 |    342x |  15.563 ms | 0.10% |  15.536 ms | 0.09% |   6.479G |    342x |  15.527 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 100663296 |    566x |  21.296 ms | 0.17% |  21.270 ms | 0.16% |   4.733G |    566x |  21.248 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 100663296 |    496x |   7.655 ms | 0.20% |   7.629 ms | 0.19% |  13.194G |    496x |   7.718 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 100663296 |    316x |   7.966 ms | 0.08% |   7.941 ms | 0.02% |  12.676G |    316x |   7.939 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 100663296 |    398x |   9.744 ms | 0.04% |   9.720 ms | 0.02% |  10.356G |    398x |   9.716 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 100663296 |    340x |   9.868 ms | 0.08% |   9.842 ms | 0.02% |  10.228G |    340x |   9.767 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 100663296 |    644x |  10.858 ms | 0.06% |  10.833 ms | 0.03% |   9.293G |    644x |  10.829 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 100663296 |    496x |  11.092 ms | 0.07% |  11.067 ms | 0.05% |   9.096G |    496x |  11.059 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 100663296 |    298x |  50.373 ms | 0.19% |  50.345 ms | 0.19% |   1.999G |    298x |  50.314 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 100663296 |    576x |  26.001 ms | 0.56% |  25.976 ms | 0.56% |   3.875G |    576x |  25.976 ms | rel 4.70e-15 |              - |
