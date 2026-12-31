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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 1.226107ms GPU, 1.250345ms CPU, 0.42s total GPU, 0.43s total wall, 340x 
Pass: Batch: 1.254347ms GPU, 0.53s total GPU, 0.53s total wall, 421x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.486855ms GPU, 0.511041ms CPU, 0.17s total GPU, 0.18s total wall, 342x 
Pass: Batch: 0.493911ms GPU, 0.52s total GPU, 0.52s total wall, 1051x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.934455ms GPU, 0.958457ms CPU, 0.54s total GPU, 0.57s total wall, 580x 
Pass: Batch: 0.930943ms GPU, 0.54s total GPU, 0.54s total wall, 580x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 2.128065ms GPU, 2.152190ms CPU, 1.46s total GPU, 1.49s total wall, 684x 
Pass: Batch: 2.133149ms GPU, 1.46s total GPU, 1.46s total wall, 684x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 3.101517ms GPU, 3.125870ms CPU, 1.78s total GPU, 1.81s total wall, 574x 
Pass: Batch: 3.111404ms GPU, 1.79s total GPU, 1.79s total wall, 574x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.540708ms GPU, 0.564916ms CPU, 0.20s total GPU, 0.22s total wall, 372x 
Pass: Batch: 0.549441ms GPU, 0.53s total GPU, 0.53s total wall, 958x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 1.010822ms GPU, 1.034858ms CPU, 0.61s total GPU, 0.64s total wall, 602x 
Pass: Batch: 1.008330ms GPU, 0.61s total GPU, 0.61s total wall, 602x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 2.396240ms GPU, 2.420383ms CPU, 1.25s total GPU, 1.27s total wall, 522x 
Pass: Batch: 2.402577ms GPU, 1.25s total GPU, 1.25s total wall, 522x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 3.617713ms GPU, 3.641971ms CPU, 3.94s total GPU, 3.98s total wall, 1088x 
Pass: Batch: 3.626113ms GPU, 3.95s total GPU, 3.95s total wall, 1088x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.614807ms GPU, 0.638903ms CPU, 0.30s total GPU, 0.33s total wall, 496x 
Pass: Batch: 0.623030ms GPU, 0.53s total GPU, 0.53s total wall, 849x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 1.080199ms GPU, 1.104125ms CPU, 0.60s total GPU, 0.63s total wall, 558x 
Pass: Batch: 1.070941ms GPU, 0.60s total GPU, 0.60s total wall, 558x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 2.434241ms GPU, 2.458445ms CPU, 1.18s total GPU, 1.20s total wall, 484x 
Pass: Batch: 2.442602ms GPU, 1.18s total GPU, 1.18s total wall, 484x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 3.620553ms GPU, 3.644845ms CPU, 2.30s total GPU, 2.33s total wall, 636x 
Pass: Batch: 3.630328ms GPU, 2.31s total GPU, 2.31s total wall, 636x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.408708ms GPU, 7.433103ms CPU, 2.24s total GPU, 2.25s total wall, 302x 
Pass: Batch: 7.408731ms GPU, 2.24s total GPU, 2.24s total wall, 302x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.411952ms GPU, 7.436217ms CPU, 2.28s total GPU, 2.30s total wall, 308x 
Pass: Batch: 7.412290ms GPU, 2.28s total GPU, 2.28s total wall, 308x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.430337ms GPU, 7.454681ms CPU, 2.29s total GPU, 2.30s total wall, 308x 
Pass: Batch: 7.430610ms GPU, 2.29s total GPU, 2.29s total wall, 308x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.462509ms GPU, 7.486844ms CPU, 2.31s total GPU, 2.33s total wall, 310x 
Pass: Batch: 7.464193ms GPU, 2.31s total GPU, 2.31s total wall, 310x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.099156ms GPU, 3.123406ms CPU, 0.79s total GPU, 0.80s total wall, 256x 
Pass: Batch: 3.109764ms GPU, 0.80s total GPU, 0.80s total wall, 256x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.099566ms GPU, 3.123835ms CPU, 0.97s total GPU, 0.98s total wall, 312x 
Pass: Batch: 3.107161ms GPU, 0.97s total GPU, 0.97s total wall, 312x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.099005ms GPU, 3.123236ms CPU, 1.00s total GPU, 1.01s total wall, 322x 
Pass: Batch: 3.106902ms GPU, 1.00s total GPU, 1.00s total wall, 322x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.099197ms GPU, 3.123270ms CPU, 0.99s total GPU, 1.00s total wall, 318x 
Pass: Batch: 3.106974ms GPU, 0.99s total GPU, 0.99s total wall, 318x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.751556ms GPU, 0.776358ms CPU, 0.27s total GPU, 0.29s total wall, 358x 
Pass: Batch: 0.766864ms GPU, 0.53s total GPU, 0.53s total wall, 688x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.746825ms GPU, 0.771521ms CPU, 0.24s total GPU, 0.26s total wall, 324x 
Pass: Batch: 0.761769ms GPU, 0.53s total GPU, 0.53s total wall, 694x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.753793ms GPU, 0.778671ms CPU, 0.36s total GPU, 0.39s total wall, 484x 
Pass: Batch: 0.762071ms GPU, 0.53s total GPU, 0.53s total wall, 694x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.751247ms GPU, 0.775986ms CPU, 0.26s total GPU, 0.28s total wall, 352x 
Pass: Batch: 0.757511ms GPU, 0.53s total GPU, 0.53s total wall, 695x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 1.479508ms GPU, 1.503552ms CPU, 0.86s total GPU, 0.88s total wall, 578x 
Pass: Batch: 1.467489ms GPU, 0.85s total GPU, 0.85s total wall, 578x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 1.469102ms GPU, 1.493077ms CPU, 0.58s total GPU, 0.60s total wall, 394x 
Pass: Batch: 1.467444ms GPU, 0.58s total GPU, 0.58s total wall, 394x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 1.469109ms GPU, 1.493080ms CPU, 0.44s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.467475ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 1.469117ms GPU, 1.493085ms CPU, 0.45s total GPU, 0.46s total wall, 304x 
Pass: Batch: 1.467487ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 2.802220ms GPU, 2.826980ms CPU, 1.84s total GPU, 1.87s total wall, 658x 
Pass: Batch: 2.819842ms GPU, 1.86s total GPU, 1.86s total wall, 658x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 2.809230ms GPU, 2.834017ms CPU, 1.61s total GPU, 1.64s total wall, 574x 
Pass: Batch: 2.825573ms GPU, 1.62s total GPU, 1.62s total wall, 574x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 2.805326ms GPU, 2.830060ms CPU, 1.78s total GPU, 1.81s total wall, 634x 
Pass: Batch: 2.826380ms GPU, 1.79s total GPU, 1.79s total wall, 634x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 2.806532ms GPU, 2.831277ms CPU, 1.76s total GPU, 1.79s total wall, 626x 
Pass: Batch: 2.826559ms GPU, 1.77s total GPU, 1.77s total wall, 626x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.503442ms GPU, 1.527857ms CPU, 0.45s total GPU, 0.47s total wall, 302x 
Pass: Batch: 1.526616ms GPU, 0.52s total GPU, 0.52s total wall, 341x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.504772ms GPU, 1.529251ms CPU, 0.47s total GPU, 0.48s total wall, 310x 
Pass: Batch: 1.523171ms GPU, 0.53s total GPU, 0.53s total wall, 348x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.507567ms GPU, 1.532026ms CPU, 0.41s total GPU, 0.43s total wall, 274x 
Pass: Batch: 1.526073ms GPU, 0.53s total GPU, 0.53s total wall, 347x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.513561ms GPU, 1.537905ms CPU, 0.45s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.532824ms GPU, 0.53s total GPU, 0.53s total wall, 346x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 2.816999ms GPU, 2.841428ms CPU, 0.47s total GPU, 0.48s total wall, 166x 
Pass: Batch: 2.848157ms GPU, 0.53s total GPU, 0.53s total wall, 186x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 2.813719ms GPU, 2.837965ms CPU, 0.51s total GPU, 0.51s total wall, 180x 
Pass: Batch: 2.853398ms GPU, 0.53s total GPU, 0.53s total wall, 186x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 2.827411ms GPU, 2.851916ms CPU, 0.86s total GPU, 0.87s total wall, 304x 
Pass: Batch: 2.845019ms GPU, 0.86s total GPU, 0.86s total wall, 304x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 2.844423ms GPU, 2.868767ms CPU, 0.88s total GPU, 0.89s total wall, 308x 
Pass: Batch: 2.857093ms GPU, 0.88s total GPU, 0.88s total wall, 308x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 2.549265ms GPU, 2.573293ms CPU, 1.08s total GPU, 1.10s total wall, 424x 
Pass: Batch: 2.540674ms GPU, 1.08s total GPU, 1.08s total wall, 424x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 2.542290ms GPU, 2.566325ms CPU, 1.10s total GPU, 1.12s total wall, 434x 
Pass: Batch: 2.540690ms GPU, 1.10s total GPU, 1.10s total wall, 434x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 2.542251ms GPU, 2.566343ms CPU, 0.98s total GPU, 0.99s total wall, 384x 
Pass: Batch: 2.540688ms GPU, 0.98s total GPU, 0.98s total wall, 384x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 2.542308ms GPU, 2.566434ms CPU, 0.79s total GPU, 0.80s total wall, 310x 
Pass: Batch: 2.540686ms GPU, 0.79s total GPU, 0.79s total wall, 310x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 2.333269ms GPU, 2.357252ms CPU, 0.71s total GPU, 0.72s total wall, 304x 
Pass: Batch: 2.331628ms GPU, 0.71s total GPU, 0.71s total wall, 304x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 2.333391ms GPU, 2.357288ms CPU, 0.76s total GPU, 0.78s total wall, 326x 
Pass: Batch: 2.331632ms GPU, 0.76s total GPU, 0.76s total wall, 326x
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 2.333212ms GPU, 2.357233ms CPU, 0.70s total GPU, 0.71s total wall, 300x 
Pass: Batch: 2.331621ms GPU, 0.70s total GPU, 0.70s total wall, 300x
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 2.333334ms GPU, 2.357358ms CPU, 0.95s total GPU, 0.97s total wall, 408x 
Pass: Batch: 2.331658ms GPU, 0.95s total GPU, 0.95s total wall, 408x
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.842950ms GPU, 0.867855ms CPU, 0.32s total GPU, 0.34s total wall, 378x 
Pass: Batch: 0.861616ms GPU, 0.53s total GPU, 0.53s total wall, 614x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.646232ms GPU, 0.671266ms CPU, 0.24s total GPU, 0.26s total wall, 374x 
Pass: Batch: 0.664370ms GPU, 0.53s total GPU, 0.53s total wall, 796x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 3.705659ms GPU, 3.730508ms CPU, 2.49s total GPU, 2.52s total wall, 672x 
Pass: Batch: 3.736955ms GPU, 2.51s total GPU, 2.51s total wall, 672x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 3.979672ms GPU, 4.004567ms CPU, 2.35s total GPU, 2.38s total wall, 590x 
Pass: Batch: 4.001405ms GPU, 2.36s total GPU, 2.36s total wall, 590x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 3.990571ms GPU, 4.015425ms CPU, 3.08s total GPU, 3.12s total wall, 772x 
Pass: Batch: 4.007238ms GPU, 3.09s total GPU, 3.09s total wall, 772x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.699199ms GPU, 0.724270ms CPU, 0.29s total GPU, 0.31s total wall, 414x 
Pass: Batch: 0.722206ms GPU, 0.53s total GPU, 0.53s total wall, 735x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 4.320040ms GPU, 4.345293ms CPU, 3.08s total GPU, 3.11s total wall, 712x 
Pass: Batch: 4.335583ms GPU, 3.09s total GPU, 3.09s total wall, 712x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 4.691857ms GPU, 4.716964ms CPU, 3.32s total GPU, 3.35s total wall, 708x 
Pass: Batch: 4.714062ms GPU, 3.34s total GPU, 3.34s total wall, 708x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 4.694030ms GPU, 4.719019ms CPU, 3.18s total GPU, 3.21s total wall, 678x 
Pass: Batch: 4.713672ms GPU, 3.20s total GPU, 3.20s total wall, 678x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.847015ms GPU, 2.871753ms CPU, 0.86s total GPU, 0.87s total wall, 302x 
Pass: Batch: 2.895563ms GPU, 0.87s total GPU, 0.87s total wall, 302x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.847953ms GPU, 2.872676ms CPU, 0.71s total GPU, 0.72s total wall, 250x 
Pass: Batch: 2.893447ms GPU, 0.72s total GPU, 0.72s total wall, 250x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.849636ms GPU, 2.874344ms CPU, 0.86s total GPU, 0.87s total wall, 302x 
Pass: Batch: 2.890165ms GPU, 0.87s total GPU, 0.87s total wall, 302x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.860904ms GPU, 2.885664ms CPU, 1.71s total GPU, 1.74s total wall, 598x 
Pass: Batch: 2.884288ms GPU, 1.72s total GPU, 1.72s total wall, 598x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.816516ms GPU, 1.841318ms CPU, 0.59s total GPU, 0.60s total wall, 324x 
Pass: Batch: 1.855415ms GPU, 0.60s total GPU, 0.60s total wall, 324x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.815146ms GPU, 1.840095ms CPU, 0.79s total GPU, 0.81s total wall, 434x 
Pass: Batch: 1.848476ms GPU, 0.80s total GPU, 0.80s total wall, 434x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.825946ms GPU, 1.850826ms CPU, 1.50s total GPU, 1.54s total wall, 824x 
Pass: Batch: 1.850192ms GPU, 1.52s total GPU, 1.52s total wall, 824x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.814679ms GPU, 1.839537ms CPU, 0.60s total GPU, 0.62s total wall, 332x 
Pass: Batch: 1.853921ms GPU, 0.62s total GPU, 0.62s total wall, 332x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 3.091697ms GPU, 3.116625ms CPU, 2.66s total GPU, 2.70s total wall, 860x 
Pass: Batch: 3.112827ms GPU, 2.68s total GPU, 2.68s total wall, 860x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 3.094684ms GPU, 3.119737ms CPU, 3.00s total GPU, 3.04s total wall, 968x 
Pass: Batch: 3.113872ms GPU, 3.01s total GPU, 3.01s total wall, 968x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 3.098256ms GPU, 3.123317ms CPU, 3.20s total GPU, 3.25s total wall, 1034x 
Pass: Batch: 3.117704ms GPU, 3.22s total GPU, 3.22s total wall, 1034x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 3.074225ms GPU, 3.099273ms CPU, 0.98s total GPU, 0.99s total wall, 318x 
Pass: Batch: 3.103007ms GPU, 0.99s total GPU, 0.99s total wall, 318x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 1.877701ms GPU, 1.901790ms CPU, 0.63s total GPU, 0.65s total wall, 338x 
Pass: Batch: 1.873447ms GPU, 0.63s total GPU, 0.63s total wall, 338x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 1.875489ms GPU, 1.899550ms CPU, 0.58s total GPU, 0.60s total wall, 310x 
Pass: Batch: 1.873867ms GPU, 0.58s total GPU, 0.58s total wall, 310x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 1.875104ms GPU, 1.899199ms CPU, 0.60s total GPU, 0.61s total wall, 320x 
Pass: Batch: 1.873472ms GPU, 0.60s total GPU, 0.60s total wall, 320x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 1.875390ms GPU, 1.899384ms CPU, 0.61s total GPU, 0.62s total wall, 324x 
Pass: Batch: 1.873519ms GPU, 0.61s total GPU, 0.61s total wall, 324x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 3.536167ms GPU, 3.562342ms CPU, 2.07s total GPU, 2.10s total wall, 586x 
Pass: Batch: 3.558180ms GPU, 2.09s total GPU, 2.09s total wall, 586x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 6.920092ms GPU, 6.946021ms CPU, 5.40s total GPU, 5.43s total wall, 780x 
Pass: Batch: 6.931936ms GPU, 5.41s total GPU, 5.41s total wall, 780x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 15.021652ms GPU, 15.047900ms CPU, 12.11s total GPU, 12.15s total wall, 806x 
Pass: Batch: 15.037524ms GPU, 12.12s total GPU, 12.12s total wall, 806x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 16.461920ms GPU, 16.488381ms CPU, 10.47s total GPU, 10.50s total wall, 636x 
Pass: Batch: 16.472553ms GPU, 10.48s total GPU, 10.48s total wall, 636x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 3.548979ms GPU, 3.575352ms CPU, 1.06s total GPU, 1.08s total wall, 300x 
Pass: Batch: 3.548846ms GPU, 1.06s total GPU, 1.06s total wall, 300x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 6.908215ms GPU, 6.934106ms CPU, 5.95s total GPU, 5.99s total wall, 862x 
Pass: Batch: 6.902818ms GPU, 5.95s total GPU, 5.95s total wall, 862x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 14.713296ms GPU, 14.739577ms CPU, 13.54s total GPU, 13.58s total wall, 920x 
Pass: Batch: 14.709305ms GPU, 13.53s total GPU, 13.53s total wall, 920x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 16.842684ms GPU, 16.869207ms CPU, 7.04s total GPU, 7.06s total wall, 418x 
Pass: Batch: 16.849917ms GPU, 7.04s total GPU, 7.04s total wall, 418x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.839899ms GPU, 30.864672ms CPU, 9.31s total GPU, 9.33s total wall, 302x 
Pass: Batch: 30.827269ms GPU, 9.31s total GPU, 9.31s total wall, 302x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.830779ms GPU, 30.855234ms CPU, 10.67s total GPU, 10.68s total wall, 346x 
Pass: Batch: 30.827266ms GPU, 10.67s total GPU, 10.67s total wall, 346x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.830087ms GPU, 30.854767ms CPU, 9.31s total GPU, 9.32s total wall, 302x 
Pass: Batch: 30.826834ms GPU, 9.31s total GPU, 9.31s total wall, 302x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.830064ms GPU, 30.854570ms CPU, 9.68s total GPU, 9.69s total wall, 314x 
Pass: Batch: 30.826534ms GPU, 9.68s total GPU, 9.68s total wall, 314x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.959036ms GPU, 3.983246ms CPU, 1.64s total GPU, 1.66s total wall, 414x 
Pass: Batch: 3.972892ms GPU, 1.64s total GPU, 1.64s total wall, 414x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.962775ms GPU, 3.986954ms CPU, 2.32s total GPU, 2.35s total wall, 586x 
Pass: Batch: 3.974862ms GPU, 2.33s total GPU, 2.33s total wall, 586x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.966192ms GPU, 3.990373ms CPU, 2.09s total GPU, 2.12s total wall, 528x 
Pass: Batch: 3.976436ms GPU, 2.10s total GPU, 2.10s total wall, 528x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.967674ms GPU, 3.991877ms CPU, 2.05s total GPU, 2.07s total wall, 516x 
Pass: Batch: 3.981969ms GPU, 2.05s total GPU, 2.05s total wall, 516x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.066816ms GPU, 4.091049ms CPU, 2.20s total GPU, 2.23s total wall, 542x 
Pass: Batch: 4.070638ms GPU, 2.21s total GPU, 2.21s total wall, 542x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.067291ms GPU, 4.091313ms CPU, 3.16s total GPU, 3.19s total wall, 776x 
Pass: Batch: 4.070578ms GPU, 3.16s total GPU, 3.16s total wall, 776x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.072407ms GPU, 4.096425ms CPU, 2.94s total GPU, 2.97s total wall, 722x 
Pass: Batch: 4.071943ms GPU, 2.94s total GPU, 2.94s total wall, 722x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.072388ms GPU, 4.096606ms CPU, 1.75s total GPU, 1.77s total wall, 430x 
Pass: Batch: 4.072822ms GPU, 1.75s total GPU, 1.75s total wall, 430x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 16.627915ms GPU, 16.654249ms CPU, 9.84s total GPU, 9.87s total wall, 592x 
Pass: Batch: 16.639770ms GPU, 9.85s total GPU, 9.85s total wall, 592x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 16.636719ms GPU, 16.663244ms CPU, 6.85s total GPU, 6.87s total wall, 412x 
Pass: Batch: 16.643959ms GPU, 6.86s total GPU, 6.86s total wall, 412x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 16.645426ms GPU, 16.671762ms CPU, 8.96s total GPU, 8.98s total wall, 538x 
Pass: Batch: 16.654175ms GPU, 8.96s total GPU, 8.96s total wall, 538x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 16.661823ms GPU, 16.688199ms CPU, 6.26s total GPU, 6.28s total wall, 376x 
Pass: Batch: 16.665919ms GPU, 6.27s total GPU, 6.27s total wall, 376x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 17.279517ms GPU, 17.305760ms CPU, 4.15s total GPU, 4.16s total wall, 240x 
Pass: Batch: 17.262165ms GPU, 4.14s total GPU, 4.14s total wall, 240x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 17.265897ms GPU, 17.291891ms CPU, 5.01s total GPU, 5.02s total wall, 290x 
Pass: Batch: 17.262010ms GPU, 5.01s total GPU, 5.01s total wall, 290x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 17.265876ms GPU, 17.292070ms CPU, 5.25s total GPU, 5.26s total wall, 304x 
Pass: Batch: 17.262215ms GPU, 5.25s total GPU, 5.25s total wall, 304x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 17.266364ms GPU, 17.292422ms CPU, 5.63s total GPU, 5.64s total wall, 326x 
Pass: Batch: 17.262017ms GPU, 5.63s total GPU, 5.63s total wall, 326x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 23.033024ms GPU, 23.057445ms CPU, 8.80s total GPU, 8.82s total wall, 382x 
Pass: Batch: 23.029861ms GPU, 8.80s total GPU, 8.80s total wall, 382x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 23.033139ms GPU, 23.057344ms CPU, 8.29s total GPU, 8.31s total wall, 360x 
Pass: Batch: 23.029751ms GPU, 8.29s total GPU, 8.29s total wall, 360x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 23.033122ms GPU, 23.057456ms CPU, 7.97s total GPU, 7.98s total wall, 346x 
Pass: Batch: 23.029834ms GPU, 7.97s total GPU, 7.97s total wall, 346x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 23.033122ms GPU, 23.057517ms CPU, 8.20s total GPU, 8.22s total wall, 356x 
Pass: Batch: 23.029855ms GPU, 8.20s total GPU, 8.20s total wall, 356x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.638177ms GPU, 0.663166ms CPU, 0.24s total GPU, 0.26s total wall, 374x 
Pass: Batch: 0.660998ms GPU, 0.53s total GPU, 0.53s total wall, 806x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.704797ms GPU, 0.729817ms CPU, 0.28s total GPU, 0.29s total wall, 392x 
Pass: Batch: 0.727237ms GPU, 0.53s total GPU, 0.53s total wall, 731x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.668007ms GPU, 0.693203ms CPU, 0.24s total GPU, 0.26s total wall, 362x 
Pass: Batch: 0.691261ms GPU, 0.53s total GPU, 0.53s total wall, 768x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 1.055040ms GPU, 1.080035ms CPU, 0.33s total GPU, 0.34s total wall, 310x 
Pass: Batch: 1.078402ms GPU, 0.53s total GPU, 0.53s total wall, 490x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 6.501794ms GPU, 6.526275ms CPU, 3.71s total GPU, 3.73s total wall, 570x 
Pass: Batch: 6.535171ms GPU, 3.73s total GPU, 3.73s total wall, 570x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 9.177039ms GPU, 9.201543ms CPU, 4.37s total GPU, 4.39s total wall, 476x 
Pass: Batch: 9.237949ms GPU, 4.40s total GPU, 4.40s total wall, 476x
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 9.192531ms GPU, 9.216948ms CPU, 3.40s total GPU, 3.42s total wall, 370x 
Pass: Batch: 9.222849ms GPU, 3.41s total GPU, 3.41s total wall, 370x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.137141ms GPU, 6.161710ms CPU, 0.59s total GPU, 0.59s total wall, 96x 
Pass: Batch: 6.214624ms GPU, 0.60s total GPU, 0.60s total wall, 96x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.182288ms GPU, 6.206761ms CPU, 3.09s total GPU, 3.11s total wall, 500x 
Pass: Batch: 6.199472ms GPU, 3.10s total GPU, 3.10s total wall, 500x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.134113ms GPU, 6.158544ms CPU, 0.71s total GPU, 0.72s total wall, 116x 
Pass: Batch: 6.242083ms GPU, 0.72s total GPU, 0.72s total wall, 116x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.135511ms GPU, 6.159901ms CPU, 0.61s total GPU, 0.62s total wall, 100x 
Pass: Batch: 6.236939ms GPU, 0.62s total GPU, 0.62s total wall, 100x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 58.192706ms GPU, 58.217900ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.189177ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 58.190539ms GPU, 58.215936ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.189039ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 58.191742ms GPU, 58.217100ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.189930ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 58.191801ms GPU, 58.217055ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.190139ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 3.067985ms GPU, 3.092819ms CPU, 1.75s total GPU, 1.77s total wall, 570x 
Pass: Batch: 3.105084ms GPU, 1.77s total GPU, 1.77s total wall, 570x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 3.089659ms GPU, 3.114543ms CPU, 0.95s total GPU, 0.96s total wall, 306x 
Pass: Batch: 3.122253ms GPU, 0.96s total GPU, 0.96s total wall, 306x
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 3.136933ms GPU, 3.161778ms CPU, 0.98s total GPU, 1.00s total wall, 314x 
Pass: Batch: 3.160005ms GPU, 0.99s total GPU, 0.99s total wall, 314x
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 3.246723ms GPU, 3.271620ms CPU, 2.73s total GPU, 2.77s total wall, 842x 
Pass: Batch: 3.273063ms GPU, 2.76s total GPU, 2.76s total wall, 842x
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 5.587159ms GPU, 5.611909ms CPU, 0.77s total GPU, 0.78s total wall, 138x 
Pass: Batch: 5.667350ms GPU, 0.78s total GPU, 0.78s total wall, 138x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 5.684964ms GPU, 5.709766ms CPU, 7.92s total GPU, 7.99s total wall, 1394x 
Pass: Batch: 5.709425ms GPU, 7.96s total GPU, 7.96s total wall, 1394x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 5.780172ms GPU, 5.804956ms CPU, 3.84s total GPU, 3.87s total wall, 664x 
Pass: Batch: 5.807297ms GPU, 3.86s total GPU, 3.86s total wall, 664x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 5.975183ms GPU, 5.999961ms CPU, 3.08s total GPU, 3.11s total wall, 516x 
Pass: Batch: 6.002019ms GPU, 3.10s total GPU, 3.10s total wall, 516x
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 4.388444ms GPU, 4.412559ms CPU, 1.32s total GPU, 1.33s total wall, 300x 
Pass: Batch: 4.383833ms GPU, 1.32s total GPU, 1.32s total wall, 300x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 4.385732ms GPU, 4.409998ms CPU, 1.34s total GPU, 1.36s total wall, 306x 
Pass: Batch: 4.383905ms GPU, 1.34s total GPU, 1.34s total wall, 306x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 4.385642ms GPU, 4.409803ms CPU, 1.35s total GPU, 1.36s total wall, 308x 
Pass: Batch: 4.383920ms GPU, 1.35s total GPU, 1.35s total wall, 308x
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 4.385671ms GPU, 4.409919ms CPU, 1.33s total GPU, 1.35s total wall, 304x 
Pass: Batch: 4.384054ms GPU, 1.33s total GPU, 1.33s total wall, 304x
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA A40

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |        TC_FP64_32lane | 503316480 |    340x |   1.250 ms | 1.42% |   1.226 ms | 1.44% | 410.500G |    421x |   1.254 ms |       1.06e-15 |    1.06e-15 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    342x | 511.041 us | 0.86% | 486.855 us | 0.87% |   1.034T |   1051x | 493.911 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    580x | 958.457 us | 2.92% | 934.455 us | 2.99% | 538.620G |    580x | 930.943 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    684x |   2.152 ms | 1.60% |   2.128 ms | 1.61% | 236.514G |    684x |   2.133 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    574x |   3.126 ms | 0.68% |   3.102 ms | 0.68% | 162.281G |    574x |   3.111 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    372x | 564.916 us | 1.12% | 540.708 us | 1.15% | 930.847G |    958x | 549.441 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    602x |   1.035 ms | 2.88% |   1.011 ms | 2.94% | 497.928G |    602x |   1.008 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    522x |   2.420 ms | 1.11% |   2.396 ms | 1.12% | 210.044G |    522x |   2.403 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |   1088x |   3.642 ms | 0.55% |   3.618 ms | 0.55% | 139.126G |   1088x |   3.626 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    496x | 638.903 us | 0.33% | 614.807 us | 0.33% | 818.658G |    849x | 623.030 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    558x |   1.104 ms | 2.76% |   1.080 ms | 2.82% | 465.948G |    558x |   1.071 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    484x |   2.458 ms | 1.29% |   2.434 ms | 1.30% | 206.765G |    484x |   2.443 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    636x |   3.645 ms | 0.69% |   3.621 ms | 0.69% | 139.016G |    636x |   3.630 ms |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    302x |   7.433 ms | 0.14% |   7.409 ms | 0.14% |  67.936G |    302x |   7.409 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    308x |   7.436 ms | 0.13% |   7.412 ms | 0.13% |  67.906G |    308x |   7.412 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    308x |   7.455 ms | 0.15% |   7.430 ms | 0.15% |  67.738G |    308x |   7.431 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    310x |   7.487 ms | 0.19% |   7.463 ms | 0.19% |  67.446G |    310x |   7.464 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    256x |   3.123 ms | 0.22% |   3.099 ms | 0.23% | 162.404G |    256x |   3.110 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    312x |   3.124 ms | 0.20% |   3.100 ms | 0.21% | 162.383G |    312x |   3.107 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    322x |   3.123 ms | 0.23% |   3.099 ms | 0.23% | 162.412G |    322x |   3.107 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    318x |   3.123 ms | 0.23% |   3.099 ms | 0.23% | 162.402G |    318x |   3.107 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    358x | 776.358 us | 1.89% | 751.556 us | 1.92% | 669.699G |    688x | 766.864 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    324x | 771.521 us | 1.35% | 746.825 us | 1.38% | 673.942G |    694x | 761.769 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    484x | 778.671 us | 1.47% | 753.793 us | 1.50% | 667.712G |    694x | 762.071 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    352x | 775.986 us | 1.42% | 751.247 us | 1.45% | 669.975G |    695x | 757.511 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    578x |   1.504 ms | 1.60% |   1.480 ms | 1.62% | 340.192G |    578x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    394x |   1.493 ms | 0.06% |   1.469 ms | 0.04% | 342.601G |    394x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    300x |   1.493 ms | 0.05% |   1.469 ms | 0.04% | 342.600G |    357x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    304x |   1.493 ms | 0.05% |   1.469 ms | 0.04% | 342.598G |    356x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    658x |   2.827 ms | 1.22% |   2.802 ms | 1.23% | 179.614G |    658x |   2.820 ms |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    574x |   2.834 ms | 0.98% |   2.809 ms | 0.99% | 179.165G |    574x |   2.826 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    634x |   2.830 ms | 1.09% |   2.805 ms | 1.10% | 179.415G |    634x |   2.826 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    626x |   2.831 ms | 1.03% |   2.807 ms | 1.04% | 179.338G |    626x |   2.827 ms |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    302x |   1.528 ms | 0.71% |   1.503 ms | 0.72% | 334.776G |    341x |   1.527 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    310x |   1.529 ms | 0.87% |   1.505 ms | 0.88% | 334.480G |    348x |   1.523 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    274x |   1.532 ms | 0.75% |   1.508 ms | 0.75% | 333.860G |    347x |   1.526 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    300x |   1.538 ms | 0.83% |   1.514 ms | 0.85% | 332.538G |    346x |   1.533 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    166x |   2.841 ms | 0.40% |   2.817 ms | 0.40% | 178.671G |    186x |   2.848 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    180x |   2.838 ms | 0.49% |   2.814 ms | 0.50% | 178.879G |    186x |   2.853 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    304x |   2.852 ms | 0.68% |   2.827 ms | 0.69% | 178.013G |    304x |   2.845 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    308x |   2.869 ms | 0.67% |   2.844 ms | 0.67% | 176.949G |    308x |   2.857 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    424x |   2.573 ms | 0.52% |   2.549 ms | 0.52% | 197.436G |    424x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    434x |   2.566 ms | 0.03% |   2.542 ms | 0.02% | 197.978G |    434x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    384x |   2.566 ms | 0.03% |   2.542 ms | 0.02% | 197.981G |    384x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    310x |   2.566 ms | 0.03% |   2.542 ms | 0.02% | 197.976G |    310x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |    304x |   2.357 ms | 0.03% |   2.333 ms | 0.02% | 215.713G |    304x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    326x |   2.357 ms | 0.02% |   2.333 ms | 0.02% | 215.702G |    326x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    300x |   2.357 ms | 0.03% |   2.333 ms | 0.02% | 215.718G |    300x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    408x |   2.357 ms | 0.03% |   2.333 ms | 0.02% | 215.707G |    408x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |

