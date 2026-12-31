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
Run:  [1/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.359440ms GPU, 1.384561ms CPU, 0.49s total GPU, 0.53s total wall, 360x 
Pass: Batch: 1.357829ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [2/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.402353ms GPU, 0.426496ms CPU, 0.21s total GPU, 0.26s total wall, 512x 
Pass: Batch: 0.409838ms GPU, 0.51s total GPU, 0.51s total wall, 1250x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.232084ms GPU, 0.256327ms CPU, 0.13s total GPU, 0.19s total wall, 564x 
Pass: Batch: 0.231730ms GPU, 0.51s total GPU, 0.51s total wall, 2185x
Run:  [4/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.903007ms GPU, 0.927588ms CPU, 0.60s total GPU, 0.67s total wall, 662x 
Pass: Batch: 0.914703ms GPU, 0.61s total GPU, 0.61s total wall, 662x
Run:  [5/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.784108ms GPU, 0.808253ms CPU, 0.30s total GPU, 0.34s total wall, 382x 
Pass: Batch: 0.776038ms GPU, 0.52s total GPU, 0.52s total wall, 672x
Run:  [6/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.583636ms GPU, 0.607598ms CPU, 0.21s total GPU, 0.25s total wall, 354x 
Pass: Batch: 0.581969ms GPU, 0.52s total GPU, 0.52s total wall, 896x
Run:  [7/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.987543ms GPU, 1.010955ms CPU, 0.39s total GPU, 0.43s total wall, 392x 
Pass: Batch: 1.002881ms GPU, 0.53s total GPU, 0.53s total wall, 529x
Run:  [8/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.002147ms GPU, 1.026319ms CPU, 0.40s total GPU, 0.44s total wall, 400x 
Pass: Batch: 1.009812ms GPU, 0.53s total GPU, 0.53s total wall, 525x
Run:  [9/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.189217ms GPU, 2.214422ms CPU, 0.89s total GPU, 0.94s total wall, 408x 
Pass: Batch: 2.182975ms GPU, 0.89s total GPU, 0.89s total wall, 408x
Run:  [10/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.658214ms GPU, 2.684009ms CPU, 1.03s total GPU, 1.07s total wall, 386x 
Pass: Batch: 2.656958ms GPU, 1.03s total GPU, 1.03s total wall, 386x
Run:  [11/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.506857ms GPU, 0.531061ms CPU, 0.22s total GPU, 0.27s total wall, 436x 
Pass: Batch: 0.512387ms GPU, 0.53s total GPU, 0.53s total wall, 1029x
Run:  [12/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.077922ms GPU, 0.102206ms CPU, 0.06s total GPU, 0.15s total wall, 810x 
Pass: Batch: 0.075432ms GPU, 1.45s total GPU, 1.45s total wall, 19272x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.475346ms GPU, 1.499048ms CPU, 0.70s total GPU, 0.75s total wall, 474x 
Pass: Batch: 1.473638ms GPU, 0.70s total GPU, 0.70s total wall, 474x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.422525ms GPU, 2.448888ms CPU, 0.82s total GPU, 0.86s total wall, 340x 
Pass: Batch: 2.420610ms GPU, 0.82s total GPU, 0.82s total wall, 340x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.189850ms GPU, 1.213873ms CPU, 0.42s total GPU, 0.46s total wall, 356x 
Pass: Batch: 1.188154ms GPU, 0.52s total GPU, 0.52s total wall, 440x
Run:  [16/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.654351ms GPU, 1.677594ms CPU, 0.51s total GPU, 0.55s total wall, 310x 
Pass: Batch: 1.652739ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [17/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.363030ms GPU, 1.386961ms CPU, 0.49s total GPU, 0.53s total wall, 358x 
Pass: Batch: 1.359758ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [18/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.162031ms GPU, 0.187953ms CPU, 0.06s total GPU, 0.09s total wall, 348x 
Pass: Batch: 0.161934ms GPU, 0.51s total GPU, 0.51s total wall, 3153x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.165232ms GPU, 0.188492ms CPU, 0.06s total GPU, 0.09s total wall, 346x 
Pass: Batch: 0.168244ms GPU, 0.53s total GPU, 0.53s total wall, 3134x
Run:  [20/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.037071ms GPU, 1.061892ms CPU, 0.62s total GPU, 0.68s total wall, 594x 
Pass: Batch: 1.059993ms GPU, 0.63s total GPU, 0.63s total wall, 594x
Run:  [21/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.523592ms GPU, 0.547789ms CPU, 0.21s total GPU, 0.26s total wall, 410x 
Pass: Batch: 0.534871ms GPU, 0.54s total GPU, 0.54s total wall, 1004x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.280782ms GPU, 0.304580ms CPU, 0.17s total GPU, 0.23s total wall, 600x 
Pass: Batch: 0.287042ms GPU, 0.53s total GPU, 0.53s total wall, 1862x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.431442ms GPU, 0.457249ms CPU, 0.24s total GPU, 0.30s total wall, 552x 
Pass: Batch: 0.428310ms GPU, 0.52s total GPU, 0.52s total wall, 1220x
Run:  [24/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.358888ms GPU, 0.383803ms CPU, 0.22s total GPU, 0.29s total wall, 612x 
Pass: Batch: 0.358003ms GPU, 0.52s total GPU, 0.52s total wall, 1451x
Run:  [25/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.854589ms GPU, 0.882326ms CPU, 0.29s total GPU, 0.33s total wall, 342x 
Pass: Batch: 0.856253ms GPU, 0.52s total GPU, 0.52s total wall, 613x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.871695ms GPU, 0.903137ms CPU, 0.30s total GPU, 0.34s total wall, 342x 
Pass: Batch: 0.869449ms GPU, 0.52s total GPU, 0.52s total wall, 601x
Run:  [27/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.860198ms GPU, 1.894968ms CPU, 0.82s total GPU, 0.87s total wall, 440x 
Pass: Batch: 1.858907ms GPU, 0.82s total GPU, 0.82s total wall, 440x
Run:  [28/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.211246ms GPU, 2.236448ms CPU, 0.86s total GPU, 0.90s total wall, 388x 
Pass: Batch: 2.209488ms GPU, 0.86s total GPU, 0.86s total wall, 388x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.439807ms GPU, 0.463827ms CPU, 0.15s total GPU, 0.18s total wall, 330x 
Pass: Batch: 0.441703ms GPU, 0.52s total GPU, 0.52s total wall, 1187x
Run:  [30/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.307691ms GPU, 0.332388ms CPU, 0.13s total GPU, 0.17s total wall, 414x 
Pass: Batch: 0.311340ms GPU, 0.53s total GPU, 0.53s total wall, 1690x
Run:  [31/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.382209ms GPU, 0.409802ms CPU, 0.16s total GPU, 0.21s total wall, 420x 
Pass: Batch: 0.377219ms GPU, 0.52s total GPU, 0.52s total wall, 1374x
Run:  [32/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.797853ms GPU, 0.822652ms CPU, 0.26s total GPU, 0.30s total wall, 328x 
Pass: Batch: 0.808951ms GPU, 0.53s total GPU, 0.53s total wall, 655x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.994197ms GPU, 2.019044ms CPU, 0.74s total GPU, 0.78s total wall, 370x 
Pass: Batch: 1.986970ms GPU, 0.74s total GPU, 0.74s total wall, 370x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.433932ms GPU, 0.459617ms CPU, 0.19s total GPU, 0.23s total wall, 432x 
Pass: Batch: 0.438325ms GPU, 0.53s total GPU, 0.53s total wall, 1200x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.879664ms GPU, 0.904829ms CPU, 0.46s total GPU, 0.52s total wall, 524x 
Pass: Batch: 0.885582ms GPU, 0.53s total GPU, 0.53s total wall, 598x
Run:  [36/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.366337ms GPU, 1.390545ms CPU, 0.53s total GPU, 0.57s total wall, 386x 
Pass: Batch: 1.359726ms GPU, 0.52s total GPU, 0.52s total wall, 386x
Run:  [37/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.363223ms GPU, 0.387784ms CPU, 0.18s total GPU, 0.24s total wall, 498x 
Pass: Batch: 0.369811ms GPU, 0.52s total GPU, 0.52s total wall, 1412x
Run:  [38/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.340536ms GPU, 0.364580ms CPU, 0.13s total GPU, 0.17s total wall, 376x 
Pass: Batch: 0.349906ms GPU, 0.53s total GPU, 0.53s total wall, 1520x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.215992ms GPU, 0.244179ms CPU, 0.12s total GPU, 0.19s total wall, 576x 
Pass: Batch: 0.218750ms GPU, 0.53s total GPU, 0.53s total wall, 2401x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.317818ms GPU, 0.342349ms CPU, 0.23s total GPU, 0.31s total wall, 718x 
Pass: Batch: 0.324585ms GPU, 0.53s total GPU, 0.53s total wall, 1631x
Run:  [41/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.290292ms GPU, 0.315724ms CPU, 0.15s total GPU, 0.21s total wall, 518x 
Pass: Batch: 0.296868ms GPU, 0.54s total GPU, 0.54s total wall, 1809x
Run:  [42/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.551108ms GPU, 1.575858ms CPU, 0.77s total GPU, 0.83s total wall, 498x 
Pass: Batch: 1.566541ms GPU, 0.78s total GPU, 0.78s total wall, 498x
Run:  [43/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.203651ms GPU, 1.227949ms CPU, 0.41s total GPU, 0.44s total wall, 338x 
Pass: Batch: 1.196790ms GPU, 0.52s total GPU, 0.52s total wall, 438x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.920516ms GPU, 0.945129ms CPU, 0.39s total GPU, 0.43s total wall, 420x 
Pass: Batch: 0.918838ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [45/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.653642ms GPU, 1.677709ms CPU, 0.59s total GPU, 0.62s total wall, 354x 
Pass: Batch: 1.651125ms GPU, 0.58s total GPU, 0.58s total wall, 354x
Run:  [46/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.672041ms GPU, 1.696379ms CPU, 1.05s total GPU, 1.11s total wall, 626x 
Pass: Batch: 1.670823ms GPU, 1.05s total GPU, 1.05s total wall, 626x
Run:  [47/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.529614ms GPU, 3.554846ms CPU, 1.60s total GPU, 1.65s total wall, 454x 
Pass: Batch: 3.526099ms GPU, 1.60s total GPU, 1.60s total wall, 454x
Run:  [48/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.831941ms GPU, 0.856944ms CPU, 0.44s total GPU, 0.50s total wall, 528x 
Pass: Batch: 0.840837ms GPU, 0.53s total GPU, 0.53s total wall, 625x
Run:  [49/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.302453ms GPU, 0.327341ms CPU, 0.17s total GPU, 0.24s total wall, 574x 
Pass: Batch: 0.298693ms GPU, 0.52s total GPU, 0.52s total wall, 1730x
Run:  [50/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.611336ms GPU, 0.637061ms CPU, 0.24s total GPU, 0.29s total wall, 398x 
Pass: Batch: 0.609340ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [51/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.149270ms GPU, 0.173936ms CPU, 0.06s total GPU, 0.11s total wall, 424x 
Pass: Batch: 0.144913ms GPU, 1.49s total GPU, 1.49s total wall, 10278x
Run:  [52/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.147704ms GPU, 0.172288ms CPU, 0.06s total GPU, 0.11s total wall, 412x 
Pass: Batch: 0.146122ms GPU, 0.50s total GPU, 0.50s total wall, 3453x
Run:  [53/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.081948ms GPU, 0.105716ms CPU, 0.04s total GPU, 0.08s total wall, 428x 
Pass: Batch: 0.080000ms GPU, 1.48s total GPU, 1.48s total wall, 18528x
Run:  [54/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.519616ms GPU, 0.543971ms CPU, 0.20s total GPU, 0.24s total wall, 376x 
Pass: Batch: 0.519868ms GPU, 0.52s total GPU, 0.52s total wall, 1003x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.955945ms GPU, 2.982171ms CPU, 1.04s total GPU, 1.08s total wall, 352x 
Pass: Batch: 2.954161ms GPU, 1.04s total GPU, 1.04s total wall, 352x
Run:  [56/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.613548ms GPU, 4.638573ms CPU, 2.95s total GPU, 3.02s total wall, 640x 
Pass: Batch: 4.611730ms GPU, 2.95s total GPU, 2.95s total wall, 640x
Run:  [57/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.664443ms GPU, 1.687975ms CPU, 0.67s total GPU, 0.72s total wall, 404x 
Pass: Batch: 1.662717ms GPU, 0.67s total GPU, 0.67s total wall, 404x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.247973ms GPU, 3.272546ms CPU, 1.25s total GPU, 1.29s total wall, 384x 
Pass: Batch: 3.253045ms GPU, 1.25s total GPU, 1.25s total wall, 384x
Run:  [59/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.254637ms GPU, 3.278365ms CPU, 1.20s total GPU, 1.24s total wall, 370x 
Pass: Batch: 3.253746ms GPU, 1.20s total GPU, 1.20s total wall, 370x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.544382ms GPU, 2.568482ms CPU, 1.47s total GPU, 1.53s total wall, 578x 
Pass: Batch: 2.542052ms GPU, 1.47s total GPU, 1.47s total wall, 578x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.552349ms GPU, 2.575844ms CPU, 0.77s total GPU, 0.81s total wall, 302x 
Pass: Batch: 2.551075ms GPU, 0.77s total GPU, 0.77s total wall, 302x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.646914ms GPU, 1.671409ms CPU, 0.65s total GPU, 0.69s total wall, 392x 
Pass: Batch: 1.645537ms GPU, 0.65s total GPU, 0.65s total wall, 392x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.092387ms GPU, 0.116228ms CPU, 0.04s total GPU, 0.10s total wall, 486x 
Pass: Batch: 0.093916ms GPU, 0.51s total GPU, 0.51s total wall, 5467x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.092268ms GPU, 0.117101ms CPU, 0.04s total GPU, 0.09s total wall, 440x 
Pass: Batch: 0.094483ms GPU, 0.52s total GPU, 0.52s total wall, 5526x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.225408ms GPU, 0.250646ms CPU, 0.12s total GPU, 0.18s total wall, 542x 
Pass: Batch: 0.219052ms GPU, 0.51s total GPU, 0.51s total wall, 2345x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.211755ms GPU, 0.236375ms CPU, 0.07s total GPU, 0.10s total wall, 322x 
Pass: Batch: 0.210319ms GPU, 0.51s total GPU, 0.51s total wall, 2435x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.447870ms GPU, 0.470783ms CPU, 0.15s total GPU, 0.19s total wall, 334x 
Pass: Batch: 0.446326ms GPU, 0.52s total GPU, 0.52s total wall, 1162x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.284491ms GPU, 0.309126ms CPU, 0.12s total GPU, 0.16s total wall, 408x 
Pass: Batch: 0.284696ms GPU, 0.52s total GPU, 0.52s total wall, 1822x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.286571ms GPU, 0.312662ms CPU, 0.11s total GPU, 0.15s total wall, 370x 
Pass: Batch: 0.285978ms GPU, 0.52s total GPU, 0.52s total wall, 1809x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.234140ms GPU, 0.258478ms CPU, 0.08s total GPU, 0.12s total wall, 346x 
Pass: Batch: 0.234966ms GPU, 0.52s total GPU, 0.52s total wall, 2205x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.570210ms GPU, 0.594491ms CPU, 0.23s total GPU, 0.27s total wall, 396x 
Pass: Batch: 0.578747ms GPU, 0.53s total GPU, 0.53s total wall, 919x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.394688ms GPU, 0.417910ms CPU, 0.15s total GPU, 0.20s total wall, 392x 
Pass: Batch: 0.401621ms GPU, 0.53s total GPU, 0.53s total wall, 1321x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.303912ms GPU, 0.328421ms CPU, 0.18s total GPU, 0.25s total wall, 598x 
Pass: Batch: 0.301686ms GPU, 0.52s total GPU, 0.52s total wall, 1713x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.569987ms GPU, 0.594509ms CPU, 0.19s total GPU, 0.23s total wall, 340x 
Pass: Batch: 0.584610ms GPU, 0.54s total GPU, 0.54s total wall, 916x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.393959ms GPU, 0.417132ms CPU, 0.16s total GPU, 0.20s total wall, 398x 
Pass: Batch: 0.402652ms GPU, 0.53s total GPU, 0.53s total wall, 1328x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.305876ms GPU, 0.332083ms CPU, 0.11s total GPU, 0.16s total wall, 374x 
Pass: Batch: 0.304152ms GPU, 1.39s total GPU, 1.39s total wall, 4575x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.071358ms GPU, 1.097426ms CPU, 0.42s total GPU, 0.47s total wall, 394x 
Pass: Batch: 1.067240ms GPU, 0.52s total GPU, 0.52s total wall, 489x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.827542ms GPU, 0.852131ms CPU, 0.35s total GPU, 0.39s total wall, 420x 
Pass: Batch: 0.834648ms GPU, 0.53s total GPU, 0.53s total wall, 631x
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.001563ms GPU, 0.022758ms CPU, 0.00s total GPU, 0.03s total wall, 312x 
Pass: Batch: 0.000047ms GPU, 1.39s total GPU, 1.39s total wall, 29754122x
Skip: N/A
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.589217ms GPU, 1.613050ms CPU, 0.67s total GPU, 0.71s total wall, 420x 
Pass: Batch: 1.603326ms GPU, 0.67s total GPU, 0.67s total wall, 420x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.297771ms GPU, 0.322544ms CPU, 0.11s total GPU, 0.15s total wall, 380x 
Pass: Batch: 0.308228ms GPU, 0.54s total GPU, 0.54s total wall, 1743x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.115522ms GPU, 1.141747ms CPU, 0.37s total GPU, 0.40s total wall, 328x 
Pass: Batch: 1.123598ms GPU, 0.53s total GPU, 0.53s total wall, 471x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.062687ms GPU, 1.086212ms CPU, 0.35s total GPU, 0.38s total wall, 328x 
Pass: Batch: 1.059722ms GPU, 0.52s total GPU, 0.52s total wall, 494x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.179650ms GPU, 2.203811ms CPU, 1.53s total GPU, 1.60s total wall, 700x 
Pass: Batch: 2.187185ms GPU, 1.53s total GPU, 1.53s total wall, 700x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.023089ms GPU, 1.047233ms CPU, 0.72s total GPU, 0.80s total wall, 706x 
Pass: Batch: 1.034898ms GPU, 0.73s total GPU, 0.73s total wall, 706x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.932225ms GPU, 0.956166ms CPU, 0.33s total GPU, 0.37s total wall, 358x 
Pass: Batch: 0.929756ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.862602ms GPU, 1.891882ms CPU, 1.10s total GPU, 1.17s total wall, 590x 
Pass: Batch: 1.878912ms GPU, 1.11s total GPU, 1.11s total wall, 590x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.128588ms GPU, 5.153790ms CPU, 1.59s total GPU, 1.62s total wall, 310x 
Pass: Batch: 5.120941ms GPU, 1.59s total GPU, 1.59s total wall, 310x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.463541ms GPU, 5.488609ms CPU, 2.36s total GPU, 2.41s total wall, 432x 
Pass: Batch: 5.462448ms GPU, 2.36s total GPU, 2.36s total wall, 432x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.464048ms GPU, 5.488072ms CPU, 2.25s total GPU, 2.30s total wall, 412x 
Pass: Batch: 5.462570ms GPU, 2.25s total GPU, 2.25s total wall, 412x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.851887ms GPU, 8.879772ms CPU, 3.52s total GPU, 3.57s total wall, 398x 
Pass: Batch: 8.840066ms GPU, 3.52s total GPU, 3.52s total wall, 398x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.696363ms GPU, 2.720941ms CPU, 1.09s total GPU, 1.13s total wall, 404x 
Pass: Batch: 2.694841ms GPU, 1.09s total GPU, 1.09s total wall, 404x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.862859ms GPU, 2.896167ms CPU, 1.33s total GPU, 1.39s total wall, 464x 
Pass: Batch: 2.861469ms GPU, 1.33s total GPU, 1.33s total wall, 464x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.321046ms GPU, 3.344374ms CPU, 1.20s total GPU, 1.24s total wall, 362x 
Pass: Batch: 3.319435ms GPU, 1.20s total GPU, 1.20s total wall, 362x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.087566ms GPU, 3.113990ms CPU, 1.17s total GPU, 1.22s total wall, 380x 
Pass: Batch: 3.086177ms GPU, 1.17s total GPU, 1.17s total wall, 380x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.080810ms GPU, 3.105808ms CPU, 1.56s total GPU, 1.61s total wall, 506x 
Pass: Batch: 3.079332ms GPU, 1.56s total GPU, 1.56s total wall, 506x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.337033ms GPU, 4.360487ms CPU, 1.47s total GPU, 1.51s total wall, 340x 
Pass: Batch: 4.335658ms GPU, 1.47s total GPU, 1.47s total wall, 340x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.184557ms GPU, 4.210550ms CPU, 1.96s total GPU, 2.01s total wall, 468x 
Pass: Batch: 4.183062ms GPU, 1.96s total GPU, 1.96s total wall, 468x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.281760ms GPU, 6.308098ms CPU, 2.61s total GPU, 2.66s total wall, 416x 
Pass: Batch: 6.280175ms GPU, 2.61s total GPU, 2.61s total wall, 416x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.164010ms GPU, 14.189220ms CPU, 5.47s total GPU, 5.51s total wall, 386x 
Pass: Batch: 14.162374ms GPU, 5.47s total GPU, 5.47s total wall, 386x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.580357ms GPU, 2.606885ms CPU, 1.23s total GPU, 1.28s total wall, 476x 
Pass: Batch: 2.578748ms GPU, 1.23s total GPU, 1.23s total wall, 476x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.491519ms GPU, 2.515075ms CPU, 0.92s total GPU, 0.96s total wall, 368x 
Pass: Batch: 2.490001ms GPU, 0.92s total GPU, 0.92s total wall, 368x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.661450ms GPU, 1.685700ms CPU, 0.56s total GPU, 0.60s total wall, 338x 
Pass: Batch: 1.659862ms GPU, 0.56s total GPU, 0.56s total wall, 338x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.646358ms GPU, 3.671324ms CPU, 1.68s total GPU, 1.73s total wall, 462x 
Pass: Batch: 3.644837ms GPU, 1.68s total GPU, 1.68s total wall, 462x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.267314ms GPU, 6.291725ms CPU, 2.04s total GPU, 2.08s total wall, 326x 
Pass: Batch: 6.265718ms GPU, 2.04s total GPU, 2.04s total wall, 326x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.358791ms GPU, 10.384492ms CPU, 4.52s total GPU, 4.56s total wall, 436x 
Pass: Batch: 10.357295ms GPU, 4.52s total GPU, 4.52s total wall, 436x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.279117ms GPU, 5.303238ms CPU, 2.14s total GPU, 2.18s total wall, 406x 
Pass: Batch: 5.277535ms GPU, 2.14s total GPU, 2.14s total wall, 406x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.618053ms GPU, 5.642004ms CPU, 2.38s total GPU, 2.42s total wall, 424x 
Pass: Batch: 5.616466ms GPU, 2.38s total GPU, 2.38s total wall, 424x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.618068ms GPU, 5.641716ms CPU, 2.46s total GPU, 2.50s total wall, 438x 
Pass: Batch: 5.616460ms GPU, 2.46s total GPU, 2.46s total wall, 438x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 9.002716ms GPU, 9.026332ms CPU, 3.55s total GPU, 3.59s total wall, 394x 
Pass: Batch: 9.000516ms GPU, 3.55s total GPU, 3.55s total wall, 394x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.871453ms GPU, 2.906152ms CPU, 1.22s total GPU, 1.27s total wall, 424x 
Pass: Batch: 2.869889ms GPU, 1.22s total GPU, 1.22s total wall, 424x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.037716ms GPU, 3.061647ms CPU, 1.02s total GPU, 1.05s total wall, 336x 
Pass: Batch: 3.036227ms GPU, 1.02s total GPU, 1.02s total wall, 336x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.841970ms GPU, 3.866035ms CPU, 1.29s total GPU, 1.32s total wall, 336x 
Pass: Batch: 3.840491ms GPU, 1.29s total GPU, 1.29s total wall, 336x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.300429ms GPU, 3.324170ms CPU, 1.27s total GPU, 1.31s total wall, 386x 
Pass: Batch: 3.298514ms GPU, 1.27s total GPU, 1.27s total wall, 386x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.301636ms GPU, 3.326434ms CPU, 1.80s total GPU, 1.85s total wall, 544x 
Pass: Batch: 3.299784ms GPU, 1.80s total GPU, 1.80s total wall, 544x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.763957ms GPU, 5.788394ms CPU, 1.93s total GPU, 1.96s total wall, 334x 
Pass: Batch: 5.762416ms GPU, 1.92s total GPU, 1.92s total wall, 334x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.991803ms GPU, 5.016598ms CPU, 2.62s total GPU, 2.67s total wall, 524x 
Pass: Batch: 4.990322ms GPU, 2.61s total GPU, 2.62s total wall, 524x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.463428ms GPU, 6.488086ms CPU, 2.08s total GPU, 2.11s total wall, 322x 
Pass: Batch: 6.461825ms GPU, 2.08s total GPU, 2.08s total wall, 322x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 14.346414ms GPU, 14.370658ms CPU, 5.31s total GPU, 5.34s total wall, 370x 
Pass: Batch: 14.345003ms GPU, 5.31s total GPU, 5.31s total wall, 370x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.765147ms GPU, 2.790817ms CPU, 1.09s total GPU, 1.13s total wall, 394x 
Pass: Batch: 2.763488ms GPU, 1.09s total GPU, 1.09s total wall, 394x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.667864ms GPU, 2.692861ms CPU, 0.82s total GPU, 0.85s total wall, 308x 
Pass: Batch: 2.666340ms GPU, 0.82s total GPU, 0.82s total wall, 308x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.723225ms GPU, 6.747858ms CPU, 2.06s total GPU, 2.09s total wall, 306x 
Pass: Batch: 6.721593ms GPU, 2.06s total GPU, 2.06s total wall, 306x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.824998ms GPU, 3.850032ms CPU, 1.87s total GPU, 1.92s total wall, 490x 
Pass: Batch: 3.823468ms GPU, 1.87s total GPU, 1.87s total wall, 490x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.456163ms GPU, 6.481067ms CPU, 2.84s total GPU, 2.88s total wall, 440x 
Pass: Batch: 6.454453ms GPU, 2.84s total GPU, 2.84s total wall, 440x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.540608ms GPU, 10.564656ms CPU, 4.32s total GPU, 4.36s total wall, 410x 
Pass: Batch: 10.539113ms GPU, 4.32s total GPU, 4.32s total wall, 410x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.653197ms GPU, 2.677553ms CPU, 1.96s total GPU, 2.02s total wall, 740x 
Pass: Batch: 2.667326ms GPU, 1.97s total GPU, 1.97s total wall, 740x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.540356ms GPU, 3.565194ms CPU, 2.27s total GPU, 2.32s total wall, 640x 
Pass: Batch: 3.536762ms GPU, 2.26s total GPU, 2.26s total wall, 640x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.755628ms GPU, 3.779306ms CPU, 2.01s total GPU, 2.05s total wall, 536x 
Pass: Batch: 3.751988ms GPU, 2.01s total GPU, 2.01s total wall, 536x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.882059ms GPU, 5.907511ms CPU, 3.02s total GPU, 3.07s total wall, 514x 
Pass: Batch: 5.872449ms GPU, 3.02s total GPU, 3.02s total wall, 514x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.822287ms GPU, 1.848066ms CPU, 0.66s total GPU, 0.69s total wall, 360x 
Pass: Batch: 1.820154ms GPU, 0.66s total GPU, 0.66s total wall, 360x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.937228ms GPU, 1.961367ms CPU, 0.83s total GPU, 0.87s total wall, 430x 
Pass: Batch: 1.941169ms GPU, 0.83s total GPU, 0.83s total wall, 430x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.552219ms GPU, 3.576728ms CPU, 1.40s total GPU, 1.43s total wall, 394x 
Pass: Batch: 3.547697ms GPU, 1.40s total GPU, 1.40s total wall, 394x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.457002ms GPU, 4.481801ms CPU, 3.13s total GPU, 3.19s total wall, 702x 
Pass: Batch: 4.449521ms GPU, 3.12s total GPU, 3.12s total wall, 702x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.124252ms GPU, 4.148612ms CPU, 2.96s total GPU, 3.02s total wall, 718x 
Pass: Batch: 4.113375ms GPU, 2.95s total GPU, 2.95s total wall, 718x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.254852ms GPU, 10.279780ms CPU, 6.58s total GPU, 6.64s total wall, 642x 
Pass: Batch: 10.242557ms GPU, 6.58s total GPU, 6.58s total wall, 642x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.383568ms GPU, 7.408574ms CPU, 5.17s total GPU, 5.23s total wall, 700x 
Pass: Batch: 7.388257ms GPU, 5.17s total GPU, 5.17s total wall, 700x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.214744ms GPU, 9.240070ms CPU, 6.38s total GPU, 6.43s total wall, 692x 
Pass: Batch: 9.205196ms GPU, 6.37s total GPU, 6.37s total wall, 692x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.920536ms GPU, 9.945392ms CPU, 5.40s total GPU, 5.44s total wall, 544x 
Pass: Batch: 9.905349ms GPU, 5.39s total GPU, 5.39s total wall, 544x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.066421ms GPU, 3.091188ms CPU, 1.80s total GPU, 1.85s total wall, 588x 
Pass: Batch: 3.082935ms GPU, 1.81s total GPU, 1.81s total wall, 588x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.426733ms GPU, 3.451109ms CPU, 1.93s total GPU, 1.98s total wall, 564x 
Pass: Batch: 3.424726ms GPU, 1.93s total GPU, 1.93s total wall, 564x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.860166ms GPU, 6.885121ms CPU, 3.47s total GPU, 3.51s total wall, 506x 
Pass: Batch: 6.843536ms GPU, 3.46s total GPU, 3.46s total wall, 506x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.889320ms GPU, 4.917443ms CPU, 2.86s total GPU, 2.91s total wall, 584x 
Pass: Batch: 4.893926ms GPU, 2.86s total GPU, 2.86s total wall, 584x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.720438ms GPU, 6.745585ms CPU, 5.62s total GPU, 5.69s total wall, 836x 
Pass: Batch: 6.708809ms GPU, 5.61s total GPU, 5.61s total wall, 836x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.416861ms GPU, 10.442315ms CPU, 5.48s total GPU, 5.52s total wall, 526x 
Pass: Batch: 10.402676ms GPU, 5.47s total GPU, 5.47s total wall, 526x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.439291ms GPU, 4.463994ms CPU, 2.35s total GPU, 2.39s total wall, 530x 
Pass: Batch: 4.435551ms GPU, 2.35s total GPU, 2.35s total wall, 530x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.540915ms GPU, 4.565823ms CPU, 2.77s total GPU, 2.82s total wall, 610x 
Pass: Batch: 4.537460ms GPU, 2.77s total GPU, 2.77s total wall, 610x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.746453ms GPU, 4.770391ms CPU, 2.36s total GPU, 2.40s total wall, 498x 
Pass: Batch: 4.741215ms GPU, 2.36s total GPU, 2.36s total wall, 498x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.838590ms GPU, 8.863400ms CPU, 5.29s total GPU, 5.33s total wall, 598x 
Pass: Batch: 8.827680ms GPU, 5.28s total GPU, 5.28s total wall, 598x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.860282ms GPU, 1.884696ms CPU, 0.79s total GPU, 0.82s total wall, 422x 
Pass: Batch: 1.859943ms GPU, 0.78s total GPU, 0.78s total wall, 422x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.007150ms GPU, 2.031234ms CPU, 1.00s total GPU, 1.05s total wall, 500x 
Pass: Batch: 2.004321ms GPU, 1.00s total GPU, 1.00s total wall, 500x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.983816ms GPU, 5.007973ms CPU, 3.70s total GPU, 3.76s total wall, 742x 
Pass: Batch: 4.970987ms GPU, 3.69s total GPU, 3.69s total wall, 742x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.322104ms GPU, 7.346830ms CPU, 4.25s total GPU, 4.30s total wall, 580x 
Pass: Batch: 7.313292ms GPU, 4.24s total GPU, 4.24s total wall, 580x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.229168ms GPU, 7.253426ms CPU, 4.32s total GPU, 4.37s total wall, 598x 
Pass: Batch: 7.220495ms GPU, 4.32s total GPU, 4.32s total wall, 598x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.558205ms GPU, 16.583828ms CPU, 14.31s total GPU, 14.38s total wall, 864x 
Pass: Batch: 16.545713ms GPU, 14.30s total GPU, 14.30s total wall, 864x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.027168ms GPU, 9.051928ms CPU, 7.08s total GPU, 7.14s total wall, 784x 
Pass: Batch: 9.020910ms GPU, 7.07s total GPU, 7.07s total wall, 784x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.862704ms GPU, 14.888612ms CPU, 10.64s total GPU, 10.70s total wall, 716x 
Pass: Batch: 14.852882ms GPU, 10.63s total GPU, 10.63s total wall, 716x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.343856ms GPU, 11.369629ms CPU, 8.19s total GPU, 8.25s total wall, 722x 
Pass: Batch: 11.329187ms GPU, 8.18s total GPU, 8.18s total wall, 722x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.111532ms GPU, 3.136001ms CPU, 1.99s total GPU, 2.04s total wall, 640x 
Pass: Batch: 3.113121ms GPU, 1.99s total GPU, 1.99s total wall, 640x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.480807ms GPU, 3.505605ms CPU, 2.05s total GPU, 2.10s total wall, 588x 
Pass: Batch: 3.497418ms GPU, 2.06s total GPU, 2.06s total wall, 588x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.811909ms GPU, 10.837508ms CPU, 4.82s total GPU, 4.86s total wall, 446x 
Pass: Batch: 10.795107ms GPU, 4.81s total GPU, 4.81s total wall, 446x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.321948ms GPU, 6.346606ms CPU, 3.36s total GPU, 3.41s total wall, 532x 
Pass: Batch: 6.317726ms GPU, 3.36s total GPU, 3.36s total wall, 532x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.898926ms GPU, 6.925594ms CPU, 4.59s total GPU, 4.65s total wall, 666x 
Pass: Batch: 6.890227ms GPU, 4.59s total GPU, 4.59s total wall, 666x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 42.394477ms GPU, 42.422483ms CPU, 15.01s total GPU, 15.04s total wall, 354x 
Pass: Batch: 42.379681ms GPU, 15.00s total GPU, 15.00s total wall, 354x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.682606ms GPU, 2.707621ms CPU, 1.92s total GPU, 1.97s total wall, 714x 
Pass: Batch: 2.700644ms GPU, 1.93s total GPU, 1.93s total wall, 714x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.615461ms GPU, 3.639359ms CPU, 1.24s total GPU, 1.26s total wall, 342x 
Pass: Batch: 3.610496ms GPU, 1.23s total GPU, 1.23s total wall, 342x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.740631ms GPU, 3.764446ms CPU, 2.03s total GPU, 2.07s total wall, 542x 
Pass: Batch: 3.736306ms GPU, 2.03s total GPU, 2.03s total wall, 542x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.086987ms GPU, 4.111179ms CPU, 2.25s total GPU, 2.29s total wall, 550x 
Pass: Batch: 4.078296ms GPU, 2.24s total GPU, 2.24s total wall, 550x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.828417ms GPU, 1.852841ms CPU, 1.04s total GPU, 1.09s total wall, 570x 
Pass: Batch: 1.825645ms GPU, 1.04s total GPU, 1.04s total wall, 570x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.941721ms GPU, 1.966032ms CPU, 1.05s total GPU, 1.09s total wall, 540x 
Pass: Batch: 1.944773ms GPU, 1.05s total GPU, 1.05s total wall, 540x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.537297ms GPU, 3.561467ms CPU, 2.12s total GPU, 2.17s total wall, 600x 
Pass: Batch: 3.532556ms GPU, 2.12s total GPU, 2.12s total wall, 600x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.464675ms GPU, 4.489028ms CPU, 2.55s total GPU, 2.60s total wall, 572x 
Pass: Batch: 4.455648ms GPU, 2.55s total GPU, 2.55s total wall, 572x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.910774ms GPU, 3.938785ms CPU, 2.65s total GPU, 2.71s total wall, 678x 
Pass: Batch: 3.900902ms GPU, 2.64s total GPU, 2.64s total wall, 678x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.263966ms GPU, 10.288918ms CPU, 9.85s total GPU, 9.93s total wall, 960x 
Pass: Batch: 10.252174ms GPU, 9.84s total GPU, 9.84s total wall, 960x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.418262ms GPU, 7.442764ms CPU, 4.78s total GPU, 4.83s total wall, 644x 
Pass: Batch: 7.410807ms GPU, 4.77s total GPU, 4.77s total wall, 644x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.185279ms GPU, 9.210269ms CPU, 5.36s total GPU, 5.41s total wall, 584x 
Pass: Batch: 9.175151ms GPU, 5.36s total GPU, 5.36s total wall, 584x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.922337ms GPU, 9.947508ms CPU, 4.70s total GPU, 4.74s total wall, 474x 
Pass: Batch: 9.903405ms GPU, 4.69s total GPU, 4.69s total wall, 474x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.074343ms GPU, 3.098654ms CPU, 1.29s total GPU, 1.32s total wall, 420x 
Pass: Batch: 3.087850ms GPU, 1.30s total GPU, 1.30s total wall, 420x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.422109ms GPU, 3.445886ms CPU, 2.29s total GPU, 2.34s total wall, 668x 
Pass: Batch: 3.426989ms GPU, 2.29s total GPU, 2.29s total wall, 668x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.833101ms GPU, 6.857844ms CPU, 4.93s total GPU, 4.99s total wall, 722x 
Pass: Batch: 6.815595ms GPU, 4.92s total GPU, 4.92s total wall, 722x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.864124ms GPU, 4.888793ms CPU, 1.96s total GPU, 1.99s total wall, 402x 
Pass: Batch: 4.863226ms GPU, 1.96s total GPU, 1.96s total wall, 402x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.739061ms GPU, 6.764153ms CPU, 4.29s total GPU, 4.34s total wall, 636x 
Pass: Batch: 6.717965ms GPU, 4.27s total GPU, 4.27s total wall, 636x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.492692ms GPU, 7.517796ms CPU, 5.01s total GPU, 5.06s total wall, 668x 
Pass: Batch: 7.490140ms GPU, 5.00s total GPU, 5.00s total wall, 668x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.462295ms GPU, 4.486611ms CPU, 1.62s total GPU, 1.64s total wall, 362x 
Pass: Batch: 4.456895ms GPU, 1.61s total GPU, 1.61s total wall, 362x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.482412ms GPU, 4.506953ms CPU, 2.41s total GPU, 2.45s total wall, 538x 
Pass: Batch: 4.478913ms GPU, 2.41s total GPU, 2.41s total wall, 538x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.726715ms GPU, 4.751327ms CPU, 3.51s total GPU, 3.57s total wall, 742x 
Pass: Batch: 4.721257ms GPU, 3.50s total GPU, 3.50s total wall, 742x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.879446ms GPU, 8.904877ms CPU, 4.10s total GPU, 4.14s total wall, 462x 
Pass: Batch: 8.867816ms GPU, 4.10s total GPU, 4.10s total wall, 462x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.865553ms GPU, 1.889922ms CPU, 0.94s total GPU, 0.98s total wall, 502x 
Pass: Batch: 1.863090ms GPU, 0.94s total GPU, 0.94s total wall, 502x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.011231ms GPU, 2.035108ms CPU, 1.14s total GPU, 1.19s total wall, 568x 
Pass: Batch: 2.007977ms GPU, 1.14s total GPU, 1.14s total wall, 568x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.984552ms GPU, 5.009040ms CPU, 2.94s total GPU, 2.99s total wall, 590x 
Pass: Batch: 4.979957ms GPU, 2.94s total GPU, 2.94s total wall, 590x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.360733ms GPU, 7.385233ms CPU, 6.33s total GPU, 6.40s total wall, 860x 
Pass: Batch: 7.354519ms GPU, 6.32s total GPU, 6.33s total wall, 860x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.234263ms GPU, 7.259499ms CPU, 5.34s total GPU, 5.40s total wall, 738x 
Pass: Batch: 7.228101ms GPU, 5.33s total GPU, 5.33s total wall, 738x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.606788ms GPU, 16.632097ms CPU, 14.28s total GPU, 14.36s total wall, 860x 
Pass: Batch: 16.595390ms GPU, 14.27s total GPU, 14.27s total wall, 860x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.017719ms GPU, 9.042862ms CPU, 5.14s total GPU, 5.19s total wall, 570x 
Pass: Batch: 9.011958ms GPU, 5.14s total GPU, 5.14s total wall, 570x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.841509ms GPU, 10.867548ms CPU, 8.78s total GPU, 8.85s total wall, 810x 
Pass: Batch: 10.833939ms GPU, 8.78s total GPU, 8.78s total wall, 810x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.308769ms GPU, 11.333660ms CPU, 8.12s total GPU, 8.18s total wall, 718x 
Pass: Batch: 11.292793ms GPU, 8.11s total GPU, 8.11s total wall, 718x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.108980ms GPU, 3.133010ms CPU, 1.43s total GPU, 1.47s total wall, 460x 
Pass: Batch: 3.117123ms GPU, 1.43s total GPU, 1.43s total wall, 460x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.498941ms GPU, 3.522327ms CPU, 1.38s total GPU, 1.41s total wall, 394x 
Pass: Batch: 3.496890ms GPU, 1.38s total GPU, 1.38s total wall, 394x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.796708ms GPU, 10.821662ms CPU, 5.74s total GPU, 5.79s total wall, 532x 
Pass: Batch: 10.781809ms GPU, 5.74s total GPU, 5.74s total wall, 532x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.316322ms GPU, 6.341678ms CPU, 3.07s total GPU, 3.11s total wall, 486x 
Pass: Batch: 6.312187ms GPU, 3.07s total GPU, 3.07s total wall, 486x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.883146ms GPU, 6.908885ms CPU, 3.87s total GPU, 3.91s total wall, 562x 
Pass: Batch: 6.874145ms GPU, 3.86s total GPU, 3.86s total wall, 562x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 42.303349ms GPU, 42.330455ms CPU, 14.98s total GPU, 15.00s total wall, 354x 
Pass: Batch: 42.288166ms GPU, 14.97s total GPU, 14.97s total wall, 354x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.399694ms GPU, 1.423726ms CPU, 0.69s total GPU, 0.74s total wall, 492x 
Pass: Batch: 1.419737ms GPU, 0.70s total GPU, 0.70s total wall, 492x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.410415ms GPU, 1.434234ms CPU, 0.49s total GPU, 0.53s total wall, 348x 
Pass: Batch: 1.408475ms GPU, 0.52s total GPU, 0.52s total wall, 371x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.472789ms GPU, 1.498085ms CPU, 0.60s total GPU, 0.65s total wall, 408x 
Pass: Batch: 1.470738ms GPU, 0.60s total GPU, 0.60s total wall, 408x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.466133ms GPU, 1.489853ms CPU, 0.72s total GPU, 0.78s total wall, 494x 
Pass: Batch: 1.473994ms GPU, 0.73s total GPU, 0.73s total wall, 494x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.324128ms GPU, 1.348465ms CPU, 0.42s total GPU, 0.45s total wall, 314x 
Pass: Batch: 1.321813ms GPU, 0.52s total GPU, 0.52s total wall, 396x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.339378ms GPU, 1.363326ms CPU, 0.54s total GPU, 0.58s total wall, 402x 
Pass: Batch: 1.337425ms GPU, 0.54s total GPU, 0.54s total wall, 402x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.361957ms GPU, 1.386138ms CPU, 0.49s total GPU, 0.53s total wall, 358x 
Pass: Batch: 1.361870ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.135355ms GPU, 1.161148ms CPU, 0.45s total GPU, 0.50s total wall, 398x 
Pass: Batch: 1.134010ms GPU, 0.52s total GPU, 0.52s total wall, 461x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.129611ms GPU, 1.154088ms CPU, 0.35s total GPU, 0.39s total wall, 314x 
Pass: Batch: 1.127329ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.804613ms GPU, 1.828619ms CPU, 0.90s total GPU, 0.95s total wall, 496x 
Pass: Batch: 1.814584ms GPU, 0.90s total GPU, 0.90s total wall, 496x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.716286ms GPU, 2.740874ms CPU, 1.49s total GPU, 1.55s total wall, 550x 
Pass: Batch: 2.711131ms GPU, 1.49s total GPU, 1.49s total wall, 550x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.298768ms GPU, 2.324184ms CPU, 0.83s total GPU, 0.87s total wall, 362x 
Pass: Batch: 2.311878ms GPU, 0.84s total GPU, 0.84s total wall, 362x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.023476ms GPU, 4.048172ms CPU, 1.54s total GPU, 1.58s total wall, 382x 
Pass: Batch: 4.022409ms GPU, 1.54s total GPU, 1.54s total wall, 382x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.992524ms GPU, 1.016237ms CPU, 0.45s total GPU, 0.50s total wall, 450x 
Pass: Batch: 0.992680ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.867053ms GPU, 0.906181ms CPU, 0.43s total GPU, 0.49s total wall, 498x 
Pass: Batch: 0.865468ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.869419ms GPU, 0.904280ms CPU, 0.31s total GPU, 0.36s total wall, 360x 
Pass: Batch: 0.867848ms GPU, 0.52s total GPU, 0.52s total wall, 603x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.855594ms GPU, 0.884373ms CPU, 0.89s total GPU, 1.01s total wall, 1038x 
Pass: Batch: 0.854381ms GPU, 0.89s total GPU, 0.89s total wall, 1038x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.517686ms GPU, 1.541688ms CPU, 0.74s total GPU, 0.80s total wall, 490x 
Pass: Batch: 1.522038ms GPU, 0.75s total GPU, 0.75s total wall, 490x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.658630ms GPU, 1.684786ms CPU, 0.74s total GPU, 0.79s total wall, 444x 
Pass: Batch: 1.656709ms GPU, 0.74s total GPU, 0.74s total wall, 444x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.608647ms GPU, 1.632997ms CPU, 0.88s total GPU, 0.93s total wall, 544x 
Pass: Batch: 1.604860ms GPU, 0.87s total GPU, 0.87s total wall, 544x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.603502ms GPU, 1.627759ms CPU, 0.85s total GPU, 0.90s total wall, 528x 
Pass: Batch: 1.595016ms GPU, 0.84s total GPU, 0.84s total wall, 528x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.655798ms GPU, 1.680312ms CPU, 1.00s total GPU, 1.06s total wall, 602x 
Pass: Batch: 1.652586ms GPU, 0.99s total GPU, 0.99s total wall, 602x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.674205ms GPU, 2.702339ms CPU, 1.63s total GPU, 1.69s total wall, 608x 
Pass: Batch: 2.670186ms GPU, 1.62s total GPU, 1.62s total wall, 608x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.443930ms GPU, 1.468635ms CPU, 0.64s total GPU, 0.69s total wall, 446x 
Pass: Batch: 1.442035ms GPU, 0.64s total GPU, 0.64s total wall, 446x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.454449ms GPU, 1.478870ms CPU, 0.57s total GPU, 0.61s total wall, 394x 
Pass: Batch: 1.450317ms GPU, 0.57s total GPU, 0.57s total wall, 394x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.563850ms GPU, 2.588477ms CPU, 1.26s total GPU, 1.30s total wall, 490x 
Pass: Batch: 2.552010ms GPU, 1.25s total GPU, 1.25s total wall, 490x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.330573ms GPU, 3.353734ms CPU, 1.07s total GPU, 1.10s total wall, 322x 
Pass: Batch: 3.327529ms GPU, 1.07s total GPU, 1.07s total wall, 322x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.288247ms GPU, 3.312343ms CPU, 1.25s total GPU, 1.29s total wall, 380x 
Pass: Batch: 3.284890ms GPU, 1.25s total GPU, 1.25s total wall, 380x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.728227ms GPU, 3.753395ms CPU, 1.36s total GPU, 1.39s total wall, 364x 
Pass: Batch: 3.726516ms GPU, 1.36s total GPU, 1.36s total wall, 364x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.904931ms GPU, 2.928485ms CPU, 1.18s total GPU, 1.22s total wall, 406x 
Pass: Batch: 2.902760ms GPU, 1.18s total GPU, 1.18s total wall, 406x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.326638ms GPU, 3.352440ms CPU, 1.29s total GPU, 1.33s total wall, 388x 
Pass: Batch: 3.324495ms GPU, 1.29s total GPU, 1.29s total wall, 388x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.474603ms GPU, 4.499024ms CPU, 1.87s total GPU, 1.91s total wall, 418x 
Pass: Batch: 4.472727ms GPU, 1.87s total GPU, 1.87s total wall, 418x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.057592ms GPU, 1.081546ms CPU, 0.34s total GPU, 0.37s total wall, 318x 
Pass: Batch: 1.066737ms GPU, 0.53s total GPU, 0.53s total wall, 494x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.847264ms GPU, 0.871770ms CPU, 0.44s total GPU, 0.49s total wall, 520x 
Pass: Batch: 0.853808ms GPU, 0.53s total GPU, 0.53s total wall, 620x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.526978ms GPU, 2.551262ms CPU, 1.07s total GPU, 1.11s total wall, 422x 
Pass: Batch: 2.514002ms GPU, 1.06s total GPU, 1.06s total wall, 422x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.431958ms GPU, 2.455952ms CPU, 1.14s total GPU, 1.18s total wall, 468x 
Pass: Batch: 2.413260ms GPU, 1.13s total GPU, 1.13s total wall, 468x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.681212ms GPU, 1.705082ms CPU, 0.95s total GPU, 1.00s total wall, 564x 
Pass: Batch: 1.679687ms GPU, 0.95s total GPU, 0.95s total wall, 564x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.043191ms GPU, 9.068205ms CPU, 3.29s total GPU, 3.33s total wall, 364x 
Pass: Batch: 9.040904ms GPU, 3.29s total GPU, 3.29s total wall, 364x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 805306368 |    360x |   1.385 ms | 0.52% |   1.359 ms | 0.04% | 592.381G |    385x |   1.358 ms |        0 ULP |
|              DF64_48b | 805306368 |    512x | 426.496 us | 1.71% | 402.353 us | 1.08% |   2.001T |   1250x | 409.838 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 805306368 |    564x | 256.327 us | 2.71% | 232.084 us | 1.82% |   3.470T |   2185x | 231.730 us | rel 8.22e-15 |
|              TF72_72b | 805306368 |    662x | 927.588 us | 1.44% | 903.007 us | 1.40% | 891.805G |    662x | 914.703 us | rel 4.54e-15 |
|             uFP64_61b | 805306368 |    382x | 808.253 us | 1.95% | 784.108 us | 1.82% |   1.027T |    672x | 776.038 us | rel 4.54e-15 |
|        uFP64_DualPipe | 805306368 |    354x | 607.598 us | 0.48% | 583.636 us | 0.10% |   1.380T |    896x | 581.969 us |       finite |
|           uFP64_Exact | 805306368 |    392x |   1.011 ms | 0.23% | 987.543 us | 0.06% | 815.465G |    529x |   1.003 ms |        0 ULP |
|    uFP64_Exact_Native | 805306368 |    400x |   1.026 ms | 0.89% |   1.002 ms | 0.78% | 803.581G |    525x |   1.010 ms |        0 ULP |
|             SoftFloat | 805306368 |    408x |   2.214 ms | 0.66% |   2.189 ms | 0.60% | 367.851G |    408x |   2.183 ms |        0 ULP |
|          Mesa_float64 | 805306368 |    386x |   2.684 ms | 0.33% |   2.658 ms | 0.14% | 302.950G |    386x |   2.657 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 603979776 |    436x | 531.061 us | 0.69% | 506.857 us | 0.09% |   1.192T |   1029x | 512.387 us |       finite |
|             BFP64_58b | 805306368 |    810x | 102.206 us | 6.43% |  77.922 us | 1.14% |  10.335T |  19272x |  75.432 us |       finite |
|      CCCL_fp64emu_mid | 805306368 |    474x |   1.499 ms | 0.16% |   1.475 ms | 0.04% | 545.842G |    474x |   1.474 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 805306368 |    340x |   2.449 ms | 0.40% |   2.423 ms | 0.03% | 332.424G |    340x |   2.421 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 805306368 |    356x |   1.214 ms | 0.40% |   1.190 ms | 0.05% | 676.813G |    440x |   1.188 ms | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 805306368 |    310x |   1.678 ms | 0.04% |   1.654 ms | 0.04% | 486.781G |    317x |   1.653 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 |  805306368 |    358x |   1.387 ms | 0.46% |   1.363 ms | 0.20% | 590.821G |    385x |   1.360 ms |        0 ULP |
|              DF64_48b |  805306368 |    348x | 187.953 us | 4.92% | 162.031 us | 0.53% |   4.970T |   3153x | 161.934 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid |  805306368 |    346x | 188.492 us | 1.80% | 165.232 us | 1.75% |   4.874T |   3134x | 168.244 us | rel 1.18e-13 |
|              TF72_72b |  805306368 |    594x |   1.062 ms | 1.35% |   1.037 ms | 1.19% | 776.520G |    594x |   1.060 ms | rel 1.33e-15 |
|         TF64_Anchored |  805306368 |    410x | 547.789 us | 1.82% | 523.592 us | 1.61% |   1.538T |   1004x | 534.871 us | rel 1.33e-15 |
|         TF64_DualPipe |  528482304 |    600x | 304.580 us | 2.14% | 280.782 us | 1.35% |   1.882T |   1862x | 287.042 us |       finite |
|             uFP64_61b |  805306368 |    552x | 457.249 us | 2.27% | 431.442 us | 1.52% |   1.867T |   1220x | 428.310 us | rel 2.22e-15 |
|        uFP64_DualPipe |  805306368 |    612x | 383.803 us | 2.17% | 358.888 us | 0.45% |   2.244T |   1451x | 358.003 us |       finite |
|           uFP64_Exact |  805306368 |    342x | 882.326 us | 1.28% | 854.589 us | 0.07% | 942.332G |    613x | 856.253 us |        0 ULP |
|    uFP64_Exact_Native |  805306368 |    342x | 903.137 us | 1.24% | 871.695 us | 0.36% | 923.839G |    601x | 869.449 us |        0 ULP |
|             SoftFloat |  805306368 |    440x |   1.895 ms | 1.25% |   1.860 ms | 0.14% | 432.914G |    440x |   1.859 ms |        0 ULP |
|          Mesa_float64 |  805306368 |    388x |   2.236 ms | 0.34% |   2.211 ms | 0.15% | 364.187G |    388x |   2.209 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  603979776 |    330x | 463.827 us | 1.03% | 439.807 us | 0.13% |   1.373T |   1187x | 441.703 us |       finite |
|             BFP64_58b |  805306368 |    414x | 332.388 us | 1.82% | 307.691 us | 0.91% |   2.617T |   1690x | 311.340 us |       finite |
|        BFP64_DualPipe | 1207959552 |    420x | 409.802 us | 2.48% | 382.209 us | 1.30% |   3.160T |   1374x | 377.219 us |       finite |
|      CCCL_fp64emu_mid |  805306368 |    328x | 822.652 us | 0.78% | 797.853 us | 0.12% |   1.009T |    655x | 808.951 us | rel 3.09e-14 |
|     CCCL_fp64emu_high |  805306368 |    370x |   2.019 ms | 0.78% |   1.994 ms | 0.70% | 403.825G |    370x |   1.987 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid |  805306368 |    432x | 459.617 us | 1.83% | 433.932 us | 0.12% |   1.856T |   1200x | 438.325 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high |  805306368 |    524x | 904.829 us | 0.95% | 879.664 us | 0.74% | 915.471G |    598x | 885.582 us | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA GeForce RTX 4090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 |  805306368 |    386x |   1.391 ms | 0.92% |   1.366 ms | 0.75% | 589.391G |    386x |   1.360 ms |        0 ULP |
|          DF64_Kouya26_48b |  805306368 |    498x | 387.784 us | 2.25% | 363.223 us | 1.50% |   2.217T |   1412x | 369.811 us | rel 6.59e-14 |
|              DF64_Opt_48b |  805306368 |    376x | 364.580 us | 1.54% | 340.536 us | 0.68% |   2.365T |   1520x | 349.906 us | rel 8.89e-14 |
|             DF64_Lazy_48b |  805306368 |    576x | 244.179 us | 4.97% | 215.992 us | 1.10% |   3.728T |   2401x | 218.750 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid |  805306368 |    718x | 342.349 us | 2.28% | 317.818 us | 1.31% |   2.534T |   1631x | 324.585 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low |  805306368 |    518x | 315.724 us | 3.17% | 290.292 us | 1.69% |   2.774T |   1809x | 296.868 us | rel 4.06e-13 |
|          TF72_Kouya26_72b |  805306368 |    498x |   1.576 ms | 0.82% |   1.551 ms | 0.76% | 519.181G |    498x |   1.567 ms | rel 8.68e-16 |
|                 uFP64_61b |  805306368 |    338x |   1.228 ms | 1.70% |   1.204 ms | 1.67% | 669.053G |    438x |   1.197 ms | rel 1.08e-15 |
|            uFP64_DualPipe | 1006632960 |    420x | 945.129 us | 0.67% | 920.516 us | 0.08% |   1.094T |    569x | 918.838 us |       finite |
|               uFP64_Exact |  805306368 |    354x |   1.678 ms | 0.24% |   1.654 ms | 0.06% | 486.989G |    354x |   1.651 ms |        0 ULP |
|        uFP64_Exact_Native |  805306368 |    626x |   1.696 ms | 0.29% |   1.672 ms | 0.05% | 481.631G |    626x |   1.671 ms |        0 ULP |
|                 SoftFloat |  805306368 |    454x |   3.555 ms | 0.32% |   3.530 ms | 0.26% | 228.157G |    454x |   3.526 ms |        0 ULP |
|      uFP64_Exact_DualPipe |  805306368 |    528x | 856.944 us | 0.89% | 831.941 us | 0.53% | 967.984G |    625x | 840.837 us |       finite |
|        BFP64_SplitAcc_58b |  805306368 |    574x | 327.341 us | 2.33% | 302.453 us | 1.32% |   2.663T |   1730x | 298.693 us |       finite |
|            BFP64_DualPipe | 1811939328 |    398x | 637.061 us | 1.30% | 611.336 us | 0.08% |   2.964T |    854x | 609.340 us |       finite |
|            TC_FP64_MMA_S8 |  805306368 |    424x | 173.936 us | 3.77% | 149.270 us | 0.30% |   5.395T |  10278x | 144.913 us |       finite |
|             Ozaki2_CRT_S8 | 3221225472 |    412x | 172.288 us | 3.61% | 147.704 us | 0.29% |  21.809T |   3453x | 146.122 us |       finite |
|           Ozaki2_DualPipe | 1654652928 |    428x | 105.716 us | 2.79% |  81.948 us | 0.38% |  20.191T |  18528x |  80.000 us |       finite |
|     TriPipe_TC_BFP_Native | 2013265920 |    376x | 543.971 us | 1.13% | 519.616 us | 0.11% |   3.875T |   1003x | 519.868 us |       finite |
|      CCCL_fp64emu_mid_mad |  805306368 |    352x |   2.982 ms | 0.38% |   2.956 ms | 0.03% | 272.436G |    352x |   2.954 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma |  805306368 |    640x |   4.639 ms | 0.15% |   4.614 ms | 0.02% | 174.552G |    640x |   4.612 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad |  805306368 |    404x |   1.688 ms | 0.15% |   1.664 ms | 0.04% | 483.829G |    404x |   1.663 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  805306368 |    384x |   3.273 ms | 0.14% |   3.248 ms | 0.05% | 247.941G |    384x |   3.253 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  805306368 |    370x |   3.278 ms | 0.10% |   3.255 ms | 0.06% | 247.434G |    370x |   3.254 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 4090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 201326592 |    578x |   2.568 ms | 0.25% |   2.544 ms | 0.12% |  79.126G |    578x |   2.542 ms |        0 ULP |
|  sqrt |          Native_FP64 | 201326592 |    302x |   2.576 ms | 0.14% |   2.552 ms | 0.02% |  78.879G |    302x |   2.551 ms |        0 ULP |
| rsqrt |          Native_FP64 | 201326592 |    392x |   1.671 ms | 0.42% |   1.647 ms | 0.03% | 122.245G |    392x |   1.646 ms |        0 ULP |
|   div |         DF64_Opt_48b | 201326592 |    486x | 116.228 us | 2.95% |  92.387 us | 0.61% |   2.179T |   5467x |  93.916 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 201326592 |    440x | 117.101 us | 5.25% |  92.268 us | 2.15% |   2.182T |   5526x |  94.483 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 201326592 |    542x | 250.646 us | 3.47% | 225.408 us | 2.69% | 893.164G |   2345x | 219.052 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 201326592 |    322x | 236.375 us | 3.04% | 211.755 us | 0.21% | 950.751G |   2435x | 210.319 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 201326592 |    334x | 470.783 us | 0.25% | 447.870 us | 0.23% | 449.521G |   1162x | 446.326 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 201326592 |    408x | 309.126 us | 2.42% | 284.491 us | 0.15% | 707.674G |   1822x | 284.696 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 201326592 |    370x | 312.662 us | 3.18% | 286.571 us | 0.40% | 702.537G |   1809x | 285.978 us |        0 ULP |
|   div |       uFP64_DualPipe | 113246208 |    346x | 258.478 us | 2.82% | 234.140 us | 0.22% | 483.669G |   2205x | 234.966 us |       finite |
|   div |          uFP64_Exact | 201326592 |    396x | 594.491 us | 1.00% | 570.210 us | 0.52% | 353.075G |    919x | 578.747 us |        0 ULP |
|  sqrt |          uFP64_Exact | 201326592 |    392x | 417.910 us | 0.83% | 394.688 us | 0.76% | 510.091G |   1321x | 401.621 us |        0 ULP |
| rsqrt |          uFP64_Exact | 201326592 |    598x | 328.421 us | 2.00% | 303.912 us | 0.90% | 662.449G |   1713x | 301.686 us |        0 ULP |
|   div |   uFP64_Exact_Native | 201326592 |    340x | 594.509 us | 1.13% | 569.987 us | 0.09% | 353.213G |    916x | 584.610 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 201326592 |    398x | 417.132 us | 0.87% | 393.959 us | 0.78% | 511.034G |   1328x | 402.652 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 201326592 |    374x | 332.083 us | 3.28% | 305.876 us | 1.26% | 658.197G |   4575x | 304.152 us |        0 ULP |
|   div |            SoftFloat | 201326592 |    394x |   1.097 ms | 1.02% |   1.071 ms | 0.60% | 187.917G |    489x |   1.067 ms |        0 ULP |
|  sqrt |            SoftFloat | 201326592 |    420x | 852.131 us | 0.71% | 827.542 us | 0.09% | 243.283G |    631x | 834.648 us |        0 ULP |
|  sqrt |         Mesa_float64 | 201326592 |    420x |   1.613 ms | 0.31% |   1.589 ms | 0.26% | 126.683G |    420x |   1.603 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 119537664 |    380x | 322.544 us | 2.16% | 297.771 us | 0.22% | 401.442G |   1743x | 308.228 us |       finite |
|   div |    CCCL_fp64emu_high | 201326592 |    328x |   1.142 ms | 1.22% |   1.116 ms | 0.99% | 180.478G |    471x |   1.124 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 201326592 |    328x |   1.086 ms | 0.76% |   1.063 ms | 0.70% | 189.450G |    494x |   1.060 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 201326592 |    700x |   2.204 ms | 0.70% |   2.180 ms | 0.65% |  92.366G |    700x |   2.187 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 201326592 |    706x |   1.047 ms | 0.66% |   1.023 ms | 0.41% | 196.783G |    706x |   1.035 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 201326592 |    358x | 956.166 us | 0.68% | 932.225 us | 0.45% | 215.963G |    562x | 929.756 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 201326592 |    590x |   1.892 ms | 0.85% |   1.863 ms | 0.54% | 108.089G |    590x |   1.879 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA GeForce RTX 4090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|-----------------|
|   log | Narrow |        Native_FP64 | 100663296 |    310x |   5.154 ms | 0.64% |   5.129 ms | 0.62% |  19.628G |    310x |   5.121 ms |        0 ULP |               - |
|  log2 | Narrow |        Native_FP64 | 100663296 |    432x |   5.489 ms | 0.09% |   5.464 ms | 0.01% |  18.425G |    432x |   5.462 ms |        0 ULP |               - |
| log10 | Narrow |        Native_FP64 | 100663296 |    412x |   5.488 ms | 0.06% |   5.464 ms | 0.01% |  18.423G |    412x |   5.463 ms |        0 ULP |               - |
| log1p | Narrow |        Native_FP64 | 100663296 |    398x |   8.880 ms | 0.12% |   8.852 ms | 0.01% |  11.372G |    398x |   8.840 ms |        0 ULP |               - |
|   exp | Narrow |        Native_FP64 | 100663296 |    404x |   2.721 ms | 0.22% |   2.696 ms | 0.02% |  37.333G |    404x |   2.695 ms |        0 ULP |               - |
|  exp2 | Narrow |        Native_FP64 | 100663296 |    464x |   2.896 ms | 0.51% |   2.863 ms | 0.02% |  35.162G |    464x |   2.861 ms |        0 ULP |               - |
| expm1 | Narrow |        Native_FP64 | 100663296 |    362x |   3.344 ms | 0.03% |   3.321 ms | 0.01% |  30.311G |    362x |   3.319 ms |        0 ULP |               - |
|   sin | Narrow |        Native_FP64 | 100663296 |    380x |   3.114 ms | 0.36% |   3.088 ms | 0.03% |  32.603G |    380x |   3.086 ms |        0 ULP |               - |
|   cos | Narrow |        Native_FP64 | 100663296 |    506x |   3.106 ms | 0.23% |   3.081 ms | 0.03% |  32.674G |    506x |   3.079 ms |        0 ULP |               - |
|   tan | Narrow |        Native_FP64 | 100663296 |    340x |   4.360 ms | 0.01% |   4.337 ms | 0.01% |  23.210G |    340x |   4.336 ms |        0 ULP |               - |
|  atan | Narrow |        Native_FP64 | 100663296 |    468x |   4.211 ms | 0.20% |   4.185 ms | 0.01% |  24.056G |    468x |   4.183 ms |        0 ULP |               - |
| atan2 | Narrow |        Native_FP64 | 100663296 |    416x |   6.308 ms | 0.51% |   6.282 ms | 0.01% |  16.025G |    416x |   6.280 ms |        0 ULP |               - |
|   pow | Narrow |        Native_FP64 | 100663296 |    386x |  14.189 ms | 0.04% |  14.164 ms | 0.00% |   7.107G |    386x |  14.162 ms |        0 ULP |               - |
|  cbrt | Narrow |        Native_FP64 | 100663296 |    476x |   2.607 ms | 0.38% |   2.580 ms | 0.02% |  39.011G |    476x |   2.579 ms |        0 ULP |               - |
| hypot | Narrow |        Native_FP64 | 100663296 |    368x |   2.515 ms | 0.03% |   2.492 ms | 0.02% |  40.402G |    368x |   2.490 ms |        0 ULP |               - |
|  sinh | Narrow |        Native_FP64 | 100663296 |    338x |   1.686 ms | 0.28% |   1.661 ms | 0.03% |  60.588G |    338x |   1.660 ms |        0 ULP |               - |
|  cosh | Narrow |        Native_FP64 | 100663296 |    462x |   3.671 ms | 0.16% |   3.646 ms | 0.01% |  27.607G |    462x |   3.645 ms |        0 ULP |               - |
|  tanh | Narrow |        Native_FP64 | 100663296 |    326x |   6.292 ms | 0.06% |   6.267 ms | 0.01% |  16.062G |    326x |   6.266 ms |        0 ULP |               - |
|  erfc | Narrow |        Native_FP64 | 100663296 |    436x |  10.384 ms | 0.05% |  10.359 ms | 0.01% |   9.718G |    436x |  10.357 ms |        0 ULP |               - |
|   log |   Wide |        Native_FP64 | 100663296 |    406x |   5.303 ms | 0.07% |   5.279 ms | 0.01% |  19.068G |    406x |   5.278 ms |        0 ULP |               - |
|  log2 |   Wide |        Native_FP64 | 100663296 |    424x |   5.642 ms | 0.04% |   5.618 ms | 0.01% |  17.918G |    424x |   5.616 ms |        0 ULP |               - |
| log10 |   Wide |        Native_FP64 | 100663296 |    438x |   5.642 ms | 0.04% |   5.618 ms | 0.01% |  17.918G |    438x |   5.616 ms |        0 ULP |               - |
| log1p |   Wide |        Native_FP64 | 100663296 |    394x |   9.026 ms | 0.02% |   9.003 ms | 0.01% |  11.181G |    394x |   9.001 ms |        0 ULP |               - |
|   exp |   Wide |        Native_FP64 | 100663296 |    424x |   2.906 ms | 0.55% |   2.871 ms | 0.01% |  35.057G |    424x |   2.870 ms |        0 ULP |               - |
|  exp2 |   Wide |        Native_FP64 | 100663296 |    336x |   3.062 ms | 0.13% |   3.038 ms | 0.02% |  33.138G |    336x |   3.036 ms |        0 ULP |               - |
| expm1 |   Wide |        Native_FP64 | 100663296 |    336x |   3.866 ms | 0.12% |   3.842 ms | 0.01% |  26.201G |    336x |   3.840 ms |        0 ULP |               - |
|   sin |   Wide |        Native_FP64 | 100663296 |    386x |   3.324 ms | 0.14% |   3.300 ms | 0.03% |  30.500G |    386x |   3.299 ms |        0 ULP |               - |
|   cos |   Wide |        Native_FP64 | 100663296 |    544x |   3.326 ms | 0.14% |   3.302 ms | 0.03% |  30.489G |    544x |   3.300 ms |        0 ULP |               - |
|   tan |   Wide |        Native_FP64 | 100663296 |    334x |   5.788 ms | 0.11% |   5.764 ms | 0.02% |  17.464G |    334x |   5.762 ms |        0 ULP |               - |
|  atan |   Wide |        Native_FP64 | 100663296 |    524x |   5.017 ms | 0.14% |   4.992 ms | 0.01% |  20.166G |    524x |   4.990 ms |        0 ULP |               - |
| atan2 |   Wide |        Native_FP64 | 100663296 |    322x |   6.488 ms | 0.09% |   6.463 ms | 0.02% |  15.574G |    322x |   6.462 ms |        0 ULP |               - |
|   pow |   Wide |        Native_FP64 | 100663296 |    370x |  14.371 ms | 0.02% |  14.346 ms | 0.00% |   7.017G |    370x |  14.345 ms |        0 ULP |               - |
|  cbrt |   Wide |        Native_FP64 | 100663296 |    394x |   2.791 ms | 0.32% |   2.765 ms | 0.02% |  36.404G |    394x |   2.763 ms |        0 ULP |               - |
| hypot |   Wide |        Native_FP64 | 100663296 |    308x |   2.693 ms | 0.28% |   2.668 ms | 0.02% |  37.732G |    308x |   2.666 ms |        0 ULP |               - |
|  sinh |   Wide |        Native_FP64 | 100663296 |    306x |   6.748 ms | 0.08% |   6.723 ms | 0.01% |  14.972G |    306x |   6.722 ms |        0 ULP |               - |
|  cosh |   Wide |        Native_FP64 | 100663296 |    490x |   3.850 ms | 0.16% |   3.825 ms | 0.01% |  26.317G |    490x |   3.823 ms |        0 ULP |               - |
|  tanh |   Wide |        Native_FP64 | 100663296 |    440x |   6.481 ms | 0.09% |   6.456 ms | 0.01% |  15.592G |    440x |   6.454 ms |        0 ULP |               - |
|  erfc |   Wide |        Native_FP64 | 100663296 |    410x |  10.565 ms | 0.02% |  10.541 ms | 0.00% |   9.550G |    410x |  10.539 ms |        0 ULP |               - |
|   log | Narrow |        uFP64_Exact | 100663296 |    740x |   2.678 ms | 0.83% |   2.653 ms | 0.82% |  37.940G |    740x |   2.667 ms | rel 1.54e-16 |   0.0008% (794) |
|  log2 | Narrow |        uFP64_Exact | 100663296 |    640x |   3.565 ms | 0.22% |   3.540 ms | 0.09% |  28.433G |    640x |   3.537 ms | rel 4.11e-16 |   0.0008% (770) |
| log10 | Narrow |        uFP64_Exact | 100663296 |    536x |   3.779 ms | 0.10% |   3.756 ms | 0.08% |  26.803G |    536x |   3.752 ms | rel 3.50e-16 |   0.0007% (716) |
| log1p | Narrow |        uFP64_Exact | 100663296 |    514x |   5.908 ms | 0.20% |   5.882 ms | 0.16% |  17.114G |    514x |   5.872 ms | rel 2.87e-16 | 0.0121% (12173) |
|   exp | Narrow |        uFP64_Exact | 100663296 |    360x |   1.848 ms | 0.56% |   1.822 ms | 0.27% |  55.240G |    360x |   1.820 ms | rel 2.70e-16 |   0.0008% (786) |
|  exp2 | Narrow |        uFP64_Exact | 100663296 |    430x |   1.961 ms | 0.39% |   1.937 ms | 0.29% |  51.963G |    430x |   1.941 ms | rel 3.17e-16 |   0.0008% (782) |
| expm1 | Narrow |        uFP64_Exact | 100663296 |    394x |   3.577 ms | 0.37% |   3.552 ms | 0.34% |  28.338G |    394x |   3.548 ms | rel 3.48e-16 | 0.0121% (12183) |
|   sin | Narrow |        uFP64_Exact | 100663296 |    702x |   4.482 ms | 0.49% |   4.457 ms | 0.47% |  22.585G |    702x |   4.450 ms | rel 2.38e-16 | 0.0485% (48844) |
|   cos | Narrow |        uFP64_Exact | 100663296 |    718x |   4.149 ms | 0.51% |   4.124 ms | 0.50% |  24.408G |    718x |   4.113 ms | rel 2.58e-16 | 0.0491% (49422) |
|   tan | Narrow |        uFP64_Exact | 100663296 |    642x |  10.280 ms | 0.40% |  10.255 ms | 0.40% |   9.816G |    642x |  10.243 ms | rel 2.04e-16 | 0.0973% (97933) |
|  atan | Narrow |        uFP64_Exact | 100663296 |    700x |   7.409 ms | 0.41% |   7.384 ms | 0.40% |  13.633G |    700x |   7.388 ms | rel 2.47e-16 | 0.0122% (12301) |
| atan2 | Narrow |        uFP64_Exact | 100663296 |    692x |   9.240 ms | 0.30% |   9.215 ms | 0.30% |  10.924G |    692x |   9.205 ms | rel 3.14e-16 | 0.0121% (12204) |
|   pow | Narrow |        uFP64_Exact | 100663296 |    544x |   9.945 ms | 0.18% |   9.921 ms | 0.18% |  10.147G |    544x |   9.905 ms | rel 2.99e-16 |  0.0062% (6198) |
|  cbrt | Narrow |        uFP64_Exact | 100663296 |    588x |   3.091 ms | 0.36% |   3.066 ms | 0.30% |  32.828G |    588x |   3.083 ms |        0 ULP |   0.0008% (785) |
| hypot | Narrow |        uFP64_Exact | 100663296 |    564x |   3.451 ms | 0.22% |   3.427 ms | 0.15% |  29.376G |    564x |   3.425 ms | rel 2.59e-16 |   0.0008% (823) |
|  sinh | Narrow |        uFP64_Exact | 100663296 |    506x |   6.885 ms | 0.36% |   6.860 ms | 0.35% |  14.674G |    506x |   6.844 ms | rel 4.19e-16 | 0.0487% (49001) |
|  cosh | Narrow |        uFP64_Exact | 100663296 |    584x |   4.917 ms | 0.42% |   4.889 ms | 0.31% |  20.588G |    584x |   4.894 ms | rel 3.91e-16 |  0.0015% (1505) |
|  tanh | Narrow |        uFP64_Exact | 100663296 |    836x |   6.746 ms | 0.39% |   6.720 ms | 0.38% |  14.979G |    836x |   6.709 ms | rel 2.49e-16 | 0.0243% (24478) |
|  erfc | Narrow |        uFP64_Exact | 100663296 |    526x |  10.442 ms | 0.14% |  10.417 ms | 0.14% |   9.663G |    526x |  10.403 ms | rel 2.34e-16 |  0.0030% (3019) |
|   log |   Wide |        uFP64_Exact | 100663296 |    530x |   4.464 ms | 0.15% |   4.439 ms | 0.07% |  22.676G |    530x |   4.436 ms |        0 ULP |   0.0008% (804) |
|  log2 |   Wide |        uFP64_Exact | 100663296 |    610x |   4.566 ms | 0.17% |   4.541 ms | 0.08% |  22.168G |    610x |   4.537 ms | rel 2.50e-14 |   0.0006% (648) |
| log10 |   Wide |        uFP64_Exact | 100663296 |    498x |   4.770 ms | 0.13% |   4.746 ms | 0.09% |  21.208G |    498x |   4.741 ms | rel 2.68e-14 |  0.0010% (1020) |
| log1p |   Wide |        uFP64_Exact | 100663296 |    598x |   8.863 ms | 0.16% |   8.839 ms | 0.15% |  11.389G |    598x |   8.828 ms |        0 ULP | 0.0119% (12000) |
|   exp |   Wide |        uFP64_Exact | 100663296 |    422x |   1.885 ms | 0.42% |   1.860 ms | 0.28% |  54.112G |    422x |   1.860 ms | rel 1.98e-16 |   0.0007% (720) |
|  exp2 |   Wide |        uFP64_Exact | 100663296 |    500x |   2.031 ms | 0.53% |   2.007 ms | 0.45% |  50.152G |    500x |   2.004 ms | rel 2.03e-16 |   0.0007% (720) |
| expm1 |   Wide |        uFP64_Exact | 100663296 |    742x |   5.008 ms | 0.32% |   4.984 ms | 0.30% |  20.198G |    742x |   4.971 ms | rel 1.98e-16 |  0.0060% (6084) |
|   sin |   Wide |        uFP64_Exact | 100663296 |    580x |   7.347 ms | 0.37% |   7.322 ms | 0.36% |  13.748G |    580x |   7.313 ms | rel 1.32e-15 | 0.0484% (48696) |
|   cos |   Wide |        uFP64_Exact | 100663296 |    598x |   7.253 ms | 0.33% |   7.229 ms | 0.32% |  13.925G |    598x |   7.220 ms | rel 2.84e-16 | 0.0498% (50100) |
|   tan |   Wide |        uFP64_Exact | 100663296 |    864x |  16.584 ms | 0.23% |  16.558 ms | 0.23% |   6.079G |    864x |  16.546 ms | rel 2.93e-16 | 0.0984% (99072) |
|  atan |   Wide |        uFP64_Exact | 100663296 |    784x |   9.052 ms | 0.30% |   9.027 ms | 0.29% |  11.151G |    784x |   9.021 ms | rel 8.48e-16 | 0.0123% (12336) |
| atan2 |   Wide |        uFP64_Exact | 100663296 |    716x |  14.889 ms | 0.15% |  14.863 ms | 0.14% |   6.773G |    716x |  14.853 ms | rel 6.53e-16 | 0.0120% (12036) |
|   pow |   Wide |        uFP64_Exact | 100663296 |    722x |  11.370 ms | 0.18% |  11.344 ms | 0.17% |   8.874G |    722x |  11.329 ms | rel 3.90e-16 |  0.0063% (6348) |
|  cbrt |   Wide |        uFP64_Exact | 100663296 |    640x |   3.136 ms | 0.27% |   3.112 ms | 0.21% |  32.352G |    640x |   3.113 ms |        0 ULP |   0.0008% (792) |
| hypot |   Wide |        uFP64_Exact | 100663296 |    588x |   3.506 ms | 0.20% |   3.481 ms | 0.09% |  28.920G |    588x |   3.497 ms | rel 2.24e-16 |   0.0007% (732) |
|  sinh |   Wide |        uFP64_Exact | 100663296 |    446x |  10.838 ms | 0.16% |  10.812 ms | 0.14% |   9.310G |    446x |  10.795 ms | rel 4.23e-16 | 0.0244% (24540) |
|  cosh |   Wide |        uFP64_Exact | 100663296 |    532x |   6.347 ms | 0.16% |   6.322 ms | 0.15% |  15.923G |    532x |   6.318 ms | rel 2.10e-16 |  0.0012% (1236) |
|  tanh |   Wide |        uFP64_Exact | 100663296 |    666x |   6.926 ms | 0.32% |   6.899 ms | 0.30% |  14.591G |    666x |   6.890 ms | rel 6.44e-16 | 0.0239% (24024) |
|  erfc |   Wide |        uFP64_Exact | 100663296 |    354x |  42.422 ms | 0.27% |  42.394 ms | 0.27% |   2.374G |    354x |  42.380 ms | rel 3.59e-16 |  0.0032% (3204) |
|   log | Narrow | uFP64_Exact_Native | 100663296 |    714x |   2.708 ms | 0.82% |   2.683 ms | 0.80% |  37.524G |    714x |   2.701 ms | rel 1.54e-16 |   0.0008% (794) |
|  log2 | Narrow | uFP64_Exact_Native | 100663296 |    342x |   3.639 ms | 0.21% |   3.615 ms | 0.19% |  27.842G |    342x |   3.610 ms | rel 4.11e-16 |   0.0008% (770) |
| log10 | Narrow | uFP64_Exact_Native | 100663296 |    542x |   3.764 ms | 0.13% |   3.741 ms | 0.08% |  26.911G |    542x |   3.736 ms | rel 3.50e-16 |   0.0007% (716) |
| log1p | Narrow | uFP64_Exact_Native | 100663296 |    550x |   4.111 ms | 0.42% |   4.087 ms | 0.40% |  24.630G |    550x |   4.078 ms | rel 2.87e-16 | 0.0121% (12173) |
|   exp | Narrow | uFP64_Exact_Native | 100663296 |    570x |   1.853 ms | 0.46% |   1.828 ms | 0.29% |  55.055G |    570x |   1.826 ms | rel 2.70e-16 |   0.0008% (786) |
|  exp2 | Narrow | uFP64_Exact_Native | 100663296 |    540x |   1.966 ms | 0.42% |   1.942 ms | 0.30% |  51.842G |    540x |   1.945 ms | rel 3.17e-16 |   0.0008% (782) |
| expm1 | Narrow | uFP64_Exact_Native | 100663296 |    600x |   3.561 ms | 0.34% |   3.537 ms | 0.31% |  28.458G |    600x |   3.533 ms | rel 3.48e-16 | 0.0121% (12183) |
|   sin | Narrow | uFP64_Exact_Native | 100663296 |    572x |   4.489 ms | 0.48% |   4.465 ms | 0.47% |  22.547G |    572x |   4.456 ms | rel 2.38e-16 | 0.0485% (48844) |
|   cos | Narrow | uFP64_Exact_Native | 100663296 |    678x |   3.939 ms | 0.53% |   3.911 ms | 0.52% |  25.740G |    678x |   3.901 ms | rel 2.58e-16 | 0.0491% (49422) |
|   tan | Narrow | uFP64_Exact_Native | 100663296 |    960x |  10.289 ms | 0.42% |  10.264 ms | 0.42% |   9.807G |    960x |  10.252 ms | rel 2.04e-16 | 0.0973% (97933) |
|  atan | Narrow | uFP64_Exact_Native | 100663296 |    644x |   7.443 ms | 0.39% |   7.418 ms | 0.39% |  13.570G |    644x |   7.411 ms | rel 2.47e-16 | 0.0122% (12301) |
| atan2 | Narrow | uFP64_Exact_Native | 100663296 |    584x |   9.210 ms | 0.29% |   9.185 ms | 0.29% |  10.959G |    584x |   9.175 ms | rel 3.14e-16 | 0.0121% (12204) |
|   pow | Narrow | uFP64_Exact_Native | 100663296 |    474x |   9.948 ms | 0.19% |   9.922 ms | 0.20% |  10.145G |    474x |   9.903 ms | rel 2.99e-16 |  0.0062% (6198) |
|  cbrt | Narrow | uFP64_Exact_Native | 100663296 |    420x |   3.099 ms | 0.38% |   3.074 ms | 0.33% |  32.743G |    420x |   3.088 ms |        0 ULP |   0.0008% (785) |
| hypot | Narrow | uFP64_Exact_Native | 100663296 |    668x |   3.446 ms | 0.20% |   3.422 ms | 0.17% |  29.416G |    668x |   3.427 ms | rel 2.59e-16 |   0.0008% (823) |
|  sinh | Narrow | uFP64_Exact_Native | 100663296 |    722x |   6.858 ms | 0.35% |   6.833 ms | 0.33% |  14.732G |    722x |   6.816 ms | rel 4.19e-16 | 0.0487% (49001) |
|  cosh | Narrow | uFP64_Exact_Native | 100663296 |    402x |   4.889 ms | 0.29% |   4.864 ms | 0.26% |  20.695G |    402x |   4.863 ms | rel 3.91e-16 |  0.0015% (1505) |
|  tanh | Narrow | uFP64_Exact_Native | 100663296 |    636x |   6.764 ms | 0.47% |   6.739 ms | 0.46% |  14.937G |    636x |   6.718 ms | rel 2.49e-16 | 0.0243% (24478) |
|  erfc | Narrow | uFP64_Exact_Native | 100663296 |    668x |   7.518 ms | 0.29% |   7.493 ms | 0.28% |  13.435G |    668x |   7.490 ms | rel 2.34e-16 |  0.0030% (3019) |
|   log |   Wide | uFP64_Exact_Native | 100663296 |    362x |   4.487 ms | 0.23% |   4.462 ms | 0.15% |  22.559G |    362x |   4.457 ms |        0 ULP |   0.0008% (804) |
|  log2 |   Wide | uFP64_Exact_Native | 100663296 |    538x |   4.507 ms | 0.14% |   4.482 ms | 0.08% |  22.457G |    538x |   4.479 ms | rel 2.50e-14 |   0.0006% (648) |
| log10 |   Wide | uFP64_Exact_Native | 100663296 |    742x |   4.751 ms | 0.15% |   4.727 ms | 0.08% |  21.297G |    742x |   4.721 ms | rel 2.68e-14 |  0.0010% (1020) |
| log1p |   Wide | uFP64_Exact_Native | 100663296 |    462x |   8.905 ms | 0.17% |   8.879 ms | 0.15% |  11.337G |    462x |   8.868 ms |        0 ULP | 0.0119% (12000) |
|   exp |   Wide | uFP64_Exact_Native | 100663296 |    502x |   1.890 ms | 0.40% |   1.866 ms | 0.33% |  53.959G |    502x |   1.863 ms | rel 1.98e-16 |   0.0007% (720) |
|  exp2 |   Wide | uFP64_Exact_Native | 100663296 |    568x |   2.035 ms | 0.49% |   2.011 ms | 0.44% |  50.051G |    568x |   2.008 ms | rel 2.03e-16 |   0.0007% (720) |
| expm1 |   Wide | uFP64_Exact_Native | 100663296 |    590x |   5.009 ms | 0.31% |   4.985 ms | 0.29% |  20.195G |    590x |   4.980 ms | rel 1.98e-16 |  0.0060% (6084) |
|   sin |   Wide | uFP64_Exact_Native | 100663296 |    860x |   7.385 ms | 0.35% |   7.361 ms | 0.34% |  13.676G |    860x |   7.355 ms | rel 1.32e-15 | 0.0484% (48696) |
|   cos |   Wide | uFP64_Exact_Native | 100663296 |    738x |   7.259 ms | 0.33% |   7.234 ms | 0.31% |  13.915G |    738x |   7.228 ms | rel 2.84e-16 | 0.0498% (50100) |
|   tan |   Wide | uFP64_Exact_Native | 100663296 |    860x |  16.632 ms | 0.24% |  16.607 ms | 0.24% |   6.062G |    860x |  16.595 ms | rel 2.93e-16 | 0.0984% (99072) |
|  atan |   Wide | uFP64_Exact_Native | 100663296 |    570x |   9.043 ms | 0.30% |   9.018 ms | 0.30% |  11.163G |    570x |   9.012 ms | rel 8.48e-16 | 0.0123% (12336) |
| atan2 |   Wide | uFP64_Exact_Native | 100663296 |    810x |  10.868 ms | 0.31% |  10.842 ms | 0.30% |   9.285G |    810x |  10.834 ms | rel 6.53e-16 | 0.0120% (12036) |
|   pow |   Wide | uFP64_Exact_Native | 100663296 |    718x |  11.334 ms | 0.17% |  11.309 ms | 0.16% |   8.901G |    718x |  11.293 ms | rel 3.90e-16 |  0.0063% (6348) |
|  cbrt |   Wide | uFP64_Exact_Native | 100663296 |    460x |   3.133 ms | 0.26% |   3.109 ms | 0.20% |  32.378G |    460x |   3.117 ms |        0 ULP |   0.0008% (792) |
| hypot |   Wide | uFP64_Exact_Native | 100663296 |    394x |   3.522 ms | 0.10% |   3.499 ms | 0.09% |  28.770G |    394x |   3.497 ms | rel 2.24e-16 |   0.0007% (732) |
|  sinh |   Wide | uFP64_Exact_Native | 100663296 |    532x |  10.822 ms | 0.16% |  10.797 ms | 0.15% |   9.324G |    532x |  10.782 ms | rel 4.23e-16 | 0.0244% (24540) |
|  cosh |   Wide | uFP64_Exact_Native | 100663296 |    486x |   6.342 ms | 0.16% |   6.316 ms | 0.14% |  15.937G |    486x |   6.312 ms | rel 2.10e-16 |  0.0012% (1236) |
|  tanh |   Wide | uFP64_Exact_Native | 100663296 |    562x |   6.909 ms | 0.33% |   6.883 ms | 0.30% |  14.625G |    562x |   6.874 ms | rel 6.44e-16 | 0.0239% (24024) |
|  erfc |   Wide | uFP64_Exact_Native | 100663296 |    354x |  42.330 ms | 0.28% |  42.303 ms | 0.28% |   2.380G |    354x |  42.288 ms | rel 3.59e-16 |  0.0032% (3204) |
|   log | Narrow |         uFP64_Fast | 100663296 |    492x |   1.424 ms | 0.40% |   1.400 ms | 0.17% |  71.918G |    492x |   1.420 ms | rel 5.82e-16 |               - |
|  log2 | Narrow |         uFP64_Fast | 100663296 |    348x |   1.434 ms | 0.26% |   1.410 ms | 0.05% |  71.371G |    371x |   1.408 ms | rel 4.39e-16 |               - |
| log10 | Narrow |         uFP64_Fast | 100663296 |    408x |   1.498 ms | 0.48% |   1.473 ms | 0.09% |  68.349G |    408x |   1.471 ms | rel 5.03e-16 |               - |
| log1p | Narrow |         uFP64_Fast | 100663296 |    494x |   1.490 ms | 0.36% |   1.466 ms | 0.25% |  68.659G |    494x |   1.474 ms | rel 4.24e-16 |               - |
|   exp | Narrow |         uFP64_Fast | 100663296 |    314x |   1.348 ms | 0.45% |   1.324 ms | 0.17% |  76.022G |    396x |   1.322 ms | rel 4.06e-16 |               - |
|  exp2 | Narrow |         uFP64_Fast | 100663296 |    402x |   1.363 ms | 0.31% |   1.339 ms | 0.05% |  75.157G |    402x |   1.337 ms | rel 4.76e-16 |               - |
| expm1 | Narrow |         uFP64_Fast | 100663296 |    358x |   1.386 ms | 0.40% |   1.362 ms | 0.05% |  73.911G |    385x |   1.362 ms | rel 3.54e-16 |               - |
|   sin | Narrow |         uFP64_Fast | 100663296 |    398x |   1.161 ms | 0.72% |   1.135 ms | 0.08% |  88.662G |    461x |   1.134 ms | rel 4.55e-16 |               - |
|   cos | Narrow |         uFP64_Fast | 100663296 |    314x |   1.154 ms | 0.42% |   1.130 ms | 0.19% |  89.113G |    464x |   1.127 ms | rel 3.85e-16 |               - |
|   tan | Narrow |         uFP64_Fast | 100663296 |    496x |   1.829 ms | 0.32% |   1.805 ms | 0.25% |  55.781G |    496x |   1.815 ms | rel 6.03e-16 |               - |
|  atan | Narrow |         uFP64_Fast | 100663296 |    550x |   2.741 ms | 0.38% |   2.716 ms | 0.32% |  37.059G |    550x |   2.711 ms | rel 4.92e-16 |               - |
| atan2 | Narrow |         uFP64_Fast | 100663296 |    362x |   2.324 ms | 0.37% |   2.299 ms | 0.05% |  43.790G |    362x |   2.312 ms | rel 4.69e-16 |               - |
|   pow | Narrow |         uFP64_Fast | 100663296 |    382x |   4.048 ms | 0.13% |   4.023 ms | 0.03% |  25.019G |    382x |   4.022 ms | rel 3.01e-16 |               - |
|  cbrt | Narrow |         uFP64_Fast | 100663296 |    450x |   1.016 ms | 0.23% | 992.524 us | 0.07% | 101.422G |    527x | 992.680 us | rel 4.31e-16 |               - |
| hypot | Narrow |         uFP64_Fast | 100663296 |    498x | 906.181 us | 1.52% | 867.053 us | 0.32% | 116.098G |    605x | 865.468 us | rel 5.15e-16 |               - |
|  sinh | Narrow |         uFP64_Fast | 100663296 |    360x | 904.280 us | 1.54% | 869.419 us | 0.46% | 115.782G |    603x | 867.848 us | rel 4.40e-16 |               - |
|  cosh | Narrow |         uFP64_Fast | 100663296 |   1038x | 884.373 us | 1.45% | 855.594 us | 0.11% | 117.653G |   1038x | 854.381 us | rel 3.94e-16 |               - |
|  tanh | Narrow |         uFP64_Fast | 100663296 |    490x |   1.542 ms | 0.28% |   1.518 ms | 0.12% |  66.327G |    490x |   1.522 ms | rel 3.70e-16 |               - |
|  erfc | Narrow |         uFP64_Fast | 100663296 |    444x |   1.685 ms | 0.57% |   1.659 ms | 0.20% |  60.691G |    444x |   1.657 ms | rel 3.55e-16 |               - |
|   log |   Wide |         uFP64_Fast | 100663296 |    544x |   1.633 ms | 0.60% |   1.609 ms | 0.51% |  62.576G |    544x |   1.605 ms | rel 2.13e-14 |               - |
|  log2 |   Wide |         uFP64_Fast | 100663296 |    528x |   1.628 ms | 0.94% |   1.604 ms | 0.91% |  62.777G |    528x |   1.595 ms | rel 2.36e-14 |               - |
| log10 |   Wide |         uFP64_Fast | 100663296 |    602x |   1.680 ms | 0.71% |   1.656 ms | 0.59% |  60.794G |    602x |   1.653 ms | rel 2.22e-14 |               - |
| log1p |   Wide |         uFP64_Fast | 100663296 |    608x |   2.702 ms | 4.35% |   2.674 ms | 0.18% |  37.642G |    608x |   2.670 ms | rel 4.58e-15 |               - |
|   exp |   Wide |         uFP64_Fast | 100663296 |    446x |   1.469 ms | 0.54% |   1.444 ms | 0.25% |  69.715G |    446x |   1.442 ms | rel 1.69e-13 |               - |
|  exp2 |   Wide |         uFP64_Fast | 100663296 |    394x |   1.479 ms | 0.42% |   1.454 ms | 0.05% |  69.211G |    394x |   1.450 ms | rel 1.16e-13 |               - |
| expm1 |   Wide |         uFP64_Fast | 100663296 |    490x |   2.588 ms | 0.57% |   2.564 ms | 0.52% |  39.263G |    490x |   2.552 ms | rel 1.69e-13 |               - |
|   sin |   Wide |         uFP64_Fast | 100663296 |    322x |   3.354 ms | 0.04% |   3.331 ms | 0.04% |  30.224G |    322x |   3.328 ms | rel 1.15e-08 |               - |
|   cos |   Wide |         uFP64_Fast | 100663296 |    380x |   3.312 ms | 0.15% |   3.288 ms | 0.03% |  30.613G |    380x |   3.285 ms | rel 2.22e-09 |               - |
|   tan |   Wide |         uFP64_Fast | 100663296 |    364x |   3.753 ms | 0.23% |   3.728 ms | 0.11% |  27.000G |    364x |   3.727 ms | rel 6.86e-07 |               - |
|  atan |   Wide |         uFP64_Fast | 100663296 |    406x |   2.928 ms | 0.29% |   2.905 ms | 0.27% |  34.653G |    406x |   2.903 ms | rel 1.08e-15 |               - |
| atan2 |   Wide |         uFP64_Fast | 100663296 |    388x |   3.352 ms | 0.28% |   3.327 ms | 0.04% |  30.260G |    388x |   3.324 ms | rel 1.44e-15 |               - |
|   pow |   Wide |         uFP64_Fast | 100663296 |    418x |   4.499 ms | 0.32% |   4.475 ms | 0.30% |  22.497G |    418x |   4.473 ms | rel 5.84e-16 |               - |
|  cbrt |   Wide |         uFP64_Fast | 100663296 |    318x |   1.082 ms | 0.44% |   1.058 ms | 0.05% |  95.182G |    494x |   1.067 ms | rel 2.90e-15 |               - |
| hypot |   Wide |         uFP64_Fast | 100663296 |    520x | 871.770 us | 1.01% | 847.264 us | 0.68% | 118.810G |    620x | 853.808 us | rel 4.49e-16 |               - |
|  sinh |   Wide |         uFP64_Fast | 100663296 |    422x |   2.551 ms | 0.94% |   2.527 ms | 0.90% |  39.835G |    422x |   2.514 ms | rel 1.73e-12 |               - |
|  cosh |   Wide |         uFP64_Fast | 100663296 |    468x |   2.456 ms | 0.78% |   2.432 ms | 0.78% |  41.392G |    468x |   2.413 ms | rel 1.08e-13 |               - |
|  tanh |   Wide |         uFP64_Fast | 100663296 |    564x |   1.705 ms | 0.33% |   1.681 ms | 0.21% |  59.875G |    564x |   1.680 ms | rel 1.29e-15 |               - |
|  erfc |   Wide |         uFP64_Fast | 100663296 |    364x |   9.068 ms | 0.08% |   9.043 ms | 0.04% |  11.131G |    364x |   9.041 ms | rel 3.59e-16 |               - |
