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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.747459ms GPU, 0.762077ms CPU, 0.03s total GPU, 0.03s total wall, 34x 
Pass: Batch: 0.744624ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.747755ms GPU, 0.762478ms CPU, 0.26s total GPU, 0.29s total wall, 342x 
Pass: Batch: 0.744662ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.747800ms GPU, 0.762521ms CPU, 0.08s total GPU, 0.09s total wall, 102x 
Pass: Batch: 0.744715ms GPU, 0.52s total GPU, 0.52s total wall, 701x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.747830ms GPU, 0.762537ms CPU, 0.24s total GPU, 0.27s total wall, 320x 
Pass: Batch: 0.744794ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.794771ms GPU, 0.809881ms CPU, 0.25s total GPU, 0.28s total wall, 314x 
Pass: Batch: 0.791670ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.794788ms GPU, 0.809408ms CPU, 0.08s total GPU, 0.09s total wall, 100x 
Pass: Batch: 0.791659ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.794642ms GPU, 0.809634ms CPU, 0.09s total GPU, 0.10s total wall, 114x 
Pass: Batch: 0.791623ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.794496ms GPU, 0.809397ms CPU, 0.04s total GPU, 0.04s total wall, 50x 
Pass: Batch: 0.791631ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.680438ms GPU, 0.695423ms CPU, 0.16s total GPU, 0.18s total wall, 236x 
Pass: Batch: 0.674839ms GPU, 0.52s total GPU, 0.52s total wall, 768x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.680621ms GPU, 0.695316ms CPU, 0.21s total GPU, 0.24s total wall, 302x 
Pass: Batch: 0.675148ms GPU, 0.52s total GPU, 0.52s total wall, 769x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.682076ms GPU, 0.696972ms CPU, 0.21s total GPU, 0.24s total wall, 304x 
Pass: Batch: 0.677113ms GPU, 0.52s total GPU, 0.52s total wall, 766x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.684601ms GPU, 0.699103ms CPU, 0.14s total GPU, 0.16s total wall, 200x 
Pass: Batch: 0.679925ms GPU, 0.52s total GPU, 0.52s total wall, 765x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391669ms GPU, 0.406200ms CPU, 0.13s total GPU, 0.16s total wall, 324x 
Pass: Batch: 0.385933ms GPU, 0.51s total GPU, 0.51s total wall, 1333x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391600ms GPU, 0.406125ms CPU, 0.12s total GPU, 0.15s total wall, 300x 
Pass: Batch: 0.385859ms GPU, 0.52s total GPU, 0.52s total wall, 1335x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391208ms GPU, 0.405812ms CPU, 0.07s total GPU, 0.09s total wall, 176x 
Pass: Batch: 0.386050ms GPU, 0.52s total GPU, 0.52s total wall, 1335x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391316ms GPU, 0.405913ms CPU, 0.09s total GPU, 0.11s total wall, 232x 
Pass: Batch: 0.386317ms GPU, 0.52s total GPU, 0.52s total wall, 1334x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.868152ms GPU, 0.882711ms CPU, 0.32s total GPU, 0.35s total wall, 364x 
Pass: Batch: 0.865900ms GPU, 0.52s total GPU, 0.52s total wall, 603x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.868144ms GPU, 0.882676ms CPU, 0.27s total GPU, 0.30s total wall, 310x 
Pass: Batch: 0.865989ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.866485ms GPU, 0.880943ms CPU, 0.41s total GPU, 0.45s total wall, 470x 
Pass: Batch: 0.865900ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.868315ms GPU, 0.882759ms CPU, 0.33s total GPU, 0.36s total wall, 376x 
Pass: Batch: 0.866042ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.475294ms GPU, 0.490135ms CPU, 0.01s total GPU, 0.01s total wall, 26x 
Pass: Batch: 0.472013ms GPU, 0.52s total GPU, 0.52s total wall, 1104x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.475136ms GPU, 0.490056ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.472775ms GPU, 0.52s total GPU, 0.52s total wall, 1099x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.475381ms GPU, 0.489811ms CPU, 0.08s total GPU, 0.10s total wall, 166x 
Pass: Batch: 0.472801ms GPU, 0.52s total GPU, 0.52s total wall, 1100x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.475341ms GPU, 0.489805ms CPU, 0.14s total GPU, 0.17s total wall, 300x 
Pass: Batch: 0.472801ms GPU, 0.52s total GPU, 0.52s total wall, 1104x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268628ms GPU, 0.283111ms CPU, 0.08s total GPU, 0.11s total wall, 304x 
Pass: Batch: 0.263131ms GPU, 0.51s total GPU, 0.51s total wall, 1938x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268288ms GPU, 0.283225ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.263176ms GPU, 0.51s total GPU, 0.51s total wall, 1927x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268288ms GPU, 0.282766ms CPU, 0.02s total GPU, 0.03s total wall, 76x 
Pass: Batch: 0.263199ms GPU, 0.51s total GPU, 0.51s total wall, 1940x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268347ms GPU, 0.282743ms CPU, 0.03s total GPU, 0.05s total wall, 128x 
Pass: Batch: 0.263188ms GPU, 0.51s total GPU, 0.51s total wall, 1933x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.821001ms GPU, 0.835446ms CPU, 0.26s total GPU, 0.30s total wall, 322x 
Pass: Batch: 0.816552ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.820985ms GPU, 0.835454ms CPU, 0.29s total GPU, 0.33s total wall, 358x 
Pass: Batch: 0.816558ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.821065ms GPU, 0.835571ms CPU, 0.23s total GPU, 0.26s total wall, 280x 
Pass: Batch: 0.816500ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.823296ms GPU, 0.838199ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.816592ms GPU, 0.52s total GPU, 0.52s total wall, 636x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.142133ms GPU, 2.156664ms CPU, 0.31s total GPU, 0.32s total wall, 144x 
Pass: Batch: 2.137849ms GPU, 0.52s total GPU, 0.52s total wall, 245x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.143009ms GPU, 2.157501ms CPU, 0.65s total GPU, 0.68s total wall, 302x 
Pass: Batch: 2.139536ms GPU, 0.65s total GPU, 0.65s total wall, 302x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.149372ms GPU, 2.163848ms CPU, 0.71s total GPU, 0.74s total wall, 330x 
Pass: Batch: 2.145783ms GPU, 0.71s total GPU, 0.71s total wall, 330x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.158345ms GPU, 2.172841ms CPU, 0.66s total GPU, 0.69s total wall, 304x 
Pass: Batch: 2.154378ms GPU, 0.65s total GPU, 0.65s total wall, 304x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.182453ms GPU, 0.196993ms CPU, 0.08s total GPU, 0.12s total wall, 452x 
Pass: Batch: 0.175834ms GPU, 1.50s total GPU, 1.50s total wall, 8520x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.373847ms GPU, 0.388277ms CPU, 0.12s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.368906ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.730592ms GPU, 0.745036ms CPU, 0.26s total GPU, 0.30s total wall, 362x 
Pass: Batch: 0.725565ms GPU, 0.51s total GPU, 0.51s total wall, 701x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.892117ms GPU, 0.906543ms CPU, 0.28s total GPU, 0.31s total wall, 316x 
Pass: Batch: 0.887822ms GPU, 0.52s total GPU, 0.52s total wall, 590x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.147456ms GPU, 0.162816ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.139844ms GPU, 1.49s total GPU, 1.49s total wall, 10620x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.338516ms GPU, 0.352917ms CPU, 0.11s total GPU, 0.15s total wall, 338x 
Pass: Batch: 0.332724ms GPU, 0.51s total GPU, 0.51s total wall, 1544x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.705932ms GPU, 0.720386ms CPU, 0.26s total GPU, 0.30s total wall, 372x 
Pass: Batch: 0.701862ms GPU, 0.51s total GPU, 0.51s total wall, 728x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.892192ms GPU, 0.906868ms CPU, 0.28s total GPU, 0.31s total wall, 312x 
Pass: Batch: 0.887510ms GPU, 0.52s total GPU, 0.52s total wall, 590x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.138910ms GPU, 0.153396ms CPU, 0.05s total GPU, 0.08s total wall, 344x 
Pass: Batch: 0.145735ms GPU, 0.51s total GPU, 0.51s total wall, 3492x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.335373ms GPU, 0.350174ms CPU, 0.11s total GPU, 0.14s total wall, 334x 
Pass: Batch: 0.328937ms GPU, 0.51s total GPU, 0.51s total wall, 1562x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.652523ms GPU, 0.666943ms CPU, 0.26s total GPU, 0.30s total wall, 406x 
Pass: Batch: 0.645617ms GPU, 0.50s total GPU, 0.50s total wall, 779x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.810070ms GPU, 0.824892ms CPU, 0.35s total GPU, 0.38s total wall, 428x 
Pass: Batch: 0.806915ms GPU, 0.52s total GPU, 0.52s total wall, 648x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.385524ms GPU, 0.399979ms CPU, 0.12s total GPU, 0.15s total wall, 302x 
Pass: Batch: 0.379485ms GPU, 0.51s total GPU, 0.51s total wall, 1346x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.618694ms GPU, 0.633742ms CPU, 0.20s total GPU, 0.24s total wall, 330x 
Pass: Batch: 0.614841ms GPU, 0.52s total GPU, 0.52s total wall, 849x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.619044ms GPU, 0.635250ms CPU, 0.19s total GPU, 0.22s total wall, 306x 
Pass: Batch: 0.614964ms GPU, 0.52s total GPU, 0.52s total wall, 851x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.618908ms GPU, 0.635096ms CPU, 0.31s total GPU, 0.37s total wall, 502x 
Pass: Batch: 0.614950ms GPU, 0.52s total GPU, 0.52s total wall, 847x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.618989ms GPU, 0.635276ms CPU, 0.24s total GPU, 0.28s total wall, 386x 
Pass: Batch: 0.615014ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.780322ms GPU, 0.796388ms CPU, 0.27s total GPU, 0.31s total wall, 348x 
Pass: Batch: 0.776326ms GPU, 0.52s total GPU, 0.52s total wall, 674x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.780489ms GPU, 0.796764ms CPU, 0.24s total GPU, 0.27s total wall, 304x 
Pass: Batch: 0.776499ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.780307ms GPU, 0.796509ms CPU, 0.26s total GPU, 0.30s total wall, 336x 
Pass: Batch: 0.776610ms GPU, 0.52s total GPU, 0.52s total wall, 674x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.777884ms GPU, 0.793921ms CPU, 0.26s total GPU, 0.30s total wall, 334x 
Pass: Batch: 0.774738ms GPU, 0.52s total GPU, 0.52s total wall, 674x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.524219ms GPU, 0.540491ms CPU, 0.20s total GPU, 0.25s total wall, 388x 
Pass: Batch: 0.516154ms GPU, 0.52s total GPU, 0.52s total wall, 1016x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.524481ms GPU, 0.540633ms CPU, 0.16s total GPU, 0.19s total wall, 304x 
Pass: Batch: 0.516009ms GPU, 0.52s total GPU, 0.52s total wall, 1016x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.523929ms GPU, 0.540111ms CPU, 0.21s total GPU, 0.25s total wall, 394x 
Pass: Batch: 0.516310ms GPU, 0.52s total GPU, 0.52s total wall, 1013x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.521669ms GPU, 0.537783ms CPU, 0.19s total GPU, 0.23s total wall, 366x 
Pass: Batch: 0.512849ms GPU, 0.52s total GPU, 0.52s total wall, 1016x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.719172ms GPU, 0.735353ms CPU, 0.37s total GPU, 0.43s total wall, 518x 
Pass: Batch: 0.731388ms GPU, 0.53s total GPU, 0.53s total wall, 730x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.719103ms GPU, 0.735296ms CPU, 0.22s total GPU, 0.26s total wall, 312x 
Pass: Batch: 0.727841ms GPU, 0.53s total GPU, 0.53s total wall, 729x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.719310ms GPU, 0.735601ms CPU, 0.24s total GPU, 0.28s total wall, 332x 
Pass: Batch: 0.727815ms GPU, 0.53s total GPU, 0.53s total wall, 728x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.719055ms GPU, 0.735252ms CPU, 0.25s total GPU, 0.29s total wall, 346x 
Pass: Batch: 0.728697ms GPU, 0.53s total GPU, 0.53s total wall, 730x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.266567ms GPU, 0.282717ms CPU, 0.10s total GPU, 0.15s total wall, 388x 
Pass: Batch: 0.243007ms GPU, 0.52s total GPU, 0.52s total wall, 2131x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.224430ms GPU, 1.240653ms CPU, 0.44s total GPU, 0.48s total wall, 358x 
Pass: Batch: 1.216678ms GPU, 0.53s total GPU, 0.53s total wall, 432x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.310834ms GPU, 1.327068ms CPU, 0.40s total GPU, 0.43s total wall, 304x 
Pass: Batch: 1.304234ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.310748ms GPU, 1.326836ms CPU, 0.48s total GPU, 0.52s total wall, 368x 
Pass: Batch: 1.304065ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.266964ms GPU, 0.283130ms CPU, 0.09s total GPU, 0.13s total wall, 350x 
Pass: Batch: 0.242966ms GPU, 0.51s total GPU, 0.51s total wall, 2107x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.336394ms GPU, 1.352746ms CPU, 0.51s total GPU, 0.56s total wall, 384x 
Pass: Batch: 1.322890ms GPU, 0.53s total GPU, 0.53s total wall, 398x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.350324ms GPU, 1.366473ms CPU, 0.47s total GPU, 0.50s total wall, 346x 
Pass: Batch: 1.337271ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.350981ms GPU, 1.367286ms CPU, 0.44s total GPU, 0.48s total wall, 328x 
Pass: Batch: 1.336522ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.270812ms GPU, 0.286831ms CPU, 0.10s total GPU, 0.14s total wall, 378x 
Pass: Batch: 0.259767ms GPU, 0.51s total GPU, 0.51s total wall, 1950x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 8.297118ms GPU, 8.313470ms CPU, 3.32s total GPU, 3.36s total wall, 400x 
Pass: Batch: 8.293146ms GPU, 3.32s total GPU, 3.32s total wall, 400x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 8.295952ms GPU, 8.311889ms CPU, 3.10s total GPU, 3.14s total wall, 374x 
Pass: Batch: 8.293028ms GPU, 3.10s total GPU, 3.10s total wall, 374x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 8.296342ms GPU, 8.312577ms CPU, 4.15s total GPU, 4.20s total wall, 500x 
Pass: Batch: 8.294050ms GPU, 4.15s total GPU, 4.15s total wall, 500x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 8.296037ms GPU, 8.311945ms CPU, 5.11s total GPU, 5.17s total wall, 616x 
Pass: Batch: 8.292623ms GPU, 5.11s total GPU, 5.11s total wall, 616x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.869688ms GPU, 5.887186ms CPU, 1.85s total GPU, 1.89s total wall, 316x 
Pass: Batch: 5.864921ms GPU, 1.85s total GPU, 1.85s total wall, 316x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.869104ms GPU, 5.886379ms CPU, 4.01s total GPU, 4.09s total wall, 684x 
Pass: Batch: 5.864800ms GPU, 4.01s total GPU, 4.01s total wall, 684x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.868847ms GPU, 5.886246ms CPU, 1.88s total GPU, 1.91s total wall, 320x 
Pass: Batch: 5.864880ms GPU, 1.88s total GPU, 1.88s total wall, 320x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.869679ms GPU, 5.886966ms CPU, 1.93s total GPU, 1.96s total wall, 328x 
Pass: Batch: 5.865965ms GPU, 1.92s total GPU, 1.92s total wall, 328x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.517504ms GPU, 4.534951ms CPU, 1.54s total GPU, 1.58s total wall, 342x 
Pass: Batch: 4.513729ms GPU, 1.54s total GPU, 1.54s total wall, 342x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.517735ms GPU, 4.534936ms CPU, 1.42s total GPU, 1.45s total wall, 314x 
Pass: Batch: 4.513384ms GPU, 1.42s total GPU, 1.42s total wall, 314x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.517820ms GPU, 4.535273ms CPU, 1.64s total GPU, 1.68s total wall, 364x 
Pass: Batch: 4.513947ms GPU, 1.64s total GPU, 1.64s total wall, 364x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.526495ms GPU, 4.543914ms CPU, 1.43s total GPU, 1.46s total wall, 316x 
Pass: Batch: 4.522700ms GPU, 1.43s total GPU, 1.43s total wall, 316x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.937730ms GPU, 1.953712ms CPU, 0.59s total GPU, 0.62s total wall, 302x 
Pass: Batch: 1.934814ms GPU, 0.58s total GPU, 0.58s total wall, 302x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.937571ms GPU, 1.953378ms CPU, 0.59s total GPU, 0.62s total wall, 302x 
Pass: Batch: 1.934770ms GPU, 0.58s total GPU, 0.58s total wall, 302x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.937486ms GPU, 1.953582ms CPU, 0.05s total GPU, 0.05s total wall, 26x 
Pass: Batch: 1.934793ms GPU, 0.52s total GPU, 0.52s total wall, 271x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.937408ms GPU, 1.953436ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.934869ms GPU, 0.52s total GPU, 0.52s total wall, 271x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640904ms GPU, 2.657013ms CPU, 1.18s total GPU, 1.22s total wall, 446x 
Pass: Batch: 2.637597ms GPU, 1.18s total GPU, 1.18s total wall, 446x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640698ms GPU, 2.656557ms CPU, 1.36s total GPU, 1.41s total wall, 514x 
Pass: Batch: 2.637680ms GPU, 1.36s total GPU, 1.36s total wall, 514x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.641045ms GPU, 2.656981ms CPU, 0.86s total GPU, 0.89s total wall, 326x 
Pass: Batch: 2.637535ms GPU, 0.86s total GPU, 0.86s total wall, 326x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640658ms GPU, 2.656601ms CPU, 0.87s total GPU, 0.91s total wall, 330x 
Pass: Batch: 2.637464ms GPU, 0.87s total GPU, 0.87s total wall, 330x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.813773ms GPU, 18.829840ms CPU, 8.58s total GPU, 8.63s total wall, 456x 
Pass: Batch: 18.811574ms GPU, 8.58s total GPU, 8.58s total wall, 456x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.813900ms GPU, 18.830345ms CPU, 8.32s total GPU, 8.36s total wall, 442x 
Pass: Batch: 18.809795ms GPU, 8.31s total GPU, 8.31s total wall, 442x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.812319ms GPU, 18.828673ms CPU, 6.70s total GPU, 6.73s total wall, 356x 
Pass: Batch: 18.811084ms GPU, 6.70s total GPU, 6.70s total wall, 356x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.813234ms GPU, 18.829717ms CPU, 9.97s total GPU, 10.03s total wall, 530x 
Pass: Batch: 18.812442ms GPU, 9.97s total GPU, 9.97s total wall, 530x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.134673ms GPU, 1.151883ms CPU, 0.34s total GPU, 0.37s total wall, 302x 
Pass: Batch: 1.130516ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.572026ms GPU, 2.589721ms CPU, 1.76s total GPU, 1.83s total wall, 684x 
Pass: Batch: 2.576543ms GPU, 1.76s total GPU, 1.76s total wall, 684x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.341862ms GPU, 4.359101ms CPU, 3.13s total GPU, 3.21s total wall, 722x 
Pass: Batch: 4.333499ms GPU, 3.13s total GPU, 3.13s total wall, 722x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.673128ms GPU, 4.690810ms CPU, 1.62s total GPU, 1.65s total wall, 346x 
Pass: Batch: 4.670162ms GPU, 1.62s total GPU, 1.62s total wall, 346x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.182732ms GPU, 1.200065ms CPU, 0.43s total GPU, 0.46s total wall, 362x 
Pass: Batch: 1.179102ms GPU, 0.52s total GPU, 0.52s total wall, 443x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.517740ms GPU, 2.535423ms CPU, 1.56s total GPU, 1.62s total wall, 618x 
Pass: Batch: 2.514397ms GPU, 1.55s total GPU, 1.55s total wall, 618x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.407987ms GPU, 4.425183ms CPU, 2.18s total GPU, 2.23s total wall, 494x 
Pass: Batch: 4.403196ms GPU, 2.18s total GPU, 2.18s total wall, 494x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.564523ms GPU, 4.581728ms CPU, 1.76s total GPU, 1.80s total wall, 386x 
Pass: Batch: 4.561084ms GPU, 1.76s total GPU, 1.76s total wall, 386x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.407954ms GPU, 1.424231ms CPU, 0.43s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.405345ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.408134ms GPU, 1.424272ms CPU, 0.43s total GPU, 0.46s total wall, 304x 
Pass: Batch: 1.405645ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.407984ms GPU, 1.424217ms CPU, 1.19s total GPU, 1.27s total wall, 848x 
Pass: Batch: 1.405266ms GPU, 1.19s total GPU, 1.19s total wall, 848x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.408071ms GPU, 1.424314ms CPU, 0.51s total GPU, 0.54s total wall, 360x 
Pass: Batch: 1.405411ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.284605ms GPU, 1.300847ms CPU, 0.53s total GPU, 0.57s total wall, 412x 
Pass: Batch: 1.294388ms GPU, 0.53s total GPU, 0.53s total wall, 412x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.290732ms GPU, 1.306965ms CPU, 0.45s total GPU, 0.49s total wall, 352x 
Pass: Batch: 1.304951ms GPU, 0.53s total GPU, 0.53s total wall, 404x
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.311661ms GPU, 1.327890ms CPU, 0.51s total GPU, 0.54s total wall, 388x 
Pass: Batch: 1.325105ms GPU, 0.53s total GPU, 0.53s total wall, 400x
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.374503ms GPU, 1.390597ms CPU, 0.46s total GPU, 0.49s total wall, 338x 
Pass: Batch: 1.377791ms GPU, 0.52s total GPU, 0.52s total wall, 381x
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.753174ms GPU, 0.769307ms CPU, 0.42s total GPU, 0.47s total wall, 564x 
Pass: Batch: 0.773414ms GPU, 0.53s total GPU, 0.53s total wall, 686x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.759238ms GPU, 0.775442ms CPU, 0.52s total GPU, 0.58s total wall, 684x 
Pass: Batch: 0.780912ms GPU, 0.53s total GPU, 0.53s total wall, 684x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.765230ms GPU, 0.781325ms CPU, 0.46s total GPU, 0.51s total wall, 598x 
Pass: Batch: 0.788300ms GPU, 0.53s total GPU, 0.53s total wall, 677x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.794666ms GPU, 0.810832ms CPU, 0.43s total GPU, 0.47s total wall, 536x 
Pass: Batch: 0.812601ms GPU, 0.53s total GPU, 0.53s total wall, 648x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 18.658176ms GPU, 18.674775ms CPU, 5.75s total GPU, 5.77s total wall, 308x 
Pass: Batch: 18.655888ms GPU, 5.75s total GPU, 5.75s total wall, 308x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 18.661050ms GPU, 18.677416ms CPU, 8.99s total GPU, 9.04s total wall, 482x 
Pass: Batch: 18.659256ms GPU, 8.99s total GPU, 8.99s total wall, 482x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 18.662126ms GPU, 18.678529ms CPU, 6.61s total GPU, 6.64s total wall, 354x 
Pass: Batch: 18.660557ms GPU, 6.61s total GPU, 6.61s total wall, 354x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 18.662315ms GPU, 18.678618ms CPU, 7.84s total GPU, 7.88s total wall, 420x 
Pass: Batch: 18.658934ms GPU, 7.84s total GPU, 7.84s total wall, 420x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.522839ms GPU, 1.539039ms CPU, 0.52s total GPU, 0.55s total wall, 344x 
Pass: Batch: 1.517529ms GPU, 0.52s total GPU, 0.52s total wall, 344x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.522825ms GPU, 1.538987ms CPU, 0.68s total GPU, 0.72s total wall, 448x 
Pass: Batch: 1.528261ms GPU, 0.68s total GPU, 0.68s total wall, 448x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.523117ms GPU, 1.539638ms CPU, 0.55s total GPU, 0.58s total wall, 362x 
Pass: Batch: 1.528088ms GPU, 0.55s total GPU, 0.55s total wall, 362x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.523641ms GPU, 1.539820ms CPU, 0.55s total GPU, 0.58s total wall, 362x 
Pass: Batch: 1.530889ms GPU, 0.55s total GPU, 0.55s total wall, 362x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.287222ms GPU, 0.303768ms CPU, 0.23s total GPU, 0.31s total wall, 816x 
Pass: Batch: 0.281599ms GPU, 0.50s total GPU, 0.50s total wall, 1786x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.637172ms GPU, 1.653288ms CPU, 0.54s total GPU, 0.57s total wall, 328x 
Pass: Batch: 1.635172ms GPU, 0.54s total GPU, 0.54s total wall, 328x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.326392ms GPU, 2.342930ms CPU, 1.07s total GPU, 1.11s total wall, 460x 
Pass: Batch: 2.324665ms GPU, 1.07s total GPU, 1.07s total wall, 460x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.325645ms GPU, 2.341756ms CPU, 0.78s total GPU, 0.81s total wall, 334x 
Pass: Batch: 2.324226ms GPU, 0.78s total GPU, 0.78s total wall, 334x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.211893ms GPU, 0.228297ms CPU, 0.07s total GPU, 0.10s total wall, 338x 
Pass: Batch: 0.210423ms GPU, 0.52s total GPU, 0.52s total wall, 2477x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.218779ms GPU, 0.235052ms CPU, 0.08s total GPU, 0.12s total wall, 380x 
Pass: Batch: 0.220550ms GPU, 0.53s total GPU, 0.53s total wall, 2403x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.220554ms GPU, 0.236740ms CPU, 0.07s total GPU, 0.10s total wall, 340x 
Pass: Batch: 0.215114ms GPU, 0.52s total GPU, 0.52s total wall, 2404x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Horner | 503316480 |     34x | 762.077 us | 0.20% | 747.459 us | 0.08% | 673.370G |    702x | 744.624 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    342x | 762.478 us | 0.13% | 747.755 us | 0.09% | 673.103G |    702x | 744.662 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    102x | 762.521 us | 0.14% | 747.800 us | 0.10% | 673.063G |    701x | 744.715 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    320x | 762.537 us | 0.13% | 747.830 us | 0.10% | 673.036G |    702x | 744.794 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    314x | 809.881 us | 0.13% | 794.771 us | 0.09% | 633.285G |    661x | 791.670 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    100x | 809.408 us | 0.16% | 794.788 us | 0.11% | 633.271G |    661x | 791.659 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    114x | 809.634 us | 0.13% | 794.642 us | 0.10% | 633.388G |    661x | 791.623 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |     50x | 809.397 us | 0.14% | 794.496 us | 0.10% | 633.504G |    661x | 791.631 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    236x | 695.423 us | 0.19% | 680.438 us | 0.15% | 739.695G |    768x | 674.839 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    302x | 695.316 us | 0.40% | 680.621 us | 0.19% | 739.497G |    769x | 675.148 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    304x | 696.972 us | 0.21% | 682.076 us | 0.20% | 737.919G |    766x | 677.113 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    200x | 699.103 us | 0.21% | 684.601 us | 0.17% | 735.197G |    765x | 679.925 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    324x | 406.200 us | 0.65% | 391.669 us | 0.64% |   1.285T |   1333x | 385.933 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    300x | 406.125 us | 0.52% | 391.600 us | 0.52% |   1.285T |   1335x | 385.859 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    176x | 405.812 us | 0.22% | 391.208 us | 0.13% |   1.287T |   1335x | 386.050 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    232x | 405.913 us | 0.23% | 391.316 us | 0.15% |   1.286T |   1334x | 386.317 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    364x | 882.711 us | 0.22% | 868.152 us | 0.17% | 579.756G |    603x | 865.900 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    310x | 882.676 us | 0.17% | 868.144 us | 0.16% | 579.762G |    605x | 865.989 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    470x | 880.943 us | 0.15% | 866.485 us | 0.14% | 580.872G |    605x | 865.900 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    376x | 882.759 us | 0.19% | 868.315 us | 0.18% | 579.648G |    605x | 866.042 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |     26x | 490.135 us | 0.29% | 475.294 us | 0.12% |   1.059T |   1104x | 472.013 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |     10x | 490.056 us | 0.22% | 475.136 us | 0.00% |   1.059T |   1099x | 472.775 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    166x | 489.811 us | 0.19% | 475.381 us | 0.14% |   1.059T |   1100x | 472.801 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    300x | 489.805 us | 0.20% | 475.341 us | 0.13% |   1.059T |   1104x | 472.801 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    304x | 283.111 us | 0.38% | 268.628 us | 0.29% |   1.874T |   1938x | 263.131 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |     10x | 283.225 us | 0.35% | 268.288 us | 0.00% |   1.876T |   1927x | 263.176 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |     76x | 282.766 us | 0.35% | 268.288 us | 0.25% |   1.876T |   1940x | 263.199 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    128x | 282.743 us | 0.30% | 268.347 us | 0.24% |   1.876T |   1933x | 263.188 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    322x | 835.446 us | 0.14% | 821.001 us | 0.12% | 613.052G |    638x | 816.552 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    358x | 835.454 us | 0.11% | 820.985 us | 0.09% | 613.064G |    638x | 816.558 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    280x | 835.571 us | 0.13% | 821.065 us | 0.11% | 613.005G |    638x | 816.500 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |     10x | 838.199 us | 0.11% | 823.296 us | 0.00% | 611.343G |    636x | 816.592 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    144x |   2.157 ms | 0.06% |   2.142 ms | 0.05% | 234.960G |    245x |   2.138 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    302x |   2.158 ms | 0.05% |   2.143 ms | 0.04% | 234.864G |    302x |   2.140 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    330x |   2.164 ms | 0.06% |   2.149 ms | 0.05% | 234.169G |    330x |   2.146 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    304x |   2.173 ms | 0.04% |   2.158 ms | 0.03% | 233.196G |    304x |   2.154 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    452x | 196.993 us | 0.65% | 182.453 us | 0.44% |   2.759T |   8520x | 175.834 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    332x | 388.277 us | 2.54% | 373.847 us | 2.63% |   1.346T |   1413x | 368.906 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    362x | 745.036 us | 1.46% | 730.592 us | 1.48% | 688.916G |    701x | 725.565 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    316x | 906.543 us | 0.15% | 892.117 us | 0.14% | 564.182G |    590x | 887.822 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |     10x | 162.816 us | 0.70% | 147.456 us | 0.00% |   3.413T |  10620x | 139.844 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    338x | 352.917 us | 2.96% | 338.516 us | 3.09% |   1.487T |   1544x | 332.724 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    372x | 720.386 us | 1.20% | 705.932 us | 1.21% | 712.981G |    728x | 701.862 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    312x | 906.868 us | 0.36% | 892.192 us | 0.37% | 564.135G |    590x | 887.510 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    344x | 153.396 us | 1.27% | 138.910 us | 1.32% |   3.623T |   3492x | 145.735 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    334x | 350.174 us | 3.46% | 335.373 us | 3.57% |   1.501T |   1562x | 328.937 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    406x | 666.943 us | 2.63% | 652.523 us | 2.69% | 771.339G |    779x | 645.617 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    428x | 824.892 us | 0.15% | 810.070 us | 0.13% | 621.325G |    648x | 806.915 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    302x | 399.979 us | 0.28% | 385.524 us | 0.23% |   1.306T |   1346x | 379.485 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    330x | 633.742 us | 0.23% | 618.694 us | 0.23% | 732.164G | 438.999 GB/s | 27.48% |    849x | 614.841 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    306x | 635.250 us | 0.27% | 619.044 us | 0.20% | 731.749G | 438.750 GB/s | 27.46% |    851x | 614.964 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    502x | 635.096 us | 0.26% | 618.908 us | 0.22% | 731.910G | 438.847 GB/s | 27.47% |    847x | 614.950 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    386x | 635.276 us | 0.27% | 618.989 us | 0.22% | 731.814G | 438.789 GB/s | 27.47% |    846x | 615.014 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    348x | 796.388 us | 0.27% | 780.322 us | 0.24% | 580.510G | 348.069 GB/s | 21.79% |    674x | 776.326 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    304x | 796.764 us | 0.28% | 780.489 us | 0.24% | 580.386G | 347.994 GB/s | 21.78% |    673x | 776.499 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    336x | 796.509 us | 0.26% | 780.307 us | 0.23% | 580.521G | 348.076 GB/s | 21.79% |    674x | 776.610 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    334x | 793.921 us | 0.27% | 777.884 us | 0.23% | 582.330G | 349.160 GB/s | 21.86% |    674x | 774.738 us |       0.00e+00 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    388x | 540.491 us | 1.21% | 524.219 us | 1.20% | 864.114G | 518.115 GB/s | 32.43% |   1016x | 516.154 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    304x | 540.633 us | 1.17% | 524.481 us | 1.19% | 863.681G | 517.856 GB/s | 32.42% |   1016x | 516.009 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    394x | 540.111 us | 1.14% | 523.929 us | 1.17% | 864.592G | 518.402 GB/s | 32.45% |   1013x | 516.310 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    366x | 537.783 us | 0.81% | 521.669 us | 0.81% | 868.337G | 520.648 GB/s | 32.59% |   1016x | 512.849 us |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    518x | 735.353 us | 0.30% | 719.172 us | 0.20% | 629.870G | 377.665 GB/s | 23.64% |    730x | 731.388 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    312x | 735.296 us | 0.23% | 719.103 us | 0.18% | 629.930G | 377.701 GB/s | 23.64% |    729x | 727.841 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    332x | 735.601 us | 0.27% | 719.310 us | 0.21% | 629.749G | 377.592 GB/s | 23.64% |    728x | 727.815 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    346x | 735.252 us | 0.26% | 719.055 us | 0.21% | 629.973G | 377.726 GB/s | 23.64% |    730x | 728.697 us |       1.10e-15 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    388x | 282.717 us | 0.79% | 266.567 us | 0.79% |   1.699T |   1.019 TB/s | 63.78% |   2131x | 243.007 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    358x |   1.241 ms | 0.95% |   1.224 ms | 0.96% | 369.956G | 221.822 GB/s | 13.88% |    432x |   1.217 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    304x |   1.327 ms | 0.18% |   1.311 ms | 0.16% | 345.570G | 207.201 GB/s | 12.97% |    401x |   1.304 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    368x |   1.327 ms | 0.18% |   1.311 ms | 0.16% | 345.593G | 207.214 GB/s | 12.97% |    401x |   1.304 ms |       0.00e+00 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    350x | 283.130 us | 2.59% | 266.964 us | 2.69% |   1.697T |   1.017 TB/s | 63.68% |   2107x | 242.966 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    384x |   1.353 ms | 1.34% |   1.336 ms | 1.35% | 338.960G | 203.238 GB/s | 12.72% |    398x |   1.323 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    346x |   1.366 ms | 0.29% |   1.350 ms | 0.29% | 335.464G | 201.141 GB/s | 12.59% |    391x |   1.337 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    328x |   1.367 ms | 0.31% |   1.351 ms | 0.30% | 335.301G | 201.043 GB/s | 12.58% |    391x |   1.337 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    378x | 286.831 us | 0.57% | 270.812 us | 0.42% |   1.673T |   1.003 TB/s | 62.78% |   1950x | 259.767 us |       9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Tiled |    268435456 |    400x |  8.313 ms | 0.02% |  8.297 ms | 0.02% |  32.353G |    400x |  8.293 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    374x |  8.312 ms | 0.02% |  8.296 ms | 0.02% |  32.357G |    374x |  8.293 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    500x |  8.313 ms | 0.02% |  8.296 ms | 0.02% |  32.356G |    500x |  8.294 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    616x |  8.312 ms | 0.02% |  8.296 ms | 0.02% |  32.357G |    616x |  8.293 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    316x |  5.887 ms | 0.02% |  5.870 ms | 0.02% |  45.732G |    316x |  5.865 ms |       7.13e+00 |    3.34e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    684x |  5.886 ms | 0.03% |  5.869 ms | 0.02% |  45.737G |    684x |  5.865 ms |       1.63e+01 |    1.39e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    320x |  5.886 ms | 0.03% |  5.869 ms | 0.02% |  45.739G |    320x |  5.865 ms |       6.16e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    328x |  5.887 ms | 0.02% |  5.870 ms | 0.02% |  45.733G |    328x |  5.866 ms |       5.86e+00 |    9.64e-12 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    342x |  4.535 ms | 0.04% |  4.518 ms | 0.04% |  59.421G |    342x |  4.514 ms |       8.15e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    314x |  4.535 ms | 0.04% |  4.518 ms | 0.03% |  59.418G |    314x |  4.513 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    364x |  4.535 ms | 0.04% |  4.518 ms | 0.03% |  59.417G |    364x |  4.514 ms |       6.59e+00 |    1.67e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    316x |  4.544 ms | 0.03% |  4.526 ms | 0.03% |  59.303G |    316x |  4.523 ms |       6.15e+00 |    9.87e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    302x |  1.954 ms | 0.07% |  1.938 ms | 0.06% | 138.531G |    302x |  1.935 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    302x |  1.953 ms | 0.05% |  1.938 ms | 0.03% | 138.542G |    302x |  1.935 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |     26x |  1.954 ms | 0.06% |  1.937 ms | 0.02% | 138.548G |    271x |  1.935 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.953 ms | 0.05% |  1.937 ms | 0.00% | 138.554G |    271x |  1.935 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    446x |  2.657 ms | 0.06% |  2.641 ms | 0.03% | 101.645G |    446x |  2.638 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    514x |  2.657 ms | 0.05% |  2.641 ms | 0.03% | 101.653G |    514x |  2.638 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    326x |  2.657 ms | 0.06% |  2.641 ms | 0.03% | 101.640G |    326x |  2.638 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    330x |  2.657 ms | 0.05% |  2.641 ms | 0.03% | 101.655G |    330x |  2.637 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    456x | 18.830 ms | 0.01% | 18.814 ms | 0.01% |  14.268G |    456x | 18.812 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    442x | 18.830 ms | 0.02% | 18.814 ms | 0.01% |  14.268G |    442x | 18.810 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    356x | 18.829 ms | 0.01% | 18.812 ms | 0.01% |  14.269G |    356x | 18.811 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    530x | 18.830 ms | 0.01% | 18.813 ms | 0.01% |  14.268G |    530x | 18.812 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    302x |  1.152 ms | 0.08% |  1.135 ms | 0.04% | 236.575G |    463x |  1.131 ms |       8.57e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    684x |  2.590 ms | 2.47% |  2.572 ms | 2.49% | 104.367G |    684x |  2.577 ms |       8.73e+00 |    1.79e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    722x |  4.359 ms | 1.45% |  4.342 ms | 1.46% |  61.825G |    722x |  4.333 ms |       7.41e+00 |    4.42e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    346x |  4.691 ms | 0.04% |  4.673 ms | 0.04% |  57.442G |    346x |  4.670 ms |       9.97e+00 |    1.20e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    362x |  1.200 ms | 0.15% |  1.183 ms | 0.14% | 226.962G |    443x |  1.179 ms |       8.87e+00 |    1.61e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    618x |  2.535 ms | 1.99% |  2.518 ms | 2.00% | 106.618G |    618x |  2.514 ms |       9.03e+00 |    1.99e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    494x |  4.425 ms | 1.08% |  4.408 ms | 1.08% |  60.898G |    494x |  4.403 ms |       8.63e+00 |    3.33e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    386x |  4.582 ms | 1.06% |  4.565 ms | 1.06% |  58.809G |    386x |  4.561 ms |       8.22e+00 |    1.41e-11 |    PASS |