## bench_stencil27

### [0] NVIDIA A40

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |        TC_FP64_ZStream | 452984832 |    378x | 867.855 us | 2.89% | 842.950 us | 2.95% | 537.381G | 322.209 GB/s | 46.29% |    614x | 861.616 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    374x | 671.266 us | 2.62% | 646.232 us | 2.67% | 700.964G | 420.292 GB/s | 60.38% |    796x | 664.370 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    672x |   3.731 ms | 1.62% |   3.706 ms | 1.63% | 122.241G |  73.295 GB/s | 10.53% |    672x |   3.737 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    590x |   4.005 ms | 1.29% |   3.980 ms | 1.30% | 113.825G |  68.248 GB/s |  9.80% |    590x |   4.001 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    772x |   4.015 ms | 1.61% |   3.991 ms | 1.61% | 113.514G |  68.062 GB/s |  9.78% |    772x |   4.007 ms |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    414x | 724.270 us | 3.03% | 699.199 us | 3.07% | 647.862G | 388.453 GB/s | 55.80% |    735x | 722.206 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    712x |   4.345 ms | 1.71% |   4.320 ms | 1.72% | 104.857G |  62.871 GB/s |  9.03% |    712x |   4.336 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    708x |   4.717 ms | 1.38% |   4.692 ms | 1.39% |  96.547G |  57.889 GB/s |  8.32% |    708x |   4.714 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    678x |   4.719 ms | 1.58% |   4.694 ms | 1.58% |  96.502G |  57.862 GB/s |  8.31% |    678x |   4.714 ms |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    302x |   2.872 ms | 1.47% |   2.847 ms | 1.48% | 159.109G |  95.400 GB/s | 13.71% |    302x |   2.896 ms |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    250x |   2.873 ms | 1.35% |   2.848 ms | 1.36% | 159.056G |  95.369 GB/s | 13.70% |    250x |   2.893 ms |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    302x |   2.874 ms | 1.68% |   2.850 ms | 1.69% | 158.962G |  95.312 GB/s | 13.69% |    302x |   2.890 ms |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    598x |   2.886 ms | 1.56% |   2.861 ms | 1.57% | 158.336G |  94.937 GB/s | 13.64% |    598x |   2.884 ms |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    324x |   1.841 ms | 1.46% |   1.817 ms | 1.47% | 249.370G | 149.520 GB/s | 21.48% |    324x |   1.855 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    434x |   1.840 ms | 1.53% |   1.815 ms | 1.54% | 249.558G | 149.633 GB/s | 21.50% |    434x |   1.848 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    824x |   1.851 ms | 1.76% |   1.826 ms | 1.78% | 248.082G | 148.748 GB/s | 21.37% |    824x |   1.850 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    332x |   1.840 ms | 1.78% |   1.815 ms | 1.79% | 249.623G | 149.672 GB/s | 21.50% |    332x |   1.854 ms |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    860x |   3.117 ms | 1.52% |   3.092 ms | 1.53% | 146.517G |  87.850 GB/s | 12.62% |    860x |   3.113 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    968x |   3.120 ms | 1.58% |   3.095 ms | 1.59% | 146.375G |  87.765 GB/s | 12.61% |    968x |   3.114 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |   1034x |   3.123 ms | 1.60% |   3.098 ms | 1.61% | 146.206G |  87.664 GB/s | 12.59% |   1034x |   3.118 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    318x |   3.099 ms | 2.46% |   3.074 ms | 2.47% | 147.349G |  88.349 GB/s | 12.69% |    318x |   3.103 ms |       0.00e+00 |    PASS |
|              Smooth |    Native_FP64_ZStream | 452984832 |    338x |   1.902 ms | 0.35% |   1.878 ms | 0.35% | 241.244G | 144.648 GB/s | 20.78% |    338x |   1.873 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    310x |   1.900 ms | 0.09% |   1.875 ms | 0.08% | 241.529G | 144.819 GB/s | 20.80% |    310x |   1.874 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    320x |   1.899 ms | 0.06% |   1.875 ms | 0.05% | 241.579G | 144.848 GB/s | 20.81% |    320x |   1.873 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    324x |   1.899 ms | 0.08% |   1.875 ms | 0.08% | 241.542G | 144.826 GB/s | 20.81% |    324x |   1.874 ms |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA A40

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|---------|---------|-----------|----------------|-------------|---------|
|             Uniform |       BFP64_DualPipe |    268435456 |    586x |  3.562 ms | 0.96% |  3.536 ms | 0.97% | 75.911G |    586x |  3.558 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    780x |  6.946 ms | 1.72% |  6.920 ms | 1.72% | 38.791G |    780x |  6.932 ms |       8.73e+00 |    2.14e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    806x | 15.048 ms | 0.70% | 15.022 ms | 0.70% | 17.870G |    806x | 15.038 ms |       7.49e+00 |    3.43e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    636x | 16.488 ms | 0.43% | 16.462 ms | 0.43% | 16.306G |    636x | 16.473 ms |       7.02e+00 |    1.33e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    300x |  3.575 ms | 0.55% |  3.549 ms | 0.56% | 75.637G |    300x |  3.549 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    862x |  6.934 ms | 2.77% |  6.908 ms | 2.78% | 38.857G |    862x |  6.903 ms |       8.58e+00 |    1.84e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    920x | 14.740 ms | 1.00% | 14.713 ms | 1.00% | 18.244G |    920x | 14.709 ms |       8.47e+00 |    4.25e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    418x | 16.869 ms | 0.38% | 16.843 ms | 0.38% | 15.938G |    418x | 16.850 ms |       6.75e+00 |    1.19e-11 |    PASS |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    302x | 30.865 ms | 0.16% | 30.840 ms | 0.16% |  8.704G |    302x | 30.827 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    346x | 30.855 ms | 0.00% | 30.831 ms | 0.00% |  8.707G |    346x | 30.827 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    302x | 30.855 ms | 0.00% | 30.830 ms | 0.00% |  8.707G |    302x | 30.827 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    314x | 30.855 ms | 0.00% | 30.830 ms | 0.00% |  8.707G |    314x | 30.827 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    414x |  3.983 ms | 0.63% |  3.959 ms | 0.63% | 67.803G |    414x |  3.973 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    586x |  3.987 ms | 0.21% |  3.963 ms | 0.21% | 67.739G |    586x |  3.975 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    528x |  3.990 ms | 0.35% |  3.966 ms | 0.35% | 67.681G |    528x |  3.976 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    516x |  3.992 ms | 0.38% |  3.968 ms | 0.38% | 67.656G |    516x |  3.982 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    542x |  4.091 ms | 0.42% |  4.067 ms | 0.42% | 66.006G |    542x |  4.071 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    776x |  4.091 ms | 0.38% |  4.067 ms | 0.38% | 65.999G |    776x |  4.071 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    722x |  4.096 ms | 0.42% |  4.072 ms | 0.42% | 65.916G |    722x |  4.072 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    430x |  4.097 ms | 0.42% |  4.072 ms | 0.42% | 65.916G |    430x |  4.073 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |         uFP64_SplitK |    268435456 |    592x | 16.654 ms | 0.40% | 16.628 ms | 0.40% | 16.144G |    592x | 16.640 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    412x | 16.663 ms | 0.41% | 16.637 ms | 0.41% | 16.135G |    412x | 16.644 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    538x | 16.672 ms | 0.41% | 16.645 ms | 0.41% | 16.127G |    538x | 16.654 ms |       6.53e+00 |    1.55e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    376x | 16.688 ms | 0.41% | 16.662 ms | 0.41% | 16.111G |    376x | 16.666 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    240x | 17.306 ms | 0.29% | 17.280 ms | 0.29% | 15.535G |    240x | 17.262 ms |       7.14e+00 |    3.31e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    290x | 17.292 ms | 0.00% | 17.266 ms | 0.00% | 15.547G |    290x | 17.262 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    304x | 17.292 ms | 0.01% | 17.266 ms | 0.00% | 15.547G |    304x | 17.262 ms |       6.53e+00 |    1.44e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    326x | 17.292 ms | 0.01% | 17.266 ms | 0.01% | 15.547G |    326x | 17.262 ms |       6.14e+00 |    9.68e-12 |    PASS |
|             Uniform |    Native_FP64_Tiled |    268435456 |    382x | 23.057 ms | 0.01% | 23.033 ms | 0.00% | 11.654G |    382x | 23.030 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    360x | 23.057 ms | 0.00% | 23.033 ms | 0.00% | 11.654G |    360x | 23.030 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    346x | 23.057 ms | 0.00% | 23.033 ms | 0.00% | 11.654G |    346x | 23.030 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    356x | 23.058 ms | 0.00% | 23.033 ms | 0.00% | 11.654G |    356x | 23.030 ms |       8.28e+01 |    0.00e+00 |    PASS |

