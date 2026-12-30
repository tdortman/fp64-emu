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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 2.334162ms GPU, 2.361908ms CPU, 0.83s total GPU, 0.85s total wall, 356x 
Pass: Batch: 2.331871ms GPU, 0.83s total GPU, 0.83s total wall, 356x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 2.334323ms GPU, 2.362759ms CPU, 0.86s total GPU, 0.88s total wall, 368x 
Pass: Batch: 2.331797ms GPU, 0.86s total GPU, 0.86s total wall, 368x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 2.334346ms GPU, 2.362121ms CPU, 0.86s total GPU, 0.88s total wall, 368x 
Pass: Batch: 2.331741ms GPU, 0.86s total GPU, 0.86s total wall, 368x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 2.333742ms GPU, 2.362426ms CPU, 1.11s total GPU, 1.14s total wall, 476x 
Pass: Batch: 2.331706ms GPU, 1.11s total GPU, 1.11s total wall, 476x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 2.543159ms GPU, 2.571540ms CPU, 0.84s total GPU, 0.86s total wall, 330x 
Pass: Batch: 2.540903ms GPU, 0.84s total GPU, 0.84s total wall, 330x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 2.543571ms GPU, 2.571422ms CPU, 1.11s total GPU, 1.14s total wall, 438x 
Pass: Batch: 2.540681ms GPU, 1.11s total GPU, 1.11s total wall, 438x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 2.543262ms GPU, 2.570942ms CPU, 0.86s total GPU, 0.88s total wall, 340x 
Pass: Batch: 2.540719ms GPU, 0.86s total GPU, 0.86s total wall, 340x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 2.543394ms GPU, 2.571015ms CPU, 0.80s total GPU, 0.82s total wall, 314x 
Pass: Batch: 2.540687ms GPU, 0.80s total GPU, 0.80s total wall, 314x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 2.882195ms GPU, 2.910379ms CPU, 2.10s total GPU, 2.14s total wall, 730x 
Pass: Batch: 2.894353ms GPU, 2.11s total GPU, 2.11s total wall, 730x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 2.894488ms GPU, 2.923063ms CPU, 1.81s total GPU, 1.84s total wall, 624x 
Pass: Batch: 2.909681ms GPU, 1.82s total GPU, 1.82s total wall, 624x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 2.910236ms GPU, 2.938916ms CPU, 2.78s total GPU, 2.83s total wall, 954x 
Pass: Batch: 2.921111ms GPU, 2.79s total GPU, 2.79s total wall, 954x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 2.924544ms GPU, 2.953835ms CPU, 2.21s total GPU, 2.25s total wall, 754x 
Pass: Batch: 2.930434ms GPU, 2.21s total GPU, 2.21s total wall, 754x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.545075ms GPU, 1.573011ms CPU, 0.56s total GPU, 0.58s total wall, 364x 
Pass: Batch: 1.569474ms GPU, 0.57s total GPU, 0.57s total wall, 364x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.544741ms GPU, 1.572492ms CPU, 0.56s total GPU, 0.58s total wall, 360x 
Pass: Batch: 1.570959ms GPU, 0.57s total GPU, 0.57s total wall, 360x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.550873ms GPU, 1.578685ms CPU, 0.60s total GPU, 0.62s total wall, 386x 
Pass: Batch: 1.574291ms GPU, 0.61s total GPU, 0.61s total wall, 386x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.560440ms GPU, 1.588622ms CPU, 0.71s total GPU, 0.74s total wall, 456x 
Pass: Batch: 1.577869ms GPU, 0.72s total GPU, 0.72s total wall, 456x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 2.894652ms GPU, 2.923414ms CPU, 2.57s total GPU, 2.62s total wall, 888x 
Pass: Batch: 2.899502ms GPU, 2.57s total GPU, 2.57s total wall, 888x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 2.894238ms GPU, 2.922895ms CPU, 2.22s total GPU, 2.26s total wall, 766x 
Pass: Batch: 2.902118ms GPU, 2.22s total GPU, 2.22s total wall, 766x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 2.894987ms GPU, 2.923977ms CPU, 2.63s total GPU, 2.68s total wall, 908x 
Pass: Batch: 2.899897ms GPU, 2.63s total GPU, 2.63s total wall, 908x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 2.897252ms GPU, 2.925987ms CPU, 2.71s total GPU, 2.76s total wall, 934x 
Pass: Batch: 2.900485ms GPU, 2.71s total GPU, 2.71s total wall, 934x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 1.480329ms GPU, 1.508138ms CPU, 0.79s total GPU, 0.82s total wall, 534x 
Pass: Batch: 1.467672ms GPU, 0.78s total GPU, 0.78s total wall, 534x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 1.469672ms GPU, 1.497203ms CPU, 0.68s total GPU, 0.70s total wall, 462x 
Pass: Batch: 1.467718ms GPU, 0.68s total GPU, 0.68s total wall, 462x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 1.469527ms GPU, 1.497283ms CPU, 0.59s total GPU, 0.62s total wall, 404x 
Pass: Batch: 1.467530ms GPU, 0.59s total GPU, 0.59s total wall, 404x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 1.470295ms GPU, 1.497983ms CPU, 0.53s total GPU, 0.55s total wall, 360x 
Pass: Batch: 1.467636ms GPU, 0.53s total GPU, 0.53s total wall, 360x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.769809ms GPU, 0.798122ms CPU, 0.55s total GPU, 0.58s total wall, 708x 
Pass: Batch: 0.797228ms GPU, 0.56s total GPU, 0.56s total wall, 708x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.769296ms GPU, 0.797376ms CPU, 0.36s total GPU, 0.38s total wall, 464x 
Pass: Batch: 0.791047ms GPU, 0.53s total GPU, 0.53s total wall, 676x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.771261ms GPU, 0.799414ms CPU, 0.46s total GPU, 0.49s total wall, 598x 
Pass: Batch: 0.794887ms GPU, 0.53s total GPU, 0.53s total wall, 673x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.771014ms GPU, 0.799926ms CPU, 0.34s total GPU, 0.37s total wall, 444x 
Pass: Batch: 0.788994ms GPU, 0.53s total GPU, 0.53s total wall, 673x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.195607ms GPU, 3.224029ms CPU, 1.96s total GPU, 1.99s total wall, 612x 
Pass: Batch: 3.202745ms GPU, 1.96s total GPU, 1.96s total wall, 612x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.195792ms GPU, 3.224066ms CPU, 3.16s total GPU, 3.22s total wall, 990x 
Pass: Batch: 3.204248ms GPU, 3.17s total GPU, 3.17s total wall, 990x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.196801ms GPU, 3.225149ms CPU, 3.31s total GPU, 3.37s total wall, 1036x 
Pass: Batch: 3.206234ms GPU, 3.32s total GPU, 3.32s total wall, 1036x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.194679ms GPU, 3.223071ms CPU, 2.79s total GPU, 2.84s total wall, 874x 
Pass: Batch: 3.207954ms GPU, 2.80s total GPU, 2.80s total wall, 874x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.634399ms GPU, 7.663226ms CPU, 6.00s total GPU, 6.04s total wall, 786x 
Pass: Batch: 7.651501ms GPU, 6.01s total GPU, 6.01s total wall, 786x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.642590ms GPU, 7.671128ms CPU, 6.22s total GPU, 6.27s total wall, 814x 
Pass: Batch: 7.652546ms GPU, 6.23s total GPU, 6.23s total wall, 814x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.661888ms GPU, 7.690301ms CPU, 6.14s total GPU, 6.19s total wall, 802x 
Pass: Batch: 7.675571ms GPU, 6.16s total GPU, 6.16s total wall, 802x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.692857ms GPU, 7.721399ms CPU, 6.05s total GPU, 6.09s total wall, 786x 
Pass: Batch: 7.708910ms GPU, 6.06s total GPU, 6.06s total wall, 786x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.635078ms GPU, 0.663275ms CPU, 0.27s total GPU, 0.29s total wall, 426x 
Pass: Batch: 0.647743ms GPU, 0.53s total GPU, 0.53s total wall, 818x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 1.099172ms GPU, 1.127182ms CPU, 1.58s total GPU, 1.66s total wall, 1440x 
Pass: Batch: 1.104045ms GPU, 1.59s total GPU, 1.59s total wall, 1440x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 2.507918ms GPU, 2.536304ms CPU, 3.94s total GPU, 4.02s total wall, 1570x 
Pass: Batch: 2.514350ms GPU, 3.95s total GPU, 3.95s total wall, 1570x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 3.746607ms GPU, 3.775290ms CPU, 3.32s total GPU, 3.37s total wall, 886x 
Pass: Batch: 3.748133ms GPU, 3.32s total GPU, 3.32s total wall, 886x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.560278ms GPU, 0.587985ms CPU, 0.34s total GPU, 0.37s total wall, 606x 
Pass: Batch: 0.572721ms GPU, 0.53s total GPU, 0.53s total wall, 919x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 1.035790ms GPU, 1.063860ms CPU, 1.55s total GPU, 1.63s total wall, 1496x 
Pass: Batch: 1.040296ms GPU, 1.56s total GPU, 1.56s total wall, 1496x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 2.471981ms GPU, 2.500321ms CPU, 3.40s total GPU, 3.47s total wall, 1374x 
Pass: Batch: 2.476765ms GPU, 3.40s total GPU, 3.40s total wall, 1374x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 3.742313ms GPU, 3.771123ms CPU, 3.10s total GPU, 3.14s total wall, 828x 
Pass: Batch: 3.748942ms GPU, 3.10s total GPU, 3.10s total wall, 828x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.503935ms GPU, 0.531788ms CPU, 0.23s total GPU, 0.25s total wall, 452x 
Pass: Batch: 0.516878ms GPU, 0.53s total GPU, 0.53s total wall, 1028x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.956685ms GPU, 0.984440ms CPU, 1.40s total GPU, 1.48s total wall, 1468x 
Pass: Batch: 0.958946ms GPU, 1.41s total GPU, 1.41s total wall, 1468x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 2.196079ms GPU, 2.224416ms CPU, 3.42s total GPU, 3.51s total wall, 1558x 
Pass: Batch: 2.204641ms GPU, 3.43s total GPU, 3.43s total wall, 1558x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 3.213972ms GPU, 3.242114ms CPU, 2.28s total GPU, 2.31s total wall, 708x 
Pass: Batch: 3.218741ms GPU, 2.28s total GPU, 2.28s total wall, 708x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 1.297739ms GPU, 1.326579ms CPU, 1.38s total GPU, 1.44s total wall, 1064x 
Pass: Batch: 1.303017ms GPU, 1.39s total GPU, 1.39s total wall, 1064x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 1.878379ms GPU, 1.906050ms CPU, 0.82s total GPU, 0.84s total wall, 436x 
Pass: Batch: 1.873586ms GPU, 0.82s total GPU, 0.82s total wall, 436x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 1.875999ms GPU, 1.903806ms CPU, 1.04s total GPU, 1.07s total wall, 552x 
Pass: Batch: 1.873438ms GPU, 1.03s total GPU, 1.03s total wall, 552x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 1.876437ms GPU, 1.904307ms CPU, 0.94s total GPU, 0.97s total wall, 502x 
Pass: Batch: 1.873760ms GPU, 0.94s total GPU, 0.94s total wall, 502x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 1.875633ms GPU, 1.903246ms CPU, 0.94s total GPU, 0.96s total wall, 500x 
Pass: Batch: 1.873407ms GPU, 0.94s total GPU, 0.94s total wall, 500x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 3.223206ms GPU, 3.252557ms CPU, 3.60s total GPU, 3.67s total wall, 1118x 
Pass: Batch: 3.247816ms GPU, 3.63s total GPU, 3.63s total wall, 1118x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 3.224098ms GPU, 3.252930ms CPU, 3.69s total GPU, 3.76s total wall, 1146x 
Pass: Batch: 3.249087ms GPU, 3.72s total GPU, 3.72s total wall, 1146x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 3.223478ms GPU, 3.252385ms CPU, 3.69s total GPU, 3.76s total wall, 1146x 
Pass: Batch: 3.248469ms GPU, 3.72s total GPU, 3.72s total wall, 1146x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 3.219193ms GPU, 3.248205ms CPU, 4.14s total GPU, 4.21s total wall, 1286x 
Pass: Batch: 3.239132ms GPU, 4.17s total GPU, 4.17s total wall, 1286x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.900409ms GPU, 1.928857ms CPU, 1.67s total GPU, 1.72s total wall, 878x 
Pass: Batch: 1.921295ms GPU, 1.69s total GPU, 1.69s total wall, 878x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.900319ms GPU, 1.929419ms CPU, 1.58s total GPU, 1.63s total wall, 834x 
Pass: Batch: 1.926318ms GPU, 1.61s total GPU, 1.61s total wall, 834x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.899965ms GPU, 1.929025ms CPU, 1.61s total GPU, 1.66s total wall, 850x 
Pass: Batch: 1.927169ms GPU, 1.64s total GPU, 1.64s total wall, 850x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.900339ms GPU, 1.928973ms CPU, 1.58s total GPU, 1.62s total wall, 830x 
Pass: Batch: 1.928054ms GPU, 1.60s total GPU, 1.60s total wall, 830x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.975750ms GPU, 3.004331ms CPU, 1.77s total GPU, 1.81s total wall, 596x 
Pass: Batch: 3.002693ms GPU, 1.79s total GPU, 1.79s total wall, 596x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.982500ms GPU, 3.011259ms CPU, 2.58s total GPU, 2.63s total wall, 866x 
Pass: Batch: 3.003303ms GPU, 2.60s total GPU, 2.60s total wall, 866x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.979038ms GPU, 3.008325ms CPU, 2.64s total GPU, 2.69s total wall, 886x 
Pass: Batch: 3.001367ms GPU, 2.66s total GPU, 2.66s total wall, 886x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.975288ms GPU, 3.003894ms CPU, 1.84s total GPU, 1.88s total wall, 620x 
Pass: Batch: 2.996537ms GPU, 1.86s total GPU, 1.86s total wall, 620x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.732950ms GPU, 0.761877ms CPU, 0.38s total GPU, 0.41s total wall, 518x 
Pass: Batch: 0.770678ms GPU, 0.54s total GPU, 0.54s total wall, 703x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 4.516106ms GPU, 4.544924ms CPU, 7.03s total GPU, 7.11s total wall, 1556x 
Pass: Batch: 4.532351ms GPU, 7.05s total GPU, 7.05s total wall, 1556x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 4.900025ms GPU, 4.929364ms CPU, 6.10s total GPU, 6.16s total wall, 1244x 
Pass: Batch: 4.921299ms GPU, 6.12s total GPU, 6.12s total wall, 1244x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 4.899923ms GPU, 4.929177ms CPU, 6.45s total GPU, 6.52s total wall, 1316x 
Pass: Batch: 4.925141ms GPU, 6.48s total GPU, 6.48s total wall, 1316x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.675694ms GPU, 0.704595ms CPU, 0.28s total GPU, 0.30s total wall, 416x 
Pass: Batch: 0.702445ms GPU, 0.54s total GPU, 0.54s total wall, 762x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 3.901864ms GPU, 3.931031ms CPU, 5.92s total GPU, 6.00s total wall, 1516x 
Pass: Batch: 3.919756ms GPU, 5.94s total GPU, 5.94s total wall, 1516x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.169816ms GPU, 4.198941ms CPU, 5.01s total GPU, 5.08s total wall, 1202x 
Pass: Batch: 4.191706ms GPU, 5.04s total GPU, 5.04s total wall, 1202x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.172180ms GPU, 4.200874ms CPU, 5.72s total GPU, 5.79s total wall, 1370x 
Pass: Batch: 4.192281ms GPU, 5.74s total GPU, 5.74s total wall, 1370x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.891703ms GPU, 0.920317ms CPU, 0.52s total GPU, 0.56s total wall, 588x 
Pass: Batch: 0.933386ms GPU, 0.55s total GPU, 0.55s total wall, 588x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 23.035747ms GPU, 23.063729ms CPU, 8.11s total GPU, 8.13s total wall, 352x 
Pass: Batch: 23.029344ms GPU, 8.11s total GPU, 8.11s total wall, 352x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 23.032766ms GPU, 23.060747ms CPU, 11.61s total GPU, 11.64s total wall, 504x 
Pass: Batch: 23.029214ms GPU, 11.61s total GPU, 11.61s total wall, 504x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 23.032739ms GPU, 23.061109ms CPU, 9.86s total GPU, 9.88s total wall, 428x 
Pass: Batch: 23.029127ms GPU, 9.86s total GPU, 9.86s total wall, 428x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 23.032847ms GPU, 23.060991ms CPU, 11.15s total GPU, 11.17s total wall, 484x 
Pass: Batch: 23.029181ms GPU, 11.15s total GPU, 11.15s total wall, 484x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 17.265461ms GPU, 17.296289ms CPU, 7.29s total GPU, 7.31s total wall, 422x 
Pass: Batch: 17.261750ms GPU, 7.28s total GPU, 7.28s total wall, 422x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 17.266106ms GPU, 17.296964ms CPU, 7.18s total GPU, 7.21s total wall, 416x 
Pass: Batch: 17.261882ms GPU, 7.18s total GPU, 7.18s total wall, 416x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 17.265996ms GPU, 17.296853ms CPU, 8.18s total GPU, 8.21s total wall, 474x 
Pass: Batch: 17.261851ms GPU, 8.18s total GPU, 8.18s total wall, 474x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 17.265807ms GPU, 17.296225ms CPU, 8.53s total GPU, 8.56s total wall, 494x 
Pass: Batch: 17.261804ms GPU, 8.53s total GPU, 8.53s total wall, 494x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 16.568311ms GPU, 16.600017ms CPU, 14.96s total GPU, 15.01s total wall, 903x 
Warn: Current measurement timed out (15.07s) before accumulating min_samples (900 < 903)
Pass: Batch: 16.746161ms GPU, 15.07s total GPU, 15.07s total wall, 900x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 16.865651ms GPU, 16.896755ms CPU, 14.96s total GPU, 15.01s total wall, 887x 
Pass: Batch: 16.928062ms GPU, 15.02s total GPU, 15.02s total wall, 887x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 16.992121ms GPU, 17.023612ms CPU, 14.95s total GPU, 15.00s total wall, 880x 
Pass: Batch: 17.060173ms GPU, 15.01s total GPU, 15.01s total wall, 880x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 17.088031ms GPU, 17.118973ms CPU, 14.95s total GPU, 15.00s total wall, 875x 
Pass: Batch: 17.113262ms GPU, 14.97s total GPU, 14.97s total wall, 875x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.191208ms GPU, 4.219422ms CPU, 3.39s total GPU, 3.44s total wall, 810x 
Pass: Batch: 4.199227ms GPU, 3.40s total GPU, 3.40s total wall, 810x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.193006ms GPU, 4.221238ms CPU, 3.50s total GPU, 3.54s total wall, 834x 
Pass: Batch: 4.200294ms GPU, 3.50s total GPU, 3.50s total wall, 834x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.194672ms GPU, 4.222793ms CPU, 2.91s total GPU, 2.95s total wall, 694x 
Pass: Batch: 4.201285ms GPU, 2.92s total GPU, 2.92s total wall, 694x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.195355ms GPU, 4.223070ms CPU, 3.78s total GPU, 3.82s total wall, 900x 
Pass: Batch: 4.201133ms GPU, 3.78s total GPU, 3.78s total wall, 900x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.114547ms GPU, 4.142752ms CPU, 4.08s total GPU, 4.13s total wall, 992x 
Pass: Batch: 4.121505ms GPU, 4.09s total GPU, 4.09s total wall, 992x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.119351ms GPU, 4.147987ms CPU, 4.34s total GPU, 4.40s total wall, 1054x 
Pass: Batch: 4.125937ms GPU, 4.35s total GPU, 4.35s total wall, 1054x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.120679ms GPU, 4.148858ms CPU, 3.87s total GPU, 3.91s total wall, 938x 
Pass: Batch: 4.127636ms GPU, 3.87s total GPU, 3.87s total wall, 938x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.122783ms GPU, 4.151490ms CPU, 4.11s total GPU, 4.16s total wall, 996x 
Pass: Batch: 4.130398ms GPU, 4.11s total GPU, 4.11s total wall, 996x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.846405ms GPU, 30.875379ms CPU, 14.99s total GPU, 15.02s total wall, 486x 
Pass: Batch: 30.836215ms GPU, 14.99s total GPU, 14.99s total wall, 486x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.837211ms GPU, 30.866610ms CPU, 14.99s total GPU, 15.01s total wall, 486x 
Pass: Batch: 30.835099ms GPU, 14.99s total GPU, 14.99s total wall, 486x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.838465ms GPU, 30.867254ms CPU, 14.99s total GPU, 15.01s total wall, 486x 
Pass: Batch: 30.835747ms GPU, 14.99s total GPU, 14.99s total wall, 486x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.839739ms GPU, 30.869044ms CPU, 14.99s total GPU, 15.01s total wall, 486x 
Pass: Batch: 30.835926ms GPU, 14.99s total GPU, 14.99s total wall, 486x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 3.659169ms GPU, 3.689827ms CPU, 2.42s total GPU, 2.46s total wall, 662x 
Pass: Batch: 3.671278ms GPU, 2.43s total GPU, 2.43s total wall, 662x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 7.072951ms GPU, 7.103433ms CPU, 12.79s total GPU, 12.89s total wall, 1808x 
Pass: Batch: 7.074939ms GPU, 12.79s total GPU, 12.79s total wall, 1808x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 15.142357ms GPU, 15.173309ms CPU, 14.95s total GPU, 15.00s total wall, 987x 
Pass: Batch: 15.151800ms GPU, 14.95s total GPU, 14.96s total wall, 987x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 17.339072ms GPU, 17.433530ms CPU, 14.50s total GPU, 14.60s total wall, 836x 
Pass: Batch: 17.338408ms GPU, 14.49s total GPU, 14.50s total wall, 836x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 3.693377ms GPU, 3.723812ms CPU, 3.49s total GPU, 3.54s total wall, 944x 
Pass: Batch: 3.699924ms GPU, 3.49s total GPU, 3.49s total wall, 944x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 7.142274ms GPU, 7.172783ms CPU, 12.00s total GPU, 12.09s total wall, 1680x 
Pass: Batch: 7.140034ms GPU, 12.00s total GPU, 12.00s total wall, 1680x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 15.446103ms GPU, 15.478106ms CPU, 14.95s total GPU, 15.01s total wall, 968x 
Pass: Batch: 15.454303ms GPU, 14.96s total GPU, 14.96s total wall, 968x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 16.957754ms GPU, 16.989399ms CPU, 14.96s total GPU, 15.01s total wall, 882x 
Pass: Batch: 16.961852ms GPU, 14.96s total GPU, 14.96s total wall, 882x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 4.387192ms GPU, 4.415166ms CPU, 1.73s total GPU, 1.75s total wall, 394x 
Pass: Batch: 4.383372ms GPU, 1.73s total GPU, 1.73s total wall, 394x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 4.385164ms GPU, 4.412798ms CPU, 1.71s total GPU, 1.73s total wall, 390x 
Pass: Batch: 4.383324ms GPU, 1.71s total GPU, 1.71s total wall, 390x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 4.385772ms GPU, 4.413633ms CPU, 1.74s total GPU, 1.76s total wall, 396x 
Pass: Batch: 4.383147ms GPU, 1.74s total GPU, 1.74s total wall, 396x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 4.385275ms GPU, 4.412812ms CPU, 1.54s total GPU, 1.56s total wall, 352x 
Pass: Batch: 4.383558ms GPU, 1.54s total GPU, 1.54s total wall, 352x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 5.884267ms GPU, 5.913489ms CPU, 4.50s total GPU, 4.54s total wall, 764x 
Pass: Batch: 5.918203ms GPU, 4.52s total GPU, 4.52s total wall, 764x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 5.931798ms GPU, 5.962095ms CPU, 4.38s total GPU, 4.42s total wall, 738x 
Pass: Batch: 5.951572ms GPU, 4.39s total GPU, 4.39s total wall, 738x
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 6.010430ms GPU, 6.039676ms CPU, 4.54s total GPU, 4.59s total wall, 756x 
Pass: Batch: 6.029356ms GPU, 4.56s total GPU, 4.56s total wall, 756x
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 6.205200ms GPU, 6.234017ms CPU, 6.57s total GPU, 6.62s total wall, 1058x 
Pass: Batch: 6.226907ms GPU, 6.59s total GPU, 6.59s total wall, 1058x
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 3.281128ms GPU, 3.310021ms CPU, 3.15s total GPU, 3.20s total wall, 960x 
Pass: Batch: 3.296026ms GPU, 3.16s total GPU, 3.16s total wall, 960x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 3.294161ms GPU, 3.323141ms CPU, 3.48s total GPU, 3.54s total wall, 1056x 
Pass: Batch: 3.313183ms GPU, 3.50s total GPU, 3.50s total wall, 1056x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 3.336401ms GPU, 3.365047ms CPU, 3.64s total GPU, 3.70s total wall, 1090x 
Pass: Batch: 3.353841ms GPU, 3.66s total GPU, 3.66s total wall, 1090x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 3.433867ms GPU, 3.462968ms CPU, 3.55s total GPU, 3.61s total wall, 1034x 
Pass: Batch: 3.454216ms GPU, 3.57s total GPU, 3.57s total wall, 1034x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 58.192833ms GPU, 58.223173ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.188182ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 58.190804ms GPU, 58.221795ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.189096ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 58.191136ms GPU, 58.222977ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.189029ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 58.191725ms GPU, 58.222594ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.188865ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.200265ms GPU, 6.228902ms CPU, 2.89s total GPU, 2.91s total wall, 466x 
Pass: Batch: 6.237064ms GPU, 2.91s total GPU, 2.91s total wall, 466x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.251954ms GPU, 6.280406ms CPU, 3.54s total GPU, 3.57s total wall, 566x 
Pass: Batch: 6.284657ms GPU, 3.56s total GPU, 3.56s total wall, 566x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.281300ms GPU, 6.309620ms CPU, 3.73s total GPU, 3.76s total wall, 594x 
Pass: Batch: 6.312760ms GPU, 3.75s total GPU, 3.75s total wall, 594x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.313538ms GPU, 6.342594ms CPU, 4.75s total GPU, 4.79s total wall, 752x 
Pass: Batch: 6.347842ms GPU, 4.77s total GPU, 4.77s total wall, 752x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 1.101398ms GPU, 1.130184ms CPU, 0.36s total GPU, 0.38s total wall, 330x 
Pass: Batch: 1.129813ms GPU, 0.53s total GPU, 0.53s total wall, 470x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 6.758573ms GPU, 6.787179ms CPU, 7.80s total GPU, 7.86s total wall, 1154x 
Pass: Batch: 6.784222ms GPU, 7.83s total GPU, 7.83s total wall, 1154x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 9.514411ms GPU, 9.543630ms CPU, 8.75s total GPU, 8.80s total wall, 920x 
Pass: Batch: 9.549980ms GPU, 8.79s total GPU, 8.79s total wall, 920x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 9.508953ms GPU, 9.537401ms CPU, 4.51s total GPU, 4.53s total wall, 474x 
Pass: Batch: 9.522388ms GPU, 4.51s total GPU, 4.51s total wall, 474x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.707172ms GPU, 0.736188ms CPU, 0.36s total GPU, 0.39s total wall, 512x 
Pass: Batch: 0.739889ms GPU, 0.54s total GPU, 0.54s total wall, 736x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.746879ms GPU, 0.775828ms CPU, 0.32s total GPU, 0.34s total wall, 426x 
Pass: Batch: 0.774816ms GPU, 0.54s total GPU, 0.54s total wall, 691x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.682912ms GPU, 0.711601ms CPU, 0.37s total GPU, 0.40s total wall, 538x 
Pass: Batch: 0.712146ms GPU, 0.54s total GPU, 0.54s total wall, 753x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA A40

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Horner | 503316480 |    356x |   2.362 ms | 0.15% |   2.334 ms | 0.11% | 215.630G |    356x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    368x |   2.363 ms | 0.52% |   2.334 ms | 0.32% | 215.616G |    368x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    368x |   2.362 ms | 0.32% |   2.334 ms | 0.30% | 215.613G |    368x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    476x |   2.362 ms | 0.54% |   2.334 ms | 0.01% | 215.669G |    476x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    330x |   2.572 ms | 0.29% |   2.543 ms | 0.23% | 197.910G |    330x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    438x |   2.571 ms | 0.43% |   2.544 ms | 0.41% | 197.878G |    438x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    340x |   2.571 ms | 0.40% |   2.543 ms | 0.40% | 197.902G |    340x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    314x |   2.571 ms | 0.33% |   2.543 ms | 0.32% | 197.892G |    314x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    730x |   2.910 ms | 1.05% |   2.882 ms | 1.06% | 174.630G |    730x |   2.894 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    624x |   2.923 ms | 0.87% |   2.894 ms | 0.86% | 173.888G |    624x |   2.910 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    954x |   2.939 ms | 0.77% |   2.910 ms | 0.76% | 172.947G |    954x |   2.921 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    754x |   2.954 ms | 0.98% |   2.925 ms | 0.93% | 172.101G |    754x |   2.930 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    364x |   1.573 ms | 1.14% |   1.545 ms | 1.13% | 325.755G |    364x |   1.569 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    360x |   1.572 ms | 1.12% |   1.545 ms | 1.13% | 325.826G |    360x |   1.571 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    386x |   1.579 ms | 1.31% |   1.551 ms | 1.30% | 324.537G |    386x |   1.574 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    456x |   1.589 ms | 1.45% |   1.560 ms | 1.43% | 322.548G |    456x |   1.578 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    888x |   2.923 ms | 0.72% |   2.895 ms | 0.72% | 173.878G |    888x |   2.900 ms |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    766x |   2.923 ms | 0.87% |   2.894 ms | 0.86% | 173.903G |    766x |   2.902 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    908x |   2.924 ms | 0.84% |   2.895 ms | 0.83% | 173.858G |    908x |   2.900 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    934x |   2.926 ms | 0.70% |   2.897 ms | 0.70% | 173.722G |    934x |   2.900 ms |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    534x |   1.508 ms | 1.67% |   1.480 ms | 1.69% | 340.003G |    534x |   1.468 ms |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    462x |   1.497 ms | 0.27% |   1.470 ms | 0.21% | 342.468G |    462x |   1.468 ms |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    404x |   1.497 ms | 0.23% |   1.470 ms | 0.09% | 342.502G |    404x |   1.468 ms |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    360x |   1.498 ms | 0.75% |   1.470 ms | 0.73% | 342.323G |    360x |   1.468 ms |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    708x | 798.122 us | 1.44% | 769.809 us | 1.45% | 653.820G |    708x | 797.228 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    464x | 797.376 us | 1.00% | 769.296 us | 1.00% | 654.256G |    676x | 791.047 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    598x | 799.414 us | 0.79% | 771.261 us | 0.72% | 652.589G |    673x | 794.887 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    444x | 799.926 us | 1.95% | 771.014 us | 1.18% | 652.798G |    673x | 788.994 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    612x |   3.224 ms | 1.06% |   3.196 ms | 1.06% | 157.503G |    612x |   3.203 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    990x |   3.224 ms | 0.72% |   3.196 ms | 0.72% | 157.493G |    990x |   3.204 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |   1036x |   3.225 ms | 0.79% |   3.197 ms | 0.79% | 157.444G |   1036x |   3.206 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    874x |   3.223 ms | 0.71% |   3.195 ms | 0.71% | 157.548G |    874x |   3.208 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    786x |   7.663 ms | 0.49% |   7.634 ms | 0.49% |  65.927G |    786x |   7.652 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    814x |   7.671 ms | 0.61% |   7.643 ms | 0.60% |  65.857G |    814x |   7.653 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    802x |   7.690 ms | 0.56% |   7.662 ms | 0.57% |  65.691G |    802x |   7.676 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    786x |   7.721 ms | 0.57% |   7.693 ms | 0.57% |  65.426G |    786x |   7.709 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    426x | 663.275 us | 2.16% | 635.078 us | 1.64% | 792.527G |    818x | 647.743 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |   1440x |   1.127 ms | 2.72% |   1.099 ms | 2.76% | 457.905G |   1440x |   1.104 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |   1570x |   2.536 ms | 1.33% |   2.508 ms | 1.34% | 200.691G |   1570x |   2.514 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    886x |   3.775 ms | 0.77% |   3.747 ms | 0.77% | 134.339G |    886x |   3.748 ms |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    606x | 587.985 us | 1.46% | 560.278 us | 1.40% | 898.334G |    919x | 572.721 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |   1496x |   1.064 ms | 2.99% |   1.036 ms | 3.04% | 485.925G |   1496x |   1.040 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |   1374x |   2.500 ms | 1.37% |   2.472 ms | 1.35% | 203.609G |   1374x |   2.477 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    828x |   3.771 ms | 0.74% |   3.742 ms | 0.72% | 134.493G |    828x |   3.749 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    452x | 531.788 us | 0.97% | 503.935 us | 0.80% | 998.772G |   1028x | 516.878 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |   1468x | 984.440 us | 3.37% | 956.685 us | 3.43% | 526.105G |   1468x | 958.946 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |   1558x |   2.224 ms | 1.66% |   2.196 ms | 1.67% | 229.189G |   1558x |   2.205 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    708x |   3.242 ms | 0.75% |   3.214 ms | 0.75% | 156.603G |    708x |   3.219 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |   1064x |   1.327 ms | 1.11% |   1.298 ms | 0.99% | 387.841G |   1064x |   1.303 ms |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA A40

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    436x |   1.906 ms | 0.42% |   1.878 ms | 0.40% | 241.157G | 144.596 GB/s | 20.77% |    436x |   1.874 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    552x |   1.904 ms | 0.63% |   1.876 ms | 0.61% | 241.463G | 144.779 GB/s | 20.80% |    552x |   1.873 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    502x |   1.904 ms | 0.67% |   1.876 ms | 0.64% | 241.407G | 144.745 GB/s | 20.79% |    502x |   1.874 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    500x |   1.903 ms | 0.39% |   1.876 ms | 0.38% | 241.510G | 144.808 GB/s | 20.80% |    500x |   1.873 ms |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |   1118x |   3.253 ms | 1.92% |   3.223 ms | 1.90% | 140.539G |  84.266 GB/s | 12.11% |   1118x |   3.248 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |   1146x |   3.253 ms | 1.86% |   3.224 ms | 1.87% | 140.500G |  84.242 GB/s | 12.10% |   1146x |   3.249 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |   1146x |   3.252 ms | 1.71% |   3.223 ms | 1.71% | 140.527G |  84.259 GB/s | 12.10% |   1146x |   3.248 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |   1286x |   3.248 ms | 1.76% |   3.219 ms | 1.76% | 140.714G |  84.371 GB/s | 12.12% |   1286x |   3.239 ms |       0.00e+00 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    878x |   1.929 ms | 1.75% |   1.900 ms | 1.76% | 238.362G | 142.920 GB/s | 20.53% |    878x |   1.921 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    834x |   1.929 ms | 1.98% |   1.900 ms | 1.96% | 238.373G | 142.926 GB/s | 20.53% |    834x |   1.926 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    850x |   1.929 ms | 2.08% |   1.900 ms | 2.04% | 238.418G | 142.953 GB/s | 20.54% |    850x |   1.927 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    830x |   1.929 ms | 2.08% |   1.900 ms | 2.09% | 238.370G | 142.925 GB/s | 20.53% |    830x |   1.928 ms |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    596x |   3.004 ms | 1.54% |   2.976 ms | 1.55% | 152.225G |  91.273 GB/s | 13.11% |    596x |   3.003 ms |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    866x |   3.011 ms | 1.29% |   2.982 ms | 1.29% | 151.881G |  91.066 GB/s | 13.08% |    866x |   3.003 ms |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    886x |   3.008 ms | 1.37% |   2.979 ms | 1.33% | 152.057G |  91.172 GB/s | 13.10% |    886x |   3.001 ms |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    620x |   3.004 ms | 1.44% |   2.975 ms | 1.44% | 152.249G |  91.287 GB/s | 13.11% |    620x |   2.997 ms |       1.10e-15 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    518x | 761.877 us | 3.13% | 732.950 us | 3.14% | 618.030G | 370.565 GB/s | 53.23% |    703x | 770.678 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |   1556x |   4.545 ms | 1.45% |   4.516 ms | 1.46% | 100.304G |  60.142 GB/s |  8.64% |   1556x |   4.532 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |   1244x |   4.929 ms | 1.47% |   4.900 ms | 1.47% |  92.445G |  55.429 GB/s |  7.96% |   1244x |   4.921 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |   1316x |   4.929 ms | 1.37% |   4.900 ms | 1.37% |  92.447G |  55.431 GB/s |  7.96% |   1316x |   4.925 ms |       0.00e+00 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    416x | 704.595 us | 3.27% | 675.694 us | 2.96% | 670.399G | 401.966 GB/s | 57.75% |    762x | 702.445 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |   1516x |   3.931 ms | 1.56% |   3.902 ms | 1.56% | 116.094G |  69.609 GB/s | 10.00% |   1516x |   3.920 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |   1202x |   4.199 ms | 1.39% |   4.170 ms | 1.38% | 108.634G |  65.136 GB/s |  9.36% |   1202x |   4.192 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |   1370x |   4.201 ms | 1.24% |   4.172 ms | 1.24% | 108.573G |  65.099 GB/s |  9.35% |   1370x |   4.192 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    588x | 920.317 us | 2.57% | 891.703 us | 2.57% | 507.999G | 304.592 GB/s | 43.76% |    588x | 933.386 us |       9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA A40

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise  | GPU Time  | Noise | Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|--------|-----------|-------|---------|---------|-----------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Tiled |    268435456 |    352x | 23.064 ms |  0.10% | 23.036 ms | 0.10% | 11.653G |    352x | 23.029 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    504x | 23.061 ms |  0.03% | 23.033 ms | 0.02% | 11.655G |    504x | 23.029 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    428x | 23.061 ms |  0.03% | 23.033 ms | 0.03% | 11.655G |    428x | 23.029 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    484x | 23.061 ms |  0.04% | 23.033 ms | 0.04% | 11.654G |    484x | 23.029 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    422x | 17.296 ms |  0.02% | 17.265 ms | 0.00% | 15.548G |    422x | 17.262 ms |       7.14e+00 |    3.27e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    416x | 17.297 ms |  0.04% | 17.266 ms | 0.04% | 15.547G |    416x | 17.262 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    474x | 17.297 ms |  0.02% | 17.266 ms | 0.01% | 15.547G |    474x | 17.262 ms |       6.53e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    494x | 17.296 ms |  0.02% | 17.266 ms | 0.00% | 15.547G |    494x | 17.262 ms |       6.14e+00 |    9.68e-12 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    903x | 16.600 ms |  0.71% | 16.568 ms | 0.71% | 16.202G |    900x | 16.746 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    887x | 16.897 ms |  0.42% | 16.866 ms | 0.41% | 15.916G |    887x | 16.928 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    880x | 17.024 ms |  0.49% | 16.992 ms | 0.49% | 15.798G |    880x | 17.060 ms |       6.53e+00 |    1.55e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    875x | 17.119 ms |  0.39% | 17.088 ms | 0.39% | 15.709G |    875x | 17.113 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    810x |  4.219 ms |  0.46% |  4.191 ms | 0.47% | 64.047G |    810x |  4.199 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    834x |  4.221 ms |  0.47% |  4.193 ms | 0.47% | 64.020G |    834x |  4.200 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    694x |  4.223 ms |  0.47% |  4.195 ms | 0.47% | 63.994G |    694x |  4.201 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    900x |  4.223 ms |  0.56% |  4.195 ms | 0.56% | 63.984G |    900x |  4.201 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    992x |  4.143 ms |  0.49% |  4.115 ms | 0.46% | 65.241G |    992x |  4.122 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |   1054x |  4.148 ms |  0.50% |  4.119 ms | 0.47% | 65.164G |   1054x |  4.126 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    938x |  4.149 ms |  0.38% |  4.121 ms | 0.37% | 65.143G |    938x |  4.128 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    996x |  4.151 ms |  0.38% |  4.123 ms | 0.29% | 65.110G |    996x |  4.130 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    486x | 30.875 ms |  0.16% | 30.846 ms | 0.16% |  8.702G |    486x | 30.836 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    486x | 30.867 ms |  0.04% | 30.837 ms | 0.03% |  8.705G |    486x | 30.835 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    486x | 30.867 ms |  0.03% | 30.838 ms | 0.03% |  8.705G |    486x | 30.836 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    486x | 30.869 ms |  0.03% | 30.840 ms | 0.01% |  8.704G |    486x | 30.836 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    662x |  3.690 ms |  0.82% |  3.659 ms | 0.80% | 73.360G |    662x |  3.671 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |   1808x |  7.103 ms |  2.63% |  7.073 ms | 2.64% | 37.952G |   1808x |  7.075 ms |       8.73e+00 |    1.84e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    987x | 15.173 ms |  1.05% | 15.142 ms | 1.05% | 17.727G |    987x | 15.152 ms |       8.47e+00 |    4.38e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    836x | 17.434 ms | 10.42% | 17.339 ms | 0.41% | 15.482G |    836x | 17.338 ms |       6.75e+00 |    1.19e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    944x |  3.724 ms |  0.52% |  3.693 ms | 0.50% | 72.680G |    944x |  3.700 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |   1680x |  7.173 ms |  1.71% |  7.142 ms | 1.71% | 37.584G |   1680x |  7.140 ms |       8.73e+00 |    2.17e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    968x | 15.478 ms |  0.69% | 15.446 ms | 0.69% | 17.379G |    968x | 15.454 ms |       7.19e+00 |    3.43e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    882x | 16.989 ms |  0.44% | 16.958 ms | 0.45% | 15.830G |    882x | 16.962 ms |       7.02e+00 |    1.27e-11 |    PASS |

