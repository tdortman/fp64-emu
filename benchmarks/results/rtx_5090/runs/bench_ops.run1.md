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
Run:  [1/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.301850ms GPU, 1.315743ms CPU, 0.40s total GPU, 0.42s total wall, 308x 
Pass: Batch: 1.299154ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [2/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.413394ms GPU, 0.427356ms CPU, 0.18s total GPU, 0.22s total wall, 440x 
Pass: Batch: 0.427782ms GPU, 0.53s total GPU, 0.53s total wall, 1249x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.249949ms GPU, 0.264097ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.235975ms GPU, 1.47s total GPU, 1.47s total wall, 6243x
Run:  [4/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.954125ms GPU, 0.968146ms CPU, 0.52s total GPU, 0.56s total wall, 542x 
Pass: Batch: 0.960099ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [5/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.495616ms GPU, 0.511850ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.483924ms GPU, 0.51s total GPU, 0.51s total wall, 1049x
Run:  [6/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.377191ms GPU, 0.391374ms CPU, 0.11s total GPU, 0.14s total wall, 300x 
Pass: Batch: 0.382739ms GPU, 0.53s total GPU, 0.53s total wall, 1372x
Run:  [7/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.867334ms GPU, 0.881301ms CPU, 0.32s total GPU, 0.35s total wall, 374x 
Pass: Batch: 0.872518ms GPU, 0.52s total GPU, 0.52s total wall, 598x
Run:  [8/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.864570ms GPU, 0.878625ms CPU, 0.33s total GPU, 0.36s total wall, 382x 
Pass: Batch: 0.869871ms GPU, 0.52s total GPU, 0.52s total wall, 600x
Run:  [9/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.107409ms GPU, 2.121035ms CPU, 0.78s total GPU, 0.81s total wall, 370x 
Pass: Batch: 2.107464ms GPU, 0.78s total GPU, 0.78s total wall, 370x
Run:  [10/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.180229ms GPU, 2.193843ms CPU, 0.91s total GPU, 0.94s total wall, 416x 
Pass: Batch: 2.179618ms GPU, 0.91s total GPU, 0.91s total wall, 416x
Run:  [11/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.432496ms GPU, 0.446352ms CPU, 0.05s total GPU, 0.05s total wall, 106x 
Pass: Batch: 0.446047ms GPU, 0.54s total GPU, 0.54s total wall, 1203x
Run:  [12/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040960ms GPU, 0.054424ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.039298ms GPU, 1.46s total GPU, 1.46s total wall, 37266x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.120012ms GPU, 1.133560ms CPU, 0.49s total GPU, 0.52s total wall, 436x 
Pass: Batch: 1.122549ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.972591ms GPU, 1.986173ms CPU, 0.85s total GPU, 0.88s total wall, 430x 
Pass: Batch: 1.978299ms GPU, 0.85s total GPU, 0.85s total wall, 430x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.906699ms GPU, 0.920561ms CPU, 0.48s total GPU, 0.53s total wall, 534x 
Pass: Batch: 0.913542ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [16/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.283916ms GPU, 1.297554ms CPU, 0.44s total GPU, 0.47s total wall, 342x 
Pass: Batch: 1.286427ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [17/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.310718ms GPU, 1.324323ms CPU, 0.36s total GPU, 0.39s total wall, 278x 
Pass: Batch: 1.306016ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [18/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.157573ms GPU, 0.171109ms CPU, 0.08s total GPU, 0.12s total wall, 514x 
Pass: Batch: 0.158589ms GPU, 0.52s total GPU, 0.52s total wall, 3288x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.176965ms GPU, 0.190522ms CPU, 0.07s total GPU, 0.11s total wall, 416x 
Pass: Batch: 0.176619ms GPU, 0.51s total GPU, 0.51s total wall, 2912x
Run:  [20/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.088343ms GPU, 1.101778ms CPU, 0.47s total GPU, 0.51s total wall, 436x 
Pass: Batch: 1.093205ms GPU, 0.52s total GPU, 0.52s total wall, 479x
Run:  [21/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.525264ms GPU, 0.538846ms CPU, 0.27s total GPU, 0.31s total wall, 516x 
Pass: Batch: 0.535045ms GPU, 0.52s total GPU, 0.52s total wall, 981x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.278220ms GPU, 0.291716ms CPU, 0.14s total GPU, 0.17s total wall, 488x 
Pass: Batch: 0.282717ms GPU, 0.53s total GPU, 0.53s total wall, 1867x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.359681ms GPU, 0.373623ms CPU, 0.13s total GPU, 0.16s total wall, 358x 
Pass: Batch: 0.359394ms GPU, 0.52s total GPU, 0.52s total wall, 1448x
Run:  [24/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.350447ms GPU, 0.363690ms CPU, 0.03s total GPU, 0.04s total wall, 94x 
Pass: Batch: 0.346209ms GPU, 0.51s total GPU, 0.51s total wall, 1483x
Run:  [25/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.780117ms GPU, 0.793718ms CPU, 0.30s total GPU, 0.33s total wall, 382x 
Pass: Batch: 0.785582ms GPU, 0.52s total GPU, 0.52s total wall, 664x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.777866ms GPU, 0.791426ms CPU, 0.32s total GPU, 0.36s total wall, 416x 
Pass: Batch: 0.783485ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [27/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.922495ms GPU, 1.936335ms CPU, 0.60s total GPU, 0.62s total wall, 312x 
Pass: Batch: 1.928074ms GPU, 0.60s total GPU, 0.60s total wall, 312x
Run:  [28/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.004540ms GPU, 2.018131ms CPU, 0.68s total GPU, 0.71s total wall, 340x 
Pass: Batch: 2.004251ms GPU, 0.68s total GPU, 0.68s total wall, 340x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.390894ms GPU, 0.404557ms CPU, 0.19s total GPU, 0.23s total wall, 486x 
Pass: Batch: 0.396776ms GPU, 0.52s total GPU, 0.52s total wall, 1323x
Run:  [30/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.315642ms GPU, 0.328928ms CPU, 0.03s total GPU, 0.04s total wall, 106x 
Pass: Batch: 0.315990ms GPU, 0.52s total GPU, 0.52s total wall, 1640x
Run:  [31/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.383069ms GPU, 0.397683ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.375880ms GPU, 0.51s total GPU, 0.51s total wall, 1359x
Run:  [32/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.766141ms GPU, 0.779804ms CPU, 0.23s total GPU, 0.26s total wall, 304x 
Pass: Batch: 0.768550ms GPU, 0.51s total GPU, 0.51s total wall, 667x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.873845ms GPU, 1.887542ms CPU, 0.57s total GPU, 0.59s total wall, 304x 
Pass: Batch: 1.878693ms GPU, 0.57s total GPU, 0.57s total wall, 304x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.455081ms GPU, 0.468493ms CPU, 0.26s total GPU, 0.31s total wall, 578x 
Pass: Batch: 0.455087ms GPU, 0.52s total GPU, 0.52s total wall, 1142x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.881156ms GPU, 0.894768ms CPU, 0.29s total GPU, 0.32s total wall, 330x 
Pass: Batch: 0.884078ms GPU, 0.52s total GPU, 0.52s total wall, 588x
Run:  [36/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.310622ms GPU, 1.324202ms CPU, 0.39s total GPU, 0.42s total wall, 300x 
Pass: Batch: 1.306473ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [37/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.361049ms GPU, 0.374516ms CPU, 0.16s total GPU, 0.19s total wall, 444x 
Pass: Batch: 0.373856ms GPU, 0.53s total GPU, 0.53s total wall, 1428x
Run:  [38/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.344035ms GPU, 0.357633ms CPU, 0.16s total GPU, 0.19s total wall, 458x 
Pass: Batch: 0.347196ms GPU, 0.52s total GPU, 0.52s total wall, 1495x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.212871ms GPU, 0.226965ms CPU, 0.09s total GPU, 0.12s total wall, 420x 
Pass: Batch: 0.215706ms GPU, 0.53s total GPU, 0.53s total wall, 2446x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.325848ms GPU, 0.339502ms CPU, 0.14s total GPU, 0.18s total wall, 444x 
Pass: Batch: 0.327599ms GPU, 0.52s total GPU, 0.52s total wall, 1596x
Run:  [41/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.291088ms GPU, 0.304632ms CPU, 0.09s total GPU, 0.11s total wall, 298x 
Pass: Batch: 0.296068ms GPU, 0.53s total GPU, 0.53s total wall, 1787x
Run:  [42/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.594744ms GPU, 1.608611ms CPU, 0.59s total GPU, 0.62s total wall, 370x 
Pass: Batch: 1.612410ms GPU, 0.60s total GPU, 0.60s total wall, 370x
Run:  [43/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.845246ms GPU, 0.858808ms CPU, 0.46s total GPU, 0.51s total wall, 550x 
Pass: Batch: 0.860786ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.730377ms GPU, 0.743976ms CPU, 0.24s total GPU, 0.27s total wall, 334x 
Pass: Batch: 0.736725ms GPU, 0.52s total GPU, 0.52s total wall, 709x
Run:  [45/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.249918ms GPU, 1.263607ms CPU, 0.45s total GPU, 0.48s total wall, 360x 
Pass: Batch: 1.256544ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [46/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.259739ms GPU, 1.273568ms CPU, 0.40s total GPU, 0.42s total wall, 314x 
Pass: Batch: 1.265738ms GPU, 0.52s total GPU, 0.52s total wall, 413x
Run:  [47/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.478404ms GPU, 3.491924ms CPU, 1.21s total GPU, 1.24s total wall, 348x 
Pass: Batch: 3.480379ms GPU, 1.21s total GPU, 1.21s total wall, 348x
Run:  [48/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.724907ms GPU, 0.738560ms CPU, 0.35s total GPU, 0.39s total wall, 488x 
Pass: Batch: 0.732936ms GPU, 0.52s total GPU, 0.52s total wall, 713x
Run:  [49/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.241664ms GPU, 0.255399ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.236202ms GPU, 0.51s total GPU, 0.51s total wall, 2149x
Run:  [50/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.484587ms GPU, 0.498183ms CPU, 0.23s total GPU, 0.27s total wall, 480x 
Pass: Batch: 0.484240ms GPU, 0.52s total GPU, 0.52s total wall, 1075x
Run:  [51/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.143934ms GPU, 0.157343ms CPU, 0.06s total GPU, 0.10s total wall, 446x 
Pass: Batch: 0.139905ms GPU, 0.51s total GPU, 0.51s total wall, 3672x
Run:  [52/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.143360ms GPU, 0.157035ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.142301ms GPU, 1.47s total GPU, 1.47s total wall, 10356x
Run:  [53/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.075776ms GPU, 0.089098ms CPU, 0.01s total GPU, 0.03s total wall, 168x 
Pass: Batch: 0.072689ms GPU, 1.49s total GPU, 1.49s total wall, 20472x
Run:  [54/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.410812ms GPU, 0.424390ms CPU, 0.14s total GPU, 0.17s total wall, 350x 
Pass: Batch: 0.406823ms GPU, 0.51s total GPU, 0.51s total wall, 1260x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.398699ms GPU, 2.412489ms CPU, 0.94s total GPU, 0.97s total wall, 390x 
Pass: Batch: 2.418436ms GPU, 0.94s total GPU, 0.94s total wall, 390x
Run:  [56/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.205222ms GPU, 4.218943ms CPU, 1.32s total GPU, 1.34s total wall, 314x 
Pass: Batch: 4.211490ms GPU, 1.32s total GPU, 1.32s total wall, 314x
Run:  [57/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.338826ms GPU, 1.352351ms CPU, 0.58s total GPU, 0.61s total wall, 434x 
Pass: Batch: 1.344571ms GPU, 0.58s total GPU, 0.58s total wall, 434x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.171065ms GPU, 3.184793ms CPU, 1.00s total GPU, 1.03s total wall, 316x 
Pass: Batch: 3.177394ms GPU, 1.00s total GPU, 1.00s total wall, 316x
Run:  [59/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.169783ms GPU, 3.183218ms CPU, 1.02s total GPU, 1.05s total wall, 322x 
Pass: Batch: 3.175698ms GPU, 1.02s total GPU, 1.02s total wall, 322x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.446196ms GPU, 2.460206ms CPU, 0.52s total GPU, 0.53s total wall, 212x 
Pass: Batch: 2.440449ms GPU, 0.52s total GPU, 0.52s total wall, 215x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.452067ms GPU, 2.465812ms CPU, 0.74s total GPU, 0.76s total wall, 300x 
Pass: Batch: 2.449691ms GPU, 0.73s total GPU, 0.73s total wall, 300x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.582351ms GPU, 1.595792ms CPU, 0.54s total GPU, 0.56s total wall, 340x 
Pass: Batch: 1.580005ms GPU, 0.54s total GPU, 0.54s total wall, 340x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.090112ms GPU, 0.104030ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.094733ms GPU, 0.54s total GPU, 0.54s total wall, 5718x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098397ms GPU, 0.112051ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.096292ms GPU, 1.46s total GPU, 1.46s total wall, 15213x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.205763ms GPU, 0.219206ms CPU, 0.07s total GPU, 0.10s total wall, 352x 
Pass: Batch: 0.200128ms GPU, 0.51s total GPU, 0.51s total wall, 2567x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.196680ms GPU, 0.210017ms CPU, 0.01s total GPU, 0.02s total wall, 56x 
Pass: Batch: 0.197445ms GPU, 0.51s total GPU, 0.51s total wall, 2604x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.371522ms GPU, 0.385013ms CPU, 0.12s total GPU, 0.14s total wall, 318x 
Pass: Batch: 0.376855ms GPU, 0.52s total GPU, 0.52s total wall, 1385x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.272583ms GPU, 0.286533ms CPU, 0.02s total GPU, 0.03s total wall, 72x 
Pass: Batch: 0.275708ms GPU, 0.52s total GPU, 0.52s total wall, 1878x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.254554ms GPU, 0.268047ms CPU, 0.09s total GPU, 0.12s total wall, 352x 
Pass: Batch: 0.257797ms GPU, 0.52s total GPU, 0.52s total wall, 2028x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.195910ms GPU, 0.209355ms CPU, 0.13s total GPU, 0.19s total wall, 686x 
Pass: Batch: 0.201188ms GPU, 0.53s total GPU, 0.53s total wall, 2617x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.500387ms GPU, 0.514036ms CPU, 0.19s total GPU, 0.22s total wall, 384x 
Pass: Batch: 0.506170ms GPU, 0.52s total GPU, 0.52s total wall, 1025x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.366891ms GPU, 0.380356ms CPU, 0.12s total GPU, 0.14s total wall, 318x 
Pass: Batch: 0.372354ms GPU, 0.53s total GPU, 0.53s total wall, 1412x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.266500ms GPU, 0.280132ms CPU, 0.08s total GPU, 0.10s total wall, 292x 
Pass: Batch: 0.268385ms GPU, 0.52s total GPU, 0.52s total wall, 1946x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.498149ms GPU, 0.511871ms CPU, 0.15s total GPU, 0.17s total wall, 302x 
Pass: Batch: 0.503959ms GPU, 0.52s total GPU, 0.52s total wall, 1041x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.366955ms GPU, 0.380925ms CPU, 0.11s total GPU, 0.13s total wall, 300x 
Pass: Batch: 0.372246ms GPU, 0.53s total GPU, 0.53s total wall, 1412x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.266713ms GPU, 0.279824ms CPU, 0.03s total GPU, 0.04s total wall, 104x 
Pass: Batch: 0.268789ms GPU, 0.52s total GPU, 0.52s total wall, 1937x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.080609ms GPU, 1.094309ms CPU, 0.43s total GPU, 0.46s total wall, 396x 
Pass: Batch: 1.080163ms GPU, 0.52s total GPU, 0.52s total wall, 483x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.781863ms GPU, 0.795467ms CPU, 0.31s total GPU, 0.34s total wall, 394x 
Pass: Batch: 0.783706ms GPU, 0.52s total GPU, 0.52s total wall, 660x
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000974ms GPU, 0.013197ms CPU, 0.00s total GPU, 0.03s total wall, 372x 
Pass: Batch: 0.000033ms GPU, 0.50s total GPU, 0.50s total wall, 15296673x
Skip: N/A
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.414578ms GPU, 1.428042ms CPU, 0.63s total GPU, 0.66s total wall, 444x 
Pass: Batch: 1.430127ms GPU, 0.63s total GPU, 0.64s total wall, 444x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.274258ms GPU, 0.287803ms CPU, 0.10s total GPU, 0.13s total wall, 374x 
Pass: Batch: 0.279927ms GPU, 0.53s total GPU, 0.53s total wall, 1892x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.165867ms GPU, 1.179415ms CPU, 0.39s total GPU, 0.41s total wall, 332x 
Pass: Batch: 1.169783ms GPU, 0.52s total GPU, 0.52s total wall, 445x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.036357ms GPU, 1.049937ms CPU, 0.37s total GPU, 0.40s total wall, 358x 
Pass: Batch: 1.037441ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.180284ms GPU, 2.194450ms CPU, 0.70s total GPU, 0.73s total wall, 322x 
Pass: Batch: 2.186857ms GPU, 0.70s total GPU, 0.70s total wall, 322x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.031622ms GPU, 1.045214ms CPU, 0.33s total GPU, 0.35s total wall, 316x 
Pass: Batch: 1.033524ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.939792ms GPU, 0.953281ms CPU, 0.34s total GPU, 0.36s total wall, 358x 
Pass: Batch: 0.939348ms GPU, 0.52s total GPU, 0.52s total wall, 554x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.853119ms GPU, 1.866666ms CPU, 0.57s total GPU, 0.59s total wall, 306x 
Pass: Batch: 1.855254ms GPU, 0.57s total GPU, 0.57s total wall, 306x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.762307ms GPU, 4.775784ms CPU, 1.55s total GPU, 1.58s total wall, 326x 
Pass: Batch: 4.757809ms GPU, 1.55s total GPU, 1.55s total wall, 326x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.088811ms GPU, 5.102380ms CPU, 1.82s total GPU, 1.85s total wall, 358x 
Pass: Batch: 5.086591ms GPU, 1.82s total GPU, 1.82s total wall, 358x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.089295ms GPU, 5.103960ms CPU, 1.61s total GPU, 1.63s total wall, 316x 
Pass: Batch: 5.086331ms GPU, 1.61s total GPU, 1.61s total wall, 316x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.304450ms GPU, 8.319423ms CPU, 2.87s total GPU, 2.90s total wall, 346x 
Pass: Batch: 8.296638ms GPU, 2.87s total GPU, 2.87s total wall, 346x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.585101ms GPU, 2.599865ms CPU, 0.79s total GPU, 0.81s total wall, 304x 
Pass: Batch: 2.582383ms GPU, 0.79s total GPU, 0.79s total wall, 304x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.746938ms GPU, 2.761680ms CPU, 0.87s total GPU, 0.90s total wall, 318x 
Pass: Batch: 2.744104ms GPU, 0.87s total GPU, 0.87s total wall, 318x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.190979ms GPU, 3.205733ms CPU, 1.94s total GPU, 1.99s total wall, 608x 
Pass: Batch: 3.188404ms GPU, 1.94s total GPU, 1.94s total wall, 608x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.146226ms GPU, 3.160963ms CPU, 0.97s total GPU, 0.99s total wall, 308x 
Pass: Batch: 3.143697ms GPU, 0.97s total GPU, 0.97s total wall, 308x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.146436ms GPU, 3.161253ms CPU, 1.19s total GPU, 1.22s total wall, 378x 
Pass: Batch: 3.143588ms GPU, 1.19s total GPU, 1.19s total wall, 378x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.324904ms GPU, 4.339707ms CPU, 1.31s total GPU, 1.34s total wall, 304x 
Pass: Batch: 4.322240ms GPU, 1.31s total GPU, 1.31s total wall, 304x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.021300ms GPU, 4.036178ms CPU, 1.25s total GPU, 1.28s total wall, 312x 
Pass: Batch: 4.018649ms GPU, 1.25s total GPU, 1.25s total wall, 312x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.849525ms GPU, 5.864348ms CPU, 1.81s total GPU, 1.84s total wall, 310x 
Pass: Batch: 5.846848ms GPU, 1.81s total GPU, 1.81s total wall, 310x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.435760ms GPU, 13.450692ms CPU, 4.89s total GPU, 4.92s total wall, 364x 
Pass: Batch: 13.432494ms GPU, 4.89s total GPU, 4.89s total wall, 364x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.162906ms GPU, 2.177669ms CPU, 0.66s total GPU, 0.68s total wall, 304x 
Pass: Batch: 2.160051ms GPU, 0.66s total GPU, 0.66s total wall, 304x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.390357ms GPU, 2.405084ms CPU, 0.84s total GPU, 0.87s total wall, 352x 
Pass: Batch: 2.387538ms GPU, 0.84s total GPU, 0.84s total wall, 352x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.598132ms GPU, 1.612895ms CPU, 0.47s total GPU, 0.50s total wall, 296x 
Pass: Batch: 1.595457ms GPU, 0.52s total GPU, 0.52s total wall, 328x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.345807ms GPU, 3.360534ms CPU, 1.26s total GPU, 1.29s total wall, 376x 
Pass: Batch: 3.342962ms GPU, 1.26s total GPU, 1.26s total wall, 376x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.023653ms GPU, 6.038481ms CPU, 1.90s total GPU, 1.93s total wall, 316x 
Pass: Batch: 6.021081ms GPU, 1.90s total GPU, 1.90s total wall, 316x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.949099ms GPU, 9.963831ms CPU, 3.32s total GPU, 3.35s total wall, 334x 
Pass: Batch: 9.946186ms GPU, 3.32s total GPU, 3.32s total wall, 334x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 4.916766ms GPU, 4.931631ms CPU, 1.49s total GPU, 1.52s total wall, 304x 
Pass: Batch: 4.913816ms GPU, 1.49s total GPU, 1.49s total wall, 304x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236333ms GPU, 5.251113ms CPU, 1.81s total GPU, 1.84s total wall, 346x 
Pass: Batch: 5.233510ms GPU, 1.81s total GPU, 1.81s total wall, 346x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236378ms GPU, 5.251253ms CPU, 2.02s total GPU, 2.05s total wall, 386x 
Pass: Batch: 5.233908ms GPU, 2.02s total GPU, 2.02s total wall, 386x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 8.562816ms GPU, 8.577711ms CPU, 2.67s total GPU, 2.69s total wall, 312x 
Pass: Batch: 8.560453ms GPU, 2.67s total GPU, 2.67s total wall, 312x
Fail: Unexpected error: bench_math/log1p/Wide/Native_FP64 produced non-finite output at lane 0
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.753920ms GPU, 2.768825ms CPU, 0.89s total GPU, 0.91s total wall, 322x 
Pass: Batch: 2.751310ms GPU, 0.89s total GPU, 0.89s total wall, 322x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 2.915488ms GPU, 2.930196ms CPU, 1.05s total GPU, 1.07s total wall, 360x 
Pass: Batch: 2.912629ms GPU, 1.05s total GPU, 1.05s total wall, 360x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.688154ms GPU, 3.702911ms CPU, 2.11s total GPU, 2.15s total wall, 572x 
Pass: Batch: 3.685437ms GPU, 2.11s total GPU, 2.11s total wall, 572x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.352788ms GPU, 3.367481ms CPU, 1.13s total GPU, 1.16s total wall, 338x 
Pass: Batch: 3.349980ms GPU, 1.13s total GPU, 1.13s total wall, 338x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.351970ms GPU, 3.366915ms CPU, 1.49s total GPU, 1.52s total wall, 444x 
Pass: Batch: 3.349412ms GPU, 1.49s total GPU, 1.49s total wall, 444x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.627352ms GPU, 5.642220ms CPU, 1.82s total GPU, 1.85s total wall, 324x 
Pass: Batch: 5.624655ms GPU, 1.82s total GPU, 1.82s total wall, 324x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.793145ms GPU, 4.807911ms CPU, 2.26s total GPU, 2.30s total wall, 472x 
Pass: Batch: 4.790509ms GPU, 2.26s total GPU, 2.26s total wall, 472x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.026928ms GPU, 6.041684ms CPU, 3.33s total GPU, 3.37s total wall, 552x 
Pass: Batch: 6.024249ms GPU, 3.33s total GPU, 3.33s total wall, 552x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 13.608121ms GPU, 13.623050ms CPU, 4.82s total GPU, 4.84s total wall, 354x 
Pass: Batch: 13.606172ms GPU, 4.82s total GPU, 4.82s total wall, 354x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.338963ms GPU, 2.353668ms CPU, 0.83s total GPU, 0.86s total wall, 356x 
Pass: Batch: 2.336207ms GPU, 0.83s total GPU, 0.83s total wall, 356x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.562191ms GPU, 2.577089ms CPU, 0.89s total GPU, 0.92s total wall, 348x 
Pass: Batch: 2.559370ms GPU, 0.89s total GPU, 0.89s total wall, 348x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.458802ms GPU, 6.473709ms CPU, 3.13s total GPU, 3.16s total wall, 484x 
Pass: Batch: 6.455342ms GPU, 3.12s total GPU, 3.12s total wall, 484x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.516944ms GPU, 3.531779ms CPU, 1.13s total GPU, 1.15s total wall, 322x 
Pass: Batch: 3.514374ms GPU, 1.13s total GPU, 1.13s total wall, 322x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.207389ms GPU, 6.222220ms CPU, 1.94s total GPU, 1.96s total wall, 312x 
Pass: Batch: 6.204610ms GPU, 1.94s total GPU, 1.94s total wall, 312x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.123216ms GPU, 10.138119ms CPU, 3.48s total GPU, 3.51s total wall, 344x 
Pass: Batch: 10.120070ms GPU, 3.48s total GPU, 3.48s total wall, 344x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.466885ms GPU, 3.481699ms CPU, 1.36s total GPU, 1.40s total wall, 392x 
Pass: Batch: 3.473795ms GPU, 1.36s total GPU, 1.36s total wall, 392x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.555609ms GPU, 3.570707ms CPU, 1.46s total GPU, 1.50s total wall, 412x 
Pass: Batch: 3.556295ms GPU, 1.47s total GPU, 1.47s total wall, 412x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.766352ms GPU, 3.781330ms CPU, 1.43s total GPU, 1.47s total wall, 380x 
Pass: Batch: 3.765749ms GPU, 1.43s total GPU, 1.43s total wall, 380x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.754954ms GPU, 5.770072ms CPU, 2.22s total GPU, 2.26s total wall, 386x 
Pass: Batch: 5.749455ms GPU, 2.22s total GPU, 2.22s total wall, 386x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.665420ms GPU, 1.680250ms CPU, 0.79s total GPU, 0.84s total wall, 474x 
Pass: Batch: 1.677491ms GPU, 0.80s total GPU, 0.80s total wall, 474x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.835039ms GPU, 1.850066ms CPU, 0.61s total GPU, 0.64s total wall, 330x 
Pass: Batch: 1.839064ms GPU, 0.61s total GPU, 0.61s total wall, 330x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.414628ms GPU, 3.429551ms CPU, 1.47s total GPU, 1.51s total wall, 430x 
Pass: Batch: 3.411604ms GPU, 1.47s total GPU, 1.47s total wall, 430x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.433837ms GPU, 4.448925ms CPU, 2.62s total GPU, 2.68s total wall, 592x 
Pass: Batch: 4.428830ms GPU, 2.62s total GPU, 2.62s total wall, 592x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.027476ms GPU, 4.042451ms CPU, 2.61s total GPU, 2.67s total wall, 648x 
Pass: Batch: 4.004460ms GPU, 2.59s total GPU, 2.59s total wall, 648x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.875423ms GPU, 9.890598ms CPU, 5.47s total GPU, 5.52s total wall, 554x 
Pass: Batch: 9.894280ms GPU, 5.48s total GPU, 5.48s total wall, 554x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.978525ms GPU, 6.993559ms CPU, 3.70s total GPU, 3.74s total wall, 530x 
Pass: Batch: 6.974456ms GPU, 3.70s total GPU, 3.70s total wall, 530x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.471743ms GPU, 8.486802ms CPU, 4.22s total GPU, 4.26s total wall, 498x 
Pass: Batch: 8.474717ms GPU, 4.22s total GPU, 4.22s total wall, 498x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.954100ms GPU, 9.969081ms CPU, 4.02s total GPU, 4.06s total wall, 404x 
Pass: Batch: 9.945945ms GPU, 4.02s total GPU, 4.02s total wall, 404x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.690867ms GPU, 2.705782ms CPU, 1.16s total GPU, 1.20s total wall, 430x 
Pass: Batch: 2.707175ms GPU, 1.16s total GPU, 1.16s total wall, 430x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.141677ms GPU, 3.156566ms CPU, 1.20s total GPU, 1.24s total wall, 382x 
Pass: Batch: 3.146036ms GPU, 1.20s total GPU, 1.20s total wall, 382x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.315644ms GPU, 10.330692ms CPU, 3.61s total GPU, 3.64s total wall, 350x 
Pass: Batch: 10.303230ms GPU, 3.61s total GPU, 3.61s total wall, 350x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.395723ms GPU, 4.410585ms CPU, 1.65s total GPU, 1.69s total wall, 376x 
Pass: Batch: 4.412223ms GPU, 1.66s total GPU, 1.66s total wall, 376x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.408349ms GPU, 6.423403ms CPU, 2.81s total GPU, 2.84s total wall, 438x 
Pass: Batch: 6.414048ms GPU, 2.81s total GPU, 2.81s total wall, 438x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.117979ms GPU, 10.133012ms CPU, 3.64s total GPU, 3.67s total wall, 360x 
Pass: Batch: 10.062407ms GPU, 3.62s total GPU, 3.62s total wall, 360x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.292773ms GPU, 4.309483ms CPU, 1.38s total GPU, 1.42s total wall, 322x 
Pass: Batch: 4.292595ms GPU, 1.38s total GPU, 1.38s total wall, 322x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.451084ms GPU, 4.465994ms CPU, 2.09s total GPU, 2.14s total wall, 470x 
Pass: Batch: 4.448807ms GPU, 2.09s total GPU, 2.09s total wall, 470x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.720086ms GPU, 4.735148ms CPU, 1.73s total GPU, 1.76s total wall, 366x 
Pass: Batch: 4.716491ms GPU, 1.73s total GPU, 1.73s total wall, 366x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.311268ms GPU, 9.326645ms CPU, 3.69s total GPU, 3.72s total wall, 396x 
Pass: Batch: 9.304258ms GPU, 3.68s total GPU, 3.68s total wall, 396x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Exact produced non-finite output at lane 0
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.738621ms GPU, 1.753929ms CPU, 0.76s total GPU, 0.81s total wall, 438x 
Pass: Batch: 1.750787ms GPU, 0.77s total GPU, 0.77s total wall, 438x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.728074ms GPU, 2.743081ms CPU, 0.96s total GPU, 0.99s total wall, 352x 
Pass: Batch: 2.722956ms GPU, 0.96s total GPU, 0.96s total wall, 352x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.288021ms GPU, 7.303243ms CPU, 2.45s total GPU, 2.48s total wall, 336x 
Pass: Batch: 7.276580ms GPU, 2.44s total GPU, 2.44s total wall, 336x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.131000ms GPU, 7.144849ms CPU, 3.11s total GPU, 3.15s total wall, 436x 
Pass: Batch: 7.133306ms GPU, 3.11s total GPU, 3.11s total wall, 436x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.078019ms GPU, 7.091834ms CPU, 4.01s total GPU, 4.06s total wall, 566x 
Pass: Batch: 7.076294ms GPU, 4.01s total GPU, 4.01s total wall, 566x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.028424ms GPU, 14.043676ms CPU, 8.64s total GPU, 8.70s total wall, 616x 
Pass: Batch: 14.040130ms GPU, 8.65s total GPU, 8.65s total wall, 616x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.256919ms GPU, 8.272042ms CPU, 4.44s total GPU, 4.49s total wall, 538x 
Pass: Batch: 8.258667ms GPU, 4.44s total GPU, 4.44s total wall, 538x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.085960ms GPU, 15.101246ms CPU, 6.76s total GPU, 6.80s total wall, 448x 
Pass: Batch: 15.059957ms GPU, 6.75s total GPU, 6.75s total wall, 448x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.001445ms GPU, 12.016619ms CPU, 4.46s total GPU, 4.50s total wall, 372x 
Pass: Batch: 11.994327ms GPU, 4.46s total GPU, 4.46s total wall, 372x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.761425ms GPU, 2.776405ms CPU, 1.08s total GPU, 1.12s total wall, 392x 
Pass: Batch: 2.777945ms GPU, 1.09s total GPU, 1.09s total wall, 392x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.102068ms GPU, 3.117094ms CPU, 1.07s total GPU, 1.10s total wall, 344x 
Pass: Batch: 3.105682ms GPU, 1.07s total GPU, 1.07s total wall, 344x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.642230ms GPU, 10.657431ms CPU, 4.85s total GPU, 4.90s total wall, 456x 
Pass: Batch: 10.631666ms GPU, 4.85s total GPU, 4.85s total wall, 456x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.459665ms GPU, 8.474934ms CPU, 2.76s total GPU, 2.79s total wall, 326x 
Pass: Batch: 8.452910ms GPU, 2.76s total GPU, 2.76s total wall, 326x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.905634ms GPU, 9.920935ms CPU, 4.30s total GPU, 4.34s total wall, 434x 
Pass: Batch: 9.898765ms GPU, 4.30s total GPU, 4.30s total wall, 434x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 37.435076ms GPU, 37.450489ms CPU, 14.97s total GPU, 15.01s total wall, 400x 
Pass: Batch: 37.409677ms GPU, 14.96s total GPU, 14.96s total wall, 400x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.450093ms GPU, 3.465181ms CPU, 1.15s total GPU, 1.18s total wall, 334x 
Pass: Batch: 3.451340ms GPU, 1.15s total GPU, 1.15s total wall, 334x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.526594ms GPU, 3.541682ms CPU, 1.40s total GPU, 1.43s total wall, 396x 
Pass: Batch: 3.524662ms GPU, 1.40s total GPU, 1.40s total wall, 396x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.767380ms GPU, 3.782463ms CPU, 1.60s total GPU, 1.65s total wall, 426x 
Pass: Batch: 3.767015ms GPU, 1.60s total GPU, 1.60s total wall, 426x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.789266ms GPU, 5.804372ms CPU, 2.32s total GPU, 2.35s total wall, 400x 
Pass: Batch: 5.777595ms GPU, 2.31s total GPU, 2.31s total wall, 400x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.675537ms GPU, 1.690663ms CPU, 0.73s total GPU, 0.77s total wall, 434x 
Pass: Batch: 1.688406ms GPU, 0.73s total GPU, 0.73s total wall, 434x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.842138ms GPU, 1.857044ms CPU, 0.80s total GPU, 0.84s total wall, 432x 
Pass: Batch: 1.846978ms GPU, 0.80s total GPU, 0.80s total wall, 432x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.408989ms GPU, 3.424112ms CPU, 1.87s total GPU, 1.92s total wall, 550x 
Pass: Batch: 3.405005ms GPU, 1.87s total GPU, 1.87s total wall, 550x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.443316ms GPU, 4.458398ms CPU, 2.05s total GPU, 2.10s total wall, 462x 
Pass: Batch: 4.437511ms GPU, 2.05s total GPU, 2.05s total wall, 462x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.054034ms GPU, 4.069133ms CPU, 1.81s total GPU, 1.85s total wall, 446x 
Pass: Batch: 4.046634ms GPU, 1.80s total GPU, 1.80s total wall, 446x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.799528ms GPU, 9.814894ms CPU, 4.84s total GPU, 4.89s total wall, 494x 
Pass: Batch: 9.808413ms GPU, 4.85s total GPU, 4.85s total wall, 494x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.962494ms GPU, 6.977678ms CPU, 3.50s total GPU, 3.54s total wall, 502x 
Pass: Batch: 6.961083ms GPU, 3.49s total GPU, 3.49s total wall, 502x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.485508ms GPU, 8.500784ms CPU, 4.12s total GPU, 4.17s total wall, 486x 
Pass: Batch: 8.484527ms GPU, 4.12s total GPU, 4.12s total wall, 486x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.035827ms GPU, 10.051129ms CPU, 3.91s total GPU, 3.95s total wall, 390x 
Pass: Batch: 10.025661ms GPU, 3.91s total GPU, 3.91s total wall, 390x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.702711ms GPU, 2.717868ms CPU, 1.15s total GPU, 1.19s total wall, 426x 
Pass: Batch: 2.718742ms GPU, 1.16s total GPU, 1.16s total wall, 426x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.145506ms GPU, 3.160742ms CPU, 1.06s total GPU, 1.10s total wall, 338x 
Pass: Batch: 3.149361ms GPU, 1.06s total GPU, 1.06s total wall, 338x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.348419ms GPU, 10.363661ms CPU, 5.34s total GPU, 5.39s total wall, 516x 
Pass: Batch: 10.339780ms GPU, 5.34s total GPU, 5.34s total wall, 516x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.402339ms GPU, 4.417525ms CPU, 1.86s total GPU, 1.90s total wall, 422x 
Pass: Batch: 4.416878ms GPU, 1.86s total GPU, 1.86s total wall, 422x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.448226ms GPU, 6.463306ms CPU, 2.99s total GPU, 3.03s total wall, 464x 
Pass: Batch: 6.452253ms GPU, 2.99s total GPU, 2.99s total wall, 464x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.133685ms GPU, 10.149052ms CPU, 3.85s total GPU, 3.88s total wall, 380x 
Pass: Batch: 10.123876ms GPU, 3.85s total GPU, 3.85s total wall, 380x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.277325ms GPU, 4.291114ms CPU, 1.88s total GPU, 1.92s total wall, 440x 
Pass: Batch: 4.280739ms GPU, 1.88s total GPU, 1.88s total wall, 440x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.440165ms GPU, 4.453936ms CPU, 1.71s total GPU, 1.75s total wall, 386x 
Pass: Batch: 4.437851ms GPU, 1.71s total GPU, 1.71s total wall, 386x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.711423ms GPU, 4.725248ms CPU, 1.86s total GPU, 1.89s total wall, 394x 
Pass: Batch: 4.708014ms GPU, 1.85s total GPU, 1.85s total wall, 394x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.799525ms GPU, 8.814602ms CPU, 3.99s total GPU, 4.04s total wall, 454x 
Pass: Batch: 8.792420ms GPU, 3.99s total GPU, 3.99s total wall, 454x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Exact_Native produced non-finite output at lane 0
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.737455ms GPU, 1.752397ms CPU, 0.68s total GPU, 0.72s total wall, 392x 
Pass: Batch: 1.751382ms GPU, 0.69s total GPU, 0.69s total wall, 392x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.698974ms GPU, 2.713726ms CPU, 1.73s total GPU, 1.79s total wall, 640x 
Pass: Batch: 2.681094ms GPU, 1.72s total GPU, 1.72s total wall, 640x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.271938ms GPU, 7.286770ms CPU, 2.92s total GPU, 2.96s total wall, 402x 
Pass: Batch: 7.260229ms GPU, 2.92s total GPU, 2.92s total wall, 402x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.060348ms GPU, 7.075525ms CPU, 3.19s total GPU, 3.24s total wall, 452x 
Pass: Batch: 7.057739ms GPU, 3.19s total GPU, 3.19s total wall, 452x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.007449ms GPU, 7.022402ms CPU, 4.01s total GPU, 4.06s total wall, 572x 
Pass: Batch: 7.001235ms GPU, 4.00s total GPU, 4.00s total wall, 572x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.037516ms GPU, 14.052713ms CPU, 9.24s total GPU, 9.30s total wall, 658x 
Pass: Batch: 14.047950ms GPU, 9.24s total GPU, 9.24s total wall, 658x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.253929ms GPU, 8.269162ms CPU, 4.44s total GPU, 4.49s total wall, 538x 
Pass: Batch: 8.251835ms GPU, 4.44s total GPU, 4.44s total wall, 538x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.053459ms GPU, 15.068690ms CPU, 8.61s total GPU, 8.67s total wall, 572x 
Pass: Batch: 15.026272ms GPU, 8.60s total GPU, 8.60s total wall, 572x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.051071ms GPU, 12.066196ms CPU, 5.04s total GPU, 5.07s total wall, 418x 
Pass: Batch: 12.045092ms GPU, 5.03s total GPU, 5.03s total wall, 418x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.755166ms GPU, 2.770085ms CPU, 1.26s total GPU, 1.31s total wall, 458x 
Pass: Batch: 2.770696ms GPU, 1.27s total GPU, 1.27s total wall, 458x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.097940ms GPU, 3.112902ms CPU, 1.03s total GPU, 1.07s total wall, 334x 
Pass: Batch: 3.102272ms GPU, 1.04s total GPU, 1.04s total wall, 334x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.633871ms GPU, 10.649245ms CPU, 3.96s total GPU, 3.99s total wall, 372x 
Pass: Batch: 10.623863ms GPU, 3.95s total GPU, 3.95s total wall, 372x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.460404ms GPU, 8.475373ms CPU, 3.71s total GPU, 3.75s total wall, 438x 
Pass: Batch: 8.454733ms GPU, 3.70s total GPU, 3.70s total wall, 438x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.918951ms GPU, 9.933969ms CPU, 5.28s total GPU, 5.33s total wall, 532x 
Pass: Batch: 9.909741ms GPU, 5.27s total GPU, 5.27s total wall, 532x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 37.739141ms GPU, 37.754363ms CPU, 14.98s total GPU, 15.02s total wall, 397x 
Pass: Batch: 37.702898ms GPU, 14.97s total GPU, 14.97s total wall, 397x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.238904ms GPU, 1.253777ms CPU, 0.61s total GPU, 0.65s total wall, 496x 
Pass: Batch: 1.264087ms GPU, 0.63s total GPU, 0.63s total wall, 496x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.244177ms GPU, 1.259141ms CPU, 0.46s total GPU, 0.49s total wall, 370x 
Pass: Batch: 1.248600ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.288350ms GPU, 1.303091ms CPU, 0.48s total GPU, 0.51s total wall, 376x 
Pass: Batch: 1.293142ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.319533ms GPU, 1.334751ms CPU, 0.47s total GPU, 0.50s total wall, 356x 
Pass: Batch: 1.323662ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.239620ms GPU, 1.254412ms CPU, 0.39s total GPU, 0.42s total wall, 318x 
Pass: Batch: 1.242673ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.240442ms GPU, 1.255452ms CPU, 0.41s total GPU, 0.44s total wall, 330x 
Pass: Batch: 1.242026ms GPU, 0.52s total GPU, 0.52s total wall, 419x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.261775ms GPU, 1.276562ms CPU, 0.44s total GPU, 0.47s total wall, 348x 
Pass: Batch: 1.266623ms GPU, 0.52s total GPU, 0.52s total wall, 411x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.968615ms GPU, 0.982189ms CPU, 0.36s total GPU, 0.38s total wall, 368x 
Pass: Batch: 0.973974ms GPU, 0.52s total GPU, 0.52s total wall, 532x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.963494ms GPU, 0.977086ms CPU, 0.37s total GPU, 0.40s total wall, 388x 
Pass: Batch: 0.968563ms GPU, 0.52s total GPU, 0.52s total wall, 537x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.591514ms GPU, 1.605121ms CPU, 0.55s total GPU, 0.58s total wall, 348x 
Pass: Batch: 1.596946ms GPU, 0.56s total GPU, 0.56s total wall, 348x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.486035ms GPU, 2.499463ms CPU, 0.79s total GPU, 0.81s total wall, 318x 
Pass: Batch: 2.487154ms GPU, 0.79s total GPU, 0.79s total wall, 318x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.982294ms GPU, 1.995887ms CPU, 0.60s total GPU, 0.62s total wall, 302x 
Pass: Batch: 1.988286ms GPU, 0.60s total GPU, 0.60s total wall, 302x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.762086ms GPU, 3.775646ms CPU, 1.17s total GPU, 1.20s total wall, 312x 
Pass: Batch: 3.769475ms GPU, 1.18s total GPU, 1.18s total wall, 312x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.819467ms GPU, 0.832898ms CPU, 0.34s total GPU, 0.37s total wall, 414x 
Pass: Batch: 0.824937ms GPU, 0.52s total GPU, 0.52s total wall, 631x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.805778ms GPU, 0.819288ms CPU, 0.30s total GPU, 0.33s total wall, 376x 
Pass: Batch: 0.807488ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.735093ms GPU, 0.748862ms CPU, 0.29s total GPU, 0.32s total wall, 396x 
Pass: Batch: 0.739929ms GPU, 0.51s total GPU, 0.51s total wall, 692x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.745037ms GPU, 0.758534ms CPU, 0.28s total GPU, 0.31s total wall, 372x 
Pass: Batch: 0.750827ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.306434ms GPU, 1.319995ms CPU, 0.42s total GPU, 0.45s total wall, 324x 
Pass: Batch: 1.310898ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.495993ms GPU, 1.509446ms CPU, 0.48s total GPU, 0.50s total wall, 318x 
Pass: Batch: 1.501966ms GPU, 0.52s total GPU, 0.52s total wall, 347x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.374141ms GPU, 1.387695ms CPU, 0.47s total GPU, 0.49s total wall, 340x 
Pass: Batch: 1.373069ms GPU, 0.52s total GPU, 0.52s total wall, 381x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.363142ms GPU, 1.376585ms CPU, 0.47s total GPU, 0.49s total wall, 342x 
Pass: Batch: 1.363213ms GPU, 0.51s total GPU, 0.51s total wall, 377x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.409467ms GPU, 1.423072ms CPU, 0.48s total GPU, 0.50s total wall, 338x 
Pass: Batch: 1.410553ms GPU, 0.52s total GPU, 0.52s total wall, 369x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.234533ms GPU, 2.247952ms CPU, 0.68s total GPU, 0.70s total wall, 304x 
Pass: Batch: 2.234735ms GPU, 0.68s total GPU, 0.68s total wall, 304x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Fast produced non-finite output at lane 0
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.327299ms GPU, 1.340815ms CPU, 0.41s total GPU, 0.43s total wall, 308x 
Pass: Batch: 1.329414ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.331440ms GPU, 1.345071ms CPU, 0.43s total GPU, 0.45s total wall, 324x 
Pass: Batch: 1.332185ms GPU, 0.52s total GPU, 0.52s total wall, 390x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.206886ms GPU, 2.220443ms CPU, 0.84s total GPU, 0.87s total wall, 382x 
Pass: Batch: 2.203884ms GPU, 0.84s total GPU, 0.84s total wall, 382x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.855669ms GPU, 2.869169ms CPU, 0.91s total GPU, 0.93s total wall, 318x 
Pass: Batch: 2.858164ms GPU, 0.91s total GPU, 0.91s total wall, 318x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.816705ms GPU, 2.830277ms CPU, 0.87s total GPU, 0.89s total wall, 308x 
Pass: Batch: 2.815937ms GPU, 0.87s total GPU, 0.87s total wall, 308x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.277681ms GPU, 3.291195ms CPU, 1.51s total GPU, 1.54s total wall, 460x 
Pass: Batch: 3.278129ms GPU, 1.51s total GPU, 1.51s total wall, 460x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.324201ms GPU, 2.337805ms CPU, 0.73s total GPU, 0.75s total wall, 312x 
Pass: Batch: 2.322701ms GPU, 0.72s total GPU, 0.72s total wall, 312x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.867151ms GPU, 2.880926ms CPU, 1.02s total GPU, 1.05s total wall, 356x 
Pass: Batch: 2.868854ms GPU, 1.02s total GPU, 1.02s total wall, 356x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.063545ms GPU, 4.077071ms CPU, 1.28s total GPU, 1.30s total wall, 314x 
Pass: Batch: 4.067403ms GPU, 1.28s total GPU, 1.28s total wall, 314x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.861020ms GPU, 0.874520ms CPU, 0.37s total GPU, 0.40s total wall, 426x 
Pass: Batch: 0.868199ms GPU, 0.52s total GPU, 0.52s total wall, 596x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.798912ms GPU, 0.812490ms CPU, 0.26s total GPU, 0.29s total wall, 330x 
Pass: Batch: 0.800403ms GPU, 0.51s total GPU, 0.51s total wall, 643x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.052649ms GPU, 2.066284ms CPU, 0.71s total GPU, 0.73s total wall, 346x 
Pass: Batch: 2.046520ms GPU, 0.71s total GPU, 0.71s total wall, 346x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.978626ms GPU, 1.992210ms CPU, 0.89s total GPU, 0.92s total wall, 450x 
Pass: Batch: 1.984228ms GPU, 0.89s total GPU, 0.89s total wall, 450x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.411676ms GPU, 1.425129ms CPU, 0.58s total GPU, 0.61s total wall, 410x 
Pass: Batch: 1.420798ms GPU, 0.58s total GPU, 0.58s total wall, 410x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.221173ms GPU, 7.234823ms CPU, 2.70s total GPU, 2.73s total wall, 374x 
Pass: Batch: 7.223274ms GPU, 2.70s total GPU, 2.70s total wall, 374x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 1069547520 |    308x |   1.316 ms | 0.11% |   1.302 ms | 0.08% | 821.560G |    403x |   1.299 ms |        0 ULP |
|              DF64_48b | 1069547520 |    440x | 427.356 us | 0.68% | 413.394 us | 0.62% |   2.587T |   1249x | 427.782 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 1069547520 |     22x | 264.097 us | 0.52% | 249.949 us | 0.17% |   4.279T |   6243x | 235.975 us | rel 8.22e-15 |
|              TF72_72b | 1069547520 |    542x | 968.146 us | 0.76% | 954.125 us | 0.68% |   1.121T |    545x | 960.099 us | rel 4.54e-15 |
|             uFP64_61b | 1069547520 |     10x | 511.850 us | 0.14% | 495.616 us | 0.00% |   2.158T |   1049x | 483.924 us | rel 4.54e-15 |
|        uFP64_DualPipe | 1069547520 |    300x | 391.374 us | 0.41% | 377.191 us | 0.21% |   2.836T |   1372x | 382.739 us |       finite |
|           uFP64_Exact | 1069547520 |    374x | 881.301 us | 0.21% | 867.334 us | 0.16% |   1.233T |    598x | 872.518 us |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    382x | 878.625 us | 0.31% | 864.570 us | 0.19% |   1.237T |    600x | 869.871 us |        0 ULP |
|             SoftFloat | 1069547520 |    370x |   2.121 ms | 0.23% |   2.107 ms | 0.22% | 507.518G |    370x |   2.107 ms |        0 ULP |
|          Mesa_float64 | 1069547520 |    416x |   2.194 ms | 0.26% |   2.180 ms | 0.26% | 490.567G |    416x |   2.180 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  802160640 |    106x | 446.352 us | 0.35% | 432.496 us | 0.18% |   1.855T |   1203x | 446.047 us |       finite |
|             BFP64_58b | 1069547520 |     10x |  54.424 us | 1.80% |  40.960 us | 0.00% |  26.112T |  37266x |  39.298 us |       finite |
|      CCCL_fp64emu_mid | 1069547520 |    436x |   1.134 ms | 0.15% |   1.120 ms | 0.11% | 954.943G |    463x |   1.123 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 1069547520 |    430x |   1.986 ms | 0.10% |   1.973 ms | 0.08% | 542.204G |    430x |   1.978 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 1069547520 |    534x | 920.561 us | 0.28% | 906.699 us | 0.23% |   1.180T |    567x | 913.542 us | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 1069547520 |    342x |   1.298 ms | 0.13% |   1.284 ms | 0.09% | 833.035G |    405x |   1.286 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 1069547520 |    278x |   1.324 ms | 0.46% |   1.311 ms | 0.45% | 816.001G |    401x |   1.306 ms |        0 ULP |
|              DF64_48b | 1069547520 |    514x | 171.109 us | 0.82% | 157.573 us | 0.55% |   6.788T |   3288x | 158.589 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid | 1069547520 |    416x | 190.522 us | 0.70% | 176.965 us | 0.57% |   6.044T |   2912x | 176.619 us | rel 1.18e-13 |
|              TF72_72b | 1069547520 |    436x |   1.102 ms | 0.40% |   1.088 ms | 0.39% | 982.730G |    479x |   1.093 ms | rel 1.33e-15 |
|         TF64_Anchored | 1069547520 |    516x | 538.846 us | 1.08% | 525.264 us | 1.06% |   2.036T |    981x | 535.045 us | rel 1.33e-15 |
|         TF64_DualPipe |  701890560 |    488x | 291.716 us | 1.95% | 278.220 us | 1.91% |   2.523T |   1867x | 282.717 us |       finite |
|             uFP64_61b | 1069547520 |    358x | 373.623 us | 1.56% | 359.681 us | 1.45% |   2.974T |   1448x | 359.394 us | rel 2.22e-15 |
|        uFP64_DualPipe | 1069547520 |     94x | 363.690 us | 0.31% | 350.447 us | 0.21% |   3.052T |   1483x | 346.209 us |       finite |
|           uFP64_Exact | 1069547520 |    382x | 793.718 us | 0.24% | 780.117 us | 0.18% |   1.371T |    664x | 785.582 us |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    416x | 791.426 us | 0.24% | 777.866 us | 0.20% |   1.375T |    661x | 783.485 us |        0 ULP |
|             SoftFloat | 1069547520 |    312x |   1.936 ms | 0.18% |   1.922 ms | 0.17% | 556.333G |    312x |   1.928 ms |        0 ULP |
|          Mesa_float64 | 1069547520 |    340x |   2.018 ms | 0.25% |   2.005 ms | 0.25% | 533.562G |    340x |   2.004 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  802160640 |    486x | 404.557 us | 0.32% | 390.894 us | 0.18% |   2.052T |   1323x | 396.776 us |       finite |
|             BFP64_58b | 1069547520 |    106x | 328.928 us | 0.36% | 315.642 us | 0.23% |   3.388T |   1640x | 315.990 us |       finite |
|        BFP64_DualPipe | 1604321280 |     22x | 397.683 us | 0.51% | 383.069 us | 0.11% |   4.188T |   1359x | 375.880 us |       finite |
|      CCCL_fp64emu_mid | 1069547520 |    304x | 779.804 us | 0.19% | 766.141 us | 0.10% |   1.396T |    667x | 768.550 us | rel 3.09e-14 |
|     CCCL_fp64emu_high | 1069547520 |    304x |   1.888 ms | 0.14% |   1.874 ms | 0.12% | 570.777G |    304x |   1.879 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 1069547520 |    578x | 468.493 us | 0.36% | 455.081 us | 0.30% |   2.350T |   1142x | 455.087 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high | 1069547520 |    330x | 894.768 us | 0.19% | 881.156 us | 0.13% |   1.214T |    588x | 884.078 us | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 | 1069547520 |    300x |   1.324 ms | 0.44% |   1.311 ms | 0.41% | 816.061G |    401x |   1.306 ms |        0 ULP |
|          DF64_Kouya26_48b | 1069547520 |    444x | 374.516 us | 0.68% | 361.049 us | 0.59% |   2.962T |   1428x | 373.856 us | rel 6.59e-14 |
|              DF64_Opt_48b | 1069547520 |    458x | 357.633 us | 2.11% | 344.035 us | 2.20% |   3.109T |   1495x | 347.196 us | rel 8.89e-14 |
|             DF64_Lazy_48b | 1069547520 |    420x | 226.965 us | 1.61% | 212.871 us | 1.36% |   5.024T |   2446x | 215.706 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid | 1069547520 |    444x | 339.502 us | 2.44% | 325.848 us | 2.43% |   3.282T |   1596x | 327.599 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low | 1069547520 |    298x | 304.632 us | 0.50% | 291.088 us | 0.36% |   3.674T |   1787x | 296.068 us | rel 4.06e-13 |
|          TF72_Kouya26_72b | 1069547520 |    370x |   1.609 ms | 0.33% |   1.595 ms | 0.32% | 670.670G |    370x |   1.612 ms | rel 8.68e-16 |
|                 uFP64_61b | 1069547520 |    550x | 858.808 us | 1.72% | 845.246 us | 1.73% |   1.265T |    605x | 860.786 us | rel 1.08e-15 |
|            uFP64_DualPipe | 1336934400 |    334x | 743.976 us | 0.22% | 730.377 us | 0.14% |   1.830T |    709x | 736.725 us |       finite |
|               uFP64_Exact | 1069547520 |    360x |   1.264 ms | 0.13% |   1.250 ms | 0.09% | 855.694G |    417x |   1.257 ms |        0 ULP |
|        uFP64_Exact_Native | 1069547520 |    314x |   1.274 ms | 0.14% |   1.260 ms | 0.09% | 849.023G |    413x |   1.266 ms |        0 ULP |
|                 SoftFloat | 1069547520 |    348x |   3.492 ms | 0.18% |   3.478 ms | 0.17% | 307.482G |    348x |   3.480 ms |        0 ULP |
|      uFP64_Exact_DualPipe | 1069547520 |    488x | 738.560 us | 0.30% | 724.907 us | 0.27% |   1.475T |    713x | 732.936 us |       finite |
|        BFP64_SplitAcc_58b | 1069547520 |     10x | 255.399 us | 0.43% | 241.664 us | 0.00% |   4.426T |   2149x | 236.202 us |       finite |
|            BFP64_DualPipe | 2406481920 |    480x | 498.183 us | 0.39% | 484.587 us | 0.31% |   4.966T |   1075x | 484.240 us |       finite |
|            TC_FP64_MMA_S8 | 1069547520 |    446x | 157.343 us | 0.93% | 143.934 us | 0.68% |   7.431T |   3672x | 139.905 us |       finite |
|             Ozaki2_CRT_S8 | 4278190080 |     10x | 157.035 us | 0.67% | 143.360 us | 0.00% |  29.842T |  10356x | 142.301 us |       finite |
|           Ozaki2_DualPipe | 2197585920 |    168x |  89.098 us | 1.08% |  75.776 us | 0.00% |  29.001T |  20472x |  72.689 us |       finite |
|     TriPipe_TC_BFP_Native | 2673868800 |    350x | 424.390 us | 0.43% | 410.812 us | 0.25% |   6.509T |   1260x | 406.823 us |       finite |
|      CCCL_fp64emu_mid_mad | 1069547520 |    390x |   2.412 ms | 1.26% |   2.399 ms | 1.25% | 445.887G |    390x |   2.418 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma | 1069547520 |    314x |   4.219 ms | 0.07% |   4.205 ms | 0.07% | 254.338G |    314x |   4.211 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    434x |   1.352 ms | 0.12% |   1.339 ms | 0.09% | 798.869G |    434x |   1.345 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    316x |   3.185 ms | 0.10% |   3.171 ms | 0.09% | 337.283G |    316x |   3.177 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma | 1069547520 |    322x |   3.183 ms | 0.12% |   3.170 ms | 0.12% | 337.420G |    322x |   3.176 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 267386880 |    212x |   2.460 ms | 0.47% |   2.446 ms | 0.40% | 109.307G |    215x |   2.440 ms |        0 ULP |
|  sqrt |          Native_FP64 | 267386880 |    300x |   2.466 ms | 0.18% |   2.452 ms | 0.03% | 109.045G |    300x |   2.450 ms |        0 ULP |
| rsqrt |          Native_FP64 | 267386880 |    340x |   1.596 ms | 0.08% |   1.582 ms | 0.06% | 168.981G |    340x |   1.580 ms |        0 ULP |
|   div |         DF64_Opt_48b | 267386880 |     10x | 104.031 us | 0.93% |  90.112 us | 0.00% |   2.967T |   5718x |  94.733 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 267386880 |     22x | 112.051 us | 0.78% |  98.397 us | 0.44% |   2.717T |  15213x |  96.292 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    352x | 219.206 us | 3.45% | 205.763 us | 3.64% |   1.299T |   2567x | 200.128 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |     56x | 210.017 us | 0.40% | 196.680 us | 0.20% |   1.360T |   2604x | 197.445 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 267386880 |    318x | 385.013 us | 0.45% | 371.522 us | 0.30% | 719.706G |   1385x | 376.855 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 267386880 |     72x | 286.533 us | 0.52% | 272.583 us | 0.26% | 980.937G |   1878x | 275.708 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 267386880 |    352x | 268.047 us | 0.47% | 254.554 us | 0.37% |   1.050T |   2028x | 257.797 us |        0 ULP |
|   div |       uFP64_DualPipe | 150405120 |    686x | 209.355 us | 0.71% | 195.910 us | 0.50% | 767.724G |   2617x | 201.188 us |       finite |
|   div |          uFP64_Exact | 267386880 |    384x | 514.036 us | 0.31% | 500.387 us | 0.20% | 534.360G |   1025x | 506.170 us |        0 ULP |
|  sqrt |          uFP64_Exact | 267386880 |    318x | 380.356 us | 0.41% | 366.891 us | 0.29% | 728.791G |   1412x | 372.354 us |        0 ULP |
| rsqrt |          uFP64_Exact | 267386880 |    292x | 280.132 us | 0.53% | 266.500 us | 0.26% |   1.003T |   1946x | 268.385 us |        0 ULP |
|   div |   uFP64_Exact_Native | 267386880 |    302x | 511.871 us | 0.53% | 498.149 us | 0.19% | 536.761G |   1041x | 503.959 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 267386880 |    300x | 380.925 us | 0.45% | 366.955 us | 0.30% | 728.664G |   1412x | 372.246 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 267386880 |    104x | 279.824 us | 0.41% | 266.713 us | 0.34% |   1.003T |   1937x | 268.789 us |        0 ULP |
|   div |            SoftFloat | 267386880 |    396x |   1.094 ms | 0.35% |   1.081 ms | 0.32% | 247.441G |    483x |   1.080 ms |        0 ULP |
|  sqrt |            SoftFloat | 267386880 |    394x | 795.467 us | 0.36% | 781.863 us | 0.25% | 341.987G |    660x | 783.706 us |        0 ULP |
|  sqrt |         Mesa_float64 | 267386880 |    444x |   1.428 ms | 1.03% |   1.415 ms | 1.04% | 189.022G |    444x |   1.430 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 158760960 |    374x | 287.803 us | 0.51% | 274.258 us | 0.22% | 578.875G |   1892x | 279.927 us |       finite |
|   div |    CCCL_fp64emu_high | 267386880 |    332x |   1.179 ms | 0.28% |   1.166 ms | 0.26% | 229.346G |    445x |   1.170 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 267386880 |    358x |   1.050 ms | 0.22% |   1.036 ms | 0.17% | 258.007G |    502x |   1.037 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    322x |   2.194 ms | 0.66% |   2.180 ms | 0.19% | 122.639G |    322x |   2.187 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 267386880 |    316x |   1.045 ms | 0.23% |   1.032 ms | 0.20% | 259.191G |    502x |   1.034 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    358x | 953.281 us | 0.30% | 939.792 us | 0.25% | 284.517G |    554x | 939.348 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    306x |   1.867 ms | 0.13% |   1.853 ms | 0.11% | 144.290G |    306x |   1.855 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |        Native_FP64 | 133693440 |    326x |   4.776 ms | 0.22% |   4.762 ms | 0.21% |  28.073G |    326x |   4.758 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 133693440 |    358x |   5.102 ms | 0.03% |   5.089 ms | 0.02% |  26.272G |    358x |   5.087 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 133693440 |    316x |   5.104 ms | 0.03% |   5.089 ms | 0.02% |  26.270G |    316x |   5.086 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 133693440 |    346x |   8.319 ms | 0.18% |   8.304 ms | 0.17% |  16.099G |    346x |   8.297 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 133693440 |    304x |   2.600 ms | 0.06% |   2.585 ms | 0.04% |  51.717G |    304x |   2.582 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 133693440 |    318x |   2.762 ms | 0.05% |   2.747 ms | 0.03% |  48.670G |    318x |   2.744 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 133693440 |    608x |   3.206 ms | 0.04% |   3.191 ms | 0.02% |  41.897G |    608x |   3.188 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 133693440 |    308x |   3.161 ms | 0.05% |   3.146 ms | 0.03% |  42.493G |    308x |   3.144 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 133693440 |    378x |   3.161 ms | 0.05% |   3.146 ms | 0.03% |  42.490G |    378x |   3.144 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 133693440 |    304x |   4.340 ms | 0.03% |   4.325 ms | 0.02% |  30.912G |    304x |   4.322 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 133693440 |    312x |   4.036 ms | 0.04% |   4.021 ms | 0.02% |  33.246G |    312x |   4.019 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 133693440 |    310x |   5.864 ms | 0.03% |   5.850 ms | 0.02% |  22.855G |    310x |   5.847 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 133693440 |    364x |  13.451 ms | 0.01% |  13.436 ms | 0.01% |   9.951G |    364x |  13.432 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 133693440 |    304x |   2.178 ms | 0.05% |   2.163 ms | 0.03% |  61.812G |    304x |   2.160 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 133693440 |    352x |   2.405 ms | 0.06% |   2.390 ms | 0.03% |  55.930G |    352x |   2.388 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 133693440 |    296x |   1.613 ms | 0.10% |   1.598 ms | 0.06% |  83.656G |    328x |   1.595 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 133693440 |    376x |   3.361 ms | 0.04% |   3.346 ms | 0.02% |  39.959G |    376x |   3.343 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 133693440 |    316x |   6.038 ms | 0.03% |   6.024 ms | 0.02% |  22.195G |    316x |   6.021 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 133693440 |    334x |   9.964 ms | 0.02% |   9.949 ms | 0.01% |  13.438G |    334x |   9.946 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 133693440 |    304x |   4.932 ms | 0.03% |   4.917 ms | 0.02% |  27.191G |    304x |   4.914 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 133693440 |    346x |   5.251 ms | 0.03% |   5.236 ms | 0.02% |  25.532G |    346x |   5.234 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 133693440 |    386x |   5.251 ms | 0.03% |   5.236 ms | 0.02% |  25.532G |    386x |   5.234 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 133693440 |    322x |   2.769 ms | 0.05% |   2.754 ms | 0.03% |  48.547G |    322x |   2.751 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 133693440 |    360x |   2.930 ms | 0.05% |   2.915 ms | 0.03% |  45.856G |    360x |   2.913 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 133693440 |    572x |   3.703 ms | 0.04% |   3.688 ms | 0.02% |  36.249G |    572x |   3.685 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 133693440 |    338x |   3.367 ms | 0.05% |   3.353 ms | 0.03% |  39.875G |    338x |   3.350 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 133693440 |    444x |   3.367 ms | 0.05% |   3.352 ms | 0.03% |  39.885G |    444x |   3.349 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 133693440 |    324x |   5.642 ms | 0.07% |   5.627 ms | 0.06% |  23.758G |    324x |   5.625 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 133693440 |    472x |   4.808 ms | 0.03% |   4.793 ms | 0.02% |  27.893G |    472x |   4.791 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 133693440 |    552x |   6.042 ms | 0.03% |   6.027 ms | 0.02% |  22.183G |    552x |   6.024 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 133693440 |    354x |  13.623 ms | 0.01% |  13.608 ms | 0.01% |   9.825G |    354x |  13.606 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 133693440 |    356x |   2.354 ms | 0.05% |   2.339 ms | 0.03% |  57.159G |    356x |   2.336 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 133693440 |    348x |   2.577 ms | 0.05% |   2.562 ms | 0.03% |  52.179G |    348x |   2.559 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 133693440 |    484x |   6.474 ms | 0.02% |   6.459 ms | 0.01% |  20.699G |    484x |   6.455 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 133693440 |    322x |   3.532 ms | 0.04% |   3.517 ms | 0.02% |  38.014G |    322x |   3.514 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 133693440 |    312x |   6.222 ms | 0.02% |   6.207 ms | 0.02% |  21.538G |    312x |   6.205 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 133693440 |    344x |  10.138 ms | 0.02% |  10.123 ms | 0.01% |  13.207G |    344x |  10.120 ms |        0 ULP |                - |
|   log | Narrow |        uFP64_Exact | 133693440 |    392x |   3.482 ms | 0.47% |   3.467 ms | 0.47% |  38.563G |    392x |   3.474 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow |        uFP64_Exact | 133693440 |    412x |   3.571 ms | 0.27% |   3.556 ms | 0.27% |  37.601G |    412x |   3.556 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow |        uFP64_Exact | 133693440 |    380x |   3.781 ms | 0.10% |   3.766 ms | 0.10% |  35.497G |    380x |   3.766 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow |        uFP64_Exact | 133693440 |    386x |   5.770 ms | 0.25% |   5.755 ms | 0.25% |  23.231G |    386x |   5.749 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow |        uFP64_Exact | 133693440 |    474x |   1.680 ms | 0.56% |   1.665 ms | 0.56% |  80.276G |    474x |   1.677 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow |        uFP64_Exact | 133693440 |    330x |   1.850 ms | 0.46% |   1.835 ms | 0.45% |  72.856G |    330x |   1.839 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow |        uFP64_Exact | 133693440 |    430x |   3.430 ms | 0.35% |   3.415 ms | 0.35% |  39.153G |    430x |   3.412 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow |        uFP64_Exact | 133693440 |    592x |   4.449 ms | 0.36% |   4.434 ms | 0.36% |  30.153G |    592x |   4.429 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow |        uFP64_Exact | 133693440 |    648x |   4.042 ms | 0.67% |   4.027 ms | 0.67% |  33.195G |    648x |   4.004 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow |        uFP64_Exact | 133693440 |    554x |   9.891 ms | 0.49% |   9.875 ms | 0.49% |  13.538G |    554x |   9.894 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow |        uFP64_Exact | 133693440 |    530x |   6.994 ms | 0.26% |   6.979 ms | 0.26% |  19.158G |    530x |   6.974 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow |        uFP64_Exact | 133693440 |    498x |   8.487 ms | 0.34% |   8.472 ms | 0.34% |  15.781G |    498x |   8.475 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow |        uFP64_Exact | 133693440 |    404x |   9.969 ms | 0.27% |   9.954 ms | 0.27% |  13.431G |    404x |   9.946 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow |        uFP64_Exact | 133693440 |    430x |   2.706 ms | 0.62% |   2.691 ms | 0.62% |  49.684G |    430x |   2.707 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow |        uFP64_Exact | 133693440 |    382x |   3.157 ms | 0.19% |   3.142 ms | 0.18% |  42.555G |    382x |   3.146 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow |        uFP64_Exact | 133693440 |    350x |  10.331 ms | 0.22% |  10.316 ms | 0.22% |  12.960G |    350x |  10.303 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow |        uFP64_Exact | 133693440 |    376x |   4.411 ms | 0.65% |   4.396 ms | 0.65% |  30.414G |    376x |   4.412 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow |        uFP64_Exact | 133693440 |    438x |   6.423 ms | 0.31% |   6.408 ms | 0.31% |  20.862G |    438x |   6.414 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow |        uFP64_Exact | 133693440 |    360x |  10.133 ms | 0.29% |  10.118 ms | 0.29% |  13.213G |    360x |  10.062 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide |        uFP64_Exact | 133693440 |    322x |   4.309 ms | 0.71% |   4.293 ms | 0.31% |  31.144G |    322x |   4.293 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide |        uFP64_Exact | 133693440 |    470x |   4.466 ms | 0.08% |   4.451 ms | 0.08% |  30.036G |    470x |   4.449 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide |        uFP64_Exact | 133693440 |    366x |   4.735 ms | 0.09% |   4.720 ms | 0.08% |  28.324G |    366x |   4.716 ms | rel 2.68e-14 |   0.0010% (1354) |
|   exp |   Wide |        uFP64_Exact | 133693440 |    438x |   1.754 ms | 0.67% |   1.739 ms | 0.64% |  76.896G |    438x |   1.751 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide |        uFP64_Exact | 133693440 |    352x |   2.743 ms | 0.08% |   2.728 ms | 0.07% |  49.007G |    352x |   2.723 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide |        uFP64_Exact | 133693440 |    336x |   7.303 ms | 0.16% |   7.288 ms | 0.14% |  18.344G |    336x |   7.277 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide |        uFP64_Exact | 133693440 |    436x |   7.145 ms | 0.38% |   7.131 ms | 0.38% |  18.748G |    436x |   7.133 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide |        uFP64_Exact | 133693440 |    566x |   7.092 ms | 0.33% |   7.078 ms | 0.33% |  18.889G |    566x |   7.076 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide |        uFP64_Exact | 133693440 |    616x |  14.044 ms | 0.29% |  14.028 ms | 0.29% |   9.530G |    616x |  14.040 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide |        uFP64_Exact | 133693440 |    538x |   8.272 ms | 0.30% |   8.257 ms | 0.30% |  16.192G |    538x |   8.259 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide |        uFP64_Exact | 133693440 |    448x |  15.101 ms | 0.25% |  15.086 ms | 0.25% |   8.862G |    448x |  15.060 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide |        uFP64_Exact | 133693440 |    372x |  12.017 ms | 0.09% |  12.001 ms | 0.09% |  11.140G |    372x |  11.994 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide |        uFP64_Exact | 133693440 |    392x |   2.776 ms | 0.67% |   2.761 ms | 0.68% |  48.415G |    392x |   2.778 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide |        uFP64_Exact | 133693440 |    344x |   3.117 ms | 0.19% |   3.102 ms | 0.19% |  43.098G |    344x |   3.106 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide |        uFP64_Exact | 133693440 |    456x |  10.657 ms | 0.22% |  10.642 ms | 0.22% |  12.563G |    456x |  10.632 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide |        uFP64_Exact | 133693440 |    326x |   8.475 ms | 0.04% |   8.460 ms | 0.04% |  15.804G |    326x |   8.453 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide |        uFP64_Exact | 133693440 |    434x |   9.921 ms | 0.13% |   9.906 ms | 0.13% |  13.497G |    434x |   9.899 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide |        uFP64_Exact | 133693440 |    400x |  37.450 ms | 0.23% |  37.435 ms | 0.23% |   3.571G |    400x |  37.410 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow | uFP64_Exact_Native | 133693440 |    334x |   3.465 ms | 0.33% |   3.450 ms | 0.33% |  38.751G |    334x |   3.451 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow | uFP64_Exact_Native | 133693440 |    396x |   3.542 ms | 0.12% |   3.527 ms | 0.12% |  37.910G |    396x |   3.525 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow | uFP64_Exact_Native | 133693440 |    426x |   3.782 ms | 0.11% |   3.767 ms | 0.10% |  35.487G |    426x |   3.767 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow | uFP64_Exact_Native | 133693440 |    400x |   5.804 ms | 0.41% |   5.789 ms | 0.41% |  23.093G |    400x |   5.778 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow | uFP64_Exact_Native | 133693440 |    434x |   1.691 ms | 0.69% |   1.676 ms | 0.69% |  79.791G |    434x |   1.688 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow | uFP64_Exact_Native | 133693440 |    432x |   1.857 ms | 0.45% |   1.842 ms | 0.44% |  72.575G |    432x |   1.847 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow | uFP64_Exact_Native | 133693440 |    550x |   3.424 ms | 0.38% |   3.409 ms | 0.38% |  39.218G |    550x |   3.405 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow | uFP64_Exact_Native | 133693440 |    462x |   4.458 ms | 0.37% |   4.443 ms | 0.37% |  30.089G |    462x |   4.438 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow | uFP64_Exact_Native | 133693440 |    446x |   4.069 ms | 0.45% |   4.054 ms | 0.45% |  32.978G |    446x |   4.047 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow | uFP64_Exact_Native | 133693440 |    494x |   9.815 ms | 0.50% |   9.800 ms | 0.50% |  13.643G |    494x |   9.808 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow | uFP64_Exact_Native | 133693440 |    502x |   6.978 ms | 0.25% |   6.962 ms | 0.25% |  19.202G |    502x |   6.961 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow | uFP64_Exact_Native | 133693440 |    486x |   8.501 ms | 0.31% |   8.486 ms | 0.31% |  15.756G |    486x |   8.485 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow | uFP64_Exact_Native | 133693440 |    390x |  10.051 ms | 0.28% |  10.036 ms | 0.28% |  13.322G |    390x |  10.026 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow | uFP64_Exact_Native | 133693440 |    426x |   2.718 ms | 0.62% |   2.703 ms | 0.62% |  49.466G |    426x |   2.719 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow | uFP64_Exact_Native | 133693440 |    338x |   3.161 ms | 0.19% |   3.146 ms | 0.19% |  42.503G |    338x |   3.149 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow | uFP64_Exact_Native | 133693440 |    516x |  10.364 ms | 0.21% |  10.348 ms | 0.21% |  12.919G |    516x |  10.340 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow | uFP64_Exact_Native | 133693440 |    422x |   4.418 ms | 0.64% |   4.402 ms | 0.64% |  30.369G |    422x |   4.417 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow | uFP64_Exact_Native | 133693440 |    464x |   6.463 ms | 0.31% |   6.448 ms | 0.30% |  20.733G |    464x |   6.452 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow | uFP64_Exact_Native | 133693440 |    380x |  10.149 ms | 0.20% |  10.134 ms | 0.20% |  13.193G |    380x |  10.124 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide | uFP64_Exact_Native | 133693440 |    440x |   4.291 ms | 0.39% |   4.277 ms | 0.39% |  31.256G |    440x |   4.281 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide | uFP64_Exact_Native | 133693440 |    386x |   4.454 ms | 0.08% |   4.440 ms | 0.08% |  30.110G |    386x |   4.438 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide | uFP64_Exact_Native | 133693440 |    394x |   4.725 ms | 0.10% |   4.711 ms | 0.09% |  28.376G |    394x |   4.708 ms | rel 2.68e-14 |   0.0010% (1354) |
|   exp |   Wide | uFP64_Exact_Native | 133693440 |    392x |   1.752 ms | 0.68% |   1.737 ms | 0.68% |  76.948G |    392x |   1.751 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide | uFP64_Exact_Native | 133693440 |    640x |   2.714 ms | 0.53% |   2.699 ms | 0.53% |  49.535G |    640x |   2.681 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide | uFP64_Exact_Native | 133693440 |    402x |   7.287 ms | 0.09% |   7.272 ms | 0.09% |  18.385G |    402x |   7.260 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide | uFP64_Exact_Native | 133693440 |    452x |   7.076 ms | 0.34% |   7.060 ms | 0.34% |  18.936G |    452x |   7.058 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide | uFP64_Exact_Native | 133693440 |    572x |   7.022 ms | 0.33% |   7.007 ms | 0.33% |  19.079G |    572x |   7.001 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide | uFP64_Exact_Native | 133693440 |    658x |  14.053 ms | 0.29% |  14.038 ms | 0.29% |   9.524G |    658x |  14.048 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide | uFP64_Exact_Native | 133693440 |    538x |   8.269 ms | 0.32% |   8.254 ms | 0.31% |  16.198G |    538x |   8.252 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide | uFP64_Exact_Native | 133693440 |    572x |  15.069 ms | 0.25% |  15.053 ms | 0.26% |   8.881G |    572x |  15.026 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide | uFP64_Exact_Native | 133693440 |    418x |  12.066 ms | 0.10% |  12.051 ms | 0.10% |  11.094G |    418x |  12.045 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide | uFP64_Exact_Native | 133693440 |    458x |   2.770 ms | 0.62% |   2.755 ms | 0.63% |  48.525G |    458x |   2.771 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide | uFP64_Exact_Native | 133693440 |    334x |   3.113 ms | 0.19% |   3.098 ms | 0.19% |  43.156G |    334x |   3.102 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide | uFP64_Exact_Native | 133693440 |    372x |  10.649 ms | 0.22% |  10.634 ms | 0.22% |  12.572G |    372x |  10.624 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide | uFP64_Exact_Native | 133693440 |    438x |   8.475 ms | 0.04% |   8.460 ms | 0.04% |  15.802G |    438x |   8.455 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide | uFP64_Exact_Native | 133693440 |    532x |   9.934 ms | 0.13% |   9.919 ms | 0.13% |  13.479G |    532x |   9.910 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide | uFP64_Exact_Native | 133693440 |    397x |  37.754 ms | 0.22% |  37.739 ms | 0.22% |   3.543G |    397x |  37.703 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow |         uFP64_Fast | 133693440 |    496x |   1.254 ms | 1.30% |   1.239 ms | 1.30% | 107.913G |    496x |   1.264 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 133693440 |    370x |   1.259 ms | 0.22% |   1.244 ms | 0.19% | 107.455G |    417x |   1.249 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 133693440 |    376x |   1.303 ms | 0.19% |   1.288 ms | 0.16% | 103.771G |    404x |   1.293 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 133693440 |    356x |   1.335 ms | 0.21% |   1.320 ms | 0.17% | 101.319G |    393x |   1.324 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 133693440 |    318x |   1.254 ms | 0.26% |   1.240 ms | 0.23% | 107.850G |    418x |   1.243 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 133693440 |    330x |   1.255 ms | 0.23% |   1.240 ms | 0.20% | 107.779G |    419x |   1.242 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 133693440 |    348x |   1.277 ms | 0.29% |   1.262 ms | 0.27% | 105.957G |    411x |   1.267 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 133693440 |    368x | 982.189 us | 0.29% | 968.615 us | 0.26% | 138.025G |    532x | 973.974 us | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 133693440 |    388x | 977.086 us | 0.28% | 963.494 us | 0.26% | 138.759G |    537x | 968.563 us | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 133693440 |    348x |   1.605 ms | 0.14% |   1.592 ms | 0.11% |  84.004G |    348x |   1.597 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 133693440 |    318x |   2.499 ms | 0.15% |   2.486 ms | 0.14% |  53.778G |    318x |   2.487 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 133693440 |    302x |   1.996 ms | 0.09% |   1.982 ms | 0.08% |  67.444G |    302x |   1.988 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 133693440 |    312x |   3.776 ms | 0.08% |   3.762 ms | 0.07% |  35.537G |    312x |   3.769 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 133693440 |    414x | 832.898 us | 0.28% | 819.467 us | 0.27% | 163.147G |    631x | 824.937 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 133693440 |    376x | 819.288 us | 0.24% | 805.778 us | 0.17% | 165.919G |    643x | 807.488 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 133693440 |    396x | 748.862 us | 0.31% | 735.093 us | 0.19% | 181.873G |    692x | 739.929 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 133693440 |    372x | 758.534 us | 0.29% | 745.037 us | 0.24% | 179.445G |    693x | 750.827 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 133693440 |    324x |   1.320 ms | 0.15% |   1.306 ms | 0.11% | 102.335G |    398x |   1.311 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 133693440 |    318x |   1.509 ms | 0.20% |   1.496 ms | 0.19% |  89.368G |    347x |   1.502 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 133693440 |    340x |   1.388 ms | 0.58% |   1.374 ms | 0.57% |  97.292G |    381x |   1.373 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 133693440 |    342x |   1.377 ms | 0.56% |   1.363 ms | 0.56% |  98.077G |    377x |   1.363 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 133693440 |    338x |   1.423 ms | 0.62% |   1.409 ms | 0.61% |  94.854G |    369x |   1.411 ms | rel 2.22e-14 |                - |
|   exp |   Wide |         uFP64_Fast | 133693440 |    308x |   1.341 ms | 0.15% |   1.327 ms | 0.12% | 100.726G |    391x |   1.329 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 133693440 |    324x |   1.345 ms | 0.20% |   1.331 ms | 0.17% | 100.413G |    390x |   1.332 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 133693440 |    382x |   2.220 ms | 0.47% |   2.207 ms | 0.47% |  60.580G |    382x |   2.204 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 133693440 |    318x |   2.869 ms | 0.18% |   2.856 ms | 0.18% |  46.817G |    318x |   2.858 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 133693440 |    308x |   2.830 ms | 0.09% |   2.817 ms | 0.07% |  47.464G |    308x |   2.816 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 133693440 |    460x |   3.291 ms | 0.08% |   3.278 ms | 0.07% |  40.789G |    460x |   3.278 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 133693440 |    312x |   2.338 ms | 0.19% |   2.324 ms | 0.18% |  57.522G |    312x |   2.323 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 133693440 |    356x |   2.881 ms | 0.35% |   2.867 ms | 0.30% |  46.629G |    356x |   2.869 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 133693440 |    314x |   4.077 ms | 0.07% |   4.064 ms | 0.07% |  32.901G |    314x |   4.067 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 133693440 |    426x | 874.520 us | 0.38% | 861.020 us | 0.38% | 155.273G |    596x | 868.199 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 133693440 |    330x | 812.490 us | 0.24% | 798.912 us | 0.17% | 167.344G |    643x | 800.403 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 133693440 |    346x |   2.066 ms | 0.81% |   2.053 ms | 0.81% |  65.132G |    346x |   2.047 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 133693440 |    450x |   1.992 ms | 0.76% |   1.979 ms | 0.76% |  67.569G |    450x |   1.984 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 133693440 |    410x |   1.425 ms | 0.78% |   1.412 ms | 0.78% |  94.705G |    410x |   1.421 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 133693440 |    374x |   7.235 ms | 0.15% |   7.221 ms | 0.15% |  18.514G |    374x |   7.223 ms | rel 3.59e-16 |                - |
