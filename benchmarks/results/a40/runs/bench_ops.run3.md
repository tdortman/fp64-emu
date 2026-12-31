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
Run:  [1/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 3.401425ms GPU, 3.425218ms CPU, 1.10s total GPU, 1.12s total wall, 324x 
Pass: Batch: 3.399983ms GPU, 1.10s total GPU, 1.10s total wall, 324x
Run:  [2/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.803780ms GPU, 0.827442ms CPU, 0.35s total GPU, 0.37s total wall, 440x 
Pass: Batch: 0.809682ms GPU, 0.52s total GPU, 0.52s total wall, 648x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.929216ms GPU, 1.953550ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.887725ms GPU, 0.51s total GPU, 0.51s total wall, 272x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 2.361344ms GPU, 2.386274ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.359162ms GPU, 0.52s total GPU, 0.52s total wall, 222x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.121479ms GPU, 0.144967ms CPU, 0.04s total GPU, 0.06s total wall, 334x 
Pass: Batch: 0.119133ms GPU, 1.49s total GPU, 1.49s total wall, 12534x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.564560ms GPU, 1.588369ms CPU, 0.54s total GPU, 0.56s total wall, 348x 
Pass: Batch: 1.592302ms GPU, 0.55s total GPU, 0.55s total wall, 348x
Run:  [7/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.363759ms GPU, 0.387412ms CPU, 0.12s total GPU, 0.13s total wall, 330x 
Pass: Batch: 0.366449ms GPU, 0.53s total GPU, 0.53s total wall, 1443x
Run:  [8/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 2.172899ms GPU, 2.196670ms CPU, 1.06s total GPU, 1.08s total wall, 486x 
Pass: Batch: 2.164985ms GPU, 1.05s total GPU, 1.05s total wall, 486x
Run:  [9/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.415970ms GPU, 1.439957ms CPU, 0.44s total GPU, 0.46s total wall, 314x 
Pass: Batch: 1.449545ms GPU, 0.53s total GPU, 0.53s total wall, 366x
Run:  [10/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.666529ms GPU, 0.690325ms CPU, 0.22s total GPU, 0.23s total wall, 324x 
Pass: Batch: 0.673533ms GPU, 0.53s total GPU, 0.53s total wall, 790x
Run:  [11/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 1.216325ms GPU, 1.240057ms CPU, 0.39s total GPU, 0.41s total wall, 322x 
Pass: Batch: 1.202247ms GPU, 0.52s total GPU, 0.52s total wall, 434x
Run:  [12/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.904192ms GPU, 0.928153ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.901638ms GPU, 0.52s total GPU, 0.52s total wall, 577x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.612193ms GPU, 2.635965ms CPU, 0.94s total GPU, 0.96s total wall, 360x 
Pass: Batch: 2.609872ms GPU, 0.94s total GPU, 0.94s total wall, 360x
Run:  [14/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.592225ms GPU, 1.616074ms CPU, 0.50s total GPU, 0.51s total wall, 312x 
Pass: Batch: 1.606033ms GPU, 0.53s total GPU, 0.53s total wall, 329x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.961430ms GPU, 3.985212ms CPU, 1.46s total GPU, 1.47s total wall, 368x 
Pass: Batch: 3.951814ms GPU, 1.45s total GPU, 1.45s total wall, 368x
Run:  [16/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 4.113627ms GPU, 4.137436ms CPU, 1.54s total GPU, 1.56s total wall, 374x 
Pass: Batch: 4.112107ms GPU, 1.54s total GPU, 1.54s total wall, 374x
Run:  [17/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.696359ms GPU, 0.720040ms CPU, 0.24s total GPU, 0.25s total wall, 344x 
Pass: Batch: 0.705417ms GPU, 0.53s total GPU, 0.53s total wall, 749x
Run:  [18/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.832512ms GPU, 0.856801ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.847655ms GPU, 0.53s total GPU, 0.53s total wall, 629x
Run:  [19/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.392640ms GPU, 1.417164ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.374396ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [20/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.971125ms GPU, 2.995128ms CPU, 1.09s total GPU, 1.10s total wall, 366x 
Pass: Batch: 2.975324ms GPU, 1.09s total GPU, 1.09s total wall, 366x
Run:  [21/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 2.174337ms GPU, 2.198078ms CPU, 0.98s total GPU, 1.00s total wall, 452x 
Pass: Batch: 2.165003ms GPU, 0.98s total GPU, 0.98s total wall, 452x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.445054ms GPU, 0.468688ms CPU, 0.34s total GPU, 0.38s total wall, 772x 
Pass: Batch: 0.452297ms GPU, 0.53s total GPU, 0.53s total wall, 1162x
Run:  [23/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.679745ms GPU, 1.703918ms CPU, 1.52s total GPU, 1.56s total wall, 904x 
Pass: Batch: 1.683884ms GPU, 1.52s total GPU, 1.52s total wall, 904x
Run:  [24/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.263952ms GPU, 0.287710ms CPU, 0.10s total GPU, 0.12s total wall, 388x 
Pass: Batch: 0.268677ms GPU, 0.53s total GPU, 0.53s total wall, 1984x
Run:  [25/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.491217ms GPU, 0.515092ms CPU, 0.15s total GPU, 0.16s total wall, 304x 
Pass: Batch: 0.494616ms GPU, 0.53s total GPU, 0.53s total wall, 1066x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.574915ms GPU, 0.598658ms CPU, 0.20s total GPU, 0.22s total wall, 354x 
Pass: Batch: 0.571720ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [27/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.150757ms GPU, 3.174764ms CPU, 0.78s total GPU, 0.79s total wall, 248x 
Pass: Batch: 3.146632ms GPU, 0.78s total GPU, 0.78s total wall, 248x
Run:  [28/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.410387ms GPU, 1.434240ms CPU, 0.48s total GPU, 0.49s total wall, 338x 
Pass: Batch: 1.407318ms GPU, 0.53s total GPU, 0.53s total wall, 374x
Run:  [29/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 3.523218ms GPU, 3.547027ms CPU, 1.61s total GPU, 1.63s total wall, 456x 
Pass: Batch: 3.526337ms GPU, 1.61s total GPU, 1.61s total wall, 456x
Run:  [30/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.405027ms GPU, 1.429046ms CPU, 0.44s total GPU, 0.45s total wall, 310x 
Pass: Batch: 1.399910ms GPU, 0.52s total GPU, 0.52s total wall, 372x
Run:  [31/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.260882ms GPU, 0.284486ms CPU, 0.10s total GPU, 0.12s total wall, 400x 
Pass: Batch: 0.266400ms GPU, 0.53s total GPU, 0.53s total wall, 1992x
Run:  [32/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.682690ms GPU, 0.706325ms CPU, 0.48s total GPU, 0.51s total wall, 708x 
Pass: Batch: 0.688632ms GPU, 0.53s total GPU, 0.53s total wall, 770x
Run:  [33/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.604116ms GPU, 0.627731ms CPU, 0.21s total GPU, 0.23s total wall, 348x 
Pass: Batch: 0.595449ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.275311ms GPU, 1.299288ms CPU, 0.41s total GPU, 0.42s total wall, 318x 
Pass: Batch: 1.281890ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.700960ms GPU, 0.724704ms CPU, 0.13s total GPU, 0.14s total wall, 192x 
Pass: Batch: 0.704852ms GPU, 0.53s total GPU, 0.53s total wall, 747x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.514159ms GPU, 0.538155ms CPU, 0.27s total GPU, 0.29s total wall, 526x 
Pass: Batch: 0.522006ms GPU, 0.53s total GPU, 0.53s total wall, 1007x
Run:  [37/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 1.465501ms GPU, 1.489290ms CPU, 0.22s total GPU, 0.23s total wall, 150x 
Pass: Batch: 1.462009ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.470391ms GPU, 0.494368ms CPU, 0.28s total GPU, 0.31s total wall, 596x 
Pass: Batch: 0.474722ms GPU, 0.52s total GPU, 0.52s total wall, 1102x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.351429ms GPU, 0.375195ms CPU, 0.13s total GPU, 0.14s total wall, 364x 
Pass: Batch: 0.353299ms GPU, 0.52s total GPU, 0.52s total wall, 1476x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 5.220071ms GPU, 5.244081ms CPU, 2.64s total GPU, 2.66s total wall, 506x 
Pass: Batch: 5.233427ms GPU, 2.65s total GPU, 2.65s total wall, 506x
Run:  [41/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 2.639337ms GPU, 2.663339ms CPU, 0.81s total GPU, 0.83s total wall, 308x 
Pass: Batch: 2.659032ms GPU, 0.82s total GPU, 0.82s total wall, 308x
Run:  [42/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.981547ms GPU, 1.005544ms CPU, 0.45s total GPU, 0.47s total wall, 454x 
Pass: Batch: 0.974034ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [43/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.831607ms GPU, 0.855302ms CPU, 0.27s total GPU, 0.29s total wall, 328x 
Pass: Batch: 0.821399ms GPU, 0.52s total GPU, 0.52s total wall, 630x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 2.669899ms GPU, 2.693853ms CPU, 1.51s total GPU, 1.54s total wall, 566x 
Pass: Batch: 2.671317ms GPU, 1.51s total GPU, 1.51s total wall, 566x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.475759ms GPU, 0.499331ms CPU, 0.16s total GPU, 0.17s total wall, 332x 
Pass: Batch: 0.478591ms GPU, 0.53s total GPU, 0.53s total wall, 1098x
Run:  [46/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.130405ms GPU, 0.153901ms CPU, 0.06s total GPU, 0.08s total wall, 444x 
Pass: Batch: 0.127063ms GPU, 1.47s total GPU, 1.47s total wall, 11592x
Run:  [47/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 2.500340ms GPU, 2.524676ms CPU, 0.77s total GPU, 0.78s total wall, 306x 
Pass: Batch: 2.519920ms GPU, 0.77s total GPU, 0.77s total wall, 306x
Run:  [48/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 5.243697ms GPU, 5.267731ms CPU, 2.23s total GPU, 2.25s total wall, 426x 
Pass: Batch: 5.241404ms GPU, 2.23s total GPU, 2.23s total wall, 426x
Run:  [49/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 5.553187ms GPU, 5.577181ms CPU, 2.48s total GPU, 2.50s total wall, 446x 
Pass: Batch: 5.557567ms GPU, 2.48s total GPU, 2.48s total wall, 446x
Run:  [50/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.608656ms GPU, 0.632386ms CPU, 0.23s total GPU, 0.25s total wall, 376x 
Pass: Batch: 0.614657ms GPU, 0.54s total GPU, 0.54s total wall, 877x
Run:  [51/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 2.663547ms GPU, 2.687409ms CPU, 1.29s total GPU, 1.31s total wall, 484x 
Pass: Batch: 2.664088ms GPU, 1.29s total GPU, 1.29s total wall, 484x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.897301ms GPU, 1.921128ms CPU, 0.67s total GPU, 0.69s total wall, 354x 
Pass: Batch: 1.908947ms GPU, 0.68s total GPU, 0.68s total wall, 354x
Run:  [53/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 1.347871ms GPU, 1.371926ms CPU, 0.33s total GPU, 0.34s total wall, 246x 
Pass: Batch: 1.368133ms GPU, 0.53s total GPU, 0.53s total wall, 387x
Run:  [54/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 2.176012ms GPU, 2.199734ms CPU, 0.97s total GPU, 0.99s total wall, 446x 
Pass: Batch: 2.165051ms GPU, 0.97s total GPU, 0.97s total wall, 446x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 4.706316ms GPU, 4.730224ms CPU, 3.16s total GPU, 3.19s total wall, 672x 
Pass: Batch: 4.730121ms GPU, 3.18s total GPU, 3.18s total wall, 672x
Run:  [56/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.237205ms GPU, 0.260732ms CPU, 0.07s total GPU, 0.08s total wall, 302x 
Pass: Batch: 0.233660ms GPU, 0.51s total GPU, 0.51s total wall, 2177x
Run:  [57/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.232855ms GPU, 0.256261ms CPU, 0.07s total GPU, 0.09s total wall, 322x 
Pass: Batch: 0.230162ms GPU, 0.51s total GPU, 0.51s total wall, 2215x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 7.403216ms GPU, 7.427309ms CPU, 2.62s total GPU, 2.64s total wall, 354x 
Pass: Batch: 7.415513ms GPU, 2.63s total GPU, 2.63s total wall, 354x
Run:  [59/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.561165ms GPU, 0.585004ms CPU, 0.22s total GPU, 0.24s total wall, 390x 
Pass: Batch: 0.569868ms GPU, 0.53s total GPU, 0.53s total wall, 926x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.683175ms GPU, 1.707217ms CPU, 0.55s total GPU, 0.56s total wall, 324x 
Pass: Batch: 1.687084ms GPU, 0.55s total GPU, 0.55s total wall, 324x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 1.333136ms GPU, 1.357072ms CPU, 0.71s total GPU, 0.74s total wall, 536x 
Pass: Batch: 1.339573ms GPU, 0.72s total GPU, 0.72s total wall, 536x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.708494ms GPU, 0.732272ms CPU, 0.25s total GPU, 0.26s total wall, 352x 
Pass: Batch: 0.713760ms GPU, 0.53s total GPU, 0.53s total wall, 736x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.451546ms GPU, 0.475156ms CPU, 0.18s total GPU, 0.20s total wall, 400x 
Pass: Batch: 0.457256ms GPU, 0.53s total GPU, 0.53s total wall, 1152x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.457686ms GPU, 0.481393ms CPU, 0.14s total GPU, 0.16s total wall, 314x 
Pass: Batch: 0.457964ms GPU, 0.52s total GPU, 0.52s total wall, 1139x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.147613ms GPU, 0.171154ms CPU, 0.05s total GPU, 0.07s total wall, 360x 
Pass: Batch: 0.153161ms GPU, 0.53s total GPU, 0.53s total wall, 3449x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.357576ms GPU, 0.381203ms CPU, 0.14s total GPU, 0.16s total wall, 394x 
Pass: Batch: 0.354108ms GPU, 0.52s total GPU, 0.52s total wall, 1468x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.338144ms GPU, 0.361654ms CPU, 0.12s total GPU, 0.14s total wall, 366x 
Pass: Batch: 0.340984ms GPU, 0.52s total GPU, 0.52s total wall, 1538x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.769357ms GPU, 1.793643ms CPU, 0.74s total GPU, 0.76s total wall, 420x 
Pass: Batch: 1.768192ms GPU, 0.74s total GPU, 0.74s total wall, 420x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.708257ms GPU, 1.732260ms CPU, 0.91s total GPU, 0.94s total wall, 534x 
Pass: Batch: 1.714577ms GPU, 0.92s total GPU, 0.92s total wall, 534x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 3.466939ms GPU, 3.491139ms CPU, 1.56s total GPU, 1.58s total wall, 450x 
Pass: Batch: 3.471749ms GPU, 1.56s total GPU, 1.56s total wall, 450x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.483960ms GPU, 0.507735ms CPU, 0.20s total GPU, 0.22s total wall, 408x 
Pass: Batch: 0.493825ms GPU, 0.53s total GPU, 0.53s total wall, 1070x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.153495ms GPU, 0.176862ms CPU, 0.09s total GPU, 0.11s total wall, 556x 
Pass: Batch: 0.155743ms GPU, 0.52s total GPU, 0.52s total wall, 3337x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.002048ms GPU, 0.023271ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.000046ms GPU, 0.50s total GPU, 0.50s total wall, 11024723x
Skip: N/A
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 2.557333ms GPU, 2.581222ms CPU, 1.74s total GPU, 1.77s total wall, 680x 
Pass: Batch: 2.572579ms GPU, 1.75s total GPU, 1.75s total wall, 680x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.370674ms GPU, 0.394431ms CPU, 0.16s total GPU, 0.18s total wall, 434x 
Pass: Batch: 0.375376ms GPU, 0.53s total GPU, 0.53s total wall, 1400x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.619732ms GPU, 1.643911ms CPU, 0.54s total GPU, 0.56s total wall, 334x 
Pass: Batch: 1.625916ms GPU, 0.54s total GPU, 0.54s total wall, 334x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.496781ms GPU, 1.520797ms CPU, 1.12s total GPU, 1.16s total wall, 750x 
Pass: Batch: 1.499712ms GPU, 1.12s total GPU, 1.12s total wall, 750x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.972188ms GPU, 2.996420ms CPU, 1.08s total GPU, 1.10s total wall, 364x 
Pass: Batch: 2.975992ms GPU, 1.08s total GPU, 1.08s total wall, 364x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 4.059863ms GPU, 4.083606ms CPU, 1.37s total GPU, 1.39s total wall, 338x 
Pass: Batch: 4.046218ms GPU, 1.37s total GPU, 1.37s total wall, 338x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 4.059914ms GPU, 4.083664ms CPU, 1.05s total GPU, 1.06s total wall, 258x 
Pass: Batch: 4.057894ms GPU, 1.05s total GPU, 1.05s total wall, 258x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 2.619668ms GPU, 2.643394ms CPU, 0.81s total GPU, 0.82s total wall, 308x 
Pass: Batch: 2.617191ms GPU, 0.81s total GPU, 0.81s total wall, 308x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.893296ms GPU, 0.917252ms CPU, 0.31s total GPU, 0.33s total wall, 348x 
Pass: Batch: 0.908709ms GPU, 0.53s total GPU, 0.53s total wall, 579x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.640015ms GPU, 0.663825ms CPU, 0.30s total GPU, 0.32s total wall, 470x 
Pass: Batch: 0.635961ms GPU, 0.52s total GPU, 0.52s total wall, 825x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.481108ms GPU, 0.504641ms CPU, 0.15s total GPU, 0.17s total wall, 316x 
Pass: Batch: 0.480578ms GPU, 0.52s total GPU, 0.52s total wall, 1086x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.912321ms GPU, 0.936269ms CPU, 0.30s total GPU, 0.31s total wall, 326x 
Pass: Batch: 0.919202ms GPU, 0.52s total GPU, 0.52s total wall, 571x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.636435ms GPU, 0.660336ms CPU, 0.34s total GPU, 0.36s total wall, 528x 
Pass: Batch: 0.639642ms GPU, 0.53s total GPU, 0.53s total wall, 823x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.482657ms GPU, 0.506287ms CPU, 0.19s total GPU, 0.21s total wall, 394x 
Pass: Batch: 0.480607ms GPU, 0.52s total GPU, 0.52s total wall, 1086x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.159300ms GPU, 8.183302ms CPU, 2.55s total GPU, 2.56s total wall, 312x 
Pass: Batch: 8.147650ms GPU, 2.54s total GPU, 2.54s total wall, 312x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691603ms GPU, 8.715439ms CPU, 4.22s total GPU, 4.25s total wall, 486x 
Pass: Batch: 8.689567ms GPU, 4.22s total GPU, 4.22s total wall, 486x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691601ms GPU, 8.715399ms CPU, 2.64s total GPU, 2.66s total wall, 304x 
Pass: Batch: 8.689586ms GPU, 2.64s total GPU, 2.64s total wall, 304x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.082038ms GPU, 14.105937ms CPU, 5.69s total GPU, 5.71s total wall, 404x 
Pass: Batch: 14.079955ms GPU, 5.69s total GPU, 5.69s total wall, 404x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.311477ms GPU, 4.335263ms CPU, 1.35s total GPU, 1.37s total wall, 314x 
Pass: Batch: 4.309197ms GPU, 1.35s total GPU, 1.35s total wall, 314x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.578217ms GPU, 4.602063ms CPU, 1.68s total GPU, 1.69s total wall, 366x 
Pass: Batch: 4.576144ms GPU, 1.67s total GPU, 1.67s total wall, 366x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.310752ms GPU, 5.334447ms CPU, 2.67s total GPU, 2.69s total wall, 502x 
Pass: Batch: 5.308703ms GPU, 2.66s total GPU, 2.67s total wall, 502x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.941937ms GPU, 4.965601ms CPU, 1.61s total GPU, 1.63s total wall, 326x 
Pass: Batch: 4.939946ms GPU, 1.61s total GPU, 1.61s total wall, 326x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.930649ms GPU, 4.954355ms CPU, 1.53s total GPU, 1.54s total wall, 310x 
Pass: Batch: 4.928598ms GPU, 1.53s total GPU, 1.53s total wall, 310x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.941358ms GPU, 6.965184ms CPU, 2.25s total GPU, 2.26s total wall, 324x 
Pass: Batch: 6.939313ms GPU, 2.25s total GPU, 2.25s total wall, 324x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.691134ms GPU, 6.714861ms CPU, 2.09s total GPU, 2.10s total wall, 312x 
Pass: Batch: 6.689100ms GPU, 2.09s total GPU, 2.09s total wall, 312x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.046193ms GPU, 10.070098ms CPU, 3.03s total GPU, 3.05s total wall, 302x 
Pass: Batch: 10.044185ms GPU, 3.03s total GPU, 3.03s total wall, 302x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654677ms GPU, 22.678817ms CPU, 7.29s total GPU, 7.31s total wall, 322x 
Pass: Batch: 22.652575ms GPU, 7.29s total GPU, 7.29s total wall, 322x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.127447ms GPU, 4.151193ms CPU, 1.28s total GPU, 1.29s total wall, 310x 
Pass: Batch: 4.125435ms GPU, 1.28s total GPU, 1.28s total wall, 310x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.987456ms GPU, 4.011548ms CPU, 0.04s total GPU, 0.04s total wall, 10x 
Pass: Batch: 3.985588ms GPU, 0.52s total GPU, 0.52s total wall, 131x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.656173ms GPU, 2.679799ms CPU, 0.88s total GPU, 0.90s total wall, 332x 
Pass: Batch: 2.654091ms GPU, 0.88s total GPU, 0.88s total wall, 332x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.830656ms GPU, 5.854683ms CPU, 0.06s total GPU, 0.06s total wall, 10x 
Pass: Batch: 5.828619ms GPU, 0.52s total GPU, 0.52s total wall, 90x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.025699ms GPU, 10.049575ms CPU, 3.07s total GPU, 3.08s total wall, 306x 
Pass: Batch: 10.023698ms GPU, 3.07s total GPU, 3.07s total wall, 306x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.565393ms GPU, 16.589295ms CPU, 5.53s total GPU, 5.55s total wall, 334x 
Pass: Batch: 16.563360ms GPU, 5.53s total GPU, 5.53s total wall, 334x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 8.442123ms GPU, 8.466178ms CPU, 2.79s total GPU, 2.80s total wall, 330x 
Pass: Batch: 8.440540ms GPU, 2.79s total GPU, 2.79s total wall, 330x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984344ms GPU, 9.008241ms CPU, 3.85s total GPU, 3.86s total wall, 428x 
Pass: Batch: 8.983184ms GPU, 3.84s total GPU, 3.84s total wall, 428x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984272ms GPU, 9.008228ms CPU, 3.23s total GPU, 3.25s total wall, 360x 
Pass: Batch: 8.983163ms GPU, 3.23s total GPU, 3.23s total wall, 360x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 14.404900ms GPU, 14.428970ms CPU, 4.64s total GPU, 4.65s total wall, 322x 
Pass: Batch: 14.403844ms GPU, 4.64s total GPU, 4.64s total wall, 322x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 4.591616ms GPU, 4.615846ms CPU, 0.05s total GPU, 0.05s total wall, 10x 
Pass: Batch: 4.590008ms GPU, 0.52s total GPU, 0.52s total wall, 114x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.857922ms GPU, 4.881877ms CPU, 0.60s total GPU, 0.61s total wall, 124x 
Pass: Batch: 4.856675ms GPU, 0.60s total GPU, 0.60s total wall, 124x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.142976ms GPU, 6.167354ms CPU, 0.06s total GPU, 0.06s total wall, 10x 
Pass: Batch: 6.141699ms GPU, 0.52s total GPU, 0.52s total wall, 85x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 5.282137ms GPU, 5.306101ms CPU, 3.08s total GPU, 3.11s total wall, 584x 
Pass: Batch: 5.280866ms GPU, 3.08s total GPU, 3.08s total wall, 584x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.283395ms GPU, 5.307273ms CPU, 1.95s total GPU, 1.97s total wall, 370x 
Pass: Batch: 5.282307ms GPU, 1.95s total GPU, 1.95s total wall, 370x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 9.093215ms GPU, 9.117311ms CPU, 2.84s total GPU, 2.85s total wall, 312x 
Pass: Batch: 9.092030ms GPU, 2.84s total GPU, 2.84s total wall, 312x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 7.986218ms GPU, 8.010127ms CPU, 2.73s total GPU, 2.75s total wall, 342x 
Pass: Batch: 7.984898ms GPU, 2.73s total GPU, 2.73s total wall, 342x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.340225ms GPU, 10.364220ms CPU, 3.25s total GPU, 3.26s total wall, 314x 
Pass: Batch: 10.338962ms GPU, 3.25s total GPU, 3.25s total wall, 314x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 22.946516ms GPU, 22.970784ms CPU, 7.94s total GPU, 7.96s total wall, 346x 
Pass: Batch: 22.945428ms GPU, 7.94s total GPU, 7.94s total wall, 346x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.421356ms GPU, 4.445300ms CPU, 1.33s total GPU, 1.34s total wall, 300x 
Pass: Batch: 4.419942ms GPU, 1.33s total GPU, 1.33s total wall, 300x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 4.271864ms GPU, 4.295839ms CPU, 1.36s total GPU, 1.37s total wall, 318x 
Pass: Batch: 4.270734ms GPU, 1.36s total GPU, 1.36s total wall, 318x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.752119ms GPU, 10.776198ms CPU, 3.70s total GPU, 3.71s total wall, 344x 
Pass: Batch: 10.750916ms GPU, 3.70s total GPU, 3.70s total wall, 344x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.115877ms GPU, 6.139785ms CPU, 1.88s total GPU, 1.90s total wall, 308x 
Pass: Batch: 6.114510ms GPU, 1.88s total GPU, 1.88s total wall, 308x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.330112ms GPU, 10.354573ms CPU, 0.10s total GPU, 0.10s total wall, 10x 
Pass: Batch: 10.328822ms GPU, 0.52s total GPU, 0.52s total wall, 50x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 16.856653ms GPU, 16.880831ms CPU, 5.19s total GPU, 5.21s total wall, 308x 
Pass: Batch: 16.855299ms GPU, 5.19s total GPU, 5.19s total wall, 308x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.185589ms GPU, 4.209695ms CPU, 2.89s total GPU, 2.92s total wall, 690x 
Pass: Batch: 4.220659ms GPU, 2.91s total GPU, 2.91s total wall, 690x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.579012ms GPU, 5.603003ms CPU, 2.04s total GPU, 2.06s total wall, 366x 
Pass: Batch: 5.571808ms GPU, 2.04s total GPU, 2.04s total wall, 366x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.839750ms GPU, 5.863845ms CPU, 2.35s total GPU, 2.37s total wall, 402x 
Pass: Batch: 5.838507ms GPU, 2.35s total GPU, 2.35s total wall, 402x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.241006ms GPU, 9.265168ms CPU, 3.90s total GPU, 3.92s total wall, 422x 
Pass: Batch: 9.237809ms GPU, 3.90s total GPU, 3.90s total wall, 422x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.909608ms GPU, 2.933544ms CPU, 1.35s total GPU, 1.37s total wall, 464x 
Pass: Batch: 2.918204ms GPU, 1.35s total GPU, 1.35s total wall, 464x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.094271ms GPU, 3.118376ms CPU, 1.17s total GPU, 1.19s total wall, 378x 
Pass: Batch: 3.102417ms GPU, 1.17s total GPU, 1.17s total wall, 378x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.683866ms GPU, 5.707969ms CPU, 3.36s total GPU, 3.39s total wall, 592x 
Pass: Batch: 5.692333ms GPU, 3.37s total GPU, 3.37s total wall, 592x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.363850ms GPU, 7.388249ms CPU, 4.62s total GPU, 4.65s total wall, 628x 
Pass: Batch: 7.373628ms GPU, 4.63s total GPU, 4.63s total wall, 628x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.642050ms GPU, 6.666195ms CPU, 3.76s total GPU, 3.78s total wall, 566x 
Pass: Batch: 6.657230ms GPU, 3.77s total GPU, 3.77s total wall, 566x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 17.435392ms GPU, 17.460096ms CPU, 14.98s total GPU, 15.02s total wall, 859x 
Pass: Batch: 17.461599ms GPU, 15.00s total GPU, 15.00s total wall, 859x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.899694ms GPU, 11.924025ms CPU, 8.35s total GPU, 8.38s total wall, 702x 
Pass: Batch: 11.914271ms GPU, 8.36s total GPU, 8.36s total wall, 702x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 14.833858ms GPU, 14.858364ms CPU, 10.71s total GPU, 10.74s total wall, 722x 
Pass: Batch: 14.844645ms GPU, 10.72s total GPU, 10.72s total wall, 722x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.644795ms GPU, 15.669046ms CPU, 7.04s total GPU, 7.06s total wall, 450x 
Pass: Batch: 15.638935ms GPU, 7.04s total GPU, 7.04s total wall, 450x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.894685ms GPU, 4.918720ms CPU, 2.32s total GPU, 2.34s total wall, 474x 
Pass: Batch: 4.900613ms GPU, 2.32s total GPU, 2.32s total wall, 474x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.484342ms GPU, 5.508665ms CPU, 1.86s total GPU, 1.88s total wall, 340x 
Pass: Batch: 5.485273ms GPU, 1.86s total GPU, 1.87s total wall, 340x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.397159ms GPU, 11.421803ms CPU, 6.98s total GPU, 7.00s total wall, 612x 
Pass: Batch: 11.404941ms GPU, 6.98s total GPU, 6.98s total wall, 612x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.816539ms GPU, 7.840797ms CPU, 3.94s total GPU, 3.96s total wall, 504x 
Pass: Batch: 7.819918ms GPU, 3.94s total GPU, 3.94s total wall, 504x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.058693ms GPU, 11.083190ms CPU, 6.61s total GPU, 6.64s total wall, 598x 
Pass: Batch: 11.058732ms GPU, 6.61s total GPU, 6.61s total wall, 598x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 16.354137ms GPU, 16.378433ms CPU, 6.93s total GPU, 6.95s total wall, 424x 
Pass: Batch: 16.345877ms GPU, 6.93s total GPU, 6.93s total wall, 424x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.951571ms GPU, 6.975535ms CPU, 3.00s total GPU, 3.02s total wall, 432x 
Pass: Batch: 6.948333ms GPU, 3.00s total GPU, 3.00s total wall, 432x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.045252ms GPU, 7.069299ms CPU, 3.35s total GPU, 3.37s total wall, 476x 
Pass: Batch: 7.042650ms GPU, 3.35s total GPU, 3.35s total wall, 476x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.355232ms GPU, 7.379325ms CPU, 2.63s total GPU, 2.65s total wall, 358x 
Pass: Batch: 7.353372ms GPU, 2.63s total GPU, 2.63s total wall, 358x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.792495ms GPU, 13.816679ms CPU, 6.10s total GPU, 6.12s total wall, 442x 
Pass: Batch: 13.792943ms GPU, 6.10s total GPU, 6.10s total wall, 442x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.978400ms GPU, 3.002462ms CPU, 2.16s total GPU, 2.19s total wall, 724x 
Pass: Batch: 2.983530ms GPU, 2.16s total GPU, 2.16s total wall, 724x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.227975ms GPU, 3.252073ms CPU, 1.14s total GPU, 1.16s total wall, 354x 
Pass: Batch: 3.232641ms GPU, 1.14s total GPU, 1.14s total wall, 354x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.834935ms GPU, 7.859014ms CPU, 3.18s total GPU, 3.20s total wall, 406x 
Pass: Batch: 7.824429ms GPU, 3.18s total GPU, 3.18s total wall, 406x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.848338ms GPU, 11.872778ms CPU, 6.99s total GPU, 7.02s total wall, 590x 
Pass: Batch: 11.859487ms GPU, 7.00s total GPU, 7.00s total wall, 590x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.696538ms GPU, 11.720971ms CPU, 7.51s total GPU, 7.54s total wall, 642x 
Pass: Batch: 11.702495ms GPU, 7.51s total GPU, 7.51s total wall, 642x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 26.686265ms GPU, 26.710842ms CPU, 15.00s total GPU, 15.02s total wall, 562x 
Pass: Batch: 26.693337ms GPU, 15.00s total GPU, 15.00s total wall, 562x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.456222ms GPU, 14.480536ms CPU, 9.51s total GPU, 9.54s total wall, 658x 
Pass: Batch: 14.466955ms GPU, 9.52s total GPU, 9.52s total wall, 658x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 23.043989ms GPU, 23.068437ms CPU, 11.66s total GPU, 11.68s total wall, 506x 
Pass: Batch: 23.036021ms GPU, 11.66s total GPU, 11.66s total wall, 506x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 17.934410ms GPU, 17.958708ms CPU, 10.19s total GPU, 10.21s total wall, 568x 
Pass: Batch: 17.931807ms GPU, 10.19s total GPU, 10.19s total wall, 568x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.964864ms GPU, 4.988984ms CPU, 3.07s total GPU, 3.10s total wall, 618x 
Pass: Batch: 4.977720ms GPU, 3.08s total GPU, 3.08s total wall, 618x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.599808ms GPU, 5.623955ms CPU, 2.22s total GPU, 2.24s total wall, 396x 
Pass: Batch: 5.603830ms GPU, 2.22s total GPU, 2.22s total wall, 396x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.962815ms GPU, 16.987026ms CPU, 7.36s total GPU, 7.38s total wall, 434x 
Pass: Batch: 16.957765ms GPU, 7.36s total GPU, 7.36s total wall, 434x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.998399ms GPU, 10.022561ms CPU, 4.56s total GPU, 4.58s total wall, 456x 
Pass: Batch: 9.997505ms GPU, 4.56s total GPU, 4.56s total wall, 456x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.310854ms GPU, 11.335305ms CPU, 8.10s total GPU, 8.13s total wall, 716x 
Pass: Batch: 11.329872ms GPU, 8.11s total GPU, 8.11s total wall, 716x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 62.277058ms GPU, 62.302156ms CPU, 15.01s total GPU, 15.02s total wall, 241x 
Pass: Batch: 62.262790ms GPU, 15.01s total GPU, 15.01s total wall, 241x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.209062ms GPU, 2.232608ms CPU, 0.45s total GPU, 0.46s total wall, 202x 
Pass: Batch: 2.248268ms GPU, 0.53s total GPU, 0.53s total wall, 237x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.246284ms GPU, 2.269821ms CPU, 0.15s total GPU, 0.15s total wall, 66x 
Pass: Batch: 2.224519ms GPU, 0.52s total GPU, 0.52s total wall, 233x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.331381ms GPU, 2.355205ms CPU, 1.04s total GPU, 1.06s total wall, 448x 
Pass: Batch: 2.333733ms GPU, 1.05s total GPU, 1.05s total wall, 448x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.337609ms GPU, 2.361120ms CPU, 0.92s total GPU, 0.93s total wall, 392x 
Pass: Batch: 2.341243ms GPU, 0.92s total GPU, 0.92s total wall, 392x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.100534ms GPU, 2.124196ms CPU, 1.67s total GPU, 1.70s total wall, 794x 
Pass: Batch: 2.107762ms GPU, 1.67s total GPU, 1.67s total wall, 794x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.116082ms GPU, 2.139534ms CPU, 1.27s total GPU, 1.29s total wall, 598x 
Pass: Batch: 2.119216ms GPU, 1.27s total GPU, 1.27s total wall, 598x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.179832ms GPU, 2.203522ms CPU, 0.81s total GPU, 0.83s total wall, 372x 
Pass: Batch: 2.180195ms GPU, 0.81s total GPU, 0.81s total wall, 372x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.796922ms GPU, 1.820460ms CPU, 0.72s total GPU, 0.74s total wall, 402x 
Pass: Batch: 1.808402ms GPU, 0.73s total GPU, 0.73s total wall, 402x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.784663ms GPU, 1.808353ms CPU, 0.96s total GPU, 0.99s total wall, 540x 
Pass: Batch: 1.791046ms GPU, 0.97s total GPU, 0.97s total wall, 540x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.890796ms GPU, 2.914432ms CPU, 2.11s total GPU, 2.14s total wall, 730x 
Pass: Batch: 2.897580ms GPU, 2.12s total GPU, 2.12s total wall, 730x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.256236ms GPU, 4.279836ms CPU, 2.55s total GPU, 2.57s total wall, 598x 
Pass: Batch: 4.257011ms GPU, 2.55s total GPU, 2.55s total wall, 598x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.630307ms GPU, 3.653813ms CPU, 1.10s total GPU, 1.11s total wall, 302x 
Pass: Batch: 3.630887ms GPU, 1.10s total GPU, 1.10s total wall, 302x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.429105ms GPU, 6.452963ms CPU, 2.74s total GPU, 2.76s total wall, 426x 
Pass: Batch: 6.435619ms GPU, 2.74s total GPU, 2.74s total wall, 426x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.571243ms GPU, 1.594763ms CPU, 0.47s total GPU, 0.49s total wall, 302x 
Pass: Batch: 1.588569ms GPU, 0.53s total GPU, 0.53s total wall, 332x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.391432ms GPU, 1.415205ms CPU, 0.42s total GPU, 0.43s total wall, 300x 
Pass: Batch: 1.405064ms GPU, 0.53s total GPU, 0.53s total wall, 376x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.372811ms GPU, 1.396407ms CPU, 0.77s total GPU, 0.79s total wall, 560x 
Pass: Batch: 1.381029ms GPU, 0.77s total GPU, 0.77s total wall, 560x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.346995ms GPU, 1.370667ms CPU, 0.41s total GPU, 0.43s total wall, 308x 
Pass: Batch: 1.356982ms GPU, 0.53s total GPU, 0.53s total wall, 388x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.425870ms GPU, 2.449359ms CPU, 1.08s total GPU, 1.10s total wall, 446x 
Pass: Batch: 2.427548ms GPU, 1.08s total GPU, 1.08s total wall, 446x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.626803ms GPU, 2.650432ms CPU, 0.82s total GPU, 0.83s total wall, 312x 
Pass: Batch: 2.629619ms GPU, 0.82s total GPU, 0.82s total wall, 312x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.441624ms GPU, 2.465186ms CPU, 0.94s total GPU, 0.96s total wall, 386x 
Pass: Batch: 2.446278ms GPU, 0.94s total GPU, 0.94s total wall, 386x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.444639ms GPU, 2.468326ms CPU, 0.90s total GPU, 0.92s total wall, 370x 
Pass: Batch: 2.442334ms GPU, 0.90s total GPU, 0.90s total wall, 370x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.514307ms GPU, 2.538016ms CPU, 0.78s total GPU, 0.80s total wall, 312x 
Pass: Batch: 2.514386ms GPU, 0.78s total GPU, 0.78s total wall, 312x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.147304ms GPU, 4.170927ms CPU, 0.49s total GPU, 0.49s total wall, 118x 
Pass: Batch: 4.149622ms GPU, 0.52s total GPU, 0.52s total wall, 126x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.308801ms GPU, 2.332464ms CPU, 1.13s total GPU, 1.15s total wall, 488x 
Pass: Batch: 2.309894ms GPU, 1.13s total GPU, 1.13s total wall, 488x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.309663ms GPU, 2.333392ms CPU, 0.69s total GPU, 0.71s total wall, 300x 
Pass: Batch: 2.316506ms GPU, 0.69s total GPU, 0.69s total wall, 300x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.950090ms GPU, 3.973681ms CPU, 1.50s total GPU, 1.52s total wall, 380x 
Pass: Batch: 3.942815ms GPU, 1.50s total GPU, 1.50s total wall, 380x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.196372ms GPU, 5.220083ms CPU, 2.72s total GPU, 2.75s total wall, 524x 
Pass: Batch: 5.191125ms GPU, 2.72s total GPU, 2.72s total wall, 524x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.114418ms GPU, 5.138210ms CPU, 2.42s total GPU, 2.45s total wall, 474x 
Pass: Batch: 5.111169ms GPU, 2.42s total GPU, 2.42s total wall, 474x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.921517ms GPU, 5.945298ms CPU, 2.51s total GPU, 2.53s total wall, 424x 
Pass: Batch: 5.921838ms GPU, 2.51s total GPU, 2.51s total wall, 424x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.478992ms GPU, 4.502522ms CPU, 2.23s total GPU, 2.25s total wall, 498x 
Pass: Batch: 4.483191ms GPU, 2.23s total GPU, 2.23s total wall, 498x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.136603ms GPU, 5.160371ms CPU, 3.24s total GPU, 3.26s total wall, 630x 
Pass: Batch: 5.143967ms GPU, 3.24s total GPU, 3.24s total wall, 630x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.113147ms GPU, 7.136819ms CPU, 1.17s total GPU, 1.17s total wall, 164x 
Pass: Batch: 7.112104ms GPU, 1.17s total GPU, 1.17s total wall, 164x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.687513ms GPU, 1.711402ms CPU, 0.63s total GPU, 0.65s total wall, 374x 
Pass: Batch: 1.690131ms GPU, 0.63s total GPU, 0.63s total wall, 374x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.373357ms GPU, 1.397204ms CPU, 0.44s total GPU, 0.45s total wall, 320x 
Pass: Batch: 1.371635ms GPU, 0.52s total GPU, 0.52s total wall, 380x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.829242ms GPU, 3.852972ms CPU, 1.46s total GPU, 1.48s total wall, 382x 
Pass: Batch: 3.823772ms GPU, 1.46s total GPU, 1.46s total wall, 382x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.731047ms GPU, 3.754615ms CPU, 2.30s total GPU, 2.33s total wall, 616x 
Pass: Batch: 3.727939ms GPU, 2.30s total GPU, 2.30s total wall, 616x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.643497ms GPU, 2.667298ms CPU, 1.06s total GPU, 1.08s total wall, 402x 
Pass: Batch: 2.647264ms GPU, 1.06s total GPU, 1.06s total wall, 402x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 13.723701ms GPU, 13.747408ms CPU, 7.14s total GPU, 7.16s total wall, 520x 
Pass: Batch: 13.722364ms GPU, 7.14s total GPU, 7.14s total wall, 520x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.362248ms GPU, 4.386650ms CPU, 2.19s total GPU, 2.21s total wall, 502x 
Pass: Batch: 4.360408ms GPU, 2.19s total GPU, 2.19s total wall, 502x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.681971ms GPU, 5.706018ms CPU, 5.86s total GPU, 5.91s total wall, 1032x 
Pass: Batch: 5.683129ms GPU, 5.86s total GPU, 5.87s total wall, 1032x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.808008ms GPU, 5.832090ms CPU, 2.03s total GPU, 2.05s total wall, 350x 
Pass: Batch: 5.813985ms GPU, 2.03s total GPU, 2.03s total wall, 350x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.795101ms GPU, 6.819627ms CPU, 3.79s total GPU, 3.82s total wall, 558x 
Pass: Batch: 6.800731ms GPU, 3.79s total GPU, 3.79s total wall, 558x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.952113ms GPU, 2.976243ms CPU, 1.37s total GPU, 1.39s total wall, 464x 
Pass: Batch: 2.962478ms GPU, 1.37s total GPU, 1.37s total wall, 464x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.135874ms GPU, 3.160044ms CPU, 1.62s total GPU, 1.65s total wall, 518x 
Pass: Batch: 3.138238ms GPU, 1.63s total GPU, 1.63s total wall, 518x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.728145ms GPU, 5.752403ms CPU, 3.32s total GPU, 3.35s total wall, 580x 
Pass: Batch: 5.734462ms GPU, 3.33s total GPU, 3.33s total wall, 580x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.465624ms GPU, 7.490043ms CPU, 4.82s total GPU, 4.85s total wall, 646x 
Pass: Batch: 7.474225ms GPU, 4.83s total GPU, 4.83s total wall, 646x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.466757ms GPU, 6.491256ms CPU, 3.56s total GPU, 3.58s total wall, 550x 
Pass: Batch: 6.470362ms GPU, 3.56s total GPU, 3.56s total wall, 550x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 17.311978ms GPU, 17.336804ms CPU, 14.33s total GPU, 14.37s total wall, 828x 
Pass: Batch: 17.320538ms GPU, 14.34s total GPU, 14.34s total wall, 828x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.952512ms GPU, 11.976973ms CPU, 8.89s total GPU, 8.93s total wall, 744x 
Pass: Batch: 11.957609ms GPU, 8.90s total GPU, 8.90s total wall, 744x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 14.877459ms GPU, 14.901918ms CPU, 11.72s total GPU, 11.76s total wall, 788x 
Pass: Batch: 14.893264ms GPU, 11.74s total GPU, 11.74s total wall, 788x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.655383ms GPU, 15.679580ms CPU, 7.80s total GPU, 7.82s total wall, 498x 
Pass: Batch: 15.648827ms GPU, 7.79s total GPU, 7.79s total wall, 498x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.923440ms GPU, 4.947636ms CPU, 1.99s total GPU, 2.01s total wall, 404x 
Pass: Batch: 4.927795ms GPU, 1.99s total GPU, 1.99s total wall, 404x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.494661ms GPU, 5.518983ms CPU, 1.78s total GPU, 1.79s total wall, 324x 
Pass: Batch: 5.496336ms GPU, 1.78s total GPU, 1.78s total wall, 324x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.412506ms GPU, 11.437181ms CPU, 7.19s total GPU, 7.22s total wall, 630x 
Pass: Batch: 11.418439ms GPU, 7.19s total GPU, 7.19s total wall, 630x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.791465ms GPU, 7.815600ms CPU, 3.86s total GPU, 3.89s total wall, 496x 
Pass: Batch: 7.794816ms GPU, 3.87s total GPU, 3.87s total wall, 496x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.073182ms GPU, 11.097867ms CPU, 7.02s total GPU, 7.05s total wall, 634x 
Pass: Batch: 11.080302ms GPU, 7.02s total GPU, 7.03s total wall, 634x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.016075ms GPU, 12.040421ms CPU, 8.96s total GPU, 9.00s total wall, 746x 
Pass: Batch: 12.021713ms GPU, 8.97s total GPU, 8.97s total wall, 746x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.963106ms GPU, 6.987099ms CPU, 2.58s total GPU, 2.59s total wall, 370x 
Pass: Batch: 6.953209ms GPU, 2.57s total GPU, 2.57s total wall, 370x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.975758ms GPU, 6.999821ms CPU, 2.75s total GPU, 2.77s total wall, 394x 
Pass: Batch: 6.973676ms GPU, 2.75s total GPU, 2.75s total wall, 394x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.319013ms GPU, 7.343085ms CPU, 2.47s total GPU, 2.49s total wall, 338x 
Pass: Batch: 7.316114ms GPU, 2.47s total GPU, 2.47s total wall, 338x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.867289ms GPU, 13.891477ms CPU, 6.38s total GPU, 6.40s total wall, 460x 
Pass: Batch: 13.863800ms GPU, 6.38s total GPU, 6.38s total wall, 460x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.983282ms GPU, 3.007321ms CPU, 2.21s total GPU, 2.24s total wall, 740x 
Pass: Batch: 2.986326ms GPU, 2.21s total GPU, 2.21s total wall, 740x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.233451ms GPU, 3.257599ms CPU, 1.24s total GPU, 1.25s total wall, 382x 
Pass: Batch: 3.235371ms GPU, 1.24s total GPU, 1.24s total wall, 382x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.822459ms GPU, 7.846511ms CPU, 3.50s total GPU, 3.52s total wall, 448x 
Pass: Batch: 7.813625ms GPU, 3.50s total GPU, 3.50s total wall, 448x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.868593ms GPU, 11.893103ms CPU, 7.12s total GPU, 7.15s total wall, 600x 
Pass: Batch: 11.880166ms GPU, 7.13s total GPU, 7.13s total wall, 600x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.727089ms GPU, 11.751463ms CPU, 7.97s total GPU, 8.01s total wall, 680x 
Pass: Batch: 11.735839ms GPU, 7.98s total GPU, 7.98s total wall, 680x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 26.563935ms GPU, 26.588464ms CPU, 14.98s total GPU, 15.01s total wall, 564x 
Pass: Batch: 26.566169ms GPU, 14.98s total GPU, 14.98s total wall, 564x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.444115ms GPU, 14.468474ms CPU, 8.06s total GPU, 8.08s total wall, 558x 
Pass: Batch: 14.444950ms GPU, 8.06s total GPU, 8.06s total wall, 558x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.326590ms GPU, 17.351033ms CPU, 14.07s total GPU, 14.11s total wall, 812x 
Pass: Batch: 17.330897ms GPU, 14.07s total GPU, 14.07s total wall, 812x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.855331ms GPU, 17.879606ms CPU, 8.50s total GPU, 8.52s total wall, 476x 
Pass: Batch: 17.846190ms GPU, 8.49s total GPU, 8.49s total wall, 476x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.969881ms GPU, 4.994052ms CPU, 2.56s total GPU, 2.59s total wall, 516x 
Pass: Batch: 4.977464ms GPU, 2.57s total GPU, 2.57s total wall, 516x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.595326ms GPU, 5.619565ms CPU, 2.03s total GPU, 2.04s total wall, 362x 
Pass: Batch: 5.602785ms GPU, 2.03s total GPU, 2.03s total wall, 362x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.943614ms GPU, 16.967863ms CPU, 7.86s total GPU, 7.88s total wall, 464x 
Pass: Batch: 16.937995ms GPU, 7.86s total GPU, 7.86s total wall, 464x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.010250ms GPU, 10.034304ms CPU, 5.21s total GPU, 5.23s total wall, 520x 
Pass: Batch: 10.007775ms GPU, 5.20s total GPU, 5.20s total wall, 520x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.276514ms GPU, 11.301033ms CPU, 5.98s total GPU, 6.00s total wall, 530x 
Pass: Batch: 11.292606ms GPU, 5.99s total GPU, 5.99s total wall, 530x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 61.856692ms GPU, 61.881874ms CPU, 15.03s total GPU, 15.04s total wall, 243x 
Pass: Batch: 61.837960ms GPU, 15.03s total GPU, 15.03s total wall, 243x
```

# Benchmark Results

## bench_add

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|             SoftFloat | 528482304 |    324x |   3.425 ms | 0.10% |   3.401 ms | 0.10% | 155.371G |    324x |   3.400 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 396361728 |    440x | 827.442 us | 0.37% | 803.780 us | 0.37% | 493.122G |    648x | 809.682 us |       finite |
|  CCCL_fp64emu_unp_mid | 528482304 |     10x |   1.954 ms | 0.04% |   1.929 ms | 0.00% | 273.936G |    272x |   1.888 ms | rel 4.54e-15 |
|      CCCL_fp64emu_mid | 528482304 |     10x |   2.386 ms | 0.06% |   2.361 ms | 0.00% | 223.806G |    222x |   2.359 ms | rel 4.11e-15 |
|             BFP64_58b | 528482304 |    334x | 144.967 us | 0.45% | 121.479 us | 0.41% |   4.350T |  12534x | 119.133 us |       finite |
|           uFP64_Exact | 528482304 |    348x |   1.588 ms | 0.30% |   1.565 ms | 0.30% | 337.783G |    348x |   1.592 ms |        0 ULP |
|      CCCL_fp32mp2_mid | 528482304 |    330x | 387.412 us | 1.45% | 363.759 us | 1.52% |   1.453T |   1443x | 366.449 us | rel 8.22e-15 |
|           Native_FP64 | 528482304 |    486x |   2.197 ms | 0.42% |   2.173 ms | 0.42% | 243.215G |    486x |   2.165 ms |        0 ULP |
|              TF72_72b | 528482304 |    314x |   1.440 ms | 0.80% |   1.416 ms | 0.81% | 373.230G |    366x |   1.450 ms | rel 4.54e-15 |
|              DF64_48b | 528482304 |    324x | 690.325 us | 1.54% | 666.529 us | 1.59% | 792.887G |    790x | 673.533 us | rel 2.57e-14 |
|             uFP64_61b | 528482304 |    322x |   1.240 ms | 0.99% |   1.216 ms | 1.00% | 434.491G |    434x |   1.202 ms | rel 4.54e-15 |
|        uFP64_DualPipe | 528482304 |     10x | 928.153 us | 0.07% | 904.192 us | 0.00% | 584.480G |    577x | 901.638 us |       finite |
| CCCL_fp64emu_unp_high | 528482304 |    360x |   2.636 ms | 0.02% |   2.612 ms | 0.02% | 202.314G |    360x |   2.610 ms | rel 4.54e-15 |
|    uFP64_Exact_Native | 528482304 |    312x |   1.616 ms | 0.43% |   1.592 ms | 0.44% | 331.914G |    329x |   1.606 ms |        0 ULP |
|     CCCL_fp64emu_high | 528482304 |    368x |   3.985 ms | 0.37% |   3.961 ms | 0.37% | 133.407G |    368x |   3.952 ms |        0 ULP |
|          Mesa_float64 | 528482304 |    374x |   4.137 ms | 0.14% |   4.114 ms | 0.14% | 128.471G |    374x |   4.112 ms |        0 ULP |

## bench_mul

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|  uFP64_Exact_DualPipe | 396361728 |    344x | 720.040 us | 0.53% | 696.359 us | 0.54% | 569.192G |    749x | 705.417 us |       finite |
|         TF64_Anchored | 528482304 |     10x | 856.801 us | 0.08% | 832.512 us | 0.00% | 634.804G |    629x | 847.655 us | rel 1.33e-15 |
|           uFP64_Exact | 528482304 |     10x |   1.417 ms | 0.06% |   1.393 ms | 0.00% | 379.482G |    376x |   1.374 ms |        0 ULP |
|             SoftFloat | 528482304 |    366x |   2.995 ms | 0.33% |   2.971 ms | 0.33% | 177.873G |    366x |   2.975 ms |        0 ULP |
|           Native_FP64 | 528482304 |    452x |   2.198 ms | 0.54% |   2.174 ms | 0.54% | 243.054G |    452x |   2.165 ms |        0 ULP |
|         TF64_DualPipe | 346816512 |    772x | 468.688 us | 0.90% | 445.054 us | 0.94% | 779.268G |   1162x | 452.297 us |       finite |
|              TF72_72b | 528482304 |    904x |   1.704 ms | 1.26% |   1.680 ms | 1.28% | 314.621G |    904x |   1.684 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 528482304 |    388x | 287.710 us | 1.71% | 263.952 us | 1.82% |   2.002T |   1984x | 268.677 us | rel 1.18e-13 |
|             BFP64_58b | 528482304 |    304x | 515.092 us | 0.81% | 491.217 us | 0.82% |   1.076T |   1066x | 494.616 us |       finite |
|        uFP64_DualPipe | 528482304 |    354x | 598.658 us | 0.78% | 574.915 us | 0.78% | 919.235G |    908x | 571.720 us |       finite |
|     CCCL_fp64emu_high | 528482304 |    248x |   3.175 ms | 0.23% |   3.151 ms | 0.23% | 167.732G |    248x |   3.147 ms |        0 ULP |
| CCCL_fp64emu_unp_high | 528482304 |    338x |   1.434 ms | 0.58% |   1.410 ms | 0.59% | 374.707G |    374x |   1.407 ms | rel 1.33e-15 |
|          Mesa_float64 | 528482304 |    456x |   3.547 ms | 0.41% |   3.523 ms | 0.41% | 150.000G |    456x |   3.526 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    310x |   1.429 ms | 0.43% |   1.405 ms | 0.43% | 376.137G |    372x |   1.400 ms |        0 ULP |
|              DF64_48b | 528482304 |    400x | 284.486 us | 0.57% | 260.882 us | 0.56% |   2.026T |   1992x | 266.400 us | rel 1.16e-13 |
|             uFP64_61b | 528482304 |    708x | 706.325 us | 0.66% | 682.690 us | 0.67% | 774.117G |    770x | 688.632 us | rel 2.22e-15 |
|        BFP64_DualPipe | 792723456 |    348x | 627.731 us | 0.64% | 604.116 us | 0.64% |   1.312T |    868x | 595.449 us |       finite |
|      CCCL_fp64emu_mid | 528482304 |    318x |   1.299 ms | 0.65% |   1.275 ms | 0.66% | 414.395G |    409x |   1.282 ms | rel 3.09e-14 |
|  CCCL_fp64emu_unp_mid | 528482304 |    192x | 724.704 us | 0.25% | 700.960 us | 0.22% | 753.941G |    747x | 704.852 us | rel 1.78e-15 |

## bench_fma

### [0] NVIDIA A40

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|          CCCL_fp32mp2_mid |  528482304 |    526x | 538.155 us | 0.83% | 514.159 us | 0.86% |   1.028T |   1007x | 522.006 us | rel 6.01e-14 |
|            uFP64_DualPipe |  660602880 |    150x |   1.489 ms | 0.69% |   1.466 ms | 0.69% | 450.769G |    358x |   1.462 ms |       finite |
|          CCCL_fp32mp2_low |  528482304 |    596x | 494.368 us | 1.12% | 470.391 us | 1.13% |   1.123T |   1102x | 474.722 us | rel 4.06e-13 |
|             DF64_Lazy_48b |  528482304 |    364x | 375.195 us | 0.60% | 351.429 us | 0.60% |   1.504T |   1476x | 353.299 us | rel 1.15e-04 |
|  CCCL_fp64emu_unp_mid_fma |  528482304 |    506x |   5.244 ms | 0.71% |   5.220 ms | 0.71% | 101.240G |    506x |   5.233 ms | rel 8.68e-16 |
|               uFP64_Exact |  528482304 |    308x |   2.663 ms | 0.47% |   2.639 ms | 0.48% | 200.233G |    308x |   2.659 ms |        0 ULP |
|            BFP64_DualPipe | 1189085184 |    454x |   1.006 ms | 0.56% | 981.547 us | 0.58% |   1.211T |    531x | 974.034 us |       finite |
|     TriPipe_TC_BFP_Native | 1321205760 |    328x | 855.302 us | 0.49% | 831.607 us | 0.50% |   1.589T |    630x | 821.399 us |       finite |
|        uFP64_Exact_Native |  528482304 |    566x |   2.694 ms | 0.63% |   2.670 ms | 0.63% | 197.941G |    566x |   2.671 ms |        0 ULP |
|        BFP64_SplitAcc_58b |  528482304 |    332x | 499.331 us | 0.44% | 475.759 us | 0.45% |   1.111T |   1098x | 478.591 us |       finite |
|           Ozaki2_DualPipe | 1085865984 |    444x | 153.901 us | 0.68% | 130.405 us | 0.53% |   8.327T |  11592x | 127.063 us |       finite |
|          TF72_Kouya26_72b |  528482304 |    306x |   2.525 ms | 1.24% |   2.500 ms | 1.24% | 211.364G |    306x |   2.520 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  528482304 |    426x |   5.268 ms | 0.78% |   5.244 ms | 0.78% | 100.784G |    426x |   5.241 ms | rel 8.68e-16 |
|                 SoftFloat |  528482304 |    446x |   5.577 ms | 0.53% |   5.553 ms | 0.54% |  95.167G |    446x |   5.558 ms |        0 ULP |
|          DF64_Kouya26_48b |  528482304 |    376x | 632.386 us | 1.89% | 608.656 us | 1.95% | 868.277G |    877x | 614.657 us | rel 6.59e-14 |
|  CCCL_fp64emu_unp_mid_mad |  528482304 |    484x |   2.687 ms | 0.69% |   2.664 ms | 0.70% | 198.413G |    484x |   2.664 ms | rel 8.68e-16 |
|                 uFP64_61b |  528482304 |    354x |   1.921 ms | 0.32% |   1.897 ms | 0.33% | 278.544G |    354x |   1.909 ms | rel 1.08e-15 |
|      uFP64_Exact_DualPipe |  528482304 |    246x |   1.372 ms | 0.90% |   1.348 ms | 0.91% | 392.087G |    387x |   1.368 ms |       finite |
|               Native_FP64 |  528482304 |    446x |   2.200 ms | 0.69% |   2.176 ms | 0.69% | 242.867G |    446x |   2.165 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad |  528482304 |    672x |   4.730 ms | 0.76% |   4.706 ms | 0.76% | 112.292G |    672x |   4.730 ms | rel 6.51e-16 |
|             Ozaki2_CRT_S8 | 2113929216 |    302x | 260.732 us | 0.27% | 237.205 us | 0.21% |   8.912T |   2177x | 233.660 us |       finite |
|            TC_FP64_MMA_S8 |  528482304 |    322x | 256.261 us | 0.25% | 232.855 us | 0.22% |   2.270T |   2215x | 230.162 us |       finite |
|     CCCL_fp64emu_high_fma |  528482304 |    354x |   7.427 ms | 0.54% |   7.403 ms | 0.54% |  71.386G |    354x |   7.416 ms |        0 ULP |
|              DF64_Opt_48b |  528482304 |    390x | 585.004 us | 1.32% | 561.165 us | 1.36% | 941.759G |    926x | 569.868 us | rel 8.89e-14 |

## bench_div_sqrt

### [0] NVIDIA A40

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |            SoftFloat | 132120576 |    324x |   1.707 ms | 1.09% |   1.683 ms | 1.10% |  78.495G |    324x |   1.687 ms |        0 ULP |
|  sqrt |            SoftFloat | 132120576 |    536x |   1.357 ms | 0.52% |   1.333 ms | 0.53% |  99.105G |    536x |   1.340 ms |        0 ULP |
|   div |      uFP64_Cubic_60b | 132120576 |    352x | 732.272 us | 0.52% | 708.494 us | 0.52% | 186.481G |    736x | 713.760 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 132120576 |    400x | 475.156 us | 0.37% | 451.546 us | 0.36% | 292.596G |   1152x | 457.256 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 132120576 |    314x | 481.393 us | 0.53% | 457.686 us | 0.52% | 288.671G |   1139x | 457.964 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 132120576 |    360x | 171.154 us | 0.45% | 147.613 us | 0.34% | 895.047G |   3449x | 153.161 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 132120576 |    394x | 381.203 us | 1.95% | 357.576 us | 2.04% | 369.489G |   1468x | 354.108 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 132120576 |    366x | 361.654 us | 0.38% | 338.144 us | 0.36% | 390.722G |   1538x | 340.984 us | rel 3.70e-15 |
|   div |    CCCL_fp64emu_high | 132120576 |    420x |   1.794 ms | 0.70% |   1.769 ms | 0.71% |  74.672G |    420x |   1.768 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 132120576 |    534x |   1.732 ms | 0.64% |   1.708 ms | 0.64% |  77.342G |    534x |   1.715 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 132120576 |    450x |   3.491 ms | 0.55% |   3.467 ms | 0.55% |  38.109G |    450x |   3.472 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe |  78446592 |    408x | 507.735 us | 0.88% | 483.960 us | 0.91% | 162.093G |   1070x | 493.825 us |       finite |
|   div |         DF64_Opt_48b | 132120576 |    556x | 176.862 us | 0.98% | 153.495 us | 1.02% | 860.749G |   3337x | 155.743 us | rel 1.19e-13 |
|  sqrt |         Mesa_float64 | 132120576 |    680x |   2.581 ms | 1.09% |   2.557 ms | 1.10% |  51.663G |    680x |   2.573 ms |        0 ULP |
|   div |       uFP64_DualPipe |  74317824 |    434x | 394.431 us | 0.35% | 370.674 us | 0.33% | 200.494G |   1400x | 375.376 us |       finite |
|   div | CCCL_fp64emu_unp_mid | 132120576 |    334x |   1.644 ms | 0.55% |   1.620 ms | 0.55% |  81.569G |    334x |   1.626 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 132120576 |    750x |   1.521 ms | 0.49% |   1.497 ms | 0.49% |  88.270G |    750x |   1.500 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 132120576 |    364x |   2.996 ms | 0.61% |   2.972 ms | 0.62% |  44.452G |    364x |   2.976 ms | rel 1.76e-16 |
|   div |          Native_FP64 | 132120576 |    338x |   4.084 ms | 0.58% |   4.060 ms | 0.58% |  32.543G |    338x |   4.046 ms |        0 ULP |
|  sqrt |          Native_FP64 | 132120576 |    258x |   4.084 ms | 0.02% |   4.060 ms | 0.01% |  32.543G |    258x |   4.058 ms |        0 ULP |
| rsqrt |          Native_FP64 | 132120576 |    308x |   2.643 ms | 0.03% |   2.620 ms | 0.02% |  50.434G |    308x |   2.617 ms |        0 ULP |
|   div |          uFP64_Exact | 132120576 |    348x | 917.252 us | 0.70% | 893.296 us | 0.71% | 147.902G |    579x | 908.709 us |        0 ULP |
|  sqrt |          uFP64_Exact | 132120576 |    470x | 663.825 us | 1.05% | 640.015 us | 1.09% | 206.433G |    825x | 635.961 us |        0 ULP |
| rsqrt |          uFP64_Exact | 132120576 |    316x | 504.641 us | 0.92% | 481.108 us | 0.94% | 274.617G |   1086x | 480.578 us |        0 ULP |
|   div |   uFP64_Exact_Native | 132120576 |    326x | 936.269 us | 0.54% | 912.321 us | 0.55% | 144.818G |    571x | 919.202 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 132120576 |    528x | 660.336 us | 0.36% | 636.435 us | 0.35% | 207.595G |    823x | 639.642 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 132120576 |    394x | 506.287 us | 1.15% | 482.657 us | 1.19% | 273.736G |   1086x | 480.607 us |        0 ULP |

## bench_math

### [0] NVIDIA A40

|  Op   | Domain |       Method       |   Ops    | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU |    Verify    |    SlowPath     |
|-------|--------|--------------------|----------|---------|-----------|-------|-----------|-------|---------|---------|-----------|--------------|-----------------|
|   log | Narrow |        Native_FP64 | 66060288 |    312x |  8.183 ms | 0.33% |  8.159 ms | 0.33% |  8.096G |    312x |  8.148 ms |        0 ULP |               - |
|  log2 | Narrow |        Native_FP64 | 66060288 |    486x |  8.715 ms | 0.01% |  8.692 ms | 0.01% |  7.600G |    486x |  8.690 ms |        0 ULP |               - |
| log10 | Narrow |        Native_FP64 | 66060288 |    304x |  8.715 ms | 0.01% |  8.692 ms | 0.01% |  7.600G |    304x |  8.690 ms |        0 ULP |               - |
| log1p | Narrow |        Native_FP64 | 66060288 |    404x | 14.106 ms | 0.01% | 14.082 ms | 0.01% |  4.691G |    404x | 14.080 ms |        0 ULP |               - |
|   exp | Narrow |        Native_FP64 | 66060288 |    314x |  4.335 ms | 0.02% |  4.311 ms | 0.01% | 15.322G |    314x |  4.309 ms |        0 ULP |               - |
|  exp2 | Narrow |        Native_FP64 | 66060288 |    366x |  4.602 ms | 0.01% |  4.578 ms | 0.01% | 14.429G |    366x |  4.576 ms |        0 ULP |               - |
| expm1 | Narrow |        Native_FP64 | 66060288 |    502x |  5.334 ms | 0.01% |  5.311 ms | 0.01% | 12.439G |    502x |  5.309 ms |        0 ULP |               - |
|   sin | Narrow |        Native_FP64 | 66060288 |    326x |  4.966 ms | 0.02% |  4.942 ms | 0.02% | 13.367G |    326x |  4.940 ms |        0 ULP |               - |
|   cos | Narrow |        Native_FP64 | 66060288 |    310x |  4.954 ms | 0.02% |  4.931 ms | 0.02% | 13.398G |    310x |  4.929 ms |        0 ULP |               - |
|   tan | Narrow |        Native_FP64 | 66060288 |    324x |  6.965 ms | 0.01% |  6.941 ms | 0.01% |  9.517G |    324x |  6.939 ms |        0 ULP |               - |
|  atan | Narrow |        Native_FP64 | 66060288 |    312x |  6.715 ms | 0.01% |  6.691 ms | 0.01% |  9.873G |    312x |  6.689 ms |        0 ULP |               - |
| atan2 | Narrow |        Native_FP64 | 66060288 |    302x | 10.070 ms | 0.01% | 10.046 ms | 0.01% |  6.576G |    302x | 10.044 ms |        0 ULP |               - |
|   pow | Narrow |        Native_FP64 | 66060288 |    322x | 22.679 ms | 0.00% | 22.655 ms | 0.00% |  2.916G |    322x | 22.653 ms |        0 ULP |               - |
|  cbrt | Narrow |        Native_FP64 | 66060288 |    310x |  4.151 ms | 0.02% |  4.127 ms | 0.01% | 16.005G |    310x |  4.125 ms |        0 ULP |               - |
| hypot | Narrow |        Native_FP64 | 66060288 |     10x |  4.012 ms | 0.03% |  3.987 ms | 0.00% | 16.567G |    131x |  3.986 ms |        0 ULP |               - |
|  sinh | Narrow |        Native_FP64 | 66060288 |    332x |  2.680 ms | 0.02% |  2.656 ms | 0.01% | 24.870G |    332x |  2.654 ms |        0 ULP |               - |
|  cosh | Narrow |        Native_FP64 | 66060288 |     10x |  5.855 ms | 0.01% |  5.831 ms | 0.00% | 11.330G |     90x |  5.829 ms |        0 ULP |               - |
|  tanh | Narrow |        Native_FP64 | 66060288 |    306x | 10.050 ms | 0.01% | 10.026 ms | 0.01% |  6.589G |    306x | 10.024 ms |        0 ULP |               - |
|  erfc | Narrow |        Native_FP64 | 66060288 |    334x | 16.589 ms | 0.01% | 16.565 ms | 0.00% |  3.988G |    334x | 16.563 ms |        0 ULP |               - |
|   log |   Wide |        Native_FP64 | 66060288 |    330x |  8.466 ms | 0.01% |  8.442 ms | 0.01% |  7.825G |    330x |  8.441 ms |        0 ULP |               - |
|  log2 |   Wide |        Native_FP64 | 66060288 |    428x |  9.008 ms | 0.01% |  8.984 ms | 0.01% |  7.353G |    428x |  8.983 ms |        0 ULP |               - |
| log10 |   Wide |        Native_FP64 | 66060288 |    360x |  9.008 ms | 0.01% |  8.984 ms | 0.01% |  7.353G |    360x |  8.983 ms |        0 ULP |               - |
| log1p |   Wide |        Native_FP64 | 66060288 |    322x | 14.429 ms | 0.01% | 14.405 ms | 0.00% |  4.586G |    322x | 14.404 ms |        0 ULP |               - |
|   exp |   Wide |        Native_FP64 | 66060288 |     10x |  4.616 ms | 0.04% |  4.592 ms | 0.00% | 14.387G |    114x |  4.590 ms |        0 ULP |               - |
|  exp2 |   Wide |        Native_FP64 | 66060288 |    124x |  4.882 ms | 0.01% |  4.858 ms | 0.01% | 13.598G |    124x |  4.857 ms |        0 ULP |               - |
| expm1 |   Wide |        Native_FP64 | 66060288 |     10x |  6.167 ms | 0.02% |  6.143 ms | 0.00% | 10.754G |     85x |  6.142 ms |        0 ULP |               - |
|   sin |   Wide |        Native_FP64 | 66060288 |    584x |  5.306 ms | 0.02% |  5.282 ms | 0.02% | 12.506G |    584x |  5.281 ms |        0 ULP |               - |
|   cos |   Wide |        Native_FP64 | 66060288 |    370x |  5.307 ms | 0.03% |  5.283 ms | 0.02% | 12.503G |    370x |  5.282 ms |        0 ULP |               - |
|   tan |   Wide |        Native_FP64 | 66060288 |    312x |  9.117 ms | 0.08% |  9.093 ms | 0.08% |  7.265G |    312x |  9.092 ms |        0 ULP |               - |
|  atan |   Wide |        Native_FP64 | 66060288 |    342x |  8.010 ms | 0.01% |  7.986 ms | 0.01% |  8.272G |    342x |  7.985 ms |        0 ULP |               - |
| atan2 |   Wide |        Native_FP64 | 66060288 |    314x | 10.364 ms | 0.01% | 10.340 ms | 0.01% |  6.389G |    314x | 10.339 ms |        0 ULP |               - |
|   pow |   Wide |        Native_FP64 | 66060288 |    346x | 22.971 ms | 0.00% | 22.947 ms | 0.00% |  2.879G |    346x | 22.945 ms |        0 ULP |               - |
|  cbrt |   Wide |        Native_FP64 | 66060288 |    300x |  4.445 ms | 0.02% |  4.421 ms | 0.01% | 14.941G |    300x |  4.420 ms |        0 ULP |               - |
| hypot |   Wide |        Native_FP64 | 66060288 |    318x |  4.296 ms | 0.02% |  4.272 ms | 0.01% | 15.464G |    318x |  4.271 ms |        0 ULP |               - |
|  sinh |   Wide |        Native_FP64 | 66060288 |    344x | 10.776 ms | 0.01% | 10.752 ms | 0.00% |  6.144G |    344x | 10.751 ms |        0 ULP |               - |
|  cosh |   Wide |        Native_FP64 | 66060288 |    308x |  6.140 ms | 0.01% |  6.116 ms | 0.01% | 10.801G |    308x |  6.115 ms |        0 ULP |               - |
|  tanh |   Wide |        Native_FP64 | 66060288 |     10x | 10.355 ms | 0.01% | 10.330 ms | 0.00% |  6.395G |     50x | 10.329 ms |        0 ULP |               - |
|  erfc |   Wide |        Native_FP64 | 66060288 |    308x | 16.881 ms | 0.00% | 16.857 ms | 0.00% |  3.919G |    308x | 16.855 ms |        0 ULP |               - |
|   log | Narrow |        uFP64_Exact | 66060288 |    690x |  4.210 ms | 0.87% |  4.186 ms | 0.88% | 15.783G |    690x |  4.221 ms | rel 1.54e-16 |   0.0008% (528) |
|  log2 | Narrow |        uFP64_Exact | 66060288 |    366x |  5.603 ms | 0.29% |  5.579 ms | 0.28% | 11.841G |    366x |  5.572 ms | rel 4.11e-16 |   0.0008% (518) |
| log10 | Narrow |        uFP64_Exact | 66060288 |    402x |  5.864 ms | 0.13% |  5.840 ms | 0.13% | 11.312G |    402x |  5.839 ms | rel 3.50e-16 |   0.0007% (474) |
| log1p | Narrow |        uFP64_Exact | 66060288 |    422x |  9.265 ms | 0.18% |  9.241 ms | 0.18% |  7.149G |    422x |  9.238 ms | rel 2.87e-16 |  0.0121% (7978) |
|   exp | Narrow |        uFP64_Exact | 66060288 |    464x |  2.934 ms | 0.78% |  2.910 ms | 0.79% | 22.704G |    464x |  2.918 ms | rel 2.70e-16 |   0.0008% (531) |
|  exp2 | Narrow |        uFP64_Exact | 66060288 |    378x |  3.118 ms | 0.60% |  3.094 ms | 0.60% | 21.349G |    378x |  3.102 ms | rel 3.17e-16 |   0.0008% (531) |
| expm1 | Narrow |        uFP64_Exact | 66060288 |    592x |  5.708 ms | 0.54% |  5.684 ms | 0.54% | 11.622G |    592x |  5.692 ms | rel 3.48e-16 |  0.0120% (7929) |
|   sin | Narrow |        uFP64_Exact | 66060288 |    628x |  7.388 ms | 0.85% |  7.364 ms | 0.86% |  8.971G |    628x |  7.374 ms | rel 2.38e-16 | 0.0487% (32159) |
|   cos | Narrow |        uFP64_Exact | 66060288 |    566x |  6.666 ms | 0.58% |  6.642 ms | 0.58% |  9.946G |    566x |  6.657 ms | rel 2.58e-16 | 0.0492% (32524) |
|   tan | Narrow |        uFP64_Exact | 66060288 |    859x | 17.460 ms | 0.64% | 17.435 ms | 0.65% |  3.789G |    859x | 17.462 ms | rel 2.04e-16 | 0.0972% (64201) |
|  atan | Narrow |        uFP64_Exact | 66060288 |    702x | 11.924 ms | 0.58% | 11.900 ms | 0.58% |  5.551G |    702x | 11.914 ms | rel 2.47e-16 |  0.0121% (8016) |
| atan2 | Narrow |        uFP64_Exact | 66060288 |    722x | 14.858 ms | 0.56% | 14.834 ms | 0.56% |  4.453G |    722x | 14.845 ms | rel 3.14e-16 |  0.0121% (7991) |
|   pow | Narrow |        uFP64_Exact | 66060288 |    450x | 15.669 ms | 0.23% | 15.645 ms | 0.23% |  4.223G |    450x | 15.639 ms | rel 2.99e-16 |  0.0062% (4103) |
|  cbrt | Narrow |        uFP64_Exact | 66060288 |    474x |  4.919 ms | 0.55% |  4.895 ms | 0.55% | 13.496G |    474x |  4.901 ms |        0 ULP |   0.0008% (518) |
| hypot | Narrow |        uFP64_Exact | 66060288 |    340x |  5.509 ms | 0.42% |  5.484 ms | 0.43% | 12.045G |    340x |  5.485 ms | rel 2.59e-16 |   0.0008% (534) |
|  sinh | Narrow |        uFP64_Exact | 66060288 |    612x | 11.422 ms | 0.57% | 11.397 ms | 0.58% |  5.796G |    612x | 11.405 ms | rel 4.19e-16 | 0.0487% (32146) |
|  cosh | Narrow |        uFP64_Exact | 66060288 |    504x |  7.841 ms | 0.56% |  7.817 ms | 0.56% |  8.451G |    504x |  7.820 ms | rel 3.91e-16 |   0.0015% (986) |
|  tanh | Narrow |        uFP64_Exact | 66060288 |    598x | 11.083 ms | 0.50% | 11.059 ms | 0.51% |  5.974G |    598x | 11.059 ms | rel 2.49e-16 | 0.0245% (16152) |
|  erfc | Narrow |        uFP64_Exact | 66060288 |    424x | 16.378 ms | 0.22% | 16.354 ms | 0.22% |  4.039G |    424x | 16.346 ms | rel 2.34e-16 |  0.0029% (1935) |
|   log |   Wide |        uFP64_Exact | 66060288 |    432x |  6.976 ms | 0.13% |  6.952 ms | 0.13% |  9.503G |    432x |  6.948 ms |        0 ULP |   0.0008% (525) |
|  log2 |   Wide |        uFP64_Exact | 66060288 |    476x |  7.069 ms | 0.10% |  7.045 ms | 0.10% |  9.377G |    476x |  7.043 ms | rel 2.50e-14 |   0.0006% (422) |
| log10 |   Wide |        uFP64_Exact | 66060288 |    358x |  7.379 ms | 0.10% |  7.355 ms | 0.10% |  8.981G |    358x |  7.353 ms | rel 2.68e-14 |   0.0010% (669) |
| log1p |   Wide |        uFP64_Exact | 66060288 |    442x | 13.817 ms | 0.15% | 13.792 ms | 0.15% |  4.790G |    442x | 13.793 ms |        0 ULP |  0.0119% (7873) |
|   exp |   Wide |        uFP64_Exact | 66060288 |    724x |  3.002 ms | 1.02% |  2.978 ms | 1.02% | 22.180G |    724x |  2.984 ms | rel 1.98e-16 |   0.0007% (475) |
|  exp2 |   Wide |        uFP64_Exact | 66060288 |    354x |  3.252 ms | 0.43% |  3.228 ms | 0.43% | 20.465G |    354x |  3.233 ms | rel 2.03e-16 |   0.0007% (475) |
| expm1 |   Wide |        uFP64_Exact | 66060288 |    406x |  7.859 ms | 0.37% |  7.835 ms | 0.37% |  8.432G |    406x |  7.824 ms | rel 1.98e-16 |  0.0060% (3987) |
|   sin |   Wide |        uFP64_Exact | 66060288 |    590x | 11.873 ms | 0.45% | 11.848 ms | 0.45% |  5.575G |    590x | 11.859 ms | rel 1.32e-15 | 0.0483% (31924) |
|   cos |   Wide |        uFP64_Exact | 66060288 |    642x | 11.721 ms | 0.52% | 11.697 ms | 0.52% |  5.648G |    642x | 11.702 ms | rel 2.84e-16 | 0.0498% (32891) |
|   tan |   Wide |        uFP64_Exact | 66060288 |    562x | 26.711 ms | 0.54% | 26.686 ms | 0.54% |  2.475G |    562x | 26.693 ms | rel 2.93e-16 | 0.0985% (65080) |
|  atan |   Wide |        uFP64_Exact | 66060288 |    658x | 14.481 ms | 0.38% | 14.456 ms | 0.38% |  4.570G |    658x | 14.467 ms | rel 8.48e-16 |  0.0123% (8096) |
| atan2 |   Wide |        uFP64_Exact | 66060288 |    506x | 23.068 ms | 0.19% | 23.044 ms | 0.19% |  2.867G |    506x | 23.036 ms | rel 6.53e-16 |  0.0120% (7912) |
|   pow |   Wide |        uFP64_Exact | 66060288 |    568x | 17.959 ms | 0.21% | 17.934 ms | 0.21% |  3.683G |    568x | 17.932 ms | rel 3.90e-16 |  0.0063% (4161) |
|  cbrt |   Wide |        uFP64_Exact | 66060288 |    618x |  4.989 ms | 0.73% |  4.965 ms | 0.73% | 13.306G |    618x |  4.978 ms |        0 ULP |   0.0008% (524) |
| hypot |   Wide |        uFP64_Exact | 66060288 |    396x |  5.624 ms | 0.37% |  5.600 ms | 0.37% | 11.797G |    396x |  5.604 ms | rel 2.24e-16 |   0.0007% (480) |
|  sinh |   Wide |        uFP64_Exact | 66060288 |    434x | 16.987 ms | 0.23% | 16.963 ms | 0.23% |  3.894G |    434x | 16.958 ms | rel 4.23e-16 | 0.0244% (16101) |
|  cosh |   Wide |        uFP64_Exact | 66060288 |    456x | 10.023 ms | 0.18% |  9.998 ms | 0.18% |  6.607G |    456x |  9.998 ms | rel 2.10e-16 |   0.0012% (813) |
|  tanh |   Wide |        uFP64_Exact | 66060288 |    716x | 11.335 ms | 0.50% | 11.311 ms | 0.50% |  5.840G |    716x | 11.330 ms | rel 6.44e-16 | 0.0239% (15788) |
|  erfc |   Wide |        uFP64_Exact | 66060288 |    241x | 62.302 ms | 0.35% | 62.277 ms | 0.35% |  1.061G |    241x | 62.263 ms | rel 3.59e-16 |  0.0032% (2095) |
|   log | Narrow |         uFP64_Fast | 66060288 |    202x |  2.233 ms | 0.45% |  2.209 ms | 0.46% | 29.904G |    237x |  2.248 ms | rel 5.82e-16 |               - |
|  log2 | Narrow |         uFP64_Fast | 66060288 |     66x |  2.270 ms | 0.16% |  2.246 ms | 0.16% | 29.409G |    233x |  2.225 ms | rel 4.39e-16 |               - |
| log10 | Narrow |         uFP64_Fast | 66060288 |    448x |  2.355 ms | 0.68% |  2.331 ms | 0.69% | 28.335G |    448x |  2.334 ms | rel 5.03e-16 |               - |
| log1p | Narrow |         uFP64_Fast | 66060288 |    392x |  2.361 ms | 0.51% |  2.338 ms | 0.52% | 28.260G |    392x |  2.341 ms | rel 4.24e-16 |               - |
|   exp | Narrow |         uFP64_Fast | 66060288 |    794x |  2.124 ms | 0.58% |  2.101 ms | 0.58% | 31.449G |    794x |  2.108 ms | rel 4.06e-16 |               - |
|  exp2 | Narrow |         uFP64_Fast | 66060288 |    598x |  2.140 ms | 0.52% |  2.116 ms | 0.52% | 31.218G |    598x |  2.119 ms | rel 4.76e-16 |               - |
| expm1 | Narrow |         uFP64_Fast | 66060288 |    372x |  2.204 ms | 0.42% |  2.180 ms | 0.42% | 30.305G |    372x |  2.180 ms | rel 3.54e-16 |               - |
|   sin | Narrow |         uFP64_Fast | 66060288 |    402x |  1.820 ms | 0.45% |  1.797 ms | 0.45% | 36.763G |    402x |  1.808 ms | rel 4.55e-16 |               - |
|   cos | Narrow |         uFP64_Fast | 66060288 |    540x |  1.808 ms | 0.51% |  1.785 ms | 0.51% | 37.016G |    540x |  1.791 ms | rel 3.85e-16 |               - |
|   tan | Narrow |         uFP64_Fast | 66060288 |    730x |  2.914 ms | 0.51% |  2.891 ms | 0.51% | 22.852G |    730x |  2.898 ms | rel 6.03e-16 |               - |
|  atan | Narrow |         uFP64_Fast | 66060288 |    598x |  4.280 ms | 0.42% |  4.256 ms | 0.42% | 15.521G |    598x |  4.257 ms | rel 4.92e-16 |               - |
| atan2 | Narrow |         uFP64_Fast | 66060288 |    302x |  3.654 ms | 0.38% |  3.630 ms | 0.38% | 18.197G |    302x |  3.631 ms | rel 4.69e-16 |               - |
|   pow | Narrow |         uFP64_Fast | 66060288 |    426x |  6.453 ms | 0.29% |  6.429 ms | 0.29% | 10.275G |    426x |  6.436 ms | rel 3.01e-16 |               - |
|  cbrt | Narrow |         uFP64_Fast | 66060288 |    302x |  1.595 ms | 0.48% |  1.571 ms | 0.49% | 42.043G |    332x |  1.589 ms | rel 4.31e-16 |               - |
| hypot | Narrow |         uFP64_Fast | 66060288 |    300x |  1.415 ms | 0.21% |  1.391 ms | 0.20% | 47.476G |    376x |  1.405 ms | rel 5.15e-16 |               - |
|  sinh | Narrow |         uFP64_Fast | 66060288 |    560x |  1.396 ms | 0.47% |  1.373 ms | 0.47% | 48.120G |    560x |  1.381 ms | rel 4.40e-16 |               - |
|  cosh | Narrow |         uFP64_Fast | 66060288 |    308x |  1.371 ms | 0.46% |  1.347 ms | 0.46% | 49.043G |    388x |  1.357 ms | rel 3.94e-16 |               - |
|  tanh | Narrow |         uFP64_Fast | 66060288 |    446x |  2.449 ms | 0.45% |  2.426 ms | 0.46% | 27.232G |    446x |  2.428 ms | rel 3.70e-16 |               - |
|  erfc | Narrow |         uFP64_Fast | 66060288 |    312x |  2.650 ms | 0.47% |  2.627 ms | 0.47% | 25.149G |    312x |  2.630 ms | rel 3.55e-16 |               - |
|   log |   Wide |         uFP64_Fast | 66060288 |    386x |  2.465 ms | 1.02% |  2.442 ms | 1.03% | 27.056G |    386x |  2.446 ms | rel 2.13e-14 |               - |
|  log2 |   Wide |         uFP64_Fast | 66060288 |    370x |  2.468 ms | 0.99% |  2.445 ms | 1.00% | 27.023G |    370x |  2.442 ms | rel 2.36e-14 |               - |
| log10 |   Wide |         uFP64_Fast | 66060288 |    312x |  2.538 ms | 0.90% |  2.514 ms | 0.91% | 26.274G |    312x |  2.514 ms | rel 2.22e-14 |               - |
| log1p |   Wide |         uFP64_Fast | 66060288 |    118x |  4.171 ms | 0.38% |  4.147 ms | 0.38% | 15.928G |    126x |  4.150 ms | rel 4.58e-15 |               - |
|   exp |   Wide |         uFP64_Fast | 66060288 |    488x |  2.332 ms | 0.49% |  2.309 ms | 0.50% | 28.612G |    488x |  2.310 ms | rel 1.69e-13 |               - |
|  exp2 |   Wide |         uFP64_Fast | 66060288 |    300x |  2.333 ms | 0.23% |  2.310 ms | 0.23% | 28.602G |    300x |  2.317 ms | rel 1.16e-13 |               - |
| expm1 |   Wide |         uFP64_Fast | 66060288 |    380x |  3.974 ms | 0.50% |  3.950 ms | 0.50% | 16.724G |    380x |  3.943 ms | rel 1.69e-13 |               - |
|   sin |   Wide |         uFP64_Fast | 66060288 |    524x |  5.220 ms | 0.47% |  5.196 ms | 0.47% | 12.713G |    524x |  5.191 ms | rel 1.15e-08 |               - |
|   cos |   Wide |         uFP64_Fast | 66060288 |    474x |  5.138 ms | 0.58% |  5.114 ms | 0.58% | 12.916G |    474x |  5.111 ms | rel 2.22e-09 |               - |
|   tan |   Wide |         uFP64_Fast | 66060288 |    424x |  5.945 ms | 0.36% |  5.922 ms | 0.37% | 11.156G |    424x |  5.922 ms | rel 6.86e-07 |               - |
|  atan |   Wide |         uFP64_Fast | 66060288 |    498x |  4.503 ms | 0.41% |  4.479 ms | 0.42% | 14.749G |    498x |  4.483 ms | rel 1.08e-15 |               - |
| atan2 |   Wide |         uFP64_Fast | 66060288 |    630x |  5.160 ms | 0.79% |  5.137 ms | 0.79% | 12.861G |    630x |  5.144 ms | rel 1.44e-15 |               - |
|   pow |   Wide |         uFP64_Fast | 66060288 |    164x |  7.137 ms | 0.25% |  7.113 ms | 0.25% |  9.287G |    164x |  7.112 ms | rel 5.84e-16 |               - |
|  cbrt |   Wide |         uFP64_Fast | 66060288 |    374x |  1.711 ms | 0.43% |  1.688 ms | 0.44% | 39.147G |    374x |  1.690 ms | rel 2.90e-15 |               - |
| hypot |   Wide |         uFP64_Fast | 66060288 |    320x |  1.397 ms | 0.25% |  1.373 ms | 0.25% | 48.101G |    380x |  1.372 ms | rel 4.49e-16 |               - |
|  sinh |   Wide |         uFP64_Fast | 66060288 |    382x |  3.853 ms | 0.79% |  3.829 ms | 0.79% | 17.252G |    382x |  3.824 ms | rel 1.73e-12 |               - |
|  cosh |   Wide |         uFP64_Fast | 66060288 |    616x |  3.755 ms | 0.07% |  3.731 ms | 0.06% | 17.706G |    616x |  3.728 ms | rel 1.08e-13 |               - |
|  tanh |   Wide |         uFP64_Fast | 66060288 |    402x |  2.667 ms | 0.69% |  2.643 ms | 0.69% | 24.990G |    402x |  2.647 ms | rel 1.29e-15 |               - |
|  erfc |   Wide |         uFP64_Fast | 66060288 |    520x | 13.747 ms | 0.43% | 13.724 ms | 0.43% |  4.814G |    520x | 13.722 ms | rel 3.59e-16 |               - |
|   log | Narrow | uFP64_Exact_Native | 66060288 |    502x |  4.387 ms | 0.80% |  4.362 ms | 0.81% | 15.144G |    502x |  4.360 ms | rel 1.54e-16 |   0.0008% (528) |
|  log2 | Narrow | uFP64_Exact_Native | 66060288 |   1032x |  5.706 ms | 0.43% |  5.682 ms | 0.43% | 11.626G |   1032x |  5.683 ms | rel 4.11e-16 |   0.0008% (518) |
| log10 | Narrow | uFP64_Exact_Native | 66060288 |    350x |  5.832 ms | 0.13% |  5.808 ms | 0.13% | 11.374G |    350x |  5.814 ms | rel 3.50e-16 |   0.0007% (474) |
| log1p | Narrow | uFP64_Exact_Native | 66060288 |    558x |  6.820 ms | 0.80% |  6.795 ms | 0.80% |  9.722G |    558x |  6.801 ms | rel 2.87e-16 |  0.0121% (7978) |
|   exp | Narrow | uFP64_Exact_Native | 66060288 |    464x |  2.976 ms | 0.62% |  2.952 ms | 0.63% | 22.377G |    464x |  2.962 ms | rel 2.70e-16 |   0.0008% (531) |
|  exp2 | Narrow | uFP64_Exact_Native | 66060288 |    518x |  3.160 ms | 0.50% |  3.136 ms | 0.50% | 21.066G |    518x |  3.138 ms | rel 3.17e-16 |   0.0008% (531) |
| expm1 | Narrow | uFP64_Exact_Native | 66060288 |    580x |  5.752 ms | 0.71% |  5.728 ms | 0.72% | 11.533G |    580x |  5.734 ms | rel 3.48e-16 |  0.0120% (7929) |
|   sin | Narrow | uFP64_Exact_Native | 66060288 |    646x |  7.490 ms | 0.94% |  7.466 ms | 0.94% |  8.849G |    646x |  7.474 ms | rel 2.38e-16 | 0.0487% (32159) |
|   cos | Narrow | uFP64_Exact_Native | 66060288 |    550x |  6.491 ms | 0.74% |  6.467 ms | 0.74% | 10.215G |    550x |  6.470 ms | rel 2.58e-16 | 0.0492% (32524) |
|   tan | Narrow | uFP64_Exact_Native | 66060288 |    828x | 17.337 ms | 0.67% | 17.312 ms | 0.67% |  3.816G |    828x | 17.321 ms | rel 2.04e-16 | 0.0972% (64201) |
|  atan | Narrow | uFP64_Exact_Native | 66060288 |    744x | 11.977 ms | 0.59% | 11.953 ms | 0.59% |  5.527G |    744x | 11.958 ms | rel 2.47e-16 |  0.0121% (8016) |
| atan2 | Narrow | uFP64_Exact_Native | 66060288 |    788x | 14.902 ms | 0.57% | 14.877 ms | 0.57% |  4.440G |    788x | 14.893 ms | rel 3.14e-16 |  0.0121% (7991) |
|   pow | Narrow | uFP64_Exact_Native | 66060288 |    498x | 15.680 ms | 0.24% | 15.655 ms | 0.24% |  4.220G |    498x | 15.649 ms | rel 2.99e-16 |  0.0062% (4103) |
|  cbrt | Narrow | uFP64_Exact_Native | 66060288 |    404x |  4.948 ms | 0.51% |  4.923 ms | 0.52% | 13.418G |    404x |  4.928 ms |        0 ULP |   0.0008% (518) |
| hypot | Narrow | uFP64_Exact_Native | 66060288 |    324x |  5.519 ms | 0.33% |  5.495 ms | 0.33% | 12.023G |    324x |  5.496 ms | rel 2.59e-16 |   0.0008% (534) |
|  sinh | Narrow | uFP64_Exact_Native | 66060288 |    630x | 11.437 ms | 0.62% | 11.413 ms | 0.62% |  5.788G |    630x | 11.418 ms | rel 4.19e-16 | 0.0487% (32146) |
|  cosh | Narrow | uFP64_Exact_Native | 66060288 |    496x |  7.816 ms | 0.54% |  7.791 ms | 0.54% |  8.479G |    496x |  7.795 ms | rel 3.91e-16 |   0.0015% (986) |
|  tanh | Narrow | uFP64_Exact_Native | 66060288 |    634x | 11.098 ms | 0.53% | 11.073 ms | 0.53% |  5.966G |    634x | 11.080 ms | rel 2.49e-16 | 0.0245% (16152) |
|  erfc | Narrow | uFP64_Exact_Native | 66060288 |    746x | 12.040 ms | 0.62% | 12.016 ms | 0.62% |  5.498G |    746x | 12.022 ms | rel 2.34e-16 |  0.0029% (1935) |
|   log |   Wide | uFP64_Exact_Native | 66060288 |    370x |  6.987 ms | 0.35% |  6.963 ms | 0.35% |  9.487G |    370x |  6.953 ms |        0 ULP |   0.0008% (525) |
|  log2 |   Wide | uFP64_Exact_Native | 66060288 |    394x |  7.000 ms | 0.11% |  6.976 ms | 0.11% |  9.470G |    394x |  6.974 ms | rel 2.50e-14 |   0.0006% (422) |
| log10 |   Wide | uFP64_Exact_Native | 66060288 |    338x |  7.343 ms | 0.10% |  7.319 ms | 0.10% |  9.026G |    338x |  7.316 ms | rel 2.68e-14 |   0.0010% (669) |
| log1p |   Wide | uFP64_Exact_Native | 66060288 |    460x | 13.891 ms | 0.16% | 13.867 ms | 0.16% |  4.764G |    460x | 13.864 ms |        0 ULP |  0.0119% (7873) |
|   exp |   Wide | uFP64_Exact_Native | 66060288 |    740x |  3.007 ms | 0.91% |  2.983 ms | 0.91% | 22.143G |    740x |  2.986 ms | rel 1.98e-16 |   0.0007% (475) |
|  exp2 |   Wide | uFP64_Exact_Native | 66060288 |    382x |  3.258 ms | 0.38% |  3.233 ms | 0.38% | 20.430G |    382x |  3.235 ms | rel 2.03e-16 |   0.0007% (475) |
| expm1 |   Wide | uFP64_Exact_Native | 66060288 |    448x |  7.847 ms | 0.38% |  7.822 ms | 0.38% |  8.445G |    448x |  7.814 ms | rel 1.98e-16 |  0.0060% (3987) |
|   sin |   Wide | uFP64_Exact_Native | 66060288 |    600x | 11.893 ms | 0.50% | 11.869 ms | 0.51% |  5.566G |    600x | 11.880 ms | rel 1.32e-15 | 0.0483% (31924) |
|   cos |   Wide | uFP64_Exact_Native | 66060288 |    680x | 11.751 ms | 0.57% | 11.727 ms | 0.57% |  5.633G |    680x | 11.736 ms | rel 2.84e-16 | 0.0498% (32891) |
|   tan |   Wide | uFP64_Exact_Native | 66060288 |    564x | 26.588 ms | 0.49% | 26.564 ms | 0.49% |  2.487G |    564x | 26.566 ms | rel 2.93e-16 | 0.0985% (65080) |
|  atan |   Wide | uFP64_Exact_Native | 66060288 |    558x | 14.468 ms | 0.37% | 14.444 ms | 0.37% |  4.574G |    558x | 14.445 ms | rel 8.48e-16 |  0.0123% (8096) |
| atan2 |   Wide | uFP64_Exact_Native | 66060288 |    812x | 17.351 ms | 0.51% | 17.327 ms | 0.51% |  3.813G |    812x | 17.331 ms | rel 6.53e-16 |  0.0120% (7912) |
|   pow |   Wide | uFP64_Exact_Native | 66060288 |    476x | 17.880 ms | 0.26% | 17.855 ms | 0.26% |  3.700G |    476x | 17.846 ms | rel 3.90e-16 |  0.0063% (4161) |
|  cbrt |   Wide | uFP64_Exact_Native | 66060288 |    516x |  4.994 ms | 0.90% |  4.970 ms | 0.90% | 13.292G |    516x |  4.977 ms |        0 ULP |   0.0008% (524) |
| hypot |   Wide | uFP64_Exact_Native | 66060288 |    362x |  5.620 ms | 0.39% |  5.595 ms | 0.39% | 11.806G |    362x |  5.603 ms | rel 2.24e-16 |   0.0007% (480) |
|  sinh |   Wide | uFP64_Exact_Native | 66060288 |    464x | 16.968 ms | 0.22% | 16.944 ms | 0.22% |  3.899G |    464x | 16.938 ms | rel 4.23e-16 | 0.0244% (16101) |
|  cosh |   Wide | uFP64_Exact_Native | 66060288 |    520x | 10.034 ms | 0.17% | 10.010 ms | 0.17% |  6.599G |    520x | 10.008 ms | rel 2.10e-16 |   0.0012% (813) |
|  tanh |   Wide | uFP64_Exact_Native | 66060288 |    530x | 11.301 ms | 0.45% | 11.277 ms | 0.45% |  5.858G |    530x | 11.293 ms | rel 6.44e-16 | 0.0239% (15788) |
|  erfc |   Wide | uFP64_Exact_Native | 66060288 |    243x | 61.882 ms | 0.30% | 61.857 ms | 0.30% |  1.068G |    243x | 61.838 ms | rel 3.59e-16 |  0.0032% (2095) |