## bench_fir64

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |          Native_FP64 | 1073741824 |    302x |   1.424 ms | 0.09% |   1.408 ms | 0.07% | 762.625G | 190.657 GB/s | 11.93% |    373x |   1.405 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    304x |   1.424 ms | 0.10% |   1.408 ms | 0.07% | 762.528G | 190.632 GB/s | 11.93% |    373x |   1.406 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    848x |   1.424 ms | 0.10% |   1.408 ms | 0.07% | 762.609G | 190.653 GB/s | 11.93% |    848x |   1.405 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    360x |   1.424 ms | 0.10% |   1.408 ms | 0.08% | 762.562G | 190.641 GB/s | 11.93% |    373x |   1.405 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    412x |   1.301 ms | 0.16% |   1.285 ms | 0.14% | 835.853G | 208.964 GB/s | 13.08% |    412x |   1.294 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    352x |   1.307 ms | 0.21% |   1.291 ms | 0.19% | 831.886G | 207.972 GB/s | 13.02% |    404x |   1.305 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    388x |   1.328 ms | 0.19% |   1.312 ms | 0.13% | 818.612G | 204.653 GB/s | 12.81% |    400x |   1.325 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    338x |   1.391 ms | 0.15% |   1.375 ms | 0.13% | 781.186G | 195.297 GB/s | 12.22% |    381x |   1.378 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    564x | 769.307 us | 1.18% | 753.174 us | 1.19% |   1.426T | 356.406 GB/s | 22.31% |    686x | 773.414 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    684x | 775.442 us | 1.30% | 759.238 us | 1.31% |   1.414T | 353.560 GB/s | 22.13% |    684x | 780.912 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    598x | 781.325 us | 1.09% | 765.230 us | 1.11% |   1.403T | 350.791 GB/s | 21.96% |    677x | 788.300 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    536x | 810.832 us | 0.92% | 794.666 us | 0.92% |   1.351T | 337.797 GB/s | 21.14% |    648x | 812.601 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    308x |  18.675 ms | 0.02% |  18.658 ms | 0.01% |  57.548G |  14.387 GB/s |  0.90% |    308x |  18.656 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    482x |  18.677 ms | 0.01% |  18.661 ms | 0.01% |  57.539G |  14.385 GB/s |  0.90% |    482x |  18.659 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    344x |   1.539 ms | 0.13% |   1.523 ms | 0.11% | 705.092G | 176.273 GB/s | 11.03% |    344x |   1.518 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    448x |   1.539 ms | 0.13% |   1.523 ms | 0.11% | 705.099G | 176.275 GB/s | 11.03% |    448x |   1.528 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    816x | 303.768 us | 0.50% | 287.222 us | 0.39% |   3.738T | 934.594 GB/s | 58.50% |   1786x | 281.599 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    328x |   1.653 ms | 0.16% |   1.637 ms | 0.15% | 655.851G | 163.963 GB/s | 10.26% |    328x |   1.635 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    460x |   2.343 ms | 0.07% |   2.326 ms | 0.06% | 461.548G | 115.387 GB/s |  7.22% |    460x |   2.325 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    338x | 228.297 us | 0.68% | 211.893 us | 0.54% |   5.067T |   1.267 TB/s | 79.30% |   2477x | 210.423 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    380x | 235.052 us | 0.58% | 218.779 us | 0.42% |   4.908T |   1.227 TB/s | 76.80% |   2403x | 220.550 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    340x | 236.740 us | 0.83% | 220.554 us | 0.69% |   4.868T |   1.217 TB/s | 76.18% |   2404x | 215.114 us |       8.88e-16 |    4.52e-10 |    PASS |
