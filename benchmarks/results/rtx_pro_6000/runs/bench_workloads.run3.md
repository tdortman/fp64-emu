# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96751 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.269291ms GPU, 0.283865ms CPU, 0.08s total GPU, 0.11s total wall, 300x 
Pass: Batch: 0.263077ms GPU, 0.50s total GPU, 0.50s total wall, 1914x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.269707ms GPU, 0.284353ms CPU, 0.11s total GPU, 0.15s total wall, 406x 
Pass: Batch: 0.263126ms GPU, 0.51s total GPU, 0.51s total wall, 1923x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.269694ms GPU, 0.284426ms CPU, 0.08s total GPU, 0.11s total wall, 304x 
Pass: Batch: 0.263103ms GPU, 0.51s total GPU, 0.51s total wall, 1927x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.269561ms GPU, 0.284118ms CPU, 0.08s total GPU, 0.11s total wall, 308x 
Pass: Batch: 0.263200ms GPU, 0.50s total GPU, 0.50s total wall, 1909x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.866590ms GPU, 0.881522ms CPU, 0.23s total GPU, 0.25s total wall, 262x 
Pass: Batch: 0.865778ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.867900ms GPU, 0.882381ms CPU, 0.43s total GPU, 0.48s total wall, 496x 
Pass: Batch: 0.865934ms GPU, 0.52s total GPU, 0.52s total wall, 604x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.867463ms GPU, 0.881960ms CPU, 0.30s total GPU, 0.33s total wall, 344x 
Pass: Batch: 0.865986ms GPU, 0.52s total GPU, 0.52s total wall, 603x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.866450ms GPU, 0.880968ms CPU, 0.32s total GPU, 0.36s total wall, 372x 
Pass: Batch: 0.865925ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.794657ms GPU, 0.809274ms CPU, 0.27s total GPU, 0.31s total wall, 346x 
Pass: Batch: 0.791764ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.794655ms GPU, 0.809164ms CPU, 0.04s total GPU, 0.05s total wall, 56x 
Pass: Batch: 0.791701ms GPU, 0.52s total GPU, 0.52s total wall, 660x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.794795ms GPU, 0.809531ms CPU, 0.04s total GPU, 0.04s total wall, 48x 
Pass: Batch: 0.791696ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.794796ms GPU, 0.809355ms CPU, 0.17s total GPU, 0.19s total wall, 216x 
Pass: Batch: 0.791670ms GPU, 0.52s total GPU, 0.52s total wall, 660x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.140004ms GPU, 0.154478ms CPU, 0.04s total GPU, 0.07s total wall, 306x 
Pass: Batch: 0.145803ms GPU, 0.50s total GPU, 0.50s total wall, 3458x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.335770ms GPU, 0.350296ms CPU, 0.16s total GPU, 0.21s total wall, 484x 
Pass: Batch: 0.330708ms GPU, 0.53s total GPU, 0.53s total wall, 1611x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.653020ms GPU, 0.667547ms CPU, 0.24s total GPU, 0.27s total wall, 360x 
Pass: Batch: 0.648177ms GPU, 0.52s total GPU, 0.52s total wall, 808x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.810059ms GPU, 0.824662ms CPU, 0.25s total GPU, 0.28s total wall, 310x 
Pass: Batch: 0.806796ms GPU, 0.52s total GPU, 0.52s total wall, 647x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.475136ms GPU, 0.490277ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.472807ms GPU, 0.52s total GPU, 0.52s total wall, 1104x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.475450ms GPU, 0.489919ms CPU, 0.14s total GPU, 0.17s total wall, 300x 
Pass: Batch: 0.472820ms GPU, 0.52s total GPU, 0.52s total wall, 1100x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.475428ms GPU, 0.489943ms CPU, 0.04s total GPU, 0.04s total wall, 76x 
Pass: Batch: 0.472812ms GPU, 0.52s total GPU, 0.52s total wall, 1105x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.475405ms GPU, 0.489909ms CPU, 0.14s total GPU, 0.17s total wall, 302x 
Pass: Batch: 0.472834ms GPU, 0.52s total GPU, 0.52s total wall, 1100x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.392373ms GPU, 0.406818ms CPU, 0.13s total GPU, 0.16s total wall, 334x 
Pass: Batch: 0.385622ms GPU, 0.51s total GPU, 0.51s total wall, 1333x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391606ms GPU, 0.406131ms CPU, 0.08s total GPU, 0.10s total wall, 204x 
Pass: Batch: 0.385811ms GPU, 0.52s total GPU, 0.52s total wall, 1335x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391168ms GPU, 0.405910ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.386410ms GPU, 0.51s total GPU, 0.51s total wall, 1328x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391256ms GPU, 0.405754ms CPU, 0.07s total GPU, 0.09s total wall, 186x 
Pass: Batch: 0.386063ms GPU, 0.51s total GPU, 0.51s total wall, 1331x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.142012ms GPU, 2.156559ms CPU, 0.80s total GPU, 0.83s total wall, 372x 
Pass: Batch: 2.137853ms GPU, 0.80s total GPU, 0.80s total wall, 372x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.142970ms GPU, 2.157475ms CPU, 0.84s total GPU, 0.88s total wall, 392x 
Pass: Batch: 2.139144ms GPU, 0.84s total GPU, 0.84s total wall, 392x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.149032ms GPU, 2.163538ms CPU, 0.70s total GPU, 0.73s total wall, 324x 
Pass: Batch: 2.145214ms GPU, 0.70s total GPU, 0.70s total wall, 324x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.158471ms GPU, 2.172976ms CPU, 0.65s total GPU, 0.68s total wall, 300x 
Pass: Batch: 2.154356ms GPU, 0.65s total GPU, 0.65s total wall, 300x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.182402ms GPU, 0.196881ms CPU, 0.07s total GPU, 0.11s total wall, 396x 
Pass: Batch: 0.175827ms GPU, 0.50s total GPU, 0.50s total wall, 2862x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.373164ms GPU, 0.387738ms CPU, 0.12s total GPU, 0.15s total wall, 328x 
Pass: Batch: 0.369285ms GPU, 0.50s total GPU, 0.50s total wall, 1363x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.730711ms GPU, 0.745190ms CPU, 0.28s total GPU, 0.32s total wall, 384x 
Pass: Batch: 0.724758ms GPU, 0.53s total GPU, 0.53s total wall, 732x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.892016ms GPU, 0.906532ms CPU, 0.40s total GPU, 0.45s total wall, 452x 
Pass: Batch: 0.886847ms GPU, 0.52s total GPU, 0.52s total wall, 589x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.747801ms GPU, 0.762288ms CPU, 0.26s total GPU, 0.29s total wall, 346x 
Pass: Batch: 0.744746ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.747800ms GPU, 0.762269ms CPU, 0.25s total GPU, 0.28s total wall, 330x 
Pass: Batch: 0.744757ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.747813ms GPU, 0.762326ms CPU, 0.29s total GPU, 0.33s total wall, 388x 
Pass: Batch: 0.744781ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.747848ms GPU, 0.762411ms CPU, 0.30s total GPU, 0.34s total wall, 396x 
Pass: Batch: 0.744772ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.679224ms GPU, 0.693688ms CPU, 0.28s total GPU, 0.32s total wall, 414x 
Pass: Batch: 0.674675ms GPU, 0.52s total GPU, 0.52s total wall, 769x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.679702ms GPU, 0.694219ms CPU, 0.29s total GPU, 0.33s total wall, 428x 
Pass: Batch: 0.675164ms GPU, 0.52s total GPU, 0.52s total wall, 770x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.681462ms GPU, 0.696030ms CPU, 0.26s total GPU, 0.29s total wall, 376x 
Pass: Batch: 0.676641ms GPU, 0.52s total GPU, 0.52s total wall, 767x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.684225ms GPU, 0.698696ms CPU, 0.20s total GPU, 0.23s total wall, 290x 
Pass: Batch: 0.680016ms GPU, 0.52s total GPU, 0.52s total wall, 766x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.146217ms GPU, 0.160675ms CPU, 0.05s total GPU, 0.09s total wall, 362x 
Pass: Batch: 0.139839ms GPU, 0.50s total GPU, 0.50s total wall, 3589x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.337486ms GPU, 0.351982ms CPU, 0.16s total GPU, 0.20s total wall, 468x 
Pass: Batch: 0.333093ms GPU, 0.53s total GPU, 0.53s total wall, 1590x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.707510ms GPU, 0.722026ms CPU, 0.24s total GPU, 0.27s total wall, 342x 
Pass: Batch: 0.702390ms GPU, 0.52s total GPU, 0.52s total wall, 745x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.892010ms GPU, 0.906574ms CPU, 0.27s total GPU, 0.30s total wall, 302x 
Pass: Batch: 0.886897ms GPU, 0.52s total GPU, 0.52s total wall, 590x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.821024ms GPU, 0.835564ms CPU, 0.28s total GPU, 0.32s total wall, 344x 
Pass: Batch: 0.816747ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.820975ms GPU, 0.835508ms CPU, 0.25s total GPU, 0.28s total wall, 300x 
Pass: Batch: 0.816284ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.821248ms GPU, 0.836320ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.816619ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.820923ms GPU, 0.835392ms CPU, 0.27s total GPU, 0.30s total wall, 324x 
Pass: Batch: 0.816496ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.385753ms GPU, 0.400315ms CPU, 0.13s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.379451ms GPU, 0.51s total GPU, 0.51s total wall, 1353x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.618656ms GPU, 0.633291ms CPU, 0.19s total GPU, 0.22s total wall, 308x 
Pass: Batch: 0.614908ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.618968ms GPU, 0.635292ms CPU, 0.21s total GPU, 0.25s total wall, 338x 
Pass: Batch: 0.614936ms GPU, 0.52s total GPU, 0.52s total wall, 845x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.618966ms GPU, 0.635224ms CPU, 0.19s total GPU, 0.22s total wall, 304x 
Pass: Batch: 0.614950ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.618941ms GPU, 0.635287ms CPU, 0.26s total GPU, 0.30s total wall, 414x 
Pass: Batch: 0.614947ms GPU, 0.52s total GPU, 0.52s total wall, 848x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.718278ms GPU, 0.734572ms CPU, 0.26s total GPU, 0.29s total wall, 356x 
Pass: Batch: 0.731129ms GPU, 0.53s total GPU, 0.53s total wall, 729x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.718758ms GPU, 0.735125ms CPU, 0.39s total GPU, 0.45s total wall, 548x 
Pass: Batch: 0.731275ms GPU, 0.53s total GPU, 0.53s total wall, 730x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.718651ms GPU, 0.734884ms CPU, 0.25s total GPU, 0.28s total wall, 344x 
Pass: Batch: 0.727184ms GPU, 0.53s total GPU, 0.53s total wall, 730x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.718738ms GPU, 0.734890ms CPU, 0.24s total GPU, 0.28s total wall, 336x 
Pass: Batch: 0.725406ms GPU, 0.53s total GPU, 0.53s total wall, 730x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.523710ms GPU, 0.540025ms CPU, 0.19s total GPU, 0.23s total wall, 364x 
Pass: Batch: 0.516460ms GPU, 0.52s total GPU, 0.52s total wall, 1010x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.523786ms GPU, 0.540100ms CPU, 0.20s total GPU, 0.25s total wall, 388x 
Pass: Batch: 0.516064ms GPU, 0.51s total GPU, 0.51s total wall, 988x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.524310ms GPU, 0.540534ms CPU, 0.19s total GPU, 0.23s total wall, 358x 
Pass: Batch: 0.516270ms GPU, 0.52s total GPU, 0.52s total wall, 1013x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.521540ms GPU, 0.537895ms CPU, 0.17s total GPU, 0.20s total wall, 322x 
Pass: Batch: 0.512827ms GPU, 0.50s total GPU, 0.50s total wall, 984x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.780500ms GPU, 0.796672ms CPU, 0.24s total GPU, 0.27s total wall, 308x 
Pass: Batch: 0.777365ms GPU, 0.52s total GPU, 0.52s total wall, 675x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.780715ms GPU, 0.797094ms CPU, 0.24s total GPU, 0.27s total wall, 306x 
Pass: Batch: 0.777295ms GPU, 0.52s total GPU, 0.52s total wall, 675x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.780206ms GPU, 0.796398ms CPU, 0.25s total GPU, 0.29s total wall, 324x 
Pass: Batch: 0.778642ms GPU, 0.53s total GPU, 0.53s total wall, 675x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.777954ms GPU, 0.794122ms CPU, 0.23s total GPU, 0.27s total wall, 302x 
Pass: Batch: 0.774489ms GPU, 0.52s total GPU, 0.52s total wall, 676x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.266484ms GPU, 0.282835ms CPU, 0.14s total GPU, 0.20s total wall, 528x 
Pass: Batch: 0.243077ms GPU, 0.51s total GPU, 0.51s total wall, 2114x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.224210ms GPU, 1.240465ms CPU, 0.54s total GPU, 0.59s total wall, 444x 
Pass: Batch: 1.217204ms GPU, 0.54s total GPU, 0.54s total wall, 444x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.311121ms GPU, 1.327347ms CPU, 0.41s total GPU, 0.45s total wall, 316x 
Pass: Batch: 1.304229ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.310826ms GPU, 1.326952ms CPU, 0.43s total GPU, 0.46s total wall, 328x 
Pass: Batch: 1.303975ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.270908ms GPU, 0.287114ms CPU, 0.11s total GPU, 0.16s total wall, 410x 
Pass: Batch: 0.259751ms GPU, 0.51s total GPU, 0.51s total wall, 1946x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.266861ms GPU, 0.283091ms CPU, 0.09s total GPU, 0.13s total wall, 336x 
Pass: Batch: 0.242956ms GPU, 0.51s total GPU, 0.51s total wall, 2093x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.336702ms GPU, 1.353012ms CPU, 0.61s total GPU, 0.67s total wall, 460x 
Pass: Batch: 1.321866ms GPU, 0.61s total GPU, 0.61s total wall, 460x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.350735ms GPU, 1.367043ms CPU, 0.45s total GPU, 0.49s total wall, 336x 
Pass: Batch: 1.336867ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.349941ms GPU, 1.366064ms CPU, 0.44s total GPU, 0.47s total wall, 324x 
Pass: Batch: 1.336913ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.134202ms GPU, 1.151539ms CPU, 0.46s total GPU, 0.51s total wall, 408x 
Pass: Batch: 1.129861ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.578956ms GPU, 2.596112ms CPU, 1.35s total GPU, 1.41s total wall, 524x 
Pass: Batch: 2.576704ms GPU, 1.35s total GPU, 1.35s total wall, 524x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.332959ms GPU, 4.350204ms CPU, 3.15s total GPU, 3.23s total wall, 728x 
Pass: Batch: 4.330054ms GPU, 3.15s total GPU, 3.15s total wall, 728x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.672748ms GPU, 4.689929ms CPU, 2.24s total GPU, 2.29s total wall, 480x 
Pass: Batch: 4.669045ms GPU, 2.24s total GPU, 2.24s total wall, 480x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.183182ms GPU, 1.200824ms CPU, 0.48s total GPU, 0.52s total wall, 408x 
Pass: Batch: 1.179258ms GPU, 0.52s total GPU, 0.52s total wall, 444x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.515607ms GPU, 2.532858ms CPU, 1.93s total GPU, 2.00s total wall, 766x 
Pass: Batch: 2.513814ms GPU, 1.93s total GPU, 1.93s total wall, 766x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.411174ms GPU, 4.428691ms CPU, 2.57s total GPU, 2.62s total wall, 582x 
Pass: Batch: 4.399600ms GPU, 2.56s total GPU, 2.56s total wall, 582x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.570299ms GPU, 4.587724ms CPU, 1.54s total GPU, 1.58s total wall, 338x 
Pass: Batch: 4.563277ms GPU, 1.54s total GPU, 1.54s total wall, 338x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.516483ms GPU, 4.533951ms CPU, 1.40s total GPU, 1.43s total wall, 310x 
Pass: Batch: 4.512619ms GPU, 1.40s total GPU, 1.40s total wall, 310x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.516675ms GPU, 4.533940ms CPU, 1.45s total GPU, 1.49s total wall, 322x 
Pass: Batch: 4.512936ms GPU, 1.45s total GPU, 1.45s total wall, 322x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.518138ms GPU, 4.535371ms CPU, 1.47s total GPU, 1.51s total wall, 326x 
Pass: Batch: 4.514068ms GPU, 1.47s total GPU, 1.47s total wall, 326x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.526446ms GPU, 4.543767ms CPU, 1.85s total GPU, 1.89s total wall, 408x 
Pass: Batch: 4.522692ms GPU, 1.85s total GPU, 1.85s total wall, 408x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.935950ms GPU, 1.951896ms CPU, 0.58s total GPU, 0.61s total wall, 300x 
Pass: Batch: 1.933203ms GPU, 0.58s total GPU, 0.58s total wall, 300x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.935979ms GPU, 1.951971ms CPU, 0.58s total GPU, 0.61s total wall, 300x 
Pass: Batch: 1.933199ms GPU, 0.58s total GPU, 0.58s total wall, 300x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.935800ms GPU, 1.952034ms CPU, 0.64s total GPU, 0.67s total wall, 330x 
Pass: Batch: 1.933194ms GPU, 0.64s total GPU, 0.64s total wall, 330x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.935784ms GPU, 1.951710ms CPU, 0.53s total GPU, 0.56s total wall, 274x 
Pass: Batch: 1.933207ms GPU, 0.53s total GPU, 0.53s total wall, 274x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 8.297238ms GPU, 8.313550ms CPU, 2.61s total GPU, 2.64s total wall, 314x 
Pass: Batch: 8.293927ms GPU, 2.60s total GPU, 2.60s total wall, 314x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 8.296798ms GPU, 8.312975ms CPU, 2.65s total GPU, 2.69s total wall, 320x 
Pass: Batch: 8.293206ms GPU, 2.65s total GPU, 2.65s total wall, 320x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 8.295550ms GPU, 8.311760ms CPU, 2.69s total GPU, 2.72s total wall, 324x 
Pass: Batch: 8.292112ms GPU, 2.69s total GPU, 2.69s total wall, 324x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 8.295440ms GPU, 8.311504ms CPU, 4.78s total GPU, 4.84s total wall, 576x 
Pass: Batch: 8.292446ms GPU, 4.78s total GPU, 4.78s total wall, 576x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640580ms GPU, 2.656877ms CPU, 0.83s total GPU, 0.86s total wall, 314x 
Pass: Batch: 2.637488ms GPU, 0.83s total GPU, 0.83s total wall, 314x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.641076ms GPU, 2.657148ms CPU, 0.93s total GPU, 0.97s total wall, 354x 
Pass: Batch: 2.637645ms GPU, 0.93s total GPU, 0.93s total wall, 354x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640895ms GPU, 2.656850ms CPU, 0.83s total GPU, 0.86s total wall, 314x 
Pass: Batch: 2.637635ms GPU, 0.83s total GPU, 0.83s total wall, 314x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640830ms GPU, 2.656852ms CPU, 0.82s total GPU, 0.85s total wall, 310x 
Pass: Batch: 2.637596ms GPU, 0.82s total GPU, 0.82s total wall, 310x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.813023ms GPU, 18.829364ms CPU, 6.77s total GPU, 6.81s total wall, 360x 
Pass: Batch: 18.810562ms GPU, 6.77s total GPU, 6.77s total wall, 360x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.813320ms GPU, 18.829510ms CPU, 6.47s total GPU, 6.51s total wall, 344x 
Pass: Batch: 18.809252ms GPU, 6.47s total GPU, 6.47s total wall, 344x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.813100ms GPU, 18.829378ms CPU, 5.83s total GPU, 5.86s total wall, 310x 
Pass: Batch: 18.810483ms GPU, 5.83s total GPU, 5.83s total wall, 310x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.814224ms GPU, 18.830537ms CPU, 7.53s total GPU, 7.57s total wall, 400x 
Pass: Batch: 18.809122ms GPU, 7.52s total GPU, 7.52s total wall, 400x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.868815ms GPU, 5.886241ms CPU, 1.94s total GPU, 1.97s total wall, 330x 
Pass: Batch: 5.864935ms GPU, 1.94s total GPU, 1.94s total wall, 330x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.868908ms GPU, 5.886056ms CPU, 1.96s total GPU, 2.00s total wall, 334x 
Pass: Batch: 5.864690ms GPU, 1.96s total GPU, 1.96s total wall, 334x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.868817ms GPU, 5.886068ms CPU, 1.77s total GPU, 1.80s total wall, 302x 
Pass: Batch: 5.864689ms GPU, 1.77s total GPU, 1.77s total wall, 302x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.868889ms GPU, 5.886121ms CPU, 1.90s total GPU, 1.94s total wall, 324x 
Pass: Batch: 5.864590ms GPU, 1.90s total GPU, 1.90s total wall, 324x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.282686ms GPU, 1.298875ms CPU, 0.46s total GPU, 0.49s total wall, 360x 
Pass: Batch: 1.283620ms GPU, 0.53s total GPU, 0.53s total wall, 409x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.289526ms GPU, 1.305641ms CPU, 0.47s total GPU, 0.50s total wall, 364x 
Pass: Batch: 1.297042ms GPU, 0.53s total GPU, 0.53s total wall, 406x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.312489ms GPU, 1.328739ms CPU, 0.50s total GPU, 0.54s total wall, 382x 
Pass: Batch: 1.318340ms GPU, 0.53s total GPU, 0.53s total wall, 399x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.373936ms GPU, 1.390055ms CPU, 0.57s total GPU, 0.61s total wall, 414x 
Pass: Batch: 1.372751ms GPU, 0.57s total GPU, 0.57s total wall, 414x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.220431ms GPU, 0.236648ms CPU, 0.07s total GPU, 0.09s total wall, 304x 
Pass: Batch: 0.214545ms GPU, 0.51s total GPU, 0.51s total wall, 2391x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.408290ms GPU, 1.424497ms CPU, 0.42s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.405845ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.408283ms GPU, 1.424272ms CPU, 0.49s total GPU, 0.52s total wall, 346x 
Pass: Batch: 1.405225ms GPU, 0.52s total GPU, 0.52s total wall, 372x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.408039ms GPU, 1.424153ms CPU, 0.43s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.405645ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.407963ms GPU, 1.424106ms CPU, 0.52s total GPU, 0.56s total wall, 372x 
Pass: Batch: 1.405236ms GPU, 0.52s total GPU, 0.52s total wall, 372x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.211524ms GPU, 0.227647ms CPU, 0.08s total GPU, 0.11s total wall, 360x 
Pass: Batch: 0.208108ms GPU, 0.51s total GPU, 0.51s total wall, 2454x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 18.659798ms GPU, 18.676173ms CPU, 6.12s total GPU, 6.15s total wall, 328x 
Pass: Batch: 18.658713ms GPU, 6.12s total GPU, 6.12s total wall, 328x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 18.660451ms GPU, 18.676866ms CPU, 5.90s total GPU, 5.93s total wall, 316x 
Pass: Batch: 18.659247ms GPU, 5.90s total GPU, 5.90s total wall, 316x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 18.661750ms GPU, 18.677951ms CPU, 11.38s total GPU, 11.44s total wall, 610x 
Pass: Batch: 18.659611ms GPU, 11.38s total GPU, 11.38s total wall, 610x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 18.662055ms GPU, 18.678259ms CPU, 14.33s total GPU, 14.40s total wall, 768x 
Pass: Batch: 18.660792ms GPU, 14.33s total GPU, 14.33s total wall, 768x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.744583ms GPU, 0.760822ms CPU, 0.45s total GPU, 0.50s total wall, 602x 
Pass: Batch: 0.763743ms GPU, 0.53s total GPU, 0.53s total wall, 695x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.750550ms GPU, 0.766691ms CPU, 0.42s total GPU, 0.47s total wall, 562x 
Pass: Batch: 0.770238ms GPU, 0.53s total GPU, 0.53s total wall, 683x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.760281ms GPU, 0.776346ms CPU, 0.45s total GPU, 0.50s total wall, 594x 
Pass: Batch: 0.780288ms GPU, 0.53s total GPU, 0.53s total wall, 682x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.794542ms GPU, 0.810688ms CPU, 0.51s total GPU, 0.57s total wall, 644x 
Pass: Batch: 0.811953ms GPU, 0.53s total GPU, 0.53s total wall, 651x
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.218970ms GPU, 0.235178ms CPU, 0.07s total GPU, 0.09s total wall, 306x 
Pass: Batch: 0.219191ms GPU, 0.52s total GPU, 0.52s total wall, 2387x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.286997ms GPU, 0.303180ms CPU, 0.09s total GPU, 0.11s total wall, 302x 
Pass: Batch: 0.281043ms GPU, 0.51s total GPU, 0.51s total wall, 1800x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.637221ms GPU, 1.653280ms CPU, 0.77s total GPU, 0.81s total wall, 470x 
Pass: Batch: 1.634977ms GPU, 0.77s total GPU, 0.77s total wall, 470x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.326079ms GPU, 2.342184ms CPU, 0.81s total GPU, 0.84s total wall, 348x 
Pass: Batch: 2.324939ms GPU, 0.81s total GPU, 0.81s total wall, 348x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.325907ms GPU, 2.342027ms CPU, 0.77s total GPU, 0.80s total wall, 330x 
Pass: Batch: 2.324322ms GPU, 0.77s total GPU, 0.77s total wall, 330x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.524077ms GPU, 1.540194ms CPU, 0.52s total GPU, 0.55s total wall, 340x 
Pass: Batch: 1.534242ms GPU, 0.53s total GPU, 0.53s total wall, 343x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.530659ms GPU, 1.546807ms CPU, 1.37s total GPU, 1.45s total wall, 894x 
Pass: Batch: 1.544844ms GPU, 1.38s total GPU, 1.38s total wall, 894x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.533131ms GPU, 1.549282ms CPU, 1.36s total GPU, 1.44s total wall, 886x 
Pass: Batch: 1.548758ms GPU, 1.37s total GPU, 1.37s total wall, 886x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.534239ms GPU, 1.550391ms CPU, 1.11s total GPU, 1.18s total wall, 726x 
Pass: Batch: 1.549507ms GPU, 1.12s total GPU, 1.12s total wall, 726x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    300x | 283.865 us | 0.51% | 269.291 us | 0.39% |   1.869T |   1914x | 263.077 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    406x | 284.353 us | 0.46% | 269.707 us | 0.38% |   1.866T |   1923x | 263.126 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    304x | 284.426 us | 0.44% | 269.694 us | 0.39% |   1.866T |   1927x | 263.103 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    308x | 284.118 us | 0.43% | 269.561 us | 0.39% |   1.867T |   1909x | 263.200 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    262x | 881.522 us | 0.51% | 866.590 us | 0.14% | 580.801G |    605x | 865.778 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    496x | 882.381 us | 0.19% | 867.900 us | 0.18% | 579.924G |    604x | 865.934 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    344x | 881.960 us | 0.21% | 867.463 us | 0.19% | 580.217G |    603x | 865.986 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    372x | 880.968 us | 0.14% | 866.450 us | 0.13% | 580.895G |    605x | 865.925 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    346x | 809.274 us | 0.15% | 794.657 us | 0.14% | 633.376G |    661x | 791.764 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |     56x | 809.164 us | 0.13% | 794.655 us | 0.09% | 633.377G |    660x | 791.701 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |     48x | 809.531 us | 0.14% | 794.795 us | 0.10% | 633.266G |    661x | 791.696 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    216x | 809.355 us | 0.12% | 794.796 us | 0.10% | 633.265G |    660x | 791.670 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    306x | 154.478 us | 1.41% | 140.004 us | 1.52% |   3.595T |   3458x | 145.803 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    484x | 350.296 us | 3.56% | 335.770 us | 3.69% |   1.499T |   1611x | 330.708 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    360x | 667.547 us | 2.39% | 653.020 us | 2.44% | 770.751G |    808x | 648.177 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    310x | 824.662 us | 0.18% | 810.059 us | 0.15% | 621.333G |    647x | 806.796 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |     10x | 490.277 us | 0.26% | 475.136 us | 0.00% |   1.059T |   1104x | 472.807 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    300x | 489.919 us | 0.28% | 475.450 us | 0.25% |   1.059T |   1100x | 472.820 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |     76x | 489.943 us | 0.19% | 475.428 us | 0.15% |   1.059T |   1105x | 472.812 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    302x | 489.909 us | 0.19% | 475.405 us | 0.15% |   1.059T |   1100x | 472.834 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    334x | 406.818 us | 0.81% | 392.373 us | 0.82% |   1.283T |   1333x | 385.622 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    204x | 406.131 us | 0.55% | 391.606 us | 0.52% |   1.285T |   1335x | 385.811 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |     10x | 405.910 us | 0.27% | 391.168 us | 0.00% |   1.287T |   1328x | 386.410 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    186x | 405.754 us | 0.19% | 391.256 us | 0.12% |   1.286T |   1331x | 386.063 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    372x |   2.157 ms | 0.04% |   2.142 ms | 0.03% | 234.974G |    372x |   2.138 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    392x |   2.157 ms | 0.05% |   2.143 ms | 0.04% | 234.869G |    392x |   2.139 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    324x |   2.164 ms | 0.05% |   2.149 ms | 0.04% | 234.206G |    324x |   2.145 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    300x |   2.173 ms | 0.05% |   2.158 ms | 0.04% | 233.182G |    300x |   2.154 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    396x | 196.881 us | 0.50% | 182.402 us | 0.45% |   2.759T |   2862x | 175.827 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    328x | 387.738 us | 2.28% | 373.164 us | 2.36% |   1.349T |   1363x | 369.285 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    384x | 745.190 us | 1.38% | 730.711 us | 1.40% | 688.804G |    732x | 724.758 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    452x | 906.532 us | 0.32% | 892.016 us | 0.32% | 564.246G |    589x | 886.847 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |    346x | 762.288 us | 0.15% | 747.801 us | 0.14% | 673.062G |    702x | 744.746 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    330x | 762.269 us | 0.12% | 747.800 us | 0.10% | 673.063G |    702x | 744.757 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    388x | 762.326 us | 0.12% | 747.813 us | 0.10% | 673.052G |    701x | 744.781 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    396x | 762.411 us | 0.12% | 747.848 us | 0.10% | 673.019G |    702x | 744.772 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    414x | 693.688 us | 0.23% | 679.224 us | 0.20% | 741.017G |    769x | 674.675 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    428x | 694.219 us | 0.24% | 679.702 us | 0.15% | 740.496G |    770x | 675.164 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    376x | 696.030 us | 0.22% | 681.462 us | 0.19% | 738.583G |    767x | 676.641 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    290x | 698.696 us | 0.12% | 684.225 us | 0.09% | 735.600G |    766x | 680.016 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    362x | 160.675 us | 0.73% | 146.217 us | 0.72% |   3.442T |   3589x | 139.839 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    468x | 351.982 us | 2.80% | 337.486 us | 2.92% |   1.491T |   1590x | 333.093 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    342x | 722.026 us | 1.21% | 707.510 us | 1.23% | 711.391G |    745x | 702.390 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    302x | 906.574 us | 0.29% | 892.010 us | 0.29% | 564.250G |    590x | 886.897 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    344x | 835.564 us | 0.11% | 821.024 us | 0.09% | 613.035G |    638x | 816.747 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    300x | 835.508 us | 0.13% | 820.975 us | 0.11% | 613.072G |    638x | 816.284 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |     10x | 836.320 us | 0.14% | 821.248 us | 0.00% | 612.868G |    638x | 816.619 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    324x | 835.392 us | 0.14% | 820.923 us | 0.11% | 613.110G |    638x | 816.496 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    332x | 400.315 us | 0.32% | 385.753 us | 0.26% |   1.305T |   1353x | 379.451 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    308x | 633.291 us | 0.26% | 618.656 us | 0.23% | 732.208G | 439.026 GB/s | 27.48% |    846x | 614.908 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    338x | 635.292 us | 0.24% | 618.968 us | 0.21% | 731.839G | 438.804 GB/s | 27.47% |    845x | 614.936 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    304x | 635.224 us | 0.26% | 618.966 us | 0.22% | 731.841G | 438.805 GB/s | 27.47% |    846x | 614.950 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    414x | 635.287 us | 0.24% | 618.941 us | 0.21% | 731.870G | 438.823 GB/s | 27.47% |    848x | 614.947 us |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    356x | 734.572 us | 0.29% | 718.278 us | 0.20% | 630.654G | 378.135 GB/s | 23.67% |    729x | 731.129 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    548x | 735.125 us | 0.33% | 718.758 us | 0.25% | 630.233G | 377.882 GB/s | 23.65% |    730x | 731.275 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    344x | 734.884 us | 0.30% | 718.651 us | 0.21% | 630.327G | 377.938 GB/s | 23.66% |    730x | 727.184 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    336x | 734.890 us | 0.28% | 718.738 us | 0.22% | 630.250G | 377.893 GB/s | 23.65% |    730x | 725.406 us |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    364x | 540.025 us | 1.14% | 523.710 us | 1.15% | 864.953G | 518.618 GB/s | 32.46% |   1010x | 516.460 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    388x | 540.100 us | 1.16% | 523.786 us | 1.16% | 864.828G | 518.544 GB/s | 32.46% |    988x | 516.064 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    358x | 540.534 us | 1.21% | 524.310 us | 1.23% | 863.963G | 518.025 GB/s | 32.43% |   1013x | 516.270 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    322x | 537.895 us | 0.80% | 521.540 us | 0.79% | 868.552G | 520.776 GB/s | 32.60% |    984x | 512.827 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    308x | 796.672 us | 0.26% | 780.500 us | 0.22% | 580.377G | 347.989 GB/s | 21.78% |    675x | 777.365 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    306x | 797.094 us | 0.29% | 780.715 us | 0.25% | 580.218G | 347.894 GB/s | 21.78% |    675x | 777.295 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    324x | 796.398 us | 0.26% | 780.206 us | 0.22% | 580.597G | 348.121 GB/s | 21.79% |    675x | 778.642 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    302x | 794.122 us | 0.25% | 777.954 us | 0.21% | 582.277G | 349.128 GB/s | 21.85% |    676x | 774.489 us |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    528x | 282.835 us | 0.90% | 266.484 us | 0.80% |   1.700T |   1.019 TB/s | 63.80% |   2114x | 243.077 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    444x |   1.240 ms | 0.94% |   1.224 ms | 0.95% | 370.022G | 221.862 GB/s | 13.89% |    444x |   1.217 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    316x |   1.327 ms | 0.17% |   1.311 ms | 0.16% | 345.494G | 207.155 GB/s | 12.97% |    401x |   1.304 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    328x |   1.327 ms | 0.15% |   1.311 ms | 0.14% | 345.572G | 207.202 GB/s | 12.97% |    402x |   1.304 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    410x | 287.114 us | 0.57% | 270.908 us | 0.43% |   1.672T |   1.003 TB/s | 62.76% |   1946x | 259.751 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    336x | 283.091 us | 2.51% | 266.861 us | 2.63% |   1.697T |   1.018 TB/s | 63.71% |   2093x | 242.956 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    460x |   1.353 ms | 1.37% |   1.337 ms | 1.39% | 338.882G | 203.191 GB/s | 12.72% |    460x |   1.322 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    336x |   1.367 ms | 0.30% |   1.351 ms | 0.29% | 335.362G | 201.080 GB/s | 12.59% |    391x |   1.337 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    324x |   1.366 ms | 0.28% |   1.350 ms | 0.27% | 335.559G | 201.198 GB/s | 12.59% |    392x |   1.337 ms |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |      BFP64_Cubic_58b |    268435456 |    408x |  1.152 ms | 0.08% |  1.134 ms | 0.08% | 236.674G |    463x |  1.130 ms |       8.57e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    524x |  2.596 ms | 2.70% |  2.579 ms | 2.72% | 104.087G |    524x |  2.577 ms |       8.73e+00 |    1.77e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    728x |  4.350 ms | 1.46% |  4.333 ms | 1.47% |  61.952G |    728x |  4.330 ms |       7.69e+00 |    4.28e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    480x |  4.690 ms | 0.04% |  4.673 ms | 0.03% |  57.447G |    480x |  4.669 ms |       9.97e+00 |    1.17e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    408x |  1.201 ms | 0.25% |  1.183 ms | 0.13% | 226.876G |    444x |  1.179 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    766x |  2.533 ms | 2.01% |  2.516 ms | 2.02% | 106.708G |    766x |  2.514 ms |       8.73e+00 |    2.01e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    582x |  4.429 ms | 1.12% |  4.411 ms | 1.12% |  60.854G |    582x |  4.400 ms |       8.63e+00 |    3.47e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    338x |  4.588 ms | 1.23% |  4.570 ms | 1.23% |  58.735G |    338x |  4.563 ms |       6.04e+00 |    1.44e-11 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    310x |  4.534 ms | 0.03% |  4.516 ms | 0.03% |  59.435G |    310x |  4.513 ms |       8.15e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    322x |  4.534 ms | 0.03% |  4.517 ms | 0.03% |  59.432G |    322x |  4.513 ms |       1.36e+01 |    1.83e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    326x |  4.535 ms | 0.04% |  4.518 ms | 0.03% |  59.413G |    326x |  4.514 ms |       6.59e+00 |    1.67e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    408x |  4.544 ms | 0.03% |  4.526 ms | 0.03% |  59.304G |    408x |  4.523 ms |       6.15e+00 |    9.95e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    300x |  1.952 ms | 0.07% |  1.936 ms | 0.05% | 138.658G |    300x |  1.933 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    300x |  1.952 ms | 0.07% |  1.936 ms | 0.05% | 138.656G |    300x |  1.933 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    330x |  1.952 ms | 0.06% |  1.936 ms | 0.04% | 138.669G |    330x |  1.933 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    274x |  1.952 ms | 0.07% |  1.936 ms | 0.04% | 138.670G |    274x |  1.933 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |    Native_FP64_Tiled |    268435456 |    314x |  8.314 ms | 0.03% |  8.297 ms | 0.03% |  32.352G |    314x |  8.294 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    320x |  8.313 ms | 0.02% |  8.297 ms | 0.02% |  32.354G |    320x |  8.293 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    324x |  8.312 ms | 0.02% |  8.296 ms | 0.02% |  32.359G |    324x |  8.292 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    576x |  8.312 ms | 0.02% |  8.295 ms | 0.02% |  32.359G |    576x |  8.292 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    314x |  2.657 ms | 0.10% |  2.641 ms | 0.03% | 101.658G |    314x |  2.637 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    354x |  2.657 ms | 0.07% |  2.641 ms | 0.06% | 101.639G |    354x |  2.638 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    314x |  2.657 ms | 0.05% |  2.641 ms | 0.04% | 101.646G |    314x |  2.638 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    310x |  2.657 ms | 0.05% |  2.641 ms | 0.04% | 101.648G |    310x |  2.638 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    360x | 18.829 ms | 0.01% | 18.813 ms | 0.01% |  14.269G |    360x | 18.811 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    344x | 18.830 ms | 0.01% | 18.813 ms | 0.01% |  14.268G |    344x | 18.809 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    310x | 18.829 ms | 0.01% | 18.813 ms | 0.01% |  14.269G |    310x | 18.810 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    400x | 18.831 ms | 0.01% | 18.814 ms | 0.01% |  14.268G |    400x | 18.809 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    330x |  5.886 ms | 0.03% |  5.869 ms | 0.02% |  45.739G |    330x |  5.865 ms |       7.13e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    334x |  5.886 ms | 0.02% |  5.869 ms | 0.02% |  45.739G |    334x |  5.865 ms |       1.63e+01 |    1.39e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    302x |  5.886 ms | 0.02% |  5.869 ms | 0.02% |  45.739G |    302x |  5.865 ms |       6.16e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    324x |  5.886 ms | 0.03% |  5.869 ms | 0.03% |  45.739G |    324x |  5.865 ms |       5.86e+00 |    9.64e-12 |    PASS |