## bench_fir64

### [0] NVIDIA A40

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |          Native_FP64 | 1073741824 |    394x |   4.415 ms | 0.26% |   4.387 ms | 0.25% | 244.745G |  61.186 GB/s |  8.79% |    394x |   4.383 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    390x |   4.413 ms | 0.06% |   4.385 ms | 0.03% | 244.858G |  61.215 GB/s |  8.79% |    390x |   4.383 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    396x |   4.414 ms | 0.21% |   4.386 ms | 0.20% | 244.824G |  61.206 GB/s |  8.79% |    396x |   4.383 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    352x |   4.413 ms | 0.09% |   4.385 ms | 0.07% | 244.852G |  61.213 GB/s |  8.79% |    352x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    764x |   5.913 ms | 1.40% |   5.884 ms | 1.39% | 182.477G |  45.619 GB/s |  6.55% |    764x |   5.918 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    738x |   5.962 ms | 1.21% |   5.932 ms | 1.20% | 181.015G |  45.254 GB/s |  6.50% |    738x |   5.952 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    756x |   6.040 ms | 1.21% |   6.010 ms | 1.20% | 178.646G |  44.662 GB/s |  6.42% |    756x |   6.029 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |   1058x |   6.234 ms | 1.03% |   6.205 ms | 1.03% | 173.039G |  43.260 GB/s |  6.21% |   1058x |   6.227 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    960x |   3.310 ms | 1.55% |   3.281 ms | 1.55% | 327.248G |  81.812 GB/s | 11.75% |    960x |   3.296 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |   1056x |   3.323 ms | 1.54% |   3.294 ms | 1.52% | 325.953G |  81.488 GB/s | 11.71% |   1056x |   3.313 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |   1090x |   3.365 ms | 1.44% |   3.336 ms | 1.45% | 321.826G |  80.457 GB/s | 11.56% |   1090x |   3.354 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |   1034x |   3.463 ms | 1.67% |   3.434 ms | 1.66% | 312.692G |  78.173 GB/s | 11.23% |   1034x |   3.454 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    258x |  58.223 ms | 0.05% |  58.193 ms | 0.05% |  18.451G |   4.613 GB/s |  0.66% |    258x |  58.188 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    258x |  58.222 ms | 0.01% |  58.191 ms | 0.00% |  18.452G |   4.613 GB/s |  0.66% |    258x |  58.189 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    466x |   6.229 ms | 0.93% |   6.200 ms | 0.94% | 173.177G |  43.294 GB/s |  6.22% |    466x |   6.237 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    566x |   6.280 ms | 0.80% |   6.252 ms | 0.80% | 171.745G |  42.936 GB/s |  6.17% |    566x |   6.285 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    330x |   1.130 ms | 2.57% |   1.101 ms | 2.55% | 974.890G | 243.723 GB/s | 35.01% |    470x |   1.130 ms |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |   1154x |   6.787 ms | 0.89% |   6.759 ms | 0.89% | 158.871G |  39.718 GB/s |  5.71% |   1154x |   6.784 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    920x |   9.544 ms | 0.70% |   9.514 ms | 0.68% | 112.854G |  28.214 GB/s |  4.05% |    920x |   9.550 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    512x | 736.188 us | 3.10% | 707.172 us | 3.10% |   1.518T | 379.591 GB/s | 54.53% |    736x | 739.889 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    426x | 775.828 us | 3.27% | 746.879 us | 3.31% |   1.438T | 359.410 GB/s | 51.63% |    691x | 774.816 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    538x | 711.601 us | 3.15% | 682.912 us | 2.96% |   1.572T | 393.075 GB/s | 56.47% |    753x | 712.146 us |       8.88e-16 |    4.52e-10 |    PASS |
