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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 2.334415ms GPU, 2.358269ms CPU, 0.78s total GPU, 0.80s total wall, 336x 
Pass: Batch: 2.332169ms GPU, 0.78s total GPU, 0.78s total wall, 336x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 2.334186ms GPU, 2.358323ms CPU, 0.97s total GPU, 0.99s total wall, 416x 
Pass: Batch: 2.332335ms GPU, 0.97s total GPU, 0.97s total wall, 416x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 2.333365ms GPU, 2.357426ms CPU, 0.70s total GPU, 0.71s total wall, 300x 
Pass: Batch: 2.331604ms GPU, 0.70s total GPU, 0.70s total wall, 300x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 2.333261ms GPU, 2.357348ms CPU, 0.69s total GPU, 0.70s total wall, 294x 
Pass: Batch: 2.331631ms GPU, 0.69s total GPU, 0.69s total wall, 294x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 2.542418ms GPU, 2.566505ms CPU, 0.82s total GPU, 0.83s total wall, 322x 
Pass: Batch: 2.540805ms GPU, 0.82s total GPU, 0.82s total wall, 322x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 2.542485ms GPU, 2.566608ms CPU, 1.33s total GPU, 1.36s total wall, 524x 
Pass: Batch: 2.540841ms GPU, 1.33s total GPU, 1.33s total wall, 524x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 2.542395ms GPU, 2.566462ms CPU, 0.78s total GPU, 0.79s total wall, 306x 
Pass: Batch: 2.540775ms GPU, 0.78s total GPU, 0.78s total wall, 306x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 2.542592ms GPU, 2.567134ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 2.540787ms GPU, 0.52s total GPU, 0.52s total wall, 206x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 2.772234ms GPU, 2.796455ms CPU, 0.88s total GPU, 0.89s total wall, 316x 
Pass: Batch: 2.803829ms GPU, 0.89s total GPU, 0.89s total wall, 316x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 2.793357ms GPU, 2.817641ms CPU, 0.87s total GPU, 0.88s total wall, 310x 
Pass: Batch: 2.808650ms GPU, 0.87s total GPU, 0.87s total wall, 310x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 2.808330ms GPU, 2.832604ms CPU, 1.67s total GPU, 1.70s total wall, 596x 
Pass: Batch: 2.821981ms GPU, 1.68s total GPU, 1.68s total wall, 596x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 2.813119ms GPU, 2.837382ms CPU, 0.89s total GPU, 0.90s total wall, 316x 
Pass: Batch: 2.831023ms GPU, 0.89s total GPU, 0.89s total wall, 316x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.508800ms GPU, 1.533430ms CPU, 0.46s total GPU, 0.48s total wall, 306x 
Pass: Batch: 1.504291ms GPU, 0.52s total GPU, 0.52s total wall, 348x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.502347ms GPU, 1.526830ms CPU, 0.47s total GPU, 0.49s total wall, 316x 
Pass: Batch: 1.512919ms GPU, 0.53s total GPU, 0.53s total wall, 348x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.504589ms GPU, 1.529072ms CPU, 0.46s total GPU, 0.48s total wall, 308x 
Pass: Batch: 1.515608ms GPU, 0.53s total GPU, 0.53s total wall, 347x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.511171ms GPU, 1.535671ms CPU, 0.47s total GPU, 0.48s total wall, 308x 
Pass: Batch: 1.520338ms GPU, 0.53s total GPU, 0.53s total wall, 346x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 2.788342ms GPU, 2.813025ms CPU, 0.87s total GPU, 0.88s total wall, 312x 
Pass: Batch: 2.805918ms GPU, 0.88s total GPU, 0.88s total wall, 312x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 2.790282ms GPU, 2.815140ms CPU, 0.89s total GPU, 0.91s total wall, 320x 
Pass: Batch: 2.810739ms GPU, 0.90s total GPU, 0.90s total wall, 320x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 2.789058ms GPU, 2.813922ms CPU, 0.87s total GPU, 0.88s total wall, 312x 
Pass: Batch: 2.808494ms GPU, 0.88s total GPU, 0.88s total wall, 312x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 2.787754ms GPU, 2.812552ms CPU, 0.86s total GPU, 0.88s total wall, 310x 
Pass: Batch: 2.810071ms GPU, 0.87s total GPU, 0.87s total wall, 310x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 1.476454ms GPU, 1.500575ms CPU, 0.90s total GPU, 0.93s total wall, 610x 
Pass: Batch: 1.467458ms GPU, 0.90s total GPU, 0.90s total wall, 610x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 1.469085ms GPU, 1.493153ms CPU, 0.47s total GPU, 0.48s total wall, 320x 
Pass: Batch: 1.467435ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 1.469084ms GPU, 1.493124ms CPU, 0.53s total GPU, 0.55s total wall, 362x 
Pass: Batch: 1.467499ms GPU, 0.53s total GPU, 0.53s total wall, 362x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 1.469150ms GPU, 1.493238ms CPU, 0.81s total GPU, 0.84s total wall, 554x 
Pass: Batch: 1.467486ms GPU, 0.81s total GPU, 0.81s total wall, 554x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.743799ms GPU, 0.768599ms CPU, 0.25s total GPU, 0.27s total wall, 336x 
Pass: Batch: 0.750554ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.751752ms GPU, 0.776574ms CPU, 0.31s total GPU, 0.32s total wall, 406x 
Pass: Batch: 0.755935ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.746640ms GPU, 0.771408ms CPU, 0.26s total GPU, 0.27s total wall, 342x 
Pass: Batch: 0.756702ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.746843ms GPU, 0.771594ms CPU, 0.24s total GPU, 0.26s total wall, 328x 
Pass: Batch: 0.756295ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.090948ms GPU, 3.115172ms CPU, 0.94s total GPU, 0.95s total wall, 304x 
Pass: Batch: 3.100389ms GPU, 0.94s total GPU, 0.94s total wall, 304x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.074048ms GPU, 3.099439ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 3.072982ms GPU, 0.52s total GPU, 0.52s total wall, 170x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.093140ms GPU, 3.117254ms CPU, 1.22s total GPU, 1.24s total wall, 396x 
Pass: Batch: 3.098859ms GPU, 1.23s total GPU, 1.23s total wall, 396x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.093794ms GPU, 3.118077ms CPU, 2.23s total GPU, 2.26s total wall, 720x 
Pass: Batch: 3.098846ms GPU, 2.23s total GPU, 2.23s total wall, 720x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.394834ms GPU, 7.419198ms CPU, 3.05s total GPU, 3.07s total wall, 412x 
Pass: Batch: 7.403739ms GPU, 3.05s total GPU, 3.05s total wall, 412x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.402817ms GPU, 7.427205ms CPU, 6.43s total GPU, 6.46s total wall, 868x 
Pass: Batch: 7.409462ms GPU, 6.43s total GPU, 6.43s total wall, 868x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.420332ms GPU, 7.444640ms CPU, 3.24s total GPU, 3.25s total wall, 436x 
Pass: Batch: 7.428634ms GPU, 3.24s total GPU, 3.24s total wall, 436x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.450921ms GPU, 7.475264ms CPU, 4.08s total GPU, 4.11s total wall, 548x 
Pass: Batch: 7.461410ms GPU, 4.09s total GPU, 4.09s total wall, 548x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.613835ms GPU, 0.637985ms CPU, 0.24s total GPU, 0.26s total wall, 388x 
Pass: Batch: 0.623569ms GPU, 0.53s total GPU, 0.53s total wall, 842x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 1.081165ms GPU, 1.105234ms CPU, 0.51s total GPU, 0.53s total wall, 470x 
Pass: Batch: 1.073148ms GPU, 0.54s total GPU, 0.54s total wall, 499x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 2.430216ms GPU, 2.454364ms CPU, 1.24s total GPU, 1.27s total wall, 512x 
Pass: Batch: 2.434564ms GPU, 1.25s total GPU, 1.25s total wall, 512x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 3.623057ms GPU, 3.647327ms CPU, 3.38s total GPU, 3.42s total wall, 932x 
Pass: Batch: 3.631765ms GPU, 3.38s total GPU, 3.38s total wall, 932x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.541361ms GPU, 0.565598ms CPU, 0.20s total GPU, 0.22s total wall, 376x 
Pass: Batch: 0.549933ms GPU, 0.53s total GPU, 0.53s total wall, 958x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 1.013093ms GPU, 1.037297ms CPU, 0.61s total GPU, 0.64s total wall, 602x 
Pass: Batch: 1.004518ms GPU, 0.60s total GPU, 0.60s total wall, 602x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 2.398144ms GPU, 2.422266ms CPU, 1.18s total GPU, 1.21s total wall, 494x 
Pass: Batch: 2.400925ms GPU, 1.19s total GPU, 1.19s total wall, 494x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 3.622843ms GPU, 3.647210ms CPU, 2.05s total GPU, 2.08s total wall, 566x 
Pass: Batch: 3.628663ms GPU, 2.05s total GPU, 2.05s total wall, 566x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.490991ms GPU, 0.515281ms CPU, 0.26s total GPU, 0.28s total wall, 528x 
Pass: Batch: 0.499271ms GPU, 0.52s total GPU, 0.52s total wall, 1046x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.937072ms GPU, 0.961157ms CPU, 0.49s total GPU, 0.51s total wall, 524x 
Pass: Batch: 0.929911ms GPU, 0.54s total GPU, 0.54s total wall, 577x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 2.131815ms GPU, 2.155893ms CPU, 1.16s total GPU, 1.18s total wall, 542x 
Pass: Batch: 2.133228ms GPU, 1.16s total GPU, 1.16s total wall, 542x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 3.107994ms GPU, 3.132324ms CPU, 1.82s total GPU, 1.85s total wall, 586x 
Pass: Batch: 3.121402ms GPU, 1.83s total GPU, 1.83s total wall, 586x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 1.244547ms GPU, 1.269257ms CPU, 0.38s total GPU, 0.39s total wall, 304x 
Pass: Batch: 1.262107ms GPU, 0.53s total GPU, 0.53s total wall, 422x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 1.878769ms GPU, 1.902900ms CPU, 0.74s total GPU, 0.76s total wall, 396x 
Pass: Batch: 1.873356ms GPU, 0.74s total GPU, 0.74s total wall, 396x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 1.876250ms GPU, 1.900320ms CPU, 0.67s total GPU, 0.68s total wall, 356x 
Pass: Batch: 1.873558ms GPU, 0.67s total GPU, 0.67s total wall, 356x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 1.875911ms GPU, 1.900006ms CPU, 0.77s total GPU, 0.79s total wall, 412x 
Pass: Batch: 1.873483ms GPU, 0.77s total GPU, 0.77s total wall, 412x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 1.875622ms GPU, 1.899686ms CPU, 0.64s total GPU, 0.65s total wall, 340x 
Pass: Batch: 1.873477ms GPU, 0.64s total GPU, 0.64s total wall, 340x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 3.088525ms GPU, 3.113419ms CPU, 2.24s total GPU, 2.27s total wall, 724x 
Pass: Batch: 3.113961ms GPU, 2.25s total GPU, 2.25s total wall, 724x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 3.093718ms GPU, 3.118702ms CPU, 2.74s total GPU, 2.78s total wall, 886x 
Pass: Batch: 3.117523ms GPU, 2.76s total GPU, 2.76s total wall, 886x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 3.095743ms GPU, 3.120770ms CPU, 2.82s total GPU, 2.86s total wall, 910x 
Pass: Batch: 3.118933ms GPU, 2.84s total GPU, 2.84s total wall, 910x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 3.089996ms GPU, 3.115003ms CPU, 3.25s total GPU, 3.30s total wall, 1052x 
Pass: Batch: 3.108593ms GPU, 3.27s total GPU, 3.27s total wall, 1052x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.814855ms GPU, 1.839825ms CPU, 0.59s total GPU, 0.61s total wall, 326x 
Pass: Batch: 1.855843ms GPU, 0.61s total GPU, 0.61s total wall, 326x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.814629ms GPU, 1.839462ms CPU, 0.59s total GPU, 0.60s total wall, 324x 
Pass: Batch: 1.855156ms GPU, 0.60s total GPU, 0.60s total wall, 324x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.813237ms GPU, 1.838309ms CPU, 0.57s total GPU, 0.58s total wall, 314x 
Pass: Batch: 1.857393ms GPU, 0.58s total GPU, 0.58s total wall, 314x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.828415ms GPU, 1.853404ms CPU, 1.54s total GPU, 1.58s total wall, 840x 
Pass: Batch: 1.852812ms GPU, 1.56s total GPU, 1.56s total wall, 840x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.831079ms GPU, 2.856097ms CPU, 0.41s total GPU, 0.42s total wall, 146x 
Pass: Batch: 2.886667ms GPU, 0.53s total GPU, 0.53s total wall, 183x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.839741ms GPU, 2.864602ms CPU, 0.54s total GPU, 0.55s total wall, 190x 
Pass: Batch: 2.891016ms GPU, 0.55s total GPU, 0.55s total wall, 190x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.846957ms GPU, 2.871982ms CPU, 0.86s total GPU, 0.87s total wall, 302x 
Pass: Batch: 2.893349ms GPU, 0.87s total GPU, 0.87s total wall, 302x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.846978ms GPU, 2.871832ms CPU, 0.86s total GPU, 0.87s total wall, 302x 
Pass: Batch: 2.888633ms GPU, 0.87s total GPU, 0.87s total wall, 302x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.705958ms GPU, 0.730760ms CPU, 0.25s total GPU, 0.27s total wall, 354x 
Pass: Batch: 0.722623ms GPU, 0.52s total GPU, 0.52s total wall, 722x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 4.321152ms GPU, 4.346340ms CPU, 2.76s total GPU, 2.79s total wall, 638x 
Pass: Batch: 4.350761ms GPU, 2.78s total GPU, 2.78s total wall, 638x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 4.700361ms GPU, 4.725497ms CPU, 3.33s total GPU, 3.36s total wall, 708x 
Pass: Batch: 4.724665ms GPU, 3.35s total GPU, 3.35s total wall, 708x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 4.702422ms GPU, 4.727580ms CPU, 3.20s total GPU, 3.23s total wall, 680x 
Pass: Batch: 4.723548ms GPU, 3.21s total GPU, 3.21s total wall, 680x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.655813ms GPU, 0.680751ms CPU, 0.24s total GPU, 0.26s total wall, 366x 
Pass: Batch: 0.670489ms GPU, 0.53s total GPU, 0.53s total wall, 785x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 3.741678ms GPU, 3.766689ms CPU, 2.57s total GPU, 2.61s total wall, 688x 
Pass: Batch: 3.766120ms GPU, 2.59s total GPU, 2.59s total wall, 688x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.010452ms GPU, 4.035542ms CPU, 3.37s total GPU, 3.41s total wall, 840x 
Pass: Batch: 4.027743ms GPU, 3.38s total GPU, 3.38s total wall, 840x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.010192ms GPU, 4.035197ms CPU, 2.97s total GPU, 3.00s total wall, 740x 
Pass: Batch: 4.028080ms GPU, 2.98s total GPU, 2.98s total wall, 740x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.857165ms GPU, 0.882227ms CPU, 0.30s total GPU, 0.31s total wall, 346x 
Pass: Batch: 0.879109ms GPU, 0.53s total GPU, 0.53s total wall, 602x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 23.049687ms GPU, 23.074151ms CPU, 9.36s total GPU, 9.38s total wall, 406x 
Pass: Batch: 23.030736ms GPU, 9.35s total GPU, 9.35s total wall, 406x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 23.033555ms GPU, 23.058056ms CPU, 6.91s total GPU, 6.92s total wall, 300x 
Pass: Batch: 23.029787ms GPU, 6.91s total GPU, 6.91s total wall, 300x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 23.033523ms GPU, 23.058082ms CPU, 5.11s total GPU, 5.12s total wall, 222x 
Pass: Batch: 23.029857ms GPU, 5.11s total GPU, 5.11s total wall, 222x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 23.033909ms GPU, 23.058426ms CPU, 3.96s total GPU, 3.97s total wall, 172x 
Pass: Batch: 23.029873ms GPU, 3.96s total GPU, 3.96s total wall, 172x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 17.265351ms GPU, 17.291808ms CPU, 8.43s total GPU, 8.45s total wall, 488x 
Pass: Batch: 17.261973ms GPU, 8.42s total GPU, 8.42s total wall, 488x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 17.265432ms GPU, 17.291583ms CPU, 5.18s total GPU, 5.19s total wall, 300x 
Pass: Batch: 17.261994ms GPU, 5.18s total GPU, 5.18s total wall, 300x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 17.265189ms GPU, 17.291448ms CPU, 5.25s total GPU, 5.26s total wall, 304x 
Pass: Batch: 17.262016ms GPU, 5.25s total GPU, 5.25s total wall, 304x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 17.265346ms GPU, 17.291643ms CPU, 5.90s total GPU, 5.92s total wall, 342x 
Pass: Batch: 17.261957ms GPU, 5.90s total GPU, 5.90s total wall, 342x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 16.196653ms GPU, 16.223015ms CPU, 7.81s total GPU, 7.83s total wall, 482x 
Pass: Batch: 16.323369ms GPU, 7.87s total GPU, 7.87s total wall, 482x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 16.380114ms GPU, 16.406551ms CPU, 8.94s total GPU, 8.97s total wall, 546x 
Pass: Batch: 16.461577ms GPU, 8.99s total GPU, 8.99s total wall, 546x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 16.485320ms GPU, 16.511793ms CPU, 6.30s total GPU, 6.32s total wall, 382x 
Pass: Batch: 16.505006ms GPU, 6.30s total GPU, 6.31s total wall, 382x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 16.529901ms GPU, 16.556380ms CPU, 7.14s total GPU, 7.16s total wall, 432x 
Pass: Batch: 16.537340ms GPU, 7.14s total GPU, 7.14s total wall, 432x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.042788ms GPU, 4.066830ms CPU, 1.74s total GPU, 1.76s total wall, 430x 
Pass: Batch: 4.051744ms GPU, 1.74s total GPU, 1.74s total wall, 430x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.045138ms GPU, 4.069390ms CPU, 1.29s total GPU, 1.30s total wall, 318x 
Pass: Batch: 4.042430ms GPU, 1.29s total GPU, 1.29s total wall, 318x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.046751ms GPU, 4.070869ms CPU, 4.29s total GPU, 4.34s total wall, 1060x 
Pass: Batch: 4.049850ms GPU, 4.29s total GPU, 4.29s total wall, 1060x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.046436ms GPU, 4.070632ms CPU, 1.91s total GPU, 1.93s total wall, 472x 
Pass: Batch: 4.050482ms GPU, 1.91s total GPU, 1.91s total wall, 472x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.959923ms GPU, 3.984327ms CPU, 1.62s total GPU, 1.64s total wall, 410x 
Pass: Batch: 3.971781ms GPU, 1.63s total GPU, 1.63s total wall, 410x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.956264ms GPU, 3.980531ms CPU, 1.70s total GPU, 1.72s total wall, 430x 
Pass: Batch: 3.972696ms GPU, 1.71s total GPU, 1.71s total wall, 430x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.956740ms GPU, 3.981077ms CPU, 2.08s total GPU, 2.10s total wall, 526x 
Pass: Batch: 3.974329ms GPU, 2.09s total GPU, 2.09s total wall, 526x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.973923ms GPU, 3.998221ms CPU, 2.81s total GPU, 2.84s total wall, 708x 
Pass: Batch: 3.990405ms GPU, 2.83s total GPU, 2.83s total wall, 708x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.840810ms GPU, 30.865494ms CPU, 8.76s total GPU, 8.77s total wall, 284x 
Pass: Batch: 30.826664ms GPU, 8.75s total GPU, 8.75s total wall, 284x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.829966ms GPU, 30.854626ms CPU, 10.48s total GPU, 10.50s total wall, 340x 
Pass: Batch: 30.827015ms GPU, 10.48s total GPU, 10.48s total wall, 340x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.828576ms GPU, 30.853108ms CPU, 14.98s total GPU, 15.00s total wall, 486x 
Pass: Batch: 30.824718ms GPU, 14.98s total GPU, 14.98s total wall, 486x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.828023ms GPU, 30.852756ms CPU, 9.93s total GPU, 9.94s total wall, 322x 
Pass: Batch: 30.824975ms GPU, 9.93s total GPU, 9.93s total wall, 322x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 3.483389ms GPU, 3.509731ms CPU, 0.54s total GPU, 0.54s total wall, 154x 
Pass: Batch: 3.537288ms GPU, 0.54s total GPU, 0.54s total wall, 154x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 6.838387ms GPU, 6.864485ms CPU, 6.09s total GPU, 6.13s total wall, 890x 
Pass: Batch: 6.832971ms GPU, 6.08s total GPU, 6.08s total wall, 890x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 14.584536ms GPU, 14.610768ms CPU, 13.13s total GPU, 13.17s total wall, 900x 
Pass: Batch: 14.599149ms GPU, 13.14s total GPU, 13.14s total wall, 900x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 16.742196ms GPU, 16.768754ms CPU, 7.57s total GPU, 7.59s total wall, 452x 
Pass: Batch: 16.831211ms GPU, 7.61s total GPU, 7.61s total wall, 452x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 3.581255ms GPU, 3.607556ms CPU, 1.74s total GPU, 1.76s total wall, 486x 
Pass: Batch: 3.585955ms GPU, 1.74s total GPU, 1.74s total wall, 486x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 6.933583ms GPU, 6.959542ms CPU, 5.74s total GPU, 5.78s total wall, 828x 
Pass: Batch: 6.947700ms GPU, 5.75s total GPU, 5.75s total wall, 828x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 15.031062ms GPU, 15.057196ms CPU, 10.79s total GPU, 10.83s total wall, 718x 
Pass: Batch: 15.027324ms GPU, 10.79s total GPU, 10.79s total wall, 718x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 16.469364ms GPU, 16.495604ms CPU, 9.78s total GPU, 9.81s total wall, 594x 
Pass: Batch: 16.476342ms GPU, 9.79s total GPU, 9.79s total wall, 594x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 4.387908ms GPU, 4.412196ms CPU, 1.39s total GPU, 1.40s total wall, 316x 
Pass: Batch: 4.383436ms GPU, 1.39s total GPU, 1.39s total wall, 316x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 4.385710ms GPU, 4.409916ms CPU, 1.32s total GPU, 1.33s total wall, 300x 
Pass: Batch: 4.383867ms GPU, 1.32s total GPU, 1.32s total wall, 300x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 4.385859ms GPU, 4.410005ms CPU, 1.34s total GPU, 1.36s total wall, 306x 
Pass: Batch: 4.384032ms GPU, 1.34s total GPU, 1.34s total wall, 306x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 4.385734ms GPU, 4.409990ms CPU, 1.33s total GPU, 1.35s total wall, 304x 
Pass: Batch: 4.383949ms GPU, 1.33s total GPU, 1.33s total wall, 304x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 5.579816ms GPU, 5.604587ms CPU, 0.57s total GPU, 0.57s total wall, 102x 
Pass: Batch: 5.701029ms GPU, 0.58s total GPU, 0.58s total wall, 102x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 5.707026ms GPU, 5.731738ms CPU, 3.17s total GPU, 3.20s total wall, 556x 
Pass: Batch: 5.734371ms GPU, 3.19s total GPU, 3.19s total wall, 556x
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 5.787954ms GPU, 5.812771ms CPU, 2.88s total GPU, 2.91s total wall, 498x 
Pass: Batch: 5.814443ms GPU, 2.90s total GPU, 2.90s total wall, 498x
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 5.980368ms GPU, 6.005195ms CPU, 3.54s total GPU, 3.57s total wall, 592x 
Pass: Batch: 6.005380ms GPU, 3.56s total GPU, 3.56s total wall, 592x
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 3.140424ms GPU, 3.165642ms CPU, 0.94s total GPU, 0.96s total wall, 300x 
Pass: Batch: 3.168939ms GPU, 0.95s total GPU, 0.95s total wall, 300x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 3.162972ms GPU, 3.188238ms CPU, 2.05s total GPU, 2.08s total wall, 648x 
Pass: Batch: 3.187031ms GPU, 2.07s total GPU, 2.07s total wall, 648x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 3.206205ms GPU, 3.231319ms CPU, 2.28s total GPU, 2.31s total wall, 710x 
Pass: Batch: 3.223773ms GPU, 2.29s total GPU, 2.29s total wall, 710x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 3.300611ms GPU, 3.325790ms CPU, 2.73s total GPU, 2.77s total wall, 828x 
Pass: Batch: 3.326904ms GPU, 2.75s total GPU, 2.75s total wall, 828x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 58.195393ms GPU, 58.220763ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.188630ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 58.191758ms GPU, 58.217135ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.190388ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 58.192262ms GPU, 58.217729ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.190540ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 58.192448ms GPU, 58.217746ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.190631ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.058837ms GPU, 6.083343ms CPU, 2.76s total GPU, 2.78s total wall, 456x 
Pass: Batch: 6.099461ms GPU, 2.78s total GPU, 2.78s total wall, 456x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.101531ms GPU, 6.125981ms CPU, 2.75s total GPU, 2.77s total wall, 450x 
Pass: Batch: 6.132247ms GPU, 2.76s total GPU, 2.76s total wall, 450x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.133578ms GPU, 6.158107ms CPU, 3.72s total GPU, 3.74s total wall, 606x 
Pass: Batch: 6.161460ms GPU, 3.73s total GPU, 3.73s total wall, 606x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.160924ms GPU, 6.185567ms CPU, 2.93s total GPU, 2.95s total wall, 476x 
Pass: Batch: 6.188658ms GPU, 2.95s total GPU, 2.95s total wall, 476x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 1.076550ms GPU, 1.101501ms CPU, 0.36s total GPU, 0.38s total wall, 336x 
Pass: Batch: 1.103372ms GPU, 0.53s total GPU, 0.53s total wall, 481x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 6.580646ms GPU, 6.605194ms CPU, 4.72s total GPU, 4.76s total wall, 718x 
Pass: Batch: 6.610615ms GPU, 4.75s total GPU, 4.75s total wall, 718x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 9.253663ms GPU, 9.278188ms CPU, 4.85s total GPU, 4.87s total wall, 524x 
Pass: Batch: 9.274513ms GPU, 4.86s total GPU, 4.86s total wall, 524x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 9.244569ms GPU, 9.269114ms CPU, 6.77s total GPU, 6.80s total wall, 732x 
Pass: Batch: 9.283630ms GPU, 6.80s total GPU, 6.80s total wall, 732x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.682842ms GPU, 0.707989ms CPU, 0.36s total GPU, 0.39s total wall, 530x 
Pass: Batch: 0.717084ms GPU, 0.54s total GPU, 0.55s total wall, 760x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.724025ms GPU, 0.749250ms CPU, 0.31s total GPU, 0.33s total wall, 430x 
Pass: Batch: 0.749118ms GPU, 0.54s total GPU, 0.54s total wall, 715x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.655629ms GPU, 0.680737ms CPU, 0.24s total GPU, 0.26s total wall, 366x 
Pass: Batch: 0.678766ms GPU, 0.53s total GPU, 0.53s total wall, 779x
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
|             Uniform |    Native_FP64_Horner | 503316480 |    336x |   2.358 ms | 0.06% |   2.334 ms | 0.05% | 215.607G |    336x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    416x |   2.358 ms | 0.08% |   2.334 ms | 0.06% | 215.628G |    416x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    300x |   2.357 ms | 0.03% |   2.333 ms | 0.02% | 215.704G |    300x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    294x |   2.357 ms | 0.03% |   2.333 ms | 0.02% | 215.714G |    294x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    322x |   2.567 ms | 0.02% |   2.542 ms | 0.02% | 197.968G |    322x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    524x |   2.567 ms | 0.03% |   2.542 ms | 0.01% | 197.962G |    524x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    306x |   2.566 ms | 0.03% |   2.542 ms | 0.02% | 197.969G |    306x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |     10x |   2.567 ms | 0.03% |   2.543 ms | 0.00% | 197.954G |    206x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    316x |   2.796 ms | 0.58% |   2.772 ms | 0.59% | 181.556G |    316x |   2.804 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    310x |   2.818 ms | 0.47% |   2.793 ms | 0.48% | 180.183G |    310x |   2.809 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    596x |   2.833 ms | 0.62% |   2.808 ms | 0.62% | 179.223G |    596x |   2.822 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    316x |   2.837 ms | 0.86% |   2.813 ms | 0.86% | 178.918G |    316x |   2.831 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    306x |   1.533 ms | 1.17% |   1.509 ms | 1.18% | 333.587G |    348x |   1.504 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    316x |   1.527 ms | 0.86% |   1.502 ms | 0.86% | 335.020G |    348x |   1.513 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    308x |   1.529 ms | 0.90% |   1.505 ms | 0.91% | 334.521G |    347x |   1.516 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    308x |   1.536 ms | 1.16% |   1.511 ms | 1.17% | 333.064G |    346x |   1.520 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    312x |   2.813 ms | 0.80% |   2.788 ms | 0.80% | 180.507G |    312x |   2.806 ms |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    320x |   2.815 ms | 1.01% |   2.790 ms | 1.02% | 180.382G |    320x |   2.811 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    312x |   2.814 ms | 0.78% |   2.789 ms | 0.78% | 180.461G |    312x |   2.808 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    310x |   2.813 ms | 1.00% |   2.788 ms | 1.00% | 180.546G |    310x |   2.810 ms |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    610x |   1.501 ms | 0.92% |   1.476 ms | 0.92% | 340.896G |    610x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    320x |   1.493 ms | 0.04% |   1.469 ms | 0.04% | 342.605G |    356x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    362x |   1.493 ms | 0.05% |   1.469 ms | 0.04% | 342.606G |    362x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    554x |   1.493 ms | 0.05% |   1.469 ms | 0.04% | 342.590G |    554x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    336x | 768.599 us | 2.06% | 743.799 us | 2.10% | 676.683G |    693x | 750.554 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    406x | 776.574 us | 1.95% | 751.752 us | 1.99% | 669.524G |    694x | 755.935 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    342x | 771.408 us | 1.44% | 746.640 us | 1.47% | 674.109G |    693x | 756.702 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    328x | 771.594 us | 1.49% | 746.843 us | 1.51% | 673.926G |    694x | 756.295 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    304x |   3.115 ms | 1.03% |   3.091 ms | 1.03% | 162.836G |    304x |   3.100 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |     10x |   3.099 ms | 0.05% |   3.074 ms | 0.00% | 163.731G |    170x |   3.073 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    396x |   3.117 ms | 0.49% |   3.093 ms | 0.49% | 162.720G |    396x |   3.099 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    720x |   3.118 ms | 0.81% |   3.094 ms | 0.82% | 162.686G |    720x |   3.099 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    412x |   7.419 ms | 0.45% |   7.395 ms | 0.45% |  68.063G |    412x |   7.404 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    868x |   7.427 ms | 0.65% |   7.403 ms | 0.65% |  67.990G |    868x |   7.409 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    436x |   7.445 ms | 0.71% |   7.420 ms | 0.71% |  67.829G |    436x |   7.429 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    548x |   7.475 ms | 0.71% |   7.451 ms | 0.72% |  67.551G |    548x |   7.461 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    388x | 637.985 us | 0.75% | 613.835 us | 0.77% | 819.953G |    842x | 623.569 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    470x |   1.105 ms | 2.70% |   1.081 ms | 2.75% | 465.532G |    499x |   1.073 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    512x |   2.454 ms | 1.21% |   2.430 ms | 1.22% | 207.108G |    512x |   2.435 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    932x |   3.647 ms | 0.72% |   3.623 ms | 0.72% | 138.920G |    932x |   3.632 ms |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    376x | 565.598 us | 0.98% | 541.361 us | 1.02% | 929.724G |    958x | 549.933 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    602x |   1.037 ms | 3.03% |   1.013 ms | 3.09% | 496.812G |    602x |   1.005 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    494x |   2.422 ms | 1.17% |   2.398 ms | 1.18% | 209.878G |    494x |   2.401 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    566x |   3.647 ms | 0.79% |   3.623 ms | 0.79% | 138.929G |    566x |   3.629 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    528x | 515.281 us | 1.39% | 490.991 us | 1.43% |   1.025T |   1046x | 499.271 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    524x | 961.157 us | 3.08% | 937.072 us | 3.15% | 537.116G |    577x | 929.911 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    542x |   2.156 ms | 1.52% |   2.132 ms | 1.54% | 236.098G |    542x |   2.133 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    586x |   3.132 ms | 0.62% |   3.108 ms | 0.62% | 161.943G |    586x |   3.121 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    304x |   1.269 ms | 1.35% |   1.245 ms | 1.37% | 404.417G |    422x |   1.262 ms |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA A40

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    396x |   1.903 ms | 0.40% |   1.879 ms | 0.40% | 241.107G | 144.566 GB/s | 20.77% |    396x |   1.873 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    356x |   1.900 ms | 0.12% |   1.876 ms | 0.11% | 241.431G | 144.760 GB/s | 20.80% |    356x |   1.874 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    412x |   1.900 ms | 0.11% |   1.876 ms | 0.11% | 241.475G | 144.786 GB/s | 20.80% |    412x |   1.873 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    340x |   1.900 ms | 0.12% |   1.876 ms | 0.10% | 241.512G | 144.808 GB/s | 20.80% |    340x |   1.873 ms |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    724x |   3.113 ms | 1.62% |   3.089 ms | 1.63% | 146.667G |  87.940 GB/s | 12.63% |    724x |   3.114 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    886x |   3.119 ms | 1.58% |   3.094 ms | 1.59% | 146.421G |  87.793 GB/s | 12.61% |    886x |   3.118 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    910x |   3.121 ms | 1.70% |   3.096 ms | 1.71% | 146.325G |  87.735 GB/s | 12.60% |    910x |   3.119 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |   1052x |   3.115 ms | 1.57% |   3.090 ms | 1.59% | 146.597G |  87.898 GB/s | 12.63% |   1052x |   3.109 ms |       0.00e+00 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    326x |   1.840 ms | 1.60% |   1.815 ms | 1.62% | 249.598G | 149.657 GB/s | 21.50% |    326x |   1.856 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    324x |   1.839 ms | 1.73% |   1.815 ms | 1.74% | 249.629G | 149.676 GB/s | 21.50% |    324x |   1.855 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    314x |   1.838 ms | 1.69% |   1.813 ms | 1.71% | 249.821G | 149.791 GB/s | 21.52% |    314x |   1.857 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    840x |   1.853 ms | 1.76% |   1.828 ms | 1.78% | 247.747G | 148.547 GB/s | 21.34% |    840x |   1.853 ms |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    146x |   2.856 ms | 2.12% |   2.831 ms | 2.13% | 160.004G |  95.937 GB/s | 13.78% |    183x |   2.887 ms |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    190x |   2.865 ms | 1.83% |   2.840 ms | 1.85% | 159.516G |  95.645 GB/s | 13.74% |    190x |   2.891 ms |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    302x |   2.872 ms | 1.45% |   2.847 ms | 1.46% | 159.112G |  95.402 GB/s | 13.71% |    302x |   2.893 ms |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    302x |   2.872 ms | 1.39% |   2.847 ms | 1.40% | 159.111G |  95.401 GB/s | 13.71% |    302x |   2.889 ms |       1.10e-15 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    354x | 730.760 us | 3.47% | 705.958 us | 3.56% | 641.659G | 384.734 GB/s | 55.27% |    722x | 722.623 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    638x |   4.346 ms | 1.65% |   4.321 ms | 1.66% | 104.830G |  62.855 GB/s |  9.03% |    638x |   4.351 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    708x |   4.725 ms | 1.37% |   4.700 ms | 1.38% |  96.372G |  57.784 GB/s |  8.30% |    708x |   4.725 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    680x |   4.728 ms | 1.70% |   4.702 ms | 1.71% |  96.330G |  57.759 GB/s |  8.30% |    680x |   4.724 ms |       0.00e+00 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    366x | 680.751 us | 3.00% | 655.813 us | 3.08% | 690.722G | 414.151 GB/s | 59.50% |    785x | 670.489 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    688x |   3.767 ms | 1.77% |   3.742 ms | 1.78% | 121.065G |  72.589 GB/s | 10.43% |    688x |   3.766 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    840x |   4.036 ms | 1.41% |   4.010 ms | 1.42% | 112.951G |  67.724 GB/s |  9.73% |    840x |   4.028 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    740x |   4.035 ms | 1.45% |   4.010 ms | 1.46% | 112.958G |  67.729 GB/s |  9.73% |    740x |   4.028 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    346x | 882.227 us | 2.83% | 857.165 us | 2.89% | 528.469G | 316.865 GB/s | 45.52% |    602x | 879.109 us |       9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA A40

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|---------|---------|-----------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Tiled |    268435456 |    406x | 23.074 ms | 0.12% | 23.050 ms | 0.12% | 11.646G |    406x | 23.031 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    300x | 23.058 ms | 0.01% | 23.034 ms | 0.01% | 11.654G |    300x | 23.030 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    222x | 23.058 ms | 0.02% | 23.034 ms | 0.01% | 11.654G |    222x | 23.030 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    172x | 23.058 ms | 0.02% | 23.034 ms | 0.02% | 11.654G |    172x | 23.030 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    488x | 17.292 ms | 0.01% | 17.265 ms | 0.00% | 15.548G |    488x | 17.262 ms |       7.14e+00 |    3.27e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    300x | 17.292 ms | 0.00% | 17.265 ms | 0.00% | 15.548G |    300x | 17.262 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    304x | 17.291 ms | 0.00% | 17.265 ms | 0.00% | 15.548G |    304x | 17.262 ms |       6.16e+00 |    1.44e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    342x | 17.292 ms | 0.01% | 17.265 ms | 0.00% | 15.548G |    342x | 17.262 ms |       6.14e+00 |    9.68e-12 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    482x | 16.223 ms | 0.57% | 16.197 ms | 0.57% | 16.574G |    482x | 16.323 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    546x | 16.407 ms | 0.41% | 16.380 ms | 0.41% | 16.388G |    546x | 16.462 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    382x | 16.512 ms | 0.42% | 16.485 ms | 0.42% | 16.283G |    382x | 16.505 ms |       6.53e+00 |    1.55e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    432x | 16.556 ms | 0.42% | 16.530 ms | 0.42% | 16.239G |    432x | 16.537 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    430x |  4.067 ms | 0.40% |  4.043 ms | 0.41% | 66.399G |    430x |  4.052 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    318x |  4.069 ms | 0.37% |  4.045 ms | 0.37% | 66.360G |    318x |  4.042 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |   1060x |  4.071 ms | 0.37% |  4.047 ms | 0.37% | 66.334G |   1060x |  4.050 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    472x |  4.071 ms | 0.35% |  4.046 ms | 0.35% | 66.339G |    472x |  4.050 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    410x |  3.984 ms | 0.40% |  3.960 ms | 0.41% | 67.788G |    410x |  3.972 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    430x |  3.981 ms | 0.41% |  3.956 ms | 0.41% | 67.851G |    430x |  3.973 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    526x |  3.981 ms | 0.36% |  3.957 ms | 0.36% | 67.843G |    526x |  3.974 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    708x |  3.998 ms | 0.51% |  3.974 ms | 0.51% | 67.549G |    708x |  3.990 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    284x | 30.865 ms | 0.17% | 30.841 ms | 0.17% |  8.704G |    284x | 30.827 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    340x | 30.855 ms | 0.00% | 30.830 ms | 0.00% |  8.707G |    340x | 30.827 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    486x | 30.853 ms | 0.00% | 30.829 ms | 0.00% |  8.707G |    486x | 30.825 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    322x | 30.853 ms | 0.00% | 30.828 ms | 0.00% |  8.708G |    322x | 30.825 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    154x |  3.510 ms | 0.74% |  3.483 ms | 0.75% | 77.062G |    154x |  3.537 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    890x |  6.864 ms | 2.57% |  6.838 ms | 2.58% | 39.254G |    890x |  6.833 ms |       8.73e+00 |    1.84e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    900x | 14.611 ms | 0.98% | 14.585 ms | 0.98% | 18.405G |    900x | 14.599 ms |       7.41e+00 |    4.46e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    452x | 16.769 ms | 0.32% | 16.742 ms | 0.32% | 16.033G |    452x | 16.831 ms |       6.75e+00 |    1.19e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    486x |  3.608 ms | 0.43% |  3.581 ms | 0.43% | 74.956G |    486x |  3.586 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    828x |  6.960 ms | 1.70% |  6.934 ms | 1.70% | 38.715G |    828x |  6.948 ms |       8.73e+00 |    2.17e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    718x | 15.057 ms | 0.67% | 15.031 ms | 0.67% | 17.859G |    718x | 15.027 ms |       7.19e+00 |    3.38e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    594x | 16.496 ms | 0.44% | 16.469 ms | 0.44% | 16.299G |    594x | 16.476 ms |       6.76e+00 |    1.27e-11 |    PASS |