## bench_fir64

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |                uFP64 | 1073741824 |    360x |   1.299 ms | 0.13% |   1.283 ms | 0.11% | 837.104G | 209.276 GB/s | 13.10% |    409x |   1.284 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    364x |   1.306 ms | 0.15% |   1.290 ms | 0.13% | 832.664G | 208.166 GB/s | 13.03% |    406x |   1.297 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    382x |   1.329 ms | 0.16% |   1.312 ms | 0.15% | 818.096G | 204.524 GB/s | 12.80% |    399x |   1.318 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    414x |   1.390 ms | 0.16% |   1.374 ms | 0.14% | 781.508G | 195.377 GB/s | 12.23% |    414x |   1.373 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    304x | 236.648 us | 0.74% | 220.431 us | 0.60% |   4.871T |   1.218 TB/s | 76.23% |   2391x | 214.545 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    300x |   1.424 ms | 0.10% |   1.408 ms | 0.07% | 762.444G | 190.611 GB/s | 11.93% |    373x |   1.406 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    346x |   1.424 ms | 0.09% |   1.408 ms | 0.07% | 762.447G | 190.612 GB/s | 11.93% |    372x |   1.405 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    302x |   1.424 ms | 0.10% |   1.408 ms | 0.07% | 762.580G | 190.645 GB/s | 11.93% |    373x |   1.406 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    372x |   1.424 ms | 0.10% |   1.408 ms | 0.07% | 762.621G | 190.656 GB/s | 11.93% |    372x |   1.405 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    360x | 227.647 us | 0.63% | 211.524 us | 0.44% |   5.076T |   1.269 TB/s | 79.44% |   2454x | 208.108 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    328x |  18.676 ms | 0.01% |  18.660 ms | 0.01% |  57.543G |  14.386 GB/s |  0.90% |    328x |  18.659 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    316x |  18.677 ms | 0.01% |  18.660 ms | 0.01% |  57.541G |  14.385 GB/s |  0.90% |    316x |  18.659 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    602x | 760.822 us | 0.87% | 744.583 us | 0.87% |   1.442T | 360.519 GB/s | 22.57% |    695x | 763.743 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    562x | 766.691 us | 0.78% | 750.550 us | 0.78% |   1.431T | 357.652 GB/s | 22.39% |    683x | 770.238 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    594x | 776.346 us | 0.81% | 760.281 us | 0.82% |   1.412T | 353.075 GB/s | 22.10% |    682x | 780.288 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    644x | 810.688 us | 0.90% | 794.542 us | 0.91% |   1.351T | 337.850 GB/s | 21.15% |    651x | 811.953 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    306x | 235.178 us | 0.51% | 218.970 us | 0.31% |   4.904T |   1.226 TB/s | 76.74% |   2387x | 219.191 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    302x | 303.180 us | 0.53% | 286.997 us | 0.42% |   3.741T | 935.327 GB/s | 58.55% |   1800x | 281.043 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    470x |   1.653 ms | 0.17% |   1.637 ms | 0.16% | 655.832G | 163.958 GB/s | 10.26% |    470x |   1.635 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    348x |   2.342 ms | 0.07% |   2.326 ms | 0.06% | 461.610G | 115.403 GB/s |  7.22% |    348x |   2.325 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    340x |   1.540 ms | 0.15% |   1.524 ms | 0.13% | 704.519G | 176.130 GB/s | 11.02% |    343x |   1.534 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    894x |   1.547 ms | 0.38% |   1.531 ms | 0.38% | 701.490G | 175.373 GB/s | 10.98% |    894x |   1.545 ms |       6.68e-14 |    4.05e-11 |    PASS |
