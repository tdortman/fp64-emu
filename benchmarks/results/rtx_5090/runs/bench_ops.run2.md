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
Run:  [1/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.272808ms GPU, 1.286972ms CPU, 0.61s total GPU, 0.64s total wall, 476x 
Pass: Batch: 1.289752ms GPU, 0.61s total GPU, 0.61s total wall, 476x
Run:  [2/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.910963ms GPU, 0.925307ms CPU, 0.30s total GPU, 0.32s total wall, 328x 
Pass: Batch: 0.918364ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.979043ms GPU, 1.993654ms CPU, 0.68s total GPU, 0.70s total wall, 342x 
Pass: Batch: 1.984764ms GPU, 0.68s total GPU, 0.68s total wall, 342x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.123137ms GPU, 1.137293ms CPU, 0.41s total GPU, 0.44s total wall, 364x 
Pass: Batch: 1.126891ms GPU, 0.52s total GPU, 0.52s total wall, 461x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040953ms GPU, 0.055079ms CPU, 0.00s total GPU, 0.01s total wall, 100x 
Pass: Batch: 0.039414ms GPU, 1.45s total GPU, 1.45s total wall, 36903x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.446233ms GPU, 0.460357ms CPU, 0.22s total GPU, 0.25s total wall, 482x 
Pass: Batch: 0.451794ms GPU, 0.53s total GPU, 0.53s total wall, 1163x
Run:  [7/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.181635ms GPU, 2.195519ms CPU, 0.72s total GPU, 0.75s total wall, 330x 
Pass: Batch: 2.179413ms GPU, 0.72s total GPU, 0.72s total wall, 330x
Run:  [8/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.105004ms GPU, 2.119206ms CPU, 0.93s total GPU, 0.96s total wall, 442x 
Pass: Batch: 2.115456ms GPU, 0.94s total GPU, 0.94s total wall, 442x
Run:  [9/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.868154ms GPU, 0.882214ms CPU, 0.39s total GPU, 0.43s total wall, 454x 
Pass: Batch: 0.875340ms GPU, 0.52s total GPU, 0.52s total wall, 596x
Run:  [10/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.871924ms GPU, 0.885628ms CPU, 0.31s total GPU, 0.34s total wall, 354x 
Pass: Batch: 0.877542ms GPU, 0.52s total GPU, 0.52s total wall, 595x
Run:  [11/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.378914ms GPU, 0.392627ms CPU, 0.11s total GPU, 0.14s total wall, 300x 
Pass: Batch: 0.385264ms GPU, 0.53s total GPU, 0.53s total wall, 1372x
Run:  [12/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.484428ms GPU, 0.498406ms CPU, 0.20s total GPU, 0.23s total wall, 408x 
Pass: Batch: 0.490090ms GPU, 0.52s total GPU, 0.52s total wall, 1068x
Run:  [13/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.963173ms GPU, 0.977118ms CPU, 0.36s total GPU, 0.39s total wall, 374x 
Pass: Batch: 0.970034ms GPU, 0.53s total GPU, 0.53s total wall, 542x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.239914ms GPU, 0.254104ms CPU, 0.09s total GPU, 0.12s total wall, 370x 
Pass: Batch: 0.235758ms GPU, 0.51s total GPU, 0.51s total wall, 2173x
Run:  [15/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.428464ms GPU, 0.442261ms CPU, 0.17s total GPU, 0.21s total wall, 408x 
Pass: Batch: 0.434311ms GPU, 0.53s total GPU, 0.53s total wall, 1213x
Run:  [16/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.318460ms GPU, 1.332090ms CPU, 0.36s total GPU, 0.38s total wall, 272x 
Pass: Batch: 1.306123ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [17/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.870785ms GPU, 0.884958ms CPU, 0.45s total GPU, 0.49s total wall, 516x 
Pass: Batch: 0.885083ms GPU, 0.52s total GPU, 0.52s total wall, 588x
Run:  [18/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.458752ms GPU, 0.472891ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.456946ms GPU, 0.50s total GPU, 0.50s total wall, 1098x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.879889ms GPU, 1.894071ms CPU, 0.57s total GPU, 0.59s total wall, 304x 
Pass: Batch: 1.886606ms GPU, 0.57s total GPU, 0.57s total wall, 304x
Run:  [20/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.772254ms GPU, 0.785888ms CPU, 0.02s total GPU, 0.02s total wall, 26x 
Pass: Batch: 0.771132ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [21/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.383069ms GPU, 0.396843ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.376335ms GPU, 0.51s total GPU, 0.51s total wall, 1355x
Run:  [22/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.315742ms GPU, 0.329607ms CPU, 0.05s total GPU, 0.06s total wall, 158x 
Pass: Batch: 0.316737ms GPU, 0.52s total GPU, 0.52s total wall, 1626x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.392195ms GPU, 0.405971ms CPU, 0.19s total GPU, 0.23s total wall, 480x 
Pass: Batch: 0.398075ms GPU, 0.51s total GPU, 0.51s total wall, 1280x
Run:  [24/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.009691ms GPU, 2.023328ms CPU, 0.66s total GPU, 0.68s total wall, 326x 
Pass: Batch: 2.009233ms GPU, 0.66s total GPU, 0.66s total wall, 326x
Run:  [25/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.930362ms GPU, 1.944136ms CPU, 0.68s total GPU, 0.71s total wall, 352x 
Pass: Batch: 1.936765ms GPU, 0.68s total GPU, 0.68s total wall, 352x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.780696ms GPU, 0.794461ms CPU, 0.26s total GPU, 0.28s total wall, 328x 
Pass: Batch: 0.786242ms GPU, 0.52s total GPU, 0.52s total wall, 664x
Run:  [27/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.783641ms GPU, 0.797552ms CPU, 0.30s total GPU, 0.33s total wall, 388x 
Pass: Batch: 0.788903ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [28/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.349094ms GPU, 0.362626ms CPU, 0.18s total GPU, 0.21s total wall, 504x 
Pass: Batch: 0.346046ms GPU, 0.52s total GPU, 0.52s total wall, 1498x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.360448ms GPU, 0.374310ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.362097ms GPU, 0.52s total GPU, 0.52s total wall, 1437x
Run:  [30/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.276961ms GPU, 0.290618ms CPU, 0.09s total GPU, 0.11s total wall, 312x 
Pass: Batch: 0.284380ms GPU, 0.53s total GPU, 0.53s total wall, 1864x
Run:  [31/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.530086ms GPU, 0.543758ms CPU, 0.21s total GPU, 0.24s total wall, 402x 
Pass: Batch: 0.537904ms GPU, 0.53s total GPU, 0.53s total wall, 981x
Run:  [32/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.096215ms GPU, 1.109779ms CPU, 0.37s total GPU, 0.39s total wall, 336x 
Pass: Batch: 1.097999ms GPU, 0.52s total GPU, 0.52s total wall, 477x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.179244ms GPU, 0.193007ms CPU, 0.08s total GPU, 0.11s total wall, 422x 
Pass: Batch: 0.177124ms GPU, 0.52s total GPU, 0.52s total wall, 2956x
Run:  [34/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.160724ms GPU, 0.174310ms CPU, 0.07s total GPU, 0.11s total wall, 464x 
Pass: Batch: 0.160699ms GPU, 0.52s total GPU, 0.52s total wall, 3217x
Run:  [35/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.310557ms GPU, 1.324493ms CPU, 0.37s total GPU, 0.39s total wall, 280x 
Pass: Batch: 1.306152ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.147424ms GPU, 3.161212ms CPU, 1.24s total GPU, 1.27s total wall, 394x 
Pass: Batch: 3.176549ms GPU, 1.25s total GPU, 1.25s total wall, 394x
Run:  [37/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.174010ms GPU, 3.187778ms CPU, 0.98s total GPU, 1.01s total wall, 310x 
Pass: Batch: 3.179946ms GPU, 0.99s total GPU, 0.99s total wall, 310x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.340712ms GPU, 1.354487ms CPU, 0.45s total GPU, 0.48s total wall, 338x 
Pass: Batch: 1.346589ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [39/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.215202ms GPU, 4.228983ms CPU, 1.45s total GPU, 1.48s total wall, 344x 
Pass: Batch: 4.221497ms GPU, 1.45s total GPU, 1.45s total wall, 344x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.418682ms GPU, 2.432603ms CPU, 1.12s total GPU, 1.16s total wall, 464x 
Pass: Batch: 2.424395ms GPU, 1.12s total GPU, 1.12s total wall, 464x
Run:  [41/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.412163ms GPU, 0.425811ms CPU, 0.22s total GPU, 0.26s total wall, 530x 
Pass: Batch: 0.406755ms GPU, 0.52s total GPU, 0.52s total wall, 1271x
Run:  [42/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.075776ms GPU, 0.089610ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.072703ms GPU, 1.49s total GPU, 1.49s total wall, 20523x
Run:  [43/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.145408ms GPU, 0.159984ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.142430ms GPU, 0.51s total GPU, 0.51s total wall, 3594x
Run:  [44/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.145408ms GPU, 0.159899ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.140659ms GPU, 0.50s total GPU, 0.50s total wall, 3584x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.479369ms GPU, 0.492942ms CPU, 0.18s total GPU, 0.21s total wall, 370x 
Pass: Batch: 0.482905ms GPU, 0.52s total GPU, 0.52s total wall, 1085x
Run:  [46/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.240162ms GPU, 0.253845ms CPU, 0.11s total GPU, 0.15s total wall, 458x 
Pass: Batch: 0.236113ms GPU, 1.48s total GPU, 1.48s total wall, 6252x
Run:  [47/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.728259ms GPU, 0.741952ms CPU, 0.22s total GPU, 0.24s total wall, 304x 
Pass: Batch: 0.734701ms GPU, 0.52s total GPU, 0.52s total wall, 709x
Run:  [48/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.486560ms GPU, 3.500395ms CPU, 1.11s total GPU, 1.13s total wall, 318x 
Pass: Batch: 3.487519ms GPU, 1.11s total GPU, 1.11s total wall, 318x
Run:  [49/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.261471ms GPU, 1.275166ms CPU, 0.48s total GPU, 0.51s total wall, 384x 
Pass: Batch: 1.269562ms GPU, 0.52s total GPU, 0.52s total wall, 413x
Run:  [50/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.254329ms GPU, 1.268106ms CPU, 0.45s total GPU, 0.48s total wall, 360x 
Pass: Batch: 1.260919ms GPU, 0.52s total GPU, 0.52s total wall, 415x
Run:  [51/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.732646ms GPU, 0.746408ms CPU, 0.24s total GPU, 0.26s total wall, 326x 
Pass: Batch: 0.738900ms GPU, 0.52s total GPU, 0.52s total wall, 708x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.858349ms GPU, 0.872041ms CPU, 0.37s total GPU, 0.40s total wall, 428x 
Pass: Batch: 0.864123ms GPU, 0.52s total GPU, 0.52s total wall, 603x
Run:  [53/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.599907ms GPU, 1.613675ms CPU, 0.56s total GPU, 0.58s total wall, 348x 
Pass: Batch: 1.623358ms GPU, 0.56s total GPU, 0.56s total wall, 348x
Run:  [54/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.296512ms GPU, 0.310535ms CPU, 0.10s total GPU, 0.13s total wall, 344x 
Pass: Batch: 0.294543ms GPU, 0.53s total GPU, 0.53s total wall, 1816x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.327271ms GPU, 0.340967ms CPU, 0.14s total GPU, 0.18s total wall, 440x 
Pass: Batch: 0.329161ms GPU, 0.54s total GPU, 0.54s total wall, 1652x
Run:  [56/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.212523ms GPU, 0.226305ms CPU, 0.10s total GPU, 0.13s total wall, 460x 
Pass: Batch: 0.216668ms GPU, 0.53s total GPU, 0.53s total wall, 2428x
Run:  [57/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.346438ms GPU, 0.360071ms CPU, 0.16s total GPU, 0.20s total wall, 462x 
Pass: Batch: 0.349249ms GPU, 0.52s total GPU, 0.52s total wall, 1503x
Run:  [58/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.373326ms GPU, 0.387065ms CPU, 0.15s total GPU, 0.19s total wall, 414x 
Pass: Batch: 0.377648ms GPU, 0.53s total GPU, 0.53s total wall, 1393x
Run:  [59/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.316164ms GPU, 1.330008ms CPU, 0.40s total GPU, 0.42s total wall, 304x 
Pass: Batch: 1.306542ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.018906ms GPU, 1.032605ms CPU, 0.47s total GPU, 0.51s total wall, 466x 
Pass: Batch: 1.033309ms GPU, 0.52s total GPU, 0.52s total wall, 505x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.939723ms GPU, 0.953537ms CPU, 0.30s total GPU, 0.33s total wall, 320x 
Pass: Batch: 0.940010ms GPU, 0.52s total GPU, 0.52s total wall, 554x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.853809ms GPU, 1.867503ms CPU, 0.59s total GPU, 0.61s total wall, 316x 
Pass: Batch: 1.856596ms GPU, 0.59s total GPU, 0.59s total wall, 316x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.167287ms GPU, 1.180934ms CPU, 0.36s total GPU, 0.39s total wall, 312x 
Pass: Batch: 1.172515ms GPU, 0.52s total GPU, 0.52s total wall, 444x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.037217ms GPU, 1.050721ms CPU, 0.38s total GPU, 0.41s total wall, 366x 
Pass: Batch: 1.038804ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.187575ms GPU, 2.201274ms CPU, 0.72s total GPU, 0.75s total wall, 330x 
Pass: Batch: 2.193247ms GPU, 0.72s total GPU, 0.72s total wall, 330x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.274620ms GPU, 0.288050ms CPU, 0.03s total GPU, 0.04s total wall, 118x 
Pass: Batch: 0.280892ms GPU, 0.53s total GPU, 0.53s total wall, 1892x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000971ms GPU, 0.013409ms CPU, 0.00s total GPU, 0.02s total wall, 322x 
Pass: Batch: 0.000033ms GPU, 1.26s total GPU, 1.26s total wall, 37944427x
Skip: N/A
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.414387ms GPU, 1.427973ms CPU, 0.57s total GPU, 0.60s total wall, 404x 
Pass: Batch: 1.430581ms GPU, 0.58s total GPU, 0.58s total wall, 404x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.080097ms GPU, 1.093811ms CPU, 0.41s total GPU, 0.43s total wall, 376x 
Pass: Batch: 1.080689ms GPU, 0.52s total GPU, 0.52s total wall, 483x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.782174ms GPU, 0.795984ms CPU, 0.31s total GPU, 0.34s total wall, 392x 
Pass: Batch: 0.784532ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.498471ms GPU, 0.512236ms CPU, 0.19s total GPU, 0.22s total wall, 380x 
Pass: Batch: 0.504354ms GPU, 0.53s total GPU, 0.53s total wall, 1042x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.367105ms GPU, 0.380800ms CPU, 0.15s total GPU, 0.18s total wall, 406x 
Pass: Batch: 0.372629ms GPU, 0.53s total GPU, 0.53s total wall, 1415x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.266634ms GPU, 0.280434ms CPU, 0.05s total GPU, 0.06s total wall, 188x 
Pass: Batch: 0.269077ms GPU, 0.52s total GPU, 0.52s total wall, 1940x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.500964ms GPU, 0.514557ms CPU, 0.23s total GPU, 0.27s total wall, 468x 
Pass: Batch: 0.506831ms GPU, 0.53s total GPU, 0.53s total wall, 1036x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.367316ms GPU, 0.380990ms CPU, 0.12s total GPU, 0.14s total wall, 314x 
Pass: Batch: 0.372925ms GPU, 0.53s total GPU, 0.53s total wall, 1415x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.266777ms GPU, 0.280710ms CPU, 0.05s total GPU, 0.06s total wall, 186x 
Pass: Batch: 0.269150ms GPU, 0.52s total GPU, 0.52s total wall, 1923x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.196555ms GPU, 0.210380ms CPU, 0.06s total GPU, 0.09s total wall, 316x 
Pass: Batch: 0.201655ms GPU, 0.53s total GPU, 0.53s total wall, 2646x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.371747ms GPU, 0.385386ms CPU, 0.15s total GPU, 0.19s total wall, 416x 
Pass: Batch: 0.377917ms GPU, 0.53s total GPU, 0.53s total wall, 1392x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.272523ms GPU, 0.285962ms CPU, 0.02s total GPU, 0.02s total wall, 60x 
Pass: Batch: 0.276504ms GPU, 0.52s total GPU, 0.52s total wall, 1895x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.254604ms GPU, 0.268110ms CPU, 0.08s total GPU, 0.11s total wall, 320x 
Pass: Batch: 0.258628ms GPU, 0.52s total GPU, 0.52s total wall, 2025x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.092173ms GPU, 0.105546ms CPU, 0.03s total GPU, 0.05s total wall, 306x 
Pass: Batch: 0.096590ms GPU, 0.54s total GPU, 0.54s total wall, 5594x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.205085ms GPU, 0.218778ms CPU, 0.08s total GPU, 0.11s total wall, 376x 
Pass: Batch: 0.200705ms GPU, 0.52s total GPU, 0.52s total wall, 2588x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.196882ms GPU, 0.210488ms CPU, 0.01s total GPU, 0.01s total wall, 30x 
Pass: Batch: 0.198374ms GPU, 0.52s total GPU, 0.52s total wall, 2610x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.092175ms GPU, 0.105762ms CPU, 0.05s total GPU, 0.10s total wall, 566x 
Pass: Batch: 0.096535ms GPU, 0.53s total GPU, 0.53s total wall, 5487x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.449087ms GPU, 2.462726ms CPU, 0.70s total GPU, 0.72s total wall, 284x 
Pass: Batch: 2.440571ms GPU, 0.69s total GPU, 0.69s total wall, 284x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.452475ms GPU, 2.465913ms CPU, 0.99s total GPU, 1.02s total wall, 402x 
Pass: Batch: 2.450108ms GPU, 0.98s total GPU, 0.98s total wall, 402x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.582610ms GPU, 1.596176ms CPU, 0.64s total GPU, 0.67s total wall, 406x 
Pass: Batch: 1.580178ms GPU, 0.64s total GPU, 0.64s total wall, 406x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.249628ms GPU, 1.263253ms CPU, 0.67s total GPU, 0.71s total wall, 536x 
Pass: Batch: 1.272331ms GPU, 0.68s total GPU, 0.68s total wall, 536x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.248497ms GPU, 1.262224ms CPU, 0.43s total GPU, 0.46s total wall, 348x 
Pass: Batch: 1.256771ms GPU, 0.52s total GPU, 0.52s total wall, 415x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.293214ms GPU, 1.308386ms CPU, 0.46s total GPU, 0.49s total wall, 354x 
Pass: Batch: 1.300424ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.324928ms GPU, 1.340053ms CPU, 0.48s total GPU, 0.51s total wall, 360x 
Pass: Batch: 1.332328ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.242178ms GPU, 1.257436ms CPU, 0.46s total GPU, 0.49s total wall, 370x 
Pass: Batch: 1.252062ms GPU, 0.52s total GPU, 0.52s total wall, 416x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.245289ms GPU, 1.260257ms CPU, 0.39s total GPU, 0.41s total wall, 310x 
Pass: Batch: 1.250675ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.269201ms GPU, 1.284595ms CPU, 0.41s total GPU, 0.44s total wall, 326x 
Pass: Batch: 1.276139ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.973340ms GPU, 0.988464ms CPU, 0.35s total GPU, 0.37s total wall, 356x 
Pass: Batch: 0.980724ms GPU, 0.52s total GPU, 0.52s total wall, 532x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.968071ms GPU, 0.983025ms CPU, 0.33s total GPU, 0.35s total wall, 338x 
Pass: Batch: 0.974786ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.598470ms GPU, 1.613536ms CPU, 0.55s total GPU, 0.58s total wall, 346x 
Pass: Batch: 1.605712ms GPU, 0.56s total GPU, 0.56s total wall, 346x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.494743ms GPU, 2.509777ms CPU, 0.78s total GPU, 0.80s total wall, 312x 
Pass: Batch: 2.497336ms GPU, 0.78s total GPU, 0.78s total wall, 312x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.993545ms GPU, 2.008630ms CPU, 0.69s total GPU, 0.72s total wall, 348x 
Pass: Batch: 2.003630ms GPU, 0.70s total GPU, 0.70s total wall, 348x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.781478ms GPU, 3.796425ms CPU, 1.16s total GPU, 1.18s total wall, 306x 
Pass: Batch: 3.789115ms GPU, 1.16s total GPU, 1.16s total wall, 306x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.818704ms GPU, 0.833821ms CPU, 0.39s total GPU, 0.43s total wall, 474x 
Pass: Batch: 0.830531ms GPU, 0.52s total GPU, 0.52s total wall, 628x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.808034ms GPU, 0.822967ms CPU, 0.27s total GPU, 0.30s total wall, 336x 
Pass: Batch: 0.811960ms GPU, 0.52s total GPU, 0.52s total wall, 641x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.737757ms GPU, 0.752714ms CPU, 0.26s total GPU, 0.29s total wall, 356x 
Pass: Batch: 0.744794ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.748555ms GPU, 0.763491ms CPU, 0.26s total GPU, 0.28s total wall, 344x 
Pass: Batch: 0.755447ms GPU, 0.52s total GPU, 0.52s total wall, 691x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.311195ms GPU, 1.326203ms CPU, 0.45s total GPU, 0.47s total wall, 340x 
Pass: Batch: 1.317050ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.500829ms GPU, 1.515890ms CPU, 0.54s total GPU, 0.57s total wall, 358x 
Pass: Batch: 1.510769ms GPU, 0.54s total GPU, 0.54s total wall, 358x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.376565ms GPU, 1.391560ms CPU, 0.58s total GPU, 0.60s total wall, 418x 
Pass: Batch: 1.381653ms GPU, 0.58s total GPU, 0.58s total wall, 418x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.367506ms GPU, 1.382578ms CPU, 0.49s total GPU, 0.52s total wall, 360x 
Pass: Batch: 1.370684ms GPU, 0.52s total GPU, 0.52s total wall, 381x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.414430ms GPU, 1.429477ms CPU, 0.53s total GPU, 0.56s total wall, 376x 
Pass: Batch: 1.417698ms GPU, 0.53s total GPU, 0.53s total wall, 376x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.239621ms GPU, 2.254730ms CPU, 0.71s total GPU, 0.73s total wall, 316x 
Pass: Batch: 2.242230ms GPU, 0.71s total GPU, 0.71s total wall, 316x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Fast produced non-finite output at lane 0
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.330398ms GPU, 1.345452ms CPU, 0.50s total GPU, 0.53s total wall, 378x 
Pass: Batch: 1.336768ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.335121ms GPU, 1.350096ms CPU, 0.42s total GPU, 0.44s total wall, 316x 
Pass: Batch: 1.337626ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.212620ms GPU, 2.227694ms CPU, 0.95s total GPU, 0.98s total wall, 430x 
Pass: Batch: 2.211371ms GPU, 0.95s total GPU, 0.95s total wall, 430x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.862237ms GPU, 2.877297ms CPU, 0.94s total GPU, 0.96s total wall, 328x 
Pass: Batch: 2.865889ms GPU, 0.94s total GPU, 0.94s total wall, 328x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.823526ms GPU, 2.838551ms CPU, 0.88s total GPU, 0.90s total wall, 312x 
Pass: Batch: 2.823867ms GPU, 0.88s total GPU, 0.88s total wall, 312x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.283650ms GPU, 3.298896ms CPU, 1.06s total GPU, 1.09s total wall, 324x 
Pass: Batch: 3.286190ms GPU, 1.06s total GPU, 1.06s total wall, 324x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.326263ms GPU, 2.341349ms CPU, 0.72s total GPU, 0.74s total wall, 310x 
Pass: Batch: 2.328189ms GPU, 0.72s total GPU, 0.72s total wall, 310x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.871598ms GPU, 2.886640ms CPU, 1.02s total GPU, 1.05s total wall, 356x 
Pass: Batch: 2.874687ms GPU, 1.02s total GPU, 1.02s total wall, 356x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.068817ms GPU, 4.083919ms CPU, 1.29s total GPU, 1.31s total wall, 316x 
Pass: Batch: 4.076259ms GPU, 1.29s total GPU, 1.29s total wall, 316x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.851968ms GPU, 0.867321ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.866245ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.800180ms GPU, 0.815091ms CPU, 0.25s total GPU, 0.27s total wall, 314x 
Pass: Batch: 0.802853ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.054860ms GPU, 2.070084ms CPU, 0.98s total GPU, 1.01s total wall, 476x 
Pass: Batch: 2.050085ms GPU, 0.98s total GPU, 0.98s total wall, 476x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.976436ms GPU, 1.991537ms CPU, 0.70s total GPU, 0.72s total wall, 352x 
Pass: Batch: 1.986737ms GPU, 0.70s total GPU, 0.70s total wall, 352x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.413939ms GPU, 1.429124ms CPU, 0.57s total GPU, 0.59s total wall, 400x 
Pass: Batch: 1.424095ms GPU, 0.57s total GPU, 0.57s total wall, 400x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.228825ms GPU, 7.243939ms CPU, 2.44s total GPU, 2.47s total wall, 338x 
Pass: Batch: 7.230961ms GPU, 2.44s total GPU, 2.44s total wall, 338x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.466320ms GPU, 3.481546ms CPU, 2.23s total GPU, 2.29s total wall, 644x 
Pass: Batch: 3.463017ms GPU, 2.23s total GPU, 2.23s total wall, 644x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.537874ms GPU, 3.553115ms CPU, 1.11s total GPU, 1.14s total wall, 314x 
Pass: Batch: 3.535435ms GPU, 1.11s total GPU, 1.11s total wall, 314x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.780922ms GPU, 3.796241ms CPU, 1.66s total GPU, 1.71s total wall, 440x 
Pass: Batch: 3.778979ms GPU, 1.66s total GPU, 1.66s total wall, 440x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.805780ms GPU, 5.821177ms CPU, 2.03s total GPU, 2.06s total wall, 350x 
Pass: Batch: 5.800779ms GPU, 2.03s total GPU, 2.03s total wall, 350x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.683344ms GPU, 1.698476ms CPU, 0.74s total GPU, 0.79s total wall, 442x 
Pass: Batch: 1.695964ms GPU, 0.75s total GPU, 0.75s total wall, 442x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.851593ms GPU, 1.866958ms CPU, 0.59s total GPU, 0.62s total wall, 316x 
Pass: Batch: 1.855670ms GPU, 0.59s total GPU, 0.59s total wall, 316x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.416819ms GPU, 3.431964ms CPU, 1.38s total GPU, 1.42s total wall, 404x 
Pass: Batch: 3.415050ms GPU, 1.38s total GPU, 1.38s total wall, 404x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.443562ms GPU, 4.458892ms CPU, 2.11s total GPU, 2.15s total wall, 474x 
Pass: Batch: 4.435212ms GPU, 2.10s total GPU, 2.10s total wall, 474x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.051708ms GPU, 4.067044ms CPU, 1.90s total GPU, 1.95s total wall, 470x 
Pass: Batch: 4.046295ms GPU, 1.90s total GPU, 1.90s total wall, 470x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.836845ms GPU, 9.852045ms CPU, 5.98s total GPU, 6.04s total wall, 608x 
Pass: Batch: 9.842799ms GPU, 5.98s total GPU, 5.98s total wall, 608x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.987824ms GPU, 7.003215ms CPU, 2.88s total GPU, 2.92s total wall, 412x 
Pass: Batch: 6.984060ms GPU, 2.88s total GPU, 2.88s total wall, 412x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.500347ms GPU, 8.515735ms CPU, 6.27s total GPU, 6.34s total wall, 738x 
Pass: Batch: 8.498397ms GPU, 6.27s total GPU, 6.27s total wall, 738x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.031567ms GPU, 10.047000ms CPU, 4.65s total GPU, 4.70s total wall, 464x 
Pass: Batch: 10.023654ms GPU, 4.65s total GPU, 4.65s total wall, 464x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.707825ms GPU, 2.723056ms CPU, 1.14s total GPU, 1.18s total wall, 422x 
Pass: Batch: 2.722974ms GPU, 1.15s total GPU, 1.15s total wall, 422x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.149658ms GPU, 3.165078ms CPU, 1.30s total GPU, 1.34s total wall, 412x 
Pass: Batch: 3.153420ms GPU, 1.30s total GPU, 1.30s total wall, 412x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.367798ms GPU, 10.383099ms CPU, 7.55s total GPU, 7.62s total wall, 728x 
Pass: Batch: 10.335079ms GPU, 7.52s total GPU, 7.52s total wall, 728x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.401867ms GPU, 4.416979ms CPU, 1.80s total GPU, 1.83s total wall, 408x 
Pass: Batch: 4.419624ms GPU, 1.80s total GPU, 1.80s total wall, 408x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.453459ms GPU, 6.468693ms CPU, 3.20s total GPU, 3.24s total wall, 496x 
Pass: Batch: 6.458434ms GPU, 3.20s total GPU, 3.20s total wall, 496x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.163922ms GPU, 10.179229ms CPU, 5.53s total GPU, 5.58s total wall, 544x 
Pass: Batch: 10.124811ms GPU, 5.51s total GPU, 5.51s total wall, 544x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.278204ms GPU, 4.293396ms CPU, 1.49s total GPU, 1.52s total wall, 348x 
Pass: Batch: 4.281017ms GPU, 1.49s total GPU, 1.49s total wall, 348x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.440860ms GPU, 4.456627ms CPU, 1.52s total GPU, 1.55s total wall, 342x 
Pass: Batch: 4.438327ms GPU, 1.52s total GPU, 1.52s total wall, 342x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.711605ms GPU, 4.726987ms CPU, 1.83s total GPU, 1.86s total wall, 388x 
Pass: Batch: 4.707837ms GPU, 1.83s total GPU, 1.83s total wall, 388x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.800101ms GPU, 8.815434ms CPU, 2.97s total GPU, 3.01s total wall, 338x 
Pass: Batch: 8.793058ms GPU, 2.97s total GPU, 2.97s total wall, 338x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Exact_Native produced non-finite output at lane 0
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.738539ms GPU, 1.753531ms CPU, 0.79s total GPU, 0.83s total wall, 452x 
Pass: Batch: 1.751774ms GPU, 0.79s total GPU, 0.79s total wall, 452x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.713813ms GPU, 2.729161ms CPU, 1.00s total GPU, 1.04s total wall, 370x 
Pass: Batch: 2.709050ms GPU, 1.00s total GPU, 1.00s total wall, 370x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.272530ms GPU, 7.287874ms CPU, 2.60s total GPU, 2.64s total wall, 358x 
Pass: Batch: 7.260074ms GPU, 2.60s total GPU, 2.60s total wall, 358x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.058548ms GPU, 7.072356ms CPU, 3.88s total GPU, 3.94s total wall, 550x 
Pass: Batch: 7.057767ms GPU, 3.88s total GPU, 3.88s total wall, 550x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.008464ms GPU, 7.022386ms CPU, 3.28s total GPU, 3.33s total wall, 468x 
Pass: Batch: 7.002335ms GPU, 3.28s total GPU, 3.28s total wall, 468x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.045993ms GPU, 14.061374ms CPU, 8.93s total GPU, 8.99s total wall, 636x 
Pass: Batch: 14.057205ms GPU, 8.94s total GPU, 8.94s total wall, 636x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.252417ms GPU, 8.267674ms CPU, 3.78s total GPU, 3.82s total wall, 458x 
Pass: Batch: 8.251354ms GPU, 3.78s total GPU, 3.78s total wall, 458x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.059779ms GPU, 15.075857ms CPU, 10.87s total GPU, 10.94s total wall, 722x 
Pass: Batch: 15.023399ms GPU, 10.85s total GPU, 10.85s total wall, 722x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.050374ms GPU, 12.065811ms CPU, 6.12s total GPU, 6.17s total wall, 508x 
Pass: Batch: 12.044064ms GPU, 6.12s total GPU, 6.12s total wall, 508x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.753329ms GPU, 2.768520ms CPU, 1.17s total GPU, 1.21s total wall, 426x 
Pass: Batch: 2.769910ms GPU, 1.18s total GPU, 1.18s total wall, 426x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.096580ms GPU, 3.111998ms CPU, 1.59s total GPU, 1.64s total wall, 512x 
Pass: Batch: 3.101844ms GPU, 1.59s total GPU, 1.59s total wall, 512x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.634154ms GPU, 10.649408ms CPU, 3.76s total GPU, 3.80s total wall, 354x 
Pass: Batch: 10.624416ms GPU, 3.76s total GPU, 3.76s total wall, 354x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.461024ms GPU, 8.476266ms CPU, 2.79s total GPU, 2.82s total wall, 330x 
Pass: Batch: 8.456158ms GPU, 2.79s total GPU, 2.79s total wall, 330x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.918517ms GPU, 9.933751ms CPU, 4.19s total GPU, 4.23s total wall, 422x 
Pass: Batch: 9.910223ms GPU, 4.18s total GPU, 4.18s total wall, 422x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 37.903870ms GPU, 37.919302ms CPU, 14.97s total GPU, 15.01s total wall, 395x 
Pass: Batch: 37.888424ms GPU, 14.97s total GPU, 14.97s total wall, 395x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.473784ms GPU, 3.488863ms CPU, 1.90s total GPU, 1.96s total wall, 548x 
Pass: Batch: 3.473997ms GPU, 1.90s total GPU, 1.90s total wall, 548x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.558016ms GPU, 3.573248ms CPU, 1.34s total GPU, 1.38s total wall, 378x 
Pass: Batch: 3.556244ms GPU, 1.34s total GPU, 1.34s total wall, 378x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.766514ms GPU, 3.781670ms CPU, 1.23s total GPU, 1.26s total wall, 326x 
Pass: Batch: 3.766781ms GPU, 1.23s total GPU, 1.23s total wall, 326x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.811484ms GPU, 5.827051ms CPU, 2.14s total GPU, 2.17s total wall, 368x 
Pass: Batch: 5.808487ms GPU, 2.14s total GPU, 2.14s total wall, 368x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.676520ms GPU, 1.691787ms CPU, 0.69s total GPU, 0.73s total wall, 414x 
Pass: Batch: 1.688729ms GPU, 0.70s total GPU, 0.70s total wall, 414x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.847513ms GPU, 1.862609ms CPU, 0.79s total GPU, 0.84s total wall, 430x 
Pass: Batch: 1.852411ms GPU, 0.80s total GPU, 0.80s total wall, 430x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.428055ms GPU, 3.443223ms CPU, 1.50s total GPU, 1.54s total wall, 438x 
Pass: Batch: 3.424242ms GPU, 1.50s total GPU, 1.50s total wall, 438x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.450599ms GPU, 4.465868ms CPU, 1.96s total GPU, 2.00s total wall, 440x 
Pass: Batch: 4.429142ms GPU, 1.95s total GPU, 1.95s total wall, 440x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.023086ms GPU, 4.038295ms CPU, 1.59s total GPU, 1.63s total wall, 396x 
Pass: Batch: 4.017956ms GPU, 1.59s total GPU, 1.59s total wall, 396x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.912461ms GPU, 9.927654ms CPU, 9.30s total GPU, 9.39s total wall, 938x 
Pass: Batch: 9.942042ms GPU, 9.33s total GPU, 9.33s total wall, 938x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.998133ms GPU, 7.013344ms CPU, 3.43s total GPU, 3.47s total wall, 490x 
Pass: Batch: 6.993540ms GPU, 3.43s total GPU, 3.43s total wall, 490x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.491729ms GPU, 8.506993ms CPU, 4.69s total GPU, 4.74s total wall, 552x 
Pass: Batch: 8.490292ms GPU, 4.69s total GPU, 4.69s total wall, 552x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.997197ms GPU, 10.012559ms CPU, 3.98s total GPU, 4.01s total wall, 398x 
Pass: Batch: 9.987618ms GPU, 3.98s total GPU, 3.98s total wall, 398x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.695151ms GPU, 2.710394ms CPU, 1.03s total GPU, 1.07s total wall, 384x 
Pass: Batch: 2.711139ms GPU, 1.04s total GPU, 1.04s total wall, 384x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.146295ms GPU, 3.161494ms CPU, 1.21s total GPU, 1.25s total wall, 386x 
Pass: Batch: 3.150071ms GPU, 1.22s total GPU, 1.22s total wall, 386x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.332348ms GPU, 10.347499ms CPU, 5.00s total GPU, 5.05s total wall, 484x 
Pass: Batch: 10.309414ms GPU, 4.99s total GPU, 4.99s total wall, 484x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.403125ms GPU, 4.418443ms CPU, 1.81s total GPU, 1.84s total wall, 410x 
Pass: Batch: 4.420668ms GPU, 1.81s total GPU, 1.81s total wall, 410x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.417404ms GPU, 6.432631ms CPU, 3.99s total GPU, 4.04s total wall, 622x 
Pass: Batch: 6.424953ms GPU, 4.00s total GPU, 4.00s total wall, 622x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.121403ms GPU, 10.136638ms CPU, 4.45s total GPU, 4.49s total wall, 440x 
Pass: Batch: 10.107452ms GPU, 4.45s total GPU, 4.45s total wall, 440x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.287204ms GPU, 4.301300ms CPU, 1.83s total GPU, 1.87s total wall, 426x 
Pass: Batch: 4.292851ms GPU, 1.83s total GPU, 1.83s total wall, 426x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.451542ms GPU, 4.465522ms CPU, 2.39s total GPU, 2.44s total wall, 536x 
Pass: Batch: 4.449576ms GPU, 2.38s total GPU, 2.38s total wall, 536x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.720508ms GPU, 4.734425ms CPU, 1.64s total GPU, 1.67s total wall, 348x 
Pass: Batch: 4.717159ms GPU, 1.64s total GPU, 1.64s total wall, 348x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.312591ms GPU, 9.327929ms CPU, 4.23s total GPU, 4.27s total wall, 454x 
Pass: Batch: 9.305366ms GPU, 4.22s total GPU, 4.22s total wall, 454x
Fail: Unexpected error: bench_math/log1p/Wide/uFP64_Exact produced non-finite output at lane 0
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.738316ms GPU, 1.753387ms CPU, 0.70s total GPU, 0.74s total wall, 402x 
Pass: Batch: 1.751203ms GPU, 0.70s total GPU, 0.70s total wall, 402x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.711594ms GPU, 2.726458ms CPU, 1.74s total GPU, 1.80s total wall, 642x 
Pass: Batch: 2.694922ms GPU, 1.73s total GPU, 1.73s total wall, 642x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.289124ms GPU, 7.304149ms CPU, 2.41s total GPU, 2.44s total wall, 330x 
Pass: Batch: 7.276913ms GPU, 2.40s total GPU, 2.40s total wall, 330x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.135429ms GPU, 7.150600ms CPU, 3.44s total GPU, 3.49s total wall, 482x 
Pass: Batch: 7.132168ms GPU, 3.44s total GPU, 3.44s total wall, 482x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.082830ms GPU, 7.097881ms CPU, 3.23s total GPU, 3.27s total wall, 456x 
Pass: Batch: 7.076907ms GPU, 3.23s total GPU, 3.23s total wall, 456x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.030015ms GPU, 14.045518ms CPU, 10.38s total GPU, 10.45s total wall, 740x 
Pass: Batch: 14.038270ms GPU, 10.39s total GPU, 10.39s total wall, 740x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.258754ms GPU, 8.273895ms CPU, 4.67s total GPU, 4.72s total wall, 566x 
Pass: Batch: 8.259501ms GPU, 4.67s total GPU, 4.67s total wall, 566x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.139037ms GPU, 15.154167ms CPU, 6.72s total GPU, 6.76s total wall, 444x 
Pass: Batch: 15.072775ms GPU, 6.69s total GPU, 6.69s total wall, 444x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.004719ms GPU, 12.020249ms CPU, 4.68s total GPU, 4.72s total wall, 390x 
Pass: Batch: 11.996972ms GPU, 4.68s total GPU, 4.68s total wall, 390x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.761109ms GPU, 2.776055ms CPU, 1.16s total GPU, 1.20s total wall, 420x 
Pass: Batch: 2.776942ms GPU, 1.17s total GPU, 1.17s total wall, 420x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.102732ms GPU, 3.117871ms CPU, 1.09s total GPU, 1.13s total wall, 352x 
Pass: Batch: 3.107773ms GPU, 1.09s total GPU, 1.09s total wall, 352x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.641847ms GPU, 10.656863ms CPU, 5.13s total GPU, 5.17s total wall, 482x 
Pass: Batch: 10.631124ms GPU, 5.12s total GPU, 5.12s total wall, 482x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.460924ms GPU, 8.476088ms CPU, 3.20s total GPU, 3.23s total wall, 378x 
Pass: Batch: 8.455296ms GPU, 3.20s total GPU, 3.20s total wall, 378x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.908183ms GPU, 9.923407ms CPU, 4.18s total GPU, 4.22s total wall, 422x 
Pass: Batch: 9.900813ms GPU, 4.18s total GPU, 4.18s total wall, 422x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 37.329331ms GPU, 37.344702ms CPU, 14.97s total GPU, 15.00s total wall, 401x 
Pass: Batch: 37.296557ms GPU, 14.96s total GPU, 14.96s total wall, 401x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.735905ms GPU, 4.750896ms CPU, 1.43s total GPU, 1.45s total wall, 302x 
Pass: Batch: 4.732735ms GPU, 1.43s total GPU, 1.43s total wall, 302x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.062192ms GPU, 5.077335ms CPU, 1.61s total GPU, 1.63s total wall, 318x 
Pass: Batch: 5.059481ms GPU, 1.61s total GPU, 1.61s total wall, 318x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.062266ms GPU, 5.077205ms CPU, 1.66s total GPU, 1.69s total wall, 328x 
Pass: Batch: 5.059537ms GPU, 1.66s total GPU, 1.66s total wall, 328x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.299026ms GPU, 8.313985ms CPU, 2.76s total GPU, 2.78s total wall, 332x 
Pass: Batch: 8.296180ms GPU, 2.75s total GPU, 2.75s total wall, 332x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.584774ms GPU, 2.599617ms CPU, 0.83s total GPU, 0.86s total wall, 322x 
Pass: Batch: 2.582086ms GPU, 0.83s total GPU, 0.83s total wall, 322x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.746571ms GPU, 2.761551ms CPU, 1.22s total GPU, 1.25s total wall, 444x 
Pass: Batch: 2.743840ms GPU, 1.22s total GPU, 1.22s total wall, 444x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.191123ms GPU, 3.206077ms CPU, 1.72s total GPU, 1.77s total wall, 540x 
Pass: Batch: 3.188180ms GPU, 1.72s total GPU, 1.72s total wall, 540x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.145365ms GPU, 3.159316ms CPU, 1.08s total GPU, 1.11s total wall, 344x 
Pass: Batch: 3.143418ms GPU, 1.08s total GPU, 1.08s total wall, 344x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.145877ms GPU, 3.159489ms CPU, 1.41s total GPU, 1.44s total wall, 448x 
Pass: Batch: 3.143488ms GPU, 1.41s total GPU, 1.41s total wall, 448x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.324321ms GPU, 4.338294ms CPU, 1.33s total GPU, 1.36s total wall, 308x 
Pass: Batch: 4.321882ms GPU, 1.33s total GPU, 1.33s total wall, 308x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.020659ms GPU, 4.034310ms CPU, 1.24s total GPU, 1.26s total wall, 308x 
Pass: Batch: 4.018339ms GPU, 1.24s total GPU, 1.24s total wall, 308x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.848708ms GPU, 5.862429ms CPU, 3.08s total GPU, 3.12s total wall, 526x 
Pass: Batch: 5.846684ms GPU, 3.08s total GPU, 3.08s total wall, 526x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.435253ms GPU, 13.448801ms CPU, 4.35s total GPU, 4.38s total wall, 324x 
Pass: Batch: 13.432241ms GPU, 4.35s total GPU, 4.35s total wall, 324x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.162584ms GPU, 2.176210ms CPU, 0.88s total GPU, 0.91s total wall, 406x 
Pass: Batch: 2.159871ms GPU, 0.88s total GPU, 0.88s total wall, 406x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.390043ms GPU, 2.403496ms CPU, 0.72s total GPU, 0.75s total wall, 302x 
Pass: Batch: 2.387541ms GPU, 0.72s total GPU, 0.72s total wall, 302x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.597506ms GPU, 1.611263ms CPU, 0.10s total GPU, 0.10s total wall, 62x 
Pass: Batch: 1.595401ms GPU, 0.52s total GPU, 0.52s total wall, 329x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.345216ms GPU, 3.358781ms CPU, 1.04s total GPU, 1.06s total wall, 310x 
Pass: Batch: 3.342864ms GPU, 1.04s total GPU, 1.04s total wall, 310x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.023630ms GPU, 6.037372ms CPU, 1.86s total GPU, 1.88s total wall, 308x 
Pass: Batch: 6.021087ms GPU, 1.85s total GPU, 1.85s total wall, 308x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.948369ms GPU, 9.961926ms CPU, 3.56s total GPU, 3.59s total wall, 358x 
Pass: Batch: 9.946332ms GPU, 3.56s total GPU, 3.56s total wall, 358x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 4.916357ms GPU, 4.929990ms CPU, 1.89s total GPU, 1.91s total wall, 384x 
Pass: Batch: 4.914059ms GPU, 1.89s total GPU, 1.89s total wall, 384x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236216ms GPU, 5.249801ms CPU, 2.01s total GPU, 2.04s total wall, 384x 
Pass: Batch: 5.233723ms GPU, 2.01s total GPU, 2.01s total wall, 384x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236321ms GPU, 5.250134ms CPU, 2.24s total GPU, 2.27s total wall, 428x 
Pass: Batch: 5.234085ms GPU, 2.24s total GPU, 2.24s total wall, 428x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 8.562851ms GPU, 8.576533ms CPU, 3.03s total GPU, 3.06s total wall, 354x 
Pass: Batch: 8.560322ms GPU, 3.03s total GPU, 3.03s total wall, 354x
Fail: Unexpected error: bench_math/log1p/Wide/Native_FP64 produced non-finite output at lane 0
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.753288ms GPU, 2.767169ms CPU, 0.85s total GPU, 0.87s total wall, 310x 
Pass: Batch: 2.750847ms GPU, 0.85s total GPU, 0.85s total wall, 310x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 2.914824ms GPU, 2.928350ms CPU, 1.08s total GPU, 1.11s total wall, 372x 
Pass: Batch: 2.912727ms GPU, 1.08s total GPU, 1.08s total wall, 372x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.687518ms GPU, 3.701228ms CPU, 1.12s total GPU, 1.14s total wall, 304x 
Pass: Batch: 3.684874ms GPU, 1.12s total GPU, 1.12s total wall, 304x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.352113ms GPU, 3.365648ms CPU, 1.03s total GPU, 1.05s total wall, 308x 
Pass: Batch: 3.349753ms GPU, 1.03s total GPU, 1.03s total wall, 308x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.351350ms GPU, 3.364969ms CPU, 1.43s total GPU, 1.46s total wall, 426x 
Pass: Batch: 3.349079ms GPU, 1.43s total GPU, 1.43s total wall, 426x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.626104ms GPU, 5.639729ms CPU, 1.81s total GPU, 1.83s total wall, 322x 
Pass: Batch: 5.624406ms GPU, 1.81s total GPU, 1.81s total wall, 322x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.792332ms GPU, 4.805994ms CPU, 1.56s total GPU, 1.58s total wall, 326x 
Pass: Batch: 4.790140ms GPU, 1.56s total GPU, 1.56s total wall, 326x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.026611ms GPU, 6.040314ms CPU, 2.19s total GPU, 2.22s total wall, 364x 
Pass: Batch: 6.024358ms GPU, 2.19s total GPU, 2.19s total wall, 364x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 13.608448ms GPU, 13.622333ms CPU, 4.63s total GPU, 4.65s total wall, 340x 
Pass: Batch: 13.604951ms GPU, 4.63s total GPU, 4.63s total wall, 340x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.338651ms GPU, 2.352193ms CPU, 0.77s total GPU, 0.79s total wall, 330x 
Pass: Batch: 2.336225ms GPU, 0.77s total GPU, 0.77s total wall, 330x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.561673ms GPU, 2.575304ms CPU, 1.03s total GPU, 1.06s total wall, 402x 
Pass: Batch: 2.559279ms GPU, 1.03s total GPU, 1.03s total wall, 402x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.457259ms GPU, 6.470852ms CPU, 2.01s total GPU, 2.04s total wall, 312x 
Pass: Batch: 6.454912ms GPU, 2.01s total GPU, 2.01s total wall, 312x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.516375ms GPU, 3.530259ms CPU, 1.14s total GPU, 1.16s total wall, 324x 
Pass: Batch: 3.513900ms GPU, 1.14s total GPU, 1.14s total wall, 324x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.206407ms GPU, 6.219949ms CPU, 1.94s total GPU, 1.96s total wall, 312x 
Pass: Batch: 6.204072ms GPU, 1.94s total GPU, 1.94s total wall, 312x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.121628ms GPU, 10.135377ms CPU, 3.85s total GPU, 3.87s total wall, 380x 
Pass: Batch: 10.119553ms GPU, 3.85s total GPU, 3.85s total wall, 380x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 1069547520 |    476x |   1.287 ms | 1.23% |   1.273 ms | 1.26% | 840.306G |    476x |   1.290 ms | rel 4.54e-15 |
|  CCCL_fp64emu_unp_mid | 1069547520 |    328x | 925.307 us | 0.21% | 910.963 us | 0.16% |   1.174T |    568x | 918.364 us | rel 4.54e-15 |
|     CCCL_fp64emu_high | 1069547520 |    342x |   1.994 ms | 0.11% |   1.979 ms | 0.08% | 540.437G |    342x |   1.985 ms |        0 ULP |
|      CCCL_fp64emu_mid | 1069547520 |    364x |   1.137 ms | 0.16% |   1.123 ms | 0.11% | 952.286G |    461x |   1.127 ms | rel 4.11e-15 |
|             BFP64_58b | 1069547520 |    100x |  55.079 us | 1.75% |  40.953 us | 0.15% |  26.116T |  36903x |  39.414 us |       finite |
|  uFP64_Exact_DualPipe |  802160640 |    482x | 460.357 us | 0.30% | 446.233 us | 0.16% |   1.798T |   1163x | 451.794 us |       finite |
|          Mesa_float64 | 1069547520 |    330x |   2.196 ms | 0.29% |   2.182 ms | 0.27% | 490.250G |    330x |   2.179 ms |        0 ULP |
|             SoftFloat | 1069547520 |    442x |   2.119 ms | 0.58% |   2.105 ms | 0.59% | 508.098G |    442x |   2.115 ms |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    454x | 882.214 us | 0.49% | 868.154 us | 0.17% |   1.232T |    596x | 875.340 us |        0 ULP |
|           uFP64_Exact | 1069547520 |    354x | 885.628 us | 0.17% | 871.924 us | 0.11% |   1.227T |    595x | 877.542 us |        0 ULP |
|        uFP64_DualPipe | 1069547520 |    300x | 392.627 us | 0.27% | 378.914 us | 0.10% |   2.823T |   1372x | 385.264 us |       finite |
|             uFP64_61b | 1069547520 |    408x | 498.406 us | 0.37% | 484.428 us | 0.21% |   2.208T |   1068x | 490.090 us | rel 4.54e-15 |
|              TF72_72b | 1069547520 |    374x | 977.118 us | 0.81% | 963.173 us | 0.80% |   1.110T |    542x | 970.034 us | rel 4.54e-15 |
|      CCCL_fp32mp2_mid | 1069547520 |    370x | 254.104 us | 2.77% | 239.914 us | 2.81% |   4.458T |   2173x | 235.758 us | rel 8.22e-15 |
|              DF64_48b | 1069547520 |    408x | 442.261 us | 0.37% | 428.464 us | 0.26% |   2.496T |   1213x | 434.311 us | rel 2.57e-14 |
|           Native_FP64 | 1069547520 |    272x |   1.332 ms | 2.48% |   1.318 ms | 2.48% | 811.209G |    401x |   1.306 ms |        0 ULP |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 1069547520 |    516x | 884.958 us | 1.33% | 870.785 us | 1.06% |   1.228T |    588x | 885.083 us | rel 1.33e-15 |
|  CCCL_fp64emu_unp_mid | 1069547520 |     10x | 472.891 us | 0.23% | 458.752 us | 0.00% |   2.331T |   1098x | 456.946 us | rel 1.78e-15 |
|     CCCL_fp64emu_high | 1069547520 |    304x |   1.894 ms | 0.32% |   1.880 ms | 0.11% | 568.942G |    304x |   1.887 ms |        0 ULP |
|      CCCL_fp64emu_mid | 1069547520 |     26x | 785.888 us | 0.18% | 772.254 us | 0.07% |   1.385T |    669x | 771.132 us | rel 3.09e-14 |
|        BFP64_DualPipe | 1604321280 |     22x | 396.843 us | 0.31% | 383.069 us | 0.11% |   4.188T |   1355x | 376.335 us |       finite |
|             BFP64_58b | 1069547520 |    158x | 329.607 us | 0.55% | 315.742 us | 0.25% |   3.387T |   1626x | 316.737 us |       finite |
|  uFP64_Exact_DualPipe |  802160640 |    480x | 405.971 us | 0.40% | 392.195 us | 0.26% |   2.045T |   1280x | 398.075 us |       finite |
|          Mesa_float64 | 1069547520 |    326x |   2.023 ms | 0.26% |   2.010 ms | 0.25% | 532.195G |    326x |   2.009 ms |        0 ULP |
|             SoftFloat | 1069547520 |    352x |   1.944 ms | 0.15% |   1.930 ms | 0.13% | 554.066G |    352x |   1.937 ms |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    328x | 794.461 us | 0.24% | 780.696 us | 0.16% |   1.370T |    664x | 786.242 us |        0 ULP |
|           uFP64_Exact | 1069547520 |    388x | 797.552 us | 0.23% | 783.641 us | 0.16% |   1.365T |    661x | 788.903 us |        0 ULP |
|        uFP64_DualPipe | 1069547520 |    504x | 362.626 us | 0.43% | 349.094 us | 0.35% |   3.064T |   1498x | 346.046 us |       finite |
|             uFP64_61b | 1069547520 |     10x | 374.310 us | 0.29% | 360.448 us | 0.00% |   2.967T |   1437x | 362.097 us | rel 2.22e-15 |
|         TF64_DualPipe |  701890560 |    312x | 290.618 us | 0.56% | 276.961 us | 0.33% |   2.534T |   1864x | 284.380 us |       finite |
|         TF64_Anchored | 1069547520 |    402x | 543.758 us | 0.77% | 530.086 us | 0.77% |   2.018T |    981x | 537.904 us | rel 1.33e-15 |
|              TF72_72b | 1069547520 |    336x |   1.110 ms | 0.78% |   1.096 ms | 0.77% | 975.673G |    477x |   1.098 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 1069547520 |    422x | 193.007 us | 2.80% | 179.244 us | 2.67% |   5.967T |   2956x | 177.124 us | rel 1.18e-13 |
|              DF64_48b | 1069547520 |    464x | 174.310 us | 0.80% | 160.724 us | 0.64% |   6.655T |   3217x | 160.699 us | rel 1.16e-13 |
|           Native_FP64 | 1069547520 |    280x |   1.324 ms | 0.52% |   1.311 ms | 0.41% | 816.101G |    401x |   1.306 ms |        0 ULP |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high_fma | 1069547520 |    394x |   3.161 ms | 1.26% |   3.147 ms | 1.26% | 339.817G |    394x |   3.177 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    310x |   3.188 ms | 0.10% |   3.174 ms | 0.09% | 336.970G |    310x |   3.180 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    338x |   1.354 ms | 0.12% |   1.341 ms | 0.09% | 797.746G |    389x |   1.347 ms | rel 8.68e-16 |
|     CCCL_fp64emu_high_fma | 1069547520 |    344x |   4.229 ms | 0.08% |   4.215 ms | 0.07% | 253.736G |    344x |   4.221 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad | 1069547520 |    464x |   2.433 ms | 0.08% |   2.419 ms | 0.07% | 442.203G |    464x |   2.424 ms | rel 6.51e-16 |
|     TriPipe_TC_BFP_Native | 2673868800 |    530x | 425.811 us | 0.59% | 412.163 us | 0.55% |   6.487T |   1271x | 406.755 us |       finite |
|           Ozaki2_DualPipe | 2197585920 |     10x |  89.610 us | 1.38% |  75.776 us | 0.00% |  29.001T |  20523x |  72.703 us |       finite |
|             Ozaki2_CRT_S8 | 4278190080 |     10x | 159.984 us | 1.26% | 145.408 us | 0.00% |  29.422T |   3594x | 142.430 us |       finite |
|            TC_FP64_MMA_S8 | 1069547520 |     10x | 159.899 us | 0.64% | 145.408 us | 0.00% |   7.355T |   3584x | 140.659 us |       finite |
|            BFP64_DualPipe | 2406481920 |    370x | 492.942 us | 0.47% | 479.369 us | 0.39% |   5.020T |   1085x | 482.905 us |       finite |
|        BFP64_SplitAcc_58b | 1069547520 |    458x | 253.845 us | 0.60% | 240.162 us | 0.40% |   4.453T |   6252x | 236.113 us |       finite |
|      uFP64_Exact_DualPipe | 1069547520 |    304x | 741.952 us | 0.20% | 728.259 us | 0.14% |   1.469T |    709x | 734.701 us |       finite |
|                 SoftFloat | 1069547520 |    318x |   3.500 ms | 0.15% |   3.487 ms | 0.15% | 306.763G |    318x |   3.488 ms |        0 ULP |
|        uFP64_Exact_Native | 1069547520 |    384x |   1.275 ms | 0.25% |   1.261 ms | 0.24% | 847.858G |    413x |   1.270 ms |        0 ULP |
|               uFP64_Exact | 1069547520 |    360x |   1.268 ms | 0.12% |   1.254 ms | 0.10% | 852.685G |    415x |   1.261 ms |        0 ULP |
|            uFP64_DualPipe | 1336934400 |    326x | 746.408 us | 0.18% | 732.646 us | 0.13% |   1.825T |    708x | 738.900 us |       finite |
|                 uFP64_61b | 1069547520 |    428x | 872.041 us | 0.16% | 858.349 us | 0.09% |   1.246T |    603x | 864.123 us | rel 1.08e-15 |
|          TF72_Kouya26_72b | 1069547520 |    348x |   1.614 ms | 0.30% |   1.600 ms | 0.28% | 668.506G |    348x |   1.623 ms | rel 8.68e-16 |
|          CCCL_fp32mp2_low | 1069547520 |    344x | 310.535 us | 4.85% | 296.512 us | 4.94% |   3.607T |   1816x | 294.543 us | rel 4.06e-13 |
|          CCCL_fp32mp2_mid | 1069547520 |    440x | 340.967 us | 2.39% | 327.271 us | 2.49% |   3.268T |   1652x | 329.161 us | rel 6.01e-14 |
|             DF64_Lazy_48b | 1069547520 |    460x | 226.305 us | 0.87% | 212.523 us | 0.78% |   5.033T |   2428x | 216.668 us | rel 1.15e-04 |
|              DF64_Opt_48b | 1069547520 |    462x | 360.071 us | 1.90% | 346.438 us | 1.96% |   3.087T |   1503x | 349.249 us | rel 8.89e-14 |
|          DF64_Kouya26_48b | 1069547520 |    414x | 387.065 us | 1.23% | 373.326 us | 1.26% |   2.865T |   1393x | 377.648 us | rel 6.59e-14 |
|               Native_FP64 | 1069547520 |    304x |   1.330 ms | 2.04% |   1.316 ms | 2.06% | 812.625G |    401x |   1.307 ms |        0 ULP |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div | CCCL_fp64emu_unp_mid | 267386880 |    466x |   1.033 ms | 0.97% |   1.019 ms | 0.98% | 262.425G |    505x |   1.033 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    320x | 953.537 us | 0.26% | 939.723 us | 0.22% | 284.538G |    554x | 940.010 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    316x |   1.868 ms | 0.12% |   1.854 ms | 0.10% | 144.236G |    316x |   1.857 ms | rel 1.76e-16 |
|   div |    CCCL_fp64emu_high | 267386880 |    312x |   1.181 ms | 0.25% |   1.167 ms | 0.23% | 229.067G |    444x |   1.173 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 267386880 |    366x |   1.051 ms | 0.17% |   1.037 ms | 0.14% | 257.793G |    503x |   1.039 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    330x |   2.201 ms | 0.19% |   2.188 ms | 0.18% | 122.230G |    330x |   2.193 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 158760960 |    118x | 288.050 us | 0.40% | 274.620 us | 0.23% | 578.112G |   1892x | 280.892 us |       finite |
|  sqrt |         Mesa_float64 | 267386880 |    404x |   1.428 ms | 0.98% |   1.414 ms | 0.98% | 189.048G |    404x |   1.431 ms |        0 ULP |
|   div |            SoftFloat | 267386880 |    376x |   1.094 ms | 0.28% |   1.080 ms | 0.25% | 247.558G |    483x |   1.081 ms |        0 ULP |
|  sqrt |            SoftFloat | 267386880 |    392x | 795.984 us | 0.78% | 782.174 us | 0.24% | 341.851G |    658x | 784.532 us |        0 ULP |
|   div |   uFP64_Exact_Native | 267386880 |    380x | 512.236 us | 0.30% | 498.471 us | 0.20% | 536.414G |   1042x | 504.354 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 267386880 |    406x | 380.800 us | 0.42% | 367.105 us | 0.30% | 728.367G |   1415x | 372.629 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 267386880 |    188x | 280.434 us | 0.49% | 266.634 us | 0.31% |   1.003T |   1940x | 269.077 us |        0 ULP |
|   div |          uFP64_Exact | 267386880 |    468x | 514.557 us | 0.31% | 500.964 us | 0.21% | 533.745G |   1036x | 506.831 us |        0 ULP |
|  sqrt |          uFP64_Exact | 267386880 |    314x | 380.990 us | 0.39% | 367.316 us | 0.29% | 727.947G |   1415x | 372.925 us |        0 ULP |
| rsqrt |          uFP64_Exact | 267386880 |    186x | 280.710 us | 0.62% | 266.777 us | 0.35% |   1.002T |   1923x | 269.150 us |        0 ULP |
|   div |       uFP64_DualPipe | 150405120 |    316x | 210.380 us | 0.60% | 196.555 us | 0.20% | 765.205G |   2646x | 201.655 us |       finite |
|   div |      uFP64_Cubic_60b | 267386880 |    416x | 385.386 us | 0.46% | 371.747 us | 0.34% | 719.271G |   1392x | 377.917 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 267386880 |     60x | 285.962 us | 0.43% | 272.523 us | 0.23% | 981.153G |   1895x | 276.504 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 267386880 |    320x | 268.110 us | 0.50% | 254.604 us | 0.39% |   1.050T |   2025x | 258.628 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 267386880 |    306x | 105.546 us | 0.67% |  92.173 us | 0.02% |   2.901T |   5594x |  96.590 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    376x | 218.778 us | 3.44% | 205.085 us | 3.70% |   1.304T |   2588x | 200.705 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |     30x | 210.488 us | 0.70% | 196.882 us | 0.45% |   1.358T |   2610x | 198.374 us | rel 3.70e-15 |
|   div |         DF64_Opt_48b | 267386880 |    566x | 105.762 us | 0.90% |  92.175 us | 0.10% |   2.901T |   5487x |  96.535 us | rel 1.19e-13 |
|   div |          Native_FP64 | 267386880 |    284x |   2.463 ms | 1.29% |   2.449 ms | 1.29% | 109.178G |    284x |   2.441 ms |        0 ULP |
|  sqrt |          Native_FP64 | 267386880 |    402x |   2.466 ms | 0.05% |   2.452 ms | 0.04% | 109.027G |    402x |   2.450 ms |        0 ULP |
| rsqrt |          Native_FP64 | 267386880 |    406x |   1.596 ms | 0.08% |   1.583 ms | 0.06% | 168.953G |    406x |   1.580 ms |        0 ULP |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |         uFP64_Fast | 133693440 |    536x |   1.263 ms | 1.52% |   1.250 ms | 1.54% | 106.987G |    536x |   1.272 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 133693440 |    348x |   1.262 ms | 0.33% |   1.248 ms | 0.32% | 107.083G |    415x |   1.257 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 133693440 |    354x |   1.308 ms | 0.28% |   1.293 ms | 0.27% | 103.381G |    402x |   1.300 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 133693440 |    360x |   1.340 ms | 0.28% |   1.325 ms | 0.27% | 100.906G |    393x |   1.332 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 133693440 |    370x |   1.257 ms | 0.48% |   1.242 ms | 0.43% | 107.628G |    416x |   1.252 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 133693440 |    310x |   1.260 ms | 0.23% |   1.245 ms | 0.20% | 107.359G |    417x |   1.251 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 133693440 |    326x |   1.285 ms | 0.53% |   1.269 ms | 0.22% | 105.337G |    410x |   1.276 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 133693440 |    356x | 988.464 us | 0.26% | 973.340 us | 0.22% | 137.355G |    532x | 980.724 us | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 133693440 |    338x | 983.025 us | 0.24% | 968.071 us | 0.21% | 138.103G |    529x | 974.786 us | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 133693440 |    346x |   1.614 ms | 0.20% |   1.598 ms | 0.19% |  83.638G |    346x |   1.606 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 133693440 |    312x |   2.510 ms | 0.11% |   2.495 ms | 0.10% |  53.590G |    312x |   2.497 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 133693440 |    348x |   2.009 ms | 0.27% |   1.994 ms | 0.27% |  67.063G |    348x |   2.004 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 133693440 |    306x |   3.796 ms | 0.32% |   3.781 ms | 0.32% |  35.355G |    306x |   3.789 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 133693440 |    474x | 833.821 us | 0.59% | 818.704 us | 0.58% | 163.299G |    628x | 830.531 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 133693440 |    336x | 822.967 us | 0.24% | 808.034 us | 0.17% | 165.455G |    641x | 811.960 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 133693440 |    356x | 752.714 us | 0.26% | 737.757 us | 0.18% | 181.216G |    701x | 744.794 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 133693440 |    344x | 763.491 us | 0.24% | 748.555 us | 0.20% | 178.602G |    691x | 755.447 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 133693440 |    340x |   1.326 ms | 0.19% |   1.311 ms | 0.17% | 101.963G |    397x |   1.317 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 133693440 |    358x |   1.516 ms | 0.45% |   1.501 ms | 0.45% |  89.080G |    358x |   1.511 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 133693440 |    418x |   1.392 ms | 0.73% |   1.377 ms | 0.72% |  97.121G |    418x |   1.382 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 133693440 |    360x |   1.383 ms | 0.51% |   1.368 ms | 0.50% |  97.764G |    381x |   1.371 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 133693440 |    376x |   1.429 ms | 0.65% |   1.414 ms | 0.66% |  94.521G |    376x |   1.418 ms | rel 2.22e-14 |                - |
|   exp |   Wide |         uFP64_Fast | 133693440 |    378x |   1.345 ms | 0.45% |   1.330 ms | 0.45% | 100.491G |    389x |   1.337 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 133693440 |    316x |   1.350 ms | 0.23% |   1.335 ms | 0.20% | 100.136G |    389x |   1.338 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 133693440 |    430x |   2.228 ms | 0.46% |   2.213 ms | 0.46% |  60.423G |    430x |   2.211 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 133693440 |    328x |   2.877 ms | 0.28% |   2.862 ms | 0.28% |  46.709G |    328x |   2.866 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 133693440 |    312x |   2.839 ms | 0.13% |   2.824 ms | 0.12% |  47.350G |    312x |   2.824 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 133693440 |    324x |   3.299 ms | 0.15% |   3.284 ms | 0.15% |  40.715G |    324x |   3.286 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 133693440 |    310x |   2.341 ms | 0.21% |   2.326 ms | 0.20% |  57.471G |    310x |   2.328 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 133693440 |    356x |   2.887 ms | 0.39% |   2.872 ms | 0.39% |  46.557G |    356x |   2.875 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 133693440 |    316x |   4.084 ms | 0.20% |   4.069 ms | 0.20% |  32.858G |    316x |   4.076 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 133693440 |     10x | 867.321 us | 0.09% | 851.968 us | 0.00% | 156.923G |    606x | 866.245 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 133693440 |    314x | 815.091 us | 0.27% | 800.180 us | 0.22% | 167.079G |    644x | 802.853 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 133693440 |    476x |   2.070 ms | 0.74% |   2.055 ms | 0.74% |  65.062G |    476x |   2.050 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 133693440 |    352x |   1.992 ms | 0.83% |   1.976 ms | 0.83% |  67.644G |    352x |   1.987 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 133693440 |    400x |   1.429 ms | 0.81% |   1.414 ms | 0.81% |  94.554G |    400x |   1.424 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 133693440 |    338x |   7.244 ms | 0.17% |   7.229 ms | 0.17% |  18.494G |    338x |   7.231 ms | rel 3.59e-16 |                - |
|   log | Narrow | uFP64_Exact_Native | 133693440 |    644x |   3.482 ms | 0.10% |   3.466 ms | 0.10% |  38.569G |    644x |   3.463 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow | uFP64_Exact_Native | 133693440 |    314x |   3.553 ms | 0.21% |   3.538 ms | 0.21% |  37.789G |    314x |   3.535 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow | uFP64_Exact_Native | 133693440 |    440x |   3.796 ms | 0.09% |   3.781 ms | 0.09% |  35.360G |    440x |   3.779 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow | uFP64_Exact_Native | 133693440 |    350x |   5.821 ms | 0.17% |   5.806 ms | 0.17% |  23.028G |    350x |   5.801 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow | uFP64_Exact_Native | 133693440 |    442x |   1.698 ms | 0.72% |   1.683 ms | 0.72% |  79.421G |    442x |   1.696 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow | uFP64_Exact_Native | 133693440 |    316x |   1.867 ms | 0.42% |   1.852 ms | 0.42% |  72.205G |    316x |   1.856 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow | uFP64_Exact_Native | 133693440 |    404x |   3.432 ms | 0.35% |   3.417 ms | 0.35% |  39.128G |    404x |   3.415 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow | uFP64_Exact_Native | 133693440 |    474x |   4.459 ms | 0.37% |   4.444 ms | 0.37% |  30.087G |    474x |   4.435 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow | uFP64_Exact_Native | 133693440 |    470x |   4.067 ms | 0.43% |   4.052 ms | 0.43% |  32.997G |    470x |   4.046 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow | uFP64_Exact_Native | 133693440 |    608x |   9.852 ms | 0.51% |   9.837 ms | 0.52% |  13.591G |    608x |   9.843 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow | uFP64_Exact_Native | 133693440 |    412x |   7.003 ms | 0.27% |   6.988 ms | 0.27% |  19.132G |    412x |   6.984 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow | uFP64_Exact_Native | 133693440 |    738x |   8.516 ms | 0.32% |   8.500 ms | 0.32% |  15.728G |    738x |   8.498 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow | uFP64_Exact_Native | 133693440 |    464x |  10.047 ms | 0.20% |  10.032 ms | 0.20% |  13.327G |    464x |  10.024 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow | uFP64_Exact_Native | 133693440 |    422x |   2.723 ms | 0.61% |   2.708 ms | 0.61% |  49.373G |    422x |   2.723 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow | uFP64_Exact_Native | 133693440 |    412x |   3.165 ms | 0.18% |   3.150 ms | 0.17% |  42.447G |    412x |   3.153 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow | uFP64_Exact_Native | 133693440 |    728x |  10.383 ms | 0.30% |  10.368 ms | 0.30% |  12.895G |    728x |  10.335 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow | uFP64_Exact_Native | 133693440 |    408x |   4.417 ms | 0.63% |   4.402 ms | 0.63% |  30.372G |    408x |   4.420 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow | uFP64_Exact_Native | 133693440 |    496x |   6.469 ms | 0.31% |   6.453 ms | 0.31% |  20.717G |    496x |   6.458 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow | uFP64_Exact_Native | 133693440 |    544x |  10.179 ms | 0.51% |  10.164 ms | 0.51% |  13.154G |    544x |  10.125 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide | uFP64_Exact_Native | 133693440 |    348x |   4.293 ms | 0.36% |   4.278 ms | 0.36% |  31.250G |    348x |   4.281 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide | uFP64_Exact_Native | 133693440 |    342x |   4.457 ms | 0.23% |   4.441 ms | 0.08% |  30.105G |    342x |   4.438 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide | uFP64_Exact_Native | 133693440 |    388x |   4.727 ms | 0.09% |   4.712 ms | 0.09% |  28.375G |    388x |   4.708 ms | rel 2.68e-14 |   0.0010% (1354) |
|   exp |   Wide | uFP64_Exact_Native | 133693440 |    452x |   1.754 ms | 0.69% |   1.739 ms | 0.69% |  76.900G |    452x |   1.752 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide | uFP64_Exact_Native | 133693440 |    370x |   2.729 ms | 0.08% |   2.714 ms | 0.07% |  49.264G |    370x |   2.709 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide | uFP64_Exact_Native | 133693440 |    358x |   7.288 ms | 0.15% |   7.273 ms | 0.15% |  18.383G |    358x |   7.260 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide | uFP64_Exact_Native | 133693440 |    550x |   7.072 ms | 0.36% |   7.059 ms | 0.36% |  18.941G |    550x |   7.058 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide | uFP64_Exact_Native | 133693440 |    468x |   7.022 ms | 0.33% |   7.008 ms | 0.33% |  19.076G |    468x |   7.002 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide | uFP64_Exact_Native | 133693440 |    636x |  14.061 ms | 0.29% |  14.046 ms | 0.29% |   9.518G |    636x |  14.057 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide | uFP64_Exact_Native | 133693440 |    458x |   8.268 ms | 0.32% |   8.252 ms | 0.32% |  16.201G |    458x |   8.251 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide | uFP64_Exact_Native | 133693440 |    722x |  15.076 ms | 0.31% |  15.060 ms | 0.27% |   8.878G |    722x |  15.023 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide | uFP64_Exact_Native | 133693440 |    508x |  12.066 ms | 0.10% |  12.050 ms | 0.10% |  11.095G |    508x |  12.044 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide | uFP64_Exact_Native | 133693440 |    426x |   2.769 ms | 0.69% |   2.753 ms | 0.69% |  48.557G |    426x |   2.770 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide | uFP64_Exact_Native | 133693440 |    512x |   3.112 ms | 0.18% |   3.097 ms | 0.18% |  43.175G |    512x |   3.102 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide | uFP64_Exact_Native | 133693440 |    354x |  10.649 ms | 0.22% |  10.634 ms | 0.22% |  12.572G |    354x |  10.624 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide | uFP64_Exact_Native | 133693440 |    330x |   8.476 ms | 0.05% |   8.461 ms | 0.04% |  15.801G |    330x |   8.456 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide | uFP64_Exact_Native | 133693440 |    422x |   9.934 ms | 0.13% |   9.919 ms | 0.13% |  13.479G |    422x |   9.910 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide | uFP64_Exact_Native | 133693440 |    395x |  37.919 ms | 0.22% |  37.904 ms | 0.22% |   3.527G |    395x |  37.888 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow |        uFP64_Exact | 133693440 |    548x |   3.489 ms | 0.24% |   3.474 ms | 0.24% |  38.486G |    548x |   3.474 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow |        uFP64_Exact | 133693440 |    378x |   3.573 ms | 0.11% |   3.558 ms | 0.12% |  37.575G |    378x |   3.556 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow |        uFP64_Exact | 133693440 |    326x |   3.782 ms | 0.11% |   3.767 ms | 0.11% |  35.495G |    326x |   3.767 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow |        uFP64_Exact | 133693440 |    368x |   5.827 ms | 0.20% |   5.811 ms | 0.15% |  23.005G |    368x |   5.808 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow |        uFP64_Exact | 133693440 |    414x |   1.692 ms | 0.62% |   1.677 ms | 0.62% |  79.745G |    414x |   1.689 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow |        uFP64_Exact | 133693440 |    430x |   1.863 ms | 0.46% |   1.848 ms | 0.46% |  72.364G |    430x |   1.852 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow |        uFP64_Exact | 133693440 |    438x |   3.443 ms | 0.38% |   3.428 ms | 0.38% |  39.000G |    438x |   3.424 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow |        uFP64_Exact | 133693440 |    440x |   4.466 ms | 0.37% |   4.451 ms | 0.37% |  30.039G |    440x |   4.429 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow |        uFP64_Exact | 133693440 |    396x |   4.038 ms | 0.45% |   4.023 ms | 0.45% |  33.232G |    396x |   4.018 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow |        uFP64_Exact | 133693440 |    938x |   9.928 ms | 0.60% |   9.912 ms | 0.60% |  13.487G |    938x |   9.942 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow |        uFP64_Exact | 133693440 |    490x |   7.013 ms | 0.28% |   6.998 ms | 0.28% |  19.104G |    490x |   6.994 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow |        uFP64_Exact | 133693440 |    552x |   8.507 ms | 0.32% |   8.492 ms | 0.32% |  15.744G |    552x |   8.490 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow |        uFP64_Exact | 133693440 |    398x |  10.013 ms | 0.24% |   9.997 ms | 0.24% |  13.373G |    398x |   9.988 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow |        uFP64_Exact | 133693440 |    384x |   2.710 ms | 0.65% |   2.695 ms | 0.66% |  49.605G |    384x |   2.711 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow |        uFP64_Exact | 133693440 |    386x |   3.161 ms | 0.17% |   3.146 ms | 0.17% |  42.492G |    386x |   3.150 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow |        uFP64_Exact | 133693440 |    484x |  10.347 ms | 0.29% |  10.332 ms | 0.29% |  12.939G |    484x |  10.309 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow |        uFP64_Exact | 133693440 |    410x |   4.418 ms | 0.69% |   4.403 ms | 0.69% |  30.363G |    410x |   4.421 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow |        uFP64_Exact | 133693440 |    622x |   6.433 ms | 0.31% |   6.417 ms | 0.31% |  20.833G |    622x |   6.425 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow |        uFP64_Exact | 133693440 |    440x |  10.137 ms | 0.31% |  10.121 ms | 0.31% |  13.209G |    440x |  10.107 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide |        uFP64_Exact | 133693440 |    426x |   4.301 ms | 0.42% |   4.287 ms | 0.42% |  31.184G |    426x |   4.293 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide |        uFP64_Exact | 133693440 |    536x |   4.466 ms | 0.12% |   4.452 ms | 0.08% |  30.033G |    536x |   4.450 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide |        uFP64_Exact | 133693440 |    348x |   4.734 ms | 0.10% |   4.721 ms | 0.09% |  28.322G |    348x |   4.717 ms | rel 2.68e-14 |   0.0010% (1354) |
|   exp |   Wide |        uFP64_Exact | 133693440 |    402x |   1.753 ms | 0.70% |   1.738 ms | 0.71% |  76.910G |    402x |   1.751 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide |        uFP64_Exact | 133693440 |    642x |   2.726 ms | 0.52% |   2.712 ms | 0.53% |  49.304G |    642x |   2.695 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide |        uFP64_Exact | 133693440 |    330x |   7.304 ms | 0.11% |   7.289 ms | 0.11% |  18.341G |    330x |   7.277 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide |        uFP64_Exact | 133693440 |    482x |   7.151 ms | 0.37% |   7.135 ms | 0.37% |  18.737G |    482x |   7.132 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide |        uFP64_Exact | 133693440 |    456x |   7.098 ms | 0.32% |   7.083 ms | 0.32% |  18.876G |    456x |   7.077 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide |        uFP64_Exact | 133693440 |    740x |  14.046 ms | 0.30% |  14.030 ms | 0.30% |   9.529G |    740x |  14.038 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide |        uFP64_Exact | 133693440 |    566x |   8.274 ms | 0.29% |   8.259 ms | 0.29% |  16.188G |    566x |   8.260 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide |        uFP64_Exact | 133693440 |    444x |  15.154 ms | 0.15% |  15.139 ms | 0.15% |   8.831G |    444x |  15.073 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide |        uFP64_Exact | 133693440 |    390x |  12.020 ms | 0.12% |  12.005 ms | 0.09% |  11.137G |    390x |  11.997 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide |        uFP64_Exact | 133693440 |    420x |   2.776 ms | 0.69% |   2.761 ms | 0.69% |  48.420G |    420x |   2.777 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide |        uFP64_Exact | 133693440 |    352x |   3.118 ms | 0.19% |   3.103 ms | 0.19% |  43.089G |    352x |   3.108 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide |        uFP64_Exact | 133693440 |    482x |  10.657 ms | 0.20% |  10.642 ms | 0.20% |  12.563G |    482x |  10.631 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide |        uFP64_Exact | 133693440 |    378x |   8.476 ms | 0.04% |   8.461 ms | 0.04% |  15.801G |    378x |   8.455 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide |        uFP64_Exact | 133693440 |    422x |   9.923 ms | 0.13% |   9.908 ms | 0.13% |  13.493G |    422x |   9.901 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide |        uFP64_Exact | 133693440 |    401x |  37.345 ms | 0.23% |  37.329 ms | 0.23% |   3.581G |    401x |  37.297 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow |        Native_FP64 | 133693440 |    302x |   4.751 ms | 0.07% |   4.736 ms | 0.06% |  28.230G |    302x |   4.733 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 133693440 |    318x |   5.077 ms | 0.03% |   5.062 ms | 0.02% |  26.410G |    318x |   5.059 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 133693440 |    328x |   5.077 ms | 0.03% |   5.062 ms | 0.02% |  26.410G |    328x |   5.060 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 133693440 |    332x |   8.314 ms | 0.02% |   8.299 ms | 0.02% |  16.110G |    332x |   8.296 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 133693440 |    322x |   2.600 ms | 0.05% |   2.585 ms | 0.03% |  51.723G |    322x |   2.582 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 133693440 |    444x |   2.762 ms | 0.05% |   2.747 ms | 0.03% |  48.676G |    444x |   2.744 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 133693440 |    540x |   3.206 ms | 0.04% |   3.191 ms | 0.02% |  41.895G |    540x |   3.188 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 133693440 |    344x |   3.159 ms | 0.05% |   3.145 ms | 0.03% |  42.505G |    344x |   3.143 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 133693440 |    448x |   3.159 ms | 0.04% |   3.146 ms | 0.03% |  42.498G |    448x |   3.143 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 133693440 |    308x |   4.338 ms | 0.03% |   4.324 ms | 0.01% |  30.917G |    308x |   4.322 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 133693440 |    308x |   4.034 ms | 0.03% |   4.021 ms | 0.02% |  33.252G |    308x |   4.018 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 133693440 |    526x |   5.862 ms | 0.02% |   5.849 ms | 0.02% |  22.859G |    526x |   5.847 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 133693440 |    324x |  13.449 ms | 0.01% |  13.435 ms | 0.01% |   9.951G |    324x |  13.432 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 133693440 |    406x |   2.176 ms | 0.05% |   2.163 ms | 0.03% |  61.821G |    406x |   2.160 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 133693440 |    302x |   2.403 ms | 0.05% |   2.390 ms | 0.03% |  55.938G |    302x |   2.388 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 133693440 |     62x |   1.611 ms | 0.07% |   1.598 ms | 0.02% |  83.689G |    329x |   1.595 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 133693440 |    310x |   3.359 ms | 0.04% |   3.345 ms | 0.03% |  39.966G |    310x |   3.343 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 133693440 |    308x |   6.037 ms | 0.03% |   6.024 ms | 0.02% |  22.195G |    308x |   6.021 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 133693440 |    358x |   9.962 ms | 0.01% |   9.948 ms | 0.01% |  13.439G |    358x |   9.946 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 133693440 |    384x |   4.930 ms | 0.03% |   4.916 ms | 0.02% |  27.194G |    384x |   4.914 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 133693440 |    384x |   5.250 ms | 0.03% |   5.236 ms | 0.02% |  25.532G |    384x |   5.234 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 133693440 |    428x |   5.250 ms | 0.03% |   5.236 ms | 0.02% |  25.532G |    428x |   5.234 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 133693440 |    310x |   2.767 ms | 0.05% |   2.753 ms | 0.03% |  48.558G |    310x |   2.751 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 133693440 |    372x |   2.928 ms | 0.04% |   2.915 ms | 0.03% |  45.867G |    372x |   2.913 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 133693440 |    304x |   3.701 ms | 0.04% |   3.688 ms | 0.03% |  36.256G |    304x |   3.685 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 133693440 |    308x |   3.366 ms | 0.04% |   3.352 ms | 0.03% |  39.883G |    308x |   3.350 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 133693440 |    426x |   3.365 ms | 0.05% |   3.351 ms | 0.03% |  39.892G |    426x |   3.349 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 133693440 |    322x |   5.640 ms | 0.06% |   5.626 ms | 0.06% |  23.763G |    322x |   5.624 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 133693440 |    326x |   4.806 ms | 0.03% |   4.792 ms | 0.02% |  27.897G |    326x |   4.790 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 133693440 |    364x |   6.040 ms | 0.05% |   6.027 ms | 0.02% |  22.184G |    364x |   6.024 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 133693440 |    340x |  13.622 ms | 0.03% |  13.608 ms | 0.01% |   9.824G |    340x |  13.605 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 133693440 |    330x |   2.352 ms | 0.05% |   2.339 ms | 0.03% |  57.167G |    330x |   2.336 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 133693440 |    402x |   2.575 ms | 0.05% |   2.562 ms | 0.03% |  52.190G |    402x |   2.559 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 133693440 |    312x |   6.471 ms | 0.02% |   6.457 ms | 0.01% |  20.704G |    312x |   6.455 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 133693440 |    324x |   3.530 ms | 0.13% |   3.516 ms | 0.02% |  38.020G |    324x |   3.514 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 133693440 |    312x |   6.220 ms | 0.02% |   6.206 ms | 0.01% |  21.541G |    312x |   6.204 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 133693440 |    380x |  10.135 ms | 0.01% |  10.122 ms | 0.01% |  13.209G |    380x |  10.120 ms |        0 ULP |                - |
