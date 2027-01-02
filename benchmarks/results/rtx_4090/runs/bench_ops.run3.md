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
Run:  [1/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.174236ms GPU, 2.198300ms CPU, 1.10s total GPU, 1.15s total wall, 504x 
Pass: Batch: 2.174905ms GPU, 1.10s total GPU, 1.10s total wall, 504x
Run:  [2/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.506553ms GPU, 0.531131ms CPU, 0.22s total GPU, 0.27s total wall, 444x 
Pass: Batch: 0.509517ms GPU, 0.52s total GPU, 0.52s total wall, 1027x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.192683ms GPU, 1.217051ms CPU, 0.47s total GPU, 0.51s total wall, 394x 
Pass: Batch: 1.188354ms GPU, 0.52s total GPU, 0.52s total wall, 440x
Run:  [4/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.478732ms GPU, 1.503534ms CPU, 1.02s total GPU, 1.10s total wall, 690x 
Pass: Batch: 1.476840ms GPU, 1.02s total GPU, 1.02s total wall, 690x
Run:  [5/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.077712ms GPU, 0.103394ms CPU, 0.02s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.075418ms GPU, 1.45s total GPU, 1.45s total wall, 19272x
Run:  [6/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.984528ms GPU, 1.008987ms CPU, 0.45s total GPU, 0.50s total wall, 456x 
Pass: Batch: 0.996819ms GPU, 0.53s total GPU, 0.53s total wall, 531x
Run:  [7/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.231092ms GPU, 0.255488ms CPU, 0.10s total GPU, 0.15s total wall, 442x 
Pass: Batch: 0.229322ms GPU, 0.52s total GPU, 0.52s total wall, 2274x
Run:  [8/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.364637ms GPU, 1.390490ms CPU, 0.49s total GPU, 0.53s total wall, 358x 
Pass: Batch: 1.357787ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [9/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.883873ms GPU, 0.914004ms CPU, 0.58s total GPU, 0.66s total wall, 658x 
Pass: Batch: 0.918685ms GPU, 0.60s total GPU, 0.60s total wall, 658x
Run:  [10/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.410423ms GPU, 0.435504ms CPU, 0.30s total GPU, 0.37s total wall, 720x 
Pass: Batch: 0.417435ms GPU, 0.54s total GPU, 0.54s total wall, 1285x
Run:  [11/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.784117ms GPU, 0.808609ms CPU, 0.33s total GPU, 0.37s total wall, 418x 
Pass: Batch: 0.775817ms GPU, 0.52s total GPU, 0.52s total wall, 671x
Run:  [12/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.583475ms GPU, 0.607897ms CPU, 0.21s total GPU, 0.24s total wall, 352x 
Pass: Batch: 0.581874ms GPU, 0.52s total GPU, 0.52s total wall, 893x
Run:  [13/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.657681ms GPU, 1.683750ms CPU, 0.60s total GPU, 0.64s total wall, 364x 
Pass: Batch: 1.656396ms GPU, 0.60s total GPU, 0.60s total wall, 364x
Run:  [14/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.997400ms GPU, 1.021153ms CPU, 0.39s total GPU, 0.43s total wall, 392x 
Pass: Batch: 1.010454ms GPU, 0.53s total GPU, 0.53s total wall, 525x
Run:  [15/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.431377ms GPU, 2.456926ms CPU, 0.82s total GPU, 0.85s total wall, 336x 
Pass: Batch: 2.426380ms GPU, 0.82s total GPU, 0.82s total wall, 336x
Run:  [16/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.656041ms GPU, 2.680236ms CPU, 1.39s total GPU, 1.45s total wall, 524x 
Pass: Batch: 2.651554ms GPU, 1.39s total GPU, 1.39s total wall, 524x
Run:  [17/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.434579ms GPU, 0.460462ms CPU, 0.13s total GPU, 0.16s total wall, 302x 
Pass: Batch: 0.438899ms GPU, 0.53s total GPU, 0.53s total wall, 1198x
Run:  [18/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.525774ms GPU, 0.549943ms CPU, 0.39s total GPU, 0.47s total wall, 736x 
Pass: Batch: 0.530561ms GPU, 0.53s total GPU, 0.53s total wall, 990x
Run:  [19/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.853971ms GPU, 0.883501ms CPU, 0.51s total GPU, 0.58s total wall, 594x 
Pass: Batch: 0.858963ms GPU, 0.53s total GPU, 0.53s total wall, 615x
Run:  [20/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.856166ms GPU, 1.882852ms CPU, 1.64s total GPU, 1.74s total wall, 884x 
Pass: Batch: 1.867383ms GPU, 1.65s total GPU, 1.65s total wall, 884x
Run:  [21/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.365041ms GPU, 1.390024ms CPU, 0.50s total GPU, 0.54s total wall, 368x 
Pass: Batch: 1.358276ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [22/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.276538ms GPU, 0.300732ms CPU, 0.15s total GPU, 0.20s total wall, 526x 
Pass: Batch: 0.281739ms GPU, 0.53s total GPU, 0.53s total wall, 1874x
Run:  [23/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.042570ms GPU, 1.066684ms CPU, 0.43s total GPU, 0.48s total wall, 416x 
Pass: Batch: 1.051327ms GPU, 0.52s total GPU, 0.52s total wall, 498x
Run:  [24/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.165829ms GPU, 0.189876ms CPU, 0.07s total GPU, 0.12s total wall, 452x 
Pass: Batch: 0.167495ms GPU, 0.53s total GPU, 0.53s total wall, 3168x
Run:  [25/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.307891ms GPU, 0.333196ms CPU, 0.18s total GPU, 0.24s total wall, 570x 
Pass: Batch: 0.309562ms GPU, 0.53s total GPU, 0.53s total wall, 1707x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.360794ms GPU, 0.384928ms CPU, 0.18s total GPU, 0.23s total wall, 490x 
Pass: Batch: 0.359239ms GPU, 0.52s total GPU, 0.52s total wall, 1451x
Run:  [27/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.991625ms GPU, 2.016436ms CPU, 0.77s total GPU, 0.82s total wall, 388x 
Pass: Batch: 1.987291ms GPU, 0.77s total GPU, 0.77s total wall, 388x
Run:  [28/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.875695ms GPU, 0.903750ms CPU, 0.30s total GPU, 0.34s total wall, 342x 
Pass: Batch: 0.885132ms GPU, 0.53s total GPU, 0.53s total wall, 600x
Run:  [29/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.197828ms GPU, 2.222193ms CPU, 0.82s total GPU, 0.86s total wall, 372x 
Pass: Batch: 2.200135ms GPU, 0.82s total GPU, 0.82s total wall, 372x
Run:  [30/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.864754ms GPU, 0.904723ms CPU, 0.45s total GPU, 0.52s total wall, 522x 
Pass: Batch: 0.873417ms GPU, 0.53s total GPU, 0.53s total wall, 606x
Run:  [31/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.163992ms GPU, 0.187500ms CPU, 0.11s total GPU, 0.18s total wall, 676x 
Pass: Batch: 0.163426ms GPU, 0.52s total GPU, 0.52s total wall, 3153x
Run:  [32/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.430062ms GPU, 0.455822ms CPU, 0.25s total GPU, 0.32s total wall, 592x 
Pass: Batch: 0.430235ms GPU, 0.52s total GPU, 0.52s total wall, 1215x
Run:  [33/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.380081ms GPU, 0.409846ms CPU, 0.23s total GPU, 0.31s total wall, 618x 
Pass: Batch: 0.376376ms GPU, 0.52s total GPU, 0.52s total wall, 1370x
Run:  [34/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.798305ms GPU, 0.823214ms CPU, 0.42s total GPU, 0.48s total wall, 526x 
Pass: Batch: 0.809200ms GPU, 0.53s total GPU, 0.53s total wall, 653x
Run:  [35/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.437206ms GPU, 0.461728ms CPU, 0.26s total GPU, 0.32s total wall, 588x 
Pass: Batch: 0.436905ms GPU, 0.52s total GPU, 0.52s total wall, 1195x
Run:  [36/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.316433ms GPU, 0.342427ms CPU, 0.12s total GPU, 0.16s total wall, 380x 
Pass: Batch: 0.324924ms GPU, 0.53s total GPU, 0.53s total wall, 1636x
Run:  [37/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.926334ms GPU, 0.951112ms CPU, 0.28s total GPU, 0.32s total wall, 306x 
Pass: Batch: 0.922014ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [38/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.289061ms GPU, 0.312416ms CPU, 0.09s total GPU, 0.13s total wall, 314x 
Pass: Batch: 0.294585ms GPU, 0.53s total GPU, 0.53s total wall, 1790x
Run:  [39/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.216363ms GPU, 0.245173ms CPU, 0.12s total GPU, 0.18s total wall, 552x 
Pass: Batch: 0.218640ms GPU, 0.52s total GPU, 0.52s total wall, 2401x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.260858ms GPU, 3.285129ms CPU, 1.10s total GPU, 1.13s total wall, 336x 
Pass: Batch: 3.253449ms GPU, 1.09s total GPU, 1.09s total wall, 336x
Run:  [41/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.641416ms GPU, 1.666262ms CPU, 0.66s total GPU, 0.71s total wall, 404x 
Pass: Batch: 1.662472ms GPU, 0.67s total GPU, 0.67s total wall, 404x
Run:  [42/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.609549ms GPU, 0.633349ms CPU, 0.29s total GPU, 0.34s total wall, 472x 
Pass: Batch: 0.611205ms GPU, 0.52s total GPU, 0.52s total wall, 858x
Run:  [43/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.523828ms GPU, 0.547694ms CPU, 0.26s total GPU, 0.31s total wall, 494x 
Pass: Batch: 0.520759ms GPU, 0.52s total GPU, 0.52s total wall, 996x
Run:  [44/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.664699ms GPU, 1.690232ms CPU, 0.71s total GPU, 0.76s total wall, 428x 
Pass: Batch: 1.664843ms GPU, 0.71s total GPU, 0.71s total wall, 428x
Run:  [45/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.300801ms GPU, 0.325220ms CPU, 0.21s total GPU, 0.29s total wall, 710x 
Pass: Batch: 0.298351ms GPU, 0.51s total GPU, 0.51s total wall, 1723x
Run:  [46/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.082363ms GPU, 0.105766ms CPU, 0.03s total GPU, 0.08s total wall, 412x 
Pass: Batch: 0.080232ms GPU, 1.47s total GPU, 1.47s total wall, 18354x
Run:  [47/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.512189ms GPU, 1.536773ms CPU, 0.51s total GPU, 0.54s total wall, 334x 
Pass: Batch: 1.576230ms GPU, 0.54s total GPU, 0.54s total wall, 345x
Run:  [48/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.266010ms GPU, 3.289997ms CPU, 1.03s total GPU, 1.06s total wall, 314x 
Pass: Batch: 3.258436ms GPU, 1.02s total GPU, 1.02s total wall, 314x
Run:  [49/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.530117ms GPU, 3.554568ms CPU, 1.23s total GPU, 1.27s total wall, 348x 
Pass: Batch: 3.525912ms GPU, 1.23s total GPU, 1.23s total wall, 348x
Run:  [50/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.365405ms GPU, 0.390327ms CPU, 0.19s total GPU, 0.24s total wall, 508x 
Pass: Batch: 0.376086ms GPU, 0.53s total GPU, 0.53s total wall, 1412x
Run:  [51/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.677798ms GPU, 1.701927ms CPU, 0.59s total GPU, 0.63s total wall, 352x 
Pass: Batch: 1.666409ms GPU, 0.59s total GPU, 0.59s total wall, 352x
Run:  [52/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.195223ms GPU, 1.219541ms CPU, 0.55s total GPU, 0.60s total wall, 460x 
Pass: Batch: 1.193808ms GPU, 0.55s total GPU, 0.55s total wall, 460x
Run:  [53/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.831339ms GPU, 0.859958ms CPU, 0.47s total GPU, 0.53s total wall, 564x 
Pass: Batch: 0.839595ms GPU, 0.52s total GPU, 0.52s total wall, 625x
Run:  [54/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.366993ms GPU, 1.391297ms CPU, 0.51s total GPU, 0.55s total wall, 370x 
Pass: Batch: 1.360949ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.953157ms GPU, 2.979335ms CPU, 1.37s total GPU, 1.42s total wall, 464x 
Pass: Batch: 2.953913ms GPU, 1.37s total GPU, 1.37s total wall, 464x
Run:  [56/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.148423ms GPU, 0.173019ms CPU, 0.06s total GPU, 0.10s total wall, 384x 
Pass: Batch: 0.146585ms GPU, 0.51s total GPU, 0.51s total wall, 3449x
Run:  [57/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.147071ms GPU, 0.171317ms CPU, 0.05s total GPU, 0.09s total wall, 342x 
Pass: Batch: 0.144954ms GPU, 0.51s total GPU, 0.51s total wall, 3490x
Run:  [58/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.609717ms GPU, 4.634879ms CPU, 2.59s total GPU, 2.65s total wall, 562x 
Pass: Batch: 4.636049ms GPU, 2.61s total GPU, 2.61s total wall, 562x
Run:  [59/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.336677ms GPU, 0.360385ms CPU, 0.14s total GPU, 0.19s total wall, 422x 
Pass: Batch: 0.343328ms GPU, 0.53s total GPU, 0.53s total wall, 1534x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.075710ms GPU, 1.100083ms CPU, 0.43s total GPU, 0.47s total wall, 396x 
Pass: Batch: 1.067733ms GPU, 0.52s total GPU, 0.52s total wall, 489x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.828831ms GPU, 0.852463ms CPU, 0.33s total GPU, 0.38s total wall, 400x 
Pass: Batch: 0.830080ms GPU, 0.52s total GPU, 0.52s total wall, 632x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.449468ms GPU, 0.472992ms CPU, 0.24s total GPU, 0.29s total wall, 526x 
Pass: Batch: 0.449126ms GPU, 0.53s total GPU, 0.53s total wall, 1170x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.284573ms GPU, 0.310993ms CPU, 0.19s total GPU, 0.26s total wall, 664x 
Pass: Batch: 0.285180ms GPU, 0.52s total GPU, 0.52s total wall, 1829x
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.286738ms GPU, 0.311003ms CPU, 0.18s total GPU, 0.25s total wall, 632x 
Pass: Batch: 0.285887ms GPU, 0.52s total GPU, 0.52s total wall, 1822x
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.092538ms GPU, 0.115977ms CPU, 0.03s total GPU, 0.06s total wall, 318x 
Pass: Batch: 0.094231ms GPU, 0.51s total GPU, 0.51s total wall, 5410x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.225176ms GPU, 0.248632ms CPU, 0.13s total GPU, 0.20s total wall, 582x 
Pass: Batch: 0.219025ms GPU, 0.51s total GPU, 0.51s total wall, 2336x
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.211764ms GPU, 0.236341ms CPU, 0.09s total GPU, 0.14s total wall, 426x 
Pass: Batch: 0.211798ms GPU, 0.52s total GPU, 0.52s total wall, 2435x
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.108717ms GPU, 1.132884ms CPU, 1.11s total GPU, 1.22s total wall, 998x 
Pass: Batch: 1.122507ms GPU, 1.12s total GPU, 1.12s total wall, 998x
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.068366ms GPU, 1.094140ms CPU, 0.34s total GPU, 0.37s total wall, 318x 
Pass: Batch: 1.065376ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.182138ms GPU, 2.206577ms CPU, 1.27s total GPU, 1.33s total wall, 582x 
Pass: Batch: 2.180227ms GPU, 1.27s total GPU, 1.27s total wall, 582x
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.299125ms GPU, 0.324913ms CPU, 0.11s total GPU, 0.15s total wall, 356x 
Pass: Batch: 0.306992ms GPU, 0.53s total GPU, 0.53s total wall, 1736x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.094663ms GPU, 0.118578ms CPU, 0.05s total GPU, 0.11s total wall, 548x 
Pass: Batch: 0.096106ms GPU, 0.52s total GPU, 0.52s total wall, 5410x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.001510ms GPU, 0.022468ms CPU, 0.00s total GPU, 0.03s total wall, 322x 
Pass: Batch: 0.000047ms GPU, 1.45s total GPU, 1.45s total wall, 31046230x
Skip: N/A
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.588337ms GPU, 1.612446ms CPU, 0.74s total GPU, 0.79s total wall, 464x 
Pass: Batch: 1.602397ms GPU, 0.74s total GPU, 0.74s total wall, 464x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.233916ms GPU, 0.258210ms CPU, 0.08s total GPU, 0.12s total wall, 358x 
Pass: Batch: 0.233825ms GPU, 0.52s total GPU, 0.52s total wall, 2205x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.026241ms GPU, 1.050767ms CPU, 0.62s total GPU, 0.69s total wall, 606x 
Pass: Batch: 1.026126ms GPU, 0.62s total GPU, 0.62s total wall, 606x
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.938730ms GPU, 0.962687ms CPU, 0.29s total GPU, 0.32s total wall, 310x 
Pass: Batch: 0.935490ms GPU, 0.52s total GPU, 0.52s total wall, 558x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.854596ms GPU, 1.884542ms CPU, 1.25s total GPU, 1.33s total wall, 676x 
Pass: Batch: 1.874041ms GPU, 1.27s total GPU, 1.27s total wall, 676x
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.550903ms GPU, 2.576639ms CPU, 0.83s total GPU, 0.87s total wall, 326x 
Pass: Batch: 2.542206ms GPU, 0.83s total GPU, 0.83s total wall, 326x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.552371ms GPU, 2.578557ms CPU, 0.82s total GPU, 0.86s total wall, 322x 
Pass: Batch: 2.551000ms GPU, 0.82s total GPU, 0.82s total wall, 322x
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.646878ms GPU, 1.671264ms CPU, 0.70s total GPU, 0.74s total wall, 424x 
Pass: Batch: 1.645590ms GPU, 0.70s total GPU, 0.70s total wall, 424x
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.561184ms GPU, 0.584933ms CPU, 0.25s total GPU, 0.30s total wall, 452x 
Pass: Batch: 0.569357ms GPU, 0.53s total GPU, 0.53s total wall, 929x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.396214ms GPU, 0.420051ms CPU, 0.15s total GPU, 0.19s total wall, 370x 
Pass: Batch: 0.403919ms GPU, 0.53s total GPU, 0.53s total wall, 1311x
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.303829ms GPU, 0.327989ms CPU, 0.17s total GPU, 0.23s total wall, 550x 
Pass: Batch: 0.303005ms GPU, 0.52s total GPU, 0.52s total wall, 1718x
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.573596ms GPU, 0.597379ms CPU, 0.31s total GPU, 0.36s total wall, 532x 
Pass: Batch: 0.578075ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.396488ms GPU, 0.420268ms CPU, 0.16s total GPU, 0.21s total wall, 414x 
Pass: Batch: 0.401213ms GPU, 0.53s total GPU, 0.53s total wall, 1317x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.303869ms GPU, 0.328189ms CPU, 0.16s total GPU, 0.22s total wall, 536x 
Pass: Batch: 0.303492ms GPU, 0.52s total GPU, 0.52s total wall, 1713x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.128173ms GPU, 5.153272ms CPU, 1.69s total GPU, 1.73s total wall, 330x 
Pass: Batch: 5.121319ms GPU, 1.69s total GPU, 1.69s total wall, 330x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.463746ms GPU, 5.487279ms CPU, 1.72s total GPU, 1.75s total wall, 314x 
Pass: Batch: 5.462570ms GPU, 1.72s total GPU, 1.72s total wall, 314x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.464051ms GPU, 5.487624ms CPU, 1.75s total GPU, 1.78s total wall, 320x 
Pass: Batch: 5.462634ms GPU, 1.75s total GPU, 1.75s total wall, 320x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.852110ms GPU, 8.881118ms CPU, 4.39s total GPU, 4.45s total wall, 496x 
Pass: Batch: 8.850550ms GPU, 4.39s total GPU, 4.39s total wall, 496x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.710629ms GPU, 2.734254ms CPU, 1.01s total GPU, 1.05s total wall, 372x 
Pass: Batch: 2.709248ms GPU, 1.01s total GPU, 1.01s total wall, 372x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.878139ms GPU, 2.910213ms CPU, 1.06s total GPU, 1.10s total wall, 368x 
Pass: Batch: 2.876758ms GPU, 1.06s total GPU, 1.06s total wall, 368x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.047708ms GPU, 3.072806ms CPU, 1.26s total GPU, 1.31s total wall, 414x 
Pass: Batch: 3.046294ms GPU, 1.26s total GPU, 1.26s total wall, 414x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.338743ms GPU, 3.363798ms CPU, 1.22s total GPU, 1.26s total wall, 364x 
Pass: Batch: 3.337213ms GPU, 1.21s total GPU, 1.21s total wall, 364x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.103929ms GPU, 3.129468ms CPU, 1.14s total GPU, 1.18s total wall, 366x 
Pass: Batch: 3.102542ms GPU, 1.14s total GPU, 1.14s total wall, 366x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.097188ms GPU, 3.122303ms CPU, 1.15s total GPU, 1.19s total wall, 372x 
Pass: Batch: 3.095764ms GPU, 1.15s total GPU, 1.15s total wall, 372x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.339259ms GPU, 4.363137ms CPU, 1.40s total GPU, 1.43s total wall, 322x 
Pass: Batch: 4.335794ms GPU, 1.40s total GPU, 1.40s total wall, 322x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.172106ms GPU, 4.198285ms CPU, 1.63s total GPU, 1.67s total wall, 390x 
Pass: Batch: 4.170644ms GPU, 1.63s total GPU, 1.63s total wall, 390x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.102139ms GPU, 3.126877ms CPU, 1.48s total GPU, 1.54s total wall, 478x 
Pass: Batch: 3.100563ms GPU, 1.48s total GPU, 1.48s total wall, 478x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.799804ms GPU, 2.824559ms CPU, 0.90s total GPU, 0.94s total wall, 322x 
Pass: Batch: 2.798468ms GPU, 0.90s total GPU, 0.90s total wall, 322x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.490045ms GPU, 4.514674ms CPU, 1.56s total GPU, 1.60s total wall, 348x 
Pass: Batch: 4.488577ms GPU, 1.56s total GPU, 1.56s total wall, 348x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.184588ms GPU, 4.211179ms CPU, 1.55s total GPU, 1.59s total wall, 370x 
Pass: Batch: 4.183087ms GPU, 1.55s total GPU, 1.55s total wall, 370x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.281864ms GPU, 6.306547ms CPU, 1.99s total GPU, 2.02s total wall, 316x 
Pass: Batch: 6.280286ms GPU, 1.98s total GPU, 1.98s total wall, 316x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.091607ms GPU, 7.115942ms CPU, 2.92s total GPU, 2.97s total wall, 412x 
Pass: Batch: 7.090169ms GPU, 2.92s total GPU, 2.92s total wall, 412x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.224895ms GPU, 7.248872ms CPU, 2.85s total GPU, 2.89s total wall, 394x 
Pass: Batch: 7.223434ms GPU, 2.85s total GPU, 2.85s total wall, 394x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.164390ms GPU, 14.189611ms CPU, 4.67s total GPU, 4.71s total wall, 330x 
Pass: Batch: 14.162836ms GPU, 4.67s total GPU, 4.67s total wall, 330x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.163916ms GPU, 14.190833ms CPU, 5.24s total GPU, 5.28s total wall, 370x 
Pass: Batch: 14.162343ms GPU, 5.24s total GPU, 5.24s total wall, 370x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.580401ms GPU, 2.606819ms CPU, 0.93s total GPU, 0.97s total wall, 360x 
Pass: Batch: 2.578739ms GPU, 0.93s total GPU, 0.93s total wall, 360x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.756745ms GPU, 2.781443ms CPU, 0.96s total GPU, 1.00s total wall, 350x 
Pass: Batch: 2.755208ms GPU, 0.96s total GPU, 0.96s total wall, 350x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.491473ms GPU, 2.516454ms CPU, 0.89s total GPU, 0.93s total wall, 356x 
Pass: Batch: 2.489962ms GPU, 0.89s total GPU, 0.89s total wall, 356x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.975422ms GPU, 1.999073ms CPU, 1.08s total GPU, 1.14s total wall, 548x 
Pass: Batch: 1.973865ms GPU, 1.08s total GPU, 1.08s total wall, 548x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.662928ms GPU, 3.688184ms CPU, 1.51s total GPU, 1.55s total wall, 412x 
Pass: Batch: 3.661339ms GPU, 1.51s total GPU, 1.51s total wall, 412x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.499170ms GPU, 4.524576ms CPU, 1.66s total GPU, 1.70s total wall, 368x 
Pass: Batch: 4.497752ms GPU, 1.66s total GPU, 1.66s total wall, 368x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.676875ms GPU, 3.701626ms CPU, 1.13s total GPU, 1.16s total wall, 306x 
Pass: Batch: 3.675407ms GPU, 1.12s total GPU, 1.12s total wall, 306x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.514468ms GPU, 4.538814ms CPU, 1.91s total GPU, 1.96s total wall, 424x 
Pass: Batch: 4.512911ms GPU, 1.91s total GPU, 1.91s total wall, 424x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.809167ms GPU, 5.833292ms CPU, 2.40s total GPU, 2.45s total wall, 414x 
Pass: Batch: 5.807468ms GPU, 2.40s total GPU, 2.40s total wall, 414x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.471092ms GPU, 5.497183ms CPU, 1.85s total GPU, 1.89s total wall, 338x 
Pass: Batch: 5.469223ms GPU, 1.85s total GPU, 1.85s total wall, 338x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.661471ms GPU, 1.685736ms CPU, 0.51s total GPU, 0.55s total wall, 308x 
Pass: Batch: 1.659937ms GPU, 0.52s total GPU, 0.52s total wall, 315x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.646448ms GPU, 3.671634ms CPU, 1.64s total GPU, 1.69s total wall, 450x 
Pass: Batch: 3.644850ms GPU, 1.64s total GPU, 1.64s total wall, 450x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.267637ms GPU, 6.292053ms CPU, 2.36s total GPU, 2.40s total wall, 376x 
Pass: Batch: 6.266109ms GPU, 2.36s total GPU, 2.36s total wall, 376x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.911099ms GPU, 10.936453ms CPU, 3.93s total GPU, 3.97s total wall, 360x 
Pass: Batch: 10.909847ms GPU, 3.93s total GPU, 3.93s total wall, 360x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.024234ms GPU, 7.049975ms CPU, 2.60s total GPU, 2.64s total wall, 370x 
Pass: Batch: 7.022805ms GPU, 2.60s total GPU, 2.60s total wall, 370x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.021762ms GPU, 7.046924ms CPU, 2.44s total GPU, 2.48s total wall, 348x 
Pass: Batch: 7.020338ms GPU, 2.44s total GPU, 2.44s total wall, 348x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.627785ms GPU, 7.653084ms CPU, 3.11s total GPU, 3.16s total wall, 408x 
Pass: Batch: 7.626185ms GPU, 3.11s total GPU, 3.11s total wall, 408x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.358776ms GPU, 10.384327ms CPU, 3.71s total GPU, 3.75s total wall, 358x 
Pass: Batch: 10.357359ms GPU, 3.71s total GPU, 3.71s total wall, 358x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.880562ms GPU, 6.908606ms CPU, 2.31s total GPU, 2.35s total wall, 336x 
Pass: Batch: 6.878948ms GPU, 2.31s total GPU, 2.31s total wall, 336x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.284932ms GPU, 8.309918ms CPU, 3.45s total GPU, 3.49s total wall, 416x 
Pass: Batch: 8.283372ms GPU, 3.45s total GPU, 3.45s total wall, 416x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.778001ms GPU, 8.803419ms CPU, 4.44s total GPU, 4.50s total wall, 506x 
Pass: Batch: 8.776607ms GPU, 4.44s total GPU, 4.44s total wall, 506x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.201766ms GPU, 12.227360ms CPU, 4.10s total GPU, 4.14s total wall, 336x 
Pass: Batch: 12.200518ms GPU, 4.10s total GPU, 4.10s total wall, 336x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.458026ms GPU, 9.484336ms CPU, 3.52s total GPU, 3.56s total wall, 372x 
Pass: Batch: 9.456585ms GPU, 3.52s total GPU, 3.52s total wall, 372x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.665044ms GPU, 11.690904ms CPU, 5.90s total GPU, 5.96s total wall, 506x 
Pass: Batch: 11.663662ms GPU, 5.90s total GPU, 5.90s total wall, 506x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.412331ms GPU, 5.437548ms CPU, 2.35s total GPU, 2.40s total wall, 434x 
Pass: Batch: 5.410873ms GPU, 2.35s total GPU, 2.35s total wall, 434x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.366187ms GPU, 3.391679ms CPU, 1.10s total GPU, 1.13s total wall, 326x 
Pass: Batch: 3.364634ms GPU, 1.10s total GPU, 1.10s total wall, 326x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.507218ms GPU, 3.531684ms CPU, 2.78s total GPU, 2.87s total wall, 794x 
Pass: Batch: 3.505656ms GPU, 2.78s total GPU, 2.78s total wall, 794x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.698162ms GPU, 3.723424ms CPU, 1.13s total GPU, 1.17s total wall, 306x 
Pass: Batch: 3.696677ms GPU, 1.13s total GPU, 1.13s total wall, 306x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.697447ms GPU, 3.722699ms CPU, 2.11s total GPU, 2.18s total wall, 572x 
Pass: Batch: 3.695911ms GPU, 2.11s total GPU, 2.11s total wall, 572x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.466182ms GPU, 11.492728ms CPU, 5.71s total GPU, 5.77s total wall, 498x 
Pass: Batch: 11.464798ms GPU, 5.71s total GPU, 5.71s total wall, 498x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.245052ms GPU, 12.272171ms CPU, 4.70s total GPU, 4.74s total wall, 384x 
Pass: Batch: 12.243568ms GPU, 4.70s total GPU, 4.70s total wall, 384x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 48.497946ms GPU, 48.525975ms CPU, 14.99s total GPU, 15.02s total wall, 309x 
Pass: Batch: 48.496965ms GPU, 14.99s total GPU, 14.99s total wall, 309x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 27.260483ms GPU, 27.287111ms CPU, 14.97s total GPU, 15.03s total wall, 549x 
Pass: Batch: 27.258846ms GPU, 14.97s total GPU, 14.97s total wall, 549x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.279278ms GPU, 5.303228ms CPU, 2.45s total GPU, 2.49s total wall, 464x 
Pass: Batch: 5.277802ms GPU, 2.45s total GPU, 2.45s total wall, 464x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.618271ms GPU, 5.642205ms CPU, 2.44s total GPU, 2.48s total wall, 434x 
Pass: Batch: 5.616737ms GPU, 2.44s total GPU, 2.44s total wall, 434x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.618324ms GPU, 5.641905ms CPU, 2.21s total GPU, 2.25s total wall, 394x 
Pass: Batch: 5.616775ms GPU, 2.21s total GPU, 2.21s total wall, 394x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 9.006190ms GPU, 9.030660ms CPU, 3.91s total GPU, 3.95s total wall, 434x 
Pass: Batch: 9.004086ms GPU, 3.91s total GPU, 3.91s total wall, 434x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.871696ms GPU, 2.902265ms CPU, 0.87s total GPU, 0.91s total wall, 304x 
Pass: Batch: 2.870120ms GPU, 0.87s total GPU, 0.87s total wall, 304x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.038010ms GPU, 3.062802ms CPU, 0.97s total GPU, 1.00s total wall, 318x 
Pass: Batch: 3.036424ms GPU, 0.97s total GPU, 0.97s total wall, 318x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.206335ms GPU, 3.230966ms CPU, 1.48s total GPU, 1.53s total wall, 462x 
Pass: Batch: 3.204732ms GPU, 1.48s total GPU, 1.48s total wall, 462x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.842247ms GPU, 3.868468ms CPU, 1.65s total GPU, 1.70s total wall, 430x 
Pass: Batch: 3.840736ms GPU, 1.65s total GPU, 1.65s total wall, 430x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.300698ms GPU, 3.324996ms CPU, 1.75s total GPU, 1.80s total wall, 530x 
Pass: Batch: 3.298735ms GPU, 1.75s total GPU, 1.75s total wall, 530x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.301989ms GPU, 3.327169ms CPU, 1.23s total GPU, 1.27s total wall, 374x 
Pass: Batch: 3.300138ms GPU, 1.23s total GPU, 1.23s total wall, 374x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.764283ms GPU, 5.790776ms CPU, 3.26s total GPU, 3.32s total wall, 566x 
Pass: Batch: 5.762781ms GPU, 3.26s total GPU, 3.26s total wall, 566x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 4.348265ms GPU, 4.372092ms CPU, 1.74s total GPU, 1.78s total wall, 400x 
Pass: Batch: 4.346712ms GPU, 1.74s total GPU, 1.74s total wall, 400x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.269566ms GPU, 3.294654ms CPU, 2.16s total GPU, 2.23s total wall, 662x 
Pass: Batch: 3.266529ms GPU, 2.16s total GPU, 2.16s total wall, 662x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 2.974855ms GPU, 2.998913ms CPU, 1.14s total GPU, 1.18s total wall, 384x 
Pass: Batch: 2.972640ms GPU, 1.14s total GPU, 1.14s total wall, 384x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 4.665220ms GPU, 4.690585ms CPU, 1.61s total GPU, 1.65s total wall, 346x 
Pass: Batch: 4.663681ms GPU, 1.61s total GPU, 1.61s total wall, 346x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.991893ms GPU, 5.016103ms CPU, 2.11s total GPU, 2.15s total wall, 422x 
Pass: Batch: 4.990372ms GPU, 2.11s total GPU, 2.11s total wall, 422x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.463392ms GPU, 6.489133ms CPU, 3.31s total GPU, 3.36s total wall, 512x 
Pass: Batch: 6.462054ms GPU, 3.31s total GPU, 3.31s total wall, 512x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 7.279625ms GPU, 7.304173ms CPU, 2.55s total GPU, 2.58s total wall, 350x 
Pass: Batch: 7.278168ms GPU, 2.55s total GPU, 2.55s total wall, 350x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 7.779804ms GPU, 7.805551ms CPU, 3.11s total GPU, 3.15s total wall, 400x 
Pass: Batch: 7.778084ms GPU, 3.11s total GPU, 3.11s total wall, 400x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 14.347021ms GPU, 14.372441ms CPU, 4.59s total GPU, 4.62s total wall, 320x 
Pass: Batch: 14.345655ms GPU, 4.59s total GPU, 4.59s total wall, 320x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 14.519278ms GPU, 14.545768ms CPU, 4.50s total GPU, 4.53s total wall, 310x 
Pass: Batch: 14.517674ms GPU, 4.50s total GPU, 4.50s total wall, 310x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.765124ms GPU, 2.790794ms CPU, 1.23s total GPU, 1.27s total wall, 444x 
Pass: Batch: 2.763594ms GPU, 1.23s total GPU, 1.23s total wall, 444x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.941793ms GPU, 2.966436ms CPU, 1.13s total GPU, 1.17s total wall, 384x 
Pass: Batch: 2.940187ms GPU, 1.13s total GPU, 1.13s total wall, 384x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.667914ms GPU, 2.695410ms CPU, 1.00s total GPU, 1.04s total wall, 374x 
Pass: Batch: 2.666391ms GPU, 1.00s total GPU, 1.00s total wall, 374x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.157949ms GPU, 2.182913ms CPU, 1.55s total GPU, 1.62s total wall, 716x 
Pass: Batch: 2.156352ms GPU, 1.54s total GPU, 1.54s total wall, 716x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 3.843026ms GPU, 3.868909ms CPU, 1.60s total GPU, 1.64s total wall, 416x 
Pass: Batch: 3.841553ms GPU, 1.60s total GPU, 1.60s total wall, 416x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.678847ms GPU, 4.702877ms CPU, 1.88s total GPU, 1.92s total wall, 402x 
Pass: Batch: 4.677321ms GPU, 1.88s total GPU, 1.88s total wall, 402x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 3.857079ms GPU, 3.882695ms CPU, 1.47s total GPU, 1.50s total wall, 380x 
Pass: Batch: 3.855508ms GPU, 1.47s total GPU, 1.47s total wall, 380x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.694219ms GPU, 4.719329ms CPU, 2.29s total GPU, 2.34s total wall, 488x 
Pass: Batch: 4.692725ms GPU, 2.29s total GPU, 2.29s total wall, 488x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.980944ms GPU, 6.005755ms CPU, 2.17s total GPU, 2.20s total wall, 362x 
Pass: Batch: 5.979436ms GPU, 2.16s total GPU, 2.16s total wall, 362x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.642494ms GPU, 5.668314ms CPU, 1.99s total GPU, 2.02s total wall, 352x 
Pass: Batch: 5.640949ms GPU, 1.99s total GPU, 1.99s total wall, 352x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.723325ms GPU, 6.748464ms CPU, 4.18s total GPU, 4.24s total wall, 622x 
Pass: Batch: 6.721812ms GPU, 4.18s total GPU, 4.18s total wall, 622x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.825103ms GPU, 3.850417ms CPU, 1.31s total GPU, 1.34s total wall, 342x 
Pass: Batch: 3.823488ms GPU, 1.31s total GPU, 1.31s total wall, 342x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.457330ms GPU, 6.481193ms CPU, 3.59s total GPU, 3.64s total wall, 556x 
Pass: Batch: 6.455768ms GPU, 3.59s total GPU, 3.59s total wall, 556x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 11.102698ms GPU, 11.128869ms CPU, 3.55s total GPU, 3.58s total wall, 320x 
Pass: Batch: 11.101078ms GPU, 3.55s total GPU, 3.55s total wall, 320x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.757480ms GPU, 10.782847ms CPU, 3.51s total GPU, 3.54s total wall, 326x 
Pass: Batch: 10.755782ms GPU, 3.51s total GPU, 3.51s total wall, 326x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.206895ms GPU, 7.231514ms CPU, 3.59s total GPU, 3.64s total wall, 498x 
Pass: Batch: 7.205290ms GPU, 3.59s total GPU, 3.59s total wall, 498x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 7.807196ms GPU, 7.832861ms CPU, 2.42s total GPU, 2.45s total wall, 310x 
Pass: Batch: 7.805698ms GPU, 2.42s total GPU, 2.42s total wall, 310x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.540632ms GPU, 10.565079ms CPU, 3.65s total GPU, 3.68s total wall, 346x 
Pass: Batch: 10.539265ms GPU, 3.65s total GPU, 3.65s total wall, 346x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 12.660160ms GPU, 12.685379ms CPU, 7.32s total GPU, 7.37s total wall, 578x 
Pass: Batch: 12.658867ms GPU, 7.32s total GPU, 7.32s total wall, 578x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 8.465434ms GPU, 8.491526ms CPU, 2.62s total GPU, 2.66s total wall, 310x 
Pass: Batch: 8.463776ms GPU, 2.62s total GPU, 2.62s total wall, 310x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 8.958943ms GPU, 8.984995ms CPU, 3.51s total GPU, 3.55s total wall, 392x 
Pass: Batch: 8.957335ms GPU, 3.51s total GPU, 3.51s total wall, 392x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 12.382713ms GPU, 12.410678ms CPU, 4.53s total GPU, 4.57s total wall, 366x 
Pass: Batch: 12.381226ms GPU, 4.53s total GPU, 4.53s total wall, 366x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 9.637534ms GPU, 9.663096ms CPU, 4.45s total GPU, 4.50s total wall, 462x 
Pass: Batch: 9.635916ms GPU, 4.45s total GPU, 4.45s total wall, 462x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 28.250959ms GPU, 28.277461ms CPU, 13.73s total GPU, 13.78s total wall, 486x 
Pass: Batch: 28.249945ms GPU, 13.73s total GPU, 13.73s total wall, 486x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 48.000596ms GPU, 48.027058ms CPU, 14.98s total GPU, 15.01s total wall, 312x 
Pass: Batch: 47.996136ms GPU, 14.97s total GPU, 14.98s total wall, 312x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.864997ms GPU, 10.894579ms CPU, 3.76s total GPU, 3.79s total wall, 346x 
Pass: Batch: 10.862920ms GPU, 3.76s total GPU, 3.76s total wall, 346x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 11.004759ms GPU, 11.029814ms CPU, 4.80s total GPU, 4.84s total wall, 436x 
Pass: Batch: 11.003303ms GPU, 4.80s total GPU, 4.80s total wall, 436x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 16.913153ms GPU, 16.938260ms CPU, 8.25s total GPU, 8.30s total wall, 488x 
Pass: Batch: 16.911910ms GPU, 8.25s total GPU, 8.25s total wall, 488x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.086103ms GPU, 17.111495ms CPU, 8.68s total GPU, 8.73s total wall, 508x 
Pass: Batch: 17.084026ms GPU, 8.68s total GPU, 8.68s total wall, 508x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 23.118121ms GPU, 23.144312ms CPU, 10.73s total GPU, 10.77s total wall, 464x 
Pass: Batch: 23.114898ms GPU, 10.73s total GPU, 10.73s total wall, 464x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 26.193015ms GPU, 26.218989ms CPU, 13.04s total GPU, 13.09s total wall, 498x 
Pass: Batch: 26.191055ms GPU, 13.04s total GPU, 13.04s total wall, 498x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 77.753998ms GPU, 77.780553ms CPU, 15.01s total GPU, 15.03s total wall, 193x 
Pass: Batch: 77.752166ms GPU, 15.01s total GPU, 15.01s total wall, 193x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 52.969089ms GPU, 52.995049ms CPU, 14.99s total GPU, 15.02s total wall, 283x 
Pass: Batch: 52.968364ms GPU, 14.99s total GPU, 14.99s total wall, 283x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.539082ms GPU, 2.563705ms CPU, 1.86s total GPU, 1.92s total wall, 734x 
Pass: Batch: 2.561610ms GPU, 1.88s total GPU, 1.88s total wall, 734x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.651305ms GPU, 2.675665ms CPU, 1.49s total GPU, 1.53s total wall, 562x 
Pass: Batch: 2.666299ms GPU, 1.50s total GPU, 1.50s total wall, 562x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.735786ms GPU, 2.760483ms CPU, 1.79s total GPU, 1.85s total wall, 656x 
Pass: Batch: 2.737962ms GPU, 1.80s total GPU, 1.80s total wall, 656x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.340873ms GPU, 3.365261ms CPU, 2.65s total GPU, 2.71s total wall, 794x 
Pass: Batch: 3.335747ms GPU, 2.65s total GPU, 2.65s total wall, 794x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.805925ms GPU, 1.829802ms CPU, 1.08s total GPU, 1.14s total wall, 598x 
Pass: Batch: 1.815183ms GPU, 1.09s total GPU, 1.09s total wall, 598x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.907388ms GPU, 1.931082ms CPU, 0.71s total GPU, 0.74s total wall, 370x 
Pass: Batch: 1.919574ms GPU, 0.71s total GPU, 0.71s total wall, 370x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.879267ms GPU, 1.908629ms CPU, 1.15s total GPU, 1.22s total wall, 612x 
Pass: Batch: 1.902395ms GPU, 1.16s total GPU, 1.16s total wall, 612x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.062849ms GPU, 2.088069ms CPU, 1.20s total GPU, 1.25s total wall, 584x 
Pass: Batch: 2.071636ms GPU, 1.21s total GPU, 1.21s total wall, 584x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.024582ms GPU, 2.049168ms CPU, 0.88s total GPU, 0.92s total wall, 434x 
Pass: Batch: 2.029800ms GPU, 0.88s total GPU, 0.88s total wall, 434x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.815378ms GPU, 1.839431ms CPU, 0.92s total GPU, 0.97s total wall, 506x 
Pass: Batch: 1.825329ms GPU, 0.92s total GPU, 0.92s total wall, 506x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.426060ms GPU, 2.450688ms CPU, 1.45s total GPU, 1.50s total wall, 596x 
Pass: Batch: 2.431065ms GPU, 1.45s total GPU, 1.45s total wall, 596x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.685443ms GPU, 2.710137ms CPU, 1.64s total GPU, 1.69s total wall, 610x 
Pass: Batch: 2.692719ms GPU, 1.64s total GPU, 1.64s total wall, 610x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.894770ms GPU, 1.925631ms CPU, 1.24s total GPU, 1.30s total wall, 652x 
Pass: Batch: 1.903721ms GPU, 1.24s total GPU, 1.24s total wall, 652x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.213710ms GPU, 2.238368ms CPU, 1.51s total GPU, 1.57s total wall, 680x 
Pass: Batch: 2.219818ms GPU, 1.51s total GPU, 1.51s total wall, 680x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.888881ms GPU, 2.917420ms CPU, 1.28s total GPU, 1.32s total wall, 444x 
Pass: Batch: 2.900613ms GPU, 1.29s total GPU, 1.29s total wall, 444x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.365697ms GPU, 2.389991ms CPU, 1.23s total GPU, 1.27s total wall, 520x 
Pass: Batch: 2.365730ms GPU, 1.23s total GPU, 1.23s total wall, 520x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.561697ms GPU, 2.585370ms CPU, 1.16s total GPU, 1.19s total wall, 452x 
Pass: Batch: 2.559796ms GPU, 1.16s total GPU, 1.16s total wall, 452x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.961583ms GPU, 4.986284ms CPU, 2.40s total GPU, 2.45s total wall, 484x 
Pass: Batch: 4.981660ms GPU, 2.41s total GPU, 2.41s total wall, 484x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.520824ms GPU, 4.545250ms CPU, 2.27s total GPU, 2.32s total wall, 502x 
Pass: Batch: 4.534747ms GPU, 2.28s total GPU, 2.28s total wall, 502x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.568371ms GPU, 6.593354ms CPU, 5.32s total GPU, 5.38s total wall, 810x 
Pass: Batch: 6.577677ms GPU, 5.33s total GPU, 5.33s total wall, 810x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.367300ms GPU, 1.392100ms CPU, 0.76s total GPU, 0.82s total wall, 558x 
Pass: Batch: 1.379431ms GPU, 0.77s total GPU, 0.77s total wall, 558x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.300488ms GPU, 1.325304ms CPU, 0.41s total GPU, 0.44s total wall, 312x 
Pass: Batch: 1.306372ms GPU, 0.53s total GPU, 0.53s total wall, 403x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.489635ms GPU, 1.514038ms CPU, 0.54s total GPU, 0.58s total wall, 364x 
Pass: Batch: 1.498531ms GPU, 0.55s total GPU, 0.55s total wall, 364x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.244351ms GPU, 1.269274ms CPU, 0.41s total GPU, 0.45s total wall, 332x 
Pass: Batch: 1.241332ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.385179ms GPU, 1.410850ms CPU, 0.80s total GPU, 0.87s total wall, 578x 
Pass: Batch: 1.391203ms GPU, 0.80s total GPU, 0.80s total wall, 578x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.388291ms GPU, 1.414084ms CPU, 0.80s total GPU, 0.86s total wall, 576x 
Pass: Batch: 1.387792ms GPU, 0.80s total GPU, 0.80s total wall, 576x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.598570ms GPU, 1.622811ms CPU, 0.69s total GPU, 0.74s total wall, 432x 
Pass: Batch: 1.596177ms GPU, 0.69s total GPU, 0.69s total wall, 432x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.537658ms GPU, 1.561689ms CPU, 0.56s total GPU, 0.60s total wall, 366x 
Pass: Batch: 1.549105ms GPU, 0.57s total GPU, 0.57s total wall, 366x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.775606ms GPU, 1.801154ms CPU, 1.02s total GPU, 1.09s total wall, 576x 
Pass: Batch: 1.782215ms GPU, 1.03s total GPU, 1.03s total wall, 576x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.648541ms GPU, 1.673385ms CPU, 0.65s total GPU, 0.70s total wall, 396x 
Pass: Batch: 1.646245ms GPU, 0.65s total GPU, 0.65s total wall, 396x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.855200ms GPU, 1.882189ms CPU, 0.94s total GPU, 0.99s total wall, 504x 
Pass: Batch: 1.853346ms GPU, 0.93s total GPU, 0.93s total wall, 504x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.314816ms GPU, 1.339319ms CPU, 0.94s total GPU, 1.00s total wall, 716x 
Pass: Batch: 1.323802ms GPU, 0.95s total GPU, 0.95s total wall, 716x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.295530ms GPU, 2.320415ms CPU, 1.11s total GPU, 1.16s total wall, 484x 
Pass: Batch: 2.310956ms GPU, 1.12s total GPU, 1.12s total wall, 484x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.722549ms GPU, 2.747544ms CPU, 1.00s total GPU, 1.03s total wall, 366x 
Pass: Batch: 2.739097ms GPU, 1.00s total GPU, 1.00s total wall, 366x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.137198ms GPU, 4.162152ms CPU, 2.20s total GPU, 2.25s total wall, 532x 
Pass: Batch: 4.136673ms GPU, 2.20s total GPU, 2.20s total wall, 532x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.748040ms GPU, 4.772742ms CPU, 4.30s total GPU, 4.38s total wall, 906x 
Pass: Batch: 4.754753ms GPU, 4.31s total GPU, 4.31s total wall, 906x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.589498ms GPU, 4.614610ms CPU, 2.48s total GPU, 2.52s total wall, 540x 
Pass: Batch: 4.583354ms GPU, 2.48s total GPU, 2.48s total wall, 540x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.903077ms GPU, 2.931774ms CPU, 1.56s total GPU, 1.61s total wall, 536x 
Pass: Batch: 2.913895ms GPU, 1.56s total GPU, 1.56s total wall, 536x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.092927ms GPU, 3.117550ms CPU, 2.04s total GPU, 2.09s total wall, 658x 
Pass: Batch: 3.100135ms GPU, 2.04s total GPU, 2.04s total wall, 658x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.465288ms GPU, 2.489680ms CPU, 2.13s total GPU, 2.21s total wall, 862x 
Pass: Batch: 2.478744ms GPU, 2.14s total GPU, 2.14s total wall, 862x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.919796ms GPU, 3.944269ms CPU, 1.54s total GPU, 1.58s total wall, 392x 
Pass: Batch: 3.911972ms GPU, 1.53s total GPU, 1.53s total wall, 392x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.544590ms GPU, 3.569727ms CPU, 1.98s total GPU, 2.05s total wall, 560x 
Pass: Batch: 3.540997ms GPU, 1.98s total GPU, 1.98s total wall, 560x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.297862ms GPU, 3.323112ms CPU, 2.10s total GPU, 2.16s total wall, 638x 
Pass: Batch: 3.317368ms GPU, 2.12s total GPU, 2.12s total wall, 638x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.784497ms GPU, 3.809082ms CPU, 1.27s total GPU, 1.31s total wall, 336x 
Pass: Batch: 3.779419ms GPU, 1.27s total GPU, 1.27s total wall, 336x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.175804ms GPU, 8.200989ms CPU, 4.33s total GPU, 4.38s total wall, 530x 
Pass: Batch: 8.173052ms GPU, 4.33s total GPU, 4.33s total wall, 530x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.300770ms GPU, 4.325548ms CPU, 2.94s total GPU, 3.00s total wall, 684x 
Pass: Batch: 4.314383ms GPU, 2.95s total GPU, 2.95s total wall, 684x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.221850ms GPU, 2.245942ms CPU, 1.13s total GPU, 1.18s total wall, 508x 
Pass: Batch: 2.220677ms GPU, 1.13s total GPU, 1.13s total wall, 508x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.515836ms GPU, 2.540165ms CPU, 1.76s total GPU, 1.84s total wall, 700x 
Pass: Batch: 2.513222ms GPU, 1.76s total GPU, 1.76s total wall, 700x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.896022ms GPU, 2.919651ms CPU, 1.53s total GPU, 1.59s total wall, 530x 
Pass: Batch: 2.895549ms GPU, 1.53s total GPU, 1.53s total wall, 530x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.164565ms GPU, 3.189403ms CPU, 1.87s total GPU, 1.93s total wall, 592x 
Pass: Batch: 3.181393ms GPU, 1.88s total GPU, 1.88s total wall, 592x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.099070ms GPU, 4.124076ms CPU, 2.40s total GPU, 2.45s total wall, 586x 
Pass: Batch: 4.095216ms GPU, 2.40s total GPU, 2.40s total wall, 586x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.235675ms GPU, 4.260017ms CPU, 2.97s total GPU, 3.03s total wall, 702x 
Pass: Batch: 4.233061ms GPU, 2.97s total GPU, 2.97s total wall, 702x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 24.946496ms GPU, 24.973467ms CPU, 9.13s total GPU, 9.17s total wall, 366x 
Pass: Batch: 24.946169ms GPU, 9.13s total GPU, 9.13s total wall, 366x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.215036ms GPU, 15.241853ms CPU, 8.73s total GPU, 8.79s total wall, 574x 
Pass: Batch: 15.254179ms GPU, 8.76s total GPU, 8.76s total wall, 574x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.372945ms GPU, 3.398260ms CPU, 2.33s total GPU, 2.38s total wall, 690x 
Pass: Batch: 3.367945ms GPU, 2.32s total GPU, 2.32s total wall, 690x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.541991ms GPU, 3.566471ms CPU, 2.64s total GPU, 2.70s total wall, 746x 
Pass: Batch: 3.539243ms GPU, 2.64s total GPU, 2.64s total wall, 746x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.657130ms GPU, 3.682322ms CPU, 2.24s total GPU, 2.29s total wall, 612x 
Pass: Batch: 3.648463ms GPU, 2.23s total GPU, 2.23s total wall, 612x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.721101ms GPU, 5.746363ms CPU, 3.36s total GPU, 3.41s total wall, 588x 
Pass: Batch: 5.713929ms GPU, 3.36s total GPU, 3.36s total wall, 588x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.962365ms GPU, 1.986799ms CPU, 0.83s total GPU, 0.87s total wall, 424x 
Pass: Batch: 1.963887ms GPU, 0.83s total GPU, 0.83s total wall, 424x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.116730ms GPU, 2.141399ms CPU, 1.11s total GPU, 1.17s total wall, 526x 
Pass: Batch: 2.114759ms GPU, 1.11s total GPU, 1.11s total wall, 526x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.066444ms GPU, 2.091975ms CPU, 1.07s total GPU, 1.12s total wall, 518x 
Pass: Batch: 2.064989ms GPU, 1.07s total GPU, 1.07s total wall, 518x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.482727ms GPU, 2.507179ms CPU, 1.01s total GPU, 1.04s total wall, 406x 
Pass: Batch: 2.474178ms GPU, 1.00s total GPU, 1.00s total wall, 406x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.373977ms GPU, 2.398509ms CPU, 1.71s total GPU, 1.77s total wall, 722x 
Pass: Batch: 2.378058ms GPU, 1.72s total GPU, 1.72s total wall, 722x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.298722ms GPU, 2.323696ms CPU, 1.36s total GPU, 1.41s total wall, 592x 
Pass: Batch: 2.295203ms GPU, 1.36s total GPU, 1.36s total wall, 592x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.948555ms GPU, 2.972888ms CPU, 1.37s total GPU, 1.41s total wall, 464x 
Pass: Batch: 2.942612ms GPU, 1.37s total GPU, 1.37s total wall, 464x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.286351ms GPU, 3.311238ms CPU, 1.93s total GPU, 1.97s total wall, 586x 
Pass: Batch: 3.281955ms GPU, 1.92s total GPU, 1.92s total wall, 586x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.245370ms GPU, 2.269639ms CPU, 1.07s total GPU, 1.11s total wall, 476x 
Pass: Batch: 2.242459ms GPU, 1.07s total GPU, 1.07s total wall, 476x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.269971ms GPU, 2.294351ms CPU, 0.93s total GPU, 0.97s total wall, 410x 
Pass: Batch: 2.266606ms GPU, 0.93s total GPU, 0.93s total wall, 410x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.114054ms GPU, 3.139286ms CPU, 1.83s total GPU, 1.88s total wall, 588x 
Pass: Batch: 3.118366ms GPU, 1.83s total GPU, 1.83s total wall, 588x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.723929ms GPU, 2.749008ms CPU, 1.68s total GPU, 1.73s total wall, 616x 
Pass: Batch: 2.722244ms GPU, 1.68s total GPU, 1.68s total wall, 616x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.898390ms GPU, 2.926403ms CPU, 1.41s total GPU, 1.46s total wall, 488x 
Pass: Batch: 2.895411ms GPU, 1.41s total GPU, 1.41s total wall, 488x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.223423ms GPU, 5.249479ms CPU, 2.73s total GPU, 2.78s total wall, 522x 
Pass: Batch: 5.220739ms GPU, 2.73s total GPU, 2.73s total wall, 522x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.669559ms GPU, 5.695552ms CPU, 2.39s total GPU, 2.43s total wall, 422x 
Pass: Batch: 5.666869ms GPU, 2.39s total GPU, 2.39s total wall, 422x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.440554ms GPU, 8.465421ms CPU, 5.25s total GPU, 5.30s total wall, 622x 
Pass: Batch: 8.429606ms GPU, 5.24s total GPU, 5.24s total wall, 622x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.467661ms GPU, 1.491901ms CPU, 0.64s total GPU, 0.68s total wall, 434x 
Pass: Batch: 1.469548ms GPU, 0.64s total GPU, 0.64s total wall, 434x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.346875ms GPU, 1.370786ms CPU, 0.58s total GPU, 0.63s total wall, 434x 
Pass: Batch: 1.352647ms GPU, 0.59s total GPU, 0.59s total wall, 434x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.545081ms GPU, 1.570089ms CPU, 0.63s total GPU, 0.67s total wall, 410x 
Pass: Batch: 1.556612ms GPU, 0.64s total GPU, 0.64s total wall, 410x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.358282ms GPU, 1.383187ms CPU, 0.45s total GPU, 0.49s total wall, 332x 
Pass: Batch: 1.355454ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.572801ms GPU, 1.597534ms CPU, 0.53s total GPU, 0.56s total wall, 336x 
Pass: Batch: 1.571312ms GPU, 0.53s total GPU, 0.53s total wall, 336x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.575114ms GPU, 1.600409ms CPU, 0.50s total GPU, 0.53s total wall, 316x 
Pass: Batch: 1.573293ms GPU, 0.52s total GPU, 0.52s total wall, 332x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.793305ms GPU, 1.818015ms CPU, 0.77s total GPU, 0.82s total wall, 432x 
Pass: Batch: 1.791171ms GPU, 0.77s total GPU, 0.77s total wall, 432x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.758006ms GPU, 1.782472ms CPU, 0.60s total GPU, 0.64s total wall, 344x 
Pass: Batch: 1.756404ms GPU, 0.60s total GPU, 0.60s total wall, 344x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.997208ms GPU, 2.022093ms CPU, 0.73s total GPU, 0.77s total wall, 366x 
Pass: Batch: 1.995555ms GPU, 0.73s total GPU, 0.73s total wall, 366x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.262446ms GPU, 2.286978ms CPU, 0.94s total GPU, 0.98s total wall, 414x 
Pass: Batch: 2.260774ms GPU, 0.94s total GPU, 0.94s total wall, 414x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.470892ms GPU, 2.496444ms CPU, 0.97s total GPU, 1.01s total wall, 394x 
Pass: Batch: 2.469072ms GPU, 0.97s total GPU, 0.97s total wall, 394x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.499730ms GPU, 3.524457ms CPU, 1.58s total GPU, 1.62s total wall, 452x 
Pass: Batch: 3.495338ms GPU, 1.58s total GPU, 1.58s total wall, 452x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.658783ms GPU, 2.683528ms CPU, 1.18s total GPU, 1.22s total wall, 444x 
Pass: Batch: 2.661984ms GPU, 1.18s total GPU, 1.18s total wall, 444x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.280719ms GPU, 3.305652ms CPU, 2.02s total GPU, 2.08s total wall, 616x 
Pass: Batch: 3.278203ms GPU, 2.02s total GPU, 2.02s total wall, 616x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.640362ms GPU, 4.665846ms CPU, 2.53s total GPU, 2.58s total wall, 546x 
Pass: Batch: 4.652996ms GPU, 2.54s total GPU, 2.54s total wall, 546x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.150967ms GPU, 5.176051ms CPU, 3.46s total GPU, 3.52s total wall, 672x 
Pass: Batch: 5.152370ms GPU, 3.46s total GPU, 3.46s total wall, 672x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.148591ms GPU, 4.173158ms CPU, 2.44s total GPU, 2.49s total wall, 588x 
Pass: Batch: 4.151116ms GPU, 2.44s total GPU, 2.44s total wall, 588x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.947453ms GPU, 5.972777ms CPU, 3.39s total GPU, 3.44s total wall, 570x 
Pass: Batch: 5.942450ms GPU, 3.39s total GPU, 3.39s total wall, 570x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.560239ms GPU, 6.585838ms CPU, 4.34s total GPU, 4.40s total wall, 662x 
Pass: Batch: 6.550243ms GPU, 4.34s total GPU, 4.34s total wall, 662x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.456174ms GPU, 9.481435ms CPU, 6.32s total GPU, 6.38s total wall, 668x 
Pass: Batch: 9.440814ms GPU, 6.31s total GPU, 6.31s total wall, 668x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.082350ms GPU, 7.106997ms CPU, 3.97s total GPU, 4.02s total wall, 560x 
Pass: Batch: 7.078462ms GPU, 3.96s total GPU, 3.96s total wall, 560x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.101389ms GPU, 6.126242ms CPU, 1.94s total GPU, 1.97s total wall, 318x 
Pass: Batch: 6.102554ms GPU, 1.94s total GPU, 1.94s total wall, 318x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.575871ms GPU, 7.600794ms CPU, 5.05s total GPU, 5.10s total wall, 666x 
Pass: Batch: 7.568136ms GPU, 5.04s total GPU, 5.04s total wall, 666x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.528071ms GPU, 7.552114ms CPU, 3.63s total GPU, 3.68s total wall, 482x 
Pass: Batch: 7.520970ms GPU, 3.63s total GPU, 3.63s total wall, 482x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 19.321381ms GPU, 19.346342ms CPU, 14.14s total GPU, 14.20s total wall, 732x 
Pass: Batch: 19.310072ms GPU, 14.13s total GPU, 14.14s total wall, 732x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 23.428843ms GPU, 23.454619ms CPU, 14.97s total GPU, 15.02s total wall, 639x 
Pass: Batch: 23.405287ms GPU, 14.96s total GPU, 14.96s total wall, 639x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.070773ms GPU, 8.095473ms CPU, 3.26s total GPU, 3.30s total wall, 404x 
Pass: Batch: 8.068993ms GPU, 3.26s total GPU, 3.26s total wall, 404x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.248897ms GPU, 8.274196ms CPU, 3.05s total GPU, 3.09s total wall, 370x 
Pass: Batch: 8.250493ms GPU, 3.05s total GPU, 3.05s total wall, 370x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.210321ms GPU, 10.235529ms CPU, 5.35s total GPU, 5.39s total wall, 524x 
Pass: Batch: 10.221530ms GPU, 5.36s total GPU, 5.36s total wall, 524x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.644874ms GPU, 10.670679ms CPU, 6.00s total GPU, 6.05s total wall, 564x 
Pass: Batch: 10.635649ms GPU, 6.00s total GPU, 6.00s total wall, 564x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.720592ms GPU, 13.746072ms CPU, 13.23s total GPU, 13.31s total wall, 964x 
Pass: Batch: 13.705956ms GPU, 13.21s total GPU, 13.21s total wall, 964x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.897941ms GPU, 11.924508ms CPU, 7.95s total GPU, 8.00s total wall, 668x 
Pass: Batch: 11.891767ms GPU, 7.94s total GPU, 7.94s total wall, 668x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 69.981572ms GPU, 70.008165ms CPU, 15.05s total GPU, 15.06s total wall, 215x 
Pass: Batch: 69.907505ms GPU, 15.03s total GPU, 15.03s total wall, 215x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 35.338401ms GPU, 35.365912ms CPU, 14.98s total GPU, 15.02s total wall, 424x 
Pass: Batch: 35.311383ms GPU, 14.97s total GPU, 14.97s total wall, 424x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.403324ms GPU, 1.428153ms CPU, 0.63s total GPU, 0.67s total wall, 446x 
Pass: Batch: 1.421659ms GPU, 0.63s total GPU, 0.63s total wall, 446x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.408878ms GPU, 1.433426ms CPU, 0.94s total GPU, 1.01s total wall, 664x 
Pass: Batch: 1.417175ms GPU, 0.94s total GPU, 0.94s total wall, 664x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.470235ms GPU, 1.494538ms CPU, 1.09s total GPU, 1.17s total wall, 738x 
Pass: Batch: 1.483246ms GPU, 1.09s total GPU, 1.09s total wall, 738x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.468922ms GPU, 1.494307ms CPU, 0.72s total GPU, 0.77s total wall, 490x 
Pass: Batch: 1.481398ms GPU, 0.73s total GPU, 0.73s total wall, 490x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.319888ms GPU, 1.343425ms CPU, 0.44s total GPU, 0.48s total wall, 334x 
Pass: Batch: 1.322678ms GPU, 0.53s total GPU, 0.53s total wall, 398x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.334829ms GPU, 1.359246ms CPU, 0.46s total GPU, 0.50s total wall, 344x 
Pass: Batch: 1.332075ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.449246ms GPU, 1.473439ms CPU, 0.62s total GPU, 0.67s total wall, 428x 
Pass: Batch: 1.451943ms GPU, 0.62s total GPU, 0.62s total wall, 428x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.361287ms GPU, 1.386138ms CPU, 1.24s total GPU, 1.34s total wall, 910x 
Pass: Batch: 1.372000ms GPU, 1.25s total GPU, 1.25s total wall, 910x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.130705ms GPU, 1.155110ms CPU, 0.39s total GPU, 0.43s total wall, 346x 
Pass: Batch: 1.141278ms GPU, 0.53s total GPU, 0.53s total wall, 463x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.125136ms GPU, 1.149634ms CPU, 0.43s total GPU, 0.47s total wall, 382x 
Pass: Batch: 1.135317ms GPU, 0.53s total GPU, 0.53s total wall, 465x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.825833ms GPU, 1.850873ms CPU, 0.70s total GPU, 0.74s total wall, 384x 
Pass: Batch: 1.824768ms GPU, 0.70s total GPU, 0.70s total wall, 384x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.701031ms GPU, 1.724854ms CPU, 0.62s total GPU, 0.66s total wall, 366x 
Pass: Batch: 1.692697ms GPU, 0.62s total GPU, 0.62s total wall, 366x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.835605ms GPU, 3.860764ms CPU, 1.75s total GPU, 1.79s total wall, 456x 
Pass: Batch: 3.843573ms GPU, 1.75s total GPU, 1.75s total wall, 456x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.940331ms GPU, 3.965901ms CPU, 1.97s total GPU, 2.02s total wall, 500x 
Pass: Batch: 3.947051ms GPU, 1.97s total GPU, 1.97s total wall, 500x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.077879ms GPU, 4.101870ms CPU, 2.55s total GPU, 2.61s total wall, 626x 
Pass: Batch: 4.087798ms GPU, 2.56s total GPU, 2.56s total wall, 626x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.715757ms GPU, 2.740885ms CPU, 0.96s total GPU, 1.00s total wall, 354x 
Pass: Batch: 2.712411ms GPU, 0.96s total GPU, 0.96s total wall, 354x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.299979ms GPU, 2.324836ms CPU, 0.95s total GPU, 1.00s total wall, 414x 
Pass: Batch: 2.325340ms GPU, 0.96s total GPU, 0.96s total wall, 414x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.408637ms GPU, 3.433743ms CPU, 1.12s total GPU, 1.15s total wall, 328x 
Pass: Batch: 3.403420ms GPU, 1.12s total GPU, 1.12s total wall, 328x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.458415ms GPU, 3.484165ms CPU, 1.39s total GPU, 1.43s total wall, 402x 
Pass: Batch: 3.457100ms GPU, 1.39s total GPU, 1.39s total wall, 402x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.042367ms GPU, 4.067135ms CPU, 1.32s total GPU, 1.35s total wall, 326x 
Pass: Batch: 4.044260ms GPU, 1.32s total GPU, 1.32s total wall, 326x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.533540ms GPU, 0.558709ms CPU, 0.23s total GPU, 0.28s total wall, 440x 
Pass: Batch: 0.531444ms GPU, 0.52s total GPU, 0.52s total wall, 975x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.998250ms GPU, 1.022795ms CPU, 0.38s total GPU, 0.42s total wall, 380x 
Pass: Batch: 0.996319ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.112757ms GPU, 1.136624ms CPU, 0.37s total GPU, 0.41s total wall, 332x 
Pass: Batch: 1.110585ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.870475ms GPU, 0.907240ms CPU, 0.34s total GPU, 0.39s total wall, 390x 
Pass: Batch: 0.868565ms GPU, 0.52s total GPU, 0.52s total wall, 601x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.006599ms GPU, 1.031163ms CPU, 0.54s total GPU, 0.59s total wall, 532x 
Pass: Batch: 1.004436ms GPU, 0.53s total GPU, 0.53s total wall, 532x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.937447ms GPU, 0.961246ms CPU, 0.30s total GPU, 0.34s total wall, 322x 
Pass: Batch: 0.935535ms GPU, 0.52s total GPU, 0.52s total wall, 559x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.089793ms GPU, 1.113422ms CPU, 0.51s total GPU, 0.57s total wall, 472x 
Pass: Batch: 1.087663ms GPU, 0.52s total GPU, 0.52s total wall, 480x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.153744ms GPU, 1.177967ms CPU, 0.37s total GPU, 0.41s total wall, 322x 
Pass: Batch: 1.151608ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.302880ms GPU, 1.327756ms CPU, 0.48s total GPU, 0.52s total wall, 366x 
Pass: Batch: 1.300674ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.471990ms GPU, 1.496593ms CPU, 0.60s total GPU, 0.65s total wall, 410x 
Pass: Batch: 1.470092ms GPU, 0.60s total GPU, 0.60s total wall, 410x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.687545ms GPU, 1.714151ms CPU, 0.74s total GPU, 0.79s total wall, 438x 
Pass: Batch: 1.685869ms GPU, 0.74s total GPU, 0.74s total wall, 438x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.873198ms GPU, 0.904183ms CPU, 0.37s total GPU, 0.42s total wall, 422x 
Pass: Batch: 0.871426ms GPU, 0.52s total GPU, 0.52s total wall, 598x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.860678ms GPU, 0.894628ms CPU, 0.31s total GPU, 0.36s total wall, 362x 
Pass: Batch: 0.858456ms GPU, 0.52s total GPU, 0.52s total wall, 608x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.525374ms GPU, 1.550787ms CPU, 0.58s total GPU, 0.62s total wall, 378x 
Pass: Batch: 1.523579ms GPU, 0.58s total GPU, 0.58s total wall, 378x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.502436ms GPU, 2.527294ms CPU, 0.98s total GPU, 1.02s total wall, 392x 
Pass: Batch: 2.512285ms GPU, 0.98s total GPU, 0.98s total wall, 392x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.821583ms GPU, 2.845840ms CPU, 1.20s total GPU, 1.24s total wall, 424x 
Pass: Batch: 2.819717ms GPU, 1.20s total GPU, 1.20s total wall, 424x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.543932ms GPU, 2.568774ms CPU, 1.79s total GPU, 1.86s total wall, 702x 
Pass: Batch: 2.548046ms GPU, 1.79s total GPU, 1.79s total wall, 702x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.585287ms GPU, 1.609254ms CPU, 0.65s total GPU, 0.70s total wall, 412x 
Pass: Batch: 1.583157ms GPU, 0.65s total GPU, 0.65s total wall, 412x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.672118ms GPU, 1.695935ms CPU, 0.55s total GPU, 0.58s total wall, 328x 
Pass: Batch: 1.670360ms GPU, 0.55s total GPU, 0.55s total wall, 328x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.752181ms GPU, 2.776898ms CPU, 0.87s total GPU, 0.90s total wall, 316x 
Pass: Batch: 2.750329ms GPU, 0.87s total GPU, 0.87s total wall, 316x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 10.222703ms GPU, 10.247361ms CPU, 3.46s total GPU, 3.49s total wall, 338x 
Pass: Batch: 10.220649ms GPU, 3.45s total GPU, 3.45s total wall, 338x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 11.844516ms GPU, 11.869922ms CPU, 7.13s total GPU, 7.20s total wall, 602x 
Pass: Batch: 11.842871ms GPU, 7.13s total GPU, 7.13s total wall, 602x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.862475ms GPU, 2.892677ms CPU, 0.96s total GPU, 1.00s total wall, 336x 
Pass: Batch: 2.860464ms GPU, 0.96s total GPU, 0.96s total wall, 336x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.990346ms GPU, 3.015343ms CPU, 1.58s total GPU, 1.64s total wall, 530x 
Pass: Batch: 3.016308ms GPU, 1.60s total GPU, 1.60s total wall, 530x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 8.305110ms GPU, 8.330495ms CPU, 3.72s total GPU, 3.77s total wall, 448x 
Pass: Batch: 8.298914ms GPU, 3.72s total GPU, 3.72s total wall, 448x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.108828ms GPU, 5.133013ms CPU, 1.69s total GPU, 1.72s total wall, 330x 
Pass: Batch: 5.108393ms GPU, 1.69s total GPU, 1.69s total wall, 330x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.134751ms GPU, 2.159473ms CPU, 2.25s total GPU, 2.36s total wall, 1052x 
Pass: Batch: 2.152518ms GPU, 2.26s total GPU, 2.26s total wall, 1052x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.429898ms GPU, 2.455110ms CPU, 0.76s total GPU, 0.80s total wall, 314x 
Pass: Batch: 2.442547ms GPU, 0.77s total GPU, 0.77s total wall, 314x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.781636ms GPU, 2.807248ms CPU, 1.59s total GPU, 1.65s total wall, 572x 
Pass: Batch: 2.798214ms GPU, 1.60s total GPU, 1.60s total wall, 572x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.030222ms GPU, 3.055583ms CPU, 1.80s total GPU, 1.86s total wall, 594x 
Pass: Batch: 3.048381ms GPU, 1.81s total GPU, 1.81s total wall, 594x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.822529ms GPU, 3.846974ms CPU, 1.51s total GPU, 1.56s total wall, 396x 
Pass: Batch: 3.819670ms GPU, 1.51s total GPU, 1.51s total wall, 396x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.852912ms GPU, 3.879938ms CPU, 2.28s total GPU, 2.35s total wall, 592x 
Pass: Batch: 3.850591ms GPU, 2.28s total GPU, 2.28s total wall, 592x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 24.912681ms GPU, 24.939086ms CPU, 14.95s total GPU, 15.01s total wall, 600x 
Pass: Batch: 24.925282ms GPU, 14.96s total GPU, 14.96s total wall, 600x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 14.690014ms GPU, 14.715767ms CPU, 6.96s total GPU, 7.01s total wall, 474x 
Pass: Batch: 14.720523ms GPU, 6.98s total GPU, 6.98s total wall, 474x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.605097ms GPU, 1.629246ms CPU, 0.97s total GPU, 1.03s total wall, 604x 
Pass: Batch: 1.609293ms GPU, 0.97s total GPU, 0.97s total wall, 604x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.592769ms GPU, 1.617464ms CPU, 0.69s total GPU, 0.74s total wall, 436x 
Pass: Batch: 1.600124ms GPU, 0.70s total GPU, 0.70s total wall, 436x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.645630ms GPU, 1.670387ms CPU, 0.81s total GPU, 0.85s total wall, 490x 
Pass: Batch: 1.661678ms GPU, 0.81s total GPU, 0.81s total wall, 490x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.673670ms GPU, 2.698380ms CPU, 0.89s total GPU, 0.93s total wall, 334x 
Pass: Batch: 2.669473ms GPU, 0.89s total GPU, 0.89s total wall, 334x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.447334ms GPU, 1.471171ms CPU, 0.58s total GPU, 0.62s total wall, 402x 
Pass: Batch: 1.444917ms GPU, 0.58s total GPU, 0.58s total wall, 402x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.458614ms GPU, 1.482220ms CPU, 0.53s total GPU, 0.57s total wall, 366x 
Pass: Batch: 1.454561ms GPU, 0.53s total GPU, 0.53s total wall, 366x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.571712ms GPU, 1.596622ms CPU, 0.48s total GPU, 0.51s total wall, 304x 
Pass: Batch: 1.568344ms GPU, 0.52s total GPU, 0.52s total wall, 333x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.566450ms GPU, 2.591426ms CPU, 1.19s total GPU, 1.24s total wall, 464x 
Pass: Batch: 2.555716ms GPU, 1.19s total GPU, 1.19s total wall, 464x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.337388ms GPU, 3.362380ms CPU, 2.00s total GPU, 2.06s total wall, 598x 
Pass: Batch: 3.334822ms GPU, 1.99s total GPU, 1.99s total wall, 598x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.293596ms GPU, 3.318355ms CPU, 1.67s total GPU, 1.72s total wall, 506x 
Pass: Batch: 3.290923ms GPU, 1.67s total GPU, 1.67s total wall, 506x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.747344ms GPU, 3.771767ms CPU, 1.25s total GPU, 1.28s total wall, 334x 
Pass: Batch: 3.746528ms GPU, 1.25s total GPU, 1.25s total wall, 334x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.474710ms GPU, 3.498097ms CPU, 1.24s total GPU, 1.27s total wall, 356x 
Pass: Batch: 3.471254ms GPU, 1.24s total GPU, 1.24s total wall, 356x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.323790ms GPU, 3.348205ms CPU, 1.77s total GPU, 1.82s total wall, 532x 
Pass: Batch: 3.328810ms GPU, 1.77s total GPU, 1.77s total wall, 532x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.323603ms GPU, 3.348050ms CPU, 1.93s total GPU, 1.98s total wall, 580x 
Pass: Batch: 3.325878ms GPU, 1.93s total GPU, 1.93s total wall, 580x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.531398ms GPU, 3.555859ms CPU, 1.82s total GPU, 1.87s total wall, 516x 
Pass: Batch: 3.538053ms GPU, 1.83s total GPU, 1.83s total wall, 516x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.921254ms GPU, 2.945605ms CPU, 1.23s total GPU, 1.27s total wall, 420x 
Pass: Batch: 2.918573ms GPU, 1.23s total GPU, 1.23s total wall, 420x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.342589ms GPU, 3.366926ms CPU, 1.23s total GPU, 1.27s total wall, 368x 
Pass: Batch: 3.340992ms GPU, 1.23s total GPU, 1.23s total wall, 368x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.390643ms GPU, 3.418078ms CPU, 1.43s total GPU, 1.47s total wall, 422x 
Pass: Batch: 3.385630ms GPU, 1.43s total GPU, 1.43s total wall, 422x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.040924ms GPU, 5.066399ms CPU, 2.18s total GPU, 2.22s total wall, 432x 
Pass: Batch: 5.038341ms GPU, 2.18s total GPU, 2.18s total wall, 432x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.495995ms GPU, 4.521397ms CPU, 2.10s total GPU, 2.14s total wall, 466x 
Pass: Batch: 4.501950ms GPU, 2.10s total GPU, 2.10s total wall, 466x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.590345ms GPU, 0.617018ms CPU, 0.22s total GPU, 0.25s total wall, 368x 
Pass: Batch: 0.588664ms GPU, 0.52s total GPU, 0.52s total wall, 881x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.065176ms GPU, 1.089639ms CPU, 0.48s total GPU, 0.52s total wall, 446x 
Pass: Batch: 1.063423ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.168793ms GPU, 1.193462ms CPU, 0.38s total GPU, 0.42s total wall, 328x 
Pass: Batch: 1.166842ms GPU, 0.52s total GPU, 0.52s total wall, 447x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.846774ms GPU, 0.871325ms CPU, 0.32s total GPU, 0.35s total wall, 374x 
Pass: Batch: 0.853790ms GPU, 0.53s total GPU, 0.53s total wall, 615x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.174947ms GPU, 1.199523ms CPU, 0.39s total GPU, 0.43s total wall, 336x 
Pass: Batch: 1.172188ms GPU, 0.52s total GPU, 0.52s total wall, 445x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.220435ms GPU, 1.245143ms CPU, 0.53s total GPU, 0.57s total wall, 434x 
Pass: Batch: 1.219230ms GPU, 0.53s total GPU, 0.53s total wall, 434x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.494111ms GPU, 1.518427ms CPU, 0.63s total GPU, 0.67s total wall, 424x 
Pass: Batch: 1.492139ms GPU, 0.63s total GPU, 0.63s total wall, 424x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.432697ms GPU, 1.457555ms CPU, 0.48s total GPU, 0.51s total wall, 332x 
Pass: Batch: 1.431282ms GPU, 0.52s total GPU, 0.52s total wall, 365x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.702896ms GPU, 1.727768ms CPU, 0.85s total GPU, 0.90s total wall, 502x 
Pass: Batch: 1.700941ms GPU, 0.85s total GPU, 0.85s total wall, 502x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.106694ms GPU, 2.131180ms CPU, 0.67s total GPU, 0.70s total wall, 316x 
Pass: Batch: 2.105292ms GPU, 0.67s total GPU, 0.67s total wall, 316x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.322557ms GPU, 2.347160ms CPU, 0.92s total GPU, 0.96s total wall, 396x 
Pass: Batch: 2.320834ms GPU, 0.92s total GPU, 0.92s total wall, 396x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.523581ms GPU, 2.548235ms CPU, 1.64s total GPU, 1.70s total wall, 650x 
Pass: Batch: 2.514445ms GPU, 1.63s total GPU, 1.63s total wall, 650x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.435313ms GPU, 2.459718ms CPU, 0.88s total GPU, 0.92s total wall, 362x 
Pass: Batch: 2.414296ms GPU, 0.87s total GPU, 0.87s total wall, 362x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.686765ms GPU, 1.710643ms CPU, 0.93s total GPU, 0.98s total wall, 550x 
Pass: Batch: 1.687494ms GPU, 0.93s total GPU, 0.93s total wall, 550x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.855176ms GPU, 3.879869ms CPU, 1.99s total GPU, 2.04s total wall, 516x 
Pass: Batch: 3.853633ms GPU, 1.99s total GPU, 1.99s total wall, 516x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.201310ms GPU, 4.225594ms CPU, 2.18s total GPU, 2.23s total wall, 518x 
Pass: Batch: 4.172409ms GPU, 2.16s total GPU, 2.16s total wall, 518x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.481675ms GPU, 2.507386ms CPU, 0.80s total GPU, 0.84s total wall, 324x 
Pass: Batch: 2.485767ms GPU, 0.81s total GPU, 0.81s total wall, 324x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.547204ms GPU, 7.573913ms CPU, 4.94s total GPU, 5.00s total wall, 654x 
Pass: Batch: 7.533870ms GPU, 4.93s total GPU, 4.93s total wall, 654x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.042032ms GPU, 9.067213ms CPU, 4.07s total GPU, 4.11s total wall, 450x 
Pass: Batch: 9.040821ms GPU, 4.07s total GPU, 4.07s total wall, 450x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.250722ms GPU, 6.275630ms CPU, 2.80s total GPU, 2.84s total wall, 448x 
Pass: Batch: 6.237975ms GPU, 2.79s total GPU, 2.79s total wall, 448x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 32.166305ms GPU, 32.192390ms CPU, 14.96s total GPU, 15.00s total wall, 465x 
Pass: Batch: 32.168503ms GPU, 14.96s total GPU, 14.96s total wall, 465x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 31.948820ms GPU, 31.976090ms CPU, 14.95s total GPU, 15.00s total wall, 468x 
Pass: Batch: 31.947808ms GPU, 14.95s total GPU, 14.95s total wall, 468x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 14.513037ms GPU, 14.538904ms CPU, 8.19s total GPU, 8.24s total wall, 564x 
Pass: Batch: 14.508456ms GPU, 8.18s total GPU, 8.18s total wall, 564x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.970178ms GPU, 5.995457ms CPU, 4.29s total GPU, 4.36s total wall, 718x 
Pass: Batch: 5.984341ms GPU, 4.30s total GPU, 4.30s total wall, 718x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.501219ms GPU, 15.529325ms CPU, 6.17s total GPU, 6.21s total wall, 398x 
Pass: Batch: 15.494339ms GPU, 6.17s total GPU, 6.17s total wall, 398x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 21.301293ms GPU, 21.328059ms CPU, 11.97s total GPU, 12.03s total wall, 562x 
Pass: Batch: 21.295574ms GPU, 11.97s total GPU, 11.97s total wall, 562x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.625621ms GPU, 7.650312ms CPU, 3.52s total GPU, 3.57s total wall, 462x 
Pass: Batch: 7.683356ms GPU, 3.55s total GPU, 3.55s total wall, 462x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.925141ms GPU, 7.950000ms CPU, 2.95s total GPU, 2.99s total wall, 372x 
Pass: Batch: 7.923555ms GPU, 2.95s total GPU, 2.95s total wall, 372x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.698115ms GPU, 9.722331ms CPU, 4.31s total GPU, 4.35s total wall, 444x 
Pass: Batch: 9.693917ms GPU, 4.30s total GPU, 4.30s total wall, 444x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.821546ms GPU, 9.847786ms CPU, 3.85s total GPU, 3.89s total wall, 392x 
Pass: Batch: 9.817485ms GPU, 3.85s total GPU, 3.85s total wall, 392x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.747516ms GPU, 10.773018ms CPU, 5.57s total GPU, 5.62s total wall, 518x 
Pass: Batch: 10.779294ms GPU, 5.58s total GPU, 5.58s total wall, 518x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.959302ms GPU, 10.984708ms CPU, 4.60s total GPU, 4.64s total wall, 420x 
Pass: Batch: 10.951495ms GPU, 4.60s total GPU, 4.60s total wall, 420x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 50.301744ms GPU, 50.329538ms CPU, 14.99s total GPU, 15.02s total wall, 298x 
Pass: Batch: 50.276021ms GPU, 14.98s total GPU, 14.98s total wall, 298x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 25.884404ms GPU, 25.910878ms CPU, 14.96s total GPU, 15.01s total wall, 578x 
Pass: Batch: 25.895330ms GPU, 14.97s total GPU, 14.97s total wall, 578x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.568629ms GPU, 2.593751ms CPU, 1.76s total GPU, 1.81s total wall, 684x 
Pass: Batch: 2.566039ms GPU, 1.76s total GPU, 1.76s total wall, 684x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.654811ms GPU, 2.679752ms CPU, 1.31s total GPU, 1.34s total wall, 492x 
Pass: Batch: 2.664852ms GPU, 1.31s total GPU, 1.31s total wall, 492x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.724239ms GPU, 2.748753ms CPU, 1.85s total GPU, 1.90s total wall, 678x 
Pass: Batch: 2.733054ms GPU, 1.85s total GPU, 1.85s total wall, 678x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.158128ms GPU, 3.183303ms CPU, 1.60s total GPU, 1.64s total wall, 506x 
Pass: Batch: 3.154529ms GPU, 1.60s total GPU, 1.60s total wall, 506x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.816044ms GPU, 1.840831ms CPU, 0.73s total GPU, 0.77s total wall, 404x 
Pass: Batch: 1.815111ms GPU, 0.73s total GPU, 0.73s total wall, 404x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.917507ms GPU, 1.942303ms CPU, 0.66s total GPU, 0.69s total wall, 344x 
Pass: Batch: 1.919550ms GPU, 0.66s total GPU, 0.66s total wall, 344x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.883768ms GPU, 1.914041ms CPU, 0.83s total GPU, 0.88s total wall, 442x 
Pass: Batch: 1.894782ms GPU, 0.84s total GPU, 0.84s total wall, 442x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.083798ms GPU, 2.108481ms CPU, 0.79s total GPU, 0.82s total wall, 378x 
Pass: Batch: 2.081640ms GPU, 0.79s total GPU, 0.79s total wall, 378x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.044184ms GPU, 2.068969ms CPU, 0.88s total GPU, 0.93s total wall, 432x 
Pass: Batch: 2.042316ms GPU, 0.88s total GPU, 0.88s total wall, 432x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.822080ms GPU, 1.846505ms CPU, 1.01s total GPU, 1.07s total wall, 556x 
Pass: Batch: 1.823263ms GPU, 1.01s total GPU, 1.01s total wall, 556x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.438537ms GPU, 2.464002ms CPU, 0.94s total GPU, 0.97s total wall, 384x 
Pass: Batch: 2.436848ms GPU, 0.94s total GPU, 0.94s total wall, 384x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.677156ms GPU, 2.702294ms CPU, 1.66s total GPU, 1.72s total wall, 620x 
Pass: Batch: 2.700461ms GPU, 1.67s total GPU, 1.67s total wall, 620x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.877368ms GPU, 1.905431ms CPU, 0.75s total GPU, 0.79s total wall, 398x 
Pass: Batch: 1.885825ms GPU, 0.75s total GPU, 0.75s total wall, 398x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.207019ms GPU, 2.231840ms CPU, 0.79s total GPU, 0.83s total wall, 360x 
Pass: Batch: 2.206242ms GPU, 0.79s total GPU, 0.79s total wall, 360x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.870234ms GPU, 2.895745ms CPU, 1.82s total GPU, 1.87s total wall, 634x 
Pass: Batch: 2.884892ms GPU, 1.83s total GPU, 1.83s total wall, 634x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.374170ms GPU, 2.399588ms CPU, 1.17s total GPU, 1.21s total wall, 494x 
Pass: Batch: 2.384896ms GPU, 1.18s total GPU, 1.18s total wall, 494x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.540982ms GPU, 2.565561ms CPU, 1.67s total GPU, 1.72s total wall, 656x 
Pass: Batch: 2.556917ms GPU, 1.68s total GPU, 1.68s total wall, 656x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.044845ms GPU, 5.069364ms CPU, 2.49s total GPU, 2.54s total wall, 494x 
Pass: Batch: 5.044367ms GPU, 2.49s total GPU, 2.49s total wall, 494x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.524994ms GPU, 4.549404ms CPU, 3.30s total GPU, 3.38s total wall, 730x 
Pass: Batch: 4.522531ms GPU, 3.30s total GPU, 3.30s total wall, 730x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.493323ms GPU, 6.518043ms CPU, 5.19s total GPU, 5.26s total wall, 800x 
Pass: Batch: 6.506794ms GPU, 5.21s total GPU, 5.21s total wall, 800x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.380238ms GPU, 1.407295ms CPU, 0.44s total GPU, 0.48s total wall, 320x 
Pass: Batch: 1.379731ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.309067ms GPU, 1.332759ms CPU, 0.56s total GPU, 0.60s total wall, 426x 
Pass: Batch: 1.306684ms GPU, 0.56s total GPU, 0.56s total wall, 426x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.503886ms GPU, 1.530332ms CPU, 0.51s total GPU, 0.54s total wall, 336x 
Pass: Batch: 1.501834ms GPU, 0.52s total GPU, 0.52s total wall, 348x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.259985ms GPU, 1.284245ms CPU, 0.50s total GPU, 0.55s total wall, 400x 
Pass: Batch: 1.258097ms GPU, 0.52s total GPU, 0.52s total wall, 416x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.383057ms GPU, 1.409965ms CPU, 0.56s total GPU, 0.60s total wall, 402x 
Pass: Batch: 1.380477ms GPU, 0.55s total GPU, 0.56s total wall, 402x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.393812ms GPU, 1.417311ms CPU, 0.68s total GPU, 0.73s total wall, 486x 
Pass: Batch: 1.392082ms GPU, 0.68s total GPU, 0.68s total wall, 486x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.613189ms GPU, 1.638734ms CPU, 0.54s total GPU, 0.57s total wall, 332x 
Pass: Batch: 1.611372ms GPU, 0.53s total GPU, 0.54s total wall, 332x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.556469ms GPU, 1.582844ms CPU, 0.78s total GPU, 0.84s total wall, 504x 
Pass: Batch: 1.554115ms GPU, 0.78s total GPU, 0.78s total wall, 504x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.794553ms GPU, 1.818922ms CPU, 0.63s total GPU, 0.67s total wall, 352x 
Pass: Batch: 1.792996ms GPU, 0.63s total GPU, 0.63s total wall, 352x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.621688ms GPU, 1.646341ms CPU, 0.98s total GPU, 1.05s total wall, 604x 
Pass: Batch: 1.637486ms GPU, 0.99s total GPU, 0.99s total wall, 604x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.825727ms GPU, 1.851174ms CPU, 0.64s total GPU, 0.68s total wall, 352x 
Pass: Batch: 1.849556ms GPU, 0.65s total GPU, 0.65s total wall, 352x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.311632ms GPU, 1.336431ms CPU, 0.67s total GPU, 0.71s total wall, 510x 
Pass: Batch: 1.311109ms GPU, 0.67s total GPU, 0.67s total wall, 510x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.304211ms GPU, 2.329092ms CPU, 1.43s total GPU, 1.49s total wall, 620x 
Pass: Batch: 2.320582ms GPU, 1.44s total GPU, 1.44s total wall, 620x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.740993ms GPU, 2.765992ms CPU, 1.26s total GPU, 1.30s total wall, 458x 
Pass: Batch: 2.744072ms GPU, 1.26s total GPU, 1.26s total wall, 458x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.138178ms GPU, 4.163946ms CPU, 1.56s total GPU, 1.59s total wall, 376x 
Pass: Batch: 4.139550ms GPU, 1.56s total GPU, 1.56s total wall, 376x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.759763ms GPU, 4.784792ms CPU, 3.22s total GPU, 3.27s total wall, 676x 
Pass: Batch: 4.768132ms GPU, 3.22s total GPU, 3.22s total wall, 676x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.562774ms GPU, 4.587907ms CPU, 1.70s total GPU, 1.73s total wall, 372x 
Pass: Batch: 4.555135ms GPU, 1.69s total GPU, 1.69s total wall, 372x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.909265ms GPU, 2.936312ms CPU, 1.57s total GPU, 1.61s total wall, 538x 
Pass: Batch: 2.918982ms GPU, 1.57s total GPU, 1.57s total wall, 538x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.082254ms GPU, 3.107296ms CPU, 1.64s total GPU, 1.68s total wall, 532x 
Pass: Batch: 3.100986ms GPU, 1.65s total GPU, 1.65s total wall, 532x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.487155ms GPU, 2.512052ms CPU, 1.98s total GPU, 2.06s total wall, 798x 
Pass: Batch: 2.501763ms GPU, 2.00s total GPU, 2.00s total wall, 798x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.895977ms GPU, 3.921373ms CPU, 1.55s total GPU, 1.59s total wall, 398x 
Pass: Batch: 3.884295ms GPU, 1.55s total GPU, 1.55s total wall, 398x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.557494ms GPU, 3.582254ms CPU, 1.56s total GPU, 1.61s total wall, 438x 
Pass: Batch: 3.552699ms GPU, 1.56s total GPU, 1.56s total wall, 438x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.284572ms GPU, 3.309128ms CPU, 1.85s total GPU, 1.89s total wall, 562x 
Pass: Batch: 3.302686ms GPU, 1.86s total GPU, 1.86s total wall, 562x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.835928ms GPU, 3.862412ms CPU, 1.43s total GPU, 1.47s total wall, 372x 
Pass: Batch: 3.828765ms GPU, 1.42s total GPU, 1.42s total wall, 372x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.251468ms GPU, 8.276424ms CPU, 5.26s total GPU, 5.32s total wall, 638x 
Pass: Batch: 8.246293ms GPU, 5.26s total GPU, 5.26s total wall, 638x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.319864ms GPU, 4.345040ms CPU, 2.06s total GPU, 2.11s total wall, 478x 
Pass: Batch: 4.316873ms GPU, 2.06s total GPU, 2.06s total wall, 478x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.210461ms GPU, 2.236656ms CPU, 1.47s total GPU, 1.55s total wall, 666x 
Pass: Batch: 2.226282ms GPU, 1.48s total GPU, 1.48s total wall, 666x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.504288ms GPU, 2.529480ms CPU, 1.46s total GPU, 1.53s total wall, 584x 
Pass: Batch: 2.515906ms GPU, 1.47s total GPU, 1.47s total wall, 584x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.891789ms GPU, 2.916829ms CPU, 1.74s total GPU, 1.81s total wall, 602x 
Pass: Batch: 2.910946ms GPU, 1.75s total GPU, 1.75s total wall, 602x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.164179ms GPU, 3.189251ms CPU, 1.49s total GPU, 1.54s total wall, 472x 
Pass: Batch: 3.170315ms GPU, 1.50s total GPU, 1.50s total wall, 472x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.109652ms GPU, 4.134720ms CPU, 1.64s total GPU, 1.67s total wall, 398x 
Pass: Batch: 4.105044ms GPU, 1.63s total GPU, 1.63s total wall, 398x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.250985ms GPU, 4.276967ms CPU, 2.41s total GPU, 2.46s total wall, 568x 
Pass: Batch: 4.249138ms GPU, 2.41s total GPU, 2.41s total wall, 568x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 25.035563ms GPU, 25.061330ms CPU, 12.67s total GPU, 12.72s total wall, 506x 
Pass: Batch: 25.035470ms GPU, 12.67s total GPU, 12.67s total wall, 506x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.159804ms GPU, 15.185732ms CPU, 8.91s total GPU, 8.97s total wall, 588x 
Pass: Batch: 15.199916ms GPU, 8.94s total GPU, 8.94s total wall, 588x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.362570ms GPU, 3.387196ms CPU, 3.32s total GPU, 3.39s total wall, 986x 
Pass: Batch: 3.377707ms GPU, 3.33s total GPU, 3.33s total wall, 986x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.518906ms GPU, 3.543608ms CPU, 2.52s total GPU, 2.58s total wall, 716x 
Pass: Batch: 3.531539ms GPU, 2.53s total GPU, 2.53s total wall, 716x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.615089ms GPU, 3.639292ms CPU, 2.18s total GPU, 2.23s total wall, 604x 
Pass: Batch: 3.639160ms GPU, 2.20s total GPU, 2.20s total wall, 604x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.716359ms GPU, 5.741200ms CPU, 3.96s total GPU, 4.01s total wall, 692x 
Pass: Batch: 5.702316ms GPU, 3.95s total GPU, 3.95s total wall, 692x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.939481ms GPU, 1.964597ms CPU, 0.80s total GPU, 0.84s total wall, 412x 
Pass: Batch: 1.941101ms GPU, 0.80s total GPU, 0.80s total wall, 412x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.089080ms GPU, 2.113707ms CPU, 1.22s total GPU, 1.28s total wall, 586x 
Pass: Batch: 2.087558ms GPU, 1.22s total GPU, 1.22s total wall, 586x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.047877ms GPU, 2.072992ms CPU, 0.72s total GPU, 0.76s total wall, 352x 
Pass: Batch: 2.045553ms GPU, 0.72s total GPU, 0.72s total wall, 352x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.480539ms GPU, 2.504901ms CPU, 0.99s total GPU, 1.02s total wall, 398x 
Pass: Batch: 2.473104ms GPU, 0.98s total GPU, 0.98s total wall, 398x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.353468ms GPU, 2.377926ms CPU, 1.12s total GPU, 1.16s total wall, 476x 
Pass: Batch: 2.368673ms GPU, 1.13s total GPU, 1.13s total wall, 476x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.301626ms GPU, 2.325994ms CPU, 1.16s total GPU, 1.20s total wall, 502x 
Pass: Batch: 2.299055ms GPU, 1.15s total GPU, 1.15s total wall, 502x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.943081ms GPU, 2.967758ms CPU, 1.51s total GPU, 1.55s total wall, 514x 
Pass: Batch: 2.936280ms GPU, 1.51s total GPU, 1.51s total wall, 514x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.293608ms GPU, 3.318302ms CPU, 2.49s total GPU, 2.55s total wall, 756x 
Pass: Batch: 3.288267ms GPU, 2.49s total GPU, 2.49s total wall, 756x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.232874ms GPU, 2.258474ms CPU, 1.19s total GPU, 1.24s total wall, 532x 
Pass: Batch: 2.229968ms GPU, 1.19s total GPU, 1.19s total wall, 532x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.276712ms GPU, 2.301197ms CPU, 1.35s total GPU, 1.41s total wall, 594x 
Pass: Batch: 2.273182ms GPU, 1.35s total GPU, 1.35s total wall, 594x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.124871ms GPU, 3.149375ms CPU, 2.07s total GPU, 2.13s total wall, 664x 
Pass: Batch: 3.120803ms GPU, 2.07s total GPU, 2.07s total wall, 664x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.729356ms GPU, 2.754038ms CPU, 1.60s total GPU, 1.66s total wall, 588x 
Pass: Batch: 2.726590ms GPU, 1.60s total GPU, 1.60s total wall, 588x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.887619ms GPU, 2.915546ms CPU, 1.40s total GPU, 1.44s total wall, 484x 
Pass: Batch: 2.883584ms GPU, 1.40s total GPU, 1.40s total wall, 484x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.207311ms GPU, 5.231720ms CPU, 2.24s total GPU, 2.28s total wall, 430x 
Pass: Batch: 5.204523ms GPU, 2.24s total GPU, 2.24s total wall, 430x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.661327ms GPU, 5.686596ms CPU, 3.33s total GPU, 3.39s total wall, 588x 
Pass: Batch: 5.658576ms GPU, 3.33s total GPU, 3.33s total wall, 588x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.422002ms GPU, 8.446891ms CPU, 6.57s total GPU, 6.63s total wall, 780x 
Pass: Batch: 8.412751ms GPU, 6.56s total GPU, 6.56s total wall, 780x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.470390ms GPU, 1.493839ms CPU, 0.69s total GPU, 0.74s total wall, 470x 
Pass: Batch: 1.471065ms GPU, 0.69s total GPU, 0.69s total wall, 470x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.347432ms GPU, 1.372314ms CPU, 0.60s total GPU, 0.65s total wall, 448x 
Pass: Batch: 1.359506ms GPU, 0.61s total GPU, 0.61s total wall, 448x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.565421ms GPU, 1.591079ms CPU, 0.61s total GPU, 0.65s total wall, 388x 
Pass: Batch: 1.563503ms GPU, 0.61s total GPU, 0.61s total wall, 388x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.351785ms GPU, 1.376414ms CPU, 0.48s total GPU, 0.52s total wall, 358x 
Pass: Batch: 1.346977ms GPU, 0.52s total GPU, 0.52s total wall, 388x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.564084ms GPU, 1.587338ms CPU, 0.54s total GPU, 0.58s total wall, 348x 
Pass: Batch: 1.562562ms GPU, 0.54s total GPU, 0.54s total wall, 348x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.576185ms GPU, 1.600917ms CPU, 0.91s total GPU, 0.97s total wall, 578x 
Pass: Batch: 1.574454ms GPU, 0.91s total GPU, 0.91s total wall, 578x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.795807ms GPU, 1.820278ms CPU, 0.70s total GPU, 0.74s total wall, 390x 
Pass: Batch: 1.793890ms GPU, 0.70s total GPU, 0.70s total wall, 390x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.750591ms GPU, 1.775647ms CPU, 0.56s total GPU, 0.59s total wall, 318x 
Pass: Batch: 1.748683ms GPU, 0.56s total GPU, 0.56s total wall, 318x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.983908ms GPU, 2.007565ms CPU, 0.81s total GPU, 0.85s total wall, 406x 
Pass: Batch: 1.982148ms GPU, 0.80s total GPU, 0.80s total wall, 406x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.240941ms GPU, 2.265360ms CPU, 1.26s total GPU, 1.31s total wall, 562x 
Pass: Batch: 2.239342ms GPU, 1.26s total GPU, 1.26s total wall, 562x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.452162ms GPU, 2.476627ms CPU, 0.91s total GPU, 0.94s total wall, 370x 
Pass: Batch: 2.451044ms GPU, 0.91s total GPU, 0.91s total wall, 370x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.499980ms GPU, 3.524341ms CPU, 1.36s total GPU, 1.39s total wall, 388x 
Pass: Batch: 3.492809ms GPU, 1.36s total GPU, 1.36s total wall, 388x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.657789ms GPU, 2.682679ms CPU, 1.07s total GPU, 1.11s total wall, 402x 
Pass: Batch: 2.660000ms GPU, 1.07s total GPU, 1.07s total wall, 402x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.295498ms GPU, 3.319443ms CPU, 1.89s total GPU, 1.94s total wall, 572x 
Pass: Batch: 3.293307ms GPU, 1.88s total GPU, 1.88s total wall, 572x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.634575ms GPU, 4.659563ms CPU, 2.88s total GPU, 2.94s total wall, 622x 
Pass: Batch: 4.644820ms GPU, 2.89s total GPU, 2.89s total wall, 622x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.132013ms GPU, 5.157003ms CPU, 3.13s total GPU, 3.18s total wall, 610x 
Pass: Batch: 5.138343ms GPU, 3.13s total GPU, 3.13s total wall, 610x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.143706ms GPU, 4.168660ms CPU, 1.77s total GPU, 1.80s total wall, 426x 
Pass: Batch: 4.145842ms GPU, 1.77s total GPU, 1.77s total wall, 426x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.916801ms GPU, 5.940849ms CPU, 5.16s total GPU, 5.23s total wall, 872x 
Pass: Batch: 5.911434ms GPU, 5.15s total GPU, 5.15s total wall, 872x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.583725ms GPU, 6.608785ms CPU, 5.17s total GPU, 5.24s total wall, 786x 
Pass: Batch: 6.555220ms GPU, 5.15s total GPU, 5.15s total wall, 786x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.487309ms GPU, 9.512606ms CPU, 4.78s total GPU, 4.83s total wall, 504x 
Pass: Batch: 9.483671ms GPU, 4.78s total GPU, 4.78s total wall, 504x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.078679ms GPU, 7.105124ms CPU, 3.40s total GPU, 3.45s total wall, 480x 
Pass: Batch: 7.074878ms GPU, 3.40s total GPU, 3.40s total wall, 480x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.047256ms GPU, 6.072256ms CPU, 2.09s total GPU, 2.13s total wall, 346x 
Pass: Batch: 6.047262ms GPU, 2.09s total GPU, 2.09s total wall, 346x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.576261ms GPU, 7.601167ms CPU, 5.27s total GPU, 5.33s total wall, 696x 
Pass: Batch: 7.555275ms GPU, 5.26s total GPU, 5.26s total wall, 696x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.499967ms GPU, 7.524274ms CPU, 4.08s total GPU, 4.13s total wall, 544x 
Pass: Batch: 7.495308ms GPU, 4.08s total GPU, 4.08s total wall, 544x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 19.275484ms GPU, 19.300275ms CPU, 12.80s total GPU, 12.85s total wall, 664x 
Pass: Batch: 19.267740ms GPU, 12.79s total GPU, 12.79s total wall, 664x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 23.451611ms GPU, 23.476743ms CPU, 14.96s total GPU, 15.01s total wall, 638x 
Pass: Batch: 23.426030ms GPU, 14.95s total GPU, 14.95s total wall, 638x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.052365ms GPU, 8.077500ms CPU, 3.98s total GPU, 4.03s total wall, 494x 
Pass: Batch: 8.050893ms GPU, 3.98s total GPU, 3.98s total wall, 494x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.246801ms GPU, 8.272050ms CPU, 3.03s total GPU, 3.07s total wall, 368x 
Pass: Batch: 8.303187ms GPU, 3.06s total GPU, 3.06s total wall, 368x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.282037ms GPU, 10.307989ms CPU, 8.10s total GPU, 8.17s total wall, 788x 
Pass: Batch: 10.274688ms GPU, 8.10s total GPU, 8.10s total wall, 788x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.727327ms GPU, 10.752858ms CPU, 8.05s total GPU, 8.11s total wall, 750x 
Pass: Batch: 10.624233ms GPU, 7.97s total GPU, 7.97s total wall, 750x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.842811ms GPU, 13.868044ms CPU, 13.34s total GPU, 13.42s total wall, 964x 
Pass: Batch: 13.832050ms GPU, 13.33s total GPU, 13.33s total wall, 964x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.962338ms GPU, 11.987869ms CPU, 10.69s total GPU, 10.77s total wall, 894x 
Pass: Batch: 11.954359ms GPU, 10.69s total GPU, 10.69s total wall, 894x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 70.057714ms GPU, 70.085859ms CPU, 14.99s total GPU, 15.01s total wall, 214x 
Pass: Batch: 70.032910ms GPU, 14.99s total GPU, 14.99s total wall, 214x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 35.645331ms GPU, 35.672578ms CPU, 14.97s total GPU, 15.01s total wall, 420x 
Pass: Batch: 35.619351ms GPU, 14.96s total GPU, 14.96s total wall, 420x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|             SoftFloat | 805306368 |    504x |   2.198 ms | 0.30% |   2.174 ms | 0.25% | 370.386G |    504x |   2.175 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 603979776 |    444x | 531.131 us | 0.78% | 506.553 us | 0.13% |   1.192T |   1027x | 509.517 us |       finite |
|  CCCL_fp64emu_unp_mid | 805306368 |    394x |   1.217 ms | 0.62% |   1.193 ms | 0.55% | 675.206G |    440x |   1.188 ms | rel 4.54e-15 |
|      CCCL_fp64emu_mid | 805306368 |    690x |   1.504 ms | 0.38% |   1.479 ms | 0.04% | 544.592G |    690x |   1.477 ms | rel 4.11e-15 |
|             BFP64_58b | 805306368 |    308x | 103.394 us | 8.93% |  77.712 us | 0.46% |  10.363T |  19272x |  75.418 us |       finite |
|           uFP64_Exact | 805306368 |    456x |   1.009 ms | 0.50% | 984.528 us | 0.13% | 817.962G |    531x | 996.819 us |        0 ULP |
|      CCCL_fp32mp2_mid | 805306368 |    442x | 255.488 us | 2.90% | 231.092 us | 2.04% |   3.485T |   2274x | 229.322 us | rel 8.22e-15 |
|           Native_FP64 | 805306368 |    358x |   1.390 ms | 0.77% |   1.365 ms | 0.43% | 590.125G |    385x |   1.358 ms |        0 ULP |
|              TF72_72b | 805306368 |    658x | 914.004 us | 1.21% | 883.873 us | 1.02% | 911.111G |    658x | 918.685 us | rel 4.54e-15 |
|              DF64_48b | 805306368 |    720x | 435.504 us | 2.37% | 410.423 us | 1.83% |   1.962T |   1285x | 417.435 us | rel 2.57e-14 |
|             uFP64_61b | 805306368 |    418x | 808.609 us | 1.67% | 784.117 us | 1.64% |   1.027T |    671x | 775.817 us | rel 4.54e-15 |
|        uFP64_DualPipe | 805306368 |    352x | 607.897 us | 0.73% | 583.475 us | 0.11% |   1.380T |    893x | 581.874 us |       finite |
| CCCL_fp64emu_unp_high | 805306368 |    364x |   1.684 ms | 0.49% |   1.658 ms | 0.04% | 485.803G |    364x |   1.656 ms | rel 4.54e-15 |
|    uFP64_Exact_Native | 805306368 |    392x |   1.021 ms | 0.38% | 997.400 us | 0.07% | 807.406G |    525x |   1.010 ms |        0 ULP |
|     CCCL_fp64emu_high | 805306368 |    336x |   2.457 ms | 0.57% |   2.431 ms | 0.50% | 331.214G |    336x |   2.426 ms |        0 ULP |
|          Mesa_float64 | 805306368 |    524x |   2.680 ms | 0.26% |   2.656 ms | 0.20% | 303.198G |    524x |   2.652 ms |        0 ULP |

## bench_mul

### [0] NVIDIA GeForce RTX 4090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|  uFP64_Exact_DualPipe |  603979776 |    302x | 460.462 us | 1.84% | 434.579 us | 0.13% |   1.390T |   1198x | 438.899 us |       finite |
|         TF64_Anchored |  805306368 |    736x | 549.943 us | 0.82% | 525.774 us | 0.48% |   1.532T |    990x | 530.561 us | rel 1.33e-15 |
|           uFP64_Exact |  805306368 |    594x | 883.501 us | 1.89% | 853.971 us | 0.95% | 943.014G |    615x | 858.963 us |        0 ULP |
|             SoftFloat |  805306368 |    884x |   1.883 ms | 0.88% |   1.856 ms | 0.70% | 433.855G |    884x |   1.867 ms |        0 ULP |
|           Native_FP64 |  805306368 |    368x |   1.390 ms | 0.77% |   1.365 ms | 0.61% | 589.950G |    385x |   1.358 ms |        0 ULP |
|         TF64_DualPipe |  528482304 |    526x | 300.732 us | 1.34% | 276.538 us | 0.34% |   1.911T |   1874x | 281.739 us |       finite |
|              TF72_72b |  805306368 |    416x |   1.067 ms | 1.68% |   1.043 ms | 1.67% | 772.424G |    498x |   1.051 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid |  805306368 |    452x | 189.876 us | 3.31% | 165.829 us | 2.40% |   4.856T |   3168x | 167.495 us | rel 1.18e-13 |
|             BFP64_58b |  805306368 |    570x | 333.196 us | 2.77% | 307.891 us | 1.92% |   2.616T |   1707x | 309.562 us |       finite |
|        uFP64_DualPipe |  805306368 |    490x | 384.928 us | 1.76% | 360.794 us | 1.25% |   2.232T |   1451x | 359.239 us |       finite |
|     CCCL_fp64emu_high |  805306368 |    388x |   2.016 ms | 0.52% |   1.992 ms | 0.39% | 404.346G |    388x |   1.987 ms |        0 ULP |
| CCCL_fp64emu_unp_high |  805306368 |    342x | 903.750 us | 0.95% | 875.695 us | 0.08% | 919.619G |    600x | 885.132 us | rel 1.33e-15 |
|          Mesa_float64 |  805306368 |    372x |   2.222 ms | 0.52% |   2.198 ms | 0.48% | 366.410G |    372x |   2.200 ms |        0 ULP |
|    uFP64_Exact_Native |  805306368 |    522x | 904.723 us | 1.54% | 864.754 us | 0.17% | 931.255G |    606x | 873.417 us |        0 ULP |
|              DF64_48b |  805306368 |    676x | 187.500 us | 1.20% | 163.992 us | 0.74% |   4.911T |   3153x | 163.426 us | rel 1.16e-13 |
|             uFP64_61b |  805306368 |    592x | 455.822 us | 1.86% | 430.062 us | 0.78% |   1.873T |   1215x | 430.235 us | rel 2.22e-15 |
|        BFP64_DualPipe | 1207959552 |    618x | 409.846 us | 2.87% | 380.081 us | 0.58% |   3.178T |   1370x | 376.376 us |       finite |
|      CCCL_fp64emu_mid |  805306368 |    526x | 823.214 us | 0.77% | 798.305 us | 0.20% |   1.009T |    653x | 809.200 us | rel 3.09e-14 |
|  CCCL_fp64emu_unp_mid |  805306368 |    588x | 461.728 us | 1.52% | 437.206 us | 1.01% |   1.842T |   1195x | 436.905 us | rel 1.78e-15 |

## bench_fma

### [0] NVIDIA GeForce RTX 4090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|--------|------------|-------|----------|---------|------------|--------------|
|          CCCL_fp32mp2_mid |  805306368 |    380x | 342.427 us |  2.72% | 316.433 us | 0.15% |   2.545T |   1636x | 324.924 us | rel 6.01e-14 |
|            uFP64_DualPipe | 1006632960 |    306x | 951.112 us |  1.12% | 926.334 us | 0.81% |   1.087T |    566x | 922.014 us |       finite |
|          CCCL_fp32mp2_low |  805306368 |    314x | 312.416 us |  0.23% | 289.061 us | 0.17% |   2.786T |   1790x | 294.585 us | rel 4.06e-13 |
|             DF64_Lazy_48b |  805306368 |    552x | 245.173 us |  5.10% | 216.363 us | 1.35% |   3.722T |   2401x | 218.640 us | rel 1.15e-04 |
|  CCCL_fp64emu_unp_mid_fma |  805306368 |    336x |   3.285 ms |  0.77% |   3.261 ms | 0.75% | 246.962G |    336x |   3.253 ms | rel 8.68e-16 |
|               uFP64_Exact |  805306368 |    404x |   1.666 ms |  0.21% |   1.641 ms | 0.06% | 490.617G |    404x |   1.662 ms |        0 ULP |
|            BFP64_DualPipe | 1811939328 |    472x | 633.349 us |  0.91% | 609.549 us | 0.77% |   2.973T |    858x | 611.205 us |       finite |
|     TriPipe_TC_BFP_Native | 2013265920 |    494x | 547.694 us |  0.66% | 523.828 us | 0.55% |   3.843T |    996x | 520.759 us |       finite |
|        uFP64_Exact_Native |  805306368 |    428x |   1.690 ms |  0.63% |   1.665 ms | 0.23% | 483.755G |    428x |   1.665 ms |        0 ULP |
|        BFP64_SplitAcc_58b |  805306368 |    710x | 325.220 us |  1.85% | 300.801 us | 0.38% |   2.677T |   1723x | 298.351 us |       finite |
|           Ozaki2_DualPipe | 1654652928 |    412x | 105.766 us |  1.74% |  82.363 us | 0.60% |  20.090T |  18354x |  80.232 us |       finite |
|          TF72_Kouya26_72b |  805306368 |    334x |   1.537 ms |  1.11% |   1.512 ms | 1.08% | 532.544G |    345x |   1.576 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  805306368 |    314x |   3.290 ms |  1.30% |   3.266 ms | 1.28% | 246.572G |    314x |   3.258 ms | rel 8.68e-16 |
|                 SoftFloat |  805306368 |    348x |   3.555 ms |  0.27% |   3.530 ms | 0.25% | 228.125G |    348x |   3.526 ms |        0 ULP |
|          DF64_Kouya26_48b |  805306368 |    508x | 390.327 us |  2.13% | 365.405 us | 1.40% |   2.204T |   1412x | 376.086 us | rel 6.59e-14 |
|  CCCL_fp64emu_unp_mid_mad |  805306368 |    352x |   1.702 ms |  1.77% |   1.678 ms | 1.76% | 479.978G |    352x |   1.666 ms | rel 8.68e-16 |
|                 uFP64_61b |  805306368 |    460x |   1.220 ms |  0.37% |   1.195 ms | 0.07% | 673.771G |    460x |   1.194 ms | rel 1.08e-15 |
|      uFP64_Exact_DualPipe |  805306368 |    564x | 859.958 us | 11.22% | 831.339 us | 0.71% | 968.685G |    625x | 839.595 us |       finite |
|               Native_FP64 |  805306368 |    370x |   1.391 ms |  0.94% |   1.367 ms | 0.87% | 589.108G |    384x |   1.361 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad |  805306368 |    464x |   2.979 ms |  0.40% |   2.953 ms | 0.16% | 272.693G |    464x |   2.954 ms | rel 6.51e-16 |
|             Ozaki2_CRT_S8 | 3221225472 |    384x | 173.019 us |  3.63% | 148.423 us | 0.25% |  21.703T |   3449x | 146.585 us |       finite |
|            TC_FP64_MMA_S8 |  805306368 |    342x | 171.317 us |  3.22% | 147.071 us | 0.32% |   5.476T |   3490x | 144.954 us |       finite |
|     CCCL_fp64emu_high_fma |  805306368 |    562x |   4.635 ms |  0.19% |   4.610 ms | 0.12% | 174.698G |    562x |   4.636 ms |        0 ULP |
|              DF64_Opt_48b |  805306368 |    422x | 360.385 us |  1.31% | 336.677 us | 0.39% |   2.392T |   1534x | 343.328 us | rel 8.89e-14 |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 4090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |            SoftFloat | 201326592 |    396x |   1.100 ms | 1.61% |   1.076 ms | 1.57% | 187.157G |    489x |   1.068 ms |        0 ULP |
|  sqrt |            SoftFloat | 201326592 |    400x | 852.463 us | 0.31% | 828.831 us | 0.07% | 242.904G |    632x | 830.080 us |        0 ULP |
|   div |      uFP64_Cubic_60b | 201326592 |    526x | 472.992 us | 1.30% | 449.468 us | 1.02% | 447.921G |   1170x | 449.126 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 201326592 |    664x | 310.993 us | 3.25% | 284.573 us | 0.65% | 707.468G |   1829x | 285.180 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 201326592 |    632x | 311.003 us | 2.10% | 286.738 us | 0.89% | 702.126G |   1822x | 285.887 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 201326592 |    318x | 115.977 us | 0.88% |  92.538 us | 0.52% |   2.176T |   5410x |  94.231 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 201326592 |    582x | 248.632 us | 2.75% | 225.176 us | 2.70% | 894.085G |   2336x | 219.025 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 201326592 |    426x | 236.341 us | 2.91% | 211.764 us | 0.21% | 950.713G |   2435x | 211.798 us | rel 3.70e-15 |
|   div |    CCCL_fp64emu_high | 201326592 |    998x |   1.133 ms | 0.43% |   1.109 ms | 0.25% | 181.585G |    998x |   1.123 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 201326592 |    318x |   1.094 ms | 1.02% |   1.068 ms | 0.33% | 188.443G |    490x |   1.065 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 201326592 |    582x |   2.207 ms | 0.49% |   2.182 ms | 0.43% |  92.261G |    582x |   2.180 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 119537664 |    356x | 324.913 us | 2.71% | 299.125 us | 0.18% | 399.624G |   1736x | 306.992 us |       finite |
|   div |         DF64_Opt_48b | 201326592 |    548x | 118.578 us | 3.89% |  94.663 us | 1.82% |   2.127T |   5410x |  96.106 us | rel 1.19e-13 |
|  sqrt |         Mesa_float64 | 201326592 |    464x |   1.612 ms | 0.31% |   1.588 ms | 0.23% | 126.753G |    464x |   1.602 ms |        0 ULP |
|   div |       uFP64_DualPipe | 113246208 |    358x | 258.210 us | 2.14% | 233.916 us | 0.22% | 484.132G |   2205x | 233.825 us |       finite |
|   div | CCCL_fp64emu_unp_mid | 201326592 |    606x |   1.051 ms | 0.52% |   1.026 ms | 0.31% | 196.179G |    606x |   1.026 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 201326592 |    310x | 962.687 us | 0.54% | 938.730 us | 0.43% | 214.467G |    558x | 935.490 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 201326592 |    676x |   1.885 ms | 0.79% |   1.855 ms | 0.22% | 108.555G |    676x |   1.874 ms | rel 1.76e-16 |
|   div |          Native_FP64 | 201326592 |    326x |   2.577 ms | 0.81% |   2.551 ms | 0.76% |  78.924G |    326x |   2.542 ms |        0 ULP |
|  sqrt |          Native_FP64 | 201326592 |    322x |   2.579 ms | 0.27% |   2.552 ms | 0.02% |  78.878G |    322x |   2.551 ms |        0 ULP |
| rsqrt |          Native_FP64 | 201326592 |    424x |   1.671 ms | 0.34% |   1.647 ms | 0.03% | 122.247G |    424x |   1.646 ms |        0 ULP |
|   div |          uFP64_Exact | 201326592 |    452x | 584.933 us | 0.73% | 561.184 us | 0.19% | 358.753G |    929x | 569.357 us |        0 ULP |
|  sqrt |          uFP64_Exact | 201326592 |    370x | 420.051 us | 0.97% | 396.214 us | 0.14% | 508.126G |   1311x | 403.919 us |        0 ULP |
| rsqrt |          uFP64_Exact | 201326592 |    550x | 327.989 us | 1.76% | 303.829 us | 0.91% | 662.632G |   1718x | 303.005 us |        0 ULP |
|   div |   uFP64_Exact_Native | 201326592 |    532x | 597.379 us | 0.47% | 573.596 us | 0.07% | 350.990G |    908x | 578.075 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 201326592 |    414x | 420.268 us | 1.32% | 396.488 us | 0.87% | 507.775G |   1317x | 401.213 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 201326592 |    536x | 328.189 us | 1.78% | 303.869 us | 0.96% | 662.545G |   1713x | 303.492 us |        0 ULP |

## bench_math

### [0] NVIDIA GeForce RTX 4090

|      Op       | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |        Native_FP64 | 100663296 |    330x |   5.153 ms | 0.48% |   5.128 ms | 0.47% |  19.629G |    330x |   5.121 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 100663296 |    314x |   5.487 ms | 0.02% |   5.464 ms | 0.01% |  18.424G |    314x |   5.463 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 100663296 |    320x |   5.488 ms | 0.02% |   5.464 ms | 0.01% |  18.423G |    320x |   5.463 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 100663296 |    496x |   8.881 ms | 0.13% |   8.852 ms | 0.01% |  11.372G |    496x |   8.851 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 100663296 |    372x |   2.734 ms | 0.13% |   2.711 ms | 0.01% |  37.137G |    372x |   2.709 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 100663296 |    368x |   2.910 ms | 0.38% |   2.878 ms | 0.02% |  34.975G |    368x |   2.877 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 100663296 |    414x |   3.073 ms | 0.27% |   3.048 ms | 0.01% |  33.029G |    414x |   3.046 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 100663296 |    364x |   3.364 ms | 0.18% |   3.339 ms | 0.02% |  30.150G |    364x |   3.337 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 100663296 |    366x |   3.129 ms | 0.23% |   3.104 ms | 0.03% |  32.431G |    366x |   3.103 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 100663296 |    372x |   3.122 ms | 0.21% |   3.097 ms | 0.03% |  32.502G |    372x |   3.096 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 100663296 |    322x |   4.363 ms | 0.18% |   4.339 ms | 0.15% |  23.198G |    322x |   4.336 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 100663296 |    390x |   4.198 ms | 0.21% |   4.172 ms | 0.01% |  24.128G |    390x |   4.171 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 100663296 |    478x |   3.127 ms | 0.19% |   3.102 ms | 0.02% |  32.450G |    478x |   3.101 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 100663296 |    322x |   2.825 ms | 0.13% |   2.800 ms | 0.02% |  35.954G |    322x |   2.798 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 100663296 |    348x |   4.515 ms | 0.08% |   4.490 ms | 0.01% |  22.419G |    348x |   4.489 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 100663296 |    370x |   4.211 ms | 0.23% |   4.185 ms | 0.01% |  24.056G |    370x |   4.183 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 100663296 |    316x |   6.307 ms | 0.08% |   6.282 ms | 0.01% |  16.024G |    316x |   6.280 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 100663296 |    412x |   7.116 ms | 0.04% |   7.092 ms | 0.01% |  14.195G |    412x |   7.090 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 100663296 |    394x |   7.249 ms | 0.02% |   7.225 ms | 0.01% |  13.933G |    394x |   7.223 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 100663296 |    330x |  14.190 ms | 0.02% |  14.164 ms | 0.00% |   7.107G |    330x |  14.163 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 100663296 |    370x |  14.191 ms | 0.04% |  14.164 ms | 0.00% |   7.107G |    370x |  14.162 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 100663296 |    360x |   2.607 ms | 0.34% |   2.580 ms | 0.02% |  39.011G |    360x |   2.579 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 100663296 |    350x |   2.781 ms | 0.22% |   2.757 ms | 0.02% |  36.515G |    350x |   2.755 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 100663296 |    356x |   2.516 ms | 0.18% |   2.491 ms | 0.02% |  40.403G |    356x |   2.490 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 100663296 |    548x |   1.999 ms | 0.13% |   1.975 ms | 0.02% |  50.958G |    548x |   1.974 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 100663296 |    412x |   3.688 ms | 0.17% |   3.663 ms | 0.01% |  27.482G |    412x |   3.661 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 100663296 |    368x |   4.525 ms | 0.18% |   4.499 ms | 0.01% |  22.374G |    368x |   4.498 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 100663296 |    306x |   3.702 ms | 0.16% |   3.677 ms | 0.01% |  27.377G |    306x |   3.675 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 100663296 |    424x |   4.539 ms | 0.08% |   4.514 ms | 0.01% |  22.298G |    424x |   4.513 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 100663296 |    414x |   5.833 ms | 0.02% |   5.809 ms | 0.01% |  17.328G |    414x |   5.807 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 100663296 |    338x |   5.497 ms | 0.13% |   5.471 ms | 0.01% |  18.399G |    338x |   5.469 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 100663296 |    308x |   1.686 ms | 0.25% |   1.661 ms | 0.03% |  60.587G |    315x |   1.660 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 100663296 |    450x |   3.672 ms | 0.24% |   3.646 ms | 0.01% |  27.606G |    450x |   3.645 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 100663296 |    376x |   6.292 ms | 0.05% |   6.268 ms | 0.02% |  16.061G |    376x |   6.266 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 100663296 |    360x |  10.936 ms | 0.05% |  10.911 ms | 0.01% |   9.226G |    360x |  10.910 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 100663296 |    370x |   7.050 ms | 0.09% |   7.024 ms | 0.01% |  14.331G |    370x |   7.023 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 100663296 |    348x |   7.047 ms | 0.06% |   7.022 ms | 0.01% |  14.336G |    348x |   7.020 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 100663296 |    408x |   7.653 ms | 0.08% |   7.628 ms | 0.01% |  13.197G |    408x |   7.626 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 100663296 |    358x |  10.384 ms | 0.06% |  10.359 ms | 0.00% |   9.718G |    358x |  10.357 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 100663296 |    336x |   6.909 ms | 0.10% |   6.881 ms | 0.01% |  14.630G |    336x |   6.879 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 100663296 |    416x |   8.310 ms | 0.07% |   8.285 ms | 0.01% |  12.150G |    416x |   8.283 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 100663296 |    506x |   8.803 ms | 0.06% |   8.778 ms | 0.01% |  11.468G |    506x |   8.777 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 100663296 |    336x |  12.227 ms | 0.04% |  12.202 ms | 0.01% |   8.250G |    336x |  12.201 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 100663296 |    372x |   9.484 ms | 0.08% |   9.458 ms | 0.01% |  10.643G |    372x |   9.457 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 100663296 |    506x |  11.691 ms | 0.06% |  11.665 ms | 0.02% |   8.629G |    506x |  11.664 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 100663296 |    434x |   5.438 ms | 0.09% |   5.412 ms | 0.01% |  18.599G |    434x |   5.411 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 100663296 |    326x |   3.392 ms | 0.19% |   3.366 ms | 0.01% |  29.904G |    326x |   3.365 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 100663296 |    794x |   3.532 ms | 0.08% |   3.507 ms | 0.01% |  28.702G |    794x |   3.506 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 100663296 |    306x |   3.723 ms | 0.20% |   3.698 ms | 0.01% |  27.220G |    306x |   3.697 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 100663296 |    572x |   3.723 ms | 0.17% |   3.697 ms | 0.01% |  27.225G |    572x |   3.696 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 100663296 |    498x |  11.493 ms | 0.06% |  11.466 ms | 0.00% |   8.779G |    498x |  11.465 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 100663296 |    384x |  12.272 ms | 0.06% |  12.245 ms | 0.00% |   8.221G |    384x |  12.244 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 100663296 |    309x |  48.526 ms | 0.01% |  48.498 ms | 0.00% |   2.076G |    309x |  48.497 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 100663296 |    549x |  27.287 ms | 0.02% |  27.260 ms | 0.00% |   3.693G |    549x |  27.259 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 100663296 |    464x |   5.303 ms | 0.07% |   5.279 ms | 0.01% |  19.068G |    464x |   5.278 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 100663296 |    434x |   5.642 ms | 0.04% |   5.618 ms | 0.01% |  17.917G |    434x |   5.617 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 100663296 |    394x |   5.642 ms | 0.02% |   5.618 ms | 0.01% |  17.917G |    394x |   5.617 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 100663296 |    434x |   9.031 ms | 0.05% |   9.006 ms | 0.01% |  11.177G |    434x |   9.004 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 100663296 |    304x |   2.902 ms | 0.49% |   2.872 ms | 0.02% |  35.054G |    304x |   2.870 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 100663296 |    318x |   3.063 ms | 0.18% |   3.038 ms | 0.01% |  33.135G |    318x |   3.036 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 100663296 |    462x |   3.231 ms | 0.15% |   3.206 ms | 0.02% |  31.395G |    462x |   3.205 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 100663296 |    430x |   3.868 ms | 0.21% |   3.842 ms | 0.01% |  26.199G |    430x |   3.841 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 100663296 |    530x |   3.325 ms | 0.06% |   3.301 ms | 0.03% |  30.498G |    530x |   3.299 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 100663296 |    374x |   3.327 ms | 0.12% |   3.302 ms | 0.03% |  30.486G |    374x |   3.300 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 100663296 |    566x |   5.791 ms | 0.17% |   5.764 ms | 0.02% |  17.463G |    566x |   5.763 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 100663296 |    400x |   4.372 ms | 0.07% |   4.348 ms | 0.01% |  23.150G |    400x |   4.347 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 100663296 |    662x |   3.295 ms | 0.20% |   3.270 ms | 0.03% |  30.788G |    662x |   3.267 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 100663296 |    384x |   2.999 ms | 0.06% |   2.975 ms | 0.03% |  33.838G |    384x |   2.973 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 100663296 |    346x |   4.691 ms | 0.13% |   4.665 ms | 0.01% |  21.577G |    346x |   4.664 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 100663296 |    422x |   5.016 ms | 0.05% |   4.992 ms | 0.01% |  20.165G |    422x |   4.990 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 100663296 |    512x |   6.489 ms | 0.10% |   6.463 ms | 0.02% |  15.574G |    512x |   6.462 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 100663296 |    350x |   7.304 ms | 0.06% |   7.280 ms | 0.01% |  13.828G |    350x |   7.278 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 100663296 |    400x |   7.806 ms | 0.09% |   7.780 ms | 0.01% |  12.939G |    400x |   7.778 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 100663296 |    320x |  14.372 ms | 0.03% |  14.347 ms | 0.00% |   7.016G |    320x |  14.346 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 100663296 |    310x |  14.546 ms | 0.05% |  14.519 ms | 0.01% |   6.933G |    310x |  14.518 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 100663296 |    444x |   2.791 ms | 0.28% |   2.765 ms | 0.02% |  36.405G |    444x |   2.764 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 100663296 |    384x |   2.966 ms | 0.19% |   2.942 ms | 0.02% |  34.218G |    384x |   2.940 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 100663296 |    374x |   2.695 ms | 0.42% |   2.668 ms | 0.02% |  37.731G |    374x |   2.666 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 100663296 |    716x |   2.183 ms | 0.27% |   2.158 ms | 0.02% |  46.648G |    716x |   2.156 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 100663296 |    416x |   3.869 ms | 0.24% |   3.843 ms | 0.01% |  26.194G |    416x |   3.842 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 100663296 |    402x |   4.703 ms | 0.06% |   4.679 ms | 0.01% |  21.515G |    402x |   4.677 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 100663296 |    380x |   3.883 ms | 0.18% |   3.857 ms | 0.01% |  26.098G |    380x |   3.856 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 100663296 |    488x |   4.719 ms | 0.12% |   4.694 ms | 0.01% |  21.444G |    488x |   4.693 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 100663296 |    362x |   6.006 ms | 0.08% |   5.981 ms | 0.01% |  16.831G |    362x |   5.979 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 100663296 |    352x |   5.668 ms | 0.16% |   5.642 ms | 0.01% |  17.840G |    352x |   5.641 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 100663296 |    622x |   6.748 ms | 0.09% |   6.723 ms | 0.01% |  14.972G |    622x |   6.722 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 100663296 |    342x |   3.850 ms | 0.15% |   3.825 ms | 0.01% |  26.316G |    342x |   3.823 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 100663296 |    556x |   6.481 ms | 0.03% |   6.457 ms | 0.01% |  15.589G |    556x |   6.456 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 100663296 |    320x |  11.129 ms | 0.05% |  11.103 ms | 0.01% |   9.067G |    320x |  11.101 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 100663296 |    326x |  10.783 ms | 0.06% |  10.757 ms | 0.01% |   9.358G |    326x |  10.756 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 100663296 |    498x |   7.232 ms | 0.06% |   7.207 ms | 0.01% |  13.968G |    498x |   7.205 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 100663296 |    310x |   7.833 ms | 0.08% |   7.807 ms | 0.01% |  12.894G |    310x |   7.806 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 100663296 |    346x |  10.565 ms | 0.03% |  10.541 ms | 0.00% |   9.550G |    346x |  10.539 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 100663296 |    578x |  12.685 ms | 0.05% |  12.660 ms | 0.00% |   7.951G |    578x |  12.659 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 100663296 |    310x |   8.492 ms | 0.08% |   8.465 ms | 0.01% |  11.891G |    310x |   8.464 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 100663296 |    392x |   8.985 ms | 0.09% |   8.959 ms | 0.01% |  11.236G |    392x |   8.957 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 100663296 |    366x |  12.411 ms | 0.08% |  12.383 ms | 0.00% |   8.129G |    366x |  12.381 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 100663296 |    462x |   9.663 ms | 0.07% |   9.638 ms | 0.01% |  10.445G |    462x |   9.636 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 100663296 |    486x |  28.277 ms | 0.03% |  28.251 ms | 0.00% |   3.563G |    486x |  28.250 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 100663296 |    312x |  48.027 ms | 0.01% |  48.001 ms | 0.01% |   2.097G |    312x |  47.996 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 100663296 |    346x |  10.895 ms | 0.11% |  10.865 ms | 0.01% |   9.265G |    346x |  10.863 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 100663296 |    436x |  11.030 ms | 0.04% |  11.005 ms | 0.01% |   9.147G |    436x |  11.003 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 100663296 |    488x |  16.938 ms | 0.03% |  16.913 ms | 0.02% |   5.952G |    488x |  16.912 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 100663296 |    508x |  17.111 ms | 0.03% |  17.086 ms | 0.01% |   5.892G |    508x |  17.084 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 100663296 |    464x |  23.144 ms | 0.07% |  23.118 ms | 0.06% |   4.354G |    464x |  23.115 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 100663296 |    498x |  26.219 ms | 0.03% |  26.193 ms | 0.01% |   3.843G |    498x |  26.191 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 100663296 |    193x |  77.781 ms | 0.01% |  77.754 ms | 0.00% |   1.295G |    193x |  77.752 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 100663296 |    283x |  52.995 ms | 0.06% |  52.969 ms | 0.06% |   1.900G |    283x |  52.968 ms |        0 ULP |              - |
|           log | Narrow |        uFP64_Exact | 100663296 |    734x |   2.564 ms | 1.17% |   2.539 ms | 1.15% |  39.646G |    734x |   2.562 ms | rel 1.54e-16 |  0.0008% (794) |
|          log2 | Narrow |        uFP64_Exact | 100663296 |    562x |   2.676 ms | 0.76% |   2.651 ms | 0.75% |  37.967G |    562x |   2.666 ms | rel 4.11e-16 |  0.0008% (770) |
|         log10 | Narrow |        uFP64_Exact | 100663296 |    656x |   2.760 ms | 0.55% |   2.736 ms | 0.51% |  36.795G |    656x |   2.738 ms | rel 3.50e-16 |  0.0007% (716) |
|         log1p | Narrow |        uFP64_Exact | 100663296 |    794x |   3.365 ms | 0.43% |   3.341 ms | 0.40% |  30.131G |    794x |   3.336 ms | rel 2.87e-16 |  0.0008% (807) |
|           exp | Narrow |        uFP64_Exact | 100663296 |    598x |   1.830 ms | 0.48% |   1.806 ms | 0.46% |  55.741G |    598x |   1.815 ms | rel 2.70e-16 |  0.0001% (105) |
|          exp2 | Narrow |        uFP64_Exact | 100663296 |    370x |   1.931 ms | 0.24% |   1.907 ms | 0.19% |  52.775G |    370x |   1.920 ms | rel 3.17e-16 |  0.0001% (100) |
|         exp10 | Narrow |        uFP64_Exact | 100663296 |    612x |   1.909 ms | 0.63% |   1.879 ms | 0.32% |  53.565G |    612x |   1.902 ms | rel 2.72e-16 |   0.0001% (55) |
|         expm1 | Narrow |        uFP64_Exact | 100663296 |    584x |   2.088 ms | 0.56% |   2.063 ms | 0.45% |  48.798G |    584x |   2.072 ms | rel 3.48e-16 |  0.0004% (391) |
|           sin | Narrow |        uFP64_Exact | 100663296 |    434x |   2.049 ms | 0.40% |   2.025 ms | 0.27% |  49.721G |    434x |   2.030 ms | rel 2.38e-16 |  0.0001% (140) |
|           cos | Narrow |        uFP64_Exact | 100663296 |    506x |   1.839 ms | 0.57% |   1.815 ms | 0.53% |  55.450G |    506x |   1.825 ms | rel 2.58e-16 |  0.0001% (108) |
|           tan | Narrow |        uFP64_Exact | 100663296 |    596x |   2.451 ms | 0.42% |   2.426 ms | 0.35% |  41.493G |    596x |   2.431 ms | rel 2.04e-16 |  0.0002% (194) |
|        sincos | Narrow |        uFP64_Exact | 100663296 |    610x |   2.710 ms | 0.36% |   2.685 ms | 0.30% |  37.485G |    610x |   2.693 ms | rel 1.67e-16 |  0.0002% (248) |
|         sinpi | Narrow |        uFP64_Exact | 100663296 |    652x |   1.926 ms | 0.72% |   1.895 ms | 0.67% |  53.127G |    652x |   1.904 ms | rel 2.49e-16 |  0.0002% (181) |
|         cospi | Narrow |        uFP64_Exact | 100663296 |    680x |   2.238 ms | 0.78% |   2.214 ms | 0.74% |  45.473G |    680x |   2.220 ms | rel 7.60e-13 |  0.0002% (192) |
|      sincospi | Narrow |        uFP64_Exact | 100663296 |    444x |   2.917 ms | 0.61% |   2.889 ms | 0.44% |  34.845G |    444x |   2.901 ms | rel 2.65e-16 | 0.0012% (1174) |
|          atan | Narrow |        uFP64_Exact | 100663296 |    520x |   2.390 ms | 0.55% |   2.366 ms | 0.52% |  42.551G |    520x |   2.366 ms | rel 2.47e-16 |  0.0004% (394) |
|         atan2 | Narrow |        uFP64_Exact | 100663296 |    452x |   2.585 ms | 0.37% |   2.562 ms | 0.36% |  39.296G |    452x |   2.560 ms | rel 3.14e-16 |  0.0004% (374) |
|          asin | Narrow |        uFP64_Exact | 100663296 |    484x |   4.986 ms | 0.36% |   4.962 ms | 0.34% |  20.289G |    484x |   4.982 ms | rel 4.11e-16 |    0.0000% (9) |
|          acos | Narrow |        uFP64_Exact | 100663296 |    502x |   4.545 ms | 0.31% |   4.521 ms | 0.30% |  22.267G |    502x |   4.535 ms | rel 2.18e-16 |   0.0000% (22) |
|           pow | Narrow |        uFP64_Exact | 100663296 |    810x |   6.593 ms | 0.81% |   6.568 ms | 0.81% |  15.325G |    810x |   6.578 ms | rel 2.99e-16 | 0.0062% (6198) |
|          powi | Narrow |        uFP64_Exact | 100663296 |    558x |   1.392 ms | 0.64% |   1.367 ms | 0.47% |  73.622G |    558x |   1.379 ms | rel 3.70e-16 |   0.0000% (50) |
|          cbrt | Narrow |        uFP64_Exact | 100663296 |    312x |   1.325 ms | 0.47% |   1.300 ms | 0.10% |  77.404G |    403x |   1.306 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 100663296 |    364x |   1.514 ms | 0.31% |   1.490 ms | 0.12% |  67.576G |    364x |   1.499 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 100663296 |    332x |   1.269 ms | 0.69% |   1.244 ms | 0.35% |  80.896G |    421x |   1.241 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 100663296 |    578x |   1.411 ms | 0.48% |   1.385 ms | 0.14% |  72.672G |    578x |   1.391 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 100663296 |    576x |   1.414 ms | 0.49% |   1.388 ms | 0.11% |  72.509G |    576x |   1.388 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 100663296 |    432x |   1.623 ms | 0.36% |   1.599 ms | 0.14% |  62.971G |    432x |   1.596 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 100663296 |    366x |   1.562 ms | 0.31% |   1.538 ms | 0.15% |  65.465G |    366x |   1.549 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 100663296 |    576x |   1.801 ms | 0.49% |   1.776 ms | 0.19% |  56.692G |    576x |   1.782 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 100663296 |    396x |   1.673 ms | 0.41% |   1.649 ms | 0.12% |  61.062G |    396x |   1.646 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 100663296 |    504x |   1.882 ms | 0.54% |   1.855 ms | 0.04% |  54.260G |    504x |   1.853 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 100663296 |    716x |   1.339 ms | 0.72% |   1.315 ms | 0.64% |  76.561G |    716x |   1.324 ms | rel 4.19e-16 |  0.0002% (181) |
|          cosh | Narrow |        uFP64_Exact | 100663296 |    484x |   2.320 ms | 0.45% |   2.296 ms | 0.36% |  43.852G |    484x |   2.311 ms | rel 3.91e-16 |   0.0001% (90) |
|          tanh | Narrow |        uFP64_Exact | 100663296 |    366x |   2.748 ms | 0.35% |   2.723 ms | 0.28% |  36.974G |    366x |   2.739 ms | rel 2.49e-16 |  0.0002% (202) |
|         asinh | Narrow |        uFP64_Exact | 100663296 |    532x |   4.162 ms | 0.45% |   4.137 ms | 0.43% |  24.331G |    532x |   4.137 ms | rel 2.44e-16 |  0.0002% (193) |
|         acosh | Narrow |        uFP64_Exact | 100663296 |    906x |   4.773 ms | 0.34% |   4.748 ms | 0.33% |  21.201G |    906x |   4.755 ms | rel 3.55e-16 |  0.0002% (189) |
|         atanh | Narrow |        uFP64_Exact | 100663296 |    540x |   4.615 ms | 0.43% |   4.589 ms | 0.42% |  21.933G |    540x |   4.583 ms | rel 3.98e-16 |  0.0008% (757) |
|           erf | Narrow |        uFP64_Exact | 100663296 |    536x |   2.932 ms | 0.70% |   2.903 ms | 0.68% |  34.675G |    536x |   2.914 ms | rel 2.25e-16 |  0.0002% (189) |
|          erfc | Narrow |        uFP64_Exact | 100663296 |    658x |   3.118 ms | 0.52% |   3.093 ms | 0.49% |  32.546G |    658x |   3.100 ms | rel 2.34e-16 | 0.0015% (1515) |
|         erfcx | Narrow |        uFP64_Exact | 100663296 |    862x |   2.490 ms | 0.54% |   2.465 ms | 0.51% |  40.832G |    862x |   2.479 ms | rel 3.57e-16 |   0.0000% (40) |
|        erfinv | Narrow |        uFP64_Exact | 100663296 |    392x |   3.944 ms | 0.50% |   3.920 ms | 0.49% |  25.681G |    392x |   3.912 ms | rel 4.54e-16 |    0.0000% (4) |
|       erfcinv | Narrow |        uFP64_Exact | 100663296 |    560x |   3.570 ms | 0.25% |   3.545 ms | 0.17% |  28.399G |    560x |   3.541 ms | rel 5.58e-16 |    0.0000% (3) |
|       normcdf | Narrow |        uFP64_Exact | 100663296 |    638x |   3.323 ms | 0.61% |   3.298 ms | 0.57% |  30.524G |    638x |   3.317 ms | rel 3.25e-16 |  0.0002% (181) |
|    normcdfinv | Narrow |        uFP64_Exact | 100663296 |    336x |   3.809 ms | 0.44% |   3.784 ms | 0.42% |  26.599G |    336x |   3.779 ms | rel 1.09e-13 |    0.0000% (9) |
|        lgamma | Narrow |        uFP64_Exact | 100663296 |    530x |   8.201 ms | 0.21% |   8.176 ms | 0.20% |  12.312G |    530x |   8.173 ms | rel 3.87e-16 |  0.0001% (110) |
|        tgamma | Narrow |        uFP64_Exact | 100663296 |    684x |   4.326 ms | 0.57% |   4.301 ms | 0.56% |  23.406G |    684x |   4.314 ms | rel 3.40e-16 |   0.0001% (74) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 100663296 |    508x |   2.246 ms | 0.31% |   2.222 ms | 0.27% |  45.306G |    508x |   2.221 ms | rel 2.08e-16 |    0.0000% (6) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 100663296 |    700x |   2.540 ms | 0.20% |   2.516 ms | 0.08% |  40.012G |    700x |   2.513 ms | rel 4.30e-16 |    0.0000% (8) |
|            j0 | Narrow |        uFP64_Exact | 100663296 |    530x |   2.920 ms | 0.15% |   2.896 ms | 0.16% |  34.759G |    530x |   2.896 ms | rel 5.91e-16 |   0.0000% (26) |
|            j1 | Narrow |        uFP64_Exact | 100663296 |    592x |   3.189 ms | 0.55% |   3.165 ms | 0.51% |  31.810G |    592x |   3.181 ms | rel 2.29e-16 |   0.0001% (78) |
|            y0 | Narrow |        uFP64_Exact | 100663296 |    586x |   4.124 ms | 0.32% |   4.099 ms | 0.24% |  24.558G |    586x |   4.095 ms | rel 4.94e-16 |  0.0001% (115) |
|            y1 | Narrow |        uFP64_Exact | 100663296 |    702x |   4.260 ms | 0.24% |   4.236 ms | 0.22% |  23.766G |    702x |   4.233 ms | rel 5.40e-16 |  0.0002% (207) |
|            jn | Narrow |        uFP64_Exact | 100663296 |    366x |  24.973 ms | 0.03% |  24.946 ms | 0.01% |   4.035G |    366x |  24.946 ms | rel 4.24e-16 |   0.0000% (13) |
|            yn | Narrow |        uFP64_Exact | 100663296 |    574x |  15.242 ms | 0.71% |  15.215 ms | 0.71% |   6.616G |    574x |  15.254 ms | rel 7.72e-16 |   0.0001% (55) |
|           log |   Wide |        uFP64_Exact | 100663296 |    690x |   3.398 ms | 0.60% |   3.373 ms | 0.58% |  29.844G |    690x |   3.368 ms |        0 ULP |  0.0008% (804) |
|          log2 |   Wide |        uFP64_Exact | 100663296 |    746x |   3.566 ms | 0.50% |   3.542 ms | 0.49% |  28.420G |    746x |   3.539 ms | rel 2.50e-14 |  0.0006% (648) |
|         log10 |   Wide |        uFP64_Exact | 100663296 |    612x |   3.682 ms | 0.63% |   3.657 ms | 0.59% |  27.525G |    612x |   3.648 ms | rel 2.68e-14 | 0.0010% (1020) |
|         log1p |   Wide |        uFP64_Exact | 100663296 |    588x |   5.746 ms | 0.29% |   5.721 ms | 0.28% |  17.595G |    588x |   5.714 ms |        0 ULP |  0.0006% (588) |
|           exp |   Wide |        uFP64_Exact | 100663296 |    424x |   1.987 ms | 0.59% |   1.962 ms | 0.51% |  51.297G |    424x |   1.964 ms | rel 1.98e-16 |   0.0000% (36) |
|          exp2 |   Wide |        uFP64_Exact | 100663296 |    526x |   2.141 ms | 0.29% |   2.117 ms | 0.21% |  47.556G |    526x |   2.115 ms | rel 2.03e-16 |   0.0001% (84) |
|         exp10 |   Wide |        uFP64_Exact | 100663296 |    518x |   2.092 ms | 0.27% |   2.066 ms | 0.10% |  48.713G |    518x |   2.065 ms | rel 3.90e-16 |   0.0000% (24) |
|         expm1 |   Wide |        uFP64_Exact | 100663296 |    406x |   2.507 ms | 0.60% |   2.483 ms | 0.57% |  40.545G |    406x |   2.474 ms | rel 1.98e-16 |  0.0003% (288) |
|           sin |   Wide |        uFP64_Exact | 100663296 |    722x |   2.399 ms | 0.61% |   2.374 ms | 0.59% |  42.403G |    722x |   2.378 ms | rel 1.32e-15 | 0.0021% (2124) |
|           cos |   Wide |        uFP64_Exact | 100663296 |    592x |   2.324 ms | 0.45% |   2.299 ms | 0.39% |  43.791G |    592x |   2.295 ms | rel 2.84e-16 | 0.0021% (2100) |
|           tan |   Wide |        uFP64_Exact | 100663296 |    464x |   2.973 ms | 0.45% |   2.949 ms | 0.42% |  34.140G |    464x |   2.943 ms | rel 2.93e-16 | 0.0035% (3516) |
|        sincos |   Wide |        uFP64_Exact | 100663296 |    586x |   3.311 ms | 0.51% |   3.286 ms | 0.47% |  30.631G |    586x |   3.282 ms | rel 3.56e-16 | 0.0042% (4224) |
|         sinpi |   Wide |        uFP64_Exact | 100663296 |    476x |   2.270 ms | 0.29% |   2.245 ms | 0.20% |  44.831G |    476x |   2.242 ms | rel 6.21e-16 |  0.0002% (156) |
|         cospi |   Wide |        uFP64_Exact | 100663296 |    410x |   2.294 ms | 0.34% |   2.270 ms | 0.26% |  44.346G |    410x |   2.267 ms | rel 4.34e-16 |  0.0002% (180) |
|      sincospi |   Wide |        uFP64_Exact | 100663296 |    588x |   3.139 ms | 0.39% |   3.114 ms | 0.32% |  32.325G |    588x |   3.118 ms | rel 1.82e-15 | 0.0012% (1224) |
|          atan |   Wide |        uFP64_Exact | 100663296 |    616x |   2.749 ms | 0.45% |   2.724 ms | 0.39% |  36.955G |    616x |   2.722 ms | rel 8.48e-16 |  0.0002% (240) |
|         atan2 |   Wide |        uFP64_Exact | 100663296 |    488x |   2.926 ms | 0.51% |   2.898 ms | 0.38% |  34.731G |    488x |   2.895 ms | rel 6.53e-16 |  0.0003% (336) |
|          asin |   Wide |        uFP64_Exact | 100663296 |    522x |   5.249 ms | 0.18% |   5.223 ms | 0.05% |  19.272G |    522x |   5.221 ms | rel 2.03e-15 |   0.0000% (24) |
|          acos |   Wide |        uFP64_Exact | 100663296 |    422x |   5.696 ms | 0.13% |   5.670 ms | 0.03% |  17.755G |    422x |   5.667 ms | rel 2.86e-16 |   0.0000% (24) |
|           pow |   Wide |        uFP64_Exact | 100663296 |    622x |   8.465 ms | 0.41% |   8.441 ms | 0.41% |  11.926G |    622x |   8.430 ms | rel 3.90e-16 | 0.0063% (6348) |
|          powi |   Wide |        uFP64_Exact | 100663296 |    434x |   1.492 ms | 0.50% |   1.468 ms | 0.39% |  68.588G |    434x |   1.470 ms | rel 6.62e-13 |   0.0001% (72) |
|          cbrt |   Wide |        uFP64_Exact | 100663296 |    434x |   1.371 ms | 0.24% |   1.347 ms | 0.05% |  74.738G |    434x |   1.353 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 100663296 |    410x |   1.570 ms | 0.45% |   1.545 ms | 0.17% |  65.151G |    410x |   1.557 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 100663296 |    332x |   1.383 ms | 0.57% |   1.358 ms | 0.28% |  74.111G |    385x |   1.355 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 100663296 |    336x |   1.598 ms | 0.42% |   1.573 ms | 0.06% |  64.003G |    336x |   1.571 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 100663296 |    316x |   1.600 ms | 0.45% |   1.575 ms | 0.08% |  63.909G |    332x |   1.573 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 100663296 |    432x |   1.818 ms | 0.29% |   1.793 ms | 0.05% |  56.133G |    432x |   1.791 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 100663296 |    344x |   1.782 ms | 0.30% |   1.758 ms | 0.07% |  57.260G |    344x |   1.756 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 100663296 |    366x |   2.022 ms | 0.33% |   1.997 ms | 0.06% |  50.402G |    366x |   1.996 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 100663296 |    414x |   2.287 ms | 0.24% |   2.262 ms | 0.04% |  44.493G |    414x |   2.261 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 100663296 |    394x |   2.496 ms | 0.30% |   2.471 ms | 0.04% |  40.740G |    394x |   2.469 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 100663296 |    452x |   3.524 ms | 0.29% |   3.500 ms | 0.25% |  28.763G |    452x |   3.495 ms | rel 4.23e-16 |  0.0001% (132) |
|          cosh |   Wide |        uFP64_Exact | 100663296 |    444x |   2.684 ms | 0.52% |   2.659 ms | 0.49% |  37.861G |    444x |   2.662 ms | rel 2.10e-16 |   0.0001% (72) |
|          tanh |   Wide |        uFP64_Exact | 100663296 |    616x |   3.306 ms | 0.30% |   3.281 ms | 0.25% |  30.683G |    616x |   3.278 ms | rel 6.44e-16 |  0.0001% (132) |
|         asinh |   Wide |        uFP64_Exact | 100663296 |    546x |   4.666 ms | 0.87% |   4.640 ms | 0.87% |  21.693G |    546x |   4.653 ms | rel 3.42e-15 |   0.0001% (84) |
|         acosh |   Wide |        uFP64_Exact | 100663296 |    672x |   5.176 ms | 0.37% |   5.151 ms | 0.35% |  19.543G |    672x |   5.152 ms | rel 3.73e-16 |  0.0002% (156) |
|         atanh |   Wide |        uFP64_Exact | 100663296 |    588x |   4.173 ms | 0.38% |   4.149 ms | 0.36% |  24.264G |    588x |   4.151 ms | rel 3.15e-15 |  0.0007% (720) |
|           erf |   Wide |        uFP64_Exact | 100663296 |    570x |   5.973 ms | 0.46% |   5.947 ms | 0.45% |  16.925G |    570x |   5.942 ms | rel 6.02e-16 |  0.0006% (576) |
|          erfc |   Wide |        uFP64_Exact | 100663296 |    662x |   6.586 ms | 0.68% |   6.560 ms | 0.66% |  15.344G |    662x |   6.550 ms | rel 3.59e-16 | 0.0016% (1620) |
|         erfcx |   Wide |        uFP64_Exact | 100663296 |    668x |   9.481 ms | 0.11% |   9.456 ms | 0.07% |  10.645G |    668x |   9.441 ms | rel 3.49e-16 |  0.0001% (132) |
|        erfinv |   Wide |        uFP64_Exact | 100663296 |    560x |   7.107 ms | 0.06% |   7.082 ms | 0.03% |  14.213G |    560x |   7.078 ms | rel 7.62e-15 |   0.0000% (12) |
|       erfcinv |   Wide |        uFP64_Exact | 100663296 |    318x |   6.126 ms | 0.33% |   6.101 ms | 0.31% |  16.498G |    318x |   6.103 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 100663296 |    666x |   7.601 ms | 0.42% |   7.576 ms | 0.42% |  13.287G |    666x |   7.568 ms | rel 2.20e-16 |  0.0005% (504) |
|    normcdfinv |   Wide |        uFP64_Exact | 100663296 |    482x |   7.552 ms | 0.07% |   7.528 ms | 0.06% |  13.372G |    482x |   7.521 ms | rel 1.39e-15 |   0.0000% (12) |
|        lgamma |   Wide |        uFP64_Exact | 100663296 |    732x |  19.346 ms | 0.25% |  19.321 ms | 0.25% |   5.210G |    732x |  19.310 ms | rel 4.29e-16 |  0.0002% (156) |
|        tgamma |   Wide |        uFP64_Exact | 100663296 |    639x |  23.455 ms | 0.15% |  23.429 ms | 0.15% |   4.297G |    639x |  23.405 ms | rel 3.42e-16 |  0.0002% (228) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 100663296 |    404x |   8.095 ms | 0.12% |   8.071 ms | 0.10% |  12.473G |    404x |   8.069 ms | rel 3.59e-16 |   0.0000% (12) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 100663296 |    370x |   8.274 ms | 0.10% |   8.249 ms | 0.02% |  12.203G |    370x |   8.250 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 100663296 |    524x |  10.236 ms | 0.34% |  10.210 ms | 0.34% |   9.859G |    524x |  10.222 ms | rel 1.15e-14 |  0.0005% (504) |
|            j1 |   Wide |        uFP64_Exact | 100663296 |    564x |  10.671 ms | 0.34% |  10.645 ms | 0.34% |   9.457G |    564x |  10.636 ms | rel 9.83e-13 | 0.0011% (1116) |
|            y0 |   Wide |        uFP64_Exact | 100663296 |    964x |  13.746 ms | 0.40% |  13.721 ms | 0.39% |   7.337G |    964x |  13.706 ms | rel 2.01e-13 | 0.0023% (2292) |
|            y1 |   Wide |        uFP64_Exact | 100663296 |    668x |  11.925 ms | 0.39% |  11.898 ms | 0.38% |   8.461G |    668x |  11.892 ms | rel 1.41e-14 |  0.0006% (576) |
|            jn |   Wide |        uFP64_Exact | 100663296 |    215x |  70.008 ms | 0.16% |  69.982 ms | 0.16% |   1.438G |    215x |  69.908 ms | rel 4.62e-13 |  0.0006% (600) |
|            yn |   Wide |        uFP64_Exact | 100663296 |    424x |  35.366 ms | 0.17% |  35.338 ms | 0.17% |   2.849G |    424x |  35.311 ms | rel 6.55e-16 |  0.0003% (276) |
|           log | Narrow |         uFP64_Fast | 100663296 |    446x |   1.428 ms | 0.42% |   1.403 ms | 0.16% |  71.732G |    446x |   1.422 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 100663296 |    664x |   1.433 ms | 0.52% |   1.409 ms | 0.34% |  71.449G |    664x |   1.417 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 100663296 |    738x |   1.495 ms | 0.52% |   1.470 ms | 0.38% |  68.467G |    738x |   1.483 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 100663296 |    490x |   1.494 ms | 0.53% |   1.469 ms | 0.16% |  68.529G |    490x |   1.481 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 100663296 |    334x |   1.343 ms | 0.45% |   1.320 ms | 0.41% |  76.267G |    398x |   1.323 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 100663296 |    344x |   1.359 ms | 0.48% |   1.335 ms | 0.25% |  75.413G |    392x |   1.332 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 100663296 |    428x |   1.473 ms | 0.26% |   1.449 ms | 0.05% |  69.459G |    428x |   1.452 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 100663296 |    910x |   1.386 ms | 0.50% |   1.361 ms | 0.31% |  73.947G |    910x |   1.372 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 100663296 |    346x |   1.155 ms | 0.51% |   1.131 ms | 0.29% |  89.027G |    463x |   1.141 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 100663296 |    382x |   1.150 ms | 0.58% |   1.125 ms | 0.27% |  89.468G |    465x |   1.135 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 100663296 |    384x |   1.851 ms | 0.35% |   1.826 ms | 0.06% |  55.133G |    384x |   1.825 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 100663296 |    366x |   1.725 ms | 0.09% |   1.701 ms | 0.07% |  59.178G |    366x |   1.693 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 100663296 |    456x |   3.861 ms | 0.52% |   3.836 ms | 0.47% |  26.244G |    456x |   3.844 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 100663296 |    500x |   3.966 ms | 0.37% |   3.940 ms | 0.30% |  25.547G |    500x |   3.947 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 100663296 |    626x |   4.102 ms | 0.27% |   4.078 ms | 0.26% |  24.685G |    626x |   4.088 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 100663296 |    354x |   2.741 ms | 0.31% |   2.716 ms | 0.18% |  37.066G |    354x |   2.712 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 100663296 |    414x |   2.325 ms | 0.24% |   2.300 ms | 0.04% |  43.767G |    414x |   2.325 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 100663296 |    328x |   3.434 ms | 0.43% |   3.409 ms | 0.40% |  29.532G |    328x |   3.403 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 100663296 |    402x |   3.484 ms | 0.22% |   3.458 ms | 0.03% |  29.107G |    402x |   3.457 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 100663296 |    326x |   4.067 ms | 0.37% |   4.042 ms | 0.35% |  24.902G |    326x |   4.044 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 100663296 |    440x | 558.709 us | 1.26% | 533.540 us | 0.17% | 188.671G |    975x | 531.444 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 100663296 |    380x |   1.023 ms | 0.58% | 998.250 us | 0.06% | 100.840G |    524x | 996.319 us | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 100663296 |    332x |   1.137 ms | 0.21% |   1.113 ms | 0.06% |  90.463G |    471x |   1.111 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 100663296 |    390x | 907.240 us | 1.43% | 870.475 us | 0.07% | 115.642G |    601x | 868.565 us | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 100663296 |    532x |   1.031 ms | 0.59% |   1.007 ms | 0.06% | 100.003G |    532x |   1.004 ms | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 100663296 |    322x | 961.246 us | 0.29% | 937.447 us | 0.06% | 107.380G |    559x | 935.535 us | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 100663296 |    472x |   1.113 ms | 0.16% |   1.090 ms | 0.06% |  92.369G |    480x |   1.088 ms | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 100663296 |    322x |   1.178 ms | 0.39% |   1.154 ms | 0.06% |  87.249G |    454x |   1.152 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 100663296 |    366x |   1.328 ms | 0.52% |   1.303 ms | 0.05% |  77.262G |    402x |   1.301 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 100663296 |    410x |   1.497 ms | 0.41% |   1.472 ms | 0.04% |  68.386G |    410x |   1.470 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 100663296 |    438x |   1.714 ms | 0.59% |   1.688 ms | 0.04% |  59.651G |    438x |   1.686 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 100663296 |    422x | 904.183 us | 1.24% | 873.198 us | 0.06% | 115.281G |    598x | 871.426 us | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 100663296 |    362x | 894.628 us | 1.98% | 860.678 us | 0.08% | 116.958G |    608x | 858.456 us | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 100663296 |    378x |   1.551 ms | 0.44% |   1.525 ms | 0.04% |  65.993G |    378x |   1.524 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 100663296 |    392x |   2.527 ms | 0.26% |   2.502 ms | 0.03% |  40.226G |    392x |   2.512 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 100663296 |    424x |   2.846 ms | 0.17% |   2.822 ms | 0.07% |  35.676G |    424x |   2.820 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 100663296 |    702x |   2.569 ms | 0.25% |   2.544 ms | 0.04% |  39.570G |    702x |   2.548 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 100663296 |    412x |   1.609 ms | 0.19% |   1.585 ms | 0.04% |  63.498G |    412x |   1.583 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 100663296 |    328x |   1.696 ms | 0.18% |   1.672 ms | 0.04% |  60.201G |    328x |   1.670 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 100663296 |    316x |   2.777 ms | 0.20% |   2.752 ms | 0.02% |  36.576G |    316x |   2.750 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 100663296 |    338x |  10.247 ms | 0.03% |  10.223 ms | 0.01% |   9.847G |    338x |  10.221 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 100663296 |    602x |  11.870 ms | 0.06% |  11.845 ms | 0.01% |   8.499G |    602x |  11.843 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 100663296 |    336x |   2.893 ms | 0.46% |   2.862 ms | 0.02% |  35.167G |    336x |   2.860 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 100663296 |    530x |   3.015 ms | 1.15% |   2.990 ms | 1.13% |  33.663G |    530x |   3.016 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 100663296 |    448x |   8.330 ms | 0.38% |   8.305 ms | 0.38% |  12.121G |    448x |   8.299 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 100663296 |    330x |   5.133 ms | 0.49% |   5.109 ms | 0.50% |  19.704G |    330x |   5.108 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 100663296 |   1052x |   2.159 ms | 0.46% |   2.135 ms | 0.36% |  47.155G |   1052x |   2.153 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 100663296 |    314x |   2.455 ms | 0.33% |   2.430 ms | 0.24% |  41.427G |    314x |   2.443 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 100663296 |    572x |   2.807 ms | 0.47% |   2.782 ms | 0.41% |  36.189G |    572x |   2.798 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 100663296 |    594x |   3.056 ms | 0.32% |   3.030 ms | 0.22% |  33.220G |    594x |   3.048 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 100663296 |    396x |   3.847 ms | 0.16% |   3.823 ms | 0.11% |  26.334G |    396x |   3.820 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 100663296 |    592x |   3.880 ms | 0.29% |   3.853 ms | 0.03% |  26.127G |    592x |   3.851 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 100663296 |    600x |  24.939 ms | 0.52% |  24.913 ms | 0.53% |   4.041G |    600x |  24.925 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 100663296 |    474x |  14.716 ms | 0.81% |  14.690 ms | 0.81% |   6.852G |    474x |  14.721 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 100663296 |    604x |   1.629 ms | 1.04% |   1.605 ms | 1.03% |  62.715G |    604x |   1.609 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 100663296 |    436x |   1.617 ms | 1.19% |   1.593 ms | 1.15% |  63.200G |    436x |   1.600 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 100663296 |    490x |   1.670 ms | 1.12% |   1.646 ms | 1.11% |  61.170G |    490x |   1.662 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 100663296 |    334x |   2.698 ms | 0.47% |   2.674 ms | 0.42% |  37.650G |    334x |   2.669 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 100663296 |    402x |   1.471 ms | 0.35% |   1.447 ms | 0.28% |  69.551G |    402x |   1.445 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 100663296 |    366x |   1.482 ms | 0.14% |   1.459 ms | 0.05% |  69.013G |    366x |   1.455 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 100663296 |    304x |   1.597 ms | 1.53% |   1.572 ms | 0.05% |  64.047G |    333x |   1.568 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 100663296 |    464x |   2.591 ms | 0.62% |   2.566 ms | 0.58% |  39.223G |    464x |   2.556 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 100663296 |    598x |   3.362 ms | 0.18% |   3.337 ms | 0.05% |  30.162G |    598x |   3.335 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 100663296 |    506x |   3.318 ms | 0.17% |   3.294 ms | 0.04% |  30.563G |    506x |   3.291 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 100663296 |    334x |   3.772 ms | 0.27% |   3.747 ms | 0.24% |  26.863G |    334x |   3.747 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 100663296 |    356x |   3.498 ms | 0.04% |   3.475 ms | 0.04% |  28.970G |    356x |   3.471 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 100663296 |    532x |   3.348 ms | 0.92% |   3.324 ms | 0.92% |  30.286G |    532x |   3.329 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 100663296 |    580x |   3.348 ms | 0.62% |   3.324 ms | 0.61% |  30.287G |    580x |   3.326 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 100663296 |    516x |   3.556 ms | 0.68% |   3.531 ms | 0.67% |  28.505G |    516x |   3.538 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 100663296 |    420x |   2.946 ms | 0.36% |   2.921 ms | 0.33% |  34.459G |    420x |   2.919 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 100663296 |    368x |   3.367 ms | 0.14% |   3.343 ms | 0.04% |  30.115G |    368x |   3.341 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 100663296 |    422x |   3.418 ms | 0.35% |   3.391 ms | 0.20% |  29.689G |    422x |   3.386 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 100663296 |    432x |   5.066 ms | 0.14% |   5.041 ms | 0.07% |  19.969G |    432x |   5.038 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 100663296 |    466x |   4.521 ms | 0.53% |   4.496 ms | 0.51% |  22.390G |    466x |   4.502 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 100663296 |    368x | 617.018 us | 1.59% | 590.345 us | 0.09% | 170.516G |    881x | 588.664 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 100663296 |    446x |   1.090 ms | 0.43% |   1.065 ms | 0.06% |  94.504G |    491x |   1.063 ms | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 100663296 |    328x |   1.193 ms | 0.44% |   1.169 ms | 0.06% |  86.126G |    447x |   1.167 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 100663296 |    374x | 871.325 us | 0.74% | 846.774 us | 0.07% | 118.879G |    615x | 853.790 us | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 100663296 |    336x |   1.200 ms | 0.52% |   1.175 ms | 0.30% |  85.675G |    445x |   1.172 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 100663296 |    434x |   1.245 ms | 0.45% |   1.220 ms | 0.06% |  82.481G |    434x |   1.219 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 100663296 |    424x |   1.518 ms | 0.30% |   1.494 ms | 0.05% |  67.373G |    424x |   1.492 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 100663296 |    332x |   1.458 ms | 0.46% |   1.433 ms | 0.06% |  70.261G |    365x |   1.431 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 100663296 |    502x |   1.728 ms | 0.26% |   1.703 ms | 0.04% |  59.113G |    502x |   1.701 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 100663296 |    316x |   2.131 ms | 0.37% |   2.107 ms | 0.04% |  47.783G |    316x |   2.105 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 100663296 |    396x |   2.347 ms | 0.26% |   2.323 ms | 0.04% |  43.342G |    396x |   2.321 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 100663296 |    650x |   2.548 ms | 0.67% |   2.524 ms | 0.65% |  39.889G |    650x |   2.514 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 100663296 |    362x |   2.460 ms | 0.73% |   2.435 ms | 0.71% |  41.335G |    362x |   2.414 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 100663296 |    550x |   1.711 ms | 0.38% |   1.687 ms | 0.33% |  59.678G |    550x |   1.687 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 100663296 |    516x |   3.880 ms | 0.15% |   3.855 ms | 0.03% |  26.111G |    516x |   3.854 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 100663296 |    518x |   4.226 ms | 0.08% |   4.201 ms | 0.03% |  23.960G |    518x |   4.172 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 100663296 |    324x |   2.507 ms | 0.32% |   2.482 ms | 0.15% |  40.563G |    324x |   2.486 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 100663296 |    654x |   7.574 ms | 0.26% |   7.547 ms | 0.23% |  13.338G |    654x |   7.534 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 100663296 |    450x |   9.067 ms | 0.07% |   9.042 ms | 0.03% |  11.133G |    450x |   9.041 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 100663296 |    448x |   6.276 ms | 0.96% |   6.251 ms | 0.96% |  16.104G |    448x |   6.238 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 100663296 |    465x |  32.192 ms | 0.10% |  32.166 ms | 0.09% |   3.129G |    465x |  32.169 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 100663296 |    468x |  31.976 ms | 0.10% |  31.949 ms | 0.09% |   3.151G |    468x |  31.948 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 100663296 |    564x |  14.539 ms | 0.12% |  14.513 ms | 0.12% |   6.936G |    564x |  14.508 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 100663296 |    718x |   5.995 ms | 0.71% |   5.970 ms | 0.71% |  16.861G |    718x |   5.984 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 100663296 |    398x |  15.529 ms | 0.10% |  15.501 ms | 0.08% |   6.494G |    398x |  15.494 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 100663296 |    562x |  21.328 ms | 0.09% |  21.301 ms | 0.09% |   4.726G |    562x |  21.296 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 100663296 |    462x |   7.650 ms | 0.27% |   7.626 ms | 0.27% |  13.201G |    462x |   7.683 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 100663296 |    372x |   7.950 ms | 0.08% |   7.925 ms | 0.01% |  12.702G |    372x |   7.924 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 100663296 |    444x |   9.722 ms | 0.04% |   9.698 ms | 0.02% |  10.380G |    444x |   9.694 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 100663296 |    392x |   9.848 ms | 0.07% |   9.822 ms | 0.02% |  10.249G |    392x |   9.817 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 100663296 |    518x |  10.773 ms | 0.36% |  10.748 ms | 0.36% |   9.366G |    518x |  10.779 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 100663296 |    420x |  10.985 ms | 0.08% |  10.959 ms | 0.06% |   9.185G |    420x |  10.951 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 100663296 |    298x |  50.330 ms | 0.17% |  50.302 ms | 0.17% |   2.001G |    298x |  50.276 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 100663296 |    578x |  25.911 ms | 0.52% |  25.884 ms | 0.52% |   3.889G |    578x |  25.895 ms | rel 4.70e-15 |              - |
|           log | Narrow | uFP64_Exact_Native | 100663296 |    684x |   2.594 ms | 0.58% |   2.569 ms | 0.52% |  39.190G |    684x |   2.566 ms | rel 1.54e-16 |  0.0008% (794) |
|          log2 | Narrow | uFP64_Exact_Native | 100663296 |    492x |   2.680 ms | 0.72% |   2.655 ms | 0.68% |  37.917G |    492x |   2.665 ms | rel 4.11e-16 |  0.0008% (770) |
|         log10 | Narrow | uFP64_Exact_Native | 100663296 |    678x |   2.749 ms | 0.64% |   2.724 ms | 0.60% |  36.951G |    678x |   2.733 ms | rel 3.50e-16 |  0.0007% (716) |
|         log1p | Narrow | uFP64_Exact_Native | 100663296 |    506x |   3.183 ms | 0.33% |   3.158 ms | 0.30% |  31.874G |    506x |   3.155 ms | rel 2.87e-16 |  0.0008% (807) |
|           exp | Narrow | uFP64_Exact_Native | 100663296 |    404x |   1.841 ms | 0.36% |   1.816 ms | 0.19% |  55.430G |    404x |   1.815 ms | rel 2.70e-16 |  0.0001% (105) |
|          exp2 | Narrow | uFP64_Exact_Native | 100663296 |    344x |   1.942 ms | 0.41% |   1.918 ms | 0.23% |  52.497G |    344x |   1.920 ms | rel 3.17e-16 |  0.0001% (100) |
|         exp10 | Narrow | uFP64_Exact_Native | 100663296 |    442x |   1.914 ms | 0.56% |   1.884 ms | 0.28% |  53.437G |    442x |   1.895 ms | rel 2.72e-16 |   0.0001% (55) |
|         expm1 | Narrow | uFP64_Exact_Native | 100663296 |    378x |   2.108 ms | 0.42% |   2.084 ms | 0.34% |  48.308G |    378x |   2.082 ms | rel 3.48e-16 |  0.0004% (391) |
|           sin | Narrow | uFP64_Exact_Native | 100663296 |    432x |   2.069 ms | 0.37% |   2.044 ms | 0.25% |  49.244G |    432x |   2.042 ms | rel 2.38e-16 |  0.0001% (140) |
|           cos | Narrow | uFP64_Exact_Native | 100663296 |    556x |   1.847 ms | 0.55% |   1.822 ms | 0.49% |  55.246G |    556x |   1.823 ms | rel 2.58e-16 |  0.0001% (108) |
|           tan | Narrow | uFP64_Exact_Native | 100663296 |    384x |   2.464 ms | 0.38% |   2.439 ms | 0.24% |  41.280G |    384x |   2.437 ms | rel 2.04e-16 |  0.0002% (194) |
|        sincos | Narrow | uFP64_Exact_Native | 100663296 |    620x |   2.702 ms | 0.32% |   2.677 ms | 0.26% |  37.601G |    620x |   2.700 ms | rel 1.67e-16 |  0.0002% (248) |
|         sinpi | Narrow | uFP64_Exact_Native | 100663296 |    398x |   1.905 ms | 0.75% |   1.877 ms | 0.51% |  53.619G |    398x |   1.886 ms | rel 2.49e-16 |  0.0002% (181) |
|         cospi | Narrow | uFP64_Exact_Native | 100663296 |    360x |   2.232 ms | 0.66% |   2.207 ms | 0.56% |  45.611G |    360x |   2.206 ms | rel 7.60e-13 |  0.0002% (192) |
|      sincospi | Narrow | uFP64_Exact_Native | 100663296 |    634x |   2.896 ms | 0.49% |   2.870 ms | 0.40% |  35.071G |    634x |   2.885 ms | rel 2.65e-16 | 0.0012% (1174) |
|          atan | Narrow | uFP64_Exact_Native | 100663296 |    494x |   2.400 ms | 1.03% |   2.374 ms | 0.95% |  42.399G |    494x |   2.385 ms | rel 2.47e-16 |  0.0004% (394) |
|         atan2 | Narrow | uFP64_Exact_Native | 100663296 |    656x |   2.566 ms | 0.96% |   2.541 ms | 0.95% |  39.616G |    656x |   2.557 ms | rel 3.14e-16 |  0.0004% (374) |
|          asin | Narrow | uFP64_Exact_Native | 100663296 |    494x |   5.069 ms | 0.11% |   5.045 ms | 0.04% |  19.954G |    494x |   5.044 ms | rel 4.11e-16 |    0.0000% (9) |
|          acos | Narrow | uFP64_Exact_Native | 100663296 |    730x |   4.549 ms | 0.20% |   4.525 ms | 0.17% |  22.246G |    730x |   4.523 ms | rel 2.18e-16 |   0.0000% (22) |
|           pow | Narrow | uFP64_Exact_Native | 100663296 |    800x |   6.518 ms | 0.78% |   6.493 ms | 0.78% |  15.503G |    800x |   6.507 ms | rel 2.99e-16 | 0.0062% (6198) |
|          powi | Narrow | uFP64_Exact_Native | 100663296 |    320x |   1.407 ms | 0.90% |   1.380 ms | 0.52% |  72.932G |    379x |   1.380 ms | rel 3.70e-16 |   0.0000% (50) |
|          cbrt | Narrow | uFP64_Exact_Native | 100663296 |    426x |   1.333 ms | 0.12% |   1.309 ms | 0.07% |  76.897G |    426x |   1.307 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 100663296 |    336x |   1.530 ms | 0.66% |   1.504 ms | 0.07% |  66.935G |    348x |   1.502 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 100663296 |    400x |   1.284 ms | 0.40% |   1.260 ms | 0.08% |  79.892G |    416x |   1.258 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 100663296 |    402x |   1.410 ms | 0.72% |   1.383 ms | 0.07% |  72.783G |    402x |   1.380 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 100663296 |    486x |   1.417 ms | 0.14% |   1.394 ms | 0.07% |  72.222G |    486x |   1.392 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 100663296 |    332x |   1.639 ms | 0.43% |   1.613 ms | 0.07% |  62.400G |    332x |   1.611 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 100663296 |    504x |   1.583 ms | 0.43% |   1.556 ms | 0.06% |  64.674G |    504x |   1.554 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 100663296 |    352x |   1.819 ms | 0.20% |   1.795 ms | 0.05% |  56.094G |    352x |   1.793 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 100663296 |    604x |   1.646 ms | 0.89% |   1.622 ms | 0.86% |  62.073G |    604x |   1.637 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 100663296 |    352x |   1.851 ms | 0.86% |   1.826 ms | 0.74% |  55.136G |    352x |   1.850 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 100663296 |    510x |   1.336 ms | 0.37% |   1.312 ms | 0.22% |  76.747G |    510x |   1.311 ms | rel 4.19e-16 |  0.0002% (181) |
|          cosh | Narrow | uFP64_Exact_Native | 100663296 |    620x |   2.329 ms | 0.47% |   2.304 ms | 0.43% |  43.687G |    620x |   2.321 ms | rel 3.91e-16 |   0.0001% (90) |
|          tanh | Narrow | uFP64_Exact_Native | 100663296 |    458x |   2.766 ms | 0.35% |   2.741 ms | 0.29% |  36.725G |    458x |   2.744 ms | rel 2.49e-16 |  0.0002% (202) |
|         asinh | Narrow | uFP64_Exact_Native | 100663296 |    376x |   4.164 ms | 0.40% |   4.138 ms | 0.37% |  24.326G |    376x |   4.140 ms | rel 2.44e-16 |  0.0002% (193) |
|         acosh | Narrow | uFP64_Exact_Native | 100663296 |    676x |   4.785 ms | 0.27% |   4.760 ms | 0.25% |  21.149G |    676x |   4.768 ms | rel 3.55e-16 |  0.0002% (189) |
|         atanh | Narrow | uFP64_Exact_Native | 100663296 |    372x |   4.588 ms | 0.62% |   4.563 ms | 0.61% |  22.062G |    372x |   4.555 ms | rel 3.98e-16 |  0.0008% (757) |
|           erf | Narrow | uFP64_Exact_Native | 100663296 |    538x |   2.936 ms | 0.46% |   2.909 ms | 0.43% |  34.601G |    538x |   2.919 ms | rel 2.25e-16 |  0.0002% (189) |
|          erfc | Narrow | uFP64_Exact_Native | 100663296 |    532x |   3.107 ms | 0.48% |   3.082 ms | 0.46% |  32.659G |    532x |   3.101 ms | rel 2.34e-16 | 0.0015% (1515) |
|         erfcx | Narrow | uFP64_Exact_Native | 100663296 |    798x |   2.512 ms | 0.51% |   2.487 ms | 0.45% |  40.473G |    798x |   2.502 ms | rel 3.57e-16 |   0.0000% (40) |
|        erfinv | Narrow | uFP64_Exact_Native | 100663296 |    398x |   3.921 ms | 0.69% |   3.896 ms | 0.68% |  25.838G |    398x |   3.884 ms | rel 4.54e-16 |    0.0000% (4) |
|       erfcinv | Narrow | uFP64_Exact_Native | 100663296 |    438x |   3.582 ms | 0.29% |   3.557 ms | 0.27% |  28.296G |    438x |   3.553 ms | rel 5.58e-16 |    0.0000% (3) |
|       normcdf | Narrow | uFP64_Exact_Native | 100663296 |    562x |   3.309 ms | 0.65% |   3.285 ms | 0.64% |  30.647G |    562x |   3.303 ms | rel 3.25e-16 |  0.0002% (181) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 100663296 |    372x |   3.862 ms | 0.61% |   3.836 ms | 0.51% |  26.242G |    372x |   3.829 ms | rel 1.09e-13 |    0.0000% (9) |
|        lgamma | Narrow | uFP64_Exact_Native | 100663296 |    638x |   8.276 ms | 0.20% |   8.251 ms | 0.19% |  12.199G |    638x |   8.246 ms | rel 3.87e-16 |  0.0001% (110) |
|        tgamma | Narrow | uFP64_Exact_Native | 100663296 |    478x |   4.345 ms | 0.38% |   4.320 ms | 0.34% |  23.302G |    478x |   4.317 ms | rel 3.40e-16 |   0.0001% (74) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 100663296 |    666x |   2.237 ms | 0.61% |   2.210 ms | 0.42% |  45.539G |    666x |   2.226 ms | rel 2.08e-16 |    0.0000% (6) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 100663296 |    584x |   2.529 ms | 0.33% |   2.504 ms | 0.18% |  40.196G |    584x |   2.516 ms | rel 4.30e-16 |    0.0000% (8) |
|            j0 | Narrow | uFP64_Exact_Native | 100663296 |    602x |   2.917 ms | 0.29% |   2.892 ms | 0.30% |  34.810G |    602x |   2.911 ms | rel 5.91e-16 |   0.0000% (26) |
|            j1 | Narrow | uFP64_Exact_Native | 100663296 |    472x |   3.189 ms | 0.36% |   3.164 ms | 0.29% |  31.813G |    472x |   3.170 ms | rel 2.29e-16 |   0.0001% (78) |
|            y0 | Narrow | uFP64_Exact_Native | 100663296 |    398x |   4.135 ms | 0.26% |   4.110 ms | 0.20% |  24.494G |    398x |   4.105 ms | rel 4.94e-16 |  0.0001% (115) |
|            y1 | Narrow | uFP64_Exact_Native | 100663296 |    568x |   4.277 ms | 0.24% |   4.251 ms | 0.21% |  23.680G |    568x |   4.249 ms | rel 5.40e-16 |  0.0002% (207) |
|            jn | Narrow | uFP64_Exact_Native | 100663296 |    506x |  25.061 ms | 0.02% |  25.036 ms | 0.01% |   4.021G |    506x |  25.035 ms | rel 4.24e-16 |   0.0000% (13) |
|            yn | Narrow | uFP64_Exact_Native | 100663296 |    588x |  15.186 ms | 0.69% |  15.160 ms | 0.69% |   6.640G |    588x |  15.200 ms | rel 7.72e-16 |   0.0001% (55) |
|           log |   Wide | uFP64_Exact_Native | 100663296 |    986x |   3.387 ms | 0.87% |   3.363 ms | 0.86% |  29.936G |    986x |   3.378 ms |        0 ULP |  0.0008% (804) |
|          log2 |   Wide | uFP64_Exact_Native | 100663296 |    716x |   3.544 ms | 0.86% |   3.519 ms | 0.85% |  28.606G |    716x |   3.532 ms | rel 2.50e-14 |  0.0006% (648) |
|         log10 |   Wide | uFP64_Exact_Native | 100663296 |    604x |   3.639 ms | 0.83% |   3.615 ms | 0.83% |  27.845G |    604x |   3.639 ms | rel 2.68e-14 | 0.0010% (1020) |
|         log1p |   Wide | uFP64_Exact_Native | 100663296 |    692x |   5.741 ms | 0.29% |   5.716 ms | 0.28% |  17.610G |    692x |   5.702 ms |        0 ULP |  0.0006% (588) |
|           exp |   Wide | uFP64_Exact_Native | 100663296 |    412x |   1.965 ms | 0.64% |   1.939 ms | 0.49% |  51.902G |    412x |   1.941 ms | rel 1.98e-16 |   0.0000% (36) |
|          exp2 |   Wide | uFP64_Exact_Native | 100663296 |    586x |   2.114 ms | 0.33% |   2.089 ms | 0.22% |  48.185G |    586x |   2.088 ms | rel 2.03e-16 |   0.0001% (84) |
|         exp10 |   Wide | uFP64_Exact_Native | 100663296 |    352x |   2.073 ms | 0.34% |   2.048 ms | 0.09% |  49.155G |    352x |   2.046 ms | rel 3.90e-16 |   0.0000% (24) |
|         expm1 |   Wide | uFP64_Exact_Native | 100663296 |    398x |   2.505 ms | 0.55% |   2.481 ms | 0.49% |  40.581G |    398x |   2.473 ms | rel 1.98e-16 |  0.0003% (288) |
|           sin |   Wide | uFP64_Exact_Native | 100663296 |    476x |   2.378 ms | 0.46% |   2.353 ms | 0.40% |  42.772G |    476x |   2.369 ms | rel 1.32e-15 | 0.0021% (2124) |
|           cos |   Wide | uFP64_Exact_Native | 100663296 |    502x |   2.326 ms | 0.43% |   2.302 ms | 0.37% |  43.736G |    502x |   2.299 ms | rel 2.84e-16 | 0.0021% (2100) |
|           tan |   Wide | uFP64_Exact_Native | 100663296 |    514x |   2.968 ms | 0.47% |   2.943 ms | 0.42% |  34.203G |    514x |   2.936 ms | rel 2.93e-16 | 0.0035% (3516) |
|        sincos |   Wide | uFP64_Exact_Native | 100663296 |    756x |   3.318 ms | 0.49% |   3.294 ms | 0.46% |  30.563G |    756x |   3.288 ms | rel 3.56e-16 | 0.0042% (4224) |
|         sinpi |   Wide | uFP64_Exact_Native | 100663296 |    532x |   2.258 ms | 0.41% |   2.233 ms | 0.21% |  45.082G |    532x |   2.230 ms | rel 6.21e-16 |  0.0002% (156) |
|         cospi |   Wide | uFP64_Exact_Native | 100663296 |    594x |   2.301 ms | 0.38% |   2.277 ms | 0.26% |  44.214G |    594x |   2.273 ms | rel 4.34e-16 |  0.0002% (180) |
|      sincospi |   Wide | uFP64_Exact_Native | 100663296 |    664x |   3.149 ms | 0.35% |   3.125 ms | 0.31% |  32.214G |    664x |   3.121 ms | rel 1.82e-15 | 0.0012% (1224) |
|          atan |   Wide | uFP64_Exact_Native | 100663296 |    588x |   2.754 ms | 0.44% |   2.729 ms | 0.39% |  36.882G |    588x |   2.727 ms | rel 8.48e-16 |  0.0002% (240) |
|         atan2 |   Wide | uFP64_Exact_Native | 100663296 |    484x |   2.916 ms | 0.55% |   2.888 ms | 0.39% |  34.860G |    484x |   2.884 ms | rel 6.53e-16 |  0.0003% (336) |
|          asin |   Wide | uFP64_Exact_Native | 100663296 |    430x |   5.232 ms | 0.10% |   5.207 ms | 0.06% |  19.331G |    430x |   5.205 ms | rel 2.03e-15 |   0.0000% (24) |
|          acos |   Wide | uFP64_Exact_Native | 100663296 |    588x |   5.687 ms | 0.12% |   5.661 ms | 0.03% |  17.781G |    588x |   5.659 ms | rel 2.86e-16 |   0.0000% (24) |
|           pow |   Wide | uFP64_Exact_Native | 100663296 |    780x |   8.447 ms | 0.44% |   8.422 ms | 0.43% |  11.952G |    780x |   8.413 ms | rel 3.90e-16 | 0.0063% (6348) |
|          powi |   Wide | uFP64_Exact_Native | 100663296 |    470x |   1.494 ms | 0.34% |   1.470 ms | 0.31% |  68.460G |    470x |   1.471 ms | rel 6.62e-13 |   0.0001% (72) |
|          cbrt |   Wide | uFP64_Exact_Native | 100663296 |    448x |   1.372 ms | 0.62% |   1.347 ms | 0.21% |  74.708G |    448x |   1.360 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 100663296 |    388x |   1.591 ms | 0.32% |   1.565 ms | 0.05% |  64.304G |    388x |   1.564 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 100663296 |    358x |   1.376 ms | 0.75% |   1.352 ms | 0.60% |  74.467G |    388x |   1.347 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 100663296 |    348x |   1.587 ms | 0.06% |   1.564 ms | 0.05% |  64.359G |    348x |   1.563 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 100663296 |    578x |   1.601 ms | 0.46% |   1.576 ms | 0.06% |  63.865G |    578x |   1.574 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 100663296 |    390x |   1.820 ms | 0.26% |   1.796 ms | 0.06% |  56.055G |    390x |   1.794 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 100663296 |    318x |   1.776 ms | 0.44% |   1.751 ms | 0.05% |  57.502G |    318x |   1.749 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 100663296 |    406x |   2.008 ms | 0.20% |   1.984 ms | 0.05% |  50.740G |    406x |   1.982 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 100663296 |    562x |   2.265 ms | 0.25% |   2.241 ms | 0.03% |  44.920G |    562x |   2.239 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 100663296 |    370x |   2.477 ms | 0.23% |   2.452 ms | 0.02% |  41.051G |    370x |   2.451 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 100663296 |    388x |   3.524 ms | 0.35% |   3.500 ms | 0.31% |  28.761G |    388x |   3.493 ms | rel 4.23e-16 |  0.0001% (132) |
|          cosh |   Wide | uFP64_Exact_Native | 100663296 |    402x |   2.683 ms | 0.53% |   2.658 ms | 0.48% |  37.875G |    402x |   2.660 ms | rel 2.10e-16 |   0.0001% (72) |
|          tanh |   Wide | uFP64_Exact_Native | 100663296 |    572x |   3.319 ms | 0.24% |   3.295 ms | 0.22% |  30.546G |    572x |   3.293 ms | rel 6.44e-16 |  0.0001% (132) |
|         asinh |   Wide | uFP64_Exact_Native | 100663296 |    622x |   4.660 ms | 0.97% |   4.635 ms | 0.97% |  21.720G |    622x |   4.645 ms | rel 3.42e-15 |   0.0001% (84) |
|         acosh |   Wide | uFP64_Exact_Native | 100663296 |    610x |   5.157 ms | 0.40% |   5.132 ms | 0.39% |  19.615G |    610x |   5.138 ms | rel 3.73e-16 |  0.0002% (156) |
|         atanh |   Wide | uFP64_Exact_Native | 100663296 |    426x |   4.169 ms | 0.35% |   4.144 ms | 0.29% |  24.293G |    426x |   4.146 ms | rel 3.15e-15 |  0.0007% (720) |
|           erf |   Wide | uFP64_Exact_Native | 100663296 |    872x |   5.941 ms | 0.44% |   5.917 ms | 0.44% |  17.013G |    872x |   5.911 ms | rel 6.02e-16 |  0.0006% (576) |
|          erfc |   Wide | uFP64_Exact_Native | 100663296 |    786x |   6.609 ms | 0.80% |   6.584 ms | 0.79% |  15.290G |    786x |   6.555 ms | rel 3.59e-16 | 0.0016% (1620) |
|         erfcx |   Wide | uFP64_Exact_Native | 100663296 |    504x |   9.513 ms | 0.09% |   9.487 ms | 0.07% |  10.610G |    504x |   9.484 ms | rel 3.49e-16 |  0.0001% (132) |
|        erfinv |   Wide | uFP64_Exact_Native | 100663296 |    480x |   7.105 ms | 0.14% |   7.079 ms | 0.02% |  14.221G |    480x |   7.075 ms | rel 7.62e-15 |   0.0000% (12) |
|       erfcinv |   Wide | uFP64_Exact_Native | 100663296 |    346x |   6.072 ms | 0.18% |   6.047 ms | 0.15% |  16.646G |    346x |   6.047 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 100663296 |    696x |   7.601 ms | 0.52% |   7.576 ms | 0.51% |  13.287G |    696x |   7.555 ms | rel 2.20e-16 |  0.0005% (504) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 100663296 |    544x |   7.524 ms | 0.08% |   7.500 ms | 0.07% |  13.422G |    544x |   7.495 ms | rel 1.39e-15 |   0.0000% (12) |
|        lgamma |   Wide | uFP64_Exact_Native | 100663296 |    664x |  19.300 ms | 0.25% |  19.275 ms | 0.25% |   5.222G |    664x |  19.268 ms | rel 4.29e-16 |  0.0002% (156) |
|        tgamma |   Wide | uFP64_Exact_Native | 100663296 |    638x |  23.477 ms | 0.17% |  23.452 ms | 0.17% |   4.292G |    638x |  23.426 ms | rel 3.42e-16 |  0.0002% (228) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 100663296 |    494x |   8.078 ms | 0.13% |   8.052 ms | 0.11% |  12.501G |    494x |   8.051 ms | rel 3.59e-16 |   0.0000% (12) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 100663296 |    368x |   8.272 ms | 0.07% |   8.247 ms | 0.01% |  12.206G |    368x |   8.303 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 100663296 |    788x |  10.308 ms | 0.26% |  10.282 ms | 0.25% |   9.790G |    788x |  10.275 ms | rel 1.15e-14 |  0.0005% (504) |
|            j1 |   Wide | uFP64_Exact_Native | 100663296 |    750x |  10.753 ms | 0.32% |  10.727 ms | 0.31% |   9.384G |    750x |  10.624 ms | rel 9.83e-13 | 0.0011% (1116) |
|            y0 |   Wide | uFP64_Exact_Native | 100663296 |    964x |  13.868 ms | 0.40% |  13.843 ms | 0.40% |   7.272G |    964x |  13.832 ms | rel 2.01e-13 | 0.0023% (2292) |
|            y1 |   Wide | uFP64_Exact_Native | 100663296 |    894x |  11.988 ms | 0.38% |  11.962 ms | 0.38% |   8.415G |    894x |  11.954 ms | rel 1.41e-14 |  0.0006% (576) |
|            jn |   Wide | uFP64_Exact_Native | 100663296 |    214x |  70.086 ms | 0.15% |  70.058 ms | 0.15% |   1.437G |    214x |  70.033 ms | rel 4.62e-13 |  0.0006% (600) |
|            yn |   Wide | uFP64_Exact_Native | 100663296 |    420x |  35.673 ms | 0.16% |  35.645 ms | 0.16% |   2.824G |    420x |  35.619 ms | rel 6.55e-16 |  0.0003% (276) |
