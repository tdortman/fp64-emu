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
Run:  [1/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.067597ms GPU, 2.081821ms CPU, 0.82s total GPU, 0.85s total wall, 398x 
Pass: Batch: 2.084679ms GPU, 0.83s total GPU, 0.83s total wall, 398x
Run:  [2/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.437386ms GPU, 0.451596ms CPU, 0.19s total GPU, 0.22s total wall, 432x 
Pass: Batch: 0.443741ms GPU, 0.52s total GPU, 0.52s total wall, 1177x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.895875ms GPU, 0.911069ms CPU, 0.32s total GPU, 0.34s total wall, 354x 
Pass: Batch: 0.899883ms GPU, 0.52s total GPU, 0.52s total wall, 578x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.108676ms GPU, 1.122850ms CPU, 0.38s total GPU, 0.41s total wall, 344x 
Pass: Batch: 1.110341ms GPU, 0.52s total GPU, 0.52s total wall, 469x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040959ms GPU, 0.055604ms CPU, 0.01s total GPU, 0.03s total wall, 286x 
Pass: Batch: 0.038880ms GPU, 1.44s total GPU, 1.44s total wall, 37155x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.859404ms GPU, 0.873647ms CPU, 0.35s total GPU, 0.38s total wall, 406x 
Pass: Batch: 0.864540ms GPU, 0.52s total GPU, 0.52s total wall, 603x
Run:  [7/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.235606ms GPU, 0.249376ms CPU, 0.19s total GPU, 0.25s total wall, 814x 
Pass: Batch: 0.232810ms GPU, 0.52s total GPU, 0.52s total wall, 2218x
Run:  [8/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.304149ms GPU, 1.318397ms CPU, 0.40s total GPU, 0.43s total wall, 308x 
Pass: Batch: 1.299167ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [9/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.930535ms GPU, 0.944273ms CPU, 0.51s total GPU, 0.55s total wall, 546x 
Pass: Batch: 0.954086ms GPU, 0.52s total GPU, 0.52s total wall, 549x
Run:  [10/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.418925ms GPU, 0.432780ms CPU, 0.17s total GPU, 0.21s total wall, 414x 
Pass: Batch: 0.425483ms GPU, 0.51s total GPU, 0.51s total wall, 1209x
Run:  [11/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.474020ms GPU, 0.487656ms CPU, 0.27s total GPU, 0.31s total wall, 564x 
Pass: Batch: 0.482516ms GPU, 0.52s total GPU, 0.52s total wall, 1085x
Run:  [12/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.375287ms GPU, 0.388828ms CPU, 0.14s total GPU, 0.17s total wall, 370x 
Pass: Batch: 0.380054ms GPU, 0.53s total GPU, 0.53s total wall, 1388x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.272041ms GPU, 1.285539ms CPU, 0.63s total GPU, 0.67s total wall, 498x 
Pass: Batch: 1.275267ms GPU, 0.64s total GPU, 0.64s total wall, 498x
Run:  [14/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.857519ms GPU, 0.870981ms CPU, 0.34s total GPU, 0.37s total wall, 398x 
Pass: Batch: 0.862783ms GPU, 0.52s total GPU, 0.52s total wall, 604x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.953886ms GPU, 1.967553ms CPU, 0.61s total GPU, 0.63s total wall, 310x 
Pass: Batch: 1.960828ms GPU, 0.61s total GPU, 0.61s total wall, 310x
Run:  [16/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.173307ms GPU, 2.186974ms CPU, 0.83s total GPU, 0.86s total wall, 384x 
Pass: Batch: 2.172416ms GPU, 0.83s total GPU, 0.83s total wall, 384x
Run:  [17/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.378978ms GPU, 0.392725ms CPU, 0.02s total GPU, 0.02s total wall, 42x 
Pass: Batch: 0.389407ms GPU, 0.53s total GPU, 0.53s total wall, 1360x
Run:  [18/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.523817ms GPU, 0.537558ms CPU, 0.22s total GPU, 0.25s total wall, 412x 
Pass: Batch: 0.530800ms GPU, 0.52s total GPU, 0.52s total wall, 984x
Run:  [19/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.772530ms GPU, 0.786022ms CPU, 0.26s total GPU, 0.28s total wall, 334x 
Pass: Batch: 0.777638ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [20/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.905362ms GPU, 1.919001ms CPU, 0.62s total GPU, 0.65s total wall, 326x 
Pass: Batch: 1.908984ms GPU, 0.62s total GPU, 0.62s total wall, 326x
Run:  [21/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.304726ms GPU, 1.318515ms CPU, 0.43s total GPU, 0.45s total wall, 326x 
Pass: Batch: 1.299060ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.266240ms GPU, 0.279689ms CPU, 0.01s total GPU, 0.01s total wall, 26x 
Pass: Batch: 0.276572ms GPU, 0.54s total GPU, 0.54s total wall, 1944x
Run:  [23/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.080859ms GPU, 1.094509ms CPU, 0.37s total GPU, 0.40s total wall, 346x 
Pass: Batch: 1.084729ms GPU, 0.53s total GPU, 0.53s total wall, 485x
Run:  [24/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.176487ms GPU, 0.190024ms CPU, 0.07s total GPU, 0.11s total wall, 416x 
Pass: Batch: 0.174746ms GPU, 0.52s total GPU, 0.52s total wall, 2960x
Run:  [25/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.312455ms GPU, 0.326046ms CPU, 0.19s total GPU, 0.24s total wall, 608x 
Pass: Batch: 0.313412ms GPU, 0.52s total GPU, 0.52s total wall, 1667x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.350301ms GPU, 0.363966ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.343883ms GPU, 0.51s total GPU, 0.51s total wall, 1479x
Run:  [27/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.854686ms GPU, 1.868478ms CPU, 0.56s total GPU, 0.59s total wall, 304x 
Pass: Batch: 1.859941ms GPU, 0.57s total GPU, 0.57s total wall, 304x
Run:  [28/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.873936ms GPU, 0.887367ms CPU, 0.33s total GPU, 0.36s total wall, 380x 
Pass: Batch: 0.876786ms GPU, 0.52s total GPU, 0.52s total wall, 593x
Run:  [29/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 1.990402ms GPU, 2.004001ms CPU, 0.78s total GPU, 0.81s total wall, 394x 
Pass: Batch: 1.996231ms GPU, 0.79s total GPU, 0.79s total wall, 394x
Run:  [30/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.769680ms GPU, 0.783358ms CPU, 0.24s total GPU, 0.26s total wall, 306x 
Pass: Batch: 0.778140ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [31/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.160262ms GPU, 0.173928ms CPU, 0.06s total GPU, 0.09s total wall, 368x 
Pass: Batch: 0.159126ms GPU, 0.51s total GPU, 0.51s total wall, 3230x
Run:  [32/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.358701ms GPU, 0.372117ms CPU, 0.02s total GPU, 0.03s total wall, 68x 
Pass: Batch: 0.358555ms GPU, 0.52s total GPU, 0.52s total wall, 1438x
Run:  [33/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.382976ms GPU, 0.397115ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.375723ms GPU, 0.51s total GPU, 0.51s total wall, 1359x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.759941ms GPU, 0.773432ms CPU, 0.34s total GPU, 0.37s total wall, 444x 
Pass: Batch: 0.764954ms GPU, 0.52s total GPU, 0.52s total wall, 682x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.456862ms GPU, 0.471069ms CPU, 0.01s total GPU, 0.01s total wall, 26x 
Pass: Batch: 0.454268ms GPU, 0.52s total GPU, 0.52s total wall, 1136x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.323570ms GPU, 0.337157ms CPU, 0.15s total GPU, 0.18s total wall, 450x 
Pass: Batch: 0.325798ms GPU, 0.54s total GPU, 0.54s total wall, 1652x
Run:  [37/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.726162ms GPU, 0.739811ms CPU, 0.43s total GPU, 0.47s total wall, 586x 
Pass: Batch: 0.732636ms GPU, 0.52s total GPU, 0.52s total wall, 712x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.289488ms GPU, 0.303167ms CPU, 0.16s total GPU, 0.20s total wall, 540x 
Pass: Batch: 0.294156ms GPU, 0.52s total GPU, 0.52s total wall, 1780x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.223325ms GPU, 0.236867ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.215590ms GPU, 1.48s total GPU, 1.48s total wall, 6852x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.140216ms GPU, 3.154093ms CPU, 1.00s total GPU, 1.03s total wall, 320x 
Pass: Batch: 3.146093ms GPU, 1.01s total GPU, 1.01s total wall, 320x
Run:  [41/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.244511ms GPU, 1.258119ms CPU, 0.43s total GPU, 0.46s total wall, 348x 
Pass: Batch: 1.250478ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [42/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.487424ms GPU, 0.501365ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.483270ms GPU, 0.50s total GPU, 0.50s total wall, 1035x
Run:  [43/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.415744ms GPU, 0.429693ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.407573ms GPU, 0.51s total GPU, 0.51s total wall, 1256x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.242733ms GPU, 1.256437ms CPU, 0.55s total GPU, 0.59s total wall, 444x 
Pass: Batch: 1.259326ms GPU, 0.56s total GPU, 0.56s total wall, 444x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.241664ms GPU, 0.255304ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.235086ms GPU, 0.50s total GPU, 0.50s total wall, 2146x
Run:  [46/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.075776ms GPU, 0.089078ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.072667ms GPU, 0.50s total GPU, 0.50s total wall, 6884x
Run:  [47/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.569456ms GPU, 1.583001ms CPU, 0.57s total GPU, 0.60s total wall, 366x 
Pass: Batch: 1.603142ms GPU, 0.59s total GPU, 0.59s total wall, 366x
Run:  [48/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.133955ms GPU, 3.147671ms CPU, 1.12s total GPU, 1.15s total wall, 358x 
Pass: Batch: 3.152207ms GPU, 1.13s total GPU, 1.13s total wall, 358x
Run:  [49/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.468725ms GPU, 3.482547ms CPU, 1.13s total GPU, 1.16s total wall, 326x 
Pass: Batch: 3.470685ms GPU, 1.13s total GPU, 1.13s total wall, 326x
Run:  [50/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.369851ms GPU, 0.383339ms CPU, 0.12s total GPU, 0.14s total wall, 320x 
Pass: Batch: 0.374879ms GPU, 0.53s total GPU, 0.53s total wall, 1408x
Run:  [51/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.328213ms GPU, 1.341778ms CPU, 0.49s total GPU, 0.52s total wall, 370x 
Pass: Batch: 1.338711ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.852983ms GPU, 0.866518ms CPU, 0.34s total GPU, 0.38s total wall, 404x 
Pass: Batch: 0.858856ms GPU, 0.52s total GPU, 0.52s total wall, 607x
Run:  [53/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.724064ms GPU, 0.737669ms CPU, 0.31s total GPU, 0.34s total wall, 422x 
Pass: Batch: 0.730627ms GPU, 0.52s total GPU, 0.52s total wall, 716x
Run:  [54/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.310554ms GPU, 1.324119ms CPU, 0.36s total GPU, 0.38s total wall, 272x 
Pass: Batch: 1.304739ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.379124ms GPU, 2.392706ms CPU, 0.92s total GPU, 0.95s total wall, 386x 
Pass: Batch: 2.409459ms GPU, 0.93s total GPU, 0.93s total wall, 386x
Run:  [56/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.145408ms GPU, 0.159213ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.142332ms GPU, 0.51s total GPU, 0.51s total wall, 3577x
Run:  [57/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.143360ms GPU, 0.156791ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.139945ms GPU, 0.51s total GPU, 0.51s total wall, 3626x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.158909ms GPU, 4.172651ms CPU, 1.66s total GPU, 1.69s total wall, 400x 
Pass: Batch: 4.186532ms GPU, 1.67s total GPU, 1.67s total wall, 400x
Run:  [59/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.343753ms GPU, 0.357325ms CPU, 0.19s total GPU, 0.24s total wall, 564x 
Pass: Batch: 0.346989ms GPU, 0.52s total GPU, 0.52s total wall, 1497x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.078496ms GPU, 1.092102ms CPU, 0.35s total GPU, 0.37s total wall, 320x 
Pass: Batch: 1.077282ms GPU, 0.52s total GPU, 0.52s total wall, 486x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.778785ms GPU, 0.792387ms CPU, 0.28s total GPU, 0.30s total wall, 356x 
Pass: Batch: 0.780752ms GPU, 0.52s total GPU, 0.52s total wall, 667x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.369547ms GPU, 0.383080ms CPU, 0.17s total GPU, 0.21s total wall, 472x 
Pass: Batch: 0.375193ms GPU, 0.52s total GPU, 0.52s total wall, 1395x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.272570ms GPU, 0.286159ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.274818ms GPU, 0.52s total GPU, 0.52s total wall, 1896x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.254411ms GPU, 0.268033ms CPU, 0.06s total GPU, 0.08s total wall, 250x 
Pass: Batch: 0.256968ms GPU, 0.52s total GPU, 0.52s total wall, 2025x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.092169ms GPU, 0.105867ms CPU, 0.04s total GPU, 0.07s total wall, 438x 
Pass: Batch: 0.095819ms GPU, 0.54s total GPU, 0.54s total wall, 5644x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.203762ms GPU, 0.217449ms CPU, 0.09s total GPU, 0.13s total wall, 450x 
Pass: Batch: 0.199657ms GPU, 0.51s total GPU, 0.51s total wall, 2579x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.196722ms GPU, 0.210405ms CPU, 0.01s total GPU, 0.01s total wall, 36x 
Pass: Batch: 0.196970ms GPU, 0.51s total GPU, 0.51s total wall, 2608x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.163157ms GPU, 1.176596ms CPU, 0.38s total GPU, 0.40s total wall, 324x 
Pass: Batch: 1.165635ms GPU, 0.52s total GPU, 0.52s total wall, 447x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.040384ms GPU, 1.054127ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.036102ms GPU, 0.52s total GPU, 0.52s total wall, 500x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.174803ms GPU, 2.188443ms CPU, 0.70s total GPU, 0.72s total wall, 320x 
Pass: Batch: 2.181472ms GPU, 0.70s total GPU, 0.70s total wall, 320x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.274476ms GPU, 0.288832ms CPU, 0.03s total GPU, 0.04s total wall, 114x 
Pass: Batch: 0.279624ms GPU, 0.53s total GPU, 0.53s total wall, 1891x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.092175ms GPU, 0.105802ms CPU, 0.04s total GPU, 0.08s total wall, 480x 
Pass: Batch: 0.096120ms GPU, 0.53s total GPU, 0.53s total wall, 5521x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.001043ms GPU, 0.013097ms CPU, 0.00s total GPU, 0.03s total wall, 332x 
Pass: Batch: 0.000033ms GPU, 1.46s total GPU, 1.46s total wall, 44294678x
Skip: N/A
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.410405ms GPU, 1.426320ms CPU, 0.63s total GPU, 0.67s total wall, 448x 
Pass: Batch: 1.426350ms GPU, 0.64s total GPU, 0.64s total wall, 448x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.195026ms GPU, 0.208309ms CPU, 0.06s total GPU, 0.08s total wall, 300x 
Pass: Batch: 0.200459ms GPU, 0.53s total GPU, 0.53s total wall, 2625x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.029168ms GPU, 1.042656ms CPU, 0.35s total GPU, 0.37s total wall, 338x 
Pass: Batch: 1.030002ms GPU, 0.52s total GPU, 0.52s total wall, 506x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.937679ms GPU, 0.951345ms CPU, 0.37s total GPU, 0.40s total wall, 398x 
Pass: Batch: 0.937141ms GPU, 0.52s total GPU, 0.52s total wall, 555x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.848923ms GPU, 1.862405ms CPU, 0.58s total GPU, 0.61s total wall, 316x 
Pass: Batch: 1.850245ms GPU, 0.58s total GPU, 0.58s total wall, 316x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.444223ms GPU, 2.457780ms CPU, 0.73s total GPU, 0.76s total wall, 300x 
Pass: Batch: 2.439912ms GPU, 0.73s total GPU, 0.73s total wall, 300x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.451578ms GPU, 2.465083ms CPU, 0.78s total GPU, 0.81s total wall, 320x 
Pass: Batch: 2.449414ms GPU, 0.78s total GPU, 0.78s total wall, 320x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.576233ms GPU, 1.589722ms CPU, 0.75s total GPU, 0.79s total wall, 476x 
Pass: Batch: 1.571535ms GPU, 0.75s total GPU, 0.75s total wall, 476x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.487444ms GPU, 0.501013ms CPU, 0.38s total GPU, 0.44s total wall, 788x 
Pass: Batch: 0.502378ms GPU, 0.52s total GPU, 0.52s total wall, 1041x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.364771ms GPU, 0.378422ms CPU, 0.18s total GPU, 0.22s total wall, 488x 
Pass: Batch: 0.370215ms GPU, 0.52s total GPU, 0.52s total wall, 1418x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.266377ms GPU, 0.279887ms CPU, 0.01s total GPU, 0.01s total wall, 30x 
Pass: Batch: 0.267484ms GPU, 0.52s total GPU, 0.52s total wall, 1937x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.496375ms GPU, 0.510063ms CPU, 0.19s total GPU, 0.22s total wall, 392x 
Pass: Batch: 0.501714ms GPU, 0.52s total GPU, 0.52s total wall, 1042x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.364842ms GPU, 0.378735ms CPU, 0.21s total GPU, 0.25s total wall, 572x 
Pass: Batch: 0.370675ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.266411ms GPU, 0.280058ms CPU, 0.04s total GPU, 0.05s total wall, 140x 
Pass: Batch: 0.267418ms GPU, 0.52s total GPU, 0.52s total wall, 1938x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.761251ms GPU, 4.774739ms CPU, 1.26s total GPU, 1.28s total wall, 264x 
Pass: Batch: 4.756639ms GPU, 1.26s total GPU, 1.26s total wall, 264x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.063270ms GPU, 5.076797ms CPU, 1.58s total GPU, 1.60s total wall, 312x 
Pass: Batch: 5.059016ms GPU, 1.58s total GPU, 1.58s total wall, 312x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.061990ms GPU, 5.076755ms CPU, 1.67s total GPU, 1.70s total wall, 330x 
Pass: Batch: 5.059453ms GPU, 1.67s total GPU, 1.67s total wall, 330x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.298098ms GPU, 8.312936ms CPU, 3.35s total GPU, 3.38s total wall, 404x 
Pass: Batch: 8.295315ms GPU, 3.35s total GPU, 3.35s total wall, 404x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.584563ms GPU, 2.599380ms CPU, 1.18s total GPU, 1.21s total wall, 456x 
Pass: Batch: 2.581794ms GPU, 1.18s total GPU, 1.18s total wall, 456x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.746459ms GPU, 2.761263ms CPU, 0.90s total GPU, 0.92s total wall, 326x 
Pass: Batch: 2.743777ms GPU, 0.89s total GPU, 0.89s total wall, 326x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.190776ms GPU, 3.205561ms CPU, 1.38s total GPU, 1.41s total wall, 432x 
Pass: Batch: 3.188068ms GPU, 1.38s total GPU, 1.38s total wall, 432x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.145850ms GPU, 3.160711ms CPU, 1.01s total GPU, 1.04s total wall, 322x 
Pass: Batch: 3.143330ms GPU, 1.01s total GPU, 1.01s total wall, 322x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.146200ms GPU, 3.160937ms CPU, 1.39s total GPU, 1.43s total wall, 442x 
Pass: Batch: 3.143335ms GPU, 1.39s total GPU, 1.39s total wall, 442x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.324381ms GPU, 4.339211ms CPU, 1.34s total GPU, 1.36s total wall, 310x 
Pass: Batch: 4.322023ms GPU, 1.34s total GPU, 1.34s total wall, 310x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.021345ms GPU, 4.036208ms CPU, 1.43s total GPU, 1.46s total wall, 356x 
Pass: Batch: 4.018518ms GPU, 1.43s total GPU, 1.43s total wall, 356x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.849341ms GPU, 5.864124ms CPU, 4.02s total GPU, 4.08s total wall, 688x 
Pass: Batch: 5.845962ms GPU, 4.02s total GPU, 4.02s total wall, 688x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.434214ms GPU, 13.449043ms CPU, 6.13s total GPU, 6.16s total wall, 456x 
Pass: Batch: 13.431983ms GPU, 6.12s total GPU, 6.13s total wall, 456x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.162664ms GPU, 2.177424ms CPU, 0.96s total GPU, 1.00s total wall, 446x 
Pass: Batch: 2.159788ms GPU, 0.96s total GPU, 0.96s total wall, 446x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.390336ms GPU, 2.405007ms CPU, 0.81s total GPU, 0.83s total wall, 338x 
Pass: Batch: 2.387677ms GPU, 0.81s total GPU, 0.81s total wall, 338x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.598293ms GPU, 1.613015ms CPU, 0.48s total GPU, 0.50s total wall, 300x 
Pass: Batch: 1.595314ms GPU, 0.52s total GPU, 0.52s total wall, 329x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.345765ms GPU, 3.360501ms CPU, 1.33s total GPU, 1.36s total wall, 398x 
Pass: Batch: 3.343015ms GPU, 1.33s total GPU, 1.33s total wall, 398x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.023480ms GPU, 6.038346ms CPU, 1.82s total GPU, 1.84s total wall, 302x 
Pass: Batch: 6.020737ms GPU, 1.82s total GPU, 1.82s total wall, 302x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.947957ms GPU, 9.962817ms CPU, 3.42s total GPU, 3.45s total wall, 344x 
Pass: Batch: 9.945805ms GPU, 3.42s total GPU, 3.42s total wall, 344x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 4.916590ms GPU, 4.931517ms CPU, 1.60s total GPU, 1.63s total wall, 326x 
Pass: Batch: 4.913919ms GPU, 1.60s total GPU, 1.60s total wall, 326x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236278ms GPU, 5.251056ms CPU, 1.58s total GPU, 1.60s total wall, 302x 
Pass: Batch: 5.233650ms GPU, 1.58s total GPU, 1.58s total wall, 302x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236464ms GPU, 5.251257ms CPU, 1.91s total GPU, 1.93s total wall, 364x 
Pass: Batch: 5.233709ms GPU, 1.91s total GPU, 1.91s total wall, 364x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 8.562626ms GPU, 8.577437ms CPU, 2.86s total GPU, 2.88s total wall, 334x 
Pass: Batch: 8.559821ms GPU, 2.86s total GPU, 2.86s total wall, 334x
Fail: Unexpected error: bench_math/log1p/Wide/Native_FP64 produced non-finite output at lane 0
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.753706ms GPU, 2.768510ms CPU, 0.84s total GPU, 0.86s total wall, 306x 
Pass: Batch: 2.750892ms GPU, 0.84s total GPU, 0.84s total wall, 306x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 2.915130ms GPU, 2.929849ms CPU, 0.91s total GPU, 0.93s total wall, 312x 
Pass: Batch: 2.912627ms GPU, 0.91s total GPU, 0.91s total wall, 312x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.687573ms GPU, 3.702445ms CPU, 1.14s total GPU, 1.16s total wall, 308x 
Pass: Batch: 3.684891ms GPU, 1.13s total GPU, 1.13s total wall, 308x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.352182ms GPU, 3.366993ms CPU, 1.22s total GPU, 1.25s total wall, 364x 
Pass: Batch: 3.349603ms GPU, 1.22s total GPU, 1.22s total wall, 364x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.351639ms GPU, 3.366465ms CPU, 1.50s total GPU, 1.53s total wall, 448x 
Pass: Batch: 3.348939ms GPU, 1.50s total GPU, 1.50s total wall, 448x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.627074ms GPU, 5.641829ms CPU, 1.78s total GPU, 1.80s total wall, 316x 
Pass: Batch: 5.624430ms GPU, 1.78s total GPU, 1.78s total wall, 316x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.792637ms GPU, 4.807552ms CPU, 1.82s total GPU, 1.85s total wall, 380x 
Pass: Batch: 4.790153ms GPU, 1.82s total GPU, 1.82s total wall, 380x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.026690ms GPU, 6.041520ms CPU, 1.82s total GPU, 1.84s total wall, 302x 
Pass: Batch: 6.024131ms GPU, 1.82s total GPU, 1.82s total wall, 302x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 13.608624ms GPU, 13.623622ms CPU, 6.31s total GPU, 6.35s total wall, 464x 
Pass: Batch: 13.606098ms GPU, 6.31s total GPU, 6.31s total wall, 464x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.338993ms GPU, 2.353720ms CPU, 0.76s total GPU, 0.79s total wall, 326x 
Pass: Batch: 2.336112ms GPU, 0.76s total GPU, 0.76s total wall, 326x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.562089ms GPU, 2.576976ms CPU, 0.86s total GPU, 0.88s total wall, 336x 
Pass: Batch: 2.559293ms GPU, 0.86s total GPU, 0.86s total wall, 336x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.457344ms GPU, 6.472541ms CPU, 0.06s total GPU, 0.07s total wall, 10x 
Pass: Batch: 6.455460ms GPU, 0.52s total GPU, 0.52s total wall, 81x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.516896ms GPU, 3.531716ms CPU, 1.19s total GPU, 1.21s total wall, 338x 
Pass: Batch: 3.514074ms GPU, 1.19s total GPU, 1.19s total wall, 338x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.207418ms GPU, 6.222237ms CPU, 1.96s total GPU, 1.98s total wall, 316x 
Pass: Batch: 6.204231ms GPU, 1.96s total GPU, 1.96s total wall, 316x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.122539ms GPU, 10.137502ms CPU, 3.16s total GPU, 3.18s total wall, 312x 
Pass: Batch: 10.120035ms GPU, 3.16s total GPU, 3.16s total wall, 312x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.462992ms GPU, 3.477958ms CPU, 1.43s total GPU, 1.47s total wall, 414x 
Pass: Batch: 3.474190ms GPU, 1.44s total GPU, 1.44s total wall, 414x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.554910ms GPU, 3.569953ms CPU, 1.17s total GPU, 1.20s total wall, 328x 
Pass: Batch: 3.556527ms GPU, 1.17s total GPU, 1.17s total wall, 328x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.766380ms GPU, 3.781352ms CPU, 1.59s total GPU, 1.63s total wall, 422x 
Pass: Batch: 3.765906ms GPU, 1.59s total GPU, 1.59s total wall, 422x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.753403ms GPU, 5.768527ms CPU, 2.21s total GPU, 2.24s total wall, 384x 
Pass: Batch: 5.748403ms GPU, 2.21s total GPU, 2.21s total wall, 384x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.665661ms GPU, 1.680546ms CPU, 0.83s total GPU, 0.88s total wall, 496x 
Pass: Batch: 1.677584ms GPU, 0.83s total GPU, 0.83s total wall, 496x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.834866ms GPU, 1.849773ms CPU, 0.74s total GPU, 0.78s total wall, 406x 
Pass: Batch: 1.839069ms GPU, 0.75s total GPU, 0.75s total wall, 406x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.413953ms GPU, 3.428767ms CPU, 1.61s total GPU, 1.65s total wall, 472x 
Pass: Batch: 3.412450ms GPU, 1.61s total GPU, 1.61s total wall, 472x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.433094ms GPU, 4.448136ms CPU, 2.06s total GPU, 2.10s total wall, 464x 
Pass: Batch: 4.387708ms GPU, 2.04s total GPU, 2.04s total wall, 464x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.009443ms GPU, 4.024437ms CPU, 2.18s total GPU, 2.23s total wall, 544x 
Pass: Batch: 4.002473ms GPU, 2.18s total GPU, 2.18s total wall, 544x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.872979ms GPU, 9.888116ms CPU, 5.77s total GPU, 5.82s total wall, 584x 
Pass: Batch: 9.887814ms GPU, 5.77s total GPU, 5.77s total wall, 584x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.978100ms GPU, 6.992987ms CPU, 3.41s total GPU, 3.45s total wall, 488x 
Pass: Batch: 6.972564ms GPU, 3.40s total GPU, 3.40s total wall, 488x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.465427ms GPU, 8.480560ms CPU, 4.45s total GPU, 4.50s total wall, 526x 
Pass: Batch: 8.472006ms GPU, 4.46s total GPU, 4.46s total wall, 526x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.953708ms GPU, 9.968753ms CPU, 4.24s total GPU, 4.28s total wall, 426x 
Pass: Batch: 9.947237ms GPU, 4.24s total GPU, 4.24s total wall, 426x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.689301ms GPU, 2.704196ms CPU, 1.17s total GPU, 1.21s total wall, 436x 
Pass: Batch: 2.705323ms GPU, 1.18s total GPU, 1.18s total wall, 436x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.139252ms GPU, 3.154108ms CPU, 1.14s total GPU, 1.18s total wall, 364x 
Pass: Batch: 3.144532ms GPU, 1.14s total GPU, 1.14s total wall, 364x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.312677ms GPU, 10.327874ms CPU, 4.70s total GPU, 4.75s total wall, 456x 
Pass: Batch: 10.304143ms GPU, 4.70s total GPU, 4.70s total wall, 456x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.394882ms GPU, 4.409770ms CPU, 1.93s total GPU, 1.97s total wall, 440x 
Pass: Batch: 4.411895ms GPU, 1.94s total GPU, 1.94s total wall, 440x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.407488ms GPU, 6.422496ms CPU, 3.59s total GPU, 3.64s total wall, 560x 
Pass: Batch: 6.413672ms GPU, 3.59s total GPU, 3.59s total wall, 560x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.070289ms GPU, 10.085195ms CPU, 3.48s total GPU, 3.51s total wall, 346x 
Pass: Batch: 10.062706ms GPU, 3.48s total GPU, 3.48s total wall, 346x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.249772ms GPU, 4.264896ms CPU, 2.15s total GPU, 2.20s total wall, 506x 
Pass: Batch: 4.248206ms GPU, 2.15s total GPU, 2.15s total wall, 506x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.405248ms GPU, 4.420348ms CPU, 2.01s total GPU, 2.05s total wall, 456x 
Pass: Batch: 4.402715ms GPU, 2.01s total GPU, 2.01s total wall, 456x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.671090ms GPU, 4.686102ms CPU, 2.22s total GPU, 2.27s total wall, 476x 
Pass: Batch: 4.667695ms GPU, 2.22s total GPU, 2.22s total wall, 476x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.309533ms GPU, 9.324527ms CPU, 3.63s total GPU, 3.67s total wall, 390x 
Pass: Batch: 9.300982ms GPU, 3.63s total GPU, 3.63s total wall, 390x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Exact produced non-finite output at lane 0
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.737845ms GPU, 1.752991ms CPU, 0.76s total GPU, 0.81s total wall, 440x 
Pass: Batch: 1.750956ms GPU, 0.77s total GPU, 0.77s total wall, 440x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.727784ms GPU, 2.743316ms CPU, 0.86s total GPU, 0.89s total wall, 314x 
Pass: Batch: 2.722989ms GPU, 0.86s total GPU, 0.86s total wall, 314x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.287521ms GPU, 7.302592ms CPU, 2.55s total GPU, 2.58s total wall, 350x 
Pass: Batch: 7.276111ms GPU, 2.55s total GPU, 2.55s total wall, 350x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.127776ms GPU, 7.141482ms CPU, 2.94s total GPU, 2.98s total wall, 412x 
Pass: Batch: 7.132911ms GPU, 2.94s total GPU, 2.94s total wall, 412x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.080377ms GPU, 7.094123ms CPU, 3.46s total GPU, 3.50s total wall, 488x 
Pass: Batch: 7.075676ms GPU, 3.45s total GPU, 3.45s total wall, 488x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.027590ms GPU, 14.042837ms CPU, 8.50s total GPU, 8.56s total wall, 606x 
Pass: Batch: 14.039562ms GPU, 8.51s total GPU, 8.51s total wall, 606x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.257351ms GPU, 8.272470ms CPU, 3.70s total GPU, 3.74s total wall, 448x 
Pass: Batch: 8.258395ms GPU, 3.70s total GPU, 3.70s total wall, 448x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.094586ms GPU, 15.109755ms CPU, 9.24s total GPU, 9.30s total wall, 612x 
Pass: Batch: 15.059727ms GPU, 9.22s total GPU, 9.22s total wall, 612x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.001271ms GPU, 12.016749ms CPU, 4.80s total GPU, 4.84s total wall, 400x 
Pass: Batch: 11.995599ms GPU, 4.80s total GPU, 4.80s total wall, 400x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.759433ms GPU, 2.774611ms CPU, 1.15s total GPU, 1.19s total wall, 418x 
Pass: Batch: 2.776390ms GPU, 1.16s total GPU, 1.16s total wall, 418x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.100735ms GPU, 3.115818ms CPU, 1.25s total GPU, 1.29s total wall, 402x 
Pass: Batch: 3.104923ms GPU, 1.25s total GPU, 1.25s total wall, 402x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.641574ms GPU, 10.656641ms CPU, 5.53s total GPU, 5.58s total wall, 520x 
Pass: Batch: 10.630932ms GPU, 5.53s total GPU, 5.53s total wall, 520x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.460037ms GPU, 8.475269ms CPU, 3.15s total GPU, 3.18s total wall, 372x 
Pass: Batch: 8.454003ms GPU, 3.14s total GPU, 3.14s total wall, 372x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.906992ms GPU, 9.922127ms CPU, 3.90s total GPU, 3.94s total wall, 394x 
Pass: Batch: 9.899406ms GPU, 3.90s total GPU, 3.90s total wall, 394x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 37.427372ms GPU, 37.442828ms CPU, 14.97s total GPU, 15.00s total wall, 400x 
Pass: Batch: 37.402766ms GPU, 14.96s total GPU, 14.96s total wall, 400x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.239593ms GPU, 1.254597ms CPU, 0.63s total GPU, 0.67s total wall, 510x 
Pass: Batch: 1.264506ms GPU, 0.64s total GPU, 0.64s total wall, 510x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.244171ms GPU, 1.259144ms CPU, 0.44s total GPU, 0.46s total wall, 350x 
Pass: Batch: 1.249189ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.288485ms GPU, 1.303377ms CPU, 0.49s total GPU, 0.52s total wall, 378x 
Pass: Batch: 1.292799ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.318373ms GPU, 1.333309ms CPU, 0.40s total GPU, 0.42s total wall, 304x 
Pass: Batch: 1.323717ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.240384ms GPU, 1.255356ms CPU, 0.40s total GPU, 0.42s total wall, 320x 
Pass: Batch: 1.243451ms GPU, 0.52s total GPU, 0.52s total wall, 419x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.240853ms GPU, 1.255593ms CPU, 0.43s total GPU, 0.45s total wall, 344x 
Pass: Batch: 1.242830ms GPU, 0.52s total GPU, 0.52s total wall, 419x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.263186ms GPU, 1.278227ms CPU, 0.43s total GPU, 0.45s total wall, 338x 
Pass: Batch: 1.267854ms GPU, 0.52s total GPU, 0.52s total wall, 411x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.968807ms GPU, 0.983701ms CPU, 0.37s total GPU, 0.40s total wall, 378x 
Pass: Batch: 0.973534ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.963477ms GPU, 0.978533ms CPU, 0.39s total GPU, 0.42s total wall, 406x 
Pass: Batch: 0.968488ms GPU, 0.52s total GPU, 0.52s total wall, 537x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.591988ms GPU, 1.606836ms CPU, 0.51s total GPU, 0.54s total wall, 322x 
Pass: Batch: 1.597161ms GPU, 0.52s total GPU, 0.52s total wall, 327x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.486998ms GPU, 2.501863ms CPU, 0.77s total GPU, 0.80s total wall, 310x 
Pass: Batch: 2.488198ms GPU, 0.77s total GPU, 0.77s total wall, 310x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.983402ms GPU, 1.998342ms CPU, 0.61s total GPU, 0.64s total wall, 308x 
Pass: Batch: 1.989393ms GPU, 0.61s total GPU, 0.61s total wall, 308x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.762330ms GPU, 3.777282ms CPU, 1.17s total GPU, 1.20s total wall, 312x 
Pass: Batch: 3.768363ms GPU, 1.18s total GPU, 1.18s total wall, 312x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.819993ms GPU, 0.834717ms CPU, 0.31s total GPU, 0.34s total wall, 382x 
Pass: Batch: 0.825185ms GPU, 0.52s total GPU, 0.52s total wall, 631x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.805942ms GPU, 0.820867ms CPU, 0.31s total GPU, 0.34s total wall, 380x 
Pass: Batch: 0.807254ms GPU, 0.52s total GPU, 0.52s total wall, 641x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.735321ms GPU, 0.750201ms CPU, 0.25s total GPU, 0.28s total wall, 344x 
Pass: Batch: 0.740785ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.749568ms GPU, 0.765992ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.751560ms GPU, 0.52s total GPU, 0.52s total wall, 690x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.306726ms GPU, 1.321349ms CPU, 0.45s total GPU, 0.47s total wall, 342x 
Pass: Batch: 1.311240ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.494773ms GPU, 1.509753ms CPU, 0.48s total GPU, 0.51s total wall, 322x 
Pass: Batch: 1.500275ms GPU, 0.52s total GPU, 0.52s total wall, 348x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.373632ms GPU, 1.388482ms CPU, 0.46s total GPU, 0.49s total wall, 338x 
Pass: Batch: 1.372750ms GPU, 0.52s total GPU, 0.52s total wall, 380x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.361654ms GPU, 1.375227ms CPU, 0.48s total GPU, 0.51s total wall, 354x 
Pass: Batch: 1.362610ms GPU, 0.52s total GPU, 0.52s total wall, 383x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.409136ms GPU, 1.422436ms CPU, 0.49s total GPU, 0.51s total wall, 346x 
Pass: Batch: 1.408698ms GPU, 0.52s total GPU, 0.52s total wall, 371x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.234195ms GPU, 2.247815ms CPU, 0.71s total GPU, 0.73s total wall, 316x 
Pass: Batch: 2.234686ms GPU, 0.71s total GPU, 0.71s total wall, 316x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Fast produced non-finite output at lane 0
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.327057ms GPU, 1.340734ms CPU, 0.40s total GPU, 0.42s total wall, 304x 
Pass: Batch: 1.328658ms GPU, 0.52s total GPU, 0.52s total wall, 390x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.330764ms GPU, 1.344335ms CPU, 0.45s total GPU, 0.47s total wall, 338x 
Pass: Batch: 1.331161ms GPU, 0.52s total GPU, 0.52s total wall, 390x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.203957ms GPU, 2.217265ms CPU, 0.81s total GPU, 0.84s total wall, 368x 
Pass: Batch: 2.202418ms GPU, 0.81s total GPU, 0.81s total wall, 368x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.855196ms GPU, 2.868692ms CPU, 0.93s total GPU, 0.95s total wall, 324x 
Pass: Batch: 2.856916ms GPU, 0.93s total GPU, 0.93s total wall, 324x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.815428ms GPU, 2.828956ms CPU, 0.86s total GPU, 0.88s total wall, 306x 
Pass: Batch: 2.814665ms GPU, 0.86s total GPU, 0.86s total wall, 306x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.275897ms GPU, 3.289437ms CPU, 1.72s total GPU, 1.75s total wall, 524x 
Pass: Batch: 3.277320ms GPU, 1.72s total GPU, 1.72s total wall, 524x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.321694ms GPU, 2.335108ms CPU, 0.76s total GPU, 0.78s total wall, 326x 
Pass: Batch: 2.321320ms GPU, 0.76s total GPU, 0.76s total wall, 326x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.865869ms GPU, 2.879882ms CPU, 1.09s total GPU, 1.12s total wall, 380x 
Pass: Batch: 2.867170ms GPU, 1.09s total GPU, 1.09s total wall, 380x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.062068ms GPU, 4.075561ms CPU, 1.54s total GPU, 1.57s total wall, 380x 
Pass: Batch: 4.066886ms GPU, 1.55s total GPU, 1.55s total wall, 380x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.860747ms GPU, 0.874330ms CPU, 0.36s total GPU, 0.39s total wall, 418x 
Pass: Batch: 0.867798ms GPU, 0.52s total GPU, 0.52s total wall, 597x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.798165ms GPU, 0.811615ms CPU, 0.49s total GPU, 0.53s total wall, 612x 
Pass: Batch: 0.799961ms GPU, 0.51s total GPU, 0.51s total wall, 643x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.052345ms GPU, 2.065828ms CPU, 0.73s total GPU, 0.75s total wall, 354x 
Pass: Batch: 2.044633ms GPU, 0.72s total GPU, 0.72s total wall, 354x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.978597ms GPU, 1.992119ms CPU, 0.96s total GPU, 0.99s total wall, 484x 
Pass: Batch: 1.984683ms GPU, 0.96s total GPU, 0.96s total wall, 484x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.411776ms GPU, 1.425416ms CPU, 0.59s total GPU, 0.62s total wall, 416x 
Pass: Batch: 1.422001ms GPU, 0.59s total GPU, 0.59s total wall, 416x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.221884ms GPU, 7.235460ms CPU, 2.77s total GPU, 2.80s total wall, 384x 
Pass: Batch: 7.222128ms GPU, 2.77s total GPU, 2.77s total wall, 384x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.465495ms GPU, 3.479215ms CPU, 1.32s total GPU, 1.36s total wall, 382x 
Pass: Batch: 3.462350ms GPU, 1.32s total GPU, 1.32s total wall, 382x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.538464ms GPU, 3.553542ms CPU, 1.66s total GPU, 1.70s total wall, 468x 
Pass: Batch: 3.536649ms GPU, 1.66s total GPU, 1.66s total wall, 468x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.780732ms GPU, 3.795987ms CPU, 1.41s total GPU, 1.44s total wall, 372x 
Pass: Batch: 3.778475ms GPU, 1.41s total GPU, 1.41s total wall, 372x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.807563ms GPU, 5.822607ms CPU, 1.90s total GPU, 1.93s total wall, 328x 
Pass: Batch: 5.800401ms GPU, 1.90s total GPU, 1.90s total wall, 328x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.682697ms GPU, 1.697675ms CPU, 0.79s total GPU, 0.84s total wall, 470x 
Pass: Batch: 1.693781ms GPU, 0.80s total GPU, 0.80s total wall, 470x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.848643ms GPU, 1.863650ms CPU, 0.75s total GPU, 0.79s total wall, 406x 
Pass: Batch: 1.852398ms GPU, 0.75s total GPU, 0.75s total wall, 406x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.413286ms GPU, 3.428495ms CPU, 1.32s total GPU, 1.35s total wall, 386x 
Pass: Batch: 3.409888ms GPU, 1.32s total GPU, 1.32s total wall, 386x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.442061ms GPU, 4.455816ms CPU, 2.32s total GPU, 2.37s total wall, 522x 
Pass: Batch: 4.436245ms GPU, 2.32s total GPU, 2.32s total wall, 522x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.050777ms GPU, 4.065987ms CPU, 2.23s total GPU, 2.28s total wall, 550x 
Pass: Batch: 4.044623ms GPU, 2.22s total GPU, 2.22s total wall, 550x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.820991ms GPU, 9.836137ms CPU, 5.44s total GPU, 5.49s total wall, 554x 
Pass: Batch: 9.832296ms GPU, 5.45s total GPU, 5.45s total wall, 554x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.983515ms GPU, 6.998563ms CPU, 3.44s total GPU, 3.48s total wall, 492x 
Pass: Batch: 6.978928ms GPU, 3.43s total GPU, 3.43s total wall, 492x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.496181ms GPU, 8.511450ms CPU, 3.94s total GPU, 3.98s total wall, 464x 
Pass: Batch: 8.494387ms GPU, 3.94s total GPU, 3.94s total wall, 464x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.033579ms GPU, 10.048807ms CPU, 4.98s total GPU, 5.02s total wall, 496x 
Pass: Batch: 10.025462ms GPU, 4.97s total GPU, 4.97s total wall, 496x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.705076ms GPU, 2.720138ms CPU, 1.06s total GPU, 1.10s total wall, 392x 
Pass: Batch: 2.719945ms GPU, 1.07s total GPU, 1.07s total wall, 392x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.147557ms GPU, 3.162797ms CPU, 1.10s total GPU, 1.13s total wall, 348x 
Pass: Batch: 3.151486ms GPU, 1.10s total GPU, 1.10s total wall, 348x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.395634ms GPU, 10.410810ms CPU, 4.82s total GPU, 4.87s total wall, 464x 
Pass: Batch: 10.338066ms GPU, 4.80s total GPU, 4.80s total wall, 464x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.402319ms GPU, 4.417384ms CPU, 1.64s total GPU, 1.67s total wall, 372x 
Pass: Batch: 4.418252ms GPU, 1.64s total GPU, 1.64s total wall, 372x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.451409ms GPU, 6.466657ms CPU, 3.50s total GPU, 3.54s total wall, 542x 
Pass: Batch: 6.457091ms GPU, 3.50s total GPU, 3.50s total wall, 542x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.141923ms GPU, 10.157074ms CPU, 4.77s total GPU, 4.81s total wall, 470x 
Pass: Batch: 10.125428ms GPU, 4.76s total GPU, 4.76s total wall, 470x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.280877ms GPU, 4.295816ms CPU, 1.55s total GPU, 1.58s total wall, 362x 
Pass: Batch: 4.280453ms GPU, 1.55s total GPU, 1.55s total wall, 362x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.440366ms GPU, 4.455443ms CPU, 1.99s total GPU, 2.03s total wall, 448x 
Pass: Batch: 4.437787ms GPU, 1.99s total GPU, 1.99s total wall, 448x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.711647ms GPU, 4.726724ms CPU, 1.79s total GPU, 1.83s total wall, 380x 
Pass: Batch: 4.707339ms GPU, 1.79s total GPU, 1.79s total wall, 380x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.800753ms GPU, 8.816297ms CPU, 3.10s total GPU, 3.13s total wall, 352x 
Pass: Batch: 8.791997ms GPU, 3.09s total GPU, 3.09s total wall, 352x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Exact_Native produced non-finite output at lane 0
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.738895ms GPU, 1.753858ms CPU, 0.70s total GPU, 0.74s total wall, 400x 
Pass: Batch: 1.751511ms GPU, 0.70s total GPU, 0.70s total wall, 400x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.696113ms GPU, 2.711157ms CPU, 1.39s total GPU, 1.44s total wall, 514x 
Pass: Batch: 2.680726ms GPU, 1.38s total GPU, 1.38s total wall, 514x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.270544ms GPU, 7.285517ms CPU, 2.53s total GPU, 2.56s total wall, 348x 
Pass: Batch: 7.259722ms GPU, 2.53s total GPU, 2.53s total wall, 348x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.060216ms GPU, 7.075256ms CPU, 3.47s total GPU, 3.52s total wall, 492x 
Pass: Batch: 7.055832ms GPU, 3.47s total GPU, 3.47s total wall, 492x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.006288ms GPU, 7.021391ms CPU, 3.11s total GPU, 3.15s total wall, 444x 
Pass: Batch: 7.003226ms GPU, 3.11s total GPU, 3.11s total wall, 444x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.977183ms GPU, 13.992235ms CPU, 9.25s total GPU, 9.32s total wall, 662x 
Pass: Batch: 14.050142ms GPU, 9.30s total GPU, 9.30s total wall, 662x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.252312ms GPU, 8.267398ms CPU, 3.90s total GPU, 3.94s total wall, 472x 
Pass: Batch: 8.253206ms GPU, 3.90s total GPU, 3.90s total wall, 472x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.047077ms GPU, 15.062129ms CPU, 8.13s total GPU, 8.18s total wall, 540x 
Pass: Batch: 15.021158ms GPU, 8.11s total GPU, 8.11s total wall, 540x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.052075ms GPU, 12.067103ms CPU, 5.64s total GPU, 5.68s total wall, 468x 
Pass: Batch: 12.047272ms GPU, 5.64s total GPU, 5.64s total wall, 468x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.753226ms GPU, 2.768125ms CPU, 1.11s total GPU, 1.15s total wall, 404x 
Pass: Batch: 2.770300ms GPU, 1.12s total GPU, 1.12s total wall, 404x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.096851ms GPU, 3.111991ms CPU, 1.10s total GPU, 1.13s total wall, 354x 
Pass: Batch: 3.101207ms GPU, 1.10s total GPU, 1.10s total wall, 354x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.632116ms GPU, 10.647034ms CPU, 5.00s total GPU, 5.04s total wall, 470x 
Pass: Batch: 10.622604ms GPU, 4.99s total GPU, 4.99s total wall, 470x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.460924ms GPU, 8.476122ms CPU, 3.49s total GPU, 3.52s total wall, 412x 
Pass: Batch: 8.454646ms GPU, 3.48s total GPU, 3.48s total wall, 412x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.918641ms GPU, 9.933574ms CPU, 4.30s total GPU, 4.35s total wall, 434x 
Pass: Batch: 9.909536ms GPU, 4.30s total GPU, 4.30s total wall, 434x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 37.925375ms GPU, 37.940535ms CPU, 14.98s total GPU, 15.01s total wall, 395x 
Pass: Batch: 37.904897ms GPU, 14.97s total GPU, 14.97s total wall, 395x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|             SoftFloat | 1069547520 |    398x |   2.082 ms | 0.60% |   2.068 ms | 0.61% | 517.290G |    398x |   2.085 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  802160640 |    432x | 451.596 us | 0.38% | 437.386 us | 0.25% |   1.834T |   1177x | 443.741 us |       finite |
|  CCCL_fp64emu_unp_mid | 1069547520 |    354x | 911.069 us | 1.56% | 895.875 us | 0.27% |   1.194T |    578x | 899.883 us | rel 4.54e-15 |
|      CCCL_fp64emu_mid | 1069547520 |    344x |   1.123 ms | 0.21% |   1.109 ms | 0.18% | 964.707G |    469x |   1.110 ms | rel 4.11e-15 |
|             BFP64_58b | 1069547520 |    286x |  55.604 us | 2.17% |  40.959 us | 0.01% |  26.113T |  37155x |  38.880 us |       finite |
|           uFP64_Exact | 1069547520 |    406x | 873.647 us | 0.26% | 859.404 us | 0.20% |   1.245T |    603x | 864.540 us |        0 ULP |
|      CCCL_fp32mp2_mid | 1069547520 |    814x | 249.376 us | 0.76% | 235.606 us | 0.62% |   4.540T |   2218x | 232.810 us | rel 8.22e-15 |
|           Native_FP64 | 1069547520 |    308x |   1.318 ms | 0.45% |   1.304 ms | 0.43% | 820.112G |    404x |   1.299 ms |        0 ULP |
|              TF72_72b | 1069547520 |    546x | 944.273 us | 1.19% | 930.535 us | 1.20% |   1.149T |    549x | 954.086 us | rel 4.54e-15 |
|              DF64_48b | 1069547520 |    414x | 432.780 us | 1.82% | 418.925 us | 1.73% |   2.553T |   1209x | 425.483 us | rel 2.57e-14 |
|             uFP64_61b | 1069547520 |    564x | 487.656 us | 1.02% | 474.020 us | 1.00% |   2.256T |   1085x | 482.516 us | rel 4.54e-15 |
|        uFP64_DualPipe | 1069547520 |    370x | 388.828 us | 0.38% | 375.287 us | 0.24% |   2.850T |   1388x | 380.054 us |       finite |
| CCCL_fp64emu_unp_high | 1069547520 |    498x |   1.286 ms | 0.16% |   1.272 ms | 0.14% | 840.812G |    498x |   1.275 ms | rel 4.54e-15 |
|    uFP64_Exact_Native | 1069547520 |    398x | 870.981 us | 0.26% | 857.519 us | 0.23% |   1.247T |    604x | 862.783 us |        0 ULP |
|     CCCL_fp64emu_high | 1069547520 |    310x |   1.968 ms | 0.13% |   1.954 ms | 0.11% | 547.395G |    310x |   1.961 ms |        0 ULP |
|          Mesa_float64 | 1069547520 |    384x |   2.187 ms | 0.28% |   2.173 ms | 0.27% | 492.129G |    384x |   2.172 ms |        0 ULP |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|  uFP64_Exact_DualPipe |  802160640 |     42x | 392.725 us | 0.27% | 378.978 us | 0.12% |   2.117T |   1360x | 389.407 us |       finite |
|         TF64_Anchored | 1069547520 |    412x | 537.558 us | 0.37% | 523.817 us | 0.25% |   2.042T |    984x | 530.800 us | rel 1.33e-15 |
|           uFP64_Exact | 1069547520 |    334x | 786.022 us | 0.65% | 772.530 us | 0.65% |   1.384T |    669x | 777.638 us |        0 ULP |
|             SoftFloat | 1069547520 |    326x |   1.919 ms | 0.17% |   1.905 ms | 0.14% | 561.336G |    326x |   1.909 ms |        0 ULP |
|           Native_FP64 | 1069547520 |    326x |   1.319 ms | 0.45% |   1.305 ms | 0.44% | 819.749G |    403x |   1.299 ms |        0 ULP |
|         TF64_DualPipe |  701890560 |     26x | 279.689 us | 0.39% | 266.240 us | 0.22% |   2.636T |   1944x | 276.572 us |       finite |
|              TF72_72b | 1069547520 |    346x |   1.095 ms | 0.55% |   1.081 ms | 0.54% | 989.535G |    485x |   1.085 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 1069547520 |    416x | 190.024 us | 2.32% | 176.487 us | 2.22% |   6.060T |   2960x | 174.746 us | rel 1.18e-13 |
|             BFP64_58b | 1069547520 |    608x | 326.046 us | 0.53% | 312.455 us | 0.40% |   3.423T |   1667x | 313.412 us |       finite |
|        uFP64_DualPipe | 1069547520 |     22x | 363.966 us | 0.37% | 350.301 us | 0.12% |   3.053T |   1479x | 343.883 us |       finite |
|     CCCL_fp64emu_high | 1069547520 |    304x |   1.868 ms | 0.14% |   1.855 ms | 0.11% | 576.673G |    304x |   1.860 ms |        0 ULP |
| CCCL_fp64emu_unp_high | 1069547520 |    380x | 887.367 us | 0.24% | 873.936 us | 0.21% |   1.224T |    593x | 876.786 us | rel 1.33e-15 |
|          Mesa_float64 | 1069547520 |    394x |   2.004 ms | 0.26% |   1.990 ms | 0.25% | 537.353G |    394x |   1.996 ms |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    306x | 783.358 us | 0.25% | 769.680 us | 0.18% |   1.390T |    669x | 778.140 us |        0 ULP |
|              DF64_48b | 1069547520 |    368x | 173.928 us | 0.77% | 160.262 us | 0.56% |   6.674T |   3230x | 159.126 us | rel 1.16e-13 |
|             uFP64_61b | 1069547520 |     68x | 372.117 us | 0.43% | 358.701 us | 0.20% |   2.982T |   1438x | 358.555 us | rel 2.22e-15 |
|        BFP64_DualPipe | 1604321280 |     10x | 397.115 us | 0.23% | 382.976 us | 0.00% |   4.189T |   1359x | 375.723 us |       finite |
|      CCCL_fp64emu_mid | 1069547520 |    444x | 773.432 us | 0.30% | 759.941 us | 0.27% |   1.407T |    682x | 764.954 us | rel 3.09e-14 |
|  CCCL_fp64emu_unp_mid | 1069547520 |     26x | 471.069 us | 0.28% | 456.862 us | 0.12% |   2.341T |   1136x | 454.268 us | rel 1.78e-15 |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|          CCCL_fp32mp2_mid | 1069547520 |    450x | 337.157 us | 1.36% | 323.570 us | 1.35% |   3.305T |   1652x | 325.798 us | rel 6.01e-14 |
|            uFP64_DualPipe | 1336934400 |    586x | 739.811 us | 0.23% | 726.162 us | 0.16% |   1.841T |    712x | 732.636 us |       finite |
|          CCCL_fp32mp2_low | 1069547520 |    540x | 303.167 us | 0.51% | 289.488 us | 0.38% |   3.695T |   1780x | 294.156 us | rel 4.06e-13 |
|             DF64_Lazy_48b | 1069547520 |     22x | 236.867 us | 0.44% | 223.325 us | 0.20% |   4.789T |   6852x | 215.590 us | rel 1.15e-04 |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    320x |   3.154 ms | 0.35% |   3.140 ms | 0.34% | 340.597G |    320x |   3.146 ms | rel 8.68e-16 |
|               uFP64_Exact | 1069547520 |    348x |   1.258 ms | 0.13% |   1.245 ms | 0.10% | 859.412G |    418x |   1.250 ms |        0 ULP |
|            BFP64_DualPipe | 2406481920 |     10x | 501.365 us | 0.21% | 487.424 us | 0.00% |   4.937T |   1035x | 483.270 us |       finite |
|     TriPipe_TC_BFP_Native | 2673868800 |     10x | 429.693 us | 0.22% | 415.744 us | 0.00% |   6.432T |   1256x | 407.573 us |       finite |
|        uFP64_Exact_Native | 1069547520 |    444x |   1.256 ms | 1.27% |   1.243 ms | 1.29% | 860.642G |    444x |   1.259 ms |        0 ULP |
|        BFP64_SplitAcc_58b | 1069547520 |     10x | 255.304 us | 0.37% | 241.664 us | 0.00% |   4.426T |   2146x | 235.086 us |       finite |
|           Ozaki2_DualPipe | 2197585920 |     10x |  89.078 us | 1.02% |  75.776 us | 0.00% |  29.001T |   6884x |  72.667 us |       finite |
|          TF72_Kouya26_72b | 1069547520 |    366x |   1.583 ms | 1.40% |   1.569 ms | 1.41% | 681.476G |    366x |   1.603 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma | 1069547520 |    358x |   3.148 ms | 1.18% |   3.134 ms | 1.17% | 341.277G |    358x |   3.152 ms | rel 8.68e-16 |
|                 SoftFloat | 1069547520 |    326x |   3.483 ms | 0.18% |   3.469 ms | 0.17% | 308.340G |    326x |   3.471 ms |        0 ULP |
|          DF64_Kouya26_48b | 1069547520 |    320x | 383.339 us | 0.39% | 369.851 us | 0.28% |   2.892T |   1408x | 374.879 us | rel 6.59e-14 |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    370x |   1.342 ms | 0.61% |   1.328 ms | 0.60% | 805.253G |    391x |   1.339 ms | rel 8.68e-16 |
|                 uFP64_61b | 1069547520 |    404x | 866.518 us | 0.19% | 852.983 us | 0.14% |   1.254T |    607x | 858.856 us | rel 1.08e-15 |
|      uFP64_Exact_DualPipe | 1069547520 |    422x | 737.669 us | 0.21% | 724.064 us | 0.15% |   1.477T |    716x | 730.627 us |       finite |
|               Native_FP64 | 1069547520 |    272x |   1.324 ms | 0.43% |   1.311 ms | 0.41% | 816.103G |    401x |   1.305 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad | 1069547520 |    386x |   2.393 ms | 1.69% |   2.379 ms | 1.71% | 449.555G |    386x |   2.409 ms | rel 6.51e-16 |
|             Ozaki2_CRT_S8 | 4278190080 |     10x | 159.213 us | 0.57% | 145.408 us | 0.00% |  29.422T |   3577x | 142.332 us |       finite |
|            TC_FP64_MMA_S8 | 1069547520 |     10x | 156.791 us | 0.67% | 143.360 us | 0.00% |   7.461T |   3626x | 139.945 us |       finite |
|     CCCL_fp64emu_high_fma | 1069547520 |    400x |   4.173 ms | 1.04% |   4.159 ms | 1.04% | 257.170G |    400x |   4.187 ms |        0 ULP |
|              DF64_Opt_48b | 1069547520 |    564x | 357.325 us | 1.20% | 343.753 us | 1.19% |   3.111T |   1497x | 346.989 us | rel 8.89e-14 |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |            SoftFloat | 267386880 |    320x |   1.092 ms | 0.54% |   1.078 ms | 0.54% | 247.926G |    486x |   1.077 ms |        0 ULP |
|  sqrt |            SoftFloat | 267386880 |    356x | 792.387 us | 0.20% | 778.785 us | 0.16% | 343.339G |    667x | 780.752 us |        0 ULP |
|   div |      uFP64_Cubic_60b | 267386880 |    472x | 383.080 us | 0.41% | 369.547 us | 0.33% | 723.553G |   1395x | 375.193 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 267386880 |     22x | 286.159 us | 0.56% | 272.570 us | 0.32% | 980.984G |   1896x | 274.818 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 267386880 |    250x | 268.033 us | 0.58% | 254.411 us | 0.34% |   1.051T |   2025x | 256.968 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 267386880 |    438x | 105.867 us | 0.98% |  92.169 us | 0.02% |   2.901T |   5644x |  95.819 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    450x | 217.449 us | 3.91% | 203.762 us | 3.91% |   1.312T |   2579x | 199.657 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |     36x | 210.405 us | 0.43% | 196.722 us | 0.24% |   1.359T |   2608x | 196.970 us | rel 3.70e-15 |
|   div |    CCCL_fp64emu_high | 267386880 |    324x |   1.177 ms | 0.29% |   1.163 ms | 0.28% | 229.880G |    447x |   1.166 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 267386880 |     10x |   1.054 ms | 0.10% |   1.040 ms | 0.00% | 257.008G |    500x |   1.036 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    320x |   2.188 ms | 0.21% |   2.175 ms | 0.19% | 122.948G |    320x |   2.181 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 158760960 |    114x | 288.832 us | 0.44% | 274.476 us | 0.14% | 578.416G |   1891x | 279.624 us |       finite |
|   div |         DF64_Opt_48b | 267386880 |    480x | 105.802 us | 1.02% |  92.175 us | 0.10% |   2.901T |   5521x |  96.120 us | rel 1.19e-13 |
|  sqrt |         Mesa_float64 | 267386880 |    448x |   1.426 ms | 2.75% |   1.410 ms | 1.00% | 189.582G |    448x |   1.426 ms |        0 ULP |
|   div |       uFP64_DualPipe | 150405120 |    300x | 208.309 us | 0.60% | 195.026 us | 0.47% | 771.207G |   2625x | 200.459 us |       finite |
|   div | CCCL_fp64emu_unp_mid | 267386880 |    338x |   1.043 ms | 0.21% |   1.029 ms | 0.19% | 259.809G |    506x |   1.030 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    398x | 951.345 us | 0.30% | 937.679 us | 0.28% | 285.158G |    555x | 937.141 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    316x |   1.862 ms | 0.12% |   1.849 ms | 0.11% | 144.618G |    316x |   1.850 ms | rel 1.76e-16 |
|   div |          Native_FP64 | 267386880 |    300x |   2.458 ms | 0.32% |   2.444 ms | 0.31% | 109.395G |    300x |   2.440 ms |        0 ULP |
|  sqrt |          Native_FP64 | 267386880 |    320x |   2.465 ms | 0.05% |   2.452 ms | 0.02% | 109.067G |    320x |   2.449 ms |        0 ULP |
| rsqrt |          Native_FP64 | 267386880 |    476x |   1.590 ms | 0.25% |   1.576 ms | 0.24% | 169.637G |    476x |   1.572 ms |        0 ULP |
|   div |          uFP64_Exact | 267386880 |    788x | 501.013 us | 0.96% | 487.444 us | 0.96% | 548.548G |   1041x | 502.378 us |        0 ULP |
|  sqrt |          uFP64_Exact | 267386880 |    488x | 378.422 us | 0.51% | 364.771 us | 0.43% | 733.026G |   1418x | 370.215 us |        0 ULP |
| rsqrt |          uFP64_Exact | 267386880 |     30x | 279.887 us | 0.43% | 266.377 us | 0.20% |   1.004T |   1937x | 267.484 us |        0 ULP |
|   div |   uFP64_Exact_Native | 267386880 |    392x | 510.063 us | 0.35% | 496.375 us | 0.25% | 538.680G |   1042x | 501.714 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 267386880 |    572x | 378.735 us | 2.15% | 364.842 us | 0.42% | 732.885G |   1413x | 370.675 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 267386880 |    140x | 280.058 us | 0.49% | 266.411 us | 0.22% |   1.004T |   1938x | 267.418 us |        0 ULP |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |        Native_FP64 | 133693440 |    264x |   4.775 ms | 0.23% |   4.761 ms | 0.23% |  28.079G |    264x |   4.757 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 133693440 |    312x |   5.077 ms | 0.14% |   5.063 ms | 0.13% |  26.405G |    312x |   5.059 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 133693440 |    330x |   5.077 ms | 0.03% |   5.062 ms | 0.02% |  26.411G |    330x |   5.059 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 133693440 |    404x |   8.313 ms | 0.02% |   8.298 ms | 0.02% |  16.111G |    404x |   8.295 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 133693440 |    456x |   2.599 ms | 0.05% |   2.585 ms | 0.03% |  51.728G |    456x |   2.582 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 133693440 |    326x |   2.761 ms | 0.05% |   2.746 ms | 0.03% |  48.678G |    326x |   2.744 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 133693440 |    432x |   3.206 ms | 0.04% |   3.191 ms | 0.02% |  41.900G |    432x |   3.188 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 133693440 |    322x |   3.161 ms | 0.05% |   3.146 ms | 0.03% |  42.498G |    322x |   3.143 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 133693440 |    442x |   3.161 ms | 0.05% |   3.146 ms | 0.03% |  42.494G |    442x |   3.143 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 133693440 |    310x |   4.339 ms | 0.03% |   4.324 ms | 0.01% |  30.916G |    310x |   4.322 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 133693440 |    356x |   4.036 ms | 0.03% |   4.021 ms | 0.02% |  33.246G |    356x |   4.019 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 133693440 |    688x |   5.864 ms | 0.03% |   5.849 ms | 0.02% |  22.856G |    688x |   5.846 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 133693440 |    456x |  13.449 ms | 0.01% |  13.434 ms | 0.01% |   9.952G |    456x |  13.432 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 133693440 |    446x |   2.177 ms | 0.06% |   2.163 ms | 0.03% |  61.819G |    446x |   2.160 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 133693440 |    338x |   2.405 ms | 0.06% |   2.390 ms | 0.03% |  55.931G |    338x |   2.388 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 133693440 |    300x |   1.613 ms | 0.09% |   1.598 ms | 0.06% |  83.648G |    329x |   1.595 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 133693440 |    398x |   3.361 ms | 0.04% |   3.346 ms | 0.02% |  39.959G |    398x |   3.343 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 133693440 |    302x |   6.038 ms | 0.03% |   6.023 ms | 0.02% |  22.195G |    302x |   6.021 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 133693440 |    344x |   9.963 ms | 0.01% |   9.948 ms | 0.01% |  13.439G |    344x |   9.946 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 133693440 |    326x |   4.932 ms | 0.03% |   4.917 ms | 0.02% |  27.192G |    326x |   4.914 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 133693440 |    302x |   5.251 ms | 0.03% |   5.236 ms | 0.02% |  25.532G |    302x |   5.234 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 133693440 |    364x |   5.251 ms | 0.03% |   5.236 ms | 0.02% |  25.531G |    364x |   5.234 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 133693440 |    306x |   2.769 ms | 0.05% |   2.754 ms | 0.03% |  48.550G |    306x |   2.751 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 133693440 |    312x |   2.930 ms | 0.05% |   2.915 ms | 0.03% |  45.862G |    312x |   2.913 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 133693440 |    308x |   3.702 ms | 0.04% |   3.688 ms | 0.02% |  36.255G |    308x |   3.685 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 133693440 |    364x |   3.367 ms | 0.05% |   3.352 ms | 0.03% |  39.883G |    364x |   3.350 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 133693440 |    448x |   3.366 ms | 0.05% |   3.352 ms | 0.03% |  39.889G |    448x |   3.349 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 133693440 |    316x |   5.642 ms | 0.06% |   5.627 ms | 0.06% |  23.759G |    316x |   5.624 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 133693440 |    380x |   4.808 ms | 0.04% |   4.793 ms | 0.02% |  27.896G |    380x |   4.790 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 133693440 |    302x |   6.042 ms | 0.03% |   6.027 ms | 0.02% |  22.184G |    302x |   6.024 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 133693440 |    464x |  13.624 ms | 0.01% |  13.609 ms | 0.01% |   9.824G |    464x |  13.606 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 133693440 |    326x |   2.354 ms | 0.06% |   2.339 ms | 0.03% |  57.159G |    326x |   2.336 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 133693440 |    336x |   2.577 ms | 0.05% |   2.562 ms | 0.03% |  52.181G |    336x |   2.559 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 133693440 |     10x |   6.473 ms | 0.02% |   6.457 ms | 0.00% |  20.704G |     81x |   6.455 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 133693440 |    338x |   3.532 ms | 0.04% |   3.517 ms | 0.02% |  38.015G |    338x |   3.514 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 133693440 |    316x |   6.222 ms | 0.02% |   6.207 ms | 0.01% |  21.538G |    316x |   6.204 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 133693440 |    312x |  10.138 ms | 0.02% |  10.123 ms | 0.01% |  13.208G |    312x |  10.120 ms |        0 ULP |                - |
|   log | Narrow |        uFP64_Exact | 133693440 |    414x |   3.478 ms | 0.57% |   3.463 ms | 0.57% |  38.606G |    414x |   3.474 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow |        uFP64_Exact | 133693440 |    328x |   3.570 ms | 0.31% |   3.555 ms | 0.31% |  37.608G |    328x |   3.557 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow |        uFP64_Exact | 133693440 |    422x |   3.781 ms | 0.10% |   3.766 ms | 0.09% |  35.497G |    422x |   3.766 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow |        uFP64_Exact | 133693440 |    384x |   5.769 ms | 0.22% |   5.753 ms | 0.22% |  23.237G |    384x |   5.748 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow |        uFP64_Exact | 133693440 |    496x |   1.681 ms | 0.55% |   1.666 ms | 0.54% |  80.264G |    496x |   1.678 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow |        uFP64_Exact | 133693440 |    406x |   1.850 ms | 0.46% |   1.835 ms | 0.46% |  72.863G |    406x |   1.839 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow |        uFP64_Exact | 133693440 |    472x |   3.429 ms | 0.38% |   3.414 ms | 0.38% |  39.161G |    472x |   3.412 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow |        uFP64_Exact | 133693440 |    464x |   4.448 ms | 0.36% |   4.433 ms | 0.36% |  30.158G |    464x |   4.388 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow |        uFP64_Exact | 133693440 |    544x |   4.024 ms | 0.45% |   4.009 ms | 0.45% |  33.345G |    544x |   4.002 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow |        uFP64_Exact | 133693440 |    584x |   9.888 ms | 0.52% |   9.873 ms | 0.52% |  13.541G |    584x |   9.888 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow |        uFP64_Exact | 133693440 |    488x |   6.993 ms | 0.27% |   6.978 ms | 0.27% |  19.159G |    488x |   6.973 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow |        uFP64_Exact | 133693440 |    526x |   8.481 ms | 0.35% |   8.465 ms | 0.36% |  15.793G |    526x |   8.472 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow |        uFP64_Exact | 133693440 |    426x |   9.969 ms | 0.27% |   9.954 ms | 0.27% |  13.432G |    426x |   9.947 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow |        uFP64_Exact | 133693440 |    436x |   2.704 ms | 0.56% |   2.689 ms | 0.57% |  49.713G |    436x |   2.705 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow |        uFP64_Exact | 133693440 |    364x |   3.154 ms | 0.20% |   3.139 ms | 0.20% |  42.588G |    364x |   3.145 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow |        uFP64_Exact | 133693440 |    456x |  10.328 ms | 0.18% |  10.313 ms | 0.17% |  12.964G |    456x |  10.304 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow |        uFP64_Exact | 133693440 |    440x |   4.410 ms | 0.61% |   4.395 ms | 0.62% |  30.420G |    440x |   4.412 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow |        uFP64_Exact | 133693440 |    560x |   6.422 ms | 0.31% |   6.407 ms | 0.31% |  20.865G |    560x |   6.414 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow |        uFP64_Exact | 133693440 |    346x |  10.085 ms | 0.18% |  10.070 ms | 0.18% |  13.276G |    346x |  10.063 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide |        uFP64_Exact | 133693440 |    506x |   4.265 ms | 0.11% |   4.250 ms | 0.11% |  31.459G |    506x |   4.248 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide |        uFP64_Exact | 133693440 |    456x |   4.420 ms | 0.12% |   4.405 ms | 0.08% |  30.349G |    456x |   4.403 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide |        uFP64_Exact | 133693440 |    476x |   4.686 ms | 0.09% |   4.671 ms | 0.08% |  28.621G |    476x |   4.668 ms | rel 2.68e-14 |   0.0010% (1354) |
|   exp |   Wide |        uFP64_Exact | 133693440 |    440x |   1.753 ms | 0.66% |   1.738 ms | 0.66% |  76.931G |    440x |   1.751 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide |        uFP64_Exact | 133693440 |    314x |   2.743 ms | 0.27% |   2.728 ms | 0.07% |  49.012G |    314x |   2.723 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide |        uFP64_Exact | 133693440 |    350x |   7.303 ms | 0.19% |   7.288 ms | 0.19% |  18.346G |    350x |   7.276 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide |        uFP64_Exact | 133693440 |    412x |   7.141 ms | 0.40% |   7.128 ms | 0.41% |  18.757G |    412x |   7.133 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide |        uFP64_Exact | 133693440 |    488x |   7.094 ms | 0.33% |   7.080 ms | 0.33% |  18.882G |    488x |   7.076 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide |        uFP64_Exact | 133693440 |    606x |  14.043 ms | 0.29% |  14.028 ms | 0.29% |   9.531G |    606x |  14.040 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide |        uFP64_Exact | 133693440 |    448x |   8.272 ms | 0.29% |   8.257 ms | 0.29% |  16.191G |    448x |   8.258 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide |        uFP64_Exact | 133693440 |    612x |  15.110 ms | 0.26% |  15.095 ms | 0.27% |   8.857G |    612x |  15.060 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide |        uFP64_Exact | 133693440 |    400x |  12.017 ms | 0.11% |  12.001 ms | 0.10% |  11.140G |    400x |  11.996 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide |        uFP64_Exact | 133693440 |    418x |   2.775 ms | 0.65% |   2.759 ms | 0.65% |  48.450G |    418x |   2.776 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide |        uFP64_Exact | 133693440 |    402x |   3.116 ms | 0.20% |   3.101 ms | 0.20% |  43.117G |    402x |   3.105 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide |        uFP64_Exact | 133693440 |    520x |  10.657 ms | 0.20% |  10.642 ms | 0.20% |  12.563G |    520x |  10.631 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide |        uFP64_Exact | 133693440 |    372x |   8.475 ms | 0.04% |   8.460 ms | 0.04% |  15.803G |    372x |   8.454 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide |        uFP64_Exact | 133693440 |    394x |   9.922 ms | 0.13% |   9.907 ms | 0.13% |  13.495G |    394x |   9.899 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide |        uFP64_Exact | 133693440 |    400x |  37.443 ms | 0.22% |  37.427 ms | 0.22% |   3.572G |    400x |  37.403 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow |         uFP64_Fast | 133693440 |    510x |   1.255 ms | 1.32% |   1.240 ms | 1.33% | 107.853G |    510x |   1.265 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 133693440 |    350x |   1.259 ms | 0.37% |   1.244 ms | 0.17% | 107.456G |    418x |   1.249 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 133693440 |    378x |   1.303 ms | 0.19% |   1.288 ms | 0.16% | 103.760G |    405x |   1.293 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 133693440 |    304x |   1.333 ms | 0.19% |   1.318 ms | 0.15% | 101.408G |    394x |   1.324 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 133693440 |    320x |   1.255 ms | 0.27% |   1.240 ms | 0.26% | 107.784G |    419x |   1.243 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 133693440 |    344x |   1.256 ms | 0.23% |   1.241 ms | 0.21% | 107.743G |    419x |   1.243 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 133693440 |    338x |   1.278 ms | 0.32% |   1.263 ms | 0.29% | 105.838G |    411x |   1.268 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 133693440 |    378x | 983.701 us | 0.32% | 968.807 us | 0.28% | 137.998G |    534x | 973.534 us | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 133693440 |    406x | 978.533 us | 0.32% | 963.477 us | 0.27% | 138.761G |    537x | 968.488 us | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 133693440 |    322x |   1.607 ms | 0.14% |   1.592 ms | 0.11% |  83.979G |    327x |   1.597 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 133693440 |    310x |   2.502 ms | 0.15% |   2.487 ms | 0.14% |  53.757G |    310x |   2.488 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 133693440 |    308x |   1.998 ms | 0.10% |   1.983 ms | 0.08% |  67.406G |    308x |   1.989 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 133693440 |    312x |   3.777 ms | 0.09% |   3.762 ms | 0.08% |  35.535G |    312x |   3.768 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 133693440 |    382x | 834.717 us | 0.33% | 819.993 us | 0.28% | 163.042G |    631x | 825.185 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 133693440 |    380x | 820.867 us | 0.27% | 805.942 us | 0.21% | 165.885G |    641x | 807.254 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 133693440 |    344x | 750.201 us | 0.26% | 735.321 us | 0.20% | 181.816G |    704x | 740.785 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 133693440 |     10x | 765.993 us | 0.16% | 749.568 us | 0.00% | 178.361G |    690x | 751.560 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 133693440 |    342x |   1.321 ms | 0.16% |   1.307 ms | 0.13% | 102.312G |    398x |   1.311 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 133693440 |    322x |   1.510 ms | 0.22% |   1.495 ms | 0.20% |  89.441G |    348x |   1.500 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 133693440 |    338x |   1.388 ms | 0.58% |   1.374 ms | 0.57% |  97.328G |    380x |   1.373 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 133693440 |    354x |   1.375 ms | 0.50% |   1.362 ms | 0.49% |  98.185G |    383x |   1.363 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 133693440 |    346x |   1.422 ms | 0.58% |   1.409 ms | 0.59% |  94.876G |    371x |   1.409 ms | rel 2.22e-14 |                - |
|   exp |   Wide |         uFP64_Fast | 133693440 |    304x |   1.341 ms | 0.16% |   1.327 ms | 0.12% | 100.744G |    390x |   1.329 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 133693440 |    338x |   1.344 ms | 0.17% |   1.331 ms | 0.15% | 100.464G |    390x |   1.331 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 133693440 |    368x |   2.217 ms | 0.50% |   2.204 ms | 0.50% |  60.661G |    368x |   2.202 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 133693440 |    324x |   2.869 ms | 0.19% |   2.855 ms | 0.19% |  46.825G |    324x |   2.857 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 133693440 |    306x |   2.829 ms | 0.09% |   2.815 ms | 0.08% |  47.486G |    306x |   2.815 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 133693440 |    524x |   3.289 ms | 0.08% |   3.276 ms | 0.07% |  40.811G |    524x |   3.277 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 133693440 |    326x |   2.335 ms | 0.20% |   2.322 ms | 0.18% |  57.584G |    326x |   2.321 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 133693440 |    380x |   2.880 ms | 0.40% |   2.866 ms | 0.32% |  46.650G |    380x |   2.867 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 133693440 |    380x |   4.076 ms | 0.08% |   4.062 ms | 0.07% |  32.913G |    380x |   4.067 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 133693440 |    418x | 874.330 us | 0.37% | 860.747 us | 0.34% | 155.323G |    597x | 867.798 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 133693440 |    612x | 811.615 us | 0.21% | 798.165 us | 0.15% | 167.501G |    643x | 799.961 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 133693440 |    354x |   2.066 ms | 0.80% |   2.052 ms | 0.80% |  65.142G |    354x |   2.045 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 133693440 |    484x |   1.992 ms | 0.75% |   1.979 ms | 0.75% |  67.570G |    484x |   1.985 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 133693440 |    416x |   1.425 ms | 0.79% |   1.412 ms | 0.79% |  94.699G |    416x |   1.422 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 133693440 |    384x |   7.235 ms | 0.14% |   7.222 ms | 0.14% |  18.512G |    384x |   7.222 ms | rel 3.59e-16 |                - |
|   log | Narrow | uFP64_Exact_Native | 133693440 |    382x |   3.479 ms | 0.10% |   3.465 ms | 0.09% |  38.578G |    382x |   3.462 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow | uFP64_Exact_Native | 133693440 |    468x |   3.554 ms | 0.11% |   3.538 ms | 0.11% |  37.783G |    468x |   3.537 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow | uFP64_Exact_Native | 133693440 |    372x |   3.796 ms | 0.09% |   3.781 ms | 0.08% |  35.362G |    372x |   3.778 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow | uFP64_Exact_Native | 133693440 |    328x |   5.823 ms | 0.26% |   5.808 ms | 0.26% |  23.021G |    328x |   5.800 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow | uFP64_Exact_Native | 133693440 |    470x |   1.698 ms | 0.65% |   1.683 ms | 0.65% |  79.452G |    470x |   1.694 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow | uFP64_Exact_Native | 133693440 |    406x |   1.864 ms | 0.43% |   1.849 ms | 0.43% |  72.320G |    406x |   1.852 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow | uFP64_Exact_Native | 133693440 |    386x |   3.428 ms | 0.37% |   3.413 ms | 0.36% |  39.169G |    386x |   3.410 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow | uFP64_Exact_Native | 133693440 |    522x |   4.456 ms | 0.37% |   4.442 ms | 0.36% |  30.097G |    522x |   4.436 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow | uFP64_Exact_Native | 133693440 |    550x |   4.066 ms | 0.44% |   4.051 ms | 0.45% |  33.004G |    550x |   4.045 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow | uFP64_Exact_Native | 133693440 |    554x |   9.836 ms | 0.49% |   9.821 ms | 0.49% |  13.613G |    554x |   9.832 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow | uFP64_Exact_Native | 133693440 |    492x |   6.999 ms | 0.26% |   6.984 ms | 0.26% |  19.144G |    492x |   6.979 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow | uFP64_Exact_Native | 133693440 |    464x |   8.511 ms | 0.33% |   8.496 ms | 0.33% |  15.736G |    464x |   8.494 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow | uFP64_Exact_Native | 133693440 |    496x |  10.049 ms | 0.20% |  10.034 ms | 0.20% |  13.325G |    496x |  10.025 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow | uFP64_Exact_Native | 133693440 |    392x |   2.720 ms | 0.66% |   2.705 ms | 0.67% |  49.423G |    392x |   2.720 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow | uFP64_Exact_Native | 133693440 |    348x |   3.163 ms | 0.19% |   3.148 ms | 0.18% |  42.475G |    348x |   3.151 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow | uFP64_Exact_Native | 133693440 |    464x |  10.411 ms | 0.19% |  10.396 ms | 0.19% |  12.861G |    464x |  10.338 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow | uFP64_Exact_Native | 133693440 |    372x |   4.417 ms | 0.65% |   4.402 ms | 0.65% |  30.369G |    372x |   4.418 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow | uFP64_Exact_Native | 133693440 |    542x |   6.467 ms | 0.31% |   6.451 ms | 0.31% |  20.723G |    542x |   6.457 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow | uFP64_Exact_Native | 133693440 |    470x |  10.157 ms | 0.36% |  10.142 ms | 0.36% |  13.182G |    470x |  10.125 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide | uFP64_Exact_Native | 133693440 |    362x |   4.296 ms | 0.27% |   4.281 ms | 0.27% |  31.230G |    362x |   4.280 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide | uFP64_Exact_Native | 133693440 |    448x |   4.455 ms | 0.08% |   4.440 ms | 0.08% |  30.109G |    448x |   4.438 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide | uFP64_Exact_Native | 133693440 |    380x |   4.727 ms | 0.09% |   4.712 ms | 0.09% |  28.375G |    380x |   4.707 ms | rel 2.68e-14 |   0.0010% (1354) |
|   exp |   Wide | uFP64_Exact_Native | 133693440 |    400x |   1.754 ms | 0.69% |   1.739 ms | 0.69% |  76.884G |    400x |   1.752 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide | uFP64_Exact_Native | 133693440 |    514x |   2.711 ms | 0.52% |   2.696 ms | 0.52% |  49.587G |    514x |   2.681 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide | uFP64_Exact_Native | 133693440 |    348x |   7.286 ms | 0.10% |   7.271 ms | 0.10% |  18.388G |    348x |   7.260 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide | uFP64_Exact_Native | 133693440 |    492x |   7.075 ms | 0.34% |   7.060 ms | 0.34% |  18.936G |    492x |   7.056 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide | uFP64_Exact_Native | 133693440 |    444x |   7.021 ms | 0.34% |   7.006 ms | 0.34% |  19.082G |    444x |   7.003 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide | uFP64_Exact_Native | 133693440 |    662x |  13.992 ms | 0.48% |  13.977 ms | 0.48% |   9.565G |    662x |  14.050 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide | uFP64_Exact_Native | 133693440 |    472x |   8.267 ms | 0.30% |   8.252 ms | 0.29% |  16.201G |    472x |   8.253 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide | uFP64_Exact_Native | 133693440 |    540x |  15.062 ms | 0.24% |  15.047 ms | 0.24% |   8.885G |    540x |  15.021 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide | uFP64_Exact_Native | 133693440 |    468x |  12.067 ms | 0.10% |  12.052 ms | 0.10% |  11.093G |    468x |  12.047 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide | uFP64_Exact_Native | 133693440 |    404x |   2.768 ms | 0.70% |   2.753 ms | 0.71% |  48.559G |    404x |   2.770 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide | uFP64_Exact_Native | 133693440 |    354x |   3.112 ms | 0.18% |   3.097 ms | 0.18% |  43.171G |    354x |   3.101 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide | uFP64_Exact_Native | 133693440 |    470x |  10.647 ms | 0.18% |  10.632 ms | 0.18% |  12.574G |    470x |  10.623 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide | uFP64_Exact_Native | 133693440 |    412x |   8.476 ms | 0.05% |   8.461 ms | 0.05% |  15.801G |    412x |   8.455 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide | uFP64_Exact_Native | 133693440 |    434x |   9.934 ms | 0.13% |   9.919 ms | 0.13% |  13.479G |    434x |   9.910 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide | uFP64_Exact_Native | 133693440 |    395x |  37.941 ms | 0.22% |  37.925 ms | 0.22% |   3.525G |    395x |  37.905 ms | rel 3.59e-16 |   0.0032% (4253) |