## bench_fir64

### [0] NVIDIA A40

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |          Native_FP64 | 1073741824 |    316x |   4.412 ms | 0.24% |   4.388 ms | 0.24% | 244.705G |  61.176 GB/s |  8.79% |    316x |   4.383 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    300x |   4.410 ms | 0.04% |   4.386 ms | 0.04% | 244.827G |  61.207 GB/s |  8.79% |    300x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    306x |   4.410 ms | 0.04% |   4.386 ms | 0.04% | 244.819G |  61.205 GB/s |  8.79% |    306x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    304x |   4.410 ms | 0.04% |   4.386 ms | 0.03% | 244.826G |  61.207 GB/s |  8.79% |    304x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    102x |   5.605 ms | 1.20% |   5.580 ms | 1.20% | 192.433G |  48.108 GB/s |  6.91% |    102x |   5.701 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    556x |   5.732 ms | 1.13% |   5.707 ms | 1.14% | 188.144G |  47.036 GB/s |  6.76% |    556x |   5.734 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    498x |   5.813 ms | 1.31% |   5.788 ms | 1.32% | 185.513G |  46.378 GB/s |  6.66% |    498x |   5.814 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    592x |   6.005 ms | 1.31% |   5.980 ms | 1.31% | 179.544G |  44.886 GB/s |  6.45% |    592x |   6.005 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    300x |   3.166 ms | 2.24% |   3.140 ms | 2.26% | 341.910G |  85.478 GB/s | 12.28% |    300x |   3.169 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    648x |   3.188 ms | 1.74% |   3.163 ms | 1.75% | 339.472G |  84.868 GB/s | 12.19% |    648x |   3.187 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    710x |   3.231 ms | 1.63% |   3.206 ms | 1.64% | 334.895G |  83.724 GB/s | 12.03% |    710x |   3.224 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    828x |   3.326 ms | 1.76% |   3.301 ms | 1.77% | 325.316G |  81.329 GB/s | 11.68% |    828x |   3.327 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    258x |  58.221 ms | 0.05% |  58.195 ms | 0.05% |  18.451G |   4.613 GB/s |  0.66% |    258x |  58.189 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    258x |  58.217 ms | 0.00% |  58.192 ms | 0.00% |  18.452G |   4.613 GB/s |  0.66% |    258x |  58.190 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    456x |   6.083 ms | 0.97% |   6.059 ms | 0.97% | 177.219G |  44.305 GB/s |  6.36% |    456x |   6.099 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    450x |   6.126 ms | 0.88% |   6.102 ms | 0.88% | 175.979G |  43.995 GB/s |  6.32% |    450x |   6.132 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    336x |   1.102 ms | 2.95% |   1.077 ms | 3.00% | 997.391G | 249.348 GB/s | 35.82% |    481x |   1.103 ms |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    718x |   6.605 ms | 0.88% |   6.581 ms | 0.88% | 163.167G |  40.792 GB/s |  5.86% |    718x |   6.611 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    524x |   9.278 ms | 0.60% |   9.254 ms | 0.60% | 116.034G |  29.009 GB/s |  4.17% |    524x |   9.275 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    530x | 707.989 us | 3.30% | 682.842 us | 3.38% |   1.572T | 393.116 GB/s | 56.47% |    760x | 717.084 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    430x | 749.250 us | 3.28% | 724.025 us | 3.36% |   1.483T | 370.755 GB/s | 53.26% |    715x | 749.118 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    366x | 680.737 us | 3.61% | 655.629 us | 3.72% |   1.638T | 409.433 GB/s | 58.82% |    779x | 678.766 us |       8.88e-16 |    4.52e-10 |    PASS |