## bench_fir64

### [0] NVIDIA A40

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    374x | 663.166 us | 3.12% | 638.177 us | 3.20% |   1.683T | 420.630 GB/s | 60.43% |    806x | 660.998 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    392x | 729.817 us | 3.66% | 704.797 us | 3.74% |   1.523T | 380.870 GB/s | 54.72% |    731x | 727.237 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    362x | 693.203 us | 3.73% | 668.007 us | 3.81% |   1.607T | 401.846 GB/s | 57.73% |    768x | 691.261 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    310x |   1.080 ms | 2.75% |   1.055 ms | 2.79% |   1.018T | 254.432 GB/s | 36.55% |    490x |   1.078 ms |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    570x |   6.526 ms | 0.81% |   6.502 ms | 0.81% | 165.145G |  41.286 GB/s |  5.93% |    570x |   6.535 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    476x |   9.202 ms | 0.67% |   9.177 ms | 0.68% | 117.003G |  29.251 GB/s |  4.20% |    476x |   9.238 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |     96x |   6.162 ms | 0.53% |   6.137 ms | 0.53% | 174.958G |  43.740 GB/s |  6.28% |     96x |   6.215 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    500x |   6.207 ms | 1.01% |   6.182 ms | 1.01% | 173.680G |  43.420 GB/s |  6.24% |    500x |   6.199 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    258x |  58.218 ms | 0.01% |  58.193 ms | 0.01% |  18.451G |   4.613 GB/s |  0.66% |    258x |  58.189 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    258x |  58.216 ms | 0.00% |  58.191 ms | 0.00% |  18.452G |   4.613 GB/s |  0.66% |    258x |  58.189 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    570x |   3.093 ms | 1.33% |   3.068 ms | 1.34% | 349.983G |  87.496 GB/s | 12.57% |    570x |   3.105 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    306x |   3.115 ms | 2.45% |   3.090 ms | 2.46% | 347.528G |  86.882 GB/s | 12.48% |    306x |   3.122 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    314x |   3.162 ms | 2.26% |   3.137 ms | 2.27% | 342.290G |  85.573 GB/s | 12.29% |    314x |   3.160 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    842x |   3.272 ms | 1.36% |   3.247 ms | 1.37% | 330.716G |  82.679 GB/s | 11.88% |    842x |   3.273 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    138x |   5.612 ms | 0.85% |   5.587 ms | 0.85% | 192.180G |  48.045 GB/s |  6.90% |    138x |   5.667 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |   1394x |   5.710 ms | 0.96% |   5.685 ms | 0.97% | 188.874G |  47.219 GB/s |  6.78% |   1394x |   5.709 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    664x |   5.805 ms | 1.24% |   5.780 ms | 1.24% | 185.763G |  46.441 GB/s |  6.67% |    664x |   5.807 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    516x |   6.000 ms | 1.14% |   5.975 ms | 1.14% | 179.700G |  44.925 GB/s |  6.45% |    516x |   6.002 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    300x |   4.413 ms | 0.23% |   4.388 ms | 0.23% | 244.675G |  61.169 GB/s |  8.79% |    300x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    306x |   4.410 ms | 0.03% |   4.386 ms | 0.03% | 244.826G |  61.207 GB/s |  8.79% |    306x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    308x |   4.410 ms | 0.04% |   4.386 ms | 0.03% | 244.831G |  61.208 GB/s |  8.79% |    308x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    304x |   4.410 ms | 0.03% |   4.386 ms | 0.03% | 244.830G |  61.207 GB/s |  8.79% |    304x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
