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
Run:  [1/74] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.725362ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.710908ms GPU, 0.53s total GPU, 0.53s total wall, 741x
Run:  [2/74] bench_poly15 [Device=0 Input=SparseOutliers Method=Native_FP64_Horner]
Pass: Cold: 0.713666ms GPU, 0.727805ms CPU, 0.26s total GPU, 0.29s total wall, 364x 
Pass: Batch: 0.711202ms GPU, 0.52s total GPU, 0.52s total wall, 735x
Run:  [3/74] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.758288ms GPU, 0.772618ms CPU, 0.24s total GPU, 0.26s total wall, 318x 
Pass: Batch: 0.756152ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [4/74] bench_poly15 [Device=0 Input=SparseOutliers Method=Native_FP64_PS]
Pass: Cold: 0.759808ms GPU, 0.774261ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.756049ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [5/74] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.700971ms GPU, 0.714573ms CPU, 0.39s total GPU, 0.43s total wall, 560x 
Pass: Batch: 0.716634ms GPU, 0.52s total GPU, 0.52s total wall, 726x
Run:  [6/74] bench_poly15 [Device=0 Input=SparseOutliers Method=uFP64_Horner]
Pass: Cold: 0.708236ms GPU, 0.721883ms CPU, 0.32s total GPU, 0.35s total wall, 452x 
Pass: Batch: 0.717370ms GPU, 0.52s total GPU, 0.52s total wall, 724x
Run:  [7/74] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.398347ms GPU, 0.412435ms CPU, 0.16s total GPU, 0.19s total wall, 402x 
Pass: Batch: 0.406023ms GPU, 0.53s total GPU, 0.53s total wall, 1297x
Run:  [8/74] bench_poly15 [Device=0 Input=SparseOutliers Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.399380ms GPU, 0.413072ms CPU, 0.25s total GPU, 0.30s total wall, 634x 
Pass: Batch: 0.406616ms GPU, 0.53s total GPU, 0.53s total wall, 1297x
Run:  [9/74] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.907364ms GPU, 0.921291ms CPU, 0.37s total GPU, 0.40s total wall, 406x 
Pass: Batch: 0.917551ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [10/74] bench_poly15 [Device=0 Input=SparseOutliers Method=TF72_Kouya26_72b]
Pass: Cold: 0.909871ms GPU, 0.923409ms CPU, 0.37s total GPU, 0.40s total wall, 410x 
Pass: Batch: 0.917765ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [11/74] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.456064ms GPU, 0.469569ms CPU, 0.15s total GPU, 0.17s total wall, 324x 
Pass: Batch: 0.452769ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [12/74] bench_poly15 [Device=0 Input=SparseOutliers Method=DF64_Opt_48b]
Pass: Cold: 0.454875ms GPU, 0.468589ms CPU, 0.11s total GPU, 0.12s total wall, 234x 
Pass: Batch: 0.452731ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [13/74] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267990ms GPU, 0.281537ms CPU, 0.12s total GPU, 0.15s total wall, 454x 
Pass: Batch: 0.274259ms GPU, 0.53s total GPU, 0.53s total wall, 1919x
Run:  [14/74] bench_poly15 [Device=0 Input=SparseOutliers Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.271380ms GPU, 0.284869ms CPU, 0.13s total GPU, 0.16s total wall, 466x 
Pass: Batch: 0.275490ms GPU, 0.52s total GPU, 0.52s total wall, 1892x
Run:  [15/74] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.844483ms GPU, 0.858074ms CPU, 0.38s total GPU, 0.41s total wall, 452x 
Pass: Batch: 0.852632ms GPU, 0.52s total GPU, 0.52s total wall, 611x
Run:  [16/74] bench_poly15 [Device=0 Input=SparseOutliers Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.843795ms GPU, 0.857492ms CPU, 0.36s total GPU, 0.40s total wall, 432x 
Pass: Batch: 0.852852ms GPU, 0.52s total GPU, 0.52s total wall, 609x
Run:  [17/74] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.176316ms GPU, 2.189976ms CPU, 0.74s total GPU, 0.76s total wall, 340x 
Pass: Batch: 2.183349ms GPU, 0.74s total GPU, 0.74s total wall, 340x
Run:  [18/74] bench_poly15 [Device=0 Input=SparseOutliers Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.176882ms GPU, 2.190511ms CPU, 0.81s total GPU, 0.83s total wall, 370x 
Pass: Batch: 2.186066ms GPU, 0.81s total GPU, 0.81s total wall, 370x
Run:  [19/74] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.188548ms GPU, 0.202087ms CPU, 0.06s total GPU, 0.08s total wall, 310x 
Pass: Batch: 0.186976ms GPU, 0.51s total GPU, 0.51s total wall, 2731x
Run:  [20/74] bench_poly15 [Device=0 Input=SparseOutliers Method=BFP64_Horner_58b]
Pass: Cold: 0.391861ms GPU, 0.405377ms CPU, 0.15s total GPU, 0.18s total wall, 386x 
Pass: Batch: 0.388374ms GPU, 0.51s total GPU, 0.51s total wall, 1321x
Run:  [21/74] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.149504ms GPU, 0.163499ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.144824ms GPU, 0.51s total GPU, 0.51s total wall, 3538x
Run:  [22/74] bench_poly15 [Device=0 Input=SparseOutliers Method=BFP64_PS_58b]
Pass: Cold: 0.353594ms GPU, 0.367084ms CPU, 0.11s total GPU, 0.13s total wall, 320x 
Pass: Batch: 0.349477ms GPU, 0.52s total GPU, 0.52s total wall, 1498x
Run:  [23/74] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.133120ms GPU, 0.148452ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.130750ms GPU, 0.51s total GPU, 0.51s total wall, 3898x
Run:  [24/74] bench_poly15 [Device=0 Input=SparseOutliers Method=BFP64_DualPipe]
Pass: Cold: 0.384566ms GPU, 0.398070ms CPU, 0.12s total GPU, 0.14s total wall, 300x 
Pass: Batch: 0.379275ms GPU, 0.51s total GPU, 0.51s total wall, 1346x
Run:  [25/74] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.402327ms GPU, 0.416133ms CPU, 0.37s total GPU, 0.43s total wall, 914x 
Pass: Batch: 0.412593ms GPU, 0.53s total GPU, 0.53s total wall, 1274x
Run:  [26/74] bench_poly15 [Device=0 Input=SparseOutliers Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [27/74] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.589727ms GPU, 0.603445ms CPU, 0.30s total GPU, 0.34s total wall, 508x 
Pass: Batch: 0.587549ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [28/74] bench_stencil27 [Device=0 Input=MixedScale Method=Native_FP64_ZStream]
Pass: Cold: 0.588960ms GPU, 0.602715ms CPU, 0.21s total GPU, 0.24s total wall, 358x 
Pass: Batch: 0.587591ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [29/74] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.809568ms GPU, 0.824763ms CPU, 0.47s total GPU, 0.51s total wall, 578x 
Pass: Batch: 0.855938ms GPU, 0.52s total GPU, 0.52s total wall, 610x
Run:  [30/74] bench_stencil27 [Device=0 Input=MixedScale Method=uFP64_ZStream]
Pass: Cold: 0.812161ms GPU, 0.827539ms CPU, 0.49s total GPU, 0.54s total wall, 602x 
Pass: Batch: 0.856802ms GPU, 0.52s total GPU, 0.52s total wall, 602x
Run:  [31/74] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.506637ms GPU, 0.521847ms CPU, 0.40s total GPU, 0.47s total wall, 794x 
Pass: Batch: 0.540452ms GPU, 0.52s total GPU, 0.52s total wall, 970x
Run:  [32/74] bench_stencil27 [Device=0 Input=MixedScale Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.507239ms GPU, 0.522371ms CPU, 0.41s total GPU, 0.48s total wall, 816x 
Pass: Batch: 0.540812ms GPU, 0.52s total GPU, 0.52s total wall, 967x
Run:  [33/74] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.807426ms GPU, 0.822829ms CPU, 0.47s total GPU, 0.52s total wall, 586x 
Pass: Batch: 0.855136ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [34/74] bench_stencil27 [Device=0 Input=MixedScale Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.807707ms GPU, 0.823011ms CPU, 0.48s total GPU, 0.53s total wall, 592x 
Pass: Batch: 0.855365ms GPU, 0.52s total GPU, 0.52s total wall, 609x
Run:  [35/74] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.256165ms GPU, 0.271393ms CPU, 0.13s total GPU, 0.16s total wall, 488x 
Pass: Batch: 0.266303ms GPU, 0.58s total GPU, 0.58s total wall, 2160x
Run:  [36/74] bench_stencil27 [Device=0 Input=MixedScale Method=BFP64_ZStream_58b]
Pass: Cold: 0.572285ms GPU, 0.587747ms CPU, 0.21s total GPU, 0.24s total wall, 368x 
Pass: Batch: 0.565445ms GPU, 0.53s total GPU, 0.53s total wall, 945x
Run:  [37/74] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.266578ms GPU, 0.281553ms CPU, 0.10s total GPU, 0.13s total wall, 368x 
Pass: Batch: 0.254881ms GPU, 0.57s total GPU, 0.57s total wall, 2244x
Run:  [38/74] bench_stencil27 [Device=0 Input=MixedScale Method=BFP64_DualPipe]
Pass: Cold: 0.756560ms GPU, 0.771842ms CPU, 0.27s total GPU, 0.31s total wall, 362x 
Pass: Batch: 0.750905ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [39/74] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.267271ms GPU, 0.282480ms CPU, 0.09s total GPU, 0.12s total wall, 340x 
Pass: Batch: 0.295382ms GPU, 0.57s total GPU, 0.57s total wall, 1939x
Run:  [40/74] bench_stencil27 [Device=0 Input=MixedScale Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [41/74] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 6.974993ms GPU, 6.990091ms CPU, 2.44s total GPU, 2.47s total wall, 350x 
Pass: Batch: 6.971968ms GPU, 2.44s total GPU, 2.44s total wall, 350x
Run:  [42/74] bench_nbody [Device=0 Input=SparseOutliers Method=Native_FP64_Tiled]
Pass: Cold: 6.938375ms GPU, 6.953067ms CPU, 2.32s total GPU, 2.34s total wall, 334x 
Pass: Batch: 6.935681ms GPU, 2.32s total GPU, 2.32s total wall, 334x
Run:  [43/74] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.453044ms GPU, 5.470186ms CPU, 1.65s total GPU, 1.67s total wall, 302x 
Pass: Batch: 5.449779ms GPU, 1.65s total GPU, 1.65s total wall, 302x
Run:  [44/74] bench_nbody [Device=0 Input=SparseOutliers Method=Native_FP64_Cubic]
Pass: Cold: 5.453187ms GPU, 5.469548ms CPU, 1.70s total GPU, 1.73s total wall, 312x 
Pass: Batch: 5.449899ms GPU, 1.70s total GPU, 1.70s total wall, 312x
Run:  [45/74] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.449053ms GPU, 4.465796ms CPU, 1.92s total GPU, 1.96s total wall, 432x 
Pass: Batch: 4.479438ms GPU, 1.94s total GPU, 1.94s total wall, 432x
Run:  [46/74] bench_nbody [Device=0 Input=SparseOutliers Method=uFP64_SplitK]
Pass: Cold: 4.476298ms GPU, 4.492883ms CPU, 1.43s total GPU, 1.46s total wall, 320x 
Pass: Batch: 4.483686ms GPU, 1.43s total GPU, 1.43s total wall, 320x
Run:  [47/74] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.656738ms GPU, 1.672094ms CPU, 0.65s total GPU, 0.68s total wall, 394x 
Pass: Batch: 1.651717ms GPU, 0.65s total GPU, 0.65s total wall, 394x
Run:  [48/74] bench_nbody [Device=0 Input=SparseOutliers Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654784ms GPU, 1.671312ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.651735ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [49/74] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.235049ms GPU, 2.250262ms CPU, 0.97s total GPU, 1.00s total wall, 432x 
Pass: Batch: 2.225766ms GPU, 0.96s total GPU, 0.96s total wall, 432x
Run:  [50/74] bench_nbody [Device=0 Input=SparseOutliers Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228356ms GPU, 2.243181ms CPU, 0.69s total GPU, 0.71s total wall, 310x 
Pass: Batch: 2.225720ms GPU, 0.69s total GPU, 0.69s total wall, 310x
Run:  [51/74] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.843588ms GPU, 15.858798ms CPU, 6.18s total GPU, 6.21s total wall, 390x 
Pass: Batch: 15.840490ms GPU, 6.18s total GPU, 6.18s total wall, 390x
Run:  [52/74] bench_nbody [Device=0 Input=SparseOutliers Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.843452ms GPU, 15.858545ms CPU, 7.29s total GPU, 7.32s total wall, 460x 
Pass: Batch: 15.840548ms GPU, 7.29s total GPU, 7.29s total wall, 460x
Run:  [53/74] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.106816ms GPU, 1.123203ms CPU, 0.62s total GPU, 0.66s total wall, 560x 
Pass: Batch: 1.119623ms GPU, 0.63s total GPU, 0.63s total wall, 560x
Run:  [54/74] bench_nbody [Device=0 Input=SparseOutliers Method=BFP64_Cubic_58b]
Pass: Cold: 2.290005ms GPU, 2.306236ms CPU, 1.31s total GPU, 1.36s total wall, 574x 
Pass: Batch: 2.299362ms GPU, 1.32s total GPU, 1.32s total wall, 574x
Run:  [55/74] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.169768ms GPU, 1.186469ms CPU, 0.36s total GPU, 0.39s total wall, 312x 
Pass: Batch: 1.173860ms GPU, 0.52s total GPU, 0.52s total wall, 443x
Run:  [56/74] bench_nbody [Device=0 Input=SparseOutliers Method=BFP64_DualPipe]
Pass: Cold: 2.249757ms GPU, 2.266151ms CPU, 1.19s total GPU, 1.23s total wall, 530x 
Pass: Batch: 2.251150ms GPU, 1.19s total GPU, 1.19s total wall, 530x
Run:  [57/74] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.309303ms GPU, 1.324518ms CPU, 0.45s total GPU, 0.47s total wall, 344x 
Pass: Batch: 1.307747ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [58/74] bench_fir64 [Device=0 Input=MixedScale Method=Native_FP64]
Pass: Cold: 1.308349ms GPU, 1.323535ms CPU, 0.57s total GPU, 0.60s total wall, 438x 
Pass: Batch: 1.307928ms GPU, 0.57s total GPU, 0.57s total wall, 438x
Run:  [59/74] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.427923ms GPU, 1.443441ms CPU, 0.72s total GPU, 0.75s total wall, 502x 
Pass: Batch: 1.475135ms GPU, 0.74s total GPU, 0.74s total wall, 502x
Run:  [60/74] bench_fir64 [Device=0 Input=MixedScale Method=uFP64]
Pass: Cold: 1.431745ms GPU, 1.447311ms CPU, 0.73s total GPU, 0.77s total wall, 512x 
Pass: Batch: 1.477964ms GPU, 0.76s total GPU, 0.76s total wall, 512x
Run:  [61/74] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.856124ms GPU, 0.871674ms CPU, 0.51s total GPU, 0.56s total wall, 600x 
Pass: Batch: 0.907484ms GPU, 0.54s total GPU, 0.54s total wall, 600x
Run:  [62/74] bench_fir64 [Device=0 Input=MixedScale Method=uFP64_DualPipe]
Pass: Cold: 0.857987ms GPU, 0.873541ms CPU, 0.53s total GPU, 0.57s total wall, 612x 
Pass: Batch: 0.908818ms GPU, 0.56s total GPU, 0.56s total wall, 612x
Run:  [63/74] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 17.313281ms GPU, 17.328820ms CPU, 11.36s total GPU, 11.40s total wall, 656x 
Pass: Batch: 17.270902ms GPU, 11.33s total GPU, 11.33s total wall, 656x
Run:  [64/74] bench_fir64 [Device=0 Input=MixedScale Method=TF72_Kouya26_72b]
Pass: Cold: 17.274556ms GPU, 17.289708ms CPU, 8.60s total GPU, 8.64s total wall, 498x 
Pass: Batch: 17.272715ms GPU, 8.60s total GPU, 8.60s total wall, 498x
Run:  [65/74] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.640666ms GPU, 1.656248ms CPU, 0.78s total GPU, 0.82s total wall, 478x 
Pass: Batch: 1.684786ms GPU, 0.81s total GPU, 0.81s total wall, 478x
Run:  [66/74] bench_fir64 [Device=0 Input=MixedScale Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.645590ms GPU, 1.660990ms CPU, 0.79s total GPU, 0.82s total wall, 480x 
Pass: Batch: 1.689393ms GPU, 0.81s total GPU, 0.81s total wall, 480x
Run:  [67/74] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.286821ms GPU, 0.302042ms CPU, 0.27s total GPU, 0.33s total wall, 924x 
Pass: Batch: 0.317484ms GPU, 0.55s total GPU, 0.55s total wall, 1747x
Run:  [68/74] bench_fir64 [Device=0 Input=MixedScale Method=BFP64_58b]
Pass: Cold: 0.515242ms GPU, 0.530441ms CPU, 0.17s total GPU, 0.19s total wall, 326x 
Pass: Batch: 0.540969ms GPU, 0.51s total GPU, 0.51s total wall, 949x
Run:  [69/74] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.208607ms GPU, 0.224083ms CPU, 0.07s total GPU, 0.10s total wall, 346x 
Pass: Batch: 0.255689ms GPU, 0.62s total GPU, 0.62s total wall, 2424x
Run:  [70/74] bench_fir64 [Device=0 Input=MixedScale Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [71/74] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.236080ms GPU, 0.251551ms CPU, 0.20s total GPU, 0.26s total wall, 832x 
Pass: Batch: 0.277426ms GPU, 0.59s total GPU, 0.59s total wall, 2112x
Run:  [72/74] bench_fir64 [Device=0 Input=MixedScale Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [73/74] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.222795ms GPU, 0.238315ms CPU, 0.21s total GPU, 0.28s total wall, 954x 
Pass: Batch: 0.258713ms GPU, 0.59s total GPU, 0.59s total wall, 2284x
Run:  [74/74] bench_fir64 [Device=0 Input=MixedScale Method=DualPipe_TC_Nat]
Skip: fixed exponent range
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5090

|     Input      |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|----------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|        Uniform |    Native_FP64_Horner | 503316480 |     10x | 725.362 us | 0.20% | 710.656 us | 0.00% | 708.242G |    741x | 710.908 us |       0.00e+00 |    0.00e+00 |    PASS |
| SparseOutliers |    Native_FP64_Horner | 503316480 |    364x | 727.805 us | 0.25% | 713.666 us | 0.20% | 705.255G |    735x | 711.202 us |       0.00e+00 |    0.00e+00 |    PASS |
|        Uniform |        Native_FP64_PS | 503316480 |    318x | 772.618 us | 0.26% | 758.288 us | 0.22% | 663.753G |    693x | 756.152 us |       7.06e-16 |    7.06e-16 |    PASS |
| SparseOutliers |        Native_FP64_PS | 503316480 |     10x | 774.261 us | 0.14% | 759.808 us | 0.00% | 662.426G |    693x | 756.049 us |       7.06e-16 |    7.06e-16 |    PASS |
|        Uniform |          uFP64_Horner | 503316480 |    560x | 714.573 us | 1.49% | 700.971 us | 1.53% | 718.028G |    726x | 716.634 us |       0.00e+00 |    0.00e+00 |    PASS |
| SparseOutliers |          uFP64_Horner | 503316480 |    452x | 721.883 us | 1.04% | 708.236 us | 1.08% | 710.662G |    724x | 717.370 us |       0.00e+00 |    0.00e+00 |    PASS |
|        Uniform | uFP64_Horner_DualPipe | 503316480 |    402x | 412.435 us | 0.68% | 398.347 us | 0.66% |   1.264T |   1297x | 406.023 us |       0.00e+00 |    0.00e+00 |    PASS |
| SparseOutliers | uFP64_Horner_DualPipe | 503316480 |    634x | 413.072 us | 0.71% | 399.380 us | 0.67% |   1.260T |   1297x | 406.616 us |       0.00e+00 |    0.00e+00 |    PASS |
|        Uniform |      TF72_Kouya26_72b | 503316480 |    406x | 921.291 us | 1.02% | 907.364 us | 1.06% | 554.702G |    569x | 917.551 us |       1.09e-15 |    1.09e-15 |    PASS |
| SparseOutliers |      TF72_Kouya26_72b | 503316480 |    410x | 923.409 us | 0.76% | 909.871 us | 0.76% | 553.174G |    566x | 917.765 us |       1.09e-15 |    1.09e-15 |    PASS |
|        Uniform |          DF64_Opt_48b | 503316480 |    324x | 469.569 us | 0.72% | 456.064 us | 0.63% |   1.104T |   1153x | 452.769 us |       9.18e-15 |    9.18e-15 |    PASS |
| SparseOutliers |          DF64_Opt_48b | 503316480 |    234x | 468.589 us | 0.31% | 454.875 us | 0.15% |   1.106T |   1153x | 452.731 us |       9.18e-15 |    9.18e-15 |    PASS |
|        Uniform |      CCCL_fp32mp2_mid | 503316480 |    454x | 281.537 us | 0.70% | 267.990 us | 0.56% |   1.878T |   1919x | 274.259 us |       9.52e-15 |    9.52e-15 |    PASS |
| SparseOutliers |      CCCL_fp32mp2_mid | 503316480 |    466x | 284.869 us | 0.61% | 271.380 us | 0.57% |   1.855T |   1892x | 275.490 us |       9.52e-15 |    9.52e-15 |    PASS |
|        Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    452x | 858.074 us | 0.89% | 844.483 us | 0.89% | 596.005G |    611x | 852.632 us |       9.24e-16 |    9.24e-16 |    PASS |
| SparseOutliers |  CCCL_fp64emu_unp_mid | 503316480 |    432x | 857.492 us | 0.93% | 843.795 us | 0.95% | 596.491G |    609x | 852.852 us |       9.24e-16 |    9.24e-16 |    PASS |
|        Uniform | CCCL_fp64emu_unp_high | 503316480 |    340x |   2.190 ms | 0.57% |   2.176 ms | 0.57% | 231.270G |    340x |   2.183 ms |       9.24e-16 |    9.24e-16 |    PASS |
| SparseOutliers | CCCL_fp64emu_unp_high | 503316480 |    370x |   2.191 ms | 0.63% |   2.177 ms | 0.63% | 231.210G |    370x |   2.186 ms |       9.24e-16 |    9.24e-16 |    PASS |
|        Uniform |      BFP64_Horner_58b | 503316480 |    310x | 202.087 us | 0.56% | 188.548 us | 0.34% |   2.669T |   2731x | 186.976 us |       9.82e-16 |    9.82e-16 |    PASS |
| SparseOutliers |      BFP64_Horner_58b | 503316480 |    386x | 405.377 us | 1.09% | 391.861 us | 1.10% |   1.284T |   1321x | 388.374 us |       9.82e-16 |    9.82e-16 |    PASS |
|        Uniform |          BFP64_PS_58b | 503316480 |     10x | 163.499 us | 0.74% | 149.504 us | 0.00% |   3.367T |   3538x | 144.824 us |       1.06e-15 |    1.06e-15 |    PASS |
| SparseOutliers |          BFP64_PS_58b | 503316480 |    320x | 367.084 us | 1.34% | 353.594 us | 1.37% |   1.423T |   1498x | 349.477 us |       1.06e-15 |    1.06e-15 |    PASS |
|        Uniform |        BFP64_DualPipe | 503316480 |     10x | 148.452 us | 0.71% | 133.120 us | 0.00% |   3.781T |   3898x | 130.750 us |       1.06e-15 |    1.06e-15 |    PASS |
| SparseOutliers |        BFP64_DualPipe | 503316480 |    300x | 398.070 us | 0.56% | 384.566 us | 0.52% |   1.309T |   1346x | 379.275 us |       1.06e-15 |    1.06e-15 |    PASS |
|        Uniform |        TC_FP64_32lane | 503316480 |    914x | 416.133 us | 1.47% | 402.327 us | 1.38% |   1.251T |   1274x | 412.593 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5090

|   Input    |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|     Smooth |    Native_FP64_ZStream | 452984832 |    508x | 603.445 us | 0.24% | 589.727 us | 0.18% | 768.126G | 460.562 GB/s | 25.70% |    889x | 587.549 us |       0.00e+00 |    PASS |
| MixedScale |    Native_FP64_ZStream | 452984832 |    358x | 602.715 us | 0.29% | 588.960 us | 0.26% | 769.126G | 461.162 GB/s | 25.73% |    890x | 587.591 us |       0.00e+00 |    PASS |
|     Smooth |          uFP64_ZStream | 452984832 |    578x | 824.763 us | 3.09% | 809.568 us | 3.14% | 559.539G | 335.495 GB/s | 18.72% |    610x | 855.938 us |       0.00e+00 |    PASS |
| MixedScale |          uFP64_ZStream | 452984832 |    602x | 827.539 us | 3.06% | 812.161 us | 3.11% | 557.753G | 334.424 GB/s | 18.66% |    602x | 856.802 us |       0.00e+00 |    PASS |
|     Smooth | uFP64_ZStream_DualPipe | 452984832 |    794x | 521.847 us | 2.00% | 506.637 us | 2.06% | 894.101G | 536.095 GB/s | 29.91% |    970x | 540.452 us |       0.00e+00 |    PASS |
| MixedScale | uFP64_ZStream_DualPipe | 452984832 |    816x | 522.371 us | 2.06% | 507.239 us | 2.07% | 893.041G | 535.460 GB/s | 29.88% |    967x | 540.812 us |       0.00e+00 |    PASS |
|     Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    586x | 822.829 us | 3.59% | 807.426 us | 3.69% | 561.023G | 336.385 GB/s | 18.77% |    606x | 855.136 us |       3.89e-16 |    PASS |
| MixedScale |   CCCL_fp64emu_unp_mid | 452984832 |    592x | 823.011 us | 3.64% | 807.707 us | 3.69% | 560.828G | 336.268 GB/s | 18.76% |    609x | 855.365 us |       6.29e-16 |    PASS |
|     Smooth |      BFP64_ZStream_58b | 452984832 |    488x | 271.393 us | 0.86% | 256.165 us | 0.81% |   1.768T |   1.060 TB/s | 59.16% |   2160x | 266.303 us |       1.67e-15 |    PASS |
| MixedScale |      BFP64_ZStream_58b | 452984832 |    368x | 587.747 us | 4.25% | 572.285 us | 4.35% | 791.537G | 474.599 GB/s | 26.48% |    945x | 565.445 us |       1.67e-15 |    PASS |
|     Smooth |         BFP64_DualPipe | 452984832 |    368x | 281.553 us | 0.78% | 266.578 us | 0.69% |   1.699T |   1.019 TB/s | 56.85% |   2244x | 254.881 us |       1.67e-15 |    PASS |
| MixedScale |         BFP64_DualPipe | 452984832 |    362x | 771.842 us | 4.18% | 756.560 us | 4.26% | 598.743G | 359.001 GB/s | 20.03% |    694x | 750.905 us |       1.67e-15 |    PASS |
|     Smooth |        TC_FP64_ZStream | 452984832 |    340x | 282.480 us | 0.61% | 267.271 us | 0.49% |   1.695T |   1.016 TB/s | 56.70% |   1939x | 295.382 us |       9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5090

|     Input      |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|----------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|        Uniform |    Native_FP64_Tiled |    268435456 |    350x |  6.990 ms | 0.02% |  6.975 ms | 0.01% |  38.485G |    350x |  6.972 ms |       9.51e+01 |    0.00e+00 |    PASS |
| SparseOutliers |    Native_FP64_Tiled |    268435456 |    334x |  6.953 ms | 0.02% |  6.938 ms | 0.01% |  38.689G |    334x |  6.936 ms |       9.52e+01 |    0.00e+00 |    PASS |
|        Uniform |    Native_FP64_Cubic |    268435456 |    302x |  5.470 ms | 0.03% |  5.453 ms | 0.02% |  49.227G |    302x |  5.450 ms |       7.14e+00 |    3.31e-11 |    PASS |
| SparseOutliers |    Native_FP64_Cubic |    268435456 |    312x |  5.470 ms | 0.03% |  5.453 ms | 0.02% |  49.225G |    312x |  5.450 ms |       1.03e+01 |    3.08e-12 |    PASS |
|        Uniform |         uFP64_SplitK |    268435456 |    432x |  4.466 ms | 0.76% |  4.449 ms | 0.77% |  60.335G |    432x |  4.479 ms |       7.14e+00 |    3.29e-11 |    PASS |
| SparseOutliers |         uFP64_SplitK |    268435456 |    320x |  4.493 ms | 0.12% |  4.476 ms | 0.10% |  59.968G |    320x |  4.484 ms |       1.03e+01 |    2.90e-12 |    PASS |
|        Uniform |   DF64_Opt_48b_Tiled |    268435456 |    394x |  1.672 ms | 0.23% |  1.657 ms | 0.22% | 162.026G |    394x |  1.652 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| SparseOutliers |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.671 ms | 0.07% |  1.655 ms | 0.00% | 162.218G |    316x |  1.652 ms |       2.38e+05 |    7.96e-09 |    FAIL |
|        Uniform |     CCCL_fp32mp2_mid |    268435456 |    432x |  2.250 ms | 0.47% |  2.235 ms | 0.47% | 120.103G |    432x |  2.226 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| SparseOutliers |     CCCL_fp32mp2_mid |    268435456 |    310x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.463G |    310x |  2.226 ms |       2.01e+03 |    1.33e-10 |    FAIL |
|        Uniform | CCCL_fp64emu_unp_mid |    268435456 |    390x | 15.859 ms | 0.01% | 15.844 ms | 0.01% |  16.943G |    390x | 15.840 ms |       1.59e+01 |    1.09e-11 |    PASS |
| SparseOutliers | CCCL_fp64emu_unp_mid |    268435456 |    460x | 15.859 ms | 0.01% | 15.843 ms | 0.01% |  16.943G |    460x | 15.841 ms |       1.90e+01 |    4.23e-12 |    PASS |
|        Uniform |      BFP64_Cubic_58b |    268435456 |    560x |  1.123 ms | 0.40% |  1.107 ms | 0.42% | 242.529G |    560x |  1.120 ms |       8.58e+00 |    4.10e-11 |    PASS |
| SparseOutliers |      BFP64_Cubic_58b |    268435456 |    574x |  2.306 ms | 1.66% |  2.290 ms | 1.67% | 117.220G |    574x |  2.299 ms |       8.88e+00 |    1.03e-11 |    PASS |
|        Uniform |       BFP64_DualPipe |    268435456 |    312x |  1.186 ms | 0.21% |  1.170 ms | 0.17% | 229.478G |    443x |  1.174 ms |       8.87e+00 |    1.54e-11 |    PASS |
| SparseOutliers |       BFP64_DualPipe |    268435456 |    530x |  2.266 ms | 1.52% |  2.250 ms | 1.53% | 119.318G |    530x |  2.251 ms |       9.18e+00 |    9.67e-12 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5090

|   Input    |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|     Smooth |          Native_FP64 | 1073741824 |    344x |   1.325 ms | 0.22% |   1.309 ms | 0.21% | 820.087G | 205.022 GB/s | 11.44% |    401x |   1.308 ms |       0.00e+00 |    0.00e+00 |    PASS |
| MixedScale |          Native_FP64 | 1073741824 |    438x |   1.324 ms | 0.26% |   1.308 ms | 0.25% | 820.685G | 205.172 GB/s | 11.45% |    438x |   1.308 ms |       0.00e+00 |    0.00e+00 |    PASS |
|     Smooth |                uFP64 | 1073741824 |    502x |   1.443 ms | 3.03% |   1.428 ms | 3.06% | 751.960G | 187.990 GB/s | 10.49% |    502x |   1.475 ms |       0.00e+00 |    0.00e+00 |    PASS |
| MixedScale |                uFP64 | 1073741824 |    512x |   1.447 ms | 3.01% |   1.432 ms | 3.04% | 749.953G | 187.489 GB/s | 10.46% |    512x |   1.478 ms |       0.00e+00 |    0.00e+00 |    PASS |
|     Smooth |       uFP64_DualPipe | 1073741824 |    600x | 871.674 us | 4.53% | 856.124 us | 4.60% |   1.254T | 313.548 GB/s | 17.50% |    600x | 907.484 us |       0.00e+00 |    0.00e+00 |    PASS |
| MixedScale |       uFP64_DualPipe | 1073741824 |    612x | 873.541 us | 4.51% | 857.987 us | 4.59% |   1.251T | 312.867 GB/s | 17.46% |    612x | 908.818 us |       0.00e+00 |    0.00e+00 |    PASS |
|     Smooth |     TF72_Kouya26_72b | 1073741824 |    656x |  17.329 ms | 0.26% |  17.313 ms | 0.26% |  62.018G |  15.505 GB/s |  0.87% |    656x |  17.271 ms |       8.88e-16 |    4.06e-11 |    PASS |
| MixedScale |     TF72_Kouya26_72b | 1073741824 |    498x |  17.290 ms | 0.01% |  17.275 ms | 0.01% |  62.157G |  15.539 GB/s |  0.87% |    498x |  17.273 ms |       1.71e-15 |    4.06e-11 |    PASS |
|     Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    478x |   1.656 ms | 2.63% |   1.641 ms | 2.65% | 654.455G | 163.614 GB/s |  9.13% |    478x |   1.685 ms |       8.88e-16 |    4.05e-11 |    PASS |
| MixedScale | CCCL_fp64emu_unp_mid | 1073741824 |    480x |   1.661 ms | 2.63% |   1.646 ms | 2.65% | 652.497G | 163.124 GB/s |  9.10% |    480x |   1.689 ms |       1.71e-15 |    4.05e-11 |    PASS |
|     Smooth |            BFP64_58b | 1073741824 |    924x | 302.042 us | 2.69% | 286.821 us | 2.81% |   3.744T | 935.902 GB/s | 52.22% |   1747x | 317.484 us |       1.11e-15 |    2.69e-09 |    PASS |
| MixedScale |            BFP64_58b | 1073741824 |    326x | 530.441 us | 1.70% | 515.242 us | 1.73% |   2.084T | 520.990 GB/s | 29.07% |    949x | 540.969 us |       1.11e-15 |    2.69e-09 |    PASS |
|     Smooth |       TC_FP64_MMA_S8 | 1073741824 |    346x | 224.083 us | 0.69% | 208.607 us | 0.53% |   5.147T |   1.287 TB/s | 71.80% |   2424x | 255.689 us |       8.88e-16 |    4.52e-10 |    PASS |
|     Smooth |        Ozaki2_CRT_S8 | 1073741824 |    832x | 251.551 us | 5.21% | 236.080 us | 5.55% |   4.548T |   1.137 TB/s | 63.45% |   2112x | 277.426 us |       8.88e-16 |    6.40e-11 |    PASS |
|     Smooth |      DualPipe_TC_Nat | 1073741824 |    954x | 238.315 us | 3.73% | 222.795 us | 3.92% |   4.819T |   1.205 TB/s | 67.23% |   2284x | 258.713 us |       8.88e-16 |    4.52e-10 |    PASS |
