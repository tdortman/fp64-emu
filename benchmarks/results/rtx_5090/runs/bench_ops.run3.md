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
Pass: Cold: 2.071569ms GPU, 2.085561ms CPU, 1.14s total GPU, 1.18s total wall, 550x 
Pass: Batch: 2.086566ms GPU, 1.15s total GPU, 1.15s total wall, 550x
Run:  [2/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.438272ms GPU, 0.451972ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.444360ms GPU, 0.52s total GPU, 0.52s total wall, 1174x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.896626ms GPU, 0.910134ms CPU, 0.32s total GPU, 0.35s total wall, 360x 
Pass: Batch: 0.900522ms GPU, 0.52s total GPU, 0.52s total wall, 577x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.108939ms GPU, 1.122883ms CPU, 0.39s total GPU, 0.41s total wall, 348x 
Pass: Batch: 1.111204ms GPU, 0.52s total GPU, 0.52s total wall, 469x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040959ms GPU, 0.054269ms CPU, 0.01s total GPU, 0.04s total wall, 308x 
Pass: Batch: 0.038901ms GPU, 1.45s total GPU, 1.45s total wall, 37182x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.860256ms GPU, 0.873732ms CPU, 0.29s total GPU, 0.31s total wall, 336x 
Pass: Batch: 0.865149ms GPU, 0.52s total GPU, 0.52s total wall, 602x
Run:  [7/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.237649ms GPU, 0.250667ms CPU, 0.01s total GPU, 0.02s total wall, 50x 
Pass: Batch: 0.234561ms GPU, 0.51s total GPU, 0.51s total wall, 2188x
Run:  [8/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.304339ms GPU, 1.318018ms CPU, 0.40s total GPU, 0.42s total wall, 306x 
Pass: Batch: 1.299172ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [9/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.932027ms GPU, 0.945003ms CPU, 0.61s total GPU, 0.66s total wall, 656x 
Pass: Batch: 0.954740ms GPU, 0.63s total GPU, 0.63s total wall, 656x
Run:  [10/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.418974ms GPU, 0.432230ms CPU, 0.19s total GPU, 0.22s total wall, 450x 
Pass: Batch: 0.426160ms GPU, 0.53s total GPU, 0.53s total wall, 1255x
Run:  [11/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.473448ms GPU, 0.486426ms CPU, 0.24s total GPU, 0.28s total wall, 512x 
Pass: Batch: 0.482407ms GPU, 0.53s total GPU, 0.53s total wall, 1089x
Run:  [12/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.375260ms GPU, 0.388462ms CPU, 0.13s total GPU, 0.16s total wall, 352x 
Pass: Batch: 0.380177ms GPU, 0.53s total GPU, 0.53s total wall, 1382x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.272771ms GPU, 1.285814ms CPU, 0.40s total GPU, 0.43s total wall, 316x 
Pass: Batch: 1.275846ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [14/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.858313ms GPU, 0.871565ms CPU, 0.32s total GPU, 0.34s total wall, 368x 
Pass: Batch: 0.863522ms GPU, 0.52s total GPU, 0.52s total wall, 604x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.956208ms GPU, 1.969257ms CPU, 0.59s total GPU, 0.62s total wall, 304x 
Pass: Batch: 1.962024ms GPU, 0.60s total GPU, 0.60s total wall, 304x
Run:  [16/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.172912ms GPU, 2.186228ms CPU, 0.88s total GPU, 0.91s total wall, 404x 
Pass: Batch: 2.172284ms GPU, 0.88s total GPU, 0.88s total wall, 404x
Run:  [17/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.379056ms GPU, 0.392937ms CPU, 0.03s total GPU, 0.03s total wall, 70x 
Pass: Batch: 0.389808ms GPU, 0.53s total GPU, 0.53s total wall, 1370x
Run:  [18/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.524557ms GPU, 0.537722ms CPU, 0.18s total GPU, 0.21s total wall, 346x 
Pass: Batch: 0.531423ms GPU, 0.52s total GPU, 0.52s total wall, 986x
Run:  [19/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.773084ms GPU, 0.786018ms CPU, 0.26s total GPU, 0.29s total wall, 340x 
Pass: Batch: 0.778294ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [20/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.907283ms GPU, 1.920489ms CPU, 0.60s total GPU, 0.63s total wall, 316x 
Pass: Batch: 1.910081ms GPU, 0.60s total GPU, 0.60s total wall, 316x
Run:  [21/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.304896ms GPU, 1.317826ms CPU, 0.41s total GPU, 0.43s total wall, 314x 
Pass: Batch: 1.299220ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.266333ms GPU, 0.279988ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.276607ms GPU, 0.54s total GPU, 0.54s total wall, 1948x
Run:  [23/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.082352ms GPU, 1.095235ms CPU, 0.37s total GPU, 0.40s total wall, 346x 
Pass: Batch: 1.086145ms GPU, 0.53s total GPU, 0.53s total wall, 484x
Run:  [24/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.186466ms GPU, 0.199736ms CPU, 0.01s total GPU, 0.01s total wall, 42x 
Pass: Batch: 0.176097ms GPU, 1.46s total GPU, 1.46s total wall, 8319x
Run:  [25/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.313709ms GPU, 0.326737ms CPU, 0.10s total GPU, 0.13s total wall, 326x 
Pass: Batch: 0.313250ms GPU, 0.52s total GPU, 0.52s total wall, 1658x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.346997ms GPU, 0.360114ms CPU, 0.18s total GPU, 0.22s total wall, 516x 
Pass: Batch: 0.342277ms GPU, 0.51s total GPU, 0.51s total wall, 1504x
Run:  [27/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.856858ms GPU, 1.869812ms CPU, 0.57s total GPU, 0.60s total wall, 308x 
Pass: Batch: 1.861163ms GPU, 0.57s total GPU, 0.57s total wall, 308x
Run:  [28/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.874715ms GPU, 0.887793ms CPU, 0.33s total GPU, 0.36s total wall, 374x 
Pass: Batch: 0.877606ms GPU, 0.52s total GPU, 0.52s total wall, 593x
Run:  [29/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 1.992038ms GPU, 2.005021ms CPU, 0.65s total GPU, 0.67s total wall, 326x 
Pass: Batch: 1.992713ms GPU, 0.65s total GPU, 0.65s total wall, 326x
Run:  [30/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.769623ms GPU, 0.782878ms CPU, 0.30s total GPU, 0.33s total wall, 394x 
Pass: Batch: 0.777288ms GPU, 0.52s total GPU, 0.52s total wall, 670x
Run:  [31/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.160184ms GPU, 0.173338ms CPU, 0.05s total GPU, 0.07s total wall, 312x 
Pass: Batch: 0.159399ms GPU, 0.51s total GPU, 0.51s total wall, 3192x
Run:  [32/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.358750ms GPU, 0.371916ms CPU, 0.03s total GPU, 0.04s total wall, 82x 
Pass: Batch: 0.358903ms GPU, 0.52s total GPU, 0.52s total wall, 1439x
Run:  [33/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.382976ms GPU, 0.397767ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.375767ms GPU, 0.51s total GPU, 0.51s total wall, 1354x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.760518ms GPU, 0.773626ms CPU, 0.33s total GPU, 0.37s total wall, 440x 
Pass: Batch: 0.765664ms GPU, 0.52s total GPU, 0.52s total wall, 679x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.456797ms GPU, 0.469973ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.454679ms GPU, 0.52s total GPU, 0.52s total wall, 1134x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.323977ms GPU, 0.336900ms CPU, 0.14s total GPU, 0.17s total wall, 434x 
Pass: Batch: 0.326209ms GPU, 0.54s total GPU, 0.54s total wall, 1655x
Run:  [37/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.727513ms GPU, 0.740652ms CPU, 0.23s total GPU, 0.25s total wall, 316x 
Pass: Batch: 0.733642ms GPU, 0.52s total GPU, 0.52s total wall, 713x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.289606ms GPU, 0.302567ms CPU, 0.16s total GPU, 0.20s total wall, 556x 
Pass: Batch: 0.294557ms GPU, 0.53s total GPU, 0.53s total wall, 1785x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.221370ms GPU, 0.235149ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.215840ms GPU, 1.49s total GPU, 1.49s total wall, 6921x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.143730ms GPU, 3.156884ms CPU, 1.03s total GPU, 1.06s total wall, 328x 
Pass: Batch: 3.151082ms GPU, 1.03s total GPU, 1.03s total wall, 328x
Run:  [41/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.240593ms GPU, 1.253841ms CPU, 0.39s total GPU, 0.42s total wall, 318x 
Pass: Batch: 1.246415ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [42/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.487424ms GPU, 0.500904ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.483778ms GPU, 0.52s total GPU, 0.52s total wall, 1067x
Run:  [43/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.410811ms GPU, 0.424098ms CPU, 0.19s total GPU, 0.23s total wall, 468x 
Pass: Batch: 0.406337ms GPU, 0.52s total GPU, 0.52s total wall, 1281x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.242820ms GPU, 1.256100ms CPU, 0.62s total GPU, 0.66s total wall, 500x 
Pass: Batch: 1.260435ms GPU, 0.63s total GPU, 0.63s total wall, 500x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.241664ms GPU, 0.255306ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.235297ms GPU, 0.51s total GPU, 0.51s total wall, 2152x
Run:  [46/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.075776ms GPU, 0.089180ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.072676ms GPU, 0.50s total GPU, 0.50s total wall, 6887x
Run:  [47/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.573708ms GPU, 1.586970ms CPU, 0.72s total GPU, 0.75s total wall, 456x 
Pass: Batch: 1.606458ms GPU, 0.73s total GPU, 0.73s total wall, 456x
Run:  [48/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.135306ms GPU, 3.148351ms CPU, 1.19s total GPU, 1.22s total wall, 380x 
Pass: Batch: 3.153519ms GPU, 1.20s total GPU, 1.20s total wall, 380x
Run:  [49/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.470496ms GPU, 3.483875ms CPU, 1.21s total GPU, 1.24s total wall, 350x 
Pass: Batch: 3.472972ms GPU, 1.22s total GPU, 1.22s total wall, 350x
Run:  [50/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.370164ms GPU, 0.383181ms CPU, 0.11s total GPU, 0.13s total wall, 300x 
Pass: Batch: 0.375264ms GPU, 0.53s total GPU, 0.53s total wall, 1404x
Run:  [51/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.331305ms GPU, 1.344455ms CPU, 0.46s total GPU, 0.49s total wall, 348x 
Pass: Batch: 1.340319ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.853880ms GPU, 0.866823ms CPU, 0.33s total GPU, 0.36s total wall, 386x 
Pass: Batch: 0.859247ms GPU, 0.52s total GPU, 0.52s total wall, 608x
Run:  [53/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.722116ms GPU, 0.735395ms CPU, 0.28s total GPU, 0.31s total wall, 392x 
Pass: Batch: 0.730046ms GPU, 0.52s total GPU, 0.52s total wall, 717x
Run:  [54/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.310727ms GPU, 1.323727ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.304967ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.381978ms GPU, 2.395143ms CPU, 0.93s total GPU, 0.96s total wall, 390x 
Pass: Batch: 2.412229ms GPU, 0.94s total GPU, 0.94s total wall, 390x
Run:  [56/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.145408ms GPU, 0.158886ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.142400ms GPU, 0.51s total GPU, 0.51s total wall, 3598x
Run:  [57/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.143666ms GPU, 0.156742ms CPU, 0.07s total GPU, 0.10s total wall, 470x 
Pass: Batch: 0.139900ms GPU, 0.51s total GPU, 0.51s total wall, 3671x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.160761ms GPU, 4.173666ms CPU, 1.50s total GPU, 1.53s total wall, 360x 
Pass: Batch: 4.190436ms GPU, 1.51s total GPU, 1.51s total wall, 360x
Run:  [59/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.344177ms GPU, 0.357561ms CPU, 0.19s total GPU, 0.23s total wall, 544x 
Pass: Batch: 0.347377ms GPU, 0.53s total GPU, 0.53s total wall, 1513x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.079303ms GPU, 1.092449ms CPU, 0.34s total GPU, 0.36s total wall, 314x 
Pass: Batch: 1.077924ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.779210ms GPU, 0.792111ms CPU, 0.29s total GPU, 0.32s total wall, 378x 
Pass: Batch: 0.781252ms GPU, 0.52s total GPU, 0.52s total wall, 665x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.369971ms GPU, 0.382848ms CPU, 0.16s total GPU, 0.19s total wall, 434x 
Pass: Batch: 0.375784ms GPU, 0.52s total GPU, 0.52s total wall, 1393x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.272519ms GPU, 0.285730ms CPU, 0.02s total GPU, 0.02s total wall, 62x 
Pass: Batch: 0.275033ms GPU, 0.52s total GPU, 0.52s total wall, 1895x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.254403ms GPU, 0.267353ms CPU, 0.08s total GPU, 0.10s total wall, 300x 
Pass: Batch: 0.257330ms GPU, 0.52s total GPU, 0.52s total wall, 2028x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.092169ms GPU, 0.105122ms CPU, 0.03s total GPU, 0.05s total wall, 304x 
Pass: Batch: 0.096055ms GPU, 0.54s total GPU, 0.54s total wall, 5613x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.205404ms GPU, 0.218678ms CPU, 0.09s total GPU, 0.12s total wall, 436x 
Pass: Batch: 0.199853ms GPU, 0.52s total GPU, 0.52s total wall, 2589x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.196767ms GPU, 0.210175ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.197270ms GPU, 0.52s total GPU, 0.52s total wall, 2615x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.163639ms GPU, 1.176820ms CPU, 0.36s total GPU, 0.38s total wall, 306x 
Pass: Batch: 1.166912ms GPU, 0.52s total GPU, 0.52s total wall, 446x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.035049ms GPU, 1.047937ms CPU, 0.37s total GPU, 0.40s total wall, 362x 
Pass: Batch: 1.035858ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.176529ms GPU, 2.189742ms CPU, 0.71s total GPU, 0.73s total wall, 324x 
Pass: Batch: 2.182511ms GPU, 0.71s total GPU, 0.71s total wall, 324x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.274472ms GPU, 0.287515ms CPU, 0.03s total GPU, 0.04s total wall, 126x 
Pass: Batch: 0.279730ms GPU, 0.53s total GPU, 0.53s total wall, 1888x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.092179ms GPU, 0.105345ms CPU, 0.03s total GPU, 0.05s total wall, 300x 
Pass: Batch: 0.096251ms GPU, 0.53s total GPU, 0.53s total wall, 5506x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000851ms GPU, 0.012470ms CPU, 0.00s total GPU, 0.03s total wall, 372x 
Pass: Batch: 0.000032ms GPU, 0.51s total GPU, 0.51s total wall, 16256067x
Skip: N/A
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.413066ms GPU, 1.426221ms CPU, 0.64s total GPU, 0.67s total wall, 452x 
Pass: Batch: 1.428319ms GPU, 0.65s total GPU, 0.65s total wall, 452x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.195316ms GPU, 0.208265ms CPU, 0.07s total GPU, 0.10s total wall, 354x 
Pass: Batch: 0.200795ms GPU, 0.53s total GPU, 0.53s total wall, 2629x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.029877ms GPU, 1.043042ms CPU, 0.39s total GPU, 0.42s total wall, 378x 
Pass: Batch: 1.031259ms GPU, 0.52s total GPU, 0.52s total wall, 505x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.938343ms GPU, 0.951270ms CPU, 0.37s total GPU, 0.40s total wall, 394x 
Pass: Batch: 0.937962ms GPU, 0.52s total GPU, 0.52s total wall, 556x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.850362ms GPU, 1.863500ms CPU, 0.61s total GPU, 0.63s total wall, 328x 
Pass: Batch: 1.852072ms GPU, 0.61s total GPU, 0.61s total wall, 328x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.444848ms GPU, 2.457714ms CPU, 0.73s total GPU, 0.76s total wall, 300x 
Pass: Batch: 2.439953ms GPU, 0.73s total GPU, 0.73s total wall, 300x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.451509ms GPU, 2.464600ms CPU, 0.79s total GPU, 0.82s total wall, 324x 
Pass: Batch: 2.449301ms GPU, 0.79s total GPU, 0.79s total wall, 324x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.582019ms GPU, 1.594846ms CPU, 0.48s total GPU, 0.50s total wall, 302x 
Pass: Batch: 1.572219ms GPU, 0.52s total GPU, 0.52s total wall, 332x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.486983ms GPU, 0.500456ms CPU, 0.35s total GPU, 0.41s total wall, 720x 
Pass: Batch: 0.502973ms GPU, 0.52s total GPU, 0.52s total wall, 1041x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.365343ms GPU, 0.378303ms CPU, 0.15s total GPU, 0.18s total wall, 412x 
Pass: Batch: 0.371022ms GPU, 0.53s total GPU, 0.53s total wall, 1416x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.266556ms GPU, 0.279873ms CPU, 0.01s total GPU, 0.02s total wall, 52x 
Pass: Batch: 0.267778ms GPU, 0.51s total GPU, 0.51s total wall, 1923x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.496879ms GPU, 0.509896ms CPU, 0.21s total GPU, 0.24s total wall, 426x 
Pass: Batch: 0.502524ms GPU, 0.53s total GPU, 0.53s total wall, 1046x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.365515ms GPU, 0.378587ms CPU, 0.17s total GPU, 0.20s total wall, 456x 
Pass: Batch: 0.371250ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.266426ms GPU, 0.279403ms CPU, 0.03s total GPU, 0.03s total wall, 100x 
Pass: Batch: 0.267833ms GPU, 0.52s total GPU, 0.52s total wall, 1928x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.761456ms GPU, 4.774851ms CPU, 1.43s total GPU, 1.45s total wall, 300x 
Pass: Batch: 4.756705ms GPU, 1.43s total GPU, 1.43s total wall, 300x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.087859ms GPU, 5.101007ms CPU, 1.64s total GPU, 1.66s total wall, 322x 
Pass: Batch: 5.059695ms GPU, 1.63s total GPU, 1.63s total wall, 322x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.061953ms GPU, 5.076339ms CPU, 1.59s total GPU, 1.61s total wall, 314x 
Pass: Batch: 5.059160ms GPU, 1.59s total GPU, 1.59s total wall, 314x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.297656ms GPU, 8.311993ms CPU, 2.57s total GPU, 2.60s total wall, 310x 
Pass: Batch: 8.295288ms GPU, 2.57s total GPU, 2.57s total wall, 310x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.584570ms GPU, 2.598921ms CPU, 0.89s total GPU, 0.92s total wall, 346x 
Pass: Batch: 2.581640ms GPU, 0.89s total GPU, 0.89s total wall, 346x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.746272ms GPU, 2.760467ms CPU, 0.83s total GPU, 0.85s total wall, 302x 
Pass: Batch: 2.743584ms GPU, 0.83s total GPU, 0.83s total wall, 302x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.190792ms GPU, 3.205396ms CPU, 1.95s total GPU, 2.00s total wall, 612x 
Pass: Batch: 3.188068ms GPU, 1.95s total GPU, 1.95s total wall, 612x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.145663ms GPU, 3.160167ms CPU, 1.50s total GPU, 1.54s total wall, 478x 
Pass: Batch: 3.142913ms GPU, 1.50s total GPU, 1.50s total wall, 478x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.145625ms GPU, 3.159968ms CPU, 1.53s total GPU, 1.57s total wall, 486x 
Pass: Batch: 3.143157ms GPU, 1.53s total GPU, 1.53s total wall, 486x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.324320ms GPU, 4.338888ms CPU, 1.67s total GPU, 1.70s total wall, 386x 
Pass: Batch: 4.321810ms GPU, 1.67s total GPU, 1.67s total wall, 386x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.020862ms GPU, 4.035135ms CPU, 1.91s total GPU, 1.95s total wall, 476x 
Pass: Batch: 4.018047ms GPU, 1.91s total GPU, 1.91s total wall, 476x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.848659ms GPU, 5.863021ms CPU, 1.88s total GPU, 1.91s total wall, 322x 
Pass: Batch: 5.845848ms GPU, 1.88s total GPU, 1.88s total wall, 322x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.434245ms GPU, 13.448701ms CPU, 6.10s total GPU, 6.13s total wall, 454x 
Pass: Batch: 13.432239ms GPU, 6.10s total GPU, 6.10s total wall, 454x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.162925ms GPU, 2.177525ms CPU, 0.78s total GPU, 0.81s total wall, 362x 
Pass: Batch: 2.159978ms GPU, 0.78s total GPU, 0.78s total wall, 362x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.390331ms GPU, 2.404749ms CPU, 0.84s total GPU, 0.87s total wall, 352x 
Pass: Batch: 2.387660ms GPU, 0.84s total GPU, 0.84s total wall, 352x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.598328ms GPU, 1.612759ms CPU, 0.48s total GPU, 0.51s total wall, 302x 
Pass: Batch: 1.595414ms GPU, 0.52s total GPU, 0.52s total wall, 329x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.345680ms GPU, 3.360089ms CPU, 1.10s total GPU, 1.13s total wall, 330x 
Pass: Batch: 3.342926ms GPU, 1.10s total GPU, 1.10s total wall, 330x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.023393ms GPU, 6.037984ms CPU, 2.93s total GPU, 2.97s total wall, 486x 
Pass: Batch: 6.020665ms GPU, 2.93s total GPU, 2.93s total wall, 486x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.949105ms GPU, 9.963563ms CPU, 5.31s total GPU, 5.35s total wall, 534x 
Pass: Batch: 9.945251ms GPU, 5.31s total GPU, 5.31s total wall, 534x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 4.916171ms GPU, 4.930522ms CPU, 1.91s total GPU, 1.93s total wall, 388x 
Pass: Batch: 4.913682ms GPU, 1.91s total GPU, 1.91s total wall, 388x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236526ms GPU, 5.254372ms CPU, 1.65s total GPU, 1.68s total wall, 316x 
Pass: Batch: 5.233764ms GPU, 1.65s total GPU, 1.65s total wall, 316x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236739ms GPU, 5.250984ms CPU, 1.85s total GPU, 1.88s total wall, 354x 
Pass: Batch: 5.233768ms GPU, 1.85s total GPU, 1.85s total wall, 354x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 8.493109ms GPU, 8.507403ms CPU, 4.86s total GPU, 4.90s total wall, 572x 
Pass: Batch: 8.490364ms GPU, 4.86s total GPU, 4.86s total wall, 572x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.753433ms GPU, 2.767818ms CPU, 0.83s total GPU, 0.85s total wall, 300x 
Pass: Batch: 2.750816ms GPU, 0.83s total GPU, 0.83s total wall, 300x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 2.915320ms GPU, 2.929560ms CPU, 0.93s total GPU, 0.95s total wall, 318x 
Pass: Batch: 2.912539ms GPU, 0.93s total GPU, 0.93s total wall, 318x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.687686ms GPU, 3.702069ms CPU, 1.39s total GPU, 1.42s total wall, 378x 
Pass: Batch: 3.685021ms GPU, 1.39s total GPU, 1.39s total wall, 378x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.352553ms GPU, 3.366830ms CPU, 1.07s total GPU, 1.09s total wall, 320x 
Pass: Batch: 3.349494ms GPU, 1.07s total GPU, 1.07s total wall, 320x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.351656ms GPU, 3.365995ms CPU, 1.29s total GPU, 1.31s total wall, 384x 
Pass: Batch: 3.348973ms GPU, 1.29s total GPU, 1.29s total wall, 384x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.627468ms GPU, 5.641780ms CPU, 1.74s total GPU, 1.77s total wall, 310x 
Pass: Batch: 5.624469ms GPU, 1.74s total GPU, 1.74s total wall, 310x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.792888ms GPU, 4.807332ms CPU, 1.46s total GPU, 1.48s total wall, 304x 
Pass: Batch: 4.790208ms GPU, 1.46s total GPU, 1.46s total wall, 304x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.026937ms GPU, 6.041247ms CPU, 2.00s total GPU, 2.02s total wall, 332x 
Pass: Batch: 6.024050ms GPU, 2.00s total GPU, 2.00s total wall, 332x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 13.607345ms GPU, 13.621804ms CPU, 5.66s total GPU, 5.69s total wall, 416x 
Pass: Batch: 13.605455ms GPU, 5.66s total GPU, 5.66s total wall, 416x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.338815ms GPU, 2.353134ms CPU, 0.75s total GPU, 0.77s total wall, 320x 
Pass: Batch: 2.336093ms GPU, 0.75s total GPU, 0.75s total wall, 320x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.562064ms GPU, 2.576373ms CPU, 1.13s total GPU, 1.16s total wall, 440x 
Pass: Batch: 2.559155ms GPU, 1.13s total GPU, 1.13s total wall, 440x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.457439ms GPU, 6.471765ms CPU, 2.56s total GPU, 2.58s total wall, 396x 
Pass: Batch: 6.454448ms GPU, 2.56s total GPU, 2.56s total wall, 396x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.516526ms GPU, 3.530780ms CPU, 1.20s total GPU, 1.23s total wall, 342x 
Pass: Batch: 3.513838ms GPU, 1.20s total GPU, 1.20s total wall, 342x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.206862ms GPU, 6.221238ms CPU, 2.07s total GPU, 2.10s total wall, 334x 
Pass: Batch: 6.204082ms GPU, 2.07s total GPU, 2.07s total wall, 334x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.121603ms GPU, 10.136139ms CPU, 3.08s total GPU, 3.10s total wall, 304x 
Pass: Batch: 10.118942ms GPU, 3.08s total GPU, 3.08s total wall, 304x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.461988ms GPU, 3.476425ms CPU, 1.88s total GPU, 1.93s total wall, 542x 
Pass: Batch: 3.473537ms GPU, 1.88s total GPU, 1.88s total wall, 542x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.553411ms GPU, 3.567953ms CPU, 1.16s total GPU, 1.19s total wall, 326x 
Pass: Batch: 3.555278ms GPU, 1.16s total GPU, 1.16s total wall, 326x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.765181ms GPU, 3.779542ms CPU, 1.27s total GPU, 1.30s total wall, 336x 
Pass: Batch: 3.765242ms GPU, 1.27s total GPU, 1.27s total wall, 336x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.809666ms GPU, 5.824317ms CPU, 2.38s total GPU, 2.42s total wall, 410x 
Pass: Batch: 5.748444ms GPU, 2.36s total GPU, 2.36s total wall, 410x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.665015ms GPU, 1.679455ms CPU, 0.78s total GPU, 0.83s total wall, 468x 
Pass: Batch: 1.677056ms GPU, 0.78s total GPU, 0.78s total wall, 468x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.835027ms GPU, 1.849544ms CPU, 0.61s total GPU, 0.64s total wall, 330x 
Pass: Batch: 1.838245ms GPU, 0.61s total GPU, 0.61s total wall, 330x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.412064ms GPU, 3.426432ms CPU, 1.71s total GPU, 1.75s total wall, 500x 
Pass: Batch: 3.410807ms GPU, 1.71s total GPU, 1.71s total wall, 500x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.392547ms GPU, 4.407163ms CPU, 1.77s total GPU, 1.81s total wall, 402x 
Pass: Batch: 4.401007ms GPU, 1.77s total GPU, 1.77s total wall, 402x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.010620ms GPU, 4.025296ms CPU, 1.70s total GPU, 1.74s total wall, 424x 
Pass: Batch: 4.001780ms GPU, 1.70s total GPU, 1.70s total wall, 424x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.871793ms GPU, 9.886435ms CPU, 5.51s total GPU, 5.56s total wall, 558x 
Pass: Batch: 9.887258ms GPU, 5.52s total GPU, 5.52s total wall, 558x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.974617ms GPU, 6.989158ms CPU, 3.08s total GPU, 3.12s total wall, 442x 
Pass: Batch: 6.972993ms GPU, 3.08s total GPU, 3.08s total wall, 442x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.468596ms GPU, 8.483187ms CPU, 4.91s total GPU, 4.96s total wall, 580x 
Pass: Batch: 8.471731ms GPU, 4.91s total GPU, 4.91s total wall, 580x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.950620ms GPU, 9.965124ms CPU, 4.66s total GPU, 4.70s total wall, 468x 
Pass: Batch: 9.944631ms GPU, 4.65s total GPU, 4.65s total wall, 468x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.690441ms GPU, 2.704999ms CPU, 1.19s total GPU, 1.23s total wall, 442x 
Pass: Batch: 2.705524ms GPU, 1.20s total GPU, 1.20s total wall, 442x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.140089ms GPU, 3.154675ms CPU, 1.33s total GPU, 1.37s total wall, 424x 
Pass: Batch: 3.144064ms GPU, 1.33s total GPU, 1.33s total wall, 424x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.312252ms GPU, 10.326927ms CPU, 3.71s total GPU, 3.75s total wall, 360x 
Pass: Batch: 10.301998ms GPU, 3.71s total GPU, 3.71s total wall, 360x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.392860ms GPU, 4.407180ms CPU, 1.62s total GPU, 1.65s total wall, 368x 
Pass: Batch: 4.410780ms GPU, 1.62s total GPU, 1.62s total wall, 368x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.407516ms GPU, 6.422142ms CPU, 3.13s total GPU, 3.17s total wall, 488x 
Pass: Batch: 6.413690ms GPU, 3.13s total GPU, 3.13s total wall, 488x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.069624ms GPU, 10.084184ms CPU, 3.60s total GPU, 3.64s total wall, 358x 
Pass: Batch: 10.060140ms GPU, 3.60s total GPU, 3.60s total wall, 358x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.232971ms GPU, 4.247751ms CPU, 1.41s total GPU, 1.45s total wall, 334x 
Pass: Batch: 4.284300ms GPU, 1.43s total GPU, 1.43s total wall, 334x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.450839ms GPU, 4.465294ms CPU, 1.57s total GPU, 1.60s total wall, 352x 
Pass: Batch: 4.448473ms GPU, 1.57s total GPU, 1.57s total wall, 352x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.720039ms GPU, 4.734531ms CPU, 1.62s total GPU, 1.66s total wall, 344x 
Pass: Batch: 4.716208ms GPU, 1.62s total GPU, 1.62s total wall, 344x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.445633ms GPU, 8.460124ms CPU, 3.24s total GPU, 3.28s total wall, 384x 
Pass: Batch: 8.439248ms GPU, 3.24s total GPU, 3.24s total wall, 384x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.738647ms GPU, 1.753126ms CPU, 0.78s total GPU, 0.82s total wall, 448x 
Pass: Batch: 1.750681ms GPU, 0.78s total GPU, 0.78s total wall, 448x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.716655ms GPU, 2.731051ms CPU, 0.96s total GPU, 1.00s total wall, 354x 
Pass: Batch: 2.683661ms GPU, 0.95s total GPU, 0.95s total wall, 354x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.286156ms GPU, 7.300663ms CPU, 3.21s total GPU, 3.25s total wall, 440x 
Pass: Batch: 7.275318ms GPU, 3.20s total GPU, 3.20s total wall, 440x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.133110ms GPU, 7.146413ms CPU, 3.24s total GPU, 3.28s total wall, 454x 
Pass: Batch: 7.131436ms GPU, 3.24s total GPU, 3.24s total wall, 454x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.083134ms GPU, 7.096649ms CPU, 3.07s total GPU, 3.12s total wall, 434x 
Pass: Batch: 7.075960ms GPU, 3.07s total GPU, 3.07s total wall, 434x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.022652ms GPU, 14.037319ms CPU, 7.43s total GPU, 7.48s total wall, 530x 
Pass: Batch: 14.033412ms GPU, 7.44s total GPU, 7.44s total wall, 530x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.258041ms GPU, 8.272623ms CPU, 3.80s total GPU, 3.84s total wall, 460x 
Pass: Batch: 8.255005ms GPU, 3.80s total GPU, 3.80s total wall, 460x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.085840ms GPU, 15.100399ms CPU, 8.06s total GPU, 8.11s total wall, 534x 
Pass: Batch: 15.060174ms GPU, 8.04s total GPU, 8.04s total wall, 534x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.000836ms GPU, 12.015432ms CPU, 5.57s total GPU, 5.61s total wall, 464x 
Pass: Batch: 11.993090ms GPU, 5.56s total GPU, 5.56s total wall, 464x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.759489ms GPU, 2.773861ms CPU, 1.13s total GPU, 1.17s total wall, 408x 
Pass: Batch: 2.776568ms GPU, 1.13s total GPU, 1.13s total wall, 408x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.101389ms GPU, 3.115892ms CPU, 1.37s total GPU, 1.41s total wall, 442x 
Pass: Batch: 3.105575ms GPU, 1.37s total GPU, 1.37s total wall, 442x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.642174ms GPU, 10.656627ms CPU, 4.73s total GPU, 4.77s total wall, 444x 
Pass: Batch: 10.631820ms GPU, 4.72s total GPU, 4.72s total wall, 444x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.458720ms GPU, 8.473466ms CPU, 2.74s total GPU, 2.77s total wall, 324x 
Pass: Batch: 8.453578ms GPU, 2.74s total GPU, 2.74s total wall, 324x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.907152ms GPU, 9.921859ms CPU, 4.34s total GPU, 4.38s total wall, 438x 
Pass: Batch: 9.896329ms GPU, 4.33s total GPU, 4.33s total wall, 438x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 37.453043ms GPU, 37.467691ms CPU, 14.98s total GPU, 15.01s total wall, 400x 
Pass: Batch: 37.434780ms GPU, 14.97s total GPU, 14.97s total wall, 400x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.240623ms GPU, 1.255029ms CPU, 0.69s total GPU, 0.73s total wall, 556x 
Pass: Batch: 1.264474ms GPU, 0.70s total GPU, 0.70s total wall, 556x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.244484ms GPU, 1.258572ms CPU, 0.44s total GPU, 0.47s total wall, 354x 
Pass: Batch: 1.249268ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.288544ms GPU, 1.302832ms CPU, 0.42s total GPU, 0.45s total wall, 326x 
Pass: Batch: 1.293102ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.320189ms GPU, 1.334193ms CPU, 0.47s total GPU, 0.50s total wall, 356x 
Pass: Batch: 1.324487ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.240007ms GPU, 1.254252ms CPU, 0.40s total GPU, 0.43s total wall, 324x 
Pass: Batch: 1.243314ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.240844ms GPU, 1.254816ms CPU, 0.43s total GPU, 0.45s total wall, 344x 
Pass: Batch: 1.242704ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.262909ms GPU, 1.277236ms CPU, 0.46s total GPU, 0.49s total wall, 362x 
Pass: Batch: 1.267782ms GPU, 0.52s total GPU, 0.52s total wall, 411x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.976896ms GPU, 0.991779ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.975837ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.963781ms GPU, 0.978299ms CPU, 0.36s total GPU, 0.39s total wall, 374x 
Pass: Batch: 0.968142ms GPU, 0.52s total GPU, 0.52s total wall, 538x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.592820ms GPU, 1.606985ms CPU, 0.56s total GPU, 0.59s total wall, 352x 
Pass: Batch: 1.598151ms GPU, 0.56s total GPU, 0.56s total wall, 352x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.487795ms GPU, 2.502362ms CPU, 0.80s total GPU, 0.82s total wall, 320x 
Pass: Batch: 2.488656ms GPU, 0.80s total GPU, 0.80s total wall, 320x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.983501ms GPU, 1.997569ms CPU, 0.60s total GPU, 0.62s total wall, 300x 
Pass: Batch: 1.989629ms GPU, 0.60s total GPU, 0.60s total wall, 300x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.764483ms GPU, 3.778840ms CPU, 1.19s total GPU, 1.21s total wall, 316x 
Pass: Batch: 3.770877ms GPU, 1.19s total GPU, 1.19s total wall, 316x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.820373ms GPU, 0.834891ms CPU, 0.32s total GPU, 0.34s total wall, 384x 
Pass: Batch: 0.825478ms GPU, 0.52s total GPU, 0.52s total wall, 628x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.805994ms GPU, 0.820239ms CPU, 0.30s total GPU, 0.33s total wall, 368x 
Pass: Batch: 0.807586ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.735656ms GPU, 0.749739ms CPU, 0.28s total GPU, 0.31s total wall, 376x 
Pass: Batch: 0.741185ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.745196ms GPU, 0.759648ms CPU, 0.30s total GPU, 0.33s total wall, 400x 
Pass: Batch: 0.750876ms GPU, 0.52s total GPU, 0.52s total wall, 691x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.306818ms GPU, 1.320814ms CPU, 0.71s total GPU, 0.75s total wall, 544x 
Pass: Batch: 1.311725ms GPU, 0.71s total GPU, 0.71s total wall, 544x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.495443ms GPU, 1.509808ms CPU, 0.49s total GPU, 0.52s total wall, 330x 
Pass: Batch: 1.501313ms GPU, 0.52s total GPU, 0.52s total wall, 348x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.375168ms GPU, 1.389042ms CPU, 0.49s total GPU, 0.51s total wall, 356x 
Pass: Batch: 1.373953ms GPU, 0.52s total GPU, 0.52s total wall, 381x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.363387ms GPU, 1.376402ms CPU, 0.47s total GPU, 0.49s total wall, 342x 
Pass: Batch: 1.364241ms GPU, 0.52s total GPU, 0.52s total wall, 383x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.409907ms GPU, 1.422791ms CPU, 0.55s total GPU, 0.58s total wall, 390x 
Pass: Batch: 1.410526ms GPU, 0.55s total GPU, 0.55s total wall, 390x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.206887ms GPU, 2.219951ms CPU, 0.71s total GPU, 0.73s total wall, 320x 
Pass: Batch: 2.206970ms GPU, 0.71s total GPU, 0.71s total wall, 320x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.327325ms GPU, 1.340317ms CPU, 0.42s total GPU, 0.44s total wall, 314x 
Pass: Batch: 1.329060ms GPU, 0.52s total GPU, 0.52s total wall, 390x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.331422ms GPU, 1.344436ms CPU, 0.44s total GPU, 0.46s total wall, 332x 
Pass: Batch: 1.331883ms GPU, 0.52s total GPU, 0.52s total wall, 390x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.206396ms GPU, 2.219278ms CPU, 0.72s total GPU, 0.75s total wall, 328x 
Pass: Batch: 2.203383ms GPU, 0.72s total GPU, 0.72s total wall, 328x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.856113ms GPU, 2.869325ms CPU, 0.92s total GPU, 0.94s total wall, 322x 
Pass: Batch: 2.858299ms GPU, 0.92s total GPU, 0.92s total wall, 322x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.816176ms GPU, 2.829043ms CPU, 0.88s total GPU, 0.91s total wall, 314x 
Pass: Batch: 2.816245ms GPU, 0.88s total GPU, 0.88s total wall, 314x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.276417ms GPU, 3.289558ms CPU, 1.41s total GPU, 1.44s total wall, 430x 
Pass: Batch: 3.276502ms GPU, 1.41s total GPU, 1.41s total wall, 430x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.322407ms GPU, 2.335351ms CPU, 0.76s total GPU, 0.78s total wall, 328x 
Pass: Batch: 2.321399ms GPU, 0.76s total GPU, 0.76s total wall, 328x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.865202ms GPU, 2.878340ms CPU, 1.01s total GPU, 1.03s total wall, 352x 
Pass: Batch: 2.866188ms GPU, 1.01s total GPU, 1.01s total wall, 352x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.062757ms GPU, 4.075861ms CPU, 1.51s total GPU, 1.54s total wall, 372x 
Pass: Batch: 4.068575ms GPU, 1.51s total GPU, 1.51s total wall, 372x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.862096ms GPU, 0.875319ms CPU, 0.47s total GPU, 0.51s total wall, 546x 
Pass: Batch: 0.868645ms GPU, 0.52s total GPU, 0.52s total wall, 598x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.798821ms GPU, 0.811754ms CPU, 0.26s total GPU, 0.28s total wall, 326x 
Pass: Batch: 0.800081ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.052256ms GPU, 2.065440ms CPU, 0.69s total GPU, 0.71s total wall, 334x 
Pass: Batch: 2.045599ms GPU, 0.68s total GPU, 0.68s total wall, 334x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.978823ms GPU, 1.991853ms CPU, 0.99s total GPU, 1.02s total wall, 498x 
Pass: Batch: 1.985209ms GPU, 0.99s total GPU, 0.99s total wall, 498x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.410201ms GPU, 1.423425ms CPU, 0.53s total GPU, 0.56s total wall, 376x 
Pass: Batch: 1.420231ms GPU, 0.53s total GPU, 0.53s total wall, 376x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.222126ms GPU, 7.235100ms CPU, 2.82s total GPU, 2.84s total wall, 390x 
Pass: Batch: 7.222088ms GPU, 2.82s total GPU, 2.82s total wall, 390x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.465195ms GPU, 3.478625ms CPU, 1.70s total GPU, 1.74s total wall, 490x 
Pass: Batch: 3.462326ms GPU, 1.70s total GPU, 1.70s total wall, 490x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.538364ms GPU, 3.552985ms CPU, 1.30s total GPU, 1.34s total wall, 368x 
Pass: Batch: 3.536493ms GPU, 1.30s total GPU, 1.30s total wall, 368x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.780640ms GPU, 3.795443ms CPU, 1.36s total GPU, 1.40s total wall, 360x 
Pass: Batch: 3.778623ms GPU, 1.36s total GPU, 1.36s total wall, 360x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.811490ms GPU, 5.825905ms CPU, 2.20s total GPU, 2.23s total wall, 378x 
Pass: Batch: 5.800212ms GPU, 2.19s total GPU, 2.19s total wall, 378x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.681792ms GPU, 1.696421ms CPU, 0.75s total GPU, 0.80s total wall, 448x 
Pass: Batch: 1.693749ms GPU, 0.76s total GPU, 0.76s total wall, 448x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.847997ms GPU, 1.862499ms CPU, 0.61s total GPU, 0.64s total wall, 330x 
Pass: Batch: 1.851277ms GPU, 0.61s total GPU, 0.61s total wall, 330x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.412857ms GPU, 3.427763ms CPU, 1.58s total GPU, 1.62s total wall, 464x 
Pass: Batch: 3.409474ms GPU, 1.58s total GPU, 1.58s total wall, 464x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.441515ms GPU, 4.454876ms CPU, 2.04s total GPU, 2.09s total wall, 460x 
Pass: Batch: 4.435596ms GPU, 2.04s total GPU, 2.04s total wall, 460x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.055221ms GPU, 4.069810ms CPU, 1.63s total GPU, 1.67s total wall, 402x 
Pass: Batch: 4.046155ms GPU, 1.63s total GPU, 1.63s total wall, 402x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.822441ms GPU, 9.837179ms CPU, 5.81s total GPU, 5.87s total wall, 592x 
Pass: Batch: 9.833055ms GPU, 5.82s total GPU, 5.82s total wall, 592x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.980844ms GPU, 6.995486ms CPU, 3.74s total GPU, 3.79s total wall, 536x 
Pass: Batch: 6.975496ms GPU, 3.74s total GPU, 3.74s total wall, 536x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.497359ms GPU, 8.511970ms CPU, 5.12s total GPU, 5.17s total wall, 602x 
Pass: Batch: 8.496036ms GPU, 5.11s total GPU, 5.11s total wall, 602x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.028257ms GPU, 10.042790ms CPU, 4.33s total GPU, 4.37s total wall, 432x 
Pass: Batch: 10.023526ms GPU, 4.33s total GPU, 4.33s total wall, 432x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.706624ms GPU, 2.721082ms CPU, 1.19s total GPU, 1.23s total wall, 440x 
Pass: Batch: 2.720605ms GPU, 1.20s total GPU, 1.20s total wall, 440x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.148223ms GPU, 3.162725ms CPU, 1.13s total GPU, 1.17s total wall, 360x 
Pass: Batch: 3.151517ms GPU, 1.13s total GPU, 1.13s total wall, 360x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.393228ms GPU, 10.407875ms CPU, 3.80s total GPU, 3.84s total wall, 366x 
Pass: Batch: 10.337104ms GPU, 3.78s total GPU, 3.78s total wall, 366x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.403407ms GPU, 4.418017ms CPU, 1.82s total GPU, 1.86s total wall, 414x 
Pass: Batch: 4.418961ms GPU, 1.83s total GPU, 1.83s total wall, 414x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.452194ms GPU, 6.466648ms CPU, 3.66s total GPU, 3.71s total wall, 568x 
Pass: Batch: 6.459862ms GPU, 3.67s total GPU, 3.67s total wall, 568x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.131539ms GPU, 10.146164ms CPU, 4.28s total GPU, 4.31s total wall, 422x 
Pass: Batch: 10.124159ms GPU, 4.27s total GPU, 4.27s total wall, 422x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.239114ms GPU, 4.253488ms CPU, 1.45s total GPU, 1.48s total wall, 342x 
Pass: Batch: 4.236797ms GPU, 1.45s total GPU, 1.45s total wall, 342x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.394382ms GPU, 4.408964ms CPU, 1.39s total GPU, 1.42s total wall, 316x 
Pass: Batch: 4.391657ms GPU, 1.39s total GPU, 1.39s total wall, 316x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.662940ms GPU, 4.677441ms CPU, 1.83s total GPU, 1.86s total wall, 392x 
Pass: Batch: 4.658158ms GPU, 1.83s total GPU, 1.83s total wall, 392x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.491384ms GPU, 8.506028ms CPU, 3.40s total GPU, 3.43s total wall, 400x 
Pass: Batch: 8.483259ms GPU, 3.39s total GPU, 3.39s total wall, 400x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.740848ms GPU, 1.755308ms CPU, 0.73s total GPU, 0.78s total wall, 422x 
Pass: Batch: 1.753775ms GPU, 0.74s total GPU, 0.74s total wall, 422x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.713936ms GPU, 2.728463ms CPU, 1.17s total GPU, 1.21s total wall, 430x 
Pass: Batch: 2.708928ms GPU, 1.16s total GPU, 1.16s total wall, 430x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.271949ms GPU, 7.286456ms CPU, 2.68s total GPU, 2.71s total wall, 368x 
Pass: Batch: 7.259809ms GPU, 2.67s total GPU, 2.67s total wall, 368x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.060755ms GPU, 7.075561ms CPU, 3.56s total GPU, 3.61s total wall, 504x 
Pass: Batch: 7.056159ms GPU, 3.56s total GPU, 3.56s total wall, 504x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.007402ms GPU, 7.021921ms CPU, 3.63s total GPU, 3.68s total wall, 518x 
Pass: Batch: 7.003051ms GPU, 3.63s total GPU, 3.63s total wall, 518x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.051324ms GPU, 14.065956ms CPU, 9.25s total GPU, 9.31s total wall, 658x 
Pass: Batch: 14.056441ms GPU, 9.25s total GPU, 9.25s total wall, 658x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.256081ms GPU, 8.270593ms CPU, 5.00s total GPU, 5.06s total wall, 606x 
Pass: Batch: 8.256779ms GPU, 5.00s total GPU, 5.00s total wall, 606x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.045199ms GPU, 15.059894ms CPU, 7.82s total GPU, 7.87s total wall, 520x 
Pass: Batch: 15.019999ms GPU, 7.81s total GPU, 7.81s total wall, 520x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.051264ms GPU, 12.065790ms CPU, 4.94s total GPU, 4.98s total wall, 410x 
Pass: Batch: 12.044858ms GPU, 4.94s total GPU, 4.94s total wall, 410x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.755628ms GPU, 2.770139ms CPU, 1.09s total GPU, 1.12s total wall, 394x 
Pass: Batch: 2.772833ms GPU, 1.09s total GPU, 1.09s total wall, 394x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.100242ms GPU, 3.115070ms CPU, 1.12s total GPU, 1.16s total wall, 362x 
Pass: Batch: 3.103294ms GPU, 1.12s total GPU, 1.12s total wall, 362x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.633294ms GPU, 10.647903ms CPU, 4.59s total GPU, 4.63s total wall, 432x 
Pass: Batch: 10.621501ms GPU, 4.59s total GPU, 4.59s total wall, 432x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.460473ms GPU, 8.475119ms CPU, 3.23s total GPU, 3.27s total wall, 382x 
Pass: Batch: 8.455039ms GPU, 3.23s total GPU, 3.23s total wall, 382x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.918308ms GPU, 9.932965ms CPU, 4.42s total GPU, 4.47s total wall, 446x 
Pass: Batch: 9.908200ms GPU, 4.42s total GPU, 4.42s total wall, 446x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 38.011411ms GPU, 38.025974ms CPU, 14.98s total GPU, 15.01s total wall, 394x 
Pass: Batch: 38.000736ms GPU, 14.97s total GPU, 14.97s total wall, 394x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|             SoftFloat | 1069547520 |    550x |   2.086 ms | 0.76% |   2.072 ms | 0.60% | 516.298G |    550x |   2.087 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  802160640 |     10x | 451.972 us | 0.20% | 438.272 us | 0.00% |   1.830T |   1174x | 444.360 us |       finite |
|  CCCL_fp64emu_unp_mid | 1069547520 |    360x | 910.134 us | 0.24% | 896.626 us | 0.21% |   1.193T |    577x | 900.522 us | rel 4.54e-15 |
|      CCCL_fp64emu_mid | 1069547520 |    348x |   1.123 ms | 0.19% |   1.109 ms | 0.17% | 964.478G |    469x |   1.111 ms | rel 4.11e-15 |
|             BFP64_58b | 1069547520 |    308x |  54.269 us | 1.27% |  40.959 us | 0.01% |  26.112T |  37182x |  38.901 us |       finite |
|           uFP64_Exact | 1069547520 |    336x | 873.732 us | 0.23% | 860.256 us | 0.19% |   1.243T |    602x | 865.149 us |        0 ULP |
|      CCCL_fp32mp2_mid | 1069547520 |     50x | 250.667 us | 0.35% | 237.649 us | 0.17% |   4.501T |   2188x | 234.561 us | rel 8.22e-15 |
|           Native_FP64 | 1069547520 |    306x |   1.318 ms | 0.46% |   1.304 ms | 0.45% | 819.992G |    404x |   1.299 ms |        0 ULP |
|              TF72_72b | 1069547520 |    656x | 945.003 us | 1.37% | 932.027 us | 1.39% |   1.148T |    656x | 954.740 us | rel 4.54e-15 |
|              DF64_48b | 1069547520 |    450x | 432.230 us | 1.64% | 418.974 us | 1.68% |   2.553T |   1255x | 426.160 us | rel 2.57e-14 |
|             uFP64_61b | 1069547520 |    512x | 486.426 us | 1.17% | 473.448 us | 1.18% |   2.259T |   1089x | 482.407 us | rel 4.54e-15 |
|        uFP64_DualPipe | 1069547520 |    352x | 388.462 us | 0.30% | 375.260 us | 0.24% |   2.850T |   1382x | 380.177 us |       finite |
| CCCL_fp64emu_unp_high | 1069547520 |    316x |   1.286 ms | 0.22% |   1.273 ms | 0.19% | 840.330G |    408x |   1.276 ms | rel 4.54e-15 |
|    uFP64_Exact_Native | 1069547520 |    368x | 871.565 us | 0.26% | 858.313 us | 0.22% |   1.246T |    604x | 863.522 us |        0 ULP |
|     CCCL_fp64emu_high | 1069547520 |    304x |   1.969 ms | 0.10% |   1.956 ms | 0.08% | 546.745G |    304x |   1.962 ms |        0 ULP |
|          Mesa_float64 | 1069547520 |    404x |   2.186 ms | 0.27% |   2.173 ms | 0.26% | 492.218G |    404x |   2.172 ms |        0 ULP |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|  uFP64_Exact_DualPipe |  802160640 |     70x | 392.937 us | 0.47% | 379.056 us | 0.15% |   2.116T |   1370x | 389.808 us |       finite |
|         TF64_Anchored | 1069547520 |    346x | 537.722 us | 0.23% | 524.557 us | 0.20% |   2.039T |    986x | 531.423 us | rel 1.33e-15 |
|           uFP64_Exact | 1069547520 |    340x | 786.018 us | 0.86% | 773.084 us | 0.85% |   1.383T |    669x | 778.294 us |        0 ULP |
|             SoftFloat | 1069547520 |    316x |   1.920 ms | 0.16% |   1.907 ms | 0.15% | 560.770G |    316x |   1.910 ms |        0 ULP |
|           Native_FP64 | 1069547520 |    314x |   1.318 ms | 0.48% |   1.305 ms | 0.48% | 819.642G |    404x |   1.299 ms |        0 ULP |
|         TF64_DualPipe |  701890560 |     22x | 279.988 us | 0.41% | 266.333 us | 0.16% |   2.635T |   1948x | 276.607 us |       finite |
|              TF72_72b | 1069547520 |    346x |   1.095 ms | 0.58% |   1.082 ms | 0.58% | 988.170G |    484x |   1.086 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 1069547520 |     42x | 199.736 us | 0.51% | 186.466 us | 0.24% |   5.736T |   8319x | 176.097 us | rel 1.18e-13 |
|             BFP64_58b | 1069547520 |    326x | 326.737 us | 0.41% | 313.709 us | 0.29% |   3.409T |   1658x | 313.250 us |       finite |
|        uFP64_DualPipe | 1069547520 |    516x | 360.114 us | 0.45% | 346.997 us | 0.41% |   3.082T |   1504x | 342.277 us |       finite |
|     CCCL_fp64emu_high | 1069547520 |    308x |   1.870 ms | 0.13% |   1.857 ms | 0.12% | 575.998G |    308x |   1.861 ms |        0 ULP |
| CCCL_fp64emu_unp_high | 1069547520 |    374x | 887.793 us | 0.20% | 874.715 us | 0.19% |   1.223T |    593x | 877.606 us | rel 1.33e-15 |
|          Mesa_float64 | 1069547520 |    326x |   2.005 ms | 0.24% |   1.992 ms | 0.23% | 536.911G |    326x |   1.993 ms |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    394x | 782.878 us | 0.19% | 769.623 us | 0.16% |   1.390T |    670x | 777.288 us |        0 ULP |
|              DF64_48b | 1069547520 |    312x | 173.338 us | 0.63% | 160.184 us | 0.52% |   6.677T |   3192x | 159.399 us | rel 1.16e-13 |
|             uFP64_61b | 1069547520 |     82x | 371.916 us | 0.31% | 358.750 us | 0.22% |   2.981T |   1439x | 358.903 us | rel 2.22e-15 |
|        BFP64_DualPipe | 1604321280 |     10x | 397.767 us | 0.29% | 382.976 us | 0.00% |   4.189T |   1354x | 375.767 us |       finite |
|      CCCL_fp64emu_mid | 1069547520 |    440x | 773.626 us | 0.27% | 760.518 us | 0.27% |   1.406T |    679x | 765.664 us | rel 3.09e-14 |
|  CCCL_fp64emu_unp_mid | 1069547520 |     22x | 469.973 us | 0.17% | 456.797 us | 0.10% |   2.341T |   1134x | 454.679 us | rel 1.78e-15 |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|          CCCL_fp32mp2_mid | 1069547520 |    434x | 336.900 us | 1.31% | 323.977 us | 1.35% |   3.301T |   1655x | 326.209 us | rel 6.01e-14 |
|            uFP64_DualPipe | 1336934400 |    316x | 740.652 us | 0.22% | 727.513 us | 0.20% |   1.838T |    713x | 733.642 us |       finite |
|          CCCL_fp32mp2_low | 1069547520 |    556x | 302.567 us | 0.41% | 289.606 us | 0.37% |   3.693T |   1785x | 294.557 us | rel 4.06e-13 |
|             DF64_Lazy_48b | 1069547520 |     22x | 235.149 us | 0.69% | 221.370 us | 0.39% |   4.831T |   6921x | 215.840 us | rel 1.15e-04 |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    328x |   3.157 ms | 0.31% |   3.144 ms | 0.30% | 340.216G |    328x |   3.151 ms | rel 8.68e-16 |
|               uFP64_Exact | 1069547520 |    318x |   1.254 ms | 0.12% |   1.241 ms | 0.09% | 862.126G |    420x |   1.246 ms |        0 ULP |
|            BFP64_DualPipe | 2406481920 |     10x | 500.904 us | 0.29% | 487.424 us | 0.00% |   4.937T |   1067x | 483.778 us |       finite |
|     TriPipe_TC_BFP_Native | 2673868800 |    468x | 424.098 us | 0.68% | 410.811 us | 0.65% |   6.509T |   1281x | 406.337 us |       finite |
|        uFP64_Exact_Native | 1069547520 |    500x |   1.256 ms | 1.30% |   1.243 ms | 1.35% | 860.581G |    500x |   1.260 ms |        0 ULP |
|        BFP64_SplitAcc_58b | 1069547520 |     10x | 255.307 us | 0.37% | 241.664 us | 0.00% |   4.426T |   2152x | 235.297 us |       finite |
|           Ozaki2_DualPipe | 2197585920 |     10x |  89.180 us | 1.13% |  75.776 us | 0.00% |  29.001T |   6887x |  72.676 us |       finite |
|          TF72_Kouya26_72b | 1069547520 |    456x |   1.587 ms | 1.35% |   1.574 ms | 1.36% | 679.635G |    456x |   1.606 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma | 1069547520 |    380x |   3.148 ms | 1.07% |   3.135 ms | 1.08% | 341.130G |    380x |   3.154 ms | rel 8.68e-16 |
|                 SoftFloat | 1069547520 |    350x |   3.484 ms | 0.17% |   3.470 ms | 0.17% | 308.183G |    350x |   3.473 ms |        0 ULP |
|          DF64_Kouya26_48b | 1069547520 |    300x | 383.181 us | 0.33% | 370.164 us | 0.25% |   2.889T |   1404x | 375.264 us | rel 6.59e-14 |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    348x |   1.344 ms | 0.46% |   1.331 ms | 0.45% | 803.383G |    389x |   1.340 ms | rel 8.68e-16 |
|                 uFP64_61b | 1069547520 |    386x | 866.823 us | 0.15% | 853.880 us | 0.12% |   1.253T |    608x | 859.247 us | rel 1.08e-15 |
|      uFP64_Exact_DualPipe | 1069547520 |    392x | 735.395 us | 0.26% | 722.116 us | 0.24% |   1.481T |    717x | 730.046 us |       finite |
|               Native_FP64 | 1069547520 |    302x |   1.324 ms | 0.44% |   1.311 ms | 0.44% | 815.996G |    401x |   1.305 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad | 1069547520 |    390x |   2.395 ms | 1.74% |   2.382 ms | 1.76% | 449.017G |    390x |   2.412 ms | rel 6.51e-16 |
|             Ozaki2_CRT_S8 | 4278190080 |     10x | 158.886 us | 0.48% | 145.408 us | 0.00% |  29.422T |   3598x | 142.400 us |       finite |
|            TC_FP64_MMA_S8 | 1069547520 |    470x | 156.742 us | 0.90% | 143.666 us | 0.84% |   7.445T |   3671x | 139.900 us |       finite |
|     CCCL_fp64emu_high_fma | 1069547520 |    360x |   4.174 ms | 1.10% |   4.161 ms | 1.11% | 257.056G |    360x |   4.190 ms |        0 ULP |
|              DF64_Opt_48b | 1069547520 |    544x | 357.561 us | 1.12% | 344.177 us | 1.13% |   3.108T |   1513x | 347.377 us | rel 8.89e-14 |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |            SoftFloat | 267386880 |    314x |   1.092 ms | 0.56% |   1.079 ms | 0.55% | 247.740G |    485x |   1.078 ms |        0 ULP |
|  sqrt |            SoftFloat | 267386880 |    378x | 792.111 us | 0.17% | 779.210 us | 0.15% | 343.151G |    665x | 781.252 us |        0 ULP |
|   div |      uFP64_Cubic_60b | 267386880 |    434x | 382.848 us | 0.40% | 369.971 us | 0.34% | 722.723G |   1393x | 375.784 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 267386880 |     62x | 285.730 us | 0.40% | 272.519 us | 0.23% | 981.167G |   1895x | 275.033 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 267386880 |    300x | 267.353 us | 0.43% | 254.403 us | 0.35% |   1.051T |   2028x | 257.330 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 267386880 |    304x | 105.122 us | 0.64% |  92.169 us | 0.02% |   2.901T |   5613x |  96.055 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    436x | 218.678 us | 3.46% | 205.404 us | 3.58% |   1.302T |   2589x | 199.853 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |     22x | 210.175 us | 1.27% | 196.767 us | 0.38% |   1.359T |   2615x | 197.270 us | rel 3.70e-15 |
|   div |    CCCL_fp64emu_high | 267386880 |    306x |   1.177 ms | 0.24% |   1.164 ms | 0.23% | 229.785G |    446x |   1.167 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 267386880 |    362x |   1.048 ms | 0.18% |   1.035 ms | 0.16% | 258.333G |    503x |   1.036 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    324x |   2.190 ms | 0.19% |   2.177 ms | 0.18% | 122.850G |    324x |   2.183 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 158760960 |    126x | 287.515 us | 0.26% | 274.472 us | 0.13% | 578.423G |   1888x | 279.730 us |       finite |
|   div |         DF64_Opt_48b | 267386880 |    300x | 105.345 us | 0.67% |  92.179 us | 0.13% |   2.901T |   5506x |  96.251 us | rel 1.19e-13 |
|  sqrt |         Mesa_float64 | 267386880 |    452x |   1.426 ms | 1.07% |   1.413 ms | 1.08% | 189.225G |    452x |   1.428 ms |        0 ULP |
|   div |       uFP64_DualPipe | 150405120 |    354x | 208.265 us | 0.66% | 195.316 us | 0.51% | 770.059G |   2629x | 200.795 us |       finite |
|   div | CCCL_fp64emu_unp_mid | 267386880 |    378x |   1.043 ms | 0.19% |   1.030 ms | 0.17% | 259.630G |    505x |   1.031 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    394x | 951.270 us | 0.27% | 938.343 us | 0.26% | 284.956G |    556x | 937.962 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    328x |   1.864 ms | 0.12% |   1.850 ms | 0.11% | 144.505G |    328x |   1.852 ms | rel 1.76e-16 |
|   div |          Native_FP64 | 267386880 |    300x |   2.458 ms | 0.37% |   2.445 ms | 0.37% | 109.367G |    300x |   2.440 ms |        0 ULP |
|  sqrt |          Native_FP64 | 267386880 |    324x |   2.465 ms | 0.04% |   2.452 ms | 0.03% | 109.070G |    324x |   2.449 ms |        0 ULP |
| rsqrt |          Native_FP64 | 267386880 |    302x |   1.595 ms | 0.08% |   1.582 ms | 0.06% | 169.016G |    332x |   1.572 ms |        0 ULP |
|   div |          uFP64_Exact | 267386880 |    720x | 500.456 us | 2.31% | 486.983 us | 0.96% | 549.068G |   1041x | 502.973 us |        0 ULP |
|  sqrt |          uFP64_Exact | 267386880 |    412x | 378.303 us | 0.40% | 365.343 us | 0.35% | 731.880G |   1416x | 371.022 us |        0 ULP |
| rsqrt |          uFP64_Exact | 267386880 |     52x | 279.873 us | 0.46% | 266.556 us | 0.32% |   1.003T |   1923x | 267.778 us |        0 ULP |
|   div |   uFP64_Exact_Native | 267386880 |    426x | 509.896 us | 0.52% | 496.879 us | 0.23% | 538.133G |   1046x | 502.524 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 267386880 |    456x | 378.587 us | 0.39% | 365.515 us | 0.34% | 731.534G |   1413x | 371.250 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 267386880 |    100x | 279.403 us | 0.29% | 266.426 us | 0.25% |   1.004T |   1928x | 267.833 us |        0 ULP |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |        Native_FP64 | 133693440 |    300x |   4.775 ms | 0.27% |   4.761 ms | 0.26% |  28.078G |    300x |   4.757 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 133693440 |    322x |   5.101 ms | 0.02% |   5.088 ms | 0.02% |  26.277G |    322x |   5.060 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 133693440 |    314x |   5.076 ms | 0.03% |   5.062 ms | 0.02% |  26.411G |    314x |   5.059 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 133693440 |    310x |   8.312 ms | 0.02% |   8.298 ms | 0.02% |  16.112G |    310x |   8.295 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 133693440 |    346x |   2.599 ms | 0.05% |   2.585 ms | 0.03% |  51.728G |    346x |   2.582 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 133693440 |    302x |   2.760 ms | 0.05% |   2.746 ms | 0.03% |  48.682G |    302x |   2.744 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 133693440 |    612x |   3.205 ms | 0.22% |   3.191 ms | 0.02% |  41.900G |    612x |   3.188 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 133693440 |    478x |   3.160 ms | 0.12% |   3.146 ms | 0.03% |  42.501G |    478x |   3.143 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 133693440 |    486x |   3.160 ms | 0.04% |   3.146 ms | 0.03% |  42.501G |    486x |   3.143 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 133693440 |    386x |   4.339 ms | 0.03% |   4.324 ms | 0.02% |  30.917G |    386x |   4.322 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 133693440 |    476x |   4.035 ms | 0.03% |   4.021 ms | 0.02% |  33.250G |    476x |   4.018 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 133693440 |    322x |   5.863 ms | 0.02% |   5.849 ms | 0.02% |  22.859G |    322x |   5.846 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 133693440 |    454x |  13.449 ms | 0.01% |  13.434 ms | 0.01% |   9.952G |    454x |  13.432 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 133693440 |    362x |   2.178 ms | 0.06% |   2.163 ms | 0.03% |  61.811G |    362x |   2.160 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 133693440 |    352x |   2.405 ms | 0.06% |   2.390 ms | 0.03% |  55.931G |    352x |   2.388 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 133693440 |    302x |   1.613 ms | 0.09% |   1.598 ms | 0.06% |  83.646G |    329x |   1.595 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 133693440 |    330x |   3.360 ms | 0.04% |   3.346 ms | 0.02% |  39.960G |    330x |   3.343 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 133693440 |    486x |   6.038 ms | 0.03% |   6.023 ms | 0.02% |  22.196G |    486x |   6.021 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 133693440 |    534x |   9.964 ms | 0.02% |   9.949 ms | 0.01% |  13.438G |    534x |   9.945 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 133693440 |    388x |   4.931 ms | 0.03% |   4.916 ms | 0.02% |  27.195G |    388x |   4.914 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 133693440 |    316x |   5.254 ms | 1.19% |   5.237 ms | 0.02% |  25.531G |    316x |   5.234 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 133693440 |    354x |   5.251 ms | 0.03% |   5.237 ms | 0.02% |  25.530G |    354x |   5.234 ms |        0 ULP |                - |
| log1p |   Wide |        Native_FP64 | 133693440 |    572x |   8.507 ms | 0.02% |   8.493 ms | 0.01% |  15.741G |    572x |   8.490 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 133693440 |    300x |   2.768 ms | 0.05% |   2.753 ms | 0.03% |  48.555G |    300x |   2.751 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 133693440 |    318x |   2.930 ms | 0.05% |   2.915 ms | 0.03% |  45.859G |    318x |   2.913 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 133693440 |    378x |   3.702 ms | 0.04% |   3.688 ms | 0.03% |  36.254G |    378x |   3.685 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 133693440 |    320x |   3.367 ms | 0.04% |   3.353 ms | 0.03% |  39.878G |    320x |   3.349 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 133693440 |    384x |   3.366 ms | 0.04% |   3.352 ms | 0.03% |  39.889G |    384x |   3.349 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 133693440 |    310x |   5.642 ms | 0.06% |   5.627 ms | 0.06% |  23.757G |    310x |   5.624 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 133693440 |    304x |   4.807 ms | 0.03% |   4.793 ms | 0.02% |  27.894G |    304x |   4.790 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 133693440 |    332x |   6.041 ms | 0.02% |   6.027 ms | 0.02% |  22.183G |    332x |   6.024 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 133693440 |    416x |  13.622 ms | 0.01% |  13.607 ms | 0.01% |   9.825G |    416x |  13.605 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 133693440 |    320x |   2.353 ms | 0.05% |   2.339 ms | 0.03% |  57.163G |    320x |   2.336 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 133693440 |    440x |   2.576 ms | 0.05% |   2.562 ms | 0.03% |  52.182G |    440x |   2.559 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 133693440 |    396x |   6.472 ms | 0.02% |   6.457 ms | 0.01% |  20.704G |    396x |   6.454 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 133693440 |    342x |   3.531 ms | 0.04% |   3.517 ms | 0.02% |  38.019G |    342x |   3.514 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 133693440 |    334x |   6.221 ms | 0.02% |   6.207 ms | 0.01% |  21.540G |    334x |   6.204 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 133693440 |    304x |  10.136 ms | 0.01% |  10.122 ms | 0.01% |  13.209G |    304x |  10.119 ms |        0 ULP |                - |
|   log | Narrow |        uFP64_Exact | 133693440 |    542x |   3.476 ms | 0.54% |   3.462 ms | 0.54% |  38.618G |    542x |   3.474 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow |        uFP64_Exact | 133693440 |    326x |   3.568 ms | 0.34% |   3.553 ms | 0.34% |  37.624G |    326x |   3.555 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow |        uFP64_Exact | 133693440 |    336x |   3.780 ms | 0.09% |   3.765 ms | 0.08% |  35.508G |    336x |   3.765 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow |        uFP64_Exact | 133693440 |    410x |   5.824 ms | 0.17% |   5.810 ms | 0.17% |  23.012G |    410x |   5.748 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow |        uFP64_Exact | 133693440 |    468x |   1.679 ms | 0.54% |   1.665 ms | 0.53% |  80.296G |    468x |   1.677 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow |        uFP64_Exact | 133693440 |    330x |   1.850 ms | 0.43% |   1.835 ms | 0.43% |  72.856G |    330x |   1.838 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow |        uFP64_Exact | 133693440 |    500x |   3.426 ms | 0.37% |   3.412 ms | 0.37% |  39.183G |    500x |   3.411 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow |        uFP64_Exact | 133693440 |    402x |   4.407 ms | 0.52% |   4.393 ms | 0.52% |  30.436G |    402x |   4.401 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow |        uFP64_Exact | 133693440 |    424x |   4.025 ms | 0.48% |   4.011 ms | 0.48% |  33.335G |    424x |   4.002 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow |        uFP64_Exact | 133693440 |    558x |   9.886 ms | 0.49% |   9.872 ms | 0.49% |  13.543G |    558x |   9.887 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow |        uFP64_Exact | 133693440 |    442x |   6.989 ms | 0.29% |   6.975 ms | 0.29% |  19.169G |    442x |   6.973 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow |        uFP64_Exact | 133693440 |    580x |   8.483 ms | 0.35% |   8.469 ms | 0.35% |  15.787G |    580x |   8.472 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow |        uFP64_Exact | 133693440 |    468x |   9.965 ms | 0.23% |   9.951 ms | 0.23% |  13.436G |    468x |   9.945 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow |        uFP64_Exact | 133693440 |    442x |   2.705 ms | 0.65% |   2.690 ms | 0.66% |  49.692G |    442x |   2.706 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow |        uFP64_Exact | 133693440 |    424x |   3.155 ms | 0.18% |   3.140 ms | 0.18% |  42.576G |    424x |   3.144 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow |        uFP64_Exact | 133693440 |    360x |  10.327 ms | 0.19% |  10.312 ms | 0.19% |  12.965G |    360x |  10.302 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow |        uFP64_Exact | 133693440 |    368x |   4.407 ms | 0.68% |   4.393 ms | 0.68% |  30.434G |    368x |   4.411 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow |        uFP64_Exact | 133693440 |    488x |   6.422 ms | 0.30% |   6.408 ms | 0.30% |  20.865G |    488x |   6.414 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow |        uFP64_Exact | 133693440 |    358x |  10.084 ms | 0.21% |  10.070 ms | 0.20% |  13.277G |    358x |  10.060 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide |        uFP64_Exact | 133693440 |    334x |   4.248 ms | 0.10% |   4.233 ms | 0.09% |  31.584G |    334x |   4.284 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide |        uFP64_Exact | 133693440 |    352x |   4.465 ms | 0.08% |   4.451 ms | 0.08% |  30.038G |    352x |   4.448 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide |        uFP64_Exact | 133693440 |    344x |   4.735 ms | 0.09% |   4.720 ms | 0.09% |  28.325G |    344x |   4.716 ms | rel 2.68e-14 |   0.0010% (1354) |
| log1p |   Wide |        uFP64_Exact | 133693440 |    384x |   8.460 ms | 0.17% |   8.446 ms | 0.17% |  15.830G |    384x |   8.439 ms |        0 ULP |  0.0119% (15936) |
|   exp |   Wide |        uFP64_Exact | 133693440 |    448x |   1.753 ms | 0.65% |   1.739 ms | 0.66% |  76.895G |    448x |   1.751 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide |        uFP64_Exact | 133693440 |    354x |   2.731 ms | 0.17% |   2.717 ms | 0.17% |  49.213G |    354x |   2.684 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide |        uFP64_Exact | 133693440 |    440x |   7.301 ms | 0.09% |   7.286 ms | 0.09% |  18.349G |    440x |   7.275 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide |        uFP64_Exact | 133693440 |    454x |   7.146 ms | 0.35% |   7.133 ms | 0.35% |  18.743G |    454x |   7.131 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide |        uFP64_Exact | 133693440 |    434x |   7.097 ms | 0.33% |   7.083 ms | 0.33% |  18.875G |    434x |   7.076 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide |        uFP64_Exact | 133693440 |    530x |  14.037 ms | 0.29% |  14.023 ms | 0.29% |   9.534G |    530x |  14.033 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide |        uFP64_Exact | 133693440 |    460x |   8.273 ms | 0.32% |   8.258 ms | 0.32% |  16.189G |    460x |   8.255 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide |        uFP64_Exact | 133693440 |    534x |  15.100 ms | 0.26% |  15.086 ms | 0.26% |   8.862G |    534x |  15.060 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide |        uFP64_Exact | 133693440 |    464x |  12.015 ms | 0.09% |  12.001 ms | 0.09% |  11.140G |    464x |  11.993 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide |        uFP64_Exact | 133693440 |    408x |   2.774 ms | 0.71% |   2.759 ms | 0.72% |  48.449G |    408x |   2.777 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide |        uFP64_Exact | 133693440 |    442x |   3.116 ms | 0.19% |   3.101 ms | 0.18% |  43.108G |    442x |   3.106 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide |        uFP64_Exact | 133693440 |    444x |  10.657 ms | 0.18% |  10.642 ms | 0.18% |  12.563G |    444x |  10.632 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide |        uFP64_Exact | 133693440 |    324x |   8.473 ms | 0.04% |   8.459 ms | 0.04% |  15.805G |    324x |   8.454 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide |        uFP64_Exact | 133693440 |    438x |   9.922 ms | 0.13% |   9.907 ms | 0.12% |  13.495G |    438x |   9.896 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide |        uFP64_Exact | 133693440 |    400x |  37.468 ms | 0.22% |  37.453 ms | 0.22% |   3.570G |    400x |  37.435 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow |         uFP64_Fast | 133693440 |    556x |   1.255 ms | 1.34% |   1.241 ms | 1.36% | 107.763G |    556x |   1.264 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 133693440 |    354x |   1.259 ms | 0.24% |   1.244 ms | 0.16% | 107.429G |    418x |   1.249 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 133693440 |    326x |   1.303 ms | 0.17% |   1.289 ms | 0.15% | 103.755G |    404x |   1.293 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 133693440 |    356x |   1.334 ms | 0.19% |   1.320 ms | 0.17% | 101.268G |    394x |   1.324 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 133693440 |    324x |   1.254 ms | 0.24% |   1.240 ms | 0.22% | 107.817G |    420x |   1.243 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 133693440 |    344x |   1.255 ms | 0.22% |   1.241 ms | 0.20% | 107.744G |    420x |   1.243 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 133693440 |    362x |   1.277 ms | 0.29% |   1.263 ms | 0.28% | 105.862G |    411x |   1.268 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 133693440 |     10x | 991.779 us | 0.12% | 976.896 us | 0.00% | 136.855G |    531x | 975.837 us | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 133693440 |    374x | 978.299 us | 0.31% | 963.781 us | 0.27% | 138.718G |    538x | 968.142 us | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 133693440 |    352x |   1.607 ms | 0.13% |   1.593 ms | 0.10% |  83.935G |    352x |   1.598 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 133693440 |    320x |   2.502 ms | 0.15% |   2.488 ms | 0.14% |  53.740G |    320x |   2.489 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 133693440 |    300x |   1.998 ms | 0.09% |   1.984 ms | 0.07% |  67.403G |    300x |   1.990 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 133693440 |    316x |   3.779 ms | 0.09% |   3.764 ms | 0.08% |  35.514G |    316x |   3.771 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 133693440 |    384x | 834.891 us | 1.64% | 820.373 us | 0.29% | 162.967G |    628x | 825.478 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 133693440 |    368x | 820.239 us | 0.23% | 805.994 us | 0.20% | 165.874G |    644x | 807.586 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 133693440 |    376x | 749.739 us | 0.25% | 735.656 us | 0.20% | 181.734G |    704x | 741.185 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 133693440 |    400x | 759.648 us | 0.29% | 745.196 us | 0.26% | 179.407G |    691x | 750.876 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 133693440 |    544x |   1.321 ms | 0.14% |   1.307 ms | 0.11% | 102.305G |    544x |   1.312 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 133693440 |    330x |   1.510 ms | 0.25% |   1.495 ms | 0.23% |  89.401G |    348x |   1.501 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 133693440 |    356x |   1.389 ms | 0.64% |   1.375 ms | 0.63% |  97.220G |    381x |   1.374 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 133693440 |    342x |   1.376 ms | 0.46% |   1.363 ms | 0.46% |  98.060G |    383x |   1.364 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 133693440 |    390x |   1.423 ms | 0.55% |   1.410 ms | 0.55% |  94.824G |    390x |   1.411 ms | rel 2.22e-14 |                - |
| log1p |   Wide |         uFP64_Fast | 133693440 |    320x |   2.220 ms | 0.07% |   2.207 ms | 0.06% |  60.580G |    320x |   2.207 ms | rel 4.58e-15 |                - |
|   exp |   Wide |         uFP64_Fast | 133693440 |    314x |   1.340 ms | 0.14% |   1.327 ms | 0.12% | 100.724G |    390x |   1.329 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 133693440 |    332x |   1.344 ms | 0.16% |   1.331 ms | 0.14% | 100.414G |    390x |   1.332 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 133693440 |    328x |   2.219 ms | 0.50% |   2.206 ms | 0.50% |  60.594G |    328x |   2.203 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 133693440 |    322x |   2.869 ms | 0.18% |   2.856 ms | 0.18% |  46.810G |    322x |   2.858 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 133693440 |    314x |   2.829 ms | 0.08% |   2.816 ms | 0.07% |  47.473G |    314x |   2.816 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 133693440 |    430x |   3.290 ms | 0.07% |   3.276 ms | 0.07% |  40.805G |    430x |   3.277 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 133693440 |    328x |   2.335 ms | 0.19% |   2.322 ms | 0.18% |  57.567G |    328x |   2.321 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 133693440 |    352x |   2.878 ms | 0.32% |   2.865 ms | 0.32% |  46.661G |    352x |   2.866 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 133693440 |    372x |   4.076 ms | 0.06% |   4.063 ms | 0.06% |  32.907G |    372x |   4.069 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 133693440 |    546x | 875.319 us | 0.37% | 862.096 us | 0.36% | 155.080G |    598x | 868.645 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 133693440 |    326x | 811.754 us | 0.18% | 798.821 us | 0.16% | 167.363G |    644x | 800.081 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 133693440 |    334x |   2.065 ms | 0.79% |   2.052 ms | 0.79% |  65.145G |    334x |   2.046 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 133693440 |    498x |   1.992 ms | 0.75% |   1.979 ms | 0.75% |  67.562G |    498x |   1.985 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 133693440 |    376x |   1.423 ms | 0.81% |   1.410 ms | 0.81% |  94.805G |    376x |   1.420 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 133693440 |    390x |   7.235 ms | 0.14% |   7.222 ms | 0.14% |  18.512G |    390x |   7.222 ms | rel 3.59e-16 |                - |
|   log | Narrow | uFP64_Exact_Native | 133693440 |    490x |   3.479 ms | 0.09% |   3.465 ms | 0.09% |  38.582G |    490x |   3.462 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow | uFP64_Exact_Native | 133693440 |    368x |   3.553 ms | 0.12% |   3.538 ms | 0.11% |  37.784G |    368x |   3.536 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow | uFP64_Exact_Native | 133693440 |    360x |   3.795 ms | 0.09% |   3.781 ms | 0.09% |  35.363G |    360x |   3.779 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow | uFP64_Exact_Native | 133693440 |    378x |   5.826 ms | 0.38% |   5.811 ms | 0.38% |  23.005G |    378x |   5.800 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow | uFP64_Exact_Native | 133693440 |    448x |   1.696 ms | 0.70% |   1.682 ms | 0.70% |  79.495G |    448x |   1.694 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow | uFP64_Exact_Native | 133693440 |    330x |   1.862 ms | 0.41% |   1.848 ms | 0.41% |  72.345G |    330x |   1.851 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow | uFP64_Exact_Native | 133693440 |    464x |   3.428 ms | 0.39% |   3.413 ms | 0.37% |  39.173G |    464x |   3.409 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow | uFP64_Exact_Native | 133693440 |    460x |   4.455 ms | 0.38% |   4.442 ms | 0.38% |  30.101G |    460x |   4.436 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow | uFP64_Exact_Native | 133693440 |    402x |   4.070 ms | 0.47% |   4.055 ms | 0.47% |  32.968G |    402x |   4.046 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow | uFP64_Exact_Native | 133693440 |    592x |   9.837 ms | 0.50% |   9.822 ms | 0.50% |  13.611G |    592x |   9.833 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow | uFP64_Exact_Native | 133693440 |    536x |   6.995 ms | 0.25% |   6.981 ms | 0.25% |  19.151G |    536x |   6.975 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow | uFP64_Exact_Native | 133693440 |    602x |   8.512 ms | 0.32% |   8.497 ms | 0.32% |  15.734G |    602x |   8.496 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow | uFP64_Exact_Native | 133693440 |    432x |  10.043 ms | 0.18% |  10.028 ms | 0.18% |  13.332G |    432x |  10.024 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow | uFP64_Exact_Native | 133693440 |    440x |   2.721 ms | 0.65% |   2.707 ms | 0.65% |  49.395G |    440x |   2.721 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow | uFP64_Exact_Native | 133693440 |    360x |   3.163 ms | 0.18% |   3.148 ms | 0.18% |  42.466G |    360x |   3.152 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow | uFP64_Exact_Native | 133693440 |    366x |  10.408 ms | 0.16% |  10.393 ms | 0.16% |  12.864G |    366x |  10.337 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow | uFP64_Exact_Native | 133693440 |    414x |   4.418 ms | 0.63% |   4.403 ms | 0.63% |  30.361G |    414x |   4.419 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow | uFP64_Exact_Native | 133693440 |    568x |   6.467 ms | 0.30% |   6.452 ms | 0.30% |  20.721G |    568x |   6.460 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow | uFP64_Exact_Native | 133693440 |    422x |  10.146 ms | 0.18% |  10.132 ms | 0.18% |  13.196G |    422x |  10.124 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide | uFP64_Exact_Native | 133693440 |    342x |   4.253 ms | 0.08% |   4.239 ms | 0.08% |  31.538G |    342x |   4.237 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide | uFP64_Exact_Native | 133693440 |    316x |   4.409 ms | 0.09% |   4.394 ms | 0.08% |  30.424G |    316x |   4.392 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide | uFP64_Exact_Native | 133693440 |    392x |   4.677 ms | 0.09% |   4.663 ms | 0.08% |  28.671G |    392x |   4.658 ms | rel 2.68e-14 |   0.0010% (1354) |
| log1p |   Wide | uFP64_Exact_Native | 133693440 |    400x |   8.506 ms | 0.16% |   8.491 ms | 0.16% |  15.745G |    400x |   8.483 ms |        0 ULP |  0.0119% (15936) |
|   exp |   Wide | uFP64_Exact_Native | 133693440 |    422x |   1.755 ms | 0.65% |   1.741 ms | 0.66% |  76.798G |    422x |   1.754 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide | uFP64_Exact_Native | 133693440 |    430x |   2.728 ms | 0.08% |   2.714 ms | 0.07% |  49.262G |    430x |   2.709 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide | uFP64_Exact_Native | 133693440 |    368x |   7.286 ms | 0.19% |   7.272 ms | 0.19% |  18.385G |    368x |   7.260 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide | uFP64_Exact_Native | 133693440 |    504x |   7.076 ms | 0.34% |   7.061 ms | 0.34% |  18.935G |    504x |   7.056 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide | uFP64_Exact_Native | 133693440 |    518x |   7.022 ms | 0.34% |   7.007 ms | 0.34% |  19.079G |    518x |   7.003 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide | uFP64_Exact_Native | 133693440 |    658x |  14.066 ms | 0.29% |  14.051 ms | 0.29% |   9.515G |    658x |  14.056 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide | uFP64_Exact_Native | 133693440 |    606x |   8.271 ms | 0.30% |   8.256 ms | 0.30% |  16.193G |    606x |   8.257 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide | uFP64_Exact_Native | 133693440 |    520x |  15.060 ms | 0.25% |  15.045 ms | 0.25% |   8.886G |    520x |  15.020 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide | uFP64_Exact_Native | 133693440 |    410x |  12.066 ms | 0.10% |  12.051 ms | 0.10% |  11.094G |    410x |  12.045 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide | uFP64_Exact_Native | 133693440 |    394x |   2.770 ms | 0.73% |   2.756 ms | 0.73% |  48.517G |    394x |   2.773 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide | uFP64_Exact_Native | 133693440 |    362x |   3.115 ms | 0.35% |   3.100 ms | 0.20% |  43.124G |    362x |   3.103 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide | uFP64_Exact_Native | 133693440 |    432x |  10.648 ms | 0.19% |  10.633 ms | 0.19% |  12.573G |    432x |  10.622 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide | uFP64_Exact_Native | 133693440 |    382x |   8.475 ms | 0.04% |   8.460 ms | 0.04% |  15.802G |    382x |   8.455 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide | uFP64_Exact_Native | 133693440 |    446x |   9.933 ms | 0.13% |   9.918 ms | 0.13% |  13.479G |    446x |   9.908 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide | uFP64_Exact_Native | 133693440 |    394x |  38.026 ms | 0.22% |  38.011 ms | 0.22% |   3.517G |    394x |  38.001 ms | rel 3.59e-16 |   0.0032% (4253) |
